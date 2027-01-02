// ============================================================================
//  Vorbis
//  The stb_vorbis library (Ogg Vorbis decoding).
//
//  In this file:
//    Opening And Closing                          6
//    Seeking                                      10
//    Pages And Packets                            12
//    Frame Decoding                               12
//    Tables And Memory                            11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Opening And Closing
// ============================================================================

// Frees all memory of a Vorbis decoder and closes its file.
void vorbis_deinit(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_11;
    int64 i, j, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_12, k;
    uint64 value_13;
    bool value_14;
    void *pointer_1;
    void *pointer_2;
    void *pointer_3;
    void *pointer_4;
    void *pointer_5;
    void *pointer_6;

    if (!AT(uint64, arg_1, 152))
        free_thunk(*(void **)(arg_1 + 24));
    if (AT(uint64, arg_1, 40)) {
        value_1 = AT(uint32, arg_1, 32);
        if (value_1 > 0) {
            for (i = 0; i < value_1; ++i) {
                if (!AT(uint64, arg_1, 152)) {
                    free_thunk(*(void **)(AT(uint64, arg_1, 40) + 8 * i));
                    value_1 = AT(uint32, arg_1, 32);
                }
            }
        }
    }
    if (!AT(uint64, arg_1, 152))
        free_thunk(*(void **)(arg_1 + 40));
    if (AT(uint64, arg_1, 496) && AT(int, arg_1, 360) > 0) {
        for (j = 0; j < AT(int, arg_1, 360); ++j) {
            value_2 = AT(uint64, arg_1, 496) + 32 * j;
            if (AT(uint64, value_2, 16)) {
                value_3 = AT(uint8, value_2, 13);
                value_4 = AT(uint64, arg_1, 208);
                if (*(int *)(value_4 + 2120 * value_3 + 4) > 0) {
                    value_5 = 0;
                    do {
                        if (!AT(uint64, arg_1, 152)) {
                            free_thunk(*(void **)(AT(uint64, value_2, 16) + 8 * value_5));
                            value_4 = AT(uint64, arg_1, 208);
                            LOW8(value_3) = AT(uint8, value_2, 13);
                        }
                        ++value_5;
                    } while (value_5 < *(int *)(value_4 + 2120LL * (uint8)value_3 + 4));
                }
                if (AT(uint64, arg_1, 152))
                    continue;
                free_thunk(*(void **)(value_2 + 16));
            }
            if (!AT(uint64, arg_1, 152))
                free_thunk(*(void **)(value_2 + 24));
        }
    }
    if (!AT(uint64, arg_1, 208))
        goto LABEL_42;
    if (AT(int, arg_1, 200) > 0) {
        value_6 = 8;
        value_7 = 0;
        while (1) {
            value_8 = AT(uint64, arg_1, 152);
            value_9 = AT(uint64, arg_1, 208);
            if (!value_8) {
                free_thunk(*(void **)(value_9 + value_6));
                value_8 = AT(uint64, arg_1, 152);
                if (!value_8) {
                    free_thunk(*(void **)(value_9 + value_6 + 24));
                    value_8 = AT(uint64, arg_1, 152);
                }
            }
            pointer_1 = *(void **)(value_9 + value_6 + 32);
            if (pointer_1 == *(void **)(arg_1 + 1904))
                goto LABEL_28;
            if (!value_8)
                break;
        LABEL_29:
            ++value_7;
            value_6 += 2120;
            if (value_7 >= AT(int, arg_1, 200))
                goto LABEL_40;
        }
        free_thunk(pointer_1);
        value_8 = AT(uint64, arg_1, 152);
    LABEL_28:
        if (!value_8) {
            free_thunk(*(void **)(value_9 + value_6 + 2088));
            if (!AT(uint64, arg_1, 152)) {
                value_10 = *(uint64 *)(value_9 + value_6 + 2096);
                pointer_2 = (void *)(value_10 - 4);
                if (!value_10)
                    pointer_2 = 0;
                free_thunk(pointer_2);
            }
        }
        goto LABEL_29;
    }
LABEL_40:
    if (!AT(uint64, arg_1, 152)) {
        free_thunk(*(void **)(arg_1 + 208));
    LABEL_42:
        if (!AT(uint64, arg_1, 152)) {
            free_thunk(*(void **)(arg_1 + 352));
            if (!AT(uint64, arg_1, 152))
                free_thunk(*(void **)(arg_1 + 496));
        }
    }
    if (AT(uint64, arg_1, 512)) {
        value_11 = AT(uint32, arg_1, 504);
        if (value_11 > 0) {
            value_12 = 0;
            for (k = 0; k < value_11; ++k) {
                if (!AT(uint64, arg_1, 152)) {
                    free_thunk(*(void **)(AT(uint64, arg_1, 512) + value_12));
                    value_11 = AT(uint32, arg_1, 504);
                }
                value_12 += 48;
            }
        }
        if (!AT(uint64, arg_1, 152))
            free_thunk(*(void **)(arg_1 + 512));
    }
    if (AT(int, arg_1, 4) > 0) {
        value_13 = 0;
        do {
            if (!AT(uint64, arg_1, 152)) {
                free_thunk(*(void **)(arg_1 + 8 * value_13 + 920));
                if (!AT(uint64, arg_1, 152)) {
                    free_thunk(*(void **)(arg_1 + 8 * value_13 + 1176));
                    if (!AT(uint64, arg_1, 152))
                        free_thunk(*(void **)(arg_1 + 8 * value_13 + 1312));
                }
            }
            if ((int64)(value_13 + 1) >= AT(int, arg_1, 4))
                break;
        } while (value_13++ < 0xF);
    }
    if (!AT(uint64, arg_1, 152)) {
        free_thunk(*(void **)(arg_1 + 1472));
        if (!AT(uint64, arg_1, 152)) {
            free_thunk(*(void **)(arg_1 + 1488));
            if (!AT(uint64, arg_1, 152)) {
                free_thunk(*(void **)(arg_1 + 1504));
                if (!AT(uint64, arg_1, 152)) {
                    free_thunk(*(void **)(arg_1 + 1520));
                    if (!AT(uint64, arg_1, 152)) {
                        free_thunk(*(void **)(arg_1 + 1536));
                        if (!AT(uint64, arg_1, 152)) {
                            free_thunk(*(void **)(arg_1 + 1480));
                            if (!AT(uint64, arg_1, 152)) {
                                free_thunk(*(void **)(arg_1 + 1496));
                                if (!AT(uint64, arg_1, 152)) {
                                    free_thunk(*(void **)(arg_1 + 1512));
                                    if (!AT(uint64, arg_1, 152)) {
                                        free_thunk(*(void **)(arg_1 + 1528));
                                        if (!AT(uint64, arg_1, 152)) {
                                            free_thunk(*(void **)(arg_1 + 1544));
                                            if (!AT(uint64, arg_1, 152)) {
                                                pointer_3 = *(void **)(arg_1 + 1896);
                                                AT(uint64, arg_1, 1896) = 0;
                                                free_thunk(pointer_3);
                                                pointer_4 = *(void **)(arg_1 + 1904);
                                                AT(uint64, arg_1, 1904) = 0;
                                                if (AT(uint64, arg_1, 152)) {
                                                    AT(uint64, arg_1, 1912) = 0;
                                                    AT(uint64, arg_1, 1920) = 0;
                                                } else {
                                                    free_thunk(pointer_4);
                                                    pointer_5 = *(void **)(arg_1 + 1912);
                                                    AT(uint64, arg_1, 1912) = 0;
                                                    if (AT(uint64, arg_1, 152)) {
                                                        AT(uint64, arg_1, 1920) = 0;
                                                    } else {
                                                        free_thunk(pointer_5);
                                                        value_14 = AT(uint64, arg_1, 152) == 0;
                                                        pointer_6 = *(void **)(arg_1 + 1920);
                                                        AT(uint64, arg_1, 1920) = 0;
                                                        if (value_14)
                                                            free_thunk(pointer_6);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    if (AT(uint32, arg_1, 60))
        fclose(*(void **)(arg_1 + 48));
}

// Decodes and discards the first frame and resets the position.
int64 vorbis_pump_first_frame(int64 arg_1) {
    int64 result;
    uint32 value_1;
    int value_2, value_3;
    int buffer_1[5];

    result = vorbis_decode_packet_rest(arg_1, &value_2, buffer_1, &value_3);
    if ((uint32)result) {
        value_1 = result;
        vorbis_finish_frame((uint32 *)arg_1, value_2, buffer_1[0], value_3);
        result = value_1;
    }
    AT(uint64, arg_1, 1456) = 0;
    AT(uint32, arg_1, 1464) = 1;
    return result;
}

// Creates a decoder on an open file.
int64 stb_vorbis_open_file_section(FILE *stream, int arg_1, uint32 *pointer_1, uint128 *pointer_2, int arg_2) {
    int64 value_1, malloc_thunk_2;
    int value_2, value_3, value_4;
    uint64 s[241];
    int buffer_1[11];

    memset(s, 0, sizeof(s));
    if (pointer_2) {
        *(uint128 *)&s[19] = *pointer_2;
        LOW32(s[20]) &= 0xFFFFFFF8;
        HIGH32(s[21]) = s[20];
    }
    s[22] = 0;
    s[8] = 0;
    s[26] = 0;
    LOW32(s[235]) = -1;
    s[6] = stream;
    LOW32(s[7]) = ftell(stream);
    LOW32(s[11]) = arg_2;
    HIGH32(s[7]) = arg_1;
    if (!(uint32)start_decoder(s))
        goto LABEL_7;
    LOW32(s[1]) += 1928;
    if (s[19]) {
        value_2 = s[21];
        LOW8(value_1) = HIGH_INT32(s[21]) < 1928;
        if (HIGH_INT32(s[21]) < 1928 || HIGH32(s[21]) - 1928 < LOW_INT32(s[21]))
            goto LABEL_7;
        malloc_thunk_2 = LOW_INT32(s[21]) + s[19];
        LOW32(s[21]) += 1928;
        if (!(value_2 + s[19]))
            goto LABEL_7;
    } else {
        malloc_thunk_2 = malloc_thunk(1928);
        if (!malloc_thunk_2) {
        LABEL_7:
            if (pointer_1)
                *pointer_1 = HIGH32(s[22]);
            vorbis_deinit(s, 0, value_1);
            return 0;
        }
    }
    memcpy((void *)malloc_thunk_2, s, 0x788u);
    if ((uint32)vorbis_decode_packet_rest(malloc_thunk_2, &value_3, buffer_1, &value_4))
        vorbis_finish_frame((uint32 *)malloc_thunk_2, value_3, buffer_1[0], value_4);
    AT(uint64, malloc_thunk_2, 1456) = 0;
    AT(uint32, malloc_thunk_2, 1464) = 1;
    return malloc_thunk_2;
}

// Reads the Vorbis header packets and builds codebooks and modes.
int64 start_decoder(int64 arg_1) {
    int started, value_2, vorbis_getn_2, get32_2, get8_packet_raw_2, get32_packet_3, segment, get8_packet_raw_12, bits_2, bits_6, value_10,
        bits_8, value_12, value_13;
    int ilog_2, bits_9, value_14, value_15, bits_10, value_18, value_19, value_27, value_29, bits_13, bits_14, value_30, value_31,
        lookup1_values_2;
    int value_34, value_49, bits_16, value_51, value_62, value_64, value_66, value_78, bits_25, value_85, value_93, bits_33, value_96,
        ilog_3;
    int ilog_4, value_100, value_111, value_112, value_119, value_123, value_124, value_128, srcc, srcd, value_131;
    int64 result, value_5, value_6, value_7, value_8, value_9, value_11, value_16, value_17, value_20, value_22, value_23, value_25,
        value_26;
    int64 value_32, value_33, value_35, value_37, value_38, value_39, value_40, value_41, value_44, value_47, value_48, value_50, value_53,
        value_54;
    int64 value_55, value_57, value_59, value_60, value_61, value_63, value_65, i, value_70, value_72, value_73, value_75, value_76,
        value_77;
    int64 value_79, bits_26, value_83, value_84, value_87, value_88, value_89, value_90, value_94, value_95, value_97, value_99, value_102,
        value_103;
    int64 value_104, value_105, value_106, value_107, value_108, value_109, value_110, value_113, value_115, value_116, value_117,
        value_127, value_130, value_133;
    int64 value_134, value_135, value_136, value_137, value_138, value_139, value_140, value_141, value_142;
    char value_1, get8_packet_raw_3, get8_packet_raw_4, get8_packet_raw_5, get8_packet_raw_6, get8_packet_raw_7, get8_packet_raw_8,
        get8_packet_raw_9, get8_packet_raw_10, get8_packet_raw_11, get8_packet_raw_13, get8_packet_raw_14, get8_packet_raw_15,
        get8_packet_raw_16;
    char get8_packet_raw_17, get8_packet_raw_18, bits_7, bits_11, value_36, value_46, bits, bits_18, value_81, bits_31, bits_34, bits_42,
        bits_43, srca;
    uint8 get8_2, get8_3, bits_3, bits_4, bits_12, bits_19, bits_20, bits_21, bits_23, value_56, value_68, value_69, bits_30, value_91;
    uint8 bits_36, value_101, bits_37, bits_38, bits_41;
    uint32 value_3, value_4, get32_packet_2, get32_packet_4, value_21, value_42, value_43, value_45, value_58, value_67, value_71, bits_28,
        bits_29, bits_39;
    uint32 value_120, value_121, value_125, value_129;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19;
    int16 bits_5, bits_15, bits_22, bits_24, bits_32, value_132;
    uint32 value_24;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_16, vector_17, vector_18, vector_19, vector_20, vector_28, vector_29, vector_30,
        vector_31, vector_32;
    Vec256 vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43,
        vector_44, vector_45, vector_46;
    Vec256 vector_47;
    Vec128 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_21,
        vector_22, vector_23;
    Vec128 vector_24, vector_25, vector_26, vector_27, vector_48;
    bool value_28;
    uint16 bits_17, bits_27, bits_35;
    uint64 value_52, value_74, value_80, value_82, value_86, value_92, value_98, value_118, value_126;
    int value_114, value_122;
    Vec256 vector_49, base, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55;
    uint8 *setup_malloc_2;
    void *setup_malloc_3;
    uint8 *setup_malloc_4;
    void *setup_malloc_5;
    void *setup_malloc_6;
    void *setup_temp_malloc_2;
    void *setup_temp_malloc_3;
    void *setup_malloc_7;
    int *pointer_1;
    void *pointer_2;
    uint8 *pointer_3;
    void *setup_malloc_8;
    void *setup_malloc_9;
    uint32 *setup_malloc_10;
    void *pointer_4;
    void *pointer_5;
    uint16 *setup_temp_malloc_4;
    uint16 *setup_temp_malloc_5;
    float *setup_malloc_11;
    void *pointer_6;
    float *setup_malloc_12;
    float *setup_malloc_13;
    int *pointer_7;
    void *pointer_8;
    void *setup_malloc_14;
    int *pointer_9;
    char *text_1;
    int *pointer_10;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    void *setup_malloc_15;
    char *setup_malloc_16;
    void *setup_malloc_17;
    int *pointer_11;
    void *setup_malloc_18;
    void *setup_malloc_19;
    int64 *pointer_12;
    void *setup_malloc_20;
    char *text_6;
    uint16 *bits_40;
    void *setup_malloc_21;
    void *setup_malloc_22;
    void *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;
    int *pointer_16;
    uint8 *src;
    char *srcb;
    char *srce;
    Vec256 buffer_1[26];

    AT(uint8, arg_1, 1829) = 1;
    started = start_page(arg_1);
    result = 0;
    if (!started)
        return result;
    value_1 = AT(uint8, arg_1, 1827);
    if ((value_1 & 2) == 0 || (value_1 & 4) != 0 || (value_1 & 1) != 0 || AT(uint32, arg_1, 1568) != 1) {
    LABEL_18:
        AT(uint32, arg_1, 180) = 34;
        return result;
    }
    value_2 = AT(uint8, arg_1, 1572);
    if (value_2 != 30) {
        if (value_2 == 64) {
            vorbis_getn_2 = vorbis_getn((void *)arg_1, (uint32)&value_131, 6);
            if (value_131 == 1752394086 && (uint8)value_132 == 101 && vorbis_getn_2 && HIGH8(value_132) == 97 &&
                (uint8)get8(arg_1) == 100 && !(uint8)get8(arg_1)) {
                AT(uint32, arg_1, 180) = 38;
                return 0;
            }
        }
        goto LABEL_21;
    }
    if ((uint8)get8(arg_1) != 1)
        goto LABEL_21;
    if (!(uint32)vorbis_getn((void *)arg_1, (uint32)&value_131, 6))
        goto LABEL_365;
    result = 0;
    if (vorbis_header_magic ^ value_131 | (uint16)(vorbis_header_magic_tail ^ value_132))
        goto LABEL_18;
    if ((uint32)get32(arg_1))
        goto LABEL_21;
    get8_2 = get8(arg_1);
    AT(uint32, arg_1, 4) = get8_2;
    if (!get8_2)
        goto LABEL_21;
    if (get8_2 >= 0x11u) {
        AT(uint32, arg_1, 180) = 5;
        return 0;
    }
    get32_2 = get32(arg_1);
    *(uint32 *)arg_1 = get32_2;
    if (!get32_2)
        goto LABEL_21;
    get32(arg_1);
    get32(arg_1);
    get32(arg_1);
    get8_3 = get8(arg_1);
    value_3 = get8_3 >> 4;
    value_4 = get8_3 & 0xF;
    AT(uint32, arg_1, 192) = 1 << value_4;
    AT(uint32, arg_1, 196) = 1 << (get8_3 >> 4);
    if (value_4 - 14 <= 0xFFFFFFF9 || (char)get8_3 >= -32 || value_4 > value_3)
        goto LABEL_30;
    if ((get8(arg_1) & 1) == 0) {
    LABEL_21:
        AT(uint32, arg_1, 180) = 34;
        return 0;
    }
    if (!(uint32)start_page(arg_1) || !(uint32)start_packet(arg_1) || !(uint32)next_segment(arg_1))
        return 0;
    get8_packet_raw_2 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    if (get8_packet_raw_2 != 3)
        goto LABEL_30;
    get8_packet_raw_3 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    LOW8(value_131) = get8_packet_raw_3;
    get8_packet_raw_4 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    BYTE1(value_131) = get8_packet_raw_4;
    get8_packet_raw_5 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    BYTE2(value_131) = get8_packet_raw_5;
    get8_packet_raw_6 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    HIGH8(value_131) = get8_packet_raw_6;
    get8_packet_raw_7 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    LOW8(value_132) = get8_packet_raw_7;
    get8_packet_raw_8 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    HIGH8(value_132) = get8_packet_raw_8;
    if (vorbis_header_magic ^ value_131 | (uint16)(vorbis_header_magic_tail ^ value_132))
        goto LABEL_30;
    get32_packet_2 = get32_packet(arg_1);
    if (get32_packet_2 >= 0x7FFFFFFF)
        goto LABEL_30;
    LOW32(value_5) = get32_packet_2;
    setup_malloc_2 = setup_malloc(arg_1, get32_packet_2 + 1);
    AT(uint64, arg_1, 24) = setup_malloc_2;
    if (!setup_malloc_2)
        goto LABEL_390;
    if ((uint32)value_5) {
        value_5 = (uint32)value_5;
        value_6 = 0;
        do {
            get8_packet_raw_9 = get8_packet_raw(arg_1);
            AT(uint32, arg_1, 1848) = 0;
            *(uint8 *)(AT(uint64, arg_1, 24) + value_6++) = get8_packet_raw_9;
        } while ((uint32)value_5 != value_6);
        setup_malloc_2 = *(uint8 **)(arg_1 + 24);
    } else {
        value_5 = 0;
    }
    setup_malloc_2[value_5] = 0;
    get32_packet_3 = get32_packet(arg_1);
    AT(uint32, arg_1, 32) = get32_packet_3;
    AT(uint64, arg_1, 40) = 0;
    if (get32_packet_3 > 0) {
        if ((uint32)get32_packet_3 >= 0x10000000)
            goto LABEL_30;
        setup_malloc_3 = setup_malloc(arg_1, 8 * get32_packet_3);
        AT(uint64, arg_1, 40) = setup_malloc_3;
        if (!setup_malloc_3)
            goto LABEL_390;
        memset(setup_malloc_3, 0, 8LL * AT(int, arg_1, 32));
        if (AT(int, arg_1, 32) > 0) {
            value_7 = 0;
            while (1) {
                get32_packet_4 = get32_packet(arg_1);
                if (get32_packet_4 >= 0x7FFFFFFF)
                    goto LABEL_30;
                LOW32(value_8) = get32_packet_4;
                setup_malloc_4 = setup_malloc(arg_1, get32_packet_4 + 1);
                *(uint64 *)(AT(uint64, arg_1, 40) + 8 * value_7) = setup_malloc_4;
                if (!setup_malloc_4)
                    break;
                if ((uint32)value_8) {
                    value_8 = (uint32)value_8;
                    value_9 = 0;
                    do {
                        get8_packet_raw_10 = get8_packet_raw(arg_1);
                        AT(uint32, arg_1, 1848) = 0;
                        *(uint8 *)(*(uint64 *)(AT(uint64, arg_1, 40) + 8 * value_7) + value_9++) = get8_packet_raw_10;
                    } while ((uint32)value_8 != value_9);
                    setup_malloc_4 = *(uint8 **)(AT(uint64, arg_1, 40) + 8 * value_7);
                } else {
                    value_8 = 0;
                }
                setup_malloc_4[value_8] = 0;
                if (++value_7 >= AT(int, arg_1, 32))
                    goto LABEL_57;
            }
        LABEL_390:
            AT(uint32, arg_1, 180) = 3;
            return 0;
        }
    }
LABEL_57:
    get8_packet_raw_11 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    if ((get8_packet_raw_11 & 1) == 0)
        goto LABEL_30;
    skip(arg_1, AT(uint8, arg_1, 1828));
    AT(uint8, arg_1, 1828) = 0;
    do {
        segment = next_segment(arg_1);
        skip(arg_1, segment);
        AT(uint8, arg_1, 1828) = 0;
    } while (segment);
    if (!(uint32)start_packet(arg_1))
        return 0;
    crc32_init();
    get8_packet_raw_12 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    if (get8_packet_raw_12 != 5)
        goto LABEL_30;
    get8_packet_raw_13 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    LOW8(value_131) = get8_packet_raw_13;
    get8_packet_raw_14 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    BYTE1(value_131) = get8_packet_raw_14;
    get8_packet_raw_15 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    BYTE2(value_131) = get8_packet_raw_15;
    get8_packet_raw_16 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    HIGH8(value_131) = get8_packet_raw_16;
    get8_packet_raw_17 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    LOW8(value_132) = get8_packet_raw_17;
    get8_packet_raw_18 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    HIGH8(value_132) = get8_packet_raw_18;
    if (vorbis_header_magic ^ value_131 | (uint16)(vorbis_header_magic_tail ^ value_132))
        goto LABEL_30;
    bits_2 = get_bits(arg_1, 8) + 1;
    AT(uint32, arg_1, 200) = bits_2;
    if (AT(int, arg_1, 1848) < 0) {
    LABEL_365:
        AT(uint32, arg_1, 180) = 10;
        return 0;
    }
    setup_malloc_5 = setup_malloc(arg_1, 2120 * bits_2);
    AT(uint64, arg_1, 208) = setup_malloc_5;
    if (!setup_malloc_5)
        goto LABEL_390;
    memset(setup_malloc_5, 0, 2120LL * AT(int, arg_1, 200));
    if (AT(int, arg_1, 200) <= 0) {
    LABEL_195:
        bits = get_bits(arg_1, 6);
        if (bits != -1) {
            value_49 = ((uint8)(bits + 1) == 0) + (uint8)(bits + 1);
            while (!(uint32)get_bits(arg_1, 16)) {
                if (!--value_49)
                    goto LABEL_199;
            }
            goto LABEL_30;
        }
    LABEL_199:
        bits_16 = get_bits(arg_1, 6) + 1;
        AT(uint32, arg_1, 216) = bits_16;
        if (AT(int, arg_1, 1848) < 0)
            goto LABEL_365;
        setup_malloc_14 = setup_malloc(arg_1, 1596 * bits_16);
        AT(uint64, arg_1, 352) = setup_malloc_14;
        if (!setup_malloc_14)
            goto LABEL_390;
        if (AT(int, arg_1, 216) > 0) {
            value_134 = 0;
            value_141 = 0;
            value_135 = 0;
            value_138 = 9;
            value_136 = 1;
            value_142 = 82;
            value_139 = 434;
            value_137 = 338;
            value_140 = 838;
            while (1) {
                bits_17 = get_bits(arg_1, 16);
                *(uint16 *)(arg_1 + 2 * value_135 + 220) = bits_17;
                if (bits_17 >= 2u)
                    goto LABEL_30;
                value_50 = 1596 * value_135;
                if (!bits_17) {
                    value_116 = AT(uint64, arg_1, 352);
                    AT(uint8, value_116, value_50) = get_bits(arg_1, 8);
                    *(uint16 *)(value_116 + value_50 + 2) = get_bits(arg_1, 16);
                    *(uint16 *)(value_116 + value_50 + 4) = get_bits(arg_1, 16);
                    *(uint8 *)(value_116 + value_50 + 6) = get_bits(arg_1, 6);
                    *(uint8 *)(value_116 + value_50 + 7) = get_bits(arg_1, 8);
                    bits_42 = get_bits(arg_1, 4) + 1;
                    *(uint8 *)(value_116 + value_50 + 8) = bits_42;
                    if (bits_42) {
                        value_138 += value_116;
                        value_117 = value_116 + value_50;
                        value_118 = 0;
                        do {
                            bits_43 = get_bits(arg_1, 8);
                            *(uint8 *)(value_138 + value_118++) = bits_43;
                        } while (value_118 < AT(uint8, value_117, 8));
                    }
                    AT(uint32, arg_1, 180) = 4;
                    return 0;
                }
                pointer_9 = *(int **)(arg_1 + 352);
                pointer_16 = &pointer_9[(uint64)value_50 / 4];
                bits_18 = get_bits(arg_1, 5);
                value_133 = (int64)pointer_9;
                LOW8(pointer_9[(uint64)value_50 / 4]) = bits_18;
                if (bits_18) {
                    value_51 = -1;
                    value_52 = 0;
                    text_1 = (char *)(value_133 + value_136);
                    do {
                        bits_19 = get_bits(arg_1, 4);
                        text_1[value_52] = bits_19;
                        if (bits_19 > value_51)
                            value_51 = bits_19;
                        ++value_52;
                    } while (value_52 < *(uint8 *)pointer_16);
                    value_53 = (uint32)(value_51 + 1);
                    value_54 = 0;
                    srcb = (char *)(value_133 + value_142);
                    while (1) {
                        *((uint8 *)pointer_16 + value_54 + 33) = get_bits(arg_1, 3) + 1;
                        bits_20 = get_bits(arg_1, 2);
                        *((uint8 *)pointer_16 + value_54 + 49) = bits_20;
                        if (AT(int, arg_1, 1848) < 0)
                            break;
                        if (!bits_20)
                            goto LABEL_215;
                        bits_21 = get_bits(arg_1, 8);
                        *((uint8 *)pointer_16 + value_54 + 65) = bits_21;
                        if (bits_21 >= AT(int, arg_1, 200))
                            goto LABEL_268;
                        if (*((uint8 *)pointer_16 + value_54 + 49) != 31) {
                        LABEL_215:
                            value_55 = 0;
                            while (1) {
                                bits_22 = get_bits(arg_1, 8) - 1;
                                *(uint16 *)&srcb[2 * value_55] = bits_22;
                                if (AT(uint32, arg_1, 200) <= bits_22)
                                    break;
                                if (++value_55 >= 1 << *((uint8 *)pointer_16 + value_54 + 49))
                                    goto LABEL_218;
                            }
                        LABEL_268:
                            value_78 = 20;
                            goto LABEL_269;
                        }
                    LABEL_218:
                        srcb += 16;
                        if (++value_54 == value_53)
                            goto LABEL_219;
                    }
                    value_78 = 10;
                    goto LABEL_269;
                }
            LABEL_219:
                srcc = 2;
                *((uint8 *)pointer_16 + 1588) = get_bits(arg_1, 2) + 1;
                bits_23 = get_bits(arg_1, 4);
                *((uint8 *)pointer_16 + 1589) = bits_23;
                *((uint16 *)pointer_16 + 169) = 0;
                *(uint64 *)&wide_19 = (char *)pointer_16 + 338;
                *((uint16 *)pointer_16 + 170) = 1 << bits_23;
                pointer_16[398] = 2;
                value_56 = *(uint8 *)pointer_16;
                if (!*(uint8 *)pointer_16)
                    goto LABEL_229;
                srcc = 2;
                *(uint64 *)vector_49.m256_f32 = 0;
                do {
                    value_57 = *((uint8 *)pointer_16 + *(uint64 *)vector_49.m256_f32 + 1);
                    if (*((uint8 *)pointer_16 + value_57 + 33)) {
                        value_58 = 0;
                        do {
                            bits_24 = get_bits(arg_1, *((uint8 *)pointer_16 + 1589));
                            value_59 = pointer_16[398];
                            ++value_58;
                            *((uint16 *)pointer_16 + value_59 + 169) = bits_24;
                            pointer_16[398] = value_59 + 1;
                            srcc = value_59 + 1;
                        } while (value_58 < *((uint8 *)pointer_16 + value_57 + 33));
                        value_56 = *(uint8 *)pointer_16;
                    }
                    ++*(uint64 *)vector_49.m256_f32;
                } while (*(uint64 *)vector_49.m256_f32 < (uint64)value_56);
                if (srcc > 0) {
                LABEL_229:
                    if ((uint32)srcc < 4 ||
                        &base < (Vec256 *)((char *)pointer_16 + 2 * (uint32)srcc + 338) && (uint64)wide_19 < (uint64)&base.m256_f32[srcc]) {
                        value_60 = 0;
                    LABEL_231:
                        pointer_10 = (int *)(value_133 + value_141);
                        do {
                            LOW16(base.m256_f32[value_60]) = *((uint16 *)pointer_10 + value_60 + 169);
                            HIGH16(base.m256_f32[value_60]) = value_60;
                            ++value_60;
                        } while (srcc != value_60);
                        goto LABEL_233;
                    }
                    if ((uint32)srcc >= 0x40) {
                        vector_28 = (Vec256)block_aead60;
                        value_60 = srcc & 0x7FFFFFC0;
                        text_3 = (char *)(value_133 + value_139);
                        value_74 = 0;
                        do {
                            vector_29 = *(Vec256 *)&text_3[2 * value_74 - 96];
                            vector_30 = v256_paddw(vector_28, (Vec256)block_ae8240);
                            vector_31 = *(Vec256 *)&text_3[2 * value_74 - 64];
                            vector_32 = v256_paddw(vector_28, (Vec256)block_ae9120);
                            vector_33 = *(Vec256 *)&text_3[2 * value_74 - 32];
                            vector_34 = v256_paddw(vector_28, (Vec256)block_aed7e0);
                            vector_35 = *(Vec256 *)&text_3[2 * value_74];
                            vector_36 = v256_punpckhwd(vector_29, vector_28);
                            vector_37 = v256_punpcklwd(vector_29, vector_28);
                            vector_28 = v256_paddw(vector_28, (Vec256)block_aece20);
                            vector_38 = v256_perm2i128(vector_37, vector_36, 32);
                            *(Vec256 *)((char *)&vector_50 + 4 * value_74) = v256_perm2i128(vector_37, vector_36, 49);
                            vector_39 = v256_punpckhwd(vector_31, vector_30);
                            vector_40 = v256_punpcklwd(vector_31, vector_30);
                            *(Vec256 *)((char *)&base + 4 * value_74) = vector_38;
                            vector_41 = v256_perm2i128(vector_40, vector_39, 32);
                            *(Vec256 *)((char *)&vector_52 + 4 * value_74) = v256_perm2i128(vector_40, vector_39, 49);
                            vector_42 = v256_punpckhwd(vector_33, vector_32);
                            vector_43 = v256_punpcklwd(vector_33, vector_32);
                            *(Vec256 *)((char *)&vector_51 + 4 * value_74) = vector_41;
                            vector_44 = v256_perm2i128(vector_43, vector_42, 32);
                            vector_45 = v256_perm2i128(vector_43, vector_42, 49);
                            vector_46 = v256_punpcklwd(vector_35, vector_34);
                            *(Vec256 *)((char *)&vector_54 + 4 * value_74) = vector_45;
                            vector_47 = v256_punpckhwd(vector_35, vector_34);
                            *(Vec256 *)((char *)&vector_53 + 4 * value_74) = vector_44;
                            buffer_1[value_74 / 8] = (Vec256)v256_perm2i128(vector_46, vector_47, 49);
                            *(Vec256 *)((char *)&vector_55 + 4 * value_74) = v256_perm2i128(vector_46, vector_47, 32);
                            value_74 += 64LL;
                        } while (value_60 != value_74);
                        if ((uint32)value_60 == srcc)
                            goto LABEL_233;
                        if ((srcc & 0x3C) == 0)
                            goto LABEL_231;
                    } else {
                        value_60 = 0;
                    }
                    value_75 = value_60;
                    value_60 = srcc & 0x7FFFFFFC;
                    text_4 = (char *)&base.m256_f32[value_75];
                    value_76 = value_60 - value_75;
                    wide_18 = *(uint128 *)&PUT_DOWN(v_pbroadcastw((Vec128)(uint32)value_75)) | vorbis_block_ab5da0;
                    text_5 = (char *)(value_133 + value_137 + 2 * value_75);
                    value_77 = 0;
                    do {
                        vector_48 = v_punpcklwd((Vec128) * (uint64 *)&text_5[2 * value_77], (Vec128)wide_18);
                        wide_18 = (int128)AS(long, v_paddw((Vec128)wide_18, (Vec128)vorbis_block_ab8db0));
                        *(Vec128 *)&text_4[4 * value_77] = vector_48;
                        value_77 += 4;
                    } while (value_76 != value_77);
                    if ((uint32)value_60 != srcc)
                        goto LABEL_231;
                }
            LABEL_233:
                qsort(&base, srcc, 4u, point_compare);
                LOW32(value_61) = pointer_16[398];
                value_62 = 1;
                if ((int)value_61 >= 2)
                    value_62 = pointer_16[398];
                value_63 = 0;
                value_64 = value_62 - 1;
                while (value_64 != value_63) {
                    value_28 = LOW16(base.m256_f32[value_63]) == LOW16(base.m256_f32[value_63 + 1]);
                    ++value_63;
                    if (value_28)
                        goto LABEL_268;
                }
                if ((int)value_61 > 0) {
                    value_65 = 0;
                    text_2 = (char *)(value_133 + value_140);
                    do {
                        text_2[value_65] = BYTE2(base.m256_f32[value_65]);
                        ++value_65;
                        value_61 = pointer_16[398];
                    } while (value_65 < value_61);
                    if ((int)value_61 >= 3) {
                        value_133 += value_137;
                        for (i = 2; i < value_61; ++i) {
                            value_66 = -1;
                            value_67 = 0x10000;
                            value_68 = 0;
                            value_69 = 0;
                            value_70 = 0;
                            do {
                                value_71 = *(uint16 *)(value_133 + 2 * value_70);
                                if (value_66 < (int)value_71 && (uint16)value_71 < *(uint16 *)(wide_19 + 2 * i)) {
                                    value_68 = value_70;
                                    value_66 = *(uint16 *)(value_133 + 2 * value_70);
                                }
                                if (value_67 > value_71 && (uint16)value_71 > *(uint16 *)(wide_19 + 2 * i)) {
                                    value_69 = value_70;
                                    value_67 = *(uint16 *)(value_133 + 2 * value_70);
                                }
                                ++value_70;
                            } while (i != value_70);
                            *((uint8 *)pointer_16 + 2 * i + 1088) = value_68;
                            *((uint8 *)pointer_16 + 2 * i + 1089) = value_69;
                            value_61 = pointer_16[398];
                        }
                    }
                }
                value_72 = value_134;
                if ((int)value_61 > (int)value_134)
                    value_72 = (uint32)value_61;
                value_73 = AT(int, arg_1, 216);
                value_138 += 1596;
                value_136 += 1596;
                value_142 += 1596;
                value_139 += 1596;
                value_137 += 1596;
                value_141 += 1596;
                value_140 += 1596;
                value_134 = value_72;
                if (++value_135 >= value_73) {
                    value_134 = (uint32)(2 * value_134);
                    goto LABEL_271;
                }
            }
        }
        value_134 = 0;
    LABEL_271:
        bits_25 = get_bits(arg_1, 6) + 1;
        AT(uint32, arg_1, 360) = bits_25;
        if (AT(int, arg_1, 1848) >= 0) {
            setup_malloc_15 = setup_malloc(arg_1, 32 * bits_25);
            AT(uint64, arg_1, 496) = setup_malloc_15;
            if (!setup_malloc_15)
                goto LABEL_390;
            value_129 = AT(uint32, arg_1, 4) << value_3;
            memset(setup_malloc_15, 0, 32LL * AT(int, arg_1, 360));
            if (AT(int, arg_1, 360) > 0) {
                value_133 = 0;
                while (1) {
                    value_79 = value_133;
                    bits_26 = AT(uint64, arg_1, 496) + 32 * value_133;
                    bits_27 = get_bits(arg_1, 16);
                    *(uint16 *)(arg_1 + 2 * value_79 + 364) = bits_27;
                    srcd = 20;
                    if (bits_27 > 2u)
                        goto LABEL_368;
                    *(uint32 *)bits_26 = get_bits(arg_1, 24);
                    bits_28 = get_bits(arg_1, 24);
                    AT(uint32, bits_26, 4) = bits_28;
                    if (bits_28 < *(uint32 *)bits_26)
                        goto LABEL_368;
                    if (bits_28 > value_129)
                        goto LABEL_368;
                    bits_29 = get_bits(arg_1, 24) + 1;
                    AT(uint32, bits_26, 8) = bits_29;
                    if (bits_29 > value_129)
                        goto LABEL_368;
                    AT(uint8, bits_26, 12) = get_bits(arg_1, 6) + 1;
                    bits_30 = get_bits(arg_1, 8);
                    AT(uint8, bits_26, 13) = bits_30;
                    if (AT(int, arg_1, 1848) < 0)
                        goto LABEL_367;
                    if (bits_30 >= AT(int, arg_1, 200))
                        goto LABEL_368;
                    if (AT(uint8, bits_26, 12)) {
                        value_80 = 0;
                        do {
                            bits_31 = get_bits(arg_1, 3);
                            if ((uint32)get_bits(arg_1, 1))
                                value_81 = 8 * get_bits(arg_1, 5);
                            else
                                value_81 = 0;
                            *((uint8 *)base.m256_f32 + value_80++) = bits_31 + value_81;
                            value_82 = AT(uint8, bits_26, 12);
                        } while (value_80 < value_82);
                        if (AT(int, arg_1, 1848) < 0) {
                        LABEL_367:
                            srcd = 10;
                        LABEL_368:
                            value_78 = srcd;
                            goto LABEL_269;
                        }
                    } else {
                        LOW8(value_82) = 0;
                    }
                    setup_malloc_16 = (char *)setup_malloc(arg_1, 16 * (uint32)(uint8)value_82);
                    AT(uint64, bits_26, 24) = setup_malloc_16;
                    if (!setup_malloc_16)
                        goto LABEL_382;
                    if (AT(uint8, bits_26, 12)) {
                        value_83 = 0;
                        *(uint64 *)&wide_19 = 0;
                        do {
                            value_84 = 0;
                            value_85 = *((uint8 *)base.m256_f32 + wide_19);
                            do {
                                if (_bittest(&value_85, value_84)) {
                                    bits_32 = get_bits(arg_1, 8);
                                    setup_malloc_16 = *(char **)(bits_26 + 24);
                                    *(uint16 *)&setup_malloc_16[2 * value_84 + value_83] = bits_32;
                                    if (AT(int, arg_1, 1848) < 0)
                                        goto LABEL_367;
                                    if (AT(uint32, arg_1, 200) <= bits_32)
                                        goto LABEL_368;
                                } else {
                                    *(uint16 *)&setup_malloc_16[2 * value_84 + value_83] = -1;
                                }
                                ++value_84;
                            } while (value_84 != 8);
                            value_86 = AT(uint8, bits_26, 12);
                            value_83 += 16;
                            *(uint64 *)&wide_19 = wide_19 + 1;
                        } while ((uint64)wide_19 < value_86);
                    }
                    setup_malloc_17 = setup_malloc(arg_1, 8 * *(uint32 *)(AT(uint64, arg_1, 208) + 2120LL * AT(uint8, bits_26, 13) + 4));
                    AT(uint64, bits_26, 16) = setup_malloc_17;
                    if (!setup_malloc_17)
                        goto LABEL_382;
                    memset(setup_malloc_17, 0, 8LL * *(int *)(AT(uint64, arg_1, 208) + 2120LL * AT(uint8, bits_26, 13) + 4));
                    value_87 = AT(uint64, arg_1, 208);
                    value_88 = 2120LL * AT(uint8, bits_26, 13);
                    if (*(int *)(value_87 + value_88 + 4) > 0)
                        break;
                LABEL_310:
                    value_94 = AT(int, arg_1, 360);
                    if (++value_133 >= value_94)
                        goto LABEL_311;
                }
                pointer_11 = (int *)(value_88 + value_87);
                value_89 = 0;
                while (1) {
                    value_90 = (uint32)*pointer_11;
                    setup_malloc_18 = setup_malloc(arg_1, *pointer_11);
                    *(uint64 *)(AT(uint64, bits_26, 16) + 8 * value_89) = setup_malloc_18;
                    if (!setup_malloc_18)
                        break;
                    if ((int)value_90 > 0) {
                        value_91 = AT(uint8, bits_26, 12);
                        value_92 = value_90 + 1;
                        value_93 = value_89;
                        do {
                            *(uint8 *)(*(uint64 *)(AT(uint64, bits_26, 16) + 8 * value_89) + value_92-- - 2) = value_93 % value_91;
                            value_91 = AT(uint8, bits_26, 12);
                            value_93 /= (int)value_91;
                        } while (value_92 > 1);
                    }
                    ++value_89;
                    pointer_11 = (int *)(AT(uint64, arg_1, 208) + 2120LL * AT(uint8, bits_26, 13));
                    if (value_89 >= pointer_11[1])
                        goto LABEL_310;
                }
            LABEL_382:
                value_78 = 3;
            LABEL_269:
                AT(uint32, arg_1, 180) = value_78;
                return 0;
            }
        LABEL_311:
            bits_33 = get_bits(arg_1, 6) + 1;
            AT(uint32, arg_1, 504) = bits_33;
            if (AT(int, arg_1, 1848) >= 0) {
                setup_malloc_19 = setup_malloc(arg_1, 48 * bits_33);
                AT(uint64, arg_1, 512) = setup_malloc_19;
                if (!setup_malloc_19)
                    goto LABEL_390;
                memset(setup_malloc_19, 0, 48LL * AT(int, arg_1, 504));
                if (AT(int, arg_1, 504) > 0) {
                    value_130 = 0;
                    srce = (uint8 *)&loc_B;
                    do {
                        value_95 = AT(uint64, arg_1, 512);
                        if ((uint32)get_bits(arg_1, 16))
                            goto LABEL_30;
                        pointer_12 = (int64 *)(value_95 + 48 * value_130);
                        setup_malloc_20 = setup_malloc(arg_1, 3 * AT(uint32, arg_1, 4));
                        *pointer_12 = (int64)setup_malloc_20;
                        if (!setup_malloc_20)
                            goto LABEL_390;
                        if ((uint32)get_bits(arg_1, 1))
                            bits_34 = get_bits(arg_1, 4) + 1;
                        else
                            bits_34 = 1;
                        *((uint8 *)pointer_12 + 10) = bits_34;
                        if ((uint32)get_bits(arg_1, 1)) {
                            bits_35 = get_bits(arg_1, 8) + 1;
                            *((uint16 *)pointer_12 + 4) = bits_35;
                            value_96 = AT(uint32, arg_1, 4);
                            if (value_96 < bits_35)
                                goto LABEL_30;
                            if (bits_35) {
                                value_97 = 0;
                                value_98 = 0;
                                do {
                                    ilog_3 = ilog(value_96 - 1);
                                    *(uint8 *)(*pointer_12 + value_97) = get_bits(arg_1, ilog_3);
                                    ilog_4 = ilog(AT(uint32, arg_1, 4) - 1);
                                    bits_36 = get_bits(arg_1, ilog_4);
                                    value_99 = *pointer_12;
                                    *(uint8 *)(*pointer_12 + value_97 + 1) = bits_36;
                                    if (AT(int, arg_1, 1848) < 0)
                                        goto LABEL_365;
                                    value_100 = AT(uint8, value_99, value_97);
                                    value_96 = AT(uint32, arg_1, 4);
                                    if (value_96 <= value_100 || value_96 <= (uint32)bits_36 || (uint8)value_100 == bits_36)
                                        goto LABEL_30;
                                    ++value_98;
                                    value_97 += 3;
                                } while (value_98 < *((uint16 *)pointer_12 + 4));
                            }
                        } else {
                            *((uint16 *)pointer_12 + 4) = 0;
                        }
                        if ((uint32)get_bits(arg_1, 2))
                            goto LABEL_30;
                        value_101 = *((uint8 *)pointer_12 + 10);
                        value_102 = AT(uint32, arg_1, 4);
                        if (value_101 > 1u) {
                            if ((int)value_102 <= 0) {
                            LABEL_342:
                                text_6 = &srce[value_95];
                                value_108 = 0;
                                while (1) {
                                    get_bits(arg_1, 8);
                                    text_6[value_108] = get_bits(arg_1, 8);
                                    bits_38 = get_bits(arg_1, 8);
                                    text_6[value_108 + 16] = bits_38;
                                    if (AT(uint32, arg_1, 216) <= (int)(uint8)text_6[value_108] || bits_38 >= AT(int, arg_1, 360))
                                        goto LABEL_30;
                                    if (++value_108 >= (uint64) * ((uint8 *)pointer_12 + 10))
                                        goto LABEL_346;
                                }
                            }
                            value_103 = 2;
                            value_104 = 0;
                            while (1) {
                                bits_37 = get_bits(arg_1, 4);
                                *(uint8 *)(*pointer_12 + value_103) = bits_37;
                                if (*((uint8 *)pointer_12 + 10) <= bits_37)
                                    goto LABEL_30;
                                ++value_104;
                                value_103 += 3;
                                if (value_104 >= AT(int, arg_1, 4))
                                    goto LABEL_342;
                            }
                        }
                        if ((int)value_102 > 0) {
                            value_105 = *pointer_12;
                            value_106 = 3 * value_102;
                            value_107 = 0;
                            do {
                                *(uint8 *)(value_105 + value_107 + 2) = 0;
                                value_107 += 3;
                            } while (value_106 != value_107);
                        }
                        if (value_101)
                            goto LABEL_342;
                    LABEL_346:
                        srce += 48;
                    } while (++value_130 < AT(int, arg_1, 504));
                }
                bits_39 = get_bits(arg_1, 6);
                AT(uint32, arg_1, 520) = bits_39 + 1;
                if (bits_39 >= 0x7FFFFFFF) {
                LABEL_354:
                    while ((uint32)get8_packet_raw(arg_1) != -1)
                        ;
                    AT(uint32, arg_1, 1304) = 0;
                    if (AT(int, arg_1, 4) <= 0) {
                    LABEL_361:
                        if (!(uint32)init_blocksize(arg_1, 0, AT(uint32, arg_1, 192)) ||
                            !(uint32)init_blocksize(arg_1, 1, AT(uint32, arg_1, 196)))
                            return 0;
                        value_112 = AT(uint32, arg_1, 196);
                        AT(uint64, arg_1, 184) = AT(uint64, arg_1, 192);
                        value_113 = AT(int, arg_1, 360);
                        if (value_113 <= 0) {
                            value_124 = 8;
                        } else {
                            value_114 = 0;
                            value_115 = 0;
                            pointer_14 = (uint32 *)(AT(uint64, arg_1, 496) + 8LL);
                            do {
                                value_123 = value_112;
                                if (*(uint16 *)(arg_1 + 2 * value_115 + 364) == 2)
                                    value_123 = value_112 * AT(uint32, arg_1, 4);
                                value_119 = value_123;
                                value_120 = *(pointer_14 - 2);
                                value_121 = value_119 / 2;
                                if (value_120 >= value_119 / 2)
                                    value_120 = value_119 / 2;
                                if (*(pointer_14 - 1) < value_121)
                                    value_121 = *(pointer_14 - 1);
                                value_122 = (value_121 - value_120) / *pointer_14;
                                if (value_122 > value_114)
                                    value_114 = value_122;
                                ++value_115;
                                pointer_14 += 8;
                            } while (value_113 != value_115);
                            value_124 = 8 * value_114 + 8;
                        }
                        value_125 = AT(uint32, arg_1, 4) * value_124;
                        if (2 * value_112 > value_125)
                            value_125 = 2 * value_112;
                        AT(uint32, arg_1, 12) = value_125;
                        if (!AT(uint64, arg_1, 152))
                            goto LABEL_391;
                        value_126 = AT(uint32, arg_1, 172);
                        if ((uint32)value_126 != AT(uint32, arg_1, 160))
                            assert_fail("start_decoder", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 4273,
                                        "f->temp_offset == f->alloc.alloc_buffer_length_in_bytes");
                        if ((uint64)value_125 + AT(int, arg_1, 168) + 1928 <= value_126) {
                        LABEL_391:
                            if (AT(uint32, arg_1, 1832) == -1) {
                                value_127 = AT(uint64, arg_1, 64);
                                if (value_127)
                                    value_128 = value_127 - AT(uint32, arg_1, 72);
                                else
                                    value_128 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
                                AT(uint32, arg_1, 96) = value_128;
                            } else {
                                AT(uint32, arg_1, 96) = 0;
                            }
                            return 1;
                        }
                    } else {
                        value_110 = 0;
                        while (1) {
                            *(uint64 *)(arg_1 + 8 * value_110 + 920) = setup_malloc(arg_1, 4 * AT(uint32, arg_1, 196));
                            setup_malloc_21 = setup_malloc(arg_1, 2 * AT(uint32, arg_1, 196));
                            value_111 = value_134;
                            *(uint64 *)(arg_1 + 8 * value_110 + 1176) = setup_malloc_21;
                            setup_malloc_22 = setup_malloc(arg_1, value_111);
                            *(uint64 *)(arg_1 + 8 * value_110 + 1312) = setup_malloc_22;
                            pointer_13 = *(void **)(arg_1 + 8 * value_110 + 920);
                            if (!pointer_13 || !*(uint64 *)(arg_1 + 8 * value_110 + 1176) || !setup_malloc_22)
                                break;
                            memset(pointer_13, 0, 4LL * AT(int, arg_1, 196));
                            if (++value_110 >= AT(int, arg_1, 4))
                                goto LABEL_361;
                        }
                    }
                    goto LABEL_390;
                }
                bits_40 = (uint16 *)(arg_1 + 528);
                value_109 = 0;
                while (1) {
                    *((uint8 *)bits_40 - 4) = get_bits(arg_1, 1);
                    *(bits_40 - 1) = get_bits(arg_1, 16);
                    *bits_40 = get_bits(arg_1, 16);
                    bits_41 = get_bits(arg_1, 8);
                    *((uint8 *)bits_40 - 3) = bits_41;
                    if (AT(int, arg_1, 1848) < 0)
                        break;
                    if (*(bits_40 - 1) || *bits_40 || bits_41 >= AT(int, arg_1, 504))
                        goto LABEL_30;
                    ++value_109;
                    bits_40 += 3;
                    if (value_109 >= AT(int, arg_1, 520))
                        goto LABEL_354;
                }
            }
        }
        goto LABEL_365;
    }
    LOW32(wide_1) = 1;
    DWORD1(wide_1) = 1;
    DWORD2(wide_1) = 1;
    HIGH32(wide_1) = 1;
    LOW32(wide_2) = 1;
    DWORD1(wide_2) = 1;
    DWORD2(wide_2) = 1;
    HIGH32(wide_2) = 1;
    LOW32(wide_3) = 1;
    DWORD1(wide_3) = 1;
    DWORD2(wide_3) = 1;
    HIGH32(wide_3) = 1;
    value_135 = 0;
    wide_19 = wide_1;
    *(uint128 *)vector_49.m256_f32 = wide_2;
    *(uint128 *)&vector_49.m256_f32[4] = wide_3;
    while (1) {
        pointer_15 = (uint32 *)(AT(uint64, arg_1, 208) + 2120 * value_135);
        if ((uint8)get_bits(arg_1, 8) != 66 || (uint8)get_bits(arg_1, 8) != 67 || (uint8)get_bits(arg_1, 8) != 86)
            goto LABEL_30;
        bits_3 = get_bits(arg_1, 8);
        *pointer_15 = ((uint32)get_bits(arg_1, 8) << 8) | bits_3;
        bits_4 = get_bits(arg_1, 8);
        bits_5 = get_bits(arg_1, 8);
        pointer_15[1] = ((uint32)get_bits(arg_1, 8) << 16) | (uint16)(bits_5 << 8) | bits_4;
        bits_6 = get_bits(arg_1, 1);
        if (bits_6)
            bits_7 = 0;
        else
            bits_7 = get_bits(arg_1, 1);
        *((uint8 *)pointer_15 + 27) = bits_7;
        value_10 = pointer_15[1];
        if (!*pointer_15) {
            if (value_10)
                goto LABEL_30;
        LABEL_78:
            value_10 = 0;
            goto LABEL_79;
        }
        if (!value_10)
            goto LABEL_78;
        if (0x40000 / value_10 < (int)*pointer_15)
            goto LABEL_30;
    LABEL_79:
        if (AT(int, arg_1, 1848) < 0)
            goto LABEL_365;
        if (bits_7) {
            src = setup_temp_malloc(arg_1, value_10);
            AT(uint64, arg_1, 1896) = src;
        } else {
            src = setup_malloc(arg_1, value_10);
            *((uint64 *)pointer_15 + 1) = src;
        }
        if (!src)
            goto LABEL_390;
        value_133 = (int64)(pointer_15 + 1);
        if (!bits_6) {
            value_15 = 0;
            LOW32(value_11) = *(uint32 *)value_133;
            if (*(int *)value_133 <= 0)
                goto LABEL_102;
            value_16 = 0;
            while (1) {
                if (*((uint8 *)pointer_15 + 27)) {
                    bits_10 = get_bits(arg_1, 1);
                    if (AT(int, arg_1, 1848) < 0)
                        goto LABEL_365;
                    if (!bits_10) {
                        src[value_16] = -1;
                        goto LABEL_94;
                    }
                } else if (AT(int, arg_1, 1848) < 0) {
                    goto LABEL_365;
                }
                bits_11 = get_bits(arg_1, 5) + 1;
                src[value_16] = bits_11;
                if (bits_11 == 32)
                    goto LABEL_30;
                ++value_15;
            LABEL_94:
                ++value_16;
                value_11 = *(int *)value_133;
                if (value_16 >= value_11)
                    goto LABEL_102;
            }
        }
        bits_8 = get_bits(arg_1, 5);
        LOW32(value_11) = *(uint32 *)value_133;
        if (*(int *)value_133 > 0) {
            value_12 = bits_8 + 1;
            value_13 = 0;
            do {
                ilog_2 = ilog((int)value_11 - value_13);
                bits_9 = get_bits(arg_1, ilog_2);
                if (AT(int, arg_1, 1848) < 0)
                    goto LABEL_365;
                if (value_12 >= 32)
                    goto LABEL_30;
                value_14 = bits_9 + value_13;
                if (bits_9 + value_13 > *(uint32 *)value_133)
                    goto LABEL_30;
                memset(&src[value_13], value_12++, bits_9);
                value_13 = value_14;
                LOW32(value_11) = *(uint32 *)value_133;
            } while (value_14 < *(uint32 *)value_133);
        }
        value_15 = 0;
    LABEL_102:
        if (!*((uint8 *)pointer_15 + 27))
            goto LABEL_119;
        if (value_15 >= (int)value_11 >> 2) {
            if ((int)value_11 > AT(uint32, arg_1, 16))
                AT(uint32, arg_1, 16) = value_11;
            setup_malloc_7 = setup_malloc(arg_1, value_11);
            *((uint64 *)pointer_15 + 1) = setup_malloc_7;
            if (!setup_malloc_7)
                goto LABEL_390;
            pointer_1 = (int *)value_133;
            memcpy(setup_malloc_7, src, *(int *)value_133);
            value_19 = *pointer_1;
            pointer_2 = *(void **)(arg_1 + 1896);
            AT(uint64, arg_1, 1896) = 0;
            if (AT(uint64, arg_1, 152))
                AT(uint32, arg_1, 172) += (value_19 + 7) & 0xFFFFFFF8;
            else
                free_thunk(pointer_2);
            pointer_3 = (uint8 *)*((uint64 *)pointer_15 + 1);
            *((uint8 *)pointer_15 + 27) = 0;
            src = pointer_3;
        LABEL_119:
            value_22 = *(int *)value_133;
            if (value_22 <= 0) {
                value_24 = 0;
            } else {
                if ((uint32)value_22 < 4) {
                    value_23 = 0;
                    value_24 = 0;
                    goto LABEL_132;
                }
                if ((uint32)value_22 >= 0x20) {
                    *(uint128 *)vector_1.m256i_i8 = 0u;
                    vector_1.m256i_i64[2] = 0;
                    vector_1.m256i_i64[3] = 0;
                    value_25 = 0;
                    *(uint128 *)vector_2.m256i_i8 = 0u;
                    vector_2.m256i_i64[2] = 0;
                    vector_2.m256i_i64[3] = 0;
                    *(uint128 *)vector_3.m256i_i8 = 0u;
                    vector_3.m256i_i64[2] = 0;
                    vector_3.m256i_i64[3] = 0;
                    *(uint128 *)vector_4.m256i_i8 = 0u;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    value_23 = value_22 & 0x7FFFFFE0;
                    do {
                        wide_4 = *(uint128 *)vector_49.m256_f32;
                        wide_5 = *(uint128 *)&vector_49.m256_f32[4];
                        vector_5 = (Vec128) * (uint64 *)&src[value_25];
                        vector_6 = (Vec128) * (uint64 *)&src[value_25 + 8];
                        vector_7 = (Vec128) * (uint64 *)&src[value_25 + 16];
                        vector_8 = (Vec128) * (uint64 *)&src[value_25 + 24];
                        value_25 += 32;
                        vector_9 = v_paddb((Vec128)vorbis_block_ab65d0, vector_5);
                        vector_10 = v_paddb((Vec128)vorbis_block_ab65d0, vector_6);
                        vector_11 = v_paddb((Vec128)vorbis_block_ab65d0, vector_7);
                        vector_12 = v_paddb((Vec128)vorbis_block_ab65d0, vector_8);
                        vector_13 = v_pmaxub((Vec128)vorbis_block_ab8050, vector_9);
                        vector_14 = v_pcmpeqb(vector_13, vector_9);
                        vector_15 = v_pcmpeqd(vector_13, vector_13);
                        vector_16 = v256_pmovzxbd((Vec128)(*(uint128 *)&vector_15 ^ *(uint128 *)&vector_14));
                        *(uint64 *)&wide_6 = *(uint64 *)vector_49.m256_f32 & vector_16.m256i_i64[0];
                        *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_4 + 1) & vector_16.m256i_i64[1];
                        *(uint64 *)&wide_7 = *(uint64 *)&vector_49.m256_f32[4] & vector_16.m256i_i64[2];
                        *((uint64 *)&wide_7 + 1) = *((uint64 *)&wide_5 + 1) & vector_16.m256i_i64[3];
                        *(uint128 *)vector_16.m256i_i8 = wide_6;
                        *(uint128 *)&vector_16.m256i_u64[2] = wide_7;
                        vector_1 = v256_paddd(vector_1, vector_16);
                        vector_17 = v256_pmovzxbd(
                            (Vec128)(*(uint128 *)&vector_15 ^
                                     *(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_10, v_pmaxub((Vec128)vorbis_block_ab8050, vector_10)))));
                        vector_18 = v256_pmovzxbd(
                            (Vec128)(*(uint128 *)&vector_15 ^
                                     *(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_11, v_pmaxub((Vec128)vorbis_block_ab8050, vector_11)))));
                        *(uint64 *)&wide_8 = *(uint64 *)vector_49.m256_f32 & vector_17.m256i_i64[0];
                        *((uint64 *)&wide_8 + 1) = *((uint64 *)&wide_4 + 1) & vector_17.m256i_i64[1];
                        *(uint64 *)&wide_9 = *(uint64 *)&vector_49.m256_f32[4] & vector_17.m256i_i64[2];
                        *((uint64 *)&wide_9 + 1) = *((uint64 *)&wide_5 + 1) & vector_17.m256i_i64[3];
                        *(uint128 *)vector_17.m256i_i8 = wide_8;
                        *(uint128 *)&vector_17.m256i_u64[2] = wide_9;
                        vector_2 = v256_paddd(vector_2, vector_17);
                        *(uint64 *)&wide_10 = *(uint64 *)vector_49.m256_f32 & vector_18.m256i_i64[0];
                        *((uint64 *)&wide_10 + 1) = *((uint64 *)&wide_4 + 1) & vector_18.m256i_i64[1];
                        *(uint64 *)&wide_11 = *(uint64 *)&vector_49.m256_f32[4] & vector_18.m256i_i64[2];
                        *((uint64 *)&wide_11 + 1) = *((uint64 *)&wide_5 + 1) & vector_18.m256i_i64[3];
                        *(uint128 *)vector_17.m256i_i8 = wide_10;
                        *(uint128 *)&vector_17.m256i_u64[2] = wide_11;
                        vector_3 = v256_paddd(vector_3, vector_17);
                        vector_19 = v256_pmovzxbd(
                            (Vec128)(*(uint128 *)&vector_15 ^
                                     *(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_12, v_pmaxub((Vec128)vorbis_block_ab8050, vector_12)))));
                        *(uint64 *)&wide_12 = *(uint64 *)vector_49.m256_f32 & vector_19.m256i_i64[0];
                        *((uint64 *)&wide_12 + 1) = *((uint64 *)&wide_4 + 1) & vector_19.m256i_i64[1];
                        *(uint64 *)&wide_13 = *(uint64 *)&vector_49.m256_f32[4] & vector_19.m256i_i64[2];
                        *((uint64 *)&wide_13 + 1) = *((uint64 *)&wide_5 + 1) & vector_19.m256i_i64[3];
                        *(uint128 *)vector_19.m256i_i8 = wide_12;
                        *(uint128 *)&vector_19.m256i_u64[2] = wide_13;
                        vector_4 = v256_paddd(vector_4, vector_19);
                    } while (value_23 != value_25);
                    vector_20 = v256_paddd(vector_4, v256_paddd(vector_3, v256_paddd(vector_2, vector_1)));
                    vector_21 = v_paddd(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2]);
                    vector_22 = v_paddd(vector_21, v_pshufd(vector_21, 238));
                    value_24 = v_paddd(vector_22, v_pshufd(vector_22, 85)).m128i_u32[0];
                    if ((uint32)value_23 != (uint32)value_22) {
                        if ((value_22 & 0x1C) == 0)
                            goto LABEL_132;
                        goto LABEL_129;
                    }
                } else {
                    value_23 = 0;
                    value_24 = 0;
                LABEL_129:
                    vector_23 = (Vec128)value_24;
                    value_26 = value_23;
                    value_23 = value_22 & 0x7FFFFFFC;
                    do {
                        vector_24 = (Vec128) * (uint32 *)&src[value_26];
                        value_26 += 4;
                        vector_25 = v_paddb(vector_24, (Vec128)vorbis_block_ab8060);
                        vector_26 = v_pmaxub(vector_25, (Vec128)vorbis_block_ab63b0);
                        vector_23 = v_paddd(
                            vector_23,
                            (Vec128)(*(uint128 *)&PUT_DOWN(v_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_25, vector_26)) ^
                                                                               *(uint128 *)&PUT_DOWN(v_pcmpeqd(vector_26, vector_26))))) &
                                     wide_19));
                    } while (value_23 != value_26);
                    vector_27 = v_paddd(vector_23, v_pshufd(vector_23, 238));
                    value_24 = v_paddd(vector_27, v_pshufd(vector_27, 85)).m128i_u32[0];
                    if ((uint32)value_23 != (uint32)value_22) {
                        do
                        LABEL_132:
                            value_24 += (uint8)(src[value_23++] - 11) < 0xF4u;
                        while (value_22 != value_23);
                    }
                }
            }
            pointer_15[528] = value_24;
            setup_malloc_8 = setup_malloc(arg_1, 4 * (int)value_22);
            *((uint64 *)pointer_15 + 5) = setup_malloc_8;
            if (!setup_malloc_8)
                goto LABEL_390;
            value_17 = 0;
            value_20 = *(uint32 *)value_133;
            value_134 = (int64)(pointer_15 + 528);
            goto LABEL_135;
        }
        pointer_15[528] = value_15;
        value_134 = (int64)(pointer_15 + 528);
        if (value_15) {
            setup_malloc_6 = setup_malloc(arg_1, value_15);
            *((uint64 *)pointer_15 + 1) = setup_malloc_6;
            if (!setup_malloc_6)
                goto LABEL_390;
            setup_temp_malloc_2 = setup_temp_malloc(arg_1, 4 * pointer_15[528]);
            *((uint64 *)pointer_15 + 5) = setup_temp_malloc_2;
            AT(uint64, arg_1, 1904) = setup_temp_malloc_2;
            if (!setup_temp_malloc_2)
                goto LABEL_390;
            setup_temp_malloc_3 = setup_temp_malloc(arg_1, 4 * *(uint32 *)value_134);
            AT(uint64, arg_1, 1912) = setup_temp_malloc_3;
            if (!setup_temp_malloc_3)
                goto LABEL_390;
            value_17 = (int64)setup_temp_malloc_3;
            value_18 = 8 * *(uint32 *)value_134;
        } else {
            value_18 = 0;
            value_17 = 0;
        }
        value_20 = *(uint32 *)value_133;
        value_21 = value_20 + value_18;
        if (value_21 > AT(uint32, arg_1, 16))
            AT(uint32, arg_1, 16) = value_21;
    LABEL_135:
        if (!(uint32)compute_codewords(pointer_15, src, value_20, value_17))
            goto LABEL_30;
        if (*(uint32 *)value_134) {
            setup_malloc_9 = setup_malloc(arg_1, 4 * *(uint32 *)value_134 + 4);
            *((uint64 *)pointer_15 + 262) = setup_malloc_9;
            if (!setup_malloc_9)
                goto LABEL_390;
            setup_malloc_10 = setup_malloc(arg_1, 4 * pointer_15[528] + 4);
            *((uint64 *)pointer_15 + 263) = setup_malloc_10;
            if (!setup_malloc_10)
                goto LABEL_390;
            *((uint64 *)pointer_15 + 263) = setup_malloc_10 + 1;
            *setup_malloc_10 = -1;
            compute_sorted_huffman(pointer_15, src, value_17);
        }
        if (*((uint8 *)pointer_15 + 27)) {
            pointer_4 = *(void **)(arg_1 + 1912);
            value_27 = *(uint32 *)value_134;
            AT(uint64, arg_1, 1912) = 0;
            if (AT(uint64, arg_1, 152)) {
                AT(uint32, arg_1, 172) += (4 * value_27 + 7) & 0xFFFFFFF8;
                AT(uint64, arg_1, 1904) = 0;
            } else {
                free_thunk(pointer_4);
                value_28 = AT(uint64, arg_1, 152) == 0;
                pointer_5 = *(void **)(arg_1 + 1904);
                value_27 = *(uint32 *)value_134;
                AT(uint64, arg_1, 1904) = 0;
                if (value_28) {
                    free_thunk(pointer_5);
                    value_28 = AT(uint64, arg_1, 152) == 0;
                    pointer_6 = *(void **)(arg_1 + 1896);
                    value_29 = *(uint32 *)value_133;
                    AT(uint64, arg_1, 1896) = 0;
                    if (value_28) {
                        free_thunk(pointer_6);
                        goto LABEL_146;
                    }
                LABEL_145:
                    AT(uint32, arg_1, 172) += (value_29 + 7) & 0xFFFFFFF8;
                LABEL_146:
                    *((uint64 *)pointer_15 + 5) = 0;
                    goto LABEL_147;
                }
            }
            AT(uint32, arg_1, 172) += (4 * value_27 + 7) & 0xFFFFFFF8;
            value_29 = *(uint32 *)value_133;
            AT(uint64, arg_1, 1896) = 0;
            goto LABEL_145;
        }
    LABEL_147:
        compute_accelerated_huffman(pointer_15);
        bits_12 = get_bits(arg_1, 4);
        *((uint8 *)pointer_15 + 25) = bits_12;
        if (bits_12 >= 3u)
            goto LABEL_30;
        if (!bits_12)
            goto LABEL_194;
        bits_13 = get_bits(arg_1, 32);
        *((float *)pointer_15 + 4) = float32_unpack(bits_13);
        bits_14 = get_bits(arg_1, 32);
        *((float *)pointer_15 + 5) = float32_unpack(bits_14);
        *((uint8 *)pointer_15 + 24) = get_bits(arg_1, 4) + 1;
        *((uint8 *)pointer_15 + 26) = get_bits(arg_1, 1);
        value_30 = *pointer_15;
        value_31 = pointer_15[1];
        if (*((uint8 *)pointer_15 + 25) == 1) {
            lookup1_values_2 = lookup1_values(value_31, value_30);
            if (lookup1_values_2 < 0)
                goto LABEL_30;
        } else {
            lookup1_values_2 = value_31 * value_30;
        }
        pointer_15[7] = lookup1_values_2;
        if (!lookup1_values_2)
            goto LABEL_30;
        setup_temp_malloc_4 = setup_temp_malloc(arg_1, 2 * lookup1_values_2);
        AT(uint64, arg_1, 1920) = setup_temp_malloc_4;
        if (!setup_temp_malloc_4)
            goto LABEL_390;
        setup_temp_malloc_5 = setup_temp_malloc_4;
        LOW32(value_32) = pointer_15[7];
        if ((int)value_32 > 0)
            break;
    LABEL_159:
        if (*((uint8 *)pointer_15 + 25) == 1) {
            srca = *((uint8 *)pointer_15 + 27);
            if (!srca) {
                value_34 = *(uint32 *)value_133;
            LABEL_172:
                setup_malloc_12 = (float *)setup_malloc(arg_1, 4 * *pointer_15 * value_34);
                *((uint64 *)pointer_15 + 4) = setup_malloc_12;
                if (!setup_malloc_12)
                    goto LABEL_390;
                setup_malloc_13 = setup_malloc_12;
                pointer_7 = (int *)value_134;
                if (!srca)
                    pointer_7 = (int *)value_133;
                value_134 = *pointer_7;
                if (value_134 > 0) {
                    wide_16 = 0u;
                    value_37 = 0;
                    value_38 = *pointer_15;
                    value_39 = 4 * value_38;
                    value_40 = (int)value_38;
                    value_133 = value_38;
                    value_41 = -value_38;
                    value_136 = value_39;
                    do {
                        if (srca)
                            value_42 = *(uint32 *)(*((uint64 *)pointer_15 + 263) + 4 * value_37);
                        else
                            value_42 = value_37;
                        if ((int)value_133 > 0) {
                            value_43 = 1;
                            value_44 = 1;
                            value_45 = pointer_15[7];
                            value_46 = *((uint8 *)pointer_15 + 26);
                            do {
                                wide_17 = wide_16;
                                *(float *)&wide_17 = *(float *)&wide_16 +
                                                     (float)((float)((float)(uint16)setup_temp_malloc_5[value_42 / value_43 % value_45] *
                                                                     *((float *)pointer_15 + 5)) +
                                                             *((float *)pointer_15 + 4));
                                setup_malloc_13[value_44 - 1] = *(float *)&wide_17;
                                if (value_46)
                                    wide_16 = wide_17;
                                if (value_44 < value_40) {
                                    if (!is_mul_ok(value_43, value_45))
                                        goto LABEL_30;
                                    value_43 *= value_45;
                                }
                                value_47 = value_41 + value_44++ + 1;
                            } while (value_47 != 1);
                        }
                        setup_malloc_13 = (float *)((char *)setup_malloc_13 + value_136);
                        ++value_37;
                    } while (value_37 != value_134);
                }
                *((uint8 *)pointer_15 + 25) = 2;
                LOW32(value_32) = pointer_15[7];
                goto LABEL_191;
            }
            value_34 = *(uint32 *)value_134;
            if (*(uint32 *)value_134)
                goto LABEL_172;
        } else {
            setup_malloc_11 = (float *)setup_malloc(arg_1, 4 * (int)value_32);
            *((uint64 *)pointer_15 + 4) = setup_malloc_11;
            if (!setup_malloc_11)
                goto LABEL_390;
            value_32 = (int)pointer_15[7];
            if (value_32 > 0) {
                wide_14 = 0u;
                value_35 = 0;
                value_36 = *((uint8 *)pointer_15 + 26);
                do {
                    wide_15 = wide_14;
                    *(float *)&wide_15 =
                        *(float *)&wide_14 + (float)((float)((float)(uint16)setup_temp_malloc_5[value_35] * *((float *)pointer_15 + 5)) +
                                                     *((float *)pointer_15 + 4));
                    setup_malloc_11[value_35] = *(float *)&wide_15;
                    if (value_36)
                        wide_14 = wide_15;
                    ++value_35;
                } while (value_32 != value_35);
            }
        }
    LABEL_191:
        pointer_8 = *(void **)(arg_1 + 1920);
        AT(uint64, arg_1, 1920) = 0;
        if (AT(uint64, arg_1, 152))
            AT(uint32, arg_1, 172) += (2 * value_32 + 7) & 0xFFFFFFF8;
        else
            free_thunk(pointer_8);
    LABEL_194:
        value_48 = AT(int, arg_1, 200);
        if (++value_135 >= value_48)
            goto LABEL_195;
    }
    value_33 = 0;
    while (1) {
        bits_15 = get_bits(arg_1, *((uint8 *)pointer_15 + 24));
        if (AT(int, arg_1, 1848) < 0)
            break;
        setup_temp_malloc_5[value_33++] = bits_15;
        value_32 = (int)pointer_15[7];
        if (value_33 >= value_32)
            goto LABEL_159;
    }
LABEL_30:
    AT(uint32, arg_1, 180) = 20;
    return 0;
}

// Opens an Ogg Vorbis file by name.
int64 stb_vorbis_open_filename(const char *text_1, uint32 *pointer_1) {
    uint32 value_1;
    void *pointer_2;
    void *pointer_3;

    pointer_2 = fopen(text_1, "rb");
    if (pointer_2) {
        pointer_3 = pointer_2;
        value_1 = ftell(pointer_2);
        fseek(pointer_3, 0, 2);
        ftell(pointer_3);
        fseek(pointer_3, value_1, 0);
        return ((int64 (*)())stb_vorbis_open_file_section)((FILE *)pointer_3);
    } else {
        if (pointer_1)
            *pointer_1 = 6;
        return 0;
    }
}

extern Vec256 ymmword_AE84C0;

// Builds twiddle, window and bit reverse tables for a block size.
int64 init_blocksize(int64 arg_1, int64 arg_2, int arg_3) {
    Vec128 vector_1, vector_7, vector_18, vector_28, vector_39, vector_63, vector_64, vector_65, vector_69, vector_74, vector_75, vector_80;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38;
    int value_1, value_6, value_7, value_8, value_10, value_11, value_13, value_15, value_16, value_20, value_22, value_39, value_40,
        value_43;
    int value_45, value_47, value_52, value_55, value_64, value_68;
    uint32 value_2, value_3, value_19, value_51, value_54, value_62, value_63, value_69, value_70, value_72, value_73;
    uint64 value_4, malloc_thunk_2, value_9, value_24, value_25, value_26, value_27, value_66, value_71, value_74, value_75, value_76,
        value_77, value_78;
    uint64 value_79, value_80, value_81, value_82;
    int64 value_5, malloc_thunk_3, value_12, malloc_thunk_4, value_14, value_17, value_18, value_21, value_23, value_35, value_36, value_37,
        value_38, value_41;
    int64 value_42, value_44, value_46, malloc_thunk_5, value_48, value_49, value_50, result, malloc_thunk_6, value_53, value_57, value_58,
        value_59, value_60;
    int64 value_65, value_67, malloc_thunk_7;
    double amount_1, amount_2, amount_3, amount_5, amount_6, amount_7, amount_11, amount_14, amount_15, amount_16, amount_17, amount_18,
        amount_19, amount_20;
    double amount_21, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27, amount_28, amount_29, amount_30, amount_31,
        amount_32, amount_33, amount_34;
    double amount_35, amount_36, cosx, sinx, amount_37, amount_38, amount_39, amount_40, amount_41, amount_42, amount_43, amount_44,
        amount_45, amount_46;
    double amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57,
        amount_58, amount_59, amount_60;
    double amount_61, amount_62;
    float amount_4, amount_8, amount_9, amount_10, amount_12, amount_13;
    bool value_28, value_29, value_30, value_31, value_32, value_33, value_34;
    Vec256 vector_2, vector_3, vector_4, vector_9, vector_10, vector_11, vector_19, vector_20, vector_21, vector_22, vector_23, vector_29,
        vector_30, vector_45;
    Vec256 vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56,
        vector_57, vector_58, vector_59;
    Vec256 vector_5, vector_6, vector_8, vector_16, vector_17, vector_26, vector_27, vector_35, vector_40, vector_62, vector_68, vector_76,
        vector_77, vector_79;
    Vec256 vector_81, vector_82;
    Vec128 vector_12, vector_13, vector_24, vector_25, vector_31, vector_32, vector_44, vector_60, vector_61, vector_78;
    Vec256 vector_14, vector_15, vector_33, vector_34;
    Vec128 vector_36, vector_37, vector_38, vector_41, vector_42, vector_43, vector_66, vector_67, vector_70, vector_71, vector_72,
        vector_73;
    int32 value_56;
    uint32 value_61;

    value_1 = arg_3;
    value_2 = arg_3 & 0xFFFFFFFC;
    value_3 = (2 * arg_3) & 0xFFFFFFFC;
    value_73 = value_3;
    value_72 = value_3 - 2147483641;
    if (value_3 - 2147483641 >= 0x80000008) {
        value_5 = AT(uint64, arg_1, 152);
        arg_2 = (uint32)arg_2;
        value_6 = (value_3 + 7) & 0x7FFFFFF8;
        value_7 = value_6 + AT(uint32, arg_1, 8);
        if (value_5) {
            value_8 = AT(uint32, arg_1, 168);
            if (AT(uint32, arg_1, 172) < value_6 || AT(uint32, arg_1, 172) - value_6 < value_8) {
                value_9 = 0;
            } else {
                value_9 = value_5 + value_8;
                AT(uint32, arg_1, 168) = value_6 + value_8;
            }
            *(uint64 *)(arg_1 + 8LL * (uint32)arg_2 + 1472) = value_9;
            AT(uint32, arg_1, 8) = value_6 + value_7;
            value_10 = AT(uint32, arg_1, 168);
            if (AT(uint32, arg_1, 172) < value_6 || AT(uint32, arg_1, 172) - value_6 < value_10) {
                malloc_thunk_2 = 0;
                value_4 = value_9;
            } else {
                value_4 = value_9;
                malloc_thunk_2 = value_10 + value_5;
                AT(uint32, arg_1, 168) = value_10 + value_6;
            }
        } else {
            malloc_thunk_3 = malloc_thunk((uint32)value_6);
            value_1 = arg_3;
            *(uint64 *)(arg_1 + 8LL * (uint32)arg_2 + 1472) = malloc_thunk_3;
            AT(uint32, arg_1, 8) = value_6 + value_7;
            value_4 = malloc_thunk_3;
            arg_2 = (uint32)arg_2;
            malloc_thunk_2 = malloc_thunk((uint32)value_6);
        }
    } else {
        arg_2 = (uint32)arg_2;
        value_4 = 0;
        malloc_thunk_2 = 0;
        *(uint64 *)(arg_1 + 8LL * (uint32)arg_2 + 1472) = 0;
    }
    *(uint64 *)(arg_1 + 8 * arg_2 + 1488) = malloc_thunk_2;
    if (value_2 - 2147483641 >= 0x80000008) {
        value_11 = (value_2 + 7) & 0x7FFFFFF8;
        AT(uint32, arg_1, 8) += value_11;
        value_12 = AT(uint64, arg_1, 152);
        if (!value_12) {
            malloc_thunk_4 = malloc_thunk((uint32)value_11);
            goto LABEL_17;
        }
        value_13 = AT(uint32, arg_1, 168);
        if (AT(uint32, arg_1, 172) >= value_11 && AT(uint32, arg_1, 172) - value_11 >= value_13) {
            malloc_thunk_4 = value_13 + value_12;
            AT(uint32, arg_1, 168) = value_13 + value_11;
            goto LABEL_17;
        }
    }
    malloc_thunk_4 = 0;
LABEL_17:
    *(uint64 *)(arg_1 + 8 * arg_2 + 1504) = malloc_thunk_4;
    if (!value_4 || !malloc_thunk_2 || !malloc_thunk_4)
        goto LABEL_63;
    value_71 = value_4;
    malloc_thunk_7 = malloc_thunk_4;
    value_65 = arg_2;
    value_67 = arg_1;
    value_68 = value_1;
    value_64 = value_1 >> 3;
    value_70 = value_1 >> 2;
    if (value_1 >> 2 <= 0)
        goto LABEL_26;
    amount_1 = (double)value_1;
    amount_19 = (double)value_1;
    if (value_70 < 8) {
        value_14 = 0;
    LABEL_23:
        value_15 = 0;
        amount_2 = amount_1;
        goto LABEL_24;
    }
    value_23 = value_70 - 1;
    value_24 = malloc_thunk_2 + 8 * value_23 + 4;
    value_25 = malloc_thunk_2 + 8 * value_23 + 8;
    value_26 = value_4 + 8 * value_23 + 8;
    value_27 = value_4 + 8 * value_23 + 4;
    value_28 = value_4 + 4 < value_27;
    value_29 = value_4 < value_24;
    value_30 = malloc_thunk_2 < value_27;
    value_31 = malloc_thunk_2 + 4 < value_27;
    value_32 = value_4 + 4 < value_24;
    value_33 = malloc_thunk_2 + 4 < value_24;
    if (value_28 && value_4 < value_26 || value_30 && value_29 || value_31 && value_4 < value_25) {
        value_15 = 0;
        amount_2 = amount_1;
        value_14 = 0;
    LABEL_24:
        value_16 = value_14 + 1;
        value_17 = 0;
        value_66 = malloc_thunk_2 + 4 * value_14;
        value_18 = value_71 + 4 * value_14 + 4;
        value_19 = value_70 - value_15;
        value_20 = 4 * value_15;
        value_69 = value_19;
        do {
            ((long (*)())sincos)(&sinx, &cosx, (double)value_20 * 3.141592653589793 / amount_2, amount_2, 3.141592653589793,
                                 *(double *)&wide_1);
            HIGH32(amount_3) = HIGH32(cosx);
            *(float *)&amount_3 = cosx;
            amount_4 = sinx;
            *(uint32 *)(value_18 + 8 * value_17 - 4) = LOW32(amount_3);
            *(uint32 *)(value_18 + 8 * value_17) = LOW32(amount_4) ^ 0x80000000;
            ((long (*)())sincos)(&vector_80.m128_u16[4], &vector_80, (double)value_16 * 3.141592653589793 / amount_19 * 0.5, amount_3,
                                 3.141592653589793, *(double *)&wide_1);
            vector_1.m128_i32[0] = 1056964608;
            vector_1.m128_i32[1] = 1056964608;
            vector_1.m128_i32[2] = 1056964608;
            vector_1.m128_i32[3] = 1056964608;
            amount_2 = amount_19;
            value_16 += 2;
            value_20 += 4;
            *(uint64 *)(value_66 + 8 * value_17++) = v_mulps(v_cvtpd2ps(vector_80), vector_1).m128_u64[0];
        } while (value_69 != (uint32)value_17);
        goto LABEL_26;
    }
    value_14 = 0;
    if (malloc_thunk_2 < value_26 && value_32)
        goto LABEL_23;
    if (malloc_thunk_2 + 4 < value_26 && value_71 + 4 < value_25) {
        amount_2 = amount_1;
        value_15 = 0;
        goto LABEL_24;
    }
    amount_2 = amount_1;
    value_34 = value_33 && malloc_thunk_2 < value_25;
    value_15 = 0;
    if (value_34)
        goto LABEL_24;
    *(double *)&wide_2 = amount_1;
    *((double *)&wide_2 + 1) = amount_1;
    *(double *)&wide_3 = amount_1;
    *((double *)&wide_3 + 1) = amount_1;
    LOW32(wide_4) = 0x80000000;
    DWORD1(wide_4) = 0x80000000;
    DWORD2(wide_4) = 0x80000000;
    HIGH32(wide_4) = 0x80000000;
    LOW32(wide_5) = 0x80000000;
    DWORD1(wide_5) = 0x80000000;
    DWORD2(wide_5) = 0x80000000;
    HIGH32(wide_5) = 0x80000000;
    LOW32(wide_6) = 8;
    DWORD1(wide_6) = 8;
    DWORD2(wide_6) = 8;
    HIGH32(wide_6) = 8;
    LOW32(wide_7) = 8;
    DWORD1(wide_7) = 8;
    DWORD2(wide_7) = 8;
    HIGH32(wide_7) = 8;
    value_35 = 0;
    *(uint128 *)vector_79.m256_f32 = wide_2;
    *(uint128 *)&vector_79.m256_f32[4] = wide_3;
    vector_2 = (Vec256)block_ae9080;
    value_15 = value_70 & 0x7FFFFFF8;
    value_14 = 2 * (value_70 & 0x7FFFFFF8);
    *(uint128 *)vector_81.m256_f32 = wide_4;
    *(uint128 *)&vector_81.m256_f32[4] = wide_5;
    *(uint128 *)vector_82.m256_f32 = wide_6;
    *(uint128 *)&vector_82.m256_f32[4] = wide_7;
    do {
        vector_68 = (Vec256)vector_2;
        vector_3.m256i_i64[0] = 0x400921FB54442D18LL;
        vector_3.m256i_i64[1] = 0x400921FB54442D18LL;
        vector_3.m256i_i64[2] = 0x400921FB54442D18LL;
        vector_3.m256i_i64[3] = 0x400921FB54442D18LL;
        vector_4 = v256_pslld(vector_2, 2);
        vector_5 = (Vec256)v256_divpd(v256_mulpd(v256_cvtdq2pd(*(Vec128 *)vector_4.m256i_i8), (Vec256)vector_3), (Vec256)vector_79);
        vector_6 = (Vec256)v256_divpd(v256_mulpd(v256_cvtdq2pd(*(Vec128 *)&vector_4.m256i_u64[2]), (Vec256)vector_3), (Vec256)vector_79);
        ((long (*)())sincos)(&amount_51, &amount_50, *(double *)vector_6.m256_f32, *(double *)vector_5.m256_f32, 3.141592653589793,
                             *(double *)vector_79.m256_f32);
        amount_17 = amount_50;
        ((long (*)())sincos)(&amount_52, &value_80, *(double *)v_permilpd(*(Vec128 *)vector_6.m256_f32, 1).m128i_i64,
                             *(double *)vector_5.m256_f32, 3.141592653589793, *(double *)vector_79.m256_f32);
        *(double *)vector_7.m128_u64 = amount_17;
        vector_7.m128_u64[1] = value_80;
        ((long (*)())sincos)(&amount_54, &amount_53, *(double *)&vector_6.m256_f32[4], *(double *)vector_5.m256_f32, 3.141592653589793,
                             *(double *)vector_79.m256_f32);
        ((long (*)())sincos)(&amount_56, &amount_55, *(double *)v_permilpd(*(Vec128 *)&vector_6.m256_f32[4], 1).m128i_i64,
                             *(double *)vector_5.m256_f32, 3.141592653589793, *(double *)vector_79.m256_f32);
        amount_6 = amount_17;
        vector_64 = vector_7;
        ((long (*)())sincos)(&amount_58, &amount_57, *(double *)vector_5.m256_f32, amount_17, 3.141592653589793,
                             *(double *)vector_79.m256_f32);
        amount_18 = amount_57;
        ((long (*)())sincos)(&amount_59, &value_81, *(double *)v_permilpd(*(Vec128 *)vector_5.m256_f32, 1).m128i_i64,
                             *(double *)vector_7.m128_u64, 3.141592653589793, *(double *)vector_79.m256_f32);
        *(double *)vector_7.m128_u64 = amount_18;
        vector_7.m128_u64[1] = value_81;
        vector_74 = vector_7;
        ((long (*)())sincos)(&amount_61, &amount_60, *(double *)&vector_5.m256_f32[4], amount_6, 3.141592653589793,
                             *(double *)vector_79.m256_f32);
        amount_14 = amount_60;
        ((long (*)())sincos)(&amount_62, &value_82, *(double *)v_permilpd(*(Vec128 *)&vector_5.m256_f32[4], 1).m128i_i64, amount_6,
                             3.141592653589793, *(double *)vector_79.m256_f32);
        *(double *)vector_7.m128_u64 = amount_14;
        *(double *)&wide_8 = amount_54;
        *(double *)&wide_9 = amount_61;
        vector_7.m128_u64[1] = value_82;
        *((double *)&wide_8 + 1) = amount_56;
        *((double *)&wide_9 + 1) = amount_62;
        *(Vec128 *)vector_6.m256_f32 = vector_74;
        *(Vec128 *)&vector_6.m256_f32[4] = vector_7;
        *(Vec128 *)vector_6.m256_f32 = v256_cvtpd2ps(vector_6);
        *(Vec128 *)&vector_6.m256_f32[4] = v_cvtpd2ps(vector_64);
        *(double *)&wide_10 = amount_51;
        *((double *)&wide_10 + 1) = amount_52;
        *(uint128 *)vector_5.m256_f32 = wide_10;
        *(uint128 *)&vector_5.m256_f32[4] = wide_8;
        *(double *)&wide_8 = amount_58;
        *((double *)&wide_8 + 1) = amount_59;
        *(uint128 *)vector_3.m256i_i8 = wide_8;
        *(uint128 *)&vector_3.m256i_u64[2] = wide_9;
        *(Vec128 *)&vector_5.m256_f32[4] = v256_cvtpd2ps(vector_5);
        *(uint128 *)vector_5.m256_f32 = *(uint128 *)&PUT_DOWN(v256_cvtpd2ps((Vec256)vector_3)) ^ *(uint128 *)vector_81.m256_f32;
        *(uint128 *)&vector_5.m256_f32[4] ^= *(uint128 *)&vector_81.m256_f32[4];
        vector_8 = v256_unpckhps(vector_6, vector_5);
        vector_9 = (Vec256)v256_unpcklps(vector_6, vector_5);
        vector_10 = v256_perm2f128(vector_9, (Vec256)vector_8, 32);
        vector_11 = v256_perm2f128(vector_9, (Vec256)vector_8, 49);
        *(uint64 *)vector_8.m256_f32 = 0x400921FB54442D18LL;
        *(uint64 *)&vector_8.m256_f32[2] = 0x400921FB54442D18LL;
        *(uint64 *)&vector_8.m256_f32[4] = 0x400921FB54442D18LL;
        *(uint64 *)&vector_8.m256_f32[6] = 0x400921FB54442D18LL;
        *(Vec256 *)(value_71 + 4 * value_35 + 32) = vector_11;
        *(Vec256 *)(value_71 + 4 * value_35) = vector_10;
        vector_11.m256i_i32[0] = value_35;
        vector_11.m256i_i32[1] = value_35;
        vector_11.m256i_i32[2] = value_35;
        vector_11.m256i_i32[3] = value_35;
        vector_11.m256i_i32[4] = value_35;
        vector_11.m256i_i32[5] = value_35;
        vector_11.m256i_i32[6] = value_35;
        vector_11.m256i_i32[7] = value_35;
        vector_12.m128i_i64[0] = vector_11.m256i_i64[0] | 0x300000001LL;
        vector_12.m128i_i64[1] = vector_11.m256i_i64[1] | 0x700000005LL;
        vector_13.m128i_i64[0] = vector_11.m256i_i64[2] | 0xB00000009LL;
        vector_13.m128i_i64[1] = vector_11.m256i_i64[3] | 0xF0000000DLL;
        vector_14 = v256_mulpd(v256_cvtdq2pd(vector_12), (Vec256)vector_8);
        vector_15 = v256_divpd(v256_mulpd(v256_cvtdq2pd(vector_13), (Vec256)vector_8), (Vec256)vector_79);
        *(uint64 *)vector_8.m256_f32 = 0x3FE0000000000000LL;
        *(uint64 *)&vector_8.m256_f32[2] = 0x3FE0000000000000LL;
        *(uint64 *)&vector_8.m256_f32[4] = 0x3FE0000000000000LL;
        *(uint64 *)&vector_8.m256_f32[6] = 0x3FE0000000000000LL;
        vector_62 = (Vec256)v256_mulpd(v256_divpd(vector_14, (Vec256)vector_79), (Vec256)vector_8);
        vector_16 = (Vec256)v256_mulpd(vector_15, (Vec256)vector_8);
        ((long (*)())sincos)(&amount_44, &amount_43, *(double *)vector_16.m256_f32, vector_15.m256d_f64[0], 0.5, *(double *)&wide_9);
        *(double *)vector_74.m128_u64 = amount_43;
        ((long (*)())sincos)(&amount_45, &value_79, *(double *)v_permilpd(*(Vec128 *)vector_16.m256_f32, 1).m128i_i64,
                             vector_15.m256d_f64[0], 0.5, *(double *)&wide_9);
        vector_7.m128_u64[0] = vector_74.m128_u64[0];
        vector_7.m128_u64[1] = value_79;
        ((long (*)())sincos)(&amount_47, &amount_46, *(double *)&vector_16.m256_f32[4], vector_15.m256d_f64[0], 0.5, *(double *)&wide_9);
        ((long (*)())sincos)(&amount_49, &amount_48, *(double *)v_permilpd(*(Vec128 *)&vector_16.m256_f32[4], 1).m128i_i64,
                             vector_15.m256d_f64[0], 0.5, *(double *)&wide_9);
        *(uint64 *)&wide_10 = vector_74.m128_u64[0];
        vector_65 = vector_7;
        ((long (*)())sincos)(&amount_38, &amount_37, *(double *)vector_62.m256_f32, *(double *)vector_74.m128_u64, 0.5, *(double *)&wide_9);
        *(double *)vector_74.m128_u64 = amount_37;
        ((long (*)())sincos)(&amount_39, &value_77, *(double *)v_permilpd(*(Vec128 *)vector_62.m256_f32, 1).m128i_i64,
                             *(double *)vector_7.m128_u64, 0.5, *(double *)&wide_9);
        vector_7.m128_u64[0] = vector_74.m128_u64[0];
        vector_7.m128_u64[1] = value_77;
        vector_75 = vector_7;
        ((long (*)())sincos)(&amount_41, &amount_40, *(double *)&vector_62.m256_f32[4], *(double *)&wide_10, 0.5, *(double *)&wide_9);
        *(double *)vector_62.m256_f32 = amount_40;
        ((long (*)())sincos)(&amount_42, &value_78, *(double *)v_permilpd(*(Vec128 *)&vector_62.m256_f32[4], 1).m128i_i64,
                             *(double *)&wide_10, 0.5, *(double *)&wide_9);
        vector_7.m128_u64[0] = *(uint64 *)vector_62.m256_f32;
        *(double *)&wide_8 = amount_47;
        *(double *)&wide_9 = amount_41;
        vector_7.m128_u64[1] = value_78;
        *((double *)&wide_8 + 1) = amount_49;
        *((double *)&wide_9 + 1) = amount_42;
        *(Vec128 *)vector_16.m256_f32 = vector_75;
        *(Vec128 *)&vector_16.m256_f32[4] = vector_7;
        *(Vec128 *)vector_16.m256_f32 = v256_cvtpd2ps(vector_16);
        *(Vec128 *)&vector_16.m256_f32[4] = v_cvtpd2ps(vector_65);
        *(double *)&wide_10 = amount_44;
        *((double *)&wide_10 + 1) = amount_45;
        *(uint128 *)vector_15.m256d_f64 = wide_10;
        *(uint128 *)&vector_15.m256d_f64[2] = wide_8;
        *(double *)&wide_8 = amount_38;
        *((double *)&wide_8 + 1) = amount_39;
        *(uint128 *)vector_8.m256_f32 = wide_8;
        *(uint128 *)&vector_8.m256_f32[4] = wide_9;
        vector_17.m256_f32[0] = 0.5;
        vector_17.m256_f32[1] = 0.5;
        vector_17.m256_f32[2] = 0.5;
        vector_17.m256_f32[3] = 0.5;
        vector_17.m256_f32[4] = 0.5;
        vector_17.m256_f32[5] = 0.5;
        vector_17.m256_f32[6] = 0.5;
        vector_17.m256_f32[7] = 0.5;
        wide_1 = *(uint128 *)vector_17.m256_f32;
        vector_18 = v256_cvtpd2ps((Vec256)vector_15);
        *(Vec128 *)vector_15.m256d_f64 = v256_cvtpd2ps(vector_8);
        *(Vec128 *)&vector_15.m256d_f64[2] = vector_18;
        vector_19 = (Vec256)v256_unpckhps(vector_16, (Vec256)vector_15);
        vector_1 = *(Vec128 *)vector_19.m256i_i8;
        vector_20 = (Vec256)v256_unpcklps(vector_16, (Vec256)vector_15);
        *(Vec256 *)(malloc_thunk_2 + 4 * value_35) = v256_mulps((Vec256)v256_perm2f128(vector_20, vector_19, 32), vector_17);
        *(Vec256 *)(malloc_thunk_2 + 4 * value_35 + 32) = v256_mulps((Vec256)v256_perm2f128(vector_20, vector_19, 49), vector_17);
        value_35 += 16;
        vector_2 = v256_paddd((Vec256)vector_68, (Vec256)vector_82);
    } while (value_14 != value_35);
    amount_2 = amount_19;
    if (value_15 != value_70)
        goto LABEL_24;
LABEL_26:
    if (value_64 <= 0)
        goto LABEL_44;
    if ((uint32)value_64 < 8) {
        value_21 = 0;
        value_22 = 0;
        amount_5 = (double)value_68;
    LABEL_42:
        value_37 = 0;
        value_38 = malloc_thunk_7 + 4 * value_21 + 4;
        value_39 = 2 * value_21 + 2;
        value_40 = value_64 - value_22;
        do {
            ((long (*)())sincos)(&amount_23, &amount_22, (double)value_39 * 3.141592653589793 / amount_5, amount_5,
                                 *(double *)vector_1.m128_u64, *(double *)&wide_1);
            value_39 += 4;
            amount_8 = amount_22;
            amount_9 = amount_23;
            *(float *)(value_38 + 8 * value_37 - 4) = amount_8;
            amount_5 = (double)value_68;
            *(uint32 *)(value_38 + 8 * value_37++) = LOW32(amount_9) ^ 0x80000000;
        } while (value_40 != (uint32)value_37);
        goto LABEL_44;
    }
    LOW32(wide_11) = 0x80000000;
    DWORD1(wide_11) = 0x80000000;
    DWORD2(wide_11) = 0x80000000;
    HIGH32(wide_11) = 0x80000000;
    LOW32(wide_12) = 0x80000000;
    DWORD1(wide_12) = 0x80000000;
    DWORD2(wide_12) = 0x80000000;
    HIGH32(wide_12) = 0x80000000;
    *(double *)&wide_13 = (double)value_68;
    *((double *)&wide_13 + 1) = (double)value_68;
    *(double *)&wide_14 = (double)value_68;
    *((double *)&wide_14 + 1) = (double)value_68;
    value_36 = 0;
    *(uint64 *)vector_81.m256_f32 = (uint32)value_64;
    value_21 = 2 * (value_64 & 0x7FFFFFF8u);
    *(uint128 *)vector_76.m256_f32 = wide_13;
    *(uint128 *)&vector_76.m256_f32[4] = wide_14;
    wide_37 = wide_11;
    wide_38 = wide_12;
    do {
        vector_21.m256i_i64[0] = 0x400921FB54442D18LL;
        vector_21.m256i_i64[1] = 0x400921FB54442D18LL;
        vector_21.m256i_i64[2] = 0x400921FB54442D18LL;
        vector_21.m256i_i64[3] = 0x400921FB54442D18LL;
        vector_22.m256i_i32[0] = value_36;
        vector_22.m256i_i32[1] = value_36;
        vector_22.m256i_i32[2] = value_36;
        vector_22.m256i_i32[3] = value_36;
        vector_22.m256i_i32[4] = value_36;
        vector_22.m256i_i32[5] = value_36;
        vector_22.m256i_i32[6] = value_36;
        vector_22.m256i_i32[7] = value_36;
        vector_23 = v256_paddd(vector_22, vector_22);
        vector_24.m128i_i64[0] = vector_23.m256i_i64[0] | 0x600000002LL;
        vector_24.m128i_i64[1] = vector_23.m256i_i64[1] | 0xE0000000ALL;
        vector_25.m128i_i64[0] = vector_23.m256i_i64[2] | 0x1600000012LL;
        vector_25.m128i_i64[1] = vector_23.m256i_i64[3] | 0x1E0000001ALL;
        vector_26 = (Vec256)v256_divpd(v256_mulpd(v256_cvtdq2pd(vector_24), (Vec256)vector_21), (Vec256)vector_76);
        vector_27 = (Vec256)v256_divpd(v256_mulpd(v256_cvtdq2pd(vector_25), (Vec256)vector_21), (Vec256)vector_76);
        ((long (*)())sincos)(&amount_31, &amount_30, *(double *)vector_27.m256_f32, *(double *)vector_26.m256_f32, 3.141592653589793,
                             *(double *)vector_76.m256_f32);
        amount_15 = amount_30;
        ((long (*)())sincos)(&amount_32, &value_76, *(double *)v_permilpd(*(Vec128 *)vector_27.m256_f32, 1).m128i_i64,
                             *(double *)vector_26.m256_f32, 3.141592653589793, *(double *)vector_76.m256_f32);
        *(double *)vector_28.m128_u64 = amount_15;
        vector_28.m128_u64[1] = value_76;
        ((long (*)())sincos)(&amount_34, &amount_33, *(double *)&vector_27.m256_f32[4], *(double *)vector_26.m256_f32, 3.141592653589793,
                             *(double *)vector_76.m256_f32);
        ((long (*)())sincos)(&amount_36, &amount_35, *(double *)v_permilpd(*(Vec128 *)&vector_27.m256_f32[4], 1).m128i_i64,
                             *(double *)vector_26.m256_f32, 3.141592653589793, *(double *)vector_76.m256_f32);
        amount_7 = amount_15;
        vector_63 = vector_28;
        ((long (*)())sincos)(&amount_25, &amount_24, *(double *)vector_26.m256_f32, amount_15, 3.141592653589793,
                             *(double *)vector_76.m256_f32);
        amount_16 = amount_24;
        ((long (*)())sincos)(&amount_26, &value_74, *(double *)v_permilpd(*(Vec128 *)vector_26.m256_f32, 1).m128i_i64,
                             *(double *)vector_28.m128_u64, 3.141592653589793, *(double *)vector_76.m256_f32);
        *(double *)vector_28.m128_u64 = amount_16;
        vector_28.m128_u64[1] = value_74;
        vector_69 = vector_28;
        ((long (*)())sincos)(&amount_28, &amount_27, *(double *)&vector_26.m256_f32[4], amount_7, 3.141592653589793,
                             *(double *)vector_76.m256_f32);
        amount_20 = amount_27;
        ((long (*)())sincos)(&amount_29, &value_75, *(double *)v_permilpd(*(Vec128 *)&vector_26.m256_f32[4], 1).m128i_i64, amount_7,
                             3.141592653589793, *(double *)vector_76.m256_f32);
        *(double *)vector_28.m128_u64 = amount_20;
        *(double *)&wide_15 = amount_34;
        *(double *)&wide_1 = amount_28;
        vector_28.m128_u64[1] = value_75;
        *((double *)&wide_15 + 1) = amount_36;
        *((double *)&wide_1 + 1) = amount_29;
        *(Vec128 *)vector_27.m256_f32 = vector_69;
        *(Vec128 *)&vector_27.m256_f32[4] = vector_28;
        *(Vec128 *)vector_27.m256_f32 = v256_cvtpd2ps(vector_27);
        *(Vec128 *)&vector_27.m256_f32[4] = v_cvtpd2ps(vector_63);
        *(double *)&wide_16 = amount_31;
        *((double *)&wide_16 + 1) = amount_32;
        *(uint128 *)vector_26.m256_f32 = wide_16;
        *(uint128 *)&vector_26.m256_f32[4] = wide_15;
        *(double *)&wide_15 = amount_25;
        *((double *)&wide_15 + 1) = amount_26;
        *(uint128 *)vector_21.m256i_i8 = wide_15;
        *(uint128 *)&vector_21.m256i_u64[2] = wide_1;
        *(Vec128 *)&vector_26.m256_f32[4] = v256_cvtpd2ps(vector_26);
        *(uint128 *)vector_26.m256_f32 = *(uint128 *)&PUT_DOWN(v256_cvtpd2ps((Vec256)vector_21)) ^ wide_37;
        *(uint128 *)&vector_26.m256_f32[4] ^= wide_38;
        vector_29 = (Vec256)v256_unpckhps(vector_27, vector_26);
        vector_1 = *(Vec128 *)vector_29.m256i_i8;
        vector_30 = (Vec256)v256_unpcklps(vector_27, vector_26);
        *(Vec256 *)(malloc_thunk_7 + 4 * value_36 + 32) = v256_perm2f128(vector_30, vector_29, 49);
        *(Vec256 *)(malloc_thunk_7 + 4 * value_36) = v256_perm2f128(vector_30, vector_29, 32);
        value_36 += 16;
    } while (value_21 != value_36);
    amount_5 = (double)value_68;
    value_22 = value_64 & 0x7FFFFFF8;
    if ((value_64 & 0x7FFFFFF8) != LOW32(vector_81.m256_f32[0]))
        goto LABEL_42;
LABEL_44:
    value_41 = arg_2;
    value_42 = 1520;
    if (value_72 < 0x80000008) {
        arg_1 = value_67;
    LABEL_62:
        *(uint64 *)(arg_1 + value_42 + 8 * value_41) = 0;
        goto LABEL_63;
    }
    arg_1 = value_67;
    value_43 = (value_73 + 7) & 0x7FFFFFF8;
    LOW32(amount_10) = value_43 + AT(uint32, value_67, 8);
    AT(float, value_67, 8) = amount_10;
    value_44 = AT(uint64, value_67, 152);
    if (value_44) {
        value_45 = AT(uint32, value_67, 168);
        if (AT(uint32, value_67, 172) < value_43 || AT(uint32, value_67, 172) - value_43 < value_45)
            goto LABEL_62;
        value_46 = value_44 + value_45;
        AT(uint32, value_67, 168) = value_45 + value_43;
    } else {
        malloc_thunk_5 = malloc_thunk((uint32)value_43);
        value_41 = arg_2;
        arg_1 = value_67;
        value_46 = malloc_thunk_5;
    }
    *(uint64 *)(arg_1 + 8 * value_41 + 1520) = value_46;
    if (!value_46) {
    LABEL_63:
        AT(uint32, arg_1, 180) = 3;
        return 0;
    }
    value_47 = value_68 >> 1;
    vector_81.m256_f32[0] = amount_10;
    if (value_68 >> 1 > 0) {
        value_48 = (uint32)value_47;
        amount_21 = (double)value_47;
        if ((uint32)value_47 < 4) {
            value_49 = 0;
            amount_11 = (double)value_47;
            do {
            LABEL_57:
                amount_12 = sin(((double)(int)value_49 + 0.5) / amount_11 * 0.5 * 3.141592653589793);
                amount_11 = amount_21;
                amount_13 = sin((float)(amount_12 * amount_12) * 1.570796326794897);
                *(float *)(value_46 + 4 * value_49++) = amount_13;
            } while (value_48 != value_49);
            goto LABEL_58;
        }
        *(double *)&wide_17 = (double)value_47;
        *((double *)&wide_17 + 1) = (double)value_47;
        *(double *)&wide_18 = (double)value_47;
        *((double *)&wide_18 + 1) = (double)value_47;
        vector_31.m128i_i32[0] = 4;
        vector_31.m128i_i32[1] = 4;
        vector_31.m128i_i32[2] = 4;
        vector_31.m128i_i32[3] = 4;
        *(uint64 *)vector_82.m256_f32 = value_44;
        value_50 = 0;
        value_49 = value_47 & 0x7FFFFFFC;
        *(uint128 *)vector_77.m256_f32 = wide_17;
        *(uint128 *)&vector_77.m256_f32[4] = wide_18;
        vector_32 = (Vec128)block_ab6780;
        do {
            vector_78 = vector_32;
            vector_33.m256d_f64[0] = 0.5;
            vector_33.m256d_f64[1] = 0.5;
            vector_33.m256d_f64[2] = 0.5;
            vector_33.m256d_f64[3] = 0.5;
            vector_34.m256d_f64[0] = 3.141592653589793;
            vector_34.m256d_f64[1] = 3.141592653589793;
            vector_34.m256d_f64[2] = 3.141592653589793;
            vector_34.m256d_f64[3] = 3.141592653589793;
            vector_35 = (Vec256)v256_mulpd(
                v256_mulpd(v256_divpd(v256_addpd(v256_cvtdq2pd(vector_32), vector_33), (Vec256)vector_77), vector_33), vector_34);
            vector_36 = *(Vec128 *)&vector_35.m256_f32[4];
            vector_36.m128d_f64[0] = sin(*(double *)&vector_35.m256_f32[4]);
            vector_70 = vector_36;
            vector_37 = (Vec128)v_permilpd(*(Vec128 *)&vector_35.m256_f32[4], 1);
            vector_37.m128d_f64[0] = sin(vector_37.m128d_f64[0]);
            vector_71 = v_unpcklpd(vector_70, vector_37);
            wide_19 = *(uint128 *)vector_35.m256_f32;
            vector_37.m128d_f64[1] = *((double *)&wide_19 + 1);
            vector_37.m128d_f64[0] = sin(*(double *)vector_35.m256_f32);
            vector_66 = vector_37;
            vector_38 = (Vec128)v_permilpd(*(Vec128 *)vector_35.m256_f32, 1);
            vector_38.m128d_f64[0] = sin(vector_38.m128d_f64[0]);
            *(Vec128 *)vector_35.m256_f32 = v_unpcklpd(vector_66, vector_38);
            vector_33.m256d_f64[0] = 1.570796326794897;
            vector_33.m256d_f64[1] = 1.570796326794897;
            vector_33.m256d_f64[2] = 1.570796326794897;
            vector_33.m256d_f64[3] = 1.570796326794897;
            *(Vec128 *)&vector_35.m256_f32[4] = vector_71;
            vector_39 = v256_cvtpd2ps(vector_35);
            vector_40 = (Vec256)v256_mulpd(v256_cvtps2pd((Vec128)v_mulps(vector_39, vector_39)), vector_33);
            vector_41 = *(Vec128 *)&vector_40.m256_f32[4];
            vector_41.m128d_f64[0] = sin(*(double *)&vector_40.m256_f32[4]);
            vector_72 = vector_41;
            vector_42 = (Vec128)v_permilpd(*(Vec128 *)&vector_40.m256_f32[4], 1);
            vector_42.m128d_f64[0] = sin(vector_42.m128d_f64[0]);
            vector_73 = v_unpcklpd(vector_72, vector_42);
            wide_20 = *(uint128 *)vector_40.m256_f32;
            vector_42.m128d_f64[1] = *((double *)&wide_20 + 1);
            vector_42.m128d_f64[0] = sin(*(double *)vector_40.m256_f32);
            vector_67 = vector_42;
            vector_43 = (Vec128)v_permilpd(*(Vec128 *)vector_40.m256_f32, 1);
            vector_43.m128d_f64[0] = sin(vector_43.m128d_f64[0]);
            *(Vec128 *)vector_40.m256_f32 = v_unpcklpd(vector_67, vector_43);
            *(Vec128 *)&vector_40.m256_f32[4] = vector_73;
            AT(Vec128, value_46, value_50) = v256_cvtpd2ps(vector_40);
            value_50 += 16;
            vector_32 = v_paddd(vector_78, vector_31);
        } while (16LL * (((uint32)value_48 >> 2) & 0x1FFFFFFF) != value_50);
        amount_11 = amount_21;
        value_44 = *(uint64 *)vector_82.m256_f32;
        if ((uint32)value_49 != (uint32)value_48)
            goto LABEL_57;
    }
LABEL_58:
    value_42 = 1536;
    if ((value_70 & 0xFFFFFFFE) - 2147483641 < 0x80000008) {
        arg_1 = value_67;
        value_41 = arg_2;
        goto LABEL_62;
    }
    arg_1 = value_67;
    value_41 = arg_2;
    value_51 = ((value_70 & 0xFFFFFFFE) + 7) & 0x7FFFFFF8;
    AT(uint32, value_67, 8) = value_51 + LOW32(vector_81.m256_f32[0]);
    if (value_44) {
        value_52 = AT(uint32, value_67, 168);
        if (AT(uint32, value_67, 172) < (int)value_51 || (int)(AT(uint32, value_67, 172) - value_51) < value_52)
            goto LABEL_62;
        value_53 = value_52 + value_44;
        AT(uint32, value_67, 168) = value_52 + value_51;
    } else {
        malloc_thunk_6 = malloc_thunk(value_51);
        value_41 = value_65;
        arg_1 = value_67;
        value_53 = malloc_thunk_6;
    }
    *(uint64 *)(arg_1 + 8 * value_41 + 1536) = value_53;
    if (!value_53)
        goto LABEL_63;
    if (value_68 < 0) {
        value_54 = value_64;
        value_55 = 0;
    } else {
        value_54 = value_64;
        if ((uint32)value_68 > 0x3FFF) {
            if ((uint32)value_68 > 0xFFFFFF) {
                if ((uint32)value_68 > 0x1FFFFFFF)
                    value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 30] + 30;
                else
                    value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 25] + 25;
            } else if ((uint32)value_68 > 0x7FFFF) {
                value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 20] + 20;
            } else {
                value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 15] + 15;
            }
        } else if ((uint32)value_68 > 0xF) {
            if ((uint32)value_68 > 0x1FF)
                value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 10] + 10;
            else
                value_55 = vorbis_data_ab8dd0[(uint32)value_68 >> 5] + 5;
        } else {
            value_55 = vorbis_data_ab8dd0[value_68];
        }
    }
    result = 1;
    if ((int)value_54 > 0) {
        value_56 = 36 - value_55;
        value_57 = value_54;
        if (value_54 < 4) {
            value_58 = 0;
            goto LABEL_94;
        }
        vector_44.m128i_i32[0] = value_56;
        if (value_54 >= 0x10) {
            vector_45 = (Vec256)block_ae7e60;
            vector_46 = (Vec256)block_ae9080;
            wide_21 = *(uint128 *)ymmword_AE84C0.m256_f32;
            wide_22 = *(uint128 *)&ymmword_AE84C0.m256_f32[4];
            vector_47.m256i_i32[0] = 16;
            vector_47.m256i_i32[1] = 16;
            vector_47.m256i_i32[2] = 16;
            vector_47.m256i_i32[3] = 16;
            vector_47.m256i_i32[4] = 16;
            vector_47.m256i_i32[5] = 16;
            vector_47.m256i_i32[6] = 16;
            vector_47.m256i_i32[7] = 16;
            vector_48.m256i_i32[0] = value_56;
            vector_48.m256i_i32[1] = value_56;
            vector_48.m256i_i32[2] = value_56;
            vector_48.m256i_i32[3] = value_56;
            vector_48.m256i_i32[4] = value_56;
            vector_48.m256i_i32[5] = value_56;
            vector_48.m256i_i32[6] = value_56;
            vector_48.m256i_i32[7] = value_56;
            value_59 = 0;
            *(uint128 *)vector_49.m256i_i8 = 0u;
            vector_49.m256i_i64[2] = 0;
            vector_49.m256i_i64[3] = 0;
            value_58 = value_54 & 0x7FFFFFF0;
            do {
                vector_50 = v256_pshufb(vector_46, (Vec256)block_aec8a0);
                vector_46 = v256_paddd(vector_47, vector_46);
                *(uint64 *)&wide_23 = vector_50.m256i_i64[0] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_23 + 1) = vector_50.m256i_i64[1] & *((uint64 *)&wide_21 + 1);
                *(uint64 *)&wide_24 = vector_50.m256i_i64[2] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_24 + 1) = vector_50.m256i_i64[3] & *((uint64 *)&wide_22 + 1);
                *(uint128 *)vector_51.m256i_i8 = wide_23;
                *(uint128 *)&vector_51.m256i_u64[2] = wide_24;
                vector_52 = v256_psrlw(vector_50, 4);
                *(uint64 *)&wide_25 = vector_52.m256i_i64[0] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_25 + 1) = vector_52.m256i_i64[1] & *((uint64 *)&wide_21 + 1);
                *(uint64 *)&wide_26 = vector_52.m256i_i64[2] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_26 + 1) = vector_52.m256i_i64[3] & *((uint64 *)&wide_22 + 1);
                *(uint128 *)vector_52.m256i_i8 = wide_25;
                *(uint128 *)&vector_52.m256i_u64[2] = wide_26;
                vector_53 = v256_pshufb((Vec256)vorbis_block_aeb140, vector_51);
                vector_54 = v256_pshufb((Vec256)vorbis_block_aec340, vector_52);
                *(uint64 *)&wide_27 = vector_53.m256i_i64[0] | vector_54.m256i_i64[0];
                *((uint64 *)&wide_27 + 1) = vector_53.m256i_i64[1] | vector_54.m256i_i64[1];
                *(uint64 *)&wide_28 = vector_53.m256i_i64[2] | vector_54.m256i_i64[2];
                *((uint64 *)&wide_28 + 1) = vector_53.m256i_i64[3] | vector_54.m256i_i64[3];
                *(uint128 *)vector_54.m256i_i8 = wide_27;
                *(uint128 *)&vector_54.m256i_u64[2] = wide_28;
                vector_55 = v256_pshufb(vector_45, (Vec256)block_aec8a0);
                vector_45 = v256_paddd(vector_47, vector_45);
                *(uint64 *)&wide_29 = vector_55.m256i_i64[0] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_29 + 1) = vector_55.m256i_i64[1] & *((uint64 *)&wide_21 + 1);
                *(uint64 *)&wide_30 = vector_55.m256i_i64[2] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_30 + 1) = vector_55.m256i_i64[3] & *((uint64 *)&wide_22 + 1);
                *(uint128 *)vector_56.m256i_i8 = wide_29;
                *(uint128 *)&vector_56.m256i_u64[2] = wide_30;
                vector_57 = v256_psrlw(vector_55, 4);
                *(uint64 *)&wide_31 = vector_57.m256i_i64[0] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_31 + 1) = vector_57.m256i_i64[1] & *((uint64 *)&wide_21 + 1);
                *(uint64 *)&wide_32 = vector_57.m256i_i64[2] & 0xF0F0F0F0F0F0F0FLL;
                *((uint64 *)&wide_32 + 1) = vector_57.m256i_i64[3] & *((uint64 *)&wide_22 + 1);
                *(uint128 *)vector_57.m256i_i8 = wide_31;
                *(uint128 *)&vector_57.m256i_u64[2] = wide_32;
                vector_58 = v256_pshufb((Vec256)vorbis_block_aeb140, vector_56);
                vector_59 = v256_pshufb((Vec256)vorbis_block_aec340, vector_57);
                *(uint64 *)&wide_33 = vector_58.m256i_i64[0] | vector_59.m256i_i64[0];
                *((uint64 *)&wide_33 + 1) = vector_58.m256i_i64[1] | vector_59.m256i_i64[1];
                *(uint64 *)&wide_34 = vector_58.m256i_i64[2] | vector_59.m256i_i64[2];
                *((uint64 *)&wide_34 + 1) = vector_58.m256i_i64[3] | vector_59.m256i_i64[3];
                *(uint128 *)vector_59.m256i_i8 = wide_33;
                *(uint128 *)&vector_59.m256i_u64[2] = wide_34;
                AT(Vec256, value_53, value_59) =
                    v256_psllw(v256_permq(v256_packusdw(v256_pblendw(v256_psrlvd(vector_54, vector_48), vector_49, 170),
                                                        v256_pblendw(v256_psrlvd(vector_59, vector_48), vector_49, 170)),
                                          216),
                               2);
                value_59 += 32;
            } while (32 * ((uint32)value_57 >> 4) != value_59);
            if ((uint32)value_58 == (uint32)value_57)
                return result;
            if ((value_57 & 0xC) == 0) {
                do {
                LABEL_94:
                    value_61 = swap_bytes32(value_58);
                    value_62 = (16 * (value_61 & 0xF0F0F0F)) | (value_61 >> 4) & 0xF0F0F0F;
                    value_63 = ((value_62 >> 2) & 0x33333333) + 4 * (value_62 & 0x33333333);
                    *(uint16 *)(value_53 + 2 * value_58++) =
                        4 * ((((value_63 >> 1) & 0x55555555) + 2 * (value_63 & 0x55555555)) >> value_56);
                } while (value_57 != value_58);
                return result;
            }
        } else {
            value_58 = 0;
        }
        value_60 = value_58;
        vector_60.m128i_i32[0] = 4;
        vector_60.m128i_i32[1] = 4;
        vector_60.m128i_i32[2] = 4;
        vector_60.m128i_i32[3] = 4;
        vector_44.m128i_i32[1] = value_56;
        vector_44.m128i_i32[2] = value_56;
        vector_44.m128i_i32[3] = value_56;
        value_58 = value_57 & 0x7FFFFFFC;
        LOW32(wide_35) = value_60;
        DWORD1(wide_35) = value_60;
        DWORD2(wide_35) = value_60;
        HIGH32(wide_35) = value_60;
        wide_36 = wide_35 | block_ab6780;
        do {
            vector_61 = v_pshufb((Vec128)wide_36, (Vec128)vorbis_block_ab8580);
            wide_36 = (int128)AS(long, v_paddd((Vec128)wide_36, vector_60));
            *(uint64 *)(value_53 + 2 * value_60) =
                v_psllw(v_pshufb(v_psrlvd((Vec128)(*(uint128 *)&PUT_DOWN(
                                                       v_pshufb((Vec128)block_ab89b0, (Vec128)(*(uint128 *)&vector_61 & block_ab5ba0))) |
                                                   *(uint128 *)&PUT_DOWN(
                                                       v_pshufb((Vec128)block_ab7360,
                                                                (Vec128)(*(uint128 *)&PUT_DOWN(v_psrlw(vector_61, 4)) & block_ab5ba0)))),
                                          vector_44),
                                 (Vec128)0xD0C090805040100uLL),
                        2)
                    .m128i_u64[0];
            value_60 += 4;
        } while (value_58 != value_60);
        if ((uint32)value_58 != (uint32)value_57)
            goto LABEL_94;
    }
    return result;
}

// ============================================================================
//  Seeking
// ============================================================================

// Searches the Ogg pages for the frame holding a sample.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/vorbis.s.
int64 stb_vorbis_seek_frame(int64 arg_1, int64 arg_2) {
    int64 value_1, stb_vorbis_stream_length, value_10, value_26, value_58;
    int value_2, value_18, value_19, value_24, value_35, value_37, frame, value_53, value_54, value_55;
    int64 value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_20, value_21, value_23, value_25, value_27, value_28,
        value_29;
    int64 value_31, value_32, value_33, value_34, value_36, value_39, value_40, value_41, value_43, value_45, i, value_46, value_47,
        value_48;
    int64 value_50, value_51, value_52, value_56, value_57, value_59;
    uint32 value_11, value_12, value_13, value_17, value_42, value_44;
    int16 value_14;
    int64 value_15;
    BOOL value_16;
    uint64 value_22, value_38, value_49;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    Vec128 vector_1, vector_2, vector_3;
    bool value_30;
    int128 wide_1, wide_2;
    void *pointer_1;
    void *pointer_2;
    char buffer_1[4];
    char buffer_2[4];

    value_1 = arg_2;
    stb_vorbis_stream_length = stb_vorbis_stream_length_in_samples(arg_1);
    if (!stb_vorbis_stream_length) {
        value_2 = 7;
        goto LABEL_174;
    }
    value_2 = 11;
    if (arg_2 > stb_vorbis_stream_length)
        goto LABEL_174;
    value_3 = 0;
    value_4 = (AT(uint32, arg_1, 196) - AT(uint32, arg_1, 192)) >> 2;
    if (arg_2 >= value_4)
        value_3 = arg_2 - value_4;
    value_59 = AT(uint64, arg_1, 120);
    wide_2 = AT(uint128, arg_1, 104);
    while (value_59 == -1) {
        value_5 = *((uint64 *)&wide_2 + 1);
        AT(uint32, arg_1, 176) = 0;
        if (AT(uint64, arg_1, 64)) {
            if (value_5 >= AT(uint32, arg_1, 88)) {
                AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                AT(uint32, arg_1, 176) = 1;
            } else {
                AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_5;
            }
        } else {
            if ((uint64)value_5 <= 0x4000000000000000LL) {
                value_6 = AT(uint32, arg_1, 56) + value_5;
            } else {
                AT(uint32, arg_1, 176) = 1;
                value_6 = -1;
            }
            if (fseek(*(void **)(arg_1 + 48), value_6, 0)) {
                AT(uint32, arg_1, 176) = 1;
                fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
            }
        }
        if (!(uint32)get_seek_page_info((void *)arg_1, &wide_2))
            goto LABEL_172;
    }
    if (AT(uint64, arg_1, 144) == -1)
        assert_fail("seek_to_sample_coarse", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 4855, "right.last_decoded_sample != -1");
    if (value_3 <= value_59) {
        if (!(uint32)stb_vorbis_seek_start(arg_1))
            return 0;
        value_10 = AT(uint64, arg_1, 1440);
        value_2 = 37;
        if (value_10 <= value_1)
            goto LABEL_26;
    LABEL_174:
        AT(uint32, arg_1, 180) = value_2;
        return 0;
    }
    value_51 = AT(uint64, arg_1, 144);
    value_7 = AT(uint64, arg_1, 128);
    value_8 = *((uint64 *)&wide_2 + 1);
    value_52 = AT(uint64, arg_1, 136);
    value_56 = value_59;
    wide_1 = wide_2;
    if (*((uint64 *)&wide_2 + 1) != value_7) {
        value_26 = 0;
        amount_1 = 0.0;
        amount_5 = (double)value_3;
        amount_6 = 0.0;
    LABEL_64:
        value_27 = value_7 - value_8;
        if (value_7 <= value_8)
            goto LABEL_173;
        value_50 = value_8;
        value_58 = value_26;
        if (value_27 <= 0x10000) {
            AT(uint32, arg_1, 176) = 0;
            amount_7 = amount_1;
            if (AT(uint64, arg_1, 64)) {
                if (value_8 >= AT(uint32, arg_1, 88)) {
                    AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                    AT(uint32, arg_1, 176) = 1;
                } else {
                    AT(uint64, arg_1, 64) = value_8 + AT(uint64, arg_1, 72);
                }
            } else {
                if ((uint64)value_8 <= 0x4000000000000000LL) {
                    value_29 = value_8 + AT(uint32, arg_1, 56);
                } else {
                    AT(uint32, arg_1, 176) = 1;
                    value_29 = -1;
                }
                if (fseek(*(void **)(arg_1 + 48), value_29, 0)) {
                    AT(uint32, arg_1, 176) = 1;
                    fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
                }
            }
        LABEL_100:
            while ((uint32)get_seek_page_info((void *)arg_1, &wide_1)) {
                if (value_56 != -1) {
                    amount_1 = amount_7;
                    if ((uint64)wide_1 == value_7) {
                        value_35 = value_58;
                        value_8 = value_50;
                        if ((uint32)value_58 > 1 || value_27 < 65537)
                            goto LABEL_21;
                    } else {
                        value_35 = value_58;
                        if (value_3 >= value_56) {
                            value_59 = value_56;
                            wide_2 = wide_1;
                            value_8 = *((uint64 *)&wide_1 + 1);
                        } else {
                            value_7 = wide_1;
                            value_51 = value_56;
                            value_52 = *((uint64 *)&wide_1 + 1);
                            value_8 = value_50;
                        }
                    }
                    value_26 = (uint32)(value_35 + 1);
                    if (value_8 != value_7)
                        goto LABEL_64;
                    goto LABEL_21;
                }
                value_33 = *((uint64 *)&wide_1 + 1);
                AT(uint32, arg_1, 176) = 0;
                if (AT(uint64, arg_1, 64)) {
                    if (value_33 >= AT(uint32, arg_1, 88)) {
                        AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                        AT(uint32, arg_1, 176) = 1;
                    } else {
                        AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_33;
                    }
                } else {
                    if ((uint64)value_33 <= 0x4000000000000000LL) {
                        value_34 = AT(uint32, arg_1, 56) + value_33;
                    } else {
                        AT(uint32, arg_1, 176) = 1;
                        value_34 = -1;
                    }
                    if (fseek(*(void **)(arg_1 + 48), value_34, 0)) {
                        AT(uint32, arg_1, 176) = 1;
                        fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
                    }
                }
                if ((int64)wide_1 >= value_7)
                    assert_fail("seek_to_sample_coarse", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 4913,
                                "mid.page_start < right.page_start");
            }
            goto LABEL_172;
        }
        if ((uint32)value_26 > 1) {
            AT(uint32, arg_1, 176) = 0;
            amount_7 = amount_1;
            value_28 = value_8 + ((uint64)value_27 >> 1) - 0x8000;
            if (AT(uint64, arg_1, 64)) {
                if (value_28 < AT(uint32, arg_1, 88)) {
                    AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_28;
                    goto LABEL_96;
                }
            LABEL_82:
                AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                AT(uint32, arg_1, 176) = 1;
                goto LABEL_96;
            }
            if ((uint64)value_28 <= 0x4000000000000000LL) {
                value_32 = AT(uint32, arg_1, 56) + value_28;
            } else {
                AT(uint32, arg_1, 176) = 1;
                value_32 = -1;
            }
            pointer_1 = *(void **)(arg_1 + 48);
        } else {
            if ((uint32)value_26) {
                vector_1 = (Vec128)0x40BF400000000000uLL;
                amount_2 = (amount_5 - (double)value_56) * amount_6;
                vector_1.m128d_f64[0] = max_double(8000.0, amount_2);
                vector_2 = v_blendvpd((Vec128) * (uint64 *)&amount_2, vector_1, v_cmplesd((Vec128)0, (Vec128) * (uint64 *)&amount_2));
                vector_3 = (Vec128)0xC0BF400000000000LL;
                vector_3.m128d_f64[0] = min_double(-8000.0, vector_2.m128d_f64[0]);
                amount_3 = v_blendvpd(vector_2, vector_3, v_cmpltsd(vector_2, (Vec128)0)).m128d_f64[0] * 2.0 + amount_1;
            } else {
                amount_6 = (double)(value_52 - wide_2) / (double)value_51;
                amount_3 = amount_6 * (double)(value_3 - value_59) + (double)(int64)wide_2;
            }
            AT(uint32, arg_1, 176) = 0;
            value_30 = AT(uint64, arg_1, 64) == 0;
            amount_4 = min_double((double)(value_7 - 0x10000), max_double((double)value_8, amount_3));
            value_31 = (int64)amount_4;
            amount_7 = amount_4;
            if (!value_30) {
                if (value_31 < AT(uint32, arg_1, 88)) {
                    AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_31;
                    goto LABEL_96;
                }
                goto LABEL_82;
            }
            if ((uint64)value_31 <= 0x4000000000000000LL) {
                value_32 = value_31 + AT(uint32, arg_1, 56);
            } else {
                AT(uint32, arg_1, 176) = 1;
                value_32 = -1;
            }
            pointer_1 = *(void **)(arg_1 + 48);
        }
        if (fseek(pointer_1, value_32, 0)) {
            AT(uint32, arg_1, 176) = 1;
            fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
        }
    LABEL_96:
        if ((uint32)vorbis_find_page_check_eof(arg_1, 0, 0))
            goto LABEL_100;
    LABEL_172:
        stb_vorbis_seek_start(arg_1);
    LABEL_173:
        value_2 = 37;
        goto LABEL_174;
    }
LABEL_21:
    value_9 = wide_2;
    AT(uint32, arg_1, 176) = 0;
    if (AT(uint64, arg_1, 64)) {
        if (value_9 >= AT(uint32, arg_1, 88)) {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
            AT(uint32, arg_1, 176) = 1;
        } else {
            AT(uint64, arg_1, 64) = value_9 + AT(uint64, arg_1, 72);
        }
    } else {
        if ((uint64)value_9 <= 0x4000000000000000LL) {
            value_36 = value_9 + AT(uint32, arg_1, 56);
        } else {
            AT(uint32, arg_1, 176) = 1;
            value_36 = -1;
        }
        if (fseek(*(void **)(arg_1 + 48), value_36, 0)) {
            AT(uint32, arg_1, 176) = 1;
            fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
        }
    }
    value_2 = 37;
    if (!(uint32)start_page(arg_1))
        goto LABEL_174;
    value_37 = AT(uint32, arg_1, 1856);
    if (value_37 < 0)
        assert_fail("seek_to_sample_coarse", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 4936, "end_pos >= 0");
    if (value_37 <= 0)
        goto LABEL_135;
LABEL_132:
    while (*(uint8 *)(arg_1 + (uint32)value_37 + 1571) == 0xFF) {
        if (value_37-- <= 1) {
            value_37 = 0;
        LABEL_135:
            if ((AT(uint8, arg_1, 1827) & 1) != 0) {
                if (value_9 <= 0xFFFF) {
                    value_38 = AT(uint32, arg_1, 96);
                } else {
                    value_38 = AT(uint32, arg_1, 96);
                    if (value_9 - 0x10000 > value_38)
                        value_38 = value_9 - 0x10000;
                }
                AT(uint32, arg_1, 176) = 0;
                if (AT(uint64, arg_1, 64)) {
                    if (value_38 < AT(uint32, arg_1, 88)) {
                        AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_38;
                        goto LABEL_152;
                    }
                LABEL_148:
                    AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                    AT(uint32, arg_1, 176) = 1;
                    goto LABEL_152;
                }
                if (value_38 <= 0x4000000000000000LL) {
                    value_39 = AT(uint32, arg_1, 56) + value_38;
                } else {
                    AT(uint32, arg_1, 176) = 1;
                    value_39 = -1;
                }
                pointer_2 = *(void **)(arg_1 + 48);
            LABEL_149:
                if (fseek(pointer_2, value_39, 0)) {
                    AT(uint32, arg_1, 176) = 1;
                    fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
                }
            LABEL_152:
                while ((uint32)vorbis_find_page_check_eof(arg_1, &value_57, 0)) {
                    value_40 = value_57;
                    value_41 = AT(uint64, arg_1, 64);
                    if (value_57 >= value_9) {
                        if (value_41)
                            value_42 = value_41 - AT(uint32, arg_1, 72);
                        else
                            value_42 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
                        if (value_9 > value_42) {
                            value_43 = AT(uint64, arg_1, 64);
                            if (value_43)
                                value_44 = value_43 - AT(uint32, arg_1, 72);
                            else
                                value_44 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
                            if (!(uint32)start_page(arg_1))
                                goto LABEL_172;
                            value_9 = value_44;
                            value_37 = AT(uint32, arg_1, 1568) - 1;
                            if (value_37 > 0)
                                goto LABEL_132;
                            goto LABEL_135;
                        }
                        value_41 = AT(uint64, arg_1, 64);
                    }
                    AT(uint32, arg_1, 176) = 0;
                    if (!value_41) {
                        if ((uint64)value_40 > 0x4000000000000000LL) {
                            AT(uint32, arg_1, 176) = 1;
                            JUMPOUT(0x10E312);
                        }
                        pointer_2 = *(void **)(arg_1 + 48);
                        value_39 = AT(uint32, arg_1, 56) + value_40;
                        goto LABEL_149;
                    }
                    if (value_40 >= AT(uint32, arg_1, 88))
                        goto LABEL_148;
                    AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_40;
                }
                goto LABEL_172;
            }
            break;
        }
    }
    AT(uint32, arg_1, 1448) = 0;
    AT(uint32, arg_1, 1836) = 0;
    AT(uint64, arg_1, 1848) = 0;
    AT(uint8, arg_1, 1828) = 0;
    AT(uint32, arg_1, 1304) = 0;
    value_58 = value_1;
    AT(uint32, arg_1, 1832) = value_37;
    if (value_37 > 0) {
        value_45 = (uint32)value_37;
        for (i = 0; i != value_45; ++i) {
            value_47 = *(uint8 *)(arg_1 + i + 1572);
            value_48 = AT(uint64, arg_1, 64);
            if (value_48) {
                value_49 = value_47 + value_48;
                AT(uint64, arg_1, 64) = value_49;
                if (value_49 >= AT(uint64, arg_1, 80))
                    AT(uint32, arg_1, 176) = 1;
            } else {
                value_46 = ftell(*(void **)(arg_1 + 48));
                fseek(*(void **)(arg_1 + 48), value_46 + value_47, 0);
            }
        }
    }
    frame = vorbis_pump_first_frame(arg_1);
    value_1 = value_58;
    if (!frame)
        return 0;
    value_10 = AT(uint64, arg_1, 1440);
    if (value_10 > value_58)
        goto LABEL_174;
LABEL_26:
    if (!AT(uint32, arg_1, 1448))
        assert_fail("stb_vorbis_seek_frame64", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 5023, "f->current_loc_valid");
    if (value_10 > value_1)
        assert_fail("stb_vorbis_seek_frame64", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 5024,
                    "f->current_loc <= sample_number");
    if (value_10 < value_1) {
        value_11 = (3 * AT(uint32, arg_1, 196) - AT(uint32, arg_1, 192)) >> 2;
        while ((uint32)vorbis_decode_initial(arg_1, &value_53, buffer_1, &value_54, buffer_2, &value_55)) {
            value_12 = AT(uint32, arg_1, 520);
            if ((int)value_12 <= 0) {
                value_14 = 0;
            } else {
                value_13 = value_12 - 1;
                if (value_12 > 0x4000) {
                    if (value_12 > 0x1000000) {
                        if (value_12 > 0x20000000)
                            value_14 = vorbis_data_ab8dd0[value_13 >> 30] + 30;
                        else
                            value_14 = vorbis_data_ab8dd0[value_13 >> 25] + 25;
                    } else if (value_12 > 0x80000) {
                        value_14 = vorbis_data_ab8dd0[value_13 >> 20] + 20;
                    } else {
                        value_14 = vorbis_data_ab8dd0[value_13 >> 15] + 15;
                    }
                } else if (value_12 > 0x10) {
                    if (value_12 > 0x200)
                        value_14 = vorbis_data_ab8dd0[value_13 >> 10] + 10;
                    else
                        value_14 = vorbis_data_ab8dd0[value_13 >> 5] + 5;
                } else {
                    value_14 = vorbis_data_ab8dd0[value_13];
                }
            }
            value_15 = *(uint8 *)(arg_1 + 524 + 6LL * value_55) != 0;
            value_16 = value_14 + 2 * value_15 + 8;
            value_17 = value_14 + 2 * value_15 + 15;
            if (value_16 >= 0)
                value_17 = value_16;
            value_18 = (int16)value_17 >> 3;
            AT(uint8, arg_1, 1828) += value_17 >> 3;
            AT(uint32, arg_1, 1852) -= value_18;
            value_19 = -value_18;
            value_20 = AT(uint64, arg_1, 64);
            value_21 = value_19;
            if (value_20) {
                value_22 = value_19 + value_20;
                AT(uint64, arg_1, 64) = value_22;
                if (value_22 >= AT(uint64, arg_1, 80))
                    AT(uint32, arg_1, 176) = 1;
            } else {
                value_23 = ftell(*(void **)(arg_1 + 48));
                fseek(*(void **)(arg_1 + 48), value_23 + value_21, 0);
            }
            value_24 = AT(uint32, arg_1, 1832);
            if (value_24 == -1)
                value_24 = AT(uint32, arg_1, 1568);
            AT(uint32, arg_1, 1832) = value_24 - 1;
            AT(uint32, arg_1, 1848) = 0;
            value_25 = AT(uint64, arg_1, 1440) + value_54 - (int64)value_53;
            if (value_25 > value_1)
                return 1;
            if (value_25 + value_11 <= value_1) {
                AT(uint64, arg_1, 1440) = value_25;
                AT(uint32, arg_1, 1304) = 0;
                maybe_start_packet(arg_1);
                while ((uint32)get8_packet_raw(arg_1) != -1)
                    ;
            } else {
                if ((uint32)vorbis_decode_packet_rest(arg_1, &wide_2, &value_57, &wide_1))
                    vorbis_finish_frame((uint32 *)arg_1, wide_2, value_57, wide_1);
                AT(uint64, arg_1, 1456) = 0;
                AT(uint32, arg_1, 1464) = 1;
            }
            value_10 = AT(uint64, arg_1, 1440);
            if (value_10 >= value_1)
                goto LABEL_119;
        }
        goto LABEL_124;
    }
LABEL_119:
    if (value_10 != value_1) {
    LABEL_124:
        AT(uint32, arg_1, 180) = 37;
        return 0;
    }
    AT(uint64, arg_1, 1456) = value_1;
    return 1;
}
#endif

// Seeks to an exact sample.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/vorbis.s.
int64 stb_vorbis_seek(int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, value_4, result, value_5;
    int value_2, vorbis_finish_frame_2, value_6, value_7, value_8, value_9;
    Vec256 vector_1, vector_2;
    int buffer_1[9];

    if (!(uint32)stb_vorbis_seek_frame(arg_1, arg_2)) {
        AT(uint32, arg_1, 1464) = 0;
        return 0;
    }
    value_1 = AT(uint64, arg_1, 1440);
    if (arg_2 != value_1) {
        if (!(uint32)vorbis_decode_packet_rest(arg_1, &value_8, buffer_1, &value_9)) {
            AT(uint64, arg_1, 1884) = 0;
            JUMPOUT(0x10E7C1);
        }
        value_2 = buffer_1[0];
        vorbis_finish_frame_2 = vorbis_finish_frame((uint32 *)arg_1, value_8, buffer_1[0], value_9);
        value_3 = AT(int, arg_1, 4);
        if (value_3 <= 0)
            goto LABEL_14;
        if ((uint32)value_3 >= 4) {
            value_5 = 0;
            value_4 = value_3 & 0x7FFFFFFC;
            vector_1.m256i_i64[0] = value_2;
            vector_1.m256i_i64[1] = value_2;
            vector_1.m256i_i64[2] = value_2;
            vector_1.m256i_i64[3] = value_2;
            vector_2 = v256_psllq(vector_1, 2);
            do {
                *(Vec256 *)(arg_1 + value_5 + 1048) = v256_paddq(vector_2, *(Vec256 *)(arg_1 + value_5 + 920));
                value_5 += 32;
            } while (32LL * (((uint32)value_3 >> 2) & 0x1FFFFFFF) != value_5);
            if ((uint32)value_4 == (uint32)value_3)
                goto LABEL_14;
        } else {
            value_4 = 0;
        }
        do {
            *(uint64 *)(arg_1 + 8 * value_4 + 1048) = 4LL * value_2 + *(uint64 *)(arg_1 + 8 * value_4 + 920);
            ++value_4;
        } while (value_3 != value_4);
    LABEL_14:
        value_6 = value_2 + vorbis_finish_frame_2;
        AT(uint32, arg_1, 1884) = value_2;
        AT(uint32, arg_1, 1888) = value_6;
        if (arg_2 <= value_1)
            assert_fail("stb_vorbis_seek64", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 5069, "sample_number > frame_start");
        value_7 = arg_2 - value_1 + value_2;
        if (value_7 > value_6)
            assert_fail("stb_vorbis_seek64", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 5070,
                        "f->channel_buffer_start + (int) (sample_number-frame_start) <= f->channel_buffer_end");
        AT(uint32, arg_1, 1884) = value_7;
    }
    result = 1;
    AT(uint32, arg_1, 1464) = 1;
    AT(uint64, arg_1, 1456) = arg_2;
    return result;
}
#endif

// Rewinds to the first audio packet.
int64 stb_vorbis_seek_start(int64 arg_1) {
    int64 value_1, result;
    uint32 value_2;
    int value_3, value_4;
    int buffer_1[5];

    value_1 = AT(uint32, arg_1, 96);
    AT(uint32, arg_1, 176) = 0;
    if (AT(uint64, arg_1, 64)) {
        if ((uint32)value_1 >= AT(uint32, arg_1, 88)) {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
            AT(uint32, arg_1, 176) = 1;
        } else {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_1;
        }
    } else if (fseek(*(void **)(arg_1 + 48), value_1 + AT(uint32, arg_1, 56), 0)) {
        AT(uint32, arg_1, 176) = 1;
        fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
    }
    AT(uint32, arg_1, 1304) = 0;
    AT(uint8, arg_1, 1829) = 1;
    AT(uint32, arg_1, 1832) = -1;
    result = vorbis_decode_packet_rest(arg_1, &value_3, buffer_1, &value_4);
    if ((uint32)result) {
        value_2 = result;
        vorbis_finish_frame((uint32 *)arg_1, value_3, buffer_1[0], value_4);
        result = value_2;
    }
    AT(uint64, arg_1, 1456) = 0;
    AT(uint32, arg_1, 1464) = 1;
    return result;
}

// Moves the read position of the Vorbis input.
int set_file_offset(int64 arg_1, uint64 arg_2) {
    int64 value_1;
    int64 value_2;

    AT(uint32, arg_1, 176) = 0;
    if (AT(uint64, arg_1, 64)) {
        value_1 = AT(uint32, arg_1, 88);
        if ((int64)arg_2 >= value_1) {
            value_1 = AT(uint64, arg_1, 80);
            AT(uint64, arg_1, 64) = value_1;
            AT(uint32, arg_1, 176) = 1;
        } else {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + arg_2;
        }
    } else {
        if (arg_2 < 0x4000000000000001LL) {
            value_2 = AT(uint32, arg_1, 56) + arg_2;
        } else {
            AT(uint32, arg_1, 176) = 1;
            value_2 = -1;
        }
        LOW32(value_1) = fseek(*(void **)(arg_1 + 48), value_2, 0);
        if ((uint32)value_1) {
            AT(uint32, arg_1, 176) = 1;
            LOW32(value_1) = fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
        }
    }
    return value_1;
}

extern _UNKNOWN inside_10ed02;

// Finds the last page and returns the total sample count. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 stb_vorbis_stream_length_in_samples(int64 arg_1) {
    int64 value_1, value_2, value_6, value_8, value_9, value_10, result, value_11;
    uint32 value_3, value_4, value_5, value_7;
    uint64 buffer_1[7];

    value_1 = AT(uint64, arg_1, 912);
    if (value_1) {
    LABEL_48:
        result = 0;
        if (value_1 != -1)
            return value_1;
        return result;
    }
    value_2 = AT(uint64, arg_1, 64);
    if (value_2)
        value_3 = value_2 - AT(uint32, arg_1, 72);
    else
        value_3 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
    value_4 = AT(uint32, arg_1, 88);
    if (value_4 <= 0xFFFF) {
        value_5 = AT(uint32, arg_1, 96);
    } else {
        value_5 = AT(uint32, arg_1, 96);
        if (value_4 - 0x10000 > value_5)
            value_5 = value_4 - 0x10000;
    }
    AT(uint32, arg_1, 176) = 0;
    if (AT(uint64, arg_1, 64)) {
        if (value_5 >= value_4) {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
            AT(uint32, arg_1, 176) = 1;
        } else {
            AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_5;
        }
    } else if (fseek(*(void **)(arg_1 + 48), value_5 + (uint64)AT(uint32, arg_1, 56), 0)) {
        AT(uint32, arg_1, 176) = 1;
        fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
    }
    if (!(uint32)vorbis_find_page_check_eof(arg_1, &value_11, buffer_1)) {
        AT(uint32, arg_1, 180) = 36;
        AT(uint64, arg_1, 912) = -1;
        AT(uint32, arg_1, 176) = 0;
        if (AT(uint64, arg_1, 64)) {
            if (value_3 >= AT(uint32, arg_1, 88)) {
                AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                AT(uint32, arg_1, 176) = 1;
            } else {
                AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_3;
            }
        } else if (fseek(*(void **)(arg_1 + 48), value_3 + (uint64)AT(uint32, arg_1, 56), 0)) {
            AT(uint32, arg_1, 176) = 1;
            fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
        }
        value_1 = AT(uint64, arg_1, 912);
        goto LABEL_48;
    }
    value_6 = AT(uint64, arg_1, 64);
    if (value_6) {
        value_7 = value_6 - AT(uint32, arg_1, 72);
        if (!buffer_1[0])
            goto LABEL_23;
    } else {
        value_7 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
        if (!buffer_1[0]) {
            while (1) {
            LABEL_23:
                value_8 = value_11;
                AT(uint32, arg_1, 176) = 0;
                if (AT(uint64, arg_1, 64)) {
                    if (value_8 >= AT(uint32, arg_1, 88)) {
                        AT(uint64, arg_1, 64) = AT(uint64, arg_1, 80);
                        AT(uint32, arg_1, 176) = 1;
                    } else {
                        AT(uint64, arg_1, 64) = AT(uint64, arg_1, 72) + value_8;
                    }
                } else {
                    if ((uint64)value_8 < 0x4000000000000001LL) {
                        value_9 = AT(uint32, arg_1, 56) + value_8;
                    } else {
                        AT(uint32, arg_1, 176) = 1;
                        value_9 = -1;
                    }
                    if (fseek(*(void **)(arg_1 + 48), value_9, 0)) {
                        AT(uint32, arg_1, 176) = 1;
                        fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
                    }
                }
                if (!(uint32)vorbis_find_page_check_eof(arg_1, &value_11, buffer_1))
                    break;
                value_10 = AT(uint64, arg_1, 64);
                if (value_10) {
                    value_7 = value_10 - AT(uint32, arg_1, 72);
                    if (buffer_1[0])
                        break;
                } else {
                    value_7 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
                    if (buffer_1[0])
                        break;
                }
            }
        }
    }
    AT(uint32, arg_1, 176) = 0;
    if (!AT(uint64, arg_1, 64)) {
        if (fseek(*(void **)(arg_1 + 48), value_7 + (uint64)AT(uint32, arg_1, 56), 0)) {
            AT(uint32, arg_1, 176) = 1;
            fseek(*(void **)(arg_1 + 48), AT(uint32, arg_1, 56), 2);
        }
    LABEL_52:
        continue_at(inside_10ed02);
    }
    if (value_7 < AT(uint32, arg_1, 88)) {
        AT(uint64, arg_1, 64) = value_7 + AT(uint64, arg_1, 72);
        goto LABEL_52;
    }
    return stb_vorbis_stream_length_tail();
}

// Probably: split off tail of the length search that reads the last page header.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/vorbis.s.
int64 stb_vorbis_stream_length_tail() {
    int64 value_1, value_2, value_4, value_6, value_7, result;
    uint32 value_3;
    uint64 value_5;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = AT(uint64, value_1, 80);
    AT(uint64, value_1, 64) = value_4;
    AT(uint32, value_1, 176) = 1;
    if (value_4)
        JUMPOUT(0x10ED13);
    if (fread((void *)(value_2 - 70), 6u, 1u, *(void **)(value_1 + 48)) != 1)
        AT(uint32, value_1, 176) = 1;
    value_5 = -8;
    value_6 = 0;
    do {
        pointer_1 = *(uint8 **)(value_1 + 64);
        if (pointer_1) {
            if ((uint64)pointer_1 >= AT(uint64, value_1, 80))
                goto LABEL_6;
            AT(uint64, value_1, 64) = pointer_1 + 1;
            LOW8(pointer_1) = *pointer_1;
        } else {
            LOW32(pointer_1) = fgetc(*(void **)(value_1 + 48));
            if ((uint32)pointer_1 == -1) {
            LABEL_6:
                AT(uint32, value_1, 176) = 1;
                LOW8(pointer_1) = 0;
            }
        }
        value_5 += 8LL;
        value_6 += (uint64)(uint8)pointer_1 << value_5;
    } while (value_5 < 0x38);
    if (value_6 == -1) {
        AT(uint32, value_1, 180) = 36;
        AT(uint64, value_1, 912) = -1;
    } else {
        value_7 = *(uint64 *)(value_2 - 64);
        AT(uint64, value_1, 912) = value_6;
        AT(uint64, value_1, 128) = value_7;
        AT(uint64, value_1, 136) = *(uint64 *)(value_2 - 56);
        AT(uint64, value_1, 144) = value_6;
    }
    AT(uint32, value_1, 176) = 0;
    if (AT(uint64, value_1, 64)) {
        if (value_3 >= AT(uint32, value_1, 88)) {
            AT(uint64, value_1, 64) = AT(uint64, value_1, 80);
            AT(uint32, value_1, 176) = 1;
        } else {
            AT(uint64, value_1, 64) = AT(uint64, value_1, 72) + value_3;
        }
    } else if (fseek(*(void **)(value_1 + 48), value_3 + (uint64)AT(uint32, value_1, 56), 0)) {
        AT(uint32, value_1, 176) = 1;
        fseek(*(void **)(value_1 + 48), AT(uint32, value_1, 56), 2);
    }
    result = 0;
    if (AT(uint64, value_1, 912) != -1)
        return AT(uint64, value_1, 912);
    return result;
}
#endif

extern _UNKNOWN inside_10eee3;

// Probably: split off part of the page search that returns zero at end of input. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 vorbis_find_page_check_eof(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!AT(uint32, arg_1, 176))
        continue_at(inside_10eee3);
    return 0;
}

extern _UNKNOWN inside_10ee9a;
extern _UNKNOWN inside_10ef00;

// Probably: split off part of the page search that flags end of input. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 vorbis_find_page_set_eof() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    AT(uint32, value_1, 176) = 1;
    if (AT(uint32, value_1, 176))
        continue_at(inside_10ee9a);
    if (!AT(uint64, value_1, 64))
        continue_at(inside_10ef00);
    return vorbis_find_page();
}

extern _UNKNOWN inside_10eeda;
extern _UNKNOWN inside_10ee9a;
extern _UNKNOWN inside_10ee9d;

// Searches for the next Ogg page capture pattern. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 vorbis_find_page() {
    char value_1;
    int64 value_2, value_3, value_5, value_7, i, value_18;
    uint32 value_6, value_9, value_19;
    int value_8, value_10, value_11, value_12, value_14, value_15, value_17;
    uint64 value_13, value_16;
    uint8 *pointer_1;
    int (*value_4)(void *);
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint64 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (!value_1)
        return vorbis_find_page_set_eof();
    AT(uint64, value_2, 64) = pointer_1 + 1;
    if (*pointer_1 != 79)
    LABEL_78:
        continue_at(inside_10eeda);
    value_5 = AT(uint64, value_2, 64);
    if (value_5)
        value_6 = value_5 - AT(uint32, value_2, 72);
    else
        value_6 = ftell(*(void **)(value_2 + 48)) - AT(uint32, value_2, 56);
    if (value_6 - 25 > AT(uint32, value_2, 88))
        goto LABEL_81;
    pointer_2 = *(uint8 **)(value_2 + 64);
    if (pointer_2) {
        if ((uint64)pointer_2 >= AT(uint64, value_2, 80))
            goto LABEL_65;
        AT(uint64, value_2, 64) = pointer_2 + 1;
        LOW8(pointer_2) = *pointer_2;
    } else {
        LOW32(pointer_2) = value_4(*(void **)(value_2 + 48));
        if ((uint32)pointer_2 == -1)
            goto LABEL_65;
    }
    if ((uint8)pointer_2 != 103)
        goto LABEL_31;
    pointer_3 = *(uint8 **)(value_2 + 64);
    if (pointer_3) {
        if ((uint64)pointer_3 >= AT(uint64, value_2, 80))
            goto LABEL_65;
        AT(uint64, value_2, 64) = pointer_3 + 1;
        LOW8(pointer_3) = *pointer_3;
    } else {
        LOW32(pointer_3) = value_4(*(void **)(value_2 + 48));
        if ((uint32)pointer_3 == -1)
            goto LABEL_65;
    }
    if ((uint8)pointer_3 != 103)
        goto LABEL_31;
    pointer_4 = *(uint8 **)(value_2 + 64);
    if (pointer_4) {
        if ((uint64)pointer_4 < AT(uint64, value_2, 80)) {
            AT(uint64, value_2, 64) = pointer_4 + 1;
            LOW8(pointer_4) = *pointer_4;
            goto LABEL_21;
        }
    LABEL_65:
        AT(uint32, value_2, 176) = 1;
        goto LABEL_81;
    }
    LOW32(pointer_4) = value_4(*(void **)(value_2 + 48));
    if ((uint32)pointer_4 == -1)
        goto LABEL_65;
LABEL_21:
    if ((uint8)pointer_4 != 83) {
    LABEL_31:
        if (AT(uint32, value_2, 176))
            goto LABEL_81;
        goto LABEL_32;
    }
    if (AT(uint32, value_2, 176))
        goto LABEL_81;
    value_7 = 4;
    *(uint32 *)(value_3 - 96) = 1399285583;
    do {
        pointer_5 = *(uint8 **)(value_2 + 64);
        if (pointer_5) {
            if ((uint64)pointer_5 >= AT(uint64, value_2, 80))
                goto LABEL_24;
            AT(uint64, value_2, 64) = pointer_5 + 1;
            LOW8(pointer_5) = *pointer_5;
        } else {
            LOW32(pointer_5) = fgetc(*(void **)(value_2 + 48));
            if ((uint32)pointer_5 == -1) {
            LABEL_24:
                AT(uint32, value_2, 176) = 1;
                LOW8(pointer_5) = 0;
            }
        }
        *(uint8 *)(value_3 + value_7++ - 96) = (uint8)pointer_5;
    } while (value_7 != 27);
    if (AT(uint32, value_2, 176))
        goto LABEL_82;
    if (*(uint8 *)(value_3 - 92))
        goto LABEL_32;
    value_8 = *(uint32 *)(value_3 - 74);
    value_9 = 0;
    *(uint32 *)(value_3 - 74) = 0;
    *(uint32 *)(value_3 - 44) = value_8;
    for (i = 0; i != 27; ++i) {
        value_10 = *(uint8 *)(value_3 + i - 96);
        value_9 = vorbis_crc_table[value_10 ^ ((uint64)value_9 >> 24)] ^ (value_9 << 8);
    }
    value_11 = *(uint8 *)(value_3 - 70);
    if (!value_11)
        goto LABEL_60;
    value_12 = 0;
    while (2) {
        value_13 = AT(uint64, value_2, 64);
        value_14 = value_12;
        if (value_13) {
            if (value_13 < AT(uint64, value_2, 80)) {
                AT(uint64, value_2, 64) = value_13 + 1;
                LOW8(value_13) = *(uint8 *)value_13;
                goto LABEL_44;
            }
        LABEL_43:
            AT(uint32, value_2, 176) = 1;
            LOW8(value_13) = 0;
            goto LABEL_44;
        }
        LOW32(value_13) = fgetc(*(void **)(value_2 + 48));
        if ((uint32)value_13 == -1)
            goto LABEL_43;
    LABEL_44:
        value_9 = vorbis_crc_table[(uint8)value_13 ^ ((uint64)value_9 >> 24)] ^ (value_9 << 8);
        value_12 = value_14 + (uint8)value_13;
        if (--value_11)
            continue;
        break;
    }
    if (value_12) {
        if (!AT(uint32, value_2, 176)) {
            value_15 = (uint8)value_13 + value_14;
            while (1) {
                value_16 = AT(uint64, value_2, 64);
                if (value_16) {
                    if (value_16 < AT(uint64, value_2, 80)) {
                        AT(uint64, value_2, 64) = value_16 + 1;
                        LOW8(value_16) = *(uint8 *)value_16;
                        goto LABEL_54;
                    }
                } else {
                    LOW32(value_16) = fgetc(*(void **)(value_2 + 48));
                    if ((uint32)value_16 != -1)
                        goto LABEL_54;
                }
                AT(uint32, value_2, 176) = 1;
                LOW8(value_16) = 0;
            LABEL_54:
                value_17 = vorbis_crc_table[(uint8)value_16 ^ HIGH8(value_9)] ^ (value_9 << 8);
                --value_15;
                value_9 = value_17;
                if (!value_15)
                    goto LABEL_61;
            }
        }
    LABEL_82:
        continue_at(inside_10ee9a);
    }
LABEL_60:
    value_17 = value_9;
LABEL_61:
    pointer_6 = *(uint64 **)(value_3 - 104);
    if (value_17 == *(uint32 *)(value_3 - 44)) {
        if (*(uint64 *)(value_3 - 56)) {
            value_18 = AT(uint64, value_2, 64);
            if (value_18)
                value_19 = value_18 - AT(uint32, value_2, 72);
            else
                value_19 = ftell(*(void **)(value_2 + 48)) - AT(uint32, value_2, 56);
            **(uint64 **)(value_3 - 56) = value_19;
        }
        if (pointer_6)
            *pointer_6 = (*(uint8 *)(value_3 - 91) >> 2) & 1;
        set_file_offset(value_2, value_6 - 1);
    LABEL_81:
        continue_at(inside_10ee9d);
    }
LABEL_32:
    AT(uint32, value_2, 176) = 0;
    if (!AT(uint64, value_2, 64)) {
        if (fseek(*(void **)(value_2 + 48), value_6 + (uint64)AT(uint32, value_2, 56), 0)) {
            AT(uint32, value_2, 176) = 1;
            fseek(*(void **)(value_2 + 48), AT(uint32, value_2, 56), 2);
        }
        goto LABEL_78;
    }
    if (value_6 < AT(uint32, value_2, 88)) {
        AT(uint64, value_2, 64) = AT(uint64, value_2, 72) + value_6;
        goto LABEL_78;
    }
    AT(uint64, value_2, 64) = AT(uint64, value_2, 80);
    return vorbis_find_page_set_eof();
}

// Reads an Ogg page header's position and size for seeking.
int64 get_seek_page_info(void *pointer_1, int64 arg_1) {
    int value_1, value_6, value_9;
    int64 result, value_2, value_3, i, value_5, value_7, value_8;
    int128 wide_1;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_9, vector_10;
    uint64 value_4;
    Vec128 vector_7, vector_8, vector_11, vector_12;
    int128 *pointer_2;
    char *text_1;
    char *text_2;
    uint64 dest[32];
    uint8 ptr_[27];

    pointer_2 = (int128 *)*((uint64 *)pointer_1 + 8);
    if (pointer_2) {
        *(uint64 *)arg_1 = (uint32)((uint32)pointer_2 - *((uint32 *)pointer_1 + 18));
    } else {
        value_1 = ftell(*((void **)pointer_1 + 6));
        pointer_2 = (int128 *)*((uint64 *)pointer_1 + 8);
        *(uint64 *)arg_1 = (uint32)(value_1 - *((uint32 *)pointer_1 + 14));
        if (!pointer_2) {
            if (fread(ptr_, 0x1Bu, 1u, *((void **)pointer_1 + 6)) != 1)
                goto LABEL_5;
            goto LABEL_7;
        }
    }
    if ((uint64)pointer_2 + 27 > *((uint64 *)pointer_1 + 10)) {
    LABEL_5:
        *((uint32 *)pointer_1 + 44) = 1;
        return 0;
    }
    wide_1 = *pointer_2;
    *(uint128 *)&ptr_[11] = *(int128 *)((char *)pointer_2 + 11);
    *(uint128 *)ptr_ = wide_1;
    *((uint64 *)pointer_1 + 8) = (char *)pointer_2 + 27;
LABEL_7:
    result = 0;
    if (*(uint32 *)ptr_ != 1399285583)
        return result;
    value_2 = ptr_[26];
    text_1 = (char *)*((uint64 *)pointer_1 + 8);
    if (text_1) {
        text_2 = &text_1[ptr_[26]];
        if ((uint64)text_2 > *((uint64 *)pointer_1 + 10)) {
            *((uint32 *)pointer_1 + 44) = 1;
            return result;
        }
        memcpy(dest, text_1, ptr_[26]);
        *((uint64 *)pointer_1 + 8) = text_2;
    } else if (fread(dest, ptr_[26], 1u, *((void **)pointer_1 + 6)) != 1) {
        goto LABEL_5;
    }
    value_3 = 0;
    if (value_2) {
        if ((uint8)value_2 < 8u) {
            for (i = 0; i != value_2; ++i) {
            LABEL_28:
                value_6 = *((uint8 *)dest + i);
                LOW32(value_3) = value_6 + value_3;
            }
        LABEL_29:
            value_3 = (uint32)value_3;
            goto LABEL_30;
        }
        if ((uint8)value_2 >= 0x20u) {
            *(uint128 *)vector_1.m256i_i8 = 0u;
            vector_1.m256i_i64[2] = 0;
            vector_1.m256i_i64[3] = 0;
            value_4 = 0;
            *(uint128 *)vector_2.m256i_i8 = 0u;
            vector_2.m256i_i64[2] = 0;
            vector_2.m256i_i64[3] = 0;
            *(uint128 *)vector_3.m256i_i8 = 0u;
            vector_3.m256i_i64[2] = 0;
            vector_3.m256i_i64[3] = 0;
            *(uint128 *)vector_4.m256i_i8 = 0u;
            vector_4.m256i_i64[2] = 0;
            vector_4.m256i_i64[3] = 0;
            i = (uint32)value_2 & 0xFFFFFFE0;
            do {
                vector_2 = v256_paddd(vector_2, v256_pmovzxbd(*(Vec128 *)&dest[value_4 / 8 + 1]));
                vector_5 = v256_pmovzxbd(*(Vec128 *)&dest[value_4 / 8 + 3]);
                vector_1 = v256_paddd(vector_1, v256_pmovzxbd(*(Vec128 *)&dest[value_4 / 8]));
                vector_3 = v256_paddd(vector_3, v256_pmovzxbd(*(Vec128 *)&dest[value_4 / 8 + 2]));
                value_4 += 32LL;
                vector_4 = v256_paddd(vector_4, vector_5);
            } while (i != value_4);
            vector_6 = v256_paddd(vector_4, v256_paddd(vector_3, v256_paddd(vector_2, vector_1)));
            vector_7 = v_paddd(*(Vec128 *)vector_6.m256i_i8, *(Vec128 *)&vector_6.m256i_u64[2]);
            vector_8 = v_paddd(vector_7, v_pshufd(vector_7, 238));
            LOW32(value_3) = v_paddd(vector_8, v_pshufd(vector_8, 85)).m128i_u32[0];
            if ((uint32)i == (uint32)value_2)
                goto LABEL_29;
            if ((value_2 & 0x18) == 0)
                goto LABEL_28;
        } else {
            i = 0;
            LOW32(value_3) = 0;
        }
        *(uint128 *)vector_9.m256i_i8 = (uint32)value_3;
        vector_9.m256i_i64[2] = 0;
        vector_9.m256i_i64[3] = 0;
        value_5 = i;
        i = (uint32)value_2 & 0xFFFFFFF8;
        do {
            vector_10 = v256_pmovzxbd(*(Vec128 *)((char *)dest + value_5));
            value_5 += 8;
            vector_9 = v256_paddd(vector_9, vector_10);
        } while (i != value_5);
        vector_11 = v_paddd(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]);
        vector_12 = v_paddd(vector_11, v_pshufd(vector_11, 238));
        LOW32(value_3) = v_paddd(vector_12, v_pshufd(vector_12, 85)).m128i_u32[0];
        if ((uint32)i == (uint32)value_2)
            goto LABEL_29;
        goto LABEL_28;
    }
LABEL_30:
    value_7 = *(uint64 *)arg_1;
    AT(uint64, arg_1, 8) = *(uint64 *)arg_1 + value_3 + value_2 + 27;
    AT(uint64, arg_1, 16) = *(uint64 *)&ptr_[6];
    *((uint32 *)pointer_1 + 44) = 0;
    if (*((uint64 *)pointer_1 + 8)) {
        if (value_7 >= *((uint32 *)pointer_1 + 22)) {
            *((uint64 *)pointer_1 + 8) = *((uint64 *)pointer_1 + 10);
            *((uint32 *)pointer_1 + 44) = 1;
        } else {
            *((uint64 *)pointer_1 + 8) = *((uint64 *)pointer_1 + 9) + value_7;
        }
        return 1;
    }
    if ((uint64)value_7 < 0x4000000000000001LL) {
        value_8 = *((uint32 *)pointer_1 + 14) + value_7;
    } else {
        *((uint32 *)pointer_1 + 44) = 1;
        value_8 = -1;
    }
    value_9 = fseek(*((void **)pointer_1 + 6), value_8, 0);
    result = 1;
    if (value_9) {
        *((uint32 *)pointer_1 + 44) = 1;
        fseek(*((void **)pointer_1 + 6), *((uint32 *)pointer_1 + 14), 2);
        return 1;
    }
    return result;
}

// ============================================================================
//  Pages And Packets
// ============================================================================

// Starts the next Vorbis packet if needed.
int64 maybe_start_packet(int64 arg_1) {
    int started, value_2;
    int64 result;
    char value_1;
    char *text_1;
    uint8 *pointer_1;
    uint8 *pointer_2;

    if (AT(uint32, arg_1, 1832) == -1) {
        text_1 = *(char **)(arg_1 + 64);
        if (text_1) {
            if ((uint64)text_1 < AT(uint64, arg_1, 80)) {
                AT(uint64, arg_1, 64) = text_1 + 1;
                value_1 = *text_1;
                goto LABEL_13;
            }
        } else {
            value_2 = fgetc(*(void **)(arg_1 + 48));
            if (value_2 != -1) {
                value_1 = value_2;
                goto LABEL_13;
            }
        }
        AT(uint32, arg_1, 176) = 1;
        value_1 = 0;
    LABEL_13:
        result = 0;
        if (AT(uint32, arg_1, 176))
            return result;
        if (value_1 != 79)
            goto LABEL_30;
        pointer_1 = *(uint8 **)(arg_1 + 64);
        if (pointer_1) {
            if ((uint64)pointer_1 >= AT(uint64, arg_1, 80))
                goto LABEL_29;
            AT(uint64, arg_1, 64) = pointer_1 + 1;
            LOW8(pointer_1) = *pointer_1;
        } else {
            LOW32(pointer_1) = fgetc(*(void **)(arg_1 + 48));
            result = 0;
            if ((uint32)pointer_1 == -1)
                goto LABEL_29;
        }
        if ((uint8)pointer_1 != 103)
            goto LABEL_30;
        pointer_2 = *(uint8 **)(arg_1 + 64);
        if (pointer_2) {
            if ((uint64)pointer_2 < AT(uint64, arg_1, 80)) {
                AT(uint64, arg_1, 64) = pointer_2 + 1;
                LOW8(pointer_2) = *pointer_2;
                goto LABEL_24;
            }
        } else {
            LOW32(pointer_2) = fgetc(*(void **)(arg_1 + 48));
            result = 0;
            if ((uint32)pointer_2 != -1) {
            LABEL_24:
                if ((uint8)pointer_2 == 103) {
                    if ((uint8)get8(arg_1) == 83) {
                        if ((uint32)start_page_no_capturepattern(arg_1)) {
                            result = 0;
                            if ((AT(uint8, arg_1, 1827) & 1) == 0)
                                goto LABEL_2;
                            AT(uint32, arg_1, 1836) = 0;
                            AT(uint8, arg_1, 1828) = 0;
                            AT(uint32, arg_1, 180) = 32;
                            return result;
                        }
                    } else {
                        AT(uint32, arg_1, 180) = 30;
                    }
                    return 0;
                }
            LABEL_30:
                AT(uint32, arg_1, 180) = 30;
                return result;
            }
        }
    LABEL_29:
        AT(uint32, arg_1, 176) = 1;
        goto LABEL_30;
    }
LABEL_2:
    while (AT(uint32, arg_1, 1832) == -1) {
        started = start_page(arg_1);
        result = 0;
        if (!started)
            return result;
        if ((AT(uint8, arg_1, 1827) & 1) != 0) {
            AT(uint32, arg_1, 180) = 32;
            return result;
        }
    }
    result = 1;
    AT(uint32, arg_1, 1836) = 0;
    AT(uint64, arg_1, 1848) = 0;
    AT(uint8, arg_1, 1828) = 0;
    return result;
}

// Reads a number of bytes from memory or file.
int64 vorbis_getn(void *pointer_1, uint32 arg_1, int64 arg_2) {
    int64 value_1, result;
    uint64 value_2;
    void *pointer_2;

    pointer_2 = (void *)*((uint64 *)pointer_1 + 8);
    value_1 = (uint32)arg_2;
    if (pointer_2) {
        if ((uint64)pointer_2 + (uint32)arg_2 <= *((uint64 *)pointer_1 + 10)) {
            memcpy(*(void **)&arg_1, pointer_2, (uint32)arg_2);
            *((uint64 *)pointer_1 + 8) += value_1;
            return 1;
        }
    } else {
        value_2 = fread(*(void **)&arg_1, (uint32)arg_2, 1u, *((void **)pointer_1 + 6));
        result = 1;
        if (value_2 == 1)
            return result;
    }
    result = 0;
    *((uint32 *)pointer_1 + 44) = 1;
    return result;
}

// Checks the OggS pattern and starts the page.
int64 start_page(int64 arg_1) {
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    pointer_1 = *(uint8 **)(arg_1 + 64);
    if (pointer_1) {
        if ((uint64)pointer_1 >= AT(uint64, arg_1, 80))
            goto LABEL_22;
        AT(uint64, arg_1, 64) = pointer_1 + 1;
        LOW8(pointer_1) = *pointer_1;
    } else {
        LOW32(pointer_1) = fgetc(*(void **)(arg_1 + 48));
        if ((uint32)pointer_1 == -1)
            goto LABEL_22;
    }
    if ((uint8)pointer_1 != 79)
        goto LABEL_23;
    pointer_2 = *(uint8 **)(arg_1 + 64);
    if (pointer_2) {
        if ((uint64)pointer_2 >= AT(uint64, arg_1, 80))
            goto LABEL_22;
        AT(uint64, arg_1, 64) = pointer_2 + 1;
        LOW8(pointer_2) = *pointer_2;
    } else {
        LOW32(pointer_2) = fgetc(*(void **)(arg_1 + 48));
        if ((uint32)pointer_2 == -1)
            goto LABEL_22;
    }
    if ((uint8)pointer_2 != 103)
        goto LABEL_23;
    pointer_3 = *(uint8 **)(arg_1 + 64);
    if (pointer_3) {
        if ((uint64)pointer_3 >= AT(uint64, arg_1, 80))
            goto LABEL_22;
        AT(uint64, arg_1, 64) = pointer_3 + 1;
        LOW8(pointer_3) = *pointer_3;
    } else {
        LOW32(pointer_3) = fgetc(*(void **)(arg_1 + 48));
        if ((uint32)pointer_3 == -1)
            goto LABEL_22;
    }
    if ((uint8)pointer_3 != 103)
        goto LABEL_23;
    pointer_4 = *(uint8 **)(arg_1 + 64);
    if (pointer_4) {
        if ((uint64)pointer_4 < AT(uint64, arg_1, 80)) {
            AT(uint64, arg_1, 64) = pointer_4 + 1;
            LOW8(pointer_4) = *pointer_4;
            goto LABEL_20;
        }
    LABEL_22:
        AT(uint32, arg_1, 176) = 1;
        goto LABEL_23;
    }
    LOW32(pointer_4) = fgetc(*(void **)(arg_1 + 48));
    if ((uint32)pointer_4 == -1)
        goto LABEL_22;
LABEL_20:
    if ((uint8)pointer_4 == 83)
        return start_page_no_capturepattern(arg_1);
LABEL_23:
    AT(uint32, arg_1, 180) = 30;
    return 0;
}

// Skips bytes of the input.
int skip(int64 arg_1, int arg_2) {
    int64 value_1, value_3;
    uint64 value_2;

    value_1 = AT(uint64, arg_1, 64);
    if (value_1) {
        value_2 = arg_2 + value_1;
        AT(uint64, arg_1, 64) = value_2;
        if (value_2 >= AT(uint64, arg_1, 80))
            AT(uint32, arg_1, 176) = 1;
    } else {
        value_3 = ftell(*(void **)(arg_1 + 48));
        LOW32(value_2) = fseek(*(void **)(arg_1 + 48), value_3 + arg_2, 0);
    }
    return value_2;
}

// Reads the rest of an Ogg page header.
int64 start_page_no_capturepattern(int64 arg_1) {
    int64 value_1, result, value_12;
    int value_2, value_8, value_9, value_14;
    uint64 value_3, value_4, value_5, value_6, value_7, value_10, value_13;
    uint32 value_11;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_9, vector_10;
    Vec128 vector_7, vector_8, vector_11, vector_12;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;

    if (AT(uint8, arg_1, 1829)) {
        value_1 = AT(uint64, arg_1, 64);
        if (value_1)
            value_2 = value_1 - AT(uint32, arg_1, 72);
        else
            value_2 = ftell(*(void **)(arg_1 + 48)) - AT(uint32, arg_1, 56);
        AT(uint64, arg_1, 104) = (uint32)(value_2 - 4);
    }
    pointer_1 = *(uint8 **)(arg_1 + 64);
    if (pointer_1) {
        if ((uint64)pointer_1 < AT(uint64, arg_1, 80)) {
            AT(uint64, arg_1, 64) = pointer_1 + 1;
            LOW8(pointer_1) = *pointer_1;
            goto LABEL_10;
        }
    LABEL_12:
        AT(uint32, arg_1, 176) = 1;
        goto LABEL_13;
    }
    LOW32(pointer_1) = fgetc(*(void **)(arg_1 + 48));
    if ((uint32)pointer_1 == -1)
        goto LABEL_12;
LABEL_10:
    if ((uint8)pointer_1) {
        AT(uint32, arg_1, 180) = 31;
        return 0;
    }
LABEL_13:
    pointer_2 = *(uint8 **)(arg_1 + 64);
    if (!pointer_2) {
        LOW32(pointer_2) = fgetc(*(void **)(arg_1 + 48));
        if ((uint32)pointer_2 != -1)
            goto LABEL_18;
    LABEL_17:
        AT(uint32, arg_1, 176) = 1;
        LOW8(pointer_2) = 0;
        goto LABEL_18;
    }
    if ((uint64)pointer_2 >= AT(uint64, arg_1, 80))
        goto LABEL_17;
    AT(uint64, arg_1, 64) = pointer_2 + 1;
    LOW8(pointer_2) = *pointer_2;
LABEL_18:
    value_3 = -8;
    value_4 = 0;
    AT(uint8, arg_1, 1827) = (uint8)pointer_2;
    do {
        pointer_3 = *(uint8 **)(arg_1 + 64);
        if (pointer_3) {
            if ((uint64)pointer_3 >= AT(uint64, arg_1, 80))
                goto LABEL_19;
            AT(uint64, arg_1, 64) = pointer_3 + 1;
            LOW8(pointer_3) = *pointer_3;
        } else {
            LOW32(pointer_3) = fgetc(*(void **)(arg_1 + 48));
            if ((uint32)pointer_3 == -1) {
            LABEL_19:
                AT(uint32, arg_1, 176) = 1;
                LOW8(pointer_3) = 0;
            }
        }
        value_3 += 8LL;
        value_4 += (uint64)(uint8)pointer_3 << value_3;
    } while (value_3 < 0x38);
    if (value_4 >> 50) {
        AT(uint32, arg_1, 180) = 39;
        return 0;
    }
    get32(arg_1);
    AT(uint64, arg_1, 1560) = (uint32)get32(arg_1);
    get32(arg_1);
    pointer_4 = *(uint8 **)(arg_1 + 64);
    if (pointer_4) {
        value_5 = AT(uint64, arg_1, 80);
        if ((uint64)pointer_4 < value_5) {
            text_1 = (char *)(pointer_4 + 1);
            text_2 = (char *)(arg_1 + 1572);
            AT(uint64, arg_1, 64) = pointer_4 + 1;
            value_6 = *pointer_4;
            AT(uint32, arg_1, 1568) = value_6;
            value_7 = value_6;
            goto LABEL_36;
        }
    LABEL_33:
        AT(uint32, arg_1, 176) = 1;
        LOW32(value_6) = 0;
    } else {
        value_8 = fgetc(*(void **)(arg_1 + 48));
        if (value_8 == -1)
            goto LABEL_33;
        LOW32(value_6) = (uint8)value_8;
    }
    text_1 = *(char **)(arg_1 + 64);
    text_2 = (char *)(arg_1 + 1572);
    value_7 = (uint32)value_6;
    AT(uint32, arg_1, 1568) = value_6;
    if (!text_1) {
        if (fread((void *)(arg_1 + 1572), (uint32)value_6, 1u, *(void **)(arg_1 + 48)) == 1) {
            LOW32(value_6) = AT(uint32, arg_1, 1568);
            goto LABEL_40;
        }
        goto LABEL_48;
    }
    value_5 = AT(uint64, arg_1, 80);
LABEL_36:
    text_3 = &text_1[value_7];
    if ((uint64)&text_1[value_7] > value_5) {
    LABEL_48:
        AT(uint64, arg_1, 176) = 0xA00000001LL;
        return 0;
    }
    memcpy(text_2, text_1, value_7);
    AT(uint64, arg_1, 64) = text_3;
LABEL_40:
    value_9 = value_6;
    AT(uint32, arg_1, 1856) = -2;
    text_4 = &text_2[(uint32)value_6 - 1];
    while (value_9 > 0) {
        --value_9;
        if (*text_4-- != -1) {
            AT(uint32, arg_1, 1856) = value_9;
            AT(uint64, arg_1, 1864) = value_4;
            break;
        }
    }
    if (AT(uint8, arg_1, 1829)) {
        if ((int)value_6 <= 0) {
            value_11 = 0;
        } else {
            if ((uint32)value_6 < 8) {
                value_10 = 0;
                value_11 = 0;
                goto LABEL_59;
            }
            if ((uint32)value_6 >= 0x20) {
                *(uint128 *)vector_1.m256i_i8 = 0u;
                vector_1.m256i_i64[2] = 0;
                vector_1.m256i_i64[3] = 0;
                value_12 = 0;
                *(uint128 *)vector_2.m256i_i8 = 0u;
                vector_2.m256i_i64[2] = 0;
                vector_2.m256i_i64[3] = 0;
                *(uint128 *)vector_3.m256i_i8 = 0u;
                vector_3.m256i_i64[2] = 0;
                vector_3.m256i_i64[3] = 0;
                *(uint128 *)vector_4.m256i_i8 = 0u;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                value_10 = value_6 & 0x7FFFFFE0;
                do {
                    vector_2 = v256_paddd(vector_2, v256_pmovzxbd(*(Vec128 *)&text_2[value_12 + 8]));
                    vector_5 = v256_pmovzxbd(*(Vec128 *)&text_2[value_12 + 24]);
                    vector_1 = v256_paddd(vector_1, v256_pmovzxbd(*(Vec128 *)&text_2[value_12]));
                    vector_3 = v256_paddd(vector_3, v256_pmovzxbd(*(Vec128 *)&text_2[value_12 + 16]));
                    value_12 += 32;
                    vector_4 = v256_paddd(vector_4, vector_5);
                } while (value_10 != value_12);
                vector_6 = v256_paddd(vector_4, v256_paddd(vector_3, v256_paddd(vector_2, vector_1)));
                vector_7 = v_paddd(*(Vec128 *)vector_6.m256i_i8, *(Vec128 *)&vector_6.m256i_u64[2]);
                vector_8 = v_paddd(vector_7, v_pshufd(vector_7, 238));
                value_11 = v_paddd(vector_8, v_pshufd(vector_8, 85)).m128i_u32[0];
                if ((uint32)value_10 != (uint32)value_6) {
                    if ((value_6 & 0x18) == 0)
                        goto LABEL_59;
                    goto LABEL_56;
                }
            } else {
                value_10 = 0;
                value_11 = 0;
            LABEL_56:
                *(uint128 *)vector_9.m256i_i8 = value_11;
                vector_9.m256i_i64[2] = 0;
                vector_9.m256i_i64[3] = 0;
                value_13 = value_10;
                value_10 = value_6 & 0x7FFFFFF8;
                do {
                    vector_10 = v256_pmovzxbd(*(Vec128 *)&text_2[value_13]);
                    value_13 += 8LL;
                    vector_9 = v256_paddd(vector_9, vector_10);
                } while (value_10 != value_13);
                vector_11 = v_paddd(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]);
                vector_12 = v_paddd(vector_11, v_pshufd(vector_11, 238));
                value_11 = v_paddd(vector_12, v_pshufd(vector_12, 85)).m128i_u32[0];
                if ((uint32)value_10 != (uint32)value_6) {
                    do {
                    LABEL_59:
                        value_14 = (uint8)text_2[value_10++];
                        value_11 += value_14;
                    } while ((uint32)value_6 != value_10);
                }
            }
        }
        AT(uint64, arg_1, 112) = AT(uint64, arg_1, 104) + (int)(value_6 + value_11 + 27);
        AT(uint64, arg_1, 120) = value_4;
    }
    result = 1;
    AT(uint32, arg_1, 1832) = 0;
    return result;
}

// Reads one byte.
int get8(int64 arg_1) {
    int result;
    uint8 *pointer_1;

    pointer_1 = *(uint8 **)(arg_1 + 64);
    if (pointer_1) {
        if ((uint64)pointer_1 < AT(uint64, arg_1, 80)) {
            AT(uint64, arg_1, 64) = pointer_1 + 1;
            return *pointer_1;
        }
        AT(uint32, arg_1, 176) = 1;
    } else {
        result = fgetc(*(void **)(arg_1 + 48));
        if (result != -1)
            return result;
        AT(uint32, arg_1, 176) = 1;
    }
    return 0;
}

// Reads a 32 bit number.
int64 get32(int64 arg_1) {
    uint64 value_1;
    int value_2, value_3, value_4, value_5, value_6;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    pointer_1 = *(uint8 **)(arg_1 + 64);
    if (pointer_1) {
        value_1 = AT(uint64, arg_1, 80);
        if ((uint64)pointer_1 < value_1) {
            pointer_2 = pointer_1 + 1;
            AT(uint64, arg_1, 64) = pointer_1 + 1;
            value_2 = *pointer_1;
            if ((uint64)(pointer_1 + 1) >= value_1)
                goto LABEL_14;
        LABEL_10:
            pointer_3 = pointer_2 + 1;
            AT(uint64, arg_1, 64) = pointer_2 + 1;
            value_2 |= *pointer_2 << 8;
            if ((uint64)(pointer_2 + 1) < value_1)
                goto LABEL_17;
            goto LABEL_21;
        }
    } else {
        value_3 = fgetc(*(void **)(arg_1 + 48));
        if (value_3 != -1) {
            value_2 = (uint8)value_3;
            goto LABEL_8;
        }
    }
    AT(uint32, arg_1, 176) = 1;
    value_2 = 0;
LABEL_8:
    pointer_2 = *(uint8 **)(arg_1 + 64);
    if (pointer_2) {
        value_1 = AT(uint64, arg_1, 80);
        if ((uint64)pointer_2 < value_1)
            goto LABEL_10;
    } else {
        value_4 = fgetc(*(void **)(arg_1 + 48));
        if (value_4 != -1) {
            value_2 |= (uint16)((uint16)value_4 << 8);
            goto LABEL_15;
        }
    }
LABEL_14:
    AT(uint32, arg_1, 176) = 1;
LABEL_15:
    pointer_3 = *(uint8 **)(arg_1 + 64);
    if (pointer_3) {
        value_1 = AT(uint64, arg_1, 80);
        if ((uint64)pointer_3 < value_1) {
        LABEL_17:
            pointer_4 = pointer_3 + 1;
            AT(uint64, arg_1, 64) = pointer_3 + 1;
            value_2 |= *pointer_3 << 16;
            if ((uint64)(pointer_3 + 1) >= value_1)
                goto LABEL_26;
            goto LABEL_24;
        }
    } else {
        value_5 = fgetc(*(void **)(arg_1 + 48));
        if (value_5 != -1) {
            value_2 |= (uint8)value_5 << 16;
            goto LABEL_22;
        }
    }
LABEL_21:
    AT(uint32, arg_1, 176) = 1;
LABEL_22:
    pointer_4 = *(uint8 **)(arg_1 + 64);
    if (!pointer_4) {
        value_6 = fgetc(*(void **)(arg_1 + 48));
        if (value_6 != -1)
            return value_2 | ((uint8)value_6 << 24);
    LABEL_26:
        AT(uint32, arg_1, 176) = 1;
        LOW8(value_6) = 0;
        return value_2 | ((uint8)value_6 << 24);
    }
    if ((uint64)pointer_4 >= AT(uint64, arg_1, 80))
        goto LABEL_26;
LABEL_24:
    AT(uint64, arg_1, 64) = pointer_4 + 1;
    LOW8(value_6) = *pointer_4;
    return value_2 | ((uint8)value_6 << 24);
}

// Reads bits from the current packet.
int64 get_bits(int64 arg_1, int ilog_2) {
    int value_1, get8_packet_raw_2, value_2, value_3, value_6, get8_packet_raw_3, value_7, value_8, value_10;
    int64 result;
    uint32 value_4, value_5, value_11;
    bool value_9;

    value_1 = AT(uint32, arg_1, 1848);
    result = 0;
    if (value_1 >= 0) {
        if (value_1 >= ilog_2) {
        LABEL_14:
            value_9 = value_1 < ilog_2;
            value_10 = value_1 - ilog_2;
            if (value_9)
                assert_fail("get_bits", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1674, "f->valid_bits >= n");
            value_11 = AT(uint32, arg_1, 1844);
            result = (uint32)_bzhi_u32(value_11, ilog_2);
            AT(uint32, arg_1, 1844) = value_11 >> ilog_2;
            AT(uint32, arg_1, 1848) = value_10;
        } else if ((uint32)ilog_2 < 0x19) {
            if (!value_1)
                AT(uint32, arg_1, 1844) = 0;
            while (1) {
                get8_packet_raw_3 = get8_packet_raw(arg_1);
                if (get8_packet_raw_3 == -1)
                    break;
                value_7 = AT(uint32, arg_1, 1848);
                value_8 = get8_packet_raw_3 << value_7;
                value_1 = value_7 + 8;
                AT(uint32, arg_1, 1844) += value_8;
                AT(uint32, arg_1, 1848) = value_1;
                if (value_1 >= ilog_2)
                    goto LABEL_14;
            }
            AT(uint32, arg_1, 1848) = -1;
            return 0;
        } else {
            if ((uint32)value_1 > 0x17) {
            LABEL_9:
                value_3 = value_1 - 24;
                value_4 = AT(uint32, arg_1, 1844);
                value_5 = HIGH8(value_4);
                value_6 = value_4 & 0xFFFFFF;
                AT(uint32, arg_1, 1844) = value_5;
            } else {
                if (!value_1)
                    AT(uint32, arg_1, 1844) = 0;
                while (1) {
                    get8_packet_raw_2 = get8_packet_raw(arg_1);
                    if (get8_packet_raw_2 == -1)
                        break;
                    value_2 = AT(uint32, arg_1, 1848);
                    value_1 = value_2 + 8;
                    AT(uint32, arg_1, 1844) += get8_packet_raw_2 << value_2;
                    AT(uint32, arg_1, 1848) = value_2 + 8;
                    if (value_2 >= 16)
                        goto LABEL_9;
                }
                value_6 = 0;
                value_3 = -1;
            }
            AT(uint32, arg_1, 1848) = value_3;
            return value_6 | ((uint32)get_bits(arg_1, ilog_2 - 24) << 24);
        }
    }
    return result;
}

// Returns the next byte of the packet, moving to the next segment.
uint64 get8_packet_raw(int64 arg_1) {
    char value_1;
    uint64 result;
    int value_2;

    value_1 = AT(uint8, arg_1, 1828);
    if (value_1)
        goto LABEL_2;
    result = 0xFFFFFFFFLL;
    if (!AT(uint32, arg_1, 1836)) {
        value_2 = AT(uint32, arg_1, 1832);
        if (value_2 == -1) {
            AT(uint32, arg_1, 1840) = AT(uint32, arg_1, 1568) - 1;
            if (!(uint32)start_page(arg_1)) {
                AT(uint32, arg_1, 1836) = 1;
                return 0xFFFFFFFFLL;
            }
            result = 0xFFFFFFFFLL;
            if ((AT(uint8, arg_1, 1827) & 1) == 0) {
                AT(uint32, arg_1, 180) = 32;
                return result;
            }
            value_2 = AT(uint32, arg_1, 1832);
        }
        AT(uint32, arg_1, 1832) = value_2 + 1;
        value_1 = *(uint8 *)(arg_1 + value_2 + 1572);
        if (value_1 != -1) {
            AT(uint32, arg_1, 1836) = 1;
            AT(uint32, arg_1, 1840) = value_2;
        }
        if (value_2 + 1 >= AT(uint32, arg_1, 1568))
            AT(uint32, arg_1, 1832) = -1;
        if (AT(uint8, arg_1, 1828))
            assert_fail("next_segment", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1605, "f->bytes_in_seg == 0");
        AT(uint8, arg_1, 1828) = value_1;
        if (value_1) {
        LABEL_2:
            AT(uint8, arg_1, 1828) = value_1 - 1;
            ++AT(uint32, arg_1, 1852);
            result = AT(uint64, arg_1, 64);
            if (result) {
                if (result < AT(uint64, arg_1, 80)) {
                    AT(uint64, arg_1, 64) = result + 1;
                    LOW8(result) = *(uint8 *)result;
                    return (uint8)result;
                }
                AT(uint32, arg_1, 176) = 1;
            } else {
                LOW32(result) = fgetc(*(void **)(arg_1 + 48));
                if ((uint32)result != -1)
                    return (uint8)result;
                AT(uint32, arg_1, 176) = 1;
            }
            LOW8(result) = 0;
            return (uint8)result;
        }
    }
    return result;
}

// Moves to the next segment of the packet.
int64 next_segment(int64 arg_1) {
    int64 result;
    int value_1;

    result = 0;
    if (!AT(uint32, arg_1, 1836)) {
        value_1 = AT(uint32, arg_1, 1832);
        if (value_1 == -1) {
            AT(uint32, arg_1, 1840) = AT(uint32, arg_1, 1568) - 1;
            if (!(uint32)start_page(arg_1)) {
                AT(uint32, arg_1, 1836) = 1;
                return 0;
            }
            result = 0;
            if ((AT(uint8, arg_1, 1827) & 1) == 0) {
                AT(uint32, arg_1, 180) = 32;
                return result;
            }
            value_1 = AT(uint32, arg_1, 1832);
        }
        AT(uint32, arg_1, 1832) = value_1 + 1;
        result = *(uint8 *)(arg_1 + value_1 + 1572);
        if ((uint32)result != 255) {
            AT(uint32, arg_1, 1836) = 1;
            AT(uint32, arg_1, 1840) = value_1;
        }
        if (value_1 + 1 >= AT(uint32, arg_1, 1568))
            AT(uint32, arg_1, 1832) = -1;
        if (AT(uint8, arg_1, 1828))
            assert_fail("next_segment", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1605, "f->bytes_in_seg == 0");
        AT(uint8, arg_1, 1828) = result;
    }
    return result;
}

// Starts pages until a packet begins.
int64 start_packet(int64 arg_1) {
    int started;
    int64 result;

    while (AT(uint32, arg_1, 1832) == -1) {
        started = start_page(arg_1);
        result = 0;
        if (!started)
            return result;
        if ((AT(uint8, arg_1, 1827) & 1) != 0) {
            AT(uint32, arg_1, 180) = 32;
            return result;
        }
    }
    result = 1;
    AT(uint32, arg_1, 1836) = 0;
    AT(uint64, arg_1, 1848) = 0;
    AT(uint8, arg_1, 1828) = 0;
    return result;
}

// Reads 32 bits from the packet byte by byte.
int64 get32_packet(int64 arg_1) {
    int get8_packet_raw_2, get8_packet_raw_3, value_1, get8_packet_raw_4, value_2, get8_packet_raw_5;

    get8_packet_raw_2 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    get8_packet_raw_3 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    value_1 = get8_packet_raw_2 | (get8_packet_raw_3 << 8);
    get8_packet_raw_4 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    value_2 = get8_packet_raw_4 << 16;
    get8_packet_raw_5 = get8_packet_raw(arg_1);
    AT(uint32, arg_1, 1848) = 0;
    return value_1 | value_2 | (uint32)(get8_packet_raw_5 << 24);
}

// ============================================================================
//  Frame Decoding
// ============================================================================

// Decodes the rest of a Vorbis audio packet.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/vorbis.s.
int64 vorbis_decode_packet_rest(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2, int *pointer_3) {
    Vec256 vector_1, vector_12;
    int value_1, value_2, value_8, get8_packet_raw_2, value_10, value_12, value_13, value_18, value_21, get8_packet_raw_3, value_22,
        codebook_decode_scalar_raw_2, value_23, value_24;
    int value_26, codebook_decode_scalar_raw_3, value_30, get8_packet_raw_4, value_31, value_32, value_33, value_42, value_43, value_44,
        value_45, value_46, value_48, value_49;
    int value_50, value_51, value_52, value_67, value_74, value_80, value_86, bits_7, value_91, value_92, value_93, value_95, value_96,
        value_97;
    int value_98, value_100, value_104, value_105, value_106, value_108, value_119, value_121, value_122, value_123, value_126, value_127,
        value_129, value_131;
    int value_132, value_135, value_136, value_137, value_141, value_143, value_146, value_148;
    int64 value_3, value_4, value_5, value_6, value_7, value_15, value_16, value_17, value_19, value_20, value_28, value_29, value_35,
        value_36;
    int64 value_37, value_38, value_39, value_40, value_41, value_53, value_54, value_56, value_58, value_59, value_60, value_61, value_62,
        value_63;
    int64 value_66, value_68, value_70, value_71, value_72, value_73, value_75, value_76, value_77, value_79, value_81, value_82, value_83,
        value_84;
    int64 value_87, value_88, value_89, value_90, value_101, value_102, value_103, value_110, value_113, value_116, value_117, value_120,
        value_124, value_125;
    int64 value_128, value_130, value_133, value_134, value_138, value_139, value_140, value_142, value_144, value_145, value_147;
    uint32 value_9, value_14, value_85, value_99;
    uint64 value_11, value_55, value_57, value_65, value_78, value_112, value_114, value_115, value_118;
    int16 bits, bits_3, bits_4;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    bool value_25, value_34, value_64;
    char value_27, value_69;
    uint16 value_47;
    Vec256 vector_11, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    float amount_1, amount_2, amount_3;
    int value_94, value_107, value_109;
    int32 value_111;
    Vec128 vector_23;
    int64 *pointer_4;
    int16 *pointer_5;
    uint8 *pointer_6;
    uint16 *bits_2;
    uint16 *bits_5;
    uint8 *pointer_7;
    uint16 *bits_6;
    uint16 *pointer_8;
    int64 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    int16 *pointer_12;
    uint8 *pointer_13;
    uint32 *pointer_14;
    uint32 src[256];
    uint8 buffer_1[256];
    uint16 dest[512];
    uint64 buffer_2[16];
    char buffer_3[4];
    uint32 *pointer_15;
    uint8 *n;
    uint32 *pointer_16;
    int16 *pointer_17;
    uint8 *pointer_18;
    int64 *pointer_19;
    uint16 *bits_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_19);
    pointer_16 = pointer_1;
    if (!(uint32)vorbis_decode_initial(arg_1, pointer_2, buffer_3, pointer_3, &value_136, &value_135))
        return 0;
    pointer_15 = pointer_2;
    value_1 = *pointer_2;
    value_2 = *pointer_3;
    value_134 = 3LL * value_135;
    value_137 = value_1;
    value_148 = value_2;
    value_143 = value_136;
    value_141 = *(uint32 *)(arg_1 + 4LL * *(uint8 *)(arg_1 + 6LL * value_135 + 524) + 184);
    pointer_19 = (int64 *)(AT(uint64, arg_1, 512) + 48 * (uint32) * (uint8 *)(arg_1 + 6LL * value_135 + 525));
    LOW32(value_3) = AT(uint32, arg_1, 4);
    if ((int)value_3 > 0) {
        value_4 = 0;
        while (1) {
            pointer_4 = pointer_19;
            value_145 = value_4;
            value_6 = *(uint8 *)(*pointer_19 + 3 * value_4 + 2);
            src[value_4] = 0;
            value_7 = *((uint8 *)pointer_4 + value_6 + 11);
            if (!*(uint16 *)(arg_1 + 2 * value_7 + 220)) {
                AT(uint32, arg_1, 180) = 21;
                return 0;
            }
            pointer_5 = *(int16 **)(arg_1 + 352);
            value_140 = 1596 * value_7;
            pointer_6 = (uint8 *)&pointer_5[798 * value_7];
            value_8 = AT(uint32, arg_1, 1848);
            pointer_17 = pointer_5;
            if (value_8 < 0)
                goto LABEL_5;
            if (!value_8)
                break;
            value_9 = AT(uint32, arg_1, 1844);
        LABEL_14:
            AT(uint32, arg_1, 1844) = value_9 >> 1;
            AT(uint32, arg_1, 1848) = value_8 - 1;
            if ((value_9 & 1) == 0)
                goto LABEL_5;
            value_11 = vorbis_data_ab5dc0[pointer_6[1588] - 1];
            bits_2 = *(uint16 **)(arg_1 + 8 * value_145 + 1312);
            value_142 = value_11;
            bits_8 = bits_2;
            if ((value_11 & 0x80000000) != 0LL) {
                *bits_2 = get_bits(arg_1, -1);
                value_12 = 0;
            } else if ((uint32)value_11 > 0x3FFF) {
                value_13 = 5 * ((uint32)value_11 >= 0x20000000) + 25;
                if ((uint32)value_11 < 0x1000000)
                    value_13 = 5 * ((uint32)value_11 >= 0x80000) + 15;
                bits = get_bits(arg_1, value_13 + vorbis_data_ab8dd0[value_11 >> value_13] - 1);
                value_14 = value_142;
                *bits_8 = bits;
                if (value_14 >= 0x1000000) {
                    if (value_14 > 0x1FFFFFFF)
                        value_12 = vorbis_data_ab8dd0[value_14 >> 30] + 30;
                    else
                        value_12 = vorbis_data_ab8dd0[value_14 >> 25] + 25;
                } else if (value_14 > 0x7FFFF) {
                    value_12 = vorbis_data_ab8dd0[value_14 >> 20] + 20;
                } else {
                    value_12 = vorbis_data_ab8dd0[value_14 >> 15] + 15;
                }
                bits_2 = bits_8;
            } else if ((uint32)value_11 >= 0x10) {
                if ((uint32)value_11 >= 0x200) {
                    bits_4 = get_bits(arg_1, vorbis_data_ab8dd0[(uint32)value_11 >> 10] + 9);
                    bits_2 = bits_8;
                    *bits_8 = bits_4;
                    value_12 = vorbis_data_ab8dd0[(uint32)value_11 >> 10] + 10;
                } else {
                    bits_3 = get_bits(arg_1, vorbis_data_ab8dd0[(uint32)value_11 >> 5] + 4);
                    bits_2 = bits_8;
                    *bits_8 = bits_3;
                    value_12 = vorbis_data_ab8dd0[(uint32)value_11 >> 5] + 5;
                }
            } else {
                value_12 = vorbis_data_ab8dd0[value_11];
                *bits_2 = get_bits(arg_1, value_12 - 1);
            }
            bits_2[1] = get_bits(arg_1, value_12 - 1);
            pointer_18 = pointer_6;
            if (*pointer_6) {
                bits_5 = bits_2;
                LOW32(value_15) = 2;
                value_16 = 0;
                n = pointer_6 + 82;
                while (1) {
                    value_17 = pointer_6[value_16 + 1];
                    value_138 = value_16;
                    value_18 = pointer_6[value_17 + 49];
                    LOW32(value_147) = pointer_6[value_17 + 33];
                    LOW32(value_139) = value_18;
                    if (value_18)
                        break;
                    codebook_decode_scalar_raw_2 = 0;
                    if ((uint32)value_147)
                        goto LABEL_57;
                LABEL_36:
                    value_16 = value_138 + 1;
                    if (value_138 + 1 >= (uint64)*pointer_6)
                        goto LABEL_78;
                }
                value_19 = pointer_6[value_17 + 65];
                value_144 = value_17;
                value_20 = AT(uint64, arg_1, 208) + 2120 * value_19;
                value_21 = AT(uint32, arg_1, 1848);
                if (value_21 <= 9) {
                    if (!value_21)
                        AT(uint32, arg_1, 1844) = 0;
                    do {
                        if (AT(uint32, arg_1, 1836) && !AT(uint8, arg_1, 1828))
                            break;
                        get8_packet_raw_3 = get8_packet_raw(arg_1);
                        if (get8_packet_raw_3 == -1)
                            break;
                        vector_2 = (Vec128)vorbis_block_ab8b90;
                        value_22 = AT(uint32, arg_1, 1848);
                        vector_2.m128i_i32[0] = get8_packet_raw_3 << value_22;
                        AT(uint64, arg_1, 1844) = v_paddd((Vec128)AT(uint64, arg_1, 1844), vector_2).m128i_u64[0];
                    } while (value_22 < 17);
                }
                codebook_decode_scalar_raw_2 = *(int16 *)(value_20 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48);
                if (codebook_decode_scalar_raw_2 < 0) {
                    codebook_decode_scalar_raw_2 = codebook_decode_scalar_raw(arg_1, value_20);
                } else {
                    value_23 = *(uint8 *)(AT(uint64, value_20, 8) + *(int16 *)(value_20 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48));
                    AT(uint32, arg_1, 1844) >>= value_23;
                    value_24 = AT(uint32, arg_1, 1848) - value_23;
                    value_25 = value_24 < 0;
                    if (value_24 <= 0)
                        value_24 = 0;
                    if (value_25)
                        codebook_decode_scalar_raw_2 = -1;
                    AT(uint32, arg_1, 1848) = value_24;
                }
                bits_5 = bits_8;
                if (AT(uint8, value_20, 27))
                    codebook_decode_scalar_raw_2 = *(uint32 *)(AT(uint64, value_20, 2104) + 4LL * codebook_decode_scalar_raw_2);
                LOW32(value_17) = value_144;
                if (!(uint32)value_147)
                    goto LABEL_36;
            LABEL_57:
                pointer_7 = &n[(uint32)(16 * value_17)];
                value_15 = (int)value_15;
                value_26 = 0;
                value_144 = (int64)pointer_7;
                value_146 = ~(-1 << value_139);
                do {
                    value_28 = *(int16 *)&pointer_7[2 * (value_146 & codebook_decode_scalar_raw_2)];
                    if (value_28 < 0) {
                        LOW16(codebook_decode_scalar_raw_3) = 0;
                    } else {
                        value_29 = AT(uint64, arg_1, 208) + 2120 * value_28;
                        value_30 = AT(uint32, arg_1, 1848);
                        if (value_30 <= 9) {
                            if (!value_30)
                                AT(uint32, arg_1, 1844) = 0;
                            do {
                                if (AT(uint32, arg_1, 1836) && !AT(uint8, arg_1, 1828))
                                    break;
                                get8_packet_raw_4 = get8_packet_raw(arg_1);
                                if (get8_packet_raw_4 == -1)
                                    break;
                                vector_3 = (Vec128)vorbis_block_ab8b90;
                                value_31 = AT(uint32, arg_1, 1848);
                                vector_3.m128i_i32[0] = get8_packet_raw_4 << value_31;
                                AT(uint64, arg_1, 1844) = v_paddd((Vec128)AT(uint64, arg_1, 1844), vector_3).m128i_u64[0];
                            } while (value_31 < 17);
                        }
                        codebook_decode_scalar_raw_3 = *(int16 *)(value_29 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48);
                        if (codebook_decode_scalar_raw_3 < 0) {
                            codebook_decode_scalar_raw_3 = codebook_decode_scalar_raw(arg_1, value_29);
                        } else {
                            value_32 =
                                *(uint8 *)(AT(uint64, value_29, 8) + *(int16 *)(value_29 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48));
                            AT(uint32, arg_1, 1844) >>= value_32;
                            value_33 = AT(uint32, arg_1, 1848) - value_32;
                            value_34 = value_33 < 0;
                            if (value_33 <= 0)
                                value_33 = 0;
                            if (value_34)
                                codebook_decode_scalar_raw_3 = -1;
                            AT(uint32, arg_1, 1848) = value_33;
                        }
                        bits_5 = bits_8;
                        if (AT(uint8, value_29, 27))
                            codebook_decode_scalar_raw_3 = *(uint32 *)(AT(uint64, value_29, 2104) + 4LL * codebook_decode_scalar_raw_3);
                        pointer_7 = (uint8 *)value_144;
                    }
                    value_27 = value_139;
                    bits_5[value_15++] = codebook_decode_scalar_raw_3;
                    ++value_26;
                    codebook_decode_scalar_raw_2 >>= value_27;
                } while (value_26 != (uint32)value_147);
                pointer_6 = (uint8 *)pointer_17 + value_140;
                goto LABEL_36;
            }
        LABEL_78:
            if (AT(uint32, arg_1, 1848) == -1) {
                value_2 = value_148;
            LABEL_5:
                value_5 = value_145;
                src[value_145] = 1;
                goto LABEL_6;
            }
            dest[0] = 257;
            value_2 = value_148;
            value_147 = *((int *)pointer_6 + 398);
            if (value_147 >= 3) {
                value_35 = 0;
                value_36 = value_147 - 2;
                value_37 = (int64)pointer_17 + value_140 + 1093;
                while (1) {
                    value_38 = *(uint8 *)(value_37 + 2 * value_35 - 1);
                    value_39 = *(uint8 *)(value_37 + 2 * value_35);
                    value_40 = (uint32)(2 * value_38);
                    value_41 = (uint32)(2 * value_39);
                    value_42 = *(uint16 *)&pointer_6[value_41 + 338];
                    value_43 = *(int16 *)((char *)bits_8 + value_40);
                    value_44 = *(int16 *)((char *)bits_8 + value_41);
                    value_45 = *(uint16 *)&pointer_6[value_40 + 338];
                    value_46 = value_42 - value_45;
                    value_47 = value_43 - value_44;
                    if (value_43 < value_44)
                        value_47 = value_44 - value_43;
                    value_48 = -(value_47 * (*(uint16 *)(value_37 + 2 * value_35 - 751) - value_45) / value_46);
                    if (value_44 - value_43 >= 0)
                        value_48 = value_47 * (*(uint16 *)(value_37 + 2 * value_35 - 751) - value_45) / value_46;
                    value_49 = (int16)bits_8[value_35 + 2];
                    value_50 = value_43 + value_48;
                    if (!bits_8[value_35 + 2])
                        break;
                    value_51 = value_142;
                    value_52 = value_50;
                    *((uint8 *)dest + value_39) = 1;
                    *((uint8 *)dest + value_38) = 1;
                    *((uint8 *)&dest[1] + value_35) = 1;
                    if (value_51 - value_50 < value_50)
                        value_52 = value_51 - value_50;
                    if (2 * value_52 > value_49) {
                        if ((value_49 & 1) != 0)
                            LOW16(value_50) = value_50 - ((uint32)(value_49 + 1) >> 1);
                        else
                            LOW16(value_50) = ((uint32)value_49 >> 1) + value_50;
                        goto LABEL_82;
                    }
                    value_2 = value_148;
                    pointer_6 = pointer_18;
                    if (value_51 - value_50 > value_50)
                        goto LABEL_84;
                    LOW16(value_50) = value_142 + ~(uint16)value_49;
                LABEL_83:
                    bits_8[value_35 + 2] = value_50;
                LABEL_84:
                    if (value_36 == ++value_35)
                        goto LABEL_98;
                }
                *((uint8 *)&dest[1] + value_35) = 0;
            LABEL_82:
                value_2 = value_148;
                pointer_6 = pointer_18;
                goto LABEL_83;
            }
        LABEL_98:
            value_53 = value_147;
            value_5 = value_145;
            bits_6 = bits_8;
            if ((int)value_147 > 0) {
                if ((uint32)value_147 < 8) {
                    value_54 = 0;
                    do {
                    LABEL_257:
                        if (!*((uint8 *)dest + value_54))
                            bits_6[value_54] = -1;
                        ++value_54;
                    } while (value_53 != value_54);
                    goto LABEL_6;
                }
                if ((uint32)value_147 >= 0x40) {
                    pointer_8 = bits_8 + 63;
                    value_55 = 0;
                    value_54 = value_147 & 0x7FFFFFC0;
                    do {
                        vector_4 = v_pcmpeqb((Vec128)0, *(Vec128 *)&dest[value_55 / 2]);
                        if ((vector_4.m128i_i8[0] & 1) != 0)
                            bits_6[value_55] = -1;
                        if ((vector_4.m128i_i8[1] & 1) != 0)
                            pointer_8[value_55 - 62] = -1;
                        if ((vector_4.m128i_i8[2] & 1) != 0)
                            pointer_8[value_55 - 61] = -1;
                        if ((vector_4.m128i_i8[3] & 1) != 0)
                            pointer_8[value_55 - 60] = -1;
                        if ((vector_4.m128i_i8[4] & 1) != 0)
                            pointer_8[value_55 - 59] = -1;
                        if ((vector_4.m128i_i8[5] & 1) != 0)
                            pointer_8[value_55 - 58] = -1;
                        if ((vector_4.m128i_i8[6] & 1) != 0)
                            pointer_8[value_55 - 57] = -1;
                        if ((vector_4.m128i_i8[7] & 1) != 0)
                            pointer_8[value_55 - 56] = -1;
                        if ((vector_4.m128i_i8[8] & 1) != 0)
                            pointer_8[value_55 - 55] = -1;
                        if ((vector_4.m128i_i8[9] & 1) != 0)
                            pointer_8[value_55 - 54] = -1;
                        vector_5 = *(Vec128 *)&dest[value_55 / 2 + 8];
                        vector_6 = *(Vec128 *)&dest[value_55 / 2 + 16];
                        vector_7 = *(Vec128 *)&dest[value_55 / 2 + 24];
                        if ((vector_4.m128i_i8[10] & 1) != 0)
                            pointer_8[value_55 - 53] = -1;
                        if ((vector_4.m128i_i8[11] & 1) != 0)
                            pointer_8[value_55 - 52] = -1;
                        if ((vector_4.m128i_i8[12] & 1) != 0)
                            pointer_8[value_55 - 51] = -1;
                        if ((vector_4.m128i_i8[13] & 1) != 0)
                            pointer_8[value_55 - 50] = -1;
                        if ((vector_4.m128i_i8[14] & 1) != 0)
                            pointer_8[value_55 - 49] = -1;
                        if ((vector_4.m128i_i8[15] & 1) != 0)
                            pointer_8[value_55 - 48] = -1;
                        vector_8 = v_pcmpeqb(vector_5, (Vec128)0);
                        if ((vector_8.m128i_i8[0] & 1) != 0)
                            pointer_8[value_55 - 47] = -1;
                        if ((vector_8.m128i_i8[1] & 1) != 0)
                            pointer_8[value_55 - 46] = -1;
                        if ((vector_8.m128i_i8[2] & 1) != 0)
                            pointer_8[value_55 - 45] = -1;
                        if ((vector_8.m128i_i8[3] & 1) != 0)
                            pointer_8[value_55 - 44] = -1;
                        if ((vector_8.m128i_i8[4] & 1) != 0)
                            pointer_8[value_55 - 43] = -1;
                        if ((vector_8.m128i_i8[5] & 1) != 0)
                            pointer_8[value_55 - 42] = -1;
                        if ((vector_8.m128i_i8[6] & 1) != 0)
                            pointer_8[value_55 - 41] = -1;
                        if ((vector_8.m128i_i8[7] & 1) != 0)
                            pointer_8[value_55 - 40] = -1;
                        if ((vector_8.m128i_i8[8] & 1) != 0)
                            pointer_8[value_55 - 39] = -1;
                        if ((vector_8.m128i_i8[9] & 1) != 0)
                            pointer_8[value_55 - 38] = -1;
                        if ((vector_8.m128i_i8[10] & 1) != 0)
                            pointer_8[value_55 - 37] = -1;
                        if ((vector_8.m128i_i8[11] & 1) != 0)
                            pointer_8[value_55 - 36] = -1;
                        if ((vector_8.m128i_i8[12] & 1) != 0)
                            pointer_8[value_55 - 35] = -1;
                        if ((vector_8.m128i_i8[13] & 1) != 0)
                            pointer_8[value_55 - 34] = -1;
                        if ((vector_8.m128i_i8[14] & 1) != 0)
                            pointer_8[value_55 - 33] = -1;
                        if ((vector_8.m128i_i8[15] & 1) != 0)
                            pointer_8[value_55 - 32] = -1;
                        *(uint128 *)vector_1.m256i_i8 = 0u;
                        vector_1.m256i_i64[2] = 0;
                        vector_1.m256i_i64[3] = 0;
                        vector_9 = v_pcmpeqb(vector_6, (Vec128)0);
                        if ((vector_9.m128i_i8[0] & 1) != 0)
                            pointer_8[value_55 - 31] = -1;
                        if ((vector_9.m128i_i8[1] & 1) != 0)
                            pointer_8[value_55 - 30] = -1;
                        if ((vector_9.m128i_i8[2] & 1) != 0)
                            pointer_8[value_55 - 29] = -1;
                        if ((vector_9.m128i_i8[3] & 1) != 0)
                            pointer_8[value_55 - 28] = -1;
                        if ((vector_9.m128i_i8[4] & 1) != 0)
                            pointer_8[value_55 - 27] = -1;
                        if ((vector_9.m128i_i8[5] & 1) != 0)
                            pointer_8[value_55 - 26] = -1;
                        if ((vector_9.m128i_i8[6] & 1) != 0)
                            pointer_8[value_55 - 25] = -1;
                        if ((vector_9.m128i_i8[7] & 1) != 0)
                            pointer_8[value_55 - 24] = -1;
                        if ((vector_9.m128i_i8[8] & 1) != 0)
                            pointer_8[value_55 - 23] = -1;
                        if ((vector_9.m128i_i8[9] & 1) != 0)
                            pointer_8[value_55 - 22] = -1;
                        if ((vector_9.m128i_i8[10] & 1) != 0)
                            pointer_8[value_55 - 21] = -1;
                        if ((vector_9.m128i_i8[11] & 1) != 0)
                            pointer_8[value_55 - 20] = -1;
                        if ((vector_9.m128i_i8[12] & 1) != 0)
                            pointer_8[value_55 - 19] = -1;
                        if ((vector_9.m128i_i8[13] & 1) != 0)
                            pointer_8[value_55 - 18] = -1;
                        if ((vector_9.m128i_i8[14] & 1) != 0)
                            pointer_8[value_55 - 17] = -1;
                        if ((vector_9.m128i_i8[15] & 1) != 0)
                            pointer_8[value_55 - 16] = -1;
                        vector_10 = v_pcmpeqb(vector_7, (Vec128)0);
                        if ((vector_10.m128i_i8[0] & 1) != 0)
                            pointer_8[value_55 - 15] = -1;
                        if ((vector_10.m128i_i8[1] & 1) != 0)
                            pointer_8[value_55 - 14] = -1;
                        if ((vector_10.m128i_i8[2] & 1) != 0)
                            pointer_8[value_55 - 13] = -1;
                        if ((vector_10.m128i_i8[3] & 1) != 0)
                            pointer_8[value_55 - 12] = -1;
                        if ((vector_10.m128i_i8[4] & 1) != 0)
                            pointer_8[value_55 - 11] = -1;
                        if ((vector_10.m128i_i8[5] & 1) != 0)
                            pointer_8[value_55 - 10] = -1;
                        if ((vector_10.m128i_i8[6] & 1) != 0)
                            pointer_8[value_55 - 9] = -1;
                        if ((vector_10.m128i_i8[7] & 1) != 0)
                            pointer_8[value_55 - 8] = -1;
                        if ((vector_10.m128i_i8[8] & 1) != 0)
                            pointer_8[value_55 - 7] = -1;
                        if ((vector_10.m128i_i8[9] & 1) != 0)
                            pointer_8[value_55 - 6] = -1;
                        if ((vector_10.m128i_i8[10] & 1) != 0)
                            pointer_8[value_55 - 5] = -1;
                        if ((vector_10.m128i_i8[11] & 1) != 0)
                            pointer_8[value_55 - 4] = -1;
                        if ((vector_10.m128i_i8[12] & 1) != 0)
                            pointer_8[value_55 - 3] = -1;
                        if ((vector_10.m128i_i8[13] & 1) != 0)
                            pointer_8[value_55 - 2] = -1;
                        if ((vector_10.m128i_i8[14] & 1) != 0)
                            pointer_8[value_55 - 1] = -1;
                        if ((vector_10.m128i_i8[15] & 1) != 0)
                            pointer_8[value_55] = -1;
                        value_55 += 64LL;
                    } while (value_54 != value_55);
                    value_53 = value_147;
                    value_5 = value_145;
                    if ((uint32)value_54 == (uint32)value_147)
                        goto LABEL_6;
                    if ((value_147 & 0x38) == 0)
                        goto LABEL_257;
                } else {
                    value_54 = 0;
                }
                value_56 = value_54;
                value_54 = value_53 & 0x7FFFFFF8;
                do {
                    value_57 = v_pcmpeqb((Vec128) * (uint64 *)((char *)dest + value_56), (Vec128)0).m128i_u64[0];
                    if ((value_57 & 1) != 0)
                        bits_6[value_56] = -1;
                    if ((value_57 & 0x100) != 0)
                        bits_6[value_56 + 1] = -1;
                    if ((value_57 & 0x10000) != 0)
                        bits_6[value_56 + 2] = -1;
                    if ((value_57 & 0x1000000) != 0)
                        bits_6[value_56 + 3] = -1;
                    if ((value_57 & 0x100000000LL) != 0)
                        bits_6[value_56 + 4] = -1;
                    if ((value_57 & 0x10000000000LL) != 0)
                        bits_6[value_56 + 5] = -1;
                    if ((value_57 & 0x1000000000000LL) != 0)
                        bits_6[value_56 + 6] = -1;
                    if ((value_57 & 0x100000000000000LL) != 0)
                        bits_6[value_56 + 7] = -1;
                    value_56 += 8;
                } while (value_54 != value_56);
                value_5 = value_145;
                if ((uint32)value_54 == (uint32)value_53)
                    goto LABEL_6;
                goto LABEL_257;
            }
        LABEL_6:
            value_3 = AT(int, arg_1, 4);
            value_4 = value_5 + 1;
            if (value_4 >= value_3)
                goto LABEL_259;
        }
        AT(uint32, arg_1, 1844) = 0;
        while (1) {
            get8_packet_raw_2 = get8_packet_raw(arg_1);
            if (get8_packet_raw_2 == -1)
                break;
            value_10 = AT(uint32, arg_1, 1848);
            value_9 = AT(uint32, arg_1, 1844) + (get8_packet_raw_2 << value_10);
            value_8 = value_10 + 8;
            AT(uint32, arg_1, 1844) = value_9;
            AT(uint32, arg_1, 1848) = value_10 + 8;
            if (value_10 >= -7)
                goto LABEL_14;
        }
        AT(uint32, arg_1, 1848) = -1;
        goto LABEL_5;
    }
LABEL_259:
    value_58 = AT(uint64, arg_1, 152);
    if (value_58 && AT(uint32, arg_1, 160) != AT(uint32, arg_1, 172))
        assert_fail("vorbis_decode_packet_rest", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 3319,
                    "f->alloc.alloc_buffer_length_in_bytes == f->temp_offset");
    memcpy(dest, src, 4LL * (int)value_3);
    if (*((uint16 *)pointer_19 + 4)) {
        value_59 = 3LL * *((uint16 *)pointer_19 + 4);
        value_60 = 0;
        value_61 = *pointer_19;
        do {
            value_62 = AT(uint8, value_61, value_60);
            value_63 = *(uint8 *)(value_61 + value_60 + 1);
            if (!src[value_62] || !src[value_63]) {
                src[value_63] = 0;
                src[value_62] = 0;
            }
            value_60 += 3;
        } while (value_59 != value_60);
    }
    value_64 = *((uint8 *)pointer_19 + 10) == 0;
    LOW32(value_147) = value_141 >> 1;
    if (!value_64) {
        pointer_9 = pointer_19;
        value_65 = 0;
        do {
            value_66 = AT(int, arg_1, 4);
            value_67 = 0;
            if (value_66 > 0) {
                value_67 = 0;
                value_68 = 0;
                pointer_10 = (uint8 *)(*pointer_19 + 2);
                do {
                    if (value_65 == *pointer_10) {
                        if (src[value_68]) {
                            value_69 = 1;
                            value_70 = 0;
                        } else {
                            value_70 = *(uint64 *)(arg_1 + 8 * value_68 + 920);
                            value_69 = 0;
                        }
                        buffer_1[value_67] = value_69;
                        buffer_2[value_67++] = value_70;
                    }
                    ++value_68;
                    pointer_10 += 3;
                } while (value_66 != value_68);
            }
            decode_residue(arg_1, buffer_2, value_67, (uint32)value_147, *((uint8 *)pointer_9 + value_65++ + 27), buffer_1);
        } while (value_65 < *((uint8 *)pointer_9 + 10));
        value_58 = AT(uint64, arg_1, 152);
        value_2 = value_148;
    }
    if (value_58 && AT(uint32, arg_1, 160) != AT(uint32, arg_1, 172))
        assert_fail("vorbis_decode_packet_rest", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 3352,
                    "f->alloc.alloc_buffer_length_in_bytes == f->temp_offset");
    value_71 = (uint32)value_147;
    value_72 = *((uint16 *)pointer_19 + 4);
    if (*((uint16 *)pointer_19 + 4)) {
        value_73 = 4LL * (uint32)value_147;
        *(uint128 *)vector_11.m256_f32 = 0u;
        *(uint64 *)&vector_11.m256_f32[4] = 0;
        *(uint64 *)&vector_11.m256_f32[6] = 0;
        vector_12 = v256_pcmpeqd(vector_1, vector_1);
        value_74 = value_147 & 0x7FFFFFF8;
        value_75 = *pointer_19;
        value_76 = 32LL * (((uint32)value_147 >> 3) & 0xFFFFFFF);
        do {
            value_77 = value_72--;
            if ((int)value_147 > 0) {
                _R9 = *(uint64 *)(arg_1 + 8LL * *(uint8 *)(value_75 + 3 * value_72) + 920);
                value_78 = *(uint64 *)(arg_1 + 8LL * *(uint8 *)(value_75 + 3 * value_72 + 1) + 920);
                if ((uint32)value_147 < 8) {
                    value_79 = 0;
                    goto LABEL_298;
                }
                if (_R9 < value_78 + value_73 && value_78 < _R9 + value_73) {
                    value_79 = 0;
                    do {
                    LABEL_298:
                        amount_2 = *(float *)(_R9 + 4 * value_79);
                        amount_3 = *(float *)(value_78 + 4 * value_79);
                        if (amount_2 <= 0.0) {
                            if (amount_3 <= 0.0) {
                                amount_1 = *(float *)(_R9 + 4 * value_79);
                                amount_2 = amount_2 - amount_3;
                            } else {
                                amount_1 = amount_2 + amount_3;
                            }
                        } else if (amount_3 <= 0.0) {
                            amount_1 = *(float *)(_R9 + 4 * value_79);
                            amount_2 = amount_2 + amount_3;
                        } else {
                            amount_1 = amount_2 - amount_3;
                        }
                        *(float *)(_R9 + 4 * value_79) = amount_2;
                        *(float *)(value_78 + 4 * value_79++) = amount_1;
                    } while (value_71 != value_79);
                    continue;
                }
                _R11 = 0;
                do {
                    vector_13 = AT(Vec256, _R9, _R11);
                    vector_14 = AT(Vec256, value_78, _R11);
                    vector_15 = v256_cmpnltps(vector_11, vector_14);
                    vector_16 = v256_cmpltps(vector_11, vector_14);
                    _YMM5 = v256_cmpnltps(vector_11, vector_13);
                    vector_17 = v256_cmpltps(vector_11, vector_13);
                    *(uint64 *)&wide_1 = *(uint64 *)vector_16.m256_f32 & *(uint64 *)_YMM5.m256_f32;
                    *((uint64 *)&wide_1 + 1) = *(uint64 *)&vector_16.m256_f32[2] & *(uint64 *)&_YMM5.m256_f32[2];
                    *(uint64 *)&wide_2 = *(uint64 *)&vector_16.m256_f32[4] & *(uint64 *)&_YMM5.m256_f32[4];
                    *((uint64 *)&wide_2 + 1) = *(uint64 *)&vector_16.m256_f32[6] & *(uint64 *)&_YMM5.m256_f32[6];
                    *(uint128 *)_YMM5.m256_f32 = wide_1;
                    *(uint128 *)&_YMM5.m256_f32[4] = wide_2;
                    *(uint64 *)&wide_3 = *(uint64 *)vector_17.m256_f32 & *(uint64 *)vector_15.m256_f32;
                    *((uint64 *)&wide_3 + 1) = *(uint64 *)&vector_17.m256_f32[2] & *(uint64 *)&vector_15.m256_f32[2];
                    *(uint64 *)&wide_4 = *(uint64 *)&vector_17.m256_f32[4] & *(uint64 *)&vector_15.m256_f32[4];
                    *((uint64 *)&wide_4 + 1) = *(uint64 *)&vector_17.m256_f32[6] & *(uint64 *)&vector_15.m256_f32[6];
                    *(uint128 *)vector_15.m256_f32 = wide_3;
                    *(uint128 *)&vector_15.m256_f32[4] = wide_4;
                    *(uint64 *)&wide_5 = *(uint64 *)vector_16.m256_f32 & *(uint64 *)vector_17.m256_f32;
                    *((uint64 *)&wide_5 + 1) = *(uint64 *)&vector_16.m256_f32[2] & *(uint64 *)&vector_17.m256_f32[2];
                    *(uint64 *)&wide_6 = *(uint64 *)&vector_16.m256_f32[4] & *(uint64 *)&vector_17.m256_f32[4];
                    *((uint64 *)&wide_6 + 1) = *(uint64 *)&vector_16.m256_f32[6] & *(uint64 *)&vector_17.m256_f32[6];
                    *(uint128 *)vector_17.m256_f32 = wide_5;
                    *(uint128 *)&vector_17.m256_f32[4] = wide_6;
                    vector_18 = v256_blendvps(v256_blendvps(vector_13, v256_addps(vector_13, vector_14), _YMM5), vector_13, vector_15);
                    *(uint64 *)&wide_7 = wide_5 ^ vector_12.m256i_i64[0];
                    *((uint64 *)&wide_7 + 1) = *(uint64 *)&vector_17.m256_f32[2] ^ vector_12.m256i_i64[1];
                    *(uint64 *)&wide_8 = wide_6 ^ vector_12.m256i_i64[2];
                    *((uint64 *)&wide_8 + 1) = *(uint64 *)&vector_17.m256_f32[6] ^ vector_12.m256i_i64[3];
                    *(uint128 *)_YMM5.m256_f32 = wide_7;
                    *(uint128 *)&_YMM5.m256_f32[4] = wide_8;
                    __asm { vmaskmovps ymmword ptr_ [r9+r11], ymm5, ymm3 }
                    AT(Vec256, value_78, _R11) = v256_blendvps(vector_18, v256_subps(vector_13, vector_14), vector_17);
                    _R11 += 32;
                } while (value_76 != _R11);
                value_79 = value_71 & 0x7FFFFFF8;
                if (value_74 != (uint32)value_71)
                    goto LABEL_298;
            }
        } while (value_77 > 1);
    }
    value_80 = AT(uint32, arg_1, 4);
    if (value_80 > 0) {
        pointer_11 = 0;
        value_133 = value_71;
        value_81 = arg_1 + 2 * value_134 + 524;
        n = (uint8 *)(4LL * (int)value_147);
        value_142 = value_81;
        while (1) {
            if (*(uint32 *)&dest[2 * (uint64)pointer_11]) {
                memset(*(void **)(arg_1 + 8LL * (uint64)pointer_11 + 920), 0, n);
                value_80 = AT(uint32, arg_1, 4);
                goto LABEL_307;
            }
            value_82 = *((uint8 *)pointer_19 + *(uint8 *)(*pointer_19 + 3LL * (uint64)pointer_11 + 2) + 11);
            if (*(uint16 *)(arg_1 + 2 * value_82 + 220)) {
                value_140 = *(uint64 *)(arg_1 + 8LL * (uint64)pointer_11 + 920);
                pointer_12 = *(int16 **)(arg_1 + 8LL * (uint64)pointer_11 + 1312);
                value_83 = AT(uint64, arg_1, 352);
                value_84 = 1596 * value_82;
                LOW32(value_145) = value_80;
                value_85 = 0;
                pointer_18 = pointer_11;
                value_86 = *(uint8 *)(value_83 + value_84 + 1588);
                value_87 = *(int *)(value_83 + value_84 + 1592);
                bits_7 = value_86 * *pointer_12;
                if (value_87 >= 2) {
                    value_88 = value_84 + value_83;
                    value_85 = 0;
                    value_89 = 1;
                    pointer_17 = pointer_12;
                    value_146 = value_86;
                    value_144 = value_87;
                    value_139 = value_88;
                    do {
                        value_90 = *(uint8 *)(value_88 + value_89 + 838);
                        value_91 = pointer_12[value_90];
                        if (value_91 >= 0) {
                            value_92 = *(uint16 *)(value_88 + 2 * value_90 + 338);
                            value_93 = value_86 * value_91;
                            value_94 = value_92 - value_85;
                            if (value_92 == value_85) {
                                bits_7 = value_93;
                            } else {
                                value_95 = value_93 - bits_7;
                                value_96 = bits_7 - value_93;
                                if (bits_7 < value_93)
                                    value_96 = value_93 - bits_7;
                                value_97 = (value_93 - bits_7) / value_94;
                                value_98 = value_93;
                                value_99 = value_147;
                                value_100 = -value_97;
                                if (value_97 > 0)
                                    value_100 = value_97;
                                if (value_92 < (int)value_147)
                                    value_99 = value_92;
                                if ((int)value_85 >= (int)value_99) {
                                    value_85 = value_92;
                                    bits_7 = value_98;
                                } else {
                                    value_101 = value_140;
                                    LOW32(bits_8) = value_98;
                                    LOW32(value_138) = value_92;
                                    *(float *)(value_140 + 4LL * value_85) =
                                        vorbis_data_3483670[(uint8)bits_7] * *(float *)(value_140 + 4LL * value_85);
                                    if (value_85 + 1 >= value_99) {
                                        value_85 = value_138;
                                        bits_7 = (int)bits_8;
                                        value_88 = value_139;
                                        value_86 = value_146;
                                        value_87 = value_144;
                                        pointer_12 = pointer_17;
                                        goto LABEL_315;
                                    }
                                    value_102 = value_85 + 1LL;
                                    value_103 = value_99;
                                    value_104 = (value_95 >> 31) | 1;
                                    value_105 = value_96 - value_94 * value_100;
                                    value_106 = 0;
                                    do {
                                        value_107 = value_105 + value_106;
                                        value_108 = value_104;
                                        value_109 = value_94;
                                        if (value_107 < value_94) {
                                            value_108 = 0;
                                            value_109 = 0;
                                        }
                                        bits_7 += value_108 + value_97;
                                        value_106 = value_107 - value_109;
                                        *(float *)(value_101 + 4 * value_102) =
                                            vorbis_data_3483670[(uint8)bits_7] * *(float *)(value_101 + 4 * value_102);
                                        ++value_102;
                                    } while (value_103 != value_102);
                                    value_85 = value_138;
                                    bits_7 = (int)bits_8;
                                    pointer_12 = pointer_17;
                                }
                                value_88 = value_139;
                                value_86 = value_146;
                                value_87 = value_144;
                            }
                        }
                    LABEL_315:
                        ++value_89;
                    } while (value_89 != value_87);
                }
                if ((int)value_85 < (int)value_147) {
                    value_110 = value_133;
                    pointer_11 = pointer_18;
                    value_111 = LOW_INT32(vorbis_data_3483670[(uint8)bits_7]);
                    value_112 = value_133 - value_85;
                    if (value_112 < 4) {
                        value_2 = value_148;
                        value_81 = value_142;
                        value_80 = value_145;
                        value_113 = value_140;
                        value_114 = value_85;
                        goto LABEL_347;
                    }
                    value_2 = value_148;
                    value_81 = value_142;
                    value_80 = value_145;
                    value_113 = value_140;
                    if (value_112 >= 0x20) {
                        LOW32(vector_19.m256_f32[0]) = value_111;
                        LOW32(vector_19.m256_f32[1]) = value_111;
                        LOW32(vector_19.m256_f32[2]) = value_111;
                        LOW32(vector_19.m256_f32[3]) = value_111;
                        LOW32(vector_19.m256_f32[4]) = value_111;
                        LOW32(vector_19.m256_f32[5]) = value_111;
                        LOW32(vector_19.m256_f32[6]) = value_111;
                        LOW32(vector_19.m256_f32[7]) = value_111;
                        value_116 = value_140 + 4LL * value_85 + 96;
                        value_117 = 0;
                        value_115 = value_112 & 0xFFFFFFFFFFFFFFE0LL;
                        do {
                            vector_20 = v256_mulps(vector_19, *(Vec256 *)(value_116 + 4 * value_117 - 64));
                            vector_21 = v256_mulps(vector_19, *(Vec256 *)(value_116 + 4 * value_117 - 32));
                            vector_22 = v256_mulps(vector_19, *(Vec256 *)(value_116 + 4 * value_117));
                            *(Vec256 *)(value_113 + 4LL * value_85 + 4 * value_117) =
                                v256_mulps(vector_19, *(Vec256 *)(value_113 + 4LL * value_85 + 4 * value_117));
                            *(Vec256 *)(value_116 + 4 * value_117 - 64) = vector_20;
                            *(Vec256 *)(value_116 + 4 * value_117 - 32) = vector_21;
                            *(Vec256 *)(value_116 + 4 * value_117) = vector_22;
                            value_117 += 32;
                        } while (value_115 != value_117);
                        if (value_112 == value_115)
                            goto LABEL_307;
                        if ((value_112 & 0x1C) == 0) {
                            value_114 = value_85 + value_115;
                            do {
                            LABEL_347:
                                *(float *)(value_113 + 4 * value_114) = *(float *)&value_111 * *(float *)(value_113 + 4 * value_114);
                                ++value_114;
                            } while (value_110 != value_114);
                            goto LABEL_307;
                        }
                    } else {
                        value_115 = 0;
                    }
                    vector_23.m128_i32[0] = value_111;
                    vector_23.m128_i32[1] = value_111;
                    vector_23.m128_i32[2] = value_111;
                    vector_23.m128_i32[3] = value_111;
                    value_118 = value_112 & 0xFFFFFFFFFFFFFFFCLL;
                    value_114 = (value_112 & 0xFFFFFFFFFFFFFFFCLL) + value_85;
                    do {
                        *(Vec128 *)(value_113 + 4LL * value_85 + 4 * value_115) =
                            v_mulps(vector_23, *(Vec128 *)(value_113 + 4LL * value_85 + 4 * value_115));
                        value_115 += 4LL;
                    } while (value_118 != value_115);
                    if (value_112 == value_118)
                        goto LABEL_307;
                    goto LABEL_347;
                }
                value_2 = value_148;
                value_81 = value_142;
                value_80 = value_145;
                pointer_11 = pointer_18;
            } else {
                AT(uint32, arg_1, 180) = 21;
            }
        LABEL_307:
            if ((int64)++pointer_11 >= value_80) {
                pointer_13 = (uint8 *)value_81;
                value_119 = value_141;
                if (value_80 > 0) {
                    value_120 = 0;
                    do
                        inverse_mdct(*(float **)(arg_1 + 8 * value_120++ + 920), value_119, arg_1, *pointer_13);
                    while (value_120 < AT(int, arg_1, 4));
                }
                break;
            }
        }
    }
    while ((uint32)get8_packet_raw(arg_1) != -1)
        ;
    value_121 = value_137;
    if (AT(uint8, arg_1, 1829)) {
        value_122 = value_141 - value_143;
        AT(uint64, arg_1, 1440) = -(int)value_147;
        AT(uint32, arg_1, 1872) = value_122;
        AT(uint32, arg_1, 1448) = 1;
        AT(uint8, arg_1, 1829) = 0;
    } else {
        value_131 = AT(uint32, arg_1, 1872);
        if (value_131) {
            value_132 = value_131 - (value_2 - value_137);
            if (value_131 >= value_2 - value_137) {
                pointer_14 = pointer_15;
                AT(uint32, arg_1, 1872) = value_132;
                value_121 = value_2;
                *pointer_14 = value_2;
            } else {
                value_121 = value_131 + value_137;
                *pointer_15 = value_131 + value_137;
                AT(uint32, arg_1, 1872) = 0;
            }
        }
    }
    value_123 = AT(uint32, arg_1, 1448);
    if (AT(uint32, arg_1, 1840) != AT(uint32, arg_1, 1856)) {
        if (!value_123)
            goto LABEL_371;
        value_128 = AT(uint64, arg_1, 1440);
    LABEL_370:
        AT(uint64, arg_1, 1440) = value_128 + value_2 - value_121;
    LABEL_371:
        if (AT(uint64, arg_1, 152) && AT(uint32, arg_1, 160) != AT(uint32, arg_1, 172))
            assert_fail("vorbis_decode_packet_rest", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 3488,
                        "f->alloc.alloc_buffer_length_in_bytes == f->temp_offset");
        *pointer_16 = value_143;
        return 1;
    }
    if (!value_123 || (AT(uint8, arg_1, 1827) & 4) == 0 ||
        (value_124 = AT(uint64, arg_1, 1440), value_125 = AT(uint64, arg_1, 1864), value_125 >= value_124 + value_143 - value_121)) {
        value_129 = value_147;
        value_130 = AT(uint64, arg_1, 1864);
        AT(uint32, arg_1, 1448) = 1;
        value_128 = value_130 - (value_129 - value_121);
        goto LABEL_370;
    }
    if (AT(int, arg_1, 1304) < 0) {
        *pointer_16 = 0;
    } else {
        value_126 = 0;
        if (value_125 >= value_124)
            value_126 = value_125 - value_124;
        value_127 = value_121 + value_126;
        if (value_127 >= value_143)
            value_127 = value_143;
        *pointer_16 = value_127;
        AT(uint64, arg_1, 1440) = value_124 + value_127;
    }
    return 1;
}
#endif

// Overlaps the window with the previous frame.
int64 vorbis_finish_frame(uint32 *pointer_1, int arg_1, int arg_2, int arg_3) {
    int value_1, value_2, value_18, value_19, value_33, value_35, value_36, value_37;
    int64 result, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_13, value_14, value_15, value_16, value_17,
        value_21;
    int64 value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_32, value_38, value_39;
    uint64 value_4, value_11, value_12;
    Vec256 vector_1, vector_2;
    Vec256 vector_3;
    Vec128 vector_4;
    uint32 value_20, value_34;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 *pointer_2;
    Vec128 *pointer_3;

    value_1 = pointer_1[326];
    result = 0;
    if (value_1 < 0)
        return result;
    value_36 = arg_1;
    value_35 = arg_3;
    value_38 = (uint32)pointer_1[326];
    if (!pointer_1[326]) {
        value_18 = pointer_1[1];
        value_37 = arg_2;
        goto LABEL_28;
    }
    value_2 = 2 * value_1;
    value_3 = 380;
    if (value_2 != pointer_1[48]) {
        value_3 = 382;
        if (value_2 != pointer_1[49])
            return result;
    }
    value_4 = *(uint64 *)&pointer_1[value_3];
    if (!value_4)
        return result;
    if ((int)pointer_1[1] <= 0LL) {
        value_33 = -1;
        if (arg_1 - arg_3 > 0)
            value_33 = arg_1 - arg_3;
        pointer_1[326] = value_33;
    LABEL_53:
        if (arg_1 < arg_3)
            arg_3 = arg_1;
        value_34 = arg_3 - arg_2;
        pointer_1[469] += value_34;
        return value_34;
    }
    value_5 = arg_2;
    value_6 = 0;
    value_37 = arg_2;
    value_7 = value_38 & 0x7FFFFFF0;
    value_8 = value_38 & 0x7FFFFFFC;
    value_39 = 4 * (arg_2 + value_38);
    value_9 = (int)pointer_1[1];
    do {
        value_10 = *(uint64 *)&pointer_1[2 * value_6 + 230];
        value_11 = *(uint64 *)&pointer_1[2 * value_6 + 294];
        value_12 = value_10 + 4 * value_5;
        if ((uint32)value_38 < 4 || value_4 < value_10 + value_39 && value_12 < value_4 + 4 * value_38) {
            value_13 = 0;
        LABEL_11:
            value_14 = value_38 - 1 - value_13;
            do {
                *(float *)(value_12 + 4 * value_13) = (float)(*(float *)(value_12 + 4 * value_13) * *(float *)(value_4 + 4 * value_13)) +
                                                      (float)(*(float *)(value_11 + 4 * value_13) * *(float *)(value_4 + 4 * value_14));
                ++value_13;
            } while (value_14-- != 0);
            goto LABEL_8;
        }
        value_13 = 0;
        if (value_11 < value_10 + value_39 && value_12 < value_11 + 4 * value_38)
            goto LABEL_11;
        if ((uint32)value_38 >= 0x10) {
            pointer_2 = (Vec256 *)(value_4 + 4 * value_38 - 32);
            value_16 = 0;
            value_17 = 4 * value_5 + 32 + value_10;
            do {
                vector_1 = *pointer_2;
                vector_2 = pointer_2[-1];
                pointer_2 -= 2;
                vector_3 = v256_fmadd231ps(
                    v256_mulps((Vec256)v256_permpd(v256_permilps(vector_2, 27), 78), *(Vec256 *)(value_11 + 4 * value_16 + 32)),
                    *(Vec256 *)(value_17 + 4 * value_16), *(Vec256 *)(value_4 + 4 * value_16 + 32));
                *(Vec256 *)(value_17 + 4 * value_16 - 32) =
                    v256_fmadd231ps(v256_mulps((Vec256)v256_permpd(v256_permilps(vector_1, 27), 78), *(Vec256 *)(value_11 + 4 * value_16)),
                                    *(Vec256 *)(value_17 + 4 * value_16 - 32), *(Vec256 *)(value_4 + 4 * value_16));
                *(Vec256 *)(value_17 + 4 * value_16) = vector_3;
                value_16 += 16;
            } while (value_7 != value_16);
            if ((uint32)value_7 == (uint32)value_38)
                goto LABEL_8;
            value_15 = value_38 & 0x7FFFFFF0;
            value_13 = value_15;
            if ((value_38 & 0xC) == 0)
                goto LABEL_11;
        } else {
            value_15 = 0;
        }
        pointer_3 = (Vec128 *)(value_4 + 4 * value_38 - 16 - 4 * value_15);
        do {
            vector_4 = (Vec128)v_permilps(*pointer_3--, 27);
            *(Vec128 *)(value_12 + 4 * value_15) = v_fmadd231ps(v_mulps(vector_4, *(Vec128 *)(value_11 + 4 * value_15)),
                                                                *(Vec128 *)(value_12 + 4 * value_15), *(Vec128 *)(value_4 + 4 * value_15));
            value_15 += 4;
        } while (value_8 != value_15);
        value_13 = value_38 & 0x7FFFFFFC;
        if ((uint32)value_8 != (uint32)value_38)
            goto LABEL_11;
    LABEL_8:
        ++value_6;
    } while (value_6 != value_9);
    value_18 = value_9;
    arg_1 = value_36;
    arg_3 = value_35;
LABEL_28:
    value_19 = -1;
    value_20 = arg_1 - arg_3;
    if (arg_1 - arg_3 > 0)
        value_19 = arg_1 - arg_3;
    pointer_1[326] = value_19;
    if (value_18 > 0) {
        value_21 = arg_3;
        value_22 = (uint32)value_18;
        value_23 = 0;
        value_24 = value_20 & 0xFFFFFFE0;
        value_25 = value_20 & 0xFFFFFFFC;
        while (arg_1 <= arg_3) {
        LABEL_32:
            if (++value_23 == value_22)
                goto LABEL_48;
        }
        value_26 = *(uint64 *)&pointer_1[2 * value_23 + 230];
        value_27 = *(uint64 *)&pointer_1[2 * value_23 + 294];
        value_28 = value_26 + 4 * value_21;
        if (value_20 >= 4) {
            if ((uint64)(value_27 - 4 * value_21 - value_26) >= 0x80) {
                arg_1 = value_36;
                arg_3 = value_35;
                if (value_20 >= 0x20) {
                    value_31 = 4 * value_21 + 96 + value_26;
                    value_32 = 0;
                    do {
                        wide_1 = *(uint128 *)(value_31 + 4 * value_32 - 96 + 16);
                        wide_3 = *(uint128 *)(value_31 + 4 * value_32 - 64 + 16);
                        wide_2 = *(uint128 *)(value_31 + 4 * value_32 - 64);
                        wide_5 = *(uint128 *)(value_31 + 4 * value_32 - 32 + 16);
                        wide_4 = *(uint128 *)(value_31 + 4 * value_32 - 32);
                        wide_7 = *(uint128 *)(value_31 + 4 * value_32 + 16);
                        wide_6 = *(uint128 *)(value_31 + 4 * value_32);
                        *(uint128 *)(value_27 + 4 * value_32) = *(uint128 *)(value_31 + 4 * value_32 - 96);
                        *(uint128 *)(value_27 + 4 * value_32 + 16) = wide_1;
                        *(uint128 *)(value_27 + 4 * value_32 + 32) = wide_2;
                        *(uint128 *)(value_27 + 4 * value_32 + 48) = wide_3;
                        *(uint128 *)(value_27 + 4 * value_32 + 64) = wide_4;
                        *(uint128 *)(value_27 + 4 * value_32 + 80) = wide_5;
                        *(uint128 *)(value_27 + 4 * value_32 + 96) = wide_6;
                        *(uint128 *)(value_27 + 4 * value_32 + 112) = wide_7;
                        value_32 += 32;
                    } while (value_24 != value_32);
                    if ((uint32)value_24 == value_20)
                        goto LABEL_32;
                    value_30 = value_20 & 0xFFFFFFE0;
                    value_29 = value_30;
                    if ((value_20 & 0x1C) == 0)
                        goto LABEL_46;
                } else {
                    value_30 = 0;
                }
                do {
                    *(uint128 *)(value_27 + 4 * value_30) = *(uint128 *)(value_28 + 4 * value_30);
                    value_30 += 4;
                } while (value_25 != value_30);
                value_29 = value_20 & 0xFFFFFFFC;
                if ((uint32)value_25 == value_20)
                    goto LABEL_32;
            } else {
                arg_1 = value_36;
                arg_3 = value_35;
                value_29 = 0;
            }
        } else {
            value_29 = 0;
        }
        do {
        LABEL_46:
            *(uint32 *)(value_27 + 4 * value_29) = *(uint32 *)(value_28 + 4 * value_29);
            ++value_29;
        } while (value_20 != value_29);
        goto LABEL_32;
    }
LABEL_48:
    arg_2 = value_37;
    result = 0;
    if (value_38)
        goto LABEL_53;
    return result;
}

// Mixes float channels into interleaved 16 bit samples.
void convert_channels_short_interleaved(void *pointer_1, int arg_1, int64 arg_2, int arg_3, int arg_4, int64 arg_5) {
    int value_1, value_3, value_7, value_8, value_10, value_11, value_17, value_18, value_19, value_48, value_60, value_61, value_62,
        value_66;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_8, vector_21, vector_23, vector_45, vector_46, vector_47, vector_48,
        vector_49, vector_50;
    Vec128 vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_60;
    Vec256 vector_6, vector_7, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_24, vector_25,
        vector_26, vector_27;
    Vec256 vector_28, vector_29, vector_30, vector_31, vector_35, vector_36, vector_37, vector_38, vector_39, vector_61, vector_62,
        vector_63, vector_64;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    int64 value_2, value_4, value_5, value_6, value_9, value_13, value_14, value_15, value_16, value_20, value_22, value_23, value_24,
        value_26;
    int64 value_28, value_29, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37, value_40, value_41, value_42,
        value_43;
    int64 value_44, value_45, value_46, value_47, value_49, value_51, value_52, value_53, value_54, value_55, value_57, value_58, value_59,
        value_64;
    int64 value_65, value_67, value_68, value_69;
    int value_12;
    uint32 value_21, value_25, value_27;
    Vec256 vector_17, vector_18, vector_19, vector_20, vector_32, vector_33, vector_34, vector_40, vector_41, vector_42, vector_43,
        vector_44;
    Vec128 vector_22, vector_59;
    uint64 value_38, value_39, value_50, value_56, value_63;
    uint8 *pointer_2;
    uint16 *pointer_3;
    uint16 *pointer_4;

    value_1 = arg_2;
    LOW32(value_69) = arg_5;
    value_67 = *(uint64 *)&arg_3;
    if ((int)arg_2 <= 6 && (uint32)pointer_1 == 2 && (uint32)arg_2 != 2) {
        vector_1.m128_i32[0] = 1056964608;
        vector_1.m128_i32[1] = 1056964608;
        vector_1.m128_i32[2] = 1056964608;
        vector_1.m128_i32[3] = 1056964608;
        vector_2.m128_i32[0] = -1090519040;
        vector_2.m128_i32[1] = -1090519040;
        vector_2.m128_i32[2] = -1090519040;
        vector_2.m128_i32[3] = -1090519040;
        vector_3.m128_i32[0] = 1065353216;
        vector_3.m128_i32[1] = 1065353216;
        vector_3.m128_i32[2] = 1065353216;
        vector_3.m128_i32[3] = 1065353216;
        vector_4.m128_i32[0] = -1082130432;
        vector_4.m128_i32[1] = -1082130432;
        vector_4.m128_i32[2] = -1082130432;
        vector_4.m128_i32[3] = -1082130432;
        vector_5.m128_i32[0] = 1191181824;
        vector_5.m128_i32[1] = 1191181824;
        vector_5.m128_i32[2] = 1191181824;
        vector_5.m128_i32[3] = 1191181824;
        vector_6.m256_f32[0] = 1.0;
        vector_6.m256_f32[1] = 1.0;
        vector_6.m256_f32[2] = 1.0;
        vector_6.m256_f32[3] = 1.0;
        vector_6.m256_f32[4] = 1.0;
        vector_6.m256_f32[5] = 1.0;
        vector_6.m256_f32[6] = 1.0;
        vector_6.m256_f32[7] = 1.0;
        LOW32(wide_1) = 1056964608;
        DWORD1(wide_1) = 1056964608;
        DWORD2(wide_1) = 1056964608;
        HIGH32(wide_1) = 1056964608;
        LOW32(wide_2) = 1056964608;
        DWORD1(wide_2) = 1056964608;
        DWORD2(wide_2) = 1056964608;
        HIGH32(wide_2) = 1056964608;
        LOW32(wide_3) = -1090519040;
        DWORD1(wide_3) = -1090519040;
        DWORD2(wide_3) = -1090519040;
        HIGH32(wide_3) = -1090519040;
        LOW32(wide_4) = -1090519040;
        DWORD1(wide_4) = -1090519040;
        DWORD2(wide_4) = -1090519040;
        HIGH32(wide_4) = -1090519040;
        LOW32(wide_5) = 1191181824;
        DWORD1(wide_5) = 1191181824;
        DWORD2(wide_5) = 1191181824;
        HIGH32(wide_5) = 1191181824;
        LOW32(wide_6) = 1191181824;
        DWORD1(wide_6) = 1191181824;
        DWORD2(wide_6) = 1191181824;
        HIGH32(wide_6) = 1191181824;
        value_2 = (uint32)arg_2;
        *(uint128 *)vector_7.m256_f32 = 0u;
        *(uint64 *)&vector_7.m256_f32[4] = 0;
        *(uint64 *)&vector_7.m256_f32[6] = 0;
        vector_8 = AS(Vec128, 0u);
        value_57 = *(uint64 *)&arg_1;
        value_66 = arg_2;
        pointer_2 = (char *)&vorbis_data_3483a70 + 6 * (int)arg_2;
        value_56 = (uint32)value_69;
        value_59 = 4LL * arg_4;
        value_3 = arg_1 + 48;
        value_58 = *(uint64 *)&arg_1 + 48LL;
        LOW8(value_3) = 1;
        while (1) {
            value_4 = value_67;
            value_62 = value_3;
            if ((int)value_69 > 0)
                break;
        LABEL_5:
            value_3 = 0;
            if ((value_62 & 1) == 0)
                return;
        }
        value_5 = value_59;
        value_6 = 0;
        value_7 = 0;
        value_8 = 0;
        value_68 = 16;
        value_64 = value_59 + 32;
        while (1) {
            value_60 = value_8;
            value_61 = value_7;
            value_55 = value_6;
            *(uint128 *)vector_64.m256_f32 = 0u;
            *(uint128 *)&vector_64.m256_f32[4] = *(uint128 *)&vector_7.m256_f32[4];
            *(uint128 *)vector_63.m256_f32 = 0u;
            *(uint128 *)&vector_63.m256_f32[4] = *(uint128 *)&vector_7.m256_f32[4];
            *(uint128 *)vector_62.m256_f32 = 0u;
            *(uint128 *)&vector_62.m256_f32[4] = *(uint128 *)&vector_7.m256_f32[4];
            *(uint128 *)vector_61.m256_f32 = 0u;
            *(uint128 *)&vector_61.m256_f32[4] = *(uint128 *)&vector_7.m256_f32[4];
            value_65 = (uint32)(value_68 + value_6);
            value_9 = (uint32)(value_69 - value_6);
            if ((int)value_65 <= (int)value_69)
                value_9 = (uint32)value_68;
            value_68 = value_9;
            if (value_1 > 0) {
                value_10 = value_65;
                value_11 = value_65;
                if ((int)value_69 < (int)value_65)
                    value_11 = value_69;
                value_12 = value_11 + value_8;
                value_13 = ((uint8)value_11 + (uint8)value_8) & 7;
                if ((value_11 & 7) == 0)
                    value_13 = 8;
                value_63 = value_12 & 0xFFFFFFFFFFFFFFFCLL;
                if ((int)value_69 < (int)value_65)
                    value_10 = value_69;
                value_14 = 0;
                value_15 = value_8 + value_10;
                value_16 = value_15 - value_13;
                switch (*pointer_2 & 6) {
                case 0:
                    goto LABEL_71;
                case 1:
                case 3:
                case 5:
                LABEL_73:
                    BUG();
                case 2:
                LABEL_50:
                    if ((int)value_68 > 0) {
                        value_33 = *(uint64 *)(value_4 + 8 * value_14);
                        value_34 = 0;
                        if ((uint32)value_12 >= 9) {
                            value_35 = 0;
                            do {
                                vector_25 =
                                    v256_addps((Vec256)v256_permpd((Vec256)v256_shufps(*(Vec256 *)((char *)&vector_61 + 8 * value_35),
                                                                                       *(Vec256 *)((char *)&vector_62 + 8 * value_35), 136),
                                                                   216),
                                               *(Vec256 *)(value_33 + value_5 + 4 * value_35));
                                wide_10 = *(uint128 *)vector_25.m256_f32;
                                wide_11 = *(uint128 *)&vector_25.m256_f32[4];
                                wide_12 = *(uint128 *)&vector_25.m256_f32[4];
                                LOW32(vector_61.m256_f32[2 * value_35]) = wide_10;
                                vector_61.m256_f32[2 * value_35 + 2] = *((float *)&wide_10 + 1);
                                vector_61.m256_f32[2 * value_35 + 4] = *((float *)&wide_10 + 2);
                                vector_61.m256_f32[2 * value_35 + 6] = *((float *)&wide_10 + 3);
                                LOW32(vector_62.m256_f32[2 * value_35]) = wide_12;
                                vector_62.m256_f32[2 * value_35 + 2] = *((float *)&wide_11 + 1);
                                vector_62.m256_f32[2 * value_35 + 4] = *((float *)&wide_11 + 2);
                                vector_62.m256_f32[2 * value_35 + 6] = *((float *)&wide_11 + 3);
                                value_35 += 8;
                            } while (value_16 != value_35);
                            value_4 = value_67;
                            value_34 = value_12 - value_13;
                        }
                        value_36 = value_5 + value_33;
                        do {
                            vector_61.m256_f32[2 * value_34] = *(float *)(value_36 + 4 * value_34) + vector_61.m256_f32[2 * value_34];
                            ++value_34;
                        } while (value_15 != value_34);
                    }
                    goto LABEL_71;
                case 4:
                LABEL_42:
                    if ((int)value_68 > 0) {
                        value_29 = *(uint64 *)(value_4 + 8 * value_14);
                        value_30 = 0;
                        if ((uint32)value_12 >= 9) {
                            value_31 = 0;
                            do {
                                vector_24 = v256_addps(
                                    (Vec256)v256_permpd((Vec256)v256_shufps(*(Vec256 *)((char *)&vector_61 + 8 * value_31 + 4),
                                                                            *(Vec256 *)((char *)&vector_62 + 8 * value_31 + 4), 136),
                                                        216),
                                    *(Vec256 *)(value_29 + value_5 + 4 * value_31));
                                wide_7 = *(uint128 *)vector_24.m256_f32;
                                wide_8 = *(uint128 *)&vector_24.m256_f32[4];
                                wide_9 = *(uint128 *)&vector_24.m256_f32[4];
                                LOW32(vector_61.m256_f32[2 * value_31 + 1]) = wide_7;
                                vector_61.m256_f32[2 * value_31 + 3] = *((float *)&wide_7 + 1);
                                vector_61.m256_f32[2 * value_31 + 5] = *((float *)&wide_7 + 2);
                                vector_61.m256_f32[2 * value_31 + 7] = *((float *)&wide_7 + 3);
                                LOW32(vector_62.m256_f32[2 * value_31 + 1]) = wide_9;
                                vector_62.m256_f32[2 * value_31 + 3] = *((float *)&wide_8 + 1);
                                vector_62.m256_f32[2 * value_31 + 5] = *((float *)&wide_8 + 2);
                                vector_62.m256_f32[2 * value_31 + 7] = *((float *)&wide_8 + 3);
                                value_31 += 8;
                            } while (value_16 != value_31);
                            value_4 = value_67;
                            value_30 = value_12 - value_13;
                        }
                        value_32 = value_5 + value_29;
                        do {
                            vector_61.m256_f32[2 * value_30 + 1] =
                                *(float *)(value_32 + 4 * value_30) + vector_61.m256_f32[2 * value_30 + 1];
                            ++value_30;
                        } while (value_15 != value_30);
                    }
                    goto LABEL_71;
                case 6:
                LABEL_58:
                    if ((int)value_68 <= 0)
                        goto LABEL_71;
                    value_37 = *(uint64 *)(value_4 + 8 * value_14);
                    value_38 = 0;
                    if ((uint32)value_12 < 4)
                        goto LABEL_68;
                    value_39 = 0;
                    if ((uint32)value_12 < 0x10)
                        goto LABEL_66;
                    value_40 = 0;
                    value_41 = value_37 + value_64;
                    do {
                        vector_26 = *(Vec256 *)((char *)&vector_61 + 8 * value_40);
                        vector_27 = *(Vec256 *)((char *)&vector_62 + 8 * value_40);
                        vector_28 = *(Vec256 *)(value_41 + 4 * value_40 - 32);
                        vector_29 = *(Vec256 *)((char *)&vector_63 + 8 * value_40);
                        vector_30 = *(Vec256 *)((char *)&vector_64 + 8 * value_40);
                        vector_31 = *(Vec256 *)(value_41 + 4 * value_40);
                        vector_32 = (Vec256)v256_shufps(vector_26, vector_27, 136);
                        vector_33 = (Vec256)v256_shufps(vector_26, vector_27, 221);
                        vector_34 = (Vec256)v256_shufps(vector_29, vector_30, 136);
                        vector_35 = (Vec256)v256_permpd((Vec256)v256_shufps(vector_29, vector_30, 221), 216);
                        vector_36 = v256_addps((Vec256)v256_permpd(vector_32, 216), vector_28);
                        vector_37 = v256_addps(vector_28, (Vec256)v256_permpd(vector_33, 216));
                        vector_38 = v256_addps(vector_31, (Vec256)v256_permpd(vector_34, 216));
                        vector_39 = v256_addps(vector_31, vector_35);
                        vector_40 = (Vec256)v256_unpckhps(vector_36, vector_37);
                        vector_41 = (Vec256)v256_unpcklps(vector_36, vector_37);
                        vector_42 = v256_perm2f128(vector_41, vector_40, 49);
                        *(Vec256 *)((char *)&vector_61 + 8 * value_40) = v256_perm2f128(vector_41, vector_40, 32);
                        vector_43 = (Vec256)v256_unpckhps(vector_38, vector_39);
                        vector_44 = (Vec256)v256_unpcklps(vector_38, vector_39);
                        *(Vec256 *)((char *)&vector_62 + 8 * value_40) = vector_42;
                        *(Vec256 *)((char *)&vector_63 + 8 * value_40) = v256_perm2f128(vector_44, vector_43, 32);
                        *(Vec256 *)((char *)&vector_64 + 8 * value_40) = v256_perm2f128(vector_44, vector_43, 49);
                        value_40 += 16;
                    } while ((value_15 & 0xFFFFFFFFFFFFFFF0LL) != value_40);
                    value_38 = value_12 & 0xFFFFFFFFFFFFFFF0LL;
                    if ((value_12 & 0xFFFFFFF0) == value_12) {
                        vector_3.m128_i32[0] = 1065353216;
                        vector_3.m128_i32[1] = 1065353216;
                        vector_3.m128_i32[2] = 1065353216;
                        vector_3.m128_i32[3] = 1065353216;
                        vector_4.m128_i32[0] = -1082130432;
                        vector_4.m128_i32[1] = -1082130432;
                        vector_4.m128_i32[2] = -1082130432;
                        vector_4.m128_i32[3] = -1082130432;
                        value_4 = value_67;
                        vector_8 = AS(Vec128, 0u);
                        goto LABEL_71;
                    }
                    vector_3.m128_i32[0] = 1065353216;
                    vector_3.m128_i32[1] = 1065353216;
                    vector_3.m128_i32[2] = 1065353216;
                    vector_3.m128_i32[3] = 1065353216;
                    vector_4.m128_i32[0] = -1082130432;
                    vector_4.m128_i32[1] = -1082130432;
                    vector_4.m128_i32[2] = -1082130432;
                    vector_4.m128_i32[3] = -1082130432;
                    value_39 = value_12 & 0xFFFFFFFFFFFFFFF0LL;
                    vector_8 = AS(Vec128, 0u);
                    if ((value_11 & 0xC) == 0)
                        goto LABEL_68;
                    do {
                    LABEL_66:
                        vector_45 = *(Vec128 *)&vector_61.m256_f32[2 * value_39];
                        vector_46 = *(Vec128 *)&vector_61.m256_f32[2 * value_39 + 4];
                        vector_47 = *(Vec128 *)(value_37 + value_5 + 4 * value_39);
                        vector_48 = v_addps(vector_47, v_shufps(vector_45, vector_46, 136));
                        vector_49 = v_addps(vector_47, v_shufps(vector_45, vector_46, 221));
                        *(Vec128 *)&vector_61.m256_f32[2 * value_39] = v_unpcklps(vector_48, vector_49);
                        *(Vec128 *)&vector_61.m256_f32[2 * value_39 + 4] = v_unpckhps(vector_48, vector_49);
                        value_39 += 4LL;
                    } while ((value_15 & 0xFFFFFFFFFFFFFFFCLL) != value_39);
                    vector_3.m128_i32[0] = 1065353216;
                    vector_3.m128_i32[1] = 1065353216;
                    vector_3.m128_i32[2] = 1065353216;
                    vector_3.m128_i32[3] = 1065353216;
                    vector_4.m128_i32[0] = -1082130432;
                    vector_4.m128_i32[1] = -1082130432;
                    vector_4.m128_i32[2] = -1082130432;
                    vector_4.m128_i32[3] = -1082130432;
                    value_38 = value_63;
                    if ((uint32)value_63 != value_12) {
                    LABEL_68:
                        value_42 = value_5 + value_37;
                        do {
                            vector_50.m128_i32[0] = *(uint32 *)(value_42 + 4 * value_38);
                            vector_50.m128_i32[1] = vector_50.m128_i32[0];
                            vector_50.m128_i32[2] = vector_50.m128_i32[0];
                            vector_50.m128_i32[3] = vector_50.m128_i32[0];
                            *(uint64 *)&vector_61.m256_f32[2 * value_38] =
                                v_addps(vector_50, (Vec128) * (uint64 *)&vector_61.m256_f32[2 * value_38]).m128_u64[0];
                            ++value_38;
                        } while (value_15 != value_38);
                    }
                    value_4 = value_67;
                LABEL_71:
                    while (2) {
                        if (++value_14 != value_2) {
                            switch (pointer_2[value_14] & 6) {
                            case 0:
                                continue;
                            case 1:
                            case 3:
                            case 5:
                                goto LABEL_73;
                            case 2:
                                goto LABEL_50;
                            case 4:
                                goto LABEL_42;
                            case 6:
                                goto LABEL_58;
                            }
                        }
                        break;
                    }
                    break;
                }
            }
            value_17 = value_61;
            value_18 = value_65;
            if (2 * (int)value_68 <= 0)
                goto LABEL_8;
            value_19 = value_65;
            value_20 = value_57 + 2LL * value_61;
            if ((int)value_69 < (int)value_65)
                value_19 = value_69;
            value_21 = 2 * (value_60 + value_19);
            if (value_21 >= 4) {
                if (value_21 < 0x20) {
                    value_22 = 0;
                LABEL_32:
                    value_26 = value_22;
                    value_22 = value_21 & 0xFFFFFFFC;
                    if ((int)value_69 < value_18)
                        value_18 = value_69;
                    value_27 = (2 * (value_60 + value_18)) & 0xFFFFFFFC;
                    do {
                        vector_21 = v_maxps(v_minps(*(Vec128 *)&vector_61.m256_f32[value_26], vector_3), vector_4);
                        vector_22 = (Vec128)v_cvttps2dq(
                            v_fmadd231ps(v_blendvps(vector_2, vector_1, v_cmpltps((Vec128)0LL, vector_21)), vector_5, vector_21));
                        *(uint64 *)(value_20 + 2 * value_26) = v_packssdw(vector_22, vector_22).m128i_u64[0];
                        value_26 += 4;
                    } while (value_27 != value_26);
                    vector_6.m256_f32[0] = 1.0;
                    vector_6.m256_f32[1] = 1.0;
                    vector_6.m256_f32[2] = 1.0;
                    vector_6.m256_f32[3] = 1.0;
                    vector_6.m256_f32[4] = 1.0;
                    vector_6.m256_f32[5] = 1.0;
                    vector_6.m256_f32[6] = 1.0;
                    vector_6.m256_f32[7] = 1.0;
                    value_18 = value_65;
                    if ((uint32)value_22 == value_21)
                        goto LABEL_8;
                    goto LABEL_37;
                }
                *(uint128 *)vector_9.m256_f32 = wide_5;
                *(uint128 *)&vector_9.m256_f32[4] = wide_6;
                *(uint128 *)vector_10.m256_f32 = wide_3;
                *(uint128 *)&vector_10.m256_f32[4] = wide_4;
                *(uint128 *)vector_11.m256_f32 = wide_1;
                *(uint128 *)&vector_11.m256_f32[4] = wide_2;
                vector_12.m256_f32[0] = -1.0;
                vector_12.m256_f32[1] = -1.0;
                vector_12.m256_f32[2] = -1.0;
                vector_12.m256_f32[3] = -1.0;
                vector_12.m256_f32[4] = -1.0;
                vector_12.m256_f32[5] = -1.0;
                vector_12.m256_f32[6] = -1.0;
                vector_12.m256_f32[7] = -1.0;
                value_23 = value_58 + 2LL * value_61;
                value_22 = value_21 & 0xFFFFFFE0;
                if ((int)value_69 < (int)value_65)
                    value_18 = value_69;
                value_24 = 0;
                value_25 = (2 * (value_60 + value_18)) & 0xFFFFFFE0;
                do {
                    vector_13 = v256_maxps(v256_minps(*(Vec256 *)((char *)&vector_62 + 4 * value_24), vector_6), vector_12);
                    vector_14 = v256_maxps(v256_minps(*(Vec256 *)((char *)&vector_61 + 4 * value_24), vector_6), vector_12);
                    vector_15 = v256_maxps(v256_minps(*(Vec256 *)((char *)&vector_63 + 4 * value_24), vector_6), vector_12);
                    vector_16 = v256_maxps(v256_minps(*(Vec256 *)((char *)&vector_64 + 4 * value_24), vector_6), vector_12);
                    vector_17 = v256_cvttps2dq(
                        v256_fmadd231ps(v256_blendvps(vector_10, vector_11, v256_cmpltps(vector_7, vector_13)), vector_9, vector_13));
                    vector_18 = v256_cvttps2dq(
                        v256_fmadd231ps(v256_blendvps(vector_10, vector_11, v256_cmpltps(vector_7, vector_14)), vector_9, vector_14));
                    vector_19 = v256_cvttps2dq(
                        v256_fmadd231ps(v256_blendvps(vector_10, vector_11, v256_cmpltps(vector_7, vector_15)), vector_9, vector_15));
                    vector_20 = v256_cvttps2dq(
                        v256_fmadd231ps(v256_blendvps(vector_10, vector_11, v256_cmpltps(vector_7, vector_16)), vector_9, vector_16));
                    *(Vec128 *)(value_23 + 2 * value_24 - 48) =
                        v_packssdw(*(Vec128 *)vector_18.m256i_i8, *(Vec128 *)&vector_18.m256i_u64[2]);
                    *(Vec128 *)(value_23 + 2 * value_24 - 32) =
                        v_packssdw(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]);
                    *(Vec128 *)(value_23 + 2 * value_24 - 16) =
                        v_packssdw(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2]);
                    *(Vec128 *)(value_23 + 2 * value_24) = v_packssdw(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2]);
                    value_24 += 32;
                } while (value_25 != value_24);
                wide_1 = *(uint128 *)vector_11.m256_f32;
                wide_2 = *(uint128 *)&vector_11.m256_f32[4];
                wide_3 = *(uint128 *)vector_10.m256_f32;
                wide_4 = *(uint128 *)&vector_10.m256_f32[4];
                wide_5 = *(uint128 *)vector_9.m256_f32;
                wide_6 = *(uint128 *)&vector_9.m256_f32[4];
                vector_3.m128_i32[0] = 1065353216;
                vector_3.m128_i32[1] = 1065353216;
                vector_3.m128_i32[2] = 1065353216;
                vector_3.m128_i32[3] = 1065353216;
                vector_4.m128_i32[0] = -1082130432;
                vector_4.m128_i32[1] = -1082130432;
                vector_4.m128_i32[2] = -1082130432;
                vector_4.m128_i32[3] = -1082130432;
                vector_5.m128_i32[0] = 1191181824;
                vector_5.m128_i32[1] = 1191181824;
                vector_5.m128_i32[2] = 1191181824;
                vector_5.m128_i32[3] = 1191181824;
                value_18 = value_65;
                vector_8 = AS(Vec128, 0u);
                if ((uint32)value_22 == value_21)
                    goto LABEL_8;
                if ((value_21 & 0x1C) != 0)
                    goto LABEL_32;
            } else {
                value_22 = 0;
            }
        LABEL_37:
            if ((int)value_69 < value_18)
                value_18 = value_69;
            value_28 = (uint32)(2 * (value_60 + value_18));
            do {
                vector_23 = (Vec128)LOW32(vector_61.m256_f32[value_22]);
                vector_23.m128_i32[0] = maxf(minf(vector_23.m128_f32[0], 1.0), -1.0);
                *(uint16 *)(value_20 + 2 * value_22++) =
                    (int)(float)((float)(vector_23.m128_f32[0] * 32767.0) +
                                 v_blendvps(vector_2, vector_1, v_cmpltss(vector_8, vector_23)).m128_f32[0]);
            } while (value_28 != value_22);
        LABEL_8:
            value_64 += 64;
            value_1 = value_66;
            value_8 = value_60 - 16;
            value_5 += 64;
            value_7 = value_17 + 32;
            value_6 = value_55 + 16;
            if (value_55 + 16 >= value_56)
                goto LABEL_5;
        }
    }
    if ((int)pointer_1 < (int)arg_2)
        value_1 = (int)pointer_1;
    if ((int)value_69 > 0) {
        vector_51.m128_i32[0] = 1056964608;
        vector_51.m128_i32[1] = 1056964608;
        vector_51.m128_i32[2] = 1056964608;
        vector_51.m128_i32[3] = 1056964608;
        vector_52.m128_i32[0] = -1090519040;
        vector_52.m128_i32[1] = -1090519040;
        vector_52.m128_i32[2] = -1090519040;
        vector_52.m128_i32[3] = -1090519040;
        vector_53.m128_i32[0] = 1065353216;
        vector_53.m128_i32[1] = 1065353216;
        vector_53.m128_i32[2] = 1065353216;
        vector_53.m128_i32[3] = 1065353216;
        vector_54.m128_i32[0] = -1082130432;
        vector_54.m128_i32[1] = -1082130432;
        vector_54.m128_i32[2] = -1082130432;
        vector_54.m128_i32[3] = -1082130432;
        vector_55.m128_i32[0] = 1191181824;
        vector_55.m128_i32[1] = 1191181824;
        vector_55.m128_i32[2] = 1191181824;
        vector_55.m128_i32[3] = 1191181824;
        value_43 = (uint32)value_1;
        value_44 = arg_4;
        pointer_3 = *(uint16 **)&arg_1;
        value_45 = 0;
        vector_56 = AS(Vec128, 0u);
        LOW32(value_64) = (uint32)pointer_1;
        value_66 = value_1;
        value_46 = 8 * ((uint32)value_1 >> 2);
        value_63 = (uint32)value_69;
        value_69 = value_1 & 0x7FFFFFFC;
        value_65 = (uint32)(2 * value_69);
        do {
            if (value_1 <= 0) {
                value_48 = 0;
            } else {
                pointer_4 = pointer_3;
                if ((uint32)value_1 >= 4) {
                    value_49 = value_67;
                    value_50 = 0;
                    value_68 = value_45;
                    pointer_3 = (uint16 *)((char *)pointer_3 + value_65);
                    value_51 = 4 * value_45;
                    do {
                        vector_57.m128_i32[0] = *(uint32 *)(value_51 + *(uint64 *)(value_49 + 4 * value_50) + 4 * value_44);
                        vector_57.m128_i32[1] = *(uint32 *)(value_51 + *(uint64 *)(value_49 + 4 * value_50 + 8) + 4 * value_44);
                        vector_57.m128_i32[2] = *(uint32 *)(value_51 + *(uint64 *)(value_49 + 4 * value_50 + 16) + 4 * value_44);
                        vector_57.m128_i32[3] = *(uint32 *)(value_51 + *(uint64 *)(value_49 + 4 * value_50 + 24) + 4 * value_44);
                        vector_58 = v_maxps(v_minps(vector_57, vector_53), vector_54);
                        vector_59 = (Vec128)v_cvttps2dq(
                            v_fmadd231ps(v_blendvps(vector_52, vector_51, v_cmpltps((Vec128)0LL, vector_58)), vector_55, vector_58));
                        *(uint64 *)&pointer_4[value_50 / 2] = v_packssdw(vector_59, vector_59).m128i_u64[0];
                        value_50 += 8LL;
                    } while (value_46 != value_50);
                    LOW32(pointer_1) = value_64;
                    value_45 = value_68;
                    value_48 = value_1;
                    value_47 = value_69;
                    if ((uint32)value_69 == (uint32)value_43)
                        goto LABEL_89;
                } else {
                    value_47 = 0;
                }
                value_52 = value_67;
                do {
                    value_53 = *(uint64 *)(value_52 + 8 * value_47++);
                    vector_60 = (Vec128) * (uint32 *)(4 * value_45 + value_53 + 4 * value_44);
                    vector_60.m128_i32[0] = maxf(minf(vector_60.m128_f32[0], 1.0), -1.0);
                    *pointer_3++ = (int)(float)((float)(vector_60.m128_f32[0] * 32767.0) +
                                                v_blendvps(vector_52, vector_51, v_cmpltss(vector_56, vector_60)).m128_f32[0]);
                } while (value_43 != value_47);
                value_48 = value_1;
            }
        LABEL_89:
            if (value_48 < (int)pointer_1) {
                value_68 = value_45;
                value_54 = (uint32)((uint32)pointer_1 + ~value_48);
                memset(pointer_3, 0, 2 * value_54 + 2);
                vector_55.m128_i32[0] = 1191181824;
                vector_55.m128_i32[1] = 1191181824;
                vector_55.m128_i32[2] = 1191181824;
                vector_55.m128_i32[3] = 1191181824;
                vector_54.m128_i32[0] = -1082130432;
                vector_54.m128_i32[1] = -1082130432;
                vector_54.m128_i32[2] = -1082130432;
                vector_54.m128_i32[3] = -1082130432;
                vector_53.m128_i32[0] = 1065353216;
                vector_53.m128_i32[1] = 1065353216;
                vector_53.m128_i32[2] = 1065353216;
                vector_53.m128_i32[3] = 1065353216;
                vector_52.m128_i32[0] = -1090519040;
                vector_52.m128_i32[1] = -1090519040;
                vector_52.m128_i32[2] = -1090519040;
                vector_52.m128_i32[3] = -1090519040;
                vector_51.m128_i32[0] = 1056964608;
                vector_51.m128_i32[1] = 1056964608;
                vector_51.m128_i32[2] = 1056964608;
                vector_51.m128_i32[3] = 1056964608;
                value_45 = value_68;
                LOW32(pointer_1) = value_64;
                value_1 = value_66;
                vector_56 = AS(Vec128, 0u);
                pointer_3 += value_54 + 1;
            }
            ++value_45;
        } while (value_45 != value_63);
    }
}

// Delivers interleaved 16 bit samples.
int64 stb_vorbis_get_samples_short_interleaved(int64 arg_1, int arg_2, int64 arg_3, int arg_4) {
    int value_1, value_2, value_3, value_4, value_6, value_7, vorbis_finish_frame_2, value_12, value_13, value_14, value_15;
    uint32 value_5, value_16;
    int64 value_8, value_9, value_10, stb_vorbis_stream_length, value_11;
    Vec256 vector_1, vector_2;

    value_1 = arg_3;
    value_16 = arg_2;
    value_2 = 0;
    value_3 = arg_4 / arg_2;
    value_15 = arg_4 / arg_2;
    do {
        value_5 = value_3 - value_2;
        if (value_3 <= value_2)
            break;
        value_6 = AT(uint32, arg_1, 1884);
        if (AT(uint32, arg_1, 1888) - value_6 + value_2 < value_3)
            value_5 = AT(uint32, arg_1, 1888) - value_6;
        if (value_5) {
            convert_channels_short_interleaved((void *)value_16, value_1, AT(uint32, arg_1, 4), arg_1 + 920, value_6, value_5);
            value_6 = AT(uint32, arg_1, 1884);
        }
        value_2 += value_5;
        AT(uint32, arg_1, 1884) = value_5 + value_6;
        if (value_2 == value_3) {
            value_2 = value_3;
            break;
        }
        if (!(uint32)vorbis_decode_packet_rest(arg_1, &value_12, &value_14, &value_13)) {
            AT(uint64, arg_1, 1884) = 0;
            break;
        }
        value_7 = value_14;
        vorbis_finish_frame_2 = vorbis_finish_frame((uint32 *)arg_1, value_12, value_14, value_13);
        value_8 = AT(int, arg_1, 4);
        if (value_8 > 0) {
            if ((uint32)value_8 >= 4) {
                value_10 = 0;
                value_9 = value_8 & 0x7FFFFFFC;
                vector_1.m256i_i64[0] = value_7;
                vector_1.m256i_i64[1] = value_7;
                vector_1.m256i_i64[2] = value_7;
                vector_1.m256i_i64[3] = value_7;
                vector_2 = v256_psllq(vector_1, 2);
                do {
                    *(Vec256 *)(arg_1 + value_10 + 1048) = v256_paddq(vector_2, *(Vec256 *)(arg_1 + value_10 + 920));
                    value_10 += 32;
                } while (32LL * (((uint32)value_8 >> 2) & 0x1FFFFFFF) != value_10);
                if ((uint32)value_9 == (uint32)value_8)
                    goto LABEL_2;
            } else {
                value_9 = 0;
            }
            do {
                *(uint64 *)(arg_1 + 8 * value_9 + 1048) = 4LL * value_7 + *(uint64 *)(arg_1 + 8 * value_9 + 920);
                ++value_9;
            } while (value_8 != value_9);
        }
    LABEL_2:
        value_4 = value_16 * value_5;
        AT(uint32, arg_1, 1884) = value_7;
        AT(uint32, arg_1, 1888) = vorbis_finish_frame_2 + value_7;
        value_3 = value_15;
        value_1 += 2 * value_4;
    } while (vorbis_finish_frame_2);
    AT(uint64, arg_1, 1456) += value_2;
    stb_vorbis_stream_length = stb_vorbis_stream_length_in_samples(arg_1);
    if (stb_vorbis_stream_length) {
        value_11 = AT(uint64, arg_1, 1456);
        if (stb_vorbis_stream_length < value_11) {
            value_2 += stb_vorbis_stream_length - value_11;
            AT(uint64, arg_1, 1456) = stb_vorbis_stream_length;
        }
    }
    return (uint32)value_2;
}

// Reads the mode and window bounds of a packet.
int64 vorbis_decode_initial(int64 arg_1, int *pointer_1, int *pointer_2, int *pointer_3, int *pointer_4, uint32 *pointer_5) {
    uint32 value_1, value_3, value_5, value_6, value_10, value_19;
    int value_2, get8_packet_raw_2, value_4, get8_packet_raw_3, ilog_2, bits, value_8, value_9, value_13, value_14, get8_packet_raw_4,
        value_15, value_16, value_17;
    int get8_packet_raw_5, value_18, value_20, value_21;
    int64 value_7, value_22;
    bool value_11;
    char value_12;
    int *pointer_6;
    int *pointer_7;
    uint8 *pointer_8;
    int *pointer_9;
    int *pointer_10;

    AT(uint64, arg_1, 1884) = 0;
    value_1 = 0;
    if (!AT(uint32, arg_1, 176)) {
        while (1) {
            if (!(uint32)maybe_start_packet(arg_1))
                return value_1;
            value_2 = AT(uint32, arg_1, 1848);
            if (value_2 < 0)
                goto LABEL_15;
            if (!value_2)
                break;
            value_3 = AT(uint32, arg_1, 1844);
        LABEL_10:
            AT(uint32, arg_1, 1844) = value_3 >> 1;
            AT(uint32, arg_1, 1848) = value_2 - 1;
            if ((value_3 & 1) == 0)
                goto LABEL_15;
            do {
                get8_packet_raw_3 = get8_packet_raw(arg_1);
                AT(uint32, arg_1, 1848) = 0;
            } while (get8_packet_raw_3 != -1);
            if (AT(uint32, arg_1, 176))
                return value_1;
        }
        AT(uint32, arg_1, 1844) = 0;
        while (1) {
            get8_packet_raw_2 = get8_packet_raw(arg_1);
            if (get8_packet_raw_2 == -1)
                break;
            value_4 = AT(uint32, arg_1, 1848);
            value_3 = AT(uint32, arg_1, 1844) + (get8_packet_raw_2 << value_4);
            value_2 = value_4 + 8;
            AT(uint32, arg_1, 1844) = value_3;
            AT(uint32, arg_1, 1848) = value_4 + 8;
            if (value_4 >= -7)
                goto LABEL_10;
        }
        AT(uint32, arg_1, 1848) = -1;
    LABEL_15:
        if (AT(uint64, arg_1, 152) && AT(uint32, arg_1, 160) != AT(uint32, arg_1, 172))
            assert_fail("vorbis_decode_initial", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 3169,
                        "f->alloc.alloc_buffer_length_in_bytes == f->temp_offset");
        value_5 = AT(uint32, arg_1, 520);
        value_1 = 0;
        ilog_2 = 0;
        if ((int)value_5 > 0) {
            value_6 = value_5 - 1;
            if (value_5 > 0x4000) {
                if (value_5 > 0x1000000) {
                    if (value_5 > 0x20000000)
                        ilog_2 = vorbis_data_ab8dd0[value_6 >> 30] + 30;
                    else
                        ilog_2 = vorbis_data_ab8dd0[value_6 >> 25] + 25;
                } else if (value_5 > 0x80000) {
                    ilog_2 = vorbis_data_ab8dd0[value_6 >> 20] + 20;
                } else {
                    ilog_2 = vorbis_data_ab8dd0[value_6 >> 15] + 15;
                }
            } else if (value_5 > 0x10) {
                if (value_5 > 0x200)
                    ilog_2 = vorbis_data_ab8dd0[value_6 >> 10] + 10;
                else
                    ilog_2 = vorbis_data_ab8dd0[value_6 >> 5] + 5;
            } else {
                ilog_2 = vorbis_data_ab8dd0[value_6];
            }
        }
        bits = get_bits(arg_1, ilog_2);
        if (bits != -1 && bits < AT(uint32, arg_1, 520)) {
            *pointer_5 = bits;
            value_7 = 3LL * bits;
            if (!*(uint8 *)(arg_1 + 2 * value_7 + 524)) {
                value_8 = AT(uint32, arg_1, 192);
                pointer_6 = pointer_2;
                pointer_7 = pointer_1;
                value_11 = 1;
                value_12 = 0;
                pointer_9 = pointer_4;
                pointer_10 = pointer_3;
                value_13 = AT(int, arg_1, 192) >> 1;
                goto LABEL_55;
            }
            value_8 = AT(uint32, arg_1, 196);
            value_9 = AT(uint32, arg_1, 1848);
            pointer_6 = pointer_2;
            pointer_7 = pointer_1;
            pointer_8 = (uint8 *)(arg_1 + 2 * value_7 + 524);
            if (value_9 < 0) {
                pointer_9 = pointer_4;
                pointer_10 = pointer_3;
                value_14 = 0;
                value_12 = 0;
            LABEL_52:
                value_13 = value_8 >> 1;
                value_11 = *pointer_8 == 0;
                if (!value_11 && !value_14) {
                    *pointer_7 = (value_8 - AT(uint32, arg_1, 192)) >> 2;
                    value_20 = (value_8 + AT(uint32, arg_1, 192)) >> 2;
                LABEL_56:
                    *pointer_6 = value_20;
                    if ((value_12 & 1) != 0) {
                        *pointer_10 = value_13;
                    } else {
                        value_21 = 3 * value_8;
                        *pointer_10 = (value_21 - AT(uint32, arg_1, 192)) >> 2;
                        value_8 = (AT(uint32, arg_1, 192) + value_21) >> 2;
                    }
                    *pointer_9 = value_8;
                    return 1;
                }
            LABEL_55:
                *pointer_7 = 0;
                value_12 |= value_11;
                value_20 = value_13;
                goto LABEL_56;
            }
            value_22 = arg_1 + 2 * value_7 + 524;
            if (value_9) {
                value_10 = AT(uint32, arg_1, 1844);
            LABEL_42:
                value_14 = value_10 & 1;
                value_16 = value_9 - 1;
                AT(uint32, arg_1, 1848) = value_16;
                if (value_16) {
                    value_17 = value_10 >> 1;
                LABEL_47:
                    value_19 = value_17;
                    value_12 = value_17 & 1;
                    AT(uint32, arg_1, 1844) = value_19 >> 1;
                    AT(uint32, arg_1, 1848) = value_16 - 1;
                    goto LABEL_51;
                }
                AT(uint32, arg_1, 1844) = 0;
                while (1) {
                    get8_packet_raw_5 = get8_packet_raw(arg_1);
                    if (get8_packet_raw_5 == -1)
                        break;
                    value_18 = AT(uint32, arg_1, 1848);
                    value_17 = AT(uint32, arg_1, 1844) + (get8_packet_raw_5 << value_18);
                    value_16 = value_18 + 8;
                    AT(uint32, arg_1, 1844) = value_17;
                    AT(uint32, arg_1, 1848) = value_18 + 8;
                    if (value_18 >= -7)
                        goto LABEL_47;
                }
                AT(uint32, arg_1, 1848) = -1;
            } else {
                AT(uint32, arg_1, 1844) = 0;
                while (1) {
                    get8_packet_raw_4 = get8_packet_raw(arg_1);
                    if (get8_packet_raw_4 == -1)
                        break;
                    value_15 = AT(uint32, arg_1, 1848);
                    value_10 = AT(uint32, arg_1, 1844) + (get8_packet_raw_4 << value_15);
                    value_9 = value_15 + 8;
                    AT(uint32, arg_1, 1844) = value_10;
                    AT(uint32, arg_1, 1848) = value_15 + 8;
                    if (value_15 >= -7)
                        goto LABEL_42;
                }
                AT(uint32, arg_1, 1848) = -1;
                value_14 = 0;
            }
            value_12 = 0;
        LABEL_51:
            pointer_6 = pointer_2;
            pointer_7 = pointer_1;
            pointer_8 = (uint8 *)value_22;
            pointer_9 = pointer_4;
            pointer_10 = pointer_3;
            goto LABEL_52;
        }
    }
    return value_1;
}

// Decodes one Huffman symbol.
int64 codebook_decode_scalar_raw(int64 arg_1, int64 arg_2) {
    int value_1, get8_packet_raw_2, value_2, value_7, value_9, value_10, value_12, value_18, value_19, value_20;
    Vec128 vector_1;
    int64 value_3, value_4, value_5, value_6, result;
    uint32 value_8, value_11, value_13, value_15, value_16, value_17;
    uint32 value_14;
    bool value_21;

    value_1 = AT(uint32, arg_1, 1848);
    if (value_1 <= 24) {
        if (!value_1)
            AT(uint32, arg_1, 1844) = 0;
        do {
            if (AT(uint32, arg_1, 1836) && !AT(uint8, arg_1, 1828))
                break;
            get8_packet_raw_2 = get8_packet_raw(arg_1);
            if (get8_packet_raw_2 == -1)
                break;
            vector_1 = (Vec128)vorbis_block_ab8b90;
            value_2 = AT(uint32, arg_1, 1848);
            vector_1.m128i_i32[0] = get8_packet_raw_2 << value_2;
            AT(uint64, arg_1, 1844) = v_paddd((Vec128)AT(uint64, arg_1, 1844), vector_1).m128i_u64[0];
        } while (value_2 < 17);
    }
    value_3 = AT(uint64, arg_2, 40);
    if (value_3) {
        value_4 = AT(int, arg_2, 4);
        if (value_4 < 9 || (value_5 = AT(uint64, arg_2, 2096)) == 0) {
            if (AT(uint8, arg_2, 27))
                assert_fail("codebook_decode_scalar_raw", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1747, "!c->sparse");
            if ((int)value_4 <= 0) {
            LABEL_30:
                AT(uint32, arg_1, 180) = 21;
            } else {
                value_6 = AT(uint64, arg_2, 8);
                result = 0;
                while (1) {
                    value_7 = AT(uint8, value_6, result);
                    if (value_7 != 255) {
                        value_8 = AT(uint32, arg_1, 1844);
                        if (*(uint32 *)(value_3 + 4 * result) == (value_8 & ((2 << (value_7 - 1)) - 1)))
                            break;
                    }
                    if (value_4 == ++result)
                        goto LABEL_30;
                }
                value_9 = AT(uint32, arg_1, 1848);
                if (value_9 >= value_7) {
                    AT(uint32, arg_1, 1844) = value_8 >> value_7;
                    value_10 = value_9 - AT(uint8, value_6, result);
                LABEL_32:
                    AT(uint32, arg_1, 1848) = value_10;
                    return result;
                }
            }
            goto LABEL_31;
        }
    LABEL_20:
        value_11 = AT(uint32, arg_1, 1844);
        value_12 = AT(uint32, arg_2, 2112);
        result = 0;
        if (value_12 >= 2) {
            value_13 = 0;
            value_14 = swap_bytes32(value_11);
            value_15 = (16 * (value_14 & 0xF0F0F0F)) | (value_14 >> 4) & 0xF0F0F0F;
            value_16 = ((value_15 >> 2) & 0x33333333) + 4 * (value_15 & 0x33333333);
            value_17 = ((value_16 >> 1) & 0x55555555) + 2 * (value_16 & 0x55555555);
            do {
                value_18 = (uint32)value_12 >> 1;
                result = ((uint32)value_12 >> 1) + value_13;
                if (*(uint32 *)(value_5 + 4 * result) <= value_17)
                    value_18 = value_12 - value_18;
                else
                    result = value_13;
                value_12 = value_18;
                value_13 = result;
            } while (value_18 > 1);
        }
        if (!AT(uint8, arg_2, 27))
            result = *(uint32 *)(AT(uint64, arg_2, 2104) + 4LL * (uint32)result);
        value_19 = *(uint8 *)(AT(uint64, arg_2, 8) + (int)result);
        value_20 = AT(uint32, arg_1, 1848);
        value_21 = value_20 < value_19;
        value_10 = value_20 - value_19;
        if (!value_21) {
            AT(uint32, arg_1, 1844) = value_11 >> value_19;
            goto LABEL_32;
        }
    LABEL_31:
        result = 0xFFFFFFFFLL;
        value_10 = 0;
        goto LABEL_32;
    }
    value_5 = AT(uint64, arg_2, 2096);
    if (value_5)
        goto LABEL_20;
    return 0xFFFFFFFFLL;
}

// Decodes the residue of the channels.
int64 decode_residue(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, uint32 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_3, value_4, value_5, value_10, value_12, value_13, i, value_18, value_20, result, value_21, value_22;
    int64 value_25, value_26, value_36, value_37, value_38, value_39, value_40, value_41, value_43, value_44, value_45, value_46, value_47,
        value_50;
    int64 value_51, value_55, value_57, value_58, value_59, value_60, value_61, value_67, value_68, value_69, value_70, value_72, value_79,
        value_81;
    int64 value_85, value_86, value_88, value_95, value_97, value_98, value_100, value_102, value_105, value_106, value_110, value_111,
        value_112, value_113;
    int64 value_114, value_115, value_116, value_117, value_118, value_119, value_121, value_122;
    uint32 value_6, value_8, value_9, value_33, value_34;
    int value_7, value_11, value_14, value_15, value_24, value_27, value_28, value_29, codebook_decode_start_2, value_30, value_31,
        value_35, value_48, value_49;
    int value_52, codebook_decode_start_3, value_53, value_54, codebook_decode_scalar_raw_2, value_62, get8_packet_raw_2, value_63,
        value_64, value_65, value_71, value_73, get8_packet_raw_3, value_74;
    int codebook_decode_scalar_raw_3, value_75, value_76, value_78, value_80, value_82, value_83, value_87, value_89, get8_packet_raw_4,
        value_90, codebook_decode_scalar_raw_4, value_91, value_92;
    int value_94, value_96, value_99, value_101, value_107, value_108, value_109, value_120;
    uint64 value_16, value_17, value_19, value_32, value_42;
    bool value_23, value_66, value_77, value_84, value_93, value_104;
    float amount_1, amount_2;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    char value_56;
    int128 wide_1, wide_2;
    Vec128 vector_5, vector_6, vector_7;
    int16 value_103;
    int *pointer_1;
    uint32 *pointer_2;
    float *pointer_3;
    float *pointer_4;
    uint8 *pointer_5;
    int *pointer_6;
    int *pointer_7;
    uint64 *pointer_8;

    value_106 = arg_6;
    value_1 = AT(uint64, arg_1, 496);
    value_2 = AT(uint64, arg_1, 208);
    value_101 = arg_3;
    value_111 = arg_4;
    value_3 = 32LL * arg_5;
    value_4 = *(uint8 *)(value_1 + value_3 + 13);
    value_103 = *(uint16 *)(arg_1 + 2LL * arg_5 + 364);
    value_5 = *(int *)(value_2 + 2120 * value_4);
    value_6 = *(uint32 *)(value_1 + value_3 + 4);
    value_113 = value_5;
    value_7 = 1;
    if (value_103 == 2)
        value_7 = arg_3;
    value_8 = *(uint32 *)(value_1 + 32LL * arg_5);
    value_9 = arg_4 * value_7;
    if (value_8 >= value_9)
        value_8 = value_9;
    if (value_6 < value_9)
        value_9 = value_6;
    value_10 = (value_9 - value_8) / *(uint32 *)(value_1 + value_3 + 8);
    value_11 = AT(uint32, arg_1, 172);
    value_12 = AT(uint64, arg_1, 152);
    value_13 = AT(int, arg_1, 4);
    if (!value_12) {
        value_16 = ((uint64)&value_100 - ((value_13 * (8LL * (int)value_10 + 8) + 15) & 0xFFFFFFFFFFFFFFF0LL)) & 0xFFFFFFFFFFFFFFE0LL;
        if ((int)value_13 <= 0)
            goto LABEL_17;
        goto LABEL_15;
    }
    value_14 = value_13 * (8 * value_10 + 8);
    value_15 = value_11 - value_14;
    if ((uint32)(value_14 - 2147483641) < 0x80000008 || value_11 < value_14 || value_15 < AT(uint32, arg_1, 168)) {
        value_16 = 0;
        if ((int)value_13 <= 0)
            goto LABEL_17;
    LABEL_15:
        value_17 = value_16 + 8 * value_13;
        for (i = 0; i != value_13; ++i) {
            *(uint64 *)(value_16 + 8 * i) = value_17;
            value_17 += 8 * (int)value_10;
        }
        goto LABEL_17;
    }
    AT(uint32, arg_1, 172) = value_15;
    value_16 = value_15 + value_12;
    if ((int)value_13 > 0)
        goto LABEL_15;
LABEL_17:
    pointer_8 = (uint64 *)value_16;
    value_105 = value_10;
    value_120 = value_11;
    value_102 = arg_1;
    value_118 = arg_2;
    pointer_7 = (int *)(value_3 + value_1);
    value_110 = (uint32)value_101;
    if (value_101 <= 0) {
        LOW32(value_20) = 0;
        if (value_103 == 2)
            goto LABEL_28;
    } else {
        value_18 = 0;
        value_19 = 4LL * (int)value_111;
        do {
            if (!AT(uint8, value_106, value_18))
                memset(*(void **)(arg_2 + 8 * value_18), 0, value_19);
            ++value_18;
        } while (value_110 != value_18);
        if (value_103 == 2 && value_101 != 1) {
            value_20 = 0;
            while (AT(uint8, value_106, value_20)) {
                if (value_110 == ++value_20)
                    goto LABEL_29;
            }
        LABEL_28:
            if ((uint32)value_20 == value_101)
                goto LABEL_29;
            value_106 = 0;
            LOW8(value_107) = value_101 < 3 || (int)value_105 <= 0;
            while (value_101 == 2) {
                value_67 = value_102;
                pointer_5 = pointer_7;
                if ((int)value_105 > 0) {
                    value_68 = 0;
                    value_69 = 0;
                    while (1) {
                        value_71 = (*pointer_5 + (uint8)value_68 * pointer_5[8]) & 1;
                        value_108 = (*(uint32 *)pointer_5 + (int)value_68 * *((uint32 *)pointer_5 + 2)) >> 1;
                        value_109 = value_71;
                        if (!value_106)
                            break;
                    LABEL_139:
                        if ((int)value_113 > 0 && (int)value_68 < (int)value_105) {
                            value_78 = value_68;
                            value_79 = 1;
                            value_110 = value_68;
                            do {
                                value_80 = pointer_7[2];
                                value_81 = *(int16 *)(*((uint64 *)pointer_7 + 3) +
                                                      16 * (uint32) * (uint8 *)(*(uint64 *)(*pointer_8 + 8 * value_69) + value_79 - 1) +
                                                      2 * value_106);
                                if (value_81 < 0) {
                                    LOW32(value_68) = value_68 + 1;
                                    value_82 = *pointer_7 + (value_78 + value_79) * value_80;
                                    value_108 = value_82 >> 1;
                                    value_109 = value_82 & 1;
                                } else {
                                    if (!(uint32)codebook_decode_deinterleave_repeat(
                                            value_102, AT(uint32, value_102, 208) + 2120 * (int)value_81, value_118, 2, (uint32)&value_109,
                                            (uint32)&value_108, value_111, value_80))
                                        goto LABEL_29;
                                    LOW32(value_68) = value_68 + 1;
                                }
                                value_83 = value_79 + 1;
                                if (value_79 >= value_113)
                                    break;
                                value_84 = value_78 + (int)value_79++ < (int)value_105;
                            } while (value_84);
                            value_67 = value_102;
                            pointer_5 = pointer_7;
                            value_68 = (uint32)(value_110 + value_83 - 1);
                        }
                        ++value_69;
                        if ((int)value_68 >= (int)value_105)
                            goto LABEL_118;
                    }
                    value_72 = AT(uint64, value_67, 208) + 2120LL * (uint8)pointer_5[13];
                    value_73 = AT(uint32, value_67, 1848);
                    if (value_73 <= 9) {
                        if (!value_73)
                            AT(uint32, value_67, 1844) = 0;
                        do {
                            if (AT(uint32, value_67, 1836) && !AT(uint8, value_67, 1828))
                                break;
                            get8_packet_raw_3 = get8_packet_raw(value_67);
                            if (get8_packet_raw_3 == -1)
                                break;
                            vector_6 = (Vec128)vorbis_block_ab8b90;
                            value_74 = AT(uint32, value_67, 1848);
                            vector_6.m128i_i32[0] = get8_packet_raw_3 << value_74;
                            AT(uint64, value_67, 1844) = v_paddd((Vec128)AT(uint64, value_67, 1844), vector_6).m128i_u64[0];
                        } while (value_74 < 17);
                    }
                    codebook_decode_scalar_raw_3 = *(int16 *)(value_72 + 2LL * (AT(uint32, value_67, 1844) & 0x3FF) + 48);
                    if (codebook_decode_scalar_raw_3 < 0) {
                        codebook_decode_scalar_raw_3 = codebook_decode_scalar_raw(value_67, value_72);
                        if (!AT(uint8, value_72, 27))
                            goto LABEL_137;
                    } else {
                        value_75 =
                            *(uint8 *)(AT(uint64, value_72, 8) + *(int16 *)(value_72 + 2LL * (AT(uint32, value_67, 1844) & 0x3FF) + 48));
                        AT(uint32, value_67, 1844) >>= value_75;
                        value_76 = AT(uint32, value_67, 1848) - value_75;
                        value_77 = value_76 < 0;
                        if (value_76 <= 0)
                            value_76 = 0;
                        if (value_77)
                            codebook_decode_scalar_raw_3 = -1;
                        AT(uint32, value_67, 1848) = value_76;
                        if (!AT(uint8, value_72, 27))
                            goto LABEL_137;
                    }
                    codebook_decode_scalar_raw_3 = *(uint32 *)(AT(uint64, value_72, 2104) + 4LL * codebook_decode_scalar_raw_3);
                LABEL_137:
                    if (codebook_decode_scalar_raw_3 == -1)
                        goto LABEL_29;
                    pointer_5 = pointer_7;
                    value_67 = value_102;
                    *(uint64 *)(*pointer_8 + 8 * value_69) = *(uint64 *)(*((uint64 *)pointer_7 + 2) + 8LL * codebook_decode_scalar_raw_3);
                    goto LABEL_139;
                }
            LABEL_118:
                if (++value_106 == 8)
                    goto LABEL_29;
            }
            value_70 = value_102;
            pointer_6 = pointer_7;
            if ((uint8)value_107)
                goto LABEL_118;
            value_85 = 0;
            value_86 = 0;
            while (1) {
                value_87 = (*pointer_6 + (int)value_85 * pointer_6[2]) / value_101;
                value_109 = (*pointer_6 + (int)value_85 * pointer_6[2]) % value_101;
                value_108 = value_87;
                if (!value_106)
                    break;
            LABEL_171:
                if ((int)value_113 > 0 && (int)value_85 < (int)value_105) {
                    value_94 = value_85;
                    value_95 = 1;
                    value_110 = value_85;
                    do {
                        value_96 = pointer_7[2];
                        value_97 =
                            *(int16 *)(*((uint64 *)pointer_7 + 3) +
                                       16 * (uint32) * (uint8 *)(*(uint64 *)(*pointer_8 + 8 * value_86) + value_95 - 1) + 2 * value_106);
                        if (value_97 < 0) {
                            LOW32(value_85) = value_85 + 1;
                            value_98 = *pointer_7 + (value_94 + (int)value_95) * value_96;
                            value_109 = (*pointer_7 + (value_94 + (int)value_95) * value_96) % value_101;
                            value_108 = value_98 / value_101;
                        } else {
                            if (!(uint32)codebook_decode_deinterleave_repeat(value_102, AT(uint32, value_102, 208) + 2120 * (int)value_97,
                                                                             value_118, value_101, (uint32)&value_109, (uint32)&value_108,
                                                                             value_111, value_96))
                                goto LABEL_29;
                            LOW32(value_85) = value_85 + 1;
                        }
                        value_99 = value_95 + 1;
                        if (value_95 >= value_113)
                            break;
                        value_84 = value_94 + (int)value_95++ < (int)value_105;
                    } while (value_84);
                    value_70 = value_102;
                    pointer_6 = pointer_7;
                    value_85 = (uint32)(value_110 + value_99 - 1);
                }
                ++value_86;
                if ((int)value_85 >= (int)value_105)
                    goto LABEL_118;
            }
            value_88 = AT(uint64, value_70, 208) + 2120LL * *((uint8 *)pointer_6 + 13);
            value_89 = AT(uint32, value_70, 1848);
            if (value_89 <= 9) {
                if (!value_89)
                    AT(uint32, value_70, 1844) = 0;
                do {
                    if (AT(uint32, value_70, 1836) && !AT(uint8, value_70, 1828))
                        break;
                    get8_packet_raw_4 = get8_packet_raw(value_70);
                    if (get8_packet_raw_4 == -1)
                        break;
                    vector_7 = (Vec128)vorbis_block_ab8b90;
                    value_90 = AT(uint32, value_70, 1848);
                    vector_7.m128i_i32[0] = get8_packet_raw_4 << value_90;
                    AT(uint64, value_70, 1844) = v_paddd((Vec128)AT(uint64, value_70, 1844), vector_7).m128i_u64[0];
                } while (value_90 < 17);
            }
            codebook_decode_scalar_raw_4 = *(int16 *)(value_88 + 2LL * (AT(uint32, value_70, 1844) & 0x3FF) + 48);
            if (codebook_decode_scalar_raw_4 < 0) {
                codebook_decode_scalar_raw_4 = codebook_decode_scalar_raw(value_70, value_88);
                if (!AT(uint8, value_88, 27))
                    goto LABEL_169;
            } else {
                value_91 = *(uint8 *)(AT(uint64, value_88, 8) + *(int16 *)(value_88 + 2LL * (AT(uint32, value_70, 1844) & 0x3FF) + 48));
                AT(uint32, value_70, 1844) >>= value_91;
                value_92 = AT(uint32, value_70, 1848) - value_91;
                value_93 = value_92 < 0;
                if (value_92 <= 0)
                    value_92 = 0;
                if (value_93)
                    codebook_decode_scalar_raw_4 = -1;
                AT(uint32, value_70, 1848) = value_92;
                if (!AT(uint8, value_88, 27))
                    goto LABEL_169;
            }
            codebook_decode_scalar_raw_4 = *(uint32 *)(AT(uint64, value_88, 2104) + 4LL * codebook_decode_scalar_raw_4);
        LABEL_169:
            if (codebook_decode_scalar_raw_4 == -1)
                goto LABEL_29;
            pointer_6 = pointer_7;
            value_70 = value_102;
            *(uint64 *)(*pointer_8 + 8 * value_86) = *(uint64 *)(*((uint64 *)pointer_7 + 2) + 8LL * codebook_decode_scalar_raw_4);
            goto LABEL_171;
        }
    }
    value_114 = 0;
    while (1) {
        value_21 = value_102;
        if ((int)value_105 > 0)
            break;
    LABEL_111:
        if (++value_114 == 8)
            goto LABEL_29;
    }
    value_117 = 0;
    value_22 = 0;
    value_23 = value_101 <= 0 || value_114 != 0;
    value_104 = value_23;
    while (1) {
        pointer_1 = pointer_7;
        if (!value_23) {
            value_60 = 0;
            while (AT(uint8, value_106, value_60)) {
            LABEL_92:
                if (++value_60 == value_110)
                    goto LABEL_34;
            }
            value_61 = AT(uint64, value_21, 208) + 2120LL * *((uint8 *)pointer_1 + 13);
            value_62 = AT(uint32, value_21, 1848);
            if (value_62 <= 9) {
                if (!value_62)
                    AT(uint32, value_21, 1844) = 0;
                do {
                    if (AT(uint32, value_21, 1836) && !AT(uint8, value_21, 1828))
                        break;
                    get8_packet_raw_2 = get8_packet_raw(value_21);
                    if (get8_packet_raw_2 == -1)
                        break;
                    vector_5 = (Vec128)vorbis_block_ab8b90;
                    value_63 = AT(uint32, value_21, 1848);
                    vector_5.m128i_i32[0] = get8_packet_raw_2 << value_63;
                    AT(uint64, value_21, 1844) = v_paddd((Vec128)AT(uint64, value_21, 1844), vector_5).m128i_u64[0];
                } while (value_63 < 17);
            }
            codebook_decode_scalar_raw_2 = *(int16 *)(value_61 + 2LL * (AT(uint32, value_21, 1844) & 0x3FF) + 48);
            if (codebook_decode_scalar_raw_2 < 0) {
                codebook_decode_scalar_raw_2 = codebook_decode_scalar_raw(value_21, value_61);
                if (!AT(uint8, value_61, 27)) {
                LABEL_90:
                    if (codebook_decode_scalar_raw_2 == -1)
                        goto LABEL_29;
                    pointer_1 = pointer_7;
                    value_21 = value_102;
                    *(uint64 *)(pointer_8[value_60] + 8 * value_117) =
                        *(uint64 *)(*((uint64 *)pointer_7 + 2) + 8LL * codebook_decode_scalar_raw_2);
                    goto LABEL_92;
                }
            } else {
                value_64 = *(uint8 *)(AT(uint64, value_61, 8) + *(int16 *)(value_61 + 2LL * (AT(uint32, value_21, 1844) & 0x3FF) + 48));
                AT(uint32, value_21, 1844) >>= value_64;
                value_65 = AT(uint32, value_21, 1848) - value_64;
                value_66 = value_65 < 0;
                if (value_65 <= 0)
                    value_65 = 0;
                if (value_66)
                    codebook_decode_scalar_raw_2 = -1;
                AT(uint32, value_21, 1848) = value_65;
                if (!AT(uint8, value_61, 27))
                    goto LABEL_90;
            }
            codebook_decode_scalar_raw_2 = *(uint32 *)(AT(uint64, value_61, 2104) + 4LL * codebook_decode_scalar_raw_2);
            goto LABEL_90;
        }
    LABEL_34:
        if ((int)value_113 <= 0) {
        LABEL_109:
            value_24 = value_105;
            goto LABEL_110;
        }
        value_24 = value_105;
        if ((int)value_22 < (int)value_105)
            break;
    LABEL_110:
        ++value_117;
        value_23 = value_104;
        if ((int)value_22 >= value_24)
            goto LABEL_111;
    }
    value_115 = 0;
    while (1) {
        value_121 = value_22;
        if (value_101 > 0)
            break;
    LABEL_84:
        value_22 = (uint32)(value_121 + 1);
        if (++value_115 >= value_113) {
            value_21 = value_102;
            goto LABEL_109;
        }
        value_24 = value_105;
        value_21 = value_102;
        if ((int)value_22 >= (int)value_105)
            goto LABEL_110;
    }
    value_25 = 0;
    while (2) {
        value_119 = value_25;
        if (AT(uint8, value_106, value_25))
            goto LABEL_39;
        value_26 = *(int16 *)(*((uint64 *)pointer_7 + 3) +
                              16 * (uint32) * (uint8 *)(*(uint64 *)(pointer_8[value_119] + 8 * value_117) + value_115) + 2 * value_114);
        if (value_26 < 0)
            goto LABEL_39;
        value_27 = pointer_7[2];
        value_28 = *pointer_7;
        pointer_2 = (uint32 *)(AT(uint64, value_102, 208) + 2120 * value_26);
        value_107 = value_27;
        value_111 = (uint32)(value_121 * value_27 + value_28);
        value_112 = *(uint64 *)(value_118 + 8 * value_119);
        if (value_103) {
            if (value_27 > 0) {
                value_29 = 0;
                value_122 = value_112 + 96;
                while (1) {
                    codebook_decode_start_2 = codebook_decode_start(value_102, pointer_2);
                    if (codebook_decode_start_2 < 0)
                        goto LABEL_29;
                    value_30 = value_111;
                    value_31 = value_107;
                    value_32 = value_112 + 4LL * (int)value_111;
                    value_33 = *pointer_2;
                    value_34 = value_107 - value_29;
                    if (value_107 - value_29 >= (int)*pointer_2)
                        value_34 = *pointer_2;
                    value_35 = value_33 * codebook_decode_start_2;
                    if (*((uint8 *)pointer_2 + 26)) {
                        if ((int)value_34 > 0) {
                            value_36 = value_34;
                            amount_1 = 0.0;
                            value_37 = 0;
                            value_38 = *((uint64 *)pointer_2 + 4) + 4LL * value_35;
                            do {
                                amount_2 = amount_1 + *(float *)(value_38 + 4 * value_37);
                                *(float *)(value_32 + 4 * value_37) = amount_2 + *(float *)(value_32 + 4 * value_37);
                                ++value_37;
                                amount_1 = amount_2 + *((float *)pointer_2 + 4);
                            } while (value_36 != value_37);
                        }
                        goto LABEL_45;
                    }
                    if ((int)value_34 > 0)
                        break;
                LABEL_45:
                    value_29 += value_33;
                    value_111 = value_33 + value_30;
                    if (value_29 >= value_31)
                        goto LABEL_39;
                }
                value_39 = *((uint64 *)pointer_2 + 4);
                value_40 = value_35;
                value_41 = value_34;
                value_42 = value_39 + 4 * value_40;
                if (value_34 >= 4) {
                    value_116 = *((uint64 *)pointer_2 + 4);
                    if (value_32 >= value_39 + 4 * (value_40 + (uint64)value_34) ||
                        value_42 >= value_112 + 4 * ((int)value_111 + (uint64)value_34)) {
                        if (value_34 >= 0x20) {
                            *(uint128 *)vector_1.m256_f32 = 0u;
                            *(uint64 *)&vector_1.m256_f32[4] = 0;
                            *(uint64 *)&vector_1.m256_f32[6] = 0;
                            value_43 = value_34 & 0x7FFFFFE0;
                            value_44 = value_122 + 4LL * (int)value_111;
                            value_45 = value_116 + 4 * value_40 + 96;
                            value_46 = 0;
                            do {
                                vector_2 = v256_addps(v256_addps(vector_1, *(Vec256 *)(value_45 + value_46 - 64)),
                                                      *(Vec256 *)(value_44 + value_46 - 64));
                                vector_3 = v256_addps(v256_addps(vector_1, *(Vec256 *)(value_45 + value_46 - 32)),
                                                      *(Vec256 *)(value_44 + value_46 - 32));
                                vector_4 = v256_addps(v256_addps(vector_1, AT(Vec256, value_45, value_46)), AT(Vec256, value_44, value_46));
                                *(Vec256 *)(value_44 + value_46 - 96) = v256_addps(
                                    v256_addps(vector_1, *(Vec256 *)(value_45 + value_46 - 96)), *(Vec256 *)(value_44 + value_46 - 96));
                                *(Vec256 *)(value_44 + value_46 - 64) = vector_2;
                                *(Vec256 *)(value_44 + value_46 - 32) = vector_3;
                                AT(Vec256, value_44, value_46) = vector_4;
                                value_46 += 128;
                            } while ((uint64)(((uint32)value_41 >> 5) & 0x3FFFFFF) << 7 != value_46);
                            if ((uint32)value_43 == (uint32)value_41)
                                goto LABEL_45;
                            if ((value_41 & 0x1C) == 0)
                                goto LABEL_69;
                        } else {
                            value_43 = 0;
                        }
                        value_47 = value_43;
                        value_43 = value_41 & 0x7FFFFFFC;
                        do {
                            *(Vec128 *)(value_32 + 4 * value_47) =
                                v_addps(v_addps((Vec128)0LL, *(Vec128 *)(value_42 + 4 * value_47)), *(Vec128 *)(value_32 + 4 * value_47));
                            value_47 += 4;
                        } while (value_43 != value_47);
                        if ((uint32)value_43 == (uint32)value_41)
                            goto LABEL_45;
                        goto LABEL_69;
                    }
                    value_43 = 0;
                } else {
                    value_43 = 0;
                }
                do {
                LABEL_69:
                    *(float *)(value_32 + 4 * value_43) =
                        (float)(*(float *)(value_42 + 4 * value_43) + 0.0) + *(float *)(value_32 + 4 * value_43);
                    ++value_43;
                } while (value_41 != value_43);
                goto LABEL_45;
            }
        LABEL_39:
            value_25 = value_119 + 1;
            if (value_119 + 1 == value_110)
                goto LABEL_84;
            continue;
        }
        break;
    }
    value_48 = value_27 / (int)*pointer_2;
    if (value_48 <= 0)
        goto LABEL_39;
    value_49 = value_28 + value_121 * value_27;
    value_50 = 0;
    value_51 = 4LL * (uint32)value_48;
    value_116 = (uint32)value_48;
    value_52 = value_107 - value_49;
    pointer_3 = (float *)(value_112 + 4LL * value_49);
    while (1) {
        LOW32(value_112) = value_52;
        codebook_decode_start_3 = codebook_decode_start(value_102, pointer_2);
        if (codebook_decode_start_3 < 0)
            break;
        value_53 = value_112;
        value_54 = value_107 - (value_50 + value_111);
        value_55 = *pointer_2;
        if (value_54 >= (int)value_55)
            value_54 = *pointer_2;
        if (value_54 > 0) {
            value_56 = *((uint8 *)pointer_2 + 26);
            wide_1 = 0u;
            pointer_4 = pointer_3;
            value_57 = *((uint64 *)pointer_2 + 4) + 4LL * (int)value_55 * codebook_decode_start_3;
            if ((int)value_55 >= (int)value_112)
                value_55 = (uint32)value_112;
            value_58 = 0;
            value_59 = 4 * value_55;
            do {
                wide_2 = wide_1;
                *(float *)&wide_2 = *(float *)&wide_1 + AT(float, value_57, value_58);
                *pointer_4 = *(float *)&wide_2 + *pointer_4;
                if (value_56)
                    wide_1 = wide_2;
                value_58 += 4;
                pointer_4 = (float *)((char *)pointer_4 + value_51);
            } while (value_59 != value_58);
        }
        ++value_50;
        value_52 = value_53 - 1;
        ++pointer_3;
        if (value_50 == value_116)
            goto LABEL_39;
    }
LABEL_29:
    result = value_102;
    AT(uint32, value_102, 172) = value_120;
    return result;
}

// Performs the inverse MDCT of a block.
int64 inverse_mdct(float *pointer_1, int arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_2, value_6, value_7, value_25, value_34, value_35, value_36, value_38, value_41, value_44, value_45, value_46,
        value_48;
    int value_77, value_81, value_84;
    int64 value_3, value_4, value_5, value_9, value_11, value_14, value_18, value_20, value_21, value_24, value_26, value_28, value_30,
        value_37;
    int64 value_39, value_40, value_43, value_47, value_49, value_50, value_51, value_52, value_53, value_54, value_55, value_59, value_62,
        value_63;
    int64 value_65, value_66, value_67, value_68, value_70, value_71, value_74, result, value_76, value_78, value_79, value_80, value_82,
        value_83;
    int64 value_88, value_89, value_90, value_92, value_94;
    uint64 value_8, value_10, value_12, value_13, value_15, value_16, value_17, value_19, value_22, value_23, value_27, value_58, value_60,
        value_61;
    uint64 value_64, value_69, value_72, value_73, value_75, value_91, value_93;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_16, vector_19, vector_20;
    Vec128 vector_6, vector_9, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30,
        vector_31, vector_32;
    Vec128 vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43,
        vector_44, vector_45, vector_46;
    Vec128 vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57,
        vector_58, vector_59, vector_60;
    Vec128 vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70, vector_71,
        vector_72, vector_79, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99, vector_100;
    Vec256 vector_7, vector_8, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_17, vector_18, vector_74, vector_76,
        vector_77, vector_78;
    Vec256 vector_82, vector_83;
    uint128 wide_1, wide_2;
    int128 wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28;
    float amount_29, amount_30, amount_31, amount_32;
    uint32 value_29, value_31, value_32, value_33, value_42, value_57, value_85, value_86, value_87;
    bool value_56;
    Vec256 vector_73, vector_75, vector_80, vector_81;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    float *pointer_6;
    float *pointer_7;
    int32 *pointer_8;
    float *pointer_9;
    float *pointer_10;
    float *pointer_11;
    uint64 *pointer_12;
    uint32 *pointer_13;
    uint16 *pointer_14;
    uint32 *pointer_15;
    uint64 *pointer_16;
    float *pointer_17;
    float *pointer_18;
    float *pointer_19;
    float *pointer_20;

    value_1 = arg_1;
    value_2 = AT(uint32, arg_2, 172);
    value_3 = AT(uint64, arg_2, 152);
    value_4 = (uint32)(arg_1 >> 1);
    value_5 = (int)value_4;
    if (value_3) {
        if ((uint32)(4 * value_4 - 2147483641) >= 0x80000008 &&
            (value_6 = (4 * value_4 + 7) & 0x7FFFFFF8, value_7 = value_2 - value_6, value_2 >= value_6) &&
            value_7 >= AT(uint32, arg_2, 168)) {
            AT(uint32, arg_2, 172) = value_7;
            value_8 = value_7 + value_3;
        } else {
            value_8 = 0;
        }
    } else {
        value_8 = ((uint64)&value_76 - ((4LL * (int)value_4 + 15) & 0xFFFFFFFFFFFFFFF0LL)) & 0xFFFFFFFFFFFFFFE0LL;
    }
    value_9 = arg_3;
    value_10 = value_8 + 4LL * (int)value_4;
    value_11 = 4LL * (int)value_4;
    pointer_2 = (float *)(value_10 - 8);
    value_77 = value_1;
    value_94 = arg_2;
    value_85 = value_2;
    value_12 = *(uint64 *)(arg_2 + 8 * value_9 + 1472);
    value_88 = value_11;
    value_92 = value_9;
    value_91 = value_10;
    pointer_19 = (float *)value_12;
    if ((uint32)value_4) {
        value_13 = value_11 - 16;
        if ((uint64)(value_11 - 16) >= 0x100) {
            value_79 = value_4;
            value_15 = value_13 >> 4;
            value_16 = 4LL * (int)value_4 - 8 * (value_13 >> 4) + value_8 - 8;
            if ((uint64)pointer_1 < value_10 && value_16 < (uint64)pointer_1 + (value_13 | 0xC) ||
                value_12 < value_10 && value_16 < value_12 + 8 * value_15 + 8) {
                value_12 = (uint64)pointer_19;
                value_14 = value_8 + 4LL * (int)value_4;
                pointer_3 = pointer_1;
                pointer_4 = pointer_19;
            } else {
                vector_1.m256i_i64[0] = 0x400000000LL;
                vector_1.m256i_i64[1] = 0x400000000LL;
                vector_1.m256i_i64[2] = 0x400000000LL;
                vector_1.m256i_i64[3] = 0x400000000LL;
                vector_2.m256i_i64[0] = 0x600000002LL;
                vector_2.m256i_i64[1] = 0x600000002LL;
                vector_2.m256i_i64[2] = 0x600000002LL;
                vector_2.m256i_i64[3] = 0x600000002LL;
                value_17 = value_15 + 1;
                value_12 = (uint64)pointer_19;
                value_18 = 8;
                value_19 = ~value_15;
                if ((value_17 & 7) != 0)
                    value_18 = value_17 & 7;
                value_20 = 0;
                value_21 = 0;
                value_22 = value_17 - value_18;
                value_23 = value_18 + value_19;
                pointer_4 = &pointer_19[2 * value_22];
                value_24 = 4LL * (int)value_4 + value_8 - 64;
                pointer_2 -= 2 * value_22;
                value_14 = value_8 + 4LL * (int)value_4 - 8 * value_22;
                pointer_3 = &pointer_1[4 * value_22];
                do {
                    vector_3 = *(Vec256 *)&pointer_1[value_21 + 16];
                    vector_4 = *(Vec256 *)&pointer_1[value_21 + 24];
                    vector_5 = *(Vec256 *)&pointer_1[value_21 + 8];
                    vector_6 = *(Vec128 *)&pointer_1[value_21 + 4];
                    vector_7 = (Vec256)v256_permps(vector_1, vector_4);
                    vector_8 = (Vec256)v256_permps(vector_1, vector_3);
                    wide_1 = (uint128)AS(long, v256_permps(vector_1, vector_5));
                    wide_2 = (uint128)AS(long, v256_permps(vector_2, vector_5));
                    vector_9 = *(Vec128 *)&pointer_1[value_21];
                    vector_10 = v256_blendps((Vec256)v256_permps(vector_2, vector_3), (Vec256)v256_permps(vector_2, vector_4), 192);
                    *(uint64 *)&wide_3 = v_unpcklps(vector_9, vector_6).m128_u64[0];
                    *(uint64 *)&wide_2 = v_unpckhps(vector_9, vector_6).m128_u64[0];
                    *(uint128 *)vector_5.m256i_i8 = wide_2;
                    vector_5.m256i_i64[2] = 0;
                    vector_5.m256i_i64[3] = 0;
                    vector_11 = *(Vec256 *)(value_12 + value_21 * 2 + 32);
                    *((uint64 *)&wide_3 + 1) = *((uint64 *)&wide_1 + 1);
                    *(uint128 *)vector_12.m256_f32 = wide_3;
                    *(uint64 *)&vector_12.m256_f32[4] = 0;
                    *(uint64 *)&vector_12.m256_f32[6] = 0;
                    vector_13 = v256_blendps((Vec256)vector_5, vector_10, 240);
                    vector_14 = *(Vec256 *)(value_12 + value_21 * 2);
                    vector_15 = v256_blendps(vector_12, v256_blendps(vector_8, vector_7, 192), 240);
                    value_21 += 32;
                    vector_16 = (Vec256)v256_shufps(vector_14, vector_11, 136);
                    vector_17 = (Vec256)v256_permpd((Vec256)v256_shufps(vector_14, vector_11, 221), 216);
                    vector_18 = (Vec256)v256_permpd(vector_16, 216);
                    *(uint64 *)&wide_4 = *(uint64 *)vector_17.m256_f32 ^ 0x8000000080000000LL;
                    *((uint64 *)&wide_4 + 1) = *(uint64 *)&vector_17.m256_f32[2] ^ 0x8000000080000000LL;
                    *(uint64 *)&wide_5 = *(uint64 *)&vector_17.m256_f32[4] ^ 0x8000000080000000LL;
                    *((uint64 *)&wide_5 + 1) = *(uint64 *)&vector_17.m256_f32[6] ^ 0x8000000080000000LL;
                    *(uint128 *)vector_11.m256_f32 = wide_4;
                    *(uint128 *)&vector_11.m256_f32[4] = wide_5;
                    vector_19 = (Vec256)v256_fmadd231ps(v256_mulps(vector_11, vector_13), vector_15, vector_18);
                    vector_20 = (Vec256)v256_fmadd231ps(v256_mulps(vector_18, vector_13), vector_15, vector_17);
                    *(Vec256 *)(value_24 + 8 * value_20) = v256_blendps((Vec256)v256_permps((Vec256)vorbis_block_aec8c0, vector_20),
                                                                        (Vec256)v256_permps((Vec256)vorbis_block_aea8a0, vector_19), 170);
                    *(Vec256 *)(value_24 + 8 * value_20 + 32) =
                        v256_blendps((Vec256)v256_permps((Vec256)vorbis_block_ae8280, vector_20),
                                     (Vec256)v256_permps((Vec256)vorbis_block_aea060, vector_19), 170);
                    value_20 -= 8;
                } while (value_23 != value_20);
                value_1 = value_77;
            }
            LOW32(value_4) = value_79;
        } else {
            value_14 = value_8 + 4LL * (int)value_4;
            pointer_3 = pointer_1;
            pointer_4 = (float *)value_12;
        }
        do {
            *(float *)(value_14 - 4) = (float)(*pointer_3 * *pointer_4) - (float)(pointer_3[2] * pointer_4[1]);
            value_14 = (int64)pointer_2;
            amount_1 = pointer_3[2];
            wide_6 = *(uint32 *)pointer_3;
            pointer_3 += 4;
            amount_2 = (float)(*(float *)&wide_6 * pointer_4[1]) + (float)(amount_1 * *pointer_4);
            pointer_4 += 2;
            *pointer_2 = amount_2;
            pointer_2 -= 2;
        } while (pointer_3 != &pointer_1[value_5]);
    } else {
        pointer_4 = (float *)value_12;
    }
    value_25 = value_1 >> 2;
    if ((uint64)pointer_2 >= value_8) {
        pointer_5 = &pointer_1[value_5 - 1];
        do {
            pointer_2[1] = (float)(*(pointer_5 - 2) * pointer_4[1]) - (float)(*pointer_5 * *pointer_4);
            wide_7 = *(uint32 *)pointer_5;
            amount_3 = *pointer_4 * *(pointer_5 - 2);
            pointer_5 -= 4;
            amount_4 = (float)-(float)(*(float *)&wide_7 * pointer_4[1]) - amount_3;
            pointer_4 += 2;
            *pointer_2 = amount_4;
            pointer_2 -= 2;
        } while ((uint64)pointer_2 >= value_8);
    }
    pointer_6 = (float *)(value_12 + 4 * value_5 - 32);
    if ((uint64)pointer_6 >= value_12) {
        pointer_7 = &pointer_1[value_25 + 3];
        value_26 = value_8 + 4LL * value_25 + 4;
        value_27 = 0;
        do {
            amount_5 = AT(float, value_26, value_27);
            amount_6 = *(float *)(value_8 + value_27 + 4);
            amount_7 = *(float *)(value_8 + 4LL * value_25 + value_27) - AT(float, value_8, value_27);
            pointer_7[value_27 / 4 - 2] = amount_5 + amount_6;
            pointer_1[value_25 + value_27 / 4] = *(float *)(value_8 + 4LL * value_25 + value_27) + AT(float, value_8, value_27);
            pointer_1[value_27 / 4 + 1] = (float)((float)(amount_5 - amount_6) * pointer_6[4]) - (float)(amount_7 * pointer_6[5]);
            pointer_1[value_27 / 4] = (float)(amount_7 * pointer_6[4]) + (float)((float)(amount_5 - amount_6) * pointer_6[5]);
            amount_8 = *(float *)(value_26 + value_27 + 8);
            wide_8 = *(uint32 *)(value_8 + value_27 + 12);
            amount_9 = *(float *)(value_26 + value_27 + 4) - *(float *)(value_8 + value_27 + 8);
            pointer_7[value_27 / 4] = amount_8 + *(float *)&wide_8;
            pointer_7[value_27 / 4 - 1] = *(float *)(value_26 + value_27 + 4) + *(float *)(value_8 + value_27 + 8);
            pointer_1[value_27 / 4 + 3] = (float)((float)(amount_8 - *(float *)&wide_8) * *pointer_6) - (float)(amount_9 * pointer_6[1]);
            amount_10 = (float)(amount_9 * *pointer_6) + (float)((float)(amount_8 - *(float *)&wide_8) * pointer_6[1]);
            pointer_6 -= 8;
            pointer_1[value_27 / 4 + 2] = amount_10;
            value_27 += 16LL;
        } while ((uint64)pointer_6 >= value_12);
    }
    value_93 = value_8;
    value_90 = value_25;
    LOW32(value_80) = value_1 >> 2;
    value_82 = (uint32)(value_1 >> 3);
    if (value_1 < 0) {
        value_78 = 0;
    } else {
        if ((uint32)value_1 > 0x3FFF) {
            if ((uint32)value_1 > 0xFFFFFF) {
                if ((uint32)value_1 > 0x1FFFFFFF)
                    value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 30] + 30);
                else
                    value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 25] + 25);
            } else if ((uint32)value_1 > 0x7FFFF) {
                value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 20] + 20);
            } else {
                value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 15] + 15);
            }
        } else if ((uint32)value_1 > 0xF) {
            if ((uint32)value_1 > 0x1FF)
                value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 10] + 10);
            else
                value_28 = (uint32)(vorbis_data_ab8dd0[(uint32)value_1 >> 5] + 5);
        } else {
            value_28 = (uint32)vorbis_data_ab8dd0[value_1];
        }
        value_78 = value_28;
    }
    value_29 = value_1 >> 4;
    value_30 = (uint32)(value_4 - 1);
    value_31 = -(int)value_82;
    imdct_step3_iter0_loop((void *)(uint32)(value_1 >> 4), pointer_1, value_30, (uint32) - (int)value_82, value_12);
    imdct_step3_iter0_loop((void *)value_29, pointer_1, (uint32)(value_30 - value_80), value_31, pointer_19);
    value_32 = -value_29;
    value_79 = value_30;
    value_33 = value_77 >> 5;
    imdct_step3_inner_r_loop((void *)(uint32)(value_77 >> 5), (int)pointer_1, (uint32)value_30, value_32, pointer_19, 16);
    value_34 = value_30;
    LOW32(value_30) = value_82;
    imdct_step3_inner_r_loop((void *)value_33, (int)pointer_1, (uint32)(value_34 - value_82), value_32, pointer_19, 16);
    value_35 = 2 * value_30;
    LOW32(value_30) = value_79;
    imdct_step3_inner_r_loop((void *)value_33, (int)pointer_1, (uint32)(value_79 - value_35), value_32, pointer_19, 16);
    value_84 = value_33;
    pointer_20 = pointer_1;
    imdct_step3_inner_r_loop((void *)value_33, (int)pointer_1, (uint32)(value_30 - 3 * value_82), value_32, pointer_19, 16);
    value_36 = value_78;
    value_37 = 2;
    value_81 = ((int)value_78 - 4) >> 1;
    if (value_81 >= 3) {
        value_38 = (int)pointer_20;
        value_39 = (int64)pointer_19;
        value_40 = 2;
        do {
            value_89 = value_40;
            value_41 = 2 << value_40;
            if (2 << value_40 > 0) {
                LOW32(value_80) = value_77 >> (value_89 + 2);
                value_87 = value_77 >> (value_89 + 4);
                LOW32(value_83) = -((int)value_80 >> 1);
                value_86 = 8 << value_89;
                value_42 = value_79;
                do {
                    imdct_step3_inner_r_loop((void *)value_87, value_38, value_42, (uint32)value_83, value_39, value_86);
                    value_42 -= value_80;
                    --value_41;
                } while (value_41);
            }
            value_40 = (uint32)(value_89 + 1);
        } while ((uint32)value_40 != value_81);
        value_36 = value_78;
        value_37 = (uint32)value_81;
    }
    value_43 = (uint32)(value_36 - 7);
    if ((int)value_37 < (int)value_43) {
        value_78 = value_43;
        value_83 = (int64)pointer_20 + value_88 - 4;
        do {
            value_80 = value_37;
            value_44 = value_77 >> (value_37 + 6);
            if (value_44 > 0) {
                pointer_8 = (int32 *)pointer_19;
                value_45 = 2 << value_80;
                value_46 = value_77 >> (value_80 + 2);
                value_47 = 8 << value_80;
                value_48 = (2 << value_80) + 1;
                value_49 = 16 << value_80;
                value_50 = 24 << value_80;
                value_51 = value_46;
                value_52 = 32 << value_80;
                value_53 = value_46 >> 1;
                pointer_9 = (float *)value_83;
                value_54 = -4 * value_51;
                value_55 = ~value_53;
                do {
                    if (value_45 > 0) {
                        vector_21.m128_i32[0] = pointer_8[value_50];
                        vector_21.m128_i32[1] = vector_21.m128_i32[0];
                        vector_21.m128_i32[2] = vector_21.m128_i32[0];
                        vector_21.m128_i32[3] = vector_21.m128_i32[0];
                        value_57 = value_48;
                        pointer_10 = pointer_9;
                        vector_22.m128_i32[0] = pointer_8[value_50 + 1] ^ 0x80000000;
                        vector_22.m128_i32[1] = pointer_8[value_50 + 1];
                        vector_22.m128_i32[2] = 0;
                        vector_22.m128_i32[3] = 0;
                        vector_23.m128_i32[0] = pointer_8[value_49 + 1] ^ 0x80000000;
                        vector_23.m128_i32[1] = pointer_8[value_49 + 1];
                        vector_23.m128_i32[2] = 0;
                        vector_23.m128_i32[3] = 0;
                        vector_24.m128_i32[0] = pointer_8[value_47 + 1] ^ 0x80000000;
                        vector_24.m128_i32[1] = pointer_8[value_47 + 1];
                        vector_24.m128_i32[2] = 0;
                        vector_24.m128_i32[3] = 0;
                        vector_25.m128_i32[0] = pointer_8[value_49];
                        vector_25.m128_i32[1] = vector_25.m128_i32[0];
                        vector_25.m128_i32[2] = vector_25.m128_i32[0];
                        vector_25.m128_i32[3] = vector_25.m128_i32[0];
                        vector_26.m128_i32[0] = pointer_8[value_47];
                        vector_26.m128_i32[1] = vector_26.m128_i32[0];
                        vector_26.m128_i32[2] = vector_26.m128_i32[0];
                        vector_26.m128_i32[3] = vector_26.m128_i32[0];
                        vector_27.m128_i32[0] = *pointer_8;
                        vector_27.m128_i32[1] = *pointer_8;
                        vector_27.m128_i32[2] = *pointer_8;
                        vector_27.m128_i32[3] = *pointer_8;
                        vector_28.m128_i32[0] = pointer_8[1] ^ 0x80000000;
                        vector_28.m128_i32[1] = pointer_8[1];
                        vector_28.m128_i32[2] = 0;
                        vector_28.m128_i32[3] = 0;
                        do {
                            vector_29 = (Vec128) * (uint64 *)(pointer_10 - 1);
                            --value_57;
                            vector_30 = v_subps(vector_29, (Vec128) * (uint64 *)&pointer_10[value_55]);
                            *pointer_10 = AS_FLOAT(HIGH32(*(uint64 *)(pointer_10 - 1))) + pointer_10[value_55 + 1];
                            *(pointer_10 - 1) = vector_29.m128_f32[0] + pointer_10[value_55];
                            vector_31 = v_mulps(vector_28, vector_30);
                            *(uint64 *)&pointer_10[value_55] =
                                v_fmadd231ps(v_shufps(vector_31, vector_31, 225), vector_27, vector_30).m128_u64[0];
                            vector_32 = (Vec128) * (uint64 *)(pointer_10 - 3);
                            vector_33 = v_subps(vector_32, (Vec128) * (uint64 *)&pointer_10[value_55 - 2]);
                            *(pointer_10 - 2) = AS_FLOAT(HIGH32(*(uint64 *)(pointer_10 - 3))) + pointer_10[value_55 - 1];
                            *(pointer_10 - 3) = vector_32.m128_f32[0] + pointer_10[value_55 - 2];
                            vector_34 = v_mulps(vector_33, vector_24);
                            *(uint64 *)&pointer_10[value_55 - 2] =
                                v_fmadd231ps(v_shufps(vector_34, vector_34, 225), vector_26, vector_33).m128_u64[0];
                            vector_35 = (Vec128) * (uint64 *)(pointer_10 - 5);
                            vector_36 = v_subps(vector_35, (Vec128) * (uint64 *)&pointer_10[value_55 - 4]);
                            *(pointer_10 - 4) = AS_FLOAT(HIGH32(*(uint64 *)(pointer_10 - 5))) + pointer_10[value_55 - 3];
                            *(pointer_10 - 5) = vector_35.m128_f32[0] + pointer_10[value_55 - 4];
                            vector_37 = v_mulps(vector_36, vector_23);
                            *(uint64 *)&pointer_10[value_55 - 4] =
                                v_fmadd231ps(v_shufps(vector_37, vector_37, 225), vector_25, vector_36).m128_u64[0];
                            vector_38 = (Vec128) * (uint64 *)(pointer_10 - 7);
                            vector_39 = v_subps(vector_38, (Vec128) * (uint64 *)&pointer_10[value_55 - 6]);
                            *(pointer_10 - 6) = vector_38.m128_f32[1] + pointer_10[value_55 - 5];
                            *(pointer_10 - 7) = vector_38.m128_f32[0] + pointer_10[value_55 - 6];
                            vector_40 = v_mulps(vector_39, vector_22);
                            *(uint64 *)&pointer_10[value_55 - 6] =
                                v_fmadd231ps(v_shufps(vector_40, vector_40, 225), vector_21, vector_39).m128_u64[0];
                            pointer_10 = (float *)((char *)pointer_10 + value_54);
                        } while (value_57 > 1);
                    }
                    pointer_9 -= 8;
                    pointer_8 += value_52;
                    value_56 = value_44-- <= 1;
                } while (!value_56);
            }
            value_37 = (uint32)(value_80 + 1);
        } while ((uint32)value_37 != (uint32)value_78);
    }
    value_58 = value_93;
    pointer_11 = pointer_20;
    value_59 = value_88;
    value_60 = value_93 + 4 * value_90;
    if (value_84 > 0) {
        value_61 = (uint64)&pointer_20[(int)value_79 + -16 * value_84];
        vector_41 = (Vec128)LOW32(pointer_19[(int)value_82]);
        pointer_12 = (uint64 *)((char *)pointer_20 + value_88 - 64);
        vector_41.m128_i32[1] = vector_41.m128_i32[0] ^ 0x80000000;
        vector_42 = v_shufps(vector_41, vector_41, 16);
        vector_43 = v_shufps(vector_41, vector_41, 4);
        do {
            vector_44 = (Vec128)*pointer_12;
            vector_45 = (Vec128)pointer_12[2];
            vector_46 = (Vec128)pointer_12[7];
            vector_47 = (Vec128)pointer_12[3];
            vector_48 = (Vec128)pointer_12[1];
            vector_49 = (Vec128)pointer_12[5];
            vector_50 = (Vec128)pointer_12[6];
            vector_51 = (Vec128)pointer_12[4];
            vector_52 = v_shufps(vector_44, vector_45, 17);
            vector_53 = v_movlhps(vector_44, vector_45);
            vector_54.m128_u64[0] = v_subps(vector_46, vector_47).m128_u64[0];
            vector_55 = v_subps(vector_49, vector_48);
            vector_56 = v_addps(vector_47, vector_46);
            vector_57 = v_addps(vector_49, vector_48);
            vector_58 = v_shufps(vector_45, vector_44, 0);
            vector_59 = v_subps(v_shufps(vector_50, v_shufps(vector_51, vector_50, 17), 129), v_shufps(vector_45, vector_52, 129));
            vector_60 = v_shufps(vector_50, v_movlhps(vector_51, vector_50), 132);
            vector_61 = v_shufps(vector_50, vector_51, 0);
            vector_54.m128_u64[1] = vector_54.m128_u64[0];
            vector_62 = v_shufps(vector_55, vector_55, 17);
            vector_63 = v_subps(vector_60, v_shufps(vector_45, vector_53, 132));
            vector_64 = v_addps(vector_63, vector_59);
            vector_65 = v_subps(vector_59, vector_63);
            vector_66 = v_shufps(vector_63, vector_63, 138);
            vector_67 = v_shufps(vector_59, vector_59, 138);
            vector_61.m128_i32[0] = *((uint32 *)pointer_12 + 13);
            vector_61.m128_i32[3] = *((uint32 *)pointer_12 + 9);
            vector_58.m128_i32[0] = *((uint32 *)pointer_12 + 5);
            vector_58.m128_i32[3] = *((uint32 *)pointer_12 + 1);
            vector_68 = v_mulps(vector_42, v_blendps(vector_64, vector_65, 2));
            vector_69 = v_mulps(v_blendps(v_subps(vector_66, vector_67), v_addps(vector_66, vector_67), 2), vector_43);
            vector_70 = v_addps(vector_61, vector_58);
            vector_71 = v_subps(vector_56, vector_57);
            vector_56.m128_u64[0] = v_addps(vector_57, vector_56).m128_u64[0];
            vector_56.m128_u64[1] = vector_56.m128_u64[0];
            vector_72 = v_shufps(vector_70, vector_70, 27);
            *(Vec128 *)vector_73.m256d_f64 = vector_71;
            *(Vec128 *)&vector_73.m256d_f64[2] = vector_56;
            vector_74 = (Vec256)v256_shufpd(vector_73, vector_73, 12);
            *(Vec128 *)vector_75.m256d_f64 = v_subps(vector_70, vector_72);
            *(Vec128 *)&vector_75.m256d_f64[2] = v_addps(vector_72, vector_70);
            vector_76 = (Vec256)v256_shufpd(vector_75, vector_75, 12);
            vector_77 = v256_addps(vector_74, vector_76);
            vector_78 = v256_subps(vector_74, vector_76);
            *(Vec128 *)vector_74.m256_f32 = v_addps(vector_54, vector_62);
            vector_79 = v_subps(vector_54, vector_62);
            *(Vec128 *)vector_80.m256d_f64 = v_blendps(*(Vec128 *)vector_74.m256_f32, vector_79, 2);
            *(Vec128 *)&vector_80.m256d_f64[2] = v_blendps(vector_79, *(Vec128 *)vector_74.m256_f32, 8);
            *(Vec128 *)vector_81.m256d_f64 = v_subps(vector_68, vector_69);
            *((Vec256 *)pointer_12 + 1) = v256_blendps(vector_78, vector_77, 201);
            vector_82 = (Vec256)v256_shufpd(vector_80, vector_80, 12);
            *(Vec128 *)&vector_81.m256d_f64[2] = v_addps(vector_68, vector_69);
            vector_83 = (Vec256)v256_shufpd(vector_81, vector_81, 12);
            *(Vec256 *)pointer_12 = v256_blendps(v256_subps(vector_82, vector_83), v256_addps(vector_82, vector_83), 201);
            value_56 = (uint64)pointer_12 - 4 <= value_61;
            pointer_12 -= 8;
        } while (!value_56);
    }
    value_62 = value_94;
    value_63 = value_92;
    value_64 = value_91;
    pointer_13 = (uint32 *)(value_60 - 16);
    if ((uint64)pointer_13 >= value_58) {
        pointer_14 = *(uint16 **)(value_94 + 8 * value_92 + 1536);
        pointer_15 = (uint32 *)(value_59 + value_58 - 4);
        do {
            value_65 = *pointer_14;
            *pointer_15 = LOW32(pointer_11[value_65]);
            *(pointer_15 - 1) = LOW32(pointer_11[value_65 + 1]);
            pointer_13[3] = LOW32(pointer_11[value_65 + 2]);
            pointer_13[2] = LOW32(pointer_11[value_65 + 3]);
            value_66 = pointer_14[1];
            pointer_14 += 2;
            *(pointer_15 - 2) = LOW32(pointer_11[value_66]);
            *(pointer_15 - 3) = LOW32(pointer_11[value_66 + 1]);
            pointer_15 -= 4;
            pointer_13[1] = LOW32(pointer_11[value_66 + 2]);
            *pointer_13 = LOW32(pointer_11[value_66 + 3]);
            pointer_13 -= 4;
        } while ((uint64)pointer_13 >= value_58);
    }
    pointer_16 = (uint64 *)(value_64 - 16);
    if (value_58 < value_64 - 16) {
        value_67 = *(uint64 *)(value_62 + 8 * value_63 + 1504);
        value_68 = 0;
        do {
            vector_84 = (Vec128)AT(uint64, value_58, value_68);
            vector_85 = (Vec128)pointer_16[1];
            value_69 = value_58 + value_68 + 16;
            vector_86 = v_subps(vector_84, vector_85);
            vector_87 = v_addps(vector_84, vector_85);
            vector_88.m128_i32[0] = vector_87.m128_i32[1];
            *(uint64 *)((char *)vector_88.m128_u64 + 4) = JOIN64(vector_87.m128_u32[3], vector_87.m128_u32[1]);
            vector_88.m128_i32[3] = vector_87.m128_i32[3];
            vector_89 = vector_88;
            vector_89.m128_i32[1] = vector_86.m128_i32[0] ^ 0x80000000;
            vector_90.m128_i32[0] = AT(uint32, value_67, value_68);
            vector_90.m128_i32[1] = vector_90.m128_i32[0];
            vector_90.m128_i32[2] = vector_90.m128_i32[0];
            vector_90.m128_i32[3] = vector_90.m128_i32[0];
            vector_91 = v_mulps(vector_89, vector_90);
            vector_90.m128_i32[0] = *(uint32 *)(value_67 + value_68 + 4);
            vector_90.m128_i32[1] = vector_90.m128_i32[0];
            vector_90.m128_i32[2] = vector_90.m128_i32[0];
            vector_90.m128_i32[3] = vector_90.m128_i32[0];
            vector_92 = v_fmadd213ps(vector_90, v_blendps(vector_86, vector_87, 2), vector_91);
            AT(uint64, value_58, value_68) = v_addps(v_blendps(vector_87, vector_86, 2), vector_92).m128_u64[0];
            pointer_16[1] = v_subps(v_blendps(vector_87, vector_92, 2), v_blendps(vector_92, vector_86, 2)).m128_u64[0];
            vector_93 = (Vec128) * (uint64 *)(value_58 + value_68 + 8);
            vector_94 = (Vec128)*pointer_16;
            vector_95 = v_subps(vector_93, vector_94);
            vector_96 = v_addps(vector_93, vector_94);
            vector_97.m128_i32[0] = vector_96.m128_i32[1];
            *(uint64 *)((char *)vector_97.m128_u64 + 4) = JOIN64(vector_96.m128_u32[3], vector_96.m128_u32[1]);
            vector_97.m128_i32[3] = vector_96.m128_i32[3];
            vector_98 = vector_97;
            vector_98.m128_i32[1] = vector_95.m128_i32[0] ^ 0x80000000;
            vector_92.m128_i32[0] = *(uint32 *)(value_67 + value_68 + 8);
            vector_92.m128_i32[1] = vector_92.m128_i32[0];
            vector_92.m128_i32[2] = vector_92.m128_i32[0];
            vector_92.m128_i32[3] = vector_92.m128_i32[0];
            vector_99 = v_mulps(vector_98, vector_92);
            vector_92.m128_i32[0] = *(uint32 *)(value_67 + value_68 + 12);
            vector_92.m128_i32[1] = vector_92.m128_i32[0];
            vector_92.m128_i32[2] = vector_92.m128_i32[0];
            vector_92.m128_i32[3] = vector_92.m128_i32[0];
            vector_100 = v_fmadd213ps(vector_92, v_blendps(vector_95, vector_96, 2), vector_99);
            *(uint64 *)(value_58 + value_68 + 8) = v_addps(v_blendps(vector_96, vector_95, 2), vector_100).m128_u64[0];
            *(float *)pointer_16 = vector_96.m128_f32[0] - vector_100.m128_f32[0];
            value_68 += 16;
            *((uint32 *)pointer_16 + 1) = v_subps(vector_100, vector_95).m128_i32[1];
            pointer_16 -= 2;
        } while (value_69 < (uint64)pointer_16);
    }
    if (value_64 - 32 >= value_58) {
        value_70 = *(uint64 *)(value_62 + 8 * value_63 + 1488);
        value_71 = value_77;
        pointer_17 = pointer_11 - 1;
        value_72 = value_58 - 4;
        value_73 = value_58 - 32;
        pointer_18 = pointer_11 + 3;
        value_74 = value_70 - 4;
        do {
            amount_11 = *(float *)(value_74 + value_59 - 4);
            amount_12 = AT(float, value_72, value_59);
            amount_13 = AT(float, value_74, value_59);
            amount_14 = *(float *)(value_72 + value_59 - 4);
            value_75 = value_73 + value_59 - 32;
            value_73 -= 32LL;
            amount_15 = (float)(amount_14 * amount_13) - (float)(amount_12 * amount_11);
            amount_16 = (float)-(float)(amount_14 * amount_11) - (float)(amount_12 * amount_13);
            *(pointer_18 - 3) = amount_15;
            *(uint32 *)((char *)pointer_17 + value_59) = LOW32(amount_15) ^ 0x80000000;
            *(float *)((char *)pointer_18 + value_59 - 12) = amount_16;
            pointer_17[value_71] = amount_16;
            amount_17 = *(float *)(value_74 + value_59 - 12);
            amount_18 = *(float *)(value_72 + value_59 - 8);
            amount_19 = *(float *)(value_74 + value_59 - 8);
            amount_20 = *(float *)(value_72 + value_59 - 12);
            amount_21 = (float)(amount_20 * amount_19) - (float)(amount_18 * amount_17);
            amount_22 = (float)-(float)(amount_20 * amount_17) - (float)(amount_18 * amount_19);
            *(pointer_18 - 2) = amount_21;
            *(uint32 *)((char *)pointer_17 + value_59 - 4) = LOW32(amount_21) ^ 0x80000000;
            *(float *)((char *)pointer_18 + value_59 - 8) = amount_22;
            pointer_17[value_71 - 1] = amount_22;
            amount_23 = *(float *)(value_74 + value_59 - 20);
            amount_24 = *(float *)(value_72 + value_59 - 16);
            amount_25 = *(float *)(value_74 + value_59 - 16);
            amount_26 = *(float *)(value_72 + value_59 - 20);
            amount_27 = (float)(amount_26 * amount_25) - (float)(amount_24 * amount_23);
            amount_28 = (float)-(float)(amount_26 * amount_23) - (float)(amount_24 * amount_25);
            *(pointer_18 - 1) = amount_27;
            *(uint32 *)((char *)pointer_17 + value_59 - 8) = LOW32(amount_27) ^ 0x80000000;
            *(float *)((char *)pointer_18 + value_59 - 4) = amount_28;
            pointer_17[value_71 - 2] = amount_28;
            amount_29 = *(float *)(value_74 + value_59 - 28);
            wide_9 = *(uint32 *)(value_72 + value_59 - 24);
            amount_30 = *(float *)(value_74 + value_59 - 24);
            wide_10 = *(uint32 *)(value_72 + value_59 - 28);
            value_72 -= 32LL;
            value_74 -= 32;
            amount_31 = (float)(*(float *)&wide_10 * amount_30) - (float)(*(float *)&wide_9 * amount_29);
            amount_32 = (float)-(float)(*(float *)&wide_10 * amount_29) - (float)(*(float *)&wide_9 * amount_30);
            *pointer_18 = amount_31;
            *(uint32 *)((char *)pointer_17 + value_59 - 12) = LOW32(amount_31) ^ 0x80000000;
            *(float *)((char *)pointer_18 + value_59) = amount_32;
            pointer_17[value_71 - 3] = amount_32;
            pointer_17 -= 4;
            pointer_18 += 4;
        } while (value_75 >= value_58);
    }
    result = value_85;
    AT(uint32, value_62, 172) = value_85;
    return result;
}

// Decodes codebook vectors into two interleaved channels.
int64 codebook_decode_deinterleave_repeat(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, int *pointer_1, int *pointer_2, int arg_5,
                                          int arg_6) {
    int value_1, value_2, value_3, value_4, value_5, get8_packet_raw_2, value_6, codebook_decode_scalar_raw_2, value_8, value_9, value_11,
        value_12, value_15, value_19;
    int value_21, value_22, value_23;
    Vec128 vector_1;
    int64 value_7, value_14, value_16, value_18, value_20, result;
    bool value_10;
    float amount_1;
    uint64 value_13, value_17;

    if (!AT(uint8, arg_2, 25)) {
    LABEL_41:
        AT(uint32, arg_1, 180) = 21;
        return 0;
    }
    value_1 = arg_6;
    value_2 = *pointer_1;
    value_3 = *pointer_2;
    if (arg_6 <= 0) {
    LABEL_39:
        *pointer_1 = value_2;
        *pointer_2 = value_3;
        return 1;
    }
    value_4 = *(uint32 *)arg_2;
    value_23 = arg_4 * arg_5;
    while (1) {
        value_21 = value_1;
        value_5 = AT(uint32, arg_1, 1848);
        value_22 = value_4;
        if (value_5 <= 9) {
            if (!value_5)
                AT(uint32, arg_1, 1844) = 0;
            do {
                if (AT(uint32, arg_1, 1836) && !AT(uint8, arg_1, 1828))
                    break;
                get8_packet_raw_2 = get8_packet_raw(arg_1);
                if (get8_packet_raw_2 == -1)
                    break;
                vector_1 = (Vec128)vorbis_block_ab8b90;
                value_6 = AT(uint32, arg_1, 1848);
                vector_1.m128i_i32[0] = get8_packet_raw_2 << value_6;
                AT(uint64, arg_1, 1844) = v_paddd((Vec128)AT(uint64, arg_1, 1844), vector_1).m128i_u64[0];
            } while (value_6 < 17);
        }
        value_7 = arg_2;
        codebook_decode_scalar_raw_2 = *(int16 *)(arg_2 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48);
        if (codebook_decode_scalar_raw_2 < 0) {
            codebook_decode_scalar_raw_2 = codebook_decode_scalar_raw(arg_1, arg_2);
            value_7 = arg_2;
            if (!AT(uint8, arg_2, 27))
                goto LABEL_21;
        LABEL_20:
            if (codebook_decode_scalar_raw_2 >= AT(uint32, value_7, 2112))
                assert_fail("codebook_decode_deinterleave_repeat", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1933,
                            "!c->sparse || z < c->sorted_entries");
            goto LABEL_21;
        }
        value_8 = *(uint8 *)(AT(uint64, arg_2, 8) + *(int16 *)(arg_2 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48));
        AT(uint32, arg_1, 1844) >>= value_8;
        value_9 = AT(uint32, arg_1, 1848) - value_8;
        value_10 = value_9 < 0;
        if (value_9 <= 0)
            value_9 = 0;
        if (value_10)
            codebook_decode_scalar_raw_2 = -1;
        AT(uint32, arg_1, 1848) = value_9;
        if (AT(uint8, arg_2, 27))
            goto LABEL_20;
    LABEL_21:
        if (codebook_decode_scalar_raw_2 < 0)
            break;
        value_11 = value_2 + arg_4 * value_3;
        value_4 = value_23 - value_11;
        if (value_22 + value_11 <= value_23)
            value_4 = value_22;
        value_12 = *(uint32 *)value_7 * codebook_decode_scalar_raw_2;
        if (AT(uint8, value_7, 26)) {
            if (value_4 > 0) {
                amount_1 = 0.0;
                value_13 = 0;
                value_14 = AT(uint64, value_7, 32) + 4LL * value_12;
                do {
                    amount_1 = amount_1 + *(float *)(value_14 + 4 * value_13);
                    value_16 = *(uint64 *)(arg_3 + 8LL * value_2);
                    if (value_16)
                        *(float *)(value_16 + 4LL * value_3) = amount_1 + *(float *)(value_16 + 4LL * value_3);
                    value_15 = ++value_2 == arg_4;
                    if (value_2 == arg_4)
                        value_2 = 0;
                    ++value_13;
                    value_3 += value_15;
                } while (value_13 < (uint32)value_4);
            }
        } else if (value_4 > 0) {
            value_17 = 0;
            value_18 = 4LL * value_12;
            do {
                value_20 = *(uint64 *)(arg_3 + 8LL * value_2);
                if (value_20)
                    *(float *)(value_20 + 4LL * value_3) =
                        (float)(*(float *)(value_18 + AT(uint64, value_7, 32) + 4 * value_17) + 0.0) + *(float *)(value_20 + 4LL * value_3);
                value_19 = ++value_2 == arg_4;
                if (value_2 == arg_4)
                    value_2 = 0;
                ++value_17;
                value_3 += value_19;
            } while (value_17 < (uint32)value_4);
        }
        value_1 = value_21 - value_4;
        if (value_21 <= value_4)
            goto LABEL_39;
    }
    if (AT(uint8, arg_1, 1828))
        goto LABEL_41;
    result = 0;
    if (!AT(uint32, arg_1, 1836))
        goto LABEL_41;
    return result;
}

// Decodes the codebook entry that starts a vector.
int64 codebook_decode_start(int64 arg_1, int64 arg_2) {
    int value_1, get8_packet_raw_2, value_2, value_3, value_4, value_5, value_6;
    Vec128 vector_1;
    bool value_7;
    int64 result;

    if (!AT(uint8, arg_2, 25)) {
        result = 0xFFFFFFFFLL;
    LABEL_21:
        AT(uint32, arg_1, 180) = 21;
        return result;
    }
    value_1 = AT(uint32, arg_1, 1848);
    if (value_1 <= 9) {
        if (!value_1)
            AT(uint32, arg_1, 1844) = 0;
        do {
            if (AT(uint32, arg_1, 1836) && !AT(uint8, arg_1, 1828))
                break;
            get8_packet_raw_2 = get8_packet_raw(arg_1);
            if (get8_packet_raw_2 == -1)
                break;
            vector_1 = (Vec128)vorbis_block_ab8b90;
            value_2 = AT(uint32, arg_1, 1848);
            vector_1.m128i_i32[0] = get8_packet_raw_2 << value_2;
            AT(uint64, arg_1, 1844) = v_paddd((Vec128)AT(uint64, arg_1, 1844), vector_1).m128i_u64[0];
        } while (value_2 < 17);
    }
    value_3 = *(int16 *)(arg_2 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48);
    if (value_3 < 0) {
        result = codebook_decode_scalar_raw(arg_1, arg_2);
        if (!AT(uint8, arg_2, 27))
            goto LABEL_19;
        goto LABEL_18;
    }
    value_4 = *(uint8 *)(AT(uint64, arg_2, 8) + *(int16 *)(arg_2 + 2LL * (AT(uint32, arg_1, 1844) & 0x3FF) + 48));
    AT(uint32, arg_1, 1844) >>= value_4;
    value_5 = AT(uint32, arg_1, 1848) - value_4;
    value_6 = 0;
    value_7 = value_5 < 0;
    if (value_5 > 0)
        value_6 = value_5;
    result = 0xFFFFFFFFLL;
    if (!value_7)
        result = (uint32)value_3;
    AT(uint32, arg_1, 1848) = value_6;
    if (AT(uint8, arg_2, 27)) {
    LABEL_18:
        if ((int)result >= AT(uint32, arg_2, 2112))
            assert_fail("codebook_decode_start", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1839, "z < c->sorted_entries");
    }
LABEL_19:
    if ((int)result < 0 && (AT(uint8, arg_1, 1828) || !AT(uint32, arg_1, 1836)))
        goto LABEL_21;
    return result;
}

// First butterfly pass of the inverse MDCT.
void imdct_step3_iter0_loop(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    uint32 value_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17;
    float *pointer_2;

    if (((uint8)pointer_1 & 3) != 0)
        assert_fail("imdct_step3_iter0_loop", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 2440, "(n & 3) == 0");
    value_1 = (int)pointer_1 >> 2;
    if (value_1 > 0) {
        value_2 = value_1 + 1;
        pointer_2 = (float *)(arg_1 + 4LL * (int)arg_2);
        do {
            amount_1 = pointer_2[(int)arg_3];
            amount_2 = *(pointer_2 - 1);
            --value_2;
            amount_3 = amount_2 - pointer_2[(int)arg_3 - 1];
            amount_4 = *pointer_2 - amount_1;
            *pointer_2 = *pointer_2 + amount_1;
            *(pointer_2 - 1) = amount_2 + pointer_2[(int)arg_3 - 1];
            pointer_2[(int)arg_3] = (float)(amount_4 * *(float *)arg_4) - (float)(amount_3 * AT(float, arg_4, 4));
            pointer_2[(int)arg_3 - 1] = (float)(amount_3 * *(float *)arg_4) + (float)(amount_4 * AT(float, arg_4, 4));
            amount_5 = *(pointer_2 - 2);
            amount_6 = pointer_2[(int)arg_3 - 2];
            amount_7 = *(pointer_2 - 3);
            amount_8 = amount_7 - pointer_2[(int)arg_3 - 3];
            *(pointer_2 - 2) = amount_5 + amount_6;
            *(pointer_2 - 3) = amount_7 + pointer_2[(int)arg_3 - 3];
            pointer_2[(int)arg_3 - 2] =
                (float)((float)(amount_5 - amount_6) * AT(float, arg_4, 32)) - (float)(amount_8 * AT(float, arg_4, 36));
            pointer_2[(int)arg_3 - 3] =
                (float)(amount_8 * AT(float, arg_4, 32)) + (float)((float)(amount_5 - amount_6) * AT(float, arg_4, 36));
            amount_9 = *(pointer_2 - 4);
            amount_10 = pointer_2[(int)arg_3 - 4];
            amount_11 = *(pointer_2 - 5);
            amount_12 = amount_11 - pointer_2[(int)arg_3 - 5];
            *(pointer_2 - 4) = amount_9 + amount_10;
            *(pointer_2 - 5) = amount_11 + pointer_2[(int)arg_3 - 5];
            pointer_2[(int)arg_3 - 4] =
                (float)((float)(amount_9 - amount_10) * AT(float, arg_4, 64)) - (float)(amount_12 * AT(float, arg_4, 68));
            pointer_2[(int)arg_3 - 5] =
                (float)(amount_12 * AT(float, arg_4, 64)) + (float)((float)(amount_9 - amount_10) * AT(float, arg_4, 68));
            amount_13 = *(pointer_2 - 6);
            amount_14 = pointer_2[(int)arg_3 - 6];
            amount_15 = *(pointer_2 - 7);
            amount_16 = amount_15 - pointer_2[(int)arg_3 - 7];
            *(pointer_2 - 6) = amount_13 + amount_14;
            *(pointer_2 - 7) = amount_15 + pointer_2[(int)arg_3 - 7];
            pointer_2[(int)arg_3 - 6] =
                (float)((float)(amount_13 - amount_14) * AT(float, arg_4, 96)) - (float)(amount_16 * AT(float, arg_4, 100));
            amount_17 = (float)(amount_16 * AT(float, arg_4, 96)) + (float)((float)(amount_13 - amount_14) * AT(float, arg_4, 100));
            arg_4 += 128;
            pointer_2[(int)arg_3 - 7] = amount_17;
            pointer_2 -= 8;
        } while (value_2 > 1);
    }
}

// Inner butterfly pass of the inverse MDCT.
void imdct_step3_inner_r_loop(void *pointer_1, int arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int value_1;
    int64 value_2, value_4, value_5, value_6;
    uint32 value_3;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16;
    float *pointer_2;

    value_1 = (int)pointer_1 >> 2;
    if (value_1 > 0) {
        value_2 = (int)arg_2;
        value_3 = value_1 + 1;
        value_4 = 4LL * (int)arg_5;
        pointer_2 = (float *)(*(uint64 *)&arg_1 + 4 * value_2);
        value_5 = 8LL * (int)arg_5;
        do {
            amount_1 = pointer_2[(int)arg_3];
            amount_2 = *(pointer_2 - 1);
            value_6 = arg_4 + value_4;
            --value_3;
            amount_3 = amount_2 - pointer_2[(int)arg_3 - 1];
            amount_4 = *pointer_2 - amount_1;
            *pointer_2 = *pointer_2 + amount_1;
            *(pointer_2 - 1) = amount_2 + pointer_2[(int)arg_3 - 1];
            pointer_2[(int)arg_3] = (float)(amount_4 * *(float *)arg_4) - (float)(amount_3 * AT(float, arg_4, 4));
            pointer_2[(int)arg_3 - 1] = (float)(amount_3 * *(float *)arg_4) + (float)(amount_4 * AT(float, arg_4, 4));
            amount_5 = *(pointer_2 - 2);
            amount_6 = pointer_2[(int)arg_3 - 2];
            amount_7 = *(pointer_2 - 3);
            amount_8 = amount_7 - pointer_2[(int)arg_3 - 3];
            *(pointer_2 - 2) = amount_5 + amount_6;
            *(pointer_2 - 3) = amount_7 + pointer_2[(int)arg_3 - 3];
            pointer_2[(int)arg_3 - 2] =
                (float)((float)(amount_5 - amount_6) * AT(float, arg_4, value_4)) - (float)(amount_8 * *(float *)(arg_4 + value_4 + 4));
            pointer_2[(int)arg_3 - 3] =
                (float)(amount_8 * AT(float, arg_4, value_4)) + (float)((float)(amount_5 - amount_6) * *(float *)(arg_4 + value_4 + 4));
            amount_9 = *(pointer_2 - 4);
            amount_10 = pointer_2[(int)arg_3 - 4];
            amount_11 = *(pointer_2 - 5);
            amount_12 = amount_11 - pointer_2[(int)arg_3 - 5];
            *(pointer_2 - 4) = amount_9 + amount_10;
            *(pointer_2 - 5) = amount_11 + pointer_2[(int)arg_3 - 5];
            pointer_2[(int)arg_3 - 4] = (float)((float)(amount_9 - amount_10) * *(float *)(value_4 + arg_4 + value_4)) -
                                        (float)(amount_12 * *(float *)(value_4 + arg_4 + value_4 + 4));
            pointer_2[(int)arg_3 - 5] = (float)(amount_12 * *(float *)(value_4 + arg_4 + value_4)) +
                                        (float)((float)(amount_9 - amount_10) * *(float *)(value_4 + arg_4 + value_4 + 4));
            amount_13 = *(pointer_2 - 6);
            amount_14 = pointer_2[(int)arg_3 - 6];
            amount_15 = *(pointer_2 - 7);
            amount_16 = amount_15 - pointer_2[(int)arg_3 - 7];
            *(pointer_2 - 6) = amount_13 + amount_14;
            *(pointer_2 - 7) = amount_15 + pointer_2[(int)arg_3 - 7];
            pointer_2[(int)arg_3 - 6] = (float)((float)(amount_13 - amount_14) * *(float *)(value_4 + arg_4 + value_4 + value_4)) -
                                        (float)(amount_16 * *(float *)(value_4 + arg_4 + value_4 + value_4 + 4));
            arg_4 += value_5 + value_4 + value_4;
            pointer_2[(int)arg_3 - 7] = (float)(amount_16 * *(float *)(value_4 + value_6 + value_4)) +
                                        (float)((float)(amount_13 - amount_14) * *(float *)(value_4 + value_6 + value_4 + 4));
            pointer_2 -= 8;
        } while (value_3 > 1);
    }
}

// ============================================================================
//  Tables And Memory
// ============================================================================

// Returns the number of bits of a value.
int64 ilog(uint32 arg_1) {
    if ((arg_1 & 0x80000000) != 0)
        return 0;
    if (arg_1 > 0x3FFF) {
        if (arg_1 > 0xFFFFFF) {
            if (arg_1 > 0x1FFFFFFF)
                return (uint32)(vorbis_data_ab8dd0[arg_1 >> 30] + 30);
            else
                return (uint32)(vorbis_data_ab8dd0[arg_1 >> 25] + 25);
        } else if (arg_1 > 0x7FFFF) {
            return (uint32)(vorbis_data_ab8dd0[arg_1 >> 20] + 20);
        } else {
            return (uint32)(vorbis_data_ab8dd0[arg_1 >> 15] + 15);
        }
    } else if (arg_1 > 0xF) {
        if (arg_1 > 0x1FF)
            return (uint32)(vorbis_data_ab8dd0[arg_1 >> 10] + 10);
        else
            return (uint32)(vorbis_data_ab8dd0[arg_1 >> 5] + 5);
    } else {
        return (uint32)vorbis_data_ab8dd0[arg_1];
    }
}

// Allocates temporary memory from the end of the buffer or by malloc.
void *setup_temp_malloc(int64 arg_1, int arg_2) {
    int64 value_1;
    uint32 value_2;
    int value_3, value_6;
    bool value_4, value_5;

    if ((uint32)(arg_2 - 2147483641) < 0x80000008)
        return 0;
    value_1 = AT(uint64, arg_1, 152);
    value_2 = (arg_2 + 7) & 0x7FFFFFF8;
    if (!value_1)
        return (void *)malloc_thunk(value_2);
    value_3 = AT(uint32, arg_1, 172);
    value_5 = __OFSUB__(value_3, value_2);
    value_4 = (int)(value_3 - value_2) < 0;
    value_6 = value_3 - value_2;
    if (value_4 != value_5)
        return 0;
    if (value_6 < AT(uint32, arg_1, 168))
        return 0;
    AT(uint32, arg_1, 172) = value_6;
    return (void *)(value_6 + value_1);
}

// Allocates setup memory from the buffer or by malloc.
void *setup_malloc(int64 arg_1, int arg_2) {
    int value_1, value_3;
    int64 value_2;
    void *result;

    if ((uint32)(arg_2 - 2147483641) < 0x80000008)
        return 0;
    value_1 = (arg_2 + 7) & 0x7FFFFFF8;
    AT(uint32, arg_1, 8) += value_1;
    value_2 = AT(uint64, arg_1, 152);
    if (!value_2)
        return (void *)malloc_thunk((uint32)value_1);
    value_3 = AT(uint32, arg_1, 168);
    if (AT(uint32, arg_1, 172) < value_1 || AT(uint32, arg_1, 172) - value_1 < value_3)
        return 0;
    result = (void *)(value_3 + value_2);
    AT(uint32, arg_1, 168) = value_3 + value_1;
    return result;
}

// Builds the Ogg CRC table.
int64 crc32_init(void) {
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19;
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32;

    vector_1 = (Vec256)block_ae9080;
    vector_2.m256i_i32[0] = 8;
    vector_2.m256i_i32[1] = 8;
    vector_2.m256i_i32[2] = 8;
    vector_2.m256i_i32[3] = 8;
    vector_2.m256i_i32[4] = 8;
    vector_2.m256i_i32[5] = 8;
    vector_2.m256i_i32[6] = 8;
    vector_2.m256i_i32[7] = 8;
    for (result = 0; result != 1024; result += 32) {
        vector_3 = v256_pslld(vector_1, 24);
        vector_4 = v256_pslld(vector_1, 25);
        vector_1 = v256_paddd(vector_1, vector_2);
        vector_5 = v256_psrad(vector_3, 31);
        *(uint64 *)&wide_1 = vector_5.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_1 + 1) = vector_5.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_2 = vector_5.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_2 + 1) = vector_5.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_5.m256i_i8 = wide_1;
        *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
        *(uint64 *)&wide_3 = wide_1 ^ vector_4.m256i_i64[0];
        *((uint64 *)&wide_3 + 1) = vector_5.m256i_i64[1] ^ vector_4.m256i_i64[1];
        *(uint64 *)&wide_4 = wide_2 ^ vector_4.m256i_i64[2];
        *((uint64 *)&wide_4 + 1) = vector_5.m256i_i64[3] ^ vector_4.m256i_i64[3];
        *(uint128 *)vector_5.m256i_i8 = wide_3;
        *(uint128 *)&vector_5.m256i_u64[2] = wide_4;
        vector_6 = v256_psrad(vector_4, 31);
        vector_7 = v256_paddd(vector_5, vector_5);
        *(uint64 *)&wide_5 = vector_6.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_5 + 1) = vector_6.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_6 = vector_6.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_6 + 1) = vector_6.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_6.m256i_i8 = wide_5;
        *(uint128 *)&vector_6.m256i_u64[2] = wide_6;
        *(uint64 *)&wide_7 = wide_5 ^ vector_7.m256i_i64[0];
        *((uint64 *)&wide_7 + 1) = vector_6.m256i_i64[1] ^ vector_7.m256i_i64[1];
        *(uint64 *)&wide_8 = wide_6 ^ vector_7.m256i_i64[2];
        *((uint64 *)&wide_8 + 1) = vector_6.m256i_i64[3] ^ vector_7.m256i_i64[3];
        *(uint128 *)vector_6.m256i_i8 = wide_7;
        *(uint128 *)&vector_6.m256i_u64[2] = wide_8;
        vector_8 = v256_psrad(vector_7, 31);
        vector_9 = v256_paddd(vector_6, vector_6);
        *(uint64 *)&wide_9 = vector_8.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_9 + 1) = vector_8.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_10 = vector_8.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_10 + 1) = vector_8.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_8.m256i_i8 = wide_9;
        *(uint128 *)&vector_8.m256i_u64[2] = wide_10;
        *(uint64 *)&wide_11 = wide_9 ^ vector_9.m256i_i64[0];
        *((uint64 *)&wide_11 + 1) = vector_8.m256i_i64[1] ^ vector_9.m256i_i64[1];
        *(uint64 *)&wide_12 = wide_10 ^ vector_9.m256i_i64[2];
        *((uint64 *)&wide_12 + 1) = vector_8.m256i_i64[3] ^ vector_9.m256i_i64[3];
        *(uint128 *)vector_8.m256i_i8 = wide_11;
        *(uint128 *)&vector_8.m256i_u64[2] = wide_12;
        vector_10 = v256_psrad(vector_9, 31);
        vector_11 = v256_paddd(vector_8, vector_8);
        *(uint64 *)&wide_13 = vector_10.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_13 + 1) = vector_10.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_14 = vector_10.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_14 + 1) = vector_10.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_10.m256i_i8 = wide_13;
        *(uint128 *)&vector_10.m256i_u64[2] = wide_14;
        *(uint64 *)&wide_15 = wide_13 ^ vector_11.m256i_i64[0];
        *((uint64 *)&wide_15 + 1) = vector_10.m256i_i64[1] ^ vector_11.m256i_i64[1];
        *(uint64 *)&wide_16 = wide_14 ^ vector_11.m256i_i64[2];
        *((uint64 *)&wide_16 + 1) = vector_10.m256i_i64[3] ^ vector_11.m256i_i64[3];
        *(uint128 *)vector_10.m256i_i8 = wide_15;
        *(uint128 *)&vector_10.m256i_u64[2] = wide_16;
        vector_12 = v256_psrad(vector_11, 31);
        vector_13 = v256_paddd(vector_10, vector_10);
        *(uint64 *)&wide_17 = vector_12.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_17 + 1) = vector_12.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_18 = vector_12.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_18 + 1) = vector_12.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_12.m256i_i8 = wide_17;
        *(uint128 *)&vector_12.m256i_u64[2] = wide_18;
        *(uint64 *)&wide_19 = wide_17 ^ vector_13.m256i_i64[0];
        *((uint64 *)&wide_19 + 1) = vector_12.m256i_i64[1] ^ vector_13.m256i_i64[1];
        *(uint64 *)&wide_20 = wide_18 ^ vector_13.m256i_i64[2];
        *((uint64 *)&wide_20 + 1) = vector_12.m256i_i64[3] ^ vector_13.m256i_i64[3];
        *(uint128 *)vector_12.m256i_i8 = wide_19;
        *(uint128 *)&vector_12.m256i_u64[2] = wide_20;
        vector_14 = v256_psrad(vector_13, 31);
        vector_15 = v256_paddd(vector_12, vector_12);
        *(uint64 *)&wide_21 = vector_14.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_21 + 1) = vector_14.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_22 = vector_14.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_22 + 1) = vector_14.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_14.m256i_i8 = wide_21;
        *(uint128 *)&vector_14.m256i_u64[2] = wide_22;
        *(uint64 *)&wide_23 = wide_21 ^ vector_15.m256i_i64[0];
        *((uint64 *)&wide_23 + 1) = vector_14.m256i_i64[1] ^ vector_15.m256i_i64[1];
        *(uint64 *)&wide_24 = wide_22 ^ vector_15.m256i_i64[2];
        *((uint64 *)&wide_24 + 1) = vector_14.m256i_i64[3] ^ vector_15.m256i_i64[3];
        *(uint128 *)vector_14.m256i_i8 = wide_23;
        *(uint128 *)&vector_14.m256i_u64[2] = wide_24;
        vector_16 = v256_psrad(vector_15, 31);
        vector_17 = v256_paddd(vector_14, vector_14);
        *(uint64 *)&wide_25 = vector_16.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_25 + 1) = vector_16.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_26 = vector_16.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_26 + 1) = vector_16.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_16.m256i_i8 = wide_25;
        *(uint128 *)&vector_16.m256i_u64[2] = wide_26;
        *(uint64 *)&wide_27 = wide_25 ^ vector_17.m256i_i64[0];
        *((uint64 *)&wide_27 + 1) = vector_16.m256i_i64[1] ^ vector_17.m256i_i64[1];
        *(uint64 *)&wide_28 = wide_26 ^ vector_17.m256i_i64[2];
        *((uint64 *)&wide_28 + 1) = vector_16.m256i_i64[3] ^ vector_17.m256i_i64[3];
        *(uint128 *)vector_16.m256i_i8 = wide_27;
        *(uint128 *)&vector_16.m256i_u64[2] = wide_28;
        vector_18 = v256_psrad(vector_17, 31);
        vector_19 = v256_paddd(vector_16, vector_16);
        *(uint64 *)&wide_29 = vector_18.m256i_i64[0] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_29 + 1) = vector_18.m256i_i64[1] & 0x4C11DB704C11DB7LL;
        *(uint64 *)&wide_30 = vector_18.m256i_i64[2] & 0x4C11DB704C11DB7LL;
        *((uint64 *)&wide_30 + 1) = vector_18.m256i_i64[3] & 0x4C11DB704C11DB7LL;
        *(uint128 *)vector_18.m256i_i8 = wide_29;
        *(uint128 *)&vector_18.m256i_u64[2] = wide_30;
        *(uint64 *)&wide_31 = wide_29 ^ vector_19.m256i_i64[0];
        *((uint64 *)&wide_31 + 1) = vector_18.m256i_i64[1] ^ vector_19.m256i_i64[1];
        *(uint64 *)&wide_32 = wide_30 ^ vector_19.m256i_i64[2];
        *((uint64 *)&wide_32 + 1) = vector_18.m256i_i64[3] ^ vector_19.m256i_i64[3];
        *(uint128 *)((char *)&vorbis_crc_table + result) = wide_31;
        *(uint128 *)((char *)&vorbis_crc_table + result + 16) = wide_32;
    }
    return result;
}

// Assigns Huffman codewords from code lengths.
int64 compute_codewords(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result, value_3, value_4, value_6, value_8, value_9, value_20;
    uint8 value_2;
    int32 value_5;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    uint64 value_7;
    Vec128 vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    int value_10, value_11, value_12, value_13, value_14, value_19, value_21, value_22, value_23;
    uint32 value_15, value_17, value_18;
    uint32 value_16;
    Vec256 vector_17, vector_18, vector_19;
    uint32 *pointer_2;
    Vec256 buffer_1[2];

    memset(buffer_1, 0, 32);
    memset(&vector_19, 0, sizeof(vector_19));
    memset(&vector_18, 0, sizeof(vector_18));
    memset(&vector_17, 0, sizeof(vector_17));
    if ((int)arg_2 <= 0) {
        LOW32(value_1) = 0;
    } else {
        value_1 = 0;
        while (AT(uint8, arg_1, value_1) == 0xFF) {
            if ((uint32)arg_2 == ++value_1)
                goto LABEL_8;
        }
    }
    if ((uint32)value_1 == (uint32)arg_2) {
    LABEL_8:
        result = 1;
        if (*((uint32 *)pointer_1 + 528))
            assert_fail("compute_codewords", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1107, "c->sorted_entries == 0");
        return result;
    }
    value_2 = *(uint8 *)(arg_1 + (uint32)value_1);
    if (value_2 >= 0x20u)
        assert_fail("compute_codewords", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1108, "len[k] < 32");
    pointer_2 = (uint32 *)*((uint64 *)pointer_1 + 5);
    if (*((uint8 *)pointer_1 + 27)) {
        *pointer_2 = 0;
        **((uint8 **)pointer_1 + 1) = value_2;
        *(uint32 *)arg_3 = value_1;
    } else {
        pointer_2[(uint32)value_1] = 0;
    }
    value_3 = *(uint8 *)(arg_1 + (uint32)value_1);
    if (!*(uint8 *)(arg_1 + (uint32)value_1))
        goto LABEL_27;
    value_4 = 1;
    if ((uint8)value_3 < 4u)
        goto LABEL_25;
    if ((uint8)value_3 >= 0x20u) {
        vector_1 = (Vec256)vorbis_block_aeb500;
        vector_2.m256i_i32[0] = 32;
        vector_2.m256i_i32[1] = 32;
        vector_2.m256i_i32[2] = 32;
        vector_2.m256i_i32[3] = 32;
        vector_2.m256i_i32[4] = 32;
        vector_2.m256i_i32[5] = 32;
        vector_2.m256i_i32[6] = 32;
        vector_2.m256i_i32[7] = 32;
        vector_3.m256i_i32[0] = 24;
        vector_3.m256i_i32[1] = 24;
        vector_3.m256i_i32[2] = 24;
        vector_3.m256i_i32[3] = 24;
        vector_3.m256i_i32[4] = 24;
        vector_3.m256i_i32[5] = 24;
        vector_3.m256i_i32[6] = 24;
        vector_3.m256i_i32[7] = 24;
        vector_4.m256i_i32[0] = 16;
        vector_4.m256i_i32[1] = 16;
        vector_4.m256i_i32[2] = 16;
        vector_4.m256i_i32[3] = 16;
        vector_4.m256i_i32[4] = 16;
        vector_4.m256i_i32[5] = 16;
        vector_4.m256i_i32[6] = 16;
        vector_4.m256i_i32[7] = 16;
        vector_5.m256i_i32[0] = 8;
        vector_5.m256i_i32[1] = 8;
        vector_5.m256i_i32[2] = 8;
        vector_5.m256i_i32[3] = 8;
        vector_5.m256i_i32[4] = 8;
        vector_5.m256i_i32[5] = 8;
        vector_5.m256i_i32[6] = 8;
        vector_5.m256i_i32[7] = 8;
        vector_6.m256i_i32[0] = 1;
        vector_6.m256i_i32[1] = 1;
        vector_6.m256i_i32[2] = 1;
        vector_6.m256i_i32[3] = 1;
        vector_6.m256i_i32[4] = 1;
        vector_6.m256i_i32[5] = 1;
        vector_6.m256i_i32[6] = 1;
        vector_6.m256i_i32[7] = 1;
        value_7 = 0;
        value_6 = (uint32)value_3 & 0xFFFFFFE0;
        value_5 = value_6 + 1;
        do {
            vector_7 = v256_psubd(vector_2, vector_1);
            vector_8 = v256_psubd(vector_3, vector_1);
            vector_9 = v256_psubd(vector_4, vector_1);
            vector_10 = v256_psubd(vector_5, vector_1);
            vector_1 = v256_paddd(vector_1, vector_2);
            *(Vec256 *)((char *)&vector_17 + value_7 + 4) = v256_psllvd(vector_6, vector_7);
            *(Vec256 *)((char *)&vector_18 + value_7 + 4) = v256_psllvd(vector_6, vector_8);
            *(Vec256 *)((char *)&vector_19 + value_7 + 4) = v256_psllvd(vector_6, vector_9);
            *(Vec256 *)((char *)&buffer_1[value_7 / 0x20] + 4) = v256_psllvd(vector_6, vector_10);
            value_7 += 128LL;
        } while ((uint32)value_3 >> 5 << 7 != value_7);
        if ((uint32)value_6 == (uint32)value_3)
            goto LABEL_27;
        if ((value_3 & 0x1C) != 0)
            goto LABEL_22;
        value_4 = value_6 | 1;
    LABEL_25:
        value_9 = value_3 + 1;
        value_10 = 32 - value_4;
        do {
            value_11 = 1 << value_10--;
            LOW32(vector_17.m256_f32[value_4++]) = value_11;
        } while (value_9 != value_4);
        goto LABEL_27;
    }
    value_5 = 1;
    value_6 = 0;
LABEL_22:
    vector_11.m128i_i32[0] = 32;
    vector_11.m128i_i32[1] = 32;
    vector_11.m128i_i32[2] = 32;
    vector_11.m128i_i32[3] = 32;
    vector_12.m128i_i32[0] = 1;
    vector_12.m128i_i32[1] = 1;
    vector_12.m128i_i32[2] = 1;
    vector_12.m128i_i32[3] = 1;
    vector_13.m128i_i32[0] = 4;
    vector_13.m128i_i32[1] = 4;
    vector_13.m128i_i32[2] = 4;
    vector_13.m128i_i32[3] = 4;
    value_8 = (uint32)value_3 & 0xFFFFFFFC;
    value_4 = value_8 + 1;
    vector_14.m128i_i32[0] = value_5;
    vector_14.m128i_i32[1] = value_5;
    vector_14.m128i_i32[2] = value_5;
    vector_14.m128i_i32[3] = value_5;
    vector_15 = v_paddd(vector_14, (Vec128)block_ab6780);
    do {
        vector_16 = v_psubd(vector_11, vector_15);
        vector_15 = v_paddd(vector_15, vector_13);
        *(Vec128 *)&vector_17.m256_f32[value_6 + 1] = v_psllvd(vector_12, vector_16);
        value_6 += 4;
    } while (value_8 != value_6);
    if ((uint32)value_8 != (uint32)value_3)
        goto LABEL_25;
LABEL_27:
    LOW32(value_1) = value_1 + 1;
    result = 1;
    if ((int)value_1 < (int)arg_2) {
        value_1 = (uint32)value_1;
        value_12 = 1;
        do {
            value_13 = AT(uint8, arg_1, value_1);
            if (value_13 != 255) {
                if ((uint8)value_13 > 0x1Fu)
                    assert_fail("compute_codewords", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1122, "z < 32");
                result = 0;
                value_14 = AT(uint8, arg_1, value_1);
                if (!(uint8)value_13)
                    return result;
                while (1) {
                    value_15 = LOW32(vector_17.m256_f32[value_14]);
                    if (value_15)
                        break;
                    if (!--value_14)
                        return result;
                }
                vector_17.m256_f32[value_14] = 0.0;
                value_16 = swap_bytes32(value_15);
                value_17 = (16 * (value_16 & 0xF0F0F0F)) | (value_16 >> 4) & 0xF0F0F0F;
                value_18 = ((value_17 >> 2) & 0x33333333) + 4 * (value_17 & 0x33333333);
                value_19 = ((value_18 >> 1) & 0x55555555) + 2 * (value_18 & 0x55555555);
                value_20 = *((uint64 *)pointer_1 + 5);
                if (*((uint8 *)pointer_1 + 27)) {
                    *(uint32 *)(value_20 + 4LL * value_12) = value_19;
                    *(uint8 *)(*((uint64 *)pointer_1 + 1) + value_12) = value_13;
                    *(uint32 *)(arg_3 + 4LL * value_12) = value_1;
                } else {
                    *(uint32 *)(value_20 + 4 * value_1) = value_19;
                }
                value_21 = AT(uint8, arg_1, value_1);
                ++value_12;
                if (value_14 < value_21) {
                    value_22 = 32 - value_21;
                    do {
                        if (LOW32(vector_17.m256_f32[value_21]))
                            assert_fail("compute_codewords", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1137,
                                        "available[y] == 0");
                        value_23 = 1 << value_22++;
                        LOW32(vector_17.m256_f32[value_21--]) = value_15 + value_23;
                    } while (value_21 > value_14);
                }
            }
            ++value_1;
            result = 1;
        } while ((int)arg_2 > (int)value_1);
    }
    return result;
}

// Builds the sorted codeword table for slow decoding.
int64 compute_sorted_huffman(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, i, value_9, result, value_11, value_16, value_19;
    uint32 value_5, value_6, value_8, value_10, value_14, value_15, value_17, value_18;
    int value_7, value_20;
    char value_12, value_13;
    int *pointer_1;

    if (AT(uint8, arg_1, 27)) {
        LOW32(value_1) = AT(uint32, arg_1, 2112);
        if ((int)value_1 > 0) {
            value_2 = AT(uint64, arg_1, 40);
            value_3 = AT(uint64, arg_1, 2096);
            value_4 = 0;
            do {
                value_5 = swap_bytes32(*(uint32 *)(value_2 + 4 * value_4));
                value_6 = ((((16 * (value_5 & 0xF0F0F0F)) | (value_5 >> 4) & 0xF0F0F0F) >> 2) & 0x33333333) +
                          4 * ((16 * (value_5 & 0xF0F0F0F)) & 0x33333333 | (value_5 >> 4) & 0x3030303);
                *(uint32 *)(value_3 + 4 * value_4++) = ((value_6 >> 1) & 0x55555555) + 2 * (value_6 & 0x55555555);
                value_1 = AT(int, arg_1, 2112);
            } while (value_4 < value_1);
        }
    } else {
        value_7 = AT(uint32, arg_1, 4);
        LOW32(value_1) = 0;
        if (value_7 > 0) {
            for (i = 0; i < value_7; ++i) {
                if ((uint8)(AT(uint8, arg_2, i) + 1) >= 0xCu) {
                    value_8 = swap_bytes32(*(uint32 *)(AT(uint64, arg_1, 40) + 4 * i));
                    value_9 = (int)value_1;
                    LOW32(value_1) = value_1 + 1;
                    value_10 = ((((16 * (value_8 & 0xF0F0F0F)) | (value_8 >> 4) & 0xF0F0F0F) >> 2) & 0x33333333) +
                               4 * ((16 * (value_8 & 0xF0F0F0F)) & 0x33333333 | (value_8 >> 4) & 0x3030303);
                    *(uint32 *)(AT(uint64, arg_1, 2096) + 4 * value_9) = ((value_10 >> 1) & 0x55555555) + 2 * (value_10 & 0x55555555);
                    value_7 = AT(uint32, arg_1, 4);
                }
            }
        }
        if ((uint32)value_1 != AT(uint32, arg_1, 2112))
            assert_fail("compute_sorted_huffman", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1204, "k == c->sorted_entries");
    }
    pointer_1 = (int *)(arg_1 + 2112);
    qsort(*(void **)(arg_1 + 2096), (int)value_1, 4u, uint32_compare);
    *(uint32 *)(AT(uint64, arg_1, 2096) + 4LL * AT(int, arg_1, 2112)) = -1;
    if (!AT(uint8, arg_1, 27))
        pointer_1 = (int *)(arg_1 + 4);
    result = *pointer_1;
    if (result > 0) {
        value_11 = 0;
        while (1) {
            value_12 = AT(uint8, arg_1, 27);
            if (value_12)
                break;
            value_13 = AT(uint8, arg_2, value_11);
            if ((uint8)(value_13 + 1) >= 0xCu)
                goto LABEL_22;
        LABEL_17:
            if (++value_11 == result)
                return result;
        }
        value_13 = *(uint8 *)(arg_2 + *(uint32 *)(arg_3 + 4 * value_11));
        if (value_13 == -1)
            assert_fail("include_in_sort", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1184, "len != NO_CODE");
    LABEL_22:
        value_14 = swap_bytes32(*(uint32 *)(AT(uint64, arg_1, 40) + 4 * value_11));
        value_15 = AT(uint32, arg_1, 2112);
        value_16 = 0;
        value_17 = ((((16 * (value_14 & 0xF0F0F0F)) | (value_14 >> 4) & 0xF0F0F0F) >> 2) & 0x33333333) +
                   4 * ((16 * (value_14 & 0xF0F0F0F)) & 0x33333333 | (value_14 >> 4) & 0x3030303);
        value_18 = ((value_17 >> 1) & 0x55555555) + 2 * (value_17 & 0x55555555);
        value_19 = AT(uint64, arg_1, 2096);
        if ((int)value_15 >= 2) {
            do {
                value_20 = value_15 >> 1;
                if (*(uint32 *)(value_19 + 4LL * ((value_15 >> 1) + (uint32)value_16)) <= value_18) {
                    LOW32(value_16) = (value_15 >> 1) + value_16;
                    value_20 = value_15 - value_20;
                }
                value_15 = value_20;
            } while (value_20 > 1);
            value_16 = (uint32)value_16;
        }
        if (*(uint32 *)(value_19 + 4 * value_16) != value_18)
            assert_fail("compute_sorted_huffman", "../tools/airplay_rx/../../vendor/stb/stb_vorbis.c", 1234,
                        "c->sorted_codewords[x] == code");
        if (value_12) {
            *(uint32 *)(AT(uint64, arg_1, 2104) + 4 * value_16) = *(uint32 *)(arg_3 + 4 * value_11);
            *(uint8 *)(AT(uint64, arg_1, 8) + value_16) = value_13;
        } else {
            *(uint32 *)(AT(uint64, arg_1, 2104) + 4 * value_16) = value_11;
        }
        goto LABEL_17;
    }
    return result;
}

// Builds the fast Huffman lookup table.
int64 compute_accelerated_huffman(int64 arg_1) {
    int64 result, value_2, value_3, i;
    int value_1;
    uint32 value_4, value_5, value_6;
    int *pointer_1;

    memset((void *)(arg_1 + 48), 255, 0x800u);
    result = AT(uint8, arg_1, 27);
    pointer_1 = (int *)(arg_1 + 4);
    if ((uint8)result)
        pointer_1 = (int *)(arg_1 + 2112);
    value_1 = *pointer_1;
    if (value_1 > 0) {
        value_2 = 0x7FFF;
        if ((uint32)value_1 < 0x7FFF)
            value_2 = (uint32)value_1;
        value_3 = AT(uint64, arg_1, 8);
        for (i = 0; i != value_2; ++i) {
            if (AT(uint8, value_3, i) <= 0xAu) {
                if ((uint8)result) {
                    value_4 = swap_bytes32(*(uint32 *)(AT(uint64, arg_1, 2096) + 4 * i));
                    value_5 = ((((16 * (value_4 & 0xF0F0F0F)) | (value_4 >> 4) & 0xF0F0F0F) >> 2) & 0x33333333) +
                              4 * ((16 * (value_4 & 0xF0F0F0F)) & 0x33333333 | (value_4 >> 4) & 0x3030303);
                    value_6 = ((value_5 >> 1) & 0x55555555) + 2 * (value_5 & 0x55555555);
                    if (value_6 <= 0x3FF)
                        goto LABEL_13;
                } else {
                    value_6 = *(uint32 *)(AT(uint64, arg_1, 40) + 4 * i);
                    if (value_6 <= 0x3FF) {
                        do {
                        LABEL_13:
                            *(uint16 *)(arg_1 + 48 + 2LL * value_6) = i;
                            value_6 += 1 << AT(uint8, value_3, i);
                        } while (value_6 < 0x400);
                    }
                }
            }
        }
    }
    return result;
}

// Converts a packed Vorbis float.
float float32_unpack(int bits) {
    double amount_1;
    float amount_2;

    amount_1 = (double)(bits & 0x1FFFFF);
    if (bits < 0)
        *(uint64 *)&amount_1 |= 0x8000000000000000LL;
    amount_2 = amount_1;
    return ldexp(amount_2, (((uint32)bits >> 21) & 0x3FF) - 788);
}

// Finds the largest integer whose power fits the entry count.
int64 lookup1_values(int arg_1, int arg_2) {
    int128 wide_1;
    Vec128 vector_1, vector_2, vector_3;
    double amount_1, amount_2;
    int value_1, value_2;
    int64 result;

    vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
    amount_1 = log((double)arg_1);
    vector_1.m128d_f64[0] = exp(amount_1 / (double)arg_2);
    vector_2 = v_roundsd(vector_1, vector_1, 9);
    value_1 = (int)vector_2.m128d_f64[0];
    vector_2.m128d_f64[0] = pow(vector_2.m128d_f64[0] + 1.0, (double)arg_2);
    value_2 = value_1 - (((double)arg_1 < v_roundsd(vector_2, vector_2, 9).m128d_f64[0]) - 1);
    amount_2 = (double)value_2;
    vector_2.m128d_f64[0] = pow((double)value_2 + 1.0, (double)arg_2);
    result = 0xFFFFFFFFLL;
    if ((double)arg_1 < vector_2.m128d_f64[0]) {
        vector_3 = (Vec128) * (uint64 *)&amount_2;
        vector_3.m128d_f64[0] = pow(amount_2, (double)arg_2);
        if (v_roundsd(vector_3, vector_3, 9).m128d_f64[0] > (double)arg_1)
            return (uint32)-1;
        return (uint32)value_2;
    }
    return result;
}

// Compares two 16 bit values for sorting.
int64 point_compare(uint16 *pointer_1, uint16 *pointer_2) {
    return (uint32)(char)((*pointer_1 > *pointer_2) - (*pointer_1 < *pointer_2));
}

// Compares two 32 bit values for sorting.
int64 uint32_compare(uint32 *pointer_1, uint32 *pointer_2) {
    return (uint32)(char)((*pointer_1 > *pointer_2) - (*pointer_1 < *pointer_2));
}

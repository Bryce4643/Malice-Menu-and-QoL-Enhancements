// ============================================================================
//  Png
//  The libpng library (PNG pictures).
//
//  In this file:
//    Structures And Memory                        11
//    Color And Gamma                              29
//    Errors And Warnings                          28
//    Reading Images                               24
//    Read Transforms                              13
//    Reading Chunks                               30
//    Rows And Filters                             12
//    Storing Values                               16
//    Options And Cleanup                          15
// ============================================================================

#include "functions.h"

// ============================================================================
//  Structures And Memory
// ============================================================================

// Compares bytes with the PNG signature.
int png_sig_cmp(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint64 value_1, value_2;

    value_1 = 8;
    if (arg_3 <= 8) {
        value_1 = arg_3;
        if (!arg_3)
            return -1;
    }
    if (arg_2 > 7)
        return -1;
    value_2 = 8 - arg_2;
    if (value_1 + arg_2 < 9)
        value_2 = value_1;
    return memcmp((void *)(arg_2 + arg_1), (char *)&png_data_3498ae4 + arg_2, value_2);
}

// Memory allocator given to zlib.
int64 png_zalloc(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    if (arg_1)
        return (int64)png_malloc_warn(arg_1, arg_3 * (uint64)arg_2);
    else
        return 0;
}

// Memory release function given to zlib.
int64 png_zfree(int64 arg_1, int64 arg_2) {
    int64 result;

    png_free((void *)arg_1, arg_2);
    return result;
}

// Restarts the chunk checksum.
int64 png_reset_crc(int64 arg_1) {
    int64 result;

    result = crc32(0, 0, 0);
    AT(uint32, arg_1, 484) = result;
    return result;
}

// Adds data to the chunk checksum.
int64 png_calculate_crc(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result, value_2;

    value_1 = arg_3;
    result = (~(uint16)AT(uint32, arg_1, 200) & 0x300) != 0;
    if ((AT(uint8, arg_1, 435) & 0x20) == 0)
        result = (AT(uint32, arg_1, 200) & 0x800) == 0;
    if (arg_3 && (uint8)result) {
        LOW32(result) = AT(uint32, arg_1, 484);
        do {
            value_2 = (uint32)value_1 == 0 ? -1 : (uint32)value_1;
            result = crc32(result, arg_2, (uint32)value_1 == 0 ? -1 : value_1);
            arg_2 += value_2;
            value_1 -= value_2;
        } while (value_1);
        AT(uint32, arg_1, 484) = result;
    }
    return result;
}

extern _UNKNOWN arg_2;

// Checks the application's libpng version against the library.
int64 png_user_version_check(int64 arg_1, int64 text) {
    int64 value_1;
    uint32 value_2, value_4;
    char value_3;
    uint64 png_safecat_2, png_safecat_3, png_safecat_4;
    uint8 buffer_1[176];

    if (!text) {
        AT(uint8, arg_1, 202) |= 2u;
    LABEL_11:
        value_4 = 0;
        png_safecat_2 = png_safecat(buffer_1, 128, 0, "Application built with libpng-");
        png_safecat_3 = png_safecat(buffer_1, 128, png_safecat_2, text);
        png_safecat_4 = png_safecat(buffer_1, 128, png_safecat_3, " but running with ");
        png_safecat(buffer_1, 128, png_safecat_4, "1.6.43");
        png_warning((void *)arg_1, buffer_1);
        return value_4;
    }
    value_1 = 0;
    value_2 = 0;
    do {
        value_3 = AT(uint8, text, value_1);
        if (value_3 != (&arg_2)[value_1])
            AT(uint8, arg_1, 202) |= 2u;
        value_2 += value_3 == 46;
        if (value_2 > 1)
            break;
        if (value_1 == 6)
            break;
        ++value_1;
    } while (value_3);
    value_4 = 1;
    if ((AT(uint8, arg_1, 202) & 2) != 0)
        goto LABEL_11;
    return value_4;
}

// Creates the main PNG structure.
void *png_create_png_struct(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_3;
    void *png_malloc_warn_2;
    void *png_malloc_warn_3;
    uint8 env[96];
    uint64 env_96[145];

    value_1 = arg_1;
    value_2 = arg_4;
    memset(env_96, 0, sizeof(env_96));
    *(uint64 *)((char *)&env_96[119] + 4) = 4294967297000000LL;
    HIGH32(env_96[120]) = 1000;
    env_96[121] = 8000000;
    png_set_mem_fn(env_96, arg_5, arg_6, value_3);
    png_set_error_fn(env_96, arg_2, arg_3, value_2);
    if (setjmp(env))
        return 0;
    env_96[13] = env;
    env_96[14] = 0;
    env_96[12] = 0x56C5430LL;
    if (!(uint32)png_user_version_check(env_96, value_1))
        return 0;
    png_malloc_warn_2 = png_malloc_warn(env_96, 1160);
    if (!png_malloc_warn_2)
        return 0;
    png_malloc_warn_3 = png_malloc_warn_2;
    env_96[35] = png_zalloc;
    env_96[36] = png_zfree;
    env_96[37] = png_malloc_warn_2;
    memset(&env_96[12], 0, 24);
    memcpy(png_malloc_warn_2, env_96, 0x488u);
    return png_malloc_warn_3;
}

// Allocates a cleared info structure.
uint64 *png_create_info_struct(int64 arg_1) {
    uint64 *result;

    if (!arg_1)
        return 0;
    result = png_malloc_base(arg_1, 360);
    if (!result)
        return 0;
    result[44] = 0;
    *((uint128 *)result + 20) = 0u;
    *((uint128 *)result + 21) = 0u;
    *((uint128 *)result + 18) = 0u;
    *((uint128 *)result + 19) = 0u;
    *((uint128 *)result + 16) = 0u;
    *((uint128 *)result + 17) = 0u;
    *((uint128 *)result + 14) = 0u;
    *((uint128 *)result + 15) = 0u;
    *((uint128 *)result + 12) = 0u;
    *((uint128 *)result + 13) = 0u;
    *((uint128 *)result + 10) = 0u;
    *((uint128 *)result + 11) = 0u;
    *((uint128 *)result + 8) = 0u;
    *((uint128 *)result + 9) = 0u;
    *((uint128 *)result + 6) = 0u;
    *((uint128 *)result + 7) = 0u;
    *((uint128 *)result + 4) = 0u;
    *((uint128 *)result + 5) = 0u;
    *((uint128 *)result + 2) = 0u;
    *((uint128 *)result + 3) = 0u;
    *(uint128 *)result = 0u;
    *((uint128 *)result + 1) = 0u;
    return result;
}

// Frees an info structure.
int64 png_destroy_info_struct(void *pointer_1, int64 arg_1) {
    int64 value_1, result;

    if (pointer_1 && arg_1) {
        value_1 = *(uint64 *)arg_1;
        if (*(uint64 *)arg_1) {
            *(uint64 *)arg_1 = 0;
            png_free_data(pointer_1, value_1, 0xFFFFu, -1);
            AT(uint64, value_1, 352) = 0;
            AT(uint128, value_1, 320) = 0u;
            AT(uint128, value_1, 336) = 0u;
            AT(uint128, value_1, 288) = 0u;
            AT(uint128, value_1, 304) = 0u;
            AT(uint128, value_1, 256) = 0u;
            AT(uint128, value_1, 272) = 0u;
            AT(uint128, value_1, 224) = 0u;
            AT(uint128, value_1, 240) = 0u;
            AT(uint128, value_1, 192) = 0u;
            AT(uint128, value_1, 208) = 0u;
            AT(uint128, value_1, 160) = 0u;
            AT(uint128, value_1, 176) = 0u;
            AT(uint128, value_1, 128) = 0u;
            AT(uint128, value_1, 144) = 0u;
            AT(uint128, value_1, 96) = 0u;
            AT(uint128, value_1, 112) = 0u;
            AT(uint128, value_1, 64) = 0u;
            AT(uint128, value_1, 80) = 0u;
            AT(uint128, value_1, 32) = 0u;
            AT(uint128, value_1, 48) = 0u;
            *(uint128 *)value_1 = 0u;
            AT(uint128, value_1, 16) = 0u;
            png_free(pointer_1, value_1);
        }
    }
    return result;
}

// Frees selected data held by an info structure.
int64 png_free_data(int64 arg_1, int64 arg_2, uint32 arg_3, int arg_4) {
    int64 result, value_1, value_4, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_16,
        value_17;
    int64 value_18, value_20, value_21, value_22;
    int value_2, value_7, value_19;
    uint32 value_3, value_24, value_25;
    uint64 value_9, value_23;

    if (arg_1 && arg_2) {
        value_1 = AT(uint64, arg_2, 160);
        value_2 = arg_4;
        value_3 = arg_3;
        if (value_1 && (arg_3 & AT(uint32, arg_2, 300) & 0x4000) != 0) {
            if (arg_4 == -1) {
                if (AT(int, arg_2, 148) > 0) {
                    value_5 = 8;
                    value_6 = 0;
                    do {
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 160) + value_5));
                        ++value_6;
                        value_5 += 56;
                    } while (value_6 < AT(int, arg_2, 148));
                    value_1 = AT(uint64, arg_2, 160);
                    value_3 = arg_3;
                    value_2 = arg_4;
                }
                png_free((void *)arg_1, value_1);
                AT(uint64, arg_2, 160) = 0;
                AT(uint64, arg_2, 148) = 0;
            } else {
                value_4 = 56LL * arg_4;
                png_free((void *)arg_1, *(uint64 *)(value_1 + value_4 + 8));
                *(uint64 *)(AT(uint64, arg_2, 160) + value_4 + 8) = 0;
            }
        }
        value_7 = AT(uint32, arg_2, 300);
        if (((uint16)value_7 & (uint16)value_3 & 0x2000) != 0) {
            AT(uint8, arg_2, 8) &= ~0x10u;
            png_free((void *)arg_1, AT(uint64, arg_2, 184));
            AT(uint64, arg_2, 184) = 0;
            AT(uint16, arg_2, 34) = 0;
            value_7 = AT(uint32, arg_2, 300);
        }
        if (((uint16)value_7 & (uint16)value_3 & 0x100) != 0) {
            png_free((void *)arg_1, AT(uint64, arg_2, 336));
            png_free((void *)arg_1, AT(uint64, arg_2, 344));
            AT(uint128, arg_2, 336) = 0u;
            AT(uint8, arg_2, 9) &= ~0x40u;
            value_7 = AT(uint32, arg_2, 300);
        }
        if ((value_7 & value_3 & 0x80u) != 0) {
            png_free((void *)arg_1, AT(uint64, arg_2, 264));
            png_free((void *)arg_1, AT(uint64, arg_2, 280));
            AT(uint64, arg_2, 264) = 0;
            AT(uint64, arg_2, 280) = 0;
            value_8 = AT(uint64, arg_2, 288);
            if (value_8) {
                if (AT(uint8, arg_2, 297)) {
                    value_9 = 0;
                    do
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 288) + 8 * value_9++));
                    while (value_9 < AT(uint8, arg_2, 297));
                    value_8 = AT(uint64, arg_2, 288);
                }
                png_free((void *)arg_1, value_8);
                AT(uint64, arg_2, 288) = 0;
            }
            AT(uint8, arg_2, 9) &= ~4u;
            value_2 = arg_4;
            value_7 = AT(uint32, arg_2, 300);
        }
        if (((uint8)value_3 & (uint8)value_7 & 0x10) != 0) {
            png_free((void *)arg_1, AT(uint64, arg_2, 128));
            png_free((void *)arg_1, AT(uint64, arg_2, 136));
            AT(uint128, arg_2, 128) = 0u;
            AT(uint8, arg_2, 9) &= ~0x10u;
        }
        value_10 = AT(uint64, arg_2, 320);
        if (value_10 && ((uint8)value_3 & AT(uint8, arg_2, 300) & 0x20) != 0) {
            if (value_2 == -1) {
                if (AT(int, arg_2, 328) > 0) {
                    value_13 = 0;
                    value_14 = 0;
                    do {
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 320) + value_13));
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 320) + value_13 + 16));
                        ++value_14;
                        value_13 += 32;
                    } while (value_14 < AT(int, arg_2, 328));
                    value_10 = AT(uint64, arg_2, 320);
                    value_2 = arg_4;
                }
                png_free((void *)arg_1, value_10);
                AT(uint64, arg_2, 320) = 0;
                AT(uint32, arg_2, 328) = 0;
                AT(uint8, arg_2, 9) &= ~0x20u;
            } else {
                value_11 = 32LL * value_2;
                png_free((void *)arg_1, AT(uint64, value_10, value_11));
                png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 320) + value_11 + 16));
                value_12 = AT(uint64, arg_2, 320);
                value_2 = arg_4;
                AT(uint64, value_12, value_11) = 0;
                *(uint64 *)(value_12 + value_11 + 16) = 0;
            }
        }
        value_15 = AT(uint64, arg_2, 304);
        if (value_15 && (value_3 & AT(uint32, arg_2, 300) & 0x200) != 0) {
            if (value_2 == -1) {
                if (AT(int, arg_2, 312) > 0) {
                    value_25 = value_3;
                    value_17 = 8;
                    value_18 = 0;
                    do {
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 304) + value_17));
                        ++value_18;
                        value_17 += 32;
                    } while (value_18 < AT(int, arg_2, 312));
                    value_15 = AT(uint64, arg_2, 304);
                    value_3 = value_25;
                    value_2 = arg_4;
                }
                png_free((void *)arg_1, value_15);
                AT(uint64, arg_2, 304) = 0;
                AT(uint32, arg_2, 312) = 0;
            } else {
                value_16 = 32LL * value_2;
                png_free((void *)arg_1, *(uint64 *)(value_15 + value_16 + 8));
                *(uint64 *)(AT(uint64, arg_2, 304) + value_16 + 8) = 0;
            }
        }
        value_19 = AT(uint32, arg_2, 300);
        if ((value_19 & value_3 & 0x8000u) != 0) {
            value_20 = AT(uint64, arg_2, 248);
            if (value_20) {
                png_free((void *)arg_1, value_20);
                AT(uint64, arg_2, 248) = 0;
            }
            value_21 = AT(uint64, arg_2, 240);
            if (value_21) {
                png_free((void *)arg_1, value_21);
                AT(uint64, arg_2, 240) = 0;
            }
            AT(uint8, arg_2, 10) &= ~1u;
            value_19 = AT(uint32, arg_2, 300);
        }
        if (((uint8)value_19 & (uint8)value_3 & 8) != 0) {
            png_free((void *)arg_1, AT(uint64, arg_2, 256));
            AT(uint64, arg_2, 256) = 0;
            AT(uint8, arg_2, 8) &= ~0x40u;
            value_19 = AT(uint32, arg_2, 300);
        }
        if (((uint16)value_19 & (uint16)value_3 & 0x1000) != 0) {
            png_free((void *)arg_1, AT(uint64, arg_2, 24));
            AT(uint64, arg_2, 24) = 0;
            AT(uint8, arg_2, 8) &= ~8u;
            AT(uint16, arg_2, 32) = 0;
            value_19 = AT(uint32, arg_2, 300);
        }
        if (((uint8)value_19 & (uint8)value_3 & 0x40) != 0) {
            value_22 = AT(uint64, arg_2, 352);
            if (value_22) {
                if (AT(uint32, arg_2, 4)) {
                    value_23 = 0;
                    do
                        png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_2, 352) + 8 * value_23++));
                    while (value_23 < AT(uint32, arg_2, 4));
                    value_22 = AT(uint64, arg_2, 352);
                    value_2 = arg_4;
                }
                png_free((void *)arg_1, value_22);
                AT(uint64, arg_2, 352) = 0;
                value_19 = AT(uint32, arg_2, 300);
            }
            AT(uint8, arg_2, 9) &= ~0x80u;
        }
        value_24 = value_3 & 0xFFFFBDDF;
        if (value_2 == -1)
            value_24 = value_3;
        result = value_19 & ~value_24;
        AT(uint32, arg_2, 300) = result;
    }
    return result;
}

// Looks up how a chunk name is to be kept.
int64 png_chunk_unknown_handling(int64 arg_1, uint32 arg_2) {
    int64 result;
    int value_1;
    uint64 value_2, value_3;
    uint32 value_4;

    result = 0;
    value_4 = swap_bytes32(arg_2);
    if (arg_1) {
        value_1 = AT(uint32, arg_1, 860);
        if (value_1) {
            value_2 = AT(uint64, arg_1, 864);
            value_3 = value_2 + (uint32)(5 * value_1);
            while (value_4 != *(uint32 *)(value_3 - 5)) {
                value_3 -= 5LL;
                if (value_3 <= value_2)
                    return result;
            }
            return *(uint8 *)(value_3 - 1);
        }
    }
    return result;
}

// ============================================================================
//  Color And Gamma
// ============================================================================

// Sets the error text for a zlib return code.
const char *png_zstream_error(int64 arg_1, int arg_2) {
    uint32 value_1;
    char *result;

    if (!AT(uint64, arg_1, 264)) {
        value_1 = arg_2 + 7;
        if (value_1 > 9) {
            result = "unexpected zlib return code";
            AT(uint64, arg_1, 264) = "unexpected zlib return code";
        } else {
            result = (char *)png_data_3499410 + png_data_3499410[value_1];
            AT(uint64, arg_1, 264) = result;
        }
    }
    return result;
}

// Validates and stores the gamma value.
int64 png_colorspace_set_gamma(int64 arg_1, int64 arg_2, int arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;
    int16 value_1;
    int value_2;
    char *text;
    char *text_2;

    result = (uint32)(arg_3 - 625000001);
    if ((uint32)result <= 0xDABF41CE) {
        value_1 = AT(uint16, arg_2, 74);
        text = "gamma value out of range";
    LABEL_6:
        value_2 = 1;
        AT(uint16, arg_2, 74) = value_1 | 0x8000;
        text_2 = text;
        return png_chunk_report(arg_1, text_2, value_2);
    }
    value_1 = AT(uint16, arg_2, 74);
    if (AT(char, arg_1, 197) < 0) {
        result = value_1 & 8;
        if ((value_1 & 8) != 0) {
            text = "duplicate";
            goto LABEL_6;
        }
    }
    if (value_1 >= 0) {
        if ((value_1 & 1) != 0) {
            if (!*(uint32 *)arg_2 ||
                (vector_1.m128d_f64[0] = (double)*(int *)arg_2 * 100000.0 / (double)arg_3 + 0.5,
                 vector_1.m128d_f64[0] = v_roundsd(vector_1, vector_1, 9).m128d_f64[0], vector_1.m128d_f64[0] > 2147483647.0) ||
                vector_1.m128d_f64[0] < -2147483648.0 ||
                (result = (uint32)((int)vector_1.m128d_f64[0] - 95000), (uint32)result >= 0x2711)) {
                if ((value_1 & 0x20) != 0) {
                    text_2 = "gamma value does not match sRGB";
                    value_2 = 2;
                    return png_chunk_report(arg_1, text_2, value_2);
                }
                result = png_chunk_report(arg_1, "gamma value does not match libpng estimate", 0);
            }
        }
        *(uint32 *)arg_2 = arg_3;
        AT(uint16, arg_2, 74) = value_1 | 9;
    }
    return result;
}

// Copies the colour space data into the info structure.
int64 png_colorspace_sync_info(int64 arg_1, int64 arg_2) {
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_1, value_2, value_4;
    uint32 value_3;

    if (arg_2) {
        wide_2 = AT(uint128, arg_1, 1096);
        wide_1 = AT(uint128, arg_1, 1080);
        wide_3 = AT(uint128, arg_1, 1140);
        wide_5 = AT(uint128, arg_1, 1128);
        wide_4 = AT(uint128, arg_1, 1112);
        AT(uint128, arg_2, 96) = AT(uint128, arg_1, 1124);
        AT(uint128, arg_2, 112) = wide_3;
        AT(uint128, arg_2, 84) = wide_4;
        AT(uint128, arg_2, 100) = wide_5;
        AT(uint128, arg_2, 52) = wide_1;
        AT(uint128, arg_2, 68) = wide_2;
        result = AT(uint16, arg_2, 126);
        value_1 = AT(uint32, arg_2, 8);
        if ((result & 0x8000u) != 0LL) {
            value_3 = value_1 & 0xFFFFE7FA;
            AT(uint32, arg_2, 8) = value_3;
            value_4 = AT(uint32, arg_2, 300);
            if ((value_4 & 0x10) != 0) {
                png_free((void *)arg_1, AT(uint64, arg_2, 128));
                png_free((void *)arg_1, AT(uint64, arg_2, 136));
                AT(uint128, arg_2, 128) = 0u;
                AT(uint32, arg_2, 8) = value_3;
            }
            AT(uint32, arg_2, 300) = value_4 & 0xFFFFFFEF;
        } else {
            if ((result & 1) != 0)
                value_2 = value_1 & 0xFFFFF7FB | (((16 * (uint16)result) & 0x800) + 2 * (result & 2)) | 1;
            else
                value_2 = value_1 & 0xFFFFF7FA | (((16 * (uint16)result) & 0x800) + 2 * (result & 2)) & 0xFFFFFFFE;
            AT(uint32, arg_2, 8) = value_2;
        }
    }
    return result;
}

// Validates and stores chromaticity values.
int64 png_colorspace_set_chromaticities(void *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result;
    int value_2, png_colorspace_check_xy_2, png_colorspace_endpoints_match_2;
    int16 value_3, value_4, value_5, value_6;
    int128 wide_1, wide_2, wide_3;
    bool value_7;
    Vec256 vector_1;
    char *text;

    value_1 = *(uint64 *)&arg_1;
    value_2 = arg_3;
    png_colorspace_check_xy_2 = ((int64 (*)())png_colorspace_check_xy)(&vector_1, arg_2);
    if (png_colorspace_check_xy_2 == 1) {
        *(uint8 *)(*(uint64 *)&arg_1 + 75LL) |= 0x80u;
        text = "invalid chromaticities";
        goto LABEL_12;
    }
    if (png_colorspace_check_xy_2) {
        *(uint8 *)(*(uint64 *)&arg_1 + 75LL) |= 0x80u;
        png_error(pointer_1, "internal error checking chromaticities");
    }
    value_3 = *(uint16 *)(*(uint64 *)&arg_1 + 74LL);
    result = 0;
    if (value_3 >= 0) {
        if (value_2 > 1 || (value_3 & 2) == 0) {
        LABEL_8:
            wide_1 = AT(uint128, arg_2, 16);
            wide_3 = *(uint128 *)&vector_1.m256_f32[4];
            wide_2 = *(uint128 *)vector_1.m256_f32;
            *(uint128 *)(*(uint64 *)&arg_1 + 4LL) = *(uint128 *)arg_2;
            *(uint128 *)(*(uint64 *)&arg_1 + 20LL) = wide_1;
            *(uint128 *)(*(uint64 *)&arg_1 + 36LL) = wide_2;
            *(uint128 *)(*(uint64 *)&arg_1 + 52LL) = wide_3;
            png_colorspace_endpoints_match_2 = png_colorspace_endpoints_match(arg_2, &png_block_3498b10, 1000);
            value_4 = value_3;
            value_5 = value_3 | 0x42;
            value_6 = value_4 & 0x7FBD | 2;
            value_7 = png_colorspace_endpoints_match_2 == 0;
            result = 2;
            if (value_7)
                value_5 = value_6;
            *(uint16 *)(*(uint64 *)&arg_1 + 74LL) = value_5;
            return result;
        }
        if ((uint32)png_colorspace_endpoints_match(arg_2, *(uint64 *)&arg_1 + 4LL, 100)) {
            if (!value_2)
                return 1;
            goto LABEL_8;
        }
        text = "inconsistent chromaticities";
        AT(uint16, value_1, 74) = value_3 | 0x8000;
    LABEL_12:
        png_benign_error(pointer_1, text);
        return 0;
    }
    return result;
}

// Converts chromaticities to XYZ and back to check them.
int64 png_colorspace_check_xy(int *pointer_1, int *pointer_2, vec_f4 vector_1_in, double amount_1, vec_f4 vector_2_in, double amount_2,
                              double amount_3, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int value_1, value_2, value_4, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16,
        value_17;
    int value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_27, value_28, value_29, value_30, value_31,
        value_32;
    int value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, value_41, value_42, value_43, png_xy, value_44,
        value_45;
    int value_46, value_47, value_48;
    int64 result;
    uint32 value_3, value_5, value_7;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_16,
        vector_17, vector_19;
    Vec128 vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27;
    double amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16, amount_17;
    double amount_18, amount_19, amount_20;
    bool value_26;
    Vec128 vector_15, vector_18;
    uint8 buffer_1[32];

    value_1 = *pointer_2;
    if ((uint32)*pointer_2 > 0x186A0)
        return 1;
    value_2 = pointer_2[1];
    if (value_2 < 0 || value_2 > 100000 - value_1)
        return 1;
    value_3 = pointer_2[2];
    if (value_3 > 0x186A0)
        return 1;
    value_4 = pointer_2[3];
    if (value_4 < 0)
        return 1;
    if (value_4 > (int)(100000 - value_3))
        return 1;
    value_5 = pointer_2[4];
    if (value_5 > 0x186A0)
        return 1;
    value_6 = pointer_2[5];
    if (value_6 < 0)
        return 1;
    if (value_6 > (int)(100000 - value_5))
        return 1;
    value_7 = pointer_2[6];
    if (value_7 > 0x186A0)
        return 1;
    value_8 = pointer_2[7];
    if (value_8 < 5 || value_8 > (int)(100000 - value_7))
        return 1;
    value_9 = 0;
    value_48 = 0;
    value_10 = value_3 - value_5;
    if (value_3 != value_5 && value_2 != value_6) {
        result = 2;
        vector_1.m128d_f64[0] = (double)value_10 * (double)(value_2 - value_6) / 7.0 + 0.5;
        vector_1.m128d_f64[0] = v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
        if (vector_1.m128d_f64[0] > 2147483647.0 || vector_1.m128d_f64[0] < -2147483648.0)
            return result;
        value_9 = (int)vector_1.m128d_f64[0];
    }
    value_44 = value_2 - value_6;
    value_47 = value_9;
    value_11 = value_4 - value_6;
    if (value_1 != value_5 && value_4 != value_6) {
        result = 2;
        *(uint64 *)&vector_4.m128d_f64[1] = vector_2.m128_u64[1];
        vector_4.m128d_f64[0] = (double)(int)(value_1 - value_5) * (double)value_11 / 7.0 + 0.5;
        amount_4 = v_roundsd(vector_4, vector_4, 9).m128d_f64[0];
        if (amount_4 > 2147483647.0 || amount_4 < -2147483648.0)
            return result;
        value_48 = (int)amount_4;
    }
    value_45 = value_1 - value_5;
    value_12 = 0;
    value_46 = 0;
    value_13 = value_8 - value_6;
    if (value_3 != value_5 && value_8 != value_6) {
        *(uint64 *)&vector_5.m128d_f64[1] = vector_2.m128_u64[1];
        amount_5 = (double)value_13;
        result = 2;
        vector_5.m128d_f64[0] = (double)value_10 * amount_5 / 7.0 + 0.5;
        amount_6 = v_roundsd(vector_5, vector_5, 9).m128d_f64[0];
        if (amount_6 > 2147483647.0 || amount_6 < -2147483648.0)
            return result;
        value_12 = (int)amount_6;
        value_13 = value_8 - value_6;
    }
    value_14 = value_7 - value_5;
    if (value_4 != value_6 && value_7 != value_5) {
        *(uint64 *)&vector_6.m128d_f64[1] = vector_2.m128_u64[1];
        value_15 = value_13;
        result = 2;
        vector_6.m128d_f64[0] = (double)value_11 * (double)value_14 / 7.0 + 0.5;
        amount_7 = v_roundsd(vector_6, vector_6, 9).m128d_f64[0];
        if (amount_7 > 2147483647.0 || amount_7 < -2147483648.0)
            return result;
        value_46 = (int)amount_7;
        value_13 = value_15;
    }
    value_16 = value_12 - value_46;
    if (!value_16)
        return 1;
    value_17 = 0;
    value_18 = value_47 - value_48;
    if (value_47 != value_48) {
        *(uint64 *)&vector_7.m128d_f64[1] = vector_2.m128_u64[1];
        vector_7.m128d_f64[0] = (double)value_8 * (double)value_18 / (double)value_16 + 0.5;
        amount_8 = v_roundsd(vector_7, vector_7, 9).m128d_f64[0];
        if (amount_8 > 2147483647.0 || amount_8 < -2147483648.0)
            return 1;
        value_17 = (int)amount_8;
    }
    if (value_17 <= value_8)
        return 1;
    value_19 = 0;
    value_20 = 0;
    if (value_2 != value_6 && value_7 != value_5) {
        *(uint64 *)&vector_8.m128d_f64[1] = vector_2.m128_u64[1];
        value_21 = value_13;
        result = 2;
        vector_8.m128d_f64[0] = (double)value_44 * (double)value_14 / 7.0 + 0.5;
        amount_9 = v_roundsd(vector_8, vector_8, 9).m128d_f64[0];
        if (amount_9 > 2147483647.0 || amount_9 < -2147483648.0)
            return result;
        value_20 = (int)amount_9;
        value_13 = value_21;
    }
    if (value_1 == value_5 || value_8 == value_6) {
    LABEL_52:
        value_22 = value_20 - value_19;
        if (value_22) {
            value_23 = 0;
            if (value_47 != value_48) {
                *(uint64 *)&vector_10.m128d_f64[1] = vector_2.m128_u64[1];
                vector_10.m128d_f64[0] = (double)value_8 * (double)value_18 / (double)value_22 + 0.5;
                amount_12 = v_roundsd(vector_10, vector_10, 9).m128d_f64[0];
                if (amount_12 > 2147483647.0 || amount_12 < -2147483648.0)
                    return 1;
                value_23 = (int)amount_12;
            }
            if (value_23 <= value_8)
                return 1;
            amount_13 = (double)value_8;
            value_24 = 0;
            vector_11.m128d_f64[0] = 1.0e10;
            vector_11.m128d_f64[1] = 1.0e10;
            vector_12.m128d_f64[0] = -2147483648.0;
            vector_12.m128d_f64[1] = -2147483648.0;
            amount_14 = v_roundsd((Vec128)AS_UINT64(1.0e10 / amount_13 + 0.5), (Vec128)AS_UINT64(1.0e10 / amount_13 + 0.5), 9).m128d_f64[0];
            value_25 = (int)amount_14;
            if (amount_14 < -2147483648.0)
                value_25 = 0;
            value_26 = amount_14 > 2147483647.0;
            vector_13 = (Vec128)(uint32)value_17;
            HIGH32(vector_13.m128d_f64[0]) = value_23;
            if (value_26)
                value_25 = 0;
            vector_14 = v_cvtdq2pd(vector_13);
            vector_15 = (Vec128)v_roundpd(v_addpd(v_divpd(vector_11, vector_14), (Vec128)block_ab6740), 9);
            vector_16 = v_cmplepd((Vec128)vector_15, (Vec128)png_block_ab67c0);
            vector_17 = v_cmplepd(vector_12, (Vec128)vector_15);
            vector_18 = (Vec128)(*(uint128 *)&PUT_DOWN(v_shufps((Vec128)(*(uint128 *)&vector_16 & *(uint128 *)&vector_17),
                                                                (Vec128)(*(uint128 *)&vector_16 & *(uint128 *)&vector_17), 232)) &
                                 *(uint128 *)&PUT_DOWN(v_cvttpd2dq(vector_15)));
            value_27 = value_25 - v_paddd((Vec128)vector_18, (Vec128)v_shufps(vector_18, vector_18, 85)).m128i_u32[0];
            if (value_27 <= 0)
                return 1;
            if (value_1) {
                *(uint64 *)&vector_19.m128d_f64[1] = vector_3.m128_u64[1];
                vector_19.m128d_f64[0] = (double)value_1 * 100000.0 / vector_14.m128d_f64[0] + 0.5;
                amount_15 = v_roundsd(vector_19, vector_19, 9).m128d_f64[0];
                if (amount_15 > 2147483647.0 || amount_15 < -2147483648.0)
                    return 1;
                value_24 = (int)amount_15;
            }
            *pointer_1 = value_24;
            value_28 = 0;
            value_29 = 0;
            value_30 = pointer_2[1];
            if (value_30) {
                *(uint64 *)&vector_20.m128d_f64[1] = vector_3.m128_u64[1];
                vector_20.m128d_f64[0] = (double)value_30 * 100000.0 / vector_14.m128d_f64[0] + 0.5;
                amount_16 = v_roundsd(vector_20, vector_20, 9).m128d_f64[0];
                if (amount_16 > 2147483647.0 || amount_16 < -2147483648.0)
                    return 1;
                value_29 = (int)amount_16;
            }
            pointer_1[1] = value_29;
            value_31 = *pointer_2 + pointer_2[1];
            if (value_31 != 100000) {
                *(uint64 *)&vector_21.m128d_f64[1] = vector_3.m128_u64[1];
                vector_21.m128d_f64[0] = (double)(100000 - value_31) * 100000.0 / vector_14.m128d_f64[0] + 0.5;
                amount_17 = v_roundsd(vector_21, vector_21, 9).m128d_f64[0];
                if (amount_17 > 2147483647.0 || amount_17 < -2147483648.0)
                    return 1;
                value_28 = (int)amount_17;
            }
            pointer_1[2] = value_28;
            value_32 = 0;
            *(uint64 *)&amount_18 = *(uint128 *)&PUT_DOWN(v_shufpd(vector_14, vector_14, 1));
            value_33 = 0;
            value_34 = pointer_2[2];
            if (value_34) {
                *(uint64 *)&vector_22.m128d_f64[1] = vector_3.m128_u64[1];
                vector_22.m128d_f64[0] = (double)value_34 * 100000.0 / amount_18 + 0.5;
                amount_19 = v_roundsd(vector_22, vector_22, 9).m128d_f64[0];
                if (amount_19 > 2147483647.0 || amount_19 < -2147483648.0)
                    return 1;
                value_33 = (int)amount_19;
            }
            pointer_1[3] = value_33;
            value_35 = pointer_2[3];
            if (value_35) {
                *(uint64 *)&vector_23.m128d_f64[1] = vector_3.m128_u64[1];
                vector_23.m128d_f64[0] = (double)value_35 * 100000.0 / amount_18 + 0.5;
                amount_20 = v_roundsd(vector_23, vector_23, 9).m128d_f64[0];
                if (amount_20 > 2147483647.0 || amount_20 < -2147483648.0)
                    return 1;
                value_32 = (int)amount_20;
            }
            pointer_1[4] = value_32;
            value_36 = 0;
            value_37 = pointer_2[2] + pointer_2[3];
            value_38 = 0;
            if (value_37 != 100000) {
                *(uint64 *)&vector_24.m128d_f64[1] = vector_3.m128_u64[1];
                vector_24.m128d_f64[0] = (double)(100000 - value_37) * 100000.0 / amount_18 + 0.5;
                amount_18 = v_roundsd(vector_24, vector_24, 9).m128d_f64[0];
                if (amount_18 > 2147483647.0 || amount_18 < -2147483648.0)
                    return 1;
                value_36 = (int)amount_18;
            }
            pointer_1[5] = value_36;
            value_39 = pointer_2[4];
            if (value_39) {
                *(uint64 *)&vector_25.m128d_f64[1] = vector_3.m128_u64[1];
                vector_25.m128d_f64[0] = (double)value_27 * (double)value_39 / 100000.0 + 0.5;
                amount_18 = v_roundsd(vector_25, vector_25, 9).m128d_f64[0];
                if (amount_18 > 2147483647.0 || amount_18 < -2147483648.0)
                    return 1;
                value_38 = (int)amount_18;
            }
            pointer_1[6] = value_38;
            value_40 = 0;
            value_41 = 0;
            value_42 = pointer_2[5];
            if (value_42) {
                *(uint64 *)&vector_26.m128d_f64[1] = vector_3.m128_u64[1];
                vector_26.m128d_f64[0] = (double)value_27 * (double)value_42 / 100000.0 + 0.5;
                amount_18 = v_roundsd(vector_26, vector_26, 9).m128d_f64[0];
                if (amount_18 > 2147483647.0 || amount_18 < -2147483648.0)
                    return 1;
                value_41 = (int)amount_18;
            }
            pointer_1[7] = value_41;
            value_43 = pointer_2[4] + pointer_2[5];
            if (value_43 == 100000)
                goto LABEL_99;
            *(uint64 *)&vector_27.m128d_f64[1] = vector_3.m128_u64[1];
            vector_27.m128d_f64[0] = (double)value_27 * (double)(100000 - value_43) / 100000.0 + 0.5;
            amount_18 = v_roundsd(vector_27, vector_27, 9).m128d_f64[0];
            if (amount_18 <= 2147483647.0 && amount_18 >= -2147483648.0) {
                value_40 = (int)amount_18;
            LABEL_99:
                pointer_1[8] = value_40;
                png_xy = ((int64 (*)())png_xy_from_XYZ)(buffer_1, pointer_1, 2147483647.0, amount_18);
                result = 1;
                if (!png_xy)
                    return (uint32)png_colorspace_endpoints_match(pointer_2, buffer_1, 5) ^ 1;
                return result;
            }
        }
        return 1;
    }
    *(uint64 *)&vector_9.m128d_f64[1] = vector_2.m128_u64[1];
    amount_10 = (double)value_13;
    result = 2;
    vector_9.m128d_f64[0] = (double)value_45 * amount_10 / 7.0 + 0.5;
    amount_11 = v_roundsd(vector_9, vector_9, 9).m128d_f64[0];
    if (amount_11 <= 2147483647.0 && amount_11 >= -2147483648.0) {
        value_19 = (int)amount_11;
        goto LABEL_52;
    }
    return result;
}

// Applies the sRGB rendering intent.
int64 png_colorspace_set_sRGB(int64 arg_1, int64 arg_2, uint32 arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int16 value_1, value_4, value_6;
    uint32 value_2;
    int64 value_3, value_5;
    int png_colorspace_endpoints_match_2;

    value_1 = AT(uint16, arg_2, 74);
    value_2 = 0;
    if (value_1 >= 0) {
        if (arg_3 < 4) {
            if ((value_1 & 4) != 0 && AT(uint16, arg_2, 72) != arg_3) {
                png_icc_profile_error(arg_1, arg_2, "sRGB", arg_3, "inconsistent rendering intents");
            } else if ((value_1 & 0x20) != 0) {
                png_benign_error(arg_1, "duplicate sRGB information ignored");
            } else {
                if ((value_1 & 2) != 0) {
                    value_3 = arg_2;
                    value_4 = arg_3;
                    png_colorspace_endpoints_match_2 =
                        ((int64 (*)())png_colorspace_endpoints_match)(&png_block_3498b10, arg_2 + 4, 100, vector_1.m128d_f64[0]);
                    LOW16(arg_3) = value_4;
                    if (!png_colorspace_endpoints_match_2) {
                        png_chunk_report(arg_1, "cHRM chunk does not match sRGB", 2);
                        value_1 = AT(uint16, arg_2, 74);
                        LOW16(arg_3) = value_4;
                    }
                } else {
                    value_3 = arg_2;
                }
                if ((value_1 & 1) != 0) {
                    value_5 = value_3;
                    if (!*(uint32 *)value_3 ||
                        (vector_1.m128d_f64[0] = (double)*(int *)value_3 * 100000.0 / 45455.0 + 0.5,
                         vector_1.m128d_f64[0] = v_roundsd(vector_1, vector_1, 9).m128d_f64[0], vector_1.m128d_f64[0] > 2147483647.0) ||
                        vector_1.m128d_f64[0] < -2147483648.0 || (uint32)((int)vector_1.m128d_f64[0] - 95000) >= 0x2711) {
                        value_6 = arg_3;
                        png_chunk_report(arg_1, "gamma value does not match sRGB", 2);
                        LOW16(arg_3) = value_6;
                        value_1 = AT(uint16, value_3, 74);
                        value_5 = value_3;
                    }
                } else {
                    value_5 = value_3;
                }
                value_2 = 1;
                AT(uint16, value_5, 72) = arg_3;
                AT(Vec256, value_5, 4) = png_block_3498b10;
                AT(Vec256, value_5, 36) = png_block_3498aec;
                AT(uint32, value_5, 68) = 95053;
                *(uint32 *)value_5 = 45455;
                AT(uint16, value_5, 74) = value_1 | 0xE7;
            }
        } else {
            png_icc_profile_error(arg_1, arg_2, "sRGB", (int)arg_3, "invalid sRGB rendering intent");
        }
    }
    return value_2;
}

// Reports a problem in an ICC profile.
int64 png_icc_profile_error(int64 arg_1, int64 arg_2, int64 text, uint64 arg_3, int64 text_2) {
    uint64 png_safecat_2, png_safecat_3, png_safecat_4, value_1, png_format_number_2, png_safecat_5, png_safecat_6;
    uint32 value_2, value_4, value_5;
    char value_3;
    int64 value_6, text_3;
    uint8 buffer_1[208];
    uint8 buffer_2[24];

    text_3 = text_2;
    value_6 = arg_1;
    if (arg_2)
        AT(uint8, arg_2, 75) |= 0x80u;
    png_safecat_2 = png_safecat(buffer_1, 196, 0, "profile '");
    png_safecat_3 = png_safecat(buffer_1, png_safecat_2 + 79, png_safecat_2, text);
    png_safecat_4 = png_safecat(buffer_1, 196, png_safecat_3, "': ");
    value_1 = arg_3 >> 24;
    if ((arg_3 >> 24 == 32 || value_1 - 48 < 0xA || (value_1 & 0xFFFFFFFFFFFFFFDFLL) - 65 <= 0x19) &&
        ((uint64)(BYTE2(arg_3) & 0xDF) - 65 < 0x1A || BYTE2(arg_3) == 32 || (uint64)BYTE2(arg_3) - 48 <= 9) &&
        ((uint64)(BYTE1(arg_3) & 0xDF) - 65 < 0x1A || BYTE1(arg_3) == 32 || (uint64)BYTE1(arg_3) - 48 <= 9) &&
        ((uint64)((uint8)arg_3 & 0xDF) - 65 < 0x1A || (uint8)arg_3 == 32 || (uint64)(uint8)arg_3 - 48 <= 9)) {
        buffer_1[png_safecat_4] = 39;
        value_2 = BYTE3(arg_3);
        value_3 = 63;
        if (BYTE3(arg_3) - 32 >= 0x5Fu)
            LOW8(value_2) = 63;
        buffer_1[png_safecat_4 + 1] = value_2;
        value_4 = WORD1(arg_3);
        if ((uint32)BYTE2(arg_3) - 32 >= 0x5F)
            LOW8(value_4) = 63;
        buffer_1[png_safecat_4 + 2] = value_4;
        value_5 = (uint32)arg_3 >> 8;
        if ((uint32)BYTE1(arg_3) - 32 >= 0x5F)
            LOW8(value_5) = 63;
        buffer_1[png_safecat_4 + 3] = value_5;
        if ((uint32)(uint8)arg_3 - 32 < 0x5F)
            value_3 = arg_3;
        png_safecat_6 = png_safecat_4 + 8;
        buffer_1[png_safecat_4 + 4] = value_3;
        *(uint16 *)&buffer_1[png_safecat_4 + 5] = 14887;
        buffer_1[png_safecat_4 + 7] = 32;
    } else {
        png_format_number_2 = png_format_number(buffer_2, &value_6, 3, arg_3);
        png_safecat_5 = png_safecat(buffer_1, 196, png_safecat_4, png_format_number_2);
        png_safecat_6 = png_safecat(buffer_1, 196, png_safecat_5, "h: ");
    }
    png_safecat(buffer_1, 196, png_safecat_6, text_3);
    return png_chunk_report(value_6, buffer_1, 2 - (uint32)(arg_2 == 0));
}

// Compares two sets of chromaticities within a tolerance.
int64 png_colorspace_endpoints_match(uint32 *pointer_1, uint32 *pointer_2, int arg_1) {
    int value_1, value_2, value_3, value_4, value_5, value_6;
    int64 result;

    value_1 = pointer_1[6];
    result = 0;
    if (value_1 >= pointer_2[6] - arg_1 && value_1 <= arg_1 + pointer_2[6]) {
        value_2 = pointer_1[7];
        if (value_2 >= pointer_2[7] - arg_1 && value_2 <= arg_1 + pointer_2[7] && *pointer_1 >= *pointer_2 - arg_1 &&
            *pointer_1 <= arg_1 + *pointer_2) {
            value_3 = pointer_1[1];
            if (value_3 >= pointer_2[1] - arg_1 && value_3 <= arg_1 + pointer_2[1]) {
                value_4 = pointer_1[2];
                if (value_4 >= pointer_2[2] - arg_1 && value_4 <= arg_1 + pointer_2[2]) {
                    value_5 = pointer_1[3];
                    if (value_5 >= pointer_2[3] - arg_1 && value_5 <= arg_1 + pointer_2[3]) {
                        value_6 = pointer_1[4];
                        if (value_6 >= pointer_2[4] - arg_1 && value_6 <= arg_1 + pointer_2[4])
                            return (pointer_1[5] >= pointer_2[5] - arg_1) & (uint8)(pointer_1[5] <= arg_1 + pointer_2[5]);
                    }
                }
            }
        }
    }
    return result;
}

// Checks an ICC profile's length.
int64 png_icc_check_length(int64 arg_1, int64 arg_2, int64 text, int64 arg_3) {
    uint64 value_1;
    int64 result;
    char *text_2;

    if ((uint32)arg_3 <= 0x83) {
        arg_3 = (uint32)arg_3;
        text_2 = "too short";
    LABEL_6:
        png_icc_profile_error(arg_1, arg_2, text, arg_3, text_2);
        return 0;
    }
    value_1 = AT(uint64, arg_1, 968);
    result = 1;
    if (value_1) {
        arg_3 = (uint32)arg_3;
        if (value_1 < (uint32)arg_3) {
            text_2 = "exceeds application limits";
            goto LABEL_6;
        }
    }
    return result;
}

// Checks an ICC profile's header.
int64 png_icc_check_header(int64 arg_1, int64 arg_2, int64 text, uint64 arg_3, int64 arg_4, char arg_5) {
    uint32 value_1, value_2, value_3, value_7, value_11;
    int64 result, value_4, value_5, value_8, value_9, value_14, value_15;
    char value_6, value_10;
    int value_12;
    uint64 value_13;
    char *text_2;
    char *text_3;

    value_1 = swap_bytes32(*(uint32 *)arg_4);
    if (value_1 != (uint32)arg_3) {
        arg_3 = value_1;
        text_2 = "length does not match profile";
        goto LABEL_9;
    }
    if ((arg_3 & 3) != 0 && AT(uint8, arg_4, 8) >= 4u) {
        arg_3 = (uint32)arg_3;
        text_2 = "invalid length";
    LABEL_9:
        png_icc_profile_error(arg_1, arg_2, text, arg_3, text_2);
        return 0;
    }
    value_2 = swap_bytes32(AT(uint32, arg_4, 128));
    if (value_2 > 0x1555554A || 12 * value_2 + 132 > (uint32)arg_3) {
        arg_3 = value_2;
        text_2 = "tag count too large";
        goto LABEL_9;
    }
    value_3 = swap_bytes32(AT(uint32, arg_4, 64));
    if (value_3 >= 0xFFFF) {
        arg_3 = value_3;
        text_2 = "invalid rendering intent";
        goto LABEL_9;
    }
    if (value_3 >= 4) {
        value_4 = arg_4;
        value_5 = text;
        value_6 = arg_5;
        png_icc_profile_error(arg_1, 0, text, value_3, "intent outside defined range");
        arg_5 = value_6;
        arg_4 = value_4;
        text = value_5;
    }
    value_7 = swap_bytes32(AT(uint32, arg_4, 36));
    if (value_7 != 1633907568) {
        arg_3 = value_7;
        text_2 = "invalid signature";
        goto LABEL_9;
    }
    if (AT(uint64, arg_4, 68) ^ 0x100D6F60000LL | AT(uint32, arg_4, 76) ^ 0x2DD30000LL) {
        value_8 = arg_4;
        value_9 = text;
        value_10 = arg_5;
        png_icc_profile_error(arg_1, 0, text, 0, "PCS illuminant is not D50");
        arg_5 = value_10;
        arg_4 = value_8;
        text = value_9;
    }
    value_11 = swap_bytes32(AT(uint32, arg_4, 16));
    if (value_11 == 1196573017) {
        if ((arg_5 & 2) != 0) {
            text_2 = "Gray color space not permitted on RGB PNG";
            arg_3 = 1196573017;
            goto LABEL_9;
        }
    } else {
        if (value_11 != 1380401696) {
            arg_3 = value_11;
            text_2 = "invalid ICC profile color space";
            goto LABEL_9;
        }
        if ((arg_5 & 2) == 0) {
            text_2 = "RGB color space not permitted on grayscale PNG";
            arg_3 = 1380401696;
            goto LABEL_9;
        }
    }
    value_12 = swap_bytes32(AT(uint32, arg_4, 12));
    if (value_12 <= 1852662635) {
        if (value_12 == 1633842036) {
            text_2 = "invalid embedded Abstract ICC profile";
            arg_3 = 1633842036;
            goto LABEL_9;
        }
        if (value_12 == 1818848875) {
            text_2 = "unexpected DeviceLink ICC profile class";
            arg_3 = 1818848875;
            goto LABEL_9;
        }
        if (value_12 != 1835955314)
            goto LABEL_37;
    } else if (value_12 > 1935896177) {
        if (value_12 != 1935896178 && value_12 != 1936744803)
            goto LABEL_37;
    } else {
        if (value_12 == 1852662636) {
            text_3 = "unexpected NamedColor ICC profile class";
            value_13 = 1852662636;
            goto LABEL_40;
        }
        if (value_12 != 1886549106) {
        LABEL_37:
            value_13 = (uint32)value_12;
            text_3 = "unrecognized ICC profile class";
        LABEL_40:
            value_14 = arg_4;
            value_15 = text;
            png_icc_profile_error(arg_1, 0, text, value_13, text_3);
            arg_4 = value_14;
            text = value_15;
        }
    }
    LOW32(arg_3) = swap_bytes32(AT(uint32, arg_4, 20));
    result = 1;
    if ((uint32)arg_3 != 1281450528 && (uint32)arg_3 != 1482250784) {
        arg_3 = (uint32)arg_3;
        text_2 = "unexpected ICC PCS encoding";
        goto LABEL_9;
    }
    return result;
}

// Checks an ICC profile's tag table.
int64 png_icc_check_tag_table(int64 arg_1, int64 arg_2, int64 text, uint32 arg_3, int64 arg_4) {
    uint32 value_1, value_3, value_4;
    int64 result, value_2;

    value_1 = swap_bytes32(AT(uint32, arg_4, 128));
    result = 1;
    if (value_1) {
        value_2 = arg_4 + 132;
        do {
            value_3 = swap_bytes32(*(uint32 *)value_2);
            value_4 = swap_bytes32(AT(uint32, value_2, 4));
            if (arg_3 < value_4 || swap_bytes32(AT(uint32, value_2, 8)) > arg_3 - value_4) {
                png_icc_profile_error(arg_1, arg_2, text, value_3, "ICC profile tag outside profile");
                return 0;
            }
            if ((AT(uint8, value_2, 7) & 3) != 0)
                png_icc_profile_error(arg_1, 0, text, value_3, "ICC profile tag start not a multiple of 4");
            value_2 += 12;
            --value_1;
        } while (value_1);
        return 1;
    }
    return result;
}

// Recognises known sRGB profiles.
int64 png_icc_set_sRGB(int64 arg_1, int64 arg_2, uint32 *pointer_1, int64 arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_1, value_5;
    uint32 value_2, value_3, crc32_2;
    int value_4;
    uint32 *pointer_2;
    void *adler32_2;
    char *text;

    result = (uint32)~AT(uint32, arg_1, 800);
    if ((~AT(uint8, arg_1, 800) & 0x30) == 0)
        return result;
    result = swap_bytes32(pointer_1[21]);
    value_1 = 0;
    value_2 = 0x10000;
    pointer_2 = &png_data_3499330;
    value_3 = 0;
    while (1) {
        if ((uint32)result != pointer_2[3] || swap_bytes32(pointer_1[22]) != pointer_2[4] || swap_bytes32(pointer_1[23]) != pointer_2[5] ||
            swap_bytes32(pointer_1[24]) != pointer_2[6])
            goto LABEL_4;
        if (!value_3)
            break;
        if (value_3 == pointer_2[2])
            goto LABEL_13;
    LABEL_4:
        ++value_1;
        pointer_2 += 8;
        if (value_1 == 7)
            return result;
    }
    value_3 = swap_bytes32(*pointer_1);
    value_2 = swap_bytes32(pointer_1[16]);
    if (value_3 != pointer_2[2])
        goto LABEL_4;
LABEL_13:
    if (value_2 != *((uint16 *)pointer_2 + 15))
        goto LABEL_4;
    if (!arg_3) {
        adler32_2 = (void *)adler32(0, 0, 0);
        arg_3 = adler32(adler32_2, (uint32)pointer_1, value_3);
    }
    if (arg_3 != *pointer_2)
        return png_chunk_report(arg_1, "Not recognizing known sRGB profile that has been edited", 0);
    value_5 = arg_2;
    crc32_2 = crc32(0, 0, 0);
    if (crc32(crc32_2, pointer_1, value_3) != pointer_2[1])
        return png_chunk_report(arg_1, "Not recognizing known sRGB profile that has been edited", 0);
    if ((uint32)value_1 >= 5) {
        text = "known incorrect sRGB profile";
        value_4 = 2;
    LABEL_23:
        png_chunk_report(arg_1, text, value_4);
        arg_2 = value_5;
    } else if ((uint64)(value_1 - 4) <= 2) {
        text = "out-of-date sRGB profile with no signature";
        value_4 = 0;
        goto LABEL_23;
    }
    return png_colorspace_set_sRGB(arg_1, arg_2, swap_bytes32(pointer_1[16]), AS(vec_f4, vector_1));
}

// Derives the gray conversion weights from the colour space.
void png_colorspace_set_rgb_coefficients(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    int value_1, value_2, value_3, value_4, value_11;
    Vec128 vector_2, vector_3, vector_4, vector_5;
    uint32 value_5, value_7, value_9, value_10;
    char value_6, value_8;
    double amount_1;

    if (!AT(uint8, arg_1, 873) && (AT(uint8, arg_1, 1154) & 2) != 0) {
        value_1 = AT(uint32, arg_1, 1120);
        if (value_1 < 0)
            goto LABEL_40;
        value_2 = AT(uint32, arg_1, 1132);
        value_3 = AT(uint32, arg_1, 1144);
        value_4 = value_3 + value_2 + value_1;
        if (value_4 <= 0)
            goto LABEL_40;
        if (value_1) {
            vector_1.m128d_f64[0] = (double)value_1 * 32768.0 / (double)value_4 + 0.5;
            vector_2 = v_roundsd(vector_1, vector_1, 9);
            value_5 = (int)vector_2.m128d_f64[0];
            value_6 = *(uint128 *)&PUT_DOWN(v_cmplepd(vector_2, (Vec128)0x41DFFFFFFFC00000uLL)) &
                      *(uint128 *)&PUT_DOWN(v_cmplepd((Vec128)0xC1E0000000000000LL, vector_2));
            if ((value_6 & 1) == 0)
                value_5 = AT(uint32, arg_1, 1120);
            if (value_2 < 0)
            LABEL_40:
                png_error(arg_1, "internal error handling cHRM->XYZ");
        } else {
            value_6 = 1;
            value_5 = 0;
            if (value_2 < 0)
                goto LABEL_40;
        }
        if ((value_6 & 1) == 0 || value_5 > 0x8000)
            goto LABEL_40;
        if (value_2) {
            vector_3.m128d_f64[1] = *((double *)&wide_1 + 1);
            vector_3.m128d_f64[0] = (double)value_2 * 32768.0 / (double)value_4 + 0.5;
            vector_4 = v_roundsd(vector_3, vector_3, 9);
            value_7 = (int)vector_4.m128d_f64[0];
            value_8 = *(uint128 *)&PUT_DOWN(v_cmplepd(vector_4, (Vec128)0x41DFFFFFFFC00000uLL)) &
                      *(uint128 *)&PUT_DOWN(v_cmplepd((Vec128)0xC1E0000000000000LL, vector_4));
            if ((value_8 & 1) == 0)
                value_7 = AT(uint32, arg_1, 1132);
            if (value_3 < 0)
                goto LABEL_40;
        } else {
            value_8 = 1;
            value_7 = 0;
            if (value_3 < 0)
                goto LABEL_40;
        }
        if ((value_8 & 1) == 0 || value_7 > 0x8000)
            goto LABEL_40;
        if (value_3) {
            vector_5.m128d_f64[1] = *((double *)&wide_1 + 1);
            vector_5.m128d_f64[0] = (double)value_3 * 32768.0 / (double)value_4 + 0.5;
            amount_1 = v_roundsd(vector_5, vector_5, 9).m128d_f64[0];
            if (amount_1 > 2147483647.0)
                goto LABEL_40;
            if (amount_1 < -2147483648.0)
                goto LABEL_40;
            value_9 = (int)amount_1;
            if ((uint32)(int)amount_1 > 0x8000)
                goto LABEL_40;
        } else {
            value_9 = 0;
        }
        value_10 = value_9 + value_7 + value_5;
        if (value_10 > 0x8001)
            goto LABEL_40;
        value_11 = -1;
        if (value_10 == 32769 || (value_11 = 1, value_10 <= 0x7FFF)) {
            if (value_7 < value_5 || value_7 < value_9) {
                if (value_5 < value_7 || value_5 < value_9)
                    value_9 += value_11;
                else
                    value_5 += value_11;
            } else {
                value_7 += value_11;
            }
        }
        if (value_7 + value_5 + value_9 != 0x8000)
            png_error(arg_1, "internal error handling cHRM coefficients");
        AT(uint16, arg_1, 874) = value_5;
        AT(uint16, arg_1, 876) = value_7;
    }
}

// Multiplies and divides fixed point numbers with overflow check.
int64 png_muldiv(uint32 *png_reciprocal2_2, int arg_1, int arg_2, int arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;

    result = 0;
    if (arg_3) {
        if (!arg_1 || !arg_2)
            goto LABEL_7;
        result = 0;
        vector_1.m128d_f64[0] = (double)arg_1 * (double)arg_2 / (double)arg_3 + 0.5;
        vector_1.m128d_f64[0] = v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
        if (vector_1.m128d_f64[0] <= 2147483647.0 && vector_1.m128d_f64[0] >= -2147483648.0) {
            LOW32(result) = (int)vector_1.m128d_f64[0];
        LABEL_7:
            *png_reciprocal2_2 = result;
            return 1;
        }
    }
    return result;
}

// Validates the image header fields.
char png_check_IHDR(int64 arg_1, int arg_2, int arg_3, int arg_4, uint32 arg_5, int arg_6) {
    int value_1, value_3, value_5, value_6, value_7;
    bool value_2;
    uint32 value_4;
    char *text;
    char *text_2;

    if (arg_2) {
        value_1 = 0;
        if (arg_2 >= 0) {
            if (AT(uint32, arg_1, 956) >= (uint32)arg_2)
                goto LABEL_4;
        LABEL_10:
            png_warning((void *)arg_1, "Image width exceeds user limit in IHDR");
            value_1 = 1;
            value_2 = arg_3 < 0;
            if (arg_3)
                goto LABEL_5;
        LABEL_11:
            text = "Image height is zero in IHDR";
            goto LABEL_12;
        }
        text_2 = "Invalid image width in IHDR";
    } else {
        text_2 = "Image width is zero in IHDR";
    }
    png_warning((void *)arg_1, text_2);
    value_1 = 1;
    if (AT(uint32, arg_1, 956) < (uint32)arg_2)
        goto LABEL_10;
LABEL_4:
    value_2 = arg_3 < 0;
    if (!arg_3)
        goto LABEL_11;
LABEL_5:
    if (!value_2)
        goto LABEL_13;
    text = "Invalid image height in IHDR";
LABEL_12:
    png_warning((void *)arg_1, text);
    value_1 = 1;
LABEL_13:
    if (AT(uint32, arg_1, 960) < (uint32)arg_3) {
        png_warning((void *)arg_1, "Image height exceeds user limit in IHDR");
        value_1 = 1;
    }
    if ((uint32)arg_4 > 0x10 || (value_3 = 65814, !_bittest(&value_3, arg_4))) {
        png_warning((void *)arg_1, "Invalid bit depth in IHDR");
        value_1 = 1;
    }
    value_4 = arg_5 & 0xFFFFFFFB;
    if (arg_5 > 6 || value_4 == 1) {
        png_warning((void *)arg_1, "Invalid color type in IHDR");
        value_1 = 1;
    }
    if (arg_4 >= 9 && arg_5 == 3 ||
        (LOW8(value_5) = arg_5 == 4, arg_4 <= 7) && (LOW8(value_5) = (value_4 == 2) | value_5, (uint8)value_5)) {
        LOW8(value_5) = png_warning((void *)arg_1, "Invalid color type/bit depth combination in IHDR");
        value_1 = 1;
    }
    if (arg_6 >= 2) {
        LOW8(value_5) = png_warning((void *)arg_1, "Unknown interlace method in IHDR");
        value_1 = 1;
    }
    if (value_6) {
        LOW8(value_5) = png_warning((void *)arg_1, "Unknown compression method in IHDR");
        value_1 = 1;
    }
    if ((AT(uint8, arg_1, 197) & 0x10) != 0 && AT(uint32, arg_1, 888))
        LOW8(value_5) = png_warning((void *)arg_1, "MNG features are not allowed in a PNG datastream");
    if (value_7) {
        if (value_7 != 64 || (AT(uint32, arg_1, 888) & 4) == 0 || value_4 != 2 || (value_5 = AT(uint32, arg_1, 196) & 0x1000) != 0) {
            png_warning((void *)arg_1, "Unknown filter method in IHDR");
            if ((AT(uint8, arg_1, 197) & 0x10) != 0)
                png_warning((void *)arg_1, "Invalid filter method in IHDR");
        LABEL_42:
            png_error(arg_1, "Invalid IHDR data");
        }
    }
    if (value_1)
        goto LABEL_42;
    return value_5;
}

// Parses a floating point number in a text.
int64 png_check_fp_number(int64 arg_1, uint64 arg_2, uint32 *pointer_1, uint64 *pointer_2) {
    uint32 value_1;
    uint64 value_2;
    int value_3;

    value_1 = *pointer_1;
    value_2 = *pointer_2;
    if (*pointer_2 < arg_2) {
        while (2) {
            switch (AT(uint8, arg_1, value_2)) {
            case '+':
                value_3 = 4;
                goto LABEL_6;
            case '-':
                value_3 = 132;
                goto LABEL_6;
            case '.':
                value_3 = 16;
                goto LABEL_6;
            case '0':
                value_3 = 8;
                goto LABEL_6;
            case '1':
            case '2':
            case '3':
            case '4':
            case '5':
            case '6':
            case '7':
            case '8':
            case '9':
                value_3 = 264;
                goto LABEL_6;
            case 'E':
            case 'e':
                value_3 = 32;
            LABEL_6:
                switch ((value_3 & 0x3C) + (value_1 & 3)) {
                case 4u:
                    if ((value_1 & 0x3C) == 0) {
                        value_1 |= value_3;
                        if (arg_2 != ++value_2)
                            continue;
                        value_2 = arg_2;
                    }
                    break;
                default:
                    goto LABEL_15;
                }
                break;
            default:
                goto LABEL_15;
            }
            break;
        }
    }
LABEL_15:
    *pointer_1 = value_1;
    *pointer_2 = value_2;
    return (value_1 >> 3) & 1;
}

// Checks that a whole string is a number.
int64 png_check_fp_string(int64 arg_1, int64 arg_2) {
    int png_check_fp_number_2;
    int64 result, value_1;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    value_1 = 0;
    png_check_fp_number_2 = png_check_fp_number(arg_1, arg_2, buffer_1, &value_1);
    result = 0;
    if (png_check_fp_number_2 && (value_1 == arg_2 || !AT(uint8, arg_1, value_1)))
        return buffer_1[0];
    return result;
}

// Returns the fixed point reciprocal.
int png_reciprocal(int64 arg_1) {
    double amount_1;
    int result;

    amount_1 = v_roundsd((Vec128)AS_UINT64(1.0e10 / (double)(int)arg_1 + 0.5), (Vec128)AS_UINT64(1.0e10 / (double)(int)arg_1 + 0.5), 9)
                   .m128d_f64[0];
    result = (int)amount_1;
    if (amount_1 < -2147483648.0)
        result = 0;
    if (amount_1 > 2147483647.0)
        return 0;
    return result;
}

// Tells whether a gamma value differs enough from one.
int64 png_gamma_significant(int png_reciprocal2_2) {
    return (uint32)(png_reciprocal2_2 - 105001) < 0xFFFFD8EF;
}

// Returns the reciprocal of a product of two gammas.
int png_reciprocal2(int arg_1, int arg_2) {
    uint64 value_1;
    double amount_1;

    if (arg_1 && arg_2 &&
        (*(double *)&value_1 = 1.0e15 / (double)arg_1 / (double)arg_2 + 0.5,
         amount_1 = v_roundsd((Vec128)value_1, (Vec128)value_1, 9).m128d_f64[0], amount_1 <= 2147483647.0) &&
        amount_1 >= -2147483648.0) {
        return (int)amount_1;
    } else {
        return 0;
    }
}

// Applies gamma to an 8 bit value.
int64 png_gamma_8bit_correct(uint32 arg_1, int png_reciprocal2_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;

    result = arg_1;
    if (arg_1 - 1 <= 0xFD) {
        vector_1.m128d_f64[0] = 255.0 * pow((double)(int)arg_1 / 255.0, (double)png_reciprocal2_2 * 0.00001) + 0.5;
        return (uint32)(int)v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
    }
    return result;
}

// Applies gamma to a 16 bit value.
int64 png_gamma_16bit_correct(uint32 arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;

    result = arg_1;
    if (arg_1 - 1 <= 0xFFFD) {
        vector_1.m128d_f64[0] = 65535.0 * pow((double)(int)arg_1 / 65535.0, (double)arg_2 * 0.00001) + 0.5;
        return (uint32)(int)v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
    }
    return result;
}

// Applies gamma at the image's bit depth.
int64 png_gamma_correct(int64 arg_1, int arg_2, int arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;
    uint32 value_1;

    result = (uint32)arg_2;
    value_1 = arg_2 - 1;
    if (AT(uint8, arg_1, 512) == 8) {
        if (value_1 <= 0xFD) {
            vector_1.m128d_f64[0] = 255.0 * pow((double)arg_2 / 255.0, (double)arg_3 * 0.00001) + 0.5;
            LOW32(result) = (int)v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
        }
        return (uint8)result;
    } else if (value_1 <= 0xFFFD) {
        vector_1.m128d_f64[0] = 65535.0 * pow((double)arg_2 / 65535.0, (double)arg_3 * 0.00001) + 0.5;
        return (uint32)(int)v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
    }
    return result;
}

// Frees the gamma tables.
int64 png_destroy_gamma_table(int64 arg_1) {
    int64 value_1, value_3, i, result, value_5, value_7, j, value_9, value_11, k;
    int value_2, value_4, value_6, value_8, value_10, value_12;

    png_free((void *)arg_1, AT(uint64, arg_1, 576));
    AT(uint64, arg_1, 576) = 0;
    value_1 = AT(uint64, arg_1, 584);
    if (value_1) {
        value_2 = AT(uint32, arg_1, 568);
        if (value_2 != -23) {
            value_3 = 1;
            value_4 = 1 << (8 - value_2);
            if (value_4 >= 2)
                value_3 = (uint32)value_4;
            for (i = 0; i != value_3; ++i)
                png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_1, 584) + 8 * i));
            value_1 = AT(uint64, arg_1, 584);
        }
        png_free((void *)arg_1, value_1);
        AT(uint64, arg_1, 584) = 0;
    }
    png_free((void *)arg_1, AT(uint64, arg_1, 592));
    AT(uint64, arg_1, 592) = 0;
    png_free((void *)arg_1, AT(uint64, arg_1, 600));
    AT(uint64, arg_1, 600) = 0;
    value_5 = AT(uint64, arg_1, 608);
    if (value_5) {
        value_6 = AT(uint32, arg_1, 568);
        if (value_6 != -23) {
            value_7 = 1;
            value_8 = 1 << (8 - value_6);
            if (value_8 >= 2)
                value_7 = (uint32)value_8;
            for (j = 0; j != value_7; ++j)
                png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_1, 608) + 8 * j));
            value_5 = AT(uint64, arg_1, 608);
        }
        png_free((void *)arg_1, value_5);
        AT(uint64, arg_1, 608) = 0;
    }
    value_9 = AT(uint64, arg_1, 616);
    if (value_9) {
        value_10 = AT(uint32, arg_1, 568);
        if (value_10 != -23) {
            value_11 = 1;
            value_12 = 1 << (8 - value_10);
            if (value_12 >= 2)
                value_11 = (uint32)value_12;
            for (k = 0; k != value_11; ++k)
                png_free((void *)arg_1, *(uint64 *)(AT(uint64, arg_1, 616) + 8 * k));
            value_9 = AT(uint64, arg_1, 616);
        }
        png_free((void *)arg_1, value_9);
        AT(uint64, arg_1, 616) = 0;
    }
    return result;
}

extern Vec256 ymmword_AEB8A0;

// Builds the gamma tables.
void png_build_gamma_table(int64 arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1, wide_2, wide_3, wide_4;
    int value_1, value_2, value_4, value_5, value_6, value_11, value_12, value_14, value_15, value_16, value_18, value_19, value_23,
        value_29;
    int value_31, value_39, value_42, value_44, value_45;
    uint64 value_3, value_13, value_20, value_40;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13;
    bool value_7;
    char value_8, value_9, value_24;
    uint8 value_10;
    Vec128 vector_2;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7;
    int64 value_17, value_21, value_22, value_25, value_26, value_35, value_37, value_38, value_41, value_43;
    uint32 value_27, value_28, value_32, value_33, value_34, value_36;
    int16 value_30;
    uint128 *png_malloc_2;
    uint128 *png_malloc_3;
    uint128 *png_malloc_4;
    uint128 *png_malloc_5;
    uint64 *png_calloc_2;
    uint128 *png_malloc_6;
    uint128 *png_malloc_7;

    if (AT(uint64, arg_1, 576) || AT(uint64, arg_1, 584)) {
        png_warning((void *)arg_1, "gamma table being rebuilt");
        png_destroy_gamma_table(arg_1);
    }
    if (arg_2 > 8) {
        if ((AT(uint8, arg_1, 511) & 2) != 0) {
            value_5 = AT(uint32, arg_1, 624);
            if (AT(uint8, arg_1, 625) > (uint8)value_5)
                LOW8(value_5) = AT(uint8, arg_1, 625);
            if (AT(uint8, arg_1, 626) > (uint8)value_5)
                LOW8(value_5) = AT(uint8, arg_1, 626);
        } else {
            LOW8(value_5) = AT(uint8, arg_1, 627);
        }
        value_6 = AT(uint32, arg_1, 204);
        value_7 = (uint8)(value_5 - 1) < 0xFu;
        value_8 = 16 - value_5;
        if (!value_7)
            value_8 = 0;
        value_9 = 5;
        if ((uint8)value_8 >= 6u)
            value_9 = value_8;
        if ((value_6 & 0x4000400) == 0)
            value_9 = value_8;
        value_10 = 8;
        if ((uint8)value_9 < 8u)
            value_10 = value_9;
        value_11 = value_10;
        AT(uint32, arg_1, 568) = value_10;
        value_44 = value_10;
        value_12 = AT(uint32, arg_1, 572);
        if ((value_6 & 0x4000400) != 0) {
            if (value_12 <= 0) {
                *(uint64 *)&wide_4 = 0x3FF0000000000000LL;
            } else {
                vector_1.m128d_f64[0] = (double)AT(int, arg_1, 1080) * 0.00001 * (double)value_12 + 0.5;
                vector_2 = (Vec128)v_roundsd(vector_1, vector_1, 9);
                vector_3 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_2));
                *((uint64 *)&wide_3 + 1) = *(uint64 *)&vector_3.m128d_f64[1];
                *(double *)&wide_3 = vector_3.m128d_f64[0] * 0.00001;
                wide_4 = *(uint128 *)&PUT_DOWN(v_cmplesd((Vec128)vector_2, (Vec128)0x41DFFFFFFFC00000uLL)) &
                         *(uint128 *)&PUT_DOWN(v_cmplesd((Vec128)0xC1E0000000000000LL, (Vec128)vector_2)) & wide_3;
            }
            amount_10 = *(double *)&wide_4;
            value_24 = 8 - value_11;
            value_25 = (uint32)(1 << (8 - value_11));
            png_calloc_2 = png_calloc(arg_1, 8 * value_25);
            value_26 = 0;
            AT(uint64, arg_1, 584) = png_calloc_2;
            do
                png_calloc_2[value_26++] = png_malloc(arg_1, 512);
            while (value_25 != value_26);
            value_27 = 0;
            value_28 = 0xFFu >> value_44;
            value_29 = 0;
            do {
                value_45 = value_29;
                value_30 = 257 * value_29;
                vector_6.m128d_f64[1] = *((double *)&wide_2 + 1);
                vector_6.m128d_f64[0] = 65535.0 * pow((double)((uint16)(257 * value_29) + 128) / 65535.0, amount_10) + 0.5;
                value_31 = (int)v_roundsd(vector_6, vector_6, 9).m128d_f64[0];
                value_32 = (((uint16)value_31 << (16 - value_44)) - (uint32)(uint16)value_31 + 0x8000) / 0xFFFF;
                if (value_27 <= value_32) {
                    value_33 = value_32 + 1;
                    do {
                        value_34 = value_27;
                        value_35 = value_27++ >> value_24;
                        *(uint16 *)(png_calloc_2[value_28 & value_34] + 2 * value_35) = value_30;
                    } while (value_33 != value_27);
                    value_27 = value_33;
                }
                value_29 = value_45 + 1;
            } while (value_45 != 254);
            if (value_27 < 256 << value_24) {
                do {
                    value_36 = value_27;
                    value_37 = value_27++ >> value_24;
                    *(uint16 *)(png_calloc_2[value_28 & value_36] + 2 * value_37) = -1;
                } while (256 << value_24 != value_27);
            }
        } else {
            if (value_12 <= 0) {
                value_21 = 100000;
            } else {
                value_19 = AT(uint32, arg_1, 1080);
                if (value_19 &&
                    (*(double *)&value_20 = 1.0e15 / (double)value_19 / (double)value_12 + 0.5,
                     amount_5 = v_roundsd((Vec128)value_20, (Vec128)value_20, 9).m128d_f64[0], amount_5 <= 2147483647.0) &&
                    amount_5 >= -2147483648.0) {
                    value_21 = (uint32)(int)amount_5;
                } else {
                    value_21 = 0;
                }
            }
            png_build_16bit_table((void *)arg_1, arg_1 + 584, value_11, value_21);
        }
        if ((AT(uint32, arg_1, 204) & 0x600080) != 0) {
            *(double *)&value_40 = 1.0e10 / (double)AT(int, arg_1, 1080) + 0.5;
            amount_8 = v_roundsd((Vec128)value_40, (Vec128)value_40, 9).m128d_f64[0];
            value_41 = (uint32)(int)amount_8;
            if (amount_8 < -2147483648.0)
                value_41 = 0;
            if (amount_8 > 2147483647.0)
                value_41 = 0;
            png_build_16bit_table((void *)arg_1, arg_1 + 616, value_44, value_41);
            value_42 = AT(uint32, arg_1, 572);
            if (value_42 <= 0) {
                value_43 = AT(uint32, arg_1, 1080);
            } else {
                amount_9 =
                    v_roundsd((Vec128)AS_UINT64(1.0e10 / (double)value_42 + 0.5), (Vec128)AS_UINT64(1.0e10 / (double)value_42 + 0.5), 9)
                        .m128d_f64[0];
                value_43 = (uint32)(int)amount_9;
                if (amount_9 < -2147483648.0)
                    value_43 = 0;
                if (amount_9 > 2147483647.0)
                    value_43 = 0;
            }
            png_build_16bit_table((void *)arg_1, arg_1 + 608, value_44, value_43);
        }
    } else {
        value_1 = AT(uint32, arg_1, 572);
        if (value_1 <= 0) {
            value_4 = 100000;
        } else {
            value_2 = AT(uint32, arg_1, 1080);
            if (value_2 &&
                (*(double *)&value_3 = 1.0e15 / (double)value_2 / (double)value_1 + 0.5,
                 amount_1 = v_roundsd((Vec128)value_3, (Vec128)value_3, 9).m128d_f64[0], amount_1 <= 2147483647.0) &&
                amount_1 >= -2147483648.0) {
                value_4 = (int)amount_1;
            } else {
                value_4 = 0;
            }
        }
        png_malloc_2 = png_malloc(arg_1, 256);
        png_malloc_3 = png_malloc_2;
        AT(uint64, arg_1, 576) = png_malloc_2;
        if ((uint32)(value_4 - 95000) > 0x2710) {
            amount_4 = (double)value_4 * 0.00001;
            value_17 = 0;
            amount_11 = amount_4;
            do {
                if ((uint32)(value_17 - 1) > 0xFD) {
                    LOW8(value_18) = value_17;
                } else {
                    vector_4.m128d_f64[1] = *((double *)&wide_1 + 1);
                    vector_4.m128d_f64[0] = 255.0 * pow((double)(int)value_17 / 255.0, amount_11) + 0.5;
                    value_18 = (int)v_roundsd(vector_4, vector_4, 9).m128d_f64[0];
                }
                *((uint8 *)png_malloc_3 + value_17++) = value_18;
            } while (value_17 != 256);
        } else {
            *(Vec256 *)png_malloc_2 = block_aed120;
            copy_memory(png_malloc_2 + 2, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmno", 80);
            png_malloc_2[7] = *(uint128 *)&ymmword_AEB8A0.m256_f32[4];
            *((Vec256 *)png_malloc_2 + 4) = block_aecb40;
            *((Vec256 *)png_malloc_2 + 5) = png_block_aea920;
            *((Vec256 *)png_malloc_2 + 6) = png_block_aec360;
            *((Vec256 *)png_malloc_2 + 7) = png_block_aec8e0;
        }
        if ((AT(uint32, arg_1, 204) & 0x600080) != 0) {
            *(double *)&value_13 = 1.0e10 / (double)AT(int, arg_1, 1080) + 0.5;
            amount_2 = v_roundsd((Vec128)value_13, (Vec128)value_13, 9).m128d_f64[0];
            value_14 = (int)amount_2;
            if (amount_2 < -2147483648.0)
                value_14 = 0;
            if (amount_2 > 2147483647.0)
                value_14 = 0;
            png_malloc_4 = png_malloc(arg_1, 256);
            png_malloc_5 = png_malloc_4;
            AT(uint64, arg_1, 600) = png_malloc_4;
            if ((uint32)(value_14 - 95000) > 0x2710) {
                amount_6 = (double)value_14 * 0.00001;
                value_22 = 0;
                amount_12 = amount_6;
                do {
                    if ((uint32)(value_22 - 1) > 0xFD) {
                        LOW8(value_23) = value_22;
                    } else {
                        vector_5.m128d_f64[1] = *((double *)&wide_2 + 1);
                        vector_5.m128d_f64[0] = 255.0 * pow((double)(int)value_22 / 255.0, amount_12) + 0.5;
                        value_23 = (int)v_roundsd(vector_5, vector_5, 9).m128d_f64[0];
                    }
                    *((uint8 *)png_malloc_5 + value_22++) = value_23;
                } while (value_22 != 256);
            } else {
                *(Vec256 *)png_malloc_4 = block_aed120;
                copy_memory(png_malloc_4 + 2, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmno", 80);
                png_malloc_4[7] = *(uint128 *)&ymmword_AEB8A0.m256_f32[4];
                *((Vec256 *)png_malloc_4 + 4) = block_aecb40;
                *((Vec256 *)png_malloc_4 + 5) = png_block_aea920;
                *((Vec256 *)png_malloc_4 + 6) = png_block_aec360;
                *((Vec256 *)png_malloc_4 + 7) = png_block_aec8e0;
            }
            value_15 = AT(uint32, arg_1, 572);
            if (value_15 <= 0) {
                value_16 = AT(uint32, arg_1, 1080);
            } else {
                amount_3 =
                    v_roundsd((Vec128)AS_UINT64(1.0e10 / (double)value_15 + 0.5), (Vec128)AS_UINT64(1.0e10 / (double)value_15 + 0.5), 9)
                        .m128d_f64[0];
                value_16 = (int)amount_3;
                if (amount_3 < -2147483648.0)
                    value_16 = 0;
                if (amount_3 > 2147483647.0)
                    value_16 = 0;
            }
            png_malloc_6 = png_malloc(arg_1, 256);
            png_malloc_7 = png_malloc_6;
            AT(uint64, arg_1, 592) = png_malloc_6;
            if ((uint32)(value_16 - 95000) > 0x2710) {
                amount_7 = (double)value_16 * 0.00001;
                value_38 = 0;
                amount_13 = amount_7;
                do {
                    if ((uint32)(value_38 - 1) > 0xFD) {
                        LOW8(value_39) = value_38;
                    } else {
                        vector_7.m128d_f64[1] = *((double *)&wide_2 + 1);
                        vector_7.m128d_f64[0] = 255.0 * pow((double)(int)value_38 / 255.0, amount_13) + 0.5;
                        value_39 = (int)v_roundsd(vector_7, vector_7, 9).m128d_f64[0];
                    }
                    *((uint8 *)png_malloc_7 + value_38++) = value_39;
                } while (value_38 != 256);
            } else {
                *(Vec256 *)png_malloc_6 = block_aed120;
                copy_memory(png_malloc_6 + 2, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmno", 80);
                png_malloc_6[7] = *(uint128 *)&ymmword_AEB8A0.m256_f32[4];
                *((Vec256 *)png_malloc_6 + 4) = block_aecb40;
                *((Vec256 *)png_malloc_6 + 5) = png_block_aea920;
                *((Vec256 *)png_malloc_6 + 6) = png_block_aec360;
                *((Vec256 *)png_malloc_6 + 7) = png_block_aec8e0;
            }
        }
    }
}

// Builds one 16 bit gamma table.
void png_build_16bit_table(void *pointer_1, int arg_1, int arg_2, int64 arg_3) {
    int value_1, value_2, value_4, value_11, value_12, value_13, value_14, value_15;
    uint32 value_3, value_6, value_9, value_10;
    double amount_1, amount_2;
    int64 value_5, value_7, value_8, value_16, value_17;
    Vec128 vector_1, vector_2, vector_3, vector_32, vector_33, vector_38, vector_41, vector_42, vector_45, vector_46;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    Vec256 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15,
        vector_16, vector_17;
    Vec256 vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28,
        vector_29, vector_30, vector_31;
    Vec256 vector_50;
    Vec256 vector_34, vector_35, vector_37, vector_40;
    Vec128 vector_36, vector_39, vector_43, vector_47, vector_48;
    Vec256 vector_44, vector_49, vector_51;
    uint64 *png_calloc_2;
    char *png_malloc_2;
    char *png_malloc_3;
    uint64 *png_calloc_3;

    value_1 = arg_3;
    value_2 = 8 - arg_2;
    value_3 = ~(-1 << (16 - arg_2));
    value_16 = (uint32)(1 << (8 - arg_2));
    value_4 = 1 << (15 - arg_2);
    png_calloc_2 = png_calloc(pointer_1, 8 * value_16);
    amount_1 = (double)value_1 * 0.00001;
    png_calloc_3 = png_calloc_2;
    value_9 = value_1 - 95000;
    **(uint64 **)&arg_1 = png_calloc_2;
    LOW8(png_calloc_2) = arg_2 == 0;
    value_5 = 0;
    amount_2 = amount_1;
    vector_1.m128i_i32[0] = value_2;
    vector_1.m128i_i32[1] = value_2;
    vector_1.m128i_i32[2] = value_2;
    vector_1.m128i_i32[3] = value_2;
    LOW32(wide_1) = value_2;
    DWORD1(wide_1) = value_2;
    DWORD2(wide_1) = value_2;
    HIGH32(wide_1) = value_2;
    *(double *)vector_2.m128i_i64 = 1.0 / (double)(int)value_3;
    vector_2.m128i_i64[1] = vector_2.m128i_i64[0];
    *(double *)&wide_2 = *(double *)vector_2.m128i_i64;
    *((double *)&wide_2 + 1) = *(double *)vector_2.m128i_i64;
    *(Vec128 *)vector_44.m256_f32 = vector_1;
    *(uint128 *)&vector_44.m256_f32[4] = wide_1;
    *(Vec128 *)vector_51.m256_f32 = vector_2;
    *(uint128 *)&vector_51.m256_f32[4] = wide_2;
    vector_45 = v_pbroadcastb((Vec128)(uint32)png_calloc_2);
    vector_2.m128i_i32[0] = value_4;
    vector_2.m128i_i32[1] = value_4;
    vector_2.m128i_i32[2] = value_4;
    vector_2.m128i_i32[3] = value_4;
    LOW32(wide_2) = value_4;
    DWORD1(wide_2) = value_4;
    DWORD2(wide_2) = value_4;
    HIGH32(wide_2) = value_4;
    *(Vec128 *)vector_49.m256_f32 = vector_2;
    *(uint128 *)&vector_49.m256_f32[4] = wide_2;
    value_6 = mm_movemask_epi8(v_psllw((Vec128)(*(uint128 *)&vector_45 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqd(vector_2, vector_2))), 7));
    value_10 = value_6 >> 15;
    value_15 = (uint8)(value_6 & 2) >> 1;
    vector_50 = v256_pslld(v256_pmovzxwd(v_punpckhbw(vector_45, vector_45)), 31);
    value_14 = (uint8)(value_6 & 4) >> 2;
    value_13 = (uint8)(value_6 & 8) >> 3;
    value_12 = (uint8)(value_6 & 0x20) >> 5;
    value_11 = (uint8)(value_6 & 0x40) >> 6;
    do {
        png_malloc_2 = (char *)png_malloc(pointer_1, 512);
        vector_3.m128i_i32[0] = value_5;
        png_malloc_3 = png_malloc_2;
        value_17 = value_5;
        png_calloc_3[value_5] = png_malloc_2;
        if (value_9 < 0x2711) {
            vector_4 = (Vec256)block_ae9080;
            vector_5 = (Vec256)block_ae7e60;
            vector_6.m256i_i32[0] = value_5;
            vector_6.m256i_i32[1] = value_5;
            vector_6.m256i_i32[2] = value_5;
            vector_6.m256i_i32[3] = value_5;
            vector_6.m256i_i32[4] = value_5;
            vector_6.m256i_i32[5] = value_5;
            vector_6.m256i_i32[6] = value_5;
            vector_6.m256i_i32[7] = value_5;
            value_7 = 0;
            while (1) {
                vector_11 = v256_paddd(v256_psllvd(vector_4, (Vec256)vector_44), vector_6);
                vector_12 = v256_psubd(v256_pslld(vector_11, 16), vector_11);
                wide_3 = *(uint128 *)vector_12.m256i_i8;
                vector_13 = v256_paddd(vector_12, (Vec256)vector_49);
                wide_4 = *(uint128 *)vector_13.m256i_i8;
                if ((value_6 & 1) != 0) {
                    wide_3 = (uint32)wide_4 / value_3;
                    *(uint128 *)vector_12.m256i_i8 = wide_3;
                    vector_12.m256i_i64[2] = 0;
                    vector_12.m256i_i64[3] = 0;
                    if (!(uint8)value_15) {
                    LABEL_8:
                        if (!(uint8)value_14)
                            goto LABEL_9;
                        goto LABEL_21;
                    }
                } else if (!(uint8)value_15) {
                    goto LABEL_8;
                }
                wide_9 = wide_3;
                DWORD1(wide_9) = DWORD1(wide_4) / value_3;
                *(uint128 *)vector_20.m256i_i8 = wide_9;
                vector_20.m256i_i64[2] = 0;
                vector_20.m256i_i64[3] = 0;
                vector_12 = v256_pblendd(vector_12, vector_20, 15);
                wide_3 = *(uint128 *)vector_12.m256i_i8;
                if (!(uint8)value_14) {
                LABEL_9:
                    if (!(uint8)value_13)
                        goto LABEL_11;
                LABEL_10:
                    wide_5 = wide_3;
                    HIGH32(wide_5) = HIGH32(wide_4) / value_3;
                    *(uint128 *)vector_14.m256i_i8 = wide_5;
                    vector_14.m256i_i64[2] = 0;
                    vector_14.m256i_i64[3] = 0;
                    vector_12 = v256_pblendd(vector_12, vector_14, 15);
                    goto LABEL_11;
                }
            LABEL_21:
                wide_10 = wide_3;
                DWORD2(wide_10) = DWORD2(wide_4) / value_3;
                *(uint128 *)vector_21.m256i_i8 = wide_10;
                vector_21.m256i_i64[2] = 0;
                vector_21.m256i_i64[3] = 0;
                vector_12 = v256_pblendd(vector_12, vector_21, 15);
                wide_3 = *(uint128 *)vector_12.m256i_i8;
                if ((uint8)value_13)
                    goto LABEL_10;
            LABEL_11:
                wide_6 = *(uint128 *)&vector_13.m256i_u64[2];
                if ((uint8)(value_6 & 0x10) >> 4) {
                    vector_22.m256i_i32[0] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[1] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[2] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[3] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[4] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[5] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[6] = (uint32)wide_6 / value_3;
                    vector_22.m256i_i32[7] = (uint32)wide_6 / value_3;
                    vector_12 = v256_pblendd(vector_12, vector_22, 16);
                    if (!(uint8)value_12) {
                    LABEL_13:
                        if (!(uint8)value_11)
                            goto LABEL_14;
                        goto LABEL_25;
                    }
                } else if (!(uint8)value_12) {
                    goto LABEL_13;
                }
                vector_23.m256i_i32[0] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[1] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[2] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[3] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[4] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[5] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[6] = DWORD1(wide_6) / value_3;
                vector_23.m256i_i32[7] = DWORD1(wide_6) / value_3;
                vector_12 = v256_pblendd(vector_12, vector_23, 32);
                if (!(uint8)value_11) {
                LABEL_14:
                    if ((value_6 & 0x80u) == 0)
                        goto LABEL_16;
                LABEL_15:
                    vector_15.m256i_i32[0] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[1] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[2] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[3] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[4] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[5] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[6] = HIGH32(wide_6) / value_3;
                    vector_15.m256i_i32[7] = HIGH32(wide_6) / value_3;
                    vector_12 = v256_pblendd(vector_12, vector_15, 128);
                    goto LABEL_16;
                }
            LABEL_25:
                vector_24.m256i_i32[0] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[1] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[2] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[3] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[4] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[5] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[6] = DWORD2(wide_6) / value_3;
                vector_24.m256i_i32[7] = DWORD2(wide_6) / value_3;
                vector_12 = v256_pblendd(vector_12, vector_24, 64);
                if ((value_6 & 0x80u) != 0)
                    goto LABEL_15;
            LABEL_16:
                vector_16 = v256_paddd(v256_psllvd(vector_5, (Vec256)vector_44), vector_6);
                vector_17 = v256_psubd(v256_pslld(vector_16, 16), vector_16);
                wide_7 = *(uint128 *)vector_17.m256i_i8;
                vector_18 = v256_paddd(vector_17, (Vec256)vector_49);
                wide_8 = *(uint128 *)vector_18.m256i_i8;
                if ((value_6 & 0x100) == 0) {
                    if ((value_6 & 0x200) == 0)
                        goto LABEL_29;
                LABEL_28:
                    wide_11 = wide_7;
                    DWORD1(wide_11) = DWORD1(wide_8) / value_3;
                    *(uint128 *)vector_25.m256i_i8 = wide_11;
                    vector_25.m256i_i64[2] = 0;
                    vector_25.m256i_i64[3] = 0;
                    vector_17 = v256_pblendd(vector_17, vector_25, 15);
                    wide_7 = *(uint128 *)vector_17.m256i_i8;
                    goto LABEL_29;
                }
                *(uint128 *)vector_19.m256i_i8 = (uint32)wide_8 / value_3;
                vector_19.m256i_i64[2] = 0;
                vector_19.m256i_i64[3] = 0;
                vector_17 = v256_pblendd(vector_6, vector_19, 1);
                wide_7 = *(uint128 *)vector_17.m256i_i8;
                if ((value_6 & 0x200) != 0)
                    goto LABEL_28;
            LABEL_29:
                if ((value_6 & 0x400) == 0) {
                    if ((value_6 & 0x800) == 0)
                        goto LABEL_32;
                LABEL_31:
                    wide_12 = wide_7;
                    HIGH32(wide_12) = HIGH32(wide_8) / value_3;
                    *(uint128 *)vector_26.m256i_i8 = wide_12;
                    vector_26.m256i_i64[2] = 0;
                    vector_26.m256i_i64[3] = 0;
                    vector_17 = v256_pblendd(vector_17, vector_26, 15);
                    goto LABEL_32;
                }
                wide_14 = wide_7;
                DWORD2(wide_14) = DWORD2(wide_8) / value_3;
                *(uint128 *)vector_27.m256i_i8 = wide_14;
                vector_27.m256i_i64[2] = 0;
                vector_27.m256i_i64[3] = 0;
                vector_17 = v256_pblendd(vector_17, vector_27, 15);
                wide_7 = *(uint128 *)vector_17.m256i_i8;
                if ((value_6 & 0x800) != 0)
                    goto LABEL_31;
            LABEL_32:
                wide_13 = *(uint128 *)&vector_18.m256i_u64[2];
                if ((value_6 & 0x1000) != 0) {
                    vector_28.m256i_i32[0] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[1] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[2] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[3] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[4] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[5] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[6] = (uint32)wide_13 / value_3;
                    vector_28.m256i_i32[7] = (uint32)wide_13 / value_3;
                    vector_17 = v256_pblendd(vector_17, vector_28, 16);
                    if ((value_6 & 0x2000) == 0) {
                    LABEL_34:
                        if ((value_6 & 0x4000) == 0)
                            goto LABEL_35;
                        goto LABEL_41;
                    }
                } else if ((value_6 & 0x2000) == 0) {
                    goto LABEL_34;
                }
                vector_29.m256i_i32[0] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[1] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[2] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[3] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[4] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[5] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[6] = DWORD1(wide_13) / value_3;
                vector_29.m256i_i32[7] = DWORD1(wide_13) / value_3;
                vector_17 = v256_pblendd(vector_17, vector_29, 32);
                if ((value_6 & 0x4000) == 0) {
                LABEL_35:
                    if ((uint8)value_10)
                        goto LABEL_42;
                    goto LABEL_5;
                }
            LABEL_41:
                vector_30.m256i_i32[0] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[1] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[2] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[3] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[4] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[5] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[6] = DWORD2(wide_13) / value_3;
                vector_30.m256i_i32[7] = DWORD2(wide_13) / value_3;
                vector_17 = v256_pblendd(vector_17, vector_30, 64);
                if ((uint8)value_10) {
                LABEL_42:
                    vector_31.m256i_i32[0] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[1] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[2] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[3] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[4] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[5] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[6] = HIGH32(wide_13) / value_3;
                    vector_31.m256i_i32[7] = HIGH32(wide_13) / value_3;
                    vector_17 = v256_pblendd(vector_17, vector_31, 128);
                }
            LABEL_5:
                vector_7 = (Vec256)v256_blendvps((Vec256)vector_12, (Vec256)vector_11, (Vec256)v256_pslld(v256_pmovzxbd(vector_45), 31));
                vector_8 = (Vec256)v256_blendvps((Vec256)vector_17, (Vec256)vector_16, (Vec256)vector_50);
                *(uint128 *)vector_9.m256i_i8 = 0u;
                vector_9.m256i_i64[2] = 0;
                vector_9.m256i_i64[3] = 0;
                vector_10 = v256_packusdw(v256_pblendw(vector_7, vector_9, 170), v256_pblendw(vector_8, vector_9, 170));
                vector_8.m256i_i32[0] = 16;
                vector_8.m256i_i32[1] = 16;
                vector_8.m256i_i32[2] = 16;
                vector_8.m256i_i32[3] = 16;
                vector_8.m256i_i32[4] = 16;
                vector_8.m256i_i32[5] = 16;
                vector_8.m256i_i32[6] = 16;
                vector_8.m256i_i32[7] = 16;
                *(Vec256 *)&png_malloc_2[2 * value_7] = v256_permq(vector_10, 216);
                value_7 += 16;
                vector_4 = v256_paddd(vector_4, vector_8);
                vector_5 = v256_paddd(vector_5, vector_8);
                if (value_7 == 256)
                    goto LABEL_2;
            }
        }
        vector_3.m128i_i32[1] = value_5;
        vector_3.m128i_i32[2] = value_5;
        vector_3.m128i_i32[3] = value_5;
        vector_32 = vector_1;
        value_8 = 0;
        vector_46 = vector_3;
        vector_33 = (Vec128)block_ab6780;
        do {
            vector_42 = vector_33;
            vector_34.m256d_f64[0] = 4.503599627370496e15;
            vector_34.m256d_f64[1] = 4.503599627370496e15;
            vector_34.m256d_f64[2] = 4.503599627370496e15;
            vector_34.m256d_f64[3] = 4.503599627370496e15;
            vector_35 = (Vec256)v256_pmovzxdq(v_paddd(v_psllvd(vector_33, vector_32), vector_46));
            *(uint64 *)&wide_15 = *(uint64 *)&vector_35.m256d_f64[0] | 0x4330000000000000LL;
            *((uint64 *)&wide_15 + 1) = *(uint64 *)&vector_35.m256d_f64[1] | 0x4330000000000000LL;
            *(uint64 *)&wide_16 = *(uint64 *)&vector_35.m256d_f64[2] | 0x4330000000000000LL;
            *((uint64 *)&wide_16 + 1) = *(uint64 *)&vector_35.m256d_f64[3] | 0x4330000000000000LL;
            *(uint128 *)vector_35.m256d_f64 = wide_15;
            *(uint128 *)&vector_35.m256d_f64[2] = wide_16;
            vector_37 = v256_mulpd(v256_subpd(vector_35, vector_34), (Vec256)vector_51);
            vector_36 = *(Vec128 *)vector_37.m256d_f64;
            wide_17 = *(uint128 *)&vector_37.m256d_f64[2];
            vector_36.m128d_f64[0] = pow(vector_37.m256d_f64[0], amount_2);
            vector_48 = vector_36;
            vector_38 = v_permilpd(*(Vec128 *)vector_37.m256d_f64, 1);
            *(double *)vector_38.m128i_i64 = pow(*(double *)vector_38.m128i_i64, amount_2);
            vector_47 = (Vec128)vector_38;
            vector_38.m128i_i64[1] = *((uint64 *)&wide_17 + 1);
            *(double *)vector_38.m128i_i64 = pow(vector_37.m256d_f64[2], amount_2);
            vector_43 = (Vec128)vector_38;
            vector_39 = (Vec128)v_permilpd(*(Vec128 *)&vector_37.m256d_f64[2], 1);
            vector_39.m128d_f64[0] = pow(vector_39.m128d_f64[0], amount_2);
            vector_40.m256d_f64[0] = 65535.0;
            vector_40.m256d_f64[1] = 65535.0;
            vector_40.m256d_f64[2] = 65535.0;
            vector_40.m256d_f64[3] = 65535.0;
            vector_32 = vector_1;
            *(Vec128 *)vector_37.m256d_f64 = v_unpcklpd(vector_48, vector_47);
            *(Vec128 *)&vector_37.m256d_f64[2] = v_unpcklpd(vector_43, vector_39);
            vector_34.m256d_f64[0] = 0.5;
            vector_34.m256d_f64[1] = 0.5;
            vector_34.m256d_f64[2] = 0.5;
            vector_34.m256d_f64[3] = 0.5;
            vector_41 = v256_cvttpd2dq((Vec256)v256_roundpd(v256_fmadd213pd(vector_40, vector_37, vector_34), 9));
            *(uint64 *)&png_malloc_3[2 * value_8] = v_packusdw(vector_41, vector_41).m128i_u64[0];
            vector_41.m128i_i32[0] = 4;
            vector_41.m128i_i32[1] = 4;
            vector_41.m128i_i32[2] = 4;
            vector_41.m128i_i32[3] = 4;
            value_8 += 4;
            vector_33 = v_paddd(vector_42, vector_41);
        } while (value_8 != 256);
    LABEL_2:
        value_5 = value_17 + 1;
    } while (value_17 + 1 != value_16);
}

// Releases a simplified API image.
void png_image_free(int64 **pointer_1) {
    int64 value_1;
    char value_2;
    int128 wide_1, wide_2, wide_3;
    int64 *pointer_2;
    void *pointer_3;
    uint128 buffer_1[2];

    if (pointer_1) {
        pointer_2 = *pointer_1;
        if (*pointer_1) {
            if (!pointer_2[2]) {
                value_1 = *pointer_2;
                if (*pointer_2) {
                    value_2 = *((uint8 *)pointer_2 + 40);
                    if ((value_2 & 2) != 0) {
                        pointer_3 = *(void **)(value_1 + 160);
                        *((uint8 *)pointer_2 + 40) = value_2 & 0xFD;
                        if (pointer_3) {
                            AT(uint64, value_1, 160) = 0;
                            fclose(pointer_3);
                        }
                    }
                    wide_2 = *((uint128 *)pointer_2 + 1);
                    wide_1 = *(uint128 *)pointer_2;
                    wide_3 = *((uint128 *)pointer_2 + 2);
                    buffer_1[0] = wide_1;
                    buffer_1[1] = wide_2;
                    *pointer_1 = (int64 *)buffer_1;
                    png_free(*(void **)&buffer_1[0], pointer_2);
                    if ((BYTE8(wide_3) & 1) != 0)
                        png_destroy_write_struct(buffer_1, (int64)buffer_1 + 8);
                    else
                        png_destroy_read_struct((int64 *)buffer_1, (int64)buffer_1 + 8, 0);
                }
                *pointer_1 = 0;
            }
        }
    }
}

// Stores an error message in the image structure.
int64 png_image_error(int64 arg_1, int64 text) {
    png_safecat((void *)(arg_1 + 36), 64, 0, text);
    AT(uint8, arg_1, 32) |= 2u;
    png_image_free((int64 **)arg_1);
    return 0;
}

// Converts XYZ endpoints to chromaticities.
int64 png_xy_from_XYZ(int *pointer_1, int *pointer_2, vec_f4 vector_1_in, double amount_1, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_23, value_24, value_25, value_26;
    int64 result;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    double amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    bool value_22;

    value_1 = *pointer_2;
    result = 1;
    value_2 = pointer_2[2] + *pointer_2 + pointer_2[1];
    if (value_2) {
        value_3 = 0;
        value_4 = 0;
        if (value_1) {
            vector_1.m128d_f64[0] = (double)value_1 * 100000.0 / (double)value_2 + 0.5;
            vector_1.m128d_f64[0] = v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
            if (vector_1.m128d_f64[0] > 2147483647.0 || vector_1.m128d_f64[0] < -2147483648.0)
                return result;
            value_4 = (int)vector_1.m128d_f64[0];
        }
        *pointer_1 = value_4;
        value_5 = pointer_2[1];
        if (value_5) {
            *(uint64 *)&vector_3.m128d_f64[1] = vector_2.m128_u64[1];
            vector_3.m128d_f64[0] = (double)value_5 * 100000.0 / (double)value_2 + 0.5;
            amount_2 = v_roundsd(vector_3, vector_3, 9).m128d_f64[0];
            if (amount_2 > 2147483647.0 || amount_2 < -2147483648.0)
                return result;
            value_3 = (int)amount_2;
        }
        pointer_1[1] = value_3;
        value_6 = pointer_2[3];
        value_7 = pointer_2[5] + value_6 + pointer_2[4];
        if (!value_7)
            return result;
        value_8 = *pointer_2;
        value_9 = pointer_2[1];
        value_10 = 0;
        value_11 = 0;
        if (value_6) {
            *(uint64 *)&vector_4.m128d_f64[1] = vector_2.m128_u64[1];
            vector_4.m128d_f64[0] = (double)value_6 * 100000.0 / (double)value_7 + 0.5;
            amount_3 = v_roundsd(vector_4, vector_4, 9).m128d_f64[0];
            if (amount_3 > 2147483647.0 || amount_3 < -2147483648.0)
                return result;
            value_11 = (int)amount_3;
        }
        pointer_1[2] = value_11;
        value_12 = pointer_2[4];
        if (value_12) {
            *(uint64 *)&vector_5.m128d_f64[1] = vector_2.m128_u64[1];
            vector_5.m128d_f64[0] = (double)value_12 * 100000.0 / (double)value_7 + 0.5;
            amount_4 = v_roundsd(vector_5, vector_5, 9).m128d_f64[0];
            if (amount_4 > 2147483647.0 || amount_4 < -2147483648.0)
                return result;
            value_10 = (int)amount_4;
        }
        pointer_1[3] = value_10;
        value_13 = pointer_2[6];
        value_14 = pointer_2[8] + value_13 + pointer_2[7];
        if (!value_14)
            return result;
        value_15 = pointer_2[3] + value_8;
        value_16 = pointer_2[4] + value_9;
        value_17 = 0;
        value_18 = 0;
        if (value_13) {
            *(uint64 *)&vector_6.m128d_f64[1] = vector_2.m128_u64[1];
            vector_6.m128d_f64[0] = (double)value_13 * 100000.0 / (double)value_14 + 0.5;
            amount_5 = v_roundsd(vector_6, vector_6, 9).m128d_f64[0];
            if (amount_5 > 2147483647.0 || amount_5 < -2147483648.0)
                return result;
            value_18 = (int)amount_5;
        }
        pointer_1[4] = value_18;
        value_19 = pointer_2[7];
        if (value_19) {
            *(uint64 *)&vector_7.m128d_f64[1] = vector_2.m128_u64[1];
            vector_7.m128d_f64[0] = (double)value_19 * 100000.0 / (double)value_14 + 0.5;
            amount_6 = v_roundsd(vector_7, vector_7, 9).m128d_f64[0];
            if (amount_6 > 2147483647.0 || amount_6 < -2147483648.0)
                return result;
            value_17 = (int)amount_6;
        }
        pointer_1[5] = value_17;
        value_20 = value_14 + value_2 + value_7;
        if (!value_20)
            return result;
        value_21 = 0;
        value_22 = pointer_2[6] + value_15 == 0;
        value_23 = pointer_2[6] + value_15;
        value_24 = pointer_2[7];
        value_25 = 0;
        if (!value_22) {
            *(uint64 *)&vector_8.m128d_f64[1] = vector_2.m128_u64[1];
            vector_8.m128d_f64[0] = (double)value_23 * 100000.0 / (double)value_20 + 0.5;
            amount_7 = v_roundsd(vector_8, vector_8, 9).m128d_f64[0];
            if (amount_7 > 2147483647.0 || amount_7 < -2147483648.0)
                return result;
            value_25 = (int)amount_7;
        }
        value_22 = value_24 + value_16 == 0;
        value_26 = value_24 + value_16;
        pointer_1[6] = value_25;
        if (value_22) {
        LABEL_37:
            result = 0;
            pointer_1[7] = value_21;
            return result;
        }
        *(uint64 *)&vector_9.m128d_f64[1] = vector_2.m128_u64[1];
        vector_9.m128d_f64[0] = (double)value_26 * 100000.0 / (double)value_20 + 0.5;
        amount_8 = v_roundsd(vector_9, vector_9, 9).m128d_f64[0];
        if (amount_8 <= 2147483647.0 && amount_8 >= -2147483648.0) {
            value_21 = (int)amount_8;
            goto LABEL_37;
        }
    }
    return result;
}

// ============================================================================
//  Errors And Warnings
// ============================================================================

// Calls the error handler and does not return.
void __noreturn png_error(int64 arg_1, int64 text) {
    void (*value_1)(void);

    if (arg_1) {
        value_1 = *(void (**)(void))(arg_1 + 120);
        if (value_1)
            value_1();
    }
    png_default_error((void *)arg_1, text);
}

// Prints a libpng error and jumps out.
void __noreturn png_default_error(void *pointer_1, int64 arg_1) {
    char *text;

    text = "undefined";
    if (arg_1)
        text = (char *)arg_1;
    fprintf(__stderrp, "libpng error: %s", text);
    fputc(10, __stderrp);
    png_longjmp(pointer_1);
}

// Appends a string to a bounded buffer.
uint64 png_safecat(void *pointer_1, int64 arg_1, int64 png_safecat_2, int64 text) {
    uint64 result, value_2;
    char value_1;
    char *text_1;

    result = png_safecat_2;
    if (pointer_1 && png_safecat_2 < (uint64)arg_1) {
        if (text) {
            value_1 = *(uint8 *)text;
            if (*(uint8 *)text) {
                value_2 = arg_1 - 1;
                if (value_2 > result) {
                    text_1 = (char *)(text + 1);
                    do {
                        *((uint8 *)pointer_1 + result++) = value_1;
                        value_1 = *text_1;
                        if (!*text_1)
                            break;
                        ++text_1;
                    } while (result < value_2);
                }
            }
        }
        *((uint8 *)pointer_1 + result) = 0;
    }
    return result;
}

// Writes a number into a buffer from the end.
uint64 png_format_number(uint64 arg_1, int64 arg_2, int arg_3, uint64 arg_4) {
    uint64 result;
    int value_1; // ecx OVERLAPPED
    int value_2;
    int value_3;
    int value_4;
    int value_5;
    char value_6;
    uint64 value_7;

    *(uint8 *)(arg_2 - 1) = 0;
    result = arg_2 - 1;
    if (arg_2 - 1 > arg_1) {
        value_1 = arg_3;
        value_2 = 1;
        value_3 = 0;
        value_4 = 0;
        value_5 = arg_3 - 1;
        while (2) {
            if (arg_4 || value_4 < value_2) {
                switch (value_5) {
                case 0:
                    goto LABEL_10;
                case 1:
                    value_2 = 2;
                LABEL_10:
                    ++value_4;
                    *(uint128 *)(&value_1 - 2) = arg_4;
                    *(uint8 *)--result = a0123456789abcd_1[arg_4 % 0xA];
                    arg_4 /= 0xAu;
                    goto LABEL_5;
                case 2:
                    goto LABEL_4;
                case 3:
                    value_2 = 2;
                LABEL_4:
                    value_6 = arg_4;
                    arg_4 >>= 4;
                    ++value_4;
                    *(uint8 *)--result = a0123456789abcd_1[value_6 & 0xF];
                    goto LABEL_5;
                case 4:
                    value_7 = arg_4 % 0xA;
                    if (value_3 || (value_3 = 0, value_7)) {
                        value_3 = 1;
                        *(uint8 *)--result = a0123456789abcd_1[value_7];
                    }
                    value_2 = 5;
                    *(uint128 *)(&value_1 - 2) = arg_4;
                    arg_4 /= 0xAu;
                    goto LABEL_16;
                default:
                    arg_4 = 0;
                LABEL_16:
                    ++value_4;
                    if (value_1 == 5 && value_4 == 5 && result > arg_1) {
                        if (value_3) {
                            *(uint8 *)--result = 46;
                            value_4 = 5;
                        } else {
                            value_3 = 0;
                            value_4 = 5;
                            if (!arg_4) {
                                *(uint8 *)--result = 48;
                                value_3 = 0;
                                arg_4 = 0;
                            }
                        }
                    }
                LABEL_5:
                    if (result > arg_1)
                        continue;
                    return result;
                }
            }
            break;
        }
    }
    return result;
}

// Reports a warning.
int png_warning(void *pointer_1, int64 text) {
    uint32 value_1;
    int64 (*value_2)(void *, int64);

    value_1 = 0;
    if (pointer_1) {
        if (*(uint8 *)text == 35) {
            value_1 = 1;
            if (AT(uint8, text, 1) != 32) {
                value_1 = 2;
                if (AT(uint8, text, 2) != 32) {
                    value_1 = 3;
                    if (AT(uint8, text, 3) != 32) {
                        value_1 = 4;
                        if (AT(uint8, text, 4) != 32) {
                            value_1 = 5;
                            if (AT(uint8, text, 5) != 32) {
                                value_1 = 6;
                                if (AT(uint8, text, 6) != 32) {
                                    value_1 = 7;
                                    if (AT(uint8, text, 7) != 32) {
                                        value_1 = 8;
                                        if (AT(uint8, text, 8) != 32) {
                                            value_1 = 9;
                                            if (AT(uint8, text, 9) != 32) {
                                                value_1 = 10;
                                                if (AT(uint8, text, 10) != 32) {
                                                    value_1 = 11;
                                                    if (AT(uint8, text, 11) != 32) {
                                                        value_1 = 12;
                                                        if (AT(uint8, text, 12) != 32) {
                                                            value_1 = 13;
                                                            if (AT(uint8, text, 13) != 32)
                                                                value_1 = (AT(uint8, text, 14) == 32) ^ 0xF;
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
        value_2 = (int64 (*)(void *, int64)) * ((uint64 *)pointer_1 + 16);
        if (value_2)
            return value_2(pointer_1, value_1 + text);
    }
    fprintf(__stderrp, "libpng warning: %s", (char *)(value_1 + text));
    return fputc(10, __stderrp);
}

// Warns or fails depending on the error settings.
int64 png_benign_error(int64 arg_1, int64 text) {
    Vec128 vector_1;
    int64 result;
    uint8 buffer_1[240];

    vector_1 = v_pcmpeqd((Vec128)(AT(uint64, arg_1, 196) & (uint128)png_block_ab6c20), (Vec128)0);
    if ((vector_1.m128i_i8[4] & 1) != 0) {
        if ((vector_1.m128i_i8[0] & 1) != 0 || !AT(uint32, arg_1, 432))
            png_error(arg_1, text);
        png_chunk_error(arg_1, text);
    }
    if ((vector_1.m128i_i8[0] & 1) != 0 || !AT(uint32, arg_1, 432)) {
        LOW32(result) = png_warning((void *)arg_1, text);
    } else {
        png_format_buffer((void *)arg_1, buffer_1, text);
        LOW32(result) = png_warning((void *)arg_1, buffer_1);
    }
    return result;
}

// Warns with the chunk name in front.
int png_chunk_warning(void *pointer_1, int64 text) {
    uint8 buffer_1[240];

    if (pointer_1) {
        png_format_buffer(pointer_1, buffer_1, text);
        return png_warning(pointer_1, buffer_1);
    } else {
        fprintf(__stderrp, "libpng warning: %s", (char *)text);
        return fputc(10, __stderrp);
    }
}

// Fails with the chunk name in front.
void __noreturn png_chunk_error(int64 arg_1, int64 text) {
    uint8 buffer_1[240];

    if (!arg_1)
        png_error(0, text);
    png_format_buffer((void *)arg_1, buffer_1, text);
    png_error(arg_1, buffer_1);
}

// Reports an application warning.
int64 png_app_warning(int64 arg_1, int64 text) {
    int64 result;

    if ((AT(uint8, arg_1, 202) & 0x20) == 0)
        png_error(arg_1, text);
    LOW32(result) = png_warning((void *)arg_1, text);
    return result;
}

// Reports an application error.
int64 png_app_error(int64 arg_1, int64 text) {
    int64 result;

    if ((AT(uint8, arg_1, 202) & 0x40) == 0)
        png_error(arg_1, text);
    LOW32(result) = png_warning((void *)arg_1, text);
    return result;
}

// Puts the chunk name before a message.
int64 png_format_buffer(void *pointer_1, int64 text, int64 text_2) {
    uint32 value_1, value_2, value_3, value_5, value_8;
    int64 value_4, value_6, value_7, value_9, value_10, result, value_11, value_12, value_13;
    char value_14;
    uint16 *pointer_2;

    value_1 = *((uint32 *)pointer_1 + 108);
    value_2 = HIGH8(value_1);
    if (HIGH8(value_1) - 123 < 0xFFFFFFC6 || value_2 - 91 <= 5) {
        AT(uint8, text, 1) = png_data_ab5f80[value_1 >> 28];
        LOW8(value_2) = 91;
        AT(uint8, text, 2) = png_data_ab5f80[HIGH8(value_1) & 0xF];
        AT(uint8, text, 3) = 93;
        value_3 = 4;
    } else {
        value_3 = 1;
    }
    *(uint8 *)text = value_2;
    if ((uint32)BYTE2(value_1) - 123 < 0xFFFFFFC6 || (uint32)BYTE2(value_1) - 91 < 6) {
        value_6 = value_3;
        value_5 = value_3 + 4;
        AT(uint8, text, value_6) = 91;
        *(uint8 *)(text + value_6 + 1) = png_data_ab5f80[(value_1 >> 20) & 0xF];
        *(uint8 *)(text + value_6 + 2) = png_data_ab5f80[HIGH16(value_1) & 0xF];
        *(uint8 *)(text + value_6 + 3) = 93;
    } else {
        value_4 = value_3;
        value_5 = value_3 + 1;
        AT(uint8, text, value_4) = BYTE2(value_1);
    }
    if ((uint32)BYTE1(value_1) - 123 < 0xFFFFFFC6 || (uint32)BYTE1(value_1) - 91 < 6) {
        value_9 = value_5;
        value_8 = value_5 + 4;
        AT(uint8, text, value_9) = 91;
        *(uint8 *)(text + value_9 + 1) = png_data_ab5f80[(uint16)value_1 >> 12];
        *(uint8 *)(text + value_9 + 2) = png_data_ab5f80[(value_1 >> 8) & 0xF];
        *(uint8 *)(text + value_9 + 3) = 93;
    } else {
        value_7 = value_5;
        value_8 = value_5 + 1;
        AT(uint8, text, value_7) = BYTE1(value_1);
    }
    if ((uint32)(uint8)value_1 - 123 < 0xFFFFFFC6 || (uint32)(uint8)value_1 - 91 < 6) {
        value_11 = value_8;
        result = value_8 + 4;
        AT(uint8, text, value_11) = 91;
        *(uint8 *)(text + value_11 + 1) = png_data_ab5f80[(uint8)value_1 >> 4];
        *(uint8 *)(text + value_11 + 2) = png_data_ab5f80[value_1 & 0xF];
        *(uint8 *)(text + value_11 + 3) = 93;
    } else {
        value_10 = value_8;
        result = value_8 + 1;
        AT(uint8, text, value_10) = value_1;
    }
    pointer_2 = (uint16 *)(text + (uint32)result);
    if (text_2) {
        *pointer_2 = 8250;
        value_12 = (uint32)result + 2LL;
        LOW32(result) = result + 197;
        value_13 = 0;
        while (1) {
            value_14 = AT(uint8, text_2, value_13);
            if (!value_14)
                break;
            AT(uint8, text, value_12) = value_14;
            ++value_13;
            ++value_12;
            if (value_13 == 195)
                goto LABEL_23;
        }
        LOW32(result) = value_12;
    LABEL_23:
        result = (int)result;
        pointer_2 = (uint16 *)((int)result + text);
    }
    *(uint8 *)pointer_2 = 0;
    return result;
}

// Reports a tolerable chunk error.
int64 png_chunk_benign_error(int64 arg_1, int64 text) {
    int64 result;
    uint8 buffer_1[240];

    if ((AT(uint8, arg_1, 202) & 0x10) == 0)
        png_chunk_error(arg_1, text);
    png_format_buffer((void *)arg_1, buffer_1, text);
    LOW32(result) = png_warning((void *)arg_1, buffer_1);
    return result;
}

// Reports a chunk problem by severity.
int64 png_chunk_report(int64 arg_1, int64 text, int arg_2) {
    int value_1;
    int64 result, text_2;
    void *pointer_1;
    uint8 buffer_1[240];

    if (AT(char, arg_1, 197) >= 0) {
        value_1 = AT(uint32, arg_1, 200);
        if (arg_2 <= 0) {
            if ((value_1 & 0x200000) != 0)
                goto LABEL_4;
        } else if ((value_1 & 0x400000) != 0) {
        LABEL_4:
            LOW32(result) = png_warning((void *)arg_1, text);
            return result;
        }
        png_error(arg_1, text);
    }
    if (arg_2 > 1) {
        text_2 = text;
        if ((AT(uint8, arg_1, 202) & 0x10) == 0)
            png_chunk_error(arg_1, text);
        pointer_1 = (void *)arg_1;
    } else {
        pointer_1 = (void *)arg_1;
        text_2 = text;
    }
    png_format_buffer((void *)arg_1, buffer_1, text_2);
    LOW32(result) = png_warning(pointer_1, buffer_1);
    return result;
}

// Frees the jump buffer of the structure.
void png_free_jmpbuf(uint64 *pointer_1) {
    uint64 *pointer_2;
    uint8 buffer_1[136];

    if (pointer_1) {
        pointer_2 = (uint64 *)pointer_1[13];
        if (pointer_2 && pointer_2 != pointer_1 && pointer_1[14] && !setjmp(buffer_1)) {
            pointer_1[13] = buffer_1;
            pointer_1[14] = 0;
            pointer_1[12] = 0x56C5430LL;
            png_free(pointer_1, pointer_2);
        }
        pointer_1[14] = 0;
        *((uint128 *)pointer_1 + 6) = 0u;
    }
}

// Jumps back to the saved point.
void __noreturn png_longjmp(int64 arg_1) {
    void (*value_1)(void);

    if (arg_1) {
        value_1 = *(void (**)(void))(arg_1 + 96);
        if (value_1) {
            if (AT(uint64, arg_1, 104))
                value_1();
        }
    }
    abort();
}

// Sets the error and warning handlers.
void png_set_error_fn(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    if (pointer_1) {
        pointer_1[17] = arg_1;
        pointer_1[15] = arg_2;
        pointer_1[16] = arg_3;
    }
}

// Stores the error in the image structure and jumps out.
void __noreturn png_safe_error(void *pointer_1, int64 arg_1) {
    char value_1, value_4;
    uint64 value_2, value_7;
    int64 value_3, value_5, value_6;
    char *text_1;
    void *pointer_2;

    text_1 = (char *)*((uint64 *)pointer_1 + 17);
    if (text_1) {
        if (arg_1 && (value_1 = *(uint8 *)arg_1) != 0) {
            value_7 = 0;
            do {
                value_2 = value_7 + 1;
                text_1[value_7 + 36] = value_1;
                if (value_7 > 0x3D)
                    break;
                value_1 = *(uint8 *)(arg_1 + value_7++ + 1);
            } while (value_1);
        } else {
            value_2 = 0;
        }
        text_1[value_2 + 36] = 0;
        text_1[32] |= 2u;
        if (*(uint64 *)text_1) {
            pointer_2 = *(void **)(*(uint64 *)text_1 + 16LL);
            if (pointer_2)
                longjmp(pointer_2, 1);
        }
        strcpy(text_1 + 36, "bad longjmp: ");
        value_3 = 13;
        if (arg_1) {
            value_4 = *(uint8 *)arg_1;
            if (*(uint8 *)arg_1) {
                value_5 = 0;
                do {
                    value_6 = value_5 + 1;
                    text_1[value_5 + 49] = value_4;
                    if ((uint64)(value_5 + 13) > 0x3D)
                        break;
                    value_4 = *(uint8 *)(arg_1 + value_5++ + 1);
                } while (value_4);
                value_3 = value_6 + 13;
            }
        }
        text_1[value_3 + 36] = 0;
    }
    abort();
}

// Stores a warning in the image structure.
int64 png_safe_warning(void *pointer_1, int64 arg_1) {
    int64 result;
    char value_1;
    uint64 value_2, value_3;

    result = *((uint64 *)pointer_1 + 17);
    if (!AT(uint32, result, 32)) {
        if (arg_1 && (value_1 = *(uint8 *)arg_1) != 0) {
            value_2 = 0;
            do {
                value_3 = value_2 + 1;
                *(uint8 *)(result + value_2 + 36) = value_1;
                if (value_2 > 0x3D)
                    break;
                value_1 = *(uint8 *)(arg_1 + value_2++ + 1);
            } while (value_1);
        } else {
            value_3 = 0;
        }
        *(uint8 *)(result + value_3 + 36) = 0;
        AT(uint8, result, 32) |= 1u;
    }
    return result;
}

// Runs a function protected by a jump buffer.
int64 png_safe_execute(int64 **pointer_1, int64 (*pointer_2)(int64), int64 arg_1) {
    int64 value_1, result;
    int value_2;
    int64 *pointer_3;
    uint8 buffer_1[144];

    value_1 = (*pointer_1)[2];
    value_2 = setjmp(buffer_1);
    pointer_3 = *pointer_1;
    if (value_2) {
        pointer_3[2] = value_1;
        png_image_free(pointer_1);
        return 0;
    } else {
        pointer_3[2] = (int64)buffer_1;
        result = pointer_2(arg_1);
        (*pointer_1)[2] = value_1;
    }
    return result;
}

// Frees the main PNG structure.
void png_destroy_png_struct(void *ptr_) {
    uint64 buffer_1[147];

    if (ptr_) {
        memcpy(buffer_1, ptr_, 0x488u);
        memset(ptr_, 0, 0x488u);
        if (buffer_1[114])
            ((void (*)(uint64 *, void *))buffer_1[114])(buffer_1, ptr_);
        else
            free_thunk(ptr_);
        png_free_jmpbuf(buffer_1);
    }
}

// Frees memory through the user's function or free.
void png_free(void *pointer_1, int64 arg_1) {
    void (*value_1)(void);

    if (pointer_1 && arg_1) {
        value_1 = (void (*)(void)) * ((uint64 *)pointer_1 + 114);
        if (value_1)
            value_1();
        else
            free_thunk((void *)arg_1);
    }
}

// Allocates cleared memory or fails.
void *png_calloc(int64 arg_1, int64 arg_2) {
    int64 (*value_1)(int64, int64);
    void *pointer_1;
    void *value_2;

    if (!arg_1)
        return 0;
    if (!arg_2 || ((value_1 = *(int64(**)(int64, int64))(arg_1 + 904)) == 0 ? (pointer_1 = (void *)malloc_thunk(arg_2))
                                                                            : (pointer_1 = (void *)value_1(arg_1, arg_2)),
                   (value_2 = pointer_1) == 0))
        png_error(arg_1, "Out of memory");
    memset(pointer_1, 0, arg_2);
    return value_2;
}

// Allocates memory or fails.
void *png_malloc(int64 arg_1, int64 arg_2) {
    int64 (*value_1)(int64);
    void *result;

    if (!arg_1)
        return 0;
    if (!arg_2)
        goto LABEL_9;
    value_1 = *(int64(**)(int64))(arg_1 + 904);
    if (value_1) {
        result = (void *)value_1(arg_1);
        if (!result)
        LABEL_9:
            png_error(arg_1, "Out of memory");
    } else {
        result = (void *)malloc_thunk(arg_2);
        if (!result)
            goto LABEL_9;
    }
    return result;
}

// Allocates through the user's function or malloc.
void *png_malloc_base(int64 arg_1, int64 arg_2) {
    int64 (*value_1)(void);

    if (!arg_2)
        return 0;
    if (arg_1) {
        value_1 = *(int64(**)(void))(arg_1 + 904);
        if (value_1)
            return (void *)value_1();
    }
    return (void *)malloc_thunk(arg_2);
}

// Allocates an array with overflow check.
void *png_malloc_array(int64 arg_1, uint32 arg_2, uint64 arg_3) {
    uint128 wide_1;
    uint64 value_1;

    if ((int)arg_2 <= 0 || !arg_3)
        png_error(arg_1, "internal error: array alloc");
    wide_1 = arg_2 * (uint128)arg_3;
    if (!is_mul_ok(arg_2, arg_3))
        return 0;
    value_1 = arg_3 * arg_2;
    if (!value_1)
        return 0;
    if (arg_1) {
        *(uint64 *)&wide_1 = AT(uint64, arg_1, 904);
        if ((uint64)wide_1)
            return (void *)((int64 (*)(int64, uint64, uint64))wide_1)(arg_1, value_1, *((uint64 *)&wide_1 + 1));
    }
    return (void *)malloc_thunk(value_1);
}

// Grows an array into a new block.
char *png_realloc_array(void *pointer_1, int arg_1, uint32 arg_2, uint64 arg_3, int64 arg_4) {
    uint32 value_1;
    uint128 wide_1;
    int64 value_2;
    uint64 value_3;
    char *malloc_thunk_2;
    char *malloc_thunk_3;

    if ((arg_2 & 0x80000000) != 0 || (value_1 = arg_3, (int)arg_3 <= 0) || !arg_4 || !*(uint64 *)&arg_1 && arg_2)
        png_error(pointer_1, "internal error: array realloc");
    if ((arg_2 ^ 0x7FFFFFFF) < (uint32)arg_3)
        return 0;
    wide_1 = ((uint32)arg_3 + arg_2) * (uint128)(uint64)arg_4;
    if (!is_mul_ok((uint32)arg_3 + arg_2, arg_4) || !(arg_4 * ((uint32)arg_3 + arg_2)))
        return 0;
    if (pointer_1 && (*(uint64 *)&wide_1 = *((uint64 *)pointer_1 + 113), wide_1)) {
        malloc_thunk_2 =
            (char *)((int64 (*)(void *, int64, uint64))wide_1)(pointer_1, arg_4 * ((uint32)arg_3 + arg_2), *((uint64 *)&wide_1 + 1));
        if (!malloc_thunk_2)
            return 0;
    } else {
        malloc_thunk_2 = (char *)malloc_thunk(arg_4 * ((uint32)arg_3 + arg_2));
        if (!malloc_thunk_2)
            return 0;
    }
    value_2 = arg_4;
    malloc_thunk_3 = malloc_thunk_2;
    if (arg_2) {
        value_3 = arg_4 * arg_2;
        memcpy(malloc_thunk_2, *(void **)&arg_1, value_3);
        malloc_thunk_2 = malloc_thunk_3;
        value_2 = arg_4;
    } else {
        value_3 = 0;
    }
    memset(&malloc_thunk_2[value_3], 0, value_2 * value_1);
    return malloc_thunk_3;
}

// Allocates memory and only warns on failure.
void *png_malloc_warn(int64 arg_1, int64 arg_2) {
    int64 (*value_1)(int64);
    void *result;

    if (!arg_1)
        return 0;
    if (!arg_2 ||
        ((value_1 = *(int64(**)(int64))(arg_1 + 904)) == 0 ? (result = (void *)malloc_thunk(arg_2)) : (result = (void *)value_1(arg_1)),
         !result)) {
        png_warning((void *)arg_1, "Out of memory");
        return 0;
    }
    return result;
}

// Sets the memory functions.
void png_set_mem_fn(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    if (pointer_1) {
        pointer_1[112] = arg_1;
        pointer_1[113] = arg_2;
        pointer_1[114] = arg_3;
    }
}

// ============================================================================
//  Reading Images
// ============================================================================

// Reads all chunks before the image data. Careful: this C does not know where the original gets xmm0_8 from; the
// ELF uses the exact code.
int64 png_read_info(int64 arg_1, int64 arg_2) {
    int64 result;
    double amount_1;
    uint32 chunk_header, current_chunk_header, current_chunk_header_2;
    int i, value_1, value_2, png_chunk_unknown_handling_2;
    char *text;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!arg_1 || !arg_2)
        return result;
    png_read_sig(arg_1, arg_2);
    chunk_header = png_read_chunk_header(arg_1);
    for (i = AT(uint32, arg_1, 432); i != 1229209940; i = AT(uint32, arg_1, 432)) {
        value_2 = AT(uint32, arg_1, 196);
        if ((value_2 & 4) != 0)
            AT(uint32, arg_1, 196) = value_2 | 0x2008;
        if (i == 1229278788) {
            png_handle_IEND(arg_1, arg_2, chunk_header);
        } else if (i == 1229472850) {
            png_handle_IHDR(arg_1, arg_2, chunk_header);
        } else {
            current_chunk_header_2 = chunk_header;
            png_chunk_unknown_handling_2 = png_chunk_unknown_handling(arg_1, (uint32)i);
            if (png_chunk_unknown_handling_2) {
                png_handle_unknown(arg_1, arg_2, current_chunk_header_2, png_chunk_unknown_handling_2, amount_1);
                if (i == 1347179589)
                    AT(uint8, arg_1, 196) |= 2u;
                goto LABEL_15;
            }
            if (i <= 1883455819) {
                if (i <= 1732332864) {
                    if (i > 1665684044) {
                        if (i == 1665684045) {
                            png_handle_cHRM(arg_1, arg_2, current_chunk_header_2);
                        } else {
                            if (i != 1700284774)
                                goto LABEL_69;
                            png_handle_eXIf(arg_1, arg_2, current_chunk_header_2);
                        }
                    } else if (i == 1347179589) {
                        png_handle_PLTE(arg_1, arg_2, current_chunk_header_2);
                    } else {
                        if (i != 1649100612)
                            goto LABEL_69;
                        png_handle_bKGD(arg_1, arg_2, current_chunk_header_2);
                    }
                } else if (i <= 1766015823) {
                    if (i == 1732332865) {
                        png_handle_gAMA(arg_1, arg_2, current_chunk_header_2);
                    } else {
                        if (i != 1749635924)
                            goto LABEL_69;
                        png_handle_hIST(arg_1, arg_2, current_chunk_header_2);
                    }
                } else {
                    switch (i) {
                    case 1766015824:
                        png_handle_iCCP(arg_1, arg_2, current_chunk_header_2);
                        break;
                    case 1767135348:
                        png_handle_iTXt(arg_1, arg_2, current_chunk_header_2);
                        break;
                    case 1866876531:
                        png_handle_oFFs(arg_1, arg_2, current_chunk_header_2);
                        break;
                    default:
                        goto LABEL_69;
                    }
                }
            } else if (i > 1934772033) {
                if (i <= 1950960964) {
                    if (i == 1934772034) {
                        png_handle_sRGB(arg_1, arg_2, current_chunk_header_2);
                    } else {
                        if (i != 1950701684) {
                        LABEL_69:
                            png_handle_unknown(arg_1, arg_2, current_chunk_header_2, 0, amount_1);
                            goto LABEL_15;
                        }
                        png_handle_tEXt(arg_1, arg_2, current_chunk_header_2);
                    }
                } else {
                    switch (i) {
                    case 1950960965:
                        png_handle_tIME(arg_1, arg_2, current_chunk_header_2);
                        break;
                    case 1951551059:
                        png_handle_tRNS(arg_1, arg_2, current_chunk_header_2);
                        break;
                    case 2052348020:
                        png_handle_zTXt(arg_1, arg_2, current_chunk_header_2);
                        break;
                    default:
                        goto LABEL_69;
                    }
                }
            } else if (i <= 1933723987) {
                if (i == 1883455820) {
                    png_handle_pCAL(arg_1, arg_2, current_chunk_header_2);
                } else {
                    if (i != 1883789683)
                        goto LABEL_69;
                    png_handle_pHYs(arg_1, arg_2, current_chunk_header_2);
                }
            } else {
                switch (i) {
                case 1933723988:
                    png_handle_sBIT(arg_1, arg_2, current_chunk_header_2);
                    break;
                case 1933787468:
                    png_handle_sCAL(arg_1, arg_2, current_chunk_header_2);
                    break;
                case 1934642260:
                    png_handle_sPLT(arg_1, arg_2, current_chunk_header_2);
                    break;
                default:
                    goto LABEL_69;
                }
            }
        }
    LABEL_15:
        chunk_header = png_read_chunk_header(arg_1);
    }
    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0) {
        text = "Missing IHDR before IDAT";
        goto LABEL_72;
    }
    if ((value_1 & 2) == 0 && AT(uint8, arg_1, 511) == 3) {
        text = "Missing PLTE before IDAT";
    LABEL_72:
        png_chunk_error(arg_1, text);
    }
    current_chunk_header = chunk_header;
    if ((value_1 & 8) != 0) {
        png_chunk_benign_error(arg_1, "Too many IDATs found");
        value_1 = AT(uint32, arg_1, 196);
    }
    AT(uint32, arg_1, 196) = value_1 | 4;
    result = png_chunk_unknown_handling(arg_1, 1229209940);
    if ((uint32)result) {
        result = png_handle_unknown(arg_1, arg_2, current_chunk_header, result, amount_1);
        current_chunk_header = 0;
    }
    AT(uint32, arg_1, 480) = current_chunk_header;
    return result;
}

// Reads and transforms one image row. Careful: this C does not know where the original gets xmm0_8 from; the ELF
// uses the exact code.
// clang-format off
void  png_read_row(int64 arg_1, int64 arg_2, int64 arg_3)
{
  __int64 _CX;
  __int64 _RAX;
  double amount_1;
  int64 value_1, value_10, value_12, value_14, value_24;
  char value_2, value_3, value_4, value_15, value_20, value_29, value_30, value_31;
  uint64 value_5, value_6, value_8, value_28;
  bool value_7;
  int value_9, value_13, value_22, value_23;
  uint32 value_11, value_25, value_27;
  int16 value_16, value_17, value_18, value_19;
  uint8 value_21, value_32;
  uint8 *pointer_1;
  uint8 *pointer_2;
  char *text;
  void *pointer_3;
  void ( *value_26)(int64, uint64, uint64);

  // Never set in the original either: leftovers of the registers.
  amount_1 = 0;
  if ( arg_1 )
  {
    if ( (AT(uint8, arg_1, 200) & 0x40) == 0 )
      png_read_start_row(arg_1, amount_1);
    value_1 = AT(uint32, arg_1, 424);
    value_2 = AT(uint8, arg_1, 511);
    value_3 = AT(uint8, arg_1, 512);
    value_4 = AT(uint8, arg_1, 515);
    value_27 = AT(uint32, arg_1, 424);
    value_29 = value_2;
    value_5 = AT(uint8, arg_1, 514);
    value_30 = value_3;
    value_31 = value_4;
    value_32 = value_5;
    if ( value_5 < 8 )
      value_6 = (value_1 * value_5 + 7) >> 3;
    else
      value_6 = value_1 * ((uint32)value_5 >> 3);
    value_7 = AT(uint8, arg_1, 508) == 0;
    value_28 = value_6;
    if ( value_7 || (AT(uint8, arg_1, 204) & 2) == 0 )
    {
LABEL_9:
      if ( (AT(uint8, arg_1, 196) & 4) == 0 )
      {
        text = "Invalid attempt to read row data";
        goto LABEL_83;
      }
      **(uint8 **)(arg_1 + 448) = -1;
      value_8 = value_28 + 1;
      png_read_IDAT_data(arg_1, AT(uint64, arg_1, 448), value_28 + 1);
      pointer_1 = *(uint8 **)(arg_1 + 448);
      value_9 = (uint8)*pointer_1;
      if ( *pointer_1 )
      {
        if ( (uint8)value_9 > 4u )
        {
          text = "bad adaptive filter value";
          goto LABEL_83;
        }
        png_read_filter_row(arg_1, &value_27, (int64)(pointer_1 + 1), AT(uint64, arg_1, 440) + 1LL, value_9);
        pointer_1 = *(uint8 **)(arg_1 + 448);
        value_8 = value_28 + 1;
      }
      memcpy(*(void **)(arg_1 + 440), pointer_1, value_8);
      if ( (AT(uint8, arg_1, 888) & 4) != 0 && AT(uint8, arg_1, 892) == 64 && (value_29 & 2) != 0 )
      {
        value_10 = AT(uint64, arg_1, 448);
        value_11 = value_27;
        if ( value_30 == 16 )
        {
          if ( value_29 == 2 )
          {
            value_14 = 6;
          }
          else
          {
            if ( value_29 != 6 )
              goto LABEL_57;
            value_14 = 8;
          }
          if ( value_27 )
          {
            _RAX = (uint8 *)(value_10 + 6);
            do
            {
              __asm { movbe   cx, [rax-5] }
              value_16 = _CX;
              __asm { movbe   cx, [rax-3] }
              value_17 = _CX;
              __asm { movbe   cx, [rax-1] }
              value_18 = value_17 + value_16;
              *(_QWORD *)((_RAX - 5)) = HIGH8(value_18);
              *(_QWORD *)((_RAX - 4)) = value_18;
              value_19 = value_17 + _CX;
              *(_QWORD *)((_RAX - 1)) = HIGH8(value_19);
              *(_QWORD *)(_RAX) = value_19;
              _RAX += value_14;
              --value_11;
            }
            while ( value_11 );
          }
          goto LABEL_57;
        }
        if ( value_30 == 8 )
        {
          if ( value_29 == 2 )
          {
            value_12 = 3;
LABEL_49:
            if ( value_27 )
            {
              pointer_2 = (uint8 *)(value_10 + 3);
              do
              {
                value_15 = *(pointer_2 - 1);
                *(pointer_2 - 2) += value_15;
                *pointer_2 += value_15;
                pointer_2 += value_12;
                --value_11;
              }
              while ( value_11 );
            }
            goto LABEL_57;
          }
          if ( value_29 == 6 )
          {
            value_12 = 4;
            goto LABEL_49;
          }
        }
      }
LABEL_57:
      if ( AT(uint32, arg_1, 204) || AT(int, arg_1, 500) >= 0 )
        png_do_read_transformations(arg_1, &value_27);
      value_20 = AT(uint8, arg_1, 519);
      value_21 = value_32;
      if ( value_20 )
      {
        if ( value_20 != value_32 )
        {
          text = "internal sequential row size calculation error";
          goto LABEL_83;
        }
LABEL_64:
        if ( AT(uint8, arg_1, 508) && (value_22 = AT(uint32, arg_1, 204), (value_22 & 2) != 0) )
        {
          value_25 = AT(uint8, arg_1, 509);
          if ( value_25 <= 5 )
            png_do_read_interlace(&value_27, AT(uint64, arg_1, 448) + 1LL, value_25, value_22);
          if ( arg_3 )
            png_combine_row((void *)arg_1, arg_3, 1);
          if ( !arg_2 )
            goto LABEL_77;
          pointer_3 = (void *)arg_1;
          value_23 = arg_2;
          value_24 = 0;
        }
        else
        {
          if ( arg_2 )
            png_combine_row((void *)arg_1, arg_2, 0xFFFFFFFFLL);
          if ( !arg_3 )
            goto LABEL_77;
          pointer_3 = (void *)arg_1;
          value_23 = arg_3;
          value_24 = 0xFFFFFFFFLL;
        }
        png_combine_row(pointer_3, value_23, value_24);
LABEL_77:
        png_read_finish_row(arg_1);
        value_26 = *(void ( **)(int64, uint64, uint64))(arg_1 + 664);
        if ( value_26 )
          value_26(arg_1, AT(uint32, arg_1, 428), AT(uint8, arg_1, 509));
        return;
      }
      AT(uint8, arg_1, 519) = value_32;
      if ( value_21 <= AT(uint8, arg_1, 518) )
        goto LABEL_64;
      text = "sequential row overflow";
LABEL_83:
      png_error(arg_1, text);
    }
    value_13 = AT(uint32, arg_1, 428);
    switch ( AT(uint8, arg_1, 509) )
    {
      case 0:
        if ( (value_13 & 7) == 0 )
          goto LABEL_9;
        goto LABEL_40;
      case 1:
        if ( (value_13 & 7) != 0 || AT(uint32, arg_1, 400) <= 4u )
          goto LABEL_40;
        goto LABEL_9;
      case 2:
        if ( (AT(uint32, arg_1, 428) & 7) == 4 )
          goto LABEL_9;
        if ( !arg_3 || (value_13 & 4) == 0 )
          goto LABEL_42;
        goto LABEL_41;
      case 3:
        if ( (value_13 & 3) != 0 || AT(uint32, arg_1, 400) <= 2u )
          goto LABEL_40;
        goto LABEL_9;
      case 4:
        if ( (AT(uint32, arg_1, 428) & 3) == 2 )
          goto LABEL_9;
        if ( !arg_3 || (value_13 & 2) == 0 )
          goto LABEL_42;
        goto LABEL_41;
      case 5:
        if ( (value_13 & 1) == 0 && AT(uint32, arg_1, 400) > 1u )
          goto LABEL_9;
LABEL_40:
        if ( arg_3 )
LABEL_41:
          png_combine_row((void *)arg_1, arg_3, 1);
LABEL_42:
        png_read_finish_row(arg_1);
        break;
      default:
        if ( (value_13 & 1) == 0 )
          goto LABEL_42;
        goto LABEL_9;
    }
  }
}
// clang-format on

// Frees the read structures.
void png_destroy_read_struct(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2;
    uint32 value_3;

    if (pointer_1) {
        value_1 = *pointer_1;
        if (*pointer_1) {
            png_destroy_info_struct((void *)*pointer_1, arg_2);
            png_destroy_info_struct((void *)value_1, arg_1);
            *pointer_1 = 0;
            png_destroy_gamma_table(value_1);
            png_free((void *)value_1, AT(uint64, value_1, 920));
            AT(uint64, value_1, 920) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 1040));
            AT(uint64, value_1, 1040) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 1016));
            AT(uint64, value_1, 1016) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 784));
            AT(uint64, value_1, 784) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 792));
            AT(uint64, value_1, 792) = 0;
            value_2 = AT(uint32, value_1, 836);
            if ((value_2 & 0x1000) != 0) {
                png_zfree(value_1, AT(uint64, value_1, 488));
                AT(uint64, value_1, 488) = 0;
                value_2 = AT(uint32, value_1, 836);
            }
            value_3 = value_2 & 0xFFFFEFFF;
            AT(uint32, value_1, 836) = value_2 & 0xFFFFEFFF;
            if ((value_2 & 0x2000) != 0) {
                png_free((void *)value_1, AT(uint64, value_1, 640));
                AT(uint64, value_1, 640) = 0;
                value_3 = AT(uint32, value_1, 836);
            }
            AT(uint32, value_1, 836) = value_3 & 0xFFFFDFFF;
            inflateEnd((uint64 *)(value_1 + 216));
            png_free((void *)value_1, AT(uint64, value_1, 712));
            AT(uint64, value_1, 712) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 984));
            AT(uint64, value_1, 984) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 864));
            AT(uint64, value_1, 864) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 880));
            AT(uint64, value_1, 880) = 0;
            png_destroy_png_struct((void *)value_1);
        }
    }
}

// Creates the structures for a simplified API read.
int64 png_image_read_init(int64 arg_1) {
    uint32 *png_struct;
    void *current_png_struct;
    uint64 *info_struct;
    uint64 *current_info_struct;
    uint128 *png_malloc_warn_2;
    uint64 *current_info_struct_2;
    void *current_png_struct_2;

    if (*(uint64 *)arg_1)
        return png_image_error(arg_1, "png_image_read: opaque pointer not NULL");
    png_struct = png_create_png_struct("1.6.43", arg_1, png_safe_error, png_safe_warning, 0, 0);
    if (png_struct) {
        png_struct[49] = 0x8000;
        png_struct[258] = 0x2000;
        *((uint8 *)png_struct + 202) |= 0x30u;
        current_png_struct = png_struct;
        png_set_read_fn(png_struct, 0, 0);
        current_png_struct_2 = current_png_struct;
        AT(uint64, arg_1, 96) = 0;
        *(uint128 *)arg_1 = 0u;
        AT(uint128, arg_1, 16) = 0u;
        AT(uint128, arg_1, 64) = 0u;
        AT(uint128, arg_1, 80) = 0u;
        AT(uint128, arg_1, 32) = 0u;
        AT(uint128, arg_1, 48) = 0u;
        AT(uint32, arg_1, 8) = 1;
        info_struct = png_create_info_struct(current_png_struct);
        current_info_struct_2 = info_struct;
        if (info_struct) {
            current_info_struct = info_struct;
            png_malloc_warn_2 = png_malloc_warn(current_png_struct, 48);
            if (png_malloc_warn_2) {
                png_malloc_warn_2[1] = 0u;
                png_malloc_warn_2[2] = 0u;
                *(uint64 *)png_malloc_warn_2 = current_png_struct;
                *((uint64 *)png_malloc_warn_2 + 1) = current_info_struct;
                *(uint64 *)arg_1 = png_malloc_warn_2;
                return 1;
            }
            png_destroy_info_struct(current_png_struct, &current_info_struct_2);
        }
        png_destroy_read_struct((int64 *)&current_png_struct_2, 0, 0);
    } else {
        current_png_struct_2 = 0;
        AT(uint64, arg_1, 96) = 0;
        *(uint128 *)arg_1 = 0u;
        AT(uint128, arg_1, 16) = 0u;
        AT(uint128, arg_1, 64) = 0u;
        AT(uint128, arg_1, 80) = 0u;
        AT(uint128, arg_1, 32) = 0u;
        AT(uint128, arg_1, 48) = 0u;
        AT(uint32, arg_1, 8) = 1;
    }
    return png_image_error(arg_1, "png_image_read: out of memory");
}

// Reads the header and fills the image structure.
int64 png_image_read_header(int64 arg_1) {
    int64 value_1, value_2;
    int value_3, value_4, value_5, value_6, value_7, value_9;
    uint32 value_8;

    value_1 = **(uint64 **)arg_1;
    value_2 = *(uint64 *)(*(uint64 *)arg_1 + 8LL);
    png_set_benign_errors(value_1, 1);
    png_read_info(value_1, value_2);
    AT(uint64, arg_1, 12) = AT(uint64, value_1, 400);
    value_3 = AT(uint8, value_1, 511);
    value_4 = AT(uint8, value_1, 511) & 2;
    if ((value_3 & 4) != 0)
        value_5 = value_4 | 1;
    else
        value_5 = value_4 | (AT(uint16, value_1, 504) != 0);
    value_6 = AT(uint8, value_1, 512);
    value_7 = value_5 + 4;
    if (value_6 != 16)
        value_7 = value_5;
    AT(uint32, arg_1, 20) = value_7 + 8 * (value_3 & 1);
    if ((value_7 & 2) != 0 && (AT(uint16, value_1, 1154) & 0x8042) == 2)
        AT(uint8, arg_1, 24) |= 1u;
    if (value_3 == 3) {
        value_8 = AT(uint16, value_1, 496);
    } else {
        value_8 = 256;
        if (!value_3)
            value_8 = 1 << value_6;
    }
    value_9 = 256;
    if (value_8 < 0x100)
        value_9 = value_8;
    AT(uint32, arg_1, 28) = value_9;
    return 1;
}

// Starts reading a PNG held in memory.
int64 png_image_begin_read_from_memory(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int64 *pointer_1;
    char *text;

    if (!arg_1)
        return 0;
    if (AT(uint32, arg_1, 8) == 1) {
        if (arg_2 && arg_3) {
            if ((uint32)png_image_read_init(arg_1)) {
                pointer_1 = *(int64 **)arg_1;
                pointer_1[3] = arg_2;
                pointer_1[4] = arg_3;
                value_1 = *pointer_1;
                AT(uint64, value_1, 160) = arg_1;
                AT(uint64, value_1, 152) = png_image_memory_read;
                return png_safe_execute((int64 **)arg_1, png_image_read_header, arg_1);
            }
            return 0;
        }
        text = "png_image_begin_read_from_memory: invalid argument";
    } else {
        text = "png_image_begin_read_from_memory: incorrect PNG_IMAGE_VERSION";
    }
    return png_image_error(arg_1, text);
}

// Read callback over the memory buffer.
void png_image_memory_read(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    uint64 value_3, value_5;
    bool value_4;
    int64 *pointer_2;

    if (pointer_1) {
        pointer_2 = (int64 *)*((uint64 *)pointer_1 + 20);
        if (!pointer_2 || (value_1 = *pointer_2) == 0)
            png_error(pointer_1, "invalid memory read");
        value_2 = AT(uint64, value_1, 24);
        if (!value_2 || (value_3 = AT(uint64, value_1, 32), value_4 = value_3 < arg_2, value_5 = value_3 - arg_2, value_4))
            png_error(pointer_1, "read beyond end of data");
        memcpy((void *)arg_1, *(void **)(value_1 + 24), arg_2);
        AT(uint64, value_1, 24) = arg_2 + value_2;
        AT(uint64, value_1, 32) = value_5;
    }
}

// Reads the pixels in the requested format. Careful: this C does not know where the original gets r8, r9, rcx
// from; the ELF uses the exact code.
int64 png_image_finish_read(int64 arg_1, int64 arg_2, int64 malloc_thunk_2, int arg_3, int64 arg_4) {
    int64 value_1, value_7, value_8, value_9, value_10;
    uint32 value_2, value_3, value_4, value_5, value_6;
    Vec256 vector_1, vector_2;
    char *text;
    int64 **pointer_1;
    uint64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_9 = 0;
    value_10 = 0;
    if (!arg_1)
        return 0;
    if (AT(uint32, arg_1, 8) != 1) {
        text = "png_image_finish_read: damaged PNG_IMAGE_VERSION";
        return png_image_error(arg_1, text);
    }
    value_1 = AT(uint32, arg_1, 20);
    value_2 = 1;
    value_3 = AT(uint32, arg_1, 12);
    if ((value_1 & 8) == 0)
        value_2 = (AT(uint32, arg_1, 20) & 3) + 1;
    if (value_3 > 0x7FFFFFFF / value_2) {
        text = "png_image_finish_read: row_stride too large";
        return png_image_error(arg_1, text);
    }
    value_4 = value_3 * value_2;
    if (!arg_3)
        *(uint64 *)&arg_3 = value_4;
    value_5 = -arg_3;
    if (arg_3 > 0)
        value_5 = arg_3;
    if (!malloc_thunk_2 || !*(uint64 *)arg_1 || value_5 < value_4) {
        text = "png_image_finish_read: invalid argument";
        return png_image_error(arg_1, text);
    }
    value_6 = 1;
    if ((value_1 & 8) == 0)
        value_6 = ((AT(uint32, arg_1, 20) & 4) != 0) + 1;
    if (AT(uint32, arg_1, 16) > 0xFFFFFFFF / value_6 / value_5) {
        text = "png_image_finish_read: image too large";
        return png_image_error(arg_1, text);
    }
    if ((value_1 & 8) != 0 && (!arg_4 || !AT(uint32, arg_1, 28))) {
        text = "png_image_finish_read[color-map]: no color-map";
        return png_image_error(arg_1, text);
    }
    *(uint128 *)&vector_1.m256_f32[4] = 0u;
    memset(&vector_2, 0, sizeof(vector_2));
    buffer_1[0] = arg_1;
    buffer_1[1] = malloc_thunk_2;
    *(uint64 *)vector_1.m256_f32 = (uint32)arg_3;
    *(uint64 *)&vector_1.m256_f32[2] = arg_4;
    *(uint64 *)&vector_1.m256_f32[4] = arg_2;
    if ((value_1 & 8) != 0) {
        pointer_1 = (int64 **)arg_1;
        if ((uint32)((int64 (*)(int64, int64 (*)(uint64 *), uint64 *, uint64, int64, int64, double))0x141260LL)(
                arg_1, png_image_read_colormap, buffer_1, *(uint64 *)&arg_3, arg_4, value_1, 0.0))
            value_7 = (uint32)((int64 (*)(int64, int64 (*)(int64), uint64 *, int64, int64, int64, double))0x141260LL)(
                          arg_1, png_image_read_colormapped, buffer_1, value_8, value_9, value_10, 0.0) != 0;
        else
            LOW32(value_7) = 0;
    } else {
        pointer_1 = (int64 **)arg_1;
        LOW32(value_7) = ((int64 (*)(int64, int64 (*)(int64 ***, double, double, double), uint64 *, uint64, int64, int64,
                                     double))0x141260LL)(arg_1, png_image_read_direct, buffer_1, *(uint64 *)&arg_3, arg_4, value_1, 0.0);
    }
    png_image_free(pointer_1);
    return (uint32)value_7;
}

// Builds the colour map for a colour mapped read.
int64 png_image_read_colormap(uint64 *pointer_1) {
    uint64 value_1, value_9, value_17, value_44, value_48, value_85, n, value_88;
    int value_2, value_3, value_4, value_6, value_8, value_11, current_rgb_colormap, value_15, value_16, value_28, value_31, value_38,
        value_49, decode_gamma_2;
    int value_53, decode_gamma_3, value_56, decode_gamma_4, value_60, value_74, value_76, value_78, value_83, value_87, value_93;
    uint32 value_5, m, value_10, ga_colormap, value_12, value_13, value_14, rgb_colormap_2, value_22, i, value_23, value_24, value_26,
        value_27;
    uint32 value_29, value_30, value_32, value_33, value_34, value_35, value_36, value_39, value_40, rgb_colormap, value_41,
        current_ga_colormap, value_42, value_45;
    uint32 value_47, value_50, value_51, value_52, value_54, value_55, value_57, value_58, value_59, j, k, value_63, value_64, value_65;
    uint32 value_66, value_68, value_69, rgb_colormap_3, value_70, value_72, value_73, value_82, value_84, value_86, nc, rgb_colormap_4,
        value_91, value_92;
    uint32 value_94;
    int16 value_7, value_19, value_20, value_21, value_37, value_79;
    bool value_18, value_43, value_81, value_89;
    int64 value_25, value_46, value_62, value_67, value_71, value_75, value_77, value_80, na, value_90;
    char value_61, nb;
    uint64 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint64 *pointer_5;
    uint8 *pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;
    uint16 *pointer_9;
    uint16 *pointer_10;
    char *text;
    char *text_2;
    uint8 buffer_1[2];
    uint8 *pointer_11;
    uint64 *pointer_12;

    value_1 = *pointer_1;
    pointer_2 = pointer_1;
    value_2 = *(uint32 *)(*pointer_1 + 20);
    pointer_3 = **(uint8 ***)*pointer_1;
    value_90 = value_2 & 4;
    value_3 = 2 - (value_90 == 0);
    value_4 = (uint8)pointer_3[511];
    if ((value_4 & 4) != 0) {
        if ((value_2 & 1) == 0)
            goto LABEL_4;
    LABEL_9:
        value_6 = 0xFFFF;
        if (!(uint32)value_90)
            value_6 = 255;
        value_5 = value_6;
        value_94 = value_6;
        value_92 = value_6;
        goto LABEL_12;
    }
    if (!*((uint16 *)pointer_3 + 252) || (value_2 & 1) != 0)
        goto LABEL_9;
LABEL_4:
    value_5 = 0;
    value_94 = 0;
    value_92 = 0;
    if (!(uint32)value_90) {
        pointer_4 = (uint8 *)pointer_1[4];
        if (!pointer_4) {
            text = "background color must be supplied to remove alpha/transparency";
            goto LABEL_190;
        }
        value_5 = pointer_4[1];
        if ((value_2 & 2) != 0) {
            value_39 = *pointer_4;
            value_40 = pointer_4[2];
            value_92 = value_39;
            value_94 = value_40;
        } else {
            value_94 = pointer_4[1];
            value_92 = value_5;
        }
    }
LABEL_12:
    value_7 = *((uint16 *)pointer_3 + 577);
    value_85 = value_1;
    if ((value_7 & 1) == 0) {
        if (pointer_3[512] != 16 || (value_8 = 100000, (AT(uint8, value_85, 24) & 4) != 0))
            value_8 = 45455;
        *((uint32 *)pointer_3 + 270) = value_8;
        *((uint16 *)pointer_3 + 577) = value_7 | 1;
    }
    pointer_12 = pointer_1;
    value_93 = 2 - ((value_2 & 4) == 0);
    switch (value_4) {
    case 0:
        value_12 = (uint8)pointer_3[512];
        if (value_12 > 8) {
            if (AT(uint32, value_85, 28) < 0x100u) {
                text = "gray[16] color-map: too few entries";
                goto LABEL_190;
            }
            value_33 = 0;
            nb = value_2;
            do {
                png_create_colormap_entry(pointer_1, value_33, value_33, value_33, value_33, 0xFFu);
                ++value_33;
            } while (value_33 != 256);
            current_rgb_colormap = 256;
            if (*((uint16 *)pointer_3 + 252)) {
                value_34 = 0;
                value_35 = value_94;
                if ((nb & 1) == 0) {
                    if (value_92 == value_5 && value_5 == value_94) {
                        if ((uint32)value_90) {
                            value_36 = (uint8)((uint16)(png_data_3498d30[(255 * value_94) >> 15] +
                                                        ((((255 * value_94) & 0x7FFF) * png_data_3499130[(255 * value_94) >> 15]) >> 12)) >>
                                               8);
                            png_create_colormap_entry(pointer_1, value_36, value_94, value_94, value_94, 0xFFFFu);
                            value_35 = value_36;
                        }
                        buffer_1[0] = 0;
                        value_11 = 0;
                        value_88 = v_pbroadcastw((Vec128)value_35).m128i_u64[0];
                        png_set_background_fixed(pointer_3, buffer_1, 1, 0, 0);
                        ga_colormap = 256;
                        goto LABEL_171;
                    }
                    value_34 = 0xFFFF;
                    if (!(uint32)value_90)
                        value_34 = 255;
                }
                current_rgb_colormap = 254;
                png_create_colormap_entry(pointer_1, 0xFEu, value_92, value_5, value_94, value_34);
                ga_colormap = 256;
                value_11 = 2;
            LABEL_166:
                value_38 = 1;
                if (*((uint16 *)pointer_3 + 252)) {
                LABEL_167:
                    if ((pointer_3[511] & 4) == 0)
                        png_set_tRNS_to_alpha(pointer_3);
                }
            LABEL_169:
                if (value_38 == 3) {
                    pointer_2 = pointer_12;
                    if (pointer_3[512] < 9u)
                        goto LABEL_174;
                    goto LABEL_173;
                }
                value_81 = value_38 == 1;
                pointer_2 = pointer_12;
                if (value_81)
                    goto LABEL_171;
                text = "bad data option (internal error)";
                goto LABEL_190;
            }
            value_11 = 0;
            ga_colormap = 256;
            goto LABEL_171;
        }
        value_91 = value_5;
        pointer_11 = pointer_3;
        ga_colormap = 1 << value_12;
        if ((uint32)(1 << value_12) > AT(uint32, value_85, 28)) {
            text_2 = "gray[8] color-map: too few entries";
            goto LABEL_202;
        }
        value_13 = 0;
        if (*((uint16 *)pointer_11 + 252)) {
            value_14 = *((uint16 *)pointer_11 + 328);
            value_15 = 0xFFFF;
            if (!(uint32)value_90)
                value_15 = 255;
            value_16 = 0;
            if ((value_2 & 1) == 0)
                value_16 = value_15;
            LOW32(pointer_12) = value_16;
        } else {
            value_14 = 256;
            LOW32(pointer_12) = 0;
        }
        value_64 = 0;
        value_65 = value_14;
        LOW32(value_90) = (uint8)(0xFFu / (uint8)(ga_colormap - 1));
        do {
            if (value_14 == value_13) {
                value_66 = value_92;
                value_67 = value_91;
                value_68 = value_94;
                value_69 = (uint32)pointer_12;
                pointer_8 = pointer_2;
            } else {
                pointer_8 = pointer_2;
                value_14 = value_13;
                value_66 = value_64;
                value_67 = value_64;
                value_68 = value_64;
                value_69 = 255;
            }
            png_create_colormap_entry(pointer_8, value_14, value_66, value_67, value_68, value_69);
            value_64 += value_90;
            ++value_13;
            value_14 = value_65;
        } while (ga_colormap != value_13);
    LABEL_145:
        pointer_3 = pointer_11;
        value_11 = 0;
        current_rgb_colormap = 256;
        if (pointer_11[512] <= 7u) {
            png_set_packing(pointer_11);
            if (pointer_11[512] < 9u)
                goto LABEL_174;
            goto LABEL_173;
        }
    LABEL_172:
        if (pointer_3[512] >= 9u)
        LABEL_173:
            png_set_scale_16(pointer_3);
    LABEL_174:
        if (ga_colormap > 0x100 || ga_colormap > AT(uint32, value_85, 28)) {
            text = "color map overflow (BAD internal error)";
            goto LABEL_190;
        }
        AT(uint32, value_85, 28) = ga_colormap;
        switch (value_11) {
        case 0:
        case 3:
            if (current_rgb_colormap != 256)
                goto LABEL_189;
            goto LABEL_185;
        case 1:
            if (current_rgb_colormap != 231)
                goto LABEL_189;
            goto LABEL_185;
        case 2:
            if (current_rgb_colormap == 254 && ga_colormap >= 0xFF)
                goto LABEL_185;
            goto LABEL_189;
        case 4:
            if (current_rgb_colormap != 216) {
            LABEL_189:
                text = "bad background index (internal error)";
                goto LABEL_190;
            }
        LABEL_185:
            *((uint32 *)pointer_2 + 18) = value_11;
            return 1;
        }
    case 2:
    case 6:
        if ((value_2 & 2) != 0) {
            if (value_4 == 6 || *((uint16 *)pointer_3 + 252)) {
                if ((value_2 & 1) != 0) {
                    value_18 = AT(uint32, value_85, 28) <= 0xF3u;
                    pointer_11 = pointer_3;
                    if (value_18) {
                        text_2 = "rgb+alpha color-map: too few entries";
                    LABEL_202:
                        png_error(pointer_11, text_2);
                    }
                    rgb_colormap = make_rgb_colormap((int)pointer_1);
                    value_41 = 0;
                    png_create_colormap_entry(pointer_1, rgb_colormap, 0xFFu, 255, 0xFFu, 0);
                    current_rgb_colormap = rgb_colormap;
                    ga_colormap = rgb_colormap + 1;
                    do {
                        current_ga_colormap = ga_colormap;
                        png_create_colormap_entry(pointer_1, ga_colormap, value_41, 0, 0, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 1, value_41, 0, 0x7Fu, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 2, value_41, 0, 0xFFu, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 3, value_41, 127, 0, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 4, value_41, 127, 0x7Fu, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 5, value_41, 127, 0xFFu, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 6, value_41, 255, 0, 0x80u);
                        png_create_colormap_entry(pointer_1, ga_colormap + 7, value_41, 255, 0x7Fu, 0x80u);
                        ga_colormap += 9;
                        png_create_colormap_entry(pointer_1, current_ga_colormap + 8, value_41, 255, 0xFFu, 0x80u);
                        value_41 = (2 * value_41) | 0x7F;
                    } while (value_41 < 0x100);
                    pointer_3 = pointer_11;
                } else {
                    value_18 = AT(uint32, value_85, 28) <= 0xF3u;
                    value_91 = value_5;
                    if (value_18) {
                        text = "rgb-alpha color-map: too few entries";
                        goto LABEL_190;
                    }
                    rgb_colormap_4 = make_rgb_colormap((int)pointer_1);
                    png_create_colormap_entry(pointer_1, rgb_colormap_4, value_92, value_91, value_94, 0);
                    value_19 = value_92;
                    value_20 = value_91;
                    value_21 = value_91;
                    if ((uint32)value_90) {
                        value_19 = (uint8)((uint16)(png_data_3498d30[(255 * value_92) >> 15] +
                                                    ((((255 * value_92) & 0x7FFF) * png_data_3499130[(255 * value_92) >> 15]) >> 12)) >>
                                           8);
                        value_20 = (uint8)((uint16)(png_data_3498d30[(255 * value_91) >> 15] +
                                                    ((((255 * value_91) & 0x7FFF) * png_data_3499130[(255 * value_91) >> 15]) >> 12)) >>
                                           8);
                        value_21 = (uint8)((uint16)(png_data_3498d30[(255 * value_94) >> 15] +
                                                    ((((255 * value_94) & 0x7FFF) * png_data_3499130[(255 * value_94) >> 15]) >> 12)) >>
                                           8);
                        value_3 = value_93;
                    }
                    rgb_colormap_2 = rgb_colormap_4;
                    if (!memcmp((void *)(pointer_1[3] + (3 * ((uint32)value_90 >> 2) + 3) * rgb_colormap_4),
                                (void *)(pointer_1[3] +
                                         (3 * ((uint32)value_90 >> 2) + 3) *
                                             (uint8)(((uint16)(5 * value_21 + 130) >> 8) +
                                                     6 * (((uint16)(5 * value_20 + 130) >> 8) + 6 * ((uint16)(5 * value_19 + 130) >> 8)))),
                                3LL * ((uint32)value_90 >> 2) + 3)) {
                        buffer_1[0] = 0;
                        LOW16(value_88) = value_92;
                        WORD1(value_88) = value_91;
                        HIGH16(value_88) = value_91;
                        WORD2(value_88) = value_94;
                        png_set_background_fixed(pointer_3, buffer_1, 1, 0, 0);
                        rgb_colormap_3 = rgb_colormap_2;
                        value_11 = 3;
                        current_rgb_colormap = 256;
                        ga_colormap = rgb_colormap_3;
                        goto LABEL_171;
                    }
                    value_22 = 0;
                    pointer_11 = pointer_3;
                    ga_colormap = rgb_colormap_4 + 1;
                    do {
                        value_86 = value_22;
                        value_83 = png_data_3498b30[value_22] << 7;
                        for (i = 0; i < 0x100; i = (2 * na) | 0x7F) {
                            value_23 = 0;
                            na = i;
                            do {
                                value_26 = value_83 + 127 * decode_gamma(pointer_2, value_92, value_3);
                                if ((uint32)value_90)
                                    value_27 = (((257 * value_26) >> 16) + 257 * value_26 + 0x8000) >> 16;
                                else
                                    value_27 = (uint8)((uint16)(png_data_3498d30[value_26 >> 15] +
                                                                (((value_26 & 0x7FFF) * png_data_3499130[value_26 >> 15]) >> 12)) >>
                                                       8);
                                value_28 = png_data_3498b30[na];
                                value_29 = (value_28 << 7) + 127 * decode_gamma(pointer_2, value_91, value_93);
                                if ((uint32)value_90)
                                    value_30 = (((257 * value_29) >> 16) + 257 * value_29 + 0x8000) >> 16;
                                else
                                    value_30 = (uint8)((uint16)(png_data_3498d30[value_29 >> 15] +
                                                                (((value_29 & 0x7FFF) * png_data_3499130[value_29 >> 15]) >> 12)) >>
                                                       8);
                                value_31 = png_data_3498b30[value_23];
                                value_32 = (value_31 << 7) + 127 * decode_gamma(pointer_12, value_94, value_93);
                                if ((uint32)value_90)
                                    value_24 = (((257 * value_32) >> 16) + 257 * value_32 + 0x8000) >> 16;
                                else
                                    value_24 = (uint8)((uint16)(png_data_3498d30[value_32 >> 15] +
                                                                (((value_32 & 0x7FFF) * png_data_3499130[value_32 >> 15]) >> 12)) >>
                                                       8);
                                pointer_2 = pointer_12;
                                value_25 = value_30;
                                value_3 = value_93;
                                png_create_colormap_entry(pointer_12, ga_colormap++, value_27, value_25, value_24, 0);
                                value_23 = (2 * value_23) | 0x7F;
                            } while (value_23 < 0x100);
                        }
                        value_22 = (2 * value_86) | 0x7F;
                    } while (value_22 < 0x100);
                    pointer_3 = pointer_11;
                    current_rgb_colormap = rgb_colormap_4;
                }
                value_11 = 4;
                goto LABEL_166;
            }
            if (AT(uint32, value_85, 28) <= 0xD7u) {
                text = "rgb color-map: too few entries";
                goto LABEL_190;
            }
            ga_colormap = make_rgb_colormap((int)pointer_1);
            value_11 = 3;
            current_rgb_colormap = 256;
        LABEL_171:
            png_set_alpha_mode_fixed(pointer_3, 0, 220000);
            goto LABEL_172;
        }
        png_set_rgb_to_gray_fixed(pointer_3, 1, -1, 0xFFFFFFFF);
        if (pointer_3[511] == 6) {
            value_9 = value_85;
            if ((value_2 & 1) == 0) {
                if (AT(uint32, value_85, 28) < 0x100u)
                    goto LABEL_199;
            LABEL_117:
                value_60 = *((uint32 *)pointer_3 + 270);
                if (value_60 > 99999 || value_60 && png_gamma_significant((11 * value_60 + 2) / 5)) {
                    for (j = 0; j != 256; ++j)
                        png_create_colormap_entry(pointer_1, j, j, j, j, 0xFFu);
                    value_38 = 3;
                    value_61 = 1;
                    if (pointer_3[511] == 6)
                        goto LABEL_128;
                LABEL_127:
                    if (!*((uint16 *)pointer_3 + 252)) {
                        value_11 = 0;
                        ga_colormap = 256;
                        current_rgb_colormap = 256;
                        goto LABEL_169;
                    }
                LABEL_128:
                    if (value_61) {
                        value_62 = value_5;
                        if (!(uint32)value_90)
                            value_62 = png_data_3498b30[value_5];
                        value_63 = (255 * (uint32)(uint16)((int64 (*)())png_gamma_16bit_correct)(value_62, *((uint32 *)pointer_3 + 270)) +
                                    32895) >>
                                   16;
                    } else {
                        if (!(uint32)value_90)
                            goto LABEL_135;
                        value_63 = (uint8)((uint16)(png_data_3498d30[(255 * value_5) >> 15] +
                                                    ((((255 * value_5) & 0x7FFF) * png_data_3499130[(255 * value_5) >> 15]) >> 12)) >>
                                           8);
                    }
                    png_create_colormap_entry(pointer_12, value_63, value_5, value_5, value_5, 0);
                    value_5 = value_63;
                LABEL_135:
                    buffer_1[0] = 0;
                    value_11 = 0;
                    value_88 = v_pbroadcastw((Vec128)value_5).m128i_u64[0];
                    png_set_background_fixed(pointer_3, buffer_1, 1, 0, 0);
                    current_rgb_colormap = 256;
                    ga_colormap = 256;
                    if (*((uint16 *)pointer_3 + 252))
                        goto LABEL_167;
                    goto LABEL_169;
                }
            LABEL_124:
                for (k = 0; k != 256; ++k)
                    png_create_colormap_entry(pointer_1, k, k, k, k, 0xFFu);
                value_38 = 1;
                value_61 = 0;
                if (pointer_3[511] == 6)
                    goto LABEL_128;
                goto LABEL_127;
            }
        } else {
            value_37 = *((uint16 *)pointer_3 + 252);
            value_9 = value_85;
            if (!value_37 || (value_2 & 1) == 0) {
                if (AT(uint32, value_85, 28) <= 0xFFu) {
                LABEL_199:
                    text = "rgb[gray] color-map: too few entries";
                    goto LABEL_190;
                }
                if (!value_37)
                    goto LABEL_124;
                goto LABEL_117;
            }
        }
        if (AT(uint32, value_9, 28) <= 0xFFu) {
            text = "rgb[ga] color-map: too few entries";
            goto LABEL_190;
        }
        ga_colormap = make_ga_colormap((int)pointer_1);
        value_38 = 1;
        current_rgb_colormap = 231;
        value_11 = 1;
        if (!*((uint16 *)pointer_3 + 252))
            goto LABEL_169;
        goto LABEL_167;
    case 3:
        value_17 = *((uint16 *)pointer_3 + 252);
        value_91 = value_5;
        n = value_17;
        if (value_17)
            pointer_5 = (uint64 *)*((uint64 *)pointer_3 + 80);
        else
            pointer_5 = 0;
        pointer_11 = pointer_3;
        value_42 = *((uint16 *)pointer_3 + 248);
        ga_colormap = 256;
        if (value_42 < 0x100)
            ga_colormap = *((uint16 *)pointer_3 + 248);
        if (AT(uint32, value_85, 28) < ga_colormap) {
            text_2 = "palette color-map: too few entries";
            goto LABEL_202;
        }
        if (!(uint16)value_42)
            goto LABEL_145;
        value_43 = (value_2 & 1) == 0 && pointer_5 != 0;
        value_44 = 0;
        pointer_12 = pointer_5;
        value_89 = value_43;
        pointer_6 = (uint8 *)(*((uint64 *)pointer_11 + 61) + 2LL);
        break;
    case 4:
        if ((value_2 & 1) != 0) {
            if (AT(uint32, value_85, 28) <= 0xFFu) {
                text = "gray+alpha color-map: too few entries";
                goto LABEL_190;
            }
            ga_colormap = make_ga_colormap((int)pointer_1);
        } else {
            if ((value_2 & 2) == 0 || value_92 == value_5 && value_5 == value_94) {
                if (AT(uint32, value_85, 28) >= 0x100u) {
                    for (m = 0; m != 256; ++m)
                        png_create_colormap_entry(pointer_1, m, m, m, m, 0xFFu);
                    if ((uint32)value_90) {
                        value_10 = (uint8)((uint16)(png_data_3498d30[(255 * value_5) >> 15] +
                                                    ((((255 * value_5) & 0x7FFF) * png_data_3499130[(255 * value_5) >> 15]) >> 12)) >>
                                           8);
                        png_create_colormap_entry(pointer_1, value_10, value_5, value_5, value_5, 0xFFFFu);
                        value_5 = value_10;
                    }
                    buffer_1[0] = 0;
                    value_11 = 0;
                    value_88 = v_pbroadcastw((Vec128)value_5).m128i_u64[0];
                    png_set_background_fixed(pointer_3, buffer_1, 1, 0, 0);
                    current_rgb_colormap = 256;
                    ga_colormap = 256;
                    goto LABEL_171;
                }
                text = "gray-alpha color-map: too few entries";
            LABEL_190:
                png_error(pointer_3, text);
            }
            if (AT(uint32, value_85, 28) < 0x100u) {
                text = "ga-alpha color-map: too few entries";
                goto LABEL_190;
            }
            value_70 = 0;
            LOW16(value_3) = 115;
            value_91 = value_5;
            do {
                value_71 =
                    (((7093 * (uint32)(uint16)value_3) >> 16) + ((uint16)(value_3 - ((7093 * (uint32)(uint16)value_3) >> 16)) >> 1)) >> 7;
                png_create_colormap_entry(
                    pointer_1, value_70, value_71, value_71,
                    (((7093 * (uint32)(uint16)value_3) >> 16) + ((uint16)(value_3 - ((7093 * (uint32)(uint16)value_3) >> 16)) >> 1)) >> 7,
                    0xFFu);
                value_3 += 256;
                ++value_70;
            } while (value_70 != 231);
            value_72 = value_94;
            value_73 = 0xFFFF;
            if (!(uint32)value_90)
                value_73 = 255;
            png_create_colormap_entry(pointer_1, 0xE7u, value_92, value_91, value_94, value_73);
            pointer_11 = pointer_3;
            if (!(uint32)value_90) {
                value_92 = png_data_3498b30[value_92];
                value_91 = png_data_3498b30[value_91];
                value_72 = png_data_3498b30[value_94];
            }
            pointer_9 = png_data_3498d30;
            ga_colormap = 232;
            value_74 = 1;
            value_94 = value_72;
            do {
                value_87 = value_74;
                value_75 = 0;
                value_93 = 51 * value_74;
                nc = value_92 * (255 - 51 * value_74);
                LOW32(value_90) = value_72 * (255 - 51 * value_74);
                value_84 = value_91 * (255 - 51 * value_74);
                do {
                    value_76 = value_93 * png_data_3498b30[value_75];
                    value_77 = (value_76 + value_84) >> 15;
                    value_78 = png_data_3499130[value_77];
                    value_79 = pointer_9[value_77];
                    LOW32(value_77) = ga_colormap++;
                    value_80 = (uint8)((uint16)(value_79 + ((((value_76 + value_84) & 0x7FFF) * value_78) >> 12)) >> 8);
                    pointer_10 = pointer_9;
                    png_create_colormap_entry(pointer_12, value_77,
                                              (uint16)(pointer_9[(value_76 + nc) >> 15] +
                                                       ((((value_76 + nc) & 0x7FFF) * png_data_3499130[(value_76 + nc) >> 15]) >> 12)) >>
                                                  8,
                                              value_80,
                                              (uint16)(pointer_9[(uint32)(value_90 + value_76) >> 15] +
                                                       (((((uint32)value_90 + value_76) & 0x7FFF) *
                                                         (uint32)png_data_3499130[(uint32)(value_90 + value_76) >> 15]) >>
                                                        12)) >>
                                                  8,
                                              0xFFu);
                    pointer_9 = pointer_10;
                    value_75 += 51;
                } while (value_75 != 306);
                value_72 = value_94;
                value_74 = value_87 + 1;
            } while (value_87 != 4);
            pointer_3 = pointer_11;
            pointer_2 = pointer_12;
        }
        value_11 = 1;
        current_rgb_colormap = 231;
        goto LABEL_171;
    default:
        text = "invalid PNG color type";
        goto LABEL_190;
    }
    while (1) {
        if (value_44 >= n || !value_43 || (value_49 = *((uint8 *)pointer_5 + value_44), value_49 == 255)) {
            value_50 = 255;
            if (value_44 < n && pointer_5 != 0)
                value_50 = *((uint8 *)pointer_5 + value_44);
            value_45 = *(pointer_6 - 2);
            value_46 = *(pointer_6 - 1);
            value_47 = *pointer_6;
            pointer_7 = pointer_2;
        } else {
            if (*((uint8 *)pointer_5 + value_44)) {
                decode_gamma_2 = decode_gamma(pointer_2, *(pointer_6 - 2), 3);
                value_51 = value_49 * decode_gamma_2 + decode_gamma(pointer_2, value_92, value_93) * (value_49 ^ 0xFF);
                if ((uint32)value_90)
                    value_52 = (((257 * value_51) >> 16) + 257 * value_51 + 0x8000) >> 16;
                else
                    value_52 = (uint8)((uint16)(png_data_3498d30[value_51 >> 15] +
                                                (((value_51 & 0x7FFF) * png_data_3499130[value_51 >> 15]) >> 12)) >>
                                       8);
                rgb_colormap_4 = value_52;
                value_53 = *((uint8 *)pointer_12 + value_44);
                decode_gamma_3 = decode_gamma(pointer_2, *(pointer_6 - 1), 3);
                value_54 = value_53 * decode_gamma_3 + decode_gamma(pointer_2, value_91, value_93) * (value_53 ^ 0xFF);
                if ((uint32)value_90)
                    value_55 = (((257 * value_54) >> 16) + 257 * value_54 + 0x8000) >> 16;
                else
                    value_55 = (uint8)((uint16)(png_data_3498d30[value_54 >> 15] +
                                                (((value_54 & 0x7FFF) * png_data_3499130[value_54 >> 15]) >> 12)) >>
                                       8);
                value_82 = value_55;
                value_56 = *((uint8 *)pointer_12 + value_44);
                decode_gamma_4 = decode_gamma(pointer_2, *pointer_6, 3);
                value_57 = value_56 * decode_gamma_4 + decode_gamma(pointer_2, value_94, value_93) * (value_56 ^ 0xFF);
                if ((uint32)value_90) {
                    value_58 = (((257 * value_57) >> 16) + 257 * value_57 + 0x8000) >> 16;
                    value_59 = *((uint8 *)pointer_12 + value_44) | (*((uint8 *)pointer_12 + value_44) << 8);
                } else {
                    value_59 = *((uint8 *)pointer_12 + value_44);
                    value_58 = (uint8)((uint16)(png_data_3498d30[value_57 >> 15] +
                                                (((value_57 & 0x7FFF) * png_data_3499130[value_57 >> 15]) >> 12)) >>
                                       8);
                }
                value_48 = value_44;
                png_create_colormap_entry(pointer_2, value_44, rgb_colormap_4, value_82, value_58, value_59);
                value_43 = value_89;
                goto LABEL_96;
            }
            value_45 = value_92;
            value_46 = value_91;
            value_47 = value_94;
            pointer_7 = pointer_2;
            value_50 = 0;
        }
        value_48 = value_44;
        png_create_colormap_entry(pointer_7, value_44, value_45, value_46, value_47, value_50);
    LABEL_96:
        pointer_5 = pointer_12;
        pointer_6 += 3;
        value_44 = value_48 + 1;
        if (ga_colormap == value_48 + 1)
            goto LABEL_145;
    }
}

// Reads an image as colour map indexes. Careful: this C does not know where the original gets xmm0_8 from; the
// ELF uses the exact code.
int64 png_image_read_colormapped(int64 arg_1) {
    double amount_1;
    int png_set_interlace_handling_2, value_5;
    int64 value_1, value_2, value_3, value_4, value_6, rowbytes;
    uint32 png_safe_execute_2;
    void *png_malloc_2;
    int64 **pointer_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    png_set_interlace_handling_2 = 0;
    pointer_1 = *(int64 ***)arg_1;
    value_1 = ***(uint64 ***)arg_1;
    value_2 = *(uint64 *)(**(uint64 **)arg_1 + 8LL);
    png_set_keep_unknown_chunks((void *)value_1, 1, 0, 0xFFFFFFFFLL);
    png_set_keep_unknown_chunks((void *)value_1, 0, "bKGD", 6);
    if (!AT(uint32, arg_1, 72))
        png_set_interlace_handling_2 = png_set_interlace_handling(value_1);
    if (value_1) {
        if ((AT(uint8, value_1, 200) & 0x40) != 0) {
            png_app_error(value_1, "png_read_update_info/png_start_read_image: duplicate call");
        } else {
            png_read_start_row(value_1, amount_1);
            png_read_transform_info((void *)value_1, value_2);
        }
    }
    switch (AT(uint32, arg_1, 72)) {
    case 0:
        if (AT(uint8, value_2, 37) != 3 && AT(uint8, value_2, 37) || AT(uint8, value_2, 36) != 8)
            goto LABEL_37;
        goto LABEL_26;
    case 1:
    case 2:
        if (AT(uint8, value_2, 37) != 4 || AT(uint8, value_2, 36) != 8 || AT(uint32, value_1, 572) != 220000 ||
            *((uint32 *)pointer_1 + 7) != 256)
            goto LABEL_37;
        goto LABEL_26;
    case 3:
        if (AT(uint8, value_2, 37) == 2 && AT(uint8, value_2, 36) == 8 && AT(uint32, value_1, 572) == 220000 &&
            *((uint32 *)pointer_1 + 7) == 216)
            goto LABEL_26;
        goto LABEL_37;
    case 4:
        if (AT(uint8, value_2, 37) != 6 || AT(uint8, value_2, 36) != 8 || AT(uint32, value_1, 572) != 220000 ||
            *((uint32 *)pointer_1 + 7) != 244)
            goto LABEL_37;
    LABEL_26:
        value_3 = AT(uint64, arg_1, 8);
        value_4 = AT(int, arg_1, 16);
        if (value_4 < 0)
            value_3 -= value_4 * (uint32)(*((uint32 *)pointer_1 + 4) - 1);
        AT(uint64, arg_1, 48) = value_3;
        AT(uint64, arg_1, 56) = value_4;
        if (png_set_interlace_handling_2) {
            if (png_set_interlace_handling_2 > 0) {
                do {
                    value_5 = *((uint32 *)pointer_1 + 4);
                    if (value_5) {
                        value_6 = AT(uint64, arg_1, 48);
                        do {
                            png_read_row(value_1, value_6, 0);
                            value_6 += value_4;
                            --value_5;
                        } while (value_5);
                    }
                } while (png_set_interlace_handling_2-- >= 2);
            }
            return 1;
        } else {
            rowbytes = png_get_rowbytes(value_1, value_2);
            png_malloc_2 = png_malloc(value_1, rowbytes);
            AT(uint64, arg_1, 40) = png_malloc_2;
            png_safe_execute_2 = png_safe_execute(pointer_1, png_image_read_and_map, arg_1);
            AT(uint64, arg_1, 40) = 0;
            png_free((void *)value_1, png_malloc_2);
            return png_safe_execute_2;
        }
    default:
    LABEL_37:
        png_error(value_1, "bad color-map processing (internal error)");
    }
}

// Reads an image directly into the output format.
int64 png_image_read_direct(int64 ***pointer_1, double amount_1, double amount_2, double amount_3) {
    int64 value_1, value_2, value_3, value_32, value_33, value_34, rowbytes, value_36, png_get_rowbytes_2, value_39, value_40, value_45;
    char value_4;
    int value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_19, value_20,
        value_21;
    int value_22, png_set_interlace_handling_2, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30, value_31,
        value_35, value_37, value_38;
    int png_reciprocal2_2, value_46, value_47;
    uint32 value_14, value_17, png_safe_execute_2;
    int16 value_18, value_41, value_42, value_43, value_44;
    int64 *pointer_2;
    char *text;
    int64 **pointer_3;
    void *png_malloc_2;
    int64 (*current_png_image_read_composite)(int64);
    int64 **pointer_4;
    int64 ***pointer_5;
    char buffer_1[2];
    int64 **pointer_6;

    pointer_2 = **pointer_1;
    value_1 = *((uint32 *)*pointer_1 + 5);
    pointer_6 = *pointer_1;
    value_2 = *pointer_2;
    value_3 = pointer_2[1];
    value_45 = value_1 & 4;
    png_set_expand(value_2);
    value_4 = AT(uint8, value_2, 511);
    pointer_5 = pointer_1;
    value_39 = value_3;
    value_5 = value_4 & 2;
    if ((value_4 & 4) != 0)
        value_6 = value_5 | 1;
    else
        value_6 = value_5 | (AT(uint16, value_2, 504) != 0);
    value_7 = value_6 + 4;
    if (AT(uint8, value_2, 512) != 16)
        value_7 = value_6;
    value_8 = 0;
    value_9 = value_1 ^ value_7;
    if ((((uint8)value_1 ^ (uint8)value_7) & 2) != 0) {
        if ((value_1 & 2) != 0) {
            png_set_gray_to_rgb(value_2);
            value_8 = 0;
        } else {
            value_8 = value_7 & 1;
            png_set_rgb_to_gray_fixed(value_2, 1, -1, 0xFFFFFFFF);
        }
        value_9 &= ~2u;
    }
    value_40 = value_1;
    if ((value_7 & 4) == 0 || (value_10 = 100000, ((uint8)pointer_6[3] & 4) != 0))
        value_10 = -1;
    png_set_alpha_mode_fixed(value_2, 0, value_10);
    value_11 = value_7 & 1;
    value_12 = value_11;
    if (!(uint32)value_45)
        value_12 = 0;
    value_13 = 2;
    value_14 = (uint32)value_45 == 0 ? -1 : 0x186A0;
    if ((value_9 & 0x40) == 0)
        value_13 = value_12;
    value_47 = value_13;
    if (value_8 && (!(uint32)((int64 (*)())png_muldiv)(&png_reciprocal2_2, value_14, AT(uint32, value_2, 1080), 100000, amount_1, amount_2,
                                                       amount_3) ||
                    png_gamma_significant(png_reciprocal2_2))) {
        value_15 = value_47;
        if (value_47 == 1)
            value_15 = 0;
        value_16 = (value_47 == 1) + 1;
        value_47 = value_15;
        if ((value_9 & 4) != 0) {
        LABEL_24:
            if ((uint32)value_45)
                png_set_expand_16(value_2);
            else
                png_set_scale_16(value_2);
            value_17 = value_9 & 0xFFFFFFBB;
            if ((value_17 & 1) == 0)
                goto LABEL_40;
        LABEL_28:
            if (value_11) {
                if (!value_16) {
                    if ((uint32)value_45) {
                        value_37 = value_47;
                        png_set_strip_16(value_2);
                        value_21 = value_37;
                        value_20 = 0;
                        value_19 = 0;
                    } else {
                        pointer_4 = pointer_5[4];
                        if (pointer_4) {
                            buffer_1[0] = 0;
                            value_38 = value_47;
                            value_20 = 0;
                            value_41 = *(uint8 *)pointer_4;
                            value_42 = *((uint8 *)pointer_4 + 1);
                            value_43 = *((uint8 *)pointer_4 + 2);
                            value_44 = value_42;
                            png_set_background_fixed(value_2, buffer_1, 1, 0, 0);
                            value_21 = value_38;
                            value_19 = 0;
                        } else {
                            value_19 = 1;
                            value_20 = 0;
                            value_21 = 2;
                        }
                    }
                    goto LABEL_37;
                }
                value_19 = 0;
                value_20 = 2;
            } else {
                value_18 = -1;
                if (!(uint32)value_45)
                    value_18 = 255;
                if ((value_40 & 0x20) != 0)
                    value_17 &= 0xFFFFFF9F;
                png_set_filler(value_2, value_18, ((uint8)(value_40 & 0x20) >> 5) ^ 1);
                value_19 = 0;
                value_20 = value_16;
            }
            value_21 = value_47;
        LABEL_37:
            value_17 &= ~1u;
            value_46 = value_19;
            goto LABEL_41;
        }
    } else {
        value_16 = 0;
        if ((value_9 & 4) != 0)
            goto LABEL_24;
    }
    value_17 = value_9 & 0xFFFFFFBF;
    if ((value_17 & 1) != 0)
        goto LABEL_28;
LABEL_40:
    value_21 = value_47;
    value_46 = 0;
    value_20 = value_16;
LABEL_41:
    png_set_alpha_mode_fixed(value_2, value_21, value_14);
    if ((value_17 & 0x10) != 0) {
        value_22 = value_40;
        if ((value_40 & 2) != 0)
            png_set_bgr(value_2);
        else
            value_22 = value_40 & 0xFFFFFFED;
        value_17 &= ~0x10u;
        if ((value_17 & 0x20) == 0)
            goto LABEL_53;
    LABEL_48:
        if ((value_22 & 1) != 0) {
            if (value_20 != 2)
                png_set_swap_alpha(value_2);
        } else {
            value_22 &= 0xFFFFFFDE;
        }
        value_17 &= ~0x20u;
        goto LABEL_53;
    }
    value_22 = value_40;
    if ((value_17 & 0x20) != 0)
        goto LABEL_48;
LABEL_53:
    if ((uint32)value_45)
        png_set_swap(value_2);
    value_47 = value_20;
    if (value_17) {
        text = "png_read_image: unsupported transformation";
        goto LABEL_104;
    }
    png_set_interlace_handling_2 = 0;
    png_set_keep_unknown_chunks((void *)value_2, 1, 0, 0xFFFFFFFFLL);
    png_set_keep_unknown_chunks((void *)value_2, 0, "bKGD", 6);
    value_23 = value_47;
    if (value_47 != 2 && !value_46)
        png_set_interlace_handling_2 = png_set_interlace_handling(value_2);
    if ((AT(uint8, value_2, 200) & 0x40) != 0) {
        png_app_error(value_2, "png_read_update_info/png_start_read_image: duplicate call");
    } else {
        png_read_start_row(value_2, amount_1);
        png_read_transform_info((void *)value_2, value_39);
    }
    value_24 = value_46;
    value_25 = AT(uint8, value_39, 37) & 2;
    if ((AT(uint8, value_39, 37) & 4) != 0) {
        if (!value_46)
            value_25 |= (value_23 ^ 2 | value_22 & 1) != 0;
    } else if (value_46) {
        text = "png_image_read: alpha channel lost";
        goto LABEL_104;
    }
    value_26 = value_25 + (value_22 & 0x40);
    value_27 = value_26 + 4;
    value_28 = AT(uint32, value_2, 204);
    if (AT(uint8, value_39, 36) != 16)
        value_27 = value_26;
    value_29 = ((16 * (uint8)value_28) & 0x10) + value_27;
    value_30 = value_29 + 32;
    value_31 = value_29 + 32;
    if ((value_22 & 0x20) == 0)
        value_31 = value_29;
    if (value_23 != 2)
        value_31 = value_29;
    if ((value_28 & 0x20000) != 0)
        goto LABEL_78;
    if ((value_28 & 0x1000000) == 0) {
        value_30 = value_31;
        goto LABEL_79;
    }
    if (AT(char, value_2, 200) >= 0) {
    LABEL_78:
        if (value_23 == 2) {
            text = "unexpected alpha swap transformation";
        LABEL_104:
            png_error(value_2, text);
        }
    } else {
        value_30 = value_31;
    }
LABEL_79:
    if (value_30 != value_22) {
        text = "png_read_image: invalid transformations";
        goto LABEL_104;
    }
    value_32 = (int64)pointer_5;
    value_33 = *((int *)pointer_5 + 4);
    pointer_3 = pointer_5[1];
    value_34 = value_33 << ((uint32)value_45 >> 2);
    if (value_33 < 0)
        pointer_3 = (int64 **)((char *)pointer_3 - value_34 * (uint32)(*((uint32 *)pointer_6 + 4) - 1));
    pointer_5[6] = pointer_3;
    AT(uint64, value_32, 56) = value_34;
    if (value_24) {
        rowbytes = png_get_rowbytes(value_2, value_39);
        png_malloc_2 = png_malloc(value_2, rowbytes);
        AT(uint64, value_32, 40) = png_malloc_2;
        current_png_image_read_composite = png_image_read_composite;
    LABEL_93:
        png_safe_execute_2 = png_safe_execute(pointer_6, current_png_image_read_composite, value_32);
        AT(uint64, value_32, 40) = 0;
        png_free((void *)value_2, png_malloc_2);
        return png_safe_execute_2;
    }
    if (value_47 == 2) {
        png_get_rowbytes_2 = png_get_rowbytes(value_2, value_39);
        png_malloc_2 = png_malloc(value_2, png_get_rowbytes_2);
        current_png_image_read_composite = (int64 (*)(int64))png_image_read_background;
        AT(uint64, value_32, 40) = png_malloc_2;
        goto LABEL_93;
    }
    png_safe_execute_2 = 1;
    if (png_set_interlace_handling_2 > 0) {
        do {
            value_35 = *((uint32 *)pointer_6 + 4);
            if (value_35) {
                value_36 = (int64)pointer_5[6];
                do {
                    png_read_row(value_2, value_36, 0);
                    value_36 += value_34;
                    --value_35;
                } while (value_35);
            }
        } while (png_set_interlace_handling_2-- >= 2);
        return 1;
    }
    return png_safe_execute_2;
}

// Writes one colour map entry.
int64 png_create_colormap_entry(uint32 *pointer_1, uint32 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, uint32 arg_5) {
    uint32 value_1, value_7, value_11, value_16, value_19, value_20, value_21, value_28, value_31, value_35, png_gamma_16bit_correct_3,
        value_38, value_39, value_40;
    int value_2, value_4, png_reciprocal2_2, value_9, value_13, value_15, value_17, value_23, value_42;
    bool value_3, value_30, value_36, value_37;
    int64 value_5, value_6, value_8, value_12, value_18, result, value_24, value_25, value_26, value_27, value_29, value_32, value_34,
        value_41;
    int64 png_gamma_16bit_correct_4;
    int16 value_10, value_14;
    uint16 png_gamma_16bit_correct_2;
    BOOL value_22;
    int64 value_33;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int64 *pointer_4;
    char *text;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;

    pointer_2 = *(uint32 **)pointer_1;
    value_1 = arg_4;
    pointer_3 = pointer_1;
    value_41 = arg_3;
    value_2 = *(uint32 *)(*(uint64 *)pointer_1 + 20LL);
    value_3 = (value_2 & 2) == 0 && ((uint32)arg_3 ^ arg_2 | arg_4 ^ (uint32)arg_3) != 0;
    if (arg_1 >= 0x100) {
        pointer_4 = *(int64 **)pointer_2;
        text = "color-map index out of range";
        goto LABEL_54;
    }
    value_4 = value_42;
    if (value_42 != 3)
        goto LABEL_12;
    value_4 = pointer_1[16];
    if (value_4)
        goto LABEL_12;
    value_36 = value_3;
    value_35 = arg_2;
    value_39 = arg_5;
    pointer_6 = *(uint32 **)pointer_1;
    png_reciprocal2_2 = *(uint32 *)(**(uint64 **)pointer_2 + 1080LL);
    if (!png_gamma_significant(png_reciprocal2_2)) {
        pointer_3 = pointer_1;
        arg_5 = value_39;
        arg_2 = value_35;
        pointer_2 = pointer_6;
        value_3 = value_36;
        pointer_1[16] = 4;
    LABEL_23:
        arg_2 *= 257;
        value_1 *= 257;
        value_6 = (uint32)(257 * value_41);
    LABEL_24:
        arg_5 *= 257;
        if (value_3) {
        LABEL_25:
            value_15 = 6968 * arg_2 + 23434 * value_6 + 2366 * value_1;
            if ((value_2 & 4) != 0) {
                value_4 = 2;
                value_1 = (uint32)(value_15 + 0x4000) >> 15;
            } else {
                value_16 = ((value_15 + 128) & 0xFFFFFF00) - ((uint32)(value_15 + 128) >> 8) + 64;
                value_17 = (value_16 >> 7) & 0x7FFF;
                value_18 = value_16 >> 22;
                value_19 = value_17 * png_data_3499130[value_18];
                value_4 = 1;
                value_1 = (uint8)((uint16)(png_data_3498d30[value_18] + (value_19 >> 12)) >> 8);
                arg_5 = (255 * arg_5 + 32895) >> 16;
            }
            arg_2 = value_1;
            value_41 = value_1;
        } else {
        LABEL_16:
            value_4 = 2;
            value_41 = value_6;
            if ((value_2 & 4) == 0) {
                value_7 = (uint8)((uint16)(png_data_3498d30[(255 * arg_2) >> 15] +
                                           ((((255 * arg_2) & 0x7FFF) * png_data_3499130[(255 * arg_2) >> 15]) >> 12)) >>
                                  8);
                value_8 = (255 * value_1) >> 15;
                value_41 =
                    (uint8)((uint16)(png_data_3498d30[(uint32)(255 * value_6) >> 15] +
                                     ((((255 * (uint32)value_6) & 0x7FFF) * (uint32)png_data_3499130[(uint32)(255 * value_6) >> 15]) >>
                                      12)) >>
                            8);
                value_4 = 1;
                value_9 = png_data_3499130[value_8];
                value_10 = png_data_3498d30[value_8];
                arg_2 = value_7;
                value_1 = (uint8)((uint16)(value_10 + ((((255 * value_1) & 0x7FFF) * value_9) >> 12)) >> 8);
                arg_5 = (255 * arg_5 + 32895) >> 16;
            }
        }
        goto LABEL_29;
    }
    if (png_reciprocal2_2 <= 99999 && (!png_reciprocal2_2 || !png_gamma_significant((11 * png_reciprocal2_2 + 2) / 5))) {
        pointer_3 = pointer_1;
        arg_5 = value_39;
        arg_2 = value_35;
        pointer_2 = pointer_6;
        value_3 = value_36;
        pointer_1[16] = 1;
    LABEL_13:
        value_4 = 1;
        if (!value_3 && (value_2 & 4) == 0)
            goto LABEL_29;
        arg_2 = png_data_3498b30[arg_2];
        value_6 = png_data_3498b30[(uint32)value_41];
        value_1 = png_data_3498b30[value_1];
        goto LABEL_24;
    }
    value_5 = (uint32)png_reciprocal2_2;
    pointer_1[16] = 3;
    pointer_3 = pointer_1;
    pointer_1[17] = png_reciprocal(value_5);
    arg_5 = value_39;
    arg_2 = value_35;
    pointer_2 = pointer_6;
    value_3 = value_36;
    value_4 = pointer_1[16];
LABEL_12:
    switch (value_4) {
    case 1:
        goto LABEL_13;
    case 2:
        value_6 = value_41;
        if (!value_3)
            goto LABEL_16;
        goto LABEL_25;
    case 3:
        pointer_5 = pointer_3;
        value_11 = pointer_3[17];
        value_38 = arg_1;
        pointer_7 = pointer_2;
        value_40 = arg_5;
        value_37 = value_3;
        png_gamma_16bit_correct_3 = (uint16)((int64 (*)())png_gamma_16bit_correct)(257 * arg_2, value_11);
        png_gamma_16bit_correct_4 = (uint16)((int64 (*)())png_gamma_16bit_correct)((uint32)(257 * value_41), value_11);
        png_gamma_16bit_correct_2 = ((int64 (*)())png_gamma_16bit_correct)(257 * value_1, value_11);
        value_3 = value_37;
        value_1 = png_gamma_16bit_correct_2;
        if (value_37 || (value_2 & 4) != 0) {
            arg_5 = value_40;
            value_6 = png_gamma_16bit_correct_4;
            arg_2 = png_gamma_16bit_correct_3;
            pointer_3 = pointer_5;
            pointer_2 = pointer_7;
            goto LABEL_24;
        }
        pointer_3 = pointer_5;
        pointer_2 = pointer_7;
        value_12 = (255 * (uint32)png_gamma_16bit_correct_2) >> 15;
        value_41 = (uint8)((uint16)(png_data_3498d30[(uint32)(255 * png_gamma_16bit_correct_4) >> 15] +
                                    ((((255 * (uint32)png_gamma_16bit_correct_4) & 0x7FFF) *
                                      (uint32)png_data_3499130[(uint32)(255 * png_gamma_16bit_correct_4) >> 15]) >>
                                     12)) >>
                           8);
        value_4 = 1;
        value_13 = png_data_3499130[value_12];
        value_14 = png_data_3498d30[value_12];
        arg_2 =
            (uint8)((uint16)(png_data_3498d30[(255 * png_gamma_16bit_correct_3) >> 15] +
                             ((((255 * png_gamma_16bit_correct_3) & 0x7FFF) * png_data_3499130[(255 * png_gamma_16bit_correct_3) >> 15]) >>
                              12)) >>
                    8);
        arg_5 = value_40;
        LOW16(value_13) = value_14 + ((((255 * value_1) & 0x7FFF) * value_13) >> 12);
        arg_1 = value_38;
        value_1 = BYTE1(value_13);
        break;
    case 4:
        goto LABEL_23;
    default:
        break;
    }
LABEL_29:
    if (value_4 != ((uint8)(value_2 & 4) >> 2) + 1) {
        pointer_4 = *(int64 **)pointer_2;
        text = "bad encoding (internal error)";
    LABEL_54:
        png_error(*pointer_4, text);
    }
    value_20 = arg_2;
    value_21 = pointer_2[5];
    result = value_21 & 0x21;
    value_22 = result == 33;
    value_23 = value_21 & 3;
    value_24 = (value_21 >> 3) & 2;
    value_25 = arg_1 * (value_23 + 1);
    value_26 = *((uint64 *)pointer_3 + 3);
    if ((value_2 & 4) != 0) {
        value_27 = value_26 + 2 * value_25;
        switch (value_23) {
        case 0:
            goto LABEL_33;
        case 1:
            *(uint16 *)(value_27 + 2LL * ((uint32)result != 33)) = arg_5;
        LABEL_33:
            if (arg_5 > 0xFFFE) {
                LOW16(value_28) = value_41;
            } else if (arg_5) {
                value_28 = (arg_5 * (uint32)value_41 + 0x7FFF) / 0xFFFF;
            } else {
                LOW16(value_28) = 0;
            }
            *(uint16 *)(value_27 + 2LL * ((uint32)result == 33)) = value_28;
            return result;
        case 2:
            goto LABEL_40;
        case 3:
            *(uint16 *)(value_27 + 6 * (uint32)((uint32)result != 33)) = arg_5;
        LABEL_40:
            if (arg_5 > 0xFFFE) {
                LOW16(value_31) = value_41;
            } else if (arg_5) {
                value_1 = (arg_5 * value_1 + 0x7FFF) / 0xFFFF;
                value_20 = (arg_5 * value_20 + 0x7FFF) / 0xFFFF;
                value_31 = (arg_5 * (uint32)value_41 + 0x7FFF) / 0xFFFF;
            } else {
                LOW16(value_1) = 0;
                LOW16(value_31) = 0;
                LOW16(value_20) = 0;
            }
            value_33 = (uint32)result == 33;
            value_34 = value_22 | (uint32)value_24;
            result = (uint32)value_34 ^ 2;
            *(uint16 *)(value_27 + 2 * result) = value_1;
            *(uint16 *)(value_27 + 2 * value_33 + 2) = value_31;
            *(uint16 *)(value_27 + 2 * value_34) = value_20;
            break;
        }
    } else {
        value_29 = value_25 + value_26;
        switch (value_23) {
        case 0:
            goto LABEL_38;
        case 1:
            *(uint8 *)(value_29 + ((uint32)result != 33)) = arg_5;
        LABEL_38:
            value_30 = (uint32)result == 33;
            result = value_41;
            AT(uint8, value_29, value_30) = value_41;
            return result;
        case 2:
            goto LABEL_45;
        case 3:
            *(uint8 *)(value_29 + 3LL * ((uint32)result != 33)) = arg_5;
        LABEL_45:
            value_32 = (uint32)result == 33;
            result = value_24 | value_32;
            *(uint8 *)(value_29 + ((value_24 | value_22) ^ 2)) = value_1;
            *(uint8 *)(value_32 + value_29 + 1) = value_41;
            *(uint8 *)(value_29 + (value_24 | value_32)) = value_20;
            break;
        }
    }
    return result;
}

// Fills a gray with alpha colour map.
int64 make_ga_colormap(int arg_1) {
    int value_1;
    uint32 value_2, value_4, value_5;
    int64 value_3;
    bool value_6;

    value_2 = 0;
    LOW16(value_1) = 115;
    do {
        value_3 = (((7093 * (uint32)(uint16)value_1) >> 16) + ((uint16)(value_1 - ((7093 * (uint32)(uint16)value_1) >> 16)) >> 1)) >> 7;
        png_create_colormap_entry(
            *(uint32 **)&arg_1, value_2, value_3, value_3,
            (((7093 * (uint32)(uint16)value_1) >> 16) + ((uint16)(value_1 - ((7093 * (uint32)(uint16)value_1) >> 16)) >> 1)) >> 7, 0xFFu);
        value_1 += 256;
        ++value_2;
    } while (value_2 != 231);
    png_create_colormap_entry(*(uint32 **)&arg_1, 0xE7u, 0xFFu, 255, 0xFFu, 0);
    value_4 = 232;
    value_5 = 51;
    do {
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4, 0, 0, 0, value_5);
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4 + 1, 0x33u, 51, 0x33u, value_5);
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4 + 2, 0x66u, 102, 0x66u, value_5);
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4 + 3, 0x99u, 153, 0x99u, value_5);
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4 + 4, 0xCCu, 204, 0xCCu, value_5);
        png_create_colormap_entry(*(uint32 **)&arg_1, value_4 + 5, 0xFFu, 255, 0xFFu, value_5);
        value_5 += 51;
        value_6 = value_4 == 250;
        value_4 += 6;
    } while (!value_6);
    return 256;
}

// Fills the 216 colour cube.
int64 make_rgb_colormap(int arg_1) {
    int value_1, value_6;
    uint32 value_2, value_3, value_4, value_5;

    value_1 = 0;
    value_2 = 0;
    do {
        value_3 = 51 * value_1;
        value_4 = 0;
        value_6 = value_1;
        do {
            value_5 = value_2;
            png_create_colormap_entry(*(uint32 **)&arg_1, value_2, value_3, value_4, 0, 0xFFu);
            png_create_colormap_entry(*(uint32 **)&arg_1, value_2 + 1, value_3, value_4, 0x33u, 0xFFu);
            png_create_colormap_entry(*(uint32 **)&arg_1, value_2 + 2, value_3, value_4, 0x66u, 0xFFu);
            png_create_colormap_entry(*(uint32 **)&arg_1, value_2 + 3, value_3, value_4, 0x99u, 0xFFu);
            png_create_colormap_entry(*(uint32 **)&arg_1, value_2 + 4, value_3, value_4, 0xCCu, 0xFFu);
            value_2 += 6;
            png_create_colormap_entry(*(uint32 **)&arg_1, value_5 + 5, value_3, value_4, 0xFFu, 0xFFu);
            value_4 += 51;
        } while (value_4 != 306);
        value_1 = value_6 + 1;
    } while (value_6 != 5);
    return value_2;
}

// Converts a component to linear according to its encoding.
int64 decode_gamma(uint32 *pointer_1, uint32 arg_1, int arg_2) {
    uint32 value_1;
    int png_reciprocal2_2;

    value_1 = arg_1;
    if (arg_2 == 3)
        arg_2 = pointer_1[16];
    if (arg_2) {
    LABEL_9:
        switch (arg_2) {
        case 1:
            return png_data_3498b30[arg_1];
        case 2:
            return value_1;
        case 3:
            return (uint16)((int64 (*)())png_gamma_16bit_correct)(257 * arg_1, (uint32)pointer_1[17]);
        case 4:
            return 257 * arg_1;
        default:
            png_error(***(uint64 ***)pointer_1, "unexpected encoding (internal error)");
        }
    }
    png_reciprocal2_2 = *(uint32 *)(***(uint64 ***)pointer_1 + 1080LL);
    if (png_gamma_significant(png_reciprocal2_2)) {
        if (png_reciprocal2_2 > 99999 || png_reciprocal2_2 && png_gamma_significant((11 * png_reciprocal2_2 + 2) / 5)) {
            pointer_1[16] = 3;
            pointer_1[17] = png_reciprocal((uint32)png_reciprocal2_2);
            arg_2 = pointer_1[16];
            goto LABEL_9;
        }
        pointer_1[16] = 1;
        return png_data_3498b30[arg_1];
    } else {
        pointer_1[16] = 4;
        return 257 * arg_1;
    }
}

// Reads rows and maps pixels to colour map indexes.
int64 png_image_read_and_map(int64 ***pointer_1) {
    uint32 value_1, value_3, value_4, value_6, value_9, value_11, value_22, value_25, value_27;
    int value_2, value_10, value_24, value_26;
    char value_5, value_13, value_15, value_17, value_18, value_19, value_20;
    int64 value_7, value_21, value_23;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    uint64 value_8;
    int16 value_12;
    uint8 value_14, value_16;
    int64 **pointer_2;
    int64 **pointer_3;
    char *text_1;
    char *text_2;
    int64 **pointer_4;
    int64 **pointer_5;

    pointer_2 = *pointer_1;
    value_26 = 1;
    value_23 = ***pointer_1;
    if (AT(uint8, value_23, 508)) {
        if (AT(uint8, value_23, 508) != 1)
            png_error(value_23, "unknown interlace type");
        value_26 = 7;
    }
    value_1 = 0;
    value_21 = *((uint32 *)pointer_2 + 3);
    value_25 = *((uint32 *)pointer_2 + 4);
    value_2 = *((uint32 *)pointer_1 + 18) - 1;
    pointer_4 = pointer_1[6];
    pointer_5 = pointer_1[7];
    do {
        value_3 = 0;
        value_24 = 1;
        value_27 = 0;
        value_22 = value_1;
        value_4 = 1;
        if (AT(uint8, value_23, 508) != 1)
            goto LABEL_13;
        value_5 = 3;
        if (value_1 >= 2)
            value_5 = (7 - value_1) >> 1;
        value_27 = ((value_1 & 1) << (3 - ((value_1 + 1) >> 1))) & 7;
        if (((uint32)value_21 + ~(-1 << value_5) - value_27) >> value_5) {
            value_4 = 1 << ((7 - value_1) >> 1);
            value_3 = (!(value_1 & 1) << (3 - (value_1 >> 1))) & 7;
            value_6 = 8u >> ((value_1 - 1) >> 1);
            if (value_1 < 3)
                value_6 = 8;
            value_24 = value_6;
        LABEL_13:
            if (value_3 < value_25) {
                value_7 = value_4;
                do {
                    pointer_3 = pointer_1[5];
                    png_read_row(value_23, pointer_3, 0);
                    vector_1 = v_pbroadcastw((Vec128)0x82u);
                    text_1 = (char *)pointer_4 + (uint64)pointer_5 * value_3;
                    value_8 = (uint64)&text_1[value_21];
                    text_2 = &text_1[value_27];
                    switch (value_2) {
                    case 0:
                        if (value_27 < (uint32)value_21) {
                            do {
                                value_10 = *(uint8 *)pointer_3;
                                value_11 = *((uint8 *)pointer_3 + 1);
                                if (value_11 >= 0xE6) {
                                    value_9 = (uint32)(231 * value_10 + 128) >> 8;
                                } else {
                                    LOW8(value_9) = -25;
                                    if ((uint8)value_11 >= 0x1Au)
                                        value_9 = ((uint32)(5 * value_10 + 130) >> 8) + 6 * ((5 * value_11 + 130) >> 8) + 226;
                                }
                                *text_2 = value_9;
                                text_2 += value_7;
                                pointer_3 = (int64 **)((char *)pointer_3 + 2);
                            } while ((uint64)text_2 < value_8);
                        }
                        break;
                    case 1:
                        if (value_27 < (uint32)value_21) {
                            do {
                                value_20 = *(uint8 *)pointer_3;
                                if (*(uint8 *)pointer_3 == 0xFE)
                                    value_20 = -1;
                                if (!*((uint8 *)pointer_3 + 1))
                                    value_20 = -2;
                                pointer_3 = (int64 **)((char *)pointer_3 + 2);
                                *text_2 = value_20;
                                text_2 += value_7;
                            } while ((uint64)text_2 < value_8);
                        }
                        break;
                    case 2:
                        if (value_27 < (uint32)value_21) {
                            do {
                                vector_2 = v_pmovzxbw((Vec128) * (uint16 *)pointer_3);
                                vector_3 = v_paddw(v_paddw(vector_2, v_psllw(vector_2, 2)), vector_1);
                                value_12 = *((uint8 *)pointer_3 + 2);
                                pointer_3 = (int64 **)((char *)pointer_3 + 3);
                                *text_2 = 6 * (6 * vector_3.m128i_i8[1] + vector_3.m128i_i8[3]) + ((uint16)(5 * value_12 + 130) >> 8);
                                text_2 += value_7;
                            } while ((uint64)text_2 < value_8);
                        }
                        break;
                    case 3:
                        if (value_27 < (uint32)value_21) {
                            do {
                                value_14 = *((uint8 *)pointer_3 + 3);
                                if (value_14 >= 0xC4u) {
                                    vector_4 = v_pmovzxbw((Vec128) * (uint16 *)pointer_3);
                                    vector_5 = v_paddw(v_paddw(vector_4, v_psllw(vector_4, 2)), vector_1);
                                    value_13 = 6 * (6 * vector_5.m128i_i8[1] + vector_5.m128i_i8[3]) +
                                               ((uint16)(5 * *((uint8 *)pointer_3 + 2) + 130) >> 8);
                                } else {
                                    value_13 = -40;
                                    if (value_14 >= 0x40u) {
                                        value_15 = *(uint8 *)pointer_3;
                                        value_16 = *(uint8 *)pointer_3 & 0x40;
                                        value_17 = 9 * (*(char *)pointer_3 < 0) - 39 + 9;
                                        if (!value_16)
                                            value_17 = 9 * (*(char *)pointer_3 < 0) - 39;
                                        value_18 = value_17 + 3;
                                        if (value_15 >= 0)
                                            value_18 = value_17;
                                        value_19 = value_18 + 3;
                                        if (!value_16)
                                            value_19 = value_18;
                                        value_13 = value_19 + ((uint8)value_15 >> 7) + (value_16 >> 6);
                                    }
                                }
                                *text_2 = value_13;
                                pointer_3 = (int64 **)((char *)pointer_3 + 4);
                                text_2 += value_7;
                            } while ((uint64)text_2 < value_8);
                        }
                        break;
                    default:
                        break;
                    }
                    value_3 += value_24;
                } while (value_3 < value_25);
            }
        }
        value_1 = value_22 + 1;
    } while (value_22 + 1 != value_26);
    return 1;
}

// Reads rows and composes them onto the output.
int64 png_image_read_composite(int64 arg_1) {
    uint32 value_1, value_5, value_6, value_8, value_16, value_20, value_23, value_25, value_27;
    int64 value_2, value_3, value_4, value_9, value_10, value_11, i, value_17, value_18, value_19, value_22;
    char value_7, value_14;
    uint64 value_12, value_13;
    int value_15, value_21, value_24, value_26, value_28;
    int64 **pointer_1;

    pointer_1 = *(int64 ***)arg_1;
    value_26 = 1;
    value_22 = ***(uint64 ***)arg_1;
    if (AT(uint8, value_22, 508)) {
        if (AT(uint8, value_22, 508) != 1)
            png_error(value_22, "unknown interlace type");
        value_26 = 7;
    }
    value_1 = 0;
    value_2 = *((uint32 *)pointer_1 + 5) & 2;
    value_25 = *((uint32 *)pointer_1 + 4);
    value_21 = *((uint32 *)pointer_1 + 3);
    value_3 = (uint32)(value_2 + 2);
    value_4 = value_2 | 1;
    value_18 = AT(uint64, arg_1, 56);
    value_19 = (uint32)(value_21 * value_4);
    do {
        value_5 = 0;
        value_24 = 1;
        value_27 = 0;
        value_20 = value_1;
        value_6 = value_4;
        if (AT(uint8, value_22, 508) != 1)
            goto LABEL_13;
        value_7 = 3;
        if (value_1 >= 2)
            value_7 = (7 - value_1) >> 1;
        value_28 = ((value_1 & 1) << (3 - ((value_1 + 1) >> 1))) & 7;
        if ((uint32)(value_21 + ~(-1 << value_7) - value_28) >> value_7) {
            value_6 = (uint32)value_4 << ((7 - value_1) >> 1);
            value_27 = value_4 * value_28;
            value_5 = (!(value_1 & 1) << (3 - (value_1 >> 1))) & 7;
            value_8 = 8u >> ((value_1 - 1) >> 1);
            if (value_1 < 3)
                value_8 = 8;
            value_24 = value_8;
        LABEL_13:
            if (value_5 < value_25) {
                value_17 = value_6;
                do {
                    value_23 = value_5;
                    value_9 = value_3;
                    value_10 = AT(uint64, arg_1, 40);
                    png_read_row(value_22, value_10, 0);
                    value_3 = value_9;
                    if (value_27 < (uint32)value_19) {
                        value_11 = AT(uint64, arg_1, 48) + value_18 * value_5;
                        value_12 = value_11 + value_19;
                        value_13 = value_27 + value_11;
                        do {
                            value_14 = AT(uint8, value_10, value_4);
                            if (value_14) {
                                for (i = 0; i != value_4; ++i) {
                                    value_15 = AT(uint8, value_10, i);
                                    if (value_14 != -1) {
                                        value_16 = 0xFFFF * value_15 + (uint8)~value_14 * png_data_3498b30[AT(uint8, value_13, i)];
                                        LOW8(value_15) = (uint16)(png_data_3498d30[value_16 >> 15] +
                                                                  (((value_16 & 0x7FFF) * png_data_3499130[value_16 >> 15]) >> 12)) >>
                                                         8;
                                    }
                                    AT(uint8, value_13, i) = value_15;
                                }
                            }
                            value_13 += value_17;
                            value_10 += value_9;
                        } while (value_13 < value_12);
                    }
                    value_5 += value_24;
                } while (value_24 + value_23 < value_25);
            }
        }
        value_1 = value_20 + 1;
    } while (value_20 + 1 != value_26);
    return 1;
}

// Reads rows and composes them onto a background.
int64 png_image_read_background(uint32 **pointer_1) {
    int value_1, value_4, value_12, value_15, value_21, value_24, value_34, value_39, value_40, value_41, value_47, value_49;
    int64 value_2, value_11, value_18, value_32, value_36, value_42, value_44, value_46;
    uint32 value_3, value_5, value_6, value_7, value_9, value_13, value_17, value_19, value_23, value_27, value_28, value_29, value_31,
        value_35;
    uint32 value_37, value_43, value_45, value_48;
    char value_8, value_16, value_22, value_30;
    uint8 value_10;
    uint64 value_14, value_20, value_33, value_38;
    int64 value_25, value_26;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint8 *pointer_5;
    char *text_1;
    char *text_2;
    uint32 *pointer_6;
    uint8 *pointer_7;
    char *text_3;
    char *text_4;
    uint32 *pointer_8;
    uint32 *pointer_9;
    char *text;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;

    pointer_2 = *pointer_1;
    value_46 = **(uint64 **)*pointer_1;
    value_1 = AT(uint32, value_46, 204);
    if ((value_1 & 0x600000) == 0) {
        text = "lost rgb to gray";
        goto LABEL_67;
    }
    if ((value_1 & 0x80u) != 0) {
        text = "unexpected compose";
        goto LABEL_67;
    }
    value_2 = *(uint64 *)(*(uint64 *)*pointer_1 + 8LL);
    value_45 = pointer_2[4];
    value_42 = pointer_2[3];
    if ((uint8)png_get_channels(value_46, value_2) != 2) {
        text = "lost/gained channels";
        goto LABEL_67;
    }
    value_3 = pointer_2[5];
    if ((value_3 & 5) == 1) {
        text = "unexpected 8-bit transformation";
        goto LABEL_67;
    }
    value_41 = 1;
    if (AT(uint8, value_46, 508)) {
        if (AT(uint8, value_46, 508) != 1) {
            text = "unknown interlace type";
            goto LABEL_67;
        }
        value_41 = 7;
    }
    value_4 = AT(uint8, value_2, 36);
    if (value_4 != 16) {
        if (value_4 == 8) {
            value_5 = 0;
            pointer_10 = pointer_1[6];
            pointer_11 = pointer_1[7];
            while (1) {
                value_6 = 0;
                value_47 = 1;
                value_43 = 0;
                value_7 = 1;
                if (AT(uint8, value_46, 508) == 1) {
                    value_8 = 3;
                    if (value_5 >= 2)
                        value_8 = (7 - value_5) >> 1;
                    value_43 = ((value_5 & 1) << (3 - ((value_5 + 1) >> 1))) & 7;
                    if (!(((uint32)value_42 + ~(-1 << value_8) - value_43) >> value_8))
                        goto LABEL_11;
                    value_7 = 1 << ((7 - value_5) >> 1);
                    value_6 = (!(value_5 & 1) << (3 - (value_5 >> 1))) & 7;
                    value_9 = 8u >> ((value_5 - 1) >> 1);
                    if (value_5 < 3)
                        value_9 = 8;
                    value_47 = value_9;
                }
                pointer_3 = pointer_1[4];
                if (pointer_3) {
                    if (value_6 < value_45) {
                        value_10 = *((uint8 *)pointer_3 + 1);
                        value_11 = value_7;
                        value_12 = png_data_3498b30[value_10];
                        do {
                            value_13 = value_6;
                            pointer_4 = pointer_1[5];
                            png_read_row(value_46, pointer_4, 0);
                            if (value_43 < (uint32)value_42) {
                                pointer_5 = (char *)pointer_4 + 1;
                                text_1 = (char *)pointer_10 + (uint64)pointer_11 * value_13;
                                value_14 = (uint64)&text_1[value_42];
                                text_2 = &text_1[value_43];
                                do {
                                    value_15 = (uint8)*pointer_5;
                                    value_16 = value_10;
                                    if (*pointer_5) {
                                        value_16 = *(pointer_5 - 1);
                                        if (value_15 != 255) {
                                            value_17 =
                                                value_15 * png_data_3498b30[(uint8) * (pointer_5 - 1)] + value_12 * (value_15 ^ 0xFF);
                                            value_16 = (uint16)(png_data_3498d30[value_17 >> 15] +
                                                                (((value_17 & 0x7FFF) * png_data_3499130[value_17 >> 15]) >> 12)) >>
                                                       8;
                                        }
                                    }
                                    *text_2 = value_16;
                                    text_2 += value_11;
                                    pointer_5 += 2;
                                } while ((uint64)text_2 < value_14);
                            }
                            value_6 = value_47 + value_13;
                        } while (value_47 + value_13 < value_45);
                    }
                } else if (value_6 < value_45) {
                    value_18 = value_7;
                    do {
                        value_19 = value_6;
                        pointer_6 = pointer_1[5];
                        png_read_row(value_46, pointer_6, 0);
                        if (value_43 < (uint32)value_42) {
                            pointer_7 = (char *)pointer_6 + 1;
                            text_3 = (char *)pointer_10 + (uint64)pointer_11 * value_19;
                            value_20 = (uint64)&text_3[value_42];
                            text_4 = &text_3[value_43];
                            do {
                                value_21 = (uint8)*pointer_7;
                                if (*pointer_7) {
                                    value_22 = *(pointer_7 - 1);
                                    if (value_21 != 255) {
                                        value_23 = value_21 * png_data_3498b30[(uint8) * (pointer_7 - 1)] +
                                                   png_data_3498b30[(uint8)*text_4] * (value_21 ^ 0xFF);
                                        value_22 = (uint16)(png_data_3498d30[value_23 >> 15] +
                                                            (((value_23 & 0x7FFF) * png_data_3499130[value_23 >> 15]) >> 12)) >>
                                                   8;
                                    }
                                    *text_4 = value_22;
                                }
                                text_4 += value_18;
                                pointer_7 += 2;
                            } while ((uint64)text_4 < value_20);
                        }
                        value_6 = value_47 + value_19;
                    } while (value_47 + value_19 < value_45);
                }
            LABEL_11:
                if (++value_5 == value_41)
                    return 1;
            }
        }
        text = "unexpected bit depth";
    LABEL_67:
        png_error(value_46, text);
    }
    value_24 = value_3 & 1;
    value_39 = value_24 + 1;
    pointer_12 = pointer_1[6];
    value_25 = (value_3 & 0x21) != 33;
    value_26 = (value_3 & 0x21) == 33;
    value_27 = 0;
    value_36 = (int64)pointer_1[7] / 2;
    value_38 = ((uint64)pointer_1[7] + ((uint64)pointer_1[7] >> 63)) & 0xFFFFFFFFFFFFFFFELL;
    value_44 = (uint32)(value_42 * (value_24 + 1));
    do {
        value_28 = 0;
        value_40 = 1;
        value_48 = 0;
        value_37 = value_27;
        value_29 = value_24 + 1;
        if (AT(uint8, value_46, 508) != 1)
            goto LABEL_48;
        value_30 = 3;
        if (value_27 >= 2)
            value_30 = (7 - value_27) >> 1;
        value_49 = ((value_27 & 1) << (3 - ((value_27 + 1) >> 1))) & 7;
        if ((uint32)(value_42 + ~(-1 << value_30) - value_49) >> value_30) {
            value_29 = value_39 << ((7 - value_27) >> 1);
            value_48 = value_39 * value_49;
            value_28 = (!(value_27 & 1) << (3 - (value_27 >> 1))) & 7;
            value_31 = 8u >> ((value_27 - 1) >> 1);
            if (value_27 < 3)
                value_31 = 8;
            value_40 = value_31;
        LABEL_48:
            if (value_28 < value_45) {
                value_32 = 2LL * value_29;
                pointer_8 = pointer_1[5];
                do {
                    png_read_row(value_46, pointer_8, 0);
                    pointer_8 = pointer_1[5];
                    if (value_48 < (uint32)value_44) {
                        value_33 = (uint64)pointer_12 + 2 * value_48 + value_28 * value_38;
                        pointer_9 = pointer_1[5];
                        do {
                            value_34 = *((uint16 *)pointer_9 + 1);
                            if (*((uint16 *)pointer_9 + 1)) {
                                value_35 = *(uint16 *)pointer_9;
                                if (value_34 != 0xFFFF)
                                    value_35 = (value_34 * value_35 + 0x7FFF) / 0xFFFF;
                            } else {
                                LOW16(value_35) = 0;
                            }
                            *(uint16 *)(value_33 + 2 * value_26) = value_35;
                            if (value_24)
                                *(uint16 *)(value_33 + 2 * value_25) = value_34;
                            value_33 += value_32;
                            ++pointer_9;
                        } while (value_33 < (uint64)pointer_12 + 2 * value_36 * value_28 + 2 * value_44);
                    }
                    value_28 += value_40;
                } while (value_28 < value_45);
            }
        }
        value_27 = value_37 + 1;
    } while (value_37 + 1 != value_41);
    return 1;
}

// Returns the bytes per row.
int64 png_get_rowbytes(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (arg_2)
            return AT(uint64, arg_2, 16);
    }
    return result;
}

// Returns the number of channels.
int64 png_get_channels(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (arg_2)
            return AT(uint8, arg_2, 41);
    }
    return result;
}

// Calls the read function.
int64 png_read_data(int64 arg_1) {
    int64 (*value_1)(void);

    value_1 = *(int64(**)(void))(arg_1 + 152);
    if (!value_1)
        png_error(arg_1, "Call to NULL read function");
    return value_1();
}

// Reads from a FILE.
void png_default_read_data(void *pointer_1, int64 arg_1, int64 arg_2) {
    if (pointer_1) {
        if (fread((void *)arg_1, 1u, arg_2, *((void **)pointer_1 + 20)) != arg_2)
            png_error(pointer_1, "Read Error");
    }
}

// Sets the read function.
int png_set_read_fn(uint64 *pointer_1, int64 arg_1, void (*arg_2)(void *, int64, int64)) {
    int result;

    if (pointer_1) {
        pointer_1[20] = arg_1;
        if (!arg_2)
            arg_2 = png_default_read_data;
        pointer_1[19] = arg_2;
        if (pointer_1[18]) {
            pointer_1[18] = 0;
            result = png_warning(pointer_1, "Can't set both read_data_fn and write_data_fn in the same structure");
        }
        pointer_1[69] = 0;
    }
    return result;
}

// Sets the background to compose onto.
void png_set_background_fixed(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5) {
    int value_1, value_2, value_4;
    uint32 value_3;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            value_2 = value_1 | 0x4000;
            AT(uint32, arg_1, 200) = value_2;
            if (arg_2) {
                if (arg_3) {
                    AT(uint32, arg_1, 200) = value_2 & 0xFFFFDFBF;
                    AT(uint64, arg_1, 532) = *(uint64 *)arg_2;
                    AT(uint16, arg_1, 540) = AT(uint16, arg_2, 8);
                    AT(uint32, arg_1, 528) = arg_5;
                    AT(uint8, arg_1, 524) = arg_3;
                    value_3 = AT(uint32, arg_1, 204) & 0xFF7BFE7F;
                    if (arg_4)
                        value_4 = value_3 | 0x40180;
                    else
                        value_4 = value_3 | 0x40080;
                    AT(uint32, arg_1, 204) = value_4;
                } else {
                    png_warning((void *)arg_1, "Application must supply a known background gamma");
                }
            }
        }
    }
}

// ============================================================================
//  Read Transforms
// ============================================================================

// Requests scaling 16 bit to 8 bit.
void png_set_scale_16(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint8, arg_1, 207) |= 4u;
        }
    }
}

// Requests cutting 16 bit to 8 bit.
void png_set_strip_16(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint8, arg_1, 206) |= 4u;
        }
    }
}

// Sets alpha handling and gamma.
int64 png_set_alpha_mode_fixed(int64 arg_1, int arg_2, int arg_3) {
    int64 result;
    int value_1, value_6;
    uint32 value_2, value_3, value_5;
    char value_4;
    char *text;

    if (!arg_1)
        return result;
    value_1 = AT(uint32, arg_1, 200);
    if ((value_1 & 0x40) != 0)
        return png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
    value_2 = 151724;
    AT(uint32, arg_1, 200) = value_1 | 0x4000;
    if (arg_3 > -3) {
        if (arg_3 == -2)
            goto LABEL_12;
        if (arg_3 != -1)
            goto LABEL_11;
        goto LABEL_10;
    }
    if (arg_3 == -100000) {
    LABEL_10:
        value_2 = 220000;
        AT(uint32, arg_1, 200) = value_1 | 0x5000;
        goto LABEL_12;
    }
    if (arg_3 != -50000) {
    LABEL_11:
        value_2 = arg_3;
        if ((uint32)(arg_3 - 10000001) <= 0xFF676D66)
            png_error(arg_1, "output gamma out of expected range");
    }
LABEL_12:
    LOW32(result) = png_reciprocal(value_2);
    switch (arg_2) {
    case 0:
        value_3 = AT(uint32, arg_1, 204) & 0xFF7FFFFF;
        value_4 = 1;
        goto LABEL_18;
    case 1:
        value_3 = AT(uint32, arg_1, 204) & 0xFF7FFFFF;
        value_2 = 100000;
        goto LABEL_17;
    case 2:
        value_3 = AT(uint32, arg_1, 204) & 0xFF7FFFFF;
        value_4 = 0;
        AT(uint32, arg_1, 204) = value_3;
        value_5 = AT(uint32, arg_1, 200) | 0x2000;
        goto LABEL_19;
    case 3:
        value_3 = AT(uint32, arg_1, 204) | 0x800000;
    LABEL_17:
        value_4 = 0;
    LABEL_18:
        AT(uint32, arg_1, 204) = value_3;
        value_5 = AT(uint32, arg_1, 200) & 0xFFFFDFFF;
    LABEL_19:
        AT(uint32, arg_1, 200) = value_5;
        value_6 = AT(uint32, arg_1, 1080);
        if (!value_6) {
            AT(uint32, arg_1, 1080) = result;
            AT(uint8, arg_1, 1154) |= 1u;
            value_6 = result;
        }
        AT(uint32, arg_1, 572) = value_2;
        if (value_4)
            return result;
        AT(uint16, arg_1, 540) = 0;
        AT(uint64, arg_1, 532) = 0;
        AT(uint32, arg_1, 528) = value_6;
        AT(uint8, arg_1, 524) = 2;
        AT(uint32, arg_1, 204) = value_3 & 0xFFFFFEFF;
        if ((value_3 & 0x80u) != 0) {
            text = "conflicting calls to set alpha mode and background";
        LABEL_27:
            png_error(arg_1, text);
        }
        result = value_3 & 0xFFFFFE7F | 0x80;
        AT(uint32, arg_1, 204) = result;
        break;
    default:
        text = "invalid alpha mode";
        goto LABEL_27;
    }
    return result;
}

// Requests expansion of palette, low depth and transparency.
void png_set_expand(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint32, arg_1, 204) |= 0x2001000u;
        }
    }
}

// Requests transparency as an alpha channel.
void png_set_tRNS_to_alpha(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint32, arg_1, 204) |= 0x2001000u;
        }
    }
}

// Requests expansion to 16 bit.
void png_set_expand_16(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint32, arg_1, 204) |= 0x2001200u;
        }
    }
}

// Requests gray to colour conversion.
void png_set_gray_to_rgb(int64 arg_1) {
    int value_1;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            png_app_error(arg_1, "invalid after png_start_read_image or png_read_update_info");
        } else {
            AT(uint32, arg_1, 200) = value_1 | 0x4000;
            AT(uint8, arg_1, 205) |= 0x50u;
        }
    }
}

// Requests colour to gray conversion.
uint64 png_set_rgb_to_gray_fixed(int64 arg_1, int arg_2, int arg_3, uint32 arg_4) {
    uint64 result;
    int value_1, value_2, value_3;
    char *text;

    if (arg_1) {
        value_1 = AT(uint32, arg_1, 200);
        if ((value_1 & 0x40) != 0) {
            text = "invalid after png_start_read_image or png_read_update_info";
            return png_app_error(arg_1, text);
        }
        if ((AT(uint8, arg_1, 196) & 1) == 0) {
            text = "invalid before the PNG header has been read";
            return png_app_error(arg_1, text);
        }
        AT(uint32, arg_1, 200) = value_1 | 0x4000;
        switch (arg_2) {
        case 3:
            value_2 = 0x200000;
            break;
        case 2:
            value_2 = 0x400000;
            break;
        case 1:
            value_2 = 6291456;
            break;
        default:
            png_error(arg_1, "invalid error action to rgb_to_gray");
        }
        value_3 = AT(uint32, arg_1, 204) | value_2;
        AT(uint32, arg_1, 204) = value_3;
        if (AT(uint8, arg_1, 511) == 3)
            AT(uint32, arg_1, 204) = value_3 | 0x1000;
        result = arg_3 | arg_4;
        if (((arg_3 | arg_4) & 0x80000000) != 0 || (int)(arg_4 + arg_3) > 100000) {
            if ((result & 0x80000000) == 0LL)
                result = png_app_warning(arg_1, "ignoring out of range rgb_to_gray coefficients");
            if (!AT(uint16, arg_1, 874) && !AT(uint16, arg_1, 876))
                AT(uint32, arg_1, 874) = 1535777592;
        } else {
            result = (175921861 * (uint64)((arg_3 << 10) & 0x7FFFFFF)) >> 39;
            AT(uint16, arg_1, 874) = result;
            AT(uint16, arg_1, 876) = (175921861 * (uint64)((arg_4 << 10) & 0x7FFFFFF)) >> 39;
            AT(uint8, arg_1, 873) = 1;
        }
    }
    return result;
}

// Prepares all read transformations. Careful: this C does not know where the original gets ymm0 from; the ELF
// uses the exact code.
int64 png_init_read_transformations(int64 arg_1) {
    Vec128 vector_1, vector_3, vector_4, vector_13, vector_14, vector_17, vector_26, vector_27, vector_30, vector_39, vector_40, vector_43;
    Vec256 vector_2, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_15, vector_16, vector_18,
        vector_19, vector_20;
    Vec256 vector_21, vector_22, vector_23, vector_24, vector_25, vector_28, vector_29, vector_31, vector_32, vector_33, vector_34,
        vector_35, vector_36, vector_37;
    Vec256 vector_38, vector_41, vector_42, vector_44;
    int64 value_1, value_2, value_7, value_8, value_9, value_18, value_19, value_20, i, value_22, value_26, value_27, value_31, value_32;
    int64 value_33, value_34, value_35, value_36, value_38, value_39, value_41, value_42, value_43, value_52, value_53, png_reciprocal2_5,
        value_56, value_58;
    int64 value_60, value_61, result, value_70, value_71, value_72, value_73, value_74, value_75, value_76, value_77, value_78, value_79,
        value_80;
    int64 value_83, value_84, value_85, value_86, value_87, value_88, value_89, value_90, value_91, value_94, value_95, value_96, value_97,
        value_98;
    int64 value_99, value_100, value_101;
    BOOL png_gamma_significant_2, png_gamma_significant_3, png_gamma_significant_4, png_gamma_significant_5, png_gamma_significant_6;
    uint32 value_3, value_4, value_11, value_21, value_29, value_30, png_reciprocal2_2, png_reciprocal2_4, png_reciprocal2_7;
    int16 value_5, value_13, value_14, value_16, value_17, value_24, value_25, value_40, value_49, value_55, value_62, value_63, value_64,
        value_65;
    int16 value_66;
    char value_6, png_gamma_8bit_correct_3, png_gamma_8bit_correct_4, value_57, value_103, value_104;
    int value_10, value_15, value_28, value_37, value_45, png_reciprocal_2, png_reciprocal2_3, png_reciprocal_3, value_46, value_47,
        png_reciprocal_4, value_50, value_51, png_gamma_8bit_correct_2;
    int value_54, value_59, value_68, value_81, value_92, png_reciprocal2_6, value_102;
    bool value_12;
    uint16 value_23, value_48, value_67;
    uint8 value_44;
    uint64 j;
    int32 value_69, value_82, value_93;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23;
    uint8 *pointer_1;
    uint8 *pointer_2;
    Vec128 *pointer_3;
    uint8 *pointer_4;
    Vec128 *pointer_5;
    uint8 *pointer_6;
    Vec128 *pointer_7;
    uint8 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_1 = AT(uint32, arg_1, 572);
    value_2 = AT(uint32, arg_1, 1080);
    if ((uint32)value_2) {
        if ((uint32)value_1) {
            if ((uint32)((int64 (*)())png_muldiv)(&png_reciprocal2_6, value_2, value_1, 100000)) {
                png_gamma_significant_2 = png_gamma_significant(png_reciprocal2_6);
                AT(uint8, arg_1, 1154) |= 1u;
                if (!png_gamma_significant_2)
                    goto LABEL_13;
            } else {
                AT(uint8, arg_1, 1154) |= 1u;
            }
            value_3 = AT(uint32, arg_1, 204) | 0x2000;
            goto LABEL_14;
        }
        AT(uint32, arg_1, 572) = png_reciprocal((uint32)value_2);
    } else if ((uint32)value_1) {
        AT(uint32, arg_1, 1080) = png_reciprocal((uint32)value_1);
    } else {
        AT(uint32, arg_1, 1080) = 100000;
        AT(uint32, arg_1, 572) = 100000;
    }
    AT(uint8, arg_1, 1154) |= 1u;
LABEL_13:
    value_3 = AT(uint32, arg_1, 204) & 0xFFFFDFFF;
LABEL_14:
    AT(uint32, arg_1, 204) = value_3;
    if ((value_3 & 0x40080) == 0x40000) {
        AT(uint32, arg_1, 204) = value_3 & 0xFD7FFE7F;
        AT(uint8, arg_1, 201) &= ~0x20u;
        AT(uint16, arg_1, 504) = 0;
    }
    png_gamma_significant_3 = png_gamma_significant(AT(uint32, arg_1, 572));
    value_4 = AT(uint32, arg_1, 204);
    if (!png_gamma_significant_3) {
        value_4 &= ~0x800000u;
        AT(uint32, arg_1, 204) = value_4;
        AT(uint8, arg_1, 201) &= ~0x20u;
    }
    if ((value_4 & 0x600000) != 0) {
        png_colorspace_set_rgb_coefficients(arg_1, AS(vec_f4, (Vec128)vector_1));
        value_4 = AT(uint32, arg_1, 204);
    }
    if ((value_4 & 0x100) != 0) {
        if ((AT(uint8, arg_1, 511) & 2) == 0)
            AT(uint8, arg_1, 197) |= 8u;
    } else if ((~(uint16)value_4 & 0x4080) == 0) {
        value_5 = AT(uint16, arg_1, 534);
        if (value_5 == AT(uint16, arg_1, 536) && value_5 == AT(uint16, arg_1, 538)) {
            AT(uint8, arg_1, 197) |= 8u;
            AT(uint16, arg_1, 540) = value_5;
        }
    }
    value_6 = AT(uint8, arg_1, 511);
    if (value_6 != 3) {
        if ((value_6 & 4) == 0) {
            AT(uint8, arg_1, 201) &= ~0x20u;
            value_11 = value_4 & 0xFF7FFFFF;
            value_12 = AT(uint16, arg_1, 504) == 0;
            AT(uint32, arg_1, 204) = value_4 & 0xFF7FFFFF;
            if (!value_12) {
            LABEL_38:
                if ((value_6 & 2) != 0 || (value_11 & 0x1100) != 0x1100) {
                LABEL_58:
                    value_4 = value_11;
                    goto LABEL_59;
                }
                value_13 = AT(uint16, arg_1, 540);
                value_14 = AT(uint16, arg_1, 656);
                value_15 = AT(uint8, arg_1, 512);
                switch (value_15) {
                case 4:
                    value_16 = 17 * value_13;
                    value_17 = 17 * value_14;
                    break;
                case 2:
                    value_13 *= 85;
                    value_14 *= 85;
                    goto LABEL_56;
                case 1:
                    value_16 = 255 * value_13;
                    value_17 = 255 * value_14;
                    break;
                default:
                    goto LABEL_56;
                }
                value_13 = value_16;
                value_14 = value_17;
            LABEL_56:
                AT(uint16, arg_1, 538) = value_13;
                AT(uint16, arg_1, 536) = value_13;
                AT(uint16, arg_1, 534) = value_13;
                if ((value_11 & 0x2000000) == 0) {
                    AT(uint16, arg_1, 654) = value_14;
                    AT(uint16, arg_1, 652) = value_14;
                    AT(uint16, arg_1, 650) = value_14;
                }
                goto LABEL_58;
            }
            value_4 &= 0xFF7FFE7F;
            AT(uint32, arg_1, 204) = value_4;
        }
        value_11 = value_4;
        goto LABEL_38;
    }
    value_7 = AT(uint16, arg_1, 504);
    if (!AT(uint16, arg_1, 504)) {
        AT(uint8, arg_1, 201) &= ~0x20u;
        value_4 &= ~0x800000u;
    LABEL_47:
        value_4 &= 0xFF7FFE7F;
        AT(uint32, arg_1, 204) = value_4;
        goto LABEL_48;
    }
    value_8 = AT(uint64, arg_1, 640);
    value_9 = 0;
    value_10 = 0;
    do {
        if (AT(uint8, value_8, value_9) != 255) {
            if (AT(uint8, value_8, value_9))
                goto LABEL_48;
            value_10 = 1;
        }
        ++value_9;
    } while (value_7 != value_9);
    AT(uint8, arg_1, 201) &= ~0x20u;
    value_4 &= ~0x800000u;
    AT(uint32, arg_1, 204) = value_4;
    if (!value_10)
        goto LABEL_47;
LABEL_48:
    if ((~(uint16)value_4 & 0x1100) == 0) {
        value_18 = AT(uint64, arg_1, 488);
        value_19 = 3LL * AT(uint8, arg_1, 532);
        AT(uint16, arg_1, 534) = AT(uint8, value_18, value_19);
        AT(uint16, arg_1, 536) = *(uint8 *)(value_18 + value_19 + 1);
        AT(uint16, arg_1, 538) = *(uint8 *)(value_18 + value_19 + 2);
        if (value_7) {
            if ((value_4 & 0x2080000) == 0x80000) {
                value_20 = AT(uint64, arg_1, 640);
                if ((uint16)value_7 < 0x10u) {
                    for (i = 0; i != value_7; ++i)
                    LABEL_158:
                        AT(uint8, value_20, i) = ~AT(uint8, value_20, i);
                LABEL_159:
                    value_4 = AT(uint32, arg_1, 204);
                    goto LABEL_59;
                }
                if ((uint32)value_7 >= 0x80) {
                    value_72 = 0;
                    vector_5 = v256_pcmpeqd(vector_2, vector_2);
                    vector_1 = *(Vec128 *)vector_5.m256i_i8;
                    i = (uint32)value_7 & 0xFFFFFF80;
                    do {
                        *(uint64 *)&wide_1 = vector_5.m256i_i64[0] ^ AT(uint64, value_20, value_72);
                        *((uint64 *)&wide_1 + 1) = vector_5.m256i_i64[1] ^ *(uint64 *)(value_20 + value_72 + 8);
                        *(uint64 *)&wide_2 = vector_5.m256i_i64[2] ^ *(uint64 *)(value_20 + value_72 + 16);
                        *((uint64 *)&wide_2 + 1) = vector_5.m256i_i64[3] ^ *(uint64 *)(value_20 + value_72 + 24);
                        *(uint64 *)&wide_3 = vector_5.m256i_i64[0] ^ *(uint64 *)(value_20 + value_72 + 32);
                        *((uint64 *)&wide_3 + 1) = vector_5.m256i_i64[1] ^ *(uint64 *)(value_20 + value_72 + 40);
                        *(uint64 *)&wide_4 = vector_5.m256i_i64[2] ^ *(uint64 *)(value_20 + value_72 + 48);
                        *((uint64 *)&wide_4 + 1) = vector_5.m256i_i64[3] ^ *(uint64 *)(value_20 + value_72 + 56);
                        *(uint64 *)&wide_5 = vector_5.m256i_i64[0] ^ *(uint64 *)(value_20 + value_72 + 64);
                        *((uint64 *)&wide_5 + 1) = vector_5.m256i_i64[1] ^ *(uint64 *)(value_20 + value_72 + 72);
                        *(uint64 *)&wide_6 = vector_5.m256i_i64[2] ^ *(uint64 *)(value_20 + value_72 + 80);
                        *((uint64 *)&wide_6 + 1) = vector_5.m256i_i64[3] ^ *(uint64 *)(value_20 + value_72 + 88);
                        *(uint64 *)&wide_7 = vector_5.m256i_i64[0] ^ *(uint64 *)(value_20 + value_72 + 96);
                        *((uint64 *)&wide_7 + 1) = vector_5.m256i_i64[1] ^ *(uint64 *)(value_20 + value_72 + 104);
                        *(uint64 *)&wide_8 = vector_5.m256i_i64[2] ^ *(uint64 *)(value_20 + value_72 + 112);
                        *((uint64 *)&wide_8 + 1) = vector_5.m256i_i64[3] ^ *(uint64 *)(value_20 + value_72 + 120);
                        AT(uint128, value_20, value_72) = wide_1;
                        *(uint128 *)(value_20 + value_72 + 16) = wide_2;
                        *(uint128 *)(value_20 + value_72 + 32) = wide_3;
                        *(uint128 *)(value_20 + value_72 + 48) = wide_4;
                        *(uint128 *)(value_20 + value_72 + 64) = wide_5;
                        *(uint128 *)(value_20 + value_72 + 80) = wide_6;
                        *(uint128 *)(value_20 + value_72 + 96) = wide_7;
                        *(uint128 *)(value_20 + value_72 + 112) = wide_8;
                        value_72 += 128;
                    } while (i != value_72);
                    if (i == value_7)
                        goto LABEL_159;
                    if ((value_7 & 0x70) == 0)
                        goto LABEL_158;
                } else {
                    i = 0;
                }
                value_73 = i;
                vector_1 = v_pcmpeqd(vector_1, vector_1);
                i = (uint32)value_7 & 0xFFFFFFF0;
                do {
                    AT(uint128, value_20, value_73) ^= *(uint128 *)&vector_1;
                    value_73 += 16;
                } while (i != value_73);
                if (i == value_7)
                    goto LABEL_159;
                goto LABEL_158;
            }
        }
    }
LABEL_59:
    if ((value_4 & 0x380) == 0x280 && AT(uint8, arg_1, 512) != 16) {
        vector_3 = v_pmovzxwd((Vec128)AT(uint64, arg_1, 534));
        vector_4.m128i_i32[0] = 32895;
        vector_4.m128i_i32[1] = 32895;
        vector_4.m128i_i32[2] = 32895;
        vector_4.m128i_i32[3] = 32895;
        vector_1 = v_pshufb(v_paddd(v_psubd(v_pslld(vector_3, 8), vector_3), vector_4), (Vec128)block_ab8fc0);
        AT(uint64, arg_1, 534) = vector_1.m128i_i64[0];
    }
    if ((value_4 & 0x4000400) != 0 && (value_4 & 0x180) == 0x80 && AT(uint8, arg_1, 512) == 16) {
        vector_1 = v_paddw((Vec128)AT(uint64, arg_1, 534), v_psllw((Vec128)AT(uint64, arg_1, 534), 8));
        AT(uint64, arg_1, 534) = vector_1.m128i_i64[0];
    }
    AT(uint16, arg_1, 550) = AT(uint16, arg_1, 540);
    AT(uint64, arg_1, 542) = AT(uint64, arg_1, 532);
    if ((value_4 & 0x2000) != 0)
        goto LABEL_86;
    if ((value_4 & 0x600000) != 0) {
        if (png_gamma_significant(AT(uint32, arg_1, 1080)) || png_gamma_significant(AT(uint32, arg_1, 572)))
            goto LABEL_86;
        value_4 = AT(uint32, arg_1, 204);
    }
    if ((value_4 & 0x80u) != 0 && (png_gamma_significant(AT(uint32, arg_1, 1080)) || png_gamma_significant(AT(uint32, arg_1, 572)) ||
                                   AT(uint8, arg_1, 524) == 3 && png_gamma_significant(AT(uint32, arg_1, 528)))) {
        goto LABEL_86;
    }
    value_21 = AT(uint32, arg_1, 204);
    if ((value_21 & 0x800000) != 0) {
        if (!png_gamma_significant(AT(uint32, arg_1, 572))) {
            value_21 = AT(uint32, arg_1, 204);
            goto LABEL_75;
        }
    LABEL_86:
        png_build_gamma_table(arg_1, AT(uint8, arg_1, 512), AS(vec_f4, (Vec128)vector_1));
        value_21 = AT(uint32, arg_1, 204);
        if ((value_21 & 0x80u) == 0) {
            if (AT(uint8, arg_1, 511) == 3 && ((value_21 & 0x1000) == 0 || (value_21 & 0x600000) == 0)) {
                if (AT(uint16, arg_1, 496)) {
                    value_31 = AT(uint64, arg_1, 488);
                    value_32 = AT(uint64, arg_1, 576);
                    value_33 = 3LL * AT(uint16, arg_1, 496);
                    value_34 = 0;
                    do {
                        AT(uint8, value_31, value_34) = *(uint8 *)(value_32 + AT(uint8, value_31, value_34));
                        *(uint8 *)(value_31 + value_34 + 1) = *(uint8 *)(value_32 + *(uint8 *)(value_31 + value_34 + 1));
                        *(uint8 *)(value_31 + value_34 + 2) = *(uint8 *)(value_32 + *(uint8 *)(value_31 + value_34 + 2));
                        value_34 += 3;
                    } while (value_33 != value_34);
                }
                value_21 &= 0xFFFFDF7F;
                goto LABEL_142;
            }
            goto LABEL_143;
        }
        if ((value_21 & 0x600000) != 0)
            png_warning((void *)arg_1, "libpng does not support gamma+background+rgb_to_gray");
        if (AT(uint8, arg_1, 511) == 3) {
            value_35 = AT(uint64, arg_1, 488);
            value_36 = AT(uint16, arg_1, 496);
            value_37 = AT(uint8, arg_1, 524);
            png_reciprocal2_2 = 100000;
            if (value_37 == 1) {
                png_reciprocal2_7 = AT(uint32, arg_1, 572);
            } else if (value_37 == 3) {
                png_reciprocal_4 = png_reciprocal(AT(uint32, arg_1, 528));
                value_50 = AT(uint32, arg_1, 528);
                value_51 = AT(uint32, arg_1, 572);
                png_reciprocal2_7 = png_reciprocal_4;
                png_reciprocal2_2 = png_reciprocal2(value_50, value_51);
            } else {
                png_reciprocal2_7 = 100000;
                if (value_37 == 2) {
                    value_43 = AT(uint16, arg_1, 534);
                    value_38 = AT(uint64, arg_1, 576);
                    value_39 = AT(uint64, arg_1, 600);
                    LOW8(value_40) = AT(uint8, value_39, value_43);
                    value_102 = AT(uint8, value_38, value_43);
                    value_41 = AT(uint16, arg_1, 536);
                    value_103 = AT(uint8, value_38, value_41);
                    value_42 = AT(uint16, arg_1, 538);
                    LOW8(value_43) = AT(uint8, value_39, value_42);
                    value_104 = AT(uint8, value_38, value_42);
                    value_44 = AT(uint8, value_39, value_41);
                    if (!value_36)
                        goto LABEL_141;
                    goto LABEL_133;
                }
            }
            if (png_gamma_significant(png_reciprocal2_2)) {
                png_gamma_8bit_correct_2 = ((int64 (*)())png_gamma_8bit_correct)(AT(uint16, arg_1, 534), png_reciprocal2_2);
                value_52 = AT(uint16, arg_1, 536);
                value_102 = png_gamma_8bit_correct_2;
                png_gamma_8bit_correct_3 = ((int64 (*)())png_gamma_8bit_correct)(value_52, png_reciprocal2_2);
                value_53 = AT(uint16, arg_1, 538);
                value_103 = png_gamma_8bit_correct_3;
                png_gamma_8bit_correct_4 = ((int64 (*)())png_gamma_8bit_correct)(value_53, png_reciprocal2_2);
            } else {
                value_54 = AT(uint8, arg_1, 536);
                value_102 = AT(uint16, arg_1, 534);
                value_103 = value_54;
                png_gamma_8bit_correct_4 = AT(uint8, arg_1, 538);
            }
            value_104 = png_gamma_8bit_correct_4;
            png_gamma_significant_6 = png_gamma_significant(png_reciprocal2_7);
            value_40 = AT(uint16, arg_1, 534);
            if (png_gamma_significant_6) {
                png_reciprocal2_4 = png_reciprocal2_7;
                LOW8(value_40) = ((int64 (*)())png_gamma_8bit_correct)(AT(uint16, arg_1, 534), png_reciprocal2_7);
                png_reciprocal2_5 = png_reciprocal2_4;
                LOW8(png_reciprocal2_4) = ((int64 (*)())png_gamma_8bit_correct)(AT(uint16, arg_1, 536), png_reciprocal2_4);
                LOW8(value_43) = ((int64 (*)())png_gamma_8bit_correct)(AT(uint16, arg_1, 538), png_reciprocal2_5);
                value_44 = png_reciprocal2_4;
                if (!value_36)
                    goto LABEL_141;
            } else {
                value_44 = AT(uint8, arg_1, 536);
                LOW32(value_43) = AT(uint8, arg_1, 538);
                if (!value_36) {
                LABEL_141:
                    value_21 = AT(uint32, arg_1, 204) & 0xFFFFDF7F;
                LABEL_142:
                    AT(uint32, arg_1, 204) = value_21;
                    goto LABEL_143;
                }
            }
        LABEL_133:
            value_55 = value_44;
            pointer_2 = (uint8 *)(value_35 + 2);
            for (j = 0; j != value_36; ++j) {
                if (j >= AT(uint16, arg_1, 504) ||
                    (value_58 = AT(uint64, arg_1, 640), value_59 = AT(uint8, value_58, j), value_59 == 255)) {
                    value_56 = AT(uint64, arg_1, 576);
                    *(pointer_2 - 2) = *(uint8 *)(value_56 + (uint8) * (pointer_2 - 2));
                    *(pointer_2 - 1) = *(uint8 *)(value_56 + (uint8) * (pointer_2 - 1));
                    value_57 = *(uint8 *)(value_56 + (uint8)*pointer_2);
                } else if (AT(uint8, value_58, j)) {
                    value_60 = AT(uint64, arg_1, 600);
                    value_61 = AT(uint64, arg_1, 592);
                    value_62 = value_59 * *(uint8 *)(value_60 + (uint8) * (pointer_2 - 2));
                    *(pointer_2 - 2) =
                        *(uint8 *)(value_61 +
                                   (uint8)((uint16)((uint8)((uint16)((uint8)value_40 * (uint8) ~(uint8)value_59 + value_62 + 128) >> 8) +
                                                    (uint8)value_40 * (uint8) ~(uint8)value_59 + value_62 + 128) >>
                                           8));
                    value_63 = AT(uint8, value_58, j);
                    value_64 = value_63 * *(uint8 *)(value_60 + (uint8) * (pointer_2 - 1));
                    *(pointer_2 - 1) =
                        *(uint8 *)(value_61 + (uint8)((uint16)((uint8)((uint16)(value_55 * (value_63 ^ 0xFF) + value_64 + 128) >> 8) +
                                                               value_55 * (value_63 ^ 0xFF) + value_64 + 128) >>
                                                      8));
                    value_65 = AT(uint8, value_58, j);
                    value_66 = value_65 * *(uint8 *)(value_60 + (uint8)*pointer_2);
                    value_57 = *(uint8 *)(value_61 +
                                          (uint8)((uint16)((uint8)((uint16)((uint8)value_43 * (value_65 ^ 0xFF) + value_66 + 128) >> 8) +
                                                           (uint8)value_43 * (value_65 ^ 0xFF) + value_66 + 128) >>
                                                  8));
                } else {
                    *(pointer_2 - 2) = value_102;
                    *(pointer_2 - 1) = value_103;
                    value_57 = value_104;
                }
                *pointer_2 = value_57;
                pointer_2 += 3;
            }
            goto LABEL_141;
        }
        value_45 = AT(uint8, arg_1, 524);
        switch (value_45) {
        case 3:
            png_reciprocal_3 = png_reciprocal(AT(uint32, arg_1, 528));
            value_47 = AT(uint32, arg_1, 528);
            value_46 = AT(uint32, arg_1, 572);
            break;
        case 2:
            png_reciprocal_3 = png_reciprocal(AT(uint32, arg_1, 1080));
            value_46 = AT(uint32, arg_1, 572);
            value_47 = AT(uint32, arg_1, 1080);
            break;
        case 1:
            png_reciprocal_2 = AT(uint32, arg_1, 572);
            png_reciprocal2_3 = 100000;
            goto LABEL_109;
        default:
            png_error(arg_1, "invalid background gamma type");
        }
        png_reciprocal_2 = png_reciprocal_3;
        png_reciprocal2_3 = png_reciprocal2(value_47, value_46);
    LABEL_109:
        png_gamma_significant_4 = png_gamma_significant(png_reciprocal_2);
        png_gamma_significant_5 = png_gamma_significant(png_reciprocal2_3);
        if (png_gamma_significant_4)
            AT(uint16, arg_1, 550) = png_gamma_correct(arg_1, AT(uint16, arg_1, 540), png_reciprocal_2, AS(vec_f4, (Vec128)vector_1));
        if (png_gamma_significant_5)
            AT(uint16, arg_1, 540) = png_gamma_correct(arg_1, AT(uint16, arg_1, 540), png_reciprocal2_3, AS(vec_f4, (Vec128)vector_1));
        value_48 = AT(uint16, arg_1, 534);
        if (value_48 == AT(uint16, arg_1, 536) && value_48 == AT(uint16, arg_1, 538) && value_48 == AT(uint16, arg_1, 540)) {
            value_49 = AT(uint16, arg_1, 550);
            AT(uint16, arg_1, 548) = value_49;
            AT(uint16, arg_1, 546) = value_49;
            AT(uint16, arg_1, 544) = value_49;
            AT(uint16, arg_1, 538) = value_48;
            AT(uint16, arg_1, 536) = value_48;
            AT(uint16, arg_1, 534) = value_48;
        } else {
            if (png_gamma_significant_4) {
                AT(uint16, arg_1, 544) = png_gamma_correct(arg_1, value_48, png_reciprocal_2, AS(vec_f4, (Vec128)vector_1));
                AT(uint16, arg_1, 546) = png_gamma_correct(arg_1, AT(uint16, arg_1, 536), png_reciprocal_2, AS(vec_f4, (Vec128)vector_1));
                AT(uint16, arg_1, 548) = png_gamma_correct(arg_1, AT(uint16, arg_1, 538), png_reciprocal_2, AS(vec_f4, (Vec128)vector_1));
            }
            if (png_gamma_significant_5) {
                AT(uint16, arg_1, 534) = png_gamma_correct(arg_1, AT(uint16, arg_1, 534), png_reciprocal2_3, AS(vec_f4, (Vec128)vector_1));
                AT(uint16, arg_1, 536) = png_gamma_correct(arg_1, AT(uint16, arg_1, 536), png_reciprocal2_3, AS(vec_f4, (Vec128)vector_1));
                AT(uint16, arg_1, 538) = png_gamma_correct(arg_1, AT(uint16, arg_1, 538), png_reciprocal2_3, AS(vec_f4, (Vec128)vector_1));
            }
        }
        AT(uint8, arg_1, 524) = 1;
        value_21 = AT(uint32, arg_1, 204);
        goto LABEL_143;
    }
LABEL_75:
    if ((value_21 & 0x80u) != 0 && AT(uint8, arg_1, 511) == 3) {
        value_22 = AT(uint16, arg_1, 504);
        if (AT(uint16, arg_1, 504)) {
            value_23 = AT(uint16, arg_1, 534);
            value_24 = AT(uint16, arg_1, 536);
            value_25 = AT(uint16, arg_1, 538);
            value_26 = 0;
            pointer_1 = (uint8 *)(AT(uint64, arg_1, 488) + 2LL);
            value_102 = value_23;
            do {
                value_27 = AT(uint64, arg_1, 640);
                value_28 = AT(uint8, value_27, value_26);
                if (value_28 != 255) {
                    if (AT(uint8, value_27, value_26)) {
                        value_29 = (uint16)((uint8)value_23 * (uint8) ~(uint8)value_28 + value_28 * (uint8) * (pointer_1 - 2) + 128);
                        *(pointer_1 - 2) = (uint16)(value_29 + (value_29 >> 8)) >> 8;
                        *(pointer_1 - 1) = (uint16)((uint8)value_24 * (AT(uint8, value_27, value_26) ^ 0xFF) +
                                                    AT(uint8, value_27, value_26) * (uint8) * (pointer_1 - 1) + 128 +
                                                    ((uint16)((uint8)value_24 * (AT(uint8, value_27, value_26) ^ 0xFF) +
                                                              AT(uint8, value_27, value_26) * (uint8) * (pointer_1 - 1) + 128) >>
                                                     8)) >>
                                           8;
                        value_30 = (uint16)((uint8)value_25 * (AT(uint8, value_27, value_26) ^ 0xFF) +
                                            AT(uint8, value_27, value_26) * (uint8)*pointer_1 + 128);
                        *pointer_1 = (uint16)(value_30 + (value_30 >> 8)) >> 8;
                    } else {
                        *(pointer_1 - 2) = value_102;
                        *(pointer_1 - 1) = value_24;
                        *pointer_1 = value_25;
                    }
                }
                ++value_26;
                pointer_1 += 3;
            } while (value_22 != value_26);
            value_21 = AT(uint32, arg_1, 204);
        }
        value_21 &= ~0x80u;
        goto LABEL_142;
    }
LABEL_143:
    result = value_21 & 0x1008;
    if ((uint32)result != 8 || AT(uint8, arg_1, 511) != 3)
        return result;
    value_67 = AT(uint16, arg_1, 496);
    value_68 = AT(uint8, arg_1, 624);
    AT(uint32, arg_1, 204) = value_21 & 0xFFFFEFF7;
    result = value_67;
    if ((uint8)(value_68 - 1) <= 6u && value_67) {
        value_69 = 8 - value_68;
        value_70 = AT(uint64, arg_1, 488);
        if (value_67 >= 0x11u) {
            if (value_67 >= 0x21u) {
                *(uint128 *)vector_6.m256i_i8 = (*(int128 *)0xAB63C0LL);
                *(uint128 *)&vector_6.m256i_u64[2] = (*(int128 *)0xAB63C0LL);
                value_74 = 32;
                vector_7.m256i_i32[0] = value_69;
                vector_7.m256i_i32[1] = value_69;
                vector_7.m256i_i32[2] = value_69;
                vector_7.m256i_i32[3] = value_69;
                vector_7.m256i_i32[4] = value_69;
                vector_7.m256i_i32[5] = value_69;
                vector_7.m256i_i32[6] = value_69;
                vector_7.m256i_i32[7] = value_69;
                value_75 = value_67;
                value_76 = AT(uint64, arg_1, 488);
                if ((value_67 & 0x1F) != 0)
                    value_74 = value_67 & 0x1F;
                value_71 = value_67 - value_74;
                do {
                    *(uint128 *)vector_8.m256i_i8 = *(uint128 *)value_76;
                    *(uint128 *)vector_9.m256i_i8 = AT(uint128, value_76, 32);
                    *(uint128 *)vector_10.m256i_i8 = AT(uint128, value_76, 16);
                    value_75 -= 32;
                    *(uint128 *)&vector_8.m256i_u64[2] = AT(uint128, value_76, 48);
                    *(uint128 *)&vector_9.m256i_u64[2] = AT(uint128, value_76, 80);
                    *(uint128 *)&vector_10.m256i_u64[2] = AT(uint128, value_76, 64);
                    vector_11 = v256_pshufb(vector_10, (Vec256)png_block_ae7f60);
                    vector_12 = v256_pshufb(v256_pblendvb(vector_9, vector_8, vector_6), (Vec256)png_block_aec380);
                    vector_13.m128i_i64[0] = vector_12.m256i_i64[0] | vector_11.m256i_i64[0];
                    vector_13.m128i_i64[1] = vector_12.m256i_i64[1] | vector_11.m256i_i64[1];
                    vector_14.m128i_i64[0] = vector_12.m256i_i64[2] | vector_11.m256i_i64[2];
                    vector_14.m128i_i64[1] = vector_12.m256i_i64[3] | vector_11.m256i_i64[3];
                    vector_15 = v256_packuswb(v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_13), vector_7),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_13, 238)), vector_7)),
                                                         216),
                                              v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_14), vector_7),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_14, 238)), vector_7)),
                                                         216));
                    wide_9 = *(uint128 *)vector_15.m256i_i8;
                    wide_10 = *(uint128 *)&vector_15.m256i_u64[2];
                    *(uint128 *)vector_11.m256i_i8 = *(uint128 *)&vector_15.m256i_u64[2];
                    *(uint8 *)value_76 = wide_9;
                    AT(uint8, value_76, 3) = BYTE1(wide_9);
                    AT(uint8, value_76, 6) = BYTE2(wide_9);
                    AT(uint8, value_76, 9) = BYTE3(wide_9);
                    AT(uint8, value_76, 12) = BYTE4(wide_9);
                    AT(uint8, value_76, 15) = BYTE5(wide_9);
                    AT(uint8, value_76, 18) = BYTE6(wide_9);
                    AT(uint8, value_76, 21) = BYTE7(wide_9);
                    AT(uint8, value_76, 24) = vector_11.m256i_i8[0];
                    AT(uint8, value_76, 27) = BYTE1(wide_10);
                    AT(uint8, value_76, 30) = BYTE2(wide_10);
                    AT(uint8, value_76, 33) = BYTE3(wide_10);
                    AT(uint8, value_76, 36) = BYTE4(wide_10);
                    AT(uint8, value_76, 39) = BYTE5(wide_10);
                    AT(uint8, value_76, 42) = BYTE6(wide_10);
                    AT(uint8, value_76, 45) = BYTE7(wide_10);
                    AT(uint8, value_76, 48) = BYTE8(wide_9);
                    AT(uint8, value_76, 51) = BYTE9(wide_9);
                    AT(uint8, value_76, 54) = BYTE10(wide_9);
                    AT(uint8, value_76, 57) = BYTE11(wide_9);
                    AT(uint8, value_76, 60) = BYTE12(wide_9);
                    AT(uint8, value_76, 63) = BYTE13(wide_9);
                    AT(uint8, value_76, 66) = BYTE14(wide_9);
                    AT(uint8, value_76, 69) = HIGH8(wide_9);
                    AT(uint8, value_76, 72) = BYTE8(wide_10);
                    AT(uint8, value_76, 75) = BYTE9(wide_10);
                    AT(uint8, value_76, 78) = BYTE10(wide_10);
                    AT(uint8, value_76, 81) = BYTE11(wide_10);
                    AT(uint8, value_76, 84) = BYTE12(wide_10);
                    AT(uint8, value_76, 87) = BYTE13(wide_10);
                    AT(uint8, value_76, 90) = BYTE14(wide_10);
                    AT(uint8, value_76, 93) = HIGH8(wide_10);
                    value_76 += 96;
                } while (value_74 != value_75);
                if ((uint32)value_74 < 0x11)
                    goto LABEL_169;
            } else {
                value_71 = 0;
            }
            value_77 = value_71;
            value_78 = 16;
            vector_16.m256i_i32[0] = value_69;
            vector_16.m256i_i32[1] = value_69;
            vector_16.m256i_i32[2] = value_69;
            vector_16.m256i_i32[3] = value_69;
            vector_16.m256i_i32[4] = value_69;
            vector_16.m256i_i32[5] = value_69;
            vector_16.m256i_i32[6] = value_69;
            vector_16.m256i_i32[7] = value_69;
            if ((result & 0xF) != 0)
                value_78 = result & 0xF;
            pointer_3 = (Vec128 *)(value_70 + 3 * value_71);
            value_71 = result - value_78;
            value_79 = value_77 + value_78 - result;
            do {
                vector_17 = (Vec128)(*(uint128 *)&PUT_DOWN(
                                         v_pshufb((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*pointer_3, (Vec128)png_block_ab6ee0)) |
                                                           *(uint128 *)&PUT_DOWN(v_pshufb(pointer_3[2], (Vec128)png_block_ab7510))),
                                                  (Vec128)png_block_ab76d0)) |
                                     *(uint128 *)&PUT_DOWN(v_pshufb(pointer_3[1], (Vec128)png_block_ab7ed0)));
                vector_18 = v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_17), vector_16),
                                          v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_17, 238)), vector_16));
                wide_11 = *(uint128 *)vector_18.m256i_i8;
                wide_12 = *(uint128 *)&vector_18.m256i_u64[2];
                wide_13 = *(uint128 *)&vector_18.m256i_u64[2];
                pointer_3->m128i_i8[0] = wide_11;
                pointer_3->m128i_i8[3] = BYTE2(wide_11);
                pointer_3->m128i_i8[6] = BYTE4(wide_11);
                pointer_3->m128i_i8[9] = BYTE6(wide_11);
                pointer_3->m128i_i8[12] = wide_13;
                pointer_3->m128i_i8[15] = BYTE2(wide_12);
                pointer_3[1].m128i_i8[2] = BYTE4(wide_12);
                pointer_3[1].m128i_i8[5] = BYTE6(wide_12);
                pointer_3[1].m128i_i8[8] = BYTE8(wide_11);
                pointer_3[1].m128i_i8[11] = BYTE10(wide_11);
                pointer_3[1].m128i_i8[14] = BYTE12(wide_11);
                pointer_3[2].m128i_i8[1] = BYTE14(wide_11);
                pointer_3[2].m128i_i8[4] = BYTE8(wide_12);
                pointer_3[2].m128i_i8[7] = BYTE10(wide_12);
                pointer_3[2].m128i_i8[10] = BYTE12(wide_12);
                pointer_3[2].m128i_i8[13] = BYTE14(wide_12);
                pointer_3 += 3;
                value_79 += 16;
            } while (value_79);
        } else {
            value_71 = 0;
        }
    LABEL_169:
        pointer_4 = (uint8 *)(3 * value_71 + value_70);
        value_80 = result - value_71;
        do {
            *pointer_4 = (uint8)*pointer_4 >> value_69;
            pointer_4 += 3;
            --value_80;
        } while (value_80);
    }
    value_81 = AT(uint8, arg_1, 625);
    if ((uint8)(value_81 - 1) <= 6u && (uint16)result) {
        value_82 = 8 - value_81;
        value_83 = AT(uint64, arg_1, 488);
        if ((uint16)result >= 0x11u) {
            if ((uint16)result >= 0x21u) {
                *(uint128 *)vector_19.m256i_i8 = (*(int128 *)0xAB63C0LL);
                *(uint128 *)&vector_19.m256i_u64[2] = (*(int128 *)0xAB63C0LL);
                value_85 = 32;
                vector_20.m256i_i32[0] = value_82;
                vector_20.m256i_i32[1] = value_82;
                vector_20.m256i_i32[2] = value_82;
                vector_20.m256i_i32[3] = value_82;
                vector_20.m256i_i32[4] = value_82;
                vector_20.m256i_i32[5] = value_82;
                vector_20.m256i_i32[6] = value_82;
                vector_20.m256i_i32[7] = value_82;
                value_86 = value_83 + 1;
                value_87 = result;
                if ((result & 0x1F) != 0)
                    value_85 = result & 0x1F;
                value_84 = result - value_85;
                do {
                    *(uint128 *)vector_21.m256i_i8 = *(uint128 *)value_86;
                    *(uint128 *)vector_22.m256i_i8 = AT(uint128, value_86, 32);
                    *(uint128 *)vector_23.m256i_i8 = AT(uint128, value_86, 16);
                    value_87 -= 32;
                    *(uint128 *)&vector_21.m256i_u64[2] = AT(uint128, value_86, 48);
                    *(uint128 *)&vector_22.m256i_u64[2] = AT(uint128, value_86, 80);
                    *(uint128 *)&vector_23.m256i_u64[2] = AT(uint128, value_86, 64);
                    vector_24 = v256_pshufb(vector_23, (Vec256)png_block_ae7f60);
                    vector_25 = v256_pshufb(v256_pblendvb(vector_22, vector_21, vector_19), (Vec256)png_block_aec380);
                    vector_26.m128i_i64[0] = vector_25.m256i_i64[0] | vector_24.m256i_i64[0];
                    vector_26.m128i_i64[1] = vector_25.m256i_i64[1] | vector_24.m256i_i64[1];
                    vector_27.m128i_i64[0] = vector_25.m256i_i64[2] | vector_24.m256i_i64[2];
                    vector_27.m128i_i64[1] = vector_25.m256i_i64[3] | vector_24.m256i_i64[3];
                    vector_28 = v256_packuswb(v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_26), vector_20),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_26, 238)), vector_20)),
                                                         216),
                                              v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_27), vector_20),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_27, 238)), vector_20)),
                                                         216));
                    wide_14 = *(uint128 *)vector_28.m256i_i8;
                    wide_15 = *(uint128 *)&vector_28.m256i_u64[2];
                    *(uint128 *)vector_24.m256i_i8 = *(uint128 *)&vector_28.m256i_u64[2];
                    *(uint8 *)value_86 = wide_14;
                    AT(uint8, value_86, 3) = BYTE1(wide_14);
                    AT(uint8, value_86, 6) = BYTE2(wide_14);
                    AT(uint8, value_86, 9) = BYTE3(wide_14);
                    AT(uint8, value_86, 12) = BYTE4(wide_14);
                    AT(uint8, value_86, 15) = BYTE5(wide_14);
                    AT(uint8, value_86, 18) = BYTE6(wide_14);
                    AT(uint8, value_86, 21) = BYTE7(wide_14);
                    AT(uint8, value_86, 24) = vector_24.m256i_i8[0];
                    AT(uint8, value_86, 27) = BYTE1(wide_15);
                    AT(uint8, value_86, 30) = BYTE2(wide_15);
                    AT(uint8, value_86, 33) = BYTE3(wide_15);
                    AT(uint8, value_86, 36) = BYTE4(wide_15);
                    AT(uint8, value_86, 39) = BYTE5(wide_15);
                    AT(uint8, value_86, 42) = BYTE6(wide_15);
                    AT(uint8, value_86, 45) = BYTE7(wide_15);
                    AT(uint8, value_86, 48) = BYTE8(wide_14);
                    AT(uint8, value_86, 51) = BYTE9(wide_14);
                    AT(uint8, value_86, 54) = BYTE10(wide_14);
                    AT(uint8, value_86, 57) = BYTE11(wide_14);
                    AT(uint8, value_86, 60) = BYTE12(wide_14);
                    AT(uint8, value_86, 63) = BYTE13(wide_14);
                    AT(uint8, value_86, 66) = BYTE14(wide_14);
                    AT(uint8, value_86, 69) = HIGH8(wide_14);
                    AT(uint8, value_86, 72) = BYTE8(wide_15);
                    AT(uint8, value_86, 75) = BYTE9(wide_15);
                    AT(uint8, value_86, 78) = BYTE10(wide_15);
                    AT(uint8, value_86, 81) = BYTE11(wide_15);
                    AT(uint8, value_86, 84) = BYTE12(wide_15);
                    AT(uint8, value_86, 87) = BYTE13(wide_15);
                    AT(uint8, value_86, 90) = BYTE14(wide_15);
                    AT(uint8, value_86, 93) = HIGH8(wide_15);
                    value_86 += 96;
                } while (value_85 != value_87);
                if ((uint32)value_85 < 0x11)
                    goto LABEL_186;
            } else {
                value_84 = 0;
            }
            value_88 = value_84;
            value_89 = 16;
            vector_29.m256i_i32[0] = value_82;
            vector_29.m256i_i32[1] = value_82;
            vector_29.m256i_i32[2] = value_82;
            vector_29.m256i_i32[3] = value_82;
            vector_29.m256i_i32[4] = value_82;
            vector_29.m256i_i32[5] = value_82;
            vector_29.m256i_i32[6] = value_82;
            vector_29.m256i_i32[7] = value_82;
            if ((result & 0xF) != 0)
                value_89 = result & 0xF;
            pointer_5 = (Vec128 *)(value_83 + 3 * value_84 + 1);
            value_84 = result - value_89;
            value_90 = value_88 + value_89 - result;
            do {
                vector_30 = (Vec128)(*(uint128 *)&PUT_DOWN(
                                         v_pshufb((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*pointer_5, (Vec128)png_block_ab6ee0)) |
                                                           *(uint128 *)&PUT_DOWN(v_pshufb(pointer_5[2], (Vec128)png_block_ab7510))),
                                                  (Vec128)png_block_ab76d0)) |
                                     *(uint128 *)&PUT_DOWN(v_pshufb(pointer_5[1], (Vec128)png_block_ab7ed0)));
                vector_31 = v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_30), vector_29),
                                          v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_30, 238)), vector_29));
                wide_16 = *(uint128 *)vector_31.m256i_i8;
                wide_17 = *(uint128 *)&vector_31.m256i_u64[2];
                wide_18 = *(uint128 *)&vector_31.m256i_u64[2];
                pointer_5->m128i_i8[0] = wide_16;
                pointer_5->m128i_i8[3] = BYTE2(wide_16);
                pointer_5->m128i_i8[6] = BYTE4(wide_16);
                pointer_5->m128i_i8[9] = BYTE6(wide_16);
                pointer_5->m128i_i8[12] = wide_18;
                pointer_5->m128i_i8[15] = BYTE2(wide_17);
                pointer_5[1].m128i_i8[2] = BYTE4(wide_17);
                pointer_5[1].m128i_i8[5] = BYTE6(wide_17);
                pointer_5[1].m128i_i8[8] = BYTE8(wide_16);
                pointer_5[1].m128i_i8[11] = BYTE10(wide_16);
                pointer_5[1].m128i_i8[14] = BYTE12(wide_16);
                pointer_5[2].m128i_i8[1] = BYTE14(wide_16);
                pointer_5[2].m128i_i8[4] = BYTE8(wide_17);
                pointer_5[2].m128i_i8[7] = BYTE10(wide_17);
                pointer_5[2].m128i_i8[10] = BYTE12(wide_17);
                pointer_5[2].m128i_i8[13] = BYTE14(wide_17);
                pointer_5 += 3;
                value_90 += 16;
            } while (value_90);
        } else {
            value_84 = 0;
        }
    LABEL_186:
        pointer_6 = (uint8 *)(value_83 + 3 * value_84 + 1);
        value_91 = result - value_84;
        do {
            *pointer_6 = (uint8)*pointer_6 >> value_82;
            pointer_6 += 3;
            --value_91;
        } while (value_91);
    }
    value_92 = AT(uint8, arg_1, 626);
    if ((uint8)(value_92 - 1) <= 6u && (uint16)result) {
        value_93 = 8 - value_92;
        value_94 = AT(uint64, arg_1, 488);
        if ((uint16)result >= 0x11u) {
            if ((uint16)result >= 0x21u) {
                *(uint128 *)vector_32.m256i_i8 = (*(int128 *)0xAB63C0LL);
                *(uint128 *)&vector_32.m256i_u64[2] = (*(int128 *)0xAB63C0LL);
                value_96 = 32;
                vector_33.m256i_i32[0] = value_93;
                vector_33.m256i_i32[1] = value_93;
                vector_33.m256i_i32[2] = value_93;
                vector_33.m256i_i32[3] = value_93;
                vector_33.m256i_i32[4] = value_93;
                vector_33.m256i_i32[5] = value_93;
                vector_33.m256i_i32[6] = value_93;
                vector_33.m256i_i32[7] = value_93;
                value_97 = value_94 + 2;
                value_98 = result;
                if ((result & 0x1F) != 0)
                    value_96 = result & 0x1F;
                value_95 = result - value_96;
                do {
                    *(uint128 *)vector_34.m256i_i8 = *(uint128 *)value_97;
                    *(uint128 *)vector_35.m256i_i8 = AT(uint128, value_97, 32);
                    *(uint128 *)vector_36.m256i_i8 = AT(uint128, value_97, 16);
                    value_98 -= 32;
                    *(uint128 *)&vector_34.m256i_u64[2] = AT(uint128, value_97, 48);
                    *(uint128 *)&vector_35.m256i_u64[2] = AT(uint128, value_97, 80);
                    *(uint128 *)&vector_36.m256i_u64[2] = AT(uint128, value_97, 64);
                    vector_37 = v256_pshufb(vector_36, (Vec256)png_block_ae7f60);
                    vector_38 = v256_pshufb(v256_pblendvb(vector_35, vector_34, vector_32), (Vec256)png_block_aec380);
                    vector_39.m128i_i64[0] = vector_38.m256i_i64[0] | vector_37.m256i_i64[0];
                    vector_39.m128i_i64[1] = vector_38.m256i_i64[1] | vector_37.m256i_i64[1];
                    vector_40.m128i_i64[0] = vector_38.m256i_i64[2] | vector_37.m256i_i64[2];
                    vector_40.m128i_i64[1] = vector_38.m256i_i64[3] | vector_37.m256i_i64[3];
                    vector_41 = v256_packuswb(v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_39), vector_33),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_39, 238)), vector_33)),
                                                         216),
                                              v256_permq(v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_40), vector_33),
                                                                       v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_40, 238)), vector_33)),
                                                         216));
                    wide_19 = *(uint128 *)vector_41.m256i_i8;
                    wide_20 = *(uint128 *)&vector_41.m256i_u64[2];
                    *(uint128 *)vector_37.m256i_i8 = *(uint128 *)&vector_41.m256i_u64[2];
                    *(uint8 *)value_97 = wide_19;
                    AT(uint8, value_97, 3) = BYTE1(wide_19);
                    AT(uint8, value_97, 6) = BYTE2(wide_19);
                    AT(uint8, value_97, 9) = BYTE3(wide_19);
                    AT(uint8, value_97, 12) = BYTE4(wide_19);
                    AT(uint8, value_97, 15) = BYTE5(wide_19);
                    AT(uint8, value_97, 18) = BYTE6(wide_19);
                    AT(uint8, value_97, 21) = BYTE7(wide_19);
                    AT(uint8, value_97, 24) = vector_37.m256i_i8[0];
                    AT(uint8, value_97, 27) = BYTE1(wide_20);
                    AT(uint8, value_97, 30) = BYTE2(wide_20);
                    AT(uint8, value_97, 33) = BYTE3(wide_20);
                    AT(uint8, value_97, 36) = BYTE4(wide_20);
                    AT(uint8, value_97, 39) = BYTE5(wide_20);
                    AT(uint8, value_97, 42) = BYTE6(wide_20);
                    AT(uint8, value_97, 45) = BYTE7(wide_20);
                    AT(uint8, value_97, 48) = BYTE8(wide_19);
                    AT(uint8, value_97, 51) = BYTE9(wide_19);
                    AT(uint8, value_97, 54) = BYTE10(wide_19);
                    AT(uint8, value_97, 57) = BYTE11(wide_19);
                    AT(uint8, value_97, 60) = BYTE12(wide_19);
                    AT(uint8, value_97, 63) = BYTE13(wide_19);
                    AT(uint8, value_97, 66) = BYTE14(wide_19);
                    AT(uint8, value_97, 69) = HIGH8(wide_19);
                    AT(uint8, value_97, 72) = BYTE8(wide_20);
                    AT(uint8, value_97, 75) = BYTE9(wide_20);
                    AT(uint8, value_97, 78) = BYTE10(wide_20);
                    AT(uint8, value_97, 81) = BYTE11(wide_20);
                    AT(uint8, value_97, 84) = BYTE12(wide_20);
                    AT(uint8, value_97, 87) = BYTE13(wide_20);
                    AT(uint8, value_97, 90) = BYTE14(wide_20);
                    AT(uint8, value_97, 93) = HIGH8(wide_20);
                    value_97 += 96;
                } while (value_96 != value_98);
                if ((uint32)value_96 < 0x11)
                    goto LABEL_203;
            } else {
                value_95 = 0;
            }
            value_99 = value_95;
            value_100 = 16;
            vector_42.m256i_i32[0] = value_93;
            vector_42.m256i_i32[1] = value_93;
            vector_42.m256i_i32[2] = value_93;
            vector_42.m256i_i32[3] = value_93;
            vector_42.m256i_i32[4] = value_93;
            vector_42.m256i_i32[5] = value_93;
            vector_42.m256i_i32[6] = value_93;
            vector_42.m256i_i32[7] = value_93;
            if ((result & 0xF) != 0)
                value_100 = result & 0xF;
            pointer_7 = (Vec128 *)(value_94 + 3 * value_95 + 2);
            value_95 = result - value_100;
            value_101 = value_99 + value_100 - result;
            do {
                vector_43 = (Vec128)(*(uint128 *)&PUT_DOWN(
                                         v_pshufb((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*pointer_7, (Vec128)png_block_ab6ee0)) |
                                                           *(uint128 *)&PUT_DOWN(v_pshufb(pointer_7[2], (Vec128)png_block_ab7510))),
                                                  (Vec128)png_block_ab76d0)) |
                                     *(uint128 *)&PUT_DOWN(v_pshufb(pointer_7[1], (Vec128)png_block_ab7ed0)));
                vector_44 = v256_packusdw(v256_psrlvd(v256_pmovzxbd(vector_43), vector_42),
                                          v256_psrlvd(v256_pmovzxbd(v_pshufd(vector_43, 238)), vector_42));
                wide_21 = *(uint128 *)vector_44.m256i_i8;
                wide_22 = *(uint128 *)&vector_44.m256i_u64[2];
                wide_23 = *(uint128 *)&vector_44.m256i_u64[2];
                pointer_7->m128i_i8[0] = wide_21;
                pointer_7->m128i_i8[3] = BYTE2(wide_21);
                pointer_7->m128i_i8[6] = BYTE4(wide_21);
                pointer_7->m128i_i8[9] = BYTE6(wide_21);
                pointer_7->m128i_i8[12] = wide_23;
                pointer_7->m128i_i8[15] = BYTE2(wide_22);
                pointer_7[1].m128i_i8[2] = BYTE4(wide_22);
                pointer_7[1].m128i_i8[5] = BYTE6(wide_22);
                pointer_7[1].m128i_i8[8] = BYTE8(wide_21);
                pointer_7[1].m128i_i8[11] = BYTE10(wide_21);
                pointer_7[1].m128i_i8[14] = BYTE12(wide_21);
                pointer_7[2].m128i_i8[1] = BYTE14(wide_21);
                pointer_7[2].m128i_i8[4] = BYTE8(wide_22);
                pointer_7[2].m128i_i8[7] = BYTE10(wide_22);
                pointer_7[2].m128i_i8[10] = BYTE12(wide_22);
                pointer_7[2].m128i_i8[13] = BYTE14(wide_22);
                pointer_7 += 3;
                value_101 += 16;
            } while (value_101);
        } else {
            value_95 = 0;
        }
    LABEL_203:
        result -= value_95;
        pointer_8 = (uint8 *)(value_94 + 3 * value_95 + 2);
        do {
            *pointer_8 = (uint8)*pointer_8 >> value_93;
            pointer_8 += 3;
            --result;
        } while (result);
    }
    return result;
}

// Updates the image info for the transformations.
int64 png_read_transform_info(void *pointer_1, int64 arg_1) {
    int value_1;
    int16 value_2, value_5;
    char value_3, value_6, value_7, value_8, value_9, value_10;
    bool value_4;
    int64 result, value_11;
    uint64 value_12;

    value_1 = *((uint32 *)pointer_1 + 51);
    if ((value_1 & 0x1000) != 0) {
        value_2 = *((uint16 *)pointer_1 + 252);
        value_3 = AT(uint8, arg_1, 37);
        if (value_3 != 3) {
            if ((value_1 & 0x2000000) != 0 && value_2)
                AT(uint8, arg_1, 37) = value_3 | 4;
            if (AT(uint8, arg_1, 36) <= 7u)
                AT(uint8, arg_1, 36) = 8;
            AT(uint16, arg_1, 34) = 0;
            if ((value_1 & 0x80u) != 0)
                goto LABEL_5;
            goto LABEL_6;
        }
        value_4 = *((uint64 *)pointer_1 + 61) == 0;
        AT(uint8, arg_1, 37) = (4 * (value_2 != 0)) | 2;
        AT(uint8, arg_1, 36) = 8;
        AT(uint16, arg_1, 34) = 0;
        if (value_4)
            png_error(pointer_1, "Palette is NULL in indexed image");
    }
    if ((value_1 & 0x80u) != 0) {
    LABEL_5:
        value_5 = *((uint16 *)pointer_1 + 270);
        AT(uint64, arg_1, 202) = *(uint64 *)((char *)pointer_1 + 532);
        AT(uint16, arg_1, 210) = value_5;
    }
LABEL_6:
    AT(uint32, arg_1, 52) = *((uint32 *)pointer_1 + 270);
    value_6 = AT(uint8, arg_1, 36);
    if ((value_1 & 0x4000400) != 0 && value_6 == 16) {
        value_6 = 8;
        AT(uint8, arg_1, 36) = 8;
    }
    if ((value_1 & 0x4000) != 0)
        AT(uint8, arg_1, 37) |= 2u;
    if ((value_1 & 0x600000) != 0)
        AT(uint8, arg_1, 37) &= ~2u;
    if ((value_1 & 0x40) != 0 && (AT(uint8, arg_1, 37) | 4) == 6 && *((uint64 *)pointer_1 + 98) && value_6 == 8) {
        value_6 = 8;
        AT(uint8, arg_1, 37) = 3;
        if ((value_1 & 0x200) == 0)
            goto LABEL_23;
    } else if ((value_1 & 0x200) == 0 || value_6 != 8) {
        goto LABEL_23;
    }
    value_6 = 8;
    if (AT(uint8, arg_1, 37) != 3) {
        value_6 = 16;
        AT(uint8, arg_1, 36) = 16;
    }
LABEL_23:
    if ((value_1 & 4) != 0 && (uint8)value_6 <= 7u) {
        value_6 = 8;
        AT(uint8, arg_1, 36) = 8;
    }
    value_7 = AT(uint8, arg_1, 37);
    if (value_7 == 3 || (value_7 & 2) == 0) {
        value_8 = 1;
        AT(uint8, arg_1, 41) = 1;
        if ((value_1 & 0x40000) == 0)
            goto LABEL_30;
        goto LABEL_29;
    }
    AT(uint8, arg_1, 41) = 3;
    value_8 = 3;
    if ((value_1 & 0x40000) != 0) {
    LABEL_29:
        value_7 &= ~4u;
        AT(uint8, arg_1, 37) = value_7;
        AT(uint16, arg_1, 34) = 0;
    }
LABEL_30:
    if ((value_7 & 4) != 0) {
        AT(uint8, arg_1, 41) = ++value_8;
        if ((value_1 & 0x8000u) == 0)
            goto LABEL_37;
    } else if ((value_1 & 0x8000u) == 0) {
        goto LABEL_37;
    }
    if ((value_7 & 0xFD) == 0) {
        AT(uint8, arg_1, 41) = ++value_8;
        if ((value_1 & 0x1000000) != 0)
            AT(uint8, arg_1, 37) = value_7 | 4;
    }
LABEL_37:
    if ((value_1 & 0x100000) == 0)
        goto LABEL_42;
    value_9 = *((uint8 *)pointer_1 + 192);
    if (value_9) {
        value_6 = *((uint8 *)pointer_1 + 192);
        AT(uint8, arg_1, 36) = value_9;
    }
    value_10 = *((uint8 *)pointer_1 + 193);
    if (value_10)
        AT(uint8, arg_1, 41) = value_10;
    else
    LABEL_42:
        value_10 = value_8;
    LOW8(result) = value_10 * value_6;
    AT(uint8, arg_1, 42) = result;
    value_11 = *(uint32 *)arg_1;
    if ((uint8)result < 8u) {
        result = (uint8)result;
        value_12 = ((uint64)(uint8)result * value_11 + 7) >> 3;
    } else {
        result = (uint8)result >> 3;
        value_12 = result * value_11;
    }
    AT(uint64, arg_1, 16) = value_12;
    *((uint64 *)pointer_1 + 59) = value_12;
    return result;
}

extern _UNKNOWN rdx;
extern _UNKNOWN rax;
extern _UNKNOWN _DI;
extern _UNKNOWN _SI;

// Applies the transformations to a row.
// clang-format off
int64  png_do_read_transformations(int64 arg_1, uint32 *pointer_1)
{
  __int64 _BX;
  __int64 _CX;
  __int64 _R15;
  __int64 _R11W;
  __int64 _R13;
  __int64 _DX;
  __int64 _R8W;
  __int64 _R8D;
  __int64 _RAX;
  __int64 _R8;
  __int64 _R14;
  __int64 _R12D;
  __int64 _R9;
  __int64 _EBX;
  __int64 _R11;
  __int64 _RCX;
  __int64 _RDX;
  int64 value_1, value_2, value_5, value_6, value_7, value_9, value_10, value_15, value_16, value_17, value_18, value_22, value_26, value_30;
  int64 value_31, value_35, value_38, value_39, value_41, value_46, value_47, value_48, value_51, value_53, value_70, value_71, value_76, value_77;
  int64 value_78, value_79, value_80, value_81, value_82, value_83, value_95, value_96, value_97, value_103, value_113, value_115, value_117, value_118;
  int64 value_119, value_121, value_124, value_125, value_129, value_130, value_131, value_133, value_137, value_139, value_140, value_141, value_144, value_152;
  int64 value_153, value_156, value_157, value_160, value_182, value_186, value_190, value_191, value_192, value_193, value_197, value_204, value_210, value_223;
  int64 value_224, value_238, value_249, value_250, value_251, value_252, value_253, value_254, value_255, value_256, value_258, value_259, value_260, value_270;
  int64 value_272, value_274, value_275, value_281, value_285, value_288, value_291, value_294, value_297, value_300, value_301, value_303, value_304, value_305;
  int64 value_306, value_307, value_308, value_309, value_310, value_311, value_312, value_313, value_314, value_315, value_316, value_317, value_318, value_319;
  int64 value_321, value_322, value_324, value_325, result, value_330, value_332, value_333, value_334, value_335;
  int value_3, value_11, value_13, value_23, value_24, value_25, value_27, value_28, value_29, value_32, value_34, value_36, value_37, value_40;
  int value_42, value_49, value_56, value_60, value_61, value_68, value_72, value_84, value_85, value_86, value_87, value_88, value_91, value_93;
  int value_94, value_99, value_105, value_106, value_107, value_109, value_111, value_114, value_116, value_123, value_128, value_145, value_146, value_147;
  int value_148, value_150, value_151, value_154, value_155, value_162, value_163, value_165, value_167, value_173, value_174, value_176, value_178, value_180;
  int value_195, value_199, value_200, value_201, value_213, value_214, value_215, value_217, value_218, value_220, value_226, value_227, value_228, value_231;
  int value_232, value_233, value_240, value_241, value_244, value_245, value_261, value_263, value_265, value_266, value_268, value_269, value_271, value_273;
  int value_276, value_277, value_282, value_283, value_286, value_289, value_292, value_295, value_298, value_302, value_320, value_323, value_326;
  uint16 value_4, value_100, value_102;
  uint32 value_8, value_12, value_14, value_52, value_55, value_58, value_63, value_73, value_75, value_90, value_98, value_108, value_110, value_112;
  uint32 value_134, value_135, value_136, value_164, value_166, value_168, value_169, value_170, value_175, value_177, value_179, value_187, value_198, value_202;
  uint32 value_216, value_219, value_221, value_229, value_234, value_236, value_243, value_247, i, value_257, value_262;
  char value_19, value_20, value_21, value_33, value_54, value_64, value_65, value_69, value_92, value_101, value_104, value_127, value_132, value_143;
  char value_181, value_183, value_196, value_239, value_278, value_279, value_280, value_284, value_287, value_290, value_293, value_296, value_299, value_328;
  char value_329;
  uint8 value_43, value_44, value_45, value_50, value_57, value_59, value_62, value_66, value_74, value_149, value_208;
  uint64 value_67, value_120, value_122, value_126, value_138, value_142, value_158, value_159, value_184, value_185, value_189, value_194, value_331;
  bool value_89, value_230, value_235, value_242, value_246, value_264, value_267;
  int16 value_161, value_171, value_172, value_203, value_205, value_206, value_207, value_209, value_211, value_212, value_222, value_225, value_237, value_248;
  int32 value_188;
  Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_11, vector_12, vector_13, vector_14, vector_15;
  Vec256 vector_16, vector_59, vector_60, vector_61;
  int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
  int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20;
  Vec128 vector_10, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29;
  Vec128 vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43;
  Vec128 vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57;
  Vec128 vector_58, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74;
  Vec128 vector_75, vector_76, vector_77;
  uint8 *pointer_2;
  uint8 *pointer_3;
  uint32 *pointer_4;
  uint8 *pointer_5;
  uint8 *pointer_6;
  uint8 *pointer_7;
  uint8 *pointer_8;
  uint8 *pointer_9;
  uint8 *pointer_10;
  uint8 *pointer_11;
  uint8 *pointer_12;
  uint16 *pointer_13;
  uint8 *pointer_14;
  uint8 *pointer_15;
  uint8 *pointer_16;
  uint8 *pointer_17;
  uint8 *pointer_18;
  uint8 *pointer_19;
  uint8 *pointer_20;
  uint8 *pointer_21;
  char *text_1;
  uint8 *pointer_22;
  uint8 *pointer_23;
  uint8 *pointer_24;
  uint8 *pointer_25;
  uint8 *pointer_26;
  int16 *pointer_27;
  uint32 *pointer_28;
  uint8 *pointer_29;
  uint8 *pointer_30;
  uint8 *pointer_31;
  uint8 *pointer_32;
  uint8 *pointer_33;
  uint8 *pointer_34;
  uint8 *pointer_35;
  uint8 *pointer_36;
  uint8 *pointer_37;
  uint8 *pointer_38;
  uint8 *pointer_39;
  uint8 *pointer_40;
  uint8 *pointer_41;
  uint8 *pointer_42;
  char *text_2;
  uint8 *pointer_43;
  uint8 *pointer_44;
  uint8 *pointer_45;
  void ( *value_327)(int64, uint32 *, int64, int64);
  char *text;
  uint32 *pointer_46;
  uint32 buffer_1[6];

  value_1 = AT(uint64, arg_1, 448);
  value_2 = arg_1;
  if ( !value_1 )
  {
    text = "NULL row buffer";
    goto LABEL_645;
  }
  if ( (AT(uint32, arg_1, 200) & 0x4040) == 0x4000 )
  {
    text = "Uninitialized row";
    goto LABEL_645;
  }
  value_3 = AT(uint32, arg_1, 204);
  value_335 = arg_1;
  if ( (value_3 & 0x1000) != 0 )
  {
    if ( *((uint8 *)pointer_1 + 16) == 3 )
    {
      value_4 = AT(uint16, arg_1, 504);
      value_5 = AT(uint64, arg_1, 488);
      value_6 = AT(uint64, arg_1, 640);
      value_7 = *pointer_1;
      value_8 = *((uint8 *)pointer_1 + 17);
      value_9 = value_1 + 1;
      if ( value_8 <= 7 )
      {
        if ( value_8 == 4 )
        {
          value_10 = 0;
          if ( !(uint32)value_7 )
            goto LABEL_40;
          pointer_7 = (uint8 *)(value_1 + value_7);
          value_27 = *pointer_1;
          value_28 = (4 * (uint8)value_7) & 4;
          pointer_8 = (uint8 *)(value_9 + ((uint32)(value_7 - 1) >> 1));
          do
          {
            value_29 = value_28 + 4;
            *pointer_7 = (*pointer_8 >> value_28) & 0xF;
            value_30 = 0;
            if ( value_28 == 4 )
              value_29 = 0;
            LOW8(value_30) = value_28 == 4;
            --pointer_7;
            pointer_8 -= value_30;
            --value_27;
            value_28 = value_29;
          }
          while ( value_27 );
        }
        else if ( value_8 == 2 )
        {
          value_10 = 0;
          if ( !(uint32)value_7 )
            goto LABEL_40;
          pointer_5 = (uint8 *)(value_1 + value_7);
          value_23 = *pointer_1;
          value_24 = ~(2 * (uint8)value_7 + 6) & 6;
          pointer_6 = (uint8 *)(value_9 + ((uint32)(value_7 - 1) >> 2));
          do
          {
            value_25 = value_24 + 2;
            *pointer_5 = (*pointer_6 >> value_24) & 3;
            value_26 = 0;
            if ( value_24 == 6 )
              value_25 = 0;
            LOW8(value_26) = value_24 == 6;
            --pointer_5;
            pointer_6 -= value_26;
            --value_23;
            value_24 = value_25;
          }
          while ( value_23 );
        }
        else
        {
          value_10 = *pointer_1;
          if ( value_8 != 1 || (value_10 = 0, !(uint32)value_7) )
          {
LABEL_40:
            *((uint8 *)pointer_1 + 17) = 8;
            *((uint8 *)pointer_1 + 19) = 8;
            *((uint64 *)pointer_1 + 1) = value_10;
            if ( !value_4 )
              goto LABEL_41;
            goto LABEL_22;
          }
          pointer_2 = (uint8 *)(value_1 + value_7);
          value_11 = *pointer_1;
          value_12 = -(int)value_7 & 7;
          pointer_3 = (uint8 *)(value_9 + ((uint32)(value_7 - 1) >> 3));
          do
          {
            value_13 = *pointer_3;
            value_14 = value_12 + 1;
            *pointer_2 = _bittest(&value_13, value_12);
            value_15 = 0;
            if ( value_12 == 7 )
              value_14 = 0;
            LOW8(value_15) = value_12 == 7;
            --pointer_2;
            pointer_3 -= value_15;
            --value_11;
            value_12 = value_14;
          }
          while ( value_11 );
        }
        value_2 = value_335;
        value_10 = value_7;
        goto LABEL_40;
      }
      if ( value_8 == 8 )
      {
        if ( !value_4 )
        {
LABEL_41:
          value_22 = (uint32)(3 * value_7);
          if ( (uint32)value_7 )
          {
            pointer_9 = (uint8 *)(value_1 + value_22);
            pointer_10 = (uint8 *)(value_7 + value_1);
            do
            {
              *pointer_9 = *(uint8 *)(value_5 + 3LL * *pointer_10 + 2);
              *(pointer_9 - 1) = *(uint8 *)(value_5 + 3LL * *pointer_10 + 1);
              value_31 = *pointer_10--;
              *(pointer_9 - 2) = *(uint8 *)(value_5 + 3 * value_31);
              pointer_9 -= 3;
              LOW32(value_7) = value_7 - 1;
            }
            while ( (uint32)value_7 );
          }
          value_20 = 3;
          value_21 = 2;
          *((uint8 *)pointer_1 + 17) = 8;
          *((uint8 *)pointer_1 + 19) = 24;
LABEL_45:
          *((uint64 *)pointer_1 + 1) = value_22;
          *((uint8 *)pointer_1 + 16) = value_21;
          *((uint8 *)pointer_1 + 18) = value_20;
          goto LABEL_46;
        }
LABEL_22:
        if ( (uint32)value_7 )
        {
          value_18 = value_7;
          do
          {
            value_19 = -1;
            if ( value_4 > AT(uint8, value_1, value_18) )
              value_19 = *(uint8 *)(value_6 + AT(uint8, value_1, value_18));
            *(uint8 *)(value_1 + 4 * value_18) = value_19;
            *(uint8 *)(value_1 + 4 * value_18 - 1) = *(uint8 *)(value_5 + 3LL * AT(uint8, value_1, value_18) + 2);
            *(uint8 *)(value_1 + 4 * value_18 - 2) = *(uint8 *)(value_5 + 3LL * AT(uint8, value_1, value_18) + 1);
            *(uint8 *)(value_1 + 4 * value_18 - 3) = *(uint8 *)(value_5 + 3LL * AT(uint8, value_1, value_18));
            --value_18;
          }
          while ( (uint32)value_18 );
        }
        *((uint8 *)pointer_1 + 17) = 8;
        *((uint8 *)pointer_1 + 19) = 32;
        value_20 = 4;
        value_21 = 6;
        value_22 = (uint32)(4 * value_7);
        goto LABEL_45;
      }
    }
    else
    {
      value_16 = value_1 + 1;
      if ( (value_3 & 0x2000000) != 0 && AT(uint16, arg_1, 504) )
      {
        value_17 = arg_1 + 648;
        pointer_4 = pointer_1;
      }
      else
      {
        pointer_4 = pointer_1;
        value_17 = 0;
      }
      png_do_expand(pointer_4, value_16, value_17);
    }
  }
LABEL_46:
  value_32 = AT(uint32, value_2, 204);
  if ( (value_32 & 0x40080) == 0x40000 && (*((uint8 *)pointer_1 + 16) | 2) == 6 )
  {
    png_do_strip_channel(pointer_1, AT(uint32, value_2, 448) + 1, 0);
    value_32 = AT(uint32, value_2, 204);
  }
  if ( (value_32 & 0x600000) == 0 )
    goto LABEL_103;
  value_33 = *((uint8 *)pointer_1 + 16);
  if ( (value_33 & 3) != 2 )
    goto LABEL_103;
  value_34 = AT(uint16, value_2, 876);
  value_35 = AT(uint64, value_2, 448);
  pointer_46 = pointer_1;
  value_334 = AT(uint16, value_2, 874);
  _RDX = (uint8 *)(value_35 + 1);
  value_36 = 0x8000 - (value_34 + value_334);
  value_37 = *pointer_1;
  value_333 = *pointer_1;
  if ( *((uint8 *)pointer_1 + 17) != 8 )
  {
    value_48 = AT(uint64, value_2, 616);
    if ( !value_48 || (value_332 = AT(uint64, value_2, 608)) == 0 )
    {
      value_40 = 0;
      if ( value_37 )
      {
        value_61 = *pointer_1;
        _R15 = _RDX;
        do
        {
          while ( 1 )
          {
            __asm
            {
              movbe   cx, [r15]
              movbe   si, [r15+2]
              movbe   bx, [r15+4]
            }
            if ( _SI ^ _CX | _BX ^ _CX )
              value_40 = 1;
            value_63 = value_36 * _BX + value_334 * _CX + value_34 * _SI + 0x4000;
            *(_QWORD *)(_RDX) = value_63 >> 23;
            (&_RDX)[1] = value_63 >> 15;
            if ( (value_33 & 4) == 0 )
              break;
            (&_RDX)[2] = (&_R15)[6];
            value_62 = (&_R15)[7];
            _R15 += 8;
            (&_RDX)[3] = value_62;
            _RDX += 4;
            if ( !--value_61 )
              goto LABEL_96;
          }
          _R15 += 6;
          _RDX += 2;
          --value_61;
        }
        while ( value_61 );
      }
      goto LABEL_96;
    }
    value_40 = 0;
    if ( !value_37 )
      goto LABEL_96;
    value_49 = *pointer_1;
    _R13 = _RDX;
    while ( 1 )
    {
      value_51 = (&_RDX)[2];
      _R11W = __builtin_bswap16(*(uint16 *)((char *)&rdx + 0));
      value_52 = (&_RDX)[3];
      __asm { movbe   r14w, [rdx+4] }
      if ( (value_52 | ((&_RDX)[2] << 8)) != _R11 || _R11 != _R14 )
        break;
      value_53 = AT(uint64, value_335, 584);
      if ( value_53 )
      {
        pointer_13 = (uint16 *)(*(uint64 *)(value_53 + 8LL * (value_52 >> AT(uint8, value_335, 568))) + (uint32)(2 * value_51));
LABEL_76:
        _R11 = *pointer_13;
      }
      __asm { movbe   [r13+0], r11w }
      if ( (value_33 & 4) != 0 )
      {
        (&_R13)[2] = (&_RDX)[6];
        value_50 = (&_RDX)[7];
        _RDX += 8;
        (&_R13)[3] = value_50;
        _R13 += 4;
        if ( !--value_49 )
          goto LABEL_96;
      }
      else
      {
        _RDX += 6;
        _R13 += 2;
        if ( !--value_49 )
          goto LABEL_96;
      }
    }
    value_54 = AT(uint8, value_335, 568);
    value_55 = value_36 * **(uint16 **)(value_48 + 8LL * ((uint8)_R14 >> value_54))
        + value_334 * *(uint16 *)(*(uint64 *)(value_48 + 8LL * ((uint8)_R11 >> value_54)) + 2LL * HIGH8(_R11))
        + value_34 * *(uint16 *)(*(uint64 *)(value_48 + 8LL * (value_52 >> value_54)) + 2 * value_51)
        + 0x4000;
    pointer_13 = (uint16 *)(*(uint64 *)(value_332 + 8LL * ((uint8)(value_55 >> 15) >> value_54)) + ((value_55 >> 22) & 0x1FE));
    value_40 = 1;
    goto LABEL_76;
  }
  value_38 = AT(uint64, value_2, 592);
  if ( value_38 && (value_39 = AT(uint64, value_2, 600)) != 0 )
  {
    value_40 = 0;
    if ( value_37 )
    {
      value_41 = value_335;
      value_42 = *pointer_1;
      pointer_11 = _RDX;
      while ( 1 )
      {
        value_44 = *(_QWORD *)(_RDX);
        value_45 = (&_RDX)[2];
        value_46 = (&_RDX)[1];
        if ( *(_QWORD *)(_RDX) != (uint8)value_46 || value_44 != value_45 )
          break;
        value_47 = AT(uint64, value_41, 576);
        if ( value_47 )
        {
          pointer_12 = (uint8 *)(value_44 + value_47);
LABEL_62:
          value_44 = *pointer_12;
        }
        *pointer_11 = value_44;
        if ( (value_33 & 4) != 0 )
        {
          value_43 = (&_RDX)[3];
          _RDX += 4;
          pointer_11[1] = value_43;
          pointer_11 += 2;
          if ( !--value_42 )
            goto LABEL_96;
        }
        else
        {
          _RDX += 3;
          ++pointer_11;
          if ( !--value_42 )
            goto LABEL_96;
        }
      }
      value_40 = 1;
      pointer_12 = (uint8 *)(value_38
                              + ((value_36 * AT(uint8, value_39, value_45)
                                + (uint32)value_334 * *(uint8 *)(value_39 + *(_QWORD *)(_RDX))
                                + value_34 * (uint32)AT(uint8, value_39, value_46)
                                + 0x4000) >> 15));
      goto LABEL_62;
    }
  }
  else
  {
    value_40 = 0;
    if ( value_37 )
    {
      value_56 = *pointer_1;
      pointer_14 = _RDX;
      do
      {
        while ( 1 )
        {
          LOW8(value_58) = *(_QWORD *)(_RDX);
          value_59 = (&_RDX)[2];
          value_60 = (&_RDX)[1];
          if ( *(_QWORD *)(_RDX) != (uint8)value_60 || (uint8)value_58 != value_59 )
          {
            value_40 = 1;
            value_58 = ((uint32)value_334 * (uint8)value_58 + value_34 * value_60 + value_36 * (uint32)value_59) >> 15;
          }
          *pointer_14 = value_58;
          if ( (value_33 & 4) == 0 )
            break;
          value_57 = (&_RDX)[3];
          _RDX += 4;
          pointer_14[1] = value_57;
          pointer_14 += 2;
          if ( !--value_56 )
            goto LABEL_96;
        }
        _RDX += 3;
        ++pointer_14;
        --value_56;
      }
      while ( value_56 );
    }
  }
LABEL_96:
  pointer_1 = pointer_46;
  value_64 = *((uint8 *)pointer_46 + 17);
  value_65 = *((uint8 *)pointer_46 + 18) - 2;
  *((uint8 *)pointer_46 + 18) = value_65;
  *((uint8 *)pointer_46 + 16) &= ~2u;
  value_66 = value_65 * value_64;
  *((uint8 *)pointer_46 + 19) = value_66;
  if ( value_66 < 8u )
    value_67 = (value_333 * (uint64)value_66 + 7) >> 3;
  else
    value_67 = value_333 * (value_66 >> 3);
  value_2 = value_335;
  *((uint64 *)pointer_46 + 1) = value_67;
  value_32 = AT(uint32, value_2, 204);
  if ( value_40 )
  {
    AT(uint8, value_2, 872) = 1;
    if ( (value_32 & 0x600000) == 0x400000 )
    {
      png_warning((void *)value_2, "png_do_rgb_to_gray found nongray pixel");
      value_32 = AT(uint32, value_2, 204);
    }
    if ( (value_32 & 0x600000) == 0x200000 )
    {
      text = "png_do_rgb_to_gray found nongray pixel";
      goto LABEL_645;
    }
  }
LABEL_103:
  if ( (value_32 & 0x4000) != 0 && (AT(uint8, value_2, 197) & 8) == 0 )
  {
    png_do_gray_to_rgb(pointer_1, AT(uint64, value_2, 448) + 1LL);
    value_32 = AT(uint32, value_2, 204);
  }
  if ( (value_32 & 0x80u) != 0 )
  {
    value_77 = value_2;
    pointer_17 = *(uint8 **)(value_2 + 448);
    value_78 = AT(uint64, value_2, 576);
    value_79 = AT(uint64, value_2, 592);
    value_80 = AT(uint64, value_2, 600);
    value_81 = AT(uint64, value_2, 584);
    value_82 = AT(uint64, value_2, 608);
    value_83 = AT(uint64, value_2, 616);
    value_84 = AT(uint32, value_2, 568);
    value_85 = AT(uint32, value_2, 200);
    value_86 = *pointer_1;
    _RCX = pointer_17 + 1;
    value_2 = value_335;
    switch ( *((uint8 *)pointer_1 + 16) )
    {
      case 0:
        switch ( *((uint8 *)pointer_1 + 17) )
        {
          case 1:
            if ( value_86 )
            {
              value_87 = AT(uint16, value_335, 656);
              value_88 = 7;
              do
              {
                value_90 = (uint8)*(_QWORD *)(_RCX);
                if ( ((value_90 >> value_88) & 1) == value_87 )
                  *(_QWORD *)(_RCX) = value_90 & (0x7F7Fu >> (7 - value_88)) | (AT(uint8, value_2, 540) << value_88);
                value_89 = value_88-- == 0;
                if ( value_89 )
                  value_88 = 7;
                _RCX += value_89;
                --value_86;
              }
              while ( value_86 );
            }
            break;
          case 2:
            if ( value_78 )
            {
              if ( value_86 )
              {
                value_232 = AT(uint16, value_335, 656);
                value_233 = 6;
                do
                {
                  value_234 = (uint8)*(_QWORD *)(_RCX);
                  value_236 = (value_234 >> value_233) & 3;
                  if ( value_236 == value_232 )
                  {
                    LOW8(value_234) = value_234 & (0x3F3Fu >> (6 - value_233)) | (AT(uint32, value_2, 540) << value_233);
                  }
                  else
                  {
                    value_234 = value_234 & (0x3F3Fu >> (6 - value_233)) | (*(uint8 *)(value_78 + 85LL * value_236) >> 6 << value_233);
                    value_2 = value_335;
                  }
                  *(_QWORD *)(_RCX) = value_234;
                  value_235 = value_233 == 0;
                  value_233 -= 2;
                  if ( value_235 )
                    value_233 = 6;
                  _RCX += value_235;
                  --value_86;
                }
                while ( value_86 );
              }
            }
            else if ( value_86 )
            {
              value_244 = AT(uint16, value_335, 656);
              value_245 = 6;
              do
              {
                value_247 = (uint8)*(_QWORD *)(_RCX);
                if ( ((value_247 >> value_245) & 3) == value_244 )
                  *(_QWORD *)(_RCX) = value_247 & (0x3F3Fu >> (6 - value_245)) | (AT(uint8, value_2, 540) << value_245);
                value_246 = value_245 == 0;
                value_245 -= 2;
                if ( value_246 )
                  value_245 = 6;
                _RCX += value_246;
                --value_86;
              }
              while ( value_86 );
            }
            break;
          case 4:
            if ( value_78 )
            {
              if ( value_86 )
              {
                value_227 = AT(uint16, value_335, 656);
                value_228 = 4;
                do
                {
                  value_229 = (uint8)*(_QWORD *)(_RCX);
                  value_231 = (value_229 >> value_228) & 0xF;
                  if ( value_231 == value_227 )
                  {
                    LOW8(value_229) = value_229 & (0xF0Fu >> (4 - value_228)) | (AT(uint32, value_2, 540) << value_228);
                  }
                  else
                  {
                    value_229 = value_229 & (0xF0Fu >> (4 - value_228)) | (*(uint8 *)(value_78 + (value_231 | (uint32)(16 * value_231))) >> 4 << value_228);
                    value_2 = value_335;
                  }
                  *(_QWORD *)(_RCX) = value_229;
                  value_230 = value_228 == 0;
                  value_228 -= 4;
                  if ( value_230 )
                    value_228 = 4;
                  _RCX += value_230;
                  --value_86;
                }
                while ( value_86 );
              }
            }
            else if ( value_86 )
            {
              value_240 = AT(uint16, value_335, 656);
              value_241 = 4;
              do
              {
                value_243 = (uint8)*(_QWORD *)(_RCX);
                if ( ((value_243 >> value_241) & 0xF) == value_240 )
                  *(_QWORD *)(_RCX) = value_243 & (0xF0Fu >> (4 - value_241)) | (AT(uint8, value_2, 540) << value_241);
                value_242 = value_241 == 0;
                value_241 -= 4;
                if ( value_242 )
                  value_241 = 4;
                _RCX += value_242;
                --value_86;
              }
              while ( value_86 );
            }
            break;
          case 8:
            if ( value_78 )
            {
              if ( value_86 )
              {
                value_237 = AT(uint16, value_335, 656);
                value_238 = 0;
                do
                {
                  if ( value_237 == (uint8)(&_RCX)[value_238] )
                    value_239 = AT(uint8, value_2, 540);
                  else
                    value_239 = *(uint8 *)(value_78 + (uint8)(&_RCX)[value_238]);
                  (&_RCX)[value_238++] = value_239;
                }
                while ( value_86 != (uint32)value_238 );
              }
            }
            else if ( value_86 )
            {
              value_248 = AT(uint16, value_335, 656);
              value_249 = 0;
              do
              {
                if ( value_248 == (uint8)(&_RCX)[value_249] )
                  (&_RCX)[value_249] = AT(uint8, value_2, 540);
                ++value_249;
              }
              while ( value_86 != (uint32)value_249 );
            }
            break;
          default:
            goto LABEL_107;
        }
        goto LABEL_107;
      case 2:
        if ( *((uint8 *)pointer_1 + 17) == 8 )
        {
          if ( value_78 )
          {
            if ( value_86 )
            {
              value_100 = AT(uint16, value_335, 650);
              pointer_18 = pointer_17 + 3;
              do
              {
                value_102 = (uint8)*(pointer_18 - 1);
                if ( JOIN32(AT(uint16, value_2, 652), value_100) == JOIN32(value_102, (uint8)*(pointer_18 - 2)) && AT(uint16, value_2, 654) == (uint8)*pointer_18 )
                {
                  *(pointer_18 - 2) = AT(uint8, value_2, 534);
                  *(pointer_18 - 1) = AT(uint8, value_2, 536);
                  value_101 = AT(uint8, value_2, 538);
                }
                else
                {
                  *(pointer_18 - 2) = *(uint8 *)(value_78 + (uint8)*(pointer_18 - 2));
                  *(pointer_18 - 1) = AT(uint8, value_78, value_102);
                  value_101 = *(uint8 *)(value_78 + (uint8)*pointer_18);
                }
                *pointer_18 = value_101;
                pointer_18 += 3;
                --value_86;
              }
              while ( value_86 );
            }
          }
          else if ( value_86 )
          {
            value_225 = AT(uint16, value_335, 650);
            pointer_30 = pointer_17 + 3;
            do
            {
              if ( value_225 == (uint8)*(pointer_30 - 2)
                && AT(uint16, value_2, 652) == (uint8)*(pointer_30 - 1)
                && AT(uint16, value_2, 654) == (uint8)*pointer_30 )
              {
                *(pointer_30 - 2) = AT(uint8, value_2, 534);
                *(pointer_30 - 1) = AT(uint8, value_2, 536);
                *pointer_30 = AT(uint8, value_2, 538);
              }
              pointer_30 += 3;
              --value_86;
            }
            while ( value_86 );
          }
        }
        else if ( value_81 )
        {
          if ( value_86 )
          {
            value_165 = AT(uint16, value_335, 650);
            _RDX = pointer_17 + 6;
            value_334 = value_335 + 538;
            do
            {
              value_166 = *(_QWORD *)((_RDX - 4));
              pointer_28 = pointer_1;
              value_167 = *(_QWORD *)((_RDX - 1));
              value_168 = *(_QWORD *)(_RDX);
              value_169 = *(_QWORD *)((_RDX - 2));
              value_170 = *(_QWORD *)((_RDX - 3));
              if ( (value_166 | (*(_QWORD *)((_RDX - 5)) << 8)) == value_165
                && (value_169 | (value_170 << 8)) == AT(uint16, value_335, 652)
                && (value_168 | (value_167 << 8)) == AT(uint16, value_335, 654) )
              {
                value_2 = value_335;
                _R9 = AT(uint16, value_335, 534);
                __asm { movbe   [rdx-5], r9w }
                _R9 = AT(uint16, value_2, 536);
                __asm { movbe   [rdx-3], r9w }
                pointer_27 = (int16 *)value_334;
              }
              else
              {
                _R11 = *(uint16 *)(*(uint64 *)(value_81 + 8LL * (value_166 >> value_84)) + 2LL * *(_QWORD *)((_RDX - 5)));
                __asm { movbe   [rdx-5], r11w }
                _R11 = *(uint16 *)(*(uint64 *)(value_81 + 8LL * (value_169 >> value_84)) + 2LL * value_170);
                value_2 = value_335;
                __asm { movbe   [rdx-3], r11w }
                pointer_27 = (int16 *)(*(uint64 *)(value_81 + 8LL * (value_168 >> value_84)) + (uint32)(2 * value_167));
              }
              _R9 = *pointer_27;
              pointer_1 = pointer_28;
              __asm { movbe   [rdx-1], r9w }
              _RDX += 6;
              --value_86;
            }
            while ( value_86 );
          }
        }
        else if ( value_86 )
        {
          value_226 = AT(uint16, value_335, 650);
          _RDX = pointer_17 + 6;
          do
          {
            __asm { movbe   si, [rdx-5] }
            if ( _SI == value_226 )
            {
              __asm { movbe   si, [rdx-3] }
              if ( _SI == AT(uint16, value_2, 652) )
              {
                __asm { movbe   si, [rdx-1] }
                if ( _SI == AT(uint16, value_2, 654) )
                {
                  _SI = AT(uint16, value_2, 534);
                  __asm { movbe   [rdx-5], si }
                  _SI = AT(uint16, value_2, 536);
                  __asm { movbe   [rdx-3], si }
                  _SI = AT(uint16, value_2, 538);
                  __asm { movbe   [rdx-1], si }
                }
              }
            }
            _RDX += 6;
            --value_86;
          }
          while ( value_86 );
        }
        goto LABEL_107;
      case 4:
        if ( *((uint8 *)pointer_1 + 17) == 8 )
        {
          if ( value_80 && value_79 && value_78 )
          {
            if ( value_86 )
            {
              value_97 = 0;
              do
              {
                value_99 = (uint8)(&_RCX)[2 * value_97 + 1];
                if ( (&_RCX)[2 * value_97 + 1] )
                {
                  if ( value_99 == 255 )
                  {
                    LOW8(value_98) = *(uint8 *)(value_78 + (uint8)(&_RCX)[2 * value_97]);
                  }
                  else
                  {
                    value_98 = (uint32)((uint16)(AT(uint16, value_2, 550) * (uint8)~(uint8)value_99
                                                           + value_99 * *(uint8 *)(value_80 + (uint8)(&_RCX)[2 * value_97])
                                                           + 128)
                                        + ((uint16)(AT(uint16, value_2, 550) * (uint8)~(uint8)value_99
                                                            + value_99 * *(uint8 *)(value_80 + (uint8)(&_RCX)[2 * value_97])
                                                            + 128) >> 8)) >> 8;
                    if ( (value_85 & 0x2000) == 0 )
                      LOW8(value_98) = *(uint8 *)(value_79 + (uint8)value_98);
                  }
                }
                else
                {
                  LOW8(value_98) = AT(uint8, value_2, 540);
                }
                (&_RCX)[2 * value_97++] = value_98;
              }
              while ( value_86 != (uint32)value_97 );
            }
          }
          else if ( value_86 )
          {
            value_197 = 0;
            do
            {
              value_199 = (uint8)pointer_17[2 * value_197 + 2];
              if ( value_199 != 255 )
              {
                if ( pointer_17[2 * value_197 + 2] )
                  value_198 = (uint32)((uint16)(AT(uint16, value_2, 540) * (uint8)~(uint8)value_199
                                                         + value_199 * (uint8)pointer_17[2 * value_197 + 1]
                                                         + 128)
                                      + ((uint16)(AT(uint16, value_2, 540) * (uint8)~(uint8)value_199
                                                          + value_199 * (uint8)pointer_17[2 * value_197 + 1]
                                                          + 128) >> 8)) >> 8;
                else
                  LOW8(value_198) = AT(uint8, value_2, 540);
                pointer_17[2 * value_197 + 1] = value_198;
              }
              ++value_197;
            }
            while ( value_86 != (uint32)value_197 );
          }
          goto LABEL_107;
        }
        if ( !value_81 || !value_82 || !value_83 )
        {
          if ( value_86 )
          {
            _RDX = 0;
            do
            {
              __asm { movbe   si, [rcx+rdx*4+2] }
              if ( _SI != 0xFFFF )
              {
                if ( _SI )
                {
                  value_200 = _SI * (uint16)__ROL2__(*(uint16 *)&(&_RCX)[4 * _RDX], 8);
                  value_201 = AT(uint16, value_2, 540) * (_SI ^ 0xFFFF);
                  value_202 = ((uint32)(value_201 + value_200 + 0x8000) >> 16) + value_200 + value_201 + 0x8000;
                  (&_RCX)[4 * _RDX] = HIGH8(value_202);
                  (&_RCX)[4 * _RDX + 1] = BYTE2(value_202);
                }
                else
                {
                  value_203 = AT(uint16, value_335, 540);
                  (&_RCX)[4 * _RDX] = HIGH8(value_203);
                  (&_RCX)[4 * _RDX + 1] = value_203;
                  value_2 = value_335;
                }
              }
              ++_RDX;
            }
            while ( value_86 != (uint32)_RDX );
          }
          goto LABEL_107;
        }
        if ( !value_86 )
          goto LABEL_107;
        _RDX = 0;
        while ( 1 )
        {
          __asm { movbe   si, [rcx+rdx*4+2] }
          if ( _SI )
          {
            if ( _SI != 0xFFFF )
            {
              value_162 = _SI
                   * *(uint16 *)(*(uint64 *)(value_83 + 8LL * ((uint8)(&_RCX)[4 * _RDX + 1] >> value_84)) + 2LL * (uint8)(&_RCX)[4 * _RDX]);
              value_163 = AT(uint16, value_335, 550) * (_SI ^ 0xFFFF);
              value_164 = ((uint32)(value_162 + value_163 + 0x8000) >> 16) + value_163 + value_162 + 0x8000;
              _EBX = HIGH16(value_164);
              if ( (value_85 & 0x2000) == 0 )
                LOW16(_EBX) = *(uint16 *)(*(uint64 *)(value_82 + 8LL * (BYTE2(value_164) >> value_84)) + 2LL * HIGH8(value_164));
              __asm { movbe   [rcx+rdx*4], bx }
              goto LABEL_299;
            }
            value_161 = *(uint16 *)(*(uint64 *)(value_81 + 8LL * ((uint8)(&_RCX)[4 * _RDX + 1] >> value_84)) + 2LL * (uint8)(&_RCX)[4 * _RDX]);
          }
          else
          {
            value_161 = AT(uint16, value_2, 540);
          }
          (&_RCX)[4 * _RDX] = HIGH8(value_161);
          (&_RCX)[4 * _RDX + 1] = value_161;
LABEL_299:
          value_2 = value_335;
          if ( value_86 == (uint32)++_RDX )
            goto LABEL_107;
        }
      case 6:
        if ( *((uint8 *)pointer_1 + 17) != 8 )
        {
          if ( value_81 && value_82 && value_83 )
          {
            if ( value_86 )
            {
              _RDX = 0;
              do
              {
                __asm { movbe   si, [rcx+rdx*8+6] }
                if ( _SI )
                {
                  if ( _SI == 0xFFFF )
                  {
                    value_172 = *(uint16 *)(*(uint64 *)(value_81 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 1] >> value_84)) + 2LL * (uint8)(&_RCX)[8 * _RDX]);
                    (&_RCX)[8 * _RDX] = HIGH8(value_172);
                    (&_RCX)[8 * _RDX + 1] = value_172;
                    _SI = *(uint16 *)(*(uint64 *)(value_81 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 3] >> value_84)) + 2LL * (uint8)(&_RCX)[8 * _RDX + 2]);
                    __asm { movbe   [rcx+rdx*8+2], si }
                    _SI = *(uint16 *)(*(uint64 *)(value_81 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 5] >> value_84)) + 2LL * (uint8)(&_RCX)[8 * _RDX + 4]);
                    __asm { movbe   [rcx+rdx*8+4], si }
                  }
                  else
                  {
                    value_173 = _SI ^ 0xFFFF;
                    value_174 = _SI
                         * *(uint16 *)(*(uint64 *)(value_83 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 1] >> value_84)) + 2LL * (uint8)(&_RCX)[8 * _RDX]);
                    value_175 = ((value_174 + value_173 * (uint32)AT(uint16, value_335, 544) + 0x8000) >> 16)
                         + value_173 * AT(uint16, value_335, 544)
                         + value_174
                         + 0x8000;
                    _R12D = HIGH16(value_175);
                    if ( (value_85 & 0x2000) == 0 )
                      LOW16(_R12D) = *(uint16 *)(*(uint64 *)(value_82 + 8LL * (BYTE2(value_175) >> value_84)) + 2LL * HIGH8(value_175));
                    __asm { movbe   [rcx+rdx*8], r12w }
                    value_176 = _SI
                         * *(uint16 *)(*(uint64 *)(value_83 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 3] >> value_84))
                                               + 2LL * (uint8)(&_RCX)[8 * _RDX + 2]);
                    value_177 = ((value_176 + value_173 * (uint32)AT(uint16, value_335, 546) + 0x8000) >> 16)
                         + value_173 * AT(uint16, value_335, 546)
                         + value_176
                         + 0x8000;
                    _R12D = HIGH16(value_177);
                    if ( (value_85 & 0x2000) == 0 )
                      LOW16(_R12D) = *(uint16 *)(*(uint64 *)(value_82 + 8LL * (BYTE2(value_177) >> value_84)) + 2LL * HIGH8(value_177));
                    __asm { movbe   [rcx+rdx*8+2], r12w }
                    value_178 = *(uint16 *)(*(uint64 *)(value_83 + 8LL * ((uint8)(&_RCX)[8 * _RDX + 5] >> value_84))
                                               + 2LL * (uint8)(&_RCX)[8 * _RDX + 4])
                         * _SI;
                    value_179 = ((value_178 + (uint32)AT(uint16, value_335, 548) * value_173 + 0x8000) >> 16)
                         + AT(uint16, value_335, 548) * value_173
                         + value_178
                         + 0x8000;
                    _EBX = HIGH16(value_179);
                    if ( (value_85 & 0x2000) == 0 )
                      LOW16(_EBX) = *(uint16 *)(*(uint64 *)(value_82 + 8LL * (BYTE2(value_179) >> value_84)) + 2LL * HIGH8(value_179));
                    __asm { movbe   [rcx+rdx*8+4], bx }
                  }
                  value_2 = value_335;
                }
                else
                {
                  value_171 = AT(uint16, value_335, 534);
                  (&_RCX)[8 * _RDX] = HIGH8(value_171);
                  (&_RCX)[8 * _RDX + 1] = value_171;
                  value_2 = value_335;
                  _SI = AT(uint16, value_335, 536);
                  __asm { movbe   [rcx+rdx*8+2], si }
                  _SI = AT(uint16, value_2, 538);
                  __asm { movbe   [rcx+rdx*8+4], si }
                }
                ++_RDX;
              }
              while ( value_86 != (uint32)_RDX );
            }
          }
          else if ( value_86 )
          {
            _RDX = 0;
            do
            {
              __asm { movbe   si, [rcx+rdx*8+6] }
              if ( _SI != 0xFFFF )
              {
                if ( _SI )
                {
                  __asm { movbe   di, [rcx+rdx*8+2] }
                  value_214 = _SI * (uint16)__ROL2__(*(uint16 *)&(&_RCX)[8 * _RDX], 8) + (_SI ^ 0xFFFF) * AT(uint16, value_2, 534);
                  value_215 = _DI;
                  __asm { movbe   di, [rcx+rdx*8+4] }
                  value_216 = ((uint32)(value_214 + 0x8000) >> 16) + value_214 + 0x8000;
                  value_2 = value_335;
                  (&_RCX)[8 * _RDX] = HIGH8(value_216);
                  (&_RCX)[8 * _RDX + 1] = BYTE2(value_216);
                  value_217 = _SI * _DI;
                  value_218 = (_SI ^ 0xFFFF) * AT(uint16, value_2, 536);
                  value_219 = (((uint32)_SI * value_215 + value_218 + 0x8000) >> 16) + value_218 + _SI * value_215 + 0x8000;
                  (&_RCX)[8 * _RDX + 2] = HIGH8(value_219);
                  (&_RCX)[8 * _RDX + 3] = BYTE2(value_219);
                  value_220 = (_SI ^ 0xFFFF) * AT(uint16, value_2, 538);
                  value_221 = ((uint32)(value_217 + value_220 + 0x8000) >> 16) + value_220 + value_217 + 0x8000;
                  (&_RCX)[8 * _RDX + 4] = HIGH8(value_221);
                  (&_RCX)[8 * _RDX + 5] = BYTE2(value_221);
                }
                else
                {
                  value_222 = AT(uint16, value_335, 534);
                  (&_RCX)[8 * _RDX] = HIGH8(value_222);
                  (&_RCX)[8 * _RDX + 1] = value_222;
                  value_2 = value_335;
                  _SI = AT(uint16, value_335, 536);
                  __asm { movbe   [rcx+rdx*8+2], si }
                  _SI = AT(uint16, value_2, 538);
                  __asm { movbe   [rcx+rdx*8+4], si }
                }
              }
              ++_RDX;
            }
            while ( value_86 != (uint32)_RDX );
          }
          goto LABEL_107;
        }
        if ( !value_80 || !value_79 || !value_78 )
        {
          if ( value_86 )
          {
            value_204 = 0;
            do
            {
              value_213 = (uint8)pointer_17[4 * value_204 + 4];
              if ( value_213 != 255 )
              {
                if ( pointer_17[4 * value_204 + 4] )
                {
                  value_205 = (uint8)~(uint8)value_213;
                  value_206 = value_213 * (uint8)pointer_17[4 * value_204 + 1];
                  value_207 = value_205 * AT(uint16, value_2, 534);
                  value_208 = (uint16)(value_206 + value_207 + 128) >> 8;
                  value_209 = value_207 + value_206;
                  value_210 = value_335;
                  pointer_17[4 * value_204 + 1] = (uint16)(value_208 + value_209 + 128) >> 8;
                  value_211 = value_213 * (uint8)pointer_17[4 * value_204 + 2];
                  pointer_17[4 * value_204 + 2] = (uint16)((uint8)((uint16)(value_211 + value_205 * AT(uint16, value_210, 536) + 128) >> 8)
                                                        + value_205 * AT(uint16, value_210, 536)
                                                        + value_211
                                                        + 128) >> 8;
                  value_212 = value_213 * (uint8)pointer_17[4 * value_204 + 3];
                  pointer_17[4 * value_204 + 3] = (uint16)((uint8)((uint16)(value_212 + value_205 * AT(uint16, value_335, 538) + 128) >> 8)
                                                        + value_205 * AT(uint16, value_335, 538)
                                                        + value_212
                                                        + 128) >> 8;
                  value_2 = value_335;
                }
                else
                {
                  pointer_17[4 * value_204 + 1] = AT(uint8, value_2, 534);
                  pointer_17[4 * value_204 + 2] = AT(uint8, value_2, 536);
                  pointer_17[4 * value_204 + 3] = AT(uint8, value_2, 538);
                }
              }
              ++value_204;
            }
            while ( value_86 != (uint32)value_204 );
          }
          goto LABEL_107;
        }
        if ( !value_86 )
          goto LABEL_107;
        value_103 = 0;
        break;
      default:
        value_2 = value_77;
        goto LABEL_107;
    }
    do
    {
      value_105 = (uint8)(&_RCX)[4 * value_103 + 3];
      if ( (&_RCX)[4 * value_103 + 3] )
      {
        if ( value_105 != 255 )
        {
          value_106 = (uint8)~(uint8)value_105;
          value_107 = value_105 * *(uint8 *)(value_80 + (uint8)(&_RCX)[4 * value_103]);
          value_108 = ((uint8)((uint16)(value_107 + value_106 * AT(uint16, value_2, 544) + 128) >> 8)
                + value_107
                + value_106 * (uint32)AT(uint16, value_2, 544)
                + 128) >> 8;
          if ( (value_85 & 0x2000) == 0 )
            LOW8(value_108) = *(uint8 *)(value_79 + (uint8)value_108);
          (&_RCX)[4 * value_103] = value_108;
          value_109 = value_105 * *(uint8 *)(value_80 + (uint8)(&_RCX)[4 * value_103 + 1]);
          value_110 = ((uint8)((uint16)(value_109 + value_106 * AT(uint16, value_335, 546) + 128) >> 8)
                + value_109
                + value_106 * (uint32)AT(uint16, value_335, 546)
                + 128) >> 8;
          if ( (value_85 & 0x2000) == 0 )
            LOW8(value_110) = *(uint8 *)(value_79 + (uint8)value_110);
          (&_RCX)[4 * value_103 + 1] = value_110;
          value_111 = value_105 * *(uint8 *)(value_80 + (uint8)(&_RCX)[4 * value_103 + 2]);
          value_112 = ((uint8)((uint16)(value_111 + value_106 * AT(uint16, value_335, 548) + 128) >> 8)
                + value_111
                + value_106 * (uint32)AT(uint16, value_335, 548)
                + 128) >> 8;
          if ( (value_85 & 0x2000) == 0 )
            LOW8(value_112) = *(uint8 *)(value_79 + (uint8)value_112);
          value_2 = value_335;
          (&_RCX)[4 * value_103 + 2] = value_112;
          goto LABEL_181;
        }
        (&_RCX)[4 * value_103] = *(uint8 *)(value_78 + (uint8)(&_RCX)[4 * value_103]);
        (&_RCX)[4 * value_103 + 1] = *(uint8 *)(value_78 + (uint8)(&_RCX)[4 * value_103 + 1]);
        value_104 = *(uint8 *)(value_78 + (uint8)(&_RCX)[4 * value_103 + 2]);
      }
      else
      {
        (&_RCX)[4 * value_103] = AT(uint8, value_2, 534);
        (&_RCX)[4 * value_103 + 1] = AT(uint8, value_2, 536);
        value_104 = AT(uint8, value_2, 538);
      }
      (&_RCX)[4 * value_103 + 2] = value_104;
LABEL_181:
      ++value_103;
    }
    while ( value_86 != (uint32)value_103 );
  }
LABEL_107:
  value_68 = AT(uint32, value_2, 204);
  if ( (value_68 & 0x602000) != 0x2000 )
    goto LABEL_139;
  if ( (value_68 & 0x80u) != 0 )
  {
    if ( AT(uint16, value_2, 504) )
      goto LABEL_139;
    value_69 = AT(uint8, value_2, 511);
    if ( (value_69 & 4) != 0 )
      goto LABEL_139;
  }
  else
  {
    value_69 = AT(uint8, value_2, 511);
  }
  if ( value_69 != 3 )
  {
    if ( (_RCX = AT(uint64, value_2, 448),
          value_70 = AT(uint64, value_2, 576),
          value_71 = AT(uint64, value_2, 584),
          value_72 = AT(uint32, value_2, 568),
          value_73 = *pointer_1,
          value_74 = *((uint8 *)pointer_1 + 17),
          value_74 <= 8u)
      && value_70
      || value_74 == 16 && value_71 )
    {
      pointer_15 = (uint8 *)(_RCX + 1);
      switch ( *((uint8 *)pointer_1 + 16) )
      {
        case 0:
          if ( value_74 == 2 && value_73 )
          {
            value_75 = 0;
            pointer_16 = (uint8 *)(_RCX + 1);
            LOW32(value_334) = AT(uint32, value_2, 568);
            do
            {
              value_75 += 4;
              value_76 = *pointer_16 & 0x30;
              *pointer_16 = *(uint8 *)(value_70
                               + (*pointer_16 & 0xC0
                                | (uint64)(((uint8)(*pointer_16 & 0xC0) >> 2)
                                                   | ((uint8)(*pointer_16 & 0xC0) >> 4)
                                                   | ((uint8)*pointer_16 >> 6))))
                    & 0xC0
                    | (*(uint8 *)(value_70 + (value_76 | (((uint32)value_76 >> 2) + 4 * (uint32)value_76) | ((uint32)value_76 >> 4))) >> 2) & 0x30
                    | (*(uint8 *)(value_70 + (*pointer_16 & 0xC | (uint64)((20 * (*pointer_16 & 0xC)) | ((uint8)(*pointer_16 & 0xC) >> 2)))) >> 4) & 0xC
                    | (*(uint8 *)(value_70 + 85LL * (*pointer_16 & 3)) >> 6);
              ++pointer_16;
            }
            while ( value_75 < value_73 );
            value_2 = value_335;
            LOW8(value_72) = value_334;
            value_74 = *((uint8 *)pointer_1 + 17);
          }
          if ( value_74 == 4 )
          {
            if ( value_73 )
            {
              for ( i = 0; i < value_73; i += 2 )
              {
                *pointer_15 = *(uint8 *)(value_70 + (*pointer_15 & 0xF0 | (uint64)(*pointer_15 >> 4))) & 0xF0
                     | (*(uint8 *)(value_70 + (*pointer_15 & 0xF | (uint64)(16 * (*pointer_15 & 0xFu)))) >> 4);
                ++pointer_15;
              }
            }
          }
          else if ( value_74 == 8 )
          {
            if ( value_73 )
            {
              value_250 = 0;
              do
              {
                pointer_15[value_250] = *(uint8 *)(value_70 + pointer_15[value_250]);
                ++value_250;
              }
              while ( value_73 != (uint32)value_250 );
            }
          }
          else if ( value_74 == 16 && value_73 )
          {
            _RDX = 0;
            do
            {
              _DI = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(uint8 *)(_RCX + 2 * _RDX + 2) >> value_72)) + 2LL * *(uint8 *)(_RCX + 2 * _RDX + 1));
              __asm { movbe   [rcx+rdx*2+1], di }
              ++_RDX;
            }
            while ( value_73 != (uint32)_RDX );
          }
          break;
        case 2:
          if ( value_74 == 8 )
          {
            for ( ; value_73; --value_73 )
            {
              *pointer_15 = *(uint8 *)(value_70 + *pointer_15);
              pointer_15[1] = *(uint8 *)(value_70 + pointer_15[1]);
              pointer_15[2] = *(uint8 *)(value_70 + pointer_15[2]);
              pointer_15 += 3;
            }
          }
          else if ( value_73 )
          {
            _RCX = (uint8 *)(_RCX + 6);
            do
            {
              _DX = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(_QWORD *)((_RCX - 4)) >> value_72)) + 2LL * *(_QWORD *)((_RCX - 5)));
              __asm { movbe   [rcx-5], dx }
              _DX = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(_QWORD *)((_RCX - 2)) >> value_72)) + 2LL * *(_QWORD *)((_RCX - 3)));
              __asm { movbe   [rcx-3], dx }
              _DX = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(_QWORD *)(_RCX) >> value_72)) + 2LL * *(_QWORD *)((_RCX - 1)));
              __asm { movbe   [rcx-1], dx }
              _RCX += 6;
              --value_73;
            }
            while ( value_73 );
          }
          break;
        case 4:
          if ( value_74 == 8 )
          {
            if ( value_73 )
            {
              value_223 = 0;
              do
              {
                pointer_15[2 * value_223] = *(uint8 *)(value_70 + pointer_15[2 * value_223]);
                ++value_223;
              }
              while ( value_73 != (uint32)value_223 );
            }
          }
          else if ( value_73 )
          {
            _RDX = 0;
            do
            {
              _R8 = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(uint8 *)(_RCX + 4 * _RDX + 2) >> value_72)) + 2LL * *(uint8 *)(_RCX + 4 * _RDX + 1));
              __asm { movbe   [rcx+rdx*4+1], r8w }
              ++_RDX;
            }
            while ( value_73 != (uint32)_RDX );
          }
          break;
        case 6:
          if ( value_74 == 8 )
          {
            if ( value_73 )
            {
              value_224 = 0;
              do
              {
                pointer_15[4 * value_224] = *(uint8 *)(value_70 + pointer_15[4 * value_224]);
                pointer_15[4 * value_224 + 1] = *(uint8 *)(value_70 + pointer_15[4 * value_224 + 1]);
                pointer_15[4 * value_224 + 2] = *(uint8 *)(value_70 + pointer_15[4 * value_224 + 2]);
                ++value_224;
              }
              while ( value_73 != (uint32)value_224 );
            }
          }
          else if ( value_73 )
          {
            _RDX = 0;
            do
            {
              _R8 = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(uint8 *)(_RCX + 8 * _RDX + 2) >> value_72)) + 2LL * *(uint8 *)(_RCX + 8 * _RDX + 1));
              __asm { movbe   [rcx+rdx*8+1], r8w }
              _R8 = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(uint8 *)(_RCX + 8 * _RDX + 4) >> value_72)) + 2LL * *(uint8 *)(_RCX + 8 * _RDX + 3));
              __asm { movbe   [rcx+rdx*8+3], r8w }
              _R8 = *(uint16 *)(*(uint64 *)(value_71 + 8LL * (*(uint8 *)(_RCX + 8 * _RDX + 6) >> value_72)) + 2LL * *(uint8 *)(_RCX + 8 * _RDX + 5));
              __asm { movbe   [rcx+rdx*8+5], r8w }
              ++_RDX;
            }
            while ( value_73 != (uint32)_RDX );
          }
          break;
        default:
          break;
      }
    }
  }
LABEL_139:
  value_91 = AT(uint32, value_2, 204);
  _RCX = (uint32)~value_91;
  if ( (_RCX & 0x40080) == 0 )
  {
    _RCX = *((uint8 *)pointer_1 + 16) | 2u;
    if ( (uint32)_RCX == 6 )
    {
      png_do_strip_channel(pointer_1, AT(uint32, value_2, 448) + 1, 0);
      value_91 = AT(uint32, value_2, 204);
    }
  }
  if ( (value_91 & 0x800000) != 0 )
  {
    value_92 = *((uint8 *)pointer_1 + 16);
    if ( (value_92 & 4) != 0 )
    {
      _RCX = AT(uint64, value_2, 448);
      value_93 = *pointer_1;
      value_94 = *((uint8 *)pointer_1 + 17);
      if ( value_94 != 16 )
      {
        if ( value_94 == 8 )
        {
          value_95 = AT(uint64, value_2, 592);
          if ( value_95 )
          {
            if ( value_93 )
            {
              value_96 = (pointer_1[4] & 2) + 2LL;
              _RCX += value_96;
              do
              {
                *(uint8 *)_RCX = *(uint8 *)(value_95 + *(uint8 *)_RCX);
                _RCX += value_96;
                --value_93;
              }
              while ( value_93 );
            }
            goto LABEL_198;
          }
        }
LABEL_197:
        png_warning((void *)value_2, "png_do_encode_alpha: unexpected call");
        goto LABEL_198;
      }
      value_113 = AT(uint64, value_2, 608);
      if ( !value_113 )
        goto LABEL_197;
      if ( value_93 )
      {
        value_114 = AT(uint32, value_2, 568);
        value_115 = 4LL * ((uint8)(value_92 & 2) >> 1) + 4;
        _RCX += value_115;
        do
        {
          _R8 = *(uint16 *)(*(uint64 *)(value_113 + 8LL * (*(uint8 *)_RCX >> value_114)) + 2LL * *(uint8 *)(_RCX - 1));
          __asm { movbe   [rcx-1], r8w }
          _RCX += value_115;
          --value_93;
        }
        while ( value_93 );
      }
    }
  }
LABEL_198:
  value_116 = AT(uint32, value_2, 204);
  if ( (value_116 & 0x4000000) != 0 && *((uint8 *)pointer_1 + 17) == 16 )
  {
    value_117 = *((uint64 *)pointer_1 + 1);
    if ( value_117 > 0 )
    {
      value_118 = AT(uint64, value_2, 448);
      value_119 = 0;
      value_120 = value_118 + value_117 + 1;
      value_121 = value_118 + 1;
      do
      {
        value_122 = value_121 + 2 * value_119 + 2;
        AT(uint8, value_121, value_119) = *(uint8 *)(value_121 + 2 * value_119)
                                + ((0xFFFF * (*(uint8 *)(value_121 + 2 * value_119 + 1) - (uint32)*(uint8 *)(value_121 + 2 * value_119)) + 8388480) >> 24);
        ++value_119;
      }
      while ( value_122 < value_120 );
      value_116 = AT(uint32, value_2, 204);
    }
    *((uint8 *)pointer_1 + 17) = 8;
    value_123 = *((uint8 *)pointer_1 + 18);
    *((uint8 *)pointer_1 + 19) = 8 * value_123;
    _RCX = *pointer_1 * value_123;
    *((uint64 *)pointer_1 + 1) = _RCX;
  }
  if ( (value_116 & 0x400) != 0 && *((uint8 *)pointer_1 + 17) == 16 )
  {
    value_124 = *((uint64 *)pointer_1 + 1);
    if ( value_124 > 0 )
    {
      value_125 = AT(uint64, value_2, 448);
      value_126 = value_125 + value_124 + 1;
      pointer_19 = (uint8 *)(value_125 + 1);
      pointer_20 = pointer_19;
      do
      {
        value_127 = *pointer_19;
        pointer_19 += 2;
        *pointer_20++ = value_127;
      }
      while ( (uint64)pointer_19 < value_126 );
      value_116 = AT(uint32, value_2, 204);
    }
    *((uint8 *)pointer_1 + 17) = 8;
    value_128 = *((uint8 *)pointer_1 + 18);
    *((uint8 *)pointer_1 + 19) = 8 * value_128;
    _RCX = *pointer_1 * value_128;
    *((uint64 *)pointer_1 + 1) = _RCX;
  }
  if ( (value_116 & 0x40) != 0 )
  {
    if ( *((uint8 *)pointer_1 + 17) != 8 )
    {
LABEL_230:
      if ( *((uint64 *)pointer_1 + 1) )
      {
        value_116 = AT(uint32, value_2, 204);
        goto LABEL_232;
      }
      text = "png_do_quantize returned rowbytes=0";
LABEL_645:
      png_error(value_2, text);
    }
    value_129 = AT(uint64, value_2, 784);
    value_130 = AT(uint64, value_2, 792);
    value_131 = *pointer_1;
    value_132 = *((uint8 *)pointer_1 + 16);
    _RCX = AT(uint64, value_2, 448) + 1LL;
    if ( value_129 && value_132 == 2 )
    {
      if ( *pointer_1 )
      {
        value_133 = 0;
        pointer_21 = (uint8 *)(AT(uint64, value_2, 448) + 1LL);
        do
        {
          value_134 = *pointer_21;
          value_135 = pointer_21[1];
          value_136 = pointer_21[2];
          pointer_21 += 3;
          *(uint8 *)(_RCX + value_133++) = *(uint8 *)(value_129 + ((value_134 >> 3 << 10) | (32 * (value_135 >> 3)) | (value_136 >> 3)));
        }
        while ( (uint32)value_131 != (uint32)value_133 );
        goto LABEL_225;
      }
    }
    else
    {
      if ( !value_129 || value_132 != 6 )
      {
        if ( value_130 && value_132 == 3 && (uint32)value_131 )
        {
          value_160 = 0;
          do
          {
            AT(uint8, _RCX, value_160) = *(uint8 *)(value_130 + AT(uint8, _RCX, value_160));
            ++value_160;
          }
          while ( (uint32)value_131 != (uint32)value_160 );
        }
        goto LABEL_230;
      }
      if ( *pointer_1 )
      {
        value_137 = 0;
        do
        {
          AT(uint8, _RCX, value_137) = *(uint8 *)(value_129
                                             + ((*(uint8 *)(_RCX + 4 * value_137) >> 3 << 10)
                                              | (32 * (*(uint8 *)(_RCX + 4 * value_137 + 1) >> 3))
                                              | (*(uint8 *)(_RCX + 4 * value_137 + 2) >> 3)));
          ++value_137;
        }
        while ( (uint32)value_131 != (uint32)value_137 );
LABEL_225:
        value_138 = *((uint8 *)pointer_1 + 17);
        *((uint8 *)pointer_1 + 16) = 3;
        *((uint8 *)pointer_1 + 18) = 1;
        *((uint8 *)pointer_1 + 19) = value_138;
        if ( value_138 < 8 )
        {
          _RCX = (value_131 * value_138 + 7) >> 3;
LABEL_229:
          *((uint64 *)pointer_1 + 1) = _RCX;
          goto LABEL_230;
        }
LABEL_228:
        _RCX = value_131 * ((uint8)value_138 >> 3);
        goto LABEL_229;
      }
    }
    *((uint8 *)pointer_1 + 16) = 3;
    *((uint16 *)pointer_1 + 9) = 2049;
    LOW8(value_138) = 8;
    goto LABEL_228;
  }
LABEL_232:
  if ( (value_116 & 0x200) != 0 && *((uint8 *)pointer_1 + 17) == 8 && *((uint8 *)pointer_1 + 16) != 3 )
  {
    value_139 = *((uint64 *)pointer_1 + 1);
    if ( value_139 > 0 )
    {
      value_140 = AT(uint64, value_2, 448);
      value_141 = value_140 + 1;
      text_1 = (char *)(value_139 + value_140);
      value_142 = value_139 + value_139 + value_141;
      do
      {
        value_143 = *text_1;
        *(uint8 *)(value_142 - 1) = *text_1;
        *(uint8 *)(value_142 - 2) = value_143;
        value_142 -= 2LL;
      }
      while ( value_142 > (uint64)text_1-- );
      value_139 = *((uint64 *)pointer_1 + 1);
      value_116 = AT(uint32, value_2, 204);
    }
    *((uint64 *)pointer_1 + 1) = 2 * value_139;
    *((uint8 *)pointer_1 + 17) = 16;
    _RCX = *((uint8 *)pointer_1 + 18);
    LOW8(_RCX) = 16 * _RCX;
    *((uint8 *)pointer_1 + 19) = _RCX;
  }
  if ( (value_116 & 0x4000) != 0 && (AT(uint8, value_2, 197) & 8) != 0 )
  {
    png_do_gray_to_rgb(pointer_1, AT(uint64, value_2, 448) + 1LL);
    value_116 = AT(uint32, value_2, 204);
  }
  if ( (value_116 & 0x20) != 0 )
  {
    png_do_invert(pointer_1, AT(uint64, value_2, 448) + 1LL);
    value_116 = AT(uint32, value_2, 204);
  }
  if ( (value_116 & 0x80000) != 0 )
  {
    value_144 = AT(uint64, value_2, 448);
    _RCX = *pointer_1;
    value_145 = *((uint8 *)pointer_1 + 16);
    if ( value_145 == 4 )
    {
      if ( *((uint8 *)pointer_1 + 17) == 8 )
      {
        if ( (uint32)_RCX )
        {
          pointer_23 = (uint8 *)(*((uint64 *)pointer_1 + 1) + value_144);
          do
          {
            *pointer_23 = ~*pointer_23;
            pointer_23 -= 2;
            _RCX = (uint32)(_RCX - 1);
          }
          while ( (uint32)_RCX );
        }
      }
      else if ( (uint32)_RCX )
      {
        pointer_25 = (uint8 *)(*((uint64 *)pointer_1 + 1) + value_144);
        do
        {
          *pointer_25 = ~*pointer_25;
          *(pointer_25 - 1) = ~*(pointer_25 - 1);
          pointer_25 -= 4;
          _RCX = (uint32)(_RCX - 1);
        }
        while ( (uint32)_RCX );
      }
    }
    else if ( value_145 == 6 )
    {
      if ( *((uint8 *)pointer_1 + 17) == 8 )
      {
        if ( (uint32)_RCX )
        {
          pointer_22 = (uint8 *)(*((uint64 *)pointer_1 + 1) + value_144);
          do
          {
            *pointer_22 = ~*pointer_22;
            pointer_22 -= 4;
            _RCX = (uint32)(_RCX - 1);
          }
          while ( (uint32)_RCX );
        }
      }
      else if ( (uint32)_RCX )
      {
        pointer_24 = (uint8 *)(*((uint64 *)pointer_1 + 1) + value_144);
        do
        {
          *pointer_24 = ~*pointer_24;
          *(pointer_24 - 1) = ~*(pointer_24 - 1);
          pointer_24 -= 8;
          _RCX = (uint32)(_RCX - 1);
        }
        while ( (uint32)_RCX );
      }
    }
  }
  value_146 = AT(uint32, value_2, 204);
  if ( (value_146 & 8) != 0 )
  {
    value_147 = *((uint8 *)pointer_1 + 16);
    if ( value_147 != 3 )
    {
      value_148 = *((uint8 *)pointer_1 + 17);
      if ( (value_147 & 2) != 0 )
      {
        value_151 = AT(uint8, value_2, 631);
        value_149 = AT(uint8, value_2, 629);
        buffer_1[1] = value_148 - AT(uint8, value_2, 630);
        buffer_1[2] = value_148 - value_151;
        value_150 = 3;
      }
      else
      {
        value_149 = AT(uint8, value_2, 632);
        value_150 = 1;
      }
      _RCX = AT(uint64, value_2, 448);
      buffer_1[0] = value_148 - value_149;
      if ( (value_147 & 4) != 0 )
      {
        value_152 = (uint32)value_150++;
        buffer_1[value_152] = value_148 - AT(uint8, value_2, 633);
      }
      _RAX = _RCX + 1;
      value_153 = 0;
      value_154 = 0;
      do
      {
        value_155 = buffer_1[value_153];
        if ( value_155 < value_148 && value_155 > 0 )
          value_154 = 1;
        else
          value_155 = 0;
        buffer_1[value_153++] = value_155;
      }
      while ( value_150 != value_153 );
      if ( value_154 )
      {
        value_2 = value_335;
        switch ( __ROR4__(value_148 - 2, 1) )
        {
          case 0:
            value_156 = *((uint64 *)pointer_1 + 1);
            if ( value_156 <= 0 )
              goto LABEL_495;
            value_157 = _RCX + 2;
            pointer_26 = (uint8 *)(_RCX + 1);
            if ( value_156 + _RCX + 1 > (uint64)(_RCX + 2) )
              value_157 = value_156 + _RCX + 1;
            value_158 = value_157 + ~_RCX;
            if ( value_158 < 0x10 )
              goto LABEL_493;
            if ( value_158 >= 0x80 )
            {
              vector_5 = v256_pbroadcastb(*(Vec128 *)&png_byte_3499530);
              value_251 = 0;
              value_159 = value_158 & 0xFFFFFFFFFFFFFF80LL;
              do
              {
                vector_6 = v256_psrlw(*(Vec256 *)(_RCX + value_251 + 1), 1);
                vector_7 = v256_psrlw(*(Vec256 *)(_RCX + value_251 + 33), 1);
                vector_8 = v256_psrlw(*(Vec256 *)(_RCX + value_251 + 65), 1);
                vector_9 = v256_psrlw(*(Vec256 *)(_RCX + value_251 + 97), 1);
                *(uint64 *)&wide_5 = vector_6.m256i_i64[0] & vector_5.m256i_i64[0];
                *((uint64 *)&wide_5 + 1) = vector_6.m256i_i64[1] & vector_5.m256i_i64[1];
                *(uint64 *)&wide_6 = vector_6.m256i_i64[2] & vector_5.m256i_i64[2];
                *((uint64 *)&wide_6 + 1) = vector_6.m256i_i64[3] & vector_5.m256i_i64[3];
                *(uint64 *)&wide_7 = vector_7.m256i_i64[0] & vector_5.m256i_i64[0];
                *((uint64 *)&wide_7 + 1) = vector_7.m256i_i64[1] & vector_5.m256i_i64[1];
                *(uint64 *)&wide_8 = vector_7.m256i_i64[2] & vector_5.m256i_i64[2];
                *((uint64 *)&wide_8 + 1) = vector_7.m256i_i64[3] & vector_5.m256i_i64[3];
                *(uint64 *)&wide_9 = vector_8.m256i_i64[0] & vector_5.m256i_i64[0];
                *((uint64 *)&wide_9 + 1) = vector_8.m256i_i64[1] & vector_5.m256i_i64[1];
                *(uint64 *)&wide_10 = vector_8.m256i_i64[2] & vector_5.m256i_i64[2];
                *((uint64 *)&wide_10 + 1) = vector_8.m256i_i64[3] & vector_5.m256i_i64[3];
                *(uint64 *)&wide_11 = vector_9.m256i_i64[0] & vector_5.m256i_i64[0];
                *((uint64 *)&wide_11 + 1) = vector_9.m256i_i64[1] & vector_5.m256i_i64[1];
                *(uint64 *)&wide_12 = vector_9.m256i_i64[2] & vector_5.m256i_i64[2];
                *((uint64 *)&wide_12 + 1) = vector_9.m256i_i64[3] & vector_5.m256i_i64[3];
                *(uint128 *)(_RCX + value_251 + 1) = wide_5;
                *(uint128 *)(_RCX + value_251 + 17) = wide_6;
                *(uint128 *)(_RCX + value_251 + 33) = wide_7;
                *(uint128 *)(_RCX + value_251 + 49) = wide_8;
                *(uint128 *)(_RCX + value_251 + 65) = wide_9;
                *(uint128 *)(_RCX + value_251 + 81) = wide_10;
                *(uint128 *)(_RCX + value_251 + 97) = wide_11;
                *(uint128 *)(_RCX + value_251 + 113) = wide_12;
                value_251 += 128;
              }
              while ( value_159 != value_251 );
              if ( value_158 == value_159 )
                goto LABEL_495;
              if ( (value_158 & 0x70) == 0 )
              {
                pointer_26 = (uint8 *)(_RAX + value_159);
LABEL_493:
                pointer_32 = (uint8 *)(value_156 + _RAX);
                do
                {
                  _RCX = *pointer_26;
                  LOW8(_RCX) = ((uint8)_RCX >> 1) & 0x55;
                  *pointer_26++ = _RCX;
                }
                while ( pointer_26 < pointer_32 );
LABEL_495:
                value_146 = AT(uint32, value_2, 204);
                goto LABEL_496;
              }
            }
            else
            {
              value_159 = 0;
            }
            vector_10 = v_pbroadcastb((Vec128)0x55u);
            _RCX = value_158 & 0xFFFFFFFFFFFFFFF0LL;
            pointer_26 = (uint8 *)(_RAX + (value_158 & 0xFFFFFFFFFFFFFFF0LL));
            do
            {
              AT(uint128, _RAX, value_159) = *(uint128 *)&PUT_DOWN(v_psrlw(AT(Vec128, _RAX, value_159), 1)) & *(uint128 *)&vector_10;
              value_159 += 16LL;
            }
            while ( _RCX != value_159 );
            if ( value_158 == _RCX )
              goto LABEL_495;
            goto LABEL_493;
          case 1:
            value_182 = *((uint64 *)pointer_1 + 1);
            if ( value_182 <= 0 )
              goto LABEL_495;
            value_183 = buffer_1[0];
            value_184 = value_182 + _RCX + 1;
            value_185 = _RCX + 2;
            value_186 = ~_RCX;
            value_187 = (0xFu >> LOW_INT8(buffer_1[0])) | (16 * (0xFu >> LOW_INT8(buffer_1[0])));
            if ( value_184 > value_185 )
              value_185 = value_184;
            _RCX = value_185 + value_186;
            pointer_29 = (uint8 *)_RAX;
            if ( (uint64)_RCX < 0x10 )
              goto LABEL_489;
            value_188 = buffer_1[0];
            if ( (uint64)_RCX >= 0x20 )
            {
              vector_11.m256i_i32[0] = buffer_1[0];
              vector_11.m256i_i32[1] = buffer_1[0];
              vector_11.m256i_i32[2] = buffer_1[0];
              vector_11.m256i_i32[3] = buffer_1[0];
              vector_11.m256i_i32[4] = buffer_1[0];
              vector_11.m256i_i32[5] = buffer_1[0];
              vector_11.m256i_i32[6] = buffer_1[0];
              vector_11.m256i_i32[7] = buffer_1[0];
              LOW32(value_252) = (0xFu >> LOW_INT8(buffer_1[0])) | (16 * (0xFu >> LOW_INT8(buffer_1[0])));
              HIGH32(value_252) = value_252;
              LOW32(value_253) = value_252;
              HIGH32(value_253) = value_252;
              LOW32(value_254) = value_252;
              HIGH32(value_254) = value_252;
              LOW32(value_255) = value_252;
              HIGH32(value_255) = value_252;
              value_256 = 0;
              value_189 = _RCX & 0xFFFFFFFFFFFFFFE0LL;
              do
              {
                vector_12 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)(_RAX + value_256 + 24)), vector_11);
                vector_13 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)(_RAX + value_256 + 16)), vector_11);
                vector_14 = v256_psrlvd(v256_pmovzxbd(AT(Vec128, _RAX, value_256)), vector_11);
                vector_15 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)(_RAX + value_256 + 8)), vector_11);
                *(uint64 *)&wide_13 = vector_13.m256i_i64[0] & value_252;
                *((uint64 *)&wide_13 + 1) = vector_13.m256i_i64[1] & value_253;
                *(uint64 *)&wide_14 = vector_13.m256i_i64[2] & value_254;
                *((uint64 *)&wide_14 + 1) = vector_13.m256i_i64[3] & value_255;
                *(uint128 *)vector_13.m256i_i8 = wide_13;
                *(uint128 *)&vector_13.m256i_u64[2] = wide_14;
                *(uint64 *)&wide_15 = vector_12.m256i_i64[0] & value_252;
                *((uint64 *)&wide_15 + 1) = vector_12.m256i_i64[1] & value_253;
                *(uint64 *)&wide_16 = vector_12.m256i_i64[2] & value_254;
                *((uint64 *)&wide_16 + 1) = vector_12.m256i_i64[3] & value_255;
                *(uint128 *)vector_12.m256i_i8 = wide_15;
                *(uint128 *)&vector_12.m256i_u64[2] = wide_16;
                *(uint64 *)&wide_17 = vector_14.m256i_i64[0] & value_252;
                *((uint64 *)&wide_17 + 1) = vector_14.m256i_i64[1] & value_253;
                *(uint64 *)&wide_18 = vector_14.m256i_i64[2] & value_254;
                *((uint64 *)&wide_18 + 1) = vector_14.m256i_i64[3] & value_255;
                *(uint128 *)vector_14.m256i_i8 = wide_17;
                *(uint128 *)&vector_14.m256i_u64[2] = wide_18;
                vector_16 = v256_packusdw(vector_13, vector_12);
                *(uint64 *)&wide_19 = vector_15.m256i_i64[0] & value_252;
                *((uint64 *)&wide_19 + 1) = vector_15.m256i_i64[1] & value_253;
                *(uint64 *)&wide_20 = vector_15.m256i_i64[2] & value_254;
                *((uint64 *)&wide_20 + 1) = vector_15.m256i_i64[3] & value_255;
                *(uint128 *)vector_12.m256i_i8 = wide_19;
                *(uint128 *)&vector_12.m256i_u64[2] = wide_20;
                AT(Vec256, _RAX, value_256) = v256_permq(v256_packuswb(v256_permq(v256_packusdw(vector_14, vector_12), 216), v256_permq(vector_16, 216)), 216);
                value_256 += 32;
              }
              while ( value_189 != value_256 );
              if ( _RCX == value_189 )
                goto LABEL_495;
              if ( (_RCX & 0x10) == 0 )
              {
                pointer_29 = (uint8 *)(_RAX + value_189);
LABEL_489:
                pointer_31 = (uint8 *)(value_182 + _RAX);
                do
                {
                  _RCX = value_187 & ((uint8)*pointer_29 >> value_183);
                  *pointer_29 = value_187 & ((uint8)*pointer_29 >> value_183);
                  ++pointer_29;
                }
                while ( pointer_29 < pointer_31 );
                goto LABEL_495;
              }
            }
            else
            {
              value_189 = 0;
            }
            vector_1.m256i_i32[0] = value_188;
            vector_1.m256i_i32[1] = value_188;
            vector_1.m256i_i32[2] = value_188;
            vector_1.m256i_i32[3] = value_188;
            vector_1.m256i_i32[4] = value_188;
            vector_1.m256i_i32[5] = value_188;
            vector_1.m256i_i32[6] = value_188;
            vector_1.m256i_i32[7] = value_188;
            LOW32(value_190) = value_187;
            HIGH32(value_190) = value_187;
            LOW32(value_191) = value_187;
            HIGH32(value_191) = value_187;
            LOW32(value_192) = value_187;
            HIGH32(value_192) = value_187;
            LOW32(value_193) = value_187;
            HIGH32(value_193) = value_187;
            value_194 = _RCX & 0xFFFFFFFFFFFFFFF0LL;
            pointer_29 = (uint8 *)(_RAX + (_RCX & 0xFFFFFFFFFFFFFFF0LL));
            do
            {
              vector_2 = v256_psrlvd(v256_pmovzxbd(AT(Vec128, _RAX, value_189)), vector_1);
              vector_3 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)(_RAX + value_189 + 8)), vector_1);
              *(uint64 *)&wide_1 = vector_3.m256i_i64[0] & value_190;
              *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] & value_191;
              *(uint64 *)&wide_2 = vector_3.m256i_i64[2] & value_192;
              *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] & value_193;
              *(uint128 *)vector_3.m256i_i8 = wide_1;
              *(uint128 *)&vector_3.m256i_u64[2] = wide_2;
              *(uint64 *)&wide_3 = vector_2.m256i_i64[0] & value_190;
              *((uint64 *)&wide_3 + 1) = vector_2.m256i_i64[1] & value_191;
              *(uint64 *)&wide_4 = vector_2.m256i_i64[2] & value_192;
              *((uint64 *)&wide_4 + 1) = vector_2.m256i_i64[3] & value_193;
              *(uint128 *)vector_2.m256i_i8 = wide_3;
              *(uint128 *)&vector_2.m256i_u64[2] = wide_4;
              vector_4 = v256_packusdw(vector_2, vector_3);
              AT(Vec128, _RAX, value_189) = v_pshufd(v_packuswb(*(Vec128 *)vector_4.m256i_i8, *(Vec128 *)&vector_4.m256i_u64[2]), 216);
              value_189 += 16LL;
            }
            while ( value_194 != value_189 );
            if ( _RCX == value_194 )
              goto LABEL_495;
            goto LABEL_489;
          case 3:
            _RCX = *((uint64 *)pointer_1 + 1);
            if ( _RCX > 0 )
            {
              _RCX += _RAX;
              value_180 = 0;
              do
              {
                value_181 = buffer_1[value_180++];
                if ( value_180 >= value_150 )
                  value_180 = 0;
                *(uint8 *)_RAX = *(uint8 *)_RAX >> value_181;
                ++_RAX;
              }
              while ( _RAX < _RCX );
            }
            goto LABEL_495;
          case 7:
            _RCX = *((uint64 *)pointer_1 + 1);
            if ( _RCX > 0 )
            {
              _RCX += _RAX;
              value_195 = 0;
              do
              {
                _R8W = __builtin_bswap16(*(uint16 *)((char *)&rax + 0));
                value_196 = buffer_1[value_195++];
                if ( value_195 >= value_150 )
                  value_195 = 0;
                _R8D = _R8 >> value_196;
                *(uint16 *)((char *)&rax + 0) = __builtin_bswap16(_R8W);
                _RAX += 2LL;
              }
              while ( _RAX < _RCX );
            }
            goto LABEL_495;
          default:
            goto LABEL_495;
        }
      }
      value_2 = value_335;
    }
  }
LABEL_496:
  if ( (value_146 & 4) != 0 )
  {
    value_257 = *((uint8 *)pointer_1 + 17);
    if ( value_257 <= 7 )
    {
      value_258 = AT(uint64, value_2, 448);
      value_259 = *pointer_1;
      value_260 = value_258 + 1;
      if ( value_257 == 4 )
      {
        if ( (uint32)value_259 )
        {
          pointer_37 = (uint8 *)(value_259 + value_258);
          value_268 = (4 * (uint8)value_259) & 4;
          pointer_38 = (uint8 *)(((uint32)(value_259 - 1) >> 1) + value_260);
          value_269 = *pointer_1;
          do
          {
            *pointer_37-- = (*pointer_38 >> value_268) & 0xF;
            pointer_38 -= value_268 != 0;
            --value_269;
            value_268 = 4 * (value_268 == 0);
          }
          while ( value_269 );
        }
      }
      else if ( value_257 == 2 )
      {
        if ( (uint32)value_259 )
        {
          pointer_35 = (uint8 *)(value_259 + value_258);
          value_265 = *pointer_1;
          pointer_36 = (uint8 *)(((uint32)(value_259 - 1) >> 2) + value_260);
          value_266 = ~(2 * (uint8)value_259 + 6) & 6;
          do
          {
            *pointer_35 = (*pointer_36 >> value_266) & 3;
            value_267 = value_266 == 6;
            value_266 += 2;
            if ( value_267 )
              value_266 = 0;
            --pointer_35;
            pointer_36 -= value_267;
            --value_265;
          }
          while ( value_265 );
        }
      }
      else if ( value_257 == 1 && (uint32)value_259 )
      {
        pointer_33 = (uint8 *)(value_259 + value_258);
        value_261 = *pointer_1;
        pointer_34 = (uint8 *)(((uint32)(value_259 - 1) >> 3) + value_260);
        value_262 = -(int)value_259 & 7;
        do
        {
          value_263 = *pointer_34;
          *pointer_33 = _bittest(&value_263, value_262);
          value_264 = value_262++ == 7;
          if ( value_264 )
            value_262 = 0;
          --pointer_33;
          pointer_34 -= value_264;
          --value_261;
        }
        while ( value_261 );
      }
      *((uint8 *)pointer_1 + 17) = 8;
      _RCX = *((uint8 *)pointer_1 + 18);
      value_270 = *((uint8 *)pointer_1 + 18) * (uint32)value_259;
      *((uint8 *)pointer_1 + 19) = 8 * _RCX;
      *((uint64 *)pointer_1 + 1) = value_270;
    }
  }
  if ( *((uint8 *)pointer_1 + 16) == 3 && AT(int, value_2, 500) >= 0 )
    png_do_check_palette_indexes(value_2, pointer_1);
  value_271 = AT(uint32, value_2, 204);
  if ( (value_271 & 1) == 0 )
  {
    if ( (value_271 & 0x10000) == 0 )
      goto LABEL_522;
LABEL_525:
    png_do_packswap(pointer_1, AT(uint64, value_2, 448) + 1LL);
    value_271 = AT(uint32, value_2, 204);
    if ( (value_271 & 0x8000u) == 0 )
      goto LABEL_570;
LABEL_526:
    _RCX = AT(uint16, value_2, 522);
    value_272 = AT(uint64, value_2, 448);
    value_273 = AT(uint32, value_2, 200);
    value_274 = *pointer_1;
    value_275 = value_272 + 1;
    value_276 = HIGH8(AT(uint16, value_2, 522));
    if ( *((uint8 *)pointer_1 + 16) != 2 )
    {
      if ( *((uint8 *)pointer_1 + 16) )
        goto LABEL_570;
      value_277 = *((uint8 *)pointer_1 + 17);
      if ( value_277 == 16 )
      {
        if ( (value_273 & 0x80u) != 0 )
        {
          value_294 = value_275 + 2 * value_274 + 2 * value_274;
          if ( (uint32)value_274 >= 2 )
          {
            pointer_44 = (uint8 *)(value_274 + value_274 + value_272);
            value_295 = value_274 - 1;
            do
            {
              *(uint8 *)(value_294 - 1) = _RCX;
              *(uint8 *)(value_294 - 2) = value_276;
              *(uint8 *)(value_294 - 3) = *pointer_44;
              value_296 = *(pointer_44 - 1);
              pointer_44 -= 2;
              *(uint8 *)(value_294 - 4) = value_296;
              value_294 -= 4;
              --value_295;
            }
            while ( value_295 );
          }
          *(uint8 *)(value_294 - 1) = _RCX;
          *(uint8 *)(value_294 - 2) = value_276;
          value_278 = 2;
          value_279 = 32;
          value_280 = 2;
        }
        else
        {
          value_278 = 2;
          value_279 = 32;
          value_280 = 2;
          if ( (uint32)value_274 )
          {
            value_285 = *pointer_1;
            do
            {
              *(uint8 *)(value_272 + 4 * value_285) = *(uint8 *)(value_272 + 2 * value_285);
              *(uint8 *)(value_272 + 4 * value_285 - 1) = *(uint8 *)(value_272 + 2 * value_285 - 1);
              *(uint8 *)(value_272 + 4 * value_285 - 2) = _RCX;
              *(uint8 *)(value_272 + 4 * value_285-- - 3) = value_276;
            }
            while ( (uint32)value_285 );
          }
        }
      }
      else
      {
        if ( value_277 != 8 )
          goto LABEL_570;
        if ( (value_273 & 0x80u) != 0 )
        {
          value_288 = value_274 + value_274 + value_275;
          if ( (uint32)value_274 >= 2 )
          {
            text_2 = (char *)(value_274 + value_272);
            value_289 = value_274 - 1;
            do
            {
              *(uint8 *)(value_288 - 1) = _RCX;
              value_290 = *text_2--;
              *(uint8 *)(value_288 - 2) = value_290;
              value_288 -= 2;
              --value_289;
            }
            while ( value_289 );
          }
          *(uint8 *)(value_288 - 1) = _RCX;
          value_278 = 1;
          value_279 = 16;
          value_280 = 2;
        }
        else
        {
          value_278 = 1;
          value_279 = 16;
          value_280 = 2;
          if ( (uint32)value_274 )
          {
            value_281 = *pointer_1;
            do
            {
              *(uint8 *)(value_272 + 2 * value_281) = AT(uint8, value_272, value_281);
              *(uint8 *)(value_272 + 2 * value_281-- - 1) = _RCX;
            }
            while ( (uint32)value_281 );
          }
        }
      }
      goto LABEL_569;
    }
    value_282 = *((uint8 *)pointer_1 + 17);
    if ( value_282 == 16 )
    {
      if ( (value_273 & 0x80u) == 0 )
      {
        value_278 = 3;
        value_279 = 64;
        value_280 = 4;
        if ( (uint32)value_274 )
        {
          pointer_41 = (uint8 *)(value_272 + 8 * value_274);
          pointer_42 = (uint8 *)(value_272 + 6 * value_274);
          value_286 = *pointer_1;
          do
          {
            *pointer_41 = *pointer_42;
            *(pointer_41 - 1) = *(pointer_42 - 1);
            *(pointer_41 - 2) = *(pointer_42 - 2);
            *(pointer_41 - 3) = *(pointer_42 - 3);
            *(pointer_41 - 4) = *(pointer_42 - 4);
            value_287 = *(pointer_42 - 5);
            pointer_42 -= 6;
            *(pointer_41 - 5) = value_287;
            *(pointer_41 - 6) = _RCX;
            *(pointer_41 - 7) = value_276;
            pointer_41 -= 8;
            --value_286;
          }
          while ( value_286 );
          value_2 = value_335;
        }
        goto LABEL_569;
      }
      value_297 = 6 * value_274 + value_275 + 2 * value_274;
      if ( (uint32)value_274 >= 2 )
      {
        pointer_45 = (uint8 *)(6 * value_274 + value_272);
        value_298 = value_274 - 1;
        do
        {
          *(uint8 *)(value_297 - 1) = _RCX;
          *(uint8 *)(value_297 - 2) = value_276;
          *(uint8 *)(value_297 - 3) = *pointer_45;
          *(uint8 *)(value_297 - 4) = *(pointer_45 - 1);
          *(uint8 *)(value_297 - 5) = *(pointer_45 - 2);
          *(uint8 *)(value_297 - 6) = *(pointer_45 - 3);
          *(uint8 *)(value_297 - 7) = *(pointer_45 - 4);
          value_299 = *(pointer_45 - 5);
          pointer_45 -= 6;
          *(uint8 *)(value_297 - 8) = value_299;
          value_297 -= 8;
          --value_298;
        }
        while ( value_298 );
      }
      *(uint8 *)(value_297 - 1) = _RCX;
      *(uint8 *)(value_297 - 2) = value_276;
      value_278 = 3;
      value_279 = 64;
    }
    else
    {
      if ( value_282 != 8 )
        goto LABEL_570;
      if ( (value_273 & 0x80u) == 0 )
      {
        value_278 = 2;
        value_279 = 32;
        value_280 = 4;
        if ( (uint32)value_274 )
        {
          pointer_39 = (uint8 *)(value_272 + 4 * value_274);
          pointer_40 = (uint8 *)(value_272 + 3 * value_274);
          value_283 = *pointer_1;
          do
          {
            *pointer_39 = *pointer_40;
            *(pointer_39 - 1) = *(pointer_40 - 1);
            value_284 = *(pointer_40 - 2);
            pointer_40 -= 3;
            *(pointer_39 - 2) = value_284;
            *(pointer_39 - 3) = _RCX;
            pointer_39 -= 4;
            --value_283;
          }
          while ( value_283 );
        }
        goto LABEL_569;
      }
      value_291 = value_274 + 3 * value_274 + value_275;
      if ( (uint32)value_274 >= 2 )
      {
        pointer_43 = (uint8 *)(3 * value_274 + value_272);
        value_292 = value_274 - 1;
        do
        {
          *(uint8 *)(value_291 - 1) = _RCX;
          *(uint8 *)(value_291 - 2) = *pointer_43;
          *(uint8 *)(value_291 - 3) = *(pointer_43 - 1);
          value_293 = *(pointer_43 - 2);
          pointer_43 -= 3;
          *(uint8 *)(value_291 - 4) = value_293;
          value_291 -= 4;
          --value_292;
        }
        while ( value_292 );
      }
      *(uint8 *)(value_291 - 1) = _RCX;
      value_278 = 2;
      value_279 = 32;
    }
    value_280 = 4;
LABEL_569:
    *((uint8 *)pointer_1 + 18) = value_280;
    *((uint8 *)pointer_1 + 19) = value_279;
    *((uint64 *)pointer_1 + 1) = (uint32)((uint32)value_274 << value_278);
    value_271 = AT(uint32, value_2, 204);
    goto LABEL_570;
  }
  png_do_bgr(pointer_1, AT(uint64, value_2, 448) + 1LL);
  value_271 = AT(uint32, value_2, 204);
  if ( (value_271 & 0x10000) != 0 )
    goto LABEL_525;
LABEL_522:
  if ( (value_271 & 0x8000u) != 0 )
    goto LABEL_526;
LABEL_570:
  if ( (value_271 & 0x20000) == 0 )
    goto LABEL_626;
  value_300 = AT(uint64, value_2, 448);
  value_301 = *pointer_1;
  value_302 = *((uint8 *)pointer_1 + 16);
  _RCX = value_300 + 1;
  if ( value_302 == 4 )
  {
    if ( *((uint8 *)pointer_1 + 17) == 8 )
    {
      if ( !(uint32)value_301 )
        goto LABEL_626;
      value_308 = *((uint64 *)pointer_1 + 1);
      LOW32(value_309) = 0;
      _RCX += value_308;
      if ( (uint32)value_301 < 0x10 )
        goto LABEL_616;
      if ( (uint32)value_301 >= 0x20 )
      {
        vector_59.m256i_i64[0] = 0xE0C0A0806040200LL;
        vector_59.m256i_i64[1] = 0xE0C0A0806040200LL;
        vector_59.m256i_i64[2] = 0xE0C0A0806040200LL;
        vector_59.m256i_i64[3] = 0xE0C0A0806040200LL;
        vector_60.m256i_i64[0] = 0xF0D0B0907050301LL;
        vector_60.m256i_i64[1] = 0xF0D0B0907050301LL;
        vector_60.m256i_i64[2] = 0xF0D0B0907050301LL;
        vector_60.m256i_i64[3] = 0xF0D0B0907050301LL;
        value_321 = value_308 + value_300 - 63;
        value_322 = 0;
        value_310 = (uint32)value_301 & 0xFFFFFFE0;
        do
        {
          vector_61 = v256_punpckhbw(v256_pshufb(*(Vec256 *)(value_321 + 2 * value_322 + 32), vector_60), v256_pshufb(*(Vec256 *)(value_321 + 2 * value_322 + 32), vector_59));
          *(Vec256 *)(value_321 + 2 * value_322) = v256_pshufb(*(Vec256 *)(value_321 + 2 * value_322), (Vec256)png_block_aea340);
          *(Vec256 *)(value_321 + 2 * value_322 + 32) = vector_61;
          value_322 -= 32;
        }
        while ( -(int64)((uint32)value_301 & 0xFFFFFFE0) != value_322 );
        if ( value_310 == value_301 )
          goto LABEL_626;
        if ( (value_301 & 0x10) == 0 )
        {
          LOW32(value_309) = value_301 & 0xFFFFFFE0;
          _RCX = _RCX - value_310 - value_310;
          goto LABEL_616;
        }
      }
      else
      {
        value_310 = 0;
      }
      vector_25 = v_pbroadcastw((Vec128)0xFFu);
      vector_26.m128i_i64[0] = 0xF0D0B0907050301LL;
      vector_26.m128i_i64[1] = 0xF0D0B0907050301LL;
      value_311 = value_308 + value_300 - 31;
      value_312 = -value_310;
      value_309 = (uint32)value_301 & 0xFFFFFFF0;
      _RCX = _RCX - value_309 - value_309;
      do
      {
        vector_27 = *(Vec128 *)(value_311 + 2 * value_312);
        vector_28 = *(Vec128 *)(value_311 + 2 * value_312 + 16);
        vector_29 = (Vec128)(*(uint128 *)&vector_27 & *(uint128 *)&vector_25);
        vector_30 = v_pshufb(vector_27, vector_26);
        vector_31 = v_packuswb(vector_29, (Vec128)(*(uint128 *)&vector_28 & *(uint128 *)&vector_25));
        *(Vec128 *)(value_311 + 2 * value_312) = v_punpcklbw(vector_30, vector_31);
        *(Vec128 *)(value_311 + 2 * value_312 + 16) = v_punpckhbw(v_punpcklqdq(vector_30, v_pshufb(vector_28, vector_26)), vector_31);
        value_312 -= 16;
      }
      while ( -value_309 != value_312 );
      if ( value_309 == value_301 )
        goto LABEL_626;
LABEL_616:
      value_323 = value_301 - value_309;
      --_RCX;
      do
      {
        _DX = *(uint16 *)(_RCX - 1);
        __asm { movbe   [rcx-1], dx }
        _RCX -= 2;
        --value_323;
      }
      while ( value_323 );
      goto LABEL_626;
    }
    if ( !(uint32)value_301 )
      goto LABEL_626;
    value_313 = *((uint64 *)pointer_1 + 1);
    LOW32(value_314) = 0;
    _RCX += value_313;
    if ( (uint32)value_301 >= 8 )
    {
      if ( (uint32)value_301 >= 0x10 )
      {
        vector_62.m128i_i32[0] = 201851904;
        vector_62.m128i_i32[1] = 201851904;
        vector_62.m128i_i32[2] = 201851904;
        vector_62.m128i_i32[3] = 201851904;
        vector_63.m128i_i32[0] = 218694913;
        vector_63.m128i_i32[1] = 218694913;
        vector_63.m128i_i32[2] = 218694913;
        vector_63.m128i_i32[3] = 218694913;
        vector_64.m128i_i32[0] = 218694913;
        vector_64.m128i_i32[1] = 218694913;
        vector_64.m128i_i32[2] = 218694913;
        vector_64.m128i_i32[3] = 218694913;
        vector_65.m128i_i32[0] = 235537922;
        vector_65.m128i_i32[1] = 235537922;
        vector_65.m128i_i32[2] = 235537922;
        vector_65.m128i_i32[3] = 235537922;
        vector_66.m128i_i32[0] = 235537922;
        vector_66.m128i_i32[1] = 235537922;
        vector_66.m128i_i32[2] = 235537922;
        vector_66.m128i_i32[3] = 235537922;
        vector_67.m128i_i32[0] = 252380931;
        vector_67.m128i_i32[1] = 252380931;
        vector_67.m128i_i32[2] = 252380931;
        vector_67.m128i_i32[3] = 252380931;
        vector_68.m128i_i32[0] = 252380931;
        vector_68.m128i_i32[1] = 252380931;
        vector_68.m128i_i32[2] = 252380931;
        vector_68.m128i_i32[3] = 252380931;
        value_324 = value_313 + value_300 - 63;
        value_325 = 0;
        value_315 = (uint32)value_301 & 0xFFFFFFF0;
        do
        {
          vector_69 = *(Vec128 *)(value_324 + 4 * value_325 + 32);
          vector_70.m128i_i32[0] = 201851904;
          vector_70.m128i_i32[1] = 201851904;
          vector_70.m128i_i32[2] = 201851904;
          vector_70.m128i_i32[3] = 201851904;
          vector_71 = *(Vec128 *)(value_324 + 4 * value_325 + 48);
          vector_72 = *(Vec128 *)(value_324 + 4 * value_325);
          vector_73 = *(Vec128 *)(value_324 + 4 * value_325 + 16);
          vector_74 = v_punpckhbw(v_punpckldq(v_pshufb(vector_69, vector_70), v_pshufb(vector_71, vector_70)), v_punpckldq(v_pshufb(vector_69, vector_63), v_pshufb(vector_71, vector_63)));
          vector_75 = v_punpcklbw(v_punpckldq(v_pshufb(vector_72, vector_62), v_pshufb(vector_73, vector_62)), v_punpckldq(v_pshufb(vector_72, vector_64), v_pshufb(vector_73, vector_64)));
          vector_76 = v_punpckhbw(v_punpckldq(v_pshufb(vector_69, vector_65), v_pshufb(vector_71, vector_65)), v_punpckldq(v_pshufb(vector_69, vector_67), v_pshufb(vector_71, vector_67)));
          vector_77 = v_punpcklbw(v_punpckldq(v_pshufb(vector_72, vector_66), v_pshufb(vector_73, vector_66)), v_punpckldq(v_pshufb(vector_72, vector_68), v_pshufb(vector_73, vector_68)));
          *(Vec128 *)(value_324 + 4 * value_325 + 32) = v_punpcklwd(vector_76, vector_74);
          *(Vec128 *)(value_324 + 4 * value_325 + 48) = v_punpckhwd(vector_76, vector_74);
          *(Vec128 *)(value_324 + 4 * value_325) = v_punpcklwd(vector_77, vector_75);
          *(Vec128 *)(value_324 + 4 * value_325 + 16) = v_punpckhwd(vector_77, vector_75);
          value_325 -= 16;
        }
        while ( -(int64)((uint32)value_301 & 0xFFFFFFF0) != value_325 );
        if ( value_315 == value_301 )
          goto LABEL_626;
        if ( (value_301 & 8) == 0 )
        {
          LOW32(value_314) = value_301 & 0xFFFFFFF0;
          _RCX -= 4 * value_315;
          goto LABEL_624;
        }
      }
      else
      {
        value_315 = 0;
      }
      vector_32.m128i_i32[0] = 201851904;
      vector_32.m128i_i32[1] = 201851904;
      vector_32.m128i_i32[2] = 201851904;
      vector_32.m128i_i32[3] = 201851904;
      vector_33.m128i_i32[0] = 218694913;
      vector_33.m128i_i32[1] = 218694913;
      vector_33.m128i_i32[2] = 218694913;
      vector_33.m128i_i32[3] = 218694913;
      vector_34.m128i_i32[0] = 235537922;
      vector_34.m128i_i32[1] = 235537922;
      vector_34.m128i_i32[2] = 235537922;
      vector_34.m128i_i32[3] = 235537922;
      vector_35.m128i_i32[0] = 252380931;
      vector_35.m128i_i32[1] = 252380931;
      vector_35.m128i_i32[2] = 252380931;
      vector_35.m128i_i32[3] = 252380931;
      value_316 = value_313 + value_300 - 31;
      value_317 = -value_315;
      value_314 = (uint32)value_301 & 0xFFFFFFF8;
      _RCX -= 4 * value_314;
      do
      {
        vector_36 = *(Vec128 *)(value_316 + 4 * value_317);
        vector_37 = *(Vec128 *)(value_316 + 4 * value_317 + 16);
        vector_38 = v_punpcklbw(v_punpckldq(v_pshufb(vector_36, vector_32), v_pshufb(vector_37, vector_32)), v_punpckldq(v_pshufb(vector_36, vector_33), v_pshufb(vector_37, vector_33)));
        vector_39 = v_punpcklbw(v_punpckldq(v_pshufb(vector_36, vector_34), v_pshufb(vector_37, vector_34)), v_punpckldq(v_pshufb(vector_36, vector_35), v_pshufb(vector_37, vector_35)));
        *(Vec128 *)(value_316 + 4 * value_317) = v_punpcklwd(vector_39, vector_38);
        *(Vec128 *)(value_316 + 4 * value_317 + 16) = v_punpckhwd(vector_39, vector_38);
        value_317 -= 8;
      }
      while ( -value_314 != value_317 );
      if ( value_314 == value_301 )
        goto LABEL_626;
    }
LABEL_624:
    value_326 = value_301 - value_314;
    _RCX -= 4;
    do
    {
      *(uint32 *)_RCX = v_pshuflw((Vec128)*(uint32 *)_RCX, 225).m128i_u32[0];
      _RCX -= 4;
      --value_326;
    }
    while ( value_326 );
    goto LABEL_626;
  }
  if ( value_302 != 6 )
    goto LABEL_626;
  if ( *((uint8 *)pointer_1 + 17) == 8 )
  {
    if ( !(uint32)value_301 )
      goto LABEL_626;
    value_303 = *((uint64 *)pointer_1 + 1);
    LOW32(value_304) = 0;
    _RCX += value_303;
    if ( (uint32)value_301 < 8 )
      goto LABEL_608;
    if ( (uint32)value_301 < 0x10 )
    {
      value_305 = 0;
      goto LABEL_578;
    }
    vector_40.m128i_i32[0] = 218694913;
    vector_40.m128i_i32[1] = 218694913;
    vector_40.m128i_i32[2] = 218694913;
    vector_40.m128i_i32[3] = 218694913;
    vector_41.m128i_i32[0] = 218694913;
    vector_41.m128i_i32[1] = 218694913;
    vector_41.m128i_i32[2] = 218694913;
    vector_41.m128i_i32[3] = 218694913;
    vector_42.m128i_i32[0] = 235537922;
    vector_42.m128i_i32[1] = 235537922;
    vector_42.m128i_i32[2] = 235537922;
    vector_42.m128i_i32[3] = 235537922;
    vector_43.m128i_i32[0] = 235537922;
    vector_43.m128i_i32[1] = 235537922;
    vector_43.m128i_i32[2] = 235537922;
    vector_43.m128i_i32[3] = 235537922;
    vector_44.m128i_i32[0] = 252380931;
    vector_44.m128i_i32[1] = 252380931;
    vector_44.m128i_i32[2] = 252380931;
    vector_44.m128i_i32[3] = 252380931;
    vector_45.m128i_i32[0] = 252380931;
    vector_45.m128i_i32[1] = 252380931;
    vector_45.m128i_i32[2] = 252380931;
    vector_45.m128i_i32[3] = 252380931;
    value_318 = value_303 + value_300 - 63;
    value_319 = 0;
    value_305 = (uint32)value_301 & 0xFFFFFFF0;
    do
    {
      vector_46 = *(Vec128 *)(value_318 + 4 * value_319 + 32);
      vector_47.m128i_i32[0] = 201851904;
      vector_47.m128i_i32[1] = 201851904;
      vector_47.m128i_i32[2] = 201851904;
      vector_47.m128i_i32[3] = 201851904;
      vector_48 = *(Vec128 *)(value_318 + 4 * value_319 + 48);
      vector_49 = *(Vec128 *)(value_318 + 4 * value_319);
      vector_50 = *(Vec128 *)(value_318 + 4 * value_319 + 16);
      vector_51 = v_pshufb(vector_48, vector_47);
      vector_52 = v_pshufb(vector_46, vector_47);
      vector_47.m128i_i32[0] = 201851904;
      vector_47.m128i_i32[1] = 201851904;
      vector_47.m128i_i32[2] = 201851904;
      vector_47.m128i_i32[3] = 201851904;
      vector_53 = v_punpckldq(v_pshufb(vector_49, vector_47), v_pshufb(vector_50, vector_47));
      vector_54 = v_punpckhbw(v_punpckldq(v_pshufb(vector_46, vector_40), v_pshufb(vector_48, vector_40)), v_punpckldq(v_pshufb(vector_46, vector_42), v_pshufb(vector_48, vector_42)));
      vector_55 = v_punpckhbw(v_punpckldq(v_pshufb(vector_46, vector_44), v_pshufb(vector_48, vector_44)), v_punpckldq(vector_52, vector_51));
      vector_56 = v_punpcklbw(v_punpckldq(v_pshufb(vector_49, vector_41), v_pshufb(vector_50, vector_41)), v_punpckldq(v_pshufb(vector_49, vector_43), v_pshufb(vector_50, vector_43)));
      vector_57 = v_punpcklbw(v_punpckldq(v_pshufb(vector_49, vector_45), v_pshufb(vector_50, vector_45)), vector_53);
      *(Vec128 *)(value_318 + 4 * value_319) = v_punpcklwd(vector_57, vector_56);
      *(Vec128 *)(value_318 + 4 * value_319 + 16) = v_punpckhwd(vector_57, vector_56);
      *(Vec128 *)(value_318 + 4 * value_319 + 32) = v_punpcklwd(vector_55, vector_54);
      *(Vec128 *)(value_318 + 4 * value_319 + 48) = v_punpckhwd(vector_55, vector_54);
      value_319 -= 16;
    }
    while ( -(int64)((uint32)value_301 & 0xFFFFFFF0) != value_319 );
    if ( value_305 != value_301 )
    {
      if ( (value_301 & 8) == 0 )
      {
        LOW32(value_304) = value_301 & 0xFFFFFFF0;
        _RCX -= 4 * value_305;
        goto LABEL_608;
      }
LABEL_578:
      vector_17.m128i_i32[0] = 201851904;
      vector_17.m128i_i32[1] = 201851904;
      vector_17.m128i_i32[2] = 201851904;
      vector_17.m128i_i32[3] = 201851904;
      vector_18.m128i_i32[0] = 218694913;
      vector_18.m128i_i32[1] = 218694913;
      vector_18.m128i_i32[2] = 218694913;
      vector_18.m128i_i32[3] = 218694913;
      vector_19.m128i_i32[0] = 235537922;
      vector_19.m128i_i32[1] = 235537922;
      vector_19.m128i_i32[2] = 235537922;
      vector_19.m128i_i32[3] = 235537922;
      vector_20.m128i_i32[0] = 252380931;
      vector_20.m128i_i32[1] = 252380931;
      vector_20.m128i_i32[2] = 252380931;
      vector_20.m128i_i32[3] = 252380931;
      value_306 = value_303 + value_300 - 31;
      value_307 = -value_305;
      value_304 = (uint32)value_301 & 0xFFFFFFF8;
      _RCX -= 4 * value_304;
      do
      {
        vector_21 = *(Vec128 *)(value_306 + 4 * value_307);
        vector_22 = *(Vec128 *)(value_306 + 4 * value_307 + 16);
        vector_23 = v_punpcklbw(v_punpckldq(v_pshufb(vector_21, vector_18), v_pshufb(vector_22, vector_18)), v_punpckldq(v_pshufb(vector_21, vector_19), v_pshufb(vector_22, vector_19)));
        vector_24 = v_punpcklbw(v_punpckldq(v_pshufb(vector_21, vector_20), v_pshufb(vector_22, vector_20)), v_punpckldq(v_pshufb(vector_21, vector_17), v_pshufb(vector_22, vector_17)));
        *(Vec128 *)(value_306 + 4 * value_307) = v_punpcklwd(vector_24, vector_23);
        *(Vec128 *)(value_306 + 4 * value_307 + 16) = v_punpckhwd(vector_24, vector_23);
        value_307 -= 8;
      }
      while ( -value_304 != value_307 );
      if ( value_304 == value_301 )
        goto LABEL_626;
LABEL_608:
      vector_58.m128i_i32[0] = 33619971;
      vector_58.m128i_i32[1] = 33619971;
      vector_58.m128i_i32[2] = 33619971;
      vector_58.m128i_i32[3] = 33619971;
      _RCX -= 4;
      value_320 = value_301 - value_304;
      do
      {
        *(uint32 *)_RCX = v_pshufb((Vec128)*(uint32 *)_RCX, vector_58).m128i_u32[0];
        _RCX -= 4;
        --value_320;
      }
      while ( value_320 );
    }
  }
  else if ( (uint32)value_301 )
  {
    _RCX = *((uint64 *)pointer_1 + 1) + value_300 - 7;
    do
    {
      *(uint64 *)_RCX = v_pshuflw((Vec128)*(uint64 *)_RCX, 147).m128i_u64[0];
      _RCX -= 8;
      LOW32(value_301) = value_301 - 1;
    }
    while ( (uint32)value_301 );
  }
LABEL_626:
  result = AT(uint32, value_2, 204);
  if ( (result & 0x10) != 0 )
  {
    png_do_swap(pointer_1, AT(uint64, value_2, 448) + 1LL);
    result = AT(uint32, value_2, 204);
  }
  if ( (result & 0x100000) != 0 )
  {
    value_327 = *(void ( **)(int64, uint32 *, int64, int64))(value_2 + 168);
    if ( value_327 )
      value_327(value_2, pointer_1, AT(uint64, value_2, 448) + 1LL, _RCX);
    value_328 = AT(uint8, value_2, 192);
    if ( value_328 )
      *((uint8 *)pointer_1 + 17) = value_328;
    value_329 = AT(uint8, value_2, 193);
    if ( value_329 )
      *((uint8 *)pointer_1 + 18) = value_329;
    else
      value_329 = *((uint8 *)pointer_1 + 18);
    LOW8(result) = *((uint8 *)pointer_1 + 17) * value_329;
    *((uint8 *)pointer_1 + 19) = result;
    value_330 = *pointer_1;
    if ( (uint8)result < 8u )
    {
      result = (uint8)result;
      value_331 = ((uint64)(uint8)result * value_330 + 7) >> 3;
    }
    else
    {
      result = (uint8)result >> 3;
      value_331 = result * value_330;
    }
    *((uint64 *)pointer_1 + 1) = value_331;
  }
  return result;
}
// clang-format on

// Expands low depth and transparency in a row.
int64 png_do_expand(uint32 *pointer_1, int64 arg_1, uint16 *pointer_2) {
    int64 result, value_10, value_29, value_30;
    char value_1, value_3, value_5, value_6, value_7, value_8, value_17, value_18, value_32;
    int value_2, value_4, value_11, value_12, value_16, value_20, value_21, value_22, value_24, value_26, value_27, value_31;
    uint16 value_9;
    uint32 value_13, value_14, value_15, value_25;
    uint8 value_19;
    bool value_23, value_28;
    uint64 value_33;
    char *text_1;
    char *text_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_3;
    char *text_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;

    result = *pointer_1;
    value_1 = *((uint8 *)pointer_1 + 16);
    if (!value_1) {
        if (pointer_2)
            value_9 = pointer_2[4];
        else
            value_9 = 0;
        LOW32(value_10) = *((uint8 *)pointer_1 + 17);
        if ((uint32)value_10 > 7)
            goto LABEL_50;
        if ((uint32)value_10 == 1) {
            value_10 = 0;
            value_9 = (uint8) - (value_9 & 1);
            if ((uint32)result) {
                pointer_7 = (uint8 *)(result + arg_1 - 1);
                value_24 = *pointer_1;
                value_25 = -(int)result & 7;
                pointer_8 = (uint8 *)(arg_1 + ((uint32)(result - 1) >> 3));
                do {
                    value_26 = *pointer_8;
                    value_27 = -_bittest(&value_26, value_25);
                    value_28 = value_25++ == 7;
                    if (value_28)
                        value_25 = 0;
                    *pointer_7-- = value_27;
                    pointer_8 -= value_28;
                    --value_24;
                } while (value_24);
                goto LABEL_48;
            }
        } else {
            if ((uint32)value_10 != 2) {
                if ((uint32)value_10 == 4) {
                    value_9 = value_9 & 0xF | (16 * (value_9 & 0xF));
                    if (!(uint32)result) {
                        value_10 = 0;
                        goto LABEL_49;
                    }
                    pointer_3 = (uint8 *)(result + arg_1 - 1);
                    value_11 = *pointer_1;
                    value_12 = (4 * (uint8)result) & 4;
                    pointer_4 = (uint8 *)(arg_1 + ((uint32)(result - 1) >> 1));
                    do {
                        *pointer_3-- = (*pointer_4 >> value_12) & 0xF | (16 * (*pointer_4 >> value_12));
                        pointer_4 -= value_12 != 0;
                        --value_11;
                        value_12 = 4 * (value_12 == 0);
                    } while (value_11);
                }
                goto LABEL_48;
            }
            value_10 = 0;
            value_9 = 85 * (value_9 & 3);
            if ((uint32)result) {
                pointer_5 = (uint8 *)(result + arg_1 - 1);
                value_20 = *pointer_1;
                value_21 = ~(2 * (uint8)result + 6) & 6;
                pointer_6 = (uint8 *)(arg_1 + ((uint32)(result - 1) >> 2));
                do {
                    value_22 = 85 * ((*pointer_6 >> value_21) & 3);
                    value_23 = value_21 == 6;
                    value_21 += 2;
                    if (value_23)
                        value_21 = 0;
                    pointer_6 -= value_23;
                    *pointer_5-- = value_22;
                    --value_20;
                } while (value_20);
            LABEL_48:
                value_10 = result;
            }
        }
    LABEL_49:
        *((uint8 *)pointer_1 + 17) = 8;
        *((uint8 *)pointer_1 + 19) = 8;
        *((uint64 *)pointer_1 + 1) = value_10;
        LOW8(value_10) = 8;
    LABEL_50:
        if (!pointer_2)
            return result;
        if ((uint8)value_10 == 16) {
            if ((uint32)result) {
                value_30 = *((uint64 *)pointer_1 + 1);
                value_31 = result;
                do {
                    if (*(uint8 *)(arg_1 + value_30 - 2) == HIGH8(value_9) && *(uint8 *)(arg_1 + value_30 - 1) == (uint8)value_9)
                        value_32 = 0;
                    else
                        value_32 = -1;
                    *(uint8 *)(arg_1 + 2 * value_30 - 1) = value_32;
                    *(uint8 *)(arg_1 + 2 * value_30 - 2) = value_32;
                    *(uint8 *)(arg_1 + 2 * value_30 - 3) = *(uint8 *)(arg_1 + value_30 - 1);
                    *(uint8 *)(arg_1 + 2 * value_30 - 4) = *(uint8 *)(arg_1 + value_30 - 2);
                    value_30 -= 2;
                    --value_31;
                } while (value_31);
            }
        } else if ((uint8)value_10 == 8 && (uint32)result) {
            value_29 = result;
            do {
                *(uint8 *)(arg_1 + 2 * value_29 - 1) = -(*(uint8 *)(arg_1 + value_29 - 1) != (uint8)value_9);
                *(uint8 *)(arg_1 + 2 * value_29 - 2) = *(uint8 *)(arg_1 + value_29 - 1);
                --value_29;
            } while ((uint32)value_29);
        }
        *((uint8 *)pointer_1 + 16) = 4;
        *((uint8 *)pointer_1 + 18) = 2;
        value_19 = 2 * *((uint8 *)pointer_1 + 17);
        goto LABEL_65;
    }
    if (!pointer_2 || value_1 != 2)
        return result;
    value_2 = *((uint8 *)pointer_1 + 17);
    if (value_2 == 16) {
        if ((uint32)result) {
            value_13 = pointer_2[1];
            value_14 = pointer_2[2];
            value_15 = pointer_2[3];
            text_3 = (char *)(arg_1 + 8 * result - 1);
            value_16 = *pointer_1;
            text_4 = (char *)(arg_1 + *((uint64 *)pointer_1 + 1) - 1);
            do {
                if ((uint16)(value_13 >> 8) == (uint8) * (text_4 - 5) && *(text_4 - 4) == (uint8)value_13 &&
                    (uint16)(value_14 >> 8) == (uint8) * (text_4 - 3) && *(text_4 - 2) == (uint8)value_14 &&
                    (uint16)(value_15 >> 8) == (uint8) * (text_4 - 1) && *text_4 == (uint8)value_15) {
                    value_17 = 0;
                } else {
                    value_17 = -1;
                }
                *text_3 = value_17;
                *(text_3 - 1) = value_17;
                *(text_3 - 2) = *text_4;
                *(text_3 - 3) = *(text_4 - 1);
                *(text_3 - 4) = *(text_4 - 2);
                *(text_3 - 5) = *(text_4 - 3);
                *(text_3 - 6) = *(text_4 - 4);
                value_18 = *(text_4 - 5);
                text_4 -= 6;
                *(text_3 - 7) = value_18;
                text_3 -= 8;
                --value_16;
            } while (value_16);
        }
    } else if (value_2 == 8 && (uint32)result) {
        text_1 = (char *)(arg_1 + 4 * result - 1);
        value_3 = *((uint8 *)pointer_2 + 2);
        value_4 = *pointer_1;
        text_2 = (char *)(arg_1 + *((uint64 *)pointer_1 + 1) - 1);
        value_5 = *((uint8 *)pointer_2 + 6);
        value_6 = *((uint8 *)pointer_2 + 4);
        do {
            if (*(text_2 - 2) == value_3 && *(text_2 - 1) == value_6 && *text_2 == value_5)
                value_7 = 0;
            else
                value_7 = -1;
            *text_1 = value_7;
            *(text_1 - 1) = *text_2;
            *(text_1 - 2) = *(text_2 - 1);
            value_8 = *(text_2 - 2);
            text_2 -= 3;
            *(text_1 - 3) = value_8;
            text_1 -= 4;
            --value_4;
        } while (value_4);
    }
    *((uint8 *)pointer_1 + 16) = 6;
    *((uint8 *)pointer_1 + 18) = 4;
    value_19 = 4 * *((uint8 *)pointer_1 + 17);
LABEL_65:
    *((uint8 *)pointer_1 + 19) = value_19;
    if (value_19 < 8u)
        value_33 = (result * (uint64)value_19 + 7) >> 3;
    else
        value_33 = result * (value_19 >> 3);
    *((uint64 *)pointer_1 + 1) = value_33;
    return result;
}

// Expands a gray row to colour.
uint64 png_do_gray_to_rgb(uint32 *pointer_1, int64 arg_1) {
    uint64 result;
    int value_1;
    int64 value_2, value_6, value_8, value_11;
    uint32 value_3, value_9;
    char value_4, value_5, value_7, value_10, value_12, value_13;
    uint8 value_14;
    char *text_1;
    char *text_2;
    uint8 *pointer_2;
    uint8 *pointer_3;

    result = *((uint8 *)pointer_1 + 17);
    if ((uint8)result >= 8u) {
        value_1 = *((uint8 *)pointer_1 + 16);
        if ((value_1 & 2) == 0) {
            value_2 = *pointer_1;
            if (value_1 == 4) {
                if ((uint8)result == 8) {
                    if ((uint32)value_2) {
                        value_6 = *pointer_1;
                        do {
                            *(uint8 *)(arg_1 + 4 * value_6 - 1) = *(uint8 *)(arg_1 + 2 * value_6 - 1);
                            value_7 = *(uint8 *)(arg_1 + 2 * value_6 - 2);
                            *(uint8 *)(arg_1 + 4 * value_6 - 2) = value_7;
                            *(uint8 *)(arg_1 + 4 * value_6 - 3) = value_7;
                            *(uint8 *)(arg_1 + 4 * value_6 - 4) = *(uint8 *)(arg_1 + 2 * value_6 - 2);
                            --value_6;
                        } while ((uint32)value_6);
                    }
                } else if ((uint32)value_2) {
                    value_11 = *pointer_1;
                    do {
                        *(uint8 *)(arg_1 + 8 * value_11 - 1) = *(uint8 *)(arg_1 + 4 * value_11 - 1);
                        *(uint8 *)(arg_1 + 8 * value_11 - 2) = *(uint8 *)(arg_1 + 4 * value_11 - 2);
                        *(uint8 *)(arg_1 + 8 * value_11 - 3) = *(uint8 *)(arg_1 + 4 * value_11 - 3);
                        *(uint8 *)(arg_1 + 8 * value_11 - 4) = *(uint8 *)(arg_1 + 4 * value_11 - 4);
                        *(uint8 *)(arg_1 + 8 * value_11 - 5) = *(uint8 *)(arg_1 + 4 * value_11 - 3);
                        *(uint8 *)(arg_1 + 8 * value_11 - 6) = *(uint8 *)(arg_1 + 4 * value_11 - 4);
                        *(uint8 *)(arg_1 + 8 * value_11 - 7) = *(uint8 *)(arg_1 + 4 * value_11 - 3);
                        *(uint8 *)(arg_1 + 8 * value_11 - 8) = *(uint8 *)(arg_1 + 4 * value_11 - 4);
                        --value_11;
                    } while ((uint32)value_11);
                }
            } else if (!*((uint8 *)pointer_1 + 16)) {
                if ((uint8)result == 8) {
                    if ((uint32)value_2) {
                        text_1 = (char *)(arg_1 + value_2 - 1);
                        text_2 = (char *)(value_2 + arg_1 + 2 * value_2 - 1);
                        value_3 = *pointer_1;
                        do {
                            value_4 = *text_1;
                            *text_2 = *text_1;
                            *(text_2 - 1) = value_4;
                            value_5 = *text_1--;
                            *(text_2 - 2) = value_5;
                            text_2 -= 3;
                            --value_3;
                        } while (value_3);
                    }
                } else if ((uint32)value_2) {
                    value_8 = arg_1 + 2 * value_2;
                    pointer_2 = (uint8 *)(value_8 - 1);
                    value_9 = *pointer_1;
                    pointer_3 = (uint8 *)(value_8 + 4 * value_2 - 1);
                    do {
                        *pointer_3 = *pointer_2;
                        *(pointer_3 - 1) = *(pointer_2 - 1);
                        *(pointer_3 - 2) = *pointer_2;
                        *(pointer_3 - 3) = *(pointer_2 - 1);
                        *(pointer_3 - 4) = *pointer_2;
                        value_10 = *(pointer_2 - 1);
                        pointer_2 -= 2;
                        *(pointer_3 - 5) = value_10;
                        pointer_3 -= 6;
                        --value_9;
                    } while (value_9);
                }
            }
            value_12 = *((uint8 *)pointer_1 + 17);
            value_13 = *((uint8 *)pointer_1 + 18) + 2;
            *((uint8 *)pointer_1 + 18) = value_13;
            *((uint8 *)pointer_1 + 16) |= 2u;
            value_14 = value_13 * value_12;
            *((uint8 *)pointer_1 + 19) = value_14;
            if (value_14 < 8u)
                result = (value_2 * (uint64)value_14 + 7) >> 3;
            else
                result = value_2 * (value_14 >> 3);
            *((uint64 *)pointer_1 + 1) = result;
        }
    }
    return result;
}

// ============================================================================
//  Reading Chunks
// ============================================================================

// Reads and checks the file signature.
void png_read_sig(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    char *text;

    value_1 = AT(uint8, arg_1, 517);
    if (value_1 <= 7) {
        AT(uint32, arg_1, 1036) = 17;
        png_read_data(arg_1);
        AT(uint8, arg_1, 517) = 8;
        if (png_sig_cmp(arg_2 + 44, value_1, 8 - value_1)) {
            if ((uint8)value_1 <= 3u && png_sig_cmp(arg_2 + 44, value_1, 4 - value_1))
                text = "Not a PNG file";
            else
                text = "PNG file corrupted by ASCII conversion";
            png_error(arg_1, text);
        }
        if ((uint8)value_1 <= 2u)
            AT(uint8, arg_1, 197) |= 0x10u;
    }
}

// Reads the next chunk's length and name. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 png_read_chunk_header(int64 arg_1) {
    int64 value_7, value_12;
    int value_1;
    uint32 value_2;
    uint64 value_3, value_4, value_5, value_6, value_8, value_9, value_11;
    bool value_10;

    AT(uint32, arg_1, 1036) = 33;
    png_read_data(arg_1);
    value_1 = swap_bytes32(value_12);
    if (value_1 < 0)
        png_error(arg_1, "PNG unsigned integer out of range");
    AT(uint32, arg_1, 432) = swap_bytes32(HIGH32(value_12));
    png_reset_crc(arg_1);
    png_calculate_crc(arg_1, (int64)&value_12 + 4, 4);
    value_2 = AT(uint32, arg_1, 432);
    if ((uint32)(uint8)value_2 - 123 < 0xFFFFFFC6 || (uint32)(uint8)value_2 - 91 <= 5 || (uint32)BYTE1(value_2) - 123 < 0xFFFFFFC6 ||
        (uint32)BYTE1(value_2) - 91 < 6 || (uint32)BYTE2(value_2) - 123 < 0xFFFFFFC6 || (uint32)BYTE2(value_2) - 91 < 6 ||
        HIGH8(value_2) - 123 < 0xFFFFFFC6 || HIGH8(value_2) - 91 < 6u) {
        png_chunk_error(arg_1, "invalid chunk type");
    }
    value_3 = AT(uint64, arg_1, 968);
    value_4 = 0x7FFFFFFF;
    if (value_3 - 1 >= 0x7FFFFFFE)
        value_3 = 0x7FFFFFFF;
    if (value_2 == 1229209940) {
        value_5 = AT(uint32, arg_1, 404);
        value_6 = AT(uint32, arg_1, 400) * (uint64)AT(uint8, arg_1, 515);
        value_7 = (value_6 << (AT(uint8, arg_1, 512) >= 9u)) + 6;
        if (!AT(uint8, arg_1, 508))
            value_7 = value_6 << (AT(uint8, arg_1, 512) >= 9u);
        value_8 = value_7 + 1;
        value_9 = value_5 * value_8;
        value_10 = 0xFFFFFFFF / value_8 < value_5;
        value_11 = 32566;
        if (value_10)
            value_9 = 0x7FFFFFFF;
        if (value_8 < 0x7F36)
            value_11 = value_8;
        if (value_9 + 5 * (value_9 / value_11) + 11 < 0x7FFFFFFF)
            value_4 = value_9 + 5 * (value_9 / value_11) + 11;
        if (value_3 <= value_4)
            value_3 = value_4;
    }
    if (value_3 < (uint32)value_1)
        png_benign_error(arg_1, "chunk data is too large");
    AT(uint32, arg_1, 1036) = 65;
    return (uint32)value_1;
}

// Skips the rest of a chunk and checks its CRC.
int64 png_crc_finish(int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_2;
    int value_3, value_4, value_5;
    int64 result;
    uint32 buffer_1[268];

    if (arg_2) {
        value_1 = arg_2;
        do {
            value_2 = 1024;
            if (value_1 < 0x400)
                value_2 = value_1;
            if (arg_1) {
                png_read_data(arg_1);
                png_calculate_crc(arg_1, buffer_1, value_2);
            }
            value_1 -= value_2;
        } while (value_1);
    }
    value_3 = AT(uint32, arg_1, 432);
    value_4 = AT(uint32, arg_1, 200);
    AT(uint32, arg_1, 1036) = 129;
    png_read_data(arg_1);
    if ((value_3 & 0x20000000) != 0) {
        if ((~(uint16)value_4 & 0x300) == 0)
            return 0;
    } else if ((value_4 & 0x800) != 0) {
        return 0;
    }
    result = 0;
    if (swap_bytes32(buffer_1[0]) != AT(uint32, arg_1, 484)) {
        value_5 = AT(uint32, arg_1, 200);
        if ((AT(uint8, arg_1, 435) & 0x20) != 0) {
            if ((value_5 & 0x200) == 0)
                goto LABEL_15;
        } else if ((value_5 & 0x400) != 0) {
        LABEL_15:
            png_chunk_warning((void *)arg_1, "CRC error");
            return 1;
        }
        png_chunk_error(arg_1, "CRC error");
    }
    return result;
}

// Reads the image header chunk.
int64 png_handle_IHDR(int64 arg_1, int64 arg_2, int arg_3) {
    int value_1, value_3;
    uint32 value_2, value_4;
    uint8 value_5, value_8;
    char value_6, value_7;
    uint64 value_9;
    int64 result;
    char *text;
    uint32 buffer_1[2];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) != 0) {
        text = "out of place";
        goto LABEL_14;
    }
    if (arg_3 != 13) {
        text = "invalid";
    LABEL_14:
        png_chunk_error(arg_1, text);
    }
    AT(uint32, arg_1, 196) = value_1 | 1;
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 13);
    png_crc_finish(arg_1, 0);
    value_2 = swap_bytes32(buffer_1[0]);
    if ((value_2 & 0x80000000) != 0 || (value_3 = swap_bytes32(buffer_1[1]), value_3 < 0))
        png_error(arg_1, "PNG unsigned integer out of range");
    AT(uint32, arg_1, 400) = value_2;
    AT(uint32, arg_1, 404) = value_3;
    AT(uint8, arg_1, 512) = value_5;
    AT(uint8, arg_1, 511) = value_4;
    AT(uint8, arg_1, 952) = value_6;
    value_7 = 1;
    if (value_4 < 7)
        value_7 = 0x4010201030101uLL >> (8 * (uint8)value_4);
    AT(uint8, arg_1, 515) = value_7;
    value_8 = value_5 * value_7;
    AT(uint8, arg_1, 514) = value_8;
    if (value_8 < 8u)
        value_9 = (value_2 * (uint64)value_8 + 7) >> 3;
    else
        value_9 = value_2 * (uint64)(value_8 >> 3);
    AT(uint64, arg_1, 416) = value_9;
    png_set_IHDR(arg_1, arg_2, value_2, value_3, value_5, value_4);
    return result;
}

// Reads the palette chunk.
int64 png_handle_PLTE(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_3, value_5, value_9;
    char value_2, value_6, value_7;
    int64 result, value_4, value_10, value_12;
    uint32 value_8, value_11;
    char *text;
    uint8 *pointer_1;
    char *text_2;
    char *text_3;
    uint8 buffer_1[776];
    uint8 buffer_2[43];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0) {
        text_3 = "missing IHDR";
        goto LABEL_35;
    }
    if ((value_1 & 2) != 0) {
        text_3 = "duplicate";
        goto LABEL_35;
    }
    if ((value_1 & 4) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(arg_1, text);
    }
    AT(uint32, arg_1, 196) = value_1 | 2;
    value_2 = AT(uint8, arg_1, 511);
    if ((value_2 & 2) == 0) {
        png_crc_finish(arg_1, arg_3);
        text = "ignored in grayscale PNG";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_3 > 0x300 || arg_3 != 3 * (arg_3 / 3)) {
        png_crc_finish(arg_1, arg_3);
        if (AT(uint8, arg_1, 511) != 3) {
            text = "invalid";
            return png_chunk_benign_error(arg_1, text);
        }
        text_3 = "invalid";
    LABEL_35:
        png_chunk_error(arg_1, text_3);
    }
    value_11 = arg_3;
    value_3 = 256;
    value_4 = (uint16)arg_3 / 3u;
    if (value_2 == 3)
        value_3 = 1 << AT(uint8, arg_1, 512);
    value_12 = arg_2;
    if (value_3 < (int)value_4)
        value_4 = (uint32)value_3;
    value_10 = value_4;
    if ((int)value_4 > 0) {
        pointer_1 = buffer_1;
        value_5 = value_10;
        do {
            png_read_data(arg_1);
            png_calculate_crc(arg_1, buffer_2, 3);
            value_6 = buffer_2[1];
            value_7 = buffer_2[2];
            *pointer_1 = buffer_2[0];
            pointer_1[1] = value_6;
            pointer_1[2] = value_7;
            pointer_1 += 3;
            --value_5;
        } while (value_5);
    }
    value_8 = value_10;
    png_crc_finish(arg_1, value_11 - 3 * value_10);
    png_set_PLTE((void *)arg_1, value_12, buffer_1, value_8);
    if (!AT(uint16, arg_1, 504)) {
        result = value_12;
        if (!value_12)
            return result;
        value_9 = AT(uint32, value_12, 8);
        if ((value_9 & 0x10) == 0) {
            if ((value_9 & 0x40) != 0)
                goto LABEL_29;
            goto LABEL_25;
        }
        AT(uint16, arg_1, 504) = 0;
    LABEL_28:
        AT(uint16, result, 34) = 0;
        png_chunk_benign_error(arg_1, "tRNS must be after");
        result = value_12;
        if ((AT(uint32, value_12, 8) & 0x40) != 0) {
        LABEL_29:
            png_chunk_benign_error(arg_1, "hIST must be after");
            result = value_12;
            if ((AT(uint8, value_12, 8) & 0x20) == 0)
                return result;
            goto LABEL_30;
        }
    LABEL_25:
        if ((AT(uint8, result, 8) & 0x20) == 0)
            return result;
    LABEL_30:
        text_2 = "bKGD must be after";
        return png_chunk_benign_error(arg_1, text_2);
    }
    result = value_12;
    AT(uint16, arg_1, 504) = 0;
    if (result)
        goto LABEL_28;
    text_2 = "tRNS must be after";
    return png_chunk_benign_error(arg_1, text_2);
}

// Reads the end chunk.
int64 png_handle_IEND(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result;

    if ((~AT(uint8, arg_1, 196) & 5) != 0)
        png_chunk_error(arg_1, "out of place");
    AT(uint32, arg_1, 196) |= 0x18u;
    result = png_crc_finish(arg_1, arg_3);
    if (arg_3)
        return png_chunk_benign_error(arg_1, "invalid");
    return result;
}

// Reads the gamma chunk. Careful: this C does not know where the original gets rax, xmm0 from; the ELF uses the
// exact code.
int64 png_handle_gAMA(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_3, result;
    Vec128 vector_1;
    int value_2, value_4, value_5;
    char *text;
    uint32 buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    memset_zero(vector_1);
    buffer_1[0] = HIGH32(value_1);
    value_2 = AT(uint32, arg_1, 196);
    if ((value_2 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_2 & 6) != 0) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_3, text);
    }
    if (arg_3 != 4) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(value_3, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 4);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        value_4 = swap_bytes32(buffer_1[0]);
        value_5 = -1;
        if (value_4 >= 0)
            value_5 = value_4;
        png_colorspace_set_gamma(arg_1, arg_1 + 1080, value_5, AS(vec_f4, vector_1));
        return png_colorspace_sync_info(arg_1, arg_2);
    }
    return result;
}

// Reads the significant bits chunk.
int64 png_handle_sBIT(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_4;
    int64 value_2, result, value_5, value_6;
    uint8 value_3;
    char value_7, value_8, value_9, value_10;
    char *text;
    char *text_1;
    uint32 buffer_1[11];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 6) != 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_2, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 8) & 2) != 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(value_2, text);
    }
    if (AT(uint8, arg_1, 511) == 3) {
        value_3 = 8;
        value_4 = 3;
        if (arg_3 > 4)
            goto LABEL_19;
    } else {
        value_4 = AT(uint8, arg_1, 515);
        value_3 = AT(uint8, arg_1, 512);
        if (arg_3 > 4) {
        LABEL_19:
            png_chunk_benign_error(arg_1, "invalid");
            return png_crc_finish(arg_1, arg_3);
        }
    }
    if (value_4 != arg_3)
        goto LABEL_19;
    value_5 = arg_3;
    buffer_1[0] = 16843009 * value_3;
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, value_5);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        if (arg_3) {
            value_6 = 0;
            while ((uint8)(*((uint8 *)buffer_1 + value_6) - 1) < value_3) {
                if (value_5 == ++value_6)
                    goto LABEL_17;
            }
            return png_chunk_benign_error(arg_1, "invalid");
        } else {
        LABEL_17:
            value_7 = buffer_1[0];
            if ((AT(uint8, arg_1, 511) & 2) != 0) {
                value_8 = BYTE1(buffer_1[0]);
                value_9 = BYTE2(buffer_1[0]);
                text_1 = (char *)buffer_1 + 3;
            } else {
                text_1 = (char *)buffer_1 + 1;
                value_8 = buffer_1[0];
                value_9 = buffer_1[0];
                AT(uint8, arg_1, 627) = buffer_1[0];
            }
            value_10 = *text_1;
            AT(uint8, arg_1, 624) = value_7;
            AT(uint8, arg_1, 625) = value_8;
            AT(uint8, arg_1, 626) = value_9;
            AT(uint8, arg_1, 628) = value_10;
            return png_set_sBIT((void *)arg_1, arg_2, arg_1 + 624);
        }
    }
    return result;
}

// Reads the chromaticity chunk.
int64 png_handle_cHRM(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15;
    int value_16, value_17, value_18, value_20, value_26, value_27;
    int64 value_2, result, value_19, value_21, value_22, value_23, value_24, value_25, value_28;
    char *text;
    void *pointer_1;
    char *text_2;
    uint32 buffer_1[8];
    uint32 buffer_2[8];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 6) != 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_2, text);
    }
    if (arg_3 != 32) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(value_2, text);
    }
    value_25 = arg_2;
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_2, 32);
    value_28 = arg_1;
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        value_3 = swap_bytes32(buffer_2[1]);
        value_4 = swap_bytes32(buffer_2[2]);
        value_5 = swap_bytes32(buffer_2[3]);
        value_6 = swap_bytes32(buffer_2[4]);
        value_7 = swap_bytes32(buffer_2[5]);
        value_8 = swap_bytes32(buffer_2[6]);
        value_9 = -1;
        value_10 = -1;
        value_11 = -1;
        value_12 = -1;
        value_13 = -1;
        value_14 = -1;
        value_15 = swap_bytes32(buffer_2[0]);
        value_16 = -1;
        value_26 = value_8;
        if (value_3 >= 0)
            value_9 = value_3;
        if (value_4 >= 0)
            value_10 = value_4;
        if (value_5 >= 0)
            value_11 = value_5;
        if (value_6 >= 0)
            value_12 = value_6;
        if (value_7 >= 0)
            value_13 = value_7;
        if (value_8 >= 0)
            value_14 = value_8;
        value_17 = swap_bytes32(buffer_2[7]);
        value_27 = value_17;
        if (value_17 >= 0)
            value_16 = value_17;
        value_18 = -1;
        if (value_15 >= 0)
            value_18 = value_15;
        buffer_1[6] = value_18;
        buffer_1[7] = value_9;
        buffer_1[0] = value_10;
        buffer_1[1] = value_11;
        buffer_1[2] = value_12;
        buffer_1[3] = value_13;
        buffer_1[4] = value_14;
        buffer_1[5] = value_16;
        if (value_15 < 0 || value_3 < 0 || value_4 < 0 || value_5 < 0 || value_6 < 0 || value_7 < 0 || value_26 < 0 || value_27 < 0) {
            value_21 = value_28;
            text_2 = "invalid values";
        } else {
            result = AT(uint16, value_28, 1154);
            if ((result & 0x8000u) != 0LL)
                return result;
            if ((result & 0x10) == 0) {
                value_19 = value_28;
                value_20 = value_28 + 1080;
                pointer_1 = (void *)value_28;
                AT(uint16, value_28, 1154) = result | 0x10;
                png_colorspace_set_chromaticities(pointer_1, value_20, buffer_1, 1);
                return png_colorspace_sync_info(value_19, value_25);
            }
            value_22 = value_28;
            value_23 = value_25;
            value_24 = value_28;
            AT(uint16, value_28, 1154) = result | 0x8000;
            png_colorspace_sync_info(value_24, value_23);
            text_2 = "duplicate";
            value_21 = value_22;
        }
        return png_chunk_benign_error(value_21, text_2);
    }
    return result;
}

// Reads the sRGB chunk. Careful: this C does not know where the original gets rax, xmm0 from; the ELF uses the
// exact code.
int64 png_handle_sRGB(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, result;
    Vec128 vector_1;
    int value_2;
    char *text;
    uint8 buffer_1[25];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    memset_zero(vector_1);
    buffer_1[0] = HIGH8(value_1);
    value_2 = AT(uint32, arg_1, 196);
    if ((value_2 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_2 & 6) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_3 != 1) {
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(arg_1, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 1);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        result = AT(uint16, arg_1, 1154);
        if ((result & 0x8000u) == 0LL) {
            if ((result & 4) != 0) {
                AT(uint16, arg_1, 1154) = result | 0x8000;
                png_colorspace_sync_info(arg_1, arg_2);
                return png_chunk_benign_error(arg_1, "too many profiles");
            } else {
                png_colorspace_set_sRGB(arg_1, arg_1 + 1080, buffer_1[0], AS(vec_f4, vector_1));
                return png_colorspace_sync_info(arg_1, arg_2);
            }
        }
    }
    return result;
}

// Reads the ICC profile chunk.
int64 png_handle_iCCP(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_12, value_13, value_14, value_15, value_16, value_22;
    int64 value_2, result, value_4, value_7, value_8, value_9, value_11, value_17, value_19, value_20, value_23, n, value_24, value_26;
    int64 value_27;
    int16 value_3;
    uint32 value_5, value_10, value_18, value_21, value_25;
    bool value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    double amount_1;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    char *text;
    char *text_2;
    char *text_3;
    uint32 *buffer;
    char *text_1;
    uint32 *pointer_1;
    void *png_malloc_base_2;
    uint8 buffer_1[1024];
    uint8 src[96];
    uint32 buffer_2[11];

    value_1 = AT(uint32, arg_1, 196);
    buffer_2[0] = arg_3;
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 6) != 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_2, text);
    }
    if (arg_3 <= 0xD) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "too short";
        return png_chunk_benign_error(value_2, text);
    }
    value_3 = AT(uint16, arg_1, 1154);
    if (value_3 < 0)
        return png_crc_finish(arg_1, arg_3);
    value_26 = arg_2;
    if ((value_3 & 4) == 0) {
        value_4 = 81;
        if (arg_3 < 0x51)
            value_4 = arg_3;
        png_read_data(arg_1);
        png_calculate_crc(arg_1, src, value_4);
        buffer_2[0] = arg_3 - value_4;
        if (arg_3 - (uint32)value_4 < 0xB) {
            png_crc_finish(arg_1, arg_3 - value_4);
            text_2 = "too short";
            return png_chunk_benign_error(arg_1, text_2);
        }
        value_5 = arg_3;
        value_6 = arg_3 < 0x50;
        value_7 = 80;
        if (value_6)
            value_7 = value_5;
        value_8 = 0;
        while (src[value_8]) {
            if (value_7 == ++value_8)
                goto LABEL_27;
        }
        LOW32(value_7) = value_8;
    LABEL_27:
        if ((uint32)(value_7 - 1) > 0x4E) {
            text_3 = "bad keyword";
            goto LABEL_15;
        }
        text_3 = "bad compression method";
        value_9 = (uint32)value_7 + 1LL;
        if ((uint32)value_9 >= (uint32)value_4 || src[value_9])
            goto LABEL_15;
        n = (uint32)value_7 + 1LL;
        value_24 = arg_1 + 1080;
        if ((uint32)png_inflate_claim(arg_1, 1766015824)) {
            text_3 = *(char **)(arg_1 + 264);
            goto LABEL_15;
        }
        value_22 = 0;
        value_27 = 132;
        AT(uint64, arg_1, 216) = &src[(uint32)value_7 + 2];
        memset(&vector_4, 0, sizeof(vector_4));
        memset(&vector_3, 0, sizeof(vector_3));
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        AT(uint32, arg_1, 224) = value_4 - value_7 - 2;
        ((const char *(*)())png_inflate_read)(arg_1, buffer_1, buffer_2, &vector_1, &value_27, 0, 0.0);
        if (value_27)
            goto LABEL_34;
        value_10 = swap_bytes32(LOW32(vector_1.m256_f32[0]));
        value_11 = value_24;
        if (!(uint32)png_icc_check_length(arg_1, value_24, src, value_10) ||
            !(uint32)png_icc_check_header(arg_1, value_11, src, value_10, &vector_1, AT(uint8, arg_1, 511))) {
            goto LABEL_43;
        }
        value_12 = (uint8)value_22;
        value_13 = BYTE1(value_22);
        value_14 = BYTE2(value_22);
        value_15 = HIGH8(value_22);
        value_25 = value_10;
        value_23 = value_10;
        buffer = png_read_buffer(arg_1, value_10, 2);
        if (!buffer) {
            text_3 = "out of memory";
            goto LABEL_44;
        }
        value_16 = (value_12 << 24) | (value_13 << 16) | (value_14 << 8) | value_15;
        text_1 = (char *)(buffer + 33);
        pointer_1 = buffer;
        buffer[32] = value_22;
        wide_2 = *(uint128 *)&vector_1.m256_f32[4];
        wide_1 = *(uint128 *)vector_1.m256_f32;
        wide_4 = *(uint128 *)&vector_2.m256_f32[4];
        wide_3 = *(uint128 *)vector_2.m256_f32;
        wide_6 = *(uint128 *)&vector_3.m256_f32[4];
        wide_5 = *(uint128 *)vector_3.m256_f32;
        wide_7 = *(uint128 *)&vector_4.m256_f32[4];
        amount_1 = *(double *)vector_4.m256_f32;
        value_17 = (uint32)(12 * value_16);
        *((uint128 *)buffer + 6) = *(uint128 *)vector_4.m256_f32;
        *((uint128 *)buffer + 7) = wide_7;
        *((uint128 *)buffer + 4) = wide_5;
        *((uint128 *)buffer + 5) = wide_6;
        *((uint128 *)buffer + 2) = wide_3;
        *((uint128 *)buffer + 3) = wide_4;
        *(uint128 *)buffer = wide_1;
        *((uint128 *)buffer + 1) = wide_2;
        value_27 = value_17;
        ((const char *(*)())png_inflate_read)(arg_1, buffer_1, buffer_2, buffer + 33, &value_27, 0, *(double *)&wide_1);
        if (value_27)
            goto LABEL_34;
        if (!(uint32)((int64 (*)())png_icc_check_tag_table)(arg_1, value_24, src, value_25, pointer_1, *(double *)&wide_1,
                                                            *(double *)&wide_3, *(double *)&wide_5, amount_1)) {
        LABEL_43:
            text_3 = 0;
            goto LABEL_44;
        }
        value_27 = value_23 - value_17 - 132;
        ((const char *(*)())png_inflate_read)(arg_1, buffer_1, buffer_2, &text_1[value_17], &value_27, 1, *(double *)&wide_1);
        value_18 = buffer_2[0];
        if (buffer_2[0]) {
            if ((AT(uint8, arg_1, 202) & 0x10) == 0) {
                text_3 = "extra compressed data";
                goto LABEL_44;
            }
            if (!value_27) {
                png_chunk_warning((void *)arg_1, "extra compressed data");
                goto LABEL_50;
            }
        } else if (!value_27) {
        LABEL_50:
            png_crc_finish(arg_1, value_18);
            result = ((int64 (*)())png_icc_set_sRGB)(arg_1, value_24, pointer_1, AT(uint64, arg_1, 312));
            if (value_26) {
                value_19 = value_26;
                png_free_data(arg_1, value_26, 0x10u, 0);
                png_malloc_base_2 = png_malloc_base(arg_1, n);
                AT(uint64, value_19, 128) = png_malloc_base_2;
                if (!png_malloc_base_2) {
                    AT(uint8, arg_1, 1155) |= 0x80u;
                    png_colorspace_sync_info(arg_1, value_26);
                    AT(uint32, arg_1, 208) = 0;
                    text_3 = "out of memory";
                    goto LABEL_16;
                }
                memcpy(png_malloc_base_2, src, n);
                value_20 = value_26;
                value_21 = value_25;
                AT(uint64, arg_1, 1016) = 0;
                AT(uint32, value_20, 144) = value_21;
                AT(uint64, value_20, 136) = pointer_1;
                AT(uint8, value_20, 300) |= 0x10u;
                AT(uint8, value_20, 9) |= 0x10u;
                result = png_colorspace_sync_info(arg_1, value_20);
            }
            AT(uint32, arg_1, 208) = 0;
            return result;
        }
    LABEL_34:
        text_3 = *(char **)(arg_1 + 264);
    LABEL_44:
        AT(uint32, arg_1, 208) = 0;
        goto LABEL_15;
    }
    text_3 = "too many profiles";
LABEL_15:
    png_crc_finish(arg_1, buffer_2[0]);
LABEL_16:
    AT(uint8, arg_1, 1155) |= 0x80u;
    result = png_colorspace_sync_info(arg_1, value_26);
    if (!text_3)
        return result;
    text_2 = text_3;
    return png_chunk_benign_error(arg_1, text_2);
}

// Claims the zlib stream for a chunk.
int64 png_inflate_claim(int64 arg_1, int arg_2) {
    uint32 value_1, inflateReset2_3;
    int64 value_2, value_3, value_5;
    bool value_4;
    int inflateReset2_2;
    uint32 buffer_1[24];

    value_1 = AT(uint32, arg_1, 208);
    if (value_1) {
        buffer_1[0] = swap_bytes32(value_1);
        png_safecat(buffer_1, 64, 4, " using zstream");
        png_chunk_warning((void *)arg_1, buffer_1);
        AT(uint32, arg_1, 208) = 0;
    }
    value_2 = 15;
    value_3 = arg_1 + 216;
    value_4 = (~AT(uint8, arg_1, 800) & 0xC) == 0;
    AT(uint8, arg_1, 520) = (~AT(uint8, arg_1, 800) & 0xC) != 0;
    AT(uint64, arg_1, 216) = 0;
    AT(uint32, arg_1, 224) = 0;
    AT(uint64, arg_1, 240) = 0;
    AT(uint32, arg_1, 248) = 0;
    if (!value_4)
        value_2 = 0;
    if ((AT(uint8, arg_1, 200) & 2) != 0) {
        inflateReset2_2 = inflateReset2(value_3, value_2);
        if (!inflateReset2_2)
            goto LABEL_10;
    LABEL_9:
        value_5 = arg_1;
        inflateReset2_3 = inflateReset2_2;
        png_zstream_error(value_5, inflateReset2_2);
        return inflateReset2_3;
    }
    inflateReset2_2 = inflateInit2_(value_3, value_2, "1.3.2", 112);
    if (inflateReset2_2)
        goto LABEL_9;
    AT(uint8, arg_1, 200) |= 2u;
LABEL_10:
    AT(uint32, arg_1, 208) = arg_2;
    return 0;
}

// Inflates chunk data as it is read.
const char *png_inflate_read(int64 arg_1, int64 arg_2, uint32 *pointer_1, int64 arg_3, int64 *pointer_2, int arg_4) {
    uint32 value_1, value_2, value_4;
    int64 value_3;
    int inflate_2, value_5;
    int64 *pointer_3;
    char *result;
    uint8 **pointer_4;

    if (AT(uint32, arg_1, 208) != AT(uint32, arg_1, 432)) {
        result = "zstream unclaimed";
        AT(uint64, arg_1, 264) = "zstream unclaimed";
        return result;
    }
    pointer_3 = pointer_2;
    value_1 = 1024;
    AT(uint64, arg_1, 240) = arg_3;
    AT(uint32, arg_1, 248) = 0;
    pointer_4 = (uint8 **)(arg_1 + 216);
    value_5 = 2 * (arg_4 != 0) + 2;
    while (1) {
        value_2 = AT(uint32, arg_1, 224);
        if (!value_2) {
            if (value_1 >= *pointer_1)
                value_1 = *pointer_1;
            *pointer_1 -= value_1;
            if (value_1) {
                png_read_data(arg_1);
                pointer_3 = pointer_2;
                png_calculate_crc(arg_1, arg_2, value_1);
            }
            value_2 = value_1;
            AT(uint64, arg_1, 216) = arg_2;
            AT(uint32, arg_1, 224) = value_1;
        }
        LOW32(value_3) = AT(uint32, arg_1, 248);
        if (!(uint32)value_3) {
            value_3 = 0xFFFFFFFFLL;
            if ((uint64)*pointer_3 < 0xFFFFFFFF)
                value_3 = *pointer_3;
            *pointer_3 -= value_3;
            AT(uint32, arg_1, 248) = value_3;
        }
        value_4 = 0;
        if (!*pointer_1)
            value_4 = value_5;
        if (AT(uint8, arg_1, 520) && value_2)
            break;
    LABEL_19:
        inflate_2 = inflate(pointer_4, value_4);
        if (inflate_2) {
            LOW32(value_3) = AT(uint32, arg_1, 248);
            goto LABEL_26;
        }
        if (!*pointer_3 && !AT(uint32, arg_1, 248)) {
            LOW32(value_3) = 0;
            inflate_2 = 0;
            goto LABEL_26;
        }
    }
    if ((**pointer_4 & 0x80u) == 0) {
        AT(uint8, arg_1, 520) = 0;
        goto LABEL_19;
    }
    AT(uint64, arg_1, 264) = "invalid window size (libpng)";
    inflate_2 = -3;
LABEL_26:
    *pointer_3 += (uint32)value_3;
    AT(uint32, arg_1, 248) = 0;
    return png_zstream_error(arg_1, inflate_2);
}

// Returns a reusable chunk buffer of at least the size.
void *png_read_buffer(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1;
    void *result;
    void *png_malloc_base_2;
    void *png_malloc_base_3;

    result = *(void **)(arg_1 + 1016);
    if (result) {
        if (AT(uint64, arg_1, 1024) >= (uint64)arg_2)
            return result;
        value_1 = AT(uint64, arg_1, 1016);
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_1);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_2);
    if (png_malloc_base_2) {
        png_malloc_base_3 = png_malloc_base_2;
        memset(png_malloc_base_2, 0, arg_2);
        AT(uint64, arg_1, 1016) = png_malloc_base_3;
        result = png_malloc_base_3;
        AT(uint64, arg_1, 1024) = arg_2;
    } else {
        if (arg_3 <= 1) {
            if (!arg_3)
                png_chunk_error(arg_1, "insufficient memory to read chunk");
            png_chunk_warning((void *)arg_1, "insufficient memory to read chunk");
        }
        return 0;
    }
    return result;
}

extern _UNKNOWN rcx;

// Reads a suggested palette chunk.
// clang-format off
int64  png_handle_sPLT(int64 arg_1, int64 arg_2, uint32 arg_3)
{
  __int64 _DX;
  __int64 _R12;
  __int64 _RCX;
  int value_1, value_2, value_3, value_6, value_14;
  int64 result, value_4, value_10, value_12, png_malloc_warn_3, value_15;
  uint64 value_5, value_11;
  char value_7, value_13;
  uint32 value_8, value_9, value_16;
  void *png_malloc_base_2;
  char *text;
  uint8 *pointer_1;
  char *text_2;
  uint16 *png_malloc_warn_2;
  uint16 *pointer_2;

  value_1 = AT(uint32, arg_1, 964);
  if ( value_1 )
  {
    if ( value_1 == 1 )
      return png_crc_finish(arg_1, arg_3);
    value_2 = value_1 - 1;
    AT(uint32, arg_1, 964) = value_2;
    if ( value_2 == 1 )
    {
      png_warning((void *)arg_1, "No space in chunk cache for sPLT");
      return png_crc_finish(arg_1, arg_3);
    }
  }
  value_3 = AT(uint32, arg_1, 196);
  if ( (value_3 & 1) == 0 )
    png_chunk_error(arg_1, "missing IHDR");
  if ( (value_3 & 4) != 0 )
  {
    png_crc_finish(arg_1, arg_3);
    text = "out of place";
    return png_chunk_benign_error(arg_1, text);
  }
  value_4 = AT(uint64, arg_1, 1016);
  value_5 = arg_3 + 1;
  value_15 = arg_2;
  if ( value_4 )
  {
    if ( AT(uint64, arg_1, 1024) >= value_5 )
      goto LABEL_13;
    AT(uint128, arg_1, 1016) = 0u;
    png_free((void *)arg_1, value_4);
  }
  png_malloc_base_2 = png_malloc_base(arg_1, arg_3 + 1);
  if ( !png_malloc_base_2 )
  {
    png_crc_finish(arg_1, arg_3);
    text = "out of memory";
    return png_chunk_benign_error(arg_1, text);
  }
  value_4 = (int64)png_malloc_base_2;
  memset(png_malloc_base_2, 0, arg_3 + 1);
  AT(uint64, arg_1, 1016) = value_4;
  AT(uint64, arg_1, 1024) = value_5;
LABEL_13:
  png_read_data(arg_1);
  png_calculate_crc(arg_1, value_4, arg_3);
  result = png_crc_finish(arg_1, 0);
  if ( (uint32)result )
    return result;
  AT(uint8, value_4, arg_3) = 0;
  value_6 = 1;
  pointer_1 = (uint8 *)value_4;
  do
    ++value_6;
  while ( *pointer_1++ != 0 );
  if ( arg_3 < 2 || (uint64)pointer_1 > value_4 + (uint64)(arg_3 - 2) )
  {
    text_2 = "malformed sPLT chunk";
    goto LABEL_25;
  }
  value_8 = arg_3 - value_6;
  value_13 = *pointer_1;
  value_7 = value_13;
  value_9 = 4 * (value_13 != 8) + 6;
  if ( value_8 % value_9 )
  {
    text_2 = "sPLT chunk has bad length";
LABEL_25:
    LOW32(result) = png_warning((void *)arg_1, text_2);
    return result;
  }
  value_14 = value_8 / value_9;
  value_16 = 4 * (value_13 != 8) + 6;
  png_malloc_warn_2 = png_malloc_warn(arg_1, 10LL * (value_8 / value_9));
  png_malloc_warn_3 = (int64)png_malloc_warn_2;
  if ( !png_malloc_warn_2 )
  {
    text_2 = "sPLT chunk requires too much memory";
    goto LABEL_25;
  }
  value_10 = value_15;
  if ( value_16 <= value_8 )
  {
    _R12 = pointer_1 + 1;
    _RCX = png_malloc_warn_2;
    value_11 = value_8 / (uint64)value_16;
    do
    {
      if ( value_7 == 8 )
      {
        *(_QWORD *)(_RCX) = *(_QWORD *)(_R12);
        (&_RCX)[1] = (&_R12)[1];
        (&_RCX)[2] = (&_R12)[2];
        _DX = (&_R12)[3];
        pointer_2 = _R12 + 4;
      }
      else
      {
        _DX = *(uint16 *)_R12;
        *(uint16 *)((char *)&rcx + 0) = __builtin_bswap16(_DX);
        _DX = *((uint16 *)_R12 + 1);
        __asm { movbe   [rcx+2], dx }
        _DX = *((uint16 *)_R12 + 2);
        __asm
        {
          movbe   [rcx+4], dx
          movbe   dx, [r12+6]
        }
        pointer_2 = _R12 + 8;
      }
      (&_RCX)[3] = _DX;
      _DX = *pointer_2;
      _R12 = (uint8 *)(pointer_2 + 1);
      __asm { movbe   [rcx+8], dx }
      _RCX += 5;
      --value_11;
    }
    while ( value_11 );
  }
  value_12 = value_4;
  png_set_sPLT(arg_1, value_10, &value_12, 1);
  png_free((void *)arg_1, png_malloc_warn_3);
  return result;
}
// clang-format on

// Reads the transparency chunk.
// clang-format off
uint64  png_handle_tRNS(int64 _RDI, int64 arg_1, uint32 arg_2)
{
  __int64 _AX;
  __int64 _DX;
  __int64 _CX;
  int value_1, value_2;
  uint32 value_3;
  int64 value_4;
  uint64 result;
  char *text;
  uint16 buffer_1[152];

  value_1 = AT(uint32, _RDI, 196);
  if ( (value_1 & 1) == 0 )
    png_chunk_error(_RDI, "missing IHDR");
  if ( (value_1 & 4) != 0 )
    goto LABEL_15;
  if ( arg_1 && (AT(uint8, arg_1, 8) & 0x10) != 0 )
  {
    value_4 = _RDI;
    png_crc_finish(_RDI, arg_2);
    text = "duplicate";
    return png_chunk_benign_error(value_4, text);
  }
  value_2 = AT(uint8, _RDI, 511);
  if ( value_2 == 3 )
  {
    if ( (value_1 & 2) != 0 )
    {
      if ( arg_2 > 0x100 || arg_2 - 1 >= AT(uint16, _RDI, 496) )
      {
        value_4 = _RDI;
        png_crc_finish(_RDI, arg_2);
        text = "invalid";
        return png_chunk_benign_error(value_4, text);
      }
      value_3 = arg_1;
      png_read_data(_RDI);
      png_calculate_crc(_RDI, buffer_1, arg_2);
      AT(uint16, _RDI, 504) = arg_2;
      goto LABEL_21;
    }
LABEL_15:
    value_4 = _RDI;
    png_crc_finish(_RDI, arg_2);
    text = "out of place";
    return png_chunk_benign_error(value_4, text);
  }
  if ( value_2 != 2 )
  {
    if ( !AT(uint8, _RDI, 511) )
    {
      if ( arg_2 == 2 )
      {
        value_3 = arg_1;
        png_read_data(_RDI);
        png_calculate_crc(_RDI, buffer_1, 2);
        _AX = buffer_1[0];
        AT(uint16, _RDI, 504) = 1;
        __asm { movbe   [rbx+290h], ax }
        goto LABEL_21;
      }
LABEL_13:
      png_crc_finish(_RDI, arg_2);
      return png_chunk_benign_error(_RDI, "invalid");
    }
    value_4 = _RDI;
    png_crc_finish(_RDI, arg_2);
    text = "invalid with alpha channel";
    return png_chunk_benign_error(value_4, text);
  }
  if ( arg_2 != 6 )
    goto LABEL_13;
  value_3 = arg_1;
  png_read_data(_RDI);
  png_calculate_crc(_RDI, buffer_1, 6);
  _AX = buffer_1[0];
  _DX = buffer_1[1];
  _CX = buffer_1[2];
  AT(uint16, _RDI, 504) = 1;
  __asm
  {
    movbe   [rbx+28Ah], ax
    movbe   [rbx+28Ch], dx
    movbe   [rbx+28Eh], cx
  }
LABEL_21:
  result = png_crc_finish(_RDI, 0);
  if ( !(uint32)result )
    return png_set_tRNS((void *)_RDI, value_3, buffer_1, AT(uint16, _RDI, 504), _RDI + 648);
  AT(uint16, _RDI, 504) = 0;
  return result;
}
// clang-format on

// Reads the background chunk.
int64 png_handle_bKGD(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_5, value_6, value_16;
    char value_2, value_8;
    int64 value_3, result, value_7, value_10, value_11;
    bool value_4;
    uint16 value_9, value_19;
    uint8 value_12, value_13, value_20, value_21, value_22, value_23;
    int16 value_14, value_15, value_17, value_18;
    char *text;
    uint8 buffer_1[2];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 4) != 0 || (value_2 = AT(uint8, arg_1, 511), (value_1 & 2) == 0) && value_2 == 3) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_3, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 8) & 0x20) != 0) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(value_3, text);
    }
    value_4 = value_2 == 3;
    value_5 = 1;
    value_6 = 4 * ((uint8)(value_2 & 2) >> 1) + 2;
    if (!value_4)
        value_5 = value_6;
    if (value_5 != arg_3) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(value_3, text);
    }
    value_7 = arg_3;
    png_read_data(arg_1);
    png_calculate_crc(arg_1, &value_19, value_7);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        value_8 = AT(uint8, arg_1, 511);
        if (value_8 == 3) {
            buffer_1[0] = value_19;
            if (arg_2 && (value_9 = AT(uint16, arg_2, 32)) != 0) {
                if (value_9 <= (uint8)value_19)
                    return png_chunk_benign_error(arg_1, "invalid index");
                value_10 = AT(uint64, arg_1, 488);
                value_11 = 3LL * (uint8)value_19;
                LOW16(value_16) = AT(uint8, value_10, value_11);
                HIGH16(value_16) = *(uint8 *)(value_10 + value_11 + 1);
                value_17 = *(uint8 *)(value_10 + value_11 + 2);
            } else {
                value_17 = 0;
                value_16 = 0;
            }
        } else {
            value_12 = AT(uint8, arg_1, 512);
            if ((value_8 & 2) == 0) {
                if (value_12 >= 9u) {
                    value_13 = HIGH8(value_19);
                } else {
                    if ((uint8)value_19)
                        return png_chunk_benign_error(arg_1, "invalid gray level");
                    value_13 = HIGH8(value_19);
                    if (HIGH8(value_19) >> value_12)
                        return png_chunk_benign_error(arg_1, "invalid gray level");
                }
                buffer_1[0] = 0;
                value_18 = ((uint8)value_19 << 8) | value_13;
                value_17 = value_18;
                HIGH16(value_16) = value_18;
                LOW16(value_16) = value_18;
                return png_set_bKGD((void *)arg_1, arg_2, buffer_1);
            }
            if (value_12 >= 9u) {
                value_15 = value_20 << 8;
                value_14 = value_22 << 8;
            } else {
                if ((uint8)value_19 || value_20 || value_22)
                    return png_chunk_benign_error(arg_1, "invalid color");
                value_14 = 0;
                value_15 = 0;
            }
            buffer_1[0] = 0;
            LOW16(value_16) = swap_bytes16(value_19);
            HIGH16(value_16) = value_21 | value_15;
            value_17 = value_23 | value_14;
        }
        value_18 = 0;
        return png_set_bKGD((void *)arg_1, arg_2, buffer_1);
    }
    return result;
}

// Reads the Exif chunk.
int64 png_handle_eXIf(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_5, result, value_7;
    char value_2, value_3;
    char *text;
    void *png_malloc_warn_2;
    void (*value_4)(int64);
    void (*value_6)(int64);
    uint8 buffer_1[41];

    if ((AT(uint8, arg_1, 196) & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if (arg_3 <= 1) {
        png_crc_finish(arg_1, arg_3);
        text = "too short";
        return png_chunk_benign_error(arg_1, text);
    }
    if (!arg_2 || (AT(uint8, arg_2, 10) & 1) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(arg_1, text);
    }
    AT(uint8, arg_2, 301) |= 0x80u;
    value_1 = arg_3;
    png_malloc_warn_2 = png_malloc_warn(arg_1, arg_3);
    AT(uint64, arg_2, 248) = png_malloc_warn_2;
    if (!png_malloc_warn_2) {
        png_crc_finish(arg_1, arg_3);
        text = "out of memory";
        return png_chunk_benign_error(arg_1, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 1);
    **(uint8 **)(arg_2 + 248) = buffer_1[0];
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 1);
    value_2 = buffer_1[0];
    value_3 = buffer_1[0];
    *(uint8 *)(AT(uint64, arg_2, 248) + 1LL) = buffer_1[0];
    if ((value_3 & 0xFB) == 0x49 && **(uint8 **)(arg_2 + 248) == value_2) {
        value_4 = (void (*)(int64))png_read_data;
        if (arg_3 != 2) {
            value_5 = 2;
            value_7 = value_1;
            do {
                value_6 = value_4;
                value_4(arg_1);
                png_calculate_crc(arg_1, buffer_1, 1);
                *(uint8 *)(AT(uint64, arg_2, 248) + value_5) = buffer_1[0];
                value_4 = value_6;
                ++value_5;
            } while (value_7 != value_5);
        }
        if (!(uint32)png_crc_finish(arg_1, 0))
            png_set_eXIf_1((void *)arg_1, arg_2, arg_3, AT(uint64, arg_2, 248));
    } else {
        png_crc_finish(arg_1, arg_3 - 2);
        png_chunk_benign_error(arg_1, "incorrect byte-order specifier");
    }
    png_free((void *)arg_1, AT(uint64, arg_2, 248));
    AT(uint64, arg_2, 248) = 0;
    return result;
}

// Reads the histogram chunk.
int64 png_handle_hIST(int64 arg_1, int64 arg_2, uint32 arg_3) {
    __int64 _AX;
    __int64 _R13;
    int64 value_1, result, value_2;
    char *text;
    uint16 buffer_1[260];
    uint16 buffer_2[21];

    if ((AT(uint32, arg_1, 196) & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((AT(uint32, arg_1, 196) & 6) != 2) {
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 8) & 0x40) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(arg_1, text);
    }
    if ((arg_3 & 1) != 0 || arg_3 > 0x201 || arg_3 >> 1 != AT(uint16, arg_1, 496)) {
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(arg_1, text);
    }
    value_2 = arg_2;
    if (arg_3 >= 2) {
        value_1 = arg_3 >> 1;
        _R13 = 0;
        do {
            png_read_data(arg_1);
            png_calculate_crc(arg_1, buffer_2, 2);
            _AX = buffer_2[0];
            *(uint16 *)((char *)&buffer_1 + _R13 * 2 + 0) = __builtin_bswap16(_AX);
            ++_R13;
        } while (value_1 != _R13);
    }
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result)
        png_set_hIST((void *)arg_1, value_2, buffer_1);
    return result;
}

// Reads the physical size chunk.
int64 png_handle_pHYs(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1;
    int64 result, value_2;
    char value_3;
    char *text;
    uint32 buffer_1[2];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 4) != 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_2, text);
    }
    if (arg_2 && AT(char, arg_2, 8) < 0) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(value_2, text);
    }
    if (arg_3 != 9) {
        value_2 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(value_2, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, buffer_1, 9);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result)
        png_set_pHYs(arg_1, arg_2, swap_bytes32(buffer_1[0]), swap_bytes32(buffer_1[1]), value_3);
    return result;
}

// Reads the image offset chunk.
int64 png_handle_oFFs(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_2, value_4;
    int64 result, value_3;
    uint32 value_5, value_6;
    char value_7;
    char *text;

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 4) != 0) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(value_3, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 9) & 1) != 0) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(value_3, text);
    }
    if (arg_3 != 9) {
        value_3 = arg_1;
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(value_3, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, &value_5, 9);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        if ((value_5 & 0x80u) != 0)
            value_2 = -((2147418112 * BYTE1(value_5) - (((uint8)value_5 << 24) | (BYTE2(value_5) << 8) | HIGH8(value_5))) & 0x7FFFFFFF);
        else
            value_2 = swap_bytes32(value_5);
        if ((value_6 & 0x80u) != 0)
            value_4 = -((2147418112 * BYTE1(value_6) - (((uint8)value_6 << 24) | (BYTE2(value_6) << 8) | HIGH8(value_6))) & 0x7FFFFFFF);
        else
            value_4 = swap_bytes32(value_6);
        png_set_oFFs(arg_1, arg_2, value_2, value_4, value_7);
    }
    return result;
}

// Reads the calibration chunk.
int64 png_handle_pCAL(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_6, value_8, value_11;
    int64 value_2, result, value_4, value_10, value_12, value_13, png_malloc_warn_3, value_14;
    uint64 value_3;
    bool value_5;
    uint32 value_7, value_9;
    void *png_malloc_base_2;
    char *text;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint64 *png_malloc_warn_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 4) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 9) & 4) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(arg_1, text);
    }
    value_2 = AT(uint64, arg_1, 1016);
    value_3 = arg_3 + 1;
    if (value_2) {
        if (AT(uint64, arg_1, 1024) >= value_3)
            goto LABEL_10;
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_2);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_3 + 1);
    if (!png_malloc_base_2) {
        png_crc_finish(arg_1, arg_3);
        goto LABEL_19;
    }
    value_2 = (int64)png_malloc_base_2;
    memset(png_malloc_base_2, 0, arg_3 + 1);
    AT(uint64, arg_1, 1016) = value_2;
    AT(uint64, arg_1, 1024) = value_3;
LABEL_10:
    png_read_data(arg_1);
    png_calculate_crc(arg_1, value_2, arg_3);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        pointer_1 = (uint8 *)(value_2 + arg_3);
        *pointer_1 = 0;
        pointer_2 = (uint8 *)(value_2 + 9);
        value_4 = arg_3 + 1LL;
        do {
            --value_4;
            value_5 = *(pointer_2 - 9) == 0;
            ++pointer_2;
        } while (!value_5);
        if (value_4 <= 12) {
            text = "invalid";
            return png_chunk_benign_error(arg_1, text);
        }
        value_6 = (uint8) * (pointer_2 - 9);
        if ((value_6 & 0x80u) != 0)
            value_7 = -((2147418112 * (uint8) * (pointer_2 - 8) -
                         ((value_6 << 24) | ((uint8) * (pointer_2 - 7) << 8) | (uint8) * (pointer_2 - 6))) &
                        0x7FFFFFFF);
        else
            value_7 = swap_bytes32(*(uint32 *)(pointer_2 - 9));
        value_8 = (uint8) * (pointer_2 - 5);
        if ((value_8 & 0x80u) != 0)
            value_9 = -((2147418112 * (uint8) * (pointer_2 - 4) -
                         ((value_8 << 24) | ((uint8) * (pointer_2 - 3) << 8) | (uint8) * (pointer_2 - 2))) &
                        0x7FFFFFFF);
        else
            value_9 = swap_bytes32(*(uint32 *)(pointer_2 - 5));
        value_10 = (uint8) * (pointer_2 - 1);
        LOW8(value_11) = *pointer_2;
        if (!*(pointer_2 - 1) && (uint8)value_11 != 2 || (uint8)(value_10 - 1) <= 1u && (uint8)value_11 != 3 ||
            (value_11 = (uint8)value_11, (uint32)value_10 == 3) && (uint8)value_11 != 4) {
            text = "invalid parameter count";
            return png_chunk_benign_error(arg_1, text);
        }
        pointer_3 = pointer_1;
        value_14 = (uint8)value_11;
        if ((uint8)value_10 >= 4u) {
            png_chunk_benign_error(arg_1, "unrecognized equation type");
            value_11 = value_14;
        }
        pointer_4 = pointer_2 + 1;
        do
            value_5 = *++pointer_2 == 0;
        while (!value_5);
        png_malloc_warn_2 = png_malloc_warn(arg_1, (uint32)(8 * value_11));
        if (png_malloc_warn_2) {
            if (!value_14) {
            LABEL_46:
                value_13 = value_2;
                png_malloc_warn_3 = (int64)png_malloc_warn_2;
                png_set_pCAL(arg_1, arg_2, value_13, value_7, value_9, value_10, value_14, pointer_4, png_malloc_warn_2);
                png_free((void *)arg_1, png_malloc_warn_3);
                return result;
            }
            value_12 = 0;
            while (1) {
                png_malloc_warn_2[value_12] = ++pointer_2;
                if (pointer_2 > pointer_3)
                    break;
                while (*pointer_2) {
                    if (++pointer_2 > pointer_3)
                        goto LABEL_47;
                }
                if (++value_12 == (uint32)value_14)
                    goto LABEL_46;
            }
        LABEL_47:
            png_free((void *)arg_1, png_malloc_warn_2);
            text = "invalid data";
            return png_chunk_benign_error(arg_1, text);
        }
    LABEL_19:
        text = "out of memory";
        return png_chunk_benign_error(arg_1, text);
    }
    return result;
}

// Reads the scale chunk.
int64 png_handle_sCAL(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1;
    uint64 value_2, value_4, value_5, value_6;
    int64 value_3, result;
    char *text;
    uint8 *pointer_1;
    uint8 *png_malloc_base_2;
    char *text_2;
    uint32 buffer_1[11];

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_1 & 4) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "out of place";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_2 && (AT(uint8, arg_2, 9) & 0x40) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(arg_1, text);
    }
    if (arg_3 <= 3) {
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(arg_1, text);
    }
    pointer_1 = *(uint8 **)(arg_1 + 1016);
    value_2 = arg_3 + 1;
    if (pointer_1) {
        if (AT(uint64, arg_1, 1024) >= value_2)
            goto LABEL_13;
        value_3 = AT(uint64, arg_1, 1016);
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_3);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_3 + 1);
    if (!png_malloc_base_2) {
        png_chunk_benign_error(arg_1, "out of memory");
        return png_crc_finish(arg_1, arg_3);
    }
    pointer_1 = png_malloc_base_2;
    memset(png_malloc_base_2, 0, arg_3 + 1);
    AT(uint64, arg_1, 1016) = pointer_1;
    AT(uint64, arg_1, 1024) = value_2;
LABEL_13:
    png_read_data(arg_1);
    png_calculate_crc(arg_1, pointer_1, arg_3);
    pointer_1[arg_3] = 0;
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        if ((uint8)(*pointer_1 - 1) >= 2u) {
            text = "invalid unit";
            return png_chunk_benign_error(arg_1, text);
        }
        value_6 = 1;
        buffer_1[0] = 0;
        if ((uint32)png_check_fp_number(pointer_1, arg_3, buffer_1, &value_6) && (value_4 = value_6, value_6 < arg_3) &&
            (value_5 = value_6 + 1, ++value_6, !pointer_1[value_4])) {
            if ((buffer_1[0] & 0x188) == 0x108) {
                buffer_1[0] = 0;
                if ((uint32)png_check_fp_number(pointer_1, arg_3, buffer_1, &value_6) && value_6 == arg_3) {
                    if ((buffer_1[0] & 0x188) == 0x108) {
                        png_set_sCAL_s(arg_1, arg_2, (uint8)*pointer_1, pointer_1 + 1, &pointer_1[value_5]);
                        return 0;
                    }
                    text_2 = "non-positive height";
                } else {
                    text_2 = "bad height format";
                }
            } else {
                text_2 = "non-positive width";
            }
        } else {
            text_2 = "bad width format";
        }
        return png_chunk_benign_error(arg_1, text_2);
    }
    return result;
}

// Reads the time chunk.
int64 png_handle_tIME(int64 arg_1, int64 arg_2, uint32 arg_3) {
    __int64 _CX;
    int value_1, value_3;
    int64 result;
    int16 value_2, value_5;
    char value_4;
    char *text;

    value_1 = AT(uint32, arg_1, 196);
    if ((value_1 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if (arg_2 && (AT(uint8, arg_2, 9) & 2) != 0) {
        png_crc_finish(arg_1, arg_3);
        text = "duplicate";
        return png_chunk_benign_error(arg_1, text);
    }
    if ((value_1 & 4) != 0)
        AT(uint32, arg_1, 196) = value_1 | 8;
    if (arg_3 != 7) {
        png_crc_finish(arg_1, arg_3);
        text = "invalid";
        return png_chunk_benign_error(arg_1, text);
    }
    png_read_data(arg_1);
    png_calculate_crc(arg_1, &value_5, 7);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        _CX = value_5;
        *(uint16 *)((char *)&value_2 + 0) = __builtin_bswap16(_CX);
        return png_set_tIME(arg_1, arg_2, &value_2);
    }
    return result;
}

// Reads a text chunk.
int64 png_handle_tEXt(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_2, value_3, value_9;
    int64 result, value_4, value_6, value_7, value_8, value_10, value_12;
    uint64 value_5, value_11;
    int128 wide_1;
    char *text_2;
    void *png_malloc_base_2;
    char *text_1;

    value_1 = AT(uint32, arg_1, 964);
    if (value_1) {
        if (value_1 == 1)
            return png_crc_finish(arg_1, arg_3);
        value_2 = value_1 - 1;
        AT(uint32, arg_1, 964) = value_2;
        if (value_2 == 1) {
            png_crc_finish(arg_1, arg_3);
            text_2 = "no space in chunk cache";
            return png_chunk_benign_error(arg_1, text_2);
        }
    }
    value_3 = AT(uint32, arg_1, 196);
    if ((value_3 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_3 & 4) != 0)
        AT(uint32, arg_1, 196) = value_3 | 8;
    value_4 = AT(uint64, arg_1, 1016);
    value_5 = arg_3 + 1;
    if (value_4) {
        if (AT(uint64, arg_1, 1024) >= value_5)
            goto LABEL_14;
        value_6 = AT(uint64, arg_1, 1016);
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_6);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_3 + 1);
    if (!png_malloc_base_2) {
        png_chunk_warning((void *)arg_1, "insufficient memory to read chunk");
        text_2 = "out of memory";
        return png_chunk_benign_error(arg_1, text_2);
    }
    value_4 = (int64)png_malloc_base_2;
    memset(png_malloc_base_2, 0, arg_3 + 1);
    AT(uint64, arg_1, 1016) = value_4;
    AT(uint64, arg_1, 1024) = value_5;
LABEL_14:
    png_read_data(arg_1);
    png_calculate_crc(arg_1, value_4, arg_3);
    result = png_crc_finish(arg_1, 0);
    if (!(uint32)result) {
        AT(uint8, value_4, arg_3) = 0;
        value_7 = value_4 - 1;
        value_8 = arg_3 + 1LL;
        do
            --value_8;
        while (*(uint8 *)++value_7 != 0);
        value_9 = -1;
        value_10 = value_4;
        value_12 = 0;
        wide_1 = 0u;
        text_1 = (char *)(value_7 - ((value_8 == 0) - 1LL));
        value_11 = strlen(text_1);
        result = png_set_text_2(arg_1, arg_2, &value_9, 1);
        if ((uint32)result)
            LOW32(result) = png_warning((void *)arg_1, "Insufficient memory to process text chunk");
    }
    return result;
}

// Reads a compressed text chunk.
int64 png_handle_zTXt(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_2, value_3, value_10;
    int64 result, value_4, value_5, value_6, value_7, value_8, value_9, value_11, value_12, value_13, value_14, value_15;
    int128 wide_1;
    char *text;
    int64 *pointer_1;
    void *png_malloc_base_2;
    char *text_2;
    int64 buffer_1[6];

    value_1 = AT(uint32, arg_1, 964);
    if (value_1) {
        if (value_1 == 1)
            return png_crc_finish(arg_1, arg_3);
        value_2 = value_1 - 1;
        AT(uint32, arg_1, 964) = value_2;
        if (value_2 == 1) {
            png_crc_finish(arg_1, arg_3);
            text = "no space in chunk cache";
            return png_chunk_benign_error(arg_1, text);
        }
    }
    value_3 = AT(uint32, arg_1, 196);
    if ((value_3 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_3 & 4) != 0)
        AT(uint32, arg_1, 196) = value_3 | 8;
    value_4 = AT(uint64, arg_1, 1016);
    pointer_1 = (int64 *)(arg_1 + 1016);
    value_15 = arg_2;
    if (value_4) {
        if (AT(uint64, arg_1, 1024) >= (uint64)arg_3)
            goto LABEL_14;
        *(uint128 *)pointer_1 = 0u;
        png_free((void *)arg_1, value_4);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_3);
    if (!png_malloc_base_2) {
        png_crc_finish(arg_1, arg_3);
        text = "out of memory";
        return png_chunk_benign_error(arg_1, text);
    }
    value_4 = (int64)png_malloc_base_2;
    memset(png_malloc_base_2, 0, arg_3);
    AT(uint64, arg_1, 1016) = value_4;
    AT(uint64, arg_1, 1024) = arg_3;
LABEL_14:
    png_read_data(arg_1);
    png_calculate_crc(arg_1, value_4, arg_3);
    result = png_crc_finish(arg_1, 0);
    if ((uint32)result)
        return result;
    text_2 = "bad keyword";
    if (!arg_3)
        return png_chunk_benign_error(arg_1, text_2);
    value_5 = 0;
    while (AT(uint8, value_4, value_5)) {
        if (arg_3 == ++value_5) {
            LOW32(value_5) = arg_3;
            break;
        }
    }
    if ((uint32)(value_5 - 80) < 0xFFFFFFB1)
        return png_chunk_benign_error(arg_1, text_2);
    if ((int)value_5 + 3 > arg_3) {
        text_2 = "truncated";
        return png_chunk_benign_error(arg_1, text_2);
    }
    value_6 = (uint32)value_5;
    if (*(uint8 *)(value_4 + (uint32)value_5 + 1)) {
        text_2 = "unknown compression type";
        return png_chunk_benign_error(arg_1, text_2);
    }
    buffer_1[0] = -1;
    value_7 = (uint32)value_5 + 2LL;
    result = png_decompress_chunk((void *)arg_1, arg_3, (uint32)(value_5 + 2), buffer_1);
    if ((uint32)result == 1) {
        result = *pointer_1;
        if (*pointer_1) {
            value_8 = buffer_1[0];
            value_9 = value_15;
            *(uint8 *)(value_7 + result + buffer_1[0]) = 0;
            value_10 = 0;
            value_11 = result;
            value_12 = result + value_6 + 2;
            value_13 = value_8;
            wide_1 = 0u;
            value_14 = 0;
            result = png_set_text_2(arg_1, value_9, &value_10, 1);
            text_2 = 0;
            if ((uint32)result)
                text_2 = "insufficient memory";
        } else {
            text_2 = "Read failure in png_handle_zTXt";
        }
    } else {
        text_2 = *(char **)(arg_1 + 264);
    }
    if (text_2)
        return png_chunk_benign_error(arg_1, text_2);
    return result;
}

// Inflates a whole chunk into a new buffer.
int64 png_decompress_chunk(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_4, value_5;
    uint32 value_2, png_inflate_claim_2, png_inflate_2;
    int value_3, value_8;
    int64 value_6, value_7, value_9, value_10, value_11;
    uint8 *png_malloc_base_2;
    uint8 *pointer_2;
    void *pointer_3;
    uint8 *dest;
    uint32 buffer_1[11];

    value_1 = *((uint64 *)pointer_1 + 121);
    value_2 = arg_2;
    value_3 = arg_1;
    if (value_1 + 1 > 1) {
        value_4 = (uint32)(arg_2 + 1);
        if (value_1 < value_4) {
            png_inflate_2 = -4;
            png_zstream_error(pointer_1, -4);
            return png_inflate_2;
        }
    } else {
        value_4 = (uint32)(arg_2 + 1);
        value_1 = -1;
    }
    value_5 = value_1 - value_4;
    if (value_5 < *(uint64 *)arg_3)
        *(uint64 *)arg_3 = value_5;
    png_inflate_claim_2 = png_inflate_claim(pointer_1, *((uint32 *)pointer_1 + 108));
    if (png_inflate_claim_2) {
        png_inflate_2 = -7;
        if (png_inflate_claim_2 != 1)
            return png_inflate_claim_2;
    } else {
        value_6 = *((uint64 *)pointer_1 + 127);
        value_7 = *((uint32 *)pointer_1 + 108);
        value_8 = value_3 - value_2;
        buffer_1[0] = value_8;
        png_inflate_2 = png_inflate(pointer_1, value_7, value_2 + value_6, buffer_1, 0, arg_3);
        if (png_inflate_2 == 1) {
            if ((uint32)inflateReset((int64)pointer_1 + 216)) {
                png_zstream_error(pointer_1, 1);
                png_inflate_2 = -7;
            } else {
                value_9 = value_2 + *(uint64 *)arg_3 + 1LL;
                value_11 = *(uint64 *)arg_3;
                png_malloc_base_2 = png_malloc_base(pointer_1, value_9);
                if (png_malloc_base_2) {
                    dest = png_malloc_base_2;
                    value_10 = value_9;
                    memset(png_malloc_base_2, 0, value_9);
                    png_inflate_2 = png_inflate(pointer_1, *((uint32 *)pointer_1 + 108), value_2 + *((uint64 *)pointer_1 + 127), buffer_1,
                                                &dest[value_2], arg_3);
                    if (png_inflate_2 == 1 && (png_inflate_2 = -7, value_11 == *(uint64 *)arg_3)) {
                        pointer_2 = dest;
                        pointer_3 = (void *)*((uint64 *)pointer_1 + 127);
                        dest[value_11 + value_2] = 0;
                        if (value_2) {
                            memcpy(dest, pointer_3, value_2);
                            pointer_2 = dest;
                        }
                        *((uint64 *)pointer_1 + 127) = pointer_2;
                        *((uint64 *)pointer_1 + 128) = value_10;
                        png_free(pointer_1, pointer_3);
                        png_inflate_2 = 1;
                        if (value_8 != buffer_1[0])
                            png_chunk_benign_error(pointer_1, "extra compressed data");
                    } else {
                        png_free(pointer_1, dest);
                    }
                } else {
                    png_inflate_2 = -4;
                    png_zstream_error(pointer_1, -4);
                }
            }
        }
        *((uint32 *)pointer_1 + 52) = 0;
    }
    return png_inflate_2;
}

// Reads an international text chunk.
int64 png_handle_iTXt(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1, value_2, value_3, value_8, value_14, value_24;
    int64 result, value_4, value_6, value_7, value_10, value_12, value_15, value_16, value_17, value_18, value_19, value_20, value_21,
        value_22;
    int64 value_23;
    uint64 value_5;
    uint32 value_9, value_11, value_13;
    char *text;
    void *png_malloc_base_2;
    char *text_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    int64 *pointer_3;

    value_1 = AT(uint32, arg_1, 964);
    if (value_1) {
        if (value_1 == 1)
            return png_crc_finish(arg_1, arg_3);
        value_2 = value_1 - 1;
        AT(uint32, arg_1, 964) = value_2;
        if (value_2 == 1) {
            png_crc_finish(arg_1, arg_3);
            text = "no space in chunk cache";
            return png_chunk_benign_error(arg_1, text);
        }
    }
    value_3 = AT(uint32, arg_1, 196);
    if ((value_3 & 1) == 0)
        png_chunk_error(arg_1, "missing IHDR");
    if ((value_3 & 4) != 0)
        AT(uint32, arg_1, 196) = value_3 | 8;
    value_4 = AT(uint64, arg_1, 1016);
    value_5 = arg_3 + 1;
    value_22 = arg_2;
    if (value_4) {
        if (AT(uint64, arg_1, 1024) >= value_5) {
            pointer_3 = (int64 *)(arg_1 + 1016);
            goto LABEL_15;
        }
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_4);
    }
    png_malloc_base_2 = png_malloc_base(arg_1, arg_3 + 1);
    if (!png_malloc_base_2) {
        png_chunk_warning((void *)arg_1, "insufficient memory to read chunk");
        png_crc_finish(arg_1, arg_3);
        text = "out of memory";
        return png_chunk_benign_error(arg_1, text);
    }
    value_4 = (int64)png_malloc_base_2;
    pointer_3 = (int64 *)(arg_1 + 1016);
    memset(png_malloc_base_2, 0, arg_3 + 1);
    AT(uint64, arg_1, 1016) = value_4;
    AT(uint64, arg_1, 1024) = value_5;
LABEL_15:
    png_read_data(arg_1);
    png_calculate_crc(arg_1, value_4, arg_3);
    result = png_crc_finish(arg_1, 0);
    if ((uint32)result)
        return result;
    text_2 = "bad keyword";
    if (!arg_3)
        return png_chunk_benign_error(arg_1, text_2);
    value_6 = value_22;
    value_7 = 0;
    while (AT(uint8, value_4, value_7)) {
        if (arg_3 == ++value_7) {
            LOW32(value_7) = arg_3;
            break;
        }
    }
    if ((uint32)(value_7 - 80) < 0xFFFFFFB1)
        return png_chunk_benign_error(arg_1, text_2);
    if ((int)value_7 + 5 <= arg_3) {
        value_8 = *(uint8 *)(value_4 + (uint32)value_7 + 1);
        if (*(uint8 *)(value_4 + (uint32)value_7 + 1)) {
            text_2 = "bad compression info";
            if (value_8 != 1 || *(uint8 *)(value_4 + (uint32)value_7 + 2))
                return png_chunk_benign_error(arg_1, text_2);
        }
        value_9 = value_7 + 3;
        value_10 = value_9;
        if (value_9 < arg_3) {
            pointer_1 = (uint8 *)(value_4 + value_9);
            while (*pointer_1) {
                ++value_9;
                ++pointer_1;
                if (arg_3 == value_9) {
                    value_9 = arg_3;
                    break;
                }
            }
        }
        value_11 = value_9 + 1;
        value_12 = value_11;
        if (value_11 < arg_3) {
            pointer_2 = (uint8 *)(value_4 + value_11);
            while (*pointer_2) {
                ++value_11;
                ++pointer_2;
                if (arg_3 == value_11) {
                    value_11 = arg_3;
                    break;
                }
            }
        }
        value_13 = value_11 + 1;
        if ((uint8)value_8 || arg_3 < value_13) {
            text_2 = "truncated";
            if (!(uint8)value_8 || arg_3 <= value_13)
                return png_chunk_benign_error(arg_1, text_2);
            value_21 = value_10;
            value_24 = value_8;
            value_23 = -1;
            if ((uint32)png_decompress_chunk((void *)arg_1, arg_3, value_13, &value_23) == 1) {
                value_6 = value_22;
                LOW8(value_8) = value_24;
                value_10 = value_21;
                value_4 = *pointer_3;
            } else {
                text_2 = *(char **)(arg_1 + 264);
                value_6 = value_22;
                LOW8(value_8) = value_24;
                value_10 = value_21;
                if (text_2)
                    return png_chunk_benign_error(arg_1, text_2);
            }
        } else {
            value_23 = arg_3 - value_13;
        }
        *(uint8 *)(value_4 + value_13 + value_23) = 0;
        value_14 = 1 - (((uint8)value_8 == 0) - 1);
        value_15 = value_4;
        value_19 = value_4 + value_10;
        value_20 = value_4 + value_12;
        value_16 = value_13 + value_4;
        value_17 = 0;
        value_18 = value_23;
        result = png_set_text_2(arg_1, value_6, &value_14, 1);
        if (!(uint32)result)
            return result;
        text_2 = "insufficient memory";
    } else {
        text_2 = "truncated";
    }
    return png_chunk_benign_error(arg_1, text_2);
}

// Handles a chunk libpng does not know.
int64 png_handle_unknown(int64 arg_1, int64 arg_2, uint32 arg_3, int arg_4, double amount_1) {
    int value_1;
    int64 result, value_3;
    char value_2;
    char *text;

    value_1 = arg_4;
    if (!AT(uint64, arg_1, 848)) {
        if (arg_4) {
            if (arg_4 == 3) {
            LABEL_15:
                result = png_cache_unknown_chunk(arg_1, arg_3);
                if ((uint32)result)
                    goto LABEL_16;
            LABEL_23:
                value_2 = 1;
                goto LABEL_27;
            }
        } else {
            value_1 = AT(uint32, arg_1, 856);
            if (value_1 == 3)
                goto LABEL_15;
        }
        if (value_1 != 2 || (AT(uint8, arg_1, 435) & 0x20) == 0) {
            result = png_crc_finish(arg_1, arg_3);
            goto LABEL_16;
        }
        goto LABEL_15;
    }
    result = png_cache_unknown_chunk(arg_1, arg_3);
    if (!(uint32)result)
        goto LABEL_23;
    result = (*(int64(**)(int64, int64, double))(arg_1 + 848))(arg_1, arg_1 + 976, amount_1);
    if ((int)result < 0) {
        text = "error in user chunk";
    LABEL_34:
        png_chunk_error(arg_1, text);
    }
    if (!(uint32)result) {
        if (value_1 <= 1) {
            if (AT(int, arg_1, 856) <= 1) {
                png_chunk_warning((void *)arg_1, "Saving unknown chunk:");
                result = png_app_warning(arg_1, "forcing save of an unhandled chunk; please call png_set_keep_unknown_chunks");
            }
            goto LABEL_18;
        }
    LABEL_16:
        if (value_1 == 3) {
        LABEL_19:
            result = AT(uint32, arg_1, 964);
            if ((uint32)result) {
                value_2 = 1;
                if ((uint32)result == 1)
                    goto LABEL_27;
                if ((uint32)result == 2) {
                    AT(uint32, arg_1, 964) = 1;
                    result = png_chunk_benign_error(arg_1, "no space in chunk cache");
                    goto LABEL_27;
                }
                AT(uint32, arg_1, 964) = result - 1;
            }
            result = png_set_unknown_chunks(arg_1, arg_2, arg_1 + 976, 1);
            goto LABEL_26;
        }
        value_2 = 1;
        if (value_1 != 2)
            goto LABEL_27;
    LABEL_18:
        value_2 = 1;
        if ((AT(uint8, arg_1, 435) & 0x20) == 0)
            goto LABEL_27;
        goto LABEL_19;
    }
LABEL_26:
    value_2 = 0;
LABEL_27:
    value_3 = AT(uint64, arg_1, 984);
    if (value_3)
        png_free((void *)arg_1, value_3);
    AT(uint64, arg_1, 984) = 0;
    if (value_2 && (AT(uint8, arg_1, 435) & 0x20) == 0) {
        text = "unhandled critical chunk";
        goto LABEL_34;
    }
    return result;
}

// Reads an unknown chunk into memory.
int64 png_cache_unknown_chunk(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_3, png_malloc_warn_3;
    uint64 value_2;
    int value_4;
    void *png_malloc_warn_2;

    value_1 = AT(uint64, arg_1, 984);
    if (value_1) {
        png_free((void *)arg_1, value_1);
        AT(uint64, arg_1, 984) = 0;
    }
    value_2 = AT(uint64, arg_1, 968);
    value_3 = arg_2;
    if (value_2 + 1 > 1 && value_2 < arg_2) {
        png_malloc_warn_2 = 0;
        if (!arg_2) {
        LABEL_10:
            if (arg_2) {
                png_malloc_warn_3 = (int64)png_malloc_warn_2;
                png_read_data(arg_1);
                png_calculate_crc(arg_1, png_malloc_warn_3, value_3);
            }
            goto LABEL_13;
        }
    LABEL_8:
        if (!png_malloc_warn_2) {
            png_crc_finish(arg_1, arg_2);
            png_chunk_benign_error(arg_1, "unknown chunk exceeds memory limits");
            return 0;
        }
        goto LABEL_10;
    }
    value_4 = AT(uint32, arg_1, 432);
    AT(uint8, arg_1, 976) = HIGH8(value_4);
    AT(uint8, arg_1, 977) = BYTE2(value_4);
    AT(uint8, arg_1, 978) = BYTE1(value_4);
    AT(uint8, arg_1, 979) = value_4;
    AT(uint8, arg_1, 980) = 0;
    AT(uint64, arg_1, 992) = arg_2;
    AT(uint8, arg_1, 1000) = AT(uint8, arg_1, 196);
    if (arg_2) {
        png_malloc_warn_2 = png_malloc_warn(arg_1, arg_2);
        AT(uint64, arg_1, 984) = png_malloc_warn_2;
        goto LABEL_8;
    }
    AT(uint64, arg_1, 984) = 0;
LABEL_13:
    png_crc_finish(arg_1, 0);
    return 1;
}

// ============================================================================
//  Rows And Filters
// ============================================================================

// Merges a decoded row into the output row.
uint64 png_combine_row(void *pointer_1, int arg_1, int64 arg_2) {
    int value_1, value_13, value_14, value_33, value_39, value_44, value_50, value_68;
    int64 value_2, value_3, value_5, value_6, value_17, value_18, value_19, value_21, value_27, value_31, value_34, value_35, value_36,
        value_37;
    int64 value_45, value_51, value_53, value_54, value_55, value_56, value_60, value_62, value_63, value_65, value_66, value_67, value_69;
    uint64 value_4, value_7, value_8, value_10, value_15, result, value_20, value_22, value_23, value_24, value_26, value_28, value_30,
        value_32;
    uint64 value_38, value_40, value_41, value_42, value_43, value_47, value_48, value_49, value_57, value_58, value_59, value_61, value_64,
        value_70;
    uint64 value_71;
    char value_9, value_52;
    uint8 value_11;
    uint32 value_12, value_16, value_25, value_46;
    bool value_29;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    uint8 *pointer_2;
    char *text_1;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    void *pointer_10;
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
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    uint8 *pointer_28;
    uint8 *pointer_29;
    uint8 *pointer_30;
    uint8 *pointer_31;

    value_1 = arg_2;
    value_2 = *((uint8 *)pointer_1 + 519);
    if (!*((uint8 *)pointer_1 + 519))
        png_error(pointer_1, "internal row logic error");
    value_3 = *((uint64 *)pointer_1 + 56);
    value_4 = *((uint32 *)pointer_1 + 100);
    value_5 = *((uint8 *)pointer_1 + 509);
    value_6 = *((uint64 *)pointer_1 + 59);
    if (value_6) {
        value_7 = (uint8)value_2 < 8u ? (value_2 * value_4 + 7) >> 3 : value_4 * ((uint32)value_2 >> 3);
        if (value_6 != value_7)
            png_error(pointer_1, "internal row size calculation error");
    }
    if (!*((uint32 *)pointer_1 + 100))
        png_error(pointer_1, "internal row width error");
    value_8 = value_2 * value_4;
    value_9 = (value_2 * value_4) & 7;
    if (value_9) {
        if ((uint8)value_2 < 8u)
            value_10 = (value_8 + 7) >> 3;
        else
            value_10 = value_4 * ((uint32)value_2 >> 3);
        value_11 = *(uint8 *)(*(uint64 *)&arg_1 + value_10 - 1);
        pointer_2 = (uint8 *)(*(uint64 *)&arg_1 + value_10 - 1);
        if ((*((uint8 *)pointer_1 + 206) & 1) != 0)
            value_12 = 255 << value_9;
        else
            value_12 = 0xFFu >> value_9;
    } else {
        value_11 = 0;
        LOW8(value_12) = 0;
        pointer_2 = 0;
    }
    if (!*((uint8 *)pointer_1 + 508))
        goto LABEL_23;
    value_13 = *((uint32 *)pointer_1 + 51);
    if ((value_13 & 2) == 0 || (uint8)value_5 > 5u)
        goto LABEL_23;
    if (value_1 != 1) {
        if (!value_1) {
            value_14 = value_5 & 1;
            goto LABEL_30;
        }
    LABEL_23:
        if ((uint8)value_2 < 8u)
            value_15 = (value_8 + 7) >> 3;
        else
            value_15 = value_4 * ((uint32)value_2 >> 3);
        result = (uint64)memcpy(*(void **)&arg_1, (void *)(value_3 + 1), value_15);
    LABEL_27:
        if (pointer_2) {
            result = value_12 & value_11;
            *pointer_2 = value_12 & value_11 | *pointer_2 & ~(uint8)value_12;
        }
        return result;
    }
    value_14 = 1;
    if ((value_5 & 1) == 0)
        goto LABEL_23;
LABEL_30:
    value_69 = value_3 + 1;
    result = (uint32)(value_5 + 1) >> 1;
    value_16 = (value_14 << (3 - result)) & 7;
    if ((uint32)value_4 <= value_16)
        return result;
    if ((uint8)value_2 <= 7u) {
        LOW8(result) = 8u / (uint8)value_2;
        value_17 = 0;
        if ((uint32)value_2 != 1)
            value_17 = ((uint32)value_2 != 2) + 1LL;
        if ((value_13 & 0x10000) != 0) {
            value_18 = value_3 + 1;
            if (value_1)
                text_1 = (char *)&png_data_3499660 + 12 * value_17 + 4 * ((uint32)value_5 >> 1);
            else
                text_1 = (char *)&png_data_34995d0 + 24 * value_17 + 4 * (uint32)value_5;
        } else {
            value_18 = value_3 + 1;
            if (value_1)
                text_1 = (char *)&png_data_3499660 + 12 * value_17 + 4 * ((uint32)value_5 >> 1) + 36;
            else
                text_1 = (char *)&png_data_34995d0 + 24 * value_17 + 4 * value_5 + 72;
        }
        value_50 = *(uint32 *)text_1;
        result = (uint8)result;
        value_51 = 0;
        if ((uint8)value_50)
            goto LABEL_84;
        while (1) {
            value_29 = value_4 <= (uint8)result;
            value_4 -= (uint8)result;
            if (value_29)
                break;
            value_50 = __ROR4__(value_50, 8);
            ++value_51;
            if ((uint8)value_50) {
            LABEL_84:
                if ((uint8)value_50 == 255)
                    value_52 = AT(uint8, value_18, value_51);
                else
                    value_52 = *(uint8 *)(*(uint64 *)&arg_1 + value_51) & ~(uint8)value_50 | value_50 & AT(uint8, value_18, value_51);
                *(uint8 *)(*(uint64 *)&arg_1 + value_51) = value_52;
            }
        }
        goto LABEL_27;
    }
    if ((value_2 & 7) != 0)
        png_error(pointer_1, "invalid user transform pixel depth");
    value_19 = (uint32)value_2 >> 3;
    value_20 = value_19 * value_4;
    value_21 = (uint32)value_19 * value_16;
    value_22 = (uint32)value_19;
    value_23 = value_19 * value_4 - value_21;
    if (value_1) {
        value_22 = (uint32)value_23;
        value_24 = (uint32)((uint32)value_19 << ((uint32)(6 - value_5) >> 1));
        if (value_23 >= value_24)
            value_22 = (uint32)value_24;
    }
    value_71 = value_19 * value_4 - value_21;
    pointer_3 = (uint8 *)(*(uint64 *)&arg_1 + value_21);
    value_25 = (uint32)value_19 << ((uint32)(7 - value_5) >> 1);
    pointer_4 = (uint8 *)(value_21 + value_69);
    if ((uint32)value_22 == 1) {
        result = *pointer_4;
        *pointer_3 = result;
        value_30 = value_19 * value_4 - value_21;
        if (value_71 > value_25) {
            value_31 = value_25 + value_21;
            do {
                result = AT(uint8, value_69, value_31);
                value_30 -= value_25;
                *(uint8 *)(*(uint64 *)&arg_1 + value_31) = result;
                value_31 += value_25;
            } while (value_30 > value_25);
        }
    } else {
        value_70 = value_25;
        if ((uint32)value_22 == 2) {
            value_28 = value_19 * value_4 - value_21;
            while (1) {
                value_29 = value_28 <= value_25;
                value_28 -= value_25;
                *(uint8 *)(*(uint64 *)&arg_1 + value_21) = *(uint8 *)(value_3 + value_21 + 1);
                result = *(uint8 *)(value_3 + value_21 + 2);
                *(uint8 *)(*(uint64 *)&arg_1 + value_21 + 1) = result;
                if (value_29)
                    break;
                value_21 += value_25;
                if (value_28 <= 1) {
                    result = *(uint8 *)(value_3 + value_21 + 1);
                    *(uint8 *)(*(uint64 *)&arg_1 + value_21) = result;
                    return result;
                }
            }
        } else {
            if ((uint32)value_22 == 3) {
                value_26 = value_19 * value_4 - value_21;
                *pointer_3 = *pointer_4;
                pointer_3[1] = pointer_4[1];
                result = pointer_4[2];
                pointer_3[2] = result;
                if (value_71 > value_25) {
                    value_27 = value_25 + value_21;
                    do {
                        value_26 -= value_25;
                        *(uint8 *)(*(uint64 *)&arg_1 + value_27) = *(uint8 *)(value_3 + value_27 + 1);
                        *(uint8 *)(*(uint64 *)&arg_1 + value_27 + 1) = *(uint8 *)(value_3 + value_27 + 2);
                        result = *(uint8 *)(value_3 + value_27 + 3);
                        *(uint8 *)(*(uint64 *)&arg_1 + value_27 + 2) = result;
                        value_27 += value_25;
                    } while (value_26 > value_25);
                }
                return result;
            }
            value_32 = (uint32)value_22;
            if ((uint32)value_22 <= 0xF && ((uint8)pointer_3 & 1) == 0 && ((uint8)pointer_4 & 1) == 0 && (value_22 & 1) == 0 &&
                (value_25 & 1) == 0) {
                value_33 = value_25 - value_22;
                if ((((uint8)(value_70 | (uint8)pointer_4) | (uint8)((uint8)pointer_3 | value_22)) & 2) == 0) {
                    value_34 = value_33 & 0xFFFFFFFC;
                    value_35 = value_20 - value_70 - value_21;
                    do {
                        pointer_5 = pointer_4;
                        pointer_6 = pointer_3;
                        pointer_7 = &pointer_3[value_34];
                        value_36 = value_35;
                        pointer_8 = &pointer_4[value_34];
                        value_37 = 0;
                        do {
                            *(uint32 *)&pointer_3[value_37] = *(uint32 *)&pointer_4[value_37];
                            value_37 += 4;
                        } while (value_32 != value_37);
                        result = value_71 - value_70;
                        if (value_71 <= value_70)
                            return result;
                        pointer_4 = &pointer_8[value_37];
                        pointer_3 = &pointer_7[value_37];
                        value_35 -= value_70;
                        value_71 -= value_70;
                    } while (value_71 >= value_32);
                    pointer_9 = &pointer_7[value_37];
                    result = (uint64)&pointer_8[value_37];
                    if (value_71 < 0x10 || (uint64)(pointer_6 - pointer_5) < 0x80) {
                        value_58 = value_71;
                        goto LABEL_118;
                    }
                    if (value_71 >= 0x80) {
                        value_60 = 0;
                        value_38 = value_71 & 0xFFFFFFFFFFFFFF80LL;
                        do {
                            pointer_16 = &pointer_8[value_60];
                            pointer_17 = &pointer_7[value_60];
                            value_60 += 128;
                            wide_1 = *(uint128 *)&pointer_16[value_37 + 16];
                            wide_3 = *(uint128 *)&pointer_16[value_37 + 48];
                            wide_2 = *(uint128 *)&pointer_16[value_37 + 32];
                            wide_5 = *(uint128 *)&pointer_16[value_37 + 80];
                            wide_4 = *(uint128 *)&pointer_16[value_37 + 64];
                            wide_7 = *(uint128 *)&pointer_16[value_37 + 112];
                            wide_6 = *(uint128 *)&pointer_16[value_37 + 96];
                            *(uint128 *)&pointer_17[value_37] = *(uint128 *)&pointer_16[value_37];
                            *(uint128 *)&pointer_17[value_37 + 16] = wide_1;
                            *(uint128 *)&pointer_17[value_37 + 32] = wide_2;
                            *(uint128 *)&pointer_17[value_37 + 48] = wide_3;
                            *(uint128 *)&pointer_17[value_37 + 64] = wide_4;
                            *(uint128 *)&pointer_17[value_37 + 80] = wide_5;
                            *(uint128 *)&pointer_17[value_37 + 96] = wide_6;
                            *(uint128 *)&pointer_17[value_37 + 112] = wide_7;
                        } while ((value_36 & 0xFFFFFFFFFFFFFF80LL) != value_60);
                        result = value_71;
                        if (value_71 == value_38)
                            return result;
                        if ((value_71 & 0x70) == 0) {
                            value_58 = value_71 & 0x7F;
                            result = (uint64)&pointer_8[(value_71 & 0xFFFFFFFFFFFFFF80LL) + value_37];
                            pointer_9 = &pointer_7[(value_71 & 0xFFFFFFFFFFFFFF80LL) + value_37];
                            goto LABEL_118;
                        }
                    } else {
                        value_38 = 0;
                    }
                    value_61 = (value_36 & 0xFFFFFFFFFFFFFFF0LL) - value_38;
                    value_58 = value_71 & 0xF;
                    pointer_18 = &pointer_8[value_71 & 0xFFFFFFFFFFFFFFF0LL];
                    pointer_19 = &pointer_7[value_71 & 0xFFFFFFFFFFFFFFF0LL];
                    pointer_20 = &pointer_8[value_38];
                    pointer_21 = &pointer_7[value_38];
                    value_62 = 0;
                    result = (uint64)&pointer_18[value_37];
                    pointer_9 = &pointer_19[value_37];
                    do {
                        pointer_22 = &pointer_20[value_62];
                        pointer_23 = &pointer_21[value_62];
                        value_62 += 16;
                        *(uint128 *)&pointer_23[value_37] = *(uint128 *)&pointer_22[value_37];
                    } while (value_61 != value_62);
                    if (value_71 == (value_71 & 0xFFFFFFFFFFFFFFF0LL))
                        return result;
                LABEL_118:
                    value_66 = 0;
                    do {
                        pointer_9[value_66] = AT(uint8, result, value_66);
                        ++value_66;
                    } while (value_58 != value_66);
                    return result;
                }
                value_53 = value_33 & 0xFFFFFFFE;
                value_54 = value_20 - value_70 - value_21;
                do {
                    pointer_11 = pointer_4;
                    pointer_12 = pointer_3;
                    pointer_13 = &pointer_3[value_53];
                    value_55 = value_54;
                    pointer_14 = &pointer_4[value_53];
                    value_56 = 0;
                    do {
                        *(uint16 *)&pointer_3[value_56] = *(uint16 *)&pointer_4[value_56];
                        value_56 += 2;
                    } while (value_32 != value_56);
                    result = value_71 - value_70;
                    if (value_71 <= value_70)
                        return result;
                    pointer_4 = &pointer_14[value_56];
                    pointer_3 = &pointer_13[value_56];
                    value_54 -= value_70;
                    value_71 -= value_70;
                } while (value_71 >= value_32);
                pointer_15 = &pointer_13[value_56];
                result = (uint64)&pointer_14[value_56];
                if (value_71 < 0x10 || (uint64)(pointer_12 - pointer_11) < 0x80) {
                    value_59 = value_71;
                    goto LABEL_122;
                }
                if (value_71 >= 0x80) {
                    value_63 = 0;
                    value_57 = value_71 & 0xFFFFFFFFFFFFFF80LL;
                    do {
                        pointer_24 = &pointer_14[value_63];
                        pointer_25 = &pointer_13[value_63];
                        value_63 += 128;
                        wide_8 = *(uint128 *)&pointer_24[value_56 + 16];
                        wide_10 = *(uint128 *)&pointer_24[value_56 + 48];
                        wide_9 = *(uint128 *)&pointer_24[value_56 + 32];
                        wide_12 = *(uint128 *)&pointer_24[value_56 + 80];
                        wide_11 = *(uint128 *)&pointer_24[value_56 + 64];
                        wide_14 = *(uint128 *)&pointer_24[value_56 + 112];
                        wide_13 = *(uint128 *)&pointer_24[value_56 + 96];
                        *(uint128 *)&pointer_25[value_56] = *(uint128 *)&pointer_24[value_56];
                        *(uint128 *)&pointer_25[value_56 + 16] = wide_8;
                        *(uint128 *)&pointer_25[value_56 + 32] = wide_9;
                        *(uint128 *)&pointer_25[value_56 + 48] = wide_10;
                        *(uint128 *)&pointer_25[value_56 + 64] = wide_11;
                        *(uint128 *)&pointer_25[value_56 + 80] = wide_12;
                        *(uint128 *)&pointer_25[value_56 + 96] = wide_13;
                        *(uint128 *)&pointer_25[value_56 + 112] = wide_14;
                    } while ((value_55 & 0xFFFFFFFFFFFFFF80LL) != value_63);
                    result = value_71;
                    if (value_71 == value_57)
                        return result;
                    if ((value_71 & 0x70) == 0) {
                        value_59 = value_71 & 0x7F;
                        result = (uint64)&pointer_14[(value_71 & 0xFFFFFFFFFFFFFF80LL) + value_56];
                        pointer_15 = &pointer_13[(value_71 & 0xFFFFFFFFFFFFFF80LL) + value_56];
                        goto LABEL_122;
                    }
                } else {
                    value_57 = 0;
                }
                value_64 = (value_55 & 0xFFFFFFFFFFFFFFF0LL) - value_57;
                value_59 = value_71 & 0xF;
                pointer_26 = &pointer_14[value_71 & 0xFFFFFFFFFFFFFFF0LL];
                pointer_27 = &pointer_13[value_71 & 0xFFFFFFFFFFFFFFF0LL];
                pointer_28 = &pointer_14[value_57];
                pointer_29 = &pointer_13[value_57];
                value_65 = 0;
                result = (uint64)&pointer_26[value_56];
                pointer_15 = &pointer_27[value_56];
                do {
                    pointer_30 = &pointer_28[value_65];
                    pointer_31 = &pointer_29[value_65];
                    value_65 += 16;
                    *(uint128 *)&pointer_31[value_56] = *(uint128 *)&pointer_30[value_56];
                } while (value_64 != value_65);
                if (value_71 == (value_71 & 0xFFFFFFFFFFFFFFF0LL))
                    return result;
            LABEL_122:
                value_67 = 0;
                do {
                    pointer_15[value_67] = AT(uint8, result, value_67);
                    ++value_67;
                } while (value_59 != value_67);
                return result;
            }
            value_68 = (uint32)value_19 << ((uint32)(7 - value_5) >> 1);
            value_39 = value_19;
            value_40 = value_22;
            memcpy(pointer_3, (void *)(value_21 + value_69), (uint32)value_22);
            value_41 = value_40;
            result = *(uint64 *)&arg_1;
            value_42 = value_70;
            value_43 = value_71;
            if (value_71 > value_70) {
                value_44 = value_39 * value_4;
                value_45 = value_70 + value_21;
                value_46 = value_44 - value_21 - value_68;
                do {
                    value_47 = value_43;
                    pointer_10 = (void *)(result + value_45);
                    value_48 = value_47 - value_70;
                    value_49 = value_47 - value_42;
                    if (value_48 < value_32)
                        value_41 = value_46;
                    value_32 = value_41;
                    memcpy(pointer_10, (void *)(value_69 + value_45), value_41);
                    value_42 = value_70;
                    value_46 -= value_68;
                    result = *(uint64 *)&arg_1;
                    value_41 = value_32;
                    value_43 = value_49;
                    value_45 += value_70;
                } while (value_49 > value_70);
            }
        }
    }
    return result;
}

// Spreads an interlace pass row to full width.
void png_do_read_interlace(uint32 *pointer_1, int64 arg_1, int arg_2, int arg_3) {
    uint32 value_1, value_2, value_4, value_5, value_7, value_33, value_34, value_42, value_43, value_50;
    int value_3, value_6, value_8, value_9, value_10, value_11, value_12, value_14, value_15, value_16, value_18, value_20, value_21,
        value_22;
    int value_24, value_27, value_30, value_31, value_32, value_35, value_36, value_40, value_41, value_44, value_45, value_48, value_49,
        value_51;
    int value_52, value_57, value_58;
    char value_13, value_17, value_19, value_39;
    uint64 value_23, value_28, value_55, value_60;
    int64 value_25, value_26, value_29, value_56, value_59;
    bool value_37, value_38, value_46, value_47, value_53, value_54;
    char *text_1;
    char *text_2;
    int64 *pointer_2;
    int64 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    char *text_3;
    uint32 *pointer_12;

    if (!pointer_1 || !arg_1)
        return;
    value_1 = *pointer_1;
    value_2 = *((uint8 *)pointer_1 + 19);
    value_3 = png_data_34996b0[arg_2];
    value_4 = *pointer_1 * value_3;
    value_59 = value_4;
    if (value_2 == 4) {
        value_18 = (4 * (uint8)value_1) & 4;
        if ((arg_3 & 0x10000) != 0) {
            value_39 = value_4;
            value_18 ^= 4u;
            value_22 = -4;
            value_20 = 0;
            value_21 = 4;
            value_19 = 4 * ~value_39;
        } else {
            value_19 = 4 * value_4;
            value_20 = 4;
            value_21 = 0;
            value_22 = 4;
        }
        value_40 = value_19 & 4;
        if (value_1) {
            value_41 = 1;
            pointer_7 = (uint8 *)(arg_1 + ((value_1 - 1) >> 1));
            pointer_8 = (uint8 *)(arg_1 + ((uint32)(value_59 - 1) >> 1));
            if (value_3 >= 2)
                value_41 = value_3;
            value_42 = 0;
            LOW32(value_60) = value_41;
            do {
                value_43 = *pointer_7;
                pointer_9 = pointer_7;
                value_44 = value_60;
                value_45 = (value_43 >> value_18) & 0xF;
                do {
                    *pointer_8 = *pointer_8 & (0xF0Fu >> (4 - value_40)) | (value_45 << value_40);
                    value_46 = value_40 == value_20;
                    value_40 += value_22;
                    if (value_46)
                        value_40 = value_21;
                    pointer_8 -= value_46;
                    --value_44;
                } while (value_44);
                value_47 = value_18 == value_20;
                value_18 += value_22;
                if (value_47)
                    value_18 = value_21;
                ++value_42;
                pointer_7 = &pointer_9[-value_47];
            } while (value_42 < *pointer_1);
        }
        goto LABEL_58;
    }
    if (value_2 == 2) {
        value_12 = (2 * (uint8)value_1 + 6) & 6;
        if ((arg_3 & 0x10000) != 0) {
            value_17 = 2 * value_4 + 6;
            value_14 = -2;
            value_15 = 0;
            value_16 = 6;
        } else {
            value_13 = 2 * value_4 + 6;
            value_12 ^= 6u;
            value_14 = 2;
            value_15 = 6;
            value_16 = 0;
            value_17 = ~value_13;
        }
        value_31 = value_17 & 6;
        if (value_1) {
            value_32 = 1;
            pointer_4 = (uint8 *)(arg_1 + ((value_1 - 1) >> 2));
            pointer_5 = (uint8 *)(arg_1 + ((uint32)(value_59 - 1) >> 2));
            if (value_3 >= 2)
                value_32 = value_3;
            value_33 = 0;
            LOW32(value_60) = value_32;
            do {
                value_34 = *pointer_4;
                pointer_6 = pointer_4;
                value_35 = value_60;
                value_36 = (value_34 >> value_12) & 3;
                do {
                    *pointer_5 = *pointer_5 & (0x3F3Fu >> (6 - value_31)) | (value_36 << value_31);
                    value_37 = value_31 == value_15;
                    value_31 += value_14;
                    if (value_37)
                        value_31 = value_16;
                    pointer_5 -= value_37;
                    --value_35;
                } while (value_35);
                value_38 = value_12 == value_15;
                value_12 += value_14;
                if (value_38)
                    value_12 = value_16;
                ++value_33;
                pointer_4 = &pointer_6[-value_38];
            } while (value_33 < *pointer_1);
        }
        goto LABEL_58;
    }
    pointer_12 = pointer_1;
    if (value_2 == 1) {
        value_5 = value_4 - 1;
        value_6 = ((uint8)value_1 - 1) & 7;
        if ((arg_3 & 0x10000) != 0) {
            LOW8(value_11) = value_4 - 1;
            value_8 = 7;
            value_9 = 0;
            value_10 = -1;
        } else {
            value_7 = value_4;
            value_6 ^= 7u;
            value_8 = 0;
            value_9 = 7;
            value_10 = 1;
            value_11 = -value_7;
        }
        value_48 = value_11 & 7;
        if (value_1) {
            value_49 = 1;
            pointer_10 = (uint8 *)(arg_1 + ((value_1 - 1) >> 3));
            pointer_11 = (uint8 *)(arg_1 + (value_5 >> 3));
            if (value_3 >= 2)
                value_49 = value_3;
            value_50 = 0;
            LOW32(value_60) = value_49;
            pointer_1 = pointer_12;
            do {
                value_51 = value_60;
                value_52 = (*pointer_10 >> value_6) & 1;
                do {
                    *pointer_11 = *pointer_11 & (0x7F7Fu >> (7 - value_48)) | (value_52 << value_48);
                    value_53 = value_48 == value_9;
                    value_48 += value_10;
                    if (value_53)
                        value_48 = value_8;
                    pointer_11 -= value_53;
                    --value_51;
                } while (value_51);
                value_54 = value_6 == value_9;
                value_6 += value_10;
                if (value_54)
                    value_6 = value_8;
                ++value_50;
                pointer_10 -= value_54;
            } while (value_50 < *pointer_1);
        }
    LABEL_58:
        LOW8(value_2) = *((uint8 *)pointer_1 + 19);
        value_4 = value_59;
        goto LABEL_59;
    }
    if (value_1) {
        value_23 = value_2 >> 3;
        value_24 = 1;
        value_60 = value_23;
        value_25 = -(int64)value_23;
        text_1 = (char *)(arg_1 + value_23 * (value_4 - 1));
        value_26 = arg_1 + value_23 * (value_1 - 1);
        if (value_3 >= 2)
            value_24 = value_3;
        value_27 = 0;
        text_2 = (char *)value_26;
        value_58 = value_24;
        pointer_2 = &value_56;
        do {
            value_28 = value_23;
            value_57 = value_27;
            text_3 = text_2;
            value_29 = value_25;
            pointer_3 = pointer_2;
            memcpy(pointer_2, text_2, value_28);
            value_30 = value_58;
            do {
                memcpy(text_1, pointer_3, value_60);
                text_1 += value_29;
                --value_30;
            } while (value_30);
            pointer_1 = pointer_12;
            pointer_2 = pointer_3;
            value_25 = value_29;
            text_2 = &text_3[value_29];
            value_23 = value_60;
            value_27 = value_57 + 1;
        } while (value_57 + 1 < *pointer_12);
        goto LABEL_58;
    }
LABEL_59:
    *pointer_1 = value_4;
    if ((uint8)value_2 < 8u)
        value_55 = (value_4 * (uint64)(uint8)value_2 + 7) >> 3;
    else
        value_55 = value_4 * (uint64)((uint8)value_2 >> 3);
    *((uint64 *)pointer_1 + 1) = value_55;
}

// Picks and runs the row filter reversal.
int64 png_read_filter_row(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    uint32 value_1;
    int value_2;
    int64 result;
    int64 (*png_read_filter_row_paeth_multibyte_pixel_2)();

    value_1 = arg_5 - 1;
    if (value_1 <= 3) {
        if (!AT(uint64, arg_1, 1048)) {
            value_2 = AT(uint8, arg_1, 514);
            AT(uint64, arg_1, 1048) = png_read_filter_row_sub;
            AT(uint64, arg_1, 1056) = png_read_filter_row_up;
            AT(uint64, arg_1, 1064) = png_read_filter_row_avg;
            png_read_filter_row_paeth_multibyte_pixel_2 = png_read_filter_row_paeth_multibyte_pixel;
            if (((value_2 + 7) & 0xFFFFFFF8) == 8)
                png_read_filter_row_paeth_multibyte_pixel_2 = png_read_filter_row_paeth_1byte_pixel;
            AT(uint64, arg_1, 1072) = png_read_filter_row_paeth_multibyte_pixel_2;
        }
        return (*(int64(**)(int64, int64, int64))(arg_1 + 8LL * value_1 + 1048))(arg_2, arg_3, arg_4);
    }
    return result;
}

// Inflates image data into the row buffer.
int64 png_read_IDAT_data(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 current_chunk_header, value_1, value_6;
    uint32 chunk_header, value_2;
    int64 value_3, value_4, result, value_5, value_8;
    char value_7;
    uint8 **pointer_1;
    void *png_malloc_base_2;
    char *text;
    uint128 *pointer_2;

    pointer_1 = (uint8 **)(arg_1 + 216);
    AT(uint64, arg_1, 240) = arg_2;
    AT(uint32, arg_1, 248) = 0;
    if (!arg_2)
        arg_3 = 0;
    pointer_2 = (uint128 *)(arg_1 + 1016);
    value_8 = arg_1 + 216;
    while (1) {
        LOW32(current_chunk_header) = AT(uint32, arg_1, 224);
        if ((uint32)current_chunk_header) {
            if (!arg_2)
                goto LABEL_21;
            goto LABEL_6;
        }
        current_chunk_header = AT(uint32, arg_1, 480);
        while (!(uint32)current_chunk_header) {
            png_crc_finish(arg_1, 0);
            chunk_header = png_read_chunk_header(arg_1);
            AT(uint32, arg_1, 480) = chunk_header;
            current_chunk_header = chunk_header;
            if (AT(uint32, arg_1, 432) != 1229209940)
                goto LABEL_43;
        }
        value_2 = AT(uint32, arg_1, 1032);
        value_3 = AT(uint64, arg_1, 1016);
        if (value_2 < (uint32)current_chunk_header)
            current_chunk_header = value_2;
        if (value_3) {
            if (AT(uint64, arg_1, 1024) >= current_chunk_header)
                goto LABEL_20;
            value_4 = AT(uint64, arg_1, 1016);
            *pointer_2 = 0u;
            png_free((void *)arg_1, value_4);
        }
        png_malloc_base_2 = png_malloc_base(arg_1, current_chunk_header);
        if (!png_malloc_base_2) {
            text = "insufficient memory to read chunk";
            goto LABEL_45;
        }
        value_3 = (int64)png_malloc_base_2;
        memset(png_malloc_base_2, 0, current_chunk_header);
        AT(uint64, arg_1, 1016) = value_3;
        AT(uint64, arg_1, 1024) = current_chunk_header;
    LABEL_20:
        png_read_data(arg_1);
        png_calculate_crc(arg_1, value_3, current_chunk_header);
        AT(uint32, arg_1, 480) -= current_chunk_header;
        AT(uint64, arg_1, 216) = value_3;
        pointer_1 = (uint8 **)value_8;
        AT(uint32, arg_1, 224) = current_chunk_header;
        if (!arg_2) {
        LABEL_21:
            AT(uint64, arg_1, 240) = &value_7;
            LOW32(value_1) = 1024;
            goto LABEL_22;
        }
    LABEL_6:
        value_1 = 0xFFFFFFFFLL;
        if (arg_3 < 0xFFFFFFFF)
            value_1 = arg_3;
        arg_3 -= value_1;
    LABEL_22:
        AT(uint32, arg_1, 248) = value_1;
        if (!AT(uint8, arg_1, 520) || !(uint32)current_chunk_header)
            goto LABEL_26;
        if ((**pointer_1 & 0x80u) == 0) {
            AT(uint8, arg_1, 520) = 0;
        LABEL_26:
            result = inflate(pointer_1, 0);
            goto LABEL_27;
        }
        AT(uint64, arg_1, 264) = "invalid window size (libpng)";
        result = 4294967293LL;
    LABEL_27:
        value_5 = AT(uint32, arg_1, 248);
        AT(uint32, arg_1, 248) = 0;
        value_6 = arg_3 + value_5;
        arg_3 = arg_3 - value_5 + 1024;
        if (arg_2)
            arg_3 = value_6;
        if ((uint32)result)
            break;
        if (!arg_3)
            return result;
    }
    if ((uint32)result != 1) {
        png_zstream_error(arg_1, result);
        text = *(char **)(arg_1 + 264);
        if (!arg_2)
            return png_chunk_benign_error(arg_1, text);
    LABEL_45:
        png_chunk_error(arg_1, text);
    }
    result = 0x800000008LL;
    AT(uint64, arg_1, 240) = 0;
    AT(uint64, arg_1, 196) |= 0x800000008uLL;
    if (AT(uint32, arg_1, 224) || AT(uint32, arg_1, 480))
        result = png_chunk_benign_error(arg_1, "Extra compressed data");
    if (arg_3) {
        if (arg_2)
        LABEL_43:
            png_error(arg_1, "Not enough image data");
        text = "Too much image data";
        return png_chunk_benign_error(arg_1, text);
    }
    return result;
}

// Advances to the next row or pass.
char png_read_finish_row(int64 arg_1) {
    uint32 value_1, value_2, value_3, value_4, value_5, value_6;

    value_1 = AT(uint32, arg_1, 428) + 1;
    AT(uint32, arg_1, 428) = value_1;
    if (value_1 >= AT(uint32, arg_1, 408)) {
        if (AT(uint8, arg_1, 508)) {
            AT(uint32, arg_1, 428) = 0;
            memset(*(void **)(arg_1 + 440), 0, AT(uint64, arg_1, 416) + 1LL);
            value_1 = AT(uint8, arg_1, 509);
            LOW8(value_1) = value_1 + 1;
            while (1) {
                value_2 = value_1;
                if ((uint8)value_1 > 6u)
                    break;
                value_3 = png_data_34996e1[(uint8)value_1];
                value_4 = value_3 + AT(uint32, arg_1, 400) + ~png_data_34996da[(uint8)value_1];
                value_1 = value_4 / value_3;
                AT(uint32, arg_1, 424) = value_4 / value_3;
                if ((AT(uint8, arg_1, 204) & 2) == 0) {
                    value_5 = png_data_34996d3[(uint8)value_2];
                    value_6 = value_5 + AT(uint32, arg_1, 404) + ~png_data_34996cc[(uint8)value_2];
                    AT(uint32, arg_1, 408) = value_6 / value_5;
                    value_1 = value_2 + 1;
                    if (value_6 < value_5 || value_4 < value_3)
                        continue;
                }
                AT(uint8, arg_1, 509) = value_2;
                return value_1;
            }
            AT(uint8, arg_1, 509) = value_1;
        }
        if ((AT(uint8, arg_1, 200) & 8) == 0) {
            png_read_IDAT_data(arg_1, 0, 0);
            AT(uint64, arg_1, 240) = 0;
            value_1 = AT(uint32, arg_1, 200);
            if ((value_1 & 8) == 0) {
                AT(uint8, arg_1, 196) |= 8u;
                value_1 |= 8u;
                AT(uint32, arg_1, 200) = value_1;
            }
        }
        if (AT(uint32, arg_1, 208) == 1229209940) {
            AT(uint64, arg_1, 216) = 0;
            AT(uint32, arg_1, 224) = 0;
            AT(uint32, arg_1, 208) = 0;
            LOW8(value_1) = png_crc_finish(arg_1, AT(uint32, arg_1, 480));
        }
    }
    return value_1;
}

// Allocates row buffers and prepares reading.
int64 png_read_start_row(int64 arg_1, double amount_1) {
    int value_1, value_2, value_5, value_6, value_8;
    uint32 value_3, value_4, value_7, value_10;
    char value_9;
    int64 value_11, value_14, value_15, result;
    uint64 value_12, value_13;
    void *png_calloc_2;
    void *png_malloc_2;
    char *text;

    png_init_read_transformations(arg_1);
    if (AT(uint8, arg_1, 508)) {
        value_1 = AT(uint32, arg_1, 204);
        value_2 = AT(uint32, arg_1, 400);
        value_3 = (uint32)(AT(uint32, arg_1, 404) + 7) >> 3;
        if ((value_1 & 2) != 0)
            value_3 = AT(uint32, arg_1, 404);
        AT(uint32, arg_1, 408) = value_3;
        AT(uint32, arg_1, 424) = (png_data_34996e1[AT(uint8, arg_1, 509)] + value_2 + ~png_data_34996da[AT(uint8, arg_1, 509)]) /
                                 (uint32)png_data_34996e1[AT(uint8, arg_1, 509)];
    } else {
        AT(uint32, arg_1, 408) = AT(uint32, arg_1, 404);
        value_1 = AT(uint32, arg_1, 204);
        value_2 = AT(uint32, arg_1, 400);
        AT(uint32, arg_1, 424) = value_2;
    }
    LOW8(value_4) = AT(uint8, arg_1, 514);
    if ((value_1 & 4) != 0) {
        LOW8(value_4) = 8;
        if (AT(uint8, arg_1, 512) >= 8u)
            LOW8(value_4) = AT(uint8, arg_1, 514);
    }
    value_4 = (uint8)value_4;
    if ((value_1 & 0x1000) != 0) {
        value_5 = AT(uint8, arg_1, 511);
        if (AT(uint8, arg_1, 511)) {
            if (value_5 == 2) {
                if (AT(uint16, arg_1, 504))
                    value_4 = (87384 * (uint32)(uint8)value_4) >> 16;
            } else if (value_5 == 3) {
                value_4 = 8 * (AT(uint16, arg_1, 504) != 0) + 24;
            }
        } else {
            value_6 = 8;
            if ((uint8)value_4 >= 9u)
                value_6 = (uint8)value_4;
            value_4 = value_6 << (AT(uint16, arg_1, 504) != 0);
        }
        if ((value_1 & 0x200) != 0)
            value_4 <<= AT(uint8, arg_1, 512) < 0x10u;
    } else if ((value_1 & 0x200) != 0) {
        AT(uint32, arg_1, 204) = value_1 & 0xFFFFEDFF;
    }
    value_7 = AT(uint32, arg_1, 204);
    if ((value_7 & 0x8000u) != 0) {
        if ((uint32)AT(uint8, arg_1, 511) - 2 >= 2) {
            if (AT(uint8, arg_1, 511))
                goto LABEL_29;
            value_8 = 16 * (value_4 >= 9) + 16;
        } else {
            value_8 = 32 * (value_4 >= 0x21) + 32;
        }
        value_4 = value_8;
    }
LABEL_29:
    if ((value_7 & 0x4000) != 0) {
        if ((value_7 & 0x8000u) != 0 || ((AT(uint16, arg_1, 504) != 0) & (uint8)(value_7 >> 12)) != 0 ||
            (value_9 = AT(uint8, arg_1, 511), value_9 == 4)) {
            value_4 = 32 * (value_4 >= 0x11) + 32;
        } else if (value_4 > 8) {
            value_4 = 16 * (value_9 == 6) + 48;
        } else {
            value_4 = 8 * (value_9 == 6) + 24;
        }
    }
    if ((value_7 & 0x100000) != 0) {
        value_10 = AT(uint8, arg_1, 192) * AT(uint8, arg_1, 193);
        if (value_10 <= value_4)
            value_10 = value_4;
        value_4 = value_10;
    }
    AT(uint8, arg_1, 518) = value_4;
    AT(uint8, arg_1, 519) = 0;
    value_11 = (value_2 + 7) & 0xFFFFFFF8;
    if (value_4 < 8)
        value_12 = ((uint64)value_4 * value_11) >> 3;
    else
        value_12 = (value_4 >> 3) * value_11;
    value_13 = ((value_4 + 7) >> 3) + value_12 + 49;
    if (value_13 > AT(uint64, arg_1, 1008)) {
        png_free((void *)arg_1, AT(uint64, arg_1, 920));
        png_free((void *)arg_1, AT(uint64, arg_1, 1040));
        if (AT(uint8, arg_1, 508))
            png_calloc_2 = png_calloc(arg_1, value_13);
        else
            png_calloc_2 = png_malloc(arg_1, value_13);
        AT(uint64, arg_1, 920) = png_calloc_2;
        png_malloc_2 = png_malloc(arg_1, value_13);
        AT(uint64, arg_1, 1040) = png_malloc_2;
        AT(uint64, arg_1, 448) = ((AT(uint64, arg_1, 920) + 32LL) & 0xFFFFFFFFFFFFFFF0LL) - 1;
        AT(uint64, arg_1, 440) = (((uint64)png_malloc_2 + 32) & 0xFFFFFFFFFFFFFFF0LL) - 1;
        AT(uint64, arg_1, 1008) = value_13;
    }
    value_14 = AT(uint64, arg_1, 416);
    if (value_14 == -1) {
        text = "Row has too many bytes to allocate in memory";
        goto LABEL_56;
    }
    memset(*(void **)(arg_1 + 440), 0, value_14 + 1);
    value_15 = AT(uint64, arg_1, 1016);
    if (value_15) {
        AT(uint128, arg_1, 1016) = 0u;
        png_free((void *)arg_1, value_15);
    }
    result = png_inflate_claim(arg_1, 1229209940);
    if ((uint32)result) {
        text = *(char **)(arg_1 + 264);
    LABEL_56:
        png_error(arg_1, text);
    }
    AT(uint8, arg_1, 200) |= 0x40u;
    return result;
}

// Runs zlib over a buffer for a chunk.
int64 png_inflate(int64 arg_1, int arg_2, char *text_1, uint32 *pointer_1, int64 arg_3, uint64 *pointer_2) {
    uint64 value_1, value_11;
    int value_2, value_6, value_10, value_13;
    uint32 value_3, value_4, inflate_2, value_9;
    int64 value_5, value_7, value_12, value_14;
    bool value_8;
    uint8 buffer_1[1032];
    uint32 *pointer_3;
    uint64 *pointer_4;

    if (AT(uint32, arg_1, 208) != arg_2) {
        value_4 = -2;
        AT(uint64, arg_1, 264) = "zstream unclaimed";
        return value_4;
    }
    value_1 = *pointer_2;
    value_2 = *pointer_1;
    pointer_4 = pointer_2;
    pointer_3 = pointer_1;
    AT(uint64, arg_1, 216) = text_1;
    if (arg_3) {
        AT(uint64, arg_1, 240) = arg_3;
        AT(uint32, arg_1, 224) = value_2;
        value_3 = -1;
    } else {
        AT(uint32, arg_1, 224) = value_2;
        AT(uint64, arg_1, 240) = buffer_1;
        value_3 = 1024;
    }
    value_5 = (uint32)value_1;
    if (value_1 >= value_3)
        value_5 = value_3;
    value_6 = 0;
    value_7 = value_1 - value_5;
    AT(uint32, arg_1, 248) = value_5;
    value_8 = value_7 == 0;
    if (AT(uint8, arg_1, 520) && value_2) {
        if (*text_1 >= 0) {
            AT(uint8, arg_1, 520) = 0;
            goto LABEL_12;
        }
    LABEL_29:
        value_4 = -3;
        AT(uint64, arg_1, 264) = "invalid window size (libpng)";
        if (arg_3)
            goto LABEL_23;
    } else {
    LABEL_12:
        while (1) {
            LOW8(value_6) = value_8;
            inflate_2 = inflate((uint8 **)(arg_1 + 216), 4 * value_6);
            if (inflate_2)
                break;
            value_9 = -1;
            if (!arg_3) {
                value_9 = 1024;
                AT(uint64, arg_1, 240) = buffer_1;
            }
            value_10 = AT(uint32, arg_1, 224);
            value_11 = AT(uint32, arg_1, 248) + value_7;
            value_12 = (uint32)value_11;
            if (value_11 >= value_9)
                value_12 = value_9;
            value_6 = 0;
            value_7 = value_11 - value_12;
            AT(uint32, arg_1, 248) = value_12;
            value_8 = value_7 == 0;
            if (AT(uint8, arg_1, 520) && value_10) {
                if (**(char **)(arg_1 + 216) < 0)
                    goto LABEL_29;
                AT(uint8, arg_1, 520) = 0;
            }
        }
        value_4 = inflate_2;
        if (arg_3)
            goto LABEL_23;
    }
    AT(uint64, arg_1, 240) = 0;
LABEL_23:
    value_13 = AT(uint32, arg_1, 224);
    value_14 = AT(uint32, arg_1, 248) + value_7;
    if (value_14)
        *pointer_4 -= value_14;
    if (value_13)
        *pointer_3 -= value_13;
    png_zstream_error(arg_1, value_4);
    return value_4;
}

// Reverses the Sub filter.
uint64 png_read_filter_row_sub(int64 arg_1, uint64 arg_2) {
    uint64 result, value_2, value_3, value_4, value_6, value_7, value_9;
    int64 value_1, value_5, value_8;
    Vec256 vector_1, vector_2, vector_3;
    uint8 *pointer_1;

    result = AT(uint64, arg_1, 8);
    value_1 = ((uint32)AT(uint8, arg_1, 19) + 7) >> 3;
    value_2 = result - value_1;
    if (result > value_1) {
        value_3 = arg_2 + value_1;
        if (value_2 < 0x10 || value_3 < arg_2 + value_2 && arg_2 + result > arg_2) {
            pointer_1 = (uint8 *)(arg_2 + value_1);
            value_4 = value_1;
            goto LABEL_6;
        }
        if (value_2 >= 0x80) {
            value_7 = value_1 + arg_2 + 96;
            value_8 = 0;
            value_6 = value_2 & 0xFFFFFFFFFFFFFF80LL;
            do {
                vector_1 = v256_paddb(*(Vec256 *)(arg_2 + value_8 + 32), *(Vec256 *)(value_7 + value_8 - 64));
                vector_2 = v256_paddb(*(Vec256 *)(arg_2 + value_8 + 64), *(Vec256 *)(value_7 + value_8 - 32));
                vector_3 = v256_paddb(*(Vec256 *)(arg_2 + value_8 + 96), AT(Vec256, value_7, value_8));
                *(Vec256 *)(value_1 + arg_2 + value_8) = v256_paddb(AT(Vec256, arg_2, value_8), *(Vec256 *)(value_1 + arg_2 + value_8));
                *(Vec256 *)(value_7 + value_8 - 64) = vector_1;
                *(Vec256 *)(value_7 + value_8 - 32) = vector_2;
                AT(Vec256, value_7, value_8) = vector_3;
                value_8 += 128;
            } while (value_6 != value_8);
            if (value_2 == value_6)
                return result;
            if ((value_2 & 0x70) == 0) {
                value_4 = value_6 | value_1;
                pointer_1 = (uint8 *)(value_6 + value_3);
            LABEL_6:
                value_5 = -value_1;
                result -= value_4;
                do {
                    *pointer_1 += pointer_1[value_5];
                    ++pointer_1;
                    --result;
                } while (result);
                return result;
            }
        } else {
            value_6 = 0;
        }
        value_9 = value_2 & 0xFFFFFFFFFFFFFFF0LL;
        pointer_1 = (uint8 *)(value_3 + (value_2 & 0xFFFFFFFFFFFFFFF0LL));
        value_4 = value_1 + (value_2 & 0xFFFFFFFFFFFFFFF0LL);
        do {
            AT(Vec128, value_3, value_6) = v_paddb(AT(Vec128, arg_2, value_6), AT(Vec128, value_3, value_6));
            value_6 += 16LL;
        } while (value_9 != value_6);
        if (value_2 != value_9)
            goto LABEL_6;
    }
    return result;
}

// Reverses the Up filter.
uint64 png_read_filter_row_up(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint64 result, value_1, value_2, value_3, value_6;
    int64 value_4, value_5;
    Vec256 vector_1, vector_2, vector_3;

    result = AT(uint64, arg_1, 8);
    if (result) {
        if (result < 0x10 || arg_3 + result > arg_2 && arg_2 + result > arg_3) {
            value_1 = 0;
        LABEL_6:
            value_2 = arg_3;
            value_3 = arg_2;
        LABEL_7:
            result -= value_1;
            value_4 = 0;
            do {
                AT(uint8, value_3, value_4) += AT(uint8, value_2, value_4);
                ++value_4;
            } while (result != value_4);
            return result;
        }
        if (result >= 0x80) {
            value_5 = 0;
            value_1 = result & 0xFFFFFFFFFFFFFF80LL;
            do {
                vector_1 = v256_paddb(*(Vec256 *)(arg_3 + value_5 + 32), *(Vec256 *)(arg_2 + value_5 + 32));
                vector_2 = v256_paddb(*(Vec256 *)(arg_3 + value_5 + 64), *(Vec256 *)(arg_2 + value_5 + 64));
                vector_3 = v256_paddb(*(Vec256 *)(arg_3 + value_5 + 96), *(Vec256 *)(arg_2 + value_5 + 96));
                AT(Vec256, arg_2, value_5) = v256_paddb(AT(Vec256, arg_3, value_5), AT(Vec256, arg_2, value_5));
                *(Vec256 *)(arg_2 + value_5 + 32) = vector_1;
                *(Vec256 *)(arg_2 + value_5 + 64) = vector_2;
                *(Vec256 *)(arg_2 + value_5 + 96) = vector_3;
                value_5 += 128;
            } while (value_1 != value_5);
            if (result == value_1)
                return result;
            if ((result & 0x70) == 0) {
                arg_2 += value_1;
                arg_3 += value_1;
                goto LABEL_6;
            }
        } else {
            value_1 = 0;
        }
        value_6 = value_1;
        value_1 = result & 0xFFFFFFFFFFFFFFF0LL;
        value_2 = arg_3 + (result & 0xFFFFFFFFFFFFFFF0LL);
        value_3 = arg_2 + (result & 0xFFFFFFFFFFFFFFF0LL);
        do {
            AT(Vec128, arg_2, value_6) = v_paddb(AT(Vec128, arg_3, value_6), AT(Vec128, arg_2, value_6));
            value_6 += 16LL;
        } while (value_1 != value_6);
        if (result != value_1)
            goto LABEL_7;
    }
    return result;
}

// Reverses the Average filter.
int64 png_read_filter_row_avg(int64 arg_1, Vec256 *pointer_1, Vec256 *pointer_2) {
    int value_1;
    int64 result, value_2, value_3, value_4, value_8;
    uint8 value_5;
    uint64 value_6, value_7, value_9, value_10;
    Vec256 vector_1, vector_2, vector_3;
    int128 wide_1, wide_2;
    Vec256 *pointer_3;
    Vec256 *pointer_4;
    int8 *pointer_5;
    int8 *pointer_6;

    value_1 = AT(uint8, arg_1, 19);
    result = AT(uint64, arg_1, 8);
    value_2 = (uint32)(value_1 + 7) >> 3;
    if (AT(uint8, arg_1, 19)) {
        if ((uint8)value_1 >= 0xF9u &&
            (&pointer_2->m256i_i8[value_2] <= (int8 *)pointer_1 || &pointer_1->m256i_i8[value_2] <= (int8 *)pointer_2)) {
            vector_2 = *pointer_2;
            value_3 = (uint32)value_2 & 0xFFFFFFE0;
            pointer_2 = (Vec256 *)((char *)pointer_2 + value_3);
            vector_3 = v256_psrlw(vector_2, 1);
            *(uint64 *)&wide_1 = vector_3.m256i_i64[0] & 0x7F7F7F7F7F7F7F7FLL;
            *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] & 0x7F7F7F7F7F7F7F7FLL;
            *(uint64 *)&wide_2 = vector_3.m256i_i64[2] & 0x7F7F7F7F7F7F7F7FLL;
            *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] & 0x7F7F7F7F7F7F7F7FLL;
            *(uint128 *)vector_3.m256i_i8 = wide_1;
            *(uint128 *)&vector_3.m256i_u64[2] = wide_2;
            *pointer_1 = v256_paddb(vector_3, *pointer_1);
            pointer_1 = (Vec256 *)((char *)pointer_1 + value_3);
            if (value_2 == value_3)
                goto LABEL_8;
        } else {
            value_3 = 0;
        }
        value_4 = value_2 - value_3;
        do {
            value_5 = pointer_2->m256i_i8[0];
            pointer_2 = (Vec256 *)((char *)pointer_2 + 1);
            pointer_1->m256i_i8[0] += value_5 >> 1;
            pointer_1 = (Vec256 *)((char *)pointer_1 + 1);
            --value_4;
        } while (value_4);
    }
LABEL_8:
    if (result == value_2)
        return result;
    value_6 = result - value_2;
    if ((uint64)(result - value_2) < 0x10) {
        value_7 = 0;
    LABEL_11:
        pointer_3 = pointer_1;
        pointer_4 = pointer_2;
    LABEL_12:
        pointer_5 = &pointer_3->m256i_i8[-value_2];
        result = result - value_7 - value_2;
        value_8 = 0;
        do {
            pointer_3->m256i_i8[value_8] += (pointer_4->m256i_u8[value_8] + (uint32)(uint8)pointer_5[value_8]) >> 1;
            ++value_8;
        } while (result != value_8);
        return result;
    }
    pointer_6 = &pointer_1->m256i_i8[-value_2];
    value_7 = 0;
    if (pointer_2 < (Vec256 *)&pointer_1->m256i_i8[value_6] && pointer_1 < (Vec256 *)&pointer_2->m256i_i8[value_6] ||
        (char *)pointer_1 - value_2 < &pointer_1->m256i_i8[value_6] &&
            pointer_1 < (Vec256 *)&pointer_1->m256i_i8[result - (uint32)(2 * value_2)]) {
        goto LABEL_11;
    }
    if (value_6 >= 0x20) {
        value_10 = 0;
        value_7 = value_6 & 0xFFFFFFFFFFFFFFE0LL;
        do {
            pointer_1[value_10 / 0x20] = v256_paddb(
                v256_permq(v256_packuswb(v256_psrlw(v256_paddw(v256_pmovzxbw(*(Vec128 *)&pointer_6[value_10]),
                                                               v256_pmovzxbw(*(Vec128 *)pointer_2[value_10 / 0x20].m256i_i8)),
                                                    1),
                                         v256_psrlw(v256_paddw(v256_pmovzxbw(*(Vec128 *)&pointer_6[value_10 + 16]),
                                                               v256_pmovzxbw(*(Vec128 *)&pointer_2[value_10 / 0x20].m256i_u64[2])),
                                                    1)),
                           216),
                pointer_1[value_10 / 0x20]);
            value_10 += 32LL;
        } while (value_7 != value_10);
        if (value_6 == value_7)
            return result;
        if ((value_6 & 0x10) == 0) {
            pointer_2 = (Vec256 *)((char *)pointer_2 + value_7);
            pointer_1 = (Vec256 *)((char *)pointer_1 + value_7);
            goto LABEL_11;
        }
    } else {
        value_7 = 0;
    }
    value_9 = value_7;
    value_7 = value_6 & 0xFFFFFFFFFFFFFFF0LL;
    pointer_3 = (Vec256 *)((char *)pointer_1 + (value_6 & 0xFFFFFFFFFFFFFFF0LL));
    pointer_4 = (Vec256 *)((char *)pointer_2 + (value_6 & 0xFFFFFFFFFFFFFFF0LL));
    do {
        vector_1 = v256_psrlw(
            v256_paddw(v256_pmovzxbw(*(Vec128 *)&pointer_6[value_9]), v256_pmovzxbw(*(Vec128 *)&pointer_2->m256i_i8[value_9])), 1);
        *(Vec128 *)&pointer_1->m256i_i8[value_9] =
            v_paddb(v_packuswb(*(Vec128 *)vector_1.m256i_i8, *(Vec128 *)&vector_1.m256i_u64[2]), *(Vec128 *)&pointer_1->m256i_i8[value_9]);
        value_9 += 16LL;
    } while (value_7 != value_9);
    if (value_6 != value_7)
        goto LABEL_12;
    return result;
}

// Reverses the Paeth filter for one byte pixels.
uint64 png_read_filter_row_paeth_1byte_pixel(int64 arg_1, uint8 *pointer_1, uint8 *pointer_2) {
    uint64 result;
    int value_1, value_3, value_6, value_7;
    uint8 value_2, value_4;
    uint32 value_5, value_8;
    uint8 *pointer_3;
    uint8 *pointer_4;

    result = AT(uint64, arg_1, 8);
    value_1 = *pointer_2;
    value_2 = value_1 + *pointer_1;
    *pointer_1 = value_2;
    if ((int64)result >= 2) {
        result += (uint64)pointer_1;
        pointer_3 = pointer_1 + 1;
        pointer_4 = pointer_2 + 1;
        do {
            value_3 = *pointer_4;
            value_4 = value_2;
            value_5 = value_1 - value_3;
            if (value_1 - value_3 < 0)
                value_5 = *pointer_4 - value_1;
            value_6 = value_1 - value_2;
            if (value_6 < 0)
                value_6 = value_2 - value_1;
            value_7 = *pointer_4 - value_1 + value_2 - value_1;
            value_8 = -value_7;
            if (value_7 > 0)
                value_8 = value_7;
            if (value_6 < value_5)
                value_4 = *pointer_4;
            else
                value_6 = value_5;
            if (value_8 < value_6)
                value_4 = value_1;
            ++pointer_4;
            value_1 = value_3;
            value_2 = value_4 + *pointer_3;
            *pointer_3++ = value_2;
        } while ((uint64)pointer_3 < result);
    }
    return result;
}

// Reverses the Paeth filter for wider pixels.
uint64 png_read_filter_row_paeth_multibyte_pixel(int64 arg_1, Vec256 *pointer_1, Vec256 *pointer_2) {
    Vec256 vector_1, vector_2, vector_8, vector_10, vector_11, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20,
        vector_23, vector_24;
    Vec256 vector_25, vector_26, vector_27, vector_28, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37,
        vector_38, vector_39, vector_40;
    Vec256 vector_41, vector_42, vector_44, vector_45, vector_47, vector_48, vector_49, vector_52, vector_53, vector_54, vector_55,
        vector_56, vector_57, vector_58;
    Vec256 vector_59;
    int64 value_1, value_4, value_12, value_13;
    uint64 value_2, result, value_5, value_14, value_15, value_16;
    int8 value_3;
    uint32 value_6, value_7, value_8, value_11;
    int value_9, value_10;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_9, vector_12, vector_13, vector_21, vector_22, vector_29, vector_30,
        vector_43, vector_46;
    Vec128 vector_50, vector_51;
    int128 wide_1, wide_2, wide_3, wide_4;
    int8 *pointer_3;
    Vec256 *pointer_4;
    int8 *pointer_5;
    Vec256 *pointer_6;
    int8 *pointer_7;
    Vec256 *pointer_8;
    int8 *pointer_9;
    Vec128 *pointer_10;
    Vec256 *pointer_11;
    Vec256 *pointer_12;

    value_1 = ((uint32)AT(uint8, arg_1, 19) + 7) >> 3;
    if (!AT(uint8, arg_1, 19)) {
        result = (uint64)pointer_2;
        pointer_6 = pointer_1;
        goto LABEL_13;
    }
    pointer_3 = &pointer_1->m256i_i8[1];
    pointer_4 = (Vec256 *)((char *)pointer_1 + value_1);
    pointer_5 = &pointer_1->m256i_i8[1];
    if (&pointer_1->m256i_i8[value_1] > &pointer_1->m256i_i8[1])
        pointer_5 = &pointer_1->m256i_i8[value_1];
    value_2 = pointer_5 - (int8 *)pointer_1;
    if (value_2 < 0x80)
        goto LABEL_9;
    if (pointer_4 > (Vec256 *)pointer_3)
        pointer_3 = &pointer_1->m256i_i8[value_1];
    if (&pointer_2->m256i_i8[pointer_3 - (int8 *)pointer_1] > (int8 *)pointer_1 && pointer_3 > (int8 *)pointer_2) {
    LABEL_9:
        pointer_6 = pointer_1;
        result = (uint64)pointer_2;
        do {
        LABEL_10:
            value_3 = *(uint8 *)result++;
            pointer_6->m256i_i8[0] += value_3;
            pointer_6 = (Vec256 *)((char *)pointer_6 + 1);
        } while (pointer_6 < pointer_4);
        goto LABEL_13;
    }
    value_14 = 0;
    value_15 = value_2 & 0xFFFFFFFFFFFFFF80LL;
    pointer_6 = (Vec256 *)((char *)pointer_1 + (value_2 & 0xFFFFFFFFFFFFFF80LL));
    result = (uint64)pointer_2->m256i_u64 + (value_2 & 0xFFFFFFFFFFFFFF80LL);
    do {
        vector_1 = v256_paddb(pointer_2[value_14 / 0x20], pointer_1[value_14 / 0x20]);
        vector_23 = v256_paddb(pointer_2[value_14 / 0x20 + 1], pointer_1[value_14 / 0x20 + 1]);
        vector_24 = v256_paddb(pointer_2[value_14 / 0x20 + 2], pointer_1[value_14 / 0x20 + 2]);
        vector_25 = v256_paddb(pointer_2[value_14 / 0x20 + 3], pointer_1[value_14 / 0x20 + 3]);
        pointer_1[value_14 / 0x20] = vector_1;
        pointer_1[value_14 / 0x20 + 1] = vector_23;
        pointer_1[value_14 / 0x20 + 2] = vector_24;
        pointer_1[value_14 / 0x20 + 3] = vector_25;
        value_14 += 128LL;
    } while (value_15 != value_14);
    if (value_2 != value_15)
        goto LABEL_10;
LABEL_13:
    pointer_7 = &pointer_1->m256i_i8[AT(uint64, arg_1, 8)];
    if (pointer_6 >= (Vec256 *)pointer_7)
        return result;
    value_4 = -value_1;
    value_5 = pointer_7 - (int8 *)pointer_6;
    if ((uint64)(pointer_7 - (int8 *)pointer_6) >= 0x10 &&
        (result - value_1 >= (uint64)pointer_7 || (uint64)pointer_6 >= result + value_5 - value_1) &&
        ((char *)pointer_6 - value_1 >= pointer_7 || pointer_6 >= (Vec256 *)&pointer_7[-value_1]) &&
        (result >= (uint64)pointer_7 || (uint64)pointer_6 >= result + value_5)) {
        if (value_5 < 0x20) {
            value_12 = 0;
        LABEL_33:
            vector_2 = v256_pcmpeqd(vector_1, vector_1);
            pointer_8 = (Vec256 *)((char *)pointer_6 + (value_5 & 0xFFFFFFFFFFFFFFF0LL));
            pointer_9 = (int8 *)(result + (value_5 & 0xFFFFFFFFFFFFFFF0LL));
            result += value_12;
            pointer_10 = (Vec128 *)&pointer_6->m256i_i8[value_12];
            value_13 = value_12 - (value_5 & 0xFFFFFFFFFFFFFFF0LL);
            do {
                vector_3.m128i_i64[0] = *(uint64 *)(result + value_4 + 8);
                vector_3.m128i_i64[1] = vector_3.m128i_i64[0];
                vector_4.m128i_i64[0] = *(int64 *)((char *)&pointer_10->m128i_i64[1] + value_4);
                vector_4.m128i_i64[1] = vector_4.m128i_i64[0];
                vector_5.m128i_i64[0] = AT(uint64, result, 8);
                vector_5.m128i_i64[1] = vector_5.m128i_i64[0];
                vector_6 = AT(Vec128, result, value_4);
                vector_7 = *(Vec128 *)result;
                result += 16LL;
                vector_8 = v256_pmovzxbd(vector_3);
                vector_9 = *(Vec128 *)((char *)pointer_10 + value_4);
                vector_10 = v256_pmovzxbd(vector_6);
                vector_11 =
                    v256_pabsd(v256_paddd(v256_psubd(v256_pmovzxbd(vector_5), vector_8), v256_psubd(v256_pmovzxbd(vector_4), vector_8)));
                vector_12 = v_psubb(v_pmaxub(vector_7, vector_6), v_pminub(vector_7, vector_6));
                vector_13 = v_psubb(v_pmaxub(vector_9, vector_6), v_pminub(vector_9, vector_6));
                vector_14 = v256_pmovzxbd(vector_12);
                vector_15 =
                    v256_pabsd(v256_paddd(v256_psubd(v256_pmovzxbd(vector_7), vector_10), v256_psubd(v256_pmovzxbd(vector_9), vector_10)));
                vector_16 = v256_pmovzxbd(vector_13);
                vector_17 = v256_pmovzxbd(v_pshufd(vector_12, 238));
                vector_18 = v256_pmovzxbd(v_pshufd(vector_13, 238));
                vector_19 = v256_packssdw(v256_pcmpgtd(vector_14, vector_16), v256_pcmpgtd(vector_17, vector_18));
                vector_20 = v256_packssdw(v256_pcmpeqd(vector_15, v256_pmaxud(vector_15, v256_pminud(vector_16, vector_14))),
                                          v256_pcmpeqd(vector_11, v256_pmaxud(vector_11, v256_pminud(vector_18, vector_17))));
                vector_21.m128i_i64[0] = vector_20.m256i_i64[0] ^ vector_2.m256i_i64[0];
                vector_21.m128i_i64[1] = vector_20.m256i_i64[1] ^ vector_2.m256i_i64[1];
                vector_22.m128i_i64[0] = vector_20.m256i_i64[2] ^ vector_2.m256i_i64[2];
                vector_22.m128i_i64[1] = vector_20.m256i_i64[3] ^ vector_2.m256i_i64[3];
                *pointer_10 = v_paddb(
                    v_pblendvb(v_pblendvb(vector_9, vector_7,
                                          v_pshufd(v_packsswb(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2]), 216)),
                               vector_6, v_pshufd(v_packsswb(vector_21, vector_22), 216)),
                    *pointer_10);
                ++pointer_10;
                value_13 += 16;
            } while (value_13);
            if (value_5 == (value_5 & 0xFFFFFFFFFFFFFFF0LL))
                return result;
            goto LABEL_16;
        }
        pointer_11 = pointer_6;
        pointer_12 = (Vec256 *)result;
        value_12 = value_5 & 0xFFFFFFFFFFFFFFE0LL;
        value_16 = value_5 & 0xFFFFFFFFFFFFFFE0LL;
        do {
            vector_26 = *(Vec256 *)((char *)pointer_12 + value_4);
            vector_27 = *(Vec256 *)((char *)pointer_11 + value_4);
            vector_28 = *pointer_12;
            vector_29.m128i_i64[0] = *(int64 *)((char *)&pointer_12->m256i_i64[3] + value_4);
            vector_29.m128i_i64[1] = vector_29.m128i_i64[0];
            vector_30.m128i_i64[0] = *(int64 *)((char *)&pointer_12->m256i_i64[1] + value_4);
            vector_30.m128i_i64[1] = vector_30.m128i_i64[0];
            vector_31 = v256_pmovzxbd(vector_30);
            vector_32 = v256_pmovzxbd(*(Vec128 *)&vector_26.m256i_u64[2]);
            vector_33 = v256_psubb(v256_pmaxub(vector_28, vector_26), v256_pminub(vector_28, vector_26));
            vector_34 = v256_psubb(v256_pmaxub(vector_27, vector_26), v256_pminub(vector_27, vector_26));
            vector_35 = v256_pmovzxbd(*(Vec128 *)vector_33.m256i_i8);
            vector_36 = v256_pmovzxbd(*(Vec128 *)vector_34.m256i_i8);
            vector_37 = v256_pmovzxbd(*(Vec128 *)&vector_33.m256i_u64[2]);
            vector_38 = v256_pmovzxbd(*(Vec128 *)&vector_34.m256i_u64[2]);
            vector_39 = v256_pmovzxbd(v_pshufd(*(Vec128 *)vector_33.m256i_i8, 238));
            vector_40 = v256_pmovzxbd(v_pshufd(*(Vec128 *)vector_34.m256i_i8, 238));
            vector_41 = v256_pmovzxbd(v_pshufd(*(Vec128 *)&vector_33.m256i_u64[2], 238));
            vector_42 = v256_pmovzxbd(v_pshufd(*(Vec128 *)&vector_34.m256i_u64[2], 238));
            vector_43.m128i_i64[0] = *(int64 *)((char *)&pointer_11->m256i_i64[1] + value_4);
            vector_43.m128i_i64[1] = vector_43.m128i_i64[0];
            vector_44 = v256_pmovzxbd(*(Vec128 *)vector_26.m256i_i8);
            vector_45 = v256_pblendvb(
                vector_27, *pointer_12,
                v256_permq(
                    v256_packsswb(v256_permq(v256_packssdw(v256_pcmpgtd(vector_35, vector_36), v256_pcmpgtd(vector_39, vector_40)), 216),
                                  v256_permq(v256_packssdw(v256_pcmpgtd(vector_37, vector_38), v256_pcmpgtd(vector_41, vector_42)), 216)),
                    216));
            vector_46.m128i_i64[0] = pointer_12->m256i_i64[1];
            vector_46.m128i_i64[1] = vector_46.m128i_i64[0];
            vector_47 = v256_pmovzxbd(vector_29);
            vector_48 =
                v256_pabsd(v256_paddd(v256_psubd(v256_pmovzxbd(vector_46), vector_31), v256_psubd(v256_pmovzxbd(vector_43), vector_31)));
            vector_49 = v256_pcmpeqd(vector_48, v256_pmaxud(vector_48, v256_pminud(vector_40, vector_39)));
            vector_50.m128i_i64[0] = *(int64 *)((char *)&pointer_11->m256i_i64[3] + value_4);
            vector_50.m128i_i64[1] = vector_50.m128i_i64[0];
            vector_51.m128i_i64[0] = pointer_12->m256i_i64[3];
            vector_51.m128i_i64[1] = vector_51.m128i_i64[0];
            vector_52 = v256_pabsd(v256_paddd(v256_psubd(v256_pmovzxbd(*(Vec128 *)pointer_12->m256i_i8), vector_44),
                                              v256_psubd(v256_pmovzxbd(*(Vec128 *)&pointer_11->m256i_i8[value_4]), vector_44)));
            vector_53 = v256_packssdw(v256_pcmpeqd(vector_52, v256_pmaxud(vector_52, v256_pminud(vector_36, vector_35))), vector_49);
            vector_54 = v256_pcmpeqd(vector_49, vector_49);
            vector_55 = v256_permq(vector_53, 216);
            *(uint64 *)&wide_1 = vector_55.m256i_i64[0] ^ vector_54.m256i_i64[0];
            *((uint64 *)&wide_1 + 1) = vector_55.m256i_i64[1] ^ vector_54.m256i_i64[1];
            *(uint64 *)&wide_2 = vector_55.m256i_i64[2] ^ vector_54.m256i_i64[2];
            *((uint64 *)&wide_2 + 1) = vector_55.m256i_i64[3] ^ vector_54.m256i_i64[3];
            *(uint128 *)vector_55.m256i_i8 = wide_1;
            *(uint128 *)&vector_55.m256i_u64[2] = wide_2;
            vector_56 = v256_pmovzxbd(*(Vec128 *)&vector_28.m256i_u64[2]);
            ++pointer_12;
            vector_57 =
                v256_pabsd(v256_paddd(v256_psubd(v256_pmovzxbd(vector_50), vector_47), v256_psubd(v256_pmovzxbd(vector_51), vector_47)));
            vector_58 =
                v256_pabsd(v256_paddd(v256_psubd(vector_56, vector_32),
                                      v256_psubd(v256_pmovzxbd(*(Vec128 *)((char *)&pointer_11->m256i_u64[2] + value_4)), vector_32)));
            vector_59 = v256_permq(v256_packssdw(v256_pcmpeqd(v256_pmaxud(vector_58, v256_pminud(vector_38, vector_37)), vector_58),
                                                 v256_pcmpeqd(v256_pmaxud(vector_57, v256_pminud(vector_42, vector_41)), vector_57)),
                                   216);
            *(uint64 *)&wide_3 = vector_59.m256i_i64[0] ^ vector_54.m256i_i64[0];
            *((uint64 *)&wide_3 + 1) = vector_59.m256i_i64[1] ^ vector_54.m256i_i64[1];
            *(uint64 *)&wide_4 = vector_59.m256i_i64[2] ^ vector_54.m256i_i64[2];
            *((uint64 *)&wide_4 + 1) = vector_59.m256i_i64[3] ^ vector_54.m256i_i64[3];
            *(uint128 *)vector_59.m256i_i8 = wide_3;
            *(uint128 *)&vector_59.m256i_u64[2] = wide_4;
            vector_1 = v256_paddb(v256_pblendvb(vector_45, vector_26, v256_permq(v256_packsswb(vector_55, vector_59), 216)), *pointer_11);
            *pointer_11++ = vector_1;
            value_16 -= 32LL;
        } while (value_16);
        if (value_5 == value_12)
            return result;
        if ((value_5 & 0x10) != 0)
            goto LABEL_33;
        result += value_12;
        pointer_6 = (Vec256 *)((char *)pointer_6 + value_12);
    }
    pointer_8 = pointer_6;
    pointer_9 = (int8 *)result;
    do {
    LABEL_16:
        value_6 = (uint8)*pointer_9;
        value_7 = (uint8)pointer_9[value_4];
        result = pointer_8->m256i_u8[value_4];
        ++pointer_9;
        LOW8(value_8) = value_7 - value_6;
        if ((int)(value_7 - value_6) < 0)
            LOW8(value_8) = value_6 - value_7;
        value_9 = value_7 - pointer_8->m256i_u8[value_4];
        if (value_9 < 0)
            LOW8(value_9) = pointer_8->m256i_i8[value_4] - value_7;
        value_10 = value_6 - value_7 + pointer_8->m256i_u8[value_4] - value_7;
        value_8 = (uint8)value_8;
        value_11 = -value_10;
        if (value_10 > 0)
            value_11 = value_6 - value_7 + pointer_8->m256i_u8[value_4] - value_7;
        if ((uint8)value_9 < (uint32)(uint8)value_8) {
            value_8 = (uint8)value_9;
            result = value_6;
        }
        if (value_11 < value_8)
            result = value_7;
        pointer_8->m256i_i8[0] += result;
        pointer_8 = (Vec256 *)((char *)pointer_8 + 1);
    } while (pointer_8 < (Vec256 *)pointer_7);
    return result;
}

// ============================================================================
//  Storing Values
// ============================================================================

// Stores the background colour.
int64 png_set_bKGD(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result;

    if (pointer_1 && arg_1) {
        if (arg_2) {
            AT(uint16, arg_1, 210) = AT(uint16, arg_2, 8);
            result = *(uint64 *)arg_2;
            AT(uint64, arg_1, 202) = *(uint64 *)arg_2;
            AT(uint8, arg_1, 8) |= 0x20u;
        }
    }
    return result;
}

// Stores a copy of Exif data.
int64 png_set_eXIf_1(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    uint64 value_1, value_3;
    int value_2;
    void *png_malloc_warn_2;
    void *png_malloc_warn_3;

    if (pointer_1 && arg_1 && (*((uint8 *)pointer_1 + 197) & 0x40) == 0) {
        value_1 = (uint32)arg_2;
        value_2 = arg_2;
        png_malloc_warn_2 = png_malloc_warn(pointer_1, (uint32)arg_2);
        if (png_malloc_warn_2) {
            value_3 = value_1;
            png_malloc_warn_3 = png_malloc_warn_2;
            memcpy(png_malloc_warn_2, (void *)arg_3, value_3);
            result = png_free_data(pointer_1, arg_1, 0x8000u, 0);
            AT(uint32, arg_1, 236) = value_2;
            AT(uint64, arg_1, 240) = png_malloc_warn_3;
            AT(uint8, arg_1, 301) |= 0x80u;
            AT(uint8, arg_1, 10) |= 1u;
        } else {
            LOW32(result) = png_warning(pointer_1, "Insufficient memory for eXIf chunk data");
        }
    }
    return result;
}

// Stores the histogram.
void png_set_hIST(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    char *text;
    void *png_malloc_warn_2;

    if (pointer_1 && arg_1) {
        if ((uint16)(AT(uint16, arg_1, 32) - 257) <= 0xFEFFu) {
            text = "Invalid palette size, hIST allocation skipped";
        LABEL_11:
            png_warning(pointer_1, text);
            return;
        }
        png_free_data(pointer_1, arg_1, 8u, 0);
        png_malloc_warn_2 = png_malloc_warn(pointer_1, 512);
        AT(uint64, arg_1, 256) = png_malloc_warn_2;
        if (!png_malloc_warn_2) {
            text = "Insufficient memory for hIST chunk data";
            goto LABEL_11;
        }
        value_1 = arg_1;
        if (AT(uint16, arg_1, 32)) {
            memcpy(png_malloc_warn_2, (void *)arg_2, 2 * (uint32)AT(uint16, arg_1, 32));
            value_1 = arg_1;
        }
        AT(uint8, value_1, 300) |= 8u;
        AT(uint8, value_1, 8) |= 0x40u;
    }
}

// Stores the image header values.
void png_set_IHDR(int64 arg_1, int64 arg_2, uint32 arg_3, int arg_4, uint8 arg_5, uint8 arg_6) {
    char value_1, value_2, value_3;
    uint8 value_4, value_6;
    uint64 value_5;

    if (arg_1 && arg_2) {
        *(uint32 *)arg_2 = arg_3;
        AT(uint32, arg_2, 4) = arg_4;
        AT(uint8, arg_2, 36) = arg_5;
        AT(uint8, arg_2, 37) = arg_6;
        AT(uint8, arg_2, 40) = value_6;
        png_check_IHDR(arg_1, arg_3, arg_4, arg_5, arg_6, value_6);
        value_1 = AT(uint8, arg_2, 37);
        if (value_1 == 3) {
            AT(uint8, arg_2, 41) = 1;
            value_2 = 1;
        } else {
            value_3 = value_1 & 2;
            value_2 = (value_1 & 2) + 1;
            AT(uint8, arg_2, 41) = value_2;
            if ((value_1 & 4) != 0) {
                value_2 = value_3 + 2;
                AT(uint8, arg_2, 41) = value_3 + 2;
            }
        }
        value_4 = value_2 * AT(uint8, arg_2, 36);
        AT(uint8, arg_2, 42) = value_4;
        if (value_4 < 8u)
            value_5 = (arg_3 * (uint64)value_4 + 7) >> 3;
        else
            value_5 = arg_3 * (uint64)(value_4 >> 3);
        AT(uint64, arg_2, 16) = value_5;
    }
}

// Stores the image offset.
void png_set_oFFs(int64 arg_1, int64 arg_2, int arg_3, int arg_4, char arg_5) {
    if (arg_1) {
        if (arg_2) {
            AT(uint32, arg_2, 212) = arg_3;
            AT(uint32, arg_2, 216) = arg_4;
            AT(uint8, arg_2, 220) = arg_5;
            AT(uint8, arg_2, 9) |= 1u;
        }
    }
}

// Stores the calibration data.
void png_set_pCAL(void *pointer_1, int64 arg_1, const char *text_1, int arg_2, int arg_3, uint32 arg_4, uint32 arg_5, char *s,
                  int64 arg_6) {
    int64 value_1, value_3, value_4, value_7, value_8, value_9;
    uint64 value_2, value_5, value_6, value_10, value_11;
    char value_12;
    char *text;
    char *text_2;
    void *png_malloc_warn_2;
    void *png_malloc_warn_3;
    void *png_malloc_warn_4;
    void *pointer_2;
    char *text_3;

    if (!pointer_1)
        return;
    if (!arg_1)
        return;
    if (!text_1)
        return;
    if (!s)
        return;
    value_1 = arg_6;
    if ((int)arg_5 > 0 && !arg_6)
        return;
    value_2 = strlen(text_1);
    if (arg_4 >= 4) {
        text = "Invalid pCAL equation type";
    LABEL_29:
        png_chunk_report(pointer_1, text, 1);
        return;
    }
    if (arg_5 > 0xFF) {
        text = "Invalid pCAL parameter count";
        goto LABEL_29;
    }
    value_11 = value_2;
    value_12 = arg_4;
    if (arg_5) {
        value_3 = 0;
        while (1) {
            value_4 = value_1;
            text_2 = *(char **)(value_1 + 8 * value_3);
            if (!text_2)
                break;
            value_5 = strlen(text_2);
            if (!(uint32)png_check_fp_string(text_2, value_5))
                break;
            ++value_3;
            value_1 = value_4;
            if (arg_5 == value_3)
                goto LABEL_17;
        }
        text = "Invalid format for pCAL parameter";
        goto LABEL_29;
    }
LABEL_17:
    png_malloc_warn_2 = png_malloc_warn(pointer_1, value_11 + 1);
    AT(uint64, arg_1, 264) = png_malloc_warn_2;
    if (!png_malloc_warn_2) {
        text = "Insufficient memory for pCAL purpose";
        goto LABEL_29;
    }
    memcpy(png_malloc_warn_2, text_1, value_11 + 1);
    AT(uint8, arg_1, 300) |= 0x80u;
    AT(uint32, arg_1, 272) = arg_2;
    AT(uint32, arg_1, 276) = arg_3;
    AT(uint8, arg_1, 296) = value_12;
    AT(uint8, arg_1, 297) = arg_5;
    value_6 = strlen(s) + 1;
    png_malloc_warn_3 = png_malloc_warn(pointer_1, value_6);
    AT(uint64, arg_1, 280) = png_malloc_warn_3;
    if (png_malloc_warn_3) {
        memcpy(png_malloc_warn_3, s, value_6);
        png_malloc_warn_4 = png_malloc_warn(pointer_1, 8 * arg_5 + 8);
        AT(uint64, arg_1, 288) = png_malloc_warn_4;
        if (png_malloc_warn_4) {
            memset(png_malloc_warn_4, 0, 8 * arg_5 + 8);
            if (!arg_5) {
            LABEL_26:
                AT(uint8, arg_1, 9) |= 4u;
                return;
            }
            value_7 = 1;
            value_8 = value_1;
            if ((int)arg_5 >= 2)
                value_7 = arg_5;
            value_9 = 0;
            while (1) {
                value_10 = strlen(*(char **)(value_8 + 8 * value_9)) + 1;
                *(uint64 *)(AT(uint64, arg_1, 288) + 8 * value_9) = png_malloc_warn(pointer_1, value_10);
                pointer_2 = *(void **)(AT(uint64, arg_1, 288) + 8 * value_9);
                if (!pointer_2)
                    break;
                memcpy(pointer_2, *(void **)(value_8 + 8 * value_9++), value_10);
                if (value_7 == value_9)
                    goto LABEL_26;
            }
            text_3 = "Insufficient memory for pCAL parameter";
        } else {
            text_3 = "Insufficient memory for pCAL params";
        }
    } else {
        text_3 = "Insufficient memory for pCAL units";
    }
    png_warning(pointer_1, text_3);
}

// Stores the physical scale strings.
void png_set_sCAL_s(void *pointer_1, int64 arg_1, int arg_2, uint8 *pointer_2, const char *text_1) {
    uint64 value_1, value_2, value_3, value_4, value_5, value_6;
    char value_7;
    void *png_malloc_warn_2;
    void *png_malloc_warn_3;
    char *text;

    if (pointer_1 && arg_1) {
        if ((uint32)(arg_2 - 3) <= 0xFFFFFFFD) {
            text = "Invalid sCAL unit";
        } else {
            value_7 = arg_2;
            if (pointer_2 && (value_1 = strlen(pointer_2)) != 0 && *pointer_2 != 45 &&
                (value_2 = value_1, (uint32)png_check_fp_string(pointer_2, value_1))) {
                if (text_1) {
                    value_3 = strlen(text_1);
                    if (value_3) {
                        if (*text_1 != 45) {
                            value_4 = value_3;
                            if ((uint32)png_check_fp_string(text_1, value_3)) {
                                value_5 = value_2 + 1;
                                AT(uint8, arg_1, 332) = value_7;
                                png_malloc_warn_2 = png_malloc_warn(pointer_1, value_5);
                                AT(uint64, arg_1, 336) = png_malloc_warn_2;
                                if (png_malloc_warn_2) {
                                    memcpy(png_malloc_warn_2, pointer_2, value_5);
                                    value_6 = value_4 + 1;
                                    png_malloc_warn_3 = png_malloc_warn(pointer_1, value_6);
                                    AT(uint64, arg_1, 344) = png_malloc_warn_3;
                                    if (png_malloc_warn_3) {
                                        memcpy(png_malloc_warn_3, text_1, value_6);
                                        AT(uint8, arg_1, 301) |= 1u;
                                        AT(uint8, arg_1, 9) |= 0x40u;
                                        return;
                                    }
                                    png_free(pointer_1, AT(uint64, arg_1, 336));
                                    AT(uint64, arg_1, 336) = 0;
                                }
                                png_warning(pointer_1, "Memory allocation failed while processing sCAL");
                                return;
                            }
                        }
                    }
                }
                text = "Invalid sCAL height";
            } else {
                text = "Invalid sCAL width";
            }
        }
        png_error(pointer_1, text);
    }
}

// Stores the pixel density.
void png_set_pHYs(int64 arg_1, int64 arg_2, int arg_3, int arg_4, char arg_5) {
    if (arg_1) {
        if (arg_2) {
            AT(uint32, arg_2, 224) = arg_3;
            AT(uint32, arg_2, 228) = arg_4;
            AT(uint8, arg_2, 232) = arg_5;
            AT(uint8, arg_2, 8) |= 0x80u;
        }
    }
}

// Stores the palette.
void *png_set_PLTE(void *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    void *result;
    char *text;
    void *pointer_2;

    if (pointer_1 && *(uint64 *)&arg_1) {
        value_1 = arg_3;
        if (*(uint8 *)(*(uint64 *)&arg_1 + 37LL) == 3) {
            if ((int)arg_3 < 0 || 1 << *(uint8 *)(*(uint64 *)&arg_1 + 36LL) < (int)arg_3) {
                text = "Invalid palette length";
                goto LABEL_18;
            }
        } else if ((uint32)arg_3 > 0x100) {
            LOW32(result) = png_warning(pointer_1, "Invalid palette length");
            return result;
        }
        if (!arg_2 && (uint32)arg_3 || !(uint32)arg_3 && (*((uint8 *)pointer_1 + 888) & 1) == 0) {
            text = "Invalid palette";
        LABEL_18:
            png_error(pointer_1, text);
        }
        png_free_data(pointer_1, *(int64 *)&arg_1, 0x1000u, 0);
        result = png_calloc(pointer_1, 768);
        pointer_2 = result;
        *((uint64 *)pointer_1 + 61) = result;
        if (value_1)
            result = memcpy(result, (void *)arg_2, 3LL * value_1);
        *(uint64 *)(*(uint64 *)&arg_1 + 24LL) = pointer_2;
        *(uint16 *)(*(uint64 *)&arg_1 + 32LL) = value_1;
        *(uint8 *)(*(uint64 *)&arg_1 + 301LL) |= 0x10u;
        *(uint8 *)(*(uint64 *)&arg_1 + 8LL) |= 8u;
        *((uint16 *)pointer_1 + 248) = value_1;
    }
    return result;
}

// Stores the significant bits.
int64 png_set_sBIT(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result;

    if (pointer_1 && arg_1) {
        if (arg_2) {
            AT(uint8, arg_1, 180) = AT(uint8, arg_2, 4);
            result = *(uint32 *)arg_2;
            AT(uint32, arg_1, 176) = result;
            AT(uint8, arg_1, 8) |= 2u;
        }
    }
    return result;
}

// Appends text entries.
int64 png_set_text_2(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int64 result, value_1, value_2, value_3, value_7, value_9, value_15, value_16, value_23, value_25;
    uint32 value_4, value_6;
    int value_5, value_8;
    uint64 value_10, value_11, value_12, value_13, value_14, value_17, value_18, value_19, value_20, value_21, value_22, value_24;
    char *png_realloc_array_2;
    char **pointer_1;
    char *text_1;
    char *text_2;
    char *text_3;
    void *png_malloc_base_2;
    uint64 *pointer_2;
    void *pointer_3;
    void *pointer_4;
    void *pointer_5;
    char *text_4;
    char *png_realloc_array_3;

    result = 0;
    if (!arg_3)
        return result;
    value_1 = arg_1;
    if (!arg_1)
        return result;
    value_2 = arg_2;
    if (!arg_2)
        return result;
    LOW32(value_3) = arg_4;
    if (arg_4 <= 0)
        return result;
    value_4 = AT(uint32, arg_2, 148);
    if ((int)(AT(uint32, arg_2, 152) - value_4) < arg_4) {
        if ((value_4 ^ 0x7FFFFFFF) < arg_4)
            goto LABEL_39;
        value_5 = 0x7FFFFFFF;
        value_6 = ((value_4 + arg_4) & 0xFFFFFFF8) + 8;
        value_7 = AT(uint64, arg_2, 160);
        if ((int)(value_4 + value_3) < 2147483639)
            value_5 = value_6;
        png_realloc_array_2 = png_realloc_array((void *)arg_1, value_7, value_4, value_5 - value_4, 56);
        if (!png_realloc_array_2) {
        LABEL_39:
            text_4 = "too many text chunks";
            goto LABEL_41;
        }
        value_2 = arg_2;
        png_realloc_array_3 = png_realloc_array_2;
        png_free((void *)arg_1, AT(uint64, arg_2, 160));
        AT(uint64, arg_2, 160) = png_realloc_array_3;
        AT(uint8, arg_2, 301) |= 0x40u;
        AT(uint32, arg_2, 152) = value_5;
    }
    value_3 = (uint32)value_3;
    pointer_1 = (char **)(arg_3 + 48);
    value_23 = arg_1;
    while (1) {
        text_1 = *(pointer_1 - 5);
        if (!text_1)
            goto LABEL_13;
        value_8 = *((uint32 *)pointer_1 - 12);
        if ((uint32)(value_8 - 3) > 0xFFFFFFFB)
            break;
        png_chunk_report(value_1, "text compression mode is out of range", 1);
    LABEL_13:
        pointer_1 += 7;
        if (!--value_3)
            return 0;
    }
    value_9 = AT(int, value_2, 148);
    value_25 = AT(uint64, value_2, 160);
    value_20 = strlen(text_1);
    if (value_8 <= 0) {
        value_11 = 0;
        value_24 = 0;
    } else {
        text_2 = *(pointer_1 - 1);
        if (text_2)
            value_10 = strlen(text_2);
        else
            value_10 = 0;
        value_24 = value_10;
        if (*pointer_1)
            value_11 = strlen(*pointer_1);
        else
            value_11 = 0;
    }
    text_3 = *(pointer_1 - 4);
    if (text_3 && *text_3) {
        value_12 = value_11;
        value_13 = strlen(text_3);
        value_11 = value_12;
        value_9 = AT(int, value_2, 148);
        value_14 = value_13;
    } else {
        value_14 = 0;
        value_8 = 2 * (value_8 > 0) - 1;
    }
    value_15 = 56 * value_9;
    value_16 = AT(uint64, value_2, 160);
    value_21 = value_11;
    value_22 = value_14;
    AT(uint32, value_25, value_15) = value_8;
    value_17 = value_20;
    png_malloc_base_2 = png_malloc_base(value_23, value_14 + value_11 + value_20 + value_24 + 4);
    *(uint64 *)(value_25 + value_15 + 8) = png_malloc_base_2;
    if (png_malloc_base_2) {
        memcpy(png_malloc_base_2, *(pointer_1 - 5), value_20);
        pointer_2 = (uint64 *)(value_25 + value_15 + 8);
        *(uint8 *)(*pointer_2 + value_20) = 0;
        if (*((int *)pointer_1 - 12) <= 0) {
            *(uint128 *)(value_25 + value_15 + 40) = 0u;
        } else {
            pointer_3 = (void *)(*pointer_2 + value_20 + 1);
            *(uint64 *)(value_25 + value_15 + 40) = pointer_3;
            memcpy(pointer_3, *(pointer_1 - 1), value_24);
            *(uint8 *)(*(uint64 *)(value_25 + value_15 + 40) + value_24) = 0;
            pointer_4 = (void *)(*(uint64 *)(value_25 + value_15 + 40) + value_24 + 1);
            value_17 = value_21;
            *(uint64 *)(value_25 + value_15 + 48) = pointer_4;
            memcpy(pointer_4, *pointer_1, value_21);
            pointer_2 = (uint64 *)(value_25 + value_15 + 48);
            *(uint8 *)(*pointer_2 + value_21) = 0;
        }
        value_18 = value_22;
        pointer_5 = (void *)(*pointer_2 + value_17 + 1);
        *(uint64 *)(value_25 + value_15 + 16) = pointer_5;
        if (value_22) {
            memcpy(pointer_5, *(pointer_1 - 4), value_22);
            value_18 = value_22;
            pointer_5 = *(void **)(value_25 + value_15 + 16);
            value_16 = value_25;
        }
        *((uint8 *)pointer_5 + value_18) = 0;
        value_19 = value_18;
        if (AT(int, value_25, value_15) <= 0)
            value_18 = 0;
        else
            value_19 = 0;
        *(uint64 *)(value_16 + value_15 + 24) = value_19;
        *(uint64 *)(value_16 + value_15 + 32) = value_18;
        value_2 = arg_2;
        value_1 = value_23;
        ++AT(uint32, arg_2, 148);
        goto LABEL_13;
    }
    arg_1 = value_23;
    text_4 = "text chunk: out of memory";
LABEL_41:
    png_chunk_report(arg_1, text_4, 1);
    return 1;
}

// Stores the modification time.
int64 png_set_tIME(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    if (arg_1 && arg_2 && arg_3 && (AT(uint8, arg_1, 197) & 2) == 0) {
        if ((uint8)(AT(uint8, arg_3, 2) - 13) >= 0xF4u && (uint8)(AT(uint8, arg_3, 3) - 32) >= 0xE1u && AT(uint8, arg_3, 4) <= 0x17u &&
            AT(uint8, arg_3, 5) <= 0x3Bu && AT(uint8, arg_3, 6) < 0x3Du) {
            result = *(uint64 *)arg_3;
            AT(uint64, arg_2, 168) = *(uint64 *)arg_3;
            AT(uint8, arg_2, 9) |= 2u;
        } else {
            LOW32(result) = png_warning((void *)arg_1, "Ignoring invalid time value");
        }
    }
    return result;
}

// Stores the transparency data.
uint64 png_set_tRNS(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 result;
    uint32 value_1, value_2, value_3;
    void *png_malloc_2;

    if (pointer_1 && *(uint64 *)&arg_1) {
        value_1 = arg_3;
        if (arg_2) {
            png_free_data(pointer_1, *(int64 *)&arg_1, 0x2000u, 0);
            result = value_1 - 1;
            if ((uint32)result >= 0x100) {
                png_malloc_2 = *(void **)(*(uint64 *)&arg_1 + 184LL);
            } else {
                png_malloc_2 = png_malloc(pointer_1, 256);
                *(uint64 *)(*(uint64 *)&arg_1 + 184LL) = png_malloc_2;
                result = (uint64)memcpy(png_malloc_2, (void *)arg_2, value_1);
                *(uint8 *)(*(uint64 *)&arg_1 + 301LL) |= 0x20u;
                *(uint8 *)(*(uint64 *)&arg_1 + 8LL) |= 0x10u;
            }
            *((uint64 *)pointer_1 + 80) = png_malloc_2;
        }
        if (arg_4) {
            value_2 = *(uint8 *)(*(uint64 *)&arg_1 + 36LL);
            if (value_2 <= 0xF) {
                value_3 = ~(-1 << value_2);
                if (*(uint8 *)(*(uint64 *)&arg_1 + 37LL) == 2) {
                    if (AT(uint16, arg_4, 2) <= value_3 && AT(uint16, arg_4, 4) <= value_3 && AT(uint16, arg_4, 6) <= value_3)
                        goto LABEL_20;
                } else if (*(uint8 *)(*(uint64 *)&arg_1 + 37LL) || AT(uint16, arg_4, 8) <= value_3) {
                    goto LABEL_20;
                }
                png_warning(pointer_1, "tRNS chunk has out-of-range samples for bit_depth");
            }
        LABEL_20:
            *(uint16 *)(*(uint64 *)&arg_1 + 200LL) = AT(uint16, arg_4, 8);
            result = *(uint64 *)arg_4;
            *(uint64 *)(*(uint64 *)&arg_1 + 192LL) = *(uint64 *)arg_4;
            *(uint16 *)(*(uint64 *)&arg_1 + 34LL) = (value_1 == 0) + (uint16)value_1;
            goto LABEL_21;
        }
        *(uint16 *)(*(uint64 *)&arg_1 + 34LL) = value_1;
        if (value_1) {
        LABEL_21:
            *(uint8 *)(*(uint64 *)&arg_1 + 301LL) |= 0x20u;
            *(uint8 *)(*(uint64 *)&arg_1 + 8LL) |= 0x10u;
        }
    }
    return result;
}

// Appends suggested palettes.
void *png_set_sPLT(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int value_1;
    int64 value_2, value_4;
    uint64 value_3;
    void *result;
    char *png_realloc_array_2;
    char *png_realloc_array_3;
    char *text_1;
    void *pointer_1;
    char *text_2;
    char *text_3;
    void *png_malloc_array_2;
    char *text;

    if (arg_3) {
        if (arg_1) {
            if (arg_2) {
                value_1 = arg_4;
                if (arg_4 > 0) {
                    value_2 = arg_3;
                    png_realloc_array_2 =
                        png_realloc_array((void *)arg_1, AT(uint64, arg_2, 320), AT(uint32, arg_2, 328), (uint32)arg_4, 32);
                    if (!png_realloc_array_2) {
                        text = "too many sPLT chunks";
                        return (void *)png_chunk_report(arg_1, text, 1);
                    }
                    png_realloc_array_3 = png_realloc_array_2;
                    png_free((void *)arg_1, AT(uint64, arg_2, 320));
                    AT(uint64, arg_2, 320) = png_realloc_array_3;
                    AT(uint8, arg_2, 300) |= 0x20u;
                    text_1 = &png_realloc_array_3[32 * AT(int, arg_2, 328)];
                    pointer_1 = (void *)arg_1;
                    while (1) {
                        while (1) {
                            text_2 = *(char **)value_2;
                            text_3 = text_1;
                            if (*(uint64 *)value_2) {
                                if (AT(uint64, value_2, 16))
                                    break;
                            }
                            result = (void *)png_app_error(pointer_1, "png_set_sPLT: invalid sPLT");
                            text_1 = text_3;
                            if (!--value_1)
                                return result;
                        }
                        text_1[8] = AT(uint8, value_2, 8);
                        value_3 = strlen(text_2) + 1;
                        result = png_malloc_base(pointer_1, value_3);
                        *(uint64 *)text_3 = result;
                        if (!result)
                            break;
                        memcpy(result, *(void **)value_2, value_3);
                        png_malloc_array_2 = png_malloc_array(pointer_1, AT(uint32, value_2, 24), 0xAu);
                        *((uint64 *)text_3 + 2) = png_malloc_array_2;
                        if (!png_malloc_array_2) {
                            png_free(pointer_1, *(uint64 *)text_3);
                            *(uint64 *)text_3 = 0;
                            break;
                        }
                        value_4 = AT(uint32, value_2, 24);
                        *((uint32 *)text_3 + 6) = value_4;
                        result = memcpy(png_malloc_array_2, *(void **)(value_2 + 16), 10 * value_4);
                        value_2 += 32;
                        text_1 = text_3 + 32;
                        AT(uint8, arg_2, 9) |= 0x20u;
                        ++AT(uint32, arg_2, 328);
                        if (!--value_1)
                            return result;
                    }
                    if (value_1 > 0) {
                        text = "sPLT out of memory";
                        arg_1 = (int64)pointer_1;
                        return (void *)png_chunk_report(arg_1, text, 1);
                    }
                }
            }
        }
    }
    return result;
}

// Appends unknown chunks.
// clang-format off
int64  png_set_unknown_chunks(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4)
{
  __int64 _EAX;
  __int64 _EDX;
  int64 result, value_2, value_3, value_4, value_6, value_7;
  int value_1, value_5;
  uint64 value_8;
  char *png_realloc_array_2;
  char *png_realloc_array_3;
  char *text_1;
  void *png_malloc_base_2;

  if ( arg_3 )
  {
    if ( arg_1 )
    {
      if ( arg_2 )
      {
        value_1 = arg_4;
        if ( arg_4 > 0 )
        {
          value_2 = arg_3;
          png_realloc_array_2 = png_realloc_array((void *)arg_1, AT(uint64, arg_2, 304), AT(uint32, arg_2, 312), (uint32)arg_4, 32);
          if ( png_realloc_array_2 )
          {
            png_realloc_array_3 = png_realloc_array_2;
            png_free((void *)arg_1, AT(uint64, arg_2, 304));
            AT(uint64, arg_2, 304) = png_realloc_array_3;
            AT(uint8, arg_2, 301) |= 2u;
            text_1 = &png_realloc_array_3[32 * AT(int, arg_2, 312)];
            value_3 = arg_2;
            value_4 = arg_1;
            while ( 1 )
            {
              text_1[4] = AT(uint8, value_2, 4);
              *(uint32 *)text_1 = *(uint32 *)value_2;
              text_1[4] = 0;
              _EAX = AT(uint8, value_2, 24) & 0xB;
              if ( (AT(uint8, value_2, 24) & 0xB) == 0 )
              {
                if ( AT(char, value_4, 197) < 0
                  || (png_app_warning(value_4, "png_set_unknown_chunks now expects a valid location"), (_EAX = AT(uint32, value_4, 196) & 0xB) == 0) )
                {
                  png_error(value_4, "invalid location in png_set_unknown_chunks");
                }
              }
              do
              {
                __asm { blsi    edx, eax }
                value_5 = _EAX;
                _EAX ^= _EDX;
              }
              while ( value_5 != _EDX );
              text_1[24] = value_5;
              value_6 = AT(uint64, value_2, 16);
              if ( value_6 )
              {
                png_malloc_base_2 = png_malloc_base(value_4, value_6);
                *((uint64 *)text_1 + 1) = png_malloc_base_2;
                if ( !png_malloc_base_2 )
                {
                  png_chunk_report(value_4, "unknown chunk: out of memory", 1);
                  goto LABEL_9;
                }
                value_7 = value_3;
                value_8 = AT(uint64, value_2, 16);
                memcpy(png_malloc_base_2, *(void **)(value_2 + 8), value_8);
                *((uint64 *)text_1 + 2) = value_8;
                value_3 = value_7;
                value_4 = arg_1;
              }
              else
              {
                AT(uint128, text_1, 8) = 0u;
              }
              ++AT(uint32, value_3, 312);
              text_1 += 32;
LABEL_9:
              result = (uint32)(value_1 - 1);
              value_2 += 32;
              if ( value_1-- <= 1 )
                return result;
            }
          }
          return png_chunk_report(arg_1, "too many unknown chunks", 1);
        }
      }
    }
  }
  return result;
}
// clang-format on

// Sets which unknown chunks to keep.
int64 png_set_keep_unknown_chunks(void *pointer_1, int arg_1, int64 text, int64 arg_2) {
    int64 result, value_2, value_4, value_5, value_6, value_8, value_9, value_10, text_3;
    int value_1, value_3, value_7;
    char *text_2;
    void *png_malloc_2;

    if (!pointer_1)
        return result;
    if ((uint32)arg_1 >= 4) {
        text_2 = "png_set_keep_unknown_chunks: invalid keep";
        return png_app_error(pointer_1, text_2);
    }
    value_1 = arg_2;
    if ((int)arg_2 <= 0) {
        *((uint32 *)pointer_1 + 214) = arg_1;
        if (!(uint32)arg_2)
            return result;
        value_1 = 18;
        text = "bKGD";
    } else if (!text) {
        text_2 = "png_set_keep_unknown_chunks: no chunk list";
        return png_app_error(pointer_1, text_2);
    }
    value_2 = *((uint64 *)pointer_1 + 108);
    value_3 = 0;
    if (value_2)
        value_3 = *((uint32 *)pointer_1 + 215);
    if ((uint32)(value_3 + value_1) >= 0x33333334) {
        text_2 = "png_set_keep_unknown_chunks: too many chunks";
        return png_app_error(pointer_1, text_2);
    }
    if (arg_1) {
        text_3 = text;
        png_malloc_2 = png_malloc(pointer_1, (uint32)(5 * (value_3 + value_1)));
        value_2 = (int64)png_malloc_2;
        if (value_3)
            memcpy(png_malloc_2, *((void **)pointer_1 + 108), (uint32)(5 * value_3));
        text = text_3;
    } else if (!value_3) {
        goto LABEL_40;
    }
    if (!value_2) {
    LABEL_40:
        value_2 = 0;
        result = 0;
    LABEL_41:
        value_10 = value_2;
        value_2 = *((uint64 *)pointer_1 + 108);
        goto LABEL_42;
    }
    value_4 = 0;
    do {
        value_5 = (uint32)(5 * value_4);
        value_6 = value_2;
        if (value_3) {
            value_7 = value_3;
            value_6 = value_2;
            while (*(uint32 *)value_6 != AT(uint32, text, value_5)) {
                value_6 += 5;
                if (!--value_7)
                    goto LABEL_21;
            }
        } else {
        LABEL_21:
            if (!arg_1)
                goto LABEL_24;
            ++value_3;
            *(uint32 *)value_6 = AT(uint32, text, value_5);
        }
        AT(uint8, value_6, 4) = arg_1;
    LABEL_24:
        ++value_4;
    } while (value_4 != value_1);
    if (value_3) {
        result = 0;
        value_8 = value_2;
        value_9 = value_2;
        do {
            if (AT(uint8, value_9, 4)) {
                if (value_9 != value_8) {
                    AT(uint8, value_8, 4) = AT(uint8, value_9, 4);
                    *(uint32 *)value_8 = *(uint32 *)value_9;
                }
                value_8 += 5;
                result = (uint32)(result + 1);
            }
            value_9 += 5;
            --value_3;
        } while (value_3);
        if ((uint32)result)
            goto LABEL_41;
    }
    if (*((uint64 *)pointer_1 + 108) != value_2) {
        png_free(pointer_1, value_2);
        goto LABEL_40;
    }
    value_10 = 0;
    result = 0;
LABEL_42:
    *((uint32 *)pointer_1 + 215) = result;
    if (value_2 != value_10) {
        if (value_2)
            png_free(pointer_1, value_2);
        *((uint64 *)pointer_1 + 108) = value_10;
    }
    return result;
}

// ============================================================================
//  Options And Cleanup
// ============================================================================

// Allows or forbids tolerable errors.
int64 png_set_benign_errors(int64 arg_1, int arg_2) {
    int64 result;
    int value_1;

    result = AT(uint32, arg_1, 200) & 0xFF8FFFFF;
    value_1 = 7340032;
    if (!arg_2)
        value_1 = 0;
    AT(uint32, arg_1, 200) = result | value_1;
    return result;
}

// Requests blue first channel order.
void png_set_bgr(int64 arg_1) {
    if (arg_1)
        AT(uint8, arg_1, 204) |= 1u;
}

// Requests byte swapped 16 bit values.
void png_set_swap(int64 arg_1) {
    if (arg_1) {
        if (AT(uint8, arg_1, 512) == 16)
            AT(uint8, arg_1, 204) |= 0x10u;
    }
}

// Requests one byte per low depth pixel.
void png_set_packing(uint8 *pointer_1) {
    if (pointer_1) {
        if (pointer_1[512] <= 7u) {
            pointer_1[204] |= 4u;
            pointer_1[513] = 8;
        }
    }
}

// Turns on interlace handling and returns the pass count.
int64 png_set_interlace_handling(int64 arg_1) {
    int64 result;

    result = 1;
    if (arg_1) {
        if (AT(uint8, arg_1, 508)) {
            AT(uint8, arg_1, 204) |= 2u;
            return 7;
        }
    }
    return result;
}

// Requests an added filler channel.
int64 png_set_filler(int64 arg_1, int16 arg_2, int arg_3) {
    int64 result;
    int value_1;
    uint32 value_2;
    char *text;

    if (arg_1) {
        if (AT(char, arg_1, 197) >= 0) {
            if (AT(uint8, arg_1, 511)) {
                if (AT(uint8, arg_1, 511) == 2) {
                    AT(uint8, arg_1, 516) = 4;
                LABEL_7:
                    AT(uint8, arg_1, 205) |= 0x80u;
                    value_1 = AT(uint32, arg_1, 200);
                    if (arg_3 == 1)
                        value_2 = value_1 | 0x80;
                    else
                        value_2 = value_1 & 0xFFFFFF7F;
                    AT(uint32, arg_1, 200) = value_2;
                    goto LABEL_16;
                }
                text = "png_set_filler: inappropriate color type";
            } else {
                if (AT(uint8, arg_1, 512) >= 8u) {
                    AT(uint8, arg_1, 516) = 2;
                    goto LABEL_7;
                }
                text = "png_set_filler is invalid for low bit depth gray output";
            }
            png_app_error(arg_1, text);
        LABEL_16:
            result = AT(uint32, arg_1, 204);
            if ((result & 0x8000u) != 0LL) {
                result = (uint32)result | 0x1000000;
                AT(uint32, arg_1, 204) = result;
            }
            return result;
        }
        AT(uint16, arg_1, 522) = arg_2;
        goto LABEL_7;
    }
    return result;
}

// Requests alpha before the colours.
void png_set_swap_alpha(int64 arg_1) {
    if (arg_1)
        AT(uint8, arg_1, 206) |= 2u;
}

// Inverts gray values in a row. Careful: this C does not know where the original gets xmm4, ymm0, ymm2 from; the
// ELF uses the exact code.
uint64 png_do_invert(void *pointer_1, int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_8, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19,
        vector_20, vector_21;
    Vec128 vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30;
    Vec256 vector_5, vector_6, vector_7, vector_9, vector_10, vector_11, vector_12;
    uint64 result, value_1, value_3, value_4, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_17, value_20,
        value_25;
    uint64 value_26, value_29, value_31, value_32;
    int64 value_2, value_5, value_7, value_14, value_15, value_16, value_18, value_19, value_21, value_22, value_23, value_24, value_27,
        value_28;
    int64 value_30;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_4);
    memset_zero(vector_5);
    memset_zero(vector_6);
    result = *((uint8 *)pointer_1 + 16);
    if ((uint32)result == 4) {
        result = *((uint8 *)pointer_1 + 17);
        if ((uint32)result != 16) {
            if ((uint32)result != 8)
                return result;
            result = *((uint64 *)pointer_1 + 1);
            if (!result)
                return result;
            if (result < 0x21) {
                value_3 = 0;
                goto LABEL_42;
            }
            value_8 = (result - 1) >> 1;
            value_9 = value_8 + 1;
            if (result >= 0x41) {
                vector_9.m256i_i64[0] = 0xE0C0A0806040200LL;
                vector_9.m256i_i64[1] = 0xE0C0A0806040200LL;
                vector_9.m256i_i64[2] = 0xE0C0A0806040200LL;
                vector_9.m256i_i64[3] = 0xE0C0A0806040200LL;
                vector_10.m256i_i64[0] = 0xE0C0A0806040200LL;
                vector_10.m256i_i64[1] = 0xE0C0A0806040200LL;
                vector_10.m256i_i64[2] = 0xE0C0A0806040200LL;
                vector_10.m256i_i64[3] = 0xE0C0A0806040200LL;
                vector_2 = *(Vec128 *)vector_10.m256i_i8;
                value_14 = 32;
                value_15 = -1;
                vector_11 = v256_pcmpeqd(vector_6, vector_6);
                if ((value_9 & 0x1F) != 0)
                    value_14 = value_9 & 0x1F;
                value_10 = value_9 - value_14;
                do {
                    vector_12 = v256_permq(v256_pblendd(v256_pshufb(*(Vec256 *)(arg_1 + 2 * value_15 + 2), vector_10),
                                                        v256_pshufb(*(Vec256 *)(arg_1 + 2 * value_15 + 34), vector_9), 204),
                                           216);
                    *(uint8 *)(arg_1 + 2 * value_15 + 2) = vector_12.m256i_i8[0] ^ vector_11.m256i_i8[0];
                    *(uint8 *)(arg_1 + 2 * value_15 + 4) = (uint16)(vector_12.m256i_i16[0] ^ vector_11.m256i_i16[0]) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 6) = (uint32)(vector_12.m256i_i32[0] ^ vector_11.m256i_i32[0]) >> 16;
                    *(uint8 *)(arg_1 + 2 * value_15 + 8) = (uint32)(vector_12.m256i_i32[0] ^ vector_11.m256i_i32[0]) >> 24;
                    *(uint8 *)(arg_1 + 2 * value_15 + 10) = (uint64)(vector_12.m256i_i64[0] ^ vector_11.m256i_i64[0]) >> 32;
                    *(uint8 *)(arg_1 + 2 * value_15 + 12) = (uint16)((uint64)(vector_12.m256i_i64[0] ^ vector_11.m256i_i64[0]) >> 32) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 14) = (uint64)(vector_12.m256i_i64[0] ^ vector_11.m256i_i64[0]) >> 48;
                    *(uint8 *)(arg_1 + 2 * value_15 + 16) = (uint64)(vector_12.m256i_i64[0] ^ vector_11.m256i_i64[0]) >> 56;
                    *(uint8 *)(arg_1 + 2 * value_15 + 18) = vector_12.m256i_i8[8] ^ vector_11.m256i_i8[8];
                    *(uint8 *)(arg_1 + 2 * value_15 + 20) = (uint16)(vector_12.m256i_i16[4] ^ vector_11.m256i_i16[4]) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 22) = (uint32)(vector_12.m256i_i32[2] ^ vector_11.m256i_i32[2]) >> 16;
                    *(uint8 *)(arg_1 + 2 * value_15 + 24) = (uint32)(vector_12.m256i_i32[2] ^ vector_11.m256i_i32[2]) >> 24;
                    *(uint8 *)(arg_1 + 2 * value_15 + 26) = (uint64)(vector_12.m256i_i64[1] ^ vector_11.m256i_i64[1]) >> 32;
                    *(uint8 *)(arg_1 + 2 * value_15 + 28) = (uint16)((uint64)(vector_12.m256i_i64[1] ^ vector_11.m256i_i64[1]) >> 32) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 30) = (uint64)(vector_12.m256i_i64[1] ^ vector_11.m256i_i64[1]) >> 48;
                    *(uint8 *)(arg_1 + 2 * value_15 + 32) = (uint64)(vector_12.m256i_i64[1] ^ vector_11.m256i_i64[1]) >> 56;
                    *(uint8 *)(arg_1 + 2 * value_15 + 34) = vector_12.m256i_i8[16] ^ vector_11.m256i_i8[16];
                    *(uint8 *)(arg_1 + 2 * value_15 + 36) = (uint16)(vector_12.m256i_i16[8] ^ vector_11.m256i_i16[8]) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 38) = (uint32)(vector_12.m256i_i32[4] ^ vector_11.m256i_i32[4]) >> 16;
                    *(uint8 *)(arg_1 + 2 * value_15 + 40) = (uint32)(vector_12.m256i_i32[4] ^ vector_11.m256i_i32[4]) >> 24;
                    *(uint8 *)(arg_1 + 2 * value_15 + 42) = (uint64)(vector_12.m256i_i64[2] ^ vector_11.m256i_i64[2]) >> 32;
                    *(uint8 *)(arg_1 + 2 * value_15 + 44) = (uint16)((uint64)(vector_12.m256i_i64[2] ^ vector_11.m256i_i64[2]) >> 32) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 46) = (uint64)(vector_12.m256i_i64[2] ^ vector_11.m256i_i64[2]) >> 48;
                    *(uint8 *)(arg_1 + 2 * value_15 + 48) = (uint64)(vector_12.m256i_i64[2] ^ vector_11.m256i_i64[2]) >> 56;
                    *(uint8 *)(arg_1 + 2 * value_15 + 50) = vector_12.m256i_i8[24] ^ vector_11.m256i_i8[24];
                    *(uint8 *)(arg_1 + 2 * value_15 + 52) = (uint16)(vector_12.m256i_i16[12] ^ vector_11.m256i_i16[12]) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 54) = (uint32)(vector_12.m256i_i32[6] ^ vector_11.m256i_i32[6]) >> 16;
                    *(uint8 *)(arg_1 + 2 * value_15 + 56) = (uint32)(vector_12.m256i_i32[6] ^ vector_11.m256i_i32[6]) >> 24;
                    *(uint8 *)(arg_1 + 2 * value_15 + 58) = (uint64)(vector_12.m256i_i64[3] ^ vector_11.m256i_i64[3]) >> 32;
                    *(uint8 *)(arg_1 + 2 * value_15 + 60) = (uint16)((uint64)(vector_12.m256i_i64[3] ^ vector_11.m256i_i64[3]) >> 32) >> 8;
                    *(uint8 *)(arg_1 + 2 * value_15 + 62) = (uint64)(vector_12.m256i_i64[3] ^ vector_11.m256i_i64[3]) >> 48;
                    *(uint8 *)(arg_1 + 2 * value_15 + 64) = (uint64)(vector_12.m256i_i64[3] ^ vector_11.m256i_i64[3]) >> 56;
                    value_15 += 32;
                } while (value_8 - value_14 != value_15);
                if ((uint32)value_14 < 0x11) {
                    arg_1 += 2 * value_10;
                    value_3 = 2 * value_10;
                    do {
                    LABEL_42:
                        *(uint8 *)arg_1 = ~*(uint8 *)arg_1;
                        arg_1 += 2;
                        value_3 += 2LL;
                    } while (value_3 < result);
                    return result;
                }
            } else {
                value_10 = 0;
            }
            vector_13 = v_pbroadcastw((Vec128)0xFFu);
            value_16 = 16;
            vector_14 = v_pcmpeqd(vector_2, vector_2);
            if ((value_9 & 0xF) != 0)
                value_16 = value_9 & 0xF;
            value_17 = value_9 - value_16;
            value_18 = arg_1 + 2 * value_17;
            value_3 = 2 * value_17;
            value_19 = arg_1 + 2 * value_10 + 30;
            value_20 = value_8 - value_16 - value_10;
            value_21 = -1;
            do {
                vector_15 = v_packuswb((Vec128)(*(uint128 *)&vector_13 & *(uint128 *)(value_19 + 2 * value_21 - 28)),
                                       (Vec128)(*(uint128 *)&vector_13 & *(uint128 *)(value_19 + 2 * value_21 - 12)));
                *(uint8 *)(value_19 + 2 * value_21 - 28) = vector_15.m128i_i8[0] ^ vector_14.m128i_i8[0];
                *(uint8 *)(value_19 + 2 * value_21 - 26) = (uint16)(vector_15.m128i_i16[0] ^ vector_14.m128i_i16[0]) >> 8;
                *(uint8 *)(value_19 + 2 * value_21 - 24) = (uint32)(vector_15.m128i_i32[0] ^ vector_14.m128i_i32[0]) >> 16;
                *(uint8 *)(value_19 + 2 * value_21 - 22) = (uint32)(vector_15.m128i_i32[0] ^ vector_14.m128i_i32[0]) >> 24;
                *(uint8 *)(value_19 + 2 * value_21 - 20) = (uint64)(vector_15.m128i_i64[0] ^ vector_14.m128i_i64[0]) >> 32;
                *(uint8 *)(value_19 + 2 * value_21 - 18) = (uint16)((uint64)(vector_15.m128i_i64[0] ^ vector_14.m128i_i64[0]) >> 32) >> 8;
                *(uint8 *)(value_19 + 2 * value_21 - 16) = (uint64)(vector_15.m128i_i64[0] ^ vector_14.m128i_i64[0]) >> 48;
                *(uint8 *)(value_19 + 2 * value_21 - 14) = (uint64)(vector_15.m128i_i64[0] ^ vector_14.m128i_i64[0]) >> 56;
                *(uint8 *)(value_19 + 2 * value_21 - 12) = vector_15.m128i_i8[8] ^ vector_14.m128i_i8[8];
                *(uint8 *)(value_19 + 2 * value_21 - 10) = (uint16)(vector_15.m128i_i16[4] ^ vector_14.m128i_i16[4]) >> 8;
                *(uint8 *)(value_19 + 2 * value_21 - 8) = (uint32)(vector_15.m128i_i32[2] ^ vector_14.m128i_i32[2]) >> 16;
                *(uint8 *)(value_19 + 2 * value_21 - 6) = (uint32)(vector_15.m128i_i32[2] ^ vector_14.m128i_i32[2]) >> 24;
                *(uint8 *)(value_19 + 2 * value_21 - 4) = (uint64)(vector_15.m128i_i64[1] ^ vector_14.m128i_i64[1]) >> 32;
                *(uint8 *)(value_19 + 2 * value_21 - 2) = (uint16)((uint64)(vector_15.m128i_i64[1] ^ vector_14.m128i_i64[1]) >> 32) >> 8;
                *(uint8 *)(value_19 + 2 * value_21) = (uint64)(vector_15.m128i_i64[1] ^ vector_14.m128i_i64[1]) >> 48;
                *(uint8 *)(value_19 + 2 * value_21 + 2) = (uint64)(vector_15.m128i_i64[1] ^ vector_14.m128i_i64[1]) >> 56;
                value_21 += 16;
            } while (value_20 != value_21);
            arg_1 = value_18;
            goto LABEL_42;
        }
        result = *((uint64 *)pointer_1 + 1);
        if (!result)
            return result;
        if (result < 0x21) {
            value_4 = 0;
            goto LABEL_55;
        }
        value_11 = (result - 1) >> 2;
        value_12 = value_11 + 1;
        if (result >= 0x41) {
            vector_16.m128i_i32[0] = 201851904;
            vector_16.m128i_i32[1] = 201851904;
            vector_16.m128i_i32[2] = 201851904;
            vector_16.m128i_i32[3] = 201851904;
            vector_17.m128i_i32[0] = 201851904;
            vector_17.m128i_i32[1] = 201851904;
            vector_17.m128i_i32[2] = 201851904;
            vector_17.m128i_i32[3] = 201851904;
            vector_3.m128i_i32[0] = 218694913;
            vector_3.m128i_i32[1] = 218694913;
            vector_3.m128i_i32[2] = 218694913;
            vector_3.m128i_i32[3] = 218694913;
            vector_18.m128i_i32[0] = 218694913;
            vector_18.m128i_i32[1] = 218694913;
            vector_18.m128i_i32[2] = 218694913;
            vector_18.m128i_i32[3] = 218694913;
            value_22 = 16;
            value_23 = -1;
            vector_19 = v_pcmpeqd(vector_4, vector_4);
            if ((value_12 & 0xF) != 0)
                value_22 = value_12 & 0xF;
            value_13 = value_12 - value_22;
            do {
                vector_20 = *(Vec128 *)(arg_1 + 4 * value_23 + 36);
                vector_21 = *(Vec128 *)(arg_1 + 4 * value_23 + 52);
                vector_22 = *(Vec128 *)(arg_1 + 4 * value_23 + 4);
                vector_23 = *(Vec128 *)(arg_1 + 4 * value_23 + 20);
                vector_24 = v_pshufb(vector_22, vector_17);
                vector_25 = v_pblendd(v_punpckldq(v_pshufb(vector_22, vector_18), v_pshufb(vector_23, vector_18)),
                                      v_punpckldq(v_pshufb(vector_20, vector_3), v_pshufb(vector_21, vector_3)), 12);
                vector_26 = v_pblendd(v_punpckldq(vector_24, v_pshufb(vector_23, vector_17)),
                                      v_punpckldq(v_pshufb(vector_20, vector_16), v_pshufb(vector_21, vector_16)), 12);
                *(uint8 *)(arg_1 + 4 * value_23 + 4) = vector_26.m128i_i8[0] ^ vector_19.m128i_i8[0];
                *(uint8 *)(arg_1 + 4 * value_23 + 8) = (uint16)(vector_26.m128i_i16[0] ^ vector_19.m128i_i16[0]) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 12) = (uint32)(vector_26.m128i_i32[0] ^ vector_19.m128i_i32[0]) >> 16;
                *(uint8 *)(arg_1 + 4 * value_23 + 16) = (uint32)(vector_26.m128i_i32[0] ^ vector_19.m128i_i32[0]) >> 24;
                *(uint8 *)(arg_1 + 4 * value_23 + 20) = (uint64)(vector_26.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 32;
                *(uint8 *)(arg_1 + 4 * value_23 + 24) = (uint16)((uint64)(vector_26.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 32) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 28) = (uint64)(vector_26.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 48;
                *(uint8 *)(arg_1 + 4 * value_23 + 32) = (uint64)(vector_26.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 56;
                *(uint8 *)(arg_1 + 4 * value_23 + 36) = vector_26.m128i_i8[8] ^ vector_19.m128i_i8[8];
                *(uint8 *)(arg_1 + 4 * value_23 + 40) = (uint16)(vector_26.m128i_i16[4] ^ vector_19.m128i_i16[4]) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 44) = (uint32)(vector_26.m128i_i32[2] ^ vector_19.m128i_i32[2]) >> 16;
                *(uint8 *)(arg_1 + 4 * value_23 + 48) = (uint32)(vector_26.m128i_i32[2] ^ vector_19.m128i_i32[2]) >> 24;
                *(uint8 *)(arg_1 + 4 * value_23 + 52) = (uint64)(vector_26.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 32;
                *(uint8 *)(arg_1 + 4 * value_23 + 56) = (uint16)((uint64)(vector_26.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 32) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 60) = (uint64)(vector_26.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 48;
                *(uint8 *)(arg_1 + 4 * value_23 + 64) = (uint64)(vector_26.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 56;
                *(uint8 *)(arg_1 + 4 * value_23 + 5) = vector_25.m128i_i8[0] ^ vector_19.m128i_i8[0];
                *(uint8 *)(arg_1 + 4 * value_23 + 9) = (uint16)(vector_25.m128i_i16[0] ^ vector_19.m128i_i16[0]) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 13) = (uint32)(vector_25.m128i_i32[0] ^ vector_19.m128i_i32[0]) >> 16;
                *(uint8 *)(arg_1 + 4 * value_23 + 17) = (uint32)(vector_25.m128i_i32[0] ^ vector_19.m128i_i32[0]) >> 24;
                *(uint8 *)(arg_1 + 4 * value_23 + 21) = (uint64)(vector_25.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 32;
                *(uint8 *)(arg_1 + 4 * value_23 + 25) = (uint16)((uint64)(vector_25.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 32) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 29) = (uint64)(vector_25.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 48;
                *(uint8 *)(arg_1 + 4 * value_23 + 33) = (uint64)(vector_25.m128i_i64[0] ^ vector_19.m128i_i64[0]) >> 56;
                *(uint8 *)(arg_1 + 4 * value_23 + 37) = vector_25.m128i_i8[8] ^ vector_19.m128i_i8[8];
                *(uint8 *)(arg_1 + 4 * value_23 + 41) = (uint16)(vector_25.m128i_i16[4] ^ vector_19.m128i_i16[4]) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 45) = (uint32)(vector_25.m128i_i32[2] ^ vector_19.m128i_i32[2]) >> 16;
                *(uint8 *)(arg_1 + 4 * value_23 + 49) = (uint32)(vector_25.m128i_i32[2] ^ vector_19.m128i_i32[2]) >> 24;
                *(uint8 *)(arg_1 + 4 * value_23 + 53) = (uint64)(vector_25.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 32;
                *(uint8 *)(arg_1 + 4 * value_23 + 57) = (uint16)((uint64)(vector_25.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 32) >> 8;
                *(uint8 *)(arg_1 + 4 * value_23 + 61) = (uint64)(vector_25.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 48;
                *(uint8 *)(arg_1 + 4 * value_23 + 65) = (uint64)(vector_25.m128i_i64[1] ^ vector_19.m128i_i64[1]) >> 56;
                value_23 += 16;
            } while (value_11 - value_22 != value_23);
            if ((uint32)value_22 < 9) {
                arg_1 += 4 * value_13;
                value_4 = 4 * value_13;
                do {
                LABEL_55:
                    *(uint8 *)arg_1 = ~*(uint8 *)arg_1;
                    AT(uint8, arg_1, 1) = ~AT(uint8, arg_1, 1);
                    arg_1 += 4;
                    value_4 += 4LL;
                } while (value_4 < result);
                return result;
            }
        } else {
            value_13 = 0;
        }
        vector_27.m128i_i32[0] = 201851904;
        vector_27.m128i_i32[1] = 201851904;
        vector_27.m128i_i32[2] = 201851904;
        vector_27.m128i_i32[3] = 201851904;
        vector_28.m128i_i32[0] = 218694913;
        vector_28.m128i_i32[1] = 218694913;
        vector_28.m128i_i32[2] = 218694913;
        vector_28.m128i_i32[3] = 218694913;
        value_24 = 8;
        value_25 = v_pcmpeqd(vector_3, vector_3).m128i_u64[0];
        if ((value_12 & 7) != 0)
            value_24 = value_12 & 7;
        value_26 = value_12 - value_24;
        value_27 = arg_1 + 4 * value_26;
        value_4 = 4 * value_26;
        value_28 = arg_1 + 4 * value_13 + 29;
        value_29 = value_11 - value_24 - value_13;
        value_30 = -1;
        do {
            vector_29 = *(Vec128 *)(value_28 + 4 * value_30 - 25);
            vector_30 = *(Vec128 *)(value_28 + 4 * value_30 - 9);
            value_31 = v_punpckldq(v_pshufb(vector_29, vector_27), v_pshufb(vector_30, vector_27)).m128i_u64[0];
            value_32 = v_punpckldq(v_pshufb(vector_29, vector_28), v_pshufb(vector_30, vector_28)).m128i_u64[0] ^ value_25;
            *(uint8 *)(value_28 + 4 * value_30 - 25) = value_31 ^ value_25;
            *(uint8 *)(value_28 + 4 * value_30 - 21) = (uint16)(value_31 ^ value_25) >> 8;
            *(uint8 *)(value_28 + 4 * value_30 - 17) = ((uint32)value_31 ^ (uint32)value_25) >> 16;
            *(uint8 *)(value_28 + 4 * value_30 - 13) = ((uint32)value_31 ^ (uint32)value_25) >> 24;
            *(uint8 *)(value_28 + 4 * value_30 - 9) = (value_31 ^ value_25) >> 32;
            *(uint8 *)(value_28 + 4 * value_30 - 5) = (uint16)((value_31 ^ value_25) >> 32) >> 8;
            *(uint8 *)(value_28 + 4 * value_30 - 1) = (value_31 ^ value_25) >> 48;
            *(uint8 *)(value_28 + 4 * value_30 + 3) = (value_31 ^ value_25) >> 56;
            *(uint8 *)(value_28 + 4 * value_30 - 24) = value_32;
            *(uint8 *)(value_28 + 4 * value_30 - 20) = BYTE1(value_32);
            *(uint8 *)(value_28 + 4 * value_30 - 16) = BYTE2(value_32);
            *(uint8 *)(value_28 + 4 * value_30 - 12) = BYTE3(value_32);
            *(uint8 *)(value_28 + 4 * value_30 - 8) = BYTE4(value_32);
            *(uint8 *)(value_28 + 4 * value_30 - 4) = BYTE5(value_32);
            *(uint8 *)(value_28 + 4 * value_30) = BYTE6(value_32);
            *(uint8 *)(value_28 + 4 * value_30 + 4) = HIGH8(value_32);
            value_30 += 8;
        } while (value_29 != value_30);
        arg_1 = value_27;
        goto LABEL_55;
    }
    if (!*((uint8 *)pointer_1 + 16)) {
        result = *((uint64 *)pointer_1 + 1);
        if (result) {
            if (result < 0x10) {
                value_1 = 0;
            LABEL_6:
                value_2 = arg_1;
            LABEL_24:
                result -= value_1;
                value_7 = 0;
                do {
                    AT(uint8, value_2, value_7) = ~AT(uint8, value_2, value_7);
                    ++value_7;
                } while (result != value_7);
                return result;
            }
            if (result >= 0x80) {
                value_5 = 0;
                vector_7 = v256_pcmpeqd(vector_5, vector_5);
                vector_1 = *(Vec128 *)vector_7.m256i_i8;
                value_1 = result & 0xFFFFFFFFFFFFFF80LL;
                do {
                    *(uint64 *)&wide_1 = vector_7.m256i_i64[0] ^ AT(uint64, arg_1, value_5);
                    *((uint64 *)&wide_1 + 1) = vector_7.m256i_i64[1] ^ *(uint64 *)(arg_1 + value_5 + 8);
                    *(uint64 *)&wide_2 = vector_7.m256i_i64[2] ^ *(uint64 *)(arg_1 + value_5 + 16);
                    *((uint64 *)&wide_2 + 1) = vector_7.m256i_i64[3] ^ *(uint64 *)(arg_1 + value_5 + 24);
                    *(uint64 *)&wide_3 = vector_7.m256i_i64[0] ^ *(uint64 *)(arg_1 + value_5 + 32);
                    *((uint64 *)&wide_3 + 1) = vector_7.m256i_i64[1] ^ *(uint64 *)(arg_1 + value_5 + 40);
                    *(uint64 *)&wide_4 = vector_7.m256i_i64[2] ^ *(uint64 *)(arg_1 + value_5 + 48);
                    *((uint64 *)&wide_4 + 1) = vector_7.m256i_i64[3] ^ *(uint64 *)(arg_1 + value_5 + 56);
                    *(uint64 *)&wide_5 = vector_7.m256i_i64[0] ^ *(uint64 *)(arg_1 + value_5 + 64);
                    *((uint64 *)&wide_5 + 1) = vector_7.m256i_i64[1] ^ *(uint64 *)(arg_1 + value_5 + 72);
                    *(uint64 *)&wide_6 = vector_7.m256i_i64[2] ^ *(uint64 *)(arg_1 + value_5 + 80);
                    *((uint64 *)&wide_6 + 1) = vector_7.m256i_i64[3] ^ *(uint64 *)(arg_1 + value_5 + 88);
                    *(uint64 *)&wide_7 = vector_7.m256i_i64[0] ^ *(uint64 *)(arg_1 + value_5 + 96);
                    *((uint64 *)&wide_7 + 1) = vector_7.m256i_i64[1] ^ *(uint64 *)(arg_1 + value_5 + 104);
                    *(uint64 *)&wide_8 = vector_7.m256i_i64[2] ^ *(uint64 *)(arg_1 + value_5 + 112);
                    *((uint64 *)&wide_8 + 1) = vector_7.m256i_i64[3] ^ *(uint64 *)(arg_1 + value_5 + 120);
                    AT(uint128, arg_1, value_5) = wide_1;
                    *(uint128 *)(arg_1 + value_5 + 16) = wide_2;
                    *(uint128 *)(arg_1 + value_5 + 32) = wide_3;
                    *(uint128 *)(arg_1 + value_5 + 48) = wide_4;
                    *(uint128 *)(arg_1 + value_5 + 64) = wide_5;
                    *(uint128 *)(arg_1 + value_5 + 80) = wide_6;
                    *(uint128 *)(arg_1 + value_5 + 96) = wide_7;
                    *(uint128 *)(arg_1 + value_5 + 112) = wide_8;
                    value_5 += 128;
                } while (value_1 != value_5);
                if (result == value_1)
                    return result;
                if ((result & 0x70) == 0) {
                    arg_1 += value_1;
                    goto LABEL_6;
                }
            } else {
                value_1 = 0;
            }
            value_6 = value_1;
            vector_8 = v_pcmpeqd(vector_1, vector_1);
            value_1 = result & 0xFFFFFFFFFFFFFFF0LL;
            value_2 = arg_1 + (result & 0xFFFFFFFFFFFFFFF0LL);
            do {
                AT(uint128, arg_1, value_6) ^= *(uint128 *)&vector_8;
                value_6 += 16LL;
            } while (value_1 != value_6);
            if (result != value_1)
                goto LABEL_24;
        }
    }
    return result;
}

// Swaps the bytes of 16 bit values.
// clang-format off
void  png_do_swap(int64 arg_1, int64 arg_2)
{
  __int64 _DX;
  __int64 _RCX;
  __int64 _RDI;
  uint32 value_1;
  int64 value_2, value_4, value_5;
  int value_3, value_6;
  Vec256 vector_1, vector_2, vector_3, vector_4, vector_5;

  if ( AT(uint8, arg_1, 17) == 16 )
  {
    value_1 = *(uint32 *)arg_1 * AT(uint8, arg_1, 18);
    if ( value_1 )
    {
      LOW32(value_2) = 0;
      if ( value_1 < 0x10 )
      {
        _RDI = arg_2;
        goto LABEL_16;
      }
      value_3 = *(uint32 *)arg_1 * AT(uint8, arg_1, 18);
      if ( value_1 >= 0x40 )
      {
        *(uint128 *)vector_1.m256i_i8 = (*(int128 *)0xAB6960LL);
        *(uint128 *)&vector_1.m256i_u64[2] = (*(int128 *)0xAB6960LL);
        value_5 = 0;
        value_4 = value_1 & 0xFFFFFFC0;
        do
        {
          vector_2 = *(Vec256 *)(arg_2 + 2 * value_5 + 96);
          vector_3 = v256_pshufb(*(Vec256 *)(arg_2 + 2 * value_5 + 32), vector_1);
          vector_4 = v256_pshufb(*(Vec256 *)(arg_2 + 2 * value_5 + 64), vector_1);
          *(Vec256 *)(arg_2 + 2 * value_5) = v256_pshufb(*(Vec256 *)(arg_2 + 2 * value_5), vector_1);
          *(Vec256 *)(arg_2 + 2 * value_5 + 32) = vector_3;
          *(Vec256 *)(arg_2 + 2 * value_5 + 64) = vector_4;
          *(Vec256 *)(arg_2 + 2 * value_5 + 96) = v256_pshufb(vector_2, vector_1);
          value_5 += 64;
        }
        while ( value_4 != value_5 );
        if ( value_4 == value_1 )
          return;
        if ( (value_1 & 0x30) == 0 )
        {
          _RDI = arg_2 + 2 * value_4;
          LOW32(value_2) = value_3 & 0xFFFFFFC0;
LABEL_16:
          value_6 = value_1 - value_2;
          _RCX = 0;
          do
          {
            _DX = *(uint16 *)(_RDI + 2 * _RCX);
            __asm { movbe   [rdi+rcx*2], dx }
            ++_RCX;
          }
          while ( value_6 != (uint32)_RCX );
          return;
        }
      }
      else
      {
        value_4 = 0;
      }
      *(uint128 *)vector_5.m256i_i8 = (*(int128 *)0xAB6960LL);
      *(uint128 *)&vector_5.m256i_u64[2] = (*(int128 *)0xAB6960LL);
      value_2 = value_1 & 0xFFFFFFF0;
      _RDI = arg_2 + 2 * value_2;
      do
      {
        *(Vec256 *)(arg_2 + 2 * value_4) = v256_pshufb(*(Vec256 *)(arg_2 + 2 * value_4), vector_5);
        value_4 += 16;
      }
      while ( value_2 != value_4 );
      if ( value_2 != value_1 )
        goto LABEL_16;
    }
  }
}
// clang-format on

// Reverses pixel order within bytes.
void png_do_packswap(void *pointer_1, int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    uint64 value_3;
    uint8 *pointer_2;

    value_1 = *((uint8 *)pointer_1 + 17);
    if (value_1 <= 7) {
        value_2 = *((uint64 *)pointer_1 + 1);
        switch (value_1) {
        case 1u:
            pointer_2 = &png_data_3499770;
            if (value_2 <= 0)
                return;
            break;
        case 4u:
            pointer_2 = &png_data_3499970;
            if (value_2 <= 0)
                return;
            break;
        case 2u:
            pointer_2 = &png_data_3499870;
            if (value_2 <= 0)
                return;
            break;
        default:
            return;
        }
        value_3 = arg_1 + value_2;
        do {
            *(uint8 *)arg_1 = pointer_2[*(uint8 *)arg_1];
            ++arg_1;
        } while (arg_1 < value_3);
    }
}

// Removes a channel from a row.
uint8 *png_do_strip_channel(void *pointer_1, int arg_1, int64 arg_2) {
    int64 value_1, value_7, value_8, value_11;
    uint64 value_2;
    int value_3;
    char value_4, value_6, value_9, value_10, value_12;
    bool value_5;
    uint8 *result;
    char *text_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;

    value_1 = *((uint64 *)pointer_1 + 1);
    result = (uint8 *)*((uint8 *)pointer_1 + 18);
    value_2 = *(uint64 *)&arg_1 + value_1;
    if ((uint32)result == 4) {
        result = (uint8 *)*((uint8 *)pointer_1 + 17);
        if ((uint32)result == 16) {
            pointer_2 = (uint8 *)(*(uint64 *)&arg_1 + 6LL);
            value_11 = 2;
            if ((uint32)arg_2)
                pointer_2 = *(uint8 **)&arg_1;
            else
                value_11 = 8;
            value_6 = 48;
            if (value_11 < value_1) {
                pointer_5 = (uint8 *)(*(uint64 *)&arg_1 + value_11);
                do {
                    *pointer_2 = *pointer_5;
                    pointer_2[1] = pointer_5[1];
                    pointer_2[2] = pointer_5[2];
                    pointer_2[3] = pointer_5[3];
                    pointer_2[4] = pointer_5[4];
                    value_12 = pointer_5[5];
                    pointer_5 += 8;
                    pointer_2[5] = value_12;
                    pointer_2 += 6;
                } while ((uint64)pointer_5 < value_2);
            }
        } else {
            if ((uint32)result != 8)
                return result;
            value_5 = (uint32)arg_2 == 0;
            value_6 = 24;
            value_7 = 3LL * value_5;
            value_8 = value_7 + 1;
            pointer_2 = (uint8 *)(*(uint64 *)&arg_1 + value_7);
            if (value_8 < value_1) {
                pointer_3 = (uint8 *)(*(uint64 *)&arg_1 + value_8);
                do {
                    *pointer_2 = *pointer_3;
                    pointer_2[1] = pointer_3[1];
                    value_9 = pointer_3[2];
                    pointer_3 += 4;
                    pointer_2[2] = value_9;
                    pointer_2 += 3;
                } while ((uint64)pointer_3 < value_2);
            }
        }
        *((uint8 *)pointer_1 + 19) = value_6;
        *((uint8 *)pointer_1 + 18) = 3;
        if (*((uint8 *)pointer_1 + 16) == 6)
            *((uint8 *)pointer_1 + 16) = 2;
    } else {
        if ((uint32)result != 2)
            return result;
        value_3 = *((uint8 *)pointer_1 + 17);
        if (value_3 == 16) {
            pointer_4 = (uint8 *)(*(uint64 *)&arg_1 + 4LL);
            pointer_2 = *(uint8 **)&arg_1;
            if ((uint32)arg_2)
                pointer_4 = (uint8 *)(*(uint64 *)&arg_1 + 2LL);
            else
                pointer_2 = (uint8 *)(*(uint64 *)&arg_1 + 2LL);
            for (; (uint64)pointer_4 < value_2; pointer_2 += 2) {
                *pointer_2 = *pointer_4;
                value_10 = pointer_4[1];
                pointer_4 += 4;
                pointer_2[1] = value_10;
            }
        } else {
            if (value_3 != 8)
                return result;
            text_1 = (char *)(*(uint64 *)&arg_1 + 2LL);
            pointer_2 = *(uint8 **)&arg_1;
            if ((uint32)arg_2)
                text_1 = (char *)(*(uint64 *)&arg_1 + 1LL);
            else
                pointer_2 = (uint8 *)(*(uint64 *)&arg_1 + 1LL);
            for (; (uint64)text_1 < value_2; ++pointer_2) {
                value_4 = *text_1;
                text_1 += 2;
                *pointer_2 = value_4;
            }
        }
        *((uint8 *)pointer_1 + 19) = value_3;
        *((uint8 *)pointer_1 + 18) = 1;
        if (*((uint8 *)pointer_1 + 16) == 4)
            *((uint8 *)pointer_1 + 16) = 0;
    }
    result = &pointer_2[-*(uint64 *)&arg_1];
    *((uint64 *)pointer_1 + 1) = result;
    return result;
}

// Swaps red and blue in a row.
void png_do_bgr(int *pointer_1, int16 *pointer_2) {
    int value_1, value_2, value_3;
    int64 value_4, value_6;
    char value_5, value_8;
    int16 value_7, value_9;

    value_1 = *((uint8 *)pointer_1 + 16);
    if ((value_1 & 2) != 0) {
        value_2 = *pointer_1;
        value_3 = *((uint8 *)pointer_1 + 17);
        if (value_3 == 16) {
            if (value_1 == 2) {
                for (; value_2; --value_2) {
                    value_9 = *pointer_2;
                    *pointer_2 = pointer_2[2];
                    pointer_2[2] = value_9;
                    pointer_2 += 3;
                }
            } else if (value_1 == 6 && value_2) {
                value_6 = 0;
                do {
                    value_7 = pointer_2[4 * value_6];
                    pointer_2[4 * value_6] = pointer_2[4 * value_6 + 2];
                    pointer_2[4 * value_6++ + 2] = value_7;
                } while (value_2 != (uint32)value_6);
            }
        } else if (value_3 == 8) {
            if (value_1 == 2) {
                for (; value_2; --value_2) {
                    value_8 = *(uint8 *)pointer_2;
                    *(uint8 *)pointer_2 = *((uint8 *)pointer_2 + 2);
                    *((uint8 *)pointer_2 + 2) = value_8;
                    pointer_2 = (int16 *)((char *)pointer_2 + 3);
                }
            } else if (value_1 == 6 && value_2) {
                value_4 = 0;
                do {
                    value_5 = pointer_2[2 * value_4];
                    LOW8(pointer_2[2 * value_4]) = pointer_2[2 * value_4 + 1];
                    LOW8(pointer_2[2 * value_4++ + 1]) = value_5;
                } while (value_2 != (uint32)value_4);
            }
        }
    }
}

// Finds the highest palette index used.
uint64 png_do_check_palette_indexes(int64 arg_1, int64 arg_2) {
    uint64 result, value_4;
    int64 value_1, value_3, value_5;
    int value_2, value_16, value_18, value_22, value_28, value_32, value_38, value_39, value_41;
    Vec128 vector_1;
    char value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_14, value_19;
    uint32 value_15, value_17, value_20, value_21, value_23, value_24, value_25, value_26, value_27, value_29, value_30, value_31, value_33,
        value_34;
    uint32 value_35, value_36, value_37, value_40;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *i;

    result = AT(uint16, arg_1, 496);
    if (AT(uint16, arg_1, 496) && 1 << AT(uint8, arg_2, 17) > (int)result) {
        value_1 = AT(uint64, arg_2, 8);
        result = AT(uint64, arg_1, 448);
        pointer_1 = (uint8 *)(result + value_1);
        value_2 = -(*(uint32 *)arg_2 * AT(uint8, arg_2, 19)) & 7;
        switch (AT(uint8, arg_2, 17)) {
        case 1:
            if (value_1 > 0) {
                if ((uint8)*pointer_1 >> value_2)
                    AT(uint32, arg_1, 500) = 1;
                pointer_2 = pointer_1 - 1;
                if ((uint64)pointer_2 > result) {
                    if ((uint64)value_1 < 0x21)
                        goto LABEL_106;
                    vector_1.m128i_i64[0] = 0x1020304050607LL;
                    vector_1.m128i_i64[1] = 0x1020304050607LL;
                    value_3 = value_1 - 1;
                    value_4 = value_1 + result - 8;
                    value_5 = 0;
                    pointer_2 -= value_3 & 0xFFFFFFFFFFFFFFE0LL;
                    do {
                        value_6 = mm_movemask_epi8(v_pcmpeqb(v_pshufb((Vec128)AT(uint64, value_4, value_5), vector_1), (Vec128)0LL));
                        value_7 = ~value_6;
                        if ((value_6 & 1) == 0 || (uint8)(value_7 & 2) >> 1 || (uint8)(value_7 & 4) >> 2 || (uint8)(value_7 & 8) >> 3 ||
                            (uint8)(value_7 & 0x10) >> 4 || (uint8)(value_7 & 0x20) >> 5 || (uint8)(value_7 & 0x40) >> 6 || value_6 >= 0 ||
                            (value_8 =
                                 mm_movemask_epi8(v_pcmpeqb(v_pshufb((Vec128) * (uint64 *)(value_4 + value_5 - 8), vector_1), (Vec128)0LL)),
                             value_9 = ~value_8, (value_8 & 1) == 0) ||
                            (uint8)(value_9 & 2) >> 1 || (uint8)(value_9 & 4) >> 2 || (uint8)(value_9 & 8) >> 3 ||
                            (uint8)(value_9 & 0x10) >> 4 || (uint8)(value_9 & 0x20) >> 5 || (uint8)(value_9 & 0x40) >> 6 || value_8 >= 0 ||
                            (value_10 = mm_movemask_epi8(
                                 v_pcmpeqb(v_pshufb((Vec128) * (uint64 *)(value_4 + value_5 - 16), vector_1), (Vec128)0LL)),
                             value_11 = ~value_10, (value_10 & 1) == 0) ||
                            (uint8)(value_11 & 2) >> 1 || (uint8)(value_11 & 4) >> 2 || (uint8)(value_11 & 8) >> 3 ||
                            (uint8)(value_11 & 0x10) >> 4 || (uint8)(value_11 & 0x20) >> 5 || (uint8)(value_11 & 0x40) >> 6 ||
                            value_10 >= 0 ||
                            (value_12 = mm_movemask_epi8(
                                 v_pcmpeqb(v_pshufb((Vec128) * (uint64 *)(value_4 + value_5 - 24), vector_1), (Vec128)0LL)),
                             value_13 = ~value_12, (value_12 & 1) == 0) ||
                            (uint8)(value_13 & 2) >> 1 || (uint8)(value_13 & 4) >> 2 || (uint8)(value_13 & 8) >> 3 ||
                            (uint8)(value_13 & 0x10) >> 4 || (uint8)(value_13 & 0x20) >> 5 || (uint8)(value_13 & 0x40) >> 6 ||
                            value_12 >= 0) {
                            AT(uint32, arg_1, 500) = 1;
                        }
                        value_5 -= 32;
                    } while (-(int64)(value_3 & 0xFFFFFFFFFFFFFFE0LL) != value_5);
                    if (value_3 != (value_3 & 0xFFFFFFFFFFFFFFE0LL)) {
                    LABEL_106:
                        do {
                            if (*pointer_2)
                                AT(uint32, arg_1, 500) = 1;
                            --pointer_2;
                        } while ((uint64)pointer_2 > result);
                    }
                }
            }
            break;
        case 2:
            if (value_1 > 0) {
                value_19 = AT(uint32, arg_1, 500);
                value_20 = (uint8)*pointer_1 >> value_2;
                value_21 = value_19;
                value_22 = value_20 & 3;
                if (value_22 > value_19)
                    value_21 = ((uint8)*pointer_1 >> value_2) & 3;
                value_23 = (value_20 >> 2) & 3;
                value_24 = value_21;
                if (value_23 > value_21)
                    value_24 = (value_20 >> 2) & 3;
                value_25 = (value_20 >> 4) & 3;
                value_26 = value_24;
                if (value_25 > value_24)
                    value_26 = (value_20 >> 4) & 3;
                value_27 = value_20 >> 6;
                value_28 = value_26;
                if (value_27 > value_26)
                    value_28 = value_27;
                if (value_22 > value_19 || value_23 > value_21 || value_25 > value_24 || value_27 > value_26)
                    AT(uint32, arg_1, 500) = value_28;
                for (i = pointer_1 - 1; (uint64)i > result; --i) {
                    value_29 = (uint8)*i;
                    value_30 = value_28;
                    value_31 = value_28;
                    value_32 = *i & 3;
                    if (value_32 > value_28)
                        value_30 = *i & 3;
                    value_33 = (value_29 >> 2) & 3;
                    value_34 = value_30;
                    if (value_33 > value_30)
                        value_34 = (value_29 >> 2) & 3;
                    value_35 = (value_29 >> 4) & 3;
                    value_36 = value_34;
                    if (value_35 > value_34)
                        value_36 = (value_29 >> 4) & 3;
                    value_37 = value_29 >> 6;
                    value_28 = value_36;
                    if (value_37 > value_36)
                        value_28 = value_37;
                    if (value_32 > value_31 || value_33 > value_30 || value_35 > value_34 || value_37 > value_36)
                        AT(uint32, arg_1, 500) = value_28;
                }
            }
            break;
        case 4:
            if (value_1 > 0) {
                value_14 = AT(uint32, arg_1, 500);
                value_15 = value_14;
                value_16 = ((uint8)*pointer_1 >> value_2) & 0xF;
                if (value_16 > value_14)
                    value_15 = ((uint8)*pointer_1 >> value_2) & 0xF;
                value_17 = (uint32)((uint8)*pointer_1 >> value_2) >> 4;
                value_18 = value_15;
                if (value_17 > value_15)
                    value_18 = value_17;
                if (value_16 <= value_14)
                    goto LABEL_93;
            LABEL_94:
                AT(uint32, arg_1, 500) = value_18;
                while ((uint64)--pointer_1 > result) {
                    value_15 = value_18;
                    value_40 = value_18;
                    value_41 = *pointer_1 & 0xF;
                    if (value_41 > value_18)
                        value_15 = *pointer_1 & 0xF;
                    value_17 = (uint8)*pointer_1 >> 4;
                    value_18 = value_15;
                    if (value_17 > value_15)
                        value_18 = (uint8)*pointer_1 >> 4;
                    if (value_41 > value_40)
                        goto LABEL_94;
                LABEL_93:
                    if (value_17 > value_15)
                        goto LABEL_94;
                }
            }
            break;
        case 8:
            if (value_1 > 0) {
                value_38 = AT(uint32, arg_1, 500);
                do {
                    value_39 = (uint8)*pointer_1;
                    if (value_38 < value_39) {
                        value_38 = (uint8)*pointer_1;
                        AT(uint32, arg_1, 500) = value_39;
                    }
                    --pointer_1;
                } while ((uint64)pointer_1 > result);
            }
            break;
        default:
            result = AT(uint16, arg_1, 496);
            break;
        }
    }
    return result;
}

// Frees the write structure.
int64 png_destroy_write_struct(uint64 *pointer_1, int64 arg_1) {
    int64 value_1, result;

    if (pointer_1) {
        value_1 = *pointer_1;
        if (*pointer_1) {
            png_destroy_info_struct((void *)*pointer_1, arg_1);
            *pointer_1 = 0;
            if ((AT(uint8, value_1, 200) & 2) != 0)
                deflateEnd((uint64 *)(value_1 + 216));
            png_free_buffer_list((void **)value_1, value_1 + 328);
            png_free((void *)value_1, AT(uint64, value_1, 448));
            AT(uint64, value_1, 448) = 0;
            png_free((void *)value_1, AT(uint64, value_1, 440));
            png_free((void *)value_1, AT(uint64, value_1, 456));
            png_free((void *)value_1, AT(uint64, value_1, 464));
            AT(uint64, value_1, 440) = 0;
            AT(uint128, value_1, 456) = 0u;
            png_free((void *)value_1, AT(uint64, value_1, 864));
            AT(uint64, value_1, 864) = 0;
            png_destroy_png_struct((void *)value_1);
        }
    }
    return result;
}

// Frees a linked list of compression buffers.
uint64 *png_free_buffer_list(void **pointer_1, int64 arg_1) {
    uint64 *result;
    uint64 *pointer_2;
    uint64 *pointer_3;

    result = (uint64 *)arg_1;
    pointer_2 = *(uint64 **)arg_1;
    if (pointer_2) {
        *result = 0;
        do {
            pointer_3 = (uint64 *)*pointer_2;
            png_free(pointer_1, pointer_2);
            pointer_2 = pointer_3;
        } while (pointer_3);
    }
    return result;
}

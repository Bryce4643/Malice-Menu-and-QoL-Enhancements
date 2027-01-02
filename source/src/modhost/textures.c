// ============================================================================
//  Textures
//  Pictures of the game: reading, packing (BC7) and replacing them.
//
//  In this file:
//    Textures                                     198
// ============================================================================

#include "functions.h"

// ============================================================================
//  Textures
// ============================================================================

// Releases the current icon picture, flushing its memory when it is no longer in use.
int64 release_icon_picture(void) {
    int64 value_2, value_3;
    uint64 value_4;
    int64 (*value_1)(uint64);
    char *text_1;

    if (long_1fb080) {
        value_1 = (int64 (*)(uint64))get_texture_lookup_function();
        if (value_1 && (uint64)block_1fb018 && DWORD2(block_1fb018)) {
            value_2 = value_1(block_1fb018);
            if (value_2) {
                if (resolve_game_picture_handle(value_2, 0x200u) != long_1fb080)
                    goto LABEL_17;
            } else if (long_1fb080) {
                goto LABEL_17;
            }
        } else if (long_1fb080) {
            goto LABEL_17;
        }
        if (!(uint32)memcmp()) {
            value_3 = long_1fb050;
            memcpy_import();
            text_1 = (char *)(long_1fb080 & 0xFFFFFFFFFFFFFFC0LL);
            value_4 = long_1fb080 + 0x40000;
            while ((uint64)text_1 < value_4) {
                mm_clflush(text_1);
                if (long_1fbc98)
                    long_1fbc98(text_1, value_3);
                text_1 += 64;
            }
            mm_mfence();
        }
    }
LABEL_17:
    long_1fb080 = 0;
    byte_1fb061 = 0;
    return set_blur_page_lost(block_1fb018, DWORD2(block_1fb018), 0);
}

// Probably: looks up data of a picture handle with a type flag and returns 0 when it does not match. Careful:
// this C does not know where the original gets ax from; the ELF uses the exact code.
int64 resolve_game_picture_handle(int64 arg_1, uint32 arg_2) {
    uint16 value_1;

    memcpy_import();
    if (value_1 == arg_2) {
        memcpy_import();
        memcpy_import();
        if ((uint8)value_1 == 1)
            memcpy_import();
    }
    return 0;
}

// Probably: unpacks a 64-byte block of words byte-swapped, part of a picture block decoder.
int64 decode_bc7_like_block(int64 arg_1, int arg_2, int64 arg_3) {
    int64 i, value_2, value_9, value_13, value_17, value_18, value_19, value_20, value_21, value_22, value_24, value_30, value_32, value_40;
    int64 value_41, value_42, value_43, value_44, value_45, value_46, value_50;
    uint32 value_1, value_5, value_14, value_23, value_36, value_39, value_48, value_49, value_53, value_54;
    int value_3, value_6, value_7, value_8, value_10, value_11, value_12, value_25, value_26, value_27, value_28, value_29, value_31,
        value_33;
    int value_35, value_38, value_47, value_55;
    char value_4;
    int value_15, value_16;
    int64 value_34;
    bool value_37;
    int16 value_51, value_52;
    int *pointer_1;
    uint32 *pointer_2;
    int *pointer_3;
    uint32 buffer_1[3];
    uint32 buffer_2[63];

    value_44 = arg_3;
    for (i = 0; i != 64; i += 4) {
        value_1 = AT(uint32, arg_1, i);
        buffer_1[i] = BYTE2(value_1);
        buffer_1[i + 1] = BYTE1(value_1);
        buffer_1[i + 2] = (uint8)value_1;
        buffer_2[i] = HIGH8(value_1);
    }
    value_2 = 0;
    value_3 = -1;
    pointer_1 = buffer_2;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    do {
        LOW8(i) = 1;
        if ((value_4 & 1) == 0) {
            i = 16 * value_2;
            LOW8(i) = buffer_2[4 * value_2] < arg_2;
        }
        value_50 = i;
        pointer_2 = &buffer_1[4 * value_2];
        value_8 = buffer_2[4 * value_2];
        pointer_3 = pointer_1;
        value_9 = value_2;
        value_55 = value_3;
        i = value_5;
        value_7 = value_6;
        while (value_8 >= arg_2) {
            if (*pointer_3 >= arg_2) {
                value_10 = pointer_2[1] - *(pointer_3 - 2);
                value_11 = pointer_2[2] - *(pointer_3 - 1);
                value_12 = (*pointer_2 - *(pointer_3 - 3)) * (*pointer_2 - *(pointer_3 - 3)) + value_10 * value_10 + value_11 * value_11;
                if (value_12 > value_3) {
                    value_7 = value_2;
                    i = (uint32)value_9;
                    value_3 = value_12;
                }
            }
            ++value_9;
            pointer_3 += 4;
            if (value_9 == 16)
                goto LABEL_5;
        }
        value_7 = value_6;
        i = value_5;
        value_3 = value_55;
    LABEL_5:
        ++value_2;
        pointer_1 += 4;
        value_5 = i;
        value_6 = value_7;
        value_4 = value_50;
    } while (value_2 != 16);
    value_13 = 16LL * (int)i;
    value_14 = ((((uint32)(((uint64)(-2139062143LL * (31 * *(uint32 *)((char *)buffer_1 + value_13) + 127)) >> 32) +
                           31 * *(uint32 *)((char *)buffer_1 + value_13) + 127) >>
                  31) +
                 ((uint32)(((uint64)(-2139062143LL * (31 * *(uint32 *)((char *)buffer_1 + value_13) + 127)) >> 32) +
                           31 * *(uint32 *)((char *)buffer_1 + value_13) + 127) >>
                  7))
                << 11) |
               (32 * (((uint32)(((uint64)(-2139062143LL * (63 * *(uint32 *)((char *)&buffer_1[1] + value_13) + 127)) >> 32) +
                                63 * *(uint32 *)((char *)&buffer_1[1] + value_13) + 127) >>
                       31) +
                      ((int)(((uint64)(-2139062143LL * (63 * *(uint32 *)((char *)&buffer_1[1] + value_13) + 127)) >> 32) +
                             63 * *(uint32 *)((char *)&buffer_1[1] + value_13) + 127) >>
                       7)));
    LOW32(value_13) = 31 * *(uint32 *)((char *)&buffer_1[2] + value_13) +
                      ((uint64)(-2139062143LL * (31 * *(uint32 *)((char *)&buffer_1[2] + value_13) + 127)) >> 32) + 127;
    value_15 = value_14 | (((uint32)value_13 >> 31) + ((int)value_13 >> 7));
    value_16 = value_15;
    if ((int)(((((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 31) +
                ((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 7))
               << 11) |
              (32 *
               (((uint32)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) +
                          127) >>
                 31) +
                ((int)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) + 127) >>
                 7))) |
              (((uint32)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >>
                31) +
               ((int)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >>
                7))) >= value_15 !=
        (uint8)value_50)
        value_16 =
            ((((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 31) +
              ((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 7))
             << 11) |
            (32 *
             (((uint32)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) + 127) >>
               31) +
              ((int)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) + 127) >>
               7))) |
            (((uint32)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >>
              31) +
             ((int)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >> 7));
    else
        value_15 =
            ((((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 31) +
              ((uint32)(31 * buffer_1[4 * value_7] + ((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7] + 127)) >> 32) + 127) >> 7))
             << 11) |
            (32 *
             (((uint32)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) + 127) >>
               31) +
              ((int)(63 * buffer_1[4 * value_7 + 1] + ((uint64)(-2139062143LL * (63 * buffer_1[4 * value_7 + 1] + 127)) >> 32) + 127) >>
               7))) |
            (((uint32)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >>
              31) +
             ((int)(((uint64)(-2139062143LL * (31 * buffer_1[4 * value_7 + 2] + 127)) >> 32) + 31 * buffer_1[4 * value_7 + 2] + 127) >> 7));
    value_17 = (uint32)(255 * (value_16 >> 11) / 31);
    value_18 = (16645 * (uint32)(uint16)(255 * (((uint32)value_16 >> 5) & 0x3F))) >> 20;
    value_19 = (8457 * (uint32)(uint16)(255 * (value_16 & 0x1F))) >> 18;
    value_20 = (uint32)(255 * (value_15 >> 11) / 31);
    value_21 = (16645 * (uint32)(uint16)(255 * (((uint32)value_15 >> 5) & 0x3F))) >> 20;
    value_22 = (8457 * (uint32)(uint16)(255 * (value_15 & 0x1F))) >> 18;
    LOW32(value_50) = value_15;
    value_55 = value_16;
    if (value_16 <= value_15) {
        value_46 = (uint32)(((int)value_20 + (int)value_17) / -2);
        value_53 = (uint32)(value_21 + value_18) >> 1;
        value_23 = (uint32)(value_22 + value_19) >> 1;
    } else {
        value_46 = ((uint32)(((uint64)(1431655765LL * ((int)value_20 + 2 * (int)value_17)) >> 32) - (value_20 + 2 * value_17)) >> 31) +
                   ((int)(((uint64)(1431655765LL * ((int)value_20 + 2 * (int)value_17)) >> 32) - (value_20 + 2 * value_17)) >> 1);
        value_53 = (uint32)(21846 * (value_21 + 2 * value_18)) >> 16;
        value_23 = (uint32)(21846 * (value_22 + 2 * value_19)) >> 16;
    }
    value_54 = value_23;
    value_41 = value_21;
    value_48 = (uint32)(21846 * (value_18 + 2 * value_21)) >> 16;
    value_40 = value_20;
    value_43 = ((uint32)(((uint64)(1431655765LL * ((int)value_17 + 2 * (int)value_20)) >> 32) - (value_17 + 2 * value_20)) >> 31) +
               ((int)(((uint64)(1431655765LL * ((int)value_17 + 2 * (int)value_20)) >> 32) - (value_17 + 2 * value_20)) >> 1);
    value_42 = value_22;
    value_49 = (uint32)(21846 * (value_19 + 2 * value_22)) >> 16;
    value_24 = 0;
    value_25 = 0;
    value_45 = value_17;
    do {
        value_26 = buffer_2[2 * value_24];
        value_27 = 3;
        if (value_26 >= arg_2) {
            value_28 = buffer_1[2 * value_24];
            value_29 = buffer_1[2 * value_24 + 1];
            value_30 = value_18;
            value_31 = buffer_1[2 * value_24 + 2];
            value_32 = value_19;
            value_33 = (value_28 - value_17) * (value_28 - value_17) + (value_29 - value_18) * (value_29 - value_18) +
                       (value_31 - value_19) * (value_31 - value_19);
            value_34 = (uint32)value_33 >= 0x40000000;
            if (value_33 >= 0x40000000)
                value_33 = 0x40000000;
            value_35 = value_28 + value_46;
            value_36 = (value_28 - value_40) * (value_28 - value_40) + (value_29 - value_41) * (value_29 - value_41) +
                       (value_31 - value_42) * (value_31 - value_42);
            value_37 = value_36 < value_33;
            if ((int)value_36 >= value_33)
                value_36 = value_33;
            value_38 = 3 * value_34;
            if (value_37)
                value_38 = 1;
            value_39 = value_35 * value_35 + (value_29 - value_53) * (value_29 - value_53) + (value_31 - value_54) * (value_31 - value_54);
            if (value_39 < value_36)
                value_38 = 2;
            if ((int)value_39 >= (int)value_36)
                value_39 = value_36;
            value_27 = value_38;
            if (value_55 <= (int)value_50) {
                LOW32(value_17) = value_45;
                value_18 = value_30;
                value_19 = value_32;
            } else {
                value_27 = 3;
                LOW32(value_17) = value_45;
                value_18 = value_30;
                value_19 = value_32;
                if (value_26 >= arg_2) {
                    value_27 = 3;
                    if (((uint32)value_43 + buffer_1[2 * value_24]) * ((uint32)value_43 + buffer_1[2 * value_24]) +
                            (buffer_1[2 * value_24 + 1] - value_48) * (buffer_1[2 * value_24 + 1] - value_48) +
                            (buffer_1[2 * value_24 + 2] - value_49) * (buffer_1[2 * value_24 + 2] - value_49) >=
                        value_39)
                        value_27 = value_38;
                }
            }
        }
        value_25 |= value_27 << value_24;
        value_24 += 2;
    } while (value_24 != 32);
    value_47 = value_25;
    value_51 = value_55;
    value_52 = value_50;
    memcpy_import();
    return memcpy_import();
}

// Expands two 565 colors into a palette and writes the 16 pixels of a color block.
int64 decode_bc1_color_block(int64 arg_1, uint32 *pointer_1) {
    Vec128 vector_1, vector_2, vector_3, si128, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    int16 value_1, epi16, value_2, value_3, value_4, value_5;
    uint32 value_6, value_7, value_8, value_9, value_11, value_12;
    int64 result;
    uint64 value_10;

    memcpy_import();
    memcpy_import();
    vector_1 = mm_cvtsi32_si128(value_8);
    vector_2 = mm_srli_epi16(vector_1, 0xBu);
    vector_3 = mm_sub_epi16(mm_slli_epi16(vector_2, 8u), vector_2);
    si128 = mm_load_si128((const Vec128 *)&textures_block_16c090);
    vector_4 = mm_mulhi_epu16(vector_3, si128);
    vector_5 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_3, vector_4), 1u), vector_4), 4u);
    vector_6 = mm_and_si128(mm_srli_epi16(vector_1, 5u), (Vec128)textures_block_16b1b0);
    vector_7 = mm_sub_epi16(mm_slli_epi16(vector_6, 8u), vector_6);
    vector_8 = mm_mulhi_epu16(mm_load_si128((const Vec128 *)&textures_block_16b1c0), vector_7);
    vector_9 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_7, vector_8), 1u), vector_8), 5u);
    vector_10 = mm_and_si128(vector_1, (Vec128)textures_block_16c310);
    vector_11 = mm_sub_epi16(mm_slli_epi16(vector_10, 8u), vector_10);
    vector_12 = mm_mulhi_epu16(si128, vector_11);
    vector_13 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_11, vector_12), 1u), vector_12), 4u);
    value_10 = mm_or_si128(mm_or_si128(mm_unpacklo_epi16(vector_13, vector_5), mm_slli_epi32(mm_shufflelo_epi16(vector_9, 212), 8u)),
                           (Vec128)block_16c140)
                   .m128i_u64[0];
    if ((uint16)value_8 <= HIGH16(value_8)) {
        value_6 = (mm_cvtsi128_si32(mm_add_epi16(mm_srli_epi32(vector_9, 0x10u), vector_9)) << 7) & 0x7FFF00 |
                  (mm_cvtsi128_si32(mm_add_epi16(mm_srli_epi32(vector_5, 0x10u), vector_5)) << 15) & 0x7FFF0000 |
                  ((uint16)mm_cvtsi128_si32(mm_add_epi16(mm_srli_epi32(vector_13, 0x10u), vector_13)) >> 1);
        value_7 = 0;
    } else {
        value_1 = mm_cvtsi128_si32(vector_5);
        epi16 = mm_extract_epi16(vector_5, 1);
        value_2 = mm_extract_epi16(vector_9, 1);
        value_3 = mm_cvtsi128_si32(vector_9);
        value_4 = mm_cvtsi128_si32(vector_13);
        value_5 = mm_extract_epi16(vector_13, 1);
        value_6 = ((21846 * (uint32)(uint16)(value_2 + 2 * value_3)) >> 8) & 0x7FFF00 |
                  (21846 * (uint16)(epi16 + 2 * value_1)) & 0x1FFF0000 | ((21846 * (uint32)(uint16)(value_5 + 2 * value_4)) >> 16);
        value_7 = ((21846 * (uint32)(uint16)(value_3 + 2 * value_2)) >> 8) & 0x7FFF00 | (21846 * (uint16)(value_1 + 2 * epi16)) & 0xFF0000 |
                  ((21846 * (uint32)(uint16)(value_4 + 2 * value_5)) >> 16) | 0xFF000000;
    }
    value_11 = value_6 | 0xFF000000;
    value_12 = value_7;
    *pointer_1 = *((uint32 *)&value_10 + (value_9 & 3));
    pointer_1[1] = *(uint32 *)((char *)&value_10 + (value_9 & 0xC));
    pointer_1[2] = *(uint32 *)((char *)&value_10 + ((value_9 >> 2) & 0xC));
    pointer_1[3] = *(uint32 *)((char *)&value_10 + ((value_9 >> 4) & 0xC));
    pointer_1[4] = *(uint32 *)((char *)&value_10 + ((value_9 >> 6) & 0xC));
    pointer_1[5] = *(uint32 *)((char *)&value_10 + ((value_9 >> 8) & 0xC));
    pointer_1[6] = *(uint32 *)((char *)&value_10 + ((value_9 >> 10) & 0xC));
    pointer_1[7] = *(uint32 *)((char *)&value_10 + ((value_9 >> 12) & 0xC));
    pointer_1[8] = *(uint32 *)((char *)&value_10 + ((value_9 >> 14) & 0xC));
    pointer_1[9] = *(uint32 *)((char *)&value_10 + (HIGH16(value_9) & 0xC));
    pointer_1[10] = *(uint32 *)((char *)&value_10 + ((value_9 >> 18) & 0xC));
    pointer_1[11] = *(uint32 *)((char *)&value_10 + ((value_9 >> 20) & 0xC));
    pointer_1[12] = *(uint32 *)((char *)&value_10 + ((value_9 >> 22) & 0xC));
    pointer_1[13] = *(uint32 *)((char *)&value_10 + (HIGH8(value_9) & 0xC));
    pointer_1[14] = *(uint32 *)((char *)&value_10 + ((value_9 >> 26) & 0xC));
    result = *((uint32 *)&value_10 + (value_9 >> 30));
    pointer_1[15] = result;
    return result;
}

// Probably: large SIMD routine that compresses one 4x4 pixel block into a packed format.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
int64 encode_bc_texture_block(int64 arg_1, int arg_2) {
    Vec128 *pointer_1; // rdx OVERLAPPED
    Vec128 vector_1;
    Vec128 vector_2;
    Vec128 si128;
    Vec128 vector_3;
    Vec128 vector_4;
    Vec128 vector_5;
    Vec128 vector_6;
    Vec128 vector_7;
    Vec128 vector_8;
    Vec128 vector_9;
    Vec128 vector_10;
    Vec128 vector_11;
    Vec128 vector_12;
    Vec128 vector_13;
    Vec128 vector_14;
    Vec128 vector_15;
    Vec128 vector_16;
    Vec128 vector_17;
    Vec128 vector_18;
    Vec128 vector_19;
    Vec128 vector_20;
    Vec128 vector_21;
    Vec128 vector_22;
    Vec128 vector_23;
    Vec128 vector_24;
    Vec128 vector_25;
    Vec128 vector_26;
    float fminf_2;
    uint32 value_1;
    Vec128 vector_27;
    Vec128 vector_28;
    Vec128 vector_29;
    Vec128 vector_30;
    Vec128 vector_31;
    Vec128 vector_32;
    Vec128 vector_33;
    Vec128 vector_34;
    Vec128 vector_35;
    Vec128 vector_36;
    Vec128 vector_37;
    Vec128 vector_38;
    Vec128 vector_39;
    Vec128 vector_40;
    Vec128 vector_41;
    Vec128 vector_42;
    Vec128 vector_43;
    Vec128 vector_44;
    Vec128 vector_45;
    Vec128 vector_46;
    Vec128 vector_47;
    Vec128 vector_48;
    Vec128 vector_49;
    Vec128 vector_50;
    float amount_1;
    int64 value_2; // rcx OVERLAPPED
    Vec128 vector_51;
    Vec128 vector_52;
    Vec128 vector_53;
    Vec128 vector_54;
    Vec128 vector_55;
    Vec128 vector_56;
    Vec128 vector_57;
    Vec128 vector_58;
    float amount_2;
    Vec128 vector_59;
    Vec128 vector_60;
    Vec128 vector_61;
    Vec128 vector_62;
    Vec128 vector_63;
    Vec128 vector_64;
    Vec128 vector_65;
    Vec128 vector_66;
    Vec128 vector_67;
    Vec128 vector_68;
    Vec128 vector_69;
    Vec128 vector_70;
    Vec128 vector_71;
    Vec128 vector_72;
    Vec128 vector_73;
    Vec128 vector_74;
    Vec128 vector_75;
    Vec128 vector_76;
    int value_3;
    Vec128 vector_77;
    Vec128 vector_78;
    Vec128 vector_79;
    Vec128 vector_80;
    Vec128 vector_81;
    Vec128 vector_82;
    float amount_3;
    float amount_4;
    Vec128 vector_83;
    Vec128 vector_84;
    Vec128 vector_85;
    Vec128 vector_86;
    Vec128 vector_87;
    Vec128 vector_88;
    Vec128 vector_89;
    Vec128 vector_90;
    Vec128 vector_91;
    int64 value_4;
    float fmaxf_2;
    float fmaxf_3;
    Vec128 vector_92;
    Vec128 vector_93;
    Vec128 vector_94;
    Vec128 vector_95;
    Vec128 vector_96;
    Vec128 vector_97;
    Vec128 vector_98;
    Vec128 vector_99;
    Vec128 vector_100;
    Vec128 vector_101;
    Vec128 vector_102;
    Vec128 vector_103;
    Vec128 vector_104;
    Vec128 vector_105;
    Vec128 vector_106;
    Vec128 vector_107;
    Vec128 vector_108;
    Vec128 vector_109;
    Vec128 vector_110;
    Vec128 vector_111;
    Vec128 vector_112;
    Vec128 vector_113;
    Vec128 vector_114;
    Vec128 vector_115;
    Vec128 vector_116;
    Vec128 vector_117;
    Vec128 vector_118;
    Vec128 vector_119;
    Vec128 vector_120;
    Vec128 vector_121;
    float fmaxf_4;
    Vec128 vector_122;
    Vec128 vector_123;
    Vec128 vector_124;
    Vec128 vector_125;
    Vec128 vector_126;
    float amount_5;
    float amount_6;
    int value_5;
    Vec128 vector_127;
    Vec128 vector_128;
    Vec128 vector_129;
    Vec128 vector_130;
    Vec128 vector_131;
    char i;
    Vec128 vector_132;
    Vec128 vector_133;
    Vec128 vector_134;
    Vec128 vector_135;
    Vec128 vector_136;
    Vec128 vector_137;
    Vec128 vector_138;
    Vec128 vector_139;
    Vec128 vector_140;
    Vec128 vector_141;
    Vec128 vector_142;
    Vec128 vector_143;
    Vec128 vector_144;
    Vec128 vector_145;
    Vec128 vector_146;
    Vec128 vector_147;
    Vec128 vector_148;
    Vec128 vector_149;
    Vec128 vector_150;
    Vec128 vector_151;
    Vec128 vector_152;
    Vec128 vector_153;
    Vec128 vector_154;
    Vec128 vector_155;
    Vec128 vector_156;
    Vec128 vector_157;
    Vec128 vector_158;
    Vec128 vector_159;
    Vec128 vector_160;
    Vec128 vector_161;
    Vec128 vector_162;
    Vec128 vector_163;
    Vec128 vector_164;
    Vec128 vector_165;
    Vec128 vector_166;
    Vec128 vector_167;
    Vec128 vector_168;
    Vec128 vector_169;
    Vec128 vector_170;
    Vec128 vector_171;
    Vec128 vector_172;
    Vec128 vector_173;
    Vec128 vector_174;
    Vec128 vector_175;
    Vec128 vector_176;
    Vec128 vector_177;
    Vec128 vector_178;
    Vec128 vector_179;
    Vec128 vector_180;
    Vec128 vector_181;
    Vec128 vector_182;
    Vec128 vector_183;
    Vec128 vector_184;
    Vec128 vector_185;
    Vec128 vector_186;
    float amount_7;
    Vec128 vector_187;
    Vec128 vector_188;
    Vec128 vector_189;
    Vec128 vector_190;
    float amount_8;
    float amount_9;
    int value_6;
    Vec128 vector_191;
    Vec128 vector_192;
    Vec128 vector_193;
    Vec128 vector_194;
    uint32 value_7;
    Vec128 vector_195;
    Vec128 vector_196;
    Vec128 vector_197;
    Vec128 vector_198;
    Vec128 vector_199;
    Vec128 vector_200;
    Vec128 vector_201;
    Vec128 vector_202;
    Vec128 vector_203;
    Vec128 vector_204;
    Vec128 vector_205;
    Vec128 vector_206;
    Vec128 vector_207;
    Vec128 vector_208;
    Vec128 vector_209;
    Vec128 vector_210;
    Vec128 vector_211;
    Vec128 vector_212;
    Vec128 vector_213;
    Vec128 vector_214;
    Vec128 vector_215;
    float amount_10;
    Vec128 vector_216;
    Vec128 vector_217;
    Vec128 vector_218;
    Vec128 vector_219;
    float amount_11;
    float amount_12;
    uint32 value_8;
    Vec128 vector_220;
    Vec128 vector_221;
    Vec128 vector_222;
    Vec128 vector_223;
    Vec128 vector_224;
    Vec128 vector_225;
    Vec128 vector_226;
    Vec128 vector_227;
    float amount_13;
    Vec128 vector_228;
    Vec128 vector_229;
    Vec128 vector_230;
    float amount_14;
    Vec128 vector_231;
    float amount_15;
    Vec128 vector_232;
    Vec128 vector_233;
    Vec128 vector_234;
    Vec128 vector_235;
    Vec128 vector_236;
    Vec128 vector_237;
    Vec128 vector_238;
    Vec128 vector_239;
    Vec128 vector_240;
    Vec128 vector_241;
    Vec128 vector_242;
    Vec128 vector_243;
    Vec128 vector_244;
    Vec128 vector_245;
    Vec128 vector_246;
    Vec128 vector_247;
    Vec128 vector_248;
    Vec128 vector_249;
    Vec128 vector_250;
    Vec128 vector_251;
    Vec128 vector_252;
    Vec128 vector_253;
    Vec128 vector_254;
    Vec128 vector_255;
    Vec128 vector_256;
    Vec128 vector_257;
    Vec128 vector_258;
    Vec128 vector_259;
    int value_9;
    Vec128 vector_260;
    int value_10;
    int value_11;
    int value_12;
    Vec128 vector_261;
    int value_13;
    int value_14;
    Vec128 vector_262;
    int value_15;
    Vec128 vector_263;
    Vec128 vector_264;
    Vec128 vector_265;
    Vec128 vector_266;
    Vec128 vector_267;
    Vec128 vector_268;
    Vec128 vector_269;
    Vec128 vector_270;
    Vec128 vector_271;
    Vec128 vector_272;
    Vec128 vector_273;
    Vec128 vector_274;
    Vec128 vector_275;
    Vec128 vector_276;
    Vec128 vector_277;
    Vec128 vector_278;
    Vec128 vector_279;
    Vec128 vector_280;
    Vec128 vector_281;
    int value_16;
    Vec128 vector_282;
    uint32 value_17;
    Vec128 vector_283;
    uint32 value_18;
    Vec128 vector_284;
    Vec128 vector_285;
    Vec128 vector_286;
    int128 wide_1;
    Vec128 vector_287;
    Vec128 vector_288;
    Vec128 vector_289;
    Vec128 vector_290;
    Vec128 vector_291;
    Vec128 vector_292;
    Vec128 vector_293;
    Vec128 vector_294;
    Vec128 vector_295;
    Vec128 vector_296;
    Vec128 vector_297;
    Vec128 vector_298;
    Vec128 vector_299;
    Vec128 vector_300;
    Vec128 vector_301;
    Vec128 vector_302;
    Vec128 vector_303;
    Vec128 vector_304;
    Vec128 vector_305;
    Vec128 buffer_1[7];

    memcpy_import();
    vector_1 = mm_load_si128(&vector_304);
    vector_2 = mm_load_si128(&vector_305);
    si128 = mm_load_si128(buffer_1);
    vector_263 = (Vec128)mm_load_si128(&vector_303);
    vector_3 = vector_2;
    vector_4 = vector_1;
    vector_5 = mm_load_si128((const Vec128 *)&block_16c1d0);
    vector_6 = mm_and_si128(mm_srli_epi32((Vec128)vector_263, 0x10u), vector_5);
    vector_7 = mm_and_si128(mm_srli_epi32(vector_1, 0x10u), vector_5);
    vector_8 = mm_and_si128(mm_srli_epi32(vector_2, 0x10u), vector_5);
    vector_9 = mm_and_si128(mm_srli_epi32(si128, 0x10u), vector_5);
    vector_10 = mm_and_si128(mm_srli_epi32((Vec128)vector_263, 8u), vector_5);
    vector_11 = mm_and_si128(mm_srli_epi32(vector_1, 8u), vector_5);
    vector_12 = mm_and_si128(mm_srli_epi32(vector_2, 8u), vector_5);
    vector_13 = mm_and_si128(mm_srli_epi32(si128, 8u), vector_5);
    vector_264 = (Vec128)mm_and_si128((Vec128)vector_263, vector_5);
    vector_14 = mm_and_si128(vector_1, vector_5);
    vector_15 = mm_and_si128(vector_2, vector_5);
    vector_16 = si128;
    vector_17 = mm_and_si128(si128, vector_5);
    vector_263 = mm_cvtepi32_ps(mm_srli_epi32(mm_load_si128((const Vec128 *)&vector_263), 0x18u));
    vector_267 = mm_cvtepi32_ps(mm_srli_epi32(vector_3, 0x18u));
    vector_18 = mm_min_ps(vector_263, vector_267);
    vector_270 = mm_cvtepi32_ps(mm_srli_epi32(vector_4, 0x18u));
    vector_266 = mm_cvtepi32_ps(mm_srli_epi32(vector_16, 0x18u));
    vector_19 = mm_min_ps(vector_270, vector_266);
    vector_20 = mm_min_ps(vector_19, vector_18);
    vector_21 = mm_cmpunord_ps(vector_18, vector_18);
    vector_22 = mm_or_ps(mm_andnot_ps(vector_21, vector_20), mm_and_ps(vector_19, vector_21));
    vector_23 = (Vec128)mm_shuffle_epi32((Vec128)vector_22, 238);
    vector_24 = mm_min_ps(vector_23, vector_22);
    vector_25 = mm_cmpunord_ps(vector_22, vector_22);
    vector_26 = (Vec128)mm_or_ps(mm_andnot_ps(vector_25, vector_24), (Vec128)mm_and_si128((Vec128)vector_23, (Vec128)vector_25));
    fminf_2 = fminf(*(float *)vector_26.m128i_i32, *(float *)mm_shuffle_epi32(vector_26, 85).m128i_i32);
    value_1 = AT(uint32, arg_1, 32);
    vector_27 = mm_cvtepi32_ps(vector_9);
    vector_275 = mm_cvtepi32_ps(vector_8);
    vector_28 = mm_cvtepi32_ps(vector_7);
    vector_29 = mm_cvtepi32_ps(vector_6);
    vector_30 = mm_cvtepi32_ps(vector_13);
    vector_31 = mm_cvtepi32_ps(vector_12);
    vector_32 = mm_cvtepi32_ps(vector_11);
    vector_33 = mm_cvtepi32_ps(vector_10);
    vector_34 = mm_cvtepi32_ps(vector_17);
    vector_35 = mm_cvtepi32_ps(vector_15);
    vector_36 = mm_cvtepi32_ps(vector_14);
    vector_37 = mm_cvtepi32_ps((Vec128)vector_264);
    vector_38 = mm_loadu_si128((const Vec128 *)arg_1);
    vector_280 = (Vec128)mm_loadu_si128((const Vec128 *)(arg_1 + 16));
    if (fminf_2 >= *(float *)&int_16c898) {
        vector_265 = vector_34;
        vector_268 = vector_29;
        value_2 = vector_29.m128_u64[0];
        vector_49 = vector_267;
        vector_51 = vector_30;
        vector_52 = vector_275;
        vector_75 = vector_28;
        vector_74 = vector_33;
    } else {
        vector_274 = (Vec128)vector_38;
        vector_271 = vector_30;
        vector_264 = vector_36;
        vector_39 = vector_31;
        vector_40 = vector_29;
        vector_41 = vector_27;
        vector_42 = vector_32;
        vector_43 = mm_div_ps((Vec128)block_16b760, mm_max_ps(vector_270, (Vec128)block_16c3c0));
        vector_44 = mm_div_ps((Vec128)block_16b760, mm_max_ps(vector_267, (Vec128)block_16c3c0));
        vector_45 = mm_div_ps((Vec128)block_16b760, mm_max_ps(vector_266, (Vec128)block_16c3c0));
        vector_46 = mm_div_ps((Vec128)block_16b760, mm_max_ps(vector_263, (Vec128)block_16c3c0));
        vector_279 = mm_min_ps(mm_mul_ps(vector_28, vector_43), (Vec128)block_16b760);
        vector_272 = mm_min_ps(mm_mul_ps(vector_41, vector_45), (Vec128)block_16b760);
        vector_276 = mm_min_ps(mm_mul_ps(vector_42, vector_43), (Vec128)block_16b760);
        vector_277 = mm_min_ps(mm_mul_ps(vector_39, vector_44), (Vec128)block_16b760);
        vector_47 = mm_min_ps(mm_mul_ps(vector_30, vector_45), (Vec128)block_16b760);
        vector_278 = mm_min_ps(mm_mul_ps(vector_33, vector_46), (Vec128)block_16b760);
        vector_48 = mm_min_ps(mm_mul_ps(vector_264, vector_43), (Vec128)block_16b760);
        vector_273 = mm_min_ps(mm_mul_ps(vector_35, vector_44), (Vec128)block_16b760);
        vector_265 = mm_min_ps(mm_mul_ps(vector_34, vector_45), (Vec128)block_16b760);
        vector_269 = mm_min_ps(mm_mul_ps(vector_37, vector_46), (Vec128)block_16b760);
        vector_49 = vector_267;
        vector_50 = mm_add_ps(mm_add_ps(vector_270, vector_266), mm_add_ps(vector_263, vector_267));
        amount_1 = mm_shuffle_ps(vector_50, vector_50, 255).m128_f32[0] +
                   (float)(*(float *)mm_unpackhi_pd((Vec128)vector_50, (Vec128)vector_50).m128d_f64 +
                           (float)(mm_shuffle_ps(vector_50, vector_50, 85).m128_f32[0] + vector_50.m128_f32[0]));
        vector_268 = mm_min_ps(mm_mul_ps(vector_40, vector_46), (Vec128)block_16b760);
        value_2 = vector_268.m128_u64[0];
        vector_51 = vector_47;
        vector_52 = mm_min_ps(mm_mul_ps(vector_275, vector_44), (Vec128)block_16b760);
        vector_36 = vector_48;
        if (amount_1 <= 0.0 || fminf_2 > 0.0) {
            vector_37 = vector_269;
            vector_35 = vector_273;
            vector_31 = vector_277;
            vector_32 = vector_276;
            vector_27 = vector_272;
            vector_75 = vector_279;
            vector_74 = vector_278;
        } else {
            vector_53 = mm_cmpeq_ps(vector_263, (Vec128)0LL);
            vector_54 = mm_cmpeq_ps(vector_270, (Vec128)0LL);
            vector_264 = vector_48;
            vector_55 = mm_cmpeq_ps(vector_267, (Vec128)0LL);
            vector_56 = mm_cmpeq_ps((Vec128)0LL, vector_266);
            vector_57 = mm_andnot_ps(vector_55, vector_52);
            vector_58 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_52, vector_267), mm_mul_ps(vector_268, vector_263)),
                                  mm_add_ps(mm_mul_ps(vector_272, vector_266), mm_mul_ps(vector_279, vector_270)));
            amount_2 = *(float *)mm_unpackhi_pd((Vec128)vector_58, (Vec128)vector_58).m128d_f64 +
                       (float)(mm_shuffle_ps(vector_58, vector_58, 85).m128_f32[0] + vector_58.m128_f32[0]);
            vector_59 = mm_shuffle_ps(vector_58, vector_58, 255);
            vector_59.m128_f32[0] = (float)(vector_59.m128_f32[0] + amount_2) / amount_1;
            vector_60 = mm_shuffle_ps(vector_59, vector_59, 0);
            vector_271 = mm_or_ps(mm_andnot_ps(vector_56, vector_272), mm_and_ps(vector_60, vector_56));
            vector_275 = mm_or_ps(vector_57, mm_and_ps(vector_60, vector_55));
            vector_272 = mm_or_ps(mm_andnot_ps(vector_54, vector_279), mm_and_ps(vector_60, vector_54));
            vector_268 = mm_or_ps(mm_andnot_ps(vector_53, vector_268), mm_and_ps(vector_60, vector_53));
            vector_61 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_277, vector_267), mm_mul_ps(vector_278, vector_263)),
                                  mm_add_ps(mm_mul_ps(vector_51, vector_266), mm_mul_ps(vector_276, vector_270)));
            vector_57.m128_f32[0] = *(float *)mm_unpackhi_pd((Vec128)vector_61, (Vec128)vector_61).m128d_f64 +
                                    (float)(mm_shuffle_ps(vector_61, vector_61, 85).m128_f32[0] + vector_61.m128_f32[0]);
            vector_62 = mm_shuffle_ps(vector_61, vector_61, 255);
            vector_62.m128_f32[0] = (float)(vector_62.m128_f32[0] + vector_57.m128_f32[0]) / amount_1;
            vector_63 = mm_shuffle_ps(vector_62, vector_62, 0);
            vector_64 = mm_or_ps(mm_andnot_ps(vector_56, vector_51), mm_and_ps(vector_63, vector_56));
            vector_31 = mm_or_ps(mm_andnot_ps(vector_55, vector_277), mm_and_ps(vector_63, vector_55));
            vector_65 = mm_or_ps(mm_andnot_ps(vector_54, vector_276), mm_and_ps(vector_63, vector_54));
            vector_66 = mm_or_ps(mm_andnot_ps(vector_53, vector_278), mm_and_ps(vector_63, vector_53));
            vector_67 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_273, vector_267), mm_mul_ps(vector_269, vector_263)),
                                  mm_add_ps(mm_mul_ps(vector_265, vector_266), mm_mul_ps(vector_264, vector_270)));
            vector_63.m128_f32[0] = *(float *)mm_unpackhi_pd((Vec128)vector_67, (Vec128)vector_67).m128d_f64 +
                                    (float)(mm_shuffle_ps(vector_67, vector_67, 85).m128_f32[0] + vector_67.m128_f32[0]);
            vector_68 = mm_shuffle_ps(vector_67, vector_67, 255);
            vector_68.m128_f32[0] = (float)(vector_68.m128_f32[0] + vector_63.m128_f32[0]) / amount_1;
            vector_69 = mm_shuffle_ps(vector_68, vector_68, 0);
            vector_70 = mm_or_ps(mm_andnot_ps(vector_56, vector_265), mm_and_ps(vector_69, vector_56));
            vector_71 = mm_or_ps(mm_andnot_ps(vector_55, vector_273), mm_and_ps(vector_69, vector_55));
            vector_72 = mm_or_ps(mm_andnot_ps(vector_53, vector_269), mm_and_ps(vector_69, vector_53));
            vector_73 = mm_load_si128((const Vec128 *)&vector_268);
            value_2 = vector_73.m128i_i64[0];
            vector_74 = vector_66;
            vector_36 = mm_or_ps(mm_andnot_ps(vector_54, vector_264), mm_and_ps(vector_69, vector_54));
            vector_35 = vector_71;
            vector_265 = vector_70;
            vector_32 = vector_65;
            vector_49 = vector_267;
            vector_51 = vector_64;
            vector_37 = vector_72;
            vector_268 = (Vec128)vector_73;
            vector_75 = vector_272;
            vector_52 = vector_275;
            vector_27 = vector_271;
        }
        vector_38 = mm_load_si128((const Vec128 *)&vector_274);
    }
    vector_76 = mm_shuffle_epi32(vector_38, 0);
    if (mm_movemask_ps(
            (Vec128)mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(mm_unpacklo_epi64(mm_cvtsi32_si128(value_1), vector_38), 168), vector_38),
                                 mm_cmpeq_epi32(mm_load_si128((const Vec128 *)&vector_280), vector_76))) == 0xF &&
        (uint8)mm_movemask_ps((Vec128)mm_cmpeq_epi32(vector_76, mm_loadu_si128((const Vec128 *)(arg_1 + 36)))) == 0xF &&
        (value_3 = mm_cvtsi128_si32(vector_38), value_3 == AT(uint32, arg_1, 52)) && value_3 == AT(uint32, arg_1, 56) &&
        value_3 == AT(uint32, arg_1, 60)) {
        vector_77 = mm_shuffle_ps(mm_movelh_ps(vector_74, (Vec128)(uint64)value_2), mm_movelh_ps(vector_263, vector_37), 34);
        vector_78 = 0;
        vector_281 = 0;
        if (vector_263.m128_f32[0] >= *(float *)&textures_int_16c614) {
            amount_4 = *(float *)&textures_int_16c844;
        } else {
            vector_78 = 0;
            vector_79 = mm_cvttps_epi32(mm_max_ps(
                mm_min_ps(mm_add_ps(mm_mul_ps(vector_77, (Vec128)block_16c150), (Vec128)block_16c150), (Vec128)textures_block_16c1f0),
                (Vec128)0LL));
            vector_80 = mm_cvtepi32_ps(vector_79);
            vector_81 = mm_sub_ps(vector_77, mm_add_ps(mm_add_ps(vector_80, vector_80), (Vec128)0LL));
            vector_82 = mm_mul_ps(vector_81, vector_81);
            amount_3 = mm_shuffle_ps(vector_82, vector_82, 255).m128_f32[0] +
                       (float)(*(float *)mm_unpackhi_pd((Vec128)vector_82, (Vec128)vector_82).m128d_f64 +
                               (float)(mm_shuffle_ps(vector_82, vector_82, 85).m128_f32[0] + vector_82.m128_f32[0]));
            amount_4 = *(float *)&textures_int_16c844;
            if (*(float *)&textures_int_16c844 > amount_3) {
                amount_4 = amount_3;
                vector_78 = (Vec128)vector_79;
            }
        }
        value_5 = 0;
        if (*(float *)&int_16c700 < vector_263.m128_f32[0]) {
            vector_127 = mm_cvttps_epi32(
                mm_max_ps(mm_min_ps(mm_add_ps(mm_mul_ps(mm_add_ps((Vec128)textures_block_16b2c0, vector_77), (Vec128)block_16c150),
                                              (Vec128)block_16c150),
                                    (Vec128)textures_block_16c1f0),
                          (Vec128)0LL));
            vector_128 = mm_cvtepi32_ps(vector_127);
            vector_129 = mm_sub_ps(vector_77, mm_add_ps(mm_add_ps(vector_128, vector_128), (Vec128)block_16c3c0));
            vector_130 = mm_mul_ps(vector_129, vector_129);
            if (amount_4 > (float)(mm_shuffle_ps(vector_130, vector_130, 255).m128_f32[0] +
                                   (float)(*(float *)mm_unpackhi_pd((Vec128)vector_130, (Vec128)vector_130).m128d_f64 +
                                           (float)(mm_shuffle_ps(vector_130, vector_130, 85).m128_f32[0] + vector_130.m128_f32[0])))) {
                value_5 = 1;
                vector_78 = (Vec128)vector_127;
            }
        }
        vector_287 = vector_78;
        vector_288.m128_i32[0] = value_5;
        vector_262 = vector_78;
        value_15 = value_5;
        arg_1 = (int64)&vector_281;
    } else {
        vector_83 = vector_51;
        vector_84 = mm_add_ps(mm_add_ps(vector_75, vector_27), mm_add_ps(vector_268, vector_52));
        vector_85 = mm_add_ps(mm_add_ps(vector_32, vector_83), mm_add_ps(vector_74, vector_31));
        vector_86 = mm_add_ps(mm_add_ps(vector_36, vector_265), mm_add_ps(vector_37, vector_35));
        vector_269 = vector_37;
        vector_87 = vector_32;
        vector_88 = mm_add_ps(mm_add_ps(vector_270, vector_266), mm_add_ps(vector_263, vector_49));
        vector_89 = mm_mul_ps(
            mm_add_ps(
                mm_shuffle_ps(mm_shuffle_ps(vector_85, vector_84, 51), mm_shuffle_ps(vector_88, vector_86, 255), 34),
                mm_add_ps(
                    mm_shuffle_ps(mm_unpackhi_ps(vector_84, vector_85), (Vec128)mm_unpackhi_pd((Vec128)vector_88, (Vec128)vector_86), 36),
                    mm_add_ps(mm_shuffle_ps(mm_shuffle_ps(vector_85, vector_84, 17), mm_shuffle_ps(vector_88, vector_86, 85), 34),
                              mm_shuffle_ps(mm_unpacklo_ps(vector_84, vector_85), mm_movelh_ps(vector_88, vector_86), 36)))),
            (Vec128)block_16bf50);
        vector_90 = mm_shuffle_ps(vector_89, vector_89, 0);
        vector_272 = mm_sub_ps(vector_27, vector_90);
        vector_290 = vector_272;
        vector_275 = mm_sub_ps(vector_52, vector_90);
        vector_289 = vector_275;
        vector_279 = mm_sub_ps(vector_75, vector_90);
        vector_288 = vector_279;
        vector_268 = mm_sub_ps(vector_268, vector_90);
        vector_287 = vector_268;
        vector_286 = mm_shuffle_ps(vector_89, vector_89, 85);
        vector_271 = mm_sub_ps(vector_83, vector_286);
        vector_294 = vector_271;
        vector_277 = mm_sub_ps(vector_31, vector_286);
        vector_293 = vector_277;
        vector_276 = mm_sub_ps(vector_87, vector_286);
        vector_292 = vector_276;
        vector_278 = mm_sub_ps(vector_74, vector_286);
        vector_291 = vector_278;
        vector_91 = mm_shuffle_ps(vector_89, vector_89, 170);
        vector_265 = mm_sub_ps(vector_265, vector_91);
        vector_298 = vector_265;
        vector_273 = mm_sub_ps(vector_35, vector_91);
        vector_297 = vector_273;
        vector_264 = mm_sub_ps(vector_36, vector_91);
        vector_296 = vector_264;
        vector_269 = mm_sub_ps(vector_269, vector_91);
        vector_295 = vector_269;
        vector_280 = vector_89;
        vector_274 = mm_shuffle_ps(vector_89, vector_89, 255);
        vector_266 = mm_sub_ps(vector_266, vector_274);
        vector_302 = vector_266;
        vector_267 = mm_sub_ps(vector_267, vector_274);
        vector_301 = vector_267;
        vector_270 = mm_sub_ps(vector_270, vector_274);
        vector_300 = vector_270;
        vector_263 = mm_sub_ps(vector_263, vector_274);
        vector_299 = vector_263;
        value_4 = 0;
        fmaxf_2 = 0.0;
        pointer_1 = &vector_287;
        value_2 = 0;
        do {
            fmaxf_3 = fmaxf_2;
            vector_92 = pointer_1[1];
            vector_93 = mm_xor_ps(vector_92, (Vec128)block_16c1e0);
            vector_94 = mm_xor_ps(pointer_1[3], (Vec128)block_16c1e0);
            vector_95 = mm_xor_ps(*pointer_1, (Vec128)block_16c1e0);
            vector_96 = mm_xor_ps(pointer_1[2], (Vec128)block_16c1e0);
            vector_97 = mm_min_ps(vector_96, vector_95);
            vector_98 = mm_cmpunord_ps(vector_95, vector_95);
            vector_99 = mm_or_ps(mm_andnot_ps(vector_98, vector_97), mm_and_ps(vector_96, vector_98));
            vector_100 = mm_min_ps(vector_94, vector_93);
            vector_101 = mm_cmpunord_ps(vector_93, vector_93);
            vector_102 = mm_or_ps(mm_andnot_ps(vector_101, vector_100), mm_and_ps(vector_94, vector_101));
            vector_103 = mm_min_ps(vector_102, vector_99);
            vector_104 = mm_cmpunord_ps(vector_99, vector_99);
            vector_105 = mm_or_ps(mm_andnot_ps(vector_104, vector_103), mm_and_ps(vector_102, vector_104));
            vector_106 = (Vec128)mm_shuffle_epi32((Vec128)vector_105, 238);
            vector_107 = mm_min_ps(vector_106, vector_105);
            vector_108 = mm_cmpunord_ps(vector_105, vector_105);
            vector_109 =
                (Vec128)mm_or_ps(mm_andnot_ps(vector_108, vector_107), (Vec128)mm_and_si128((Vec128)vector_106, (Vec128)vector_108));
            vector_110 = mm_cmpunord_ps(*pointer_1, *pointer_1);
            vector_111 = mm_or_ps(mm_andnot_ps(vector_110, mm_min_ps(pointer_1[2], *pointer_1)), mm_and_ps(pointer_1[2], vector_110));
            vector_112 = mm_min_ps(pointer_1[3], vector_92);
            vector_113 = mm_cmpunord_ps(vector_92, vector_92);
            vector_114 = mm_or_ps(mm_andnot_ps(vector_113, vector_112), mm_and_ps(pointer_1[3], vector_113));
            vector_115 = mm_min_ps(vector_114, vector_111);
            vector_116 = mm_cmpunord_ps(vector_111, vector_111);
            vector_117 = mm_or_ps(mm_andnot_ps(vector_116, vector_115), mm_and_ps(vector_114, vector_116));
            vector_118 = (Vec128)mm_shuffle_epi32((Vec128)vector_117, 238);
            vector_119 = mm_min_ps(vector_118, vector_117);
            vector_120 = mm_cmpunord_ps(vector_117, vector_117);
            vector_121 =
                (Vec128)mm_or_ps(mm_andnot_ps(vector_120, vector_119), (Vec128)mm_and_si128((Vec128)vector_118, (Vec128)vector_120));
            fmaxf_4 = AS_FLOAT(AS_UINT32(fminf(*(float *)vector_109.m128i_i32, *(float *)mm_shuffle_epi32(vector_109, 85).m128i_i32)) ^
                               block_16c1e0) -
                      fminf(*(float *)vector_121.m128i_i32, *(float *)mm_shuffle_epi32(vector_121, 85).m128i_i32);
            if (fmaxf_4 > fmaxf_3)
                value_2 = (uint32)value_4;
            fmaxf_2 = fmaxf(fmaxf_4, fmaxf_3);
            ++value_4;
            pointer_1 += 4;
        } while (value_4 != 4);
        if (*(float *)&int_16c594 <= fmaxf_2) {
            vector_131 = (Vec128)mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_2), 0), (Vec128)block_16b4c0),
                                              (Vec128)block_16c3c0);
            for (i = 1;; i = 0) {
                vector_132 = mm_shuffle_ps(vector_131, vector_131, 0);
                vector_133 = mm_shuffle_ps(vector_131, vector_131, 85);
                vector_134 = mm_mul_ps(vector_133, vector_276);
                vector_135 = mm_mul_ps(vector_133, vector_271);
                vector_136 = mm_add_ps(mm_mul_ps(vector_275, vector_132), mm_mul_ps(vector_133, vector_277));
                vector_137 = mm_add_ps(mm_mul_ps(vector_268, vector_132), mm_mul_ps(vector_133, vector_278));
                vector_138 = mm_add_ps(mm_mul_ps(vector_272, vector_132), vector_135);
                vector_139 = mm_add_ps(mm_mul_ps(vector_132, vector_279), vector_134);
                vector_140 = mm_shuffle_ps(vector_131, vector_131, 170);
                vector_141 = mm_add_ps(mm_mul_ps(vector_264, vector_140), vector_139);
                vector_142 = mm_add_ps(mm_mul_ps(vector_265, vector_140), vector_138);
                vector_143 = mm_add_ps(mm_mul_ps(vector_269, vector_140), vector_137);
                vector_144 = mm_shuffle_ps(vector_131, vector_131, 255);
                vector_145 = mm_add_ps(mm_mul_ps(vector_267, vector_144), mm_add_ps(mm_mul_ps(vector_140, vector_273), vector_136));
                vector_146 = mm_add_ps(mm_mul_ps(vector_263, vector_144), vector_143);
                vector_147 = mm_add_ps(mm_mul_ps(vector_266, vector_144), vector_142);
                vector_148 = mm_add_ps(mm_mul_ps(vector_144, vector_270), vector_141);
                vector_149 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_275, vector_145), mm_mul_ps(vector_268, vector_146)),
                                       mm_add_ps(mm_mul_ps(vector_272, vector_147), mm_mul_ps(vector_279, vector_148)));
                vector_150 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_277, vector_145), mm_mul_ps(vector_278, vector_146)),
                                       mm_add_ps(mm_mul_ps(vector_271, vector_147), mm_mul_ps(vector_276, vector_148)));
                vector_151 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_273, vector_145), mm_mul_ps(vector_269, vector_146)),
                                       mm_add_ps(mm_mul_ps(vector_265, vector_147), mm_mul_ps(vector_264, vector_148)));
                vector_152 = mm_add_ps(mm_add_ps(mm_mul_ps(vector_145, vector_267), mm_mul_ps(vector_146, vector_263)),
                                       mm_add_ps(mm_mul_ps(vector_147, vector_266), mm_mul_ps(vector_148, vector_270)));
                vector_153 = mm_add_ps(
                    mm_shuffle_ps(mm_shuffle_ps(vector_150, vector_149, 51), mm_shuffle_ps(vector_152, vector_151, 255), 34),
                    mm_add_ps(
                        mm_shuffle_ps(mm_unpackhi_ps(vector_149, vector_150),
                                      (Vec128)mm_unpackhi_pd((Vec128)vector_152, (Vec128)vector_151), 36),
                        mm_add_ps(mm_shuffle_ps(mm_shuffle_ps(vector_150, vector_149, 17), mm_shuffle_ps(vector_152, vector_151, 85), 34),
                                  mm_shuffle_ps(mm_unpacklo_ps(vector_149, vector_150), mm_movelh_ps(vector_152, vector_151), 36))));
                vector_142.m128_i32[0] = mm_shuffle_ps(vector_153, vector_153, 85).m128_u32[0];
                vector_136.m128_f32[0] = *(float *)mm_unpackhi_pd((Vec128)vector_153, (Vec128)vector_153).m128d_f64;
                vector_142.m128_f32[0] = fmaxf(AS_FLOAT(vector_136.m128_i32[0] ^ block_16c1e0), vector_136.m128_f32[0]) +
                                         (float)(fmaxf(AS_FLOAT(vector_142.m128_i32[0] ^ block_16c1e0), vector_142.m128_f32[0]) +
                                                 (float)(fmaxf(AS_FLOAT(vector_153.m128_i32[0] ^ block_16c1e0), vector_153.m128_f32[0]) +
                                                         *(float *)&int_16c598));
                vector_154 = mm_shuffle_ps(vector_153, vector_153, 255);
                vector_155 = mm_xor_ps(vector_154, (Vec128)block_16c1e0);
                vector_155.m128_f32[0] = fmaxf(vector_155.m128_f32[0], vector_154.m128_f32[0]) + vector_142.m128_f32[0];
                if (*(float *)&textures_int_16c97c > vector_155.m128_f32[0])
                    break;
                vector_131 = mm_div_ps(vector_153, mm_shuffle_ps(vector_155, vector_155, 0));
                if ((i & 1) == 0) {
                    vector_156 = mm_shuffle_ps(vector_131, vector_131, 0);
                    vector_157 = mm_shuffle_ps(vector_131, vector_131, 85);
                    vector_158 = mm_add_ps(mm_mul_ps(vector_279, vector_156), mm_mul_ps(vector_157, vector_276));
                    vector_159 = mm_shuffle_ps(vector_131, vector_131, 170);
                    vector_160 = mm_add_ps(mm_mul_ps(vector_265, vector_159),
                                           mm_add_ps(mm_mul_ps(vector_156, vector_272), mm_mul_ps(vector_157, vector_271)));
                    vector_161 = mm_shuffle_ps(vector_131, vector_131, 255);
                    vector_162 = mm_add_ps(mm_mul_ps(vector_263, vector_161),
                                           mm_add_ps(mm_mul_ps(vector_159, vector_269),
                                                     mm_add_ps(mm_mul_ps(vector_268, vector_156), mm_mul_ps(vector_157, vector_278))));
                    vector_163 = mm_add_ps(mm_mul_ps(vector_267, vector_161),
                                           mm_add_ps(mm_mul_ps(vector_273, vector_159),
                                                     mm_add_ps(mm_mul_ps(vector_275, vector_156), mm_mul_ps(vector_157, vector_277))));
                    vector_164 = mm_add_ps(mm_mul_ps(vector_270, vector_161), mm_add_ps(mm_mul_ps(vector_264, vector_159), vector_158));
                    vector_165 = mm_add_ps(mm_mul_ps(vector_161, vector_266), vector_160);
                    vector_166 = mm_mul_ps(vector_131, vector_131);
                    vector_160.m128_f32[0] = *(float *)mm_unpackhi_pd((Vec128)vector_166, (Vec128)vector_166).m128d_f64 +
                                             (float)(mm_shuffle_ps(vector_166, vector_166, 85).m128_f32[0] + vector_166.m128_f32[0]);
                    vector_167 = mm_shuffle_ps(vector_166, vector_166, 255);
                    vector_167.m128_f32[0] = vector_167.m128_f32[0] + vector_160.m128_f32[0];
                    vector_168 = mm_shuffle_ps(vector_167, vector_167, 0);
                    vector_169 = mm_div_ps(vector_165, vector_168);
                    vector_170 = mm_div_ps(vector_164, vector_168);
                    vector_171 = mm_div_ps(vector_163, vector_168);
                    vector_172 = mm_div_ps(vector_162, vector_168);
                    vector_173 = mm_cmpunord_ps(vector_172, vector_172);
                    vector_174 = mm_or_ps(mm_andnot_ps(vector_173, mm_min_ps(vector_171, vector_172)), mm_and_ps(vector_171, vector_173));
                    vector_175 = mm_cmpunord_ps(vector_170, vector_170);
                    vector_176 = mm_or_ps(mm_andnot_ps(vector_175, mm_min_ps(vector_169, vector_170)), mm_and_ps(vector_169, vector_175));
                    vector_177 = mm_min_ps(vector_176, vector_174);
                    vector_178 = mm_cmpunord_ps(vector_174, vector_174);
                    vector_179 = mm_or_ps(mm_andnot_ps(vector_178, vector_177), mm_and_ps(vector_176, vector_178));
                    vector_180 = (Vec128)mm_shuffle_epi32((Vec128)vector_179, 238);
                    vector_181 = mm_min_ps(vector_180, vector_179);
                    vector_182 = mm_cmpunord_ps(vector_179, vector_179);
                    vector_183 =
                        mm_or_ps(mm_andnot_ps(vector_182, vector_181), (Vec128)mm_and_si128((Vec128)vector_180, (Vec128)vector_182));
                    vector_183.m128_f32[0] = fminf(vector_183.m128_f32[0], *(float *)mm_shuffle_epi32((Vec128)vector_183, 85).m128i_i32);
                    vector_184 = vector_280;
                    vector_185 = 0;
                    vector_186 = mm_max_ps(mm_min_ps(mm_add_ps(mm_mul_ps(mm_shuffle_ps(vector_183, vector_183, 0), vector_131), vector_280),
                                                     (Vec128)block_16b760),
                                           (Vec128)0LL);
                    amount_7 = mm_shuffle_ps(vector_186, vector_186, 255).m128_f32[0];
                    if (amount_7 >= *(float *)&textures_int_16c614) {
                        amount_9 = *(float *)&textures_int_16c844;
                    } else {
                        vector_187 = mm_cvttps_epi32(
                            mm_max_ps(mm_min_ps(mm_add_ps(mm_mul_ps(vector_186, (Vec128)block_16c150), (Vec128)block_16c150),
                                                (Vec128)textures_block_16c1f0),
                                      (Vec128)0LL));
                        vector_188 = mm_cvtepi32_ps(vector_187);
                        vector_189 = mm_sub_ps(vector_186, mm_add_ps(mm_add_ps(vector_188, vector_188), (Vec128)0LL));
                        vector_190 = mm_mul_ps(vector_189, vector_189);
                        amount_8 = mm_shuffle_ps(vector_190, vector_190, 255).m128_f32[0] +
                                   (float)(*(float *)mm_unpackhi_pd((Vec128)vector_190, (Vec128)vector_190).m128d_f64 +
                                           (float)(mm_shuffle_ps(vector_190, vector_190, 85).m128_f32[0] + vector_190.m128_f32[0]));
                        amount_9 = *(float *)&textures_int_16c844;
                        if (*(float *)&textures_int_16c844 > amount_8) {
                            amount_9 = amount_8;
                            vector_185 = (Vec128)vector_187;
                        }
                    }
                    value_7 = 0;
                    if (*(float *)&int_16c700 < amount_7) {
                        vector_195 = mm_cvttps_epi32(mm_max_ps(
                            mm_min_ps(mm_add_ps(mm_mul_ps(mm_add_ps((Vec128)textures_block_16b2c0, vector_186), (Vec128)block_16c150),
                                                (Vec128)block_16c150),
                                      (Vec128)textures_block_16c1f0),
                            (Vec128)0LL));
                        vector_196 = mm_cvtepi32_ps(vector_195);
                        vector_197 = mm_sub_ps(vector_186, mm_add_ps(mm_add_ps(vector_196, vector_196), (Vec128)block_16c3c0));
                        vector_198 = mm_mul_ps(vector_197, vector_197);
                        if (amount_9 >
                            (float)(mm_shuffle_ps(vector_198, vector_198, 255).m128_f32[0] +
                                    (float)(*(float *)mm_unpackhi_pd((Vec128)vector_198, (Vec128)vector_198).m128d_f64 +
                                            (float)(mm_shuffle_ps(vector_198, vector_198, 85).m128_f32[0] + vector_198.m128_f32[0])))) {
                            value_7 = 1;
                            vector_185 = (Vec128)vector_195;
                        }
                    }
                    vector_199 = mm_xor_ps(vector_171, (Vec128)block_16c1e0);
                    vector_200 = mm_xor_ps(vector_172, (Vec128)block_16c1e0);
                    vector_201 = mm_xor_ps(vector_169, (Vec128)block_16c1e0);
                    vector_202 = mm_xor_ps(vector_170, (Vec128)block_16c1e0);
                    vector_203 = mm_cmpunord_ps(vector_202, vector_202);
                    vector_204 = mm_cmpunord_ps(vector_200, vector_200);
                    vector_205 = mm_or_ps(mm_andnot_ps(vector_204, mm_min_ps(vector_199, vector_200)), mm_and_ps(vector_199, vector_204));
                    vector_206 = mm_or_ps(mm_andnot_ps(vector_203, mm_min_ps(vector_201, vector_202)), mm_and_ps(vector_201, vector_203));
                    vector_207 = mm_min_ps(vector_206, vector_205);
                    vector_208 = mm_cmpunord_ps(vector_205, vector_205);
                    vector_209 = mm_or_ps(mm_andnot_ps(vector_208, vector_207), mm_and_ps(vector_206, vector_208));
                    vector_210 = (Vec128)mm_shuffle_epi32((Vec128)vector_209, 238);
                    vector_211 = mm_min_ps(vector_210, vector_209);
                    vector_212 = mm_cmpunord_ps(vector_209, vector_209);
                    vector_213 =
                        mm_or_ps(mm_andnot_ps(vector_212, vector_211), (Vec128)mm_and_si128((Vec128)vector_210, (Vec128)vector_212));
                    vector_213.m128_f32[0] = fminf(vector_213.m128_f32[0], *(float *)mm_shuffle_epi32((Vec128)vector_213, 85).m128i_i32);
                    vector_214 = 0;
                    vector_215 = mm_max_ps(mm_min_ps(mm_sub_ps(vector_280, mm_mul_ps(mm_shuffle_ps(vector_213, vector_213, 0), vector_131)),
                                                     (Vec128)block_16b760),
                                           (Vec128)0LL);
                    amount_10 = mm_shuffle_ps(vector_215, vector_215, 255).m128_f32[0];
                    if (amount_10 >= *(float *)&textures_int_16c614) {
                        amount_12 = *(float *)&textures_int_16c844;
                    } else {
                        vector_216 = mm_cvttps_epi32(
                            mm_max_ps(mm_min_ps(mm_add_ps(mm_mul_ps(vector_215, (Vec128)block_16c150), (Vec128)block_16c150),
                                                (Vec128)textures_block_16c1f0),
                                      (Vec128)0LL));
                        vector_217 = mm_cvtepi32_ps(vector_216);
                        vector_218 = mm_sub_ps(vector_215, mm_add_ps(mm_add_ps(vector_217, vector_217), (Vec128)0LL));
                        vector_219 = mm_mul_ps(vector_218, vector_218);
                        amount_11 = mm_shuffle_ps(vector_219, vector_219, 255).m128_f32[0] +
                                    (float)(*(float *)mm_unpackhi_pd((Vec128)vector_219, (Vec128)vector_219).m128d_f64 +
                                            (float)(mm_shuffle_ps(vector_219, vector_219, 85).m128_f32[0] + vector_219.m128_f32[0]));
                        amount_12 = *(float *)&textures_int_16c844;
                        if (*(float *)&textures_int_16c844 > amount_11) {
                            amount_12 = amount_11;
                            vector_214 = (Vec128)vector_216;
                        }
                    }
                    value_8 = 0;
                    if (*(float *)&int_16c700 < amount_10) {
                        vector_220 = mm_cvttps_epi32(mm_max_ps(
                            mm_min_ps(mm_add_ps(mm_mul_ps(mm_add_ps((Vec128)textures_block_16b2c0, vector_215), (Vec128)block_16c150),
                                                (Vec128)block_16c150),
                                      (Vec128)textures_block_16c1f0),
                            (Vec128)0LL));
                        vector_221 = mm_cvtepi32_ps(vector_220);
                        vector_222 = mm_sub_ps(vector_215, mm_add_ps(mm_add_ps(vector_221, vector_221), (Vec128)block_16c3c0));
                        vector_223 = mm_mul_ps(vector_222, vector_222);
                        if (amount_12 >
                            (float)(mm_shuffle_ps(vector_223, vector_223, 255).m128_f32[0] +
                                    (float)(*(float *)mm_unpackhi_pd((Vec128)vector_223, (Vec128)vector_223).m128d_f64 +
                                            (float)(mm_shuffle_ps(vector_223, vector_223, 85).m128_f32[0] + vector_223.m128_f32[0])))) {
                            value_8 = 1;
                            vector_214 = (Vec128)vector_220;
                        }
                    }
                    vector_224 = (Vec128)mm_unpacklo_ps(vector_214, vector_185);
                    vector_225 = mm_shuffle_epi32(vector_224, 238);
                    vector_226 = mm_unpacklo_epi32(mm_cvtsi32_si128(value_8), mm_cvtsi32_si128(value_7));
                    vector_227 = mm_cvtepi32_ps(mm_or_si128(mm_add_epi32(vector_224, vector_224), vector_226));
                    vector_285 = mm_shuffle_ps(vector_227, vector_227, 85);
                    vector_227.m128_f32[0] = vector_227.m128_f32[0] - vector_285.m128_f32[0];
                    vector_228 = mm_cvtepi32_ps(mm_or_si128(mm_add_epi32(vector_225, vector_225), vector_226));
                    amount_13 = mm_shuffle_ps(vector_228, vector_228, 85).m128_f32[0];
                    vector_228.m128_f32[0] = vector_228.m128_f32[0] - amount_13;
                    vector_229 = (Vec128)mm_unpackhi_ps(vector_214, vector_185);
                    vector_230 = mm_shuffle_epi32(vector_229, 238);
                    vector_231 = mm_cvtepi32_ps(mm_or_si128(mm_add_epi32(vector_229, vector_229), vector_226));
                    amount_14 = mm_shuffle_ps(vector_231, vector_231, 85).m128_f32[0];
                    vector_231.m128_f32[0] = vector_231.m128_f32[0] - amount_14;
                    vector_232 = mm_cvtepi32_ps(mm_or_si128(mm_add_epi32(vector_230, vector_230), vector_226));
                    amount_15 = mm_shuffle_ps(vector_232, vector_232, 85).m128_f32[0];
                    vector_232.m128_f32[0] = vector_232.m128_f32[0] - amount_15;
                    vector_233 = vector_232;
                    vector_233.m128_f32[0] = (float)(vector_232.m128_f32[0] * vector_232.m128_f32[0]) +
                                             (float)((float)(vector_231.m128_f32[0] * vector_231.m128_f32[0]) +
                                                     (float)((float)(vector_228.m128_f32[0] * vector_228.m128_f32[0]) +
                                                             (float)((float)(vector_227.m128_f32[0] * vector_227.m128_f32[0]) + 0.0)));
                    vector_262 = 0;
                    if (vector_233.m128_f32[0] > 0.0) {
                        vector_234 = vector_274;
                        vector_234.m128_f32[0] = vector_274.m128_f32[0] - amount_15;
                        vector_235 = mm_shuffle_ps(vector_234, vector_234, 0);
                        vector_266 = mm_add_ps(vector_266, vector_235);
                        vector_274 = vector_185;
                        vector_236 = mm_add_ps(vector_267, vector_235);
                        vector_284 = vector_233;
                        vector_267 = vector_214;
                        vector_237 = mm_add_ps(vector_270, vector_235);
                        vector_263 = mm_add_ps(vector_263, vector_235);
                        vector_238 = (Vec128)mm_unpackhi_pd((Vec128)vector_280, (Vec128)vector_280);
                        vector_238.m128_f32[0] = vector_238.m128_f32[0] - amount_14;
                        vector_239 = mm_shuffle_ps(vector_238, vector_238, 0);
                        vector_269 = mm_add_ps(vector_269, vector_239);
                        vector_265 = mm_add_ps(vector_265, vector_239);
                        vector_240 = vector_286;
                        vector_240.m128_f32[0] = vector_286.m128_f32[0] - amount_13;
                        vector_241 = mm_shuffle_ps(vector_240, vector_240, 0);
                        vector_271 = mm_add_ps(vector_271, vector_241);
                        vector_184.m128_f32[0] = vector_280.m128_f32[0] - vector_285.m128_f32[0];
                        vector_242 = mm_shuffle_ps(vector_184, vector_184, 0);
                        vector_243 = mm_shuffle_ps(vector_227, vector_227, 0);
                        vector_244 = mm_shuffle_ps(vector_228, vector_228, 0);
                        vector_245 = mm_shuffle_ps(vector_231, vector_231, 0);
                        vector_246 = mm_add_ps(mm_mul_ps(mm_add_ps(vector_273, vector_239), vector_245),
                                               mm_add_ps(mm_mul_ps(mm_add_ps(vector_277, vector_241), vector_244),
                                                         mm_add_ps(mm_mul_ps(mm_add_ps(vector_275, vector_242), vector_243), (Vec128)0LL)));
                        vector_247 = mm_add_ps(mm_mul_ps(mm_add_ps(vector_264, vector_239), vector_245),
                                               mm_add_ps(mm_mul_ps(mm_add_ps(vector_276, vector_241), vector_244),
                                                         mm_add_ps(mm_mul_ps(mm_add_ps(vector_279, vector_242), vector_243), (Vec128)0LL)));
                        vector_248 = mm_shuffle_ps(vector_232, vector_232, 0);
                        vector_249 = mm_add_ps(
                            mm_mul_ps(vector_263, vector_248),
                            mm_add_ps(mm_mul_ps(vector_245, vector_269),
                                      mm_add_ps(mm_mul_ps(mm_add_ps(vector_278, vector_241), vector_244),
                                                mm_add_ps(mm_mul_ps(vector_243, mm_add_ps(vector_268, vector_242)), (Vec128)0LL))));
                        vector_250 = mm_add_ps(mm_mul_ps(vector_237, vector_248), vector_247);
                        vector_251 = mm_add_ps(mm_mul_ps(vector_236, vector_248), vector_246);
                        vector_252 = mm_add_ps(
                            mm_mul_ps(vector_248, vector_266),
                            mm_add_ps(mm_mul_ps(vector_265, vector_245),
                                      mm_add_ps(mm_mul_ps(vector_244, vector_271),
                                                mm_add_ps(mm_mul_ps(mm_add_ps(vector_272, vector_242), vector_243), (Vec128)0LL))));
                        vector_253 = (Vec128)(uint32)int_16c540;
                        vector_253.m128_f32[0] = *(float *)&int_16c540 / vector_233.m128_f32[0];
                        vector_254 = mm_shuffle_ps(vector_253, vector_253, 0);
                        vector_255 = mm_mul_ps(vector_252, vector_254);
                        vector_256 = mm_mul_ps(vector_251, vector_254);
                        vector_257 = mm_mul_ps(vector_250, vector_254);
                        vector_258 = mm_max_ps(
                            mm_min_ps(mm_add_ps(mm_mul_ps(vector_254, vector_249), (Vec128)block_16c150), (Vec128)textures_block_16c3d0),
                            (Vec128)0LL);
                        vector_259 =
                            mm_max_ps(mm_min_ps(mm_add_ps(vector_257, (Vec128)block_16c150), (Vec128)textures_block_16c3d0), (Vec128)0LL);
                        vector_264.m128_i32[0] = (int)mm_shuffle_ps(vector_259, vector_259, 85).m128_f32[0];
                        vector_265.m128_i32[0] = (int)*(float *)mm_unpackhi_pd((Vec128)vector_259, (Vec128)vector_259).m128d_f64;
                        value_9 = (int)vector_259.m128_f32[0];
                        vector_260 =
                            mm_max_ps(mm_min_ps(mm_add_ps(vector_256, (Vec128)block_16c150), (Vec128)textures_block_16c3d0), (Vec128)0LL);
                        value_10 = (int)mm_shuffle_ps(vector_259, vector_259, 255).m128_f32[0];
                        vector_214 = vector_267;
                        value_11 = (int)mm_shuffle_ps(vector_260, vector_260, 85).m128_f32[0];
                        value_12 = (int)*(float *)mm_unpackhi_pd((Vec128)vector_260, (Vec128)vector_260).m128d_f64;
                        vector_261 =
                            mm_max_ps(mm_min_ps(mm_add_ps(vector_255, (Vec128)block_16c150), (Vec128)textures_block_16c3d0), (Vec128)0LL);
                        vector_263.m128_i32[0] = value_7;
                        vector_262.m128_i8[0] = textures_data_16ca80[vector_258.m128_f32[0]];
                        value_13 = (int)vector_260.m128_f32[0];
                        value_14 = (int)mm_shuffle_ps(vector_260, vector_260, 255).m128_f32[0];
                        vector_185 = vector_274;
                        vector_262.m128_i8[1] = textures_data_16ca80[mm_shuffle_ps(vector_258, vector_258, 85).m128_f32[0]];
                        vector_262.m128_i8[2] =
                            textures_data_16ca80[*(float *)mm_unpackhi_pd((Vec128)vector_258, (Vec128)vector_258).m128d_f64];
                        vector_262.m128_i8[3] = textures_data_16ca80[mm_shuffle_ps(vector_258, vector_258, 255).m128_f32[0]];
                        pointer_1 = (Vec128 *)(uint32)(int)mm_shuffle_ps(vector_261, vector_261, 255).m128_f32[0];
                        vector_262.m128_i8[4] = textures_data_16ca80[value_9];
                        vector_262.m128_i8[5] = textures_data_16ca80[vector_264.m128_i32[0]];
                        vector_262.m128_i8[6] = textures_data_16ca80[vector_265.m128_i32[0]];
                        vector_262.m128_i8[7] = textures_data_16ca80[value_10];
                        vector_262.m128_i8[8] = textures_data_16ca80[value_13];
                        vector_262.m128_i8[9] = textures_data_16ca80[value_11];
                        vector_262.m128_i8[10] = textures_data_16ca80[value_12];
                        vector_262.m128_i8[11] = textures_data_16ca80[value_14];
                        value_2 = textures_data_16ca80[vector_261.m128_f32[0]];
                        vector_262.m128_i8[12] = textures_data_16ca80[vector_261.m128_f32[0]];
                        vector_262.m128_i8[13] = textures_data_16ca80[mm_shuffle_ps(vector_261, vector_261, 85).m128_f32[0]];
                        vector_262.m128_i8[14] =
                            textures_data_16ca80[*(float *)mm_unpackhi_pd((Vec128)vector_261, (Vec128)vector_261).m128d_f64];
                        vector_262.m128_i8[15] = textures_data_16ca80[(int)pointer_1];
                    }
                    vector_282 = vector_185;
                    value_17 = value_7;
                    vector_283 = vector_214;
                    value_18 = value_8;
                    arg_1 = (int64)&vector_262;
                    return finish_bc_block_indices(*(int128 *)&arg_1, *(int128 *)&pointer_1);
                }
            }
        }
        vector_122 = 0;
        wide_1 = 0;
        if (vector_274.m128_f32[0] >= *(float *)&textures_int_16c614) {
            amount_6 = *(float *)&textures_int_16c844;
        } else {
            vector_122 = 0;
            vector_123 = mm_cvttps_epi32(mm_max_ps(
                mm_min_ps(mm_add_ps(mm_mul_ps(vector_280, (Vec128)block_16c150), (Vec128)block_16c150), (Vec128)textures_block_16c1f0),
                (Vec128)0LL));
            vector_124 = mm_cvtepi32_ps(vector_123);
            vector_125 = mm_sub_ps(vector_280, mm_add_ps(mm_add_ps(vector_124, vector_124), (Vec128)0LL));
            vector_126 = mm_mul_ps(vector_125, vector_125);
            amount_5 = mm_shuffle_ps(vector_126, vector_126, 255).m128_f32[0] +
                       (float)(*(float *)mm_unpackhi_pd((Vec128)vector_126, (Vec128)vector_126).m128d_f64 +
                               (float)(mm_shuffle_ps(vector_126, vector_126, 85).m128_f32[0] + vector_126.m128_f32[0]));
            amount_6 = *(float *)&textures_int_16c844;
            if (*(float *)&textures_int_16c844 > amount_5) {
                amount_6 = amount_5;
                vector_122 = vector_123;
            }
        }
        value_6 = 0;
        if (*(float *)&int_16c700 < vector_274.m128_f32[0]) {
            vector_191 = mm_cvttps_epi32(
                mm_max_ps(mm_min_ps(mm_add_ps(mm_mul_ps(mm_add_ps((Vec128)textures_block_16b2c0, vector_280), (Vec128)block_16c150),
                                              (Vec128)block_16c150),
                                    (Vec128)textures_block_16c1f0),
                          (Vec128)0LL));
            vector_192 = mm_cvtepi32_ps(vector_191);
            vector_193 = mm_sub_ps(vector_280, mm_add_ps(mm_add_ps(vector_192, vector_192), (Vec128)block_16c3c0));
            vector_194 = mm_mul_ps(vector_193, vector_193);
            if (amount_6 > (float)(mm_shuffle_ps(vector_194, vector_194, 255).m128_f32[0] +
                                   (float)(*(float *)mm_unpackhi_pd((Vec128)vector_194, (Vec128)vector_194).m128d_f64 +
                                           (float)(mm_shuffle_ps(vector_194, vector_194, 85).m128_f32[0] + vector_194.m128_f32[0])))) {
                value_6 = 1;
                vector_122 = vector_191;
            }
        }
        vector_262 = (Vec128)vector_122;
        value_15 = value_6;
        vector_281 = vector_122;
        value_16 = value_6;
        arg_1 = (int64)&wide_1;
    }
    return finish_bc_block_indices(*(int128 *)&arg_1, *(int128 *)&pointer_1);
}
#endif

// Flips the index order of a compressed block when its first index is above 7.
int64 finish_bc_block_indices(int128 wide_1, int128 wide_2) {
    if (*(uint8 *)wide_1 > 7u) {
        *(uint8 *)wide_1 = 15 - *(uint8 *)wide_1;
        AT(uint64, wide_1, 1) =
            mm_sub_epi8(mm_load_si128((const Vec128 *)&textures_block_16c200), mm_loadl_epi64((const Vec128 *)(wide_1 + 1))).m128i_u64[0];
        AT(uint32, wide_1, 9) =
            mm_cvtsi128_si32(mm_sub_epi8(mm_load_si128((const Vec128 *)&textures_block_16b1d0), mm_cvtsi32_si128(AT(uint32, wide_1, 9))));
        AT(uint8, wide_1, 13) = 15 - AT(uint8, wide_1, 13);
        AT(uint8, wide_1, 14) = 15 - AT(uint8, wide_1, 14);
        AT(uint8, wide_1, 15) = 15 - AT(uint8, wide_1, 15);
    }
    return memcpy_import();
}

// Finds the minimum and maximum of 16 values and writes the interpolation indices.
int64 encode_bc_alpha_block(uint8 *pointer_1, int64 arg_1) {
    uint32 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13,
        value_14;
    uint32 value_15, value_16, value_17, value_18, value_19;
    uint64 value_20;
    uint128 buffer_1[6];

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = value_2;
    if (value_1 < value_2)
        value_3 = *pointer_1;
    if (value_1 > value_2)
        value_2 = *pointer_1;
    value_4 = pointer_1[2];
    if (value_3 >= value_4)
        value_3 = pointer_1[2];
    if (value_2 <= value_4)
        value_2 = pointer_1[2];
    value_5 = pointer_1[3];
    if (value_3 >= value_5)
        value_3 = pointer_1[3];
    if (value_2 <= value_5)
        value_2 = pointer_1[3];
    value_6 = pointer_1[4];
    if (value_3 >= value_6)
        value_3 = pointer_1[4];
    if (value_2 <= value_6)
        value_2 = pointer_1[4];
    value_7 = pointer_1[5];
    if (value_3 >= value_7)
        value_3 = pointer_1[5];
    if (value_2 <= value_7)
        value_2 = pointer_1[5];
    value_8 = pointer_1[6];
    if (value_3 >= value_8)
        value_3 = pointer_1[6];
    if (value_2 <= value_8)
        value_2 = pointer_1[6];
    value_9 = pointer_1[7];
    if (value_3 >= value_9)
        value_3 = pointer_1[7];
    if (value_2 <= value_9)
        value_2 = pointer_1[7];
    value_10 = pointer_1[8];
    if (value_3 >= value_10)
        value_3 = pointer_1[8];
    if (value_2 <= value_10)
        value_2 = pointer_1[8];
    value_11 = pointer_1[9];
    if (value_3 >= value_11)
        value_3 = pointer_1[9];
    if (value_2 <= value_11)
        value_2 = pointer_1[9];
    value_12 = pointer_1[10];
    if (value_3 >= value_12)
        value_3 = pointer_1[10];
    if (value_2 <= value_12)
        value_2 = pointer_1[10];
    value_13 = pointer_1[11];
    if (value_3 >= value_13)
        value_3 = pointer_1[11];
    if (value_2 <= value_13)
        value_2 = pointer_1[11];
    value_14 = pointer_1[12];
    if (value_3 >= value_14)
        value_3 = pointer_1[12];
    if (value_2 <= value_14)
        value_2 = pointer_1[12];
    value_15 = pointer_1[13];
    if (value_3 >= value_15)
        value_3 = pointer_1[13];
    if (value_2 <= value_15)
        value_2 = pointer_1[13];
    value_16 = pointer_1[14];
    if (value_3 >= value_16)
        value_3 = pointer_1[14];
    if (value_2 <= value_16)
        value_2 = pointer_1[14];
    value_17 = pointer_1[15];
    if (value_3 >= value_17)
        value_3 = pointer_1[15];
    if (value_2 <= value_17)
        value_2 = pointer_1[15];
    ((int64 (*)())memset)(buffer_1, 0, 64);
    value_18 = value_2 - value_3;
    if (value_2 != value_3) {
        value_19 = value_18 >> 1;
        value_20 = -1;
        do {
            *((uint32 *)buffer_1 + value_20 + 1) = (value_19 + 15 * (pointer_1[value_20 + 1] - value_3)) / value_18;
            *((uint32 *)buffer_1 + value_20 + 2) = (value_19 + 15 * (pointer_1[value_20 + 2] - value_3)) / value_18;
            value_20 += 2LL;
        } while (value_20 < 0xF);
    }
    return memcpy_import();
}

// Unpacks 2-bit style indices of a block and blends end colors into 16 output pixels.
int64 decode_bc_alpha_weighted_block(int64 arg_1, int64 arg_2) {
    int64 i, value_1, j, result, value_14, value_15, value_16, value_17, value_22;
    uint64 value_2, value_11;
    int value_3, value_4, value_5, value_6, value_7, value_9, value_10, value_12, value_13, value_18, value_19, value_20, value_21;
    uint32 value_8;
    int128 wide_1;
    uint32 *pointer_1;
    uint32 buffer_1[10];

    value_17 = arg_2;
    wide_1 = 0;
    value_22 = 0;
    memcpy_import();
    pointer_1 = buffer_1;
    for (i = 0; i != 56; i += 14) {
        value_1 = *((uint64 *)&wide_1 + (((int)i + 7) >> 6));
        value_2 = *((uint64 *)&wide_1 + (((int)i + 14) >> 6));
        *pointer_1 = (_bittest64(&value_1, i + 7) + 2 * ((*((uint64 *)&wide_1 + (((int)i + 8) >> 6)) >> ((uint8)i + 8)) & 1) +
                      4 * ((*((uint64 *)&wide_1 + (((int)i + 9) >> 6)) >> ((uint8)i + 9)) & 1) +
                      8 * ((*((uint64 *)&wide_1 + (((int)i + 10) >> 6)) >> ((uint8)i + 10)) & 1)) |
                     (16 * (uint8)(*((uint64 *)&wide_1 + (((int)i + 11) >> 6)) >> ((uint8)i + 11))) & 0x10 |
                     (32 * (uint8)(*((uint64 *)&wide_1 + (((int)i + 12) >> 6)) >> ((uint8)i + 12))) & 0x20 |
                     ((uint8)(*((uint64 *)&wide_1 + (((int)i + 13) >> 6)) >> ((uint8)i + 13)) << 6) & 0x40;
        pointer_1[5] = (_bittest64((const int64 *)&value_2, i + 14) + 2 * ((value_2 >> ((uint8)i + 15)) & 1) +
                        4 * ((*((uint64 *)&wide_1 + (((int)i + 16) >> 6)) >> ((uint8)i + 16)) & 1) +
                        8 * ((*((uint64 *)&wide_1 + (((int)i + 17) >> 6)) >> ((uint8)i + 17)) & 1)) |
                       (16 * (uint8)(*((uint64 *)&wide_1 + (((int)i + 18) >> 6)) >> ((uint8)i + 18))) & 0x10 |
                       (32 * (uint8)(*((uint64 *)&wide_1 + (((int)i + 19) >> 6)) >> ((uint8)i + 19))) & 0x20 |
                       ((uint8)(*((uint64 *)&wide_1 + (((int)i + 20) >> 6)) >> ((uint8)i + 20)) << 6) & 0x40;
        ++pointer_1;
    }
    value_3 = BYTE8(wide_1) & 1;
    value_18 = ((uint64)wide_1 >> 63) + 2 * buffer_1[0];
    value_19 = value_3 + 2 * buffer_1[5];
    value_20 = ((uint64)wide_1 >> 63) + 2 * buffer_1[1];
    value_21 = value_3 + 2 * buffer_1[6];
    value_4 = ((uint64)wide_1 >> 63) + 2 * buffer_1[2];
    value_5 = value_3 + 2 * buffer_1[7];
    value_6 = ((uint64)wide_1 >> 63) + 2 * buffer_1[3];
    value_7 = value_3 + 2 * buffer_1[8];
    value_8 = 65;
    for (j = 0; j != 16; ++j) {
        value_10 = 4 - (j == 0);
        value_11 = value_8;
        value_12 = 0;
        value_13 = 0;
        do {
            value_14 = *((uint64 *)&wide_1 + ((int)value_11 >> 6));
            value_15 = *((uint64 *)&wide_1 + (((int)value_11 + 1) >> 6));
            value_13 |= (_bittest64(&value_14, value_11) << value_12) | (_bittest64(&value_15, (uint32)(value_11 + 1)) << (value_12 + 1));
            value_12 += 2;
            value_11 = (uint32)(value_11 + 2);
        } while (value_12 != ((4 - (j == 0)) & 6));
        if ((value_10 & 1) != 0) {
            value_16 = *((uint64 *)&wide_1 + ((int)value_11 >> 6));
            value_13 |= _bittest64(&value_16, value_11) << value_12;
        }
        value_9 = textures_data_16cad0[value_13];
        result = ((((64 - value_9) * value_18 + value_9 * value_19) << 10) + 0x8000) & 0xFFFF0000 |
                 (4 * ((64 - value_9) * value_20 + value_9 * value_21) + 128) & 0xFFFFFF00 |
                 ((value_9 * value_5 + (64 - value_9) * value_4 + 32) >> 6) |
                 (((value_6 * (64 - value_9) + value_7 * value_9) << 18) + 0x800000) & 0xFF000000;
        value_8 += value_10;
        *(uint32 *)(value_17 + 4 * j) = result;
    }
    return result;
}

// Finds room in the picture atlas pages for a new cache entry.
char allocate_cache_picture_space(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1, value_7, value_12, value_14, value_17, value_32, value_35, value_46;
    int value_2, value_10, value_20;
    uint32 value_3, value_4, value_6, value_8, value_11, value_15, value_16, value_27, value_28, value_30, value_31, value_33, value_45;
    int64 value_5, value_9, value_18, value_19, value_21, value_22, value_23, value_24, value_25, value_26, value_29, value_34, value_36,
        value_37;
    int64 value_38, value_39, value_40, value_41, value_42, value_43, game_picture_handle, value_44;
    bool value_13;
    Vec128 vector_1, vector_2, vector_3;
    int128 wide_1, wide_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    int128 *pointer_1;
    int128 *pointer_2;
    int128 *pointer_3;

    value_2 = AT(uint32, arg_1, 32);
    value_3 = (AT(uint16, arg_1, 28) + 2 * value_2 + 3) & 0xFFFFFFFC;
    value_4 = (AT(uint16, arg_1, 30) + 2 * value_2 + 15) & 0xFFFFFFF0;
    value_5 = (uint32)int_208488;
    if (int_206470 > 2047)
        goto LABEL_30;
    value_6 = value_3 + 7;
    value_7 = (value_3 + 7) >> 3;
    if (value_3 + 7 > 0x807) {
        value_10 = 0;
        value_8 = 2048;
    } else {
        value_1 = (uint64)&block_205ff0[34 * (uint32)int_208488 + 1] + 8;
        value_8 = 2048;
        value_9 = 0;
        value_10 = 0;
        do {
            value_13 = value_8 != 0;
            if (value_6 < 8) {
                value_11 = 0;
            } else {
                value_11 = 0;
                if (value_8) {
                    value_14 = 0;
                    value_11 = 0;
                    do {
                        value_15 = value_11;
                        value_11 = *(uint16 *)(value_1 + 2 * value_14);
                        if (value_15 > value_11)
                            value_11 = value_15;
                        ++value_14;
                        value_13 = value_11 < value_8;
                    } while (value_14 < (uint32)value_7 && value_11 < value_8);
                }
            }
            if (value_11 < value_8)
                value_8 = value_11;
            if (value_13)
                value_10 = value_9;
            value_12 = value_9 + (uint32)value_7 + 1;
            ++value_9;
            value_1 += 2LL;
        } while (value_12 < 0x101);
    }
    value_16 = value_8 + value_4;
    if (value_8 + value_4 > 0x800) {
    LABEL_30:
        value_18 = 1LL - (uint32)int_208488;
        value_19 = *((uint64 *)&block_205ff0[34 * value_18 + 33] + 1);
        if (value_19 && (uint64)(long_206430 - value_19) <= 3) {
            ++*((uint64 *)&block_206458 + 1);
            return 0;
        }
        value_45 = value_4;
        value_46 = 544 * (1LL - (uint32)int_208488);
        text_3 = (char *)&block_205ff0[34 * value_18 + 1] + 8;
        value_20 = 0;
        memset();
        if (int_206470 > 0) {
            value_21 = long_205fe0;
            value_22 = 80LL * (uint32)int_206470;
            value_23 = 0;
            value_20 = 0;
            do {
                if ((uint32)value_18 != *(char *)(value_21 + value_23 + 44)) {
                    value_24 = value_20++;
                    value_24 *= 80;
                    *(uint128 *)(value_21 + value_24 + 64) = *(uint128 *)(value_21 + value_23 + 64);
                    vector_1 = mm_loadu_si128((const Vec128 *)(value_21 + value_23));
                    wide_1 = *(uint128 *)(value_21 + value_23 + 16);
                    wide_2 = *(uint128 *)(value_21 + value_23 + 32);
                    *(uint128 *)(value_21 + value_24 + 48) = *(uint128 *)(value_21 + value_23 + 48);
                    *(uint128 *)(value_21 + value_24 + 32) = wide_2;
                    *(uint128 *)(value_21 + value_24 + 16) = wide_1;
                    AT(Vec128, value_21, value_24) = vector_1;
                }
                value_23 += 80;
            } while (value_22 != value_23);
        }
        int_206470 = value_20;
        memset();
        if (int_206470 <= 0) {
            int_208488 = value_18;
            *(uint64 *)&block_206458 = block_206458 + 1;
        } else {
            value_44 = arg_2;
            value_25 = 0;
            value_26 = 0;
            do {
                *find_picture_cache_slot(value_25 + long_205fe0) = ++value_26;
                value_25 += 80;
            } while (value_26 < int_206470);
            int_208488 = value_18;
            *(uint64 *)&block_206458 = block_206458 + 1;
            arg_2 = value_44;
            if (int_206470 > 2047)
                return 0;
        }
        value_27 = value_3 + 7;
        value_28 = value_27 >> 3;
        if (value_27 > 0x807) {
            value_10 = 0;
            value_8 = 2048;
            value_30 = value_45;
        } else {
            value_8 = 2048;
            value_29 = 0;
            value_10 = 0;
            value_30 = value_45;
            do {
                LOW8(value_1) = value_8 != 0;
                if (value_27 < 8) {
                    value_31 = 0;
                } else {
                    value_31 = 0;
                    if (value_8) {
                        value_32 = 0;
                        value_31 = 0;
                        do {
                            value_1 = value_31;
                            value_31 = *(uint16 *)&text_3[2 * value_32];
                            if ((uint32)value_1 > value_31)
                                value_31 = value_1;
                            ++value_32;
                            LOW8(value_1) = value_31 < value_8;
                        } while (value_32 < value_28 && value_31 < value_8);
                    }
                }
                if (value_31 < value_8)
                    value_8 = value_31;
                if ((uint8)value_1)
                    value_10 = value_29;
                value_7 = value_29 + value_28 + 1;
                ++value_29;
                text_3 += 2;
            } while (value_7 < 0x101);
        }
        value_33 = value_8 + value_30;
        if (value_33 > 0x800)
            return 0;
        if (value_27 <= 7)
            goto LABEL_83;
        if (value_27 >= 0x80) {
            value_34 = 0;
            value_35 = value_46;
            if (!__CFADD__(value_10, value_28 - 1) && !(((uint64)value_28 - 1) >> 32)) {
                value_34 = value_28 & 0xFFFFFFF0;
                vector_3 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128(value_33), 0), 0);
                value_39 = 0;
                value_7 = (uint64)&block_205ff0[value_46 / 0x10];
                do {
                    value_1 = (uint32)(value_10 + value_39);
                    *(Vec128 *)(value_7 + 2 * value_1 + 24) = vector_3;
                    *(Vec128 *)(value_7 + 2 * value_1 + 40) = vector_3;
                    value_39 += 16;
                } while (value_34 != value_39);
                if (value_34 == value_28) {
                LABEL_83:
                    value_5 = (uint32)value_18;
                    goto LABEL_84;
                }
            }
        } else {
            value_34 = 0;
            value_35 = value_46;
        }
        value_36 = value_34;
        value_7 = value_28 & 3;
        if ((value_28 & 3) != 0) {
            value_1 = (uint64)block_205ff0 + value_35;
            value_36 = value_34;
            do {
                *(uint16 *)(value_1 + 2LL * (uint32)(value_10 + value_36++) + 24) = value_33;
                --value_7;
            } while (value_7);
        }
        if (value_34 - (uint64)value_28 < 0xFFFFFFFFFFFFFFFDLL) {
            value_37 = value_36 - value_28;
            text_4 = (char *)block_205ff0 + value_35;
            do {
                *(uint16 *)&text_4[2 * (uint32)(value_10 + value_36) + 24] = value_33;
                *(uint16 *)&text_4[2 * (uint32)(value_10 + value_36 + 1) + 24] = value_33;
                *(uint16 *)&text_4[2 * (uint32)(value_10 + value_36 + 2) + 24] = value_33;
                *(uint16 *)&text_4[2 * (uint32)(value_10 + value_36 + 3) + 24] = value_33;
                LOW32(value_36) = value_36 + 4;
                value_37 += 4;
            } while (value_37);
        }
        goto LABEL_83;
    }
    if (value_6 > 7) {
        value_7 = (uint32)value_7;
        if (value_6 < 0x80) {
            text_1 = 0;
        LABEL_23:
            value_1 = (uint64)text_1;
            value_17 = value_7 & 3;
            if ((value_7 & 3) != 0) {
                value_1 = (uint64)text_1;
                do {
                    *((uint16 *)&block_205ff0[34 * value_5 + 1] + (uint32)(value_10 + value_1++) + 4) = value_16;
                    --value_17;
                } while (value_17);
            }
            if ((uint64)&text_1[-(uint32)value_7] < 0xFFFFFFFFFFFFFFFDLL) {
                text_2 = (char *)(value_1 - (uint32)value_7);
                value_7 = (uint64)&block_205ff0[34 * value_5];
                do {
                    *(uint16 *)(value_7 + 2LL * (uint32)(value_10 + value_1) + 24) = value_16;
                    *(uint16 *)(value_7 + 2LL * (uint32)(value_10 + value_1 + 1) + 24) = value_16;
                    *(uint16 *)(value_7 + 2LL * (uint32)(value_10 + value_1 + 2) + 24) = value_16;
                    *(uint16 *)(value_7 + 2LL * (uint32)(value_10 + value_1 + 3) + 24) = value_16;
                    value_1 = (uint32)(value_1 + 4);
                    text_2 += 4;
                } while (text_2);
            }
            goto LABEL_77;
        }
        text_1 = 0;
        if (__CFADD__(value_10, value_7 - 1))
            goto LABEL_23;
        if (((uint64)(uint32)value_7 - 1) >> 32)
            goto LABEL_23;
        text_1 = (char *)((uint32)value_7 & 0xFFFFFFF0);
        vector_2 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128(value_16), 0), 0);
        value_1 = 0;
        pointer_1 = &block_205ff0[34 * (uint32)int_208488];
        do {
            value_38 = (uint32)(value_10 + value_1);
            *(int128 *)((char *)pointer_1 + 2 * value_38 + 24) = (int128)AS(long, vector_2);
            *(int128 *)((char *)pointer_1 + 2 * value_38 + 40) = (int128)AS(long, vector_2);
            value_1 += 16LL;
        } while (text_1 != (char *)value_1);
        if (text_1 != (char *)(uint32)value_7)
            goto LABEL_23;
    }
LABEL_77:
    value_18 = value_5;
LABEL_84:
    *(uint16 *)arg_2 = 8 * value_10;
    AT(uint16, arg_2, 2) = value_8;
    value_40 = 34 * value_18;
    if (*(uint64 *)&block_205ff0[34 * value_18 + 1]) {
    LABEL_85:
        AT(uint8, arg_2, 4) = value_5;
        return 1;
    }
    pointer_2 = &block_205ff0[value_40 + 1];
    if (long_206438 && (pointer_3 = &block_205ff0[value_40], (value_41 = *(uint64 *)&block_205ff0[value_40]) != 0) &&
        (value_42 = *((uint32 *)pointer_3 + 2), (uint32)value_42) &&
        (value_43 = ((long (*)())long_206438)(value_41, value_42, value_5, pointer_3, value_7, value_1)) != 0) {
        game_picture_handle = resolve_game_picture_handle(value_43, 0x800u);
        *(uint64 *)pointer_2 = game_picture_handle;
        if (game_picture_handle) {
            LOW8(value_5) = int_208488;
            goto LABEL_85;
        }
    } else {
        *(uint64 *)pointer_2 = 0;
    }
    return 0;
}

// Rewrites the pixels of an existing cached picture.
char update_cached_picture_pixels(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2;
    char result;

    if (!long_205fe0)
        return 0;
    value_1 = *find_picture_cache_slot(arg_1);
    result = 0;
    if (value_1) {
        value_2 = 80 * value_1;
        if (long_205fe0 + value_2 != 80) {
            if (int_208488 == *(char *)(value_2 + long_205fe0 - 36) ||
                *(uint64 *)(value_2 + long_205fe0 - 24) + 4LL > (uint64)long_206430) {
                upload_picture_rows(long_205fe0 + value_2 - 80, arg_2, arg_3);
                return 1;
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Copies pixel rows into video memory and flushes the processor cache.
int64 upload_picture_rows(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, result, value_5, value_6, value_7, value_11, value_12;
    uint32 value_2, value_3, value_9;
    int value_4, value_8, value_10;

    value_1 = arg_2;
    value_2 = AT(uint16, arg_1, 28) + 2 * AT(uint32, arg_1, 32) + 3;
    value_3 = value_2 >> 2;
    if (value_2 < 4) {
        result = (uint32) ~(uint32)value_1;
        if ((~(uint8)value_1 & 3) == 0)
            return result;
    LABEL_7:
        result = (uint32)(value_1 + 1);
        if ((uint32)result != ((uint32)AT(uint16, arg_1, 30) + 2 * AT(uint32, arg_1, 32) + 3) >> 2 || value_2 <= 3)
            return result;
        goto LABEL_9;
    }
    value_12 = 16LL * ((value_3 == 0) + value_3);
    value_4 = 0;
    value_5 = 0;
    do {
        value_6 = value_1;
        value_7 = arg_3;
        memcpy_import();
        arg_3 = value_7;
        value_1 = value_6;
        value_5 += 16;
        ++value_4;
    } while (value_12 != value_5);
    value_3 = value_2 >> 2;
    if ((~(uint8)value_1 & 3) != 0)
        goto LABEL_7;
LABEL_9:
    value_8 = value_1 & 0xFFFFFFFC;
    value_9 = (value_3 == 0) + value_3;
    value_10 = 0;
    do {
        value_11 = *(uint64 *)&block_205ff0[34 * AT(char, arg_1, 44) + 1];
        result = ((((uint32)(value_10 + (AT(uint16, arg_1, 40) >> 2)) >> 4) +
                   2 * (((uint32)0x7FFEFLL + 1) & (value_8 + (AT(uint16, arg_1, 42) >> 2))))
                  << 12) |
                 ((((uint8)value_8 + (uint8)(AT(uint16, arg_1, 42) >> 2)) & 8) << 7) |
                 ((((uint8)value_8 + (uint8)(AT(uint16, arg_1, 42) >> 2)) & 4) << 6) |
                 ((((((uint8)value_10 + (uint8)(AT(uint16, arg_1, 40) >> 2)) & 8) << 8) |
                   ((((uint8)value_10 + (uint8)(AT(uint16, arg_1, 40) >> 2)) & 4) << 7) |
                   (uint8)(((uint8)value_10 + (uint8)(AT(uint16, arg_1, 40) >> 2)) << 6)) +
                  4 * (AT(uint16, arg_1, 42) & 0xC));
        mm_clflush((const void *)(value_11 + result));
        if (long_1fbc98)
            result = ((long (*)())long_1fbc98)(result + value_11);
        ++value_10;
    } while (value_9 != value_10);
    return result;
}

// Finds a packed file by path and returns its index only if its picture format is supported.
int64 find_loadable_texture_file(int64 arg_1) {
    uint32 packed_file_index;
    int64 packed_file_entry, result;
    int value_1;
    uint16 value_2;

    packed_file_index = find_packed_file_index((char *)arg_1);
    packed_file_entry = get_packed_file_entry(packed_file_index);
    result = 0xFFFFFFFFLL;
    if (packed_file_entry) {
        value_1 = AT(uint32, packed_file_entry, 20);
        if (value_1 == 1) {
            if (AT(uint32, packed_file_entry, 12) != 7360)
                return result;
            value_2 = AT(uint16, packed_file_entry, 16);
            if (!value_2 || value_2 >= 0xA1u || (uint16)(AT(uint16, packed_file_entry, 18) - 1) >= 0x5Cu)
                return result;
            return packed_file_index;
        }
        if ((AT(uint32, packed_file_entry, 20) & 0xFFFE) == 2 && (uint32)(value_1 - 0x1000000) <= 0xFFFFFFF &&
            (uint32)BYTE2(value_1) - 1 <= 0xF && AT(uint32, packed_file_entry, 12) < 0x10011u) {
            return packed_file_index;
        }
    }
    return result;
}

// Sets bit 24 of an id unless it is negative.
int64 add_packed_texture_flag(uint32 arg_1) {
    int64 result;

    result = arg_1 | 0x1000000;
    if ((arg_1 & 0x80000000) != 0)
        return arg_1;
    return result;
}

// Clears bit 24 of an id unless it is negative.
int64 strip_packed_texture_flag(uint32 arg_1) {
    int64 result;

    result = arg_1 & 0xFEFFFFFF;
    if ((arg_1 & 0x80000000) != 0)
        return arg_1;
    return result;
}

// Returns width and height of a packed texture id after checking its format.
int64 get_packed_texture_size(int arg_1, uint16 *pointer_1, uint16 *pointer_2) {
    uint32 value_1;
    int packed_file_index, value_2;
    int64 packed_file_entry;
    uint16 value_3;
    int128 wide_1;

    packed_file_index = arg_1;
    if (arg_1 >= 0) {
        packed_file_index = arg_1 & 0x7EFFFFFF;
        if ((arg_1 & 0x7EFFFFFF) == (uint32)0x1FFFFFLL) {
            *pointer_2 = 1;
            *pointer_1 = 1;
        LABEL_4:
            LOW8(value_1) = 1;
            return value_1;
        }
    }
    LOW8(value_1) = 1;
    if (get_texture_entry_size(packed_file_index, pointer_1, pointer_2))
        return value_1;
    if (get_runtime_texture_info(packed_file_index, &wide_1)) {
        return value_1;
    }
    packed_file_entry = get_packed_file_entry(packed_file_index);
    if (!packed_file_entry)
        return 0;
    value_2 = AT(uint32, packed_file_entry, 20);
    if (value_2 == 1) {
        value_1 = 0;
        if (AT(uint32, packed_file_entry, 12) != 7360)
            return value_1;
        value_3 = AT(uint16, packed_file_entry, 16);
        if (!value_3)
            return value_1;
        value_1 = 0;
        if (value_3 > 0xA0u || (uint16)(AT(uint16, packed_file_entry, 18) - 1) > 0x5Bu)
            return value_1;
    LABEL_20:
        *pointer_1 = value_3;
        *pointer_2 = AT(uint16, packed_file_entry, 18);
        goto LABEL_4;
    }
    if ((AT(uint32, packed_file_entry, 20) & 0xFFFE) != 2)
        return 0;
    value_1 = 0;
    if ((uint32)(value_2 - 0x1000000) <= 0xFFFFFFF && (uint32)BYTE2(value_2) - 1 <= 0xF) {
        if (AT(uint32, packed_file_entry, 12) <= 0x10010u) {
            value_3 = AT(uint16, packed_file_entry, 16);
            goto LABEL_20;
        }
        return 0;
    }
    return value_1;
}

// Hooked call that copies wanted texture slots into the game's memory and counts them. Careful: this C does not
// know where the original gets rax from; the ELF uses the exact code.
int64 handle_texture_upload_call(uint32 *pointer_1, uint32 *pointer_2, uint64 arg_1) {
    int64 result, i, k, soft_picture_texture, j, value_2, m, value_3, value_4, packed_file_entry;
    int value_1;
    uint128 *pointer_3;
    uint128 *pointer_4;
    uint128 *pointer_5;
    uint128 *pointer_6;
    uint128 *pointer_7;
    uint128 *pointer_8;
    char *text_1;
    uint128 *pointer_9;
    uint128 *pointer_10;
    char *text_2;
    bool buffer_1[48];

    ++textures_long_20fbd8;
    result = 0;
    if (pointer_1 && pointer_2 && (uint32)arg_1) {
        value_1 = arg_1;
        if (((int64 (*)(uint32 *, uint64))pointer_1)(pointer_2, (uint32)arg_1)) {
            memcpy_import();
            memcpy_import();
            memcpy_import();
            if (*(uint16 *)buffer_1 == 512) {
                memcpy_import();
                memcpy_import();
                if ((uint32)(*(uint32 *)buffer_1 - 262145) >= 0xFFFDFFFF && *(uint64 *)buffer_1 && buffer_1[0] == 71) {
                    result = *(uint64 *)buffer_1 + *(uint32 *)buffer_1 - 0x20000LL;
                LABEL_12:
                    LOW32(arg_1) = value_1;
                    goto LABEL_13;
                }
            }
            ++*((uint64 *)&textures_block_20fc18 + 1);
        }
        result = 0;
        goto LABEL_12;
    }
LABEL_13:
    if (result != textures_long_20fbe0) {
        for (i = 0; i != 40960; i += 128) {
            if (*((uint8 *)&textures_data_20fc30 + i) == 2 && !*((uint8 *)&textures_data_20fc30 + i + 52)) {
                pointer_4 = (uint128 *)((char *)&textures_data_20fc30 + i);
                pointer_4[3] = 0;
                pointer_4[2] = 0;
                pointer_4[1] = 0;
                *pointer_4 = 0;
                if (*((uint8 *)&textures_data_20fc30 + i + 64) == 2) {
                LABEL_19:
                    if (!*((uint8 *)&textures_data_20fc30 + i + 116)) {
                        pointer_3 = (uint128 *)((char *)&textures_data_20fc30 + i + 64);
                        pointer_3[3] = 0;
                        pointer_3[2] = 0;
                        pointer_3[1] = 0;
                        *pointer_3 = 0;
                    }
                }
            } else if (*((uint8 *)&textures_data_20fc30 + i + 64) == 2) {
                goto LABEL_19;
            }
        }
    }
    textures_long_20fbe0 = result;
    textures_long_20fbe8 = (int64)pointer_2;
    textures_int_20fbf0 = arg_1;
    if (textures_long_20fbf8 || textures_byte_20fc00 == 1) {
        buffer_1[0] = 0;
        if ((uint64)(textures_long_20fbd8 - textures_long_219c30) < 0x5B) {
            soft_picture_texture = find_soft_picture_texture(buffer_1);
            textures_byte_219c40 = soft_picture_texture == 0;
            textures_long_20fbf8 = soft_picture_texture;
            if (buffer_1[0]) {
                *(uint64 *)&textures_block_20fc18 = textures_block_20fc18 + 1;
                for (j = 0; j != 40960; j += 128) {
                    if (*((uint8 *)&textures_data_20fc30 + j) == 2 && *((uint8 *)&textures_data_20fc30 + j + 52)) {
                        pointer_7 = (uint128 *)((char *)&textures_data_20fc30 + j);
                        pointer_7[3] = 0;
                        pointer_7[2] = 0;
                        pointer_7[1] = 0;
                        *pointer_7 = 0;
                    }
                    if (*((uint8 *)&textures_data_20fc30 + j + 64) == 2 && *((uint8 *)&textures_data_20fc30 + j + 116)) {
                        pointer_8 = (uint128 *)((char *)&textures_data_20fc30 + j + 64);
                        pointer_8[3] = 0;
                        pointer_8[2] = 0;
                        pointer_8[1] = 0;
                        *pointer_8 = 0;
                    }
                }
            }
        } else {
            for (k = 0; k != 40960; k += 128) {
                if (*((uint8 *)&textures_data_20fc30 + k) == 2 && *((uint8 *)&textures_data_20fc30 + k + 52)) {
                    pointer_5 = (uint128 *)((char *)&textures_data_20fc30 + k);
                    pointer_5[3] = 0;
                    pointer_5[2] = 0;
                    pointer_5[1] = 0;
                    *pointer_5 = 0;
                }
                if (*((uint8 *)&textures_data_20fc30 + k + 64) == 2 && *((uint8 *)&textures_data_20fc30 + k + 116)) {
                    pointer_6 = (uint128 *)((char *)&textures_data_20fc30 + k + 64);
                    pointer_6[3] = 0;
                    pointer_6[2] = 0;
                    pointer_6[1] = 0;
                    *pointer_6 = 0;
                }
            }
            fill_soft_picture_texture();
            textures_long_20fbf8 = 0;
            textures_byte_20fc00 = 0;
        }
        result = textures_long_20fbe0;
    }
    if (result) {
        text_1 = (char *)&textures_data_20fc65;
        value_2 = 40960;
        do {
            if (*(text_1 - 53) == 2 && !*(text_1 - 1)) {
                result = memcmp();
                if ((uint32)result) {
                    *(uint64 *)&textures_block_20fc18 = textures_block_20fc18 + 1;
                    result = 0;
                    while (1) {
                        if (*((uint8 *)&textures_data_20fc30 + result) == 2 && !*((uint8 *)&textures_data_20fc30 + result + 52)) {
                            pointer_10 = (uint128 *)((char *)&textures_data_20fc30 + result);
                            pointer_10[3] = 0;
                            pointer_10[2] = 0;
                            pointer_10[1] = 0;
                            *pointer_10 = 0;
                            if (*((uint8 *)&textures_data_20fc30 + result + 64) == 2) {
                            LABEL_56:
                                if (!*((uint8 *)&textures_data_20fc30 + result + 116)) {
                                    pointer_9 = (uint128 *)((char *)&textures_data_20fc30 + result + 64);
                                    pointer_9[3] = 0;
                                    pointer_9[2] = 0;
                                    pointer_9[1] = 0;
                                    *pointer_9 = 0;
                                }
                            }
                        } else if (*((uint8 *)&textures_data_20fc30 + result + 64) == 2) {
                            goto LABEL_56;
                        }
                        result += 128;
                        if (result == 40960)
                            goto LABEL_60;
                    }
                }
            }
            text_1 += 64;
            value_2 -= 64;
        } while (value_2);
    LABEL_60:
        for (m = 0; m != 40960; m += 64) {
            if (*((uint8 *)&textures_data_20fc30 + m) != 1)
                continue;
            result = release_unpack_slot(*(uint32 *)((char *)&textures_data_20fc30 + m + 8));
            if ((uint32)result == 1)
                continue;
            text_2 = (char *)&textures_data_20fc30 + m;
            value_3 = *(int *)((char *)&textures_data_20fc30 + m + 12);
            *((uint8 *)&textures_long_219c38 + value_3) = 0;
            if (!*((uint8 *)&textures_data_20fc30 + m + 52) || textures_long_20fbf8) {
                if ((uint32)result == 2) {
                    value_4 = textures_long_20fbd0 + 16400 * value_3 + 131088;
                    if ((uint32)value_3 == 7)
                        value_4 = textures_long_20fbd0 + 245888;
                    packed_file_entry = get_packed_file_entry(*(uint32 *)((uint8 *)&textures_data_20fc30 + m + 4) & 0xFEFFFFFF);
                    LOW8(result) = decode_picture_into_slot((int64)&textures_data_20fc30 + m, value_4, packed_file_entry);
                    if ((uint8)result) {
                        *text_2 = 2;
                        continue;
                    }
                }
                ++*((uint64 *)&textures_block_20fc08 + 1);
            }
            *((uint128 *)text_2 + 3) = 0;
            *((uint128 *)text_2 + 2) = 0;
            *((uint128 *)text_2 + 1) = 0;
            *(uint128 *)text_2 = 0;
        }
    }
    return result;
}

// Tells whether a texture id has a loaded slot or belongs to the mods' texture list.
bool is_packed_texture_ready(int arg_1) {
    int64 value_1;
    char value_2;

    if (arg_1 >= 0 && is_overlay_texture_id(arg_1 & 0x7EFFFFFF))
        return has_overlay_picture_cache();
    if (!textures_long_20fbe0)
        return 0;
    value_1 = 0;
    while (1) {
        value_2 = *((uint8 *)&textures_data_20fc30 + value_1);
        if (value_2) {
            if (*(uint32 *)((char *)&textures_data_20fc30 + value_1 + 4) == arg_1)
                break;
        }
        value_2 = *((uint8 *)&textures_data_20fc30 + value_1 + 64);
        if (value_2) {
            if (*(uint32 *)((char *)&textures_data_20fc30 + value_1 + 68) == arg_1)
                break;
        }
        value_1 += 128;
        if (value_1 == 40960)
            return 0;
    }
    return value_2 == 2;
}

// Ensures a slot exists for a packed texture id, loading it if missing.
int64 request_packed_texture(uint32 arg_1) {
    int64 result;
    uint32 buffer_1[5];

    if ((arg_1 & 0x80000000) == 0) {
        if (textures_long_20fbe0) {
            buffer_1[0] = HIGH32(result);
            LOW8(result) = is_overlay_texture_id(arg_1 & 0xFEFFFFFF);
            if (!(uint8)result) {
                result = get_packed_texture_size(arg_1, (uint16 *)buffer_1, (uint16 *)buffer_1 + 1);
                if ((uint8)result) {
                    result = 0;
                    while (
                        (!*((uint8 *)&textures_data_20fc30 + result) || *(uint32 *)((char *)&textures_data_20fc30 + result + 4) != arg_1) &&
                        (!*((uint8 *)&textures_data_20fc30 + result + 64) ||
                         *(uint32 *)((char *)&textures_data_20fc30 + result + 68) != arg_1)) {
                        result += 128;
                        if (result == 40960)
                            return load_packed_texture_slot(arg_1, 0);
                    }
                }
            }
        }
    }
    return result;
}

// Allocates one of 640 texture slots and fills it from the packed file.
int64 load_packed_texture_slot(uint32 arg_1, uint8 arg_2) {
    uint32 packed_file_index, value_1, value_5, value_13, value_14, value_15, value_16, value_17, value_18;
    int64 result, value_2, value_3, value_4, value_7, value_8, value_11, i, value_20;
    int value_6, value_19, value_21, value_24;
    uint64 value_9, value_10;
    char value_12, value_23;
    uint8 value_22;
    uint8 *pointer_1;
    uint128 buffer_1[3];

    packed_file_index = arg_1 & 0xFEFFFFFF;
    if (get_runtime_texture_info(arg_1 & 0xFEFFFFFF, buffer_1)) {
        LOW8(result) = upload_packed_texture_data(arg_1, buffer_1, arg_2);
        return result;
    }
    result = get_packed_file_entry(packed_file_index);
    value_1 = AT(uint32, result, 12);
    value_2 = 7;
    if (value_1 < 0x4011)
        value_2 = 0;
    if (*((uint8 *)&textures_long_219c38 + value_2)) {
        value_3 = value_2 + 1;
        if (value_2 == 7)
            return result;
        if (*((uint8 *)&textures_long_219c38 + value_3)) {
            value_3 = value_2 + 2;
            if (*((uint8 *)&textures_long_219c38 + value_3)) {
                value_3 = value_2 + 3;
                if (*((uint8 *)&textures_long_219c38 + value_3)) {
                    value_3 = value_2 + 4;
                    if (*((uint8 *)&textures_long_219c38 + value_3)) {
                        value_3 = value_2 + 5;
                        if (*((uint8 *)&textures_long_219c38 + value_3)) {
                            value_3 = value_2 + 6;
                            if (*((uint8 *)&textures_long_219c38 + value_3)) {
                                value_4 = value_2 + 7;
                                if (value_4 == 8)
                                    return result;
                                value_3 = value_4;
                                if (*((uint8 *)&textures_long_219c38 + value_4))
                                    return result;
                            }
                        }
                    }
                }
            }
        }
    } else {
        value_3 = value_2;
    }
    if ((int)value_3 < 0)
        return result;
    value_5 = AT(uint32, result, 20);
    if (value_5 == 1) {
        value_6 = AT(uint32, result, 16);
        result = AT(uint16, result, 18);
        LOW16(value_24) = 0;
        BYTE2(value_24) = (uint32)(value_6 + 31) >> 5;
        HIGH8(value_24) = (uint32)(result + 31) >> 5;
        if (value_1 != 7360)
            return result;
        if (!(uint16)value_6)
            return result;
        if ((uint16)value_6 > 0xA0u)
            return result;
        result = (uint32)(result - 1);
        if ((uint16)result > 0x5Bu)
            return result;
    } else {
        result = (uint16)value_5 & 0xFFFE;
        if ((uint32)result != 2)
            return result;
        result = HIGH16(value_5);
        LOW16(value_24) = 0;
        BYTE2(value_24) = BYTE2(value_5);
        HIGH8(value_24) = HIGH8(value_5);
        if (value_5 - 0x1000000 > 0xFFFFFFF)
            return result;
        result = (uint32)BYTE2(value_5) - 1;
        if ((uint32)result > 0xF || value_1 >= 0x10011)
            return result;
    }
    result = arg_1 & 0x81000000;
    LOW8(result) = (uint16)value_5 == 3 || (uint32)result == 0x1000000;
    if ((uint8)result != 1 || (textures_long_219c30 = textures_long_20fbd8, textures_byte_20fc00 = 1, textures_long_20fbf8) ||
        textures_byte_219c40) {
        value_23 = (textures_long_20fbf8 != 0) & result;
        result = allocate_texture_slot_space(&value_24, &value_23, arg_2);
        if ((uint8)result) {
            result = (int64)&textures_data_20fc70;
            value_7 = 40960;
            value_8 = 0;
            do {
                if (*(uint8 *)(result - 64) == 2) {
                    value_9 = *(uint64 *)(result - 24);
                    if (textures_long_20fbd8 - value_9 >= 3 && (!value_8 || value_9 < AT(uint64, value_8, 40)))
                        value_8 = result - 64;
                } else if (!*(uint8 *)(result - 64)) {
                    result -= 64;
                LABEL_54:
                    value_8 = result;
                    goto LABEL_55;
                }
                if (*(uint8 *)result == 2) {
                    value_10 = AT(uint64, result, 40);
                    if (textures_long_20fbd8 - value_10 >= 3 && (!value_8 || value_10 < AT(uint64, value_8, 40)))
                        value_8 = result;
                } else if (!*(uint8 *)result) {
                    goto LABEL_54;
                }
                result += 128;
                value_7 -= 128;
            } while (value_7);
            if (!value_8)
                return result;
            AT(uint128, value_8, 48) = 0;
            AT(uint128, value_8, 32) = 0;
            AT(uint128, value_8, 16) = 0;
            *(uint128 *)value_8 = 0;
        LABEL_55:
            value_11 = textures_long_20fbd0 + 16400 * value_3 + 131088;
            if ((uint32)value_3 == 7)
                value_11 = textures_long_20fbd0 + 245888;
            result = unpack_packed_file(packed_file_index, value_11);
            if ((int)result >= 0) {
                value_12 = value_23;
                value_13 = (uint8)value_24;
                value_14 = (uint8)value_24 + BYTE2(value_24);
                value_15 = BYTE1(value_24);
                value_16 = BYTE1(value_24) + HIGH8(value_24);
                for (i = 0; i != 40960; i += 64) {
                    if (textures_data_20fc30[i]) {
                        if (textures_data_20fc30[i + 52] == value_12) {
                            value_17 = textures_data_20fc30[i + 16];
                            if (value_17 + textures_data_20fc30[i + 18] > value_13 && value_14 > value_17) {
                                value_18 = textures_data_20fc30[i + 17];
                                if (value_18 + textures_data_20fc30[i + 19] > value_15 && value_16 > value_18) {
                                    pointer_1 = &textures_data_20fc30[i];
                                    *((uint128 *)pointer_1 + 3) = 0;
                                    *((uint128 *)pointer_1 + 2) = 0;
                                    *((uint128 *)pointer_1 + 1) = 0;
                                    *(uint128 *)pointer_1 = 0;
                                }
                            }
                        }
                    }
                }
                *((uint8 *)&textures_long_219c38 + value_3) = 1;
                value_19 = value_24;
                LOW32(buffer_1[0]) = 0;
                *(uint32 *)((char *)buffer_1 + 3) = 0;
                value_20 = textures_long_20fbd8;
                *(uint8 *)value_8 = 1;
                AT(uint32, value_8, 4) = arg_1;
                AT(uint32, value_8, 8) = result;
                AT(uint32, value_8, 12) = value_3;
                AT(uint32, value_8, 16) = value_19;
                AT(uint64, value_8, 20) = 0;
                AT(uint8, value_8, 28) = 0;
                value_21 = *(uint32 *)((char *)buffer_1 + 3);
                AT(uint32, value_8, 29) = buffer_1[0];
                AT(uint32, value_8, 32) = value_21;
                AT(uint64, value_8, 40) = value_20;
                AT(uint32, value_8, 48) = 0;
                AT(uint8, value_8, 52) = value_12;
                AT(uint64, value_8, 53) = 0;
                result = value_22;
                AT(uint8, value_8, 63) = value_22;
            }
        }
    }
    return result;
}

// Looks up a loaded texture slot and writes its coordinates into the draw record.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
char fill_packed_texture_quad(uint32 arg_1, Vec128 *pointer_1) {
    int64 value_1, value_3, value_4, soft_picture_dictionary;
    char value_2;
    int8 value_5;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    uint32 value_6;
    int value_7;
    uint16 value_8;
    const Vec128 *pointer_2;
    uint128 buffer_1[2];
    uint16 buffer_2[17];

    value_8 = 0;
    buffer_2[0] = 0;
    if (!textures_long_20fbe0 || !(uint8)get_packed_texture_size(arg_1, &value_8, buffer_2))
        return 0;
    pointer_2 = (const Vec128 *)&textures_data_20fc70;
    value_1 = 40960;
    while (!pointer_2[-4].m128i_i8[0] || pointer_2[-4].m128i_i32[1] != arg_1) {
        if (pointer_2->m128i_i8[0] && pointer_2->m128i_i32[1] == arg_1)
            goto LABEL_14;
        pointer_2 += 8;
        value_1 -= 128;
        if (!value_1) {
            if (!get_runtime_texture_info(arg_1 & 0xFEFFFFFF, buffer_1)) {
                load_packed_texture_slot(arg_1, 1u);
                return 0;
            }
            if (!upload_packed_texture_data(arg_1, buffer_1, 1u))
                return 0;
            goto LABEL_17;
        }
    }
    pointer_2 -= 4;
LABEL_14:
    if (!get_runtime_texture_info(arg_1 & 0xFEFFFFFF, buffer_1)) {
        value_2 = 0;
        goto LABEL_28;
    }
    value_2 = 1;
    if (pointer_2[3].m128i_i32[0] != value_7 && upload_packed_texture_data(arg_1, buffer_1, 1u)) {
    LABEL_17:
        pointer_2 = (const Vec128 *)&textures_data_20fc70;
        value_3 = 40960;
        while (!pointer_2[-4].m128i_i8[0] || pointer_2[-4].m128i_i32[1] != arg_1) {
            if (pointer_2->m128i_i8[0] && pointer_2->m128i_i32[1] == arg_1)
                goto LABEL_27;
            pointer_2 += 8;
            value_3 -= 128;
            if (!value_3)
                return 0;
        }
        pointer_2 -= 4;
    LABEL_27:
        value_2 = 1;
    }
LABEL_28:
    value_4 = textures_long_20fbd8;
    pointer_2[2].m128i_i64[1] = textures_long_20fbd8;
    value_5 = pointer_2[3].m128i_i8[4];
    if (value_5)
        textures_long_219c30 = value_4;
    if (pointer_2->m128i_i8[0] != 2)
        return 0;
    vector_1 =
        mm_cvtepi32_ps(mm_slli_epi32(mm_unpacklo_epi16(mm_unpacklo_epi8(mm_loadl_epi64(pointer_2 + 1), (Vec128)0LL), (Vec128)0LL), 5u));
    vector_2 = mm_cvtepi32_ps(mm_unpacklo_epi16(mm_cvtsi32_si128(pointer_2[1].m128i_u32[2]), (Vec128)0LL));
    if (!value_5) {
        vector_3 = (Vec128)(uint32)int_16c654;
    LABEL_37:
        soft_picture_dictionary = textures_long_20fbe8;
        value_6 = textures_int_20fbf0;
        goto LABEL_38;
    }
    vector_7 = vector_1;
    vector_6 = vector_2;
    vector_3 = 0;
    vector_3.m128_f32[0] = (float)(int)get_soft_picture_size();
    if (!pointer_2[3].m128i_i8[4]) {
        vector_2 = vector_6;
        vector_1 = vector_7;
        goto LABEL_37;
    }
    vector_5 = vector_3;
    soft_picture_dictionary = get_soft_picture_dictionary();
    vector_3 = vector_5;
    vector_2 = vector_6;
    vector_1 = vector_7;
LABEL_38:
    pointer_1->m128_u64[0] = soft_picture_dictionary;
    pointer_1->m128_u64[1] = value_6;
    pointer_1[1] = mm_div_ps(mm_add_ps(mm_movelh_ps(vector_1, mm_add_ps(vector_1, vector_2)), (Vec128)textures_block_16b3e0),
                             mm_shuffle_ps(vector_3, vector_3, 0));
    vector_4 = mm_cvtepi32_ps(mm_unpacklo_epi16(mm_insert_epi16(mm_cvtsi32_si128(value_8), buffer_2[0], 1), (Vec128)0LL));
    pointer_1[2] =
        mm_div_ps(mm_movelh_ps(mm_cvtepi32_ps(mm_unpacklo_epi16(mm_cvtsi32_si128(pointer_2[1].m128i_u32[1]), (Vec128)0LL)), vector_2),
                  mm_movelh_ps(vector_4, vector_4));
    if (value_2)
        pointer_1[2].m128_u64[1] = block_16b8d0;
    pointer_1[3].m128_f32[0] = (float)pointer_2[1].m128i_u8[12] / *(float *)&int_16c898;
    return 1;
}
#endif

// Decides the format of an entry and copies its blocks into an existing slot.
char upload_packed_texture_data(int arg_1, int64 arg_2, uint8 arg_3) {
    int value_1, value_2, value_3, value_10, value_19, value_20, value_22;
    char result, value_4, decode_picture;
    uint32 value_5, value_6, value_7, value_8, value_11, value_12;
    int64 value_9, value_13, value_14, value_15, value_18;
    uint64 value_16, value_17;
    bool value_21;
    uint8 *pointer_1;
    char *text_1;
    uint32 *pointer_2;
    uint128 *pointer_3;

    value_1 = AT(uint32, arg_2, 20);
    if (value_1 == 1) {
        value_2 = AT(uint32, arg_2, 16);
        value_3 = AT(uint16, arg_2, 18);
        LOW16(value_22) = 0;
        BYTE2(value_22) = (uint32)(value_2 + 31) >> 5;
        HIGH8(value_22) = (uint32)(value_3 + 31) >> 5;
        result = 0;
        if (AT(uint32, arg_2, 12) != 7360)
            return result;
        if (!(uint16)value_2)
            return result;
        result = 0;
        if ((uint16)value_2 > 0xA0u || (uint16)(value_3 - 1) > 0x5Bu)
            return result;
    LABEL_11:
        textures_long_219c30 = textures_long_20fbd8;
        textures_byte_20fc00 = 1;
        if (!textures_long_20fbf8 && !textures_byte_219c40)
            return 0;
        value_21 = textures_long_20fbf8 != 0;
        if (!(uint8)allocate_texture_slot_space(&value_22, &value_21, arg_3))
            return 0;
        value_4 = value_21;
        value_5 = (uint8)value_22;
        value_6 = (uint8)value_22 + BYTE2(value_22);
        value_7 = BYTE1(value_22);
        value_8 = BYTE1(value_22) + HIGH8(value_22);
        value_9 = 0;
        value_10 = arg_1;
        do {
            if (textures_data_20fc30[value_9]) {
                if (textures_data_20fc30[value_9 + 52] == value_4) {
                    value_11 = textures_data_20fc30[value_9 + 16];
                    if (value_11 + textures_data_20fc30[value_9 + 18] > value_5 && value_6 > value_11) {
                        value_12 = textures_data_20fc30[value_9 + 17];
                        if (value_12 + textures_data_20fc30[value_9 + 19] > value_7 && value_8 > value_12) {
                            pointer_1 = &textures_data_20fc30[value_9];
                            *((uint128 *)pointer_1 + 3) = 0;
                            *((uint128 *)pointer_1 + 2) = 0;
                            *((uint128 *)pointer_1 + 1) = 0;
                            *(uint128 *)pointer_1 = 0;
                        }
                    }
                }
            }
            value_9 += 64;
        } while (value_9 != 40960);
        text_1 = (char *)&textures_data_20fc70;
        value_13 = 40960;
        value_14 = textures_long_20fbd8;
        value_15 = 0;
        do {
            if (*(text_1 - 64) == 2) {
                value_16 = *((uint64 *)text_1 - 3);
                if (textures_long_20fbd8 - value_16 >= 3 && (!value_15 || value_16 < AT(uint64, value_15, 40)))
                    value_15 = (int64)(text_1 - 64);
            } else if (!*(text_1 - 64)) {
                text_1 -= 64;
            LABEL_40:
                value_15 = (int64)text_1;
                goto LABEL_41;
            }
            if (*text_1 == 2) {
                value_17 = *((uint64 *)text_1 + 5);
                if (textures_long_20fbd8 - value_17 >= 3 && (!value_15 || value_17 < AT(uint64, value_15, 40)))
                    value_15 = (int64)text_1;
            } else if (!*text_1) {
                goto LABEL_40;
            }
            text_1 += 128;
            value_13 -= 128;
        } while (value_13);
        if (!value_15)
            return 0;
        AT(uint128, value_15, 48) = 0;
        AT(uint128, value_15, 32) = 0;
        AT(uint128, value_15, 16) = 0;
        *(uint128 *)value_15 = 0;
    LABEL_41:
        pointer_2 = &textures_data_20fc70;
        value_18 = 40960;
        pointer_3 = 0;
        do {
            if (*((uint8 *)pointer_2 - 64) && *(pointer_2 - 15) == value_10)
                pointer_3 = pointer_2 - 16;
            if (*(uint8 *)pointer_2 && pointer_2[1] == value_10)
                pointer_3 = pointer_2;
            pointer_2 += 32;
            value_18 -= 128;
        } while (value_18);
        value_19 = value_22;
        value_20 = AT(uint32, arg_2, 40);
        *(uint8 *)value_15 = 2;
        AT(uint32, value_15, 4) = value_10;
        AT(uint64, value_15, 8) = 0;
        AT(uint32, value_15, 16) = value_19;
        AT(uint64, value_15, 20) = 0;
        AT(uint8, value_15, 28) = 0;
        AT(uint32, value_15, 29) = 0;
        AT(uint32, value_15, 32) = 0;
        AT(uint64, value_15, 40) = value_14;
        AT(uint32, value_15, 48) = value_20;
        AT(uint8, value_15, 52) = value_4;
        AT(uint64, value_15, 53) = 0;
        if (pointer_3) {
            pointer_3[3] = 0;
            pointer_3[2] = 0;
            pointer_3[1] = 0;
            *pointer_3 = 0;
        }
        decode_picture = decode_picture_into_slot(value_15, AT(uint64, arg_2, 32), arg_2);
        result = 1;
        if (!decode_picture) {
            AT(uint128, value_15, 48) = 0;
            AT(uint128, value_15, 32) = 0;
            AT(uint128, value_15, 16) = 0;
            *(uint128 *)value_15 = 0;
            return 0;
        }
        return result;
    }
    if ((AT(uint32, arg_2, 20) & 0xFFFE) != 2)
        return 0;
    LOW16(value_22) = 0;
    BYTE2(value_22) = BYTE2(value_1);
    HIGH8(value_22) = HIGH8(value_1);
    result = 0;
    if ((uint32)(value_1 - 0x1000000) <= 0xFFFFFFF && (uint32)BYTE2(value_1) - 1 <= 0xF && AT(uint32, arg_2, 12) < (uint32)0x20011LL)
        goto LABEL_11;
    return result;
}

// Copies the texture upload counters into the caller's record.
uint128 *get_texture_upload_stats(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[1] = textures_block_20fc18;
    *pointer_1 = textures_block_20fc08;
    return result;
}

// Clears all texture slots, pages and counters.
int64 reset_packed_texture_slots(void) {
    int64 result;

    for (result = 576; result != 41536; result += 640) {
        *(uint128 *)((char *)&textures_data_20fc30 + result - 528) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 544) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 560) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 576) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 512) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 496) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 480) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 464) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 448) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 432) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 416) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 400) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 384) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 368) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 352) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 336) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 272) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 288) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 304) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 320) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 208) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 224) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 240) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 256) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 192) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 176) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 160) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 144) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 128) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 112) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 96) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 80) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 64) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 48) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 32) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result - 16) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result + 48) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result + 32) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result + 16) = 0;
        *(uint128 *)((char *)&textures_data_20fc30 + result) = 0;
    }
    textures_long_219c38 = 0;
    textures_long_20fbf8 = 0;
    textures_long_20fbe0 = 0;
    textures_long_219c30 = 0;
    textures_byte_219c40 = 0;
    textures_byte_20fc00 = 0;
    textures_long_20fbd8 = 0;
    textures_block_20fc08 = 0;
    textures_block_20fc18 = 0;
    return result;
}

// Computes the memory address of a tile inside a tiled texture atlas.
int64 compute_tiled_texel_address(uint8 *pointer_1, int arg_1, int arg_2) {
    uint32 value_1, value_2, value_4;
    int64 value_3;

    value_1 = arg_1 + 8 * pointer_1[16];
    value_2 = arg_2 + 8 * pointer_1[17];
    if (pointer_1[52]) {
        value_3 = textures_long_20fbf8;
        value_4 = ((value_2 & 8) << 7) | ((value_1 & 8) << 8) | ((arg_2 & 4) << 6) | ((arg_1 & 4) << 7) | (uint8)((uint8)arg_1 << 6) |
                  (16 * (uint8)arg_2) & 0x30 | (((value_2 >> 4) * ((uint32)get_soft_picture_size() >> 6) + (value_1 >> 4)) << 12);
    } else {
        value_3 = textures_long_20fbe0;
        value_4 = (((value_2 & 4) << 6) | ((value_2 & 8) << 7) | ((value_1 & 0x10) << 7) | ((value_1 & 8) << 6) |
                   (32 * (arg_1 & 6) + 8 * (arg_1 & 1)) | (16 * (uint8)arg_2) & 0x30) +
                  (((((uint32)0xFFFFBLL + 1) & (value_2 >> 2)) + (value_1 >> 5)) << 12);
    }
    return value_3 + value_4;
}

// Chooses how to copy or decode a picture of a given format into an atlas slot.
char decode_picture_into_slot(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_4, value_7, value_10;
    uint32 value_2, value_3, value_5, value_6, value_8, value_9;
    char result;

    if (AT(uint16, arg_3, 20) == 1) {
        value_1 = AT(uint32, arg_3, 16);
        AT(uint32, arg_1, 20) = 0;
        AT(uint32, arg_1, 24) = value_1;
        AT(uint64, arg_1, 28) = 255;
        value_2 = 40;
        if (8 * (uint32)AT(uint8, arg_1, 18) < 0x28)
            value_2 = 8 * AT(uint8, arg_1, 18);
        value_3 = 23;
        if (8 * (uint32)AT(uint8, arg_1, 19) < 0x17)
            value_3 = 8 * AT(uint8, arg_1, 19);
        if ((AT(uint32, arg_1, 4) & 0x81000000) == 0x1000000) {
            compress_picture_into_slot((uint8 *)arg_1, arg_2, 0, value_2, value_3, 0x28u);
            return 1;
        }
        value_8 = value_2;
        value_9 = value_3;
        value_10 = 40;
        goto LABEL_16;
    }
    memcpy_import();
    result = 0;
    if (AT(uint16, arg_1, 24)) {
        value_4 = AT(uint16, arg_1, 26);
        if ((uint16)value_4) {
            value_5 = ((uint32)AT(uint16, arg_1, 24) + 3) >> 2;
            if (value_5 <= 8 * (uint32)AT(uint8, arg_1, 18)) {
                value_6 = (uint32)(value_4 + 3) >> 2;
                if (value_6 <= 8 * (uint32)AT(uint8, arg_1, 19)) {
                    value_7 = AT(uint16, arg_3, 20);
                    if (((value_5 * value_6) << ((value_7 == 3) + 3)) + 16 == AT(uint32, arg_3, 12)) {
                        if ((AT(uint32, arg_1, 4) & 0x81000000) == 0x1000000) {
                            compress_picture_into_slot((uint8 *)arg_1, arg_2 + 16, value_7 == 3, value_5, value_6, value_5);
                            return 1;
                        }
                        arg_2 += 16;
                        if (value_7 == 3 && !AT(uint8, arg_1, 52)) {
                            convert_blocks_into_tiles(arg_1, arg_2, value_5, value_6);
                            return 1;
                        }
                        value_8 = ((uint32)AT(uint16, arg_1, 24) + 3) >> 2;
                        value_9 = value_6;
                        value_10 = value_8;
                    LABEL_16:
                        copy_blocks_into_tiles((uint8 *)arg_1, arg_2, value_8, value_9, value_10);
                        return 1;
                    }
                }
            }
            return 0;
        }
    }
    return result;
}

// Decodes source picture blocks and builds mip levels in the atlas slot.
int64 compress_picture_into_slot(uint8 *pointer_1, int64 arg_1, int arg_2, uint32 arg_3, uint32 arg_4, uint32 arg_5) {
    int64 value_1, value_4, value_5, value_6, value_7, value_8, value_9, value_11, value_12;
    int value_2, value_3, value_10, value_13;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    uint32 value_14, value_15;
    uint8 *pointer_2;
    uint32 buffer_1[16];
    uint8 *pointer_3;

    value_15 = arg_3;
    value_13 = arg_2;
    value_7 = arg_1;
    pointer_3 = pointer_1;
    value_11 = textures_long_20fbd0;
    value_14 = arg_4;
    if (arg_4) {
        value_10 = (uint8)value_13 + 3;
        value_9 = arg_5;
        value_1 = value_15;
        value_8 = value_14;
        value_12 = 0;
        do {
            if (value_15) {
                value_2 = value_9 * value_12;
                value_3 = value_1 * value_12;
                value_4 = 0;
                do {
                    value_5 = value_7 + (uint32)(((uint32)value_4 + value_2) << value_10);
                    if ((uint8)value_13)
                        decode_bc_alpha_weighted_block(value_5, buffer_1);
                    else
                        decode_bc1_color_block(value_5, buffer_1);
                    value_6 = 0;
                    si128 = mm_load_si128((const Vec128 *)&block_16c1d0);
                    vector_1 = mm_load_si128((const Vec128 *)&textures_block_16b3f0);
                    do {
                        vector_2 = mm_load_si128((const Vec128 *)&buffer_1[value_6]);
                        vector_3 = mm_srli_epi32(vector_2, 0x18u);
                        vector_4 = mm_srli_epi16(
                            mm_mulhi_epu16(
                                mm_shuffle_epi32(mm_shufflehi_epi16(
                                                     mm_shufflelo_epi16(
                                                         mm_madd_epi16(mm_and_si128(mm_srli_epi32(vector_2, 0x10u), si128), vector_3), 232),
                                                     232),
                                                 232),
                                vector_1),
                            7u);
                        vector_5 = mm_srli_epi16(
                            mm_mulhi_epu16(
                                mm_shuffle_epi32(
                                    mm_shufflehi_epi16(
                                        mm_shufflelo_epi16(mm_madd_epi16(mm_and_si128(mm_srli_epi32(vector_2, 8u), si128), vector_3), 232),
                                        232),
                                    232),
                                vector_1),
                            7u);
                        vector_6 = mm_srli_epi16(
                            mm_mulhi_epu16(
                                mm_shuffle_epi32(mm_shufflehi_epi16(
                                                     mm_shufflelo_epi16(mm_madd_epi16(mm_and_si128(vector_2, si128), vector_3), 232), 232),
                                                 232),
                                vector_1),
                            7u);
                        vector_7 = mm_unpacklo_epi16((Vec128)0LL, vector_4);
                        vector_8 = mm_max_epi16(mm_max_epi16(vector_4, vector_5), vector_6);
                        *(Vec128 *)&buffer_1[value_6] =
                            mm_or_si128(mm_or_si128(mm_slli_epi32(mm_unpacklo_epi16(vector_5, (Vec128)0LL), 8u),
                                                    mm_or_si128(mm_unpacklo_epi16(vector_6, (Vec128)0LL), vector_7)),
                                        mm_slli_epi32(mm_unpacklo_epi16(vector_8, vector_8), 0x18u));
                        value_6 += 4;
                    } while (value_6 != 16);
                    encode_bc_texture_block(buffer_1, value_11 + 16 * (value_4++ + value_3));
                } while (value_4 != value_1);
            }
            ++value_12;
        } while (value_12 != value_8);
    }
    pointer_2 = pointer_3;
    if (pointer_3[52]) {
        pointer_3[28] = -1;
        return (int64)copy_blocks_into_tiles(pointer_2, value_11, value_15, value_14, value_15);
    } else {
        pointer_3[29] = -1;
        return convert_blocks_into_tiles(pointer_2, value_11, value_15, value_14);
    }
}

// Copies compressed blocks row by row into the tiled memory and flushes them.
const void *copy_blocks_into_tiles(uint8 *pointer_1, int64 arg_1, int arg_2, uint32 arg_3, int arg_4) {
    uint8 value_1;
    int value_2, value_3, value_4, value_6;
    uint32 value_5, value_7;
    const void *result;

    value_1 = pointer_1[52];
    result = (const void *)memcpy_import();
    value_7 = arg_3;
    if (arg_3) {
        result = (const void *)(8LL * value_1 + 8);
        value_2 = 0;
        value_3 = 0;
        do {
            if (arg_2) {
                value_4 = 0;
                do {
                    compute_tiled_texel_address(pointer_1, value_4, value_3);
                    result = (const void *)memcpy_import();
                    ++value_4;
                } while (arg_2 != value_4);
            }
            ++value_3;
            value_2 += arg_4;
        } while (value_3 != value_7);
        value_5 = 0;
        do {
            if (arg_2) {
                value_6 = 0;
                do {
                    result = (const void *)compute_tiled_texel_address(pointer_1, value_6, value_5);
                    mm_clflush(result);
                    if (long_1fbc98)
                        result = (const void *)((long (*)())long_1fbc98)(result);
                    ++value_6;
                } while (arg_2 != value_6);
            }
            value_5 += 4;
        } while (value_5 < value_7);
    }
    mm_mfence();
    *(uint64 *)&textures_block_20fc08 = textures_block_20fc08 + 1;
    return result;
}

// Converts blocks to another format and writes them into the tiled memory.
int64 convert_blocks_into_tiles(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int64 result, value_4, value_6, value_10, value_11, value_12, value_13, value_14, value_18;
    bool value_1;
    uint8 value_2, value_3;
    int value_5, value_9, value_15;
    uint32 value_7, value_8, value_16, value_17;
    uint8 buffer_1[64];
    uint8 buffer_2[8];
    uint8 *pointer_1;
    uint8 *pointer_2;

    value_10 = arg_2;
    result = AT(uint8, arg_1, 29);
    pointer_2 = (uint8 *)arg_1;
    AT(uint8, arg_1, 28) = result;
    if (arg_4) {
        value_1 = (uint8)result < 2u;
        value_2 = (uint8)result >> 1;
        value_3 = 1;
        if (!value_1)
            value_3 = value_2;
        value_15 = value_3;
        pointer_1 = pointer_2 + 53;
        value_17 = arg_4;
        value_12 = arg_4;
        value_11 = arg_3;
        value_13 = 16LL * arg_3;
        LOW32(result) = 0;
        value_18 = 0;
        value_4 = 0;
        value_16 = arg_3;
        do {
            value_14 = (uint32)result;
            if (arg_3) {
                value_5 = value_18;
                value_6 = 0;
                do {
                    decode_bc_alpha_weighted_block(value_10 + (value_5 & 0xFFFFFFF0), buffer_1);
                    decode_bc7_like_block(buffer_1, value_15, buffer_2);
                    if (value_14 == value_6)
                        memcpy_import();
                    compute_tiled_texel_address(pointer_2, value_6, value_4);
                    memcpy_import();
                    ++value_6;
                    value_5 += 16;
                } while (value_11 != value_6);
            }
            ++value_4;
            value_18 += value_13;
            result = (uint32)(value_14 - 1);
            arg_3 = value_16;
        } while (value_4 != value_12);
        value_7 = value_17;
        if (value_17) {
            value_8 = 0;
            do {
                if (arg_3) {
                    value_9 = 0;
                    do {
                        result = compute_tiled_texel_address(pointer_2, value_9, value_8);
                        mm_clflush((const void *)result);
                        if (long_1fbc98)
                            result = ((long (*)())long_1fbc98)(result);
                        ++value_9;
                    } while (arg_3 != value_9);
                }
                value_8 += 4;
            } while (value_8 < value_7);
        }
    }
    mm_mfence();
    *(uint64 *)&textures_block_20fc08 = textures_block_20fc08 + 1;
    return result;
}

// Tries several tile sizes to find space for a new texture slot.
int64 allocate_texture_slot_space(int64 arg_1, uint8 *pointer_1, int64 arg_2) {
    uint32 value_1;
    char value_2;
    int value_3;

    value_2 = arg_2;
    value_3 = (uint8)*pointer_1;
    LOW8(value_1) = 1;
    if ((uint8)evict_and_place_texture_slot((uint8 *)arg_1, value_3, arg_2, AT(uint8, arg_1, 2), AT(uint8, arg_1, 3)))
        return value_1;
    if ((uint8)evict_and_place_texture_slot((uint8 *)arg_1, value_3, value_2, 1, 1))
        return value_1;
    value_1 = 0;
    if (!*pointer_1)
        return value_1;
    if (!value_2)
        return value_1;
    *pointer_1 = 0;
    LOW8(value_1) = 1;
    if ((uint8)evict_and_place_texture_slot((uint8 *)arg_1, 0, 1, AT(uint8, arg_1, 2), AT(uint8, arg_1, 3)))
        return value_1;
    else
        return evict_and_place_texture_slot((uint8 *)arg_1, 0, 1, 1, 1);
}

// Searches the 640 slots for a free place in a page, evicting old ones.
int64 evict_and_place_texture_slot(uint8 *pointer_1, int arg_1, char arg_2, int arg_3, int arg_4) {
    int64 value_1, i, value_2, value_12, value_14, value_18, value_25, value_27;
    uint64 value_3, value_4, value_5, value_7, value_9, value_10, value_11, value_13, value_22, value_24, value_28;
    uint8 value_6, value_31, value_32;
    uint32 value_8, soft_picture_size, value_15, value_21;
    Vec128 vector_1;
    char value_16, value_23, value_29, value_30;
    int value_17, value_19, value_26;
    bool value_20;
    char *text_1;
    char *text_2;

    value_31 = pointer_1[2];
    value_32 = pointer_1[3];
    memset();
    value_29 = arg_1;
    if (arg_1) {
        value_1 = ((uint32)get_soft_picture_size() >> 5) - 1;
        textures_data_219c42[32 * value_1 - 1 + ((uint32)get_soft_picture_size() >> 5)] = -1;
    }
    for (i = 0; i != 640; ++i) {
        value_2 = i << 6;
        if (*((uint8 *)&textures_data_20fc30 + 64 * i) && *((uint8 *)&textures_data_20fc30 + value_2 + 52) == value_29 &&
            *((uint8 *)&textures_data_20fc30 + value_2 + 19)) {
            value_3 = *((uint8 *)&textures_data_20fc30 + value_2 + 17);
            value_4 = value_3 + *((uint8 *)&textures_data_20fc30 + value_2 + 19);
            value_5 = *((uint8 *)&textures_data_20fc30 + value_2 + 16);
            value_6 = *((uint8 *)&textures_data_20fc30 + value_2 + 18);
            value_7 = value_5 + value_6;
            value_8 = i + 1;
            value_9 = value_5 + 1;
            if (value_7 > value_5 + 1)
                value_9 = value_5 + *((uint8 *)&textures_data_20fc30 + value_2 + 18);
            value_10 = value_9 - value_5;
            value_11 = value_10 & 0xFFFFFFFFFFFFFFF0LL;
            vector_1 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128(value_8), 0), 0);
            value_12 = (uint32)((uint32)value_3 << 6);
            text_1 = (char *)&textures_data_219c42[value_5 + 8] + value_12;
            text_2 = (char *)textures_data_219c42 + value_12;
            do {
                if (value_6) {
                    value_13 = value_5;
                    if (value_10 < 0x10)
                        goto LABEL_52;
                    value_14 = 0;
                    do {
                        *(Vec128 *)&text_1[2 * value_14 - 16] = vector_1;
                        *(Vec128 *)&text_1[2 * value_14] = vector_1;
                        value_14 += 16;
                    } while (value_11 != value_14);
                    value_13 = (value_10 & 0xFFFFFFFFFFFFFFF0LL) + value_5;
                    if (value_10 != value_11) {
                    LABEL_52:
                        do
                            *(uint16 *)&text_2[2 * value_13++] = value_8;
                        while (value_13 < value_7);
                    }
                }
                ++value_3;
                text_1 += 64;
                text_2 += 64;
            } while (value_3 < value_4);
        }
    }
    soft_picture_size = 16;
    if (value_29)
        soft_picture_size = (uint32)get_soft_picture_size() >> 5;
    value_15 = 0;
    value_16 = 0;
    if (soft_picture_size >= value_32) {
        value_17 = value_31 * value_32;
        value_18 = textures_long_20fbd8;
        value_30 = 0;
        value_28 = 0;
        while (soft_picture_size < value_31) {
        LABEL_23:
            value_15 += arg_4;
            if (value_15 + value_32 > soft_picture_size) {
                value_15 = 0;
                goto LABEL_47;
            }
        }
        value_19 = 0;
        while (value_17) {
            value_20 = 1;
            value_21 = 0;
            value_22 = 0;
            value_23 = 1;
            do {
                value_25 = value_19 + value_21 % value_31;
                value_26 = textures_data_219c42[32 * (uint64)(value_15 + value_21 / value_31) + value_25];
                if (textures_data_219c42[32 * (uint64)(value_15 + value_21 / value_31) + value_25]) {
                    if (value_26 == 0xFFFF)
                        goto LABEL_27;
                    value_27 = (uint32)(value_26 - 1);
                    value_20 = value_20 && *((uint8 *)&textures_data_20fc30 + 64 * value_27) == 2 &&
                               (uint64)(value_18 - *((uint64 *)&textures_data_20fc30 + 8 * value_27 + 5)) >= 3;
                    value_24 = *((uint64 *)&textures_data_20fc30 + 8 * value_27 + 5);
                    if (value_24 > value_22)
                        value_22 = value_24;
                    value_23 = 0;
                }
                ++value_21;
            } while (value_17 != value_21);
            if ((value_23 & 1) != 0)
                break;
            if (arg_2 && value_20 && ((value_30 & 1) == 0 || value_22 < value_28)) {
                *pointer_1 = value_19;
                pointer_1[1] = value_15;
                pointer_1[2] = value_31;
                pointer_1[3] = value_32;
                value_30 = 1;
                value_28 = value_22;
            }
        LABEL_27:
            value_19 += arg_3;
            if (value_19 + (uint32)value_31 > soft_picture_size)
                goto LABEL_23;
        }
        *pointer_1 = value_19;
        pointer_1[1] = value_15;
        pointer_1[2] = value_31;
        pointer_1[3] = value_32;
        LOW8(value_15) = 1;
    LABEL_47:
        value_16 = value_30;
    }
    LOW8(value_15) = (value_16 | value_15) & 1;
    return value_15;
}

// Allocates the texture staging buffer and flags a failure.
int64 allocate_texture_staging_memory(void) {
    int64 result;

    result = malloc((int64)0x4C090LL);
    textures_long_20fbd0 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Stores the game functions and a callback for drawing game textures.
int64 set_texture_dictionary_functions(int64 arg_1, int64 arg_2) {
    int64 result;

    result = AT(uint64, arg_1, 16);
    textures_long_21acb0 = result;
    textures_block_21aca0 = *(uint128 *)arg_1;
    textures_long_21acb8 = arg_2;
    return result;
}

// Finds or adds a game texture by hash and loads it under a lock.
int64 request_game_texture(uint32 hash_name_lowercase_2, int64 arg_1, uint8 arg_2) {
    uint64 strlen_2, malloc_2;
    uint32 value_1;
    int value_2;
    int64 value_3, value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12;
    char value_6;
    bool game_texture_dictionary;

    if (!arg_1)
        return 0;
    strlen_2 = strlen();
    value_1 = 0;
    if (!hash_name_lowercase_2 || !(uint64)textures_block_21aca0 || strlen_2 > 0x1FF)
        return value_1;
    value_2 = textures_int_21acc8;
    if (textures_int_21acc8 <= 0) {
        value_4 = 0;
        if (arg_2)
            goto LABEL_11;
    } else {
        value_3 = 0;
        while (1) {
            value_4 = textures_data_21ace0[value_3];
            if (AT(uint32, value_4, 16) == hash_name_lowercase_2)
                break;
            if (textures_int_21acc8 == ++value_3) {
                value_4 = 0;
                break;
            }
        }
        if (arg_2) {
        LABEL_11:
            if (value_4)
                goto LABEL_32;
        LABEL_20:
            if (textures_int_21acc8 > 1023)
                goto LABEL_24;
            malloc_2 = malloc(1704);
            if (malloc_2) {
                value_4 = malloc_2;
                memset();
                *(uint64 *)value_4 = &textures_data_1be010;
                value_5 = textures_int_21acc8++;
                textures_data_21ace0[value_5] = value_4;
                goto LABEL_32;
            }
            value_2 = textures_int_21acc8;
            if (textures_int_21acc8 > 0) {
            LABEL_24:
                value_6 = value_2;
                if (value_2 == 1) {
                    value_7 = 0;
                    value_4 = 0;
                } else {
                    value_10 = value_2 & 0x7FFFFFFE;
                    value_7 = 0;
                    value_4 = 0;
                    do {
                        value_11 = textures_data_21ace0[value_7];
                        if (!AT(uint32, value_11, 16) && (!value_4 || AT(uint32, value_11, 20) < AT(uint32, value_4, 20)))
                            value_4 = textures_data_21ace0[value_7];
                        value_12 = textures_data_21ace0[value_7 + 1];
                        if (!AT(uint32, value_12, 16) && (!value_4 || AT(uint32, value_12, 20) < AT(uint32, value_4, 20)))
                            value_4 = textures_data_21ace0[value_7 + 1];
                        value_7 += 2;
                    } while (value_10 != value_7);
                }
                if ((value_6 & 1) != 0) {
                    value_8 = textures_data_21ace0[value_7];
                    if (!AT(uint32, value_8, 16) && (!value_4 || AT(uint32, value_8, 20) < AT(uint32, value_4, 20)))
                        value_4 = textures_data_21ace0[value_7];
                }
                if (!value_4)
                    return 0;
                goto LABEL_32;
            }
            return 0;
        }
    }
    if (!value_4) {
        if (textures_int_21acc0 > 895)
            return 0;
        goto LABEL_20;
    }
    if (AT(uint8, value_4, 24) && textures_int_21acc0 > 895)
        return 0;
LABEL_32:
    if (!AT(uint32, value_4, 16)) {
        textures_int_21acc0 += arg_2 ^ 1;
        AT(uint8, value_4, 24) = arg_2;
        goto LABEL_36;
    }
    textures_int_21acc0 = textures_int_21acc0 - (AT(uint8, value_4, 24) ^ 1) + (arg_2 ^ 1);
    AT(uint8, value_4, 24) = arg_2;
    value_9 = arg_1;
    if ((uint32)strcmp()) {
    LABEL_36:
        AT(uint32, value_4, 28) += -3 * ((AT(uint32, value_4, 28) + 1) / 3) + 1;
        value_9 = arg_1;
        memcpy_import();
        AT(uint64, value_4, 8) = value_4 + ((int64)AT(int, value_4, 28) << 9) + 168;
    }
    AT(uint32, value_4, 16) = hash_name_lowercase_2;
    (*((void (**)(uint64, int64))&textures_block_21aca0 + 1))(textures_block_21aca0 + 304, value_9);
    game_texture_dictionary = load_game_texture_dictionary(value_4);
    textures_long_21acb0(textures_block_21aca0 + 304);
    LOW8(value_1) = 1;
    if (!game_texture_dictionary) {
        release_game_texture(hash_name_lowercase_2);
        return 0;
    }
    return value_1;
}

// Walks a texture dictionary in the game's memory and creates its pictures.
bool load_game_texture_dictionary(int64 arg_1) {
    int64 value_1, value_4, value_5, value_8, paged_hash_entry, value_13, value_14, value_17, value_18, value_19, value_20, value_27,
        value_28, value_29;
    int64 value_30, value_31, value_33, value_35;
    int value_2, value_3, value_11, value_24, value_32;
    uint64 value_6, value_7, value_21, value_25, value_34;
    char value_9, value_15, value_22;
    uint32 value_10, value_12, value_16, value_23, value_26;
    int128 wide_1, wide_2, wide_3;
    int128 *pointer_1;
    int128 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    uint64 *texture_dictionary_entry;
    uint64 *pointer_5;
    uint64 *texture_dictionary_entry_2;
    uint64 buffer_1[16];
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;
    uint64 *texture_dictionary_entry_3;

    value_1 = arg_1;
    wide_1 = 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    pointer_8 = texture_dictionary_entry_2;
    memcpy_import();
    value_31 = (uint32)texture_dictionary_entry_2;
    memcpy_import();
    value_32 = (int)texture_dictionary_entry_2;
    memcpy_import();
    value_28 = (uint32)texture_dictionary_entry_2;
    memcpy_import();
    value_2 = 0;
    if ((uint64)(texture_dictionary_entry_2 - 0x2000) >> 16 > 0x7FFFFFFE || ((uint8)texture_dictionary_entry_2 & 7) != 0 ||
        (uint64)(texture_dictionary_entry_2 - 0x2000) >= 0x7FFFFFFF0000LL || ((uint8)texture_dictionary_entry_2 & 7) != 0 ||
        (uint64)(texture_dictionary_entry_2 - 0x2000) >= 0x7FFFFFFF0000LL || ((uint8)texture_dictionary_entry_2 & 7) != 0 ||
        (uint64)(pointer_8 - 0x2000) >= 0x7FFFFFFF0000LL || ((uint8)pointer_8 & 7) != 0) {
    LABEL_90:
        value_3 = 0;
        goto LABEL_91;
    }
    pointer_6 = texture_dictionary_entry_2;
    value_3 = 0;
    if ((uint32)(value_31 - 1) > 0xFFFF)
        goto LABEL_91;
    LOW32(value_29) = (uint32)texture_dictionary_entry_2;
    value_33 = arg_1;
    value_27 = arg_1 + 48;
    value_35 = 0;
    pointer_1 = &wide_3;
    value_4 = 0;
    pointer_7 = texture_dictionary_entry_2;
    texture_dictionary_entry_3 = texture_dictionary_entry_2;
    do {
        memcpy_import();
        memcpy_import();
        value_30 = value_4;
        if ((uint64)(wide_3 - 0x10000) < 0x7FFFFFFF0000LL && (wide_3 & 7) == 0) {
            memcpy_import();
            if ((uint32)(DWORD1(wide_3) - 1) <= 0xFFFF && (uint64)(*((uint64 *)&wide_3 + 1) - 0x10000LL) < 0x7FFFFFFF0000LL &&
                (BYTE8(wide_3) & 7) == 0) {
                value_5 = *((uint64 *)&wide_3 + 1) + 4LL;
                value_6 = 0;
                value_34 = DWORD1(wide_3);
                do {
                    value_8 = value_5;
                    pointer_2 = pointer_1;
                    memcpy_import();
                    value_9 = wide_3 - value_32;
                    value_10 = (uint32)0x3FFFFFLL & (wide_3 - value_32);
                    if (value_10 == (uint32)0x3FFFFFLL || value_10 >= (uint32)value_29 ||
                        (memcpy_import(), value_11 = (uint8)wide_3, !_bittest(&value_11, value_9 & 7))) {
                        pointer_1 = pointer_2;
                        value_5 = value_8;
                        value_7 = value_34;
                        if ((uint32)value_34 > (uint32)0x10000LL)
                            break;
                        goto LABEL_19;
                    }
                    memcpy_import();
                    pointer_1 = pointer_2;
                    if ((uint64)(wide_3 - 0x10000) >= 0x7FFFFFFF0000LL || (wide_3 & 7) != 0) {
                        value_12 = value_35;
                        value_5 = value_8;
                        value_7 = value_34;
                        goto LABEL_45;
                    }
                    memcpy_import();
                    value_5 = value_8;
                    value_7 = value_34;
                    if ((uint64)(wide_3 - 0x10000) < 0x7FFFFFFF0000LL && (wide_3 & 7) == 0) {
                        memcpy_import();
                        wide_2 = wide_3;
                        if ((int)wide_3 - 1 <= (uint32)0xFFFFDLL + 2 &&
                            (16843009 * (((((uint32)wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) & 0x33333333) +
                                          ((((uint32)wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) >> 2) & 0x33333333) +
                                          (((((uint32)wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) & 0x33333333) +
                                            ((((uint32)wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) >> 2) & 0x33333333)) >>
                                           4)) &
                                         0xF0F0F0F)) >>
                                24 <= 1 &&
                            (uint64)(*((uint64 *)&wide_3 + 1) - 0x10000LL) < 0x7FFFFFFF0000LL && (BYTE8(wide_3) & 7) == 0) {
                            if ((uint32)wide_1 < (uint32)wide_3)
                                wide_1 = wide_2;
                            paged_hash_entry = lookup_paged_hash_entry((int *)&wide_2, AT(uint32, value_33, 16), 0);
                            if (paged_hash_entry) {
                                value_12 = 8;
                                if ((uint32)value_35 == 8)
                                    goto LABEL_45;
                                pointer_3 = (int64 *)(paged_hash_entry + 8);
                                if (AT(uint64, paged_hash_entry, 8) == value_33) {
                                    value_13 = AT(uint32, value_33, 32);
                                    pointer_4 = (int64 *)value_27;
                                    if ((int)value_13 <= 0) {
                                    LABEL_39:
                                        value_14 = 0;
                                    } else {
                                        while ((int64 *)*(pointer_4 - 1) != pointer_3) {
                                            pointer_4 += 2;
                                            if (!--value_13)
                                                goto LABEL_39;
                                        }
                                    LABEL_42:
                                        value_14 = *pointer_4;
                                    }
                                    value_16 = value_35 + 1;
                                    value_17 = 2LL * (int)value_35;
                                    buffer_1[value_17 - 1] = pointer_3;
                                    buffer_1[value_17] = value_14;
                                    *pointer_3 = value_33;
                                    value_12 = value_16;
                                    goto LABEL_45;
                                }
                                value_15 = textures_long_21acb8(paged_hash_entry, 16);
                                pointer_4 = pointer_3;
                                if (value_15)
                                    goto LABEL_42;
                            }
                        }
                    }
                    value_12 = value_35;
                LABEL_45:
                    value_35 = value_12;
                    if ((uint32)value_7 > (uint32)0x10000LL)
                        break;
                LABEL_19:
                    ++value_6;
                } while (value_6 < value_7);
            }
        }
        value_4 = value_30 + 1;
    } while (value_30 + 1 != value_31);
    value_2 = wide_1;
    value_3 = value_35;
    if ((uint32)value_35) {
        value_1 = value_33;
        goto LABEL_91;
    }
    value_1 = value_33;
    if ((uint32)wide_1) {
        texture_dictionary_entry = find_texture_dictionary_entry((uint32 *)&wide_1, AT(uint32, value_33, 16), value_33);
        if (texture_dictionary_entry)
            goto LABEL_50;
        memcpy_import();
        value_18 = wide_3;
        memcpy_import();
        value_19 = wide_3;
        memcpy_import();
        value_30 = wide_3;
        memcpy_import();
        value_29 = wide_3;
        memcpy_import();
        value_31 = (uint32)wide_3;
        memcpy_import();
        value_32 = wide_3;
        memcpy_import();
        value_28 = (uint32)wide_3;
        memcpy_import();
        value_3 = 0;
        value_2 = 1;
        if ((uint64)(value_18 - 0x10000) < 0x7FFFFFFF0000LL && (value_18 & 7) == 0 && (uint64)(value_19 - 0x10000) < 0x7FFFFFFF0000LL &&
            (value_19 & 7) == 0 && (uint64)(value_30 - 0x10000) < 0x7FFFFFFF0000LL && (value_30 & 7) == 0 &&
            (uint64)(value_29 - 0x10000) < 0x7FFFFFFF0000LL && (value_29 & 7) == 0 && (uint32)(value_31 - 1) <= 0xFFFF) {
            LOW32(value_35) = wide_3;
            texture_dictionary_entry_3 = 0;
            pointer_5 = 0;
            pointer_6 = (uint64 *)value_18;
            pointer_7 = (uint64 *)value_19;
            while (1) {
                pointer_8 = pointer_5;
                memcpy_import();
                memcpy_import();
                if ((uint64)(wide_3 - 0x10000) < 0x7FFFFFFF0000LL && (wide_3 & 7) == 0) {
                    memcpy_import();
                    if ((uint32)(DWORD1(wide_3) - 1) <= 0xFFFF && (uint64)(*((uint64 *)&wide_3 + 1) - 0x10000LL) < 0x7FFFFFFF0000LL &&
                        (BYTE8(wide_3) & 7) == 0)
                        break;
                }
            LABEL_62:
                pointer_5 = (uint64 *)((char *)pointer_8 + 1);
                value_1 = value_33;
                if ((uint64 *)((char *)pointer_8 + 1) == (uint64 *)value_31) {
                    texture_dictionary_entry = texture_dictionary_entry_3;
                    if (!texture_dictionary_entry_3)
                        goto LABEL_90;
                LABEL_50:
                    texture_dictionary_entry_2 = texture_dictionary_entry;
                    buffer_1[0] = 0;
                    value_2 = 1;
                    value_3 = 1;
                    goto LABEL_91;
                }
            }
            value_20 = *((uint64 *)&wide_3 + 1) + 4LL;
            value_21 = 1;
            value_34 = DWORD1(wide_3);
            while (2) {
                memcpy_import();
                value_22 = wide_3 - value_32;
                value_23 = (uint32)0x3FFFFFLL & (wide_3 - value_32);
                if (value_23 == (uint32)0x3FFFFFLL || value_23 >= (uint32)value_35 ||
                    (memcpy_import(), value_24 = (uint8)wide_3, !_bittest(&value_24, value_22 & 7))) {
                    value_25 = value_34;
                } else {
                    memcpy_import();
                    if ((uint64)(wide_3 - 0x10000) >= 0x7FFFFFFF0000LL || (wide_3 & 7) != 0) {
                        value_25 = value_34;
                        if ((uint32)value_34 > (uint32)0x10000LL)
                            goto LABEL_62;
                        goto LABEL_85;
                    }
                    memcpy_import();
                    value_25 = value_34;
                    if ((uint64)(wide_3 - 0x10000) < 0x7FFFFFFF0000LL && (wide_3 & 7) == 0) {
                        memcpy_import();
                        wide_2 = wide_3;
                        if ((int)wide_3 - 1 <= (uint32)0xFFFFDLL + 2) {
                            value_26 = ((wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) & 0x33333333) +
                                       ((((uint32)wide_3 - (((uint32)wide_3 >> 1) & 0x55555555)) >> 2) & 0x33333333);
                            if ((16843009 * ((value_26 + (value_26 >> 4)) & 0xF0F0F0F)) >> 24 <= 1 &&
                                (uint64)(*((uint64 *)&wide_3 + 1) - 0x10000LL) < 0x7FFFFFFF0000LL && (BYTE8(wide_3) & 7) == 0 &&
                                !texture_dictionary_entry_3) {
                                texture_dictionary_entry_3 =
                                    find_texture_dictionary_entry((uint32 *)&wide_2, AT(uint32, value_33, 16), value_33);
                                if ((uint32)value_25 > (uint32)0x10000LL)
                                    goto LABEL_62;
                                goto LABEL_85;
                            }
                        }
                    }
                }
                if ((uint32)value_25 > (uint32)0x10000LL)
                    goto LABEL_62;
            LABEL_85:
                value_20 += 8;
                if (value_21++ >= value_25)
                    goto LABEL_62;
                continue;
            }
        }
    }
LABEL_91:
    memcpy_import();
    AT(uint32, value_1, 32) = value_3;
    return value_3 != 0 || value_2 == 0;
}

// Removes a loaded game texture entry and frees its pictures.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
void release_game_texture(int hash_name_lowercase_2) {
    int64 value_1, value_2, value_3, paged_hash_entry, value_10, value_11, value_12, value_13, value_14, value_22, value_23, value_24,
        value_27, value_28;
    uint64 value_4, value_5;
    char value_6;
    uint32 value_7, value_9, value_26;
    int value_8, value_25;
    Vec128 vector_1, vector_2, si128, vector_3, vector_4;
    uint8 value_15, value_16, value_17, value_18, value_19;
    bool value_20;
    int8 value_21;
    uint64 *pointer_1;
    uint64 buffer_1[2];
    const Vec128 *pointer_2;
    const Vec128 *pointer_3;
    const Vec128 *pointer_4;
    const Vec128 *pointer_5;
    const Vec128 *pointer_6;

    if (hash_name_lowercase_2 && textures_int_21acc8 > 0) {
        value_1 = 0;
        while (1) {
            value_2 = textures_data_21ace0[value_1];
            if (AT(uint32, value_2, 16) == hash_name_lowercase_2)
                break;
            if (textures_int_21acc8 == ++value_1)
                return;
        }
        (*((void (**)(uint64))&textures_block_21aca0 + 1))(textures_block_21aca0 + 304);
        memcpy_import();
        memcpy_import();
        pointer_5 = pointer_6;
        memcpy_import();
        pointer_4 = pointer_6;
        memcpy_import();
        pointer_3 = pointer_6;
        memcpy_import();
        value_24 = (uint32)pointer_6;
        memcpy_import();
        value_25 = (int)pointer_6;
        memcpy_import();
        value_23 = (uint32)pointer_6;
        memcpy_import();
        pointer_2 = pointer_6;
        if ((uint64)&pointer_6[-4096] >> 16 <= 0x7FFFFFFE && ((uint8)pointer_2 & 7) == 0 && (uint64)&pointer_5[-4096] < 0x7FFFFFFF0000LL &&
            ((uint8)pointer_5 & 7) == 0 && (uint64)&pointer_4[-4096] < 0x7FFFFFFF0000LL && ((uint8)pointer_4 & 7) == 0 &&
            (uint64)&pointer_3[-4096] < 0x7FFFFFFF0000LL && ((uint8)pointer_3 & 7) == 0 && (uint32)(value_24 - 1) <= 0xFFFF) {
            value_26 = (uint32)pointer_6;
            value_3 = 0;
            do {
                value_22 = value_3;
                memcpy_import();
                memcpy_import();
                if ((uint64)&pointer_6[-4096] < 0x7FFFFFFF0000LL && ((uint8)pointer_6 & 7) == 0) {
                    memcpy_import();
                    value_4 = (uint64)pointer_6 >> 32;
                    if ((uint32)(HIGH32(pointer_6) - 1) <= 0xFFFF) {
                        value_27 = value_28;
                        if ((uint64)(value_28 - 0x10000) < 0x7FFFFFFF0000LL && (value_27 & 7) == 0) {
                            value_27 += 4;
                            value_5 = 0;
                            do {
                                memcpy_import();
                                value_6 = (uint8)pointer_6 - value_25;
                                value_7 = (uint32)0x3FFFFFLL & ((uint32)pointer_6 - value_25);
                                if (value_7 != (uint32)0x3FFFFFLL && value_7 < value_26) {
                                    memcpy_import();
                                    value_8 = (uint8)pointer_6;
                                    if (_bittest(&value_8, value_6 & 7)) {
                                        memcpy_import();
                                        if ((uint64)&pointer_6[-4096] < 0x7FFFFFFF0000LL && ((uint8)pointer_6 & 7) == 0) {
                                            memcpy_import();
                                            if ((uint64)&pointer_6[-4096] < 0x7FFFFFFF0000LL && ((uint8)pointer_6 & 7) == 0) {
                                                memcpy_import();
                                                buffer_1[0] = pointer_6;
                                                buffer_1[1] = value_28;
                                                if ((int)pointer_6 - 1 <= (uint32)0xFFFFDLL + 2) {
                                                    value_9 =
                                                        (((uint32)pointer_6 - (((uint32)pointer_6 >> 1) & 0x55555555)) & 0x33333333) +
                                                        ((((uint32)pointer_6 - (((uint32)pointer_6 >> 1) & 0x55555555)) >> 2) & 0x33333333);
                                                    if ((16843009 * ((value_9 + (value_9 >> 4)) & 0xF0F0F0F)) >> 24 <= 1 &&
                                                        (uint64)(value_28 - 0x10000) < 0x7FFFFFFF0000LL && (value_28 & 7) == 0) {
                                                        pointer_6 = 0;
                                                        paged_hash_entry =
                                                            lookup_paged_hash_entry((int *)buffer_1, AT(uint32, value_2, 16), &pointer_6);
                                                        if (paged_hash_entry) {
                                                            if (AT(uint64, paged_hash_entry, 8) == value_2) {
                                                                value_10 = AT(uint32, value_2, 32);
                                                                if ((int)value_10 <= 0)
                                                                    goto LABEL_44;
                                                                pointer_1 = (uint64 *)(paged_hash_entry + 8);
                                                                value_11 = 16 * value_10;
                                                                value_12 = 0;
                                                                while (*(uint64 **)(value_2 + value_12 + 40) != pointer_1) {
                                                                    value_12 += 16;
                                                                    if (value_11 == value_12)
                                                                        goto LABEL_44;
                                                                }
                                                                value_13 = *(uint64 *)(value_2 + value_12 + 48);
                                                                if (value_13) {
                                                                    *pointer_1 = value_13;
                                                                } else {
                                                                LABEL_44:
                                                                    value_14 = (paged_hash_entry - (int64)pointer_6 - 16) >> 4;
                                                                    vector_1 = mm_cvtsi32_si128(pointer_6->m128i_u32[2]);
                                                                    value_15 = mm_movemask_epi8(mm_cmpeq_epi8(
                                                                        mm_loadl_epi64(pointer_6), (Vec128)textures_block_16c220));
                                                                    value_16 = ((value_15 - ((value_15 >> 1) & 0x55)) & 0x33) +
                                                                               (((uint8)(value_15 - ((value_15 >> 1) & 0x55)) >> 2) & 0x33);
                                                                    vector_2 = mm_unpacklo_epi8(vector_1, vector_1);
                                                                    si128 = mm_load_si128((const Vec128 *)&textures_block_16bf60);
                                                                    value_17 = mm_movemask_ps((Vec128)mm_cmpeq_epi8(
                                                                        mm_unpacklo_epi16(vector_2, vector_2), si128));
                                                                    value_18 = ((value_17 - ((value_17 >> 1) & 5)) & 0x33) +
                                                                               (((uint8)(value_17 - ((value_17 >> 1) & 5)) >> 2) & 0x33);
                                                                    vector_3 = mm_cvtsi32_si128(pointer_6->m128i_u32[3]);
                                                                    vector_4 = mm_unpacklo_epi8(vector_3, vector_3);
                                                                    value_19 = mm_movemask_ps((Vec128)mm_cmpeq_epi8(
                                                                        mm_unpacklo_epi16(vector_4, vector_4), si128));
                                                                    value_20 = ((value_18 + (value_18 >> 4)) & 0xF) +
                                                                                   ((value_16 + (value_16 >> 4)) & 0xF) + (value_19 & 1) +
                                                                                   ((uint8)(value_19 & 2) >> 1) +
                                                                                   ((uint8)(value_19 & 4) >> 2) ==
                                                                               -(value_19 >> 3);
                                                                    value_21 = 0x80;
                                                                    if (value_20)
                                                                        value_21 = -2;
                                                                    pointer_6->m128i_i8[value_14] = value_21;
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                if ((uint32)value_4 > (uint32)0x10000LL)
                                    break;
                                ++value_5;
                            } while (value_5 < value_4);
                        }
                    }
                }
                value_3 = value_22 + 1;
            } while (value_22 + 1 != value_24);
        }
        AT(uint32, value_2, 32) = 0;
        textures_long_21acb0(textures_block_21aca0 + 304);
        textures_int_21acc0 -= AT(uint8, value_2, 24) ^ 1;
        AT(uint32, value_2, 16) = 0;
        AT(uint32, value_2, 20) = ++textures_int_21acc4;
    }
}
#endif

// Each frame checks the loaded game texture entries and reloads or drops them.
void update_game_textures(void) {
    int64 value_1, value_3, value_12, value_13, value_14, value_17, value_21, value_23;
    uint64 value_2, value_4, value_5, value_15, value_16, value_20, value_22;
    char value_6;
    uint32 value_7, value_19;
    int value_8, value_9, value_10, value_11, value_18;
    uint64 *pointer_1;
    uint64 *pointer_2;

    if (textures_int_21acc8) {
        (*((void (**)(uint64))&textures_block_21aca0 + 1))(textures_block_21aca0 + 304);
        value_1 = textures_block_21aca0;
        memcpy_import();
        memcpy_import();
        memcpy_import();
        value_16 = value_22;
        memcpy_import();
        value_15 = value_22;
        memcpy_import();
        value_17 = (uint32)value_22;
        memcpy_import();
        value_18 = value_22;
        memcpy_import();
        value_14 = (uint32)value_22;
        value_2 = value_1 + 68;
        memcpy_import();
        value_21 = 0;
        if ((value_22 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_22 & 7) == 0) {
            value_21 = 0;
            if (value_22 - 0x10000 < 0x7FFFFFFF0000LL && (value_22 & 7) == 0) {
                value_21 = 0;
                if (value_22 - 0x10000 < 0x7FFFFFFF0000LL && (value_22 & 7) == 0) {
                    value_21 = 0;
                    if (value_22 - 0x10000 < 0x7FFFFFFF0000LL && (value_22 & 7) == 0 && (uint32)(value_22 - 1) <= 0xFFFF) {
                        value_19 = value_22;
                        value_21 = 0;
                        pointer_1 = &value_22;
                        value_3 = 0;
                        do {
                            value_13 = value_3;
                            memcpy_import();
                            memcpy_import();
                            value_2 = value_22;
                            if (value_22 - 0x10000 < 0x7FFFFFFF0000LL && (value_22 & 7) == 0) {
                                memcpy_import();
                                if ((uint32)(HIGH32(value_22) - 1) <= 0xFFFF && (uint64)(value_23 - 0x10000) < 0x7FFFFFFF0000LL &&
                                    (value_23 & 7) == 0) {
                                    value_4 = value_23 + 4;
                                    value_5 = 1;
                                    value_20 = HIGH32(value_22);
                                    do {
                                        pointer_2 = pointer_1;
                                        value_2 = value_4;
                                        memcpy_import();
                                        value_6 = value_22 - value_18;
                                        value_7 = (uint32)0x3FFFFFLL & (value_22 - value_18);
                                        if (value_7 != (uint32)0x3FFFFFLL && value_7 < value_19) {
                                            value_2 = value_15 + (value_7 >> 3);
                                            memcpy_import();
                                            value_8 = (uint8)value_22;
                                            if (_bittest(&value_8, value_6 & 7)) {
                                                value_2 = value_16 + value_14 * value_7;
                                                memcpy_import();
                                                value_21 = 0x100000001B3LL * (value_21 ^ value_22 ^ value_7);
                                            }
                                        }
                                        pointer_1 = pointer_2;
                                        if ((uint32)value_20 > (uint32)0x10000LL)
                                            break;
                                        value_4 += 8LL;
                                    } while (value_5++ < value_20);
                                }
                            }
                            value_3 = value_13 + 1;
                        } while (value_13 + 1 != value_17);
                    }
                }
            }
        }
        if (value_21 == textures_long_21acd0) {
            value_9 = textures_int_21acd8;
            if (textures_int_21acd8)
                goto LABEL_31;
            ++textures_int_21acdc;
            if (__ROR4__(-286331153 * textures_int_21acdc, 1) <= 0x8888888u) {
                textures_int_21acd8 = 1;
                value_9 = 1;
                goto LABEL_31;
            }
        } else {
            textures_long_21acd0 = value_21;
            value_9 = textures_int_21acc8;
            textures_int_21acd8 = textures_int_21acc8;
            if (textures_int_21acc8) {
            LABEL_31:
                value_10 = textures_int_21cce0;
                value_11 = 16;
                value_2 = (uint32)textures_int_21acc8;
                do {
                    value_10 = (value_10 + 1) % (int)value_2;
                    textures_int_21cce0 = value_10;
                    value_12 = textures_data_21ace0[value_10];
                    if (AT(uint32, value_12, 16)) {
                        load_game_texture_dictionary(value_12);
                        --value_11;
                        value_10 = textures_int_21cce0;
                        value_2 = (uint32)textures_int_21acc8;
                        value_9 = textures_int_21acd8;
                    }
                    textures_int_21acd8 = --value_9;
                } while (value_9 && value_11);
            }
        }
        ((long (*)())textures_long_21acb0)(textures_block_21aca0 + 304, value_2);
    }
}

// Searches a counted list for an entry matching a key with a vector scan.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
uint64 *find_texture_dictionary_entry(uint32 *pointer_1, uint32 arg_1, int64 arg_2) {
    uint64 value_1, value_3;
    int value_2, value_4, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_17, value_18, value_19,
        value_20;
    int value_21, value_22, value_23, value_24;
    Vec128 si128, vector_1, vector_2;
    uint32 value_5, value_6, value_8;
    uint8 value_25, value_26, value_27, value_28;
    int64 value_29, value_30;
    const Vec128 *pointer_2;
    int64 *value_7;
    const Vec128 *pointer_3;

    value_1 = *pointer_1;
    value_2 = 0;
    if (!*pointer_1)
        return 0;
    pointer_2 = (const Vec128 *)*((uint64 *)pointer_1 + 1);
    value_3 = 1;
    si128 = mm_load_si128((const Vec128 *)&textures_block_16bf60);
    do {
        value_4 = value_2;
        value_5 = mm_movemask_epi8(mm_cmpeq_epi8(mm_loadu_si128(pointer_2), si128));
        value_6 = (((uint16)value_5 - ((value_5 >> 1) & 0x5555)) & 0x3333) + (((value_5 - ((value_5 >> 1) & 0x5555)) >> 2) & 0x3333);
        value_2 = value_4 + (uint8)(((value_6 + (value_6 >> 4)) & 0xF) + ((uint16)((value_6 + (value_6 >> 4)) & 0xF0F) >> 8));
        if (value_3 >= value_1)
            break;
        ++value_3;
        pointer_2 += 17;
    } while (value_2 < 2);
    value_7 = 0;
    if (value_2 >= 2) {
        value_8 = 0;
        while (1) {
            pointer_3 = (const Vec128 *)(*((uint64 *)pointer_1 + 1) + 272LL * ((value_8 + (arg_1 >> 7)) & ((uint32)value_1 - 1)));
            value_9 = pointer_3->m128i_u8[0];
            if ((value_9 == 254 || value_9 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 0;
                goto LABEL_76;
            }
            value_10 = pointer_3->m128i_u8[1];
            if ((value_10 == 254 || value_10 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 1;
                goto LABEL_76;
            }
            value_11 = pointer_3->m128i_u8[2];
            if ((value_11 == 254 || value_11 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 2;
                goto LABEL_76;
            }
            value_12 = pointer_3->m128i_u8[3];
            if ((value_12 == 254 || value_12 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 3;
                goto LABEL_76;
            }
            value_13 = pointer_3->m128i_u8[4];
            if ((value_13 == 254 || value_13 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 4;
                goto LABEL_76;
            }
            value_14 = pointer_3->m128i_u8[5];
            if ((value_14 == 254 || value_14 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 5;
                goto LABEL_76;
            }
            value_15 = pointer_3->m128i_u8[6];
            if ((value_15 == 254 || value_15 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 6;
                goto LABEL_76;
            }
            value_16 = pointer_3->m128i_u8[7];
            if ((value_16 == 254 || value_16 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 7;
                goto LABEL_76;
            }
            value_17 = pointer_3->m128i_u8[8];
            if ((value_17 == 254 || value_17 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 8;
                goto LABEL_76;
            }
            value_18 = pointer_3->m128i_u8[9];
            if ((value_18 == 254 || value_18 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 9;
                goto LABEL_76;
            }
            value_19 = pointer_3->m128i_u8[10];
            if ((value_19 == 254 || value_19 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 10;
                goto LABEL_76;
            }
            value_20 = pointer_3->m128i_u8[11];
            if ((value_20 == 254 || value_20 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 11;
                goto LABEL_76;
            }
            value_21 = pointer_3->m128i_u8[12];
            if ((value_21 == 254 || value_21 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 12;
                goto LABEL_76;
            }
            value_22 = pointer_3->m128i_u8[13];
            if ((value_22 == 254 || value_22 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 13;
                goto LABEL_76;
            }
            value_23 = pointer_3->m128i_u8[14];
            if ((value_23 == 254 || value_23 == 128) && (uint8)textures_long_21acb8(pointer_3, 272)) {
                value_29 = 14;
                goto LABEL_76;
            }
            value_24 = pointer_3->m128i_u8[15];
            if (value_24 == 254 || value_24 == 128) {
                if ((uint8)textures_long_21acb8(pointer_3, 272)) {
                    value_29 = 15;
                LABEL_76:
                    value_30 = (uint32)(16 * value_29);
                    *(int64 *)((char *)pointer_3[1].m128i_i64 + value_30) = arg_1;
                    value_7 = (int64 *)((char *)&pointer_3[1].m128i_i64[1] + value_30);
                    *value_7 = arg_2;
                    pointer_3->m128i_i8[value_29] = arg_1 & 0x7F;
                    return value_7;
                }
                LOW8(value_24) = pointer_3->m128i_i8[15];
            }
            vector_1 = mm_cvtsi32_si128(pointer_3->m128i_u32[2]);
            value_25 = mm_movemask_epi8(mm_cmpeq_epi8(mm_loadl_epi64(pointer_3), (Vec128)textures_block_16c220));
            value_26 = ((value_25 - ((value_25 >> 1) & 0x55)) & 0x33) + (((uint8)(value_25 - ((value_25 >> 1) & 0x55)) >> 2) & 0x33);
            vector_2 = mm_unpacklo_epi8(vector_1, vector_1);
            value_27 = mm_movemask_ps(
                (Vec128)mm_cmpeq_epi8(mm_unpacklo_epi16(vector_2, vector_2), mm_load_si128((const Vec128 *)&textures_block_16bf60)));
            value_28 = ((value_27 - ((value_27 >> 1) & 5)) & 0x33) + (((uint8)(value_27 - ((value_27 >> 1) & 5)) >> 2) & 0x33);
            if ((pointer_3->m128i_i8[13] == (int8)0x80) + (pointer_3->m128i_i8[14] == (int8)0x80) +
                    (pointer_3->m128i_i8[12] == (int8)0x80) + ((value_26 + (value_26 >> 4)) & 0xF) + ((value_28 + (value_28 >> 4)) & 0xF) ==
                -((uint8)value_24 == 0x80)) {
                ++value_8;
                LOW32(value_1) = *pointer_1;
                if (value_8 < *pointer_1)
                    continue;
            }
            return value_7;
        }
    }
    return value_7;
}
#endif

// Searches a paged table of the game for an item by number and returns its address.
int64 lookup_paged_hash_entry(int *pointer_1, uint32 arg_1, int64 arg_2) {
    int value_1, value_4, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_17,
        value_18;
    int value_20, value_21, value_22, value_23, value_24, value_25, value_28;
    int64 value_2, value_7, result, value_30;
    uint32 value_3, value_5;
    Vec128 si128;
    uint8 value_19, value_26, value_27;
    bool value_29;
    uint8 *pointer_2;
    uint8 **pointer_3;

    value_1 = *pointer_1;
    if (!*pointer_1)
        return 0;
    *(&value_30 - 12) = arg_2;
    value_2 = *((uint64 *)pointer_1 + 1);
    value_3 = arg_1 >> 7;
    value_4 = value_1 - 1;
    value_5 = arg_1 & 0x7F;
    si128 = mm_load_si128((const Vec128 *)&textures_block_16c220);
    value_6 = value_4;
    *((uint32 *)&value_30 - 11) = value_4;
    while (1) {
        value_7 = 272LL * (value_4 & value_3);
        pointer_2 = (uint8 *)(value_2 + value_7);
        value_8 = AT(uint8, value_2, value_7);
        if (value_5 == value_8 && *(uint32 *)(value_2 + value_7 + 16) == arg_1) {
            result = value_2 + value_7 + 16;
            goto LABEL_55;
        }
        value_9 = pointer_2[1];
        if (value_5 == value_9 && *(uint32 *)(value_2 + value_7 + 32) == arg_1) {
            result = value_2 + value_7 + 32;
            goto LABEL_55;
        }
        value_10 = pointer_2[2];
        if (value_5 == value_10 && *(uint32 *)(value_2 + value_7 + 48) == arg_1) {
            result = value_2 + value_7 + 48;
            goto LABEL_55;
        }
        value_11 = pointer_2[3];
        if (value_5 == value_11 && *(uint32 *)(value_2 + value_7 + 64) == arg_1) {
            result = value_2 + value_7 + 64;
            goto LABEL_55;
        }
        value_12 = pointer_2[4];
        if (value_5 == value_12 && *(uint32 *)(value_2 + value_7 + 80) == arg_1) {
            result = value_2 + value_7 + 80;
            goto LABEL_55;
        }
        value_13 = pointer_2[5];
        if (value_5 == value_13 && *(uint32 *)(value_2 + value_7 + 96) == arg_1) {
            result = value_2 + value_7 + 96;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 22) = value_11;
        value_14 = pointer_2[6];
        if (value_5 == value_14 && *(uint32 *)(value_2 + value_7 + 112) == arg_1) {
            result = value_2 + value_7 + 112;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 21) = value_10;
        value_15 = pointer_2[7];
        if (value_5 == value_15 && *(uint32 *)(value_2 + value_7 + 128) == arg_1) {
            result = value_2 + value_7 + 128;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 20) = value_9;
        value_16 = pointer_2[8];
        if (value_5 == value_16 && *(uint32 *)(value_2 + value_7 + 144) == arg_1) {
            result = value_2 + value_7 + 144;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 18) = value_14;
        value_17 = pointer_2[9];
        *((uint32 *)&value_30 - 19) = value_17;
        if (value_5 == value_17 && *(uint32 *)(value_2 + value_7 + 160) == arg_1) {
            result = value_2 + value_7 + 160;
            goto LABEL_55;
        }
        value_18 = pointer_2[10];
        if (value_5 == value_18 && *(uint32 *)(value_2 + value_7 + 176) == arg_1) {
            result = value_2 + value_7 + 176;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 16) = value_12;
        value_19 = value_15;
        value_20 = pointer_2[11];
        *((uint32 *)&value_30 - 17) = value_20;
        if (value_5 == value_20 && *(uint32 *)(value_2 + value_7 + 192) == arg_1) {
            result = value_2 + value_7 + 192;
            goto LABEL_55;
        }
        value_21 = pointer_2[12];
        *((uint32 *)&value_30 - 15) = value_21;
        if (value_5 == value_21 && *(uint32 *)(value_2 + value_7 + 208) == arg_1) {
            result = value_2 + value_7 + 208;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 14) = value_6;
        value_22 = pointer_2[13];
        if (value_5 == value_22 && *(uint32 *)(value_2 + value_7 + 224) == arg_1) {
            result = value_2 + value_7 + 224;
            goto LABEL_55;
        }
        value_23 = pointer_2[14];
        if (value_5 == value_23 && *(uint32 *)(value_2 + value_7 + 240) == arg_1) {
            result = value_2 + value_7 + 240;
            goto LABEL_55;
        }
        *((uint32 *)&value_30 - 12) = value_16;
        value_24 = pointer_2[15];
        *((uint32 *)&value_30 - 13) = value_24;
        if (value_5 == value_24 && *(uint32 *)(value_2 + value_7 + 256) == arg_1)
            break;
        value_25 = ((uint8)value_22 == 0x80) + ((uint8)value_23 == 0x80);
        value_26 = mm_movemask_epi8(mm_cmpeq_epi8(
            mm_insert_epi16(mm_insert_epi16(mm_cvtsi32_si128((uint8)value_8 | (*((uint8 *)&value_30 - 80) << 8) |
                                                             (*((uint8 *)&value_30 - 84) << 16) | (*((uint8 *)&value_30 - 88) << 24)),
                                            *((uint8 *)&value_30 - 64) | ((uint8)value_13 << 8), 2),
                            *((uint8 *)&value_30 - 72) | (value_19 << 8), 3),
            si128));
        value_27 = ((value_26 - ((value_26 >> 1) & 0x55)) & 0x33) + (((uint8)(value_26 - ((value_26 >> 1) & 0x55)) >> 2) & 0x33);
        value_28 = *((uint32 *)&value_30 - 14);
        value_29 = value_28 == 0;
        value_6 = value_28 - 1;
        if (((value_27 + (value_27 >> 4)) & 0xF) + (*((uint8 *)&value_30 - 48) == 0x80) + (*((uint8 *)&value_30 - 76) == 0x80) +
                ((uint8)value_18 == 0x80) + value_25 + (*((uint8 *)&value_30 - 68) == 0x80) + (*((uint8 *)&value_30 - 60) == 0x80) !=
            -(*((uint8 *)&value_30 - 52) == 0x80))
            return 0;
        ++value_3;
        result = 0;
        value_4 = *((uint32 *)&value_30 - 11);
        if (value_29)
            return result;
    }
    result = value_2 + value_7 + 256;
LABEL_55:
    pointer_3 = (uint8 **)*(&value_30 - 12);
    if (pointer_3)
        *pointer_3 = pointer_2;
    return result;
}

// Stores one function pointer.
void set_texture_create_callback(int64 arg_1) {
    textures_long_21d7c0 = arg_1;
}

// Builds or replaces one of 64 textures from pixel data, compressing with mip levels.
int64 create_runtime_texture(int arg_1, int64 arg_2, int arg_3, int arg_4, double amount_1) {
    int64 value_1, result, value_2, value_3, value_4, value_5, value_6, value_8, value_10, value_12, value_13, value_15, value_21, value_22;
    int64 value_25, value_27, value_30, value_31, value_33, value_34, value_36, value_39, value_40, value_41, value_42, value_43, value_44,
        value_45;
    int64 value_46, value_47, value_50, value_51, value_54, value_55, value_61, value_71, value_74, value_75, value_76, value_77, value_78,
        value_82;
    int64 value_83, value_84, value_85, value_86, value_87, value_88, value_89, value_96, value_97, value_98, value_99, value_100,
        value_101;
    uint64 value_7, value_18, value_19, value_20, value_52, value_53, value_56, value_57, value_58, value_59, value_63, value_64, value_65,
        value_66;
    uint64 value_67, value_68, value_69, value_70, value_73;
    bool value_9, value_11;
    int value_14, value_17, value_23, value_24, value_26, value_28, value_29, value_32, value_35, value_37, value_38, value_48, value_49,
        value_79;
    int value_90, value_91, value_92, value_93, value_95, value_102, value_103, value_106, value_107;
    uint32 value_16, value_62, value_94, value_104, value_105, value_108;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14;
    int64 value_60, value_72;
    int16 value_80, value_81;
    uint64 *pointer_1;
    char *text_1;
    uint32 buffer_1[16];
    char *text_2;
    int *pointer_2;
    uint64 *pointer_3;

    value_101 = arg_2;
    value_1 = (uint32)(arg_1 - 0x100000);
    if (arg_1 < 0)
        value_1 = (uint32)textures_int_21d7c8;
    result = 0xFFFFFFFFLL;
    if (arg_4 <= 0x2000 && arg_3 <= 0x2000 && value_101 && arg_3 > 0 && arg_4 > 0 && (uint32)value_1 < 0x40 &&
        (int)value_1 <= textures_int_21d7c8 && (arg_1 < 0 || (uint32)value_1 != textures_int_21d7c8)) {
        value_2 = (uint32)arg_3;
        value_3 = (uint32)arg_3;
        value_4 = arg_4;
        if ((uint32)arg_3 >= 0x201) {
            value_5 = (int64)arg_4 << 9;
            if (HIGH32(value_5))
                value_4 = value_5 / (uint32)arg_3;
            else
                value_4 = (uint32)value_5 / arg_3;
            value_3 = 512;
            result = 0xFFFFFFFFLL;
        }
        value_6 = 120LL * (uint32)value_1;
        value_97 = arg_4;
        if (value_4 < 257) {
            value_9 = value_3 == 0;
            value_10 = value_4 << 32;
            value_11 = value_4 == 0;
            value_12 = 0x100000000LL;
            if (!value_11)
                value_12 = value_10;
        } else {
            value_7 = value_3 << 8;
            if ((value_4 | value_7) >> 32)
                value_8 = value_7 / value_4;
            else
                value_8 = (uint32)value_7 / (uint32)value_4;
            value_9 = value_4 > value_7;
            value_12 = 0x10000000000LL;
            value_3 = value_8;
            result = 0xFFFFFFFFLL;
        }
        value_11 = !value_9;
        value_13 = 1;
        if (value_11)
            value_13 = value_3;
        value_15 = value_12 | value_13;
        value_14 = value_15 + 3;
        value_98 = value_15;
        LOW32(value_15) = value_15 + 6;
        value_104 = value_14;
        if (value_14 >= 0)
            LOW32(value_15) = value_14;
        LOW32(value_15) = (int)value_15 >> 2;
        value_16 = HIGH32(value_15) + 3;
        value_99 = HIGH32(value_15);
        value_17 = HIGH32(value_15) + 6;
        if (HIGH32(value_15) + 3 >= 0)
            value_17 = HIGH32(value_15) + 3;
        value_18 = 16 * (int)value_15 * (int64)(value_17 >> 2) + 16;
        value_19 = 65552;
        if (value_18 >= 0x10011)
            value_19 = value_18;
        value_20 = *(uint64 *)((char *)&textures_data_21d7d0 + value_6 + 104);
        if (value_19 <= value_20) {
            value_107 = arg_3;
            value_89 = value_1;
            value_106 = arg_4;
            value_21 = *(uint64 *)((char *)&textures_data_21d7d0 + value_6 + 96);
        } else {
            if (!textures_long_21d7c0)
                return result;
            value_107 = arg_3;
            value_89 = value_1;
            value_106 = arg_4;
            value_21 = textures_long_21d7c0(2 * value_19, amount_1);
            result = 0xFFFFFFFFLL;
            if (!value_21)
                return result;
            *(uint64 *)((char *)&textures_data_21d7d0 + value_6 + 96) = value_21;
            *(uint64 *)((char *)&textures_data_21d7d0 + value_6 + 104) = value_19;
            value_20 = value_19;
        }
        pointer_2 = (int *)((char *)&textures_data_21d7d0 + value_6 + 112);
        value_95 = *pointer_2 + 1;
        value_22 = value_95 & 1;
        value_78 = 3 * value_22;
        text_2 = (char *)&textures_data_21d7d0 + value_6;
        pointer_3 = (uint64 *)((char *)&textures_data_21d7d0 + value_6 + (uint32)(48 * value_22));
        value_79 = 0;
        value_23 = value_98;
        value_80 = value_98;
        value_24 = value_99;
        value_81 = value_99;
        value_82 = 0xFFFF;
        value_108 = value_104 >> 2;
        value_105 = value_16 >> 2;
        value_88 = value_21 + value_22 * value_20;
        memcpy_import();
        value_25 = value_97;
        if (value_16 < 4) {
        LABEL_39:
            value_26 = 16 * value_105 * value_108 + 16;
            pointer_1 = pointer_3;
            *pointer_3 = 0;
            *((uint32 *)pointer_1 + 2) = 0;
            *((uint32 *)pointer_1 + 3) = value_26;
            *((uint16 *)pointer_1 + 8) = value_23;
            *((uint16 *)pointer_1 + 9) = value_24;
            *((uint32 *)pointer_1 + 5) = ((value_23 << 11) + 63488) & 0xFFFF0000 | ((value_24 << 19) + 16252928) & 0xFF000000 | 3;
            value_27 = (uint32)(16 * value_78);
            text_1 = text_2;
            *(uint16 *)&text_2[value_27 + 24] = value_107;
            *(uint16 *)&text_1[value_27 + 26] = value_106;
            *(uint64 *)&text_1[value_27 + 32] = value_88;
            value_28 = value_95;
            *(uint32 *)&text_1[value_27 + 40] = value_95;
            *pointer_2 = value_28;
            if ((uint32)value_89 == textures_int_21d7c8)
                textures_int_21d7c8 = value_89 + 1;
            return (uint32)((uint32)0x100000LL + value_89);
        }
        value_29 = value_98 - 1;
        value_91 = value_99 - 1;
        value_30 = (int)value_98;
        value_96 = value_98 >> 32;
        value_76 = value_88 + 16;
        value_77 = (value_108 == 0) + value_108;
        value_94 = (value_105 == 0) + value_105;
        value_74 = value_101 + 8;
        value_83 = 4 * value_2;
        value_100 = 0;
        value_85 = (int)value_98;
        value_86 = value_2;
        value_103 = value_98 - 1;
        while (value_104 < 4) {
        LABEL_44:
            value_100 = (uint32)(value_100 + 1);
            if ((uint32)value_100 == value_94)
                goto LABEL_39;
        }
        value_90 = 4 * value_100;
        value_75 = value_108 * (uint32)value_100;
        value_31 = 0;
    LABEL_48:
        value_87 = value_31;
        value_32 = 4 * value_31;
        value_33 = 0;
        value_34 = value_96;
        si128 = mm_load_si128((const Vec128 *)&textures_block_16b9a0);
        value_102 = 4 * value_31;
    LABEL_51:
        value_37 = value_32 | value_33 & 3;
        value_84 = value_33;
        value_38 = value_90 + ((uint32)value_33 >> 2);
        if (value_37 >= value_23)
            value_37 = value_29;
        if (value_38 >= value_24)
            value_38 = value_91;
        value_39 = value_37;
        value_40 = value_2 * value_37;
        if ((value_30 | (uint64)value_40) >> 32)
            value_41 = value_40 / value_30;
        else
            LOW32(value_41) = (uint32)value_40 / value_23;
        value_42 = value_38;
        value_43 = value_25 * value_38;
        if ((value_34 | (uint64)value_43) >> 32)
            value_44 = value_43 / value_34;
        else
            LOW32(value_44) = (uint32)value_43 / (uint32)value_34;
        value_45 = value_2 * (value_39 + 1);
        if ((value_30 | (uint64)value_45) >> 32)
            value_45 /= value_30;
        else
            LOW32(value_45) = (uint32)value_45 / value_23;
        value_46 = value_25 * (value_42 + 1);
        if ((value_34 | (uint64)value_46) >> 32)
            value_47 = value_46 / value_34;
        else
            LOW32(value_47) = (uint32)value_46 / (uint32)value_34;
        value_48 = value_41 + 1;
        if ((int)value_45 > (int)value_41)
            value_48 = value_45;
        value_49 = value_44 + 1;
        if ((int)value_47 > (int)value_44)
            value_49 = value_47;
        if (value_48 - (uint32)value_41 == 1 && value_49 - (uint32)value_44 == 1) {
            value_35 = *(uint32 *)(value_101 + 4 * value_2 * (int)value_44 + 4LL * (int)value_41);
            goto LABEL_50;
        }
        value_93 = value_49 - value_44;
        value_92 = value_48 - value_41;
        value_50 = (int)value_44;
        value_71 = value_49;
        value_51 = (int)value_41 + 1LL;
        if (value_51 <= value_48)
            value_51 = value_48;
        value_52 = value_51 - (int)value_41;
        value_53 = value_52 & 0xFFFFFFFFFFFFFFFCLL;
        value_73 = (int)value_41 + (value_52 & 0xFFFFFFFFFFFFFFFCLL);
        value_72 = (int)value_41;
        value_54 = value_74 + (int)value_44 * value_83 + 4LL * (int)value_41;
        value_55 = value_101 + (int)value_44 * value_83;
        value_56 = 0;
        value_57 = 0;
        value_58 = 0;
        value_59 = 0;
        while (1) {
            if (value_52 >= 4) {
                vector_1 = (Vec128)value_56;
                vector_2 = (Vec128)value_57;
                vector_3 = (Vec128)value_58;
                vector_4 = (Vec128)value_59;
                vector_5 = AS(Vec128, 0);
                value_61 = 0;
                vector_6 = AS(Vec128, 0);
                vector_7 = AS(Vec128, 0);
                vector_8 = AS(Vec128, 0);
                do {
                    vector_9 = mm_loadl_epi64((const Vec128 *)(value_54 + 4 * value_61 - 8));
                    vector_10 = mm_loadl_epi64((const Vec128 *)(value_54 + 4 * value_61));
                    vector_1 = mm_add_epi64(vector_1, mm_unpacklo_epi32(mm_and_si128(vector_9, si128), (Vec128)0LL));
                    vector_5 = mm_add_epi64(vector_5, mm_unpacklo_epi32(mm_and_si128(vector_10, si128), (Vec128)0LL));
                    vector_2 = mm_add_epi64(vector_2, mm_unpacklo_epi32(mm_and_si128(mm_srli_epi32(vector_9, 8u), si128), (Vec128)0LL));
                    vector_6 = mm_add_epi64(vector_6, mm_unpacklo_epi32(mm_and_si128(mm_srli_epi32(vector_10, 8u), si128), (Vec128)0LL));
                    vector_3 = mm_add_epi64(vector_3, mm_unpacklo_epi32(mm_and_si128(mm_srli_epi32(vector_9, 0x10u), si128), (Vec128)0LL));
                    vector_7 = mm_add_epi64(vector_7, mm_unpacklo_epi32(mm_and_si128(mm_srli_epi32(vector_10, 0x10u), si128), (Vec128)0LL));
                    vector_4 = mm_add_epi64(vector_4, mm_unpacklo_epi32(mm_srli_epi32(vector_9, 0x18u), (Vec128)0LL));
                    vector_8 = mm_add_epi64(vector_8, mm_unpacklo_epi32(mm_srli_epi32(vector_10, 0x18u), (Vec128)0LL));
                    value_61 += 4;
                } while (value_53 != value_61);
                vector_11 = mm_add_epi64(vector_5, vector_1);
                value_56 = mm_add_epi64(mm_shuffle_epi32(vector_11, 238), vector_11).m128i_u64[0];
                vector_12 = mm_add_epi64(vector_6, vector_2);
                value_57 = mm_add_epi64(mm_shuffle_epi32(vector_12, 238), vector_12).m128i_u64[0];
                vector_13 = mm_add_epi64(vector_7, vector_3);
                value_58 = mm_add_epi64(mm_shuffle_epi32(vector_13, 238), vector_13).m128i_u64[0];
                vector_14 = mm_add_epi64(vector_8, vector_4);
                value_59 = mm_add_epi64(mm_shuffle_epi32(vector_14, 238), vector_14).m128i_u64[0];
                value_60 = value_73;
                if (value_52 == value_53)
                    goto LABEL_76;
            } else {
                value_60 = value_72;
            }
            do {
                value_62 = *(uint32 *)(value_55 + 4 * value_60);
                value_56 += (uint8)value_62;
                value_57 += BYTE1(value_62);
                value_58 += BYTE2(value_62);
                value_59 += HIGH8(value_62);
                ++value_60;
            } while (value_60 < value_48);
        LABEL_76:
            ++value_50;
            value_54 += value_83;
            value_55 += value_83;
            if (value_50 >= value_71) {
                value_63 = value_92 * (int64)value_93;
                value_64 = value_63 >> 1;
                value_65 = (value_63 >> 1) + value_56;
                if ((value_63 | value_65) >> 32)
                    value_66 = value_65 / value_63;
                else
                    LOW32(value_66) = (uint32)value_65 / (uint32)value_63;
                value_2 = value_86;
                value_25 = value_97;
                value_23 = value_98;
                value_24 = value_99;
                value_29 = value_103;
                value_67 = value_64 + value_57;
                if ((value_63 | value_67) >> 32)
                    value_67 /= value_63;
                else
                    LOW32(value_67) = (uint32)value_67 / (uint32)value_63;
                value_68 = value_64 + value_58;
                if ((value_63 | value_68) >> 32)
                    value_68 /= value_63;
                else
                    LOW32(value_68) = (uint32)value_68 / (uint32)value_63;
                value_69 = value_64 + value_59;
                if ((value_63 | value_69) >> 32)
                    value_70 = value_69 / value_63;
                else
                    LOW32(value_70) = (uint32)value_69 / (uint32)value_63;
                value_34 = value_96;
                value_32 = value_102;
                value_35 = value_66 | ((uint32)value_67 << 8) | ((uint32)value_68 << 16) | ((uint32)value_70 << 24);
                value_30 = value_85;
            LABEL_50:
                value_36 = value_84;
                buffer_1[value_84] = value_35;
                value_33 = value_36 + 1;
                if (value_33 == 16) {
                    encode_bc_texture_block(buffer_1, value_76 + 16 * (value_75 + value_87));
                    value_30 = value_85;
                    value_31 = value_87 + 1;
                    if (value_87 + 1 == value_77)
                        goto LABEL_44;
                    goto LABEL_48;
                }
                goto LABEL_51;
            }
        }
    }
    return result;
}

// Copies the 48-byte description of a runtime texture id.
char get_runtime_texture_info(int arg_1, uint128 *pointer_1) {
    int value_1;
    int64 value_2;
    int128 wide_1, wide_2;
    char *text_1;

    if (arg_1 < (int)0x100000LL)
        return 0;
    value_1 = arg_1 - 0x100000;
    if (value_1 >= textures_int_21d7c8)
        return 0;
    text_1 = (char *)&textures_data_21d7d0 + 120 * (uint32)value_1;
    value_2 = 48 * (*((uint32 *)text_1 + 28) & 1u);
    wide_1 = *(uint128 *)&text_1[value_2];
    wide_2 = *(uint128 *)&text_1[value_2 + 16];
    pointer_1[2] = *(uint128 *)&text_1[value_2 + 32];
    pointer_1[1] = wide_2;
    *pointer_1 = wide_1;
    return 1;
}

// Sets the runtime texture count to zero.
int64 reset_runtime_textures(void) {
    int64 result;

    result = memset();
    textures_int_21d7c8 = 0;
    return result;
}

// Requests each texture id of a list.
int64 request_texture_id_list(int64 arg_1, uint32 arg_2) {
    uint64 value_1;
    int64 result;

    value_1 = 0;
    do
        result = request_packed_texture(*(uint32 *)(arg_1 + 4 * value_1++));
    while (value_1 < arg_2);
    return result;
}

// Walks a hashed table of the game and returns the object with its slot.
int64 find_texture_dictionary_by_hash(uint64 *pointer_1, uint64 arg_1, uint32 *pointer_2) {
    int64 result, value_1, value_2;

    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    result = 0;
    if ((uint32)value_2 && (uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL) {
        memcpy_import();
        if ((uint32)value_2 == -1)
            return 0;
        while (1) {
            memcpy_import();
            if (value_2 == arg_1)
                break;
            memcpy_import();
        }
        memcpy_import();
        if ((uint32)value_2 == 0xFFFFFFFFLL)
            return 0;
        value_1 = (uint32)0x3FFFFFLL & (uint32)value_2;
        if (value_1 == 0x3FFFFF) {
            return 0;
        } else {
            *pointer_2 = value_1;
            memcpy_import();
            memcpy_import();
            result = 0;
            if ((uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL)
                return value_2;
        }
    }
    return result;
}

// Stores the 80-byte table used to make own textures and resets state.
int64 set_own_texture_game_functions(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;

    textures_block_2280b0 = pointer_1[4];
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    textures_block_2280a0 = pointer_1[3];
    textures_block_228090 = wide_3;
    textures_block_228080 = wide_2;
    textures_block_228070 = wide_1;
    textures_byte_2280c0 = 0;
    textures_byte_2280c1 = 0;
    textures_long_2280c8 = 0;
    return memset();
}

// Returns one of the stored texture values.
int64 get_own_texture_handle(int64 arg_1) {
    return *((uint64 *)&textures_block_228090 + 1);
}

// Copies a game texture dictionary to hold the host's own textures and logs problems.
int64 create_own_game_textures(void) {
    uint32 value_1;
    int64 texture_dictionary, texture_dictionary_2, value_2, value_3, value_7;
    uint64 value_5, value_6, value_8;
    int value_9;
    uint64 *pointer_1;
    void (*value_4)(char *, int64, int64);
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint64 *pointer_2;
    char *text_5;
    char *text_6;

    value_1 = 0;
    if (textures_byte_2280c0 != 1 && (uint64)textures_block_228070 && *((uint64 *)&textures_block_2280a0 + 1)) {
        value_9 = 0;
        texture_dictionary = find_texture_dictionary_by_hash(&textures_block_228070, *((uint64 *)&textures_block_228090 + 1), &value_9);
        if (!texture_dictionary)
            return 0;
        texture_dictionary_2 = texture_dictionary;
        pointer_1 = (uint64 *)(texture_dictionary + 16);
        value_2 = texture_dictionary + 16;
        memcpy_import();
        LOW8(value_1) = 1;
        if (text_6 != (char *)&textures_data_2280d0 || (textures_byte_2280c1 & 1) == 0) {
            value_3 = 0x7FFFFFFF0000LL;
            if (text_6 && (uint64)(text_6 - 0x10000) >= 0x7FFFFFFF0000LL) {
                textures_byte_2280c0 = 1;
                value_4 = (void (*)(char *, int64, int64)) * (&textures_block_2280b0 + 1);
                if (*(&textures_block_2280b0 + 1)) {
                    text_1 = aOwnTexturesSom;
                LABEL_27:
                    value_4(text_1, value_2, value_3);
                    return 0;
                }
                return 0;
            }
            text_4 = text_6;
            memcpy_import();
            text_2 = text_6;
            memcpy_import();
            text_3 = text_6;
            value_2 = texture_dictionary_2 + 40;
            memcpy_import();
            if ((uint64)(text_2 - 0x10000) >= 0x7FFFFFFF0000LL)
                goto LABEL_25;
            pointer_2 = pointer_1;
            value_3 = (int64)(text_3 - 0x10000);
            text_5 = 0;
            value_8 = (uint64)(text_3 - 0x10000);
            if ((uint64)(text_3 - 0x10000) < 0x7FFFFFFF0000LL) {
                value_5 = (uint16)text_6;
                if ((uint16)text_6) {
                    value_6 = 1;
                    text_5 = 0;
                    do {
                        value_2 = (int64)text_2;
                        memcpy_import();
                        if ((uint32)text_6 == (uint32)textures_block_2280a0) {
                            value_2 = (int64)text_3;
                            memcpy_import();
                            text_5 = text_6;
                        }
                        if (value_8 >= 0x7FFFFFFF0000LL)
                            break;
                        text_3 += 8;
                        text_2 += 4;
                    } while (value_6++ < value_5);
                }
            }
            value_7 = (int64)text_5;
            if ((uint64)(text_5 - 0x10000) >= 0x7FFFFFFF0000LL) {
            LABEL_25:
                textures_byte_2280c0 = 1;
                value_4 = (void (*)(char *, int64, int64)) * (&textures_block_2280b0 + 1);
                if (*(&textures_block_2280b0 + 1)) {
                    text_1 = aOwnTexturesThe;
                    goto LABEL_27;
                }
                return 0;
            }
            value_2 = 8;
            if (!(uint8)textures_block_2280b0(pointer_2, 8)) {
                textures_byte_2280c0 = 1;
                value_4 = (void (*)(char *, int64, int64)) * (&textures_block_2280b0 + 1);
                if (!*(&textures_block_2280b0 + 1))
                    return 0;
                text_1 = aOwnTexturesTha;
                goto LABEL_27;
            }
            if (!textures_byte_2280c1 && !copy_game_texture_descriptor(value_7))
                return 0;
            text_6 = text_4;
            memcpy_import();
            *pointer_2 = &textures_data_2280d0;
            if (*(&textures_block_2280b0 + 1))
                (*(&textures_block_2280b0 + 1))(aOwnTexturesInP, &text_6);
        }
    }
    return value_1;
}

// Checks the game's texture and descriptor and makes a copy with new memory.
char copy_game_texture_descriptor(int64 arg_1) {
    int64 value_1, value_3, value_4, value_5, value_7, value_9, value_10;
    uint64 value_2, value_8;
    uint64 *pointer_1;
    uint32 *pointer_2;
    void (*value_6)(char *);
    char *text_1;
    char *text_2;
    uint64 *pointer_3;
    uint32 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    if (!(uint8)textures_block_2280b0(arg_1, 256) || !resolve_game_picture_handle(arg_1, 0x200u) ||
        (memcpy_import(), value_10 != arg_1 + 96)) {
        textures_byte_2280c0 = 1;
        value_6 = (void (*)(char *)) * (&textures_block_2280b0 + 1);
        if (!*(&textures_block_2280b0 + 1))
            return 0;
        text_1 = aOwnTexturesThe_0;
    LABEL_15:
        value_6(text_1);
        return 0;
    }
    memcpy_import();
    if ((uint64)(value_10 - 0x10000) >> 16 > 0x7FFFFFFE || (value_10 & 0xF) != 0 || !(uint8)textures_block_2280b0(value_10, 32)) {
        textures_byte_2280c0 = 1;
        value_6 = (void (*)(char *)) * (&textures_block_2280b0 + 1);
        if (!*(&textures_block_2280b0 + 1))
            return 0;
        text_1 = aOwnTexturesThe_1;
        goto LABEL_15;
    }
    if ((AT(uint32, value_10, 8) & 0xFFFC000) != 0x7FC000 || ((AT(uint64, value_10, 4) >> 30) & 0x3FFF) != 0x1FF) {
        textures_byte_2280c0 = 1;
        value_6 = (void (*)(char *)) * (&textures_block_2280b0 + 1);
        if (!*(&textures_block_2280b0 + 1))
            return 0;
        text_1 = aOwnTexturesThe_2;
        goto LABEL_15;
    }
    value_1 = (*((int64(**)(int64)) & textures_block_2280a0 + 1))(4576);
    value_2 = (value_1 + 4095) & 0xFFFFFFFFFFFFF000LL;
    if (!value_1)
        value_2 = 0;
    textures_long_2280c8 = value_2;
    if (!value_2) {
        textures_byte_2280c0 = 1;
        value_6 = (void (*)(char *)) * (&textures_block_2280b0 + 1);
        if (!*(&textures_block_2280b0 + 1))
            return 0;
        text_1 = aOwnTexturesOut;
        goto LABEL_15;
    }
    pointer_1 = textures_data_228150;
    pointer_2 = &textures_data_2290d0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    do {
        pointer_4 = pointer_2;
        pointer_3 = pointer_1;
        value_9 = value_5;
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        memcpy_import();
        if (value_3 == 3072)
            memcpy_import();
        memcpy_import();
        *pointer_4 = value_9 + 1986002945;
        *pointer_3 = (char *)&textures_data_2281d0 + value_3;
        value_5 = value_9 + 1;
        value_4 += 32;
        value_3 += 256;
        pointer_1 = pointer_3 + 1;
        pointer_2 = pointer_4 + 1;
    } while (value_3 != 3840);
    textures_int_22910c = 1986002960;
    textures_long_2281c8 = 0;
    text_2 = (char *)(textures_long_2280c8 & 0xFFFFFFFFFFFFFFC0LL);
    value_8 = textures_long_2280c8 + 480;
    while ((uint64)text_2 < value_8) {
        mm_clflush(text_2);
        if (long_1fbc98)
            ((long (*)())long_1fbc98)(text_2, pointer_4 + 1, value_7, pointer_2, value_5);
        text_2 += 64;
    }
    mm_mfence();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    textures_byte_2280c1 = 1;
    return 1;
}

// Returns the host's own texture for special identifiers, building it on first use.
int64 get_own_texture_resource(int64 arg_1, int arg_2) {
    uint32 value_1, value_13, value_19;
    int64 result, value_2, value_7, value_8, value_9, value_12;
    bool value_3, value_4;
    int value_5, value_15, value_20;
    char value_6;
    uint64 value_10, value_11, value_14, value_16, value_17, value_18, value_21;
    int128 wide_1;
    char *text_1;
    char *text_2;

    if (textures_byte_2280c1 != 1)
        return 0;
    value_1 = arg_2 - 1986002945;
    result = 0;
    if ((uint32)(arg_2 - 1986002945) <= 0xF && *((uint64 *)&textures_block_228090 + 1) == arg_1) {
        value_2 = 15;
        if (arg_2 == 1986002960)
            return textures_data_228150[value_2];
        value_2 = value_1;
        memcpy_import();
        if (value_18)
            return textures_data_228150[value_2];
        value_3 = value_1 == 12 || value_1 < 7;
        value_4 = !value_3;
        value_5 = 512;
        if (!value_3)
            value_5 = ((value_1 >= 0xD) << 10) + 1024;
        value_6 = 9;
        if (value_4)
            value_6 = (value_1 < 0xD) ^ 0xB;
        value_7 = (uint32)(value_5 << value_6) >> (value_1 == 12);
        value_8 = (*((int64(**)(int64)) & textures_block_2280a0 + 1))(value_7 | 0x1000);
        result = 0;
        if (value_8) {
            value_9 = value_8 + 4095;
            value_10 = value_9 & 0xFFFFFFFFFFFFF000LL;
            if ((value_9 & 0xFFFFFFFFFFFFF000LL) != 0) {
                value_17 = value_9;
                memset();
                value_11 = value_10 + value_7;
                value_21 = value_10;
                if (value_10 < value_11) {
                    text_1 = (char *)value_21;
                    do {
                        mm_clflush(text_1);
                        if (long_1fbc98)
                            long_1fbc98(text_1, 0);
                        text_1 += 64;
                    } while ((uint64)text_1 < value_11);
                }
                mm_mfence();
                value_12 = 32LL * value_1;
                value_13 = value_5 - 1;
                value_14 = value_21;
                LOW32(value_18) = value_21 >> 8;
                value_15 = -883949568;
                if (arg_2 == 1986002957)
                    value_15 = -896532480;
                HIGH32(value_18) = (value_17 >> 40) | value_15;
                value_19 = *(uint32 *)(textures_long_2280c8 + value_12 + 8) & 0xF0003000 | (value_13 >> 2) | (value_13 << 14);
                wide_1 = textures_block_16bad0;
                value_20 = 0;
                memcpy_import();
                text_2 = (char *)((textures_long_2280c8 + value_12) & 0xFFFFFFFFFFFFFFC0LL);
                value_16 = textures_long_2280c8 + value_12 + 32;
                while ((uint64)text_2 < value_16) {
                    mm_clflush(text_2);
                    if (long_1fbc98)
                        long_1fbc98(text_2, &value_18);
                    text_2 += 64;
                }
                mm_mfence();
                value_18 = value_14;
                memcpy_import();
                return textures_data_228150[value_2];
            }
        }
    }
    return result;
}

// Stores a value in the own texture table.
int64 set_own_texture_pointer(int arg_1, int64 arg_2) {
    int64 result;

    result = arg_1;
    textures_data_228150[arg_1] = arg_2;
    return result;
}

// Probably: checks four game textures and prepares a coverage bitmap for drawing into them.
char begin_game_map_overlay(int64 arg_1, int64 arg_2) {
    int64 value_1, j;
    uint32 i, k;

    restore_game_overlay_textures();
    release_all_blur_tiles();
    if (!get_checked_texture_memory(long_229200, textures_int_229208) ||
        !get_checked_texture_memory(textures_long_229210, textures_int_229218) ||
        !get_checked_texture_memory(textures_long_229220, textures_int_229228) ||
        !get_checked_texture_memory(textures_long_229230, textures_int_229238)) {
        return 0;
    }
    memcpy_import();
    textures_long_229260 = arg_1;
    textures_long_229268 = arg_2;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    memcpy_import();
    value_1 = 0;
    memset();
    do {
        for (i = 0; i != 128; i += 2)
            textures_data_229270[2 * value_1 + (i >> 6)] |= (1LL << (i & 0x3E)) | (1LL << (i & 0x3E | 1));
        ++value_1;
    } while (value_1 != 256);
    for (j = 0; j != 256; ++j) {
        for (k = 0; k != 128; k += 2)
            textures_data_229270[2 * j + 518 + (k >> 6)] |= (1LL << (k & 0x3E)) | (1LL << (k & 0x3E | 1));
    }
    textures_int_22b2d0 = -1;
    textures_byte_22b2d4 = 0;
    return 1;
}

// Restores the four game textures and ends the overlay session.
int64 restore_game_overlay_textures() {
    int64 value_1, i, j, result, value_3;
    uint64 value_2, value_4;
    char *text_1;

    if (textures_long_229260) {
        value_1 = 16;
        value_2 = 0;
        for (i = 0; i != 4; ++i) {
            if (textures_data_229270[4144 * ((uint32)i >> 1) + 4136] &&
                get_checked_texture_memory(long_229200[value_2 / 4], long_229200[value_2 / 4 + 1]) == textures_long_229240[value_2 / 8] &&
                !(uint32)memcmp() && !(uint32)memcmp()) {
                memcpy_import();
            }
            value_2 += 8LL;
            value_1 += 0x40000;
        }
        for (j = 0; j != 4; ++j) {
            result = 4144LL * ((uint32)j >> 1);
            if (textures_data_229270[result + 4136]) {
                result = get_checked_texture_memory(long_229200[2 * j], long_229200[2 * j + 1]);
                if (result == textures_long_229240[j]) {
                    value_3 = textures_long_229268 + (j << 18);
                    memcpy_import();
                    result = (int64)textures_long_229240;
                    text_1 = (char *)(textures_long_229240[j] & 0xFFFFFFFFFFFFFFC0LL);
                    value_4 = textures_long_229240[j] + 0x40000;
                    while ((uint64)text_1 < value_4) {
                        mm_clflush(text_1);
                        result = (int64)long_1fbc98;
                        if (long_1fbc98)
                            result = long_1fbc98(text_1, value_3);
                        text_1 += 64;
                    }
                    mm_mfence();
                }
            }
        }
        textures_long_229260 = 0;
        textures_long_229268 = 0;
        textures_int_22b2d0 = -1;
        textures_byte_22b2d4 = 0;
    }
    return result;
}

// Returns a texture's memory only when size and format match.
int64 get_checked_texture_memory(int64 arg_1, uint32 arg_2) {
    int64 texture_lookup_function, result, value_2;
    int16 value_3, value_4;
    char value_5, value_6;
    int64 (*value_1)(int64, uint64);

    texture_lookup_function = get_texture_lookup_function();
    if (!texture_lookup_function)
        return 0;
    value_1 = (int64 (*)(int64, uint64))texture_lookup_function;
    result = 0;
    if (arg_1 && arg_2) {
        if (value_1(arg_1, arg_2)) {
            memcpy_import();
            if (value_4 == 512) {
                memcpy_import();
                if (value_3 == 512) {
                    memcpy_import();
                    if (value_6 == 1) {
                        memcpy_import();
                        if (value_5 == 98) {
                            memcpy_import();
                            return value_2;
                        }
                    }
                }
            }
        }
        return 0;
    }
    return result;
}

// Tells whether an overlay session is open.
bool is_game_texture_overlay_active(void) {
    return textures_long_229260 != 0;
}

extern _UNKNOWN inside_2c7fc;

// Clips a rectangle to 128 by 256 and prepares marking it dirty. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 mark_overlay_dirty_rectangle(int arg_1, int arg_2, int arg_3, int arg_4) {
    int value_1, value_3, value_4, value_6;
    uint32 value_2;
    int64 value_5;

    value_1 = arg_3 + (arg_1 & (arg_1 >> 31));
    value_2 = 0;
    if (arg_1 <= 0)
        arg_1 = 0;
    value_3 = arg_4 + (arg_2 & (arg_2 >> 31));
    if (arg_2 > 0)
        value_2 = arg_2;
    value_4 = 128 - arg_1;
    if (value_1 + arg_1 < 129)
        value_4 = value_1;
    value_5 = value_3 + value_2;
    value_6 = 256 - value_2;
    if ((int)value_5 < 257)
        value_6 = value_3;
    if (!textures_long_229260 || value_4 <= 0 || value_6 <= 0)
        continue_at(inside_2c7fc);
    return set_dirty_rectangle_bits(arg_1, *(int64 *)&arg_2, value_6, value_5, value_2);
}

// Sets the bits of the covered cells in the dirty map. Careful: this C does not know where the original gets eax
// from; the ELF uses the exact code.
int64 set_dirty_rectangle_bits(int arg_1, int64 arg_2, int arg_3, int64 arg_4, uint32 arg_5) {
    int value_1, value_5, value_6;
    int value_2;
    int64 result, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_5 + arg_3;
    result = (uint32)(arg_1 + value_1);
    value_3 = arg_5;
    value_4 = arg_5;
    do {
        value_5 = arg_1;
        do {
            textures_data_229270[2 * value_4 + ((uint32)value_5 >> 6)] |= 1LL << value_5;
            ++value_5;
        } while (value_5 < (int)result);
        ++value_4;
    } while (value_2 > (int)value_4);
    do {
        value_6 = arg_1;
        do {
            textures_data_229270[2 * value_3 + 518 + ((uint32)value_6 >> 6)] |= 1LL << value_6;
            ++value_6;
        } while (value_6 < (int)result);
        ++value_3;
    } while (value_2 > (int)value_3);
    textures_byte_22b2d4 = 1;
    return result;
}

// Returns true when nothing was marked dirty.
char is_overlay_texture_clean(void) {
    return textures_byte_22b2d4 ^ 1;
}

// Writes the marked parts into one of the two game textures and switches buffers.
bool compose_overlay_into_texture(void) {
    int64 checked_texture_memory, value_2, checked_texture_memory_2, i, value_7, k, m, value_10, value_13, value_15, value_16, value_17,
        value_19, value_20;
    int64 value_21, value_22, value_24, value_25, value_26, value_27;
    uint64 value_1, value_3, value_8;
    uint32 j, value_12, value_14, value_18;
    int value_4, value_5, value_11, value_23, value_29;
    int64 value_6;
    bool value_9, value_28;
    int64 n, ii;
    uint8 *pointer_1;
    uint8 *pointer_2;

    ++textures_long_22b2d8;
    if (!textures_long_229260)
        return 0;
    checked_texture_memory = get_checked_texture_memory(long_229200[0], textures_int_229208);
    if (!checked_texture_memory)
        return 0;
    value_28 = 0;
    value_1 = 0;
    while (1) {
        value_2 = (uint32)value_1 >> 1;
        if (checked_texture_memory != textures_long_229240[value_1])
            break;
        if (textures_data_229270[4144 * value_2 + 4136]) {
            value_3 = value_1 & 2;
            if ((uint32)memcmp() || (uint32)memcmp())
                goto LABEL_6;
        }
    LABEL_15:
        value_28 = value_1 >= 3;
        if (value_1 != 3) {
            checked_texture_memory = get_checked_texture_memory(long_229200[2 * value_1 + 2], long_229200[2 * value_1 + 3]);
            ++value_1;
            if (checked_texture_memory)
                continue;
        }
        goto LABEL_22;
    }
    value_3 = value_1 & 2;
LABEL_6:
    ++textures_long_22b2f0;
    textures_long_229240[value_3] = get_checked_texture_memory(*(int64 *)((char *)long_229200 + (uint32)(16 * value_3)),
                                                               *(uint32 *)((char *)&long_229200[1] + (uint32)(16 * value_3)));
    checked_texture_memory_2 =
        get_checked_texture_memory(long_229200[2 * ((uint32)value_1 | 1)], long_229200[2 * ((uint32)value_1 | 1) + 1]);
    textures_long_229240[(uint32)value_1 | 1] = checked_texture_memory_2;
    if (checked_texture_memory_2 && textures_long_229240[value_3]) {
        memcpy_import();
        memcpy_import();
        pointer_1 = &textures_data_229270[4144 * value_2];
        pointer_1[4136] = 0;
        for (i = 0; i != 256; ++i) {
            for (j = 0; j != 128; j += 2)
                *(uint64 *)&pointer_1[16 * i + 8 * (j >> 6)] |= (1LL << (j & 0x3E)) | (1LL << (j & 0x3E | 1));
        }
        if (textures_int_22b2d0 == (uint32)value_1 >> 1)
            textures_int_22b2d0 = -1;
        textures_byte_22b2d4 = 1;
        goto LABEL_15;
    }
LABEL_22:
    if (!value_28)
        return 0;
    value_4 = textures_int_22b2d0;
    value_5 = 0;
    if (textures_byte_22b2d4 != 1)
        return value_4 >= 0;
    if (textures_int_22b2d0 < 0) {
        value_6 = textures_int_22b2d0 == 0;
    } else {
        value_6 = textures_int_22b2d0 == 0;
        if ((uint64)(textures_long_22b2d8 - *(uint64 *)&textures_data_229270[4144 * value_6 + 4096]) < 2)
            return value_4 >= 0;
    }
    LOW8(value_5) = textures_int_22b2d0 == 0;
    value_23 = value_5;
    value_22 = 4144 * value_6;
    pointer_2 = &textures_data_229270[4144 * value_6];
    value_29 = 2 * (textures_int_22b2d0 == 0);
    value_7 = 0;
    do {
        value_24 = value_7;
        value_26 = 16 * value_7;
        for (k = *(uint64 *)&pointer_2[16 * value_7]; k; k &= k - 1) {
            memcpy_import();
            ++*((uint64 *)&textures_block_22b2e0 + 1);
        }
        for (m = *(uint64 *)&pointer_2[value_26 + 8]; m; m &= m - 1) {
            memcpy_import();
            ++*((uint64 *)&textures_block_22b2e0 + 1);
        }
        value_7 = value_24 + 1;
    } while (value_24 != 255);
    value_8 = 0;
    do {
        value_10 = value_29 + ((uint32)value_8 >> 7);
        value_11 = ((value_8 & 4) << 6) | ((value_8 & 8) << 7);
        value_21 = 16 * (value_8 | 1);
        value_25 = 16 * (value_8 | 2);
        value_12 = ((uint32)value_8 >> 1) & 0x38;
        value_27 = 16 * (value_8 | 3);
        for (n = *(uint64 *)&pointer_2[value_27] | *(uint64 *)&pointer_2[value_25] | *(uint64 *)&pointer_2[16 * value_8] |
                 *(uint64 *)&pointer_2[value_21];
             n; n &= n - 1) {
            value_13 = textures_long_229240[value_10];
            value_14 = _tzcnt_u64(n);
            value_15 = (uint8)(value_14 & 8) << 8;
            value_16 =
                value_11 | (uint32)value_15 | ((value_14 & 4) << 7) | (uint8)((uint8)value_14 << 6) | ((value_12 | (value_14 >> 4)) << 12);
            mm_clflush((const void *)(value_13 + value_16));
            if (long_1fbc98)
                long_1fbc98(value_16 + value_13, value_15);
        }
        for (ii = *(uint64 *)&pointer_2[value_27 + 8] | *(uint64 *)&pointer_2[value_25 + 8] | *(uint64 *)&pointer_2[16 * value_8 + 8] |
                  *(uint64 *)&pointer_2[value_21 + 8];
             ii; ii &= ii - 1) {
            value_17 = textures_long_229240[value_10];
            value_18 = _tzcnt_u64(ii);
            value_19 = (uint8)(value_18 & 8) << 8;
            value_20 = value_11 | (uint32)value_19 | ((value_18 & 4) << 7) | (uint8)((uint8)value_18 << 6) |
                       ((value_12 | (value_18 >> 4)) << 12) | 0x4000;
            mm_clflush((const void *)(value_17 + value_20));
            if (long_1fbc98)
                long_1fbc98(value_20 + value_17, value_19);
        }
        value_9 = value_8 < 0xFC;
        value_8 += 4LL;
    } while (value_9);
    mm_mfence();
    memset();
    memcpy_import();
    memcpy_import();
    textures_data_229270[value_22 + 4136] = 1;
    if (textures_int_22b2d0 >= 0)
        *(uint64 *)&textures_data_229270[4144 * textures_int_22b2d0 + 4096] = textures_long_22b2d8;
    value_4 = value_23;
    textures_int_22b2d0 = value_23;
    textures_byte_22b2d4 = 0;
    *(uint64 *)&textures_block_22b2e0 = textures_block_22b2e0 + 1;
    return value_4 >= 0;
}

// Returns the texture pointer of the currently shown buffer.
int64 get_overlay_texture_address(int arg_1) {
    return long_229200[4 * (textures_int_22b2d0 > 0) + 2 * arg_1];
}

// Copies the counters of the composer into the caller's record.
int64 get_overlay_texture_statistics(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 16) = textures_long_22b2f0;
    *(uint128 *)arg_1 = textures_block_22b2e0;
    return result;
}

// Clears the overlay session state.
int64 reset_overlay_texture_session(void) {
    int64 result;

    memset();
    result = memset();
    textures_long_229260 = 0;
    textures_long_229268 = 0;
    textures_int_22b2d0 = -1;
    textures_byte_22b2d4 = 0;
    textures_long_22b2d8 = 0;
    textures_block_22b2e0 = 0;
    textures_long_22b2f0 = 0;
    return result;
}

// Locks the game's texture store and passes each texture to a callback.
int64 enumerate_game_textures(int64 arg_1, int64 arg_2) {
    int64 result, value_1, value_3, value_4, value_6, value_7;
    uint32 value_2, value_8;
    uint64 value_5;

    if ((uint64)block_22bb08) {
        result = *((uint64 *)&block_22bae8 + 1);
        if (*((uint64 *)&block_22bae8 + 1)) {
            if (block_22baf8) {
                (*((void (**)(uint64))&block_22bae8 + 1))(block_22bae8);
                value_1 = (int64) * (&block_22baf8 + 1);
                memcpy_import();
                if (value_8 <= 0x40uLL) {
                    if (value_8) {
                        value_2 = 3;
                        value_3 = 0;
                        do {
                            value_4 = block_22bb08;
                            memcpy_import();
                            visit_texture_entry(value_3 + value_4 + 8, value_8, 0, value_2, arg_1, arg_2);
                            value_3 += 144;
                            ++value_2;
                        } while (144LL * value_8 != value_3);
                    }
                    visit_texture_dictionary(*((int64 *)&block_22bb08 + 1), 4, 528, value_8 + 3, arg_1, arg_2);
                    visit_texture_dictionary(block_22bb18, 4, 528, value_8 + 3, arg_1, arg_2);
                    visit_texture_dictionary(*((int64 *)&block_22bb18 + 1), 1, 136, value_8 + 3, arg_1, arg_2);
                    value_1 = block_22bb28;
                    memcpy_import();
                    if (value_8 - 1 <= 0xFF) {
                        value_5 = 1;
                        value_6 = 0;
                        do {
                            value_7 = *((uint64 *)&block_22bb28 + 1);
                            value_1 = value_6 + *((uint64 *)&block_22bb28 + 1) + 106;
                            memcpy_import();
                            if ((uint16)value_8 != 0xFFFF) {
                                memcpy_import();
                                value_1 = 0;
                                visit_texture_entry(value_6 + value_7, 0, 0, (uint32)(int16)(value_8 + 3 + value_8), arg_1, arg_2);
                            }
                            if (value_8 > 0x100)
                                break;
                            value_6 += 128;
                        } while (value_5++ < value_8);
                    }
                }
                return ((long (*)())block_22baf8)(block_22bae8, value_1);
            }
        }
    }
    return result;
}

// Compares a texture's name hashes with the known phone ones and keeps the largest.
bool match_phone_screen_texture(int64 arg_1, int64 arg_2, double amount_1) {
    int value_1, value_2, value_3;
    bool result;

    value_1 = AT(uint32, arg_1, 16);
    result = 1;
    if (value_1 != 337716531 && value_1 != 1032504886)
        result = value_1 == -1395752519 || AT(uint64, arg_1, 24) == 0x1DB51F17073DEB43LL || AT(uint64, arg_1, 24) == 0xD174D76F6D51DA9ELL ||
                 AT(uint64, arg_1, 24) == 0x184A0CFF04EA2CF6LL;
    value_2 = AT(uint32, arg_1, 8);
    if (value_2 >= 3 && !AT(uint8, arg_2, 8)) {
        if (result) {
            value_3 = AT(uint32, arg_1, 12);
        } else {
            if (*(uint32 *)arg_2 || AT(uint16, arg_1, 12) != 512 || AT(uint16, arg_1, 14) != 1024)
                return result;
            value_3 = textures_block_16beb0;
        }
        *(uint32 *)arg_2 = value_2;
        AT(uint32, arg_2, 4) = value_3;
        AT(uint8, arg_2, 8) = result;
    }
    return result;
}

// Searches the game's textures for a given id and returns its address.
int64 find_texture_by_name_id(int arg_1) {
    int value_1;
    int64 value_2;

    value_1 = arg_1;
    value_2 = 0;
    enumerate_game_textures(store_matching_texture, &value_1);
    return value_2;
}

// Callback that keeps the texture whose id matches.
int64 store_matching_texture(int64 *pointer_1, int64 arg_1) {
    int64 result;

    result = *((uint32 *)pointer_1 + 2);
    if ((uint32)result == *(uint32 *)arg_1) {
        result = *pointer_1;
        AT(uint64, arg_1, 8) = *pointer_1;
    }
    return result;
}

// Returns the stored texture value.
int64 get_found_phone_texture(void) {
    return long_22bb48;
}

// Validates one texture entry and calls the callback with it.
uint64 visit_texture_entry(int64 arg_1, int arg_2, int64 arg_3, int arg_4, int64 (*pointer_1)(int64 *, int64), int64 arg_5) {
    int value_1, value_5, value_7;
    uint64 result;
    int64 value_2, value_4, value_8;
    char value_3;
    int16 value_6;

    value_1 = arg_2;
    result = memcpy_import();
    if ((value_3 & 0xC) == 0) {
        result = (uint64)(value_2 - 0x10000) >> 16;
        if (result <= 0x7FFFFFFE) {
            result = value_2 & 7;
            if ((value_2 & 7) == 0) {
                memcpy_import();
                result = value_4 - 0x10000;
                if ((uint64)(value_4 - 0x10000) < 0x7FFFFFFF0000LL) {
                    result = value_4 & 7;
                    if ((value_4 & 7) == 0) {
                        value_4 = value_2;
                        value_5 = arg_4;
                        memcpy_import();
                        memcpy_import();
                        if (!arg_2)
                            value_7 = value_1;
                        value_8 = arg_3;
                        return pointer_1(&value_4, arg_5);
                    }
                }
            }
        }
    }
    return result;
}

// Walks the entries of a texture dictionary and visits each one.
int64 visit_texture_dictionary(int64 arg_1, int arg_2, int64 arg_3, int16 arg_4, int64 arg_5, int64 arg_6) {
    int64 result, value_1, value_2, value_3, i, value_4, value_5, value_6, value_7, value_8, value_9;

    memcpy_import();
    result = value_7;
    if ((uint32)(value_7 - 4097) >= 0xFFFFF000 && (uint64)(value_8 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_8 & 7) == 0) {
        value_1 = value_8 + 130;
        result = 0;
        do {
            value_5 = result;
            value_4 = value_1;
            value_9 = value_1;
            value_2 = 0;
            do {
                value_6 = value_2;
                memcpy_import();
                if ((uint8)value_7 != 0x80 && arg_2 > 0) {
                    value_3 = value_9;
                    for (i = 0; i != arg_2; ++i) {
                        memcpy_import();
                        if ((uint16)value_7 != 0xFFFF) {
                            memcpy_import();
                            memcpy_import();
                            ((uint64 (*)())visit_texture_entry)(value_3 - 106, 0, value_7, (uint32)(i + (int16)(arg_4 + value_7)), arg_5);
                        }
                        value_3 += 128;
                    }
                }
                value_2 = value_6 + 1;
                value_9 += arg_3;
            } while (value_6 != 15);
            result = value_5 + 1;
            value_1 = 16 * arg_3 + 16 + value_4;
        } while (value_5 + 1 != (uint32)value_7);
    }
    return result;
}

// Writes a line about a texture's size, name and model.
int64 log_found_texture(int64 arg_1) {
    uint8 buffer_1[144];

    measure_text_length_import();
    return ((long (*)())long_22bb38)(buffer_1, 128);
}

// Returns the overlay texture id of a runtime texture, creating it on first use.
int64 get_runtime_texture_overlay_id(uint32 arg_1) {
    int overlay_texture_entry;
    int64 value_1;
    int128 wide_1;
    uint16 value_2, value_3;

    overlay_texture_entry = -1;
    if (arg_1 - 1048640 >= 0xFFFFFFC0 && get_runtime_texture_info(arg_1, &wide_1)) {
        value_1 = arg_1 - 0x100000;
        overlay_texture_entry = data_22ec20[value_1];
        if (!overlay_texture_entry) {
            overlay_texture_entry = create_overlay_texture_entry(&textures_data_1beab0, arg_1, value_2, value_3);
            data_22ec20[value_1] = overlay_texture_entry;
        }
        if (overlay_texture_entry > 0) {
            set_texture_entry_size(overlay_texture_entry, value_2, value_3);
            return (uint32)data_22ec20[value_1];
        }
    }
    return (uint32)overlay_texture_entry;
}

// Scales the source picture of a shared texture and encodes it block by block.
char rasterize_external_texture(int arg_1, int64 arg_2, int64 arg_3, double amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_5, value_7, value_8, value_21, value_25, value_33, value_35, value_36, value_39, value_44, value_45, value_47,
        value_48;
    int64 value_51, value_52, value_55;
    Vec128 vector_2, vector_6, vector_7, vector_9, vector_10, vector_16, vector_17, vector_20, vector_23, vector_24, vector_39, vector_40,
        vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, si128, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55;
    Vec128 vector_56, vector_61, vector_62;
    Vec128 vector_3, vector_4, vector_5, vector_8, vector_11, vector_12, vector_13, vector_14, vector_15, vector_18, vector_19, vector_21,
        vector_22, vector_25;
    Vec128 vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36,
        vector_37, vector_38, vector_57;
    Vec128 vector_58, vector_59, vector_60, vector_63, vector_64, vector_65, vector_66, vector_67;
    float amount_2, amount_3, amount_4, amount_5, amount_6;
    uint32 value_2, value_19, value_30, value_34, value_40, value_41, value_42, value_49, value_50;
    int value_3, value_4, value_6, value_10, value_11, value_13, value_14, value_15, value_16, value_17, value_18, value_20, value_22,
        value_23;
    int value_24, value_26, value_28, value_29, value_31, value_32, value_53, value_54, value_56, value_57, value_58, value_60, value_61,
        value_62;
    int i;
    uint64 value_9, value_27, value_37, value_38, value_46, value_59;
    char value_12;
    uint32 value_43;
    uint32 buffer_1[16];
    int64 *pointer_1;
    const Vec128 *pointer_2;

    value_55 = arg_3;
    if (!arg_3)
        return 1;
    value_1 = 32LL * arg_1;
    vector_1.m128_f32[0] = (float)*(int *)((char *)&data_22e410 + value_1 + 24);
    pointer_1 = (int64 *)((char *)&data_22e410 + value_1);
    pointer_2 = (const Vec128 *)((char *)&data_22e410 + value_1 + 16);
    vector_2 = mm_loadl_epi64(pointer_2);
    vector_3 = mm_shuffle_ps(vector_1, vector_1, 0);
    vector_4 = mm_div_ps((Vec128)AT(uint64, arg_2, 8), vector_3);
    vector_5 = mm_div_ps((Vec128)AT(uint64, arg_2, 16), vector_3);
    vector_6 = mm_cvtsi32_si128(AT(uint32, arg_2, 28));
    vector_7 = mm_unpacklo_epi16(vector_6, (Vec128)0LL);
    amount_2 = AT(float, arg_2, 24);
    value_52 = arg_2;
    vector_63 = vector_4;
    vector_64 = mm_div_ps(vector_5, mm_cvtepi32_ps(vector_7));
    if (amount_2 <= 0.0) {
        value_20 = AT(uint32, arg_2, 32);
        value_21 = (uint32)(value_20 + mm_extract_epi16(vector_6, 1));
        value_58 = -value_20;
        if ((int)value_21 <= -value_20)
            return 1;
        vector_67.m128_u64[0] = (uint32)(mm_extract_epi16(vector_6, 0) + value_20);
        value_53 = vector_67.m128_i32[0] - 1;
        value_22 = value_21 - 1;
        vector_37 = mm_shuffle_ps(vector_64, vector_64, 85);
        vector_38 = mm_shuffle_ps(vector_63, vector_63, 85);
        value_54 = mm_cvtsi128_si32(vector_2);
        value_23 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_2, 85));
        value_24 = value_58;
        value_51 = value_21;
        value_56 = value_21 - 1;
        vector_57 = vector_37;
        vector_58 = vector_38;
        value_57 = value_23;
        while (1) {
            vector_66.m128_i32[0] = value_58;
            value_61 = value_24;
            if (vector_67.m128_i32[0] > value_58)
                break;
        LABEL_28:
            value_24 += 4;
            if (value_24 >= (int)value_21)
                return 1;
        }
    LABEL_32:
        value_26 = AT(uint32, arg_2, 36);
        value_27 = 0;
        value_62 = value_26;
        while (1) {
            value_28 = value_24 + ((uint32)value_27 >> 2);
            if (value_28 >= (int)value_21)
                value_28 = value_22;
            value_29 = (int)(float)((float)((float)value_28 * vector_37.m128_f32[0]) + vector_38.m128_f32[0]);
            value_30 = 0;
            if (value_29 <= 0)
                value_29 = 0;
            value_31 = (int)(float)((float)((float)(value_28 + 1) * vector_37.m128_f32[0]) + vector_38.m128_f32[0]);
            if (value_29 + 1 > value_31)
                value_31 = value_29 + 1;
            if (value_23 < value_31)
                value_31 = value_23;
            if (value_29 < value_31)
                break;
        LABEL_67:
            if (value_26) {
                value_50 = BYTE1(value_30);
                if (BYTE2(value_30) > (uint32)BYTE1(value_30))
                    value_50 = BYTE2(value_30);
                if (value_50 <= (uint8)value_30)
                    value_50 = (uint8)value_30;
                value_30 = (value_50 << 24) | value_30 & 0xFFFFFF;
            }
            buffer_1[value_27++] = value_30;
            if (value_27 == 16) {
                value_25 = value_55;
                encode_bc_texture_block(buffer_1, value_55);
                vector_38.m128_i32[0] = vector_58.m128_i32[0];
                vector_37.m128_i32[0] = vector_57.m128_i32[0];
                value_55 = value_25 + 16;
                vector_66.m128_i32[0] += 4;
                arg_2 = value_52;
                if (vector_66.m128_i32[0] >= vector_67.m128_i32[0])
                    goto LABEL_28;
                goto LABEL_32;
            }
        }
        vector_65.m128_u64[0] = value_27;
        value_32 = vector_66.m128_i32[0] + (value_27 & 3);
        if (value_32 >= vector_67.m128_i32[0])
            value_32 = value_53;
        value_33 = (uint32)(int)(float)((float)((float)value_32 * vector_64.m128_f32[0]) + vector_63.m128_f32[0]);
        value_34 = 0;
        if ((int)value_33 <= 0)
            value_33 = 0;
        value_35 = (uint32)(int)(float)((float)((float)(value_32 + 1) * vector_64.m128_f32[0]) + vector_63.m128_f32[0]);
        if ((int)value_33 + 1 > (int)value_35)
            value_35 = (uint32)(value_33 + 1);
        if (value_54 < (int)value_35)
            value_35 = (uint32)value_54;
        value_60 = value_35 - value_33;
        value_36 = (uint32)value_29;
        value_37 = (uint32)value_31;
        value_59 = value_35 - value_33;
        value_38 = (value_35 - value_33) & 0xFFFFFFFFFFFFFFF8LL;
        vector_60.m128_u64[0] = value_38 + value_33;
        vector_61.m128i_i64[0] = 4 * value_33;
        value_39 = 4 * value_36;
        value_40 = 0;
        value_41 = 0;
        value_42 = 0;
        value_43 = 0;
        vector_59.m128_u64[0] = (uint32)value_31;
        while (1) {
            if ((int)value_33 >= (int)value_35)
                goto LABEL_53;
            vector_62.m128i_i32[0] = value_43;
            value_44 = *pointer_1;
            value_45 = pointer_2->m128i_i32[0];
            if (value_59 >= 8) {
                vector_39 = mm_cvtsi32_si128(value_34);
                vector_40 = mm_cvtsi32_si128(value_40);
                vector_41 = mm_cvtsi32_si128(value_41);
                vector_42 = mm_cvtsi32_si128(value_42);
                vector_43 = AS(Vec128, 0);
                value_47 = 0;
                vector_44 = AS(Vec128, 0);
                vector_45 = AS(Vec128, 0);
                vector_46 = AS(Vec128, 0);
                si128 = mm_load_si128((const Vec128 *)&block_16c1d0);
                do {
                    vector_47 = mm_loadu_si128((const Vec128 *)(value_45 * value_39 + value_44 + vector_61.m128i_i64[0] + 4 * value_47));
                    vector_48 =
                        mm_loadu_si128((const Vec128 *)(value_45 * value_39 + value_44 + vector_61.m128i_i64[0] + 16 + 4 * value_47));
                    vector_39 = mm_add_epi32(vector_39, mm_and_si128(vector_47, si128));
                    vector_43 = mm_add_epi32(vector_43, mm_and_si128(vector_48, si128));
                    vector_40 = mm_add_epi32(vector_40, mm_and_si128(mm_srli_epi32(vector_47, 8u), si128));
                    vector_44 = mm_add_epi32(vector_44, mm_and_si128(mm_srli_epi32(vector_48, 8u), si128));
                    vector_41 = mm_add_epi32(vector_41, mm_and_si128(mm_srli_epi32(vector_47, 0x10u), si128));
                    vector_45 = mm_add_epi32(vector_45, mm_and_si128(mm_srli_epi32(vector_48, 0x10u), si128));
                    vector_42 = mm_add_epi32(vector_42, mm_srli_epi32(vector_47, 0x18u));
                    vector_46 = mm_add_epi32(vector_46, mm_srli_epi32(vector_48, 0x18u));
                    value_47 += 8;
                } while (value_38 != value_47);
                vector_49 = mm_add_epi32(vector_43, vector_39);
                vector_50 = mm_add_epi32(mm_shuffle_epi32(vector_49, 238), vector_49);
                value_34 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_50, 85), vector_50));
                vector_51 = mm_add_epi32(vector_44, vector_40);
                vector_52 = mm_add_epi32(mm_shuffle_epi32(vector_51, 238), vector_51);
                value_40 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_52, 85), vector_52));
                vector_53 = mm_add_epi32(vector_45, vector_41);
                vector_54 = mm_add_epi32(mm_shuffle_epi32(vector_53, 238), vector_53);
                value_41 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_54, 85), vector_54));
                vector_55 = mm_add_epi32(vector_46, vector_42);
                vector_56 = mm_add_epi32(mm_shuffle_epi32(vector_55, 238), vector_55);
                value_42 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_56, 85), vector_56));
                value_46 = vector_60.m128_u64[0];
                if (value_59 == value_38)
                    goto LABEL_52;
            } else {
                value_46 = value_33;
            }
            value_48 = value_39 * value_45 + value_44;
            do {
                value_49 = *(uint32 *)(value_48 + 4 * value_46);
                value_34 += (uint8)value_49;
                value_40 += BYTE1(value_49);
                value_41 += BYTE2(value_49);
                value_42 += HIGH8(value_49);
                ++value_46;
            } while (value_35 != value_46);
        LABEL_52:
            value_43 = value_60 + vector_62.m128i_i32[0];
            value_37 = vector_59.m128_u64[0];
        LABEL_53:
            ++value_36;
            value_39 += 4;
            if (value_36 == value_37) {
                if (value_43)
                    value_30 = (((value_43 >> 1) + value_34) / value_43) | ((((value_43 >> 1) + value_40) / value_43) << 8) |
                               ((((value_43 >> 1) + value_41) / value_43) << 16) | ((((value_43 >> 1) + value_42) / value_43) << 24);
                else
                    value_30 = 0;
                LOW32(value_21) = value_51;
                value_22 = value_56;
                value_23 = value_57;
                value_24 = value_61;
                value_26 = value_62;
                value_27 = vector_65.m128_u64[0];
                goto LABEL_67;
            }
        }
    }
    value_2 = AT(uint32, arg_2, 32);
    vector_62 = mm_add_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_2), 80), vector_7);
    value_62 = -value_2;
    value_61 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_62, 85));
    if (value_61 > (int)-value_2) {
        vector_8 = vector_64;
        vector_8.m128_f32[0] =
            AS(float, fmaxf(AS(vec_f4, vector_64.m128_f32[0]), AS(vec_f4, mm_shuffle_ps(vector_64, vector_64, 85).m128_f32[0])) /
                          (float)((float)(amount_2 + amount_2) / vector_1.m128_f32[0]));
        vector_60 = vector_8;
        vector_9 = mm_cvttps_epi32(vector_63);
        vector_10 = mm_add_epi32(vector_2, (Vec128)-1LL);
        vector_11 = mm_add_ps(mm_add_ps(vector_5, vector_63), (Vec128)block_16b2f0);
        vector_12 = mm_cvtepi32_ps(mm_and_si128(mm_cmpgt_epi32(vector_9, (Vec128)0LL), vector_9));
        vector_13 = mm_min_ps(mm_cvtepi32_ps(vector_10), vector_11);
        vector_14 = mm_cmplt_ps(vector_11, vector_12);
        vector_15 = mm_or_ps(mm_andnot_ps(vector_14, vector_13), mm_and_ps(vector_12, vector_14));
        vector_16 = mm_load_si128(&vector_62);
        value_60 = mm_cvtsi128_si32(vector_16);
        vector_17 = mm_add_epi32((Vec128)-1LL, vector_16);
        vector_18 = mm_shuffle_ps(vector_15, vector_15, 85);
        vector_65 = vector_12;
        vector_67 = mm_shuffle_ps(vector_12, vector_12, 85);
        value_3 = mm_cvtsi128_si32(vector_10);
        value_4 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_10, 85));
        vector_19 = (Vec128)block_16c210;
        LOW32(value_59) = value_62;
        vector_59 = vector_15;
        vector_61 = vector_17;
        vector_66 = vector_18;
        do {
            for (i = value_62; i < value_60; arg_2 = value_52) {
                value_6 = AT(uint32, arg_2, 36);
                value_7 = *pointer_1;
                value_8 = pointer_2->m128i_i32[0];
                vector_20 = mm_unpacklo_epi32(mm_cvtsi32_si128(i), mm_cvtsi32_si128(value_59));
                value_9 = 0;
                amount_3 = vector_60.m128_f32[0];
                vector_21 = vector_65;
                vector_22 = vector_67;
                do {
                    vector_23 = mm_add_epi32(mm_unpacklo_epi32(mm_and_si128(mm_cvtsi32_si128(3u), (Vec128)value_9),
                                                               mm_srli_epi32(mm_shuffle_epi32((Vec128)value_9, 0), 2u)),
                                             vector_20);
                    vector_24 = mm_cmpgt_epi32(mm_load_si128(&vector_62), vector_23);
                    vector_25 = mm_add_ps(mm_add_ps(mm_mul_ps(mm_add_ps(mm_cvtepi32_ps(mm_or_si128(mm_andnot_si128(vector_24, vector_17),
                                                                                                   mm_and_si128(vector_23, vector_24))),
                                                                        vector_19),
                                                              vector_64),
                                                    vector_63),
                                          (Vec128)block_16bdd0);
                    vector_26 = mm_cmplt_ps(vector_15, vector_25);
                    value_12 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_26, vector_26));
                    vector_27 = vector_15;
                    if ((value_12 & 1) == 0)
                        vector_27 = vector_25;
                    vector_28 = mm_shuffle_ps(vector_25, vector_25, 85);
                    vector_29 = vector_18;
                    if ((value_12 & 2) == 0)
                        vector_29 = vector_28;
                    vector_30 = mm_cmplt_ss(vector_25, vector_21);
                    vector_31 = mm_or_ps(mm_and_ps(vector_30, vector_21), mm_andnot_ps(vector_30, vector_27));
                    vector_32 = mm_cmplt_ss(vector_28, vector_22);
                    value_13 = (int)vector_31.m128_f32[0];
                    vector_33 = mm_or_ps(mm_and_ps(vector_32, vector_22), mm_andnot_ps(vector_32, vector_29));
                    value_14 = (int)vector_33.m128_f32[0];
                    value_15 = (int)vector_31.m128_f32[0] + 1;
                    if (value_15 >= value_3)
                        value_15 = value_3;
                    value_16 = value_14 + 1;
                    if (value_14 + 1 >= value_4)
                        value_16 = value_4;
                    amount_4 = vector_31.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_31)).m128_f32[0];
                    amount_5 = vector_33.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_33)).m128_f32[0];
                    vector_34 = (Vec128)(uint32)int_16c594;
                    vector_35 = AS(Vec128, 0);
                    vector_35.m128_f32[0] =
                        (float)((float)((float)((float)((float)((float)((float)((float)*(uint8 *)(value_7 + 4 * value_8 * value_16 +
                                                                                                  4LL * value_13 + 3) /
                                                                                *(float *)&int_16c898) *
                                                                        (float)(*(float *)&int_16c594 - amount_4)) +
                                                                (float)((float)((float)*(uint8 *)(value_7 + 4 * value_8 * value_16 +
                                                                                                  4LL * value_15 + 3) /
                                                                                *(float *)&int_16c898) *
                                                                        amount_4)) *
                                                        amount_5) +
                                                (float)((float)(*(float *)&int_16c594 - amount_5) *
                                                        (float)((float)((float)((float)*(uint8 *)(value_7 + 4 * value_8 * value_14 +
                                                                                                  4LL * value_13 + 3) /
                                                                                *(float *)&int_16c898) *
                                                                        (float)(*(float *)&int_16c594 - amount_4)) +
                                                                (float)((float)((float)*(uint8 *)(value_7 + 4 * value_8 * value_14 +
                                                                                                  4LL * value_15 + 3) /
                                                                                *(float *)&int_16c898) *
                                                                        amount_4)))) +
                                        *(float *)&int_16c744) /
                                amount_3) +
                        *(float *)&int_16c700;
                    vector_34.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_35.m128_f32[0])));
                    vector_36.m128_i32[0] = int_16c598;
                    amount_6 = mm_andnot_ps(mm_cmplt_ss(vector_35, vector_36), vector_34).m128_f32[0];
                    value_17 = (int)(float)((float)((float)((float)(*(float *)&int_16c910 - (float)(amount_6 + amount_6)) *
                                                            (float)(amount_6 * amount_6)) *
                                                    *(float *)&int_16c898) +
                                            *(float *)&int_16c700);
                    if (value_6) {
                        value_18 = value_17 | (value_17 << 16) | (value_17 << 8);
                        value_19 = (uint8)((uint16)(value_17 | ((uint16)value_17 << 8)) >> 8);
                        if (BYTE2(value_18) > value_19)
                            value_19 = (uint8)((value_17 | (value_17 << 16) | (uint32)(value_17 << 8)) >> 16);
                        if (value_19 <= (uint8)value_17)
                            value_19 = (uint8)value_17;
                        value_10 = value_19 << 24;
                        value_11 = value_18 & 0xFFFFFF;
                    } else {
                        value_10 = (value_17 << 24) | (value_17 << 16);
                        value_11 = value_17 | (value_17 << 8);
                    }
                    buffer_1[value_9++] = value_10 | value_11;
                } while (value_9 != 16);
                value_5 = value_55;
                encode_bc_texture_block(buffer_1, value_55);
                vector_19 = (Vec128)block_16c210;
                vector_18 = vector_66;
                vector_17 = mm_load_si128(&vector_61);
                vector_15 = vector_59;
                i += 4;
                value_55 = value_5 + 16;
            }
            LOW32(value_59) = value_59 + 4;
        } while ((int)value_59 < value_61);
    }
    return 1;
}

// Reads a runtime texture's description and stores one of its values.
int64 copy_runtime_texture_value(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    int128 wide_1;

    LOW8(result) = get_runtime_texture_info(arg_1, &wide_1);
    if ((uint8)result)
        return result;
}

// Decodes and rescales a runtime texture into compressed blocks.
char rasterize_runtime_texture(int arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    char runtime_texture_info, value_10;
    Vec128 vector_2, vector_5, vector_6, vector_9, vector_10, vector_16, vector_17, vector_18, vector_35, vector_41, vector_42;
    int value_1, value_4, value_8, value_11, value_12, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22,
        value_23;
    int value_26, value_27, value_28, value_29, value_30, value_32, value_33, value_34, value_35, value_37, value_39, value_41, value_46,
        value_47;
    int value_48, value_50, value_51, value_52, value_53, value_55, value_56, value_62, value_68, value_76, value_77, value_85, value_86;
    Vec128 vector_3, vector_4, vector_7, vector_8, vector_11, vector_12, vector_13, vector_14, vector_15, vector_19, vector_20, vector_21,
        vector_22, vector_23;
    Vec128 vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34,
        vector_36, vector_37, vector_38;
    Vec128 vector_39, vector_40;
    int64 value_2, value_6, value_13, value_14, value_24, value_38, value_40, value_43, value_67, value_70, value_71, value_72, value_73,
        value_74;
    int64 value_75, value_78, value_79, value_80;
    float amount_3, amount_4;
    uint32 value_3, value_5, value_25, value_31, value_36, value_44, value_54, value_57, value_58, value_59, value_60, value_61, value_63,
        value_64;
    uint32 value_81, value_82, value_83;
    uint64 value_7, value_9, i, value_45, value_49, value_65, value_69;
    int32 value_42;
    int128 wide_1;
    uint16 value_66;
    int value_84;
    uint32 buffer_1[16];
    uint32 buffer_2[16];

    value_79 = arg_2;
    runtime_texture_info = get_runtime_texture_info(arg_1, &wide_1);
    value_75 = arg_3;
    if (!arg_3 || !runtime_texture_info)
        return get_runtime_texture_info(arg_1, &wide_1);
    vector_2 = mm_unpacklo_epi16((Vec128)value_65, (Vec128)0LL);
    value_1 = (uint16)value_65;
    value_82 = ((uint32)(uint16)value_65 + 3) >> 2;
    vector_1.m128_f32[0] = (float)value_66 / (float)(uint16)value_65;
    vector_3 = mm_shuffle_ps(vector_1, vector_1, 0);
    value_2 = value_79;
    vector_4 = (Vec128)AT(uint64, value_79, 16);
    vector_38 = mm_div_ps((Vec128)AT(uint64, value_79, 8), vector_3);
    vector_5 = mm_cvtsi32_si128(AT(uint32, value_79, 28));
    vector_6 = mm_unpacklo_epi16(vector_5, (Vec128)0LL);
    vector_7 = mm_div_ps(vector_4, vector_3);
    vector_39 = mm_div_ps(vector_7, mm_cvtepi32_ps(vector_6));
    amount_3 = AT(float, value_79, 24);
    if (amount_3 <= 0.0) {
        value_37 = AT(uint32, value_79, 32);
        vector_42.m128i_i64[0] = (uint32)(value_37 + mm_extract_epi16(vector_5, 1));
        value_86 = -value_37;
        if (vector_42.m128i_i32[0] > -value_37) {
            value_38 = (uint32)(mm_extract_epi16(vector_5, 0) + value_37);
            vector_33.m128_i32[0] = value_38 - 1;
            vector_34.m128_i32[0] = vector_42.m128i_i32[0] - 1;
            vector_35 = (Vec128)mm_shuffle_ps(vector_39, vector_39, 85);
            vector_36 = mm_shuffle_ps(vector_38, vector_38, 85);
            vector_37.m128_i32[0] = mm_cvtsi128_si32(mm_shuffle_epi32(vector_2, 85));
            value_39 = -1;
            vector_41.m128i_i32[0] = value_86;
            value_73 = (uint16)value_65;
            value_74 = value_38;
            do {
                LOW32(value_78) = value_86;
                if ((int)value_38 > value_86) {
                    do {
                        for (i = 0; i != 16; ++i) {
                            value_41 = value_78 + (i & 3);
                            if (value_41 >= (int)value_38)
                                value_41 = vector_33.m128_i32[0];
                            value_42 = vector_41.m128i_i32[0] + ((uint32)i >> 2);
                            if (value_42 >= vector_42.m128i_i32[0])
                                value_42 = vector_34.m128_i32[0];
                            value_43 = (uint32)(int)(float)((float)((float)value_41 * vector_39.m128_f32[0]) + vector_38.m128_f32[0]);
                            value_44 = 0;
                            if ((int)value_43 <= 0)
                                value_43 = 0;
                            value_45 =
                                (uint32)(int)(float)((float)((float)value_42 * *(float *)vector_35.m128i_i32) + vector_36.m128_f32[0]);
                            if ((int)value_45 <= 0)
                                value_45 = 0;
                            value_46 = (int)(float)((float)((float)(value_41 + 1) * vector_39.m128_f32[0]) + vector_38.m128_f32[0]);
                            if ((int)value_43 + 1 > value_46)
                                value_46 = value_43 + 1;
                            if (value_1 < value_46)
                                value_46 = value_1;
                            value_47 = (int)(float)((float)((float)(value_42 + 1) * *(float *)vector_35.m128i_i32) + vector_36.m128_f32[0]);
                            if ((int)value_45 + 1 > value_47)
                                value_47 = value_45 + 1;
                            value_48 = AT(uint32, value_2, 36);
                            if (vector_37.m128_i32[0] < value_47)
                                value_47 = vector_37.m128_i32[0];
                            value_49 = value_45;
                            vector_31.m128_i32[0] = value_47;
                            if ((uint32)value_45 < value_47) {
                                value_85 = value_48;
                                vector_40.m128_u64[0] = i;
                                value_83 = value_46 - value_43;
                                value_50 = 0;
                                value_51 = 0;
                                value_52 = 0;
                                value_53 = 0;
                                value_54 = 0;
                                value_55 = value_39;
                                value_70 = value_43;
                                do {
                                    if (value_46 > (uint32)value_43) {
                                        value_81 = value_54;
                                        vector_32.m128_u64[0] = value_49;
                                        value_56 = (4 * (uint8)value_49) & 0xC;
                                        value_57 = value_82 * ((uint32)value_49 >> 2);
                                        value_58 = value_55;
                                        value_59 = value_43;
                                        LOW32(value_69) = value_56;
                                        do {
                                            value_61 = value_58;
                                            value_58 = value_57 + (value_59 >> 2);
                                            if (value_58 != value_61) {
                                                LOW32(value_71) = value_51;
                                                value_62 = value_46;
                                                LOW32(value_72) = value_50;
                                                LOW32(value_80) = value_52;
                                                value_63 = value_57;
                                                decode_bc_alpha_weighted_block(value_67 + 16LL * value_58 + 16, buffer_2);
                                                value_57 = value_63;
                                                value_56 = value_69;
                                                value_52 = value_80;
                                                value_50 = value_72;
                                                value_46 = value_62;
                                                value_51 = value_71;
                                                value_55 = value_58;
                                            }
                                            value_60 = buffer_2[value_56 | value_59 & 3];
                                            value_50 += (uint8)value_60;
                                            value_51 += BYTE1(value_60);
                                            value_52 += BYTE2(value_60);
                                            value_53 += HIGH8(value_60);
                                            ++value_59;
                                        } while (value_46 != value_59);
                                        value_54 = value_83 + value_81;
                                        LOW32(value_43) = value_70;
                                        LOW32(value_49) = vector_32.m128_i32[0];
                                    }
                                    value_49 = (uint32)(value_49 + 1);
                                } while ((uint32)value_49 != vector_31.m128_i32[0]);
                                value_39 = value_55;
                                if (value_54)
                                    value_44 = (((value_54 >> 1) + value_50) / value_54) |
                                               ((((value_54 >> 1) + value_51) / value_54) << 8) |
                                               ((((value_54 >> 1) + value_52) / value_54) << 16) |
                                               ((((value_54 >> 1) + value_53) / value_54) << 24);
                                else
                                    value_44 = 0;
                                value_2 = value_79;
                                value_1 = value_73;
                                LOW32(value_38) = value_74;
                                i = vector_40.m128_u64[0];
                                value_48 = value_85;
                            }
                            if (value_48) {
                                value_64 = BYTE1(value_44);
                                if (BYTE2(value_44) > (uint32)BYTE1(value_44))
                                    value_64 = BYTE2(value_44);
                                if (value_64 <= (uint8)value_44)
                                    value_64 = (uint8)value_44;
                                value_44 = (value_64 << 24) | value_44 & 0xFFFFFF;
                            }
                            buffer_1[i] = value_44;
                        }
                        value_40 = value_75;
                        encode_bc_texture_block(buffer_1, value_75);
                        value_75 = value_40 + 16;
                        LOW32(value_78) = value_78 + 4;
                    } while ((int)value_78 < (int)value_38);
                }
                vector_41.m128i_i32[0] += 4;
            } while (vector_41.m128i_i32[0] < vector_42.m128i_i32[0]);
        }
    } else {
        value_3 = AT(uint32, value_79, 32);
        vector_42 = mm_add_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_3), 80), vector_6);
        value_77 = -value_3;
        value_68 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_42, 85));
        if (value_68 > (int)-value_3) {
            vector_8 = vector_39;
            vector_8.m128_f32[0] =
                AS(float, fmaxf(AS(vec_f4, vector_39.m128_f32[0]), AS(vec_f4, mm_shuffle_ps(vector_39, vector_39, 85).m128_f32[0])) /
                              (float)((float)(amount_3 + amount_3) / vector_1.m128_f32[0]));
            vector_34 = vector_8;
            vector_9 = mm_cvttps_epi32(vector_38);
            vector_10 = mm_add_epi32(vector_2, (Vec128)-1LL);
            vector_11 = mm_cvtepi32_ps(mm_and_si128(mm_cmpgt_epi32(vector_9, (Vec128)0LL), vector_9));
            vector_12 = mm_add_ps(mm_add_ps(vector_7, vector_38), (Vec128)block_16b2f0);
            vector_13 = mm_min_ps(mm_cvtepi32_ps(vector_10), vector_12);
            vector_14 = mm_cmplt_ps(vector_12, vector_11);
            vector_15 = mm_or_ps(mm_andnot_ps(vector_14, vector_13), mm_and_ps(vector_11, vector_14));
            vector_16 = mm_load_si128(&vector_42);
            value_76 = mm_cvtsi128_si32(vector_16);
            vector_35 = mm_add_epi32((Vec128)-1LL, vector_16);
            vector_33 = vector_15;
            vector_37 = mm_shuffle_ps(vector_15, vector_15, 85);
            vector_36 = vector_11;
            vector_40 = mm_shuffle_ps(vector_11, vector_11, 85);
            value_85 = mm_cvtsi128_si32(vector_10);
            LOW32(value_73) = mm_cvtsi128_si32(mm_shuffle_epi32(vector_10, 85));
            value_4 = -1;
            value_84 = value_77;
            do {
                value_5 = value_77;
                if (value_76 > value_77) {
                    do {
                        value_86 = value_5;
                        vector_41 = mm_unpacklo_epi32(mm_cvtsi32_si128(value_5), mm_cvtsi32_si128(value_84));
                        value_7 = 0;
                        value_8 = value_4;
                        do {
                            value_69 = value_7;
                            vector_17 = mm_add_epi32(mm_unpacklo_epi32(mm_and_si128(mm_cvtsi32_si128(3u), (Vec128)value_7),
                                                                       mm_srli_epi32(mm_shuffle_epi32((Vec128)value_7, 0), 2u)),
                                                     vector_41);
                            vector_18 = mm_cmpgt_epi32(mm_load_si128(&vector_42), vector_17);
                            vector_19 =
                                mm_add_ps(mm_add_ps(mm_mul_ps(mm_add_ps(mm_cvtepi32_ps(mm_or_si128(mm_andnot_si128(vector_18, vector_35),
                                                                                                   mm_and_si128(vector_17, vector_18))),
                                                                        (Vec128)block_16c210),
                                                              vector_39),
                                                    vector_38),
                                          (Vec128)block_16bdd0);
                            vector_20 = mm_cmplt_ps(vector_33, vector_19);
                            value_10 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_20, vector_20));
                            vector_21 = vector_33;
                            if ((value_10 & 1) == 0)
                                vector_21 = vector_19;
                            vector_22 = mm_shuffle_ps(vector_19, vector_19, 85);
                            vector_23 = vector_37;
                            if ((value_10 & 2) == 0)
                                vector_23 = vector_22;
                            vector_24 = mm_cmplt_ss(vector_19, vector_36);
                            vector_25 = mm_or_ps(mm_and_ps(vector_24, vector_36), mm_andnot_ps(vector_24, vector_21));
                            vector_26 = mm_cmplt_ss(vector_22, vector_40);
                            vector_27 = mm_or_ps(mm_and_ps(vector_26, vector_40), mm_andnot_ps(vector_26, vector_23));
                            vector_31 = vector_25;
                            value_11 = (int)vector_25.m128_f32[0];
                            vector_32 = vector_27;
                            value_12 = (int)vector_27.m128_f32[0];
                            value_13 = (uint32)((int)vector_25.m128_f32[0] + 1);
                            if ((int)value_13 >= value_85)
                                value_13 = (uint32)value_85;
                            value_14 = (uint32)(value_12 + 1);
                            if ((int)value_14 >= (int)value_73)
                                value_14 = (uint32)value_73;
                            value_70 = value_14;
                            value_15 = value_12 + 3;
                            value_72 = (uint32)(int)vector_27.m128_f32[0];
                            if (value_12 >= 0)
                                value_15 = (int)vector_27.m128_f32[0];
                            value_81 = AT(uint32, value_2, 36);
                            value_16 = value_82 * (value_15 >> 2);
                            value_17 = value_11 + 3;
                            value_71 = (uint32)(int)vector_25.m128_f32[0];
                            if (value_11 >= 0)
                                value_17 = (int)vector_25.m128_f32[0];
                            value_18 = value_17 >> 2;
                            value_19 = value_16 + (value_17 >> 2);
                            value_80 = value_13;
                            if (value_19 != value_8) {
                                decode_bc_alpha_weighted_block(value_67 + 16LL * value_19 + 16, buffer_2);
                                value_19 = value_16 + (value_17 >> 2);
                                LOW32(value_13) = value_80;
                                value_8 = value_19;
                            }
                            value_20 = value_72 - (value_15 & 0xFFFFFFFC);
                            value_78 = (uint32)value_71 - (value_17 & 0xFFFFFFFC);
                            value_21 = value_13 + 3;
                            if ((int)value_13 >= 0)
                                value_21 = value_13;
                            value_83 = buffer_2[4 * value_20 + (int)value_78];
                            value_22 = value_21 >> 2;
                            if (value_21 >> 2 != value_18) {
                                value_23 = value_22 + value_16;
                                decode_bc_alpha_weighted_block(value_67 + 16LL * value_23 + 16, buffer_2);
                                LOW32(value_13) = value_80;
                                value_8 = value_23;
                                value_19 = value_23;
                            }
                            value_24 = (uint32)value_13 - (value_21 & 0xFFFFFFFC);
                            value_25 = buffer_2[4 * value_20 + (int)value_24];
                            value_26 = value_70;
                            value_27 = value_70 + 3;
                            if ((int)value_70 >= 0)
                                value_27 = value_70;
                            value_28 = value_82 * (value_27 >> 2);
                            value_29 = value_28 + value_18;
                            if (value_29 != value_19) {
                                LOW32(value_74) = value_25;
                                value_80 = value_24;
                                decode_bc_alpha_weighted_block(value_67 + 16LL * value_29 + 16, buffer_2);
                                LOW32(value_24) = value_80;
                                value_25 = value_74;
                                value_8 = value_29;
                                value_19 = value_29;
                            }
                            value_30 = value_26 - (value_27 & 0xFFFFFFFC);
                            value_31 = buffer_2[4 * value_30 + (int)value_78];
                            value_32 = value_22 + value_28;
                            if (value_32 != value_19) {
                                value_33 = value_24;
                                decode_bc_alpha_weighted_block(value_67 + 16LL * value_32 + 16, buffer_2);
                                LOW32(value_24) = value_33;
                                value_8 = value_32;
                            }
                            amount_4 = vector_31.m128_f32[0] - (float)(int)value_71;
                            vector_28 = (Vec128)(uint32)int_16c594;
                            vector_28.m128_f32[0] =
                                (float)((float)((float)((float)((float)((float)((float)(*(float *)&int_16c594 - amount_4) *
                                                                                (float)((float)HIGH8(value_31) / *(float *)&int_16c898)) +
                                                                        (float)((float)((float)HIGH8(
                                                                                            buffer_2[4 * value_30 + (int)value_24]) /
                                                                                        *(float *)&int_16c898) *
                                                                                amount_4)) *
                                                                (float)(vector_32.m128_f32[0] - (float)(int)value_72)) +
                                                        (float)((float)((float)((float)((float)HIGH8(value_83) / *(float *)&int_16c898) *
                                                                                (float)(*(float *)&int_16c594 - amount_4)) +
                                                                        (float)((float)((float)HIGH8(value_25) / *(float *)&int_16c898) *
                                                                                amount_4)) *
                                                                (float)(*(float *)&int_16c594 -
                                                                        (float)(vector_32.m128_f32[0] - (float)(int)value_72)))) +
                                                *(float *)&int_16c744) /
                                        vector_34.m128_f32[0]) +
                                *(float *)&int_16c700;
                            vector_29 = (Vec128)(uint32)int_16c594;
                            vector_29.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_28.m128_f32[0])));
                            vector_30.m128_i32[0] = int_16c598;
                            vector_28.m128_f32[0] = mm_andnot_ps(mm_cmplt_ss(vector_28, vector_30), vector_29).m128_f32[0];
                            value_34 = (int)(float)((float)((float)((float)(*(float *)&int_16c910 -
                                                                            (float)(vector_28.m128_f32[0] + vector_28.m128_f32[0])) *
                                                                    (float)(vector_28.m128_f32[0] * vector_28.m128_f32[0])) *
                                                            *(float *)&int_16c898) +
                                                    *(float *)&int_16c700);
                            value_35 = (value_34 << 24) | (value_34 << 16) | value_34 | (value_34 << 8);
                            if (value_81) {
                                value_36 = (uint8)((uint16)(value_34 | ((uint16)value_34 << 8)) >> 8);
                                if (BYTE2(value_35) > (uint32)BYTE1(value_35))
                                    value_36 = BYTE2(value_35);
                                if (value_36 <= (uint8)value_34)
                                    value_36 = (uint8)value_34;
                                value_35 = (value_36 << 24) | (value_34 << 16) & 0xFFFFFF | (value_34 | (value_34 << 8)) & 0xFFFFFF;
                            }
                            value_2 = value_79;
                            value_9 = value_69;
                            buffer_1[value_69] = value_35;
                            value_7 = value_9 + 1;
                        } while (value_9 != 15);
                        value_4 = value_8;
                        value_6 = value_75;
                        encode_bc_texture_block(buffer_1, value_75);
                        value_5 = value_86 + 4;
                        value_75 = value_6 + 16;
                    } while (value_86 + 4 < value_76);
                }
                value_84 += 4;
            } while (value_84 < value_68);
        }
    }
    return 1;
}

// Tells whether a handle is the one of the currently opened packed picture store.
bool is_packed_store_handle(int arg_1) {
    return arg_1 >= 0 && int_1e9840 == arg_1;
}

// Reads a packed store's header and tables and offers the pictures in their PC form.
uint64 open_pc_picture_store(uint32 arg_1, uint64 arg_2, int64 (*pointer_1)(uint64, int64, uint64, int64)) {
    uint64 value_1, malloc_2, value_3, value_12, value_15, malloc_4, malloc_5, value_21, value_23, value_24, malloc_7, value_26, malloc_8;
    uint32 value_2, value_5, value_6, value_8, malloc_6;
    int64 value_4, value_9, calloc_2, value_13, malloc_3, value_14, value_16, value_17, value_18, value_19, value_20, calloc_3, value_22,
        picture_piece_table;
    int64 value_25, value_27;
    int value_7;
    bool value_10, value_11;
    uint8 buffer_1[128];
    char buffer_2[8];
    char buffer_3[4];

    value_1 = arg_2;
    if ((arg_1 & 0x80000000) != 0 || int_1e9840 != arg_1) {
        while (textures_byte_230550 == 1 && (uint8)sleep_or_keep_waiting(0))
            ;
        if ((arg_1 & 0x80000000) != 0 || int_1e9840 != arg_1) {
            if (textures_int_1e9898 == arg_1)
                return value_1;
            textures_int_1e9898 = arg_1;
            textures_byte_230550 = 1;
            if (pointer_1(arg_1, 0, buffer_3, 24) == 24 && !(uint32)memcmp()) {
                memcpy_import();
                memcpy_import();
                value_26 = *(uint32 *)buffer_1;
                memcpy_import();
                memcpy_import();
                value_27 = *(uint32 *)buffer_1;
                if ((uint32)(*(uint32 *)buffer_1 - 1048577) >= 0xFFF00001) {
                    value_23 = *(uint32 *)buffer_1 | ((uint64)buffer_1[0] << 32);
                    if (value_23 <= arg_2) {
                        value_2 = (uint32)value_26 << 8;
                        value_26 = value_2;
                        if (pointer_1(arg_1, value_2, buffer_2, 16) == 16 && !(uint32)memcmp()) {
                            memcpy_import();
                            if ((uint32)(*(uint32 *)buffer_1 - 1048577) >= 0xFFF00000) {
                                value_17 = 0;
                                value_25 = *(uint32 *)buffer_1;
                                value_24 = 8 * value_27;
                                malloc_8 = malloc(8 * value_27);
                                malloc_4 = malloc_8;
                                value_20 = 16LL * *(uint32 *)buffer_1;
                                malloc_2 = malloc(value_20);
                                malloc_5 = malloc_2;
                                if (malloc_8) {
                                    if (malloc_2) {
                                        value_3 = value_24;
                                        malloc_7 = malloc_2;
                                        if (pointer_1(arg_1, 24, malloc_8, value_24) == value_3) {
                                            value_4 = value_20;
                                            if (pointer_1(arg_1, value_2 | 0x10, malloc_7, value_20) == value_4) {
                                                memcpy_import();
                                                value_24 = (uint64)(*(uint32 *)buffer_1 & 0x3FFFFFF) << 8;
                                                value_27 = (uint32)(value_27 - 1) + 1LL;
                                                while (--value_27) {
                                                    memcpy_import();
                                                    memcpy_import();
                                                    if ((*(uint32 *)buffer_1 & 0x3C000000) == 0) {
                                                        malloc_8 += 8LL;
                                                        if ((uint64)(*(uint32 *)buffer_1 & 0x3FFFFFF) << 8 ==
                                                            value_24 +
                                                                ((uint64)((uint32)0x3FFFFFLL &
                                                                          (uint32)(JOIN64(*(uint32 *)buffer_1, *(uint32 *)buffer_1) >> 30))
                                                                 << 12))
                                                            continue;
                                                    }
                                                    goto LABEL_44;
                                                }
                                                value_22 = value_24 - value_26;
                                                if (value_24 >= value_26 && value_24 + value_23 <= arg_2) {
                                                    malloc_7 = value_23 >> 12;
                                                    picture_piece_table = build_picture_piece_table(&malloc_4, value_25, value_23 >> 12);
                                                    if ((uint32)picture_piece_table) {
                                                        value_21 =
                                                            (8LL * (((uint32)malloc_7 >> 4) + 2 * (uint32)picture_piece_table + 2) + 4119) &
                                                            0xFFFFFFFFFFFFF000LL;
                                                        value_15 = value_20 + value_21 + 16;
                                                        calloc_3 = calloc(1u, value_15);
                                                        if (calloc_3) {
                                                            value_22 += value_21;
                                                            value_16 =
                                                                value_21 + arg_2 - value_26 + ((uint64)(uint32)picture_piece_table << 8);
                                                            value_18 = calloc_3 + 24;
                                                            value_19 = value_17;
                                                            if ((uint32)malloc_7) {
                                                                value_5 = 0;
                                                                value_6 = 0;
                                                                value_7 = 0;
                                                                value_8 = 0;
                                                                do {
                                                                    value_9 = value_6;
                                                                    LOW32(value_27) = value_6;
                                                                    if (value_6 >= (uint32)picture_piece_table) {
                                                                        value_10 = 0;
                                                                        malloc_6 = malloc_7;
                                                                    } else {
                                                                        malloc_6 = *(uint32 *)(value_19 + 4LL * value_6);
                                                                        value_10 = malloc_6 == value_8;
                                                                    }
                                                                    LOW32(malloc_8) = value_5;
                                                                    value_11 = value_10;
                                                                    copy_store_header_block(value_18 + value_5,
                                                                                            ((uint64)value_8 << 12) + value_22 +
                                                                                                (value_9 << 8),
                                                                                            value_8, value_10);
                                                                    if (value_11) {
                                                                        value_8 += 32;
                                                                        value_6 = value_27 + 1;
                                                                    } else {
                                                                        value_8 += 16;
                                                                        if (value_8 >= malloc_6)
                                                                            value_8 = malloc_6;
                                                                        value_6 = value_27;
                                                                    }
                                                                    value_5 = malloc_8 + 8;
                                                                    ++value_7;
                                                                } while (value_8 < (uint32)malloc_7);
                                                                value_12 = (uint64)value_6 << 8;
                                                            } else {
                                                                value_7 = 0;
                                                                value_12 = 0;
                                                            }
                                                            copy_store_header_block((uint32)(8 * value_7) + value_18,
                                                                                    value_12 + value_22 + (value_23 & 0xFFFFFFFFFFFFF000LL),
                                                                                    malloc_7, 0);
                                                            calloc_2 = calloc_3;
                                                            memcpy_import();
                                                            memcpy_import();
                                                            value_13 = value_21;
                                                            *(uint32 *)buffer_1 = value_21 >> 8;
                                                            memcpy_import();
                                                            value_17 = 0;
                                                            int_1e9840 = arg_1;
                                                            textures_long_1e9848 = (int64)pointer_1;
                                                            textures_long_1e9850 = calloc_2;
                                                            textures_long_1e9858 = value_15;
                                                            textures_long_1e9860 = value_16;
                                                            textures_long_1e9868 = value_22;
                                                            textures_long_1e9870 = value_24;
                                                            textures_long_1e9878 = value_13;
                                                            textures_long_1e9880 = value_26;
                                                            textures_long_1e9888 = value_19;
                                                            textures_int_1e9890 = picture_piece_table;
                                                            malloc_8 = malloc_5;
                                                            if (value_25) {
                                                                malloc_3 = malloc_8;
                                                                LOW32(value_26) = 0;
                                                                do {
                                                                    memcpy_import();
                                                                    if ((uint8)check_first_piece_marked()) {
                                                                        memcpy_import();
                                                                        LOW32(value_27) = *(uint32 *)buffer_1;
                                                                        memcpy_import();
                                                                        convert_picture_descriptor(malloc_3);
                                                                        if ((uint32)value_26 <= 3) {
                                                                            memcpy_import();
                                                                            value_23 = *(uint32 *)buffer_1;
                                                                            memcpy_import();
                                                                            measure_text_length_import();
                                                                            write_log_line_39870(buffer_1);
                                                                            LOW32(value_26) = value_26 + 1;
                                                                        }
                                                                        value_14 = value_25;
                                                                    } else {
                                                                        value_14 = value_25;
                                                                    }
                                                                    malloc_3 += 16;
                                                                    value_25 = value_14 - 1;
                                                                } while (value_14 != 1);
                                                            }
                                                            memcpy_import();
                                                            memcpy_import();
                                                            free_pointer_holder(&malloc_4);
                                                            textures_byte_230550 = 0;
                                                            measure_text_length_import();
                                                            write_log_line_39870(buffer_1);
                                                            return textures_long_1e9860;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            LABEL_44:
                                free_pointer_holder(&malloc_4);
                            }
                        }
                    }
                }
            }
            textures_byte_230550 = 0;
            return value_1;
        }
    }
    return textures_long_1e9860;
}

extern _UNKNOWN inside_390b1;

// Forwards a read of the packed store when the handle matches the open one. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 read_store_if_current(int arg_1) {
    int64 value_1;
    uint64 value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (arg_1 < 0 || int_1e9840 != arg_1)
        continue_at(inside_390b1);
    return read_pc_store_bytes(*(int64 *)&arg_1, value_3, value_1, value_2);
}

// Serves a read from the PC-form picture store, building pieces in zlib form on demand.
uint64 read_pc_store_bytes(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    uint64 value_1, value_2, value_4, value_5, value_6, value_8, value_10, malloc_2, value_12, malloc_3, value_20, value_21, value_22,
        value_23;
    uint64 value_24, value_25, malloc_4;
    int64 value_3, value_7, value_11, value_13, value_14, value_18, value_19, value_26;
    uint32 piece_count, value_16, value_17;
    bool value_9, value_15;
    void *pointer_1;
    void *pointer_2;
    uint8 *pointer_3;
    uint16 *calloc_2;

    value_1 = arg_2;
    if (textures_long_1e9860 <= arg_2)
        return 0;
    value_2 = arg_4;
    value_3 = arg_3;
    if (textures_long_1e9860 - arg_2 < arg_4)
        value_2 = textures_long_1e9860 - arg_2;
    value_4 = 0;
    value_24 = value_2;
    while (1) {
        value_5 = value_2 - value_4;
        if (value_2 <= value_4)
            return value_2;
        value_22 = value_4;
        value_6 = textures_long_1e9858 - (value_4 + value_1);
        if (textures_long_1e9858 > value_4 + value_1) {
            if (value_5 < value_6)
                value_6 = value_2 - value_4;
            memcpy_import();
            goto LABEL_34;
        }
        value_26 = value_3 + value_4;
        value_25 = value_4 + value_1;
        piece_count = find_piece_count_for_offset();
        if (piece_count) {
            value_7 = piece_count - 1;
            value_8 = ((uint64) * (uint32 *)(textures_long_1e9888 + 4 * value_7) << 12) + textures_long_1e9868 + (value_7 << 8) + 131328;
            value_9 = value_8 <= value_25;
            value_10 = value_8 - value_25;
            if (!value_9)
                break;
        }
        if (piece_count >= textures_int_1e9890) {
            value_21 = textures_long_1e9860;
            value_20 = (uint64)piece_count << 8;
        } else {
            value_20 = (uint64)piece_count << 8;
            value_21 = ((uint64) * (uint32 *)(textures_long_1e9888 + 4LL * piece_count) << 12) + value_20 + textures_long_1e9868;
        }
        value_6 = value_21 - value_25;
        if (value_5 < value_6)
            value_6 = value_5;
        value_3 = arg_3;
        value_1 = arg_2;
        if (((long (*)())textures_long_1e9848)((uint32)int_1e9840, textures_long_1e9880 + value_25 - (textures_long_1e9878 + value_20),
                                               value_26, value_6) != value_6)
            return -1;
    LABEL_34:
        value_4 = value_6 + value_22;
        if (!value_6)
            return -1;
    }
    calloc_2 = (uint16 *)calloc(1u, 0x20100u);
    if (calloc_2) {
        malloc_2 = malloc((int64)0x20000LL);
        if (malloc_2) {
            malloc_4 = malloc_2;
            if (((long (*)())textures_long_1e9848)((uint32)int_1e9840,
                                                   textures_long_1e9870 + ((uint64) * (uint32 *)(textures_long_1e9888 + 4 * value_7) << 12),
                                                   malloc_2, 0x20000LL) == 0x20000) {
                value_23 = value_10;
                *calloc_2 = 376;
                value_11 = (int64)(calloc_2 + 1);
                pointer_1 = 0x20000LL;
                value_12 = 0;
                do {
                    value_13 = 0xFFFF;
                    if ((uint32)pointer_1 < 0xFFFF)
                        value_13 = (uint32)pointer_1;
                    *(uint8 *)value_11 = (uint32)0x20000LL - (uint32)value_13 == (uint32)value_12;
                    AT(uint16, value_11, 1) = value_13;
                    AT(uint16, value_11, 3) = ~(uint16)value_13;
                    value_14 = value_11;
                    memcpy_import();
                    value_11 = value_14 + value_13 + 5;
                    LOW32(pointer_1) = (uint32)pointer_1 - 0xFFFF;
                    value_15 = value_12 < 0x10001;
                    value_12 += 0xFFFFLL;
                } while (value_15);
                pointer_3 = (uint8 *)(value_14 + value_13 + 5);
                pointer_2 = 0x20000LL;
                value_16 = 1;
                value_17 = 0;
                malloc_3 = malloc_4;
                value_2 = value_24;
                value_3 = arg_3;
                value_1 = arg_2;
                value_6 = value_23;
                do {
                    value_18 = 5552;
                    if ((uint32)pointer_2 < 0x15B0)
                        value_18 = (uint32)pointer_2;
                    value_19 = 0;
                    do {
                        value_16 += AT(uint8, malloc_3, value_19);
                        value_17 += value_16;
                        ++value_19;
                    } while (value_18 != value_19);
                    value_16 %= 0xFFF1u;
                    value_17 %= 0xFFF1u;
                    malloc_3 += value_18;
                    LOW32(pointer_2) = (uint32)pointer_2 - value_18;
                } while ((uint32)pointer_2);
                *pointer_3 = BYTE1(value_17);
                pointer_3[1] = value_17;
                pointer_3[2] = BYTE1(value_16);
                pointer_3[3] = value_16;
                free();
                if (value_5 < value_23)
                    value_6 = value_5;
                memcpy_import();
                free();
                goto LABEL_34;
            }
        }
    }
    free();
    free();
    return -1;
}

extern _UNKNOWN inside_39132;

// Probably: returns a value of the packed store only when one is open. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 get_open_store_end(void) {
    uint64 value_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (int_1e9840 < 0)
        continue_at(inside_39132);
    locate_offset_in_store(value_1);
    return result;
}

// Probably: handles an offset past the store's header area, finding which piece it is in.
void locate_offset_in_store(uint64 arg_1) {
    if (textures_long_1e9868 <= arg_1)
        find_piece_count_for_offset();
}

// Starts the piece search when the store has pieces, else returns zero. Careful: this C does not know where the
// original gets rdi from; the ELF uses the exact code.
int64 find_piece_count_for_offset(void) {
    int64 value_1, value_3;
    uint64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (textures_int_1e9890)
        return search_piece_by_offset(value_2, value_3, value_1, textures_int_1e9890);
    else
        return 0;
}

// Binary searches the piece table for the piece that covers a file offset.
int64 search_piece_by_offset(uint64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 result, value_1;

    result = 0;
    do {
        value_1 = ((uint32)result + arg_4) >> 1;
        if (((uint64) * (uint32 *)(textures_long_1e9888 + 4 * value_1) << 12) + textures_long_1e9868 + (value_1 << 8) > arg_1)
            arg_4 = value_1;
        else
            result = (uint32)(value_1 + 1);
    } while ((uint32)result < arg_4);
    return result;
}

// Allocates and fills the cumulative piece offsets for the pictures of a store.
int64 build_picture_piece_table(int64 arg_1, uint32 arg_2, int arg_3) {
    uint32 value_1, value_4, value_5, value_9, value_13, value_14, value_15, value_17, value_18;
    int64 value_2, value_3, value_10, value_11, value_12, value_16, value_21;
    bool value_6;
    int value_7, value_19, value_20;
    uint8 value_8;
    uint32 *malloc_2;

    value_21 = arg_2;
    malloc_2 = (uint32 *)malloc(4LL * arg_2 + 4);
    AT(uint64, arg_1, 16) = malloc_2;
    value_1 = 0;
    if (malloc_2) {
        if (arg_2) {
            value_20 = arg_3;
            value_2 = 8;
            value_3 = 0;
            do {
                memcpy_import();
                memcpy_import();
                memcpy_import();
                value_4 = (value_17 >> 3) & 0x7F;
                value_5 = value_4 - 71;
                value_4 -= 77;
                value_6 = value_4 < 0x17;
                value_7 = 6291459;
                value_8 = _bittest(&value_7, value_4);
                value_9 = 0;
                if (((uint32)0x1FFC00LL & value_17) == 0) {
                    value_9 = 0;
                    if ((value_18 >> 28) + (value_17 & 7) <= 1) {
                        if (value_8 & value_6 | (value_5 < 2))
                            value_9 = ((((value_18 & 0x3FFC) + 4) >> 2) * ((((value_18 >> 14) & 0x3FFC) + 4) >> 2)) << (4 - (value_5 < 2));
                    }
                }
                value_10 = AT(uint64, arg_1, 16);
                *(uint32 *)(value_10 + 4 * value_3++) = (uint32)0x3FFFFELL & (2 * value_19) | (value_9 == (uint32)0x20000LL);
                value_2 += 16;
            } while (arg_2 != value_3);
            *(uint32 *)(value_10 + 4LL * arg_2) = 2 * value_20;
            import_thunk_libc_0a0();
            value_11 = AT(uint64, arg_1, 16);
            value_12 = 0;
            value_1 = 0;
            do {
                value_13 = *(uint32 *)(value_11 + 4 * value_12);
                value_14 = value_13 >> 1;
                value_15 = *(uint32 *)(value_11 + 4 * value_12 + 4) >> 1;
                if (value_15 == (value_13 >> 1) + 32 || (value_13 & 1) != 0 && value_15 > value_14 + 32) {
                    value_16 = value_1++;
                    *(uint32 *)(value_11 + 4 * value_16) = value_14;
                }
                ++value_12;
            } while (value_21 != value_12);
        } else {
            *malloc_2 = 2 * arg_3;
            import_thunk_libc_0a0();
        }
    }
    return value_1;
}

// Copies a block of memory while preparing the picture store.
int64 copy_store_header_block(int64 arg_1, uint64 arg_2, uint64 arg_3, int arg_4) {
    memcpy_import();
    return memcpy_import();
}

extern _UNKNOWN inside_39429;

// Probably: looks up entry zero in the sorted piece table when it is not empty. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_first_piece_marked(void) {
    uint32 value_1;
    int64 value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!textures_int_1e9890)
        continue_at(inside_39429);
    LOW8(result) = is_value_in_sorted_table(value_1, value_2, textures_int_1e9890);
    return result;
}

// Binary searches a sorted 32-bit table and tells whether a value is in it.
bool is_value_in_sorted_table(uint32 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1, value_2;
    int64 value_3;

    do {
        value_2 = value_1;
        value_3 = (arg_3 + value_1) >> 1;
        value_1 = value_3 + 1;
        if (*(uint32 *)(textures_long_1e9888 + 4 * value_3) > arg_1)
            value_1 = value_2;
        else
            LOW32(value_3) = arg_3;
        arg_3 = value_3;
    } while (value_1 < (uint32)value_3);
    return value_1 && *(uint32 *)(textures_long_1e9888 + 4LL * (value_1 - 1)) == arg_1;
}

// Probably: checks bit fields of a resource word and rewrites its type bits. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 convert_picture_descriptor(int64 arg_1) {
    int64 value_1;
    uint32 value_2, value_4;
    int16 value_3;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = HIGH32(value_1);
    pointer_1 = &value_4;
    memcpy_import();
    value_2 = value_4;
    memcpy_import();
    value_3 = value_4;
    LOW8(pointer_1) = (value_2 >> 28) + (value_4 & 7) < 2 && (value_4 & 0xF7FFC00) == (uint32)0x200000LL;
    if ((uint8)pointer_1 == 1) {
        value_4 = value_2 & 0xFFFFFFF;
        memcpy_import();
        value_4 = (uint32)0x200001LL | value_3 & 0x3F8;
        memcpy_import();
        memcpy_import();
        value_4 &= (uint32)0x1FFFFFLL;
        memcpy_import();
    }
    return (uint32)pointer_1;
}

// Frees the memory a pointer refers to.
int64 free_pointer_holder(uint64 *malloc_2) {
    free();
    free();
    return free();
}

// Compresses picture data with deflate, building the Huffman codes. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 compress_png_image_data(int64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 operator_new_3, value_1, operator_new_4, value_3, value_4, value_5, value_7, value_8, value_12, value_13, u32_array, value_15,
        value_16, value_19;
    int64 value_21, u32_array_2, value_23, value_24, value_31, i, value_34, value_36, value_37, value_38, vector, value_40, value_41,
        value_42;
    int64 value_43, value_44, value_45, value_46, value_47, value_48, operator_new_6, value_52, value_53, value_56, value_57, value_58,
        value_61, value_62;
    int64 value_63, value_64, value_65, value_67, value_69, value_71, value_73, value_76, value_78, value_79, value_80, value_81, value_82,
        value_84;
    int64 value_86, value_87, value_88, value_89, value_90, value_91, value_92, value_95, value_96, value_97, value_98, value_99,
        operator_new_7, value_102;
    int64 value_106, value_107, value_108, value_109, vector_2, value_111, value_112, value_113, value_114, value_115, value_116, value_117,
        operator_new_8, value_120;
    int64 j, value_123, value_124, vector_3, value_126, value_127, value_128, value_129, value_131, value_133, value_134, value_136,
        value_137, k;
    int64 value_140, value_142, value_143, value_144, vector_4, value_146, value_147, value_148, value_149, value_150, value_151, value_152,
        value_153, value_154;
    int64 operator_new_10, value_157, value_158, value_161, value_162, value_163, value_166, value_167, value_168, value_169, value_170,
        value_172, value_174, value_176;
    int64 value_177, value_180, value_182, value_183, value_184, value_185, value_186, value_188, value_190, value_191, value_192,
        value_193, value_194, value_195;
    int64 value_196, value_199, value_200, value_201, value_202, value_203, operator_new_11, value_206, value_210, value_211, value_212,
        value_213, vector_5, value_215;
    int64 value_216, value_217, value_218, value_219, value_220, value_221, operator_new_12, value_224, m, value_227, value_228, vector_6,
        value_230, value_231;
    int64 value_232, value_233, value_235, value_237, value_238, value_240, value_242, value_245, value_246, value_248, value_249,
        value_250, value_253, value_256;
    int64 operator_new_15, value_260, value_261, value_263, value_265, value_266, value_267, operator_new_16, operator_new_17, value_276,
        value_277, value_279, value_280, operator_new_18;
    int64 value_287, value_288, value_290, ii, value_295, value_296, value_297, vector_7, value_299, value_300, value_301, value_302,
        value_303, value_304;
    int64 value_305, value_306, value_307, operator_new_19, value_309, value_310, value_313, value_314, value_315, value_317, value_318,
        value_319, value_320, value_321;
    int64 value_325, value_327, value_328, value_331, value_332, value_333, value_334, value_335, value_336, value_338, value_340,
        value_341, value_342, value_343;
    int64 value_344, value_345, value_349, value_350, value_351, value_352, operator_new_20, value_355, value_359, value_360, value_361,
        value_362, vector_8, value_364;
    int64 value_365, value_366, value_367, value_368, value_369, value_370, operator_new_21, value_373, jj, value_376, value_377, vector_9,
        value_379, value_380;
    int64 value_381, value_382, value_384, value_386, value_387, value_389, value_392, kk, value_402, value_405, value_406, value_409,
        operator_new_24, value_410;
    int64 value_418, value_419, value_421, value_424, operator_new_28, value_430;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18;
    uint64 nn, value_10, value_14, value_18, value_22, value_26, value_27, value_28, value_29, value_30, value_32, value_33, value_35,
        value_39;
    uint64 value_50, value_51, value_54, value_55, value_66, value_68, value_74, value_83, value_93, value_94, value_100, value_103,
        value_104, value_110;
    uint64 value_121, value_125, value_130, value_132, value_138, value_139, value_141, value_145, value_155, value_156, value_159,
        value_160, value_171, value_173;
    uint64 value_178, value_187, value_197, value_198, value_204, value_207, value_208, value_214, value_225, value_229, value_234,
        value_236, value_251, value_252;
    uint64 value_255, value_257, value_258, value_259, value_262, value_268, value_269, value_270, value_272, value_273, value_274,
        value_278, value_281, value_282;
    uint64 value_283, value_284, value_285, value_286, value_289, value_291, value_292, value_293, value_294, value_298, value_308,
        value_311, value_312, value_316;
    uint64 value_322, value_323, value_324, value_329, value_337, value_346, value_347, value_348, value_353, value_356, value_357,
        value_363, value_374, value_378;
    uint64 value_383, value_385, value_390, value_393, value_396, value_397, value_399, value_400, value_404, value_407, value_408,
        value_413, value_415, value_425;
    uint64 value_426, value_429, value_431, value_433;
    int value_2, value_6, value_9, value_11, value_17, value_20, value_25, value_70, value_75, value_77, value_85, value_101, value_105,
        value_122;
    int value_135, value_175, value_179, value_181, value_189, value_205, value_209, value_226, value_239, value_241, value_244, value_247,
        value_326, value_330;
    int value_339, value_354, value_358, value_375, value_388, value_391, value_420, value_422, value_423, value_428, value_432;
    bool value_49, value_72, value_243;
    int64 value_59, value_60, value_164, value_165, value_401, value_417;
    uint8 value_118, value_222, value_254, value_264, value_271, value_275, value_371;
    char value_119, value_223, value_372, value_403, value_411, value_427;
    uint32 value_394, value_395, value_398, value_412, value_414, value_416;
    uint16 *operator_new_2;
    uint64 *pointer_1;
    int *pointer_2;
    int **operator_new_5;
    int *pointer_3;
    uint32 *pointer_4;
    int *pointer_5;
    int *pointer_6;
    int *pointer_7;
    int *pointer_8;
    int **pointer_9;
    char *text_1;
    char *text_2;
    uint16 *pointer_10;
    uint16 *pointer_11;
    uint16 *pointer_12;
    uint16 *pointer_13;
    uint32 *pointer_14;
    int *pointer_15;
    uint32 *pointer_16;
    char *text_3;
    int64 *pointer_17;
    int **operator_new_9;
    uint32 *pointer_18;
    int *pointer_19;
    uint32 *pointer_20;
    char *text_4;
    int64 *pointer_21;
    int **operator_new_13;
    int **operator_new_14;
    uint8 *pointer_22;
    uint8 *pointer_23;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    uint8 *pointer_28;
    uint8 *pointer_29;
    uint8 *pointer_30;
    uint8 *n;
    uint32 *pointer_31;
    int *pointer_32;
    uint32 *pointer_33;
    char *text_5;
    int64 *pointer_34;
    uint8 *mm;
    int **operator_new_22;
    uint32 *pointer_35;
    uint8 *pointer_36;
    uint16 *pointer_37;
    uint16 *pointer_38;
    uint16 *pointer_39;
    uint16 *pointer_40;
    int64 *operator_new_23;
    uint8 *pointer_41;
    uint8 *pointer_42;
    uint8 *pointer_43;
    int64 *pointer_44;
    char *operator_new_25;
    char *operator_new_26;
    uint16 *pointer_45;
    int64 *operator_new_27;
    uint128 buffer_1[5];
    uint16 buffer_2[24];
    int64 *pointer_46;
    uint64 buffer_3[2];
    uint8 *pointer_47;
    int **operator_new_29;
    uint32 *pointer_48;
    uint32 *pointer_49;

    // Never set in the original either: leftovers of the registers.
    value_15 = 0;
    value_23 = 0;
    value_430 = arg_2;
    pointer_46 = (int64 *)arg_1;
    operator_new_2 = (uint16 *)operator_new(2);
    operator_new_25 = (char *)operator_new_2;
    pointer_45 = operator_new_2 + 1;
    *operator_new_2 = 24184;
    operator_new_26 = (char *)(operator_new_2 + 1);
    reserve_byte_vector((uint64 *)&operator_new_25, (arg_3 >> 1) + 64);
    operator_new_27 = (int64 *)&operator_new_25;
    value_419 = 0;
    value_420 = 0;
    operator_new_3 = operator_new((int64)0x20000LL);
    value_1 = 0;
    wide_1 = textures_block_16bd50;
    do {
        *(uint128 *)(operator_new_3 + 4 * value_1) = wide_1;
        value_1 += 4;
    } while (value_1 != 0x8000);
    operator_new_28 = operator_new_3;
    nn = 0;
    value_426 = arg_3;
    do {
        operator_new_4 = operator_new(2240);
        memset();
        encode_png_file(operator_new_4, 60000);
        value_429 = nn;
        operator_new_29 = (int **)operator_new_4;
        if (nn < arg_3) {
            pointer_1 = (uint64 *)(operator_new_4 + 16);
            pointer_2 = *(int **)(operator_new_4 + 8);
            value_3 = value_430;
            wide_2 = 0;
            operator_new_5 = (int **)operator_new_4;
            while (1) {
                pointer_3 = *operator_new_5;
                value_4 = (char *)pointer_2 - (char *)*operator_new_5;
                value_5 = value_4 >> 2;
                if ((uint64)(value_4 >> 2) >= 0xEA60) {
                    LOW8(pointer_3) = 1;
                    value_428 = (int)pointer_3;
                    goto LABEL_48;
                }
                LOW8(value_2) = 0;
                value_428 = value_2;
                pointer_4 = (uint32 *)(value_3 + value_429);
                if (value_429 + 4 > value_426)
                    break;
                value_6 = *pointer_4;
                value_7 = (uint32)(-1640531535 * *pointer_4) >> 17;
                value_8 = *(int *)(operator_new_28 + 4 * value_7);
                if (value_8 < 0 || (value_9 = value_429 - value_8, (int64)(value_429 - value_8) >= 32769)) {
                    *(uint32 *)(operator_new_28 + 4 * value_7) = value_429;
                    value_3 = value_430;
                    goto LABEL_14;
                }
                value_10 = value_426 - value_429;
                if (value_426 == value_429) {
                    *(uint32 *)(operator_new_28 + 4 * value_7) = value_429;
                    value_3 = value_430;
                    operator_new_5 = operator_new_29;
                    goto LABEL_14;
                }
                if (value_10 >= 0x102)
                    value_10 = 258;
                value_18 = (value_10 == 0) + value_10;
                value_19 = value_430 + value_8;
                value_12 = 0;
                while (*((uint8 *)pointer_4 + value_12) == AT(uint8, value_19, value_12)) {
                    if (value_18 == ++value_12) {
                        LOW32(value_12) = value_18;
                        break;
                    }
                }
                *(uint32 *)(operator_new_28 + 4 * value_7) = value_429;
                value_3 = value_430;
                operator_new_5 = operator_new_29;
                if ((uint32)value_12 < 4)
                    goto LABEL_14;
                value_20 = ((uint32)value_12 << 16) | value_9;
                if ((uint64)pointer_2 >= *pointer_1) {
                    value_21 = *pointer_1 - (uint64)pointer_3;
                    value_22 = value_5 + 1;
                    if (value_21 >> 1 > value_22)
                        value_22 = value_21 >> 1;
                    if ((uint64)value_21 >= 0x7FFFFFFFFFFFFFFCLL)
                        value_22 = 0x3FFFFFFFFFFFFFFFLL;
                    u32_array_2 = allocate_u32_array(pointer_1, value_22);
                    operator_new_5 = operator_new_29;
                    pointer_5 = *operator_new_29;
                    pointer_7 = operator_new_29[1];
                    value_24 = u32_array_2 + value_4;
                    AT(uint32, u32_array_2, value_4) = value_20;
                    while (pointer_7 != pointer_5) {
                        value_25 = *--pointer_7;
                        *(uint32 *)(value_24 - 4) = value_25;
                        value_24 -= 4;
                    }
                    pointer_2 = (int *)(u32_array_2 + value_4 + 4);
                    *operator_new_5 = (int *)value_24;
                    operator_new_5[1] = pointer_2;
                    operator_new_5[2] = (int *)(u32_array_2 + 4 * value_23);
                    goto LABEL_24;
                }
                *pointer_2++ = value_20;
            LABEL_27:
                operator_new_5[1] = pointer_2;
                value_429 += (uint32)value_12;
                value_2 = value_429;
                if (value_429 >= value_426)
                    goto LABEL_48;
            }
            LOW8(value_6) = *(uint8 *)pointer_4;
        LABEL_14:
            value_11 = (uint8)value_6;
            if ((uint64)pointer_2 >= *pointer_1) {
                value_13 = *pointer_1 - (uint64)pointer_3;
                value_14 = value_5 + 1;
                if (value_13 >> 1 > value_14)
                    value_14 = value_13 >> 1;
                if ((uint64)value_13 >= 0x7FFFFFFFFFFFFFFCLL)
                    value_14 = 0x3FFFFFFFFFFFFFFFLL;
                u32_array = allocate_u32_array(pointer_1, value_14);
                operator_new_5 = operator_new_29;
                pointer_5 = *operator_new_29;
                pointer_6 = operator_new_29[1];
                value_16 = u32_array + value_4;
                AT(uint32, u32_array, value_4) = value_11;
                while (pointer_6 != pointer_5) {
                    value_17 = *--pointer_6;
                    *(uint32 *)(value_16 - 4) = value_17;
                    value_16 -= 4;
                }
                pointer_2 = (int *)(u32_array + value_4 + 4);
                *operator_new_5 = (int *)value_16;
                operator_new_5[1] = pointer_2;
                operator_new_5[2] = (int *)(u32_array + 4 * value_15);
                LOW32(value_12) = 1;
            LABEL_24:
                if (pointer_5) {
                    operator_delete();
                    operator_new_5 = operator_new_29;
                }
                value_3 = value_430;
                wide_2 = 0;
                goto LABEL_27;
            }
            *pointer_2++ = (uint8)value_6;
            LOW32(value_12) = 1;
            goto LABEL_27;
        }
        pointer_2 = *(int **)(operator_new_4 + 8);
        value_428 = 0;
        wide_2 = 0;
        operator_new_5 = (int **)operator_new_4;
    LABEL_48:
        pointer_8 = *operator_new_5;
        if (*operator_new_5 != pointer_2) {
            pointer_9 = operator_new_5 + 3;
            text_1 = (char *)operator_new_5 + 2028;
            do {
                value_26 = (uint32)*pointer_8;
                if (value_26 > 0xFF) {
                    value_27 = 29;
                    pointer_10 = textures_data_19e2a0;
                    do {
                        pointer_11 = pointer_10;
                        value_28 = value_27 + ~(value_27 >> 1);
                        pointer_10 = (uint16 *)((char *)pointer_10 + (value_27 & 0xFFFFFFFFFFFFFFFELL) + 2);
                        if (WORD1(value_26) < *(pointer_10 - 1)) {
                            pointer_10 = pointer_11;
                            value_28 = value_27 >> 1;
                        }
                        value_27 = value_28;
                    } while (value_28);
                    ++*((uint32 *)pointer_9 + (((((char *)pointer_10 - (char *)textures_data_19e2a0) << 31) + 0x10000000000LL) >> 32));
                    value_29 = 30;
                    pointer_12 = textures_data_19e2e0;
                    do {
                        pointer_13 = pointer_12;
                        value_30 = value_29 + ~(value_29 >> 1);
                        pointer_12 = (uint16 *)((char *)pointer_12 + (value_29 & 0xFFFFFFFFFFFFFFFELL) + 2);
                        if ((uint16)value_26 < (uint32) * (pointer_12 - 1)) {
                            pointer_12 = pointer_13;
                            value_30 = value_29 >> 1;
                        }
                        value_29 = value_30;
                    } while (value_30);
                    text_2 = &text_1[4 * (((((char *)pointer_12 - (char *)textures_data_19e2e0) << 31) - 0x100000000LL) >> 32)];
                    operator_new_5 = operator_new_29;
                } else {
                    text_2 = (char *)pointer_9 + 4 * value_26;
                }
                ++*(uint32 *)text_2;
                ++pointer_8;
            } while (pointer_8 != pointer_2);
        }
        pointer_48 = (uint32 *)(operator_new_5 + 3);
        *((uint32 *)operator_new_5 + 262) = 1;
        wide_15 = wide_2;
        *(uint64 *)&buffer_1[0] = 0;
        value_31 = 0;
        value_32 = 0;
        value_33 = 0;
        for (i = 0; i != 286; ++i) {
            *((uint8 *)operator_new_5 + i + 1168) = 0;
            value_34 = *((uint32 *)operator_new_5 + i + 6);
            if (*((uint32 *)operator_new_5 + i + 6)) {
                value_35 = (value_32 - value_31) >> 4;
                value_36 = *((uint64 *)&wide_15 + 1);
                if (*((uint64 *)&wide_15 + 1) >= *(uint64 *)&buffer_1[0]) {
                    value_38 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                    if ((uint64)(value_38 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_787;
                    pointer_47 = (uint8 *)value_33;
                    pointer_49 = (uint32 *)value_31;
                    value_39 = (int64)(*(uint64 *)&buffer_1[0] - wide_15) >> 3;
                    if (value_39 <= value_38 + 1)
                        value_39 = value_38 + 1;
                    if (*(uint64 *)&buffer_1[0] - (uint64)wide_15 >= 0x7FFFFFFFFFFFFFF0uLL)
                        value_39 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_39) {
                        vector = allocate_vector_of_16(buffer_1, value_39);
                    } else {
                        vector = 0;
                        value_40 = 0;
                    }
                    value_41 = 16 * value_38;
                    value_42 = vector + value_41;
                    AT(uint64, vector, value_41) = value_34;
                    *(uint32 *)(vector + value_41 + 8) = value_35;
                    value_43 = *((uint64 *)&wide_15 + 1);
                    value_44 = wide_15;
                    if (*((uint64 *)&wide_15 + 1) != (uint64)wide_15) {
                        do {
                            *(uint32 *)(value_42 - 8) = *(uint32 *)(value_43 - 8);
                            *(uint64 *)(value_42 - 16) = *(uint64 *)(value_43 - 16);
                            value_42 -= 16;
                            value_43 -= 16;
                        } while (value_43 != value_44);
                        value_43 = wide_15;
                    }
                    value_37 = vector + value_41 + 16;
                    *(uint64 *)&wide_15 = value_42;
                    *((uint64 *)&wide_15 + 1) = value_37;
                    *(uint64 *)&buffer_1[0] = vector + 16 * value_40;
                    if (value_43)
                        operator_delete();
                    wide_2 = 0;
                    operator_new_5 = operator_new_29;
                    value_31 = (int64)pointer_49;
                    value_33 = (uint64)pointer_47;
                } else {
                    **((uint64 **)&wide_15 + 1) = value_34;
                    AT(uint32, value_36, 8) = value_35;
                    value_37 = value_36 + 16;
                }
                *((uint64 *)&wide_15 + 1) = value_37;
                value_45 = pointer_48[i];
                if (value_32 >= value_33) {
                    value_46 = (int64)(value_32 - value_31) >> 4;
                    if ((uint64)(value_46 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_788;
                    value_47 = value_33 - value_31;
                    value_48 = value_47 >> 3;
                    if (value_47 >> 3 <= (uint64)(value_46 + 1))
                        value_48 = value_46 + 1;
                    value_49 = (uint64)value_47 < 0x7FFFFFFFFFFFFFF0LL;
                    value_50 = value_48;
                    if (!value_49)
                        value_50 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_50) {
                        if (value_50 > 0xFFFFFFFFFFFFFFFLL)
                            goto LABEL_786;
                        pointer_49 = (uint32 *)value_31;
                        value_51 = value_50;
                        operator_new_6 = operator_new(16 * value_50);
                        value_50 = value_51;
                        value_31 = (int64)pointer_49;
                        operator_new_5 = operator_new_29;
                        wide_2 = 0;
                    } else {
                        operator_new_6 = 0;
                    }
                    value_52 = 16 * value_46;
                    value_53 = operator_new_6 + value_52;
                    AT(uint64, operator_new_6, value_52) = value_45;
                    *(uint32 *)(operator_new_6 + value_52 + 8) = -1;
                    *(uint32 *)(operator_new_6 + value_52 + 12) = i;
                    if (value_32 == value_31) {
                        value_54 = value_32;
                    } else {
                        do {
                            wide_3 = *(uint128 *)(value_32 - 16);
                            value_32 -= 16LL;
                            *(uint128 *)(value_53 - 16) = wide_3;
                            value_53 -= 16;
                        } while (value_32 != value_31);
                        value_54 = value_31;
                    }
                    value_31 = value_53;
                    value_33 = operator_new_6 + 16 * value_50;
                    value_32 = operator_new_6 + value_52 + 16;
                    if (value_54) {
                        value_55 = value_33;
                        operator_delete();
                        value_33 = value_55;
                        operator_new_5 = operator_new_29;
                        wide_2 = 0;
                    }
                } else {
                    *(uint64 *)value_32 = value_45;
                    AT(uint32, value_32, 8) = -1;
                    AT(uint32, value_32, 12) = i;
                    value_32 += 16LL;
                }
            }
        }
        value_56 = *((uint64 *)&wide_15 + 1);
        value_57 = wide_15;
        if ((uint64)wide_15 != *((uint64 *)&wide_15 + 1)) {
            pointer_49 = (uint32 *)value_31;
            if (*((uint64 *)&wide_15 + 1) - (uint64)wide_15 == 16) {
                *((uint8 *)operator_new_5 + AT(int, value_31, 12) + 1168) = 1;
                build_literal_huffman_codes(pointer_48);
            LABEL_237:
                operator_new_5 = operator_new_29;
                goto LABEL_238;
            }
            pointer_47 = (uint8 *)value_33;
            value_58 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
            if (value_58 < 2) {
            LABEL_132:
                if ((uint64)value_58 >= 2) {
                    do {
                        if (value_58 >= 2) {
                            value_76 = *(uint64 *)value_57;
                            value_77 = AT(uint32, value_57, 8);
                            value_78 = value_57;
                            value_79 = 0;
                            do {
                                value_80 = value_78;
                                value_81 = 16 * (value_79 + 1);
                                value_78 += value_81;
                                value_82 = 2 * value_79 + 1;
                                value_79 = 2 * value_79 + 2;
                                if (value_79 < value_58 &&
                                    ((value_83 = AT(uint64, value_78, 16), value_83 < *(uint64 *)value_78) ||
                                     value_83 <= *(uint64 *)value_78 && AT(uint32, value_78, 24) < *(uint32 *)(value_80 + value_81 + 8))) {
                                    value_78 += 16;
                                } else {
                                    value_79 = value_82;
                                }
                                *(uint64 *)value_80 = *(uint64 *)value_78;
                                AT(uint32, value_80, 8) = AT(uint32, value_78, 8);
                            } while (value_79 <= (int64)((uint64)(value_58 - 2) >> 1));
                            if (value_78 == value_56 - 16) {
                                *(uint64 *)value_78 = value_76;
                                AT(uint32, value_78, 8) = value_77;
                            } else {
                                *(uint64 *)value_78 = *(uint64 *)(value_56 - 16);
                                AT(uint32, value_78, 8) = *(uint32 *)(value_56 - 8);
                                *(uint64 *)(value_56 - 16) = value_76;
                                *(uint32 *)(value_56 - 8) = value_77;
                                push_heap_of_nodes(value_57, value_78 + 16, (value_78 + 16 - value_57) >> 4);
                                value_56 = *((uint64 *)&wide_15 + 1);
                                value_57 = wide_15;
                            }
                        }
                        value_84 = value_56 - 16;
                        value_85 = *(uint32 *)(value_56 - 8);
                        *((uint64 *)&wide_15 + 1) = value_56 - 16;
                        value_86 = (value_56 - 16 - value_57) >> 4;
                        if (value_86 < 2) {
                            value_94 = (uint64)pointer_47;
                        } else {
                            LOW32(value_433) = value_85;
                            value_87 = *(uint64 *)value_57;
                            value_432 = AT(uint32, value_57, 8);
                            value_88 = value_57;
                            value_89 = 0;
                            do {
                                value_90 = value_88;
                                value_91 = 16 * (value_89 + 1);
                                value_88 += value_91;
                                value_92 = 2 * value_89 + 1;
                                value_89 = 2 * value_89 + 2;
                                if (value_89 < value_86 &&
                                    ((value_93 = AT(uint64, value_88, 16), value_93 < *(uint64 *)value_88) ||
                                     value_93 <= *(uint64 *)value_88 && AT(uint32, value_88, 24) < *(uint32 *)(value_90 + value_91 + 8))) {
                                    value_88 += 16;
                                } else {
                                    value_89 = value_92;
                                }
                                *(uint64 *)value_90 = *(uint64 *)value_88;
                                AT(uint32, value_90, 8) = AT(uint32, value_88, 8);
                            } while (value_89 <= (int64)((uint64)(value_86 - 2) >> 1));
                            if (value_88 == value_56 - 32) {
                                *(uint64 *)value_88 = value_87;
                                AT(uint32, value_88, 8) = value_432;
                            } else {
                                *(uint64 *)value_88 = *(uint64 *)(value_56 - 32);
                                AT(uint32, value_88, 8) = *(uint32 *)(value_56 - 24);
                                *(uint64 *)(value_56 - 32) = value_87;
                                *(uint32 *)(value_56 - 24) = value_432;
                                push_heap_of_nodes(value_57, value_88 + 16, (value_88 + 16 - value_57) >> 4);
                                value_84 = *((uint64 *)&wide_15 + 1);
                            }
                            value_94 = (uint64)pointer_47;
                            value_85 = value_433;
                        }
                        value_95 = *(int *)(value_84 - 8);
                        *((uint64 *)&wide_15 + 1) = value_84 - 16;
                        pointer_14 = pointer_49;
                        value_96 = *(uint64 *)&pointer_49[4 * value_85] + *(uint64 *)&pointer_49[4 * value_95];
                        if (value_32 >= value_94) {
                            value_97 = (int64)(value_32 - (uint64)pointer_49) >> 4;
                            if ((uint64)(value_97 + 1) > 0xFFFFFFFFFFFFFFFLL)
                                goto LABEL_788;
                            value_98 = value_94 - (uint64)pointer_49;
                            value_99 = value_98 >> 3;
                            if (value_98 >> 3 <= (uint64)(value_97 + 1))
                                value_99 = value_97 + 1;
                            value_49 = (uint64)value_98 < 0x7FFFFFFFFFFFFFF0LL;
                            value_100 = value_99;
                            if (!value_49)
                                value_100 = 0xFFFFFFFFFFFFFFFLL;
                            if (value_100) {
                                if (value_100 > 0xFFFFFFFFFFFFFFFLL)
                                    goto LABEL_786;
                                value_101 = value_85;
                                pointer_47 = (uint8 *)value_100;
                                operator_new_7 = operator_new(16 * value_100);
                                value_100 = (uint64)pointer_47;
                                pointer_14 = pointer_49;
                                value_85 = value_101;
                            } else {
                                operator_new_7 = 0;
                            }
                            value_102 = operator_new_7 + 16 * value_97;
                            value_94 = operator_new_7 + 16 * value_100;
                            value_103 = value_102 + 16;
                            *(uint64 *)value_102 = value_96;
                            AT(uint32, value_102, 8) = value_85;
                            AT(uint32, value_102, 12) = value_95;
                            if ((uint32 *)value_32 == pointer_14)
                                goto LABEL_173;
                            do {
                                wide_4 = *(uint128 *)(value_32 - 16);
                                value_32 -= 16LL;
                                *(uint128 *)(value_102 - 16) = wide_4;
                                value_102 -= 16;
                            } while ((uint32 *)value_32 != pointer_14);
                            if (pointer_14) {
                            LABEL_173:
                                value_104 = value_94;
                                operator_delete();
                                value_94 = value_104;
                            }
                            pointer_14 = (uint32 *)value_102;
                            value_32 = value_103;
                        } else {
                            *(uint64 *)value_32 = value_96;
                            AT(uint32, value_32, 8) = value_85;
                            AT(uint32, value_32, 12) = value_95;
                            value_32 += 16LL;
                        }
                        value_105 = ((value_32 - (uint64)pointer_14) >> 4) - 1;
                        value_106 = *(uint64 *)(value_32 - 16);
                        value_107 = *((uint64 *)&wide_15 + 1);
                        pointer_49 = pointer_14;
                        pointer_47 = (uint8 *)value_94;
                        if (*((uint64 *)&wide_15 + 1) >= *(uint64 *)&buffer_1[0]) {
                            value_109 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                            if ((uint64)(value_109 + 1) > 0xFFFFFFFFFFFFFFFLL)
                                goto LABEL_787;
                            value_110 = (int64)(*(uint64 *)&buffer_1[0] - wide_15) >> 3;
                            if (value_110 <= value_109 + 1)
                                value_110 = value_109 + 1;
                            if (*(uint64 *)&buffer_1[0] - (uint64)wide_15 >= 0x7FFFFFFFFFFFFFF0uLL)
                                value_110 = 0xFFFFFFFFFFFFFFFLL;
                            if (value_110) {
                                vector_2 = allocate_vector_of_16(buffer_1, value_110);
                            } else {
                                vector_2 = 0;
                                value_111 = 0;
                            }
                            value_112 = 16 * value_109;
                            value_113 = vector_2 + value_112;
                            AT(uint64, vector_2, value_112) = value_106;
                            *(uint32 *)(vector_2 + value_112 + 8) = value_105;
                            value_114 = *((uint64 *)&wide_15 + 1);
                            value_115 = wide_15;
                            if (*((uint64 *)&wide_15 + 1) != (uint64)wide_15) {
                                do {
                                    *(uint32 *)(value_113 - 8) = *(uint32 *)(value_114 - 8);
                                    *(uint64 *)(value_113 - 16) = *(uint64 *)(value_114 - 16);
                                    value_113 -= 16;
                                    value_114 -= 16;
                                } while (value_114 != value_115);
                                value_114 = wide_15;
                            }
                            value_108 = vector_2 + value_112 + 16;
                            *(uint64 *)&wide_15 = value_113;
                            *((uint64 *)&wide_15 + 1) = value_108;
                            *(uint64 *)&buffer_1[0] = vector_2 + 16 * value_111;
                            if (value_114)
                                operator_delete();
                        } else {
                            **((uint64 **)&wide_15 + 1) = value_106;
                            AT(uint32, value_107, 8) = value_105;
                            value_108 = value_107 + 16;
                        }
                        *((uint64 *)&wide_15 + 1) = value_108;
                        push_heap_of_nodes(wide_15, value_108, (value_108 - (int64)wide_15) >> 4);
                        value_56 = *((uint64 *)&wide_15 + 1);
                        value_57 = wide_15;
                        value_58 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                        wide_2 = 0;
                    } while ((uint64)value_58 > 1);
                }
                wide_18 = wide_2;
                value_431 = 0;
                if ((uint32 *)value_32 == pointer_49) {
                    operator_new_8 = operator_new(64);
                    wide_5 = 0;
                    *(uint128 *)operator_new_8 = 0;
                    AT(uint128, operator_new_8, 16) = 0;
                    AT(uint128, operator_new_8, 32) = 0;
                    AT(uint128, operator_new_8, 48) = 0;
                } else {
                    value_116 = (int64)(value_32 - (uint64)pointer_49) >> 4;
                    initialize_byte_vector((int64 *)&wide_18, value_116);
                    value_117 = *((uint64 *)&wide_18 + 1) + value_116;
                    memset();
                    *((uint64 *)&wide_18 + 1) = value_117;
                    operator_new_8 = operator_new(64);
                    wide_5 = 0;
                    *(uint128 *)operator_new_8 = 0;
                    AT(uint128, operator_new_8, 16) = 0;
                    AT(uint128, operator_new_8, 32) = 0;
                    AT(uint128, operator_new_8, 48) = 0;
                    pointer_15 = (int *)(value_32 - 8);
                    do {
                        value_118 = *(uint8 *)(wide_18 + value_116 - 1);
                        if (*pointer_15 < 0) {
                            if (value_118 >= 0xFu)
                                value_118 = 15;
                            ++*(uint32 *)(operator_new_8 + 4LL * value_118);
                        } else {
                            value_119 = value_118 + 1;
                            *(uint8 *)(wide_18 + pointer_15[1]) = value_119;
                            *(uint8 *)(wide_18 + *pointer_15) = value_119;
                        }
                        --value_116;
                        pointer_15 -= 4;
                    } while (value_116);
                }
                value_120 = 1;
                value_121 = 0;
                do {
                    value_121 += (int64) * (int *)(operator_new_8 + 4 * value_120) << ((uint8)value_120 ^ 0xFu);
                    ++value_120;
                } while (value_120 != 16);
                if (value_121 >= 0x8001) {
                    do {
                        --AT(uint32, operator_new_8, 60);
                        pointer_16 = (uint32 *)(operator_new_8 + 64);
                        do {
                            value_122 = *(pointer_16 - 2);
                            --pointer_16;
                        } while (!value_122);
                        *(pointer_16 - 1) = value_122 - 1;
                        *pointer_16 += 2;
                        --value_121;
                    } while (value_121 > 0x8000);
                }
                wide_17 = wide_5;
                buffer_3[0] = 0;
                text_3 = 0;
                for (j = 0; j != 286; ++j) {
                    value_123 = pointer_48[j];
                    if (pointer_48[j]) {
                        if ((uint64)text_3 >= buffer_3[0]) {
                            value_124 = (int64)&text_3[-wide_17] >> 3;
                            if ((uint64)(value_124 + 1) > 0x1FFFFFFFFFFFFFFFLL)
                                goto LABEL_792;
                            value_125 = (int64)(buffer_3[0] - wide_17) >> 2;
                            if (value_125 <= value_124 + 1)
                                value_125 = value_124 + 1;
                            if (buffer_3[0] - (uint64)wide_17 >= 0x7FFFFFFFFFFFFFF8uLL)
                                value_125 = 0x1FFFFFFFFFFFFFFFLL;
                            if (value_125) {
                                vector_3 = allocate_vector_of_8(buffer_3, value_125);
                            } else {
                                vector_3 = 0;
                                value_126 = 0;
                            }
                            pointer_17 = (int64 *)(vector_3 + 8 * value_124);
                            *pointer_17 = value_123 | (j << 32);
                            value_127 = *((uint64 *)&wide_17 + 1);
                            value_128 = wide_17;
                            if (*((uint64 *)&wide_17 + 1) != (uint64)wide_17) {
                                do {
                                    value_129 = *(uint64 *)(value_127 - 8);
                                    value_127 -= 8;
                                    *--pointer_17 = value_129;
                                } while (value_127 != value_128);
                                value_127 = wide_17;
                            }
                            text_3 = (char *)(vector_3 + 8 * value_124 + 8);
                            *(uint64 *)&wide_17 = pointer_17;
                            *((uint64 *)&wide_17 + 1) = text_3;
                            buffer_3[0] = vector_3 + 8 * value_126;
                            if (value_127)
                                operator_delete();
                        } else {
                            *(uint64 *)text_3 = value_123 | (j << 32);
                            text_3 += 8;
                        }
                        *((uint64 *)&wide_17 + 1) = text_3;
                    }
                }
                _BitScanReverse64(&value_130, (int64)&text_3[-wide_17] >> 3);
                value_131 = (2 * ((uint32)value_130 ^ 0x3F)) ^ 0x7ELL;
                if (text_3 == (char *)wide_17)
                    value_131 = 0;
                sort_pairs_introsort((char *)wide_17, text_3, &wide_16, value_131, 1);
                value_132 = 15;
                value_133 = wide_17;
                value_134 = 0;
                operator_new_9 = operator_new_29;
                do {
                    value_135 = *(uint32 *)(operator_new_8 + 4 * value_132);
                    if (value_135 > 0) {
                        do {
                            value_136 = *(int *)(value_133 + 8 * value_134++ + 4);
                            *((uint8 *)operator_new_9 + value_136 + 1168) = value_132;
                            --value_135;
                        } while (value_135);
                    }
                    value_72 = value_132-- <= 1;
                } while (!value_72);
                build_literal_huffman_codes(pointer_48);
                if (value_133) {
                    *((uint64 *)&wide_17 + 1) = value_133;
                    operator_delete();
                }
                operator_delete();
                if ((uint64)wide_18) {
                    *((uint64 *)&wide_18 + 1) = wide_18;
                    operator_delete();
                }
                value_57 = wide_15;
                goto LABEL_237;
            }
            value_59 = (uint64)(value_58 - 2) >> 1;
            value_60 = value_59;
            while (1) {
                if (value_59 >= (uint64)value_60) {
                    value_61 = (2 * value_60) & 0x1FFFFFFFFFFFFFFELL;
                    value_62 = value_61 + 1;
                    value_63 = 16 * (value_61 + 1);
                    value_64 = value_57 + value_63;
                    value_65 = value_61 + 2;
                    if (value_65 < value_58 &&
                        ((value_66 = AT(uint64, value_64, 16), value_66 < *(uint64 *)value_64) ||
                         value_66 <= *(uint64 *)value_64 && AT(uint32, value_64, 24) < *(uint32 *)(value_57 + value_63 + 8)))
                        value_64 += 16;
                    else
                        value_65 = value_62;
                    value_67 = value_57 + 16 * value_60;
                    value_68 = *(uint64 *)value_67;
                    value_69 = *(uint64 *)value_64;
                    if (*(uint64 *)value_67 >= *(uint64 *)value_64) {
                        if (*(uint64 *)value_67 > *(uint64 *)value_64) {
                            LOW32(value_433) = AT(uint32, value_67, 8);
                            value_70 = AT(uint32, value_64, 8);
                        LABEL_115:
                            *(uint64 *)value_67 = value_69;
                            AT(uint32, value_67, 8) = value_70;
                            if (value_59 >= value_65) {
                                while (1) {
                                    value_73 = 2 * value_65 + 1;
                                    value_71 = value_57 + 16 * value_73;
                                    value_65 = 2 * value_65 + 2;
                                    if (value_65 < value_58 && ((value_74 = AT(uint64, value_71, 16), value_74 < *(uint64 *)value_71) ||
                                                                value_74 <= *(uint64 *)value_71 &&
                                                                    AT(uint32, value_71, 24) < *(uint32 *)(value_57 + 16 * value_73 + 8))) {
                                        value_71 += 16;
                                    } else {
                                        value_65 = value_73;
                                    }
                                    if (value_68 < *(uint64 *)value_71)
                                        break;
                                    if (value_68 <= *(uint64 *)value_71) {
                                        value_75 = AT(uint32, value_71, 8);
                                        if ((int)value_433 < value_75)
                                            break;
                                    } else {
                                        value_75 = AT(uint32, value_71, 8);
                                    }
                                    *(uint64 *)value_64 = *(uint64 *)value_71;
                                    AT(uint32, value_64, 8) = value_75;
                                    value_64 = value_71;
                                    if (value_59 < value_65)
                                        goto LABEL_117;
                                }
                            }
                            value_71 = value_64;
                        LABEL_117:
                            *(uint64 *)value_71 = value_68;
                            AT(uint32, value_71, 8) = value_433;
                            goto LABEL_118;
                        }
                        value_70 = AT(uint32, value_64, 8);
                        LOW32(value_433) = *(uint32 *)(value_57 + 16 * value_60 + 8);
                        if ((int)value_433 >= value_70)
                            goto LABEL_115;
                    }
                }
            LABEL_118:
                value_72 = value_60-- <= 0;
                if (value_72)
                    goto LABEL_132;
            }
        }
        pointer_49 = (uint32 *)value_31;
    LABEL_238:
        if (value_57) {
            *((uint64 *)&wide_15 + 1) = value_57;
            operator_delete();
            operator_new_5 = operator_new_29;
        }
        if (pointer_49) {
            operator_delete();
            operator_new_5 = operator_new_29;
        }
        pointer_48 = (uint32 *)operator_new_5 + 507;
        wide_6 = 0;
        wide_15 = 0;
        *(uint64 *)&buffer_1[0] = 0;
        value_137 = 0;
        value_138 = 0;
        value_139 = 0;
        for (k = 0; k != 30; ++k) {
            *((uint8 *)operator_new_5 + k + 2148) = 0;
            value_140 = *((uint32 *)operator_new_5 + k + 507);
            if (*((uint32 *)operator_new_5 + k + 507)) {
                value_141 = (value_138 - value_137) >> 4;
                value_142 = *((uint64 *)&wide_15 + 1);
                if (*((uint64 *)&wide_15 + 1) >= *(uint64 *)&buffer_1[0]) {
                    value_144 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                    if ((uint64)(value_144 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_787;
                    pointer_47 = (uint8 *)value_139;
                    pointer_49 = (uint32 *)value_137;
                    value_145 = (int64)(*(uint64 *)&buffer_1[0] - wide_15) >> 3;
                    if (value_145 <= value_144 + 1)
                        value_145 = value_144 + 1;
                    if (*(uint64 *)&buffer_1[0] - (uint64)wide_15 >= 0x7FFFFFFFFFFFFFF0uLL)
                        value_145 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_145) {
                        vector_4 = allocate_vector_of_16(buffer_1, value_145);
                    } else {
                        vector_4 = 0;
                        value_146 = 0;
                    }
                    value_147 = 16 * value_144;
                    value_148 = vector_4 + value_147;
                    AT(uint64, vector_4, value_147) = value_140;
                    *(uint32 *)(vector_4 + value_147 + 8) = value_141;
                    value_149 = *((uint64 *)&wide_15 + 1);
                    value_150 = wide_15;
                    if (*((uint64 *)&wide_15 + 1) != (uint64)wide_15) {
                        do {
                            *(uint32 *)(value_148 - 8) = *(uint32 *)(value_149 - 8);
                            *(uint64 *)(value_148 - 16) = *(uint64 *)(value_149 - 16);
                            value_148 -= 16;
                            value_149 -= 16;
                        } while (value_149 != value_150);
                        value_149 = wide_15;
                    }
                    value_143 = vector_4 + value_147 + 16;
                    *(uint64 *)&wide_15 = value_148;
                    *((uint64 *)&wide_15 + 1) = value_143;
                    *(uint64 *)&buffer_1[0] = vector_4 + 16 * value_146;
                    if (value_149)
                        operator_delete();
                    wide_6 = 0;
                    operator_new_5 = operator_new_29;
                    value_137 = (int64)pointer_49;
                    value_139 = (uint64)pointer_47;
                } else {
                    **((uint64 **)&wide_15 + 1) = value_140;
                    AT(uint32, value_142, 8) = value_141;
                    value_143 = value_142 + 16;
                }
                *((uint64 *)&wide_15 + 1) = value_143;
                value_151 = pointer_48[k];
                if (value_138 >= value_139) {
                    value_152 = (int64)(value_138 - value_137) >> 4;
                    if ((uint64)(value_152 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_789;
                    value_153 = value_139 - value_137;
                    value_154 = value_153 >> 3;
                    if (value_153 >> 3 <= (uint64)(value_152 + 1))
                        value_154 = value_152 + 1;
                    value_49 = (uint64)value_153 < 0x7FFFFFFFFFFFFFF0LL;
                    value_155 = value_154;
                    if (!value_49)
                        value_155 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_155) {
                        if (value_155 > 0xFFFFFFFFFFFFFFFLL)
                            goto LABEL_786;
                        pointer_49 = (uint32 *)value_137;
                        value_156 = value_155;
                        operator_new_10 = operator_new(16 * value_155);
                        value_155 = value_156;
                        value_137 = (int64)pointer_49;
                        operator_new_5 = operator_new_29;
                        wide_6 = 0;
                    } else {
                        operator_new_10 = 0;
                    }
                    value_157 = 16 * value_152;
                    value_158 = operator_new_10 + value_157;
                    AT(uint64, operator_new_10, value_157) = value_151;
                    *(uint32 *)(operator_new_10 + value_157 + 8) = -1;
                    *(uint32 *)(operator_new_10 + value_157 + 12) = k;
                    if (value_138 == value_137) {
                        value_159 = value_138;
                    } else {
                        do {
                            wide_7 = *(uint128 *)(value_138 - 16);
                            value_138 -= 16LL;
                            *(uint128 *)(value_158 - 16) = wide_7;
                            value_158 -= 16;
                        } while (value_138 != value_137);
                        value_159 = value_137;
                    }
                    value_137 = value_158;
                    value_139 = operator_new_10 + 16 * value_155;
                    value_138 = operator_new_10 + value_157 + 16;
                    if (value_159) {
                        value_160 = value_139;
                        operator_delete();
                        value_139 = value_160;
                        operator_new_5 = operator_new_29;
                        wide_6 = 0;
                    }
                } else {
                    *(uint64 *)value_138 = value_151;
                    AT(uint32, value_138, 8) = -1;
                    AT(uint32, value_138, 12) = k;
                    value_138 += 16LL;
                }
            }
        }
        value_161 = *((uint64 *)&wide_15 + 1);
        value_162 = wide_15;
        if ((uint64)wide_15 == *((uint64 *)&wide_15 + 1)) {
            pointer_49 = (uint32 *)value_137;
            goto LABEL_417;
        }
        pointer_49 = (uint32 *)value_137;
        if (*((uint64 *)&wide_15 + 1) - (uint64)wide_15 == 16) {
            *((uint8 *)operator_new_5 + AT(int, value_137, 12) + 2148) = 1;
            build_distance_huffman_codes(pointer_48);
            goto LABEL_417;
        }
        pointer_47 = (uint8 *)value_139;
        value_163 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
        if (value_163 >= 2) {
            value_164 = (uint64)(value_163 - 2) >> 1;
            value_165 = value_164;
            do {
                if (value_164 >= (uint64)value_165) {
                    value_166 = (2 * value_165) & 0x1FFFFFFFFFFFFFFELL;
                    value_167 = value_166 + 1;
                    value_168 = 16 * (value_166 + 1);
                    value_169 = value_162 + value_168;
                    value_170 = value_166 + 2;
                    if (value_170 < value_163 &&
                        ((value_171 = AT(uint64, value_169, 16), value_171 < *(uint64 *)value_169) ||
                         value_171 <= *(uint64 *)value_169 && AT(uint32, value_169, 24) < *(uint32 *)(value_162 + value_168 + 8))) {
                        value_169 += 16;
                    } else {
                        value_170 = value_167;
                    }
                    value_172 = value_162 + 16 * value_165;
                    value_173 = *(uint64 *)value_172;
                    value_174 = *(uint64 *)value_169;
                    if (*(uint64 *)value_172 >= *(uint64 *)value_169) {
                        if (*(uint64 *)value_172 > *(uint64 *)value_169) {
                            LOW32(value_433) = AT(uint32, value_172, 8);
                            value_175 = AT(uint32, value_169, 8);
                        LABEL_295:
                            *(uint64 *)value_172 = value_174;
                            AT(uint32, value_172, 8) = value_175;
                            if (value_164 >= value_170) {
                                while (1) {
                                    value_177 = 2 * value_170 + 1;
                                    value_176 = value_162 + 16 * value_177;
                                    value_170 = 2 * value_170 + 2;
                                    if (value_170 < value_163 &&
                                        ((value_178 = AT(uint64, value_176, 16), value_178 < *(uint64 *)value_176) ||
                                         value_178 <= *(uint64 *)value_176 &&
                                             AT(uint32, value_176, 24) < *(uint32 *)(value_162 + 16 * value_177 + 8))) {
                                        value_176 += 16;
                                    } else {
                                        value_170 = value_177;
                                    }
                                    if (value_173 < *(uint64 *)value_176)
                                        break;
                                    if (value_173 <= *(uint64 *)value_176) {
                                        value_179 = AT(uint32, value_176, 8);
                                        if ((int)value_433 < value_179)
                                            break;
                                    } else {
                                        value_179 = AT(uint32, value_176, 8);
                                    }
                                    *(uint64 *)value_169 = *(uint64 *)value_176;
                                    AT(uint32, value_169, 8) = value_179;
                                    value_169 = value_176;
                                    if (value_164 < value_170)
                                        goto LABEL_297;
                                }
                            }
                            value_176 = value_169;
                        LABEL_297:
                            *(uint64 *)value_176 = value_173;
                            AT(uint32, value_176, 8) = value_433;
                            goto LABEL_298;
                        }
                        value_175 = AT(uint32, value_169, 8);
                        LOW32(value_433) = *(uint32 *)(value_162 + 16 * value_165 + 8);
                        if ((int)value_433 >= value_175)
                            goto LABEL_295;
                    }
                }
            LABEL_298:
                value_72 = value_165-- <= 0;
            } while (!value_72);
        }
        if ((uint64)value_163 >= 2) {
            do {
                if (value_163 >= 2) {
                    value_180 = *(uint64 *)value_162;
                    value_181 = AT(uint32, value_162, 8);
                    value_182 = value_162;
                    value_183 = 0;
                    do {
                        value_184 = value_182;
                        value_185 = 16 * (value_183 + 1);
                        value_182 += value_185;
                        value_186 = 2 * value_183 + 1;
                        value_183 = 2 * value_183 + 2;
                        if (value_183 < value_163 &&
                            ((value_187 = AT(uint64, value_182, 16), value_187 < *(uint64 *)value_182) ||
                             value_187 <= *(uint64 *)value_182 && AT(uint32, value_182, 24) < *(uint32 *)(value_184 + value_185 + 8))) {
                            value_182 += 16;
                        } else {
                            value_183 = value_186;
                        }
                        *(uint64 *)value_184 = *(uint64 *)value_182;
                        AT(uint32, value_184, 8) = AT(uint32, value_182, 8);
                    } while (value_183 <= (int64)((uint64)(value_163 - 2) >> 1));
                    if (value_182 == value_161 - 16) {
                        *(uint64 *)value_182 = value_180;
                        AT(uint32, value_182, 8) = value_181;
                    } else {
                        *(uint64 *)value_182 = *(uint64 *)(value_161 - 16);
                        AT(uint32, value_182, 8) = *(uint32 *)(value_161 - 8);
                        *(uint64 *)(value_161 - 16) = value_180;
                        *(uint32 *)(value_161 - 8) = value_181;
                        push_heap_distance_nodes(value_162, value_182 + 16, (value_182 + 16 - value_162) >> 4);
                        value_161 = *((uint64 *)&wide_15 + 1);
                        value_162 = wide_15;
                    }
                }
                value_188 = value_161 - 16;
                value_189 = *(uint32 *)(value_161 - 8);
                *((uint64 *)&wide_15 + 1) = value_161 - 16;
                value_190 = (value_161 - 16 - value_162) >> 4;
                if (value_190 < 2) {
                    value_198 = (uint64)pointer_47;
                } else {
                    LOW32(value_433) = value_189;
                    value_191 = *(uint64 *)value_162;
                    value_432 = AT(uint32, value_162, 8);
                    value_192 = value_162;
                    value_193 = 0;
                    do {
                        value_194 = value_192;
                        value_195 = 16 * (value_193 + 1);
                        value_192 += value_195;
                        value_196 = 2 * value_193 + 1;
                        value_193 = 2 * value_193 + 2;
                        if (value_193 < value_190 &&
                            ((value_197 = AT(uint64, value_192, 16), value_197 < *(uint64 *)value_192) ||
                             value_197 <= *(uint64 *)value_192 && AT(uint32, value_192, 24) < *(uint32 *)(value_194 + value_195 + 8))) {
                            value_192 += 16;
                        } else {
                            value_193 = value_196;
                        }
                        *(uint64 *)value_194 = *(uint64 *)value_192;
                        AT(uint32, value_194, 8) = AT(uint32, value_192, 8);
                    } while (value_193 <= (int64)((uint64)(value_190 - 2) >> 1));
                    if (value_192 == value_161 - 32) {
                        *(uint64 *)value_192 = value_191;
                        AT(uint32, value_192, 8) = value_432;
                    } else {
                        *(uint64 *)value_192 = *(uint64 *)(value_161 - 32);
                        AT(uint32, value_192, 8) = *(uint32 *)(value_161 - 24);
                        *(uint64 *)(value_161 - 32) = value_191;
                        *(uint32 *)(value_161 - 24) = value_432;
                        push_heap_distance_nodes(value_162, value_192 + 16, (value_192 + 16 - value_162) >> 4);
                        value_188 = *((uint64 *)&wide_15 + 1);
                    }
                    value_198 = (uint64)pointer_47;
                    value_189 = value_433;
                }
                value_199 = *(int *)(value_188 - 8);
                *((uint64 *)&wide_15 + 1) = value_188 - 16;
                pointer_18 = pointer_49;
                value_200 = *(uint64 *)&pointer_49[4 * value_189] + *(uint64 *)&pointer_49[4 * value_199];
                if (value_138 >= value_198) {
                    value_201 = (int64)(value_138 - (uint64)pointer_49) >> 4;
                    if ((uint64)(value_201 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_789;
                    value_202 = value_198 - (uint64)pointer_49;
                    value_203 = value_202 >> 3;
                    if (value_202 >> 3 <= (uint64)(value_201 + 1))
                        value_203 = value_201 + 1;
                    value_49 = (uint64)value_202 < 0x7FFFFFFFFFFFFFF0LL;
                    value_204 = value_203;
                    if (!value_49)
                        value_204 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_204) {
                        if (value_204 > 0xFFFFFFFFFFFFFFFLL)
                            goto LABEL_786;
                        value_205 = value_189;
                        pointer_47 = (uint8 *)value_204;
                        operator_new_11 = operator_new(16 * value_204);
                        value_204 = (uint64)pointer_47;
                        pointer_18 = pointer_49;
                        value_189 = value_205;
                    } else {
                        operator_new_11 = 0;
                    }
                    value_206 = operator_new_11 + 16 * value_201;
                    value_198 = operator_new_11 + 16 * value_204;
                    value_207 = value_206 + 16;
                    *(uint64 *)value_206 = value_200;
                    AT(uint32, value_206, 8) = value_189;
                    AT(uint32, value_206, 12) = value_199;
                    if ((uint32 *)value_138 == pointer_18)
                        goto LABEL_353;
                    do {
                        wide_8 = *(uint128 *)(value_138 - 16);
                        value_138 -= 16LL;
                        *(uint128 *)(value_206 - 16) = wide_8;
                        value_206 -= 16;
                    } while ((uint32 *)value_138 != pointer_18);
                    if (pointer_18) {
                    LABEL_353:
                        value_208 = value_198;
                        operator_delete();
                        value_198 = value_208;
                    }
                    pointer_18 = (uint32 *)value_206;
                    value_138 = value_207;
                } else {
                    *(uint64 *)value_138 = value_200;
                    AT(uint32, value_138, 8) = value_189;
                    AT(uint32, value_138, 12) = value_199;
                    value_138 += 16LL;
                }
                value_209 = ((value_138 - (uint64)pointer_18) >> 4) - 1;
                value_210 = *(uint64 *)(value_138 - 16);
                value_211 = *((uint64 *)&wide_15 + 1);
                pointer_49 = pointer_18;
                pointer_47 = (uint8 *)value_198;
                if (*((uint64 *)&wide_15 + 1) >= *(uint64 *)&buffer_1[0]) {
                    value_213 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                    if ((uint64)(value_213 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_787;
                    value_214 = (int64)(*(uint64 *)&buffer_1[0] - wide_15) >> 3;
                    if (value_214 <= value_213 + 1)
                        value_214 = value_213 + 1;
                    if (*(uint64 *)&buffer_1[0] - (uint64)wide_15 >= 0x7FFFFFFFFFFFFFF0uLL)
                        value_214 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_214) {
                        vector_5 = allocate_vector_of_16(buffer_1, value_214);
                    } else {
                        vector_5 = 0;
                        value_215 = 0;
                    }
                    value_216 = 16 * value_213;
                    value_217 = vector_5 + value_216;
                    AT(uint64, vector_5, value_216) = value_210;
                    *(uint32 *)(vector_5 + value_216 + 8) = value_209;
                    value_218 = *((uint64 *)&wide_15 + 1);
                    value_219 = wide_15;
                    if (*((uint64 *)&wide_15 + 1) != (uint64)wide_15) {
                        do {
                            *(uint32 *)(value_217 - 8) = *(uint32 *)(value_218 - 8);
                            *(uint64 *)(value_217 - 16) = *(uint64 *)(value_218 - 16);
                            value_217 -= 16;
                            value_218 -= 16;
                        } while (value_218 != value_219);
                        value_218 = wide_15;
                    }
                    value_212 = vector_5 + value_216 + 16;
                    *(uint64 *)&wide_15 = value_217;
                    *((uint64 *)&wide_15 + 1) = value_212;
                    *(uint64 *)&buffer_1[0] = vector_5 + 16 * value_215;
                    if (value_218)
                        operator_delete();
                } else {
                    **((uint64 **)&wide_15 + 1) = value_210;
                    AT(uint32, value_211, 8) = value_209;
                    value_212 = value_211 + 16;
                }
                *((uint64 *)&wide_15 + 1) = value_212;
                push_heap_distance_nodes(wide_15, value_212, (value_212 - (int64)wide_15) >> 4);
                value_161 = *((uint64 *)&wide_15 + 1);
                value_162 = wide_15;
                value_163 = (int64)(*((uint64 *)&wide_15 + 1) - wide_15) >> 4;
                wide_6 = 0;
            } while ((uint64)value_163 > 1);
        }
        wide_18 = wide_6;
        value_431 = 0;
        if ((uint32 *)value_138 == pointer_49) {
            operator_new_12 = operator_new(64);
            wide_9 = 0;
            *(uint128 *)operator_new_12 = 0;
            AT(uint128, operator_new_12, 16) = 0;
            AT(uint128, operator_new_12, 32) = 0;
            AT(uint128, operator_new_12, 48) = 0;
        } else {
            value_220 = (int64)(value_138 - (uint64)pointer_49) >> 4;
            initialize_byte_vector((int64 *)&wide_18, value_220);
            value_221 = *((uint64 *)&wide_18 + 1) + value_220;
            memset();
            *((uint64 *)&wide_18 + 1) = value_221;
            operator_new_12 = operator_new(64);
            wide_9 = 0;
            *(uint128 *)operator_new_12 = 0;
            AT(uint128, operator_new_12, 16) = 0;
            AT(uint128, operator_new_12, 32) = 0;
            AT(uint128, operator_new_12, 48) = 0;
            pointer_19 = (int *)(value_138 - 8);
            do {
                value_222 = *(uint8 *)(wide_18 + value_220 - 1);
                if (*pointer_19 < 0) {
                    if (value_222 >= 0xFu)
                        value_222 = 15;
                    ++*(uint32 *)(operator_new_12 + 4LL * value_222);
                } else {
                    value_223 = value_222 + 1;
                    *(uint8 *)(wide_18 + pointer_19[1]) = value_223;
                    *(uint8 *)(wide_18 + *pointer_19) = value_223;
                }
                --value_220;
                pointer_19 -= 4;
            } while (value_220);
        }
        value_224 = 1;
        value_225 = 0;
        do {
            value_225 += (int64) * (int *)(operator_new_12 + 4 * value_224) << ((uint8)value_224 ^ 0xFu);
            ++value_224;
        } while (value_224 != 16);
        if (value_225 >= 0x8001) {
            do {
                --AT(uint32, operator_new_12, 60);
                pointer_20 = (uint32 *)(operator_new_12 + 64);
                do {
                    value_226 = *(pointer_20 - 2);
                    --pointer_20;
                } while (!value_226);
                *(pointer_20 - 1) = value_226 - 1;
                *pointer_20 += 2;
                --value_225;
            } while (value_225 > 0x8000);
        }
        wide_17 = wide_9;
        buffer_3[0] = 0;
        text_4 = 0;
        for (m = 0; m != 30; ++m) {
            value_227 = pointer_48[m];
            if (pointer_48[m]) {
                if ((uint64)text_4 >= buffer_3[0]) {
                    value_228 = (int64)&text_4[-wide_17] >> 3;
                    if ((uint64)(value_228 + 1) > 0x1FFFFFFFFFFFFFFFLL)
                        goto LABEL_792;
                    value_229 = (int64)(buffer_3[0] - wide_17) >> 2;
                    if (value_229 <= value_228 + 1)
                        value_229 = value_228 + 1;
                    if (buffer_3[0] - (uint64)wide_17 >= 0x7FFFFFFFFFFFFFF8uLL)
                        value_229 = 0x1FFFFFFFFFFFFFFFLL;
                    if (value_229) {
                        vector_6 = allocate_vector_of_8(buffer_3, value_229);
                    } else {
                        vector_6 = 0;
                        value_230 = 0;
                    }
                    pointer_21 = (int64 *)(vector_6 + 8 * value_228);
                    *pointer_21 = value_227 | (m << 32);
                    value_231 = *((uint64 *)&wide_17 + 1);
                    value_232 = wide_17;
                    if (*((uint64 *)&wide_17 + 1) != (uint64)wide_17) {
                        do {
                            value_233 = *(uint64 *)(value_231 - 8);
                            value_231 -= 8;
                            *--pointer_21 = value_233;
                        } while (value_231 != value_232);
                        value_231 = wide_17;
                    }
                    text_4 = (char *)(vector_6 + 8 * value_228 + 8);
                    *(uint64 *)&wide_17 = pointer_21;
                    *((uint64 *)&wide_17 + 1) = text_4;
                    buffer_3[0] = vector_6 + 8 * value_230;
                    if (value_231)
                        operator_delete();
                } else {
                    *(uint64 *)text_4 = value_227 | (m << 32);
                    text_4 += 8;
                }
                *((uint64 *)&wide_17 + 1) = text_4;
            }
        }
        _BitScanReverse64(&value_234, (int64)&text_4[-wide_17] >> 3);
        value_235 = (2 * ((uint32)value_234 ^ 0x3F)) ^ 0x7ELL;
        if (text_4 == (char *)wide_17)
            value_235 = 0;
        sort_pairs_introsort((char *)wide_17, text_4, &wide_16, value_235, 1);
        value_236 = 15;
        value_237 = wide_17;
        value_238 = 0;
        operator_new_13 = operator_new_29;
        do {
            value_239 = *(uint32 *)(operator_new_12 + 4 * value_236);
            if (value_239 > 0) {
                do {
                    value_240 = *(int *)(value_237 + 8 * value_238++ + 4);
                    *((uint8 *)operator_new_13 + value_240 + 2148) = value_236;
                    --value_239;
                } while (value_239);
            }
            value_72 = value_236-- <= 1;
        } while (!value_72);
        build_distance_huffman_codes(pointer_48);
        if (value_237) {
            *((uint64 *)&wide_17 + 1) = value_237;
            operator_delete();
        }
        operator_delete();
        if ((uint64)wide_18) {
            *((uint64 *)&wide_18 + 1) = wide_18;
            operator_delete();
        }
        value_162 = wide_15;
    LABEL_417:
        if (value_162) {
            *((uint64 *)&wide_15 + 1) = value_162;
            operator_delete();
        }
        if (pointer_49)
            operator_delete();
        value_241 = 287;
        value_242 = 1453;
        operator_new_14 = operator_new_29;
        while ((uint64)(value_242 - 1167) >= 0x102) {
            --value_241;
            value_243 = *((uint8 *)operator_new_29 + value_242--) == 0;
            if (!value_243)
                goto LABEL_426;
        }
        value_241 = 257;
    LABEL_426:
        value_244 = 31;
        value_245 = 2177;
        while ((uint64)(value_245 - 2147) >= 2) {
            --value_244;
            value_243 = *((uint8 *)operator_new_29 + value_245--) == 0;
            if (!value_243)
                goto LABEL_431;
        }
        value_244 = 1;
    LABEL_431:
        wide_14 = 0;
        value_424 = 0;
        value_422 = value_241;
        if (value_241) {
            value_246 = value_241;
            value_247 = value_244;
            initialize_byte_vector((int64 *)&wide_14, value_241);
            value_248 = *((uint64 *)&wide_14 + 1);
            memmove();
            value_244 = value_247;
            operator_new_14 = operator_new_29;
            value_249 = value_246 + value_248;
            *((uint64 *)&wide_14 + 1) = value_249;
        } else {
            value_249 = 0;
        }
        value_423 = value_244;
        insert_range_into_vector_first((int64 *)&wide_14, value_249, (int64)operator_new_14 + 2148,
                                       (int64)operator_new_14 + value_244 + 2148, value_244);
        wide_10 = 0;
        ((int64 (*)())memset)(buffer_2, 0, 38);
        ((int64 (*)())memset)(buffer_1, 0, 79);
        wide_15 = 0;
        value_250 = wide_14;
        pointer_22 = 0;
        pointer_23 = 0;
        value_251 = *((uint64 *)&wide_14 + 1) - wide_14;
        if (*((uint64 *)&wide_14 + 1) != (uint64)wide_14) {
            value_252 = 0;
            pointer_24 = 0;
            value_253 = 0;
            while (1) {
                value_254 = AT(uint8, value_250, value_253);
                value_255 = 1;
                value_433 = value_253 + 1;
                if (value_253 + 1 < value_251) {
                    value_256 = value_253 + value_250;
                    while (AT(uint8, value_256, value_255) == value_254) {
                        if (!(++value_255 + value_253 - value_251)) {
                            value_255 = value_251 - value_253;
                            value_433 = value_251;
                            goto LABEL_442;
                        }
                    }
                    value_433 = value_255 + value_253;
                }
            LABEL_442:
                LOW8(pointer_49) = value_254;
                if (value_254) {
                    if ((uint64)pointer_24 >= value_252) {
                        value_257 = 0xAAAAAAAAAAAAAAABLL * (pointer_24 - pointer_22);
                        value_258 = value_257 + 1;
                        if (value_257 + 1 > 0x5555555555555555LL) {
                        LABEL_785:
                            throw_code_length_vector_error();
                        LABEL_786:
                            throw_bad_array_new_length();
                        LABEL_787:
                            throw_vector_length_error();
                        LABEL_788:
                            push_heap_with_vector_name();
                        LABEL_789:
                            push_distance_tree_heap();
                        LABEL_790:
                            throw_vector_length_error();
                        LABEL_791:
                            push_code_length_heap();
                        LABEL_792:
                            throw_vector_length_error_8();
                        LABEL_793:
                            throw_vector_length_error_8();
                        LABEL_794:
                            throw_vector_length_error_byte();
                            __debugbreak();
                        }
                        value_259 = 0xAAAAAAAAAAAAAAABLL * (value_252 - (uint64)pointer_22);
                        if (2 * value_259 > value_258)
                            value_258 = 2 * value_259;
                        if (value_259 >= 0x2AAAAAAAAAAAAAAALL)
                            value_258 = 0x5555555555555555LL;
                        if (value_258) {
                            if (value_258 > 0x5555555555555555LL)
                                goto LABEL_786;
                            pointer_25 = pointer_22;
                            operator_new_15 = operator_new(3 * value_258);
                            wide_10 = 0;
                            pointer_22 = pointer_25;
                            value_254 = (uint8)pointer_49;
                        } else {
                            operator_new_15 = 0;
                        }
                        value_260 = 3 * value_257;
                        value_261 = operator_new_15 + value_260;
                        AT(uint8, operator_new_15, value_260) = value_254;
                        *(uint16 *)(operator_new_15 + value_260 + 1) = 0;
                        if (pointer_24 != pointer_22) {
                            do {
                                *(uint8 *)(value_261 - 1) = *(pointer_24 - 1);
                                *(uint16 *)(value_261 - 3) = *(uint16 *)(pointer_24 - 3);
                                value_261 -= 3;
                                pointer_24 -= 3;
                            } while (pointer_24 != pointer_22);
                            pointer_24 = pointer_22;
                        }
                        pointer_22 = (uint8 *)value_261;
                        value_252 = operator_new_15 + 3 * value_258;
                        pointer_23 = (uint8 *)(operator_new_15 + value_260 + 3);
                        if (pointer_24) {
                            pointer_26 = (uint8 *)value_261;
                            value_262 = operator_new_15 + 3 * value_258;
                            operator_delete();
                            value_252 = value_262;
                            value_254 = (uint8)pointer_49;
                            pointer_22 = pointer_26;
                            wide_10 = 0;
                        }
                    } else {
                        *pointer_24 = value_254;
                        AT(uint16, pointer_24, 1) = 0;
                        pointer_23 = pointer_24 + 3;
                    }
                    --value_255;
                    pointer_24 = pointer_23;
                }
                if (value_255) {
                    pointer_23 = pointer_24;
                    do {
                        if (value_254) {
                            value_263 = 6;
                            if (value_255 < 6)
                                value_263 = value_255;
                            if (value_255 > 2) {
                                value_264 = value_263 - 3;
                                if ((uint64)pointer_23 >= value_252) {
                                    value_272 = 0xAAAAAAAAAAAAAAABLL * (pointer_23 - pointer_22);
                                    value_273 = value_272 + 1;
                                    if (value_272 + 1 > 0x5555555555555555LL)
                                        goto LABEL_785;
                                    value_274 = 0xAAAAAAAAAAAAAAABLL * (value_252 - (uint64)pointer_22);
                                    if (2 * value_274 > value_273)
                                        value_273 = 2 * value_274;
                                    if (value_274 >= 0x2AAAAAAAAAAAAAAALL)
                                        value_273 = 0x5555555555555555LL;
                                    if (value_273) {
                                        if (value_273 > 0x5555555555555555LL)
                                            goto LABEL_786;
                                        pointer_47 = pointer_22;
                                        LOW32(pointer_48) = value_263 - 3;
                                        operator_new_17 = operator_new(3 * value_273);
                                        value_264 = (uint8)pointer_48;
                                        value_254 = (uint8)pointer_49;
                                        pointer_22 = pointer_47;
                                        wide_10 = 0;
                                    } else {
                                        operator_new_17 = 0;
                                    }
                                    value_279 = 3 * value_272;
                                    value_280 = operator_new_17 + value_279;
                                    AT(uint8, operator_new_17, value_279) = 16;
                                    *(uint8 *)(operator_new_17 + value_279 + 1) = value_264;
                                    *(uint8 *)(operator_new_17 + value_279 + 2) = 2;
                                    if (pointer_23 != pointer_22) {
                                        do {
                                            *(uint8 *)(value_280 - 1) = *(pointer_23 - 1);
                                            *(uint16 *)(value_280 - 3) = *(uint16 *)(pointer_23 - 3);
                                            value_280 -= 3;
                                            pointer_23 -= 3;
                                        } while (pointer_23 != pointer_22);
                                        pointer_23 = pointer_22;
                                    }
                                    pointer_22 = (uint8 *)value_280;
                                    value_252 = operator_new_17 + 3 * value_273;
                                    value_265 = operator_new_17 + value_279 + 3;
                                    if (pointer_23) {
                                        pointer_29 = (uint8 *)value_280;
                                        value_281 = operator_new_17 + 3 * value_273;
                                        operator_delete();
                                        value_252 = value_281;
                                        value_254 = (uint8)pointer_49;
                                        pointer_22 = pointer_29;
                                        wide_10 = 0;
                                    }
                                } else {
                                    *pointer_23 = 16;
                                    pointer_23[1] = value_264;
                                    pointer_23[2] = 2;
                                    value_265 = (int64)(pointer_23 + 3);
                                }
                                value_255 -= value_263;
                                pointer_23 = (uint8 *)value_265;
                                goto LABEL_538;
                            }
                        LABEL_472:
                            if ((uint64)pointer_23 >= value_252) {
                                value_268 = 0xAAAAAAAAAAAAAAABLL * (pointer_23 - pointer_22);
                                value_269 = value_268 + 1;
                                if (value_268 + 1 > 0x5555555555555555LL)
                                    goto LABEL_785;
                                value_270 = 0xAAAAAAAAAAAAAAABLL * (value_252 - (uint64)pointer_22);
                                if (2 * value_270 > value_269)
                                    value_269 = 2 * value_270;
                                if (value_270 >= 0x2AAAAAAAAAAAAAAALL)
                                    value_269 = 0x5555555555555555LL;
                                if (value_269) {
                                    if (value_269 > 0x5555555555555555LL)
                                        goto LABEL_786;
                                    pointer_27 = pointer_22;
                                    operator_new_16 = operator_new(3 * value_269);
                                    value_254 = (uint8)pointer_49;
                                    pointer_22 = pointer_27;
                                    wide_10 = 0;
                                } else {
                                    operator_new_16 = 0;
                                }
                                value_276 = 3 * value_268;
                                value_277 = operator_new_16 + value_276;
                                AT(uint8, operator_new_16, value_276) = value_254;
                                *(uint16 *)(operator_new_16 + value_276 + 1) = 0;
                                if (pointer_23 != pointer_22) {
                                    do {
                                        *(uint8 *)(value_277 - 1) = *(pointer_23 - 1);
                                        *(uint16 *)(value_277 - 3) = *(uint16 *)(pointer_23 - 3);
                                        value_277 -= 3;
                                        pointer_23 -= 3;
                                    } while (pointer_23 != pointer_22);
                                    pointer_23 = pointer_22;
                                }
                                pointer_22 = (uint8 *)value_277;
                                value_252 = operator_new_16 + 3 * value_269;
                                value_267 = operator_new_16 + value_276 + 3;
                                if (pointer_23) {
                                    pointer_28 = (uint8 *)value_277;
                                    value_278 = value_252;
                                    operator_delete();
                                    value_252 = value_278;
                                    value_254 = (uint8)pointer_49;
                                    pointer_22 = pointer_28;
                                    wide_10 = 0;
                                }
                            } else {
                                *pointer_23 = value_254;
                                AT(uint16, pointer_23, 1) = 0;
                                value_267 = (int64)(pointer_23 + 3);
                            }
                            --value_255;
                            goto LABEL_537;
                        }
                        value_266 = 138;
                        if (value_255 < 0x8A)
                            value_266 = value_255;
                        if (value_255 < 3)
                            goto LABEL_472;
                        if (value_255 > 0xA) {
                            value_275 = value_266 - 11;
                            if ((uint64)pointer_23 >= value_252) {
                                value_285 = 0xAAAAAAAAAAAAAAABLL * (pointer_23 - pointer_22);
                                value_283 = value_285 + 1;
                                if (value_285 + 1 > 0x5555555555555555LL)
                                    goto LABEL_785;
                                value_286 = 0xAAAAAAAAAAAAAAABLL * (value_252 - (uint64)pointer_22);
                                if (2 * value_286 > value_283)
                                    value_283 = 2 * value_286;
                                if (value_286 >= 0x2AAAAAAAAAAAAAAALL)
                                    value_283 = 0x5555555555555555LL;
                                if (value_283) {
                                    if (value_283 > 0x5555555555555555LL)
                                        goto LABEL_786;
                                    pointer_47 = pointer_22;
                                    LOW32(pointer_48) = value_266 - 11;
                                    operator_new_18 = operator_new(3 * value_283);
                                    value_275 = (uint8)pointer_48;
                                    value_254 = (uint8)pointer_49;
                                    pointer_22 = pointer_47;
                                    wide_10 = 0;
                                } else {
                                    operator_new_18 = 0;
                                }
                                value_287 = 3 * value_285;
                                value_288 = operator_new_18 + value_287;
                                AT(uint8, operator_new_18, value_287) = 18;
                                *(uint8 *)(operator_new_18 + value_287 + 1) = value_275;
                                *(uint8 *)(operator_new_18 + value_287 + 2) = 7;
                                if (pointer_23 != pointer_22) {
                                    do {
                                        *(uint8 *)(value_288 - 1) = *(pointer_23 - 1);
                                        *(uint16 *)(value_288 - 3) = *(uint16 *)(pointer_23 - 3);
                                        value_288 -= 3;
                                        pointer_23 -= 3;
                                    } while (pointer_23 != pointer_22);
                                LABEL_533:
                                    pointer_23 = pointer_22;
                                }
                            LABEL_534:
                                pointer_22 = (uint8 *)value_288;
                                value_252 = operator_new_18 + 3 * value_283;
                                value_267 = operator_new_18 + value_287 + 3;
                                if (pointer_23) {
                                    pointer_30 = (uint8 *)value_288;
                                    value_289 = operator_new_18 + 3 * value_283;
                                    operator_delete();
                                    value_252 = value_289;
                                    value_254 = (uint8)pointer_49;
                                    pointer_22 = pointer_30;
                                    wide_10 = 0;
                                }
                                goto LABEL_536;
                            }
                            *pointer_23 = 18;
                            pointer_23[1] = value_275;
                            pointer_23[2] = 7;
                        } else {
                            value_271 = value_266 - 3;
                            if ((uint64)pointer_23 >= value_252) {
                                value_282 = 0xAAAAAAAAAAAAAAABLL * (pointer_23 - pointer_22);
                                value_283 = value_282 + 1;
                                if (value_282 + 1 > 0x5555555555555555LL)
                                    goto LABEL_785;
                                value_284 = 0xAAAAAAAAAAAAAAABLL * (value_252 - (uint64)pointer_22);
                                if (2 * value_284 > value_283)
                                    value_283 = 2 * value_284;
                                if (value_284 >= 0x2AAAAAAAAAAAAAAALL)
                                    value_283 = 0x5555555555555555LL;
                                if (value_283) {
                                    if (value_283 > 0x5555555555555555LL)
                                        goto LABEL_786;
                                    pointer_47 = pointer_22;
                                    LOW32(pointer_48) = value_266 - 3;
                                    operator_new_18 = operator_new(3 * value_283);
                                    value_271 = (uint8)pointer_48;
                                    value_254 = (uint8)pointer_49;
                                    pointer_22 = pointer_47;
                                    wide_10 = 0;
                                } else {
                                    operator_new_18 = 0;
                                }
                                value_287 = 3 * value_282;
                                value_288 = operator_new_18 + value_287;
                                AT(uint8, operator_new_18, value_287) = 17;
                                *(uint8 *)(operator_new_18 + value_287 + 1) = value_271;
                                *(uint8 *)(operator_new_18 + value_287 + 2) = 3;
                                if (pointer_23 != pointer_22) {
                                    do {
                                        *(uint8 *)(value_288 - 1) = *(pointer_23 - 1);
                                        *(uint16 *)(value_288 - 3) = *(uint16 *)(pointer_23 - 3);
                                        value_288 -= 3;
                                        pointer_23 -= 3;
                                    } while (pointer_23 != pointer_22);
                                    goto LABEL_533;
                                }
                                goto LABEL_534;
                            }
                            *pointer_23 = 17;
                            pointer_23[1] = value_271;
                            pointer_23[2] = 3;
                        }
                        value_267 = (int64)(pointer_23 + 3);
                    LABEL_536:
                        value_255 -= value_266;
                    LABEL_537:
                        pointer_23 = (uint8 *)value_267;
                    LABEL_538:
                        pointer_24 = pointer_23;
                    } while (value_255);
                }
                value_250 = wide_14;
                value_251 = *((uint64 *)&wide_14 + 1) - wide_14;
                value_253 = value_433;
                if (value_433 >= *((uint64 *)&wide_14 + 1) - (uint64)wide_14) {
                    for (n = pointer_22; n != pointer_24; n += 3)
                        ++*((uint32 *)&buffer_1[-1] + *n);
                    break;
                }
            }
        }
        pointer_47 = pointer_22;
        wide_18 = wide_10;
        value_431 = 0;
        value_290 = 0;
        value_291 = 0;
        value_292 = 0;
        for (ii = 0; ii != 19; ++ii) {
            *((uint8 *)&buffer_1[3] + ii + 12) = 0;
            value_293 = *((uint32 *)&buffer_1[-1] + ii);
            if (*((uint32 *)&buffer_1[-1] + ii)) {
                value_294 = (value_291 - value_290) >> 4;
                value_295 = *((uint64 *)&wide_18 + 1);
                if (*((uint64 *)&wide_18 + 1) >= value_431) {
                    value_297 = (int64)(*((uint64 *)&wide_18 + 1) - wide_18) >> 4;
                    if ((uint64)(value_297 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_790;
                    pointer_48 = (uint32 *)value_292;
                    pointer_49 = (uint32 *)value_290;
                    value_298 = (int64)(value_431 - wide_18) >> 3;
                    if (value_298 <= value_297 + 1)
                        value_298 = value_297 + 1;
                    if (value_431 - (uint64)wide_18 >= 0x7FFFFFFFFFFFFFF0LL)
                        value_298 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_298) {
                        value_433 = value_293;
                        vector_7 = allocate_vector_of_16(&value_431, value_298);
                        value_293 = value_433;
                    } else {
                        vector_7 = 0;
                        value_299 = 0;
                    }
                    value_300 = 16 * value_297;
                    value_301 = vector_7 + value_300;
                    AT(uint64, vector_7, value_300) = value_293;
                    *(uint32 *)(vector_7 + value_300 + 8) = value_294;
                    value_302 = *((uint64 *)&wide_18 + 1);
                    value_303 = wide_18;
                    if (*((uint64 *)&wide_18 + 1) != (uint64)wide_18) {
                        do {
                            *(uint32 *)(value_301 - 8) = *(uint32 *)(value_302 - 8);
                            *(uint64 *)(value_301 - 16) = *(uint64 *)(value_302 - 16);
                            value_301 -= 16;
                            value_302 -= 16;
                        } while (value_302 != value_303);
                        value_302 = wide_18;
                    }
                    value_296 = vector_7 + value_300 + 16;
                    *(uint64 *)&wide_18 = value_301;
                    *((uint64 *)&wide_18 + 1) = value_296;
                    value_431 = vector_7 + 16 * value_299;
                    if (value_302)
                        operator_delete();
                    wide_10 = 0;
                    value_290 = (int64)pointer_49;
                    value_292 = (uint64)pointer_48;
                } else {
                    **((uint64 **)&wide_18 + 1) = value_293;
                    AT(uint32, value_295, 8) = value_294;
                    value_296 = value_295 + 16;
                }
                *((uint64 *)&wide_18 + 1) = value_296;
                value_304 = *((uint32 *)&buffer_1[-1] + ii);
                if (value_291 >= value_292) {
                    value_305 = (int64)(value_291 - value_290) >> 4;
                    if ((uint64)(value_305 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_791;
                    value_306 = value_292 - value_290;
                    value_307 = value_306 >> 3;
                    if (value_306 >> 3 <= (uint64)(value_305 + 1))
                        value_307 = value_305 + 1;
                    value_49 = (uint64)value_306 < 0x7FFFFFFFFFFFFFF0LL;
                    value_308 = value_307;
                    if (!value_49)
                        value_308 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_308) {
                        if (value_308 > 0xFFFFFFFFFFFFFFFLL)
                            goto LABEL_786;
                        pointer_49 = (uint32 *)value_290;
                        pointer_48 = (uint32 *)value_308;
                        operator_new_19 = operator_new(16 * value_308);
                        value_308 = (uint64)pointer_48;
                        value_290 = (int64)pointer_49;
                        wide_10 = 0;
                    } else {
                        operator_new_19 = 0;
                    }
                    value_309 = 16 * value_305;
                    value_310 = operator_new_19 + value_309;
                    AT(uint64, operator_new_19, value_309) = value_304;
                    *(uint32 *)(operator_new_19 + value_309 + 8) = -1;
                    *(uint32 *)(operator_new_19 + value_309 + 12) = ii;
                    if (value_291 == value_290) {
                        value_311 = value_291;
                    } else {
                        do {
                            wide_11 = *(uint128 *)(value_291 - 16);
                            value_291 -= 16LL;
                            *(uint128 *)(value_310 - 16) = wide_11;
                            value_310 -= 16;
                        } while (value_291 != value_290);
                        value_311 = value_290;
                    }
                    value_290 = value_310;
                    value_292 = operator_new_19 + 16 * value_308;
                    value_291 = operator_new_19 + value_309 + 16;
                    if (value_311) {
                        value_312 = value_292;
                        operator_delete();
                        value_292 = value_312;
                        wide_10 = 0;
                    }
                } else {
                    *(uint64 *)value_291 = value_304;
                    AT(uint32, value_291, 8) = -1;
                    AT(uint32, value_291, 12) = ii;
                    value_291 += 16LL;
                }
            }
        }
        value_313 = *((uint64 *)&wide_18 + 1);
        value_314 = wide_18;
        if ((uint64)wide_18 == *((uint64 *)&wide_18 + 1)) {
            pointer_49 = (uint32 *)value_290;
            goto LABEL_717;
        }
        pointer_49 = (uint32 *)value_290;
        if (*((uint64 *)&wide_18 + 1) - (uint64)wide_18 == 16) {
            *((uint8 *)&buffer_1[3] + AT(int, value_290, 12) + 12) = 1;
            build_length_code_huffman_codes(&wide_15);
            goto LABEL_717;
        }
        pointer_48 = (uint32 *)value_292;
        value_315 = (int64)(*((uint64 *)&wide_18 + 1) - wide_18) >> 4;
        if (value_315 >= 2) {
            value_316 = (uint64)(value_315 - 2) >> 1;
            value_433 = value_316;
            do {
                if (value_433 >= value_316) {
                    value_317 = (2 * value_316) & 0x1FFFFFFFFFFFFFFELL;
                    value_318 = value_317 + 1;
                    value_319 = 16 * (value_317 + 1);
                    value_320 = value_314 + value_319;
                    value_321 = value_317 + 2;
                    if (value_321 < value_315 &&
                        ((value_322 = AT(uint64, value_320, 16), value_322 < *(uint64 *)value_320) ||
                         value_322 <= *(uint64 *)value_320 && AT(uint32, value_320, 24) < *(uint32 *)(value_314 + value_319 + 8))) {
                        value_320 += 16;
                    } else {
                        value_321 = value_318;
                    }
                    value_323 = value_314 + 16 * value_316;
                    value_324 = *(uint64 *)value_323;
                    value_325 = *(uint64 *)value_320;
                    if (*(uint64 *)value_323 >= *(uint64 *)value_320) {
                        if (*(uint64 *)value_323 > *(uint64 *)value_320) {
                            value_432 = AT(uint32, value_323, 8);
                            value_326 = AT(uint32, value_320, 8);
                        LABEL_595:
                            *(uint64 *)value_323 = value_325;
                            AT(uint32, value_323, 8) = value_326;
                            if ((int64)value_433 >= value_321) {
                                while (1) {
                                    value_328 = 2 * value_321 + 1;
                                    value_327 = value_314 + 16 * value_328;
                                    value_321 = 2 * value_321 + 2;
                                    if (value_321 < value_315 &&
                                        ((value_329 = AT(uint64, value_327, 16), value_329 < *(uint64 *)value_327) ||
                                         value_329 <= *(uint64 *)value_327 &&
                                             AT(uint32, value_327, 24) < *(uint32 *)(value_314 + 16 * value_328 + 8))) {
                                        value_327 += 16;
                                    } else {
                                        value_321 = value_328;
                                    }
                                    if (value_324 < *(uint64 *)value_327)
                                        break;
                                    if (value_324 <= *(uint64 *)value_327) {
                                        value_330 = AT(uint32, value_327, 8);
                                        if (value_432 < value_330)
                                            break;
                                    } else {
                                        value_330 = AT(uint32, value_327, 8);
                                    }
                                    *(uint64 *)value_320 = *(uint64 *)value_327;
                                    AT(uint32, value_320, 8) = value_330;
                                    value_320 = value_327;
                                    if ((int64)value_433 < value_321)
                                        goto LABEL_597;
                                }
                            }
                            value_327 = value_320;
                        LABEL_597:
                            *(uint64 *)value_327 = value_324;
                            AT(uint32, value_327, 8) = value_432;
                            goto LABEL_598;
                        }
                        value_326 = AT(uint32, value_320, 8);
                        value_432 = *(uint32 *)(value_314 + 16 * value_316 + 8);
                        if (value_432 >= value_326)
                            goto LABEL_595;
                    }
                }
            LABEL_598:
                value_72 = (int64)value_316-- <= 0;
            } while (!value_72);
        }
        if ((uint64)value_315 >= 2) {
            do {
                if (value_315 >= 2) {
                    value_331 = *(uint64 *)value_314;
                    LOW32(value_433) = AT(uint32, value_314, 8);
                    value_332 = value_314;
                    value_333 = 0;
                    do {
                        value_334 = value_332;
                        value_335 = 16 * (value_333 + 1);
                        value_332 += value_335;
                        value_336 = 2 * value_333 + 1;
                        value_333 = 2 * value_333 + 2;
                        if (value_333 < value_315 &&
                            ((value_337 = AT(uint64, value_332, 16), value_337 < *(uint64 *)value_332) ||
                             value_337 <= *(uint64 *)value_332 && AT(uint32, value_332, 24) < *(uint32 *)(value_334 + value_335 + 8))) {
                            value_332 += 16;
                        } else {
                            value_333 = value_336;
                        }
                        *(uint64 *)value_334 = *(uint64 *)value_332;
                        AT(uint32, value_334, 8) = AT(uint32, value_332, 8);
                    } while (value_333 <= (int64)((uint64)(value_315 - 2) >> 1));
                    if (value_332 == value_313 - 16) {
                        *(uint64 *)value_332 = value_331;
                        AT(uint32, value_332, 8) = value_433;
                    } else {
                        *(uint64 *)value_332 = *(uint64 *)(value_313 - 16);
                        AT(uint32, value_332, 8) = *(uint32 *)(value_313 - 8);
                        *(uint64 *)(value_313 - 16) = value_331;
                        *(uint32 *)(value_313 - 8) = value_433;
                        push_heap_length_nodes(value_314, value_332 + 16, (value_332 + 16 - value_314) >> 4);
                        value_313 = *((uint64 *)&wide_18 + 1);
                        value_314 = wide_18;
                    }
                }
                value_338 = value_313 - 16;
                value_339 = *(uint32 *)(value_313 - 8);
                *((uint64 *)&wide_18 + 1) = value_313 - 16;
                value_340 = (value_313 - 16 - value_314) >> 4;
                if (value_340 < 2) {
                    value_347 = (uint64)pointer_48;
                } else {
                    LOW32(value_433) = value_339;
                    value_421 = *(uint64 *)value_314;
                    value_432 = AT(uint32, value_314, 8);
                    value_341 = value_314;
                    value_342 = 0;
                    do {
                        value_343 = value_341;
                        value_344 = 16 * (value_342 + 1);
                        value_341 += value_344;
                        value_345 = 2 * value_342 + 1;
                        value_342 = 2 * value_342 + 2;
                        if (value_342 < value_340 &&
                            ((value_346 = AT(uint64, value_341, 16), value_346 < *(uint64 *)value_341) ||
                             value_346 <= *(uint64 *)value_341 && AT(uint32, value_341, 24) < *(uint32 *)(value_343 + value_344 + 8))) {
                            value_341 += 16;
                        } else {
                            value_342 = value_345;
                        }
                        *(uint64 *)value_343 = *(uint64 *)value_341;
                        AT(uint32, value_343, 8) = AT(uint32, value_341, 8);
                    } while (value_342 <= (int64)((uint64)(value_340 - 2) >> 1));
                    if (value_341 == value_313 - 32) {
                        *(uint64 *)value_341 = value_421;
                        AT(uint32, value_341, 8) = value_432;
                    } else {
                        *(uint64 *)value_341 = *(uint64 *)(value_313 - 32);
                        AT(uint32, value_341, 8) = *(uint32 *)(value_313 - 24);
                        *(uint64 *)(value_313 - 32) = value_421;
                        *(uint32 *)(value_313 - 24) = value_432;
                        push_heap_length_nodes(value_314, value_341 + 16, (value_341 + 16 - value_314) >> 4);
                        value_338 = *((uint64 *)&wide_18 + 1);
                    }
                    value_347 = (uint64)pointer_48;
                    value_339 = value_433;
                }
                value_348 = *(int *)(value_338 - 8);
                *((uint64 *)&wide_18 + 1) = value_338 - 16;
                pointer_31 = pointer_49;
                value_349 = *(uint64 *)&pointer_49[4 * value_339] + *(uint64 *)&pointer_49[4 * value_348];
                if (value_291 >= value_347) {
                    value_350 = (int64)(value_291 - (uint64)pointer_49) >> 4;
                    if ((uint64)(value_350 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_791;
                    value_351 = value_347 - (uint64)pointer_49;
                    value_352 = value_351 >> 3;
                    if (value_351 >> 3 <= (uint64)(value_350 + 1))
                        value_352 = value_350 + 1;
                    value_49 = (uint64)value_351 < 0x7FFFFFFFFFFFFFF0LL;
                    value_353 = value_352;
                    if (!value_49)
                        value_353 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_353) {
                        value_433 = value_348;
                        if (value_353 > 0xFFFFFFFFFFFFFFFLL)
                            goto LABEL_786;
                        value_354 = value_339;
                        pointer_48 = (uint32 *)value_353;
                        operator_new_20 = operator_new(16 * value_353);
                        value_353 = (uint64)pointer_48;
                        pointer_31 = pointer_49;
                        value_339 = value_354;
                        LOW32(value_348) = value_433;
                    } else {
                        operator_new_20 = 0;
                    }
                    value_355 = operator_new_20 + 16 * value_350;
                    value_347 = operator_new_20 + 16 * value_353;
                    value_356 = value_355 + 16;
                    *(uint64 *)value_355 = value_349;
                    AT(uint32, value_355, 8) = value_339;
                    AT(uint32, value_355, 12) = value_348;
                    if ((uint32 *)value_291 == pointer_31)
                        goto LABEL_653;
                    do {
                        wide_12 = *(uint128 *)(value_291 - 16);
                        value_291 -= 16LL;
                        *(uint128 *)(value_355 - 16) = wide_12;
                        value_355 -= 16;
                    } while ((uint32 *)value_291 != pointer_31);
                    if (pointer_31) {
                    LABEL_653:
                        value_357 = value_347;
                        operator_delete();
                        value_347 = value_357;
                    }
                    pointer_31 = (uint32 *)value_355;
                    value_291 = value_356;
                } else {
                    *(uint64 *)value_291 = value_349;
                    AT(uint32, value_291, 8) = value_339;
                    AT(uint32, value_291, 12) = value_348;
                    value_291 += 16LL;
                }
                value_358 = ((value_291 - (uint64)pointer_31) >> 4) - 1;
                value_359 = *(uint64 *)(value_291 - 16);
                value_360 = *((uint64 *)&wide_18 + 1);
                pointer_49 = pointer_31;
                pointer_48 = (uint32 *)value_347;
                if (*((uint64 *)&wide_18 + 1) >= value_431) {
                    value_362 = (int64)(*((uint64 *)&wide_18 + 1) - wide_18) >> 4;
                    if ((uint64)(value_362 + 1) > 0xFFFFFFFFFFFFFFFLL)
                        goto LABEL_790;
                    value_363 = (int64)(value_431 - wide_18) >> 3;
                    if (value_363 <= value_362 + 1)
                        value_363 = value_362 + 1;
                    if (value_431 - (uint64)wide_18 >= 0x7FFFFFFFFFFFFFF0LL)
                        value_363 = 0xFFFFFFFFFFFFFFFLL;
                    if (value_363) {
                        vector_8 = allocate_vector_of_16(&value_431, value_363);
                    } else {
                        vector_8 = 0;
                        value_364 = 0;
                    }
                    value_365 = 16 * value_362;
                    value_366 = vector_8 + value_365;
                    AT(uint64, vector_8, value_365) = value_359;
                    *(uint32 *)(vector_8 + value_365 + 8) = value_358;
                    value_367 = *((uint64 *)&wide_18 + 1);
                    value_368 = wide_18;
                    if (*((uint64 *)&wide_18 + 1) != (uint64)wide_18) {
                        do {
                            *(uint32 *)(value_366 - 8) = *(uint32 *)(value_367 - 8);
                            *(uint64 *)(value_366 - 16) = *(uint64 *)(value_367 - 16);
                            value_366 -= 16;
                            value_367 -= 16;
                        } while (value_367 != value_368);
                        value_367 = wide_18;
                    }
                    value_361 = vector_8 + value_365 + 16;
                    *(uint64 *)&wide_18 = value_366;
                    *((uint64 *)&wide_18 + 1) = value_361;
                    value_431 = vector_8 + 16 * value_364;
                    if (value_367)
                        operator_delete();
                } else {
                    **((uint64 **)&wide_18 + 1) = value_359;
                    AT(uint32, value_360, 8) = value_358;
                    value_361 = value_360 + 16;
                }
                *((uint64 *)&wide_18 + 1) = value_361;
                push_heap_length_nodes(wide_18, value_361, (value_361 - (int64)wide_18) >> 4);
                value_313 = *((uint64 *)&wide_18 + 1);
                value_314 = wide_18;
                value_315 = (int64)(*((uint64 *)&wide_18 + 1) - wide_18) >> 4;
                wide_10 = 0;
            } while ((uint64)value_315 > 1);
        }
        wide_17 = wide_10;
        buffer_3[0] = 0;
        if ((uint32 *)value_291 == pointer_49) {
            operator_new_21 = operator_new(32);
            wide_13 = 0;
            *(uint128 *)operator_new_21 = 0;
            AT(uint128, operator_new_21, 16) = 0;
        } else {
            value_369 = (int64)(value_291 - (uint64)pointer_49) >> 4;
            initialize_byte_vector((int64 *)&wide_17, value_369);
            value_370 = *((uint64 *)&wide_17 + 1) + value_369;
            memset();
            *((uint64 *)&wide_17 + 1) = value_370;
            operator_new_21 = operator_new(32);
            wide_13 = 0;
            *(uint128 *)operator_new_21 = 0;
            AT(uint128, operator_new_21, 16) = 0;
            pointer_32 = (int *)(value_291 - 8);
            do {
                value_371 = *(uint8 *)(wide_17 + value_369 - 1);
                if (*pointer_32 < 0) {
                    if (value_371 >= 7u)
                        value_371 = 7;
                    ++*(uint32 *)(operator_new_21 + 4LL * value_371);
                } else {
                    value_372 = value_371 + 1;
                    *(uint8 *)(wide_17 + pointer_32[1]) = value_372;
                    *(uint8 *)(wide_17 + *pointer_32) = value_372;
                }
                --value_369;
                pointer_32 -= 4;
            } while (value_369);
        }
        value_373 = 1;
        value_374 = 0;
        do {
            value_374 += (int64) * (int *)(operator_new_21 + 4 * value_373) << ((uint8)value_373 ^ 7u);
            ++value_373;
        } while (value_373 != 8);
        if (value_374 >= 0x81) {
            do {
                --AT(uint32, operator_new_21, 28);
                pointer_33 = (uint32 *)(operator_new_21 + 32);
                do {
                    value_375 = *(pointer_33 - 2);
                    --pointer_33;
                } while (!value_375);
                *(pointer_33 - 1) = value_375 - 1;
                *pointer_33 += 2;
                --value_374;
            } while (value_374 > 0x80);
        }
        wide_16 = wide_13;
        value_425 = 0;
        text_5 = 0;
        for (jj = 0; jj != 19; ++jj) {
            value_376 = *((uint32 *)&buffer_1[-1] + jj);
            if (*((uint32 *)&buffer_1[-1] + jj)) {
                if ((uint64)text_5 >= value_425) {
                    value_377 = (int64)&text_5[-wide_16] >> 3;
                    if ((uint64)(value_377 + 1) > 0x1FFFFFFFFFFFFFFFLL)
                        goto LABEL_793;
                    value_378 = (int64)(value_425 - wide_16) >> 2;
                    if (value_378 <= value_377 + 1)
                        value_378 = value_377 + 1;
                    if (value_425 - (uint64)wide_16 >= 0x7FFFFFFFFFFFFFF8LL)
                        value_378 = 0x1FFFFFFFFFFFFFFFLL;
                    if (value_378) {
                        vector_9 = allocate_vector_of_8(&value_425, value_378);
                    } else {
                        vector_9 = 0;
                        value_379 = 0;
                    }
                    pointer_34 = (int64 *)(vector_9 + 8 * value_377);
                    *pointer_34 = value_376 | (jj << 32);
                    value_380 = *((uint64 *)&wide_16 + 1);
                    value_381 = wide_16;
                    if (*((uint64 *)&wide_16 + 1) != (uint64)wide_16) {
                        do {
                            value_382 = *(uint64 *)(value_380 - 8);
                            value_380 -= 8;
                            *--pointer_34 = value_382;
                        } while (value_380 != value_381);
                        value_380 = wide_16;
                    }
                    text_5 = (char *)(vector_9 + 8 * value_377 + 8);
                    *(uint64 *)&wide_16 = pointer_34;
                    *((uint64 *)&wide_16 + 1) = text_5;
                    value_425 = vector_9 + 8 * value_379;
                    if (value_380)
                        operator_delete();
                } else {
                    *(uint64 *)text_5 = value_376 | (jj << 32);
                    text_5 += 8;
                }
                *((uint64 *)&wide_16 + 1) = text_5;
            }
        }
        _BitScanReverse64(&value_383, (int64)&text_5[-wide_16] >> 3);
        value_384 = (2 * ((uint32)value_383 ^ 0x3F)) ^ 0x7ELL;
        if (text_5 == (char *)wide_16)
            value_384 = 0;
        sort_pairs_introsort((char *)wide_16, text_5, &value_427, value_384, 1);
        value_385 = 7;
        value_386 = wide_16;
        value_387 = 0;
        do {
            value_388 = *(uint32 *)(operator_new_21 + 4 * value_385);
            if (value_388 > 0) {
                do {
                    value_389 = *(int *)(value_386 + 8 * value_387++ + 4);
                    *((uint8 *)&buffer_1[3] + value_389 + 12) = value_385;
                    --value_388;
                } while (value_388);
            }
            value_72 = value_385-- <= 1;
        } while (!value_72);
        build_length_code_huffman_codes(&wide_15);
        if (value_386) {
            *((uint64 *)&wide_16 + 1) = value_386;
            operator_delete();
        }
        operator_delete();
        if ((uint64)wide_17) {
            *((uint64 *)&wide_17 + 1) = wide_17;
            operator_delete();
        }
        value_314 = wide_18;
    LABEL_717:
        if (value_314) {
            *((uint64 *)&wide_18 + 1) = value_314;
            operator_delete();
        }
        if (pointer_49)
            operator_delete();
        value_390 = 19;
        value_391 = 20;
        while (value_390 >= 5) {
            value_392 = textures_data_19e320[--value_390];
            --value_391;
            if (*((uint8 *)&buffer_1[3] + value_392 + 12))
                goto LABEL_726;
        }
        value_391 = 4;
    LABEL_726:
        write_deflate_bits(&operator_new_27, value_429 >= value_426, 1);
        write_deflate_bits(&operator_new_27, 2u, 2);
        write_deflate_bits(&operator_new_27, value_422 - 257, 5);
        write_deflate_bits(&operator_new_27, value_423 - 1, 5);
        write_deflate_bits(&operator_new_27, value_391 - 4, 4);
        if (value_391 > 0) {
            for (kk = 0; kk != value_391; ++kk)
                write_deflate_bits(&operator_new_27, *((uint8 *)&buffer_1[3] + textures_data_19e320[kk] + 12), 3);
        }
        for (mm = pointer_47; mm != pointer_23; mm += 3) {
            write_deflate_bits(&operator_new_27, (uint16)buffer_2[*mm], *((uint8 *)&buffer_1[3] + *mm + 12));
            write_deflate_bits(&operator_new_27, mm[1], mm[2]);
        }
        operator_new_22 = operator_new_29;
        pointer_35 = (uint32 *)*operator_new_29;
        pointer_49 = (uint32 *)operator_new_29[1];
        for (nn = value_429; pointer_35 != pointer_49; operator_new_22 = operator_new_29) {
            value_393 = *pointer_35;
            if (value_393 > 0xFF) {
                pointer_48 = pointer_35;
                value_395 = WORD1(value_393);
                value_396 = 29;
                pointer_37 = textures_data_19e2a0;
                do {
                    pointer_38 = pointer_37;
                    value_397 = value_396 + ~(value_396 >> 1);
                    pointer_37 = (uint16 *)((char *)pointer_37 + (value_396 & 0xFFFFFFFFFFFFFFFELL) + 2);
                    if (value_395 < *(pointer_37 - 1)) {
                        pointer_37 = pointer_38;
                        value_397 = value_396 >> 1;
                    }
                    value_396 = value_397;
                } while (value_397);
                value_398 = (uint16)value_393;
                value_399 = 30;
                pointer_39 = textures_data_19e2e0;
                do {
                    pointer_40 = pointer_39;
                    value_400 = value_399 + ~(value_399 >> 1);
                    pointer_39 = (uint16 *)((char *)pointer_39 + (value_399 & 0xFFFFFFFFFFFFFFFELL) + 2);
                    if (value_398 < *(pointer_39 - 1)) {
                        pointer_39 = pointer_40;
                        value_400 = value_399 >> 1;
                    }
                    value_399 = value_400;
                } while (value_400);
                value_401 = ((char *)pointer_37 - (char *)textures_data_19e2a0) << 31;
                write_deflate_bits((int64)&operator_new_27, *((uint16 *)operator_new_22 + ((value_401 + 0x10000000000LL) >> 32) + 727),
                                   *((uint8 *)operator_new_22 + ((value_401 + 0x10000000000LL) >> 32) + 1168));
                write_deflate_bits(&operator_new_27, value_395 - textures_data_19e2a0[(value_401 - 0x100000000LL) >> 32],
                                   textures_data_19e340[(value_401 - 0x100000000LL) >> 32]);
                value_402 = ((((char *)pointer_39 - (char *)textures_data_19e2e0) << 31) - 0x100000000LL) >> 32;
                write_deflate_bits(&operator_new_27, *((uint16 *)operator_new_29 + value_402 + 1089),
                                   *((uint8 *)operator_new_29 + value_402 + 2148));
                value_394 = value_398 - textures_data_19e2e0[value_402];
                pointer_36 = (uint8 *)&textures_data_19e360 + value_402;
                nn = value_429;
                pointer_35 = pointer_48;
            } else {
                value_394 = *((uint16 *)operator_new_22 + value_393 + 727);
                pointer_36 = (uint8 *)operator_new_22 + value_393 + 1168;
            }
            write_deflate_bits(&operator_new_27, value_394, *pointer_36);
            ++pointer_35;
        }
        write_deflate_bits(&operator_new_27, *((uint16 *)operator_new_22 + 983), *((uint8 *)operator_new_22 + 1424));
        arg_3 = value_426;
        if (pointer_47)
            operator_delete();
        if ((uint64)wide_14) {
            *((uint64 *)&wide_14 + 1) = wide_14;
            operator_delete();
        }
        if (*operator_new_29) {
            operator_new_29[1] = *operator_new_29;
            operator_delete();
        }
        operator_delete();
    } while ((uint8)value_428);
    if (value_420) {
        operator_new_23 = operator_new_27;
        value_403 = value_419;
        pointer_41 = (uint8 *)operator_new_27[1];
        value_404 = operator_new_27[2];
        if ((uint64)pointer_41 >= value_404) {
            value_406 = *operator_new_27;
            pointer_42 = &pointer_41[-*operator_new_27];
            value_407 = (uint64)(pointer_42 + 1);
            if ((int64)(pointer_42 + 1) < 0)
                goto LABEL_794;
            value_408 = value_404 - value_406;
            if (2 * value_408 > value_407)
                value_407 = 2 * value_408;
            value_409 = 0x7FFFFFFFFFFFFFFFLL;
            if (value_408 < 0x3FFFFFFFFFFFFFFFLL)
                value_409 = value_407;
            if (value_409) {
                pointer_49 = (uint32 *)value_409;
                operator_new_24 = operator_new(value_409);
                value_409 = (int64)pointer_49;
            } else {
                operator_new_24 = 0;
            }
            value_410 = operator_new_24 + value_409;
            value_405 = (int64)&pointer_42[operator_new_24 + 1];
            pointer_42[operator_new_24] = value_403;
            if (pointer_41 == (uint8 *)value_406) {
                operator_new_24 += (int64)pointer_42;
            } else {
                pointer_43 = &pointer_41[operator_new_24 + ~value_406];
                do {
                    value_411 = *--pointer_41;
                    *pointer_43-- = value_411;
                } while (pointer_41 != (uint8 *)value_406);
                pointer_41 = (uint8 *)*operator_new_23;
            }
            *operator_new_23 = operator_new_24;
            operator_new_23[1] = value_405;
            operator_new_23[2] = value_410;
            if (pointer_41)
                operator_delete();
        } else {
            *pointer_41 = value_419;
            value_405 = (int64)(pointer_41 + 1);
        }
        operator_new_23[1] = value_405;
        arg_3 = value_426;
    }
    if (arg_3) {
        value_412 = 1;
        value_413 = 0;
        value_414 = 0;
        do {
            value_415 = value_413 + 5552;
            if (value_413 + 5552 >= arg_3)
                value_415 = arg_3;
            if (value_413 < value_415) {
                do {
                    value_412 += AT(uint8, value_430, value_413);
                    value_414 += value_412;
                    ++value_413;
                } while (value_415 != value_413);
                value_413 = value_415;
            }
            value_412 %= 0xFFF1u;
            value_414 %= 0xFFF1u;
        } while (value_413 < arg_3);
        value_416 = value_412 | (value_414 << 16);
    } else {
        value_416 = 1;
    }
    LOW32(wide_15) = swap_bytes32(value_416);
    insert_range_into_vector((int64 *)&operator_new_25, operator_new_26, &wide_15, (int64)&wide_15 + 4, 4);
    pointer_44 = pointer_46;
    *(uint128 *)pointer_46 = 0;
    pointer_44[2] = 0;
    value_417 = operator_new_26 - operator_new_25;
    if (operator_new_26 != operator_new_25) {
        initialize_byte_vector(pointer_46, operator_new_26 - operator_new_25);
        value_418 = pointer_46[1];
        memmove();
        pointer_46[1] = value_417 + value_418;
    }
    operator_delete();
    if (operator_new_25) {
        operator_new_26 = operator_new_25;
        operator_delete();
    }
    return (int64)pointer_46;
}

// Writes a PNG file with header, data and end chunks. Careful: this C does not know where the original gets ecx,
// edx, r14, rdx from; the ELF uses the exact code.
uint64 *encode_png_file(int64 *pointer_1, uint64 arg_1) {
    int64 value_1, u32_array, value_2, value_3, value_4, value_5, value_6, value_10, value_11, value_12, value_13, value_14, value_15;
    int64 value_16, i, j, value_30, value_33, value_34, value_35, value_36, value_37, value_40, savedregs;
    int value_7, value_21, value_22;
    int value_8, value_9, value_39;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint64 value_17, value_18, value_19, value_27, value_29, value_32;
    uint32 value_20, value_23, value_24, value_25, value_26, value_38;
    Vec128 vector_1, vector_2;
    char value_28, value_31;
    uint64 *result;
    char *text_1;
    uint64 *operator_new_2;
    uint64 *pointer_2;
    uint32 buffer_1[3];
    int64 *pointer_3;
    uint128 buffer_2[2];
    int64 *pointer_4;
    int64 *pointer_5;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_8 = 0;
    value_9 = 0;
    result = (uint64 *)*pointer_1;
    if ((pointer_1[2] - *pointer_1) >> 2 < arg_1) {
        if (arg_1 >> 62) {
            throw_vector_length_error_u32();
            pointer_5 = &savedregs;
            pointer_4 = pointer_1;
            value_32 = arg_1;
            pointer_3 = pointer_1;
            value_38 = value_9;
            value_10 = value_9;
            value_11 = 3LL * value_9 + 1;
            value_39 = value_8;
            value_33 = value_11;
            value_12 = value_11 * value_8;
            wide_1 = 0;
            wide_3 = 0;
            value_37 = 0;
            if (value_12) {
                initialize_byte_vector((int64 *)&wide_3, value_11 * value_8);
                value_13 = *((uint64 *)&wide_3 + 1);
                memset();
                wide_1 = 0;
                *((uint64 *)&wide_3 + 1) = value_13 + value_12;
            }
            value_14 = 3 * value_10;
            wide_4 = wide_1;
            pointer_4 = 0;
            if ((uint32)value_10) {
                initialize_byte_vector((int64 *)&wide_4, 12 * value_10);
                value_15 = *((uint64 *)&wide_4 + 1) + 12 * value_10;
                memset();
                *((uint64 *)&wide_4 + 1) = value_15;
                wide_2 = 0;
                value_36 = 0;
                initialize_byte_vector((int64 *)&wide_2, value_14);
                value_16 = *((uint64 *)&wide_2 + 1) + value_14;
                memset();
                *((uint64 *)&wide_2 + 1) = value_16;
            } else {
                wide_2 = wide_1;
                value_36 = 0;
            }
            if (value_39 > 0) {
                value_35 = -value_14;
                value_34 = (uint32)value_39;
                for (i = 0; i != value_34; ++i) {
                    value_17 = value_32 + i * value_14;
                    if (i)
                        value_18 = value_17 + value_35;
                    else
                        value_18 = wide_2;
                    ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
                    if (value_38) {
                        value_19 = 0;
                        do {
                            value_20 = 0;
                            value_21 = 0;
                            if (value_19 >= 3) {
                                value_20 = *(uint8 *)(value_17 + value_19 - 3);
                                value_21 = *(uint8 *)(value_18 + value_19 - 3);
                            }
                            value_22 = AT(uint8, value_18, value_19);
                            value_23 = (value_20 + value_22) >> 1;
                            value_24 = value_21 - value_22;
                            if (value_21 - value_22 < 0)
                                value_24 = value_22 - value_21;
                            value_25 = value_21 - value_20;
                            if ((int)(value_21 - value_20) < 0)
                                value_25 = value_20 - value_21;
                            value_26 = value_21 - (value_20 + value_22 - value_21);
                            if ((int)(value_20 + value_22 - value_21 - value_21) > 0)
                                value_26 = value_20 + value_22 - value_21 - value_21;
                            if (value_25 <= value_26)
                                value_21 = AT(uint8, value_18, value_19);
                            vector_1 = mm_cvtsi32_si128(value_20);
                            if (value_24 > value_26)
                                value_20 = value_21;
                            if (value_24 > value_25)
                                value_20 = value_21;
                            vector_2 = mm_cvtsi32_si128(AT(uint8, value_17, value_19));
                            buffer_1[0] = mm_cvtsi128_si32(mm_sub_epi8(
                                mm_shufflelo_epi16(mm_unpacklo_epi8(vector_2, vector_2), 0),
                                mm_insert_epi8(mm_insert_epi8(mm_insert_epi8(vector_1, value_22, 1), value_23, 2), value_20, 3)));
                            value_27 = value_19;
                            for (j = 0; j != 4; ++j) {
                                value_28 = *((uint8 *)buffer_1 + j);
                                AT(uint8, wide_4, value_27) = value_28;
                                *((uint64 *)buffer_2 + j) += abs8(value_28);
                                value_27 += value_14;
                            }
                            ++value_19;
                        } while (value_19 != (value_14 == 0) + value_14);
                        value_29 = *(uint64 *)&buffer_2[0];
                    } else {
                        value_29 = 0;
                    }
                    value_30 = 8;
                    text_1 = (char *)buffer_2;
                    do {
                        if (*(uint64 *)((char *)buffer_2 + value_30) < value_29) {
                            value_29 = *(uint64 *)((char *)buffer_2 + value_30);
                            text_1 = (char *)buffer_2 + value_30;
                        }
                        value_30 += 8;
                    } while (value_30 != 32);
                    *(uint8 *)(wide_3 + i * value_33) = ((text_1 - (char *)buffer_2) >> 3) + 1;
                    memcpy_import();
                }
            }
            compress_png_image_data(buffer_2, wide_3, *((uint64 *)&wide_3 + 1) - wide_3);
            assign_bytes_to_vector(&wide_3, 0, 0, 0);
            operator_new_2 = (uint64 *)operator_new(8);
            pointer_2 = (uint64 *)pointer_3;
            *pointer_3 = (int64)operator_new_2;
            pointer_2[2] = (uint64)(operator_new_2 + 1);
            *operator_new_2 = 0xA1A0A0D474E5089LL;
            pointer_2[1] = (uint64)(operator_new_2 + 1);
            reserve_byte_vector(pointer_2, *((uint64 *)&buffer_2[0] + 1) - *(uint64 *)&buffer_2[0] + 64LL);
            value_31 = 0;
            buffer_1[0] = swap_bytes32(value_38);
            buffer_1[1] = swap_bytes32(value_39);
            buffer_1[2] = 520;
            append_png_chunk_checksum(pointer_2, aIhdr, buffer_1, 13);
            append_png_chunk_checksum(pointer_2, aIdat, *(int64 *)&buffer_2[0], *((uint64 *)&buffer_2[0] + 1) - *(uint64 *)&buffer_2[0]);
            append_png_chunk_checksum(pointer_2, aIend, 0, 0);
            if (*(uint64 *)&buffer_2[0]) {
                *((uint64 *)&buffer_2[0] + 1) = *(uint64 *)&buffer_2[0];
                operator_delete();
            }
            if ((uint64)wide_2) {
                *((uint64 *)&wide_2 + 1) = wide_2;
                operator_delete();
            }
            if ((uint64)wide_4) {
                *((uint64 *)&wide_4 + 1) = wide_4;
                operator_delete();
            }
            if ((uint64)wide_3) {
                *((uint64 *)&wide_3 + 1) = wide_3;
                operator_delete();
            }
            return pointer_2;
        } else {
            value_1 = pointer_1[1] - (uint64)result;
            u32_array = allocate_u32_array((int64)(pointer_1 + 2), arg_1);
            value_2 = u32_array + value_1;
            result = (uint64 *)(u32_array + 4 * value_3);
            value_4 = *pointer_1;
            value_5 = pointer_1[1];
            value_6 = value_2;
            if (value_5 != *pointer_1) {
                value_6 = value_2;
                do {
                    value_7 = *(uint32 *)(value_5 - 4);
                    value_5 -= 4;
                    *(uint32 *)(value_6 - 4) = value_7;
                    value_6 -= 4;
                } while (value_5 != value_4);
            }
            *pointer_1 = value_6;
            pointer_1[1] = value_2;
            pointer_1[2] = (int64)result;
            if (value_4)
                return (uint64 *)operator_delete();
        }
    }
    return result;
}

// Computes the CRC-32 of a PNG chunk and appends it.
int64 append_png_chunk_checksum(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 i, value_6;
    int value_1;
    uint32 value_2, value_3, value_8, value_9;
    bool value_4;
    uint64 value_5, value_7;
    uint32 value_10, value_11;
    uint32 buffer_1[256];
    char buffer_2[40];

    for (i = 0; i != 256; ++i) {
        value_1 = 8;
        value_2 = i;
        do {
            value_3 = value_2 >> 1;
            value_4 = (value_2 & 1) == 0;
            value_2 = (value_2 >> 1) ^ 0xEDB88320;
            if (value_4)
                value_2 = value_3;
            --value_1;
        } while (value_1);
        buffer_1[i] = value_2;
    }
    value_10 = swap_bytes32(arg_3);
    insert_range_into_vector(pointer_1, pointer_1[1], &value_10, &value_11, 4);
    value_5 = pointer_1[1] - *pointer_1;
    insert_range_into_vector(pointer_1, pointer_1[1], arg_1, arg_1 + 4, 4);
    insert_range_into_vector(pointer_1, pointer_1[1], arg_2, arg_2 + arg_3, arg_3);
    value_6 = pointer_1[1];
    value_7 = value_6 - *pointer_1;
    value_8 = 0;
    if (value_5 < value_7) {
        value_9 = -1;
        do
            value_9 = buffer_1[(uint8)(value_9 ^ *(uint8 *)(*pointer_1 + value_5++))] ^ (value_9 >> 8);
        while (value_5 < value_7);
        value_8 = ~value_9;
    }
    value_11 = swap_bytes32(value_8);
    return insert_range_into_vector(pointer_1, value_6, &value_11, buffer_2, 4);
}

// Adds bits to the deflate bit buffer and writes out full bytes.
void write_deflate_bits(int64 operator_new_2, uint32 arg_1, int arg_2) {
    int value_1, value_3, value_9;
    uint64 value_2, value_4, value_7;
    int64 value_5, value_6, operator_new_3, operator_new_4, operator_new_5;
    char value_8;
    int64 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    int64 *pointer_6;

    value_1 = AT(uint32, operator_new_2, 16);
    value_2 = AT(uint64, operator_new_2, 8) | ((uint64)arg_1 << value_1);
    AT(uint64, operator_new_2, 8) = value_2;
    value_3 = value_1 + arg_2;
    AT(uint32, operator_new_2, 16) = value_3;
    if (value_3 >= 8) {
        operator_new_5 = operator_new_2;
        do {
            pointer_1 = *(int64 **)operator_new_2;
            pointer_2 = *(uint8 **)(*(uint64 *)operator_new_2 + 8LL);
            value_4 = *(uint64 *)(*(uint64 *)operator_new_2 + 16LL);
            if ((uint64)pointer_2 >= value_4) {
                pointer_6 = *(int64 **)operator_new_2;
                pointer_3 = (uint8 *)*pointer_1;
                pointer_4 = (uint8 *)(pointer_2 - pointer_3);
                value_6 = pointer_2 - pointer_3 + 1;
                if (value_6 < 0) {
                    throw_vector_length_error_byte();
                    __debugbreak();
                }
                value_7 = value_4 - (uint64)pointer_3;
                if (2 * value_7 > value_6)
                    value_6 = 2 * value_7;
                if (value_7 >= 0x3FFFFFFFFFFFFFFFLL)
                    value_6 = 0x7FFFFFFFFFFFFFFFLL;
                if (value_6)
                    operator_new_3 = operator_new(value_6);
                else
                    operator_new_3 = 0;
                pointer_4[operator_new_3] = value_2;
                if (pointer_2 == pointer_3) {
                    operator_new_4 = (int64)&pointer_4[operator_new_3];
                    pointer_1 = pointer_6;
                } else {
                    pointer_5 = &pointer_4[operator_new_3 - 1];
                    do {
                        value_8 = *--pointer_2;
                        *pointer_5-- = value_8;
                    } while (pointer_2 != pointer_3);
                    pointer_1 = pointer_6;
                    pointer_2 = (uint8 *)*pointer_6;
                    operator_new_4 = operator_new_3;
                }
                value_5 = (int64)&pointer_4[operator_new_3 + 1];
                *pointer_1 = operator_new_4;
                pointer_1[1] = value_5;
                pointer_1[2] = operator_new_3 + value_6;
                if (pointer_2)
                    operator_delete();
                operator_new_2 = operator_new_5;
            } else {
                *pointer_2 = value_2;
                value_5 = (int64)(pointer_2 + 1);
            }
            pointer_1[1] = value_5;
            value_2 = AT(uint64, operator_new_2, 8) >> 8;
            AT(uint64, operator_new_2, 8) = value_2;
            value_9 = AT(uint32, operator_new_2, 16);
            AT(uint32, operator_new_2, 16) = value_9 - 8;
        } while (value_9 > 15);
    }
}

// Assigns Huffman codes to the 286 literal symbols from their lengths.
int64 build_literal_huffman_codes(int64 arg_1) {
    int64 result, i;
    int value_1, value_2, value_4, value_5;
    uint32 value_3;

    LOW32(result) = 1;
    value_1 = 0;
    value_2 = 0;
    do {
        for (i = 0; i != 286; ++i) {
            if ((uint32)result == *(uint8 *)(arg_1 + i + 1144)) {
                value_3 = 0;
                value_4 = value_1;
                value_5 = 0;
                do
                    value_5 |= _bittest(&value_2, value_3++) << value_4;
                while (value_4-- != 0);
                *(uint16 *)(arg_1 + 2 * i + 1430) = value_5;
                ++value_2;
            }
        }
        result = (uint32)(result + 1);
        value_2 *= 2;
        ++value_1;
    } while ((uint32)result != 16);
    return result;
}

// Assigns Huffman codes to the 30 distance symbols from their lengths.
int64 build_distance_huffman_codes(int64 arg_1) {
    int64 result, i;
    int value_1, value_2, value_4, value_5;
    uint32 value_3;

    LOW32(result) = 1;
    value_1 = 0;
    value_2 = 0;
    do {
        for (i = 0; i != 30; ++i) {
            if ((uint32)result == *(uint8 *)(arg_1 + i + 120)) {
                value_3 = 0;
                value_4 = value_1;
                value_5 = 0;
                do
                    value_5 |= _bittest(&value_2, value_3++) << value_4;
                while (value_4-- != 0);
                *(uint16 *)(arg_1 + 2 * i + 150) = value_5;
                ++value_2;
            }
        }
        result = (uint32)(result + 1);
        value_2 *= 2;
        ++value_1;
    } while ((uint32)result != 16);
    return result;
}

// Assigns Huffman codes to the 19 code length symbols.
int64 build_length_code_huffman_codes(int64 arg_1) {
    int64 result, i;
    int value_1, value_2, value_4, value_5;
    uint32 value_3;

    LOW32(result) = 1;
    value_1 = 0;
    value_2 = 0;
    do {
        for (i = 0; i != 19; ++i) {
            if ((uint32)result == *(uint8 *)(arg_1 + i + 76)) {
                value_3 = 0;
                value_4 = value_1;
                value_5 = 0;
                do
                    value_5 |= _bittest(&value_2, value_3++) << value_4;
                while (value_4-- != 0);
                *(uint16 *)(arg_1 + 2 * i + 96) = value_5;
                ++value_2;
            }
        }
        result = (uint32)(result + 1);
        value_2 *= 2;
        ++value_1;
    } while ((uint32)result != 16);
    return result;
}

// Probably: samples pixels across the captured screen and returns whether a count stays below 385.
bool check_screen_capture_samples(int64 arg_1) {
    uint32 value_1, value_4;
    int value_2, value_3, value_5, value_6;
    int64 value_7;
    bool value_8;

    value_1 = 45;
    value_2 = 0;
    do {
        value_3 = 30 * (value_1 >> 7);
        value_4 = 60;
        value_5 = 1920;
        value_6 = 3840;
        do {
            value_7 = ((16 * (uint8)value_1) & 0x70 | (((value_1 >> 3) & 1) << 8) | (32 * (value_1 & 0x30)) | (((value_1 >> 6) & 1) << 11) |
                       (((value_1 >> 3) & 1) << 12) | (((value_1 >> 6) & 1) << 14)) ^
                      ((((value_4 >> 6) & 1) << 10) | (((value_4 >> 4) & 1) << 9) | value_5 & 0x180 | value_6 & 0x800 |
                       (((value_4 >> 4) & 1) << 13) | (((value_4 >> 6) & 1) << 15));
            mm_clflush((const void *)(value_7 + arg_1 + ((uint64)(value_3 + (value_4 >> 7)) << 16)));
            mm_mfence();
            value_2 += (uint8)(-3 * *(uint8 *)(value_7 + arg_1 + ((uint64)(value_3 + (value_4 >> 7)) << 16) + 3)) < 4u;
            value_4 += 120;
            value_5 += 3840;
            value_6 += 7680;
        } while (value_4 != 3900);
        value_8 = value_1 < 0x816;
        value_1 += 90;
    } while (value_8);
    return value_2 < 385;
}

// Probably: copies the tiled screen pixels into rows with vector instructions.
uint64 detile_screen_capture(int64 arg_1, char arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_15, value_16, value_17, value_18, value_19, value_20;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_14;
    uint64 value_7, value_8, value_11, value_12, result, value_14;
    int16 value_9, value_10;
    Vec128 vector_12, vector_13;
    bool value_13;

    value_1 = arg_3 + 7680;
    value_2 = 0;
    si128 = mm_load_si128((const Vec128 *)&textures_block_16b950);
    vector_1 = mm_load_si128((const Vec128 *)&textures_block_16b8c0);
    vector_2 = mm_load_si128((const Vec128 *)&textures_block_16baf0);
    vector_3 = mm_load_si128((const Vec128 *)&textures_block_16be10);
    vector_4 = mm_load_si128((const Vec128 *)&textures_block_16b390);
    value_18 = arg_1;
    do {
        value_17 = 30 * value_2;
        value_19 = value_2;
        value_3 = (uint32)(2160 - ((uint32)value_2 << 7));
        if ((int)value_3 >= 128)
            value_3 = 128;
        value_14 = value_3;
        value_4 = value_1;
        value_20 = arg_1;
        value_5 = 0;
        do {
            value_16 = value_5;
            value_6 = value_18 + ((value_5 + value_17) << 16);
            value_7 = -64;
            do {
                mm_clflush((const void *)(value_7 + arg_1 + 64));
                value_7 += 64LL;
            } while (value_7 < 0xFFC0);
            mm_mfence();
            value_15 = value_4;
            value_8 = 0;
            do {
                value_9 = 0;
                value_10 = 0;
                value_11 = 0;
                do {
                    value_12 = ((16 * (uint8)value_8) & 0x40 | ((((uint32)value_8 >> 3) & 1) << 8) | (32 * (value_8 & 0x30)) |
                                ((((uint32)value_8 >> 6) & 1) << 11) | ((((uint32)value_8 >> 3) & 1) << 12) |
                                ((((uint32)value_8 >> 6) & 1) << 14)) ^
                               ((((((uint32)value_11 >> 4) & 1) << 9) | value_9 & 0x180 | value_10 & 0x800) +
                                ((uint32)value_11 >> 6 << 10) + ((((uint32)value_11 >> 4) & 1) << 13) + ((uint32)value_11 >> 6 << 15));
                    vector_5 = mm_load_si128((const Vec128 *)(value_6 + value_12));
                    vector_6 = mm_load_si128((const Vec128 *)(value_6 + value_12 + 16));
                    vector_7 = mm_load_si128((const Vec128 *)(value_6 + value_12 + 32));
                    vector_8 = mm_load_si128((const Vec128 *)(value_6 + value_12 + 48));
                    if (arg_2) {
                        vector_9 = mm_or_si128(
                            mm_and_si128(
                                mm_srli_epi32(mm_add_epi32(mm_shuffle_epi32(mm_hadd_epi32(mm_add_epi32(mm_and_si128(vector_6, si128),
                                                                                                       mm_and_si128(vector_5, si128)),
                                                                                          mm_add_epi32(mm_and_si128(vector_8, si128),
                                                                                                       mm_and_si128(vector_7, si128))),
                                                                            216),
                                                           vector_1),
                                              2u),
                                si128),
                            mm_and_si128(
                                mm_add_epi32(
                                    mm_slli_epi32(
                                        mm_shuffle_epi32(mm_hadd_epi32(mm_add_epi32(mm_and_si128(mm_srli_epi32(vector_6, 0xAu), vector_2),
                                                                                    mm_and_si128(mm_srli_epi32(vector_5, 0xAu), vector_2)),
                                                                       mm_add_epi32(mm_and_si128(mm_srli_epi32(vector_8, 0xAu), vector_2),
                                                                                    mm_and_si128(mm_srli_epi32(vector_7, 0xAu), vector_2))),
                                                         216),
                                        8u),
                                    vector_3),
                                vector_4));
                    } else {
                        vector_10 = mm_avg_epu8(vector_5, vector_6);
                        vector_11 = mm_avg_epu8(vector_7, vector_8);
                        vector_12 = (Vec128)mm_unpacklo_epi64(vector_10, vector_11);
                        vector_13 = (Vec128)mm_unpackhi_epi64(vector_10, vector_11);
                        vector_9 =
                            mm_avg_epu8((Vec128)mm_shuffle_ps(vector_12, vector_13, 221), (Vec128)mm_shuffle_ps(vector_12, vector_13, 136));
                    }
                    vector_14 = mm_shuffle_epi32(vector_9, 216);
                    *(uint64 *)(value_4 + 2 * value_11 - 7680) = vector_14.m128i_i64[0];
                    *(uint64 *)(value_4 + 2 * value_11) = mm_extract_epi64(vector_14, 1);
                    result = value_11 + 4;
                    value_10 += 256;
                    value_9 += 128;
                    value_13 = value_11 < 0x7C;
                    value_11 += 4LL;
                } while (value_13);
                value_8 += 4LL;
                value_4 += 15360;
            } while (value_8 < value_14);
            ++value_5;
            arg_1 += 0x10000;
            value_4 = value_15 + 256;
        } while (value_16 != 29);
        value_2 = value_19 + 1;
        arg_1 = value_20 + 1966080;
        value_1 += 491520;
    } while (value_19 != 16);
    return result;
}

// Converts a 1920x1080 capture into three bytes per pixel through lookup tables.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
int64 tonemap_capture_to_rgb(uint8 *pointer_1, int arg_1, double amount_1) {
    char value_1, value_2;
    uint64 malloc_2, malloc_3, malloc_4, malloc_5, value_8;
    int64 value_3, i, j, value_4, value_5, value_9, value_10, k;
    Vec128 vector_1, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_20, vector_21, vector_22, vector_23, vector_24;
    float amount_2, amount_5, amount_6;
    Vec128 si128, vector_2, vector_3, vector_4, vector_5, vector_16, vector_17, vector_18, vector_19, vector_25, vector_26;
    double amount_3, amount_4;
    Vec128 vector_12, vector_13, vector_14, vector_15;
    uint32 value_6, value_7;
    int value_11;
    float *pointer_2;
    uint8 *pointer_3;

    value_1 = arg_1;
    value_2 = 1;
    if (arg_1 && (malloc_2 = malloc(40964)) != 0) {
        malloc_3 = malloc_2;
        value_11 = arg_1;
        value_3 = 0;
        malloc_4 = malloc_2;
        do {
            vector_1.m128d_f64[0] = (double)(int)value_3 / *(double *)&textures_long_16d1f0;
            import_thunk_math_250();
            vector_1.m128d_f64[0] = AS_DOUBLE(*(uint128 *)&mm_cmplt_sd((Vec128)(uint64)textures_long_16d300, vector_1) &
                                              AS_UINT64(vector_1.m128d_f64[0] + *(double *)&textures_long_16d160)) /
                                    (vector_1.m128d_f64[0] * *(double *)&textures_long_16d298 + *(double *)&textures_long_16d318);
            import_thunk_math_250();
            amount_2 = vector_1.m128d_f64[0] * *(double *)&textures_long_16d168 / *(double *)&textures_long_16d220;
            pointer_2 = (float *)&textures_data_19e380;
            malloc_5 = malloc_4;
            for (i = 0; i != 3; ++i) {
                for (j = 0; j != 3; ++j)
                    *(float *)(malloc_5 + 4 * j) = pointer_2[j] * amount_2;
                malloc_5 += 12288LL;
                pointer_2 += 3;
            }
            ++value_3;
            malloc_4 += 12LL;
        } while (value_3 != 1024);
        si128 = mm_load_si128((const Vec128 *)&block_16b7d0);
        vector_2 = mm_load_si128((const Vec128 *)&block_16b670);
        value_4 = 36865;
        vector_3 = mm_load_si128((const Vec128 *)&textures_block_16b420);
        vector_25 = mm_shuffle_epi32(vector_3, 160);
        vector_26 = mm_shuffle_epi32(vector_3, 245);
        value_1 = value_11;
        do {
            vector_17 = vector_2;
            vector_4 = mm_xor_si128(vector_2, (Vec128)block_16c1e0);
            vector_5 = mm_cmpgt_epi32(mm_load_si128(&vector_25), mm_shuffle_epi32(vector_4, 160));
            vector_18 = vector_4;
            vector_19 = mm_cmpeq_epi32(mm_shuffle_epi32(vector_4, 245), vector_26);
            vector_20 = (Vec128)mm_and_si128(vector_5, vector_19);
            vector_16 = si128;
            vector_6 = mm_mul_pd(mm_cvtepi32_pd(si128), (Vec128)textures_block_16c050);
            vector_7 = mm_mul_pd(vector_6, vector_6);
            vector_8 = mm_div_pd(mm_mul_pd(mm_add_pd(mm_mul_pd(vector_7, (Vec128)textures_block_16b9f0), (Vec128)block_16bed0), vector_7),
                                 mm_add_pd(vector_7, (Vec128)block_16bed0));
            vector_24 = vector_8;
            vector_22 = mm_mul_pd(vector_8, (Vec128)textures_block_16bb90);
            vector_21 = mm_and_pd(mm_cmpnle_pd(vector_8, (Vec128)textures_block_16bf90), vector_20);
            import_thunk_math_250();
            vector_23 = vector_8;
            vector_9 = mm_unpackhi_pd(vector_24, vector_24);
            import_thunk_math_250();
            vector_10 = mm_mul_pd(mm_blendv_pd(vector_22,
                                               mm_add_pd(mm_mul_pd(mm_unpacklo_pd(vector_23, vector_9), (Vec128)textures_block_16b200),
                                                         (Vec128)textures_block_16b960),
                                               vector_21),
                                  (Vec128)textures_block_16c1a0);
            if ((mm_cvtsi128_si32(mm_load_si128((const Vec128 *)&vector_20)) & 1) != 0) {
                amount_3 = mm_cmplt_sd((Vec128)(uint64)textures_long_16d360, vector_10).m128d_f64[0];
                *(uint8 *)(malloc_3 + value_4 - 1) =
                    (int)AS_DOUBLE(~*(uint64 *)&amount_3 & AS_UINT64(vector_10.m128d_f64[0] + *(double *)&long_16d1c8) |
                                   *(uint64 *)&amount_3 & textures_long_16d360);
            }
            if ((mm_extract_epi8(mm_and_si128(mm_load_si128(&vector_19),
                                              mm_cmpgt_epi32(mm_load_si128((const Vec128 *)&textures_block_16b420), vector_18)),
                                 8) &
                 1) != 0) {
                vector_11.m128d_f64[0] = mm_unpackhi_pd(vector_10, vector_10).m128d_f64[0];
                amount_4 = mm_cmplt_sd((Vec128)(uint64)textures_long_16d360, vector_11).m128d_f64[0];
                AT(uint8, malloc_3, value_4) =
                    (int)AS_DOUBLE(~*(uint64 *)&amount_4 & AS_UINT64(vector_11.m128d_f64[0] + *(double *)&long_16d1c8) |
                                   *(uint64 *)&amount_4 & textures_long_16d360);
            }
            vector_2 = mm_add_epi64(mm_load_si128(&vector_17), (Vec128)block_16b5c0);
            si128 = mm_add_epi32(mm_load_si128(&vector_16), (Vec128)block_16b210);
            value_4 += 2;
        } while (value_4 != 40963);
        value_2 = 0;
    } else {
        malloc_3 = 0;
    }
    value_5 = 0;
    vector_12 = (Vec128)(uint32)int_16c540;
    vector_13.m128_i32[0] = 0;
    amount_5 = *(float *)&int_16c654;
    amount_6 = *(float *)&int_16c700;
    pointer_3 = pointer_1;
    do {
        value_6 = *(uint32 *)&pointer_1[4 * value_5];
        if (value_2) {
            if (value_1) {
                *pointer_3 = value_6 >> 2;
                pointer_3[1] = value_6 >> 12;
                value_7 = value_6 >> 22;
            } else {
                *(uint16 *)pointer_3 = value_6;
                value_7 = HIGH16(value_6);
            }
            pointer_3[2] = value_7;
        } else {
            value_8 = malloc_3 + 12LL * (value_6 & 0x3FF);
            value_9 = malloc_3 + 12LL * ((value_6 >> 10) & 0x3FF) + 12288;
            value_10 = malloc_3 + 12LL * ((value_6 >> 20) & 0x3FF) + 24576;
            for (k = 0; k != 3; ++k) {
                vector_14 = (Vec128) * (uint32 *)(value_8 + 4 * k);
                vector_14.m128_f32[0] = (float)(vector_14.m128_f32[0] + *(float *)(value_9 + 4 * k)) + *(float *)(value_10 + 4 * k);
                vector_15 = vector_12;
                vector_15.m128_f32[0] = fminf(vector_12.m128_f32[0], vector_14.m128_f32[0]);
                pointer_3[k] =
                    *(uint8 *)(malloc_3 +
                               (int)(float)((float)(fsqrt(mm_andnot_ps(mm_cmplt_ss(vector_14, vector_13), vector_15).m128_f32[0]) *
                                                    amount_5) +
                                            amount_6) +
                               36864);
            }
        }
        ++value_5;
        pointer_3 += 3;
    } while (value_5 != 2073600);
    return free();
}
#endif

// Computes where a block lies in a tiled texture from swizzle patterns.
int64 compute_tiled_texture_offset(uint32 arg_1, int arg_2, uint32 arg_3, uint32 arg_4, uint32 arg_5, uint32 arg_6) {
    uint32 value_1, value_2, value_4, value_8, value_10, value_12, value_14, value_15, value_16, value_21, value_22, value_24, value_25,
        value_26;
    uint32 value_33, value_36;
    uint64 value_3, value_11, value_13, value_18, value_20, value_31;
    int64 strlen_2, value_5, value_17, value_19, a5a;
    char value_6, value_9;
    int value_7, value_23, value_27, value_28, i, value_29, value_30, value_32, value_34, value_35, value_37;
    char *text_1;
    char *text_2;
    uint64 *pointer_1;
    uint64 *a6a;

    value_1 = arg_5;
    value_2 = arg_5 - 33;
    LOW32(value_3) = 0;
    if (value_2 < 0xFFFFFFE0)
        return (uint32)value_3;
    if (arg_4 > 0x4000)
        return (uint32)value_3;
    if (arg_3 > 0x4000)
        return (uint32)value_3;
    if (!arg_4)
        return (uint32)value_3;
    if (!arg_3)
        return (uint32)value_3;
    value_4 = arg_6;
    if (value_1 < arg_6)
        return (uint32)value_3;
    text_1 = aXyyxxyxyx;
    if (!arg_2)
        text_1 = aXyxxyyxyxyxyx;
    text_2 = aYyxxyxyx;
    if (!arg_2)
        text_2 = aXyxyyxyxyxyx;
    if (arg_1 == 8)
        text_2 = text_1;
    strlen_2 = strlen();
    if (strlen_2) {
        value_5 = 0;
        value_6 = 0;
        do
            value_6 += text_2[value_5++] == 120;
        while (strlen_2 != value_5);
    } else {
        value_6 = 0;
    }
    value_7 = 0;
    value_8 = 1 << value_6;
    value_9 = strlen_2 - value_6;
    value_10 = 1 << (strlen_2 - value_6);
    value_35 = 4 << value_6;
    value_34 = 4 << (strlen_2 - value_6);
    value_11 = (uint64)arg_1 << strlen_2;
    value_12 = value_1 - value_4;
    if (value_1 <= value_4) {
    LABEL_24:
        LOW32(value_3) = 0;
        value_13 = 0;
    LABEL_25:
        pointer_1 = a6a;
        if (value_1) {
            value_14 = value_8 - 1;
            value_15 = value_10 - 1;
            value_16 = value_1 - 1;
            value_3 = value_11;
            do {
                value_17 = (value_14 + (((arg_3 >> value_16 == 0) + (arg_3 >> value_16) + 3) >> 2)) >> value_6;
                value_18 = value_13;
                value_19 = (value_15 + (((arg_4 >> value_16 == 0) + (arg_4 >> value_16) + 3) >> 2)) >> value_9;
                value_20 = value_17 * value_19 * value_3;
                value_13 += value_20;
            } while (value_16-- != 0);
            *(uint32 *)a5a = (arg_3 == 0) + arg_3;
            AT(uint32, a5a, 4) = (arg_4 == 0) + arg_4;
            AT(uint64, a5a, 8) = value_18;
            AT(uint64, a5a, 16) = value_20;
            AT(uint32, a5a, 24) = value_35 * value_17;
            AT(uint32, a5a, 28) = value_34 * value_19;
            AT(uint64, a5a, 32) = 0;
            LOW8(value_3) = 1;
            value_13 = value_18 + value_20;
            pointer_1 = a6a;
        }
        *pointer_1 = value_13;
        LOW8(value_3) = value_3 & 1;
        return (uint32)value_3;
    }
    LOW8(value_7) = arg_2 == 0;
    while (((arg_3 >> value_4 == 0) + (arg_3 >> value_4) + 3) >> 2 > value_8 >> 1 || value_12 > 4 * value_7 + 8 ||
           ((arg_4 >> value_4 == 0) + (arg_4 >> value_4) + 3) >> 2 > value_10) {
        ++value_4;
        --value_12;
        if (value_4 == value_1)
            goto LABEL_24;
    }
    LOW32(value_3) = 0;
    value_33 = 0x40 / arg_1;
    if (value_4 >= value_1) {
        value_1 = value_4;
        value_13 = value_11;
        goto LABEL_25;
    }
    value_31 = value_11;
    value_37 = 4 * value_7 + 7;
    value_32 = 0;
    value_21 = value_4;
    while (1) {
        value_36 = value_21;
        value_22 = value_37 + value_4 - value_21;
        value_23 = 16 << (value_37 + value_4 - value_21);
        value_24 = value_22 << 8;
        if (value_22 >= 7)
            value_24 = value_23;
        value_25 = value_24 >> 8;
        value_26 = 0;
        value_27 = 0;
        value_28 = 0;
        for (i = 0; i != 8; ++i) {
            value_28 |= _bittest((const int *)&value_25, value_26) << i;
            value_27 |= _bittest((const int *)&value_25, (uint8)(value_26 + 1)) << i;
            value_26 += 2;
        }
        value_29 = value_33 * value_27;
        if (value_29 + (((arg_3 >> value_36 == 0) + (arg_3 >> value_36) + 3) >> 2) > value_8 ||
            (((arg_4 >> value_36 == 0) + (arg_4 >> value_36) + 3) >> 2) + 4 * value_28 > value_10)
            break;
        if (!value_36) {
            *(uint32 *)a5a = (arg_3 == 0) + arg_3;
            AT(uint32, a5a, 4) = (arg_4 == 0) + arg_4;
            AT(uint64, a5a, 8) = 0;
            AT(uint64, a5a, 16) = value_31;
            AT(uint32, a5a, 24) = value_35;
            value_30 = value_34;
            AT(uint32, a5a, 28) = value_34;
            AT(uint32, a5a, 32) = 4 * value_29;
            AT(uint32, a5a, 36) = 16 * value_28;
            LOW8(value_30) = 1;
            value_32 = value_30;
        }
        value_21 = value_36 + 1;
        if (value_36 + 1 >= value_1) {
            value_1 = value_4;
            value_11 = value_31;
            value_13 = value_31;
            LOW32(value_3) = value_32;
            goto LABEL_25;
        }
    }
    LOW32(value_3) = 0;
    return (uint32)value_3;
}

// Unpacks one 16-byte BC7 block into 16 pixels.
uint128 *decode_bc7_block(int128 *pointer_1, uint128 *pointer_2) {
    int value_1, value_12, value_14, value_16, value_17, bc7_block_bits, value_19, value_23, value_26, value_33, value_35, bc7_anchor_mask,
        value_39, value_40;
    int value_41, value_42, value_43, value_44, value_49, value_51, value_52, value_53, value_66, value_68;
    uint32 value_2, value_15, value_18, value_24, value_27, value_31, value_32, value_34, value_48, value_55, value_63, value_76;
    uint64 value_3, value_4, value_6, value_25, value_28, value_29, value_36;
    uint8 value_5, value_7, value_50, value_57, value_61, value_65;
    int64 value_8, value_9, value_11, value_20, value_22, value_37, value_38, i, m, n, j, k, ii, value_45;
    int64 jj, value_47, value_60, value_62, kk, value_64, value_67, value_69, value_70, value_71, value_72, value_73, value_74, value_75;
    int64 savedregs;
    int32 value_10, value_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    char value_21, value_30, value_46, value_54;
    bool value_56, value_58, value_59;
    Vec128 si128;
    uint128 *result;
    int128 *pointer_3;
    uint8 *pointer_4;
    int64 *pointer_5;
    char *text_1;
    uint8 *pointer_6;
    char *text_2;
    char *text_3;
    uint8 *pointer_7;
    uint128 buffer_1[2];
    uint128 buffer_2[2];
    uint128 *pointer_8;
    uint8 buffer_3[57];
    uint8 *pointer_9;
    uint8 buffer_4[4];
    int64 *pointer_10;
    uint8 buffer_5[44];

    wide_8 = *pointer_1;
    result = (uint128 *)wide_8;
    if ((uint8)wide_8) {
        pointer_8 = pointer_2;
        value_1 = (uint8)wide_8;
        value_2 = 0;
        LOW32(value_3) = -1;
        do {
            value_3 = (uint32)(value_3 + 1);
            value_56 = _bittest(&value_1, value_2++);
        } while (!value_56);
        value_76 = value_2;
        *(uint32 *)buffer_5 = (uint8)value_3;
        value_75 = (uint32)value_3;
        buffer_5[1] = read_bc7_block_bits((int64 *)&wide_8, textures_data_16cff8[(uint32)value_3]);
        if ((value_3 & 0xFFFFFFFE) == 4) {
            if (value_76 > 0x7FuLL) {
                value_5 = 0;
            } else {
                if (value_76 < 0x40) {
                    LOW8(value_4) = wide_8;
                    if (value_76)
                        value_4 = (*((uint64 *)&wide_8 + 1) << -(char)value_76) | ((uint64)wide_8 >> value_76);
                } else {
                    value_4 = *((uint64 *)&wide_8 + 1) >> value_76;
                }
                value_5 = value_4 & 3;
            }
            value_76 += 2;
            buffer_5[2] = value_5;
        } else {
            value_5 = 0;
        }
        if (value_2 == 5) {
            if (value_76 > 0x7FuLL) {
                value_7 = 0;
            } else {
                if (value_76 < 0x40) {
                    LOW8(value_6) = wide_8;
                    if (value_76)
                        value_6 = (*((uint64 *)&wide_8 + 1) << -(char)value_76) | ((uint64)wide_8 >> value_76);
                } else {
                    value_6 = *((uint64 *)&wide_8 + 1) >> value_76;
                }
                value_7 = value_6 & 1;
            }
            ++value_76;
            buffer_5[3] = value_7;
        }
        LOW32(value_69) = value_2;
        value_8 = textures_data_16d010[(uint8)value_3];
        get_bc7_mode_precision(buffer_5, buffer_4);
        ((int64 (*)())memset)(&buffer_3[1], 0, 56);
        buffer_3[0] = value_8;
        wide_7 = 0;
        wide_6 = 0;
        wide_5 = 0;
        wide_4 = 0;
        wide_3 = 0;
        wide_2 = 0;
        si128 = mm_load_si128((const Vec128 *)&block_16b4c0);
        if (value_5) {
            value_9 = (uint32)value_5 - 1;
            value_10 = si128.m128i_i32[3];
            si128.m128i_i32[3] = si128.m128i_i32[value_9];
            si128.m128i_i32[value_9] = value_10;
        }
        value_73 = value_8;
        LOW32(value_72) = (2 * (uint32)value_8 == 0) + 2 * value_8;
        pointer_10 = (int64 *)value_3;
        pointer_9 = (uint8 *)(char)value_3;
        value_11 = 0;
        value_12 = value_72;
        do {
            value_71 = value_11;
            value_13 = si128.m128i_i32[value_11];
            value_14 = (uint8)buffer_4[value_13];
            if (buffer_4[value_13]) {
                value_15 = 0;
                LOW32(value_74) = 0;
                if (!value_13) {
                    LOW32(value_74) = 0;
                    if ((uint8)pointer_10 <= 7u)
                        LOW32(value_74) = textures_data_186740[(uint64)pointer_9];
                }
                value_16 = value_14 - value_74;
                value_17 = 2 * value_13;
                do {
                    bc7_block_bits = read_bc7_block_bits((int64 *)&wide_8, value_16);
                    *((uint32 *)&wide_2 + 8 * (value_15 >> 1) + (value_17 | value_15 & 1)) = bc7_block_bits << value_74;
                    ++value_15;
                } while (value_12 != value_15);
            }
            value_11 = value_71 + 1;
        } while (value_71 != 3);
        if ((uint32)value_69 == 2) {
            value_18 = value_76;
            wide_1 = wide_8;
            value_19 = value_73;
            value_20 = 32 * (((uint32)value_73 == 0) + (uint32)value_73);
            value_21 = 64 - value_76;
            value_22 = 0;
            value_23 = (int)pointer_10;
            do {
                value_24 = 0;
                if (value_18 <= 0x7F) {
                    if (value_18 < 0x40) {
                        LOW8(value_25) = wide_1;
                        if (value_18)
                            value_25 = ((uint64)wide_1 >> value_18) | (*((uint64 *)&wide_1 + 1) << value_21);
                    } else {
                        value_25 = *((uint64 *)&wide_1 + 1) >> value_18;
                    }
                    value_24 = value_25 & 1;
                }
                ++value_18;
                *(uint64 *)((char *)&wide_2 + value_22) = mm_or_si128(mm_shuffle_epi32(mm_cvtsi32_si128(value_24), 80),
                                                                      mm_loadl_epi64((const Vec128 *)((char *)&wide_2 + value_22)))
                                                              .m128i_u64[0];
                value_22 += 32;
                --value_21;
            } while (value_20 != value_22);
        } else {
            value_23 = (int)pointer_10;
            value_19 = value_73;
            if ((uint8)pointer_10 > 7u || (value_26 = 203, !_bittest(&value_26, (uint8)pointer_10))) {
            LABEL_56:
                value_37 = (uint32)(value_19 == 0) + value_19;
                pointer_3 = &wide_2;
                pointer_4 = &buffer_3[1];
                value_38 = 0;
                do {
                    for (i = 0; i != 8; ++i) {
                        if (buffer_4[(uint32)i >> 1])
                            pointer_4[i] = *((uint32 *)pointer_3 + i) << (8 - buffer_4[(uint32)i >> 1]);
                    }
                    ++value_38;
                    pointer_4 += 8;
                    pointer_3 += 2;
                } while (value_38 != value_37);
                bc7_anchor_mask = (uint16)get_bc7_anchor_mask(buffer_5);
                if (value_23 == 4) {
                    value_41 = textures_data_16bb10[2 * value_75 + 1];
                    for (j = 0; j != 16; ++j)
                        buffer_3[j + 41] = (uint32)read_bc7_block_bits((int64 *)&wide_8, value_41 - (uint32)_bittest(&bc7_anchor_mask, j))
                                           << (4 - value_41);
                    value_42 = textures_data_16bb10[2 * value_75];
                    for (k = 0; k != 16; ++k)
                        buffer_3[k + 25] = (uint32)read_bc7_block_bits((int64 *)&wide_8, value_42 - (uint32)_bittest(&bc7_anchor_mask, k))
                                           << (4 - value_42);
                } else if (value_23 == 5) {
                    value_39 = textures_data_16bb10[2 * value_75];
                    for (m = 0; m != 16; ++m)
                        buffer_3[m + 25] = (uint32)read_bc7_block_bits((int64 *)&wide_8, value_39 - (uint32)_bittest(&bc7_anchor_mask, m))
                                           << (4 - value_39);
                    value_40 = textures_data_16bb10[2 * value_75 + 1];
                    for (n = 0; n != 16; ++n)
                        buffer_3[n + 41] = (uint32)read_bc7_block_bits((int64 *)&wide_8, value_40 - (uint32)_bittest(&bc7_anchor_mask, n))
                                           << (4 - value_40);
                } else {
                    value_43 = textures_data_16bb10[2 * value_75];
                    for (ii = 0; ii != 16; ++ii)
                        buffer_3[ii + 25] = (uint32)read_bc7_block_bits((int64 *)&wide_8, value_43 - (uint32)_bittest(&bc7_anchor_mask, ii))
                                            << (4 - value_43);
                }
                value_68 = *(uint32 *)buffer_5;
                buffer_1[0] = *(uint128 *)buffer_3;
                buffer_1[1] = *(uint128 *)&buffer_3[16];
                buffer_2[0] = *(uint128 *)&buffer_3[32];
                *(uint128 *)((char *)buffer_2 + 9) = *(uint128 *)&buffer_3[41];
                value_44 = textures_data_16d010[buffer_5[0]];
                value_72 = buffer_5[0];
                pointer_9 = &textures_data_16bb10[2 * buffer_5[0]];
                wide_2 = 0;
                *(uint64 *)&wide_3 = 0;
                value_70 = *(uint32 *)buffer_5 >> 8;
                value_71 = *(uint32 *)buffer_5;
                value_67 = *(uint16 *)&buffer_5[2];
                LOW32(value_73) = value_44;
                value_69 = (uint8)(((uint8)value_44 == 0) + value_44);
                value_45 = 0;
                while (1) {
                    pointer_5 = &savedregs + value_45 - 52;
                    value_75 = value_45;
                    pointer_10 = &savedregs + value_45 - 44;
                    for (jj = 0; jj != 4; ++jj) {
                        value_74 = 2 * jj;
                        value_46 = 1;
                        text_1 = (char *)pointer_10 + 2 * jj;
                        value_47 = 0;
                        do {
                            get_bc7_mode_precision((uint8 *)&value_68, buffer_3);
                            value_48 = *((uint8 *)pointer_5 + (value_74 | value_47) + 1);
                            if ((uint8)value_71 > 7u || (value_49 = 203, !_bittest(&value_49, value_72))) {
                                value_57 = buffer_3[jj];
                                if (!value_57) {
                                LABEL_92:
                                    value_54 = -1;
                                    goto LABEL_93;
                                }
                                value_55 = value_48 >> value_57;
                                value_56 = value_57 < 8u;
                                goto LABEL_89;
                            }
                            if (!jj) {
                                value_55 = value_48 >> buffer_3[0];
                                value_56 = buffer_3[0] < 8u;
                            LABEL_89:
                                if (!value_56)
                                    LOW8(value_55) = 0;
                                value_54 = value_48 | value_55;
                                goto LABEL_93;
                            }
                            value_50 = buffer_3[jj];
                            if (!value_50)
                                goto LABEL_92;
                            value_51 = *((uint8 *)pointer_5 + value_47 + 1);
                            value_52 = (_bittest(&value_51, (uint8)(8 - buffer_3[0])) + 2 * (value_48 >> (8 - value_50))) << (7 - value_50);
                            value_53 = (uint8)value_52 >> (value_50 + 1);
                            if (value_50 >= 7u)
                                LOW8(value_53) = 0;
                            value_54 = value_52 | value_53;
                        LABEL_93:
                            text_1[value_47] = value_54;
                            value_47 = 1;
                            value_58 = (value_46 & 1) == 0;
                            value_46 = 0;
                        } while (!value_58);
                    }
                    value_45 = value_75 + 1;
                    if (value_75 + 1 == value_69) {
                        value_70 &= 0x3Fu;
                        value_59 = (uint8)value_71 != 4 || (value_71 & 0xFF000000) == 0x1000000;
                        value_60 = textures_data_16c370[value_67 & 3];
                        pointer_6 = pointer_9;
                        value_61 = pointer_9[1];
                        value_62 = 0;
                        while (1) {
                            text_2 = (char *)&textures_data_19e5c0;
                            if ((uint32)value_73 != 3) {
                                value_63 = 0;
                                if ((uint32)value_73 != 2)
                                    goto LABEL_101;
                                text_2 = aPpppTtttPpt;
                            }
                            value_63 = (*(uint32 *)&text_2[4 * value_70] >> (2 * value_62)) & 3;
                        LABEL_101:
                            text_3 = (char *)&wide_2 + 8 * value_63 + 1;
                            for (kk = 0; kk != 4; ++kk) {
                                value_64 = (value_61 != 0) & (uint8)(value_59 ^ (value_60 != kk));
                                value_65 = pointer_6[value_64];
                                pointer_7 = (uint8 *)&textures_data_16b120;
                                if (value_65 == 3)
                                    pointer_7 = (uint8 *)&textures_data_16d258;
                                if (value_65 == 2)
                                    pointer_7 = (uint8 *)&textures_data_16c664;
                                value_66 = pointer_7[(*((uint8 *)&buffer_1[1] + (uint32)(16 * value_64) + value_62 + 9) >> (4 - value_65)) &
                                                     ~(-1 << value_65)];
                                pointer_6 = pointer_9;
                                buffer_3[kk] =
                                    ((uint8)text_3[2 * kk - 1] * (64 - value_66) + value_66 * (uint32)(uint8)text_3[2 * kk] + 32) >> 6;
                            }
                            result = pointer_8;
                            *((uint32 *)pointer_8 + value_62++) =
                                (buffer_3[3] << 24) | (buffer_3[0] << 16) | (buffer_3[1] << 8) | buffer_3[2];
                            if (value_62 == 16)
                                return result;
                        }
                    }
                }
            }
            value_27 = value_76;
            value_28 = *((uint64 *)&wide_8 + 1);
            value_29 = wide_8;
            value_30 = value_76 - 64;
            value_31 = 64 - value_76;
            value_32 = 0;
            value_33 = value_72;
            do {
                value_34 = value_27 + value_32;
                value_35 = 0;
                if (value_27 + value_32 <= 0x7F) {
                    if (value_34 < 0x40) {
                        LOW8(value_36) = value_29;
                        if (value_31 != 64)
                            value_36 = (value_29 >> value_34) | (value_28 << value_31);
                    } else {
                        value_36 = value_28 >> (value_30 + (uint8)value_32);
                    }
                    value_35 = value_36 & 1;
                }
                *((uint32 *)&wide_2 + 8 * (value_32 >> 1) + (value_32 & 1)) |= value_35;
                ++value_32;
                --value_31;
            } while (value_33 != value_32);
            value_18 = value_32 + value_27;
        }
        value_76 = value_18;
        goto LABEL_56;
    }
    pointer_2[3] = 0;
    pointer_2[2] = 0;
    pointer_2[1] = 0;
    *pointer_2 = 0;
    return result;
}

// Unpacks a two-colour compressed block into 16 pixels.
int64 decode_bc1_color_block_67013(uint16 *pointer_1, int64 arg_1) {
    char value_1, value_3;
    uint32 value_2, value_4, value_5, value_7, value_11, value_12, value_13;
    int64 result, i, j;
    int value_6, value_8, value_9, value_10;
    Vec128 vector_1;
    uint32 buffer_1[3];
    uint32 buffer_2[3];
    int buffer_3[3];
    uint32 buffer_4[3];

    value_1 = *(uint8 *)pointer_1;
    value_2 = *pointer_1;
    value_3 = *((uint8 *)pointer_1 + 2);
    value_4 = *((uint8 *)pointer_1 + 3);
    value_5 = pointer_1[1];
    result = *((uint32 *)pointer_1 + 1);
    value_6 = (*((uint8 *)pointer_1 + 1) >> 5) | *((uint8 *)pointer_1 + 1) & 0xF8;
    buffer_1[0] = value_6;
    buffer_1[1] = (((value_2 >> 5) & 0x3F) >> 4) + 4 * ((value_2 >> 5) & 0x3F);
    value_13 = ((uint8)(value_1 & 0x1F) >> 2) + 8 * (value_1 & 0x1F);
    buffer_1[2] = value_13;
    value_7 = (value_4 >> 5) | value_4 & 0xFFFFFFF8;
    buffer_4[0] = value_7;
    buffer_4[1] = (((value_5 >> 5) & 0x3F) >> 4) + 4 * ((value_5 >> 5) & 0x3F);
    value_8 = ((uint8)(value_3 & 0x1F) >> 2) + 8 * (value_3 & 0x1F);
    buffer_4[2] = value_8;
    for (i = 0; i != 3; ++i) {
        value_9 = buffer_1[i];
        if (value_2 <= value_5) {
            value_12 = 0;
            value_11 = (uint32)(buffer_4[i] + value_9) >> 1;
        } else {
            value_10 = buffer_4[i];
            value_11 = (value_10 + 2 * value_9 + 1) / 3u;
            value_12 = (value_9 + 2 * value_10 + 1) / 3u;
        }
        buffer_2[i] = value_11;
        buffer_3[i] = value_12;
    }
    vector_1 = mm_or_si128(
        mm_insert_epi32(mm_load_si128((const Vec128 *)&textures_block_16bee0), buffer_3[2], 3),
        mm_or_si128(mm_or_si128(mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(value_13), value_8, 1), buffer_2[2], 2),
                                                buffer_3[1] << 8, 3),
                                mm_insert_epi32(
                                    mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(value_6 << 16),
                                                                    ((((value_5 >> 5) & 0x3F) >> 4) + 4 * ((value_5 >> 5) & 0x3F)) << 8, 1),
                                                    buffer_2[0] << 16, 2),
                                    ((uint8)(value_2 <= value_5) << 24) - 0x1000000, 3)),
                    mm_shuffle_epi8(mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128((((value_2 >> 5) & 0x3F) >> 4) +
                                                                                                     4 * ((value_2 >> 5) & 0x3F)),
                                                                                    value_7, 1),
                                                                    buffer_2[1], 2),
                                                    buffer_3[0], 3),
                                    (Vec128)textures_block_16c060)));
    for (j = 0; j != 32; j += 2)
        *(uint32 *)(arg_1 + 2 * j) = vector_1.m128i_i32[((uint32)result >> j) & 3];
    return result;
}

// Decodes the BC7 block at a given column and row.
int64 decode_surface_bc7_block(int64 arg_1, int arg_2, int arg_3, int64 arg_4) {
    int64 value_1;
    int value_2;

    value_1 = arg_3;
    value_2 = *(uint32 *)arg_1 + 6;
    if (*(uint32 *)arg_1 + 3 >= 0)
        value_2 = *(uint32 *)arg_1 + 3;
    return (int64)decode_bc7_block((int128 *)(AT(uint64, arg_1, 8) + 16 * (value_1 * (value_2 >> 2) + arg_2)), (uint128 *)arg_4);
}

// Forwards to the tiled offset calculation with a size flag.
int64 compute_block_swizzle_offset(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return interleave_swizzle_bits(arg_1, arg_2, arg_3, (uint32)arg_4 == 8, arg_5);
}

// Builds a tiled address by interleaving coordinate bits.
int64 interleave_swizzle_bits(uint32 arg_1, uint32 arg_2, uint32 arg_3, char arg_4, int arg_5) {
    int value_1, value_2, value_3, value_4;
    uint32 value_5;

    value_4 = 2 * arg_5 + 4;
    LOW8(value_3) = arg_4;
    value_5 = 2;
    do {
        value_1 |=
            (_bittest((const int *)&arg_1, value_3 + value_5) << (value_2 + 1)) | (_bittest((const int *)&arg_2, value_5) << value_2);
        ++value_5;
        value_2 += 2;
    } while (value_4 != value_5);
    return (((arg_2 >> value_4) * (arg_3 >> (value_4 | arg_4)) + (arg_1 >> (value_4 | arg_4))) << (value_4 | arg_4) << value_4) + value_1;
}

// Reads and checks the table of a PS5 texture store.
int64 *open_texture_store(int64 *pointer_1, uint64 *pointer_2, int64 (*pointer_3)(int64, int64, uint64, uint64), int64 arg_1,
                          void (*arg_2)(void)) {
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_11, value_12, value_13, value_15, value_17, value_18,
        value_19;
    int64 value_23, value_25, value_26;
    uint64 value_8, value_16, value_20;
    uint32 value_10, value_14, value_21, value_22;
    int128 wide_1, wide_2;
    int64 *value_1;
    void *pointer_4;
    char *text_1;
    uint32 buffer_1[2];
    int64 (*value_24)(int64, int64, uint64, uint64);
    int64 *pointer_5;

    value_1 = pointer_1;
    value_23 = arg_1;
    value_24 = pointer_3;
    if (pointer_3(arg_1, 0, buffer_1, 16) != 16) {
        text_1 = aTheStoreCannot;
    LABEL_26:
        string_assign_from_cstring(pointer_1, text_1);
        return value_1;
    }
    if (buffer_1[0] != 1179669573 || buffer_1[1] != 624 || (value_2 = value_21) == 0 || value_21 >= (uint32)0x100000LL + 1) {
        text_1 = aNotATextureSto;
        goto LABEL_26;
    }
    pointer_5 = pointer_1;
    value_3 = 24LL * value_21;
    wide_1 = 0;
    value_25 = 0;
    initialize_byte_vector((int64 *)&wide_1, value_3);
    value_4 = *((uint64 *)&wide_1 + 1) + value_3;
    memset();
    *((uint64 *)&wide_1 + 1) = value_4;
    value_5 = wide_1;
    value_6 = value_4 - wide_1;
    if (value_6) {
        value_7 = 0;
        value_8 = 0;
        while (1) {
            pointer_4 = (void *)(value_7 + value_6);
            if (pointer_4 >= 0x10000LL)
                pointer_4 = 0x10000LL;
            if ((void *)value_24(value_23, value_8 + 16, value_8 + value_5, (uint32)pointer_4) != pointer_4)
                break;
            if (arg_2)
                arg_2();
            value_8 += 0x10000LL;
            value_5 = wide_1;
            value_6 = *((uint64 *)&wide_1 + 1) - wide_1;
            value_7 -= 0x10000;
            if (value_8 >= *((uint64 *)&wide_1 + 1) - (uint64)wide_1)
                goto LABEL_14;
        }
        value_1 = pointer_5;
        string_assign_from_cstring(pointer_5, aItsTableCannot);
    } else {
    LABEL_14:
        resize_store_entry_vector(&wide_2, value_2);
        value_9 = 16 * value_2;
        value_10 = -1;
        value_11 = 0;
        value_12 = wide_2;
        value_13 = 0;
        do {
            value_14 = (uint32)0x1FFFFFLL & *(uint32 *)(wide_1 + 2 * value_13 + 8);
            value_15 = *(uint64 *)(wide_1 + 2 * value_13);
            AT(uint64, value_12, value_11) = 0;
            *(uint64 *)(value_12 + value_11 + 8) = value_15;
            *(uint32 *)(value_12 + value_11 + 16) = value_14;
            AT(uint64, wide_2, value_11) = *(uint64 *)(value_13 + value_9 + wide_1);
            value_12 = wide_2;
            if (*(uint32 *)(wide_2 + value_11 + 16) < value_10)
                value_10 = *(uint32 *)(wide_2 + value_11 + 16);
            value_13 += 8;
            value_11 += 24;
            --value_2;
        } while (value_2);
        _BitScanReverse64(&value_16, 0xAAAAAAAAAAAAAAABLL * ((int64)(*((uint64 *)&wide_2 + 1) - wide_2) >> 3));
        value_17 = (2 * ((uint32)value_16 ^ 0x3F)) ^ 0x7ELL;
        value_18 = 0;
        if (*((uint64 *)&wide_2 + 1) != (uint64)wide_2)
            value_18 = value_17;
        sort_store_entries((int128 *)wide_2, *((uint64 *)&wide_2 + 1), value_18, 1);
        *pointer_2 = value_24;
        pointer_2[1] = value_23;
        value_19 = pointer_2[3];
        value_1 = pointer_5;
        if (value_19) {
            pointer_2[4] = value_19;
            operator_delete();
        }
        AT(uint128, pointer_2, 3) = wide_2;
        pointer_2[5] = value_26;
        wide_2 = 0;
        value_26 = 0;
        if (value_10)
            value_20 = 0;
        else
            value_20 = (value_22 + *((uint64 *)&wide_1 + 1) - wide_1 + 4111) & 0xFFFFFFFFFFFFF000LL;
        pointer_2[2] = value_20;
        string_assign_from_cstring(value_1, &data_15b0c2);
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
            operator_delete();
        }
    }
    if ((uint64)wide_1) {
        *((uint64 *)&wide_1 + 1) = wide_1;
        operator_delete();
    }
    return value_1;
}

extern _UNKNOWN inside_67692;

// Returns when the table is empty, else searches it. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 find_store_entry_start(int64 loaded_texture_store) {
    uint64 value_1;
    int64 value_2;
    uint64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_1 = *(uint64 **)(loaded_texture_store + 24);
    value_2 = AT(uint64, loaded_texture_store, 32) - (uint64)pointer_1;
    if (!value_2)
        continue_at(inside_67692);
    return (int64)search_store_entry_by_hash(loaded_texture_store, value_1, value_2, pointer_1);
}

// Binary search of the sorted 24-byte entries for a hash. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
uint64 *search_store_entry_by_hash(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 *pointer_1) {
    uint64 value_1, value_2;
    int64 value_3;
    uint64 *pointer_2;
    uint64 *result;

    // Never set in the original either: leftovers of the registers.
    pointer_2 = 0;
    value_1 = 0xAAAAAAAAAAAAAAABLL * (arg_3 >> 3);
    value_2 = value_1;
    do {
        value_2 >>= 1;
        value_3 = 3 * value_2;
        if (pointer_1[3 * value_2] < arg_2) {
            value_2 = value_1 + ~value_2;
            pointer_1 += value_3 + 3;
        }
        value_1 = value_2;
    } while (value_2);
    if (pointer_1 == pointer_2)
        return 0;
    result = 0;
    if (*pointer_1 == arg_2)
        return pointer_1;
    return result;
}

// Turns an entry's packed fields into size and format information.
char parse_texture_entry_header(int64 loaded_texture_store, int64 store_entry_start, int *pointer_1) {
    uint32 value_1, value_2, value_3, value_4, value_6, value_8, value_9, value_10, value_11;
    int value_5, value_7;
    char result, tiled_texture_offset;
    uint64 value_12;
    int128 wide_1;
    int64 value_13, loaded_texture_store_2, store_entry_start_2;
    int *pointer_2;
    int *pointer_3;

    value_1 = AT(uint32, store_entry_start, 8);
    value_2 = AT(uint32, store_entry_start, 12);
    value_3 = value_2 & 7;
    value_4 = value_3 + (value_3 + (value_1 >> 28) == 0) + (value_1 >> 28);
    value_5 = (value_2 >> 3) & 0x7F;
    wide_1 = 0;
    value_13 = 0;
    result = 0;
    value_6 = value_5 - 71;
    if ((uint32)(value_5 - 71) <= 0x1C) {
        value_7 = 402653891;
        if (_bittest(&value_7, value_6)) {
            result = 0;
            if ((value_2 & 0x7FFC00) == (uint32)0x200000LL) {
                value_8 = HIGH8(value_2) & 0xF;
                if (value_8 <= 3) {
                    store_entry_start_2 = store_entry_start;
                    loaded_texture_store_2 = loaded_texture_store;
                    pointer_3 = pointer_1;
                    value_9 = (value_1 & 0x3FFF) + 1;
                    value_10 = ((value_1 >> 14) & 0x3FFF) + 1;
                    value_11 = 8;
                    if (value_5 != 80)
                        value_11 = 8 * (value_6 >= 2) + 8;
                    tiled_texture_offset = compute_tiled_texture_offset(value_11, value_8, value_9, value_10, value_4, value_3);
                    result = 0;
                    if (tiled_texture_offset) {
                        pointer_2 = pointer_3;
                        if ((uint64)wide_1 <= 0x2000000) {
                            value_12 = ((uint64)AT(uint32, store_entry_start_2, 16) << 12) + AT(uint64, loaded_texture_store_2, 16);
                            *pointer_3 = value_9;
                            pointer_2[1] = value_10;
                            pointer_2[2] = value_5;
                            pointer_2[3] = value_11;
                            *((uint8 *)pointer_2 + 16) = value_8 == 0;
                            AT(Vec128, pointer_2, 5) = mm_srli_epi32(mm_loadu_si128((const Vec128 *)((char *)&wide_1 + 8)), 2u);
                            *((uint64 *)pointer_2 + 5) = value_12;
                            *((uint64 *)pointer_2 + 6) = wide_1;
                            return 1;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Gathers the store entries that fall inside a given range.
void collect_store_entries_in_range(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 *pointer_1) {
    int64 store_entry_start, value_1, value_6, value_7, value_8, pointer_vector, value_10, value_11, value_12, value_13,
        loaded_texture_store;
    uint64 value_2, value_3, value_4, value_5, value_9, value_14;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    int buffer_1[10];
    uint64 *pointer_6;
    uint64 *pointer_7;

    store_entry_start = AT(uint64, arg_1, 24);
    loaded_texture_store = arg_1;
    value_1 = AT(uint64, arg_1, 32);
    if (store_entry_start != value_1) {
        pointer_2 = pointer_1;
        value_2 = arg_2;
        value_3 = arg_2 + arg_3;
        pointer_6 = pointer_1 + 2;
        value_14 = arg_2;
        do {
            if ((uint64)AT(uint32, store_entry_start, 16) << 12 < value_3) {
                if (parse_texture_entry_header(loaded_texture_store, store_entry_start, buffer_1)) {
                    value_4 = value_12 - AT(uint64, loaded_texture_store, 16);
                    if (value_4 < value_3 && value_13 + value_4 > value_2) {
                        pointer_3 = (uint64 *)pointer_2[1];
                        value_5 = pointer_2[2];
                        if ((uint64)pointer_3 >= value_5) {
                            pointer_7 = pointer_2;
                            pointer_4 = (uint64 *)*pointer_2;
                            value_7 = ((int64)pointer_3 - *pointer_2) >> 3;
                            if ((uint64)(value_7 + 1) >> 61) {
                                throw_entry_vector_length_error();
                                __debugbreak();
                            }
                            value_8 = value_5 - (uint64)pointer_4;
                            value_9 = value_8 >> 2;
                            if (value_8 >> 2 <= (uint64)(value_7 + 1))
                                value_9 = value_7 + 1;
                            if ((uint64)value_8 >= 0x7FFFFFFFFFFFFFF8LL)
                                value_9 = 0x1FFFFFFFFFFFFFFFLL;
                            if (value_9) {
                                pointer_vector = allocate_pointer_vector(pointer_6, value_9);
                                pointer_4 = (uint64 *)*pointer_7;
                                pointer_3 = (uint64 *)pointer_7[1];
                            } else {
                                pointer_vector = 0;
                                value_10 = 0;
                            }
                            pointer_5 = (uint64 *)(pointer_vector + 8 * value_7);
                            *pointer_5 = *(uint64 *)store_entry_start;
                            while (pointer_3 != pointer_4) {
                                value_11 = *--pointer_3;
                                *--pointer_5 = value_11;
                            }
                            value_6 = pointer_vector + 8 * value_7 + 8;
                            pointer_2 = pointer_7;
                            *pointer_7 = pointer_5;
                            pointer_2[1] = value_6;
                            pointer_2[2] = pointer_vector + 8 * value_10;
                            if (pointer_4)
                                operator_delete();
                        } else {
                            *pointer_3 = *(uint64 *)store_entry_start;
                            value_6 = (int64)(pointer_3 + 1);
                        }
                        pointer_2[1] = value_6;
                        value_2 = value_14;
                    }
                }
            }
            store_entry_start += 24;
        } while (store_entry_start != value_1);
    }
}

// Loads and decodes one picture from the texture store.
int64 *read_store_picture(int64 *pointer_1, int64 loaded_texture_store, int64 arg_1, uint8 *pointer_2, void (*arg_2)(void),
                          int64 (*pointer_3)(int64, uint64, uint64, uint64), int64 arg_3) {
    int64 store_entry_start, value_2, value_3, value_4, value_5, value_6, value_7, value_12, value_15, value_17, value_18, value_19,
        value_21, value_22;
    int64 value_26, i, value_30, value_33, j, value_37, value_38, value_39, value_40, value_41, value_42, value_43, value_44, value_45;
    int64 value_47, value_51, value_52;
    uint64 value_8, value_14, value_16, value_23;
    int value_9, value_10, value_11, value_24, value_25, value_28, value_34, value_35;
    uint32 value_13, value_20, value_29, value_32, value_36, value_48, value_49, value_50;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    char value_27, value_53;
    bool value_31;
    int128 wide_1;
    int64 *value_1;
    char *text_1;
    void *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    Vec128 *pointer_7;
    uint128 buffer_1[5];
    int64 *pointer_8;
    void (*value_46)(void);
    uint8 *pointer_9;

    value_1 = pointer_1;
    store_entry_start = find_store_entry_start(loaded_texture_store);
    if (!store_entry_start) {
        text_1 = aNoSuchPicture;
    LABEL_7:
        string_assign_from_cstring(pointer_1, text_1);
        return value_1;
    }
    if (!parse_texture_entry_header(loaded_texture_store, store_entry_start, &value_34)) {
        text_1 = aAPictureOfAKin;
        goto LABEL_7;
    }
    pointer_9 = pointer_2;
    value_46 = arg_2;
    value_2 = value_38;
    wide_1 = 0;
    value_45 = 0;
    pointer_8 = pointer_1;
    if (value_38) {
        initialize_byte_vector((int64 *)&wide_1, value_38);
        value_3 = *((uint64 *)&wide_1 + 1);
        value_4 = *((uint64 *)&wide_1 + 1) + value_2;
        memset();
        *((uint64 *)&wide_1 + 1) = value_3 + value_2;
        value_5 = wide_1;
    } else {
        value_5 = 0;
        value_4 = 0;
    }
    value_6 = value_4 - value_5;
    if (value_6) {
        value_7 = 0;
        value_8 = 0;
        do {
            pointer_4 = (void *)(value_7 + value_6);
            if (pointer_4 >= 0x10000LL)
                pointer_4 = 0x10000LL;
            if ((void *)pointer_3(arg_3, value_8 + value_37, value_8 + value_5, (uint32)pointer_4) != pointer_4) {
                value_17 = (int64)aTheStoreCannot;
                goto LABEL_66;
            }
            if (value_46)
                value_46();
            value_8 += 0x10000LL;
            value_5 = wide_1;
            value_6 = *((uint64 *)&wide_1 + 1) - wide_1;
            value_7 -= 0x10000;
        } while (value_8 < *((uint64 *)&wide_1 + 1) - (uint64)wide_1);
    }
    value_9 = value_34;
    pointer_5 = pointer_9;
    *(uint32 *)pointer_9 = value_34;
    value_10 = value_35;
    *((uint32 *)pointer_5 + 1) = value_35;
    value_11 = value_9 + 3;
    value_12 = (uint32)(value_9 + 6);
    value_42 = value_12;
    if (value_11 < 0)
        value_11 = value_12;
    value_13 = value_10 + 3;
    pointer_6 = pointer_5 + 8;
    value_47 = (uint32)(value_11 >> 2);
    value_43 = value_13 >> 2;
    value_14 = 16 * value_43 * value_47;
    value_15 = *((uint64 *)pointer_5 + 1);
    value_16 = *((uint64 *)pointer_5 + 2) - value_15;
    if (value_14 <= value_16) {
        if (value_14 < value_16)
            *((uint64 *)pointer_5 + 2) = value_14 + value_15;
    } else {
        pointer_5 += 8;
        vector_append_zero_bytes((int64 *)pointer_5, value_14 - value_16);
    }
    value_17 = (int64)&data_15b0c2;
    if (value_13 >= 4) {
        pointer_9 = pointer_6;
        value_49 = value_36 & 0xFFFFFFFE;
        value_41 = value_36;
        value_50 = value_36 - 71;
        value_19 = 1;
        if ((uint32)value_47 >= 2)
            value_19 = (uint32)value_47;
        value_40 = value_19;
        value_51 = 0;
        while (1) {
            if ((uint32)value_42 < 7)
                goto LABEL_61;
            value_20 = value_44 + value_51;
            value_21 = value_47 * value_51;
            value_22 = 0;
            do {
                value_17 = value_20;
                pointer_5 = (uint8 *)(wide_1 + value_18 * (uint32)compute_block_swizzle_offset((uint32)(value_39 + value_22), value_20,
                                                                                               value_48, (uint32)value_18, value_53 != 0));
                pointer_7 = (Vec128 *)(*(uint64 *)pointer_9 + 16 * (value_21 + value_22));
                if (value_49 == 98) {
                    *pointer_7 = mm_loadu_si128((const Vec128 *)pointer_5);
                    goto LABEL_60;
                }
                if (value_50 <= 1) {
                    decode_bc1_color_block_67013((uint16 *)pointer_5, buffer_1);
                LABEL_56:
                    si128 = mm_load_si128((const Vec128 *)&block_16ba20);
                    vector_1 = mm_load_si128((const Vec128 *)&textures_block_16bb00);
                    vector_2 = mm_load_si128((const Vec128 *)&textures_block_16b110);
                    vector_3 = mm_load_si128((const Vec128 *)&textures_block_16b7e0);
                    vector_4 = mm_load_si128((const Vec128 *)&textures_block_16b3f0);
                    vector_5 = mm_load_si128((const Vec128 *)&block_16c1d0);
                    goto LABEL_57;
                }
                value_23 = AT(uint32, pointer_5, 2) | ((uint64) * ((uint16 *)pointer_5 + 3) << 32);
                value_24 = *pointer_5;
                value_25 = pointer_5[1];
                value_26 = 0;
                si128 = mm_load_si128((const Vec128 *)&block_16ba20);
                vector_1 = mm_load_si128((const Vec128 *)&textures_block_16bb00);
                vector_2 = mm_load_si128((const Vec128 *)&textures_block_16b110);
                vector_3 = mm_load_si128((const Vec128 *)&textures_block_16b7e0);
                vector_4 = mm_load_si128((const Vec128 *)&textures_block_16b3f0);
                vector_5 = mm_load_si128((const Vec128 *)&block_16c1d0);
                vector_6 = mm_load_si128((const Vec128 *)&textures_block_16b3a0);
                do {
                    value_27 = value_24;
                    value_28 = value_23 & 7;
                    if ((value_23 & 7) != 0) {
                        value_27 = value_25;
                        if (value_28 != 1) {
                            if ((uint8)value_24 <= (uint8)value_25) {
                                if (value_28 == 6) {
                                    value_27 = 0;
                                    goto LABEL_44;
                                }
                                if (value_28 == 7) {
                                    value_27 = -1;
                                    goto LABEL_44;
                                }
                                value_29 = (value_24 * (6 - value_28) + value_25 * (value_28 - 1)) / 5u;
                            } else {
                                value_29 = (value_24 * (8 - value_28) + value_25 * (value_28 - 1)) / 7u;
                            }
                            value_27 = value_29;
                        }
                    }
                LABEL_44:
                    *((uint8 *)&buffer_1[4] + value_26++) = value_27;
                    value_23 >>= 3;
                } while (value_26 != 16);
                if ((uint32)value_41 != 80) {
                    value_30 = *((uint64 *)pointer_5 + 1);
                    value_52 = value_30;
                    value_31 = (uint16)value_30 == WORD1(value_30);
                    if ((uint16)value_30 <= WORD1(value_30)) {
                        LOW16(value_52) = WORD1(value_30);
                        WORD1(value_52) = value_30;
                        value_32 = 85;
                        if (value_31)
                            value_32 = 0;
                        vector_7 = mm_cvtsi32_si128(value_32);
                        HIGH32(value_52) = mm_cvtsi128_si32(
                            mm_xor_si128(mm_cvtsi32_si128(HIGH32(value_52)), mm_shufflelo_epi16(mm_unpacklo_epi8(vector_7, vector_7), 0)));
                        if (value_31)
                            HIGH32(value_52) = 0;
                    }
                    decode_bc1_color_block_67013((uint16 *)&value_52, buffer_1);
                    value_33 = 0;
                    vector_8 = mm_load_si128((const Vec128 *)&textures_block_16b3a0);
                    do {
                        buffer_1[value_33] = AS(
                            uint128, mm_or_si128(mm_slli_epi32(mm_cvtepu8_epi32(*(uint32 *)((char *)&buffer_1[4] + value_33 * 4)), 0x18u),
                                                 mm_and_si128(mm_load_si128((const Vec128 *)&buffer_1[value_33]), vector_8)));
                        ++value_33;
                    } while (value_33 != 4);
                    goto LABEL_56;
                }
                for (i = 0; i != 4; ++i)
                    buffer_1[i] = AS(
                        uint128, mm_or_si128(mm_slli_epi32(mm_cvtepu8_epi32(*(uint32 *)((char *)&buffer_1[4] + i * 4)), 0x18u), vector_6));
            LABEL_57:
                for (j = 0; j != 4; ++j) {
                    vector_9 = mm_load_si128((const Vec128 *)&buffer_1[j]);
                    vector_10 = mm_srli_epi32(vector_9, 0x18u);
                    buffer_1[j] = AS(
                        uint128,
                        mm_or_si128(
                            mm_or_si128(
                                mm_or_si128(mm_cvtepu16_epi32(mm_srli_epi16(
                                                mm_mulhi_epu16(
                                                    mm_add_epi16(mm_shuffle_epi8(mm_madd_epi16(mm_and_si128(vector_9, vector_5), vector_10),
                                                                                 vector_2),
                                                                 vector_3),
                                                    vector_4),
                                                7u)),
                                            mm_and_si128(vector_9, si128)),
                                mm_unpacklo_epi16(
                                    (Vec128)0LL,
                                    mm_srli_epi16(
                                        mm_mulhi_epu16(
                                            mm_add_epi16(
                                                mm_shuffle_epi8(mm_madd_epi16(mm_shuffle_epi8(vector_9, vector_1), vector_10), vector_2),
                                                vector_3),
                                            vector_4),
                                        7u))),
                            mm_slli_epi32(
                                mm_cvtepu16_epi32(mm_srli_epi16(
                                    mm_mulhi_epu16(
                                        mm_add_epi16(mm_shuffle_epi8(mm_madd_epi16(mm_srli_epi16(vector_9, 8u), vector_10), vector_2),
                                                     vector_3),
                                        vector_4),
                                    7u)),
                                8u)));
                }
                pointer_5 = (uint8 *)buffer_1;
                value_17 = (int64)pointer_7;
                encode_bc_texture_block(buffer_1, (int)pointer_7);
            LABEL_60:
                ++value_22;
            } while (value_22 != value_40);
        LABEL_61:
            if (value_46)
                ((void (*)(uint8 *, int64))value_46)(pointer_5, value_17);
            if (++value_51 == value_43) {
                value_17 = (int64)&data_15b0c2;
                break;
            }
        }
    }
LABEL_66:
    value_1 = pointer_8;
    string_assign_from_cstring(pointer_8, value_17);
    if ((uint64)wide_1) {
        *((uint64 *)&wide_1 + 1) = wide_1;
        operator_delete();
    }
    return value_1;
}

// Returns the channel bit counts of a BC7 block mode.
int64 get_bc7_mode_precision(uint8 *pointer_1, uint8 *pointer_2) {
    int64 i, result;
    char value_1;
    int value_2;

    for (i = 0; i != 4; ++i)
        pointer_2[i] = textures_data_186800[4 * *pointer_1 + i];
    if (pointer_1[2]) {
        result = (uint32)pointer_1[2] - 1;
        value_1 = pointer_2[3];
        pointer_2[3] = pointer_2[(uint32)result];
        pointer_2[(uint32)result] = value_1;
    } else {
        result = *pointer_1;
        if ((uint32)result <= 7) {
            value_2 = 203;
            if (_bittest(&value_2, result))
                ++*pointer_2;
        }
    }
    return result;
}

// Returns the bit mask of anchor pixels for a partition.
int16 get_bc7_anchor_mask(uint8 *pointer_1) {
    int64 value_1;
    int value_2, value_3;

    value_1 = pointer_1[1] & 0x3F;
    value_2 = textures_data_16d010[*pointer_1];
    if (value_2 == 3) {
        return (1 << textures_data_19e580[value_1]) | (1 << textures_data_19e540[value_1]) | 1;
    } else {
        LOW16(value_3) = 1;
        if (value_2 == 2)
            return (1 << textures_data_19e500[value_1]) | 1;
    }
    return value_3;
}

// Reads the next bits from a 128-bit block.
int64 read_bc7_block_bits(int64 *pointer_1, int arg_1) {
    int64 result;
    uint32 value_1;
    uint64 value_2;

    result = 0;
    value_1 = *((uint32 *)pointer_1 + 4);
    if (arg_1 && value_1 <= 0x7F) {
        if (value_1 < 0x40) {
            value_2 = *pointer_1;
            if (*((uint32 *)pointer_1 + 4))
                value_2 = (pointer_1[1] << -(char)value_1) | (value_2 >> value_1);
        } else {
            value_2 = (uint64)pointer_1[1] >> value_1;
        }
        result = ~(-1 << arg_1) & (uint32)value_2;
    }
    *((uint32 *)pointer_1 + 4) = value_1 + arg_1;
    return result;
}

// Makes a texture from a file or game picture request.
int64 createTexture(int64 arg_1) {
    int register_game_picture_2;
    uint32 export_find_texture_2;
    char windows_path;
    bool file_info;
    char *written_file;
    char *text_1;
    const char *text_2;
    uint8 malloc_2[528];
    uint8 buffer_1[272];
    char buffer_2[96];
    uint8 buffer_3[28];
    uint32 buffer_4[5];

    if (!arg_1)
        return (uint32)-1;
    if (request_game_picture_by_text((uint8 *)arg_1, buffer_4))
        return buffer_4[0];
    register_game_picture_2 = -1;
    if ((int)convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 260) > 0 && (uint8)translate_windows_path(malloc_2, buffer_1, 0x104u)) {
        written_file = find_written_file(buffer_1);
        if (!written_file || (text_1 = written_file, export_find_texture_2 = -1, !*((uint32 *)text_1 + 28)))
            export_find_texture_2 = export_find_texture(buffer_1);
        buffer_4[0] = export_find_texture_2;
        windows_path = resolve_windows_path(malloc_2, buffer_2);
        register_game_picture_2 = buffer_4[0];
        if (windows_path) {
            register_game_picture_2 = register_game_picture(buffer_2, buffer_4[0]);
            buffer_4[0] = register_game_picture_2;
        }
        if (register_game_picture_2 < 0 && textures_int_367aac <= 39) {
            ++textures_int_367aac;
            file_info = find_file_info(buffer_1, buffer_3);
            text_2 = aNoSuchFile;
            if (file_info)
                text_2 = aNotAPictureTha;
            write_log_line_cc1cc("[pictures] createTexture %s: %s", (const char *)arg_1, text_2);
            return buffer_4[0];
        }
    }
    return (uint32)register_game_picture_2;
}

// Probably: calls another function with -1 as first argument.
int64 forward_texture_search_call(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    return upload_picture_pixels(0xFFFFFFFFLL, arg_1, arg_2, arg_3);
}

// Returns false for a negative id, else checks it.
int64 check_texture_id_start(int arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    return arg_1 >= 0 && is_texture_call_successful(*(int64 *)&arg_1, value_3, value_1, value_2);
}

// True if the forwarded call returns zero or more.
int64 is_texture_call_successful(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return (int)upload_picture_pixels(arg_1, arg_2, arg_3, arg_4) >= 0;
}

// Probably: thin wrapper around the texture reload function.
int64 forward_texture_refresh(int64 arg_1) {
    int64 result;

    reload_picture_texture(arg_1);
    return result;
}

// Creates a texture from pixels up to 512 by 512.
int64 create_texture_from_pixels(int64 arg_1, int arg_2, uint32 arg_3, double amount_1, double amount_2, double amount_3, double amount_4,
                                 double amount_5, double amount_6) {
    int64 value_1;

    value_1 = 0;
    if ((int)arg_3 > 0)
        value_1 = arg_1;
    if (arg_2 <= 0)
        value_1 = 0;
    if (arg_1)
        arg_1 = value_1;
    if (arg_2 >= 513)
        arg_1 = 0;
    if (arg_3 >= 0x201)
        arg_1 = 0;
    return push_draw_list_transform(arg_1, *(int64 *)&arg_2, *(int64 *)&arg_3, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6);
}

// Returns width and height of a texture. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
int64 get_texture_size(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4) {
    int64 value_1;
    uint32 value_2;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    value_2 = 0;
    if ((int)arg_1 >= 0 && (uint8)get_packed_texture_size(arg_1, (uint16 *)buffer_1, (uint16 *)buffer_1 + 1)) {
        if (pointer_1)
            *pointer_1 = LOW16(buffer_1[0]);
        if (pointer_2)
            *pointer_2 = HIGH16(buffer_1[0]);
        if (pointer_3)
            *pointer_3 = 1;
        value_2 = 1;
        if (pointer_4)
            *pointer_4 = 0;
    }
    return value_2;
}

// Compares a text with capture.
bool is_capture_name(int64 arg_1) {
    return (uint32)strncmp() == 0;
}

// Advances a pending screen capture and saves or hands over the picture. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
void process_screen_capture() {
    int64 value_2, i, j, malloc_2, value_4, value_8, value_9, value_10, value_12;
    int game_tick_time, value_1, game_tick_time_2, value_3, value_7, value_14;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    uint64 value_5, value_6, translate_image_address_2, malloc_3;
    char write_virtual_file_2, value_11;
    bool value_13;
    uint32 *pointer_1;
    char *text_1;
    const char *text_2;
    const char *text_3;
    const char *text_4;
    const char *text_5;
    int64 buffer_1[6];

    if (!textures_int_369810)
        return;
    game_tick_time = get_game_tick_time();
    value_1 = textures_int_369840;
    if (textures_int_369840 == 1)
        return;
    game_tick_time_2 = game_tick_time;
    if (textures_int_369840) {
        set_overlay_paused(0);
        if (value_1 == 3) {
            value_4 = *((uint64 *)&block_367ae8 + 1);
            malloc_2 = block_367ae8;
            block_367ae8 = 0;
            long_367af8 = 0;
            free();
            value_5 = value_4 - malloc_2;
            write_virtual_file_2 = write_virtual_file(textures_long_369850 + 20, malloc_2, value_5);
            text_2 = aNoRoomForTheFi;
            if (write_virtual_file_2)
                text_2 = aSaved;
            value_6 = value_5 >> 10;
            text_3 = aAnHdrPicture;
            if (!textures_byte_367b04)
                text_3 = aAnSdrPicture;
            text_4 = (const char *)&data_15b0c2;
            if (!textures_byte_367b05)
                text_4 = aThatChangedMea;
            write_log_line_cc1cc("[pictures] captureScreen %s: %s, %d x %d, %u KB, read in %u ms from %s%s",
                                 (const char *)(textures_long_369850 + 20), text_2, 1920, 1080, value_6, textures_int_367b00 / 0x3E8u,
                                 text_3, text_4);
            value_7 = -1;
            value_8 = textures_long_369850;
            if (write_virtual_file_2) {
                AT(uint32, textures_long_369850, 16) = game_tick_time_2 | 1;
                value_7 = 1;
            }
            textures_int_369840 = 0;
            AT(uint32, value_8, 8) = value_7;
            textures_long_369850 = 0;
            textures_int_369844 = 0;
            if (malloc_2)
                operator_delete();
        }
        return;
    }
    value_2 = 364;
    vector_1 = AS(Vec128, 0);
    do {
        vector_1 = mm_sub_epi32(
            mm_add_epi32(vector_1,
                         mm_cmpeq_epi32(
                             mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)((char *)&textures_data_367b10 +
                                                                                                          value_2 - 348)),
                                                                             *(uint32 *)((char *)&textures_data_367b10 + value_2 - 232), 1),
                                                             *(uint32 *)((char *)&textures_data_367b10 + value_2 - 116), 2),
                                             *(uint32 *)((char *)&textures_data_367b10 + value_2), 3),
                             (Vec128)0LL)),
            (Vec128)-1LL);
        value_2 += 464;
    } while (value_2 != 7788);
    vector_2 = mm_hadd_epi32(vector_1, vector_1);
    if ((uint32)mm_cvtsi128_si32(mm_hadd_epi32(vector_2, vector_2)) >= 3) {
        pointer_1 = 0;
        for (i = 0; i != 7424; i += 116) {
            if (*(uint32 *)((char *)&textures_data_367b10 + i + 16) &&
                (!pointer_1 || *(uint32 *)((char *)&textures_data_367b10 + i) < *pointer_1))
                pointer_1 = (uint32 *)((char *)&textures_data_367b10 + i);
        }
        if (game_tick_time_2 - pointer_1[4] > 20000) {
            forget_written_file((int64)(pointer_1 + 5));
            pointer_1[4] = 0;
        }
    }
    text_1 = 0;
    for (j = 0; j != 7424; j += 116) {
        value_3 = *(uint32 *)((char *)&textures_data_367b10 + j);
        if (value_3 && !*(uint32 *)((char *)&textures_data_367b10 + j + 8) && (!text_1 || value_3 < *(uint32 *)text_1))
            text_1 = (char *)&textures_data_367b10 + j;
    }
    if (text_1) {
        if (!*((uint32 *)text_1 + 2) && (uint32)(game_tick_time_2 - *((uint32 *)text_1 + 3)) > 0x2710) {
            set_overlay_paused(0);
            textures_int_369844 = 0;
            *((uint32 *)text_1 + 2) = -1;
            return;
        }
        value_9 = 364;
        vector_3 = AS(Vec128, 0);
        do {
            vector_3 = mm_sub_epi32(
                mm_add_epi32(
                    vector_3,
                    mm_cmpeq_epi32(
                        mm_insert_epi32(
                            mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)((char *)&textures_data_367b10 + value_9 - 348)),
                                                            *(uint32 *)((char *)&textures_data_367b10 + value_9 - 232), 1),
                                            *(uint32 *)((char *)&textures_data_367b10 + value_9 - 116), 2),
                            *(uint32 *)((char *)&textures_data_367b10 + value_9), 3),
                        (Vec128)0LL)),
                (Vec128)-1LL);
            value_9 += 464;
        } while (value_9 != 7788);
        vector_4 = mm_hadd_epi32(vector_3, vector_3);
        vector_5 = mm_hadd_epi32(vector_4, vector_4);
        if ((uint32)mm_cvtsi128_si32(vector_5) > 2) {
            *((uint32 *)text_1 + 3) = game_tick_time_2;
            return;
        }
        if (!textures_int_369844) {
            textures_int_369844 = game_tick_time_2 | 1;
            textures_int_369848 = 0;
            set_overlay_paused(text_1[4] == 0);
        }
        if (text_1[4] || (value_14 = textures_int_369848, ++textures_int_369848, value_14 >= 5) &&
                             (uint32)(game_tick_time_2 - textures_int_369844) >= 0xC8) {
            textures_long_369850 = (int64)text_1;
            *((uint32 *)text_1 + 2) = 2;
            value_10 = *((uint64 *)get_game_global_pointers() + 8);
            text_5 = aThePictureOnTh;
            if (value_10) {
                value_11 = 1;
                value_12 = 0;
                do {
                    translate_image_address_2 = *(uint64 *)(value_10 + 32 * value_12);
                    if (!translate_image_address_2 || (uint16)translate_image_address_2 ||
                        !is_memory_readable(translate_image_address_2, 33423360)) {
                        text_5 = aThePictureOnTh;
                        goto LABEL_61;
                    }
                    long_367ad0[value_12] = translate_image_address_2;
                    value_12 = 1;
                    value_13 = (value_11 & 1) == 0;
                    value_11 = 0;
                } while (!value_13);
                if (malloc(20971520)) {
                    malloc_3 = malloc(8294400);
                    textures_long_367ae0 = malloc_3;
                    free();
                    if (malloc_3) {
                        buffer_1[0] = 0;
                        if (!textures_byte_369858 &&
                            (uint32)((int64 (*)())0xA7EA958)(buffer_1, 0, run_screen_capture_worker, 0, aAirboatPicture,
                                                             *(double *)vector_5.m128i_i64, 0.0, NAN)) {
                            free();
                            text_5 = aTheConsoleGive;
                            goto LABEL_61;
                        }
                        textures_byte_369858 = 1;
                        textures_int_369840 = 1;
                        return;
                    }
                } else {
                    textures_long_367ae0 = 0;
                }
                text_5 = aTheGameHasNoMe;
            }
        LABEL_61:
            write_log_line_cc1cc("[pictures] captureScreen %s: %s", text_1 + 20, text_5);
            set_overlay_paused(0);
            AT(uint32, textures_long_369850, 8) = -1;
            textures_long_369850 = 0;
            textures_int_369844 = 0;
        }
    }
}

// Queues saving the screen as a PNG file.
int64 captureScreen(int64 arg_1, int arg_2) {
    int value_1, game_tick_time, value_5, value_7, value_8, game_tick_time_2;
    int64 strrchr_2, value_2, i, value_9, value_10;
    uint64 value_3;
    uint32 value_4;
    bool value_6;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char malloc_2[528];
    char buffer_1[96];
    uint128 buffer_2[6];

    if (measure_text_length_limited(arg_1, 0xFCu) - 1 > 0xFB || (uint64)strlen() < 5 || (uint32)strstr()) {
        text_1 = aNoName;
        if (arg_1)
            text_1 = (char *)arg_1;
        text_2 = aTheNameMustEnd;
    LABEL_7:
        value_1 = 0;
        write_log_line_cc1cc(aPicturesCaptur_0, text_1, text_2);
        return (uint32)value_1;
    }
    value_1 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 260) > 0 && (uint8)resolve_windows_path(malloc_2, buffer_1)) {
        strrchr_2 = strrchr();
        ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
        if (strrchr_2)
            memcpy_import();
        if ((uint32)get_host_path_attributes(buffer_2) != 16) {
            text_1 = aNoName;
            if (arg_1)
                text_1 = (char *)arg_1;
            text_2 = aNoSuchFolder;
            goto LABEL_7;
        }
        value_2 = 0;
        value_3 = 0;
        do {
            value_3 += *((uint8 *)get_file_slot_table() + value_2) == 0;
            value_2 += 136;
        } while (value_2 != 34816);
        if (value_3 < 0x40) {
            text_1 = aNoName;
            if (arg_1)
                text_1 = (char *)arg_1;
            text_2 = aTooManyFilesSi;
            goto LABEL_7;
        }
        value_4 = 0;
        for (i = 12; i != 7436; i += 116) {
            value_6 = *(uint32 *)((char *)&textures_data_367b10 + i - 12) &&
                      ((game_tick_time = get_game_tick_time(), (value_5 = *(uint32 *)((char *)&textures_data_367b10 + i - 4)) != 0) ||
                       (uint32)(game_tick_time - *(uint32 *)((char *)&textures_data_367b10 + i)) <= 0x2710) &&
                      (value_5 & 0xFFFFFFFD) == 0;
            value_4 += value_6;
        }
        if (value_4 > 7) {
            text_1 = aNoName;
            if (arg_1)
                text_1 = (char *)arg_1;
            text_2 = a8AreWaitingAlr;
            goto LABEL_7;
        }
        value_7 = textures_int_369810;
        value_1 = textures_int_369810 + 1;
        textures_int_369810 = value_1;
        value_8 = value_7 + 64;
        if (value_1 >= 0)
            value_8 = value_1;
        value_9 = 116LL * (int)(value_7 - (value_8 & 0xFFFFFFC0) + 1);
        text_4 = (char *)&textures_data_367b10 + value_9;
        value_10 = value_9;
        text_5 = (char *)&textures_data_367b10 + value_9 + 16;
        if (*(uint32 *)text_5)
            forget_written_file((int64)&textures_data_367b10 + value_10 + 20);
        game_tick_time_2 = get_game_tick_time();
        *(uint32 *)text_4 = value_1;
        text_4[4] = arg_2 != 0;
        AT(uint32, text_4, 5) = 0;
        *((uint32 *)text_4 + 2) = 0;
        *((uint32 *)text_4 + 3) = game_tick_time_2;
        *((uint32 *)text_5 + 24) = 0;
        *((uint128 *)text_5 + 5) = 0;
        *((uint128 *)text_5 + 4) = 0;
        *((uint128 *)text_5 + 3) = 0;
        *((uint128 *)text_5 + 2) = 0;
        *((uint128 *)text_5 + 1) = 0;
        *(uint128 *)text_5 = 0;
        copy_string_bounded_import();
    } else {
        text_3 = aNoName;
        if (arg_1)
            text_3 = (char *)arg_1;
        write_log_line_cc1cc("[pictures] captureScreen %s: %s", text_3, aNoSuchFolder);
    }
    return (uint32)value_1;
}

// Returns whether a queued capture is done, waiting or failed.
int64 get_screen_capture_status(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    int game_tick_time, value_3;

    value_1 = -1;
    if ((int)arg_1 > 0) {
        value_2 = 116 * (arg_1 & 0x3F);
        if (*(uint32 *)((char *)&textures_data_367b10 + value_2) == (uint32)arg_1) {
            game_tick_time = get_game_tick_time();
            value_3 = *(uint32 *)((char *)&textures_data_367b10 + value_2 + 8);
            if (value_3 || (uint32)(game_tick_time - *(uint32 *)((char *)&textures_data_367b10 + value_2 + 12)) <= 0x2710) {
                value_1 = 0;
                if (value_3 != 2)
                    return *(uint32 *)((char *)&textures_data_367b10 + value_2 + 8);
            }
        }
    }
    return value_1;
}

// Thread that converts and encodes captured screens.
void __noreturn run_screen_capture_worker(void) {
    double amount_1;
    uint32 value_1, value_2, value_9;
    uint8 value_3;
    int64 value_4, default_file_time;
    int value_5;
    char value_6, value_8;
    bool value_7;
    int128 wide_1;
    uint8 buffer_1[772];

    while (1) {
        while (textures_int_369840 != 1)
            ((int64 (*)())0xA7EA628)(10000);
        textures_byte_367b05 = 0;
        value_1 = 0;
        do {
            memset();
            ((void (*)(int64, int128 *))inside_6231d)(long_367ad0[0], &wide_1);
            ((void (*)(int64, uint8 *))inside_6231d)(textures_long_367ad8, buffer_1);
            value_2 = 0;
            value_9 = value_1;
            while (1) {
                ((int64 (*)())0xA7EA628)(500);
                if ((uint8)((int64 (*)(int64, int128 *))inside_6231d)(long_367ad0[0], &wide_1))
                    break;
                value_3 = ((int64 (*)(int64, uint8 *))inside_6231d)(textures_long_367ad8, buffer_1);
                if (value_2 <= 0x12A) {
                    ++value_2;
                    if (!value_3)
                        continue;
                }
                value_4 = (value_3 - 1) | 1u;
                goto LABEL_9;
            }
            value_4 = 0;
        LABEL_9:
            if ((int)value_4 <= 0)
                value_4 = 0;
            value_5 = 39;
            do {
                ((int64 (*)())0xA7EA628)(400);
                value_6 = ((int64 (*)(int64, int128 *))inside_6231d)(long_367ad0[value_4], &wide_1 + 48 * value_4);
                value_7 = value_5-- != 0;
            } while (value_6 && value_7);
            default_file_time = get_default_file_time();
            textures_byte_367b04 = check_screen_capture_samples(long_367ad0[value_4]);
            detile_screen_capture(long_367ad0[value_4], textures_byte_367b04, textures_long_367ae0);
            textures_int_367b00 = (get_default_file_time() - default_file_time) / 0xAuLL;
            value_8 = ((int64 (*)(int64, int128 *))inside_6231d)(long_367ad0[value_4], &wide_1 + 48 * value_4);
            textures_byte_367b05 = value_8 ^ 1;
            if (value_9 > 1)
                break;
            value_1 = value_9 + 1;
        } while (value_8);
        textures_int_369840 = 2;
        tonemap_capture_to_rgb((uint8 *)textures_long_367ae0, (uint8)textures_byte_367b04, amount_1);
        ((void (*)(int128 *, int64, int64, int64))inside_60618)(&wide_1, textures_long_367ae0, 1920, 1080);
        if ((uint64)block_367ae8) {
            *((uint64 *)&block_367ae8 + 1) = block_367ae8;
            operator_delete();
        }
        amount_1 = *(double *)&wide_1;
        block_367ae8 = wide_1;
        textures_int_369840 = 3;
    }
}

// Deletes all picture entries and frees the vector.
int64 destroy_picture_pointer_vector(int64 *pointer_1) {
    int64 value_1, result;
    int64 *i;

    value_1 = *pointer_1;
    if (*pointer_1) {
        for (i = (int64 *)pointer_1[1]; i != (int64 *)value_1; delete_picture_entry(i))
            --i;
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Returns the texture number of a picture request, creating it once. Careful: this C does not know where the
// original gets xmm2_8 from; the ELF uses the exact code.
int64 register_game_picture(int64 arg_1, int arg_2) {
    Vec128 vector_1, vector_2;
    double amount_1, amount_2;
    int64 picture_map_node, strlen_2, value_2, value_4, operator_new_2, value_8, value_9, value_10, value_11;
    int overlay_texture_entry, value_1, value_6, value_7, value_12, value_15;
    uint32 value_3;
    bool value_5;
    char packed_texture_size;
    int128 wide_1;
    uint16 value_13, value_14;
    int64 *pointer_1;
    int64 *pointer_2;
    uint8 buffer_1[64];
    uint32 *buffer_2[2];
    int buffer_3[11];

    // Never set in the original either: leftovers of the registers.
    amount_2 = 0;
    value_11 = arg_1;
    value_12 = arg_2;
    if (!textures_byte_383c30) {
    LABEL_44:
        vector_1 = AS(Vec128, 0);
        textures_block_383c18 = 0;
        textures_block_383c08 = 0;
        textures_int_383c28 = 1065353216;
        return_zero();
        textures_byte_383c30 = 1;
    }
    picture_map_node = find_picture_map_node(&textures_block_383c08, &value_12);
    if (picture_map_node)
        return AT(uint32, picture_map_node, 20);
    value_15 = 0;
    buffer_3[0] = 0;
    value_13 = 0;
    value_14 = 0;
    pointer_2 = (int64 *)*((uint64 *)&block_383b90 + 1);
    pointer_1 = (int64 *)block_383b90;
    if ((uint64)block_383b90 != *((uint64 *)&block_383b90 + 1)) {
        strlen_2 = strlen();
        value_1 = -1;
        do {
            value_2 = *pointer_1;
            value_3 = *(uint8 *)(*pointer_1 + 64);
            if ((value_3 & 1) != 0)
                value_4 = AT(uint64, value_2, 72);
            else
                value_4 = value_3 >> 1;
            if (strlen_2 == value_4) {
                if (strlen_2 == -1) {
                    throw_string_out_of_range();
                    goto LABEL_44;
                }
                if (!(uint32)strncasecmp())
                    value_1 = AT(uint32, value_2, 20);
            }
            ++pointer_1;
        } while (pointer_1 != pointer_2);
        overlay_texture_entry = value_1;
        if (value_1 != -1)
            goto LABEL_38;
    }
    string_assign_from_cstring((int64 *)buffer_2, value_11);
    read_picture_file_text(buffer_1, buffer_2);
    overlay_texture_entry = -1;
    value_5 = 0;
    if (stbi_info_from_memory(buffer_1, &value_15, buffer_3)) {
        value_6 = value_15;
        if (value_15 > 0) {
            value_7 = buffer_3[0];
            if (buffer_3[0] > 0 && value_15 <= 0x2000 && buffer_3[0] <= 0x2000) {
                if (value_12 >= 0) {
                    packed_texture_size = get_packed_texture_size(value_12, &value_13, &value_14);
                    value_6 = value_15;
                    if (packed_texture_size) {
                        value_7 = buffer_3[0];
                        if (value_15 == value_13 && buffer_3[0] == value_14) {
                            value_5 = 0;
                            goto LABEL_27;
                        }
                    } else {
                        value_7 = buffer_3[0];
                    }
                }
                overlay_texture_entry = create_overlay_texture_entry(
                    &textures_data_1ec2d8, (*((uint64 *)&block_383b90 + 1) - (uint64)block_383b90) >> 3, value_6, value_7);
                value_5 = overlay_texture_entry >= 0;
            }
        }
    }
LABEL_27:
    if ((buffer_1[0] & 1) != 0)
        operator_delete();
    if (((int64)buffer_2[0] & 1) != 0)
        operator_delete();
    if (value_5) {
        textures_long_383c38 += 4 * value_15 * (int64)buffer_3[0];
        *(uint64 *)buffer_1 = 0;
        buffer_1[8] = 0;
        buffer_1[9] = 2 * ((uint64)textures_long_383c38 >= 0xC00001);
        *(uint32 *)&buffer_1[12] = 0;
        *(uint32 *)&buffer_1[16] = value_15;
        *(uint32 *)&buffer_1[20] = overlay_texture_entry;
        *(uint32 *)&buffer_1[24] = 0;
        ((int64 (*)())memset)(&buffer_1[32], 0, 32);
        string_assign_from_cstring((int64 *)&vector_2, value_11);
        value_10 = 0;
        operator_new_2 = operator_new(96);
        wide_1 = *(uint128 *)&buffer_1[12];
        *(uint128 *)operator_new_2 = *(uint128 *)buffer_1;
        AT(uint128, operator_new_2, 12) = wide_1;
        AT(Vec256, operator_new_2, 32) = *(Vec256 *)&buffer_1[32];
        amount_1 = 0.0;
        ((int64 (*)())memset)(&buffer_1[40], 0, 24);
        AT(uint64, operator_new_2, 80) = value_9;
        vector_1 = vector_2;
        AT(Vec128, operator_new_2, 64) = vector_2;
        vector_2 = AS(Vec128, 0);
        value_9 = 0;
        AT(uint64, operator_new_2, 88) = 0;
        buffer_2[0] = (uint32 *)operator_new_2;
        append_picture_entry((int64 *)buffer_2);
        delete_picture_entry((int64 *)buffer_2);
        if ((vector_2.m128_i8[0] & 1) != 0)
            operator_delete();
        if (*(uint64 *)&buffer_1[40]) {
            *(uint64 *)&buffer_1[48] = *(uint64 *)&buffer_1[40];
            operator_delete();
        }
        value_8 = *(uint64 *)(*((uint64 *)&block_383b90 + 1) - 8LL);
        AT(uint32, value_8, 32) = value_15;
        AT(uint32, value_8, 36) = buffer_3[0];
        if (!textures_byte_383c54)
            textures_byte_383c54 = forward_two_argument_call(run_picture_loader_thread, 0);
    }
LABEL_38:
    if (overlay_texture_entry < 0)
        overlay_texture_entry = value_12;
    if (value_12 >= 0) {
        buffer_2[0] = &value_12;
        insert_unique_hash_entry(buffer_1, (int64 *)&textures_block_383c08, &value_12, AS(vec_f4, vector_1), amount_1, amount_2,
                                 &data_186d2c, buffer_2);
        *(uint32 *)(*(uint64 *)buffer_1 + 20LL) = overlay_texture_entry;
    }
    return (uint32)overlay_texture_entry;
}

extern _UNKNOWN inside_82e74;

// Exit routine that frees the picture tables. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
void destroy_picture_tables_at_exit(void) {
    continue_at(inside_82e74);
}

// Reads a file of limited size into a string.
int64 read_picture_file_text(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, whole_file, value_5;
    char value_3;
    uint64 value_4;
    int128 wide_1;
    uint64 buffer_1[3];

    value_4 = 0;
    value_1 = arg_2 + 1;
    value_2 = arg_2 + 1;
    if ((*(uint8 *)arg_2 & 1) != 0)
        value_2 = AT(uint64, arg_2, 16);
    if (!find_file_info(value_2, buffer_1) || buffer_1[0] >= 0x2000001)
        goto LABEL_11;
    if ((*(uint8 *)arg_2 & 1) != 0)
        value_1 = AT(uint64, arg_2, 16);
    whole_file = load_whole_file(value_1, &value_4);
    if (!whole_file) {
    LABEL_11:
        wide_1 = 0;
        value_5 = 0;
        goto LABEL_12;
    }
    string_init_with_length((uint64 *)&wide_1, whole_file, value_4);
    value_3 = wide_1;
    free();
    if ((value_3 & 1) == 0) {
    LABEL_12:
        AT(uint64, arg_1, 16) = value_5;
        *(uint128 *)arg_1 = wide_1;
        return arg_1;
    }
    basic_string_init((uint64 *)arg_1, value_5, *((uint64 *)&wide_1 + 1));
    if ((wide_1 & 1) != 0)
        operator_delete();
    return arg_1;
}

// Adds an entry to the picture list.
int64 append_picture_entry(int64 *pointer_1) {
    int64 result, value_1, operator_new_2, value_3, value_4, value_5;
    uint64 value_2;
    int64 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;
    int64 *pointer_6;

    pointer_2 = (int64 *)*((uint64 *)&block_383b90 + 1);
    if (*((uint64 *)&block_383b90 + 1) < (uint64)long_383ba0) {
        result = *pointer_1;
        *pointer_1 = 0;
        *pointer_2 = result;
        pointer_3 = pointer_2 + 1;
    LABEL_20:
        *((uint64 *)&block_383b90 + 1) = pointer_3;
        return result;
    }
    value_1 = (int64)(*((uint64 *)&block_383b90 + 1) - block_383b90) >> 3;
    if ((uint64)(value_1 + 1) >> 61) {
        destroy_picture_hash_map();
    } else {
        value_2 = (long_383ba0 - (int64)block_383b90) >> 2;
        if (value_2 <= value_1 + 1)
            value_2 = value_1 + 1;
        if ((uint64)(long_383ba0 - block_383b90) >= 0x7FFFFFFFFFFFFFF8LL)
            value_2 = 0x1FFFFFFFFFFFFFFFLL;
        if (!value_2) {
            operator_new_2 = 0;
            goto LABEL_12;
        }
        if (value_2 <= 0x1FFFFFFFFFFFFFFFLL) {
            operator_new_2 = operator_new(8 * value_2);
        LABEL_12:
            pointer_4 = (int64 *)(operator_new_2 + 8 * value_1);
            value_3 = operator_new_2 + 8 * value_2;
            value_4 = *pointer_1;
            *pointer_1 = 0;
            *pointer_4 = value_4;
            pointer_3 = pointer_4 + 1;
            pointer_5 = (int64 *)*((uint64 *)&block_383b90 + 1);
            result = block_383b90;
            if (*((uint64 *)&block_383b90 + 1) == (uint64)block_383b90) {
                *(uint64 *)&block_383b90 = pointer_4;
                *((uint64 *)&block_383b90 + 1) = pointer_4 + 1;
                long_383ba0 = value_3;
            } else {
                do {
                    value_5 = *(pointer_5 - 1);
                    *(pointer_5 - 1) = 0;
                    *--pointer_4 = value_5;
                    --pointer_5;
                } while (pointer_5 != (int64 *)result);
                pointer_6 = (int64 *)*((uint64 *)&block_383b90 + 1);
                pointer_5 = (int64 *)block_383b90;
                *(uint64 *)&block_383b90 = pointer_4;
                *((uint64 *)&block_383b90 + 1) = pointer_3;
                long_383ba0 = value_3;
                while (pointer_6 != pointer_5)
                    result = delete_picture_entry(--pointer_6);
            }
            if (pointer_5)
                result = operator_delete();
            goto LABEL_20;
        }
    }
    throw_bad_array_new_length();
    return delete_picture_entry(pointer_1);
}

// Frees one picture entry.
int64 delete_picture_entry(int64 *pointer_1) {
    int64 value_1, value_2, result;

    value_1 = *pointer_1;
    *pointer_1 = 0;
    if (value_1) {
        if ((AT(uint8, value_1, 64) & 1) != 0)
            operator_delete();
        value_2 = AT(uint64, value_1, 40);
        if (value_2) {
            AT(uint64, value_1, 48) = value_2;
            operator_delete();
        }
        return operator_delete();
    }
    return result;
}

// Frees the string and buffer of a picture entry.
int64 destroy_picture_entry_parts(int64 arg_1) {
    int64 result, value_1;

    if ((AT(uint8, arg_1, 64) & 1) != 0)
        result = operator_delete();
    value_1 = AT(uint64, arg_1, 40);
    if (value_1) {
        AT(uint64, arg_1, 48) = value_1;
        return operator_delete();
    }
    return result;
}

// Probably: finds a picture by number and uploads it again.
void reload_picture_texture(uint32 arg_1) {
    int64 value_1, i, value_3, value_4;
    uint32 value_2;
    bool stbi_info;
    int value_5, value_6, value_7;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint8 buffer_1[16];
    uint32 buffer_2[11];

    value_1 = *((uint64 *)&block_383b90 + 1);
    for (i = block_383b90; i != value_1; i += 8) {
        pointer_1 = *(uint32 **)i;
        if (*(uint32 *)(*(uint64 *)i + 20LL) == arg_1) {
            value_2 = *((uint8 *)pointer_1 + 64);
            value_3 = (value_2 & 1) != 0 ? *((uint64 *)pointer_1 + 9) : value_2 >> 1;
            if (value_3 && *((uint8 *)pointer_1 + 9)) {
                if (*((uint8 *)pointer_1 + 9) == 1) {
                    if (*((uint64 *)pointer_1 + 11))
                        value_4 = 4 * (int)pointer_1[8] * (int64)(int)pointer_1[9];
                    else
                        value_4 = *((uint64 *)pointer_1 + 6) - *((uint64 *)pointer_1 + 5);
                    textures_long_383c40 -= value_4;
                }
                free();
                *((uint64 *)pointer_1 + 11) = 0;
                assign_bytes_to_vector((uint64 *)pointer_1 + 5, 0, 0, 0);
                *((uint8 *)pointer_1 + 9) = 2;
                value_7 = 0;
                buffer_2[0] = 0;
                read_picture_file_text(buffer_1, *(uint64 *)i + 64LL);
                stbi_info = stbi_info_from_memory(buffer_1, &value_7, buffer_2);
                if ((buffer_1[0] & 1) != 0)
                    operator_delete();
                pointer_2 = *(uint32 **)i;
                if (stbi_info) {
                    value_5 = value_7;
                    pointer_2[8] = value_7;
                    pointer_2[4] = value_5;
                    LOW16(value_6) = buffer_2[0];
                    pointer_2[9] = buffer_2[0];
                } else {
                    value_5 = pointer_2[4];
                    value_6 = pointer_2[9];
                }
                update_texture_entry(arg_1, value_5, value_6);
            }
        }
    }
}

// Returns the store when ready, starting the loader if not.
int128 *get_loaded_texture_store(void) {
    int128 *value_1;

    if (!textures_byte_383c48) {
        textures_byte_383c49 = 1;
        if (textures_byte_383c54)
            return 0;
        value_1 = 0;
        textures_byte_383c54 = forward_two_argument_call(run_picture_loader_thread, 0);
        if (textures_byte_383c48 != 1)
            return value_1;
    }
    value_1 = 0;
    if (textures_long_383bc0 != (uint64)block_383bc8)
        return &block_383ba8;
    return value_1;
}

// Reads bytes from the store file and checks the count.
bool read_store_exactly(int64 arg_1, int64 arg_2, uint32 arg_3) {
    return call_object_method_entry(textures_data_383c58, arg_1, arg_2, arg_3) == arg_3;
}

// Reads from the store file at an offset.
int64 read_texture_store_bytes(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return call_object_method_entry(textures_data_383c58, arg_2, arg_3, arg_4);
}

// Handles a game-picture or game-preview request string.
char request_game_picture_by_text(uint8 *pointer_1, uint32 *pointer_2) {
    int strncmp_2, value_5;
    int64 hash_picture_name_2, value_1, value_2, value_3, value_4, value_6, value_7, value_8, value_9;
    uint8 value_10;
    const char *text_1;
    int64 buffer_1[6];

    strncmp_2 = strncmp();
    if (strncmp_2) {
        if ((uint32)strncmp())
            return 0;
        string_assign_from_cstring(buffer_1, aARequestThatIs);
        *pointer_2 = -1;
        value_5 = pointer_1[13];
        if ((value_5 == 118 || value_5 == 105) && pointer_1[14] == 47) {
            hash_picture_name_2 = 0;
            value_6 = 0;
            while (1) {
                value_7 = pointer_1[value_6 + 15];
                if ((uint8)(value_7 - 48) >= 0xAu && (uint8)(value_7 - 97) > 5u)
                    break;
                value_8 = 16 * hash_picture_name_2;
                value_9 = value_7 - 48;
                if ((uint8)value_7 >= 0x3Au)
                    value_9 = value_7 - 87;
                hash_picture_name_2 = value_8 | value_9;
                if (++value_6 == 16) {
                    if (pointer_1[31])
                        break;
                    goto LABEL_23;
                }
            }
        }
    } else {
        string_assign_from_cstring(buffer_1, aARequestThatIs);
        *pointer_2 = -1;
        if (pointer_1[13] == 35) {
            hash_picture_name_2 = 0;
            value_1 = 0;
            while (1) {
                value_2 = pointer_1[value_1 + 14];
                if ((uint8)(value_2 - 48) >= 0xAu && (uint8)(value_2 - 97) > 5u)
                    break;
                value_3 = 16 * hash_picture_name_2;
                value_4 = value_2 - 48;
                if ((uint8)value_2 >= 0x3Au)
                    value_4 = value_2 - 87;
                hash_picture_name_2 = value_3 | value_4;
                if (++value_1 == 16) {
                    if (pointer_1[30])
                        break;
                    LOW8(value_5) = 35;
                LABEL_23:
                    if (!hash_picture_name_2)
                        break;
                    if (!strncmp_2)
                        goto LABEL_28;
                    value_10 = 2 - ((uint8)value_5 == 118);
                    goto LABEL_29;
                }
            }
        } else if (measure_text_length_limited((int64)(pointer_1 + 13), 0xC8u) - 1 < 0xC8) {
            hash_picture_name_2 = hash_picture_name((int64)(pointer_1 + 13));
            if (hash_picture_name_2) {
            LABEL_28:
                value_10 = 0;
            LABEL_29:
                *pointer_2 = load_picture_from_store(hash_picture_name_2, value_10, 0, 0, buffer_1);
            }
        }
    }
    if (*pointer_2 == -1 && textures_int_383c4c <= 39) {
        ++textures_int_383c4c;
        if ((buffer_1[0] & 1) != 0)
            text_1 = (const char *)buffer_1[2];
        else
            text_1 = (char *)buffer_1 + 1;
        write_log_line_cc1cc("[pictures] %s: %s", (const char *)pointer_1, text_1);
    }
    if ((buffer_1[0] & 1) != 0)
        operator_delete();
    return 1;
}

// Takes a picture from the game's store and makes it usable.
int64 load_picture_from_store(int64 arg_1, uint8 arg_2, uint32 arg_3, int arg_4, int64 arg_5) {
    int64 store_entry_start, operator_new_2, value_7, value_11, value_12, operator_new_3;
    uint32 value_1, value_2, overlay_texture_entry_2, value_16;
    int value_3, value_4, value_5, value_6, overlay_texture_entry, value_8, value_9, value_13, value_14, value_15;
    int128 wide_1, wide_2, wide_3, wide_4;
    char value_10;
    uint64 *pointer_1;
    uint64 *pointer_2;
    char *text_1;
    uint128 buffer_1[2];

    if (textures_byte_383c48) {
        if (textures_long_383bc0 == (uint64)block_383bc8 ||
            (store_entry_start = find_store_entry_start(&block_383ba8), textures_long_383bc0 == (uint64)block_383bc8)) {
            basic_string_copy_assign((uint8 *)arg_5, (uint8 *)&block_383bd8);
            return (uint32)-1;
        }
        if (store_entry_start) {
            if (parse_texture_entry_header(&block_383ba8, store_entry_start, &value_13)) {
                if (arg_2 == 2 && (value_13 > 512 || value_14 >= 257)) {
                    text_1 = aThePictureIsLa;
                } else {
                    if ((uint64)block_383b90 != *((uint64 *)&block_383b90 + 1)) {
                        pointer_1 = (uint64 *)block_383b90;
                        while (1) {
                            pointer_2 = (uint64 *)*pointer_1;
                            if (*(uint64 *)*pointer_1 == arg_1 && *((uint8 *)pointer_2 + 8) == arg_2 && *((uint32 *)pointer_2 + 3) == arg_3)
                                break;
                            if (++pointer_1 == *((uint64 **)&block_383b90 + 1))
                                goto LABEL_15;
                        }
                        value_10 = *((uint8 *)pointer_2 + 9);
                        if (value_10 == 3) {
                            text_1 = aThePictureCoul_0;
                            goto LABEL_42;
                        }
                        if (value_10 || !(uint8)arg_4)
                            return *((uint32 *)pointer_2 + 5);
                        goto LABEL_37;
                    }
                LABEL_15:
                    value_1 = arg_3;
                    value_16 = arg_3;
                    value_2 = arg_3;
                    if (arg_2 != 3) {
                        value_1 = value_13;
                        value_2 = value_14;
                    }
                    value_3 = 512;
                    if (arg_2 != 2)
                        value_3 = value_1;
                    value_4 = 256;
                    if (arg_2 != 2)
                        value_4 = value_2;
                    value_15 = arg_4;
                    if (!arg_2 && (value_3 > 2048 || value_4 >= 2049)) {
                        do {
                            do {
                                value_5 = value_4;
                                value_6 = value_3;
                                value_3 /= 2;
                                value_4 /= 2;
                            } while (value_6 > 4097);
                        } while (value_5 > 4097);
                    }
                    overlay_texture_entry = create_overlay_texture_entry(
                        &textures_data_1ec2d8, (*((uint64 *)&block_383b90 + 1) - (uint64)block_383b90) >> 3, value_3, value_4);
                    if (overlay_texture_entry >= 0) {
                        overlay_texture_entry_2 = overlay_texture_entry;
                        *(uint64 *)&buffer_1[0] = arg_1;
                        WORD4(buffer_1[0]) = arg_2;
                        HIGH32(buffer_1[0]) = value_16;
                        LOW32(buffer_1[1]) = value_3;
                        *(uint64 *)((char *)&buffer_1[1] + 4) = (uint32)overlay_texture_entry;
                        value_11 = 0;
                        wide_3 = 0;
                        wide_4 = 0;
                        operator_new_2 = operator_new(96);
                        wide_1 = *(uint128 *)((char *)buffer_1 + 12);
                        *(uint128 *)operator_new_2 = buffer_1[0];
                        AT(uint128, operator_new_2, 12) = wide_1;
                        AT(uint64, operator_new_2, 32) = 0;
                        AT(uint64, operator_new_2, 56) = 0;
                        AT(uint128, operator_new_2, 40) = 0;
                        wide_2 = 0;
                        value_12 = 0;
                        AT(uint64, operator_new_2, 80) = wide_4;
                        AT(uint128, operator_new_2, 64) = wide_3;
                        wide_3 = 0;
                        *(uint64 *)&wide_4 = 0;
                        AT(uint64, operator_new_2, 88) = 0;
                        operator_new_3 = operator_new_2;
                        append_picture_entry(&operator_new_3);
                        delete_picture_entry(&operator_new_3);
                        destroy_picture_entry_parts(buffer_1);
                        value_7 = *(uint64 *)(*((uint64 *)&block_383b90 + 1) - 8LL);
                        value_8 = 512;
                        if (arg_2 != 2)
                            value_8 = value_13;
                        AT(uint32, value_7, 32) = value_8;
                        value_9 = 256;
                        if (arg_2 != 2)
                            value_9 = value_14;
                        AT(uint32, value_7, 36) = value_9;
                        if (!textures_byte_383c54)
                            textures_byte_383c54 = forward_two_argument_call(run_picture_loader_thread, 0);
                        if ((uint8)value_15)
                            return (uint32)-2;
                        return overlay_texture_entry_2;
                    }
                    text_1 = aTooManyPicture;
                }
            } else {
                text_1 = aTheGameSPictur;
            }
        } else {
            text_1 = aTheGameHasNoPi;
        }
    LABEL_42:
        string_assign_cstring(arg_5, text_1);
        return (uint32)-1;
    }
    textures_byte_383c49 = 1;
LABEL_37:
    overlay_texture_entry_2 = -2;
    if (!textures_byte_383c54)
        textures_byte_383c54 = forward_two_argument_call(run_picture_loader_thread, 0);
    return overlay_texture_entry_2;
}

// Checks a picture's state and computes its placement.
char prepare_picture_for_drawing(int arg_1, Vec128 *pointer_1, int64 arg_2, double amount_1, double amount_2, vec_f4 vector_1_in,
                                 double amount_3, double amount_4, double amount_5, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, value_3;
    uint32 value_2;
    char value_4, value_7;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, inserted, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25;
    float amount_6;
    uint64 value_5, value_6;
    uint8 value_8;

    value_1 = *(uint64 *)(block_383b90 + 8LL * arg_1);
    if (AT(uint8, value_1, 9) == 3)
        return 0;
    if (AT(float, arg_2, 24) <= 0.0 ||
        ((value_2 = AT(uint8, value_1, 64), (value_2 & 1) == 0) ? (value_3 = value_2 >> 1) : (value_3 = AT(uint64, value_1, 72)),
         !value_3)) {
        value_4 = AT(uint8, value_1, 8);
        if (value_4 == 3)
            vector_1 = (Vec128)(uint32)int_16c594;
        else
            vector_1.m128_f32[0] = (float)AT(int, value_1, 32) / (float)AT(int, value_1, 16);
        vector_3 = mm_mul_ps(mm_shuffle_ps(vector_1, vector_1, 0), *pointer_1);
        vector_4 = (Vec128)pointer_1[1].m128_u64[0];
        if (value_4 == 3) {
            amount_6 = (float)AT(int, value_1, 12);
            vector_5 = (Vec128)mm_unpackhi_pd((Vec128)vector_3, (Vec128)vector_3);
            value_5 = AT(uint64, value_1, 32);
            value_6 = HIGH32(value_5);
            if ((int)value_5 > HIGH_INT32(value_5))
                LOW32(value_6) = value_5;
            vector_2.m128_f32[0] = (float)(int)value_6 / amount_6;
            vector_6 = mm_cvtepi32_ps((Vec128)value_5);
            vector_7 = mm_moveldup_ps(vector_2);
            vector_2.m128_f32[0] = vector_2.m128_f32[0] * amount_6;
            vector_8 =
                mm_add_ps(mm_mul_ps(vector_3, vector_7), mm_mul_ps(mm_sub_ps(mm_moveldup_ps(vector_2), vector_6), (Vec128)block_16bdd0));
            vector_9 = mm_add_ps(mm_mul_ps(vector_5, vector_7), vector_8);
            vector_10 = mm_and_ps(mm_cmpnlt_ps(vector_8, (Vec128)0LL), mm_min_ps(vector_6, vector_8));
            vector_11 = vector_6;
            vector_11.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_6.m128_f32[0]), AS(vec_f4, vector_9.m128_f32[0])));
            vector_12.m128_i32[0] = 0;
            vector_13 = mm_andnot_ps(mm_cmplt_ss(vector_9, (Vec128)0LL), vector_11);
            vector_13.m128_f32[0] = vector_13.m128_f32[0] - vector_10.m128_f32[0];
            if (*(float *)&int_16c594 > vector_13.m128_f32[0])
                return 0;
            vector_14 = mm_movehdup_ps(vector_9);
            vector_15 = mm_movehdup_ps(vector_6);
            vector_15.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_15.m128_f32[0]), AS(vec_f4, vector_14.m128_f32[0])));
            vector_16 = mm_andnot_ps(mm_cmplt_ss(vector_14, vector_12), vector_15);
            vector_16.m128_f32[0] = vector_16.m128_f32[0] - mm_movehdup_ps(vector_10).m128_f32[0];
            if (*(float *)&int_16c594 > vector_16.m128_f32[0])
                return 0;
            vector_17 = mm_sub_ps(vector_9, vector_8);
            vector_18 = mm_div_ps(mm_sub_ps(vector_10, vector_8), vector_17);
            inserted = mm_insert_ps(vector_10, vector_13, 32);
            vector_19 = mm_div_ps(mm_insert_ps(vector_13, vector_16, 16), vector_17);
            AT(Vec128, arg_2, 40) = mm_movelh_ps(vector_18, vector_19);
            vector_4 = mm_mul_ps(vector_4, vector_19);
            vector_3 = mm_insert_ps(inserted, vector_16, 48);
        }
        AT(Vec128, arg_2, 8) = vector_3;
        vector_20 = (Vec128)mm_unpackhi_pd((Vec128)vector_3, (Vec128)vector_3);
        vector_21 = mm_shuffle_ps(vector_3, vector_3, 255);
        vector_22 = vector_20;
        vector_22.m128_f32[0] = vector_20.m128_f32[0] * *(float *)&int_16c700;
        vector_21.m128_f32[0] = vector_21.m128_f32[0] * *(float *)&int_16c700;
        value_7 = mm_cvtsi128_si32((Vec128)mm_and_ps(mm_cmple_ps(vector_22, vector_4), mm_cmple_ps(vector_21, mm_movehdup_ps(vector_4))));
        vector_23 = (Vec128)block_16b8d0;
        vector_24 =
            mm_blendv_ps(mm_min_ps((Vec128)block_16bce0, vector_20), (Vec128)block_16b8d0, mm_cmplt_ps(vector_20, (Vec128)block_16b8d0));
        vector_25 = mm_cmplt_ps(vector_24, vector_4);
        value_8 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_25, vector_25));
        AT(uint32, arg_2, 24) = 0;
        AT(uint32, arg_2, 32) = 0;
        AT(uint32, arg_2, 28) = mm_cvtsi128_si32(mm_shufflelo_epi16(
            mm_cvttps_epi32(mm_blendv_ps(
                mm_max_ps(vector_23, vector_4), vector_24,
                (Vec128)mm_slli_epi32(mm_insert_epi8(mm_cvtsi32_si128((uint8)(value_8 | value_7)), (uint8)(value_7 | (value_8 >> 1)), 4),
                                      0x1Fu))),
            232));
    }
    AT(uint32, value_1, 24) = ++textures_int_383c50;
    return 1;
}

// Decodes a waiting picture's blocks into a texture.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
bool decode_picture_to_texture(int arg_1, int64 arg_2, uint64 arg_3, double amount_1, double amount_2, double amount_3, double amount_4,
                               double amount_5, double amount_6, double amount_7, double amount_8) {
    int value_1, value_3, value_4, value_5, epi32, value_7, value_12, value_13, value_14, value_15, value_16, value_17, value_19, value_20;
    int value_21, value_22, value_23, value_28, value_29, value_31, value_32, value_34, value_36, value_37, value_38, value_44, value_48,
        value_51;
    int value_52, value_53, value_55, value_58, value_60, value_61, value_62, value_63, value_67, value_69, value_71, value_72, value_75,
        value_77;
    int value_78, value_82, value_83, value_85, value_96, value_97, value_98, value_99, value_101, value_102, value_103, value_104,
        value_105, value_106;
    int value_107, value_110, value_112, value_113, value_118, value_120, value_122;
    bool result;
    Vec128 vector_1, vector_3, vector_4, vector_6, si128, inserted, vector_28, vector_31, vector_32, vector_34, vector_38, vector_40,
        vector_58, vector_59;
    Vec128 vector_62, vector_63, vector_65, vector_72, vector_78;
    Vec128 vector_2, vector_5, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec128 vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_29, vector_30,
        vector_33, vector_35, vector_36;
    Vec128 vector_37, vector_39, vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49,
        vector_50, vector_51, vector_52;
    Vec128 vector_53, vector_54, vector_55, vector_56, vector_57, vector_60, vector_61, vector_64, vector_66, vector_67, vector_68,
        vector_69, vector_70, vector_71;
    Vec128 vector_73, vector_74, vector_75, vector_76, vector_77;
    float amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19;
    uint32 value_2, value_6, value_18, value_50, value_54, value_73, value_87, value_90, value_94, value_108, value_109, value_115,
        value_117;
    int64 value_8, value_9, value_24, value_27, value_35, value_40, value_41, value_42, value_47, j, value_49, value_56, value_64, value_65;
    int64 value_66, value_68, value_70, value_76, i, value_81, value_84, value_86, value_88, value_89, value_91, value_92, value_93,
        value_100;
    int64 k, value_111, value_114, value_119, value_121, value_123;
    uint64 value_10, value_25, value_26, value_39, value_57, value_74, value_95, value_116;
    char value_11, value_59;
    int32 value_30, value_33, value_43, value_45, value_46;
    int32 value_79, value_80;
    const Vec128 *pointer_1;
    const Vec128 *pointer_2;
    const Vec128 *pointer_3;
    Vec128 *pointer_4;
    Vec128 *pointer_5;
    uint32 buffer_1[16];
    const Vec128 *pointer_6;

    pointer_1 = *(const Vec128 **)(block_383b90 + 8LL * arg_1);
    value_1 = pointer_1->m128i_u8[9];
    value_121 = arg_2;
    if (value_1) {
        if (value_1 != 2)
            goto LABEL_7;
        pointer_1->m128i_i8[9] = 0;
    }
    if (textures_byte_383c54)
        return 0;
    arg_2 = value_121;
    textures_byte_383c54 = forward_two_argument_call(run_picture_loader_thread, 0);
    LOW8(value_1) = pointer_1->m128i_i8[9];
LABEL_7:
    result = (uint8)value_1 == 1;
    if (arg_3 && (uint8)value_1 == 1) {
        pointer_2 = pointer_1 + 2;
        if (pointer_1[5].m128i_i64[1]) {
            vector_1 = mm_loadl_epi64(pointer_2);
            vector_76 = (Vec128)AT(uint64, arg_2, 8);
            vector_2 = (Vec128)AT(uint64, arg_2, 16);
            vector_3 = mm_cvtsi32_si128(AT(uint32, arg_2, 28));
            vector_4 = mm_cvtepu16_epi32(vector_3);
            vector_5 = mm_div_ps(vector_2, mm_cvtepi32_ps(vector_4));
            amount_9 = AT(float, arg_2, 24);
            vector_66 = vector_5;
            if (amount_9 <= 0.0) {
                value_75 = AT(uint32, arg_2, 32);
                value_76 = (uint32)(value_75 + mm_extract_epi16(vector_3, 1));
                value_77 = -value_75;
                result = 1;
                if ((int)value_76 <= -value_75)
                    return result;
                vector_73.m128_u64[0] = arg_3;
                value_78 = mm_extract_epi16(vector_3, 0) + value_75;
                vector_75.m128_i32[0] = value_78 - 1;
                value_79 = value_76 - 1;
                vector_56 = mm_movehdup_ps(vector_5);
                vector_57 = mm_movehdup_ps(vector_76);
                vector_70.m128_i32[0] = mm_cvtsi128_si32(vector_1);
                LOW32(value_123) = mm_extract_epi32(vector_1, 1);
                vector_58 = 0;
                vector_78.m128i_i32[0] = value_77;
                vector_68.m128_i32[0] = value_77;
                vector_71.m128_i32[0] = value_76 - 1;
                vector_69 = vector_56;
                vector_67 = vector_57;
                do {
                    LOW32(pointer_6) = value_77;
                    if (value_78 > value_77) {
                        do {
                            vector_77.m128_i32[0] = AT(uint32, arg_2, 36);
                            for (i = 0; i != 16; ++i) {
                                value_80 = vector_78.m128i_i32[0] + ((uint32)i >> 2);
                                if (value_80 >= (int)value_76)
                                    value_80 = value_79;
                                LOW32(value_81) = (int)(float)((float)((float)value_80 * vector_56.m128_f32[0]) + vector_57.m128_f32[0]);
                                value_82 = 0;
                                if ((int)value_81 <= 0)
                                    LOW32(value_81) = 0;
                                value_83 = (int)(float)((float)((float)(value_80 + 1) * vector_56.m128_f32[0]) + vector_57.m128_f32[0]);
                                if ((int)value_81 + 1 > value_83)
                                    value_83 = value_81 + 1;
                                if ((int)value_123 < value_83)
                                    value_83 = value_123;
                                LOW32(value_119) = 0;
                                vector_72 = vector_58;
                                if ((int)value_81 < value_83) {
                                    value_84 = value_76;
                                    value_85 = (uint32)pointer_6 + (i & 3);
                                    if (value_85 >= value_78)
                                        value_85 = vector_75.m128_i32[0];
                                    value_86 =
                                        (uint32)(int)(float)((float)((float)value_85 * vector_5.m128_f32[0]) + vector_76.m128_f32[0]);
                                    value_87 = 0;
                                    if ((int)value_86 <= 0)
                                        value_86 = 0;
                                    value_88 =
                                        (uint32)(int)(float)((float)((float)(value_85 + 1) * vector_5.m128_f32[0]) + vector_76.m128_f32[0]);
                                    if ((int)value_86 + 1 > (int)value_88)
                                        value_88 = (uint32)(value_86 + 1);
                                    if (vector_70.m128_i32[0] < (int)value_88)
                                        value_88 = vector_70.m128_u32[0];
                                    value_81 = (uint32)value_81;
                                    value_89 = (uint32)value_83;
                                    vector_59 = mm_load_si128(&vector_72);
                                    value_90 = value_119;
                                    value_91 = 4LL * (uint32)value_81;
                                    do {
                                        if ((int)value_86 < (int)value_88) {
                                            value_92 = 0;
                                            do
                                                vector_59 = mm_add_epi32(
                                                    vector_59,
                                                    mm_cvtepu8_epi32(*(uint32 *)(4 * value_86 + pointer_1[5].m128i_i64[1] +
                                                                                 value_91 * pointer_1[2].m128i_i32[0] + 4 * value_92++)));
                                            while (value_88 - value_86 != value_92);
                                            value_90 += value_92;
                                            value_87 = value_90;
                                        }
                                        ++value_81;
                                        value_91 += 4;
                                    } while (value_81 != value_89);
                                    vector_72 = vector_59;
                                    LOW32(value_119) = value_90;
                                    if (value_87) {
                                        value_93 = 0;
                                        pointer_4 = &vector_72;
                                        value_82 = 0;
                                        value_76 = value_84;
                                        value_79 = vector_71.m128_i32[0];
                                        do {
                                            value_82 |= (((value_87 >> 1) + pointer_4->m128i_i32[0]) / value_87) << value_93;
                                            value_93 += 8;
                                            pointer_4 = (Vec128 *)((char *)pointer_4 + 4);
                                        } while (value_93 != 32);
                                    } else {
                                        value_82 = 0;
                                        value_76 = value_84;
                                        value_79 = vector_71.m128_i32[0];
                                    }
                                }
                                if (vector_77.m128_i32[0]) {
                                    value_94 = BYTE1(value_82);
                                    if (BYTE2(value_82) > (uint32)BYTE1(value_82))
                                        value_94 = BYTE2(value_82);
                                    if (value_94 <= (uint8)value_82)
                                        value_94 = (uint8)value_82;
                                    value_82 = (value_94 << 24) | value_82 & 0xFFFFFF;
                                }
                                buffer_1[i] = value_82;
                            }
                            value_95 = vector_73.m128_u64[0];
                            encode_bc_texture_block(buffer_1, vector_73.m128_i32[0]);
                            vector_58 = 0;
                            vector_57.m128_i32[0] = vector_67.m128_i32[0];
                            vector_56.m128_i32[0] = vector_69.m128_i32[0];
                            vector_5.m128_i32[0] = vector_66.m128_i32[0];
                            vector_73.m128_u64[0] = value_95 + 16;
                            LOW32(pointer_6) = (uint32)pointer_6 + 4;
                            arg_2 = value_121;
                        } while ((int)pointer_6 < value_78);
                    }
                    vector_78.m128i_i32[0] += 4;
                    value_77 = vector_68.m128_i32[0];
                } while (vector_78.m128i_i32[0] < (int)value_76);
            } else {
                vector_77 = (Vec128)-1LL;
                vector_6 = mm_add_epi32(vector_1, (Vec128)-1LL);
                value_2 = AT(uint32, arg_2, 32);
                vector_7 = mm_add_ps(mm_add_ps(vector_2, vector_76), (Vec128)block_16b2f0);
                vector_8 = mm_cvtepi32_ps(mm_max_epi32((Vec128)0LL, mm_cvttps_epi32(vector_76)));
                vector_9 = mm_blendv_ps(mm_min_ps(mm_cvtepi32_ps(vector_6), vector_7), vector_8, mm_cmplt_ps(vector_7, vector_8));
                si128 = mm_add_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_2), 80), vector_4);
                value_3 = -value_2;
                result = 1;
                vector_68.m128_i32[0] = mm_extract_epi32(si128, 1);
                if (vector_68.m128_i32[0] <= value_3)
                    return result;
                value_4 = arg_3;
                vector_10 = vector_5;
                vector_10.m128_f32[0] = fmaxf(vector_5.m128_f32[0], mm_movehdup_ps(vector_5).m128_f32[0]) / (float)(amount_9 + amount_9);
                vector_69 = vector_10;
                LOW32(pointer_6) = mm_cvtsi128_si32(si128);
                vector_77 = (Vec128)mm_add_epi32(mm_load_si128((const Vec128 *)&vector_77), si128);
                vector_11 = mm_movehdup_ps(vector_9);
                vector_75 = vector_8;
                vector_67 = mm_movehdup_ps(vector_8);
                value_5 = mm_cvtsi128_si32(vector_6);
                epi32 = mm_extract_epi32(vector_6, 1);
                LOW32(value_123) = value_3;
                vector_74.m128_i32[0] = value_3;
                vector_71 = vector_9;
                vector_70 = (Vec128)si128;
                vector_73 = vector_11;
                do {
                    value_6 = value_3;
                    if ((int)pointer_6 > value_3) {
                        do {
                            value_7 = AT(uint32, arg_2, 36);
                            value_8 = pointer_1[5].m128i_i64[1];
                            value_9 = pointer_1[2].m128i_i32[0];
                            vector_78.m128i_i32[0] = value_6;
                            inserted = mm_insert_epi32(mm_cvtsi32_si128(value_6), value_123, 1);
                            value_10 = 0;
                            vector_12 = vector_75;
                            amount_10 = vector_69.m128_f32[0];
                            vector_13 = vector_67;
                            do {
                                vector_14 =
                                    (Vec128)mm_add_epi32(mm_blend_epi16(mm_and_si128(mm_cvtsi32_si128(3u), (Vec128)value_10),
                                                                        mm_srli_epi32(mm_shuffle_epi32((Vec128)value_10, 80), 2u), 12),
                                                         inserted);
                                vector_15 = mm_add_ps(mm_add_ps(mm_mul_ps(mm_add_ps(mm_cvtepi32_ps((Vec128)mm_blendv_ps(
                                                                                        vector_77, vector_14,
                                                                                        (Vec128)mm_cmpgt_epi32(si128, (Vec128)vector_14))),
                                                                                    (Vec128)block_16c210),
                                                                          vector_5),
                                                                vector_76),
                                                      (Vec128)block_16bdd0);
                                vector_16 = mm_cmplt_ps(vector_9, vector_15);
                                value_11 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_16, vector_16));
                                vector_17 = vector_9;
                                if ((value_11 & 1) == 0)
                                    vector_17 = vector_15;
                                vector_18 = mm_movehdup_ps(vector_15);
                                vector_19 = vector_11;
                                if ((value_11 & 2) == 0)
                                    vector_19 = vector_18;
                                vector_20 = mm_cmplt_ss(vector_15, vector_12);
                                vector_21 = mm_or_ps(mm_and_ps(vector_20, vector_12), mm_andnot_ps(vector_20, vector_17));
                                vector_22 = mm_cmplt_ss(vector_18, vector_13);
                                value_12 = (int)vector_21.m128_f32[0];
                                vector_23 = mm_or_ps(mm_and_ps(vector_22, vector_13), mm_andnot_ps(vector_22, vector_19));
                                value_13 = (int)vector_23.m128_f32[0];
                                value_14 = (int)vector_21.m128_f32[0] + 1;
                                if (value_14 >= value_5)
                                    value_14 = value_5;
                                value_15 = value_13 + 1;
                                if (value_13 + 1 >= epi32)
                                    value_15 = epi32;
                                amount_11 = vector_21.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_21)).m128_f32[0];
                                amount_12 = vector_23.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_23)).m128_f32[0];
                                vector_24 = (Vec128)(uint32)int_16c594;
                                vector_25 = 0;
                                vector_25.m128_f32[0] =
                                    (float)((float)((float)((float)((float)((float)((float)((float)*(uint8 *)(value_8 +
                                                                                                              4 * value_9 * value_15 +
                                                                                                              4LL * value_12 + 3) /
                                                                                            *(float *)&int_16c898) *
                                                                                    (float)(*(float *)&int_16c594 - amount_11)) +
                                                                            (float)((float)((float)*(uint8 *)(value_8 +
                                                                                                              4 * value_9 * value_15 +
                                                                                                              4LL * value_14 + 3) /
                                                                                            *(float *)&int_16c898) *
                                                                                    amount_11)) *
                                                                    amount_12) +
                                                            (float)((float)(*(float *)&int_16c594 - amount_12) *
                                                                    (float)((float)((float)((float)*(uint8 *)(value_8 +
                                                                                                              4 * value_9 * value_13 +
                                                                                                              4LL * value_12 + 3) /
                                                                                            *(float *)&int_16c898) *
                                                                                    (float)(*(float *)&int_16c594 - amount_11)) +
                                                                            (float)((float)((float)*(uint8 *)(value_8 +
                                                                                                              4 * value_9 * value_13 +
                                                                                                              4LL * value_14 + 3) /
                                                                                            *(float *)&int_16c898) *
                                                                                    amount_11)))) +
                                                    *(float *)&int_16c744) /
                                            amount_10) +
                                    *(float *)&int_16c700;
                                vector_24.m128_f32[0] = fminf(*(float *)&int_16c594, vector_25.m128_f32[0]);
                                vector_26.m128_i32[0] = int_16c598;
                                amount_13 = mm_andnot_ps(mm_cmplt_ss(vector_25, vector_26), vector_24).m128_f32[0];
                                value_16 = (int)(float)((float)((float)((float)(*(float *)&int_16c910 - (float)(amount_13 + amount_13)) *
                                                                        (float)(amount_13 * amount_13)) *
                                                                *(float *)&int_16c898) +
                                                        *(float *)&int_16c700);
                                if (value_7) {
                                    value_17 = value_16 | (value_16 << 16) | (value_16 << 8);
                                    value_18 = (uint8)((uint16)(value_16 | ((uint16)value_16 << 8)) >> 8);
                                    if (BYTE2(value_17) > value_18)
                                        value_18 = (uint8)((value_16 | (value_16 << 16) | (uint32)(value_16 << 8)) >> 16);
                                    if (value_18 <= (uint8)(int)(float)((float)((float)((float)(*(float *)&int_16c910 -
                                                                                                (float)(amount_13 + amount_13)) *
                                                                                        (float)(amount_13 * amount_13)) *
                                                                                *(float *)&int_16c898) +
                                                                        *(float *)&int_16c700))
                                        value_18 = (uint8)(int)(float)((float)((float)((float)(*(float *)&int_16c910 -
                                                                                               (float)(amount_13 + amount_13)) *
                                                                                       (float)(amount_13 * amount_13)) *
                                                                               *(float *)&int_16c898) +
                                                                       *(float *)&int_16c700);
                                    value_19 = (value_18 << 24) | value_17 & 0xFFFFFF;
                                } else {
                                    value_19 = (value_16 << 24) | (value_16 << 16) | value_16 | (value_16 << 8);
                                }
                                buffer_1[value_10++] = value_19;
                            } while (value_10 != 16);
                            encode_bc_texture_block(buffer_1, value_4);
                            vector_11 = vector_73;
                            si128 = mm_load_si128((const Vec128 *)&vector_70);
                            vector_9 = vector_71;
                            vector_5 = vector_66;
                            value_6 = vector_78.m128i_i32[0] + 4;
                            value_4 += 16;
                            arg_2 = value_121;
                        } while (vector_78.m128i_i32[0] + 4 < (int)pointer_6);
                    }
                    LOW32(value_123) = value_123 + 4;
                    value_3 = vector_74.m128_i32[0];
                } while ((int)value_123 < vector_68.m128_i32[0]);
            }
        } else {
            vector_73.m128_u64[0] = arg_3;
            vector_27 = (Vec128)AT(uint32, arg_2, 8);
            amount_14 = AT(float, arg_2, 12);
            value_20 = (int)vector_27.m128_f32[0];
            value_21 = (int)amount_14;
            if (!AT(uint32, arg_2, 36) && AT(float, arg_2, 24) <= 0.0 &&
                vector_27.m128_f32[0] == mm_cvtepi32_ps(mm_cvttps_epi32(vector_27)).m128_f32[0] && amount_14 == (float)value_21 &&
                (value_20 & 3) == 0 && (value_21 & 3) == 0 && (value_22 = AT(uint16, arg_2, 28), AT(float, arg_2, 16) == (float)value_22) &&
                (value_23 = AT(uint16, arg_2, 30), AT(float, arg_2, 20) == (float)value_23)) {
                result = 1;
                if (!(uint16)value_23)
                    return result;
                vector_77.m128_u64[0] = (4 * value_22 + 12) & 0xFFFFFFF0;
                value_24 = (uint32)(value_21 >> 2);
                value_25 = 0;
                value_26 = vector_73.m128_u64[0];
                vector_76.m128_u64[0] = (uint32)(value_20 >> 2);
                do {
                    value_27 = value_24;
                    memcpy_import();
                    value_24 = value_27;
                    ++value_25;
                    value_26 += vector_77.m128_u64[0];
                } while (value_25 < ((uint32)AT(uint16, value_121, 30) + 3) >> 2);
            } else {
                value_28 = value_20 / 4;
                value_29 = value_21 / 4;
                value_30 = pointer_1[2].m128i_i32[0];
                value_31 = value_30 + 3;
                value_32 = value_30 + 6;
                if (value_31 >= 0)
                    value_32 = value_31;
                value_33 = pointer_1[2].m128i_i32[1];
                value_34 = value_32 >> 2;
                value_35 = (uint32)((int)(float)(vector_27.m128_f32[0] + AT(float, arg_2, 16)) / 4 + 1);
                if (value_34 < (int)value_35)
                    value_35 = (uint32)value_34;
                value_36 = value_33 + 3;
                value_37 = value_33 + 6;
                if (value_36 >= 0)
                    value_37 = value_36;
                value_38 = value_37 >> 2;
                value_39 = (uint32)((int)(float)(amount_14 + AT(float, arg_2, 20)) / 4 + 1);
                if (value_38 < (int)value_39)
                    value_39 = (uint32)value_38;
                value_123 = value_35;
                value_40 = 4LL * ((int)value_35 - value_28);
                vector_74.m128_u64[0] = value_39;
                vector_76.m128_i32[0] = value_29;
                value_41 = value_40 * ((int)value_39 - value_29);
                vector_72 = 0;
                value_119 = 0;
                if (4 * value_41) {
                    pointer_3 = pointer_2;
                    vector_allocate_u32(vector_72.m128i_i64, 4 * value_41);
                    value_42 = vector_72.m128i_i64[1];
                    memset();
                    pointer_2 = pointer_3;
                    vector_72.m128i_i64[1] = value_42 + 16 * value_41;
                }
                if (vector_74.m128_i32[0] > vector_76.m128_i32[0]) {
                    vector_78.m128i_i32[0] = vector_76.m128_i32[0];
                    pointer_6 = pointer_2;
                    do {
                        if ((int)value_123 > value_28) {
                            value_43 = 4 * (vector_78.m128i_i32[0] - vector_76.m128_i32[0]);
                            value_44 = value_28;
                            do {
                                vector_77.m128_i32[0] = value_44;
                                decode_surface_bc7_block(pointer_2, value_44, vector_78.m128i_i32[0], buffer_1);
                                value_45 = vector_77.m128_i32[0];
                                value_46 = 4 * (vector_77.m128_i32[0] - value_28);
                                value_47 = vector_72.m128i_i64[0];
                                for (j = 0; j != 16; ++j) {
                                    value_48 = HIGH8(buffer_1[j]);
                                    *(uint32 *)(value_47 + 4 * value_40 * (int)(value_43 + ((uint32)j >> 2)) + 4 * (value_46 | j & 3)) =
                                        ((32897 * (uint32)(uint16)(value_48 * (uint8)BYTE1(buffer_1[j]) + 127)) >> 15) & 0x1FF00 |
                                        ((32897 * (uint32)(uint16)(value_48 * (uint8)BYTE2(buffer_1[j]) + 127)) >> 7) & 0x1FF0000 |
                                        buffer_1[j] & 0xFF000000 | ((uint16)(value_48 * (uint8)buffer_1[j] + 127) / 0xFFu);
                                }
                                value_44 = value_45 + 1;
                                pointer_2 = pointer_6;
                            } while (value_44 != (uint32)value_123);
                        }
                        ++vector_78.m128i_i32[0];
                    } while (vector_78.m128i_i32[0] != vector_74.m128_i32[0]);
                }
                vector_28 = mm_loadl_epi64(pointer_2);
                value_49 = value_121;
                vector_29 = (Vec128)AT(uint64, value_121, 8);
                vector_30 = (Vec128)AT(uint64, value_121, 16);
                vector_31 = mm_cvtsi32_si128(AT(uint32, value_121, 28));
                vector_32 = mm_cvtepu16_epi32(vector_31);
                vector_33 = mm_div_ps(vector_30, mm_cvtepi32_ps(vector_32));
                amount_15 = AT(float, value_121, 24);
                vector_67 = vector_29;
                vector_68 = vector_33;
                if (amount_15 <= 0.0) {
                    value_96 = AT(uint32, value_121, 32);
                    vector_75.m128_u64[0] = (uint32)(value_96 + mm_extract_epi16(vector_31, 1));
                    value_122 = -value_96;
                    if (vector_75.m128_i32[0] > -value_96) {
                        vector_78.m128i_i64[0] = (uint32)(mm_extract_epi16(vector_31, 0) + value_96);
                        vector_71.m128_i32[0] = vector_78.m128i_i32[0] - 1;
                        vector_70.m128_i32[0] = vector_75.m128_i32[0] - 1;
                        value_97 = 4 * vector_74.m128_i32[0] - 1;
                        vector_76.m128_i32[0] *= 4;
                        value_98 = 4 * value_123 - 1;
                        value_99 = 4 * value_28;
                        vector_60 = mm_movehdup_ps(vector_33);
                        vector_61 = mm_movehdup_ps(vector_29);
                        vector_66.m128_i32[0] = mm_cvtsi128_si32(vector_28);
                        vector_69.m128_i32[0] = mm_extract_epi32(vector_28, 1);
                        vector_62 = 0;
                        LOW32(pointer_6) = value_122;
                        vector_74 = vector_60;
                        vector_64 = vector_61;
                        do {
                            for (vector_77.m128_i32[0] = value_122; vector_77.m128_i32[0] < vector_78.m128i_i32[0]; value_49 = value_121) {
                                LOW32(value_123) = AT(uint32, value_49, 36);
                                value_100 = vector_72.m128i_i64[0];
                                for (k = 0; k != 16; ++k) {
                                    value_101 = vector_77.m128_i32[0] + (k & 3);
                                    if (value_101 >= vector_78.m128i_i32[0])
                                        value_101 = vector_71.m128_i32[0];
                                    value_102 = (uint32)pointer_6 + ((uint32)k >> 2);
                                    if (value_102 >= vector_75.m128_i32[0])
                                        value_102 = vector_70.m128_i32[0];
                                    value_103 = (int)(float)((float)((float)value_101 * vector_33.m128_f32[0]) + vector_29.m128_f32[0]);
                                    value_104 = 0;
                                    if (value_103 <= 0)
                                        value_103 = 0;
                                    value_105 = (int)(float)((float)((float)value_102 * vector_60.m128_f32[0]) + vector_61.m128_f32[0]);
                                    if (value_105 <= 0)
                                        value_105 = 0;
                                    value_106 =
                                        (int)(float)((float)((float)(value_101 + 1) * vector_33.m128_f32[0]) + vector_29.m128_f32[0]);
                                    if (value_103 + 1 > value_106)
                                        value_106 = value_103 + 1;
                                    if (vector_66.m128_i32[0] < value_106)
                                        value_106 = vector_66.m128_i32[0];
                                    value_107 =
                                        (int)(float)((float)((float)(value_102 + 1) * vector_60.m128_f32[0]) + vector_61.m128_f32[0]);
                                    if (value_105 + 1 > value_107)
                                        value_107 = value_105 + 1;
                                    if (vector_69.m128_i32[0] < value_107)
                                        value_107 = vector_69.m128_i32[0];
                                    value_117 = 0;
                                    vector_65 = vector_62;
                                    if (value_105 < value_107) {
                                        vector_63 = mm_load_si128(&vector_65);
                                        value_108 = 0;
                                        value_109 = value_117;
                                        do {
                                            if (value_103 < value_106) {
                                                value_110 = value_97;
                                                if (value_105 < value_97)
                                                    value_110 = value_105;
                                                value_111 = value_100 + 4 * value_40 * (value_110 - vector_76.m128_i32[0]);
                                                value_112 = value_103;
                                                do {
                                                    value_113 = value_98;
                                                    if (value_112 < value_98)
                                                        value_113 = value_112;
                                                    vector_63 = mm_add_epi32(
                                                        vector_63, mm_cvtepu8_epi32(*(uint32 *)(value_111 + 4LL * (value_113 - value_99))));
                                                    ++value_109;
                                                    ++value_112;
                                                    value_108 = value_109;
                                                } while (value_106 != value_112);
                                            }
                                            ++value_105;
                                        } while (value_105 != value_107);
                                        vector_65 = vector_63;
                                        value_117 = value_109;
                                        if (value_108) {
                                            value_114 = 0;
                                            pointer_5 = &vector_65;
                                            value_104 = 0;
                                            do {
                                                value_104 |= (((value_108 >> 1) + pointer_5->m128i_i32[0]) / value_108) << value_114;
                                                value_114 += 8;
                                                pointer_5 = (Vec128 *)((char *)pointer_5 + 4);
                                            } while (value_114 != 32);
                                        } else {
                                            value_104 = 0;
                                        }
                                    }
                                    if ((uint32)value_123) {
                                        value_115 = BYTE1(value_104);
                                        if (BYTE2(value_104) > (uint32)BYTE1(value_104))
                                            value_115 = BYTE2(value_104);
                                        if (value_115 <= (uint8)value_104)
                                            value_115 = (uint8)value_104;
                                        value_104 = (value_115 << 24) | value_104 & 0xFFFFFF;
                                    }
                                    buffer_1[k] = value_104;
                                }
                                value_116 = vector_73.m128_u64[0];
                                encode_bc_texture_block(buffer_1, vector_73.m128_i32[0]);
                                vector_62 = 0;
                                vector_61.m128_i32[0] = vector_64.m128_i32[0];
                                vector_60.m128_i32[0] = vector_74.m128_i32[0];
                                vector_33.m128_i32[0] = vector_68.m128_i32[0];
                                vector_29.m128_i32[0] = vector_67.m128_i32[0];
                                vector_73.m128_u64[0] = value_116 + 16;
                                vector_77.m128_i32[0] += 4;
                            }
                            LOW32(pointer_6) = (uint32)pointer_6 + 4;
                        } while ((int)pointer_6 < vector_75.m128_i32[0]);
                    }
                } else {
                    vector_77 = (Vec128)-1LL;
                    vector_34 = mm_add_epi32(vector_28, (Vec128)-1LL);
                    vector_35 = mm_add_ps(mm_add_ps(vector_30, vector_29), (Vec128)block_16b2f0);
                    vector_70 = mm_cvtepi32_ps(mm_max_epi32((Vec128)0LL, mm_cvttps_epi32(vector_29)));
                    vector_36 = mm_blendv_ps(mm_min_ps(mm_cvtepi32_ps(vector_34), vector_35), vector_70, mm_cmplt_ps(vector_35, vector_70));
                    value_50 = AT(uint32, value_121, 32);
                    vector_78 = mm_add_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_50), 80), vector_32);
                    value_120 = -value_50;
                    value_118 = mm_extract_epi32(vector_78, 1);
                    if (value_118 > (int)-value_50) {
                        vector_37 = vector_33;
                        vector_37.m128_f32[0] =
                            fmaxf(vector_33.m128_f32[0], mm_movehdup_ps(vector_33).m128_f32[0]) / (float)(amount_15 + amount_15);
                        vector_69 = vector_37;
                        vector_38 = mm_load_si128(&vector_78);
                        vector_71.m128_i32[0] = mm_cvtsi128_si32(vector_38);
                        vector_77 = (Vec128)mm_add_epi32(mm_load_si128((const Vec128 *)&vector_77), vector_38);
                        value_51 = 4 * vector_74.m128_i32[0] - 1;
                        vector_76.m128_i32[0] *= 4;
                        value_52 = 4 * value_123 - 1;
                        value_53 = 4 * value_28;
                        vector_39 = mm_movehdup_ps(vector_36);
                        vector_64 = mm_movehdup_ps(vector_70);
                        value_122 = mm_cvtsi128_si32(vector_34);
                        LOW32(value_123) = mm_extract_epi32(vector_34, 1);
                        vector_75.m128_i32[0] = value_120;
                        vector_66 = vector_36;
                        vector_74 = vector_39;
                        do {
                            value_54 = value_120;
                            if (vector_71.m128_i32[0] > value_120) {
                                do {
                                    value_55 = AT(uint32, value_49, 36);
                                    value_56 = vector_72.m128i_i64[0];
                                    LOW32(pointer_6) = value_54;
                                    vector_40 = mm_insert_epi32(mm_cvtsi32_si128(value_54), vector_75.m128_i32[0], 1);
                                    value_57 = 0;
                                    vector_41 = vector_70;
                                    amount_16 = vector_69.m128_f32[0];
                                    vector_42 = vector_64;
                                    value_58 = value_122;
                                    do {
                                        vector_43 = (Vec128)mm_add_epi32(
                                            mm_blend_epi16(mm_and_si128(mm_cvtsi32_si128(3u), (Vec128)value_57),
                                                           mm_srli_epi32(mm_shuffle_epi32((Vec128)value_57, 80), 2u), 12),
                                            vector_40);
                                        vector_44 =
                                            mm_add_ps(mm_add_ps(mm_mul_ps(mm_add_ps(mm_cvtepi32_ps((Vec128)mm_blendv_ps(
                                                                                        vector_77, vector_43,
                                                                                        (Vec128)mm_cmpgt_epi32(mm_load_si128(&vector_78),
                                                                                                               (Vec128)vector_43))),
                                                                                    (Vec128)block_16c210),
                                                                          vector_33),
                                                                vector_29),
                                                      (Vec128)block_16bdd0);
                                        vector_45 = mm_cmplt_ps(vector_36, vector_44);
                                        value_59 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_45, vector_45));
                                        vector_46 = vector_36;
                                        if ((value_59 & 1) == 0)
                                            vector_46 = vector_44;
                                        vector_47 = mm_movehdup_ps(vector_44);
                                        vector_48 = vector_39;
                                        if ((value_59 & 2) == 0)
                                            vector_48 = vector_47;
                                        vector_49 = mm_cmplt_ss(vector_44, vector_41);
                                        vector_50 = mm_or_ps(mm_and_ps(vector_49, vector_41), mm_andnot_ps(vector_49, vector_46));
                                        vector_51 = mm_cmplt_ss(vector_47, vector_42);
                                        value_60 = (int)vector_50.m128_f32[0];
                                        vector_52 = mm_or_ps(mm_and_ps(vector_51, vector_42), mm_andnot_ps(vector_51, vector_48));
                                        value_61 = (int)vector_52.m128_f32[0];
                                        value_62 = (int)vector_50.m128_f32[0] + 1;
                                        if (value_62 >= value_58)
                                            value_62 = value_58;
                                        value_63 = value_61 + 1;
                                        if (value_61 + 1 >= (int)value_123)
                                            value_63 = value_123;
                                        if (value_61 >= value_51)
                                            value_61 = value_51;
                                        value_64 = value_40 * (value_61 - vector_76.m128_i32[0]);
                                        if (value_60 >= value_52)
                                            value_60 = value_52;
                                        value_65 = value_60 - value_53;
                                        value_66 = value_56 + 4 * value_64;
                                        value_67 = *(uint8 *)(value_66 + 4 * value_65 + 3);
                                        if (value_62 >= value_52)
                                            value_62 = value_52;
                                        value_68 = value_62 - value_53;
                                        value_69 = *(uint8 *)(value_66 + 4 * value_68 + 3);
                                        amount_17 = vector_50.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_50)).m128_f32[0];
                                        amount_18 = vector_52.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_52)).m128_f32[0];
                                        vector_53 = (Vec128)(uint32)int_16c594;
                                        if (value_63 >= value_51)
                                            value_63 = value_51;
                                        value_70 = value_56 + 4 * value_40 * (value_63 - vector_76.m128_i32[0]);
                                        vector_54 = 0;
                                        vector_54.m128_f32[0] =
                                            (float)((float)((float)((float)((float)((float)((float)((float)*(uint8 *)(value_70 +
                                                                                                                      4 * value_65 + 3) /
                                                                                                    *(float *)&int_16c898) *
                                                                                            (float)(*(float *)&int_16c594 - amount_17)) +
                                                                                    (float)((float)((float)*(uint8 *)(value_70 +
                                                                                                                      4 * value_68 + 3) /
                                                                                                    *(float *)&int_16c898) *
                                                                                            amount_17)) *
                                                                            amount_18) +
                                                                    (float)((float)(*(float *)&int_16c594 - amount_18) *
                                                                            (float)((float)((float)((float)value_67 /
                                                                                                    *(float *)&int_16c898) *
                                                                                            (float)(*(float *)&int_16c594 - amount_17)) +
                                                                                    (float)((float)((float)value_69 /
                                                                                                    *(float *)&int_16c898) *
                                                                                            amount_17)))) +
                                                            *(float *)&int_16c744) /
                                                    amount_16) +
                                            *(float *)&int_16c700;
                                        vector_53.m128_f32[0] = fminf(*(float *)&int_16c594, vector_54.m128_f32[0]);
                                        vector_55.m128_i32[0] = int_16c598;
                                        amount_19 = mm_andnot_ps(mm_cmplt_ss(vector_54, vector_55), vector_53).m128_f32[0];
                                        value_71 =
                                            (int)(float)((float)((float)((float)(*(float *)&int_16c910 - (float)(amount_19 + amount_19)) *
                                                                         (float)(amount_19 * amount_19)) *
                                                                 *(float *)&int_16c898) +
                                                         *(float *)&int_16c700);
                                        value_72 = (value_71 << 24) | (value_71 << 16) | value_71 | (value_71 << 8);
                                        if (value_55) {
                                            value_73 = (uint8)((uint16)(value_71 | ((uint16)value_71 << 8)) >> 8);
                                            if (BYTE2(value_72) > (uint32)BYTE1(value_72))
                                                value_73 = BYTE2(value_72);
                                            if (value_73 <= (uint8)(int)(float)((float)((float)((float)(*(float *)&int_16c910 -
                                                                                                        (float)(amount_19 + amount_19)) *
                                                                                                (float)(amount_19 * amount_19)) *
                                                                                        *(float *)&int_16c898) +
                                                                                *(float *)&int_16c700))
                                                value_73 = (uint8)(int)(float)((float)((float)((float)(*(float *)&int_16c910 -
                                                                                                       (float)(amount_19 + amount_19)) *
                                                                                               (float)(amount_19 * amount_19)) *
                                                                                       *(float *)&int_16c898) +
                                                                               *(float *)&int_16c700);
                                            value_72 =
                                                (value_73 << 24) | (value_71 << 16) & 0xFFFFFF | (value_71 | (value_71 << 8)) & 0xFFFFFF;
                                        }
                                        buffer_1[value_57++] = value_72;
                                    } while (value_57 != 16);
                                    value_74 = vector_73.m128_u64[0];
                                    encode_bc_texture_block(buffer_1, vector_73.m128_i32[0]);
                                    vector_39 = vector_74;
                                    vector_36 = vector_66;
                                    vector_33 = vector_68;
                                    vector_29 = vector_67;
                                    value_54 = (uint32)pointer_6 + 4;
                                    vector_73.m128_u64[0] = value_74 + 16;
                                    value_49 = value_121;
                                } while ((int)pointer_6 + 4 < vector_71.m128_i32[0]);
                            }
                            vector_75.m128_i32[0] += 4;
                        } while (vector_75.m128_i32[0] < value_118);
                    }
                }
                if (vector_72.m128i_i64[0]) {
                    vector_72.m128i_i64[1] = vector_72.m128i_i64[0];
                    operator_delete();
                }
            }
        }
        return 1;
    }
    return result;
}
#endif

// Thread that opens the store and loads requested pictures.
int64 run_picture_loader_thread(void) {
    int64 value_1, result, value_2, value_3, value_5, value_6, value_8, stbi_load, value_9, value_19, value_25, i, value_28, value_30;
    int64 value_31, value_33, value_34, value_36, value_38, value_39, j, value_42, value_43, value_47, value_48, value_61, value_62,
        value_63;
    int64 value_64, value_65, value_66, value_67, value_68, value_69, value_70, value_73, value_74, value_78;
    uint64 value_4, value_10, value_12, value_18, value_20, value_40, value_45, value_46, value_60, value_71, value_72;
    uint32 value_7, value_32, value_53, value_55, value_56, value_58;
    int value_11, value_13, value_14, value_15, value_16, value_17, value_21, value_22, value_23, value_24, value_26, value_29, value_41,
        value_44;
    int value_49, value_50, value_51, value_54, value_57, value_75, value_76, value_77;
    int value_27;
    char value_35, value_37;
    Vec128 vector_1;
    bool value_52, value_59;
    int128 wide_1, wide_2;
    const char *text_1;
    const char *text_2;
    int *pointer_1;
    int *pointer_2;
    char *text_3;
    int *pointer_3;
    char *text_4;
    char *text_5;
    uint32 *pointer_4;
    int64 *pointer_5;
    int64 *pointer_6;
    uint32 buffer_1[16];
    char *text_6;
    int64 *pointer_7;

    if (textures_byte_383c49 == 1 && !textures_byte_383c48) {
        if (find_game_class_method(aPlatformTtdbUi, &textures_data_383c58))
            open_texture_store(&wide_2, &block_383ba8, read_texture_store_bytes, 0, pause_loader_periodically);
        else
            string_assign_from_cstring((int64 *)&wide_2, aTheGameSPictur_0);
        if ((block_383bd8 & 1) != 0)
            operator_delete();
        long_383be8 = value_70;
        block_383bd8 = wide_2;
        value_1 = (uint8)wide_2 >> 1;
        if ((wide_2 & 1) != 0)
            value_1 = *((uint64 *)&block_383bd8 + 1);
        textures_byte_383c48 = 1;
        text_1 = (char *)&block_383bd8 + 1;
        if ((wide_2 & 1) != 0)
            text_1 = (const char *)value_70;
        text_2 = aTheStoreIsOpen;
        if (value_1)
            text_2 = text_1;
        write_log_line_cc1cc("[pictures] game photos: %s", text_2);
    }
    result = *((uint64 *)&block_383b90 + 1);
    value_2 = block_383b90;
    value_3 = *((uint64 *)&block_383b90 + 1) - block_383b90;
    if (*((uint64 *)&block_383b90 + 1) == (uint64)block_383b90)
        goto LABEL_136;
    value_4 = 0;
    do {
        value_5 = value_2 + value_3;
        value_6 = *(uint64 *)(value_5 + 8 * ~value_4);
        if (AT(uint8, value_6, 9))
            goto LABEL_135;
        value_7 = AT(uint8, value_6, 64);
        if ((value_7 & 1) != 0)
            value_8 = AT(uint64, value_6, 72);
        else
            value_8 = value_7 >> 1;
        value_78 = *(uint64 *)(value_5 + 8 * ~value_4);
        if (!value_8) {
            read_store_picture((uint32)&value_73, (uint32)&block_383ba8, *(uint64 *)value_6, value_6 + 32,
                               (uint32)pause_loader_periodically, block_383ba8, *((int64 *)&block_383ba8 + 1));
            goto LABEL_58;
        }
        read_picture_file_text(&wide_2, value_6 + 64);
        pointer_1 = (int *)(value_78 + 32);
        pointer_2 = (int *)(value_78 + 36);
        stbi_load = stbi_load_from_memory(&wide_2, value_78 + 32, value_78 + 36, pause_loader_periodically);
        value_9 = value_78;
        AT(uint64, value_78, 88) = stbi_load;
        if ((wide_2 & 1) != 0) {
            operator_delete();
            value_9 = value_78;
            stbi_load = AT(uint64, value_78, 88);
        }
        text_3 = aThePictureCann;
        if (!stbi_load)
            goto LABEL_57;
        pointer_7 = (int64 *)(value_9 + 40);
        value_10 = 0;
        while (!stbi_load) {
            value_12 = AT(uint64, value_9, 48) - AT(uint64, value_9, 40);
            if (value_10 >= value_12 >> 2)
                goto LABEL_34;
        LABEL_30:
            value_11 = HIGH8(*(uint32 *)(stbi_load + 4 * value_10));
            *(uint32 *)(stbi_load + 4 * value_10) =
                ((32897 * (uint32)(uint16)(value_11 * (uint8)BYTE1(*(uint32 *)(stbi_load + 4 * value_10)) + 127)) >> 15) & 0x1FF00 |
                *(uint32 *)(stbi_load + 4 * value_10) & 0xFF000000 |
                ((32897 * (uint32)(uint16)(value_11 * (uint8) * (uint16 *)(stbi_load + 4 * value_10) + 127)) >> 7) & 0x1FF0000 |
                ((uint16)(value_11 * (uint8)BYTE2(*(uint32 *)(stbi_load + 4 * value_10)) + 127) / 0xFFu);
            if ((value_10 & 0xFFF) == 0) {
                pause_loader_periodically();
                value_9 = value_78;
                stbi_load = AT(uint64, value_78, 88);
            }
            ++value_10;
        }
        if (value_10 < ((*pointer_1 * (int64)*pointer_2) & 0x3FFFFFFFFFFFFFFFuLL))
            goto LABEL_30;
        value_12 = 4 * *pointer_1 * (int64)*pointer_2;
    LABEL_34:
        text_3 = (char *)&data_15b0c2;
        if (value_12 >= 0x100001) {
            value_13 = AT(uint32, value_9, 32);
            value_14 = AT(uint32, value_9, 36);
            value_15 = value_13 + 3;
            value_16 = value_13 + 6;
            if (value_15 >= 0)
                value_16 = value_15;
            value_17 = value_14 + 6;
            if (value_14 + 3 >= 0)
                value_17 = value_14 + 3;
            value_18 = 16 * (value_16 >> 2) * (int64)(value_17 >> 2);
            value_19 = AT(uint64, value_9, 40);
            value_20 = AT(uint64, value_9, 48) - value_19;
            if (value_18 <= value_20) {
                if (value_18 < value_20)
                    AT(uint64, value_9, 48) = value_18 + value_19;
            } else {
                vector_append_zero_bytes(pointer_7, value_18 - value_20);
                value_14 = *pointer_2;
            }
            if (value_14 > 0) {
                value_21 = 0;
                value_22 = 0;
                do {
                    value_23 = *pointer_1;
                    if (*pointer_1 > 0) {
                        pointer_3 = pointer_2;
                        value_24 = 0;
                        do {
                            value_25 = AT(uint64, value_78, 88);
                            value_26 = AT(uint32, value_78, 36) - 1;
                            for (i = 0; i != 16; ++i) {
                                value_27 = value_22 | ((uint32)i >> 2);
                                if (value_27 >= value_26)
                                    value_27 = value_26;
                                value_28 = value_23 * (int64)value_27;
                                value_29 = value_24 | i & 3;
                                if (value_29 >= value_23 - 1)
                                    value_29 = value_23 - 1;
                                *((uint32 *)&wide_2 + i) = *(uint32 *)(value_25 + 4 * value_28 + 4LL * value_29);
                            }
                            encode_bc_texture_block(&wide_2, *(uint32 *)pointer_7 + 16 * value_21);
                            value_24 += 4;
                            ++value_21;
                            value_23 = *pointer_1;
                        } while (value_24 < *pointer_1);
                        pointer_2 = pointer_3;
                    }
                    value_22 += 4;
                    pause_loader_periodically();
                } while (value_22 < *pointer_2);
            }
            free();
            AT(uint64, value_78, 88) = 0;
            text_3 = (char *)&data_15b0c2;
        }
    LABEL_57:
        string_assign_from_cstring(&value_73, text_3);
    LABEL_58:
        if ((value_73 & 1) != 0)
            value_30 = value_74;
        else
            value_30 = (uint8)value_73 >> 1;
        value_31 = value_78;
        if (value_30) {
            value_32 = AT(uint8, value_78, 64);
            if ((value_32 & 1) != 0)
                value_33 = AT(uint64, value_78, 72);
            else
                value_33 = value_32 >> 1;
            if (value_33) {
                if ((value_32 & 1) != 0)
                    value_34 = AT(uint64, value_78, 80);
                else
                    value_34 = value_78 + 65;
                text_5 = (char *)&value_73 + 1;
                if ((value_73 & 1) != 0)
                    text_5 = text_6;
                write_log_line_cc1cc("[pictures] %s: %s", value_34, text_5);
            } else {
                text_4 = (char *)&value_73 + 1;
                if ((value_73 & 1) != 0)
                    text_4 = text_6;
                write_log_line_cc1cc("[pictures] game photo %016llx: %s", *(uint64 *)value_78, text_4);
            }
            value_31 = value_78;
        }
        value_35 = value_73 & 1;
        if ((value_73 & 1) != 0)
            value_36 = value_74;
        else
            value_36 = (uint8)value_73 >> 1;
        if (value_36) {
            AT(uint8, value_31, 9) = 3;
            goto LABEL_132;
        }
        value_37 = AT(uint8, value_31, 8);
        if (value_37 == 1) {
            value_38 = AT(uint64, value_31, 40);
            value_39 = AT(uint64, value_31, 48);
            if (value_39 != value_38) {
                pointer_4 = (uint32 *)(value_31 + 32);
                value_40 = 0;
                do {
                    if ((AT(uint8, value_38, value_40) & 0xF) == 0) {
                        value_41 = *pointer_4 + 6;
                        if (*pointer_4 + 3 >= 0)
                            value_41 = *pointer_4 + 3;
                        decode_surface_bc7_block(pointer_4, (int)(value_40 >> 4) % (value_41 >> 2), (int)(value_40 >> 4) / (value_41 >> 2),
                                                 &wide_2);
                        vector_1 = (Vec128)block_16ba20;
                        for (j = 0; j != 16; j += 4)
                            *(int128 *)((char *)&wide_2 + 4 * j) =
                                (int128)AS(long, mm_or_ps(*(Vec128 *)((char *)&wide_2 + 4 * j), vector_1));
                        value_42 = value_78;
                        encode_bc_texture_block(&wide_2, value_40 + AT(uint32, value_78, 40));
                        pause_loader_periodically();
                        value_31 = value_42;
                        value_38 = AT(uint64, value_42, 40);
                        value_39 = AT(uint64, value_42, 48);
                    }
                    value_40 += 16LL;
                } while (value_40 < value_39 - value_38);
                value_37 = AT(uint8, value_31, 8);
                goto LABEL_92;
            }
        } else {
        LABEL_92:
            if (value_37 == 2) {
                pointer_7 = (int64 *)(value_31 + 32);
                wide_1 = 0;
                value_69 = 0;
                value_68 = 0x10000000200LL;
                value_43 = value_31;
                vector_append_zero_bytes((int64 *)&wide_1, (uint64)0x20000LL);
                value_44 = 256 - AT(uint32, value_43, 36);
                value_76 = (512 - AT(uint32, value_43, 32)) / -2;
                value_77 = value_44 / -2;
                value_75 = -1;
                value_45 = 0;
                do {
                    value_71 = value_45 << 9;
                    value_46 = 0;
                    value_72 = value_45;
                    do {
                        value_47 = 0;
                        value_48 = value_78;
                        pointer_5 = pointer_7;
                        value_49 = value_76;
                        value_50 = value_77;
                        do {
                            value_51 = value_46 | value_47 & 3;
                            value_52 = value_49 + value_51 < 0;
                            value_53 = value_49 + value_51;
                            buffer_1[value_47] = -15000539;
                            if (!value_52) {
                                value_54 = value_50 + (value_45 | ((uint32)value_47 >> 2));
                                if (value_54 >= 0 && (int)value_53 < *(uint32 *)pointer_5 && value_54 < AT(uint32, value_48, 36)) {
                                    value_55 = (value_53 >> 2) + ((uint32)value_54 >> 2) * ((uint32)(*(uint32 *)pointer_5 + 3) >> 2);
                                    if (value_55 != value_75) {
                                        decode_surface_bc7_block(pointer_7, value_53 >> 2, (uint32)value_54 >> 2, &wide_2);
                                        value_48 = value_78;
                                        value_75 = value_55;
                                    }
                                    value_57 = -16777216;
                                    value_58 = -8;
                                    do {
                                        value_58 += 8;
                                        value_56 = *((uint32 *)&wide_2 + 4 * (value_54 & 3) + (value_53 & 3));
                                        value_57 |= (16843010 * (uint64)((HIGH8(value_56) ^ 0xFF) * (uint8)(0xFF1B1C25 >> value_58) +
                                                                         HIGH8(value_56) * (uint8)(value_56 >> value_58) + 127)) >>
                                                    32 << value_58;
                                    } while (value_58 < 0x10);
                                    buffer_1[value_47] = value_57;
                                    pointer_5 = pointer_7;
                                    value_49 = value_76;
                                    value_50 = value_77;
                                    LOW32(value_45) = value_72;
                                }
                            }
                            ++value_47;
                        } while (value_47 != 16);
                        encode_bc_texture_block(buffer_1, value_71 + wide_1 + 4 * value_46);
                        value_45 = value_72;
                        value_59 = value_46 < 0x1FC;
                        value_46 += 4LL;
                    } while (value_59);
                    value_60 = value_72;
                    pause_loader_periodically();
                    value_45 += 4LL;
                } while (value_60 < 0xFC);
                value_31 = value_78;
                AT(uint64, value_78, 32) = value_68;
                value_61 = AT(uint64, value_31, 40);
                if (value_61) {
                    AT(uint64, value_31, 48) = value_61;
                    operator_delete();
                    value_31 = value_78;
                }
                AT(uint128, value_31, 40) = wide_1;
                AT(uint64, value_31, 56) = value_69;
            }
        }
        value_62 = AT(uint64, value_31, 88);
        if (value_62)
            value_63 = 4 * AT(int, value_31, 32) * (int64)AT(int, value_31, 36);
        else
            value_63 = AT(uint64, value_31, 48) - AT(uint64, value_31, 40);
        value_64 = textures_long_383c40;
        if ((uint64)(textures_long_383c40 + value_63) >= 0xC00001) {
            do {
                pointer_6 = (int64 *)block_383b90;
                if ((uint64)block_383b90 == *((uint64 *)&block_383b90 + 1))
                    break;
                value_65 = 0;
                do {
                    if (*(uint8 *)(*pointer_6 + 9) == 1 && (!value_65 || *(uint32 *)(*pointer_6 + 24) < AT(uint32, value_65, 24)))
                        value_65 = *pointer_6;
                    ++pointer_6;
                } while (pointer_6 != *((int64 **)&block_383b90 + 1));
                if (!value_65)
                    break;
                value_66 = AT(uint64, value_65, 88) ? 4 * AT(int, value_65, 32) * (int64)AT(int, value_65, 36)
                                                    : AT(uint64, value_65, 48) - AT(uint64, value_65, 40);
                textures_long_383c40 = value_64 - value_66;
                free();
                AT(uint64, value_65, 88) = 0;
                assign_bytes_to_vector((uint64 *)(value_65 + 40), 0, 0, 0);
                AT(uint8, value_65, 9) = 2;
                value_64 = textures_long_383c40;
                value_31 = value_78;
            } while ((uint64)(textures_long_383c40 + value_63) > 0xC00000);
            value_62 = AT(uint64, value_31, 88);
        }
        if (value_62)
            value_67 = 4 * AT(int, value_31, 32) * (int64)AT(int, value_31, 36);
        else
            value_67 = AT(uint64, value_31, 48) - AT(uint64, value_31, 40);
        textures_long_383c40 = value_64 + value_67;
        AT(uint32, value_31, 24) = ++textures_int_383c50;
        AT(uint8, value_31, 9) = 1;
        value_35 = value_73 & 1;
    LABEL_132:
        if (value_35)
            operator_delete();
        result = *((uint64 *)&block_383b90 + 1);
        value_4 = -1;
        value_2 = block_383b90;
    LABEL_135:
        ++value_4;
        value_3 = result - value_2;
    } while (value_4 < (result - value_2) >> 3);
LABEL_136:
    textures_byte_383c54 = 0;
    return result;
}

// Returns the game's picture of a vehicle, weapon or person.
int64 gamePicture(char *text_1, int64 whole_file, int64 arg_1) {
    int64 value_1, strcmp_2, value_4, value_5, value_6, value_7, value_8, value_9, string_append_cstring_2, value_10, value_11,
        string_append_cstring_3, value_12, value_13;
    int64 value_14, value_17, hash_picture_name_2, hash_picture_name_4, value_18, value_19, value_20, value_21, value_22;
    uint64 text_length_limited;
    int value_2;
    char value_3, value_15, value_16;
    uint32 picture;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    uint8 **picture_name_table;
    uint8 *picture_name_table_2;
    char *text_7;
    void *hash_picture_name_3;
    char *text_8;
    void *picture_entry;
    char *text_9;
    int64 buffer_1[2];
    int64 buffer_2[3];
    uint8 *strchr_2;
    uint8 buffer_3[14];
    char *text_10;
    char *text_11;
    char *text_12;

    value_19 = arg_1;
    wide_4 = 0;
    value_21 = 0;
    if (whole_file)
        text_length_limited = measure_text_length_limited(whole_file, 0x10u);
    else
        text_length_limited = 0;
    text_11 = text_1;
    if (!text_1 || (strcmp_2 = (uint32)strcmp(), value_2 = strcmp(), (uint32)strcmp_2) && value_2 && (uint32)strcmp()) {
        string_assign_cstring(&wide_4, aNoPicturesOfTh);
    LABEL_9:
        value_3 = 0;
        strcmp_2 = 0;
    } else {
        LOW8(value_1) = value_2 == 0;
        value_22 = value_1;
        if (text_length_limited == 16 || text_length_limited == 8) {
            value_4 = 0;
            value_5 = 0;
            while (1) {
                value_6 = AT(uint8, whole_file, value_5);
                if ((uint8)(value_6 - 48) >= 0xAu && (uint8)(value_6 - 97) > 5u)
                    break;
                value_7 = 16 * value_4;
                value_8 = value_6 - 48;
                if ((uint8)value_6 >= 0x3Au)
                    value_8 = value_6 - 87;
                value_4 = value_7 | value_8;
                if (text_length_limited == ++value_5) {
                    if (AT(uint8, whole_file, text_length_limited))
                        break;
                    if ((uint32)(value_19 - 1025) <= 0xFFFFFC0E) {
                        text_2 = aASizeIs16To102;
                        goto LABEL_20;
                    }
                    if ((uint32)strcmp_2) {
                        if (value_2) {
                            if (text_length_limited != 8)
                                goto LABEL_9;
                            strcmp_2 = find_picture_by_hash(value_4);
                            value_3 = 0;
                        } else {
                            strcmp_2 = find_picture_by_long_key((void *)value_4);
                            value_3 = 1;
                        }
                        goto LABEL_23;
                    }
                    picture_name_table = get_first_picture_name_table();
                    if (!*(uint8 *)picture_name_table)
                        goto LABEL_21;
                    picture_name_table_2 = picture_name_table;
                    while (1) {
                        strchr_2 = (uint8 *)strchr();
                        construct_string_from_range((int64 *)&wide_5, picture_name_table_2, strchr_2, strchr_2 - picture_name_table_2);
                        text_7 = (char *)&wide_5 + 1;
                        if ((wide_5 & 1) != 0)
                            text_7 = text_12;
                        hash_picture_name_2 = hash_picture_name(text_7);
                        hash_picture_name_3 = (void *)hash_picture_name_2;
                        if (hash_picture_name_2 == value_4) {
                            hash_picture_name_4 = hash_picture_name_2;
                            text_8 = (char *)&wide_5 + 1;
                            if ((wide_5 & 1) != 0)
                                text_8 = text_12;
                            picture_entry = find_picture_entry_by_name(text_8);
                            if (picture_entry) {
                                string_assign_from_cstring((int64 *)&wide_3, picture_entry);
                            } else if ((wide_5 & 1) != 0) {
                                basic_string_init((uint64 *)&wide_3, text_12, *((uint64 *)&wide_5 + 1));
                            } else {
                                value_20 = (int64)text_12;
                                wide_3 = wide_5;
                            }
                            ((void (*)(int128 *, char *, int128 *))inside_376f4)(&wide_2, aGridSmlLVeh, &wide_3);
                            text_9 = (char *)&wide_2 + 1;
                            if ((wide_2 & 1) != 0)
                                text_9 = text_10;
                            strcmp_2 = hash_picture_name(text_9);
                            hash_picture_name_3 = (void *)hash_picture_name_4;
                            if ((wide_2 & 1) != 0)
                                operator_delete();
                            if ((wide_3 & 1) != 0)
                                operator_delete();
                        }
                        if ((wide_5 & 1) != 0)
                            operator_delete();
                        if (hash_picture_name_3 == (void *)value_4)
                            goto LABEL_22;
                        picture_name_table_2 = strchr_2 + 1;
                        if (!strchr_2[1])
                            goto LABEL_21;
                    }
                }
            }
        }
        text_2 = aAKeyIs8Or16Low;
    LABEL_20:
        string_assign_cstring(&wide_4, text_2);
    LABEL_21:
        strcmp_2 = 0;
    LABEL_22:
        value_3 = value_22;
    }
LABEL_23:
    if ((wide_4 & 1) != 0)
        value_9 = *((uint64 *)&wide_4 + 1);
    else
        value_9 = (uint8)wide_4 >> 1;
    if (!strcmp_2 || value_9 || (picture = load_picture_from_store(strcmp_2, 3u, value_19, 1, &wide_4), picture == -1)) {
        text_3 = aNone;
        if (text_11)
            text_3 = text_11;
        string_assign_from_cstring(buffer_1, text_3);
        string_append_cstring_2 = string_append_cstring(buffer_1, text_1583d9);
        value_20 = AT(uint64, string_append_cstring_2, 16);
        wide_3 = *(uint128 *)string_append_cstring_2;
        *(uint128 *)string_append_cstring_2 = 0;
        AT(uint64, string_append_cstring_2, 16) = 0;
        if (whole_file)
            string_init_with_length((uint64 *)buffer_2, whole_file, text_length_limited);
        else
            string_assign_from_cstring(buffer_2, aNone);
        value_10 = LOW8(buffer_2[0]) >> 1;
        text_4 = (char *)buffer_2[2];
        if ((buffer_2[0] & 1) != 0)
            value_10 = buffer_2[1];
        else
            text_4 = (char *)buffer_2 + 1;
        value_11 = ((int64 (*)(int128 *, char *, int64))inside_370bc)(&wide_3, text_4, value_10);
        wide_2 = *(uint128 *)value_11;
        text_10 = *(char **)(value_11 + 16);
        AT(uint64, value_11, 16) = 0;
        *(uint128 *)value_11 = 0;
        string_append_cstring_3 = string_append_cstring(&wide_2, text_168893);
        wide_5 = *(uint128 *)string_append_cstring_3;
        text_12 = *(char **)(string_append_cstring_3 + 16);
        AT(uint64, string_append_cstring_3, 16) = 0;
        *(uint128 *)string_append_cstring_3 = 0;
        value_12 = (uint8)wide_4 >> 1;
        if ((wide_4 & 1) != 0)
            value_12 = *((uint64 *)&wide_4 + 1);
        if (value_12) {
            if ((wide_4 & 1) != 0) {
                basic_string_init((uint64 *)&wide_1, value_21, *((uint64 *)&wide_4 + 1));
            } else {
                value_18 = value_21;
                wide_1 = wide_4;
            }
        } else {
            text_5 = aTheGameHasNoPi;
            if (value_3)
                text_5 = aTheGameHasPict;
            string_assign_from_cstring((int64 *)&wide_1, text_5);
        }
        value_13 = (uint8)wide_1 >> 1;
        text_6 = (char *)value_18;
        if ((wide_1 & 1) != 0)
            value_13 = *((uint64 *)&wide_1 + 1);
        else
            text_6 = (char *)&wide_1 + 1;
        value_14 = ((int64 (*)(int128 *, char *, int64))inside_370bc)(&wide_5, text_6, value_13);
        value_15 = *(uint8 *)value_14;
        value_16 = AT(uint8, value_14, 1);
        *(uint64 *)&buffer_3[6] = AT(uint64, value_14, 8);
        *(uint64 *)buffer_3 = AT(uint64, value_14, 2);
        value_17 = AT(uint64, value_14, 16);
        *(uint128 *)value_14 = 0;
        AT(uint64, value_14, 16) = 0;
        if ((block_383bf0 & 1) != 0)
            operator_delete();
        LOW8(block_383bf0) = value_15;
        BYTE1(block_383bf0) = value_16;
        *(uint64 *)((char *)&block_383bf0 + 2) = *(uint64 *)buffer_3;
        *((uint64 *)&block_383bf0 + 1) = *(uint64 *)&buffer_3[6];
        long_383c00 = value_17;
        if ((wide_1 & 1) != 0)
            operator_delete();
        if ((wide_5 & 1) != 0)
            operator_delete();
        if ((wide_2 & 1) != 0)
            operator_delete();
        if ((buffer_2[0] & 1) != 0)
            operator_delete();
        if ((wide_3 & 1) != 0)
            operator_delete();
        if ((buffer_1[0] & 1) != 0)
            operator_delete();
        picture = -1;
    }
    if ((wide_4 & 1) != 0)
        operator_delete();
    return picture;
}

// Copies the store's status text.
int64 get_picture_store_message(int64 arg_1, uint32 arg_2) {
    char *text_1;

    if ((block_383bf0 & 1) != 0)
        text_1 = (char *)long_383c00;
    else
        text_1 = (char *)&block_383bf0 + 1;
    return copy_text_to_buffer(text_1, arg_1, arg_2);
}

// Destroys all texture replacement entries and frees the vector.
int64 destroy_replacement_vector(int64 *pointer_1) {
    int64 value_1, result;
    int64 *i;

    value_1 = *pointer_1;
    if (*pointer_1) {
        for (i = (int64 *)pointer_1[1]; i != (int64 *)value_1; reset_replacement_pointer(i, 0))
            --i;
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Destroys all texture swap entries and frees the vector.
int64 destroy_texture_swap_vector(int64 *pointer_1) {
    int64 value_1, result;
    int64 *i;

    value_1 = *pointer_1;
    if (*pointer_1) {
        for (i = (int64 *)pointer_1[1]; i != (int64 *)value_1; destroy_texture_swap(i))
            --i;
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Uses natives to tell whether a texture dictionary exists and is loaded.
int64 get_texture_dictionary_state(int64 arg_1) {
    int64 value_1, hash_picture_name_2, hash_picture_name_3;
    int128 wide_1;

    LOW32(value_1) = -1;
    if ((uint8)is_on_script_thread()) {
        if (measure_text_length_limited(arg_1, 0xC8u) - 1 <= 0xC7) {
            hash_picture_name_2 = hash_picture_name(arg_1);
            hash_picture_name_3 = hash_picture_name_2;
            *(uint64 *)&wide_1 = 0;
            if (*(uint8 *)call_game_native(0x883D2D2F45FE9C4DLL, &hash_picture_name_3, 1)) {
                hash_picture_name_3 = hash_picture_name_2;
                wide_1 = 0;
                call_game_native(0x4B9BA7B224E42F80LL, &hash_picture_name_3, 2);
                hash_picture_name_3 = hash_picture_name_2;
                *(uint64 *)&wide_1 = 0;
                return *(uint8 *)call_game_native(0xEAF6001B418DA6E2LL, &hash_picture_name_3, 1) != 0;
            }
        }
    }
    return (uint32)value_1;
}

// Script function that swaps a picture of the game's UI.
int64 uiPictureSwap(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 game_texture, value_2, value_3, value_4, pointer_vector, value_6, value_7, value_8, value_9;
    uint64 value_5;
    uint64 *pointer_1;
    uint64 *pointer_2;
    int64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_1 = 0;
    if (!arg_1)
        return value_1;
    game_texture = find_game_texture((int)aUipictureswap, arg_2, arg_3);
    if (!game_texture || !(uint8)add_ui_picture_swap(arg_1, return_new_picture, game_texture))
        return value_1;
    value_2 = *((uint64 *)&textures_block_38ee40 + 1);
    value_3 = textures_block_38ee40;
    pointer_1 = (uint64 *)textures_block_38ee40;
    if ((uint64)textures_block_38ee40 != *((uint64 *)&textures_block_38ee40 + 1)) {
        pointer_1 = (uint64 *)textures_block_38ee40;
        while (*pointer_1 != arg_1) {
            if (++pointer_1 == *((uint64 **)&textures_block_38ee40 + 1))
                goto LABEL_10;
        }
    }
    value_1 = 1;
    if (pointer_1 != *((uint64 **)&textures_block_38ee40 + 1))
        return value_1;
LABEL_10:
    if (*((uint64 *)&textures_block_38ee40 + 1) < (uint64)textures_long_38ee50) {
        **((uint64 **)&textures_block_38ee40 + 1) = arg_1;
        pointer_2 = (uint64 *)(value_2 + 8);
    LABEL_25:
        *((uint64 *)&textures_block_38ee40 + 1) = pointer_2;
        return 1;
    }
    value_4 = (int64)(*((uint64 *)&textures_block_38ee40 + 1) - textures_block_38ee40) >> 3;
    if (!((uint64)(value_4 + 1) >> 61)) {
        value_5 = (textures_long_38ee50 - (int64)textures_block_38ee40) >> 2;
        if (value_5 <= value_4 + 1)
            value_5 = value_4 + 1;
        if ((uint64)(textures_long_38ee50 - textures_block_38ee40) >= 0x7FFFFFFFFFFFFFF8LL)
            value_5 = 0x1FFFFFFFFFFFFFFFLL;
        if (value_5) {
            pointer_vector = allocate_pointer_vector(&textures_long_38ee50, value_5);
            value_2 = *((uint64 *)&textures_block_38ee40 + 1);
            value_3 = textures_block_38ee40;
        } else {
            pointer_vector = 0;
            value_6 = 0;
        }
        pointer_3 = (int64 *)(pointer_vector + 8 * value_4);
        value_7 = pointer_vector + 8 * value_6;
        *pointer_3 = arg_1;
        pointer_2 = pointer_3 + 1;
        while (value_2 != value_3) {
            value_8 = *(uint64 *)(value_2 - 8);
            value_2 -= 8;
            *--pointer_3 = value_8;
        }
        *(uint64 *)&textures_block_38ee40 = pointer_3;
        *((uint64 *)&textures_block_38ee40 + 1) = pointer_2;
        textures_long_38ee50 = value_7;
        if (value_3)
            operator_delete();
        goto LABEL_25;
    }
    throw_entry_vector_length_error();
    return find_game_texture((int)&textures_block_38ee40, (uint64)(value_4 + 1) >> 61, value_9);
}

// Looks up a named texture in a loaded dictionary and logs failures.
int64 find_game_texture(int arg_1, int64 arg_2, int64 arg_3) {
    int texture_dictionary_state;
    int64 texture_lookup_function, value_2, value_4;
    uint32 value_3;
    int64 (*value_1)(int64, uint64);
    char *text_1;
    char *text_2;

    texture_dictionary_state = get_texture_dictionary_state(arg_2);
    if (measure_text_length_limited(arg_3, 0xC8u) - 1 > 0xC7)
        return 0;
    if (texture_dictionary_state <= 0) {
        text_1 = aNone;
        if (arg_2)
            text_1 = (char *)arg_2;
        text_2 = aIsNoTextureDic;
        if (!texture_dictionary_state)
            text_2 = aIsStillLoading;
        value_4 = 0;
        write_log_line_cc1cc("[pictures] %s: %s %s", arg_1, text_1, text_2);
    } else {
        texture_lookup_function = get_texture_lookup_function();
        if (!texture_lookup_function || (value_1 = (int64 (*)(int64, uint64))texture_lookup_function, value_2 = hash_picture_name(arg_2),
                                         value_3 = hash_name_if_present((uint8 *)arg_3), (value_4 = value_1(value_2, value_3)) == 0)) {
            value_4 = 0;
            write_log_line_cc1cc("[pictures] %s: %s has no texture %s", arg_1, arg_2, arg_3);
        }
    }
    return value_4;
}

// Callback that returns its second argument.
int64 return_new_picture(int64 arg_1, int64 arg_2) {
    return arg_2;
}

// Removes one or all entries from the list of swapped UI pictures.
int64 remove_ui_picture_swap(int64 arg_1) {
    int64 value_1, result, value_3, value_5, value_6;
    uint64 value_2;
    bool value_4;

    value_1 = *((uint64 *)&textures_block_38ee40 + 1);
    result = textures_block_38ee40;
    if (*((uint64 *)&textures_block_38ee40 + 1) != (uint64)textures_block_38ee40) {
        value_2 = 0;
        do {
            value_3 = *(uint64 *)(result + 8 * value_2);
            if (arg_1 && (value_4 = value_3 == arg_1, value_3 = arg_1, !value_4)) {
                ++value_2;
            } else {
                end_ui_picture_swap(value_3);
                result = textures_block_38ee40;
                value_5 = textures_block_38ee40 + 8 * value_2;
                value_6 = *((uint64 *)&textures_block_38ee40 + 1) - (value_5 + 8);
                if (*((uint64 *)&textures_block_38ee40 + 1) != value_5 + 8) {
                    memmove();
                    result = textures_block_38ee40;
                }
                value_1 = value_6 + value_5;
                *((uint64 *)&textures_block_38ee40 + 1) = value_1;
            }
        } while (value_2 < (value_1 - result) >> 3);
    }
    return result;
}

// Adds a map sprite that uses a picture from a texture dictionary.
int64 add_map_sprite(int64 arg_1, int64 arg_2) {
    int64 string_append_cstring_2, string_append_cstring_3, string_append_cstring_4, hash_picture_name_2, value_1, value_2;
    uint32 hash_name;
    int hash_name_2;
    int128 wide_1, wide_2, wide_3;
    uint8 *pointer_1;
    int64 buffer_1[2];
    uint8 *pointer_2;

    if (find_game_texture((int)aMapspriteadd, arg_1, arg_2)) {
        string_assign_from_cstring(buffer_1, aVh);
        string_append_cstring_2 = string_append_cstring(buffer_1, arg_1);
        wide_2 = *(uint128 *)string_append_cstring_2;
        value_2 = AT(uint64, string_append_cstring_2, 16);
        AT(uint64, string_append_cstring_2, 16) = 0;
        *(uint128 *)string_append_cstring_2 = 0;
        string_append_cstring_3 = string_append_cstring(&wide_2, text_15a785);
        wide_1 = *(uint128 *)string_append_cstring_3;
        value_1 = AT(uint64, string_append_cstring_3, 16);
        AT(uint64, string_append_cstring_3, 16) = 0;
        *(uint128 *)string_append_cstring_3 = 0;
        string_append_cstring_4 = string_append_cstring(&wide_1, arg_2);
        wide_3 = *(uint128 *)string_append_cstring_4;
        pointer_2 = *(uint8 **)(string_append_cstring_4 + 16);
        AT(uint64, string_append_cstring_4, 16) = 0;
        *(uint128 *)string_append_cstring_4 = 0;
        if ((wide_3 & 1) != 0)
            pointer_1 = pointer_2;
        else
            pointer_1 = (char *)&wide_3 + 1;
        hash_name = hash_name_if_present(pointer_1);
        if ((wide_3 & 1) != 0)
            operator_delete();
        if ((wide_1 & 1) != 0)
            operator_delete();
        if ((wide_2 & 1) != 0)
            operator_delete();
        if ((buffer_1[0] & 1) != 0)
            operator_delete();
        hash_picture_name_2 = hash_picture_name(arg_1);
        hash_name_2 = hash_name_if_present((uint8 *)arg_2);
        if (!is_map_sprite_known(hash_name, -1972279620, hash_picture_name_2, hash_name_2)) {
            hash_name = 0;
            write_log_line_cc1cc(aPicturesMapspr);
        }
    } else {
        return 0;
    }
    return hash_name;
}

// Replaces a map sprite's picture and remembers the swap.
int64 swap_map_sprite(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 game_texture, game_texture_2, value_2, operator_new_2, value_4;
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint64 value_3;
    int128 *pointer_1;
    int128 *pointer_2;
    char *text;
    int128 *i;
    uint128 *pointer_3;
    int128 *pointer_4;
    uint128 *pointer_5;
    uint128 *pointer_6;

    if (!arg_1)
        return 0;
    game_texture = find_game_texture((int)aMapspriteswap, arg_2, arg_3);
    LOW32(wide_5) = arg_1;
    *((uint64 *)&wide_5 + 1) = 0;
    LOW32(wide_6) = 0;
    *((uint64 *)&wide_6 + 1) = game_texture;
    if (!game_texture)
        return 0;
    game_texture_2 = game_texture;
    if (!get_map_sprite_list(arg_1, (uint64 *)&wide_5 + 1, &wide_6)) {
        text = aPicturesMapspr_0;
    LABEL_12:
        value_1 = 0;
        write_log_line_cc1cc(text, arg_1);
        return value_1;
    }
    if (!swap_map_sprite_texture(*((int64 *)&wide_5 + 1), wide_6, game_texture_2)) {
        text = aPicturesMapspr_1;
        goto LABEL_12;
    }
    pointer_1 = (int128 *)*((uint64 *)&textures_block_38ee58 + 1);
    pointer_2 = (int128 *)textures_block_38ee58;
    if ((uint64)textures_block_38ee58 != *((uint64 *)&textures_block_38ee58 + 1)) {
        while (*(uint32 *)pointer_2 != arg_1) {
            pointer_2 += 2;
            if (pointer_2 == *((int128 **)&textures_block_38ee58 + 1))
                goto LABEL_21;
        }
    }
    if (pointer_2 != *((int128 **)&textures_block_38ee58 + 1)) {
        for (i = pointer_2 + 2; i != pointer_1; i += 2) {
            if (*(uint32 *)i != arg_1) {
                wide_1 = *i;
                pointer_2[1] = i[1];
                *pointer_2 = wide_1;
                pointer_2 += 2;
            }
        }
    }
    if (pointer_2 != pointer_1) {
        pointer_1 = pointer_2;
        *((uint64 *)&textures_block_38ee58 + 1) = pointer_2;
    }
LABEL_21:
    if ((uint64)pointer_1 < textures_long_38ee68) {
        wide_2 = wide_5;
        pointer_1[1] = wide_6;
        *pointer_1 = wide_2;
        pointer_3 = pointer_1 + 2;
    LABEL_38:
        *((uint64 *)&textures_block_38ee58 + 1) = pointer_3;
        return 1;
    }
    pointer_4 = (int128 *)textures_block_38ee58;
    value_2 = (int64)((int64)pointer_1 - textures_block_38ee58) >> 5;
    if ((uint64)(value_2 + 1) >> 59) {
        restore_map_sprite_swaps();
    } else {
        value_3 = (textures_long_38ee68 - (int64)textures_block_38ee58) >> 4;
        if (value_3 <= value_2 + 1)
            value_3 = value_2 + 1;
        if ((uint64)(textures_long_38ee68 - textures_block_38ee58) >= 0x7FFFFFFFFFFFFFE0LL)
            value_3 = 0x7FFFFFFFFFFFFFFLL;
        if (!value_3) {
            operator_new_2 = 0;
            goto LABEL_32;
        }
        if (value_3 <= 0x7FFFFFFFFFFFFFFLL) {
            operator_new_2 = operator_new(32 * value_3);
        LABEL_32:
            pointer_5 = (uint128 *)(operator_new_2 + 32 * value_2);
            value_4 = operator_new_2 + 32 * value_3;
            wide_3 = wide_5;
            pointer_3 = pointer_5 + 2;
            pointer_5[1] = wide_6;
            *pointer_5 = wide_3;
            if (pointer_1 == pointer_4) {
                pointer_6 = pointer_5;
            } else {
                do {
                    wide_4 = *(pointer_1 - 2);
                    pointer_6 = pointer_5 - 2;
                    *(pointer_5 - 1) = *(pointer_1 - 1);
                    *(pointer_5 - 2) = wide_4;
                    pointer_5 -= 2;
                    pointer_1 -= 2;
                } while (pointer_1 != pointer_4);
            }
            *(uint64 *)&textures_block_38ee58 = pointer_6;
            *((uint64 *)&textures_block_38ee58 + 1) = pointer_3;
            textures_long_38ee68 = value_4;
            if (pointer_4)
                operator_delete();
            goto LABEL_38;
        }
    }
    throw_bad_array_new_length();
    return restore_map_sprite_swaps();
}

// Probably: walks the list of swapped map sprites and removes matching ones.
int64 restore_map_sprite_swaps(void) {
    int64 value_1, result, value_2, value_3, value_4, value_5, value_7, value_8;
    int value_6;
    bool value_9;
    uint64 value_10;
    char *text_1;

    text_1 = aVector;
    throw_length_error(aVector);
    value_1 = *((uint64 *)&textures_block_38ee58 + 1);
    result = textures_block_38ee58;
    if (*((uint64 *)&textures_block_38ee58 + 1) != (uint64)textures_block_38ee58) {
        value_10 = 0;
        do {
            value_2 = 32 * value_10;
            while (!(uint32)text_1 || AT(uint32, result, value_2) == (uint32)text_1) {
                value_3 = result + value_2;
                value_4 = result + value_2 + 32;
                value_5 = *(uint64 *)(result + value_2 + 8);
                value_6 = *(uint32 *)(result + value_2 + 16);
                value_7 = value_1 - value_4;
                if (value_1 != value_4) {
                    memmove();
                    result = textures_block_38ee58;
                }
                *((uint64 *)&textures_block_38ee58 + 1) = value_7 + value_3;
                if (value_7 + value_3 == result)
                    goto LABEL_13;
                value_8 = value_1 - 56;
                while (*(uint64 *)value_8 != value_5 || AT(uint32, value_8, 8) != value_6) {
                    value_9 = value_8 - 8 == result;
                    value_8 -= 32;
                    if (value_9)
                        goto LABEL_13;
                }
                if (value_8 + 24 == result)
                LABEL_13:
                    restore_map_sprite_texture(value_5, value_6);
                else
                    swap_map_sprite_texture(value_5, value_6, AT(uint64, value_8, 16));
                value_1 = *((uint64 *)&textures_block_38ee58 + 1);
                result = textures_block_38ee58;
                LOW32(text_1) = (uint32)aVector;
                value_2 = 32 * value_10;
                if (value_10 >= (int64)(*((uint64 *)&textures_block_38ee58 + 1) - textures_block_38ee58) >> 5)
                    return result;
            }
            ++value_10;
        } while (value_10 < (value_1 - result) >> 5);
    }
    return result;
}

// Stores replacement bytes for a piece of the UI texture store.
int64 add_texture_store_swap(int64 arg_1, int64 arg_2, int arg_3, uint32 arg_4, int64 whole_file) {
    int64 store_end, operator_new_2, value_1, value_2;
    uint32 register_texture_replacement_2;
    char check_ui_texture_store_2;
    int128 wide_1, wide_2, wide_3;
    const char *text_1;
    const char *text_2;
    uint32 *buffer_1[6];

    if (whole_file && arg_4 - 1 <= 0xFFFFFF && (uint8)check_ui_texture_store(arg_1) && (store_end = get_open_store_end(), store_end >= 0)) {
        LOW32(wide_1) = 0;
        *((uint64 *)&wide_1 + 1) = store_end;
        string_init_with_length((uint64 *)&wide_2, whole_file, arg_4);
        operator_new_2 = operator_new(72);
        *(uint128 *)operator_new_2 = wide_1;
        AT(uint64, operator_new_2, 16) = 0;
        AT(uint64, operator_new_2, 40) = value_1;
        AT(uint128, operator_new_2, 24) = wide_2;
        wide_2 = 0;
        value_1 = 0;
        AT(uint128, operator_new_2, 48) = 0;
        AT(uint64, operator_new_2, 64) = 0;
        value_2 = 0;
        wide_3 = 0;
        buffer_1[0] = (uint32 *)operator_new_2;
        register_texture_replacement_2 = register_texture_replacement(buffer_1);
        reset_replacement_pointer((int64 *)buffer_1, 0);
        if ((uint64)wide_3) {
            *((uint64 *)&wide_3 + 1) = wide_3;
            operator_delete();
        }
        if ((wide_2 & 1) != 0)
            operator_delete();
    } else {
        text_1 = aAnyStore;
        if (arg_1)
            text_1 = (const char *)arg_1;
        check_ui_texture_store_2 = check_ui_texture_store(arg_1);
        text_2 = aOnThePs5ModsCa;
        if (check_ui_texture_store_2)
            text_2 = aNoPieceBeginsT;
        register_texture_replacement_2 = 0;
        write_log_line_cc1cc("[pictures] textureSwapAdd %s, %llx, %u bytes: %s", text_1, arg_2, arg_3, text_2);
    }
    return register_texture_replacement_2;
}

extern _UNKNOWN inside_8b6fd;

// Returns false for no name, else tests it is the UI store. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 check_ui_texture_store(int64 arg_1) {
    int64 result;

    if (!arg_1)
        continue_at(inside_8b6fd);
    LOW8(result) = is_ui_texture_store_name(arg_1);
    return result;
}

// Tests whether a path ends with ttdb_ui.ttpf.
bool is_ui_texture_store_name(int64 arg_1) {
    return (uint64)strlen() >= 0xC && (uint32)strstr() == 0;
}

// Gives a replacement an id, lists it and starts the loader thread.
int64 register_texture_replacement(uint32 **pointer_1) {
    uint32 value_1;
    int64 value_2, operator_new_2, value_4;
    uint64 value_3;
    uint32 *pointer_2;
    uint32 **pointer_3;
    uint64 *pointer_4;
    uint32 **pointer_5;
    int64 *pointer_6;
    int64 *pointer_7;
    uint32 *pointer_8;
    int64 *pointer_9;

    pointer_2 = *pointer_1;
    if (!*pointer_1) {
        value_1 = 0;
        goto LABEL_23;
    }
    value_1 = textures_int_38eea0 + 1;
    textures_int_38eea0 = value_1;
    *pointer_2 = value_1;
    pointer_3 = (uint32 **)*((uint64 *)&textures_block_38ee70 + 1);
    if (*((uint64 *)&textures_block_38ee70 + 1) >= (uint64)textures_long_38ee80) {
        value_2 = (int64)(*((uint64 *)&textures_block_38ee70 + 1) - textures_block_38ee70) >> 3;
        if ((uint64)(value_2 + 1) >> 61) {
            throw_vector_length_error_8c2fc();
        } else {
            value_3 = (textures_long_38ee80 - (int64)textures_block_38ee70) >> 2;
            if (value_3 <= value_2 + 1)
                value_3 = value_2 + 1;
            if ((uint64)(textures_long_38ee80 - textures_block_38ee70) >= 0x7FFFFFFFFFFFFFF8LL)
                value_3 = 0x1FFFFFFFFFFFFFFFLL;
            if (!value_3) {
                operator_new_2 = 0;
            LABEL_14:
                pointer_5 = (uint32 **)(operator_new_2 + 8 * value_2);
                value_4 = operator_new_2 + 8 * value_3;
                *pointer_1 = 0;
                *pointer_5 = pointer_2;
                pointer_4 = pointer_5 + 1;
                pointer_6 = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
                pointer_7 = (int64 *)textures_block_38ee70;
                if (*((uint64 *)&textures_block_38ee70 + 1) == (uint64)textures_block_38ee70) {
                    *(uint64 *)&textures_block_38ee70 = pointer_5;
                    *((uint64 *)&textures_block_38ee70 + 1) = pointer_5 + 1;
                    textures_long_38ee80 = value_4;
                } else {
                    do {
                        pointer_8 = (uint32 *)*(pointer_6 - 1);
                        *(pointer_6 - 1) = 0;
                        *--pointer_5 = pointer_8;
                        --pointer_6;
                    } while (pointer_6 != pointer_7);
                    pointer_9 = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
                    pointer_6 = (int64 *)textures_block_38ee70;
                    *(uint64 *)&textures_block_38ee70 = pointer_5;
                    *((uint64 *)&textures_block_38ee70 + 1) = pointer_4;
                    textures_long_38ee80 = value_4;
                    while (pointer_9 != pointer_6)
                        reset_replacement_pointer(--pointer_9, 0);
                }
                if (pointer_6)
                    operator_delete();
                goto LABEL_22;
            }
            if (value_3 <= 0x1FFFFFFFFFFFFFFFLL) {
                operator_new_2 = operator_new(8 * value_3);
                goto LABEL_14;
            }
        }
        throw_bad_array_new_length();
        __debugbreak();
    }
    *pointer_1 = 0;
    *pointer_3 = pointer_2;
    pointer_4 = pointer_3 + 1;
LABEL_22:
    *((uint64 *)&textures_block_38ee70 + 1) = pointer_4;
LABEL_23:
    textures_byte_38eea4 = 1;
    if (!textures_byte_38eea5)
        textures_byte_38eea5 = forward_two_argument_call(run_texture_replace_thread, 0);
    return value_1;
}

// Frees a texture replacement entry and its data.
int64 destroy_texture_replacement(int64 arg_1) {
    int64 value_1, result;

    value_1 = AT(uint64, arg_1, 48);
    if (value_1) {
        AT(uint64, arg_1, 56) = value_1;
        result = operator_delete();
    }
    if ((AT(uint8, arg_1, 24) & 1) != 0)
        return operator_delete();
    return result;
}

// Thread that reads replacement pictures and applies them to textures.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/textures.s.
void run_texture_replace_thread(void) {
    int64 value_1, stbi_load, value_6, i, value_14, value_18, value_22, value_23, value_24, value_25, loaded_texture_store_2,
        store_entry_start, value_28, value_30;
    int64 value_31, value_32, value_33, value_34, pointer_vector, value_36, value_42, value_43, value_48, value_50, value_53, value_54;
    int64 value_55, loaded_texture_store_3;
    uint64 value_2, value_8, value_35, value_37, value_38, value_39, value_40, value_41, value_44, value_45, value_46, value_47, value_56,
        value_57;
    uint32 value_3, value_16, value_20, value_21;
    int value_4, value_5, value_7, value_9, value_10, value_11, value_15, value_26;
    int value_12, value_13;
    int32 value_17;
    bool value_19, value_29, value_49;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    char value_27;
    uint8 value_51, value_52;
    Vec256 vector_1;
    int64 *pointer_1;
    uint64 *pointer_2;
    int128 *loaded_texture_store;
    uint64 **pointer_3;
    uint64 **pointer_4;
    uint64 *pointer_5;
    int64 *pointer_6;
    int64 *pointer_7;
    int64 *pointer_8;
    uint64 *pointer_9;
    int64 *pointer_10;
    int64 *pointer_11;
    uint64 *pointer_12;
    int64 *k;
    uint64 *pointer_13;
    uint64 *pointer_14;
    uint64 *pointer_15;
    uint64 *pointer_16;
    uint64 *pointer_17;
    int64 **pointer_18;
    int64 **pointer_19;
    uint64 *pointer_20;
    uint64 *pointer_21;
    Vec256 buffer_1[2];
    uint64 *pointer_22;
    uint128 buffer_2[2];
    int64 *j;

    while (textures_byte_38eea4 == 1) {
        textures_byte_38eea4 = 0;
        value_1 = textures_block_38ee70;
        if (*((uint64 *)&textures_block_38ee70 + 1) != (uint64)textures_block_38ee70) {
            pointer_1 = 0;
            value_2 = 0;
            do {
                pointer_2 = *(uint64 **)(value_1 + 8 * value_2);
                if (pointer_2[2]) {
                    value_3 = *((uint8 *)pointer_2 + 24);
                    if ((value_3 & 1) != 0 ? pointer_2[4] : value_3 >> 1) {
                        value_57 = value_2;
                        j = pointer_1;
                        LOW32(buffer_2[0]) = 0;
                        LOW32(value_53) = 0;
                        stbi_load = stbi_load_from_memory((int64)(pointer_2 + 3), buffer_2, &value_53, pause_loader_periodically);
                        string_assign_buffer(pointer_2 + 3, 0, 0);
                        if (stbi_load) {
                            pointer_22 = pointer_2;
                            memset(&vector_1.m256i_u64[1], 0, 24);
                            vector_1.m256i_i32[0] = buffer_2[0];
                            value_4 = value_53;
                            value_5 = LOW32(buffer_2[0]) + 6;
                            if (LOW32(buffer_2[0]) + 3 >= 0)
                                value_5 = LOW32(buffer_2[0]) + 3;
                            vector_1.m256i_i32[1] = value_53;
                            value_6 = value_5 >> 2;
                            value_7 = value_53 + 6;
                            if ((int)value_53 + 3 >= 0)
                                value_7 = value_53 + 3;
                            value_8 = 16 * value_6 * (value_7 >> 2);
                            if (value_8) {
                                vector_append_zero_bytes(&vector_1.m256i_i64[1], value_8);
                                value_4 = value_53;
                            }
                            if (value_4 > 0) {
                                value_9 = 0;
                                do {
                                    value_10 = buffer_2[0];
                                    if (LOW_INT32(buffer_2[0]) > 0) {
                                        LOW32(loaded_texture_store_3) = (uint32)value_9 >> 2;
                                        value_11 = 0;
                                        do {
                                            value_12 = value_53 - 1;
                                            for (i = 0; i != 16; ++i) {
                                                value_13 = value_9 | ((uint32)i >> 2);
                                                if (value_12 < value_13)
                                                    value_13 = value_12;
                                                value_14 = value_10 * (int64)value_13;
                                                value_15 = value_11 | i & 3;
                                                if (value_10 - 1 < value_15)
                                                    value_15 = value_10 - 1;
                                                value_16 = *(uint32 *)(stbi_load + 4 * value_14 + 4LL * value_15);
                                                buffer_1[0].m256i_i32[i] =
                                                    ((32897 * (uint32)(uint16)(HIGH8(value_16) * BYTE1(value_16) + 127)) >> 15) & 0x1FF00 |
                                                    value_16 & 0xFF000000 |
                                                    ((32897 * (uint32)(uint16)(HIGH8(value_16) * (uint8)value_16 + 127)) >> 7) & 0x1FF0000 |
                                                    ((uint16)(HIGH8(value_16) * BYTE2(value_16) + 127) / 0xFFu);
                                            }
                                            value_17 = vector_1.m256i_i32[0] + 6;
                                            if (vector_1.m256i_i32[0] + 3 >= 0)
                                                value_17 = vector_1.m256i_i32[0] + 3;
                                            encode_bc_texture_block(
                                                buffer_1, vector_1.m256i_i32[2] +
                                                              16 * (loaded_texture_store_3 * (value_17 >> 2) + ((uint32)value_11 >> 2)));
                                            value_11 += 4;
                                            value_10 = buffer_2[0];
                                        } while (value_11 < LOW_INT32(buffer_2[0]));
                                    }
                                    value_9 += 4;
                                    pause_loader_periodically();
                                } while (value_9 < (int)value_53);
                            }
                            free();
                            value_18 = pointer_22[2];
                            buffer_1[0] = vector_1;
                            memset(&vector_1.m256i_u64[1], 0, 24);
                            swap_game_texture(value_18, buffer_1);
                            if (buffer_1[0].m256i_i64[1]) {
                                buffer_1[0].m256i_i64[2] = buffer_1[0].m256i_i64[1];
                                operator_delete();
                            }
                            pointer_1 = j;
                            value_2 = value_57;
                            if (vector_1.m256i_i64[1]) {
                                vector_1.m256i_i64[2] = vector_1.m256i_i64[1];
                                operator_delete();
                            }
                        } else {
                            write_log_line_cc1cc("[pictures] textureReplace: the picture for %016llx cannot be read", pointer_2[2]);
                            pointer_1 = j;
                            value_2 = value_57;
                        }
                        value_1 = textures_block_38ee70;
                    }
                }
                value_19 = ((uint8)pointer_1 & 1) == 0;
                LOW8(pointer_1) = 1;
                if (value_19)
                    LOW8(pointer_1) = *(uint64 *)(*(uint64 *)(value_1 + 8 * value_2) + 16LL) == 0;
                ++value_2;
            } while (value_2 < (*((uint64 *)&textures_block_38ee70 + 1) - value_1) >> 3);
            if ((uint8)pointer_1) {
                value_20 = 0;
                do {
                    if (get_loaded_texture_store())
                        break;
                    if (!(uint8)sleep_or_keep_waiting(100))
                        break;
                } while (value_20++ < 0x63);
                loaded_texture_store = get_loaded_texture_store();
                wide_6 = 0;
                value_55 = 0;
                loaded_texture_store_3 = (int64)loaded_texture_store;
                if (loaded_texture_store) {
                    pointer_4 = (uint64 **)*((uint64 *)&textures_block_38ee70 + 1);
                    pointer_3 = (uint64 **)textures_block_38ee70;
                    if ((uint64)textures_block_38ee70 == *((uint64 *)&textures_block_38ee70 + 1)) {
                        wide_1 = 0u;
                    } else {
                        do {
                            if (!(*pointer_3)[2]) {
                                (*pointer_3)[7] = (*pointer_3)[6];
                                pointer_5 = *pointer_3;
                                value_21 = *((uint8 *)*pointer_3 + 24);
                                if ((value_21 & 1) != 0)
                                    value_22 = pointer_5[4];
                                else
                                    value_22 = value_21 >> 1;
                                collect_store_entries_in_range(loaded_texture_store_3, pointer_5[1], value_22, pointer_5 + 6);
                                insert_pointer_range(&wide_6, *((int64 *)&wide_6 + 1), (*pointer_3)[6], (*pointer_3)[7],
                                                     (int64)((*pointer_3)[7] - (*pointer_3)[6]) >> 3);
                            }
                            ++pointer_3;
                        } while (pointer_3 != pointer_4);
                        wide_1 = wide_6;
                    }
                    sort_heap_u64((uint64 *)wide_1, *((uint64 **)&wide_1 + 1));
                    pointer_6 = (int64 *)*((uint64 *)&wide_6 + 1);
                    pointer_7 = (int64 *)wide_6;
                    pointer_8 = (int64 *)wide_6;
                    if ((uint64)wide_6 == *((uint64 *)&wide_6 + 1)) {
                    LABEL_64:
                        if (pointer_8 != pointer_6) {
                            pointer_6 = pointer_8;
                            *((uint64 *)&wide_6 + 1) = pointer_8;
                        }
                    } else {
                        pointer_9 = (uint64 *)(wide_6 + 8);
                        while (pointer_9 != *((uint64 **)&wide_6 + 1)) {
                            value_23 = *(pointer_9 - 1);
                            pointer_10 = pointer_9 + 1;
                            value_19 = value_23 == *pointer_9++;
                            if (value_19) {
                                pointer_11 = pointer_10 - 2;
                                while (pointer_10 != pointer_6) {
                                    value_24 = value_23;
                                    value_23 = *pointer_10;
                                    if (value_24 != *pointer_10) {
                                        pointer_11[1] = value_23;
                                        ++pointer_11;
                                    }
                                    ++pointer_10;
                                }
                                pointer_8 = pointer_11 + 1;
                                goto LABEL_64;
                            }
                        }
                    }
                    wide_7 = 0;
                    value_56 = 0;
                    for (j = pointer_6; pointer_7 != j; ++pointer_7) {
                        value_25 = *pointer_7;
                        memset(&vector_1, 0, sizeof(vector_1));
                        memset(buffer_2, 0, sizeof(buffer_2));
                        loaded_texture_store_2 = loaded_texture_store_3;
                        store_entry_start = find_store_entry_start(loaded_texture_store_3);
                        if (parse_texture_entry_header(loaded_texture_store_2, store_entry_start, buffer_1[0].m256i_i32)) {
                            value_26 = (buffer_1[0].m256i_i32[3] == 8) + 1;
                            if (!buffer_1[0].m256i_i8[16])
                                value_26 = 0;
                            textures_int_38eea8 = value_26;
                            read_store_picture((uint32)&value_52, loaded_texture_store_3, value_25, (uint32)&vector_1,
                                               (uint32)pause_loader_periodically, *(uint64 *)loaded_texture_store_3,
                                               AT(uint64, loaded_texture_store_3, 8));
                            value_27 = value_52 & 1;
                            if ((value_52 & 1) != 0)
                                else value_28 = value_52 >> 1;
                            value_29 = 1;
                            if (!value_28) {
                                read_store_picture((uint32)&value_51, loaded_texture_store_3, value_25, (uint32)buffer_2,
                                                   (uint32)pause_loader_periodically, (uint32)apply_store_replacements, 0);
                                if ((value_51 & 1) != 0)
                                    else value_30 = value_51 >> 1;
                                value_29 = value_30 != 0;
                                if ((value_51 & 1) != 0)
                                    operator_delete();
                                value_27 = value_52 & 1;
                            }
                            if (value_27)
                                operator_delete();
                            if (!value_29) {
                                value_57 = value_25;
                                wide_2 = *(uint128 *)((char *)buffer_2 + 8);
                                if (vector_1.m256i_i64[2] - vector_1.m256i_i64[1] ==
                                        *(uint64 *)&buffer_2[1] - *((uint64 *)&buffer_2[0] + 1) &&
                                    !(uint32)strncasecmp()) {
                                    value_31 = *((uint64 *)&wide_7 + 1);
                                    if (*((uint64 *)&wide_7 + 1) >= value_56) {
                                        value_33 = wide_7;
                                        value_34 = (int64)(*((uint64 *)&wide_7 + 1) - wide_7) >> 3;
                                        if ((uint64)(value_34 + 1) > 0x1FFFFFFFFFFFFFFFLL) {
                                            throw_entry_vector_length_error();
                                            __debugbreak();
                                        }
                                        value_35 = (int64)(value_56 - wide_7) >> 2;
                                        if (value_35 <= value_34 + 1)
                                            value_35 = value_34 + 1;
                                        if (value_56 - (uint64)wide_7 >= 0x7FFFFFFFFFFFFFF8LL)
                                            value_35 = 0x1FFFFFFFFFFFFFFFLL;
                                        if (value_35) {
                                            pointer_vector = allocate_pointer_vector(&value_56, value_35);
                                            value_31 = *((uint64 *)&wide_7 + 1);
                                            value_33 = wide_7;
                                        } else {
                                            pointer_vector = 0;
                                            value_36 = 0;
                                        }
                                        pointer_12 = (uint64 *)(pointer_vector + 8 * value_34);
                                        *pointer_12 = value_57;
                                        while (value_31 != value_33) {
                                            value_37 = *(uint64 *)(value_31 - 8);
                                            value_31 -= 8;
                                            *--pointer_12 = value_37;
                                        }
                                        value_32 = pointer_vector + 8 * value_34 + 8;
                                        *(uint64 *)&wide_7 = pointer_12;
                                        *((uint64 *)&wide_7 + 1) = value_32;
                                        value_56 = pointer_vector + 8 * value_36;
                                        if (value_33)
                                            operator_delete();
                                    } else {
                                        **((uint64 **)&wide_7 + 1) = value_57;
                                        value_32 = value_31 + 8;
                                    }
                                    *((uint64 *)&wide_7 + 1) = value_32;
                                } else {
                                    value_53 = *(uint64 *)&buffer_2[0];
                                    wide_5 = wide_2;
                                    value_54 = *((uint64 *)&buffer_2[1] + 1);
                                    memset((char *)buffer_2 + 8, 0, 24);
                                    swap_game_texture(value_57, &value_53);
                                    if ((uint64)wide_5) {
                                        *((uint64 *)&wide_5 + 1) = wide_5;
                                        operator_delete();
                                    }
                                }
                            }
                        }
                        if (*((uint64 *)&buffer_2[0] + 1)) {
                            *(uint64 *)&buffer_2[1] = *((uint64 *)&buffer_2[0] + 1);
                            operator_delete();
                        }
                        if (vector_1.m256i_i64[1]) {
                            vector_1.m256i_i64[2] = vector_1.m256i_i64[1];
                            operator_delete();
                        }
                    }
                    j = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
                    for (k = (int64 *)textures_block_38ee70; k != j; ++k) {
                        pointer_13 = *(uint64 **)(*k + 48);
                        pointer_14 = *(uint64 **)(*k + 56);
                        loaded_texture_store_3 = *k;
                        if (pointer_13 != pointer_14) {
                            while (1) {
                                if (*((uint64 *)&wide_7 + 1) != (uint64)wide_7) {
                                    value_38 = *pointer_13;
                                    value_39 = (int64)(*((uint64 *)&wide_7 + 1) - wide_7) >> 3;
                                    pointer_15 = (uint64 *)wide_7;
                                    do {
                                        value_40 = value_39 >> 1;
                                        value_41 = value_39 + ~(value_39 >> 1);
                                        value_42 = (int64)&pointer_15[(value_39 >> 1) + 1];
                                        if (*(uint64 *)(value_42 - 8) < value_38)
                                            pointer_15 = (uint64 *)value_42;
                                        else
                                            value_41 = value_40;
                                        value_39 = value_41;
                                    } while (value_41);
                                    if (pointer_15 != *((uint64 **)&wide_7 + 1) && *pointer_15 <= value_38)
                                        break;
                                }
                                if (++pointer_13 == pointer_14)
                                    goto LABEL_135;
                            }
                        }
                        if (pointer_13 != pointer_14) {
                            pointer_16 = pointer_13 + 1;
                            if (pointer_13 + 1 != pointer_14) {
                                wide_3 = wide_7;
                                value_43 = (int64)(*((uint64 *)&wide_7 + 1) - wide_7) >> 3;
                                do {
                                    value_44 = *pointer_16;
                                    if (*((uint64 *)&wide_3 + 1) == (uint64)wide_3)
                                        goto LABEL_131;
                                    pointer_17 = (uint64 *)wide_3;
                                    value_45 = value_43;
                                    do {
                                        value_46 = value_45 >> 1;
                                        value_47 = value_45 + ~(value_45 >> 1);
                                        value_48 = (int64)&pointer_17[(value_45 >> 1) + 1];
                                        if (*(uint64 *)(value_48 - 8) < value_44)
                                            pointer_17 = (uint64 *)value_48;
                                        else
                                            value_47 = value_46;
                                        value_45 = value_47;
                                    } while (value_47);
                                    if (pointer_17 == *((uint64 **)&wide_3 + 1) || *pointer_17 > value_44)
                                    LABEL_131:
                                        *pointer_13++ = value_44;
                                    ++pointer_16;
                                } while (pointer_16 != pointer_14);
                            }
                            if (pointer_13 != pointer_14)
                                AT(uint64, loaded_texture_store_3, 56) = pointer_13;
                        }
                    LABEL_135:;
                    }
                    if ((uint64)wide_7) {
                        *((uint64 *)&wide_7 + 1) = wide_7;
                        operator_delete();
                    }
                    if ((uint64)wide_6) {
                        *((uint64 *)&wide_6 + 1) = wide_6;
                        operator_delete();
                    }
                }
            }
        }
        pointer_19 = (int64 **)*((uint64 *)&textures_block_38ee88 + 1);
        pointer_18 = (int64 **)textures_block_38ee88;
        if ((uint64)textures_block_38ee88 != *((uint64 *)&textures_block_38ee88 + 1)) {
            wide_4 = textures_block_38ee70;
            do {
                if ((uint64)wide_4 == *((uint64 *)&wide_4 + 1))
                    goto LABEL_153;
                value_49 = 0;
                value_50 = wide_4;
                do {
                    while (value_49) {
                        value_50 += 8;
                        value_49 = 1;
                        if (value_50 == *((uint64 *)&wide_4 + 1))
                            goto LABEL_154;
                    }
                    pointer_20 = *(uint64 **)(*(uint64 *)value_50 + 48LL);
                    pointer_21 = *(uint64 **)(*(uint64 *)value_50 + 56LL);
                    if (pointer_20 != pointer_21) {
                        while (*pointer_20 != **pointer_18) {
                            if (++pointer_20 == pointer_21) {
                                pointer_20 = *(uint64 **)(*(uint64 *)value_50 + 56LL);
                                break;
                            }
                        }
                    }
                    value_49 = pointer_20 != pointer_21;
                    value_50 += 8;
                } while (value_50 != *((uint64 *)&wide_4 + 1));
                if (pointer_20 == pointer_21) {
                LABEL_153:
                    end_ui_picture_swap(**pointer_18);
                    retire_replaced_texture((*pointer_18)[1]);
                    (*pointer_18)[1] = 0;
                    wide_4 = textures_block_38ee70;
                }
            LABEL_154:
                ++pointer_18;
            } while (pointer_18 != pointer_19);
        }
    }
    textures_byte_38eea5 = 0;
}
#endif

// Records a texture swap by hash and asks the game to apply it.
int64 swap_game_texture(int64 arg_1, uint64 *pointer_1) {
    int64 operator_new_2, value_1, operator_new_3, value_3, value_4, result;
    uint64 value_2;
    int64 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    int64 **pointer_5;
    int64 *pointer_6;
    uint64 *pointer_7;
    int64 *operator_new_4;
    int64 *pointer_8;
    int64 buffer_1[6];

    pointer_2 = pointer_1;
    pointer_3 = (int64 *)*((uint64 *)&textures_block_38ee88 + 1);
    pointer_4 = (int64 *)textures_block_38ee88;
    if ((uint64)textures_block_38ee88 != *((uint64 *)&textures_block_38ee88 + 1)) {
        pointer_5 = (int64 **)textures_block_38ee88;
        do {
            pointer_6 = *pointer_5;
            if (**pointer_5 == arg_1)
                goto LABEL_25;
            ++pointer_5;
        } while (pointer_5 != *((int64 ***)&textures_block_38ee88 + 1));
    }
    operator_new_2 = operator_new(56);
    *(uint64 *)operator_new_2 = arg_1;
    AT(uint128, operator_new_2, 8) = 0;
    AT(uint128, operator_new_2, 24) = 0;
    AT(uint128, operator_new_2, 33) = 0;
    if ((uint64)pointer_3 >= textures_long_38ee98) {
        value_1 = pointer_3 - pointer_4;
        if ((uint64)(value_1 + 1) >> 61) {
            throw_swap_list_length_error();
        } else {
            value_2 = (textures_long_38ee98 - (int64)pointer_4) >> 2;
            if (value_2 <= value_1 + 1)
                value_2 = value_1 + 1;
            if ((uint64)(textures_long_38ee98 - (uint64)pointer_4) >= 0x7FFFFFFFFFFFFFF8LL)
                value_2 = 0x1FFFFFFFFFFFFFFFLL;
            if (!value_2) {
                operator_new_3 = 0;
                goto LABEL_16;
            }
            if (value_2 <= 0x1FFFFFFFFFFFFFFFLL) {
                operator_new_3 = operator_new(8 * value_2);
                value_1 = pointer_3 - pointer_4;
            LABEL_16:
                operator_new_4 = (int64 *)(operator_new_3 + 8 * value_1);
                value_3 = operator_new_3 + 8 * value_2;
                buffer_1[0] = 0;
                *operator_new_4 = operator_new_2;
                pointer_7 = operator_new_4 + 1;
                if (pointer_4 == pointer_3) {
                    *(uint64 *)&textures_block_38ee88 = operator_new_3 + 8 * value_1;
                    *((uint64 *)&textures_block_38ee88 + 1) = operator_new_3 + 8 * value_1 + 8;
                    textures_long_38ee98 = value_3;
                } else {
                    do {
                        value_4 = *(pointer_3 - 1);
                        *(pointer_3 - 1) = 0;
                        *--operator_new_4 = value_4;
                        --pointer_3;
                    } while (pointer_3 != pointer_4);
                    pointer_8 = (int64 *)*((uint64 *)&textures_block_38ee88 + 1);
                    pointer_4 = (int64 *)textures_block_38ee88;
                    *(uint64 *)&textures_block_38ee88 = operator_new_4;
                    *((uint64 *)&textures_block_38ee88 + 1) = pointer_7;
                    textures_long_38ee98 = value_3;
                    while (pointer_8 != pointer_4)
                        destroy_texture_swap(--pointer_8);
                }
                if (pointer_4)
                    operator_delete();
                goto LABEL_24;
            }
        }
        throw_bad_array_new_length();
        return destroy_texture_swap(((int64 *)0x38LL));
    }
    buffer_1[0] = 0;
    *pointer_3 = operator_new_2;
    pointer_7 = pointer_3 + 1;
LABEL_24:
    *((uint64 *)&textures_block_38ee88 + 1) = pointer_7;
    pointer_6 = (int64 *)*(pointer_7 - 1);
    destroy_texture_swap(buffer_1);
    pointer_2 = pointer_1;
LABEL_25:
    retire_replaced_texture(pointer_6[1]);
    pointer_6[2] = *pointer_2;
    move_assign_vector(pointer_6 + 3, (int64)(pointer_2 + 1));
    pointer_6[1] = 0;
    result = add_ui_picture_swap(arg_1, apply_texture_swap, pointer_6);
    if (!(uint8)result)
        return write_log_line_cc1cc("[pictures] texture %016llx: the game has no such texture, or too many are swapped", arg_1);
    return result;
}

// Frees one texture swap entry and its pixels.
int64 destroy_texture_swap(int64 *pointer_1) {
    int64 value_1, value_2, result;

    value_1 = *pointer_1;
    *pointer_1 = 0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 24);
        if (value_2) {
            AT(uint64, value_1, 32) = value_2;
            operator_delete();
        }
        return operator_delete();
    }
    return result;
}

// Checks sizes match and returns the new pixels for a game texture.
int64 apply_texture_swap(int64 arg_1, int64 *pointer_1) {
    int64 value_1, value_2;
    int value_3, value_4, value_5, value_6;
    const char *text_1;

    value_1 = pointer_1[1];
    if (!value_1) {
        value_2 = pointer_1[3];
        if (value_2 == pointer_1[4]) {
            return 0;
        } else {
            value_3 = AT(uint16, arg_1, 56);
            value_4 = AT(uint16, arg_1, 58);
            value_5 = *((uint32 *)pointer_1 + 4);
            value_6 = *((uint32 *)pointer_1 + 5);
            if (value_4 * value_5 == value_3 * value_6) {
                pointer_1[1] = write_swapped_texture_pixels(arg_1, value_2, value_5, value_6);
                assign_bytes_to_vector(pointer_1 + 3, 0, 0, 0);
                value_1 = pointer_1[1];
                if (!*((uint8 *)pointer_1 + 48)) {
                    *((uint8 *)pointer_1 + 48) = 1;
                    text_1 = aSwapped;
                    if (!value_1)
                        text_1 = aCannotBeSwappe;
                    write_log_line_cc1cc("[pictures] texture %016llx: %s, %d x %d", *pointer_1, text_1, *((uint32 *)pointer_1 + 4),
                                         *((uint32 *)pointer_1 + 5));
                    return pointer_1[1];
                }
            } else {
                value_1 = 0;
                write_log_line_cc1cc("[pictures] texture %016llx: the picture is %d x %d, the game's %d x %d: left alone", *pointer_1,
                                     value_5, value_6, value_3, value_4);
                assign_bytes_to_vector(pointer_1 + 3, 0, 0, 0);
            }
        }
    }
    return value_1;
}

// Copies replacement pieces over data read from the texture store.
int64 apply_store_replacements(int64 arg_1, uint64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_2, value_3, value_6, value_8, value_10, value_11, value_13, value_16;
    uint64 value_4, value_7, value_12, value_14, value_15, value_17, value_18, value_19;
    uint32 value_5, value_9;
    int128 *loaded_texture_store;
    int128 *loaded_texture_store_2;
    int64 *pointer_1;
    int64 *pointer_2;
    int64 *pointer_3;

    loaded_texture_store = get_loaded_texture_store();
    value_1 = -1;
    if (loaded_texture_store) {
        loaded_texture_store_2 = loaded_texture_store;
        if (read_store_exactly(arg_2, arg_3, arg_4)) {
            pointer_1 = (int64 *)textures_block_38ee70;
            value_1 = arg_4;
            pointer_2 = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
            if ((uint64)textures_block_38ee70 != *((uint64 *)&textures_block_38ee70 + 1)) {
                value_19 = arg_2 - *((uint64 *)loaded_texture_store_2 + 2);
                value_18 = arg_4 + value_19;
                value_2 = 16 * (uint32)(textures_int_38eea8 == 2) + 16LL;
                do {
                    value_3 = *pointer_1;
                    if (!*(uint64 *)(*pointer_1 + 16)) {
                        value_4 = AT(uint64, value_3, 8);
                        if (value_4 < value_18) {
                            value_5 = AT(uint8, value_3, 24);
                            value_6 = (value_5 & 1) != 0 ? AT(uint64, value_3, 32) : value_5 >> 1;
                            if (value_4 + value_6 > value_19) {
                                if (value_19 > value_4)
                                    value_4 = value_19;
                                value_7 = value_4 & 0xFFFFFFFFFFFFFF00LL;
                                if (value_7 < value_18) {
                                    pointer_3 = pointer_1;
                                    do {
                                        value_8 = *pointer_1;
                                        value_9 = *(uint8 *)(*pointer_1 + 24);
                                        if ((value_9 & 1) != 0)
                                            value_10 = AT(uint64, value_8, 32);
                                        else
                                            value_10 = value_9 >> 1;
                                        value_11 = AT(uint64, value_8, 8);
                                        if (value_7 >= value_10 + value_11)
                                            break;
                                        value_16 = value_10;
                                        memset();
                                        value_12 = value_16 - (value_7 - value_11);
                                        if (value_12 >= 0x100)
                                            value_12 = 256;
                                        value_17 = value_12;
                                        memcpy_import();
                                        value_13 = 0;
                                        do {
                                            memcpy_import();
                                            ++value_13;
                                        } while (value_2 != value_13);
                                        value_14 = value_19;
                                        if (value_7 > value_19)
                                            value_14 = value_7;
                                        value_15 = value_7 + value_17;
                                        if (value_18 < value_7 + value_17)
                                            value_15 = arg_4 + value_19;
                                        if (value_15 > value_14)
                                            memcpy_import();
                                        value_7 += 256LL;
                                        pointer_1 = pointer_3;
                                    } while (value_7 < value_18);
                                }
                            }
                        }
                    }
                    ++pointer_1;
                } while (pointer_1 != pointer_2);
                return arg_4;
            }
        }
    }
    return value_1;
}

// Sets an owning pointer and destroys the old replacement.
int64 reset_replacement_pointer(int64 *pointer_1, int64 arg_1) {
    int64 value_1, value_2, result;

    value_1 = *pointer_1;
    *pointer_1 = arg_1;
    if (value_1) {
        value_2 = AT(uint64, value_1, 48);
        if (value_2) {
            AT(uint64, value_1, 56) = value_2;
            operator_delete();
        }
        if ((AT(uint8, value_1, 24) & 1) != 0)
            operator_delete();
        return operator_delete();
    }
    return result;
}

// Removes the texture replacement with a given id.
int64 remove_texture_replacement(int arg_1) {
    uint64 value_1, value_3, value_4;
    bool value_2;
    int64 value_5, value_6;
    int64 *pointer_1;
    uint32 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    uint32 *buffer_1[5];

    pointer_1 = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
    if (*((uint64 *)&textures_block_38ee70 + 1) == (uint64)textures_block_38ee70) {
        return 0;
    } else {
        value_1 = (int64)(*((uint64 *)&textures_block_38ee70 + 1) - textures_block_38ee70) >> 3;
        if (**(uint32 **)textures_block_38ee70 == arg_1) {
            value_2 = 1;
            value_3 = 0;
        LABEL_9:
            pointer_3 = (int64 *)(textures_block_38ee70 + 8 * value_3 + 8);
            value_5 = textures_block_38ee70 + 8 * value_3;
            if (pointer_3 == *((int64 **)&textures_block_38ee70 + 1)) {
                pointer_4 = (int64 *)(textures_block_38ee70 + 8 * value_3);
            } else {
                do {
                    value_6 = *pointer_3;
                    *pointer_3 = 0;
                    reset_replacement_pointer(pointer_3++ - 1, value_6);
                    value_5 += 8;
                } while (pointer_3 != pointer_1);
                pointer_1 = (int64 *)*((uint64 *)&textures_block_38ee70 + 1);
                pointer_4 = pointer_3 - 1;
            }
            while (pointer_1 != pointer_4)
                reset_replacement_pointer(--pointer_1, 0);
            *((uint64 *)&textures_block_38ee70 + 1) = value_5;
            buffer_1[0] = 0;
            register_texture_replacement(buffer_1);
            reset_replacement_pointer((int64 *)buffer_1, 0);
        } else {
            value_4 = 1;
            while ((value_1 == 0) + value_1 != value_4) {
                pointer_2 = *(uint32 **)(textures_block_38ee70 + 8 * value_4++);
                if (*pointer_2 == arg_1) {
                    value_3 = value_4 - 1;
                    value_2 = value_3 < value_1;
                    goto LABEL_9;
                }
            }
            return value_4 < value_1;
        }
    }
    return value_2;
}

// Loads a picture file and registers it in place of a game texture.
int64 replace_texture_from_file(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 register_texture_replacement_2;
    int64 whole_file, loaded_texture_store_2, store_entry_start, operator_new_3, value_1, value_2, value_3, value_7;
    int128 wide_1, wide_2, wide_3, wide_4;
    int value_4, value_5, value_8;
    uint64 value_6;
    int128 *loaded_texture_store;
    uint64 *operator_new_2;
    uint8 malloc_2[528];
    uint8 buffer_1[264];
    uint64 buffer_2[3];
    uint32 *operator_new_4;
    uint32 buffer_3[11];

    value_6 = 0;
    register_texture_replacement_2 = 0;
    value_8 = 0;
    buffer_3[0] = 0;
    if (measure_text_length_limited(arg_1, 0x12Cu) - 1 <= 0x12B && measure_text_length_limited(arg_3, 0x104u) - 1 <= 0x103 &&
        is_game_object_known(arg_2)) {
        register_texture_replacement_2 = 0;
        if ((int)convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_2, 260) > 0 &&
            (uint8)translate_windows_path(malloc_2, buffer_1, 0x104u) && find_file_info(buffer_1, buffer_2) && buffer_2[0] < 0x2000001) {
            whole_file = load_whole_file(buffer_1, &value_6);
            if (whole_file) {
                string_init_with_length((uint64 *)&wide_4, whole_file, value_6);
            } else {
                wide_4 = 0;
                value_7 = 0;
            }
            free();
            if (stbi_info_from_memory(&wide_4, &value_8, buffer_3)) {
                if ((uint8)check_ui_texture_store(arg_1) && (loaded_texture_store = get_loaded_texture_store()) != 0 &&
                    (loaded_texture_store_2 = (int64)loaded_texture_store,
                     (store_entry_start = find_store_entry_start(loaded_texture_store)) != 0) &&
                    parse_texture_entry_header(loaded_texture_store_2, store_entry_start, &value_4) &&
                    (value_4 != value_8 || value_5 != buffer_3[0])) {
                    register_texture_replacement_2 = 0;
                    write_log_line_cc1cc("[pictures] textureReplace %s: it is %d x %d, the texture %d x %d", (const char *)arg_3, value_8,
                                         buffer_3[0], value_4, value_5);
                } else {
                    LOW32(wide_1) = 0;
                    *((uint64 *)&wide_1 + 1) = 0;
                    value_1 = arg_2;
                    wide_2 = wide_4;
                    value_2 = value_7;
                    wide_4 = 0;
                    value_7 = 0;
                    operator_new_2 = (uint64 *)operator_new(8);
                    *operator_new_2 = arg_2;
                    operator_new_3 = operator_new(72);
                    *(uint128 *)operator_new_3 = wide_1;
                    AT(uint64, operator_new_3, 16) = value_1;
                    AT(uint64, operator_new_3, 40) = value_2;
                    AT(uint128, operator_new_3, 24) = wide_2;
                    wide_2 = 0;
                    value_2 = 0;
                    AT(uint64, operator_new_3, 48) = operator_new_2;
                    AT(uint64, operator_new_3, 56) = operator_new_2 + 1;
                    AT(uint64, operator_new_3, 64) = operator_new_2 + 1;
                    value_3 = 0;
                    wide_3 = 0;
                    operator_new_4 = (uint32 *)operator_new_3;
                    register_texture_replacement_2 = register_texture_replacement(&operator_new_4);
                    reset_replacement_pointer((int64 *)&operator_new_4, 0);
                    destroy_texture_replacement(&wide_1);
                }
            } else {
                register_texture_replacement_2 = 0;
                write_log_line_cc1cc("[pictures] textureReplace %s: not a picture that can be read", (const char *)arg_3);
            }
            if ((wide_4 & 1) != 0)
                operator_delete();
        } else {
            write_log_line_cc1cc("[pictures] textureReplace %s: no such file", arg_3);
        }
    } else {
        write_log_line_cc1cc("[pictures] textureReplace: the game has no texture %016llx", arg_2);
    }
    return register_texture_replacement_2;
}

// Probably: sums a counter over the parts of one replacement.
int64 count_texture_replacement_hits(int arg_1, int64 arg_2) {
    uint32 value_1;
    int ui_swap_count;
    uint64 *pointer_1;
    uint32 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;

    pointer_1 = (uint64 *)textures_block_38ee70;
    value_1 = -1;
    while (pointer_1 != *((uint64 **)&textures_block_38ee70 + 1)) {
        pointer_2 = (uint32 *)*pointer_1;
        if (*(uint32 *)*pointer_1 == arg_1) {
            pointer_3 = (int64 *)*((uint64 *)pointer_2 + 6);
            pointer_4 = (int64 *)*((uint64 *)pointer_2 + 7);
            if (pointer_3 == pointer_4) {
                return 0;
            } else {
                value_1 = 0;
                do {
                    ui_swap_count = get_ui_swap_count(*pointer_3);
                    if (ui_swap_count <= 0)
                        ui_swap_count = 0;
                    value_1 += ui_swap_count;
                    ++pointer_3;
                } while (pointer_3 != pointer_4);
            }
            return value_1;
        }
        ++pointer_1;
    }
    return value_1;
}

// Clears the picture swap vectors and registers their destructors.
int64 init_picture_swap_lists(void) {
    textures_block_38ee40 = 0;
    textures_long_38ee50 = 0;
    return_zero();
    textures_block_38ee58 = 0;
    textures_long_38ee68 = 0;
    return_zero();
    textures_block_38ee70 = 0;
    textures_long_38ee80 = 0;
    return_zero();
    textures_block_38ee88 = 0;
    textures_long_38ee98 = 0;
    return return_zero();
}

// Multiplies a pixel's color by its alpha and swaps the order.
int64 premultiply_pixel_color(uint8 *pointer_1) {
    int value_1;

    value_1 = pointer_1[3];
    return (value_1 << 24) | ((32897 * (uint32)(uint16)(value_1 * *pointer_1 + 127)) >> 7) & 0x1FF0000 |
           ((32897 * (uint32)(uint16)(value_1 * pointer_1[1] + 127)) >> 15) & 0x1FF00 | ((uint16)(value_1 * pointer_1[2] + 127) / 0xFFu);
}

// Stores a dictionary pointer and count used for the soft picture.
void set_soft_picture_source(int64 arg_1, int arg_2) {
    textures_long_3f4cc8 = arg_1;
    textures_int_3f4cd0 = arg_2;
}

// Returns the stored dictionary pointer.
int64 get_soft_picture_dictionary(void) {
    return textures_long_3f4cc8;
}

// Returns the soft picture's pixel size.
int64 get_soft_picture_size(void) {
    return (uint32)textures_int_1fa1fc;
}

// Finds the vpsoft texture in its dictionary and returns its pixel memory.
int64 find_soft_picture_texture(bool *pointer_1) {
    int64 value_2, value_3, game_picture_handle, value_6;
    uint32 value_4;
    char value_5;
    uint64 value_7;
    int16 value_8;
    int64 (*value_1)(void);
    char *text_1;

    *pointer_1 = 0;
    value_1 = (int64 (*)(void))get_texture_lookup_function();
    if (!value_1 || !textures_long_3f4cc8 || !textures_int_3f4cd0 || (value_2 = value_1()) == 0) {
        *pointer_1 = textures_long_3f4cd8 != 0;
        game_picture_handle = 0;
    LABEL_12:
        textures_long_3f4cd8 = game_picture_handle;
        return game_picture_handle;
    }
    value_3 = value_2;
    memcpy_import();
    value_4 = ((value_8 == 1024) << 9) + 512;
    game_picture_handle = resolve_game_picture_handle(value_3, value_4);
    if (!game_picture_handle || textures_long_3f4cd8 != game_picture_handle) {
        *pointer_1 = textures_long_3f4cd8 != 0;
        textures_long_3f4cd8 = 0;
        if (!game_picture_handle)
            return 0;
        goto LABEL_15;
    }
    value_5 = 1;
    if (value_4 != textures_int_1fa1fc) {
    LABEL_10:
        *pointer_1 = value_5;
        textures_long_3f4cd8 = 0;
    LABEL_15:
        textures_int_1fa1fc = ((value_8 == 1024) << 9) + 512;
        if (value_8 != 1024) {
            set_blur_page_lost(textures_long_3f4cc8, (uint32)textures_int_3f4cd0, 1u);
            memcpy_import();
        }
        memcpy_import();
        value_6 =
            (((uint16)((uint32)textures_int_1fa1fc >> 2) - 1) << 7) & 0x400 |
            (((uint16)((uint32)textures_int_1fa1fc >> 2) - 1) << 6) & 0x100 | ((((uint8)((uint32)textures_int_1fa1fc >> 2) - 1) & 8) << 8) |
            (((uint16)((uint32)textures_int_1fa1fc >> 2) - 1) << 7) & 0x200 |
            (uint8)(((uint8)((uint32)textures_int_1fa1fc >> 2) - 1) << 6) | (16 * ((uint8)((uint32)textures_int_1fa1fc >> 2) - 1)) & 0x30 |
            (((((uint32)textures_int_1fa1fc >> 2) - 1) >> 4) * (((textures_int_1fa1fc & 0xFFFFFFC0) << 6) + 4096));
        text_1 = (char *)((game_picture_handle + value_6) & 0xFFFFFFFFFFFFFFC0LL);
        value_7 = game_picture_handle + value_6 + 16;
        while ((uint64)text_1 < value_7) {
            mm_clflush(text_1);
            if (long_1fbc98)
                ((long (*)())long_1fbc98)(text_1);
            text_1 += 64;
        }
        mm_mfence();
        goto LABEL_12;
    }
    if ((uint32)memcmp()) {
        value_5 = textures_long_3f4cd8 != 0;
        goto LABEL_10;
    }
    return game_picture_handle;
}

// Writes the soft gradient picture into the vpsoft texture.
int64 fill_soft_picture_texture(void) {
    int64 game_picture_handle, value_2, value_3, value_4;
    uint64 value_5;
    int16 value_6;
    int64 (*value_1)(int64);
    char *text_1;

    if (textures_long_3f4cd8 && textures_int_1fa1fc == 512) {
        value_1 = (int64 (*)(int64))get_texture_lookup_function();
        if (value_1) {
            game_picture_handle = 0;
            if (textures_long_3f4cc8 && textures_int_3f4cd0) {
                value_2 = value_1(textures_long_3f4cc8);
                if (value_2) {
                    value_3 = value_2;
                    memcpy_import();
                    game_picture_handle = resolve_game_picture_handle(value_3, ((uint8)(value_6 == 1024) << 9) + 512);
                    if (value_6 == 1024)
                        goto LABEL_18;
                } else {
                    game_picture_handle = 0;
                }
            }
        } else {
            game_picture_handle = 0;
        }
        if (game_picture_handle == textures_long_3f4cd8 && !(uint32)memcmp()) {
            value_4 = textures_long_3f4cc0;
            memcpy_import();
            text_1 = (char *)(textures_long_3f4cd8 & 0xFFFFFFFFFFFFFFC0LL);
            value_5 = textures_long_3f4cd8 + 0x40000;
            while ((uint64)text_1 < value_5) {
                mm_clflush(text_1);
                if (long_1fbc98)
                    long_1fbc98(text_1, value_4);
                text_1 += 64;
            }
            mm_mfence();
        }
    }
LABEL_18:
    textures_long_3f4cd8 = 0;
    return set_blur_page_lost(textures_long_3f4cc8, (uint32)textures_int_3f4cd0, 0);
}

// Clears the soft picture globals.
void reset_soft_picture(void) {
    textures_long_3f4cd8 = 0;
    textures_long_3f4cc8 = 0;
    textures_int_3f4cd0 = 0;
    textures_int_1fa1fc = 512;
}

// Allocates and clears a 256 KB picture buffer.
int64 allocate_soft_picture_buffer(void) {
    int64 result;

    result = malloc(0x40000);
    textures_long_3f4cc0 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Encodes pixel values into a compressed texture block.
int64 compress_alpha_block(int64 arg_1, int64 arg_2, uint8 *pointer_1) {
    int64 value_1, value_2, value_4, guard_context;
    uint32 value_3, value_5, value_7, value_9, value_11, value_13, value_15, value_18, value_19;
    uint8 value_6, value_8, value_10, value_12, value_14;
    char value_16;
    int value_17, value_20;

    value_20 = arg_2;
    value_1 = 0;
    value_2 = 0;
    do {
        value_3 = *pointer_1;
        value_4 = (value_3 ^ 0xFF) > value_3;
        value_5 = value_3 - 219;
        if ((int)(value_3 - 219) < 0)
            value_5 = 219 - value_3;
        value_6 = value_3 - textures_data_16d370[value_4];
        if ((int)(value_3 - textures_data_16d370[value_4]) < 0)
            value_6 = textures_data_16d370[value_4] - value_3;
        if (value_5 < value_6)
            value_4 = 2;
        value_7 = value_3 - 182;
        if ((int)(value_3 - 182) < 0)
            value_7 = 182 - value_3;
        value_8 = value_3 - textures_data_16d370[value_4];
        if ((int)(value_3 - textures_data_16d370[value_4]) < 0)
            value_8 = textures_data_16d370[value_4] - value_3;
        if (value_7 < value_8)
            value_4 = 3;
        value_9 = value_3 - 146;
        if ((int)(value_3 - 146) < 0)
            value_9 = 146 - value_3;
        value_10 = value_3 - textures_data_16d370[value_4];
        if ((int)(value_3 - textures_data_16d370[value_4]) < 0)
            value_10 = textures_data_16d370[value_4] - value_3;
        if (value_9 < value_10)
            value_4 = 4;
        value_11 = value_3 - 109;
        if ((int)(value_3 - 109) < 0)
            value_11 = 109 - value_3;
        value_12 = value_3 - textures_data_16d370[value_4];
        if ((int)(value_3 - textures_data_16d370[value_4]) < 0)
            value_12 = textures_data_16d370[value_4] - value_3;
        if (value_11 < value_12)
            value_4 = 5;
        value_13 = value_3 - 73;
        if ((int)(value_3 - 73) < 0)
            value_13 = 73 - value_3;
        value_14 = value_3 - textures_data_16d370[value_4];
        if ((int)(value_3 - textures_data_16d370[value_4]) < 0)
            value_14 = textures_data_16d370[value_4] - value_3;
        if (value_13 < value_14)
            value_4 = 6;
        value_15 = value_3 - 36;
        if ((int)(value_3 - 36) < 0)
            value_15 = 36 - value_3;
        value_16 = textures_data_16d370[value_4] - value_3;
        value_17 = value_3 - textures_data_16d370[value_4];
        if (value_17 < 0)
            LOW8(value_17) = value_16;
        if (value_15 < (uint8)value_17)
            value_4 = 7;
        value_2 |= value_4 << value_1;
        value_1 += 3;
        ++pointer_1;
    } while (value_1 != 48);
    guard_context = get_guard_context();
    value_19 = value_20 / 4;
    value_18 = (int)arg_1 / 4;
    *(uint16 *)(guard_context + (((value_19 & 8) << 7) | ((value_19 & 4) << 6) | ((value_18 & 8) << 8) | ((value_18 & 4) << 7) |
                                 (uint8)((uint8)value_18 << 6) | (16 * (uint8)value_19) & 0x30 |
                                 ((((value_19 >> 1) & 0xFFFF8) + (value_18 >> 4)) << 12))) = 255;
    memcpy_import();
    return memcpy_import();
}

// Stores the game functions used for swapping interface pictures.
void set_ui_picture_functions(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;

    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    textures_block_482220 = pointer_1[3];
    textures_block_482210 = wide_3;
    textures_block_482200 = wide_2;
    textures_block_4821f0 = wide_1;
}

// Records a picture swap for a game object in a free entry.
int64 add_ui_picture_swap(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 *ui_swap_entry;
    int64 *ui_swap_entry_2;
    int64 *ui_swap_entry_3;

    ui_swap_entry = find_ui_swap_entry(arg_1);
    LOW32(ui_swap_entry_2) = 0;
    if (arg_1 && arg_2 && (uint64)textures_block_482220) {
        ui_swap_entry_2 = ui_swap_entry;
        if (is_game_object_known(arg_1)) {
            ui_swap_entry_3 = ui_swap_entry_2;
            if (ui_swap_entry_2 || (LOW32(ui_swap_entry_2) = 0, (ui_swap_entry_3 = find_ui_swap_entry(0)) != 0)) {
                if (*ui_swap_entry_3) {
                    if (*((uint32 *)ui_swap_entry_3 + 12))
                        *((uint32 *)ui_swap_entry_3 + 12) = 0;
                } else {
                    AT(uint128, ui_swap_entry_3, 5) = 0;
                    AT(uint128, ui_swap_entry_3, 3) = 0;
                    ui_swap_entry_3[7] = 0;
                    *ui_swap_entry_3 = arg_1;
                }
                ui_swap_entry_3[1] = arg_2;
                ui_swap_entry_3[2] = arg_3;
                *((uint8 *)ui_swap_entry_3 + 56) = 1;
                LOW8(ui_swap_entry_2) = 1;
            }
        } else {
            LOW32(ui_swap_entry_2) = 0;
        }
    }
    return (uint32)ui_swap_entry_2;
}

// Finds the swap entry that belongs to an object.
int64 *find_ui_swap_entry(int64 arg_1) {
    int64 value_1;

    if (textures_long_482240[0] == arg_1) {
        value_1 = 0;
        return &textures_long_482240[value_1];
    }
    value_1 = 8;
    if (textures_long_482280 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 16;
    if (textures_long_4822c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 24;
    if (textures_long_482300 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 32;
    if (textures_long_482340 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 40;
    if (textures_long_482380 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 48;
    if (textures_long_4823c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 56;
    if (textures_long_482400 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 64;
    if (textures_long_482440 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 72;
    if (textures_long_482480 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 80;
    if (textures_long_4824c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 88;
    if (textures_long_482500 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 96;
    if (textures_long_482540 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 104;
    if (textures_long_482580 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 112;
    if (textures_long_4825c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 120;
    if (textures_long_482600 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 128;
    if (textures_long_482640 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 136;
    if (textures_long_482680 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 144;
    if (textures_long_4826c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 152;
    if (textures_long_482700 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 160;
    if (textures_long_482740 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 168;
    if (textures_long_482780 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 176;
    if (textures_long_4827c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 184;
    if (textures_long_482800 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 192;
    if (textures_long_482840 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 200;
    if (textures_long_482880 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 208;
    if (textures_long_4828c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 216;
    if (textures_long_482900 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 224;
    if (textures_long_482940 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 232;
    if (textures_long_482980 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 240;
    if (textures_long_4829c0 == arg_1)
        return &textures_long_482240[value_1];
    value_1 = 248;
    if (textures_long_482a00 == arg_1)
        return &textures_long_482240[value_1];
    return 0;
}

// Restores the original picture and schedules the entry to be freed.
int64 end_ui_picture_swap(int64 arg_1) {
    int64 result, value_1;
    uint64 *created_item_object;

    if (arg_1) {
        result = (int64)find_ui_swap_entry(arg_1);
        if (result) {
            if (!AT(uint32, result, 48)) {
                if (AT(uint64, result, 32)) {
                    value_1 = result;
                    created_item_object = (uint64 *)get_created_item_object(*(uint64 *)result);
                    result = value_1;
                    if (created_item_object) {
                        if (*created_item_object == AT(uint64, value_1, 32))
                            *created_item_object = AT(uint64, value_1, 24);
                    }
                }
                AT(uint64, result, 32) = 0;
                AT(uint32, result, 48) = textures_int_482230 + 10;
            }
        }
    }
    return result;
}

// Returns the counter of an active swap entry or minus one.
int64 get_ui_swap_count(int64 arg_1) {
    uint32 value_1;
    int64 *ui_swap_entry;

    value_1 = -1;
    if (arg_1) {
        ui_swap_entry = find_ui_swap_entry(arg_1);
        if (ui_swap_entry) {
            if (!*((uint32 *)ui_swap_entry + 12))
                return *((uint32 *)ui_swap_entry + 13);
        }
    }
    return value_1;
}

// Sets the changed flag of a swap entry.
int64 mark_ui_swap_dirty(int64 arg_1) {
    int64 result;

    result = (int64)find_ui_swap_entry(arg_1);
    if (result)
        AT(uint8, result, 56) = 1;
    return result;
}

// Each tick applies interface and sprite swaps and frees ended ones.
void update_picture_swaps_tick(void) {
    int64 i, value_1, value_3, value_5, j, value_6, value_7;
    int value_2, blip;
    bool value_4;
    int64 *pointer_1;
    int64 *created_item_object;
    int64 *created_item_object_2;
    int64 *dictionary_texture_slot;

    ++textures_int_482230;
    for (i = 0; i != 256; i += 8) {
        value_1 = textures_long_482240[i];
        if (!value_1)
            continue;
        pointer_1 = &textures_long_482240[i];
        value_2 = textures_long_482240[i + 6];
        if (value_2) {
            if (textures_int_482230 - value_2 >= 0) {
                remove_created_game_item(textures_long_482240[i + 5]);
                *((uint128 *)pointer_1 + 3) = 0;
                *((uint128 *)pointer_1 + 2) = 0;
                *((uint128 *)pointer_1 + 1) = 0;
                *(uint128 *)pointer_1 = 0;
            }
        } else {
            if (!LOW32(textures_long_482240[i + 5])) {
                if (textures_int_482230 - HIGH32(textures_long_482240[i + 5]) < 0)
                    continue;
                blip = create_blip_for_object(value_1);
                LOW32(textures_long_482240[i + 5]) = blip;
                HIGH32(textures_long_482240[i + 5]) = textures_int_482230 + 60;
                if (!blip)
                    continue;
                value_1 = *pointer_1;
            }
            created_item_object = (int64 *)get_created_item_object(value_1);
            if (created_item_object) {
                created_item_object_2 = created_item_object;
                value_3 = *created_item_object;
                value_4 = textures_long_482240[i + 4] != 0 && *created_item_object == textures_long_482240[i + 4];
                if (!value_4 || LOW8(textures_long_482240[i + 7])) {
                    if (value_4) {
                        value_3 = textures_long_482240[i + 3];
                    } else {
                        if (!(uint8)get_texture_pixel_memory(value_3))
                            continue;
                        textures_long_482240[i + 3] = value_3;
                    }
                    value_5 = (*(int64(**)(int64))((char *)0x8LL + (uint64)&textures_long_482240[i]))(value_3);
                    if (value_5) {
                        textures_long_482240[i + 4] = value_5;
                        LOW8(textures_long_482240[i + 7]) = 0;
                        ++HIGH32(textures_long_482240[i + 6]);
                        *created_item_object_2 = value_5;
                    }
                }
            }
        }
    }
    for (j = 0; j != 1024; j += 32) {
        if (*(uint64 *)((char *)&textures_data_482a40 + j + 24)) {
            dictionary_texture_slot = (int64 *)find_dictionary_texture_slot(*(uint64 *)((char *)&textures_data_482a40 + j),
                                                                            *(uint32 *)((char *)&textures_data_482a40 + j + 8));
            if (dictionary_texture_slot) {
                value_6 = *dictionary_texture_slot;
                value_7 = *(uint64 *)((char *)&textures_data_482a40 + j + 24);
                if (*dictionary_texture_slot != value_7 && (uint64)(value_6 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_6 & 7) == 0) {
                    *(uint64 *)((char *)&textures_data_482a40 + j + 16) = value_6;
                    *dictionary_texture_slot = value_7;
                }
            }
        }
    }
}

// Finds the pointer slot of a named texture in a texture dictionary.
int64 find_dictionary_texture_slot(int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_3, value_7;
    uint64 value_4;
    int value_5, value_6;

    value_6 = arg_2;
    value_5 = 0;
    if (!(uint64)textures_block_4821f0 || !find_texture_dictionary_by_hash(&textures_block_4821f0, arg_1, &value_5))
        return 0;
    memcpy_import();
    value_1 = value_7;
    memcpy_import();
    value_2 = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE)
        return value_2;
    if ((value_1 & 7) != 0)
        return value_2;
    value_3 = value_7;
    value_2 = 0;
    if ((uint64)(value_7 - 0x10000) >= 0x7FFFFFFF0000LL || (value_7 & 7) != 0)
        return value_2;
    memcpy_import();
    if (!(uint16)value_7)
        return 0;
    value_2 = 0;
    value_4 = 0;
    while (1) {
        memcpy_import();
        if ((uint32)value_7 == value_6)
            break;
        ++value_4;
        memcpy_import();
        value_3 += 8;
        value_1 += 4;
        if (value_4 >= (uint16)value_7)
            return value_2;
    }
    return value_3;
}

// Converts a picture's pixels into a game texture's memory and flushes them.
uint64 write_swapped_texture_pixels(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    char texture_pixel_memory;
    uint64 value_1, value_6, value_8, value_28;
    int64 value_2, value_5, value_9, value_11, value_12, value_16, value_17, value_19, value_20, value_21, value_22, value_24, value_25;
    uint32 value_3, value_4, value_10, value_27, value_29;
    int value_7, value_13, value_14, value_15, value_23, value_26;
    bool value_18;
    Vec128 vector_1;
    char *text_1;
    char *text_2;
    char *i;
    uint64 buffer_1[6];

    value_25 = arg_2;
    texture_pixel_memory = get_texture_pixel_memory(arg_1);
    value_1 = 0;
    if (arg_4 > 0x2000 || arg_3 > 0x2000 || arg_4 < 4 || arg_3 < 4 || !arg_2 || !texture_pixel_memory)
        return value_1;
    value_2 = arg_1 + 120;
    memcpy_import();
    value_21 = buffer_1[0];
    value_23 = arg_3;
    value_3 = (arg_3 + 63) & 0xFFFFFFC0;
    value_26 = arg_4;
    value_4 = (arg_4 + 63) & 0xFFFFFFC0;
    value_29 = value_3 * value_4;
    text_1 = 0;
    value_5 = 0;
    value_27 = value_4;
    do {
        value_6 = (uint64)text_1;
        text_1 = (char *)&textures_data_482e40 + value_5;
        value_7 = *(uint32 *)((char *)&textures_data_482e40 + value_5 + 16);
        if (value_7) {
            if (*(uint32 *)((char *)&textures_data_482e40 + value_5 + 8) == value_3 &&
                *(uint32 *)((char *)&textures_data_482e40 + value_5 + 12) == value_4 && (uint32)(textures_int_482230 - value_7) >= 0xB) {
                value_2 = *(uint64 *)text_1 + 70LL;
                memcpy_import();
                value_4 = value_27;
                if (LOW16(buffer_1[0]) == 0x4000)
                    goto LABEL_18;
            }
        }
        if (value_6 | *(uint64 *)((char *)&textures_data_482e40 + value_5))
            text_1 = (char *)value_6;
        value_5 += 24;
    } while (value_5 != 3072);
    if (!text_1)
        return 0;
LABEL_18:
    value_8 = *(uint64 *)text_1;
    if (*(uint64 *)text_1) {
        value_9 = value_29;
        goto LABEL_22;
    }
    value_10 = value_4;
    value_9 = value_29;
    value_11 = ((long (*)())textures_block_482220)(value_29 + 0x2000LL, value_2);
    if (!value_11)
        return 0;
    value_8 = (value_11 + 4095) & 0xFFFFFFFFFFFFF000LL;
    *(uint64 *)text_1 = value_8;
    *((uint32 *)text_1 + 2) = value_3;
    *((uint32 *)text_1 + 3) = value_10;
LABEL_22:
    *((uint32 *)text_1 + 4) = 0;
    memset();
    value_28 = value_8 + 4096;
    value_22 = value_9;
    memset();
    value_12 = (uint32)(value_23 + 3) >> 2;
    value_20 = 16 * value_12;
    value_24 = 0;
    value_19 = ((uint32)value_12 == 0) + ((uint32)(value_23 + 3) >> 2);
    do {
        value_13 = 0;
        value_14 = 0;
        value_15 = 0;
        value_16 = value_25;
        value_17 = 0;
        do {
            memcpy_import();
            ++value_17;
            value_16 += 16;
            value_15 += 256;
            value_14 += 128;
            value_13 += 64;
        } while (value_19 != value_17);
        value_25 += value_20;
        ++value_24;
    } while (value_24 != ((uint32)(value_26 + 3) >> 2 == 0) + ((uint32)(value_26 + 3) >> 2));
    value_18 = ((AT(uint32, value_21, 4) >> 20) & 0x1FF) == 172 || (AT(uint32, value_21, 4) & 0x1FB00000) == 178257920 ||
               ((AT(uint32, value_21, 4) >> 20) & 0x1FF) == 182;
    value_1 = value_8;
    memcpy_import();
    memcpy_import();
    AT(uint32, value_8, 256) = value_28 >> 8;
    AT(uint32, value_8, 260) = (value_28 >> 40) | ((value_18 << 20) + 189792256) | ((value_23 - 1) << 30);
    vector_1 = (Vec128)textures_block_16b6c0;
    vector_1.m128_i32[0] = ((uint32)(value_23 - 1) >> 2) | ((value_26 << 14) - 0x4000);
    mm_storel_ps((double *)(value_1 + 264), mm_or_ps(vector_1, mm_and_ps((Vec128)AT(uint64, value_1, 264), (Vec128)textures_block_16bcd0)));
    AT(uint32, value_8, 276) &= 0xFFF0000F;
    memcpy_import();
    memcpy_import();
    HIGH32(buffer_1[0]) = (value_8 + 4096) >> 32;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    WORD1(buffer_1[0]) = HIGH16(value_29);
    memcpy_import();
    memcpy_import();
    memcpy_import();
    LOW16(buffer_1[0]) = 0x4000;
    memcpy_import();
    text_2 = (char *)(value_8 & 0xFFFFFFFFFFFFFFC0LL);
    if ((value_8 & 0xFFFFFFFFFFFFFFC0LL) < value_28) {
        do {
            mm_clflush(text_2);
            if (long_1fbc98)
                long_1fbc98(text_2, buffer_1);
            text_2 += 64;
        } while ((uint64)text_2 < value_28);
    }
    mm_mfence();
    for (i = (char *)(value_28 & 0xFFFFFFFFFFFFFFC0LL); (uint64)i < value_28 + value_22; i += 64) {
        mm_clflush(i);
        if (long_1fbc98)
            long_1fbc98(i, buffer_1);
    }
    mm_mfence();
    return value_1;
}

// Validates a texture object and returns its pixel address.
int64 get_texture_pixel_memory(int64 arg_1) {
    int64 result, value_1;

    result = 0;
    if ((uint64)(arg_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (arg_1 & 7) == 0) {
        if ((*((uint8(**)(int64, int64)) & textures_block_482220 + 1))(arg_1, 256)) {
            memcpy_import();
            memcpy_import();
            memcpy_import();
            memcpy_import();
            result = 0;
            if ((uint16)value_1 <= 0x2000u) {
                if ((uint16)value_1) {
                    if (value_1 == arg_1 + 96) {
                        result = 0;
                        if ((uint64)(value_1 - 0x10000) < 0x7FFFFFFF0000LL && (value_1 & 7) == 0)
                            return (*((int64(**)(int64, int64)) & textures_block_482220 + 1))(value_1, 32);
                    }
                }
            }
        } else {
            return 0;
        }
    }
    return result;
}

// Marks records using a pointer with the current tick for later freeing.
int64 retire_replaced_texture(int64 arg_1) {
    int64 result, i;

    result = (uint32)(textures_int_482230 == 0) + textures_int_482230;
    for (i = 40; i != 3112; i += 48) {
        if (arg_1 && *(uint64 *)((char *)&textures_data_482e40 + i - 40) == arg_1)
            *(uint32 *)((char *)&textures_data_482e40 + i - 24) = result;
        if (arg_1) {
            if (*(uint64 *)((char *)&textures_data_482e40 + i - 16) == arg_1)
                *(uint32 *)((char *)&textures_data_482e40 + i) = result;
        }
    }
    return result;
}

// Replaces a texture pointer in a dictionary and remembers the original.
char swap_map_sprite_texture(int64 arg_1, int arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3;
    uint64 *dictionary_texture_slot;
    uint32 *pointer_1;

    dictionary_texture_slot = (uint64 *)find_dictionary_texture_slot(arg_1, arg_2);
    pointer_1 = &textures_data_482a60;
    value_1 = 1024;
    while (*((uint64 *)pointer_1 - 4) != arg_1 || *(pointer_1 - 6) != arg_2) {
        if (*(uint64 *)pointer_1 == arg_1 && pointer_1[2] == arg_2) {
            if (!dictionary_texture_slot)
                return 0;
            goto LABEL_12;
        }
        pointer_1 += 16;
        value_1 -= 64;
        if (!value_1) {
            pointer_1 = 0;
            if (!dictionary_texture_slot)
                return 0;
            goto LABEL_12;
        }
    }
    pointer_1 -= 8;
    if (!dictionary_texture_slot)
        return 0;
LABEL_12:
    if (!(uint8)get_texture_pixel_memory(arg_3) ||
        !(*((uint8(**)(uint64 *, int64)) & textures_block_482220 + 1))(dictionary_texture_slot, 8))
        return 0;
    if (!pointer_1) {
        pointer_1 = &textures_data_482a60;
        value_3 = 1024;
        while (*((uint64 *)pointer_1 - 4) || *(pointer_1 - 6)) {
            if (!*(uint64 *)pointer_1 && !pointer_1[2])
                goto LABEL_15;
            pointer_1 += 16;
            value_3 -= 64;
            if (!value_3)
                return 0;
        }
        pointer_1 -= 8;
    }
LABEL_15:
    value_2 = *((uint64 *)pointer_1 + 3);
    if (*dictionary_texture_slot != value_2 || !value_2)
        *((uint64 *)pointer_1 + 2) = *dictionary_texture_slot;
    *(uint64 *)pointer_1 = arg_1;
    pointer_1[2] = arg_2;
    *((uint64 *)pointer_1 + 3) = arg_3;
    *dictionary_texture_slot = arg_3;
    return 1;
}

// Puts the original texture pointer back and clears the record.
uint64 *restore_map_sprite_texture(int64 arg_1, int arg_2) {
    uint64 *pointer_1;
    uint64 *result;

    pointer_1 = &textures_data_482a60;
    result = (uint64 *)0x400LL;
    while (*(pointer_1 - 4) != arg_1 || *((uint32 *)pointer_1 - 6) != arg_2) {
        if (*pointer_1 == arg_1 && *((uint32 *)pointer_1 + 2) == arg_2) {
            if (!pointer_1[3])
                return result;
            goto LABEL_10;
        }
        pointer_1 += 8;
        result -= 8;
        if (!result)
            return result;
    }
    pointer_1 -= 4;
    if (!pointer_1[3])
        return result;
LABEL_10:
    result = (uint64 *)find_dictionary_texture_slot(arg_1, arg_2);
    if (result) {
        if (*result == pointer_1[3])
            *result = pointer_1[2];
    }
    *((uint128 *)pointer_1 + 1) = 0;
    *(uint128 *)pointer_1 = 0;
    return result;
}

// Reads the address and count of a game list after validating it.
bool get_map_sprite_list(int arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    int64 value_1, value_3;
    bool result;
    uint64 value_2;

    if (!*((uint64 *)&textures_block_482210 + 1))
        return 0;
    memcpy_import();
    value_1 = value_3;
    result = 0;
    if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 7) == 0) {
        memcpy_import();
        result = 0;
        if (arg_1) {
            if ((uint16)value_3) {
                value_2 = 0;
                while (1) {
                    memcpy_import();
                    if ((uint32)value_3 == arg_1) {
                        memcpy_import();
                        if ((uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL && (value_3 & 7) == 0)
                            break;
                    }
                    ++value_2;
                    value_1 += 16;
                    if (value_2 >= (uint16)value_3)
                        return 0;
                }
                memcpy_import();
                *pointer_1 = value_3;
                memcpy_import();
                *pointer_2 = value_3;
                return *pointer_1 != 0 && (uint32)value_3 != 0;
            }
        }
    }
    return result;
}

// Searches the game's sprite list for one of two hashes.
bool is_map_sprite_known(uint32 arg_1, int arg_2, int64 arg_3, int arg_4) {
    int64 value_1, value_2, value_4;
    int value_3;
    bool result;

    value_1 = *((uint64 *)&textures_block_482210 + 1);
    if (*((uint64 *)&textures_block_482210 + 1)) {
        memcpy_import();
        value_2 = value_4;
        memcpy_import();
        value_3 = (uint16)value_4;
        if (!arg_1)
            return 0;
    } else {
        value_2 = 0;
        value_3 = 0;
        if (!arg_1)
            return 0;
    }
    result = 0;
    if ((uint32)(value_3 - 2) > 0x1FFE || (uint64)(value_2 - 0x10000) >= 0x7FFFFFFF0000LL || (value_2 & 7) != 0)
        return result;
    if (!(uint8)((long (*)())(*(&textures_block_482220 + 1)))(value_1, 16))
        return 0;
    memcpy_import();
    result = 1;
    if ((uint32)value_4 != arg_1) {
        if ((uint32)value_4 == arg_2)
            memcpy_import();
        memcpy_import();
        memcpy_import();
        return 0;
    }
    return result;
}

// Returns the stored game texture lookup function.
int64 get_texture_lookup_function(void) {
    return long_484710;
}

// Probably: returns the address of a constant table used for pictures.
uint8 **get_first_picture_name_table(void) {
    return &pointer_1bd4d0 + 536735490;
}

// Probably: returns the address of another constant table used for pictures.
uint8 **get_second_picture_name_table(void) {
    return &pointer_1bd4d0 + 536735856;
}

// Searches a small table by name and returns its entry.
void *find_picture_entry_by_name(int64 arg_1) {
    int64 value_1;
    void *pointer_1;

    value_1 = 8;
    pointer_1 = 0;
    while ((uint32)strcmp()) {
        value_1 += 16;
        if (value_1 == 200)
            return pointer_1;
    }
    return *(uint8 **)((char *)&pointer_1bd4d0 + value_1 + 4293962800LL);
}

// Returns a constant table and its count of 1396.
uint8 **get_picture_list_with_count(uint32 *pointer_1) {
    *pointer_1 = 1396;
    return &pointer_1bd4d0 + 536743354;
}

// Binary searches 153 numeric keys and returns the matching entry.
int64 find_picture_by_hash(uint32 arg_1) {
    uint64 value_1, value_2, value_3, value_4;
    uint8 **pointer_1;

    value_1 = 153;
    value_2 = 0;
    pointer_1 = &pointer_1bd4d0 + 536744052;
    do {
        value_3 = value_2;
        value_4 = (value_1 + value_2) >> 1;
        value_2 = value_4 + 1;
        if (*((uint32 *)pointer_1 + value_4) >= arg_1) {
            value_1 = value_4;
            value_2 = value_3;
        }
    } while (value_2 < value_1);
    if (value_2 <= 0x98 && *((uint32 *)pointer_1 + value_2) == arg_1)
        return (int64) * (&pointer_1bd4d0 + value_2 + 536744130);
    else
        return 0;
}

// Binary searches 281 keys and returns the matching entry.
int64 find_picture_by_long_key(void *pointer_1) {
    uint64 value_1, value_2, value_3, value_4;
    uint8 **pointer_2;

    value_1 = 281;
    value_2 = 0;
    pointer_2 = &pointer_1bd4d0 + 536744284;
    do {
        value_3 = value_2;
        value_4 = (value_1 + value_2) >> 1;
        value_2 = value_4 + 1;
        if (pointer_2[value_4] >= pointer_1) {
            value_1 = value_4;
            value_2 = value_3;
        }
    } while (value_2 < value_1);
    if (value_2 <= 0x118 && pointer_2[value_2] == pointer_1)
        return (int64) * (&pointer_1bd4d0 + value_2 + 536744566);
    else
        return 0;
}

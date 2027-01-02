// ============================================================================
//  Flac
//  The dr_flac library (FLAC decoding), plus reading the cover picture of a
//  FLAC file.
//
//  In this file:
//    Files And Pictures                           5
//    Frame Decoding                               10
//    Seeking                                      8
//    Bit Reading                                  7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Files And Pictures
// ============================================================================

// File read callback.
uint64 drflac__on_read_stdio(FILE *stream, void *ptr_, uint64 arg_1) {
    return fread(ptr_, 1u, arg_1, stream);
}

// File seek callback.
int64 drflac__on_seek_stdio(void *pointer_1, int arg_1, int arg_2) {
    if (arg_2 != 1)
        arg_2 = 2 * (arg_2 == 2);
    return fseek(pointer_1, arg_1, arg_2) == 0;
}

// File position callback.
int64 drflac__on_tell_stdio(void *pointer_1, int64 *pointer_2) {
    if (!pointer_1)
        assert_fail("drflac__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 9344, "pFileStdio != ((void *)0)");
    if (!pointer_2)
        assert_fail("drflac__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 9345, "pCursor != ((void *)0)");
    *pointer_2 = ftell(pointer_1);
    return 1;
}

// Seeks the input to a byte position and resets the bit reader.
int64 drflac__seek_to_byte(int64 arg_1, uint64 arg_2) {
    int64 value_2, value_4;
    uint32 value_3;
    uint64 i;
    uint32 (*value_1)(int64, int64, int64);

    value_1 = *(uint32(**)(int64, int64, int64))(arg_1 + 8);
    value_2 = AT(uint64, arg_1, 24);
    if (arg_2 >> 31) {
        value_3 = 0;
        if (!value_1(value_2, 0x7FFFFFFF, 0))
            return value_3;
        for (i = arg_2 - 0x7FFFFFFF;; i -= 0x7FFFFFFFLL) {
            value_1 = *(uint32(**)(int64, int64, int64))(arg_1 + 8);
            value_2 = AT(uint64, arg_1, 24);
            if ((i & 0xFFFFFFFF80000000LL) == 0)
                break;
            if (!value_1(value_2, 0x7FFFFFFF, 1))
                return value_3;
        }
        arg_2 = (uint32)i;
        value_4 = 1;
    } else {
        value_3 = 0;
        arg_2 = (uint32)arg_2;
        value_4 = 0;
    }
    if (value_1(value_2, arg_2, value_4)) {
        value_3 = 1;
        AT(uint64, arg_1, 48) = 0x4000000200LL;
        AT(uint64, arg_1, 4152) = 0;
        AT(uint64, arg_1, 4168) = 0;
        AT(uint32, arg_1, 4176) = 0;
        AT(uint128, arg_1, 32) = 0u;
    }
    return value_3;
}

// Parses a FLAC picture block and copies the image.
void read_flac_picture_block(uint32 *malloc_thunk_2, uint64 arg_1, uint64 *pointer_1) {
    uint64 value_1, value_3;
    int64 value_2, value_4, value_5, value_6, value_10;
    uint32 value_7, value_8;
    int value_9;
    uint8 *pointer_2;
    void *malloc_thunk_3;
    uint64 *pointer_3;
    void *malloc_thunk_4;

    if (arg_1 >= 8) {
        value_1 = swap_bytes32(malloc_thunk_2[1]);
        if (arg_1 - 8 >= value_1) {
            value_2 = (uint32)(value_1 + 4);
            if (value_2 + 8 <= arg_1) {
                value_3 = swap_bytes32(*(uint32 *)((char *)malloc_thunk_2 + value_2 + 4));
                if (arg_1 - value_2 - 8 >= value_3) {
                    value_4 = value_2 + 4;
                    value_5 = (uint32)(value_3 + 4);
                    if (value_4 + value_5 + 20 <= arg_1) {
                        value_6 = value_5 + value_4;
                        value_7 = swap_bytes32(*(uint32 *)((char *)malloc_thunk_2 + value_6 + 16));
                        if (arg_1 - value_6 - 20 >= value_7) {
                            value_8 = swap_bytes32(*malloc_thunk_2);
                            value_9 = 0;
                            if (value_7 >= 9) {
                                pointer_2 = (uint8 *)malloc_thunk_2 + value_6 + 20;
                                if ((!(*(uint16 *)pointer_2 ^ 0xD8FF | pointer_2[2] ^ 0xFF) ||
                                     *(uint64 *)pointer_2 == 0xA1A0A0D474E5089LL) &&
                                    (uint64)value_7 <= pointer_1[2]) {
                                    value_10 = *pointer_1;
                                    if (value_8 == 3 || !value_10) {
                                        malloc_thunk_3 = (void *)malloc_thunk(value_7);
                                        if (malloc_thunk_3) {
                                            LOW8(value_9) = value_8 == 3;
                                            pointer_3 = pointer_1;
                                            malloc_thunk_4 = malloc_thunk_3;
                                            memcpy(malloc_thunk_3, pointer_2, value_7);
                                            free_thunk(value_10);
                                            *pointer_3 = malloc_thunk_4;
                                            pointer_3[1] = value_7;
                                            *((uint32 *)pointer_3 + 6) = value_9;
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

// ============================================================================
//  Frame Decoding
// ============================================================================

// Decodes all subframes of a frame and checks its CRC. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 drflac__decode_flac_frame(int64 arg_1) {
    int64 value_1, value_2, value_4, value_8, value_10, value_12;
    uint32 value_3, value_15, value_26;
    uint16 value_5, value_17;
    char value_6, value_16;
    int value_13, value_14, i;
    uint64 value_18, value_27;
    int16 value_19, value_20, value_21, value_22, value_23, value_24, value_25;
    int64 (*value_7)(int64, uint64, double);
    int64 (*value_9)(uint64, int64, uint64, double);
    void (*value_11)(int64, uint64);
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    AT(uint32, arg_1, 96) = 0;
    AT(uint128, arg_1, 104) = 0u;
    AT(uint128, arg_1, 120) = 0u;
    AT(uint128, arg_1, 136) = 0u;
    AT(uint128, arg_1, 152) = 0u;
    AT(uint128, arg_1, 168) = 0u;
    AT(uint128, arg_1, 184) = 0u;
    AT(uint128, arg_1, 200) = 0u;
    AT(uint128, arg_1, 216) = 0u;
    value_2 = AT(char, arg_1, 90);
    if (value_2 >= 11)
        assert_fail("drflac__get_channel_count_from_channel_assignment", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5770,
                    "channelAssignment <= 10");
    value_3 = -1;
    value_4 = data_3483a9a[value_2];
    if ((uint8)value_4 != AT(uint8, arg_1, 52))
        return value_3;
    value_5 = AT(uint16, arg_1, 88);
    if (value_5 > AT(uint16, arg_1, 288)) {
        value_6 = (AT(uint8, arg_1, 53) == 32) | 2;
        value_7 = *(int64(**)(int64, uint64, double))(arg_1 + 24);
        if (value_7) {
            value_8 = value_7(value_4 * (((value_5 << value_6) + 63) & 0xFFFFFFC0) + 64, AT(uint64, arg_1, 16), 0.0);
            if (!value_8)
                return (uint32)-4;
        } else {
            value_9 = *(int64(**)(uint64, int64, uint64, double))(arg_1 + 32);
            if (!value_9)
                return (uint32)-4;
            value_8 = value_9(0, value_4 * (((value_5 << value_6) + 63) & 0xFFFFFFC0) + 64, AT(uint64, arg_1, 16), 0.0);
            if (!value_8)
                return (uint32)-4;
        }
        value_10 = AT(uint64, arg_1, 280);
        if (value_10) {
            value_11 = *(void (**)(int64, uint64))(arg_1 + 40);
            if (value_11) {
                value_12 = value_8;
                value_11(value_10, AT(uint64, arg_1, 16));
                value_8 = value_12;
            }
        }
        AT(uint64, arg_1, 280) = value_8;
        AT(uint16, arg_1, 288) = value_5;
        AT(uint64, arg_1, 272) = (value_8 + 63) & 0xFFFFFFFFFFFFFFC0LL;
    }
    value_13 = 1;
    if ((uint8)value_4 >= 2u)
        value_13 = value_4;
    if (AT(uint8, arg_1, 53) != 32) {
        for (i = 0; i != value_13; ++i) {
            if (!(uint32)drflac__decode_subframe(arg_1 + 320, arg_1 + 72, i,
                                                 AT(uint64, arg_1, 272) + 4LL * i * (uint32)AT(uint16, arg_1, 88), 0))
                return value_3;
        }
    LABEL_23:
        value_15 = AT(uint32, arg_1, 372);
        if ((-value_15 & 7) != 0) {
            if (!(uint32)drflac__read_uint8((void *)(arg_1 + 320), -AT(uint32, arg_1, 372) & 7, (int64)buffer_1 + 1))
                return (uint32)-53;
            value_15 = AT(uint32, arg_1, 372);
        }
        value_16 = 64 - value_15;
        if (((64 - (uint8)value_15) & 7) != 0)
            assert_fail("drflac__flush_crc16", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2214,
                        "(((sizeof((bs)->cache)*8) - (bs)->consumedBits) & 7) == 0");
        if (value_15 == 64) {
            value_17 = AT(uint16, arg_1, 4480);
            value_18 = AT(uint64, arg_1, 4488);
            switch (AT(uint32, arg_1, 4496)) {
            case 0:
                value_19 = flac_data_3483ab0[HIGH8(value_18) ^ HIGH8(value_17)];
                value_20 = flac_data_3483ab0[(uint8)(HIGH8(value_19) ^ value_17 ^ BYTE6(value_18))];
                value_21 = flac_data_3483ab0[(uint8)(HIGH8(value_20) ^ value_19 ^ BYTE5(value_18))];
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_21) ^ value_20 ^ BYTE4(value_18))];
                value_23 = flac_data_3483ab0[BYTE3(value_18) ^ (uint8)(HIGH8(value_22) ^ value_21)];
                value_24 = flac_data_3483ab0[(uint8)(BYTE2(value_18) ^ HIGH8(value_23) ^ value_22)];
                value_25 = flac_data_3483ab0[(uint8)(HIGH8(value_24) ^ BYTE1(value_18) ^ value_23)];
                value_17 = flac_data_3483ab0[(uint8)(value_18 ^ ((uint16)(value_25 ^ (value_24 << 8)) >> 8))] ^ (value_25 << 8);
                AT(uint16, arg_1, 4480) = value_17;
                goto LABEL_49;
            case 1:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE6(value_18))] ^ (value_17 << 8);
                goto LABEL_42;
            case 2:
            LABEL_42:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE5(value_18))] ^ (value_17 << 8);
                goto LABEL_43;
            case 3:
            LABEL_43:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE4(value_18))] ^ (value_17 << 8);
                goto LABEL_44;
            case 4:
            LABEL_44:
                value_17 = flac_data_3483ab0[BYTE3(value_18) ^ HIGH8(value_17)] ^ (value_17 << 8);
                goto LABEL_45;
            case 5:
            LABEL_45:
                value_17 = flac_data_3483ab0[(uint8)(BYTE2(value_18) ^ HIGH8(value_17))] ^ (value_17 << 8);
                goto LABEL_46;
            case 6:
            LABEL_46:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE1(value_18))] ^ (value_17 << 8);
                goto LABEL_47;
            case 7:
            LABEL_47:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ value_18)] ^ (value_17 << 8);
                break;
            default:
                break;
            }
            AT(uint16, arg_1, 4480) = value_17;
            AT(uint32, arg_1, 4496) = 0;
        } else {
            value_17 = AT(uint16, arg_1, 4480);
            value_26 = value_15 >> 3;
            value_27 = AT(uint64, arg_1, 4488) >> value_16;
            switch (value_26 + ~AT(uint32, arg_1, 4496)) {
            case 0u:
                goto LABEL_39;
            case 1u:
                goto LABEL_38;
            case 2u:
                goto LABEL_37;
            case 3u:
                goto LABEL_36;
            case 4u:
                goto LABEL_35;
            case 5u:
                goto LABEL_34;
            case 6u:
                goto LABEL_33;
            case 7u:
                value_17 = flac_data_3483ab0[HIGH8(value_27) ^ HIGH8(value_17)] ^ (value_17 << 8);
            LABEL_33:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE6(value_27))] ^ (value_17 << 8);
            LABEL_34:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE5(value_27))] ^ (value_17 << 8);
            LABEL_35:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE4(value_27))] ^ (value_17 << 8);
            LABEL_36:
                value_17 = flac_data_3483ab0[BYTE3(value_27) ^ HIGH8(value_17)] ^ (value_17 << 8);
            LABEL_37:
                value_17 = flac_data_3483ab0[(uint8)(BYTE2(value_27) ^ HIGH8(value_17))] ^ (value_17 << 8);
            LABEL_38:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE1(value_27))] ^ (value_17 << 8);
            LABEL_39:
                value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ value_27)] ^ (value_17 << 8);
                break;
            default:
                break;
            }
            AT(uint16, arg_1, 4480) = value_17;
            AT(uint32, arg_1, 4496) = value_26;
        }
    LABEL_49:
        if ((uint32)drflac__read_uint16((void *)(arg_1 + 320), 16, (int64)buffer_1 + 2)) {
            value_3 = -100;
            if (value_17 == HIGH16(buffer_1[0])) {
                value_3 = 0;
                AT(uint32, arg_1, 96) = AT(uint16, arg_1, 88);
            }
            return value_3;
        }
        return (uint32)-53;
    }
    value_14 = 0;
    while ((uint32)drflac__decode_subframe(arg_1 + 320, arg_1 + 72, value_14, 0,
                                           AT(uint64, arg_1, 272) + 8LL * value_14 * (uint32)AT(uint16, arg_1, 88))) {
        if (value_13 == ++value_14)
            goto LABEL_23;
    }
    return value_3;
}

// Finds and parses the next frame header.
int64 drflac__read_next_flac_frame_header(int64 arg_1, int arg_2, int64 arg_3) {
    char value_1, value_2, value_4, value_5, value_9, value_17, value_23, value_26, value_32, value_35, value_41, value_51, value_58,
        value_66;
    char value_67;
    uint8 value_3, value_6, value_7, value_10, value_47, value_59, value_61, value_62, value_63, value_64, value_65;
    int utf8_coded_number, value_12, value_13, value_15, value_19, value_28, value_37, value_50, value_60;
    int64 value_8, value_11, value_22, value_24, value_31, value_33, value_40, value_42, value_45, value_49, value_55, value_56, value_57;
    int16 value_14;
    uint32 value_16, value_25, value_34, value_48;
    uint64 value_18, value_20, value_21, value_27, value_29, value_30, value_36, value_38, value_39, value_43, value_44, value_46, value_52,
        value_53;
    uint64 value_54;
    uint8 *pointer_1;
    int16 *pointer_2;
    uint8 buffer_1[41];

    value_66 = 0;
    value_67 = 0;
    value_62 = 0;
    value_63 = 0;
    value_64 = 0;
    value_65 = 0;
    if ((uint32)drflac__seek_bits(arg_1, -AT(uint32, arg_1, 52) & 7)) {
        value_60 = arg_2;
        value_56 = arg_3;
        pointer_2 = (int16 *)(arg_3 + 16);
        pointer_1 = (uint8 *)(arg_3 + 20);
        while (1) {
            AT(uint16, arg_1, 4160) = 0;
            AT(uint32, arg_1, 4176) = AT(uint32, arg_1, 52) >> 3;
            if (!(uint32)drflac__read_uint8((void *)arg_1, 8, &value_55))
                return 0;
            while ((uint8)value_55 != 0xFF) {
            LABEL_5:
                AT(uint16, arg_1, 4160) = 0;
                AT(uint32, arg_1, 4176) = AT(uint32, arg_1, 52) >> 3;
                if (!(uint32)drflac__read_uint8((void *)arg_1, 8, &value_55))
                    return 0;
            }
            while (1) {
                if (!(uint32)drflac__read_uint8((void *)arg_1, 6, &value_58))
                    return 0;
                value_1 = value_58;
                if (value_58 == 62)
                    break;
                if (!(uint32)drflac__read_uint8((void *)arg_1, 2, &value_59))
                    return 0;
                if ((value_59 | (uint8)(4 * value_1)) != -1)
                    goto LABEL_5;
                AT(uint32, arg_1, 4176) = AT(uint32, arg_1, 52) >> 3;
                AT(uint16, arg_1, 4160) = 514;
            }
            if (!(uint32)drflac__read_uint8((void *)arg_1, 1, &value_66))
                return 0;
            if (value_66 != 1) {
                value_2 = flac_data_3483d20[(value_66 & 1) == 0];
                if (!(uint32)drflac__read_uint8((void *)arg_1, 1, &value_67))
                    return 0;
                value_51 = value_67;
                value_3 = flac_data_3483d20[((uint8)(value_2 ^ 0x9C) >> 7) ^ value_67 & 1] ^ (2 * (value_2 ^ 0x9C));
                if (!(uint32)drflac__read_uint8((void *)arg_1, 4, &value_62))
                    return 0;
                if (value_62) {
                    value_50 = value_62;
                    value_4 = flac_data_3483d20[(value_3 >> 4) ^ value_62 & 0xF];
                    if (!(uint32)drflac__read_uint8((void *)arg_1, 4, &value_63))
                        return 0;
                    value_49 = value_63;
                    value_5 = flac_data_3483d20[((uint8)(value_4 ^ (16 * value_3)) >> 4) ^ value_63 & 0xF];
                    if (!(uint32)drflac__read_uint8((void *)arg_1, 4, &value_64))
                        return 0;
                    value_61 = value_64;
                    if (value_64 <= 0xAu) {
                        value_6 = flac_data_3483d20[value_61 ^ ((uint8)(value_5 ^ (16 * value_4)) >> 4)] ^ (16 * value_5);
                        if (!(uint32)drflac__read_uint8((void *)arg_1, 3, &value_65))
                            return 0;
                        if (value_65 != 3) {
                            value_57 = value_65;
                            value_7 = flac_data_3483d20[(value_6 >> 5) ^ value_65 & 7] ^ (8 * value_6);
                            if (!(uint32)drflac__read_uint8((void *)arg_1, 1, &value_66))
                                return 0;
                            if (value_66 != 1)
                                break;
                        }
                    }
                }
            }
        LABEL_90:
            buffer_1[0] = -50;
            value_66 = 0;
            value_67 = 0;
            value_62 = 0;
            value_63 = 0;
            value_64 = 0;
            value_65 = 0;
            value_48 = 0;
            if (!(uint32)drflac__seek_bits(arg_1, -AT(uint32, arg_1, 52) & 7))
                return value_48;
        }
        buffer_1[0] = flac_data_3483d20[(value_7 >> 7) ^ value_66 & 1] ^ (2 * value_7);
        if (value_51 == 1) {
            utf8_coded_number = drflac__read_utf8_coded_number(arg_1, &value_55, buffer_1);
            if (utf8_coded_number)
                goto LABEL_29;
            value_8 = value_56;
            AT(uint32, value_56, 8) = 0;
            *(uint64 *)value_8 = value_55;
        } else {
            value_55 = 0;
            utf8_coded_number = drflac__read_utf8_coded_number(arg_1, &value_55, buffer_1);
            if (utf8_coded_number) {
            LABEL_29:
                if (utf8_coded_number == -53)
                    return 0;
                goto LABEL_90;
            }
            value_8 = value_56;
            AT(uint32, value_56, 8) = value_55;
            *(uint64 *)value_8 = 0;
        }
        value_9 = value_50;
        value_10 = value_60;
        value_11 = value_57;
        LOW16(value_12) = 192;
        if (value_50 != 1) {
            if ((uint8)value_50 <= 5u) {
                value_13 = 144;
            LABEL_43:
                value_12 = value_13 << value_9;
                goto LABEL_44;
            }
            if (value_50 == 7) {
                if (!(uint32)drflac__read_uint16((void *)arg_1, 16, pointer_2))
                    return 0;
                value_11 = value_57;
                value_14 = *pointer_2;
                buffer_1[0] = flac_data_3483d20[(uint8)(*pointer_2 ^ flac_data_3483d20[buffer_1[0] ^ HIGH8(*pointer_2)])];
                if (value_14 == -1)
                    return 0;
                LOW16(value_12) = value_14 + 1;
            } else {
                if (value_50 != 6) {
                    value_9 = value_50 - 8;
                    value_13 = 256;
                    goto LABEL_43;
                }
                if (!(uint32)drflac__read_uint16((void *)arg_1, 8, pointer_2))
                    return 0;
                value_11 = value_57;
                value_12 = *(uint32 *)pointer_2 + 1;
                buffer_1[0] = flac_data_3483d20[(uint8)(*(uint32 *)pointer_2 ^ buffer_1[0])];
            }
        }
    LABEL_44:
        *pointer_2 = value_12;
        if ((uint8)value_49 > 0xBu) {
            if (value_49 == 14) {
                value_34 = AT(uint32, arg_1, 52);
                if (value_34 == 64) {
                    if (!(uint32)drflac__reload_cache(arg_1))
                        return 0;
                    value_34 = AT(uint32, arg_1, 52);
                    value_11 = value_57;
                }
                value_35 = value_34;
                value_36 = 64LL - value_34;
                if (value_36 >= 0x10) {
                    value_8 = value_56;
                    value_10 = value_60;
                    value_44 = AT(uint64, arg_1, 4152);
                    value_42 = value_44 << 16;
                    value_38 = HIGH16(value_44);
                    AT(uint32, value_56, 12) = value_38;
                    AT(uint32, arg_1, 52) += 16;
                } else {
                    if (value_34 == 64)
                    LABEL_95:
                        assert_fail("drflac__read_uint32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2399, "bitCountHi > 0");
                    value_54 = AT(uint64, arg_1, 4152) & ~(0xFFFFFFFFFFFFFFFFLL >> value_36);
                    if (!(uint32)drflac__reload_cache(arg_1))
                        return 0;
                    value_37 = 16 - value_36;
                    value_38 = (uint32)(16 - value_36);
                    if (64 - (uint64)AT(uint32, arg_1, 52) < value_38)
                        return 0;
                    value_39 = value_54 >> value_35;
                    value_40 = AT(uint64, arg_1, 4152);
                    value_41 = 16 - value_36;
                    value_8 = value_56;
                    value_10 = value_60;
                    LOW32(value_38) =
                        ((uint32)value_39 << value_37) | ((value_40 & ~(0xFFFFFFFFFFFFFFFFLL >> value_38)) >> -(char)value_38);
                    AT(uint32, value_56, 12) = value_38;
                    AT(uint32, arg_1, 52) += value_37;
                    value_42 = value_40 << value_41;
                    value_11 = value_57;
                }
                AT(uint64, arg_1, 4152) = value_42;
                value_45 = (uint8)(value_38 ^ flac_data_3483d20[buffer_1[0] ^ BYTE1(value_38)]);
                value_15 = 10 * value_38;
            } else {
                if ((uint32)value_49 == 13) {
                    value_25 = AT(uint32, arg_1, 52);
                    if (value_25 == 64) {
                        if (!(uint32)drflac__reload_cache(arg_1))
                            return 0;
                        value_25 = AT(uint32, arg_1, 52);
                        value_11 = value_57;
                    }
                    value_26 = value_25;
                    value_27 = 64LL - value_25;
                    if (value_27 >= 0x10) {
                        value_8 = value_56;
                        value_10 = value_60;
                        value_43 = AT(uint64, arg_1, 4152);
                        value_33 = value_43 << 16;
                        value_29 = HIGH16(value_43);
                        AT(uint32, value_56, 12) = value_29;
                        AT(uint32, arg_1, 52) += 16;
                    } else {
                        if (value_25 == 64)
                            goto LABEL_95;
                        value_53 = AT(uint64, arg_1, 4152) & ~(0xFFFFFFFFFFFFFFFFLL >> value_27);
                        if (!(uint32)drflac__reload_cache(arg_1))
                            return 0;
                        value_28 = 16 - value_27;
                        value_29 = (uint32)(16 - value_27);
                        if (64 - (uint64)AT(uint32, arg_1, 52) < value_29)
                            return 0;
                        value_30 = value_53 >> value_26;
                        value_31 = AT(uint64, arg_1, 4152);
                        value_32 = 16 - value_27;
                        value_8 = value_56;
                        value_10 = value_60;
                        LOW32(value_29) =
                            ((uint32)value_30 << value_28) | ((value_31 & ~(0xFFFFFFFFFFFFFFFFLL >> value_29)) >> -(char)value_29);
                        AT(uint32, value_56, 12) = value_29;
                        AT(uint32, arg_1, 52) += value_28;
                        value_33 = value_31 << value_32;
                        value_11 = value_57;
                    }
                    AT(uint64, arg_1, 4152) = value_33;
                    buffer_1[0] = flac_data_3483d20[(uint8)(flac_data_3483d20[buffer_1[0] ^ BYTE1(value_29)] ^ value_29)];
                LABEL_81:
                    value_47 = flac_data_aee7a8[value_11];
                    AT(uint8, value_8, 18) = value_61;
                    if (!value_11)
                        value_47 = value_10;
                    AT(uint8, value_8, 19) = value_47;
                    if (value_10) {
                        if (value_10 > 0x1Fu) {
                            if (value_47 != 32)
                                return 0;
                        } else if (value_47 == 32) {
                            return 0;
                        }
                    }
                    if (!(uint32)drflac__read_uint8((void *)arg_1, 8, pointer_1))
                        return 0;
                    if (*pointer_1 == buffer_1[0])
                        return 1;
                    goto LABEL_90;
                }
                if ((uint32)value_49 != 12)
                    goto LABEL_90;
                value_16 = AT(uint32, arg_1, 52);
                if (value_16 == 64) {
                    if (!(uint32)drflac__reload_cache(arg_1))
                        return 0;
                    value_16 = AT(uint32, arg_1, 52);
                    value_11 = value_57;
                }
                value_17 = value_16;
                value_18 = 64LL - value_16;
                if (value_18 >= 8) {
                    value_8 = value_56;
                    value_10 = value_60;
                    value_46 = AT(uint64, arg_1, 4152);
                    value_24 = value_46 << 8;
                    value_20 = HIGH8(value_46);
                    AT(uint32, value_56, 12) = value_20;
                    AT(uint32, arg_1, 52) += 8;
                } else {
                    if (value_16 == 64)
                        goto LABEL_95;
                    value_52 = AT(uint64, arg_1, 4152) & ~(0xFFFFFFFFFFFFFFFFLL >> value_18);
                    if (!(uint32)drflac__reload_cache(arg_1))
                        return 0;
                    value_19 = 8 - value_18;
                    value_20 = (uint32)(8 - value_18);
                    if (64 - (uint64)AT(uint32, arg_1, 52) < value_20)
                        return 0;
                    value_21 = value_52 >> value_17;
                    value_22 = AT(uint64, arg_1, 4152);
                    value_23 = 8 - value_18;
                    value_8 = value_56;
                    value_10 = value_60;
                    LOW32(value_20) =
                        ((uint32)value_21 << value_19) | ((value_22 & ~(0xFFFFFFFFFFFFFFFFLL >> value_20)) >> -(char)value_20);
                    AT(uint32, value_56, 12) = value_20;
                    AT(uint32, arg_1, 52) += value_19;
                    value_24 = value_22 << value_23;
                    value_11 = value_57;
                }
                AT(uint64, arg_1, 4152) = value_24;
                LOW8(value_45) = value_20 ^ buffer_1[0];
                value_15 = 1000 * value_20;
                value_45 = (uint8)value_45;
            }
            buffer_1[0] = flac_data_3483d20[value_45];
        } else {
            value_15 = flac_data_3483cf0[value_49];
        }
        AT(uint32, value_8, 12) = value_15;
        goto LABEL_81;
    }
    return 0;
}

// Decodes one subframe by its type.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/flac.s.
int64 drflac__decode_subframe(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1, result, value_11;
    int subframe_header, value_2, drflac_decode_samples_constant;
    char value_3;
    uint32 value_4, value_5, value_7, value_8;
    bool value_6, value_10;
    uint16 value_9;

    if (!(arg_5 | arg_4))
        assert_fail("drflac__decode_subframe", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5593,
                    "pDecodedSamplesOutS32 != ((void *)0) || pDecodedSamplesOutS64 != ((void *)0)");
    if (arg_4 && arg_5)
        assert_fail("drflac__decode_subframe", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5594,
                    "pDecodedSamplesOutS32 == ((void *)0) || pDecodedSamplesOutS64 == ((void *)0)");
    value_1 = arg_2 + 16LL * arg_3 + 32;
    subframe_header = drflac__read_subframe_header((void *)arg_1, value_1);
    result = 0;
    if (!subframe_header)
        return result;
    value_2 = AT(uint8, arg_2, 19);
    value_3 = AT(uint8, arg_2, 18);
    if (value_3 != 8) {
        if (value_3 != 10 || arg_3 != 1)
            goto LABEL_7;
    LABEL_9:
        value_4 = value_2 + 1;
        goto LABEL_10;
    }
    if (arg_3 == 1)
        goto LABEL_9;
LABEL_7:
    value_4 = (value_3 == 9 && arg_3 == 0) + value_2;
LABEL_10:
    value_5 = AT(uint8, value_1, 1);
    value_6 = value_4 <= value_5;
    value_7 = value_4 - value_5;
    if (value_6)
        return result;
    if (arg_4) {
        if (value_7 > 0x20)
            return result;
    } else if (value_7 > 0x21) {
        return result;
    }
    value_8 = AT(uint16, arg_2, 16);
    value_9 = AT(uint8, value_1, 2);
    if ((uint16)value_8 >= value_9) {
        switch (*(uint8 *)value_1) {
        case 0:
            drflac_decode_samples_constant = drflac__decode_samples__constant(arg_1, value_8, value_7, arg_4, arg_5);
            goto LABEL_21;
        case 1:
            drflac_decode_samples_constant = drflac__decode_samples__verbatim(arg_1, value_8, value_7, arg_4, arg_5);
            goto LABEL_21;
        case 8:
            drflac_decode_samples_constant = drflac__decode_samples__fixed(arg_1, value_8, value_7, (uint8)value_9, arg_4, arg_5);
            goto LABEL_21;
        case 0x20:
            drflac_decode_samples_constant = drflac__decode_samples(arg_1, value_8, value_7, (uint8)value_9, arg_4, arg_5);
        LABEL_21:
            value_10 = drflac_decode_samples_constant == 0;
            result = 0;
            if (!value_10) {
                value_11 = arg_5;
                if (arg_4)
                    value_11 = arg_4;
                AT(uint64, value_1, 8) = value_11;
                result = 1;
            }
            break;
        default:
            return result;
        }
    }
    return result;
}
#endif

// Reads a subframe's type and wasted bits. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 drflac__read_subframe_header(void *pointer_1, int64 arg_1) {
    int64 value_1, result, value_20;
    char byte_result, value_3, value_8;
    uint8 value_2, value_10;
    int value_4, value_5, value_7, value_11, value_13, value_15, value_16, value_18;
    uint64 value_6, value_12, value_14, value_17, value_19;
    uint32 value_9;
    char buffer_1[25];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH8(value_1);
    byte_result = drflac__read_uint8(pointer_1, 8, buffer_1);
    value_2 = buffer_1[0];
    value_3 = byte_result & (buffer_1[0] >= 0);
    result = 0;
    if (value_3 == 1) {
        AT(uint8, arg_1, 2) = 0;
        value_4 = value_2 >> 1;
        if (value_4 == 1) {
            *(uint8 *)arg_1 = 1;
        } else if (value_4) {
            if (value_2 >= 0x40u) {
                *(uint8 *)arg_1 = 32;
                AT(uint8, arg_1, 2) = (value_4 & 0x1F) + 1;
            } else {
                if ((value_2 & 0x10) == 0) {
                    *(uint8 *)arg_1 = -1;
                    return result;
                }
                value_10 = value_4 & 7;
                *(uint8 *)arg_1 = 8;
                AT(uint8, arg_1, 2) = value_10;
                if (value_10 >= 5u) {
                    *(uint8 *)arg_1 = -1;
                    AT(uint8, arg_1, 2) = 0;
                    return result;
                }
            }
        } else {
            *(uint8 *)arg_1 = 0;
        }
        result = 1;
        AT(uint8, arg_1, 1) = 0;
        if ((value_2 & 1) == 0)
            return result;
        value_5 = 0;
        while (1) {
            value_6 = *((uint64 *)pointer_1 + 519);
            if (value_6)
                break;
            value_5 = value_5 - *((uint32 *)pointer_1 + 13) + 64;
            if (!(uint32)drflac__reload_cache(pointer_1))
                return 0;
        }
        if (value_6 == 1) {
            value_7 = value_5 - *((uint32 *)pointer_1 + 13);
            if ((uint32)drflac__reload_cache(pointer_1)) {
                value_8 = value_7 + 63;
                result = 1;
            LABEL_34:
                AT(uint8, arg_1, 1) = value_8 + 1;
                return result;
            }
        } else {
            if (value_6 >> 60) {
                value_9 = flac_data_3483cb0[value_6 >> 60];
            } else {
                value_11 = 0;
                value_12 = value_6 << 32;
                if (HIGH32(value_6))
                    value_12 = *((uint64 *)pointer_1 + 519);
                LOW8(value_11) = HIGH32(value_6) == 0;
                value_13 = 32 * value_11;
                value_14 = value_12 << 16;
                value_15 = value_13 + 16;
                if (HIGH16(value_12)) {
                    value_14 = value_12;
                    value_15 = value_13;
                }
                value_16 = value_15 + 8;
                value_17 = value_14 << 8;
                if (HIGH8(value_14)) {
                    value_17 = value_14;
                    value_16 = value_15;
                }
                value_18 = value_16 + 4;
                value_19 = 16 * value_17;
                if (value_17 >> 60) {
                    value_19 = value_17;
                    value_18 = value_16;
                }
                value_9 = flac_data_3483cb0[value_19 >> 60] + value_18;
            }
            value_20 = *((uint32 *)pointer_1 + 13);
            result = 1;
            if (64 - value_20 >= (uint64)value_9) {
                value_8 = value_5 + value_9 - 1;
                *((uint32 *)pointer_1 + 13) = value_9 + value_20;
                *((uint64 *)pointer_1 + 519) = value_6 << value_9;
                goto LABEL_34;
            }
        }
        return 0;
    }
    return result;
}

// Fills a constant subframe.
int64 drflac__decode_samples__constant(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4, int64 arg_5) {
    int value_1;
    int64 i, value_2, result, value_3, value_4, value_5, value_6, value_7, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint32 buffer_1[7];

    if (!(arg_5 | arg_4))
        assert_fail("drflac__decode_samples__constant", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5185,
                    "pDecodedSamplesS32 != ((void *)0) || pDecodedSamplesS64 != ((void *)0)");
    if (arg_4 && arg_5)
        assert_fail("drflac__decode_samples__constant", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5186,
                    "pDecodedSamplesS32 == ((void *)0) || pDecodedSamplesS64 == ((void *)0)");
    if (arg_4) {
        if ((uint32)drflac__read_int32((void *)arg_1, arg_3, buffer_1)) {
            if (!arg_2)
                return 1;
            value_1 = buffer_1[0];
            if (arg_2 < 4) {
                for (i = 0; i != arg_2; *(uint32 *)(arg_4 + 4 * i++) = value_1)
                LABEL_29:;
                    return 1;
            }
            LOW32(wide_1) = buffer_1[0];
            if (arg_2 >= 0x20) {
                LOW32(wide_2) = buffer_1[0];
                DWORD1(wide_2) = buffer_1[0];
                DWORD2(wide_2) = buffer_1[0];
                HIGH32(wide_2) = buffer_1[0];
                LOW32(wide_3) = buffer_1[0];
                DWORD1(wide_3) = buffer_1[0];
                DWORD2(wide_3) = buffer_1[0];
                HIGH32(wide_3) = buffer_1[0];
                value_4 = 0;
                i = (uint16)arg_2 & 0xFFE0;
                do {
                    AT(uint128, arg_4, value_4) = wide_2;
                    *(uint128 *)(arg_4 + value_4 + 16) = wide_3;
                    *(uint128 *)(arg_4 + value_4 + 32) = wide_2;
                    *(uint128 *)(arg_4 + value_4 + 48) = wide_3;
                    *(uint128 *)(arg_4 + value_4 + 64) = wide_2;
                    *(uint128 *)(arg_4 + value_4 + 80) = wide_3;
                    *(uint128 *)(arg_4 + value_4 + 96) = wide_2;
                    *(uint128 *)(arg_4 + value_4 + 112) = wide_3;
                    value_4 += 128;
                } while ((uint64)(arg_2 >> 5) << 7 != value_4);
                if ((uint32)i == arg_2)
                    return 1;
                if ((arg_2 & 0x1C) == 0)
                    goto LABEL_29;
            } else {
                i = 0;
            }
            value_5 = i;
            DWORD1(wide_1) = value_1;
            DWORD2(wide_1) = value_1;
            HIGH32(wide_1) = value_1;
            i = (uint16)arg_2 & 0xFFFC;
            do {
                *(uint128 *)(arg_4 + 4 * value_5) = wide_1;
                value_5 += 4;
            } while (i != value_5);
            if ((uint32)i == arg_2)
                return 1;
            goto LABEL_29;
        }
        return 0;
    }
    if (!arg_3)
        assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2474, "bitCount > 0");
    if (arg_3 >= 0x41)
        assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2475, "bitCount <= 64");
    if (!(uint32)drflac__read_uint64((void *)arg_1, arg_3, &value_8))
        return 0;
    value_2 = value_8;
    if (arg_3 != 64)
        value_2 = (-(int64)_bittest64(&value_2, arg_3 - 1) << arg_3) | value_8;
    result = 1;
    if (arg_2) {
        if (arg_2 < 4) {
            value_3 = 0;
            goto LABEL_38;
        }
        if (arg_2 >= 0x10) {
            *(uint64 *)&wide_4 = value_2;
            *((uint64 *)&wide_4 + 1) = value_2;
            *(uint64 *)&wide_5 = value_2;
            *((uint64 *)&wide_5 + 1) = value_2;
            value_6 = 0;
            value_3 = (uint16)arg_2 & 0xFFF0;
            do {
                AT(uint128, arg_5, value_6) = wide_4;
                *(uint128 *)(arg_5 + value_6 + 16) = wide_5;
                *(uint128 *)(arg_5 + value_6 + 32) = wide_4;
                *(uint128 *)(arg_5 + value_6 + 48) = wide_5;
                *(uint128 *)(arg_5 + value_6 + 64) = wide_4;
                *(uint128 *)(arg_5 + value_6 + 80) = wide_5;
                *(uint128 *)(arg_5 + value_6 + 96) = wide_4;
                *(uint128 *)(arg_5 + value_6 + 112) = wide_5;
                value_6 += 128;
            } while ((uint64)(arg_2 >> 4) << 7 != value_6);
            if ((uint32)value_3 == arg_2)
                return result;
            if ((arg_2 & 0xC) == 0) {
                do
                LABEL_38:
                    *(uint64 *)(arg_5 + 8 * value_3++) = value_2;
                while (arg_2 != value_3);
                return result;
            }
        } else {
            value_3 = 0;
        }
        value_7 = value_3;
        *(uint64 *)&wide_6 = value_2;
        *((uint64 *)&wide_6 + 1) = value_2;
        *(uint64 *)&wide_7 = value_2;
        *((uint64 *)&wide_7 + 1) = value_2;
        value_3 = (uint16)arg_2 & 0xFFFC;
        do {
            *(uint128 *)(arg_5 + 8 * value_7) = wide_6;
            *(uint128 *)(arg_5 + 8 * value_7 + 16) = wide_7;
            value_7 += 4;
        } while (value_3 != value_7);
        if ((uint32)value_3 != arg_2)
            goto LABEL_38;
    }
    return result;
}

// Reads an uncompressed subframe.
int64 drflac__decode_samples__verbatim(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1, result, value_2, value_3, value_4, value_5, value_7;
    uint64 value_6;

    if (!(arg_5 | arg_4))
        assert_fail("drflac__decode_samples__verbatim", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5219,
                    "pDecodedSamplesS32 != ((void *)0) || pDecodedSamplesS64 != ((void *)0)");
    value_1 = arg_4;
    if (arg_4 && arg_5)
        assert_fail("drflac__decode_samples__verbatim", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5220,
                    "pDecodedSamplesS32 == ((void *)0) || pDecodedSamplesS64 == ((void *)0)");
    if (arg_4) {
        result = 1;
        if (!arg_2)
            return result;
        value_2 = arg_2;
        while ((uint32)drflac__read_int32((void *)arg_1, arg_3, value_1)) {
            value_1 += 4;
            if (!--value_2)
                return 1;
        }
    } else {
        if (!arg_2)
            return 1;
        value_3 = 0;
        value_6 = arg_3 - 1;
        value_7 = arg_3;
        while (1) {
            if (!arg_5)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2473, "pResultOut != ((void *)0)");
            if (!arg_3)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2474, "bitCount > 0");
            if (arg_3 >= 0x41)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2475, "bitCount <= 64");
            if (!(uint32)drflac__read_uint64((void *)arg_1, arg_3, &value_5))
                break;
            value_4 = value_5;
            if (arg_3 != 64)
                value_4 = (-(int64)_bittest64(&value_4, value_6) << value_7) | value_5;
            *(uint64 *)(arg_5 + 8 * value_3++) = value_4;
            if (arg_2 == value_3)
                return 1;
        }
    }
    return 0;
}

// Decodes a fixed predictor subframe.
int64 drflac__decode_samples__fixed(int64 arg_1, int arg_2, uint32 arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, i, value_2, value_3, value_4, value_5, value_7, value_8;
    uint64 value_6;
    uint32 value_9;
    int value_10;

    if (!(arg_6 | arg_5))
        assert_fail("drflac__decode_samples__fixed", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5251,
                    "pDecodedSamplesS32 != ((void *)0) || pDecodedSamplesS64 != ((void *)0)");
    if (arg_5 && arg_6)
        assert_fail("drflac__decode_samples__fixed", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5252,
                    "pDecodedSamplesS32 == ((void *)0) || pDecodedSamplesS64 == ((void *)0)");
    value_9 = arg_2;
    value_8 = arg_5;
    value_10 = arg_4;
    if (!arg_5) {
        if ((uint8)arg_4) {
            value_2 = (uint8)value_10;
            value_3 = 0;
            value_6 = arg_3 - 1;
            value_7 = arg_3;
            while (1) {
                if (!arg_6)
                    assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2473,
                                "pResultOut != ((void *)0)");
                if (!arg_3)
                    assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2474, "bitCount > 0");
                if (arg_3 >= 0x41)
                    assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2475, "bitCount <= 64");
                if (!(uint32)drflac__read_uint64((void *)arg_1, arg_3, &value_5))
                    break;
                value_4 = value_5;
                if (arg_3 != 64)
                    value_4 = (-(int64)_bittest64(&value_4, value_6) << value_7) | value_5;
                *(uint64 *)(arg_6 + 8 * value_3++) = value_4;
                if (value_2 == value_3)
                    return drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_9, arg_3), (uint8)value_10, 0, 4);
            }
            return 0;
        }
        return drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_9, arg_3), (uint8)value_10, 0, 4);
    }
    if (!(uint8)arg_4)
        return drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_9, arg_3), (uint8)value_10, 0, 4);
    value_1 = (uint8)value_10;
    for (i = value_8; (uint32)drflac__read_int32((void *)arg_1, arg_3, i); i += 4) {
        if (!--value_1)
            return drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_9, arg_3), (uint8)value_10, 0, 4);
    }
    return 0;
}

// Decodes a linear prediction subframe.
int64 drflac__decode_samples(int64 arg_1, int arg_2, uint32 arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1, value_2, value_3, value_4, value_5, value_8, value_9, value_11;
    int byte_result, value_13;
    uint32 value_6, value_10;
    char value_7;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint64 value_12;
    Vec256 *pointer_1;
    uint8 buffer_1[41];

    if (!(arg_6 | arg_5))
        assert_fail("drflac__decode_samples__lpc", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5283,
                    "pDecodedSamplesS32 != ((void *)0) || pDecodedSamplesS64 != ((void *)0)");
    if (arg_5 && arg_6)
        assert_fail("drflac__decode_samples__lpc", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5284,
                    "pDecodedSamplesS32 == ((void *)0) || pDecodedSamplesS64 == ((void *)0)");
    value_10 = arg_2;
    value_9 = arg_5;
    value_13 = arg_4;
    if (arg_5) {
        if ((uint8)arg_4) {
            value_1 = (uint8)value_13;
            value_2 = value_9;
            while ((uint32)drflac__read_int32((void *)arg_1, arg_3, value_2)) {
                value_2 += 4;
                if (!--value_1)
                    goto LABEL_19;
            }
            return 0;
        }
    } else if ((uint8)arg_4) {
        value_3 = (uint8)value_13;
        value_4 = 0;
        value_12 = arg_3 - 1;
        value_11 = arg_3;
        do {
            if (!arg_6)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2473, "pResultOut != ((void *)0)");
            if (!arg_3)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2474, "bitCount > 0");
            if (arg_3 >= 0x41)
                assert_fail("drflac__read_int64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2475, "bitCount <= 64");
            if (!(uint32)drflac__read_uint64((void *)arg_1, arg_3, &vector_1))
                return 0;
            value_5 = *(uint64 *)vector_1.m256_f32;
            if (arg_3 != 64)
                value_5 = (-(int64)_bittest64(&value_5, value_12) << value_11) | *(uint64 *)vector_1.m256_f32;
            *(uint64 *)(arg_6 + 8 * value_4++) = value_5;
        } while (value_3 != value_4);
    }
LABEL_19:
    byte_result = drflac__read_uint8((void *)arg_1, 4, buffer_1);
    value_6 = 0;
    if (byte_result) {
        value_7 = buffer_1[0];
        if (buffer_1[0] != 15) {
            pointer_1 = &vector_1;
            if (!(uint32)drflac__read_int32((void *)arg_1, 5, &vector_1) || LOW_INT8(vector_1.m256_f32[0]) < 0)
                return 0;
            *(float *)&value_11 = vector_1.m256_f32[0];
            memset(&vector_4, 0, sizeof(vector_4));
            memset(&vector_3, 0, sizeof(vector_3));
            memset(&vector_2, 0, sizeof(vector_2));
            memset(&vector_1, 0, sizeof(vector_1));
            LOW32(value_12) = (uint8)(value_7 + 1);
            if ((uint8)value_13) {
                value_8 = (uint8)value_13;
                while ((uint32)drflac__read_int32((void *)arg_1, (uint32)value_12, pointer_1)) {
                    pointer_1 = (Vec256 *)((char *)pointer_1 + 4);
                    if (!--value_8)
                        return (uint32)drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_10, arg_3), (uint8)value_13,
                                                                            value_11 & 0x7F, (uint32)value_12);
                }
                return 0;
            }
            return (uint32)drflac__decode_samples_with_residual((void *)arg_1, JOIN128(value_10, arg_3), (uint8)value_13, value_11 & 0x7F,
                                                                (uint32)value_12);
        }
    }
    return value_6;
}

// Decodes the residual and applies prediction.
int64 drflac__decode_samples_with_residual(void *pointer_1, int128 wide_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2, value_6, value_8, value_9, value_25, value_32, value_46, value_48;
    int byte_result, drflac_read_uint8, value_7, drflac_read_uint8_2, drflac_read_int32, value_27, int32, value_37, value_38, value_40,
        value_42, value_43, value_44, value_69;
    int value_70;
    int64 value_3, value_5, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_17, value_18, value_19, value_20,
        value_21;
    int64 value_22, value_23, value_24, value_26, value_28, value_29, value_30, value_34, value_36;
    uint8 value_4;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_15;
    Vec256 vector_16, vector_17;
    Vec128 vector_14, vector_18;
    uint64 value_31, value_33, value_35, value_39, value_41, value_45, value_47, value_49, value_50, value_52, value_61, value_62;
    uint16 value_51;
    int16 value_53, value_54, value_55, value_56, value_57, value_58, value_59, value_60, value_63, value_64, value_65, value_66, value_67,
        value_68;
    uint32 *pointer_2;
    uint32 *pointer_3;
    Vec128 *pointer_4;
    Vec128 *pointer_5;
    int *pointer_6;
    char *text_1;
    uint16 *pointer_7;
    char value_71; // di^1
    char value_72; // di^1
    uint32 value_73;
    char value_74; // di^1
    uint16 *pointer_8;
    uint8 value_75;
    int64 value_76;
    uint32 value_77;
    uint64 value_78;
    int value_79;
    int value_80;
    uint64 value_81;
    int value_82;
    uint64 value_83;
    int value_84;
    int value_85;
    int value_86;
    uint64 value_87;
    uint64 value_88;
    uint32 value_89;
    int64 value_90;
    char value_91;
    uint64 value_92;
    uint64 value_93;
    char value_94;
    uint32 value_95;
    int64 value_96;
    int64 value_97;
    int64 value_98;
    int64 value_99;
    int64 value_100;
    Vec256 vector_19;
    Vec128 *pointer_9;
    int64 value_101;
    Vec256 vector_20;
    Vec256 vector_21;
    Vec256 vector_22;
    Vec256 vector_23;
    Vec256 vector_24;
    Vec256 vector_25;
    Vec256 vector_26;
    Vec256 vector_27;
    Vec256 vector_28;
    Vec256 vector_29;
    Vec256 vector_30;
    Vec256 vector_31;
    Vec128 vector_32;
    Vec256 vector_33;
    Vec128 *pointer_10;
    int64 value_102;
    Vec256 vector_34;
    Vec256 vector_35;
    Vec128 vector_36;
    int *pointer_11;
    int64 value_103;
    int64 value_104;
    uint64 value_105;
    uint64 value_106;
    uint64 value_107;
    int value_108;
    int value_109;
    int64 value_110;
    int64 value_111;
    int64 value_112;
    int64 value_113;
    int64 value_114;
    uint32 value_115;
    int64 value_116;
    uint32 value_117;
    uint32 value_118;
    uint32 value_119;
    int value_120;
    char value_121;
    int64 value_122;
    int64 value_123;
    int64 value_124;
    char value_125;
    uint64 value_126;
    int64 value_127;
    int value_128;
    int value_129;
    uint64 value_130;
    int64 value_131;
    uint32 *pointer_12;
    int64 value_132;
    uint32 value_133;
    int value_134;
    int64 value_135;
    uint8 value_136;
    uint8 value_137;
    uint8 value_138;
    uint32 value_139;
    uint8 value_140;
    uint8 buffer_1[41];
    Vec128 *pointer_13;
    int128 wide_2;

    value_109 = arg_3;
    value_133 = arg_2;
    value_110 = wide_1;
    if (!DWORD2(wide_1))
        assert_fail("drflac__decode_samples_with_residual", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4981, "blockSize != 0");
    if (wide_2 == 0)
        assert_fail("drflac__decode_samples_with_residual", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4982,
                    "pDecodedSamplesS32 != ((void *)0) || pDecodedSamplesS64 != ((void *)0)");
    value_1 = DWORD2(wide_1);
    value_135 = arg_1;
    if ((uint64)wide_2 && *((uint64 *)&wide_2 + 1))
        assert_fail("drflac__decode_samples_with_residual", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4983,
                    "pDecodedSamplesS32 == ((void *)0) || pDecodedSamplesS64 == ((void *)0)");
    byte_result = drflac__read_uint8(pointer_1, 2, &value_136);
    value_138 = value_136;
    value_2 = 0;
    if (byte_result != 0 && value_136 < 2u) {
        drflac_read_uint8 = drflac__read_uint8(pointer_1, 4, &value_137);
        if (drflac_read_uint8) {
            value_118 = value_1 >> value_137;
            value_139 = (value_1 >> value_137) - value_135;
            if (drflac_read_uint8 == 0 && value_1 >> value_137 >= (uint32)value_135) {
                value_3 = 0;
                value_4 = value_137;
                value_129 = value_137;
                if (!(uint64)wide_2)
                    value_3 = (uint32)value_135;
                pointer_2 = (uint32 *)(wide_2 + 4LL * (uint32)value_135);
                value_126 = (uint32)value_135;
                value_5 = *((uint64 *)&wide_2 + 1) + 8 * value_3;
                if (!(uint64)wide_2)
                    pointer_2 = 0;
                value_132 = value_5;
                value_6 = 32 - __lzcnt(value_135);
                value_7 = 1 << value_137;
                if (!(uint32)value_135)
                    value_6 = 0;
                value_115 = wide_1 - 1;
                value_131 = -(int64)(uint32)value_135;
                value_117 = wide_1 + value_109 + value_6;
                value_111 = -1LL << ((uint8)wide_1 - 1);
                value_112 = ~value_111;
                value_114 = -(int64)((uint32)value_135 & 0xFFFFFFFC);
                value_116 = (uint8)value_135 & 0xF0;
                value_113 = (uint8)value_135 & 0xFC;
                value_122 = -(int64)((uint32)value_135 & 0xFFFFFFF0);
                value_121 = value_133;
                while (1) {
                    buffer_1[0] = 0;
                    if ((value_138 & 1) == 0)
                        break;
                    if (!(uint32)drflac__read_uint8(pointer_1, 5, buffer_1))
                        return 0;
                    value_8 = buffer_1[0];
                    if (buffer_1[0] == 31)
                        goto LABEL_24;
                LABEL_18:
                    if ((uint8)value_8 == 0xFF)
                        goto LABEL_25;
                    if (!pointer_2) {
                        value_125 = value_8;
                        if (value_115 >= 0x21)
                            assert_fail("drflac__decode_samples_with_residual__rice__s64",
                                        "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4893,
                                        "bitsPerSample > 0 && bitsPerSample <= 33");
                        value_30 = value_131;
                        if (!value_139)
                            goto LABEL_55;
                        value_31 = value_8;
                        value_32 = *((uint32 *)pointer_1 + 13);
                        pointer_12 = 0;
                        value_134 = value_7;
                        value_120 = ~(-1 << value_8);
                        value_108 = (uint8)value_8 + 1;
                        value_33 = 63 - (uint32)(uint8)value_8;
                        value_119 = 0xFFFFFFFF >> value_8;
                        value_105 = value_33;
                        value_106 = value_139;
                        value_34 = value_132 - 32;
                        value_127 = value_132 - 8;
                        text_1 = 0;
                        value_123 = value_132 - 32;
                        while (2) {
                            value_130 = (uint64)text_1;
                            value_35 = *((uint64 *)pointer_1 + 519);
                            value_36 = value_135;
                            pointer_7 = flac_data_3483ab0;
                            if (value_35) {
                                value_34 = value_35 >> 60;
                                if (value_35 >> 60) {
                                    value_31 = (uint64)flac_data_3483cb0;
                                    value_37 = flac_data_3483cb0[value_34];
                                } else {
                                    value_38 = 0;
                                    value_39 = value_35 << 32;
                                    if (HIGH32(value_35))
                                        value_39 = *((uint64 *)pointer_1 + 519);
                                    LOW8(value_38) = HIGH32(value_35) == 0;
                                    value_40 = 32 * value_38;
                                    value_41 = value_39 << 16;
                                    value_42 = value_40 + 16;
                                    if (value_39 >= 0x1000000000000LL) {
                                        value_41 = value_39;
                                        value_42 = value_40;
                                    }
                                    value_43 = value_42 + 8;
                                    value_33 = value_41 << 8;
                                    if (value_41 >= 0x100000000000000LL) {
                                        value_33 = value_41;
                                        value_43 = value_42;
                                    }
                                    value_44 = value_43 + 4;
                                    value_45 = 16 * value_33;
                                    if (value_33 >= 0x1000000000000000LL) {
                                        value_45 = value_33;
                                        value_44 = value_43;
                                    }
                                    value_31 = (uint64)flac_data_3483cb0;
                                    value_34 = value_45 >> 60;
                                    value_37 = flac_data_3483cb0[value_34] + value_44;
                                }
                                value_46 = value_37 - 1;
                                if (value_46 <= 0x3F) {
                                    LOW32(value_34) = value_46;
                                LABEL_154:
                                    value_47 = value_35 << value_34;
                                    value_48 = value_34 + value_32;
                                    value_49 = value_47 >> value_105;
                                    if (value_48 <= (uint32)value_105) {
                                        value_88 = value_47 << value_108;
                                        value_32 = value_108 + value_48;
                                    } else {
                                        value_32 = value_48 - value_105;
                                        value_107 = value_47 >> value_105;
                                        if (value_32 - 1 >= 0x1F)
                                            assert_fail("drflac__read_rice_parts_x1", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h",
                                                        3502, "riceParamPartLoBitCount > 0 && riceParamPartLoBitCount < 32");
                                        value_50 = *((uint32 *)pointer_1 + 12);
                                        if (value_50 > 0x1FF) {
                                            value_89 = value_32;
                                            value_2 = 0;
                                            if (!(uint32)((int64 (*)())drflac__reload_cache)(pointer_1, value_33, value_31, value_105,
                                                                                             value_36))
                                                return value_2;
                                            value_90 = *((uint32 *)pointer_1 + 13);
                                            LOW32(value_36) = value_135;
                                            value_30 = value_131;
                                            value_91 = value_89;
                                            if (64 - value_90 < (uint64)value_89)
                                                return value_2;
                                            value_92 = *((uint64 *)pointer_1 + 519);
                                            value_32 = value_89 + value_90;
                                        } else {
                                            value_51 = *((uint16 *)pointer_1 + 2080);
                                            value_33 = *((uint32 *)pointer_1 + 1044);
                                            value_52 = *((uint64 *)pointer_1 + 521);
                                            switch (*((uint32 *)pointer_1 + 1044)) {
                                            case 0:
                                                value_53 = pointer_7[HIGH8(value_52) ^ HIGH8(value_51)];
                                                value_54 =
                                                    pointer_7[(uint8)(HIGH8(value_53) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_52))];
                                                value_55 = pointer_7[(uint8)(HIGH8(value_54) ^ value_53 ^ BYTE5(value_52))];
                                                value_56 = pointer_7[(uint8)(HIGH8(value_55) ^ value_54 ^ BYTE4(value_52))];
                                                value_57 = pointer_7[BYTE3(value_52) ^ (uint8)(HIGH8(value_56) ^ value_55)];
                                                value_58 = pointer_7[(uint8)(BYTE2(value_52) ^ HIGH8(value_57) ^ value_56)];
                                                value_59 = pointer_7[(uint8)(HIGH8(value_58) ^ BYTE1(value_52) ^ value_57)];
                                                value_60 = value_59 ^ (value_58 << 8);
                                                value_33 = (uint32)value_52 ^ HIGH8(value_60);
                                                *((uint16 *)pointer_1 + 2080) =
                                                    pointer_7[(uint8)(value_52 ^ HIGH8(value_60))] ^ (value_59 << 8);
                                                goto LABEL_201;
                                            case 1:
                                                value_51 = pointer_7[(uint8)(HIGH8(value_51) ^ BYTE6(value_52))] ^ (value_51 << 8);
                                                goto LABEL_194;
                                            case 2:
                                            LABEL_194:
                                                value_51 = pointer_7[(uint8)(HIGH8(value_51) ^ BYTE5(value_52))] ^ (value_51 << 8);
                                                goto LABEL_195;
                                            case 3:
                                            LABEL_195:
                                                value_51 = pointer_7[(uint8)(HIGH8(value_51) ^ BYTE4(value_52))] ^ (value_51 << 8);
                                                goto LABEL_196;
                                            case 4:
                                            LABEL_196:
                                                value_51 = pointer_7[BYTE3(value_52) ^ HIGH8(value_51)] ^ (value_51 << 8);
                                                goto LABEL_197;
                                            case 5:
                                            LABEL_197:
                                                value_51 = pointer_7[(uint8)(BYTE2(value_52) ^ HIGH8(value_51))] ^ (value_51 << 8);
                                                goto LABEL_198;
                                            case 6:
                                            LABEL_198:
                                                value_51 = pointer_7[(uint8)(HIGH8(value_51) ^ BYTE1(value_52))] ^ (value_51 << 8);
                                                goto LABEL_199;
                                            case 7:
                                            LABEL_199:
                                                value_33 = HIGH8(value_51);
                                                value_51 = pointer_7[(uint8)(HIGH8(value_51) ^ value_52)] ^ (value_51 << 8);
                                                break;
                                            default:
                                                break;
                                            }
                                            *((uint16 *)pointer_1 + 2080) = value_51;
                                            *((uint32 *)pointer_1 + 1044) = 0;
                                        LABEL_201:
                                            value_91 = value_32;
                                            *((uint32 *)pointer_1 + 12) = value_50 + 1;
                                            value_93 = swap_bytes64(*((uint64 *)pointer_1 + value_50 + 7));
                                            *((uint64 *)pointer_1 + 521) = value_93;
                                            value_92 = value_93;
                                        }
                                        value_94 = value_91;
                                        value_88 = value_92 << value_91;
                                        value_49 = (value_92 >> -value_94) | value_107;
                                    }
                                    value_2 = 0;
                                    *((uint64 *)pointer_1 + 519) = value_88;
                                    *((uint32 *)pointer_1 + 13) = value_32;
                                    if (value_46 > value_119)
                                        return value_2;
                                    value_95 = (value_46 << value_125) | value_120 & value_49;
                                    if (value_95 == -1)
                                        return value_2;
                                    if ((uint32)value_36) {
                                        if ((uint32)value_36 < 4) {
                                            value_96 = value_127;
                                            value_97 = 0;
                                            value_98 = 0;
                                            goto LABEL_218;
                                        }
                                        if ((uint32)value_36 >= 0x10) {
                                            value_33 = value_122;
                                            value_99 = value_123;
                                            value_96 = value_127;
                                            *(uint128 *)vector_19.m256i_i8 = 0u;
                                            vector_19.m256i_i64[2] = 0;
                                            vector_19.m256i_i64[3] = 0;
                                            pointer_9 = pointer_13 + 3;
                                            value_101 = 0;
                                            *(uint128 *)vector_20.m256i_i8 = 0u;
                                            vector_20.m256i_i64[2] = 0;
                                            vector_20.m256i_i64[3] = 0;
                                            *(uint128 *)vector_21.m256i_i8 = 0u;
                                            vector_21.m256i_i64[2] = 0;
                                            vector_21.m256i_i64[3] = 0;
                                            *(uint128 *)vector_22.m256i_i8 = 0u;
                                            vector_22.m256i_i64[2] = 0;
                                            vector_22.m256i_i64[3] = 0;
                                            do {
                                                vector_23 = v256_permq(*(Vec256 *)(value_123 + 8 * value_101), 27);
                                                vector_24 = v256_pmovsxdq(pointer_9[-3]);
                                                vector_25 = v256_permq(*(Vec256 *)(value_123 + 8 * value_101 - 32), 27);
                                                vector_26 = v256_pmovsxdq(pointer_9[-2]);
                                                vector_27 = v256_permq(*(Vec256 *)(value_123 + 8 * value_101 - 64), 27);
                                                vector_28 = v256_pmovsxdq(pointer_9[-1]);
                                                vector_29 = v256_permq(*(Vec256 *)(value_123 + 8 * value_101 - 96), 27);
                                                vector_30 = v256_pmovsxdq(*pointer_9);
                                                value_101 -= 16;
                                                pointer_9 += 4;
                                                vector_19 =
                                                    v256_paddq(v256_psllq(v256_paddq(v256_pmuludq(vector_23, v256_psrlq(vector_24, 32)),
                                                                                     v256_pmuludq(v256_psrlq(vector_23, 32), vector_24)),
                                                                          32),
                                                               v256_paddq(v256_pmuludq(vector_23, vector_24), vector_19));
                                                vector_20 =
                                                    v256_paddq(v256_paddq(v256_pmuludq(vector_25, vector_26), vector_20),
                                                               v256_psllq(v256_paddq(v256_pmuludq(vector_25, v256_psrlq(vector_26, 32)),
                                                                                     v256_pmuludq(v256_psrlq(vector_25, 32), vector_26)),
                                                                          32));
                                                vector_21 =
                                                    v256_paddq(v256_paddq(v256_pmuludq(vector_27, vector_28), vector_21),
                                                               v256_psllq(v256_paddq(v256_pmuludq(vector_27, v256_psrlq(vector_28, 32)),
                                                                                     v256_pmuludq(vector_28, v256_psrlq(vector_27, 32))),
                                                                          32));
                                                vector_22 =
                                                    v256_paddq(v256_paddq(v256_pmuludq(vector_29, vector_30), vector_22),
                                                               v256_psllq(v256_paddq(v256_pmuludq(vector_29, v256_psrlq(vector_30, 32)),
                                                                                     v256_pmuludq(v256_psrlq(vector_29, 32), vector_30)),
                                                                          32));
                                            } while (value_122 != value_101);
                                            value_100 = value_116;
                                            vector_31 = v256_paddq(vector_22, v256_paddq(vector_21, v256_paddq(vector_20, vector_19)));
                                            vector_32 = v_paddq(*(Vec128 *)vector_31.m256i_i8, *(Vec128 *)&vector_31.m256i_u64[2]);
                                            value_98 = v_paddq(vector_32, v_pshufd(vector_32, 238)).m128i_u64[0];
                                            if ((uint32)value_116 != (uint32)value_126) {
                                                value_33 = value_126;
                                                value_97 = value_116;
                                                if ((value_126 & 0xC) == 0)
                                                    goto LABEL_218;
                                                goto LABEL_215;
                                            }
                                        } else {
                                            value_99 = value_123;
                                            value_96 = value_127;
                                            value_100 = 0;
                                            value_98 = 0;
                                        LABEL_215:
                                            *(uint128 *)vector_33.m256i_i8 = (uint64)value_98;
                                            vector_33.m256i_i64[2] = 0;
                                            vector_33.m256i_i64[3] = 0;
                                            pointer_10 = (Vec128 *)((char *)pointer_13 + 4 * value_100);
                                            value_102 = -value_100;
                                            do {
                                                vector_34 = v256_permq(*(Vec256 *)(value_99 + 8 * value_102), 27);
                                                vector_35 = v256_pmovsxdq(*pointer_10);
                                                value_102 -= 4;
                                                ++pointer_10;
                                                vector_33 =
                                                    v256_paddq(v256_paddq(v256_pmuludq(vector_34, vector_35), vector_33),
                                                               v256_psllq(v256_paddq(v256_pmuludq(vector_34, v256_psrlq(vector_35, 32)),
                                                                                     v256_pmuludq(v256_psrlq(vector_34, 32), vector_35)),
                                                                          32));
                                            } while (value_114 != value_102);
                                            vector_36 = v_paddq(*(Vec128 *)vector_33.m256i_i8, *(Vec128 *)&vector_33.m256i_u64[2]);
                                            value_98 = v_paddq(vector_36, v_pshufd(vector_36, 238)).m128i_u64[0];
                                            value_97 = value_113;
                                            if ((uint32)value_113 != (uint32)value_126) {
                                            LABEL_218:
                                                pointer_11 = &pointer_13->m128i_i32[value_97];
                                                value_103 = -value_97;
                                                do {
                                                    value_33 = *(uint64 *)(value_96 + 8 * value_103--) * *pointer_11++;
                                                    value_98 += value_33;
                                                } while (value_30 != value_103);
                                            }
                                        }
                                    } else {
                                        value_98 = 0;
                                    }
                                    value_104 = (value_98 >> value_121) + (int)((value_95 >> 1) ^ -(value_95 & 1));
                                    if (value_104 < value_111 || value_104 > value_112)
                                        return value_2;
                                    value_34 = value_132;
                                    value_31 = value_130;
                                    value_123 += 8;
                                    value_127 += 8;
                                    value_4 = value_129;
                                    pointer_2 = pointer_12;
                                    value_7 = value_134;
                                    *(uint64 *)(value_132 + 8 * value_130) = value_104;
                                    text_1 = (char *)(value_31 + 1);
                                    if (value_31 + 1 == value_106)
                                        goto LABEL_55;
                                    continue;
                                }
                            }
                            break;
                        }
                        value_46 = 64 - value_32;
                        while (2) {
                            value_61 = *((uint32 *)pointer_1 + 12);
                            if (value_61 > 0x1FF) {
                                if (!(uint32)((int64 (*)())drflac__reload_cache)(pointer_1, value_33, value_31, value_34, value_36))
                                    return 0;
                                value_35 = *((uint64 *)pointer_1 + 519);
                                value_32 = *((uint32 *)pointer_1 + 13);
                                value_36 = value_135;
                                value_30 = value_131;
                                if (!value_35)
                                    goto LABEL_160;
                            LABEL_177:
                                if (value_35 >> 60) {
                                    value_31 = (uint64)flac_data_3483cb0;
                                    value_79 = flac_data_3483cb0[value_35 >> 60];
                                } else {
                                    value_80 = 0;
                                    value_81 = value_35 << 32;
                                    if (HIGH32(value_35))
                                        value_81 = value_35;
                                    LOW8(value_80) = HIGH32(value_35) == 0;
                                    value_82 = 32 * value_80;
                                    value_83 = value_81 << 16;
                                    value_84 = value_82 + 16;
                                    if (value_81 >= 0x1000000000000LL) {
                                        value_83 = value_81;
                                        value_84 = value_82;
                                    }
                                    value_85 = value_84 + 8;
                                    value_33 = value_83 << 8;
                                    if (value_83 >= 0x100000000000000LL) {
                                        value_33 = value_83;
                                        value_85 = value_84;
                                    }
                                    value_86 = value_85 + 4;
                                    value_87 = 16 * value_33;
                                    if (value_33 >= 0x1000000000000000LL) {
                                        value_87 = value_33;
                                        value_86 = value_85;
                                    }
                                    value_31 = (uint64)flac_data_3483cb0;
                                    value_79 = flac_data_3483cb0[value_87 >> 60] + value_86;
                                }
                                value_34 = (uint32)(value_79 - 1);
                            } else {
                                value_31 = *((uint16 *)pointer_1 + 2080);
                                value_33 = *((uint32 *)pointer_1 + 1044);
                                value_62 = *((uint64 *)pointer_1 + 521);
                                switch (*((uint32 *)pointer_1 + 1044)) {
                                case 0:
                                    value_63 = flac_data_3483ab0[HIGH8(value_62) ^ BYTE1(value_31)];
                                    value_64 =
                                        flac_data_3483ab0[(uint8)(HIGH8(value_63) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_62))];
                                    value_65 = flac_data_3483ab0[(uint8)(HIGH8(value_64) ^ value_63 ^ BYTE5(value_62))];
                                    value_66 = flac_data_3483ab0[(uint8)(HIGH8(value_65) ^ value_64 ^ BYTE4(value_62))];
                                    value_67 = flac_data_3483ab0[BYTE3(value_62) ^ (uint8)(HIGH8(value_66) ^ value_65)];
                                    value_68 = flac_data_3483ab0[(uint8)(BYTE2(value_62) ^ HIGH8(value_67) ^ value_66)];
                                    value_69 = (uint16)flac_data_3483ab0[(uint8)(HIGH8(value_68) ^ BYTE1(value_62) ^ value_67)];
                                    HIGH8(value_68) = BYTE1(value_69) ^ value_68;
                                    value_31 = (uint32)(value_69 << 8);
                                    value_70 = HIGH8(value_68);
                                    pointer_7 = flac_data_3483ab0;
                                    value_33 = (uint32)value_62 ^ value_70;
                                    LOW16(value_31) = flac_data_3483ab0[(uint8)value_33] ^ value_31;
                                    *((uint16 *)pointer_1 + 2080) = value_31;
                                    goto LABEL_176;
                                case 1:
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    LOW16(value_31) = pointer_7[(uint8)(HIGH8(*((uint16 *)pointer_1 + 2080)) ^ BYTE6(value_62))] ^ value_31;
                                    goto LABEL_169;
                                case 2:
                                LABEL_169:
                                    value_71 = BYTE1(value_31);
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    LOW16(value_31) = pointer_7[(uint8)(value_71 ^ BYTE5(value_62))] ^ value_31;
                                    goto LABEL_170;
                                case 3:
                                LABEL_170:
                                    value_72 = BYTE1(value_31);
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    LOW16(value_31) = pointer_7[(uint8)(value_72 ^ BYTE4(value_62))] ^ value_31;
                                    goto LABEL_171;
                                case 4:
                                LABEL_171:
                                    value_73 = (uint16)value_31;
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    LOW16(value_31) = pointer_7[BYTE3(value_62) ^ (value_73 >> 8)] ^ value_31;
                                    goto LABEL_172;
                                case 5:
                                LABEL_172:
                                    value_74 = BYTE1(value_31);
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    LOW16(value_31) = pointer_7[(uint8)(BYTE2(value_62) ^ value_74)] ^ value_31;
                                    goto LABEL_173;
                                case 6:
                                LABEL_173:
                                    pointer_8 = pointer_7;
                                    value_75 = BYTE1(value_31) ^ BYTE1(value_62);
                                    LOW32(value_31) = (uint32)value_31 << 8;
                                    value_76 = value_75;
                                    pointer_7 = pointer_8;
                                    LOW16(value_31) = pointer_8[value_76] ^ value_31;
                                    goto LABEL_174;
                                case 7:
                                LABEL_174:
                                    value_77 = (uint16)value_31;
                                    value_31 = (uint32)((uint32)value_31 << 8);
                                    value_33 = value_77 >> 8;
                                    LOW16(value_31) = pointer_7[(uint8)(value_33 ^ value_62)] ^ value_31;
                                    break;
                                default:
                                    break;
                                }
                                *((uint16 *)pointer_1 + 2080) = value_31;
                                *((uint32 *)pointer_1 + 1044) = 0;
                            LABEL_176:
                                value_32 = 0;
                                *((uint32 *)pointer_1 + 12) = value_61 + 1;
                                value_78 = swap_bytes64(*((uint64 *)pointer_1 + value_61 + 7));
                                *((uint64 *)pointer_1 + 521) = value_78;
                                value_35 = value_78;
                                if (value_78)
                                    goto LABEL_177;
                            LABEL_160:
                                value_34 = 64;
                            }
                            value_46 += value_34;
                            if ((uint32)value_34 < 0x40)
                                goto LABEL_154;
                            continue;
                        }
                    }
                    if (!(uint32)((int64 (*)())drflac__decode_samples_with_residual)(pointer_1, value_110, value_139, (uint8)value_8,
                                                                                     value_135, value_133))
                        return 0;
                LABEL_55:
                    if (value_7 == 1)
                        return 1;
                    value_25 = value_139;
                    value_26 = 0;
                    if (pointer_2)
                        pointer_2 += value_139;
                    else
                        value_26 = value_139;
                    --value_7;
                    if (value_4)
                        value_25 = value_118;
                    value_132 += 8 * value_26;
                    value_139 = value_25;
                }
                if (!(uint32)drflac__read_uint8(pointer_1, 4, buffer_1))
                    return 0;
                value_8 = buffer_1[0];
                if (buffer_1[0] != 15)
                    goto LABEL_18;
            LABEL_24:
                buffer_1[0] = -1;
            LABEL_25:
                value_134 = value_7;
                pointer_12 = pointer_2;
                value_140 = 0;
                drflac_read_uint8_2 = drflac__read_uint8(pointer_1, 5, &value_140);
                value_9 = value_135;
                if (drflac_read_uint8_2) {
                    value_10 = value_140;
                    LOW32(value_130) = value_140;
                    if (pointer_12) {
                        if (value_140 > 0x1Fu)
                            assert_fail("drflac__decode_samples_with_residual__unencoded",
                                        "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4850, "unencodedBitsPerSample <= 31");
                        if (value_139) {
                            value_11 = value_139;
                            pointer_3 = pointer_12;
                            do {
                                if ((uint32)value_10) {
                                    int32 = drflac__read_int32(pointer_1, value_10, pointer_3);
                                    value_9 = value_135;
                                    if (!int32)
                                        return 0;
                                    if (value_117 >= 0x21) {
                                    LABEL_102:
                                        value_10 = (uint32)value_130;
                                        if (value_9 >= 0x21)
                                            assert_fail("drflac__calculate_prediction_64_s32",
                                                        "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 3113, "order <= 32");
                                        value_29 = 0;
                                        switch (value_9) {
                                        case 1u:
                                            goto LABEL_135;
                                        case 2u:
                                            goto LABEL_134;
                                        case 3u:
                                            goto LABEL_133;
                                        case 4u:
                                            goto LABEL_132;
                                        case 5u:
                                            goto LABEL_131;
                                        case 6u:
                                            goto LABEL_130;
                                        case 7u:
                                            goto LABEL_129;
                                        case 8u:
                                            goto LABEL_128;
                                        case 9u:
                                            goto LABEL_127;
                                        case 0xAu:
                                            goto LABEL_126;
                                        case 0xBu:
                                            goto LABEL_125;
                                        case 0xCu:
                                            goto LABEL_124;
                                        case 0xDu:
                                            goto LABEL_123;
                                        case 0xEu:
                                            goto LABEL_122;
                                        case 0xFu:
                                            goto LABEL_121;
                                        case 0x10u:
                                            goto LABEL_120;
                                        case 0x11u:
                                            goto LABEL_119;
                                        case 0x12u:
                                            goto LABEL_118;
                                        case 0x13u:
                                            goto LABEL_117;
                                        case 0x14u:
                                            goto LABEL_116;
                                        case 0x15u:
                                            goto LABEL_115;
                                        case 0x16u:
                                            goto LABEL_114;
                                        case 0x17u:
                                            goto LABEL_113;
                                        case 0x18u:
                                            goto LABEL_112;
                                        case 0x19u:
                                            goto LABEL_111;
                                        case 0x1Au:
                                            goto LABEL_110;
                                        case 0x1Bu:
                                            goto LABEL_109;
                                        case 0x1Cu:
                                            goto LABEL_108;
                                        case 0x1Du:
                                            goto LABEL_107;
                                        case 0x1Eu:
                                            goto LABEL_106;
                                        case 0x1Fu:
                                            goto LABEL_105;
                                        case 0x20u:
                                            value_29 = pointer_13[7].m128i_i32[3] * (int64)(int)*(pointer_3 - 32);
                                        LABEL_105:
                                            value_29 += pointer_13[7].m128i_i32[2] * (int64)(int)*(pointer_3 - 31);
                                        LABEL_106:
                                            value_29 += pointer_13[7].m128i_i32[1] * (int64)(int)*(pointer_3 - 30);
                                        LABEL_107:
                                            value_29 += pointer_13[7].m128i_i32[0] * (int64)(int)*(pointer_3 - 29);
                                        LABEL_108:
                                            value_29 += pointer_13[6].m128i_i32[3] * (int64)(int)*(pointer_3 - 28);
                                        LABEL_109:
                                            value_29 += pointer_13[6].m128i_i32[2] * (int64)(int)*(pointer_3 - 27);
                                        LABEL_110:
                                            value_29 += pointer_13[6].m128i_i32[1] * (int64)(int)*(pointer_3 - 26);
                                        LABEL_111:
                                            value_29 += pointer_13[6].m128i_i32[0] * (int64)(int)*(pointer_3 - 25);
                                        LABEL_112:
                                            value_29 += pointer_13[5].m128i_i32[3] * (int64)(int)*(pointer_3 - 24);
                                        LABEL_113:
                                            value_29 += pointer_13[5].m128i_i32[2] * (int64)(int)*(pointer_3 - 23);
                                        LABEL_114:
                                            value_29 += pointer_13[5].m128i_i32[1] * (int64)(int)*(pointer_3 - 22);
                                        LABEL_115:
                                            value_29 += pointer_13[5].m128i_i32[0] * (int64)(int)*(pointer_3 - 21);
                                        LABEL_116:
                                            value_29 += pointer_13[4].m128i_i32[3] * (int64)(int)*(pointer_3 - 20);
                                        LABEL_117:
                                            value_29 += pointer_13[4].m128i_i32[2] * (int64)(int)*(pointer_3 - 19);
                                        LABEL_118:
                                            value_29 += pointer_13[4].m128i_i32[1] * (int64)(int)*(pointer_3 - 18);
                                        LABEL_119:
                                            value_29 += pointer_13[4].m128i_i32[0] * (int64)(int)*(pointer_3 - 17);
                                        LABEL_120:
                                            value_29 += pointer_13[3].m128i_i32[3] * (int64)(int)*(pointer_3 - 16);
                                        LABEL_121:
                                            value_29 += pointer_13[3].m128i_i32[2] * (int64)(int)*(pointer_3 - 15);
                                        LABEL_122:
                                            value_29 += pointer_13[3].m128i_i32[1] * (int64)(int)*(pointer_3 - 14);
                                        LABEL_123:
                                            value_29 += pointer_13[3].m128i_i32[0] * (int64)(int)*(pointer_3 - 13);
                                        LABEL_124:
                                            value_29 += pointer_13[2].m128i_i32[3] * (int64)(int)*(pointer_3 - 12);
                                        LABEL_125:
                                            value_29 += pointer_13[2].m128i_i32[2] * (int64)(int)*(pointer_3 - 11);
                                        LABEL_126:
                                            value_29 += pointer_13[2].m128i_i32[1] * (int64)(int)*(pointer_3 - 10);
                                        LABEL_127:
                                            value_29 += pointer_13[2].m128i_i32[0] * (int64)(int)*(pointer_3 - 9);
                                        LABEL_128:
                                            value_29 += pointer_13[1].m128i_i32[3] * (int64)(int)*(pointer_3 - 8);
                                        LABEL_129:
                                            value_29 += pointer_13[1].m128i_i32[2] * (int64)(int)*(pointer_3 - 7);
                                        LABEL_130:
                                            value_29 += pointer_13[1].m128i_i32[1] * (int64)(int)*(pointer_3 - 6);
                                        LABEL_131:
                                            value_29 += pointer_13[1].m128i_i32[0] * (int64)(int)*(pointer_3 - 5);
                                        LABEL_132:
                                            value_29 += pointer_13->m128i_i32[3] * (int64)(int)*(pointer_3 - 4);
                                        LABEL_133:
                                            value_29 += pointer_13->m128i_i32[2] * (int64)(int)*(pointer_3 - 3);
                                        LABEL_134:
                                            value_29 += pointer_13->m128i_i32[1] * (int64)(int)*(pointer_3 - 2);
                                        LABEL_135:
                                            value_29 += pointer_13->m128i_i32[0] * (int64)(int)*(pointer_3 - 1);
                                            break;
                                        default:
                                            break;
                                        }
                                        value_28 = value_29 >> value_121;
                                        goto LABEL_94;
                                    }
                                } else {
                                    *pointer_3 = 0;
                                    if (value_117 >= 0x21)
                                        goto LABEL_102;
                                }
                                value_10 = (uint32)value_130;
                                if (value_9 >= 0x21)
                                    assert_fail("drflac__calculate_prediction_32_s32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h",
                                                3065, "order <= 32");
                                value_27 = 0;
                                switch (value_9) {
                                case 1u:
                                    goto LABEL_92;
                                case 2u:
                                    goto LABEL_91;
                                case 3u:
                                    goto LABEL_90;
                                case 4u:
                                    goto LABEL_89;
                                case 5u:
                                    goto LABEL_88;
                                case 6u:
                                    goto LABEL_87;
                                case 7u:
                                    goto LABEL_86;
                                case 8u:
                                    goto LABEL_85;
                                case 9u:
                                    goto LABEL_84;
                                case 0xAu:
                                    goto LABEL_83;
                                case 0xBu:
                                    goto LABEL_82;
                                case 0xCu:
                                    goto LABEL_81;
                                case 0xDu:
                                    goto LABEL_80;
                                case 0xEu:
                                    goto LABEL_79;
                                case 0xFu:
                                    goto LABEL_78;
                                case 0x10u:
                                    goto LABEL_77;
                                case 0x11u:
                                    goto LABEL_76;
                                case 0x12u:
                                    goto LABEL_75;
                                case 0x13u:
                                    goto LABEL_74;
                                case 0x14u:
                                    goto LABEL_73;
                                case 0x15u:
                                    goto LABEL_72;
                                case 0x16u:
                                    goto LABEL_71;
                                case 0x17u:
                                    goto LABEL_70;
                                case 0x18u:
                                    goto LABEL_69;
                                case 0x19u:
                                    goto LABEL_68;
                                case 0x1Au:
                                    goto LABEL_67;
                                case 0x1Bu:
                                    goto LABEL_66;
                                case 0x1Cu:
                                    goto LABEL_65;
                                case 0x1Du:
                                    goto LABEL_64;
                                case 0x1Eu:
                                    goto LABEL_63;
                                case 0x1Fu:
                                    goto LABEL_62;
                                case 0x20u:
                                    value_27 = pointer_13[7].m128i_i32[3] * *(pointer_3 - 32);
                                LABEL_62:
                                    value_27 += pointer_13[7].m128i_i32[2] * *(pointer_3 - 31);
                                LABEL_63:
                                    value_27 += pointer_13[7].m128i_i32[1] * *(pointer_3 - 30);
                                LABEL_64:
                                    value_27 += pointer_13[7].m128i_i32[0] * *(pointer_3 - 29);
                                LABEL_65:
                                    value_27 += pointer_13[6].m128i_i32[3] * *(pointer_3 - 28);
                                LABEL_66:
                                    value_27 += pointer_13[6].m128i_i32[2] * *(pointer_3 - 27);
                                LABEL_67:
                                    value_27 += pointer_13[6].m128i_i32[1] * *(pointer_3 - 26);
                                LABEL_68:
                                    value_27 += pointer_13[6].m128i_i32[0] * *(pointer_3 - 25);
                                LABEL_69:
                                    value_27 += pointer_13[5].m128i_i32[3] * *(pointer_3 - 24);
                                LABEL_70:
                                    value_27 += pointer_13[5].m128i_i32[2] * *(pointer_3 - 23);
                                LABEL_71:
                                    value_27 += pointer_13[5].m128i_i32[1] * *(pointer_3 - 22);
                                LABEL_72:
                                    value_27 += pointer_13[5].m128i_i32[0] * *(pointer_3 - 21);
                                LABEL_73:
                                    value_27 += pointer_13[4].m128i_i32[3] * *(pointer_3 - 20);
                                LABEL_74:
                                    value_27 += pointer_13[4].m128i_i32[2] * *(pointer_3 - 19);
                                LABEL_75:
                                    value_27 += pointer_13[4].m128i_i32[1] * *(pointer_3 - 18);
                                LABEL_76:
                                    value_27 += pointer_13[4].m128i_i32[0] * *(pointer_3 - 17);
                                LABEL_77:
                                    value_27 += pointer_13[3].m128i_i32[3] * *(pointer_3 - 16);
                                LABEL_78:
                                    value_27 += pointer_13[3].m128i_i32[2] * *(pointer_3 - 15);
                                LABEL_79:
                                    value_27 += pointer_13[3].m128i_i32[1] * *(pointer_3 - 14);
                                LABEL_80:
                                    value_27 += pointer_13[3].m128i_i32[0] * *(pointer_3 - 13);
                                LABEL_81:
                                    value_27 += pointer_13[2].m128i_i32[3] * *(pointer_3 - 12);
                                LABEL_82:
                                    value_27 += pointer_13[2].m128i_i32[2] * *(pointer_3 - 11);
                                LABEL_83:
                                    value_27 += pointer_13[2].m128i_i32[1] * *(pointer_3 - 10);
                                LABEL_84:
                                    value_27 += pointer_13[2].m128i_i32[0] * *(pointer_3 - 9);
                                LABEL_85:
                                    value_27 += pointer_13[1].m128i_i32[3] * *(pointer_3 - 8);
                                LABEL_86:
                                    value_27 += pointer_13[1].m128i_i32[2] * *(pointer_3 - 7);
                                LABEL_87:
                                    value_27 += pointer_13[1].m128i_i32[1] * *(pointer_3 - 6);
                                LABEL_88:
                                    value_27 += pointer_13[1].m128i_i32[0] * *(pointer_3 - 5);
                                LABEL_89:
                                    value_27 += pointer_13->m128i_i32[3] * *(pointer_3 - 4);
                                LABEL_90:
                                    value_27 += pointer_13->m128i_i32[2] * *(pointer_3 - 3);
                                LABEL_91:
                                    value_27 += pointer_13->m128i_i32[1] * *(pointer_3 - 2);
                                LABEL_92:
                                    value_27 += pointer_13->m128i_i32[0] * *(pointer_3 - 1);
                                    break;
                                default:
                                    break;
                                }
                                LOW32(value_28) = value_27 >> value_133;
                            LABEL_94:
                                *pointer_3++ += value_28;
                                --value_11;
                            } while (value_11);
                        }
                    LABEL_54:
                        value_4 = value_129;
                        pointer_2 = pointer_12;
                        value_7 = value_134;
                        goto LABEL_55;
                    }
                    value_12 = value_122;
                    value_13 = value_131;
                    if (value_115 >= 0x21)
                        assert_fail("drflac__decode_samples_with_residual__unencoded_s64",
                                    "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4941, "bitsPerSample > 0 && bitsPerSample <= 33");
                    if (value_140 >= 0x20u)
                        assert_fail("drflac__decode_samples_with_residual__unencoded_s64",
                                    "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 4942, "unencodedBitsPerSample <= 31");
                    if (!value_139)
                        goto LABEL_54;
                    value_14 = 0;
                    value_15 = value_132 - 32;
                    value_16 = value_132 - 8;
                    value_124 = value_139;
                    while (1) {
                        value_128 = 0;
                        if ((uint32)value_10) {
                            drflac_read_int32 = drflac__read_int32(pointer_1, value_10, &value_128);
                            value_10 = (uint32)value_130;
                            value_13 = value_131;
                            value_12 = value_122;
                            value_9 = value_135;
                            if (!drflac_read_int32)
                                return 0;
                        }
                        if (!value_9) {
                            value_18 = 0;
                            goto LABEL_51;
                        }
                        if (value_9 < 4) {
                            value_17 = 0;
                            value_18 = 0;
                        LABEL_49:
                            pointer_6 = &pointer_13->m128i_i32[value_17];
                            value_22 = -value_17;
                            do {
                                value_23 = *(uint64 *)(value_16 + 8 * value_22--) * *pointer_6++;
                                value_18 += value_23;
                            } while (value_13 != value_22);
                            goto LABEL_51;
                        }
                        if (value_9 >= 0x10) {
                            *(uint128 *)vector_1.m256i_i8 = 0u;
                            vector_1.m256i_i64[2] = 0;
                            vector_1.m256i_i64[3] = 0;
                            pointer_4 = pointer_13 + 3;
                            value_20 = 0;
                            *(uint128 *)vector_2.m256i_i8 = 0u;
                            vector_2.m256i_i64[2] = 0;
                            vector_2.m256i_i64[3] = 0;
                            *(uint128 *)vector_3.m256i_i8 = 0u;
                            vector_3.m256i_i64[2] = 0;
                            vector_3.m256i_i64[3] = 0;
                            *(uint128 *)vector_4.m256i_i8 = 0u;
                            vector_4.m256i_i64[2] = 0;
                            vector_4.m256i_i64[3] = 0;
                            do {
                                vector_5 = v256_permq(*(Vec256 *)(value_15 + 8 * value_20), 27);
                                vector_6 = v256_pmovsxdq(pointer_4[-3]);
                                vector_7 = v256_permq(*(Vec256 *)(value_15 + 8 * value_20 - 32), 27);
                                vector_8 = v256_pmovsxdq(pointer_4[-2]);
                                vector_9 = v256_permq(*(Vec256 *)(value_15 + 8 * value_20 - 64), 27);
                                vector_10 = v256_pmovsxdq(pointer_4[-1]);
                                vector_11 = v256_permq(*(Vec256 *)(value_15 + 8 * value_20 - 96), 27);
                                vector_12 = v256_pmovsxdq(*pointer_4);
                                value_20 -= 16;
                                pointer_4 += 4;
                                vector_1 = v256_paddq(v256_psllq(v256_paddq(v256_pmuludq(vector_5, v256_psrlq(vector_6, 32)),
                                                                            v256_pmuludq(v256_psrlq(vector_5, 32), vector_6)),
                                                                 32),
                                                      v256_paddq(v256_pmuludq(vector_5, vector_6), vector_1));
                                vector_2 = v256_paddq(v256_paddq(v256_pmuludq(vector_7, vector_8), vector_2),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_7, v256_psrlq(vector_8, 32)),
                                                                            v256_pmuludq(v256_psrlq(vector_7, 32), vector_8)),
                                                                 32));
                                vector_3 = v256_paddq(v256_paddq(v256_pmuludq(vector_9, vector_10), vector_3),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_9, v256_psrlq(vector_10, 32)),
                                                                            v256_pmuludq(vector_10, v256_psrlq(vector_9, 32))),
                                                                 32));
                                vector_4 = v256_paddq(v256_paddq(v256_pmuludq(vector_11, vector_12), vector_4),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_11, v256_psrlq(vector_12, 32)),
                                                                            v256_pmuludq(v256_psrlq(vector_11, 32), vector_12)),
                                                                 32));
                            } while (value_12 != value_20);
                            value_19 = value_116;
                            vector_13 = v256_paddq(vector_4, v256_paddq(vector_3, v256_paddq(vector_2, vector_1)));
                            vector_14 = v_paddq(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]);
                            value_18 = v_paddq(vector_14, v_pshufd(vector_14, 238)).m128i_u64[0];
                            if ((uint32)value_116 == (uint32)value_126)
                                goto LABEL_51;
                            value_17 = value_116;
                            if ((value_126 & 0xC) == 0)
                                goto LABEL_49;
                        } else {
                            value_19 = 0;
                            value_18 = 0;
                        }
                        *(uint128 *)vector_15.m256i_i8 = (uint64)value_18;
                        vector_15.m256i_i64[2] = 0;
                        vector_15.m256i_i64[3] = 0;
                        pointer_5 = (Vec128 *)((char *)pointer_13 + 4 * value_19);
                        value_21 = -value_19;
                        do {
                            vector_16 = v256_permq(*(Vec256 *)(value_15 + 8 * value_21), 27);
                            vector_17 = v256_pmovsxdq(*pointer_5);
                            value_21 -= 4;
                            ++pointer_5;
                            vector_15 = v256_paddq(v256_paddq(v256_pmuludq(vector_16, vector_17), vector_15),
                                                   v256_psllq(v256_paddq(v256_pmuludq(vector_16, v256_psrlq(vector_17, 32)),
                                                                         v256_pmuludq(v256_psrlq(vector_16, 32), vector_17)),
                                                              32));
                        } while (value_114 != value_21);
                        vector_18 = v_paddq(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2]);
                        value_18 = v_paddq(vector_18, v_pshufd(vector_18, 238)).m128i_u64[0];
                        value_17 = value_113;
                        if ((uint32)value_113 != (uint32)value_126)
                            goto LABEL_49;
                    LABEL_51:
                        value_24 = (value_18 >> value_121) + value_128;
                        if (value_24 < value_111 || value_24 > value_112)
                            return 0;
                        value_15 += 8;
                        value_16 += 8;
                        *(uint64 *)(value_132 + 8 * value_14++) = value_24;
                        if (value_14 == value_124)
                            goto LABEL_54;
                    }
                }
                return 0;
            }
        }
    }
    return value_2;
}

// Decodes one Rice coded partition with prediction.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/flac.s.
int64 drflac__decode_samples_with_residual(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    char value_1, value_54, value_104, value_156, value_208, value_262, value_315, value_365, value_417, value_469, value_523, value_537,
        value_538;
    uint32 value_2, value_4, value_17, value_19, value_20, value_67, value_69, value_70, value_117, value_118, value_120, value_121,
        value_132, value_169;
    uint32 value_170, value_172, value_173, value_184, value_213, value_225, value_226, value_228, value_278, value_280, value_281,
        value_328, value_330, value_331;
    uint32 value_378, value_379, value_381, value_382, value_393, value_430, value_431, value_433, value_434, value_445, value_485,
        value_486, value_488, value_490;
    uint32 value_528, value_529, value_530, value_532, value_535, value_540, value_541, value_545, value_547, value_548, value_550,
        value_551;
    int value_3, value_6, value_7, value_8, value_10, value_12, value_13, value_15, value_42, value_43, value_45, value_47, value_48,
        value_50;
    int drflac_reload_cache, value_57, value_58, value_60, value_62, value_63, value_65, value_92, value_93, value_95, value_97, value_98,
        value_100, drflac_reload_cache_2;
    int value_107, value_108, value_110, value_112, value_113, value_115, value_144, value_145, value_147, value_149, value_150, value_152,
        drflac_reload_cache_3, value_159;
    int value_160, value_162, value_164, value_165, value_167, value_196, value_197, value_199, value_201, value_202, value_204,
        drflac_reload_cache_4, value_214, value_215;
    int value_216, value_218, value_220, value_221, value_223, value_251, value_252, value_254, value_256, value_257, value_259,
        drflac_reload_cache_5, value_267, value_268;
    int value_269, value_271, value_273, value_274, value_276, value_303, value_304, value_306, value_308, value_309, value_311,
        drflac_reload_cache_6, value_318, value_319;
    int value_321, value_323, value_324, value_326, value_353, value_354, value_356, value_358, value_359, value_361, drflac_reload_cache_7,
        value_368, value_369, value_371;
    int value_373, value_374, value_376, value_405, value_406, value_408, value_410, value_411, value_413, drflac_reload_cache_8, value_420,
        value_421, value_423, value_425;
    int value_426, value_428, value_457, value_458, value_460, value_462, value_463, value_465, drflac_reload_cache_9, value_473, value_474,
        value_475, value_476, value_478;
    int value_480, value_481, value_483, value_512, value_513, value_515, value_517, value_518, value_520, drflac_reload_cache_10,
        value_527, value_531, value_533, value_534;
    int value_536, value_542, value_543, value_544, value_546, value_549, value_553;
    uint64 value_5, value_9, value_11, value_14, value_16, value_18, value_21, value_23, value_31, value_33, value_41, value_44, value_46,
        value_49;
    uint64 value_51, value_52, value_55, value_56, value_59, value_61, value_64, value_66, value_68, value_71, value_73, value_81, value_83,
        value_91;
    uint64 value_94, value_96, value_99, value_101, value_102, value_105, value_106, value_109, value_111, value_114, value_116, value_119,
        value_122, value_124;
    uint64 value_133, value_135, value_143, value_146, value_148, value_151, value_153, value_154, value_157, value_158, value_161,
        value_163, value_166, value_168;
    uint64 value_171, value_174, value_176, value_185, value_187, value_195, value_198, value_200, value_203, value_205, value_206,
        value_209, value_210, value_212;
    uint64 value_217, value_219, value_222, value_224, value_227, value_229, value_230, value_232, value_240, value_242, value_250,
        value_253, value_255, value_258;
    uint64 value_260, value_263, value_264, value_265, value_266, value_270, value_272, value_275, value_277, value_279, value_282,
        value_284, value_292, value_294;
    uint64 value_302, value_305, value_307, value_310, value_312, value_313, value_316, value_317, value_320, value_322, value_325,
        value_327, value_329, value_332;
    uint64 value_334, value_342, value_344, value_352, value_355, value_357, value_360, value_362, value_363, value_366, value_367,
        value_370, value_372, value_375;
    uint64 value_377, value_380, value_383, value_385, value_394, value_396, value_404, value_407, value_409, value_412, value_414,
        value_415, value_418, value_419;
    uint64 value_422, value_424, value_427, value_429, value_432, value_435, value_437, value_446, value_448, value_456, value_459,
        value_461, value_464, value_466;
    uint64 value_467, value_470, value_471, value_472, value_477, value_479, value_482, value_484, value_487, value_489, value_491,
        value_493, value_501, value_503;
    uint64 value_511, value_514, value_516, value_519, value_521, value_524, value_525, value_526;
    uint16 value_22, value_32, value_72, value_82, value_123, value_134, value_175, value_186, value_231, value_241, value_283, value_293,
        value_333, value_343;
    uint16 value_384, value_395, value_436, value_447, value_492, value_502;
    int16 value_24, value_25, value_26, value_27, value_28, value_29, value_30, value_34, value_35, value_36, value_37, value_38, value_39,
        value_40;
    int16 value_74, value_75, value_76, value_77, value_78, value_79, value_80, value_84, value_85, value_86, value_87, value_88, value_89,
        value_90;
    int16 value_125, value_126, value_127, value_128, value_129, value_130, value_131, value_136, value_137, value_138, value_139,
        value_140, value_141, value_142;
    int16 value_177, value_178, value_179, value_180, value_181, value_182, value_183, value_188, value_189, value_190, value_191,
        value_192, value_193, value_194;
    int16 value_233, value_234, value_235, value_236, value_237, value_238, value_239, value_243, value_244, value_245, value_246,
        value_247, value_248, value_249;
    int16 value_285, value_286, value_287, value_288, value_289, value_290, value_291, value_295, value_296, value_297, value_298,
        value_299, value_300, value_301;
    int16 value_335, value_336, value_337, value_338, value_339, value_340, value_341, value_345, value_346, value_347, value_348,
        value_349, value_350, value_351;
    int16 value_386, value_387, value_388, value_389, value_390, value_391, value_392, value_397, value_398, value_399, value_400,
        value_401, value_402, value_403;
    int16 value_438, value_439, value_440, value_441, value_442, value_443, value_444, value_449, value_450, value_451, value_452,
        value_453, value_454, value_455;
    int16 value_494, value_495, value_496, value_497, value_498, value_499, value_500, value_504, value_505, value_506, value_507,
        value_508, value_509, value_510;
    int64 result, value_53, value_103, value_155, value_207, value_211, value_261, value_314, value_364, value_416, value_468, value_522,
        value_539, value_552;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    pointer_2 = pointer_5;
    value_2 = arg_2;
    value_538 = arg_5;
    value_1 = arg_3;
    value_537 = arg_3;
    if (!(uint32)arg_4) {
        if (!(uint32)arg_2)
            return 1;
        value_211 = 0;
        value_549 = ~(-1 << arg_3);
        value_536 = (uint8)arg_3 + 1;
        value_545 = 63 - (uint8)arg_3;
        value_539 = (uint32)arg_2;
        value_212 = *((uint64 *)pointer_1 + 519);
        while (1) {
            value_214 = *((uint32 *)pointer_1 + 13);
            value_552 = value_211;
            if (!value_212)
                break;
            if (value_212 >> 60) {
                value_215 = flac_data_3483cb0[value_212 >> 60];
            } else {
                value_216 = 0;
                value_217 = value_212 << 32;
                if (HIGH32(value_212))
                    value_217 = value_212;
                LOW8(value_216) = HIGH32(value_212) == 0;
                value_218 = 32 * value_216;
                value_219 = value_217 << 16;
                value_220 = value_218 + 16;
                if (value_217 >= 0x1000000000000LL) {
                    value_219 = value_217;
                    value_220 = value_218;
                }
                value_221 = value_220 + 8;
                value_222 = value_219 << 8;
                if (value_219 >= 0x100000000000000LL) {
                    value_222 = value_219;
                    value_221 = value_220;
                }
                value_223 = value_221 + 4;
                value_224 = 16 * value_222;
                if (value_222 >= 0x1000000000000000LL) {
                    value_224 = value_222;
                    value_223 = value_221;
                }
                value_215 = flac_data_3483cb0[value_224 >> 60] + value_223;
            }
            value_225 = value_215 - 1;
            if (value_225 > 0x3F)
                break;
            value_226 = value_225;
        LABEL_274:
            value_227 = value_212 << value_226;
            value_228 = value_226 + value_214;
            value_229 = value_227 >> value_545;
            if (value_228 <= value_545) {
                value_212 = value_227 << value_536;
                value_213 = value_536 + value_228;
            } else {
                value_213 = value_228 - value_545;
                if (value_213 - 1 >= 0x1F)
                    goto LABEL_682;
                value_230 = *((uint32 *)pointer_1 + 12);
                if (value_230 > 0x1FF) {
                    drflac_reload_cache_5 = drflac__reload_cache(pointer_1);
                    result = 0;
                    if (!drflac_reload_cache_5)
                        return result;
                    value_261 = *((uint32 *)pointer_1 + 13);
                    value_262 = value_213;
                    if (64 - value_261 < (uint64)value_213)
                        return result;
                    value_263 = *((uint64 *)pointer_1 + 519);
                    value_213 += value_261;
                } else {
                    value_231 = *((uint16 *)pointer_1 + 2080);
                    value_232 = *((uint64 *)pointer_1 + 521);
                    switch (*((uint32 *)pointer_1 + 1044)) {
                    case 0:
                        value_233 = flac_data_3483ab0[HIGH8(value_232) ^ HIGH8(value_231)];
                        value_234 = flac_data_3483ab0[(uint8)(HIGH8(value_233) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_232))];
                        value_235 = flac_data_3483ab0[(uint8)(HIGH8(value_234) ^ value_233 ^ BYTE5(value_232))];
                        value_236 = flac_data_3483ab0[(uint8)(HIGH8(value_235) ^ value_234 ^ BYTE4(value_232))];
                        value_237 = flac_data_3483ab0[BYTE3(value_232) ^ (uint8)(HIGH8(value_236) ^ value_235)];
                        value_238 = flac_data_3483ab0[(uint8)(BYTE2(value_232) ^ HIGH8(value_237) ^ value_236)];
                        value_239 = flac_data_3483ab0[(uint8)(HIGH8(value_238) ^ BYTE1(value_232) ^ value_237)];
                        *((uint16 *)pointer_1 + 2080) =
                            flac_data_3483ab0[(uint8)(value_232 ^ HIGH8(value_239) ^ value_238)] ^ (value_239 << 8);
                        goto LABEL_320;
                    case 1:
                        value_231 = flac_data_3483ab0[(uint8)(HIGH8(value_231) ^ BYTE6(value_232))] ^ (value_231 << 8);
                        goto LABEL_313;
                    case 2:
                    LABEL_313:
                        value_231 = flac_data_3483ab0[(uint8)(HIGH8(value_231) ^ BYTE5(value_232))] ^ (value_231 << 8);
                        goto LABEL_314;
                    case 3:
                    LABEL_314:
                        value_231 = flac_data_3483ab0[(uint8)(HIGH8(value_231) ^ BYTE4(value_232))] ^ (value_231 << 8);
                        goto LABEL_315;
                    case 4:
                    LABEL_315:
                        value_231 = flac_data_3483ab0[BYTE3(value_232) ^ HIGH8(value_231)] ^ (value_231 << 8);
                        goto LABEL_316;
                    case 5:
                    LABEL_316:
                        value_231 = flac_data_3483ab0[(uint8)(BYTE2(value_232) ^ HIGH8(value_231))] ^ (value_231 << 8);
                        goto LABEL_317;
                    case 6:
                    LABEL_317:
                        value_231 = flac_data_3483ab0[(uint8)(HIGH8(value_231) ^ BYTE1(value_232))] ^ (value_231 << 8);
                        goto LABEL_318;
                    case 7:
                    LABEL_318:
                        value_231 = flac_data_3483ab0[(uint8)(HIGH8(value_231) ^ value_232)] ^ (value_231 << 8);
                        break;
                    default:
                        break;
                    }
                    *((uint16 *)pointer_1 + 2080) = value_231;
                    *((uint32 *)pointer_1 + 1044) = 0;
                LABEL_320:
                    value_262 = value_213;
                    *((uint32 *)pointer_1 + 12) = value_230 + 1;
                    value_264 = swap_bytes64(*((uint64 *)pointer_1 + value_230 + 7));
                    *((uint64 *)pointer_1 + 521) = value_264;
                    value_263 = value_264;
                }
                value_265 = value_263 >> -value_262;
                value_212 = value_263 << value_262;
                LOW32(value_229) = value_265 | value_229;
            }
            *((uint64 *)pointer_1 + 519) = value_212;
            *((uint32 *)pointer_1 + 13) = value_213;
            pointer_5[value_552] = flac_data_aeed10[(value_549 & (uint32)value_229 | (value_225 << value_537)) & 1] ^
                                   ((value_549 & (uint32)value_229 | (value_225 << value_537)) >> 1);
            value_211 = value_552 + 1;
            if (value_552 + 1 == value_539)
                return 1;
        }
        value_225 = 64 - value_214;
        while (1) {
            value_240 = *((uint32 *)pointer_1 + 12);
            if (value_240 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_212 = *((uint64 *)pointer_1 + 519);
                value_214 = *((uint32 *)pointer_1 + 13);
                if (value_212) {
                LABEL_297:
                    if (value_212 >> 60) {
                        value_251 = flac_data_3483cb0[value_212 >> 60];
                    } else {
                        value_252 = 0;
                        value_253 = value_212 << 32;
                        if (HIGH32(value_212))
                            value_253 = value_212;
                        LOW8(value_252) = HIGH32(value_212) == 0;
                        value_254 = 32 * value_252;
                        value_255 = value_253 << 16;
                        value_256 = value_254 + 16;
                        if (value_253 >= 0x1000000000000LL) {
                            value_255 = value_253;
                            value_256 = value_254;
                        }
                        value_257 = value_256 + 8;
                        value_258 = value_255 << 8;
                        if (value_255 >= 0x100000000000000LL) {
                            value_258 = value_255;
                            value_257 = value_256;
                        }
                        value_259 = value_257 + 4;
                        value_260 = 16 * value_258;
                        if (value_258 >= 0x1000000000000000LL) {
                            value_260 = value_258;
                            value_259 = value_257;
                        }
                        value_251 = flac_data_3483cb0[value_260 >> 60] + value_259;
                    }
                    value_226 = value_251 - 1;
                    goto LABEL_281;
                }
            } else {
                value_241 = *((uint16 *)pointer_1 + 2080);
                value_242 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_243 = flac_data_3483ab0[HIGH8(value_242) ^ HIGH8(value_241)];
                    value_244 = flac_data_3483ab0[(uint8)(HIGH8(value_243) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_242))];
                    value_245 = flac_data_3483ab0[(uint8)(HIGH8(value_244) ^ value_243 ^ BYTE5(value_242))];
                    value_246 = flac_data_3483ab0[(uint8)(HIGH8(value_245) ^ value_244 ^ BYTE4(value_242))];
                    value_247 = flac_data_3483ab0[BYTE3(value_242) ^ (uint8)(HIGH8(value_246) ^ value_245)];
                    value_248 = flac_data_3483ab0[(uint8)(BYTE2(value_242) ^ HIGH8(value_247) ^ value_246)];
                    value_249 = flac_data_3483ab0[(uint8)(HIGH8(value_248) ^ BYTE1(value_242) ^ value_247)];
                    *((uint16 *)pointer_1 + 2080) =
                        flac_data_3483ab0[(uint8)(value_242 ^ ((uint16)(value_249 ^ (value_248 << 8)) >> 8))] ^ (value_249 << 8);
                    goto LABEL_296;
                case 1:
                    value_241 = flac_data_3483ab0[(uint8)(HIGH8(value_241) ^ BYTE6(value_242))] ^ (value_241 << 8);
                    goto LABEL_289;
                case 2:
                LABEL_289:
                    value_241 = flac_data_3483ab0[(uint8)(HIGH8(value_241) ^ BYTE5(value_242))] ^ (value_241 << 8);
                    goto LABEL_290;
                case 3:
                LABEL_290:
                    value_241 = flac_data_3483ab0[(uint8)(HIGH8(value_241) ^ BYTE4(value_242))] ^ (value_241 << 8);
                    goto LABEL_291;
                case 4:
                LABEL_291:
                    value_241 = flac_data_3483ab0[BYTE3(value_242) ^ HIGH8(value_241)] ^ (value_241 << 8);
                    goto LABEL_292;
                case 5:
                LABEL_292:
                    value_241 = flac_data_3483ab0[(uint8)(BYTE2(value_242) ^ HIGH8(value_241))] ^ (value_241 << 8);
                    goto LABEL_293;
                case 6:
                LABEL_293:
                    value_241 = flac_data_3483ab0[(uint8)((uint16)(value_241 ^ value_242) >> 8)] ^ (value_241 << 8);
                    goto LABEL_294;
                case 7:
                LABEL_294:
                    value_241 = flac_data_3483ab0[(uint8)(HIGH8(value_241) ^ value_242)] ^ (value_241 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_241;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_296:
                value_214 = 0;
                *((uint32 *)pointer_1 + 12) = value_240 + 1;
                value_250 = swap_bytes64(*((uint64 *)pointer_1 + value_240 + 7));
                *((uint64 *)pointer_1 + 521) = value_250;
                value_212 = value_250;
                if (value_250)
                    goto LABEL_297;
            }
            value_226 = 64;
        LABEL_281:
            value_225 += value_226;
            if (value_226 < 0x40)
                goto LABEL_274;
        }
    }
    value_533 = (uint8)arg_3;
    value_535 = arg_4;
    value_3 = arg_2 & 0xFFFFFFFC;
    value_531 = ~(-1 << arg_3);
    value_530 = value_553 + arg_1;
    if (value_553 + (uint32)arg_1 - __lzcnt(arg_4) + 32 >= 0x21) {
        value_4 = value_2 & 0xFFFFFFFC;
        if (!value_3)
            goto LABEL_575;
        value_543 = value_533 + 1;
        value_541 = 63 - value_533;
        value_266 = *((uint64 *)pointer_1 + 519);
        value_267 = *((uint32 *)pointer_1 + 13);
        if (value_266) {
            if (value_266 >> 60) {
                value_268 = flac_data_3483cb0[value_266 >> 60];
            } else {
                value_269 = 0;
                value_270 = value_266 << 32;
                if (HIGH32(value_266))
                    value_270 = *((uint64 *)pointer_1 + 519);
                LOW8(value_269) = HIGH32(value_266) == 0;
                value_271 = 32 * value_269;
                value_272 = value_270 << 16;
                value_273 = value_271 + 16;
                if (value_270 >= 0x1000000000000LL) {
                    value_272 = value_270;
                    value_273 = value_271;
                }
                value_274 = value_273 + 8;
                value_275 = value_272 << 8;
                if (value_272 >= 0x100000000000000LL) {
                    value_275 = value_272;
                    value_274 = value_273;
                }
                value_276 = value_274 + 4;
                value_277 = 16 * value_275;
                if (value_275 >= 0x1000000000000000LL) {
                    value_277 = value_275;
                    value_276 = value_274;
                }
                value_268 = flac_data_3483cb0[value_277 >> 60] + value_276;
            }
            value_278 = value_268 - 1;
            if (value_278 <= 0x3F) {
            LABEL_336:
                value_279 = value_266 << value_278;
                value_280 = value_278 + value_267;
                if (value_280 <= value_541) {
                    value_313 = value_279 << ((uint8)value_533 + 1);
                    value_281 = value_543 + value_280;
                } else {
                    value_281 = value_280 - value_541;
                    if (value_281 - 1 >= 0x1F)
                        goto LABEL_682;
                    value_282 = *((uint32 *)pointer_1 + 12);
                    if (value_282 > 0x1FF) {
                        drflac_reload_cache_6 = drflac__reload_cache(pointer_1);
                        result = 0;
                        if (!drflac_reload_cache_6)
                            return result;
                        value_314 = *((uint32 *)pointer_1 + 13);
                        value_315 = value_281;
                        if (64 - value_314 < (uint64)value_281)
                            return result;
                        value_316 = *((uint64 *)pointer_1 + 519);
                        value_281 += value_314;
                    } else {
                        value_283 = *((uint16 *)pointer_1 + 2080);
                        value_284 = *((uint64 *)pointer_1 + 521);
                        switch (*((uint32 *)pointer_1 + 1044)) {
                        case 0:
                            value_285 = flac_data_3483ab0[HIGH8(value_284) ^ HIGH8(value_283)];
                            value_286 = flac_data_3483ab0[(uint8)(HIGH8(value_285) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_284))];
                            value_287 = flac_data_3483ab0[(uint8)(HIGH8(value_286) ^ value_285 ^ BYTE5(value_284))];
                            value_288 = flac_data_3483ab0[(uint8)(HIGH8(value_287) ^ value_286 ^ BYTE4(value_284))];
                            value_289 = flac_data_3483ab0[BYTE3(value_284) ^ (uint8)(HIGH8(value_288) ^ value_287)];
                            value_290 = flac_data_3483ab0[(uint8)(BYTE2(value_284) ^ HIGH8(value_289) ^ value_288)];
                            value_291 = flac_data_3483ab0[(uint8)(HIGH8(value_290) ^ BYTE1(value_284) ^ value_289)];
                            *((uint16 *)pointer_1 + 2080) =
                                flac_data_3483ab0[(uint8)(value_284 ^ HIGH8(value_291) ^ value_290)] ^ (value_291 << 8);
                            goto LABEL_383;
                        case 1:
                            value_283 = flac_data_3483ab0[(uint8)(HIGH8(value_283) ^ BYTE6(value_284))] ^ (value_283 << 8);
                            goto LABEL_376;
                        case 2:
                        LABEL_376:
                            value_283 = flac_data_3483ab0[(uint8)(HIGH8(value_283) ^ BYTE5(value_284))] ^ (value_283 << 8);
                            goto LABEL_377;
                        case 3:
                        LABEL_377:
                            value_283 = flac_data_3483ab0[(uint8)(HIGH8(value_283) ^ BYTE4(value_284))] ^ (value_283 << 8);
                            goto LABEL_378;
                        case 4:
                        LABEL_378:
                            value_283 = flac_data_3483ab0[BYTE3(value_284) ^ HIGH8(value_283)] ^ (value_283 << 8);
                            goto LABEL_379;
                        case 5:
                        LABEL_379:
                            value_283 = flac_data_3483ab0[(uint8)(BYTE2(value_284) ^ HIGH8(value_283))] ^ (value_283 << 8);
                            goto LABEL_380;
                        case 6:
                        LABEL_380:
                            value_283 = flac_data_3483ab0[(uint8)(HIGH8(value_283) ^ BYTE1(value_284))] ^ (value_283 << 8);
                            goto LABEL_381;
                        case 7:
                        LABEL_381:
                            value_283 = flac_data_3483ab0[(uint8)(HIGH8(value_283) ^ value_284)] ^ (value_283 << 8);
                            break;
                        default:
                            break;
                        }
                        *((uint16 *)pointer_1 + 2080) = value_283;
                        *((uint32 *)pointer_1 + 1044) = 0;
                    LABEL_383:
                        *((uint32 *)pointer_1 + 12) = value_282 + 1;
                        value_315 = value_281;
                        value_317 = swap_bytes64(*((uint64 *)pointer_1 + value_282 + 7));
                        *((uint64 *)pointer_1 + 521) = value_317;
                        value_316 = value_317;
                    }
                    value_313 = value_316 << value_315;
                }
                *((uint64 *)pointer_1 + 519) = value_313;
                *((uint32 *)pointer_1 + 13) = value_281;
                if (value_313) {
                    if (value_313 >> 60) {
                        value_318 = flac_data_3483cb0[value_313 >> 60];
                    } else {
                        value_319 = 0;
                        value_320 = value_313 << 32;
                        if (HIGH32(value_313))
                            value_320 = value_313;
                        LOW8(value_319) = HIGH32(value_313) == 0;
                        value_321 = 32 * value_319;
                        value_322 = value_320 << 16;
                        value_323 = value_321 + 16;
                        if (value_320 >= 0x1000000000000LL) {
                            value_322 = value_320;
                            value_323 = value_321;
                        }
                        value_324 = value_323 + 8;
                        value_325 = value_322 << 8;
                        if (value_322 >= 0x100000000000000LL) {
                            value_325 = value_322;
                            value_324 = value_323;
                        }
                        value_326 = value_324 + 4;
                        value_327 = 16 * value_325;
                        if (value_325 >= 0x1000000000000000LL) {
                            value_327 = value_325;
                            value_326 = value_324;
                        }
                        value_318 = flac_data_3483cb0[value_327 >> 60] + value_326;
                    }
                    value_328 = value_318 - 1;
                    if (value_328 <= 0x3F) {
                    LABEL_398:
                        value_329 = value_313 << value_328;
                        value_330 = value_328 + value_281;
                        if (value_330 <= value_541) {
                            value_363 = value_329 << ((uint8)value_533 + 1);
                            value_331 = value_543 + value_330;
                        } else {
                            value_331 = value_330 - value_541;
                            if (value_331 - 1 >= 0x1F)
                                goto LABEL_682;
                            value_332 = *((uint32 *)pointer_1 + 12);
                            if (value_332 > 0x1FF) {
                                drflac_reload_cache_7 = drflac__reload_cache(pointer_1);
                                result = 0;
                                if (!drflac_reload_cache_7)
                                    return result;
                                value_364 = *((uint32 *)pointer_1 + 13);
                                value_365 = value_331;
                                if (64 - value_364 < (uint64)value_331)
                                    return result;
                                value_366 = *((uint64 *)pointer_1 + 519);
                                value_331 += value_364;
                            } else {
                                value_333 = *((uint16 *)pointer_1 + 2080);
                                value_334 = *((uint64 *)pointer_1 + 521);
                                switch (*((uint32 *)pointer_1 + 1044)) {
                                case 0:
                                    value_335 = flac_data_3483ab0[HIGH8(value_334) ^ HIGH8(value_333)];
                                    value_336 =
                                        flac_data_3483ab0[(uint8)(HIGH8(value_335) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_334))];
                                    value_337 = flac_data_3483ab0[(uint8)(HIGH8(value_336) ^ value_335 ^ BYTE5(value_334))];
                                    value_338 = flac_data_3483ab0[(uint8)(HIGH8(value_337) ^ value_336 ^ BYTE4(value_334))];
                                    value_339 = flac_data_3483ab0[BYTE3(value_334) ^ (uint8)(HIGH8(value_338) ^ value_337)];
                                    value_340 = flac_data_3483ab0[(uint8)(BYTE2(value_334) ^ HIGH8(value_339) ^ value_338)];
                                    value_341 = flac_data_3483ab0[(uint8)(HIGH8(value_340) ^ BYTE1(value_334) ^ value_339)];
                                    *((uint16 *)pointer_1 + 2080) =
                                        flac_data_3483ab0[(uint8)(value_334 ^ HIGH8(value_341) ^ value_340)] ^ (value_341 << 8);
                                    goto LABEL_445;
                                case 1:
                                    value_333 = flac_data_3483ab0[(uint8)(HIGH8(value_333) ^ BYTE6(value_334))] ^ (value_333 << 8);
                                    goto LABEL_438;
                                case 2:
                                LABEL_438:
                                    value_333 = flac_data_3483ab0[(uint8)(HIGH8(value_333) ^ BYTE5(value_334))] ^ (value_333 << 8);
                                    goto LABEL_439;
                                case 3:
                                LABEL_439:
                                    value_333 = flac_data_3483ab0[(uint8)(HIGH8(value_333) ^ BYTE4(value_334))] ^ (value_333 << 8);
                                    goto LABEL_440;
                                case 4:
                                LABEL_440:
                                    value_333 = flac_data_3483ab0[BYTE3(value_334) ^ HIGH8(value_333)] ^ (value_333 << 8);
                                    goto LABEL_441;
                                case 5:
                                LABEL_441:
                                    value_333 = flac_data_3483ab0[(uint8)(BYTE2(value_334) ^ HIGH8(value_333))] ^ (value_333 << 8);
                                    goto LABEL_442;
                                case 6:
                                LABEL_442:
                                    value_333 = flac_data_3483ab0[(uint8)(HIGH8(value_333) ^ BYTE1(value_334))] ^ (value_333 << 8);
                                    goto LABEL_443;
                                case 7:
                                LABEL_443:
                                    value_333 = flac_data_3483ab0[(uint8)(HIGH8(value_333) ^ value_334)] ^ (value_333 << 8);
                                    break;
                                default:
                                    break;
                                }
                                *((uint16 *)pointer_1 + 2080) = value_333;
                                *((uint32 *)pointer_1 + 1044) = 0;
                            LABEL_445:
                                *((uint32 *)pointer_1 + 12) = value_332 + 1;
                                value_365 = value_331;
                                value_367 = swap_bytes64(*((uint64 *)pointer_1 + value_332 + 7));
                                *((uint64 *)pointer_1 + 521) = value_367;
                                value_366 = value_367;
                            }
                            value_363 = value_366 << value_365;
                        }
                        *((uint64 *)pointer_1 + 519) = value_363;
                        *((uint32 *)pointer_1 + 13) = value_331;
                        if (value_363) {
                            if (value_363 >> 60) {
                                value_368 = flac_data_3483cb0[value_363 >> 60];
                            } else {
                                value_369 = 0;
                                value_370 = value_363 << 32;
                                if (HIGH32(value_363))
                                    value_370 = value_363;
                                LOW8(value_369) = HIGH32(value_363) == 0;
                                value_371 = 32 * value_369;
                                value_372 = value_370 << 16;
                                value_373 = value_371 + 16;
                                if (value_370 >= 0x1000000000000LL) {
                                    value_372 = value_370;
                                    value_373 = value_371;
                                }
                                value_374 = value_373 + 8;
                                value_375 = value_372 << 8;
                                if (value_372 >= 0x100000000000000LL) {
                                    value_375 = value_372;
                                    value_374 = value_373;
                                }
                                value_376 = value_374 + 4;
                                value_377 = 16 * value_375;
                                if (value_375 >= 0x1000000000000000LL) {
                                    value_377 = value_375;
                                    value_376 = value_374;
                                }
                                value_368 = flac_data_3483cb0[value_377 >> 60] + value_376;
                            }
                            value_378 = value_368 - 1;
                            if (value_378 <= 0x3F) {
                                value_379 = value_378;
                            LABEL_461:
                                value_380 = value_363 << value_379;
                                value_381 = value_379 + value_331;
                                if (value_381 <= value_541) {
                                    value_415 = value_380 << ((uint8)value_533 + 1);
                                    value_382 = value_543 + value_381;
                                } else {
                                    value_382 = value_381 - value_541;
                                    if (value_382 - 1 >= 0x1F)
                                        goto LABEL_682;
                                    value_383 = *((uint32 *)pointer_1 + 12);
                                    if (value_383 > 0x1FF) {
                                        drflac_reload_cache_8 = drflac__reload_cache(pointer_1);
                                        result = 0;
                                        if (!drflac_reload_cache_8)
                                            return result;
                                        value_416 = *((uint32 *)pointer_1 + 13);
                                        value_417 = value_382;
                                        if (64 - value_416 < (uint64)value_382)
                                            return result;
                                        value_418 = *((uint64 *)pointer_1 + 519);
                                        value_382 += value_416;
                                    } else {
                                        value_384 = *((uint16 *)pointer_1 + 2080);
                                        value_385 = *((uint64 *)pointer_1 + 521);
                                        switch (*((uint32 *)pointer_1 + 1044)) {
                                        case 0:
                                            value_386 = flac_data_3483ab0[HIGH8(value_385) ^ HIGH8(value_384)];
                                            value_387 = flac_data_3483ab0[(uint8)(HIGH8(value_386) ^ *((uint16 *)pointer_1 + 2080) ^
                                                                                  BYTE6(value_385))];
                                            value_388 = flac_data_3483ab0[(uint8)(HIGH8(value_387) ^ value_386 ^ BYTE5(value_385))];
                                            value_389 = flac_data_3483ab0[(uint8)(HIGH8(value_388) ^ value_387 ^ BYTE4(value_385))];
                                            value_390 = flac_data_3483ab0[BYTE3(value_385) ^ (uint8)(HIGH8(value_389) ^ value_388)];
                                            value_391 = flac_data_3483ab0[(uint8)(BYTE2(value_385) ^ HIGH8(value_390) ^ value_389)];
                                            value_392 = flac_data_3483ab0[(uint8)(HIGH8(value_391) ^ BYTE1(value_385) ^ value_390)];
                                            *((uint16 *)pointer_1 + 2080) =
                                                flac_data_3483ab0[(uint8)(value_385 ^ HIGH8(value_392) ^ value_391)] ^ (value_392 << 8);
                                            goto LABEL_508;
                                        case 1:
                                            value_384 = flac_data_3483ab0[(uint8)(HIGH8(value_384) ^ BYTE6(value_385))] ^ (value_384 << 8);
                                            goto LABEL_501;
                                        case 2:
                                        LABEL_501:
                                            value_384 = flac_data_3483ab0[(uint8)(HIGH8(value_384) ^ BYTE5(value_385))] ^ (value_384 << 8);
                                            goto LABEL_502;
                                        case 3:
                                        LABEL_502:
                                            value_384 = flac_data_3483ab0[(uint8)(HIGH8(value_384) ^ BYTE4(value_385))] ^ (value_384 << 8);
                                            goto LABEL_503;
                                        case 4:
                                        LABEL_503:
                                            value_384 = flac_data_3483ab0[BYTE3(value_385) ^ HIGH8(value_384)] ^ (value_384 << 8);
                                            goto LABEL_504;
                                        case 5:
                                        LABEL_504:
                                            value_384 = flac_data_3483ab0[(uint8)(BYTE2(value_385) ^ HIGH8(value_384))] ^ (value_384 << 8);
                                            goto LABEL_505;
                                        case 6:
                                        LABEL_505:
                                            value_384 = flac_data_3483ab0[(uint8)(HIGH8(value_384) ^ BYTE1(value_385))] ^ (value_384 << 8);
                                            goto LABEL_506;
                                        case 7:
                                        LABEL_506:
                                            value_384 = flac_data_3483ab0[(uint8)(HIGH8(value_384) ^ value_385)] ^ (value_384 << 8);
                                            break;
                                        default:
                                            break;
                                        }
                                        *((uint16 *)pointer_1 + 2080) = value_384;
                                        *((uint32 *)pointer_1 + 1044) = 0;
                                    LABEL_508:
                                        *((uint32 *)pointer_1 + 12) = value_383 + 1;
                                        value_417 = value_382;
                                        value_419 = swap_bytes64(*((uint64 *)pointer_1 + value_383 + 7));
                                        *((uint64 *)pointer_1 + 521) = value_419;
                                        value_418 = value_419;
                                    }
                                    value_415 = value_418 << value_417;
                                }
                                *((uint64 *)pointer_1 + 519) = value_415;
                                *((uint32 *)pointer_1 + 13) = value_382;
                                if (value_415) {
                                    if (value_415 >> 60) {
                                        value_420 = flac_data_3483cb0[value_415 >> 60];
                                    } else {
                                        value_421 = 0;
                                        value_422 = value_415 << 32;
                                        if (HIGH32(value_415))
                                            value_422 = value_415;
                                        LOW8(value_421) = HIGH32(value_415) == 0;
                                        value_423 = 32 * value_421;
                                        value_424 = value_422 << 16;
                                        value_425 = value_423 + 16;
                                        if (value_422 >= 0x1000000000000LL) {
                                            value_424 = value_422;
                                            value_425 = value_423;
                                        }
                                        value_426 = value_425 + 8;
                                        value_427 = value_424 << 8;
                                        if (value_424 >= 0x100000000000000LL) {
                                            value_427 = value_424;
                                            value_426 = value_425;
                                        }
                                        value_428 = value_426 + 4;
                                        value_429 = 16 * value_427;
                                        if (value_427 >= 0x1000000000000000LL) {
                                            value_429 = value_427;
                                            value_428 = value_426;
                                        }
                                        value_420 = flac_data_3483cb0[value_429 >> 60] + value_428;
                                    }
                                    value_430 = value_420 - 1;
                                    if (value_430 <= 0x3F) {
                                        value_431 = value_430;
                                    LABEL_524:
                                        value_432 = value_415 << value_431;
                                        value_433 = value_431 + value_382;
                                        if (value_433 <= value_541) {
                                            value_467 = value_432 << value_543;
                                            value_434 = value_543 + value_433;
                                        } else {
                                            value_434 = value_433 - value_541;
                                            if (value_434 - 1 >= 0x1F)
                                                goto LABEL_682;
                                            value_435 = *((uint32 *)pointer_1 + 12);
                                            if (value_435 > 0x1FF) {
                                                drflac_reload_cache_9 = drflac__reload_cache(pointer_1);
                                                result = 0;
                                                if (!drflac_reload_cache_9)
                                                    return result;
                                                value_468 = *((uint32 *)pointer_1 + 13);
                                                value_469 = value_434;
                                                if (64 - value_468 < (uint64)value_434)
                                                    return result;
                                                value_470 = *((uint64 *)pointer_1 + 519);
                                                value_434 += value_468;
                                            } else {
                                                value_436 = *((uint16 *)pointer_1 + 2080);
                                                value_437 = *((uint64 *)pointer_1 + 521);
                                                switch (*((uint32 *)pointer_1 + 1044)) {
                                                case 0:
                                                    value_438 = flac_data_3483ab0[HIGH8(value_437) ^ HIGH8(value_436)];
                                                    value_439 = flac_data_3483ab0[(uint8)(HIGH8(value_438) ^ *((uint16 *)pointer_1 + 2080) ^
                                                                                          BYTE6(value_437))];
                                                    value_440 = flac_data_3483ab0[(uint8)(HIGH8(value_439) ^ value_438 ^ BYTE5(value_437))];
                                                    value_441 = flac_data_3483ab0[(uint8)(HIGH8(value_440) ^ value_439 ^ BYTE4(value_437))];
                                                    value_442 = flac_data_3483ab0[BYTE3(value_437) ^ (uint8)(HIGH8(value_441) ^ value_440)];
                                                    value_443 = flac_data_3483ab0[(uint8)(BYTE2(value_437) ^ HIGH8(value_442) ^ value_441)];
                                                    value_444 = flac_data_3483ab0[(uint8)(HIGH8(value_443) ^ BYTE1(value_437) ^ value_442)];
                                                    *((uint16 *)pointer_1 + 2080) =
                                                        flac_data_3483ab0[(uint8)(value_437 ^
                                                                                  ((uint16)(value_444 ^ (value_443 << 8)) >> 8))] ^
                                                        (value_444 << 8);
                                                    goto LABEL_571;
                                                case 1:
                                                    value_436 =
                                                        flac_data_3483ab0[(uint8)(HIGH8(value_436) ^ BYTE6(value_437))] ^ (value_436 << 8);
                                                    goto LABEL_564;
                                                case 2:
                                                LABEL_564:
                                                    value_436 =
                                                        flac_data_3483ab0[(uint8)(HIGH8(value_436) ^ BYTE5(value_437))] ^ (value_436 << 8);
                                                    goto LABEL_565;
                                                case 3:
                                                LABEL_565:
                                                    value_436 =
                                                        flac_data_3483ab0[(uint8)(HIGH8(value_436) ^ BYTE4(value_437))] ^ (value_436 << 8);
                                                    goto LABEL_566;
                                                case 4:
                                                LABEL_566:
                                                    value_436 = flac_data_3483ab0[BYTE3(value_437) ^ HIGH8(value_436)] ^ (value_436 << 8);
                                                    goto LABEL_567;
                                                case 5:
                                                LABEL_567:
                                                    value_436 =
                                                        flac_data_3483ab0[(uint8)(BYTE2(value_437) ^ HIGH8(value_436))] ^ (value_436 << 8);
                                                    goto LABEL_568;
                                                case 6:
                                                LABEL_568:
                                                    value_436 =
                                                        flac_data_3483ab0[(uint8)(HIGH8(value_436) ^ BYTE1(value_437))] ^ (value_436 << 8);
                                                    goto LABEL_569;
                                                case 7:
                                                LABEL_569:
                                                    value_436 = flac_data_3483ab0[(uint8)(HIGH8(value_436) ^ value_437)] ^ (value_436 << 8);
                                                    break;
                                                default:
                                                    break;
                                                }
                                                *((uint16 *)pointer_1 + 2080) = value_436;
                                                *((uint32 *)pointer_1 + 1044) = 0;
                                            LABEL_571:
                                                *((uint32 *)pointer_1 + 12) = value_435 + 1;
                                                value_469 = value_434;
                                                value_471 = swap_bytes64(*((uint64 *)pointer_1 + value_435 + 7));
                                                *((uint64 *)pointer_1 + 521) = value_471;
                                                value_470 = value_471;
                                            }
                                            value_467 = value_470 << value_469;
                                        }
                                        *((uint64 *)pointer_1 + 519) = value_467;
                                        *((uint32 *)pointer_1 + 13) = value_434;
                                        if (value_535 < 0x21)
                                            __asm { jmp     [rbp+var_120] }
                                            goto LABEL_683;
                                    }
                                }
                                value_445 = 64 - value_382;
                                while (1) {
                                    value_446 = *((uint32 *)pointer_1 + 12);
                                    if (value_446 > 0x1FF) {
                                        if (!(uint32)drflac__reload_cache(pointer_1))
                                            return 0;
                                        value_415 = *((uint64 *)pointer_1 + 519);
                                        value_382 = *((uint32 *)pointer_1 + 13);
                                        if (value_415) {
                                        LABEL_547:
                                            if (value_415 >> 60) {
                                                value_457 = flac_data_3483cb0[value_415 >> 60];
                                            } else {
                                                value_458 = 0;
                                                value_459 = value_415 << 32;
                                                if (HIGH32(value_415))
                                                    value_459 = value_415;
                                                LOW8(value_458) = HIGH32(value_415) == 0;
                                                value_460 = 32 * value_458;
                                                value_461 = value_459 << 16;
                                                value_462 = value_460 + 16;
                                                if (value_459 >= 0x1000000000000LL) {
                                                    value_461 = value_459;
                                                    value_462 = value_460;
                                                }
                                                value_463 = value_462 + 8;
                                                value_464 = value_461 << 8;
                                                if (value_461 >= 0x100000000000000LL) {
                                                    value_464 = value_461;
                                                    value_463 = value_462;
                                                }
                                                value_465 = value_463 + 4;
                                                value_466 = 16 * value_464;
                                                if (value_464 >= 0x1000000000000000LL) {
                                                    value_466 = value_464;
                                                    value_465 = value_463;
                                                }
                                                value_457 = flac_data_3483cb0[value_466 >> 60] + value_465;
                                            }
                                            value_431 = value_457 - 1;
                                            goto LABEL_531;
                                        }
                                    } else {
                                        value_447 = *((uint16 *)pointer_1 + 2080);
                                        value_448 = *((uint64 *)pointer_1 + 521);
                                        switch (*((uint32 *)pointer_1 + 1044)) {
                                        case 0:
                                            value_449 = flac_data_3483ab0[HIGH8(value_448) ^ HIGH8(value_447)];
                                            value_450 = flac_data_3483ab0[(uint8)(HIGH8(value_449) ^ *((uint16 *)pointer_1 + 2080) ^
                                                                                  BYTE6(value_448))];
                                            value_451 = flac_data_3483ab0[(uint8)(HIGH8(value_450) ^ value_449 ^ BYTE5(value_448))];
                                            value_452 = flac_data_3483ab0[(uint8)(HIGH8(value_451) ^ value_450 ^ BYTE4(value_448))];
                                            value_453 = flac_data_3483ab0[BYTE3(value_448) ^ (uint8)(HIGH8(value_452) ^ value_451)];
                                            value_454 = flac_data_3483ab0[(uint8)(BYTE2(value_448) ^ HIGH8(value_453) ^ value_452)];
                                            value_455 = flac_data_3483ab0[(uint8)(HIGH8(value_454) ^ BYTE1(value_448) ^ value_453)];
                                            *((uint16 *)pointer_1 + 2080) =
                                                flac_data_3483ab0[(uint8)(value_448 ^ HIGH8(value_455) ^ value_454)] ^ (value_455 << 8);
                                            goto LABEL_546;
                                        case 1:
                                            value_447 = flac_data_3483ab0[(uint8)(HIGH8(value_447) ^ BYTE6(value_448))] ^ (value_447 << 8);
                                            goto LABEL_539;
                                        case 2:
                                        LABEL_539:
                                            value_447 = flac_data_3483ab0[(uint8)(HIGH8(value_447) ^ BYTE5(value_448))] ^ (value_447 << 8);
                                            goto LABEL_540;
                                        case 3:
                                        LABEL_540:
                                            value_447 = flac_data_3483ab0[(uint8)(HIGH8(value_447) ^ BYTE4(value_448))] ^ (value_447 << 8);
                                            goto LABEL_541;
                                        case 4:
                                        LABEL_541:
                                            value_447 = flac_data_3483ab0[BYTE3(value_448) ^ HIGH8(value_447)] ^ (value_447 << 8);
                                            goto LABEL_542;
                                        case 5:
                                        LABEL_542:
                                            value_447 = flac_data_3483ab0[(uint8)(BYTE2(value_448) ^ HIGH8(value_447))] ^ (value_447 << 8);
                                            goto LABEL_543;
                                        case 6:
                                        LABEL_543:
                                            value_447 = flac_data_3483ab0[(uint8)(HIGH8(value_447) ^ BYTE1(value_448))] ^ (value_447 << 8);
                                            goto LABEL_544;
                                        case 7:
                                        LABEL_544:
                                            value_447 = flac_data_3483ab0[(uint8)(HIGH8(value_447) ^ value_448)] ^ (value_447 << 8);
                                            break;
                                        default:
                                            break;
                                        }
                                        *((uint16 *)pointer_1 + 2080) = value_447;
                                        *((uint32 *)pointer_1 + 1044) = 0;
                                    LABEL_546:
                                        value_382 = 0;
                                        *((uint32 *)pointer_1 + 12) = value_446 + 1;
                                        value_456 = swap_bytes64(*((uint64 *)pointer_1 + value_446 + 7));
                                        *((uint64 *)pointer_1 + 521) = value_456;
                                        value_415 = value_456;
                                        if (value_456)
                                            goto LABEL_547;
                                    }
                                    value_431 = 64;
                                LABEL_531:
                                    value_445 += value_431;
                                    if (value_431 < 0x40)
                                        goto LABEL_524;
                                }
                            }
                        }
                        value_393 = 64 - value_331;
                        while (1) {
                            value_394 = *((uint32 *)pointer_1 + 12);
                            if (value_394 > 0x1FF) {
                                if (!(uint32)drflac__reload_cache(pointer_1))
                                    return 0;
                                value_363 = *((uint64 *)pointer_1 + 519);
                                value_331 = *((uint32 *)pointer_1 + 13);
                                if (value_363) {
                                LABEL_484:
                                    if (value_363 >> 60) {
                                        value_405 = flac_data_3483cb0[value_363 >> 60];
                                    } else {
                                        value_406 = 0;
                                        value_407 = value_363 << 32;
                                        if (HIGH32(value_363))
                                            value_407 = value_363;
                                        LOW8(value_406) = HIGH32(value_363) == 0;
                                        value_408 = 32 * value_406;
                                        value_409 = value_407 << 16;
                                        value_410 = value_408 + 16;
                                        if (value_407 >= 0x1000000000000LL) {
                                            value_409 = value_407;
                                            value_410 = value_408;
                                        }
                                        value_411 = value_410 + 8;
                                        value_412 = value_409 << 8;
                                        if (value_409 >= 0x100000000000000LL) {
                                            value_412 = value_409;
                                            value_411 = value_410;
                                        }
                                        value_413 = value_411 + 4;
                                        value_414 = 16 * value_412;
                                        if (value_412 >= 0x1000000000000000LL) {
                                            value_414 = value_412;
                                            value_413 = value_411;
                                        }
                                        value_405 = flac_data_3483cb0[value_414 >> 60] + value_413;
                                    }
                                    value_379 = value_405 - 1;
                                    goto LABEL_468;
                                }
                            } else {
                                value_395 = *((uint16 *)pointer_1 + 2080);
                                value_396 = *((uint64 *)pointer_1 + 521);
                                switch (*((uint32 *)pointer_1 + 1044)) {
                                case 0:
                                    value_397 = flac_data_3483ab0[HIGH8(value_396) ^ HIGH8(value_395)];
                                    value_398 =
                                        flac_data_3483ab0[(uint8)(HIGH8(value_397) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_396))];
                                    value_399 = flac_data_3483ab0[(uint8)(HIGH8(value_398) ^ value_397 ^ BYTE5(value_396))];
                                    value_400 = flac_data_3483ab0[(uint8)(HIGH8(value_399) ^ value_398 ^ BYTE4(value_396))];
                                    value_401 = flac_data_3483ab0[BYTE3(value_396) ^ (uint8)(HIGH8(value_400) ^ value_399)];
                                    value_402 = flac_data_3483ab0[(uint8)(BYTE2(value_396) ^ HIGH8(value_401) ^ value_400)];
                                    value_403 = flac_data_3483ab0[(uint8)(HIGH8(value_402) ^ BYTE1(value_396) ^ value_401)];
                                    *((uint16 *)pointer_1 + 2080) =
                                        flac_data_3483ab0[(uint8)(value_396 ^ HIGH8(value_403) ^ value_402)] ^ (value_403 << 8);
                                    goto LABEL_483;
                                case 1:
                                    value_395 = flac_data_3483ab0[(uint8)(HIGH8(value_395) ^ BYTE6(value_396))] ^ (value_395 << 8);
                                    goto LABEL_476;
                                case 2:
                                LABEL_476:
                                    value_395 = flac_data_3483ab0[(uint8)(HIGH8(value_395) ^ BYTE5(value_396))] ^ (value_395 << 8);
                                    goto LABEL_477;
                                case 3:
                                LABEL_477:
                                    value_395 = flac_data_3483ab0[(uint8)(HIGH8(value_395) ^ BYTE4(value_396))] ^ (value_395 << 8);
                                    goto LABEL_478;
                                case 4:
                                LABEL_478:
                                    value_395 = flac_data_3483ab0[BYTE3(value_396) ^ HIGH8(value_395)] ^ (value_395 << 8);
                                    goto LABEL_479;
                                case 5:
                                LABEL_479:
                                    value_395 = flac_data_3483ab0[(uint8)(BYTE2(value_396) ^ HIGH8(value_395))] ^ (value_395 << 8);
                                    goto LABEL_480;
                                case 6:
                                LABEL_480:
                                    value_395 = flac_data_3483ab0[(uint8)(HIGH8(value_395) ^ BYTE1(value_396))] ^ (value_395 << 8);
                                    goto LABEL_481;
                                case 7:
                                LABEL_481:
                                    value_395 = flac_data_3483ab0[(uint8)(HIGH8(value_395) ^ value_396)] ^ (value_395 << 8);
                                    break;
                                default:
                                    break;
                                }
                                *((uint16 *)pointer_1 + 2080) = value_395;
                                *((uint32 *)pointer_1 + 1044) = 0;
                            LABEL_483:
                                value_331 = 0;
                                *((uint32 *)pointer_1 + 12) = value_394 + 1;
                                value_404 = swap_bytes64(*((uint64 *)pointer_1 + value_394 + 7));
                                *((uint64 *)pointer_1 + 521) = value_404;
                                value_363 = value_404;
                                if (value_404)
                                    goto LABEL_484;
                            }
                            value_379 = 64;
                        LABEL_468:
                            value_393 += value_379;
                            if (value_379 < 0x40)
                                goto LABEL_461;
                        }
                    }
                }
                value_550 = 64 - value_281;
                while (1) {
                    value_342 = *((uint32 *)pointer_1 + 12);
                    if (value_342 > 0x1FF) {
                        if (!(uint32)drflac__reload_cache(pointer_1))
                            return 0;
                        value_313 = *((uint64 *)pointer_1 + 519);
                        value_281 = *((uint32 *)pointer_1 + 13);
                        if (value_313) {
                        LABEL_421:
                            if (value_313 >> 60) {
                                value_353 = flac_data_3483cb0[value_313 >> 60];
                            } else {
                                value_354 = 0;
                                value_355 = value_313 << 32;
                                if (HIGH32(value_313))
                                    value_355 = value_313;
                                LOW8(value_354) = HIGH32(value_313) == 0;
                                value_356 = 32 * value_354;
                                value_357 = value_355 << 16;
                                value_358 = value_356 + 16;
                                if (value_355 >= 0x1000000000000LL) {
                                    value_357 = value_355;
                                    value_358 = value_356;
                                }
                                value_359 = value_358 + 8;
                                value_360 = value_357 << 8;
                                if (value_357 >= 0x100000000000000LL) {
                                    value_360 = value_357;
                                    value_359 = value_358;
                                }
                                value_361 = value_359 + 4;
                                value_362 = 16 * value_360;
                                if (value_360 >= 0x1000000000000000LL) {
                                    value_362 = value_360;
                                    value_361 = value_359;
                                }
                                value_353 = flac_data_3483cb0[value_362 >> 60] + value_361;
                            }
                            value_328 = value_353 - 1;
                            goto LABEL_405;
                        }
                    } else {
                        value_343 = *((uint16 *)pointer_1 + 2080);
                        value_344 = *((uint64 *)pointer_1 + 521);
                        switch (*((uint32 *)pointer_1 + 1044)) {
                        case 0:
                            value_345 = flac_data_3483ab0[HIGH8(value_344) ^ HIGH8(value_343)];
                            value_346 = flac_data_3483ab0[(uint8)(HIGH8(value_345) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_344))];
                            value_347 = flac_data_3483ab0[(uint8)(HIGH8(value_346) ^ value_345 ^ BYTE5(value_344))];
                            value_348 = flac_data_3483ab0[(uint8)(HIGH8(value_347) ^ value_346 ^ BYTE4(value_344))];
                            value_349 = flac_data_3483ab0[BYTE3(value_344) ^ (uint8)(HIGH8(value_348) ^ value_347)];
                            value_350 = flac_data_3483ab0[(uint8)(BYTE2(value_344) ^ HIGH8(value_349) ^ value_348)];
                            value_351 = flac_data_3483ab0[(uint8)(HIGH8(value_350) ^ BYTE1(value_344) ^ value_349)];
                            *((uint16 *)pointer_1 + 2080) =
                                flac_data_3483ab0[(uint8)(value_344 ^ HIGH8(value_351) ^ value_350)] ^ (value_351 << 8);
                            goto LABEL_420;
                        case 1:
                            value_343 = flac_data_3483ab0[(uint8)(HIGH8(value_343) ^ BYTE6(value_344))] ^ (value_343 << 8);
                            goto LABEL_413;
                        case 2:
                        LABEL_413:
                            value_343 = flac_data_3483ab0[(uint8)(HIGH8(value_343) ^ BYTE5(value_344))] ^ (value_343 << 8);
                            goto LABEL_414;
                        case 3:
                        LABEL_414:
                            value_343 = flac_data_3483ab0[(uint8)(HIGH8(value_343) ^ BYTE4(value_344))] ^ (value_343 << 8);
                            goto LABEL_415;
                        case 4:
                        LABEL_415:
                            value_343 = flac_data_3483ab0[BYTE3(value_344) ^ HIGH8(value_343)] ^ (value_343 << 8);
                            goto LABEL_416;
                        case 5:
                        LABEL_416:
                            value_343 = flac_data_3483ab0[(uint8)(BYTE2(value_344) ^ HIGH8(value_343))] ^ (value_343 << 8);
                            goto LABEL_417;
                        case 6:
                        LABEL_417:
                            value_343 = flac_data_3483ab0[(uint8)(HIGH8(value_343) ^ BYTE1(value_344))] ^ (value_343 << 8);
                            goto LABEL_418;
                        case 7:
                        LABEL_418:
                            value_343 = flac_data_3483ab0[(uint8)(HIGH8(value_343) ^ value_344)] ^ (value_343 << 8);
                            break;
                        default:
                            break;
                        }
                        *((uint16 *)pointer_1 + 2080) = value_343;
                        *((uint32 *)pointer_1 + 1044) = 0;
                    LABEL_420:
                        value_281 = 0;
                        *((uint32 *)pointer_1 + 12) = value_342 + 1;
                        value_352 = swap_bytes64(*((uint64 *)pointer_1 + value_342 + 7));
                        *((uint64 *)pointer_1 + 521) = value_352;
                        value_313 = value_352;
                        if (value_352)
                            goto LABEL_421;
                    }
                    value_328 = 64;
                LABEL_405:
                    value_550 += value_328;
                    if (value_328 < 0x40)
                        goto LABEL_398;
                }
            }
        }
        value_546 = 64 - value_267;
        while (1) {
            value_292 = *((uint32 *)pointer_1 + 12);
            if (value_292 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_266 = *((uint64 *)pointer_1 + 519);
                value_267 = *((uint32 *)pointer_1 + 13);
                if (value_266) {
                LABEL_359:
                    if (value_266 >> 60) {
                        value_303 = flac_data_3483cb0[value_266 >> 60];
                    } else {
                        value_304 = 0;
                        value_305 = value_266 << 32;
                        if (HIGH32(value_266))
                            value_305 = value_266;
                        LOW8(value_304) = HIGH32(value_266) == 0;
                        value_306 = 32 * value_304;
                        value_307 = value_305 << 16;
                        value_308 = value_306 + 16;
                        if (value_305 >= 0x1000000000000LL) {
                            value_307 = value_305;
                            value_308 = value_306;
                        }
                        value_309 = value_308 + 8;
                        value_310 = value_307 << 8;
                        if (value_307 >= 0x100000000000000LL) {
                            value_310 = value_307;
                            value_309 = value_308;
                        }
                        value_311 = value_309 + 4;
                        value_312 = 16 * value_310;
                        if (value_310 >= 0x1000000000000000LL) {
                            value_312 = value_310;
                            value_311 = value_309;
                        }
                        value_303 = flac_data_3483cb0[value_312 >> 60] + value_311;
                    }
                    value_278 = value_303 - 1;
                    goto LABEL_343;
                }
            } else {
                value_293 = *((uint16 *)pointer_1 + 2080);
                value_294 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_295 = flac_data_3483ab0[HIGH8(value_294) ^ HIGH8(value_293)];
                    value_296 = flac_data_3483ab0[(uint8)(HIGH8(value_295) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_294))];
                    value_297 = flac_data_3483ab0[(uint8)(HIGH8(value_296) ^ value_295 ^ BYTE5(value_294))];
                    value_298 = flac_data_3483ab0[(uint8)(HIGH8(value_297) ^ value_296 ^ BYTE4(value_294))];
                    value_299 = flac_data_3483ab0[BYTE3(value_294) ^ (uint8)(HIGH8(value_298) ^ value_297)];
                    value_300 = flac_data_3483ab0[(uint8)(BYTE2(value_294) ^ HIGH8(value_299) ^ value_298)];
                    value_301 = flac_data_3483ab0[(uint8)(HIGH8(value_300) ^ BYTE1(value_294) ^ value_299)];
                    *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_294 ^ HIGH8(value_301) ^ value_300)] ^ (value_301 << 8);
                    goto LABEL_358;
                case 1:
                    value_293 = flac_data_3483ab0[(uint8)(HIGH8(value_293) ^ BYTE6(value_294))] ^ (value_293 << 8);
                    goto LABEL_351;
                case 2:
                LABEL_351:
                    value_293 = flac_data_3483ab0[(uint8)(HIGH8(value_293) ^ BYTE5(value_294))] ^ (value_293 << 8);
                    goto LABEL_352;
                case 3:
                LABEL_352:
                    value_293 = flac_data_3483ab0[(uint8)(HIGH8(value_293) ^ BYTE4(value_294))] ^ (value_293 << 8);
                    goto LABEL_353;
                case 4:
                LABEL_353:
                    value_293 = flac_data_3483ab0[BYTE3(value_294) ^ HIGH8(value_293)] ^ (value_293 << 8);
                    goto LABEL_354;
                case 5:
                LABEL_354:
                    value_293 = flac_data_3483ab0[(uint8)(BYTE2(value_294) ^ HIGH8(value_293))] ^ (value_293 << 8);
                    goto LABEL_355;
                case 6:
                LABEL_355:
                    value_293 = flac_data_3483ab0[(uint8)(HIGH8(value_293) ^ BYTE1(value_294))] ^ (value_293 << 8);
                    goto LABEL_356;
                case 7:
                LABEL_356:
                    value_293 = flac_data_3483ab0[(uint8)(HIGH8(value_293) ^ value_294)] ^ (value_293 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_293;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_358:
                value_267 = 0;
                *((uint32 *)pointer_1 + 12) = value_292 + 1;
                value_302 = swap_bytes64(*((uint64 *)pointer_1 + value_292 + 7));
                *((uint64 *)pointer_1 + 521) = value_302;
                value_266 = value_302;
                if (value_302)
                    goto LABEL_359;
            }
            value_278 = 64;
        LABEL_343:
            value_546 += value_278;
            if (value_278 < 0x40)
                goto LABEL_336;
        }
    }
    value_4 = value_2 & 0xFFFFFFFC;
    if (!value_3) {
    LABEL_575:
        if (value_4 == value_2)
            return 1;
        value_551 = value_2;
        value_534 = value_533 + 1;
        value_547 = 63 - value_533;
        value_472 = *((uint64 *)pointer_1 + 519);
        while (2) {
            value_474 = *((uint32 *)pointer_1 + 13);
            value_532 = value_4;
            pointer_3 = pointer_2;
            if (value_472) {
                if (value_472 >> 60) {
                    value_475 = flac_data_3483cb0[value_472 >> 60];
                } else {
                    value_476 = 0;
                    value_477 = value_472 << 32;
                    if (HIGH32(value_472))
                        value_477 = value_472;
                    LOW8(value_476) = HIGH32(value_472) == 0;
                    value_478 = 32 * value_476;
                    value_479 = value_477 << 16;
                    value_480 = value_478 + 16;
                    if (value_477 >= 0x1000000000000LL) {
                        value_479 = value_477;
                        value_480 = value_478;
                    }
                    value_481 = value_480 + 8;
                    value_482 = value_479 << 8;
                    if (value_479 >= 0x100000000000000LL) {
                        value_482 = value_479;
                        value_481 = value_480;
                    }
                    value_483 = value_481 + 4;
                    value_484 = 16 * value_482;
                    if (value_482 >= 0x1000000000000000LL) {
                        value_484 = value_482;
                        value_483 = value_481;
                    }
                    value_475 = flac_data_3483cb0[value_484 >> 60] + value_483;
                }
                value_485 = value_475 - 1;
                if (value_485 <= 0x3F) {
                    value_486 = value_485;
                LABEL_623:
                    value_487 = value_472 << value_486;
                    value_488 = value_486 + value_474;
                    value_489 = value_487 >> value_547;
                    if (value_488 <= value_547) {
                        value_472 = value_487 << value_534;
                        value_490 = value_534 + value_488;
                    } else {
                        value_490 = value_488 - value_547;
                        if (value_490 - 1 >= 0x1F)
                            goto LABEL_682;
                        value_491 = *((uint32 *)pointer_1 + 12);
                        if (value_491 > 0x1FF) {
                            drflac_reload_cache_10 = drflac__reload_cache(pointer_1);
                            result = 0;
                            if (!drflac_reload_cache_10)
                                return result;
                            value_522 = *((uint32 *)pointer_1 + 13);
                            value_523 = value_490;
                            if (64 - value_522 < (uint64)value_490)
                                return result;
                            value_524 = *((uint64 *)pointer_1 + 519);
                            value_1 = value_537;
                            value_490 += value_522;
                        } else {
                            value_492 = *((uint16 *)pointer_1 + 2080);
                            value_493 = *((uint64 *)pointer_1 + 521);
                            switch (*((uint32 *)pointer_1 + 1044)) {
                            case 0:
                                value_494 = flac_data_3483ab0[HIGH8(value_493) ^ HIGH8(value_492)];
                                value_495 = flac_data_3483ab0[(uint8)(HIGH8(value_494) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_493))];
                                value_496 = flac_data_3483ab0[(uint8)(HIGH8(value_495) ^ value_494 ^ BYTE5(value_493))];
                                value_497 = flac_data_3483ab0[(uint8)(HIGH8(value_496) ^ value_495 ^ BYTE4(value_493))];
                                value_498 = flac_data_3483ab0[BYTE3(value_493) ^ (uint8)(HIGH8(value_497) ^ value_496)];
                                value_499 = flac_data_3483ab0[(uint8)(BYTE2(value_493) ^ HIGH8(value_498) ^ value_497)];
                                value_500 = flac_data_3483ab0[(uint8)(HIGH8(value_499) ^ BYTE1(value_493) ^ value_498)];
                                *((uint16 *)pointer_1 + 2080) =
                                    flac_data_3483ab0[(uint8)(value_493 ^ HIGH8(value_500) ^ value_499)] ^ (value_500 << 8);
                                goto LABEL_670;
                            case 1:
                                value_492 = flac_data_3483ab0[(uint8)(HIGH8(value_492) ^ BYTE6(value_493))] ^ (value_492 << 8);
                                goto LABEL_663;
                            case 2:
                            LABEL_663:
                                value_492 = flac_data_3483ab0[(uint8)(HIGH8(value_492) ^ BYTE5(value_493))] ^ (value_492 << 8);
                                goto LABEL_664;
                            case 3:
                            LABEL_664:
                                value_492 = flac_data_3483ab0[(uint8)(HIGH8(value_492) ^ BYTE4(value_493))] ^ (value_492 << 8);
                                goto LABEL_665;
                            case 4:
                            LABEL_665:
                                value_492 = flac_data_3483ab0[BYTE3(value_493) ^ HIGH8(value_492)] ^ (value_492 << 8);
                                goto LABEL_666;
                            case 5:
                            LABEL_666:
                                value_492 = flac_data_3483ab0[(uint8)(BYTE2(value_493) ^ HIGH8(value_492))] ^ (value_492 << 8);
                                goto LABEL_667;
                            case 6:
                            LABEL_667:
                                value_492 = flac_data_3483ab0[(uint8)(HIGH8(value_492) ^ BYTE1(value_493))] ^ (value_492 << 8);
                                goto LABEL_668;
                            case 7:
                            LABEL_668:
                                value_492 = flac_data_3483ab0[(uint8)(HIGH8(value_492) ^ value_493)] ^ (value_492 << 8);
                                break;
                            default:
                                break;
                            }
                            *((uint16 *)pointer_1 + 2080) = value_492;
                            *((uint32 *)pointer_1 + 1044) = 0;
                        LABEL_670:
                            value_523 = value_490;
                            *((uint32 *)pointer_1 + 12) = value_491 + 1;
                            value_525 = swap_bytes64(*((uint64 *)pointer_1 + value_491 + 7));
                            *((uint64 *)pointer_1 + 521) = value_525;
                            value_524 = value_525;
                        }
                        value_526 = value_524 >> -value_523;
                        value_472 = value_524 << value_523;
                        LOW32(value_489) = value_526 | value_489;
                    }
                    value_527 = value_531 & value_489;
                    *((uint64 *)pointer_1 + 519) = value_472;
                    *((uint32 *)pointer_1 + 13) = value_490;
                    value_528 = value_530;
                    value_529 = value_535;
                    do {
                        value_529 >>= 1;
                        ++value_528;
                    } while (value_529);
                    if (value_528 < 0x21) {
                        if (value_535 < 0x21) {
                            value_473 = 0;
                            switch (value_535) {
                            case 1u:
                                goto LABEL_608;
                            case 2u:
                                goto LABEL_607;
                            case 3u:
                                goto LABEL_606;
                            case 4u:
                                goto LABEL_605;
                            case 5u:
                                goto LABEL_604;
                            case 6u:
                                goto LABEL_603;
                            case 7u:
                                goto LABEL_602;
                            case 8u:
                                goto LABEL_601;
                            case 9u:
                                goto LABEL_600;
                            case 0xAu:
                                goto LABEL_599;
                            case 0xBu:
                                goto LABEL_598;
                            case 0xCu:
                                goto LABEL_597;
                            case 0xDu:
                                goto LABEL_596;
                            case 0xEu:
                                goto LABEL_595;
                            case 0xFu:
                                goto LABEL_594;
                            case 0x10u:
                                goto LABEL_593;
                            case 0x11u:
                                goto LABEL_592;
                            case 0x12u:
                                goto LABEL_591;
                            case 0x13u:
                                goto LABEL_590;
                            case 0x14u:
                                goto LABEL_589;
                            case 0x15u:
                                goto LABEL_588;
                            case 0x16u:
                                goto LABEL_587;
                            case 0x17u:
                                goto LABEL_586;
                            case 0x18u:
                                goto LABEL_585;
                            case 0x19u:
                                goto LABEL_584;
                            case 0x1Au:
                                goto LABEL_583;
                            case 0x1Bu:
                                goto LABEL_582;
                            case 0x1Cu:
                                goto LABEL_581;
                            case 0x1Du:
                                goto LABEL_580;
                            case 0x1Eu:
                                goto LABEL_579;
                            case 0x1Fu:
                                goto LABEL_578;
                            case 0x20u:
                                value_473 = pointer_4[31] * *(pointer_3 - 32);
                            LABEL_578:
                                value_473 += pointer_4[30] * *(pointer_3 - 31);
                            LABEL_579:
                                value_473 += pointer_4[29] * *(pointer_3 - 30);
                            LABEL_580:
                                value_473 += pointer_4[28] * *(pointer_3 - 29);
                            LABEL_581:
                                value_473 += pointer_4[27] * *(pointer_3 - 28);
                            LABEL_582:
                                value_473 += pointer_4[26] * *(pointer_3 - 27);
                            LABEL_583:
                                value_473 += pointer_4[25] * *(pointer_3 - 26);
                            LABEL_584:
                                value_473 += pointer_4[24] * *(pointer_3 - 25);
                            LABEL_585:
                                value_473 += pointer_4[23] * *(pointer_3 - 24);
                            LABEL_586:
                                value_473 += pointer_4[22] * *(pointer_3 - 23);
                            LABEL_587:
                                value_473 += pointer_4[21] * *(pointer_3 - 22);
                            LABEL_588:
                                value_473 += pointer_4[20] * *(pointer_3 - 21);
                            LABEL_589:
                                value_473 += pointer_4[19] * *(pointer_3 - 20);
                            LABEL_590:
                                value_473 += pointer_4[18] * *(pointer_3 - 19);
                            LABEL_591:
                                value_473 += pointer_4[17] * *(pointer_3 - 18);
                            LABEL_592:
                                value_473 += pointer_4[16] * *(pointer_3 - 17);
                            LABEL_593:
                                value_473 += pointer_4[15] * *(pointer_3 - 16);
                            LABEL_594:
                                value_473 += pointer_4[14] * *(pointer_3 - 15);
                            LABEL_595:
                                value_473 += pointer_4[13] * *(pointer_3 - 14);
                            LABEL_596:
                                value_473 += pointer_4[12] * *(pointer_3 - 13);
                            LABEL_597:
                                value_473 += pointer_4[11] * *(pointer_3 - 12);
                            LABEL_598:
                                value_473 += pointer_4[10] * *(pointer_3 - 11);
                            LABEL_599:
                                value_473 += pointer_4[9] * *(pointer_3 - 10);
                            LABEL_600:
                                value_473 += pointer_4[8] * *(pointer_3 - 9);
                            LABEL_601:
                                value_473 += pointer_4[7] * *(pointer_3 - 8);
                            LABEL_602:
                                value_473 += pointer_4[6] * *(pointer_3 - 7);
                            LABEL_603:
                                value_473 += pointer_4[5] * *(pointer_3 - 6);
                            LABEL_604:
                                value_473 += pointer_4[4] * *(pointer_3 - 5);
                            LABEL_605:
                                value_473 += pointer_4[3] * *(pointer_3 - 4);
                            LABEL_606:
                                value_473 += pointer_4[2] * *(pointer_3 - 3);
                            LABEL_607:
                                value_473 += pointer_4[1] * *(pointer_3 - 2);
                            LABEL_608:
                                *pointer_3 = ((value_473 + *pointer_4 * *(pointer_3 - 1)) >> value_538) +
                                             (((value_527 | (value_485 << value_1)) >> 1) ^
                                              flac_data_aeed10[((uint8)value_527 | (uint8)((uint8)value_485 << value_1)) & 1]);
                                pointer_2 = pointer_3 + 1;
                                value_4 = value_532 + 1;
                                if (value_532 + 1 < value_551)
                                    continue;
                                return 1;
                            }
                        }
                    LABEL_684:
                        assert_fail("drflac__calculate_prediction_32_s32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 3065,
                                    "order <= 32");
                    }
                    if (value_535 < 0x21)
                        __asm { jmp     [rbp+var_40] }
                        LABEL_683 : assert_fail("drflac__calculate_prediction_64_s32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h",
                                                3113, "order <= 32");
                }
            }
            break;
        }
        value_485 = 64 - value_474;
        while (1) {
            value_501 = *((uint32 *)pointer_1 + 12);
            if (value_501 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_472 = *((uint64 *)pointer_1 + 519);
                value_474 = *((uint32 *)pointer_1 + 13);
                if (value_472) {
                LABEL_646:
                    if (value_472 >> 60) {
                        value_512 = flac_data_3483cb0[value_472 >> 60];
                    } else {
                        value_513 = 0;
                        value_514 = value_472 << 32;
                        if (HIGH32(value_472))
                            value_514 = value_472;
                        LOW8(value_513) = HIGH32(value_472) == 0;
                        value_515 = 32 * value_513;
                        value_516 = value_514 << 16;
                        value_517 = value_515 + 16;
                        if (value_514 >= 0x1000000000000LL) {
                            value_516 = value_514;
                            value_517 = value_515;
                        }
                        value_518 = value_517 + 8;
                        value_519 = value_516 << 8;
                        if (value_516 >= 0x100000000000000LL) {
                            value_519 = value_516;
                            value_518 = value_517;
                        }
                        value_520 = value_518 + 4;
                        value_521 = 16 * value_519;
                        if (value_519 >= 0x1000000000000000LL) {
                            value_521 = value_519;
                            value_520 = value_518;
                        }
                        value_512 = flac_data_3483cb0[value_521 >> 60] + value_520;
                    }
                    value_486 = value_512 - 1;
                    goto LABEL_630;
                }
            } else {
                value_502 = *((uint16 *)pointer_1 + 2080);
                value_503 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_504 = flac_data_3483ab0[HIGH8(value_503) ^ HIGH8(value_502)];
                    value_505 = flac_data_3483ab0[(uint8)(HIGH8(value_504) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_503))];
                    value_506 = flac_data_3483ab0[(uint8)(HIGH8(value_505) ^ value_504 ^ BYTE5(value_503))];
                    value_507 = flac_data_3483ab0[(uint8)(HIGH8(value_506) ^ value_505 ^ BYTE4(value_503))];
                    value_508 = flac_data_3483ab0[BYTE3(value_503) ^ (uint8)(HIGH8(value_507) ^ value_506)];
                    value_509 = flac_data_3483ab0[(uint8)(BYTE2(value_503) ^ HIGH8(value_508) ^ value_507)];
                    value_510 = flac_data_3483ab0[(uint8)(HIGH8(value_509) ^ BYTE1(value_503) ^ value_508)];
                    *((uint16 *)pointer_1 + 2080) =
                        flac_data_3483ab0[(uint8)(value_503 ^ ((uint16)(value_510 ^ (value_509 << 8)) >> 8))] ^ (value_510 << 8);
                    goto LABEL_645;
                case 1:
                    value_502 = flac_data_3483ab0[(uint8)(HIGH8(value_502) ^ BYTE6(value_503))] ^ (value_502 << 8);
                    goto LABEL_638;
                case 2:
                LABEL_638:
                    value_502 = flac_data_3483ab0[(uint8)(HIGH8(value_502) ^ BYTE5(value_503))] ^ (value_502 << 8);
                    goto LABEL_639;
                case 3:
                LABEL_639:
                    value_502 = flac_data_3483ab0[(uint8)(HIGH8(value_502) ^ BYTE4(value_503))] ^ (value_502 << 8);
                    goto LABEL_640;
                case 4:
                LABEL_640:
                    value_502 = flac_data_3483ab0[BYTE3(value_503) ^ HIGH8(value_502)] ^ (value_502 << 8);
                    goto LABEL_641;
                case 5:
                LABEL_641:
                    value_502 = flac_data_3483ab0[(uint8)(BYTE2(value_503) ^ HIGH8(value_502))] ^ (value_502 << 8);
                    goto LABEL_642;
                case 6:
                LABEL_642:
                    value_502 = flac_data_3483ab0[(uint8)((uint16)(value_502 ^ value_503) >> 8)] ^ (value_502 << 8);
                    goto LABEL_643;
                case 7:
                LABEL_643:
                    value_502 = flac_data_3483ab0[(uint8)(HIGH8(value_502) ^ value_503)] ^ (value_502 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_502;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_645:
                value_474 = 0;
                *((uint32 *)pointer_1 + 12) = value_501 + 1;
                value_511 = swap_bytes64(*((uint64 *)pointer_1 + value_501 + 7));
                *((uint64 *)pointer_1 + 521) = value_511;
                value_472 = value_511;
                if (value_511)
                    goto LABEL_646;
            }
            value_486 = 64;
        LABEL_630:
            value_485 += value_486;
            if (value_486 < 0x40)
                goto LABEL_623;
        }
    }
    value_542 = value_533 + 1;
    value_5 = *((uint64 *)pointer_1 + 519);
    value_540 = 63 - value_533;
    value_6 = *((uint32 *)pointer_1 + 13);
    if (!value_5)
        goto LABEL_22;
    if (value_5 >> 60) {
        value_7 = flac_data_3483cb0[value_5 >> 60];
    } else {
        value_8 = 0;
        value_9 = value_5 << 32;
        if (HIGH32(value_5))
            value_9 = *((uint64 *)pointer_1 + 519);
        LOW8(value_8) = HIGH32(value_5) == 0;
        value_10 = 32 * value_8;
        value_11 = value_9 << 16;
        value_12 = value_10 + 16;
        if (value_9 >= 0x1000000000000LL) {
            value_11 = value_9;
            value_12 = value_10;
        }
        value_13 = value_12 + 8;
        value_14 = value_11 << 8;
        if (value_11 >= 0x100000000000000LL) {
            value_14 = value_11;
            value_13 = value_12;
        }
        value_15 = value_13 + 4;
        value_16 = 16 * value_14;
        if (value_14 >= 0x1000000000000000LL) {
            value_16 = value_14;
            value_15 = value_13;
        }
        value_7 = flac_data_3483cb0[value_16 >> 60] + value_15;
    }
    value_17 = value_7 - 1;
    if (value_17 > 0x3F) {
    LABEL_22:
        value_544 = 64 - value_6;
        do {
            value_31 = *((uint32 *)pointer_1 + 12);
            if (value_31 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_5 = *((uint64 *)pointer_1 + 519);
                value_6 = *((uint32 *)pointer_1 + 13);
                if (value_5) {
                LABEL_40:
                    if (value_5 >> 60) {
                        value_42 = flac_data_3483cb0[value_5 >> 60];
                    } else {
                        value_43 = 0;
                        value_44 = value_5 << 32;
                        if (HIGH32(value_5))
                            value_44 = value_5;
                        LOW8(value_43) = HIGH32(value_5) == 0;
                        value_45 = 32 * value_43;
                        value_46 = value_44 << 16;
                        value_47 = value_45 + 16;
                        if (value_44 >= 0x1000000000000LL) {
                            value_46 = value_44;
                            value_47 = value_45;
                        }
                        value_48 = value_47 + 8;
                        value_49 = value_46 << 8;
                        if (value_46 >= 0x100000000000000LL) {
                            value_49 = value_46;
                            value_48 = value_47;
                        }
                        value_50 = value_48 + 4;
                        value_51 = 16 * value_49;
                        if (value_49 >= 0x1000000000000000LL) {
                            value_51 = value_49;
                            value_50 = value_48;
                        }
                        value_42 = flac_data_3483cb0[value_51 >> 60] + value_50;
                    }
                    value_17 = value_42 - 1;
                    goto LABEL_24;
                }
            } else {
                value_32 = *((uint16 *)pointer_1 + 2080);
                value_33 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_34 = flac_data_3483ab0[HIGH8(value_33) ^ HIGH8(value_32)];
                    value_35 = flac_data_3483ab0[(uint8)(HIGH8(value_34) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_33))];
                    value_36 = flac_data_3483ab0[(uint8)(HIGH8(value_35) ^ value_34 ^ BYTE5(value_33))];
                    value_37 = flac_data_3483ab0[(uint8)(HIGH8(value_36) ^ value_35 ^ BYTE4(value_33))];
                    value_38 = flac_data_3483ab0[BYTE3(value_33) ^ (uint8)(HIGH8(value_37) ^ value_36)];
                    value_39 = flac_data_3483ab0[(uint8)(BYTE2(value_33) ^ HIGH8(value_38) ^ value_37)];
                    value_40 = flac_data_3483ab0[(uint8)(HIGH8(value_39) ^ BYTE1(value_33) ^ value_38)];
                    *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_33 ^ HIGH8(value_40) ^ value_39)] ^ (value_40 << 8);
                    goto LABEL_39;
                case 1:
                    value_32 = flac_data_3483ab0[(uint8)(HIGH8(value_32) ^ BYTE6(value_33))] ^ (value_32 << 8);
                    goto LABEL_32;
                case 2:
                LABEL_32:
                    value_32 = flac_data_3483ab0[(uint8)(HIGH8(value_32) ^ BYTE5(value_33))] ^ (value_32 << 8);
                    goto LABEL_33;
                case 3:
                LABEL_33:
                    value_32 = flac_data_3483ab0[(uint8)(HIGH8(value_32) ^ BYTE4(value_33))] ^ (value_32 << 8);
                    goto LABEL_34;
                case 4:
                LABEL_34:
                    value_32 = flac_data_3483ab0[BYTE3(value_33) ^ HIGH8(value_32)] ^ (value_32 << 8);
                    goto LABEL_35;
                case 5:
                LABEL_35:
                    value_32 = flac_data_3483ab0[(uint8)(BYTE2(value_33) ^ HIGH8(value_32))] ^ (value_32 << 8);
                    goto LABEL_36;
                case 6:
                LABEL_36:
                    value_32 = flac_data_3483ab0[(uint8)(HIGH8(value_32) ^ BYTE1(value_33))] ^ (value_32 << 8);
                    goto LABEL_37;
                case 7:
                LABEL_37:
                    value_32 = flac_data_3483ab0[(uint8)(HIGH8(value_32) ^ value_33)] ^ (value_32 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_32;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_39:
                value_6 = 0;
                *((uint32 *)pointer_1 + 12) = value_31 + 1;
                value_41 = swap_bytes64(*((uint64 *)pointer_1 + value_31 + 7));
                *((uint64 *)pointer_1 + 521) = value_41;
                value_5 = value_41;
                if (value_41)
                    goto LABEL_40;
            }
            value_17 = 64;
        LABEL_24:
            value_544 += value_17;
        } while (value_17 >= 0x40);
    }
    value_18 = value_5 << value_17;
    value_19 = value_17 + value_6;
    if (value_19 <= value_540) {
        value_52 = value_18 << ((uint8)value_533 + 1);
        value_20 = value_542 + value_19;
    } else {
        value_20 = value_19 - value_540;
        if (value_20 - 1 >= 0x1F)
            goto LABEL_682;
        value_21 = *((uint32 *)pointer_1 + 12);
        if (value_21 > 0x1FF) {
            drflac_reload_cache = drflac__reload_cache(pointer_1);
            result = 0;
            if (!drflac_reload_cache)
                return result;
            value_53 = *((uint32 *)pointer_1 + 13);
            value_54 = value_20;
            if (64 - value_53 < (uint64)value_20)
                return result;
            value_55 = *((uint64 *)pointer_1 + 519);
            value_20 += value_53;
        } else {
            value_22 = *((uint16 *)pointer_1 + 2080);
            value_23 = *((uint64 *)pointer_1 + 521);
            switch (*((uint32 *)pointer_1 + 1044)) {
            case 0:
                value_24 = flac_data_3483ab0[HIGH8(value_23) ^ HIGH8(value_22)];
                value_25 = flac_data_3483ab0[(uint8)(HIGH8(value_24) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_23))];
                value_26 = flac_data_3483ab0[(uint8)(HIGH8(value_25) ^ value_24 ^ BYTE5(value_23))];
                value_27 = flac_data_3483ab0[(uint8)(HIGH8(value_26) ^ value_25 ^ BYTE4(value_23))];
                value_28 = flac_data_3483ab0[BYTE3(value_23) ^ (uint8)(HIGH8(value_27) ^ value_26)];
                value_29 = flac_data_3483ab0[(uint8)(BYTE2(value_23) ^ HIGH8(value_28) ^ value_27)];
                value_30 = flac_data_3483ab0[(uint8)(HIGH8(value_29) ^ BYTE1(value_23) ^ value_28)];
                *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_23 ^ HIGH8(value_30) ^ value_29)] ^ (value_30 << 8);
                goto LABEL_64;
            case 1:
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_22) ^ BYTE6(value_23))] ^ (value_22 << 8);
                goto LABEL_57;
            case 2:
            LABEL_57:
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_22) ^ BYTE5(value_23))] ^ (value_22 << 8);
                goto LABEL_58;
            case 3:
            LABEL_58:
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_22) ^ BYTE4(value_23))] ^ (value_22 << 8);
                goto LABEL_59;
            case 4:
            LABEL_59:
                value_22 = flac_data_3483ab0[BYTE3(value_23) ^ HIGH8(value_22)] ^ (value_22 << 8);
                goto LABEL_60;
            case 5:
            LABEL_60:
                value_22 = flac_data_3483ab0[(uint8)(BYTE2(value_23) ^ HIGH8(value_22))] ^ (value_22 << 8);
                goto LABEL_61;
            case 6:
            LABEL_61:
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_22) ^ BYTE1(value_23))] ^ (value_22 << 8);
                goto LABEL_62;
            case 7:
            LABEL_62:
                value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_22) ^ value_23)] ^ (value_22 << 8);
                break;
            default:
                break;
            }
            *((uint16 *)pointer_1 + 2080) = value_22;
            *((uint32 *)pointer_1 + 1044) = 0;
        LABEL_64:
            *((uint32 *)pointer_1 + 12) = value_21 + 1;
            value_54 = value_20;
            value_56 = swap_bytes64(*((uint64 *)pointer_1 + value_21 + 7));
            *((uint64 *)pointer_1 + 521) = value_56;
            value_55 = value_56;
        }
        value_52 = value_55 << value_54;
    }
    *((uint64 *)pointer_1 + 519) = value_52;
    *((uint32 *)pointer_1 + 13) = value_20;
    if (!value_52)
        goto LABEL_84;
    if (value_52 >> 60) {
        value_57 = flac_data_3483cb0[value_52 >> 60];
    } else {
        value_58 = 0;
        value_59 = value_52 << 32;
        if (HIGH32(value_52))
            value_59 = value_52;
        LOW8(value_58) = HIGH32(value_52) == 0;
        value_60 = 32 * value_58;
        value_61 = value_59 << 16;
        value_62 = value_60 + 16;
        if (value_59 >= 0x1000000000000LL) {
            value_61 = value_59;
            value_62 = value_60;
        }
        value_63 = value_62 + 8;
        value_64 = value_61 << 8;
        if (value_61 >= 0x100000000000000LL) {
            value_64 = value_61;
            value_63 = value_62;
        }
        value_65 = value_63 + 4;
        value_66 = 16 * value_64;
        if (value_64 >= 0x1000000000000000LL) {
            value_66 = value_64;
            value_65 = value_63;
        }
        value_57 = flac_data_3483cb0[value_66 >> 60] + value_65;
    }
    value_67 = value_57 - 1;
    if (value_67 > 0x3F) {
    LABEL_84:
        value_548 = 64 - value_20;
        do {
            value_81 = *((uint32 *)pointer_1 + 12);
            if (value_81 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_52 = *((uint64 *)pointer_1 + 519);
                value_20 = *((uint32 *)pointer_1 + 13);
                if (value_52) {
                LABEL_102:
                    if (value_52 >> 60) {
                        value_92 = flac_data_3483cb0[value_52 >> 60];
                    } else {
                        value_93 = 0;
                        value_94 = value_52 << 32;
                        if (HIGH32(value_52))
                            value_94 = value_52;
                        LOW8(value_93) = HIGH32(value_52) == 0;
                        value_95 = 32 * value_93;
                        value_96 = value_94 << 16;
                        value_97 = value_95 + 16;
                        if (value_94 >= 0x1000000000000LL) {
                            value_96 = value_94;
                            value_97 = value_95;
                        }
                        value_98 = value_97 + 8;
                        value_99 = value_96 << 8;
                        if (value_96 >= 0x100000000000000LL) {
                            value_99 = value_96;
                            value_98 = value_97;
                        }
                        value_100 = value_98 + 4;
                        value_101 = 16 * value_99;
                        if (value_99 >= 0x1000000000000000LL) {
                            value_101 = value_99;
                            value_100 = value_98;
                        }
                        value_92 = flac_data_3483cb0[value_101 >> 60] + value_100;
                    }
                    value_67 = value_92 - 1;
                    goto LABEL_86;
                }
            } else {
                value_82 = *((uint16 *)pointer_1 + 2080);
                value_83 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_84 = flac_data_3483ab0[HIGH8(value_83) ^ HIGH8(value_82)];
                    value_85 = flac_data_3483ab0[(uint8)(HIGH8(value_84) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_83))];
                    value_86 = flac_data_3483ab0[(uint8)(HIGH8(value_85) ^ value_84 ^ BYTE5(value_83))];
                    value_87 = flac_data_3483ab0[(uint8)(HIGH8(value_86) ^ value_85 ^ BYTE4(value_83))];
                    value_88 = flac_data_3483ab0[BYTE3(value_83) ^ (uint8)(HIGH8(value_87) ^ value_86)];
                    value_89 = flac_data_3483ab0[(uint8)(BYTE2(value_83) ^ HIGH8(value_88) ^ value_87)];
                    value_90 = flac_data_3483ab0[(uint8)(HIGH8(value_89) ^ BYTE1(value_83) ^ value_88)];
                    *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_83 ^ HIGH8(value_90) ^ value_89)] ^ (value_90 << 8);
                    goto LABEL_101;
                case 1:
                    value_82 = flac_data_3483ab0[(uint8)(HIGH8(value_82) ^ BYTE6(value_83))] ^ (value_82 << 8);
                    goto LABEL_94;
                case 2:
                LABEL_94:
                    value_82 = flac_data_3483ab0[(uint8)(HIGH8(value_82) ^ BYTE5(value_83))] ^ (value_82 << 8);
                    goto LABEL_95;
                case 3:
                LABEL_95:
                    value_82 = flac_data_3483ab0[(uint8)(HIGH8(value_82) ^ BYTE4(value_83))] ^ (value_82 << 8);
                    goto LABEL_96;
                case 4:
                LABEL_96:
                    value_82 = flac_data_3483ab0[BYTE3(value_83) ^ HIGH8(value_82)] ^ (value_82 << 8);
                    goto LABEL_97;
                case 5:
                LABEL_97:
                    value_82 = flac_data_3483ab0[(uint8)(BYTE2(value_83) ^ HIGH8(value_82))] ^ (value_82 << 8);
                    goto LABEL_98;
                case 6:
                LABEL_98:
                    value_82 = flac_data_3483ab0[(uint8)(HIGH8(value_82) ^ BYTE1(value_83))] ^ (value_82 << 8);
                    goto LABEL_99;
                case 7:
                LABEL_99:
                    value_82 = flac_data_3483ab0[(uint8)(HIGH8(value_82) ^ value_83)] ^ (value_82 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_82;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_101:
                value_20 = 0;
                *((uint32 *)pointer_1 + 12) = value_81 + 1;
                value_91 = swap_bytes64(*((uint64 *)pointer_1 + value_81 + 7));
                *((uint64 *)pointer_1 + 521) = value_91;
                value_52 = value_91;
                if (value_91)
                    goto LABEL_102;
            }
            value_67 = 64;
        LABEL_86:
            value_548 += value_67;
        } while (value_67 >= 0x40);
    }
    value_68 = value_52 << value_67;
    value_69 = value_67 + value_20;
    if (value_69 <= value_540) {
        value_102 = value_68 << ((uint8)value_533 + 1);
        value_70 = value_542 + value_69;
    } else {
        value_70 = value_69 - value_540;
        if (value_70 - 1 >= 0x1F)
            goto LABEL_682;
        value_71 = *((uint32 *)pointer_1 + 12);
        if (value_71 > 0x1FF) {
            drflac_reload_cache_2 = drflac__reload_cache(pointer_1);
            result = 0;
            if (!drflac_reload_cache_2)
                return result;
            value_103 = *((uint32 *)pointer_1 + 13);
            value_104 = value_70;
            if (64 - value_103 < (uint64)value_70)
                return result;
            value_105 = *((uint64 *)pointer_1 + 519);
            value_70 += value_103;
        } else {
            value_72 = *((uint16 *)pointer_1 + 2080);
            value_73 = *((uint64 *)pointer_1 + 521);
            switch (*((uint32 *)pointer_1 + 1044)) {
            case 0:
                value_74 = flac_data_3483ab0[HIGH8(value_73) ^ HIGH8(value_72)];
                value_75 = flac_data_3483ab0[(uint8)(HIGH8(value_74) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_73))];
                value_76 = flac_data_3483ab0[(uint8)(HIGH8(value_75) ^ value_74 ^ BYTE5(value_73))];
                value_77 = flac_data_3483ab0[(uint8)(HIGH8(value_76) ^ value_75 ^ BYTE4(value_73))];
                value_78 = flac_data_3483ab0[BYTE3(value_73) ^ (uint8)(HIGH8(value_77) ^ value_76)];
                value_79 = flac_data_3483ab0[(uint8)(BYTE2(value_73) ^ HIGH8(value_78) ^ value_77)];
                value_80 = flac_data_3483ab0[(uint8)(HIGH8(value_79) ^ BYTE1(value_73) ^ value_78)];
                *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_73 ^ HIGH8(value_80) ^ value_79)] ^ (value_80 << 8);
                goto LABEL_126;
            case 1:
                value_72 = flac_data_3483ab0[(uint8)(HIGH8(value_72) ^ BYTE6(value_73))] ^ (value_72 << 8);
                goto LABEL_119;
            case 2:
            LABEL_119:
                value_72 = flac_data_3483ab0[(uint8)(HIGH8(value_72) ^ BYTE5(value_73))] ^ (value_72 << 8);
                goto LABEL_120;
            case 3:
            LABEL_120:
                value_72 = flac_data_3483ab0[(uint8)(HIGH8(value_72) ^ BYTE4(value_73))] ^ (value_72 << 8);
                goto LABEL_121;
            case 4:
            LABEL_121:
                value_72 = flac_data_3483ab0[BYTE3(value_73) ^ HIGH8(value_72)] ^ (value_72 << 8);
                goto LABEL_122;
            case 5:
            LABEL_122:
                value_72 = flac_data_3483ab0[(uint8)(BYTE2(value_73) ^ HIGH8(value_72))] ^ (value_72 << 8);
                goto LABEL_123;
            case 6:
            LABEL_123:
                value_72 = flac_data_3483ab0[(uint8)(HIGH8(value_72) ^ BYTE1(value_73))] ^ (value_72 << 8);
                goto LABEL_124;
            case 7:
            LABEL_124:
                value_72 = flac_data_3483ab0[(uint8)(HIGH8(value_72) ^ value_73)] ^ (value_72 << 8);
                break;
            default:
                break;
            }
            *((uint16 *)pointer_1 + 2080) = value_72;
            *((uint32 *)pointer_1 + 1044) = 0;
        LABEL_126:
            *((uint32 *)pointer_1 + 12) = value_71 + 1;
            value_104 = value_70;
            value_106 = swap_bytes64(*((uint64 *)pointer_1 + value_71 + 7));
            *((uint64 *)pointer_1 + 521) = value_106;
            value_105 = value_106;
        }
        value_102 = value_105 << value_104;
    }
    *((uint64 *)pointer_1 + 519) = value_102;
    *((uint32 *)pointer_1 + 13) = value_70;
    if (!value_102)
        goto LABEL_147;
    if (value_102 >> 60) {
        value_107 = flac_data_3483cb0[value_102 >> 60];
    } else {
        value_108 = 0;
        value_109 = value_102 << 32;
        if (HIGH32(value_102))
            value_109 = value_102;
        LOW8(value_108) = HIGH32(value_102) == 0;
        value_110 = 32 * value_108;
        value_111 = value_109 << 16;
        value_112 = value_110 + 16;
        if (value_109 >= 0x1000000000000LL) {
            value_111 = value_109;
            value_112 = value_110;
        }
        value_113 = value_112 + 8;
        value_114 = value_111 << 8;
        if (value_111 >= 0x100000000000000LL) {
            value_114 = value_111;
            value_113 = value_112;
        }
        value_115 = value_113 + 4;
        value_116 = 16 * value_114;
        if (value_114 >= 0x1000000000000000LL) {
            value_116 = value_114;
            value_115 = value_113;
        }
        value_107 = flac_data_3483cb0[value_116 >> 60] + value_115;
    }
    value_117 = value_107 - 1;
    if (value_117 > 0x3F) {
    LABEL_147:
        value_132 = 64 - value_70;
        while (1) {
            value_133 = *((uint32 *)pointer_1 + 12);
            if (value_133 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_102 = *((uint64 *)pointer_1 + 519);
                value_70 = *((uint32 *)pointer_1 + 13);
                if (value_102) {
                LABEL_165:
                    if (value_102 >> 60) {
                        value_144 = flac_data_3483cb0[value_102 >> 60];
                    } else {
                        value_145 = 0;
                        value_146 = value_102 << 32;
                        if (HIGH32(value_102))
                            value_146 = value_102;
                        LOW8(value_145) = HIGH32(value_102) == 0;
                        value_147 = 32 * value_145;
                        value_148 = value_146 << 16;
                        value_149 = value_147 + 16;
                        if (value_146 >= 0x1000000000000LL) {
                            value_148 = value_146;
                            value_149 = value_147;
                        }
                        value_150 = value_149 + 8;
                        value_151 = value_148 << 8;
                        if (value_148 >= 0x100000000000000LL) {
                            value_151 = value_148;
                            value_150 = value_149;
                        }
                        value_152 = value_150 + 4;
                        value_153 = 16 * value_151;
                        if (value_151 >= 0x1000000000000000LL) {
                            value_153 = value_151;
                            value_152 = value_150;
                        }
                        value_144 = flac_data_3483cb0[value_153 >> 60] + value_152;
                    }
                    value_118 = value_144 - 1;
                    goto LABEL_149;
                }
            } else {
                value_134 = *((uint16 *)pointer_1 + 2080);
                value_135 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_136 = flac_data_3483ab0[HIGH8(value_135) ^ HIGH8(value_134)];
                    value_137 = flac_data_3483ab0[(uint8)(HIGH8(value_136) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_135))];
                    value_138 = flac_data_3483ab0[(uint8)(HIGH8(value_137) ^ value_136 ^ BYTE5(value_135))];
                    value_139 = flac_data_3483ab0[(uint8)(HIGH8(value_138) ^ value_137 ^ BYTE4(value_135))];
                    value_140 = flac_data_3483ab0[BYTE3(value_135) ^ (uint8)(HIGH8(value_139) ^ value_138)];
                    value_141 = flac_data_3483ab0[(uint8)(BYTE2(value_135) ^ HIGH8(value_140) ^ value_139)];
                    value_142 = flac_data_3483ab0[(uint8)(HIGH8(value_141) ^ BYTE1(value_135) ^ value_140)];
                    *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_135 ^ HIGH8(value_142) ^ value_141)] ^ (value_142 << 8);
                    goto LABEL_164;
                case 1:
                    value_134 = flac_data_3483ab0[(uint8)(HIGH8(value_134) ^ BYTE6(value_135))] ^ (value_134 << 8);
                    goto LABEL_157;
                case 2:
                LABEL_157:
                    value_134 = flac_data_3483ab0[(uint8)(HIGH8(value_134) ^ BYTE5(value_135))] ^ (value_134 << 8);
                    goto LABEL_158;
                case 3:
                LABEL_158:
                    value_134 = flac_data_3483ab0[(uint8)(HIGH8(value_134) ^ BYTE4(value_135))] ^ (value_134 << 8);
                    goto LABEL_159;
                case 4:
                LABEL_159:
                    value_134 = flac_data_3483ab0[BYTE3(value_135) ^ HIGH8(value_134)] ^ (value_134 << 8);
                    goto LABEL_160;
                case 5:
                LABEL_160:
                    value_134 = flac_data_3483ab0[(uint8)(BYTE2(value_135) ^ HIGH8(value_134))] ^ (value_134 << 8);
                    goto LABEL_161;
                case 6:
                LABEL_161:
                    value_134 = flac_data_3483ab0[(uint8)(HIGH8(value_134) ^ BYTE1(value_135))] ^ (value_134 << 8);
                    goto LABEL_162;
                case 7:
                LABEL_162:
                    value_134 = flac_data_3483ab0[(uint8)(HIGH8(value_134) ^ value_135)] ^ (value_134 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_134;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_164:
                value_70 = 0;
                *((uint32 *)pointer_1 + 12) = value_133 + 1;
                value_143 = swap_bytes64(*((uint64 *)pointer_1 + value_133 + 7));
                *((uint64 *)pointer_1 + 521) = value_143;
                value_102 = value_143;
                if (value_143)
                    goto LABEL_165;
            }
            value_118 = 64;
        LABEL_149:
            value_132 += value_118;
            if (value_118 < 0x40)
                goto LABEL_142;
        }
    }
    value_118 = value_117;
LABEL_142:
    value_119 = value_102 << value_118;
    value_120 = value_118 + value_70;
    if (value_120 <= value_540) {
        value_154 = value_119 << ((uint8)value_533 + 1);
        value_121 = value_542 + value_120;
    } else {
        value_121 = value_120 - value_540;
        if (value_121 - 1 >= 0x1F)
            goto LABEL_682;
        value_122 = *((uint32 *)pointer_1 + 12);
        if (value_122 > 0x1FF) {
            drflac_reload_cache_3 = drflac__reload_cache(pointer_1);
            result = 0;
            if (!drflac_reload_cache_3)
                return result;
            value_155 = *((uint32 *)pointer_1 + 13);
            value_156 = value_121;
            if (64 - value_155 < (uint64)value_121)
                return result;
            value_157 = *((uint64 *)pointer_1 + 519);
            value_121 += value_155;
        } else {
            value_123 = *((uint16 *)pointer_1 + 2080);
            value_124 = *((uint64 *)pointer_1 + 521);
            switch (*((uint32 *)pointer_1 + 1044)) {
            case 0:
                value_125 = flac_data_3483ab0[HIGH8(value_124) ^ HIGH8(value_123)];
                value_126 = flac_data_3483ab0[(uint8)(HIGH8(value_125) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_124))];
                value_127 = flac_data_3483ab0[(uint8)(HIGH8(value_126) ^ value_125 ^ BYTE5(value_124))];
                value_128 = flac_data_3483ab0[(uint8)(HIGH8(value_127) ^ value_126 ^ BYTE4(value_124))];
                value_129 = flac_data_3483ab0[BYTE3(value_124) ^ (uint8)(HIGH8(value_128) ^ value_127)];
                value_130 = flac_data_3483ab0[(uint8)(BYTE2(value_124) ^ HIGH8(value_129) ^ value_128)];
                value_131 = flac_data_3483ab0[(uint8)(HIGH8(value_130) ^ BYTE1(value_124) ^ value_129)];
                *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_124 ^ HIGH8(value_131) ^ value_130)] ^ (value_131 << 8);
                goto LABEL_189;
            case 1:
                value_123 = flac_data_3483ab0[(uint8)(HIGH8(value_123) ^ BYTE6(value_124))] ^ (value_123 << 8);
                goto LABEL_182;
            case 2:
            LABEL_182:
                value_123 = flac_data_3483ab0[(uint8)(HIGH8(value_123) ^ BYTE5(value_124))] ^ (value_123 << 8);
                goto LABEL_183;
            case 3:
            LABEL_183:
                value_123 = flac_data_3483ab0[(uint8)(HIGH8(value_123) ^ BYTE4(value_124))] ^ (value_123 << 8);
                goto LABEL_184;
            case 4:
            LABEL_184:
                value_123 = flac_data_3483ab0[BYTE3(value_124) ^ HIGH8(value_123)] ^ (value_123 << 8);
                goto LABEL_185;
            case 5:
            LABEL_185:
                value_123 = flac_data_3483ab0[(uint8)(BYTE2(value_124) ^ HIGH8(value_123))] ^ (value_123 << 8);
                goto LABEL_186;
            case 6:
            LABEL_186:
                value_123 = flac_data_3483ab0[(uint8)(HIGH8(value_123) ^ BYTE1(value_124))] ^ (value_123 << 8);
                goto LABEL_187;
            case 7:
            LABEL_187:
                value_123 = flac_data_3483ab0[(uint8)(HIGH8(value_123) ^ value_124)] ^ (value_123 << 8);
                break;
            default:
                break;
            }
            *((uint16 *)pointer_1 + 2080) = value_123;
            *((uint32 *)pointer_1 + 1044) = 0;
        LABEL_189:
            *((uint32 *)pointer_1 + 12) = value_122 + 1;
            value_156 = value_121;
            value_158 = swap_bytes64(*((uint64 *)pointer_1 + value_122 + 7));
            *((uint64 *)pointer_1 + 521) = value_158;
            value_157 = value_158;
        }
        value_154 = value_157 << value_156;
    }
    *((uint64 *)pointer_1 + 519) = value_154;
    *((uint32 *)pointer_1 + 13) = value_121;
    if (!value_154)
        goto LABEL_210;
    if (value_154 >> 60) {
        value_159 = flac_data_3483cb0[value_154 >> 60];
    } else {
        value_160 = 0;
        value_161 = value_154 << 32;
        if (HIGH32(value_154))
            value_161 = value_154;
        LOW8(value_160) = HIGH32(value_154) == 0;
        value_162 = 32 * value_160;
        value_163 = value_161 << 16;
        value_164 = value_162 + 16;
        if (value_161 >= 0x1000000000000LL) {
            value_163 = value_161;
            value_164 = value_162;
        }
        value_165 = value_164 + 8;
        value_166 = value_163 << 8;
        if (value_163 >= 0x100000000000000LL) {
            value_166 = value_163;
            value_165 = value_164;
        }
        value_167 = value_165 + 4;
        value_168 = 16 * value_166;
        if (value_166 >= 0x1000000000000000LL) {
            value_168 = value_166;
            value_167 = value_165;
        }
        value_159 = flac_data_3483cb0[value_168 >> 60] + value_167;
    }
    value_169 = value_159 - 1;
    if (value_169 > 0x3F) {
    LABEL_210:
        value_184 = 64 - value_121;
        while (1) {
            value_185 = *((uint32 *)pointer_1 + 12);
            if (value_185 > 0x1FF) {
                if (!(uint32)drflac__reload_cache(pointer_1))
                    return 0;
                value_154 = *((uint64 *)pointer_1 + 519);
                value_121 = *((uint32 *)pointer_1 + 13);
                if (value_154) {
                LABEL_228:
                    if (value_154 >> 60) {
                        value_196 = flac_data_3483cb0[value_154 >> 60];
                    } else {
                        value_197 = 0;
                        value_198 = value_154 << 32;
                        if (HIGH32(value_154))
                            value_198 = value_154;
                        LOW8(value_197) = HIGH32(value_154) == 0;
                        value_199 = 32 * value_197;
                        value_200 = value_198 << 16;
                        value_201 = value_199 + 16;
                        if (value_198 >= 0x1000000000000LL) {
                            value_200 = value_198;
                            value_201 = value_199;
                        }
                        value_202 = value_201 + 8;
                        value_203 = value_200 << 8;
                        if (value_200 >= 0x100000000000000LL) {
                            value_203 = value_200;
                            value_202 = value_201;
                        }
                        value_204 = value_202 + 4;
                        value_205 = 16 * value_203;
                        if (value_203 >= 0x1000000000000000LL) {
                            value_205 = value_203;
                            value_204 = value_202;
                        }
                        value_196 = flac_data_3483cb0[value_205 >> 60] + value_204;
                    }
                    value_170 = value_196 - 1;
                    goto LABEL_212;
                }
            } else {
                value_186 = *((uint16 *)pointer_1 + 2080);
                value_187 = *((uint64 *)pointer_1 + 521);
                switch (*((uint32 *)pointer_1 + 1044)) {
                case 0:
                    value_188 = flac_data_3483ab0[HIGH8(value_187) ^ HIGH8(value_186)];
                    value_189 = flac_data_3483ab0[(uint8)(HIGH8(value_188) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_187))];
                    value_190 = flac_data_3483ab0[(uint8)(HIGH8(value_189) ^ value_188 ^ BYTE5(value_187))];
                    value_191 = flac_data_3483ab0[(uint8)(HIGH8(value_190) ^ value_189 ^ BYTE4(value_187))];
                    value_192 = flac_data_3483ab0[BYTE3(value_187) ^ (uint8)(HIGH8(value_191) ^ value_190)];
                    value_193 = flac_data_3483ab0[(uint8)(BYTE2(value_187) ^ HIGH8(value_192) ^ value_191)];
                    value_194 = flac_data_3483ab0[(uint8)(HIGH8(value_193) ^ BYTE1(value_187) ^ value_192)];
                    *((uint16 *)pointer_1 + 2080) = flac_data_3483ab0[(uint8)(value_187 ^ HIGH8(value_194) ^ value_193)] ^ (value_194 << 8);
                    goto LABEL_227;
                case 1:
                    value_186 = flac_data_3483ab0[(uint8)(HIGH8(value_186) ^ BYTE6(value_187))] ^ (value_186 << 8);
                    goto LABEL_220;
                case 2:
                LABEL_220:
                    value_186 = flac_data_3483ab0[(uint8)(HIGH8(value_186) ^ BYTE5(value_187))] ^ (value_186 << 8);
                    goto LABEL_221;
                case 3:
                LABEL_221:
                    value_186 = flac_data_3483ab0[(uint8)(HIGH8(value_186) ^ BYTE4(value_187))] ^ (value_186 << 8);
                    goto LABEL_222;
                case 4:
                LABEL_222:
                    value_186 = flac_data_3483ab0[BYTE3(value_187) ^ HIGH8(value_186)] ^ (value_186 << 8);
                    goto LABEL_223;
                case 5:
                LABEL_223:
                    value_186 = flac_data_3483ab0[(uint8)(BYTE2(value_187) ^ HIGH8(value_186))] ^ (value_186 << 8);
                    goto LABEL_224;
                case 6:
                LABEL_224:
                    value_186 = flac_data_3483ab0[(uint8)(HIGH8(value_186) ^ BYTE1(value_187))] ^ (value_186 << 8);
                    goto LABEL_225;
                case 7:
                LABEL_225:
                    value_186 = flac_data_3483ab0[(uint8)(HIGH8(value_186) ^ value_187)] ^ (value_186 << 8);
                    break;
                default:
                    break;
                }
                *((uint16 *)pointer_1 + 2080) = value_186;
                *((uint32 *)pointer_1 + 1044) = 0;
            LABEL_227:
                value_121 = 0;
                *((uint32 *)pointer_1 + 12) = value_185 + 1;
                value_195 = swap_bytes64(*((uint64 *)pointer_1 + value_185 + 7));
                *((uint64 *)pointer_1 + 521) = value_195;
                value_154 = value_195;
                if (value_195)
                    goto LABEL_228;
            }
            value_170 = 64;
        LABEL_212:
            value_184 += value_170;
            if (value_170 < 0x40)
                goto LABEL_205;
        }
    }
    value_170 = value_169;
LABEL_205:
    value_171 = value_154 << value_170;
    value_172 = value_170 + value_121;
    if (value_172 <= value_540) {
        value_206 = value_171 << value_542;
        value_173 = value_542 + value_172;
        goto LABEL_254;
    }
    value_173 = value_172 - value_540;
    if (value_173 - 1 >= 0x1F)
    LABEL_682:
        assert_fail("drflac__read_rice_parts_x1", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 3502,
                    "riceParamPartLoBitCount > 0 && riceParamPartLoBitCount < 32");
    value_174 = *((uint32 *)pointer_1 + 12);
    if (value_174 <= 0x1FF) {
        value_175 = *((uint16 *)pointer_1 + 2080);
        value_176 = *((uint64 *)pointer_1 + 521);
        switch (*((uint32 *)pointer_1 + 1044)) {
        case 0:
            value_177 = flac_data_3483ab0[HIGH8(value_176) ^ HIGH8(value_175)];
            value_178 = flac_data_3483ab0[(uint8)(HIGH8(value_177) ^ *((uint16 *)pointer_1 + 2080) ^ BYTE6(value_176))];
            value_179 = flac_data_3483ab0[(uint8)(HIGH8(value_178) ^ value_177 ^ BYTE5(value_176))];
            value_180 = flac_data_3483ab0[(uint8)(HIGH8(value_179) ^ value_178 ^ BYTE4(value_176))];
            value_181 = flac_data_3483ab0[BYTE3(value_176) ^ (uint8)(HIGH8(value_180) ^ value_179)];
            value_182 = flac_data_3483ab0[(uint8)(BYTE2(value_176) ^ HIGH8(value_181) ^ value_180)];
            value_183 = flac_data_3483ab0[(uint8)(HIGH8(value_182) ^ BYTE1(value_176) ^ value_181)];
            *((uint16 *)pointer_1 + 2080) =
                flac_data_3483ab0[(uint8)(value_176 ^ ((uint16)(value_183 ^ (value_182 << 8)) >> 8))] ^ (value_183 << 8);
            goto LABEL_252;
        case 1:
            value_175 = flac_data_3483ab0[(uint8)(HIGH8(value_175) ^ BYTE6(value_176))] ^ (value_175 << 8);
            goto LABEL_245;
        case 2:
        LABEL_245:
            value_175 = flac_data_3483ab0[(uint8)(HIGH8(value_175) ^ BYTE5(value_176))] ^ (value_175 << 8);
            goto LABEL_246;
        case 3:
        LABEL_246:
            value_175 = flac_data_3483ab0[(uint8)(HIGH8(value_175) ^ BYTE4(value_176))] ^ (value_175 << 8);
            goto LABEL_247;
        case 4:
        LABEL_247:
            value_175 = flac_data_3483ab0[BYTE3(value_176) ^ HIGH8(value_175)] ^ (value_175 << 8);
            goto LABEL_248;
        case 5:
        LABEL_248:
            value_175 = flac_data_3483ab0[(uint8)(BYTE2(value_176) ^ HIGH8(value_175))] ^ (value_175 << 8);
            goto LABEL_249;
        case 6:
        LABEL_249:
            value_175 = flac_data_3483ab0[(uint8)(HIGH8(value_175) ^ BYTE1(value_176))] ^ (value_175 << 8);
            goto LABEL_250;
        case 7:
        LABEL_250:
            value_175 = flac_data_3483ab0[(uint8)(HIGH8(value_175) ^ value_176)] ^ (value_175 << 8);
            break;
        default:
            break;
        }
        *((uint16 *)pointer_1 + 2080) = value_175;
        *((uint32 *)pointer_1 + 1044) = 0;
    LABEL_252:
        *((uint32 *)pointer_1 + 12) = value_174 + 1;
        value_208 = value_173;
        value_210 = swap_bytes64(*((uint64 *)pointer_1 + value_174 + 7));
        *((uint64 *)pointer_1 + 521) = value_210;
        value_209 = value_210;
        goto LABEL_253;
    }
    drflac_reload_cache_4 = drflac__reload_cache(pointer_1);
    result = 0;
    if (drflac_reload_cache_4) {
        value_207 = *((uint32 *)pointer_1 + 13);
        value_208 = value_173;
        if (64 - value_207 >= (uint64)value_173) {
            value_209 = *((uint64 *)pointer_1 + 519);
            value_173 += value_207;
        LABEL_253:
            value_206 = value_209 << value_208;
        LABEL_254:
            *((uint64 *)pointer_1 + 519) = value_206;
            *((uint32 *)pointer_1 + 13) = value_173;
            if (value_535 < 0x21)
                __asm { jmp     [rbp+var_120] }
                goto LABEL_684;
        }
    }
    return result;
}
#endif

// ============================================================================
//  Seeking
// ============================================================================

// Seeks a FLAC stream to a sample.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/flac.s.
int64 drflac_seek_to_pcm_frame(int64 arg_1, uint64 arg_2, double amount_1) {
    int64 value_1, value_9, value_14, value_15, value_16, value_18, value_19, value_20, value_21, value_22, value_23, value_25, value_28,
        value_29;
    int64 value_31, value_34, value_36, value_37, value_42, value_43, value_44, value_45, value_48, value_50, value_52, value_53, value_55,
        value_56;
    int64 value_57, value_58, value_61, value_63, value_67, value_70, value_72, value_73, value_74, value_75, result, value_76, value_78,
        value_82;
    int64 value_86, value_87, value_93, value_94, value_96;
    uint64 value_2, value_3, value_5, value_7, value_8, value_24, value_33, value_38, value_39, value_46, value_47, value_49, value_59,
        value_60;
    uint64 value_62, value_64, value_65, value_66, value_68, value_69, value_77, value_79, value_80, value_81, value_83, value_85, value_88,
        value_89;
    uint64 value_90, value_91, value_92, value_95;
    uint32 value_4, value_6, value_26, value_27, value_30;
    uint8 value_10, value_11, value_13;
    bool value_12, value_40;
    uint16 value_32;
    int value_35, drflac_decode_flac_frame, drflac_decode_flac_frame_2, next_flac_frame, drflac_decode_flac_frame_3,
        drflac_decode_flac_frame_4, drflac_decode_flac_frame_5, next_flac_frame_header, drflac_decode_flac_frame_6, flac_frame,
        drflac_decode_flac_frame_7;
    char value_54, value_84;
    uint32 (*value_17)(int64, int64, int64);
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint32 (*value_41)(int64, int64, int64);
    uint128 *pointer_3;
    uint32 (*value_51)(int64, int64, int64);
    uint128 *pointer_4;
    uint32 (*value_71)(int64, int64, int64);
    uint64 *pointer_5;
    uint128 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_1)
        return 0;
    value_2 = AT(uint64, arg_1, 232);
    value_3 = arg_2;
    value_4 = 1;
    if (value_2 == arg_2)
        return value_4;
    if (!arg_2) {
        AT(uint64, arg_1, 232) = 0;
        value_4 = 0;
        value_16 = AT(uint64, arg_1, 240);
        value_17 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
        value_18 = AT(uint64, arg_1, 344);
        if ((value_16 & 0xFFFFFFFF80000000LL) != 0) {
            if (!((uint32 (*)(int64, int64, uint64, double))value_17)(value_18, 0x7FFFFFFF, 0, amount_1)) {
            LABEL_29:
                AT(uint64, arg_1, 232) = 0;
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                AT(uint128, arg_1, 104) = 0u;
                AT(uint128, arg_1, 120) = 0u;
                AT(uint128, arg_1, 72) = 0u;
                AT(uint128, arg_1, 88) = 0u;
                return value_4;
            }
            value_19 = value_16 - 0x7FFFFFFF;
            while (1) {
                value_17 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
                value_18 = AT(uint64, arg_1, 344);
                if ((value_19 & 0xFFFFFFFF80000000LL) == 0)
                    break;
                value_19 -= 0x7FFFFFFF;
                if (!value_17(value_18, 0x7FFFFFFF, 1))
                    goto LABEL_29;
            }
            value_20 = (uint32)value_19;
            value_21 = 1;
        } else {
            value_20 = (uint32)value_16;
            value_21 = 0;
        }
        if (((uint32 (*)(int64, int64, int64, double))value_17)(value_18, value_20, value_21, amount_1)) {
            value_4 = 1;
            AT(uint64, arg_1, 368) = 0x4000000200LL;
            AT(uint64, arg_1, 4472) = 0;
            AT(uint64, arg_1, 4488) = 0;
            AT(uint32, arg_1, 4496) = 0;
            AT(uint128, arg_1, 352) = 0u;
        }
        goto LABEL_29;
    }
    value_5 = AT(uint64, arg_1, 56);
    value_6 = AT(uint16, arg_1, 88);
    value_7 = value_5;
    if (arg_2 < value_5)
        value_7 = arg_2;
    if (value_5)
        value_3 = value_7;
    if ((uint16)value_6 > AT(uint16, arg_1, 288))
        goto LABEL_39;
    value_8 = AT(uint32, arg_1, 96);
    if (value_6 < (uint32)value_8)
        goto LABEL_39;
    value_9 = AT(char, arg_1, 90);
    if (value_9 >= 11)
        assert_fail("drflac__get_channel_count_from_channel_assignment", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5770,
                    "channelAssignment <= 10");
    value_10 = data_3483a9a[value_9];
    if (value_10 != AT(uint8, arg_1, 52))
        goto LABEL_39;
    value_11 = value_10;
    value_12 = value_10 < 2u;
    value_13 = 1;
    if (!value_12)
        value_13 = value_11;
    if (AT(uint8, arg_1, 53) != 32) {
        value_22 = 16 * (uint32)value_13;
        value_23 = 0;
        do {
            if (!*(uint64 *)(arg_1 + value_23 + 112))
                goto LABEL_39;
            value_23 += 16;
        } while (value_22 != value_23);
    LABEL_33:
        value_24 = value_3 - value_2;
        if (value_3 <= value_2) {
            if (value_2 - value_3 >= value_6 - (uint32)value_8)
                goto LABEL_39;
            AT(uint32, arg_1, 96) = value_8 + value_2 - value_3;
        } else {
            if (value_24 >= value_8)
                goto LABEL_39;
            AT(uint32, arg_1, 96) = value_8 - value_24;
        }
        AT(uint64, arg_1, 232) = value_3;
        return 1;
    }
    value_14 = 16 * (uint32)value_13;
    value_15 = 0;
    while (*(uint64 *)(arg_1 + value_15 + 112)) {
        value_15 += 16;
        if (value_14 == value_15)
            goto LABEL_33;
    }
LABEL_39:
    value_91 = value_2;
    if ((AT(uint8, arg_1, 312) & 1) != 0)
        goto LABEL_54;
    pointer_1 = *(uint64 **)(arg_1 + 296);
    if (!pointer_1)
        goto LABEL_54;
    value_25 = AT(uint32, arg_1, 68);
    if (!AT(uint32, arg_1, 68) || *pointer_1 > value_3)
        goto LABEL_54;
    value_26 = value_25 - 1;
    value_27 = 0;
    if (*pointer_1 < value_3) {
        value_27 = -1;
        value_28 = 24;
        value_29 = 24 * value_25;
        while (value_29 != value_28) {
            ++value_27;
            value_12 = pointer_1[(uint64)value_28 / 8] < value_3;
            value_28 += 24;
            if (!value_12)
                goto LABEL_49;
        }
        value_27 = value_26;
    }
LABEL_49:
    value_30 = value_27;
    value_31 = 3LL * value_27;
    value_32 = pointer_1[3 * value_27 + 2];
    if (!value_32)
        goto LABEL_54;
    if (value_32 > AT(uint16, arg_1, 54))
        goto LABEL_54;
    pointer_2 = &pointer_1[value_31];
    if (value_5) {
        if (*pointer_2 > value_5)
            goto LABEL_54;
    }
    value_33 = pointer_2[1];
    value_34 = AT(uint64, arg_1, 240);
    if (value_33 > ~value_34)
        goto LABEL_54;
    if (value_5) {
        HIGH32(amount_1) = HIGH32(value_1);
        *(float *)&amount_1 = (float)(int64)(AT(uint8, arg_1, 52) * value_5 * AT(uint8, arg_1, 53)) * 0.125;
        value_76 = (int64) * (float *)&amount_1;
        *(float *)&amount_1 = *(float *)&amount_1 - 9.223372e18;
        value_77 = value_34 + (value_76 | (value_76 >> 63) & (int64) * (float *)&amount_1);
        if (value_30 < value_26) {
            value_78 = value_30 + 1;
            if (pointer_1[3 * value_78] != -1) {
                pointer_5 = &pointer_1[3 * value_78];
                value_79 = pointer_5[1];
                if (value_33 >= value_79 || value_79 > ~value_34 || !*((uint16 *)pointer_5 + 8))
                    goto LABEL_54;
                value_77 = value_34 + value_79 - 1;
            }
        }
        value_80 = value_33 + value_34;
        value_95 = value_77;
        if (value_80 > value_77)
            goto LABEL_54;
        if ((uint32)drflac__seek_to_byte(arg_1 + 320, value_80)) {
            amount_1 = 0.0;
            AT(uint128, arg_1, 200) = 0u;
            AT(uint128, arg_1, 216) = 0u;
            AT(uint128, arg_1, 168) = 0u;
            AT(uint128, arg_1, 184) = 0u;
            AT(uint128, arg_1, 136) = 0u;
            AT(uint128, arg_1, 152) = 0u;
            AT(uint128, arg_1, 104) = 0u;
            AT(uint128, arg_1, 120) = 0u;
            AT(uint128, arg_1, 72) = 0u;
            AT(uint128, arg_1, 88) = 0u;
            if ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                value_81 = AT(uint64, arg_1, 72);
                if (!value_81)
                    value_81 = AT(uint32, arg_1, 80) * (uint64)AT(uint16, arg_1, 54);
                AT(uint64, arg_1, 232) = value_81;
                if (value_81 > value_7)
                    goto LABEL_54;
                if ((uint32)drflac__seek_to_pcm_frame__binary_search(arg_1, value_7, value_80, value_95))
                    goto LABEL_170;
            }
        }
    }
    value_82 = AT(uint64, arg_1, 296);
    value_83 = AT(uint64, arg_1, 232);
    if (value_3 < value_83 || *(uint64 *)(value_82 + 8 * value_31) > value_83) {
        value_96 = *(uint64 *)(value_82 + 8 * value_31);
        if (!(uint32)drflac__seek_to_byte(arg_1 + 320, AT(uint64, arg_1, 240) + *(uint64 *)(value_82 + 8 * value_31 + 8)))
            goto LABEL_54;
        next_flac_frame_header = drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72);
        value_84 = 1;
        if (!next_flac_frame_header)
            goto LABEL_54;
    } else if (value_83) {
        value_84 = 0;
        value_96 = AT(uint64, arg_1, 232);
    } else if (AT(uint32, arg_1, 96)) {
        value_96 = 0;
        value_84 = 0;
    } else {
        if (!(uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72))
            goto LABEL_54;
        value_84 = 1;
        value_96 = 0;
    }
    value_85 = AT(uint64, arg_1, 72);
    if (!value_85)
        value_85 = AT(uint32, arg_1, 80) * (uint64)AT(uint16, arg_1, 54);
    if (value_3 >= value_96 + (value_85 + AT(uint16, arg_1, 88) == 0) + (uint64)AT(uint16, arg_1, 88)) {
        if (value_84) {
            flac_frame = drflac__seek_to_next_flac_frame(arg_1);
            if (flac_frame == -100)
                goto LABEL_223;
            if (flac_frame)
                goto LABEL_54;
        } else {
            AT(uint32, arg_1, 96) = 0;
        }
        JUMPOUT(0x119302);
    }
    if (!value_84) {
        value_86 = value_3 - value_96;
        if (value_3 == value_96) {
            value_87 = 0;
        } else {
            pointer_6 = (uint128 *)(arg_1 + 104);
            value_87 = 0;
            value_88 = value_3 - value_96;
            while (1) {
                value_89 = AT(uint32, arg_1, 96);
                if (!AT(uint32, arg_1, 96))
                    break;
                value_90 = value_88 - value_89;
                if (value_88 < value_89) {
                    value_87 += value_88;
                    AT(uint32, arg_1, 96) = value_89 - value_88;
                    goto LABEL_227;
                }
                value_87 += value_89;
                value_88 -= value_89;
                AT(uint32, arg_1, 96) = 0;
            LABEL_214:
                if (!value_90)
                    goto LABEL_227;
            }
            while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                drflac_decode_flac_frame_7 = drflac__decode_flac_frame(arg_1);
                if (!drflac_decode_flac_frame_7) {
                    value_86 = value_3 - value_96;
                    value_90 = value_88;
                    goto LABEL_214;
                }
                amount_1 = 0.0;
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                *pointer_6 = 0u;
                AT(uint128, arg_1, 120) = 0u;
                if (drflac_decode_flac_frame_7 != -100)
                    goto LABEL_226;
            }
            amount_1 = 0.0;
            AT(uint128, arg_1, 200) = 0u;
            AT(uint128, arg_1, 216) = 0u;
            AT(uint128, arg_1, 168) = 0u;
            AT(uint128, arg_1, 184) = 0u;
            AT(uint128, arg_1, 136) = 0u;
            AT(uint128, arg_1, 152) = 0u;
            *pointer_6 = 0u;
            AT(uint128, arg_1, 120) = 0u;
        LABEL_226:
            value_86 = value_3 - value_96;
        }
    LABEL_227:
        AT(uint64, arg_1, 232) += value_87;
        if (value_87 == value_86)
            goto LABEL_170;
    LABEL_54:
        if ((AT(uint8, arg_1, 312) & 2) != 0 || !AT(uint64, arg_1, 56))
            goto LABEL_81;
        value_35 = AT(uint16, arg_1, 54);
        value_36 = AT(uint64, arg_1, 240);
        value_37 = AT(uint64, arg_1, 344);
        value_38 = 4096;
        value_39 = (uint32)(2 * value_35);
        value_40 = value_35 == 0;
        value_41 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
        if (!value_40)
            value_38 = value_39;
        if ((value_36 & 0xFFFFFFFF80000000LL) != 0) {
            if (!((uint32 (*)(int64, int64, uint64, double))value_41)(value_37, 0x7FFFFFFF, 0, amount_1))
                goto LABEL_80;
            value_42 = value_36 - 0x7FFFFFFF;
            while (1) {
                value_41 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
                value_37 = AT(uint64, arg_1, 344);
                if ((value_42 & 0xFFFFFFFF80000000LL) == 0)
                    break;
                value_42 -= 0x7FFFFFFF;
                if (!value_41(value_37, 0x7FFFFFFF, 1))
                    goto LABEL_80;
            }
            value_43 = (uint32)value_42;
            value_44 = 1;
        } else {
            value_43 = (uint32)value_36;
            value_44 = 0;
        }
        if (((uint32 (*)(int64, int64, int64, double))value_41)(value_37, value_43, value_44, amount_1)) {
            AT(uint64, arg_1, 368) = 0x4000000200LL;
            AT(uint64, arg_1, 4472) = 0;
            AT(uint64, arg_1, 4488) = 0;
            AT(uint32, arg_1, 4496) = 0;
            AT(uint128, arg_1, 352) = 0u;
            amount_1 = 0.0;
            AT(uint64, arg_1, 232) = 0;
            AT(uint128, arg_1, 72) = 0u;
            AT(uint128, arg_1, 88) = 0u;
            AT(uint128, arg_1, 104) = 0u;
            AT(uint128, arg_1, 120) = 0u;
            AT(uint128, arg_1, 136) = 0u;
            AT(uint128, arg_1, 152) = 0u;
            AT(uint128, arg_1, 168) = 0u;
            AT(uint128, arg_1, 184) = 0u;
            AT(uint128, arg_1, 200) = 0u;
            AT(uint128, arg_1, 216) = 0u;
            if (value_3 >= value_38) {
                HIGH32(amount_1) = HIGH32(value_1);
                *(float *)&amount_1 = (float)(int64)(AT(uint64, arg_1, 56) * AT(uint8, arg_1, 52) * AT(uint8, arg_1, 53)) * 0.125;
                value_57 = (int64) * (float *)&amount_1;
                *(float *)&amount_1 = *(float *)&amount_1 - 9.223372e18;
                if ((uint32)drflac__seek_to_pcm_frame__binary_search(arg_1, value_3, AT(uint64, arg_1, 240),
                                                                     AT(uint64, arg_1, 240) +
                                                                         (value_57 | (value_57 >> 63) & (int64) * (float *)&amount_1)))
                    goto LABEL_170;
            } else {
                pointer_3 = (uint128 *)(arg_1 + 104);
                value_45 = 0;
                value_46 = value_3;
                while (2) {
                    while (1) {
                        value_47 = AT(uint32, arg_1, 96);
                        if (!AT(uint32, arg_1, 96))
                            break;
                        value_48 = value_46 - value_47;
                        if (value_46 < value_47) {
                            value_45 += value_46;
                            AT(uint32, arg_1, 96) = value_47 - value_46;
                            goto LABEL_169;
                        }
                        value_45 += value_47;
                        value_46 -= value_47;
                        AT(uint32, arg_1, 96) = 0;
                        if (!value_48)
                            goto LABEL_169;
                    }
                    value_93 = value_45;
                    while (1) {
                        if (!(uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                            value_45 = value_93;
                            amount_1 = 0.0;
                            AT(uint128, arg_1, 200) = 0u;
                            AT(uint128, arg_1, 216) = 0u;
                            AT(uint128, arg_1, 168) = 0u;
                            AT(uint128, arg_1, 184) = 0u;
                            AT(uint128, arg_1, 136) = 0u;
                            AT(uint128, arg_1, 152) = 0u;
                            *pointer_3 = 0u;
                            AT(uint128, arg_1, 120) = 0u;
                            goto LABEL_169;
                        }
                        drflac_decode_flac_frame = drflac__decode_flac_frame(arg_1);
                        if (!drflac_decode_flac_frame)
                            break;
                        amount_1 = 0.0;
                        AT(uint128, arg_1, 200) = 0u;
                        AT(uint128, arg_1, 216) = 0u;
                        AT(uint128, arg_1, 168) = 0u;
                        AT(uint128, arg_1, 184) = 0u;
                        AT(uint128, arg_1, 136) = 0u;
                        AT(uint128, arg_1, 152) = 0u;
                        *pointer_3 = 0u;
                        AT(uint128, arg_1, 120) = 0u;
                        if (drflac_decode_flac_frame != -100) {
                            value_45 = value_93;
                            goto LABEL_169;
                        }
                    }
                    value_45 = value_93;
                    if (value_46)
                        continue;
                    break;
                }
            LABEL_169:
                AT(uint64, arg_1, 232) += value_45;
                if (value_45 == value_3)
                    goto LABEL_170;
            }
        LABEL_81:
            if ((AT(uint8, arg_1, 312) & 4) != 0)
                goto LABEL_154;
            value_49 = AT(uint64, arg_1, 232);
            if (value_3 >= value_49) {
                if (value_49) {
                    value_54 = 0;
                    goto LABEL_103;
                }
                if (AT(uint32, arg_1, 96)) {
                    value_49 = 0;
                    value_54 = 0;
                    goto LABEL_103;
                }
                value_58 = arg_1 + 72;
            LABEL_101:
                if (!(uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), value_58))
                    goto LABEL_154;
                value_54 = 1;
                value_49 = 0;
            LABEL_103:
                value_59 = AT(uint64, arg_1, 72);
                if (!value_59)
                    value_59 = AT(uint32, arg_1, 80) * (uint64)AT(uint16, arg_1, 54);
                value_60 = value_49 + (value_59 + AT(uint16, arg_1, 88) == 0) + (uint64)AT(uint16, arg_1, 88);
                if (value_3 >= value_60) {
                    if (!value_54) {
                        value_67 = AT(uint32, arg_1, 96);
                        AT(uint32, arg_1, 96) = 0;
                        value_60 = value_67 + value_49;
                        goto LABEL_129;
                    }
                    value_61 = arg_1;
                    goto LABEL_112;
                }
                if (value_54) {
                    drflac_decode_flac_frame_2 = drflac__decode_flac_frame(arg_1);
                    if (drflac_decode_flac_frame_2) {
                        if (drflac_decode_flac_frame_2 == -100) {
                            while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                                value_68 = AT(uint64, arg_1, 72);
                                if (!value_68)
                                    value_68 = AT(uint32, arg_1, 80) * (uint64)AT(uint16, arg_1, 54);
                                value_61 = arg_1;
                                value_60 = value_49 + (value_68 + AT(uint16, arg_1, 88) == 0) + (uint64)AT(uint16, arg_1, 88);
                                if (value_3 >= value_60) {
                                LABEL_112:
                                    next_flac_frame = drflac__seek_to_next_flac_frame(value_61);
                                    if (next_flac_frame != -100) {
                                        if (next_flac_frame)
                                            break;
                                    LABEL_129:
                                        value_49 = value_60;
                                        if (value_60 == value_3)
                                            goto LABEL_170;
                                    }
                                } else {
                                    drflac_decode_flac_frame_4 = drflac__decode_flac_frame(arg_1);
                                    if (drflac_decode_flac_frame_4 != -100) {
                                        if (drflac_decode_flac_frame_4)
                                            break;
                                        goto LABEL_136;
                                    }
                                }
                            }
                        }
                    LABEL_154:
                        value_70 = AT(uint64, arg_1, 240);
                        value_71 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
                        value_72 = AT(uint64, arg_1, 344);
                        if ((value_70 & 0xFFFFFFFF80000000LL) != 0) {
                            if (!((uint32 (*)(int64, int64, uint64, double))value_71)(value_72, 0x7FFFFFFF, 0, amount_1)) {
                            LABEL_164:
                                AT(uint64, arg_1, 232) = 0;
                                AT(uint128, arg_1, 200) = 0u;
                                AT(uint128, arg_1, 216) = 0u;
                                AT(uint128, arg_1, 168) = 0u;
                                AT(uint128, arg_1, 184) = 0u;
                                AT(uint128, arg_1, 136) = 0u;
                                AT(uint128, arg_1, 152) = 0u;
                                AT(uint128, arg_1, 104) = 0u;
                                AT(uint128, arg_1, 120) = 0u;
                                AT(uint128, arg_1, 72) = 0u;
                                AT(uint128, arg_1, 88) = 0u;
                                if (value_91) {
                                    if (!(uint32)drflac_seek_to_pcm_frame(arg_1, value_91, 0.0))
                                        drflac__seek_to_first_pcm_frame(arg_1);
                                }
                                return 0;
                            }
                            value_73 = value_70 - 0x7FFFFFFF;
                            while (1) {
                                value_71 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
                                value_72 = AT(uint64, arg_1, 344);
                                if ((value_73 & 0xFFFFFFFF80000000LL) == 0)
                                    break;
                                value_73 -= 0x7FFFFFFF;
                                if (!value_71(value_72, 0x7FFFFFFF, 1))
                                    goto LABEL_164;
                            }
                            value_74 = (uint32)value_73;
                            value_75 = 1;
                        } else {
                            value_74 = (uint32)value_70;
                            value_75 = 0;
                        }
                        if (((uint32 (*)(int64, int64, int64, double))value_71)(value_72, value_74, value_75, amount_1)) {
                            AT(uint64, arg_1, 368) = 0x4000000200LL;
                            AT(uint64, arg_1, 4472) = 0;
                            AT(uint64, arg_1, 4488) = 0;
                            AT(uint32, arg_1, 4496) = 0;
                            AT(uint128, arg_1, 352) = 0u;
                        }
                        goto LABEL_164;
                    }
                LABEL_136:
                    value_62 = value_3 - value_49;
                    if (value_3 != value_49) {
                        pointer_4 = (uint128 *)(arg_1 + 104);
                        value_63 = 0;
                        value_64 = value_3 - value_49;
                        value_92 = value_3 - value_49;
                        while (1) {
                            value_65 = AT(uint32, arg_1, 96);
                            if (!AT(uint32, arg_1, 96))
                                break;
                            value_69 = value_64 - value_65;
                            if (value_64 < value_65)
                                goto LABEL_190;
                            value_63 += value_65;
                            value_64 -= value_65;
                            AT(uint32, arg_1, 96) = 0;
                        LABEL_141:
                            if (!value_69)
                                goto LABEL_153;
                        }
                        value_94 = value_63;
                        while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                            drflac_decode_flac_frame_5 = drflac__decode_flac_frame(arg_1);
                            if (!drflac_decode_flac_frame_5) {
                                value_62 = value_3 - value_49;
                                value_69 = value_64;
                                goto LABEL_141;
                            }
                            amount_1 = 0.0;
                            AT(uint128, arg_1, 200) = 0u;
                            AT(uint128, arg_1, 216) = 0u;
                            AT(uint128, arg_1, 168) = 0u;
                            AT(uint128, arg_1, 184) = 0u;
                            AT(uint128, arg_1, 136) = 0u;
                            AT(uint128, arg_1, 152) = 0u;
                            *pointer_4 = 0u;
                            AT(uint128, arg_1, 120) = 0u;
                            if (drflac_decode_flac_frame_5 != -100)
                                goto LABEL_152;
                        }
                    LABEL_151:
                        amount_1 = 0.0;
                        pointer_4[6] = 0u;
                        pointer_4[7] = 0u;
                        pointer_4[4] = 0u;
                        pointer_4[5] = 0u;
                        pointer_4[2] = 0u;
                        pointer_4[3] = 0u;
                        *pointer_4 = 0u;
                        pointer_4[1] = 0u;
                    LABEL_152:
                        value_62 = value_92;
                        value_63 = value_94;
                    LABEL_153:
                        AT(uint64, arg_1, 232) += value_63;
                        if (value_63 != value_62)
                            goto LABEL_154;
                    LABEL_170:
                        AT(uint64, arg_1, 232) = value_3;
                        return value_4;
                    }
                } else {
                    value_62 = value_3 - value_49;
                    if (value_3 != value_49) {
                        pointer_4 = (uint128 *)(arg_1 + 104);
                        value_63 = 0;
                        value_64 = value_3 - value_49;
                        value_92 = value_3 - value_49;
                        while (1) {
                            value_65 = AT(uint32, arg_1, 96);
                            if (!AT(uint32, arg_1, 96))
                                break;
                            value_66 = value_64 - value_65;
                            if (value_64 < value_65) {
                            LABEL_190:
                                value_63 += value_64;
                                AT(uint32, arg_1, 96) = value_65 - value_64;
                                goto LABEL_153;
                            }
                            value_63 += value_65;
                            value_64 -= value_65;
                            AT(uint32, arg_1, 96) = 0;
                        LABEL_120:
                            if (!value_66)
                                goto LABEL_153;
                        }
                        value_94 = value_63;
                        while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                            drflac_decode_flac_frame_3 = drflac__decode_flac_frame(arg_1);
                            if (!drflac_decode_flac_frame_3) {
                                value_62 = value_3 - value_49;
                                value_66 = value_64;
                                goto LABEL_120;
                            }
                            amount_1 = 0.0;
                            AT(uint128, arg_1, 200) = 0u;
                            AT(uint128, arg_1, 216) = 0u;
                            AT(uint128, arg_1, 168) = 0u;
                            AT(uint128, arg_1, 184) = 0u;
                            AT(uint128, arg_1, 136) = 0u;
                            AT(uint128, arg_1, 152) = 0u;
                            *pointer_4 = 0u;
                            AT(uint128, arg_1, 120) = 0u;
                            if (drflac_decode_flac_frame_3 != -100)
                                goto LABEL_152;
                        }
                        goto LABEL_151;
                    }
                }
                value_63 = 0;
                goto LABEL_153;
            }
            value_50 = AT(uint64, arg_1, 240);
            value_51 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
            value_52 = AT(uint64, arg_1, 344);
            if ((value_50 & 0xFFFFFFFF80000000LL) != 0) {
                if (!((uint32 (*)(int64, int64, uint64, double))value_51)(value_52, 0x7FFFFFFF, 0, amount_1))
                    goto LABEL_99;
                value_53 = value_50 - 0x7FFFFFFF;
                while (1) {
                    value_51 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
                    value_52 = AT(uint64, arg_1, 344);
                    if ((value_53 & 0xFFFFFFFF80000000LL) == 0)
                        break;
                    value_53 -= 0x7FFFFFFF;
                    if (!value_51(value_52, 0x7FFFFFFF, 1))
                        goto LABEL_99;
                }
                value_55 = (uint32)value_53;
                value_56 = 1;
            } else {
                value_55 = (uint32)value_50;
                value_56 = 0;
            }
            if (((uint32 (*)(int64, int64, int64, double))value_51)(value_52, value_55, value_56, amount_1)) {
                value_58 = arg_1 + 72;
                AT(uint64, arg_1, 368) = 0x4000000200LL;
                AT(uint64, arg_1, 4472) = 0;
                AT(uint64, arg_1, 4488) = 0;
                AT(uint32, arg_1, 4496) = 0;
                AT(uint128, arg_1, 352) = 0u;
                amount_1 = 0.0;
                AT(uint64, arg_1, 232) = 0;
                AT(uint128, arg_1, 72) = 0u;
                AT(uint128, arg_1, 88) = 0u;
                AT(uint128, arg_1, 104) = 0u;
                AT(uint128, arg_1, 120) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                goto LABEL_101;
            }
        LABEL_99:
            amount_1 = 0.0;
            AT(uint64, arg_1, 232) = 0;
            AT(uint128, arg_1, 200) = 0u;
            AT(uint128, arg_1, 216) = 0u;
            AT(uint128, arg_1, 168) = 0u;
            AT(uint128, arg_1, 184) = 0u;
            AT(uint128, arg_1, 136) = 0u;
            AT(uint128, arg_1, 152) = 0u;
            AT(uint128, arg_1, 104) = 0u;
            AT(uint128, arg_1, 120) = 0u;
            AT(uint128, arg_1, 72) = 0u;
            AT(uint128, arg_1, 88) = 0u;
            goto LABEL_154;
        }
    LABEL_80:
        amount_1 = 0.0;
        AT(uint64, arg_1, 232) = 0;
        AT(uint128, arg_1, 200) = 0u;
        AT(uint128, arg_1, 216) = 0u;
        AT(uint128, arg_1, 168) = 0u;
        AT(uint128, arg_1, 184) = 0u;
        AT(uint128, arg_1, 136) = 0u;
        AT(uint128, arg_1, 152) = 0u;
        AT(uint128, arg_1, 104) = 0u;
        AT(uint128, arg_1, 120) = 0u;
        AT(uint128, arg_1, 72) = 0u;
        AT(uint128, arg_1, 88) = 0u;
        goto LABEL_81;
    }
    drflac_decode_flac_frame_6 = drflac__decode_flac_frame(arg_1);
    if (!drflac_decode_flac_frame_6)
        continue_at(inside_119372);
    if (drflac_decode_flac_frame_6 != -100)
        goto LABEL_54;
LABEL_223:
    drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72);
    drflac__seek_by_decoding_frames();
    return result;
}
#endif

extern _UNKNOWN inside_119226;
extern _UNKNOWN inside_118fc2;
extern _UNKNOWN inside_1187ae;

// Decodes frames forward until the target sample is reached. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void drflac__seek_by_decoding_frames() {
    bool flac_frame_header;
    int64 value_1, value_2;
    uint64 value_3, value_4, value_5;
    int drflac_decode_flac_frame;
    uint64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    pointer_1 = 0;
    while (1) {
        if (flac_frame_header)
            goto LABEL_15;
        value_4 = *pointer_1;
        if (!*pointer_1)
            value_4 = AT(uint32, value_1, 80) * (uint64)AT(uint16, value_1, 54);
        if (value_3 >= *(uint64 *)(value_2 - 48) + (value_4 + AT(uint16, value_1, 88) == 0) + (uint64)AT(uint16, value_1, 88))
            continue_at(inside_119226);
        drflac_decode_flac_frame = drflac__decode_flac_frame(value_1);
        if (drflac_decode_flac_frame != -100)
            break;
        flac_frame_header = (uint32)drflac__read_next_flac_frame_header(value_1 + 320, AT(uint8, value_1, 53), pointer_1) == 0;
    }
    if (!drflac_decode_flac_frame) {
        value_5 = value_3 - *(uint64 *)(value_2 - 48);
        if (drflac__seek_forward_by_pcm_frames(value_1, value_5) == value_5)
            continue_at(inside_118fc2);
    }
LABEL_15:
    continue_at(inside_1187ae);
}

// Skips samples by consuming frames.
int64 drflac__seek_forward_by_pcm_frames(int64 arg_1, uint64 arg_2) {
    uint64 value_1, value_2;
    int64 result, value_3, value_4;
    int drflac_decode_flac_frame;
    uint128 *pointer_1;

    if (arg_2) {
        value_1 = arg_2;
        pointer_1 = (uint128 *)(arg_1 + 104);
        result = 0;
        while (2) {
            while (1) {
                value_2 = AT(uint32, arg_1, 96);
                if (!AT(uint32, arg_1, 96))
                    break;
                value_3 = value_1 - value_2;
                if (value_1 < value_2) {
                    result += value_1;
                    AT(uint32, arg_1, 96) = value_2 - value_1;
                    goto LABEL_16;
                }
                result += value_2;
                value_1 -= value_2;
                AT(uint32, arg_1, 96) = 0;
                if (!value_3)
                    goto LABEL_16;
            }
            value_4 = result;
            while (1) {
                if (!(uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                    result = value_4;
                    AT(uint128, arg_1, 200) = 0u;
                    AT(uint128, arg_1, 216) = 0u;
                    AT(uint128, arg_1, 168) = 0u;
                    AT(uint128, arg_1, 184) = 0u;
                    AT(uint128, arg_1, 136) = 0u;
                    AT(uint128, arg_1, 152) = 0u;
                    *pointer_1 = 0u;
                    AT(uint128, arg_1, 120) = 0u;
                    goto LABEL_16;
                }
                drflac_decode_flac_frame = drflac__decode_flac_frame(arg_1);
                if (!drflac_decode_flac_frame)
                    break;
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                *pointer_1 = 0u;
                AT(uint128, arg_1, 120) = 0u;
                if (drflac_decode_flac_frame != -100) {
                    result = value_4;
                    goto LABEL_16;
                }
            }
            result = value_4;
            if (value_1)
                continue;
            break;
        }
    } else {
        result = 0;
    }
LABEL_16:
    AT(uint64, arg_1, 232) += result;
    return result;
}

// Returns a FLAC to its first frame.
int64 drflac__seek_to_first_pcm_frame(int64 arg_1) {
    int64 value_1, value_3, result, value_4, value_5, value_6;
    int64 (*value_2)(int64, int64, int64);

    value_1 = AT(uint64, arg_1, 240);
    value_2 = *(int64(**)(int64, int64, int64))(arg_1 + 328);
    value_3 = AT(uint64, arg_1, 344);
    if ((value_1 & 0xFFFFFFFF80000000LL) != 0) {
        result = value_2(value_3, 0x7FFFFFFF, 0);
        if (!(uint32)result)
            goto LABEL_11;
        value_4 = value_1 - 0x7FFFFFFF;
        while (1) {
            value_2 = *(int64(**)(int64, int64, int64))(arg_1 + 328);
            value_3 = AT(uint64, arg_1, 344);
            if ((value_4 & 0xFFFFFFFF80000000LL) == 0)
                break;
            result = value_2(value_3, 0x7FFFFFFF, 1);
            value_4 -= 0x7FFFFFFF;
            if (!(uint32)result)
                goto LABEL_11;
        }
        value_5 = (uint32)value_4;
        value_6 = 1;
    } else {
        value_5 = (uint32)value_1;
        value_6 = 0;
    }
    result = value_2(value_3, value_5, value_6);
    if ((uint32)result) {
        result = 0x4000000200LL;
        AT(uint64, arg_1, 368) = 0x4000000200LL;
        AT(uint64, arg_1, 4472) = 0;
        AT(uint64, arg_1, 4488) = 0;
        AT(uint32, arg_1, 4496) = 0;
        AT(uint128, arg_1, 352) = 0u;
    }
LABEL_11:
    AT(uint64, arg_1, 232) = 0;
    AT(uint128, arg_1, 200) = 0u;
    AT(uint128, arg_1, 216) = 0u;
    AT(uint128, arg_1, 168) = 0u;
    AT(uint128, arg_1, 184) = 0u;
    AT(uint128, arg_1, 136) = 0u;
    AT(uint128, arg_1, 152) = 0u;
    AT(uint128, arg_1, 104) = 0u;
    AT(uint128, arg_1, 120) = 0u;
    AT(uint128, arg_1, 72) = 0u;
    AT(uint128, arg_1, 88) = 0u;
    return result;
}

// Seeks by binary search over the file.
int64 drflac__seek_to_pcm_frame__binary_search(int64 arg_1, uint64 arg_2, uint64 arg_3, uint64 arg_4) {
    uint64 value_1, value_2, value_5, value_6, value_7, value_8, value_9, value_10, value_12, value_13, value_16, value_17, value_18,
        value_19;
    uint64 value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_28, value_29, value_30, value_38, value_39, value_40,
        value_41;
    int value_3, drflac_decode_flac_frame, frame_to_byte, drflac_decode_flac_frame_2, drflac_decode_flac_frame_3,
        drflac_decode_flac_frame_4, drflac_decode_flac_frame_5, value_31;
    int64 value_4, result, value_11, value_14, value_15, value_27, value_32, value_34, value_35, value_36, value_37;
    float amount_1;
    double amount_2;
    uint128 *pointer_1;
    uint128 *pointer_2;
    uint32 (*value_33)(int64, int64, int64);

    value_1 = AT(uint64, arg_1, 56);
    value_39 = -1;
    value_2 = arg_2;
    value_3 = AT(uint16, arg_1, 54);
    value_4 = 4096;
    if (value_3)
        value_4 = (uint32)(2 * value_3);
    result = 0;
    value_5 = arg_4 - arg_3;
    if (arg_4 < arg_3)
        return result;
    value_6 = arg_2 - AT(uint64, arg_1, 232);
    if (value_2 < AT(uint64, arg_1, 232))
        return result;
    if (value_5 < 2) {
    LABEL_6:
        if (!(uint32)drflac__seek_to_approximate_flac_frame_to_byte((void *)arg_1, arg_3, arg_3, arg_4, &value_39))
            goto LABEL_108;
        value_8 = AT(uint64, arg_1, 232);
        if (value_2 < value_8)
            goto LABEL_108;
        value_9 = value_2 - value_8;
        value_41 = value_9;
        if (value_9) {
            value_10 = value_9;
            pointer_1 = (uint128 *)(arg_1 + 104);
            value_11 = 0;
            value_12 = value_10;
            while (2) {
                while (1) {
                    value_13 = AT(uint32, arg_1, 96);
                    if (!AT(uint32, arg_1, 96))
                        break;
                    value_7 = value_12 - value_13;
                    if (value_12 < value_13) {
                        value_31 = value_13 - value_12;
                        value_11 += value_12;
                        goto LABEL_106;
                    }
                    value_11 += value_13;
                    value_12 -= value_13;
                    AT(uint32, arg_1, 96) = 0;
                    if (!value_7)
                        goto LABEL_107;
                }
                value_40 = value_12;
                while (1) {
                    if (!(uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                        AT(uint128, arg_1, 200) = 0u;
                        AT(uint128, arg_1, 216) = 0u;
                        AT(uint128, arg_1, 168) = 0u;
                        AT(uint128, arg_1, 184) = 0u;
                        AT(uint128, arg_1, 136) = 0u;
                        AT(uint128, arg_1, 152) = 0u;
                        *pointer_1 = 0u;
                        AT(uint128, arg_1, 120) = 0u;
                        goto LABEL_107;
                    }
                    drflac_decode_flac_frame = drflac__decode_flac_frame(arg_1);
                    if (!drflac_decode_flac_frame)
                        break;
                    AT(uint128, arg_1, 200) = 0u;
                    AT(uint128, arg_1, 216) = 0u;
                    AT(uint128, arg_1, 168) = 0u;
                    AT(uint128, arg_1, 184) = 0u;
                    AT(uint128, arg_1, 136) = 0u;
                    AT(uint128, arg_1, 152) = 0u;
                    *pointer_1 = 0u;
                    AT(uint128, arg_1, 120) = 0u;
                    if (drflac_decode_flac_frame != -100)
                        goto LABEL_107;
                }
                value_12 = value_40;
                value_7 = value_40;
                if (value_40)
                    continue;
                break;
            }
        LABEL_107:
            AT(uint64, arg_1, 232) += value_11;
            result = 1;
            if (value_11 != value_41)
                goto LABEL_108;
            return result;
        }
    LABEL_102:
        value_11 = 0;
        goto LABEL_107;
    }
    value_38 = value_4;
    value_14 = AT(uint8, arg_1, 52);
    value_15 = AT(uint8, arg_1, 53);
    value_40 = arg_3;
    value_16 = arg_4;
    amount_1 = (float)((float)(int64)(value_14 * value_15 * value_6) * 0.125) * 0.60000002;
    value_17 = (int64)amount_1 | ((int64)amount_1 >> 63) & (int64)(float)(amount_1 - 9.223372e18);
    value_18 = arg_3 + value_17;
    if (value_5 < value_17)
        value_18 = arg_4;
    if (!(uint32)drflac__seek_to_approximate_flac_frame_to_byte((void *)arg_1, value_18, arg_3, arg_4, &value_39))
        goto LABEL_108;
    value_19 = value_40;
    value_7 = value_16;
    value_41 = value_2;
    while (1) {
        value_20 = AT(uint64, arg_1, 72);
        if (!value_20)
            value_20 = AT(uint32, arg_1, 80) * (uint64)AT(uint16, arg_1, 54);
        if (value_1 == value_20) {
            if (!(uint32)drflac__seek_to_approximate_flac_frame_to_byte((void *)arg_1, value_40, value_40, value_7, &value_39))
                goto LABEL_108;
            value_28 = value_2 - AT(uint64, arg_1, 232);
            value_41 = value_28;
            if (!value_28)
                goto LABEL_102;
            pointer_2 = (uint128 *)(arg_1 + 104);
            value_11 = 0;
            while (1) {
                value_29 = AT(uint32, arg_1, 96);
                if (!AT(uint32, arg_1, 96))
                    break;
                value_7 = value_28 - value_29;
                if (value_28 < value_29) {
                LABEL_105:
                    value_31 = value_29 - value_28;
                    value_11 += value_28;
                LABEL_106:
                    AT(uint32, arg_1, 96) = value_31;
                    goto LABEL_107;
                }
                value_11 += value_29;
                value_28 -= value_29;
                AT(uint32, arg_1, 96) = 0;
            LABEL_59:
                if (!value_7)
                    goto LABEL_107;
            }
            while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                drflac_decode_flac_frame_2 = drflac__decode_flac_frame(arg_1);
                if (!drflac_decode_flac_frame_2) {
                    value_7 = value_28;
                    goto LABEL_59;
                }
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                *pointer_2 = 0u;
                AT(uint128, arg_1, 120) = 0u;
                if (drflac_decode_flac_frame_2 != -100)
                    goto LABEL_107;
            }
        LABEL_103:
            pointer_2[6] = 0u;
            pointer_2[7] = 0u;
            pointer_2[4] = 0u;
            pointer_2[5] = 0u;
            pointer_2[2] = 0u;
            pointer_2[3] = 0u;
            *pointer_2 = 0u;
            pointer_2[1] = 0u;
            goto LABEL_107;
        }
        if (value_2 >= value_20 && (value_20 + AT(uint16, arg_1, 88) == 0) + value_20 + AT(uint16, arg_1, 88) - 1 >= value_2) {
            value_28 = value_2 - AT(uint64, arg_1, 232);
            value_41 = value_28;
            if (!value_28)
                goto LABEL_102;
            pointer_2 = (uint128 *)(arg_1 + 104);
            value_11 = 0;
            while (1) {
                value_29 = AT(uint32, arg_1, 96);
                if (!AT(uint32, arg_1, 96))
                    break;
                value_7 = value_28 - value_29;
                if (value_28 < value_29)
                    goto LABEL_105;
                value_11 += value_29;
                value_28 -= value_29;
                AT(uint32, arg_1, 96) = 0;
            LABEL_70:
                if (!value_7)
                    goto LABEL_107;
            }
            while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                drflac_decode_flac_frame_3 = drflac__decode_flac_frame(arg_1);
                if (!drflac_decode_flac_frame_3) {
                    value_7 = value_28;
                    goto LABEL_70;
                }
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                *pointer_2 = 0u;
                AT(uint128, arg_1, 120) = 0u;
                if (drflac_decode_flac_frame_3 != -100)
                    goto LABEL_107;
            }
            goto LABEL_103;
        }
        value_21 = value_2 - value_20;
        if (value_2 >= value_20) {
            if (value_21 < value_38) {
                value_28 = value_2 - AT(uint64, arg_1, 232);
                value_41 = value_28;
                if (!value_28)
                    goto LABEL_102;
                pointer_2 = (uint128 *)(arg_1 + 104);
                value_11 = 0;
                while (1) {
                    value_29 = AT(uint32, arg_1, 96);
                    if (!AT(uint32, arg_1, 96))
                        break;
                    value_7 = value_28 - value_29;
                    if (value_28 < value_29)
                        goto LABEL_105;
                    value_11 += value_29;
                    value_28 -= value_29;
                    AT(uint32, arg_1, 96) = 0;
                LABEL_96:
                    if (!value_7)
                        goto LABEL_107;
                }
                while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                    drflac_decode_flac_frame_5 = drflac__decode_flac_frame(arg_1);
                    if (!drflac_decode_flac_frame_5) {
                        value_7 = value_28;
                        goto LABEL_96;
                    }
                    AT(uint128, arg_1, 200) = 0u;
                    AT(uint128, arg_1, 216) = 0u;
                    AT(uint128, arg_1, 168) = 0u;
                    AT(uint128, arg_1, 184) = 0u;
                    AT(uint128, arg_1, 136) = 0u;
                    AT(uint128, arg_1, 152) = 0u;
                    *pointer_2 = 0u;
                    AT(uint128, arg_1, 120) = 0u;
                    if (drflac_decode_flac_frame_5 != -100)
                        goto LABEL_107;
                }
                goto LABEL_103;
            }
            value_23 = value_39;
            value_22 = value_39;
            if (value_7 > value_39)
                value_22 = value_7;
            if (value_20) {
                value_25 = AT(uint8, arg_1, 52) * (uint64)AT(uint8, arg_1, 53);
                amount_2 = (double)(int64)(value_21 * value_25) * 0.125 *
                           ((double)(int64)(value_39 - AT(uint64, arg_1, 240)) / ((double)(int64)(value_20 * value_25) * 0.125));
                value_24 = value_39 + ((int64)amount_2 | ((int64)amount_2 >> 63) & (int64)(amount_2 - 9.223372036854776e18));
                if (value_24 >= value_22)
                    value_24 = value_22;
            } else {
                value_24 = value_39 + ((value_22 - value_39) >> 1);
            }
            value_26 = value_40;
            if (value_40 <= value_39)
                value_26 = value_39;
            value_40 = value_26;
        } else {
            value_22 = value_39;
            value_23 = value_39;
            if (value_19 < value_39)
                value_23 = value_19;
            value_24 = value_23 + ((value_39 - value_23) >> 1);
            if (value_24 <= value_23)
                value_24 = value_23;
        }
        if (!(value_23 ^ value_19 | value_7 ^ value_22))
            break;
        if (value_22 - value_23 < 2) {
            arg_4 = value_22;
            value_2 = value_41;
            arg_3 = value_40;
            goto LABEL_6;
        }
        value_27 = value_24;
        if (value_24 >= value_22)
            value_27 = value_23 + ((value_22 - value_23) >> 1);
        if (value_24 <= value_23)
            value_27 = value_23 + ((value_22 - value_23) >> 1);
        frame_to_byte = drflac__seek_to_approximate_flac_frame_to_byte((void *)arg_1, value_27, value_23, value_22, &value_39);
        value_7 = value_22;
        value_2 = value_41;
        value_1 = value_20;
        value_19 = value_23;
        if (!frame_to_byte)
            goto LABEL_108;
    }
    if ((uint32)drflac__seek_to_approximate_flac_frame_to_byte((void *)arg_1, value_40, value_40, value_7, &value_39)) {
        value_30 = AT(uint64, arg_1, 232);
        if (value_41 >= value_30) {
            value_28 = value_41 - value_30;
            value_41 = value_28;
            if (!value_28)
                goto LABEL_102;
            pointer_2 = (uint128 *)(arg_1 + 104);
            value_11 = 0;
            while (1) {
                value_29 = AT(uint32, arg_1, 96);
                if (!AT(uint32, arg_1, 96))
                    break;
                value_7 = value_28 - value_29;
                if (value_28 < value_29)
                    goto LABEL_105;
                value_11 += value_29;
                value_28 -= value_29;
                AT(uint32, arg_1, 96) = 0;
            LABEL_83:
                if (!value_7)
                    goto LABEL_107;
            }
            while ((uint32)drflac__read_next_flac_frame_header(arg_1 + 320, AT(uint8, arg_1, 53), arg_1 + 72)) {
                drflac_decode_flac_frame_4 = drflac__decode_flac_frame(arg_1);
                if (!drflac_decode_flac_frame_4) {
                    value_7 = value_28;
                    goto LABEL_83;
                }
                AT(uint128, arg_1, 200) = 0u;
                AT(uint128, arg_1, 216) = 0u;
                AT(uint128, arg_1, 168) = 0u;
                AT(uint128, arg_1, 184) = 0u;
                AT(uint128, arg_1, 136) = 0u;
                AT(uint128, arg_1, 152) = 0u;
                *pointer_2 = 0u;
                AT(uint128, arg_1, 120) = 0u;
                if (drflac_decode_flac_frame_4 != -100)
                    goto LABEL_107;
            }
            goto LABEL_103;
        }
    }
LABEL_108:
    value_32 = AT(uint64, arg_1, 240);
    value_33 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
    value_34 = AT(uint64, arg_1, 344);
    if ((value_32 & 0xFFFFFFFF80000000LL) == 0) {
        value_36 = (uint32)value_32;
        value_37 = 0;
        goto LABEL_116;
    }
    if (((uint32 (*)(int64, int64, uint64, uint64))value_33)(value_34, 0x7FFFFFFF, 0, value_7)) {
        value_35 = value_32 - 0x7FFFFFFF;
        while (1) {
            value_33 = *(uint32(**)(int64, int64, int64))(arg_1 + 328);
            value_34 = AT(uint64, arg_1, 344);
            if ((value_35 & 0xFFFFFFFF80000000LL) == 0)
                break;
            value_35 -= 0x7FFFFFFF;
            if (!value_33(value_34, 0x7FFFFFFF, 1))
                goto LABEL_118;
        }
        value_36 = (uint32)value_35;
        value_37 = 1;
    LABEL_116:
        if (((uint32 (*)(int64, int64, int64, uint64))value_33)(value_34, value_36, value_37, value_7)) {
            AT(uint64, arg_1, 368) = 0x4000000200LL;
            AT(uint64, arg_1, 4472) = 0;
            AT(uint64, arg_1, 4488) = 0;
            AT(uint32, arg_1, 4496) = 0;
            AT(uint128, arg_1, 352) = 0u;
        }
    }
LABEL_118:
    result = 0;
    AT(uint64, arg_1, 232) = 0;
    AT(uint128, arg_1, 200) = 0u;
    AT(uint128, arg_1, 216) = 0u;
    AT(uint128, arg_1, 168) = 0u;
    AT(uint128, arg_1, 184) = 0u;
    AT(uint128, arg_1, 136) = 0u;
    AT(uint128, arg_1, 152) = 0u;
    AT(uint128, arg_1, 104) = 0u;
    AT(uint128, arg_1, 120) = 0u;
    AT(uint128, arg_1, 72) = 0u;
    AT(uint128, arg_1, 88) = 0u;
    return result;
}

// Finds a frame near a byte position.
int64 drflac__seek_to_approximate_flac_frame_to_byte(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1, value_6, value_13;
    int64 value_2, value_4, value_5, result, value_7, value_9, value_10, value_11, value_12;
    int drflac_decode_flac_frame;
    char *text_1;
    uint32 (*value_3)(int64, int64, int64);
    uint32 (*value_8)(int64, int64, int64);
    uint128 *pointer_2;

    if (arg_1 < (uint64)arg_2)
        assert_fail("drflac__seek_to_approximate_flac_frame_to_byte", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 6139,
                    "targetByte >= rangeLo");
    value_1 = arg_3;
    if (arg_1 > (uint64)arg_3)
        assert_fail("drflac__seek_to_approximate_flac_frame_to_byte", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 6140,
                    "targetByte <= rangeHi");
    text_1 = (char *)pointer_1 + 72;
    pointer_2 = (char *)pointer_1 + 352;
    *(uint64 *)arg_4 = *((uint64 *)pointer_1 + 30);
    while (1) {
        value_2 = *((uint64 *)pointer_1 + 43);
        value_13 = value_1;
        value_1 = arg_1;
        value_3 = (uint32 (*)(int64, int64, int64)) * ((uint64 *)pointer_1 + 41);
        if ((uint64)arg_1 >> 31) {
            if (!value_3(value_2, 0x7FFFFFFF, 0))
                goto LABEL_5;
            value_4 = arg_1 - 0x7FFFFFFF;
            while (1) {
                value_3 = (uint32 (*)(int64, int64, int64)) * ((uint64 *)pointer_1 + 41);
                value_2 = *((uint64 *)pointer_1 + 43);
                if ((value_4 & 0xFFFFFFFF80000000LL) == 0)
                    break;
                value_4 -= 0x7FFFFFFF;
                if (!value_3(value_2, 0x7FFFFFFF, 1))
                    goto LABEL_4;
            }
            arg_1 = (uint32)value_4;
            value_5 = 1;
        } else {
            arg_1 = (uint32)arg_1;
            value_5 = 0;
        }
        if (value_3(value_2, arg_1, value_5)) {
            *((uint64 *)pointer_1 + 46) = 0x4000000200LL;
            *((uint64 *)pointer_1 + 559) = 0;
            *((uint64 *)pointer_1 + 561) = 0;
            *((uint32 *)pointer_1 + 1124) = 0;
            *((uint128 *)pointer_1 + 22) = 0u;
            *((uint128 *)text_1 + 8) = 0u;
            *((uint128 *)text_1 + 9) = 0u;
            *((uint128 *)text_1 + 6) = 0u;
            *((uint128 *)text_1 + 7) = 0u;
            *((uint128 *)text_1 + 4) = 0u;
            *((uint128 *)text_1 + 5) = 0u;
            *((uint128 *)text_1 + 2) = 0u;
            *((uint128 *)text_1 + 3) = 0u;
            *(uint128 *)text_1 = 0u;
            *((uint128 *)text_1 + 1) = 0u;
            do {
                if (!(uint32)drflac__read_next_flac_frame_header((int64)pointer_1 + 320, *((uint8 *)pointer_1 + 53), text_1))
                    break;
                drflac_decode_flac_frame = drflac__decode_flac_frame(pointer_1);
                if (!drflac_decode_flac_frame) {
                    value_6 = *((uint64 *)pointer_1 + 9);
                    if (!value_6)
                        value_6 = *((uint32 *)pointer_1 + 20) * (uint64) * ((uint16 *)pointer_1 + 27);
                    *((uint64 *)pointer_1 + 29) = value_6;
                    if (value_1 > value_13)
                        assert_fail("drflac__seek_to_approximate_flac_frame_to_byte", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h",
                                    6202, "targetByte <= rangeHi");
                    *(uint64 *)arg_4 = value_1;
                    return 1;
                }
            } while (drflac_decode_flac_frame != -53);
            if (value_1 > arg_2)
                goto LABEL_6;
            return 0;
        }
    LABEL_4:
        if (!value_1)
            break;
    LABEL_5:
        if (value_1 <= arg_2)
            return 0;
    LABEL_6:
        arg_1 = arg_2 + ((value_1 - arg_2) >> 1);
    }
    value_7 = *((uint64 *)pointer_1 + 30);
    value_8 = (uint32 (*)(int64, int64, int64)) * ((uint64 *)pointer_1 + 41);
    value_9 = *((uint64 *)pointer_1 + 43);
    if ((value_7 & 0xFFFFFFFF80000000LL) == 0) {
        value_11 = (uint32)value_7;
        value_12 = 0;
        goto LABEL_34;
    }
    if (value_8(value_9, 0x7FFFFFFF, 0)) {
        value_10 = value_7 - 0x7FFFFFFF;
        while (1) {
            value_8 = (uint32 (*)(int64, int64, int64)) * ((uint64 *)pointer_1 + 41);
            value_9 = *((uint64 *)pointer_1 + 43);
            if ((value_10 & 0xFFFFFFFF80000000LL) == 0)
                break;
            value_10 -= 0x7FFFFFFF;
            if (!value_8(value_9, 0x7FFFFFFF, 1))
                goto LABEL_36;
        }
        value_11 = (uint32)value_10;
        value_12 = 1;
    LABEL_34:
        if (value_8(value_9, value_11, value_12)) {
            *((uint64 *)pointer_1 + 46) = 0x4000000200LL;
            *((uint64 *)pointer_1 + 559) = 0;
            *((uint64 *)pointer_1 + 561) = 0;
            *((uint32 *)pointer_1 + 1124) = 0;
            *pointer_2 = 0u;
        }
    }
LABEL_36:
    *((uint64 *)text_1 + 20) = 0;
    result = 0;
    *((uint128 *)text_1 + 8) = 0u;
    *((uint128 *)text_1 + 9) = 0u;
    *((uint128 *)text_1 + 6) = 0u;
    *((uint128 *)text_1 + 7) = 0u;
    *((uint128 *)text_1 + 4) = 0u;
    *((uint128 *)text_1 + 5) = 0u;
    *((uint128 *)text_1 + 2) = 0u;
    *((uint128 *)text_1 + 3) = 0u;
    *(uint128 *)text_1 = 0u;
    *((uint128 *)text_1 + 1) = 0u;
    return result;
}

// Skips over one frame without decoding samples.
int64 drflac__seek_to_next_flac_frame(int64 arg_1) {
    int64 value_1, value_2, value_4, value_5, value_6, value_14, result, value_28;
    uint32 value_3, value_9, value_10, value_12, value_15, value_26;
    int value_7, drflac_seek_bits;
    char value_8, value_16;
    bool value_11;
    uint64 value_13, value_18, value_27;
    uint16 value_17;
    int16 value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_29;
    void *pointer_1;
    void *pointer_2;
    void *pointer_3;
    uint8 buffer_1[41];

    AT(uint32, arg_1, 96) = 0;
    value_1 = AT(char, arg_1, 90);
    if (value_1 >= 11)
        assert_fail("drflac__get_channel_count_from_channel_assignment", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5770,
                    "channelAssignment <= 10");
    value_2 = arg_1;
    pointer_1 = (void *)(arg_1 + 320);
    value_3 = -1;
    value_4 = value_2 + 104;
    value_28 = value_2;
    value_5 = 0;
    value_6 = 16 * (uint32)(uint8)((data_3483a9a[value_1] == 0) + data_3483a9a[value_1]);
    while (2) {
        if (!(uint32)drflac__read_subframe_header(pointer_1, value_4 + value_5))
            goto LABEL_28;
        value_7 = AT(uint8, value_2, 91);
        value_8 = AT(uint8, value_2, 90);
        if (value_8 == 8) {
            if (value_5 != 16) {
            LABEL_6:
                value_9 = (value_8 == 9 && value_5 == 0) + value_7;
                goto LABEL_9;
            }
        } else if (value_8 != 10 || value_5 != 16) {
            goto LABEL_6;
        }
        value_9 = value_7 + 1;
    LABEL_9:
        value_10 = *(uint8 *)(value_4 + value_5 + 1);
        pointer_2 = (void *)(value_2 + 320);
        value_11 = value_9 <= value_10;
        value_12 = value_9 - value_10;
        if (value_11)
            goto LABEL_28;
        *(uint64 *)(value_4 + value_5 + 8) = 0;
        switch (AT(uint8, value_4, value_5)) {
        case 0:
            drflac_seek_bits = drflac__seek_bits(pointer_2, value_12);
            goto LABEL_20;
        case 1:
            drflac_seek_bits = drflac__seek_bits(pointer_2, AT(uint16, value_2, 88) * value_12);
            goto LABEL_20;
        case 8:
            pointer_3 = (void *)(value_2 + 320);
            value_13 = *(uint8 *)(value_4 + value_5 + 2) * value_12;
            goto LABEL_18;
        case 0x20:
            pointer_3 = (void *)(value_2 + 320);
            if (!(uint32)drflac__seek_bits(pointer_2, *(uint8 *)(value_4 + value_5 + 2) * value_12) ||
                !(uint32)drflac__read_uint8(pointer_2, 4, buffer_1) || buffer_1[0] == 15) {
                goto LABEL_27;
            }
            pointer_2 = pointer_3;
            value_13 = *(uint8 *)(value_4 + value_5 + 2) * (uint64)(uint8)(buffer_1[0] + 1) + 5;
        LABEL_18:
            if (!(uint32)drflac__seek_bits(pointer_2, value_13)) {
            LABEL_27:
                value_2 = value_28;
                goto LABEL_28;
            }
            value_14 = (int64)pointer_3;
            value_2 = value_28;
            drflac_seek_bits = drflac__read_and_seek_residual(value_14, AT(uint16, value_28, 88), *(uint8 *)(value_28 + value_5 + 106));
        LABEL_20:
            if (!drflac_seek_bits)
                goto LABEL_28;
            value_5 += 16;
            pointer_1 = (void *)(value_2 + 320);
            if (value_6 != value_5)
                continue;
            if (!(uint32)drflac__seek_bits(pointer_1, -AT(uint32, value_2, 372) & 7))
                goto LABEL_28;
            value_15 = AT(uint32, value_2, 372);
            value_16 = 64 - value_15;
            if (((64 - (uint8)value_15) & 7) != 0)
                assert_fail("drflac__flush_crc16", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2214,
                            "(((sizeof((bs)->cache)*8) - (bs)->consumedBits) & 7) == 0");
            if (value_15 == 64) {
                value_17 = AT(uint16, value_2, 4480);
                value_18 = AT(uint64, value_2, 4488);
                switch (AT(uint32, value_2, 4496)) {
                case 0:
                    value_19 = flac_data_3483ab0[HIGH8(value_18) ^ HIGH8(value_17)];
                    value_20 = flac_data_3483ab0[(uint8)(HIGH8(value_19) ^ value_17 ^ BYTE6(value_18))];
                    value_21 = flac_data_3483ab0[(uint8)(HIGH8(value_20) ^ value_19 ^ BYTE5(value_18))];
                    value_22 = flac_data_3483ab0[(uint8)(HIGH8(value_21) ^ value_20 ^ BYTE4(value_18))];
                    value_23 = flac_data_3483ab0[BYTE3(value_18) ^ (uint8)(HIGH8(value_22) ^ value_21)];
                    value_24 = flac_data_3483ab0[(uint8)(BYTE2(value_18) ^ HIGH8(value_23) ^ value_22)];
                    value_25 = flac_data_3483ab0[(uint8)(HIGH8(value_24) ^ BYTE1(value_18) ^ value_23)];
                    value_17 = flac_data_3483ab0[(uint8)(value_18 ^ ((uint16)(value_25 ^ (value_24 << 8)) >> 8))] ^ (value_25 << 8);
                    AT(uint16, value_2, 4480) = value_17;
                    goto LABEL_48;
                case 1:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE6(value_18))] ^ (value_17 << 8);
                    goto LABEL_41;
                case 2:
                LABEL_41:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE5(value_18))] ^ (value_17 << 8);
                    goto LABEL_42;
                case 3:
                LABEL_42:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE4(value_18))] ^ (value_17 << 8);
                    goto LABEL_43;
                case 4:
                LABEL_43:
                    value_17 = flac_data_3483ab0[BYTE3(value_18) ^ HIGH8(value_17)] ^ (value_17 << 8);
                    goto LABEL_44;
                case 5:
                LABEL_44:
                    value_17 = flac_data_3483ab0[(uint8)(BYTE2(value_18) ^ HIGH8(value_17))] ^ (value_17 << 8);
                    goto LABEL_45;
                case 6:
                LABEL_45:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE1(value_18))] ^ (value_17 << 8);
                    goto LABEL_46;
                case 7:
                LABEL_46:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ value_18)] ^ (value_17 << 8);
                    break;
                default:
                    break;
                }
                AT(uint16, value_2, 4480) = value_17;
                AT(uint32, value_2, 4496) = 0;
            } else {
                value_17 = AT(uint16, value_2, 4480);
                value_26 = value_15 >> 3;
                value_27 = AT(uint64, value_2, 4488) >> value_16;
                switch (value_26 + ~AT(uint32, value_2, 4496)) {
                case 0u:
                    goto LABEL_38;
                case 1u:
                    goto LABEL_37;
                case 2u:
                    goto LABEL_36;
                case 3u:
                    goto LABEL_35;
                case 4u:
                    goto LABEL_34;
                case 5u:
                    goto LABEL_33;
                case 6u:
                    goto LABEL_32;
                case 7u:
                    value_17 = flac_data_3483ab0[HIGH8(value_27) ^ HIGH8(value_17)] ^ (value_17 << 8);
                LABEL_32:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE6(value_27))] ^ (value_17 << 8);
                LABEL_33:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE5(value_27))] ^ (value_17 << 8);
                LABEL_34:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE4(value_27))] ^ (value_17 << 8);
                LABEL_35:
                    value_17 = flac_data_3483ab0[BYTE3(value_27) ^ HIGH8(value_17)] ^ (value_17 << 8);
                LABEL_36:
                    value_17 = flac_data_3483ab0[(uint8)(BYTE2(value_27) ^ HIGH8(value_17))] ^ (value_17 << 8);
                LABEL_37:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ BYTE1(value_27))] ^ (value_17 << 8);
                LABEL_38:
                    value_17 = flac_data_3483ab0[(uint8)(HIGH8(value_17) ^ value_27)] ^ (value_17 << 8);
                    break;
                default:
                    break;
                }
                AT(uint16, value_2, 4480) = value_17;
                AT(uint32, value_2, 4496) = value_26;
            }
        LABEL_48:
            if (!(uint32)drflac__read_uint16((void *)(value_2 + 320), 16, &value_29)) {
                value_3 = -53;
                goto LABEL_28;
            }
            value_3 = -100;
            result = 0;
            if (value_17 != value_29) {
            LABEL_28:
                result = value_3;
                AT(uint128, value_2, 200) = 0u;
                AT(uint128, value_2, 216) = 0u;
                AT(uint128, value_2, 168) = 0u;
                AT(uint128, value_2, 184) = 0u;
                AT(uint128, value_2, 136) = 0u;
                AT(uint128, value_2, 152) = 0u;
                AT(uint128, value_2, 104) = 0u;
                AT(uint128, value_2, 120) = 0u;
            }
            return result;
        default:
            goto LABEL_28;
        }
    }
}

// Skips a subframe's residual.
int64 drflac__read_and_seek_residual(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int byte_result, value_2, value_4, value_5, value_8, value_9, value_10, value_12, value_14, value_15, value_17, value_43, value_44,
        value_46;
    int value_48, value_49, value_51, value_57, value_58, value_62;
    uint32 value_1, i, value_7, value_19, value_20, value_21, value_59, value_60, value_61;
    uint8 value_3, value_63, value_65, value_66;
    uint64 value_6, value_11, value_13, value_16, value_18, value_22, value_24, value_32, value_34, value_42, value_45, value_47, value_50,
        value_52;
    uint64 value_55, value_56;
    uint16 value_23, value_33;
    int16 value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_35, value_36, value_37, value_38, value_39, value_40,
        value_41;
    int64 value_53;
    char value_54, value_64;
    uint8 buffer_1[41];

    if (!arg_2)
        assert_fail("drflac__read_and_seek_residual", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 5101, "blockSize != 0");
    byte_result = drflac__read_uint8((void *)arg_1, 2, &value_63);
    value_1 = 0;
    if (byte_result != 0 && value_63 < 2u) {
        value_65 = value_63;
        if ((uint32)drflac__read_uint8((void *)arg_1, 4, &value_64)) {
            value_2 = 1 << value_64;
            if ((arg_2 & ((1 << value_64) + 0xFFFF)) == 0) {
                value_61 = arg_2 >> value_64;
                value_60 = (arg_2 >> value_64) - arg_3;
                if (arg_2 >> value_64 >= arg_3) {
                    for (i = arg_2 >> value_64;; value_60 = i) {
                        value_57 = value_2;
                        buffer_1[0] = 0;
                        if ((value_65 & 1) != 0) {
                            if (!(uint32)drflac__read_uint8((void *)arg_1, 5, buffer_1))
                                return 0;
                            value_3 = buffer_1[0];
                            if (buffer_1[0] == 31)
                                goto LABEL_16;
                        } else {
                            if (!(uint32)drflac__read_uint8((void *)arg_1, 4, buffer_1))
                                return 0;
                            value_3 = buffer_1[0];
                            if (buffer_1[0] == 15) {
                            LABEL_16:
                                value_66 = 0;
                                if (!(uint32)drflac__read_uint8((void *)arg_1, 5, &value_66) ||
                                    !(uint32)drflac__seek_bits(arg_1, value_66 * value_60))
                                    return 0;
                                goto LABEL_18;
                            }
                        }
                        if (value_3 == 0xFF)
                            goto LABEL_16;
                        if (value_60) {
                            value_4 = 0;
                            value_58 = value_3 + 1;
                            value_5 = 63 - value_3;
                            value_6 = AT(uint64, arg_1, 4152);
                            value_59 = value_5;
                            value_7 = AT(uint32, arg_1, 52);
                            while (1) {
                                value_62 = value_4;
                                if (!value_6)
                                    break;
                                if (value_6 >> 60) {
                                    value_9 = flac_data_3483cb0[value_6 >> 60];
                                } else {
                                    value_10 = 0;
                                    value_11 = value_6 << 32;
                                    if (HIGH32(value_6))
                                        value_11 = value_6;
                                    LOW8(value_10) = HIGH32(value_6) == 0;
                                    value_12 = 32 * value_10;
                                    value_13 = value_11 << 16;
                                    value_14 = value_12 + 16;
                                    if (value_11 >= 0x1000000000000LL) {
                                        value_13 = value_11;
                                        value_14 = value_12;
                                    }
                                    value_15 = value_14 + 8;
                                    value_16 = value_13 << 8;
                                    if (value_13 >= 0x100000000000000LL) {
                                        value_16 = value_13;
                                        value_15 = value_14;
                                    }
                                    value_17 = value_15 + 4;
                                    value_18 = 16 * value_16;
                                    if (value_16 >= 0x1000000000000000LL) {
                                        value_18 = value_16;
                                        value_17 = value_15;
                                    }
                                    value_9 = flac_data_3483cb0[value_18 >> 60] + value_17;
                                }
                                value_19 = value_9 - 1;
                                if (value_19 > 0x3F)
                                    break;
                            LABEL_35:
                                value_20 = value_19 + value_7;
                                value_21 = value_20 - value_59;
                                if (value_20 <= value_59) {
                                    value_6 = value_6 << value_19 << value_58;
                                    value_7 = value_58 + value_20;
                                    value_8 = value_62;
                                } else {
                                    if (value_21 - 1 >= 0x1F)
                                        assert_fail("drflac__seek_rice_parts", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 3615,
                                                    "riceParamPartLoBitCount > 0 && riceParamPartLoBitCount < 32");
                                    value_22 = AT(uint32, arg_1, 48);
                                    if (value_22 > 0x1FF) {
                                        value_1 = 0;
                                        if (!(uint32)drflac__reload_cache(arg_1))
                                            return value_1;
                                        value_53 = AT(uint32, arg_1, 52);
                                        value_54 = value_21;
                                        if (64 - value_53 < (uint64)value_21)
                                            return value_1;
                                        value_55 = AT(uint64, arg_1, 4152);
                                        i = value_61;
                                        value_21 += value_53;
                                    } else {
                                        value_23 = AT(uint16, arg_1, 4160);
                                        value_24 = AT(uint64, arg_1, 4168);
                                        switch (AT(uint32, arg_1, 4176)) {
                                        case 0:
                                            value_25 = flac_data_3483ab0[HIGH8(value_24) ^ HIGH8(value_23)];
                                            value_26 =
                                                flac_data_3483ab0[(uint8)(HIGH8(value_25) ^ AT(uint16, arg_1, 4160) ^ BYTE6(value_24))];
                                            value_27 = flac_data_3483ab0[(uint8)(HIGH8(value_26) ^ value_25 ^ BYTE5(value_24))];
                                            value_28 = flac_data_3483ab0[(uint8)(HIGH8(value_27) ^ value_26 ^ BYTE4(value_24))];
                                            value_29 = flac_data_3483ab0[BYTE3(value_24) ^ (uint8)(HIGH8(value_28) ^ value_27)];
                                            value_30 = flac_data_3483ab0[(uint8)(BYTE2(value_24) ^ HIGH8(value_29) ^ value_28)];
                                            value_31 = flac_data_3483ab0[(uint8)(HIGH8(value_30) ^ BYTE1(value_24) ^ value_29)];
                                            AT(uint16, arg_1, 4160) =
                                                flac_data_3483ab0[(uint8)(value_24 ^ ((uint16)(value_31 ^ (value_30 << 8)) >> 8))] ^
                                                (value_31 << 8);
                                            goto LABEL_80;
                                        case 1:
                                            value_23 = flac_data_3483ab0[(uint8)(HIGH8(value_23) ^ BYTE6(value_24))] ^ (value_23 << 8);
                                            goto LABEL_73;
                                        case 2:
                                        LABEL_73:
                                            value_23 = flac_data_3483ab0[(uint8)(HIGH8(value_23) ^ BYTE5(value_24))] ^ (value_23 << 8);
                                            goto LABEL_74;
                                        case 3:
                                        LABEL_74:
                                            value_23 = flac_data_3483ab0[(uint8)(HIGH8(value_23) ^ BYTE4(value_24))] ^ (value_23 << 8);
                                            goto LABEL_75;
                                        case 4:
                                        LABEL_75:
                                            value_23 = flac_data_3483ab0[BYTE3(value_24) ^ HIGH8(value_23)] ^ (value_23 << 8);
                                            goto LABEL_76;
                                        case 5:
                                        LABEL_76:
                                            value_23 = flac_data_3483ab0[(uint8)(BYTE2(value_24) ^ HIGH8(value_23))] ^ (value_23 << 8);
                                            goto LABEL_77;
                                        case 6:
                                        LABEL_77:
                                            value_23 = flac_data_3483ab0[(uint8)((uint16)(value_23 ^ value_24) >> 8)] ^ (value_23 << 8);
                                            goto LABEL_78;
                                        case 7:
                                        LABEL_78:
                                            value_23 = flac_data_3483ab0[(uint8)(HIGH8(value_23) ^ value_24)] ^ (value_23 << 8);
                                            break;
                                        default:
                                            break;
                                        }
                                        AT(uint16, arg_1, 4160) = value_23;
                                        AT(uint32, arg_1, 4176) = 0;
                                    LABEL_80:
                                        AT(uint32, arg_1, 48) = value_22 + 1;
                                        value_56 = *(uint64 *)(arg_1 + 8 * value_22 + 56);
                                        value_54 = value_21;
                                        AT(uint64, arg_1, 4168) = swap_bytes64(value_56);
                                        value_55 = swap_bytes64(value_56);
                                    }
                                    value_8 = value_62;
                                    value_6 = value_55 << value_54;
                                    value_7 = value_21;
                                }
                                value_4 = value_8 + 1;
                                AT(uint64, arg_1, 4152) = value_6;
                                AT(uint32, arg_1, 52) = value_7;
                                if (value_4 == value_60)
                                    goto LABEL_18;
                            }
                            while (2) {
                                value_32 = AT(uint32, arg_1, 48);
                                if (value_32 > 0x1FF) {
                                    if (!(uint32)drflac__reload_cache(arg_1))
                                        return 0;
                                    value_6 = AT(uint64, arg_1, 4152);
                                    value_7 = AT(uint32, arg_1, 52);
                                    if (!value_6)
                                        goto LABEL_40;
                                LABEL_57:
                                    if (value_6 >> 60) {
                                        value_43 = flac_data_3483cb0[value_6 >> 60];
                                    } else {
                                        value_44 = 0;
                                        value_45 = value_6 << 32;
                                        if (HIGH32(value_6))
                                            value_45 = value_6;
                                        LOW8(value_44) = HIGH32(value_6) == 0;
                                        value_46 = 32 * value_44;
                                        value_47 = value_45 << 16;
                                        value_48 = value_46 + 16;
                                        if (value_45 >= 0x1000000000000LL) {
                                            value_47 = value_45;
                                            value_48 = value_46;
                                        }
                                        value_49 = value_48 + 8;
                                        value_50 = value_47 << 8;
                                        if (value_47 >= 0x100000000000000LL) {
                                            value_50 = value_47;
                                            value_49 = value_48;
                                        }
                                        value_51 = value_49 + 4;
                                        value_52 = 16 * value_50;
                                        if (value_50 >= 0x1000000000000000LL) {
                                            value_52 = value_50;
                                            value_51 = value_49;
                                        }
                                        value_43 = flac_data_3483cb0[value_52 >> 60] + value_51;
                                    }
                                    value_19 = value_43 - 1;
                                } else {
                                    value_33 = AT(uint16, arg_1, 4160);
                                    value_34 = AT(uint64, arg_1, 4168);
                                    switch (AT(uint32, arg_1, 4176)) {
                                    case 0:
                                        value_35 = flac_data_3483ab0[HIGH8(value_34) ^ HIGH8(value_33)];
                                        value_36 = flac_data_3483ab0[(uint8)(HIGH8(value_35) ^ AT(uint16, arg_1, 4160) ^ BYTE6(value_34))];
                                        value_37 = flac_data_3483ab0[(uint8)(HIGH8(value_36) ^ value_35 ^ BYTE5(value_34))];
                                        value_38 = flac_data_3483ab0[(uint8)(HIGH8(value_37) ^ value_36 ^ BYTE4(value_34))];
                                        value_39 = flac_data_3483ab0[BYTE3(value_34) ^ (uint8)(HIGH8(value_38) ^ value_37)];
                                        value_40 = flac_data_3483ab0[(uint8)(BYTE2(value_34) ^ HIGH8(value_39) ^ value_38)];
                                        value_41 = flac_data_3483ab0[(uint8)(HIGH8(value_40) ^ BYTE1(value_34) ^ value_39)];
                                        AT(uint16, arg_1, 4160) =
                                            flac_data_3483ab0[(uint8)(value_34 ^ ((uint16)(value_41 ^ (value_40 << 8)) >> 8))] ^
                                            (value_41 << 8);
                                        goto LABEL_56;
                                    case 1:
                                        value_33 = flac_data_3483ab0[(uint8)(HIGH8(value_33) ^ BYTE6(value_34))] ^ (value_33 << 8);
                                        goto LABEL_49;
                                    case 2:
                                    LABEL_49:
                                        value_33 = flac_data_3483ab0[(uint8)(HIGH8(value_33) ^ BYTE5(value_34))] ^ (value_33 << 8);
                                        goto LABEL_50;
                                    case 3:
                                    LABEL_50:
                                        value_33 = flac_data_3483ab0[(uint8)(HIGH8(value_33) ^ BYTE4(value_34))] ^ (value_33 << 8);
                                        goto LABEL_51;
                                    case 4:
                                    LABEL_51:
                                        value_33 = flac_data_3483ab0[BYTE3(value_34) ^ HIGH8(value_33)] ^ (value_33 << 8);
                                        goto LABEL_52;
                                    case 5:
                                    LABEL_52:
                                        value_33 = flac_data_3483ab0[(uint8)(BYTE2(value_34) ^ HIGH8(value_33))] ^ (value_33 << 8);
                                        goto LABEL_53;
                                    case 6:
                                    LABEL_53:
                                        value_33 = flac_data_3483ab0[(uint8)((uint16)(value_33 ^ value_34) >> 8)] ^ (value_33 << 8);
                                        goto LABEL_54;
                                    case 7:
                                    LABEL_54:
                                        value_33 = flac_data_3483ab0[(uint8)(HIGH8(value_33) ^ value_34)] ^ (value_33 << 8);
                                        break;
                                    default:
                                        break;
                                    }
                                    AT(uint16, arg_1, 4160) = value_33;
                                    AT(uint32, arg_1, 4176) = 0;
                                LABEL_56:
                                    AT(uint32, arg_1, 48) = value_32 + 1;
                                    value_7 = 0;
                                    value_42 = swap_bytes64(*(uint64 *)(arg_1 + 8 * value_32 + 56));
                                    AT(uint64, arg_1, 4168) = value_42;
                                    value_6 = value_42;
                                    if (value_42)
                                        goto LABEL_57;
                                LABEL_40:
                                    value_19 = 64;
                                }
                                if (value_19 < 0x40)
                                    goto LABEL_35;
                                continue;
                            }
                        }
                    LABEL_18:
                        if (value_57 == 1)
                            return 1;
                        value_2 = value_57 - 1;
                    }
                }
            }
        }
    }
    return value_1;
}

// ============================================================================
//  Bit Reading
// ============================================================================

// Reads up to 8 bits.
int64 drflac__read_uint8(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_3;
    char value_2;
    uint64 value_4, value_9, value_11, value_12;
    int drflac_reload_cache, value_6;
    int64 result, value_5, value_7, value_8, value_10;

    value_1 = *((uint32 *)pointer_1 + 13);
    value_2 = arg_1;
    if (value_1 == 64) {
        if (!(uint32)drflac__reload_cache(pointer_1))
            return 0;
        value_1 = *((uint32 *)pointer_1 + 13);
    }
    value_3 = value_1;
    value_4 = 64LL - value_1;
    if (value_4 >= (uint32)arg_1) {
        value_10 = *((uint64 *)pointer_1 + 519);
        *((uint32 *)pointer_1 + 13) = arg_1 + value_3;
        value_11 = value_10 & ~(0xFFFFFFFFFFFFFFFFLL >> arg_1);
        value_8 = value_10 << value_2;
        value_9 = value_11 >> -value_2;
        goto LABEL_10;
    }
    if (value_1 == 64)
        assert_fail("drflac__read_uint32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2399, "bitCountHi > 0");
    value_12 = *((uint64 *)pointer_1 + 519) & ~(0xFFFFFFFFFFFFFFFFLL >> value_4);
    drflac_reload_cache = drflac__reload_cache(pointer_1);
    result = 0;
    if (drflac_reload_cache) {
        value_5 = *((uint32 *)pointer_1 + 13);
        value_6 = arg_1 - value_4;
        if (64 - value_5 >= (uint64)(uint32)(arg_1 - value_4)) {
            value_7 = *((uint64 *)pointer_1 + 519);
            *((uint32 *)pointer_1 + 13) = value_6 + value_5;
            value_8 = value_7 << value_6;
            LOW32(value_9) = ((uint32)(value_12 >> value_3) << (arg_1 - value_4)) |
                             ((value_7 & ~(0xFFFFFFFFFFFFFFFFLL >> ((uint8)arg_1 - (uint8)value_4))) >> ((uint8)value_4 - (uint8)arg_1));
        LABEL_10:
            *((uint64 *)pointer_1 + 519) = value_8;
            *(uint8 *)arg_2 = value_9;
            return 1;
        }
    }
    return result;
}

// Reads up to 16 bits.
int64 drflac__read_uint16(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_3;
    char value_2;
    uint64 value_4, value_9, value_11, value_12;
    int drflac_reload_cache, value_6;
    int64 result, value_5, value_7, value_8, value_10;

    value_1 = *((uint32 *)pointer_1 + 13);
    value_2 = arg_1;
    if (value_1 == 64) {
        if (!(uint32)drflac__reload_cache(pointer_1))
            return 0;
        value_1 = *((uint32 *)pointer_1 + 13);
    }
    value_3 = value_1;
    value_4 = 64LL - value_1;
    if (value_4 >= (uint32)arg_1) {
        value_10 = *((uint64 *)pointer_1 + 519);
        *((uint32 *)pointer_1 + 13) = arg_1 + value_3;
        value_11 = value_10 & ~(0xFFFFFFFFFFFFFFFFLL >> arg_1);
        value_8 = value_10 << value_2;
        value_9 = value_11 >> -value_2;
        goto LABEL_10;
    }
    if (value_1 == 64)
        assert_fail("drflac__read_uint32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2399, "bitCountHi > 0");
    value_12 = *((uint64 *)pointer_1 + 519) & ~(0xFFFFFFFFFFFFFFFFLL >> value_4);
    drflac_reload_cache = drflac__reload_cache(pointer_1);
    result = 0;
    if (drflac_reload_cache) {
        value_5 = *((uint32 *)pointer_1 + 13);
        value_6 = arg_1 - value_4;
        if (64 - value_5 >= (uint64)(uint32)(arg_1 - value_4)) {
            value_7 = *((uint64 *)pointer_1 + 519);
            *((uint32 *)pointer_1 + 13) = value_6 + value_5;
            value_8 = value_7 << value_6;
            LOW32(value_9) = ((uint32)(value_12 >> value_3) << (arg_1 - value_4)) |
                             ((value_7 & ~(0xFFFFFFFFFFFFFFFFLL >> ((uint8)arg_1 - (uint8)value_4))) >> ((uint8)value_4 - (uint8)arg_1));
        LABEL_10:
            *((uint64 *)pointer_1 + 519) = value_8;
            *(uint16 *)arg_2 = value_9;
            return 1;
        }
    }
    return result;
}

// Refills the bit cache and updates the CRC.
int64 drflac__reload_cache(int64 arg_1) {
    uint16 value_1;
    uint64 value_2, value_10, value_11, value_12, value_14, value_15, value_16, value_17, value_26;
    int16 value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    int value_13;
    uint32 value_18;
    int64 value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_27;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    uint64 *pointer_1;

    value_1 = AT(uint16, arg_1, 4160);
    value_2 = AT(uint64, arg_1, 4168);
    switch (AT(uint32, arg_1, 4176)) {
    case 0:
        value_3 = flac_data_3483ab0[HIGH8(value_2) ^ HIGH8(value_1)];
        value_4 = flac_data_3483ab0[(uint8)(HIGH8(value_3) ^ value_1 ^ BYTE6(value_2))];
        value_5 = flac_data_3483ab0[(uint8)(HIGH8(value_4) ^ value_3 ^ BYTE5(value_2))];
        value_6 = flac_data_3483ab0[(uint8)(HIGH8(value_5) ^ value_4 ^ BYTE4(value_2))];
        value_7 = flac_data_3483ab0[BYTE3(value_2) ^ (uint8)(HIGH8(value_6) ^ value_5)];
        value_8 = flac_data_3483ab0[(uint8)(BYTE2(value_2) ^ HIGH8(value_7) ^ value_6)];
        value_9 = flac_data_3483ab0[(uint8)(HIGH8(value_8) ^ BYTE1(value_2) ^ value_7)];
        AT(uint16, arg_1, 4160) = flac_data_3483ab0[(uint8)(value_2 ^ ((uint16)(value_9 ^ (value_8 << 8)) >> 8))] ^ (value_9 << 8);
        goto LABEL_11;
    case 1:
        value_1 = flac_data_3483ab0[(uint8)(HIGH8(value_1) ^ BYTE6(value_2))] ^ (value_1 << 8);
        goto LABEL_4;
    case 2:
    LABEL_4:
        value_1 = flac_data_3483ab0[(uint8)(HIGH8(value_1) ^ BYTE5(value_2))] ^ (value_1 << 8);
        goto LABEL_5;
    case 3:
    LABEL_5:
        value_1 = flac_data_3483ab0[(uint8)(HIGH8(value_1) ^ BYTE4(value_2))] ^ (value_1 << 8);
        goto LABEL_6;
    case 4:
    LABEL_6:
        value_1 = flac_data_3483ab0[BYTE3(value_2) ^ HIGH8(value_1)] ^ (value_1 << 8);
        goto LABEL_7;
    case 5:
    LABEL_7:
        value_1 = flac_data_3483ab0[(uint8)(BYTE2(value_2) ^ HIGH8(value_1))] ^ (value_1 << 8);
        goto LABEL_8;
    case 6:
    LABEL_8:
        value_1 = flac_data_3483ab0[(uint8)(HIGH8(value_1) ^ BYTE1(value_2))] ^ (value_1 << 8);
        goto LABEL_9;
    case 7:
    LABEL_9:
        value_1 = flac_data_3483ab0[(uint8)(HIGH8(value_1) ^ value_2)] ^ (value_1 << 8);
        break;
    default:
        break;
    }
    AT(uint16, arg_1, 4160) = value_1;
    AT(uint32, arg_1, 4176) = 0;
LABEL_11:
    value_10 = AT(uint32, arg_1, 48);
    if (value_10 <= 0x1FF) {
        pointer_1 = (uint64 *)(arg_1 + 8 * value_10 + 56);
        AT(uint32, arg_1, 48) = value_10 + 1;
    LABEL_13:
        value_11 = swap_bytes64(*pointer_1);
        AT(uint64, arg_1, 4152) = value_11;
        AT(uint32, arg_1, 52) = 0;
        AT(uint64, arg_1, 4168) = value_11;
        return 1;
    }
    value_12 = AT(uint64, arg_1, 32);
    if (value_12) {
        if (value_12 >= 8)
            assert_fail("drflac__reload_cache", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2327,
                        "bytesRead < (sizeof((bs)->cache))");
        goto LABEL_16;
    }
    pointer_1 = (uint64 *)(arg_1 + 56);
    value_15 = (*(int64(**)(uint64, int64, int64))arg_1)(AT(uint64, arg_1, 24), arg_1 + 56, 4096);
    if (value_15 == 4096) {
        AT(uint32, arg_1, 48) = 1;
        goto LABEL_13;
    }
    value_16 = value_15 >> 3;
    value_12 = value_15 & 7;
    AT(uint64, arg_1, 32) = value_12;
    if ((value_15 & 7) != 0) {
        AT(uint64, arg_1, 40) = *(uint64 *)(arg_1 + 8 * value_16 + 56);
        if (!value_16) {
            AT(uint32, arg_1, 48) = 512;
        LABEL_16:
            value_13 = 8 * value_12;
            AT(uint32, arg_1, 52) = 64 - value_13;
            value_14 = swap_bytes64(AT(uint64, arg_1, 40)) & ~(0xFFFFFFFFFFFFFFFFLL >> value_13);
            AT(uint64, arg_1, 4152) = value_14;
            AT(uint64, arg_1, 32) = 0;
            AT(uint64, arg_1, 4168) = value_14 >> -(char)value_13;
            AT(uint32, arg_1, 4176) = (uint32)(64 - value_13) >> 3;
            return 1;
        }
    LABEL_24:
        value_17 = value_15 >> 3;
        value_18 = 512 - value_16;
        if (value_15 >= 0x20 && (value_15 & 0xFFFFFFFFFFFFFF80LL) != 4096) {
            if (value_15 < 0x80) {
                value_19 = 0;
                goto LABEL_31;
            }
            value_20 = arg_1 + 8 * value_16 + 24;
            value_21 = 0;
            value_19 = value_16 & 0x1FFFFFFFFFFFFFF0LL;
            do {
                wide_2 = *(uint128 *)(value_20 + 8 * value_21 - 96 + 16);
                wide_1 = *(uint128 *)(value_20 + 8 * value_21 - 96);
                wide_4 = *(uint128 *)(value_20 + 8 * value_21 - 64 + 16);
                wide_3 = *(uint128 *)(value_20 + 8 * value_21 - 64);
                wide_6 = *(uint128 *)(value_20 + 8 * value_21 - 32 + 16);
                wide_5 = *(uint128 *)(value_20 + 8 * value_21 - 32);
                wide_7 = *(uint128 *)(value_20 + 8 * value_21 + 16);
                *(uint128 *)(arg_1 + 8 * value_21 + 4120) = *(uint128 *)(value_20 + 8 * value_21);
                *(uint128 *)(arg_1 + 8 * value_21 + 4136) = wide_7;
                *(uint128 *)(arg_1 + 8 * value_21 + 4088) = wide_5;
                *(uint128 *)(arg_1 + 8 * value_21 + 4104) = wide_6;
                *(uint128 *)(arg_1 + 8 * value_21 + 4056) = wide_3;
                *(uint128 *)(arg_1 + 8 * value_21 + 4072) = wide_4;
                *(uint128 *)(arg_1 + 8 * value_21 + 4024) = wide_1;
                *(uint128 *)(arg_1 + 8 * value_21 + 4040) = wide_2;
                value_21 -= 16;
            } while (-16LL * (value_15 >> 7) != value_21);
            if (value_16 == value_19)
                goto LABEL_36;
            if ((value_15 & 0x60) != 0) {
            LABEL_31:
                value_22 = arg_1 + 8 * value_16 + 24;
                value_23 = -value_19;
                value_17 = (value_15 >> 3) & 3;
                value_24 = -4LL * (value_15 >> 5);
                do {
                    wide_8 = *(uint128 *)(value_22 + 8 * value_23 + 16);
                    *(uint128 *)(arg_1 + 8 * value_23 + 4120) = *(uint128 *)(value_22 + 8 * value_23);
                    *(uint128 *)(arg_1 + 8 * value_23 + 4136) = wide_8;
                    value_23 -= 4;
                } while (value_24 != value_23);
                if (value_16 == (value_16 & 0x1FFFFFFFFFFFFFFCLL))
                    goto LABEL_36;
                goto LABEL_34;
            }
            value_17 = (value_15 >> 3) & 0xF;
        }
    LABEL_34:
        value_25 = arg_1 - 8 * value_16;
        value_26 = value_17;
        value_27 = value_25 + 4144;
        do {
            --value_26;
            *(uint64 *)(value_27 + 8 * value_17) = *(uint64 *)(arg_1 + 8 * value_17 + 48);
            value_17 = value_26;
        } while (value_26);
    LABEL_36:
        AT(uint32, arg_1, 48) = value_18 + 1;
        pointer_1 += value_18;
        goto LABEL_13;
    }
    if (value_16)
        goto LABEL_24;
    AT(uint64, arg_1, 48) = 0x4000000200LL;
    return 0;
}

// Reads a signed value of up to 32 bits.
int64 drflac__read_int32(void *pointer_1, int64 arg_1, int64 arg_2) {
    int value_1, drflac_reload_cache, value_7;
    uint32 value_2, value_3;
    uint64 value_4, value_5, value_8, value_10;
    int64 result, value_6, value_9, value_11, value_12;

    if (!(uint32)arg_1)
        assert_fail("drflac__read_int32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2424, "bitCount > 0");
    value_1 = arg_1;
    if ((uint32)arg_1 >= 0x21)
        assert_fail("drflac__read_int32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2425, "bitCount <= 32");
    value_2 = *((uint32 *)pointer_1 + 13);
    if (value_2 == 64) {
        if (!(uint32)drflac__reload_cache(pointer_1))
            return 0;
        value_2 = *((uint32 *)pointer_1 + 13);
    }
    value_3 = value_2;
    value_4 = 64LL - value_2;
    if (value_4 >= (uint32)arg_1) {
        value_11 = *((uint64 *)pointer_1 + 519);
        *((uint32 *)pointer_1 + 13) = arg_1 + value_3;
        value_10 = (value_11 & ~(0xFFFFFFFFFFFFFFFFLL >> arg_1)) >> -(char)arg_1;
        *((uint64 *)pointer_1 + 519) = value_11 << arg_1;
        if ((uint32)arg_1 == 32) {
        LABEL_14:
            *(uint32 *)arg_2 = value_10;
            return 1;
        }
    LABEL_13:
        LOW32(value_10) = value_10 | (-_bittest((int *)&value_10, value_1 - 1) << value_1);
        goto LABEL_14;
    }
    value_12 = arg_2;
    if (value_2 == 64)
        assert_fail("drflac__read_uint32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2399, "bitCountHi > 0");
    value_5 = *((uint64 *)pointer_1 + 519) & ~(0xFFFFFFFFFFFFFFFFLL >> value_4);
    drflac_reload_cache = drflac__reload_cache(pointer_1);
    result = 0;
    if (drflac_reload_cache) {
        value_6 = *((uint32 *)pointer_1 + 13);
        value_7 = arg_1 - value_4;
        value_8 = (uint32)(arg_1 - value_4);
        if (64 - value_6 >= value_8) {
            value_9 = *((uint64 *)pointer_1 + 519);
            value_10 = value_5 >> value_3;
            arg_2 = value_12;
            *((uint32 *)pointer_1 + 13) = value_7 + value_6;
            *((uint64 *)pointer_1 + 519) = value_9 << value_8;
            LOW32(value_10) = ((uint32)value_10 << value_7) | ((value_9 & ~(0xFFFFFFFFFFFFFFFFLL >> value_8)) >> -(char)value_8);
            if (value_1 == 32)
                goto LABEL_14;
            goto LABEL_13;
        }
    }
    return result;
}

// Reads up to 64 bits.
int64 drflac__read_uint64(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2, value_4, value_8, value_12, value_13, value_18;
    int value_3, drflac_reload_cache, drflac_reload_cache_2;
    uint64 value_5, value_6, value_11, value_14, value_16, value_21, value_23, value_24;
    int64 result, value_7, value_10, value_15, value_17, value_19, value_20, value_22, value_25;
    char value_9;
    uint64 *pointer_2;

    if (!(uint32)arg_1)
        assert_fail("drflac__read_uint64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2449, "bitCount > 0");
    value_1 = arg_1;
    if ((uint32)arg_1 > 0x20) {
        value_2 = *((uint32 *)pointer_1 + 13);
        if (value_2 == 64) {
            if (!(uint32)drflac__reload_cache(pointer_1))
                return 0;
            value_2 = *((uint32 *)pointer_1 + 13);
        }
        value_3 = arg_1 - 32;
        value_4 = value_2;
        value_5 = 64LL - value_2;
        if (value_5 >= (uint32)(arg_1 - 32)) {
            value_15 = *((uint64 *)pointer_1 + 519);
            value_13 = value_3 + value_4;
            value_1 = 32;
            *((uint32 *)pointer_1 + 13) = value_13;
            value_14 = (value_15 & ~(0xFFFFFFFFFFFFFFFFLL >> ((uint8)arg_1 - 32))) >> (32 - (uint8)arg_1);
            *((uint64 *)pointer_1 + 519) = value_15 << ((uint8)arg_1 - 32);
            if (value_13 != 64)
                goto LABEL_17;
        } else {
            value_25 = arg_2;
            if (value_2 == 64)
                goto LABEL_27;
            value_6 = *((uint64 *)pointer_1 + 519) & ~(0xFFFFFFFFFFFFFFFFLL >> value_5);
            drflac_reload_cache = drflac__reload_cache(pointer_1);
            result = 0;
            if (!drflac_reload_cache)
                return result;
            value_7 = *((uint32 *)pointer_1 + 13);
            value_8 = value_3 - value_5;
            value_9 = value_8;
            if (64 - value_7 < (uint64)value_8)
                return result;
            value_10 = *((uint64 *)pointer_1 + 519);
            value_11 = value_6 >> value_4;
            arg_2 = value_25;
            value_12 = value_8 + value_7;
            LOW32(value_11) = (uint32)value_11 << value_8;
            value_1 = 32;
            value_13 = value_12;
            *((uint32 *)pointer_1 + 13) = value_12;
            value_14 = (uint32)value_11 | (uint32)((value_10 & ~(0xFFFFFFFFFFFFFFFFLL >> value_9)) >> -value_9);
            *((uint64 *)pointer_1 + 519) = value_10 << value_9;
            if (value_12 != 64)
                goto LABEL_17;
        }
    LABEL_15:
        if ((uint32)drflac__reload_cache(pointer_1)) {
            value_13 = *((uint32 *)pointer_1 + 13);
            goto LABEL_17;
        }
        return 0;
    }
    value_13 = *((uint32 *)pointer_1 + 13);
    value_14 = 0;
    if (value_13 == 64)
        goto LABEL_15;
LABEL_17:
    pointer_2 = (uint64 *)arg_2;
    value_16 = 64LL - value_13;
    if (value_16 >= value_1) {
        value_22 = *((uint64 *)pointer_1 + 519);
        *((uint32 *)pointer_1 + 13) = value_1 + value_13;
        value_23 = value_22 & ~(0xFFFFFFFFFFFFFFFFLL >> value_1);
        value_20 = value_22 << value_1;
        value_21 = value_23 >> -(char)value_1;
        goto LABEL_23;
    }
    if (value_13 == 64)
    LABEL_27:
        assert_fail("drflac__read_uint32", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 2399, "bitCountHi > 0");
    value_24 = *((uint64 *)pointer_1 + 519) & ~(0xFFFFFFFFFFFFFFFFLL >> value_16);
    drflac_reload_cache_2 = drflac__reload_cache(pointer_1);
    result = 0;
    if (drflac_reload_cache_2) {
        value_17 = *((uint32 *)pointer_1 + 13);
        value_18 = value_1 - value_16;
        if (64 - value_17 >= (uint64)value_18) {
            value_19 = *((uint64 *)pointer_1 + 519);
            *((uint32 *)pointer_1 + 13) = value_18 + value_17;
            value_20 = value_19 << value_18;
            LOW32(value_21) =
                ((uint32)(value_24 >> value_13) << value_18) | ((value_19 & ~(0xFFFFFFFFFFFFFFFFLL >> value_18)) >> -(char)value_18);
        LABEL_23:
            *((uint64 *)pointer_1 + 519) = value_20;
            *pointer_2 = (value_14 << 32) | (uint32)value_21;
            return 1;
        }
    }
    return result;
}

// Reads the UTF-8 style frame or sample number.
int64 drflac__read_utf8_coded_number(void *pointer_1, int64 *pointer_2, uint8 *pointer_3) {
    char value_1, value_2, value_7;
    uint32 value_3;
    int64 value_4, value_5, value_6, value_8;
    char *text_1;
    uint8 *pointer_4;
    uint8 buffer_1[42];

    *(uint32 *)&buffer_1[3] = 0;
    *(uint32 *)buffer_1 = 0;
    value_1 = *pointer_3;
    if ((uint32)drflac__read_uint8(pointer_1, 8, buffer_1)) {
        value_2 = flac_data_3483d20[(uint8)(buffer_1[0] ^ value_1)];
        if (buffer_1[0] < 0LL) {
            value_3 = 2;
            if ((buffer_1[0] & 0xE0) == 0xC0 || (value_3 = 3, (buffer_1[0] & 0xF0) == 0xE0) ||
                (value_3 = 4, (buffer_1[0] & 0xF8) == 0xF0) || (value_3 = 5, (buffer_1[0] & 0xFC) == 0xF8) ||
                (value_3 = 6, (buffer_1[0] & 0xFE) == 0xFC) || (value_3 = 7, buffer_1[0] == 254)) {
                pointer_4 = pointer_3;
                text_1 = &buffer_1[1];
                value_4 = value_3 - 1LL;
                value_5 = buffer_1[0] & (0x7Fu >> value_3);
                while ((uint32)drflac__read_uint8(pointer_1, 8, text_1)) {
                    value_6 = value_5;
                    value_7 = *text_1++;
                    value_8 = (uint8)(value_7 ^ value_2);
                    value_5 = (value_6 << 6) | value_7 & 0x3F;
                    --value_4;
                    value_2 = flac_data_3483d20[value_8];
                    if (!value_4) {
                        *pointer_2 = value_5;
                        *pointer_4 = value_2;
                        return 0;
                    }
                }
                *pointer_2 = 0;
                return 4294967243LL;
            } else {
                *pointer_2 = 0;
                return 4294967196LL;
            }
        } else {
            *pointer_2 = buffer_1[0];
            *pointer_3 = value_2;
            return 0;
        }
    } else {
        *pointer_2 = 0;
        return 4294967243LL;
    }
}

// Skips a number of bits.
int64 drflac__seek_bits(int64 arg_1, uint64 arg_2) {
    int64 value_1;
    uint64 value_2;
    char value_3;
    uint8 buffer_1[14];
    uint8 buffer_2[25];

    value_1 = AT(uint32, arg_1, 52);
    value_2 = arg_2 - (64 - value_1);
    if (arg_2 <= 64 - value_1) {
        AT(uint32, arg_1, 52) = arg_2 + value_1;
        AT(uint64, arg_1, 4152) <<= arg_2;
        return 1;
    }
    AT(uint32, arg_1, 52) = 64;
    AT(uint64, arg_1, 4152) = 0;
    while (value_2 > 0x3F) {
        value_2 -= 64LL;
        if (!(uint32)drflac__read_uint64((void *)arg_1, 64, buffer_1))
            return 0;
    }
    while (value_2 >= 8) {
        value_2 -= 8LL;
        if (!(uint32)drflac__read_uint8((void *)arg_1, 8, &value_3))
            return 0;
    }
    if (!value_2)
        return 1;
    return drflac__read_uint8((void *)arg_1, (uint32)value_2, buffer_2);
}

// ============================================================================
//  Mp3
//  The dr_mp3 library and the libmad library (both MP3 decoding).
//
//  In this file:
//    MP3 Files                                    5
//    Reading And Seeking                          6
//    Frame Decoding                               5
//    MAD Frames                                   11
//    MAD Bit Reading                              6
//    MAD Layers                                   7
//    MAD Synthesis                                6
// ============================================================================

#include "functions.h"

// ============================================================================
//  MP3 Files
// ============================================================================

// Sets up an MP3 decoder and reads the first frame and tags.
int64 drmp3_init_internal(int64 arg_1, int64 (*pointer_1)(int64, int64 *, int64), uint32 (*pointer_2)(int64, uint64, int64),
                          uint32 (*pointer_3)(int64, int64 *), int64 arg_2, int64 arg_3, int64 arg_4, uint64 *pointer_4) {
    int128 wide_1, wide_2, wide_3;
    int64 result, value_4, value_5, value_7, value_18, value_22, value_26, value_27, value_28, value_30, value_32, value_33, value_34,
        value_35;
    int64 value_36, value_50, value_51, value_53, value_54, value_58;
    bool value_3, value_39, value_40, value_47;
    int value_6, value_38, value_44, value_45, value_55, value_56;
    uint64 value_9, value_29, value_37;
    uint32 value_14, value_20, frame, value_31, value_42, value_43, value_46, value_48;
    int64 value_15;
    uint8 value_41;
    int64 (*value_1)(int64, int64 *, int64);
    uint32 (*value_2)(int64, uint64, int64);
    void (*value_8)(uint64, int128 *);
    int64 (*value_10)(uint64, uint64);
    void *malloc_thunk_2;
    int64 (*value_11)(uint64, uint64, uint64);
    void (*value_12)(uint64, int128 *);
    void (*value_13)(void *, uint64);
    char *drmp3_malloc;
    void *drmp3_malloc_2;
    void (*value_16)(uint64, int64 *);
    void (*value_17)(void *, uint64);
    uint32 (*value_19)(int64, uint64, int64);
    int64 (*value_21)(uint64, uint64);
    char *malloc_thunk_3;
    int64 (*value_23)(uint64, uint64, uint64);
    void *malloc_thunk_4;
    void (*value_24)(uint64, int64 *);
    void (*value_25)(void *, uint64);
    uint8 *pointer_5;
    uint8 *pointer_6;
    void (*value_49)(uint64, int128 *);
    void *size;
    uint32 (*size_8)(int64, uint64, int64);
    int64 (**value_52)(int64, uint64);
    uint64 *pointer_7;
    uint64 *pointer_8;
    int buffer_1[5];
    uint32 (*value_57)(int64, uint64, int64);
    void *ptr_;
    int64 (*value_59)(int64, int64 *, int64);

    if (!pointer_1)
        assert_fail("drmp3_init_internal", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 2986, "onRead != ((void *)0)");
    value_1 = pointer_1;
    value_2 = pointer_2;
    AT(uint8, arg_1, 6152) = 0;
    AT(uint64, arg_1, 22936) = pointer_1;
    AT(uint64, arg_1, 22944) = pointer_2;
    AT(uint64, arg_1, 22952) = arg_2;
    AT(uint64, arg_1, 22960) = arg_3;
    AT(uint64, arg_1, 22968) = arg_4;
    if (pointer_4) {
        wide_1 = *((uint128 *)pointer_4 + 1);
        result = 0;
        value_3 = pointer_4[3] == 0;
        value_4 = pointer_4[1];
        AT(uint128, arg_1, 22976) = *(uint128 *)pointer_4;
        AT(uint128, arg_1, 22992) = wide_1;
        if (value_3)
            return result;
        wide_2 = wide_1;
        if (!((uint64)wide_2 | value_4))
            return result;
        pointer_7 = (uint64 *)(arg_1 + 23000);
        pointer_8 = (uint64 *)(arg_1 + 22992);
        value_52 = (int64(**)(int64, uint64))(arg_1 + 22984);
    } else {
        AT(uint64, arg_1, 22976) = 0;
        AT(uint64, arg_1, 22984) = malloc_thunk;
        pointer_8 = (uint64 *)(arg_1 + 22992);
        value_52 = (int64(**)(int64, uint64))(arg_1 + 22984);
        AT(uint64, arg_1, 22992) = realloc_thunk;
        pointer_7 = (uint64 *)(arg_1 + 23000);
        AT(uint64, arg_1, 23000) = free_thunk;
    }
    AT(uint64, arg_1, 32248) = 0;
    AT(uint64, arg_1, 32256) = -1;
    AT(uint64, arg_1, 32264) = 0;
    AT(uint64, arg_1, 32284) = 0;
    AT(uint64, arg_1, 32296) = -1;
    value_53 = arg_2;
    value_59 = pointer_1;
    if (value_2 == 0 || pointer_3 == 0 || !value_2(arg_3, 0, 2))
        goto LABEL_89;
    if (!pointer_3(arg_3, &value_54)) {
        if (value_2(arg_3, 0, 0))
            goto LABEL_89;
        return 0;
    }
    value_5 = value_54;
    value_57 = value_2;
    value_6 = 0;
    do {
        if (value_5 < 129 || value_6 < -2147483520) {
            value_7 = value_5;
            if (value_5 >= 33)
                goto LABEL_32;
        } else {
            if (value_57(arg_3, (uint32)(value_6 - 128), 2) && value_59(arg_3, (int64 *)buffer_1, 3) == 3 && LOW8(buffer_1[0]) == 84 &&
                *(uint16 *)((char *)buffer_1 + 1) == 18241) {
                value_54 -= 128;
                if (value_53) {
                    copy_memory(&value_50, "TAG", 3);
                    if (value_59(arg_3, (int64 *)((char *)&value_50 + 3), 125) == 125) {
                        value_8 = *(void (**)(uint64, int128 *))(arg_1 + 22952);
                        if (value_8) {
                            *(uint64 *)&wide_3 = 0;
                            *((uint64 *)&wide_3 + 1) = &value_50;
                            value_58 = 128;
                            value_8(AT(uint64, arg_1, 22968), &wide_3);
                        }
                    }
                }
                value_6 -= 128;
            }
            value_7 = value_54;
            value_1 = value_59;
            if (value_54 >= 33) {
            LABEL_32:
                if (value_6 < -2147483616)
                    goto LABEL_61;
                if (value_57(arg_3, (uint32)(value_6 - 32), 2) && value_1(arg_3, &value_50, 32) == 32 && value_50 == 0x5845474154455041LL) {
                    value_9 = HIGH32(size) + 32LL;
                    if (HIGH_INT8(size_8) >= 0)
                        value_9 = HIGH32(size);
                    if ((uint32)size < 0x7D0)
                        value_9 = HIGH32(size);
                    if (HIGH32(size) >= 0x20uLL && value_54 > (int64)value_9 && value_9 <= value_6 + 0x80000000LL) {
                        value_6 -= value_9;
                        value_54 -= value_9;
                        if (value_53) {
                            if (value_57(arg_3, (uint32)value_6, 2)) {
                                if (!pointer_4) {
                                    malloc_thunk_2 = malloc_thunk(value_9);
                                    goto LABEL_51;
                                }
                                value_10 = (int64 (*)(uint64, uint64))pointer_4[1];
                                if (value_10) {
                                    malloc_thunk_2 = (void *)value_10(value_9, *pointer_4);
                                    goto LABEL_51;
                                }
                                value_11 = (int64 (*)(uint64, uint64, uint64))pointer_4[2];
                                if (value_11) {
                                    malloc_thunk_2 = (void *)value_11(0, value_9, *pointer_4);
                                LABEL_51:
                                    if (malloc_thunk_2) {
                                        ptr_ = malloc_thunk_2;
                                        if (value_59(arg_3, (int64 *)malloc_thunk_2, value_9) == value_9) {
                                            value_12 = *(void (**)(uint64, int128 *))(arg_1 + 22952);
                                            if (value_12) {
                                                *(uint64 *)&wide_3 = 2;
                                                *((uint64 *)&wide_3 + 1) = ptr_;
                                                value_58 = value_9;
                                                value_12(AT(uint64, arg_1, 22968), &wide_3);
                                            }
                                        }
                                        if (pointer_4) {
                                            value_13 = (void (*)(void *, uint64))pointer_4[3];
                                            value_1 = value_59;
                                            if (value_13)
                                                value_13(ptr_, *pointer_4);
                                            goto LABEL_60;
                                        }
                                        free_thunk(ptr_);
                                    }
                                }
                            }
                        }
                    }
                    value_1 = value_59;
                }
            LABEL_60:
                value_7 = value_54;
            }
        }
    LABEL_61:
        if (value_7 >= 16 && value_6 >= -2147483633) {
            if (value_57(arg_3, (uint32)(value_6 - 15), 2) && value_1(arg_3, (int64 *)&wide_3, 15) == 15 &&
                !(*(uint64 *)((char *)&wide_3 + 6) ^ 0x303253434952594CLL | BYTE14(wide_3) ^ 0x30LL) && (uint8)(wide_3 - 58) >= 0xF6u &&
                (uint8)(BYTE1(wide_3) - 58) >= 0xF6u && (uint8)(BYTE2(wide_3) - 58) >= 0xF6u && (uint8)(BYTE3(wide_3) - 58) >= 0xF6u &&
                (uint8)(BYTE4(wide_3) - 58) >= 0xF6u && (uint8)(BYTE5(wide_3) - 58) >= 0xF6u &&
                BYTE5(wide_3) +
                        10 * (BYTE4(wide_3) +
                              10 * (BYTE3(wide_3) + 10 * (BYTE2(wide_3) + 10 * (BYTE1(wide_3) + 10 * (uint32)(uint8)wide_3)))) -
                        5333328 >=
                    0xB) {
                value_14 = BYTE5(wide_3) +
                           10 * (BYTE4(wide_3) + 10 * (BYTE3(wide_3) + 10 * (BYTE2(wide_3) + 10 * (BYTE1(wide_3) + 10 * (uint8)wide_3)))) -
                           5333313;
                value_15 = value_14;
                if (value_54 > value_14 && value_6 + 0x80000000LL >= (uint64)value_14) {
                    LOW32(ptr_) = value_6 - value_14;
                    if (value_57(arg_3, value_6 - value_14, 2)) {
                        if (value_59(arg_3, (int64 *)buffer_1, 11) == 11 &&
                            !(*(uint64 *)buffer_1 ^ 0x454253434952594CLL | *(uint64 *)((char *)buffer_1 + 3) ^ 0x4E49474542534349LL)) {
                            value_54 -= value_15;
                            if (value_53) {
                                drmp3_malloc = (char *)drmp3__malloc_from_callbacks((void *)value_15, pointer_4);
                                if (drmp3_malloc) {
                                    drmp3_malloc_2 = drmp3_malloc;
                                    AT(uint32, drmp3_malloc, 7) = *(int *)((char *)&buffer_1[1] + 3);
                                    *(uint64 *)drmp3_malloc = *(uint64 *)buffer_1;
                                    if (value_59(arg_3, (int64 *)(drmp3_malloc + 11), value_15 - 11) == value_15 - 11) {
                                        value_16 = *(void (**)(uint64, int64 *))(arg_1 + 22952);
                                        if (value_16) {
                                            value_50 = 5;
                                            size = drmp3_malloc_2;
                                            size_8 = (uint32 (*)(int64, uint64, int64))value_15;
                                            value_16(AT(uint64, arg_1, 22968), &value_50);
                                        }
                                    }
                                    if (pointer_4) {
                                        value_17 = (void (*)(void *, uint64))pointer_4[3];
                                        if (value_17)
                                            value_17(drmp3_malloc_2, *pointer_4);
                                    } else {
                                        free_thunk(drmp3_malloc_2);
                                    }
                                }
                            }
                            value_6 = (int)ptr_;
                        }
                    }
                }
                value_1 = value_59;
            }
            value_7 = value_54;
        }
        value_3 = value_7 == value_5;
        value_5 = value_7;
    } while (!value_3);
    value_2 = value_57;
    if (!value_57(arg_3, 0, 0))
        return 0;
    value_18 = value_54;
    AT(uint64, arg_1, 32256) = value_54;
    if (AT(uint64, arg_1, 32352))
        AT(uint64, arg_1, 32360) = value_18;
LABEL_89:
    if (value_1(arg_3, (int64 *)&wide_3, 10) != 10)
        return 0;
    if ((uint8)wide_3 != 73 || *(uint16 *)((char *)&wide_3 + 1) != 13124) {
        if (value_2) {
            if (value_2(arg_3, 0, 0))
                goto LABEL_129;
            return 0;
        }
        if (*value_52) {
            value_22 = (*value_52)(0x10000, AT(uint64, arg_1, 22976));
        } else {
            if (!*pointer_8) {
                AT(uint64, arg_1, 32336) = 0;
                return 0;
            }
            value_22 = ((int64 (*)(uint64, int64, uint64))*pointer_8)(0, 0x10000, AT(uint64, arg_1, 22976));
        }
        AT(uint64, arg_1, 32336) = value_22;
        if (value_22) {
            AT(uint64, arg_1, 32320) = 0x10000;
            AT(uint16, value_22, 8) = WORD4(wide_3);
            *(uint64 *)value_22 = wide_3;
            value_26 = 10;
            AT(uint64, arg_1, 32312) = 10;
            goto LABEL_128;
        }
        return 0;
    }
    value_19 = value_2;
    value_20 =
        (((BYTE6(wide_3) & 0x7F) << 21) | ((BYTE7(wide_3) & 0x7F) << 14) | ((BYTE8(wide_3) & 0x7F) << 7)) + (BYTE9(wide_3) & 0x7F) + 10;
    if ((BYTE5(wide_3) & 0x10) == 0)
        value_20 =
            (((BYTE6(wide_3) & 0x7F) << 21) | ((BYTE7(wide_3) & 0x7F) << 14) | ((BYTE8(wide_3) & 0x7F) << 7)) + (BYTE9(wide_3) & 0x7F);
    if (!value_53) {
        if (!value_19) {
            while (value_20) {
                value_27 = 1024;
                if (value_20 < 0x400)
                    value_27 = value_20;
                value_20 -= value_27;
                if (value_59(arg_3, &value_50, value_27) != value_27)
                    return 0;
            }
            value_20 = 0;
            goto LABEL_127;
        }
        if (value_19(arg_3, value_20, 1))
            goto LABEL_127;
        return 0;
    }
    if (!pointer_4) {
        malloc_thunk_3 = (char *)malloc_thunk(value_20 + 10);
        goto LABEL_109;
    }
    value_21 = (int64 (*)(uint64, uint64))pointer_4[1];
    if (value_21) {
        malloc_thunk_3 = (char *)value_21(value_20 + 10, *pointer_4);
    LABEL_109:
        malloc_thunk_4 = malloc_thunk_3;
        if (malloc_thunk_3) {
            value_57 = (uint32 (*)(int64, uint64, int64))(value_20 + 10);
            *((uint16 *)malloc_thunk_3 + 4) = WORD4(wide_3);
            *(uint64 *)malloc_thunk_3 = wide_3;
            if (value_59(arg_3, (int64 *)(malloc_thunk_3 + 10), value_20) == value_20) {
                value_24 = *(void (**)(uint64, int64 *))(arg_1 + 22952);
                if (value_24) {
                    value_50 = 1;
                    size = malloc_thunk_4;
                    size_8 = value_57;
                    value_24(AT(uint64, arg_1, 22968), &value_50);
                }
            }
            if (pointer_4) {
                value_25 = (void (*)(void *, uint64))pointer_4[3];
                if (value_25)
                    value_25(malloc_thunk_4, *pointer_4);
            } else {
                free_thunk(malloc_thunk_4);
            }
        }
    } else {
        value_23 = (int64 (*)(uint64, uint64, uint64))pointer_4[2];
        if (value_23) {
            malloc_thunk_3 = (char *)value_23(0, value_20 + 10, *pointer_4);
            goto LABEL_109;
        }
    }
LABEL_127:
    value_26 = value_20 + AT(uint64, arg_1, 32264) + 10LL;
    AT(uint64, arg_1, 32264) = value_26;
LABEL_128:
    AT(uint64, arg_1, 32248) = value_26;
LABEL_129:
    frame = drmp3_decode_next_frame_ex((void *)arg_1, arg_1 + 23024, buffer_1, &value_51);
    if (!frame) {
        value_36 = AT(uint64, arg_1, 32336);
        result = 0;
        if (!value_36 || !*pointer_7)
            return result;
        ((void (*)(int64, uint64))*pointer_7)(value_36, AT(uint64, arg_1, 22976));
        return 0;
    }
    value_28 = value_51;
    if (!value_51)
        assert_fail("drmp3_init_internal", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 3286, "pFirstFrameData != ((void *)0)");
    value_29 = buffer_1[0];
    if (buffer_1[0] <= 0)
        assert_fail("drmp3_init_internal", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 3296, "firstFrameInfo.frame_bytes > 0");
    value_30 = value_51 + 4;
    value_31 = frame;
    value_54 = value_51 + 4;
    value_55 = 0;
    value_56 = 8 * buffer_1[0] - 32;
    if ((AT(uint8, value_51, 1) & 1) == 0)
        value_55 = 16;
    if ((int)drmp3_L3_read_side_info(&value_54, &value_50, value_51) >= 0) {
        value_32 = AT(uint64, arg_1, 32352);
        value_33 = value_55 / 8;
        if (value_32 && (value_34 = AT(uint64, arg_1, 32360)) != 0)
            value_35 = value_34 + value_32;
        else
            value_35 = AT(uint64, arg_1, 32320) + AT(uint64, arg_1, 32336);
        value_37 = value_35 - value_28;
        if (value_37 >= value_29)
            value_37 = value_29;
        if (value_37 >= value_33 + 12) {
            pointer_5 = (uint8 *)(value_33 + value_30);
            value_38 = *pointer_5;
            if (value_38 == 73) {
                if (pointer_5[1] != 110 || pointer_5[2] != 102)
                    goto LABEL_153;
                value_40 = pointer_5[3] == 111;
                value_39 = 0;
            } else {
                if (value_38 == 88 && pointer_5[1] == 105 && pointer_5[2] == 110) {
                    value_39 = pointer_5[3] == 103;
                    goto LABEL_154;
                }
            LABEL_153:
                value_39 = 0;
            LABEL_154:
                value_40 = 0;
            }
            if (value_40 || value_39) {
                value_41 = pointer_5[7];
                if ((value_41 & 1) == 0) {
                    pointer_6 = pointer_5 + 8;
                    value_42 = -1;
                    goto LABEL_160;
                }
                if (value_37 >= value_33 + 16) {
                    value_42 = swap_bytes32(*((uint32 *)pointer_5 + 2));
                    pointer_6 = pointer_5 + 12;
                LABEL_160:
                    value_43 = value_31;
                    if ((value_41 & 2) != 0) {
                        if (value_37 >= (uint64)&pointer_6[-value_28 + 4]) {
                            pointer_6 += 4;
                            goto LABEL_163;
                        }
                    } else {
                    LABEL_163:
                        if ((value_41 & 4) != 0) {
                            if (value_37 < (uint64)&pointer_6[-value_28 + 100])
                                goto LABEL_185;
                            pointer_6 += 100;
                        }
                        if ((value_41 & 8) != 0) {
                            if (value_37 < (uint64)&pointer_6[-value_28 + 4])
                                goto LABEL_185;
                            pointer_6 += 4;
                        }
                        if (value_37 >= (uint64)&pointer_6[-value_28 + 1]) {
                            if (*pointer_6) {
                                if (value_37 < (uint64)&pointer_6[-value_28 + 36])
                                    goto LABEL_185;
                                value_44 = (uint8)pointer_6[21];
                                value_45 = (uint8)pointer_6[22] >> 4;
                                value_46 = ((pointer_6[22] & 0xF) << 8) | (uint8)pointer_6[23];
                                value_47 = value_46 < 0x211;
                                value_48 = value_46 - 529;
                                AT(uint32, arg_1, 32284) = 16 * value_44 + value_45 + 529;
                                if (value_47)
                                    value_48 = 0;
                                AT(uint32, arg_1, 32288) = value_48;
                            }
                            if (value_39) {
                                AT(uint32, arg_1, 32304) = 1;
                            } else if (value_40) {
                                AT(uint32, arg_1, 32308) = 1;
                            }
                            if (value_53) {
                                value_49 = *(void (**)(uint64, int128 *))(arg_1 + 22952);
                                if (value_49) {
                                    *(uint64 *)&wide_3 = 4 - (uint32)value_39;
                                    *((uint64 *)&wide_3 + 1) = pointer_5;
                                    value_58 = value_37 - value_33 - 4;
                                    value_49(AT(uint64, arg_1, 22968), &wide_3);
                                    value_43 = value_31;
                                }
                            }
                            AT(uint32, arg_1, 23020) = 0;
                            AT(uint64, arg_1, 32264) = AT(uint64, arg_1, 32248) - AT(uint64, arg_1, 32312);
                            AT(uint8, arg_1, 6152) = 0;
                        }
                    }
                LABEL_185:
                    if (value_42 != -1)
                        AT(uint64, arg_1, 32296) = value_42 * (uint64)value_43;
                }
            }
        }
    }
    AT(uint64, arg_1, 22928) = AT(uint64, arg_1, 23008);
    return 1;
}

// File read callback.
uint64 drmp3__on_read_stdio(FILE *stream, void *ptr_, uint64 arg_1) {
    return fread(ptr_, 1u, arg_1, stream);
}

// File seek callback.
int64 drmp3__on_seek_stdio(void *pointer_1, int arg_1, int arg_2) {
    if (arg_2 != 1)
        arg_2 = 2 * (arg_2 == 2);
    return fseek(pointer_1, arg_1, arg_2) == 0;
}

// File position callback.
int64 drmp3__on_tell_stdio(void *pointer_1, int64 *pointer_2) {
    if (!pointer_1)
        assert_fail("drmp3__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4171, "pFileStdio != ((void *)0)");
    if (!pointer_2)
        assert_fail("drmp3__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4172, "pCursor != ((void *)0)");
    *pointer_2 = ftell(pointer_1);
    return 1;
}

// Allocates with the caller's callbacks or malloc.
void *drmp3__malloc_from_callbacks(void *pointer_1, int64 arg_1) {
    int64 (*value_1)(void *, uint64);
    int64 (*value_2)(uint64, void *, uint64);

    if (!arg_1)
        return (void *)malloc_thunk(pointer_1);
    value_1 = *(int64(**)(void *, uint64))(arg_1 + 8);
    if (value_1)
        return (void *)value_1(pointer_1, *(uint64 *)arg_1);
    value_2 = *(int64(**)(uint64, void *, uint64))(arg_1 + 16);
    if (value_2)
        return (void *)value_2(0, pointer_1, *(uint64 *)arg_1);
    else
        return 0;
}

// ============================================================================
//  Reading And Seeking
// ============================================================================

// Delivers decoded frames, decoding more as needed.
int64 drmp3_read_pcm_frames_raw(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int64 value_1, value_12;
    uint64 value_2, value_3, value_4, value_6, value_7, value_8, value_9, value_10, value_11, value_13, value_14, value_15, value_16;
    bool value_5;

    if (!AT(uint64, arg_1, 22936))
        assert_fail("drmp3_read_pcm_frames_raw", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4330, "pMP3->onRead != ((void *)0)");
    value_1 = 0;
    do {
        if (!arg_2)
            break;
        value_2 = AT(uint64, arg_1, 32240);
        value_3 = AT(uint32, arg_1, 32284);
        value_4 = AT(uint32, arg_1, 23020);
        value_5 = value_3 <= value_2;
        value_6 = value_3 - value_2;
        if (!value_5) {
            if (value_6 >= value_4)
                value_6 = AT(uint32, arg_1, 23020);
            value_2 += value_6;
            LOW32(value_4) = value_4 - value_6;
            AT(uint64, arg_1, 32240) = value_2;
            AT(uint32, arg_1, 23016) += value_6;
            AT(uint32, arg_1, 23020) = value_4;
        }
        value_7 = AT(uint64, arg_1, 32296);
        value_8 = (uint32)value_4;
        if (arg_2 < (uint32)value_4)
            value_8 = arg_2;
        if (value_7 != -1) {
            value_9 = AT(uint32, arg_1, 32288);
            value_5 = value_7 <= value_9;
            value_10 = value_7 - value_9;
            if (!value_5) {
                value_5 = value_10 <= value_2;
                value_11 = value_10 - value_2;
                if (value_5)
                    return value_1;
                if (value_11 < value_8)
                    value_8 = value_11;
            }
        }
        value_12 = AT(uint32, arg_1, 23016);
        if (arg_3) {
            memcpy((void *)(arg_3 + 2 * AT(uint32, arg_1, 22928) * value_1),
                   (void *)(arg_1 + 23024 + 2 * value_12 * AT(uint32, arg_1, 23008)), AT(uint32, arg_1, 22928) * 2LL * (uint32)value_8);
            value_2 = AT(uint64, arg_1, 32240);
            LOW32(value_12) = AT(uint32, arg_1, 23016);
            LOW32(value_4) = AT(uint32, arg_1, 23020);
        }
        value_13 = value_8 + value_2;
        value_1 += value_8;
        arg_2 -= value_8;
        AT(uint64, arg_1, 32240) = value_13;
        AT(uint32, arg_1, 23016) = value_8 + value_12;
        AT(uint32, arg_1, 23020) = value_4 - value_8;
        if (!arg_2)
            break;
        value_14 = AT(uint64, arg_1, 32296);
        if (value_14 != -1) {
            value_15 = AT(uint32, arg_1, 32288);
            value_5 = value_14 <= value_15;
            value_16 = value_14 - value_15;
            if (!value_5 && value_13 >= value_16)
                break;
        }
        if ((uint32)value_4 != (uint32)value_8)
            assert_fail("drmp3_read_pcm_frames_raw", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4392,
                        "pMP3->pcmFramesRemainingInMP3Frame == 0");
    } while ((uint32)drmp3_decode_next_frame_ex((void *)arg_1, arg_1 + 23024, 0, 0));
    return value_1;
}

// Seeks the MP3 to a sample position.
int64 drmp3_seek_to_pcm_frame(int64 arg_1, uint64 arg_2) {
    int64 result, value_2, value_3, value_4, value_8, value_9, value_10, pcm_frames_raw_2, value_17, value_19, pcm_frames_raw, value_30,
        value_31;
    uint64 value_5, value_7, value_11, value_12, value_13, value_14, value_15, value_21, value_25, value_26, value_27, value_28;
    bool value_6, value_18, value_29;
    int drmp3_seek_to_start, value_24;
    uint32 value_16, value_22, value_23, value_32;
    uint8 value_20;
    uint32 (*value_1)(uint64, int64, uint64);
    uint64 *pointer_1;

    result = 0;
    if (arg_1) {
        value_1 = *(uint32(**)(uint64, int64, uint64))(arg_1 + 22944);
        if (value_1) {
            if (!arg_2)
                return drmp3_seek_to_start_of_stream(arg_1);
            value_2 = AT(uint64, arg_1, 32272);
            if (value_2) {
                value_3 = AT(uint32, arg_1, 32280);
                if (AT(uint32, arg_1, 32280)) {
                    value_4 = AT(uint32, arg_1, 32284);
                    value_5 = -1;
                    value_6 = __CFADD__(arg_2, value_4);
                    value_7 = arg_2 + value_4;
                    if (!value_6)
                        value_5 = value_7;
                    if (value_5 >= AT(uint64, value_2, 8)) {
                        value_16 = value_3 - 1;
                        pointer_1 = (uint64 *)(value_2 + 32);
                        value_17 = 1;
                        while (value_3 + value_17 != 2) {
                            --value_17;
                            value_18 = *pointer_1 <= value_5;
                            pointer_1 += 3;
                            if (!value_18) {
                                value_16 = -(int)value_17;
                                break;
                            }
                        }
                        value_10 = *(uint64 *)(value_2 + 24LL * value_16 + 8);
                        value_9 = *(uint16 *)(value_2 + 24LL * value_16 + 18);
                        value_8 = value_2 + 24LL * value_16;
                        value_32 = AT(uint16, value_8, 16);
                    } else {
                        value_8 = arg_1 + 32264;
                        value_9 = 0;
                        value_10 = 0;
                        value_32 = 0;
                    }
                    value_19 = *(uint64 *)value_8;
                    if (*(uint64 *)value_8 > 0x7FFFFFFFu) {
                        value_20 = 0;
                        if (value_1(AT(uint64, arg_1, 22960), 0x7FFFFFFF, 0)) {
                            AT(uint64, arg_1, 32248) = 0x7FFFFFFF;
                            value_21 = value_19 - 0x7FFFFFFF;
                            if ((uint64)(value_19 - 0x7FFFFFFF) < 0x80000000) {
                            LABEL_31:
                                if ((*(uint32(**)(uint64, uint64, int64))(arg_1 + 22944))(AT(uint64, arg_1, 22960), (uint32)value_21, 1)) {
                                    value_30 = value_9;
                                    AT(uint64, arg_1, 32248) += value_21;
                                LABEL_33:
                                    AT(uint64, arg_1, 23016) = 0;
                                    AT(uint64, arg_1, 32240) = 0;
                                    AT(uint64, arg_1, 32312) = 0;
                                    AT(uint32, arg_1, 32344) = 0;
                                    AT(uint8, arg_1, 6152) = 0;
                                    if (value_32) {
                                        value_31 = value_19;
                                        value_22 = 0;
                                        value_23 = 0;
                                        do {
                                            if (!(uint32)drmp3_decode_next_frame_ex((void *)arg_1, arg_1 + 23024, 0, 0))
                                                break;
                                            value_24 = AT(uint32, arg_1, 32292);
                                            ++value_23;
                                            value_22 += value_24 + 1;
                                            if (value_24)
                                                value_23 = 1;
                                        } while (value_22 < value_32);
                                        AT(uint64, arg_1, 23016) = 0;
                                        value_29 = value_22 == value_32;
                                        value_19 = value_31;
                                        if (!value_29) {
                                        LABEL_47:
                                            if ((uint32)drmp3_seek_to_start_of_stream(arg_1) && AT(uint64, arg_1, 22936))
                                                return drmp3_read_pcm_frames_raw(arg_1, arg_2, 0) == arg_2;
                                            return 0;
                                        }
                                        if (value_23 > 1) {
                                        LABEL_42:
                                            value_25 = value_10 - value_30;
                                            pcm_frames_raw = 0;
                                            AT(uint64, arg_1, 32240) = value_25;
                                            value_26 = AT(uint32, arg_1, 32284);
                                            value_6 = value_25 < value_26;
                                            value_27 = value_25 - value_26;
                                            if (value_6)
                                                value_27 = 0;
                                            value_28 = arg_2 - value_27;
                                            if (AT(uint64, arg_1, 22936)) {
                                                pcm_frames_raw = drmp3_read_pcm_frames_raw(arg_1, value_28, 0);
                                                value_28 = arg_2 - value_27;
                                            }
                                            return pcm_frames_raw == value_28;
                                        }
                                    }
                                    if (value_19 == AT(uint64, arg_1, 32264))
                                        goto LABEL_42;
                                    goto LABEL_47;
                                }
                            } else {
                                while ((*(uint32(**)(uint64, int64, int64))(arg_1 + 22944))(AT(uint64, arg_1, 22960), 0x7FFFFFFF, 1)) {
                                    AT(uint64, arg_1, 32248) += 0x7FFFFFFFLL;
                                    value_21 -= 0x7FFFFFFFLL;
                                    if (value_21 < 0x80000000)
                                        goto LABEL_31;
                                }
                            }
                            return 0;
                        }
                    } else {
                        value_20 = 0;
                        if (value_1(AT(uint64, arg_1, 22960), (uint32)value_19, 0)) {
                            value_30 = value_9;
                            AT(uint64, arg_1, 32248) = value_19;
                            goto LABEL_33;
                        }
                    }
                    return value_20;
                }
            }
            value_11 = AT(uint64, arg_1, 32240);
            value_12 = AT(uint32, arg_1, 32284);
            value_13 = 0;
            value_6 = value_11 < value_12;
            value_14 = value_11 - value_12;
            if (!value_6)
                value_13 = value_14;
            result = 1;
            if (arg_2 != value_13) {
                if (arg_2 < value_13) {
                    drmp3_seek_to_start = drmp3_seek_to_start_of_stream(arg_1);
                    result = 0;
                    if (!drmp3_seek_to_start)
                        return result;
                    value_13 = 0;
                }
                value_15 = arg_2 - value_13;
                if (AT(uint64, arg_1, 22936))
                    pcm_frames_raw_2 = drmp3_read_pcm_frames_raw(arg_1, value_15, 0);
                else
                    pcm_frames_raw_2 = 0;
                return pcm_frames_raw_2 == value_15;
            }
        }
    }
    return result;
}

// Returns the MP3 to its first audio byte.
int64 drmp3_seek_to_start_of_stream(int64 arg_1) {
    uint64 value_2;
    uint32 value_3;
    uint32 (*value_1)(uint64, int64, uint64);

    value_1 = *(uint32(**)(uint64, int64, uint64))(arg_1 + 22944);
    if (!value_1)
        assert_fail("drmp3_seek_to_start_of_stream", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4493,
                    "pMP3->onSeek != ((void *)0)");
    value_2 = AT(uint64, arg_1, 32264);
    if (value_2 > 0x7FFFFFFF) {
        value_3 = 0;
        if (value_1(AT(uint64, arg_1, 22960), 0x7FFFFFFF, 0)) {
            for (AT(uint64, arg_1, 32248) = 0x7FFFFFFF;; AT(uint64, arg_1, 32248) += 0x7FFFFFFFLL) {
                value_2 -= 0x7FFFFFFFLL;
                if (value_2 < 0x80000000)
                    break;
                if (!(*(uint32(**)(uint64, int64, int64))(arg_1 + 22944))(AT(uint64, arg_1, 22960), 0x7FFFFFFF, 1))
                    return value_3;
            }
            if ((*(uint32(**)(uint64, uint64, int64))(arg_1 + 22944))(AT(uint64, arg_1, 22960), (uint32)value_2, 1)) {
                AT(uint64, arg_1, 32248) += value_2;
                goto LABEL_12;
            }
        }
    } else {
        value_3 = 0;
        if (value_1(AT(uint64, arg_1, 22960), (uint32)value_2, 0)) {
            AT(uint64, arg_1, 32248) = value_2;
        LABEL_12:
            value_3 = 1;
            AT(uint64, arg_1, 23016) = 0;
            AT(uint64, arg_1, 32240) = 0;
            AT(uint64, arg_1, 32312) = 0;
            AT(uint32, arg_1, 32344) = 0;
            AT(uint8, arg_1, 6152) = 0;
        }
    }
    return value_3;
}

// Refills the input buffer and decodes the next frame.
int64 drmp3_decode_next_frame_ex(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_4, value_5, value_9, value_12, value_18, value_19, value_22, value_23, value_24, value_25, value_26,
        value_28;
    int64 value_31, value_34, value_37, value_40, value_41, value_42, value_43, value_45;
    uint32 value_3, value_8, value_39;
    char value_6, value_7, value_38;
    bool value_10;
    uint64 value_11, value_13, value_16, value_20, value_21, value_27, value_30, value_35, value_36;
    int drmp3dec_decode_frame_2, value_44;
    int128 wide_1;
    char *text_1;
    char *text_2;
    int64 (*value_14)(char *, int64, uint64);
    char *text_3;
    int64 (*value_15)(int64, uint64);
    char *text_4;
    int64 (*value_17)(uint64, char *);
    int64 (*value_29)(uint64, uint64, uint64);
    int64 (*value_32)(uint64, uint64);
    void *pointer_2;
    int64 (*value_33)(uint64, int64);
    void *src;

    *((uint32 *)pointer_1 + 8073) = 0;
    value_1 = *((uint64 *)pointer_1 + 4044);
    if (!value_1 || (value_2 = *((uint64 *)pointer_1 + 4045)) == 0) {
        value_10 = *((uint64 *)pointer_1 + 2867) == 0;
        value_45 = arg_1;
        if (value_10)
            assert_fail("drmp3_decode_next_frame_ex__callbacks", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 2767,
                        "pMP3->onRead != ((void *)0)");
        value_3 = 0;
        if (*((uint32 *)pointer_1 + 8086))
            return value_3;
        value_11 = *((uint64 *)pointer_1 + 4039);
        value_12 = value_45;
        value_43 = arg_2;
        while (1) {
            if (value_11 > 0x3FFF)
                goto LABEL_40;
            text_1 = (char *)*((uint64 *)pointer_1 + 4042);
            if (text_1) {
                memmove(text_1, &text_1[*((uint64 *)pointer_1 + 4041)], value_11);
                text_2 = (char *)*((uint64 *)pointer_1 + 4042);
            } else {
                text_2 = 0;
            }
            *((uint64 *)pointer_1 + 4041) = 0;
            value_13 = *((uint64 *)pointer_1 + 4040);
            if (value_13 <= 0xFFFF) {
                value_14 = (int64 (*)(char *, int64, uint64)) * ((uint64 *)pointer_1 + 2874);
                if (value_14) {
                    text_3 = (char *)value_14(text_2, 0x10000, *((uint64 *)pointer_1 + 2872));
                    if (!text_3)
                        return 0;
                } else {
                    value_15 = (int64 (*)(int64, uint64)) * ((uint64 *)pointer_1 + 2873);
                    value_3 = 0;
                    if (!value_15)
                        return value_3;
                    if (!*((uint64 *)pointer_1 + 2875))
                        return value_3;
                    text_3 = (char *)value_15(0x10000, *((uint64 *)pointer_1 + 2872));
                    if (!text_3)
                        return value_3;
                    if (text_2) {
                        value_16 = value_13;
                        text_4 = text_3;
                        memcpy(text_3, text_2, value_16);
                        (*((void (**)(char *, uint64))pointer_1 + 2875))(text_2, *((uint64 *)pointer_1 + 2872));
                        text_3 = text_4;
                    }
                    value_12 = value_45;
                }
                value_13 = 0x10000;
                text_2 = text_3;
                *((uint64 *)pointer_1 + 4042) = text_3;
                *((uint64 *)pointer_1 + 4040) = 0x10000;
            }
            value_17 = (int64 (*)(uint64, char *)) * ((uint64 *)pointer_1 + 2867);
            if (!value_17)
                goto LABEL_86;
            value_18 = *((uint64 *)pointer_1 + 4039);
            value_19 = *((uint64 *)pointer_1 + 4032);
            value_20 = value_13 - value_18;
            if (value_19 == -1) {
                if (value_13 == value_18)
                    goto LABEL_38;
            } else {
                value_21 = value_19 - *((uint64 *)pointer_1 + 4031);
                if (value_20 >= value_21)
                    value_20 = value_21;
                if (!value_20) {
                    value_13 = *((uint64 *)pointer_1 + 4039);
                LABEL_37:
                    if (!value_13)
                        goto LABEL_68;
                LABEL_38:
                    value_22 = 0;
                    goto LABEL_39;
                }
            }
            value_22 = value_17(*((uint64 *)pointer_1 + 2870), &text_2[value_18]);
            *((uint64 *)pointer_1 + 4031) += value_22;
            value_13 = *((uint64 *)pointer_1 + 4039);
            if (!value_22)
                goto LABEL_37;
        LABEL_39:
            value_11 = value_22 + value_13;
            *((uint64 *)pointer_1 + 4039) = value_11;
        LABEL_40:
            if (value_11 > 0x7FFFFFFF)
                goto LABEL_68;
            value_23 = *((uint64 *)pointer_1 + 4042);
            if (!value_23)
                assert_fail("drmp3_decode_next_frame_ex__callbacks", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 2818,
                            "pMP3->pData != ((void *)0)");
            if (!*((uint64 *)pointer_1 + 4040))
                assert_fail("drmp3_decode_next_frame_ex__callbacks", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 2819,
                            "pMP3->dataCapacity > 0");
            drmp3dec_decode_frame_2 =
                drmp3dec_decode_frame(pointer_1, *((uint64 *)pointer_1 + 4041) + value_23, (uint32)value_11, value_12, &wide_1);
            value_24 = (int)wide_1;
            value_25 = (int)wide_1 + *((uint64 *)pointer_1 + 4041);
            *((uint64 *)pointer_1 + 4041) = value_25;
            value_11 = *((uint64 *)pointer_1 + 4039) - value_24;
            *((uint64 *)pointer_1 + 4039) = value_11;
            if (drmp3dec_decode_frame_2) {
                value_38 = *((uint8 *)pointer_1 + 6153);
                value_3 = 384;
                *((uint32 *)pointer_1 + 5754) = 0;
                value_10 = (~value_38 & 6) == 0;
                value_39 = 0x480u >> ((value_38 & 0xE) == 2);
                if (!value_10)
                    value_3 = value_39;
                *((uint32 *)pointer_1 + 5755) = value_3;
                *((uint64 *)pointer_1 + 2876) = *(uint64 *)((char *)&wide_1 + 4);
                if (value_43) {
                    AT(uint32, value_43, 16) = value_44;
                    *(uint128 *)value_43 = wide_1;
                }
                if (arg_3)
                    *(uint64 *)arg_3 = *((uint64 *)pointer_1 + 4041) + *((uint64 *)pointer_1 + 4042) - value_24;
                return value_3;
            }
            if ((uint32)value_24) {
                if (HIGH32(wide_1))
                    ++*((uint32 *)pointer_1 + 8073);
            } else {
                memmove(*((void **)pointer_1 + 4042), (void *)(*((uint64 *)pointer_1 + 4042) + value_25), value_11);
                *((uint64 *)pointer_1 + 4041) = 0;
                value_26 = *((uint64 *)pointer_1 + 4039);
                value_27 = *((uint64 *)pointer_1 + 4040);
                value_28 = *((uint64 *)pointer_1 + 4042);
                if (value_27 == value_26) {
                    value_29 = (int64 (*)(uint64, uint64, uint64)) * ((uint64 *)pointer_1 + 2874);
                    value_30 = value_27 + 0x10000;
                    if (value_29) {
                        value_31 = value_29(*((uint64 *)pointer_1 + 4042), value_27 + 0x10000, *((uint64 *)pointer_1 + 2872));
                        if (!value_31)
                            return 0;
                    } else {
                        value_32 = (int64 (*)(uint64, uint64)) * ((uint64 *)pointer_1 + 2873);
                        value_3 = 0;
                        if (!value_32)
                            return value_3;
                        if (!*((uint64 *)pointer_1 + 2875))
                            return value_3;
                        src = (void *)*((uint64 *)pointer_1 + 4042);
                        pointer_2 = (void *)value_32(value_27 + 0x10000, *((uint64 *)pointer_1 + 2872));
                        if (!pointer_2)
                            return value_3;
                        value_31 = (int64)pointer_2;
                        if (src) {
                            memcpy(pointer_2, src, value_27);
                            (*((void (**)(void *, uint64))pointer_1 + 2875))(src, *((uint64 *)pointer_1 + 2872));
                        }
                        value_12 = value_45;
                    }
                    *((uint64 *)pointer_1 + 4042) = value_31;
                    *((uint64 *)pointer_1 + 4040) = value_30;
                    value_28 = value_31;
                    value_26 = *((uint64 *)pointer_1 + 4039);
                } else {
                    value_30 = *((uint64 *)pointer_1 + 4040);
                }
                value_33 = (int64 (*)(uint64, int64)) * ((uint64 *)pointer_1 + 2867);
                if (!value_33)
                LABEL_86:
                    assert_fail("drmp3__on_read_clamped", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 2684,
                                "pMP3->onRead != ((void *)0)");
                value_34 = *((uint64 *)pointer_1 + 4032);
                value_35 = value_30 - value_26;
                if (value_34 == -1) {
                    if (value_30 == value_26)
                        goto LABEL_68;
                } else {
                    value_36 = value_34 - *((uint64 *)pointer_1 + 4031);
                    if (value_35 >= value_36)
                        value_35 = value_36;
                    if (!value_35) {
                    LABEL_68:
                        *((uint32 *)pointer_1 + 8086) = 1;
                        return 0;
                    }
                }
                value_37 = value_33(*((uint64 *)pointer_1 + 2870), value_26 + value_28);
                *((uint64 *)pointer_1 + 4031) += value_37;
                if (!value_37)
                    goto LABEL_68;
                value_11 = *((uint64 *)pointer_1 + 4039) + value_37;
                *((uint64 *)pointer_1 + 4039) = value_11;
            }
        }
    }
    value_3 = 0;
    if (!*((uint32 *)pointer_1 + 8086)) {
        value_4 = arg_2;
        value_5 = arg_1;
        if ((uint32)drmp3dec_decode_frame(pointer_1, *((uint64 *)pointer_1 + 4046) + value_1,
                                          (uint32)value_2 - (uint32) * ((uint64 *)pointer_1 + 4046), arg_1, &wide_1)) {
        LABEL_5:
            value_6 = *((uint8 *)pointer_1 + 6153);
            value_3 = 384;
            *((uint32 *)pointer_1 + 5754) = 0;
            value_7 = ~value_6;
            value_8 = 0x480u >> ((value_6 & 0xE) == 2);
            if ((value_7 & 6) != 0)
                value_3 = value_8;
            *((uint32 *)pointer_1 + 5755) = value_3;
            *((uint64 *)pointer_1 + 2876) = *(uint64 *)((char *)&wide_1 + 4);
            if (value_4) {
                AT(uint32, value_4, 16) = value_44;
                *(uint128 *)value_4 = wide_1;
            }
            value_9 = *((uint64 *)pointer_1 + 4046);
            if (arg_3)
                *(uint64 *)arg_3 = value_9 + *((uint64 *)pointer_1 + 4044);
        } else {
            while (1) {
                value_41 = (int)wide_1;
                if ((int)wide_1 <= 0)
                    break;
                if (HIGH32(wide_1))
                    ++*((uint32 *)pointer_1 + 8073);
                value_40 = value_41 + *((uint64 *)pointer_1 + 4046);
                *((uint64 *)pointer_1 + 4046) = value_40;
                *((uint64 *)pointer_1 + 4031) += value_41;
                if ((uint32)drmp3dec_decode_frame(pointer_1, value_40 + *((uint64 *)pointer_1 + 4044),
                                                  (uint32)(*((uint32 *)pointer_1 + 8090) - value_40), value_5, &wide_1))
                    goto LABEL_5;
            }
            value_9 = *((uint64 *)pointer_1 + 4046);
            value_3 = 0;
        }
        value_42 = (int)wide_1;
        *((uint64 *)pointer_1 + 4046) = (int)wide_1 + value_9;
        *((uint64 *)pointer_1 + 4031) += value_42;
    }
    return value_3;
}

// Returns the total number of samples of an MP3.
uint64 drmp3_get_pcm_frame_count(int64 arg_1) {
    uint64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_10, value_11;
    bool value_9;
    uint32 frame;

    if (!arg_1)
        return 0;
    value_1 = AT(uint64, arg_1, 32296);
    if (value_1 != -1) {
        value_2 = AT(uint32, arg_1, 32284);
        value_3 = AT(uint32, arg_1, 32288);
        if (value_1 < value_2)
            value_2 = 0;
        value_4 = value_1 - value_2;
        if (value_4 < value_3)
            value_3 = 0;
        return value_4 - value_3;
    }
    if (!AT(uint64, arg_1, 22944))
        return 0;
    value_6 = AT(uint64, arg_1, 32240);
    value_7 = AT(uint32, arg_1, 32284);
    value_8 = 0;
    value_9 = value_6 < value_7;
    value_10 = value_6 - value_7;
    if (!value_9)
        value_8 = value_10;
    if (!(uint32)drmp3_seek_to_start_of_stream(arg_1))
        return 0;
    value_11 = 0;
    do {
        value_5 = value_11;
        frame = drmp3_decode_next_frame_ex((void *)arg_1, 0, 0, 0);
        value_11 = value_5 + frame;
    } while (frame);
    if (!(uint32)drmp3_seek_to_start_of_stream(arg_1) || !(uint32)drmp3_seek_to_pcm_frame(arg_1, value_8))
        return 0;
    return value_5;
}

// Builds a table of seek points.
int64 drmp3_calculate_seek_points(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result, value_12, value_16, value_18, value_19, value_23, value_24, value_26, value_27, value_28, value_30, value_32;
    uint64 value_1, value_2, value_3, value_4, value_6, value_7, value_8, value_9, value_10, value_11, value_14, value_15, value_17,
        value_20;
    uint64 value_21, value_22, value_29, value_31, value_33;
    bool value_5, value_25;
    int drmp3_seek_to_start, drmp3_seek_to_start_2, next_frame_ex, to_pcm_frame;
    uint32 frame, value_13;
    float amount_1, amount_2, amount_3;
    uint32 *pointer_2;
    uint64 dest[2];
    uint8 src[384];

    result = 0;
    if (pointer_1 != 0 && arg_1 != 0 && arg_2 != 0) {
        value_1 = *(uint32 *)arg_1;
        if (*(uint32 *)arg_1) {
            value_2 = *((uint64 *)pointer_1 + 4030);
            value_3 = *((uint32 *)pointer_1 + 8071);
            result = 0;
            value_4 = 0;
            value_5 = value_2 < value_3;
            value_6 = value_2 - value_3;
            if (!value_5)
                value_4 = value_6;
            if (*((uint64 *)pointer_1 + 2868)) {
                value_32 = arg_1;
                drmp3_seek_to_start = drmp3_seek_to_start_of_stream(pointer_1);
                result = 0;
                if (drmp3_seek_to_start) {
                    value_7 = -2;
                    value_8 = 0;
                    value_33 = value_4;
                    do {
                        value_9 = value_8;
                        frame = drmp3_decode_next_frame_ex(pointer_1, 0, 0, 0);
                        ++value_7;
                        value_8 = value_9 + frame;
                    } while (frame);
                    drmp3_seek_to_start_2 = drmp3_seek_to_start_of_stream(pointer_1);
                    result = 0;
                    if (drmp3_seek_to_start_2) {
                        if (!(uint32)drmp3_seek_to_pcm_frame(pointer_1, value_33))
                            return 0;
                        if (value_7 + 1 <= 0x10) {
                            pointer_2 = (uint32 *)value_32;
                            LOW32(value_7) = 1;
                            *(uint64 *)arg_2 = *((uint64 *)pointer_1 + 4033);
                            AT(uint64, arg_2, 8) = 0;
                            AT(uint32, arg_2, 16) = 0;
                        LABEL_13:
                            *pointer_2 = value_7;
                            return 1;
                        }
                        if (value_7 >= value_1)
                            LOW32(value_7) = value_1;
                        value_10 = (uint32)(value_7 + 1);
                        value_11 = HIGH32(value_9) ? value_9 / value_10 : (uint32)value_9 / (uint32)value_10;
                        value_31 = value_11;
                        if (!(uint32)drmp3_seek_to_start_of_stream(pointer_1))
                            return 0;
                        value_27 = arg_2;
                        if ((uint32)value_7) {
                            value_12 = 0;
                            value_13 = 0;
                            value_14 = 0;
                            value_30 = 0;
                            value_28 = (uint32)value_7;
                            value_15 = 0;
                            amount_3 = 0.0;
                            do {
                                value_20 = value_31 + value_15;
                                value_29 = value_20;
                                if (!value_13 || value_20 >= value_14) {
                                    while (1) {
                                        if (value_13 == 17) {
                                            memmove(dest, src, 0x180u);
                                            value_13 = 16;
                                        }
                                        value_21 = *((uint64 *)pointer_1 + 4031);
                                        value_5 = value_21 < *((uint64 *)pointer_1 + 4039);
                                        value_22 = value_21 - *((uint64 *)pointer_1 + 4039);
                                        if (value_5)
                                            assert_fail("drmp3_calculate_seek_points", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h",
                                                        4891, "pMP3->streamCursor >= pMP3->dataSize");
                                        value_23 = 3LL * value_13;
                                        dest[value_23] = value_22;
                                        dest[value_23 + 1] = value_14;
                                        *(uint64 *)&src[8 * value_23 - 8] = value_12;
                                        next_frame_ex = drmp3_decode_next_frame_ex(pointer_1, 0, 0, 0);
                                        if (!next_frame_ex)
                                            break;
                                        amount_1 = (float)*((uint32 *)pointer_1 + 5753) / (float)*((uint32 *)pointer_1 + 5733);
                                        if (amount_1 <= 0.0)
                                            assert_fail("drmp3__accumulate_running_pcm_frame_count",
                                                        "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h", 4802, "srcRatio > 0");
                                        amount_2 = (float)next_frame_ex / amount_1;
                                        value_12 += (uint32)(*((uint32 *)pointer_1 + 8073) + 1);
                                        value_24 = (uint32)(int64)(float)(amount_2 + amount_3);
                                        value_14 += value_24;
                                        ++value_13;
                                        amount_3 = (float)(amount_2 + amount_3) - (float)value_24;
                                        if (value_13 && value_29 < value_14)
                                            goto LABEL_23;
                                    }
                                    if (!value_13)
                                        assert_fail("drmp3_calculate_seek_points", "../tools/airplay_rx/../../vendor/dr_libs/dr_mp3.h",
                                                    4907, "mp3FrameInfoCount > 0");
                                }
                            LABEL_23:
                                value_16 = value_27;
                                value_17 = value_29;
                                value_18 = 3 * value_30;
                                value_19 = value_30 + 1;
                                *(uint64 *)(value_27 + 8 * value_18) = dest[0];
                                *(uint64 *)(value_16 + 8 * value_18 + 8) = value_17;
                                value_30 = value_19;
                                *(uint16 *)(value_16 + 8 * value_18 + 16) = *((uint32 *)&value_26 + 6 * value_13 - 6) - value_26;
                                value_15 = value_17;
                                *(uint16 *)(value_16 + 8 * value_18 + 18) = value_17 - LOW16(dest[3 * value_13 - 2]);
                            } while (value_19 != value_28);
                        }
                        if ((uint32)drmp3_seek_to_start_of_stream(pointer_1)) {
                            to_pcm_frame = drmp3_seek_to_pcm_frame(pointer_1, value_33);
                            pointer_2 = (uint32 *)value_32;
                            value_25 = to_pcm_frame == 0;
                            result = 0;
                            if (!value_25)
                                goto LABEL_13;
                        } else {
                            return 0;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Frame Decoding
// ============================================================================

// Decodes one MPEG audio frame.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/mp3.s.
int64 drmp3dec_decode_frame(char *text_1, uint8 *pointer_1, int arg_1, int64 arg_2, uint32 *pointer_2) {
    int value_1, value_3, value_11, value_12, value_13, value_16, value_17, value_23, value_24, value_25, value_26, value_27, value_30,
        value_36;
    int value_39, value_43, value_49, value_50, value_52, value_53, value_54, value_56, read_side_info, value_59, value_60,
        read_side_info_2, value_61, value_64;
    int value_66, value_67, value_79, value_89, value_95, value_96, value_97, value_99, value_101, value_103, value_104, value_105,
        value_109, value_110;
    int value_116, value_130, value_131, value_134, value_135, value_136, value_137, value_139, value_146, value_147, value_148, value_149,
        value_150, value_153;
    int value_154, value_156, value_161, value_162, value_164, value_165, value_166, value_168, value_169, value_174, value_176, value_177,
        value_179, value_181;
    int value_182, value_187, value_189, value_190, value_191, value_196, value_197, value_199, value_200, value_207, value_212, value_213,
        value_215, value_216;
    int value_218, value_220, value_223, value_226, value_240, value_264, value_265, value_266, value_280, value_283, value_285, value_293,
        value_295, value_297;
    int value_299, value_303, value_305, value_309, value_315, value_316, value_321, value_325, value_343, value_348, value_351, value_361,
        value_364, value_367;
    int value_370, value_371, value_372, value_374, value_376, value_377, value_380, value_384, value_391, value_395, value_396, value_397,
        value_398, value_399;
    int value_407, value_414, value_415, value_416, value_419, value_423, value_427, value_429, value_430, value_431, value_432,
        read_side_info_4, value_433, value_453;
    int value_454;
    int64 value_2, value_4, value_38, result, value_55, read_side_info_3, value_65, value_68, value_69, value_70, value_71, value_72,
        value_73, value_75;
    int64 value_76, value_78, value_98, value_102, value_107, value_111, value_114, value_115, value_117, value_127, value_128, value_133,
        i, value_138;
    int64 value_142, value_143, value_145, value_157, value_158, value_159, value_170, value_171, value_172, value_175, value_183,
        value_184, value_185, value_188;
    int64 value_192, value_193, value_194, value_205, value_208, value_210, value_211, value_217, j, value_225, value_227, value_228,
        value_233, value_234;
    int64 value_236, value_237, value_242, value_244, value_245, value_248, value_249, value_250, value_252, value_253, value_258,
        value_259, value_260, value_262;
    int64 value_263, value_268, value_270, value_271, value_272, value_275, value_291, value_292, value_298, value_300, value_302,
        value_306, value_308, value_310;
    int64 value_311, value_314, value_319, value_322, value_324, value_326, value_327, value_330, value_331, value_333, value_337,
        value_341, value_345, value_353;
    int64 value_358, value_362, value_365, value_366, value_369, value_373, value_378, value_382, value_383, value_386, value_387,
        value_388, value_400, value_402;
    int64 value_405, value_406, value_408, value_413, value_417, value_428, value_435, value_438, value_439, value_442, value_447,
        value_448, value_449, value_450;
    int64 value_451, value_452, n, value_455, value_456, dest;
    uint32 value_5, value_7, value_8, value_10, value_19, value_22, value_35, value_37, value_44, value_46, value_47, value_48, value_57,
        value_63;
    uint32 value_77, value_80, value_81, value_82, value_83, value_84, value_85, value_86, value_87, value_88, value_108, value_112,
        value_118, value_119;
    uint32 value_122, value_123, value_124, value_132, value_141, value_144, value_151, value_152, value_155, value_160, value_163,
        value_167, value_173, value_180;
    uint32 value_186, value_195, value_198, value_201, value_202, value_203, value_204, value_206, value_224, value_231, value_239,
        value_256, value_257, value_267;
    uint32 value_273, value_276, value_278, value_279, value_281, value_284, value_287, value_288, value_289, value_301, value_304,
        value_307, value_312, value_313;
    uint32 value_320, value_323, value_328, value_329, value_336, value_338, value_342, value_344, value_346, value_349, value_350,
        value_352, value_354, value_356;
    uint32 value_359, value_379, value_381, value_385, value_389, value_390, value_392, value_393, value_394, value_401, value_403,
        value_409, value_410, value_411;
    uint32 value_412, value_418, value_436;
    char value_6, value_21, value_28, value_31, value_33, value_40, value_45, value_100, value_140, value_229, value_230, value_235,
        value_255, value_269;
    char value_286, value_296, value_317, value_332, value_334, value_335, value_339, value_340, value_347, value_355, value_357, value_360,
        value_420, value_424;
    char value_425, value_426, value_434, value_440, value_443, value_444, value_445, value_446, value_457, value_458, value_459;
    bool value_9, value_41, value_42, value_51, value_74, value_120, value_219, value_238, value_290, value_421, value_422;
    uint8 value_14, value_15, value_18, value_20, value_32, value_34, value_90, value_232, value_261, value_282, value_460;
    uint64 value_29, value_58, value_62, value_91, value_92, value_93, value_94, value_121, value_125, value_126, value_129, value_214,
        value_221, value_222;
    uint64 value_241, value_243, value_251, value_254, value_274, value_277, value_294, value_363;
    Vec128 vector_1, vector_2, vector_4, vector_7, vector_21, vector_26, vector_27, vector_28, vector_29, vector_30, vector_32, vector_33,
        vector_34, vector_46;
    Vec128 vector_58, vector_70, vector_82, vector_94, vector_95, vector_96, vector_97, vector_98, vector_99, vector_100, vector_200;
    Vec256 vector_3, vector_5, vector_6, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec256 vector_19, vector_20, vector_22, vector_23, vector_24, vector_25, vector_31, vector_35, vector_36, vector_37, vector_38,
        vector_39, vector_40, vector_41;
    Vec256 vector_42, vector_43, vector_44, vector_45, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec256 vector_57, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68,
        vector_69, vector_71, vector_72;
    Vec256 vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_83, vector_84,
        vector_85, vector_86, vector_87;
    Vec256 vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_153, vector_154, vector_155, vector_156, vector_157,
        vector_158, vector_159, vector_160;
    Vec256 vector_161, vector_162, vector_163, vector_164, vector_165, vector_166, vector_167, vector_168, vector_169, vector_170,
        vector_171, vector_172, vector_173, vector_174;
    Vec256 vector_175, vector_179, vector_180, vector_181, vector_182, vector_183, vector_184, vector_185, vector_186, vector_187,
        vector_188, vector_189, vector_190, vector_191;
    Vec256 vector_192, vector_193, vector_194, vector_195, vector_196;
    uint32 value_106, value_318, value_375;
    int32 value_113, value_209, value_246, value_247, value_404;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_10, wide_11, wide_12, wide_13, wide_14, wide_15;
    int128 wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_33, wide_34, wide_35;
    int128 wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42, wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49;
    int128 wide_50, wide_57, wide_58, wide_59, wide_60, wide_61, wide_62, wide_63, wide_64, wide_65, wide_66, wide_67, wide_68, wide_69;
    int128 wide_70, wide_71, wide_72, wide_73, wide_74, wide_81, wide_82, wide_83, wide_84, wide_85, wide_86, wide_87, wide_88, wide_89;
    int128 wide_90, wide_91, wide_92, wide_93, wide_94, wide_95, wide_96, wide_97, wide_98, wide_105, wide_106, wide_107, wide_108,
        wide_109;
    int128 wide_110, wide_111, wide_112, wide_113, wide_114, wide_115, wide_116, wide_117, wide_118, wide_119, wide_120, wide_121, wide_122,
        wide_129;
    int128 wide_130, wide_131, wide_132, wide_133, wide_134, wide_135, wide_136, wide_137, wide_138, wide_139, wide_140, wide_141, wide_142,
        wide_143;
    int128 wide_144, wide_145, wide_147, wide_148, wide_149, wide_150, wide_151, wide_152, wide_153, wide_154, wide_155, wide_157, wide_158,
        wide_159;
    int128 wide_160, wide_161, wide_162, wide_163, wide_164, wide_165, wide_167, wide_168, wide_169, wide_170, wide_171, wide_172, wide_173,
        wide_174;
    int128 wide_175;
    uint128 wide_9, wide_27, wide_28, wide_29, wide_30, wide_31, wide_32, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56, wide_75;
    uint128 wide_76, wide_77, wide_78, wide_79, wide_80, wide_99, wide_100, wide_101, wide_102, wide_103, wide_104, wide_123, wide_124,
        wide_125;
    uint128 wide_126, wide_127, wide_128, wide_146, wide_156, wide_166, wide_176;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28;
    float amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39,
        amount_40, amount_41, amount_42;
    float amount_43, amount_44, amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53,
        amount_54, amount_55, amount_56;
    float amount_57, amount_58, amount_59, amount_60, amount_61;
    BOOL value_178;
    Vec128 vector_101, vector_102, vector_103, vector_104, vector_111, vector_112, vector_113, vector_118, vector_119, vector_120,
        vector_121, vector_122, vector_123, vector_124;
    Vec128 vector_125, vector_126, vector_127, vector_128, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134,
        vector_135, vector_136, vector_137, vector_138;
    Vec128 vector_139, vector_140, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_199;
    Vec256 vector_105, vector_106, vector_107, vector_108, vector_109, vector_110, vector_114, vector_115, vector_116, vector_117,
        vector_141, vector_142, vector_149, vector_150;
    Vec256 vector_151, vector_152, vector_176, vector_177, vector_178, vector_197, vector_198, vector_201, vector_202, vector_203;
    int8 value_368;
    int16 value_437;
    int value_441;
    uint8 *pointer_3;
    uint32 *pointer_4;
    uint8 *pointer_5;
    char *text_2;
    uint32 *pointer_6;
    void *pointer_7;
    char *text_3;
    char *text_4;
    int64 *p_dest;
    char *text_5;
    uint8 *pointer_8;
    uint8 *pointer_9;
    float *pointer_10;
    int64 *pointer_11;
    uint64 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    char *text_6;
    uint8 *pointer_16;
    char *text_7;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    uint8 *pointer_21;
    uint8 *pointer_22;
    char *text_8;
    float *pointer_23;
    uint8 **pointer_24;
    char *text_9;
    char *text_10;
    uint8 *pointer_25;
    char *text_11;
    char *text_12;
    char *text_13;
    uint8 *pointer_26;
    char *text_14;
    int *pointer_27;
    char *text_15;
    int *pointer_28;
    char *text_16;
    Vec128 *pointer_29;
    char *text_17;
    uint8 *pointer_30;
    uint8 *pointer_31;
    char *text_18;
    uint8 *pointer_32;
    uint8 *pointer_33;
    char *text_19;
    uint8 *pointer_34;
    char *text_20;
    char *text_21;
    uint8 *pointer_35;
    uint8 *pointer_36;
    uint8 *pointer_37;
    Vec256 *pointer_38;
    int64 *pointer_39;
    char *s;
    char *text_22;
    uint8 *pointer_40;
    uint8 *pointer_41;
    float *pointer_42;
    void *pointer_43;
    char *text_23;
    uint8 *pointer_44;
    uint8 *pointer_45;
    uint32 *pointer_46;
    void *src;
    void *pointer_47;
    int64 *pointer_48;
    char *text_24;
    void *pointer_49;
    void *pointer_50;
    char *text_25;
    uint8 buffer_1[11];
    uint8 buffer_2[64];
    uint8 buffer_3[134];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_106);
    value_1 = arg_1;
    value_449 = arg_2;
    pointer_46 = pointer_2;
    AT(uint128, text_1, 22894) = 0u;
    AT(uint128, text_1, 22910) = 0u;
    *((uint128 *)text_1 + 1430) = 0u;
    *((uint128 *)text_1 + 1431) = 0u;
    *((uint128 *)text_1 + 1428) = 0u;
    *((uint128 *)text_1 + 1429) = 0u;
    pointer_2[3] = 0;
    if (arg_1 < 5) {
        memset(text_1, 0, 0x5990u);
    LABEL_87:
        LOW32(value_4) = value_1;
        goto LABEL_88;
    }
    pointer_3 = pointer_1;
    s = text_1;
    if (text_1[6152] != -1)
        goto LABEL_4;
    if (*pointer_1 != 0xFF)
        goto LABEL_4;
    value_44 = (uint8)pointer_1[1];
    value_45 = pointer_1[1] & 6;
    if (!value_45)
        goto LABEL_4;
    if ((value_44 & 0xFE) != 226 && (~(uint8)value_44 & 0xF0) != 0)
        goto LABEL_4;
    value_46 = (uint8)pointer_3[2];
    if ((~pointer_3[2] & 0xF0) == 0 || (value_46 & 0xC) == 0xC || (uint8)(value_44 ^ text_1[6153]) > 1u ||
        (((uint8)value_46 ^ (uint8)text_1[6154]) & 0xC) != 0 || (uint8)text_1[6154] < 0x10u != (uint8)value_46 < 0x10u) {
        goto LABEL_4;
    }
    value_47 = 384;
    if ((~(uint8)value_44 & 6) != 0)
        value_47 = 0x480u >> ((value_44 & 0xE) == 2);
    LOW32(value_4) = 0;
    value_48 = 250 * value_47 * mp3_data_3481270[45 * ((value_44 >> 3) & 1) - 15 + 15 * ((value_44 >> 1) & 3) + (value_46 >> 4)] /
               (*(uint32 *)((char *)mp3_data_348125c + (value_46 & 0xC)) >> ((value_44 & 8) == 0) >> ((value_44 & 0x10) == 0));
    value_49 = 0;
    value_50 = value_48 & 0x7FFFFFC;
    value_51 = value_45 == 6;
    if (!value_51)
        value_50 = value_48;
    if (!value_50)
        value_50 = *((uint32 *)text_1 + 1537);
    LOW8(value_49) = value_51;
    value_52 = 3 * value_49 + 1;
    if ((value_46 & 2) == 0)
        value_52 = 0;
    value_53 = value_50 + value_52;
    if (value_53 == value_1) {
        value_13 = value_1;
        goto LABEL_109;
    }
    value_13 = value_53;
    if (value_53 + 4 > value_1)
        goto LABEL_4;
    if (pointer_3[value_53] != 0xFF)
        goto LABEL_4;
    value_419 = (uint8)pointer_3[value_53 + 1];
    value_420 = pointer_3[value_53 + 1];
    value_421 = (~(uint8)value_419 & 0xF0) != 0;
    value_422 = (value_419 & 0xFFFFFFFE) != 226;
    if ((value_420 & 6) == 0 || value_422 && value_421 || (uint8)(value_420 ^ value_44) > 1u ||
        (value_423 = (uint8)pointer_3[value_53 + 2], (value_423 & 0xFFFFFFF0) == 0xF0) || (value_423 & 0xC) == 0xC ||
        (value_424 = (uint8)value_46 < 0x10u, value_425 = value_423 ^ value_46, value_426 = (uint8)value_423 < 0x10u,
         (value_425 & 0xC) != 0) ||
        value_426 != value_424 || !value_13) {
    LABEL_4:
        memset(text_1, 0, 0x5990u);
        value_2 = (uint32)(value_1 - 4);
        value_3 = 8;
        value_4 = 0;
        pointer_45 = pointer_3;
        value_431 = value_1;
        value_439 = (uint32)value_1;
        value_435 = value_2;
        while (1) {
            if (*pointer_3 == 0xFF) {
                value_5 = (uint8)pointer_3[1];
                value_6 = pointer_3[1] & 6;
                if (value_6) {
                    if ((pointer_3[1] & 0xFE) == 226 || (~(uint8)value_5 & 0xF0) == 0) {
                        value_7 = (uint8)pointer_3[2];
                        if ((~pointer_3[2] & 0xF0) != 0 && (value_7 & 0xC) != 0xC)
                            break;
                    }
                }
            }
        LABEL_6:
            ++value_4;
            ++pointer_3;
            ++value_3;
            if (value_4 == value_2)
                goto LABEL_87;
        }
        value_8 = 250 * (0x480u >> ((value_5 & 0xE) == 2));
        if ((~(uint8)value_5 & 6) == 0)
            value_8 = 96000;
        value_9 = 0;
        value_10 = mp3_data_3481270[45 * ((value_5 >> 3) & 1) - 15 + 15 * ((value_5 >> 1) & 3) + (value_7 >> 4)] * value_8 /
                   (*(uint32 *)((char *)mp3_data_348125c + (value_7 & 0xC)) >> ((value_5 & 8) == 0) >> ((value_5 & 0x10) == 0));
        value_11 = value_10 & 0x7FFFFFC;
        if (value_6 != 6)
            value_11 = value_10;
        value_12 = 3 * (value_6 == 6) + 1;
        if ((value_7 & 2) == 0)
            value_12 = 0;
        value_427 = value_11 + value_12;
        if (value_11) {
            text_1 = s;
        LABEL_20:
            if (value_9) {
            LABEL_77:
                value_1 = value_431;
                value_13 = value_427;
                goto LABEL_82;
            }
            value_13 = value_427;
            if (value_427 + (int)value_4 > value_431) {
                value_1 = value_431;
                goto LABEL_82;
            }
            LOW32(pointer_44) = value_427 + value_4;
            value_14 = pointer_3[2];
            value_15 = pointer_3[1];
            value_16 = 0;
            value_17 = 0;
            vector_199.m128_i8[0] = value_15;
            value_18 = value_14;
            while (1) {
                value_19 = 0x480u >> ((value_15 & 0xE) == 2);
                if ((~value_15 & 6) == 0)
                    value_19 = 384;
                value_20 = value_18;
                value_21 = ~value_15;
                value_22 = 250 * value_19 *
                           mp3_data_3481270[45 * ((value_15 >> 3) & 1) - 15 + 15 * ((value_15 >> 1) & 3) + (value_18 >> 4)] /
                           (mp3_data_348125c[(value_18 >> 2) & 3] >> ((value_15 & 8) == 0) >> ((value_15 & 0x10) == 0));
                value_23 = 0;
                value_24 = value_22 & 0x7FFFFFC;
                if ((value_21 & 6) != 0)
                    value_24 = value_22;
                LOW8(value_23) = (value_21 & 6) == 0;
                value_25 = value_16;
                value_26 = 3 * value_23 + 1;
                if (!value_24)
                    value_24 = value_11;
                if ((value_20 & 2) == 0)
                    value_26 = 0;
                value_27 = value_25 + value_26;
                if (value_439 - value_4 < value_24 + value_27 + 4 ||
                    (value_16 = value_24 + value_27, (value_28 = pointer_3[value_16]) == 0) && !pointer_3[value_16 + 1] &&
                        !pointer_3[value_16 + 2] && !pointer_3[value_16 + 3] ||
                    value_431 - value_16 - (uint32)value_4 == 128 &&
                        !(*(uint16 *)&pointer_3[value_16] ^ 0x4154 | (uint8)pointer_3[value_16 + 2] ^ 0x47)) {
                    text_1 = s;
                    value_1 = value_431;
                    value_13 = value_427;
                    value_2 = value_435;
                    if (!value_17)
                        goto LABEL_82;
                LABEL_85:
                    value_54 = value_13 + value_4;
                    goto LABEL_107;
                }
                if (value_28 != -1)
                    break;
                value_15 = pointer_3[value_16 + 1];
                if ((value_15 & 6) == 0)
                    break;
                text_1 = s;
                if ((pointer_3[value_16 + 1] & 0xFE) != 226 && (~value_15 & 0xF0) != 0)
                    goto LABEL_80;
                value_18 = pointer_3[value_16 + 2];
                value_2 = value_435;
                if ((~value_18 & 0xF0) == 0 || (value_18 & 0xC) == 0xC || (uint8)(vector_199.m128_i8[0] ^ value_15) > 1u)
                    goto LABEL_77;
                if (((value_14 ^ value_18) & 0xC) != 0)
                    break;
                text_1 = s;
                if (value_18 < 0x10u != value_14 < 0x10u)
                    goto LABEL_80;
                if (--value_17 == -10) {
                    value_1 = value_431;
                    value_13 = value_427;
                    value_54 = (int)pointer_44;
                LABEL_107:
                    pointer_3 = pointer_45;
                    if (value_13 && value_54 <= value_1)
                        goto LABEL_109;
                LABEL_88:
                    *pointer_46 = value_4;
                    return 0;
                }
            }
            text_1 = s;
        LABEL_80:
            value_1 = value_431;
            value_13 = value_427;
            value_2 = value_435;
        LABEL_82:
            if (!value_4 && value_13 == value_1) {
                value_13 = value_1;
                goto LABEL_85;
            }
            *((uint32 *)text_1 + 1537) = 0;
            goto LABEL_6;
        }
        text_1 = s;
        value_29 = 4;
        value_30 = value_3;
        while (1) {
            if ((int)value_2 <= value_30)
                goto LABEL_77;
            value_11 = 0;
            if (pointer_3[value_29] == 0xFF) {
                value_31 = pointer_3[value_29 + 1];
                if ((value_31 & 6) != 0 && ((pointer_3[value_29 + 1] & 0xFE) == 226 || (~value_31 & 0xF0) == 0)) {
                    value_32 = pointer_3[value_29 + 2];
                    if ((~value_32 & 0xF0) != 0 && (value_32 & 0xC) != 0xC) {
                        value_33 = pointer_3[1];
                        if ((uint8)(value_31 ^ value_33) > 1u)
                            goto LABEL_67;
                        value_34 = pointer_3[2];
                        if (((value_32 ^ value_34) & 0xC) != 0 || value_34 < 0x10u != value_32 < 0x10u)
                            goto LABEL_67;
                        value_11 = 0;
                        value_35 = (~value_33 & 6) != 0 ? -1 : 0xFFFFFFFC;
                        if ((value_34 & 2) == 0)
                            value_35 = 0;
                        value_36 = 3 * ((value_31 & 6) == 6) + 1;
                        if ((value_32 & 2) == 0)
                            value_36 = 0;
                        value_37 = value_35 + value_36;
                        if ((int)(value_30 + value_37 + 4) > value_431)
                            goto LABEL_67;
                        value_38 = (uint32)value_29 + value_37;
                        if (pointer_3[value_38 + value_29] != 0xFF)
                            goto LABEL_67;
                        value_39 = (uint8)pointer_3[value_38 + 1 + value_29];
                        value_40 = pointer_3[value_38 + 1 + value_29];
                        value_41 = (~(uint8)value_39 & 0xF0) != 0;
                        value_42 = (value_39 & 0xFFFFFFFE) != 226;
                        if ((value_40 & 6) != 0 && (!value_42 || !value_41)) {
                            value_2 = value_435;
                            if ((uint8)(value_40 ^ value_33) <= 1u) {
                                value_43 = (uint8)pointer_3[value_38 + 2 + value_29];
                                if ((value_43 & 0xFFFFFFF0) != 0xF0 && (value_43 & 0xC) != 0xC &&
                                    value_34 < 0x10u == (uint8)value_43 < 0x10u) {
                                    text_1 = s;
                                    if (((value_34 ^ (uint8)value_43) & 0xC) == 0) {
                                        value_11 = value_29 + value_35;
                                        *((uint32 *)s + 1537) = value_29 + value_35;
                                        value_427 = value_29;
                                    }
                                    goto LABEL_51;
                                }
                            }
                        LABEL_67:
                            text_1 = s;
                            goto LABEL_51;
                        }
                        text_1 = s;
                        value_2 = value_435;
                    }
                }
            }
        LABEL_51:
            value_9 = value_11 == 0;
            if (!value_11) {
                value_30 += 2;
                value_290 = value_29++ < 0x8FF;
                if (value_290)
                    continue;
            }
            goto LABEL_20;
        }
    }
LABEL_109:
    value_55 = (int)value_4;
    pointer_4 = pointer_46;
    LOW32(value_428) = 0;
    *((uint32 *)text_1 + 1538) = *(uint32 *)&pointer_3[(int)value_4];
    *pointer_4 = value_4 + value_13;
    pointer_4[1] = (pointer_3[(int)value_4 + 3] < 0xC0u) + 1;
    pointer_4[2] = *(uint32 *)((char *)mp3_data_348125c + (pointer_3[(int)value_4 + 2] & 0xC)) >>
                   ((pointer_3[(int)value_4 + 1] & 8) == 0) >> ((pointer_3[(int)value_4 + 1] & 0x10) == 0);
    value_56 = ((uint8)pointer_3[(int)value_4 + 1] >> 1) & 3;
    pointer_4[3] = 4 - value_56;
    value_57 = (uint8)pointer_3[(int)value_4 + 1];
    value_432 = 8 * value_13 - 32;
    pointer_4[4] =
        2 * mp3_data_3481270[45 * ((value_57 >> 3) & 1) - 15 + 15 * ((value_57 >> 1) & 3) + ((uint8)pointer_3[(int)value_4 + 2] >> 4)];
    value_452 = (int64)&pointer_3[(int)value_4 + 4];
    value_453 = 0;
    value_454 = value_432;
    value_58 = (uint8)pointer_3[(int)value_4 + 1];
    if ((value_58 & 1) == 0) {
        value_453 = 16;
        LOW32(value_428) = 16;
    }
    pointer_5 = &pointer_3[(int)value_4];
    if ((uint8)value_56 == 1) {
        *(uint64 *)vector_203.m256_f32 = text_1 + 9504;
        read_side_info = drmp3_L3_read_side_info(&value_452, text_1 + 9504, &pointer_3[(int)value_4], 0.0);
        if (read_side_info < 0 || (value_59 = value_453, value_454 < value_453)) {
            s[6152] = 0;
            return 0;
        }
        *(uint64 *)vector_202.m256_f32 = pointer_5;
        read_side_info_4 = read_side_info;
        read_side_info_2 = *((uint32 *)s + 1536);
        value_61 = read_side_info_2 - read_side_info;
        if (read_side_info_2 >= read_side_info)
            read_side_info_2 = read_side_info;
        value_62 = (uint32)(value_454 - value_453) >> 3;
        read_side_info_3 = read_side_info_2;
        memcpy(s + 6688, &s[(value_61 & ~(value_61 >> 31)) + 6156], read_side_info_2);
        memcpy(&s[read_side_info_3 + 6688], (void *)(value_452 + value_59 / 8), value_62);
        *((uint64 *)s + 834) = s + 6688;
        *((uint32 *)s + 1670) = 0;
        text_2 = s;
        pointer_49 = s + 6688;
        value_63 = 8 * (value_62 + read_side_info_3);
        *((uint32 *)s + 1671) = value_63;
        value_64 = *((uint32 *)s + 1536);
        LOW8(n) = value_64 >= read_side_info_4;
        value_65 = 0;
        if (!value_449 || value_64 < read_side_info_4)
            goto LABEL_437;
        vector_1.m128i_i32[0] = -32;
        vector_1.m128i_i32[1] = -32;
        vector_1.m128i_i32[2] = -32;
        vector_1.m128i_i32[3] = -32;
        pointer_6 = pointer_46;
        pointer_7 = s + 9632;
        value_66 = 0;
        text_24 = s + 22848;
        text_23 = s + 9632;
        pointer_43 = s + 14240;
        pointer_47 = s + 11936;
        src = s + 14400;
        *(uint64 *)vector_201.m256_f32 = s + 2304;
        value_67 = (uint32)s + 22887;
        pointer_50 = s + 22887;
        LOW8(value_67) = 1;
        vector_200 = vector_1;
        while (1) {
            LOW32(pointer_48) = value_67;
            memset(pointer_7, 0, 0x1200u);
            value_69 = (int)pointer_6[1];
            vector_2 = vector_200;
            vector_3 = (Vec256)mp3_block_aeb880;
            vector_4 = (Vec128)mp3_block_ab67b0;
            vector_5 = (Vec256)mp3_block_ae8ae0;
            vector_6 = (Vec256)mp3_block_aec100;
            vector_7 = (Vec128)mp3_block_ab6790;
            text_3 = s;
            value_450 = value_69;
            value_70 = *(uint64 *)vector_203.m256_f32 + 32LL * (int)value_69 * value_66;
            value_447 = value_70;
            if (value_69 > 0) {
                LOW32(value_71) = *((uint32 *)s + 1670);
                value_72 = 0;
                while (1) {
                    value_451 = value_72;
                    value_74 = *(uint8 *)(value_70 + 32 * value_72 + 18) == 0;
                    value_75 = value_70 + 32 * value_72;
                    value_76 = AT(uint16, value_75, 8);
                    pointer_44 = (uint8 *)value_75;
                    value_440 = AT(uint8, value_75, 29);
                    text_22 = (char *)&mp3_data_3481610 + 28 * (AT(uint8, value_75, 17) == 0) + 27 * !value_74 + !value_74;
                    if ((text_3[6153] & 8) != 0) {
                        value_89 = AT(uint8, value_75, 31);
                        value_90 = mp3_data_ab6970[AT(uint16, value_75, 12)];
                        value_443 = value_90 >> 2;
                        value_444 = value_90 >> 2;
                        value_445 = value_90 & 3;
                        value_446 = value_90 & 3;
                    } else {
                        value_77 = AT(uint16, value_75, 12);
                        value_78 = 0;
                        value_79 = value_77 >> ((value_72 != 0) & ((uint8)(text_3[6155] & 0x10) >> 4));
                        if (((value_72 != 0) & ((uint8)(text_3[6155] & 0x10) >> 4)) != 0)
                            value_78 = 12;
                        do {
                            value_80 = mp3_data_3481670[value_78 + 2];
                            value_81 = mp3_data_3481670[value_78 + 3];
                            value_82 = mp3_data_3481670[value_78 + 1];
                            value_83 = mp3_data_3481670[value_78];
                            value_84 = value_79;
                            value_78 += 4;
                            value_85 = value_81 * value_80;
                            value_86 = value_82 * value_81 * value_80;
                            value_79 -= value_83 * value_86;
                        } while (value_79 >= 0);
                        value_87 = value_84 / value_81 % value_80;
                        value_88 = value_84 / value_86 % value_83;
                        text_22 += (uint32)value_78 & 0xFFFFFFFC;
                        value_72 = value_451;
                        value_446 = value_84 % value_81;
                        value_89 = -16;
                        value_445 = value_87;
                        value_444 = value_84 / value_85 % value_82;
                        value_443 = value_88;
                    }
                    text_4 = &text_24[39 * value_72];
                    value_91 = 0;
                    p_dest = &dest;
                    value_448 = value_76 + (int)value_71;
                    do {
                        value_94 = (uint8)text_22[value_91];
                        if (!text_22[value_91])
                            break;
                        value_433 = value_89;
                        if ((value_89 & 8) != 0) {
                            value_92 = value_91;
                            memcpy(p_dest, text_4, value_94);
                            vector_7 = (Vec128)mp3_block_ab6790;
                            vector_6 = (Vec256)mp3_block_aec100;
                            vector_5 = (Vec256)mp3_block_ae8ae0;
                            vector_4 = (Vec128)mp3_block_ab67b0;
                            vector_3 = (Vec256)mp3_block_aeb880;
                            vector_2 = vector_200;
                            value_93 = value_92;
                        } else {
                            value_95 = (uint8) * (&value_443 + value_91);
                            text_5 = s;
                            vector_199.m128_u64[0] = value_91;
                            if (value_95) {
                                value_96 = value_95 + 7;
                                value_97 = ~(-1 << value_95);
                                if (value_89 >= 0)
                                    value_97 = -1;
                                value_98 = 0;
                                do {
                                    value_101 = *((uint32 *)text_5 + 1670);
                                    value_102 = *((uint64 *)text_5 + 834);
                                    value_99 = 0;
                                    *((uint32 *)text_5 + 1670) = value_101 + value_95;
                                    if (value_101 + value_95 <= *((uint32 *)text_5 + 1671)) {
                                        value_103 = value_101;
                                        value_104 = value_101 & 7;
                                        value_105 = 0;
                                        value_106 = value_104 + value_95;
                                        value_107 = value_103 >> 3;
                                        value_108 = AT(uint8, value_102, value_107) & (0xFFu >> value_104);
                                        if ((uint32)(value_104 + value_95) >= 9) {
                                            value_109 = value_96 + value_104;
                                            value_110 = 16;
                                            value_111 = value_102 + value_107;
                                            if (value_106 < 0x10)
                                                value_110 = value_106;
                                            value_112 = value_109 - value_110;
                                            value_105 = 0;
                                            if (value_112 < 0x78)
                                                goto LABEL_158;
                                            value_113 = value_108;
                                            value_114 = value_102 + value_107 + 9;
                                            value_115 = 0;
                                            wide_1 = 0u;
                                            wide_2 = 0u;
                                            value_116 = (value_112 >> 3) + 1;
                                            value_117 = value_116 & 0xFFFFFFF0;
                                            vector_8.m256i_i32[0] = value_106;
                                            vector_8.m256i_i32[1] = value_106;
                                            vector_8.m256i_i32[2] = value_106;
                                            vector_8.m256i_i32[3] = value_106;
                                            vector_8.m256i_i32[4] = value_106;
                                            vector_8.m256i_i32[5] = value_106;
                                            vector_8.m256i_i32[6] = value_106;
                                            vector_8.m256i_i32[7] = value_106;
                                            vector_9.m256i_i32[0] = value_113;
                                            vector_9.m256i_i32[1] = value_113;
                                            vector_9.m256i_i32[2] = value_113;
                                            vector_9.m256i_i32[3] = value_113;
                                            vector_9.m256i_i32[4] = value_113;
                                            vector_9.m256i_i32[5] = value_113;
                                            vector_9.m256i_i32[6] = value_113;
                                            vector_9.m256i_i32[7] = value_113;
                                            wide_3 = 0u;
                                            wide_4 = 0u;
                                            value_111 += value_117;
                                            value_106 -= 8 * value_117;
                                            vector_10 = v256_paddd(vector_3, vector_8);
                                            do {
                                                vector_11 = v256_pmovzxbd(*(Vec128 *)(value_114 + value_115 - 8));
                                                vector_12.m256i_i32[0] = -8;
                                                vector_12.m256i_i32[1] = -8;
                                                vector_12.m256i_i32[2] = -8;
                                                vector_12.m256i_i32[3] = -8;
                                                vector_12.m256i_i32[4] = -8;
                                                vector_12.m256i_i32[5] = -8;
                                                vector_12.m256i_i32[6] = -8;
                                                vector_12.m256i_i32[7] = -8;
                                                vector_13.m256i_i32[0] = -72;
                                                vector_13.m256i_i32[1] = -72;
                                                vector_13.m256i_i32[2] = -72;
                                                vector_13.m256i_i32[3] = -72;
                                                vector_13.m256i_i32[4] = -72;
                                                vector_13.m256i_i32[5] = -72;
                                                vector_13.m256i_i32[6] = -72;
                                                vector_13.m256i_i32[7] = -72;
                                                vector_14 = v256_perm2i128(vector_9, vector_11, 33);
                                                vector_9 = v256_pmovzxbd(AT(Vec128, value_114, value_115));
                                                value_115 += 16;
                                                vector_15 =
                                                    v256_psllvd(v256_palignr(vector_11, vector_14, 12), v256_paddd(vector_10, vector_12));
                                                *(uint64 *)&wide_5 = vector_15.m256i_i64[0] | wide_3;
                                                *((uint64 *)&wide_5 + 1) = vector_15.m256i_i64[1] | *((uint64 *)&wide_3 + 1);
                                                *(uint64 *)&wide_6 = vector_15.m256i_i64[2] | wide_4;
                                                *((uint64 *)&wide_6 + 1) = vector_15.m256i_i64[3] | *((uint64 *)&wide_4 + 1);
                                                wide_3 = wide_5;
                                                wide_4 = wide_6;
                                                vector_16 = v256_perm2i128(vector_11, vector_9, 33);
                                                vector_11.m256i_i32[0] = -128;
                                                vector_11.m256i_i32[1] = -128;
                                                vector_11.m256i_i32[2] = -128;
                                                vector_11.m256i_i32[3] = -128;
                                                vector_11.m256i_i32[4] = -128;
                                                vector_11.m256i_i32[5] = -128;
                                                vector_11.m256i_i32[6] = -128;
                                                vector_11.m256i_i32[7] = -128;
                                                vector_17 =
                                                    v256_psllvd(v256_palignr(vector_9, vector_16, 12), v256_paddd(vector_10, vector_13));
                                                *(uint64 *)&wide_7 = vector_17.m256i_i64[0] | wide_1;
                                                *((uint64 *)&wide_7 + 1) = vector_17.m256i_i64[1] | *((uint64 *)&wide_1 + 1);
                                                *(uint64 *)&wide_8 = vector_17.m256i_i64[2] | wide_2;
                                                *((uint64 *)&wide_8 + 1) = vector_17.m256i_i64[3] | *((uint64 *)&wide_2 + 1);
                                                wide_1 = wide_7;
                                                wide_2 = wide_8;
                                                vector_10 = v256_paddd(vector_10, vector_11);
                                            } while (value_117 != value_115);
                                            vector_7 = (Vec128)mp3_block_ab6790;
                                            wide_9 = JOIN128(*((uint64 *)&wide_1 + 1), wide_7) | JOIN128(*((uint64 *)&wide_3 + 1), wide_5) |
                                                     JOIN128(*((uint64 *)&wide_2 + 1), wide_8) | JOIN128(*((uint64 *)&wide_4 + 1), wide_6) |
                                                     *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(JOIN128(*((uint64 *)&wide_1 + 1), wide_7) |
                                                                                             JOIN128(*((uint64 *)&wide_3 + 1), wide_5) |
                                                                                             JOIN128(*((uint64 *)&wide_2 + 1), wide_8) |
                                                                                             JOIN128(*((uint64 *)&wide_4 + 1), wide_6)),
                                                                                    238));
                                            wide_10 = *(uint128 *)&vector_9.m256i_u64[2];
                                            value_105 = wide_9 | v_pshufd((Vec128)wide_9, 85).m128i_u32[0];
                                            value_108 = HIGH32(wide_10);
                                            value_74 = (uint32)value_117 == value_116;
                                            value_96 = value_95 + 7;
                                            if (!value_74) {
                                            LABEL_158:
                                                pointer_8 = (uint8 *)(value_111 + 1);
                                                value_118 = value_106;
                                                do {
                                                    LOW8(value_106) = value_118 - 8;
                                                    value_119 = value_108 << (value_118 - 8);
                                                    value_108 = *pointer_8++;
                                                    value_105 |= value_119;
                                                    value_120 = value_118 <= 0x10;
                                                    value_118 -= 8;
                                                } while (!value_120);
                                            }
                                        }
                                        text_5 = s;
                                        value_99 = value_105 | (value_108 >> (8 - value_106));
                                    }
                                    value_100 = value_99;
                                    if (value_99 == value_97)
                                        LOW8(value_99) = -1;
                                    text_4[value_98] = value_99;
                                    *((uint8 *)p_dest + value_98++) = value_100;
                                } while (value_98 != value_94);
                            } else {
                                memset(p_dest, 0, value_94);
                                memset(text_4, 0, value_94);
                                vector_7 = (Vec128)mp3_block_ab6790;
                                vector_6 = (Vec256)mp3_block_aec100;
                                vector_5 = (Vec256)mp3_block_ae8ae0;
                                vector_4 = (Vec128)mp3_block_ab67b0;
                                vector_3 = (Vec256)mp3_block_aeb880;
                                vector_2 = vector_200;
                            }
                            value_93 = vector_199.m128_u64[0];
                        }
                        text_4 += value_94;
                        p_dest = (int64 *)((char *)p_dest + value_94);
                        value_91 = value_93 + 1;
                        value_89 = 2 * value_433;
                    } while (value_91 != 4);
                    pointer_9 = pointer_44;
                    *((uint8 *)p_dest + 2) = 0;
                    *(uint16 *)p_dest = 0;
                    text_3 = s;
                    value_121 = pointer_9[18];
                    if (pointer_9[18])
                        break;
                    pointer_10 = (float *)pointer_43;
                    if (pointer_9[28]) {
                        *(uint64 *)&buffer_1[3] = v_paddb((Vec128) * (uint64 *)&buffer_1[3], (Vec128)mp3_block_ab6120).m128i_u64[0];
                        value_457 += 3;
                        value_458 += 2;
                    }
                LABEL_179:
                    pointer_13 = pointer_44;
                    amount_1 = 2048.0;
                    value_130 = 2 * ((text_3[6155] & 0xE0) == 96) - pointer_44[14] + 258;
                    do {
                        value_131 = 120;
                        if ((uint32)value_130 < 0x78)
                            value_131 = value_130;
                        value_120 = value_130 <= value_131;
                        value_130 -= value_131;
                        amount_1 = amount_1 * (float)((float)(0x40000000u >> ((uint32)value_131 >> 2)) * mp3_data_ab7500[value_131 & 3]);
                    } while (!value_120);
                    value_71 = value_448;
                    value_132 = value_121 + pointer_44[17];
                    if (value_132) {
                        value_133 = value_132;
                        for (i = 0; i != value_133; ++i) {
                            amount_2 = amount_1;
                            value_134 = (uint8)buffer_1[i - 8] << (value_440 + 1);
                            do {
                                value_135 = 120;
                                if (value_134 < 120)
                                    value_135 = value_134;
                                value_120 = value_134 <= value_135;
                                value_134 -= value_135;
                                amount_2 =
                                    amount_2 * (float)((float)(0x40000000u >> ((uint32)value_135 >> 2)) * mp3_data_ab7500[value_135 & 3]);
                            } while (!value_120);
                            pointer_10[i] = amount_2;
                        }
                    }
                    pointer_14 = pointer_13;
                    value_136 = *((uint16 *)pointer_13 + 5);
                    value_137 = *((uint32 *)text_3 + 1670);
                    value_138 = *((uint64 *)text_3 + 834);
                    pointer_15 = *(uint8 **)pointer_14;
                    value_139 = value_137 + 7;
                    value_140 = value_137;
                    value_455 = value_138;
                    value_429 = value_136;
                    text_6 = &text_23[2304 * value_451];
                    pointer_41 = pointer_15;
                    if (value_137 >= 0)
                        value_139 = value_137;
                    value_141 = value_137 | 0xFFFFFFF8;
                    value_142 = value_139 >> 3;
                    value_143 = value_138 + value_142 + 4;
                    value_144 = swap_bytes32(AT(uint32, value_138, value_142)) << (value_140 & 7);
                    if (!value_136) {
                        amount_3 = 0.0;
                        value_197 = 1;
                        pointer_42 = (float *)pointer_43;
                        goto LABEL_273;
                    }
                    pointer_16 = 0;
                    pointer_42 = (float *)pointer_43;
                    while (2) {
                        pointer_45 = pointer_16;
                        value_145 = (uint8)pointer_16[(uint64)pointer_44 + 19];
                        vector_199.m128_u64[0] = (uint8)pointer_16[(uint64)pointer_44 + 22];
                        text_7 = (char *)&mp3_data_3481690 + 2 * mp3_data_34827a0[value_145];
                        if ((uint32)value_145 <= 0xF) {
                            while (1) {
                                amount_3 = *pointer_42;
                                value_146 = *pointer_41 >> 1;
                                value_147 = value_146;
                                if (value_429 < (uint32)value_146)
                                    value_147 = value_429;
                                do {
                                    value_148 = *(int16 *)&text_7[2 * (value_144 >> 27)];
                                    if (value_148 < 0) {
                                        value_149 = 5;
                                        do {
                                            value_144 <<= value_149;
                                            value_141 += value_149;
                                            value_149 = value_148 & 7;
                                            value_148 = *(int16 *)&text_7[2 * ((value_144 >> -(char)value_149) - (value_148 >> 3))];
                                        } while (value_148 < 0);
                                    }
                                    value_150 = value_148 & 0xF;
                                    value_151 = value_144 << SBYTE1(value_148);
                                    value_152 = value_141 + ((uint32)value_148 >> 8);
                                    amount_4 = amount_3 *
                                               mp3_data_34827e0[(value_150 | (value_144 << SBYTE1(value_148) >> 27) & 0xFFFFFFF0) ^ 0x10];
                                    value_153 = value_150 != 0;
                                    value_154 = (uint8)value_148 >> 4;
                                    value_155 = value_151 << value_153;
                                    *(float *)text_6 = amount_4;
                                    value_156 = value_154 != 0;
                                    value_144 = value_155 << value_156;
                                    value_141 = value_156 + value_153 + value_152;
                                    *((float *)text_6 + 1) =
                                        amount_3 * mp3_data_34827e0[(value_154 | (value_155 >> 27) & 0xFFFFFFF0) ^ 0x10];
                                    if ((value_141 & 0x80000000) == 0) {
                                        value_157 = value_141 >> 3;
                                        if (value_141 < 0xF8) {
                                            pointer_17 = (uint8 *)value_143;
                                            goto LABEL_210;
                                        }
                                        wide_11 = value_144;
                                        wide_12 = 0u;
                                        wide_13 = 0u;
                                        wide_14 = 0u;
                                        wide_15 = 0u;
                                        wide_16 = 0u;
                                        value_158 = ((uint32)value_157 + 1) & 0x1FFFFFE0;
                                        vector_35.m256i_i32[0] = value_141;
                                        vector_35.m256i_i32[1] = value_141;
                                        vector_35.m256i_i32[2] = value_141;
                                        vector_35.m256i_i32[3] = value_141;
                                        vector_35.m256i_i32[4] = value_141;
                                        vector_35.m256i_i32[5] = value_141;
                                        vector_35.m256i_i32[6] = value_141;
                                        vector_35.m256i_i32[7] = value_141;
                                        pointer_17 = (uint8 *)(value_143 + value_158);
                                        value_141 -= 8 * value_158;
                                        value_159 = 0;
                                        vector_36 = v256_paddd(vector_3, vector_35);
                                        wide_17 = 0u;
                                        wide_18 = 0u;
                                        do {
                                            vector_37.m256i_i32[0] = -64;
                                            vector_37.m256i_i32[1] = -64;
                                            vector_37.m256i_i32[2] = -64;
                                            vector_37.m256i_i32[3] = -64;
                                            vector_37.m256i_i32[4] = -64;
                                            vector_37.m256i_i32[5] = -64;
                                            vector_37.m256i_i32[6] = -64;
                                            vector_37.m256i_i32[7] = -64;
                                            vector_38.m256i_i32[0] = -128;
                                            vector_38.m256i_i32[1] = -128;
                                            vector_38.m256i_i32[2] = -128;
                                            vector_38.m256i_i32[3] = -128;
                                            vector_38.m256i_i32[4] = -128;
                                            vector_38.m256i_i32[5] = -128;
                                            vector_38.m256i_i32[6] = -128;
                                            vector_38.m256i_i32[7] = -128;
                                            vector_39.m256i_i32[0] = -192;
                                            vector_39.m256i_i32[1] = -192;
                                            vector_39.m256i_i32[2] = -192;
                                            vector_39.m256i_i32[3] = -192;
                                            vector_39.m256i_i32[4] = -192;
                                            vector_39.m256i_i32[5] = -192;
                                            vector_39.m256i_i32[6] = -192;
                                            vector_39.m256i_i32[7] = -192;
                                            vector_40 = v256_pmovzxbd(AT(Vec128, value_143, value_159));
                                            vector_41 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_159 + 8)),
                                                                    v256_paddd(vector_36, vector_37));
                                            *(uint64 *)&wide_19 = vector_41.m256i_i64[0] | wide_17;
                                            *((uint64 *)&wide_19 + 1) = vector_41.m256i_i64[1] | *((uint64 *)&wide_17 + 1);
                                            *(uint64 *)&wide_20 = vector_41.m256i_i64[2] | wide_18;
                                            *((uint64 *)&wide_20 + 1) = vector_41.m256i_i64[3] | *((uint64 *)&wide_18 + 1);
                                            wide_17 = wide_19;
                                            wide_18 = wide_20;
                                            vector_42 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_159 + 16)),
                                                                    v256_paddd(vector_36, vector_38));
                                            vector_38.m256i_i32[0] = -256;
                                            vector_38.m256i_i32[1] = -256;
                                            vector_38.m256i_i32[2] = -256;
                                            vector_38.m256i_i32[3] = -256;
                                            vector_38.m256i_i32[4] = -256;
                                            vector_38.m256i_i32[5] = -256;
                                            vector_38.m256i_i32[6] = -256;
                                            vector_38.m256i_i32[7] = -256;
                                            *(uint64 *)&wide_21 = vector_42.m256i_i64[0] | wide_13;
                                            *((uint64 *)&wide_21 + 1) = vector_42.m256i_i64[1] | *((uint64 *)&wide_13 + 1);
                                            *(uint64 *)&wide_22 = vector_42.m256i_i64[2] | wide_14;
                                            *((uint64 *)&wide_22 + 1) = vector_42.m256i_i64[3] | *((uint64 *)&wide_14 + 1);
                                            wide_13 = wide_21;
                                            wide_14 = wide_22;
                                            vector_43 = v256_pmovzxbd(*(Vec128 *)(value_143 + value_159 + 24));
                                            value_159 += 32;
                                            vector_44 = v256_psllvd(vector_43, v256_paddd(vector_39, vector_36));
                                            vector_45 = v256_psllvd(vector_40, vector_36);
                                            vector_36 = v256_paddd(vector_36, vector_38);
                                            *(uint64 *)&wide_23 = vector_44.m256i_i64[0] | wide_15;
                                            *((uint64 *)&wide_23 + 1) = vector_44.m256i_i64[1] | *((uint64 *)&wide_15 + 1);
                                            *(uint64 *)&wide_24 = vector_44.m256i_i64[2] | wide_16;
                                            *((uint64 *)&wide_24 + 1) = vector_44.m256i_i64[3] | *((uint64 *)&wide_16 + 1);
                                            wide_15 = wide_23;
                                            wide_16 = wide_24;
                                            *(uint64 *)&wide_25 = vector_45.m256i_i64[0] | wide_11;
                                            *((uint64 *)&wide_25 + 1) = vector_45.m256i_i64[1] | *((uint64 *)&wide_11 + 1);
                                            *(uint64 *)&wide_26 = vector_45.m256i_i64[2] | wide_12;
                                            *((uint64 *)&wide_26 + 1) = vector_45.m256i_i64[3] | *((uint64 *)&wide_12 + 1);
                                            wide_11 = wide_25;
                                            wide_12 = wide_26;
                                        } while (value_158 != value_159);
                                        wide_29 = JOIN128(*((uint64 *)&wide_17 + 1), wide_19) | JOIN128(*((uint64 *)&wide_11 + 1), wide_25);
                                        wide_30 = JOIN128(*((uint64 *)&wide_18 + 1), wide_20) | JOIN128(*((uint64 *)&wide_12 + 1), wide_26);
                                        wide_27 = wide_29;
                                        wide_28 = wide_30;
                                        vector_4 = (Vec128)mp3_block_ab67b0;
                                        vector_5 = (Vec256)mp3_block_ae8ae0;
                                        vector_6 = (Vec256)mp3_block_aec100;
                                        vector_7 = (Vec128)mp3_block_ab6790;
                                        wide_31 = JOIN128(*((uint64 *)&wide_13 + 1), wide_21) | JOIN128(*((uint64 *)&wide_27 + 1), wide_29);
                                        wide_32 = JOIN128(*((uint64 *)&wide_14 + 1), wide_22) | JOIN128(*((uint64 *)&wide_28 + 1), wide_30);
                                        *(uint64 *)&wide_33 = wide_23 | wide_21 | wide_29;
                                        *((uint64 *)&wide_33 + 1) = *((uint64 *)&wide_15 + 1) | *((uint64 *)&wide_31 + 1);
                                        *(uint64 *)&wide_34 = wide_24 | wide_22 | wide_30;
                                        *((uint64 *)&wide_34 + 1) = *((uint64 *)&wide_16 + 1) | *((uint64 *)&wide_32 + 1);
                                        vector_46 =
                                            (Vec128)(wide_33 | wide_34 | *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_33 | wide_34), 238)));
                                        value_144 = vector_46.m128i_i32[0] | v_pshufd(vector_46, 85).m128i_u32[0];
                                        if ((uint32)value_158 != (uint32)value_157 + 1) {
                                        LABEL_210:
                                            value_160 = value_141;
                                            do {
                                                value_161 = *pointer_17;
                                                value_141 = value_160 - 8;
                                                ++pointer_17;
                                                value_144 |= value_161 << value_160;
                                                value_120 = value_160 <= 7;
                                                value_160 -= 8;
                                            } while (!value_120);
                                        }
                                        value_143 += value_157 + 1;
                                    }
                                    text_6 += 8;
                                    --value_147;
                                } while (value_147);
                                ++pointer_41;
                                ++pointer_42;
                                value_120 = value_429 <= value_146;
                                value_429 -= value_146;
                                if (!value_120) {
                                    value_120 = vector_199.m128_i32[0] <= 0;
                                    vector_199.m128_u64[0] = (uint32)(vector_199.m128_i32[0] - 1);
                                    if (!value_120)
                                        continue;
                                }
                                goto LABEL_194;
                            }
                        }
                        value_162 = mp3_data_ae9380[value_145];
                        value_434 = 32 - value_162;
                        do {
                            amount_3 = *pointer_42;
                            value_163 = *pointer_41 >> 1;
                            value_441 = value_163;
                            if (value_429 < value_163)
                                value_163 = value_429;
                            do {
                                value_164 = *(int16 *)&text_7[2 * (value_144 >> 27)];
                                if (value_164 < 0) {
                                    value_165 = 5;
                                    do {
                                        value_144 <<= value_165;
                                        value_141 += value_165;
                                        value_165 = value_164 & 7;
                                        value_164 = *(int16 *)&text_7[2 * ((value_144 >> -(char)value_165) - (value_164 >> 3))];
                                    } while (value_164 < 0);
                                }
                                value_166 = value_164 & 0xF;
                                value_167 = value_144 << SBYTE1(value_164);
                                value_168 = value_141 + ((uint32)value_164 >> 8);
                                if (value_166 != 15) {
                                    value_169 = value_167;
                                    amount_5 = amount_3 * mp3_data_34827e0[(value_166 | (value_167 >> 27) & 0xFFFFFFF0) ^ 0x10];
                                    goto LABEL_242;
                                }
                                value_169 = value_167 << value_162;
                                value_168 += value_162;
                                if (value_168 >= 0) {
                                    value_170 = (uint32)value_168 >> 3;
                                    if ((uint32)value_168 < 0xF8) {
                                        pointer_18 = (uint8 *)value_143;
                                        goto LABEL_233;
                                    }
                                    wide_35 = (uint32)value_169;
                                    wide_36 = 0u;
                                    value_171 = 0;
                                    wide_37 = 0u;
                                    wide_38 = 0u;
                                    wide_39 = 0u;
                                    wide_40 = 0u;
                                    value_172 = ((uint32)value_170 + 1) & 0x1FFFFFE0;
                                    vector_47.m256i_i32[0] = value_168;
                                    vector_47.m256i_i32[1] = value_168;
                                    vector_47.m256i_i32[2] = value_168;
                                    vector_47.m256i_i32[3] = value_168;
                                    vector_47.m256i_i32[4] = value_168;
                                    vector_47.m256i_i32[5] = value_168;
                                    vector_47.m256i_i32[6] = value_168;
                                    vector_47.m256i_i32[7] = value_168;
                                    pointer_18 = (uint8 *)(value_143 + value_172);
                                    value_168 -= 8 * value_172;
                                    vector_48 = v256_paddd(vector_3, vector_47);
                                    wide_41 = 0u;
                                    wide_42 = 0u;
                                    do {
                                        vector_49.m256i_i32[0] = -64;
                                        vector_49.m256i_i32[1] = -64;
                                        vector_49.m256i_i32[2] = -64;
                                        vector_49.m256i_i32[3] = -64;
                                        vector_49.m256i_i32[4] = -64;
                                        vector_49.m256i_i32[5] = -64;
                                        vector_49.m256i_i32[6] = -64;
                                        vector_49.m256i_i32[7] = -64;
                                        vector_50.m256i_i32[0] = -128;
                                        vector_50.m256i_i32[1] = -128;
                                        vector_50.m256i_i32[2] = -128;
                                        vector_50.m256i_i32[3] = -128;
                                        vector_50.m256i_i32[4] = -128;
                                        vector_50.m256i_i32[5] = -128;
                                        vector_50.m256i_i32[6] = -128;
                                        vector_50.m256i_i32[7] = -128;
                                        vector_51.m256i_i32[0] = -192;
                                        vector_51.m256i_i32[1] = -192;
                                        vector_51.m256i_i32[2] = -192;
                                        vector_51.m256i_i32[3] = -192;
                                        vector_51.m256i_i32[4] = -192;
                                        vector_51.m256i_i32[5] = -192;
                                        vector_51.m256i_i32[6] = -192;
                                        vector_51.m256i_i32[7] = -192;
                                        vector_52 = v256_pmovzxbd(AT(Vec128, value_143, value_171));
                                        vector_53 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_171 + 8)),
                                                                v256_paddd(vector_48, vector_49));
                                        *(uint64 *)&wide_43 = vector_53.m256i_i64[0] | wide_41;
                                        *((uint64 *)&wide_43 + 1) = vector_53.m256i_i64[1] | *((uint64 *)&wide_41 + 1);
                                        *(uint64 *)&wide_44 = vector_53.m256i_i64[2] | wide_42;
                                        *((uint64 *)&wide_44 + 1) = vector_53.m256i_i64[3] | *((uint64 *)&wide_42 + 1);
                                        wide_41 = wide_43;
                                        wide_42 = wide_44;
                                        vector_54 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_171 + 16)),
                                                                v256_paddd(vector_48, vector_50));
                                        vector_50.m256i_i32[0] = -256;
                                        vector_50.m256i_i32[1] = -256;
                                        vector_50.m256i_i32[2] = -256;
                                        vector_50.m256i_i32[3] = -256;
                                        vector_50.m256i_i32[4] = -256;
                                        vector_50.m256i_i32[5] = -256;
                                        vector_50.m256i_i32[6] = -256;
                                        vector_50.m256i_i32[7] = -256;
                                        *(uint64 *)&wide_45 = vector_54.m256i_i64[0] | wide_37;
                                        *((uint64 *)&wide_45 + 1) = vector_54.m256i_i64[1] | *((uint64 *)&wide_37 + 1);
                                        *(uint64 *)&wide_46 = vector_54.m256i_i64[2] | wide_38;
                                        *((uint64 *)&wide_46 + 1) = vector_54.m256i_i64[3] | *((uint64 *)&wide_38 + 1);
                                        wide_37 = wide_45;
                                        wide_38 = wide_46;
                                        vector_55 = v256_pmovzxbd(*(Vec128 *)(value_143 + value_171 + 24));
                                        value_171 += 32;
                                        vector_56 = v256_psllvd(vector_55, v256_paddd(vector_51, vector_48));
                                        vector_57 = v256_psllvd(vector_52, vector_48);
                                        vector_48 = v256_paddd(vector_48, vector_50);
                                        *(uint64 *)&wide_47 = vector_56.m256i_i64[0] | wide_39;
                                        *((uint64 *)&wide_47 + 1) = vector_56.m256i_i64[1] | *((uint64 *)&wide_39 + 1);
                                        *(uint64 *)&wide_48 = vector_56.m256i_i64[2] | wide_40;
                                        *((uint64 *)&wide_48 + 1) = vector_56.m256i_i64[3] | *((uint64 *)&wide_40 + 1);
                                        wide_39 = wide_47;
                                        wide_40 = wide_48;
                                        *(uint64 *)&wide_49 = vector_57.m256i_i64[0] | wide_35;
                                        *((uint64 *)&wide_49 + 1) = vector_57.m256i_i64[1] | *((uint64 *)&wide_35 + 1);
                                        *(uint64 *)&wide_50 = vector_57.m256i_i64[2] | wide_36;
                                        *((uint64 *)&wide_50 + 1) = vector_57.m256i_i64[3] | *((uint64 *)&wide_36 + 1);
                                        wide_35 = wide_49;
                                        wide_36 = wide_50;
                                    } while (value_172 != value_171);
                                    wide_53 = JOIN128(*((uint64 *)&wide_41 + 1), wide_43) | JOIN128(*((uint64 *)&wide_35 + 1), wide_49);
                                    wide_54 = JOIN128(*((uint64 *)&wide_42 + 1), wide_44) | JOIN128(*((uint64 *)&wide_36 + 1), wide_50);
                                    wide_51 = wide_53;
                                    wide_52 = wide_54;
                                    vector_4 = (Vec128)mp3_block_ab67b0;
                                    vector_5 = (Vec256)mp3_block_ae8ae0;
                                    vector_6 = (Vec256)mp3_block_aec100;
                                    vector_7 = (Vec128)mp3_block_ab6790;
                                    wide_55 = JOIN128(*((uint64 *)&wide_37 + 1), wide_45) | JOIN128(*((uint64 *)&wide_51 + 1), wide_53);
                                    wide_56 = JOIN128(*((uint64 *)&wide_38 + 1), wide_46) | JOIN128(*((uint64 *)&wide_52 + 1), wide_54);
                                    *(uint64 *)&wide_57 = wide_47 | wide_45 | wide_53;
                                    *((uint64 *)&wide_57 + 1) = *((uint64 *)&wide_39 + 1) | *((uint64 *)&wide_55 + 1);
                                    *(uint64 *)&wide_58 = wide_48 | wide_46 | wide_54;
                                    *((uint64 *)&wide_58 + 1) = *((uint64 *)&wide_40 + 1) | *((uint64 *)&wide_56 + 1);
                                    vector_58 =
                                        (Vec128)(wide_57 | wide_58 | *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_57 | wide_58), 238)));
                                    value_169 = vector_58.m128i_i32[0] | v_pshufd(vector_58, 85).m128i_u32[0];
                                    if ((uint32)value_172 != (uint32)value_170 + 1) {
                                    LABEL_233:
                                        value_173 = value_168;
                                        do {
                                            value_174 = *pointer_18;
                                            value_168 = value_173 - 8;
                                            ++pointer_18;
                                            value_169 |= value_174 << value_173;
                                            value_120 = value_173 <= 7;
                                            value_173 -= 8;
                                        } while (!value_120);
                                    }
                                    value_143 += value_170 + 1;
                                }
                                value_166 = (value_167 >> value_434) + 15;
                                if (value_166 > 128) {
                                    value_175 = 0;
                                    value_176 = 8 * value_166;
                                    if ((uint32)value_166 >= 0x400)
                                        value_176 = (value_167 >> value_434) + 15;
                                    LOW8(value_175) = (uint32)value_166 < 0x400;
                                    value_177 = (2 * (uint8)value_176) & 0x40;
                                    amount_6 =
                                        (float)((float)((float)((float)((float)((value_176 & 0x3F) - value_177) /
                                                                        (float)(value_177 + (value_176 & 0x7FFFFFC0))) *
                                                                (float)((float)((float)((float)((value_176 & 0x3F) - value_177) /
                                                                                        (float)(value_177 + (value_176 & 0x7FFFFFC0))) *
                                                                                0.22222222) +
                                                                        1.3333334)) +
                                                        1.0) *
                                                mp3_data_34827e0[((uint32)(value_176 + value_177) >> 6) + 16]) *
                                        mp3_data_aeea50[value_175];
                                } else {
                                    amount_6 = mp3_data_34827e0[value_166 + 16];
                                }
                                amount_5 = (float)(amount_3 * amount_6) * (float)((value_169 >> 31) | 1);
                            LABEL_242:
                                value_74 = value_166 == 0;
                                *(float *)text_6 = amount_5;
                                value_178 = value_166 != 0;
                                value_179 = (uint8)value_164 >> 4;
                                value_180 = value_169 << !value_74;
                                value_181 = value_178 + value_168;
                                if (value_179 != 15) {
                                    amount_7 = amount_3 * mp3_data_34827e0[(value_179 | (value_180 >> 27) & 0xFFFFFFF0) ^ 0x10];
                                    value_182 = value_180;
                                    goto LABEL_259;
                                }
                                value_182 = value_180 << value_162;
                                value_181 += value_162;
                                if (value_181 >= 0) {
                                    value_183 = (uint32)value_181 >> 3;
                                    if ((uint32)value_181 < 0xF8) {
                                        pointer_19 = (uint8 *)value_143;
                                        goto LABEL_250;
                                    }
                                    wide_59 = (uint32)value_182;
                                    wide_60 = 0u;
                                    value_184 = 0;
                                    wide_61 = 0u;
                                    wide_62 = 0u;
                                    wide_63 = 0u;
                                    wide_64 = 0u;
                                    value_185 = ((uint32)value_183 + 1) & 0x1FFFFFE0;
                                    vector_59.m256i_i32[0] = value_181;
                                    vector_59.m256i_i32[1] = value_181;
                                    vector_59.m256i_i32[2] = value_181;
                                    vector_59.m256i_i32[3] = value_181;
                                    vector_59.m256i_i32[4] = value_181;
                                    vector_59.m256i_i32[5] = value_181;
                                    vector_59.m256i_i32[6] = value_181;
                                    vector_59.m256i_i32[7] = value_181;
                                    pointer_19 = (uint8 *)(value_143 + value_185);
                                    value_181 -= 8 * value_185;
                                    vector_60 = v256_paddd(vector_3, vector_59);
                                    wide_65 = 0u;
                                    wide_66 = 0u;
                                    do {
                                        vector_61.m256i_i32[0] = -64;
                                        vector_61.m256i_i32[1] = -64;
                                        vector_61.m256i_i32[2] = -64;
                                        vector_61.m256i_i32[3] = -64;
                                        vector_61.m256i_i32[4] = -64;
                                        vector_61.m256i_i32[5] = -64;
                                        vector_61.m256i_i32[6] = -64;
                                        vector_61.m256i_i32[7] = -64;
                                        vector_62.m256i_i32[0] = -128;
                                        vector_62.m256i_i32[1] = -128;
                                        vector_62.m256i_i32[2] = -128;
                                        vector_62.m256i_i32[3] = -128;
                                        vector_62.m256i_i32[4] = -128;
                                        vector_62.m256i_i32[5] = -128;
                                        vector_62.m256i_i32[6] = -128;
                                        vector_62.m256i_i32[7] = -128;
                                        vector_63.m256i_i32[0] = -192;
                                        vector_63.m256i_i32[1] = -192;
                                        vector_63.m256i_i32[2] = -192;
                                        vector_63.m256i_i32[3] = -192;
                                        vector_63.m256i_i32[4] = -192;
                                        vector_63.m256i_i32[5] = -192;
                                        vector_63.m256i_i32[6] = -192;
                                        vector_63.m256i_i32[7] = -192;
                                        vector_64 = v256_pmovzxbd(AT(Vec128, value_143, value_184));
                                        vector_65 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_184 + 8)),
                                                                v256_paddd(vector_60, vector_61));
                                        *(uint64 *)&wide_67 = vector_65.m256i_i64[0] | wide_65;
                                        *((uint64 *)&wide_67 + 1) = vector_65.m256i_i64[1] | *((uint64 *)&wide_65 + 1);
                                        *(uint64 *)&wide_68 = vector_65.m256i_i64[2] | wide_66;
                                        *((uint64 *)&wide_68 + 1) = vector_65.m256i_i64[3] | *((uint64 *)&wide_66 + 1);
                                        wide_65 = wide_67;
                                        wide_66 = wide_68;
                                        vector_66 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_184 + 16)),
                                                                v256_paddd(vector_60, vector_62));
                                        vector_62.m256i_i32[0] = -256;
                                        vector_62.m256i_i32[1] = -256;
                                        vector_62.m256i_i32[2] = -256;
                                        vector_62.m256i_i32[3] = -256;
                                        vector_62.m256i_i32[4] = -256;
                                        vector_62.m256i_i32[5] = -256;
                                        vector_62.m256i_i32[6] = -256;
                                        vector_62.m256i_i32[7] = -256;
                                        *(uint64 *)&wide_69 = vector_66.m256i_i64[0] | wide_61;
                                        *((uint64 *)&wide_69 + 1) = vector_66.m256i_i64[1] | *((uint64 *)&wide_61 + 1);
                                        *(uint64 *)&wide_70 = vector_66.m256i_i64[2] | wide_62;
                                        *((uint64 *)&wide_70 + 1) = vector_66.m256i_i64[3] | *((uint64 *)&wide_62 + 1);
                                        wide_61 = wide_69;
                                        wide_62 = wide_70;
                                        vector_67 = v256_pmovzxbd(*(Vec128 *)(value_143 + value_184 + 24));
                                        value_184 += 32;
                                        vector_68 = v256_psllvd(vector_67, v256_paddd(vector_63, vector_60));
                                        vector_69 = v256_psllvd(vector_64, vector_60);
                                        vector_60 = v256_paddd(vector_60, vector_62);
                                        *(uint64 *)&wide_71 = vector_68.m256i_i64[0] | wide_63;
                                        *((uint64 *)&wide_71 + 1) = vector_68.m256i_i64[1] | *((uint64 *)&wide_63 + 1);
                                        *(uint64 *)&wide_72 = vector_68.m256i_i64[2] | wide_64;
                                        *((uint64 *)&wide_72 + 1) = vector_68.m256i_i64[3] | *((uint64 *)&wide_64 + 1);
                                        wide_63 = wide_71;
                                        wide_64 = wide_72;
                                        *(uint64 *)&wide_73 = vector_69.m256i_i64[0] | wide_59;
                                        *((uint64 *)&wide_73 + 1) = vector_69.m256i_i64[1] | *((uint64 *)&wide_59 + 1);
                                        *(uint64 *)&wide_74 = vector_69.m256i_i64[2] | wide_60;
                                        *((uint64 *)&wide_74 + 1) = vector_69.m256i_i64[3] | *((uint64 *)&wide_60 + 1);
                                        wide_59 = wide_73;
                                        wide_60 = wide_74;
                                    } while (value_185 != value_184);
                                    wide_77 = JOIN128(*((uint64 *)&wide_65 + 1), wide_67) | JOIN128(*((uint64 *)&wide_59 + 1), wide_73);
                                    wide_78 = JOIN128(*((uint64 *)&wide_66 + 1), wide_68) | JOIN128(*((uint64 *)&wide_60 + 1), wide_74);
                                    wide_75 = wide_77;
                                    wide_76 = wide_78;
                                    vector_4 = (Vec128)mp3_block_ab67b0;
                                    vector_5 = (Vec256)mp3_block_ae8ae0;
                                    vector_6 = (Vec256)mp3_block_aec100;
                                    vector_7 = (Vec128)mp3_block_ab6790;
                                    wide_79 = JOIN128(*((uint64 *)&wide_61 + 1), wide_69) | JOIN128(*((uint64 *)&wide_75 + 1), wide_77);
                                    wide_80 = JOIN128(*((uint64 *)&wide_62 + 1), wide_70) | JOIN128(*((uint64 *)&wide_76 + 1), wide_78);
                                    *(uint64 *)&wide_81 = wide_71 | wide_69 | wide_77;
                                    *((uint64 *)&wide_81 + 1) = *((uint64 *)&wide_63 + 1) | *((uint64 *)&wide_79 + 1);
                                    *(uint64 *)&wide_82 = wide_72 | wide_70 | wide_78;
                                    *((uint64 *)&wide_82 + 1) = *((uint64 *)&wide_64 + 1) | *((uint64 *)&wide_80 + 1);
                                    vector_70 =
                                        (Vec128)(wide_81 | wide_82 | *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_81 | wide_82), 238)));
                                    value_182 = vector_70.m128i_i32[0] | v_pshufd(vector_70, 85).m128i_u32[0];
                                    if ((uint32)value_185 != (uint32)value_183 + 1) {
                                    LABEL_250:
                                        value_186 = value_181;
                                        do {
                                            value_187 = *pointer_19;
                                            value_181 = value_186 - 8;
                                            ++pointer_19;
                                            value_182 |= value_187 << value_186;
                                            value_120 = value_186 <= 7;
                                            value_186 -= 8;
                                        } while (!value_120);
                                    }
                                    value_143 += value_183 + 1;
                                }
                                value_179 = (value_180 >> value_434) + 15;
                                if (value_179 >= 129) {
                                    value_188 = 0;
                                    value_189 = 8 * value_179;
                                    if ((uint32)value_179 >= 0x400)
                                        value_189 = (value_180 >> value_434) + 15;
                                    LOW8(value_188) = (uint32)value_179 < 0x400;
                                    value_190 = (2 * (uint8)value_189) & 0x40;
                                    amount_8 =
                                        (float)((float)((float)((float)((float)((value_189 & 0x3F) - value_190) /
                                                                        (float)(value_190 + (value_189 & 0x7FFFFFC0))) *
                                                                (float)((float)((float)((float)((value_189 & 0x3F) - value_190) /
                                                                                        (float)(value_190 + (value_189 & 0x7FFFFFC0))) *
                                                                                0.22222222) +
                                                                        1.3333334)) +
                                                        1.0) *
                                                mp3_data_34827e0[((uint32)(value_189 + value_190) >> 6) + 16]) *
                                        mp3_data_aeea50[value_188];
                                } else {
                                    amount_8 = mp3_data_34827e0[value_179 + 16];
                                }
                                amount_7 = (float)(amount_3 * amount_8) * (float)((value_182 >> 31) | 1);
                            LABEL_259:
                                *((float *)text_6 + 1) = amount_7;
                                value_191 = value_179 != 0;
                                value_144 = value_182 << value_191;
                                value_141 = value_191 + value_181;
                                if (value_191 + value_181 >= 0) {
                                    value_192 = value_141 >> 3;
                                    if (value_141 < 0xF8) {
                                        pointer_20 = (uint8 *)value_143;
                                        goto LABEL_265;
                                    }
                                    wide_83 = value_144;
                                    wide_84 = 0u;
                                    value_193 = 0;
                                    wide_85 = 0u;
                                    wide_86 = 0u;
                                    wide_87 = 0u;
                                    wide_88 = 0u;
                                    value_194 = ((uint32)value_192 + 1) & 0x1FFFFFE0;
                                    vector_71.m256i_i32[0] = value_191 + value_181;
                                    vector_71.m256i_i32[1] = value_191 + value_181;
                                    vector_71.m256i_i32[2] = value_191 + value_181;
                                    vector_71.m256i_i32[3] = value_191 + value_181;
                                    vector_71.m256i_i32[4] = value_191 + value_181;
                                    vector_71.m256i_i32[5] = value_191 + value_181;
                                    vector_71.m256i_i32[6] = value_191 + value_181;
                                    vector_71.m256i_i32[7] = value_191 + value_181;
                                    pointer_20 = (uint8 *)(value_143 + value_194);
                                    value_141 -= 8 * value_194;
                                    vector_72 = v256_paddd(vector_3, vector_71);
                                    wide_89 = 0u;
                                    wide_90 = 0u;
                                    do {
                                        vector_73.m256i_i32[0] = -64;
                                        vector_73.m256i_i32[1] = -64;
                                        vector_73.m256i_i32[2] = -64;
                                        vector_73.m256i_i32[3] = -64;
                                        vector_73.m256i_i32[4] = -64;
                                        vector_73.m256i_i32[5] = -64;
                                        vector_73.m256i_i32[6] = -64;
                                        vector_73.m256i_i32[7] = -64;
                                        vector_74.m256i_i32[0] = -128;
                                        vector_74.m256i_i32[1] = -128;
                                        vector_74.m256i_i32[2] = -128;
                                        vector_74.m256i_i32[3] = -128;
                                        vector_74.m256i_i32[4] = -128;
                                        vector_74.m256i_i32[5] = -128;
                                        vector_74.m256i_i32[6] = -128;
                                        vector_74.m256i_i32[7] = -128;
                                        vector_75.m256i_i32[0] = -192;
                                        vector_75.m256i_i32[1] = -192;
                                        vector_75.m256i_i32[2] = -192;
                                        vector_75.m256i_i32[3] = -192;
                                        vector_75.m256i_i32[4] = -192;
                                        vector_75.m256i_i32[5] = -192;
                                        vector_75.m256i_i32[6] = -192;
                                        vector_75.m256i_i32[7] = -192;
                                        vector_76 = v256_pmovzxbd(AT(Vec128, value_143, value_193));
                                        vector_77 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_193 + 8)),
                                                                v256_paddd(vector_72, vector_73));
                                        *(uint64 *)&wide_91 = vector_77.m256i_i64[0] | wide_89;
                                        *((uint64 *)&wide_91 + 1) = vector_77.m256i_i64[1] | *((uint64 *)&wide_89 + 1);
                                        *(uint64 *)&wide_92 = vector_77.m256i_i64[2] | wide_90;
                                        *((uint64 *)&wide_92 + 1) = vector_77.m256i_i64[3] | *((uint64 *)&wide_90 + 1);
                                        wide_89 = wide_91;
                                        wide_90 = wide_92;
                                        vector_78 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_193 + 16)),
                                                                v256_paddd(vector_72, vector_74));
                                        vector_74.m256i_i32[0] = -256;
                                        vector_74.m256i_i32[1] = -256;
                                        vector_74.m256i_i32[2] = -256;
                                        vector_74.m256i_i32[3] = -256;
                                        vector_74.m256i_i32[4] = -256;
                                        vector_74.m256i_i32[5] = -256;
                                        vector_74.m256i_i32[6] = -256;
                                        vector_74.m256i_i32[7] = -256;
                                        *(uint64 *)&wide_93 = vector_78.m256i_i64[0] | wide_85;
                                        *((uint64 *)&wide_93 + 1) = vector_78.m256i_i64[1] | *((uint64 *)&wide_85 + 1);
                                        *(uint64 *)&wide_94 = vector_78.m256i_i64[2] | wide_86;
                                        *((uint64 *)&wide_94 + 1) = vector_78.m256i_i64[3] | *((uint64 *)&wide_86 + 1);
                                        wide_85 = wide_93;
                                        wide_86 = wide_94;
                                        vector_79 = v256_pmovzxbd(*(Vec128 *)(value_143 + value_193 + 24));
                                        value_193 += 32;
                                        vector_80 = v256_psllvd(vector_79, v256_paddd(vector_75, vector_72));
                                        vector_81 = v256_psllvd(vector_76, vector_72);
                                        vector_72 = v256_paddd(vector_72, vector_74);
                                        *(uint64 *)&wide_95 = vector_80.m256i_i64[0] | wide_87;
                                        *((uint64 *)&wide_95 + 1) = vector_80.m256i_i64[1] | *((uint64 *)&wide_87 + 1);
                                        *(uint64 *)&wide_96 = vector_80.m256i_i64[2] | wide_88;
                                        *((uint64 *)&wide_96 + 1) = vector_80.m256i_i64[3] | *((uint64 *)&wide_88 + 1);
                                        wide_87 = wide_95;
                                        wide_88 = wide_96;
                                        *(uint64 *)&wide_97 = vector_81.m256i_i64[0] | wide_83;
                                        *((uint64 *)&wide_97 + 1) = vector_81.m256i_i64[1] | *((uint64 *)&wide_83 + 1);
                                        *(uint64 *)&wide_98 = vector_81.m256i_i64[2] | wide_84;
                                        *((uint64 *)&wide_98 + 1) = vector_81.m256i_i64[3] | *((uint64 *)&wide_84 + 1);
                                        wide_83 = wide_97;
                                        wide_84 = wide_98;
                                    } while (value_194 != value_193);
                                    wide_101 = JOIN128(*((uint64 *)&wide_89 + 1), wide_91) | JOIN128(*((uint64 *)&wide_83 + 1), wide_97);
                                    wide_102 = JOIN128(*((uint64 *)&wide_90 + 1), wide_92) | JOIN128(*((uint64 *)&wide_84 + 1), wide_98);
                                    wide_99 = wide_101;
                                    wide_100 = wide_102;
                                    vector_4 = (Vec128)mp3_block_ab67b0;
                                    vector_5 = (Vec256)mp3_block_ae8ae0;
                                    vector_6 = (Vec256)mp3_block_aec100;
                                    vector_7 = (Vec128)mp3_block_ab6790;
                                    wide_103 = JOIN128(*((uint64 *)&wide_85 + 1), wide_93) | JOIN128(*((uint64 *)&wide_99 + 1), wide_101);
                                    wide_104 = JOIN128(*((uint64 *)&wide_86 + 1), wide_94) | JOIN128(*((uint64 *)&wide_100 + 1), wide_102);
                                    *(uint64 *)&wide_105 = wide_95 | wide_93 | wide_101;
                                    *((uint64 *)&wide_105 + 1) = *((uint64 *)&wide_87 + 1) | *((uint64 *)&wide_103 + 1);
                                    *(uint64 *)&wide_106 = wide_96 | wide_94 | wide_102;
                                    *((uint64 *)&wide_106 + 1) = *((uint64 *)&wide_88 + 1) | *((uint64 *)&wide_104 + 1);
                                    vector_82 =
                                        (Vec128)(wide_105 | wide_106 | *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_105 | wide_106), 238)));
                                    value_144 = vector_82.m128i_i32[0] | v_pshufd(vector_82, 85).m128i_u32[0];
                                    if ((uint32)value_194 != (uint32)value_192 + 1) {
                                    LABEL_265:
                                        value_195 = value_141;
                                        do {
                                            value_196 = *pointer_20;
                                            value_141 = value_195 - 8;
                                            ++pointer_20;
                                            value_144 |= value_196 << value_195;
                                            value_120 = value_195 <= 7;
                                            value_195 -= 8;
                                        } while (!value_120);
                                    }
                                    value_143 += value_192 + 1;
                                }
                                text_6 += 8;
                                --value_163;
                            } while (value_163);
                            ++pointer_41;
                            ++pointer_42;
                            value_120 = value_429 <= value_441;
                            value_429 -= value_441;
                            if (value_120)
                                break;
                            value_120 = vector_199.m128_i32[0] <= 0;
                            vector_199.m128_u64[0] = (uint32)(vector_199.m128_i32[0] - 1);
                        } while (!value_120);
                    LABEL_194:
                        pointer_16 = pointer_45 + 1;
                        if (value_429 > 0)
                            continue;
                        break;
                    }
                    value_197 = 1 - value_429;
                    text_3 = s;
                    value_71 = value_448;
                LABEL_273:
                    pointer_21 = (uint8 *)&mp3_data_ab9390;
                    if (!pointer_44[30])
                        pointer_21 = (uint8 *)&mp3_data_3482780;
                    while (2) {
                        value_198 = pointer_21[value_144 >> 28];
                        if ((value_198 & 8) == 0)
                            value_198 = pointer_21[(value_198 >> 3) + (uint64)((16 * value_144) >> -(value_198 & 3))];
                        value_199 = value_198 & 7;
                        value_141 += value_199;
                        if ((int)value_141 + 8 * (value_143 - value_455) - 24 <= value_71) {
                            value_200 = value_197 - 1;
                            if (!value_200) {
                                value_200 = *pointer_41 >> 1;
                                if (!value_200)
                                    break;
                                ++pointer_41;
                                amount_3 = *pointer_42++;
                            }
                            value_144 <<= value_199;
                            if (value_198 >= 0x80) {
                                if ((value_144 & 0x80000000) != 0)
                                    value_201 = LOW32(amount_3) ^ 0x80000000;
                                else
                                    value_201 = LOW32(amount_3);
                                value_144 *= 2;
                                ++value_141;
                                *(uint32 *)text_6 = value_201;
                                if ((value_198 & 0x40) != 0)
                                    goto LABEL_296;
                            LABEL_287:
                                value_197 = value_200 - 1;
                                if (value_197)
                                    goto LABEL_288;
                            LABEL_300:
                                value_197 = *pointer_41 >> 1;
                                if (!value_197)
                                    break;
                                ++pointer_41;
                                amount_3 = *pointer_42++;
                                if ((value_198 & 0x20) != 0)
                                    goto LABEL_302;
                            LABEL_289:
                                if ((value_198 & 0x10) == 0)
                                    goto LABEL_290;
                            LABEL_306:
                                if ((value_144 & 0x80000000) != 0)
                                    value_204 = LOW32(amount_3) ^ 0x80000000;
                                else
                                    value_204 = LOW32(amount_3);
                                value_144 *= 2;
                                ++value_141;
                                *((uint32 *)text_6 + 3) = value_204;
                                if ((value_141 & 0x80000000) != 0) {
                                LABEL_278:
                                    text_6 += 16;
                                    continue;
                                }
                            } else {
                                if ((value_198 & 0x40) == 0)
                                    goto LABEL_287;
                            LABEL_296:
                                if ((value_144 & 0x80000000) != 0)
                                    value_202 = LOW32(amount_3) ^ 0x80000000;
                                else
                                    value_202 = LOW32(amount_3);
                                value_144 *= 2;
                                ++value_141;
                                *((uint32 *)text_6 + 1) = value_202;
                                value_197 = value_200 - 1;
                                if (!value_197)
                                    goto LABEL_300;
                            LABEL_288:
                                if ((value_198 & 0x20) == 0)
                                    goto LABEL_289;
                            LABEL_302:
                                if ((value_144 & 0x80000000) != 0)
                                    value_203 = LOW32(amount_3) ^ 0x80000000;
                                else
                                    value_203 = LOW32(amount_3);
                                value_144 *= 2;
                                ++value_141;
                                *((uint32 *)text_6 + 2) = value_203;
                                if ((value_198 & 0x10) != 0)
                                    goto LABEL_306;
                            LABEL_290:
                                if ((value_141 & 0x80000000) != 0)
                                    goto LABEL_278;
                            }
                            value_205 = value_141 >> 3;
                            if (value_141 < 0x18) {
                                value_206 = value_141;
                                pointer_22 = (uint8 *)value_143;
                                goto LABEL_321;
                            }
                            value_207 = value_205 + 1;
                            if (value_141 >= 0xF8) {
                                wide_107 = value_144;
                                wide_108 = 0u;
                                wide_109 = 0u;
                                wide_110 = 0u;
                                wide_111 = 0u;
                                wide_112 = 0u;
                                value_208 = value_207 & 0x1FFFFFE0;
                                vector_83.m256i_i32[0] = value_141;
                                vector_83.m256i_i32[1] = value_141;
                                vector_83.m256i_i32[2] = value_141;
                                vector_83.m256i_i32[3] = value_141;
                                vector_83.m256i_i32[4] = value_141;
                                vector_83.m256i_i32[5] = value_141;
                                vector_83.m256i_i32[6] = value_141;
                                vector_83.m256i_i32[7] = value_141;
                                value_209 = value_141 - 8 * value_208;
                                value_210 = 0;
                                vector_84 = v256_paddd(vector_3, vector_83);
                                wide_113 = 0u;
                                wide_114 = 0u;
                                do {
                                    vector_85.m256i_i32[0] = -64;
                                    vector_85.m256i_i32[1] = -64;
                                    vector_85.m256i_i32[2] = -64;
                                    vector_85.m256i_i32[3] = -64;
                                    vector_85.m256i_i32[4] = -64;
                                    vector_85.m256i_i32[5] = -64;
                                    vector_85.m256i_i32[6] = -64;
                                    vector_85.m256i_i32[7] = -64;
                                    vector_86.m256i_i32[0] = -128;
                                    vector_86.m256i_i32[1] = -128;
                                    vector_86.m256i_i32[2] = -128;
                                    vector_86.m256i_i32[3] = -128;
                                    vector_86.m256i_i32[4] = -128;
                                    vector_86.m256i_i32[5] = -128;
                                    vector_86.m256i_i32[6] = -128;
                                    vector_86.m256i_i32[7] = -128;
                                    vector_87.m256i_i32[0] = -192;
                                    vector_87.m256i_i32[1] = -192;
                                    vector_87.m256i_i32[2] = -192;
                                    vector_87.m256i_i32[3] = -192;
                                    vector_87.m256i_i32[4] = -192;
                                    vector_87.m256i_i32[5] = -192;
                                    vector_87.m256i_i32[6] = -192;
                                    vector_87.m256i_i32[7] = -192;
                                    vector_88 = v256_pmovzxbd(AT(Vec128, value_143, value_210));
                                    vector_89 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_210 + 8)),
                                                            v256_paddd(vector_84, vector_85));
                                    *(uint64 *)&wide_115 = vector_89.m256i_i64[0] | wide_113;
                                    *((uint64 *)&wide_115 + 1) = vector_89.m256i_i64[1] | *((uint64 *)&wide_113 + 1);
                                    *(uint64 *)&wide_116 = vector_89.m256i_i64[2] | wide_114;
                                    *((uint64 *)&wide_116 + 1) = vector_89.m256i_i64[3] | *((uint64 *)&wide_114 + 1);
                                    wide_113 = wide_115;
                                    wide_114 = wide_116;
                                    vector_90 = v256_psllvd(v256_pmovzxbd(*(Vec128 *)(value_143 + value_210 + 16)),
                                                            v256_paddd(vector_84, vector_86));
                                    vector_86.m256i_i32[0] = -256;
                                    vector_86.m256i_i32[1] = -256;
                                    vector_86.m256i_i32[2] = -256;
                                    vector_86.m256i_i32[3] = -256;
                                    vector_86.m256i_i32[4] = -256;
                                    vector_86.m256i_i32[5] = -256;
                                    vector_86.m256i_i32[6] = -256;
                                    vector_86.m256i_i32[7] = -256;
                                    *(uint64 *)&wide_117 = vector_90.m256i_i64[0] | wide_109;
                                    *((uint64 *)&wide_117 + 1) = vector_90.m256i_i64[1] | *((uint64 *)&wide_109 + 1);
                                    *(uint64 *)&wide_118 = vector_90.m256i_i64[2] | wide_110;
                                    *((uint64 *)&wide_118 + 1) = vector_90.m256i_i64[3] | *((uint64 *)&wide_110 + 1);
                                    wide_109 = wide_117;
                                    wide_110 = wide_118;
                                    vector_91 = v256_pmovzxbd(*(Vec128 *)(value_143 + value_210 + 24));
                                    value_210 += 32;
                                    vector_92 = v256_psllvd(vector_91, v256_paddd(vector_87, vector_84));
                                    vector_93 = v256_psllvd(vector_88, vector_84);
                                    vector_84 = v256_paddd(vector_84, vector_86);
                                    *(uint64 *)&wide_119 = vector_92.m256i_i64[0] | wide_111;
                                    *((uint64 *)&wide_119 + 1) = vector_92.m256i_i64[1] | *((uint64 *)&wide_111 + 1);
                                    *(uint64 *)&wide_120 = vector_92.m256i_i64[2] | wide_112;
                                    *((uint64 *)&wide_120 + 1) = vector_92.m256i_i64[3] | *((uint64 *)&wide_112 + 1);
                                    wide_111 = wide_119;
                                    wide_112 = wide_120;
                                    *(uint64 *)&wide_121 = vector_93.m256i_i64[0] | wide_107;
                                    *((uint64 *)&wide_121 + 1) = vector_93.m256i_i64[1] | *((uint64 *)&wide_107 + 1);
                                    *(uint64 *)&wide_122 = vector_93.m256i_i64[2] | wide_108;
                                    *((uint64 *)&wide_122 + 1) = vector_93.m256i_i64[3] | *((uint64 *)&wide_108 + 1);
                                    wide_107 = wide_121;
                                    wide_108 = wide_122;
                                } while (value_208 != value_210);
                                wide_125 = JOIN128(*((uint64 *)&wide_113 + 1), wide_115) | JOIN128(*((uint64 *)&wide_107 + 1), wide_121);
                                wide_126 = JOIN128(*((uint64 *)&wide_114 + 1), wide_116) | JOIN128(*((uint64 *)&wide_108 + 1), wide_122);
                                wide_123 = wide_125;
                                wide_124 = wide_126;
                                wide_127 = JOIN128(*((uint64 *)&wide_109 + 1), wide_117) | JOIN128(*((uint64 *)&wide_123 + 1), wide_125);
                                wide_128 = JOIN128(*((uint64 *)&wide_110 + 1), wide_118) | JOIN128(*((uint64 *)&wide_124 + 1), wide_126);
                                *(uint64 *)&wide_129 = wide_119 | wide_117 | wide_125;
                                *((uint64 *)&wide_129 + 1) = *((uint64 *)&wide_111 + 1) | *((uint64 *)&wide_127 + 1);
                                *(uint64 *)&wide_130 = wide_120 | wide_118 | wide_126;
                                *((uint64 *)&wide_130 + 1) = *((uint64 *)&wide_112 + 1) | *((uint64 *)&wide_128 + 1);
                                vector_94 =
                                    (Vec128)(wide_129 | wide_130 | *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_129 | wide_130), 238)));
                                value_144 = vector_94.m128i_i32[0] | v_pshufd(vector_94, 85).m128i_u32[0];
                                if ((uint32)value_208 != value_207) {
                                    vector_4 = (Vec128)mp3_block_ab67b0;
                                    vector_5 = (Vec256)mp3_block_ae8ae0;
                                    vector_6 = (Vec256)mp3_block_aec100;
                                    vector_7 = (Vec128)mp3_block_ab6790;
                                    if ((value_207 & 0x1C) == 0) {
                                        value_206 = value_141 - 8 * value_208;
                                        pointer_22 = (uint8 *)(value_143 + value_208);
                                        goto LABEL_321;
                                    }
                                    goto LABEL_318;
                                }
                                vector_4 = (Vec128)mp3_block_ab67b0;
                                vector_5 = (Vec256)mp3_block_ae8ae0;
                                vector_6 = (Vec256)mp3_block_aec100;
                                vector_7 = (Vec128)mp3_block_ab6790;
                            } else {
                                value_208 = 0;
                                value_209 = value_141;
                            LABEL_318:
                                wide_131 = value_144;
                                value_211 = value_207 & 0x1FFFFFFC;
                                vector_95.m128i_i32[0] = value_209;
                                vector_95.m128i_i32[1] = value_209;
                                vector_95.m128i_i32[2] = value_209;
                                vector_95.m128i_i32[3] = value_209;
                                vector_96 = v_paddd(vector_95, (Vec128)mp3_block_ab8390);
                                value_206 = value_141 - 8 * value_211;
                                pointer_22 = (uint8 *)(value_143 + value_211);
                                do {
                                    vector_97 = v_pmovzxbd((Vec128)AT(uint32, value_143, value_208));
                                    value_208 += 4;
                                    vector_98 = v_psllvd(vector_97, vector_96);
                                    vector_96 = v_paddd(vector_2, vector_96);
                                    vector_99 = (Vec128)(*(uint128 *)&vector_98 | wide_131);
                                    wide_131 |= *(uint128 *)&vector_98;
                                } while (value_211 != value_208);
                                vector_100 = (Vec128)(*(uint128 *)&vector_99 | *(uint128 *)&PUT_DOWN(v_pshufd(vector_99, 238)));
                                value_144 = vector_100.m128i_i32[0] | v_pshufd(vector_100, 85).m128i_u32[0];
                                value_74 = (uint32)value_211 == value_207;
                                value_71 = value_448;
                                if (!value_74) {
                                    do {
                                    LABEL_321:
                                        value_212 = *pointer_22++;
                                        value_144 |= value_212 << value_206;
                                        value_120 = value_206 <= 7;
                                        value_206 -= 8;
                                    } while (!value_120);
                                }
                            }
                            text_3 = s;
                            value_143 += value_205 + 1;
                            value_141 = (value_141 & 0x80000007) - 8;
                            goto LABEL_278;
                        }
                        break;
                    }
                    value_73 = value_451;
                    value_70 = value_447;
                    *((uint32 *)text_3 + 1670) = value_71;
                    value_72 = value_73 + 1;
                    if (value_72 == value_450)
                        goto LABEL_325;
                }
                value_122 = pointer_9[25] << (2 - value_440);
                value_123 = pointer_9[26] << (2 - value_440);
                value_124 = pointer_9[27] << (2 - value_440);
                pointer_10 = (float *)pointer_43;
                if ((uint8)value_121 < 0xAu) {
                    value_125 = 0;
                    goto LABEL_178;
                }
                value_126 = (value_121 - 1) / 3 + 1;
                if ((uint8)value_121 >= 0x2Eu) {
                    *(uint128 *)vector_18.m256i_i8 = value_122;
                    pointer_11 = &dest;
                    value_127 = value_126 & 0x7FFFFFFFFFFFFFF0LL;
                    value_128 = value_126 & 0x7FFFFFFFFFFFFFF0LL;
                    *(uint128 *)&vector_18.m256i_u64[2] = value_123;
                    *(uint128 *)vector_19.m256i_i8 = 0u;
                    vector_19.m256i_i64[2] = 0;
                    vector_19.m256i_i64[3] = 0;
                    vector_20 = v256_pshufb(vector_18, vector_19);
                    vector_21 = v_pbroadcastb((Vec128)value_124);
                    do {
                        *(uint128 *)vector_22.m256i_i8 = *((uint128 *)pointer_11 + 2);
                        vector_22.m256i_i64[2] = 0;
                        vector_22.m256i_i64[3] = 0;
                        *(Vec128 *)vector_23.m256i_i8 = v_pshufb(*(Vec128 *)vector_22.m256i_i8, vector_7);
                        vector_23.m256i_i64[2] = 0;
                        vector_23.m256i_i64[3] = 0;
                        vector_24 = v256_paddb(
                            v256_pblendvb(v256_permq(vector_23, 96),
                                          v256_pshufb(v256_pblendvb(v256_permq(*(Vec256 *)pointer_11, 78), *(Vec256 *)pointer_11, vector_5),
                                                      vector_6),
                                          (Vec256)mp3_block_aed4c0),
                            vector_20);
                        vector_25 = v256_pblendvb(vector_22, *(Vec256 *)pointer_11, (Vec256)mp3_block_aea5a0);
                        vector_26 = v_palignr(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)vector_24.m256i_i8, 6);
                        vector_27 = v_palignr(*(Vec128 *)&vector_24.m256i_u64[2], *(Vec128 *)&vector_24.m256i_u64[2], 11);
                        vector_28 =
                            v_paddb((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)vector_25.m256i_i8, (Vec128)mp3_block_ab5d90)) |
                                             *(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)&vector_25.m256i_u64[2], (Vec128)mp3_block_ab67a0))),
                                    vector_21);
                        vector_29 = v_palignr(vector_28, vector_26, 5);
                        vector_30 = v_palignr(vector_27, vector_28, 5);
                        *(Vec128 *)vector_31.m256i_i8 = v_palignr(*(Vec128 *)&vector_24.m256i_u64[2], vector_29, 5);
                        *(Vec128 *)&vector_31.m256i_u64[2] = v_palignr(vector_30, v_palignr(vector_26, vector_27, 5), 5);
                        *((Vec128 *)pointer_11 + 2) = v_pshufb(v_palignr(vector_29, vector_30, 5), *(Vec128 *)ymmword_AEAE40.m256_f32);
                        *(Vec256 *)pointer_11 = v256_pshufb(vector_31, (Vec256)mp3_block_aeae40);
                        pointer_11 += 6;
                        value_128 -= 16;
                    } while (value_128);
                    vector_2 = vector_200;
                    text_3 = s;
                    if (value_126 == value_127)
                        goto LABEL_179;
                    if ((value_126 & 0xC) == 0) {
                        value_125 = 3 * value_127;
                        do {
                        LABEL_178:
                            buffer_1[value_125 - 8] += value_122;
                            buffer_1[value_125 - 7] += value_123;
                            buffer_1[value_125 - 6] += value_124;
                            value_125 += 3LL;
                        } while (value_125 < value_121);
                        goto LABEL_179;
                    }
                } else {
                    value_127 = 0;
                }
                pointer_12 = (uint64 *)&buffer_1[3 * value_127 - 8];
                value_125 = 3 * (value_126 & 0x7FFFFFFFFFFFFFFCLL);
                value_129 = value_127 - (value_126 & 0x7FFFFFFFFFFFFFFCLL);
                vector_32 = v_punpcklbw(v_pshufb(v_punpcklbw((Vec128)value_122, (Vec128)value_123), (Vec128)mp3_block_ab70b0),
                                        v_pbroadcastb((Vec128)value_124));
                do {
                    vector_33 = (Vec128)*pointer_12;
                    vector_33.m128i_i32[2] = *((uint32 *)pointer_12 + 2);
                    vector_34 = v_paddb(vector_33, v_pshufb(vector_32, vector_4));
                    *pointer_12 = vector_34.m128i_i64[0];
                    *((uint32 *)pointer_12 + 2) = vector_34.m128i_i32[2];
                    pointer_12 = (uint64 *)((char *)pointer_12 + 12);
                    value_129 += 4LL;
                } while (value_129);
                text_3 = s;
                if (value_126 == (value_126 & 0x7FFFFFFFFFFFFFFCLL))
                    goto LABEL_179;
                goto LABEL_178;
            }
        LABEL_325:
            value_213 = (uint8)text_3[6155];
            if ((value_213 & 0x10) == 0) {
                text_8 = (char *)pointer_47;
                if ((value_213 & 0xFFFFFFE0) == 0x60) {
                    value_214 = -4;
                    do {
                        vector_101 = *(Vec128 *)&text_8[4 * value_214 - 2288];
                        vector_102 = *(Vec128 *)&text_8[4 * value_214 + 16];
                        *(Vec128 *)&text_8[4 * value_214 - 2288] = v_addps(vector_101, vector_102);
                        *(Vec128 *)&text_8[4 * value_214 + 16] = v_subps(vector_101, vector_102);
                        value_214 += 4LL;
                    } while (value_214 < 0x239);
                }
                goto LABEL_402;
            }
            value_215 = AT(uint8, value_70, 18);
            value_216 = AT(uint8, value_70, 17);
            value_217 = *(uint64 *)value_70;
            value_218 = 0;
            *(uint32 *)buffer_1 = -1;
            dest = -1;
            value_219 = value_215 != 0;
            value_220 = value_216 + value_215;
            if (value_220) {
                pointer_23 = (float *)pointer_47;
                for (j = 0; j != value_220; ++j) {
                    value_221 = AT(uint8, value_217, j);
                    if (AT(uint8, value_217, j)) {
                        value_222 = 0;
                        while (pointer_23[value_222] == 0.0 && pointer_23[value_222 + 1] == 0.0) {
                            value_222 += 2LL;
                            if (value_222 >= value_221)
                                goto LABEL_333;
                        }
                        *(uint32 *)&buffer_1[4 * ((uint32)j % 3) - 8] = j;
                    } else {
                        value_221 = 0;
                    }
                LABEL_333:
                    pointer_23 += value_221;
                }
            }
            if (value_216) {
                value_223 = HIGH32(dest);
                if ((int)dest > HIGH_INT32(dest))
                    value_223 = dest;
                if (value_223 <= *(int *)buffer_1)
                    value_223 = *(uint32 *)buffer_1;
                *(uint32 *)buffer_1 = value_223;
                HIGH32(dest) = value_223;
                LOW32(dest) = value_223;
            }
            LOW8(value_218) = value_219;
            text_3 = s;
            pointer_24 = (uint8 **)value_447;
            value_224 = 2 * value_218 + 1;
            value_225 = value_224;
            text_9 = (char *)pointer_50 + (int)(value_220 - value_224);
            value_226 = value_220 - 2 * value_224;
            value_227 = 0;
            text_10 = &text_9[-value_225];
            value_228 = -value_225;
            do {
                if (*(uint32 *)&buffer_1[4 * value_227 - 8] < value_226 + (int)value_227)
                    value_229 = text_10[value_227];
                else
                    value_229 = ((char)(16 * s[6153]) >> 7) & 3;
                text_9[value_227++] = value_229;
            } while (value_227 + value_228);
            pointer_25 = *pointer_24;
            value_230 = s[6153];
            value_231 = 7;
            value_232 = **pointer_24;
            if ((value_230 & 8) == 0)
                value_231 = 64;
            if (value_232)
                break;
        LABEL_401:
            value_70 = value_447;
        LABEL_402:
            if ((int)value_450 > 0) {
                pointer_26 = 0;
                do {
                    value_255 = AT(uint8, value_70, 16);
                    value_256 = (uint8)text_3[6154];
                    value_447 = value_70;
                    pointer_45 = pointer_26;
                    value_257 = (2 * (value_255 != 0))
                                << (((value_256 >> 2) & 3) + 3 * (((text_3[6153] & 0x10) != 0) + (((uint8)text_3[6153] >> 3) & 1)) == 2);
                    if (AT(uint8, value_70, 18)) {
                        value_258 = 9LL * (uint64)pointer_26;
                        value_259 = AT(uint8, value_70, 17);
                        value_260 = (int64)&text_23[2304 * (uint64)pointer_26];
                        value_261 = *(uint8 *)(*(uint64 *)value_70 + value_259);
                        if (value_261) {
                            value_262 = value_259 + *(uint64 *)value_70;
                            text_14 = (char *)src;
                            pointer_27 = (int *)(value_260 + 72 * value_257);
                            do {
                                value_263 = 0;
                                text_15 = text_14;
                                pointer_28 = &pointer_27[2 * value_261];
                                do {
                                    text_15 += 12;
                                    *(uint32 *)text_14 = pointer_27[value_263];
                                    value_264 = pointer_27[value_261 + value_263++];
                                    *((uint32 *)text_14 + 1) = value_264;
                                    value_265 = *pointer_28++;
                                    *((uint32 *)text_14 + 2) = value_265;
                                    text_14 += 12;
                                } while (value_261 != (uint32)value_263);
                                value_261 = AT(uint8, value_262, 3);
                                value_262 += 3;
                                pointer_27 = pointer_28;
                            } while (value_261);
                        } else {
                            text_15 = (char *)src;
                        }
                        memcpy((void *)(value_260 + 72 * value_257), src, text_15 - (uint8 *)src);
                        if (!value_255) {
                            value_70 = value_447;
                            text_3 = s;
                            value_271 = value_260;
                            value_269 = AT(uint8, value_447, 15);
                            value_270 = (int64)&s[128 * value_258];
                            if (value_269 == 2)
                                goto LABEL_421;
                            goto LABEL_425;
                        }
                        vector_120 = (Vec128)mp3_block_ab6eb0;
                        vector_121 = (Vec128)mp3_block_ab70c0;
                        vector_122 = (Vec128)mp3_block_ab7d10;
                        vector_123 = (Vec128)mp3_block_ab70d0;
                        text_3 = s;
                        text_16 = text_23;
                        value_70 = value_447;
                        value_266 = value_257 - 1;
                    } else {
                        vector_120 = (Vec128)mp3_block_ab6eb0;
                        vector_121 = (Vec128)mp3_block_ab70c0;
                        vector_122 = (Vec128)mp3_block_ab7d10;
                        vector_123 = (Vec128)mp3_block_ab70d0;
                        text_16 = text_23;
                        value_266 = 31;
                        value_260 = (int64)&text_23[2304 * (uint64)pointer_26];
                    }
                    pointer_29 = (Vec128 *)(value_260 + 88);
                    value_267 = value_266 + 1;
                    do {
                        vector_124 = (Vec128)v_permilps((Vec128)pointer_29[-2], 27);
                        vector_125 = pointer_29[-1];
                        --value_267;
                        vector_126 = v_mulps(vector_124, vector_121);
                        vector_127 = v_addps(v_mulps(vector_125, vector_121), v_mulps(vector_124, vector_120));
                        vector_128 = v_subps(v_mulps(vector_125, vector_120), vector_126);
                        vector_129 = v_mulps(*pointer_29, vector_122);
                        vector_130 = v_mulps(vector_123, *pointer_29);
                        pointer_29[-1] = vector_128;
                        pointer_29[-2] = v_shufps(vector_127, vector_127, 27);
                        vector_131 = (Vec128)v_permilps((Vec128)pointer_29[-3], 27);
                        vector_132 = v_mulps(vector_123, vector_131);
                        vector_133 = v_addps(vector_130, v_mulps(vector_131, vector_122));
                        *pointer_29 = v_subps(vector_129, vector_132);
                        pointer_29[-3] = v_shufps(vector_133, vector_133, 27);
                        pointer_29 = (Vec128 *)((char *)pointer_29 + 72);
                    } while (value_267 > 1);
                    value_268 = 9LL * (uint64)pointer_26;
                    value_269 = AT(uint8, value_70, 15);
                    value_270 = (int64)&text_3[128 * value_268];
                    if (value_255) {
                        text_17 = &text_16[256 * value_268];
                        drmp3_L3_imdct36(value_260, value_270, &mp3_data_3482a70, value_257);
                        value_70 = value_447;
                        text_3 = s;
                        value_271 = (int64)&text_17[72 * value_257];
                        value_270 += 36 * value_257;
                    } else {
                        value_271 = value_260;
                    }
                    if (value_269 == 2) {
                    LABEL_421:
                        pointer_30 = pointer_45;
                        value_272 = 0;
                        value_273 = 33 - value_257;
                        do {
                            amount_13 = *(float *)(value_271 + 2 * value_272 + 12);
                            amount_14 = *(float *)(value_271 + 2 * value_272 + 24);
                            amount_15 = *(float *)(value_271 + 2 * value_272 + 36);
                            amount_16 = *(float *)(value_271 + 2 * value_272 + 48);
                            amount_17 = *(float *)(value_271 + 2 * value_272 + 60);
                            amount_18 = *(float *)(value_271 + 2 * value_272);
                            amount_19 = *(float *)(value_271 + 2 * value_272 + 16);
                            amount_20 = *(float *)(value_271 + 2 * value_272 + 40);
                            amount_21 = *(float *)(value_271 + 2 * value_272 + 52);
                            amount_22 = *(float *)(value_271 + 2 * value_272 + 4);
                            --value_273;
                            amount_23 = amount_13 + amount_14;
                            amount_24 = amount_14 - amount_13;
                            amount_25 = (float)(amount_16 - amount_15) * 0.86602539;
                            amount_59 = *(float *)(value_271 + 2 * value_272 + 32);
                            amount_58 = *(float *)(value_271 + 2 * value_272 + 20);
                            amount_26 = *(float *)(value_271 + 2 * value_272 + 28);
                            amount_27 = amount_23 * 0.86602539;
                            amount_28 = (float)-(float)((float)(amount_15 + amount_16) * 0.5) - amount_18;
                            amount_29 = (float)(amount_15 + amount_16) - amount_18;
                            amount_30 = amount_17 - (float)(amount_24 * 0.5);
                            amount_31 = amount_17 + amount_24;
                            amount_32 = amount_28 - amount_27;
                            amount_33 = amount_30 + amount_25;
                            amount_34 = amount_30 - amount_25;
                            amount_35 = (float)((float)(amount_27 + amount_28) * 0.60876143) + (float)(amount_33 * 0.79335332);
                            amount_36 = (float)(0.79335332 * (float)(amount_27 + amount_28)) + (float)(amount_33 * -0.60876143);
                            amount_37 = (float)(amount_29 * 0.38268343) + (float)(amount_31 * -0.9238795);
                            amount_38 = (float)(amount_32 * 0.13052619) + (float)(amount_34 * 0.99144489);
                            amount_39 = (float)(amount_19 + amount_26) * 0.86602539;
                            amount_40 = amount_26 - amount_19;
                            amount_41 = (float)(0.99144489 * amount_32) + (float)(amount_34 * -0.13052619);
                            amount_42 = (float)(amount_21 - amount_20) * 0.86602539;
                            amount_43 = (float)(amount_20 + amount_21) - amount_22;
                            amount_44 = (float)-(float)((float)(amount_20 + amount_21) * 0.5) - amount_22;
                            amount_45 = amount_44 + amount_39;
                            amount_46 = amount_44 - amount_39;
                            amount_47 = *(float *)(value_271 + 2 * value_272 + 64);
                            amount_57 = amount_46;
                            amount_48 = amount_47 - (float)(amount_40 * 0.5);
                            amount_49 = amount_47 + amount_40;
                            amount_60 = *(float *)(value_271 + 2 * value_272 + 44);
                            amount_50 = amount_48 - amount_42;
                            amount_51 = amount_42 + amount_48;
                            amount_52 = *(float *)(value_271 + 2 * value_272 + 8);
                            amount_61 = amount_50;
                            amount_53 = (float)(amount_45 * 0.60876143) + (float)(amount_51 * 0.79335332);
                            vector_134 = (Vec128) * (uint32 *)(value_271 + 2 * value_272 + 68);
                            amount_54 = (float)(amount_43 * 0.38268343) + (float)(amount_49 * -0.9238795);
                            wide_134 = *(uint32 *)(value_271 + 2 * value_272 + 56);
                            *(uint64 *)(value_271 + 2 * value_272 + 16) = *(uint64 *)(value_270 + value_272 + 16);
                            vector_199 = vector_134;
                            *(uint128 *)(value_271 + 2 * value_272) = AT(uint128, value_270, value_272);
                            vector_134.m128_i32[0] = *(uint32 *)(value_270 + value_272 + 24);
                            *(float *)(value_270 + value_272 + 24) = amount_36;
                            *(float *)(value_271 + 2 * value_272 + 24) =
                                (float)(vector_134.m128_f32[0] * 0.99144489) + (float)(amount_35 * -0.13052619);
                            *(float *)(value_271 + 2 * value_272 + 44) =
                                (float)(0.13052619 * vector_134.m128_f32[0]) + (float)(amount_35 * 0.99144489);
                            vector_134.m128_i32[0] = *(uint32 *)(value_270 + value_272 + 28);
                            *(float *)(value_270 + value_272 + 28) = (float)(0.9238795 * amount_29) + (float)(amount_31 * 0.38268343);
                            *(float *)(value_271 + 2 * value_272 + 28) =
                                (float)(vector_134.m128_f32[0] * 0.9238795) + (float)(-0.38268343 * amount_37);
                            vector_135.m128_u64[0] = 0x3F4B1934BF1BD7CALL;
                            vector_135.m128_u64[1] = 0x3F4B1934BF1BD7CALL;
                            *(float *)(value_271 + 2 * value_272 + 40) =
                                (float)(0.38268343 * vector_134.m128_f32[0]) + (float)(0.9238795 * amount_37);
                            vector_136.m128_f32[0] = amount_38;
                            vector_136.m128_f32[1] = amount_38;
                            vector_136.m128_f32[2] = amount_38;
                            vector_136.m128_f32[3] = amount_38;
                            vector_137.m128_u64[0] = 0x3F1BD7CA3F4B1934LL;
                            vector_137.m128_u64[1] = 0x3F1BD7CA3F4B1934LL;
                            vector_134.m128_i32[0] = *(uint32 *)(value_270 + value_272 + 32);
                            vector_134.m128_i32[1] = vector_134.m128_i32[0];
                            vector_134.m128_i32[2] = vector_134.m128_i32[0];
                            vector_134.m128_i32[3] = vector_134.m128_i32[0];
                            *(float *)(value_270 + value_272 + 32) = amount_41;
                            *(uint64 *)(value_271 + 2 * value_272 + 32) =
                                v_fmadd231ps(v_mulps(vector_135, vector_136), vector_137, vector_134).m128_u64[0];
                            vector_134.m128_i32[0] = *(uint32 *)(value_270 + value_272 + 24);
                            *(float *)(value_270 + value_272 + 24) = (float)(0.79335332 * amount_45) + (float)(amount_51 * -0.60876143);
                            *(float *)(value_271 + 2 * value_272 + 48) =
                                (float)(vector_134.m128_f32[0] * 0.99144489) + (float)(amount_53 * -0.13052619);
                            *(float *)(value_271 + 2 * value_272 + 68) =
                                (float)(0.13052619 * vector_134.m128_f32[0]) + (float)(amount_53 * 0.99144489);
                            amount_55 = *(float *)(value_270 + value_272 + 28);
                            *(float *)(value_270 + value_272 + 28) = (float)(amount_43 * 0.9238795) + (float)(amount_49 * 0.38268343);
                            *(float *)(value_271 + 2 * value_272 + 52) = (float)(amount_55 * 0.9238795) + (float)(amount_54 * -0.38268343);
                            vector_138 = vector_199;
                            *(float *)(value_271 + 2 * value_272 + 64) = (float)(0.38268343 * amount_55) + (float)(amount_54 * 0.9238795);
                            vector_139.m128_i32[0] = *(uint32 *)(value_270 + value_272 + 32);
                            vector_139.m128_i32[1] = vector_139.m128_i32[0];
                            vector_139.m128_i32[2] = vector_139.m128_i32[0];
                            vector_139.m128_i32[3] = vector_139.m128_i32[0];
                            vector_140.m128_f32[0] = (float)(amount_57 * 0.13052619) + (float)(0.99144489 * amount_61);
                            vector_140.m128_f32[1] = vector_140.m128_f32[0];
                            vector_140.m128_f32[2] = vector_140.m128_f32[0];
                            vector_140.m128_f32[3] = vector_140.m128_f32[0];
                            *(float *)(value_270 + value_272 + 32) = (float)(0.99144489 * amount_57) + (float)(amount_61 * -0.13052619);
                            *(uint64 *)(value_271 + 2 * value_272 + 56) =
                                v_fmadd231ps(v_mulps(vector_135, vector_140), vector_137, vector_139).m128_u64[0];
                            *(float *)&value_274 = amount_59 - amount_58;
                            vector_140.m128_f32[0] = (float)-(float)((float)(*(float *)&wide_134 + amount_60) * 0.5) - amount_52;
                            vector_139.m128_f32[0] = 0.86602539 * (float)(amount_58 + amount_59);
                            wide_135 = *(uint32 *)(value_270 + value_272 + 32);
                            vector_141.m256_f32[0] = (float)(*(float *)&wide_134 + amount_60) - amount_52;
                            vector_141.m256_f32[1] = vector_141.m256_f32[0];
                            vector_141.m256_f32[2] = vector_141.m256_f32[0];
                            vector_141.m256_f32[3] = vector_141.m256_f32[0];
                            vector_141.m256_f32[4] = vector_141.m256_f32[0];
                            vector_141.m256_f32[5] = vector_141.m256_f32[0];
                            vector_141.m256_f32[6] = vector_141.m256_f32[0];
                            vector_141.m256_f32[7] = vector_141.m256_f32[0];
                            vector_136.m128_f32[0] = vector_140.m128_f32[0] - vector_139.m128_f32[0];
                            *((float *)&value_274 + 1) = 0.86602539 * (float)(*(float *)&wide_134 - amount_60);
                            vector_142.m256_f32[0] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[1] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[2] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[3] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[4] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[5] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[6] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            vector_142.m256_f32[7] = vector_139.m128_f32[0] + vector_140.m128_f32[0];
                            wide_136 = *(uint128 *)vector_142.m256_f32;
                            vector_139.m128_f32[0] = (float)(vector_138.m128_f32[0] - (float)((float)(amount_59 - amount_58) * 0.5)) -
                                                     *((float *)&value_274 + 1);
                            vector_143 = vector_138;
                            vector_143.m128_f32[1] = vector_138.m128_f32[0] - (float)((float)(amount_59 - amount_58) * 0.5);
                            vector_144 = *(Vec128 *)vector_141.m256_f32;
                            vector_144.m128_i32[1] = wide_136;
                            vector_145 = v_addps((Vec128)value_274, vector_143);
                            vector_146 =
                                v_fmadd132ps(vector_144, v_mulps(vector_145, (Vec128)mp3_block_ab5b80), (Vec128)(*(int128 *)0xAB6C00LL));
                            vector_147 = (Vec128)0x3F7DCF55u;
                            vector_147.m128_f32[0] =
                                (float)(vector_136.m128_f32[0] * 0.13052619) + (float)(0.99144489 * vector_139.m128_f32[0]);
                            *(float *)(value_270 + value_272 + 32) =
                                (float)(0.99144489 * vector_136.m128_f32[0]) + (float)(-0.13052619 * vector_139.m128_f32[0]);
                            vector_148 = v_shufps(vector_146, vector_145, 20);
                            *(Vec128 *)vector_149.m256_f32 = v_shufps(vector_146, vector_147, 1);
                            *(uint64 *)&vector_149.m256_f32[4] = 0;
                            *(uint64 *)&vector_149.m256_f32[6] = 0;
                            vector_146.m128_u64[0] = wide_135;
                            vector_146.m128_u64[1] = wide_135;
                            *(Vec128 *)vector_150.m256_f32 = vector_146;
                            *(uint64 *)&vector_150.m256_f32[4] = 0;
                            *(uint64 *)&vector_150.m256_f32[6] = 0;
                            *(uint128 *)vector_151.m256_f32 = *(uint128 *)vector_142.m256_f32;
                            *(Vec128 *)&vector_151.m256_f32[4] = vector_148;
                            vector_152 = v256_blendps(vector_149, vector_151, 240);
                            *(uint128 *)vector_149.m256_f32 = *(uint64 *)(value_270 + value_272 + 24);
                            *(uint64 *)&vector_149.m256_f32[4] = 0;
                            *(uint64 *)&vector_149.m256_f32[6] = 0;
                            *(Vec128 *)vector_153.m256i_i8 = v_shufps(*(Vec128 *)vector_149.m256_f32, *(Vec128 *)vector_149.m256_f32, 20);
                            vector_153.m256i_i64[2] = 0;
                            vector_153.m256i_i64[3] = 0;
                            AT(Vec256, value_270, value_272) = v256_fmadd132ps(
                                v256_blendps((Vec256)v256_permilps(
                                                 (Vec256)v256_blendps(
                                                     v256_blendps(v256_blendps((Vec256)v256_permpd(vector_153, 212), vector_150, 15),
                                                                  vector_142, 64),
                                                     vector_141, 128),
                                                 (Vec256)mp3_block_ae8de0),
                                             vector_149, 3),
                                v256_mulps(vector_152, mp3_block_ae7d40), (*(Vec256 *)0xAE9CA0LL));
                            value_272 += 36;
                        } while (value_273 > 1);
                        goto LABEL_426;
                    }
                LABEL_425:
                    drmp3_L3_imdct36(value_271, value_270, (int64)&mp3_data_3482a70 + 72 * (value_269 == 3), 32 - value_257);
                    value_70 = value_447;
                    text_3 = s;
                    pointer_30 = pointer_45;
                LABEL_426:
                    value_275 = value_260 + 140;
                    value_276 = -2;
                    do {
                        *(uint8 *)(value_275 - 61) ^= 0x80u;
                        *(uint8 *)(value_275 - 53) ^= 0x80u;
                        *(uint8 *)(value_275 - 45) ^= 0x80u;
                        *(uint8 *)(value_275 - 37) ^= 0x80u;
                        *(uint8 *)(value_275 - 29) ^= 0x80u;
                        *(uint8 *)(value_275 - 21) ^= 0x80u;
                        *(uint8 *)(value_275 - 13) ^= 0x80u;
                        *(uint8 *)(value_275 - 5) ^= 0x80u;
                        AT(uint8, value_275, 3) ^= 0x80u;
                        value_276 += 2;
                        value_275 += 144;
                    } while (value_276 < 0x1E);
                    pointer_26 = pointer_30 + 1;
                    value_70 += 32;
                } while (pointer_26 != (uint8 *)value_450);
            }
            pointer_6 = pointer_46;
            pointer_7 = text_23;
            value_68 = value_449;
            drmp3d_synth_granule(*(void **)vector_201.m256_f32);
            value_449 = 1152LL * (int)pointer_6[1] + value_68;
            value_66 = 1;
            value_67 = 0;
            if ((((uint8)(*(uint8 *)(*(uint64 *)vector_202.m256_f32 + 1LL) & 8) >> 3) & (uint8)pointer_48) == 0) {
                text_2 = s;
                value_63 = *((uint32 *)s + 1671);
                value_65 = (uint32)(*((uint32 *)s + 1670) + 7) >> 3;
            LABEL_437:
                value_278 = value_63 >> 3;
                value_279 = 511;
                value_280 = value_278 - value_65;
                if ((int)(value_278 - value_65) < 511)
                    value_279 = value_278 - value_65;
                if (value_280 > 0) {
                    value_281 = value_278 - 511;
                    if ((uint32)value_280 >= 0x200)
                        value_65 = value_281;
                    memmove(text_2 + 6156, (char *)pointer_49 + value_65, value_279);
                    text_2 = s;
                }
                value_282 = n;
                *((uint32 *)text_2 + 1536) = value_279;
                value_283 = value_282;
            LABEL_567:
                value_418 = 384;
                if ((~text_2[6153] & 6) != 0)
                    value_418 = 0x480u >> ((text_2[6153] & 0xE) == 2);
                return value_283 * value_418;
            }
        }
        text_11 = text_23;
        value_233 = 0;
        pointer_40 = pointer_25;
        value_437 = AT(uint16, value_447, 44) & 1;
        while (1) {
            text_12 = text_3;
            value_235 = text_3[6155];
            if ((int)value_233 <= *(uint32 *)&buffer_1[4 * ((uint32)value_233 % 3) - 8] ||
                (value_236 = (uint8)text_12[value_233 + 22887], value_231 <= (uint32)value_236)) {
                if ((value_235 & 0x20) == 0)
                    goto LABEL_356;
                LOW32(value_241) = 0;
                if (value_232 >= 4u) {
                    value_241 = 0;
                    do {
                        vector_103 = *(Vec128 *)&text_11[4 * value_241];
                        vector_104 = *(Vec128 *)&text_11[4 * value_241 + 2304];
                        *(Vec128 *)&text_11[4 * value_241] = v_addps(vector_103, vector_104);
                        *(Vec128 *)&text_11[4 * value_241 + 2304] = v_subps(vector_103, vector_104);
                        value_241 += 4LL;
                    } while (value_241 < (uint32)value_232 - 3);
                }
                if ((uint32)value_241 >= value_232)
                    goto LABEL_356;
                value_242 = (uint32)value_241;
                value_243 = value_232 - (uint64)(uint32)value_241;
                if (value_243 < 4) {
                    value_244 = value_242;
                    goto LABEL_398;
                }
                if (value_243 >= 0x10) {
                    value_252 = (int64)&text_11[4 * value_242 + 2336];
                    value_253 = 0;
                    value_251 = value_243 & 0xFFFFFFFFFFFFFFF0LL;
                    do {
                        vector_114 = *(Vec256 *)&text_11[4 * value_242 + 4 * value_253];
                        vector_115 = *(Vec256 *)(value_252 + 4 * value_253 - 32);
                        vector_116 = *(Vec256 *)(value_252 + 4 * value_253 - 2304);
                        vector_117 = *(Vec256 *)(value_252 + 4 * value_253);
                        *(Vec256 *)&text_11[4 * value_242 + 4 * value_253] = v256_addps(vector_114, vector_115);
                        *(Vec256 *)(value_252 + 4 * value_253 - 2304) = v256_addps(vector_116, vector_117);
                        *(Vec256 *)(value_252 + 4 * value_253 - 32) = v256_subps(vector_114, vector_115);
                        *(Vec256 *)(value_252 + 4 * value_253) = v256_subps(vector_116, vector_117);
                        value_253 += 16;
                    } while (value_251 != value_253);
                    if (value_243 == value_251)
                        goto LABEL_356;
                    if ((value_243 & 0xC) == 0) {
                        value_244 = value_242 + value_251;
                        do {
                        LABEL_398:
                            amount_12 = *(float *)&text_11[4 * value_244];
                            wide_133 = *(uint32 *)&text_11[4 * value_244 + 2304];
                            *(float *)&text_11[4 * value_244] = amount_12 + *(float *)&wide_133;
                            *(float *)&text_11[4 * value_244++ + 2304] = amount_12 - *(float *)&wide_133;
                        } while (value_232 != value_244);
                        goto LABEL_356;
                    }
                } else {
                    value_251 = 0;
                }
                value_254 = value_243 & 0xFFFFFFFFFFFFFFFCLL;
                value_244 = (value_243 & 0xFFFFFFFFFFFFFFFCLL) + value_242;
                text_13 = &text_11[4 * value_242];
                do {
                    vector_118 = *(Vec128 *)&text_13[4 * value_251];
                    vector_119 = *(Vec128 *)&text_13[4 * value_251 + 2304];
                    *(Vec128 *)&text_13[4 * value_251] = v_addps(vector_118, vector_119);
                    *(Vec128 *)&text_13[4 * value_251 + 2304] = v_subps(vector_118, vector_119);
                    value_251 += 4LL;
                } while (value_254 != value_251);
                if (value_243 == value_254)
                    goto LABEL_356;
                goto LABEL_398;
            }
            value_237 = 0;
            value_238 = (value_235 & 0x20) == 0;
            if ((value_230 & 8) != 0) {
                amount_10 = mp3_data_3482a30[2 * value_236];
                amount_9 = mp3_data_3482a30[2 * value_236 + 1];
            } else {
                amount_9 = 1.0;
                value_239 = (uint32)(value_236 + 1) >> 1 << value_437;
                do {
                    value_240 = 120;
                    if (value_239 < 0x78)
                        value_240 = value_239;
                    value_120 = (int)value_239 <= value_240;
                    value_239 -= value_240;
                    amount_9 = amount_9 * (float)((float)(0x40000000u >> ((uint32)value_240 >> 2)) * mp3_data_ab7500[value_240 & 3]);
                } while (!value_120);
                if ((value_236 & 1) != 0) {
                    amount_10 = amount_9;
                    amount_9 = 1.0;
                } else {
                    amount_10 = 1.0;
                }
                pointer_25 = pointer_40;
            }
            LOW8(value_237) = value_238;
            wide_132 = *((uint32 *)&mp3_data_aeea58 + value_237);
            value_245 = value_232;
            *(float *)&value_246 = *(float *)&wide_132 * amount_10;
            *(float *)&value_247 = *(float *)&wide_132 * amount_9;
            if (value_232 >= 4u) {
                if (value_232 < 0x20u) {
                    value_248 = 0;
                LABEL_384:
                    value_250 = value_248;
                    vector_111.m128_i32[0] = value_246;
                    vector_111.m128_i32[1] = value_246;
                    vector_111.m128_i32[2] = value_246;
                    vector_111.m128_i32[3] = value_246;
                    vector_112.m128_i32[0] = value_247;
                    vector_112.m128_i32[1] = value_247;
                    vector_112.m128_i32[2] = value_247;
                    vector_112.m128_i32[3] = value_247;
                    value_248 = (uint32)value_245 & 0xFFFFFFFC;
                    do {
                        vector_113 = *(Vec128 *)&text_11[4 * value_250];
                        *(Vec128 *)&text_11[4 * value_250 + 2304] = v_mulps(vector_112, vector_113);
                        *(Vec128 *)&text_11[4 * value_250] = v_mulps(vector_111, vector_113);
                        value_250 += 4;
                    } while (value_248 != value_250);
                    if ((uint32)value_248 == (uint32)value_245)
                        goto LABEL_356;
                    goto LABEL_387;
                }
                vector_105.m256_f32[0] = *(float *)&wide_132 * amount_10;
                LOW32(vector_105.m256_f32[1]) = value_246;
                LOW32(vector_105.m256_f32[2]) = value_246;
                LOW32(vector_105.m256_f32[3]) = value_246;
                LOW32(vector_105.m256_f32[4]) = value_246;
                LOW32(vector_105.m256_f32[5]) = value_246;
                LOW32(vector_105.m256_f32[6]) = value_246;
                LOW32(vector_105.m256_f32[7]) = value_246;
                LOW32(vector_106.m256_f32[0]) = value_247;
                LOW32(vector_106.m256_f32[1]) = value_247;
                LOW32(vector_106.m256_f32[2]) = value_247;
                LOW32(vector_106.m256_f32[3]) = value_247;
                LOW32(vector_106.m256_f32[4]) = value_247;
                LOW32(vector_106.m256_f32[5]) = value_247;
                LOW32(vector_106.m256_f32[6]) = value_247;
                LOW32(vector_106.m256_f32[7]) = value_247;
                value_249 = 0;
                value_248 = value_232 & 0xE0;
                do {
                    vector_107 = *(Vec256 *)&text_11[value_249];
                    vector_108 = *(Vec256 *)&text_11[value_249 + 32];
                    vector_109 = *(Vec256 *)&text_11[value_249 + 64];
                    vector_110 = *(Vec256 *)&text_11[value_249 + 96];
                    *(Vec256 *)&text_11[value_249 + 2304] = v256_mulps(vector_106, vector_107);
                    *(Vec256 *)&text_11[value_249 + 2336] = v256_mulps(vector_106, vector_108);
                    *(Vec256 *)&text_11[value_249 + 2368] = v256_mulps(vector_106, vector_109);
                    *(Vec256 *)&text_11[value_249 + 2400] = v256_mulps(vector_106, vector_110);
                    *(Vec256 *)&text_11[value_249] = v256_mulps(vector_105, vector_107);
                    *(Vec256 *)&text_11[value_249 + 32] = v256_mulps(vector_105, vector_108);
                    *(Vec256 *)&text_11[value_249 + 64] = v256_mulps(vector_105, vector_109);
                    *(Vec256 *)&text_11[value_249 + 96] = v256_mulps(vector_105, vector_110);
                    value_249 += 128;
                } while ((uint32)value_245 >> 5 << 7 != value_249);
                if ((uint32)value_248 == (uint32)value_245)
                    goto LABEL_356;
                if ((value_245 & 0x1C) != 0)
                    goto LABEL_384;
            } else {
                value_248 = 0;
            }
            do {
            LABEL_387:
                amount_11 = *(float *)&text_11[4 * value_248];
                *(float *)&text_11[4 * value_248 + 2304] = *(float *)&value_247 * amount_11;
                *(float *)&text_11[4 * value_248++] = *(float *)&value_246 * amount_11;
            } while (value_245 != value_248);
        LABEL_356:
            value_234 = pointer_25[value_233];
            value_233 = (uint32)(value_233 + 1);
            text_3 = s;
            text_11 += 4 * value_234;
            value_232 = pointer_25[value_233];
            if (!value_232)
                goto LABEL_401;
        }
    }
    if (value_449) {
        value_60 = (uint8)pointer_5[3] >> 6;
        if (value_60 == 3) {
            value_436 = 0;
        } else if (value_60 == 1) {
            value_436 = 4 * (((uint8)pointer_5[3] >> 4) & 3) + 4;
        } else {
            value_436 = 32;
        }
        value_442 = (int64)&pointer_3[(int)value_4 + 4];
        vector_199.m128_u64[0] = value_58;
        if ((~(uint8)value_58 & 6) != 0) {
            if ((value_58 & 8) != 0) {
                value_284 = (uint8)pointer_5[2];
                value_285 = mp3_data_3481270[15 * (((uint32)value_58 >> 1) & 3) + 30 + (value_284 >> 4)];
                value_286 = ((uint8)value_284 >> 2) & 3;
                value_287 = 2 * value_285;
                value_74 = value_285 == 0;
                value_288 = 192;
                value_289 = value_287 >> (value_60 != 3);
                if (!value_74)
                    value_288 = value_289;
                if (value_288 > 0x37) {
                    value_290 = value_288 < 0x60;
                    value_277 = 27;
                    value_74 = value_286 == 1;
                    pointer_31 = (uint8 *)&mp3_data_3482f28;
                    if (!value_74)
                        value_277 = 3 * (uint32)!value_290 + 27;
                } else {
                    value_74 = value_286 == 2;
                    pointer_31 = (uint8 *)&mp3_data_3482f34;
                    value_277 = 4 * (uint32)value_74 + 8;
                }
            } else {
                pointer_31 = (uint8 *)&mp3_data_3482f1f;
                value_277 = 30;
            }
        } else {
            pointer_31 = (uint8 *)&mp3_data_3482f1c;
            value_277 = 32;
        }
        vector_154.m256i_i32[0] = -8;
        vector_154.m256i_i32[1] = -8;
        vector_154.m256i_i32[2] = -8;
        vector_154.m256i_i32[3] = -8;
        vector_154.m256i_i32[4] = -8;
        vector_154.m256i_i32[5] = -8;
        vector_154.m256i_i32[6] = -8;
        vector_154.m256i_i32[7] = -8;
        vector_155.m256i_i32[0] = -72;
        vector_155.m256i_i32[1] = -72;
        vector_155.m256i_i32[2] = -72;
        vector_155.m256i_i32[3] = -72;
        vector_155.m256i_i32[4] = -72;
        vector_155.m256i_i32[5] = -72;
        vector_155.m256i_i32[6] = -72;
        vector_155.m256i_i32[7] = -72;
        vector_156.m256i_i32[0] = -128;
        vector_156.m256i_i32[1] = -128;
        vector_156.m256i_i32[2] = -128;
        vector_156.m256i_i32[3] = -128;
        vector_156.m256i_i32[4] = -128;
        vector_156.m256i_i32[5] = -128;
        vector_156.m256i_i32[6] = -128;
        vector_156.m256i_i32[7] = -128;
        value_291 = (uint32)value_277;
        value_459 = value_277;
        text_18 = (char *)&mp3_data_3482ec0;
        value_438 = (uint32)value_277;
        if (value_436 < (uint32)value_277)
            value_277 = value_436;
        value_292 = (int64)&pointer_3[value_55 + 13];
        value_293 = 0;
        value_294 = 0;
        value_295 = 0;
        value_460 = value_277;
        value_448 = value_292;
        do {
            if (value_294 == value_295) {
                value_297 = pointer_31[2];
                value_298 = *pointer_31;
                value_293 = pointer_31[1];
                pointer_31 += 3;
                value_295 += value_297;
                text_18 = (char *)&mp3_data_3482ec0 + value_298;
            }
            value_299 = value_428 + value_293;
            if ((int)value_428 + value_293 <= value_432) {
                value_301 = value_293 + (value_428 & 7);
                value_302 = (int)value_428 >> 3;
                value_303 = 0;
                value_304 = AT(uint8, value_442, value_302) & (0xFFu >> (value_428 & 7));
                if (value_301 >= 9) {
                    value_305 = 16;
                    value_306 = value_442 + value_302;
                    if (value_301 < 0x10)
                        value_305 = value_293 + (value_428 & 7);
                    value_303 = 0;
                    value_307 = value_301 - value_305 + 7;
                    if (value_307 < 0x78)
                        goto LABEL_468;
                    value_308 = value_448 + value_302;
                    wide_137 = 0u;
                    wide_138 = 0u;
                    wide_139 = 0u;
                    wide_140 = 0u;
                    value_309 = (value_307 >> 3) + 1;
                    value_310 = value_309 & 0xFFFFFFF0;
                    vector_157.m256i_i32[0] = value_293 + (value_428 & 7);
                    vector_157.m256i_i32[1] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[2] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[3] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[4] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[5] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[6] = vector_157.m256i_i32[0];
                    vector_157.m256i_i32[7] = vector_157.m256i_i32[0];
                    vector_158.m256i_i32[0] = value_304;
                    vector_158.m256i_i32[1] = value_304;
                    vector_158.m256i_i32[2] = value_304;
                    vector_158.m256i_i32[3] = value_304;
                    vector_158.m256i_i32[4] = value_304;
                    vector_158.m256i_i32[5] = value_304;
                    vector_158.m256i_i32[6] = value_304;
                    vector_158.m256i_i32[7] = value_304;
                    value_306 += value_310;
                    value_301 -= 8 * value_310;
                    vector_159 = v256_paddd((Vec256)mp3_block_aeb880, vector_157);
                    value_311 = 0;
                    do {
                        vector_160 = v256_pmovzxbd(*(Vec128 *)(value_308 + value_311 - 8));
                        vector_161 = v256_paddd(vector_154, vector_159);
                        vector_162 = v256_paddd(vector_155, vector_159);
                        vector_159 = v256_paddd(vector_156, vector_159);
                        vector_163 = v256_perm2i128(vector_158, vector_160, 33);
                        vector_158 = v256_pmovzxbd(AT(Vec128, value_308, value_311));
                        value_311 += 16;
                        vector_164 = v256_psllvd(v256_palignr(vector_160, vector_163, 12), vector_161);
                        *(uint64 *)&wide_141 = vector_164.m256i_i64[0] | wide_137;
                        *((uint64 *)&wide_141 + 1) = vector_164.m256i_i64[1] | *((uint64 *)&wide_137 + 1);
                        *(uint64 *)&wide_142 = vector_164.m256i_i64[2] | wide_138;
                        *((uint64 *)&wide_142 + 1) = vector_164.m256i_i64[3] | *((uint64 *)&wide_138 + 1);
                        wide_137 = wide_141;
                        wide_138 = wide_142;
                        vector_165 = v256_psllvd(v256_palignr(vector_158, v256_perm2i128(vector_160, vector_158, 33), 12), vector_162);
                        *(uint64 *)&wide_143 = vector_165.m256i_i64[0] | wide_139;
                        *((uint64 *)&wide_143 + 1) = vector_165.m256i_i64[1] | *((uint64 *)&wide_139 + 1);
                        *(uint64 *)&wide_144 = vector_165.m256i_i64[2] | wide_140;
                        *((uint64 *)&wide_144 + 1) = vector_165.m256i_i64[3] | *((uint64 *)&wide_140 + 1);
                        wide_139 = wide_143;
                        wide_140 = wide_144;
                    } while (value_310 != value_311);
                    wide_145 = *(uint128 *)&vector_158.m256i_u64[2];
                    value_304 = HIGH32(wide_145);
                    wide_146 = JOIN128(*((uint64 *)&wide_139 + 1), wide_143) | JOIN128(*((uint64 *)&wide_137 + 1), wide_141) |
                               JOIN128(*((uint64 *)&wide_140 + 1), wide_144) | JOIN128(*((uint64 *)&wide_138 + 1), wide_142) |
                               *(uint128 *)&PUT_DOWN(v_pshufd(
                                   (Vec128)(JOIN128(*((uint64 *)&wide_139 + 1), wide_143) | JOIN128(*((uint64 *)&wide_137 + 1), wide_141) |
                                            JOIN128(*((uint64 *)&wide_140 + 1), wide_144) | JOIN128(*((uint64 *)&wide_138 + 1), wide_142)),
                                   238));
                    value_303 = wide_146 | v_pshufd((Vec128)wide_146, 85).m128i_u32[0];
                    if ((uint32)value_310 != value_309) {
                    LABEL_468:
                        pointer_32 = (uint8 *)(value_306 + 1);
                        value_312 = value_301;
                        do {
                            LOW8(value_301) = value_312 - 8;
                            value_313 = value_304 << (value_312 - 8);
                            value_304 = *pointer_32++;
                            value_303 |= value_313;
                            value_120 = value_312 <= 0x10;
                            value_312 -= 8;
                        } while (!value_120);
                    }
                }
                value_291 = value_438;
                value_300 = value_303 | (value_304 >> (8 - value_301));
            } else {
                value_300 = 0;
            }
            value_296 = text_18[value_300];
            buffer_2[2 * value_294] = value_296;
            if (value_294 >= value_277) {
                value_428 = (uint32)(value_428 + value_293);
            } else {
                value_428 = (uint32)(value_299 + value_293);
                if ((int)value_428 <= value_432) {
                    value_315 = value_299;
                    value_316 = 0;
                    value_317 = value_299 & 7;
                    value_318 = value_293 + (value_299 & 7);
                    value_319 = value_315 >> 3;
                    value_320 = AT(uint8, value_442, value_319) & (0xFFu >> value_317);
                    if (value_318 >= 9) {
                        value_321 = 16;
                        value_322 = value_442 + value_319;
                        if (value_318 < 0x10)
                            value_321 = value_318;
                        value_316 = 0;
                        value_323 = value_318 - value_321 + 7;
                        if (value_323 < 0x78)
                            goto LABEL_481;
                        value_324 = value_448 + value_319;
                        wide_147 = 0u;
                        wide_148 = 0u;
                        wide_149 = 0u;
                        wide_150 = 0u;
                        value_325 = (value_323 >> 3) + 1;
                        value_326 = value_325 & 0xFFFFFFF0;
                        vector_166.m256i_i32[0] = value_318;
                        vector_166.m256i_i32[1] = value_318;
                        vector_166.m256i_i32[2] = value_318;
                        vector_166.m256i_i32[3] = value_318;
                        vector_166.m256i_i32[4] = value_318;
                        vector_166.m256i_i32[5] = value_318;
                        vector_166.m256i_i32[6] = value_318;
                        vector_166.m256i_i32[7] = value_318;
                        vector_167.m256i_i32[0] = value_320;
                        vector_167.m256i_i32[1] = value_320;
                        vector_167.m256i_i32[2] = value_320;
                        vector_167.m256i_i32[3] = value_320;
                        vector_167.m256i_i32[4] = value_320;
                        vector_167.m256i_i32[5] = value_320;
                        vector_167.m256i_i32[6] = value_320;
                        vector_167.m256i_i32[7] = value_320;
                        value_322 += value_326;
                        value_318 -= 8 * value_326;
                        vector_168 = v256_paddd((Vec256)mp3_block_aeb880, vector_166);
                        value_327 = 0;
                        do {
                            vector_169 = v256_pmovzxbd(*(Vec128 *)(value_324 + value_327 - 8));
                            vector_170 = v256_paddd(vector_154, vector_168);
                            vector_171 = v256_paddd(vector_155, vector_168);
                            vector_168 = v256_paddd(vector_156, vector_168);
                            vector_172 = v256_perm2i128(vector_167, vector_169, 33);
                            vector_167 = v256_pmovzxbd(AT(Vec128, value_324, value_327));
                            value_327 += 16;
                            vector_173 = v256_psllvd(v256_palignr(vector_169, vector_172, 12), vector_170);
                            *(uint64 *)&wide_151 = vector_173.m256i_i64[0] | wide_147;
                            *((uint64 *)&wide_151 + 1) = vector_173.m256i_i64[1] | *((uint64 *)&wide_147 + 1);
                            *(uint64 *)&wide_152 = vector_173.m256i_i64[2] | wide_148;
                            *((uint64 *)&wide_152 + 1) = vector_173.m256i_i64[3] | *((uint64 *)&wide_148 + 1);
                            wide_147 = wide_151;
                            wide_148 = wide_152;
                            vector_174 = v256_psllvd(v256_palignr(vector_167, v256_perm2i128(vector_169, vector_167, 33), 12), vector_171);
                            *(uint64 *)&wide_153 = vector_174.m256i_i64[0] | wide_149;
                            *((uint64 *)&wide_153 + 1) = vector_174.m256i_i64[1] | *((uint64 *)&wide_149 + 1);
                            *(uint64 *)&wide_154 = vector_174.m256i_i64[2] | wide_150;
                            *((uint64 *)&wide_154 + 1) = vector_174.m256i_i64[3] | *((uint64 *)&wide_150 + 1);
                            wide_149 = wide_153;
                            wide_150 = wide_154;
                        } while (value_326 != value_327);
                        wide_155 = *(uint128 *)&vector_167.m256i_u64[2];
                        value_320 = HIGH32(wide_155);
                        wide_156 =
                            JOIN128(*((uint64 *)&wide_149 + 1), wide_153) | JOIN128(*((uint64 *)&wide_147 + 1), wide_151) |
                            JOIN128(*((uint64 *)&wide_150 + 1), wide_154) | JOIN128(*((uint64 *)&wide_148 + 1), wide_152) |
                            *(uint128 *)&PUT_DOWN(v_pshufd(
                                (Vec128)(JOIN128(*((uint64 *)&wide_149 + 1), wide_153) | JOIN128(*((uint64 *)&wide_147 + 1), wide_151) |
                                         JOIN128(*((uint64 *)&wide_150 + 1), wide_154) | JOIN128(*((uint64 *)&wide_148 + 1), wide_152)),
                                238));
                        value_316 = wide_156 | v_pshufd((Vec128)wide_156, 85).m128i_u32[0];
                        if ((uint32)value_326 != value_325) {
                        LABEL_481:
                            pointer_33 = (uint8 *)(value_322 + 1);
                            value_328 = value_318;
                            do {
                                LOW8(value_318) = value_328 - 8;
                                value_329 = value_320 << (value_328 - 8);
                                value_320 = *pointer_33++;
                                value_316 |= value_329;
                                value_120 = value_328 <= 0x10;
                                value_328 -= 8;
                            } while (!value_120);
                        }
                    }
                    value_291 = value_438;
                    value_314 = value_316 | (value_320 >> (8 - value_318));
                } else {
                    value_314 = 0;
                }
                value_296 = text_18[value_314];
            }
            if (!value_436)
                value_296 = 0;
            buffer_2[2 * value_294++ + 1] = value_296;
        } while (value_294 != value_291);
        text_19 = s;
        value_330 = (uint32)(2 * value_291);
        pointer_34 = buffer_3;
        value_331 = 0;
        value_332 = vector_199.m128_i8[0] & 6;
        do {
            value_334 = buffer_2[value_331];
            value_335 = (4 * (value_334 == 0)) | 2;
            if (value_334) {
                value_333 = value_428;
                if (value_332 != 6) {
                    value_336 = value_428 + 2;
                    value_335 = 0;
                    if ((int)value_428 + 2 <= value_432) {
                        value_337 = (int)value_428 >> 3;
                        value_338 = AT(uint8, value_442, value_337) & (0xFFu >> (value_428 & 7));
                        if ((value_428 & 7) == 7) {
                            value_339 = 1;
                            value_335 = 2 * value_338;
                            value_338 = *(uint8 *)(value_442 + value_337 + 1);
                        } else {
                            value_339 = (value_428 & 7) + 2;
                        }
                        value_340 = 8 - value_339;
                        value_333 = value_336;
                        value_335 |= value_338 >> value_340;
                        text_19 = s;
                    } else {
                        value_333 = value_336;
                    }
                }
            } else {
                value_333 = value_428;
            }
            buffer_3[value_331++] = value_335;
            value_428 = value_333;
        } while (value_330 != value_331);
        value_341 = 0;
        do {
            if (*(pointer_34 - 64)) {
                LOW16(value_342) = 0;
                value_343 = value_428 + 6;
                if ((int)value_428 + 6 <= value_432) {
                    value_344 = value_428 & 7;
                    value_345 = (int)value_428 >> 3;
                    value_346 = AT(uint8, value_442, value_345) & (0xFFu >> value_344);
                    if (value_344 < 3) {
                        value_347 = value_344 + 6;
                    } else {
                        value_347 = value_344 - 2;
                        value_342 = value_346 << value_347;
                        value_346 = *(uint8 *)(value_442 + value_345 + 1);
                    }
                    LOW16(value_342) = value_342 | (value_346 >> (8 - value_347));
                }
                value_348 = 3 * (uint8) * (pointer_34 - 64) - 6;
                value_349 = 0x13u >> *pointer_34;
                amount_56 = (float)(0x200000u >> ((uint16)value_342 / 3u)) * mp3_data_3482f40[value_348 + (uint16)value_342 % 3u];
                *(float *)&buffer_1[value_341 - 8] = amount_56;
                if ((value_349 & 2) != 0) {
                    value_350 = 0;
                    LOW32(value_428) = value_428 + 12;
                    if ((int)value_428 <= value_432) {
                        value_351 = value_343;
                        value_352 = value_343 & 7;
                        value_353 = value_351 >> 3;
                        value_354 = AT(uint8, value_442, value_353) & (0xFFu >> value_352);
                        if (value_352 < 3) {
                            value_355 = value_352 + 6;
                        } else {
                            value_355 = value_352 - 2;
                            value_350 = value_354 << value_355;
                            value_354 = *(uint8 *)(value_442 + value_353 + 1);
                        }
                        value_350 |= value_354 >> (8 - value_355);
                    }
                    amount_56 = (float)(0x200000u >> ((uint16)value_350 / 3u)) * mp3_data_3482f40[value_348 + (uint16)value_350 % 3u];
                } else {
                    LOW32(value_428) = value_428 + 6;
                }
                text_19 = s;
                *(float *)&buffer_1[value_341 - 4] = amount_56;
                if ((value_349 & 1) != 0) {
                    value_356 = 0;
                    if ((int)value_428 + 6 <= value_432) {
                        value_357 = value_428 & 7;
                        value_358 = (int)value_428 >> 3;
                        value_359 = AT(uint8, value_442, value_358) & (0xFFu >> (value_428 & 7));
                        if (((uint8)value_428 & 7u) < 3) {
                            value_360 = value_357 + 6;
                        } else {
                            value_360 = value_357 - 2;
                            value_356 = value_359 << value_360;
                            value_359 = *(uint8 *)(value_442 + value_358 + 1);
                        }
                        value_356 |= value_359 >> (8 - value_360);
                    }
                    LOW32(value_428) = value_428 + 6;
                    amount_56 = (float)(0x200000u >> ((uint16)value_356 / 3u)) * mp3_data_3482f40[(uint16)value_356 % 3u + value_348];
                    text_19 = s;
                }
            } else {
                *(uint64 *)&buffer_1[value_341 - 8] = 0;
                amount_56 = 0.0;
            }
            *(float *)&buffer_1[value_341] = amount_56;
            value_341 += 12;
            ++pointer_34;
        } while (3LL * (uint32)(8 * value_438) != value_341);
        vector_201 = (Vec256)vector_156;
        vector_202 = (Vec256)vector_155;
        vector_203 = (Vec256)vector_154;
        if (value_436 < (uint32)value_438) {
            do
                buffer_2[2 * value_277++ + 1] = 0;
            while (value_438 != value_277);
        }
        pointer_43 = text_19 + 9632;
        memset(text_19 + 9632, 0, 0x1200u);
        vector_175 = (Vec256)mp3_block_aeb880;
        vector_176 = vector_203;
        vector_177 = vector_202;
        vector_178 = vector_201;
        value_361 = value_428;
        vector_200.m128i_i64[0] = (uint32)(2 * value_438);
        value_362 = 72 * (uint32)value_460;
        pointer_50 = &s[value_362 + 9632];
        pointer_47 = &s[value_362 + 11936];
        text_20 = 0;
        n = 72 * (value_438 - value_460);
        pointer_49 = s + 2304;
        text_25 = s + 14400;
        value_456 = 3LL * (uint32)(8 * value_438);
        pointer_48 = &dest;
        value_363 = 0;
        while (1) {
            src = (void *)value_363;
            value_364 = 576;
            text_24 = text_20;
            text_23 = (char *)pointer_43 + 4 * (int)value_363;
            LOW32(value_447) = pointer_46[3];
            value_450 = (int)value_447 | 1LL;
            value_365 = (uint32)value_447 | 1;
            value_366 = 0;
            do {
                value_451 = value_366;
                text_21 = &text_23[4 * value_450 * value_366];
                pointer_35 = 0;
                do {
                    pointer_44 = pointer_35;
                    value_367 = (uint8)buffer_2[(uint64)pointer_35];
                    value_368 = value_361;
                    LOW32(pointer_45) = value_364;
                    if (value_367) {
                        if ((uint8)value_367 > 0x10u) {
                            value_391 = value_361;
                            value_392 = 2 << (value_367 - 17);
                            value_393 = 0;
                            value_394 = value_392 - (value_392 >> 3);
                            value_361 += value_394 + 3;
                            if (value_361 <= value_432) {
                                value_395 = value_391;
                                value_396 = value_391 & 7;
                                value_397 = value_361;
                                value_398 = 0;
                                value_399 = value_396 + value_394 + 3;
                                value_400 = value_395 >> 3;
                                value_401 = AT(uint8, value_442, value_400) & (0xFFu >> value_396);
                                if (value_399 >= 9) {
                                    value_402 = value_442 + value_400;
                                    value_398 = 0;
                                    value_403 = value_392 + value_396 - (value_392 >> 3) - 6;
                                    if (value_403 < 0x78)
                                        goto LABEL_552;
                                    value_404 = value_401;
                                    value_405 = value_448 + value_400;
                                    wide_167 = 0u;
                                    wide_168 = 0u;
                                    value_406 = 0;
                                    wide_169 = 0u;
                                    wide_170 = 0u;
                                    value_407 = (value_403 >> 3) + 1;
                                    value_408 = value_407 & 0xFFFFFFF0;
                                    vector_188.m256i_i32[0] = value_399;
                                    vector_188.m256i_i32[1] = value_399;
                                    vector_188.m256i_i32[2] = value_399;
                                    vector_188.m256i_i32[3] = value_399;
                                    vector_188.m256i_i32[4] = value_399;
                                    vector_188.m256i_i32[5] = value_399;
                                    vector_188.m256i_i32[6] = value_399;
                                    vector_188.m256i_i32[7] = value_399;
                                    vector_189.m256i_i32[0] = value_404;
                                    vector_189.m256i_i32[1] = value_404;
                                    vector_189.m256i_i32[2] = value_404;
                                    vector_189.m256i_i32[3] = value_404;
                                    vector_189.m256i_i32[4] = value_404;
                                    vector_189.m256i_i32[5] = value_404;
                                    vector_189.m256i_i32[6] = value_404;
                                    vector_189.m256i_i32[7] = value_404;
                                    value_402 += value_408;
                                    value_399 -= 8 * value_408;
                                    vector_190 = v256_paddd(vector_175, vector_188);
                                    do {
                                        vector_191 = v256_pmovzxbd(*(Vec128 *)(value_405 + value_406 - 8));
                                        vector_192 = v256_paddd((Vec256)vector_176, vector_190);
                                        vector_193 = v256_paddd((Vec256)vector_177, vector_190);
                                        vector_190 = v256_paddd((Vec256)vector_178, vector_190);
                                        vector_194 = v256_perm2i128(vector_189, vector_191, 33);
                                        vector_189 = v256_pmovzxbd(AT(Vec128, value_405, value_406));
                                        value_406 += 16;
                                        vector_195 = v256_psllvd(v256_palignr(vector_191, vector_194, 12), vector_192);
                                        *(uint64 *)&wide_171 = vector_195.m256i_i64[0] | wide_167;
                                        *((uint64 *)&wide_171 + 1) = vector_195.m256i_i64[1] | *((uint64 *)&wide_167 + 1);
                                        *(uint64 *)&wide_172 = vector_195.m256i_i64[2] | wide_168;
                                        *((uint64 *)&wide_172 + 1) = vector_195.m256i_i64[3] | *((uint64 *)&wide_168 + 1);
                                        wide_167 = wide_171;
                                        wide_168 = wide_172;
                                        vector_196 = v256_psllvd(v256_palignr(vector_189, v256_perm2i128(vector_191, vector_189, 33), 12),
                                                                 vector_193);
                                        *(uint64 *)&wide_173 = vector_196.m256i_i64[0] | wide_169;
                                        *((uint64 *)&wide_173 + 1) = vector_196.m256i_i64[1] | *((uint64 *)&wide_169 + 1);
                                        *(uint64 *)&wide_174 = vector_196.m256i_i64[2] | wide_170;
                                        *((uint64 *)&wide_174 + 1) = vector_196.m256i_i64[3] | *((uint64 *)&wide_170 + 1);
                                        wide_169 = wide_173;
                                        wide_170 = wide_174;
                                    } while (value_408 != value_406);
                                    wide_175 = *(uint128 *)&vector_189.m256i_u64[2];
                                    value_401 = HIGH32(wide_175);
                                    wide_176 =
                                        JOIN128(*((uint64 *)&wide_169 + 1), wide_173) | JOIN128(*((uint64 *)&wide_167 + 1), wide_171) |
                                        JOIN128(*((uint64 *)&wide_170 + 1), wide_174) | JOIN128(*((uint64 *)&wide_168 + 1), wide_172) |
                                        *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(JOIN128(*((uint64 *)&wide_169 + 1), wide_173) |
                                                                                JOIN128(*((uint64 *)&wide_167 + 1), wide_171) |
                                                                                JOIN128(*((uint64 *)&wide_170 + 1), wide_174) |
                                                                                JOIN128(*((uint64 *)&wide_168 + 1), wide_172)),
                                                                       238));
                                    value_398 = wide_176 | v_pshufd((Vec128)wide_176, 85).m128i_u32[0];
                                    if ((uint32)value_408 != value_407) {
                                    LABEL_552:
                                        pointer_37 = (uint8 *)(value_402 + 1);
                                        value_409 = value_399;
                                        do {
                                            LOW8(value_399) = value_409 - 8;
                                            value_410 = value_401 << (value_409 - 8);
                                            value_401 = *pointer_37++;
                                            value_398 |= value_410;
                                            value_120 = value_409 <= 0x10;
                                            value_409 -= 8;
                                        } while (!value_120);
                                    }
                                }
                                value_393 = value_398 | (value_401 >> (8 - value_399));
                                value_361 = value_397;
                            }
                            if ((int)value_447 >= 0) {
                                value_411 = value_392 + 1;
                                value_412 = value_392 >> 1;
                                value_413 = 0;
                                do {
                                    value_414 = value_393 % value_411;
                                    value_393 /= value_411;
                                    *(float *)&text_21[4 * value_413++] = (float)(int)(value_414 - value_412);
                                } while (value_365 != value_413);
                            }
                        } else if ((int)value_447 >= 0) {
                            value_369 = 0;
                            vector_199.m128_u64[0] = (uint32)value_361;
                            LOW32(value_455) = value_367 + 7;
                            value_370 = value_361;
                            do {
                                value_372 = 16;
                                value_373 = value_365;
                                value_361 = value_370 + value_367;
                                value_374 = value_370 & 7;
                                value_375 = value_367 + value_374;
                                if ((uint32)(value_367 + value_374) < 0x10)
                                    value_372 = value_367 + value_374;
                                value_376 = (value_368 + (uint8)value_367 * (uint8)value_369) & 7;
                                value_377 = value_376 + value_367;
                                if ((uint32)(value_376 + value_367) >= 0x10)
                                    value_377 = 16;
                                value_371 = 0;
                                if (value_361 <= value_432) {
                                    value_430 = value_370 + value_367;
                                    value_378 = value_370 >> 3;
                                    value_379 = AT(uint8, value_442, value_378) & (0xFFu >> value_374);
                                    value_380 = 0;
                                    if (value_375 >= 9) {
                                        value_380 = 0;
                                        value_381 = value_455 + value_376 - value_377;
                                        value_382 = value_442 + value_378;
                                        if (value_381 < 0x78)
                                            goto LABEL_543;
                                        value_383 = value_448 + value_378;
                                        wide_157 = 0u;
                                        wide_158 = 0u;
                                        wide_159 = 0u;
                                        wide_160 = 0u;
                                        value_384 = (value_381 >> 3) + 1;
                                        value_385 = value_455 + value_374 - value_372;
                                        value_386 = value_384 & 0xFFFFFFF0;
                                        vector_179.m256i_i32[0] = value_375;
                                        vector_179.m256i_i32[1] = value_375;
                                        vector_179.m256i_i32[2] = value_375;
                                        vector_179.m256i_i32[3] = value_375;
                                        vector_179.m256i_i32[4] = value_375;
                                        vector_179.m256i_i32[5] = value_375;
                                        vector_179.m256i_i32[6] = value_375;
                                        vector_179.m256i_i32[7] = value_375;
                                        vector_180.m256i_i32[0] = value_379;
                                        vector_180.m256i_i32[1] = value_379;
                                        vector_180.m256i_i32[2] = value_379;
                                        vector_180.m256i_i32[3] = value_379;
                                        vector_180.m256i_i32[4] = value_379;
                                        vector_180.m256i_i32[5] = value_379;
                                        vector_180.m256i_i32[6] = value_379;
                                        vector_180.m256i_i32[7] = value_379;
                                        value_387 = ((value_385 >> 3) + 1) & 0xFFFFFFF0;
                                        value_382 += value_386;
                                        value_375 -= 8 * value_386;
                                        vector_181 = v256_paddd(vector_175, vector_179);
                                        value_388 = 0;
                                        do {
                                            vector_182 = v256_pmovzxbd(*(Vec128 *)(value_383 + value_388 - 8));
                                            vector_183 = v256_paddd((Vec256)vector_176, vector_181);
                                            vector_184 = v256_paddd((Vec256)vector_177, vector_181);
                                            vector_181 = v256_paddd((Vec256)vector_178, vector_181);
                                            vector_185 = v256_perm2i128(vector_180, vector_182, 33);
                                            vector_180 = v256_pmovzxbd(AT(Vec128, value_383, value_388));
                                            value_388 += 16;
                                            vector_186 = v256_psllvd(v256_palignr(vector_182, vector_185, 12), vector_183);
                                            *(uint64 *)&wide_161 = vector_186.m256i_i64[0] | wide_157;
                                            *((uint64 *)&wide_161 + 1) = vector_186.m256i_i64[1] | *((uint64 *)&wide_157 + 1);
                                            *(uint64 *)&wide_162 = vector_186.m256i_i64[2] | wide_158;
                                            *((uint64 *)&wide_162 + 1) = vector_186.m256i_i64[3] | *((uint64 *)&wide_158 + 1);
                                            wide_157 = wide_161;
                                            wide_158 = wide_162;
                                            vector_187 = v256_psllvd(
                                                v256_palignr(vector_180, v256_perm2i128(vector_182, vector_180, 33), 12), vector_184);
                                            *(uint64 *)&wide_163 = vector_187.m256i_i64[0] | wide_159;
                                            *((uint64 *)&wide_163 + 1) = vector_187.m256i_i64[1] | *((uint64 *)&wide_159 + 1);
                                            *(uint64 *)&wide_164 = vector_187.m256i_i64[2] | wide_160;
                                            *((uint64 *)&wide_164 + 1) = vector_187.m256i_i64[3] | *((uint64 *)&wide_160 + 1);
                                            wide_159 = wide_163;
                                            wide_160 = wide_164;
                                        } while (value_387 != value_388);
                                        wide_165 = *(uint128 *)&vector_180.m256i_u64[2];
                                        value_379 = HIGH32(wide_165);
                                        wide_166 =
                                            JOIN128(*((uint64 *)&wide_159 + 1), wide_163) | JOIN128(*((uint64 *)&wide_157 + 1), wide_161) |
                                            JOIN128(*((uint64 *)&wide_160 + 1), wide_164) | JOIN128(*((uint64 *)&wide_158 + 1), wide_162) |
                                            *(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(JOIN128(*((uint64 *)&wide_159 + 1), wide_163) |
                                                                                    JOIN128(*((uint64 *)&wide_157 + 1), wide_161) |
                                                                                    JOIN128(*((uint64 *)&wide_160 + 1), wide_164) |
                                                                                    JOIN128(*((uint64 *)&wide_158 + 1), wide_162)),
                                                                           238));
                                        value_380 = wide_166 | v_pshufd((Vec128)wide_166, 85).m128i_u32[0];
                                        if ((uint32)value_386 != value_384) {
                                        LABEL_543:
                                            pointer_36 = (uint8 *)(value_382 + 1);
                                            value_389 = value_375;
                                            do {
                                                LOW8(value_375) = value_389 - 8;
                                                value_390 = value_379 << (value_389 - 8);
                                                value_379 = *pointer_36++;
                                                value_380 |= value_390;
                                                value_120 = value_389 <= 0x10;
                                                value_389 -= 8;
                                            } while (!value_120);
                                        }
                                    }
                                    value_368 = vector_199.m128_i8[0];
                                    value_371 = value_380 | (value_379 >> (8 - value_375));
                                    value_361 = value_430;
                                }
                                value_370 = value_361;
                                value_365 = value_373;
                                *(float *)&text_21[4 * value_369++] = (float)((-1 << (value_367 - 1)) + 1 + value_371);
                            } while (value_369 != value_373);
                        }
                    }
                    text_21 += 4 * (int)pointer_45;
                    value_364 = 18 - (uint32)pointer_45;
                    pointer_35 = pointer_44 + 1;
                } while (pointer_44 + 1 != (uint8 *)vector_200.m128i_i64[0]);
                value_366 = value_451 + 1;
            } while (value_451 != 3);
            value_363 = (uint32)((uint32)src + 4 * value_365);
            if ((uint32)value_363 == 12) {
                value_415 = value_361;
                memcpy(pointer_47, pointer_50, n);
                pointer_38 = (Vec256 *)pointer_43;
                value_416 = value_456;
                pointer_39 = pointer_48;
                value_417 = 0;
                do {
                    vector_197.m256_f32[0] = *(float *)&pointer_39[value_417];
                    vector_197.m256_f32[1] = vector_197.m256_f32[0];
                    vector_197.m256_f32[2] = vector_197.m256_f32[0];
                    vector_197.m256_f32[3] = vector_197.m256_f32[0];
                    vector_197.m256_f32[4] = vector_197.m256_f32[0];
                    vector_197.m256_f32[5] = vector_197.m256_f32[0];
                    vector_197.m256_f32[6] = vector_197.m256_f32[0];
                    vector_197.m256_f32[7] = vector_197.m256_f32[0];
                    vector_198.m256_f32[0] = *((float *)&pointer_39[value_417 + 1] + 1);
                    vector_198.m256_f32[1] = vector_198.m256_f32[0];
                    vector_198.m256_f32[2] = vector_198.m256_f32[0];
                    vector_198.m256_f32[3] = vector_198.m256_f32[0];
                    vector_198.m256_f32[4] = vector_198.m256_f32[0];
                    vector_198.m256_f32[5] = vector_198.m256_f32[0];
                    vector_198.m256_f32[6] = vector_198.m256_f32[0];
                    vector_198.m256_f32[7] = vector_198.m256_f32[0];
                    value_417 += 3;
                    *pointer_38 = v256_mulps(vector_197, *pointer_38);
                    pointer_38[72] = v256_mulps(vector_198, pointer_38[72]);
                    *(Vec128 *)pointer_38[1].m256_f32 = v_mulps(*(Vec128 *)vector_197.m256_f32, *(Vec128 *)pointer_38[1].m256_f32);
                    *(Vec128 *)pointer_38[73].m256_f32 = v_mulps(*(Vec128 *)vector_198.m256_f32, *(Vec128 *)pointer_38[73].m256_f32);
                    pointer_38 = (Vec256 *)((char *)pointer_38 + 72);
                } while (value_416 != (uint32)(value_417 * 8));
                drmp3d_synth_granule(pointer_49);
                memset(pointer_43, 0, 0x1200u);
                vector_175 = (Vec256)mp3_block_aeb880;
                vector_176 = vector_203;
                vector_177 = vector_202;
                vector_178 = vector_201;
                text_2 = s;
                value_361 = value_415;
                value_363 = 0;
                value_449 += 768LL * (int)pointer_46[1];
            } else {
                text_2 = s;
            }
            if (value_361 > value_432)
                break;
            pointer_48 = (int64 *)((char *)pointer_48 + 4);
            text_20 = text_24 + 1;
            if (text_24 == (uint8 *)0x1LL + 1) {
                value_283 = 1;
                goto LABEL_567;
            }
        }
        text_2[6152] = 0;
        return 0;
    }
    result = 384;
    if ((~(uint8)value_58 & 6) != 0)
        return 0x480u >> ((value_58 & 0xE) == 2);
    return result;
}
#endif

// Reads the side information of a Layer III frame.
int64 drmp3_L3_read_side_info(int64 *pointer_1, int64 arg_1, uint8 *pointer_2) {
    uint32 value_1, value_2, value_11, value_16, value_20, value_27, value_33, value_34, value_40, value_42, value_44, value_45, value_47,
        value_49;
    uint32 value_53, value_60, value_62, value_67, value_71, value_73, value_75, value_78, value_80, value_81, value_82, value_84, value_86,
        value_90;
    uint32 value_92, value_96, value_105, value_107, value_109, value_111, value_113, value_115, value_117, value_119, value_123, value_125,
        value_127, value_131;
    uint32 value_133, value_136, value_139, value_141;
    int value_3, value_5, value_7, value_8, value_9, value_10, value_12, value_13, value_14, value_17, value_18, value_19, value_22,
        value_23;
    int value_24, value_25, value_28, value_29, value_30, value_31, value_35, value_36, value_37, value_38, value_43, value_46, value_48,
        value_50;
    int value_51, value_56, value_57, value_58, value_59, value_64, value_65, value_69, value_70, value_72, value_77, value_79, value_87,
        value_89;
    int value_94, value_95, value_99, value_101, value_102, value_103, value_108, value_110, value_112, value_114, value_120, value_122,
        value_128, value_130;
    int value_135, value_137, value_138, value_140;
    int64 value_4, value_15, value_26, value_32, value_39, value_52, value_61, value_66, value_76, value_83, value_88, value_91, value_100,
        value_104;
    int64 value_116, value_121, value_124, value_129, value_132, result;
    uint8 value_6;
    char value_21, value_41, value_54, value_63, value_68, value_74, value_85, value_93, value_97, value_98, value_106, value_118,
        value_126, value_134;
    BOOL value_55;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_1;
    char *text_2;
    char *text_3;

    value_1 = 0;
    value_2 = (uint8)pointer_2[2];
    value_3 = *((uint32 *)pointer_1 + 2);
    value_4 = *pointer_1;
    value_5 = (pointer_2[3] < 0xC0u) + 1;
    value_6 = pointer_2[1];
    value_7 = ((value_6 & 0x10) != 0) + ((value_6 >> 3) & 1);
    value_8 = (((value_2 >> 2) & 3) + 3 * value_7 == 0) + ((value_2 >> 2) & 3) + 3 * value_7 - 1;
    if ((value_6 & 8) != 0) {
        value_22 = value_3 + 9;
        value_5 *= 2;
        *((uint32 *)pointer_1 + 2) = value_3 + 9;
        value_12 = *((uint32 *)pointer_1 + 3);
        if (value_3 + 9 <= value_12)
            value_1 = ((*(uint8 *)(value_4 + (value_3 >> 3)) & (0xFFu >> (value_3 & 7))) << ((value_3 & 7) + 1)) |
                      (*(uint8 *)(value_4 + (value_3 >> 3) + 1) >> (value_3 & 7 ^ 7));
        value_141 = value_1;
        value_9 = value_5 + value_22 + 7;
        value_10 = 0;
        *((uint32 *)pointer_1 + 2) = value_9;
        if (value_9 <= value_12) {
            value_23 = value_3 + 9;
            value_24 = value_22 & 7;
            value_25 = value_5 + value_24 - 1;
            value_26 = value_23 >> 3;
            value_27 = AT(uint8, value_4, value_26) & (0xFFu >> value_24);
            pointer_4 = (uint8 *)(value_4 + value_26 + 1);
            value_28 = 0;
            do {
                value_29 = value_25;
                value_28 |= value_27 << value_25;
                value_27 = *pointer_4;
                value_25 -= 8;
                ++pointer_4;
            } while ((uint32)(value_29 + 8) > 0x10);
            value_10 = value_28 | (value_27 >> -(char)value_25);
        }
    } else {
        value_9 = value_3 + value_5 + 8;
        value_10 = 0;
        value_11 = 0;
        *((uint32 *)pointer_1 + 2) = value_9;
        value_12 = *((uint32 *)pointer_1 + 3);
        if (value_9 <= value_12) {
            value_13 = value_3;
            value_14 = value_3 & 7;
            value_15 = value_13 >> 3;
            value_16 = AT(uint8, value_4, value_15) & (0xFFu >> value_14);
            value_17 = 0;
            if (value_14 + (value_5 | 8u) < 9) {
                value_21 = 0;
            } else {
                pointer_3 = (uint8 *)(value_15 + value_4 + 1);
                value_18 = value_5 + value_14;
                value_17 = 0;
                do {
                    value_19 = value_18;
                    value_20 = value_16 << value_18;
                    value_16 = *pointer_3++;
                    value_17 |= value_20;
                    value_18 = value_19 - 8;
                } while ((uint32)(value_19 + 8) > 0x10);
                value_21 = 8 - value_19;
            }
            value_11 = value_17 | (value_16 >> value_21);
        }
        value_141 = value_11 >> value_5;
    }
    value_30 = 0;
    value_31 = value_10;
    value_32 = 40LL * value_8;
    text_3 = (char *)&mp3_data_34812d0 + 24 * value_8 - value_8;
    text_1 = (char *)&mp3_data_34814d0 + value_32;
    text_2 = (char *)&mp3_data_3481390 + value_32;
    do {
        value_35 = 16 * value_31;
        LOW16(value_36) = 0;
        if (pointer_2[3] < 0xC0u)
            value_35 = value_10;
        value_37 = value_9 + 12;
        *((uint32 *)pointer_1 + 2) = value_9 + 12;
        if (value_9 + 12 <= value_12) {
            value_38 = value_9 & 7;
            value_39 = value_9 >> 3;
            value_40 = 0xFFu >> value_38;
            value_41 = value_38 + 4;
            value_42 = value_38 + 20;
            value_43 = 0;
            value_44 = AT(uint8, value_4, value_39) & value_40;
            pointer_5 = (uint8 *)(value_4 + value_39 + 1);
            do {
                value_45 = value_44 << value_41;
                value_44 = *pointer_5++;
                value_41 -= 8;
                value_42 -= 8;
                value_43 |= value_45;
            } while (value_42 > 0x10);
            value_36 = value_43 | (value_44 >> -value_41);
        }
        value_46 = value_9 + 21;
        AT(uint16, arg_1, 8) = value_36;
        *((uint32 *)pointer_1 + 2) = value_9 + 21;
        if (value_9 + 21 <= value_12) {
            value_47 = ((*(uint8 *)(value_4 + (value_37 >> 3)) & (0xFFu >> (value_37 & 7))) << ((value_37 & 7) + 1)) |
                       (*(uint8 *)(value_4 + (value_37 >> 3) + 1) >> (value_37 & 7 ^ 7));
            AT(uint16, arg_1, 10) = ((*(uint8 *)(value_4 + (value_37 >> 3)) & (0xFFu >> (value_37 & 7))) << ((value_37 & 7) + 1)) |
                                    (*(uint8 *)(value_4 + (value_37 >> 3) + 1) >> (value_37 & 7 ^ 7));
            if (value_47 > 0x120)
                return 0xFFFFFFFFLL;
        } else {
            AT(uint16, arg_1, 10) = 0;
        }
        value_48 = value_9 + 29;
        LOW8(value_49) = 0;
        *((uint32 *)pointer_1 + 2) = value_48;
        if (value_48 <= value_12) {
            value_50 = value_46;
            value_51 = value_46 & 7;
            value_52 = value_50 >> 3;
            value_53 = AT(uint8, value_4, value_52) & (0xFFu >> value_51);
            if (value_51) {
                value_49 = value_53 << value_51;
                value_53 = *(uint8 *)(value_4 + value_52 + 1);
                value_54 = 8 - value_51;
            } else {
                value_54 = 0;
            }
            LOW8(value_49) = value_49 | (value_53 >> value_54);
        }
        AT(uint8, arg_1, 14) = value_49;
        value_140 = value_5;
        value_55 = (pointer_2[1] & 8) == 0;
        LOW16(value_5) = 0;
        value_56 = value_48 + 5 * value_55 + 4;
        *((uint32 *)pointer_1 + 2) = value_56;
        if (value_56 <= value_12) {
            value_57 = 5 * value_55 + 4;
            value_58 = value_48;
            value_59 = value_48 & 7;
            value_60 = value_59 + value_57;
            value_61 = value_58 >> 3;
            value_62 = AT(uint8, value_4, value_61) & (0xFFu >> value_59);
            if (value_60 >= 9) {
                LOW8(value_60) = value_60 - 8;
                value_5 = value_62 << value_60;
                value_62 = *(uint8 *)(value_4 + value_61 + 1);
            }
            LOW16(value_5) = value_5 | (value_62 >> (8 - value_60));
        }
        value_63 = value_56 + 1;
        AT(uint16, arg_1, 12) = value_5;
        *(uint64 *)arg_1 = text_3;
        AT(uint16, arg_1, 17) = 22;
        *((uint32 *)pointer_1 + 2) = value_56 + 1;
        if (value_56 < value_12 && (*(uint8 *)(value_4 + (value_56 >> 3)) & (0xFFu >> (value_56 & 7))) >> (value_56 & 7 ^ 7)) {
            value_64 = value_56 + 3;
            *((uint32 *)pointer_1 + 2) = value_56 + 3;
            if (value_56 + 3 > value_12) {
                AT(uint8, arg_1, 15) = 0;
                return 0xFFFFFFFFLL;
            }
            value_65 = value_63 & 7;
            value_66 = (value_56 + 1) >> 3;
            value_67 = AT(uint8, value_4, value_66) & (0xFFu >> value_65);
            if (value_65 == 7) {
                value_68 = 1;
                value_69 = 2 * value_67;
                value_67 = *(uint8 *)(value_4 + value_66 + 1);
            } else {
                value_68 = value_65 + 2;
                value_69 = 0;
            }
            value_94 = value_69 | (value_67 >> (8 - value_68));
            AT(uint8, arg_1, 15) = value_69 | (value_67 >> (8 - value_68));
            if (!((uint8)value_69 | (uint8)(value_67 >> (8 - value_68))))
                return 0xFFFFFFFFLL;
            value_95 = value_56 + 4;
            *((uint32 *)pointer_1 + 2) = value_95;
            if (value_95 <= value_12) {
                value_96 = (*(uint8 *)(value_4 + (value_64 >> 3)) & (0xFFu >> (value_64 & 7))) >> (value_64 & 7 ^ 7);
                AT(uint8, arg_1, 16) = value_96;
                AT(uint16, arg_1, 22) = -249;
                if ((uint8)value_94 == 2) {
                    value_35 &= 0xF0Fu;
                    if (value_96) {
                        value_97 = 30;
                        *(uint64 *)arg_1 = text_1;
                        value_98 = 2 * ((uint8)(pointer_2[1] & 8) >> 3) + 6;
                    LABEL_66:
                        AT(uint8, arg_1, 17) = value_98;
                        AT(uint8, arg_1, 18) = value_97;
                        goto LABEL_67;
                    }
                LABEL_65:
                    AT(uint8, arg_1, 22) = 8;
                    value_97 = 39;
                    *(uint64 *)arg_1 = text_2;
                    value_98 = 0;
                    goto LABEL_66;
                }
            } else {
                AT(uint8, arg_1, 16) = 0;
                AT(uint16, arg_1, 22) = -249;
                if ((uint8)value_94 == 2) {
                    value_35 &= 0xF0Fu;
                    goto LABEL_65;
                }
            }
        LABEL_67:
            value_99 = *((uint32 *)pointer_1 + 2);
            value_100 = *pointer_1;
            value_71 = 0;
            value_101 = value_99 + 10;
            *((uint32 *)pointer_1 + 2) = value_99 + 10;
            value_102 = *((uint32 *)pointer_1 + 3);
            if (value_99 + 10 <= value_102) {
                value_103 = value_99 & 7;
                value_104 = value_99 >> 3;
                value_105 = 0xFFu >> value_103;
                value_106 = value_103 + 2;
                value_107 = value_103 + 18;
                value_108 = AT(uint8, value_100, value_104);
                pointer_7 = (uint8 *)(value_100 + value_104 + 1);
                value_109 = value_108 & value_105;
                value_110 = 0;
                do {
                    value_111 = value_109 << value_106;
                    value_106 -= 8;
                    value_107 -= 8;
                    value_110 |= value_111;
                    value_109 = *pointer_7++;
                } while (value_107 > 0x10);
                value_71 = 32 * (value_110 | (value_109 >> -value_106));
            }
            value_112 = value_99 + 13;
            LOW8(value_113) = 0;
            *((uint32 *)pointer_1 + 2) = value_112;
            if (value_112 <= value_102) {
                value_114 = value_101;
                value_115 = value_101 & 7;
                value_116 = value_114 >> 3;
                value_117 = AT(uint8, value_100, value_116) & (0xFFu >> value_115);
                if (value_115 < 6) {
                    value_118 = value_115 + 3;
                } else {
                    value_118 = value_115 - 5;
                    value_113 = value_117 << value_118;
                    value_117 = *(uint8 *)(value_100 + value_116 + 1);
                }
                LOW8(value_113) = value_113 | (value_117 >> (8 - value_118));
            }
            AT(uint8, arg_1, 25) = value_113;
            value_119 = 0;
            value_120 = *((uint32 *)pointer_1 + 2);
            value_121 = *pointer_1;
            *((uint32 *)pointer_1 + 2) = value_120 + 3;
            if (value_120 + 3 <= *((uint32 *)pointer_1 + 3)) {
                value_122 = value_120;
                value_123 = value_120 & 7;
                value_124 = value_122 >> 3;
                value_125 = AT(uint8, value_121, value_124) & (0xFFu >> value_123);
                if (value_123 < 6) {
                    value_126 = value_123 + 3;
                } else {
                    value_126 = value_123 - 5;
                    value_119 = value_125 << value_126;
                    value_125 = *(uint8 *)(value_121 + value_124 + 1);
                }
                value_119 |= value_125 >> (8 - value_126);
            }
            AT(uint8, arg_1, 26) = value_119;
            value_127 = 0;
            value_128 = *((uint32 *)pointer_1 + 2);
            value_129 = *pointer_1;
            *((uint32 *)pointer_1 + 2) = value_128 + 3;
            if (value_128 + 3 <= *((uint32 *)pointer_1 + 3)) {
                value_130 = value_128;
                value_131 = value_128 & 7;
                value_132 = value_130 >> 3;
                value_133 = AT(uint8, value_129, value_132) & (0xFFu >> value_131);
                if (value_131 < 6) {
                    value_134 = value_131 + 3;
                } else {
                    value_134 = value_131 - 5;
                    value_127 = value_133 << value_134;
                    value_133 = *(uint8 *)(value_129 + value_132 + 1);
                }
                value_127 |= value_133 >> (8 - value_134);
            }
            AT(uint8, arg_1, 27) = value_127;
            goto LABEL_87;
        }
        value_70 = value_56 + 16;
        value_71 = 0;
        AT(uint16, arg_1, 15) = 0;
        *((uint32 *)pointer_1 + 2) = value_56 + 16;
        if (value_56 + 16 <= value_12) {
            value_72 = value_63 & 7;
            value_73 = 0xFFu >> value_72;
            value_74 = value_72 + 7;
            value_75 = value_72 + 23;
            value_76 = (value_56 + 1) >> 3;
            value_77 = AT(uint8, value_4, value_76);
            pointer_6 = (uint8 *)(value_4 + value_76 + 1);
            value_78 = value_77 & value_73;
            value_79 = 0;
            do {
                value_80 = value_78 << value_74;
                value_74 -= 8;
                value_75 -= 8;
                value_79 |= value_80;
                value_78 = *pointer_6++;
            } while (value_75 > 0x10);
            value_71 = value_79 | (value_78 >> -value_74);
        }
        LOW8(value_81) = 0;
        *((uint32 *)pointer_1 + 2) = value_56 + 20;
        if (value_56 + 20 <= value_12) {
            value_82 = value_56 & 7;
            value_83 = value_70 >> 3;
            value_84 = AT(uint8, value_4, value_83) & (0xFFu >> value_82);
            if (value_82 < 5) {
                value_85 = value_82 + 4;
            } else {
                value_85 = value_82 - 4;
                value_81 = value_84 << value_85;
                value_84 = *(uint8 *)(value_4 + value_83 + 1);
            }
            LOW8(value_81) = value_81 | (value_84 >> (8 - value_85));
        }
        AT(uint8, arg_1, 22) = value_81;
        value_86 = 0;
        value_87 = *((uint32 *)pointer_1 + 2);
        value_88 = *pointer_1;
        *((uint32 *)pointer_1 + 2) = value_87 + 3;
        if (value_87 + 3 <= *((uint32 *)pointer_1 + 3)) {
            value_89 = value_87;
            value_90 = value_87 & 7;
            value_91 = value_89 >> 3;
            value_92 = AT(uint8, value_88, value_91) & (0xFFu >> value_90);
            if (value_90 < 6) {
                value_93 = value_90 + 3;
            } else {
                value_93 = value_90 - 5;
                value_86 = value_92 << value_93;
                value_92 = *(uint8 *)(value_88 + value_91 + 1);
            }
            value_86 |= value_92 >> (8 - value_93);
        }
        AT(uint8, arg_1, 23) = value_86;
        AT(uint8, arg_1, 24) = -1;
    LABEL_87:
        AT(uint8, arg_1, 19) = value_71 >> 10;
        AT(uint8, arg_1, 20) = (value_71 >> 5) & 0x1F;
        AT(uint8, arg_1, 21) = value_71 & 0x1F;
        if ((pointer_2[1] & 8) != 0) {
            value_137 = *((uint32 *)pointer_1 + 2);
            value_4 = *pointer_1;
            LOW8(value_136) = 0;
            value_135 = value_137 + 1;
            *((uint32 *)pointer_1 + 2) = value_137 + 1;
            value_12 = *((uint32 *)pointer_1 + 3);
            if (value_137 < value_12)
                value_136 = (*(uint8 *)(value_4 + (value_137 >> 3)) & (0xFFu >> (value_137 & 7))) >> (value_137 & 7 ^ 7);
        } else {
            value_135 = *((uint32 *)pointer_1 + 2);
            value_4 = *pointer_1;
            value_12 = *((uint32 *)pointer_1 + 3);
            LOW8(value_136) = (uint16)value_5 >= 0x1F4u;
        }
        value_138 = value_135 + 1;
        AT(uint8, arg_1, 28) = value_136;
        *((uint32 *)pointer_1 + 2) = value_135 + 1;
        if (value_135 >= value_12)
            LOW8(value_139) = 0;
        else
            value_139 = (*(uint8 *)(value_4 + (value_135 >> 3)) & (0xFFu >> (value_135 & 7))) >> (value_135 & 7 ^ 7);
        value_9 = value_135 + 2;
        AT(uint8, arg_1, 29) = value_139;
        *((uint32 *)pointer_1 + 2) = value_9;
        if (value_9 <= value_12)
            value_33 = (*(uint8 *)(value_4 + (value_138 >> 3)) & (0xFFu >> (value_138 & 7))) >> (value_138 & 7 ^ 7);
        else
            LOW8(value_33) = 0;
        AT(uint8, arg_1, 30) = value_33;
        value_34 = value_35;
        value_31 = 16 * value_35;
        value_30 += (uint16)value_36;
        value_10 = value_31;
        AT(uint8, arg_1, 31) = (value_34 >> 12) & 0xF;
        arg_1 += 32;
        value_5 = value_140 - 1;
    } while (value_140 != 1);
    result = 0xFFFFFFFFLL;
    if (value_30 + value_9 <= (int)(value_12 + 8 * value_141))
        return value_141;
    return result;
}

// Runs the synthesis filter over one granule.
uint64 drmp3d_synth_granule(void *src, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, char *text_1) {
    uint64 value_1, value_4, value_24, result, value_52, value_55, value_73;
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
    Vec128 vector_211, vector_212, vector_213, vector_214, vector_215, vector_216, vector_217, vector_218, vector_219, vector_220,
        vector_221, vector_222, vector_223, vector_224;
    Vec128 vector_225, vector_226, vector_227, vector_228, vector_229, vector_230, vector_231, vector_232, vector_233, vector_234,
        vector_235, vector_236, vector_237, vector_238;
    Vec128 vector_239, vector_240, vector_241, vector_242, vector_243, vector_244, vector_245, vector_246, vector_247, vector_249,
        vector_250, vector_251, vector_252, vector_253;
    Vec128 vector_254, vector_255, vector_256, vector_257, vector_258, vector_259, vector_260, vector_261, vector_262, vector_263,
        vector_264, vector_265, vector_266, vector_267;
    Vec128 vector_268, vector_269, vector_270, vector_271, vector_272, vector_273, vector_274, vector_275, vector_276, vector_277,
        vector_278, vector_279, vector_280;
    int64 value_2, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_17, value_18, value_19, value_20, value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_32, value_33,
        value_34;
    int64 value_35, value_37, value_39, value_40, value_41, value_42, value_43, i, value_51, value_53, value_54, value_56, value_57,
        value_58;
    int64 value_59, value_60, value_61, value_62, value_63, value_64, value_65, value_66, value_67, value_68, value_69, value_70, value_71,
        value_72;
    int64 value_74, value_75, value_76, value_77;
    int value_21, value_22, value_23, value_36, value_38, value_44, value_45, value_46, value_47, value_48, value_49, value_50;
    Vec128 vector_248;
    char *text_2;
    float *pointer_1;
    uint32 *pointer_2;
    char *text_3;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    int16 *pointer_6;
    char *text_4;
    int16 *pointer_7;
    float *pointer_8;
    float *pointer_9;
    int16 *pointer_10;
    char *text_5;
    uint32 *pointer_11;
    char *text_6;
    float *pointer_12;
    char *text_7;
    float *pointer_13;
    void *dest;
    int16 *pointer_14;
    float *pointer_15;
    float *pointer_16;

    value_1 = (uint32)arg_2;
    value_76 = arg_4;
    value_77 = arg_3;
    if ((int)arg_3 > 0) {
        vector_1.m128_i32[0] = 1045147567;
        vector_1.m128_i32[1] = 1045147567;
        vector_1.m128_i32[2] = 1045147567;
        vector_1.m128_i32[3] = 1045147567;
        vector_2.m128_i32[0] = 1053028117;
        vector_2.m128_i32[1] = 1053028117;
        vector_2.m128_i32[2] = 1053028117;
        vector_2.m128_i32[3] = 1053028117;
        vector_3.m128_i32[0] = 1057128951;
        vector_3.m128_i32[1] = 1057128951;
        vector_3.m128_i32[2] = 1057128951;
        vector_3.m128_i32[3] = 1057128951;
        vector_4.m128_i32[0] = 1057655764;
        vector_4.m128_i32[1] = 1057655764;
        vector_4.m128_i32[2] = 1057655764;
        vector_4.m128_i32[3] = 1057655764;
        vector_5.m128_i32[0] = 1058664893;
        vector_5.m128_i32[1] = 1058664893;
        vector_5.m128_i32[2] = 1058664893;
        vector_5.m128_i32[3] = 1058664893;
        vector_6.m128_i32[0] = 1063675095;
        vector_6.m128_i32[1] = 1063675095;
        vector_6.m128_i32[2] = 1063675095;
        vector_6.m128_i32[3] = 1063675095;
        value_2 = (uint32)value_77;
        value_3 = 0;
        do {
            value_4 = 0;
            value_5 = arg_1 + 2304 * value_3;
            do {
                vector_31 = *(Vec128 *)(value_5 + 4 * value_4 + 1080);
                vector_32 = *(Vec128 *)(value_5 + 4 * value_4 + 1152);
                vector_33.m128_i32[0] = 1092815430;
                vector_33.m128_i32[1] = 1092815430;
                vector_33.m128_i32[2] = 1092815430;
                vector_33.m128_i32[3] = 1092815430;
                vector_34 = *(Vec128 *)(value_5 + 4 * value_4);
                vector_35 = *(Vec128 *)(value_5 + 4 * value_4 + 2232);
                vector_36.m128_i32[0] = 1059897405;
                vector_36.m128_i32[1] = 1059897405;
                vector_36.m128_i32[2] = 1059897405;
                vector_36.m128_i32[3] = 1059897405;
                vector_37.m128_i32[0] = 1084439708;
                vector_37.m128_i32[1] = 1084439708;
                vector_37.m128_i32[2] = 1084439708;
                vector_37.m128_i32[3] = 1084439708;
                value_6 = value_5 + 4 * value_4;
                value_7 = 0;
                vector_38 = v_addps(vector_31, vector_32);
                vector_39 = v_subps(vector_31, vector_32);
                vector_40 = v_addps(vector_35, vector_34);
                vector_41 = v_mulps(vector_39, vector_33);
                vector_33.m128_i32[0] = 1056974725;
                vector_33.m128_i32[1] = 1056974725;
                vector_33.m128_i32[2] = 1056974725;
                vector_33.m128_i32[3] = 1056974725;
                vector_249 = v_addps(vector_40, vector_38);
                vector_42 = v_mulps(v_subps(vector_34, vector_35), vector_33);
                vector_33.m128_i32[0] = 1057005197;
                vector_33.m128_i32[1] = 1057005197;
                vector_33.m128_i32[2] = 1057005197;
                vector_33.m128_i32[3] = 1057005197;
                vector_257 = v_mulps(v_subps(vector_40, vector_38), vector_33);
                vector_265 = v_addps(vector_41, vector_42);
                vector_43 = v_mulps(v_subps(vector_42, vector_41), vector_33);
                vector_33.m128_i32[0] = 1079645762;
                vector_33.m128_i32[1] = 1079645762;
                vector_33.m128_i32[2] = 1079645762;
                vector_33.m128_i32[3] = 1079645762;
                vector_273 = vector_43;
                vector_44 = AT(Vec128, value_6, 1008);
                vector_45 = AT(Vec128, value_6, 1224);
                vector_46 = AT(Vec128, value_6, 72);
                vector_47 = AT(Vec128, value_6, 2160);
                vector_48 = v_addps(vector_45, vector_44);
                vector_49 = v_subps(vector_44, vector_45);
                vector_50 = v_addps(vector_47, vector_46);
                vector_51 = v_mulps(vector_49, vector_33);
                vector_33.m128_i32[0] = 1057056395;
                vector_33.m128_i32[1] = 1057056395;
                vector_33.m128_i32[2] = 1057056395;
                vector_33.m128_i32[3] = 1057056395;
                vector_250 = v_addps(vector_48, vector_50);
                vector_52 = v_mulps(v_subps(vector_46, vector_47), vector_33);
                vector_33.m128_i32[0] = 1057342072;
                vector_33.m128_i32[1] = 1057342072;
                vector_33.m128_i32[2] = 1057342072;
                vector_33.m128_i32[3] = 1057342072;
                vector_258 = v_mulps(v_subps(vector_50, vector_48), vector_33);
                vector_53 = v_addps(vector_51, vector_52);
                vector_54 = v_mulps(v_subps(vector_52, vector_51), vector_33);
                vector_266 = vector_53;
                vector_33.m128_i32[0] = 1073984175;
                vector_33.m128_i32[1] = 1073984175;
                vector_33.m128_i32[2] = 1073984175;
                vector_33.m128_i32[3] = 1073984175;
                vector_274 = vector_54;
                vector_55 = AT(Vec128, value_6, 936);
                vector_56 = AT(Vec128, value_6, 1296);
                vector_57 = AT(Vec128, value_6, 144);
                vector_58 = AT(Vec128, value_6, 2088);
                vector_59 = v_addps(vector_56, vector_55);
                vector_60 = v_subps(vector_55, vector_56);
                vector_61 = v_addps(vector_58, vector_57);
                vector_62 = v_mulps(vector_60, vector_33);
                vector_33.m128_i32[0] = 1057223771;
                vector_33.m128_i32[1] = 1057223771;
                vector_33.m128_i32[2] = 1057223771;
                vector_33.m128_i32[3] = 1057223771;
                vector_251 = v_addps(vector_59, vector_61);
                vector_63 = v_mulps(v_subps(vector_57, vector_58), vector_33);
                vector_33.m128_i32[0] = 1058087743;
                vector_33.m128_i32[1] = 1058087743;
                vector_33.m128_i32[2] = 1058087743;
                vector_33.m128_i32[3] = 1058087743;
                vector_259 = v_mulps(v_subps(vector_61, vector_59), vector_33);
                vector_64 = v_addps(vector_62, vector_63);
                vector_65 = v_mulps(v_subps(vector_63, vector_62), vector_33);
                vector_267 = vector_64;
                vector_33.m128_i32[0] = 1069414683;
                vector_33.m128_i32[1] = 1069414683;
                vector_33.m128_i32[2] = 1069414683;
                vector_33.m128_i32[3] = 1069414683;
                vector_275 = vector_65;
                vector_66 = AT(Vec128, value_6, 864);
                vector_67 = AT(Vec128, value_6, 1368);
                vector_68 = AT(Vec128, value_6, 216);
                vector_69 = AT(Vec128, value_6, 2016);
                vector_70 = v_addps(vector_67, vector_66);
                vector_71 = v_subps(vector_66, vector_67);
                vector_72 = v_addps(vector_69, vector_68);
                vector_73 = v_mulps(vector_71, vector_33);
                vector_33.m128_i32[0] = 1057485416;
                vector_33.m128_i32[1] = 1057485416;
                vector_33.m128_i32[2] = 1057485416;
                vector_33.m128_i32[3] = 1057485416;
                vector_252 = v_addps(vector_70, vector_72);
                vector_74 = v_mulps(v_subps(vector_68, vector_69), vector_33);
                vector_33.m128_i32[0] = 1059427869;
                vector_33.m128_i32[1] = 1059427869;
                vector_33.m128_i32[2] = 1059427869;
                vector_33.m128_i32[3] = 1059427869;
                vector_260 = v_mulps(v_subps(vector_72, vector_70), vector_33);
                vector_75 = v_addps(vector_73, vector_74);
                vector_76 = v_mulps(v_subps(vector_74, vector_73), vector_33);
                vector_268 = vector_75;
                vector_33.m128_i32[0] = 1066774581;
                vector_33.m128_i32[1] = 1066774581;
                vector_33.m128_i32[2] = 1066774581;
                vector_33.m128_i32[3] = 1066774581;
                vector_276 = vector_76;
                vector_77 = AT(Vec128, value_6, 792);
                vector_78 = AT(Vec128, value_6, 1440);
                vector_79 = AT(Vec128, value_6, 288);
                vector_80 = AT(Vec128, value_6, 1944);
                vector_81 = v_addps(vector_78, vector_77);
                vector_82 = v_subps(vector_77, vector_78);
                vector_83 = v_addps(vector_80, vector_79);
                vector_84 = v_mulps(vector_82, vector_33);
                vector_33.m128_i32[0] = 1057855544;
                vector_33.m128_i32[1] = 1057855544;
                vector_33.m128_i32[2] = 1057855544;
                vector_33.m128_i32[3] = 1057855544;
                vector_253 = v_addps(vector_81, vector_83);
                vector_85 = v_mulps(v_subps(vector_79, vector_80), vector_33);
                vector_33.m128_i32[0] = 1061799040;
                vector_33.m128_i32[1] = 1061799040;
                vector_33.m128_i32[2] = 1061799040;
                vector_33.m128_i32[3] = 1061799040;
                vector_261 = v_mulps(v_subps(vector_83, vector_81), vector_33);
                vector_86 = v_addps(vector_84, vector_85);
                vector_87 = v_mulps(v_subps(vector_85, vector_84), vector_33);
                vector_269 = vector_86;
                vector_33.m128_i32[0] = 1064892987;
                vector_33.m128_i32[1] = 1064892987;
                vector_33.m128_i32[2] = 1064892987;
                vector_33.m128_i32[3] = 1064892987;
                vector_277 = vector_87;
                vector_88 = AT(Vec128, value_6, 720);
                vector_89 = AT(Vec128, value_6, 1512);
                vector_90 = AT(Vec128, value_6, 360);
                vector_91 = AT(Vec128, value_6, 1872);
                vector_92 = v_addps(vector_89, vector_88);
                vector_93 = v_subps(vector_88, vector_89);
                vector_94 = v_addps(vector_91, vector_90);
                vector_95 = v_mulps(vector_93, vector_33);
                vector_33.m128_i32[0] = 1058356026;
                vector_33.m128_i32[1] = 1058356026;
                vector_33.m128_i32[2] = 1058356026;
                vector_33.m128_i32[3] = 1058356026;
                vector_254 = v_addps(vector_92, vector_94);
                vector_96 = v_mulps(v_subps(vector_90, vector_91), vector_33);
                vector_33.m128_i32[0] = 1065862217;
                vector_33.m128_i32[1] = 1065862217;
                vector_33.m128_i32[2] = 1065862217;
                vector_33.m128_i32[3] = 1065862217;
                vector_262 = v_mulps(v_subps(vector_94, vector_92), vector_33);
                vector_97 = v_addps(vector_95, vector_96);
                vector_98 = v_mulps(v_subps(vector_96, vector_95), vector_33);
                vector_270 = vector_97;
                vector_33.m128_i32[0] = 1062657950;
                vector_33.m128_i32[1] = 1062657950;
                vector_33.m128_i32[2] = 1062657950;
                vector_33.m128_i32[3] = 1062657950;
                vector_278 = vector_98;
                vector_99 = AT(Vec128, value_6, 648);
                vector_100 = AT(Vec128, value_6, 1584);
                vector_101 = AT(Vec128, value_6, 432);
                vector_102 = AT(Vec128, value_6, 1800);
                vector_103 = v_addps(vector_100, vector_99);
                vector_104 = v_subps(vector_99, vector_100);
                vector_105 = v_addps(vector_102, vector_101);
                vector_106 = v_mulps(vector_104, vector_33);
                vector_33.m128_i32[0] = 1059019886;
                vector_33.m128_i32[1] = 1059019886;
                vector_33.m128_i32[2] = 1059019886;
                vector_33.m128_i32[3] = 1059019886;
                vector_255 = v_addps(vector_103, vector_105);
                vector_107 = v_mulps(v_subps(vector_101, vector_102), vector_33);
                vector_33.m128_i32[0] = 1071413542;
                vector_33.m128_i32[1] = 1071413542;
                vector_33.m128_i32[2] = 1071413542;
                vector_33.m128_i32[3] = 1071413542;
                vector_263 = v_mulps(v_subps(vector_105, vector_103), vector_33);
                vector_108 = v_addps(vector_106, vector_107);
                vector_109 = v_mulps(v_subps(vector_107, vector_106), vector_33);
                vector_271 = vector_108;
                vector_33.m128_i32[0] = 1061067246;
                vector_33.m128_i32[1] = 1061067246;
                vector_33.m128_i32[2] = 1061067246;
                vector_33.m128_i32[3] = 1061067246;
                vector_279 = vector_109;
                vector_110 = AT(Vec128, value_6, 504);
                vector_111 = AT(Vec128, value_6, 576);
                vector_112 = AT(Vec128, value_6, 1656);
                vector_113 = AT(Vec128, value_6, 1728);
                vector_114 = v_addps(vector_112, vector_111);
                vector_115 = v_subps(vector_111, vector_112);
                vector_116 = v_addps(vector_113, vector_110);
                vector_117 = v_mulps(vector_115, vector_33);
                vector_118 = v_mulps(v_subps(vector_110, vector_113), vector_36);
                vector_256 = v_addps(vector_114, vector_116);
                vector_264 = v_mulps(v_subps(vector_116, vector_114), vector_37);
                vector_272 = v_addps(vector_117, vector_118);
                vector_280 = v_mulps(v_subps(vector_118, vector_117), vector_37);
                do {
                    vector_119 = vector_1;
                    vector_120 = vector_6;
                    vector_121 = vector_5;
                    vector_122 = vector_4;
                    vector_123 = vector_3;
                    vector_124 = vector_2;
                    vector_125 = *(Vec128 *)((char *)&vector_249 + value_7);
                    vector_126 = *(Vec128 *)((char *)&vector_256 + value_7);
                    vector_127 = *(Vec128 *)((char *)&vector_250 + value_7);
                    vector_128 = *(Vec128 *)((char *)&vector_251 + value_7);
                    vector_129 = *(Vec128 *)((char *)&vector_254 + value_7);
                    vector_130 = *(Vec128 *)((char *)&vector_252 + value_7);
                    vector_131 = *(Vec128 *)((char *)&vector_253 + value_7);
                    vector_132 = *(Vec128 *)((char *)&vector_255 + value_7);
                    vector_133 = v_subps(vector_125, vector_126);
                    vector_134 = v_addps(vector_126, vector_125);
                    vector_135 = v_subps(vector_127, vector_132);
                    vector_136 = v_subps(vector_128, vector_129);
                    vector_137 = v_addps(vector_128, vector_129);
                    vector_138 = v_subps(vector_130, vector_131);
                    vector_139 = v_addps(vector_132, vector_127);
                    vector_140 = v_addps(vector_130, vector_131);
                    vector_141 = v_subps(vector_134, vector_140);
                    vector_142 = v_addps(vector_140, vector_134);
                    vector_143 = v_subps(vector_139, vector_137);
                    vector_144 = v_addps(vector_139, vector_137);
                    vector_145 = v_addps(vector_144, vector_142);
                    vector_146 = v_subps(vector_142, vector_144);
                    vector_147 = v_addps(vector_135, vector_133);
                    *(Vec128 *)((char *)&vector_249 + value_7) = vector_145;
                    vector_145.m128_i32[0] = 1060439283;
                    vector_145.m128_i32[1] = 1060439283;
                    vector_145.m128_i32[2] = 1060439283;
                    vector_145.m128_i32[3] = 1060439283;
                    *(Vec128 *)((char *)&vector_253 + value_7) = v_mulps(vector_145, vector_146);
                    vector_148 = v_addps(vector_138, vector_136);
                    vector_149 = v_addps(vector_135, vector_136);
                    vector_2 = vector_124;
                    vector_3 = vector_123;
                    vector_4 = vector_122;
                    vector_5 = vector_121;
                    vector_6 = vector_120;
                    vector_1 = vector_119;
                    vector_119.m128_i32[0] = 1067924853;
                    vector_119.m128_i32[1] = 1067924853;
                    vector_119.m128_i32[2] = 1067924853;
                    vector_119.m128_i32[3] = 1067924853;
                    vector_150 = v_mulps(vector_145, vector_149);
                    vector_151 = v_mulps(v_addps(vector_143, vector_141), vector_145);
                    vector_152 = v_subps(vector_148, v_mulps(vector_1, vector_147));
                    vector_153 = v_subps(vector_133, vector_150);
                    vector_154 = v_addps(vector_133, vector_150);
                    vector_155 = v_addps(v_mulps(vector_2, vector_152), vector_147);
                    vector_156 = v_subps(vector_152, v_mulps(vector_1, vector_155));
                    *(Vec128 *)((char *)&vector_250 + value_7) = v_mulps(v_addps(vector_154, vector_155), vector_3);
                    *(Vec128 *)((char *)&vector_251 + value_7) = v_mulps(v_addps(vector_151, vector_141), vector_4);
                    *(Vec128 *)((char *)&vector_252 + value_7) = v_mulps(vector_5, v_subps(vector_153, vector_156));
                    *(Vec128 *)((char *)&vector_254 + value_7) = v_mulps(v_addps(vector_153, vector_156), vector_6);
                    vector_157 = v_subps(vector_141, vector_151);
                    vector_141.m128_i32[0] = 1076102863;
                    vector_141.m128_i32[1] = 1076102863;
                    vector_141.m128_i32[2] = 1076102863;
                    vector_141.m128_i32[3] = 1076102863;
                    *(Vec128 *)((char *)&vector_255 + value_7) = v_mulps(vector_119, vector_157);
                    *(Vec128 *)((char *)&vector_256 + value_7) = v_mulps(v_subps(vector_154, vector_155), vector_141);
                    value_7 += 128;
                } while ((uint32)value_7 != 512);
                vector_158 = vector_274;
                vector_159 = v_addps(vector_274, vector_273);
                if (value_4 > (uint32)(arg_2 - 3)) {
                    *(uint64 *)value_6 = vector_249.m128_u64[0];
                    AT(uint64, value_6, 72) = v_addps(vector_159, vector_265).m128_u64[0];
                    vector_7 = vector_258;
                    AT(uint64, value_6, 144) = v_addps(vector_258, vector_257).m128_u64[0];
                    vector_8 = vector_266;
                    AT(uint64, value_6, 216) = v_addps(vector_159, vector_266).m128_u64[0];
                    vector_9 = vector_275;
                    vector_10 = v_addps(vector_158, vector_275);
                    AT(uint64, value_6, 288) = vector_250.m128_u64[0];
                    AT(uint64, value_6, 360) = v_addps(vector_8, vector_10).m128_u64[0];
                    vector_11 = vector_259;
                    AT(uint64, value_6, 432) = v_addps(vector_7, vector_259).m128_u64[0];
                    vector_12 = vector_267;
                    AT(uint64, value_6, 504) = v_addps(vector_10, vector_267).m128_u64[0];
                    vector_13 = vector_276;
                    vector_14 = v_addps(vector_9, vector_276);
                    AT(uint64, value_6, 576) = vector_251.m128_u64[0];
                    AT(uint64, value_6, 648) = v_addps(vector_12, vector_14).m128_u64[0];
                    vector_15 = vector_260;
                    AT(uint64, value_6, 720) = v_addps(vector_11, vector_260).m128_u64[0];
                    vector_16 = vector_268;
                    AT(uint64, value_6, 792) = v_addps(vector_14, vector_268).m128_u64[0];
                    vector_17 = vector_277;
                    vector_18 = v_addps(vector_13, vector_277);
                    AT(uint64, value_6, 864) = vector_252.m128_u64[0];
                    AT(uint64, value_6, 936) = v_addps(vector_16, vector_18).m128_u64[0];
                    vector_19 = vector_261;
                    AT(uint64, value_6, 1008) = v_addps(vector_15, vector_261).m128_u64[0];
                    vector_20 = vector_269;
                    AT(uint64, value_6, 1080) = v_addps(vector_18, vector_269).m128_u64[0];
                    vector_21 = vector_278;
                    vector_22 = v_addps(vector_17, vector_278);
                    AT(uint64, value_6, 1152) = vector_253.m128_u64[0];
                    AT(uint64, value_6, 1224) = v_addps(vector_20, vector_22).m128_u64[0];
                    vector_23 = vector_262;
                    AT(uint64, value_6, 1296) = v_addps(vector_19, vector_262).m128_u64[0];
                    vector_24 = vector_270;
                    AT(uint64, value_6, 1368) = v_addps(vector_22, vector_270).m128_u64[0];
                    vector_25 = vector_279;
                    vector_26 = v_addps(vector_21, vector_279);
                    AT(uint64, value_6, 1440) = vector_254.m128_u64[0];
                    AT(uint64, value_6, 1512) = v_addps(vector_24, vector_26).m128_u64[0];
                    vector_27 = vector_263;
                    AT(uint64, value_6, 1584) = v_addps(vector_23, vector_263).m128_u64[0];
                    vector_28 = vector_271;
                    AT(uint64, value_6, 1656) = v_addps(vector_26, vector_271).m128_u64[0];
                    vector_29 = vector_280;
                    vector_30 = v_addps(vector_25, vector_280);
                    AT(uint64, value_6, 1728) = vector_255.m128_u64[0];
                    AT(uint64, value_6, 1800) = v_addps(vector_28, vector_30).m128_u64[0];
                    vector_28.m128_u64[0] = vector_264.m128_u64[0];
                    AT(uint64, value_6, 1872) = v_addps(vector_27, vector_264).m128_u64[0];
                    vector_27.m128_u64[0] = v_addps(vector_29, vector_272).m128_u64[0];
                    AT(uint64, value_6, 1944) = v_addps(vector_30, vector_272).m128_u64[0];
                    AT(uint64, value_6, 2016) = vector_256.m128_u64[0];
                    AT(uint64, value_6, 2088) = vector_27.m128_u64[0];
                    AT(uint64, value_6, 2160) = vector_28.m128_u64[0];
                    AT(uint64, value_6, 2232) = vector_29.m128_u64[0];
                } else {
                    *(Vec128 *)value_6 = vector_249;
                    AT(Vec128, value_6, 72) = v_addps(vector_159, vector_265);
                    vector_160 = vector_258;
                    AT(Vec128, value_6, 144) = v_addps(vector_258, vector_257);
                    vector_161 = vector_266;
                    AT(Vec128, value_6, 216) = v_addps(vector_159, vector_266);
                    vector_162 = vector_275;
                    vector_163 = v_addps(vector_158, vector_275);
                    AT(Vec128, value_6, 288) = vector_250;
                    AT(Vec128, value_6, 360) = v_addps(vector_161, vector_163);
                    vector_164 = vector_259;
                    AT(Vec128, value_6, 432) = v_addps(vector_160, vector_259);
                    vector_165 = vector_267;
                    AT(Vec128, value_6, 504) = v_addps(vector_163, vector_267);
                    vector_166 = vector_276;
                    vector_167 = v_addps(vector_162, vector_276);
                    AT(Vec128, value_6, 576) = vector_251;
                    AT(Vec128, value_6, 648) = v_addps(vector_165, vector_167);
                    vector_168 = vector_260;
                    AT(Vec128, value_6, 720) = v_addps(vector_164, vector_260);
                    vector_169 = vector_268;
                    AT(Vec128, value_6, 792) = v_addps(vector_167, vector_268);
                    vector_170 = vector_277;
                    vector_171 = v_addps(vector_166, vector_277);
                    AT(Vec128, value_6, 864) = vector_252;
                    AT(Vec128, value_6, 936) = v_addps(vector_169, vector_171);
                    vector_172 = vector_261;
                    AT(Vec128, value_6, 1008) = v_addps(vector_168, vector_261);
                    vector_173 = vector_269;
                    AT(Vec128, value_6, 1080) = v_addps(vector_171, vector_269);
                    vector_174 = vector_278;
                    vector_175 = v_addps(vector_170, vector_278);
                    AT(Vec128, value_6, 1152) = vector_253;
                    AT(Vec128, value_6, 1224) = v_addps(vector_173, vector_175);
                    vector_176 = vector_262;
                    AT(Vec128, value_6, 1296) = v_addps(vector_172, vector_262);
                    vector_177 = vector_270;
                    AT(Vec128, value_6, 1368) = v_addps(vector_175, vector_270);
                    vector_178 = vector_279;
                    vector_179 = v_addps(vector_174, vector_279);
                    AT(Vec128, value_6, 1440) = vector_254;
                    AT(Vec128, value_6, 1512) = v_addps(vector_177, vector_179);
                    vector_180 = vector_263;
                    AT(Vec128, value_6, 1584) = v_addps(vector_176, vector_263);
                    vector_181 = vector_271;
                    AT(Vec128, value_6, 1656) = v_addps(vector_179, vector_271);
                    vector_182 = vector_280;
                    vector_183 = v_addps(vector_178, vector_280);
                    AT(Vec128, value_6, 1728) = vector_255;
                    AT(Vec128, value_6, 1800) = v_addps(vector_181, vector_183);
                    vector_184 = vector_264;
                    AT(Vec128, value_6, 1872) = v_addps(vector_180, vector_264);
                    vector_185 = v_addps(vector_182, vector_272);
                    AT(Vec128, value_6, 1944) = v_addps(vector_183, vector_272);
                    AT(Vec128, value_6, 2016) = vector_256;
                    AT(Vec128, value_6, 2088) = vector_185;
                    AT(Vec128, value_6, 2160) = vector_184;
                    AT(Vec128, value_6, 2232) = vector_182;
                }
                value_4 += 4LL;
            } while (value_4 < (uint32)arg_2);
            ++value_3;
        } while (value_3 != value_2);
    }
    value_59 = arg_2;
    dest = src;
    memcpy(text_1, src, 0xF00u);
    text_2 = text_1;
    value_8 = 0;
    value_56 = (int)value_77 - 1LL;
    value_73 = 32 * (int)value_77;
    value_9 = 66LL * (int)value_77;
    value_10 = 62LL * (int)value_77;
    value_58 = 4 * value_73;
    value_74 = 126LL * (int)value_77;
    text_7 = text_1 + 4324;
    value_57 = 576 * (int)value_77 - 576;
    value_11 = ((int64)(int)value_77 << 7) - 2;
    value_12 = 68LL * (int)value_77 - 2;
    value_13 = ((int64)(int)value_77 << 6) - 2;
    value_75 = 1084;
    value_52 = 2LL * (int)value_77;
    pointer_13 = (float *)value_52;
    pointer_1 = (float *)(value_52 - 2 + value_52);
    value_14 = value_57 + 271;
    value_15 = value_57 + 307;
    value_16 = 1228;
    value_17 = value_76;
    text_6 = text_2;
    value_55 = value_1;
    value_65 = arg_1;
    do {
        value_70 = value_13;
        value_67 = value_10;
        value_69 = value_12;
        value_71 = value_14;
        value_68 = value_9;
        value_66 = value_11;
        value_72 = value_15;
        pointer_12 = pointer_1;
        pointer_2 = (uint32 *)(arg_1 + 4 * value_8);
        text_3 = text_2;
        value_18 = value_73 * value_8;
        value_19 = value_8 << 8;
        pointer_3 = (float *)&text_2[256 * value_8 + 244];
        *(uint32 *)&text_2[value_19 + 4080] = pointer_2[288];
        pointer_14 = (int16 *)(value_17 + 2 * value_18);
        pointer_4 = (float *)&pointer_14[value_56];
        pointer_16 = pointer_4;
        value_20 = value_57;
        value_54 = value_8;
        *(uint32 *)&text_2[value_19 + 4084] = pointer_2[value_57 + 288];
        *(uint32 *)&text_2[value_19 + 4088] = *pointer_2;
        *(uint32 *)&text_2[value_19 + 4092] = pointer_2[value_20];
        *(uint32 *)&text_2[value_19 + 4336] = pointer_2[289];
        *(uint32 *)&text_2[value_19 + 4340] = pointer_2[value_20 + 289];
        *(uint32 *)&text_2[value_19 + 4344] = pointer_2[1];
        value_21 = pointer_2[value_20 + 1];
        pointer_15 = (float *)&text_2[256 * value_8 + 240];
        value_22 = value_77;
        value_23 = value_77;
        *(uint32 *)&text_2[value_19 + 4348] = value_21;
        drmp3d_synth_pair((int16 *)pointer_4, value_23, pointer_3);
        value_24 = value_73;
        pointer_5 = pointer_16;
        pointer_16 = (float *)&text_3[value_19 + 496];
        drmp3d_synth_pair((int16 *)&pointer_5[value_73 / 2], value_22, (float *)&text_3[value_19 + 500]);
        pointer_6 = pointer_14;
        drmp3d_synth_pair(pointer_14, value_22, pointer_15);
        drmp3d_synth_pair(&pointer_6[value_24], value_22, pointer_16);
        value_53 = value_16;
        vector_186.m128_i32[0] = -956301312;
        vector_186.m128_i32[1] = -956301312;
        vector_186.m128_i32[2] = -956301312;
        vector_186.m128_i32[3] = -956301312;
        vector_187.m128_i32[0] = 1191181824;
        vector_187.m128_i32[1] = 1191181824;
        vector_187.m128_i32[2] = 1191181824;
        vector_187.m128_i32[3] = 1191181824;
        value_25 = value_16;
        value_26 = 0;
        value_27 = value_72;
        text_4 = text_7;
        value_28 = value_75;
        value_29 = value_71;
        pointer_15 = pointer_12;
        pointer_16 = pointer_13;
        value_60 = value_70;
        value_61 = value_67;
        value_62 = value_69;
        value_63 = value_68;
        value_64 = value_66;
        pointer_7 = (int16 *)value_74;
        do {
            value_51 = value_28;
            pointer_14 = pointer_7;
            value_30 = value_25;
            value_31 = value_65;
            pointer_8 = pointer_15;
            value_32 = value_60;
            pointer_9 = pointer_16;
            value_33 = value_61;
            value_34 = value_62;
            value_35 = value_63;
            *((uint32 *)text_4 - 65) = *(uint32 *)(value_65 + value_25 - 4);
            *((uint32 *)text_4 - 64) = *(uint32 *)(value_31 + 4 * value_27 - 4);
            value_36 = AT(uint32, value_31, value_25);
            value_37 = value_64;
            *((uint32 *)text_4 - 63) = value_36;
            *((uint32 *)text_4 - 62) = *(uint32 *)(value_31 + 4 * value_27);
            *((uint32 *)text_4 - 1) = AT(uint32, value_31, value_28);
            *(uint32 *)text_4 = *(uint32 *)(value_31 + 4 * value_29);
            *((uint32 *)text_4 - 127) = *(uint32 *)(value_31 + value_28 - 4);
            value_38 = *(uint32 *)(value_31 + 4 * value_29 - 4);
            value_39 = value_76;
            value_29 -= 18;
            *((uint32 *)text_4 - 126) = value_38;
            vector_188.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26);
            vector_188.m128_i32[1] = vector_188.m128_i32[0];
            vector_188.m128_i32[2] = vector_188.m128_i32[0];
            vector_188.m128_i32[3] = vector_188.m128_i32[0];
            vector_189 = *(Vec128 *)(text_4 - 4100);
            vector_190.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 4);
            vector_190.m128_i32[1] = vector_190.m128_i32[0];
            vector_190.m128_i32[2] = vector_190.m128_i32[0];
            vector_190.m128_i32[3] = vector_190.m128_i32[0];
            vector_191 = *(Vec128 *)(text_4 - 260);
            vector_192 = *(Vec128 *)(text_4 - 3844);
            vector_193.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 12);
            vector_193.m128_i32[1] = vector_193.m128_i32[0];
            vector_193.m128_i32[2] = vector_193.m128_i32[0];
            vector_193.m128_i32[3] = vector_193.m128_i32[0];
            vector_194 = *(Vec128 *)(text_4 - 3588);
            vector_195 = v_mulps(vector_191, vector_190);
            vector_196 = v_mulps(vector_188, vector_189);
            vector_197 = v_mulps(vector_191, vector_188);
            vector_198 = v_mulps(vector_189, vector_190);
            vector_189.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 8);
            vector_189.m128_i32[1] = vector_189.m128_i32[0];
            vector_189.m128_i32[2] = vector_189.m128_i32[0];
            vector_189.m128_i32[3] = vector_189.m128_i32[0];
            vector_199 = v_addps(vector_195, vector_196);
            vector_200 = *(Vec128 *)(text_4 - 516);
            vector_201 = v_subps(vector_197, vector_198);
            vector_202 = v_mulps(vector_193, vector_192);
            vector_203 = v_mulps(vector_189, vector_192);
            vector_204 = v_mulps(vector_193, vector_200);
            vector_205 = v_mulps(vector_200, vector_189);
            vector_200.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 16);
            vector_200.m128_i32[1] = vector_200.m128_i32[0];
            vector_200.m128_i32[2] = vector_200.m128_i32[0];
            vector_200.m128_i32[3] = vector_200.m128_i32[0];
            vector_206 = *(Vec128 *)(text_4 - 772);
            vector_207 = v_addps(vector_203, vector_204);
            vector_204.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 20);
            vector_204.m128_i32[1] = vector_204.m128_i32[0];
            vector_204.m128_i32[2] = vector_204.m128_i32[0];
            vector_204.m128_i32[3] = vector_204.m128_i32[0];
            vector_208 = v_addps(vector_201, v_subps(vector_202, vector_205));
            vector_209 = v_mulps(vector_200, vector_194);
            vector_210 = v_mulps(vector_206, vector_200);
            vector_211 = v_mulps(vector_206, vector_204);
            vector_212 = v_mulps(vector_194, vector_204);
            vector_204.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 24);
            vector_204.m128_i32[1] = vector_204.m128_i32[0];
            vector_204.m128_i32[2] = vector_204.m128_i32[0];
            vector_204.m128_i32[3] = vector_204.m128_i32[0];
            vector_206.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 28);
            vector_206.m128_i32[1] = vector_206.m128_i32[0];
            vector_206.m128_i32[2] = vector_206.m128_i32[0];
            vector_206.m128_i32[3] = vector_206.m128_i32[0];
            vector_213 = v_addps(vector_211, vector_209);
            vector_214 = v_subps(vector_210, vector_212);
            vector_215 = *(Vec128 *)(text_4 - 1028);
            vector_216 = *(Vec128 *)(text_4 - 3332);
            vector_217 = v_addps(v_addps(vector_199, vector_207), vector_213);
            vector_218 = v_addps(vector_208, vector_214);
            vector_213.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 40);
            vector_213.m128_i32[1] = vector_213.m128_i32[0];
            vector_213.m128_i32[2] = vector_213.m128_i32[0];
            vector_213.m128_i32[3] = vector_213.m128_i32[0];
            vector_219 = *(Vec128 *)(text_4 - 2820);
            vector_220 = v_mulps(vector_204, vector_216);
            vector_221 = v_mulps(vector_215, vector_206);
            vector_222 = v_mulps(vector_206, vector_216);
            vector_223 = v_mulps(vector_215, vector_204);
            vector_206.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 32);
            vector_206.m128_i32[1] = vector_206.m128_i32[0];
            vector_206.m128_i32[2] = vector_206.m128_i32[0];
            vector_206.m128_i32[3] = vector_206.m128_i32[0];
            vector_224 = *(Vec128 *)(text_4 - 1284);
            vector_225 = v_addps(vector_221, vector_220);
            vector_226 = v_subps(vector_222, vector_223);
            vector_223.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 36);
            vector_223.m128_i32[1] = vector_223.m128_i32[0];
            vector_223.m128_i32[2] = vector_223.m128_i32[0];
            vector_223.m128_i32[3] = vector_223.m128_i32[0];
            vector_227 = *(Vec128 *)(text_4 - 3076);
            vector_228 = v_addps(vector_218, vector_226);
            vector_226.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 52);
            vector_226.m128_i32[1] = vector_226.m128_i32[0];
            vector_226.m128_i32[2] = vector_226.m128_i32[0];
            vector_226.m128_i32[3] = vector_226.m128_i32[0];
            vector_229 = v_mulps(vector_224, vector_206);
            vector_230 = v_mulps(vector_224, vector_223);
            vector_231 = v_mulps(vector_227, vector_223);
            vector_232 = v_mulps(vector_206, vector_227);
            vector_233 = *(Vec128 *)(text_4 - 1540);
            vector_234 = v_mulps(vector_213, vector_219);
            vector_235 = v_subps(vector_229, vector_231);
            vector_231.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 44);
            vector_231.m128_i32[1] = vector_231.m128_i32[0];
            vector_231.m128_i32[2] = vector_231.m128_i32[0];
            vector_231.m128_i32[3] = vector_231.m128_i32[0];
            vector_236 = v_addps(v_addps(vector_225, vector_217), v_addps(vector_232, vector_230));
            vector_237 = *(Vec128 *)(text_4 - 1796);
            vector_238 = v_mulps(vector_219, vector_231);
            vector_239 = v_mulps(vector_233, vector_231);
            vector_240 = *(Vec128 *)(text_4 - 2564);
            vector_241 = v_subps(vector_238, v_mulps(vector_233, vector_213));
            vector_238.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 48);
            vector_238.m128_i32[1] = vector_238.m128_i32[0];
            vector_238.m128_i32[2] = vector_238.m128_i32[0];
            vector_238.m128_i32[3] = vector_238.m128_i32[0];
            vector_242 = v_addps(v_addps(vector_239, vector_234), vector_236);
            vector_243 = v_addps(v_addps(vector_228, vector_235), vector_241);
            vector_239.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 56);
            vector_239.m128_i32[1] = vector_239.m128_i32[0];
            vector_239.m128_i32[2] = vector_239.m128_i32[0];
            vector_239.m128_i32[3] = vector_239.m128_i32[0];
            vector_241.m128_i32[0] = *(uint32 *)((char *)&mp3_data_3482b00 + value_26 + 60);
            vector_241.m128_i32[1] = vector_241.m128_i32[0];
            vector_241.m128_i32[2] = vector_241.m128_i32[0];
            vector_241.m128_i32[3] = vector_241.m128_i32[0];
            value_40 = value_27;
            value_41 = value_30;
            pointer_10 = pointer_14;
            value_26 += 64;
            vector_244 = v_addps(v_mulps(vector_237, vector_226), v_mulps(vector_238, vector_240));
            vector_245 = v_mulps(vector_240, vector_226);
            vector_246 = *(Vec128 *)(text_4 - 2052);
            vector_247 = *(Vec128 *)(text_4 - 2308);
            text_4 -= 16;
            vector_248 = v_packssdw(
                (Vec128)v_cvtps2dq(v_maxps(v_minps(v_addps(v_addps(vector_243, v_subps(v_mulps(vector_237, vector_238), vector_245)),
                                                           v_subps(v_mulps(vector_247, vector_241), v_mulps(vector_239, vector_246))),
                                                   vector_187),
                                           vector_186)),
                (Vec128)v_cvtps2dq(v_maxps(v_minps(v_addps(v_addps(vector_242, vector_244),
                                                           v_addps(v_mulps(vector_239, vector_247), v_mulps(vector_246, vector_241))),
                                                   vector_187),
                                           vector_186)));
            *(uint16 *)((char *)pointer_8 + value_39) = vector_248.m128i_i16[1];
            AT(uint16, value_39, value_32) = vector_248.m128i_i16[5];
            *(uint16 *)((char *)pointer_9 + value_39) = vector_248.m128i_i16[0];
            AT(uint16, value_39, value_33) = vector_248.m128i_i16[4];
            AT(uint16, value_39, value_34) = vector_248.m128i_i16[3];
            AT(uint16, value_39, value_37) = vector_248.m128i_i16[7];
            AT(uint16, value_39, value_35) = vector_248.m128i_i16[2];
            *(int16 *)((char *)pointer_10 + value_39) = vector_248.m128i_i16[6];
            pointer_7 = &pointer_14[value_52 / 0xFFFFFFFFFFFFFFFELL];
            value_64 = value_37 - value_52;
            value_63 = value_52 + value_35;
            value_42 = value_41;
            value_27 = value_40 + 18;
            value_25 = value_42 + 72;
            value_62 = value_52 + value_34;
            value_61 = value_33 - value_52;
            value_60 = value_32 - value_52;
            pointer_16 = (float *)((char *)pointer_9 + value_52);
            pointer_15 = (float *)((char *)pointer_8 + value_52);
            value_28 = value_51 - 72;
        } while (value_26 != 960);
        value_74 += value_58;
        value_8 = value_54 + 2;
        pointer_13 = (float *)((char *)pointer_13 + value_58);
        value_75 += 8;
        text_7 += 512;
        text_2 = text_6;
        value_17 = value_76;
        arg_1 = value_65;
        value_11 = value_58 + value_66;
        value_9 = value_58 + value_68;
        value_12 = value_58 + value_69;
        value_10 = value_58 + value_67;
        value_13 = value_58 + value_70;
        value_14 = value_71 + 2;
        pointer_1 = &pointer_12[(uint64)value_58 / 4];
        value_16 = value_53 + 8;
        value_15 = value_72 + 2;
    } while (value_54 + 2 < value_55);
    text_5 = &text_6[4 * ((uint32)value_59 << 6)];
    if ((uint32)value_77 != 1)
        return (uint64)memcpy(dest, text_5, 0xF00u);
    pointer_11 = dest;
    if (text_5 < (char *)dest + 3836 && dest < &text_6[256 * value_55 + 3836]) {
        value_43 = 0;
    } else {
        for (i = 7; i != 479; i += 8) {
            value_44 = *(uint32 *)&text_5[8 * i - 48];
            value_45 = *(uint32 *)&text_5[8 * i - 40];
            value_46 = *(uint32 *)&text_5[8 * i - 32];
            value_47 = *(uint32 *)&text_5[8 * i - 24];
            value_48 = *(uint32 *)&text_5[8 * i - 16];
            value_49 = *(uint32 *)&text_5[8 * i - 8];
            value_50 = *(uint32 *)&text_5[8 * i];
            pointer_11[2 * i - 14] = *(uint32 *)&text_5[8 * i - 56];
            pointer_11[2 * i - 12] = value_44;
            pointer_11[2 * i - 10] = value_45;
            pointer_11[2 * i - 8] = value_46;
            pointer_11[2 * i - 6] = value_47;
            pointer_11[2 * i - 4] = value_48;
            pointer_11[2 * i - 2] = value_49;
            pointer_11[2 * i] = value_50;
        }
        value_43 = 944;
    }
    result = value_43 - 2;
    do {
        pointer_11[result + 2] = *(uint32 *)&text_5[4 * result + 8];
        result += 2LL;
    } while (result < 0x3BE);
    return result;
}

// Performs the 36 point inverse transform of Layer III.
int64 drmp3_L3_imdct36(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_2, result;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28;
    float amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39,
        amount_40, amount_41, amount_42;
    float amount_43, amount_44, amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53,
        amount_54, amount_55, amount_56;
    float amount_57, amount_58, amount_59, amount_60, amount_61, amount_62, amount_63, amount_64, amount_65, amount_66, amount_67,
        amount_68, amount_69, amount_70;
    float amount_71, amount_72, amount_73, amount_74, amount_75, amount_76, amount_77, amount_78, amount_79, amount_80, amount_81;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;

    value_1 = arg_4;
    value_2 = 0;
    result = 36 * value_1;
    do {
        amount_1 = *(float *)(arg_1 + 2 * value_2 + 4);
        amount_2 = *(float *)(arg_1 + 2 * value_2 + 8);
        amount_3 = *(float *)(arg_1 + 2 * value_2 + 40);
        amount_4 = *(float *)(arg_1 + 2 * value_2 + 56);
        amount_5 = *(float *)(arg_1 + 2 * value_2 + 60);
        amount_6 = amount_1 - amount_2;
        amount_7 = amount_1 + amount_2;
        amount_8 = *(float *)(arg_1 + 2 * value_2 + 16);
        amount_9 = *(float *)(arg_1 + 2 * value_2 + 12);
        amount_10 = amount_8 - amount_9;
        amount_11 = amount_8 + amount_9;
        amount_12 = *(float *)(arg_1 + 2 * value_2 + 20);
        amount_81 = amount_10;
        amount_13 = *(float *)(arg_1 + 2 * value_2 + 24);
        amount_14 = amount_12 - amount_13;
        amount_15 = amount_12 + amount_13;
        amount_16 = *(float *)(arg_1 + 2 * value_2 + 28);
        amount_77 = amount_15;
        amount_17 = *(float *)(arg_1 + 2 * value_2 + 32);
        amount_79 = amount_14;
        amount_78 = amount_17 - amount_16;
        amount_18 = amount_17 + amount_16;
        amount_19 = *(float *)(arg_1 + 2 * value_2 + 36);
        vector_1 = (Vec128)LOW32(amount_19);
        vector_1.m128_f32[0] = amount_19 - amount_3;
        amount_20 = amount_19 + amount_3;
        amount_21 = *(float *)(arg_1 + 2 * value_2 + 48);
        amount_22 = *(float *)(arg_1 + 2 * value_2 + 44);
        amount_23 = amount_21 - amount_22;
        amount_24 = amount_21 + amount_22;
        amount_25 = *(float *)(arg_1 + 2 * value_2 + 52);
        amount_80 = amount_23;
        amount_26 = amount_25 - amount_4;
        amount_27 = amount_25 + amount_4;
        amount_28 = *(float *)(arg_1 + 2 * value_2 + 64);
        wide_1 = LOW32(amount_28);
        *(float *)&wide_1 = amount_28 - amount_5;
        amount_29 = amount_5 + amount_28;
        amount_30 = *(float *)(arg_1 + 2 * value_2);
        amount_31 = AS_FLOAT(LOW32(amount_29) ^ 0x80000000) - amount_11;
        amount_32 = (float)-(float)(amount_24 * 0.5) - amount_30;
        amount_33 = amount_24 - amount_30;
        amount_34 = amount_29 - amount_18;
        amount_35 = AS_FLOAT(LOW32(amount_18) ^ 0x80000000) - amount_11;
        amount_36 = (float)(amount_11 - amount_29) - amount_18;
        amount_37 = amount_33 - (float)(amount_36 * 0.5);
        amount_38 = amount_33 + amount_36;
        amount_39 = amount_31 * 0.76604444;
        amount_40 = amount_32 + (float)(amount_35 * 0.93969262);
        amount_41 = amount_39 + (float)(amount_32 - (float)(amount_35 * 0.93969262));
        amount_42 = amount_34 * 0.17364818;
        amount_43 = (float)(amount_32 - amount_39) + amount_42;
        amount_44 = amount_40 - amount_42;
        amount_45 = amount_20 + amount_7;
        amount_46 = amount_20 - amount_27;
        amount_47 = amount_7 - amount_20;
        amount_48 = amount_27 + amount_7;
        amount_49 = amount_47 - amount_27;
        amount_50 = 0.98480773 * amount_45;
        amount_51 = amount_46 * 0.34202015;
        amount_52 = (float)(amount_51 - (float)(0.86602539 * amount_77)) - amount_50;
        amount_53 = 0.64278764 * amount_48;
        amount_54 = (float)(amount_50 - (float)(0.86602539 * amount_77)) - amount_53;
        amount_55 = (float)((float)(0.86602539 * amount_77) + amount_51) - amount_53;
        amount_56 = amount_49 * 0.86602539;
        vector_2.m128_f32[0] = amount_44 - amount_52;
        amount_57 = amount_52 + amount_44;
        amount_58 = amount_56 + amount_37;
        amount_59 = amount_37 - amount_56;
        vector_3 = vector_1;
        vector_3.m128_f32[0] = (float)(vector_1.m128_f32[0] - amount_6) * 0.17364818;
        vector_2.m128_f32[1] = amount_58;
        vector_2.m128_f32[2] = amount_41 - amount_55;
        amount_60 = amount_43 + amount_54;
        amount_61 = amount_43 - amount_54;
        vector_4.m128_f32[0] = amount_38;
        vector_4.m128_f32[1] = amount_61;
        vector_2.m128_f32[3] = amount_60;
        vector_4.m128_f32[2] = amount_41 + amount_55;
        amount_62 = *(float *)(arg_1 + 2 * value_2 + 68);
        vector_4.m128_f32[3] = amount_59;
        vector_5 = (Vec128)0x3F000000u;
        vector_5.m128_f32[0] = (float)(amount_79 * 0.5) + amount_62;
        amount_63 = amount_62 - amount_79;
        amount_64 = (float)(amount_26 + vector_1.m128_f32[0]) * 0.93969262;
        amount_65 = (float)(amount_26 + amount_6) * 0.76604444;
        vector_1.m128_f32[0] = vector_1.m128_f32[0] + (float)(amount_6 - amount_26);
        amount_66 = (float)(amount_62 - amount_79) - (float)(vector_1.m128_f32[0] * 0.5);
        amount_67 = vector_1.m128_f32[0] + amount_63;
        vector_6 = vector_1;
        vector_6.m128_f32[0] = amount_67;
        amount_68 = (float)(amount_78 - amount_81) * 0.34202015;
        vector_1.m128_f32[0] = (float)(vector_5.m128_f32[0] - amount_64) + amount_65;
        amount_69 = vector_3.m128_f32[0] + (float)(vector_5.m128_f32[0] - amount_65);
        vector_7 = vector_3;
        vector_5.m128_f32[0] = (float)(vector_5.m128_f32[0] + amount_64) - vector_3.m128_f32[0];
        vector_3.m128_f32[0] = (float)(amount_78 + *(float *)&wide_1) * 0.98480773;
        amount_70 = *(float *)&wide_1 - amount_78;
        wide_2 = wide_1;
        *(float *)&wide_1 = (float)(amount_81 + *(float *)&wide_1) * 0.64278764;
        *(float *)&wide_2 = amount_70 - amount_81;
        amount_71 = (float)(amount_68 - (float)(0.86602539 * amount_80)) - vector_3.m128_f32[0];
        amount_72 = amount_68 + (float)(0.86602539 * amount_80);
        wide_3 = wide_2;
        *(float *)&wide_3 = (float)(amount_70 - amount_81) * 0.86602539;
        LOW32(wide_4) = 0x80000000;
        DWORD1(wide_4) = 0x80000000;
        DWORD2(wide_4) = 0x80000000;
        HIGH32(wide_4) = 0x80000000;
        vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] - (float)(0.86602539 * amount_80)) - *(float *)&wide_1;
        amount_73 = amount_72 - *(float *)&wide_1;
        vector_8 = vector_5;
        vector_8.m128_f32[0] = vector_5.m128_f32[0] - amount_71;
        amount_74 = amount_71 + vector_5.m128_f32[0];
        *(float *)&wide_1 = vector_3.m128_f32[0] + amount_69;
        vector_7.m128_f32[0] = amount_69 - vector_3.m128_f32[0];
        vector_3.m128_f32[0] = vector_1.m128_f32[0] - amount_73;
        amount_75 = vector_1.m128_f32[0] + amount_73;
        wide_5 = wide_3;
        *(float *)&wide_5 = *(float *)&wide_3 + amount_66;
        vector_5.m128_u64[0] = v_unpcklps(vector_8, (Vec128)(wide_5 ^ wide_4)).m128_u64[0];
        vector_9 = AT(Vec128, arg_3, 36);
        vector_5.m128_i32[2] = vector_3.m128_i32[0];
        vector_5.m128_i32[3] = wide_1 ^ 0x80000000;
        vector_6.m128_u64[0] = v_unpcklps(vector_6, (Vec128)(wide_4 ^ *(uint128 *)&vector_7)).m128_u64[0];
        vector_10 = *(Vec128 *)arg_3;
        vector_6.m128_f32[2] = amount_75;
        vector_6.m128_f32[3] = -(float)(amount_66 - *(float *)&wide_3);
        vector_11 = AT(Vec128, arg_2, value_2);
        vector_12 = v_addps(v_mulps((Vec128)mp3_block_ab5db0, vector_5), v_mulps(vector_2, (Vec128)mp3_block_ab8250));
        AT(Vec128, arg_2, value_2) = v_subps(v_mulps(vector_2, (Vec128)mp3_block_ab5db0), v_mulps((Vec128)mp3_block_ab8250, vector_5));
        *(Vec128 *)(arg_1 + 2 * value_2) = v_subps(v_mulps(vector_11, vector_10), v_mulps(vector_9, vector_12));
        vector_13 = v_addps(v_mulps(vector_9, vector_11), v_mulps(vector_10, vector_12));
        *(Vec128 *)(arg_1 + 2 * value_2 + 56) = v_shufps(vector_13, vector_13, 27);
        vector_14 = *(Vec128 *)(arg_2 + value_2 + 16);
        vector_15 = AT(Vec128, arg_3, 16);
        vector_16 = AT(Vec128, arg_3, 52);
        vector_17 = v_addps(v_mulps((Vec128)mp3_block_ab76c0, vector_6), v_mulps((Vec128)mp3_block_ab70f0, vector_4));
        *(Vec128 *)(arg_2 + value_2 + 16) =
            v_subps(v_mulps((Vec128)mp3_block_ab76c0, vector_4), v_mulps((Vec128)mp3_block_ab70f0, vector_6));
        *(Vec128 *)(arg_1 + 2 * value_2 + 16) = v_subps(v_mulps(vector_14, vector_15), v_mulps(vector_16, vector_17));
        vector_18 = v_addps(v_mulps(vector_16, vector_14), v_mulps(vector_15, vector_17));
        *(Vec128 *)(arg_1 + 2 * value_2 + 40) = v_shufps(vector_18, vector_18, 27);
        vector_18.m128_f32[0] = (float)(amount_57 * 0.043619379) + (float)(amount_74 * 0.99904823);
        vector_6.m128_f32[0] = (float)(0.99904823 * amount_57) + (float)(amount_74 * -0.043619379);
        amount_76 = *(float *)(arg_2 + value_2 + 32);
        *(uint32 *)(arg_2 + value_2 + 32) = vector_6.m128_i32[0];
        *(float *)(arg_1 + 2 * value_2 + 32) =
            (float)(amount_76 * AT(float, arg_3, 32)) - (float)(vector_18.m128_f32[0] * AT(float, arg_3, 68));
        *(float *)(arg_1 + 2 * value_2 + 36) =
            (float)(amount_76 * AT(float, arg_3, 68)) + (float)(vector_18.m128_f32[0] * AT(float, arg_3, 32));
        value_2 += 36;
    } while ((uint32)result != (uint32)value_2);
    return result;
}

// Computes two output samples of the synthesis filter.
int16 drmp3d_synth_pair(int16 *pointer_1, int arg_1, float *pointer_2) {
    int value_1;
    int16 value_2;
    float amount_1, amount_2;

    LOW16(value_1) = 0x7FFF;
    value_2 = 0x7FFF;
    amount_1 = (float)(pointer_2[448] * 75038.0) +
               (float)((float)((float)(pointer_2[512] - pointer_2[384]) * 37489.0) +
                       (float)((float)((float)(pointer_2[320] + pointer_2[576]) * 6574.0) +
                               (float)((float)((float)(pointer_2[640] - pointer_2[256]) * 5153.0) +
                                       (float)((float)((float)(pointer_2[192] + pointer_2[704]) * 2037.0) +
                                               (float)((float)((float)(pointer_2[768] - pointer_2[128]) * 459.0) +
                                                       (float)((float)((float)(pointer_2[64] + pointer_2[832]) * 213.0) +
                                                               (float)((float)(pointer_2[896] - *pointer_2) * 29.0)))))));
    if (amount_1 < 32766.5) {
        value_2 = 0x8000;
        if (amount_1 > -32767.5)
            value_2 = (int)(float)(amount_1 + 0.5) + ((int16)(int)(float)(amount_1 + 0.5) >> 15);
    }
    *pointer_1 = value_2;
    amount_2 = (float)(pointer_2[2] * -5.0) +
               (float)((float)(pointer_2[130] * 146.0) +
                       (float)((float)(pointer_2[258] * -45.0) +
                               (float)((float)(pointer_2[386] * -9975.0) +
                                       (float)((float)(pointer_2[514] * 64019.0) +
                                               (float)((float)(pointer_2[642] * 9727.0) +
                                                       (float)((float)(pointer_2[770] * 1567.0) + (float)(pointer_2[898] * 104.0)))))));
    if (amount_2 < 32766.5) {
        LOW16(value_1) = 0x8000;
        if (amount_2 > -32767.5)
            value_1 = (int)(float)(amount_2 + 0.5) + ((int16)(int)(float)(amount_2 + 0.5) >> 15);
    }
    pointer_1[16 * arg_1] = value_1;
    return value_1;
}

// ============================================================================
//  MAD Frames
// ============================================================================

// Clears an MPEG audio frame structure.
void *mad_frame_init(int64 arg_1) {
    AT(uint64, arg_1, 32) = 0;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    AT(uint128, arg_1, 40) = mp3_data_3498970;
    AT(uint64, arg_1, 9280) = 0;
    return memset((void *)(arg_1 + 56), 0, 0x2404u);
}

// Frees the frame's overlap buffer.
void mad_frame_finish(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 9280);
    if (value_1) {
        free_thunk(value_1);
        AT(uint64, arg_1, 9280) = 0;
    }
}

// Finds the next sync word and reads the frame header.
int64 mad_header_decode(int64 arg_1, int64 arg_2) {
    int128 wide_1; // rcx OVERLAPPED
    uint8 *mad_bit_nextbyte_2;
    int64 value_1;
    uint64 value_2;
    int value_3;
    uint64 *pointer_1;
    int128 *pointer_2;
    uint64 value_4;
    uint64 value_5;
    int value_6;
    uint32 value_7;
    int value_8;
    int64 value_9;
    int value_10;
    int value_11;
    uint64 value_12;
    uint32 value_13;
    int64 value_14;
    uint64 value_15;
    int128 wide_2;
    int128 wide_3;
    int128 wide_4;
    int128 wide_5;
    int128 wide_6;
    int128 wide_7;
    int128 wide_8;
    int128 wide_9;
    int128 wide_10;
    int128 wide_11;
    int mad_bit_nextbyte_3;
    int64 value_16;
    uint64 value_17;
    uint8 *pointer_3;
    int64 result;
    Vec256 vector_1;
    Vec256 vector_2;
    uint128 buffer_1[4];
    uint128 buffer_2[4];
    int64 value_18;
    int64 value_19;
    int128 wide_12;
    int value_20;
    BOOL value_21;

    *((uint64 *)&wide_1 + 1) = arg_2;
    mad_bit_nextbyte_2 = *(uint8 **)(arg_2 + 48);
    if (!mad_bit_nextbyte_2) {
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 112LL) = 2;
        goto LABEL_71;
    }
    value_1 = *(uint64 *)(*((uint64 *)&wide_1 + 1) + 8LL);
    value_2 = *(uint64 *)(*((uint64 *)&wide_1 + 1) + 16LL);
    value_3 = *(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL);
    if (value_2) {
        if (!value_3)
            mad_bit_nextbyte_2 = *(uint8 **)(*((uint64 *)&wide_1 + 1) + 40LL);
        if (value_2 > value_1 - (int64)mad_bit_nextbyte_2) {
            *(uint64 *)(*((uint64 *)&wide_1 + 1) + 16LL) = value_2 - (value_1 - (uint64)mad_bit_nextbyte_2);
        LABEL_7:
            *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = value_1;
        LABEL_68:
            *(uint32 *)(*((uint64 *)&wide_1 + 1) + 112LL) = 1;
            goto LABEL_71;
        }
        mad_bit_nextbyte_2 += value_2;
        LOW8(value_2) = 0;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 16LL) = 0;
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL) = 1;
    } else {
        value_2 = value_3 == 0;
    }
    pointer_1 = (uint64 *)(arg_1 + 40);
    pointer_2 = (int128 *)(*((uint64 *)&wide_1 + 1) + 56LL);
    value_18 = value_1;
    value_19 = arg_1 + 40;
    while (1) {
        if ((value_2 & 1) != 0) {
            mad_bit_init(pointer_2, mad_bit_nextbyte_2);
            if ((uint32)mad_stream_sync(*((int64 *)&wide_1 + 1)) == -1) {
                if (value_1 - *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) < 8)
                    goto LABEL_68;
                value_1 -= 8;
                goto LABEL_7;
            }
            mad_bit_nextbyte_2 = (uint8 *)mad_bit_nextbyte(pointer_2);
        } else {
            if (value_1 - (int64)mad_bit_nextbyte_2 <= 7)
                goto LABEL_67;
            if (*mad_bit_nextbyte_2 != 0xFF || mad_bit_nextbyte_2[1] <= 0xDFu) {
                *(uint64 *)(*((uint64 *)&wide_1 + 1) + 40LL) = mad_bit_nextbyte_2;
                *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = mad_bit_nextbyte_2 + 1;
                goto LABEL_70;
            }
        }
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 112LL) = 0;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 40LL) = mad_bit_nextbyte_2;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = mad_bit_nextbyte_2 + 1;
        mad_bit_init(pointer_2, mad_bit_nextbyte_2);
        if ((uint32)decode_header(arg_1, *((int64 *)&wide_1 + 1)) == -1)
            goto LABEL_71;
        if (*(uint32 *)arg_1 == 1) {
            value_4 = 384;
        } else if (*(uint32 *)arg_1 == 3) {
            value_4 = 576;
            if ((AT(uint32, arg_1, 32) & 0x1000) == 0)
                value_4 = 1152;
        } else {
            value_4 = 1152;
        }
        mad_timer_add(pointer_1, 0, value_4, AT(uint32, arg_1, 24));
        value_5 = AT(uint64, arg_1, 16);
        if (value_5) {
            value_6 = *(uint32 *)arg_1;
            value_7 = AT(uint32, arg_1, 32);
            value_8 = (value_7 >> 7) & 1;
            if (*(uint32 *)arg_1 == 3)
                goto LABEL_57;
            goto LABEL_29;
        }
        value_5 = *(uint64 *)(*((uint64 *)&wide_1 + 1) + 32LL);
        if (!value_5) {
            value_11 = *(uint32 *)arg_1;
            goto LABEL_38;
        }
        value_6 = *(uint32 *)arg_1;
        if (!*(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL))
            break;
        if (value_5 >= 0x9C401) {
            value_11 = 3;
            if (value_6 == 3)
                goto LABEL_38;
        }
    LABEL_56:
        AT(uint64, arg_1, 16) = value_5;
        value_7 = AT(uint32, arg_1, 32) | 0x400;
        AT(uint32, arg_1, 32) = value_7;
        value_8 = (value_7 >> 7) & 1;
        if (value_6 == 3) {
        LABEL_57:
            value_9 = 72;
            if ((value_7 & 0x1000) == 0)
                value_9 = 144;
            goto LABEL_59;
        }
    LABEL_29:
        value_9 = 144;
        if (value_6 == 1) {
            value_10 = 4 * (12 * value_5 / AT(uint32, arg_1, 24) + value_8);
            goto LABEL_60;
        }
    LABEL_59:
        value_10 = value_9 * value_5 / AT(uint32, arg_1, 24) + value_8;
    LABEL_60:
        mad_bit_nextbyte_2 = *(uint8 **)(*((uint64 *)&wide_1 + 1) + 40LL);
        if (value_1 - (int64)mad_bit_nextbyte_2 < (uint32)(value_10 + 8)) {
        LABEL_67:
            *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = mad_bit_nextbyte_2;
            goto LABEL_68;
        }
        pointer_3 = &mad_bit_nextbyte_2[value_10];
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = pointer_3;
        if (*(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL))
            goto LABEL_66;
        if (value_1 - (int64)pointer_3 < 2 || *pointer_3 == 0xFF && pointer_3[1] > 0xDFu) {
            *(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL) = 1;
        LABEL_66:
            result = 0;
            AT(uint32, arg_1, 32) = value_7 | 8;
            return result;
        }
        ++mad_bit_nextbyte_2;
        LOW8(value_2) = 1;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 48LL) = mad_bit_nextbyte_2;
    }
    value_11 = *(uint32 *)arg_1;
LABEL_38:
    value_12 = 72;
    wide_12 = *pointer_2;
    value_13 = AT(uint32, arg_1, 32);
    if ((value_13 & 0x1000) == 0)
        value_12 = 144;
    if (value_11 != 3)
        value_12 = 144;
    if ((uint32)mad_stream_sync(*((int64 *)&wide_1 + 1))) {
        *pointer_2 = wide_12;
        *(uint32 *)(*((uint64 *)&wide_1 + 1) + 112LL) = 257;
        goto LABEL_71;
    }
    value_20 = 4 * ((value_13 >> 7) & 1);
    value_21 = (value_13 & 0x80) == 0;
    while (2) {
        wide_2 = **((uint128 **)&wide_1 + 1);
        wide_3 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 16LL);
        wide_4 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 32LL);
        wide_5 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 48LL);
        wide_6 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 80LL);
        wide_8 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 104LL);
        wide_7 = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 88LL);
        buffer_1[0] = *(uint128 *)(*((uint64 *)&wide_1 + 1) + 64LL);
        buffer_1[1] = wide_6;
        *(uint128 *)vector_1.m256_f32 = wide_2;
        *(uint128 *)&vector_1.m256_f32[4] = wide_3;
        *(uint128 *)vector_2.m256_f32 = wide_4;
        *(uint128 *)&vector_2.m256_f32[4] = wide_5;
        *(uint128 *)((char *)&buffer_1[1] + 8) = wide_7;
        *(uint128 *)((char *)&buffer_1[2] + 8) = wide_8;
        wide_9 = AT(uint128, arg_1, 16);
        wide_11 = AT(uint128, arg_1, 40);
        wide_10 = AT(uint128, arg_1, 24);
        buffer_2[0] = *(uint128 *)arg_1;
        buffer_2[1] = wide_9;
        *(uint128 *)((char *)&buffer_2[1] + 8) = wide_10;
        *(uint128 *)((char *)&buffer_2[2] + 8) = wide_11;
        if ((uint32)decode_header(buffer_2, &vector_1) || LOW32(buffer_2[0]) != *(uint32 *)arg_1 ||
            DWORD2(buffer_2[1]) != AT(uint32, arg_1, 24))
            goto LABEL_45;
        mad_bit_nextbyte_3 = mad_bit_nextbyte(pointer_2) - *(uint32 *)(*((uint64 *)&wide_1 + 1) + 40LL);
        value_16 = AT(uint32, arg_1, 24);
        if (*(uint32 *)arg_1 == 1) {
            value_14 = value_16 * (uint32)(mad_bit_nextbyte_3 - value_20 + 4);
            wide_1 = 0u;
            value_15 = (uint64)((*(int128 *)((char *)&wide_1 - 8) * (uint128)0LL) >> 64) >> 15;
            if (value_15 >= 8)
                break;
            goto LABEL_45;
        }
        value_17 = (value_16 * (uint64)(uint32)(value_21 + mad_bit_nextbyte_3) / value_12) >> 3;
        wide_1 = 0u;
        value_15 = (uint64)((*(int128 *)((char *)&wide_1 - 8) * (uint128)0LL) >> 64) >> 4;
        if (value_15 < 8) {
        LABEL_45:
            mad_bit_skip(pointer_2, 8u);
            if ((uint32)mad_stream_sync(*((int64 *)&wide_1 + 1))) {
                *pointer_2 = wide_12;
                goto LABEL_70;
            }
            continue;
        }
        break;
    }
    *pointer_2 = wide_12;
    value_6 = *(uint32 *)arg_1;
    if (value_15 < 0x281 || value_6 != 3) {
        value_5 = 1000 * value_15;
        value_1 = value_18;
        pointer_1 = (uint64 *)value_19;
        *(uint64 *)(*((uint64 *)&wide_1 + 1) + 32LL) = value_5;
        goto LABEL_56;
    }
LABEL_70:
    *(uint32 *)(*((uint64 *)&wide_1 + 1) + 112LL) = 257;
LABEL_71:
    *(uint32 *)(*((uint64 *)&wide_1 + 1) + 24LL) = 0;
    return 0xFFFFFFFFLL;
}

// Parses the fields of an MPEG audio header.
int64 decode_header(int64 arg_1, int64 arg_2) {
    int64 result, value_2;
    uint64 mad_bit_read_2;
    int value_1, mad_bit_read_3, mad_bit_read_5, value_4;
    uint32 mad_bit_read_4, value_3;
    uint8 buffer_1[48];

    AT(uint64, arg_1, 32) = 0;
    mad_bit_init(buffer_1, AT(uint64, arg_2, 8));
    if ((uint32)mad_bit_length(arg_2 + 56, buffer_1) <= 0x1F)
        goto LABEL_2;
    mad_bit_skip(arg_2 + 56, 0xBu);
    if (!mad_bit_read((uint8 **)(arg_2 + 56), 1u))
        AT(uint8, arg_1, 33) |= 0x40u;
    mad_bit_read_2 = mad_bit_read((uint8 **)(arg_2 + 56), 1u);
    value_1 = AT(uint32, arg_1, 32);
    if (mad_bit_read_2) {
        if ((value_1 & 0x4000) != 0) {
            AT(uint32, arg_2, 112) = 257;
            return 0xFFFFFFFFLL;
        }
    } else {
        AT(uint32, arg_1, 32) = value_1 | 0x1000;
    }
    mad_bit_read_3 = mad_bit_read((uint8 **)(arg_2 + 56), 2u);
    *(uint32 *)arg_1 = 4 - mad_bit_read_3;
    if (mad_bit_read_3) {
        if (!mad_bit_read((uint8 **)(arg_2 + 56), 1u)) {
            AT(uint8, arg_1, 32) |= 0x10u;
            AT(uint16, arg_1, 28) = mad_bit_crc(*(uint8 **)(arg_2 + 56), AT(uint64, arg_2, 64), 0x10u, 0xFFFFu);
        }
        mad_bit_read_4 = mad_bit_read((uint8 **)(arg_2 + 56), 4u);
        if (mad_bit_read_4 == 15) {
            AT(uint32, arg_2, 112) = 259;
            return 0xFFFFFFFFLL;
        } else {
            value_2 = (uint32)((*(uint32 *)arg_1 >> 1) + 3);
            if ((AT(uint32, arg_1, 32) & 0x1000) == 0)
                value_2 = (uint32)(*(uint32 *)arg_1 - 1);
            AT(uint64, arg_1, 16) = mp3_data_34862c0[15 * value_2 + mad_bit_read_4];
            mad_bit_read_5 = mad_bit_read((uint8 **)(arg_2 + 56), 2u);
            if (mad_bit_read_5 == 3) {
                AT(uint32, arg_2, 112) = 260;
                return 0xFFFFFFFFLL;
            } else {
                value_3 = mp3_data_3486518[mad_bit_read_5];
                AT(uint32, arg_1, 24) = value_3;
                value_4 = AT(uint32, arg_1, 32);
                if ((value_4 & 0x1000) != 0) {
                    AT(uint32, arg_1, 24) = value_3 >> 1;
                    if ((value_4 & 0x4000) != 0)
                        AT(uint32, arg_1, 24) = value_3 >> 2;
                }
                if (mad_bit_read((uint8 **)(arg_2 + 56), 1u))
                    AT(uint8, arg_1, 32) |= 0x80u;
                if (mad_bit_read((uint8 **)(arg_2 + 56), 1u))
                    AT(uint8, arg_1, 37) |= 1u;
                AT(uint32, arg_1, 4) = 3 - mad_bit_read((uint8 **)(arg_2 + 56), 2u);
                AT(uint32, arg_1, 8) = mad_bit_read((uint8 **)(arg_2 + 56), 2u);
                if (mad_bit_read((uint8 **)(arg_2 + 56), 1u))
                    AT(uint8, arg_1, 32) |= 0x20u;
                if (mad_bit_read((uint8 **)(arg_2 + 56), 1u))
                    AT(uint8, arg_1, 32) |= 0x40u;
                AT(uint32, arg_1, 12) = mad_bit_read((uint8 **)(arg_2 + 56), 2u);
                result = 0;
                if ((AT(uint8, arg_1, 32) & 0x10) != 0) {
                    if ((uint32)mad_bit_length(arg_2 + 56, buffer_1) <= 0xF) {
                    LABEL_2:
                        AT(uint32, arg_2, 112) = 1;
                        return 0xFFFFFFFFLL;
                    }
                    AT(uint16, arg_1, 30) = mad_bit_read((uint8 **)(arg_2 + 56), 0x10u);
                    return 0;
                }
            }
        }
    } else {
        AT(uint32, arg_2, 112) = 258;
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Decodes one frame with the decoder of its layer.
int64 mad_frame_decode(uint32 *pointer_1, int64 arg_1) {
    int value_1, mad_bit_length_2;
    int64 result;
    uint8 buffer_1[32];

    pointer_1[14] = AT(uint32, arg_1, 108);
    value_1 = pointer_1[8];
    if ((value_1 & 8) == 0) {
        if ((uint32)mad_header_decode(pointer_1, arg_1) == -1) {
        LABEL_9:
            AT(uint32, arg_1, 88) = 0;
            return 0xFFFFFFFFLL;
        }
        value_1 = pointer_1[8];
    }
    pointer_1[8] = value_1 & 0xFFFFFFF7;
    if (((uint32 (*)(int64, int64))(&funcs_1320BB)[*pointer_1 - 1])(arg_1, pointer_1) == -1) {
        if (!AT(uint8, arg_1, 113))
            AT(uint64, arg_1, 48) = AT(uint64, arg_1, 40);
        goto LABEL_9;
    }
    result = 0;
    if (*pointer_1 != 3) {
        mad_bit_init(buffer_1, AT(uint64, arg_1, 48));
        AT(uint128, arg_1, 72) = AT(uint128, arg_1, 56);
        mad_bit_length_2 = mad_bit_length(arg_1 + 56, buffer_1);
        result = 0;
        AT(uint32, arg_1, 88) = mad_bit_length_2;
    }
    return result;
}

// Clears an MPEG audio stream structure.
int64 mad_stream_init(int64 arg_1) {
    int64 result;

    AT(uint128, arg_1, 12) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 32) = 0u;
    AT(uint64, arg_1, 48) = 0;
    mad_bit_init(arg_1 + 56, 0);
    mad_bit_init(arg_1 + 72, 0);
    AT(uint32, arg_1, 88) = 0;
    AT(uint32, arg_1, 112) = 0;
    AT(uint128, arg_1, 96) = 0u;
    return result;
}

// Frees the stream's main data buffer.
void mad_stream_finish(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 96);
    if (value_1) {
        free_thunk(value_1);
        AT(uint64, arg_1, 96) = 0;
    }
}

// Gives the stream a new input buffer.
int64 mad_stream_buffer(int64 arg_1, int64 mad_bit_nextbyte_2, int64 arg_2) {
    int64 result;

    *(uint64 *)arg_1 = mad_bit_nextbyte_2;
    AT(uint64, arg_1, 8) = mad_bit_nextbyte_2 + arg_2;
    AT(uint64, arg_1, 40) = mad_bit_nextbyte_2;
    AT(uint64, arg_1, 48) = mad_bit_nextbyte_2;
    AT(uint32, arg_1, 24) = 1;
    mad_bit_init(arg_1 + 56, mad_bit_nextbyte_2);
    return result;
}

// Finds the next sync word in the input.
int64 mad_stream_sync(int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    uint8 *mad_bit_nextbyte_2;

    mad_bit_nextbyte_2 = (uint8 *)mad_bit_nextbyte(arg_1 + 56);
    value_1 = AT(uint64, arg_1, 8);
    if ((uint64)mad_bit_nextbyte_2 < value_1 - 1) {
        while (*mad_bit_nextbyte_2 != 0xFF || mad_bit_nextbyte_2[1] <= 0xDFu) {
            if (++mad_bit_nextbyte_2 == (uint8 *)(value_1 - 1)) {
                mad_bit_nextbyte_2 = (uint8 *)(value_1 - 1);
                break;
            }
        }
    }
    value_2 = -1;
    if (value_1 - (int64)mad_bit_nextbyte_2 >= 8) {
        mad_bit_init(arg_1 + 56, mad_bit_nextbyte_2);
        return 0;
    }
    return value_2;
}

// Returns the text of a decoder error code.
const char *mad_stream_errorstr(int64 arg_1) {
    int value_1;
    char *result;

    value_1 = AT(uint32, arg_1, 112);
    if (value_1 <= 512) {
        if (value_1 <= 48) {
            if (value_1) {
                if (value_1 == 1) {
                    return "input buffer too small (or EOF)";
                } else if (value_1 == 2) {
                    return "invalid (null) buffer pointer";
                } else {
                    return 0;
                }
            } else {
                return "no error";
            }
        } else {
            switch (value_1) {
            case 257:
                result = "lost synchronization";
                break;
            case 258:
                result = "reserved header layer value";
                break;
            case 259:
                result = "forbidden bitrate value";
                break;
            case 260:
                result = "reserved sample frequency value";
                break;
            case 261:
                result = "reserved emphasis value";
                break;
            default:
                if (value_1 != 49)
                    return 0;
                result = "not enough memory";
                break;
            }
        }
    } else {
        switch (value_1) {
        case 513:
            result = "CRC check failed";
            break;
        case 529:
            result = "forbidden bit allocation value";
            break;
        case 545:
            result = "bad scalefactor index";
            break;
        case 546:
            result = "bad bitrate/mode combination";
            break;
        case 561:
            result = "bad frame length";
            break;
        case 562:
            result = "bad big_values count";
            break;
        case 563:
            result = "reserved block_type";
            break;
        case 564:
            result = "bad scalefactor selection info";
            break;
        case 565:
            result = "bad main_data_begin pointer";
            break;
        case 566:
            result = "bad audio data length";
            break;
        case 567:
            result = "bad Huffman table select";
            break;
        case 568:
            result = "Huffman data overrun";
            break;
        case 569:
            result = "incompatible block_type for JS";
            break;
        default:
            return 0;
        }
    }
    return result;
}

// Adds a fraction of a second to a timer.
uint64 mad_timer_add(uint64 *pointer_1, int64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint64 value_1, result, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10;
    int128 wide_1; // rdx OVERLAPPED
    uint64 value_11;
    uint64 value_12;

    value_1 = arg_2;
    result = arg_3 - 1;
    *pointer_1 = arg_1;
    if (arg_3 - 1 < arg_2) {
        result = arg_2 / arg_3;
        value_1 = arg_2 % arg_3;
        arg_1 += arg_2 / arg_3;
        *pointer_1 = arg_1;
    }
    if ((int64)arg_3 > 22049) {
        if ((int64)arg_3 > 44099) {
            if (arg_3 == 44100) {
                value_1 *= 8000LL;
                pointer_1[1] = value_1;
                if (value_1 >= 0x15074D00)
                    goto LABEL_47;
                return result;
            }
            if (arg_3 == 48000) {
                value_1 *= 7350LL;
                pointer_1[1] = value_1;
                if (value_1 < 0x15074D00)
                    return result;
            } else {
                result = value_1;
                value_2 = arg_3;
                if (arg_3 != 352800000)
                    goto LABEL_26;
                pointer_1[1] = value_1;
                if (value_1 < 0x15074D00)
                    return result;
            }
        LABEL_47:
            wide_1 = value_1 >> 8;
            *(int128 *)((char *)&wide_1 - 8) = 0x30B21E443D52DFuLL;
            value_11 = (uint64)((wide_1 * (uint128)0x30B21E443D52DFuLL) >> 64) >> 10;
            value_12 = value_11 + arg_1;
            result = 352800000 * value_11;
            *pointer_1 = value_12;
            pointer_1[1] = value_1 - result;
            return result;
        }
        if (arg_3 == 22050) {
            value_1 *= 16000LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        if (arg_3 == 24000) {
            value_1 *= 14700LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        result = value_1;
        value_2 = arg_3;
        if (arg_3 == 32000) {
            value_1 *= 11025LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        do {
        LABEL_26:
            value_3 = value_2;
            value_2 = result % value_2;
            result = value_3;
        } while (value_2);
        value_4 = 352800000;
        value_5 = value_1 / value_3;
        value_6 = arg_3 / value_3;
        if (value_3 <= arg_3) {
            value_7 = 352800000;
            value_8 = arg_3 / value_3;
            do {
                value_4 = value_8;
                value_8 = value_7 % value_8;
                value_7 = value_4;
            } while (value_8);
        }
        value_9 = 0x15074D00 / value_4;
        value_10 = value_6 / value_4;
        if (value_6 / value_4 >= 0x15074D00 / value_4) {
            if (value_10 >= value_5) {
                result = value_5 * value_9 / value_10;
                value_1 = result;
                pointer_1[1] = result;
                if (result >= 0x15074D00)
                    goto LABEL_47;
            } else {
                result = value_5 % value_10 * value_9 / value_10;
                value_1 = value_9 * (value_5 / value_10) + result;
                pointer_1[1] = value_1;
                if (value_1 >= 0x15074D00)
                    goto LABEL_47;
            }
        } else {
            result = (uint32)value_9 % (uint32)value_10 * value_5 / value_10;
            value_1 = value_5 * ((uint32)value_9 / (uint32)value_10) + result;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
        }
        return result;
    }
    if ((int64)arg_3 > 11024) {
        if (arg_3 == 11025) {
            value_1 *= 32000LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        if (arg_3 == 12000) {
            value_1 *= 29400LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        result = value_1;
        value_2 = arg_3;
        if (arg_3 == 16000) {
            value_1 *= 22050LL;
            pointer_1[1] = value_1;
            if (value_1 >= 0x15074D00)
                goto LABEL_47;
            return result;
        }
        goto LABEL_26;
    }
    if (arg_3 < 2) {
        pointer_1[1] = 0;
        return result;
    }
    if (arg_3 == 1000) {
        value_1 *= 352800LL;
        pointer_1[1] = value_1;
        if (value_1 >= 0x15074D00)
            goto LABEL_47;
        return result;
    }
    result = value_1;
    value_2 = arg_3;
    if (arg_3 != 8000)
        goto LABEL_26;
    value_1 *= 44100LL;
    pointer_1[1] = value_1;
    if (value_1 >= 0x15074D00)
        goto LABEL_47;
    return result;
}

// ============================================================================
//  MAD Bit Reading
// ============================================================================

// Starts a bit pointer at a byte.
void mad_bit_init(int64 arg_1, int64 mad_bit_nextbyte_2) {
    *(uint64 *)arg_1 = mad_bit_nextbyte_2;
    AT(uint32, arg_1, 8) = 0x80000;
}

// Returns the bits between two bit pointers.
int64 mad_bit_length(int64 arg_1, int64 arg_2) {
    return AT(uint16, arg_1, 10) - (uint32)AT(uint16, arg_2, 10) + 8 * (*(uint32 *)arg_2 + ~*(uint32 *)arg_1) + 8;
}

// Returns the next unprocessed byte.
int64 mad_bit_nextbyte(int64 arg_1) {
    return *(uint64 *)arg_1 + (AT(uint16, arg_1, 10) != 8);
}

// Advances a bit pointer.
uint8 *mad_bit_skip(int64 arg_1, uint32 arg_2) {
    uint16 value_1, value_2;
    uint8 *result;

    result = (uint8 *)(*(uint64 *)arg_1 + (arg_2 >> 3));
    *(uint64 *)arg_1 = result;
    value_1 = AT(uint16, arg_1, 10) - (arg_2 & 7);
    AT(uint16, arg_1, 10) = value_1;
    if (value_1 < 9u) {
        if (value_1 > 7u)
            return result;
    LABEL_5:
        result = (uint8 *)*result;
        AT(uint16, arg_1, 8) = (uint16)result;
        return result;
    }
    ++result;
    value_2 = value_1 + 8;
    *(uint64 *)arg_1 = result;
    AT(uint16, arg_1, 10) = value_2;
    if (value_2 <= 7u)
        goto LABEL_5;
    return result;
}

// Reads bits.
uint64 mad_bit_read(uint8 **pointer_1, uint32 arg_1) {
    uint32 value_1, value_3, value_4;
    uint64 result;
    int16 value_2;
    uint8 *pointer_2;
    uint8 *pointer_3;

    if (!arg_1)
        return 0;
    value_1 = *((uint16 *)pointer_1 + 5);
    if (value_1 == 8)
        *((uint16 *)pointer_1 + 4) = **pointer_1;
    LOW32(result) = _bzhi_u32(*((uint16 *)pointer_1 + 4), value_1);
    value_2 = value_1 - arg_1;
    if (value_1 > arg_1) {
        result = (uint32)result >> value_2;
        *((uint16 *)pointer_1 + 5) = value_2;
        return result;
    }
    value_3 = arg_1 - value_1;
    result = (uint32)result;
    pointer_2 = *pointer_1 + 1;
    *pointer_1 = pointer_2;
    *((uint16 *)pointer_1 + 5) = 8;
    if (value_3 < 8) {
        pointer_3 = pointer_2;
        if (value_3) {
        LABEL_10:
            value_4 = *pointer_3;
            *((uint16 *)pointer_1 + 4) = value_4;
            result = (result << value_3) | (value_4 >> (8 - value_3));
            *((uint16 *)pointer_1 + 5) = 8 - value_3;
        }
    } else {
        do {
            pointer_3 = pointer_2 + 1;
            value_3 -= 8;
            *pointer_1 = pointer_2 + 1;
            result = *pointer_2++ | (result << 8);
        } while (value_3 > 7);
        if (value_3)
            goto LABEL_10;
    }
    return result;
}

// Updates a CRC-16 over bits.
int64 mad_bit_crc(uint8 *pointer_1, uint32 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 result, value_1, value_2, value_8, value_9;
    int value_3, value_4, value_5, value_11, value_13, value_18, value_30, value_31, value_33;
    uint32 value_6, value_10, value_12, value_14, value_15, value_17, value_19, value_20, value_21, value_23, value_24, value_25, value_26,
        value_27;
    uint32 value_32;
    char value_7;
    uint64 value_16, value_22, value_28, value_29;

    result = arg_3;
    LOW32(value_1) = HIGH16(arg_1);
    if (arg_2 >= 0x20) {
        while ((uint16)value_1 != 8) {
            value_7 = value_1;
            LOW32(value_2) = _bzhi_u32((uint16)arg_1, value_1);
            if ((uint16)value_1 < 0x21u) {
                value_2 = (uint32)value_2;
                ++pointer_1;
                value_6 = 32 - (uint16)value_1;
                if ((uint16)value_1 <= 0x18u)
                    goto LABEL_10;
                goto LABEL_11;
            }
            LOW32(value_1) = (uint16)value_1 - 32;
            LOW32(value_2) = (uint32)value_2 >> value_7;
        LABEL_4:
            arg_2 -= 32;
            value_3 = ((uint32)result << 8) ^ mp3_data_3486530[(uint8)(BYTE1(result) ^ BYTE3(value_2))];
            value_4 = (value_3 << 8) ^ mp3_data_3486530[(uint8)(BYTE1(value_3) ^ BYTE2(value_2))];
            value_5 = (value_4 << 8) ^ mp3_data_3486530[(uint8)(BYTE1(value_4) ^ BYTE1(value_2))];
            result = (value_5 << 8) ^ (uint32)mp3_data_3486530[(uint8)(value_2 ^ BYTE1(value_5))];
            if (arg_2 <= 0x1F)
                goto LABEL_13;
        }
        value_2 = *pointer_1++;
        value_6 = 24;
        LOW16(arg_1) = value_2;
        do {
        LABEL_10:
            value_8 = value_2;
            value_9 = *pointer_1++;
            value_6 -= 8;
            value_1 = value_8 << 8;
            value_2 = value_1 | value_9;
        } while (value_6 > 7);
    LABEL_11:
        if (value_6) {
            arg_1 = *pointer_1;
            value_2 = (value_2 << value_6) | (arg_1 >> (8 - value_6));
            LOW32(value_1) = 8 - value_6;
        } else {
            LOW16(value_1) = 8;
        }
        goto LABEL_4;
    }
LABEL_13:
    value_10 = arg_2 >> 3;
    if (arg_2 >> 3 != 1) {
        if (value_10 != 2) {
            if (value_10 != 3)
                goto LABEL_47;
            value_11 = result;
            value_12 = (uint32)result >> 8;
            value_13 = value_11 << 8;
            if ((uint16)value_1 == 8) {
                LOW16(arg_1) = *pointer_1++;
                LOW16(value_1) = 8;
                LOW8(value_14) = arg_1;
            } else {
                value_15 = _bzhi_u32((uint16)arg_1, value_1);
                if ((uint16)value_1 < 9u) {
                    if ((uint16)value_1) {
                        arg_1 = *++pointer_1;
                        value_16 = (uint64)value_15 << (8 - (uint8)value_1);
                        value_14 = arg_1 >> value_1;
                    } else {
                        LOW8(value_14) = pointer_1[1];
                        LOW8(value_16) = 0;
                        pointer_1 += 2;
                        LOW16(value_1) = 8;
                    }
                    LOW8(value_14) = value_16 | value_14;
                } else {
                    value_14 = value_15 >> (value_1 - 8);
                    LOW32(value_1) = (uint16)value_1 - 8;
                }
            }
            LOW32(result) = mp3_data_3486530[(uint8)(value_12 ^ value_14)] ^ value_13;
        }
        value_17 = result;
        value_18 = (uint32)result << 8;
        value_19 = value_17 >> 8;
        if ((uint16)value_1 == 8) {
            LOW16(arg_1) = *pointer_1++;
            LOW16(value_1) = 8;
            LOW8(value_20) = arg_1;
        } else {
            value_21 = _bzhi_u32((uint16)arg_1, value_1);
            if ((uint16)value_1 < 9u) {
                if ((uint16)value_1) {
                    arg_1 = *++pointer_1;
                    value_22 = (uint64)value_21 << (8 - (uint8)value_1);
                    value_20 = arg_1 >> value_1;
                } else {
                    LOW8(value_20) = pointer_1[1];
                    LOW8(value_22) = 0;
                    pointer_1 += 2;
                    LOW16(value_1) = 8;
                }
                LOW8(value_20) = value_22 | value_20;
            } else {
                value_20 = value_21 >> (value_1 - 8);
                LOW32(value_1) = (uint16)value_1 - 8;
            }
        }
        LOW32(result) = mp3_data_3486530[(uint8)(value_19 ^ value_20)] ^ value_18;
    }
    value_23 = result;
    value_24 = (uint32)result << 8;
    value_25 = value_23 >> 8;
    if ((uint16)value_1 == 8) {
        LOW16(arg_1) = *pointer_1++;
        LOW16(value_1) = 8;
        LOW8(value_26) = arg_1;
    } else {
        value_27 = _bzhi_u32((uint16)arg_1, value_1);
        if ((uint16)value_1 < 9u) {
            if ((uint16)value_1) {
                arg_1 = *++pointer_1;
                value_28 = (uint64)value_27 << (8 - (uint8)value_1);
                value_26 = arg_1 >> value_1;
            } else {
                LOW8(value_26) = pointer_1[1];
                LOW8(value_28) = 0;
                pointer_1 += 2;
                LOW16(value_1) = 8;
            }
            LOW8(value_26) = value_28 | value_26;
        } else {
            value_26 = value_27 >> (value_1 - 8);
            LOW32(value_1) = (uint16)value_1 - 8;
        }
    }
    arg_2 &= 7u;
    result = mp3_data_3486530[(uint8)(value_25 ^ value_26)] ^ value_24;
LABEL_47:
    while (arg_2) {
        if ((uint16)value_1 == 8) {
            LOW32(value_29) = *pointer_1;
            value_30 = 8;
            LOW16(arg_1) = *pointer_1;
        LABEL_44:
            value_31 = value_30 - 1;
            LOW32(value_29) = (uint32)value_29 >> value_31;
            LOW32(value_1) = value_31;
            goto LABEL_45;
        }
        value_30 = (uint16)value_1;
        LOW32(value_29) = _bzhi_u32((uint16)arg_1, value_1);
        if ((uint16)value_1 >= 2u)
            goto LABEL_44;
        ++pointer_1;
        value_33 = (uint16)value_1 ^ 1;
        if (value_33) {
            arg_1 = *pointer_1;
            value_29 = ((uint64)(uint32)value_29 << value_33) | (arg_1 >> (8 - value_33));
            LOW32(value_1) = 8 - value_33;
        } else {
            LOW16(value_1) = 8;
        }
    LABEL_45:
        value_32 = result;
        result = (uint32)(2 * result);
        --arg_2;
        if ((((uint8)(value_32 >> 15) ^ (uint8)value_29) & 1) != 0)
            result = (uint32)result ^ 0x8005;
    }
    return result;
}

// ============================================================================
//  MAD Layers
// ============================================================================

// Decodes a Layer I frame.
int64 mad_layer_I(int64 arg_1, int64 arg_2) {
    int64 value_1, value_5, value_7, value_15, value_16, value_18, value_19, value_20, result, value_25, value_28, value_29, value_30,
        value_31;
    int64 i, value_32, value_33, value_36, value_38;
    int value_2, value_3, mad_bit_read_2, mad_bit_read_3, value_21, value_26;
    uint32 value_4, value_12, value_13, value_22, value_24, value_35;
    uint64 value_6, value_10, value_14, value_17, value_23, value_27, value_34, value_37;
    char value_8, value_9, value_11;
    int16 mad_bit_crc_2;
    uint8 **pointer_1;
    uint8 *pointer_2;
    uint8 **pointer_3;
    uint8 **pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint8 *pointer_11;
    uint32 *pointer_12;
    uint32 *pointer_13;
    uint8 *pointer_14;
    uint8 buffer_1[64];
    uint8 buffer_2[64];
    uint8 buffer_3[16];
    uint32 *pointer_15;
    uint8 *pointer_16;
    uint8 buffer_4[16];
    uint8 *pointer_17;

    value_1 = arg_1;
    mad_bit_init(buffer_3, AT(uint64, arg_1, 8));
    mad_bit_init(buffer_4, AT(uint64, arg_1, 48));
    value_2 = AT(uint32, arg_2, 4);
    value_3 = AT(uint32, arg_2, 32);
    value_4 = 32;
    LOW32(pointer_17) = 1 - ((value_2 == 0) - 1);
    if (value_2 == 2) {
        value_3 |= 0x100u;
        AT(uint32, arg_2, 32) = value_3;
        value_4 = 4 * AT(uint32, arg_2, 8) + 4;
    }
    if ((value_3 & 0x10) == 0 ||
        (value_11 = value_2 != 0, value_12 = mad_bit_length(arg_1 + 56, buffer_3), value_13 = 4 * ((value_4 << value_11) - value_4) + 128,
         value_12 >= value_13) &&
            ((mad_bit_crc_2 = mad_bit_crc(*(uint8 **)(arg_1 + 56), AT(uint64, arg_1, 64), value_13, AT(uint16, arg_2, 28)),
              AT(uint16, arg_2, 28) = mad_bit_crc_2, mad_bit_crc_2 == AT(uint16, arg_2, 30)) ||
             (AT(uint8, arg_2, 56) & 1) != 0)) {
        value_5 = value_4;
        value_32 = arg_2;
        value_35 = value_4;
        value_38 = arg_1;
        value_36 = value_4;
        if (value_4) {
            pointer_1 = (uint8 **)(arg_1 + 56);
            value_6 = (uint32)pointer_17;
            pointer_2 = buffer_2;
            value_7 = 0;
            value_34 = (uint32)pointer_17;
        LABEL_6:
            value_33 = value_7;
            value_37 = (uint64)pointer_2;
            while ((uint32)mad_bit_length(pointer_1, buffer_4) > 3) {
                mad_bit_read_2 = mad_bit_read(pointer_1, 4u);
                if (mad_bit_read_2 == 15) {
                LABEL_24:
                    AT(uint32, value_38, 112) = 529;
                    return 0xFFFFFFFFLL;
                }
                value_8 = mad_bit_read_2 + 1;
                if (!mad_bit_read_2)
                    value_8 = 0;
                *pointer_2 = value_8;
                pointer_2 += 32;
                if (!--value_6) {
                    value_6 = value_34;
                    value_7 = value_33 + 1;
                    pointer_2 = (uint8 *)(value_37 + 1);
                    if (value_33 + 1 != value_36)
                        goto LABEL_6;
                    value_1 = value_38;
                    value_5 = value_36;
                    if (value_35 > 0x1F) {
                        LOW32(value_33) = 0;
                    LABEL_21:
                        value_10 = (uint32)pointer_17;
                        pointer_4 = (uint8 **)(value_1 + 56);
                        pointer_5 = buffer_2;
                        pointer_6 = buffer_1;
                        pointer_7 = 0;
                        value_37 = (uint32)pointer_17;
                        do {
                            value_14 = value_10;
                            value_15 = 0;
                            pointer_17 = pointer_7;
                            do {
                                if (pointer_5[value_15]) {
                                    if ((uint32)mad_bit_length(pointer_4, buffer_4) <= 5)
                                        goto LABEL_56;
                                    pointer_6[value_15] = mad_bit_read(pointer_4, 6u);
                                }
                                value_15 += 32;
                                --value_14;
                            } while (value_14);
                            value_10 = value_37;
                            ++pointer_5;
                            ++pointer_6;
                            pointer_7 = pointer_17 + 1;
                        } while (pointer_17 != &algn_18[7]);
                        value_16 = value_36;
                        pointer_16 = &buffer_1[value_36];
                        pointer_8 = (uint32 *)(value_32 + 60);
                        value_31 = value_32 + 4 * value_36 + 60;
                        for (i = 0; i != 12; ++i) {
                            value_32 = (int64)pointer_8;
                            if (value_35) {
                                pointer_9 = pointer_8;
                                value_34 = (uint64)buffer_1;
                                pointer_17 = buffer_2;
                                value_30 = 0;
                                do {
                                    value_17 = value_10;
                                    pointer_15 = pointer_9;
                                    value_18 = 0;
                                    do {
                                        if (pointer_17[value_18]) {
                                            value_20 = value_38;
                                            value_21 = I_sample(pointer_4, (uint8)pointer_17[value_18], value_38);
                                            *pointer_9 =
                                                (uint64)(value_21 * (int64)mp3_data_b009d0[AT(uint8, value_34, value_18)] + 0x8000000) >>
                                                28;
                                            if (AT(uint32, value_20, 112))
                                                return 0xFFFFFFFFLL;
                                        } else {
                                            value_19 = value_38;
                                            *pointer_9 = 0;
                                            if (AT(uint32, value_19, 112))
                                                return 0xFFFFFFFFLL;
                                        }
                                        value_18 += 32;
                                        pointer_9 += 1152;
                                        --value_17;
                                    } while (value_17);
                                    ++pointer_17;
                                    ++value_34;
                                    value_16 = value_36;
                                    value_10 = value_37;
                                    pointer_9 = pointer_15 + 1;
                                    ++value_30;
                                } while (value_30 != value_36);
                            }
                            pointer_10 = (uint32 *)value_31;
                            pointer_11 = pointer_16;
                            if ((uint8)value_33) {
                                do {
                                    value_22 = (uint8)buffer_2[value_16];
                                    value_23 = value_37;
                                    pointer_12 = pointer_10;
                                    if (buffer_2[value_16]) {
                                        if ((uint32)mad_bit_length(pointer_4, buffer_4) < value_22)
                                            goto LABEL_56;
                                        value_24 = value_22;
                                        value_25 = value_38;
                                        value_26 = I_sample(pointer_4, value_24, value_38);
                                        if (AT(uint32, value_25, 112))
                                            return 0xFFFFFFFFLL;
                                        value_27 = value_37;
                                        pointer_13 = pointer_10;
                                        pointer_14 = pointer_11;
                                        do {
                                            value_28 = *pointer_14;
                                            pointer_14 += 32;
                                            *pointer_13 = (uint64)(value_26 * (int64)mp3_data_b009d0[value_28] + 0x8000000) >> 28;
                                            pointer_13 += 1152;
                                            --value_27;
                                        } while (value_27);
                                    } else {
                                        do {
                                            *pointer_12 = 0;
                                            pointer_12 += 1152;
                                            --value_23;
                                        } while (value_23);
                                    }
                                    ++value_16;
                                    ++pointer_11;
                                    ++pointer_10;
                                } while ((uint32)value_16 != 32);
                            }
                            value_31 += 128;
                            value_16 = value_36;
                            result = 0;
                            pointer_8 = (uint32 *)(value_32 + 128);
                            value_10 = value_37;
                        }
                        return result;
                    }
                    goto LABEL_14;
                }
            }
        } else {
        LABEL_14:
            pointer_3 = (uint8 **)(value_1 + 56);
            while ((uint32)mad_bit_length(pointer_3, buffer_4) > 3) {
                mad_bit_read_3 = mad_bit_read(pointer_3, 4u);
                if (mad_bit_read_3 == 15)
                    goto LABEL_24;
                value_9 = mad_bit_read_3 + 1;
                if (!mad_bit_read_3)
                    value_9 = 0;
                buffer_2[value_5 + 32] = value_9;
                buffer_2[value_5++] = value_9;
                if ((uint32)value_5 == 32) {
                    value_1 = value_38;
                    LOW8(mad_bit_read_3) = 1;
                    LOW32(value_33) = mad_bit_read_3;
                    goto LABEL_21;
                }
            }
        }
    LABEL_56:
        value_29 = value_38;
        AT(uint32, value_38, 112) = 257;
        AT(uint32, value_29, 24) = 0;
    } else {
        AT(uint32, arg_1, 112) = 513;
    }
    return 0xFFFFFFFFLL;
}

// Reads and requantizes one Layer I sample.
uint64 I_sample(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int mad_bit_read_2;
    uint8 buffer_1[48];

    mad_bit_init(buffer_1, AT(uint64, arg_3, 48));
    if ((uint32)mad_bit_length(arg_1, buffer_1) >= arg_2) {
        mad_bit_read_2 = mad_bit_read((uint8 **)arg_1, arg_2);
        return (uint64)((int)(((mad_bit_read_2 ^ (1 << (arg_2 - 1)) | -((mad_bit_read_2 ^ (1 << (arg_2 - 1))) & (1 << (arg_2 - 1))))
                               << (29 - arg_2)) +
                              (0x10000000u >> (arg_2 - 1))) *
                            (int64)mp3_data_3486810[arg_2 - 2] +
                        0x8000000) >>
               28;
    } else {
        AT(uint32, arg_3, 112) = 257;
        AT(uint32, arg_3, 24) = 0;
        return 0;
    }
}

// Decodes a Layer II frame.
int64 mad_layer_II(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_6, value_7, value_9, value_10, value_12, mad_bit_length_2, value_22, value_47, value_49;
    int value_2, value_19, value_27, value_40, value_43, value_44, value_45;
    int64 value_3, value_5, value_11, value_13, value_14, result, value_15, value_17, value_18, value_25, value_26, value_29, value_30,
        value_31;
    int64 value_32, value_33, value_34, value_36, n, value_39, value_41, value_48, value_50;
    uint64 value_4, value_8, mad_bit_read_4, value_16, mad_bit_read_6, value_20, value_21, value_23, mad_bit_read_7, value_24,
        mad_bit_read_8, value_28, mad_bit_read_9, mad_bit_read_10;
    uint64 value_35, mad_bit_read_11, value_37, value_38, value_42, value_46, mad_bit_read_12, value_51;
    int128 wide_1, wide_2;
    char mad_bit_read_3, mad_bit_read_5;
    int16 mad_bit_crc_2;
    uint8 **pointer_1;
    uint8 *mad_bit_read_2;
    uint8 **pointer_2;
    uint8 **pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint32 *pointer_8;
    uint8 **pointer_9;
    uint8 **pointer_10;
    uint8 **pointer_11;
    void *pointer_12;
    uint32 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint32 *pointer_16;
    uint32 *pointer_17;
    uint8 *pointer_18;
    uint32 *pointer_19;
    char *text_1;
    char *text_2;
    uint8 buffer_1[192];
    uint8 buffer_2[64];
    uint8 buffer_3[64];
    void *s;
    uint8 *pointer_20;
    uint8 buffer_4[20];
    uint32 *pointer_21;
    uint32 *pointer_22;
    uint8 **pointer_23;
    uint8 *pointer_24;

    mad_bit_init(buffer_4, AT(uint64, arg_1, 48));
    value_1 = AT(uint32, arg_2, 4);
    value_2 = AT(uint32, arg_2, 32);
    LOW32(value_48) = ((value_1 | 0x200000000uLL) - 1) >> 32;
    value_3 = 4;
    if ((value_2 & 0x1000) == 0) {
        if ((value_2 & 0x400) != 0)
            goto LABEL_11;
        value_4 = AT(uint64, arg_2, 16);
        if (value_1) {
            value_4 >>= 1;
        } else if (value_4 >= 0x2EE01) {
            AT(uint32, arg_1, 112) = 546;
            return 0xFFFFFFFFLL;
        }
        if (value_4 <= 0xBB80) {
            value_3 = (AT(uint32, arg_2, 24) == 32000) | 2LL;
            goto LABEL_12;
        }
        if (value_4 >= 0x13881)
        LABEL_11:
            value_3 = AT(uint32, arg_2, 24) != 48000;
        else
            value_3 = 0;
    }
LABEL_12:
    value_5 = 9 * value_3;
    value_51 = mp3_data_3486850[value_5];
    value_6 = 32;
    if (value_1 == 2) {
        AT(uint32, arg_2, 32) = value_2 | 0x100;
        value_6 = 4 * AT(uint32, arg_2, 8) + 4;
    }
    wide_1 = AT(uint128, arg_1, 56);
    value_41 = arg_2;
    value_49 = value_6;
    value_50 = arg_1;
    pointer_22 = &mp3_data_3486850[value_5 + 1];
    value_7 = value_51;
    pointer_23 = (uint8 **)(arg_1 + 56);
    if (value_6 < (uint32)value_51)
        value_7 = value_6;
    value_47 = value_7;
    wide_2 = wide_1;
    if (value_7) {
        value_8 = (uint32)value_48;
        pointer_1 = pointer_23;
        value_9 = 0;
        mad_bit_read_2 = buffer_3;
        value_46 = (uint32)value_48;
    LABEL_18:
        LOW32(pointer_24) = value_9;
        mad_bit_read_12 = (uint64)mad_bit_read_2;
        value_10 = mp3_data_aeb520[2 * *((uint8 *)pointer_22 + value_9)];
        while ((uint32)mad_bit_length(pointer_1, buffer_4) >= value_10) {
            *mad_bit_read_2 = mad_bit_read(pointer_1, value_10);
            mad_bit_read_2 += 32;
            if (!--value_8) {
                value_8 = value_46;
                value_9 = (uint32)pointer_24 + 1;
                mad_bit_read_2 = (uint8 *)(mad_bit_read_12 + 1);
                if ((uint32)pointer_24 + 1 != value_47)
                    goto LABEL_18;
                goto LABEL_22;
            }
        }
        goto LABEL_34;
    }
LABEL_22:
    pointer_2 = pointer_23;
    if (value_49 < (uint32)value_51) {
        value_11 = value_49;
        while (1) {
            value_12 = mp3_data_aeb520[2 * *((uint8 *)pointer_22 + value_11)];
            if ((uint32)mad_bit_length(pointer_2, buffer_4) < value_12)
                break;
            mad_bit_read_3 = mad_bit_read(pointer_2, value_12);
            buffer_3[value_11 + 32] = mad_bit_read_3;
            buffer_3[value_11++] = mad_bit_read_3;
            if ((uint32)value_51 == (uint32)value_11)
                goto LABEL_26;
        }
    LABEL_34:
        value_14 = value_50;
        AT(uint32, value_50, 112) = 257;
        AT(uint32, value_14, 24) = 0;
        return 0xFFFFFFFFLL;
    }
LABEL_26:
    if (value_51) {
        mad_bit_read_4 = (uint32)value_48;
        pointer_3 = pointer_23;
        pointer_4 = buffer_3;
        pointer_5 = buffer_2;
        pointer_6 = 0;
        mad_bit_read_12 = (uint32)value_48;
        do {
            value_13 = 0;
            pointer_24 = pointer_6;
            do {
                if (pointer_4[value_13]) {
                    if ((uint32)mad_bit_length(pointer_3, buffer_4) <= 1)
                        goto LABEL_34;
                    pointer_5[value_13] = mad_bit_read(pointer_3, 2u);
                }
                value_13 += 32;
                --mad_bit_read_4;
            } while (mad_bit_read_4);
            mad_bit_read_4 = mad_bit_read_12;
            ++pointer_4;
            ++pointer_5;
            pointer_6 = pointer_24 + 1;
        } while (pointer_24 + 1 != (uint8 *)value_51);
    }
    value_15 = value_41;
    if ((AT(uint8, value_41, 32) & 0x10) != 0) {
        mad_bit_length_2 = mad_bit_length(&wide_2, pointer_23);
        mad_bit_crc_2 = mad_bit_crc((uint8 *)wide_2, DWORD2(wide_2), mad_bit_length_2, AT(uint16, value_15, 28));
        AT(uint16, value_15, 28) = mad_bit_crc_2;
        if (mad_bit_crc_2 != AT(uint16, value_15, 30) && (AT(uint8, value_15, 56) & 1) == 0) {
            AT(uint32, value_50, 112) = 513;
            return 0xFFFFFFFFLL;
        }
    }
    if (value_51) {
        value_16 = (uint32)value_48;
        pointer_7 = buffer_1;
        pointer_24 = buffer_3;
        mad_bit_read_12 = (uint64)buffer_2;
        pointer_8 = 0;
        value_42 = (uint32)value_48;
        do {
            value_17 = 0;
            pointer_21 = pointer_8;
            value_46 = (uint64)pointer_7;
            do {
                if (pointer_24[value_17]) {
                    pointer_9 = pointer_23;
                    if ((uint32)mad_bit_length(pointer_23, buffer_4) <= 5)
                        goto LABEL_34;
                    mad_bit_read_5 = mad_bit_read(pointer_9, 6u);
                    mad_bit_read_6 = mad_bit_read_12;
                    *pointer_7 = mad_bit_read_5;
                    value_19 = AT(uint8, mad_bit_read_6, value_17);
                    switch (AT(uint8, mad_bit_read_6, value_17)) {
                    case 0:
                        pointer_10 = pointer_23;
                        if ((uint32)mad_bit_length(pointer_23, buffer_4) <= 5)
                            goto LABEL_34;
                        pointer_7[1] = mad_bit_read(pointer_10, 6u);
                        goto LABEL_51;
                    case 1:
                    case 3:
                    LABEL_51:
                        pointer_11 = pointer_23;
                        if ((uint32)mad_bit_length(pointer_23, buffer_4) <= 5)
                            goto LABEL_34;
                        pointer_7[2] = mad_bit_read(pointer_11, 6u);
                    LABEL_53:
                        if ((value_19 & 1) != 0) {
                            value_18 = 1;
                            mad_bit_read_5 = pointer_7[value_19 - 1];
                        LABEL_44:
                            pointer_7[value_18] = mad_bit_read_5;
                        }
                        break;
                    case 2:
                        pointer_7[1] = mad_bit_read_5;
                        value_18 = 2;
                        goto LABEL_44;
                    default:
                        goto LABEL_53;
                    }
                }
                pointer_7 += 96;
                value_17 += 32;
                --value_16;
            } while (value_16);
            ++pointer_24;
            ++mad_bit_read_12;
            value_16 = value_42;
            pointer_8 = (uint32 *)((char *)pointer_21 + 1);
            pointer_7 = (uint8 *)(value_46 + 3);
        } while ((uint32 *)((char *)pointer_21 + 1) != (uint32 *)value_51);
        value_20 = value_51;
        value_15 = value_41;
    } else {
        value_20 = 0;
    }
    value_21 = value_49;
    value_22 = value_47;
    pointer_12 = (void *)(value_15 + 4 * value_20 + 316);
    if (value_49 >= value_20)
        value_21 = value_20;
    value_38 = value_21;
    value_36 = value_47;
    value_40 = value_21 + value_51 - value_47;
    n = 4LL * (uint32)(31 - value_51) + 4;
    mad_bit_read_12 = (uint32)value_48;
    value_42 = value_15 + 60;
    pointer_20 = &buffer_1[3 * value_47];
    value_39 = value_15 + 4LL * value_47 + 316;
    value_23 = 0;
    do {
        value_37 = value_23;
        s = pointer_12;
        pointer_24 = (uint8 *)(value_23 >> 2);
        if (value_22) {
            pointer_13 = (uint32 *)value_42;
            pointer_14 = buffer_3;
            pointer_15 = &buffer_1[(uint64)pointer_24];
            value_48 = 0;
            do {
                mad_bit_read_7 = mad_bit_read_12;
                value_46 = (uint64)pointer_15;
                value_41 = (int64)pointer_14;
                pointer_21 = pointer_13;
                do {
                    if (*pointer_14) {
                        value_25 = value_50;
                        II_samples(pointer_23,
                                   (char *)&mp3_data_3486740 +
                                       12 * mp3_data_3486910[15 * mp3_data_aeb520[2 * *((uint8 *)pointer_22 + value_48) + 1] - 1 +
                                                             (uint8)*pointer_14],
                                   &value_43, value_50);
                        if (AT(uint32, value_25, 112))
                            return 0xFFFFFFFFLL;
                        value_26 = mp3_data_b009d0[*pointer_15];
                        *pointer_13 = (uint64)(value_26 * value_43 + 0x8000000) >> 28;
                        pointer_13[32] = (uint64)(value_26 * value_44 + 0x8000000) >> 28;
                        value_24 = (uint64)(value_26 * value_45 + 0x8000000) >> 28;
                    } else {
                        *pointer_13 = 0;
                        pointer_13[32] = 0;
                        LOW32(value_24) = 0;
                    }
                    pointer_13[64] = value_24;
                    pointer_13 += 1152;
                    pointer_14 += 32;
                    pointer_15 += 96;
                    --mad_bit_read_7;
                } while (mad_bit_read_7);
                pointer_13 = pointer_21 + 1;
                pointer_14 = (uint8 *)(value_41 + 1);
                pointer_15 = (uint8 *)(value_46 + 3);
                ++value_48;
            } while (value_48 != value_36);
        }
        value_27 = value_40;
        mad_bit_read_8 = mad_bit_read_12;
        if (value_49 < (uint32)value_51) {
            pointer_16 = (uint32 *)value_39;
            value_28 = value_38;
            pointer_24 = &pointer_24[(uint64)pointer_20];
            do {
                mad_bit_read_9 = mad_bit_read_8;
                pointer_17 = pointer_16;
                if (buffer_3[value_28]) {
                    value_29 = value_50;
                    II_samples(pointer_23,
                               (char *)&mp3_data_3486740 +
                                   12 * mp3_data_3486910[15 * mp3_data_aeb520[2 * *((uint8 *)pointer_22 + value_28) + 1] - 1 +
                                                         (uint8)buffer_3[value_28]],
                               &value_43, value_50);
                    if (AT(uint32, value_29, 112))
                        return 0xFFFFFFFFLL;
                    value_30 = value_43;
                    value_31 = value_44;
                    value_32 = value_45;
                    pointer_18 = pointer_24;
                    mad_bit_read_10 = mad_bit_read_8;
                    pointer_19 = pointer_16;
                    do {
                        value_33 = *pointer_18;
                        pointer_18 += 96;
                        value_34 = mp3_data_b009d0[value_33];
                        *(pointer_19 - 64) = (uint64)(value_30 * value_34 + 0x8000000) >> 28;
                        *(pointer_19 - 32) = (uint64)(value_31 * value_34 + 0x8000000) >> 28;
                        *pointer_19 = (uint64)(value_32 * value_34 + 0x8000000) >> 28;
                        pointer_19 += 1152;
                        --mad_bit_read_10;
                    } while (mad_bit_read_10);
                } else {
                    do {
                        *(pointer_17 - 64) = 0;
                        *(pointer_17 - 32) = 0;
                        *pointer_17 = 0;
                        pointer_17 += 1152;
                        --mad_bit_read_9;
                    } while (mad_bit_read_9);
                }
                pointer_24 += 3;
                ++value_28;
                ++pointer_16;
            } while (value_27 != (uint32)value_28);
        }
        value_35 = n;
        text_1 = (char *)s;
        if ((uint32)value_51 <= 0x1F) {
            mad_bit_read_11 = mad_bit_read_12;
            text_2 = (char *)s;
            do {
                memset(text_2 - 256, 0, value_35);
                memset(text_2 - 128, 0, value_35);
                memset(text_2, 0, value_35);
                text_2 += 4608;
                --mad_bit_read_11;
            } while (mad_bit_read_11);
        }
        value_42 += 384LL;
        value_39 += 384;
        value_22 = value_47;
        pointer_12 = text_1 + 384;
        result = 0;
        value_23 = value_37 + 1;
    } while (value_37 != 11);
    return result;
}

// Reads and requantizes a group of three Layer II samples.
int64 II_samples(uint8 **pointer_1, uint16 *pointer_2, uint32 *pointer_3, int64 arg_1) {
    uint32 value_1, value_2, mad_bit_read_2, value_3, value_4, mad_bit_read_4, mad_bit_read_5;
    int64 result;
    int mad_bit_read_3, value_5;
    uint32 *pointer_4;
    uint8 buffer_1[16];
    uint32 *pointer_5;

    mad_bit_init(buffer_1, AT(uint64, arg_1, 48));
    LOW8(value_1) = *((uint8 *)pointer_2 + 2);
    if ((uint8)value_1) {
        result = mad_bit_length(pointer_1, buffer_1);
        value_2 = *((uint8 *)pointer_2 + 3);
        if ((uint32)result >= value_2) {
            pointer_5 = pointer_3;
            mad_bit_read_2 = mad_bit_read(pointer_1, value_2);
            mad_bit_read_3 = mad_bit_read_2 % *pointer_2;
            value_3 = mad_bit_read_2 / *pointer_2 % *pointer_2;
            value_4 = mad_bit_read_2 / *pointer_2 / *pointer_2 % *pointer_2;
        LABEL_4:
            pointer_4 = pointer_5;
            value_5 = 1 << (value_1 - 1);
            *pointer_5 = (uint64)((*((int *)pointer_2 + 2) +
                                   (int64)((mad_bit_read_3 ^ value_5 | -(value_5 & (mad_bit_read_3 ^ value_5))) << (29 - value_1))) *
                                      *((int *)pointer_2 + 1) +
                                  0x8000000) >>
                         28;
            pointer_4[1] = (uint64)((*((int *)pointer_2 + 2) +
                                     (int64)(int)((value_3 ^ value_5 | -(value_5 & (value_3 ^ value_5))) << (29 - value_1))) *
                                        *((int *)pointer_2 + 1) +
                                    0x8000000) >>
                           28;
            result = *((int *)pointer_2 + 2) + (int64)(int)((value_4 ^ value_5 | -((value_4 ^ value_5) & value_5)) << (29 - value_1));
            pointer_4[2] = (uint64)(result * *((int *)pointer_2 + 1) + 0x8000000) >> 28;
            return result;
        }
    } else {
        value_1 = *((uint8 *)pointer_2 + 3);
        pointer_5 = pointer_3;
        result = mad_bit_length(pointer_1, buffer_1);
        if ((uint32)result >= value_1) {
            mad_bit_read_3 = mad_bit_read(pointer_1, value_1);
            result = mad_bit_length(pointer_1, buffer_1);
            if ((uint32)result >= value_1) {
                mad_bit_read_5 = mad_bit_read(pointer_1, value_1);
                result = mad_bit_length(pointer_1, buffer_1);
                if ((uint32)result >= value_1) {
                    mad_bit_read_4 = mad_bit_read(pointer_1, value_1);
                    value_3 = mad_bit_read_5;
                    value_4 = mad_bit_read_4;
                    goto LABEL_4;
                }
            }
        }
    }
    AT(uint32, arg_1, 112) = 257;
    AT(uint32, arg_1, 24) = 0;
    return result;
}

// Decodes a Layer III frame.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/mp3.s.
int64 mad_layer_III(int64 arg_1, int64 arg_2) {
    int value_1, value_10, value_15, value_18, value_21, value_22, mad_bit_read_5, mad_bit_read_6, value_26, value_32, value_45, value_60,
        value_62, value_79;
    int value_92, value_96, value_99, value_101, value_105, value_107, mad_bit_read_20, value_113, value_115, mad_bit_read_21, value_120,
        mad_bit_read_22, mad_bit_read_23, value_130;
    int mad_bit_length_3, value_161, value_166, value_167, value_168, value_169, value_170, value_171, value_172, value_173, value_174,
        value_175, value_176, value_177;
    int value_178, value_179, value_180, value_181, value_182, value_184, value_185, value_186, value_190, value_197, value_200, value_201,
        value_204, value_205;
    int value_209, value_211, value_212, value_213, value_216, value_217, value_221, value_223, value_224, value_225, value_228, value_230,
        value_233, value_234;
    int value_236, value_237, value_238, value_242, value_244, value_247, value_248, value_252, value_253, value_254, value_255, value_258,
        value_259, value_261;
    int value_263, value_264, value_265, value_268, value_272, value_273, value_275, value_278, value_279, value_280, value_281, value_282,
        value_284, value_287;
    int value_288, value_289, value_291, value_294, value_295, value_296, value_297, value_298, value_299, value_301, value_304, value_320,
        value_322;
    uint32 value_2, value_8, value_11, value_12, value_19, value_20, mad_bit_read_4, value_27, mad_bit_read_7, value_29, value_33, value_34,
        mad_bit_read_8, value_36;
    uint32 value_37, value_38, value_39, value_41, value_43, value_46, value_55, value_59, value_64, value_66, value_67, value_68, value_69,
        value_70;
    uint32 value_71, value_72, value_73, value_74, value_76, value_80, value_82, value_83, value_84, value_85, value_86, value_87, value_88,
        value_90;
    uint32 value_94, value_98, value_102, value_104, value_109, value_112, value_117, value_131, value_132, value_133, value_134, value_135,
        value_136, value_137;
    uint32 mad_bit_length_2, value_138, value_139, value_140, value_141, value_142, value_143, value_144, value_145, value_146, value_147,
        value_148, value_157, value_158;
    uint32 value_159, value_162, value_163, value_164, value_202, value_203, value_206, value_207, value_210, value_214, value_215,
        value_231, value_232, value_235;
    uint32 value_239, value_240, value_245, value_246, value_249, value_250, value_251, value_256, value_257, value_262, value_266,
        value_267, value_274, value_276;
    uint32 value_277, value_290, value_292, value_300, value_302, value_309, value_318, value_319, j;
    int64 value_3, value_5, mad_bit_nextbyte_2, result, value_6, value_9, value_13, value_14, value_16, value_17, value_23, value_24,
        value_25, value_28;
    int64 value_30, value_31, value_35, value_40, value_42, value_44, value_47, value_48, value_49, value_54, value_56, value_57, value_58,
        value_61;
    int64 value_63, value_75, value_77, value_78, value_81, value_89, value_91, value_93, value_95, value_97, value_100, value_103,
        value_106, value_108;
    int64 value_111, value_114, value_116, value_118, value_119, value_121, value_122, value_123, value_124, value_125, value_128,
        value_129, value_149, value_150;
    int64 value_151, value_152, value_154, value_155, value_156, value_165, value_183, value_187, value_188, value_191, value_194,
        value_196, value_198, value_199;
    int64 value_208, value_219, value_220, value_226, value_227, value_229, value_241, value_269, value_293, mad_bit_read_52, value_303,
        value_312, value_313, value_314;
    int64 value_316, value_321, value_323, value_324, value_325, value_326, value_327;
    int64 value_4, value_328;
    BOOL value_7;
    int16 mad_bit_crc_2, value_307, value_308;
    uint8 mad_bit_read_3, value_283, value_285, value_311, value_315;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint64 value_50, value_110, value_126, value_127, value_153, mad_bit_read_47, value_192, value_193, mad_bit_read_48, mad_bit_read_49,
        value_218, value_222, value_243, mad_bit_read_50;
    uint64 value_260, value_270, value_271, mad_bit_read_51, value_286, value_305, value_306;
    char value_51, value_53, mad_bit_read_9, mad_bit_read_10, mad_bit_read_11, mad_bit_read_12, mad_bit_read_13, mad_bit_read_14,
        mad_bit_read_15, mad_bit_read_16, mad_bit_read_17, mad_bit_read_18, mad_bit_read_19, mad_bit_read_24;
    char mad_bit_read_25, mad_bit_read_26, mad_bit_read_27, mad_bit_read_28, mad_bit_read_29, mad_bit_read_30, mad_bit_read_31,
        mad_bit_read_32, mad_bit_read_33, mad_bit_read_34, mad_bit_read_35, mad_bit_read_36, mad_bit_read_37, mad_bit_read_38;
    char mad_bit_read_39, mad_bit_read_40, mad_bit_read_41, mad_bit_read_42, mad_bit_read_43, mad_bit_read_44, mad_bit_read_45,
        mad_bit_read_46, value_160, mad_bit_read_53, value_310, value_317;
    bool value_52, value_65;
    Vec128 vector_1, vector_3;
    Vec256 vector_2, vector_5, vector_6, vector_7;
    int value_189;
    uint16 value_195;
    Vec256 vector_4, vector_8;
    float amount_1;
    void *malloc_thunk_2;
    void *pointer_1;
    uint8 **pointer_2;
    uint8 *mad_bit_read_2;
    char *text_1;
    void *pointer_3;
    void *mad_bit_nextbyte_3;
    uint8 **pointer_4;
    uint8 **pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 **pointer_11;
    char *text_2;
    uint8 *pointer_12;
    uint16 *pointer_13;
    char *text_3;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint16 *pointer_16;
    uint8 *pointer_17;
    int *pointer_18;
    int *pointer_19;
    uint16 *pointer_20;
    int *pointer_21;
    int *pointer_22;
    void *pointer_23;
    uint8 *pointer_24;
    uint8 *pointer_25;
    int *pointer_26;
    int *pointer_27;
    uint64 value_329; // rcx OVERLAPPED
    uint64 value_330;
    uint64 value_331;
    Vec256 vector_9;
    Vec256 vector_10;
    Vec256 vector_11;
    Vec256 vector_12;
    uint8 *pointer_28;
    Vec256 vector_13;
    float *pointer_29;
    int64 value_332;
    int64 value_333;
    int64 value_334;
    uint64 value_335;
    uint64 value_336;
    int32 *pointer_30;
    uint64 value_337;
    uint64 value_338;
    Vec128 vector_14;
    Vec128 vector_15;
    Vec256 vector_16;
    Vec256 vector_17;
    Vec256 vector_18;
    Vec128 vector_19;
    Vec256 vector_20;
    Vec256 vector_21;
    Vec128 vector_22;
    Vec256 vector_23;
    Vec256 vector_24;
    Vec256 vector_25;
    Vec128 vector_26;
    Vec256 vector_27;
    Vec128 vector_28;
    Vec128 vector_29;
    Vec256 vector_30;
    Vec256 vector_31;
    Vec128 vector_32;
    Vec256 vector_33;
    Vec256 vector_34;
    Vec128 vector_35;
    Vec256 vector_36;
    Vec256 vector_37;
    Vec128 vector_38;
    Vec128 vector_39;
    Vec128 vector_40;
    Vec256 vector_41;
    Vec256 vector_42;
    Vec256 vector_43;
    Vec256 vector_44;
    Vec256 vector_45;
    Vec128 vector_46;
    Vec256 vector_47;
    Vec128 vector_48;
    Vec256 vector_49;
    Vec256 vector_50;
    Vec128 vector_51;
    Vec256 vector_52;
    Vec256 vector_53;
    Vec128 vector_54;
    Vec256 vector_55;
    Vec256 vector_56;
    Vec128 vector_57;
    Vec128 vector_58;
    Vec128 vector_59;
    Vec256 vector_60;
    Vec256 vector_61;
    Vec256 vector_62;
    Vec256 vector_63;
    Vec256 vector_64;
    Vec128 vector_65;
    Vec256 vector_66;
    Vec128 vector_67;
    Vec256 vector_68;
    Vec256 vector_69;
    Vec128 vector_70;
    Vec256 vector_71;
    Vec256 vector_72;
    Vec128 vector_73;
    Vec256 vector_74;
    Vec256 vector_75;
    Vec128 vector_76;
    Vec128 vector_77;
    Vec128 vector_78;
    Vec256 vector_79;
    Vec256 vector_80;
    Vec256 vector_81;
    Vec256 vector_82;
    Vec256 vector_83;
    Vec128 vector_84;
    Vec256 vector_85;
    Vec128 vector_86;
    Vec256 vector_87;
    Vec256 vector_88;
    Vec256 vector_89;
    Vec256 vector_90;
    Vec128 vector_91;
    Vec256 vector_92;
    Vec256 vector_93;
    Vec128 vector_94;
    Vec256 vector_95;
    Vec256 vector_96;
    Vec256 vector_97;
    Vec256 vector_98;
    Vec256 vector_99;
    int128 wide_6;
    Vec256 vector_100;
    Vec256 vector_101;
    Vec256 vector_102;
    Vec256 vector_103;
    Vec256 vector_104;
    Vec256 vector_105;
    Vec256 vector_106;
    Vec256 vector_107;
    int128 wide_7;
    Vec256 vector_108;
    Vec256 vector_109;
    Vec256 vector_110;
    Vec256 vector_111;
    Vec256 vector_112;
    Vec256 vector_113;
    Vec256 vector_114;
    Vec256 vector_115;
    int128 wide_8;
    int64 value_339;
    uint32 *pointer_31;
    int64 value_340;
    int64 value_341;
    char *text_4;
    uint8 value_342;
    int value_343;
    int64 value_344;
    int *pointer_32;
    int64 value_345;
    uint8 *pointer_33;
    uint64 value_346;
    int value_347;
    uint32 value_348;
    int64 value_349;
    int64 value_350;
    int64 value_351;
    int64 value_352;
    int64 value_353;
    int64 value_354;
    int64 value_355;
    uint32 *pointer_34;
    int value_356;
    uint32 value_357;
    uint64 value_358;
    uint32 value_359;
    uint32 *pointer_35;
    uint32 value_360;
    int64 value_361;
    int64 value_362;
    uint32 value_363;
    int64 value_364;
    uint32 value_365;
    uint32 value_366;
    uint8 value_367;
    int64 value_368;
    int64 value_369;
    char *text_5;
    int64 value_370;
    Vec256 vector_116;
    Vec256 vector_117;
    Vec256 vector_118;
    Vec256 vector_119;
    Vec256 vector_120;
    Vec256 vector_121;
    Vec256 vector_122;
    Vec256 vector_123;
    Vec256 vector_124;
    char *text_6;
    int value_371;
    int value_372;
    uint32 value_373;
    uint32 value_374;
    uint32 *pointer_36;
    uint32 value_375;
    int64 value_376;
    int64 value_377;
    uint32 value_378;
    int64 value_379;
    uint8 *i;
    int64 value_380;
    int64 value_381;
    uint32 value_382;
    uint32 value_383;
    int64 value_384;
    int64 value_385;
    uint32 value_386;
    int64 value_387;
    int64 value_388;
    int64 value_389;
    int64 value_390;
    Vec256 vector_125;
    int64 value_391;
    Vec128 vector_126;
    int64 value_392;
    Vec256 vector_127;
    int64 value_393;
    Vec128 vector_128;
    uint32 value_394;
    uint32 value_395;
    uint32 value_396;
    int64 value_397;
    int16 value_398;
    uint64 value_399;
    int64 value_400;
    int64 value_401;
    int64 value_402;
    char *text_7;
    int64 value_403;
    Vec256 vector_129;
    Vec256 vector_130;
    Vec256 vector_131;
    Vec256 vector_132;
    Vec256 vector_133;
    Vec256 vector_134;
    Vec256 vector_135;
    Vec256 vector_136;
    char *text_8;
    int64 value_404;
    uint32 value_405;
    char *text_9;
    uint32 value_406;
    int64 value_407;
    int16 value_408;
    int value_409;
    int64 value_410;
    int64 value_411;
    int64 value_412;
    int64 value_413;
    uint64 value_414;
    uint32 *pointer_37;
    int128 wide_9;
    int128 wide_10;
    int128 wide_11;
    int128 wide_12;
    int128 wide_13;
    int128 wide_14;
    int128 wide_15;
    char *text_10;
    int64 value_415;
    Vec256 vector_137;
    Vec256 vector_138;
    Vec256 vector_139;
    char *text_11;
    int64 value_416;
    Vec256 vector_140;
    Vec128 vector_141;
    Vec128 vector_142;
    Vec256 vector_143;
    Vec256 vector_144;
    char *text_12;
    int value_417;
    void *pointer_38;
    uint32 value_418;
    int64 value_419;
    int value_420;
    uint32 value_421;
    int16 value_422;
    uint8 *pointer_39;
    uint8 *pointer_40;
    uint8 value_423;
    int value_424;
    uint32 value_425;
    uint32 value_426;
    uint32 value_427;
    uint32 value_428;
    int value_429;
    int value_430;
    uint32 value_431;
    uint32 value_432;
    uint32 value_433;
    uint32 value_434;
    uint32 value_435;
    uint32 value_436;
    uint32 value_437;
    int value_438;
    int64 value_439;
    uint16 *pointer_41;
    int64 value_440;
    int64 value_441;
    int value_442;
    int value_443;
    uint32 value_444;
    int64 value_445;
    uint64 value_446;
    int *pointer_42;
    uint32 value_447;
    int64 value_448;
    int64 value_449;
    uint8 *pointer_43;
    int value_450;
    int64 value_451;
    uint64 value_452;
    int64 value_453;
    int value_454;
    uint8 *pointer_44;
    int value_455;
    uint32 value_456;
    uint32 value_457;
    char *text_13;
    int *pointer_45;
    uint8 **pointer_46;
    int64 value_458;
    int64 value_459;
    int128 wide_16;
    int mad_bit_length_4;
    int64 value_460;
    int64 value_461;
    uint64 value_462;
    int64 value_463;
    int64 value_464;
    int64 mad_bit_read_54;
    int64 value_465;
    int64 value_466;
    float *pointer_47;
    uint32 mad_bit_read_55;
    int64 value_467;
    int value_468;
    uint64 value_469;
    uint8 **pointer_48;
    Vec256 vector_145;
    int128 wide_17;
    int64 value_470;
    int64 value_471;
    int64 value_472;
    int64 value_473;
    int64 value_474;
    uint32 value_475;
    int value_476;
    int64 value_477;
    uint8 *pointer_49;
    Vec256 vector_146;
    int64 value_478;
    uint32 value_479;
    uint64 buffer_1[3];
    int64 value_480;
    int64 value_481;
    int64 value_482;
    int64 value_483;
    int64 value_484;
    uint8 *pointer_50;
    int64 value_485;
    uint8 **pointer_51;
    uint8 **pointer_52;
    uint8 *pointer_53;
    uint8 buffer_2[20];
    uint32 n;
    int n_4;
    uint8 buffer_3[19];
    uint8 buffer_4[157];
    char value_486;
    Vec256 src;
    int128 wide_18;
    uint8 buffer_5[28];
    int value_487;
    int value_488;
    int value_489;
    int value_490;
    int value_491;
    Vec256 vector_147;
    int value_492;
    int value_493;
    int value_494;
    int value_495;
    Vec256 vector_148;
    uint8 *buffer_6[18];
    uint8 buffer_7[172];
    char value_496;
    uint32 buffer_8[594];

    // Never set in the original either: leftovers of the registers.
    value_330 = 0;
    value_335 = 0;
    mad_bit_init(buffer_2, AT(uint64, arg_1, 8));
    if (!AT(uint64, arg_1, 96) && (malloc_thunk_2 = malloc_thunk(0xA07u), (AT(uint64, arg_1, 96) = malloc_thunk_2) == 0) ||
        !AT(uint64, arg_2, 9280) && (pointer_1 = calloc(0x480u, 4u), (AT(uint64, arg_2, 9280) = pointer_1) == 0)) {
        AT(uint32, arg_1, 112) = 49;
        return 0xFFFFFFFFLL;
    }
    value_1 = AT(uint32, arg_2, 4);
    value_2 = 32;
    value_3 = AT(uint64, arg_1, 48);
    value_461 = arg_2;
    LOW32(value_472) = value_1;
    value_4 = value_1 != 0;
    if (!value_1)
        value_2 = 17;
    pointer_2 = (uint8 **)(arg_1 + 56);
    value_5 = 8 * value_4 + 9;
    if ((AT(uint32, arg_2, 32) & 0x1000) == 0)
        value_5 = value_2;
    mad_bit_nextbyte_2 = mad_bit_nextbyte(pointer_2);
    if (value_3 - mad_bit_nextbyte_2 < value_5) {
        AT(uint32, arg_1, 112) = 561;
        AT(uint32, arg_1, 104) = 0;
        return 0xFFFFFFFFLL;
    }
    value_464 = arg_1;
    value_6 = value_461;
    value_7 = value_4 + 1;
    LOW8(mad_bit_nextbyte_2) = 1;
    value_454 = 0;
    value_8 = value_7;
    LOW32(value_460) = mad_bit_nextbyte_2;
    if ((AT(uint8, value_461, 32) & 0x10) != 0) {
        value_9 = value_464;
        mad_bit_crc_2 = mad_bit_crc(*(uint8 **)(value_464 + 56), AT(uint64, value_464, 64), 8 * (int)value_5, AT(uint16, value_461, 28));
        AT(uint16, value_461, 28) = mad_bit_crc_2;
        if (mad_bit_crc_2 == AT(uint16, value_6, 30)) {
            value_8 = value_7;
        } else {
            value_8 = value_7;
            if ((AT(uint8, value_6, 56) & 1) == 0) {
                AT(uint32, value_9, 112) = 513;
                value_454 = -1;
                LOW32(value_460) = 0;
            }
        }
    }
    value_10 = AT(uint32, value_6, 32);
    value_11 = value_8;
    value_12 = 2 * ((uint32)value_472 == 0) + 3;
    if ((value_10 & 0x1000) != 0)
        value_12 = value_8;
    n = mad_bit_read(pointer_2, ((value_10 & 0x1000) == 0) | 8u);
    LOW32(value_466) = value_12;
    n_4 = mad_bit_read(pointer_2, value_12);
    value_422 = value_10;
    value_474 = value_11;
    if ((value_10 & 0x1000) != 0) {
        value_14 = 1;
        LOW32(vector_145.m256_f32[0]) = 9;
        value_425 = 2;
    } else {
        value_13 = 0;
        do
            buffer_3[value_13++] = mad_bit_read(pointer_2, 4u);
        while (value_11 != value_13);
        value_14 = 2;
        LOW32(vector_145.m256_f32[0]) = 4;
        value_425 = 3;
    }
    value_440 = value_14;
    mad_bit_read_2 = buffer_4;
    value_15 = 0;
    value_472 = 0;
    value_16 = 0;
    do {
        value_17 = 0;
        value_448 = value_16;
        mad_bit_read_54 = (int64)mad_bit_read_2;
        do {
            value_18 = value_15;
            *(uint16 *)(mad_bit_read_2 - 17) = mad_bit_read(pointer_2, 0xCu);
            *(uint16 *)(mad_bit_read_2 - 15) = mad_bit_read(pointer_2, 9u);
            value_19 = LOW32(vector_145.m256_f32[0]);
            *(uint16 *)(mad_bit_read_2 - 13) = mad_bit_read(pointer_2, 8u);
            *(uint16 *)(mad_bit_read_2 - 11) = mad_bit_read(pointer_2, value_19);
            value_20 = *(uint16 *)(mad_bit_read_2 - 15);
            if (!value_15)
                value_15 = 562;
            value_21 = *(uint16 *)(mad_bit_read_2 - 17);
            *(mad_bit_read_2 - 9) = 0;
            value_455 = value_21;
            if (value_20 < 0x121)
                value_15 = value_18;
            if (mad_bit_read(pointer_2, 1u)) {
                mad_bit_read_3 = mad_bit_read(pointer_2, 2u);
                *(mad_bit_read_2 - 8) = mad_bit_read_3;
                if (!(value_15 | mad_bit_read_3))
                    value_15 = 563;
                if ((value_422 & 0x1000) == 0 && mad_bit_read_3 == 2) {
                    value_22 = value_15;
                    if (!value_15)
                        value_22 = 564;
                    if (buffer_3[value_17])
                        value_15 = value_22;
                }
                *(uint16 *)(mad_bit_read_2 - 1) = 9223;
                if (mad_bit_read(pointer_2, 1u)) {
                    *(mad_bit_read_2 - 9) |= 8u;
                } else if (*(mad_bit_read_2 - 8) == 2) {
                    *(mad_bit_read_2 - 1) = 8;
                }
                *(mad_bit_read_2 - 7) = mad_bit_read(pointer_2, 5u);
                *(mad_bit_read_2 - 6) = mad_bit_read(pointer_2, 5u);
                *(mad_bit_read_2 - 4) = mad_bit_read(pointer_2, 3u);
                *(mad_bit_read_2 - 3) = mad_bit_read(pointer_2, 3u);
                *(mad_bit_read_2 - 2) = mad_bit_read(pointer_2, 3u);
            } else {
                *(mad_bit_read_2 - 8) = 0;
                *(mad_bit_read_2 - 7) = mad_bit_read(pointer_2, 5u);
                *(mad_bit_read_2 - 6) = mad_bit_read(pointer_2, 5u);
                *(mad_bit_read_2 - 5) = mad_bit_read(pointer_2, 5u);
                *(mad_bit_read_2 - 1) = mad_bit_read(pointer_2, 4u);
                *mad_bit_read_2 = mad_bit_read(pointer_2, 3u);
            }
            value_472 = (uint32)(value_455 + value_472);
            *(mad_bit_read_2 - 9) |= mad_bit_read(pointer_2, value_425);
            ++value_17;
            mad_bit_read_2 += 58;
        } while (value_474 != value_17);
        value_16 = value_448 + 1;
        mad_bit_read_2 = (uint8 *)(mad_bit_read_54 + 116);
    } while (value_448 + 1 != value_440);
    value_23 = value_464;
    if (!((value_15 == 0) | (uint8)value_460 ^ 1)) {
        AT(uint32, value_464, 112) = value_15;
        value_454 = -1;
    }
    LOW32(value_24) = value_466;
    value_25 = value_461;
    HIGH32(value_24) = n_4;
    AT(uint64, value_461, 32) |= value_24;
    mad_bit_init(buffer_6, AT(uint64, value_23, 48));
    mad_bit_read_4 = 0;
    if ((uint32)mad_bit_length(buffer_6, buffer_2) >= 0x39) {
        mad_bit_read_5 = mad_bit_read(buffer_6, 0x20u);
        mad_bit_read_4 = 0;
        if ((mad_bit_read_5 & 0xFFE60000) == 0xFFE20000) {
            if ((mad_bit_read_5 & 0x10000) == 0) {
                mad_bit_read_6 = mad_bit_read_5;
                mad_bit_skip(buffer_6, 0x10u);
                mad_bit_read_5 = mad_bit_read_6;
            }
            mad_bit_read_4 = mad_bit_read(buffer_6, 9 - (uint32)((mad_bit_read_5 & 0x80000) == 0));
        }
    }
    value_26 = AT(uint32, value_23, 48);
    value_27 = value_26 - mad_bit_nextbyte(pointer_2);
    mad_bit_read_7 = 0;
    if (mad_bit_read_4 <= n + value_27)
        mad_bit_read_7 = mad_bit_read_4;
    value_28 = n + value_27 - mad_bit_read_7;
    mad_bit_read_55 = mad_bit_read_7;
    if ((uint32)(value_28 - 2560) <= 0xFFFFF5F7) {
        AT(uint32, value_23, 112) = 257;
        AT(uint32, value_23, 24) = 0;
        return 0xFFFFFFFFLL;
    }
    value_29 = value_27;
    if (n) {
        value_30 = value_464;
        value_31 = AT(uint32, value_464, 104);
        if (n > (uint32)value_31) {
            value_32 = -1;
            if (!value_454) {
                value_419 = value_464;
                mad_bit_read_8 = mad_bit_read_55;
                value_33 = value_29;
                AT(uint32, value_464, 112) = 565;
                value_35 = value_419;
                value_36 = mad_bit_read_8 - value_33;
                if (mad_bit_read_8 > value_33)
                    goto LABEL_67;
            LABEL_661:
                value_421 = value_32;
                memcpy(*(void **)(value_35 + 96), (void *)(AT(uint64, value_35, 48) - mad_bit_read_8), mad_bit_read_8);
                result = value_421;
                AT(uint32, value_35, 104) = mad_bit_read_8;
                return result;
            }
            value_33 = value_29;
        LABEL_66:
            mad_bit_read_8 = mad_bit_read_55;
            value_35 = value_464;
            value_36 = mad_bit_read_55 - value_33;
            if (mad_bit_read_55 <= value_33)
                goto LABEL_661;
            goto LABEL_67;
        }
        text_1 = *(char **)(value_464 + 96);
        value_470 = value_28;
        memmove(text_1, &text_1[value_31 - n], n);
        AT(uint32, value_464, 104) = n;
        mad_bit_init(&wide_16, AT(uint64, value_30, 96));
        value_28 = value_470;
        value_34 = 0;
        if ((uint32)value_470 > n) {
            pointer_3 = (void *)(AT(uint64, value_464, 96) + AT(uint32, value_464, 104));
            mad_bit_nextbyte_3 = (void *)mad_bit_nextbyte(pointer_2);
            value_34 = value_470 - n;
            memcpy(pointer_3, mad_bit_nextbyte_3, (uint32)value_470 - n);
            value_28 = value_470;
            AT(uint32, value_464, 104) += value_34;
        }
    } else {
        value_34 = n + value_27 - mad_bit_read_7;
        wide_16 = *(uint128 *)pointer_2;
        AT(uint32, value_464, 104) = 0;
    }
    value_32 = -1;
    value_33 = value_29 - value_34;
    if (value_454)
        goto LABEL_66;
    value_42 = (uint32)(8 * value_28);
    value_470 = value_28;
    value_43 = AT(uint32, value_25, 32);
    *(uint64 *)&wide_1 = 189812531;
    *((uint64 *)&wide_1 + 1) = 189812531;
    *(uint64 *)&wide_2 = 189812531;
    *((uint64 *)&wide_2 + 1) = 189812531;
    value_485 = value_29 - value_34;
    value_44 = value_25;
    value_476 = value_42;
    value_465 = value_42;
    value_481 = value_25 + 2244;
    value_45 = (value_43 >> 14) & 1;
    value_475 = value_43;
    value_46 = AT(uint32, value_25, 24) << ((value_43 & 0x4000) != 0);
    *(uint128 *)vector_148.m256_f32 = wide_1;
    *(uint128 *)&vector_148.m256_f32[4] = wide_2;
    *(uint64 *)&wide_1 = 0x8000000;
    *((uint64 *)&wide_1 + 1) = 0x8000000;
    *(uint64 *)&wide_2 = 0x8000000;
    *((uint64 *)&wide_2 + 1) = 0x8000000;
    value_47 = 0;
    value_48 = 3LL * (((value_46 >> 7) & 0xF) + ((value_46 & 0x8000) != 0) + 3 * value_45 - 8);
    pointer_4 = (uint8 **)(&mp3_pointer_a3a6f0 + value_48 + 2);
    pointer_5 = (uint8 **)(&mp3_pointer_a3a6f0 + value_48 + 1);
    pointer_6 = (uint8 *)*(&mp3_pointer_a3a6f0 + value_48);
    pointer_52 = pointer_4;
    pointer_51 = pointer_5;
    value_482 = -144LL - (uint64)buffer_6;
    *(uint128 *)vector_146.m256_f32 = wide_1;
    *(uint128 *)&vector_146.m256_f32[4] = wide_2;
    pointer_53 = pointer_6;
    LOW32(pointer_6) = value_25 + 1212;
    value_480 = value_25 + 1212;
    LOW8(pointer_6) = 1;
    value_468 = (int)pointer_6;
    do {
        value_483 = value_47;
        mad_bit_read_54 = (int64)buffer_6;
        pointer_7 = &buffer_3[116 * value_47 + 2];
        pointer_8 = &buffer_4[116 * value_47 + 1];
        pointer_9 = &buffer_4[116 * value_47 + 65];
        value_49 = 0;
        pointer_44 = pointer_7;
        value_484 = -116 * value_47 - (uint64)&n - 10;
        do {
            value_50 = 58 * value_49;
            pointer_49 = pointer_9;
            value_51 = pointer_7[58 * value_49 + 9];
            pointer_10 = pointer_53;
            buffer_1[value_49] = pointer_53;
            if (value_51 == 2) {
                pointer_11 = pointer_52;
                if ((pointer_7[value_50 + 8] & 8) == 0)
                    pointer_11 = pointer_51;
                pointer_10 = *pointer_11;
                buffer_1[value_49] = *pointer_11;
            }
            value_52 = (AT(uint8, value_44, 33) & 0x10) == 0;
            *(uint64 *)vector_145.m256_f32 = pointer_8;
            value_473 = value_49;
            pointer_39 = pointer_10;
            value_458 = 58 * value_49;
            pointer_41 = (uint16 *)&pointer_7[value_50];
            if (!value_52) {
                value_62 = AT(uint32, value_44, 8);
                text_2 = &value_486;
                if (!value_49)
                    text_2 = 0;
                *(uint128 *)src.m256_f32 = wide_16;
                if (value_51 == 2)
                    value_63 = 2LL - ((pointer_7[value_50 + 8] & 8) == 0);
                else
                    value_63 = 0;
                value_72 = *(uint16 *)&pointer_7[value_50 + 6];
                if (value_49 && (value_62 & 1) != 0) {
                    value_73 = value_72 >> 1;
                    if (value_72 > 0x167) {
                        if (value_72 > 0x1E7) {
                            value_108 = value_73 - 244;
                            value_109 = value_73 - 244;
                            value_76 = 0;
                            value_50 = (uint64)(2863311531LL * value_108) >> 33;
                            value_75 = value_109 - 3 * (uint32)value_50;
                            value_77 = 5;
                        } else {
                            value_84 = value_73 - 180;
                            value_76 = (value_72 >> 1) & 3;
                            LOW32(value_50) = (value_84 >> 4) & 3;
                            value_75 = (value_84 >> 2) & 3;
                            value_77 = 4;
                        }
                    } else {
                        LOW32(value_50) = *(uint16 *)&pointer_7[value_50 + 6] / 0x48u;
                        value_74 = (uint8)value_73 % 0x24u;
                        value_75 = (43 * value_74) >> 8;
                        value_76 = (uint8)(value_74 - 6 * ((uint16)(43 * value_74) >> 8));
                        value_77 = 3;
                    }
                    value_429 = value_465;
                    text_13 = text_2;
                    value_444 = value_76;
                    text_3 = (char *)&mp3_data_3486cd0 + 12 * value_77;
                    value_110 = (uint8)text_3[4 * value_63];
                    if (text_3[4 * value_63]) {
                        value_467 = (int64)text_3;
                        value_460 = value_63;
                        value_111 = 0;
                        value_466 = value_75;
                        value_112 = value_50 + value_465;
                        value_429 = value_465 - value_110 * value_50;
                        do {
                            value_112 -= value_50;
                            if (value_112 < (uint32)value_50)
                                goto LABEL_164;
                            mad_bit_read_20 = mad_bit_read((uint8 **)&wide_16, value_50);
                            text_2 = text_13;
                            *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_111) = mad_bit_read_20;
                            text_13[value_111++ + 18] = (mad_bit_read_20 ^ (-1 << value_50)) == -1;
                        } while (value_110 != value_111);
                        value_63 = value_460;
                        value_76 = value_444;
                        LOW32(value_75) = value_466;
                        text_3 = (char *)value_467;
                    }
                    pointer_14 = (uint8 *)&text_3[4 * value_63];
                    value_113 = pointer_14[1];
                    value_460 = (int64)pointer_14;
                    if (value_113) {
                        value_114 = (uint32)value_110;
                        value_115 = value_113 * value_75;
                        value_116 = (uint32)(value_110 + value_113);
                        value_117 = value_75 + value_429;
                        value_429 -= value_115;
                        while (1) {
                            value_117 -= value_75;
                            if (value_117 < (uint32)value_75)
                                break;
                            mad_bit_read_21 = mad_bit_read((uint8 **)&wide_16, value_75);
                            text_2 = text_13;
                            *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_114) = mad_bit_read_21;
                            text_13[value_114++ + 18] = (mad_bit_read_21 ^ (-1 << value_75)) == -1;
                            if (value_116 == value_114) {
                                value_76 = value_444;
                                pointer_14 = (uint8 *)value_460;
                                LOW32(value_110) = value_116;
                                goto LABEL_150;
                            }
                        }
                        value_60 = 564;
                    } else {
                    LABEL_150:
                        value_50 = 58 * value_49;
                        if (!pointer_14[2])
                            goto LABEL_155;
                        value_118 = (uint32)value_110 + pointer_14[2];
                        value_119 = (uint32)value_110;
                        value_120 = -1 << value_76;
                        value_430 = value_76 + value_429;
                        while (value_430 - value_76 >= value_76) {
                            value_430 -= value_76;
                            mad_bit_read_22 = mad_bit_read((uint8 **)&wide_16, value_76);
                            text_2 = text_13;
                            value_76 = value_444;
                            *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_119) = mad_bit_read_22;
                            text_13[value_119++ + 18] = (mad_bit_read_22 ^ value_120) == -1;
                            value_50 = 58 * value_49;
                            if (value_118 == value_119) {
                                pointer_14 = (uint8 *)value_460;
                                LOW32(value_110) = value_118;
                            LABEL_155:
                                if (pointer_14[3]) {
                                    value_121 = *(uint64 *)vector_145.m256_f32;
                                    value_122 = (uint32)value_110 + pointer_14[3];
                                    value_123 = (uint32)value_110;
                                    do {
                                        mad_bit_read_23 = mad_bit_read((uint8 **)&wide_16, 0);
                                        text_2 = text_13;
                                        AT(uint8, value_121, value_123) = mad_bit_read_23;
                                        text_13[value_123++ + 18] = mad_bit_read_23 == 0;
                                    } while (value_122 != value_123);
                                    value_50 = 58 * value_49;
                                    LOW32(value_110) = value_122;
                                }
                                pointer_7 = pointer_44;
                                value_124 = *(uint64 *)vector_145.m256_f32;
                                pointer_10 = pointer_39;
                                if ((uint32)value_110 >= 0x27)
                                    goto LABEL_225;
                                value_125 = (uint32)value_110;
                                value_126 = 39LL - (uint32)value_110;
                                if (value_126 < 0x10) {
                                    value_110 = (uint32)value_110;
                                } else if ((uint64)&text_2[value_484 - 58 * value_473] < 0x80) {
                                    value_110 = (uint32)value_110;
                                } else if (value_126 >= 0x80) {
                                    value_150 = (int64)&text_2[(uint32)value_110 + 114];
                                    value_151 = 0;
                                    value_127 = value_126 & 0xFFFFFFFFFFFFFF80LL;
                                    pointer_15 = &pointer_49[value_125];
                                    do {
                                        *(uint128 *)&pointer_15[value_151 - 64] = 0u;
                                        *(uint128 *)&pointer_15[value_151 - 48] = 0u;
                                        *(uint128 *)&pointer_15[value_151 - 32] = 0u;
                                        *(uint128 *)&pointer_15[value_151 - 16] = 0u;
                                        *(uint128 *)&pointer_15[value_151] = 0u;
                                        *(uint128 *)&pointer_15[value_151 + 16] = 0u;
                                        *(uint128 *)&pointer_15[value_151 + 32] = 0u;
                                        *(uint128 *)&pointer_15[value_151 + 48] = 0u;
                                        *(uint128 *)(value_150 + value_151 - 96) = 0u;
                                        *(uint128 *)(value_150 + value_151 - 96 + 16) = 0u;
                                        *(uint128 *)(value_150 + value_151 - 64) = 0u;
                                        *(uint128 *)(value_150 + value_151 - 64 + 16) = 0u;
                                        *(uint128 *)(value_150 + value_151 - 32) = 0u;
                                        *(uint128 *)(value_150 + value_151 - 32 + 16) = 0u;
                                        AT(uint128, value_150, value_151) = 0u;
                                        *(uint128 *)(value_150 + value_151 + 16) = 0u;
                                        value_151 += 128;
                                    } while (value_127 != value_151);
                                    if (value_126 == value_127)
                                        goto LABEL_225;
                                    if ((value_126 & 0x70) != 0)
                                        goto LABEL_219;
                                    value_110 = value_125 | value_127;
                                } else {
                                    value_127 = 0;
                                LABEL_219:
                                    value_152 = 0;
                                    value_110 = (value_126 & 0xFFFFFFFFFFFFFFF0LL) + value_125;
                                    value_153 = (value_126 & 0xFFFFFFFFFFFFFFF0LL) - value_127;
                                    value_154 = value_125 + value_127;
                                    value_155 = value_124 + value_154;
                                    value_156 = (int64)&text_2[value_154 + 18];
                                    do {
                                        AT(uint128, value_155, value_152) = 0u;
                                        AT(uint128, value_156, value_152) = 0u;
                                        value_152 += 16;
                                    } while (value_153 != value_152);
                                    if (value_126 == (value_126 & 0xFFFFFFFFFFFFFFF0LL)) {
                                    LABEL_225:
                                        mad_bit_length_2 = mad_bit_length(&src, &wide_16);
                                        pointer_13 = pointer_41;
                                        goto LABEL_226;
                                    }
                                }
                                do {
                                    AT(uint8, value_124, value_110) = 0;
                                    text_2[value_110++ + 18] = 0;
                                } while (value_110 != 39);
                                goto LABEL_225;
                            }
                        }
                        value_60 = 564;
                    }
                } else {
                    if (value_72 > 0x18F) {
                        if (value_72 > 0x1F3) {
                            value_89 = value_72 - 500;
                            value_90 = value_72 - 500;
                            value_80 = 0;
                            pointer_7[value_458 + 8] |= 4u;
                            value_50 = (uint64)(2863311531LL * value_89) >> 33;
                            value_78 = value_90 - 3 * (uint32)value_50;
                            pointer_12 = (char *)&mp3_data_3486cd0 + 4 * value_63 + 24;
                            value_457 = 0;
                        } else {
                            value_81 = value_72 - 400;
                            value_82 = value_72 - 400;
                            value_457 = value_72 & 3;
                            pointer_12 = (char *)&mp3_data_3486cd0 + 4 * value_63 + 12;
                            value_80 = 0;
                            value_50 = (uint64)(3435973837LL * value_81) >> 36;
                            value_78 = (value_82 >> 2) - 5 * (value_82 / 0x14);
                        }
                    } else {
                        LOW32(value_50) = *(uint16 *)&pointer_7[value_50 + 6] / 0x50u;
                        value_78 = (uint8)(value_72 >> 4) % 5u;
                        value_79 = (value_72 >> 2) & 3;
                        value_80 = value_72 & 3;
                        value_457 = value_79;
                        pointer_12 = (char *)&mp3_data_3486cd0 + 4 * value_63;
                    }
                    value_91 = (uint8)*pointer_12;
                    value_428 = value_80;
                    pointer_43 = pointer_12;
                    value_92 = value_465;
                    if (!*pointer_12) {
                    LABEL_129:
                        value_96 = (uint8)pointer_12[1];
                        if (pointer_12[1]) {
                            value_97 = (uint32)value_91;
                            value_98 = value_78 + value_92;
                            value_99 = value_96 * value_78;
                            value_100 = (uint32)(value_91 + value_96);
                            value_443 = value_92 - value_99;
                            do {
                                value_98 -= value_78;
                                if (value_98 < (uint32)value_78)
                                    goto LABEL_164;
                                mad_bit_read_18 = mad_bit_read((uint8 **)&wide_16, value_78);
                                *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_97++) = mad_bit_read_18;
                                pointer_7 = pointer_44;
                            } while (value_100 != value_97);
                            value_92 = value_443;
                            pointer_12 = pointer_43;
                            LOW32(value_91) = value_100;
                        }
                        value_101 = (uint8)pointer_12[2];
                        if (pointer_12[2]) {
                            value_102 = value_457;
                            value_103 = (uint32)value_91;
                            value_104 = value_457 + value_92;
                            value_105 = value_101 * value_457;
                            value_106 = (uint32)(value_91 + value_101);
                            value_107 = value_92 - value_105;
                            do {
                                value_104 -= value_102;
                                if (value_104 < value_102)
                                    goto LABEL_164;
                                mad_bit_read_19 = mad_bit_read((uint8 **)&wide_16, value_457);
                                value_102 = value_457;
                                *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_103++) = mad_bit_read_19;
                                pointer_7 = pointer_44;
                            } while (value_106 != value_103);
                            pointer_12 = pointer_43;
                            LOW32(value_91) = value_106;
                        } else {
                            value_107 = value_92;
                        }
                        if (pointer_12[3]) {
                            value_128 = (uint32)value_91 + (uint8)pointer_12[3];
                            value_129 = (uint32)value_91;
                            value_130 = value_80 + value_107;
                            do {
                                if (value_130 - value_80 < value_80)
                                    goto LABEL_164;
                                value_130 -= value_80;
                                mad_bit_read_25 = mad_bit_read((uint8 **)&wide_16, value_80);
                                value_80 = value_428;
                                *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_129++) = mad_bit_read_25;
                                pointer_7 = pointer_44;
                            } while (value_128 != value_129);
                            LOW32(value_91) = value_128;
                        }
                        pointer_10 = pointer_39;
                        value_50 = 58 * value_49;
                        if ((uint32)value_91 < 0x27)
                            memset((char *)pointer_41 + (uint32)value_91 + 18, 0, (uint32)(38 - value_91) + 1LL);
                        goto LABEL_225;
                    }
                    value_93 = 0;
                    value_460 = value_78;
                    value_94 = value_50 + value_465;
                    value_442 = value_465 - value_91 * value_50;
                    while (1) {
                        value_94 -= value_50;
                        if (value_94 < (uint32)value_50)
                            break;
                        value_95 = value_91;
                        mad_bit_read_17 = mad_bit_read((uint8 **)&wide_16, value_50);
                        value_91 = value_95;
                        *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_93++) = mad_bit_read_17;
                        pointer_7 = pointer_44;
                        if (value_95 == value_93) {
                            value_92 = value_442;
                            pointer_12 = pointer_43;
                            LOW32(value_78) = value_460;
                            goto LABEL_129;
                        }
                    }
                LABEL_164:
                    value_60 = 564;
                }
            LABEL_659:
                AT(uint32, value_464, 112) = value_60;
                value_32 = -1;
                goto LABEL_660;
            }
            value_53 = 0;
            if ((value_468 & 1) == 0)
                value_53 = buffer_3[value_49];
            value_54 = *(uint16 *)&pointer_7[value_50 + 6];
            value_55 = mp3_data_ae9d20[2 * value_54];
            LOW32(value_54) = mp3_data_ae9d20[2 * value_54 + 1];
            *(uint128 *)src.m256_f32 = wide_16;
            value_456 = value_54;
            if (value_51 == 2) {
                value_56 = (uint32)((pointer_7[value_50 + 8] & 8) == 0) + 16;
                value_57 = 0;
                value_58 = value_56 + 1;
                value_441 = value_56;
                value_59 = value_465 + value_55;
                value_449 = value_56 | 2;
                value_426 = value_465 + value_55 * ~(uint32)value_56;
                do {
                    value_59 -= value_55;
                    value_60 = 564;
                    if (value_59 < value_55) {
                        pointer_10 = pointer_39;
                        value_50 = 58 * value_49;
                        goto LABEL_107;
                    }
                    mad_bit_read_9 = mad_bit_read((uint8 **)&wide_16, value_55);
                    *(uint8 *)(*(uint64 *)vector_145.m256_f32 + value_57++) = mad_bit_read_9;
                    value_61 = value_57;
                } while ((uint32)value_58 != (uint32)value_57);
                if (value_426 < value_456) {
                LABEL_86:
                    pointer_10 = pointer_39;
                    value_50 = 58 * value_49;
                    goto LABEL_189;
                }
                mad_bit_read_24 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_13 = pointer_41;
                value_50 = 58 * value_49;
                *((uint8 *)pointer_41 + value_58 + 18) = mad_bit_read_24;
                if (value_426 - value_456 < value_456) {
                    pointer_10 = pointer_39;
                    goto LABEL_190;
                }
                mad_bit_read_31 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_138 = value_426 - value_456 - value_456;
                pointer_13 = pointer_41;
                pointer_10 = pointer_39;
                value_65 = value_138 < value_456;
                value_139 = value_138 - value_456;
                *((uint8 *)pointer_41 + value_449 + 18) = mad_bit_read_31;
                if (value_65)
                    goto LABEL_190;
                value_432 = value_139;
                mad_bit_read_32 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_13 = pointer_41;
                *((uint8 *)pointer_41 + value_441 + 21) = mad_bit_read_32;
                if (value_432 < value_456)
                    goto LABEL_190;
                value_433 = value_432 - value_456;
                mad_bit_read_33 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_13 = pointer_41;
                *((uint8 *)pointer_41 + value_441 + 22) = mad_bit_read_33;
                if (value_433 < value_456)
                    goto LABEL_190;
                value_434 = value_433 - value_456;
                mad_bit_read_34 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_13 = pointer_41;
                *((uint8 *)pointer_41 + value_441 + 23) = mad_bit_read_34;
                if (value_434 < value_456)
                    goto LABEL_190;
                value_435 = value_434 - value_456;
                mad_bit_read_35 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_435 < value_456;
                value_436 = value_435 - value_456;
                pointer_13 = pointer_41;
                *((uint8 *)pointer_41 + value_441 + 24) = mad_bit_read_35;
                if (value_65)
                    goto LABEL_190;
                mad_bit_read_36 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_436 < value_456;
                value_437 = value_436 - value_456;
                *((uint8 *)pointer_41 + value_441 + 25) = mad_bit_read_36;
                if (value_65)
                    goto LABEL_189;
                value_140 = value_437 - value_456;
                *((uint8 *)pointer_41 + value_441 + 26) = mad_bit_read((uint8 **)&wide_16, value_456);
                if (value_437 < value_456)
                    goto LABEL_86;
                mad_bit_read_37 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_140 < value_456;
                value_141 = value_140 - value_456;
                *((uint8 *)pointer_41 + value_441 + 27) = mad_bit_read_37;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_38 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_141 < value_456;
                value_142 = value_141 - value_456;
                *((uint8 *)pointer_41 + value_441 + 28) = mad_bit_read_38;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_39 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_142 < value_456;
                value_143 = value_142 - value_456;
                *((uint8 *)pointer_41 + value_441 + 29) = mad_bit_read_39;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_40 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_143 < value_456;
                value_144 = value_143 - value_456;
                *((uint8 *)pointer_41 + value_441 + 30) = mad_bit_read_40;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_41 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_144 < value_456;
                value_145 = value_144 - value_456;
                *((uint8 *)pointer_41 + value_441 + 31) = mad_bit_read_41;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_42 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_145 < value_456;
                value_146 = value_145 - value_456;
                *((uint8 *)pointer_41 + value_441 + 32) = mad_bit_read_42;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_43 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_146 < value_456;
                value_147 = value_146 - value_456;
                *((uint8 *)pointer_41 + value_441 + 33) = mad_bit_read_43;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_44 = mad_bit_read((uint8 **)&wide_16, value_456);
                value_65 = value_147 < value_456;
                value_148 = value_147 - value_456;
                *((uint8 *)pointer_41 + value_441 + 34) = mad_bit_read_44;
                if (value_65)
                    goto LABEL_86;
                mad_bit_read_45 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_13 = pointer_41;
                value_50 = 58 * value_49;
                value_60 = 564;
                *((uint8 *)pointer_41 + value_441 + 35) = mad_bit_read_45;
                value_65 = value_148 < value_456;
                pointer_10 = pointer_39;
                if (!value_65) {
                    *((uint8 *)pointer_13 + value_441 + 36) = mad_bit_read((uint8 **)&wide_16, value_456);
                    value_149 = *(uint64 *)vector_145.m256_f32;
                    *(uint16 *)(*(uint64 *)vector_145.m256_f32 + value_61 + 18) = 0;
                    *(uint8 *)(value_149 + value_61 + 20) = 0;
                    goto LABEL_212;
                }
                goto LABEL_191;
            }
            if ((value_53 & 8) != 0) {
                *(uint32 *)&pointer_7[58 * value_49 + 18] = *(uint32 *)&buffer_4[58 * value_49 + 1];
                pointer_7[58 * value_49 + 22] = buffer_4[58 * value_49 + 5];
                mad_bit_read_14 = buffer_4[58 * value_49 + 6];
                value_71 = value_465;
            } else {
                value_60 = 564;
                value_64 = value_465 - value_55;
                if ((uint32)value_465 < value_55)
                    goto LABEL_107;
                mad_bit_read_10 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_64 < value_55;
                value_66 = value_64 - value_55;
                pointer_44[value_50 + 18] = mad_bit_read_10;
                if (value_65)
                    goto LABEL_188;
                mad_bit_read_11 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_66 < value_55;
                value_67 = value_66 - value_55;
                pointer_44[value_50 + 19] = mad_bit_read_11;
                if (value_65)
                    goto LABEL_188;
                mad_bit_read_12 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_67 < value_55;
                value_68 = value_67 - value_55;
                pointer_44[value_50 + 20] = mad_bit_read_12;
                if (value_65)
                    goto LABEL_188;
                mad_bit_read_13 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_68 < value_55;
                value_69 = value_68 - value_55;
                pointer_44[value_50 + 21] = mad_bit_read_13;
                if (value_65)
                    goto LABEL_188;
                pointer_44[value_50 + 22] = mad_bit_read((uint8 **)&wide_16, value_55);
                if (value_69 < value_55)
                    goto LABEL_188;
                value_70 = value_465 - 6 * value_55;
                mad_bit_read_14 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_71 = value_70;
                pointer_7 = pointer_44;
            }
            pointer_7[value_50 + 23] = mad_bit_read_14;
            if ((value_53 & 4) != 0) {
                *(uint32 *)&pointer_7[58 * value_49 + 24] = *(uint32 *)&buffer_4[58 * value_49 + 7];
                pointer_7[58 * value_49 + 28] = buffer_4[58 * value_49 + 11];
                if ((value_53 & 2) != 0)
                    goto LABEL_182;
            } else {
                value_60 = 564;
                value_83 = value_71 - value_55;
                if (value_71 < value_55) {
                    pointer_10 = pointer_39;
                    goto LABEL_107;
                }
                value_431 = value_71;
                mad_bit_read_26 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_83 < value_55;
                value_131 = value_83 - value_55;
                pointer_44[value_50 + 24] = mad_bit_read_26;
                if (value_65)
                    goto LABEL_188;
                mad_bit_read_27 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_131 < value_55;
                value_132 = value_131 - value_55;
                pointer_44[value_50 + 25] = mad_bit_read_27;
                if (value_65)
                    goto LABEL_188;
                mad_bit_read_28 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_65 = value_132 < value_55;
                value_133 = value_132 - value_55;
                pointer_44[value_50 + 26] = mad_bit_read_28;
                if (value_65)
                    goto LABEL_188;
                pointer_44[value_50 + 27] = mad_bit_read((uint8 **)&wide_16, value_55);
                if (value_133 < value_55)
                    goto LABEL_188;
                mad_bit_read_29 = mad_bit_read((uint8 **)&wide_16, value_55);
                value_71 = value_431 - 5 * value_55;
                pointer_7 = pointer_44;
                pointer_10 = pointer_39;
                pointer_44[value_50 + 28] = mad_bit_read_29;
                if ((value_53 & 2) != 0) {
                LABEL_182:
                    *(uint32 *)&pointer_7[58 * value_49 + 29] = *(uint32 *)&buffer_4[58 * value_49 + 12];
                    mad_bit_read_16 = buffer_4[58 * value_49 + 16];
                    goto LABEL_183;
                }
            }
            value_60 = 564;
            value_85 = value_71 - value_456;
            if (value_71 < value_456)
                goto LABEL_107;
            value_427 = value_71;
            mad_bit_read_15 = mad_bit_read((uint8 **)&wide_16, value_456);
            pointer_7 = pointer_44;
            value_65 = value_85 < value_456;
            value_86 = value_85 - value_456;
            pointer_44[value_50 + 29] = mad_bit_read_15;
            if (value_65)
                goto LABEL_188;
            pointer_44[value_50 + 30] = mad_bit_read((uint8 **)&wide_16, value_456);
            value_65 = value_86 < value_456;
            value_87 = value_86 - value_456;
            if (value_65)
                goto LABEL_188;
            pointer_44[value_50 + 31] = mad_bit_read((uint8 **)&wide_16, value_456);
            value_65 = value_87 < value_456;
            value_88 = value_87 - value_456;
            if (value_65)
                goto LABEL_188;
            pointer_44[value_50 + 32] = mad_bit_read((uint8 **)&wide_16, value_456);
            if (value_88 < value_456)
                goto LABEL_188;
            mad_bit_read_16 = mad_bit_read((uint8 **)&wide_16, value_456);
            pointer_10 = pointer_39;
            value_71 = value_427 - 5 * value_456;
        LABEL_183:
            pointer_7[value_50 + 33] = mad_bit_read_16;
            if ((value_53 & 1) != 0) {
                *(uint32 *)&pointer_7[58 * value_49 + 34] = *(uint32 *)&buffer_4[58 * value_49 + 17];
                mad_bit_read_46 = buffer_4[58 * value_49 + 21];
            LABEL_211:
                pointer_7[value_50 + 38] = mad_bit_read_46;
                pointer_7[value_50 + 39] = 0;
            LABEL_212:
                mad_bit_length_3 = mad_bit_length(&src, &wide_16);
                value_60 = 0;
                mad_bit_length_4 = mad_bit_length_3;
            LABEL_107:
                pointer_13 = pointer_41;
                goto LABEL_191;
            }
            value_60 = 564;
            value_65 = value_71 < value_456;
            value_134 = value_71 - value_456;
            if (value_65)
                goto LABEL_107;
            value_135 = value_134;
            pointer_44[value_50 + 34] = mad_bit_read((uint8 **)&wide_16, value_456);
            if (value_135 < value_456 ||
                (value_136 = value_135 - value_456 - value_456, pointer_44[value_50 + 35] = mad_bit_read((uint8 **)&wide_16, value_456),
                 value_135 - value_456 < value_456) ||
                (mad_bit_read_30 = mad_bit_read((uint8 **)&wide_16, value_456), value_65 = value_136 < value_456,
                 value_137 = value_136 - value_456, pointer_44[value_50 + 36] = mad_bit_read_30, value_65)) {
            LABEL_188:
                pointer_10 = pointer_39;
            LABEL_189:
                pointer_13 = pointer_41;
            LABEL_190:
                value_60 = 564;
                goto LABEL_191;
            }
            mad_bit_read_53 = mad_bit_read((uint8 **)&wide_16, value_456);
            pointer_10 = pointer_39;
            value_60 = 564;
            pointer_44[value_50 + 37] = mad_bit_read_53;
            pointer_13 = pointer_41;
            if (value_137 >= value_456) {
                mad_bit_read_46 = mad_bit_read((uint8 **)&wide_16, value_456);
                pointer_7 = pointer_44;
                goto LABEL_211;
            }
        LABEL_191:
            pointer_7 = pointer_44;
            mad_bit_length_2 = mad_bit_length_4;
            if (value_60)
                goto LABEL_659;
        LABEL_226:
            value_157 = *pointer_13;
            value_60 = 566;
            value_65 = value_157 < mad_bit_length_2;
            value_158 = value_157 - mad_bit_length_2;
            if (value_65)
                goto LABEL_659;
            mad_bit_length_4 = mad_bit_length_2;
            value_159 = value_465 - mad_bit_length_2;
            value_465 = value_159 - value_158;
            if (value_159 < value_158)
                goto LABEL_659;
            value_160 = pointer_7[value_50 + 8];
            value_450 = value_158;
            value_161 = *(uint16 *)&pointer_7[value_50 + 4] - 210;
            value_162 = ((value_160 & 2 | 0x200000000uLL) - 1) >> 32;
            if (pointer_7[value_50 + 9] == 2) {
                pointer_16 = pointer_41;
                value_163 = 0;
                value_164 = 0;
                if ((value_160 & 8) != 0) {
                    value_164 = 0;
                    value_163 = 0;
                    if ((value_160 & 4) != 0) {
                        pointer_16 = pointer_41;
                        do {
                            value_183 = value_164++;
                            LOW32(src.m256_f32[value_183]) =
                                value_161 - ((*((uint8 *)pointer_41 + value_183 + 18) + mp3_data_3486d20[value_183]) << value_162);
                            value_163 += pointer_10[value_183];
                        } while (value_163 < 0x24);
                    } else {
                        pointer_16 = pointer_41;
                        do {
                            value_165 = value_164++;
                            LOW32(src.m256_f32[value_165]) = value_161 - (*((uint8 *)pointer_41 + value_165 + 18) << value_162);
                            value_163 += pointer_10[value_165];
                        } while (value_163 < 0x24);
                    }
                }
                value_184 = 8 * (uint8)pointer_7[value_458 + 13];
                value_185 = 8 * (uint8)pointer_7[value_458 + 14];
                value_186 = 8 * (uint8)pointer_7[value_458 + 15];
                do {
                    value_187 = value_164;
                    LOW32(src.m256_f32[value_164]) = value_161 - (value_184 + (*((uint8 *)pointer_16 + value_164 + 18) << value_162));
                    LOW32(src.m256_f32[value_164 + 1]) = value_161 - (value_185 + (*((uint8 *)pointer_16 + value_164 + 19) << value_162));
                    value_188 = value_164 + 2;
                    value_164 += 3;
                    LOW32(src.m256_f32[value_188]) = value_161 - (value_186 + (*((uint8 *)pointer_16 + value_188 + 18) << value_162));
                    value_163 += 3 * pointer_10[value_187];
                } while (value_163 < 0x240);
            } else {
                value_166 = value_161 - ((uint8)pointer_7[value_50 + 26] << value_162);
                vector_1.m128i_i32[0] = *(uint16 *)&pointer_7[value_50 + 4] - 210;
                value_167 = (uint8)pointer_7[value_50 + 27] << value_162;
                vector_2.m256i_i32[0] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[1] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[2] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[3] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[4] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[5] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[6] = vector_1.m128i_i32[0];
                vector_2.m256i_i32[7] = vector_1.m128i_i32[0];
                src = (Vec256)v256_psubd(vector_2, v256_pslld(v256_pmovzxbd(*(Vec128 *)&pointer_7[value_50 + 18]), (Vec128)value_162));
                LOW32(wide_18) = value_166;
                value_168 = value_161 - value_167;
                value_169 = (uint8)pointer_7[value_50 + 28];
                DWORD1(wide_18) = value_168;
                value_170 = value_161 - (value_169 << value_162);
                value_171 = (uint8)pointer_7[value_50 + 29];
                DWORD2(wide_18) = value_170;
                if ((value_160 & 4) != 0) {
                    value_180 = (uint8)pointer_7[value_50 + 32];
                    value_181 = (uint8)pointer_7[value_50 + 37];
                    value_182 = (uint8)pointer_7[value_50 + 38];
                    vector_3 = v_paddd(v_pmovzxbd((Vec128) * (uint32 *)&pointer_7[value_50 + 33]), (Vec128)mp3_block_ab6ed0);
                    HIGH32(wide_18) = value_161 + (~value_171 << value_162);
                    value_179 = value_181 + 3;
                    value_172 = value_182 + 2;
                    value_178 = value_161 + (~value_180 << value_162);
                    *(uint32 *)buffer_5 = value_161 + (~(uint8)pointer_7[value_50 + 30] << value_162);
                    value_177 = value_161 + (~(uint8)pointer_7[value_50 + 31] << value_162);
                } else {
                    vector_3 = v_pmovzxbd((Vec128) * (uint32 *)&pointer_7[value_50 + 33]);
                    value_172 = (uint8)pointer_7[value_50 + 38];
                    value_173 = value_161 - (value_171 << value_162);
                    value_174 = (uint8)pointer_7[value_50 + 30];
                    HIGH32(wide_18) = value_173;
                    value_175 = value_161 - (value_174 << value_162);
                    value_176 = (uint8)pointer_7[value_50 + 31];
                    *(uint32 *)buffer_5 = value_175;
                    value_177 = value_161 - (value_176 << value_162);
                    value_178 = value_161 - ((uint8)pointer_7[value_50 + 32] << value_162);
                    value_179 = (uint8)pointer_7[value_50 + 37];
                }
                *(uint32 *)&buffer_5[4] = value_177;
                *(uint32 *)&buffer_5[8] = value_178;
                vector_1.m128i_i32[1] = value_161;
                vector_1.m128i_i32[2] = value_161;
                vector_1.m128i_i32[3] = value_161;
                *(Vec128 *)&buffer_5[12] = v_psubd(vector_1, v_pslld(vector_3, (Vec128)value_162));
                value_487 = value_161 - (value_179 << value_162);
                value_488 = value_161 - (value_172 << value_162);
                value_489 = value_161 - ((uint8)pointer_7[value_50 + 39] << value_162);
            }
            wide_17 = wide_16;
            mad_bit_skip(&wide_16, value_450);
            value_189 = WORD5(wide_17) + ((31 - WORD5(wide_17)) & 0xFFFFFFF8);
            if (value_189 >= value_450)
                value_189 = value_450;
            mad_bit_read_47 = mad_bit_read((uint8 **)&wide_17, value_189);
            value_190 = (uint8)pointer_44[value_458 + 10];
            value_191 = *(int64 *)((char *)&mp3_pointer_a3a7e0 + (uint32)(16 * value_190));
            if (!value_191) {
            LABEL_658:
                value_60 = 567;
                goto LABEL_659;
            }
            LOW32(value_192) = 0;
            value_193 = (uint32)(value_450 - value_189);
            value_194 = *pointer_39;
            value_460 = (int64)&buffer_6[288 * value_473];
            pointer_40 = pointer_39 + 1;
            pointer_45 = (int *)(value_460 + 4 * value_194);
            value_438 = LOW32(src.m256_f32[0]);
            if (value_450 <= 0) {
                value_270 = 0;
            } else {
                value_195 = *(uint16 *)&pointer_44[value_458 + 2];
                if (value_195) {
                    value_196 = (uint32)(16 * value_190);
                    value_197 = value_195;
                    LOW32(value_192) = 0;
                    value_198 = *(uint16 *)((char *)&mp3_pointer_a3a7e0 + value_196 + 8);
                    LOW32(value_196) = *(uint16 *)((char *)&mp3_pointer_a3a7e0 + value_196 + 10);
                    LOW32(value_471) = (uint8)pointer_44[value_458 + 16] + 1;
                    pointer_47 = &src.m256_f32[1];
                    value_463 = value_198;
                    LOW32(pointer_48) = value_196;
                    value_199 = value_460;
                    pointer_50 = &pointer_44[value_458 + 17];
                    value_445 = 0;
                    value_477 = 0;
                    value_451 = 0;
                    while ((int *)value_199 == pointer_45) {
                        value_219 = *pointer_40;
                        if ((uint32)value_471 == 1) {
                            value_225 = 0;
                            if (!(uint32)value_477)
                                value_225 = *pointer_50 + 1;
                            LOW32(value_471) = value_225;
                            value_477 = (uint32)(value_477 + 1);
                            value_226 = 16 * (uint32) * ((uint8 *)pointer_41 + value_477 + 10);
                            value_191 = *(int64 *)((char *)&mp3_pointer_a3a7e0 + value_226);
                            if (!value_191)
                                goto LABEL_658;
                            value_227 = *(uint16 *)((char *)&mp3_pointer_a3a7e0 + value_226 + 8);
                            value_228 = *(uint16 *)((char *)&mp3_pointer_a3a7e0 + value_226 + 10);
                            value_463 = value_227;
                            LOW32(pointer_48) = value_228;
                        } else {
                            LOW32(value_471) = value_471 - 1;
                        }
                        ++pointer_40;
                        value_229 = value_445;
                        pointer_45 = (int *)(value_199 + 4 * value_219);
                        value_52 = value_438 == *(uint32 *)pointer_47;
                        value_438 = *(uint32 *)pointer_47;
                        if (!value_52)
                            value_229 = 0;
                        value_445 = value_229;
                        ++pointer_47;
                        LOW32(value_466) = value_197;
                        value_467 = value_199;
                        if (value_189 <= 20)
                            goto LABEL_250;
                    LABEL_253:
                        value_203 = value_463;
                        value_204 = 21 - value_189;
                        if (value_189 >= 21)
                            value_204 = 0;
                        if (value_189 <= 21)
                            value_189 = 21;
                        mad_bit_read_47 <<= value_204;
                        pointer_17 =
                            (uint8 *)(value_191 +
                                      2LL * (uint32)_bzhi_u32(mad_bit_read_47 >> ((uint8)value_189 - (uint8)pointer_48), (int)pointer_48));
                        if ((*pointer_17 & 1) == 0) {
                            value_205 = (int)pointer_48;
                            do {
                                value_206 = *(uint16 *)pointer_17;
                                value_189 -= value_205;
                                value_205 = (value_206 >> 1) & 7;
                                pointer_17 =
                                    (uint8 *)(value_191 + 2 * ((value_206 >> 4) +
                                                               (uint64)(uint32)_bzhi_u32(
                                                                   mad_bit_read_47 >> (value_189 - ((value_206 >> 1) & 7)), value_205)));
                            } while ((*pointer_17 & 1) == 0);
                        }
                        value_192 = (uint32)(value_204 + value_192);
                        value_207 = *(uint16 *)pointer_17;
                        value_60 = 568;
                        value_189 -= (value_207 >> 1) & 7;
                        if (value_189 < (int)value_192)
                            goto LABEL_659;
                        value_208 = (uint8)value_207 >> 4;
                        if ((uint32)value_463) {
                            value_209 = (uint8)value_207 >> 4;
                            if ((uint8)value_207 >> 4) {
                                if ((uint8)value_207 >> 4 == 15) {
                                    if (value_189 < (uint32)(value_463 + 2)) {
                                        value_210 = 16;
                                        value_462 = value_193;
                                        value_211 = value_192;
                                        if ((int)value_193 < 16)
                                            value_210 = value_193;
                                        value_469 = mad_bit_read_47 << value_210;
                                        mad_bit_read_49 = mad_bit_read((uint8 **)&wide_17, value_210);
                                        mad_bit_read_47 = value_469 | mad_bit_read_49;
                                        value_203 = value_463;
                                        LOW32(value_192) = value_211;
                                        value_60 = 568;
                                        value_189 += value_210;
                                        value_193 = (uint32)value_462 - value_210;
                                    }
                                    if (value_189 - (int)value_192 < value_203)
                                        goto LABEL_659;
                                    value_189 -= value_203;
                                    value_212 = _bzhi_u32(mad_bit_read_47 >> value_189, value_203);
                                    value_213 = value_438 + 3;
                                    if (value_438 >= 0)
                                        value_213 = value_438;
                                    value_214 = mp3_data_3486d60[2 * value_212 + 30];
                                    value_215 = value_214 >> 27;
                                    value_216 = value_214 & 0x7FFFFFF;
                                    value_217 = (value_213 >> 2) + value_215;
                                    if (value_217 < 0) {
                                        LOW32(value_218) = 0;
                                        if ((uint32)-value_217 <= 0x1F)
                                            LOW32(value_218) = (int)((1LL << ~(uint8)value_217) + value_216) >> -(char)value_217;
                                    } else {
                                        LOW32(value_218) = value_216 << value_217;
                                        if ((uint32)value_217 >= 5)
                                            LOW32(value_218) = 0x7FFFFFFF;
                                    }
                                    value_239 = value_213 & 0xFFFFFFFC;
                                    value_203 = value_463;
                                    if (value_438 != value_239)
                                        value_218 =
                                            (uint64)((int)value_218 * (int64)mp3_data_3486d40[value_438 - value_239 + 3] + 0x8000000) >> 28;
                                } else {
                                    value_223 = value_445;
                                    if (_bittest(&value_223, value_208)) {
                                        LOW32(value_218) = *((uint32 *)&value_478 + value_208);
                                    } else {
                                        value_469 = value_192;
                                        value_235 = mp3_data_3486d60[2 * (uint16)value_208];
                                        value_236 = value_438 + 3;
                                        if (value_438 >= 0)
                                            value_236 = value_438;
                                        value_237 = value_235 & 0x7FFFFFF;
                                        value_238 = (value_236 >> 2) + (value_235 >> 27);
                                        if (value_238 < 0) {
                                            LOW32(value_218) = 0;
                                            if ((uint32)-value_238 <= 0x1F)
                                                LOW32(value_218) = (int)((1LL << ~(uint8)value_238) + value_237) >> -(char)value_238;
                                        } else {
                                            LOW32(value_218) = value_237 << value_238;
                                            if ((uint32)value_238 >= 5)
                                                LOW32(value_218) = 0x7FFFFFFF;
                                        }
                                        LOW32(value_192) = value_469;
                                        value_250 = value_236 & 0xFFFFFFFC;
                                        if (value_438 != value_250)
                                            value_218 =
                                                (uint64)((int)value_218 * (int64)mp3_data_3486d40[value_438 - value_250 + 3] + 0x8000000) >>
                                                28;
                                        value_203 = value_463;
                                        value_60 = 568;
                                        *((uint32 *)&value_478 + (uint16)value_208) = value_218;
                                        value_445 = (1 << value_208) | (uint32)value_445;
                                    }
                                }
                                if (value_189 <= (int)value_192)
                                    goto LABEL_659;
                                --value_189;
                                value_209 = -(int)value_218;
                                if (((1 << value_189) & mad_bit_read_47) == 0)
                                    value_209 = value_218;
                            }
                            AT(uint32, value_460, value_451) = value_209;
                            value_220 = pointer_17[1] & 0xF;
                            if ((pointer_17[1] & 0xF) != 0) {
                                if ((uint32)value_220 == 15) {
                                    if (value_189 <= value_203) {
                                        value_251 = 16;
                                        value_252 = value_193;
                                        value_253 = value_192;
                                        if ((int)value_193 < 16)
                                            value_251 = value_193;
                                        value_462 = mad_bit_read_47 << value_251;
                                        mad_bit_read_50 = mad_bit_read((uint8 **)&wide_17, value_251);
                                        mad_bit_read_47 = value_462 | mad_bit_read_50;
                                        value_203 = value_463;
                                        LOW32(value_192) = value_253;
                                        value_60 = 568;
                                        value_189 += value_251;
                                        value_193 = value_252 - value_251;
                                    }
                                    if (value_189 - (int)value_192 < value_203)
                                        goto LABEL_659;
                                    value_189 -= value_203;
                                    value_254 = _bzhi_u32(mad_bit_read_47 >> value_189, value_203);
                                    value_255 = value_438 + 3;
                                    if (value_438 >= 0)
                                        value_255 = value_438;
                                    value_256 = mp3_data_3486d60[2 * value_254 + 30];
                                    value_257 = value_256 >> 27;
                                    value_258 = value_256 & 0x7FFFFFF;
                                    value_259 = (value_255 >> 2) + value_257;
                                    if (value_259 < 0) {
                                        LOW32(value_260) = 0;
                                        if ((uint32)-value_259 <= 0x1F)
                                            LOW32(value_260) = (int)((1LL << ~(uint8)value_259) + value_258) >> -(char)value_259;
                                    } else {
                                        LOW32(value_260) = value_258 << value_259;
                                        if ((uint32)value_259 >= 5)
                                            LOW32(value_260) = 0x7FFFFFFF;
                                    }
                                    value_266 = value_255 & 0xFFFFFFFC;
                                    if (value_438 != value_266)
                                        value_260 =
                                            (uint64)((int)value_260 * (int64)mp3_data_3486d40[value_438 - value_266 + 3] + 0x8000000) >> 28;
                                } else {
                                    value_261 = value_445;
                                    if (_bittest(&value_261, value_220)) {
                                        LOW32(value_260) = *((uint32 *)&value_478 + value_220);
                                    } else {
                                        value_262 = mp3_data_3486d60[2 * (pointer_17[1] & 0xF)];
                                        value_263 = value_438 + 3;
                                        if (value_438 >= 0)
                                            value_263 = value_438;
                                        value_264 = value_262 & 0x7FFFFFF;
                                        value_265 = (value_263 >> 2) + (value_262 >> 27);
                                        if (value_265 < 0) {
                                            LOW32(value_260) = 0;
                                            if ((uint32)-value_265 <= 0x1F)
                                                LOW32(value_260) = (int)((1LL << ~(uint8)value_265) + value_264) >> -(char)value_265;
                                        } else {
                                            LOW32(value_260) = value_264 << value_265;
                                            if ((uint32)value_265 >= 5)
                                                LOW32(value_260) = 0x7FFFFFFF;
                                        }
                                        value_267 = value_263 & 0xFFFFFFFC;
                                        if (value_438 != value_267)
                                            value_260 =
                                                (uint64)((int)value_260 * (int64)mp3_data_3486d40[value_438 - value_267 + 3] + 0x8000000) >>
                                                28;
                                        value_60 = 568;
                                        *((uint32 *)&value_478 + (pointer_17[1] & 0xF)) = value_260;
                                        value_445 = (1 << value_220) | (uint32)value_445;
                                    }
                                }
                                if (value_189 <= (int)value_192)
                                    goto LABEL_659;
                                --value_189;
                                LOW32(value_220) = -(int)value_260;
                                if (((1 << value_189) & mad_bit_read_47) == 0)
                                    LOW32(value_220) = value_260;
                            }
                        } else {
                            LOW32(value_220) = 0;
                            if ((uint16)value_208) {
                                value_221 = value_445;
                                if (_bittest(&value_221, value_208)) {
                                    LOW32(value_222) = *((uint32 *)&value_478 + (uint16)value_208);
                                    if (value_189 <= (int)value_192)
                                        goto LABEL_659;
                                } else {
                                    value_469 = value_192;
                                    value_462 = value_193;
                                    value_230 = value_438 + 3;
                                    if (value_438 >= 0)
                                        value_230 = value_438;
                                    value_231 = mp3_data_3486d60[2 * (uint16)value_208];
                                    value_232 = value_231 >> 27;
                                    value_233 = value_231 & 0x7FFFFFF;
                                    value_234 = (value_230 >> 2) + value_232;
                                    if (value_234 < 0) {
                                        LOW32(value_222) = 0;
                                        if ((uint32)-value_234 <= 0x1F)
                                            LOW32(value_222) = (int)((1LL << ~(uint8)value_234) + value_233) >> -(char)value_234;
                                    } else {
                                        LOW32(value_222) = value_233 << value_234;
                                        if ((uint32)value_234 >= 5)
                                            LOW32(value_222) = 0x7FFFFFFF;
                                    }
                                    value_240 = value_230 & 0xFFFFFFFC;
                                    if (value_438 != value_240)
                                        value_222 =
                                            (uint64)((int)value_222 * (int64)mp3_data_3486d40[value_438 - value_240 + 3] + 0x8000000) >> 28;
                                    value_193 = value_462;
                                    LOW32(value_192) = value_469;
                                    value_60 = 568;
                                    *((uint32 *)&value_478 + (uint16)value_208) = value_222;
                                    value_445 = (1 << value_208) | (uint32)value_445;
                                    if (value_189 <= (int)value_192)
                                        goto LABEL_659;
                                }
                                --value_189;
                                value_224 = -(int)value_222;
                                if (((1 << value_189) & mad_bit_read_47) == 0)
                                    value_224 = value_222;
                            } else {
                                value_224 = 0;
                            }
                            AT(uint32, value_460, value_451) = value_224;
                            value_241 = pointer_17[1] & 0xF;
                            if ((pointer_17[1] & 0xF) != 0) {
                                value_242 = value_445;
                                if (_bittest(&value_242, value_241)) {
                                    LOW32(value_243) = *((uint32 *)&value_478 + value_241);
                                    if (value_189 <= (int)value_192)
                                        goto LABEL_659;
                                } else {
                                    value_244 = value_438 + 3;
                                    if (value_438 >= 0)
                                        value_244 = value_438;
                                    value_245 = mp3_data_3486d60[2 * (pointer_17[1] & 0xF)];
                                    value_246 = value_245 >> 27;
                                    value_247 = value_245 & 0x7FFFFFF;
                                    value_248 = (value_244 >> 2) + value_246;
                                    if (value_248 < 0) {
                                        LOW32(value_243) = 0;
                                        if ((uint32)-value_248 <= 0x1F)
                                            LOW32(value_243) = (int)((1LL << ~(uint8)value_248) + value_247) >> -(char)value_248;
                                    } else {
                                        LOW32(value_243) = value_247 << value_248;
                                        if ((uint32)value_248 >= 5)
                                            LOW32(value_243) = 0x7FFFFFFF;
                                    }
                                    value_249 = value_244 & 0xFFFFFFFC;
                                    if (value_438 != value_249)
                                        value_243 =
                                            (uint64)((int)value_243 * (int64)mp3_data_3486d40[value_438 - value_249 + 3] + 0x8000000) >> 28;
                                    value_60 = 568;
                                    *((uint32 *)&value_478 + (pointer_17[1] & 0xF)) = value_243;
                                    value_445 = (1 << value_241) | (uint32)value_445;
                                    if (value_189 <= (int)value_192)
                                        goto LABEL_659;
                                }
                                --value_189;
                                LOW32(value_220) = -(int)value_243;
                                if (((1 << value_189) & mad_bit_read_47) == 0)
                                    LOW32(value_220) = value_243;
                            }
                        }
                        value_268 = value_466;
                        AT(uint32, value_467, 4) = value_220;
                        value_269 = value_451;
                        value_197 = value_268 - 1;
                        value_270 = value_451 + 8;
                        if (value_197) {
                            value_451 += 8;
                            value_199 = value_460 + value_269 + 8;
                            if (value_189 + (int)value_193 > (int)value_192)
                                continue;
                        }
                        goto LABEL_381;
                    }
                    LOW32(value_466) = value_197;
                    value_467 = value_199;
                    if (value_189 > 20)
                        goto LABEL_253;
                LABEL_250:
                    value_200 = value_193;
                    value_201 = value_192;
                    value_202 = (31 - value_189) & 0xFFFFFFF8;
                    if ((uint32)value_193 < value_202)
                        value_202 = value_193;
                    value_462 = mad_bit_read_47 << value_202;
                    mad_bit_read_48 = mad_bit_read((uint8 **)&wide_17, value_202);
                    mad_bit_read_47 = value_462 | mad_bit_read_48;
                    LOW32(value_192) = value_201;
                    value_189 += value_202;
                    value_193 = value_200 - value_202;
                    goto LABEL_253;
                }
                value_270 = 0;
            }
            pointer_47 = &src.m256_f32[1];
        LABEL_381:
            value_271 = value_270;
            value_272 = value_438 + 3;
            if (value_438 >= 0)
                value_272 = value_438;
            value_273 = value_272 >> 2;
            if (value_438 > -12) {
                pointer_18 = (int *)pointer_47;
                value_274 = value_273 + 2;
                value_275 = 0x4000000 << value_274;
                if (value_274 >= 5)
                    value_275 = 0x7FFFFFFF;
                LOW32(value_452) = value_275;
            } else {
                pointer_18 = (int *)pointer_47;
                LOW32(value_452) = 0;
                if ((uint32)(-2 - value_273) <= 0x1F)
                    LOW32(value_452) = (int)((1LL << (-3 - (uint8)value_273)) + 0x4000000) >> (-2 - value_273);
            }
            value_276 = value_272 & 0xFFFFFFFC;
            if (value_438 != value_276)
                value_452 = (uint64)((int)value_452 * (int64)mp3_data_3486d40[value_438 - value_276 + 3] + 0x8000000) >> 28;
            if (value_189 + (int)value_193 > (int)value_192 && value_271 <= 0x8F0) {
                value_466 = (int64) * (&mp3_pointer_a3a7d0 + (pointer_44[value_458 + 8] & 1));
                while (1) {
                    value_446 = value_271;
                    if (value_189 <= 9) {
                        value_277 = 16;
                        pointer_19 = pointer_18;
                        value_278 = value_193;
                        value_279 = value_192;
                        if ((int)value_193 < 16)
                            value_277 = value_193;
                        value_467 = mad_bit_read_47 << value_277;
                        mad_bit_read_51 = mad_bit_read((uint8 **)&wide_17, value_277);
                        mad_bit_read_47 = value_467 | mad_bit_read_51;
                        LOW32(value_192) = value_279;
                        pointer_18 = pointer_19;
                        value_189 += value_277;
                        value_193 = value_278 - value_277;
                    }
                    value_280 = value_189;
                    value_281 = 10 - value_189;
                    if (value_189 >= 10)
                        value_281 = 0;
                    if (value_189 <= 10)
                        value_280 = 10;
                    mad_bit_read_47 <<= value_281;
                    value_282 = value_280 - 4;
                    pointer_20 = (uint16 *)(value_466 + 2 * ((mad_bit_read_47 >> ((uint8)value_280 - 4)) & 0xF));
                    value_283 = *(uint8 *)pointer_20;
                    if ((*(uint8 *)pointer_20 & 1) != 0) {
                        value_282 = value_280;
                    } else {
                        pointer_20 = (uint16 *)(value_466 +
                                                2LL * (uint32)_bzhi_u32(mad_bit_read_47 >> (value_282 - ((*pointer_20 >> 1) & 7u)),
                                                                        (*pointer_20 >> 1) & 7) +
                                                2LL * (*pointer_20 >> 4));
                        value_283 = *(uint8 *)pointer_20;
                    }
                    value_284 = value_281 + value_192;
                    value_285 = (value_283 >> 1) & 7;
                    if (value_282 - (value_281 + (int)value_192) < (uint8)(((value_283 & 0x20) != 0) + ((value_283 & 0x40) != 0) +
                                                                           value_285 + ((value_283 & 0x10) != 0) + (value_283 >> 7))) {
                        value_306 = value_446;
                        goto LABEL_458;
                    }
                    value_286 = value_446;
                    pointer_21 = (int *)(value_446 + mad_bit_read_54);
                    if ((int *)(value_446 + mad_bit_read_54) == pointer_45) {
                        value_287 = *pointer_18;
                        if (value_438 != *pointer_18) {
                            value_288 = value_287 + 3;
                            value_462 = value_193;
                            if (value_287 >= 0)
                                value_288 = value_287;
                            value_289 = value_288 >> 2;
                            if (value_287 > -12) {
                                value_290 = value_289 + 2;
                                value_291 = 0x4000000 << value_290;
                                if (value_290 >= 5)
                                    value_291 = 0x7FFFFFFF;
                                LOW32(value_452) = value_291;
                            } else {
                                LOW32(value_452) = 0;
                                if ((uint32)(-2 - value_289) <= 0x1F)
                                    LOW32(value_452) = (int)((1LL << (-3 - (uint8)value_289)) + 0x4000000) >> (-2 - value_289);
                            }
                            value_292 = value_288 & 0xFFFFFFFC;
                            if (value_287 != value_292)
                                value_452 = (uint64)((int)value_452 * (int64)mp3_data_3486d40[value_287 - value_292 + 3] + 0x8000000) >> 28;
                            value_193 = value_462;
                            value_438 = value_287;
                        }
                        ++pointer_18;
                        value_293 = *pointer_40++;
                        LOW32(value_192) = value_284;
                        pointer_45 += value_293;
                        value_286 = value_446;
                    } else {
                        LOW32(value_192) = value_284;
                    }
                    value_189 = value_282 - value_285;
                    value_294 = 0;
                    if ((value_283 & 0x10) == 0)
                        break;
                    --value_189;
                    value_295 = -(int)value_452;
                    if (((1 << value_189) & mad_bit_read_47) == 0)
                        value_295 = value_452;
                    *pointer_21 = value_295;
                    if ((*(uint8 *)pointer_20 & 0x20) != 0)
                        goto LABEL_423;
                LABEL_429:
                    mad_bit_read_52 = mad_bit_read_54;
                    *(uint32 *)(mad_bit_read_54 + value_286 + 4) = value_294;
                    pointer_22 = (int *)(mad_bit_read_52 + value_286 + 8);
                    if (pointer_22 == pointer_45) {
                        value_297 = *pointer_18;
                        if (value_438 != *pointer_18) {
                            value_298 = value_297 + 3;
                            if (value_297 >= 0)
                                value_298 = *pointer_18;
                            value_299 = value_298 >> 2;
                            if (value_297 > -12) {
                                value_300 = value_299 + 2;
                                value_301 = 0x4000000 << value_300;
                                if (value_300 >= 5)
                                    value_301 = 0x7FFFFFFF;
                                LOW32(value_452) = value_301;
                            } else {
                                LOW32(value_452) = 0;
                                if ((uint32)(-2 - value_299) <= 0x1F) {
                                    LOW32(value_192) = value_284;
                                    LOW32(value_452) = (int)((1LL << (-3 - (uint8)value_299)) + 0x4000000) >> (-2 - value_299);
                                }
                            }
                            value_302 = value_298 & 0xFFFFFFFC;
                            if (value_297 != value_302)
                                value_452 = (uint64)((int)value_452 * (int64)mp3_data_3486d40[value_297 - value_302 + 3] + 0x8000000) >> 28;
                            value_286 = value_446;
                            value_438 = *pointer_18;
                        }
                        ++pointer_18;
                        value_303 = *pointer_40++;
                        pointer_45 += value_303;
                        value_296 = 0;
                        if ((*(uint8 *)pointer_20 & 0x40) != 0) {
                        LABEL_448:
                            --value_189;
                            value_304 = -(int)value_452;
                            if (((1 << value_189) & mad_bit_read_47) == 0)
                                value_304 = value_452;
                            *pointer_22 = value_304;
                            if (*(char *)pointer_20 >= 0)
                                goto LABEL_451;
                        LABEL_432:
                            --value_189;
                            value_296 = -(int)value_452;
                            if (((1 << value_189) & mad_bit_read_47) == 0)
                                value_296 = value_452;
                            goto LABEL_451;
                        }
                    } else {
                        value_296 = 0;
                        if ((*(uint8 *)pointer_20 & 0x40) != 0)
                            goto LABEL_448;
                    }
                    *pointer_22 = 0;
                    if (*(char *)pointer_20 < 0)
                        goto LABEL_432;
                LABEL_451:
                    *(uint32 *)(mad_bit_read_54 + value_286 + 12) = value_296;
                    value_305 = value_286 + 16;
                    if (value_189 + (int)value_193 > (int)value_192) {
                        value_271 = value_286 + 16;
                        if (value_286 < 0x8E1)
                            continue;
                    }
                    goto LABEL_455;
                }
                *pointer_21 = 0;
                if ((*(uint8 *)pointer_20 & 0x20) == 0)
                    goto LABEL_429;
            LABEL_423:
                --value_189;
                value_294 = -(int)value_452;
                if (((1 << value_189) & mad_bit_read_47) == 0)
                    value_294 = value_452;
                goto LABEL_429;
            }
            value_305 = value_271;
        LABEL_455:
            value_306 = value_305;
            if (value_305 <= 0x8FF) {
            LABEL_458:
                pointer_23 = (void *)(value_306 + value_460);
                value_65 = value_306 > 0x8F8;
                value_307 = 2296 - value_306;
                value_308 = 0;
                if (!value_65)
                    value_308 = value_307;
                memset(pointer_23, 0, ((value_308 + 7) & 0x1FF8) + 8LL);
            }
            vector_4 = vector_146;
            vector_5 = (Vec256)mp3_block_aea8c0;
            vector_6 = (Vec256)mp3_block_aebc40;
            vector_7 = (Vec256)mp3_block_aed1c0;
            mad_bit_read_54 += 2304;
            pointer_7 = pointer_44;
            value_44 = value_461;
            value_49 = value_473 + 1;
            pointer_8 = (uint8 *)(*(uint64 *)vector_145.m256_f32 + 58LL);
            pointer_9 = pointer_49 + 58;
        } while (value_473 + 1 != value_474);
        if (AT(uint32, value_461, 4) == 2) {
            value_309 = AT(uint32, value_461, 8);
            if (value_309) {
                value_310 = pointer_44[9];
                if (value_310 != pointer_44[67] || (value_311 = pointer_44[66], ((value_311 ^ pointer_44[8]) & 8) != 0)) {
                    value_60 = 569;
                    goto LABEL_659;
                }
                value_312 = buffer_1[0];
                vector_8 = (Vec256)v256_pbroadcastw((Vec128)value_309);
                wide_3 = *(uint128 *)vector_8.m256_f32;
                src = vector_8;
                wide_18 = *(uint128 *)vector_8.m256_f32;
                *(uint128 *)buffer_5 = *(uint128 *)&vector_8.m256_f32[4];
                *(uint64 *)&buffer_5[16] = wide_3;
                *(uint16 *)&buffer_5[24] = value_309;
                *(uint16 *)&buffer_5[26] = value_309;
                LOW16(value_487) = value_309;
                if ((value_309 & 1) == 0) {
                LABEL_470:
                    wide_4 = *(uint128 *)vector_148.m256_f32;
                    wide_5 = *(uint128 *)&vector_148.m256_f32[4];
                    if ((value_309 & 2) == 0) {
                    LABEL_471:
                        pointer_7 = pointer_44;
                        goto LABEL_472;
                    }
                    AT(uint8, value_44, 33) |= 2u;
                    value_365 = 0;
                    value_366 = 0;
                    while (2) {
                        value_367 = AT(uint8, value_312, value_365);
                        value_368 = value_367;
                        if (*((uint16 *)src.m256_f32 + value_365) == 2 && value_367) {
                            if (value_367 < 8u) {
                                value_369 = 0;
                                goto LABEL_547;
                            }
                            text_5 = (char *)buffer_6 + 4 * value_366;
                            value_370 = 0;
                            *(uint128 *)vector_116.m256i_i8 = wide_4;
                            *(uint128 *)&vector_116.m256i_u64[2] = wide_5;
                            value_369 = AT(uint8, value_312, value_365) & 0xF8;
                            do {
                                vector_117 = *(Vec256 *)&text_5[value_370];
                                vector_118 = *(Vec256 *)&text_5[value_370 + 2304];
                                vector_119 = v256_paddd(vector_118, vector_117);
                                vector_120 = v256_psubd(vector_117, vector_118);
                                vector_121 = v256_psrlq(
                                    v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(*(Vec128 *)vector_119.m256i_i8), vector_116)),
                                    28);
                                vector_122 = v256_psrlq(
                                    v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(*(Vec128 *)vector_120.m256i_i8), vector_116)),
                                    28);
                                vector_123 =
                                    v256_psrlq(v256_paddq((Vec256)vector_4,
                                                          v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_119.m256i_u64[2]), vector_116)),
                                               28);
                                vector_124 =
                                    v256_psrlq(v256_paddq((Vec256)vector_4,
                                                          v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_120.m256i_u64[2]), vector_116)),
                                               28);
                                *(Vec128 *)&text_5[value_370] =
                                    v_shufps(*(Vec128 *)vector_121.m256i_i8, *(Vec128 *)&vector_121.m256i_u64[2], 136);
                                *(Vec128 *)&text_5[value_370 + 16] =
                                    v_shufps(*(Vec128 *)vector_123.m256i_i8, *(Vec128 *)&vector_123.m256i_u64[2], 136);
                                *(Vec128 *)&text_5[value_370 + 2320] =
                                    v_shufps(*(Vec128 *)vector_124.m256i_i8, *(Vec128 *)&vector_124.m256i_u64[2], 136);
                                *(Vec128 *)&text_5[value_370 + 2304] =
                                    v_shufps(*(Vec128 *)vector_122.m256i_i8, *(Vec128 *)&vector_122.m256i_u64[2], 136);
                                value_370 += 32;
                            } while (32 * ((uint32)value_368 >> 3) != value_370);
                            wide_4 = *(uint128 *)vector_116.m256i_i8;
                            wide_5 = *(uint128 *)&vector_116.m256i_u64[2];
                            if (value_369 != value_368) {
                            LABEL_547:
                                text_6 = (char *)buffer_6 + 4 * value_366;
                                do {
                                    value_371 = *(uint32 *)&text_6[4 * value_369];
                                    value_372 = *(uint32 *)&text_6[4 * value_369 + 2304];
                                    *(uint32 *)&text_6[4 * value_369] = (uint64)(189812531LL * (value_372 + value_371) + 0x8000000) >> 28;
                                    *(uint32 *)&text_6[4 * value_369++ + 2304] =
                                        (uint64)(189812531LL * (value_371 - value_372) + 0x8000000) >> 28;
                                } while (value_368 != value_369);
                            }
                        }
                        ++value_365;
                        value_366 += value_368;
                        if (value_366 >= 0x240)
                            goto LABEL_471;
                        continue;
                    }
                }
                value_356 = AT(uint32, value_461, 32);
                AT(uint32, value_461, 32) = value_356 | 0x100;
                if (value_310 == 2) {
                    value_357 = 0;
                    LOW32(value_358) = 0;
                    value_359 = 0;
                    pointer_35 = buffer_8;
                    value_360 = 0;
                    value_479 = 0;
                    value_478 = 0;
                    if ((value_311 & 8) == 0)
                        goto LABEL_563;
                    LOW32(value_358) = 0;
                    value_359 = 0;
                    pointer_35 = buffer_8;
                    value_360 = 0;
                    do {
                        value_362 = (uint32)value_358;
                        LOW32(value_358) = value_358 + 1;
                        value_363 = AT(uint8, value_312, value_362);
                        if (value_363) {
                            value_361 = value_363;
                            value_364 = 0;
                            while (!pointer_35[value_364]) {
                                if (value_363 == ++value_364)
                                    goto LABEL_531;
                            }
                            value_360 = value_358;
                        } else {
                            value_361 = 0;
                        }
                    LABEL_531:
                        pointer_35 += value_361;
                        value_359 += value_363;
                    } while (value_359 < 0x24);
                    value_382 = 0;
                    if (value_359 <= 0x23F) {
                    LABEL_563:
                        value_383 = value_358;
                        value_382 = 0;
                        do {
                            value_385 = value_383++;
                            value_386 = AT(uint8, value_312, value_385);
                            if (value_386) {
                                value_384 = value_386;
                                value_387 = 0;
                                while (!pointer_35[value_387]) {
                                    if (value_386 == ++value_387)
                                        goto LABEL_574;
                                }
                                *((uint32 *)&value_478 + value_357) = value_383;
                                value_382 = value_383;
                            LABEL_574:
                                value_44 = value_461;
                            } else {
                                value_384 = 0;
                            }
                            ++value_357;
                            value_359 += value_386;
                            pointer_35 += value_384;
                            if (value_357 == 3)
                                value_357 = 0;
                        } while (value_359 < 0x240);
                        if (value_382)
                            value_360 = value_358;
                    }
                    i = pointer_44;
                    if (value_360) {
                        value_388 = value_360;
                        if (value_360 < 8) {
                            value_389 = 0;
                            goto LABEL_600;
                        }
                        if (value_360 >= 0x40) {
                            value_392 = 0;
                            value_389 = value_360 & 0xFFFFFFC0;
                            vector_127 = v256_pbroadcastw((Vec128)((uint16)value_309 & 0xFFFE));
                            do {
                                *(Vec256 *)((char *)&src + value_392) = vector_127;
                                *(Vec256 *)&buffer_5[value_392 - 16] = vector_127;
                                *(uint128 *)&buffer_5[value_392 + 16] = *(uint128 *)vector_127.m256i_i8;
                                *(uint128 *)((char *)&value_488 + value_392) = *(uint128 *)&vector_127.m256i_u64[2];
                                *(Vec256 *)((char *)&vector_147 + value_392) = vector_127;
                                value_392 += 128;
                            } while ((uint64)((uint32)value_388 >> 6) << 7 != value_392);
                            vector_4 = vector_146;
                            vector_5 = (Vec256)mp3_block_aea8c0;
                            vector_6 = (Vec256)mp3_block_aebc40;
                            vector_7 = (Vec256)mp3_block_aed1c0;
                            value_44 = value_461;
                            i = pointer_44;
                            if (value_389 != value_388) {
                                if ((value_388 & 0x38) == 0)
                                    goto LABEL_600;
                                goto LABEL_597;
                            }
                        } else {
                            value_389 = 0;
                        LABEL_597:
                            value_393 = value_389;
                            value_389 = (uint32)value_388 & 0xFFFFFFF8;
                            vector_128 = v_pbroadcastw((Vec128)((uint16)value_309 & 0xFFFE));
                            do {
                                *(Vec128 *)((char *)src.m256_f32 + 2 * value_393) = vector_128;
                                value_393 += 8;
                            } while (value_389 != value_393);
                            vector_4 = vector_146;
                            vector_5 = (Vec256)mp3_block_aea8c0;
                            vector_6 = (Vec256)mp3_block_aebc40;
                            vector_7 = (Vec256)mp3_block_aed1c0;
                            value_44 = value_461;
                            for (i = pointer_44; value_388 != value_389; ++value_389)
                            LABEL_600:
                                *((uint16 *)src.m256_f32 + value_389) = value_309 & 0xFFFE;
                        }
                    }
                    if ((uint32)value_358 < value_382) {
                        value_358 = (uint32)value_358;
                        value_394 = 0;
                        do {
                            if (value_358 < *((uint32 *)&value_478 + value_394))
                                *((uint16 *)src.m256_f32 + value_358) = value_309 & 0xFFFE;
                            if (++value_394 == 3)
                                value_394 = 0;
                            ++value_358;
                        } while (value_382 != value_358);
                    }
                LABEL_608:
                    if ((value_356 & 0x1000) == 0) {
                        value_395 = 0;
                        value_396 = 0;
                        while (1) {
                            value_397 = AT(uint8, value_312, value_395);
                            value_398 = *((uint16 *)src.m256_f32 + value_395);
                            if ((value_398 & 1) != 0) {
                                value_399 = (uint8)pointer_44[value_395 + 76];
                                if (value_399 > 6) {
                                    *((uint16 *)src.m256_f32 + value_395) = value_398 & 0xFFFE;
                                } else if (AT(uint8, value_312, value_395)) {
                                    value_400 = mp3_data_3496e60[value_399];
                                    value_401 = mp3_data_3496e60[(uint32)(6 - value_399)];
                                    if ((uint8)value_397 >= 8u) {
                                        text_7 = (char *)buffer_6 + 4 * value_396;
                                        value_403 = 0;
                                        value_402 = (uint32)value_397 & 0xFFFFFFF8;
                                        vector_129.m256i_i64[0] = value_400;
                                        vector_129.m256i_i64[1] = value_400;
                                        vector_129.m256i_i64[2] = value_400;
                                        vector_129.m256i_i64[3] = value_400;
                                        vector_130.m256i_i64[0] = value_401;
                                        vector_130.m256i_i64[1] = value_401;
                                        vector_130.m256i_i64[2] = value_401;
                                        vector_130.m256i_i64[3] = value_401;
                                        do {
                                            vector_131 = v256_pmovsxdq(*(Vec128 *)&text_7[value_403 + 16]);
                                            vector_132 = v256_pmovsxdq(*(Vec128 *)&text_7[value_403]);
                                            vector_133 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_129, vector_131)), 28);
                                            vector_134 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_129, vector_132)), 28);
                                            vector_135 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_130, vector_131)), 28);
                                            vector_136 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_130, vector_132)), 28);
                                            *(Vec128 *)&text_7[value_403 + 16] =
                                                v_shufps(*(Vec128 *)vector_133.m256i_i8, *(Vec128 *)&vector_133.m256i_u64[2], 136);
                                            *(Vec128 *)&text_7[value_403] =
                                                v_shufps(*(Vec128 *)vector_134.m256i_i8, *(Vec128 *)&vector_134.m256i_u64[2], 136);
                                            *(Vec128 *)&text_7[value_403 + 2320] =
                                                v_shufps(*(Vec128 *)vector_135.m256i_i8, *(Vec128 *)&vector_135.m256i_u64[2], 136);
                                            *(Vec128 *)&text_7[value_403 + 2304] =
                                                v_shufps(*(Vec128 *)vector_136.m256i_i8, *(Vec128 *)&vector_136.m256i_u64[2], 136);
                                            value_403 += 32;
                                        } while (32 * ((uint32)value_397 >> 3) != value_403);
                                        if (value_402 == value_397)
                                            goto LABEL_611;
                                    } else {
                                        value_402 = 0;
                                    }
                                    text_8 = (char *)buffer_6 + 4 * value_396;
                                    do {
                                        value_404 = *(int *)&text_8[4 * value_402];
                                        *(uint32 *)&text_8[4 * value_402] = (uint64)(value_400 * value_404 + 0x8000000) >> 28;
                                        *(uint32 *)&text_8[4 * value_402++ + 2304] = (uint64)(value_401 * value_404 + 0x8000000) >> 28;
                                    } while (value_397 != value_402);
                                }
                            }
                        LABEL_611:
                            ++value_395;
                            value_396 += value_397;
                            if (value_396 >= 0x240)
                                goto LABEL_470;
                        }
                    }
                    value_405 = 0;
                    text_9 = (char *)&mp3_data_3496de0 + 60 * (*((uint16 *)i + 32) & 1);
                    value_406 = 0;
                    while (2) {
                        value_407 = AT(uint8, value_312, value_406);
                        value_408 = *((uint16 *)src.m256_f32 + value_406);
                        if ((value_408 & 1) != 0) {
                            if (pointer_44[value_406 + 192]) {
                                *((uint16 *)src.m256_f32 + value_406) = value_408 & 0xFFFE;
                                goto LABEL_625;
                            }
                            if (AT(uint8, value_312, value_406)) {
                                value_409 = (uint8)pointer_44[value_406 + 76];
                                if (!pointer_44[value_406 + 76]) {
                                    if ((uint8)value_407 >= 0x20u) {
                                        value_414 = 0;
                                        value_412 = (uint32)value_407 & 0xFFFFFFE0;
                                        pointer_37 = &buffer_8[value_405 + 24];
                                        do {
                                            wide_9 = *(uint128 *)&pointer_37[value_414 / 4 - 596];
                                            wide_11 = *(uint128 *)&pointer_37[value_414 / 4 - 588];
                                            wide_10 = *(uint128 *)&pointer_37[value_414 / 4 - 592];
                                            wide_13 = *(uint128 *)&pointer_37[value_414 / 4 - 580];
                                            wide_12 = *(uint128 *)&pointer_37[value_414 / 4 - 584];
                                            wide_15 = *(uint128 *)&pointer_37[value_414 / 4 - 572];
                                            wide_14 = *(uint128 *)&pointer_37[value_414 / 4 - 576];
                                            *(uint128 *)&buffer_8[value_405 + value_414 / 4] = *(uint128 *)&pointer_37[value_414 / 4 - 600];
                                            *(uint128 *)&buffer_8[value_405 + 4 + value_414 / 4] = wide_9;
                                            *(uint128 *)&pointer_37[value_414 / 4 - 16] = wide_10;
                                            *(uint128 *)&pointer_37[value_414 / 4 - 12] = wide_11;
                                            *(uint128 *)&pointer_37[value_414 / 4 - 8] = wide_12;
                                            *(uint128 *)&pointer_37[value_414 / 4 - 4] = wide_13;
                                            *(uint128 *)&pointer_37[value_414 / 4] = wide_14;
                                            *(uint128 *)&pointer_37[value_414 / 4 + 4] = wide_15;
                                            value_414 += 128LL;
                                        } while ((uint32)value_407 >> 5 << 7 != value_414);
                                        if (value_412 == value_407)
                                            goto LABEL_625;
                                    } else {
                                        value_412 = 0;
                                    }
                                    do {
                                        *((uint32 *)&buffer_6[288] + value_405 + value_412) = *((uint32 *)buffer_6 + value_405 + value_412);
                                        ++value_412;
                                    } while (value_407 != value_412);
                                    goto LABEL_625;
                                }
                                value_410 = *(int *)&text_9[4 * ((uint32)(value_409 - 1) >> 1)];
                                if ((value_409 & 1) != 0) {
                                    if ((uint8)value_407 >= 8u) {
                                        text_11 = (char *)buffer_6 + 4 * value_405;
                                        value_416 = 0;
                                        value_413 = (uint32)value_407 & 0xFFFFFFF8;
                                        vector_140.m256i_i64[0] = value_410;
                                        vector_140.m256i_i64[1] = value_410;
                                        vector_140.m256i_i64[2] = value_410;
                                        vector_140.m256i_i64[3] = value_410;
                                        do {
                                            vector_142 = *(Vec128 *)&text_11[value_416 + 16];
                                            vector_141 = *(Vec128 *)&text_11[value_416];
                                            vector_143 = v256_psrlq(
                                                v256_paddq((Vec256)vector_4, v256_pmuldq(vector_140, v256_pmovzxdq(vector_141))), 28);
                                            vector_144 = v256_psrlq(
                                                v256_paddq((Vec256)vector_4, v256_pmuldq(vector_140, v256_pmovzxdq(vector_142))), 28);
                                            *(Vec128 *)&text_11[value_416] =
                                                v_shufps(*(Vec128 *)vector_143.m256i_i8, *(Vec128 *)&vector_143.m256i_u64[2], 136);
                                            *(Vec128 *)&text_11[value_416 + 16] =
                                                v_shufps(*(Vec128 *)vector_144.m256i_i8, *(Vec128 *)&vector_144.m256i_u64[2], 136);
                                            *(Vec128 *)&text_11[value_416 + 2304] = vector_141;
                                            *(Vec128 *)&text_11[value_416 + 2320] = vector_142;
                                            value_416 += 32;
                                        } while (32 * ((uint32)value_407 >> 3) != value_416);
                                        if (value_413 == value_407)
                                            goto LABEL_625;
                                    } else {
                                        value_413 = 0;
                                    }
                                    text_12 = (char *)buffer_6 + 4 * value_405;
                                    do {
                                        value_417 = *(uint32 *)&text_12[4 * value_413];
                                        *(uint32 *)&text_12[4 * value_413] = (uint64)(value_410 * value_417 + 0x8000000) >> 28;
                                        *(uint32 *)&text_12[4 * value_413++ + 2304] = value_417;
                                    } while (value_407 != value_413);
                                    goto LABEL_625;
                                }
                                if ((uint8)value_407 < 8u) {
                                    value_411 = 0;
                                    goto LABEL_645;
                                }
                                text_10 = (char *)buffer_6 + 4 * value_405;
                                value_415 = 0;
                                value_411 = (uint32)value_407 & 0xFFFFFFF8;
                                vector_137.m256i_i64[0] = value_410;
                                vector_137.m256i_i64[1] = value_410;
                                vector_137.m256i_i64[2] = value_410;
                                vector_137.m256i_i64[3] = value_410;
                                do {
                                    vector_138 =
                                        v256_psrlq(v256_paddq((Vec256)vector_4,
                                                              v256_pmuldq(vector_137, v256_pmovsxdq(*(Vec128 *)&text_10[value_415 + 16]))),
                                                   28);
                                    vector_139 =
                                        v256_psrlq(v256_paddq((Vec256)vector_4,
                                                              v256_pmuldq(vector_137, v256_pmovsxdq(*(Vec128 *)&text_10[value_415]))),
                                                   28);
                                    *(Vec128 *)&text_10[value_415 + 2320] =
                                        v_shufps(*(Vec128 *)vector_138.m256i_i8, *(Vec128 *)&vector_138.m256i_u64[2], 136);
                                    *(Vec128 *)&text_10[value_415 + 2304] =
                                        v_shufps(*(Vec128 *)vector_139.m256i_i8, *(Vec128 *)&vector_139.m256i_u64[2], 136);
                                    value_415 += 32;
                                } while (32 * ((uint32)value_407 >> 3) != value_415);
                                for (; value_407 != value_411; ++value_411)
                                LABEL_645:
                                    *((uint32 *)&buffer_6[288] + value_405 + value_411) =
                                        (uint64)(value_410 * *((int *)buffer_6 + value_405 + value_411) + 0x8000000) >> 28;
                            }
                        }
                    LABEL_625:
                        ++value_406;
                        value_405 += value_407;
                        if (value_405 >= 0x240)
                            goto LABEL_470;
                        continue;
                    }
                }
                value_373 = 0;
                value_374 = 0;
                pointer_36 = buffer_8;
                value_375 = 0;
                do {
                    value_377 = value_373++;
                    value_378 = AT(uint8, value_312, value_377);
                    if (value_378) {
                        value_376 = value_378;
                        value_379 = 0;
                        while (!pointer_36[value_379]) {
                            if (value_378 == ++value_379)
                                goto LABEL_552;
                        }
                        value_375 = value_373;
                    } else {
                        value_376 = 0;
                    }
                LABEL_552:
                    pointer_36 += value_376;
                    value_374 += value_378;
                } while (value_374 < 0x240);
                i = pointer_44;
                if (!value_375)
                    goto LABEL_608;
                value_380 = value_375;
                if (value_375 < 8) {
                    value_381 = 0;
                    goto LABEL_591;
                }
                if (value_375 < 0x40) {
                    value_381 = 0;
                    goto LABEL_588;
                }
                value_390 = 0;
                value_381 = value_375 & 0xFFFFFFC0;
                vector_125 = v256_pbroadcastw((Vec128)((uint16)value_309 & 0xFFFE));
                do {
                    *(Vec256 *)((char *)&src + value_390) = vector_125;
                    *(Vec256 *)&buffer_5[value_390 - 16] = vector_125;
                    *(uint128 *)&buffer_5[value_390 + 16] = *(uint128 *)vector_125.m256i_i8;
                    *(uint128 *)((char *)&value_488 + value_390) = *(uint128 *)&vector_125.m256i_u64[2];
                    *(Vec256 *)((char *)&vector_147 + value_390) = vector_125;
                    value_390 += 128;
                } while ((uint64)((uint32)value_380 >> 6) << 7 != value_390);
                vector_4 = vector_146;
                vector_5 = (Vec256)mp3_block_aea8c0;
                vector_6 = (Vec256)mp3_block_aebc40;
                vector_7 = (Vec256)mp3_block_aed1c0;
                value_44 = value_461;
                i = pointer_44;
                if (value_381 == value_380)
                    goto LABEL_608;
                if ((value_380 & 0x38) != 0) {
                LABEL_588:
                    value_391 = value_381;
                    value_381 = (uint32)value_380 & 0xFFFFFFF8;
                    vector_126 = v_pbroadcastw((Vec128)((uint16)value_309 & 0xFFFE));
                    do {
                        *(Vec128 *)((char *)src.m256_f32 + 2 * value_391) = vector_126;
                        value_391 += 8;
                    } while (value_381 != value_391);
                    vector_4 = vector_146;
                    vector_5 = (Vec256)mp3_block_aea8c0;
                    vector_6 = (Vec256)mp3_block_aebc40;
                    vector_7 = (Vec256)mp3_block_aed1c0;
                    value_44 = value_461;
                    i = pointer_44;
                    if (value_381 == value_380)
                        goto LABEL_608;
                }
                do
                LABEL_591:
                    *((uint16 *)src.m256_f32 + value_381++) = value_309 & 0xFFFE;
                while (value_380 != value_381);
                goto LABEL_608;
            }
        }
    LABEL_472:
        pointer_48 = buffer_6;
        pointer_46 = buffer_6;
        value_471 = 18 * value_483;
        value_459 = value_482;
        value_313 = value_480 + 2304 * value_483;
        pointer_47 = (float *)buffer_7;
        value_439 = 2304 * value_483 + value_481;
        value_462 = (uint64)&value_496;
        value_314 = 0;
        value_467 = 68;
        value_463 = 0;
        while (2) {
            value_453 = value_314;
            value_460 = 2304 * value_314;
            pointer_42 = (int *)&buffer_6[288 * value_314];
            value_315 = pointer_7[58 * value_314 + 9];
            mad_bit_read_54 = 58 * value_314;
            value_316 = 288;
            value_423 = value_315;
            if (value_315 != 2)
                goto LABEL_487;
            pointer_24 = (uint8 *)buffer_1[value_314];
            value_317 = pointer_44[mad_bit_read_54 + 8];
            value_318 = 0;
            if ((value_317 & 8) != 0) {
                for (j = 0; j < 0x24; j += value_320)
                    value_320 = *pointer_24++;
                value_319 = 2;
            } else {
                value_319 = 0;
            }
            LOW32(value_478) = value_319;
            HIGH32(value_478) = value_319;
            DWORD2(wide_17) = 0;
            *(uint64 *)&wide_17 = 0;
            value_479 = value_319;
            value_321 = value_319;
            value_322 = *pointer_24;
            pointer_25 = pointer_24 + 1;
            value_323 = 18LL * value_319;
            do {
                if (!value_322) {
                    value_322 = *pointer_25++;
                    value_318 = (value_318 + 1) % 3;
                }
                amount_1 = *((float *)pointer_46 + value_323);
                value_324 = *((uint32 *)&value_478 + value_318);
                value_325 = *((uint32 *)&wide_17 + value_318);
                *((uint32 *)&wide_17 + value_318) = value_325 + 1;
                src.m256_f32[18 * value_324 + 6 * value_318 + value_325] = amount_1;
                if ((uint32)value_325 == 5) {
                    *((uint32 *)&wide_17 + value_318) = 0;
                    *((uint32 *)&value_478 + value_318) = value_324 + 1;
                }
                --value_322;
                ++value_323;
            } while (value_323 != 576);
            memcpy((char *)pointer_42 + (uint32)(72 * value_321), (char *)&src + 72 * value_321, (uint32)(2304 - 72 * value_321));
            vector_4 = vector_146;
            vector_5 = (Vec256)mp3_block_aea8c0;
            vector_6 = (Vec256)mp3_block_aebc40;
            vector_7 = (Vec256)mp3_block_aed1c0;
            value_326 = value_453;
            value_316 = 18;
            if ((value_317 & 8) != 0) {
            LABEL_487:
                pointer_26 = (int *)&buffer_7[value_460];
                value_327 = -144LL - (uint64)pointer_42;
                pointer_27 = pointer_42 + 18;
                if (&buffer_7[value_460] <= (uint8 *)&pointer_42[value_316 * 2])
                    pointer_26 = &pointer_42[value_316 * 2];
                value_328 = (int *)((char *)pointer_26 + value_327) != 0;
                *(uint128 *)(&value_329 - 1) = (uint64)pointer_26 + value_327 - value_328;
                value_331 = value_328 + value_330 / 0x48 + 1;
                if (value_331 < 4) {
                    vector_9 = (Vec256)mp3_block_aea2e0;
                    vector_10 = (Vec256)mp3_block_ae84e0;
                    vector_11 = (Vec256)mp3_block_aed820;
                    vector_12 = (Vec256)mp3_block_aebe60;
                    pointer_28 = pointer_44;
                    *(uint128 *)vector_13.m256i_i8 = 0u;
                    vector_13.m256i_i64[2] = 0;
                    vector_13.m256i_i64[3] = 0;
                    goto LABEL_496;
                }
                pointer_29 = (float *)&pointer_48[value_316];
                value_332 = value_328;
                value_333 = value_328 + 1;
                value_334 = -value_332;
                pointer_27 += 18 * (value_331 & 0xFFFFFFFFFFFFFFFCLL);
                if (pointer_47 > pointer_29)
                    pointer_29 = pointer_47;
                *(uint128 *)(&value_329 - 1) = (uint64)pointer_29 + value_459 + value_334;
                value_336 = value_335;
                pointer_30 = (int32 *)value_462;
                value_337 = value_333 + value_336 / 0x48;
                pointer_28 = pointer_44;
                value_338 = value_337 & 0xFFFFFFFFFFFFFFFCLL;
                do {
                    vector_14.m128i_i32[0] = *(pointer_30 - 62);
                    vector_15 = (Vec128)(uint32) * (pointer_30 - 61);
                    vector_16.m256i_i64[0] = 230181505;
                    vector_16.m256i_i64[1] = 230181505;
                    vector_16.m256i_i64[2] = 230181505;
                    vector_16.m256i_i64[3] = 230181505;
                    vector_17.m256i_i64[0] = 0xFFFFFFFF7C4A019LL;
                    vector_17.m256i_i64[1] = 0xFFFFFFFF7C4A019LL;
                    vector_17.m256i_i64[2] = 0xFFFFFFFF7C4A019LL;
                    vector_17.m256i_i64[3] = 0xFFFFFFFF7C4A019LL;
                    vector_18.m256i_i64[0] = 0xFFFFFFFFFF0D84CLL;
                    vector_18.m256i_i64[1] = 0xFFFFFFFFFF0D84CLL;
                    vector_18.m256i_i64[2] = 0xFFFFFFFFFF0D84CLL;
                    vector_18.m256i_i64[3] = 0xFFFFFFFFFF0D84CLL;
                    vector_14.m128i_i32[1] = *(pointer_30 - 44);
                    vector_15.m128i_i32[1] = *(pointer_30 - 43);
                    vector_14.m128i_i32[2] = *(pointer_30 - 26);
                    vector_15.m128i_i32[2] = *(pointer_30 - 25);
                    vector_14.m128i_i32[3] = *(pointer_30 - 8);
                    vector_19 = vector_15;
                    vector_19.m128i_i32[3] = *(pointer_30 - 7);
                    vector_20 = v256_pmovsxdq(vector_14);
                    vector_21 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_20, vector_16)), 28);
                    vector_22 = (Vec128)v_shufps(*(Vec128 *)vector_21.m256i_i8, *(Vec128 *)&vector_21.m256i_u64[2], 136);
                    vector_23 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_19));
                    vector_21.m256i_i64[0] = 0xFFFFFFF;
                    vector_21.m256i_i64[1] = 0xFFFFFFF;
                    vector_21.m256i_i64[2] = 0xFFFFFFF;
                    vector_21.m256i_i64[3] = 0xFFFFFFF;
                    vector_24 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_19), vector_16)), 28);
                    vector_25 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_17, vector_23)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_23, vector_21),
                                                                            v256_pmuludq(vector_17, v256_psrlq(vector_23, 32))),
                                                                 32)),
                                           28);
                    vector_26 =
                        v_paddd((Vec128)v_shufps(*(Vec128 *)vector_25.m256i_i8, *(Vec128 *)&vector_25.m256i_u64[2], 136), vector_22);
                    vector_25.m256i_i64[0] = 236690815;
                    vector_25.m256i_i64[1] = 236690815;
                    vector_25.m256i_i64[2] = 236690815;
                    vector_25.m256i_i64[3] = 236690815;
                    vector_27 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_17, vector_20)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_20, vector_21),
                                                                            v256_pmuludq(vector_17, v256_psrlq(vector_20, 32))),
                                                                 32)),
                                           28);
                    vector_28.m128i_i32[0] = *(pointer_30 - 60);
                    vector_29 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_27.m256i_i8, *(Vec128 *)&vector_27.m256i_u64[2], 136));
                    vector_19.m128i_i32[0] = *(pointer_30 - 63);
                    vector_28.m128i_i32[1] = *(pointer_30 - 42);
                    vector_19.m128i_i32[1] = *(pointer_30 - 45);
                    vector_28.m128i_i32[2] = *(pointer_30 - 24);
                    vector_19.m128i_i32[2] = *(pointer_30 - 27);
                    vector_28.m128i_i32[3] = *(pointer_30 - 6);
                    vector_19.m128i_i32[3] = *(pointer_30 - 9);
                    vector_30 = v256_pmovsxdq(vector_19);
                    vector_31 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_30, vector_25)), 28);
                    vector_32 = (Vec128)v_shufps(*(Vec128 *)vector_31.m256i_i8, *(Vec128 *)&vector_31.m256i_u64[2], 136);
                    vector_33 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_28));
                    vector_31.m256i_i64[0] = 0xFFFFFFFF873C92ELL;
                    vector_31.m256i_i64[1] = 0xFFFFFFFF873C92ELL;
                    vector_31.m256i_i64[2] = 0xFFFFFFFF873C92ELL;
                    vector_31.m256i_i64[3] = 0xFFFFFFFF873C92ELL;
                    vector_34 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_33, vector_31), (Vec256)vector_4),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_33, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_33, 32), vector_31)),
                                                                 32)),
                                           28);
                    vector_35 =
                        v_paddd((Vec128)v_shufps(*(Vec128 *)vector_34.m256i_i8, *(Vec128 *)&vector_34.m256i_u64[2], 136), vector_32);
                    *(uint64 *)(pointer_30 - 63) = v_punpckldq(vector_35, vector_26).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 45) = v_pblendd(v_pshufd(vector_35, 85), vector_26, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 27) = v_punpckhdq(vector_35, vector_26).m128i_u64[0];
                    vector_34.m256i_i64[0] = 0xFFFFFFFFAFC67ECLL;
                    vector_34.m256i_i64[1] = 0xFFFFFFFFAFC67ECLL;
                    vector_34.m256i_i64[2] = 0xFFFFFFFFAFC67ECLL;
                    vector_34.m256i_i64[3] = 0xFFFFFFFFAFC67ECLL;
                    *(uint64 *)(pointer_30 - 9) = v_pblendd(v_pshufd(vector_35, 255), v_pshufd(vector_26, 238), 2).m128i_u64[0];
                    vector_36 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_28), vector_25)), 28);
                    vector_37 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_30, vector_31)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_30, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_30, 32), vector_31)),
                                                                 32)),
                                           28);
                    vector_16.m256i_i64[0] = 254913999;
                    vector_16.m256i_i64[1] = 254913999;
                    vector_16.m256i_i64[2] = 254913999;
                    vector_16.m256i_i64[3] = 254913999;
                    vector_38 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_36.m256i_i8, *(Vec128 *)&vector_36.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_37.m256i_i8, *(Vec128 *)&vector_37.m256i_u64[2], 136));
                    *(uint64 *)(pointer_30 - 61) = v_punpckldq(vector_29, vector_38).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 43) = v_pblendd(v_pshufd(vector_29, 85), vector_38, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 25) = v_punpckhdq(vector_29, vector_38).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 7) = v_pblendd(v_pshufd(vector_29, 255), v_pshufd(vector_38, 238), 2).m128i_u64[0];
                    vector_29.m128i_i32[0] = *(pointer_30 - 64);
                    vector_39 = (Vec128)(uint32) * (pointer_30 - 59);
                    vector_29.m128i_i32[1] = *(pointer_30 - 46);
                    vector_39.m128i_i32[1] = *(pointer_30 - 41);
                    vector_29.m128i_i32[2] = *(pointer_30 - 28);
                    vector_39.m128i_i32[2] = *(pointer_30 - 23);
                    vector_29.m128i_i32[3] = *(pointer_30 - 10);
                    vector_40 = vector_39;
                    vector_40.m128i_i32[3] = *(pointer_30 - 5);
                    vector_41 = v256_pmovsxdq(vector_29);
                    vector_42 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_40));
                    vector_43 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_41, vector_16)), 28);
                    vector_44 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_40), vector_16)), 28);
                    vector_45 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_34, vector_42)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_42, vector_21),
                                                                            v256_pmuludq(vector_34, v256_psrlq(vector_42, 32))),
                                                                 32)),
                                           28);
                    vector_46 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_45.m256i_i8, *(Vec128 *)&vector_45.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_43.m256i_i8, *(Vec128 *)&vector_43.m256i_u64[2], 136));
                    vector_45.m256i_i64[0] = 263956501;
                    vector_45.m256i_i64[1] = 263956501;
                    vector_45.m256i_i64[2] = 263956501;
                    vector_45.m256i_i64[3] = 263956501;
                    vector_47 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_34, vector_41)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_41, vector_21),
                                                                            v256_pmuludq(vector_34, v256_psrlq(vector_41, 32))),
                                                                 32)),
                                           28);
                    vector_28.m128i_i32[0] = *(pointer_30 - 58);
                    vector_48 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_44.m256i_i8, *(Vec128 *)&vector_44.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_47.m256i_i8, *(Vec128 *)&vector_47.m256i_u64[2], 136));
                    vector_40.m128i_i32[0] = *(pointer_30 - 65);
                    vector_28.m128i_i32[1] = *(pointer_30 - 40);
                    vector_40.m128i_i32[1] = *(pointer_30 - 47);
                    vector_28.m128i_i32[2] = *(pointer_30 - 22);
                    vector_40.m128i_i32[2] = *(pointer_30 - 29);
                    vector_28.m128i_i32[3] = *(pointer_30 - 4);
                    vector_40.m128i_i32[3] = *(pointer_30 - 11);
                    vector_49 = v256_pmovsxdq(vector_40);
                    vector_50 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_49, vector_45)), 28);
                    vector_51 = (Vec128)v_shufps(*(Vec128 *)vector_50.m256i_i8, *(Vec128 *)&vector_50.m256i_u64[2], 136);
                    vector_52 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_28));
                    vector_50.m256i_i64[0] = 0xFFFFFFFFD16E22FLL;
                    vector_50.m256i_i64[1] = 0xFFFFFFFFD16E22FLL;
                    vector_50.m256i_i64[2] = 0xFFFFFFFFD16E22FLL;
                    vector_50.m256i_i64[3] = 0xFFFFFFFFD16E22FLL;
                    vector_53 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_52, vector_50), (Vec256)vector_4),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_52, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_52, 32), vector_50)),
                                                                 32)),
                                           28);
                    vector_54 =
                        v_paddd((Vec128)v_shufps(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2], 136), vector_51);
                    *(uint64 *)(pointer_30 - 65) = v_punpckldq(vector_54, vector_46).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 47) = v_pblendd(v_pshufd(vector_54, 85), vector_46, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 29) = v_punpckhdq(vector_54, vector_46).m128i_u64[0];
                    vector_53.m256i_i64[0] = 0xFFFFFFFFE7C9FC6LL;
                    vector_53.m256i_i64[1] = 0xFFFFFFFFE7C9FC6LL;
                    vector_53.m256i_i64[2] = 0xFFFFFFFFE7C9FC6LL;
                    vector_53.m256i_i64[3] = 0xFFFFFFFFE7C9FC6LL;
                    *(uint64 *)(pointer_30 - 11) = v_pblendd(v_pshufd(vector_54, 255), v_pshufd(vector_46, 238), 2).m128i_u64[0];
                    vector_55 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_28), vector_45)), 28);
                    vector_56 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_49, vector_50)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_49, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_49, 32), vector_50)),
                                                                 32)),
                                           28);
                    vector_16.m256i_i64[0] = 267232279;
                    vector_16.m256i_i64[1] = 267232279;
                    vector_16.m256i_i64[2] = 267232279;
                    vector_16.m256i_i64[3] = 267232279;
                    vector_57 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_56.m256i_i8, *(Vec128 *)&vector_56.m256i_u64[2], 136));
                    *(uint64 *)(pointer_30 - 59) = v_punpckldq(vector_48, vector_57).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 41) = v_pblendd(v_pshufd(vector_48, 85), vector_57, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 23) = v_punpckhdq(vector_48, vector_57).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 5) = v_pblendd(v_pshufd(vector_48, 255), v_pshufd(vector_57, 238), 2).m128i_u64[0];
                    vector_48.m128i_i32[0] = *(pointer_30 - 66);
                    vector_58 = (Vec128)(uint32) * (pointer_30 - 57);
                    vector_48.m128i_i32[1] = *(pointer_30 - 48);
                    vector_58.m128i_i32[1] = *(pointer_30 - 39);
                    vector_48.m128i_i32[2] = *(pointer_30 - 30);
                    vector_58.m128i_i32[2] = *(pointer_30 - 21);
                    vector_48.m128i_i32[3] = *(pointer_30 - 12);
                    vector_59 = vector_58;
                    vector_59.m128i_i32[3] = *(pointer_30 - 3);
                    vector_60 = v256_pmovsxdq(vector_48);
                    vector_61 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_59));
                    vector_62 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_60, vector_16)), 28);
                    vector_63 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_59), vector_16)), 28);
                    vector_64 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_53, vector_61)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_61, vector_21),
                                                                            v256_pmuludq(vector_53, v256_psrlq(vector_61, 32))),
                                                                 32)),
                                           28);
                    vector_65 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_64.m256i_i8, *(Vec128 *)&vector_64.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_62.m256i_i8, *(Vec128 *)&vector_62.m256i_u64[2], 136));
                    vector_64.m256i_i64[0] = 268210120;
                    vector_64.m256i_i64[1] = 268210120;
                    vector_64.m256i_i64[2] = 268210120;
                    vector_64.m256i_i64[3] = 268210120;
                    vector_66 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_53, vector_60)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_60, vector_21),
                                                                            v256_pmuludq(vector_53, v256_psrlq(vector_60, 32))),
                                                                 32)),
                                           28);
                    vector_28.m128i_i32[0] = *(pointer_30 - 56);
                    vector_67 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_63.m256i_i8, *(Vec128 *)&vector_63.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_66.m256i_i8, *(Vec128 *)&vector_66.m256i_u64[2], 136));
                    vector_59.m128i_i32[0] = *(pointer_30 - 67);
                    vector_28.m128i_i32[1] = *(pointer_30 - 38);
                    vector_59.m128i_i32[1] = *(pointer_30 - 49);
                    vector_28.m128i_i32[2] = *(pointer_30 - 20);
                    vector_59.m128i_i32[2] = *(pointer_30 - 31);
                    vector_28.m128i_i32[3] = *(pointer_30 - 2);
                    vector_59.m128i_i32[3] = *(pointer_30 - 13);
                    vector_68 = v256_pmovsxdq(vector_59);
                    vector_69 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_68, vector_64)), 28);
                    vector_70 = (Vec128)v_shufps(*(Vec128 *)vector_69.m256i_i8, *(Vec128 *)&vector_69.m256i_u64[2], 136);
                    vector_71 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_28));
                    vector_69.m256i_i64[0] = 0xFFFFFFFFF583479LL;
                    vector_69.m256i_i64[1] = 0xFFFFFFFFF583479LL;
                    vector_69.m256i_i64[2] = 0xFFFFFFFFF583479LL;
                    vector_69.m256i_i64[3] = 0xFFFFFFFFF583479LL;
                    vector_72 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_71, vector_69), (Vec256)vector_4),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_71, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_71, 32), vector_69)),
                                                                 32)),
                                           28);
                    vector_73 =
                        v_paddd((Vec128)v_shufps(*(Vec128 *)vector_72.m256i_i8, *(Vec128 *)&vector_72.m256i_u64[2], 136), vector_70);
                    *(uint64 *)(pointer_30 - 67) = v_punpckldq(vector_73, vector_65).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 49) = v_pblendd(v_pshufd(vector_73, 85), vector_65, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 31) = v_punpckhdq(vector_73, vector_65).m128i_u64[0];
                    vector_72.m256i_i64[0] = 0xFFFFFFFFFC5D7B9LL;
                    vector_72.m256i_i64[1] = 0xFFFFFFFFFC5D7B9LL;
                    vector_72.m256i_i64[2] = 0xFFFFFFFFFC5D7B9LL;
                    vector_72.m256i_i64[3] = 0xFFFFFFFFFC5D7B9LL;
                    *(uint64 *)(pointer_30 - 13) = v_pblendd(v_pshufd(vector_73, 255), v_pshufd(vector_65, 238), 2).m128i_u64[0];
                    vector_74 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_28), vector_64)), 28);
                    vector_75 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_68, vector_69)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_68, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_68, 32), vector_69)),
                                                                 32)),
                                           28);
                    vector_16.m256i_i64[0] = 268408396;
                    vector_16.m256i_i64[1] = 268408396;
                    vector_16.m256i_i64[2] = 268408396;
                    vector_16.m256i_i64[3] = 268408396;
                    vector_76 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_74.m256i_i8, *(Vec128 *)&vector_74.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_75.m256i_i8, *(Vec128 *)&vector_75.m256i_u64[2], 136));
                    *(uint64 *)(pointer_30 - 57) = v_punpckldq(vector_67, vector_76).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 39) = v_pblendd(v_pshufd(vector_67, 85), vector_76, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 21) = v_punpckhdq(vector_67, vector_76).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 3) = v_pblendd(v_pshufd(vector_67, 255), v_pshufd(vector_76, 238), 2).m128i_u64[0];
                    vector_67.m128i_i32[0] = *(pointer_30 - 68);
                    vector_77 = (Vec128)(uint32) * (pointer_30 - 55);
                    vector_67.m128i_i32[1] = *(pointer_30 - 50);
                    vector_77.m128i_i32[1] = *(pointer_30 - 37);
                    vector_67.m128i_i32[2] = *(pointer_30 - 32);
                    vector_77.m128i_i32[2] = *(pointer_30 - 19);
                    vector_67.m128i_i32[3] = *(pointer_30 - 14);
                    vector_78 = vector_77;
                    vector_78.m128i_i32[3] = *(pointer_30 - 1);
                    vector_79 = v256_pmovsxdq(vector_67);
                    vector_80 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_78));
                    vector_81 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_79, vector_16)), 28);
                    vector_82 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_78), vector_16)), 28);
                    vector_83 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_72, vector_80)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_80, vector_21),
                                                                            v256_pmuludq(vector_72, v256_psrlq(vector_80, 32))),
                                                                 32)),
                                           28);
                    vector_84 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_83.m256i_i8, *(Vec128 *)&vector_83.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_81.m256i_i8, *(Vec128 *)&vector_81.m256i_u64[2], 136));
                    vector_83.m256i_i64[0] = 268433619;
                    vector_83.m256i_i64[1] = 268433619;
                    vector_83.m256i_i64[2] = 268433619;
                    vector_83.m256i_i64[3] = 268433619;
                    vector_85 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_72, vector_79)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_79, vector_21),
                                                                            v256_pmuludq(vector_72, v256_psrlq(vector_79, 32))),
                                                                 32)),
                                           28);
                    vector_28.m128i_i32[0] = *(pointer_30 - 54);
                    vector_86 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_82.m256i_i8, *(Vec128 *)&vector_82.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_85.m256i_i8, *(Vec128 *)&vector_85.m256i_u64[2], 136));
                    vector_78.m128i_i32[0] = *(pointer_30 - 69);
                    vector_28.m128i_i32[1] = *(pointer_30 - 36);
                    vector_78.m128i_i32[1] = *(pointer_30 - 51);
                    vector_28.m128i_i32[2] = *(pointer_30 - 18);
                    vector_78.m128i_i32[2] = *(pointer_30 - 33);
                    vector_28.m128i_i32[3] = *pointer_30;
                    vector_78.m128i_i32[3] = *(pointer_30 - 15);
                    vector_87 = v256_pmovsxdq(v_psubd((Vec128)0LL, vector_28));
                    vector_88 = v256_pmovsxdq(vector_78);
                    vector_89 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(vector_88, vector_83)), 28);
                    vector_90 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_87, vector_18), (Vec256)vector_4),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_87, vector_21),
                                                                            v256_pmuludq(v256_psrlq(vector_87, 32), vector_18)),
                                                                 32)),
                                           28);
                    vector_91 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_90.m256i_i8, *(Vec128 *)&vector_90.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_89.m256i_i8, *(Vec128 *)&vector_89.m256i_u64[2], 136));
                    *(uint64 *)(pointer_30 - 69) = v_punpckldq(vector_91, vector_84).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 51) = v_pblendd(v_pshufd(vector_91, 85), vector_84, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 33) = v_punpckhdq(vector_91, vector_84).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 15) = v_pblendd(v_pshufd(vector_91, 255), v_pshufd(vector_84, 238), 2).m128i_u64[0];
                    vector_92 = v256_psrlq(v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(vector_28), vector_83)), 28);
                    vector_93 = v256_psrlq(v256_paddq(v256_paddq((Vec256)vector_4, v256_pmuludq(vector_18, vector_88)),
                                                      v256_psllq(v256_paddq(v256_pmuludq(vector_88, vector_21),
                                                                            v256_pmuludq(vector_18, v256_psrlq(vector_88, 32))),
                                                                 32)),
                                           28);
                    vector_94 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_92.m256i_i8, *(Vec128 *)&vector_92.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_93.m256i_i8, *(Vec128 *)&vector_93.m256i_u64[2], 136));
                    *(uint64 *)(pointer_30 - 55) = v_punpckldq(vector_86, vector_94).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 37) = v_pblendd(v_pshufd(vector_86, 85), vector_94, 2).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 19) = v_punpckhdq(vector_86, vector_94).m128i_u64[0];
                    *(uint64 *)(pointer_30 - 1) = v_pblendd(v_pshufd(vector_86, 255), v_pshufd(vector_94, 238), 2).m128i_u64[0];
                    pointer_30 += 72;
                    value_338 -= 4LL;
                } while (value_338);
                vector_7 = (Vec256)mp3_block_aed1c0;
                vector_9 = (Vec256)mp3_block_aea2e0;
                vector_10 = (Vec256)mp3_block_ae84e0;
                vector_5 = (Vec256)mp3_block_aea8c0;
                vector_6 = (Vec256)mp3_block_aebc40;
                vector_11 = (Vec256)mp3_block_aed820;
                vector_12 = (Vec256)mp3_block_aebe60;
                *(uint128 *)vector_13.m256i_i8 = 0u;
                vector_13.m256i_i64[2] = 0;
                vector_13.m256i_i64[3] = 0;
                if (value_331 != (value_331 & 0xFFFFFFFFFFFFFFFCLL)) {
                    do {
                    LABEL_496:
                        vector_95 = v256_pmovsxdq(*((Vec128 *)pointer_27 - 2));
                        vector_96 = v256_pmovsxdq(*((Vec128 *)pointer_27 - 1));
                        vector_97 = v256_paddq((Vec256)vector_4, v256_pmuldq(vector_95, vector_6));
                        vector_98 = v256_paddq((Vec256)vector_4, v256_pmuldq(vector_96, vector_5));
                        vector_99 = v256_perm2i128(vector_97, vector_98, 49);
                        wide_6 = *(uint128 *)vector_98.m256i_i8;
                        *(uint128 *)vector_98.m256i_i8 = *(uint128 *)vector_97.m256i_i8;
                        *(uint128 *)&vector_98.m256i_u64[2] = wide_6;
                        vector_100 = v256_psubd(vector_13, *(Vec256 *)pointer_27);
                        vector_101 = v256_pmovsxdq(*(Vec128 *)vector_100.m256i_i8);
                        vector_102 = v256_shufps((Vec256)v256_psrlq(vector_98, 28), (Vec256)v256_psrlq(vector_99, 28), 136);
                        vector_103 = vector_7;
                        vector_104 = v256_pmovsxdq(*(Vec128 *)&vector_100.m256i_u64[2]);
                        vector_98.m256i_i64[0] = 0xFFFFFFF;
                        vector_98.m256i_i64[1] = 0xFFFFFFF;
                        vector_98.m256i_i64[2] = 0xFFFFFFF;
                        vector_98.m256i_i64[3] = 0xFFFFFFF;
                        vector_145 = vector_102;
                        vector_105 = v256_paddq(
                            v256_paddq((Vec256)vector_4, v256_pmuludq(vector_12, vector_101)),
                            v256_psllq(v256_paddq(v256_pmuludq(v256_psrlq(vector_101, 32), vector_12), v256_pmuludq(vector_101, vector_98)),
                                       32));
                        vector_106 = v256_paddq(
                            v256_paddq((Vec256)vector_4, v256_pmuludq(vector_104, vector_11)),
                            v256_psllq(v256_paddq(v256_pmuludq(vector_104, vector_98), v256_pmuludq(vector_11, v256_psrlq(vector_104, 32))),
                                       32));
                        vector_107 = v256_perm2i128(vector_105, vector_106, 49);
                        wide_7 = *(uint128 *)vector_106.m256i_i8;
                        *(uint128 *)vector_106.m256i_i8 = *(uint128 *)vector_105.m256i_i8;
                        *(uint128 *)&vector_106.m256i_u64[2] = wide_7;
                        vector_108 = (Vec256)v256_psrlq(vector_107, 28);
                        vector_7 = vector_103;
                        *((Vec256 *)pointer_27 - 1) = v256_paddd(
                            v256_permpd((Vec256)v256_shufps(vector_108, (Vec256)v256_psrlq(vector_106, 28), 34), 78), (Vec256)vector_102);
                        vector_109 =
                            v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(*(Vec128 *)pointer_27), (Vec256)mp3_block_aea8e0));
                        vector_110 = v256_paddq((Vec256)vector_4, v256_pmuldq(v256_pmovzxdq(*((Vec128 *)pointer_27 + 1)), vector_103));
                        vector_111 = v256_perm2i128(vector_109, vector_110, 49);
                        *(uint128 *)&vector_109.m256i_u64[2] = *(uint128 *)vector_110.m256i_i8;
                        vector_112 = (Vec256)v256_shufps((Vec256)v256_psrlq(vector_109, 28), (Vec256)v256_psrlq(vector_111, 28), 136);
                        *(uint128 *)vector_13.m256i_i8 = 0u;
                        vector_13.m256i_i64[2] = 0;
                        vector_13.m256i_i64[3] = 0;
                        vector_113 = v256_paddq(
                            v256_paddq((Vec256)vector_4, v256_pmuludq(vector_10, vector_95)),
                            v256_psllq(v256_paddq(v256_pmuludq(vector_95, vector_98), v256_pmuludq(vector_10, v256_psrlq(vector_95, 32))),
                                       32));
                        vector_114 = v256_paddq(
                            v256_paddq((Vec256)vector_4, v256_pmuludq(vector_96, vector_9)),
                            v256_psllq(v256_paddq(v256_pmuludq(vector_96, vector_98), v256_pmuludq(vector_9, v256_psrlq(vector_96, 32))),
                                       32));
                        vector_115 = v256_perm2i128(vector_113, vector_114, 49);
                        wide_8 = *(uint128 *)vector_114.m256i_i8;
                        *(uint128 *)vector_114.m256i_i8 = *(uint128 *)vector_113.m256i_i8;
                        *(uint128 *)&vector_114.m256i_u64[2] = wide_8;
                        *(Vec256 *)pointer_27 = v256_paddd(
                            v256_permpd((Vec256)v256_shufps((Vec256)v256_psrlq(vector_115, 28), (Vec256)v256_psrlq(vector_114, 28), 34),
                                        78),
                            vector_112);
                        pointer_27 += 18;
                    } while ((uint64)pointer_27 < value_329);
                }
                value_326 = value_453;
                value_317 = pointer_28[mad_bit_read_54 + 8];
            }
            *(uint64 *)vector_145.m256_f32 = 9 * value_326;
            value_339 = value_461 + 4608 * value_326;
            value_466 = value_471 << 7;
            pointer_31 = (uint32 *)((value_471 << 7) + value_339 + 60);
            if (value_423 != 2 || (value_317 & 8) != 0) {
                value_342 = value_423;
                if ((value_317 & 8) != 0)
                    value_342 = 0;
                value_343 = value_342;
                value_341 = AT(uint64, value_461, 9280);
                III_imdct_l(pointer_42, &src, value_342);
                value_344 = value_460;
                pointer_32 = (int *)((char *)&buffer_6[9] + value_460);
                *pointer_31 = LOW32(src.m256_f32[0]) + AT(uint32, value_341, value_460);
                AT(uint32, value_341, value_344) = *(uint32 *)&buffer_5[24];
                pointer_31[32] = LOW32(src.m256_f32[1]) + *(uint32 *)(value_341 + value_344 + 4);
                *(uint32 *)(value_341 + value_344 + 4) = value_487;
                pointer_31[64] = LOW32(src.m256_f32[2]) + *(uint32 *)(value_341 + value_344 + 8);
                *(uint32 *)(value_341 + value_344 + 8) = value_488;
                pointer_31[96] = LOW32(src.m256_f32[3]) + *(uint32 *)(value_341 + value_344 + 12);
                *(uint32 *)(value_341 + value_344 + 12) = value_489;
                pointer_31[128] = LOW32(src.m256_f32[4]) + *(uint32 *)(value_341 + value_344 + 16);
                *(uint32 *)(value_341 + value_344 + 16) = value_490;
                pointer_31[160] = LOW32(src.m256_f32[5]) + *(uint32 *)(value_341 + value_344 + 20);
                *(uint32 *)(value_341 + value_344 + 20) = value_491;
                pointer_31[192] = LOW32(src.m256_f32[6]) + *(uint32 *)(value_341 + value_344 + 24);
                *(float *)(value_341 + value_344 + 24) = vector_147.m256_f32[0];
                pointer_31[224] = LOW32(src.m256_f32[7]) + *(uint32 *)(value_341 + value_344 + 28);
                *(float *)(value_341 + value_344 + 28) = vector_147.m256_f32[1];
                pointer_31[256] = wide_18 + *(uint32 *)(value_341 + value_344 + 32);
                *(float *)(value_341 + value_344 + 32) = vector_147.m256_f32[2];
                pointer_31[288] = DWORD1(wide_18) + *(uint32 *)(value_341 + value_344 + 36);
                *(float *)(value_341 + value_344 + 36) = vector_147.m256_f32[3];
                pointer_31[320] = DWORD2(wide_18) + *(uint32 *)(value_341 + value_344 + 40);
                *(float *)(value_341 + value_344 + 40) = vector_147.m256_f32[4];
                pointer_31[352] = HIGH32(wide_18) + *(uint32 *)(value_341 + value_344 + 44);
                *(float *)(value_341 + value_344 + 44) = vector_147.m256_f32[5];
                pointer_31[384] = *(uint32 *)buffer_5 + *(uint32 *)(value_341 + value_344 + 48);
                *(float *)(value_341 + value_344 + 48) = vector_147.m256_f32[6];
                pointer_31[416] = *(uint32 *)&buffer_5[4] + *(uint32 *)(value_341 + value_344 + 52);
                *(float *)(value_341 + value_344 + 52) = vector_147.m256_f32[7];
                pointer_31[448] = *(uint32 *)&buffer_5[8] + *(uint32 *)(value_341 + value_344 + 56);
                *(uint32 *)(value_341 + value_344 + 56) = value_492;
                pointer_31[480] = *(uint32 *)&buffer_5[12] + *(uint32 *)(value_341 + value_344 + 60);
                *(uint32 *)(value_341 + value_344 + 60) = value_493;
                pointer_31[512] = *(uint32 *)&buffer_5[16] + *(uint32 *)(value_341 + value_344 + 64);
                *(uint32 *)(value_341 + value_344 + 64) = value_494;
                pointer_31[544] = *(uint32 *)&buffer_5[20] + *(uint32 *)(value_341 + value_344 + 68);
                *(uint32 *)(value_341 + value_344 + 68) = value_495;
                III_imdct_l(pointer_32, &src, value_343);
            } else {
                III_imdct_s(pointer_42, &src);
                value_340 = value_460;
                value_341 = AT(uint64, value_461, 9280);
                text_4 = (char *)&buffer_6[9] + value_460;
                *pointer_31 = LOW32(src.m256_f32[0]) + AT(uint32, value_341, value_460);
                AT(uint32, value_341, value_340) = *(uint32 *)&buffer_5[24];
                pointer_31[32] = LOW32(src.m256_f32[1]) + *(uint32 *)(value_341 + value_340 + 4);
                *(uint32 *)(value_341 + value_340 + 4) = value_487;
                pointer_31[64] = LOW32(src.m256_f32[2]) + *(uint32 *)(value_341 + value_340 + 8);
                *(uint32 *)(value_341 + value_340 + 8) = value_488;
                pointer_31[96] = LOW32(src.m256_f32[3]) + *(uint32 *)(value_341 + value_340 + 12);
                *(uint32 *)(value_341 + value_340 + 12) = value_489;
                pointer_31[128] = LOW32(src.m256_f32[4]) + *(uint32 *)(value_341 + value_340 + 16);
                *(uint32 *)(value_341 + value_340 + 16) = value_490;
                pointer_31[160] = LOW32(src.m256_f32[5]) + *(uint32 *)(value_341 + value_340 + 20);
                *(uint32 *)(value_341 + value_340 + 20) = value_491;
                pointer_31[192] = LOW32(src.m256_f32[6]) + *(uint32 *)(value_341 + value_340 + 24);
                *(float *)(value_341 + value_340 + 24) = vector_147.m256_f32[0];
                pointer_31[224] = LOW32(src.m256_f32[7]) + *(uint32 *)(value_341 + value_340 + 28);
                *(float *)(value_341 + value_340 + 28) = vector_147.m256_f32[1];
                pointer_31[256] = wide_18 + *(uint32 *)(value_341 + value_340 + 32);
                *(float *)(value_341 + value_340 + 32) = vector_147.m256_f32[2];
                pointer_31[288] = DWORD1(wide_18) + *(uint32 *)(value_341 + value_340 + 36);
                *(float *)(value_341 + value_340 + 36) = vector_147.m256_f32[3];
                pointer_31[320] = DWORD2(wide_18) + *(uint32 *)(value_341 + value_340 + 40);
                *(float *)(value_341 + value_340 + 40) = vector_147.m256_f32[4];
                pointer_31[352] = HIGH32(wide_18) + *(uint32 *)(value_341 + value_340 + 44);
                *(float *)(value_341 + value_340 + 44) = vector_147.m256_f32[5];
                pointer_31[384] = *(uint32 *)buffer_5 + *(uint32 *)(value_341 + value_340 + 48);
                *(float *)(value_341 + value_340 + 48) = vector_147.m256_f32[6];
                pointer_31[416] = *(uint32 *)&buffer_5[4] + *(uint32 *)(value_341 + value_340 + 52);
                *(float *)(value_341 + value_340 + 52) = vector_147.m256_f32[7];
                pointer_31[448] = *(uint32 *)&buffer_5[8] + *(uint32 *)(value_341 + value_340 + 56);
                *(uint32 *)(value_341 + value_340 + 56) = value_492;
                pointer_31[480] = *(uint32 *)&buffer_5[12] + *(uint32 *)(value_341 + value_340 + 60);
                *(uint32 *)(value_341 + value_340 + 60) = value_493;
                pointer_31[512] = *(uint32 *)&buffer_5[16] + *(uint32 *)(value_341 + value_340 + 64);
                *(uint32 *)(value_341 + value_340 + 64) = value_494;
                pointer_31[544] = *(uint32 *)&buffer_5[20] + *(uint32 *)(value_341 + value_340 + 68);
                *(uint32 *)(value_341 + value_340 + 68) = value_495;
                III_imdct_s(text_4, &src);
            }
            vector_4 = vector_146;
            vector_5 = (Vec256)mp3_block_aea8c0;
            vector_6 = (Vec256)mp3_block_aebc40;
            vector_7 = (Vec256)mp3_block_aed1c0;
            pointer_7 = pointer_44;
            value_345 = *(uint64 *)vector_145.m256_f32 << 8;
            *(uint32 *)(value_466 + value_339 + 64) =
                LOW32(src.m256_f32[0]) + *(uint32 *)(value_341 + (*(uint64 *)vector_145.m256_f32 << 8) + 72);
            value_44 = value_461;
            *(uint32 *)(value_341 + value_345 + 72) = *(uint32 *)&buffer_5[24];
            pointer_31[33] = LOW32(src.m256_f32[1]) + *(uint32 *)(value_341 + value_345 + 76);
            *(uint32 *)(value_341 + value_345 + 76) = value_487;
            pointer_31[65] = LOW32(src.m256_f32[2]) + *(uint32 *)(value_341 + value_345 + 80);
            *(uint32 *)(value_341 + value_345 + 80) = value_488;
            pointer_31[97] = LOW32(src.m256_f32[3]) + *(uint32 *)(value_341 + value_345 + 84);
            *(uint32 *)(value_341 + value_345 + 84) = value_489;
            pointer_31[129] = LOW32(src.m256_f32[4]) + *(uint32 *)(value_341 + value_345 + 88);
            *(uint32 *)(value_341 + value_345 + 88) = value_490;
            pointer_31[161] = LOW32(src.m256_f32[5]) + *(uint32 *)(value_341 + value_345 + 92);
            *(uint32 *)(value_341 + value_345 + 92) = value_491;
            pointer_31[193] = LOW32(src.m256_f32[6]) + *(uint32 *)(value_341 + value_345 + 96);
            *(float *)(value_341 + value_345 + 96) = vector_147.m256_f32[0];
            pointer_31[225] = LOW32(src.m256_f32[7]) + *(uint32 *)(value_341 + value_345 + 100);
            *(float *)(value_341 + value_345 + 100) = vector_147.m256_f32[1];
            pointer_31[257] = wide_18 + *(uint32 *)(value_341 + value_345 + 104);
            *(float *)(value_341 + value_345 + 104) = vector_147.m256_f32[2];
            pointer_31[289] = DWORD1(wide_18) + *(uint32 *)(value_341 + value_345 + 108);
            *(float *)(value_341 + value_345 + 108) = vector_147.m256_f32[3];
            pointer_31[321] = DWORD2(wide_18) + *(uint32 *)(value_341 + value_345 + 112);
            *(float *)(value_341 + value_345 + 112) = vector_147.m256_f32[4];
            pointer_31[353] = HIGH32(wide_18) + *(uint32 *)(value_341 + value_345 + 116);
            *(float *)(value_341 + value_345 + 116) = vector_147.m256_f32[5];
            pointer_31[385] = *(uint32 *)buffer_5 + *(uint32 *)(value_341 + value_345 + 120);
            *(float *)(value_341 + value_345 + 120) = vector_147.m256_f32[6];
            pointer_31[417] = *(uint32 *)&buffer_5[4] + *(uint32 *)(value_341 + value_345 + 124);
            *(float *)(value_341 + value_345 + 124) = vector_147.m256_f32[7];
            pointer_31[449] = *(uint32 *)&buffer_5[8] + *(uint32 *)(value_341 + value_345 + 128);
            *(uint32 *)(value_341 + value_345 + 128) = value_492;
            pointer_31[481] = *(uint32 *)&buffer_5[12] + *(uint32 *)(value_341 + value_345 + 132);
            *(uint32 *)(value_341 + value_345 + 132) = value_493;
            pointer_31[513] = *(uint32 *)&buffer_5[16] + *(uint32 *)(value_341 + value_345 + 136);
            *(uint32 *)(value_341 + value_345 + 136) = value_494;
            pointer_33 = &pointer_44[mad_bit_read_54 + 9];
            pointer_31[545] = *(uint32 *)&buffer_5[20] + *(uint32 *)(value_341 + value_345 + 140);
            *(uint32 *)(value_341 + value_345 + 140) = value_495;
            pointer_31[33] = -pointer_31[33];
            pointer_31[97] = -pointer_31[97];
            pointer_31[161] = -pointer_31[161];
            pointer_31[225] = -pointer_31[225];
            pointer_31[289] = -pointer_31[289];
            pointer_31[353] = -pointer_31[353];
            pointer_31[417] = -pointer_31[417];
            pointer_31[481] = -pointer_31[481];
            pointer_31[545] = -pointer_31[545];
            value_346 = 576;
            value_347 = 577;
            while (value_346 >= 0x25) {
                --value_347;
                value_52 = *((uint32 *)pointer_46 + --value_346) == 0;
                if (!value_52)
                    goto LABEL_509;
            }
            value_347 = 36;
        LABEL_509:
            value_348 = 32 - (576 - value_347) / 0x12u;
            value_349 = value_348;
            if (value_423 == 2) {
                if (value_348 >= 3) {
                    value_350 = value_463;
                    value_351 = 0;
                    value_447 = 32 - (576 - value_347) / 0x12u;
                    *(uint64 *)vector_145.m256_f32 = value_348 - 2LL;
                    do {
                        III_imdct_s((int64)&buffer_7[value_350], &src);
                        value_352 = AT(uint64, value_461, 9280);
                        *(uint32 *)(value_439 + 4 * value_351 - 2176) = LOW32(src.m256_f32[0]) + *(uint32 *)(value_352 + value_350 + 144);
                        *(uint32 *)(value_352 + value_350 + 144) = *(uint32 *)&buffer_5[24];
                        *(uint32 *)(value_439 + 4 * value_351 - 2048) = LOW32(src.m256_f32[1]) + *(uint32 *)(value_352 + value_350 + 148);
                        *(uint32 *)(value_352 + value_350 + 148) = value_487;
                        *(uint32 *)(value_439 + 4 * value_351 - 1920) = LOW32(src.m256_f32[2]) + *(uint32 *)(value_352 + value_350 + 152);
                        *(uint32 *)(value_352 + value_350 + 152) = value_488;
                        *(uint32 *)(value_439 + 4 * value_351 - 1792) = LOW32(src.m256_f32[3]) + *(uint32 *)(value_352 + value_350 + 156);
                        *(uint32 *)(value_352 + value_350 + 156) = value_489;
                        *(uint32 *)(value_439 + 4 * value_351 - 1664) = LOW32(src.m256_f32[4]) + *(uint32 *)(value_352 + value_350 + 160);
                        *(uint32 *)(value_352 + value_350 + 160) = value_490;
                        *(uint32 *)(value_439 + 4 * value_351 - 1536) = LOW32(src.m256_f32[5]) + *(uint32 *)(value_352 + value_350 + 164);
                        *(uint32 *)(value_352 + value_350 + 164) = value_491;
                        *(uint32 *)(value_439 + 4 * value_351 - 1408) = LOW32(src.m256_f32[6]) + *(uint32 *)(value_352 + value_350 + 168);
                        *(float *)(value_352 + value_350 + 168) = vector_147.m256_f32[0];
                        *(uint32 *)(value_439 + 4 * value_351 - 1280) = LOW32(src.m256_f32[7]) + *(uint32 *)(value_352 + value_350 + 172);
                        *(float *)(value_352 + value_350 + 172) = vector_147.m256_f32[1];
                        *(uint32 *)(value_439 + 4 * value_351 - 1152) = wide_18 + *(uint32 *)(value_352 + value_350 + 176);
                        *(float *)(value_352 + value_350 + 176) = vector_147.m256_f32[2];
                        *(uint32 *)(value_439 + 4 * value_351 - 1024) = DWORD1(wide_18) + *(uint32 *)(value_352 + value_350 + 180);
                        *(float *)(value_352 + value_350 + 180) = vector_147.m256_f32[3];
                        *(uint32 *)(value_439 + 4 * value_351 - 896) = DWORD2(wide_18) + *(uint32 *)(value_352 + value_350 + 184);
                        *(float *)(value_352 + value_350 + 184) = vector_147.m256_f32[4];
                        *(uint32 *)(value_439 + 4 * value_351 - 768) = HIGH32(wide_18) + *(uint32 *)(value_352 + value_350 + 188);
                        *(float *)(value_352 + value_350 + 188) = vector_147.m256_f32[5];
                        *(uint32 *)(value_439 + 4 * value_351 - 640) = *(uint32 *)buffer_5 + *(uint32 *)(value_352 + value_350 + 192);
                        *(float *)(value_352 + value_350 + 192) = vector_147.m256_f32[6];
                        *(uint32 *)(value_439 + 4 * value_351 - 512) = *(uint32 *)&buffer_5[4] + *(uint32 *)(value_352 + value_350 + 196);
                        *(float *)(value_352 + value_350 + 196) = vector_147.m256_f32[7];
                        *(uint32 *)(value_439 + 4 * value_351 - 384) = *(uint32 *)&buffer_5[8] + *(uint32 *)(value_352 + value_350 + 200);
                        *(uint32 *)(value_352 + value_350 + 200) = value_492;
                        *(uint32 *)(value_439 + 4 * value_351 - 256) = *(uint32 *)&buffer_5[12] + *(uint32 *)(value_352 + value_350 + 204);
                        *(uint32 *)(value_352 + value_350 + 204) = value_493;
                        *(uint32 *)(value_439 + 4 * value_351 - 128) = *(uint32 *)&buffer_5[16] + *(uint32 *)(value_352 + value_350 + 208);
                        *(uint32 *)(value_352 + value_350 + 208) = value_494;
                        *(uint32 *)(value_439 + 4 * value_351) = *(uint32 *)&buffer_5[20] + *(uint32 *)(value_352 + value_350 + 212);
                        *(uint32 *)(value_352 + value_350 + 212) = value_495;
                        if ((((uint8)value_351 + 2) & 1) != 0) {
                            *(uint32 *)(value_439 + 4 * value_351 - 2048) = -*(uint32 *)(value_439 + 4 * value_351 - 2048);
                            *(uint32 *)(value_439 + 4 * value_351 - 1792) = -*(uint32 *)(value_439 + 4 * value_351 - 1792);
                            *(uint32 *)(value_439 + 4 * value_351 - 1536) = -*(uint32 *)(value_439 + 4 * value_351 - 1536);
                            *(uint32 *)(value_439 + 4 * value_351 - 1280) = -*(uint32 *)(value_439 + 4 * value_351 - 1280);
                            *(uint32 *)(value_439 + 4 * value_351 - 1024) = -*(uint32 *)(value_439 + 4 * value_351 - 1024);
                            *(uint32 *)(value_439 + 4 * value_351 - 768) = -*(uint32 *)(value_439 + 4 * value_351 - 768);
                            *(uint32 *)(value_439 + 4 * value_351 - 512) = -*(uint32 *)(value_439 + 4 * value_351 - 512);
                            *(uint32 *)(value_439 + 4 * value_351 - 256) = -*(uint32 *)(value_439 + 4 * value_351 - 256);
                            *(uint32 *)(value_439 + 4 * value_351) = -*(uint32 *)(value_439 + 4 * value_351);
                        }
                        ++value_351;
                        value_350 += 72;
                    } while (*(uint64 *)vector_145.m256_f32 != value_351);
                    goto LABEL_520;
                }
                goto LABEL_521;
            }
            if (value_348 < 3)
                goto LABEL_521;
            value_353 = value_463 + AT(uint64, value_44, 9280);
            value_354 = 144;
            value_355 = 0;
            value_447 = 32 - (576 - value_347) / 0x12u;
            value_424 = *pointer_33;
            mad_bit_read_54 = 72LL * value_348;
            do {
                LOW32(vector_145.m256_f32[0]) = value_355 + 2;
                III_imdct_l((int *)&pointer_46[(uint64)value_354 / 8], &src, value_424);
                *(uint32 *)(value_439 + 4 * value_355 - 2176) = LOW32(src.m256_f32[0]) + AT(uint32, value_353, value_354);
                AT(uint32, value_353, value_354) = *(uint32 *)&buffer_5[24];
                *(uint32 *)(value_439 + 4 * value_355 - 2048) = LOW32(src.m256_f32[1]) + *(uint32 *)(value_353 + value_354 + 4);
                *(uint32 *)(value_353 + value_354 + 4) = value_487;
                *(uint32 *)(value_439 + 4 * value_355 - 1920) = LOW32(src.m256_f32[2]) + *(uint32 *)(value_353 + value_354 + 8);
                *(uint32 *)(value_353 + value_354 + 8) = value_488;
                *(uint32 *)(value_439 + 4 * value_355 - 1792) = LOW32(src.m256_f32[3]) + *(uint32 *)(value_353 + value_354 + 12);
                *(uint32 *)(value_353 + value_354 + 12) = value_489;
                *(uint32 *)(value_439 + 4 * value_355 - 1664) = LOW32(src.m256_f32[4]) + *(uint32 *)(value_353 + value_354 + 16);
                *(uint32 *)(value_353 + value_354 + 16) = value_490;
                *(uint32 *)(value_439 + 4 * value_355 - 1536) = LOW32(src.m256_f32[5]) + *(uint32 *)(value_353 + value_354 + 20);
                *(uint32 *)(value_353 + value_354 + 20) = value_491;
                *(uint32 *)(value_439 + 4 * value_355 - 1408) = LOW32(src.m256_f32[6]) + *(uint32 *)(value_353 + value_354 + 24);
                *(float *)(value_353 + value_354 + 24) = vector_147.m256_f32[0];
                *(uint32 *)(value_439 + 4 * value_355 - 1280) = LOW32(src.m256_f32[7]) + *(uint32 *)(value_353 + value_354 + 28);
                *(float *)(value_353 + value_354 + 28) = vector_147.m256_f32[1];
                *(uint32 *)(value_439 + 4 * value_355 - 1152) = wide_18 + *(uint32 *)(value_353 + value_354 + 32);
                *(float *)(value_353 + value_354 + 32) = vector_147.m256_f32[2];
                *(uint32 *)(value_439 + 4 * value_355 - 1024) = DWORD1(wide_18) + *(uint32 *)(value_353 + value_354 + 36);
                *(float *)(value_353 + value_354 + 36) = vector_147.m256_f32[3];
                *(uint32 *)(value_439 + 4 * value_355 - 896) = DWORD2(wide_18) + *(uint32 *)(value_353 + value_354 + 40);
                *(float *)(value_353 + value_354 + 40) = vector_147.m256_f32[4];
                *(uint32 *)(value_439 + 4 * value_355 - 768) = HIGH32(wide_18) + *(uint32 *)(value_353 + value_354 + 44);
                *(float *)(value_353 + value_354 + 44) = vector_147.m256_f32[5];
                *(uint32 *)(value_439 + 4 * value_355 - 640) = *(uint32 *)buffer_5 + *(uint32 *)(value_353 + value_354 + 48);
                *(float *)(value_353 + value_354 + 48) = vector_147.m256_f32[6];
                *(uint32 *)(value_439 + 4 * value_355 - 512) = *(uint32 *)&buffer_5[4] + *(uint32 *)(value_353 + value_354 + 52);
                *(float *)(value_353 + value_354 + 52) = vector_147.m256_f32[7];
                *(uint32 *)(value_439 + 4 * value_355 - 384) = *(uint32 *)&buffer_5[8] + *(uint32 *)(value_353 + value_354 + 56);
                *(uint32 *)(value_353 + value_354 + 56) = value_492;
                *(uint32 *)(value_439 + 4 * value_355 - 256) = *(uint32 *)&buffer_5[12] + *(uint32 *)(value_353 + value_354 + 60);
                *(uint32 *)(value_353 + value_354 + 60) = value_493;
                *(uint32 *)(value_439 + 4 * value_355 - 128) = *(uint32 *)&buffer_5[16] + *(uint32 *)(value_353 + value_354 + 64);
                *(uint32 *)(value_353 + value_354 + 64) = value_494;
                value_52 = (LOW8(vector_145.m256_f32[0]) & 1) == 0;
                *(uint32 *)(value_439 + 4 * value_355) = *(uint32 *)&buffer_5[20] + *(uint32 *)(value_353 + value_354 + 68);
                *(uint32 *)(value_353 + value_354 + 68) = value_495;
                if (!value_52) {
                    *(uint32 *)(value_439 + 4 * value_355 - 2048) = -*(uint32 *)(value_439 + 4 * value_355 - 2048);
                    *(uint32 *)(value_439 + 4 * value_355 - 1792) = -*(uint32 *)(value_439 + 4 * value_355 - 1792);
                    *(uint32 *)(value_439 + 4 * value_355 - 1536) = -*(uint32 *)(value_439 + 4 * value_355 - 1536);
                    *(uint32 *)(value_439 + 4 * value_355 - 1280) = -*(uint32 *)(value_439 + 4 * value_355 - 1280);
                    *(uint32 *)(value_439 + 4 * value_355 - 1024) = -*(uint32 *)(value_439 + 4 * value_355 - 1024);
                    *(uint32 *)(value_439 + 4 * value_355 - 768) = -*(uint32 *)(value_439 + 4 * value_355 - 768);
                    *(uint32 *)(value_439 + 4 * value_355 - 512) = -*(uint32 *)(value_439 + 4 * value_355 - 512);
                    *(uint32 *)(value_439 + 4 * value_355 - 256) = -*(uint32 *)(value_439 + 4 * value_355 - 256);
                    *(uint32 *)(value_439 + 4 * value_355) = -*(uint32 *)(value_439 + 4 * value_355);
                }
                value_354 += 72;
                ++value_355;
            } while (mad_bit_read_54 != value_354);
        LABEL_520:
            vector_4 = vector_146;
            vector_5 = (Vec256)mp3_block_aea8c0;
            vector_6 = (Vec256)mp3_block_aebc40;
            vector_7 = (Vec256)mp3_block_aed1c0;
            value_44 = value_461;
            pointer_7 = pointer_44;
            if (value_447 <= 0x1F) {
            LABEL_521:
                pointer_34 = (uint32 *)(AT(uint64, value_44, 9280) + value_467 + 72LL * value_348);
                do {
                    *(uint32 *)(value_313 + 4 * value_349 - 1152) = *(pointer_34 - 17);
                    *(pointer_34 - 17) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 1024) = *(pointer_34 - 16);
                    *(pointer_34 - 16) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 896) = *(pointer_34 - 15);
                    *(pointer_34 - 15) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 768) = *(pointer_34 - 14);
                    *(pointer_34 - 14) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 640) = *(pointer_34 - 13);
                    *(pointer_34 - 13) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 512) = *(pointer_34 - 12);
                    *(pointer_34 - 12) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 384) = *(pointer_34 - 11);
                    *(pointer_34 - 11) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 256) = *(pointer_34 - 10);
                    *(pointer_34 - 10) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 - 128) = *(pointer_34 - 9);
                    *(pointer_34 - 9) = 0;
                    *(uint32 *)(value_313 + 4 * value_349) = *(pointer_34 - 8);
                    *(pointer_34 - 8) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 128) = *(pointer_34 - 7);
                    *(pointer_34 - 7) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 256) = *(pointer_34 - 6);
                    *(pointer_34 - 6) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 384) = *(pointer_34 - 5);
                    *(pointer_34 - 5) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 512) = *(pointer_34 - 4);
                    *(pointer_34 - 4) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 640) = *(pointer_34 - 3);
                    *(pointer_34 - 3) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 768) = *(pointer_34 - 2);
                    *(pointer_34 - 2) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 896) = *(pointer_34 - 1);
                    *(pointer_34 - 1) = 0;
                    *(uint32 *)(value_313 + 4 * value_349 + 1024) = *pointer_34;
                    *pointer_34 = 0;
                    if ((value_349 & 1) != 0) {
                        *(uint32 *)(value_313 + 4 * value_349 - 1024) = -*(uint32 *)(value_313 + 4 * value_349 - 1024);
                        *(uint32 *)(value_313 + 4 * value_349 - 768) = -*(uint32 *)(value_313 + 4 * value_349 - 768);
                        *(uint32 *)(value_313 + 4 * value_349 - 512) = -*(uint32 *)(value_313 + 4 * value_349 - 512);
                        *(uint32 *)(value_313 + 4 * value_349 - 256) = -*(uint32 *)(value_313 + 4 * value_349 - 256);
                        *(uint32 *)(value_313 + 4 * value_349) = -*(uint32 *)(value_313 + 4 * value_349);
                        *(uint32 *)(value_313 + 4 * value_349 + 256) = -*(uint32 *)(value_313 + 4 * value_349 + 256);
                        *(uint32 *)(value_313 + 4 * value_349 + 512) = -*(uint32 *)(value_313 + 4 * value_349 + 512);
                        *(uint32 *)(value_313 + 4 * value_349 + 768) = -*(uint32 *)(value_313 + 4 * value_349 + 768);
                        *(uint32 *)(value_313 + 4 * value_349 + 1024) = -*(uint32 *)(value_313 + 4 * value_349 + 1024);
                    }
                    ++value_349;
                    pointer_34 += 18;
                } while ((uint32)value_349 != 32);
            }
            pointer_46 += 288;
            value_462 += 2304LL;
            pointer_47 += 576;
            pointer_48 += 288;
            value_459 -= 2304;
            value_439 += 4608;
            value_463 += 2304;
            value_467 += 2304;
            value_313 += 4608;
            value_314 = value_453 + 1;
            if (value_453 + 1 != value_474)
                continue;
            break;
        }
        value_47 = 1;
        value_32 = 0;
        value_52 = (((value_475 & 0x1000) == 0) & (uint8)value_468) == 0;
        value_468 = 0;
    } while (!value_52);
LABEL_660:
    value_420 = value_476 - value_472;
    value_35 = value_464;
    mad_bit_read_8 = mad_bit_read_55;
    value_33 = value_485;
    AT(uint128, value_464, 72) = wide_16;
    AT(uint32, value_35, 88) = value_420;
    LOW32(value_28) = value_470;
    value_36 = mad_bit_read_8 - value_33;
    if (mad_bit_read_8 <= value_33)
        goto LABEL_661;
LABEL_67:
    value_37 = value_28;
    value_38 = value_32;
    value_39 = n - value_28;
    if (n <= value_37) {
        value_36 = 0;
        AT(uint32, value_35, 104) = 0;
    } else {
        value_40 = AT(uint32, value_35, 104);
        if (value_39 + value_33 <= mad_bit_read_8)
            value_36 = value_39;
        if (value_36 >= (uint32)value_40) {
            value_36 = AT(uint32, value_35, 104);
        } else {
            value_41 = value_33;
            memmove(*(void **)(value_35 + 96), (void *)(AT(uint64, value_35, 96) + value_40 - value_36), value_36);
            value_33 = value_41;
            AT(uint32, value_35, 104) = value_36;
        }
    }
    pointer_38 = (void *)(AT(uint64, value_35, 96) + value_36);
    value_418 = value_33;
    memcpy(pointer_38, (void *)(AT(uint64, value_35, 48) - value_33), value_33);
    AT(uint32, value_35, 104) += value_418;
    return value_38;
}
#endif

// Long block inverse transform of Layer III.
uint64 III_imdct_l(int *pointer_1, int64 arg_1, int arg_2) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_10, value_12, value_13, value_14, value_15, value_16, value_17;
    int value_19, value_24, value_31, value_33, value_35, value_43, value_47, value_48, value_52, value_53, value_54, value_55, value_64,
        value_65;
    int value_66, value_67, value_68, value_71, value_72, value_73, value_74, value_86, value_87, value_89;
    uint64 value_8, value_9, value_11, value_18, value_20, value_21, value_22, value_23, value_25, value_26, value_27, value_28, value_29,
        value_30;
    uint64 value_32, value_34, value_36, value_37, value_38, value_39, value_40, value_45, value_46, value_49, value_50, value_51, result,
        value_63;
    uint64 value_69, value_70, value_75, value_76, value_77, value_78, value_79, value_80, value_81, value_82, value_83, value_84, value_85,
        value_88;
    int64 value_41, value_42, value_44;
    int32 value_56, value_57, value_58, value_59, value_60, value_61;
    Vec128 vector_1, vector_2, vector_6, vector_8, vector_9, vector_16, vector_25, vector_26, vector_31, vector_32, vector_37, vector_38,
        vector_44, vector_45;
    Vec128 vector_49;
    int128 wide_1;
    Vec256 vector_3, vector_4, vector_5, vector_7, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_17, vector_18,
        vector_19, vector_20;
    Vec256 vector_21, vector_22, vector_23, vector_24, vector_27, vector_28, vector_29, vector_30, vector_33, vector_34, vector_35,
        vector_36, vector_39, vector_40;
    Vec256 vector_41, vector_42, vector_43, vector_46, vector_47, vector_48, vector_50, vector_51, vector_52, vector_53, vector_54,
        vector_55, vector_56, vector_57;
    uint32 value_62;

    value_77 = (uint64)(524144928LL * pointer_1[2] + 0x8000000) >> 28;
    value_79 = (uint64)(512022889LL * pointer_1[3] + 0x8000000) >> 28;
    value_1 = (uint64)(476210315LL * pointer_1[5] + 0x8000000) >> 28;
    value_83 = (uint64)(476210315LL * pointer_1[5] + 0x8000000) >> 28;
    value_81 = (uint64)(452792335LL * pointer_1[6] + 0x8000000) >> 28;
    value_82 = (uint64)(288460531LL * pointer_1[11] + 0x8000000) >> 28;
    value_84 = (uint64)(247899399LL * pointer_1[12] + 0x8000000) >> 28;
    value_80 = (uint64)(161440197LL * pointer_1[14] + 0x8000000) >> 28;
    value_2 = ((uint64)(116200133LL * pointer_1[15] + 0x8000000) >> 28) + value_77;
    value_78 = (uint64)(116200133LL * pointer_1[15] + 0x8000000) >> 28;
    value_3 = value_2 + value_82 + value_81;
    value_4 = value_82 + value_81 - value_2;
    value_5 = value_80 + value_79 + value_84 + value_1;
    value_6 = value_80 + value_79 - (value_84 + value_1);
    value_88 = (uint64)(532277907LL * pointer_1[1] + 0x8000000) >> 28;
    value_70 = (uint64)(425928331LL * pointer_1[7] + 0x8000000) >> 28;
    value_63 = (uint64)(326826304LL * pointer_1[10] + 0x8000000) >> 28;
    value_69 = (uint64)(70075716LL * pointer_1[16] + 0x8000000) >> 28;
    value_7 = value_69 + value_88 + value_63 + value_70;
    value_8 = (uint64)(536359930LL * *pointer_1 + 0x8000000) >> 28;
    value_9 = (uint64)(395822756LL * pointer_1[8] + 0x8000000) >> 28;
    value_10 = ((uint64)(362704731LL * pointer_1[9] + 0x8000000) >> 28) + value_9;
    value_76 = (uint64)(362704731LL * pointer_1[9] + 0x8000000) >> 28;
    value_11 = (uint64)(23417980LL * pointer_1[17] + 0x8000000) >> 28;
    value_12 = value_11 + value_8 + value_10;
    value_13 = value_10 - (value_11 + value_8);
    value_64 = value_5 - value_3;
    value_14 = value_3 + value_5;
    value_15 = value_5 - value_12;
    value_71 = value_12 + value_14;
    value_73 = value_13 + value_6 - value_4;
    value_75 = (uint64)(496004047LL * pointer_1[4] + 0x8000000) >> 28;
    value_85 = (uint64)(205451603LL * pointer_1[13] + 0x8000000) >> 28;
    value_16 = value_7 + value_85 + value_75;
    value_17 = 2 * (value_85 + value_75) - value_7;
    value_18 = (uint64)(504493634LL * (value_3 - value_12) + 0x8000000) >> 28;
    value_19 = value_17 + value_18;
    value_20 = (uint64)(0xFFFFFFFFA717960LL * value_15 + 0x8000000) >> 28;
    value_68 = value_17 - (value_20 + value_18);
    value_21 = (uint64)(0xFFFFFFFE4498518LL * ((int)value_69 + (int)value_88 - ((int)value_63 + (int)value_70)) + 0x8000000) >> 28;
    value_22 = (uint64)(0xFFFFFFFE07C7473LL * (value_6 - value_13) + 0x8000000) >> 28;
    value_23 = (uint64)(0xFFFFFFFF50E2BC6LL * (value_4 + value_13) + 0x8000000) >> 28;
    value_24 = value_21 + value_22;
    value_67 = value_21 - (value_23 + value_22);
    value_74 = value_71 + value_16;
    value_72 = value_71 - 2 * value_16;
    value_25 = (uint64)(0xFFFFFFFEB6E48AELL * (value_6 + value_4) + 0x8000000) >> 28;
    value_86 = value_25 - value_24;
    value_89 = value_23 + value_25 + value_21;
    value_26 = (uint64)(((uint64)0x3330B45LL + 0xFFFFFFFE4498518LL) * value_64 + 0x8000000) >> 28;
    value_87 = value_26 - value_19;
    value_65 = value_26 + value_17;
    value_27 = (uint64)(226891452LL * ((int)value_81 - (int)value_82) + 0x8000000) >> 28;
    value_28 = (uint64)(534827956LL * ((int)value_8 - (int)value_11) + 0x8000000) >> 28;
    value_29 = (uint64)(439778905LL * ((int)value_79 - (int)value_80) + 0x8000000) >> 28;
    value_30 = (uint64)(307936504LL * ((int)value_83 - (int)value_84) + 0x8000000) >> 28;
    value_31 = value_29 + value_30;
    LOW32(value_29) = value_29 - value_30;
    value_66 = value_20 + value_65;
    value_32 = (uint64)(486570288LL * ((int)value_77 - (int)value_78) + 0x8000000) >> 28;
    value_33 = value_32 + value_27;
    LOW32(value_27) = value_27 - value_32;
    value_34 = (uint64)(46791383LL * ((int)value_9 - (int)value_76) + 0x8000000) >> 28;
    value_35 = value_28 + value_34;
    LOW32(value_34) = value_34 - value_28;
    LOW32(value_11) = value_34 + value_29 - value_27;
    value_36 = (uint64)(0xFFFFFFFE07C7473LL * ((int)value_29 - (int)value_34) + 0x8000000) >> 28;
    value_37 = (uint64)(0xFFFFFFFEB6E48AELL * ((int)value_29 + (int)value_27) + 0x8000000) >> 28;
    value_38 = (uint64)(0xFFFFFFFF50E2BC6LL * ((int)value_27 + (int)value_34) + 0x8000000) >> 28;
    value_39 = (uint64)(518577479LL * ((int)value_88 - (int)value_69) + 0x8000000) >> 28;
    value_40 = (uint64)(138952417LL * ((int)value_70 - (int)value_63) + 0x8000000) >> 28;
    LOW32(value_34) = value_39 + value_40;
    value_41 = (int)value_39 - (int)value_40;
    LOW32(value_39) = value_35 + value_33 + value_31;
    value_42 = value_31 - value_35;
    LOW32(value_9) = value_31 - value_33;
    value_43 = value_33 - value_35;
    value_44 = ((uint64)0x3330B45LL + 0xFFFFFFFE4498518LL) * (int)value_9;
    value_45 = (uint64)(0xFFFFFFFE4498518LL * value_41 + 0x8000000) >> 28;
    value_46 = (uint64)(379625062LL * ((int)value_75 - (int)value_85) + 0x8000000) >> 28;
    value_47 = value_38 + value_45 + value_37;
    value_48 = value_34 + value_46;
    LOW32(value_46) = 2 * value_46 - value_34;
    value_49 = (uint64)(0xFFFFFFFFA717960LL * value_42 + 0x8000000) >> 28;
    value_50 = (uint64)(value_44 + 0x8000000) >> 28;
    LOW32(value_37) = value_37 - (value_36 + value_39 + value_48 + value_45);
    LOW32(value_70) = value_49 + value_46 + value_50;
    value_51 = (uint64)(504493634LL * value_43 + 0x8000000) >> 28;
    LOW32(value_50) = value_50 - (value_37 + value_46 + value_51);
    LOW32(value_11) = ((uint64)(0xFFFFFFFE4498518LL * (int)value_11 + 0x8000000) >> 28) - value_50;
    LOW32(value_46) = value_46 - (value_11 + value_51 + value_49);
    LOW32(value_45) = value_45 - (value_46 + value_38 + value_36);
    LOW32(value_49) = ((int)value_39 + value_48) / 2;
    LOW32(value_39) = value_39 - (value_45 + 2 * value_48);
    value_52 = value_47 - value_39;
    value_53 = value_39;
    value_54 = (uint64)(0xFFFFFFFE4498518LL * value_73 + 0x8000000) >> 28;
    value_55 = value_70 - value_52;
    LOW32(value_49) = value_49 - value_74 / 2;
    value_56 = value_86 / 2 - value_49;
    LOW32(value_36) = value_49;
    LOW32(value_34) = value_87 / 2 - ((int)value_37 / 2 - value_56);
    vector_1 = (Vec128)(uint32)value_34;
    LOW32(value_49) = (int)value_50 / 2 - value_34;
    vector_1.m128i_i32[1] = (int)value_37 / 2 - value_56;
    vector_1.m128i_i32[2] = value_56;
    result = (uint32)(value_74 / -2);
    vector_2 = vector_1;
    vector_2.m128i_i32[3] = value_36;
    vector_1.m128i_i32[0] = value_68 / 2 - ((int)value_11 / 2 - (value_54 / 2 - value_49));
    value_57 = (int)value_46 / 2 - vector_1.m128i_i32[0];
    vector_1.m128i_i32[1] = (int)value_11 / 2 - (value_54 / 2 - value_49);
    LOW32(value_27) = value_67 / 2 - value_57;
    *(uint64 *)&wide_1 = vector_1.m128i_i64[0];
    DWORD2(wide_1) = value_54 / 2 - value_49;
    value_58 = (int)value_45 / 2 - value_27;
    HIGH32(wide_1) = value_49;
    LOW32(value_45) = value_72 / 2 - value_58;
    *(uint128 *)vector_3.m256i_i8 = wide_1;
    *(Vec128 *)&vector_3.m256i_u64[2] = vector_2;
    *(uint128 *)vector_4.m256i_i8 = 0u;
    vector_4.m256i_i64[2] = 0;
    vector_4.m256i_i64[3] = 0;
    value_59 = (int)value_39 / 2 - value_45;
    *(uint32 *)arg_1 = value_57;
    AT(uint32, arg_1, 4) = value_27;
    AT(uint32, arg_1, 8) = value_58;
    AT(uint32, arg_1, 12) = value_45;
    LOW32(value_46) = value_89 / 2 - value_59;
    vector_5 = v256_psubd(vector_4, vector_3);
    AT(uint32, arg_1, 16) = value_59;
    value_60 = value_52 / 2 - value_46;
    AT(uint32, arg_1, 20) = value_46;
    value_61 = value_66 / 2 - value_60;
    AT(uint32, arg_1, 24) = value_60;
    vector_1.m128i_i32[0] = value_61;
    value_62 = value_55 / 2 - value_61;
    AT(uint32, arg_1, 28) = value_61;
    AT(uint32, arg_1, 32) = value_62;
    vector_1.m128i_i32[1] = value_60;
    AT(uint32, arg_1, 36) = value_61 - value_55 / 2;
    vector_1.m128i_i32[2] = value_46;
    vector_1.m128i_i32[3] = value_53 / 2 - value_45;
    vector_6 = v_psubd((Vec128)0, vector_1);
    *(Vec128 *)vector_7.m256i_i8 = vector_6;
    vector_7.m256i_i64[2] = 0;
    vector_7.m256i_i64[3] = 0;
    vector_1.m128i_i32[0] = value_45;
    AT(Vec128, arg_1, 40) = vector_6;
    vector_1.m128i_i32[1] = value_58;
    vector_1.m128i_i32[2] = value_27;
    vector_1.m128i_i32[3] = value_57;
    vector_8 = v_psubd((Vec128)0, vector_1);
    AT(Vec128, arg_1, 56) = vector_8;
    AT(Vec256, arg_1, 72) = vector_5;
    AT(uint32, arg_1, 104) = result;
    AT(uint32, arg_1, 108) = result;
    AT(Vec256, arg_1, 112) = v256_permq(v256_pshufd(vector_5, 27), 78);
    if (arg_2) {
        if (arg_2 == 1) {
            vector_25.m128i_i32[0] = value_57;
            vector_26.m128i_i32[0] = value_59;
            vector_27 = v256_permq(vector_7, 208);
            result = arg_1 + 120;
            vector_25.m128i_i32[1] = value_67 / 2 - value_57;
            vector_26.m128i_i32[1] = value_89 / 2 - value_59;
            vector_25.m128i_i32[2] = value_58;
            vector_26.m128i_i32[2] = value_60;
            vector_25.m128i_i32[3] = value_72 / 2 - value_58;
            vector_26.m128i_i32[3] = value_66 / 2 - value_60;
            vector_28.m256i_i64[0] = 0x8000000;
            vector_28.m256i_i64[1] = 0x8000000;
            vector_28.m256i_i64[2] = 0x8000000;
            vector_28.m256i_i64[3] = 0x8000000;
            vector_29 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_25), (Vec256)mp3_block_ae7f20), vector_28), 28);
            vector_30 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_26), (Vec256)mp3_block_ae9cc0), vector_28), 28);
            *(Vec128 *)arg_1 = v_shufps(*(Vec128 *)vector_29.m256i_i8, *(Vec128 *)&vector_29.m256i_u64[2], 136);
            vector_29.m256i_i64[0] = vector_8.m128i_i64[0];
            vector_29.m256i_i64[1] = vector_8.m128i_i64[0];
            vector_29.m256i_i64[2] = vector_8.m128i_i64[0];
            vector_29.m256i_i64[3] = vector_8.m128i_i64[0];
            AT(Vec128, arg_1, 16) = v_shufps(*(Vec128 *)vector_30.m256i_i8, *(Vec128 *)&vector_30.m256i_u64[2], 136);
            vector_31 = (Vec128)value_62;
            vector_31.m128i_i32[1] = value_61 - value_55 / 2;
            vector_32 = v_pblendd(*(Vec128 *)vector_27.m256i_i8, vector_31, 3);
            vector_33 = v256_punpcklqdq(vector_27, vector_29);
            vector_34 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_32), (Vec256)mp3_block_aecec0), vector_28), 28);
            vector_35 = v256_psrlq(
                v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_33.m256i_u64[2]), (Vec256)mp3_block_aeab40), vector_28), 28);
            AT(Vec128, arg_1, 32) = v_shufps(*(Vec128 *)vector_34.m256i_i8, *(Vec128 *)&vector_34.m256i_u64[2], 136);
            AT(Vec128, arg_1, 48) = v_shufps(*(Vec128 *)vector_35.m256i_i8, *(Vec128 *)&vector_35.m256i_u64[2], 136);
            AT(uint32, arg_1, 64) = (uint64)(266138953LL * vector_8.m128i_i32[2] + 0x8000000) >> 28;
            AT(uint32, arg_1, 68) = (uint64)(268179965LL * AT(int, arg_1, 68) + 0x8000000) >> 28;
            vector_36 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(AT(Vec128, arg_1, 96)), (Vec256)mp3_block_ae8b20), vector_28), 28);
            AT(Vec128, arg_1, 96) = v_shufps(*(Vec128 *)vector_36.m256i_i8, *(Vec128 *)&vector_36.m256i_u64[2], 136);
            AT(uint32, arg_1, 112) = (uint64)(102725802LL * AT(int, arg_1, 112) + 0x8000000) >> 28;
            AT(uint32, arg_1, 116) = (uint64)(35037858LL * AT(int, arg_1, 116) + 0x8000000) >> 28;
            AT(uint128, arg_1, 120) = 0u;
            AT(uint64, arg_1, 136) = 0;
        } else if (arg_2 == 3) {
            AT(uint64, arg_1, 16) = 0;
            *(uint128 *)arg_1 = 0u;
            vector_9.m128i_i32[0] = value_60;
            vector_9.m128i_i32[1] = value_66 / 2 - value_60;
            vector_9.m128i_i32[2] = value_55 / 2 - value_61;
            vector_9.m128i_i32[3] = value_61 - value_55 / 2;
            vector_10.m256i_i64[0] = 0x8000000;
            vector_10.m256i_i64[1] = 0x8000000;
            vector_10.m256i_i64[2] = 0x8000000;
            vector_10.m256i_i64[3] = 0x8000000;
            vector_11 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_9), (Vec256)mp3_block_aea080), vector_10), 28);
            AT(Vec128, arg_1, 24) = v_shufps(*(Vec128 *)vector_11.m256i_i8, *(Vec128 *)&vector_11.m256i_u64[2], 136);
            vector_12 = v256_pmuldq(v256_pmovzxdq(*(Vec128 *)vector_5.m256i_i8), (Vec256)mp3_block_ae7d60);
            AT(uint64, arg_1, 40) =
                v_pshufd(v_psrlq(v_paddq(v_pmuldq(v_pmovzxdq(vector_6), (Vec128)mp3_block_ab88f0), *(Vec128 *)vector_10.m256i_i8), 28), 232)
                    .m128i_u64[0];
            vector_13 = v256_pmovsxdq(*(Vec128 *)&vector_5.m256i_u64[2]);
            vector_14 = v256_psrlq(v256_paddq(vector_12, vector_10), 28);
            vector_15 = v256_psrlq(v256_paddq(v256_pmuldq(vector_13, (Vec256)mp3_block_aecea0), vector_10), 28);
            AT(Vec128, arg_1, 72) = v_shufps(*(Vec128 *)vector_14.m256i_i8, *(Vec128 *)&vector_14.m256i_u64[2], 136);
            vector_16 = (Vec128)(uint32)result;
            AT(Vec128, arg_1, 88) = v_shufps(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2], 136);
            vector_16.m128i_i32[1] = AT(uint32, arg_1, 116);
            vector_17.m256i_i64[0] = AT(int, arg_1, 132);
            vector_17.m256i_i64[1] = vector_17.m256i_i64[0];
            vector_17.m256i_i64[2] = vector_17.m256i_i64[0];
            vector_17.m256i_i64[3] = vector_17.m256i_i64[0];
            vector_18 = v256_pmovsxdq(v_punpcklqdq(vector_16, (Vec128)AT(uint64, arg_1, 120)));
            vector_14.m256i_i64[0] = AT(int, arg_1, 128);
            vector_14.m256i_i64[1] = vector_14.m256i_i64[0];
            vector_14.m256i_i64[2] = vector_14.m256i_i64[0];
            vector_14.m256i_i64[3] = vector_14.m256i_i64[0];
            vector_19 = v256_perm2i128(vector_18, vector_14, 49);
            vector_20 = v256_pmuldq(v256_permq(v256_pblendd(vector_18, vector_13, 240), 112), (Vec256)mp3_block_aec580);
            vector_21 = v256_paddq(v256_pmuldq(v256_pblendd(vector_19, vector_17, 192), (Vec256)mp3_block_aea300), vector_10);
            vector_22 = v256_paddq(vector_20, vector_10);
            vector_23 = v256_psrlq(vector_21, 28);
            vector_24 = v256_psrlq(vector_22, 28);
            AT(Vec128, arg_1, 104) = v_shufps(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2], 136);
            AT(Vec128, arg_1, 120) = v_shufps(*(Vec128 *)vector_23.m256i_i8, *(Vec128 *)&vector_23.m256i_u64[2], 136);
            AT(uint32, arg_1, 136) = (uint64)(35037858LL * AT(int, arg_1, 136) + 0x8000000) >> 28;
            result = (uint64)(11708990LL * AT(int, arg_1, 140) + 0x8000000) >> 28;
            AT(uint32, arg_1, 140) = result;
        }
    } else {
        vector_37.m128i_i32[0] = value_57;
        vector_38.m128i_i32[0] = value_59;
        vector_39 = v256_permq(vector_7, 208);
        vector_37.m128i_i32[1] = value_67 / 2 - value_57;
        vector_38.m128i_i32[1] = value_89 / 2 - value_59;
        vector_37.m128i_i32[2] = value_58;
        vector_38.m128i_i32[2] = value_60;
        vector_37.m128i_i32[3] = value_72 / 2 - value_58;
        vector_38.m128i_i32[3] = value_66 / 2 - value_60;
        vector_40.m256i_i64[0] = 0x8000000;
        vector_40.m256i_i64[1] = 0x8000000;
        vector_40.m256i_i64[2] = 0x8000000;
        vector_40.m256i_i64[3] = 0x8000000;
        vector_41 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_37), (Vec256)mp3_block_ae7f20), vector_40), 28);
        vector_42 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_38), (Vec256)mp3_block_ae9cc0), vector_40), 28);
        vector_43.m256i_i64[0] = vector_8.m128i_i64[0];
        vector_43.m256i_i64[1] = vector_8.m128i_i64[0];
        vector_43.m256i_i64[2] = vector_8.m128i_i64[0];
        vector_43.m256i_i64[3] = vector_8.m128i_i64[0];
        *(Vec128 *)arg_1 = v_shufps(*(Vec128 *)vector_41.m256i_i8, *(Vec128 *)&vector_41.m256i_u64[2], 136);
        AT(Vec128, arg_1, 16) = v_shufps(*(Vec128 *)vector_42.m256i_i8, *(Vec128 *)&vector_42.m256i_u64[2], 136);
        vector_44 = (Vec128)value_62;
        vector_44.m128i_i32[1] = value_61 - value_55 / 2;
        vector_45 = v_pblendd(*(Vec128 *)vector_39.m256i_i8, vector_44, 3);
        vector_46 = v256_punpcklqdq(vector_39, vector_43);
        vector_47 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_45), (Vec256)mp3_block_aecec0), vector_40), 28);
        vector_48 =
            v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_46.m256i_u64[2]), (Vec256)mp3_block_aeab40), vector_40), 28);
        AT(Vec128, arg_1, 32) = v_shufps(*(Vec128 *)vector_47.m256i_i8, *(Vec128 *)&vector_47.m256i_u64[2], 136);
        AT(Vec128, arg_1, 48) = v_shufps(*(Vec128 *)vector_48.m256i_i8, *(Vec128 *)&vector_48.m256i_u64[2], 136);
        vector_49 = AT(Vec128, arg_1, 68);
        vector_47.m256i_i32[0] = AT(uint32, arg_1, 84);
        vector_47.m256i_i32[1] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[2] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[3] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[4] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[5] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[6] = vector_47.m256i_i32[0];
        vector_47.m256i_i32[7] = vector_47.m256i_i32[0];
        *(Vec128 *)vector_48.m256i_i8 = v_pblendd(v_pshufd(vector_49, 144), v_pshufd(vector_8, 238), 1);
        *(Vec128 *)&vector_48.m256i_u64[2] = v_pshufd(vector_49, 255);
        vector_50 = v256_pmuldq(v256_pmovzxdq(*(Vec128 *)vector_48.m256i_i8), (Vec256)mp3_block_ae8b40);
        vector_51 = v256_punpckldq(vector_48, vector_47);
        vector_47.m256i_i64[0] = AT(uint64, arg_1, 88);
        vector_47.m256i_i64[1] = vector_47.m256i_i64[0];
        vector_47.m256i_i64[2] = vector_47.m256i_i64[0];
        vector_47.m256i_i64[3] = vector_47.m256i_i64[0];
        vector_52 = v256_psrlq(v256_paddq(vector_50, vector_40), 28);
        vector_53 = v256_punpcklqdq(vector_51, vector_47);
        vector_54 =
            v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_53.m256i_u64[2]), (Vec256)mp3_block_aea320), vector_40), 28);
        AT(Vec128, arg_1, 80) = v_shufps(*(Vec128 *)vector_54.m256i_i8, *(Vec128 *)&vector_54.m256i_u64[2], 136);
        AT(Vec128, arg_1, 64) = v_shufps(*(Vec128 *)vector_52.m256i_i8, *(Vec128 *)&vector_52.m256i_u64[2], 136);
        vector_55 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovsxdq(AT(Vec128, arg_1, 96)), (Vec256)mp3_block_aecbc0), vector_40), 28);
        vector_56 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovsxdq(AT(Vec128, arg_1, 112)), (Vec256)mp3_block_aecbe0), vector_40), 28);
        AT(Vec128, arg_1, 96) = v_shufps(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2], 136);
        AT(Vec128, arg_1, 112) = v_shufps(*(Vec128 *)vector_56.m256i_i8, *(Vec128 *)&vector_56.m256i_u64[2], 136);
        vector_57 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(AT(Vec128, arg_1, 128)), (Vec256)mp3_block_ae9ce0), vector_40), 28);
        AT(Vec128, arg_1, 128) = v_shufps(*(Vec128 *)vector_57.m256i_i8, *(Vec128 *)&vector_57.m256i_u64[2], 136);
    }
    return result;
}

// Short block inverse transform of Layer III.
uint64 III_imdct_s(int64 arg_1, int64 arg_2) {
    Vec256 vector_1, vector_3, vector_5, vector_6, vector_8, vector_10, vector_11, vector_12, vector_13, vector_17, vector_18, vector_20,
        vector_21, vector_22;
    Vec256 vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_32;
    int64 value_1, value_2, value_3, value_9, value_10;
    Vec128 vector_2, vector_4, vector_7, vector_9, vector_14, vector_15, vector_16, vector_30, vector_31;
    uint64 value_4, value_5, value_6, result;
    int32 value_7, value_8;
    Vec128 vector_19;
    int128 wide_1, wide_2;
    int value_11, value_12, value_13, value_14;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 buffer_1[24];
    uint64 buffer_2[5];

    vector_1.m256i_i64[0] = 0x8000000;
    vector_1.m256i_i64[1] = 0x8000000;
    vector_1.m256i_i64[2] = 0x8000000;
    vector_1.m256i_i64[3] = 0x8000000;
    value_1 = 16;
    text_3 = (char *)0x216A2A2LL + 0xFFFFFFFF137CA18LL;
    text_1 = (char *)0x216A2A2LL + 0xFFFFFFFF137CA18LL;
    value_10 = 0xFFFFFFFF9E08756LL;
    text_2 = (char *)0x50AB948LL + 0xFFFFFFFF137CA18LL;
    value_9 = 0xFFFFFFFF0230AB7LL;
    do {
        vector_2 = v_pmovsxdq((Vec128) * (uint64 *)(arg_1 + value_1 - 12));
        *(Vec128 *)vector_3.m256i_i8 = vector_2;
        vector_3.m256i_i64[2] = 0;
        vector_3.m256i_i64[3] = 0;
        value_2 = *(int *)(arg_1 + value_1 - 16);
        vector_4 = v_pmovsxdq((Vec128)AT(uint64, arg_1, value_1));
        *(Vec128 *)vector_5.m256i_i8 = vector_4;
        vector_5.m256i_i64[2] = 0;
        vector_5.m256i_i64[3] = 0;
        value_3 = *(int *)(arg_1 + value_1 - 4);
        vector_6 = v256_permq(vector_3, 21);
        value_4 = (uint64)(value_10 * vector_2.m128i_i64[0] + 0x8000000) >> 28;
        value_5 = (uint64)(0xFFFFFFFF137CA18LL * vector_2.m128i_i64[0] + 0x8000000) >> 28;
        vector_7.m128i_i32[0] = value_4 + ((uint64)(35037858 * value_2 + 0x8000000) >> 28);
        vector_8 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_6, (Vec256)mp3_block_aeb540), vector_1),
                                         v256_psllq(v256_paddq(v256_pmuludq(vector_6, (Vec256)mp3_block_ae8b60),
                                                               v256_pmuludq(v256_psrlq(vector_6, 32), (Vec256)mp3_block_aeb540)),
                                                    32)),
                              28);
        vector_7.m128i_i32[1] = value_5 + ((uint64)(102725802 * value_2 + 0x8000000) >> 28);
        vector_7.m128i_i32[2] = value_5 + ((uint64)(163413152 * value_2 + 0x8000000) >> 28);
        vector_7.m128i_i32[3] = (uint64)((uint64)text_1 * value_2 + 0x8000000) >> 28;
        value_6 = (uint64)(248002024 * vector_4.m128i_i64[0] + 0x8000000) >> 28;
        vector_9 = (Vec128)(uint32)value_6;
        vector_9.m128i_i32[1] = (uint64)(value_10 * vector_4.m128i_i64[0] + 0x8000000) >> 28;
        vector_9.m128i_i32[3] = (uint64)(35037858 * value_3 + 0x8000000) >> 28;
        vector_10 = v256_permq(vector_5, 21);
        vector_2.m128i_i64[0] = value_3;
        *(Vec128 *)vector_3.m256i_i8 = vector_2;
        vector_3.m256i_i64[2] = 0;
        vector_3.m256i_i64[3] = 0;
        vector_11 = v256_permq(vector_3, 64);
        vector_12 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_11, (Vec256)mp3_block_aea5e0), vector_1),
                                          v256_psllq(v256_paddq(v256_pmuludq(vector_11, (Vec256)mp3_block_aea600),
                                                                v256_pmuludq(v256_psrlq(vector_11, 32), (Vec256)mp3_block_aea5e0)),
                                                     32)),
                               28);
        value_7 = value_4 + ((uint64)(0xFFFFFFFF137CA18LL * value_2 + 0x8000000) >> 28) +
                  ((uint64)(248002024 * value_3 + 0x8000000) >> 28) + ((uint64)(102725802 * vector_2.m128i_i64[1] + 0x8000000) >> 28) +
                  value_6 + ((uint64)(102725802 * vector_4.m128i_i64[1] + 0x8000000) >> 28);
        value_8 = value_5 + ((uint64)(value_9 * value_2 + 0x8000000) >> 28) +
                  ((uint64)((uint64)text_1 * vector_2.m128i_i64[1] + 0x8000000) >> 28) +
                  ((uint64)((uint64)text_2 * value_3 + 0x8000000) >> 28) + vector_9.m128i_i32[1] +
                  ((uint64)(0xFFFFFFFFDE95D5ELL * vector_4.m128i_i64[1] + 0x8000000) >> 28);
        vector_13 = v256_psrlq(v256_paddq(v256_paddq(v256_pmuludq(vector_10, (Vec256)mp3_block_aeb560), vector_1),
                                          v256_psllq(v256_paddq(v256_pmuludq(vector_10, (Vec256)mp3_block_aecee0),
                                                                v256_pmuludq(v256_psrlq(vector_10, 32), (Vec256)mp3_block_aeb560)),
                                                     32)),
                               28);
        *(Vec128 *)vector_12.m256i_i8 = v_paddd(
            v_paddd(v_paddd(vector_7, (Vec128)v_shufps(*(Vec128 *)vector_8.m256i_i8, *(Vec128 *)&vector_8.m256i_u64[2], 136)),
                    (Vec128)v_shufps(*(Vec128 *)vector_12.m256i_i8, *(Vec128 *)&vector_12.m256i_u64[2], 136)),
            v_paddd(v_pshufd(vector_9, 212), (Vec128)v_shufps(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2], 136)));
        vector_14 = v_paddd(v_pslldq((Vec128)(uint32)((uint64)((uint64)text_2 * vector_4.m128i_i64[1] + 0x8000000) >> 28), 12),
                            *(Vec128 *)vector_12.m256i_i8);
        vector_30.m128i_i32[(uint64)value_1 / 2 + 3] = vector_14.m128i_i32[3];
        *(int64 *)((char *)&value_9 + 2 * value_1) = v_pshufd(*(Vec128 *)vector_12.m256i_i8, 230).m128i_u64[0];
        *(uint32 *)((char *)&text_3 + 2 * value_1 + 4) = value_7;
        vector_30.m128i_i32[(uint64)value_1 / 2 + 2] = value_7;
        LOW32((&text_2)[(uint64)value_1 / 4]) = vector_12.m256i_i32[0];
        *(Vec128 *)((char *)&text_2 + 2 * value_1 + 4) = v_pblendd(v_psubd((Vec128)0LL, *(Vec128 *)vector_12.m256i_i8), vector_14, 8);
        vector_30.m128i_i32[(uint64)value_1 / 2] = value_8;
        vector_30.m128i_i32[(uint64)value_1 / 2 + 1] = value_8;
        value_1 += 24;
    } while ((uint32)value_1 != 88);
    vector_15 = *(Vec128 *)&vector_32.m256i_u64[1];
    vector_16 = *(Vec128 *)buffer_2;
    *(uint128 *)arg_2 = 0u;
    vector_17 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_30), (Vec256)mp3_block_aea080), vector_1), 28);
    AT(Vec128, arg_2, 24) = v_shufps(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2], 136);
    vector_18 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&buffer_2[3]), (Vec256)mp3_block_ae8b20), vector_1), 28);
    vector_19 = v_shufps(*(Vec128 *)vector_18.m256i_i8, *(Vec128 *)&vector_18.m256i_u64[2], 136);
    vector_20 = v256_pmovzxdq(vector_31);
    vector_21 = v256_pmovzxdq(*(Vec128 *)&buffer_1[8]);
    AT(Vec128, arg_2, 96) = vector_19;
    AT(uint128, arg_2, 120) = 0u;
    AT(uint32, arg_2, 16) = 0;
    AT(uint32, arg_2, 40) = (uint64)(248002024LL * value_11 + 0x8000000) >> 28;
    vector_22 = v256_paddq(v256_pmuldq(vector_20, (Vec256)mp3_block_ae8b20), vector_1);
    vector_23 = v256_paddq(v256_pmuldq(vector_21, (Vec256)mp3_block_aea080), vector_1);
    AT(uint32, arg_2, 112) = (uint64)(102725802LL * value_13 + 0x8000000) >> 28;
    AT(uint32, arg_2, 136) = 0;
    AT(uint32, arg_2, 20) = 0;
    AT(uint32, arg_2, 44) = (uint64)(266138953LL * value_12 + 0x8000000) >> 28;
    vector_24 = v256_paddq(v256_pmuldq(v256_pmovzxdq(v_punpcklqdq(*(Vec128 *)buffer_1, vector_15)), (Vec256)mp3_block_aea900), vector_1);
    vector_25 = v256_perm2i128(vector_22, vector_24, 49);
    wide_1 = *(uint128 *)vector_24.m256i_i8;
    *(uint128 *)vector_24.m256i_i8 = *(uint128 *)vector_22.m256i_i8;
    *(uint128 *)&vector_24.m256i_u64[2] = wide_1;
    vector_26 =
        v256_paddq(v256_pmuldq(v256_pmovzxdq(v_punpcklqdq(*(Vec128 *)vector_32.m256i_i8, vector_16)), (Vec256)mp3_block_aed840), vector_1);
    vector_27 = v256_perm2i128(vector_23, vector_26, 49);
    wide_2 = *(uint128 *)vector_26.m256i_i8;
    *(uint128 *)vector_26.m256i_i8 = *(uint128 *)vector_23.m256i_i8;
    *(uint128 *)&vector_26.m256i_u64[2] = wide_2;
    AT(Vec256, arg_2, 48) = v256_paddd((Vec256)v256_shufps((Vec256)v256_psrlq(vector_26, 28), (Vec256)v256_psrlq(vector_27, 28), 136),
                                       (Vec256)v256_shufps((Vec256)v256_psrlq(vector_24, 28), (Vec256)v256_psrlq(vector_25, 28), 136));
    vector_28 =
        v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&vector_32.m256i_u64[2]), (Vec256)mp3_block_ae7f40), vector_1), 28);
    vector_29 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(*(Vec128 *)&buffer_2[1]), (Vec256)mp3_block_ae9d00), vector_1), 28);
    AT(Vec128, arg_2, 80) = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_29.m256i_i8, *(Vec128 *)&vector_29.m256i_u64[2], 136),
                                    (Vec128)v_shufps(*(Vec128 *)vector_28.m256i_i8, *(Vec128 *)&vector_28.m256i_u64[2], 136));
    result = (uint64)(35037858LL * value_14 + 0x8000000) >> 28;
    AT(uint32, arg_2, 116) = result;
    AT(uint32, arg_2, 140) = 0;
    return result;
}

// ============================================================================
//  MAD Synthesis
// ============================================================================

// Initialises the synthesis state.
int64 mad_synth_init(int64 arg_1) {
    int64 result;

    mad_synth_mute((uint128 *)arg_1);
    AT(uint32, arg_1, 4104) = 0;
    AT(uint64, arg_1, 4096) = 0;
    return result;
}

// Zeroes the synthesis filter banks.
void mad_synth_mute(uint128 *pointer_1) {
    pointer_1[30] = 0u;
    pointer_1[31] = 0u;
    pointer_1[28] = 0u;
    pointer_1[29] = 0u;
    pointer_1[26] = 0u;
    pointer_1[27] = 0u;
    pointer_1[24] = 0u;
    pointer_1[25] = 0u;
    pointer_1[22] = 0u;
    pointer_1[23] = 0u;
    pointer_1[20] = 0u;
    pointer_1[21] = 0u;
    pointer_1[18] = 0u;
    pointer_1[19] = 0u;
    pointer_1[16] = 0u;
    pointer_1[17] = 0u;
    pointer_1[14] = 0u;
    pointer_1[15] = 0u;
    pointer_1[12] = 0u;
    pointer_1[13] = 0u;
    pointer_1[10] = 0u;
    pointer_1[11] = 0u;
    pointer_1[8] = 0u;
    pointer_1[9] = 0u;
    pointer_1[6] = 0u;
    pointer_1[7] = 0u;
    pointer_1[4] = 0u;
    pointer_1[5] = 0u;
    pointer_1[2] = 0u;
    pointer_1[3] = 0u;
    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    pointer_1[96] = 0u;
    pointer_1[97] = 0u;
    pointer_1[64] = 0u;
    pointer_1[65] = 0u;
    pointer_1[32] = 0u;
    pointer_1[33] = 0u;
    pointer_1[98] = 0u;
    pointer_1[99] = 0u;
    pointer_1[66] = 0u;
    pointer_1[67] = 0u;
    pointer_1[34] = 0u;
    pointer_1[35] = 0u;
    pointer_1[100] = 0u;
    pointer_1[101] = 0u;
    pointer_1[68] = 0u;
    pointer_1[69] = 0u;
    pointer_1[36] = 0u;
    pointer_1[37] = 0u;
    pointer_1[102] = 0u;
    pointer_1[103] = 0u;
    pointer_1[70] = 0u;
    pointer_1[71] = 0u;
    pointer_1[38] = 0u;
    pointer_1[39] = 0u;
    pointer_1[104] = 0u;
    pointer_1[105] = 0u;
    pointer_1[72] = 0u;
    pointer_1[73] = 0u;
    pointer_1[40] = 0u;
    pointer_1[41] = 0u;
    pointer_1[106] = 0u;
    pointer_1[107] = 0u;
    pointer_1[74] = 0u;
    pointer_1[75] = 0u;
    pointer_1[42] = 0u;
    pointer_1[43] = 0u;
    pointer_1[108] = 0u;
    pointer_1[109] = 0u;
    pointer_1[76] = 0u;
    pointer_1[77] = 0u;
    pointer_1[44] = 0u;
    pointer_1[45] = 0u;
    pointer_1[110] = 0u;
    pointer_1[111] = 0u;
    pointer_1[78] = 0u;
    pointer_1[79] = 0u;
    pointer_1[46] = 0u;
    pointer_1[47] = 0u;
    pointer_1[112] = 0u;
    pointer_1[113] = 0u;
    pointer_1[80] = 0u;
    pointer_1[81] = 0u;
    pointer_1[48] = 0u;
    pointer_1[49] = 0u;
    pointer_1[114] = 0u;
    pointer_1[115] = 0u;
    pointer_1[82] = 0u;
    pointer_1[83] = 0u;
    pointer_1[50] = 0u;
    pointer_1[51] = 0u;
    pointer_1[116] = 0u;
    pointer_1[117] = 0u;
    pointer_1[84] = 0u;
    pointer_1[85] = 0u;
    pointer_1[52] = 0u;
    pointer_1[53] = 0u;
    pointer_1[118] = 0u;
    pointer_1[119] = 0u;
    pointer_1[86] = 0u;
    pointer_1[87] = 0u;
    pointer_1[54] = 0u;
    pointer_1[55] = 0u;
    pointer_1[120] = 0u;
    pointer_1[121] = 0u;
    pointer_1[88] = 0u;
    pointer_1[89] = 0u;
    pointer_1[56] = 0u;
    pointer_1[57] = 0u;
    pointer_1[122] = 0u;
    pointer_1[123] = 0u;
    pointer_1[90] = 0u;
    pointer_1[91] = 0u;
    pointer_1[58] = 0u;
    pointer_1[59] = 0u;
    pointer_1[124] = 0u;
    pointer_1[125] = 0u;
    pointer_1[92] = 0u;
    pointer_1[93] = 0u;
    pointer_1[60] = 0u;
    pointer_1[61] = 0u;
    pointer_1[126] = 0u;
    pointer_1[127] = 0u;
    pointer_1[94] = 0u;
    pointer_1[95] = 0u;
    pointer_1[62] = 0u;
    pointer_1[63] = 0u;
    pointer_1[158] = 0u;
    pointer_1[159] = 0u;
    pointer_1[156] = 0u;
    pointer_1[157] = 0u;
    pointer_1[154] = 0u;
    pointer_1[155] = 0u;
    pointer_1[152] = 0u;
    pointer_1[153] = 0u;
    pointer_1[150] = 0u;
    pointer_1[151] = 0u;
    pointer_1[148] = 0u;
    pointer_1[149] = 0u;
    pointer_1[146] = 0u;
    pointer_1[147] = 0u;
    pointer_1[144] = 0u;
    pointer_1[145] = 0u;
    pointer_1[142] = 0u;
    pointer_1[143] = 0u;
    pointer_1[140] = 0u;
    pointer_1[141] = 0u;
    pointer_1[138] = 0u;
    pointer_1[139] = 0u;
    pointer_1[136] = 0u;
    pointer_1[137] = 0u;
    pointer_1[134] = 0u;
    pointer_1[135] = 0u;
    pointer_1[132] = 0u;
    pointer_1[133] = 0u;
    pointer_1[130] = 0u;
    pointer_1[131] = 0u;
    pointer_1[128] = 0u;
    pointer_1[129] = 0u;
    pointer_1[224] = 0u;
    pointer_1[225] = 0u;
    pointer_1[192] = 0u;
    pointer_1[193] = 0u;
    pointer_1[160] = 0u;
    pointer_1[161] = 0u;
    pointer_1[226] = 0u;
    pointer_1[227] = 0u;
    pointer_1[194] = 0u;
    pointer_1[195] = 0u;
    pointer_1[162] = 0u;
    pointer_1[163] = 0u;
    pointer_1[228] = 0u;
    pointer_1[229] = 0u;
    pointer_1[196] = 0u;
    pointer_1[197] = 0u;
    pointer_1[164] = 0u;
    pointer_1[165] = 0u;
    pointer_1[230] = 0u;
    pointer_1[231] = 0u;
    pointer_1[198] = 0u;
    pointer_1[199] = 0u;
    pointer_1[166] = 0u;
    pointer_1[167] = 0u;
    pointer_1[232] = 0u;
    pointer_1[233] = 0u;
    pointer_1[200] = 0u;
    pointer_1[201] = 0u;
    pointer_1[168] = 0u;
    pointer_1[169] = 0u;
    pointer_1[234] = 0u;
    pointer_1[235] = 0u;
    pointer_1[202] = 0u;
    pointer_1[203] = 0u;
    pointer_1[170] = 0u;
    pointer_1[171] = 0u;
    pointer_1[236] = 0u;
    pointer_1[237] = 0u;
    pointer_1[204] = 0u;
    pointer_1[205] = 0u;
    pointer_1[172] = 0u;
    pointer_1[173] = 0u;
    pointer_1[238] = 0u;
    pointer_1[239] = 0u;
    pointer_1[206] = 0u;
    pointer_1[207] = 0u;
    pointer_1[174] = 0u;
    pointer_1[175] = 0u;
    pointer_1[240] = 0u;
    pointer_1[241] = 0u;
    pointer_1[208] = 0u;
    pointer_1[209] = 0u;
    pointer_1[176] = 0u;
    pointer_1[177] = 0u;
    pointer_1[242] = 0u;
    pointer_1[243] = 0u;
    pointer_1[210] = 0u;
    pointer_1[211] = 0u;
    pointer_1[178] = 0u;
    pointer_1[179] = 0u;
    pointer_1[244] = 0u;
    pointer_1[245] = 0u;
    pointer_1[212] = 0u;
    pointer_1[213] = 0u;
    pointer_1[180] = 0u;
    pointer_1[181] = 0u;
    pointer_1[246] = 0u;
    pointer_1[247] = 0u;
    pointer_1[214] = 0u;
    pointer_1[215] = 0u;
    pointer_1[182] = 0u;
    pointer_1[183] = 0u;
    pointer_1[248] = 0u;
    pointer_1[249] = 0u;
    pointer_1[216] = 0u;
    pointer_1[217] = 0u;
    pointer_1[184] = 0u;
    pointer_1[185] = 0u;
    pointer_1[250] = 0u;
    pointer_1[251] = 0u;
    pointer_1[218] = 0u;
    pointer_1[219] = 0u;
    pointer_1[186] = 0u;
    pointer_1[187] = 0u;
    pointer_1[252] = 0u;
    pointer_1[253] = 0u;
    pointer_1[220] = 0u;
    pointer_1[221] = 0u;
    pointer_1[188] = 0u;
    pointer_1[189] = 0u;
    pointer_1[254] = 0u;
    pointer_1[255] = 0u;
    pointer_1[222] = 0u;
    pointer_1[223] = 0u;
    pointer_1[190] = 0u;
    pointer_1[191] = 0u;
}

// Turns a decoded frame's subbands into samples.
int64 mad_synth_frame(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2, value_3;
    int64 result;

    value_1 = ((AT(uint32, arg_2, 4) | 0x200000000uLL) - 1) >> 32;
    if (*(uint32 *)arg_2 == 1) {
        value_2 = 12;
    } else if (*(uint32 *)arg_2 == 3) {
        value_2 = 18;
        if ((AT(uint8, arg_2, 33) & 0x10) == 0)
            value_2 = 36;
    } else {
        value_2 = 36;
    }
    value_3 = AT(uint32, arg_2, 24);
    AT(uint32, arg_1, 4100) = value_3;
    AT(uint16, arg_1, 4104) = value_1;
    AT(uint16, arg_1, 4106) = 32 * value_2;
    if ((AT(uint8, arg_2, 56) & 2) != 0) {
        AT(uint32, arg_1, 4100) = value_3 >> 1;
        AT(uint16, arg_1, 4106) = 16 * value_2;
        synth_half(arg_1, arg_2, value_1, value_2);
    } else {
        synth_full(arg_1, arg_2, value_1, value_2);
    }
    AT(uint32, arg_1, 4096) = (AT(uint32, arg_1, 4096) + value_2) & 0xF;
    return result;
}

// Full rate subband synthesis.
void synth_full(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int128 wide_1, wide_2;
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_14, value_15,
        value_17;
    int64 value_18, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_30;
    uint32 value_6;
    Vec128 vector_1, vector_7, vector_8, vector_9, vector_12, vector_13, vector_14, vector_17, vector_18, vector_19, vector_21, vector_22,
        vector_23, vector_31;
    Vec128 vector_32, vector_33, vector_37, vector_38;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_10, vector_11, vector_15, vector_16, vector_20, vector_24, vector_25,
        vector_26, vector_27;
    Vec256 vector_28, vector_29, vector_30, vector_34, vector_35, vector_36;
    int value_13, value_19, value_29;
    uint64 value_16;
    Vec256 vector_39;
    uint32 *pointer_1;
    int *pointer_2;
    uint32 *pointer_3;
    char *text_1;
    int *pointer_4;
    char *text_2;
    int *pointer_5;

    if (arg_3 && arg_4) {
        *(uint64 *)&wide_1 = 0x8000;
        *((uint64 *)&wide_1 + 1) = 0x8000;
        *(uint64 *)&wide_2 = 0x8000;
        *((uint64 *)&wide_2 + 1) = 0x8000;
        value_24 = arg_3;
        value_1 = arg_4;
        value_2 = 0;
        value_26 = value_1;
        value_3 = arg_1 + 1024;
        value_21 = arg_1;
        *(uint128 *)vector_39.m256_f32 = wide_1;
        *(uint128 *)&vector_39.m256_f32[4] = wide_2;
        do {
            value_4 = value_2;
            value_25 = value_2;
            value_23 = value_3;
            value_5 = 4608 * value_2;
            pointer_1 = (uint32 *)(arg_1 + value_5 + 4108);
            value_6 = AT(uint32, arg_1, 4096);
            value_7 = 0;
            value_22 = arg_1 + (value_4 << 11);
            value_27 = arg_2 + value_5;
            do {
                value_30 = value_7;
                value_8 = (uint8)(value_6 & 1) << 9;
                value_28 = value_6 >> 1;
                dct32((uint32 *)((value_7 << 7) + value_27 + 60), value_6 >> 1, value_22 + value_8, value_22 + value_8 + 1024);
                value_9 = ((uint8)value_6 + 15) & 0xE;
                value_10 = value_6 & 0xFFFFFFFE;
                value_29 = !(value_6 & 1);
                vector_1.m128i_i32[0] = mp3_data_34980f0[value_9 + 9];
                value_11 = (uint32)(value_29 << 9);
                vector_2 = v256_pmovsxdq(*(Vec128 *)(value_22 + value_11 + 16));
                vector_3 = v256_pmovsxdq(AT(Vec128, value_22, value_11));
                value_12 = value_23 + value_11;
                vector_1.m128i_i32[1] = mp3_data_34980f0[value_9 + 7];
                vector_1.m128i_i32[2] = mp3_data_34980f0[value_9 + 5];
                vector_1.m128i_i32[3] = mp3_data_34980f0[value_9 + 3];
                vector_4 = v256_pmuldq(v256_pmovzxdq(vector_1), vector_2);
                vector_1.m128i_i32[0] = mp3_data_34980f0[value_9 + 1];
                vector_1.m128i_i32[1] = mp3_data_34980f0[value_9 + 15];
                vector_5 = v256_psrlq(v256_paddq(vector_4, (Vec256)vector_39), 16);
                vector_1.m128i_i32[2] = mp3_data_34980f0[value_9 + 13];
                vector_1.m128i_i32[3] = mp3_data_34980f0[value_9 + 11];
                vector_6 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_1), vector_3), (Vec256)vector_39), 16);
                vector_7 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_6.m256i_i8, *(Vec128 *)&vector_6.m256i_u64[2], 136),
                                   (Vec128)v_shufps(*(Vec128 *)vector_5.m256i_i8, *(Vec128 *)&vector_5.m256i_u64[2], 136));
                vector_8 = v_paddd(vector_7, v_pshufd(vector_7, 238));
                vector_9.m128i_i32[0] = mp3_data_34980f0[value_10 + 14];
                vector_10 = v256_pmovzxdq(*(Vec128 *)(value_22 + value_8 + 4));
                value_13 = ((uint64)(AT(int, value_22, value_8) * (int64)mp3_data_34980f0[value_10] + 0x8000) >> 16) -
                           v_paddd(vector_8, v_pshufd(vector_8, 85)).m128i_u32[0];
                vector_9.m128i_i32[1] = mp3_data_34980f0[value_10 + 12];
                vector_9.m128i_i32[2] = mp3_data_34980f0[value_10 + 10];
                value_14 = *(int *)(value_22 + value_8 + 24) * (int64)mp3_data_34980f0[value_10 + 4];
                value_15 = *(int *)(value_22 + value_8 + 28);
                value_16 = *(int *)(value_22 + value_8 + 20) * (int64)mp3_data_34980f0[value_10 + 6] + 0x8000;
                value_17 = value_21 + value_8;
                vector_9.m128i_i32[3] = mp3_data_34980f0[value_10 + 8];
                LOW32(value_10) = (value_16 >> 16) + ((uint64)(value_14 + 0x8000) >> 16) +
                                  ((uint64)(value_15 * mp3_data_34980f0[value_10 + 2] + 0x8000) >> 16);
                pointer_2 = &mp3_data_34980f0[value_9 + 47];
                vector_11 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_9), vector_10), (Vec256)vector_39), 16);
                vector_12 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_11.m256i_i8, *(Vec128 *)&vector_11.m256i_u64[2], 136),
                                    v_pshufd(*(Vec128 *)&vector_11.m256i_u64[2], 136));
                *pointer_1 = value_13 + v_paddd(vector_12, v_pshufd(vector_12, 85)).m128i_u32[0] + value_10;
                pointer_3 = pointer_1 + 31;
                pointer_1 += 17;
                text_1 = (char *)&mp3_data_3498170 - 4 * value_9 + 112;
                pointer_4 = &mp3_data_34980f0[2 * value_28 + 46];
                value_18 = 0;
                text_2 = (char *)&mp3_data_3498170 - 8 * value_28 + 116;
                do {
                    vector_13.m128i_i32[0] = pointer_2[value_18 - 6];
                    vector_14.m128i_i32[0] = pointer_2[value_18 - 14];
                    vector_13.m128i_i32[1] = pointer_2[value_18 - 8];
                    vector_14.m128i_i32[1] = pointer_2[value_18];
                    vector_13.m128i_i32[2] = pointer_2[value_18 - 10];
                    vector_14.m128i_i32[2] = pointer_2[value_18 - 2];
                    vector_13.m128i_i32[3] = pointer_2[value_18 - 12];
                    vector_14.m128i_i32[3] = pointer_2[value_18 - 4];
                    vector_15 =
                        v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_13), v256_pmovsxdq(*(Vec128 *)(value_12 + value_18 + 16))),
                                              (Vec256)vector_39),
                                   16);
                    vector_16 = v256_psrlq(
                        v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_14), v256_pmovsxdq(AT(Vec128, value_12, value_18))), (Vec256)vector_39),
                        16);
                    vector_17 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_16.m256i_i8, *(Vec128 *)&vector_16.m256i_u64[2], 136),
                                        (Vec128)v_shufps(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2], 136));
                    vector_18 = v_paddd(vector_17, v_pshufd(vector_17, 238));
                    vector_19.m128i_i32[0] = pointer_4[value_18 - 4];
                    value_19 = ((uint64)(*(int *)(value_17 + value_18 + 60) * (int64)pointer_4[value_18 - 12] + 0x8000) >> 16) -
                               v_paddd(vector_18, v_pshufd(vector_18, 85)).m128i_u32[0];
                    vector_19.m128i_i32[1] = pointer_4[value_18 - 6];
                    vector_19.m128i_i32[2] = pointer_4[value_18 - 8];
                    vector_19.m128i_i32[3] = pointer_4[value_18 - 10];
                    vector_20 =
                        v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_19), v256_pmovzxdq(*(Vec128 *)(value_17 + value_18 + 44))),
                                              (Vec256)vector_39),
                                   16);
                    vector_21 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2], 136),
                                        v_pshufd(*(Vec128 *)&vector_20.m256i_u64[2], 136));
                    *(pointer_1 - 16) = value_19 + v_paddd(vector_21, v_pshufd(vector_21, 85)).m128i_u32[0] +
                                        ((uint64)(*(int *)(value_17 + value_18 + 40) * (int64)pointer_4[value_18 - 2] + 0x8000) >> 16) +
                                        ((uint64)(*(int *)(value_17 + value_18 + 36) * (int64)pointer_4[value_18] + 0x8000) >> 16) +
                                        ((uint64)(*(int *)(value_17 + value_18 + 32) * (int64)pointer_4[value_18 - 14] + 0x8000) >> 16);
                    ++pointer_1;
                    vector_22.m128i_i32[0] = *(uint32 *)&text_1[4 * value_18 - 56];
                    vector_23.m128i_i32[0] = *(uint32 *)&text_2[4 * value_18 - 56];
                    vector_24 = v256_pmovzxdq(*(Vec128 *)(value_17 + value_18 + 48));
                    vector_22.m128i_i32[1] = *(uint32 *)&text_1[4 * value_18 - 48];
                    vector_23.m128i_i32[1] = *(uint32 *)&text_2[4 * value_18 - 48];
                    vector_22.m128i_i32[2] = *(uint32 *)&text_1[4 * value_18 - 40];
                    vector_23.m128i_i32[2] = *(uint32 *)&text_2[4 * value_18 - 40];
                    vector_22.m128i_i32[3] = *(uint32 *)&text_1[4 * value_18 - 32];
                    vector_23.m128i_i32[3] = *(uint32 *)&text_2[4 * value_18 - 32];
                    vector_25 = v256_pmuldq(v256_pmovzxdq(vector_22), v256_pmovzxdq(AT(Vec128, value_12, value_18)));
                    vector_22.m128i_i32[0] = *(uint32 *)&text_1[4 * value_18 - 24];
                    vector_22.m128i_i32[1] = *(uint32 *)&text_1[4 * value_18 - 16];
                    vector_26 = v256_psrlq(v256_paddq(vector_25, (Vec256)vector_39), 16);
                    vector_27 =
                        v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_23), v256_pmovzxdq(*(Vec128 *)(value_17 + value_18 + 32))),
                                              (Vec256)vector_39),
                                   16);
                    vector_22.m128i_i32[2] = *(uint32 *)&text_1[4 * value_18 - 8];
                    vector_22.m128i_i32[3] = *(uint32 *)&text_1[4 * value_18];
                    vector_28 = v256_pmuldq(v256_pmovzxdq(vector_22), v256_pmovzxdq(*(Vec128 *)(value_12 + value_18 + 16)));
                    vector_22.m128i_i32[0] = *(uint32 *)&text_2[4 * value_18 - 24];
                    vector_22.m128i_i32[1] = *(uint32 *)&text_2[4 * value_18 - 16];
                    vector_29 = v256_psrlq(v256_paddq(vector_28, (Vec256)vector_39), 16);
                    vector_22.m128i_i32[2] = *(uint32 *)&text_2[4 * value_18 - 8];
                    vector_22.m128i_i32[3] = *(uint32 *)&text_2[4 * value_18];
                    value_18 += 32;
                    vector_30 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_22), vector_24), (Vec256)vector_39), 16);
                    vector_31 = v_paddd(v_paddd((Vec128)v_shufps(*(Vec128 *)vector_27.m256i_i8, *(Vec128 *)&vector_27.m256i_u64[2], 136),
                                                (Vec128)v_shufps(*(Vec128 *)vector_26.m256i_i8, *(Vec128 *)&vector_26.m256i_u64[2], 136)),
                                        v_paddd((Vec128)v_shufps(*(Vec128 *)vector_30.m256i_i8, *(Vec128 *)&vector_30.m256i_u64[2], 136),
                                                (Vec128)v_shufps(*(Vec128 *)vector_29.m256i_i8, *(Vec128 *)&vector_29.m256i_u64[2], 136)));
                    vector_32 = v_paddd(vector_31, v_pshufd(vector_31, 238));
                    *pointer_3-- = v_paddd(vector_32, v_pshufd(vector_32, 85)).m128i_u32[0];
                } while ((uint32)value_18 != 480);
                pointer_5 = &mp3_data_34980f0[((uint8)value_6 + 15) & 0xE];
                vector_33.m128i_i32[0] = pointer_5[value_18 + 41];
                value_20 = value_23 + (uint32)(value_29 << 9);
                value_6 = ((uint8)value_6 + 1) & 0xF;
                vector_33.m128i_i32[1] = pointer_5[value_18 + 39];
                vector_33.m128i_i32[2] = pointer_5[value_18 + 37];
                vector_33.m128i_i32[3] = pointer_5[value_18 + 35];
                vector_34 = v256_pmuldq(v256_pmovzxdq(vector_33), v256_pmovsxdq(*(Vec128 *)(value_18 + value_20 + 16)));
                vector_33.m128i_i32[0] = pointer_5[value_18 + 33];
                vector_33.m128i_i32[1] = pointer_5[value_18 + 47];
                vector_35 = v256_psrlq(v256_paddq(vector_34, (Vec256)vector_39), 16);
                vector_33.m128i_i32[2] = pointer_5[value_18 + 45];
                vector_33.m128i_i32[3] = pointer_5[value_18 + 43];
                vector_36 = v256_psrlq(
                    v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_33), v256_pmovsxdq(AT(Vec128, value_18, value_20))), (Vec256)vector_39),
                    16);
                vector_37 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_36.m256i_i8, *(Vec128 *)&vector_36.m256i_u64[2], 136),
                                    (Vec128)v_shufps(*(Vec128 *)vector_35.m256i_i8, *(Vec128 *)&vector_35.m256i_u64[2], 136));
                vector_38 = v_paddd(vector_37, v_pshufd(vector_37, 238));
                *(pointer_1 - 16) = -v_paddd(vector_38, v_pshufd(vector_38, 85)).m128i_i32[0];
                value_7 = value_30 + 1;
            } while (value_30 + 1 != value_26);
            value_21 += 2048;
            value_3 = value_23 + 2048;
            value_2 = value_25 + 1;
        } while (value_25 + 1 != value_24);
    }
}

// Half rate subband synthesis.
void synth_half(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int128 wide_1, wide_2;
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_8, value_9, value_12, value_13, value_15, value_16, value_17,
        value_19;
    int64 value_20, value_21, value_22, value_24, value_26, value_27, value_28, value_29, value_30, value_31, value_32, value_33, value_35;
    int value_6, value_11, value_18, value_23, value_25, value_34;
    Vec128 vector_1, vector_2, vector_5, vector_6, vector_7, vector_11, vector_12, vector_13, vector_16, vector_17, vector_21, vector_22,
        vector_23, vector_25;
    Vec128 vector_26, vector_34, vector_35;
    Vec256 vector_3, vector_4, vector_8, vector_9, vector_10, vector_14, vector_15, vector_18, vector_19, vector_20, vector_24, vector_27,
        vector_28, vector_29;
    Vec256 vector_30, vector_31, vector_32, vector_33;
    uint32 value_10;
    char value_14, value_36;
    Vec256 vector_36;
    int *pointer_1;
    uint32 *pointer_2;
    int *pointer_3;
    uint32 *pointer_4;
    int *pointer_5;
    char *text_1;
    char *text_2;
    uint32 *pointer_6;
    uint32 *pointer_7;

    if (arg_3 && arg_4) {
        *(uint64 *)&wide_1 = 0x8000;
        *((uint64 *)&wide_1 + 1) = 0x8000;
        *(uint64 *)&wide_2 = 0x8000;
        *((uint64 *)&wide_2 + 1) = 0x8000;
        value_29 = arg_3;
        value_1 = arg_4;
        value_2 = 0;
        value_31 = value_1;
        value_3 = arg_1 + 1024;
        value_27 = arg_1;
        *(uint128 *)vector_36.m256_f32 = wide_1;
        *(uint128 *)&vector_36.m256_f32[4] = wide_2;
        do {
            value_4 = value_2;
            value_30 = value_2;
            value_28 = value_3;
            value_5 = 4608 * value_2;
            value_6 = AT(uint32, arg_1, 4096);
            value_33 = arg_1 + (value_4 << 11);
            value_7 = arg_1 + value_5 + 4108;
            value_8 = 0;
            value_32 = arg_2 + value_5;
            do {
                value_10 = value_6;
                value_11 = value_6 & 1;
                value_35 = value_8;
                pointer_7 = (uint32 *)value_7;
                value_12 = (uint32)(value_11 << 9);
                dct32((uint32 *)((value_8 << 7) + value_32 + 60), value_10 >> 1, value_33 + value_12, value_33 + value_12 + 1024);
                value_13 = value_10 >> 1;
                value_36 = value_10;
                value_14 = 1;
                value_15 = ((uint8)value_10 + 15) & 0xE;
                value_34 = value_11 ^ 1;
                value_16 = (value_11 ^ 1u) << 9;
                value_17 = value_10 & 0xFFFFFFFE;
                vector_7.m128i_i32[0] = mp3_data_34980f0[value_15 + 9];
                vector_7.m128i_i32[1] = mp3_data_34980f0[value_15 + 7];
                value_26 = value_28 + value_16;
                vector_7.m128i_i32[2] = mp3_data_34980f0[value_15 + 5];
                vector_7.m128i_i32[3] = mp3_data_34980f0[value_15 + 3];
                vector_8 = v256_pmuldq(v256_pmovzxdq(vector_7), v256_pmovsxdq(*(Vec128 *)(value_33 + value_16 + 16)));
                vector_7.m128i_i32[0] = mp3_data_34980f0[value_15 + 1];
                vector_7.m128i_i32[1] = mp3_data_34980f0[value_15 + 15];
                vector_9 = v256_psrlq(v256_paddq(vector_8, (Vec256)vector_36), 16);
                vector_7.m128i_i32[2] = mp3_data_34980f0[value_15 + 13];
                vector_7.m128i_i32[3] = mp3_data_34980f0[value_15 + 11];
                vector_10 = v256_psrlq(
                    v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_7), v256_pmovsxdq(AT(Vec128, value_33, value_16))), (Vec256)vector_36), 16);
                vector_11 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_10.m256i_i8, *(Vec128 *)&vector_10.m256i_u64[2], 136),
                                    (Vec128)v_shufps(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2], 136));
                vector_12 = v_paddd(vector_11, v_pshufd(vector_11, 238));
                vector_13.m128i_i32[0] = mp3_data_34980f0[value_17 + 14];
                vector_14 = v256_pmovzxdq(*(Vec128 *)(value_33 + value_12 + 4));
                value_18 = ((uint64)(AT(int, value_33, value_12) * (int64)mp3_data_34980f0[value_17] + 0x8000) >> 16) -
                           v_paddd(vector_12, v_pshufd(vector_12, 85)).m128i_u32[0];
                vector_13.m128i_i32[1] = mp3_data_34980f0[value_17 + 12];
                value_19 = *(int *)(value_33 + value_12 + 20) * (int64)mp3_data_34980f0[value_17 + 6];
                vector_13.m128i_i32[2] = mp3_data_34980f0[value_17 + 10];
                value_20 = *(int *)(value_33 + value_12 + 24) * (int64)mp3_data_34980f0[value_17 + 4];
                value_21 = *(int *)(value_33 + value_12 + 28);
                value_22 = value_27 + value_12;
                vector_13.m128i_i32[3] = mp3_data_34980f0[value_17 + 8];
                pointer_2 = pointer_7 + 1;
                value_23 = ((uint64)(value_19 + 0x8000) >> 16) + ((uint64)(value_20 + 0x8000) >> 16) +
                           ((uint64)(value_21 * mp3_data_34980f0[value_17 + 2] + 0x8000) >> 16);
                pointer_3 = &mp3_data_34980f0[value_15 + 47];
                vector_15 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_13), vector_14), (Vec256)vector_36), 16);
                vector_16 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2], 136),
                                    v_pshufd(*(Vec128 *)&vector_15.m256i_u64[2], 136));
                *pointer_7 = value_18 + v_paddd(vector_16, v_pshufd(vector_16, 85)).m128i_u32[0] + value_23;
                pointer_4 = pointer_7 + 15;
                pointer_5 = &mp3_data_34980f0[2 * value_13 + 46];
                text_1 = (char *)&mp3_data_3498170 - 8 * value_13 + 116;
                value_24 = 0;
                text_2 = (char *)&mp3_data_3498170 - 4 * value_15 + 112;
                do {
                    if ((value_14 & 1) == 0) {
                        vector_17.m128i_i32[0] = pointer_3[value_24 - 6];
                        pointer_6 = pointer_4;
                        vector_17.m128i_i32[1] = pointer_3[value_24 - 8];
                        vector_17.m128i_i32[2] = pointer_3[value_24 - 10];
                        vector_17.m128i_i32[3] = pointer_3[value_24 - 12];
                        vector_18 = v256_pmuldq(v256_pmovzxdq(vector_17), v256_pmovsxdq(*(Vec128 *)(value_26 + value_24 + 16)));
                        vector_17.m128i_i32[0] = pointer_3[value_24 - 14];
                        vector_17.m128i_i32[1] = pointer_3[value_24];
                        vector_19 = v256_psrlq(v256_paddq(vector_18, (Vec256)vector_36), 16);
                        vector_17.m128i_i32[2] = pointer_3[value_24 - 2];
                        vector_17.m128i_i32[3] = pointer_3[value_24 - 4];
                        vector_20 =
                            v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_17), v256_pmovsxdq(AT(Vec128, value_26, value_24))),
                                                  (Vec256)vector_36),
                                       16);
                        vector_21 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2], 136),
                                            (Vec128)v_shufps(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2], 136));
                        vector_22 = v_paddd(vector_21, v_pshufd(vector_21, 238));
                        vector_23.m128i_i32[0] = pointer_5[value_24 - 4];
                        value_25 = ((uint64)(*(int *)(value_22 + value_24 + 60) * (int64)pointer_5[value_24 - 12] + 0x8000) >> 16) -
                                   v_paddd(vector_22, v_pshufd(vector_22, 85)).m128i_u32[0];
                        vector_23.m128i_i32[1] = pointer_5[value_24 - 6];
                        vector_23.m128i_i32[2] = pointer_5[value_24 - 8];
                        vector_23.m128i_i32[3] = pointer_5[value_24 - 10];
                        vector_24 = v256_psrlq(
                            v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_23), v256_pmovzxdq(*(Vec128 *)(value_22 + value_24 + 44))),
                                       (Vec256)vector_36),
                            16);
                        vector_25 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2], 136),
                                            v_pshufd(*(Vec128 *)&vector_24.m256i_u64[2], 136));
                        *pointer_2++ = value_25 + v_paddd(vector_25, v_pshufd(vector_25, 85)).m128i_u32[0] +
                                       ((uint64)(*(int *)(value_22 + value_24 + 40) * (int64)pointer_5[value_24 - 2] + 0x8000) >> 16) +
                                       ((uint64)(*(int *)(value_22 + value_24 + 36) * (int64)pointer_5[value_24] + 0x8000) >> 16) +
                                       ((uint64)(*(int *)(value_22 + value_24 + 32) * (int64)pointer_5[value_24 - 14] + 0x8000) >> 16);
                        vector_26.m128i_i32[0] = *(uint32 *)&text_1[4 * value_24 - 56];
                        --pointer_4;
                        vector_26.m128i_i32[1] = *(uint32 *)&text_1[4 * value_24 - 48];
                        vector_26.m128i_i32[2] = *(uint32 *)&text_1[4 * value_24 - 40];
                        vector_26.m128i_i32[3] = *(uint32 *)&text_1[4 * value_24 - 32];
                        vector_27 = v256_pmuldq(v256_pmovzxdq(vector_26), v256_pmovzxdq(*(Vec128 *)(value_22 + value_24 + 32)));
                        vector_26.m128i_i32[0] = *(uint32 *)&text_2[4 * value_24 - 56];
                        vector_26.m128i_i32[1] = *(uint32 *)&text_2[4 * value_24 - 48];
                        vector_28 = v256_psrlq(v256_paddq(vector_27, (Vec256)vector_36), 16);
                        vector_26.m128i_i32[2] = *(uint32 *)&text_2[4 * value_24 - 40];
                        vector_26.m128i_i32[3] = *(uint32 *)&text_2[4 * value_24 - 32];
                        vector_29 = v256_pmuldq(v256_pmovzxdq(vector_26), v256_pmovzxdq(AT(Vec128, value_26, value_24)));
                        vector_26.m128i_i32[0] = *(uint32 *)&text_1[4 * value_24 - 24];
                        vector_26.m128i_i32[1] = *(uint32 *)&text_1[4 * value_24 - 16];
                        vector_30 = v256_psrlq(v256_paddq(vector_29, (Vec256)vector_36), 16);
                        vector_26.m128i_i32[2] = *(uint32 *)&text_1[4 * value_24 - 8];
                        vector_26.m128i_i32[3] = *(uint32 *)&text_1[4 * value_24];
                        vector_31 = v256_pmuldq(v256_pmovzxdq(vector_26), v256_pmovzxdq(*(Vec128 *)(value_22 + value_24 + 48)));
                        vector_26.m128i_i32[0] = *(uint32 *)&text_2[4 * value_24 - 24];
                        vector_26.m128i_i32[1] = *(uint32 *)&text_2[4 * value_24 - 16];
                        vector_32 = v256_psrlq(v256_paddq(vector_31, (Vec256)vector_36), 16);
                        vector_26.m128i_i32[2] = *(uint32 *)&text_2[4 * value_24 - 8];
                        vector_26.m128i_i32[3] = *(uint32 *)&text_2[4 * value_24];
                        vector_33 = v256_psrlq(
                            v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_26), v256_pmovzxdq(*(Vec128 *)(value_26 + value_24 + 16))),
                                       (Vec256)vector_36),
                            16);
                        vector_34 =
                            v_paddd(v_paddd((Vec128)v_shufps(*(Vec128 *)vector_30.m256i_i8, *(Vec128 *)&vector_30.m256i_u64[2], 136),
                                            (Vec128)v_shufps(*(Vec128 *)vector_28.m256i_i8, *(Vec128 *)&vector_28.m256i_u64[2], 136)),
                                    v_paddd((Vec128)v_shufps(*(Vec128 *)vector_33.m256i_i8, *(Vec128 *)&vector_33.m256i_u64[2], 136),
                                            (Vec128)v_shufps(*(Vec128 *)vector_32.m256i_i8, *(Vec128 *)&vector_32.m256i_u64[2], 136)));
                        vector_35 = v_paddd(vector_34, v_pshufd(vector_34, 238));
                        *pointer_6 = v_paddd(vector_35, v_pshufd(vector_35, 85)).m128i_u32[0];
                    }
                    ++value_14;
                    value_24 += 32;
                } while ((uint32)value_24 != 480);
                pointer_1 = &mp3_data_34980f0[value_15];
                vector_1.m128i_i32[0] = pointer_1[value_24 + 41];
                vector_2.m128i_i32[0] = pointer_1[value_24 + 33];
                value_9 = value_28 + (uint32)(value_34 << 9);
                value_6 = (value_36 + 1) & 0xF;
                vector_1.m128i_i32[1] = pointer_1[value_24 + 39];
                vector_2.m128i_i32[1] = pointer_1[value_24 + 47];
                vector_1.m128i_i32[2] = pointer_1[value_24 + 37];
                vector_2.m128i_i32[2] = pointer_1[value_24 + 45];
                vector_1.m128i_i32[3] = pointer_1[value_24 + 35];
                vector_2.m128i_i32[3] = pointer_1[value_24 + 43];
                vector_3 = v256_psrlq(
                    v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_2), v256_pmovsxdq(AT(Vec128, value_24, value_9))), (Vec256)vector_36), 16);
                vector_4 = v256_psrlq(v256_paddq(v256_pmuldq(v256_pmovzxdq(vector_1), v256_pmovsxdq(*(Vec128 *)(value_24 + value_9 + 16))),
                                                 (Vec256)vector_36),
                                      16);
                vector_5 = v_paddd((Vec128)v_shufps(*(Vec128 *)vector_3.m256i_i8, *(Vec128 *)&vector_3.m256i_u64[2], 136),
                                   (Vec128)v_shufps(*(Vec128 *)vector_4.m256i_i8, *(Vec128 *)&vector_4.m256i_u64[2], 136));
                vector_6 = v_paddd(vector_5, v_pshufd(vector_5, 238));
                *pointer_2 = -v_paddd(vector_6, v_pshufd(vector_6, 85)).m128i_i32[0];
                value_7 = (int64)(pointer_2 + 8);
                value_8 = value_35 + 1;
            } while (value_35 + 1 != value_31);
            value_27 += 2048;
            value_3 = value_28 + 2048;
            value_2 = value_30 + 1;
        } while (value_30 + 1 != value_29);
    }
}

// 32 point cosine transform of the synthesis filter.
int64 dct32(uint32 *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15;
    int value_16, value_18, value_19, value_20, value_21, value_24, value_25, value_27, value_28, value_31, value_32, value_35, value_36,
        value_37;
    int value_39, value_41, value_42, value_43, value_44, value_46, value_47, value_48, value_49, value_54, value_58, value_59, value_60,
        value_62;
    int value_63, value_65, value_67, value_73, value_76, value_80, value_81, value_98, value_99, value_100, value_101, value_102,
        value_103, value_104;
    int value_106, value_107, value_109, value_110, value_112, value_113, value_114, value_115, value_116, value_117, value_118, value_120,
        value_121, value_123;
    int value_124, value_125, value_126, value_127, value_128, value_129, value_130, value_131, value_132, value_133, value_134, value_135,
        value_136, value_137;
    int value_138, value_140, value_141, value_142, value_143, value_144, value_146, value_148, value_149, value_150, value_151, value_152,
        value_153, value_154;
    int value_155, value_156, value_157, value_158, value_167;
    uint64 value_7, value_17, value_22, value_23, value_29, value_30, value_33, value_34, value_40, value_45, value_52, value_53, value_56,
        value_57;
    uint64 value_61, value_64, value_66, value_68, value_69, value_70, value_71, value_72, value_74, value_75, value_77, value_78, value_79,
        value_82;
    uint64 value_83, value_84, value_85, value_86, value_87, value_88, value_89, value_90, value_91, value_92, value_93, value_94, value_95,
        value_96;
    uint64 value_97, value_105, value_108, value_111, value_119, value_122, value_139, value_145, value_147, value_159, value_160,
        value_161, value_162, value_163;
    uint64 value_164, value_165, value_166;
    int64 value_26, value_38, value_50, value_51, value_55, result;

    value_1 = pointer_1[31];
    value_2 = pointer_1[16];
    value_3 = value_1 + *pointer_1;
    value_4 = pointer_1[15];
    value_5 = (uint64)(268112114LL * (*pointer_1 - value_1) + 0x8000000) >> 28;
    value_6 = value_2 + value_4;
    value_7 = (uint64)(13171504LL * (value_4 - value_2) + 0x8000000) >> 28;
    value_8 = value_7 + value_5;
    value_9 = value_5 - value_7;
    LOW32(value_7) = value_6 + value_3;
    value_10 = value_3 - value_6;
    value_11 = pointer_1[8];
    value_125 = value_8;
    value_123 = value_7;
    LOW32(value_7) = pointer_1[7];
    value_12 = pointer_1[24];
    value_127 = value_9;
    value_135 = value_10;
    value_13 = value_12 + value_7;
    value_14 = (uint64)(198897553LL * ((int)value_7 - value_12) + 0x8000000) >> 28;
    LOW32(value_7) = pointer_1[23];
    value_15 = value_7 + value_11 + value_13;
    value_16 = pointer_1[12];
    value_133 = value_13 - (value_7 + value_11);
    value_17 = (uint64)(180270234LL * (value_11 - (int)value_7) + 0x8000000) >> 28;
    LOW32(value_7) = value_17 + value_14;
    value_18 = value_14 - value_17;
    LOW32(value_17) = pointer_1[28];
    value_100 = value_7;
    LOW32(value_7) = pointer_1[3];
    value_152 = value_18;
    value_19 = pointer_1[19];
    value_20 = value_17 + value_7;
    LOW32(value_7) = value_7 - value_17;
    LOW32(value_17) = value_19 + value_16;
    value_21 = value_16 - value_19;
    value_22 = (uint64)(252743810LL * (int)value_7 + 0x8000000) >> 28;
    value_23 = (uint64)(90433181LL * value_21 + 0x8000000) >> 28;
    value_24 = value_23 + value_22;
    LOW32(value_22) = value_22 - value_23;
    LOW32(value_23) = pointer_1[4];
    value_115 = value_24;
    value_25 = pointer_1[27];
    value_150 = value_22;
    LOW32(value_22) = value_25 + value_23;
    value_26 = 242662778LL * ((int)value_23 - value_25);
    LOW32(value_23) = value_17 + value_20;
    value_27 = value_20 - value_17;
    LOW32(value_17) = pointer_1[11];
    value_120 = value_23;
    LOW32(value_23) = pointer_1[20];
    value_131 = value_27;
    value_28 = value_23 + value_17;
    value_29 = (uint64)(value_26 + 0x8000000) >> 28;
    value_30 = (uint64)(114770946LL * ((int)value_17 - (int)value_23) + 0x8000000) >> 28;
    LOW32(value_23) = value_30 + value_29;
    LOW32(value_29) = value_29 - value_30;
    LOW32(value_30) = value_28 + value_22;
    LOW32(value_22) = value_22 - value_28;
    value_31 = pointer_1[14];
    value_98 = value_23;
    value_103 = value_30;
    LOW32(value_23) = pointer_1[1];
    LOW32(value_30) = pointer_1[30];
    value_129 = value_22;
    LOW32(value_22) = pointer_1[17];
    value_148 = value_29;
    value_32 = value_30 + value_23;
    LOW32(value_23) = value_23 - value_30;
    LOW32(value_30) = value_22 + value_31;
    value_33 = (uint64)(265530048LL * (int)value_23 + 0x8000000) >> 28;
    value_34 = (uint64)(39387662LL * (value_31 - (int)value_22) + 0x8000000) >> 28;
    value_35 = value_34 + value_33;
    LOW32(value_33) = value_33 - value_34;
    LOW32(value_34) = pointer_1[6];
    value_112 = value_35;
    value_36 = pointer_1[25];
    value_37 = value_36 + value_34;
    value_38 = 215609380LL * ((int)value_34 - value_36);
    LOW32(value_34) = value_30 + value_32;
    value_39 = value_32 - value_30;
    LOW32(value_30) = pointer_1[9];
    value_117 = value_34;
    LOW32(value_34) = pointer_1[22];
    LOW32(value_22) = value_34 + value_30;
    LOW32(value_30) = value_30 - value_34;
    value_40 = (uint64)(value_38 + 0x8000000) >> 28;
    LOW32(value_34) = pointer_1[2];
    value_41 = value_22 + value_37;
    value_42 = value_37 - value_22;
    LOW32(value_22) = pointer_1[13];
    value_106 = value_42;
    value_43 = pointer_1[18];
    value_44 = value_43 + value_22;
    LOW32(value_22) = value_22 - value_43;
    value_45 = (uint64)(159906814LL * (int)value_30 + 0x8000000) >> 28;
    value_46 = value_45 + value_40;
    LOW32(value_40) = value_40 - value_45;
    LOW32(value_45) = pointer_1[29];
    value_47 = value_44 + value_45 + value_34;
    value_48 = value_45 + value_34 - value_44;
    value_49 = pointer_1[21];
    value_50 = 260390782LL * ((int)value_34 - (int)value_45);
    value_51 = (int)value_22;
    LOW32(value_22) = pointer_1[5];
    value_52 = (uint64)(value_50 + 0x8000000) >> 28;
    value_53 = (uint64)(65224495 * value_51 + 0x8000000) >> 28;
    LOW32(value_45) = value_53 + value_52;
    LOW32(value_52) = value_52 - value_53;
    value_109 = value_45;
    LOW32(value_45) = pointer_1[26];
    value_54 = value_45 + value_22;
    value_55 = 230244771LL * ((int)value_22 - (int)value_45);
    LOW32(value_45) = pointer_1[10];
    LOW32(value_53) = value_49 + value_45;
    value_56 = (uint64)(value_55 + 0x8000000) >> 28;
    value_57 = (uint64)(138003405LL * ((int)value_45 - value_49) + 0x8000000) >> 28;
    value_58 = value_57 + value_56;
    LOW32(value_56) = value_56 - value_57;
    LOW32(value_57) = value_53 + value_54;
    value_59 = value_54 - value_53;
    value_60 = value_15 + value_123;
    value_124 = value_123 - value_15;
    value_140 = value_60;
    value_61 = (uint64)(126539598LL * (int)value_56 + 0x8000000) >> 28;
    value_62 = value_103 + value_120;
    value_121 = value_120 - value_103;
    value_138 = value_62;
    value_137 = value_41 + value_117;
    value_118 = value_117 - value_41;
    value_155 = value_57 + value_47;
    value_142 = value_47 - value_57;
    LOW32(value_53) = value_100 + value_125;
    value_126 = value_125 - value_100;
    value_104 = value_53;
    LOW32(value_53) = value_98 + value_115;
    value_116 = value_115 - value_98;
    value_101 = value_53;
    value_99 = value_46 + value_112;
    value_113 = value_112 - value_46;
    value_154 = value_58 + value_109;
    value_110 = value_109 - value_58;
    value_63 = (uint64)(267142866LL * value_135 + 0x8000000) >> 28;
    value_64 = (uint64)(26311276LL * value_133 + 0x8000000) >> 28;
    value_146 = value_63 - value_64;
    value_136 = value_64 + value_63;
    value_65 = (uint64)(207503414LL * value_131 + 0x8000000) >> 28;
    value_66 = (uint64)(170293651LL * value_129 + 0x8000000) >> 28;
    value_144 = value_65 - value_66;
    value_134 = value_66 + value_65;
    value_67 = (uint64)(256876715LL * value_39 + 0x8000000) >> 28;
    value_68 = (uint64)(77922700LL * value_106 + 0x8000000) >> 28;
    value_132 = value_68 + value_67;
    value_107 = value_67 - value_68;
    value_69 = (uint64)(236738937LL * value_48 + 0x8000000) >> 28;
    value_70 = (uint64)(126539598LL * value_59 + 0x8000000) >> 28;
    LOW32(value_53) = value_70 + value_69;
    LOW32(value_69) = value_69 - value_70;
    value_130 = value_53;
    value_71 = (uint64)(267142866LL * value_127 + 0x8000000) >> 28;
    value_72 = (uint64)(26311276LL * value_152 + 0x8000000) >> 28;
    value_73 = value_72 + value_71;
    LOW32(value_71) = value_71 - value_72;
    value_128 = value_73;
    value_74 = (uint64)(207503414LL * value_150 + 0x8000000) >> 28;
    value_75 = (uint64)(170293651LL * value_148 + 0x8000000) >> 28;
    value_76 = value_75 + value_74;
    LOW32(value_74) = value_74 - value_75;
    value_156 = value_76;
    value_77 = (uint64)(256876715LL * (int)value_33 + 0x8000000) >> 28;
    value_78 = (uint64)(77922700LL * (int)value_40 + 0x8000000) >> 28;
    value_157 = value_78 + value_77;
    value_79 = (uint64)(236738937LL * (int)value_52 + 0x8000000) >> 28;
    value_158 = value_61 + value_79;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 480) = value_155 + value_137 + value_140 + value_138;
    *(uint32 *)(arg_2 + 4LL * arg_1) = (uint64)(189812531LL * (value_140 + value_138 - (value_155 + value_137)) + 0x8000000) >> 28;
    value_153 = value_101 + value_104;
    value_149 = value_76 + value_73;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 448) = value_101 + value_104 + value_154 + value_99;
    value_151 = value_61 + value_79 + value_78 + value_77;
    value_141 = value_151 + value_76 + value_73;
    value_80 = 2 * value_141 - (value_101 + value_104 + value_154 + value_99);
    value_159 = (uint64)(263277544LL * value_126 + 0x8000000) >> 28;
    value_160 = (uint64)(52369160LL * value_116 + 0x8000000) >> 28;
    value_161 = (uint64)(223195925LL * value_113 + 0x8000000) >> 28;
    value_162 = (uint64)(149134749LL * value_110 + 0x8000000) >> 28;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 416) = value_134 + value_136 + value_53 + value_132;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 384) = value_80;
    LOW32(value_52) = 2 * (value_162 + value_161 + value_160 + value_159) - value_80;
    value_163 = (uint64)(263277544LL * value_146 + 0x8000000) >> 28;
    value_164 = (uint64)(52369160LL * value_144 + 0x8000000) >> 28;
    value_165 = (uint64)(223195925LL * value_107 + 0x8000000) >> 28;
    value_166 = (uint64)(149134749LL * (int)value_69 + 0x8000000) >> 28;
    value_167 = value_166 + value_165 + value_164 + value_163;
    value_81 = 2 * value_167 - (value_134 + value_136 + value_53 + value_132);
    value_145 = (uint64)(263277544LL * (int)value_71 + 0x8000000) >> 28;
    value_147 = (uint64)(52369160LL * (int)value_74 + 0x8000000) >> 28;
    value_108 = (uint64)(223195925LL * ((int)value_77 - (int)value_78) + 0x8000000) >> 28;
    value_111 = (uint64)(149134749LL * ((int)value_79 - (int)value_61) + 0x8000000) >> 28;
    value_114 = value_108 + value_111 + value_147 + value_145;
    LOW32(value_71) = 2 * value_114 - value_141;
    LOW32(value_69) = 2 * value_71 - value_52;
    value_82 = (uint64)(263277544LL * value_124 + 0x8000000) >> 28;
    value_83 = (uint64)(52369160LL * value_121 + 0x8000000) >> 28;
    value_84 = (uint64)(223195925LL * value_118 + 0x8000000) >> 28;
    value_85 = (uint64)(149134749LL * value_142 + 0x8000000) >> 28;
    value_143 = value_85 + value_84;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 352) = value_83 + value_82 + value_85 + value_84;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 320) = value_52;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 288) = value_81;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 256) = value_69;
    value_86 = (uint64)(248002024LL * (value_140 - value_138) + 0x8000000) >> 28;
    value_87 = (uint64)(102725802LL * (value_137 - value_155) + 0x8000000) >> 28;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 224) = value_87 + value_86;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 256) =
        (((uint64)(189812531LL * ((int)value_86 - (int)value_87) + 0x8000000) >> 27) & 0xFFFFFFFE) - (value_87 + value_86);
    value_119 = (uint64)(248002024LL * (value_104 - value_101) + 0x8000000) >> 28;
    value_122 = (uint64)(102725802LL * (value_99 - value_154) + 0x8000000) >> 28;
    LOW32(value_53) = 2 * (value_122 + value_119) - value_69;
    value_88 = (uint64)(248002024LL * (value_136 - value_134) + 0x8000000) >> 28;
    value_89 = (uint64)(102725802LL * (value_132 - value_130) + 0x8000000) >> 28;
    LOW32(value_69) = 2 * (value_89 + value_88) - value_81;
    value_139 = (uint64)(248002024LL * (value_128 - value_156) + 0x8000000) >> 28;
    value_105 = (uint64)(102725802LL * (value_157 - value_158) + 0x8000000) >> 28;
    value_102 = 2 * (value_139 + value_105) - value_71;
    LOW32(value_79) = 2 * value_102 - value_53;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 192) = value_53;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 160) = value_69;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 128) = value_79;
    value_90 = (uint64)(248002024LL * ((int)value_82 - (int)value_83) + 0x8000000) >> 28;
    value_91 = (uint64)(102725802LL * ((int)value_84 - (int)value_85) + 0x8000000) >> 28;
    LOW32(value_85) = 2 * (value_91 + value_90) - (value_83 + value_82 + value_143);
    LOW32(value_83) = (((uint64)(189812531LL * ((int)value_83 + (int)value_82 - value_143) + 0x8000000) >> 27) & 0xFFFFFFFE) - value_85;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 96) = value_85;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 128) = value_83;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 384) =
        2 * ((((uint64)(189812531LL * ((int)value_90 - (int)value_91) + 0x8000000) >> 27) & 0x7FFFFFFE) - (value_91 + value_90)) - value_83;
    value_92 = (uint64)(102725802LL * ((int)value_161 - (int)value_162) + 0x8000000) >> 28;
    value_93 = (uint64)(248002024LL * ((int)value_159 - (int)value_160) + 0x8000000) >> 28;
    LOW32(value_53) = 2 * (value_92 + value_93) - (value_162 + value_161 + value_160 + value_159);
    LOW32(value_82) =
        (((uint64)(189812531LL * ((int)value_160 + (int)value_159 - ((int)value_162 + (int)value_161)) + 0x8000000) >> 27) & 0x7FFFFFFE) -
        value_53;
    LOW32(value_33) = 2 * value_53 - value_79;
    value_94 = (uint64)(102725802LL * ((int)value_165 - (int)value_166) + 0x8000000) >> 28;
    value_95 = (uint64)(248002024LL * ((int)value_163 - (int)value_164) + 0x8000000) >> 28;
    LOW32(value_74) = 2 * (value_94 + value_95) - value_167;
    LOW32(value_83) = 2 * value_74 - value_69;
    LOW32(value_71) =
        (((uint64)(189812531LL * (value_134 + value_136 - (value_130 + value_132)) + 0x8000000) >> 27) & 0xFFFFFFFE) - value_83;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 64) = value_33;
    *(uint32 *)(arg_3 + 4LL * arg_1 + 32) = value_83;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 64) = value_71;
    LOW32(value_69) =
        2 * ((((uint64)(189812531LL * ((int)value_164 + (int)value_163 - ((int)value_166 + (int)value_165)) + 0x8000000) >> 27) &
              0x7FFFFFFE) -
             value_74) -
        value_71;
    LOW32(value_88) =
        2 * ((((uint64)(189812531LL * ((int)value_88 - (int)value_89) + 0x8000000) >> 27) & 0x7FFFFFFE) - (value_89 + value_88)) - value_69;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 192) = value_69;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 320) = value_88;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 448) =
        4 * ((((uint64)(189812531LL * ((int)value_95 - (int)value_94) + 0x8000000) >> 27) & 0x3FFFFFFE) - (value_94 + value_95)) -
        (value_88 +
         2 * ((((uint64)(189812531LL * ((int)value_164 + (int)value_163 - ((int)value_166 + (int)value_165)) + 0x8000000) >> 27) &
               0x7FFFFFFE) -
              value_74));
    value_96 = (uint64)(102725802LL * ((int)value_108 - (int)value_111) + 0x8000000) >> 28;
    value_97 = (uint64)(248002024LL * ((int)value_145 - (int)value_147) + 0x8000000) >> 28;
    LOW32(value_83) = 2 * (value_96 + value_97) - value_114;
    LOW32(value_94) = 2 * value_83 - value_102;
    LOW32(value_89) = (((uint64)(189812531LL * (value_149 - value_151) + 0x8000000) >> 27) & 0x7FFFFFFE) - value_94;
    LOW32(value_94) = 2 * value_94 - value_33;
    LOW32(value_89) = 2 * value_89;
    *(uint32 *)(arg_3 + 4LL * arg_1) = value_94;
    LOW32(value_33) = (((uint64)(189812531LL * (value_153 - (value_154 + value_99)) + 0x8000000) >> 27) & 0xFFFFFFFE) - value_94;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 32) = value_33;
    LOW32(value_94) =
        (((uint64)(189812531LL * ((int)value_147 + (int)value_145 - ((int)value_108 + (int)value_111)) + 0x8000000) >> 27) & 0x3FFFFFFE) -
        value_83;
    LOW32(value_69) = 4 * value_94 - value_89;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 96) = value_89 - value_33;
    LOW32(value_89) = 2 * value_82 - (value_89 - value_33);
    *(uint32 *)(arg_2 + 4LL * arg_1 + 160) = value_89;
    LOW32(value_83) =
        4 * ((((uint64)(189812531LL * ((int)value_139 - (int)value_105) + 0x8000000) >> 27) & 0x3FFFFFFE) - (value_139 + value_105)) -
        value_69;
    LOW32(value_69) = value_69 - value_89;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 224) = value_69;
    LOW32(value_89) =
        2 * ((((uint64)(189812531LL * ((int)value_119 - (int)value_122) + 0x8000000) >> 27) & 0x7FFFFFFE) - (value_122 + value_119)) -
        value_69;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 288) = value_89;
    *(uint32 *)(arg_2 + 4LL * arg_1 + 352) = value_83 - value_89;
    LOW32(value_93) =
        4 * ((((uint64)(189812531LL * ((int)value_93 - (int)value_92) + 0x8000000) >> 27) & 0x3FFFFFFE) - (value_92 + value_93)) -
        (value_83 - value_89 + 2 * value_82);
    *(uint32 *)(arg_2 + 4LL * arg_1 + 416) = value_93;
    result = (uint32)(value_83 + value_93 + 4 * value_94);
    *(uint32 *)(arg_2 + 4LL * arg_1 + 480) =
        8 * ((((uint64)(189812531LL * ((int)value_97 - (int)value_96) + 0x8000000) >> 27) & 0x1FFFFFFE) - (value_96 + value_97)) - result;
    return result;
}

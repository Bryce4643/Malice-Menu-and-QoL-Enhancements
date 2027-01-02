// ============================================================================
//  Log
//  Writes the log of the mod host.
//
//  In this file:
//    Log                                          36
// ============================================================================

#include "functions.h"

// ============================================================================
//  Log
// ============================================================================

// Takes the next 32-byte record out of a ring of recorded events.
bool pop_present_hook_record(uint128 *pointer_1) {
    int value_1, value_2, value_3, value_4;
    int128 wide_1;

    value_1 = int_20c97c;
    value_2 = int_20c978;
    if (int_20c97c != int_20c978) {
        value_3 = int_20c97c - 32;
        if ((uint32)(int_20c97c - int_20c978) < 0x21)
            value_3 = int_20c978;
        int_20c978 = value_3 + 1;
        value_4 = 32 * (value_3 & 0x1F);
        wide_1 = *(uint128 *)&aOrporationWwwM[value_4];
        pointer_1[1] = *(uint128 *)&aOrporationWwwM[value_4 + 16];
        *pointer_1 = wide_1;
    }
    return value_1 != value_2;
}

// Formats one line with a time stamp and writes it to the host's log.
int64 write_log_line(uint8 *pointer_1) {
    int64 result, value_1, value_2, value_3, value_4, value_6, value_7, value_10;
    uint64 frame_count;
    char value_5, value_9, value_12;
    bool value_8;
    int value_11;
    int128 wide_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint16 *pointer_5;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 buffer_1[158];

    if (pointer_1) {
        pointer_2 = pointer_1;
        wide_1 = 0;
        snprintf_import();
        value_12 = a0123456789abcd[0];
        buffer_1[0] = 32;
        frame_count = get_frame_count();
        value_1 = 1;
        if (frame_count >= 0x10) {
            value_1 = 2;
            if (frame_count >= 0x100) {
                value_1 = 3;
                if (frame_count >= 0x1000) {
                    value_1 = 4;
                    if (frame_count >= 0x10000) {
                        value_1 = 5;
                        if (frame_count >= 0x100000) {
                            value_1 = 6;
                            if (frame_count >= 0x1000000) {
                                value_1 = 7;
                                if (frame_count >= 0x10000000) {
                                    value_1 = 8;
                                    if (HIGH32(frame_count)) {
                                        value_1 = 9;
                                        if (frame_count >> 36) {
                                            value_1 = 10;
                                            if (frame_count >> 40) {
                                                value_1 = 11;
                                                if (frame_count >> 44) {
                                                    value_1 = 12;
                                                    if (HIGH16(frame_count)) {
                                                        value_1 = 13;
                                                        if (frame_count >> 52) {
                                                            value_1 = 14;
                                                            if (HIGH8(frame_count))
                                                                value_1 = (JOIN128(16, frame_count >> 60) - 1) >> 64;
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
        pointer_3 = &buffer_1[(uint32)(value_1 - 1) + 1];
        value_2 = 4 * value_1 - 4;
        pointer_4 = buffer_1;
        do {
            *++pointer_4 = a0123456789abcd[(frame_count >> (value_2 & 0xFC)) & 0xF];
            value_2 -= 4;
        } while (pointer_4 != pointer_3);
        pointer_5 = pointer_3 + 2;
        pointer_4[1] = 32;
        if (LOW32(long_203d40[0])) {
            value_3 = long_203d68;
            if (value_3 == get_thread_block_pointer()) {
                if (LOW8(long_203d40[0])) {
                    value_4 = 24LL * ((uint32)LOW8(long_203d40[0]) - 1);
                    value_5 = long_203d40[value_4 + 44];
                    if (value_5) {
                        text_1 = (char *)&long_203d40[value_4 + 44] + 1;
                        do {
                            *(uint8 *)pointer_5 = value_5;
                            pointer_5 = (uint16 *)((char *)pointer_5 + 1);
                            value_5 = *text_1++;
                        } while (value_5);
                    }
                }
            }
        }
        *pointer_5 = 2;
        text_2 = (char *)0x30D3ALL + 6;
        do {
            if (!atomic_exchange(&log_int_21d200, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&log_int_21d200, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&log_int_21d200, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&log_int_21d200, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&log_int_21d200, 1))
                break;
            mm_pause();
            LOW32(text_2) = (uint32)text_2 - 5;
        } while ((uint32)text_2);
        value_6 = 0;
        result = 1;
        do {
            text_3 = &value_12;
            value_9 = 1;
            do {
                value_10 = value_6 + 1;
                *((uint8 *)&data_1fbd40 + (value_6 & 0x7FFF)) = value_9;
                value_9 = *text_3++;
                ++value_6;
            } while (value_9);
            while (1) {
                value_11 = (uint8)*pointer_2;
                if (!*pointer_2 || value_11 == 10)
                    break;
                if ((uint8)value_11 < 0x21u)
                    LOW8(value_11) = 32;
                *((uint8 *)&data_1fbd40 + (value_10 & 0x7FFF)) = value_11;
                ++pointer_2;
                ++value_10;
            }
            value_6 = value_10 + 1;
            *((uint8 *)&data_1fbd40 + (value_10 & 0x7FFF)) = 10;
            value_7 = *pointer_2 == 10;
            value_8 = pointer_2[value_7] == 0;
            pointer_2 += value_7;
        } while (!value_8);
        data_98 = value_10 + 1;
        log_int_21d200 = 0;
    }
    return result;
}

// Writes a detailed line about a spawn, whether the model was valid and loaded. Careful: this C does not know
// where the original gets edx from; the ELF uses the exact code.
int64 log_spawn_result(int64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4, uint32 arg_5, int frame_count) {
    int frame_count_2, value_7, value_9, value_13, value_14, value_27, value_30, value_31, value_32, value_34, value_35, value_40, value_42,
        value_44;
    int value_45, value_48, value_53, value_54, value_56, value_57, value_62, value_63, value_67, value_69, value_71, value_72, value_73,
        value_74;
    int value_82, value_86, value_88, value_90, value_91, value_94, value_98, value_102, value_104, value_106, value_107, value_110,
        value_114;
    int value_118, value_120, value_122, value_123, value_126, value_130, value_133, value_135, value_136, value_138, value_139, value_140;
    uint32 value_1, value_2, value_3, pending_ped_counts, value_146;
    uint64 value_4, value_12, value_15, value_16, value_18, value_19, value_20, value_21, value_22, value_23, value_25, value_37, value_38,
        value_47;
    uint64 value_49, value_58, value_65, value_79, value_80, value_85, value_93, value_95, value_100, value_109, value_111, value_116,
        pending_ped_counts_2, value_125;
    uint64 value_127, value_142, value_143, value_145;
    int64 value_5, value_8, value_10, value_11, value_26, value_28, value_29, value_33, object_creation, value_36, value_39, value_41,
        value_43, value_46;
    int64 value_50, value_51, value_52, value_55, value_59, value_60, value_61, value_64, value_66, value_68, value_70, value_78, value_81,
        value_83;
    int64 value_84, value_87, value_89, value_92, value_96, value_97, value_99, value_101, value_103, value_105, value_108, value_112,
        value_113, value_115;
    int64 value_117, value_119, value_121, value_124, value_128, value_129, value_131, value_132, value_134, value_137, value_141,
        value_144;
    bool value_6, value_24;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17;
    char value_17, value_75, value_76, value_77;
    int128 wide_1;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    Vec128 *pointer_1;
    char *text_9;
    uint8 *pointer_2;
    char *text_10;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_11;
    char *text_12;
    int128 *run_prepared_native_handler_2;
    char *text_13;
    char *text_14;
    int128 *run_prepared_native_handler_3;
    char *text_15;
    char *text_16;
    int128 *run_prepared_native_handler_4;
    char *text_17;
    char *text_18;
    uint8 *pointer_5;
    char *text_19;
    char *text_20;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    char *text_21;
    uint8 buffer_1[7];
    uint128 buffer_2[12];
    uint8 buffer_3[15];
    uint8 buffer_4[64];

    if (arg_4)
        memcpy_import();
    if ((uint8)arg_5)
        record_spawn_request(arg_1, arg_2, (int128 *)arg_3);
    value_145 = arg_2;
    text_1 = (char *)*(&log_pointer_1be0e0 + (uint32)arg_1);
    frame_count_2 = get_frame_count();
    get_spawn_diagnostics(&wide_1);
    copy_memory(buffer_1, "spawn: ", sizeof(buffer_1));
    text_2 = (char *)buffer_2;
    if (!(uint8)arg_5) {
        value_17 = *text_1;
        if (*text_1) {
            text_5 = text_1 + 1;
            do {
                *text_2++ = value_17;
                value_17 = *text_5++;
            } while (value_17);
        }
        *(uint16 *)text_2 = 12320;
        text_2[2] = 120;
        text_6 = text_2 + 3;
        value_18 = 0;
        value_19 = value_145;
        value_20 = value_145;
        do {
            buffer_4[value_18++] = a0123456789abcd[value_19 & 0xF];
            value_20 >>= 4;
            value_6 = value_19 <= 0xF;
            value_19 = value_20;
        } while (!value_6);
        if (value_18 < 0x20 || (value_21 = value_18 - 1, (value_18 - 1) >> 32) ||
            text_6 < &buffer_4[value_18] && buffer_4 < &text_2[value_18 + 3]) {
            value_22 = value_18;
            text_7 = text_2 + 3;
        } else {
            value_22 = value_18 & 0xF;
            text_7 = &text_6[value_18 & 0x7FFFFFFFFFFFFFF0LL];
            value_52 = 0;
            do {
                vector_5 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_21 + 1));
                *(Vec128 *)&text_6[value_52] = mm_packus_epi16(
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_5, (Vec128)0LL), 78), 27), 27),
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_5, (Vec128)0LL), 78), 27), 27));
                value_52 += 16;
                value_21 -= 16LL;
            } while ((value_18 & 0xFFFFFFFFFFFFFFF0LL) != value_52);
            if (value_18 == (value_18 & 0x7FFFFFFFFFFFFFF0LL)) {
            LABEL_35:
                pointer_1 = (Vec128 *)&text_2[value_18 + 36];
                *text_7 = 58;
                *(Vec128 *)&text_2[value_18 + 4] = mm_load_si128((const Vec128 *)&log_block_16b250);
                value_26 = 1;
                value_27 = 0;
                value_28 = 0;
                do {
                    value_29 = value_28;
                    value_30 = value_26;
                    ++value_28;
                    buffer_4[value_29] = a0123456789abcd[value_25 % 0xA];
                    ++value_26;
                    ++value_27;
                    value_6 = value_25 <= 9;
                    value_25 /= 0xAu;
                } while (!value_6);
                text_9 = &text_2[value_18 + 20];
                value_31 = 1;
                if (value_30 <= 0)
                    value_31 = value_30;
                value_32 = 1;
                value_33 = (uint32)(value_30 - value_31);
                if ((uint32)value_33 < 0x1F)
                    goto LABEL_43;
                if (value_30 <= 0)
                    value_32 = value_30;
                if ((int)value_29 + value_32 - value_30 <= (uint32)value_29) {
                    value_146 = arg_5;
                    value_53 = 1;
                    if (value_30 <= 0)
                        value_53 = value_30;
                    value_54 = 1;
                    if (value_27 <= 0)
                        value_54 = value_27;
                    if (text_9 >= &buffer_4[(uint32)value_29 + 1] || &buffer_4[(uint32)value_29 - (uint64)(uint32)(value_30 - value_53)] >=
                                                                         &text_2[(uint32)(value_27 - value_54) + 21 + value_18]) {
                        value_55 = value_33 + 1;
                        value_34 = value_30 - (value_55 & 0xFFFFFFE0);
                        value_56 = 1;
                        if (value_27 <= 0)
                            value_56 = value_27;
                        text_9 = &text_2[(((uint32)(value_27 - value_56) + 1LL) & 0xFFFFFFFFFFFFFFE0LL) + 20 + value_18];
                        value_57 = 1;
                        if (value_30 <= 0)
                            value_57 = value_30;
                        value_58 = ((uint32)(value_30 - value_57) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                        value_59 = -1;
                        do {
                            value_60 = (uint32)(value_28 + value_59);
                            vector_6 = mm_loadu_si128((const Vec128 *)&buffer_3[value_60]);
                            vector_7 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + value_60 + 1));
                            pointer_1[-1] = mm_packus_epi16(
                                mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_7, (Vec128)0LL), 78), 27),
                                                   27),
                                mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_7, (Vec128)0LL), 78), 27),
                                                   27));
                            *pointer_1 = mm_packus_epi16(
                                mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_6, (Vec128)0LL), 78), 27),
                                                   27),
                                mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_6, (Vec128)0LL), 78), 27),
                                                   27));
                            pointer_1 += 2;
                            value_61 = value_58 + value_59 - 32;
                            value_59 -= 32;
                        } while (value_61 != -1);
                        value_62 = 1;
                        if (value_27 <= 0)
                            value_62 = value_27;
                        arg_5 = value_146;
                        object_creation = value_145;
                        if (value_55 == (value_55 & 0xFFFFFFFFFFFFFFE0LL)) {
                            value_37 = (uint64)&text_2[(((uint32)(value_27 - value_62) + 1LL) & 0xFFFFFFFFFFFFFFE0LL) + 19 + value_18];
                            goto LABEL_48;
                        }
                    LABEL_45:
                        value_35 = value_34 + 1;
                        pointer_2 = &buffer_4[value_34 - 1];
                        value_36 = 0;
                        text_10 = text_9;
                        do {
                            *text_10++ = pointer_2[value_36];
                            --value_35;
                            --value_36;
                        } while (value_35 > 1);
                        value_37 = (uint64)&text_9[~value_36];
                        text_9 = text_10;
                    LABEL_48:
                        *text_9 = 44;
                        AT(uint32, value_37, 2) = 1635021600;
                        AT(uint16, value_37, 6) = 25972;
                        AT(uint8, value_37, 8) = 32;
                        value_39 = 0;
                        do {
                            buffer_4[value_39++] = a0123456789abcd[value_38 % 0xA];
                            value_6 = value_38 <= 9;
                            value_38 /= 0xAu;
                        } while (!value_6);
                        value_40 = 1;
                        if ((int)value_39 <= 0)
                            value_40 = value_39;
                        pointer_3 = (uint8 *)(value_37 + 9);
                        value_41 = (uint32)(value_39 - value_40);
                        if ((uint32)value_41 >= 0x1F) {
                            value_42 = 1;
                            if ((int)value_39 <= 0)
                                value_42 = value_39;
                            if (value_42 - 1 <= (uint32)(value_39 - 1)) {
                                value_43 = value_39 - 1;
                                value_44 = 1;
                                if ((int)value_39 <= 0)
                                    value_44 = value_39;
                                value_45 = 1;
                                if (pointer_3 >= &buffer_4[(uint32)value_43 + 1] ||
                                    (uint64)&buffer_4[(uint32)value_43 - (uint64)(uint32)(value_39 - value_44)] >=
                                        value_37 + (uint32)(value_39 - value_44) + 10) {
                                    value_46 = value_41 + 1;
                                    value_47 = value_46 & 0xFFFFFFFFFFFFFFE0LL;
                                    if ((int)value_39 <= 0)
                                        value_45 = value_39;
                                    value_48 = value_39 - ((value_39 - value_45 + 1) & 0xFFFFFFE0);
                                    pointer_4 = &pointer_3[value_47];
                                    value_49 = ((uint32)(value_39 - value_45) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                                    value_50 = 0;
                                    do {
                                        vector_3 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_43]);
                                        vector_4 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_43 + 1));
                                        *(Vec128 *)(value_37 + value_50 + 9) = mm_packus_epi16(
                                            mm_shufflehi_epi16(
                                                mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_4, (Vec128)0LL), 78), 27), 27),
                                            mm_shufflehi_epi16(
                                                mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_4, (Vec128)0LL), 78), 27), 27));
                                        *(Vec128 *)(value_37 + value_50 + 25) = mm_packus_epi16(
                                            mm_shufflehi_epi16(
                                                mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_3, (Vec128)0LL), 78), 27), 27),
                                            mm_shufflehi_epi16(
                                                mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_3, (Vec128)0LL), 78), 27), 27));
                                        value_50 += 32;
                                        value_43 -= 32;
                                    } while (value_49 != value_50);
                                    if (value_46 == value_47) {
                                        value_51 = (int64)&pointer_3[value_47 - 1];
                                        object_creation = value_145;
                                        goto LABEL_92;
                                    }
                                    LOW32(value_39) = value_48;
                                    pointer_3 += value_47;
                                }
                                object_creation = value_145;
                            }
                        }
                        value_63 = value_39 + 1;
                        value_64 = 0;
                        pointer_4 = pointer_3;
                        do {
                            *pointer_4++ = buffer_4[(uint32)(value_39 - 1) + value_64];
                            --value_63;
                            --value_64;
                        } while (value_63 > 1);
                        value_51 = (int64)&pointer_3[~value_64];
                    LABEL_92:
                        *pointer_4 = 44;
                        AT(uint64, value_51, 2) = 0x2073656D61726620LL;
                        value_66 = 0;
                        do {
                            buffer_4[value_66++] = a0123456789abcd[value_65 % 0xA];
                            value_6 = value_65 <= 9;
                            value_65 /= 0xAu;
                        } while (!value_6);
                        value_67 = 1;
                        if ((int)value_66 <= 0)
                            value_67 = value_66;
                        text_11 = (char *)(value_51 + 10);
                        value_68 = (uint32)(value_66 - value_67);
                        if ((uint32)value_68 < 0x1F)
                            goto LABEL_104;
                        value_69 = 1;
                        if ((int)value_66 <= 0)
                            value_69 = value_66;
                        if (value_69 - 1 > (uint32)(value_66 - 1))
                            goto LABEL_104;
                        value_70 = value_66 - 1;
                        value_71 = 1;
                        if ((int)value_66 <= 0)
                            value_71 = value_66;
                        value_72 = 1;
                        if (text_11 >= &buffer_4[(uint32)value_70 + 1] ||
                            (uint64)&buffer_4[(uint32)value_70 - (uint64)(uint32)(value_66 - value_71)] >=
                                value_51 + (uint64)(uint32)(value_66 - value_71) + 11) {
                            value_78 = value_68 + 1;
                            value_79 = value_78 & 0xFFFFFFFFFFFFFFE0LL;
                            if ((int)value_66 <= 0)
                                value_72 = value_66;
                            value_73 = value_66 - ((value_66 - value_72 + 1) & 0xFFFFFFE0);
                            text_11 += value_79;
                            value_80 = ((uint32)(value_66 - value_72) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                            value_81 = 0;
                            do {
                                vector_8 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_70]);
                                vector_9 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_70 + 1));
                                *(Vec128 *)(value_51 + value_81 + 10) = mm_packus_epi16(
                                    mm_shufflehi_epi16(
                                        mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_9, (Vec128)0LL), 78), 27), 27),
                                    mm_shufflehi_epi16(
                                        mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_9, (Vec128)0LL), 78), 27), 27));
                                *(Vec128 *)(value_51 + value_81 + 26) = mm_packus_epi16(
                                    mm_shufflehi_epi16(
                                        mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_8, (Vec128)0LL), 78), 27), 27),
                                    mm_shufflehi_epi16(
                                        mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_8, (Vec128)0LL), 78), 27), 27));
                                value_81 += 32;
                                value_70 -= 32;
                            } while (value_80 != value_81);
                            if (value_78 == value_79)
                                goto LABEL_107;
                        } else {
                        LABEL_104:
                            value_73 = value_66;
                        }
                        value_74 = value_73 + 1;
                        text_12 = &buffer_4[value_73 - 1];
                        do {
                            *text_11++ = *text_12;
                            --value_74;
                            --text_12;
                        } while (value_74 > 1);
                    LABEL_107:
                        begin_native_call_context(0x8E930071290C4928LL);
                        add_native_call_argument(object_creation);
                        run_prepared_native_handler_2 = run_prepared_native_handler();
                        if (run_prepared_native_handler_2) {
                            value_24 = (uint32) * (uint64 *)run_prepared_native_handler_2 == 0;
                            text_13 = aIsInTheGame;
                            if (value_24)
                                text_13 = aIsNotInTheGame;
                        } else {
                            text_13 = aIsNotInTheGame;
                        }
                        value_75 = *text_13;
                        if (*text_13) {
                            text_14 = text_13 + 1;
                            do {
                                *text_11++ = value_75;
                                value_75 = *text_14++;
                            } while (value_75);
                        }
                        begin_native_call_context(0xF848F103C6D37271LL);
                        add_native_call_argument(object_creation);
                        run_prepared_native_handler_3 = run_prepared_native_handler();
                        if (run_prepared_native_handler_3) {
                            value_24 = (uint32) * (uint64 *)run_prepared_native_handler_3 == 0;
                            text_15 = aValid;
                            if (value_24)
                                text_15 = aNotValid;
                        } else {
                            text_15 = aNotValid;
                        }
                        value_76 = *text_15;
                        if (*text_15) {
                            text_16 = text_15 + 1;
                            do {
                                *text_11++ = value_76;
                                value_76 = *text_16++;
                            } while (value_76);
                        }
                        begin_native_call_context(0x622A2E49ED7C4747LL);
                        add_native_call_argument(object_creation);
                        run_prepared_native_handler_4 = run_prepared_native_handler();
                        if (run_prepared_native_handler_4) {
                            value_24 = (uint32) * (uint64 *)run_prepared_native_handler_4 == 0;
                            text_17 = aLoaded;
                            if (value_24)
                                text_17 = aNotLoaded;
                        } else {
                            text_17 = aNotLoaded;
                        }
                        value_77 = *text_17;
                        if (*text_17) {
                            text_18 = text_17 + 1;
                            do {
                                *text_11++ = value_77;
                                value_77 = *text_18++;
                            } while (value_77);
                        }
                        goto LABEL_225;
                    }
                    value_34 = value_30;
                    arg_5 = value_146;
                } else {
                LABEL_43:
                    value_34 = value_30;
                }
                object_creation = value_145;
                goto LABEL_45;
            }
        }
        value_23 = value_22 - 1;
        text_8 = text_7;
        do {
            text_7 = text_8 + 1;
            *text_8 = buffer_4[(uint32)value_23--];
            value_24 = &text_2[value_18 + 2] == text_8++;
        } while (!value_24);
        goto LABEL_35;
    }
    value_1 = frame_count_2 - frame_count;
    value_2 = value_1 + log_int_226038;
    log_int_226038 += value_1;
    if (log_int_22603c < value_1)
        log_int_22603c = value_1;
    value_3 = log_int_226034 + 1;
    log_int_226034 = value_3;
    if (value_3 >= 0x19) {
        value_146 = arg_5;
        value_4 = value_3;
        value_5 = 0;
        do {
            buffer_4[value_5++] = a0123456789abcd[value_4 % 0xA];
            value_6 = value_4 <= 9;
            value_4 /= 0xAu;
        } while (!value_6);
        value_7 = 1;
        if ((int)value_5 <= 0)
            value_7 = value_5;
        value_8 = (uint32)(value_5 - value_7);
        if ((uint32)value_8 >= 0x1F) {
            value_9 = 1;
            if ((int)value_5 <= 0)
                value_9 = value_5;
            if (value_9 - 1 <= (uint32)(value_5 - 1)) {
                value_10 = value_8 + 1;
                value_11 = value_5 - 1;
                value_12 = value_10 & 0xFFFFFFFFFFFFFFE0LL;
                value_13 = 1;
                if ((int)value_5 <= 0)
                    value_13 = value_5;
                value_14 = value_5 - ((value_5 - value_13 + 1) & 0xFFFFFFE0);
                text_3 = (char *)buffer_2 + value_12;
                value_15 = ((uint32)(value_5 - value_13) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                value_16 = 0;
                do {
                    vector_1 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_11]);
                    vector_2 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_11 + 1));
                    buffer_2[value_16 / 0x10] = AS(
                        uint128,
                        mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_2, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_2, (Vec128)0LL), 78), 27), 27)));
                    buffer_2[value_16 / 0x10 + 1] = AS(
                        uint128,
                        mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_1, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_1, (Vec128)0LL), 78), 27), 27)));
                    value_16 += 32LL;
                    value_11 -= 32;
                } while (value_15 != value_16);
                if (value_10 == value_12) {
                    text_4 = (char *)buffer_2 + value_12 - 1;
                    goto LABEL_142;
                }
                LOW32(value_5) = value_14;
                text_2 = (char *)buffer_2 + value_12;
            }
        }
        value_82 = value_5 + 1;
        pointer_5 = &buffer_4[(uint32)(value_5 - 1)];
        value_83 = 0;
        text_3 = text_2;
        do {
            *text_3++ = pointer_5[value_83];
            --value_82;
            --value_83;
        } while (value_82 > 1);
        text_4 = &text_2[~value_83];
    LABEL_142:
        *text_3 = 32;
        AT(Vec128, text_4, 2) = mm_load_si128((const Vec128 *)&log_block_16b160);
        AT(uint64, text_4, 18) = 0x2065676172657661LL;
        value_84 = 0;
        value_85 = value_2 / value_3;
        do {
            buffer_4[value_84++] = a0123456789abcd[value_85 % 0xA];
            value_6 = value_85 <= 9;
            value_85 /= 0xAu;
        } while (!value_6);
        value_86 = 1;
        if ((int)value_84 <= 0)
            value_86 = value_84;
        text_19 = text_4 + 26;
        value_87 = (uint32)(value_84 - value_86);
        if ((uint32)value_87 >= 0x1F) {
            value_88 = 1;
            if ((int)value_84 <= 0)
                value_88 = value_84;
            if (value_88 - 1 <= (uint32)(value_84 - 1)) {
                value_89 = value_84 - 1;
                value_90 = 1;
                if ((int)value_84 <= 0)
                    value_90 = value_84;
                value_91 = 1;
                if (text_19 >= &buffer_4[(uint32)value_89 + 1] ||
                    &buffer_4[(uint32)value_89 - (uint64)(uint32)(value_84 - value_90)] >= &text_4[(uint32)(value_84 - value_90) + 27]) {
                    value_92 = value_87 + 1;
                    value_93 = value_92 & 0xFFFFFFFFFFFFFFE0LL;
                    if ((int)value_84 <= 0)
                        value_91 = value_84;
                    value_94 = value_84 - ((value_84 - value_91 + 1) & 0xFFFFFFE0);
                    text_20 = &text_19[value_93];
                    value_95 = ((uint32)(value_84 - value_91) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                    value_96 = 0;
                    do {
                        vector_10 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_89]);
                        vector_11 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_89 + 1));
                        *(Vec128 *)&text_4[value_96 + 26] = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_11, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_11, (Vec128)0LL), 78), 27), 27));
                        *(Vec128 *)&text_4[value_96 + 42] = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_10, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_10, (Vec128)0LL), 78), 27), 27));
                        value_96 += 32;
                        value_89 -= 32;
                    } while (value_95 != value_96);
                    if (value_92 == value_93) {
                        value_97 = (int64)&text_19[value_93 - 1];
                        goto LABEL_164;
                    }
                    LOW32(value_84) = value_94;
                    text_19 += value_93;
                }
            }
        }
        value_98 = value_84 + 1;
        value_99 = 0;
        text_20 = text_19;
        do {
            *text_20++ = buffer_4[(uint32)(value_84 - 1) + value_99];
            --value_98;
            --value_99;
        } while (value_98 > 1);
        value_97 = (int64)&text_19[~value_99];
    LABEL_164:
        *text_20 = 44;
        copy_memory((void *)(value_97 + 2), " the slowest ", 13);
        value_100 = (uint32)log_int_22603c;
        value_101 = 0;
        do {
            buffer_4[value_101++] = a0123456789abcd[value_100 % 0xA];
            value_6 = value_100 <= 9;
            value_100 /= 0xAu;
        } while (!value_6);
        value_102 = 1;
        if ((int)value_101 <= 0)
            value_102 = value_101;
        pointer_6 = (uint8 *)(value_97 + 15);
        value_103 = (uint32)(value_101 - value_102);
        if ((uint32)value_103 >= 0x1F) {
            value_104 = 1;
            if ((int)value_101 <= 0)
                value_104 = value_101;
            if (value_104 - 1 <= (uint32)(value_101 - 1)) {
                value_105 = value_101 - 1;
                value_106 = 1;
                if ((int)value_101 <= 0)
                    value_106 = value_101;
                value_107 = 1;
                if (pointer_6 >= &buffer_4[(uint32)value_105 + 1] ||
                    (uint64)&buffer_4[(uint32)value_105 - (uint64)(uint32)(value_101 - value_106)] >=
                        value_97 + (uint64)(uint32)(value_101 - value_106) + 16) {
                    value_108 = value_103 + 1;
                    value_109 = value_108 & 0xFFFFFFFFFFFFFFE0LL;
                    if ((int)value_101 <= 0)
                        value_107 = value_101;
                    value_110 = value_101 - ((value_101 - value_107 + 1) & 0xFFFFFFE0);
                    pointer_7 = &pointer_6[value_109];
                    value_111 = ((uint32)(value_101 - value_107) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                    value_112 = 0;
                    do {
                        vector_12 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_105]);
                        vector_13 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_105 + 1));
                        *(Vec128 *)(value_97 + value_112 + 15) = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_13, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_13, (Vec128)0LL), 78), 27), 27));
                        *(Vec128 *)(value_97 + value_112 + 31) = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_12, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_12, (Vec128)0LL), 78), 27), 27));
                        value_112 += 32;
                        value_105 -= 32;
                    } while (value_111 != value_112);
                    if (value_108 == value_109) {
                        value_113 = (int64)&pointer_6[value_109 - 1];
                        goto LABEL_186;
                    }
                    LOW32(value_101) = value_110;
                    pointer_6 += value_109;
                }
            }
        }
        value_114 = value_101 + 1;
        value_115 = 0;
        pointer_7 = pointer_6;
        do {
            *pointer_7++ = buffer_4[(uint32)(value_101 - 1) + value_115];
            --value_114;
            --value_115;
        } while (value_114 > 1);
        value_113 = (int64)&pointer_6[~value_115];
    LABEL_186:
        pending_ped_counts = get_pending_ped_counts();
        *pointer_7 = 59;
        copy_memory((void *)(value_113 + 2), " made ahead ", 12);
        pending_ped_counts_2 = pending_ped_counts;
        value_117 = 0;
        do {
            buffer_4[value_117++] = a0123456789abcd[pending_ped_counts_2 % 0xA];
            value_6 = pending_ped_counts_2 <= 9;
            pending_ped_counts_2 /= 0xAu;
        } while (!value_6);
        value_118 = 1;
        if ((int)value_117 <= 0)
            value_118 = value_117;
        pointer_8 = (uint8 *)(value_113 + 14);
        value_119 = (uint32)(value_117 - value_118);
        if ((uint32)value_119 >= 0x1F) {
            value_120 = 1;
            if ((int)value_117 <= 0)
                value_120 = value_117;
            if (value_120 - 1 <= (uint32)(value_117 - 1)) {
                value_121 = value_117 - 1;
                value_122 = 1;
                if ((int)value_117 <= 0)
                    value_122 = value_117;
                value_123 = 1;
                if (pointer_8 >= &buffer_4[(uint32)value_121 + 1] ||
                    (uint64)&buffer_4[(uint32)value_121 - (uint64)(uint32)(value_117 - value_122)] >=
                        value_113 + (uint64)(uint32)(value_117 - value_122) + 15) {
                    value_124 = value_119 + 1;
                    value_125 = value_124 & 0xFFFFFFFFFFFFFFE0LL;
                    if ((int)value_117 <= 0)
                        value_123 = value_117;
                    value_126 = value_117 - ((value_117 - value_123 + 1) & 0xFFFFFFE0);
                    pointer_9 = &pointer_8[value_125];
                    value_127 = ((uint32)(value_117 - value_123) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                    value_128 = 0;
                    do {
                        vector_14 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_121]);
                        vector_15 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_121 + 1));
                        *(Vec128 *)(value_113 + value_128 + 14) = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_15, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_15, (Vec128)0LL), 78), 27), 27));
                        *(Vec128 *)(value_113 + value_128 + 30) = mm_packus_epi16(
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_14, (Vec128)0LL), 78), 27), 27),
                            mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_14, (Vec128)0LL), 78), 27), 27));
                        value_128 += 32;
                        value_121 -= 32;
                    } while (value_127 != value_128);
                    if (value_124 == value_125) {
                        value_129 = (int64)&pointer_8[value_125 - 1];
                        goto LABEL_208;
                    }
                    LOW32(value_117) = value_126;
                    pointer_8 += value_125;
                }
            }
        }
        value_130 = value_117 + 1;
        pointer_10 = &buffer_4[(uint32)(value_117 - 1)];
        value_131 = 0;
        pointer_9 = pointer_8;
        do {
            *pointer_9++ = pointer_10[value_131];
            --value_130;
            --value_131;
        } while (value_130 > 1);
        value_129 = (int64)&pointer_8[~value_131];
    LABEL_208:
        *pointer_9 = 44;
        AT(uint64, value_129, 2) = 0x646574656C656420LL;
        AT(uint8, value_129, 10) = 32;
        value_116 = (uint32)value_116;
        value_132 = 0;
        do {
            buffer_4[value_132++] = a0123456789abcd[value_116 % 0xA];
            value_6 = value_116 <= 9;
            value_116 /= 0xAu;
        } while (!value_6);
        value_133 = 1;
        if ((int)value_132 <= 0)
            value_133 = value_132;
        text_11 = (char *)(value_129 + 11);
        value_134 = (uint32)(value_132 - value_133);
        if ((uint32)value_134 >= 0x1F) {
            value_136 = 1;
            if ((int)value_132 <= 0)
                value_136 = value_132;
            arg_5 = value_146;
            if (value_136 - 1 > (uint32)(value_132 - 1))
                goto LABEL_221;
            value_137 = value_132 - 1;
            value_138 = 1;
            if ((int)value_132 <= 0)
                value_138 = value_132;
            value_139 = 1;
            if (text_11 >= &buffer_4[(uint32)value_137 + 1] ||
                (uint64)&buffer_4[(uint32)value_137 - (uint64)(uint32)(value_132 - value_138)] >=
                    value_129 + (uint64)(uint32)(value_132 - value_138) + 12) {
                value_141 = value_134 + 1;
                value_142 = value_141 & 0xFFFFFFFFFFFFFFE0LL;
                if ((int)value_132 <= 0)
                    value_139 = value_132;
                value_135 = value_132 - ((value_132 - value_139 + 1) & 0xFFFFFFE0);
                text_11 += value_142;
                value_143 = ((uint32)(value_132 - value_139) + 1LL) & 0xFFFFFFFFFFFFFFE0LL;
                value_144 = 0;
                do {
                    vector_16 = mm_loadu_si128((const Vec128 *)&buffer_3[(uint32)value_137]);
                    vector_17 = mm_loadu_si128((const Vec128 *)((char *)&value_145 + (uint32)value_137 + 1));
                    *(Vec128 *)(value_129 + value_144 + 11) = mm_packus_epi16(
                        mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_17, (Vec128)0LL), 78), 27), 27),
                        mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_17, (Vec128)0LL), 78), 27), 27));
                    *(Vec128 *)(value_129 + value_144 + 27) = mm_packus_epi16(
                        mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_16, (Vec128)0LL), 78), 27), 27),
                        mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_16, (Vec128)0LL), 78), 27), 27));
                    value_144 += 32;
                    value_137 -= 32;
                } while (value_143 != value_144);
                if (value_141 == value_142)
                    goto LABEL_224;
            } else {
            LABEL_221:
                value_135 = value_132;
            }
        } else {
            value_135 = value_132;
            arg_5 = value_146;
        }
        value_140 = value_135 + 1;
        text_21 = &buffer_4[value_135 - 1];
        do {
            *text_11++ = *text_21;
            --value_140;
            --text_21;
        } while (value_140 > 1);
    LABEL_224:
        log_int_22603c = 0;
        log_int_226038 = 0;
        log_int_226034 = 0;
    LABEL_225:
        *text_11 = 0;
        write_log_line(buffer_1);
    }
    return arg_5;
}

// Copies the timing counters into the caller's record and resets them.
int64 get_frame_timing_report(int64 arg_1) {
    uint64 value_1;

    value_1 = __rdtsc();
    if (value_1 - long_2260b8 > *((uint64 *)&block_226060 + 1)) {
        *((uint64 *)&block_226060 + 1) = value_1 - long_2260b8;
        block_226070 = (uint64)long_2260c0;
    }
    AT(uint128, arg_1, 48) = block_226070;
    AT(uint128, arg_1, 32) = block_226060;
    AT(uint128, arg_1, 16) = block_226050;
    *(uint128 *)arg_1 = block_226040;
    AT(uint64, arg_1, 8) = value_1 - log_long_2260b0;
    AT(uint128, arg_1, 64) = block_226860;
    *(uint64 *)&block_226860 = 0;
    DWORD2(block_226860) = 0;
    AT(uint128, arg_1, 80) = block_226870;
    *(uint64 *)&block_226870 = 0;
    DWORD2(block_226870) = 0;
    AT(uint128, arg_1, 96) = block_226880;
    *(uint64 *)&block_226880 = 0;
    DWORD2(block_226880) = 0;
    long_2260b8 = value_1;
    log_long_2260b0 = value_1;
    long_2260c0 = 0;
    block_226040 = 0;
    block_226050 = 0;
    block_226060 = 0;
    block_226070 = 0;
    log_block_226080 = 0;
    log_block_226090 = 0;
    log_block_2260a0 = 0;
    if (AT(uint32, arg_1, 16)) {
        block_2260d0 = 0;
        log_long_2260e0 = 0;
        log_block_2260e8 = 0;
        log_long_2260f8 = 0;
        log_block_226100 = 0;
        log_long_226110 = 0;
        log_block_226118 = 0;
        log_long_226128 = 0;
        log_block_226130 = 0;
        log_long_226140 = 0;
        log_block_226148 = 0;
        log_long_226158 = 0;
        log_block_226160 = 0;
        log_long_226170 = 0;
        log_block_226178 = 0;
        log_long_226188 = 0;
        log_block_226190 = 0;
        log_long_2261a0 = 0;
        log_block_2261a8 = 0;
        log_long_2261b8 = 0;
        log_block_2261c0 = 0;
        log_long_2261d0 = 0;
        log_block_2261d8 = 0;
        log_long_2261e8 = 0;
        log_block_2261f0 = 0;
        log_long_226200 = 0;
        log_block_226208 = 0;
        log_long_226218 = 0;
        log_block_226220 = 0;
        log_long_226230 = 0;
        log_block_226238 = 0;
        log_long_226248 = 0;
        log_block_226250 = 0;
        log_long_226260 = 0;
        log_block_226268 = 0;
        log_long_226278 = 0;
        log_block_226280 = 0;
        log_long_226290 = 0;
        log_block_226298 = 0;
        log_long_2262a8 = 0;
        log_block_2262b0 = 0;
        log_long_2262c0 = 0;
        log_block_2262c8 = 0;
        log_long_2262d8 = 0;
        log_block_2262e0 = 0;
        log_long_2262f0 = 0;
        log_block_2262f8 = 0;
        log_long_226308 = 0;
        log_block_226310 = 0;
        log_long_226320 = 0;
        log_block_226328 = 0;
        log_long_226338 = 0;
        log_block_226340 = 0;
        log_long_226350 = 0;
        log_block_226358 = 0;
        log_long_226368 = 0;
        log_block_226370 = 0;
        log_long_226380 = 0;
        log_block_226388 = 0;
        log_long_226398 = 0;
        log_block_2263a0 = 0;
        log_long_2263b0 = 0;
        log_block_2263b8 = 0;
        log_long_2263c8 = 0;
        log_block_2263d0 = 0;
        log_long_2263e0 = 0;
        log_block_2263e8 = 0;
        log_long_2263f8 = 0;
        log_block_226400 = 0;
        log_long_226410 = 0;
        log_block_226418 = 0;
        log_long_226428 = 0;
        log_block_226430 = 0;
        log_long_226440 = 0;
        log_block_226448 = 0;
        log_long_226458 = 0;
        log_block_226460 = 0;
        log_long_226470 = 0;
        log_block_226478 = 0;
        log_long_226488 = 0;
        log_block_226490 = 0;
        log_long_2264a0 = 0;
        log_block_2264a8 = 0;
        log_long_2264b8 = 0;
        log_block_2264c0 = 0;
        log_long_2264d0 = 0;
        log_block_2264d8 = 0;
        log_long_2264e8 = 0;
        log_block_2264f0 = 0;
        log_long_226500 = 0;
        log_block_226508 = 0;
        log_long_226518 = 0;
        log_block_226520 = 0;
        log_long_226530 = 0;
        log_block_226538 = 0;
        log_long_226548 = 0;
        log_block_226550 = 0;
        log_long_226560 = 0;
        log_block_226568 = 0;
        log_long_226578 = 0;
        log_block_226580 = 0;
        log_long_226590 = 0;
        log_block_226598 = 0;
        log_long_2265a8 = 0;
        log_block_2265b0 = 0;
        log_long_2265c0 = 0;
        log_block_2265c8 = 0;
        log_long_2265d8 = 0;
        log_block_2265e0 = 0;
        log_long_2265f0 = 0;
        log_block_2265f8 = 0;
        log_long_226608 = 0;
        log_block_226610 = 0;
        log_long_226620 = 0;
        log_block_226628 = 0;
        log_long_226638 = 0;
        log_block_226640 = 0;
        log_long_226650 = 0;
        log_block_226658 = 0;
        log_long_226668 = 0;
        log_block_226670 = 0;
        log_long_226680 = 0;
        log_block_226688 = 0;
        log_long_226698 = 0;
        log_block_2266a0 = 0;
        log_long_2266b0 = 0;
        log_block_2266b8 = 0;
        log_long_2266c8 = 0;
    }
    return arg_1;
}

// Writes a line of text to the host's log.
int64 write_log_line_39870(int64 arg_1) {
    return write_log_line((uint8 *)arg_1);
}

// Takes one of 32 slots that track the running mods.
int64 register_mod_slot(int64 arg_1) {
    int value_1;
    int64 result;
    int64 *pointer_1;

    value_1 = int_203d50;
    result = 0;
    if (int_203d50 != 32) {
        pointer_1 = &long_203d40[24 * (uint32)int_203d50 + 44];
        strncpy();
        int_203d50 = value_1 + 1;
        *((uint32 *)pointer_1 + 24) = 0;
        atomic_increment(&log_int_203d54);
        return (uint32)int_203d50;
    }
    return result;
}

// Stores the module record of a mod slot.
uint64 *set_mod_module(int arg_1, int64 arg_2) {
    uint64 *result;

    if (arg_1) {
        result = log_data_2a3150;
        log_data_2a3150[arg_1 - 1] = arg_2;
    }
    return result;
}

// Marks a mod slot as started or done and bumps the change count.
int64 mark_mod_slot_finished(int arg_1) {
    int64 result;

    if (arg_1) {
        result = 24LL * (uint32)(arg_1 - 1);
        LOW32(long_203d40[result + 56]) = 1;
        atomic_increment(&log_int_203d54);
    }
    return result * 8;
}

// Formats why a mod does not run, logs it and marks the slot failed. Careful: this C does not know where the
// original gets r8, r9, rcx, rdx, xmm0, xmm1, xmm2, xmm3, xmm4, xmm5 from; the ELF uses the exact code.
int64 report_mod_not_running(uint32 register_mod_slot_2, int64 text, ...) {
    int64 value_2, value_3, value_4, value_5, value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    char value_1, value_7;
    char buffer_1[96];
    char *text_1;
    char *text_2;
    int buffer_2[5];

    text_2 = &value_1;
    text_1 = &value_7;
    value_6 = 0x3000000010LL;
    import_thunk_libc_0e0();
    enter_mod_context(buffer_2, register_mod_slot_2, 0);
    write_log_line_cc1cc("does not run: %s", buffer_1);
    if (register_mod_slot_2) {
        copy_string_bounded_import();
        LOW32(long_203d40[24 * register_mod_slot_2 + 32]) = 2;
        atomic_increment(&log_int_203d54);
    }
    return leave_mod_context(buffer_2);
}

// Makes a mod the current one on this thread and adds up its time.
void enter_mod_context(uint32 *pointer_1, int register_mod_slot_2, int arg_1) {
    int64 value_1, thread_block_pointer, thread_block_pointer_2;
    int value_2, value_3;
    uint64 value_4, value_5;

    if (LOW32(long_203d40[0])) {
        value_1 = long_203d68;
        thread_block_pointer = get_thread_block_pointer();
        value_2 = 0;
        if (value_1 == thread_block_pointer)
            value_2 = long_203d40[0];
    } else {
        value_2 = 0;
    }
    *pointer_1 = value_2;
    if (register_mod_slot_2) {
        value_3 = register_mod_slot_2 | (arg_1 << 8);
        thread_block_pointer_2 = get_thread_block_pointer();
        value_4 = __rdtsc();
        if (long_203d68 == thread_block_pointer_2) {
            if (LOW8(long_203d40[0])) {
                value_5 = value_4 - long_2a3250;
                data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_4 - long_2a3250;
                long_2056c8 += value_5;
            }
        }
        long_2a3250 = value_4;
        long_203d68 = thread_block_pointer_2;
        LOW32(long_203d40[0]) = value_3;
        HIGH32(long_203d40[0]) = value_3;
    }
}

// Restores the previous current mod after a call into one.
uint64 leave_mod_context(int *pointer_1) {
    int value_1;
    int64 thread_block_pointer;
    uint64 result, value_3, value_4;
    uint32 value_2;

    value_1 = *pointer_1;
    thread_block_pointer = get_thread_block_pointer();
    result = __rdtsc();
    value_2 = HIGH32(result);
    result = (uint32)result;
    value_3 = (uint32)result | ((uint64)value_2 << 32);
    if (long_203d68 == thread_block_pointer) {
        result = (uint8)long_203d40;
        if ((uint8)long_203d40) {
            value_4 = value_3 - long_2a3250;
            result = (uint32)(uint8)long_203d40 - 1;
            data_2a3260[result] += value_3 - long_2a3250;
            long_2056c8 += value_4;
        }
    }
    long_2a3250 = value_3;
    long_203d68 = thread_block_pointer;
    LOW32(long_203d40) = value_1;
    if (value_1)
        HIGH32(long_203d40[0]) = value_1;
    return result;
}

extern _UNKNOWN inside_44fc2;

// Records that the program ended by itself with code 0. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 note_game_ended_itself(void) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    strcpy((char *)&log_block_203e00, "it ended the program by itself, with code 0");
    if (!(uint32)long_203d40)
        continue_at(inside_44fc2);
    return record_exit_mod(value_1);
}

// Stores which mod was running when the program ended.
int64 record_exit_mod(int64 arg_1) {
    int64 value_1, result;
    bool value_2;

    value_1 = long_203d68;
    value_2 = value_1 == get_thread_block_pointer();
    result = (uint8)long_203d40;
    if (!value_2)
        result = 0;
    log_int_203d4c = result;
    log_int_203d48 = 2;
    return result;
}

// Returns the mod number when mods are registered, else zero. Careful: this C does not know where the original
// gets rdi from; the ELF uses the exact code.
int64 find_current_caller_mod(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (int_203d50)
        return find_mod_by_address(value_2, value_3, value_1, (uint32)int_203d50);
    else
        return 0;
}

// Returns the number of the mod whose image contains an address.
int64 find_mod_by_address(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_2, value_3;

    value_1 = 8 * arg_4;
    result = 1;
    value_2 = 0;
    while (1) {
        value_3 = *(uint64 *)((char *)&log_data_2a3150 + value_2);
        if (value_3) {
            if (arg_1 - *(uint64 *)value_3 < (uint64)AT(uint32, value_3, 8))
                break;
        }
        result = (uint32)(result + 1);
        value_2 += 8;
        if (value_1 == value_2)
            return 0;
    }
    return result;
}

// Probably: tells whether an address is below a fixed table of the host.
bool is_below_host_limit(uint64 arg_1) {
    return arg_1 < (uint64)&log_data_13c2b8;
}

// Names the module and offset of an address, mod or game.
int64 describe_code_address(uint64 arg_1, uint64 arg_2, int64 arg_3) {
    char value_1, value_7;
    uint32 value_2;
    int64 value_3, value_4, strrchr_2, game_image_base;
    uint64 value_5, value_8;
    int value_6;
    char *text_1;
    char *text_2;
    uint64 *pointer_1;
    uint32 *function_table_entry;

    if (int_203d50) {
        value_1 = arg_2;
        text_1 = (char *)&data_203ea0;
        value_2 = 1;
        value_3 = 0;
        while (1) {
            value_4 = log_data_2a3150[value_3];
            if (value_4) {
                if (arg_1 - *(uint64 *)value_4 < AT(uint32, value_4, 8))
                    break;
            }
            ++value_3;
            text_1 += 192;
            ++value_2;
            if (int_203d50 == value_3)
                goto LABEL_6;
        }
        pointer_1 = (uint64 *)log_data_2a3150[value_3];
        value_5 = arg_1 - *pointer_1;
        value_6 = arg_1;
        value_7 = value_1;
        function_table_entry = find_function_table_entry(pointer_1, value_6);
        if (!value_7 || function_table_entry && value_5 != *function_table_entry) {
            strrchr_2 = strrchr();
            text_2 = (char *)(strrchr_2 + 1);
            if (!strrchr_2)
                text_2 = text_1;
            goto LABEL_18;
        }
        return 0;
    }
LABEL_6:
    value_5 = arg_1;
    value_2 = 0;
    if (arg_1 < (uint64)&log_data_13c2b8) {
        text_2 = aGoodloader;
    LABEL_18:
        *(uint64 *)arg_3 = text_2;
        AT(uint64, arg_3, 8) = value_5;
        AT(uint32, arg_3, 16) = value_2;
        LOW8(value_2) = 1;
        return value_2;
    }
    value_8 = arg_1 - get_game_image_base();
    if (value_8 >= get_game_image_size())
        return 0;
    value_2 = 0;
    if (is_listed_image_page(arg_1)) {
        game_image_base = get_game_image_base();
        text_2 = aGameExe;
        value_5 = arg_1 - game_image_base;
        goto LABEL_18;
    }
    return value_2;
}

extern _UNKNOWN inside_65dc8;

// Skips the crash report in one state, else writes it. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 start_crash_report_check(void) {
    int64 value_1, value_3, value_4;
    int32 value_2, value_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    if (int_35ce10 != 3)
        continue_at(inside_65dc8);
    return report_fatal_crash(value_3, value_4, value_1, value_2, value_5);
}

// Logs a crash with signal, addresses, registers and call frames.
uint64 report_fatal_crash(int64 arg_1, int64 arg_2, int64 arg_3, int32 arg_4, int32 arg_5) {
    int32 value_1;
    int value_2, value_11, value_13, value_16, value_17, text_length_import, value_22, strcmp_3, value_28, value_31;
    int64 value_3, value_4, value_7, value_10, value_12, thread_block_pointer, bridge_value, value_26, crash_time_stamp, time_adjustment,
        value_27, value_29, value_30, value_33;
    uint64 value_5, skip_stack_guard_start_2, skip_stack_guard_start_4, value_15, value_18, value_19, value_20, result, value_24,
        skip_stack_guard_start_7, value_34;
    int32 value_6, value_23, value_32, value_35;
    char value_8, describe_code_address_2;
    bool value_9, value_14, value_21, strcmp_2;
    uint32 value_25;
    int128 wide_1, wide_2;
    Vec128 vector_1;
    uint64 *skip_stack_guard_start_3;
    char *skip_stack_guard_start_5;
    uint64 *skip_stack_guard_start_6;
    uint64 *pointer_1;
    char buffer_1[400];
    uint64 buffer_2[4];
    uint64 buffer_3[46];
    uint64 buffer_4[2];

    value_1 = arg_1;
    value_35 = arg_5;
    value_2 = log_int_203d48;
    if (!log_int_203d48) {
        value_3 = log_long_35d178;
        if (value_3 != get_thread_block_pointer())
            log_int_35d170 = 0;
        value_2 = log_int_203d48;
    }
    if (value_2 != 2) {
        value_4 = log_long_35d178;
        if (value_4 != get_thread_block_pointer() && atomic_fetch_add(&log_int_35d170, 1u) <= 3) {
            value_33 = arg_2;
            value_32 = arg_4;
            log_long_35d178 = get_thread_block_pointer();
            value_5 = 0;
            value_6 = atomic_fetch_add(&log_int_35d174, 1u);
            do {
                value_7 = *(uint32 *)((char *)&data_31cc60 + value_5 * 2 + 68);
                buffer_2[value_5 / 2] = *(uint64 *)(arg_3 + *(uint32 *)((char *)&data_31cc60 + value_5 * 2));
                *(uint128 *)&buffer_3[value_5 + 14] = AT(uint128, arg_3, value_7);
                value_5 += 2LL;
            } while (value_5 != 32);
            value_34 = *(uint64 *)(arg_3 + (uint32)int_31cca0);
            buffer_3[12] = value_34;
            buffer_3[13] = *(uint64 *)(arg_3 + (uint32)int_31cca0 + 16);
            skip_stack_guard_start_2 = skip_stack_guard_start((buffer_3[0] + 7LL) & 0xFFFFFFFFFFFFFFF8LL);
            find_memory_region(&wide_2, skip_stack_guard_start_2);
            vector_1.m128_i32[0] = value_1;
            if (!(uint8)value_35 || BYTE1(value_29)) {
                skip_stack_guard_start_3 = (uint64 *)skip_stack_guard_start_2;
            } else {
                value_8 = 1;
                do {
                    skip_stack_guard_start_3 = (uint64 *)skip_stack_guard_start_2;
                    skip_stack_guard_start_2 = *((uint64 *)&wide_2 + 1);
                    if (*((uint64 *)&wide_2 + 1) - (uint64)skip_stack_guard_start_3 >= 0x10000u)
                        break;
                    find_memory_region(&wide_1, *((uint64 *)&wide_2 + 1));
                    value_29 = value_26;
                    wide_2 = wide_1;
                    skip_stack_guard_start_3 = (uint64 *)skip_stack_guard_start_2;
                    value_9 = ((BYTE1(value_26) == 0) & (uint8)value_8) == 0;
                    value_8 = 0;
                } while (!value_9);
            }
            skip_stack_guard_start_4 = (uint64)skip_stack_guard_start_3;
            if ((uint8)value_29)
                skip_stack_guard_start_4 = find_mod_stack_top(skip_stack_guard_start_3);
            skip_stack_guard_start_5 = (char *)0x10000LL + (uint64)skip_stack_guard_start_3;
            if (*((uint64 *)&wide_2 + 1) - (uint64)skip_stack_guard_start_3 < (uint64)0x10000LL)
                skip_stack_guard_start_5 = (char *)*((uint64 *)&wide_2 + 1);
            if (skip_stack_guard_start_4)
                skip_stack_guard_start_5 = (char *)skip_stack_guard_start_4;
            skip_stack_guard_start_7 = (uint64)skip_stack_guard_start_5;
            buffer_4[0] = aNoCodeWeKnow;
            buffer_4[1] = value_34;
            value_28 = 0;
            value_10 = 0;
            describe_code_address(value_34, 0, buffer_4);
            value_11 = 0;
            if (LOW32(long_203d40[0])) {
                value_12 = long_203d68;
                value_11 = 0;
                if (value_12 == get_thread_block_pointer())
                    value_11 = long_203d40[0];
                value_10 = LOW8(long_203d40[0]);
            }
            value_27 = value_10;
            crash_time_stamp = get_crash_time_stamp();
            time_adjustment = get_time_adjustment();
            value_13 = value_28;
            memset();
            value_14 = value_13 == 0;
            LOW32(value_34) = value_11;
            if ((value_11 != 0 || skip_stack_guard_start_4 != 0) && !value_13) {
                skip_stack_guard_start_6 = skip_stack_guard_start_3;
                while (1) {
                    pointer_1 = skip_stack_guard_start_6 + 1;
                    if ((uint64)(skip_stack_guard_start_6 + 1) > skip_stack_guard_start_7)
                        break;
                    describe_code_address_2 = describe_code_address(*skip_stack_guard_start_6, 1u, &value_30);
                    skip_stack_guard_start_6 = pointer_1;
                    if (describe_code_address_2) {
                        value_13 = value_31;
                        skip_stack_guard_start_6 = pointer_1;
                        if (value_31) {
                            measure_text_length_import();
                            goto LABEL_42;
                        }
                    }
                }
                value_14 = 1;
                value_13 = 0;
                value_11 = value_34;
            }
            value_15 = crash_time_stamp - time_adjustment;
            if (value_11 && value_14) {
                value_13 = (uint8)value_34;
                measure_text_length_import();
            }
            if (value_15 >= 0x989681 && !value_13) {
                value_16 = value_27;
                if ((uint32)value_27) {
                    measure_text_length_import();
                    value_13 = value_16;
                }
            }
        LABEL_42:
            measure_text_length_import();
            if (!log_int_203d48) {
                strncpy();
                log_int_203d4c = value_13;
            }
            vector_1 = (Vec128)(uint64)long_203d40[0];
            value_33 = long_203d68;
            value_17 = value_13 | value_34 & 0xFFFFFF00;
            if (!value_13)
                value_17 = 0;
            thread_block_pointer = get_thread_block_pointer();
            value_18 = __rdtsc();
            if (long_203d68 == thread_block_pointer && LOW8(long_203d40[0])) {
                value_19 = value_18 - long_2a3250;
                data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_18 - long_2a3250;
                long_2056c8 += value_19;
            }
            arg_4 = value_6 + 1;
            long_2a3250 = value_18;
            long_203d68 = thread_block_pointer;
            LOW32(long_203d40[0]) = value_17;
            if (value_17)
                HIGH32(long_203d40[0]) = value_17;
            write_log_line_cc1cc("crash %d: %s", arg_4, buffer_1);
            value_20 = -4;
            do {
                write_log_line_cc1cc("crash %d: %s %#llx, %s %#llx, %s %#llx, %s %#llx", arg_4, log_pointer_1ea6f0[value_20 + 4],
                                     buffer_3[value_20], log_pointer_1ea6f0[value_20 + 5], buffer_3[value_20 + 1],
                                     log_pointer_1ea6f0[value_20 + 6], buffer_3[value_20 + 2], log_pointer_1ea6f0[value_20 + 7],
                                     buffer_3[value_20 + 3]);
                value_20 += 4LL;
            } while (value_20 < 0xC);
            text_length_import = measure_text_length_import();
            value_21 = 1;
            if ((uint64)(skip_stack_guard_start_3 + 1) <= skip_stack_guard_start_7) {
                strcmp_2 = (uint32)strcmp() != 0;
                value_22 = 1;
                LOW32(value_34) = 0;
                value_35 = arg_4;
                do {
                    if ((uint8)describe_code_address(*skip_stack_guard_start_3, 1u, &value_30)) {
                        if (!strcmp_2) {
                            strcmp_3 = strcmp();
                            if (strcmp_3) {
                                LOW8(strcmp_3) = value_31 != 0;
                                LOW32(value_34) = strcmp_3;
                                strcmp_2 = 1;
                            }
                        }
                        if ((value_22 & 3) == 0) {
                            text_length_import = 0;
                            write_log_line_cc1cc("crash %d: frames %s", arg_4, (const char *)&wide_1);
                        }
                        text_length_import += measure_text_length_import();
                        ++value_22;
                        arg_4 = value_35;
                    }
                    if ((uint64)(skip_stack_guard_start_3 + 2) > skip_stack_guard_start_7)
                        break;
                    ++skip_stack_guard_start_3;
                } while (value_22 < 40);
                value_21 = (value_34 & 1) == 0;
            }
            write_log_line_cc1cc("crash %d: frames %s", arg_4, (const char *)&wide_1);
            bridge_value = get_bridge_value_for_thread();
            if (bridge_value) {
                write_log_line_cc1cc("crash %d: inside the console's function for +%#x of the PC game (level %u, \"%s\"). If it happens "
                                     "again, write %#x into rows_off.txt",
                                     arg_4, AT(uint32, bridge_value, 24), AT(uint8, bridge_value, 29), (const char *)(bridge_value + 8),
                                     AT(uint32, bridge_value, 24));
                value_23 = arg_4;
                LOW8(arg_4) = value_32;
            } else {
                value_9 = !value_21;
                value_23 = arg_4;
                LOW8(arg_4) = value_32;
                if (value_9)
                    write_log_line_cc1cc("crash %d: the mod called the game's code by itself, through the function table of an object: the "
                                         "console's functions do not understand a ca"
                                         "ll from Windows code",
                                         value_23);
            }
            write_log_line_cc1cc("crash %d: game+0 is %#llx now, 0x400000 in its file; goodloader+0 is %#llx", value_23, 0, "VHST\x1B");
            long_203d68 = value_33;
            mm_storel_ps((double *)long_203d40, vector_1);
            log_long_35d178 = 0;
        }
    }
    atomic_compare_exchange(&log_int_203d48, 1, 0);
    result = get_crash_time_stamp();
    if ((uint8)arg_4) {
        value_24 = result;
        value_25 = -1;
        do {
            result = (uint32)log_int_203d48;
            if (log_int_203d48 == 3)
                break;
            result = get_crash_time_stamp() - value_24;
            if (result > 0x2DC6BF)
                break;
            mm_pause();
            ++value_25;
        } while (value_25 < 0x26259FF);
    }
    return result;
}

// Writes a line to the log and to the mod's own log file.
int64 PC_CALL modLog(int64 arg_1) {
    char module_file_path;
    int64 result, retaddr;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char buffer_1[96];

    if (arg_1)
        write_log_line_cc1cc("%s", (const char *)arg_1);
    module_file_path = build_module_file_path(retaddr, aLog, buffer_1);
    result = 0;
    if (module_file_path)
        return append_line_to_log_file(buffer_1, arg_1);
    return result;
}

// Adds a timestamped line to a log file, rotating it when large.
int64 append_line_to_log_file(const char *text_1, int64 arg_1) {
    uint32 value_1;
    int64 value_2, strlen_2, text_length_import, malloc_3, value_3, value_5, value_6, malloc_4;
    uint64 malloc_2, value_4;
    bool file_info;
    uint8 write_virtual_file_2, write_virtual_file_3;
    int128 wide_1, wide_2;
    const char *text_2;
    uint8 buffer_1[96];
    const char *text_3;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    wide_2 = 0;
    if (!log_byte_367aa8) {
        log_long_367aa0 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetlocaltime);
        log_byte_367aa8 = 1;
    }
    value_1 = 0;
    if (arg_1) {
        strlen_2 = strlen();
        if ((uint64)(strlen_2 - 1048545) >= 0xFFFFFFFFFFEFFFFFLL) {
            text_3 = text_1;
            log_long_367aa0(arg_1, &wide_2, value_2, &wide_2);
            value_1 = 0;
            text_length_import = (int)measure_text_length_import();
            value_6 = text_length_import + strlen_2 + 2;
            malloc_2 = malloc(value_6);
            if (malloc_2) {
                malloc_3 = malloc_2;
                memcpy_import();
                malloc_4 = malloc_3;
                memcpy_import();
                *(uint16 *)(strlen_2 + text_length_import + malloc_3) = 2573;
                value_3 = 0;
                value_5 = 0;
                wide_1 = 0;
                text_2 = text_3;
                file_info = find_file_info(text_3, &wide_1);
                value_4 = wide_1;
                if (file_info)
                    value_3 = wide_1;
                if ((uint64)(value_3 + text_length_import + strlen_2 - 0xFFFFF) <= 0xFFFFFFFFFFEFFFFELL) {
                    strlen();
                    if ((int)measure_text_length_import() > 95) {
                        delete_virtual_file(text_2);
                    } else {
                        delete_virtual_file(buffer_1);
                        text_2 = text_3;
                        rename_virtual_file(text_3, buffer_1);
                    }
                    goto LABEL_17;
                }
                if (value_3 && (int)value_5 >= 0) {
                    text_2 = text_3;
                    open_file_for_writing(text_3);
                } else {
                    text_2 = text_3;
                    if (!value_3) {
                    LABEL_17:
                        write_virtual_file_2 = write_virtual_file(text_2, malloc_4, value_6);
                        goto LABEL_18;
                    }
                }
                write_virtual_file_2 = write_virtual_file_range(text_2, value_4, malloc_4, value_6);
            LABEL_18:
                write_virtual_file_3 = write_virtual_file_2;
                free();
                return write_virtual_file_3;
            }
        }
    }
    return value_1;
}

// Writes a line to a log file chosen by name.
int64 write_named_mod_log(int64 arg_1, int64 arg_2) {
    bool named_file_path;
    int64 result;
    char buffer_1[112];

    named_file_path = build_named_file_path(arg_1, aLog, buffer_1);
    result = 0;
    if (named_file_path)
        return append_line_to_log_file(buffer_1, arg_2);
    return result;
}

// Logs a refusal once per function name.
int64 log_unsupported_picture_call(int64 arg_1, int arg_2) {
    int64 result, value_1;
    const char *text_1;

    text_1 = *(const char **)&arg_2;
    for (result = 0; result != 32; result += 8) {
        value_1 = *(uint64 *)((char *)&log_data_369820 + result);
        if (value_1 == arg_1)
            break;
        if (!value_1) {
            *(uint64 *)((char *)&log_data_369820 + result) = arg_1;
            return write_log_line_cc1cc("[pictures] %s: %s", (const char *)arg_1, text_1);
        }
    }
    return result;
}

// Logs a plugin message and keeps it in a ring buffer.
void PC_CALL write_vise_log(int64 arg_1, int64 arg_2, int64 arg_3) {
    int current_caller_mod, value_5, value_7;
    int64 value_1, value_2;
    uint32 value_3, value_4, value_8;
    uint64 malloc_2, malloc_3, value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    const char *text_1;
    const char *text_2;

    if (*(uint64 *)arg_3) {
        if ((uint32)arg_2 > 4)
            return;
    } else if ((uint32)arg_2 > 4 || AT(uint64, arg_3, 8)) {
        return;
    }
    value_8 = arg_2;
    if (arg_1)
        current_caller_mod = find_current_caller_mod();
    else
        current_caller_mod = 0;
    enter_mod_context(&value_7, current_caller_mod, 1);
    text_1 = (const char *)&data_15b0c2;
    if (*(uint64 *)arg_3)
        text_1 = *(const char **)arg_3;
    text_2 = text_1;
    value_1 = 2048;
    value_6 = AT(uint64, arg_3, 8);
    if (value_6 < 0x800)
        value_1 = AT(uint64, arg_3, 8);
    value_2 = log_long_3a62c0;
    value_3 = 32 * (log_long_3a62c0 & 0x1FF);
    free();
    log_long_3a62c0 = ++value_2;
    malloc_2 = malloc(value_1 + 1);
    *(uint64 *)((char *)&log_data_3a22c0 + value_3) = value_2;
    value_4 = value_8;
    *(uint32 *)((char *)&log_data_3a22c0 + value_3 + 8) = value_8;
    *(uint64 *)((char *)&log_data_3a22c0 + value_3 + 16) = value_1;
    *(uint64 *)((char *)&log_data_3a22c0 + value_3 + 24) = malloc_2;
    if (malloc_2) {
        malloc_3 = malloc_2;
        memcpy_import();
        AT(uint8, malloc_3, value_1) = 0;
    } else {
        *(uint64 *)((char *)&log_data_3a22c0 + value_3 + 16) = 0;
    }
    value_5 = 900;
    if (value_6 < 0x384)
        value_5 = value_6;
    write_log_line_cc1cc("VISE %s: %.*s", (const char *)&log_data_1a0888 + *((int *)&log_data_1a0888 + value_4), value_5, text_2);
    leave_mod_context(&value_7);
}

// Hands new log lines from the 512 entry ring to a callback.
int64 PC_CALL read_vise_log(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1, value_4, value_6;
    uint64 value_2;
    int value_3;
    uint32 value_5;
    uint64 buffer_1[9];
    int64 *pointer_1;

    if (pointer_1)
        *pointer_1 = arg_2;
    result = 1;
    if (arg_1 && arg_3) {
        value_1 = log_long_3a62c0;
        result = 0;
        value_2 = 0;
        if ((uint64)log_long_3a62c0 >= 0x200)
            value_2 = log_long_3a62c0 - 512;
        if (value_2 <= arg_2)
            value_2 = arg_2;
        if (value_2 < log_long_3a62c0) {
            do {
                value_3 = value_2 & 0x1FF;
                value_4 = *(uint64 *)((char *)&log_data_3a22c0 + (uint32)(32 * value_3));
                if (++value_2 == value_4) {
                    value_5 = 32 * value_3;
                    value_6 = *(uint32 *)((char *)&log_data_3a22c0 + value_5 + 8);
                    buffer_1[0] = *(uint64 *)((char *)&log_data_3a22c0 + value_5 + 24);
                    buffer_1[1] = *(uint64 *)((char *)&log_data_3a22c0 + value_5 + 16);
                    ((void (*)(int64, int64, int64, int64, int64, uint64 *))arg_3)(arg_3, arg_4, value_4, arg_4, value_6, buffer_1);
                    if (pointer_1)
                        *pointer_1 = value_4;
                }
            } while (value_1 != value_2);
            return 0;
        }
    }
    return result;
}

// Writes the collected console line of one stream to the log.
int64 flush_console_line_to_log(int arg_1) {
    int64 result;
    char *text_1;

    text_1 = (char *)&log_data_3bfa90 + 416 * arg_1;
    result = *((uint64 *)text_1 + 50);
    text_1[result] = 0;
    if (*((uint64 *)text_1 + 50))
        result = write_log_line_cc1cc("says: %s", text_1);
    *((uint64 *)text_1 + 50) = 0;
    return result;
}

// Collects written bytes into lines per stream and logs each finished line.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/log.s.
char write_console_bytes(char *text, int64 malloc_2, int64 arg_1) {
    int64 value_1, value_2, value_7, thread_block_pointer, thread_block_pointer_2, value_12, value_13, value_14;
    bool value_3;
    int value_4, value_5, value_6, value_15, value_16;
    char result;
    uint64 value_8, value_9, value_10, value_11;
    const char *text_1;
    int64 *pointer_1;
    int *pointer_2;

    value_1 = 416LL * (int)text;
    if (LOW32(long_203d40[0])) {
        value_2 = long_203d68;
        value_3 = value_2 == get_thread_block_pointer();
        value_4 = LOW8(long_203d40[0]);
        if (!value_3)
            value_4 = 0;
        value_1 = 416LL * (int)text;
        result = LOW32(long_203d40[0]) == 0;
    } else {
        value_4 = 0;
        result = 1;
    }
    text_1 = (char *)&log_data_3bfa90 + value_1;
    pointer_1 = (int64 *)((char *)&log_data_3bfa90 + value_1 + 400);
    if (*pointer_1) {
        value_5 = *(uint32 *)((char *)&log_data_3bfa90 + value_1 + 408);
        if (value_5 != value_4) {
            value_15 = value_4;
            value_6 = 0;
            value_14 = value_1;
            if (!result) {
                pointer_2 = (int *)((char *)&log_data_3bfa90 + value_1 + 408);
                value_7 = long_203d68;
                value_6 = 0;
                if (value_7 == get_thread_block_pointer())
                    value_6 = long_203d40[0];
                value_5 = *pointer_2;
            }
            value_16 = value_6;
            thread_block_pointer = get_thread_block_pointer();
            value_8 = __rdtsc();
            if (long_203d68 == thread_block_pointer && LOW8(long_203d40[0])) {
                value_9 = value_8 - long_2a3250;
                data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_8 - long_2a3250;
                long_2056c8 += value_9;
            }
            long_2a3250 = value_8;
            long_203d68 = thread_block_pointer;
            LOW32(long_203d40[0]) = value_5;
            if (value_5)
                HIGH32(long_203d40[0]) = value_5;
            text_1[*pointer_1] = 0;
            if (*pointer_1)
                write_log_line_cc1cc("says: %s", text_1);
            *pointer_1 = 0;
            thread_block_pointer_2 = get_thread_block_pointer();
            value_10 = __rdtsc();
            if (long_203d68 == thread_block_pointer_2 && LOW8(long_203d40[0])) {
                value_11 = value_10 - long_2a3250;
                data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_10 - long_2a3250;
                long_2056c8 += value_11;
            }
            long_2a3250 = value_10;
            long_203d68 = thread_block_pointer_2;
            result = value_16;
            LOW32(long_203d40[0]) = value_16;
            value_1 = value_14;
            value_4 = value_15;
            if (value_16)
                HIGH32(long_203d40[0]) = value_16;
        }
    }
    *(uint32 *)((char *)&log_data_3bfa90 + value_1 + 408) = value_4;
    if (arg_1) {
        value_12 = 0;
        do {
            result = AT(uint8, malloc_2, value_12);
            value_13 = *pointer_1;
            if (result == 10 || value_13 == 399) {
                text_1[value_13] = 0;
                if (*pointer_1)
                    write_log_line_cc1cc("says: %s", text_1);
                *pointer_1 = 0;
                result = AT(uint8, malloc_2, value_12);
                value_13 = 0;
            }
            if (result != 10 && result != 13) {
                *pointer_1 = value_13 + 1;
                text_1[value_13] = result;
            }
            ++value_12;
        } while (arg_1 != value_12);
    }
    return result;
}
#endif

// Logs why the mod stops itself and closes the game.
void __noreturn stop_game_for_mod_failure(int arg_1) {
    write_log_line_cc1cc("the mod stops itself (%s): the game will close", arg_1);
    BUG();
}

// Formats a message with its arguments and writes it to the log. Careful: this C does not know where the
// original gets r8, r9, rcx, rdx, rsi, xmm0, xmm1, xmm2, xmm3, xmm4, xmm5 from; the ELF uses the exact code.
int64 write_log_line_cc1cc(int64 text, ...) {
    int64 value_2, value_3, value_4, value_5, value_6, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 wide_7, wide_8;
    char value_1, value_8;
    uint8 buffer_1[1024];
    char *text_1;
    char *text_2;

    text_2 = &value_1;
    text_1 = &value_8;
    value_7 = 0x3000000008LL;
    import_thunk_libc_0e0();
    return write_log_line_39870(buffer_1);
}

// Writes a mod's debug string to the log output.
int64 output_debug_string(int64 arg_1) {
    return write_log_line_39870(arg_1);
}

// Converts a wide debug string and passes it to OutputDebugStringA.
void output_debug_string_wide(int64 malloc_2) {
    int64 value_1, value_3;
    int value_2;
    uint8 buffer_1[528];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    if (!log_byte_3e1ac8) {
        log_long_3e1ac0 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aOutputdebugstr);
        log_byte_3e1ac8 = 1;
    }
    if (malloc_2) {
        value_1 = 0;
        while (*(uint16 *)(malloc_2 + 2 * value_1++) != 0)
            ;
        value_2 = value_1 - 1;
        if (value_2 >= 160)
            value_2 = 160;
        buffer_1[(int)convert_utf16_if_no_length(65001, 0, malloc_2, value_2)] = 0;
        log_long_3e1ac0(65001, 0, value_3, buffer_1);
    }
}

// Logs an action that is refused, only once per caller.
void **log_refused_action_once(int64 arg_1, int64 arg_2) {
    int64 value_1, i, value_5, value_6;
    uint32 value_2;
    char value_3;
    uint8 value_4;
    void **result;
    void *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint64 buffer_1[5];

    if (LOW32(long_203d40[0])) {
        value_1 = long_203d68;
        if (value_1 == get_thread_block_pointer()) {
            if (LOW8(long_203d40[0])) {
                value_2 = LOW8(long_203d40[0]) ^ 0x811C9DC5;
                buffer_1[0] = arg_1;
            LABEL_7:
                pointer_1 = &data_15b0c2;
                value_3 = 1;
                result = 0;
                goto LABEL_8;
            }
        }
    }
    result = (void **)find_module_by_address();
    buffer_1[0] = arg_1;
    value_2 = -2128831035;
    if (!result)
        goto LABEL_7;
    pointer_1 = *result;
    value_3 = 0;
LABEL_8:
    buffer_1[1] = pointer_1;
    for (i = 0; i != 2; ++i) {
        pointer_2 = (uint8 *)buffer_1[i];
        value_4 = *pointer_2;
        if (*pointer_2) {
            pointer_3 = pointer_2 + 1;
            do {
                value_2 = 16777619 * (value_2 ^ value_4);
                value_4 = *pointer_3++;
            } while (value_4);
        }
    }
    value_5 = log_int_3e1ce0;
    if (log_int_3e1ce0 <= 0) {
    LABEL_18:
        ++log_int_3e1ce0;
        log_data_3e1b60[value_5] = value_2;
    LABEL_19:
        if (value_3)
            return (void **)write_log_line_cc1cc("refused: %s", (const char *)arg_1);
        else
            return (void **)write_log_line_cc1cc("refused: %s (%s)", (const char *)arg_1, (const char *)*result);
    } else {
        value_6 = 0;
        while (log_data_3e1b60[value_6] != value_2) {
            if (log_int_3e1ce0 == ++value_6) {
                if (log_int_3e1ce0 > 95)
                    goto LABEL_19;
                goto LABEL_18;
            }
        }
    }
    return result;
}

// Builds a narrow program description and logs the refused start.
int64 log_refused_program_start(const char *text_1, const char *text_2, int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15;
    int64 value_1, value_2;
    uint8 buffer_1[200];

    wide_1 = 0;
    wide_8 = 0;
    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    value_1 = 0;
    if ((uint64)text_1 >= 0x10000) {
        measure_text_length_import();
        wide_1 = 0;
    }
    wide_15 = wide_1;
    wide_14 = wide_1;
    wide_13 = wide_1;
    wide_12 = wide_1;
    wide_11 = wide_1;
    wide_10 = wide_1;
    wide_9 = wide_1;
    value_2 = 0;
    if ((uint64)text_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    return (int64)log_refused_action_once(buffer_1, arg_1);
}

// Converts wide program names and logs the refused start.
int64 log_refused_program_start_wide(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 buffer_1[200];
    uint8 buffer_2[120];
    uint8 buffer_3[152];

    convert_wide_name_for_log(buffer_2, arg_1);
    convert_wide_name_for_log(buffer_3, arg_2);
    measure_text_length_import();
    return (int64)log_refused_action_once(buffer_1, arg_3);
}

extern _UNKNOWN inside_ddc6c;

// Converts a wide string to a short UTF-8 buffer. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 convert_wide_name_for_log(int64 arg_1, uint64 arg_2) {
    AT(uint128, arg_1, 96) = 0;
    AT(uint128, arg_1, 80) = 0;
    AT(uint128, arg_1, 64) = 0;
    AT(uint128, arg_1, 48) = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 112) = 0;
    if (arg_2 < 0x10000)
        continue_at(inside_ddc6c);
    return convert_wide_prefix_to_utf8(arg_1, arg_2);
}

// Converts at most 39 wide characters into the buffer.
uint64 convert_wide_prefix_to_utf8(int64 arg_1, int64 malloc_2) {
    uint64 result;
    int value_1;

    result = 0;
    do {
        value_1 = result + 1;
        if (!*(uint16 *)(malloc_2 + 2 * result))
            break;
    } while (result++ < 0x26);
    if (value_1 != 1) {
        result = (int)convert_utf16_if_no_length(65001, 0, malloc_2, value_1 - 1);
        *(uint8 *)(arg_1 + (int)result) = 0;
    }
    return result;
}

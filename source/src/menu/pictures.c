// ============================================================================
//  Pictures
//  Pictures and textures: loading, decoding, preview images, software drawing
//  of bitmaps and text.
//
//  In this file:
//    Textures                                     7
//    Loading Slots                                16
//    Overlay Pictures                             9
//    Preview Keys                                 16
//    Decoding Pictures                            6
//    Drawing Text                                 19
//    Bitmap Shapes                                9
//    Rasterizing                                  9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Textures
// ============================================================================

// Replaces the game's drawing of img:// pictures with the menu's own images.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/pictures.s.
int64 hook_menu_image_draw(int64 arg_1, int64 arg_2, uint64 *pointer_1, int64 arg_3, int64 arg_4, int arg_5) {
    int64 value_1, value_5, value_10, value_11, value_15, value_16, value_18, value_19, value_24, value_27, value_28, page_buffer,
        page_buffer_2, value_32;
    int64 value_34, value_37, current_phone_browser_shared_data, value_40, value_41, value_42, current_outfit_pack_data, j,
        current_shared_helper_state, value_47, value_55, value_56, value_58, value_59;
    int64 value_62, value_63, value_65, value_67, value_68, value_69, value_70, value_71, value_77, value_79, value_85, value_95, value_96,
        screen_texture_buffer;
    int64 value_100, value_102, ii, value_104, value_105, n, value_109, k, m, value_110, value_112, value_114, value_116;
    uint64 value_2, value_3, i, value_20, value_29, value_44, value_45, value_53, value_72, value_74, value_78, value_80, value_81,
        value_82;
    uint64 value_87, value_89, value_94, value_97, value_99, value_103, value_113, current_phone_browser_shared_data_2, value_115,
        value_117, value_118;
    char value_4;
    uint32 value_7, value_8, value_14, value_22, value_25, value_26, value_39, value_43, value_54, value_60, value_73, value_83, value_86,
        value_88;
    uint32 value_91, header_hue_shift;
    int value_9, value_12, value_13, value_21, value_31, value_35, value_38, value_48, value_50, value_51, value_52, value_57, value_61,
        value_84;
    int value_90, value_93, value_106, value_108, select_video_frame_2, value_111, select_video_frame_3;
    double amount_1, amount_2, amount_3, amount_4, amount_5;
    int16 value_23;
    uint16 value_30;
    bool value_36, value_46;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 value_49;
    Vec128 vector_1;
    Vec128 vector_2, vector_3, vector_4;
    int64 value_92, value_98;
    uint32 value_107;
    char *text_1;
    volatile int64 *value_6;
    uint64 *picture_slot_buffer;
    volatile int32 *value_17;
    uint16 *pointer_2;
    uint32 *pointer_3;
    volatile int32 *value_33;
    Vec256 *pointer_4;
    uint128 *pointer_5;
    uint64 *pointer_6;
    Vec256 *pointer_7;
    uint64 *pointer_8;
    uint32 *pointer_9;
    volatile int32 *value_64;
    uint32 *pointer_10;
    volatile int32 *value_66;
    volatile int32 *value_75;
    volatile int64 *value_76;
    char *icon_pixels;
    volatile int32 *value_101;
    uint128 *pointer_11;
    volatile int64 *current_art_load_pending_two;
    uint128 buffer_1[100];
    Vec256 *pointer_12;
    volatile int32 *value_119[6];

    if (!menu_image_hook_target)
        return original_image_draw(arg_1, arg_2, pointer_1, arg_3, arg_4, arg_5);
    value_1 = 0;
    arg_4 = "img://0/";
    value_2 = *pointer_1 & 0xFFFFFFFFFFFFFFFCLL;
    value_3 = value_2 + 12;
    text_1 = (char *)(value_2 + 20);
    while (value_1 != 8) {
        LOW8(arg_5) = AT(uint8, value_3, value_1);
        if ((uint8)arg_5 != ((char *)&aImg0)[value_1])
            goto LABEL_20;
        ++value_1;
    }
    for (i = 0;; i = 10 * i + (uint8)(value_4 - 48)) {
        value_4 = *text_1;
        if (*text_1 < 48)
            break;
        if ((uint8)value_4 > 0x39u)
            goto LABEL_20;
        arg_4 = HIGH32(i);
        if (HIGH32(i))
            goto LABEL_20;
        arg_4 = 10 * i;
        ++text_1;
    }
    if (value_4 == 0 && i == 1936745600) {
        value_5 = pictures_long_2d1758;
        value_6 = &pictures_long_2eba28;
        value_7 = 512;
        value_8 = 256;
        value_9 = 13092;
    LABEL_16:
        create_atlas_texture(value_119, value_6, value_7, value_8, value_5, value_9);
        return (int64)value_119[0];
    }
    LOW8(arg_4) = value_4 == 0 && i == 1936745604;
    if ((uint8)arg_4 == 1) {
        value_6 = &long_2f3aa0;
        value_7 = 768;
        value_8 = 1536;
    LABEL_15:
        value_5 = 0;
        value_9 = 0;
        goto LABEL_16;
    }
    if (!value_4) {
        if (i - 1936745603 < 0x16 && (i & 1) != 0) {
            value_14 = (uint32)(i - 1936745603) >> 1;
            picture_slot_buffer = (uint64 *)get_picture_slot_buffer(value_14);
            if (picture_slot_buffer && *picture_slot_buffer == 0x32464C434658474CLL) {
                value_7 = data_2bf2e0[2 * value_14];
                value_8 = data_2bf2e0[2 * value_14 + 1];
                value_6 = picture_slot_buffer + 14;
                goto LABEL_15;
            }
            goto LABEL_201;
        }
        if (i == 1936745602) {
            value_15 = 0;
            *(uint64 *)&wide_5 = 0x8000000080LL;
            value_16 = game_92E1900(1, 1, &wide_5, 0, 0, 0);
            if (!value_16) {
            LABEL_62:
                value_119[0] = (volatile int32 *)value_15;
                return (int64)value_119[0];
            }
            value_17 = (volatile int32 *)value_16;
            value_18 = AT(uint64, value_16, 56);
            if (value_18) {
                value_19 = AT(uint64, value_18, 24);
                if (value_19) {
                    if (*(uint32 *)value_18 == 128) {
                        value_20 = AT(uint64, value_18, 8);
                        if (AT(uint32, value_18, 4) == 128 && value_20 >= 0x200 && AT(uint64, value_18, 16) >= value_20 << 7 &&
                            (uint32)decode_compressed_bytes(AT(uint64, value_18, 24), 0x3000u, pictures_long_2d1770, 0x2C57u)) {
                            value_21 = 65532;
                            value_22 = 0x3FFF;
                            while (value_22 != -1) {
                                value_23 = value_21;
                                value_21 -= 4;
                                value_24 = value_23 & 0x1FC;
                                value_25 = (uint32)(*(uint16 *)(value_19 + 3LL * (value_22 >> 2)) |
                                                    (*(uint8 *)(value_19 + 3LL * (value_22 >> 2) + 2) << 16)) >>
                                           (6 * (value_22 & 3));
                                value_26 = value_22--;
                                value_27 = 3LL * (value_25 & 0x3F);
                                value_28 = value_19 + value_20 * (value_26 >> 7);
                                AT(uint16, value_24, value_28) = *(uint16 *)&pictures_data_2c0250[value_27];
                                *(uint8 *)(value_24 + value_28 + 2) = pictures_data_2c0250[value_27 + 2];
                                *(uint8 *)(value_24 + value_28 + 3) = -1;
                            }
                            if (!atomic_compare_exchange(&long_2f9298, value_17, 0))
                                atomic_increment(value_17 + 2);
                            value_15 = (int64)value_17;
                            goto LABEL_62;
                        }
                    }
                }
            }
            (*(void (**)(volatile int32 *))(*(uint64 *)value_17 + 24LL))(value_17);
        LABEL_61:
            value_15 = 0;
            goto LABEL_62;
        }
        if (i == 1936745606) {
            value_6 = &long_2fe588;
            value_7 = 128;
            value_8 = 128;
            goto LABEL_15;
        }
        value_29 = i - 1938000000;
        if (i - 1938000000 <= 0x10000) {
            page_buffer = get_page_buffer((int *)&value_114);
            value_119[0] = 0;
            page_buffer_2 = page_buffer;
            if (i == 1938065536) {
                pointer_2 = (uint16 *)&pictures_data_243b28;
            } else {
                if (!page_buffer || (uint32)value_29 >> 4 != (browser_page_request_number & 0xFFF) || is_browser_page_loading ||
                    (((uint8)i + 0x80) & 0xFu) >= AT(uint32, page_buffer, 40))
                    return (int64)value_119[0];
                pointer_2 = (uint16 *)(page_buffer + AT(uint32, page_buffer, 44) + 8 * (i & 0xF));
            }
            if (*((uint32 *)pointer_2 + 1) == -1) {
                if (!long_2fe5a0)
                    return (int64)value_119[0];
                if (*pointer_2 != 128)
                    return (int64)value_119[0];
                value_30 = pointer_2[1];
                value_31 = 128;
                if (value_30 > 0x80u)
                    return (int64)value_119[0];
            } else {
                value_30 = pointer_2[1];
                value_31 = *pointer_2;
            }
            LOW32(wide_5) = value_31;
            DWORD1(wide_5) = value_30;
            value_32 = game_92E1900(1, 1, &wide_5, 0, 0, 0);
            if (value_32) {
                pointer_3 = *(uint32 **)(value_32 + 56);
                value_33 = (volatile int32 *)value_32;
                if (!pointer_3)
                    goto LABEL_59;
                value_118 = *((uint64 *)pointer_3 + 3);
                if (!value_118)
                    goto LABEL_59;
                value_34 = *pointer_3;
                if ((uint32)value_34 != *pointer_2)
                    goto LABEL_59;
                value_35 = pointer_2[1];
                value_36 = pointer_3[1] == value_35;
                value_117 = *((uint64 *)pointer_3 + 1);
                if (!value_36 || value_117 < 4 * value_34)
                    goto LABEL_59;
                vector_1 = (Vec128)0x4530000043300000uLL;
                vector_2 = (Vec128)block_240b70;
                value_77 = pictures_long_2d1740;
                value_78 = 0;
                value_116 = long_2fe5a0;
                while (value_78 < (uint16)value_35) {
                    value_79 = *((uint32 *)pointer_2 + 1);
                    value_80 = value_118 + value_117 * value_78;
                    if (value_79 == 0xFFFFFFFFLL) {
                        value_81 = 0;
                        value_82 = value_116 + (value_78 << 7);
                        vector_3 = v_subpd((Vec128)v_punpckldq((Vec128)value_78, vector_1), vector_2);
                        *(uint64 *)&amount_2 = *(uint128 *)&PUT_DOWN(v_haddpd(vector_3, vector_3));
                        while (value_81 != 128) {
                            value_83 = 0;
                            value_84 = 0;
                            vector_4 = v_subpd((Vec128)v_punpckldq((Vec128)value_81, vector_1), vector_2);
                            *(uint64 *)&amount_3 = *(uint128 *)&PUT_DOWN(v_haddpd(vector_4, vector_4));
                            while (value_83 != 16) {
                                amount_4 = (double)(value_83 >> 2) * 0.25 + amount_2 + 0.125 + -64.0;
                                amount_5 = (double)(value_83 & 3) * 0.25 + amount_3 + 0.125 + -64.0;
                                value_84 -= (amount_5 * amount_5 + amount_4 * amount_4 > 4032.25) - 1;
                                ++value_83;
                            }
                            value_85 = 3LL * *(uint8 *)(value_82 + value_81++);
                            *(uint8 *)value_80 = (value_84 * (uint32)AT(uint8, value_77, value_85)) >> 4;
                            AT(uint8, value_80, 1) = (value_84 * (uint32) * (uint8 *)(value_77 + value_85 + 1)) >> 4;
                            AT(uint8, value_80, 2) = (value_84 * (uint32) * (uint8 *)(value_77 + value_85 + 2)) >> 4;
                            AT(uint8, value_80, 3) = (uint32)(255 * value_84) >> 4;
                            value_80 += 4LL;
                        }
                    } else {
                        memcpy((uint128 *)value_80, (char *)(page_buffer_2 + value_79 + 4 * *pointer_2 * (uint32)value_78),
                               4 * (uint32)*pointer_2);
                        vector_2 = (Vec128)block_240b70;
                        vector_1 = (Vec128)0x4530000043300000uLL;
                    }
                    LOW16(value_35) = pointer_2[1];
                    ++value_78;
                }
                goto LABEL_198;
            }
            return (int64)value_119[0];
        }
        value_38 = i - 1939000000;
        if (i - 1939000000 <= 0xF423F) {
            value_119[0] = 0;
            if (i == 1939000000)
                return (int64)value_119[0];
            current_phone_browser_shared_data = phone_browser_shared_data;
            if (!phone_browser_shared_data)
                return (int64)value_119[0];
            if ((uint32)browser_drawn_page_key != value_38)
                return (int64)value_119[0];
            wide_2 = AT(uint128, phone_browser_shared_data, 4112);
            wide_1 = AT(uint128, phone_browser_shared_data, 4096);
            wide_4 = AT(uint128, phone_browser_shared_data, 4144);
            wide_3 = AT(uint128, phone_browser_shared_data, 4128);
            *(uint128 *)((char *)buffer_1 + 12) = AT(uint128, phone_browser_shared_data, 4156);
            wide_7 = wide_3;
            buffer_1[0] = wide_4;
            wide_5 = wide_1;
            wide_6 = wide_2;
            if (!is_valid_picture_header(&wide_5, AT(uint32, phone_browser_shared_data, 16)))
                return (int64)value_119[0];
            value_39 = HIGH16(wide_6);
            LOW32(value_114) = WORD6(wide_6);
            value_118 = WORD6(wide_6);
            HIGH32(value_114) = HIGH16(wide_6);
            value_40 = game_92E1900(1, 1, &value_114, 0, 0, 0);
            if (!value_40)
                return (int64)value_119[0];
            pointer_4 = (Vec256 *)value_40;
            value_41 = AT(uint64, value_40, 56);
            if (!value_41 || (pointer_5 = *(uint128 **)(value_41 + 24)) == 0 || *(uint32 *)value_41 != (uint32)value_118 ||
                AT(uint32, value_41, 4) != value_39 || (value_117 = AT(uint64, value_41, 8), value_117 < (uint32)(4 * value_118))) {
                value_37 = pointer_4->m256i_i64[0];
                goto LABEL_128;
            }
            pointer_12 = pointer_4;
            value_42 = value_39;
            value_43 = 0;
            current_phone_browser_shared_data_2 = phone_browser_shared_data;
            value_116 = phone_browser_shared_data + 0x2000;
            LOW32(value_115) = wide_7;
            value_118 = (uint32)(4 * value_118);
            while (value_42-- != 0) {
                memcpy(pointer_5, (char *)(value_116 + value_43), value_118);
                pointer_5 = (uint128 *)((char *)pointer_5 + value_117);
                value_43 += value_115;
            }
            value_93 = AT(uint32, current_phone_browser_shared_data_2, 4120);
            if (value_93 == DWORD2(wide_6))
                AT(uint32, current_phone_browser_shared_data, 24) = value_93;
            if ((uint32)browser_drawn_page_key == value_38)
                long_2fe5c8 = (int64)pointer_12;
            pointer_7 = pointer_12;
        LABEL_101:
            value_119[0] = (volatile int32 *)pointer_7;
            return (int64)value_119[0];
        }
        if (i - 1940000000 <= 0xF423F) {
            if ((*(uint64 *)0x9200000800))
                pointer_6 = (uint64 *)((*(uint64 *)0x9200000800) + 14848LL);
            else
                pointer_6 = 0;
            value_46 = i >= 0x73A9AE20;
            if (picture_loader_shared)
                value_47 = picture_loader_shared + 28LL * (i >= 0x73A9AE20) + 4120;
            else
                value_47 = 0;
            value_119[0] = 0;
            if (!pointer_6 || *pointer_6 != 0x3147504858464748LL || !value_47)
                return (int64)value_119[0];
            value_48 = i - 1940500000;
            value_49 = i >= 0x73A9AE20;
            if (i < 0x73A9AE20)
                value_48 = i - 1940000000;
            if (value_48 != *((uint32 *)pointer_6 + value_49 + 114))
                return (int64)value_119[0];
            value_50 = 0;
            if (!((AT(uint32, value_47, 12) == 0) | AT(uint32, value_47, 12) & 1)) {
                value_51 = AT(uint16, value_47, 16);
                if (AT(uint16, value_47, 16)) {
                    value_52 = AT(uint16, value_47, 18);
                    if ((uint16)value_51 < 0x801u && (uint16)(value_52 - 1) < 0x800u) {
                        LOW8(value_50) = i < 0x73A9AE20;
                        if (4 * value_52 * value_51 <= ((value_50 << 19) | 0x50000u)) {
                            pointer_8 = pointer_6 + 55;
                            if (*((uint8 *)pointer_6 + value_49 + 454) == *((uint8 *)pointer_6 + value_49 + 450))
                                pointer_8 = pointer_6 + 37;
                            if (AT(uint32, value_47, 8) == *((uint32 *)pointer_8 + value_49)) {
                                LOW32(value_115) = AT(uint32, value_47, 12);
                                value_53 = AT(uint16, value_47, 16);
                                value_54 = AT(uint16, value_47, 18);
                                LOW32(value_116) = AT(uint32, value_47, 8);
                                value_118 = value_53;
                                *(uint64 *)&wide_5 = JOIN64(value_54, value_53);
                                LOW32(value_117) = value_54;
                                value_55 = game_92E1900(1, 1, &wide_5, 0, 0, 0);
                                if (!value_55)
                                    return (int64)value_119[0];
                                value_33 = (volatile int32 *)value_55;
                                value_56 = AT(uint64, value_55, 56);
                                if (!value_56 || (pointer_12 = *(Vec256 **)(value_56 + 24)) == 0 ||
                                    *(uint32 *)value_56 != (uint32)value_118 || AT(uint32, value_56, 4) != (uint32)value_117 ||
                                    (current_phone_browser_shared_data_2 = AT(uint64, value_56, 8),
                                     current_phone_browser_shared_data_2 < (uint32)(4 * value_118)) ||
                                    (value_113 = current_phone_browser_shared_data_2 * (uint32)value_117,
                                     AT(uint64, value_56, 16) < value_113)) {
                                    call_object_method_24(value_33);
                                    return (int64)value_119[0];
                                }
                                if (is_shared_video_frame_valid(value_46))
                                    select_video_frame_2 = select_video_frame();
                                else
                                    select_video_frame_2 = -2;
                                select_video_frame_3 = select_video_frame_2;
                                header_hue_shift = get_header_hue_shift(value_116);
                                if (select_video_frame_3 < 0) {
                                    if (select_video_frame_3 == -1)
                                        memset(pointer_12, 0, value_113);
                                    else
                                        render_header_picture(value_46, pointer_12, current_phone_browser_shared_data_2, value_118,
                                                              value_117, value_116);
                                } else {
                                    convert_video_frame_to_rgba(value_46, select_video_frame_3, pointer_12,
                                                                current_phone_browser_shared_data_2, header_hue_shift);
                                }
                                if (AT(uint32, value_47, 12) == (uint32)value_115 || !(uint32)find_theme_of_picture(value_46, value_116)) {
                                    value_111 = 0;
                                    if (AT(uint32, value_47, 12) == (uint32)value_115)
                                        value_111 = value_115;
                                    *(uint32 *)(picture_loader_shared + 20 * value_49 + 40) = value_111;
                                    atomic_increment(value_33 + 2);
                                    value_112 = atomic_exchange(&pointer_6[value_49 + 22], value_33);
                                    if (value_112)
                                        call_object_method_24(value_112);
                                    write_log_line("hp: slot %d image %x %ux%u pitch %u", value_46, (uint32)value_33, value_118, value_117,
                                                   current_phone_browser_shared_data_2);
                                    goto LABEL_198;
                                }
                                call_object_method_24(value_33);
                            }
                        }
                    }
                }
            }
            *((uint8 *)pointer_6 + value_49 + 452) = 1;
            return (int64)value_119[0];
        }
        value_44 = i - 1943000000;
        if (i - 1943000000 <= 0x7F) {
            current_outfit_pack_data = outfit_pack_data;
            if (outfit_pack_data != atomic_exchange(&pictures_long_2fe9e0, outfit_pack_data)) {
                for (j = 0; j != 128; ++j)
                    atomic_exchange(&picture_texture_slots[j], 0);
            }
            pointer_7 = (Vec256 *)picture_texture_slots[value_44];
            if (pointer_7) {
                atomic_increment(&pointer_7->m256i_i32[2]);
                goto LABEL_101;
            }
            if (current_outfit_pack_data) {
                if (AT(uint32, current_outfit_pack_data, 4) > (uint32)value_44 && outfit_pack_block_states[value_44] == 2 &&
                    *(uint32 *)(current_outfit_pack_data + 16 * value_44 + 28) == -65535) {
                    value_62 = *(uint32 *)(current_outfit_pack_data + 16 * value_44 + 20);
                    value_63 = *(uint16 *)(current_outfit_pack_data + value_62 + 24);
                    if (value_63 * *(uint16 *)(current_outfit_pack_data + value_62 + 26) + 1052 ==
                        *(uint32 *)(current_outfit_pack_data + 16 * value_44 + 24)) {
                        value_64 = 0;
                        *(uint64 *)&wide_5 = JOIN64(*(uint16 *)(current_outfit_pack_data + value_62 + 26), value_63);
                        value_65 = game_92E1900(1, 1, &wide_5, 0, 0, 0);
                        if (value_65) {
                            pointer_10 = *(uint32 **)(value_65 + 56);
                            value_66 = (volatile int32 *)value_65;
                            if (pointer_10 && (value_67 = *((uint64 *)pointer_10 + 3)) != 0 &&
                                (value_68 = value_62 + current_outfit_pack_data, value_69 = *pointer_10,
                                 (uint32)value_69 == AT(uint16, value_68, 24)) &&
                                (value_70 = pointer_10[1], value_71 = AT(uint16, value_68, 26), value_72 = *((uint64 *)pointer_10 + 1),
                                 (uint32)value_70 == (uint32)value_71 && value_72 >= 4 * value_69) &&
                                *((uint64 *)pointer_10 + 2) >= value_72 * value_71) {
                                value_109 = value_68 + 1052;
                                for (k = 0; k != value_70; ++k) {
                                    for (m = 0; value_69 != m; ++m)
                                        *(uint32 *)(value_67 + 4 * m) = *(uint32 *)(value_68 + 4LL * AT(uint8, value_109, m) + 28);
                                    value_109 += value_69;
                                    value_67 += value_72;
                                }
                                if (!atomic_compare_exchange(&picture_texture_slots[value_44], value_66, 0))
                                    atomic_increment(value_66 + 2);
                                value_64 = value_66;
                            } else {
                                (*(void (**)(volatile int32 *))(*(uint64 *)value_66 + 24LL))(value_66);
                                value_64 = 0;
                            }
                        }
                        value_119[0] = value_64;
                        return (int64)value_119[0];
                    }
                }
            }
        LABEL_201:
            value_119[0] = 0;
            return (int64)value_119[0];
        }
        if (i - 1941000000 <= 0xF423F) {
            current_shared_helper_state = shared_helper_state;
            if (shared_helper_state) {
                value_45 = i & 0x1F;
                value_15 = *(uint64 *)(shared_helper_state + 8 * value_45 + 601168);
                if (!value_15) {
                    value_114 = 0x4000000040LL;
                    value_90 = *(uint32 *)(shared_helper_state + 4 * value_45 + 601424);
                    value_15 = game_92E1900(1, 1, &value_114, 0, 0, 0);
                    icon_pixels = (char *)get_icon_pixels(value_15, (uint64 *)&wide_5);
                    if (!icon_pixels) {
                        if (value_15)
                            call_object_method_24(value_15);
                        goto LABEL_201;
                    }
                    value_91 = i & 0x1F;
                    copy_icon_to_texture(icon_pixels, wide_5, value_91);
                    *(uint32 *)(current_shared_helper_state + 4 * value_45 + 601552) = value_90;
                    value_92 =
                        atomic_compare_exchange((volatile int64 *)(current_shared_helper_state + 8 * value_45 + 601168), value_15, 0);
                    if (value_92) {
                        value_98 = value_92;
                        call_object_method_24(value_15);
                        value_15 = value_98;
                    } else {
                        write_log_line("v2g list: image %d", value_91);
                    }
                }
                if (value_15)
                    goto LABEL_98;
            }
            goto LABEL_61;
        }
        value_57 = i - 1942000000;
        if (i - 1942000000 <= 0xF423F) {
            value_119[0] = 0;
            value_58 = long_2fe9e8;
            if (long_2fe9e8) {
                value_59 = 16424 * (i & 3);
                if (!atomic_exchange((volatile int32 *)(long_2fe9e8 + value_59 + 936), 1)) {
                    pointer_9 = (uint32 *)(value_58 + value_59 + 936);
                    value_60 = *(uint32 *)(value_58 + value_59 + 944);
                    if (value_60) {
                        value_61 = pointer_9[1];
                        if (value_61) {
                            if (value_61 == value_57)
                                create_atlas_texture(value_119, 0, value_60, pointer_9[3], (int64)(pointer_9 + 4),
                                                     4 * pointer_9[3] * value_60);
                        }
                    }
                    *pointer_9 = 0;
                }
            }
            return (int64)value_119[0];
        }
        if (i - 1944000000 <= 0xF423F) {
            value_73 = i & 0x1F;
            if (value_73 <= 0x15 && (uint32)(i - 1944000000) >> 5 == emote_wheel_picture_set) {
                get_panel_preset_size(value_73, &wide_5, (int *)&value_114);
                value_74 = i & 0x1F;
                value_75 = (volatile int32 *)emote_wheel_textures[value_74];
                if (!value_75) {
                    value_76 = &emote_wheel_textures[value_74];
                    create_atlas_texture(value_119, value_76, wide_5, value_114, 0, 0);
                    value_75 = (volatile int32 *)*value_76;
                    if (!value_119[0] || value_119[0] == value_75)
                        return (int64)value_119[0];
                    call_object_method_24((int64)value_119[0]);
                }
                atomic_increment(value_75 + 2);
            } else {
                value_75 = 0;
            }
            value_119[0] = value_75;
            return (int64)value_119[0];
        }
        if (i - 1936800000 <= 0x1869F) {
            value_86 = i & 7;
            if (value_86 <= 4 && (uint32)(i - 1936800000) >> 3 == overlay_picture_set) {
                value_87 = i & 7;
                value_15 = overlay_atlas_textures[(uint32)value_87];
                if (!value_15) {
                    value_88 = data_2c0c50[2 * value_87];
                    value_89 = data_2c0c50[2 * value_87 + 1];
                    value_118 = data_2c0c50[2 * value_87];
                    value_115 = value_89;
                    create_atlas_texture(value_119, &overlay_atlas_textures[(uint32)value_87], value_88, value_89, 0, 0);
                    value_15 = overlay_atlas_textures[value_87];
                    if (!value_119[0])
                        return (int64)value_119[0];
                    if (value_119[0] == (volatile int32 *)value_15) {
                        if (value_86 <= 2) {
                            value_104 = 0;
                            value_105 = AT(uint64, value_15, 56);
                            value_117 = AT(uint64, value_105, 24);
                            *(float *)&value_116 = (float)(int)value_118;
                            while (value_104 != value_115) {
                                value_106 = 255;
                                if (value_86 == 1)
                                    value_106 = value_104;
                                for (n = 0; value_118 != n; ++n) {
                                    value_107 = 0xFFFFFF;
                                    if (value_86 == 2)
                                        value_107 = swap_bytes32(convert_hsv_to_rgb(
                                                        (float)((float)((float)(int)n + 0.5) * 360.0) / *(float *)&value_116, 1.0, 1.0)) >>
                                                    8;
                                    value_108 = value_106;
                                    if (!value_86)
                                        value_108 = n;
                                    *(uint32 *)(value_117 + value_104 * AT(uint64, value_105, 8) + 4 * n) = value_107 | (value_108 << 24);
                                }
                                ++value_104;
                            }
                        }
                        return (int64)value_119[0];
                    }
                    call_object_method_24((int64)value_119[0]);
                }
            LABEL_98:
                atomic_increment((volatile int32 *)(value_15 + 8));
                goto LABEL_62;
            }
            goto LABEL_61;
        }
        value_94 = i - 1936745590;
        if (i - 1936745590 <= 2) {
            *(uint64 *)&wide_5 = 0x16800000280LL;
            value_95 = game_92E1900(1, 1, &wide_5, 0, 0, 0);
            if (value_95) {
                value_33 = (volatile int32 *)value_95;
                value_96 = AT(uint64, value_95, 56);
                if (!value_96) {
                    value_119[0] = 0;
                LABEL_59:
                    value_37 = *(uint64 *)value_33;
                    pointer_4 = (Vec256 *)value_33;
                LABEL_128:
                    (*(void (**)(Vec256 *))(value_37 + 24))(pointer_4);
                    return (int64)value_119[0];
                }
                value_97 = AT(uint64, value_96, 8);
                screen_texture_buffer = AT(uint64, value_96, 24);
                value_119[0] = 0;
                if (!screen_texture_buffer || *(uint32 *)value_96 != 640 || AT(uint32, value_96, 4) != 360 || value_97 < 0xA00)
                    goto LABEL_59;
                fill_black_screen_buffer(screen_texture_buffer, value_97);
                if (!atomic_compare_exchange(&screen_texture_buffers[value_94], value_33, 0))
                    atomic_increment(value_33 + 2);
                write_log_line("tvt: frame image %u %x pitch %u", value_94, (uint32)value_33, value_97);
            LABEL_198:
                value_119[0] = value_33;
                return (int64)value_119[0];
            }
            goto LABEL_201;
        }
        if (value_29 < 0xFFFFFFFFFFF0BDC0LL && value_94 < 0xFFFFFFFFFFFFFFFELL)
            goto LABEL_20;
        value_99 = (i - 1937000000) / 0x186A0;
        value_116 = 0;
        if (i - 1937000000 >= 0xF4240)
            value_99 = 0;
        *(uint64 *)&wide_5 = 0;
        value_115 = value_99;
        if (value_94 <= 0xFFFFFFFFFFFFFFFDLL) {
            get_media_frame_info(value_115, &wide_5);
            value_116 = wide_5;
        }
        value_118 = 0;
        value_114 = 0x8000000080LL;
        value_100 = game_92E1900(1, 1, &value_114, 0, 0, 0);
        if (!value_100) {
            value_101 = 0;
            value_117 = 0;
            goto LABEL_223;
        }
        value_101 = (volatile int32 *)value_100;
        value_102 = AT(uint64, value_100, 56);
        if (value_102) {
            value_103 = AT(uint64, value_102, 24);
            value_118 = AT(uint64, value_102, 8);
            value_117 = value_103;
            if (value_103) {
                if (*(uint32 *)value_102 == 128 && AT(uint32, value_102, 4) == 128 && value_118 >= 0x200 &&
                    AT(uint64, value_102, 16) >= value_118 << 7) {
                    if (value_116) {
                        pointer_11 = (uint128 *)value_117;
                        for (ii = 0; ii != 0x10000; ii += 512) {
                            memcpy(pointer_11, (char *)(value_116 + ii), 0x200u);
                            pointer_11 = (uint128 *)((char *)pointer_11 + value_118);
                        }
                    } else {
                        decode_indexed_picture(value_117, value_118, i == 1936745589 || (uint32)value_115 != 0);
                    }
                    if (value_94 > 0xFFFFFFFFFFFFFFFDLL) {
                        current_art_load_pending_two = &art_load_pending_two;
                        if (i == 1936745589)
                            current_art_load_pending_two = &art_load_pending_one;
                        goto LABEL_254;
                    }
                    value_110 = 80LL * (uint32)value_115;
                    if (i - 1937000000 - (uint32)(100000 * value_115) == *(uint32 *)((char *)&art_load_slots + value_110 + 32)) {
                        current_art_load_pending_two = (volatile int64 *)((char *)&art_load_slots + value_110);
                    LABEL_254:
                        if (!atomic_compare_exchange(current_art_load_pending_two, value_101, 0))
                            atomic_increment(value_101 + 2);
                    }
                LABEL_223:
                    write_log_line("cimg %u image %x data %x pitch %u", i, (uint32)value_101, value_117, value_118);
                    value_119[0] = value_101;
                    return (int64)value_119[0];
                }
            LABEL_222:
                (*(void (**)(volatile int32 *))(*(uint64 *)value_101 + 24LL))(value_101);
                value_101 = 0;
                goto LABEL_223;
            }
        } else {
            value_118 = 0;
        }
        value_117 = 0;
        goto LABEL_222;
    }
LABEL_20:
    for (arg_3 = 0; arg_3 != 18; ++arg_3) {
        LOW8(arg_4) = AT(uint8, value_3, arg_3);
        if ((uint8)arg_4 != ((char *)&aImg0583927178)[arg_3])
            return original_image_draw(arg_1, arg_2, pointer_1, arg_3, arg_4, arg_5);
    }
    if (AT(uint8, value_3, 18))
        return original_image_draw(arg_1, arg_2, pointer_1, arg_3, arg_4, arg_5);
    value_11 = AT(uint64, arg_1, 16);
    value_12 = (*(uint64 *)GAME_DAFABB0);
    value_13 = (*(uint64 *)GAME_DAFABB4);
    value_10 = 0;
    write_log_line("blur image %dx%d mgr %x", (*(uint64 *)GAME_DAFABB0), (*(uint64 *)GAME_DAFABB4), value_11);
    if (value_13 > 0x2000 || value_12 > 0x2000 || !value_11 || value_12 <= 0 || value_13 <= 0)
        return value_10;
    *(float *)&amount_1 = (float)value_12;
    *((float *)&amount_1 + 1) = (float)value_13;
    return game_90F0E10(value_11, 0, 3711040118LL, AT(uint32, arg_2, 16), 0x3FFFFF, 0, 0.0, amount_1);
}
#endif

// Probably: searches a game table for an entry of one type and returns its object.
uint64 *find_named_asset_entry(int64 arg_1, uint64 *pointer_1, int64 arg_2) {
    int64 game_global_pointer, value_1, game_global_pointer_2, game_global_pointer_3, game_global_pointer_4, game_global_pointer_5,
        is_valid_2, value_6, value_7, value_8, value_9, value_10, value_11, value_12;
    uint64 value_2, value_3;
    int value_4, value_5;
    uint64 *result;
    uint64 *pointer_2;
    uint64 *is_valid;
    uint64 *pointer_3;

    game_global_pointer = read_game_global_pointer(GAME_C753328);
    value_1 = *(uint64 *)(arg_1 - 408);
    game_global_pointer_2 = game_global_pointer;
    game_global_pointer_3 = read_game_global_pointer(GAME_E946320);
    value_2 = 4096;
    game_global_pointer_4 = game_global_pointer_2;
    if ((*(uint64 *)GAME_C753324) < 0x1000u)
        value_2 = (*(uint64 *)GAME_C753324);
    result = 0;
    value_3 = 0;
    game_global_pointer_5 = 0;
    while (game_global_pointer_2) {
        if (value_3 >= value_2 || game_global_pointer_5) {
            if (!game_global_pointer_5)
                return 0;
            value_4 = AT(uint32, game_global_pointer_5, 16);
            if (value_4 >= 0 || ((uint8)is_valid_pointer(value_1) & (game_global_pointer_3 != 0)) != 1)
                return 0;
            value_5 = (uint16)((uint32)value_4 >> 4);
            LOW8(value_5) = 56;
            pointer_2 = (uint64 *)_bzhi_u64(
                *(uint64 *)(*(uint64 *)(value_1 + ((uint8)(value_4 & 0xF) << 6) + 5544) +
                            (uint16)((uint32)value_4 >> 4) * (uint64) * (uint32 *)(value_1 + ((uint8)(value_4 & 0xF) << 6) + 5556)),
                value_5);
            is_valid = (uint32)is_valid_pointer(pointer_2) ? (uint64 *)*pointer_2 : 0LL;
            is_valid_2 = (uint32)is_valid_pointer(is_valid) ? is_valid[10] : 0LL;
            if (!(uint32)is_valid_pointer(is_valid_2) || is_valid[2] != 0x2C8CD7BD1508EAF5LL)
                return 0;
            value_6 = is_valid[11];
            value_7 = 8;
            result = 0;
            while (value_7 != 88) {
                value_8 = *(uint64 *)(value_6 + (uint32)(8 * *(uint32 *)&a3_0[value_7 - 8]));
                if (value_8 != *(uint32 *)&a3_0[value_7 - 4] ||
                    *(uint64 *)(AT(uint64, is_valid_2, 232) + value_8) != *(uint64 *)&a3_0[value_7])
                    return result;
                *(uint64 *)(arg_2 + value_7 - 8) = value_8;
                AT(uint64, arg_2, value_7) = is_valid_2;
                value_7 += 16;
            }
            value_9 = 0;
            value_10 = 0;
            *pointer_1 = 0;
            value_11 = (*(uint64 *)GAME_E946328);
            pointer_3 = pointer_2;
            while (value_11 != value_10) {
                value_12 = *(uint64 *)(game_global_pointer_3 + 8 * value_10);
                if (value_12 && AT(uint32, value_12, 848) == AT(uint32, game_global_pointer_5, 12)) {
                    value_9 = *(uint64 *)(game_global_pointer_3 + 8 * value_10);
                    *pointer_1 = value_12;
                }
                ++value_10;
            }
            if (!value_9)
                return 0;
            return pointer_3;
        }
        game_global_pointer_5 = 0;
        if (AT(uint32, game_global_pointer_4, 4) == 1194158315)
            game_global_pointer_5 = game_global_pointer_4;
        ++value_3;
        game_global_pointer_4 += 24;
    }
    return result;
}

// Probably: returns a shared 1360-byte block, set up on first use.
uint64 *get_picture_shared_block(void) {
    Vec256 *pointer_1;

    if ((*(uint64 *)0x9200000800))
        pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 20480LL);
    else
        pointer_1 = (Vec256 *)long_2e23d0;
    if (pointer_1->m256i_i64[0] != 0x3256504858464700LL) {
        memset(pointer_1, 0, 0x550u);
        pointer_1->m256i_i64[0] = 0x3256504858464700LL;
    }
    return pointer_1->m256i_i64;
}

// Probably: tests a bit of an override mask, else checks whether the picture is available.
int64 is_picture_feature_enabled(char arg_1) {
    if (header_picture_index)
        return ((uint32)pictures_int_2f52fc >> arg_1) & 1;
    else
        return is_picture_slot_available(arg_1);
}

// Returns the pixel data of a 64 by 64 image and its pitch.
int64 get_icon_pixels(int64 arg_1, uint64 *pointer_1) {
    int64 value_1, result;
    uint64 value_2;

    if (!arg_1 || (value_1 = AT(uint64, arg_1, 56)) == 0) {
        *pointer_1 = 0;
        return 0;
    }
    value_2 = AT(uint64, value_1, 8);
    result = AT(uint64, value_1, 24);
    *pointer_1 = value_2;
    if (!result || *(uint32 *)value_1 != 64 || AT(uint32, value_1, 4) != 64 || value_2 < 0x100)
        return 0;
    if (AT(uint64, value_1, 16) < value_2 << 6)
        return 0;
    return result;
}

// Creates a tinted sprite that holds a game image in several loaders.
void create_emblem_sprite(int64 row_alpha) {
    uint32 shifted_accent_color;
    Vec128 vector_1, vector_2, vector_3;
    uint64 i;
    double amount_1, amount_2;
    int64 j;
    Vec256 *pointer_1;
    uint8 *text;
    uint8 buffer_1[384];

    if ((*(uint64 *)0x9200000800))
        pointer_1 = (Vec256 *)((*(uint64 *)0x9200000800) + 0x8000LL);
    else
        pointer_1 = 0;
    if (is_flash_menu_ready && pointer_1 &&
        (pointer_1->m256i_i64[0] != 0x324C5254434D5047LL || pointer_1->m256i_i64[1] != (*(uint64 *)0x9200001008))) {
        memset(pointer_1, 0, 0xAF8u);
        shifted_accent_color = get_shifted_accent_color(36);
        vector_1.m128d_f64[0] = 255.0;
        vector_1.m128d_f64[1] = 255.0;
        vector_2 = (Vec128)v_psrld((Vec128)shifted_accent_color, 16);
        HIGH32(vector_2.m128d_f64[0]) = BYTE1(shifted_accent_color);
        vector_3 = v_divpd(v_cvtdq2pd(vector_2), vector_1);
        amount_2 = (double)(uint8)shifted_accent_color / 255.0;
        clear_flash_value((int64)&pointer_1[3].m256i_i64[2]);
        if ((uint8)game_214F9B0(row_alpha, &pointer_1[3].m256i_u64[2], "flash.display.Sprite", 0, 0, 0)) {
            invoke_flash_method(row_alpha, 0x9200001018LL, "addChild", (int64)&pointer_1[3].m256i_i64[2], 1u);
            text = buffer_1;
            for (i = 0; i != 8; ++i) {
                if (i > 2) {
                    amount_1 = 1.0;
                    if (i != 3)
                        amount_1 = 0.0;
                } else {
                    amount_1 = vector_3.m128d_f64[i];
                }
                set_flash_number(text, amount_1);
                text += 48;
            }
            clear_flash_value((int64)&pointer_1[9].m256i_i64[2]);
            clear_flash_value((int64)&pointer_1[6].m256i_i64[2]);
            if ((uint8)game_214F9B0(row_alpha, &pointer_1[9].m256i_u64[2], "flash.geom.ColorTransform", buffer_1, 8, 0) &&
                (uint32)get_flash_member(row_alpha, (int64)&pointer_1[3].m256i_i64[2], "transform", (int64)&pointer_1[6].m256i_i64[2])) {
                set_flash_member(row_alpha, (int64)&pointer_1[6].m256i_i64[2], "colorTransform", (int64)&pointer_1[9].m256i_i64[2]);
            }
            create_url_request(row_alpha, (int64)&pointer_1->m256i_i64[2], "img://8486224716504694811/-745006630");
            for (j = 50; j != 278; j += 6) {
                if ((uint32)create_flash_object(row_alpha, (int64)&pointer_1->m256i_i64[j], "flash.display.Loader")) {
                    set_flash_property(row_alpha, (int64)&pointer_1->m256i_i64[j], "visible", 2u, 0);
                    invoke_flash_method(row_alpha, (int64)&pointer_1[3].m256i_i64[2], "addChild", (int64)&pointer_1->m256i_i64[j], 1u);
                }
            }
            pointer_1->m256i_i64[1] = (*(uint64 *)0x9200001008);
            pointer_1->m256i_i64[0] = 0x324C5254434D5047LL;
        }
    }
}

// Returns the scale that fits a stored picture size into a box, at most 1.
double get_picture_fit_scale(int arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3;

    vector_3 = v_divpd(v_cvtdq2pd((Vec128)v_pmovzxwd((Vec128)data_2bf2e0[arg_1])), v_unpcklpd(vector_1, vector_2));
    return min_double(min_double(vector_3.m128d_f64[0], v_shufpd(vector_3, vector_3, 1).m128d_f64[0]), 1.0);
}

// ============================================================================
//  Loading Slots
// ============================================================================

// Returns a named picture from the data file when it is ready.
int64 get_loaded_texture(int64 text) {
    int64 value_1, data_file_entry, current_outfit_pack_data, data_file_entry_2;
    int buffer_1[9];

    value_1 = 0;
    data_file_entry = get_data_file_entry(text, 0, buffer_1);
    if (data_file_entry) {
        current_outfit_pack_data = outfit_pack_data;
        data_file_entry_2 = data_file_entry;
        value_1 = 0;
        if (*(uint32 *)(current_outfit_pack_data + 16LL * (int)find_data_entry_index(text) + 28) == -65535)
            return data_file_entry_2;
    }
    return value_1;
}

// Returns whether either source has a picture for the slot.
int64 is_picture_slot_available(int64 arg_1) {
    if ((uint32)is_helper_picture_ready(arg_1))
        return 1;
    else
        return is_header_picture_usable(arg_1);
}

// Maps a catalog id to the index of its loaded model.
int64 get_loaded_model_index(uint32 arg_1) {
    int64 result, i;
    int value_1;
    uint32 *pointer_1;

    result = -1;
    if (arg_1 <= 0x6E) {
        value_1 = *(uint32 *)&data_26f930[28 * arg_1 + 8];
        if (value_1) {
            pointer_1 = &pictures_data_2842b0;
            for (i = 0; i != 112; ++i) {
                if (*pointer_1 == value_1)
                    return *(uint64 *)(long_2d1738 + 8 * i) == 0 ? -1 : (uint32)i;
                ++pointer_1;
            }
        }
    }
    return result;
}

// Returns the buffer of one of the picture slots.
int64 get_picture_slot_buffer(int arg_1) {
    int64 result;

    if (arg_1 == 2)
        return long_2fe590;
    if (!arg_1)
        return get_helper_picture_buffer();
    result = picture_slot_memory;
    if (!picture_slot_memory)
        return 0;
    if (arg_1 != 1)
        return picture_slot_memory + 152LL * arg_1 + 143056;
    return result;
}

// Loads, shows and unloads pictures in a pool of Flash loader slots.
char update_picture_loaders(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2, i, value_11;
    int64 value_3, value_4, row_alpha, value_5, text, value_6, value_7, value_8, text_2, value_9, is_helper_picture_ready_2, value_12,
        theme_opacity, row_alpha_2;
    int64 text_3, value_16, value_17, value_22, value_24, value_26, value_28, value_31, value_33, value_35, value_37, texture_data_buffer,
        value_46, current_menu_panel_width;
    int64 value_53, value_54, value_55, value_56, value_59, text_4, value_60, value_61, row_alpha_3, value_63, value_64, value_67, value_68,
        value_69;
    int64 row_alpha_4, value_71;
    int is_picture_slot_available_2, value_10, is_header_picture_usable_2, value_13, is_theme_effect_enabled_2, header_hue_shift, value_19,
        theme, value_25, value_27, theme_picture_id, value_30, theme_2, value_34;
    int theme_3, theme_4, value_36, theme_5, value_38, value_39, value_48, theme_picture_id_2, visible_row_height_count, active_theme_id,
        is_video_header_enabled_2, selected_theme_id, selected_theme_id_2, value_57;
    int value_58, active_theme_id_2, value_66, current_header_picture_index, value_72;
    double amount_1, row_top_position, drawn_row_count, amount_2, scale_to_screen_pixels_2, scale_to_screen_pixels_3, amount_3, amount_4,
        amount_5, amount_6, amount_7, amount_8, amount_9, scale_to_screen_pixels_4;
    double scale_to_screen_pixels_5, amount_10, row_top_position_2, amount_11, amount_12, amount_13, scale_to_screen_pixels_6,
        scale_to_screen_pixels_7, scale_to_screen_pixels_8, drawn_row_count_2;
    int64 value_14;
    bool value_15, value_50;
    uint32 value_18, j, value_29, value_32, value_40, value_44, value_45, value_47, value_49, value_52, value_62, value_65,
        select_video_frame_2;
    char value_20, value_21, value_23, value_41;
    uint8 value_42;
    int value_43, value_51, value_70;
    int64 theme_6;
    Vec128 vector_1, current_screen_stage_height;
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    int *pointer_7;
    uint32 *current_picture_slot_textures;
    double *current_screen_stage_width;
    uint64 *pointer_8;
    uint64 *pointer_9;
    uint64 *pointer_10;
    uint64 *pointer_11;
    uint64 *pointer_12;
    uint64 *pointer_13;
    uint64 *pointer_14;

    value_70 = arg_2;
    pointer_1 = (uint64 *)(*(uint64 *)0x9200000800);
    if ((*(uint64 *)0x9200000800))
        pointer_2 = (uint64 *)((*(uint64 *)0x9200000800) + 14848LL);
    else
        pointer_2 = 0;
    advance_loader_texture_budget();
    LOW8(pointer_3) = pointer_2 != 0;
    if (pointer_2 != 0 && pointer_1 != 0) {
        LOW8(pointer_3) = 71;
        if (*pointer_1 == 0x314E4F4349584647LL) {
            value_1 = pointer_1[1];
            if (value_1 == (*(uint64 *)0x9200001008)) {
                value_2 = *pointer_2;
                row_alpha_4 = arg_1;
                pointer_13 = pointer_1;
                pointer_14 = pointer_2;
                if (JOIN128(pointer_2[1], value_2) != JOIN128(value_1, 0x3147504858464748LL)) {
                    for (i = 0; value_2 == 0x3147504858464748LL && i < 2; ++i) {
                        value_3 = pointer_2[i + 20];
                        if (value_3)
                            call_object_method_24(value_3);
                        if (pointer_2[i + 22])
                            call_object_method_24(pointer_2[i + 22]);
                        value_4 = pointer_2[i + 53];
                        if (value_4)
                            call_object_method_24(value_4);
                        value_2 = *pointer_2;
                    }
                    memset(pointer_2, 0, 0x1D0u);
                    append_string((uint8 *)pointer_2 + 272, "img://0/0");
                    if ((uint32)create_url_request(row_alpha_4, (int64)(pointer_2 + 2), (int64)(pointer_2 + 34))) {
                        row_alpha = row_alpha_4;
                        value_5 = 0;
                        text = (int64)(pointer_14 + 8);
                        value_6 = (int64)(pointer_13 + 68);
                        value_68 = (int64)(pointer_13 + 74);
                        while (value_5 != 2) {
                            if ((uint32)create_flash_object(row_alpha, text, "flash.display.Loader")) {
                                set_flash_property(row_alpha, text, "visible", 2u, 0);
                                value_7 = value_68;
                                if (!value_5)
                                    value_7 = value_6;
                                invoke_flash_method(row_alpha, value_7, "addChild", text, 1u);
                            } else {
                                AT(uint32, text, 24) = 0;
                            }
                            ++value_5;
                            text += 48;
                        }
                    }
                    pointer_2 = pointer_14;
                    pointer_14[1] = (*(uint64 *)0x9200001008);
                    *pointer_2 = 0x3147504858464748LL;
                    write_log_line("hp: loaders %d %d", *((uint32 *)pointer_2 + 22) != 0, *((uint32 *)pointer_2 + 34) != 0);
                    pointer_1 = pointer_13;
                }
                pointer_4 = pointer_2 + 41;
                value_8 = 0;
                pointer_5 = pointer_1 + 74;
                pointer_6 = pointer_1 + 68;
                text_2 = (int64)pointer_4;
                pointer_12 = pointer_4;
                value_68 = (int64)pointer_5;
                while (value_8 != 2) {
                    if (!AT(uint32, text_2, 24) && (uint32)create_flash_object(row_alpha_4, text_2, "flash.display.Loader")) {
                        set_flash_property(row_alpha_4, text_2, "visible", 2u, 0);
                        value_9 = value_68;
                        if (!value_8)
                            value_9 = (int64)pointer_6;
                        invoke_flash_method(row_alpha_4, value_9, "addChild", text_2, 1u);
                    }
                    ++value_8;
                    text_2 += 48;
                }
                LOW8(pointer_3) = header_picture_override;
                if (!value_70 || header_picture_override == is_menu_in_alternate_style) {
                    current_header_picture_index = header_picture_index;
                    if (!header_picture_index) {
                        is_picture_slot_available_2 = is_picture_slot_available(0);
                        pictures_int_2f52fc = is_picture_slot_available_2 + 2 * is_picture_slot_available(1);
                    }
                    select_video_frame_2 = -1;
                    if (picture_loader_shared) {
                        if (is_shared_video_frame_valid(0) || (select_video_frame_2 = -1, is_shared_video_frame_valid(1u))) {
                            value_10 = AT(uint32, picture_loader_shared, 72);
                            if (!value_70 || (select_video_frame_2 = -1, (value_10 & 1) != 0))
                                select_video_frame_2 = select_video_frame();
                        }
                    }
                    is_helper_picture_ready_2 = (int64)(pointer_13 + 74);
                    pointer_9 = pointer_14 + 8;
                    pointer_10 = pointer_13 + 116;
                    pointer_3 = pointer_14 + 26;
                    pointer_11 = pointer_13 + 80;
                    pointer_13 += 74;
                    value_63 = (int64)(pointer_14 + 53);
                    value_11 = 0;
                    pointer_8 = pointer_14 + 26;
                    value_64 = (int64)(pointer_14 + 20);
                    while (1) {
                        if (value_11 == 2) {
                            if (!current_header_picture_index)
                                is_theme_picture_change_pending = 0;
                            return (char)pointer_3;
                        }
                        value_68 = (int64)pointer_3;
                        amount_13 = *(double *)&picture_loader_shared;
                        if (picture_loader_shared) {
                            value_12 = picture_loader_shared + 28 * value_11 + 4120;
                            is_header_picture_usable_2 = is_header_picture_usable(value_11);
                            LOW8(amount_1) = 1;
                            value_13 = value_11;
                            scale_to_screen_pixels_8 = amount_1;
                            if (is_header_picture_usable_2) {
                                LOW8(is_helper_picture_ready_2) = 1;
                            } else {
                                is_helper_picture_ready_2 = (uint32)is_helper_picture_ready(value_11);
                                value_13 = value_11;
                                scale_to_screen_pixels_8 = 0.0;
                            }
                        } else {
                            scale_to_screen_pixels_8 = 0.0;
                            value_13 = value_11;
                            value_12 = 0;
                            *(double *)&is_helper_picture_ready_2 = 0.0;
                        }
                        value_72 = value_13;
                        is_theme_effect_enabled_2 = is_theme_effect_enabled(value_13);
                        header_hue_shift = 0;
                        scale_to_screen_pixels_6 = *(double *)&is_helper_picture_ready_2;
                        if ((uint8)is_helper_picture_ready_2)
                            header_hue_shift = get_header_hue_shift(AT(uint32, value_12, 8));
                        LOW32(drawn_row_count_2) = header_hue_shift;
                        value_71 = value_12;
                        value_14 = pointer_14[value_11 + 22];
                        if (is_theme_effect_enabled_2 != *((uint8 *)pointer_14 + value_11 + 204)) {
                            *((uint8 *)pointer_14 + value_11 + 204) = is_theme_effect_enabled_2;
                            (*(uint64 *)0x920000152C) = -1;
                            is_helper_picture_ready_2 = 48 * ((JOIN128(5, value_11) - 1) >> 64);
                            if (*(uint32 *)((char *)pointer_10 + is_helper_picture_ready_2 + 24)) {
                                if (*(uint32 *)((char *)pointer_11 + is_helper_picture_ready_2 + 24)) {
                                    theme_opacity = 0x3FF0000000000000LL;
                                    if (!is_theme_effect_enabled_2)
                                        theme_opacity = get_theme_opacity(2 * (uint32)(value_11 != 0) + 14);
                                    row_alpha_2 = row_alpha_4;
                                    text_3 = (int64)pointer_10 + is_helper_picture_ready_2;
                                    is_helper_picture_ready_2 += (int64)pointer_11;
                                    set_flash_property(row_alpha_4, text_3, "alphaMultiplier", 5u, theme_opacity);
                                    set_flash_member(row_alpha_2, is_helper_picture_ready_2, "colorTransform", text_3);
                                }
                            }
                        }
                        value_15 = LOW32(pointer_9[6 * value_11 + 3]) == 0;
                        value_69 = 48 * value_11;
                        if (value_15)
                            goto LABEL_253;
                        is_helper_picture_ready_2 = (int64)pointer_14;
                        if (*((uint8 *)pointer_14 + value_11 + 452))
                            break;
                        if (!value_14 || !AT(uint64, value_14, 16) ||
                            value_14 != atomic_compare_exchange((volatile int64 *)&pointer_14[value_11 + 22], 0, value_14))
                            goto LABEL_68;
                        value_20 = *(uint8 *)(is_helper_picture_ready_2 + value_11 + 450);
                        value_21 = *(uint8 *)(is_helper_picture_ready_2 + value_11 + 454);
                        is_helper_picture_ready_2 = value_63;
                        if (value_21 == value_20)
                            is_helper_picture_ready_2 = value_64;
                        value_22 = *(uint64 *)(is_helper_picture_ready_2 + 8 * value_11);
                        if (value_22) {
                            value_23 = value_20;
                            call_object_method_24(value_22);
                            value_20 = value_23;
                        }
                        value_24 = (int64)pointer_14;
                        *(uint64 *)(is_helper_picture_ready_2 + 8 * value_11) = value_14;
                        *(uint8 *)(value_24 + value_11 + 448) = 0;
                        *(uint32 *)(value_24 + 4 * value_11 + 196) = 0;
                        if (value_21 == value_20) {
                            theme = find_theme_of_picture(value_72, *(uint32 *)(value_24 + 4 * value_11 + 296));
                            value_25 = -1;
                            if (theme)
                                value_25 = LOW32(drawn_row_count_2) | ((uint32)is_theme_picture_override_on() << 9);
                            picture_slot_textures[value_11] = value_25;
                        } else if (!*(uint32 *)(value_24 + 4 * value_11 + 440)) {
                            call_object_method_24(value_14);
                            *(uint64 *)(is_helper_picture_ready_2 + 8 * value_11) = 0;
                        }
                        write_log_line("hp: slot %d texture in", value_72);
                    LABEL_87:
                        if (amount_13 == 0.0) {
                            value_27 = 0;
                            if (!value_70 && header_picture_index)
                                goto LABEL_253;
                        } else {
                            value_26 = value_71;
                            if ((AT(uint32, value_71, 12) & 1) == 0 &&
                                (!LOW8(scale_to_screen_pixels_8) || (uint32)is_helper_picture_ready(value_72)))
                                *(uint32 *)(picture_loader_shared + 20 * value_11 + 40) = AT(uint32, value_26, 12);
                            if (!value_70 && header_picture_index)
                                goto LABEL_253;
                            value_27 = AT(uint32, value_71, 8);
                        }
                        is_helper_picture_ready_2 = (uint32)value_72;
                        if ((uint32)find_theme_of_picture(value_72, value_27)) {
                            value_28 = (int64)pointer_14;
                            LOW16(value_29) = *((uint16 *)&picture_loader_shared + value_11 + 4);
                            LOW16(j) = *((uint16 *)&picture_loader_shared + value_11 + 6);
                            if ((uint16)value_29 >= 0x800u)
                                LOW16(value_29) = 2048;
                            value_29 = (uint16)value_29;
                            if ((uint16)j >= 0x800u)
                                LOW16(j) = 2048;
                            for (j = (uint16)j; 4 * j * value_29 > (((value_11 == 0) << 19) | 0x50000u); j = (7 * j) >> 3)
                                value_29 = (7 * value_29) >> 3;
                            if (value_29 == AT(uint16, value_71, 16))
                                LOW8(j) = j == AT(uint16, value_71, 18);
                            else
                                j = 0;
                        } else {
                            value_28 = (int64)pointer_14;
                            LOW8(j) = 1;
                        }
                        if (header_picture_index && *(uint8 *)(value_28 + value_11 + 206)) {
                            if (((uint8)j & LOW8(scale_to_screen_pixels_8)) == 1 && LOW32(pointer_14[(uint64)value_69 / 8 + 44]) &&
                                !*((uint32 *)pointer_14 + value_11 + 49) &&
                                (*((uint32 *)pointer_14 + value_11 + 110) != AT(uint32, value_71, 8) || !pointer_14[value_11 + 53])) {
                                load_picture_into_slot(row_alpha_4, pointer_14, value_72, 1, AT(uint32, value_71, 8));
                            }
                            goto LABEL_253;
                        }
                        LOW32(scale_to_screen_pixels_7) = j;
                        value_15 = *(uint64 *)(value_28 + 8 * value_11 + 424) == 0;
                        value_67 = (int64)&pointer_9[(uint64)value_69 / 8];
                        if (value_15)
                            goto LABEL_141;
                        if ((uint32)is_current_theme_video_ready((uint32)is_helper_picture_ready_2)) {
                            theme_picture_id = -557141567;
                            if (!value_11)
                                theme_picture_id = -609068393;
                        } else {
                            theme_picture_id = get_theme_picture_id(is_helper_picture_ready_2, is_menu_in_alternate_style);
                        }
                        value_30 = *(uint32 *)(value_28 + 4 * value_11 + 440);
                        if ((LOW8(scale_to_screen_pixels_6) & (theme_picture_id != 0)) == 1 && value_30 == theme_picture_id) {
                            value_31 = *(uint64 *)(value_28 + 8 * value_11 + 160);
                            value_32 = value_72;
                            if (*(uint32 *)(value_28 + 4 * value_11 + 196))
                                free_loader_slot(value_28, value_72);
                            value_33 = (int64)&pointer_12[(uint64)value_69 / 8];
                            if (!*(uint8 *)(value_28 + value_11 + 450))
                                value_33 = value_67;
                            set_flash_property(row_alpha_4, value_33, "visible", 2u, 0);
                            *(uint64 *)(value_28 + 8 * value_11 + 160) = *(uint64 *)(value_28 + 8 * value_11 + 424);
                            *(uint32 *)(value_28 + 4 * value_11 + 296) = *(uint32 *)(value_28 + 4 * value_11 + 440);
                            *(uint8 *)(value_28 + value_11 + 450) ^= 1u;
                            *(uint8 *)(value_28 + value_11 + 206) = 0;
                            *(Vec256 *)&pointer_8[4 * value_11] = pictures_block_244aa0;
                            theme_2 = find_theme_of_picture(value_32, theme_picture_id);
                            value_34 = -1;
                            if (theme_2)
                                value_34 = LOW32(drawn_row_count_2) | ((uint32)is_theme_picture_override_on() << 9);
                            LOW32(is_helper_picture_ready_2) = value_72;
                            picture_slot_textures[value_11] = value_34;
                        } else {
                            LOW32(is_helper_picture_ready_2) = value_72;
                            theme_3 = find_theme_of_picture(value_72, value_30);
                            if (value_70 && theme_3 && menu_page_number == 193)
                                goto LABEL_141;
                            value_31 = *(uint64 *)(value_28 + 8 * value_11 + 424);
                        }
                        value_35 = (int64)&pointer_12[(uint64)value_69 / 8];
                        if (*(uint8 *)(value_28 + value_11 + 450))
                            value_35 = value_67;
                        invoke_flash_method(row_alpha_4, value_35, "unload", 0, 0);
                        if (value_31)
                            call_object_method_24(value_31);
                        *(uint64 *)(value_28 + 8 * value_11 + 424) = 0;
                        *(uint32 *)(value_28 + 4 * value_11 + 440) = 0;
                    LABEL_141:
                        theme_4 = find_theme_of_picture(is_helper_picture_ready_2, *(uint32 *)(value_28 + 4 * value_11 + 296));
                        value_36 = LOW32(drawn_row_count_2);
                        theme_5 = theme_4;
                        is_helper_picture_ready_2 = LOW32(drawn_row_count_2);
                        if (theme_4)
                            is_helper_picture_ready_2 = value_36 | ((uint32)is_theme_picture_override_on() << 9);
                        value_37 = *(uint64 *)(value_28 + 8 * value_11 + 160);
                        value_38 = 0;
                        value_39 = 0;
                        value_40 = 0;
                        if (value_37) {
                            pointer_7 = *(int **)(value_37 + 56);
                            if (pointer_7) {
                                value_39 = *pointer_7;
                                value_40 = pointer_7[1];
                            }
                        }
                        if (amount_13 != 0.0)
                            value_38 = AT(uint32, value_71, 12);
                        value_41 = LOW8(scale_to_screen_pixels_8) & LOW8(scale_to_screen_pixels_7);
                        LOW32(scale_to_screen_pixels_7) = value_39;
                        if (value_41 != 1 || *((uint32 *)pointer_14 + value_11 + 49) ||
                            value_39 == AT(uint16, value_71, 16) && value_40 == AT(uint16, value_71, 18) &&
                                *((uint32 *)pointer_14 + value_11 + 74) == AT(uint32, value_71, 8)) {
                            LOW32(current_picture_slot_textures) = LOW32(scale_to_screen_pixels_8);
                            value_42 = (value_37 != 0) & LOW8(scale_to_screen_pixels_8);
                            if (value_42 == 1 && (value_66 = theme_5, LOW32(scale_to_screen_pixels_8) = value_40,
                                                  value_43 = is_shared_video_frame_valid(value_72),
                                                  is_helper_picture_ready_2 = (uint32)is_helper_picture_ready_2, theme_5 = value_66,
                                                  value_40 = LOW32(scale_to_screen_pixels_8), value_43)) {
                                bind_picture_to_loader_slot(pointer_14, value_72, select_video_frame_2, LOW32(drawn_row_count_2));
                                value_40 = LOW32(scale_to_screen_pixels_8);
                            } else if (((value_38 != 0 && (value_38 & 1) == 0) & value_42) == 1) {
                                if (!theme_5 && (LOW32(current_picture_slot_textures) = 20 * value_11,
                                                 value_38 != *(uint32 *)(picture_loader_shared + 20 * value_11 + 40)) ||
                                    picture_slot_textures[value_11] != (uint32)is_helper_picture_ready_2) {
                                    if (LOW32(scale_to_screen_pixels_7) == AT(uint16, value_71, 16) &&
                                        value_40 == AT(uint16, value_71, 18)) {
                                        value_44 = LOW32(scale_to_screen_pixels_7);
                                        LOW32(scale_to_screen_pixels_8) = value_38;
                                        value_45 = value_40;
                                        texture_data_buffer =
                                            get_texture_data_buffer(value_37, LOW_INT32(scale_to_screen_pixels_7), value_40, &value_65);
                                        if (texture_data_buffer) {
                                            render_header_picture(value_72, texture_data_buffer, value_65, value_44, value_45,
                                                                  *((uint32 *)pointer_14 + value_11 + 74));
                                            value_40 = value_45;
                                            if (AT(uint32, value_71, 12) == LOW32(scale_to_screen_pixels_8)) {
                                                *(uint32 *)(picture_loader_shared + 20 * value_11 + 40) = LOW32(scale_to_screen_pixels_8);
                                                current_picture_slot_textures = picture_slot_textures;
                                                picture_slot_textures[value_11] = is_helper_picture_ready_2;
                                            }
                                        } else {
                                            value_40 = value_45;
                                            if (AT(uint64, value_37, 16)) {
                                                call_object_method_24(value_37);
                                                value_62 = value_72;
                                                pointer_14[value_11 + 20] = 0;
                                                write_log_line("hp: slot %d texture gone", value_62);
                                                value_40 = value_45;
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            value_46 = (int64)pointer_14;
                            LOW32(theme_6) = 0;
                            if (*((uint8 *)pointer_14 + value_11 + 206) == 1) {
                                is_helper_picture_ready_2 = (uint32)value_72;
                                value_47 = value_40;
                                if (LOW32(pointer_14[(uint64)value_69 / 8 + 44]))
                                    theme_6 = (uint32)find_theme_of_picture(value_72, AT(uint32, value_71, 8)) != 0;
                            } else {
                                is_helper_picture_ready_2 = (uint32)value_72;
                                value_47 = value_40;
                            }
                            load_picture_into_slot(row_alpha_4, value_46, is_helper_picture_ready_2, theme_6, AT(uint32, value_71, 8));
                            value_40 = value_47;
                        }
                        if (!header_picture_index) {
                            value_48 = *((uint32 *)pointer_14 + value_11 + 49);
                            if (!value_48 || amount_13 == 0.0) {
                                value_49 = value_72;
                            } else {
                                value_49 = value_72;
                                if (!*((uint8 *)pointer_14 + value_11 + 448)) {
                                    LOW32(current_picture_slot_textures) = value_71;
                                    LOW32(scale_to_screen_pixels_7) = AT(uint16, value_71, 16);
                                    value_40 = AT(uint16, value_71, 18);
                                }
                            }
                            if (value_11) {
                                LOW8(current_picture_slot_textures) = is_menu_in_alternate_style != 0;
                                LOW32(value_71) = (uint32)current_picture_slot_textures;
                            } else {
                                LOW32(value_71) = 0;
                            }
                            value_50 = 0;
                            if ((LOW8(scale_to_screen_pixels_6) & value_70) == 1 && LOW32(scale_to_screen_pixels_7) && value_40) {
                                if (pointer_14[value_11 + 20]) {
                                    if (!value_11) {
                                        value_50 = 1;
                                        goto LABEL_190;
                                    }
                                LABEL_187:
                                    if ((uint8)value_71)
                                        value_50 = *(double *)&description_scroll_time > 0.0;
                                    else
                                        value_50 = (*(uint64 *)0x9200000890) != 0 && *(double *)&menu_stage_scale > 0.0;
                                } else {
                                    value_50 = value_48 != 0;
                                    if (value_11 && value_48)
                                        goto LABEL_187;
                                }
                            }
                        LABEL_190:
                            is_helper_picture_ready_2 = value_40;
                            if ((uint32)is_current_theme_video_ready(value_49)) {
                                theme_picture_id_2 = -557141567;
                                if (!value_11)
                                    theme_picture_id_2 = -609068393;
                            LABEL_195:
                                value_51 = *((uint32 *)pointer_14 + value_11 + 74) == theme_picture_id_2;
                            } else {
                                theme_picture_id_2 = get_theme_picture_id(value_49, is_menu_in_alternate_style);
                                value_51 = 1;
                                if (theme_picture_id_2)
                                    goto LABEL_195;
                            }
                            if (!value_50)
                                value_51 = 0;
                            if (value_51) {
                                current_screen_stage_width = (double *)&screen_stage_width;
                                if ((uint8)value_71)
                                    current_screen_stage_width = (double *)&menu_left_edge;
                                amount_10 = *current_screen_stage_width;
                                if ((uint8)value_71) {
                                    row_top_position = *(double *)&menu_footer_height + *((double *)&menu_row_height + 1);
                                } else if (value_11) {
                                    visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
                                    row_top_position = get_row_top_position(visible_row_height_count);
                                } else {
                                    row_top_position = *((double *)&screen_stage_width + 1);
                                }
                                row_top_position_2 = row_top_position;
                                current_menu_panel_width = menu_panel_width;
                                if (!(uint8)value_71)
                                    current_menu_panel_width = screen_stage_height;
                                scale_to_screen_pixels_8 = *(double *)&screen_stage_height;
                                amount_13 = (double)LOW32(scale_to_screen_pixels_7);
                                amount_11 = *(double *)&current_menu_panel_width / amount_13;
                                if ((uint8)value_71) {
                                    drawn_row_count_2 = *(double *)&menu_panel_width;
                                    active_theme_id = get_active_theme_id();
                                    drawn_row_count = drawn_row_count_2;
                                    if (active_theme_id == 52)
                                        drawn_row_count = AS(double, scale_to_screen_pixels(520.0));
                                } else {
                                    drawn_row_count = *(double *)&((int64 *)&menu_pixel_scale)[2 * (uint32)(value_11 != 0) + 6];
                                }
                                amount_12 = drawn_row_count / (double)(uint32)is_helper_picture_ready_2;
                                if ((uint32)is_new_menu_style_active() &&
                                    ((uint32)get_selected_theme_id() != 55 || is_menu_in_alternate_style)) {
                                    value_52 = value_72;
                                    is_video_header_enabled_2 = is_video_header_enabled((uint32)value_72);
                                    if (!is_video_header_enabled_2 && !(uint32)get_theme_picture_id(value_52, 0)) {
                                        selected_theme_id = get_selected_theme_id();
                                        scale_to_screen_pixels_8 =
                                            AS(double, scale_to_screen_pixels(*((double *)&data_242090 + (selected_theme_id == 55))));
                                    }
                                    drawn_row_count_2 = *(double *)&screen_stage_width;
                                    selected_theme_id_2 = get_selected_theme_id();
                                    scale_to_screen_pixels_6 =
                                        AS(double, scale_to_screen_pixels(*((double *)&data_242090 + (selected_theme_id_2 == 55))));
                                    amount_2 = data_240f30[(uint32)get_selected_theme_id() == 55];
                                    scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(amount_2));
                                    scale_to_screen_pixels_3 = scale_to_screen_pixels_2;
                                    if (is_video_header_enabled_2) {
                                        scale_to_screen_pixels_7 = scale_to_screen_pixels_2;
                                        vector_1 = (Vec128) * ((uint64 *)&data_242090 + ((uint32)get_selected_theme_id() == 55));
                                        *(double *)vector_1.m128_u64 = AS(double, scale_to_screen_pixels(*(double *)vector_1.m128_u64));
                                        scale_to_screen_pixels_3 = scale_to_screen_pixels_7;
                                        *(double *)vector_1.m128_u64 = (*(double *)vector_1.m128_u64 - scale_to_screen_pixels_8) * 0.5;
                                        *(uint64 *)&amount_3 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)));
                                    } else {
                                        amount_3 = 0.0;
                                    }
                                    amount_10 = drawn_row_count_2 - scale_to_screen_pixels_6 - scale_to_screen_pixels_3 + amount_3;
                                    if (value_11) {
                                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                                drawn_row_count_2 = *((double *)&screen_stage_width + 1);
                                                if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                                    scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(137.0));
                                                else
                                                    scale_to_screen_pixels_5 = *(double *)&menu_row_height;
                                                amount_9 = scale_to_screen_pixels_5 + drawn_row_count_2;
                                            } else {
                                                amount_9 = *(double *)&menu_top_position;
                                            }
                                            drawn_row_count_2 = amount_9;
                                            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                                                scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(61.0));
                                            } else if ((uint32)get_active_theme_id() == 48) {
                                                scale_to_screen_pixels_4 = *((double *)&menu_row_height + 1);
                                            } else {
                                                active_theme_id_2 = get_active_theme_id();
                                                scale_to_screen_pixels_4 = *(double *)&menu_header_height;
                                                if (active_theme_id_2 == 51) {
                                                    scale_to_screen_pixels_6 = *(double *)&menu_header_height;
                                                    scale_to_screen_pixels_6 =
                                                        scale_to_screen_pixels_4 - AS(double, scale_to_screen_pixels(2.0));
                                                    scale_to_screen_pixels_4 = scale_to_screen_pixels_6;
                                                }
                                            }
                                            amount_4 = scale_to_screen_pixels_4 + drawn_row_count_2;
                                        } else {
                                            amount_4 = *(double *)&menu_first_row_position;
                                        }
                                        drawn_row_count_2 = amount_4;
                                        drawn_row_count_2 =
                                            (double)(int)get_drawn_row_count() * *((double *)&menu_row_height + 1) + amount_4;
                                        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                                            amount_5 = 0.0;
                                        else
                                            amount_5 = *(double *)&menu_row_top_offset;
                                        amount_6 = amount_5 + drawn_row_count_2;
                                    } else {
                                        amount_6 = *((double *)&screen_stage_width + 1);
                                    }
                                    row_top_position_2 = amount_6;
                                    amount_11 = scale_to_screen_pixels_8 / amount_13;
                                }
                                if ((uint32)get_selected_theme_id() == 55 && !(is_menu_in_alternate_style | value_72)) {
                                    if ((uint32)is_video_header_enabled(0)) {
                                        current_screen_stage_height = (Vec128)(uint64)screen_stage_height;
                                        amount_8 = 806.0 * *(double *)&menu_row_height / 218.0;
                                        if (amount_8 > *(double *)&screen_stage_height) {
                                            *(double *)current_screen_stage_height.m128_u64 =
                                                (*(double *)&screen_stage_height - amount_8) * 0.5;
                                            amount_10 = v_cvtdq2pd((Vec128)v_cvttpd2dq(current_screen_stage_height)).m128d_f64[0] +
                                                        *(double *)&screen_stage_width;
                                            amount_11 = amount_8 / amount_13;
                                        }
                                    }
                                }
                                *(double *)&is_helper_picture_ready_2 = 0.0;
                                value_53 = (int64)&pointer_12[(uint64)value_69 / 8];
                                value_54 = value_68;
                                while (is_helper_picture_ready_2 != 32) {
                                    amount_7 = *(double *)((char *)&amount_10 + is_helper_picture_ready_2);
                                    if (amount_7 != AT(double, value_54, is_helper_picture_ready_2)) {
                                        value_55 = (int64)pointer_14;
                                        AT(double, value_54, is_helper_picture_ready_2) = amount_7;
                                        value_56 = value_53;
                                        if (!*(uint8 *)(value_55 + value_11 + 450))
                                            value_56 = value_67;
                                        set_flash_property(row_alpha_4, value_56,
                                                           *(int64 *)((char *)&pointer_23fb00 + is_helper_picture_ready_2), 5u,
                                                           *(int64 *)&amount_7);
                                        value_54 = value_68;
                                    }
                                    is_helper_picture_ready_2 += 8;
                                }
                            }
                            value_57 = *((uint8 *)pointer_14 + value_11 + 206);
                            value_58 = (uint8)value_71 + 1;
                            if (!value_51)
                                value_58 = 0;
                            if (value_58 != value_57) {
                                if ((value_51 & (uint8)value_71) == 0 && (uint8)value_57 != 2)
                                    goto LABEL_250;
                                is_helper_picture_ready_2 = (int64)pointer_14;
                                value_59 = 0x9200001018LL;
                                if ((value_51 & (uint8)value_71) == 0)
                                    value_59 = (int64)pointer_13;
                                text_4 = (int64)&pointer_12[(uint64)value_69 / 8];
                                if (!*((uint8 *)pointer_14 + value_11 + 450))
                                    text_4 = value_67;
                                invoke_flash_method(row_alpha_4, value_59, "addChild", text_4, 1u);
                                if (value_58 != *(uint8 *)(is_helper_picture_ready_2 + value_11 + 206)) {
                                LABEL_250:
                                    value_60 = (int64)pointer_14;
                                    value_61 = (int64)&pointer_12[(uint64)value_69 / 8];
                                    row_alpha_3 = row_alpha_4;
                                    *((uint8 *)pointer_14 + value_11 + 206) = value_58;
                                    if (!*(uint8 *)(value_60 + value_11 + 450))
                                        value_61 = value_67;
                                    set_flash_property(row_alpha_3, value_61, "visible", 2u, value_51);
                                }
                            }
                        }
                    LABEL_253:
                        ++value_11;
                        pointer_3 = (uint64 *)(value_68 + 32);
                    }
                    value_16 = 296;
                    if (*((uint8 *)pointer_14 + value_11 + 454) != *((uint8 *)pointer_14 + value_11 + 450)) {
                        value_17 = pointer_14[value_11 + 53];
                        if (value_17)
                            call_object_method_24(value_17);
                        *(uint64 *)(is_helper_picture_ready_2 + 8 * value_11 + 424) = 0;
                        value_16 = 440;
                    }
                    value_18 = value_72;
                    *(uint32 *)(is_helper_picture_ready_2 + value_16 + 4 * value_11) = 0;
                    free_loader_slot(is_helper_picture_ready_2, value_18);
                LABEL_68:
                    value_19 = *(uint32 *)(is_helper_picture_ready_2 + 4 * value_11 + 196);
                    if (value_19 && (uint32)(menu_frame_counter - value_19) >= 0x79) {
                        if (!*(uint8 *)(is_helper_picture_ready_2 + value_11 + 448))
                            *(uint32 *)(is_helper_picture_ready_2 + 4 * value_11 + 296) = 0;
                        free_loader_slot(is_helper_picture_ready_2, value_72);
                    }
                    goto LABEL_87;
                }
            }
        }
    }
    return (char)pointer_3;
}

// Maps a picture slot number to its type from 0 to 6.
char get_picture_slot_type(uint32 arg_1) {
    char result;

    if ((int)arg_1 < 19)
        return 0;
    result = 1;
    if (arg_1 >= 0x26) {
        result = 3;
        if (arg_1 >= 0x39) {
            result = 2;
            if (arg_1 != 57) {
                result = 4;
                if (arg_1 >= 0x46) {
                    result = 6;
                    if (arg_1 < 0x48)
                        return arg_1 - 65;
                }
            }
        }
    }
    return result;
}

// Says whether another picture may be loaded now.
int64 is_art_slot_available(void) {
    return has_free_loading_slot() || are_art_loads_finished();
}

// Marks a picture slot free with the frame number, logging if still in use.
int64 release_art_slot(int replace_tags, int64 arg_1) {
    int64 value_1, value_2, result;
    char *text_1;

    value_1 = 80LL * replace_tags;
    value_2 = *(uint64 *)((char *)&art_load_slots + value_1 + 16);
    text_1 = (char *)&art_load_slots + value_1;
    if (value_2)
        write_log_line("art: %x kept (still in use)", value_2);
    *((uint64 *)text_1 + 2) = arg_1;
    *((uint32 *)text_1 + 12) = menu_frame_counter;
    result = *((uint16 *)text_1 + 26);
    *((uint16 *)text_1 + 27) = result;
    return result;
}

// Says whether streaming is on and one of three loading slots is free.
int64 has_free_loading_slot(void) {
    return (is_screen_video_wanted || int_30ddc0) && (int)find_free_load_slot() < 3;
}

// Checks that all requested pictures have finished loading.
int64 are_art_loads_finished(void) {
    int64 value_1, value_2;
    int64 result;

    value_1 = 32;
    result = 1;
    while (value_1 != 832) {
        value_2 = *(uint64 *)((char *)&art_load_slots + value_1 - 32);
        if (*(uint32 *)((char *)&art_load_slots + value_1) && (!value_2 || !AT(uint64, value_2, 16)))
            return result;
        value_1 += 80;
    }
    if (art_load_pending_two && AT(uint64, art_load_pending_two, 16)) {
        if (int_30ddb8) {
            if (art_load_pending_one)
                return AT(uint64, art_load_pending_one, 16) == 0;
        } else {
            return 0;
        }
    }
    return result;
}

// Returns the first free of three load slots.
int64 find_free_load_slot(void) {
    int64 value_1, result;
    char *current_screen_texture_buffers;

    current_screen_texture_buffers = (char *)&screen_texture_buffers;
    value_1 = 0;
    result = 3;
    while (value_1 != 3) {
        if (!*(uint64 *)current_screen_texture_buffers || !*(uint64 *)(*(uint64 *)current_screen_texture_buffers + 16LL))
            return (uint32)value_1;
        ++value_1;
        current_screen_texture_buffers += 8;
    }
    return result;
}

// Probably: once a frame moves a shared counter forward in steps of the elapsed time.
void advance_loader_texture_budget(void) {
    int64 current_picture_loader_shared, value_3, value_7, value_8, value_10, value_11;
    uint64 cpu_timestamp, value_2, cpu_timestamp_2, value_5;
    int value_1;
    bool value_4, value_9;
    int64 value_6;

    current_picture_loader_shared = picture_loader_shared;
    if (picture_loader_shared) {
        if (pictures_int_30ddc8 != menu_frame_counter) {
            pictures_int_30ddc8 = menu_frame_counter;
            cpu_timestamp = read_cpu_timestamp();
            value_1 = AT(uint32, current_picture_loader_shared, 72);
            value_2 = AT(uint64, current_picture_loader_shared, 64);
            long_2fe5d8 = cpu_timestamp;
            if ((value_1 & 1) != 0) {
                cpu_timestamp_2 = cpu_timestamp;
                if (is_shared_video_frame_valid(0)) {
                    if (cpu_timestamp_2 <= value_2)
                        return;
                } else if (!((cpu_timestamp_2 > value_2) & is_shared_video_frame_valid(1u))) {
                    return;
                }
                value_3 = AT(uint64, picture_loader_shared, 6152);
                value_4 = cpu_timestamp_2 < value_2;
                value_5 = cpu_timestamp_2 - value_2;
                if (value_3 != 0 && !value_4 && value_5 != 0) {
                    value_6 = 30 * value_5 % value_3;
                    if (loader_texture_budget_value == value_1) {
                        value_7 = value_3 / 5;
                        value_8 = value_6 - value_3 / 5;
                        if (value_6 >= value_3 / 5) {
                            value_8 = 0;
                            value_9 = value_6 <= value_3 - value_7;
                            value_10 = value_6 - (value_3 - value_7);
                            if (!value_9)
                                value_8 = value_10;
                        }
                        value_11 = value_3 / -100;
                        if (value_8 >= value_3 / -100) {
                            value_11 = value_3 / 100;
                            if (value_8 < value_3 / 100)
                                value_11 = value_8;
                        }
                    } else {
                        value_11 = value_3 / -4 + value_6;
                    }
                    loader_texture_budget_value = value_1;
                    if ((uint64)(value_11 + 29) >= 0x3B)
                        atomic_compare_exchange((volatile int64 *)(current_picture_loader_shared + 64), value_2 + value_11 / 30, value_2);
                } else {
                    loader_texture_budget_value = value_1;
                }
            }
        }
    }
}

// Attaches a delivered texture to a loader slot or drops it if gone.
int64 bind_picture_to_loader_slot(int64 arg_1, uint32 arg_2, uint32 select_video_frame_2, uint32 arg_3) {
    int64 value_1, value_2, result;
    int value_3, value_5, value_9;
    uint32 value_4, value_6, value_7, value_8, value_10, value_11, value_12;
    uint32 *current_picture_loader_shared;

    value_1 = arg_2;
    value_2 = *(uint64 *)(arg_1 + 8LL * arg_2 + 160);
    if (!value_2)
        return picture_loader_shared;
    result = AT(uint64, value_2, 56);
    if (result) {
        value_3 = *(uint32 *)result;
        value_4 = AT(uint32, result, 4);
    } else {
        value_3 = 0;
        value_4 = 0;
    }
    if ((select_video_frame_2 & 0x80000000) == 0) {
        result = *(uint16 *)(picture_loader_shared + 2 * value_1 + 6160);
        if (value_3 == (uint32)result) {
            result = *(uint16 *)(picture_loader_shared + 2 * value_1 + 6164);
            if (value_4 == (uint32)result) {
                value_5 = *(uint32 *)(picture_loader_shared + 16LL * select_video_frame_2 + 6184);
                if (*(uint32 *)(arg_1 + 4 * value_1 + 304) != select_video_frame_2 + 8 * value_5 + 1 ||
                    *(uint64 *)(arg_1 + 8 * value_1 + 312) != value_2 ||
                    (result = (int64)picture_slot_textures, picture_slot_textures[value_1] != arg_3)) {
                    value_12 = select_video_frame_2 + 8 * value_5 + 1;
                    value_9 = value_5;
                    current_picture_loader_shared = (uint32 *)picture_loader_shared;
                    value_11 = arg_3;
                    result = get_texture_data_buffer(value_2, value_3, value_4, &value_10);
                    if (result) {
                        value_6 = arg_2;
                        current_picture_loader_shared += 4 * select_video_frame_2 + 1546;
                        value_7 = value_11;
                        convert_video_frame_to_rgba(value_6, select_video_frame_2, result, value_10, value_11);
                        value_8 = 0;
                        result = (int64)picture_slot_textures;
                        if (*current_picture_loader_shared == value_9)
                            value_8 = value_12;
                        *(uint32 *)(arg_1 + 4 * value_1 + 304) = value_8;
                        *(uint64 *)(arg_1 + 8 * value_1 + 312) = value_2;
                        picture_slot_textures[value_1] = value_7;
                    } else if (AT(uint64, value_2, 16)) {
                        call_object_method_24(value_2);
                        *(uint64 *)(arg_1 + 8 * value_1 + 160) = 0;
                        return write_log_line("hp: slot %d texture gone", arg_2);
                    }
                }
            }
        }
    }
    return result;
}

// Releases a picture slot's texture and clears its state.
int64 free_loader_slot(int64 arg_1, uint32 arg_2) {
    int64 value_1, result;

    value_1 = atomic_exchange((volatile int64 *)(arg_1 + 8LL * arg_2 + 176), 0);
    if (value_1)
        result = call_object_method_24(value_1);
    *(uint32 *)(arg_1 + 4LL * arg_2 + 196) = 0;
    *(uint32 *)(arg_1 + 4LL * arg_2 + 456) = 0;
    *(uint8 *)(arg_1 + arg_2 + 452) = 0;
    *(uint8 *)(arg_1 + arg_2 + 448) = 0;
    return result;
}

// Gives a slot a new image address and tells its Loader to load it.
int64 load_picture_into_slot(int64 row_alpha, int64 arg_1, uint32 arg_2, int arg_3, int arg_4) {
    int64 value_1, value_2, value_3, value_4;
    char value_5;
    uint8 *append_string_2;

    value_1 = arg_2;
    value_5 = *(uint8 *)(arg_1 + arg_2 + 450);
    free_loader_slot(arg_1, arg_2);
    if (arg_3) {
        value_2 = *(uint64 *)(arg_1 + 8 * value_1 + 424);
        if (value_2)
            call_object_method_24(value_2);
        *(uint64 *)(arg_1 + 8 * value_1 + 424) = 0;
        *(uint32 *)(arg_1 + 4 * value_1 + 440) = arg_4;
        *(uint8 *)(arg_1 + value_1 + 448) = 1;
    } else {
        *(uint32 *)(arg_1 + 4 * value_1 + 296) = arg_4;
    }
    value_3 = arg_1 + 64;
    if ((arg_3 == 0) != (value_5 == 0))
        value_3 = arg_1 + 328;
    value_4 = value_3 + 48 * value_1;
    AT(uint32, arg_1, 192) = AT(uint32, arg_1, 192) % 0x7A11Fu + 1;
    append_string_2 = append_string((uint8 *)(arg_1 + 272), "img://0/");
    append_number(append_string_2, 500000 * arg_2 + AT(uint32, arg_1, 192) + 1940000000);
    set_flash_property(row_alpha, arg_1 + 16, "url", 6u, arg_1 + 272);
    *(uint8 *)(arg_1 + value_1 + 454) = *(uint8 *)(arg_1 + value_1 + 450) ^ arg_3;
    *(uint32 *)(arg_1 + 4 * value_1 + 456) = AT(uint32, arg_1, 192);
    *(uint32 *)(arg_1 + 4 * value_1 + 196) = menu_frame_counter | 1;
    invoke_flash_method(row_alpha, value_4, "unload", 0, 0);
    return invoke_flash_method(row_alpha, value_4, "load", arg_1 + 16, 1u);
}

// Draws a centred fitted text into a numbered slot.
int64 draw_centered_slot_text(int row_alpha, int arg_1, int arg_2, int arg_3, int arg_4, int arg_5) {
    return draw_fitted_session_text(*(int64 *)&row_alpha, (int64)&tinted_icon_slots[6 * arg_1 + 13], "center",
                                    3 * (uint32)(arg_1 != 0) + 11, *(int64 *)&arg_2, arg_3);
}

// ============================================================================
//  Overlay Pictures
// ============================================================================

// Shows a picture layer with an alpha, or hides it, and records which are on.
int64 set_layer_alpha(int64 row_alpha, int64 arg_1, int arg_2, double amount_1) {
    int64 result, value_1;
    int value_2;

    result = 104LL * arg_2;
    if (*(uint32 *)(arg_1 + result + 5104)) {
        value_1 = arg_1 + result + 5032;
        value_2 = 1 << arg_2;
        if (amount_1 <= 0.0) {
            AT(uint32, arg_1, 7008) &= ~value_2;
        } else {
            set_flash_property(row_alpha, value_1, "alpha", 5u, *(int64 *)&amount_1);
            AT(uint32, arg_1, 7008) |= value_2;
        }
        return set_flash_property(row_alpha, value_1, "visible", 2u, amount_1 > 0.0);
    }
    return result;
}

// Shows a picture or vector frame stream in masked Flash layers.
int64 draw_live_overlay_picture(int64 row_alpha, int64 arg_1, int arg_2, float *pointer_1, int64 arg_3, int arg_4, vec_f4 vector_1_in,
                                vec_f4 vector_2_in, vec_f4 vector_3_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, row_alpha_2, row_alpha_3, value_3, value_6, row_alpha_4, value_7, value_10, row_alpha_5, value_13, value_16, value_20,
        row_alpha_8, value_22;
    int64 text, value_23, value_24, value_25;
    bool value_2, value_11;
    int value_4, value_5, value_8, value_9, row_alpha_6, value_17, value_18, fnv1a_checksum, value_21, value_26;
    int is_flash_object_valid_2;
    uint32 value_12, value_15, value_19, row_alpha_7, row_alpha_9;
    uint64 value_14, i;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_12;
    double amount_2, flash_number, amount_3;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec128 vector_11;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint128 *pointer_4;
    float *pointer_5;
    float *pointer_6;
    uint64 *pointer_7;
    uint64 buffer_1[3];
    float *pointer_8;
    uint128 *pointer_9;

    amount_3 = amount_1;
    pointer_8 = pointer_1;
    vector_10 = vector_2;
    vector_12 = vector_1;
    value_1 = arg_1;
    row_alpha_2 = row_alpha;
    value_23 = arg_1;
    vector_11 = vector_3;
    if (integrity_block_frame) {
        value_2 = AT(uint32, arg_1, 40) == 0;
        pointer_2 = (uint32 *)(arg_1 + 40);
        LOW8(row_alpha) = 1;
        pointer_9 = (uint128 *)(arg_1 + 16);
        if (value_2)
            goto LABEL_11;
        goto LABEL_10;
    }
    pointer_9 = (uint128 *)(arg_1 + 16);
    pointer_2 = (uint32 *)(arg_1 + 40);
    LOW8(row_alpha) = is_menu_shutting_down != 0;
    if (AT(uint32, arg_1, 40)) {
        LOW8(row_alpha) = 1;
        if (!is_menu_shutting_down) {
            if (AT(uint64, arg_1, 352) == (*(uint64 *)0x92000008F8)) {
                row_alpha_3 = row_alpha_2;
                value_3 = arg_3;
                value_4 = arg_4;
                value_5 = arg_2;
                is_flash_object_valid_2 = is_flash_object_valid(arg_1 + 16);
                vector_3.m128_u64[0] = vector_11.m128_u64[0];
                arg_2 = value_5;
                value_1 = value_23;
                arg_4 = value_4;
                pointer_2 = (uint32 *)(arg_1 + 40);
                row_alpha_2 = row_alpha_3;
                arg_3 = value_3;
                LOW32(row_alpha) = 0;
                if (is_flash_object_valid_2)
                    goto LABEL_11;
            } else {
                LOW32(row_alpha) = 0;
            }
        }
    LABEL_10:
        row_alpha_9 = row_alpha;
        value_6 = value_1;
        row_alpha = row_alpha_2;
        row_alpha_4 = row_alpha_2;
        value_7 = arg_3;
        value_8 = arg_4;
        value_9 = arg_2;
        pointer_3 = pointer_2;
        destroy_overlay_objects(row_alpha, value_6);
        vector_3.m128_u64[0] = vector_11.m128_u64[0];
        arg_2 = value_9;
        LOW8(row_alpha) = row_alpha_9;
        value_1 = value_23;
        arg_4 = value_8;
        pointer_2 = pointer_3;
        row_alpha_2 = row_alpha_4;
        arg_3 = value_7;
    }
LABEL_11:
    if (*(double *)vector_3.m128_u64 <= 0.0 || !arg_2 || (uint8)row_alpha) {
        if (AT(uint8, value_1, 388)) {
            value_12 = 0;
            set_flash_property(row_alpha_2, pointer_9, "visible", 2u, 0);
            track_overlay_shown_count(value_1, 0);
            AT(uint8, value_1, 388) = 0;
            return value_12;
        }
        return 0;
    }
    value_2 = *pointer_2 == 0;
    value_24 = arg_3;
    value_26 = arg_4;
    if (!value_2) {
        value_25 = 1;
        goto LABEL_16;
    }
    if ((*(uint64 *)0x9200000800))
        pointer_7 = (uint64 *)((*(uint64 *)0x9200000800) + 31744LL);
    else
        pointer_7 = 0;
    for (i = 16; i < 0x131; i += 48LL)
        clear_flash_value(value_1 + i);
    AT(uint64, value_1, 352) = (*(uint64 *)0x92000008F8);
    AT(uint32, value_1, 384) = 0;
    AT(uint64, value_1, 376) = 0;
    AT(uint8, value_1, 390) = 0;
    AT(uint16, value_1, 388) = 0;
    if (!pointer_7 || *pointer_7 != 0x52554C4258464748LL || !(uint32)create_flash_object(row_alpha_2, pointer_9, "flash.display.Sprite"))
        return 0;
    wide_2 = pointer_9[1];
    wide_1 = *pointer_9;
    vector_8 = (Vec128)pointer_9[2];
    wide_3 = wide_1;
    wide_4 = wide_2;
    if ((uint8)game_21516D0(row_alpha_2, (*(uint64 *)0x9200001038), pointer_7 + 44, "getChildIndex", pointer_7 + 2, 1))
        flash_number = get_flash_number((int64)(pointer_7 + 44));
    else
        flash_number = 0.0;
    set_flash_number(&vector_9, flash_number);
    value_25 = 2;
    invoke_flash_method(row_alpha_2, 0x9200001018LL, "addChildAt", &wide_3, 2u);
    if (create_picture_loader(row_alpha_2, value_1 + 64, value_1 + 112, "img://0/-583927178"))
        invoke_flash_method(row_alpha_2, pointer_9, "addChild", value_1 + 112, 1u);
    value_22 = 0;
    buffer_1[0] = value_1 + 160;
    buffer_1[1] = value_1 + 256;
    while (value_22 != 2) {
        text = buffer_1[value_22];
        if ((uint32)create_flash_object(row_alpha_2, text, "flash.display.Shape")) {
            invoke_flash_method(row_alpha_2, pointer_9, "addChild", text, 1u);
            get_flash_member(row_alpha_2, text, "graphics", text + 48);
        }
        ++value_22;
    }
    set_flash_member(row_alpha_2, value_1 + 112, "mask", value_1 + 160);
    vector_3.m128_u64[0] = vector_11.m128_u64[0];
    LOW32(arg_3) = value_24;
LABEL_16:
    if ((uint32)arg_3 && is_emote_wheel_open != 0 && (*(uint64 *)GAME_DAFABB0) > 0 && (*(uint64 *)GAME_DAFABB4) > 0) {
        value_10 = value_1;
        if ((int64 (*)(int64, int64, uint64 *, int64, int64, int))(*(uint64 *)GAME_A7DF5A0) == hook_menu_image_draw) {
            row_alpha_5 = row_alpha_2;
            value_11 = AT(uint32, value_10, 232) != 0;
            goto LABEL_24;
        }
    } else {
        value_10 = value_1;
    }
    row_alpha_5 = row_alpha_2;
    value_11 = 0;
LABEL_24:
    row_alpha_6 = value_11;
    value_13 = value_10;
    value_2 = vector_12.m128d_f64[0] == AT(double, value_10, 360);
    row_alpha_9 = value_11;
    if (!value_2 || vector_10.m128d_f64[0] != AT(double, value_10, 368) || *(double *)vector_3.m128_u64 != AT(double, value_10, 376) ||
        value_11 != AT(uint8, value_10, 389)) {
        value_14 = 0;
        *(double *)&wide_3 = vector_12.m128d_f64[0];
        *((uint64 *)&wide_3 + 1) = *(uint64 *)&vector_10.m128d_f64[0];
        *(uint64 *)&wide_4 = vector_3.m128_u64[0];
        *((uint64 *)&wide_4 + 1) = vector_3.m128_u64[0];
        *(uint64 *)&vector_4.m128d_f64[0] = vector_3.m128_u64[0];
        *(uint64 *)&vector_4.m128d_f64[1] = vector_3.m128_u64[0];
        vector_8 =
            v_divpd((Vec128)(*(uint128 *)&PUT_DOWN(v_unpcklpd(vector_12, vector_10)) ^ JOIN128(0x8000000000000000LL, 0x8000000000000000LL)),
                    vector_4);
        vector_5 = (Vec128)(*(uint64 *)GAME_DAFABB0);
        HIGH32(vector_5.m128d_f64[0]) = (*(uint64 *)GAME_DAFABB4);
        vector_6.m128d_f64[0] = 1.0;
        vector_6.m128d_f64[1] = 1.0;
        vector_7 = v_divpd(v_divpd((Vec128)pictures_block_241640, v_cvtdq2pd(vector_5)), vector_4);
        LOW32(vector_4.m128d_f64[0]) = value_11;
        HIGH32(vector_4.m128d_f64[0]) = value_11;
        LOW32(vector_4.m128d_f64[1]) = value_11;
        HIGH32(vector_4.m128d_f64[1]) = value_11;
        vector_9 = v_blendvpd(vector_6, vector_7, (Vec128)v_psllq((Vec128)vector_4, 63));
        while (value_14 != 8) {
            pointer_4 = (uint128 *)(value_10 + 112);
            if (value_14 < 4)
                pointer_4 = pointer_9;
            set_flash_property(row_alpha_5, pointer_4, (int64) * (&pointer_23fb00 + (value_14 & 3)), 5u, *((uint64 *)&wide_3 + value_14));
            ++value_14;
        }
        value_13 = value_23;
        LOW32(arg_3) = value_24;
        row_alpha_6 = row_alpha_9;
        AT(double, value_23, 360) = vector_12.m128d_f64[0];
        AT(double, value_13, 368) = vector_10.m128d_f64[0];
        AT(uint64, value_13, 376) = vector_11.m128_u64[0];
    }
    *(uint64 *)&vector_12.m128d_f64[0] = row_alpha_5;
    value_15 = 0;
    value_16 = value_13;
    if (row_alpha_6) {
        value_15 = 0x80000000;
        if (!AT(uint8, value_13, 390)) {
            value_17 = arg_3;
            invoke_flash_method(*(int64 *)&vector_12.m128d_f64[0], value_13 + 112, "load", value_13 + 64, 1u);
            LOW32(arg_3) = value_17;
            AT(uint8, value_13, 390) = 1;
        }
    }
    pointer_5 = pointer_8;
    value_18 = arg_3;
    fnv1a_checksum = compute_fnv1a_checksum(pointer_8, 4 * (int)arg_3);
    value_19 = ((uint32)(int64)(amount_3 * 1000.0) << 12) ^ fnv1a_checksum ^ value_15 ^ (31 * value_26) | 1;
    if (value_19 != AT(uint32, value_13, 384)) {
        draw_vector_frame(*(int64 *)&vector_12.m128d_f64[0], value_13 + 208, 0, pointer_5, value_18, 1.0);
        row_alpha_7 = row_alpha_9;
        value_20 = value_13 + 304;
        pointer_6 = pointer_5;
        amount_2 = amount_3;
        if (!row_alpha_9)
            amount_2 = (1.0 - amount_3) * 0.6 + amount_3;
        row_alpha_8 = *(uint64 *)&vector_12.m128d_f64[0];
        value_21 = value_24;
        if (amount_3 < 0.0)
            value_21 = 0;
        draw_vector_frame(*(int64 *)&vector_12.m128d_f64[0], value_20, value_26, pointer_6, value_21, amount_2);
        set_flash_property(row_alpha_8, value_16 + 112, "visible", 2u, row_alpha_7);
        AT(uint32, value_16, 384) = value_19;
    }
    track_overlay_shown_count(value_16, row_alpha_9);
    if (!AT(uint8, value_16, 388)) {
        set_flash_property(*(int64 *)&vector_12.m128d_f64[0], pointer_9, "visible", 2u, 1);
        AT(uint8, value_16, 388) = 1;
    }
    return (uint32)value_25;
}

// Removes an overlay sprite from the stage and releases its Flash values.
int64 destroy_overlay_objects(int64 row_alpha, int64 arg_1) {
    int64 value_1, i, j, result;

    track_overlay_shown_count(arg_1, 0);
    if (AT(uint64, arg_1, 352) == (*(uint64 *)0x92000008F8) && is_flash_object_valid(arg_1 + 16))
        invoke_flash_method(row_alpha, 0x9200001018LL, "removeChild", arg_1 + 16, 1u);
    value_1 = 0;
    for (i = 0; i < AT(int, arg_1, 8); ++i) {
        release_flash_value(value_1 + *(uint64 *)arg_1);
        value_1 += 48;
    }
    for (j = 304; j > 15; j -= 48)
        release_flash_value(arg_1 + j);
    AT(uint64, arg_1, 352) = 0;
    AT(uint32, arg_1, 384) = 0;
    result = 0;
    AT(uint8, arg_1, 390) = 0;
    AT(uint8, arg_1, 388) = 0;
    return result;
}

// Keeps a shared counter of shown overlays up to date.
int64 track_overlay_shown_count(int64 arg_1, int arg_2) {
    int64 result;
    int value_1;

    if ((*(uint64 *)0x9200000800))
        result = (*(uint64 *)0x9200000800) + 31744LL;
    else
        result = 0;
    if (AT(uint32, arg_1, 392) != blur_release_generation) {
        AT(uint32, arg_1, 392) = blur_release_generation;
        AT(uint8, arg_1, 389) = 0;
    }
    if (result && *(uint64 *)result == 0x52554C4258464748LL) {
        value_1 = AT(char, arg_1, 389);
        if (arg_2 != value_1) {
            atomic_add((volatile int32 *)GAME_C30D454, arg_2 - value_1);
            AT(uint32, result, 992) += arg_2 - AT(char, arg_1, 389);
            AT(uint8, arg_1, 389) = arg_2;
        }
    }
    return result;
}

// Draws one frame of packed line, circle and polygon commands.
int64 draw_vector_frame(int64 row_alpha, int64 effect_shape_layer, int arg_1, float *pointer_1, int arg_2, double amount_1) {
    int64 effect_shape_layer_2, row_alpha_2, result, value_3;
    int value_1, value_2, i;
    double amount_2;
    float *pointer_2;
    float *pointer_3;
    const char *text;
    float *pointer_4;

    effect_shape_layer_2 = effect_shape_layer;
    row_alpha_2 = row_alpha;
    call_shape_method(row_alpha, effect_shape_layer, "clear", 0, 0.0, 0.0, 0.0);
    result = arg_2;
    pointer_2 = &pointer_1[arg_2];
    pointer_4 = pointer_2;
    amount_2 = (double)arg_1;
    while (pointer_1 < pointer_2) {
        value_1 = (int)*pointer_1;
        result = (uint32)(2 * value_1);
        if (value_1 == 2)
            result = 5;
        if (value_1 == 1)
            result = 3;
        if (value_1 < 1)
            break;
        pointer_3 = pointer_1 + 1;
        if (pointer_2 - (pointer_1 + 1) < (int)result)
            break;
        value_3 = (int)result;
        call_shape_method(row_alpha_2, effect_shape_layer_2, "beginFill", 2u, amount_2, amount_1, 0.0);
        if (value_1 == 1) {
            call_shape_method(row_alpha_2, effect_shape_layer_2, "drawCircle", 3u, pointer_1[1], pointer_1[2], pointer_1[3]);
        } else if (value_1 == 2) {
            add_round_rect_to_shape(row_alpha_2, effect_shape_layer_2, pointer_1[1], pointer_1[2], pointer_1[3], pointer_1[4],
                                    (float)(pointer_1[5] + pointer_1[5]));
        } else {
            value_2 = 0;
            for (i = 0; value_1 + 1 != i; ++i) {
                text = "lineTo";
                if (!i)
                    text = "moveTo";
                call_shape_method(row_alpha, effect_shape_layer, text, 2u, pointer_3[2 * value_2], pointer_3[2 * value_2 + 1], 0.0);
                if (++value_2 == value_1)
                    value_2 = 0;
            }
        }
        row_alpha_2 = row_alpha;
        effect_shape_layer_2 = effect_shape_layer;
        call_shape_method(row_alpha, effect_shape_layer, "endFill", 0, 0.0, 0.0, 0.0);
        result = value_3;
        pointer_2 = pointer_4;
        pointer_1 = &pointer_3[value_3];
    }
    return result;
}

// Applies a colour transform to one of the menu's pictures.
int64 tint_picture_child(int64 row_alpha, int arg_1, uint32 hsv_to_rgb) {
    int64 value_1, result, i, value_3;
    int value_2;
    char *text_1;

    value_1 = 48LL * arg_1;
    text_1 = (char *)&picture_flash_values + value_1 + 1104;
    if (*(uint32 *)((char *)&picture_flash_values + value_1 + 1128) ||
        (result = get_flash_member(row_alpha, (int64)&picture_flash_values + value_1 + 672, "transform",
                                   (int64)&picture_flash_values + value_1 + 1104),
         (uint32)result)) {
        value_3 = (int64)text_1;
        value_2 = 16;
        for (i = 0; i != 3; ++i) {
            set_flash_number_property(row_alpha, &data_30f240, (int64)pointer_23faa0[i], (double)(uint8)(hsv_to_rgb >> value_2) / 255.0);
            value_2 -= 8;
        }
        return set_flash_member(row_alpha, value_3, "colorTransform", &data_30f240);
    }
    return result;
}

// Loads a picture into a Loader and applies a colour transform when the id or tint changes.
int64 update_tinted_picture(int64 row_alpha, int64 text, int64 text_2, int64 text_3, int64 text_4, int *pointer_1) {
    int64 row_alpha_2, i, value_4, j, value_6, value_9;
    uint32 value_1, value_2, value_8;
    int value_3, value_5, value_7;
    double amount_1, amount_2;
    uint8 *append_string_2;
    uint8 *append_string_3;
    int64 *pointer_2;
    uint32 *pointer_3;

    row_alpha_2 = row_alpha;
    if (*pointer_1 != value_7) {
        if (!is_game_object_alive(0x6D1CC0F2D54799BBLL)) {
            value_2 = 0;
            int_30d560 = menu_frame_counter | 1;
            return value_2;
        }
        append_string_2 = append_string(pictures_data_311f40, "img://7862371198674901435/");
        append_string_3 = append_string_2;
        if (value_7 < 0) {
            *append_string_2 = 45;
            append_string_3 = append_string_2 + 1;
            value_1 = -value_7;
        } else {
            value_1 = value_7;
        }
        if (value_1 >= 0xA)
            append_string_3 = append_number(append_string_3, value_1 / 0xA);
        *append_string_3 = (value_1 % 0xA) | 0x30;
        append_string_3[1] = 0;
        row_alpha_2 = row_alpha;
        set_flash_property(row_alpha, text, "url", 6u, pictures_data_311f40);
        if (*pointer_1)
            invoke_flash_method(row_alpha, text_2, "unload", 0, 0);
        invoke_flash_method(row_alpha, text_2, "load", text, 1u);
        *pointer_1 = value_7;
    }
    value_6 = text_2;
    if (*pointer_3 != value_8) {
        if (!AT(uint32, text_3, 24))
            game_214F9B0(row_alpha_2, text_3, "flash.geom.ColorTransform", 0, 0, 0);
        if (!AT(uint32, text_4, 24))
            get_flash_member(row_alpha_2, text_2, "transform", text_4);
        value_3 = 16;
        pointer_2 = (int64 *)pointer_23faa0;
        for (i = 0; i != 12; i += 4) {
            value_5 = value_3;
            amount_1 = (double)(uint8)(value_8 >> value_3) / 255.0;
            if ((value_8 & 0x2000000) != 0)
                amount_1 = -((double)(uint8)(value_8 >> value_3) / 255.0);
            amount_2 = 0.0;
            value_4 = *(int *)((char *)&pictures_data_2c48f4 + i);
            if ((value_8 & 0x2000000) != 0)
                amount_2 = (double)(uint8)(value_8 >> value_3) / 255.0 * 255.0;
            set_flash_property(row_alpha, text_3, *pointer_2, 5u, *(int64 *)&amount_1);
            set_flash_property(row_alpha, text_3, (int64)&pictures_data_2c48f4 + value_4, 5u, *(int64 *)&amount_2);
            ++pointer_2;
            value_3 = value_5 - 8;
        }
        set_flash_member(row_alpha, text_4, "colorTransform", text_3);
        *pointer_3 = value_8;
    }
    value_2 = 1;
    for (j = 0; j != 40; j += 8)
        set_flash_property(row_alpha, value_6, *(int64 *)((char *)&pointer_23fac0 + j), 5u, AT(uint64, value_9, j));
    return value_2;
}

// Shows or hides one tinted icon slot.
int64 show_tinted_icon(int64 row_alpha, uint32 arg_1, uint32 arg_2, int arg_3, int arg_4, int arg_5) {
    int64 result, value_1, value_2, text;
    int64 *pointer_1;

    result = arg_2;
    value_1 = arg_1;
    value_2 = 6LL * arg_1;
    if (LOW32(tinted_icon_slots[value_2 + 76])) {
        pointer_1 = &tinted_icon_slots[value_2 + 73];
        if ((uint32)result) {
            if ((uint32)update_tinted_picture(row_alpha, (int64)&data_3199a8, (int64)pointer_1, (int64)&tinted_icon_slots[value_2 + 91],
                                              (int64)&tinted_icon_slots[value_2 + 109], (int *)&tinted_icon_slots[127] + value_1)) {
                text = 1;
                return set_flash_property(row_alpha, pointer_1, "visible", 2u, text);
            }
            int_319ba8 = 1;
        }
        text = 0;
        return set_flash_property(row_alpha, pointer_1, "visible", 2u, text);
    }
    return result;
}

// Probably: keeps a loader layer for one cached picture current and frees old textures.
int64 update_live_picture_layer(int64 row_alpha, uint32 arg_1, int arg_2, int64 *pointer_1) {
    int64 picture_slot_buffer, value_1, value_2, value_5, helper_picture_buffer, row_alpha_2, value_11, texture_data_buffer,
        texture_data_buffer_2, value_14, value_15, texture_data_buffer_3, text_2, row_alpha_3;
    int64 value_16;
    uint32 value_3, value_10;
    bool value_4;
    int value_6, value_7, value_8, value_9, value_12, value_13;
    int128 wide_1, wide_2, wide_3;
    double flash_number;
    Vec256 vector_1;
    uint8 *append_string_2;
    Vec256 *pointer_2;
    char *text;
    uint128 buffer_1[3];
    uint8 buffer_2[56];

    LOW32(text_2) = arg_2;
    picture_slot_buffer = get_picture_slot_buffer(arg_1);
    value_1 = *pointer_1;
    *pointer_1 = 0;
    if (picture_slot_buffer) {
        value_16 = value_1;
        value_2 = *(uint64 *)picture_slot_buffer;
        row_alpha_3 = row_alpha;
        if (value_2 == 0x31464C434658474CLL) {
            if (AT(uint64, picture_slot_buffer, 8) != (*(uint64 *)0x9200001008) || AT(int, picture_slot_buffer, 144) <= 0)
                goto LABEL_12;
            set_flash_property(row_alpha_3, picture_slot_buffer + 64, "visible", 2u, 0);
            release_flash_value(picture_slot_buffer + 64);
            release_flash_value(picture_slot_buffer + 16);
            value_2 = *(uint64 *)picture_slot_buffer;
        } else if (value_2 == 0x32464C434658474CLL) {
            if (AT(uint64, picture_slot_buffer, 8) == (*(uint64 *)0x9200001008)) {
            LABEL_15:
                if (arg_1 == 2) {
                    value_5 = menu_effect_objects + 3856;
                    if (!menu_effect_objects)
                        value_5 = 0;
                } else if (arg_1 - 4 > 5) {
                    value_5 = 0x9200001018LL;
                } else if (arg_1 == 4) {
                    value_5 = 0x9200002000LL;
                } else if (arg_1 == 6) {
                    value_5 = 0x9200002060LL;
                } else if (arg_1 < 8) {
                    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -31744) {
                        if (arg_1 == 7) {
                            if ((*(uint64 *)0x9200000800))
                                value_14 = (*(uint64 *)0x9200000800) + 31744LL;
                            else
                                value_14 = 0;
                            value_5 = value_14 + 512;
                        } else {
                            if ((*(uint64 *)0x9200000800))
                                value_15 = (*(uint64 *)0x9200000800) + 31744LL;
                            else
                                value_15 = 0;
                            value_5 = value_15 + 408;
                        }
                    } else {
                        value_5 = 0;
                    }
                } else {
                    value_5 = menu_effect_objects + 4000;
                    if (arg_1 == 8)
                        value_5 = menu_effect_objects + 4320;
                    if (!menu_effect_objects)
                        value_5 = 0;
                }
                value_6 = AT(uint32, picture_slot_buffer, 144);
                if (value_6 != 0 || (uint32)text_2 == 0) {
                    if (value_6 > 0) {
                        value_7 = AT(uint32, picture_slot_buffer, 148);
                        row_alpha_2 = row_alpha_3;
                        goto LABEL_43;
                    }
                } else {
                    if (!is_flash_object_valid(0x9200002E70LL))
                        goto LABEL_63;
                    if (!value_5)
                        goto LABEL_63;
                    if (!is_flash_object_valid(value_5))
                        goto LABEL_63;
                    AT(uint32, picture_slot_buffer, 144) = -1;
                    append_string_2 = append_string((uint8 *)(picture_slot_buffer + 120), "img://0/");
                    append_number(append_string_2, 2 * arg_1 + 1936745603);
                    if (!create_picture_loader(row_alpha_3, picture_slot_buffer + 16, picture_slot_buffer + 64, picture_slot_buffer + 120))
                        goto LABEL_63;
                    vector_1 = block_245140;
                    wide_3 = 0u;
                    if (arg_1 == 10)
                        helper_picture_buffer = 0x9200002060LL;
                    else
                        helper_picture_buffer = get_helper_picture_buffer() + 64;
                    wide_1 = AT(uint128, picture_slot_buffer, 64);
                    wide_2 = AT(uint128, picture_slot_buffer, 80);
                    buffer_1[2] = AT(uint128, picture_slot_buffer, 96);
                    buffer_1[0] = wide_1;
                    buffer_1[1] = wide_2;
                    set_flash_number(buffer_2, 0.0);
                    if (value_5 == 0x9200001018LL) {
                        if (!(uint8)game_21516D0(row_alpha_3, (*(uint64 *)0x9200001038), &vector_1, "getChildIndex", helper_picture_buffer,
                                                 1))
                            goto LABEL_63;
                        flash_number = get_flash_number(&vector_1);
                        set_flash_number(buffer_2, flash_number + 1.0);
                    }
                    row_alpha_2 = row_alpha_3;
                    text = "addChildAt";
                    if (arg_1 == 2)
                        text = "addChild";
                    if ((uint32)invoke_flash_method(row_alpha_3, value_5, text, buffer_1, (uint32)(arg_1 != 2) + 1)) {
                        set_flash_property(row_alpha_2, picture_slot_buffer + 64, "alpha", 5u, 0x3F847AE147AE147BLL);
                        value_7 = 1;
                        if ((uint32)invoke_flash_method(row_alpha_2, picture_slot_buffer + 64, "load", picture_slot_buffer + 16, 1u)) {
                            AT(uint64, picture_slot_buffer, 144) = 0x100000001LL;
                        LABEL_43:
                            value_4 = value_7 == (uint32)text_2;
                            value_8 = text_2;
                            if (!value_4) {
                                set_flash_property(row_alpha_2, picture_slot_buffer + 64, "visible", 2u, (uint32)text_2);
                                AT(uint32, picture_slot_buffer, 148) = value_8;
                            }
                            if (value_8) {
                                value_9 = data_2bf2e0[2 * arg_1];
                                value_10 = data_2bf2e0[2 * arg_1 + 1];
                                value_11 = AT(uint64, picture_slot_buffer, 112);
                                text_2 = data_2bf2e0[2 * arg_1 + 1];
                                texture_data_buffer = get_texture_data_buffer(value_11, value_9, value_10, (uint32 *)buffer_1);
                                if (texture_data_buffer) {
                                    value_12 = buffer_1[0];
                                    if (LOW32(buffer_1[0]) <= 8 * value_9) {
                                        if (AT(uint32, picture_slot_buffer, 144) == 1) {
                                            texture_data_buffer_3 = texture_data_buffer;
                                            set_flash_property(row_alpha_3, picture_slot_buffer + 64, "alpha", 5u, 0x3FF0000000000000LL);
                                            texture_data_buffer = texture_data_buffer_3;
                                            AT(uint32, picture_slot_buffer, 144) = 2;
                                        }
                                        *pointer_1 = texture_data_buffer;
                                        *((uint32 *)pointer_1 + 2) = value_12;
                                        *((uint32 *)pointer_1 + 3) = value_9;
                                        *((uint32 *)pointer_1 + 4) = 0;
                                        value_13 = text_2;
                                        *((uint32 *)pointer_1 + 5) = text_2;
                                        if (arg_1 > 3) {
                                            pointer_1[5] = 0;
                                            texture_data_buffer_2 = texture_data_buffer;
                                            if (value_16 != texture_data_buffer) {
                                            LABEL_67:
                                                value_3 = 1;
                                                clear_dirty_tiles(pointer_1, 0, value_13);
                                                pointer_1[6] = texture_data_buffer_2;
                                                ++*((uint32 *)pointer_1 + 8);
                                                return value_3;
                                            }
                                        } else {
                                            pointer_2 = (Vec256 *)(long_3104a8 + 4762052);
                                            pointer_1[5] = long_3104a8 + 4762052;
                                            if (value_16 != texture_data_buffer) {
                                                texture_data_buffer_2 = texture_data_buffer;
                                                if (pointer_1[6] != texture_data_buffer)
                                                    memset(pointer_2, 0xFFu, (uint32)(4 * value_13));
                                                goto LABEL_67;
                                            }
                                        }
                                        return 0;
                                    }
                                }
                            }
                        }
                    }
                }
            LABEL_63:
                value_3 = 0;
                value_4 = value_16 == 0;
                goto LABEL_64;
            }
            goto LABEL_12;
        }
        if (value_2 != 0x32464C434658474CLL && value_2 != 0x31464C434658474CLL) {
        LABEL_14:
            AT(uint128, picture_slot_buffer, 120) = 0u;
            AT(uint128, picture_slot_buffer, 136) = 0u;
            AT(uint128, picture_slot_buffer, 104) = 0u;
            AT(uint128, picture_slot_buffer, 120) = 0u;
            AT(uint128, picture_slot_buffer, 72) = 0u;
            AT(uint128, picture_slot_buffer, 88) = 0u;
            AT(uint128, picture_slot_buffer, 40) = 0u;
            AT(uint128, picture_slot_buffer, 56) = 0u;
            AT(uint128, picture_slot_buffer, 8) = 0u;
            AT(uint128, picture_slot_buffer, 24) = 0u;
            *(uint64 *)picture_slot_buffer = 0x32464C434658474CLL;
            AT(uint64, picture_slot_buffer, 8) = (*(uint64 *)0x9200001008);
            pointer_1[6] = 0;
            goto LABEL_15;
        }
    LABEL_12:
        if (AT(uint64, picture_slot_buffer, 112))
            call_object_method_24(AT(uint64, picture_slot_buffer, 112));
        goto LABEL_14;
    }
    value_3 = 0;
    value_4 = value_1 == 0;
LABEL_64:
    LOW8(value_3) = !value_4;
    return value_3;
}

// ============================================================================
//  Preview Keys
// ============================================================================

// Reads the published kind and value of the highlighted row.
int64 get_highlighted_preview_item(uint32 *pointer_1) {
    int64 value_1, result;

    value_1 = 16 * (int_2f9270 & 1u);
    result = *(uint64 *)((char *)&data_2f9250 + value_1);
    if (pointer_1)
        *pointer_1 = *(uint32 *)((char *)&data_2f9250 + value_1 + 8);
    return result;
}

// Returns the preview data and kind for a wardrobe row.
int64 get_preview_for_wardrobe_item(int64 arg_1, uint32 *pointer_1) {
    uint32 wardrobe_item;
    int64 wardrobe_item_2, value_1, current_wardrobe_preview_table, i, value_2;
    int value_3, loaded_model_index;

    if ((int)arg_1 < 0) {
        *pointer_1 = 0;
        return 0;
    }
    wardrobe_item = get_wardrobe_item_by_index(arg_1);
    if ((wardrobe_item & 0xFFFFFF00) != 0x100) {
        *pointer_1 = 0;
        if (wardrobe_item <= 0x1FF)
            goto LABEL_7;
        return 0;
    }
    wardrobe_item_2 = wardrobe_item;
    wardrobe_item = data_281ff0[wardrobe_item - 256];
    *pointer_1 = 0;
    value_1 = data_270560[2 * wardrobe_item_2 - 511];
    if (value_1)
        return value_1;
LABEL_7:
    current_wardrobe_preview_table = wardrobe_preview_table;
    for (i = 0;; i += 16) {
        value_2 = i + 16;
        if (i == 528)
            break;
        value_3 = AT(uint8, wardrobe_preview_table, i);
        if (wardrobe_item == value_3) {
            *pointer_1 = *(uint8 *)(wardrobe_preview_table + value_2 - 15);
            return *(uint64 *)(current_wardrobe_preview_table + value_2 - 8);
        }
    }
    loaded_model_index = get_loaded_model_index(wardrobe_item);
    if (loaded_model_index < 0)
        return 0;
    *pointer_1 = data_284240[loaded_model_index];
    return *(uint64 *)(long_2d1738 + 8LL * (uint32)loaded_model_index);
}

// Returns the key of the highlighted mission for its picture.
int64 get_mission_preview_key(int arg_1) {
    int64 current_selected_mission_index, result;
    int value_1;
    uint8 *pointer_1;

    if (menu_page_number == 217) {
        current_selected_mission_index = selected_mission_index;
        return *((uint64 *)&data_278410 + 3 * current_selected_mission_index + 1);
    } else {
        result = 0;
        if (menu_page_number == 216) {
            pointer_1 = (uint8 *)&pictures_data_278422;
            current_selected_mission_index = 0;
            value_1 = 0;
            while (current_selected_mission_index != 111) {
                if (selected_mission_category == *pointer_1) {
                    if (value_1 == arg_1)
                        return *((uint64 *)&data_278410 + 3 * current_selected_mission_index + 1);
                    ++value_1;
                }
                ++current_selected_mission_index;
                pointer_1 += 24;
            }
        }
    }
    return result;
}

// Returns preview data for a row of two item list pages.
int64 get_list_row_preview(uint32 arg_1, int arg_2, uint32 *pointer_1) {
    uint32 value_1;
    int page_row_count;
    int64 result;
    int64 *pointer_2;

    if (arg_1 == 18)
        value_1 = arg_2 + *(uint16 *)&text_26ea10[12 * option_list_page_id + 4] - 391;
    else
        value_1 = arg_2 + data_270fc0[6 * selected_second_table_list + 2];
    *pointer_1 = arg_1 == 15;
    if (arg_2 < 0)
        return 0;
    page_row_count = get_page_row_count(arg_1);
    result = 0;
    if (arg_2 < page_row_count && (value_1 & 0x80000000) == 0) {
        if (arg_1 == 18) {
            if (value_1 < 0x105) {
                pointer_2 = &long_2d1720;
                return *(uint64 *)(*pointer_2 + 8LL * value_1);
            }
            return 0;
        }
        result = 0;
        if (arg_1 == 15 && value_1 <= 0x158) {
            pointer_2 = &long_2d1718;
            return *(uint64 *)(*pointer_2 + 8LL * value_1);
        }
    }
    return result;
}

// Returns preview data for the highlighted vehicle.
int64 get_vehicle_preview(int64 arg_1) {
    int nth_class_vehicle;

    nth_class_vehicle = get_nth_class_vehicle(arg_1);
    if (nth_class_vehicle < 0)
        return 0;
    else
        return *(uint64 *)(vehicle_preview_table + 8LL * (uint32)nth_class_vehicle);
}

// Looks up preview data and kind for a wheel or clothing row.
int64 get_wheel_preview(int64 arg_1, int *pointer_1) {
    int value_1, current_category_hash;
    int64 value_2, value_3;
    uint32 value_4;

    if (is_special_wheel_category())
        value_1 = 3;
    else
        value_1 = 3 * ((uint32)get_current_category_hash() == -1573278670) + 1;
    *pointer_1 = value_1;
    value_2 = pictures_long_2d1730;
    value_3 = pictures_long_2d1728;
    current_category_hash = get_current_category_hash();
    value_4 = 0;
    if (current_category_hash != 0 && (int)arg_1 >= 0 && (int)arg_1 < livery_sticker_split_count)
        value_4 = *(uint32 *)(model_entry_table + 8LL * (uint32)arg_1);
    return binary_search_value(value_2, value_3, 1282, value_4);
}

// Returns preview data for the item on the highlighted row.
uint64 get_row_item_preview(int arg_1, uint32 *pointer_1) {
    int to_model_index, value_1, value_2, value_4, available_model, value_6;
    uint64 result;
    int64 current_model_entry_table, value_3, current_sorted_item_indices, current_brand_group_start_offsets, current_category_item_order,
        current_selected_item_category, value_5;

    to_model_index = map_row_to_model_index(arg_1);
    if (to_model_index >= 0)
        return find_item_preview_key(*(uint32 *)(model_entry_table + 8LL * (uint32)to_model_index), pointer_1);
    if (menu_page_number != 23)
        return 0;
    result = 0;
    if (arg_1 <= 0)
        return result;
    current_selected_item_category = (uint32)selected_item_category;
    if (item_index_build_state)
        return result;
    value_1 = category_first_values[selected_item_category];
    if (!value_1)
        return 0;
    value_2 = arg_1 + category_name_offsets[selected_item_category] - 1;
    if (arg_1 <= value_1) {
        value_5 = value_2;
        value_6 = *(uint16 *)(brand_group_sizes + 2LL * value_2);
    } else {
        value_6 = category_sorted_counts[selected_item_category];
        value_5 = value_2;
    }
    current_model_entry_table = model_entry_table;
    value_3 = 0;
    value_4 = category_first_values[selected_item_category];
    current_sorted_item_indices = sorted_item_indices;
    current_brand_group_start_offsets = brand_group_start_offsets;
    current_category_item_order = category_item_order;
    result = 0;
    while (!result && (int)value_3 < value_6) {
        if (arg_1 <= value_1)
            available_model = find_available_model_in_group(
                *(uint16 *)(current_sorted_item_indices + 2 * (value_3 + *(uint16 *)(current_brand_group_start_offsets + 2 * value_5))));
        else
            available_model =
                *(uint16 *)(current_category_item_order + 2 * (value_3 + category_sorted_starts[current_selected_item_category]));
        result = find_item_preview_key(*(uint32 *)(current_model_entry_table + 8LL * available_model), pointer_1);
        ++value_3;
        value_1 = value_4;
    }
    return result;
}

// Checks whether the current category is one of two hashes.
int64 is_special_wheel_category(void) {
    return (uint32)get_current_category_hash() == -2141352176 || (uint32)get_current_category_hash() == -1866137849;
}

// Returns the hash of the selected category.
int64 get_current_category_hash(void) {
    int64 result;

    result = 0;
    if ((uint32)open_menu_page_id <= 0x7A)
        return data_271590[2 * open_menu_page_id];
    return result;
}

// Finds a picture key for a hash in one of two tables.
uint64 find_item_preview_key(uint32 arg_1, uint32 *pointer_1) {
    uint64 result;
    char *item_part_record;

    result = binary_search_value(&pictures_data_284470, &pictures_data_2849a0, 332, arg_1);
    *pointer_1 = 3;
    if (!result) {
        item_part_record = find_item_part_record(arg_1);
        result = arg_1 | 0xA27A27A200000000LL;
        if (!item_part_record)
            return 0;
    }
    return result;
}

// Binary searches the built-in table for an item's part record.
char *find_item_part_record(uint32 arg_1) {
    int value_1, value_2, value_5, value_6;
    int64 value_3;
    uint32 value_4;
    char *result;

    value_1 = 10925;
    result = 0;
    value_2 = 0;
    while (value_2 <= value_1) {
        value_3 = (uint32)(value_1 + value_2) >> 1;
        value_4 = pictures_data_285400[value_3];
        if (value_4 == arg_1)
            return (char *)&pictures_data_28fec0 + 4 * pictures_data_2b43d0[value_3];
        value_5 = value_3 + 1;
        value_6 = value_3 - 1;
        if (value_4 < arg_1) {
            value_6 = value_1;
            value_2 = value_5;
        }
        value_1 = value_6;
    }
    return result;
}

// Collects the sorted unique part keys of an item.
int64 collect_item_part_keys(int64 arg_1, int64 arg_2) {
    int value_1, value_2, value_4;
    int64 value_3, value_5, value_6, i, j;
    uint64 value_7;
    char *item_part_record;
    uint8 *packed_part;
    uint32 buffer_1[18];

    item_part_record = find_item_part_record(arg_1);
    value_1 = 0;
    if (item_part_record) {
        value_2 = (uint8)*item_part_record;
        value_3 = 4;
    } else {
        value_3 = 0;
        value_2 = 0;
    }
    packed_part = (uint8 *)&item_part_record[value_3];
LABEL_5:
    value_4 = value_1;
    value_5 = value_1 & (uint32) ~(value_1 >> 31);
    while (value_2-- != 0) {
        packed_part = parse_packed_part(packed_part, buffer_1);
        value_6 = buffer_1[0];
        for (i = 0;; ++i) {
            if (value_5 == i) {
                value_1 = 22;
                if (value_4 == 22)
                    goto LABEL_5;
                goto LABEL_15;
            }
            value_7 = data_2b9930[buffer_1[0]];
            if (*(uint64 *)(arg_2 + 8 * i) >= value_7)
                break;
        }
        if (*(uint64 *)(arg_2 + 8 * i) != value_7 && value_4 != 22) {
            LOW32(value_5) = i;
        LABEL_15:
            for (j = value_4; j > (int)value_5; --j)
                *(uint64 *)(arg_2 + 8 * j) = *(uint64 *)(arg_2 + 8 * j - 8);
            *(uint64 *)(arg_2 + 8LL * (int)value_5) = data_2b9930[value_6];
            value_1 = value_4 + 1;
            goto LABEL_5;
        }
    }
    return (uint32)value_4;
}

// Decodes one packed part entry and returns the next position.
uint8 *parse_packed_part(uint8 *packed_part, int64 arg_1) {
    uint8 value_1;
    uint8 *result;

    value_1 = packed_part[1];
    *(uint32 *)arg_1 = *packed_part | ((value_1 & 0xF) << 8);
    AT(uint32, arg_1, 4) = (value_1 >> 4) & 7;
    result = packed_part + 6;
    AT(uint64, arg_1, 8) = packed_part + 2;
    if ((value_1 & 0x80u) != 0) {
        AT(uint16, arg_1, 24) = *((uint16 *)packed_part + 7);
        AT(uint64, arg_1, 16) = *(uint64 *)result;
        AT(uint32, arg_1, 26) = *((uint32 *)packed_part + 4);
        return packed_part + 20;
    }
    return result;
}

// Probably: stores a new target value and resets the pending one.
int64 set_preview_target(int64 arg_1) {
    int64 result;

    if ((uint32)long_2ff780) {
        if (!(uint32)teleport_state) {
            stop_held_native_effect();
            result = get_game_timer_value();
        }
        LOW32(long_2ff780) = 0;
    }
    int_2ecea0 = 0;
    LOW32(long_2ff778) = arg_1;
    return result;
}

extern Vec256 ymmword_2EAA68;

// Probably: checks the entity still matches the stored one.
int64 is_same_preview_target(int64 job_entity) {
    int64 result;
    bool value_1;
    uint64 buffer_1[2];

    if (!get_ped_vehicle((int128 *)job_entity, buffer_1)) {
        value_1 = LOW32(ymmword_2EAA68.m256_f32[6]) == 0;
    LABEL_7:
        LOW8(result) = value_1;
        return (uint8)result;
    }
    LOW8(result) = 0;
    if (LOW32(ymmword_2EAA68.m256_f32[6]) && LOW32(ymmword_2EAA68.m256_f32[6]) == int_2ff764) {
        if (buffer_1[0] != long_2ff740) {
            LOW8(result) = 0;
            return (uint8)result;
        }
        value_1 = buffer_1[1] == long_2ff748;
        goto LABEL_7;
    }
    return (uint8)result;
}

// Frees the resource held by a record and zeroes it.
int64 release_preview_record(int64 arg_1) {
    int64 result;

    if (AT(uint32, arg_1, 32)) {
        result = is_blip_pool_ready();
        if ((uint32)result) {
            result = has_waypoint(AT(uint32, arg_1, 32));
            if ((uint32)result)
                result = remove_or_refresh_blip(AT(uint32, arg_1, 32));
        }
    }
    AT(uint64, arg_1, 64) = 0;
    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    return result;
}

// ============================================================================
//  Decoding Pictures
// ============================================================================

// Checks the loader's shared memory block for a ready picture in this slot.
int64 is_helper_picture_ready(uint32 arg_1) {
    int64 value_1;
    int theme_picture_id;
    uint64 *pointer_1;

    LOW32(value_1) = 0;
    if ((*(uint64 *)0x9200000800))
        pointer_1 = (uint64 *)((*(uint64 *)0x9200000800) + 14848LL);
    else
        pointer_1 = 0;
    theme_picture_id = get_theme_picture_id(arg_1, is_menu_in_alternate_style);
    if (theme_picture_id) {
        if (pointer_1) {
            if (*pointer_1 == 0x3147504858464748LL) {
                if (*((uint32 *)pointer_1 + arg_1 + 74) != theme_picture_id || !pointer_1[arg_1 + 20] ||
                    (LOW32(value_1) = 1, !*((uint8 *)pointer_1 + arg_1 + 448)) && *((uint32 *)pointer_1 + arg_1 + 49)) {
                    LOW32(value_1) = 0;
                    if (*((uint32 *)pointer_1 + arg_1 + 110) == theme_picture_id)
                        return pointer_1[arg_1 + 53] != 0;
                }
            }
        }
    }
    return (uint32)value_1;
}

// Expands 6 bit palette indices into RGBA pixels.
int64 decode_indexed_picture(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result, value_2, value_3, value_6, value_9, value_10;
    bool value_1;
    uint32 value_4, value_7, value_8;
    int16 value_5;
    uint8 *pointer_1;

    result = 0;
    value_1 = arg_3 == 0;
    pointer_1 = &pictures_data_2c0c70;
    if (!arg_3)
        pointer_1 = &pictures_data_2c0d30;
    value_2 = 12288;
    if (value_1)
        value_2 = 0;
    value_3 = long_2ff720 + value_2;
    value_4 = 0;
    while (value_4 != 0x4000) {
        value_5 = result;
        result = (uint32)(result + 4);
        value_6 = value_5 & 0x1FC;
        value_7 = (uint32)(*(uint16 *)(value_3 + 3LL * (value_4 >> 2)) | (*(uint8 *)(value_3 + 3LL * (value_4 >> 2) + 2) << 16)) >>
                  (6 * (value_4 & 3));
        value_8 = value_4++;
        value_9 = 3LL * (value_7 & 0x3F);
        value_10 = arg_1 + arg_2 * (value_8 >> 7);
        AT(uint16, value_6, value_10) = *(uint16 *)&pointer_1[value_9];
        *(uint8 *)(value_6 + value_10 + 2) = pointer_1[value_9 + 2];
        *(uint8 *)(value_6 + value_10 + 3) = -1;
    }
    return result;
}

// Decodes Huffman coded run and back reference data.
int64 decode_compressed_bytes(int64 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4) {
    uint32 value_1, decode_huffman_symbol_2, value_2, decode_huffman_symbol_3, decode_huffman_symbol_4, decode_huffman_symbol_5, value_9;
    bool value_3;
    int64 value_4, value_7, value_8;
    int value_5, value_6;
    uint32 buffer_1[11];

    value_1 = 0;
    buffer_1[0] = 0;
    while (arg_2 > value_1) {
        value_9 = 0;
        decode_huffman_symbol_2 = decode_huffman_symbol(arg_3, arg_4, buffer_1, 0);
        value_2 = decode_huffman_symbol_2 + 1;
        if (decode_huffman_symbol_2 >= 0x80)
            value_2 = decode_huffman_symbol_2 - 124;
        if (decode_huffman_symbol_2 > 0xFF || value_2 > arg_2 - value_1)
            return value_9;
        if (decode_huffman_symbol_2 > 0x7F) {
            decode_huffman_symbol_5 = decode_huffman_symbol(arg_3, arg_4, buffer_1, 2);
            decode_huffman_symbol_4 = decode_huffman_symbol(arg_3, arg_4, buffer_1, 3);
            if (decode_huffman_symbol_5 > 0xFF)
                return value_9;
            if (decode_huffman_symbol_4 > 0xFF)
                return value_9;
            value_5 = decode_huffman_symbol_5 | (decode_huffman_symbol_4 << 8);
            if (value_5 - 1 >= value_1)
                return value_9;
            value_6 = -value_5;
            while (1) {
                value_3 = value_2-- == 0;
                if (value_3)
                    break;
                value_7 = value_6 + value_1;
                value_8 = value_1++;
                AT(uint8, arg_1, value_8) = AT(uint8, arg_1, value_7);
            }
        } else {
            while (1) {
                value_3 = value_2-- == 0;
                if (value_3)
                    break;
                decode_huffman_symbol_3 = decode_huffman_symbol(arg_3, arg_4, buffer_1, 1);
                if (decode_huffman_symbol_3 > 0xFF)
                    return value_9;
                value_4 = value_1++;
                AT(uint8, arg_1, value_4) = decode_huffman_symbol_3;
            }
        }
    }
    return (buffer_1[0] + 7) >> 3 == arg_4;
}

// Reads bits until one Huffman symbol is complete.
int64 decode_huffman_symbol(int64 arg_1, uint32 arg_2, uint32 *pointer_1, int arg_3) {
    uint32 value_1;
    int64 result, value_2;
    char value_3;

    value_1 = *pointer_1;
    LOW32(result) = arg_3 | 0x100;
    while (1) {
        value_2 = value_1 >> 3;
        if ((uint32)value_2 >= arg_2)
            break;
        value_3 = value_1++;
        result = pictures_data_2bf310[2 * (uint32)result - 512 + ((AT(uint8, arg_1, value_2) >> (~value_3 & 7)) & 1)];
        *pointer_1 = value_1;
        if ((uint32)result <= 0xFF)
            return result;
    }
    return 256;
}

// Returns the picture area in the helper's shared memory.
int64 get_helper_picture_buffer(void) {
    int64 result;

    result = (*(uint64 *)0x9200000800) + 16128LL;
    if (!(*(uint64 *)0x9200000800))
        return 0;
    return result;
}

// Checks a picture block's magic, size and pitch.
int64 is_valid_picture_header(int64 arg_1, uint32 arg_2) {
    int64 result;
    int value_1;
    int64 value_2, value_3;

    result = 0;
    if (*(uint32 *)arg_1 == 1396852311 && AT(uint32, arg_1, 4) == 1 && !((AT(uint32, arg_1, 24) == 0) | AT(uint32, arg_1, 24) & 1)) {
        value_1 = AT(uint16, arg_1, 28);
        if (AT(uint16, arg_1, 28)) {
            value_2 = AT(uint16, arg_1, 30);
            if ((uint16)value_1 < 0x801u && (uint16)(value_2 - 1) < 0x800u) {
                value_3 = AT(uint32, arg_1, 32);
                if ((value_3 & 3) == 0 && (uint32)value_3 >= 4 * value_1)
                    return value_2 * value_3 <= (uint64)arg_2;
            }
        }
    }
    return result;
}

// ============================================================================
//  Drawing Text
// ============================================================================

// Probably: builds a game graphics resource for that entry and swaps out the old one.
int64 create_asset_texture(int64 arg_1, int arg_2, int64 *pointer_1, uint32 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_11, value_12, value_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    char value_4, value_8;
    bool value_9, value_10;
    uint64 *named_asset_entry;
    int128 *pointer_2;
    uint64 *pointer_3;
    uint128 buffer_1[5];
    int128 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_12 = 0;
    named_asset_entry = find_named_asset_entry(arg_1, &value_12, buffer_1);
    *pointer_1 = (int64)named_asset_entry;
    if (!named_asset_entry)
        return 0;
    value_13 = arg_4;
    value_11 = 1;
    wide_6 = 0u;
    wide_7 = 0u;
    wide_4 = 0u;
    wide_5 = 0u;
    wide_2 = 0u;
    wide_3 = 0u;
    pointer_4 = &buffer_1[arg_2];
    ((void (*)(int64, uint64, int128 *, int64, uint64, int64, double))game_164F750)(value_12, 0, &wide_2, 1, 0, value_1, 0.0);
    wide_1 = wide_3;
    value_2 = arg_3;
    pointer_2 = pointer_4;
    value_3 = value_13;
    value_4 = *(uint8 *)(*((uint64 *)&wide_3 + 1) + 16LL);
    *(uint8 *)(*((uint64 *)&wide_3 + 1) + 16LL) = 1;
    game_164F2D0(*((uint64 *)&wide_1 + 1), pointer_2, value_2, pointer_1, value_3, 1);
    value_8 = *(uint8 *)(*((uint64 *)&wide_1 + 1) + 16LL);
    *(uint8 *)(*((uint64 *)&wide_1 + 1) + 16LL) = value_4;
    if (*(uint8 *)(*(uint64 *)(arg_1 - 384) + 17LL)) {
        value_9 = (*(uint8 *)(*((uint64 *)&wide_1 + 1) + 17LL))-- == 1;
        pointer_2 = (int128 *)value_9;
        value_10 = !value_9;
        (*(void (**)(uint64, bool))(**((uint64 **)&wide_1 + 1) + 160LL))(*((uint64 *)&wide_1 + 1), value_9);
        *(uint8 *)(*((uint64 *)&wide_1 + 1) + 16LL) = 0;
        if (!value_10)
            *(uint32 *)(*((uint64 *)&wide_1 + 1) + 20LL) = 0;
    }
    if ((uint64)wide_1) {
        pointer_2 = &wide_2;
        AT(uint8, wide_1, 16) = wide_4;
        (*(void (**)(uint64))(*(uint64 *)wide_1 + 184LL))(wide_1);
    }
    pointer_3 = *(uint64 **)(arg_1 - 384);
    if (pointer_3 != (uint64 *)wide_1 && *pointer_3 == GAME_A7B0EA0)
        game_138EC30(pointer_3, pointer_2, value_5, value_6, value_7);
    *(uint64 *)(arg_1 - 384) = wide_1;
    return value_8 == 2;
}

// Probably: fetches a 512 by 256 texture from a stored asset.
int64 get_menu_texture(void) {
    return find_texture_by_size(pictures_long_2eba28, 512, 256);
}

// Walks an asset to its texture and checks width and height.
int64 find_texture_by_size(int64 arg_1, int arg_2, int arg_3) {
    int64 pointer_checked_2, pointer_checked_3, pointer_checked_4, result;
    uint64 *pointer_checked;

    if (!arg_1)
        return 0;
    pointer_checked = (uint64 *)read_pointer_checked(arg_1 + 16);
    if (!pointer_checked)
        return 0;
    if (*pointer_checked != GAME_A7E5C50)
        return 0;
    pointer_checked_2 = read_pointer_checked((int64)(pointer_checked + 12));
    if (!pointer_checked_2)
        return 0;
    pointer_checked_3 = read_pointer_checked(pointer_checked_2);
    if (!pointer_checked_3)
        return 0;
    pointer_checked_4 = pointer_checked_3;
    if (arg_2 != AT(uint16, pointer_checked_3, 56))
        return 0;
    result = 0;
    if (arg_3 == AT(uint16, pointer_checked_4, 58))
        return pointer_checked_4;
    return result;
}

// Validates a texture object and returns its data pointer and size.
int64 get_texture_data_buffer(int64 arg_1, int arg_2, uint32 arg_3, uint32 *pointer_1) {
    int64 value_1, result, value_4;
    uint32 value_2, value_3;
    uint64 *pointer_2;
    int64 *pointer_3;

    if (arg_1)
        pointer_2 = *(uint64 **)(arg_1 + 16);
    else
        pointer_2 = 0;
    if (!(uint32)is_valid_pointer(pointer_2))
        return 0;
    if (*pointer_2 != GAME_A7E5C50)
        return 0;
    pointer_3 = (int64 *)pointer_2[12];
    if (!(uint32)is_valid_pointer(pointer_3))
        return 0;
    value_1 = *pointer_3;
    if (!(uint32)is_valid_pointer(*pointer_3))
        return 0;
    value_2 = 0;
    if (*(uint64 *)value_1 != GAME_A798C50)
        return 0;
    value_3 = AT(uint32, value_1, 84);
    if (arg_3)
        value_2 = value_3 / arg_3;
    if (arg_2 != AT(uint16, value_1, 56) || arg_3 != AT(uint16, value_1, 58) || AT(uint8, value_1, 63) != 28)
        return 0;
    result = 0;
    if (AT(uint8, value_1, 66) == 1 && value_2 >= 4 * arg_2 && value_2 * arg_3 == value_3 && (value_2 & 3) == 0) {
        value_4 = AT(uint64, value_1, 24);
        if ((uint32)is_valid_pointer(value_4)) {
            result = value_4;
            *pointer_1 = value_2;
            return result;
        }
        return 0;
    }
    return result;
}

// Creates a texture of a given size through the game and checks its layout.
int64 create_paint_texture(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1, value_3, value_4, value_7, value_9, value_10;
    uint32 value_2, value_5;
    int is_valid, value_6;
    int128 wide_1, wide_2;
    int16 value_8;
    uint16 buffer_1[3];

    value_1 = 0;
    buffer_1[0] = arg_2;
    value_9 = arg_2;
    buffer_1[1] = arg_3;
    buffer_1[2] = 1;
    wide_2 = 0u;
    value_7 = 0x100001C01LL;
    value_8 = 0;
    wide_1 = 0u;
    value_2 = 1;
    value_3 =
        ((int64 (*)(uint64, uint16 *, int64, uint64, int64, int64, int128 *, uint64))game_1FCBCD0)(0, buffer_1, 1, 0, 264, 1, &wide_2, 0);
    if (!(uint32)is_valid_pointer(value_3) || *(uint64 *)value_3 != GAME_A798C50) {
        *(uint64 *)arg_1 = value_3;
    LABEL_6:
        value_4 = 0;
        goto LABEL_7;
    }
    value_1 = AT(uint32, value_3, 84);
    *(uint64 *)arg_1 = value_3;
    if (!(uint32)value_1) {
        value_1 = 0;
        goto LABEL_6;
    }
    value_4 = AT(uint64, value_3, 24);
LABEL_7:
    AT(uint64, arg_1, 8) = value_4;
    value_10 = value_1;
    value_5 = (uint32)value_1 / arg_3;
    AT(uint32, arg_1, 16) = value_5;
    is_valid = is_valid_pointer(value_4);
    value_6 = value_9;
    if (!is_valid || AT(uint32, value_3, 56) != ((uint32)value_9 | (arg_3 << 16)) || AT(uint8, value_3, 63) != 28 ||
        AT(uint8, value_3, 66) != 1 || (value_5 & 3) != 0 || value_5 < 4 * (int)value_9 || arg_3 * value_5 != (uint32)value_10 ||
        !(uint32)is_valid_pointer(AT(uint64, value_3, 40))) {
        write_log_line("painted: no texture of %u x %u (%x)", value_6, arg_3, value_3);
        return 0;
    }
    return value_2;
}

// Creates a small texture and converts its pixel data into it.
void create_atlas_texture(volatile int32 **pointer_1, volatile int64 *pointer_2, uint32 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int64 value_2, value_3, value_7, value_10, j, value_15, value_21;
    uint64 value_4, value_5, value_8, value_9, value_18, value_22;
    uint32 value_11, value_12, i, value_14, value_17;
    int decode_compressed_bytes_2, value_16, value_19;
    bool value_13;
    volatile int32 *value_1;
    volatile int32 *value_6;
    uint128 *pointer_3;
    uint32 buffer_1[2];
    volatile int32 **value_20;

    if (pointer_2 || arg_3 && ((128 - arg_2) | (128 - arg_1)) <= 0x7F && arg_4 == 4 * arg_1 * arg_2 && arg_1 * arg_2 < 0x1001) {
        value_1 = 0;
        LOW32(value_22) = arg_4;
        value_21 = arg_3;
        value_20 = pointer_1;
        buffer_1[0] = arg_1;
        buffer_1[1] = arg_2;
        value_2 = 1;
        value_3 = game_92E1900(1, 1, buffer_1, 0, 0, 0);
        if (!value_3) {
        LABEL_12:
            *value_20 = value_1;
            return;
        }
        value_6 = (volatile int32 *)value_3;
        value_7 = AT(uint64, value_3, 56);
        if (!value_7 || (pointer_3 = *(uint128 **)(value_7 + 24)) == 0 || *(uint32 *)value_7 != arg_1 || AT(uint32, value_7, 4) != arg_2 ||
            (value_8 = AT(uint64, value_7, 8), value_9 = 4 * arg_1, value_8 < value_9) || !pointer_2 && (value_5 = HIGH32(value_8)) != 0 ||
            (value_2 = arg_2, value_4 = arg_2 * value_8, AT(uint64, value_7, 16) < value_4)) {
        LABEL_11:
            (*(void (**)(volatile int32 *, int64, uint64, uint64))(*(uint64 *)value_6 + 24LL))(value_6, value_2, value_4, value_5);
            value_1 = 0;
            goto LABEL_12;
        }
        value_10 = value_21;
        if (pointer_2 == 0 || value_21 == 0) {
            if (!pointer_2) {
                value_17 = 0;
                value_22 = AT(uint64, value_7, 8);
                while (1) {
                    value_13 = value_2-- == 0;
                    if (value_13)
                        break;
                    value_18 = value_9;
                    memcpy(pointer_3, (char *)(value_10 + value_17), value_9);
                    pointer_3 = (uint128 *)((char *)pointer_3 + value_22);
                    value_10 = value_21;
                    value_9 = value_18;
                    value_17 += value_18;
                }
            LABEL_35:
                value_1 = value_6;
                goto LABEL_12;
            }
            if (!value_21) {
                value_19 = AT(uint64, value_7, 8);
                memset(*(Vec256 **)(value_7 + 24), 0, value_4);
                LOW32(value_8) = value_19;
            LABEL_32:
                if (!atomic_compare_exchange(pointer_2, value_6, 0))
                    atomic_increment(value_6 + 2);
                write_log_line("atlas image %ux%u %x pitch %u", arg_1, arg_2, (uint32)value_6, value_8);
                goto LABEL_35;
            }
        } else {
            value_11 = value_22;
            value_22 = AT(uint64, value_7, 8);
            value_2 = arg_1 * arg_2;
            decode_compressed_bytes_2 = decode_compressed_bytes(pointer_3, value_2, value_21, value_11);
            value_8 = value_22;
            if (!decode_compressed_bytes_2)
                goto LABEL_11;
        }
        value_12 = arg_2;
        for (i = arg_1 * arg_2 - 1;; i -= arg_1) {
            value_13 = value_12-- == 0;
            if (value_13)
                break;
            value_14 = i;
            for (j = 4LL * arg_1 - 4; j != -4; j -= 4) {
                value_15 = value_14--;
                value_16 = j;
                *(uint32 *)((char *)pointer_3 + value_8 * value_12 + (value_16 & 0xFFFFFFFC)) =
                    (1118481 * (*((uint8 *)pointer_3 + value_15) >> 4)) | (285212672 * (*((uint8 *)pointer_3 + value_15) & 0xF));
            }
        }
        goto LABEL_32;
    }
    *pointer_1 = 0;
}

// Copies a stored 64 by 64 icon into a pitched buffer.
int64 copy_icon_to_texture(char *icon_pixels, int64 arg_1, uint32 arg_2) {
    int64 result, value_1;
    uint64 value_2;
    const void *pointer_1;
    char *icon_pixels_2;

    result = arg_1;
    value_1 = 0;
    value_2 = shared_helper_state + ((uint64)arg_2 << 14) + 49948;
    while (value_1 != 0x4000) {
        pointer_1 = (const void *)(value_2 + value_1);
        icon_pixels_2 = icon_pixels;
        icon_pixels += result;
        value_1 += 256;
        copy_memory(icon_pixels_2, pointer_1, 0x100u);
    }
    return result;
}

// Frees the pending textures and resets an overlay's state.
int64 reset_overlay_textures(int64 arg_1) {
    uint64 cpu_timestamp;
    int64 value_1, result, value_3;
    uint32 value_2;

    if (int_2cba88)
        destroy_overlay_objects(arg_1, &pointer_2cba60);
    LOW32(cpu_timestamp) = overlay_picture_set;
    if (!overlay_picture_set)
        cpu_timestamp = read_cpu_timestamp() >> 21;
    value_1 = 0;
    value_2 = ((int)cpu_timestamp + 1) % 0x2EE0u;
    result = ((int)cpu_timestamp + 1) / 0x2EE0u;
    overlay_picture_set = value_2;
    while (value_1 != 5) {
        value_3 = atomic_exchange(&overlay_atlas_textures[value_1], 0);
        if (value_3)
            result = call_object_method_24(value_3);
        ++value_1;
    }
    long_2ff468 = 0;
    int_2ff45c = 0;
    return result;
}

// Draws one line of text into a bitmap with optional shadow or outline.
int64 draw_software_text_line(double *pointer_1, uint32 arg_1, int64 text, uint32 arg_2, uint32 arg_3, double amount_1, double amount_2,
                              double amount_3, double amount_4, vec_f4 vector_1_in, double amount_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    bool value_1, value_5;
    int theme_font_index, active_theme_id, shifted_accent_color_2;
    uint32 value_2, shifted_accent_color, value_3, value_4;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    double amount_6, amount_7, row_top_position, row_top_position_2, amount_8;
    uint32 *theme_settings_block;
    double *pointer_2;
    uint32 buffer_1[244];
    uint32 buffer_2[19];
    double *pointer_3;

    value_1 = *(uint64 *)pointer_1 == 0;
    amount_6 = amount_5;
    value_4 = arg_3;
    vector_6 = vector_1;
    amount_7 = amount_4;
    row_top_position = amount_3;
    row_top_position_2 = amount_2;
    amount_8 = amount_1;
    value_3 = arg_2;
    pointer_3 = pointer_1;
    if (value_1)
        theme_font_index = -1;
    else
        theme_font_index = get_theme_font_index(arg_1);
    active_theme_id = get_active_theme_id();
    value_2 = 0;
    if (theme_font_index >= 0) {
        value_5 = (arg_1 | active_theme_id ^ 0x21) == 0;
        shifted_accent_color = get_shifted_accent_color(value_3);
        if ((uint32)shape_text_with_font(buffer_1, theme_font_index, text, shifted_accent_color)) {
            vector_2 = (Vec128) * (uint64 *)&row_top_position_2;
            vector_2.m128d_f64[0] = row_top_position_2 - amount_8;
            vector_3.m128d_f64[1] = vector_6.m128d_f64[1];
            vector_3.m128d_f64[0] = vector_6.m128d_f64[0] * (double)(int)buffer_1[240] * 0.0009765625;
            vector_4.m128d_f64[1] = vector_6.m128d_f64[1];
            vector_4.m128d_f64[0] = vector_6.m128d_f64[0] * ((row_top_position_2 - amount_8) / vector_3.m128d_f64[0]);
            vector_5 = v_blendvpd(vector_6, vector_4, v_cmpltsd(vector_2, vector_3));
            if (!arg_1) {
                vector_6 = vector_5;
                shifted_accent_color_2 = get_shifted_accent_color(13);
                theme_settings_block = get_theme_settings_block();
                set_shaped_text_fade(buffer_1, shifted_accent_color_2, (theme_settings_block[10] >> 12) & 1);
                vector_5 = vector_6;
            }
            if (active_theme_id == 53) {
                draw_styled_bitmap_text(pointer_3, buffer_1, arg_1 == 0 || value_3 == 25, value_4, amount_8, row_top_position_2,
                                        row_top_position, amount_7, vector_5.m128d_f64[0], amount_6);
            } else {
                pointer_2 = pointer_3;
                vector_6 = vector_5;
                if (value_5) {
                    init_text_outline_style(buffer_2, 1056809, 255, 0, *(double *)&menu_pixel_scale * 2.8 * pointer_3[3]);
                } else {
                    init_text_shadow_style(buffer_2, pointer_3, 0);
                    if (active_theme_id != 51) {
                        render_text_plain(pointer_2, buffer_1, theme_font_index, value_4, 1, amount_8, row_top_position_2, row_top_position,
                                          amount_7, vector_6.m128d_f64[0], amount_6);
                        return 1;
                    }
                }
                render_shaped_text(pointer_2, buffer_1, theme_font_index, value_4, 255, buffer_2, amount_8, row_top_position_2,
                                   row_top_position, amount_7, vector_6.m128d_f64[0], amount_6);
            }
            return 1;
        }
    }
    return value_2;
}

// Probably: stores a new fade position in a shaped text.
uint64 set_shaped_text_fade(uint32 *pointer_1, int shifted_accent_color, uint32 arg_1) {
    uint64 result;

    if (pointer_1[241]) {
        if (pointer_1[80] != shifted_accent_color) {
            result = ((arg_1 | 0x200000000uLL) - 1) >> 32;
            pointer_1[242] = result;
            pointer_1[243] = shifted_accent_color;
        }
    }
    return result;
}

// Draws text with one of the outline or shadow styles.
int64 draw_styled_bitmap_text(int64 arg_1, int64 text, int arg_2, uint32 arg_3, double amount_1, double row_top_position,
                              double row_top_position_2, double amount_2, double fit_text_scale_2, double amount_3) {
    double amount_4, amount_5, fit_text_scale_3, amount_6, row_top_position_3, row_top_position_4, amount_7;
    int shifted_accent_color, value_1;
    uint32 value_2;
    uint32 *pointer_1;
    uint8 buffer_1[76];

    amount_5 = amount_3;
    value_2 = arg_3;
    fit_text_scale_3 = fit_text_scale_2;
    amount_6 = amount_2;
    row_top_position_3 = row_top_position_2;
    row_top_position_4 = row_top_position;
    amount_7 = amount_1;
    if (arg_2 == 1) {
        amount_4 = 2.4;
        shifted_accent_color = get_shifted_accent_color(8);
        value_1 = 220;
    } else {
        amount_4 = 1.2;
        shifted_accent_color = 0;
        value_1 = 178;
    }
    pointer_1 = 0;
    init_text_outline_style(buffer_1, shifted_accent_color, value_1, 0, amount_4 * *(double *)&menu_pixel_scale * AT(double, arg_1, 24));
    if (arg_2)
        pointer_1 = (uint32 *)buffer_1;
    return render_shaped_text(arg_1, (uint32 *)text, 3, value_2, 240, pointer_1, amount_7, row_top_position_4, row_top_position_3, amount_6,
                              fit_text_scale_3, amount_5);
}

// Fills an outline style with colour, alpha and pixel offsets.
int64 init_text_outline_style(int64 arg_1, int arg_2, int arg_3, int arg_4, double amount_1) {
    int64 result;
    int value_1, value_2;
    bool value_3;
    Vec256 vector_1, vector_2;
    uint32 value_4;
    int128 wide_1;

    result = arg_1;
    value_1 = 12;
    if (amount_1 <= 12.0)
        value_1 = (int)(amount_1 + 0.5);
    value_2 = 1;
    if (amount_1 >= 1.0)
        value_2 = value_1;
    value_3 = arg_4 == 0;
    *(uint32 *)result = arg_2;
    AT(uint32, result, 4) = arg_3;
    vector_1 = v256_pmovsxbd(*(Vec128 *)&pictures_long_242828);
    AT(uint32, result, 8) = 4 * (arg_4 == 0) + 4;
    value_4 = (int)((double)value_2 * 0.7071 + 0.5);
    if (!value_3)
        value_4 = value_2;
    wide_1 = value_4;
    DWORD1(wide_1) = -value_4;
    *(uint128 *)vector_2.m256i_i8 = wide_1;
    vector_2.m256i_i64[2] = 0;
    vector_2.m256i_i64[3] = 0;
    AT(Vec256, result, 12) = v256_permd(vector_1, vector_2);
    AT(uint32, result, 44) = value_2;
    AT(uint32, result, 48) = 0;
    AT(uint32, result, 52) = -value_2;
    AT(uint64, result, 56) = 0;
    AT(uint32, result, 64) = value_2;
    AT(uint32, result, 68) = 0;
    AT(uint32, result, 72) = -value_2;
    return result;
}

// Sets up a shadow style sized to the scale.
int64 init_text_shadow_style(int64 arg_1, int64 arg_2, int arg_3) {
    return init_text_outline_style(arg_1, 0, 159, 1,
                                   pictures_data_241480[arg_3 == 0] * *(double *)&menu_pixel_scale * AT(double, arg_2, 24));
}

// Renders shaped glyphs into a bitmap with colour, gradient and effects.
int64 render_shaped_text(int64 arg_1, uint32 *pointer_1, int theme_font_index, int arg_2, int64 arg_3, uint32 *pointer_2, double amount_1,
                         double row_top_position, double row_top_position_2, double amount_2, double amount_3, double amount_4) {
    Vec128 vector_1, vector_4, vector_5, vector_6, vector_7;
    int64 result, value_2, i, round, round_2, scale_2, value_8, value_9, value_11, value_12, value_13, value_14, value_15, j;
    int64 value_25, value_26, value_28, value_35, value_45, value_50, value_51, value_54, m, value_56, scale_3, value_57, value_60,
        value_61;
    int64 value_63, theme_font_index_3, value_65, value_66, value_68, value_69, value_70, value_78, value_79, value_80, round_8, value_81,
        value_86, value_87;
    int64 value_88, round_9, scale_5, value_92, scale_6;
    double amount_5, amount_7, amount_8, amount_9, row_top_position_3, amount_19, amount_20, amount_27, row_top_position_4;
    float amount_6, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_21, amount_22,
        amount_23, amount_24;
    float amount_25, amount_26, amount_28, amount_29;
    int value_1, value_3, value_4, value_5, value_6, value_7, theme_font_index_2, value_10, value_17, value_18, value_19, value_21,
        value_22, value_23;
    int value_24, value_29, value_30, value_33, value_34, value_36, value_37, value_42, value_43, value_44, value_46, value_47, value_49,
        value_52;
    int round_3, value_58, value_59, value_64, value_67, value_71, value_72, value_73, value_75, value_77, value_82, value_83, value_84,
        value_89;
    int theme_font_index_4, round_10;
    Vec128 vector_2, vector_3;
    uint32 scale, value_16, value_74;
    int128 wide_1, wide_2, wide_3;
    int16 value_20, value_31, value_32, value_38, value_39;
    uint64 value_27, value_53, k, value_62, value_85, value_90, value_91;
    uint16 value_40, value_41;
    int value_48, round_4, round_5, round_6, scale_4, round_7, value_76, round_11;
    uint8 value_55;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint16 *pointer_6;
    void *pointer_7;
    Vec256 *pointer_8;
    char *text_1;
    char *text_2;
    Vec256 *pointer_9;
    float buffer_1[2];
    float buffer_2[2];
    uint32 *pointer_10;
    uint32 *pointer_11;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    result = (uint32)pointer_1[240];
    pointer_11 = pointer_2;
    value_80 = arg_3;
    value_88 = arg_1;
    if ((uint32)result && amount_1 < row_top_position && amount_2 > 0.0 && *(uint64 *)value_88) {
        row_top_position_3 = row_top_position;
        amount_5 = (double)(int)result;
        amount_6 = (float)(int)result;
        amount_7 = (double)arg_2;
        pointer_3 = pointer_1;
        value_1 = 0;
        value_2 = 0;
        theme_font_index_4 = theme_font_index;
        amount_27 = amount_2;
        row_top_position_4 = row_top_position_2;
        amount_8 = AT(double, value_88, 24);
        theme_font_index_3 = theme_font_index;
        value_3 = data_2c45a0[3 * theme_font_index + 1];
        pointer_4 = pointer_11;
        value_4 = 0;
        amount_9 = amount_8 * (row_top_position - amount_1);
        amount_10 = amount_8 * min_double(amount_3, amount_2) * 0.0009765625;
        amount_28 = amount_10;
        *(float *)&amount_5 = amount_9 / amount_5;
        amount_29 = minf(amount_10, *(float *)&amount_5);
        amount_20 = amount_1 * amount_8 + amount_7 * (amount_9 - (float)(amount_29 * amount_6)) * 0.5;
        *(uint64 *)&vector_2.m128d_f64[1] = vector_1.m128_u64[1];
        vector_2.m128d_f64[0] = amount_8 * (amount_2 * amount_4 + row_top_position_2) + (float)((float)value_3 * amount_10) + 0.5;
        value_70 = (uint32)(int)v_roundsd(vector_2, vector_2, 9).m128d_f64[0];
        pointer_5 = pointer_11 + 3;
        while (pointer_4) {
            if (value_2 >= (int)pointer_4[2]) {
                value_1 = value_4;
                break;
            }
            for (i = 0; i != 2; ++i) {
                value_5 = -pointer_5[i];
                if (value_4 > value_5)
                    value_5 = value_4;
                if ((int)pointer_5[i] > value_4)
                    value_5 = pointer_5[i];
                value_4 = value_5;
            }
            pointer_4 = pointer_11;
            ++value_2;
            pointer_5 += 2;
        }
        value_67 = value_1;
        amount_19 = (double)value_1;
        value_6 = AT(uint32, value_88, 12);
        round = (uint32)round_and_clamp(value_6, amount_8 * amount_1 - (double)value_1);
        round_2 = (uint32)round_and_clamp(value_6, amount_8 * row_top_position_3 + amount_19);
        scale = scale_and_clip_row(value_88, row_top_position_4);
        result = scale_and_clip_row(value_88, row_top_position_4 + amount_27);
        wide_1 = *(uint64 *)&amount_20;
        round_9 = round;
        round_8 = round_2;
        scale_2 = (uint32)(value_70 - 384);
        if ((int)(value_70 - scale) < 385)
            scale_2 = scale;
        value_7 = result - scale_2;
        scale_5 = scale_2;
        value_8 = (uint32)(scale_2 + 512);
        if (value_7 < 513)
            value_8 = (uint32)result;
        value_81 = value_8;
        if ((int)round_2 > (int)round) {
            result = value_81;
            if ((int)value_81 > (int)scale_5) {
                pointer_10 = pointer_3;
                theme_font_index_4 <<= 11;
                value_71 = LOW32(amount_28) ^ (31 * LOW32(amount_29));
                value_75 = round_9 - 32;
                value_76 = round_8 + 32;
                value_65 = (int)round_9 - 32;
                value_84 = scale_5 - 32;
                result = (int)round_9 + 1248LL * (int)scale_5;
                value_77 = value_81 + 32;
                value_66 = 642080 - result;
                value_9 = 0;
                while (1) {
                    theme_font_index_2 = theme_font_index_4;
                    if ((int)value_9 >= pointer_3[241])
                        return result;
                    value_10 = 0;
                    wide_2 = wide_1;
                    amount_20 = *(double *)&wide_1;
                    value_86 = (int)value_9;
                    scale_6 = scale_5;
                    value_11 = (uint32)value_81;
                    round_11 = round_9;
                    round_10 = round_8;
                LABEL_26:
                    if (value_10 != 2)
                        break;
                    result = (uint32)(round_11 - round_10);
                    wide_1 = wide_2;
                    LOW32(row_top_position_4) = round_11 - round_10;
                    if (round_11 > round_10) {
                        result = (uint32)(scale_6 - value_11);
                        wide_1 = wide_2;
                        LOW32(amount_27) = scale_6 - value_11;
                        if ((int)scale_6 > (int)value_11) {
                            value_92 = value_9;
                            value_90 = wide_2;
                            round_5 = round_10 - value_67;
                            if (round_10 - value_67 <= (int)round_9)
                                round_5 = round_9;
                            round_6 = value_67 + round_11;
                            if (value_67 + round_11 >= (int)round_8)
                                round_6 = round_8;
                            scale_4 = value_11 - value_67;
                            round_11 = round_6;
                            if ((int)value_11 - value_67 <= (int)scale_5)
                                scale_4 = scale_5;
                            value_63 = (uint32)(value_67 + scale_6);
                            if ((int)value_63 >= (int)value_81)
                                value_63 = (uint32)value_81;
                            result = (uint32)pointer_3[242];
                            scale_6 = value_63;
                            if ((uint32)result == 2) {
                                while (scale_4 < (int)scale_6) {
                                    interpolate_rgb_by_row(pointer_3[value_86 + 80], pointer_3[243], scale_4 - value_11,
                                                           LOW_INT32(amount_27));
                                    result = blit_glyph_coverage(value_88, round_9, scale_5, round_5, round_11, scale_4);
                                    wide_2 = value_90;
                                    ++scale_4;
                                }
                                value_9 = value_92;
                                wide_1 = wide_2;
                            } else if ((uint32)result == 1) {
                                result = 2;
                                value_64 = 2 - round_10;
                                round_7 = round_11;
                                while (round_5 < round_7) {
                                    if (round_5 + 4 < round_7)
                                        round_7 = round_5 + 4;
                                    interpolate_rgb_by_row(pointer_10[value_86 + 80], pointer_10[243], value_64 + round_5,
                                                           LOW_INT32(row_top_position_4));
                                    result = blit_glyph_coverage(value_88, round_9, scale_5, round_5, round_7, scale_4);
                                    round_7 = round_11;
                                    round_5 += 4;
                                }
                                wide_1 = value_90;
                                pointer_3 = pointer_10;
                                value_9 = value_92;
                            } else {
                                result = blit_glyph_coverage(value_88, round_9, scale_5, round_5, round_11, scale_4);
                                wide_1 = value_90;
                                value_9 = value_92;
                            }
                        }
                    }
                }
                value_89 = value_10;
                value_12 = value_86;
                wide_2 = wide_1;
                value_87 = value_11;
            LABEL_28:
                if (value_12 >= (int)pointer_3[241] || pointer_3[value_12 + 80] != pointer_3[value_86 + 80]) {
                    value_92 = value_12;
                    if (!value_89 && round_11 > round_10 && (int)scale_6 > (int)value_87) {
                        value_90 = wide_2;
                        value_58 = round_10 - round_9;
                        if (round_10 <= (int)round_9)
                            value_58 = 0;
                        value_59 = value_87 - scale_5;
                        if ((int)value_87 <= (int)scale_5)
                            value_59 = 0;
                        value_60 = value_59;
                        value_61 = (int)scale_6 - (int)scale_5 + 64;
                        value_62 = round_11 - (value_58 + (int)round_9) + 64;
                        pointer_9 = (Vec256 *)(value_58 + long_3104a8 + 1248LL * value_59 + 602112);
                        while (value_60 < value_61) {
                            memset(pointer_9, 0, value_62);
                            wide_2 = value_90;
                            wide_1 = *(uint64 *)&amount_20;
                            ++value_60;
                            pointer_9 += 39;
                        }
                    }
                    pointer_3 = pointer_10;
                    value_9 = value_92;
                    value_11 = value_87;
                    value_10 = value_89 + 1;
                    goto LABEL_26;
                }
                value_13 = 3724 * theme_font_index_3;
                vector_3 = (Vec128)0x4010000000000000uLL;
                value_14 = *((uint16 *)pointer_3 + value_12);
                value_15 = 3724 * theme_font_index_3 + font_glyph_tables;
                if (!*(uint16 *)(14 * value_14 + value_15 + 2))
                    goto LABEL_100;
                pointer_6 = (uint16 *)(14 * value_14 + value_15);
                value_92 = value_12;
                value_16 = 0;
                vector_3.m128d_f64[0] = *(double *)&wide_2 * 4.0 + 0.5;
                value_17 = (int)v_roundsd(vector_3, vector_3, 9).m128d_f64[0];
                pointer_7 = (void *)(long_3104a8 + 1320960);
                value_68 = long_3104a8;
                value_18 = (((value_17 & 3) << 9) | theme_font_index_2 | value_14) + 1;
                for (j = long_3104a8 + 24LL * ((-1640531535 * (value_18 ^ (uint32)value_71)) >> 22) + 1320960;;
                     j = (int64)pointer_7 + 24 * (value_20 & 0x3FF)) {
                    value_19 = AT(uint32, j, 8);
                    if (!value_19 || value_16 > 0x17)
                        break;
                    if (value_19 == value_18 && *(float *)j == amount_29 && AT(float, j, 4) == amount_28) {
                        value_79 = 3724 * theme_font_index_3;
                        value_38 = AT(uint16, j, 20);
                        value_39 = AT(uint16, j, 22);
                        value_40 = AT(uint16, j, 16);
                        value_41 = AT(uint16, j, 18);
                        goto LABEL_65;
                    }
                    value_20 = ((uint16)((-1640531535 * (value_18 ^ (uint32)value_71)) >> 16) >> 6) + 1 + value_16++;
                }
                amount_11 = (float)(value_17 & 3) * 0.25;
                vector_4 = vector_1;
                value_21 = (int16)pointer_6[5];
                vector_4.m128_f32[0] = (float)(amount_29 * (float)(int16)pointer_6[3]) + amount_11;
                *(float *)&row_top_position_3 = amount_11;
                value_22 = (int)v_roundss(vector_4, vector_4, 9).m128_f32[0];
                vector_5 = vector_1;
                value_82 = value_22;
                vector_5.m128_f32[0] = (float)(amount_29 * (float)value_21) + amount_11;
                value_23 = (int)v_roundss(vector_5, vector_5, 10).m128_f32[0] - value_22;
                if (value_23 > 383)
                    goto LABEL_63;
                vector_6 = (Vec128)LOW32(amount_28);
                vector_6.m128_f32[0] = amount_28 * (float)-(int16)pointer_6[6];
                value_24 = (int)v_roundss(vector_6, vector_6, 9).m128_f32[0];
                vector_6.m128_f32[0] = (float)-(int16)pointer_6[4];
                value_83 = value_24;
                amount_12 = amount_28 * vector_6.m128_f32[0];
                vector_7 = (Vec128)LOW32(amount_28);
                vector_7.m128_f32[0] = amount_12;
                value_25 = (uint32)((int)v_roundss(vector_7, vector_7, 10).m128_f32[0] - value_24);
                if ((uint32)(value_25 - 385) < 0xFFFFFE80) {
                LABEL_63:
                    value_12 = value_92;
                    goto LABEL_100;
                }
                value_72 = value_17;
                value_79 = 3724 * theme_font_index_3;
                value_90 = wide_2;
                if (value_19 || AT(uint32, value_68, 1345536) + (uint32)value_25 * ((value_23 & 0xFFFFFFE0) + 32) >= 0x100001) {
                    j = long_3104a8 + 24LL * ((-1640531535 * (value_18 ^ (uint32)value_71)) >> 22) + 1320960;
                    memset(pointer_7, 0, 0x6004u);
                }
                value_69 = value_25;
                value_74 = (value_23 & 0xFFFFFFE0) + 32;
                value_73 = value_23 + 1;
                clear_coverage_buffer(value_23 + 1, value_25);
                value_26 = *pointer_6;
                value_78 = 0;
                value_91 = 0;
                value_85 = 0;
                value_27 = 0;
                amount_13 = 0.0;
                amount_14 = 0.0;
                value_28 = pictures_long_2d1700 + 4 * value_26 + 2;
                value_29 = 0;
                value_30 = 0;
                *(float *)&amount_19 = (float)value_82;
                amount_18 = -(float)value_83;
                amount_21 = 0.0;
                amount_25 = 0.0;
                amount_22 = 0.0;
                amount_26 = 0.0;
                while (1) {
                    if (value_27 >= pointer_6[1]) {
                        value_34 = value_74;
                        value_35 = value_68;
                        pointer_8 = (Vec256 *)((char *)0x148804LL + value_68 + AT(uint32, value_68, 1345536));
                        *(uint64 *)&row_top_position_4 = (int)(value_69 * value_74);
                        memset(pointer_8, 0, *(uint64 *)&row_top_position_4);
                        accumulate_coverage_to_bytes(pointer_8, value_34);
                        wide_3 = LOW32(amount_28);
                        value_36 = AT(uint32, value_35, 1345536);
                        value_41 = value_69;
                        value_38 = value_82;
                        value_39 = value_83;
                        value_37 = LOW32(row_top_position_4);
                        wide_1 = *(uint64 *)&amount_20;
                        wide_2 = value_90;
                        pointer_3 = pointer_10;
                        value_17 = value_72;
                        *(float *)j = amount_29;
                        AT(uint32, j, 4) = wide_3;
                        AT(uint32, j, 8) = value_18;
                        AT(uint32, j, 12) = value_36;
                        value_40 = value_73;
                        AT(uint16, j, 16) = value_73;
                        AT(uint16, j, 18) = value_41;
                        AT(uint16, j, 20) = value_38;
                        AT(uint16, j, 22) = value_39;
                        AT(uint32, value_35, 1345536) += value_37;
                        theme_font_index_2 = theme_font_index_4;
                    LABEL_65:
                        value_42 = value_39;
                        value_43 = value_75;
                        value_44 = value_38;
                        LOW32(value_45) = value_70 + value_42;
                        value_46 = value_40;
                        value_47 = (value_17 >> 2) + value_44;
                        value_48 = value_47 + value_40;
                        if (value_47 > value_75)
                            value_43 = value_47;
                        if (value_48 >= value_76)
                            value_48 = value_76;
                        value_49 = value_45 + value_41;
                        if (value_49 >= value_77)
                            value_49 = value_77;
                        if (value_89) {
                            value_50 = (int)value_45;
                            value_51 = value_65;
                            value_52 = value_48 - value_43;
                            value_53 = (value_46 + 31) & 0xFFFFFFE0;
                            if (value_84 > (int)value_45)
                                LOW32(value_45) = value_84;
                            value_45 = (int)value_45;
                            if (value_47 > value_65)
                                value_51 = value_47;
                            text_1 = (char *)0x148804LL + long_3104a8 + value_51 + value_53 * ((int)value_45 - value_50) - value_47;
                            value_54 = value_66 + long_3104a8 + value_51 + 1248LL * (int)value_45;
                            while (value_45 < value_49) {
                                text_2 = &text_1[AT(uint32, j, 12)];
                                if (value_52 == AT(uint16, j, 16)) {
                                    for (k = 0; k < value_53; k += 32LL)
                                        AT(Vec256, value_54, k) = v256_pmaxub(AT(Vec256, value_54, k), *(Vec256 *)&text_2[k]);
                                } else {
                                    for (m = 0; m < value_52; ++m) {
                                        value_55 = AT(uint8, value_54, m);
                                        if ((uint8)text_2[m] > value_55)
                                            value_55 = text_2[m];
                                        AT(uint8, value_54, m) = value_55;
                                    }
                                }
                                ++value_45;
                                text_1 += value_53;
                                value_54 += 1248;
                            }
                        } else {
                            round_3 = round_10;
                            if ((int)value_45 <= value_84)
                                LOW32(value_45) = value_84;
                            if (value_43 < round_10)
                                round_3 = value_43;
                            round_4 = round_11;
                            round_10 = round_3;
                            if (value_48 > round_11)
                                round_4 = value_48;
                            value_56 = value_87;
                            round_11 = round_4;
                            if ((int)value_45 < (int)value_87)
                                value_56 = (uint32)value_45;
                            value_87 = value_56;
                            scale_3 = scale_6;
                            if (value_49 > (int)scale_6)
                                scale_3 = (uint32)value_49;
                            scale_6 = scale_3;
                        }
                        value_12 = value_92;
                        value_13 = value_79;
                    LABEL_100:
                        value_57 = *((uint16 *)pointer_3 + value_12++);
                        *(double *)&wide_2 =
                            *(double *)&wide_2 + (float)((float)*(uint16 *)(14 * value_57 + font_glyph_tables + value_13 + 4) * amount_29);
                        goto LABEL_28;
                    }
                    value_31 = *(uint16 *)(value_28 + 4 * value_27 - 2);
                    amount_15 = (float)((float)(value_31 >> 1) * amount_29) + *(float *)&row_top_position_3;
                    amount_16 = amount_15 - *(float *)&amount_19;
                    buffer_1[0] = amount_15 - *(float *)&amount_19;
                    *(float *)&row_top_position_4 = amount_15 - *(float *)&amount_19;
                    value_32 = *(uint16 *)(value_28 + 4 * value_27);
                    value_33 = value_32 >> 1;
                    amount_17 = amount_18 - (float)((float)value_33 * amount_28);
                    buffer_1[1] = amount_17;
                    *(float *)&amount_27 = amount_17;
                    if (!value_30)
                        break;
                    if ((value_31 & 1) != 0) {
                        if (value_29)
                            rasterize_quadratic_curve(&value_91, (float *)&value_85, buffer_1);
                        else
                            rasterize_line_coverage(amount_14, amount_13, amount_16, amount_17);
                        amount_16 = *(float *)&row_top_position_4;
                        amount_17 = *(float *)&amount_27;
                        value_91 = JOIN64(LOW32(amount_27), LOW32(row_top_position_4));
                        value_32 = *(uint16 *)(value_28 + 4 * value_27);
                        goto LABEL_59;
                    }
                    if (value_29) {
                        amount_24 = (float)(amount_16 + amount_26) * 0.5;
                        buffer_2[0] = amount_24;
                        amount_23 = (float)(amount_17 + amount_25) * 0.5;
                        buffer_2[1] = amount_23;
                        rasterize_quadratic_curve(&value_91, (float *)&value_85, buffer_2);
                        amount_14 = amount_24;
                        amount_13 = amount_23;
                        amount_17 = *(float *)&amount_27;
                        amount_16 = *(float *)&row_top_position_4;
                        value_91 = JOIN64(LOW32(amount_23), LOW32(amount_24));
                        value_32 = *(uint16 *)(value_28 + 4 * value_27);
                    }
                    value_85 = JOIN64(LOW32(amount_17), LOW32(amount_16));
                    if ((value_32 & 1) != 0) {
                        amount_23 = amount_13;
                        amount_24 = amount_14;
                        rasterize_quadratic_curve(&value_91, (float *)&value_85, (float *)&value_78);
                        amount_14 = amount_24;
                        amount_13 = amount_23;
                        value_30 = 0;
                        amount_25 = *(float *)&amount_27;
                        amount_26 = *(float *)&row_top_position_4;
                    } else {
                        amount_25 = amount_17;
                        amount_26 = amount_16;
                        value_30 = 1;
                    }
                    value_29 = 1;
                LABEL_62:
                    ++value_27;
                }
                *(float *)&value_91 = amount_15 - *(float *)&amount_19;
                *(float *)&value_78 = amount_15 - *(float *)&amount_19;
                *((float *)&value_91 + 1) = amount_18 - (float)((float)value_33 * amount_28);
                *((float *)&value_78 + 1) = *((float *)&value_91 + 1);
                amount_21 = *((float *)&value_91 + 1);
                amount_22 = amount_15 - *(float *)&amount_19;
            LABEL_59:
                value_29 = 0;
                if ((value_32 & 1) != 0) {
                    rasterize_line_coverage(amount_16, amount_17, amount_22, amount_21);
                    amount_13 = *(float *)&amount_27;
                    amount_14 = *(float *)&row_top_position_4;
                    value_29 = 0;
                    value_30 = 0;
                } else {
                    amount_13 = amount_17;
                    amount_14 = amount_16;
                    value_30 = 1;
                }
                goto LABEL_62;
            }
        }
    }
    return result;
}

// Sets up default parameters and renders shaped text.
int64 render_text_plain(int64 arg_1, int64 text, int theme_font_index, int64 arg_2, int arg_3, double amount_1, double row_top_position,
                        double row_top_position_2, double amount_2, double amount_3, double amount_4) {
    int value_1, value_2, value_4;
    int64 value_3;
    int128 wide_1, wide_2;
    uint32 *pointer_1;
    uint8 buffer_1[28];

    pointer_1 = (uint32 *)&value_2;
    value_1 = (int)(amount_3 * ((double)data_2c45a0[3 * theme_font_index + 2] * AT(double, arg_1, 24)) * 0.0009765625 + 0.5);
    value_2 = 0;
    wide_1 = 0u;
    wide_2 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    value_3 = 0x100000096LL;
    value_4 = value_1;
    LOW32(wide_1) = value_1;
    if (!arg_3)
        pointer_1 = 0;
    if ((theme_font_index & 0xFFFFFFFE) == 2)
        pointer_1 = 0;
    return render_shaped_text(arg_1, (uint32 *)text, theme_font_index, arg_2, 255, pointer_1, amount_1, row_top_position,
                              row_top_position_2, amount_2, amount_3, amount_4);
}

// Draws one text line with the theme's built in font into the bitmap.
int64 draw_bitmap_font_text(int arg_1, int64 text, uint32 arg_2, uint32 arg_3, double amount_1, double amount_2, double amount_3,
                            double amount_4, double amount_5) {
    int theme_font_index, theme_font_index_2, value_1, theme_font_index_3, value_4, shifted_accent_color_2, active_theme_id,
        active_theme_id_2, value_8;
    uint32 value_2, shifted_accent_color, value_9, value_10;
    bool value_3, value_11;
    double amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, row_top_position, row_top_position_2, amount_12, amount_13,
        amount_14, row_top_position_3, amount_15, amount_16;
    double row_top_position_4, amount_17, amount_18;
    int64 value_5, value_7;
    int value_6;
    uint32 *theme_settings_block;
    uint32 buffer_1[244];
    uint32 buffer_2[19];

    value_9 = arg_3;
    row_top_position_3 = amount_3;
    row_top_position_4 = amount_2;
    amount_17 = amount_1;
    amount_15 = amount_4;
    amount_14 = amount_4;
    amount_16 = amount_5;
    theme_font_index = get_theme_font_index(*(int64 *)&arg_1);
    value_8 = arg_1;
    if (theme_font_index < 0) {
        value_1 = -1;
    } else {
        theme_font_index_2 = theme_font_index;
        value_1 = 3;
        if ((uint32)get_active_theme_id() ^ 0x21 | arg_1 ^ 4)
            value_1 = theme_font_index_2;
        if (arg_2 == 20)
            value_1 = theme_font_index_2;
    }
    value_2 = 0;
    theme_font_index_3 = value_1;
    value_3 = ((uint32)get_active_theme_id() ^ 0x12 | arg_2 ^ 0x15) == 0;
    if (value_3)
        theme_font_index_3 = 0;
    if (value_1 < 0)
        theme_font_index_3 = value_1;
    if (theme_font_index_3 >= 0) {
        value_11 = value_3;
        shifted_accent_color = get_shifted_accent_color(arg_2);
        if ((uint32)shape_text_with_font(buffer_1, theme_font_index_3, text, shifted_accent_color)) {
            value_4 = value_8;
            value_10 = arg_2;
            if (!(value_8 | arg_2 ^ 0xC)) {
                shifted_accent_color_2 = get_shifted_accent_color(13);
                theme_settings_block = get_theme_settings_block();
                set_shaped_text_fade(buffer_1, shifted_accent_color_2, (theme_settings_block[10] >> 12) & 1);
            }
            active_theme_id = get_active_theme_id();
            active_theme_id_2 = active_theme_id;
            if (value_4) {
                if (value_11)
                    amount_6 = 0.46;
                else
                    amount_6 = 0.5;
            } else {
                value_5 = 0;
                value_6 = active_theme_id == 33;
                if ((uint32)get_active_theme_id() == 6) {
                    amount_6 = 0.57;
                } else {
                    LOW8(value_5) = value_6;
                    amount_6 = *(double *)&pictures_data_241d70[value_5];
                }
                value_4 = 0;
            }
            amount_18 = amount_6;
            if ((uint32)get_active_theme_id() == 51) {
                if (value_4) {
                    if (value_4 == 3) {
                        amount_7 = 0.598;
                    } else {
                        value_7 = 0;
                        if (value_4 == 1) {
                            amount_7 = 0.52;
                        } else {
                            LOW8(value_7) = value_10 == 21;
                            amount_7 = *(double *)&pictures_data_2418a0[value_7];
                        }
                    }
                } else {
                    amount_7 = 0.554;
                }
                amount_18 = amount_7;
            }
            if (!value_4 && row_top_position_3 == 0.0 && amount_15 == *(double *)&menu_row_height)
                center_header_span(&amount_14, &amount_16, &amount_18);
            if ((uint32)get_active_theme_id() == 51) {
                init_text_shadow_style(buffer_2, &menu_bitmap_target, 0);
                amount_8 = amount_14;
                amount_9 = amount_16;
                amount_10 = amount_18;
                amount_11 = amount_17;
                row_top_position = row_top_position_4;
                row_top_position_2 = row_top_position_3;
            } else {
                if (active_theme_id_2 != 33 || !buffer_1[241]) {
                    render_text_plain(&menu_bitmap_target, buffer_1, theme_font_index_3, value_9, 1, amount_17, row_top_position_4,
                                      row_top_position_3, amount_14, amount_16, amount_18);
                    return 1;
                }
                if (value_4) {
                    if (value_10 == 20)
                        amount_12 = *(double *)&screen_stage_height * 0.008;
                    else
                        amount_12 = 0.0;
                } else {
                    amount_12 = *(double *)&screen_stage_height * 0.015;
                }
                if (value_10 == 20)
                    amount_18 = 0.48;
                amount_17 = amount_12 + amount_17;
                row_top_position_4 = amount_12 + row_top_position_4;
                if (value_4) {
                    amount_15 = amount_16;
                    if (value_4 == 3)
                        amount_13 = amount_16 * 0.052;
                    else
                        amount_13 = amount_16 * pictures_data_241140[value_10 == 20];
                } else {
                    amount_15 = amount_16;
                    amount_13 = amount_16 * 0.011;
                }
                init_text_outline_style(buffer_2, 1056809, 255, 0, amount_13 * *(double *)&menu_bitmap_scale);
                amount_8 = amount_14;
                amount_10 = amount_18;
                amount_11 = amount_17;
                row_top_position = row_top_position_4;
                row_top_position_2 = row_top_position_3;
                amount_9 = amount_15;
            }
            render_shaped_text(&menu_bitmap_target, buffer_1, theme_font_index_3, value_9, 255, buffer_2, amount_11, row_top_position,
                               row_top_position_2, amount_8, amount_9, amount_10);
            return 1;
        }
    }
    return value_2;
}

// Shapes a text in a theme colour and renders it into the bitmap.
int64 draw_simple_bitmap_text(double row_top_position, double title_max_width, double row_top_position_2, double amount_1, double amount_2,
                              double amount_3, int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int theme_font_index;
    uint32 value_1, theme_font_index_2, shifted_accent_color;
    double amount_4, amount_5, amount_6, row_top_position_3, title_max_width_2, row_top_position_4;
    uint8 buffer_1[976];

    amount_4 = amount_3;
    amount_5 = amount_2;
    amount_6 = amount_1;
    row_top_position_3 = row_top_position_2;
    title_max_width_2 = title_max_width;
    row_top_position_4 = row_top_position;
    theme_font_index = get_theme_font_index(arg_1);
    value_1 = 0;
    if (theme_font_index >= 0) {
        theme_font_index_2 = theme_font_index;
        shifted_accent_color = get_shifted_accent_color(arg_3);
        if ((uint32)shape_text_with_font(buffer_1, theme_font_index_2, arg_2, shifted_accent_color)) {
            value_1 = 1;
            render_text_plain(&menu_bitmap_target, buffer_1, theme_font_index_2, arg_4, 1, row_top_position_4, title_max_width_2,
                              row_top_position_3, amount_6, amount_5, amount_4);
        }
    }
    return value_1;
}

// Shapes a text and draws it centred within margins.
int64 draw_aligned_bitmap_text(int64 arg_1, int64 text, double amount_1, double amount_2, double amount_3, double amount_4, int64 arg_2) {
    uint32 value_1, value_2, theme_font_index_2, shifted_accent_color;
    int theme_font_index;
    double scale_to_screen_pixels_2, amount_5, amount_6, row_top_position, amount_7;
    uint8 buffer_1[976];

    amount_5 = amount_4;
    amount_7 = amount_3;
    amount_6 = amount_2;
    row_top_position = amount_1;
    value_1 = arg_2;
    theme_font_index = get_theme_font_index(arg_1);
    value_2 = 0;
    if (theme_font_index >= 0) {
        theme_font_index_2 = theme_font_index;
        shifted_accent_color = get_shifted_accent_color(value_1);
        if ((uint32)shape_text_with_font(buffer_1, theme_font_index_2, text, shifted_accent_color)) {
            scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(12.0));
            value_2 = 1;
            draw_bitmap_text_aligned(buffer_1, theme_font_index_2, 1, scale_to_screen_pixels_2,
                                     *(double *)&screen_stage_height - scale_to_screen_pixels_2, row_top_position, amount_6,
                                     amount_7 * *(double *)&menu_pixel_scale, amount_5, 0.4825);
        }
    }
    return value_2;
}

// Draws shaped text left, centred or right within bounds.
int128 draw_bitmap_text_aligned(int64 text, int theme_font_index, int arg_1, double amount_1, double amount_2, double row_top_position,
                                double amount_3, double amount_4, double amount_5, double amount_6) {
    double amount_7;
    int128 value_1;

    amount_7 = min_double(amount_2 - amount_1, amount_5 * (amount_4 * (double)AT(int, text, 960) * 0.0009765625));
    value_1 = 0u;
    if (amount_7 > 0.0) {
        if (arg_1 == 1) {
            amount_1 = (amount_1 + amount_2 - amount_7) * 0.5;
        } else if (arg_1) {
            amount_1 = amount_2 - amount_7;
        }
        render_text_plain(&menu_bitmap_target, text, theme_font_index, 0, 0, amount_1, amount_7 + amount_1, row_top_position, amount_3,
                          amount_4, amount_6);
        return *(uint64 *)&amount_7;
    }
    return value_1;
}

// ============================================================================
//  Bitmap Shapes
// ============================================================================

extern Vec256 ymmword_3183F0;
extern Vec256 ymmword_3183D0;

// Selects a bitmap and clip rows as the target for software drawing.
void begin_bitmap_drawing(int64 arg_1, double row_top_position, double amount_1) {
    int128 wide_1, wide_2, wide_3;
    int scale, scale_2;
    int64 value_1;

    wide_2 = AT(uint128, arg_1, 16);
    wide_1 = *(uint128 *)arg_1;
    wide_3 = AT(uint128, arg_1, 48);
    *(uint128 *)ymmword_3183F0.m256_f32 = AT(uint128, arg_1, 32);
    *(uint128 *)&ymmword_3183F0.m256_f32[4] = wide_3;
    *(uint128 *)ymmword_3183D0.m256_f32 = wide_1;
    *(uint128 *)&ymmword_3183D0.m256_f32[4] = wide_2;
    drawing_target_bitmap = arg_1;
    if (*(uint64 *)arg_1) {
        scale = scale_and_clip_row(arg_1, row_top_position);
        scale_2 = scale_and_clip_row(arg_1, row_top_position + amount_1) - scale;
        if (scale_2 >= 512)
            scale_2 = 512;
        value_1 = (uint32)(4 * AT(uint32, arg_1, 12));
        AT(uint32, arg_1, 8) = value_1;
        AT(uint32, arg_1, 16) = scale;
        AT(uint32, arg_1, 20) = scale + scale_2;
        *(uint64 *)arg_1 = long_3104a8 - scale * value_1 + 2394116;
        AT(uint64, arg_1, 40) = 0;
        AT(uint32, arg_1, 56) = 1;
    }
}

// Clears a rectangle of a bitmap to transparent.
int64 clear_bitmap_rect(int64 arg_1, double amount_1, double row_top_position, double amount_2, double row_top_position_2) {
    int value_1, round, scale, scale_2, value_3;
    int64 result, value_5;
    bool value_2;
    uint32 value_4, round_2;
    double amount_3;

    value_1 = AT(uint32, arg_1, 12);
    amount_3 = AT(double, arg_1, 24);
    round_2 = round_and_clamp(value_1, amount_1 * amount_3);
    round = round_and_clamp(value_1, amount_3 * amount_2);
    scale = scale_and_clip_row(arg_1, row_top_position);
    scale_2 = scale_and_clip_row(arg_1, row_top_position_2);
    result = round_2;
    if (!(round_2 | round ^ value_1))
        return clear_dirty_tiles(arg_1, scale, scale_2);
    value_2 = round <= (int)round_2;
    value_3 = round - round_2;
    if (!value_2) {
        result = 4 * round_2;
        value_4 = 4 * value_3;
        value_5 = (int)result;
        while (scale < scale_2) {
            result = (int64)memset((Vec256 *)(value_5 + *(uint64 *)arg_1 + (uint32)(scale * AT(uint32, arg_1, 8))), 0, value_4);
            ++scale;
        }
    }
    return result;
}

extern Vec256 ymmword_3183D0;
extern Vec256 ymmword_3183F0;

// Probably: composes the rows of the current drawing target with vector operations.
int64 blend_drawing_target(void) {
    int64 current_drawing_target_bitmap, value_1, value_2, value_3, value_4, value_8, i, result;
    Vec256 vector_1, vector_10, vector_13, vector_14, vector_17, vector_18, vector_19, vector_20, vector_22, vector_37, vector_42,
        vector_43, vector_45, vector_46;
    Vec256 vector_47, vector_48, vector_49, vector_50, vector_65, vector_70, vector_71, vector_73, vector_74, vector_75, vector_76,
        vector_77, vector_78, vector_93;
    Vec256 vector_98, vector_99, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106;
    Vec256 vector_2, vector_3, vector_4, vector_8, vector_9, vector_11, vector_12, vector_15, vector_16, vector_21, vector_23, vector_24,
        vector_25, vector_26;
    Vec256 vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_38,
        vector_39, vector_40, vector_41;
    Vec256 vector_44, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60,
        vector_61, vector_62, vector_63;
    Vec256 vector_64, vector_66, vector_67, vector_68, vector_69, vector_72, vector_79, vector_80, vector_81, vector_82, vector_83,
        vector_84, vector_85, vector_86;
    Vec256 vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_94, vector_95, vector_96, vector_97, vector_100,
        vector_107, vector_108, vector_109;
    Vec256 vector_110, vector_111, vector_112, vector_113, vector_114, vector_115, vector_116;
    int value_5, value_6, value_7, value_10;
    uint32 value_9;
    int128 wide_1, wide_2, wide_3, wide_4, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14, wide_15, wide_16, wide_17, wide_18;
    int128 wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28, wide_29, wide_30, wide_31, wide_32;
    int128 wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42, wide_43, wide_44, wide_45, wide_46;
    int128 wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56, wide_57, wide_58, wide_59, wide_60;
    int128 wide_61, wide_62, wide_63, wide_64, wide_65, wide_66, wide_67, wide_68, wide_69, wide_70, wide_71, wide_72, wide_73, wide_74;
    int128 wide_75, wide_76, wide_77, wide_78, wide_79, wide_80, wide_81, wide_82, wide_83, wide_84, wide_85, wide_86, wide_87, wide_88;
    int128 wide_89, wide_90, wide_91, wide_92, wide_93, wide_94, wide_95, wide_96, wide_97, wide_98, wide_99, wide_100, wide_101, wide_102;
    int128 wide_103, wide_104, wide_105, wide_106, wide_107, wide_108, wide_109, wide_110, wide_111, wide_112, wide_113, wide_114, wide_115,
        wide_116;
    int128 wide_117, wide_118, wide_119, wide_120, wide_121, wide_122, wide_123, wide_124, wide_125, wide_126, wide_127, wide_128, wide_129,
        wide_130;
    int128 wide_131, wide_132, wide_133, wide_134, wide_135, wide_136, wide_137, wide_138, wide_139, wide_140, wide_141, wide_142, wide_143,
        wide_144;
    int128 wide_145, wide_146, wide_147, wide_148, wide_149, wide_150, wide_151, wide_152, wide_153, wide_154, wide_155, wide_156;
    uint128 wide_5, wide_6, wide_7, wide_8;
    Vec128 vector_5, vector_6, vector_7;
    char value_11;
    Vec256 *pointer_1;

    current_drawing_target_bitmap = drawing_target_bitmap;
    value_1 = *(uint64 *)ymmword_3183D0.m256_f32;
    value_2 = *(uint64 *)&ymmword_3183F0.m256_f32[2];
    value_3 = *(uint64 *)&ymmword_3183D0.m256_f32[2];
    if (*(uint64 *)ymmword_3183D0.m256_f32) {
        vector_1.m256_f32[0] = 0.5;
        vector_1.m256_f32[1] = 0.5;
        vector_1.m256_f32[2] = 0.5;
        vector_1.m256_f32[3] = 0.5;
        vector_1.m256_f32[4] = 0.5;
        vector_1.m256_f32[5] = 0.5;
        vector_1.m256_f32[6] = 0.5;
        vector_1.m256_f32[7] = 0.5;
        *(uint128 *)vector_2.m256i_i8 = 0u;
        vector_2.m256i_i64[2] = 0;
        vector_2.m256i_i64[3] = 0;
        value_4 = AT(int, drawing_target_bitmap, 16);
        value_5 = (LOW_INT32(ymmword_3183D0.m256_f32[3]) / 64) & ~((LOW_INT32(ymmword_3183D0.m256_f32[3]) / 64) >> 31);
        while (value_4 < AT(int, current_drawing_target_bitmap, 20)) {
            value_6 = -1;
            if (value_2)
                value_6 = *(uint32 *)(value_2 + 4 * value_4);
            value_7 = 0;
            value_8 = *(uint64 *)current_drawing_target_bitmap + (uint32)(value_4 * AT(uint32, current_drawing_target_bitmap, 8));
            value_9 = 0;
            pointer_1 = (Vec256 *)(value_1 + (uint32)(value_4 * value_3));
            while (value_9 != value_5) {
                wide_1 = AT(uint128, value_8, 64);
                wide_2 = AT(uint128, value_8, 80);
                wide_3 = AT(uint128, value_8, 96);
                wide_4 = AT(uint128, value_8, 112);
                vector_3 = *(Vec256 *)value_8;
                vector_4 = AT(Vec256, value_8, 32);
                value_10 = 1 << value_9;
                wide_5 = JOIN128(*((uint64 *)&wide_3 + 1), AT(uint64, value_8, 96)) | AT(uint128, value_8, 160) |
                         AT(uint128, value_8, 224) | *(uint128 *)vector_4.m256i_i8;
                wide_6 = JOIN128(*((uint64 *)&wide_4 + 1), AT(uint64, value_8, 112)) | AT(uint128, value_8, 176) |
                         AT(uint128, value_8, 240) | *(uint128 *)&vector_4.m256i_u64[2];
                wide_7 = JOIN128(*((uint64 *)&wide_1 + 1), AT(uint64, value_8, 64)) | AT(uint128, value_8, 128) |
                         AT(uint128, value_8, 192) | JOIN128(vector_3.m256i_u64[1], *(uint64 *)value_8);
                wide_8 = JOIN128(*((uint64 *)&wide_2 + 1), AT(uint64, value_8, 80)) | AT(uint128, value_8, 144) |
                         AT(uint128, value_8, 208) | *(uint128 *)&vector_3.m256i_u64[2];
                vector_5 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufd((Vec128)(wide_6 | wide_8 | wide_5 | wide_7), 238)) | wide_6 | wide_8 |
                                    wide_5 | wide_7);
                vector_6 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufd(vector_5, 85)) | *(uint128 *)&vector_5);
                vector_7 = (Vec128)(*(uint128 *)&PUT_DOWN(v_psrld(vector_6, 16)) | *(uint128 *)&vector_6);
                value_11 = v_psrlw(vector_7, 8).m128i_u8[0] | vector_7.m128i_i8[0];
                if (!value_11)
                    value_10 = 0;
                if (_bittest(&value_6, value_9) || value_11) {
                    *(uint64 *)&wide_9 = vector_3.m256i_i64[0] | vector_4.m256i_i64[0];
                    *((uint64 *)&wide_9 + 1) = vector_3.m256i_i64[1] | vector_4.m256i_i64[1];
                    *(uint64 *)&wide_10 = vector_3.m256i_i64[2] | vector_4.m256i_i64[2];
                    *((uint64 *)&wide_10 + 1) = vector_3.m256i_i64[3] | vector_4.m256i_i64[3];
                    *(uint128 *)vector_8.m256i_i8 = wide_9;
                    *(uint128 *)&vector_8.m256i_u64[2] = wide_10;
                    if (!v256_ptestz(vector_8, vector_8)) {
                        vector_9.m256i_i32[0] = 1;
                        vector_9.m256i_i32[1] = 1;
                        vector_9.m256i_i32[2] = 1;
                        vector_9.m256i_i32[3] = 1;
                        vector_9.m256i_i32[4] = 1;
                        vector_9.m256i_i32[5] = 1;
                        vector_9.m256i_i32[6] = 1;
                        vector_9.m256i_i32[7] = 1;
                        vector_10.m256_f32[0] = 255.0;
                        vector_10.m256_f32[1] = 255.0;
                        vector_10.m256_f32[2] = 255.0;
                        vector_10.m256_f32[3] = 255.0;
                        vector_10.m256_f32[4] = 255.0;
                        vector_10.m256_f32[5] = 255.0;
                        vector_10.m256_f32[6] = 255.0;
                        vector_10.m256_f32[7] = 255.0;
                        vector_11 = v256_psrld(vector_4, 24);
                        vector_12 = v256_psrld(vector_3, 24);
                        vector_13 = v256_divps(vector_10, v256_cvtdq2ps(v256_pmaxud(vector_11, vector_9)));
                        vector_14 = v256_divps(vector_10, v256_cvtdq2ps(v256_pmaxud(vector_12, vector_9)));
                        vector_9.m256i_i32[0] = 255;
                        vector_9.m256i_i32[1] = 255;
                        vector_9.m256i_i32[2] = 255;
                        vector_9.m256i_i32[3] = 255;
                        vector_9.m256i_i32[4] = 255;
                        vector_9.m256i_i32[5] = 255;
                        vector_9.m256i_i32[6] = 255;
                        vector_9.m256i_i32[7] = 255;
                        *(uint64 *)&wide_11 = vector_9.m256i_i64[0] & vector_4.m256i_i64[0];
                        *((uint64 *)&wide_11 + 1) = vector_9.m256i_i64[1] & vector_4.m256i_i64[1];
                        *(uint64 *)&wide_12 = vector_9.m256i_i64[2] & vector_4.m256i_i64[2];
                        *((uint64 *)&wide_12 + 1) = vector_9.m256i_i64[3] & vector_4.m256i_i64[3];
                        *(uint128 *)vector_15.m256i_i8 = wide_11;
                        *(uint128 *)&vector_15.m256i_u64[2] = wide_12;
                        *(uint64 *)&wide_13 = vector_9.m256i_i64[0] & vector_3.m256i_i64[0];
                        *((uint64 *)&wide_13 + 1) = vector_9.m256i_i64[1] & vector_3.m256i_i64[1];
                        *(uint64 *)&wide_14 = vector_9.m256i_i64[2] & vector_3.m256i_i64[2];
                        *((uint64 *)&wide_14 + 1) = vector_9.m256i_i64[3] & vector_3.m256i_i64[3];
                        *(uint128 *)vector_16.m256i_i8 = wide_13;
                        *(uint128 *)&vector_16.m256i_u64[2] = wide_14;
                        vector_17 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_4, (Vec256)block_244de0)), vector_13, vector_1);
                        vector_18 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_4, (Vec256)block_244f40)), vector_13, vector_1);
                        vector_19 = v256_fmadd213ps(v256_cvtdq2ps(vector_15), vector_13, vector_1);
                        vector_20 = v256_fmadd213ps(v256_cvtdq2ps(vector_16), vector_14, vector_1);
                        vector_21 = v256_cvttps2dq(
                            v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_3, (Vec256)block_244f40)), vector_14, vector_1));
                        vector_22 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_3, (Vec256)block_244de0)), vector_14, vector_1);
                        vector_23 = v256_cvttps2dq(vector_19);
                        vector_24 = v256_cvttps2dq(vector_18);
                        vector_18.m256_f32[0] = -1.7014118e38;
                        vector_18.m256_f32[1] = -1.7014118e38;
                        vector_18.m256_f32[2] = -1.7014118e38;
                        vector_18.m256_f32[3] = -1.7014118e38;
                        vector_18.m256_f32[4] = -1.7014118e38;
                        vector_18.m256_f32[5] = -1.7014118e38;
                        vector_18.m256_f32[6] = -1.7014118e38;
                        vector_18.m256_f32[7] = -1.7014118e38;
                        vector_25 = v256_pslld(v256_pminsd(vector_21, vector_9), 8);
                        vector_26 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_17), vector_9), 16);
                        vector_27 = v256_pminsd(v256_cvttps2dq(vector_20), vector_9);
                        vector_28 = v256_pminsd(vector_23, vector_9);
                        *(uint64 *)&wide_17 = *(uint64 *)vector_18.m256_f32 & vector_3.m256i_i64[0];
                        *((uint64 *)&wide_17 + 1) = *(uint64 *)&vector_18.m256_f32[2] & vector_3.m256i_i64[1];
                        *(uint64 *)&wide_18 = *(uint64 *)&vector_18.m256_f32[4] & vector_3.m256i_i64[2];
                        *((uint64 *)&wide_18 + 1) = *(uint64 *)&vector_18.m256_f32[6] & vector_3.m256i_i64[3];
                        wide_15 = wide_17;
                        wide_16 = wide_18;
                        *(uint64 *)&wide_21 = *(uint64 *)vector_18.m256_f32 & vector_4.m256i_i64[0];
                        *((uint64 *)&wide_21 + 1) = *(uint64 *)&vector_18.m256_f32[2] & vector_4.m256i_i64[1];
                        *(uint64 *)&wide_22 = *(uint64 *)&vector_18.m256_f32[4] & vector_4.m256i_i64[2];
                        *((uint64 *)&wide_22 + 1) = *(uint64 *)&vector_18.m256_f32[6] & vector_4.m256i_i64[3];
                        wide_19 = wide_21;
                        wide_20 = wide_22;
                        *(uint64 *)&wide_25 = vector_27.m256i_i64[0] | wide_17;
                        *((uint64 *)&wide_25 + 1) = vector_27.m256i_i64[1] | *((uint64 *)&wide_15 + 1);
                        *(uint64 *)&wide_26 = vector_27.m256i_i64[2] | wide_18;
                        *((uint64 *)&wide_26 + 1) = vector_27.m256i_i64[3] | *((uint64 *)&wide_16 + 1);
                        wide_23 = wide_25;
                        wide_24 = wide_26;
                        *(uint64 *)&wide_29 = vector_28.m256i_i64[0] | wide_21;
                        *((uint64 *)&wide_29 + 1) = vector_28.m256i_i64[1] | *((uint64 *)&wide_19 + 1);
                        *(uint64 *)&wide_30 = vector_28.m256i_i64[2] | wide_22;
                        *((uint64 *)&wide_30 + 1) = vector_28.m256i_i64[3] | *((uint64 *)&wide_20 + 1);
                        wide_27 = wide_29;
                        wide_28 = wide_30;
                        vector_29 = v256_pslld(v256_pminsd(vector_24, vector_9), 8);
                        *(uint64 *)&wide_33 = vector_29.m256i_i64[0] | wide_29;
                        *((uint64 *)&wide_33 + 1) = vector_29.m256i_i64[1] | *((uint64 *)&wide_27 + 1);
                        *(uint64 *)&wide_34 = vector_29.m256i_i64[2] | wide_30;
                        *((uint64 *)&wide_34 + 1) = vector_29.m256i_i64[3] | *((uint64 *)&wide_28 + 1);
                        wide_31 = wide_33;
                        wide_32 = wide_34;
                        *(uint64 *)&wide_37 = vector_25.m256i_i64[0] | vector_27.m256i_i64[0] | wide_17;
                        *((uint64 *)&wide_37 + 1) = vector_25.m256i_i64[1] | *((uint64 *)&wide_23 + 1);
                        *(uint64 *)&wide_38 = vector_25.m256i_i64[2] | vector_27.m256i_i64[2] | wide_18;
                        *((uint64 *)&wide_38 + 1) = vector_25.m256i_i64[3] | *((uint64 *)&wide_24 + 1);
                        wide_35 = wide_37;
                        wide_36 = wide_38;
                        vector_30 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_22), vector_9), 16);
                        *(uint64 *)&wide_39 = vector_29.m256i_i64[0] | wide_29 | vector_26.m256i_i64[0];
                        *((uint64 *)&wide_39 + 1) = *((uint64 *)&wide_31 + 1) | vector_26.m256i_i64[1];
                        *(uint64 *)&wide_40 = vector_29.m256i_i64[2] | wide_30 | vector_26.m256i_i64[2];
                        *((uint64 *)&wide_40 + 1) = *((uint64 *)&wide_32 + 1) | vector_26.m256i_i64[3];
                        *(uint128 *)vector_26.m256i_i8 = wide_39;
                        *(uint128 *)&vector_26.m256i_u64[2] = wide_40;
                        *(uint64 *)&wide_43 = vector_30.m256i_i64[0] | wide_37;
                        *((uint64 *)&wide_43 + 1) = vector_30.m256i_i64[1] | *((uint64 *)&wide_35 + 1);
                        *(uint64 *)&wide_44 = vector_30.m256i_i64[2] | wide_38;
                        *((uint64 *)&wide_44 + 1) = vector_30.m256i_i64[3] | *((uint64 *)&wide_36 + 1);
                        wide_41 = wide_43;
                        wide_42 = wide_44;
                        vector_31 = v256_pcmpgtd(vector_12, vector_2);
                        *(uint64 *)&wide_45 = vector_31.m256i_i64[0] & (vector_30.m256i_i64[0] | wide_37);
                        *((uint64 *)&wide_45 + 1) = vector_31.m256i_i64[1] & *((uint64 *)&wide_41 + 1);
                        *(uint64 *)&wide_46 = vector_31.m256i_i64[2] & (vector_30.m256i_i64[2] | wide_38);
                        *((uint64 *)&wide_46 + 1) = vector_31.m256i_i64[3] & *((uint64 *)&wide_42 + 1);
                        *(uint128 *)vector_3.m256i_i8 = wide_45;
                        *(uint128 *)&vector_3.m256i_u64[2] = wide_46;
                        vector_32 = v256_pcmpgtd(vector_11, vector_2);
                        *(uint64 *)&wide_47 = vector_32.m256i_i64[0] & wide_39;
                        *((uint64 *)&wide_47 + 1) = vector_32.m256i_i64[1] & vector_26.m256i_i64[1];
                        *(uint64 *)&wide_48 = vector_32.m256i_i64[2] & wide_40;
                        *((uint64 *)&wide_48 + 1) = vector_32.m256i_i64[3] & vector_26.m256i_i64[3];
                        *(uint128 *)vector_4.m256i_i8 = wide_47;
                        *(uint128 *)&vector_4.m256i_u64[2] = wide_48;
                    }
                    *pointer_1 = vector_3;
                    pointer_1[1] = vector_4;
                    vector_33 = AT(Vec256, value_8, 64);
                    vector_34 = AT(Vec256, value_8, 96);
                    *(uint128 *)vector_35.m256i_i8 = *(uint128 *)vector_33.m256i_i8 | *(uint128 *)vector_34.m256i_i8;
                    *(uint128 *)&vector_35.m256i_u64[2] = *(uint128 *)&vector_33.m256i_u64[2] | *(uint128 *)&vector_34.m256i_u64[2];
                    if (!v256_ptestz(vector_35, vector_35)) {
                        vector_36.m256i_i32[0] = 1;
                        vector_36.m256i_i32[1] = 1;
                        vector_36.m256i_i32[2] = 1;
                        vector_36.m256i_i32[3] = 1;
                        vector_36.m256i_i32[4] = 1;
                        vector_36.m256i_i32[5] = 1;
                        vector_36.m256i_i32[6] = 1;
                        vector_36.m256i_i32[7] = 1;
                        vector_37.m256_f32[0] = 255.0;
                        vector_37.m256_f32[1] = 255.0;
                        vector_37.m256_f32[2] = 255.0;
                        vector_37.m256_f32[3] = 255.0;
                        vector_37.m256_f32[4] = 255.0;
                        vector_37.m256_f32[5] = 255.0;
                        vector_37.m256_f32[6] = 255.0;
                        vector_37.m256_f32[7] = 255.0;
                        vector_38 = v256_psrld(vector_34, 24);
                        vector_39 = v256_psrld(vector_33, 24);
                        vector_40 = v256_pmaxud(vector_38, vector_36);
                        vector_41 = v256_pcmpgtd(vector_38, vector_2);
                        vector_42 = v256_divps(vector_37, v256_cvtdq2ps(vector_40));
                        vector_40.m256i_i32[0] = 255;
                        vector_40.m256i_i32[1] = 255;
                        vector_40.m256i_i32[2] = 255;
                        vector_40.m256i_i32[3] = 255;
                        vector_40.m256i_i32[4] = 255;
                        vector_40.m256i_i32[5] = 255;
                        vector_40.m256i_i32[6] = 255;
                        vector_40.m256i_i32[7] = 255;
                        vector_43 = v256_divps(vector_37, v256_cvtdq2ps(v256_pmaxud(vector_39, vector_36)));
                        *(uint64 *)&wide_49 = vector_40.m256i_i64[0] & vector_34.m256i_i64[0];
                        *((uint64 *)&wide_49 + 1) = vector_40.m256i_i64[1] & vector_34.m256i_i64[1];
                        *(uint64 *)&wide_50 = vector_40.m256i_i64[2] & vector_34.m256i_i64[2];
                        *((uint64 *)&wide_50 + 1) = vector_40.m256i_i64[3] & vector_34.m256i_i64[3];
                        *(uint128 *)vector_44.m256i_i8 = wide_49;
                        *(uint128 *)&vector_44.m256i_u64[2] = wide_50;
                        *(uint64 *)&wide_51 = vector_40.m256i_i64[0] & vector_33.m256i_i64[0];
                        *((uint64 *)&wide_51 + 1) = vector_40.m256i_i64[1] & vector_33.m256i_i64[1];
                        *(uint64 *)&wide_52 = vector_40.m256i_i64[2] & vector_33.m256i_i64[2];
                        *((uint64 *)&wide_52 + 1) = vector_40.m256i_i64[3] & vector_33.m256i_i64[3];
                        *(uint128 *)vector_36.m256i_i8 = wide_51;
                        *(uint128 *)&vector_36.m256i_u64[2] = wide_52;
                        vector_45 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_34, (Vec256)block_244f40)), vector_42, vector_1);
                        vector_46 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_34, (Vec256)block_244de0)), vector_42, vector_1);
                        vector_47 = v256_fmadd213ps(v256_cvtdq2ps(vector_44), vector_42, vector_1);
                        vector_48 = v256_fmadd213ps(v256_cvtdq2ps(vector_36), vector_43, vector_1);
                        vector_49 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_33, (Vec256)block_244f40)), vector_43, vector_1);
                        vector_50 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_33, (Vec256)block_244de0)), vector_43, vector_1);
                        vector_51 = v256_cvttps2dq(vector_47);
                        vector_52 = v256_cvttps2dq(vector_45);
                        vector_53 = v256_cvttps2dq(vector_46);
                        vector_46.m256_f32[0] = -1.7014118e38;
                        vector_46.m256_f32[1] = -1.7014118e38;
                        vector_46.m256_f32[2] = -1.7014118e38;
                        vector_46.m256_f32[3] = -1.7014118e38;
                        vector_46.m256_f32[4] = -1.7014118e38;
                        vector_46.m256_f32[5] = -1.7014118e38;
                        vector_46.m256_f32[6] = -1.7014118e38;
                        vector_46.m256_f32[7] = -1.7014118e38;
                        vector_54 = v256_pminsd(v256_cvttps2dq(vector_48), vector_40);
                        vector_55 = v256_pminsd(vector_51, vector_40);
                        vector_56 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_49), vector_40), 8);
                        *(uint64 *)&wide_55 = *(uint64 *)vector_46.m256_f32 & vector_33.m256i_i64[0];
                        *((uint64 *)&wide_55 + 1) = *(uint64 *)&vector_46.m256_f32[2] & vector_33.m256i_i64[1];
                        *(uint64 *)&wide_56 = *(uint64 *)&vector_46.m256_f32[4] & vector_33.m256i_i64[2];
                        *((uint64 *)&wide_56 + 1) = *(uint64 *)&vector_46.m256_f32[6] & vector_33.m256i_i64[3];
                        wide_53 = wide_55;
                        wide_54 = wide_56;
                        *(uint64 *)&wide_59 = *(uint64 *)vector_46.m256_f32 & vector_34.m256i_i64[0];
                        *((uint64 *)&wide_59 + 1) = *(uint64 *)&vector_46.m256_f32[2] & vector_34.m256i_i64[1];
                        *(uint64 *)&wide_60 = *(uint64 *)&vector_46.m256_f32[4] & vector_34.m256i_i64[2];
                        *((uint64 *)&wide_60 + 1) = *(uint64 *)&vector_46.m256_f32[6] & vector_34.m256i_i64[3];
                        wide_57 = wide_59;
                        wide_58 = wide_60;
                        *(uint64 *)&wide_63 = vector_54.m256i_i64[0] | wide_55;
                        *((uint64 *)&wide_63 + 1) = vector_54.m256i_i64[1] | *((uint64 *)&wide_53 + 1);
                        *(uint64 *)&wide_64 = vector_54.m256i_i64[2] | wide_56;
                        *((uint64 *)&wide_64 + 1) = vector_54.m256i_i64[3] | *((uint64 *)&wide_54 + 1);
                        wide_61 = wide_63;
                        wide_62 = wide_64;
                        *(uint64 *)&wide_67 = vector_55.m256i_i64[0] | wide_59;
                        *((uint64 *)&wide_67 + 1) = vector_55.m256i_i64[1] | *((uint64 *)&wide_57 + 1);
                        *(uint64 *)&wide_68 = vector_55.m256i_i64[2] | wide_60;
                        *((uint64 *)&wide_68 + 1) = vector_55.m256i_i64[3] | *((uint64 *)&wide_58 + 1);
                        wide_65 = wide_67;
                        wide_66 = wide_68;
                        *(uint64 *)&wide_69 = vector_54.m256i_i64[0] | wide_55 | vector_56.m256i_i64[0];
                        *((uint64 *)&wide_69 + 1) = *((uint64 *)&wide_61 + 1) | vector_56.m256i_i64[1];
                        *(uint64 *)&wide_70 = vector_54.m256i_i64[2] | wide_56 | vector_56.m256i_i64[2];
                        *((uint64 *)&wide_70 + 1) = *((uint64 *)&wide_62 + 1) | vector_56.m256i_i64[3];
                        *(uint128 *)vector_56.m256i_i8 = wide_69;
                        *(uint128 *)&vector_56.m256i_u64[2] = wide_70;
                        vector_57 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_50), vector_40), 16);
                        *(uint64 *)&wide_71 = wide_69 | vector_57.m256i_i64[0];
                        *((uint64 *)&wide_71 + 1) = vector_56.m256i_i64[1] | vector_57.m256i_i64[1];
                        *(uint64 *)&wide_72 = wide_70 | vector_57.m256i_i64[2];
                        *((uint64 *)&wide_72 + 1) = vector_56.m256i_i64[3] | vector_57.m256i_i64[3];
                        *(uint128 *)vector_56.m256i_i8 = wide_71;
                        *(uint128 *)&vector_56.m256i_u64[2] = wide_72;
                        vector_58 = v256_pslld(v256_pminsd(vector_52, vector_40), 8);
                        *(uint64 *)&wide_75 = vector_55.m256i_i64[0] | wide_59 | vector_58.m256i_i64[0];
                        *((uint64 *)&wide_75 + 1) = *((uint64 *)&wide_65 + 1) | vector_58.m256i_i64[1];
                        *(uint64 *)&wide_76 = vector_55.m256i_i64[2] | wide_60 | vector_58.m256i_i64[2];
                        *((uint64 *)&wide_76 + 1) = *((uint64 *)&wide_66 + 1) | vector_58.m256i_i64[3];
                        wide_73 = wide_75;
                        wide_74 = wide_76;
                        vector_59 = v256_pslld(v256_pminsd(vector_53, vector_40), 16);
                        *(uint64 *)&wide_79 = wide_75 | vector_59.m256i_i64[0];
                        *((uint64 *)&wide_79 + 1) = *((uint64 *)&wide_73 + 1) | vector_59.m256i_i64[1];
                        *(uint64 *)&wide_80 = wide_76 | vector_59.m256i_i64[2];
                        *((uint64 *)&wide_80 + 1) = *((uint64 *)&wide_74 + 1) | vector_59.m256i_i64[3];
                        wide_77 = wide_79;
                        wide_78 = wide_80;
                        vector_60 = v256_pcmpgtd(vector_39, vector_2);
                        *(uint64 *)&wide_81 = vector_60.m256i_i64[0] & wide_71;
                        *((uint64 *)&wide_81 + 1) = vector_60.m256i_i64[1] & vector_56.m256i_i64[1];
                        *(uint64 *)&wide_82 = vector_60.m256i_i64[2] & wide_72;
                        *((uint64 *)&wide_82 + 1) = vector_60.m256i_i64[3] & vector_56.m256i_i64[3];
                        *(uint128 *)vector_33.m256i_i8 = wide_81;
                        *(uint128 *)&vector_33.m256i_u64[2] = wide_82;
                        *(uint64 *)&wide_83 = vector_41.m256i_i64[0] & wide_79;
                        *((uint64 *)&wide_83 + 1) = vector_41.m256i_i64[1] & *((uint64 *)&wide_77 + 1);
                        *(uint64 *)&wide_84 = vector_41.m256i_i64[2] & wide_80;
                        *((uint64 *)&wide_84 + 1) = vector_41.m256i_i64[3] & *((uint64 *)&wide_78 + 1);
                        *(uint128 *)vector_34.m256i_i8 = wide_83;
                        *(uint128 *)&vector_34.m256i_u64[2] = wide_84;
                    }
                    pointer_1[2] = vector_33;
                    pointer_1[3] = vector_34;
                    vector_61 = AT(Vec256, value_8, 128);
                    vector_62 = AT(Vec256, value_8, 160);
                    *(uint128 *)vector_63.m256i_i8 = *(uint128 *)vector_61.m256i_i8 | *(uint128 *)vector_62.m256i_i8;
                    *(uint128 *)&vector_63.m256i_u64[2] = *(uint128 *)&vector_61.m256i_u64[2] | *(uint128 *)&vector_62.m256i_u64[2];
                    if (!v256_ptestz(vector_63, vector_63)) {
                        vector_64.m256i_i32[0] = 1;
                        vector_64.m256i_i32[1] = 1;
                        vector_64.m256i_i32[2] = 1;
                        vector_64.m256i_i32[3] = 1;
                        vector_64.m256i_i32[4] = 1;
                        vector_64.m256i_i32[5] = 1;
                        vector_64.m256i_i32[6] = 1;
                        vector_64.m256i_i32[7] = 1;
                        vector_65.m256_f32[0] = 255.0;
                        vector_65.m256_f32[1] = 255.0;
                        vector_65.m256_f32[2] = 255.0;
                        vector_65.m256_f32[3] = 255.0;
                        vector_65.m256_f32[4] = 255.0;
                        vector_65.m256_f32[5] = 255.0;
                        vector_65.m256_f32[6] = 255.0;
                        vector_65.m256_f32[7] = 255.0;
                        vector_66 = v256_psrld(vector_62, 24);
                        vector_67 = v256_psrld(vector_61, 24);
                        vector_68 = v256_pmaxud(vector_66, vector_64);
                        vector_69 = v256_pcmpgtd(vector_66, vector_2);
                        vector_70 = v256_divps(vector_65, v256_cvtdq2ps(vector_68));
                        vector_68.m256i_i32[0] = 255;
                        vector_68.m256i_i32[1] = 255;
                        vector_68.m256i_i32[2] = 255;
                        vector_68.m256i_i32[3] = 255;
                        vector_68.m256i_i32[4] = 255;
                        vector_68.m256i_i32[5] = 255;
                        vector_68.m256i_i32[6] = 255;
                        vector_68.m256i_i32[7] = 255;
                        vector_71 = v256_divps(vector_65, v256_cvtdq2ps(v256_pmaxud(vector_67, vector_64)));
                        *(uint64 *)&wide_85 = vector_68.m256i_i64[0] & vector_62.m256i_i64[0];
                        *((uint64 *)&wide_85 + 1) = vector_68.m256i_i64[1] & vector_62.m256i_i64[1];
                        *(uint64 *)&wide_86 = vector_68.m256i_i64[2] & vector_62.m256i_i64[2];
                        *((uint64 *)&wide_86 + 1) = vector_68.m256i_i64[3] & vector_62.m256i_i64[3];
                        *(uint128 *)vector_72.m256i_i8 = wide_85;
                        *(uint128 *)&vector_72.m256i_u64[2] = wide_86;
                        *(uint64 *)&wide_87 = vector_68.m256i_i64[0] & vector_61.m256i_i64[0];
                        *((uint64 *)&wide_87 + 1) = vector_68.m256i_i64[1] & vector_61.m256i_i64[1];
                        *(uint64 *)&wide_88 = vector_68.m256i_i64[2] & vector_61.m256i_i64[2];
                        *((uint64 *)&wide_88 + 1) = vector_68.m256i_i64[3] & vector_61.m256i_i64[3];
                        *(uint128 *)vector_64.m256i_i8 = wide_87;
                        *(uint128 *)&vector_64.m256i_u64[2] = wide_88;
                        vector_73 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_62, (Vec256)block_244f40)), vector_70, vector_1);
                        vector_74 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_62, (Vec256)block_244de0)), vector_70, vector_1);
                        vector_75 = v256_fmadd213ps(v256_cvtdq2ps(vector_72), vector_70, vector_1);
                        vector_76 = v256_fmadd213ps(v256_cvtdq2ps(vector_64), vector_71, vector_1);
                        vector_77 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_61, (Vec256)block_244f40)), vector_71, vector_1);
                        vector_78 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_61, (Vec256)block_244de0)), vector_71, vector_1);
                        vector_79 = v256_cvttps2dq(vector_75);
                        vector_80 = v256_cvttps2dq(vector_73);
                        vector_81 = v256_cvttps2dq(vector_74);
                        vector_74.m256_f32[0] = -1.7014118e38;
                        vector_74.m256_f32[1] = -1.7014118e38;
                        vector_74.m256_f32[2] = -1.7014118e38;
                        vector_74.m256_f32[3] = -1.7014118e38;
                        vector_74.m256_f32[4] = -1.7014118e38;
                        vector_74.m256_f32[5] = -1.7014118e38;
                        vector_74.m256_f32[6] = -1.7014118e38;
                        vector_74.m256_f32[7] = -1.7014118e38;
                        vector_82 = v256_pminsd(v256_cvttps2dq(vector_76), vector_68);
                        vector_83 = v256_pminsd(vector_79, vector_68);
                        vector_84 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_77), vector_68), 8);
                        *(uint64 *)&wide_91 = *(uint64 *)vector_74.m256_f32 & vector_61.m256i_i64[0];
                        *((uint64 *)&wide_91 + 1) = *(uint64 *)&vector_74.m256_f32[2] & vector_61.m256i_i64[1];
                        *(uint64 *)&wide_92 = *(uint64 *)&vector_74.m256_f32[4] & vector_61.m256i_i64[2];
                        *((uint64 *)&wide_92 + 1) = *(uint64 *)&vector_74.m256_f32[6] & vector_61.m256i_i64[3];
                        wide_89 = wide_91;
                        wide_90 = wide_92;
                        *(uint64 *)&wide_95 = *(uint64 *)vector_74.m256_f32 & vector_62.m256i_i64[0];
                        *((uint64 *)&wide_95 + 1) = *(uint64 *)&vector_74.m256_f32[2] & vector_62.m256i_i64[1];
                        *(uint64 *)&wide_96 = *(uint64 *)&vector_74.m256_f32[4] & vector_62.m256i_i64[2];
                        *((uint64 *)&wide_96 + 1) = *(uint64 *)&vector_74.m256_f32[6] & vector_62.m256i_i64[3];
                        wide_93 = wide_95;
                        wide_94 = wide_96;
                        *(uint64 *)&wide_99 = vector_82.m256i_i64[0] | wide_91;
                        *((uint64 *)&wide_99 + 1) = vector_82.m256i_i64[1] | *((uint64 *)&wide_89 + 1);
                        *(uint64 *)&wide_100 = vector_82.m256i_i64[2] | wide_92;
                        *((uint64 *)&wide_100 + 1) = vector_82.m256i_i64[3] | *((uint64 *)&wide_90 + 1);
                        wide_97 = wide_99;
                        wide_98 = wide_100;
                        *(uint64 *)&wide_103 = vector_83.m256i_i64[0] | wide_95;
                        *((uint64 *)&wide_103 + 1) = vector_83.m256i_i64[1] | *((uint64 *)&wide_93 + 1);
                        *(uint64 *)&wide_104 = vector_83.m256i_i64[2] | wide_96;
                        *((uint64 *)&wide_104 + 1) = vector_83.m256i_i64[3] | *((uint64 *)&wide_94 + 1);
                        wide_101 = wide_103;
                        wide_102 = wide_104;
                        *(uint64 *)&wide_105 = vector_82.m256i_i64[0] | wide_91 | vector_84.m256i_i64[0];
                        *((uint64 *)&wide_105 + 1) = *((uint64 *)&wide_97 + 1) | vector_84.m256i_i64[1];
                        *(uint64 *)&wide_106 = vector_82.m256i_i64[2] | wide_92 | vector_84.m256i_i64[2];
                        *((uint64 *)&wide_106 + 1) = *((uint64 *)&wide_98 + 1) | vector_84.m256i_i64[3];
                        *(uint128 *)vector_84.m256i_i8 = wide_105;
                        *(uint128 *)&vector_84.m256i_u64[2] = wide_106;
                        vector_85 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_78), vector_68), 16);
                        *(uint64 *)&wide_107 = wide_105 | vector_85.m256i_i64[0];
                        *((uint64 *)&wide_107 + 1) = vector_84.m256i_i64[1] | vector_85.m256i_i64[1];
                        *(uint64 *)&wide_108 = wide_106 | vector_85.m256i_i64[2];
                        *((uint64 *)&wide_108 + 1) = vector_84.m256i_i64[3] | vector_85.m256i_i64[3];
                        *(uint128 *)vector_84.m256i_i8 = wide_107;
                        *(uint128 *)&vector_84.m256i_u64[2] = wide_108;
                        vector_86 = v256_pslld(v256_pminsd(vector_80, vector_68), 8);
                        *(uint64 *)&wide_111 = vector_83.m256i_i64[0] | wide_95 | vector_86.m256i_i64[0];
                        *((uint64 *)&wide_111 + 1) = *((uint64 *)&wide_101 + 1) | vector_86.m256i_i64[1];
                        *(uint64 *)&wide_112 = vector_83.m256i_i64[2] | wide_96 | vector_86.m256i_i64[2];
                        *((uint64 *)&wide_112 + 1) = *((uint64 *)&wide_102 + 1) | vector_86.m256i_i64[3];
                        wide_109 = wide_111;
                        wide_110 = wide_112;
                        vector_87 = v256_pslld(v256_pminsd(vector_81, vector_68), 16);
                        *(uint64 *)&wide_115 = wide_111 | vector_87.m256i_i64[0];
                        *((uint64 *)&wide_115 + 1) = *((uint64 *)&wide_109 + 1) | vector_87.m256i_i64[1];
                        *(uint64 *)&wide_116 = wide_112 | vector_87.m256i_i64[2];
                        *((uint64 *)&wide_116 + 1) = *((uint64 *)&wide_110 + 1) | vector_87.m256i_i64[3];
                        wide_113 = wide_115;
                        wide_114 = wide_116;
                        vector_88 = v256_pcmpgtd(vector_67, vector_2);
                        *(uint64 *)&wide_117 = vector_88.m256i_i64[0] & wide_107;
                        *((uint64 *)&wide_117 + 1) = vector_88.m256i_i64[1] & vector_84.m256i_i64[1];
                        *(uint64 *)&wide_118 = vector_88.m256i_i64[2] & wide_108;
                        *((uint64 *)&wide_118 + 1) = vector_88.m256i_i64[3] & vector_84.m256i_i64[3];
                        *(uint128 *)vector_61.m256i_i8 = wide_117;
                        *(uint128 *)&vector_61.m256i_u64[2] = wide_118;
                        *(uint64 *)&wide_119 = vector_69.m256i_i64[0] & wide_115;
                        *((uint64 *)&wide_119 + 1) = vector_69.m256i_i64[1] & *((uint64 *)&wide_113 + 1);
                        *(uint64 *)&wide_120 = vector_69.m256i_i64[2] & wide_116;
                        *((uint64 *)&wide_120 + 1) = vector_69.m256i_i64[3] & *((uint64 *)&wide_114 + 1);
                        *(uint128 *)vector_62.m256i_i8 = wide_119;
                        *(uint128 *)&vector_62.m256i_u64[2] = wide_120;
                    }
                    pointer_1[4] = vector_61;
                    pointer_1[5] = vector_62;
                    vector_89 = AT(Vec256, value_8, 192);
                    vector_90 = AT(Vec256, value_8, 224);
                    *(uint128 *)vector_91.m256i_i8 = *(uint128 *)vector_89.m256i_i8 | *(uint128 *)vector_90.m256i_i8;
                    *(uint128 *)&vector_91.m256i_u64[2] = *(uint128 *)&vector_89.m256i_u64[2] | *(uint128 *)&vector_90.m256i_u64[2];
                    if (!v256_ptestz(vector_91, vector_91)) {
                        vector_92.m256i_i32[0] = 1;
                        vector_92.m256i_i32[1] = 1;
                        vector_92.m256i_i32[2] = 1;
                        vector_92.m256i_i32[3] = 1;
                        vector_92.m256i_i32[4] = 1;
                        vector_92.m256i_i32[5] = 1;
                        vector_92.m256i_i32[6] = 1;
                        vector_92.m256i_i32[7] = 1;
                        vector_93.m256_f32[0] = 255.0;
                        vector_93.m256_f32[1] = 255.0;
                        vector_93.m256_f32[2] = 255.0;
                        vector_93.m256_f32[3] = 255.0;
                        vector_93.m256_f32[4] = 255.0;
                        vector_93.m256_f32[5] = 255.0;
                        vector_93.m256_f32[6] = 255.0;
                        vector_93.m256_f32[7] = 255.0;
                        vector_94 = v256_psrld(vector_90, 24);
                        vector_95 = v256_psrld(vector_89, 24);
                        vector_96 = v256_pmaxud(vector_94, vector_92);
                        vector_97 = v256_pcmpgtd(vector_94, vector_2);
                        vector_98 = v256_divps(vector_93, v256_cvtdq2ps(vector_96));
                        vector_96.m256i_i32[0] = 255;
                        vector_96.m256i_i32[1] = 255;
                        vector_96.m256i_i32[2] = 255;
                        vector_96.m256i_i32[3] = 255;
                        vector_96.m256i_i32[4] = 255;
                        vector_96.m256i_i32[5] = 255;
                        vector_96.m256i_i32[6] = 255;
                        vector_96.m256i_i32[7] = 255;
                        vector_99 = v256_divps(vector_93, v256_cvtdq2ps(v256_pmaxud(vector_95, vector_92)));
                        *(uint64 *)&wide_121 = vector_96.m256i_i64[0] & vector_90.m256i_i64[0];
                        *((uint64 *)&wide_121 + 1) = vector_96.m256i_i64[1] & vector_90.m256i_i64[1];
                        *(uint64 *)&wide_122 = vector_96.m256i_i64[2] & vector_90.m256i_i64[2];
                        *((uint64 *)&wide_122 + 1) = vector_96.m256i_i64[3] & vector_90.m256i_i64[3];
                        *(uint128 *)vector_100.m256i_i8 = wide_121;
                        *(uint128 *)&vector_100.m256i_u64[2] = wide_122;
                        *(uint64 *)&wide_123 = vector_96.m256i_i64[0] & vector_89.m256i_i64[0];
                        *((uint64 *)&wide_123 + 1) = vector_96.m256i_i64[1] & vector_89.m256i_i64[1];
                        *(uint64 *)&wide_124 = vector_96.m256i_i64[2] & vector_89.m256i_i64[2];
                        *((uint64 *)&wide_124 + 1) = vector_96.m256i_i64[3] & vector_89.m256i_i64[3];
                        *(uint128 *)vector_92.m256i_i8 = wide_123;
                        *(uint128 *)&vector_92.m256i_u64[2] = wide_124;
                        vector_101 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_90, (Vec256)block_244f40)), vector_98, vector_1);
                        vector_102 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_90, (Vec256)block_244de0)), vector_98, vector_1);
                        vector_103 = v256_fmadd213ps(v256_cvtdq2ps(vector_100), vector_98, vector_1);
                        vector_104 = v256_fmadd213ps(v256_cvtdq2ps(vector_92), vector_99, vector_1);
                        vector_105 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_89, (Vec256)block_244f40)), vector_99, vector_1);
                        vector_106 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_89, (Vec256)block_244de0)), vector_99, vector_1);
                        vector_107 = v256_cvttps2dq(vector_103);
                        vector_108 = v256_cvttps2dq(vector_101);
                        vector_109 = v256_cvttps2dq(vector_102);
                        vector_102.m256_f32[0] = -1.7014118e38;
                        vector_102.m256_f32[1] = -1.7014118e38;
                        vector_102.m256_f32[2] = -1.7014118e38;
                        vector_102.m256_f32[3] = -1.7014118e38;
                        vector_102.m256_f32[4] = -1.7014118e38;
                        vector_102.m256_f32[5] = -1.7014118e38;
                        vector_102.m256_f32[6] = -1.7014118e38;
                        vector_102.m256_f32[7] = -1.7014118e38;
                        vector_110 = v256_pminsd(v256_cvttps2dq(vector_104), vector_96);
                        vector_111 = v256_pminsd(vector_107, vector_96);
                        vector_112 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_105), vector_96), 8);
                        *(uint64 *)&wide_127 = *(uint64 *)vector_102.m256_f32 & vector_89.m256i_i64[0];
                        *((uint64 *)&wide_127 + 1) = *(uint64 *)&vector_102.m256_f32[2] & vector_89.m256i_i64[1];
                        *(uint64 *)&wide_128 = *(uint64 *)&vector_102.m256_f32[4] & vector_89.m256i_i64[2];
                        *((uint64 *)&wide_128 + 1) = *(uint64 *)&vector_102.m256_f32[6] & vector_89.m256i_i64[3];
                        wide_125 = wide_127;
                        wide_126 = wide_128;
                        *(uint64 *)&wide_131 = *(uint64 *)vector_102.m256_f32 & vector_90.m256i_i64[0];
                        *((uint64 *)&wide_131 + 1) = *(uint64 *)&vector_102.m256_f32[2] & vector_90.m256i_i64[1];
                        *(uint64 *)&wide_132 = *(uint64 *)&vector_102.m256_f32[4] & vector_90.m256i_i64[2];
                        *((uint64 *)&wide_132 + 1) = *(uint64 *)&vector_102.m256_f32[6] & vector_90.m256i_i64[3];
                        wide_129 = wide_131;
                        wide_130 = wide_132;
                        *(uint64 *)&wide_135 = vector_110.m256i_i64[0] | wide_127;
                        *((uint64 *)&wide_135 + 1) = vector_110.m256i_i64[1] | *((uint64 *)&wide_125 + 1);
                        *(uint64 *)&wide_136 = vector_110.m256i_i64[2] | wide_128;
                        *((uint64 *)&wide_136 + 1) = vector_110.m256i_i64[3] | *((uint64 *)&wide_126 + 1);
                        wide_133 = wide_135;
                        wide_134 = wide_136;
                        *(uint64 *)&wide_139 = vector_111.m256i_i64[0] | wide_131;
                        *((uint64 *)&wide_139 + 1) = vector_111.m256i_i64[1] | *((uint64 *)&wide_129 + 1);
                        *(uint64 *)&wide_140 = vector_111.m256i_i64[2] | wide_132;
                        *((uint64 *)&wide_140 + 1) = vector_111.m256i_i64[3] | *((uint64 *)&wide_130 + 1);
                        wide_137 = wide_139;
                        wide_138 = wide_140;
                        *(uint64 *)&wide_141 = vector_110.m256i_i64[0] | wide_127 | vector_112.m256i_i64[0];
                        *((uint64 *)&wide_141 + 1) = *((uint64 *)&wide_133 + 1) | vector_112.m256i_i64[1];
                        *(uint64 *)&wide_142 = vector_110.m256i_i64[2] | wide_128 | vector_112.m256i_i64[2];
                        *((uint64 *)&wide_142 + 1) = *((uint64 *)&wide_134 + 1) | vector_112.m256i_i64[3];
                        *(uint128 *)vector_112.m256i_i8 = wide_141;
                        *(uint128 *)&vector_112.m256i_u64[2] = wide_142;
                        vector_113 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_106), vector_96), 16);
                        *(uint64 *)&wide_143 = wide_141 | vector_113.m256i_i64[0];
                        *((uint64 *)&wide_143 + 1) = vector_112.m256i_i64[1] | vector_113.m256i_i64[1];
                        *(uint64 *)&wide_144 = wide_142 | vector_113.m256i_i64[2];
                        *((uint64 *)&wide_144 + 1) = vector_112.m256i_i64[3] | vector_113.m256i_i64[3];
                        *(uint128 *)vector_112.m256i_i8 = wide_143;
                        *(uint128 *)&vector_112.m256i_u64[2] = wide_144;
                        vector_114 = v256_pslld(v256_pminsd(vector_108, vector_96), 8);
                        *(uint64 *)&wide_147 = vector_111.m256i_i64[0] | wide_131 | vector_114.m256i_i64[0];
                        *((uint64 *)&wide_147 + 1) = *((uint64 *)&wide_137 + 1) | vector_114.m256i_i64[1];
                        *(uint64 *)&wide_148 = vector_111.m256i_i64[2] | wide_132 | vector_114.m256i_i64[2];
                        *((uint64 *)&wide_148 + 1) = *((uint64 *)&wide_138 + 1) | vector_114.m256i_i64[3];
                        wide_145 = wide_147;
                        wide_146 = wide_148;
                        vector_115 = v256_pslld(v256_pminsd(vector_109, vector_96), 16);
                        *(uint64 *)&wide_151 = wide_147 | vector_115.m256i_i64[0];
                        *((uint64 *)&wide_151 + 1) = *((uint64 *)&wide_145 + 1) | vector_115.m256i_i64[1];
                        *(uint64 *)&wide_152 = wide_148 | vector_115.m256i_i64[2];
                        *((uint64 *)&wide_152 + 1) = *((uint64 *)&wide_146 + 1) | vector_115.m256i_i64[3];
                        wide_149 = wide_151;
                        wide_150 = wide_152;
                        vector_116 = v256_pcmpgtd(vector_95, vector_2);
                        *(uint64 *)&wide_153 = vector_116.m256i_i64[0] & wide_143;
                        *((uint64 *)&wide_153 + 1) = vector_116.m256i_i64[1] & vector_112.m256i_i64[1];
                        *(uint64 *)&wide_154 = vector_116.m256i_i64[2] & wide_144;
                        *((uint64 *)&wide_154 + 1) = vector_116.m256i_i64[3] & vector_112.m256i_i64[3];
                        *(uint128 *)vector_89.m256i_i8 = wide_153;
                        *(uint128 *)&vector_89.m256i_u64[2] = wide_154;
                        *(uint64 *)&wide_155 = vector_97.m256i_i64[0] & wide_151;
                        *((uint64 *)&wide_155 + 1) = vector_97.m256i_i64[1] & *((uint64 *)&wide_149 + 1);
                        *(uint64 *)&wide_156 = vector_97.m256i_i64[2] & wide_152;
                        *((uint64 *)&wide_156 + 1) = vector_97.m256i_i64[3] & *((uint64 *)&wide_150 + 1);
                        *(uint128 *)vector_90.m256i_i8 = wide_155;
                        *(uint128 *)&vector_90.m256i_u64[2] = wide_156;
                    }
                    pointer_1[6] = vector_89;
                    pointer_1[7] = vector_90;
                    if (value_11) {
                        for (i = 0; i != 256; i += 64) {
                            *(uint128 *)(value_8 + i + 32) = 0u;
                            *(uint128 *)(value_8 + i + 48) = *(uint128 *)&vector_2.m256i_u64[2];
                            AT(uint128, value_8, i) = 0u;
                            *(uint128 *)(value_8 + i + 16) = *(uint128 *)&vector_2.m256i_u64[2];
                        }
                    }
                }
                value_7 |= value_10;
                ++value_9;
                value_8 += 256;
                pointer_1 += 8;
            }
            if (value_2)
                *(uint32 *)(value_2 + 4 * value_4) = value_7;
            ++value_4;
        }
    }
    *(uint64 *)current_drawing_target_bitmap = value_1;
    AT(uint64, current_drawing_target_bitmap, 8) = value_3;
    result = *(uint64 *)ymmword_3183F0.m256_f32;
    AT(uint64, current_drawing_target_bitmap, 32) = *(uint64 *)ymmword_3183F0.m256_f32;
    AT(uint128, current_drawing_target_bitmap, 16) = *(uint128 *)&ymmword_3183D0.m256_f32[4];
    AT(uint64, current_drawing_target_bitmap, 40) = value_2;
    AT(uint128, current_drawing_target_bitmap, 48) = *(uint128 *)&ymmword_3183F0.m256_f32[4];
    return result;
}

// Converts a coordinate to a pixel row inside the clip range.
int64 scale_and_clip_row(int64 arg_1, double row_top_position) {
    int64 result;
    int value_1;

    result = round_and_clamp(AT(uint32, arg_1, 20), row_top_position * AT(double, arg_1, 24));
    value_1 = AT(uint32, arg_1, 16);
    if ((int)result <= value_1)
        return (uint32)value_1;
    return result;
}

// Draws a hollow rectangle from two contours.
int64 draw_bitmap_frame(uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                        double amount_6) {
    double amount_7, amount_8, amount_9, amount_10, amount_11;
    int64 value_1;
    double buffer_1[11];

    buffer_1[0] = amount_1;
    buffer_1[1] = amount_2;
    value_1 = 0x400000004LL;
    buffer_1[2] = amount_1 + amount_3;
    buffer_1[3] = amount_2;
    buffer_1[4] = amount_1 + amount_3;
    buffer_1[5] = amount_2 + amount_4;
    buffer_1[6] = amount_1;
    buffer_1[7] = amount_2 + amount_4;
    buffer_1[8] = amount_1 + amount_5;
    buffer_1[9] = amount_2 + amount_5;
    buffer_1[10] = amount_1 + amount_5;
    amount_7 = amount_2 + amount_4 - amount_5;
    amount_8 = amount_1 + amount_3 - amount_5;
    amount_9 = amount_7;
    amount_10 = amount_8;
    amount_11 = amount_2 + amount_5;
    return fill_bitmap_contours(&menu_bitmap_target, buffer_1, &value_1, 2u, shifted_accent_color, amount_6);
}

// Draws two thick line segments as quads.
int64 draw_bitmap_cross(int64 arg_1, uint32 shifted_accent_color, double amount_1, double amount_2) {
    int128 wide_1;
    double amount_3;
    int64 value_1;
    uint64 value_2;
    Vec128 vector_1, vector_2, vector_4, vector_5;
    Vec256 vector_3, vector_6;
    Vec256 vector_7, vector_8, vector_9, vector_10, vector_11;
    Vec256 vector_12;
    Vec256 buffer_1[13];
    uint32 buffer_2[8];

    amount_3 = amount_1 * 0.5;
    value_1 = 0;
    value_2 = 0;
    while (value_1 != 2) {
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = (double)(int)(value_1 ^ 1);
        vector_2.m128d_f64[0] = -(double)(int)value_1;
        *(uint64 *)&vector_2.m128d_f64[1] = *((uint64 *)&wide_1 + 1) ^ 0x8000000000000000LL;
        *(Vec128 *)vector_3.m256i_i8 = v_unpcklpd(vector_1, vector_2);
        vector_3.m256i_i64[2] = 0;
        vector_3.m256i_i64[3] = 0;
        vector_4 = v_subpd(*(Vec128 *)(arg_1 + value_2 + 16), AT(Vec128, arg_1, value_2));
        vector_5 = v_mulpd(vector_4, vector_4);
        vector_5.m128d_f64[0] =
            amount_3 / sqrt(vector_4.m128d_f64[0] * vector_4.m128d_f64[0] + v_shufpd(vector_5, vector_5, 1).m128d_f64[0]);
        vector_5.m128d_f64[1] = vector_5.m128d_f64[0];
        *(Vec128 *)vector_6.m256i_i8 = v_mulpd(vector_4, vector_5);
        vector_6.m256i_i64[2] = 0;
        vector_6.m256i_i64[3] = 0;
        *(uint128 *)vector_7.m256d_f64 = *(uint128 *)vector_6.m256i_i8;
        *(uint128 *)&vector_7.m256d_f64[2] = *(uint128 *)vector_6.m256i_i8;
        vector_8 = v256_fmadd213pd(vector_7, (Vec256)v256_permpd(vector_3, 5), AT(Vec256, arg_1, value_2));
        vector_9 = (Vec256)v256_permpd(vector_6, 17);
        buffer_2[value_1++] = 4;
        vector_10 = v256_subpd(vector_8, vector_9);
        vector_11 = v256_addpd(vector_9, vector_8);
        *(Vec256 *)((char *)&vector_12 + 4 * value_2) = v256_blendpd(vector_11, vector_10, 10);
        buffer_1[value_2 / 8] = (Vec256)v256_permpd((Vec256)v256_blendpd(vector_10, vector_11, 10), 78);
        value_2 += 16LL;
    }
    return fill_bitmap_contours(&menu_bitmap_target, &vector_12, buffer_2, 2u, shifted_accent_color, amount_2);
}

// Fills a circle as a 32 point polygon.
int64 draw_bitmap_circle(uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3) {
    double amount_4, amount_5, amount_6, amount_7;
    int64 i;
    uint64 buffer_1[64];

    amount_4 = 1.0;
    amount_5 = 0.0;
    for (i = 0; i != 64; i += 2) {
        amount_6 = amount_3 * amount_5 + amount_2;
        amount_7 = amount_4 * 0.98078528 + amount_5 * -0.19509032;
        amount_5 = amount_4 * 0.19509032 + amount_5 * 0.98078528;
        *(double *)&buffer_1[i] = amount_3 * amount_4 + amount_1;
        *(double *)&buffer_1[i + 1] = amount_6;
        amount_4 = amount_7;
    }
    return fill_bitmap_polygon(&menu_bitmap_target, buffer_1, 32, shifted_accent_color, 1.0);
}

// Fills a rectangle as a four point polygon.
int64 draw_bitmap_rect(uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5) {
    double buffer_1[8];

    buffer_1[0] = amount_1;
    buffer_1[1] = amount_2;
    buffer_1[2] = amount_1 + amount_3;
    buffer_1[3] = amount_2;
    buffer_1[4] = amount_1 + amount_3;
    buffer_1[5] = amount_2 + amount_4;
    buffer_1[6] = amount_1;
    buffer_1[7] = amount_2 + amount_4;
    return fill_bitmap_polygon(&menu_bitmap_target, buffer_1, 4, shifted_accent_color, amount_5);
}

// Probably: fills a six point shape from a table of offsets.
int64 draw_bitmap_star(int64 arg_1, uint32 shifted_accent_color, double amount_1, double amount_2, double amount_3) {
    int64 i;
    double amount_4;
    double buffer_1[32];

    for (i = 0; i != 12; ++i) {
        amount_4 = amount_1;
        if ((i & 1) != 0)
            amount_4 = amount_2;
        buffer_1[i] = amount_3 * ((double)*(int16 *)(arg_1 + 2 * i) * 0.1) + amount_4;
    }
    return fill_bitmap_polygon(&menu_bitmap_target, buffer_1, 6, shifted_accent_color, 1.0);
}

// ============================================================================
//  Rasterizing
// ============================================================================

// Blends a glyph's coverage rows into the bitmap with vector code.
int64 blit_glyph_coverage(int64 arg_1, int round, int scale, uint32 round_2, uint32 round_3, uint32 scale_2) {
    int value_1, value_14, value_21, value_25;
    uint32 value_2, value_10, value_11, value_12, value_13, value_16, value_19, value_20, value_26, value_27;
    int64 value_3, result, value_4, scale_3, value_5, value_6, value_7, value_8, value_9, i, value_15, value_17, j, scale_4;
    int64 scale_5, value_22, value_23, value_24;
    Vec256 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec256 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_23, vector_25, vector_28, vector_31, vector_32,
        vector_33, vector_35, vector_36;
    Vec256 vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47,
        vector_48, vector_49, vector_50;
    Vec256 vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60, vector_61,
        vector_62, vector_69, vector_76;
    Vec256 vector_77, vector_78, vector_79, vector_80, vector_81, vector_83, vector_84, vector_85, vector_95, vector_96, vector_97,
        vector_98, vector_99, vector_100;
    Vec256 vector_101, vector_102, vector_103, vector_104;
    Vec128 vector_3, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_70, vector_71, vector_72, vector_73,
        vector_74, vector_75;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56;
    int128 wide_57, wide_58, wide_59, wide_60, wide_61, wide_62, wide_63, wide_64, wide_65, wide_66, wide_67, wide_68, wide_69, wide_70;
    int128 wide_71, wide_72, wide_73, wide_74, wide_75, wide_76, wide_77, wide_78, wide_79, wide_80, wide_81, wide_82, wide_83, wide_84;
    int128 wide_85, wide_86, wide_87, wide_88, wide_89, wide_90, wide_91, wide_92, wide_93, wide_94, wide_95, wide_96;
    Vec256 vector_22, vector_24, vector_26, vector_27, vector_29, vector_30, vector_34, vector_82, vector_86, vector_87, vector_88,
        vector_89, vector_90, vector_91;
    Vec256 vector_92, vector_93, vector_94, vector_105, vector_106, vector_107, vector_108, vector_109, vector_110, vector_111, vector_112;
    char value_18;
    uint32 buffer_1[8];
    uint32 *pointer_1;

    if (pointer_1)
        value_1 = pointer_1[2];
    else
        value_1 = 0;
    value_2 = value_27;
    mark_dirty_tiles(arg_1, round_2, round_3, scale_2, value_25);
    value_3 = 0;
    result = value_1 & (uint32) ~(value_1 >> 31);
    while (result != value_3) {
        buffer_1[value_3] = pointer_1[2 * value_3 + 3] + 1248 * pointer_1[2 * value_3 + 4];
        ++value_3;
    }
    vector_1 = v256_pbroadcastw(*(Vec128 *)&pictures_short_244930);
    vector_2 = v256_pbroadcastw(*(Vec128 *)&pictures_short_244932);
    value_4 = value_1;
    value_22 = -(int64)round;
    scale_3 = (int)scale_2;
    value_23 = long_3104a8;
    value_21 = value_1;
    value_24 = -(int64)buffer_1[0];
    vector_109 = (Vec256)v256_pbroadcastw((Vec128)value_27);
    scale_5 = scale;
    while (scale_3 < value_25) {
        scale_4 = scale_3;
        value_5 = value_22 + value_23 + 1248 * (scale_3 - scale_5) + 642080;
        value_6 = (int)(round_2 & 0xFFFFFFF0);
        while (value_6 < (int)round_3) {
            value_7 = value_5 + value_6;
            value_8 = 0;
            vector_3 = AT(Vec128, value_5, value_6);
            while (result != value_8) {
                value_9 = (int)buffer_1[value_8++];
                *(uint128 *)&vector_3 |= *(uint128 *)(value_7 - value_9);
            }
            if (v_ptestz(vector_3, vector_3)) {
                value_6 += 16;
            } else {
                vector_4 = vector_1;
                if (value_1) {
                    value_10 = pointer_1[1];
                    if (value_10) {
                        vector_5 = v256_pmovzxbw(AT(Vec128, value_7, value_24));
                        if (value_10 != 255) {
                            vector_6 = v256_paddw(v256_pmullw(v256_pbroadcastw((Vec128)value_10), vector_5), vector_2);
                            vector_5 = v256_psrlw(v256_paddw(v256_psrlw(vector_6, 8), vector_6), 8);
                        }
                    } else {
                        *(uint128 *)vector_5.m256i_i8 = 0u;
                        vector_5.m256i_i64[2] = 0;
                        vector_5.m256i_i64[3] = 0;
                    }
                    *(uint64 *)&wide_1 = vector_5.m256i_i64[0] ^ vector_1.m256i_i64[0];
                    *((uint64 *)&wide_1 + 1) = vector_5.m256i_i64[1] ^ vector_1.m256i_i64[1];
                    *(uint64 *)&wide_2 = vector_5.m256i_i64[2] ^ vector_1.m256i_i64[2];
                    *((uint64 *)&wide_2 + 1) = vector_5.m256i_i64[3] ^ vector_1.m256i_i64[3];
                    *(uint128 *)vector_4.m256i_i8 = wide_1;
                    *(uint128 *)&vector_4.m256i_u64[2] = wide_2;
                }
                vector_7 = v256_pmovzxbw(AT(Vec128, value_5, value_6));
                for (i = 1; i < value_4; ++i) {
                    value_11 = pointer_1[1];
                    if (value_11) {
                        vector_8 = v256_pmovzxbw(*(Vec128 *)(value_7 - (int)buffer_1[i]));
                        if (value_11 != 255) {
                            vector_9 = v256_paddw(v256_pmullw(v256_pbroadcastw((Vec128)value_11), vector_8), vector_2);
                            vector_8 = v256_psrlw(v256_paddw(v256_psrlw(vector_9, 8), vector_9), 8);
                        }
                    } else {
                        *(uint128 *)vector_8.m256i_i8 = 0u;
                        vector_8.m256i_i64[2] = 0;
                        vector_8.m256i_i64[3] = 0;
                    }
                    *(uint64 *)&wide_3 = vector_8.m256i_i64[0] ^ vector_1.m256i_i64[0];
                    *((uint64 *)&wide_3 + 1) = vector_8.m256i_i64[1] ^ vector_1.m256i_i64[1];
                    *(uint64 *)&wide_4 = vector_8.m256i_i64[2] ^ vector_1.m256i_i64[2];
                    *((uint64 *)&wide_4 + 1) = vector_8.m256i_i64[3] ^ vector_1.m256i_i64[3];
                    *(uint128 *)vector_10.m256i_i8 = wide_3;
                    *(uint128 *)&vector_10.m256i_u64[2] = wide_4;
                    vector_11 = v256_paddw(v256_pmullw(vector_10, vector_4), vector_2);
                    vector_4 = v256_psrlw(v256_paddw(v256_psrlw(vector_11, 8), vector_11), 8);
                }
                vector_12 = v256_psubw(vector_1, vector_4);
                if (value_6 < (int)round_2 || value_6 + 16 > (int)round_3) {
                    value_12 = round_2 - value_6;
                    if (value_6 >= (int)round_2)
                        value_12 = 0;
                    vector_13 = v256_pbroadcastw((Vec128)value_12);
                    value_13 = round_3 - value_6;
                    vector_14 = v256_pcmpeqw(vector_13, v256_pminuw(vector_13, (Vec256)pictures_block_245020));
                    if ((int)(round_3 - value_6) >= 16)
                        value_13 = 16;
                    vector_15 = v256_pbroadcastw((Vec128)value_13);
                    vector_16 = v256_pcmpeqw(vector_15, v256_pmaxuw(vector_15, (Vec256)pictures_block_2454e0));
                    *(uint64 *)&wide_7 = vector_14.m256i_i64[0] & vector_16.m256i_i64[0];
                    *((uint64 *)&wide_7 + 1) = vector_14.m256i_i64[1] & vector_16.m256i_i64[1];
                    *(uint64 *)&wide_8 = vector_14.m256i_i64[2] & vector_16.m256i_i64[2];
                    *((uint64 *)&wide_8 + 1) = vector_14.m256i_i64[3] & vector_16.m256i_i64[3];
                    wide_5 = wide_7;
                    wide_6 = wide_8;
                    *(uint64 *)&wide_9 = wide_7 & vector_7.m256i_i64[0];
                    *((uint64 *)&wide_9 + 1) = *((uint64 *)&wide_5 + 1) & vector_7.m256i_i64[1];
                    *(uint64 *)&wide_10 = wide_8 & vector_7.m256i_i64[2];
                    *((uint64 *)&wide_10 + 1) = *((uint64 *)&wide_6 + 1) & vector_7.m256i_i64[3];
                    *(uint128 *)vector_7.m256i_i8 = wide_9;
                    *(uint128 *)&vector_7.m256i_u64[2] = wide_10;
                    *(uint64 *)&wide_11 = wide_7 & vector_12.m256i_i64[0];
                    *((uint64 *)&wide_11 + 1) = *((uint64 *)&wide_5 + 1) & vector_12.m256i_i64[1];
                    *(uint64 *)&wide_12 = wide_8 & vector_12.m256i_i64[2];
                    *((uint64 *)&wide_12 + 1) = *((uint64 *)&wide_6 + 1) & vector_12.m256i_i64[3];
                    *(uint128 *)vector_12.m256i_i8 = wide_11;
                    *(uint128 *)&vector_12.m256i_u64[2] = wide_12;
                }
                if (value_2) {
                    vector_17 = vector_7;
                    if (value_2 != 255) {
                        vector_18 = v256_paddw(v256_pmullw(vector_7, (Vec256)vector_109), vector_2);
                        vector_17 = v256_psrlw(v256_paddw(v256_psrlw(vector_18, 8), vector_18), 8);
                    }
                } else {
                    *(uint128 *)vector_17.m256i_i8 = 0u;
                    vector_17.m256i_i64[2] = 0;
                    vector_17.m256i_i64[3] = 0;
                }
                value_14 = AT(uint32, arg_1, 56);
                value_15 = *(uint64 *)arg_1 + (uint32)(scale_4 * AT(uint32, arg_1, 8));
                vector_19 = *(Vec256 *)(value_15 + 4 * value_6);
                vector_20 = *(Vec256 *)(value_15 + 4 * value_6 + 32);
                if (!value_14) {
                    vector_21.m256i_i32[0] = 1;
                    vector_21.m256i_i32[1] = 1;
                    vector_21.m256i_i32[2] = 1;
                    vector_21.m256i_i32[3] = 1;
                    vector_21.m256i_i32[4] = 1;
                    vector_21.m256i_i32[5] = 1;
                    vector_21.m256i_i32[6] = 1;
                    vector_21.m256i_i32[7] = 1;
                    vector_112 = (Vec256)vector_12;
                    vector_22.m256_f32[0] = 0.0039215689;
                    vector_22.m256_f32[1] = 0.0039215689;
                    vector_22.m256_f32[2] = 0.0039215689;
                    vector_22.m256_f32[3] = 0.0039215689;
                    vector_22.m256_f32[4] = 0.0039215689;
                    vector_22.m256_f32[5] = 0.0039215689;
                    vector_22.m256_f32[6] = 0.0039215689;
                    vector_22.m256_f32[7] = 0.0039215689;
                    vector_23.m256i_i32[0] = 255;
                    vector_23.m256i_i32[1] = 255;
                    vector_23.m256i_i32[2] = 255;
                    vector_23.m256i_i32[3] = 255;
                    vector_23.m256i_i32[4] = 255;
                    vector_23.m256i_i32[5] = 255;
                    vector_23.m256i_i32[6] = 255;
                    vector_23.m256i_i32[7] = 255;
                    vector_24.m256_f32[0] = 0.5;
                    vector_24.m256_f32[1] = 0.5;
                    vector_24.m256_f32[2] = 0.5;
                    vector_24.m256_f32[3] = 0.5;
                    vector_24.m256_f32[4] = 0.5;
                    vector_24.m256_f32[5] = 0.5;
                    vector_24.m256_f32[6] = 0.5;
                    vector_24.m256_f32[7] = 0.5;
                    vector_111 = (Vec256)v256_psrld(vector_20, 24);
                    vector_110 = (Vec256)v256_psrld(vector_19, 24);
                    *(uint64 *)&wide_13 = vector_23.m256i_i64[0] & vector_19.m256i_i64[0];
                    *((uint64 *)&wide_13 + 1) = vector_23.m256i_i64[1] & vector_19.m256i_i64[1];
                    *(uint64 *)&wide_14 = vector_23.m256i_i64[2] & vector_19.m256i_i64[2];
                    *((uint64 *)&wide_14 + 1) = vector_23.m256i_i64[3] & vector_19.m256i_i64[3];
                    *(uint128 *)vector_25.m256i_i8 = wide_13;
                    *(uint128 *)&vector_25.m256i_u64[2] = wide_14;
                    vector_26 = v256_mulps(v256_cvtdq2ps(v256_pmaxud((Vec256)vector_110, vector_21)), vector_22);
                    vector_27 = v256_mulps(v256_cvtdq2ps(v256_pmaxud((Vec256)vector_111, vector_21)), vector_22);
                    *(uint64 *)&wide_15 = vector_23.m256i_i64[0] & vector_20.m256i_i64[0];
                    *((uint64 *)&wide_15 + 1) = vector_23.m256i_i64[1] & vector_20.m256i_i64[1];
                    *(uint64 *)&wide_16 = vector_23.m256i_i64[2] & vector_20.m256i_i64[2];
                    *((uint64 *)&wide_16 + 1) = vector_23.m256i_i64[3] & vector_20.m256i_i64[3];
                    *(uint128 *)vector_28.m256i_i8 = wide_15;
                    *(uint128 *)&vector_28.m256i_u64[2] = wide_16;
                    vector_29 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_20, (Vec256)block_244f40)), vector_27, vector_24);
                    vector_30 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_19, (Vec256)block_244f40)), vector_26, vector_24);
                    vector_31 = v256_pminsd(
                        v256_cvttps2dq(v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_20, (Vec256)block_244de0)), vector_27, vector_24)),
                        vector_23);
                    vector_32 = v256_pminsd(v256_cvttps2dq(v256_fmadd213ps(v256_cvtdq2ps(vector_25), vector_26, vector_24)), vector_23);
                    vector_33 = v256_pminsd(v256_cvttps2dq(v256_fmadd213ps(v256_cvtdq2ps(vector_28), vector_27, vector_24)), vector_23);
                    vector_34 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_19, (Vec256)block_244de0)), vector_26, vector_24);
                    vector_24.m256_f32[0] = -1.7014118e38;
                    vector_24.m256_f32[1] = -1.7014118e38;
                    vector_24.m256_f32[2] = -1.7014118e38;
                    vector_24.m256_f32[3] = -1.7014118e38;
                    vector_24.m256_f32[4] = -1.7014118e38;
                    vector_24.m256_f32[5] = -1.7014118e38;
                    vector_24.m256_f32[6] = -1.7014118e38;
                    vector_24.m256_f32[7] = -1.7014118e38;
                    vector_35 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_29), vector_23), 8);
                    *(uint64 *)&wide_19 = *(uint64 *)vector_24.m256_f32 & vector_20.m256i_i64[0];
                    *((uint64 *)&wide_19 + 1) = *(uint64 *)&vector_24.m256_f32[2] & vector_20.m256i_i64[1];
                    *(uint64 *)&wide_20 = *(uint64 *)&vector_24.m256_f32[4] & vector_20.m256i_i64[2];
                    *((uint64 *)&wide_20 + 1) = *(uint64 *)&vector_24.m256_f32[6] & vector_20.m256i_i64[3];
                    wide_17 = wide_19;
                    wide_18 = wide_20;
                    *(uint64 *)&wide_23 = *(uint64 *)vector_24.m256_f32 & vector_19.m256i_i64[0];
                    *((uint64 *)&wide_23 + 1) = *(uint64 *)&vector_24.m256_f32[2] & vector_19.m256i_i64[1];
                    *(uint64 *)&wide_24 = *(uint64 *)&vector_24.m256_f32[4] & vector_19.m256i_i64[2];
                    *((uint64 *)&wide_24 + 1) = *(uint64 *)&vector_24.m256_f32[6] & vector_19.m256i_i64[3];
                    wide_21 = wide_23;
                    wide_22 = wide_24;
                    *(uint64 *)&wide_27 = vector_33.m256i_i64[0] | wide_19;
                    *((uint64 *)&wide_27 + 1) = vector_33.m256i_i64[1] | *((uint64 *)&wide_17 + 1);
                    *(uint64 *)&wide_28 = vector_33.m256i_i64[2] | wide_20;
                    *((uint64 *)&wide_28 + 1) = vector_33.m256i_i64[3] | *((uint64 *)&wide_18 + 1);
                    wide_25 = wide_27;
                    wide_26 = wide_28;
                    *(uint64 *)&wide_31 = vector_32.m256i_i64[0] | wide_23;
                    *((uint64 *)&wide_31 + 1) = vector_32.m256i_i64[1] | *((uint64 *)&wide_21 + 1);
                    *(uint64 *)&wide_32 = vector_32.m256i_i64[2] | wide_24;
                    *((uint64 *)&wide_32 + 1) = vector_32.m256i_i64[3] | *((uint64 *)&wide_22 + 1);
                    wide_29 = wide_31;
                    wide_30 = wide_32;
                    vector_36 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_30), vector_23), 8);
                    *(uint64 *)&wide_35 = vector_33.m256i_i64[0] | wide_19 | vector_35.m256i_i64[0];
                    *((uint64 *)&wide_35 + 1) = *((uint64 *)&wide_25 + 1) | vector_35.m256i_i64[1];
                    *(uint64 *)&wide_36 = vector_33.m256i_i64[2] | wide_20 | vector_35.m256i_i64[2];
                    *((uint64 *)&wide_36 + 1) = *((uint64 *)&wide_26 + 1) | vector_35.m256i_i64[3];
                    wide_33 = wide_35;
                    wide_34 = wide_36;
                    vector_37 = v256_pslld(vector_31, 16);
                    *(uint64 *)&wide_39 = vector_36.m256i_i64[0] | wide_31;
                    *((uint64 *)&wide_39 + 1) = vector_36.m256i_i64[1] | *((uint64 *)&wide_29 + 1);
                    *(uint64 *)&wide_40 = vector_36.m256i_i64[2] | wide_32;
                    *((uint64 *)&wide_40 + 1) = vector_36.m256i_i64[3] | *((uint64 *)&wide_30 + 1);
                    wide_37 = wide_39;
                    wide_38 = wide_40;
                    *(uint64 *)&wide_43 = wide_35 | vector_37.m256i_i64[0];
                    *((uint64 *)&wide_43 + 1) = *((uint64 *)&wide_33 + 1) | vector_37.m256i_i64[1];
                    *(uint64 *)&wide_44 = wide_36 | vector_37.m256i_i64[2];
                    *((uint64 *)&wide_44 + 1) = *((uint64 *)&wide_34 + 1) | vector_37.m256i_i64[3];
                    wide_41 = wide_43;
                    wide_42 = wide_44;
                    vector_38 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_34), vector_23), 16);
                    *(uint64 *)&wide_47 = vector_36.m256i_i64[0] | wide_31 | vector_38.m256i_i64[0];
                    *((uint64 *)&wide_47 + 1) = *((uint64 *)&wide_37 + 1) | vector_38.m256i_i64[1];
                    *(uint64 *)&wide_48 = vector_36.m256i_i64[2] | wide_32 | vector_38.m256i_i64[2];
                    *((uint64 *)&wide_48 + 1) = *((uint64 *)&wide_38 + 1) | vector_38.m256i_i64[3];
                    wide_45 = wide_47;
                    wide_46 = wide_48;
                    *(uint128 *)vector_38.m256i_i8 = 0u;
                    vector_38.m256i_i64[2] = 0;
                    vector_38.m256i_i64[3] = 0;
                    vector_39 = v256_pcmpgtd((Vec256)vector_110, vector_38);
                    *(uint64 *)&wide_49 = vector_39.m256i_i64[0] & wide_47;
                    *((uint64 *)&wide_49 + 1) = vector_39.m256i_i64[1] & *((uint64 *)&wide_45 + 1);
                    *(uint64 *)&wide_50 = vector_39.m256i_i64[2] & wide_48;
                    *((uint64 *)&wide_50 + 1) = vector_39.m256i_i64[3] & *((uint64 *)&wide_46 + 1);
                    *(uint128 *)vector_19.m256i_i8 = wide_49;
                    *(uint128 *)&vector_19.m256i_u64[2] = wide_50;
                    vector_40 = v256_pcmpgtd((Vec256)vector_111, vector_38);
                    *(uint64 *)&wide_51 = vector_40.m256i_i64[0] & wide_43;
                    *((uint64 *)&wide_51 + 1) = vector_40.m256i_i64[1] & *((uint64 *)&wide_41 + 1);
                    *(uint64 *)&wide_52 = vector_40.m256i_i64[2] & wide_44;
                    *((uint64 *)&wide_52 + 1) = vector_40.m256i_i64[3] & *((uint64 *)&wide_42 + 1);
                    *(uint128 *)vector_20.m256i_i8 = wide_51;
                    *(uint128 *)&vector_20.m256i_u64[2] = wide_52;
                    vector_12 = (Vec256)vector_112;
                }
                if (value_1)
                    value_16 = *pointer_1;
                else
                    value_16 = 0;
                value_17 = 0;
                vector_41 = v256_paddw(v256_pmullw(vector_12, v256_psubw(vector_1, vector_7)), vector_2);
                vector_42 = v256_psrlw(v256_paddw(v256_psrlw(vector_41, 8), vector_41), 8);
                value_18 = 16;
                while (value_17 != 16) {
                    value_19 = (uint8)(value_26 >> value_18);
                    if (value_17 == 12)
                        value_19 = 255;
                    if (value_19) {
                        vector_43 = vector_17;
                        if (value_19 != 255) {
                            vector_44 = v256_paddw(v256_pmullw(v256_pbroadcastw((Vec128)value_19), vector_17), vector_2);
                            vector_43 = v256_psrlw(v256_paddw(v256_psrlw(vector_44, 8), vector_44), 8);
                        }
                    } else {
                        *(uint128 *)vector_43.m256i_i8 = 0u;
                        vector_43.m256i_i64[2] = 0;
                        vector_43.m256i_i64[3] = 0;
                    }
                    value_20 = (uint8)(value_16 >> value_18);
                    if (value_17 == 12)
                        value_20 = 255;
                    if (value_20) {
                        vector_45 = vector_42;
                        if (value_20 != 255) {
                            vector_46 = v256_paddw(v256_pmullw(v256_pbroadcastw((Vec128)value_20), vector_42), vector_2);
                            vector_45 = v256_psrlw(v256_paddw(v256_psrlw(vector_46, 8), vector_46), 8);
                        }
                    } else {
                        *(uint128 *)vector_45.m256i_i8 = 0u;
                        vector_45.m256i_i64[2] = 0;
                        vector_45.m256i_i64[3] = 0;
                    }
                    value_18 -= 8;
                    *(Vec256 *)((char *)&vector_105 + 8 * value_17) = v256_paddw(vector_43, vector_45);
                    value_17 += 4;
                }
                *(uint64 *)&wide_53 = vector_19.m256i_i64[0] | vector_20.m256i_i64[0];
                *((uint64 *)&wide_53 + 1) = vector_19.m256i_i64[1] | vector_20.m256i_i64[1];
                *(uint64 *)&wide_54 = vector_19.m256i_i64[2] | vector_20.m256i_i64[2];
                *((uint64 *)&wide_54 + 1) = vector_19.m256i_i64[3] | vector_20.m256i_i64[3];
                *(uint128 *)vector_47.m256i_i8 = wide_53;
                *(uint128 *)&vector_47.m256i_u64[2] = wide_54;
                if (!v256_ptestz(vector_47, vector_47)) {
                    vector_48.m256i_i32[0] = 201851904;
                    vector_48.m256i_i32[1] = 201851904;
                    vector_48.m256i_i32[2] = 201851904;
                    vector_48.m256i_i32[3] = 201851904;
                    vector_48.m256i_i32[4] = 201851904;
                    vector_48.m256i_i32[5] = 201851904;
                    vector_48.m256i_i32[6] = 201851904;
                    vector_48.m256i_i32[7] = 201851904;
                    *(uint64 *)&wide_55 = vector_42.m256i_i64[0] ^ vector_1.m256i_i64[0];
                    *((uint64 *)&wide_55 + 1) = vector_42.m256i_i64[1] ^ vector_1.m256i_i64[1];
                    *(uint64 *)&wide_56 = vector_42.m256i_i64[2] ^ vector_1.m256i_i64[2];
                    *((uint64 *)&wide_56 + 1) = vector_42.m256i_i64[3] ^ vector_1.m256i_i64[3];
                    *(uint128 *)vector_49.m256i_i8 = wide_55;
                    *(uint128 *)&vector_49.m256i_u64[2] = wide_56;
                    vector_50.m256i_i32[0] = 218694913;
                    vector_50.m256i_i32[1] = 218694913;
                    vector_50.m256i_i32[2] = 218694913;
                    vector_50.m256i_i32[3] = 218694913;
                    vector_50.m256i_i32[4] = 218694913;
                    vector_50.m256i_i32[5] = 218694913;
                    vector_50.m256i_i32[6] = 218694913;
                    vector_50.m256i_i32[7] = 218694913;
                    vector_51 = v256_psubw(vector_49, vector_17);
                    vector_52 = v256_pshufb(vector_19, vector_48);
                    vector_53 = v256_pshufb(vector_20, vector_48);
                    *(Vec128 *)vector_48.m256i_i8 = v_pmovsxbd((Vec128)0x4000000u);
                    vector_48.m256i_i64[2] = 0;
                    vector_48.m256i_i64[3] = 0;
                    vector_54 = v256_paddw(
                        v256_pmullw(vector_51,
                                    v256_pmovzxbw(v_pblendd(v_punpckldq(*(Vec128 *)vector_52.m256i_i8, *(Vec128 *)&vector_52.m256i_u64[2]),
                                                            AS(Vec128, v256_permd(vector_48, vector_53)), 12))),
                        vector_2);
                    vector_105 = (Vec256)v256_paddw(v256_psrlw(v256_paddw(v256_psrlw(vector_54, 8), vector_54), 8), (Vec256)vector_105);
                    vector_55 = v256_pshufb(vector_19, vector_50);
                    vector_56 = v256_pshufb(vector_20, vector_50);
                    vector_50.m256i_i32[0] = 235537922;
                    vector_50.m256i_i32[1] = 235537922;
                    vector_50.m256i_i32[2] = 235537922;
                    vector_50.m256i_i32[3] = 235537922;
                    vector_50.m256i_i32[4] = 235537922;
                    vector_50.m256i_i32[5] = 235537922;
                    vector_50.m256i_i32[6] = 235537922;
                    vector_50.m256i_i32[7] = 235537922;
                    vector_57 = v256_paddw(
                        v256_pmullw(vector_51,
                                    v256_pmovzxbw(v_pblendd(v_punpckldq(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]),
                                                            AS(Vec128, v256_permd(vector_48, vector_56)), 12))),
                        vector_2);
                    vector_106 = (Vec256)v256_paddw(v256_psrlw(v256_paddw(v256_psrlw(vector_57, 8), vector_57), 8), (Vec256)vector_106);
                    vector_58 = v256_pshufb(vector_19, vector_50);
                    vector_59 = v256_pshufb(vector_20, vector_50);
                    vector_50.m256i_i32[0] = 252380931;
                    vector_50.m256i_i32[1] = 252380931;
                    vector_50.m256i_i32[2] = 252380931;
                    vector_50.m256i_i32[3] = 252380931;
                    vector_50.m256i_i32[4] = 252380931;
                    vector_50.m256i_i32[5] = 252380931;
                    vector_50.m256i_i32[6] = 252380931;
                    vector_50.m256i_i32[7] = 252380931;
                    vector_60 = v256_pshufb(vector_19, vector_50);
                    vector_61 = v256_paddw(
                        v256_pmullw(vector_51,
                                    v256_pmovzxbw(v_pblendd(v_punpckldq(*(Vec128 *)vector_58.m256i_i8, *(Vec128 *)&vector_58.m256i_u64[2]),
                                                            AS(Vec128, v256_permd(vector_48, vector_59)), 12))),
                        vector_2);
                    vector_62 = v256_paddw(
                        v256_pmullw(vector_51,
                                    v256_pmovzxbw(v_pblendd(v_punpckldq(*(Vec128 *)vector_60.m256i_i8, *(Vec128 *)&vector_60.m256i_u64[2]),
                                                            AS(Vec128, v256_permd(vector_48, v256_pshufb(vector_20, vector_50))), 12))),
                        vector_2);
                    vector_107 = (Vec256)v256_paddw(v256_psrlw(v256_paddw(v256_psrlw(vector_61, 8), vector_61), 8), (Vec256)vector_107);
                    vector_108 = (Vec256)v256_paddw(v256_psrlw(v256_paddw(v256_psrlw(vector_62, 8), vector_62), 8), (Vec256)vector_108);
                }
                value_1 = value_21;
                value_2 = value_27;
                for (j = 0; j != 128; j += 32)
                    *(Vec256 *)((char *)&vector_105 + j) = v256_pminuw(vector_1, *(Vec256 *)((char *)&vector_105 + j));
                vector_63.m128i_i64[0] = vector_1.m256i_i64[0] & *(uint64 *)vector_105.m256_f32;
                vector_63.m128i_i64[1] = vector_1.m256i_i64[1] & *(uint64 *)&vector_105.m256_f32[2];
                vector_64.m128i_i64[0] = vector_1.m256i_i64[2] & *(uint64 *)&vector_105.m256_f32[4];
                vector_64.m128i_i64[1] = vector_1.m256i_i64[3] & *(uint64 *)&vector_105.m256_f32[6];
                vector_65 = v_packuswb(vector_63, vector_64);
                vector_66.m128i_i64[0] = vector_1.m256i_i64[0] & *(uint64 *)vector_106.m256_f32;
                vector_66.m128i_i64[1] = vector_1.m256i_i64[1] & *(uint64 *)&vector_106.m256_f32[2];
                vector_67.m128i_i64[0] = vector_1.m256i_i64[2] & *(uint64 *)&vector_106.m256_f32[4];
                vector_67.m128i_i64[1] = vector_1.m256i_i64[3] & *(uint64 *)&vector_106.m256_f32[6];
                vector_68 = v_packuswb(vector_66, vector_67);
                *(Vec128 *)vector_69.m256i_i8 = v_punpcklbw(vector_65, vector_68);
                vector_70.m128i_i64[0] = vector_1.m256i_i64[0] & *(uint64 *)vector_107.m256_f32;
                vector_70.m128i_i64[1] = vector_1.m256i_i64[1] & *(uint64 *)&vector_107.m256_f32[2];
                vector_71.m128i_i64[0] = vector_1.m256i_i64[2] & *(uint64 *)&vector_107.m256_f32[4];
                vector_71.m128i_i64[1] = vector_1.m256i_i64[3] & *(uint64 *)&vector_107.m256_f32[6];
                *(Vec128 *)&vector_69.m256i_u64[2] = v_punpckhbw(vector_65, vector_68);
                vector_72 = v_packuswb(vector_70, vector_71);
                vector_73.m128i_i64[0] = vector_1.m256i_i64[0] & *(uint64 *)vector_108.m256_f32;
                vector_73.m128i_i64[1] = vector_1.m256i_i64[1] & *(uint64 *)&vector_108.m256_f32[2];
                vector_74.m128i_i64[0] = vector_1.m256i_i64[2] & *(uint64 *)&vector_108.m256_f32[4];
                vector_74.m128i_i64[1] = vector_1.m256i_i64[3] & *(uint64 *)&vector_108.m256_f32[6];
                vector_75 = v_packuswb(vector_73, vector_74);
                *(Vec128 *)vector_76.m256i_i8 = v_punpcklbw(vector_72, vector_75);
                *(Vec128 *)&vector_76.m256i_u64[2] = v_punpckhbw(vector_72, vector_75);
                vector_77 = v256_punpckhwd(vector_69, vector_76);
                vector_78 = v256_punpcklwd(vector_69, vector_76);
                vector_79 = v256_perm2i128(vector_78, vector_77, 49);
                vector_80 = v256_perm2i128(vector_78, vector_77, 32);
                if (!value_14) {
                    vector_81.m256i_i32[0] = 1;
                    vector_81.m256i_i32[1] = 1;
                    vector_81.m256i_i32[2] = 1;
                    vector_81.m256i_i32[3] = 1;
                    vector_81.m256i_i32[4] = 1;
                    vector_81.m256i_i32[5] = 1;
                    vector_81.m256i_i32[6] = 1;
                    vector_81.m256i_i32[7] = 1;
                    vector_82.m256_f32[0] = 255.0;
                    vector_82.m256_f32[1] = 255.0;
                    vector_82.m256_f32[2] = 255.0;
                    vector_82.m256_f32[3] = 255.0;
                    vector_82.m256_f32[4] = 255.0;
                    vector_82.m256_f32[5] = 255.0;
                    vector_82.m256_f32[6] = 255.0;
                    vector_82.m256_f32[7] = 255.0;
                    vector_83 = v256_psrld(vector_79, 24);
                    vector_84.m256i_i32[0] = 255;
                    vector_84.m256i_i32[1] = 255;
                    vector_84.m256i_i32[2] = 255;
                    vector_84.m256i_i32[3] = 255;
                    vector_84.m256i_i32[4] = 255;
                    vector_84.m256i_i32[5] = 255;
                    vector_84.m256i_i32[6] = 255;
                    vector_84.m256i_i32[7] = 255;
                    vector_85 = v256_psrld(vector_80, 24);
                    vector_86.m256_f32[0] = 0.5;
                    vector_86.m256_f32[1] = 0.5;
                    vector_86.m256_f32[2] = 0.5;
                    vector_86.m256_f32[3] = 0.5;
                    vector_86.m256_f32[4] = 0.5;
                    vector_86.m256_f32[5] = 0.5;
                    vector_86.m256_f32[6] = 0.5;
                    vector_86.m256_f32[7] = 0.5;
                    vector_87 = v256_divps(vector_82, v256_cvtdq2ps(v256_pmaxud(vector_83, vector_81)));
                    vector_88 = v256_divps(vector_82, v256_cvtdq2ps(v256_pmaxud(vector_85, vector_81)));
                    *(uint64 *)&wide_57 = vector_84.m256i_i64[0] & vector_79.m256i_i64[0];
                    *((uint64 *)&wide_57 + 1) = vector_84.m256i_i64[1] & vector_79.m256i_i64[1];
                    *(uint64 *)&wide_58 = vector_84.m256i_i64[2] & vector_79.m256i_i64[2];
                    *((uint64 *)&wide_58 + 1) = vector_84.m256i_i64[3] & vector_79.m256i_i64[3];
                    *(uint128 *)vector_82.m256_f32 = wide_57;
                    *(uint128 *)&vector_82.m256_f32[4] = wide_58;
                    *(uint64 *)&wide_59 = vector_84.m256i_i64[0] & vector_80.m256i_i64[0];
                    *((uint64 *)&wide_59 + 1) = vector_84.m256i_i64[1] & vector_80.m256i_i64[1];
                    *(uint64 *)&wide_60 = vector_84.m256i_i64[2] & vector_80.m256i_i64[2];
                    *((uint64 *)&wide_60 + 1) = vector_84.m256i_i64[3] & vector_80.m256i_i64[3];
                    *(uint128 *)vector_81.m256i_i8 = wide_59;
                    *(uint128 *)&vector_81.m256i_u64[2] = wide_60;
                    vector_89 = v256_fmadd213ps(v256_cvtdq2ps((Vec256)vector_82), vector_87, vector_86);
                    vector_90 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_79, (Vec256)block_244f40)), vector_87, vector_86);
                    vector_91 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_79, (Vec256)block_244de0)), vector_87, vector_86);
                    vector_92 = v256_fmadd213ps(v256_cvtdq2ps(vector_81), vector_88, vector_86);
                    vector_93 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_80, (Vec256)block_244f40)), vector_88, vector_86);
                    vector_94 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_80, (Vec256)block_244de0)), vector_88, vector_86);
                    vector_95 = v256_cvttps2dq(vector_90);
                    vector_96 = v256_cvttps2dq(vector_91);
                    vector_91.m256_f32[0] = -1.7014118e38;
                    vector_91.m256_f32[1] = -1.7014118e38;
                    vector_91.m256_f32[2] = -1.7014118e38;
                    vector_91.m256_f32[3] = -1.7014118e38;
                    vector_91.m256_f32[4] = -1.7014118e38;
                    vector_91.m256_f32[5] = -1.7014118e38;
                    vector_91.m256_f32[6] = -1.7014118e38;
                    vector_91.m256_f32[7] = -1.7014118e38;
                    vector_97 = v256_pminsd(v256_cvttps2dq(vector_92), vector_84);
                    vector_98 = v256_pminsd(v256_cvttps2dq(vector_89), vector_84);
                    vector_99 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_93), vector_84), 8);
                    *(uint64 *)&wide_63 = *(uint64 *)vector_91.m256_f32 & vector_80.m256i_i64[0];
                    *((uint64 *)&wide_63 + 1) = *(uint64 *)&vector_91.m256_f32[2] & vector_80.m256i_i64[1];
                    *(uint64 *)&wide_64 = *(uint64 *)&vector_91.m256_f32[4] & vector_80.m256i_i64[2];
                    *((uint64 *)&wide_64 + 1) = *(uint64 *)&vector_91.m256_f32[6] & vector_80.m256i_i64[3];
                    wide_61 = wide_63;
                    wide_62 = wide_64;
                    *(uint64 *)&wide_67 = *(uint64 *)vector_91.m256_f32 & vector_79.m256i_i64[0];
                    *((uint64 *)&wide_67 + 1) = *(uint64 *)&vector_91.m256_f32[2] & vector_79.m256i_i64[1];
                    *(uint64 *)&wide_68 = *(uint64 *)&vector_91.m256_f32[4] & vector_79.m256i_i64[2];
                    *((uint64 *)&wide_68 + 1) = *(uint64 *)&vector_91.m256_f32[6] & vector_79.m256i_i64[3];
                    wide_65 = wide_67;
                    wide_66 = wide_68;
                    *(uint64 *)&wide_71 = vector_97.m256i_i64[0] | wide_63;
                    *((uint64 *)&wide_71 + 1) = vector_97.m256i_i64[1] | *((uint64 *)&wide_61 + 1);
                    *(uint64 *)&wide_72 = vector_97.m256i_i64[2] | wide_64;
                    *((uint64 *)&wide_72 + 1) = vector_97.m256i_i64[3] | *((uint64 *)&wide_62 + 1);
                    wide_69 = wide_71;
                    wide_70 = wide_72;
                    *(uint64 *)&wide_75 = vector_98.m256i_i64[0] | wide_67;
                    *((uint64 *)&wide_75 + 1) = vector_98.m256i_i64[1] | *((uint64 *)&wide_65 + 1);
                    *(uint64 *)&wide_76 = vector_98.m256i_i64[2] | wide_68;
                    *((uint64 *)&wide_76 + 1) = vector_98.m256i_i64[3] | *((uint64 *)&wide_66 + 1);
                    wide_73 = wide_75;
                    wide_74 = wide_76;
                    *(uint64 *)&wide_79 = vector_97.m256i_i64[0] | wide_63 | vector_99.m256i_i64[0];
                    *((uint64 *)&wide_79 + 1) = *((uint64 *)&wide_69 + 1) | vector_99.m256i_i64[1];
                    *(uint64 *)&wide_80 = vector_97.m256i_i64[2] | wide_64 | vector_99.m256i_i64[2];
                    *((uint64 *)&wide_80 + 1) = *((uint64 *)&wide_70 + 1) | vector_99.m256i_i64[3];
                    wide_77 = wide_79;
                    wide_78 = wide_80;
                    vector_100 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_94), vector_84), 16);
                    *(uint64 *)&wide_83 = wide_79 | vector_100.m256i_i64[0];
                    *((uint64 *)&wide_83 + 1) = *((uint64 *)&wide_77 + 1) | vector_100.m256i_i64[1];
                    *(uint64 *)&wide_84 = wide_80 | vector_100.m256i_i64[2];
                    *((uint64 *)&wide_84 + 1) = *((uint64 *)&wide_78 + 1) | vector_100.m256i_i64[3];
                    wide_81 = wide_83;
                    wide_82 = wide_84;
                    vector_101 = v256_pslld(v256_pminsd(vector_95, vector_84), 8);
                    *(uint64 *)&wide_87 = vector_98.m256i_i64[0] | wide_67 | vector_101.m256i_i64[0];
                    *((uint64 *)&wide_87 + 1) = *((uint64 *)&wide_73 + 1) | vector_101.m256i_i64[1];
                    *(uint64 *)&wide_88 = vector_98.m256i_i64[2] | wide_68 | vector_101.m256i_i64[2];
                    *((uint64 *)&wide_88 + 1) = *((uint64 *)&wide_74 + 1) | vector_101.m256i_i64[3];
                    wide_85 = wide_87;
                    wide_86 = wide_88;
                    vector_102 = v256_pslld(v256_pminsd(vector_96, vector_84), 16);
                    *(uint64 *)&wide_91 = wide_87 | vector_102.m256i_i64[0];
                    *((uint64 *)&wide_91 + 1) = *((uint64 *)&wide_85 + 1) | vector_102.m256i_i64[1];
                    *(uint64 *)&wide_92 = wide_88 | vector_102.m256i_i64[2];
                    *((uint64 *)&wide_92 + 1) = *((uint64 *)&wide_86 + 1) | vector_102.m256i_i64[3];
                    wide_89 = wide_91;
                    wide_90 = wide_92;
                    *(uint128 *)vector_102.m256i_i8 = 0u;
                    vector_102.m256i_i64[2] = 0;
                    vector_102.m256i_i64[3] = 0;
                    vector_103 = v256_pcmpgtd(vector_85, vector_102);
                    vector_104 = v256_pcmpgtd(vector_83, vector_102);
                    *(uint64 *)&wide_93 = vector_103.m256i_i64[0] & wide_83;
                    *((uint64 *)&wide_93 + 1) = vector_103.m256i_i64[1] & *((uint64 *)&wide_81 + 1);
                    *(uint64 *)&wide_94 = vector_103.m256i_i64[2] & wide_84;
                    *((uint64 *)&wide_94 + 1) = vector_103.m256i_i64[3] & *((uint64 *)&wide_82 + 1);
                    *(uint128 *)vector_80.m256i_i8 = wide_93;
                    *(uint128 *)&vector_80.m256i_u64[2] = wide_94;
                    *(uint64 *)&wide_95 = vector_104.m256i_i64[0] & wide_91;
                    *((uint64 *)&wide_95 + 1) = vector_104.m256i_i64[1] & *((uint64 *)&wide_89 + 1);
                    *(uint64 *)&wide_96 = vector_104.m256i_i64[2] & wide_92;
                    *((uint64 *)&wide_96 + 1) = vector_104.m256i_i64[3] & *((uint64 *)&wide_90 + 1);
                    *(uint128 *)vector_79.m256i_i8 = wide_95;
                    *(uint128 *)&vector_79.m256i_u64[2] = wide_96;
                }
                *(Vec256 *)(value_15 + 4 * value_6) = vector_80;
                *(Vec256 *)(value_15 + 4 * value_6 + 32) = vector_79;
                value_6 += 16;
            }
        }
        scale_3 = scale_4 + 1;
    }
    return result;
}

// Sets the coverage buffer's size and zeroes it.
int64 clear_coverage_buffer(int arg_1, int arg_2) {
    coverage_buffer_height = arg_2;
    coverage_buffer_stride = (arg_1 & 0xFFFFFFF8) + 8;
    return (int64)memset((Vec256 *)long_3104a8, 0, 4LL * arg_2 * coverage_buffer_stride);
}

// Splits a quadratic curve into lines for rasterising.
int64 rasterize_quadratic_curve(uint64 *pointer_1, float *pointer_2, float *pointer_3) {
    uint64 value_1, value_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    int value_2, value_3, i;
    int64 result;
    Vec128 vector_1, vector_2, vector_3;

    value_1 = *pointer_1;
    amount_1 = (float)((float)(*pointer_2 * -2.0) + AS_FLOAT(*pointer_1)) + *pointer_3;
    amount_2 = (float)((float)(-2.0 * pointer_2[1]) + AS_FLOAT(HIGH32(*pointer_1))) + pointer_3[1];
    value_2 = (int)sqrtf(sqrtf((float)((float)(amount_1 * amount_1) + (float)(amount_2 * amount_2)) * 8.0)) + 1;
    value_3 = -(value_2 & ~(value_2 >> 31));
    amount_5 = (float)value_2;
    for (i = 1;; ++i) {
        result = (uint32)(value_3 + i);
        if ((uint32)result == 1)
            break;
        amount_3 = (float)i / amount_5;
        amount_4 = 1.0 - amount_3;
        vector_1.m128_f32[0] = amount_4 * amount_4;
        vector_2.m128_f32[0] = amount_3 * (float)(amount_4 + amount_4);
        vector_1.m128_i32[1] = vector_1.m128_i32[0];
        vector_1.m128_i32[2] = vector_1.m128_i32[0];
        vector_1.m128_i32[3] = vector_1.m128_i32[0];
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        vector_3 = v_fmadd213ps(vector_1, (Vec128)*pointer_1, v_mulps(vector_2, (Vec128) * (uint64 *)pointer_2));
        vector_2.m128_f32[0] = amount_3 * amount_3;
        vector_2.m128_f32[1] = amount_3 * amount_3;
        vector_2.m128_f32[2] = amount_3 * amount_3;
        vector_2.m128_f32[3] = amount_3 * amount_3;
        value_4 = v_fmadd213ps(vector_2, (Vec128) * (uint64 *)pointer_3, vector_3).m128_u64[0];
        rasterize_line_coverage(*(float *)&value_1, *((float *)&value_1 + 1), *(float *)&value_4, *((float *)&value_4 + 1));
        value_1 = value_4;
    }
    return result;
}

// Adds one edge's coverage to the rasteriser buffer.
void rasterize_line_coverage(float amount_1, float amount_2, float amount_3, float amount_4) {
    float amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16,
        amount_17, amount_18;
    float amount_19, amount_20, amount_21;
    int64 current_coverage_buffer_stride, value_1, current_coverage_buffer_height, value_2, value_3, value_4, value_5, value_6, value_9,
        value_10;
    int value_7, value_8;

    if (amount_2 <= amount_4) {
        amount_5 = 1.0;
        amount_6 = amount_4;
        amount_7 = amount_3;
    } else {
        amount_5 = -1.0;
        amount_6 = amount_2;
        amount_7 = amount_1;
        amount_2 = amount_4;
        amount_1 = amount_3;
    }
    if ((float)(amount_6 - amount_2) >= 0.000001) {
        current_coverage_buffer_stride = coverage_buffer_stride;
        value_1 = long_3104a8;
        current_coverage_buffer_height = coverage_buffer_height;
        amount_8 = (float)(amount_7 - amount_1) / (float)(amount_6 - amount_2);
        value_2 = (int)amount_2;
        value_3 = 4LL * coverage_buffer_stride;
        value_4 = long_3104a8 + 4 * coverage_buffer_stride * value_2;
        while (1) {
            amount_9 = (float)value_2;
            if (amount_6 <= (float)value_2 || value_2 >= current_coverage_buffer_height)
                break;
            value_5 = value_2++;
            value_6 = value_1 + 4 * current_coverage_buffer_stride * value_5;
            amount_10 = minf(amount_6, (float)value_2) - maxf(amount_2, amount_9);
            amount_11 = amount_5 * amount_10;
            amount_12 = (float)(amount_8 * amount_10) + amount_1;
            amount_13 = minf(amount_1, amount_12);
            amount_14 = maxf(amount_12, amount_1);
            value_7 = (int)amount_13;
            value_8 = (int)amount_14;
            value_9 = (int)amount_13;
            if (LOW_INT32(amount_13) == LOW_INT32(amount_14)) {
                amount_15 = (float)((float)(amount_1 + amount_12) * 0.5) - (float)value_7;
                amount_16 = amount_15 * amount_11;
                *(float *)(value_6 + 4LL * value_7) =
                    (float)(amount_11 - (float)(amount_15 * amount_11)) + *(float *)(value_6 + 4LL * value_7);
            } else {
                amount_17 = amount_11 / (float)(amount_14 - amount_13);
                amount_18 = (float)(value_7 + 1);
                value_10 = value_7 + 1;
                amount_19 = (float)(amount_18 - amount_13) * (float)((float)(amount_17 * 0.5) * (float)(amount_18 - amount_13));
                *(float *)(value_6 + 4 * value_9) = amount_19 + *(float *)(value_6 + 4 * value_9);
                value_9 = value_8;
                while (value_10 < value_8) {
                    amount_20 = (float)((float)((float)(int)value_10 + 0.5) - amount_13) * amount_17;
                    *(float *)(value_4 + 4 * value_10) = (float)(amount_20 - amount_19) + *(float *)(value_4 + 4 * value_10);
                    ++value_10;
                    amount_19 = amount_20;
                }
                amount_21 = amount_11 - (float)((float)(amount_14 - (float)value_8) *
                                                (float)((float)(amount_17 * 0.5) * (float)(amount_14 - (float)value_8)));
                *(float *)(value_6 + 4LL * value_8) = (float)(amount_21 - amount_19) + *(float *)(value_6 + 4LL * value_8);
                amount_16 = amount_11 - amount_21;
            }
            value_4 += value_3;
            *(float *)(value_6 + 4 * value_9 + 4) = amount_16 + *(float *)(value_6 + 4 * value_9 + 4);
            amount_1 = amount_12;
        }
    }
}

// Sums the coverage buffer and converts it to 8 bit alpha.
int64 accumulate_coverage_to_bytes(int64 arg_1, int arg_2) {
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int64 result, value_1, value_2, value_3, value_4, value_5, i;
    int128 wide_1, wide_2;
    Vec256 vector_10;

    vector_1.m256_f32[0] = 1.0;
    vector_1.m256_f32[1] = 1.0;
    vector_1.m256_f32[2] = 1.0;
    vector_1.m256_f32[3] = 1.0;
    vector_1.m256_f32[4] = 1.0;
    vector_1.m256_f32[5] = 1.0;
    vector_1.m256_f32[6] = 1.0;
    vector_1.m256_f32[7] = 1.0;
    vector_2.m256_f32[0] = 0.5;
    vector_2.m256_f32[1] = 0.5;
    vector_2.m256_f32[2] = 0.5;
    vector_2.m256_f32[3] = 0.5;
    vector_2.m256_f32[4] = 0.5;
    vector_2.m256_f32[5] = 0.5;
    vector_2.m256_f32[6] = 0.5;
    vector_2.m256_f32[7] = 0.5;
    vector_3.m256_f32[0] = 255.0;
    vector_3.m256_f32[1] = 255.0;
    vector_3.m256_f32[2] = 255.0;
    vector_3.m256_f32[3] = 255.0;
    vector_3.m256_f32[4] = 255.0;
    vector_3.m256_f32[5] = 255.0;
    vector_3.m256_f32[6] = 255.0;
    vector_3.m256_f32[7] = 255.0;
    result = coverage_buffer_stride;
    value_1 = long_3104a8;
    value_2 = arg_2;
    value_3 = 0;
    *(uint128 *)vector_4.m256_f32 = 0u;
    *(uint64 *)&vector_4.m256_f32[4] = 0;
    *(uint64 *)&vector_4.m256_f32[6] = 0;
    value_4 = coverage_buffer_height & (uint32) ~(coverage_buffer_height >> 31);
    value_5 = 4LL * coverage_buffer_stride;
    while (value_3 != value_4) {
        *(uint128 *)vector_5.m256_f32 = 0u;
        *(uint64 *)&vector_5.m256_f32[4] = 0;
        *(uint64 *)&vector_5.m256_f32[6] = 0;
        for (i = 0; i < result; i += 8) {
            vector_6 =
                v256_addps(*(Vec256 *)(value_1 + 4 * i),
                           v256_blendps((Vec256)v256_permps((Vec256)pictures_block_244f00, *(Vec256 *)(value_1 + 4 * i)), vector_4, 1));
            vector_7 = v256_addps(vector_6, v256_blendps((Vec256)v256_permpd((Vec256)vector_6, 144), vector_4, 3));
            vector_8 = v256_addps(v256_addps(vector_7, (Vec256)v256_perm2f128((Vec256)vector_7, (Vec256)vector_7, 10)), vector_5);
            if (i < value_2) {
                *(uint64 *)&wide_1 = *(uint64 *)vector_8.m256_f32 & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_1 + 1) = *(uint64 *)&vector_8.m256_f32[2] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint64 *)&wide_2 = *(uint64 *)&vector_8.m256_f32[4] & 0x7FFFFFFF7FFFFFFFLL;
                *((uint64 *)&wide_2 + 1) = *(uint64 *)&vector_8.m256_f32[6] & 0x7FFFFFFF7FFFFFFFLL;
                *(uint128 *)vector_9.m256_f32 = wide_1;
                *(uint128 *)&vector_9.m256_f32[4] = wide_2;
                vector_10 = v256_cvttps2dq(v256_fmadd213ps(v256_minps(vector_9, vector_1), vector_3, vector_2));
                AT(uint64, arg_1, i) = v_punpckldq(v_pshufb(*(Vec128 *)vector_10.m256i_i8, (Vec128)0xC080400u),
                                                   v_pshufb(*(Vec128 *)&vector_10.m256i_u64[2], (Vec128)0xC080400u))
                                           .m128i_u64[0];
            }
            vector_5 = (Vec256)v256_permpd((Vec256)v256_shufps(vector_8, vector_8, 255), 170);
        }
        ++value_3;
        arg_1 += value_2;
        value_1 += value_5;
    }
    return result;
}

// Sets bits for the tiles touched by a drawn rectangle.
int64 mark_dirty_tiles(int64 arg_1, uint32 round, int round_2, int64 scale, int arg_2) {
    int64 result;
    int value_1;

    result = AT(uint64, arg_1, 40);
    if (result != 0 && round_2 > (int)round) {
        scale = (int)scale;
        value_1 = (2 << ((uint32)(round_2 - 1) >> 6)) + (-1 << (round >> 6));
        while (scale < arg_2)
            *(uint32 *)(result + 4 * scale++) |= value_1;
    }
    return result;
}

// Zeroes only the marked tiles of a bitmap, or whole rows.
int64 clear_dirty_tiles(int64 arg_1, int scale, int arg_2) {
    int64 result, scale_2, value_1, value_2, value_4;
    int128 wide_1, wide_2;
    int value_3;
    Vec256 *pointer_1;

    scale_2 = scale;
    value_1 = arg_2;
    wide_1 = 0u;
    wide_2 = 0u;
    while (scale_2 < value_1) {
        value_2 = AT(uint64, arg_1, 40);
        pointer_1 = (Vec256 *)(*(uint64 *)arg_1 + (uint32)(scale_2 * AT(uint32, arg_1, 8)));
        if (value_2) {
            result = (uint32)_bzhi_u32(*(uint32 *)(value_2 + 4 * scale_2), AT(uint32, arg_1, 12) / 64);
            while (1) {
                *(uint32 *)(value_2 + 4 * scale_2) = 0;
                if (!(uint32)result)
                    break;
                value_3 = _tzcnt_u32(result);
                result = (uint32)result & ((uint32)result - 1);
                value_4 = (uint32)(value_3 << 8);
                *(uint128 *)&pointer_1[7].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[7].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[6].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[6].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[5].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[5].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[4].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[4].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[3].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[3].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[2].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[2].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1[1].m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1[1].m256i_u64[2] + value_4) = wide_2;
                *(uint128 *)&pointer_1->m256i_i8[value_4] = wide_1;
                *(uint128 *)((char *)&pointer_1->m256i_u64[2] + value_4) = wide_2;
                value_2 = AT(uint64, arg_1, 40);
            }
        } else {
            result = (int64)memset(pointer_1, 0, 4LL * AT(int, arg_1, 12));
            wide_1 = 0u;
            wide_2 = 0u;
        }
        ++scale_2;
    }
    return result;
}

// Fills a single polygon in the drawing bitmap.
int64 fill_bitmap_polygon(int64 arg_1, int64 arg_2, int arg_3, uint32 shifted_accent_color, double amount_1) {
    int value_1;

    value_1 = arg_3;
    return fill_bitmap_contours(arg_1, arg_2, &value_1, 1u, shifted_accent_color, amount_1);
}

// Rasterises one or more polygons with antialiasing into the bitmap.
int64 fill_bitmap_contours(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int shifted_accent_color, double amount_1) {
    int128 wide_1, wide_2, wide_3;
    int64 value_1, value_2, value_4, result, value_5, value_12, value_14, value_17, value_18, value_19, value_24;
    int value_3, value_8, value_9, value_10, value_11, value_13, value_15, value_16, value_21, round_2, value_23;
    char value_6;
    double amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint32 value_7, scale, round, value_22;
    Vec128 vector_1, vector_2;
    float amount_10, amount_11, amount_12, amount_13;
    int value_20;
    double *pointer_1;

    wide_1 = AT(uint64, arg_1, 24);
    value_1 = arg_4;
    value_2 = arg_2;
    value_3 = 0;
    value_4 = 0;
    wide_2 = pictures_block_241680;
    wide_3 = pictures_block_240e00;
    while (value_1 != value_4)
        value_3 += *(uint32 *)(arg_3 + 4 * value_4++);
    result = (2 * value_3) & (uint32) ~((2 * value_3) >> 31);
    value_5 = 0;
    while (result != value_5) {
        value_6 = value_5;
        amount_2 = *(double *)(arg_2 + 8 * value_5++);
        value_7 = 8 * (value_6 & 1);
        amount_3 = min_double(amount_2, *(double *)((char *)&wide_2 + value_7));
        amount_4 = max_double(amount_2, *(double *)((char *)&wide_3 + value_7));
        *(double *)((char *)&wide_2 + value_7) = amount_3;
        *(double *)((char *)&wide_3 + value_7) = amount_4;
    }
    if (*(uint64 *)arg_1) {
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = *(double *)&wide_1 * *(double *)&wide_2;
        value_8 = (int)v_roundsd(vector_1, vector_1, 9).m128d_f64[0];
        vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_1.m128d_f64[0] = *(double *)&wide_1 * *(double *)&wide_3;
        value_9 = (int)v_roundsd(vector_1, vector_1, 10).m128d_f64[0];
        if (value_9 - value_8 <= 383) {
            vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
            vector_2.m128d_f64[0] = *(double *)&wide_1 * *((double *)&wide_2 + 1);
            value_10 = (int)v_roundsd(vector_2, vector_2, 9).m128d_f64[0];
            vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
            vector_2.m128d_f64[0] = *(double *)&wide_1 * *((double *)&wide_3 + 1);
            amount_5 = v_roundsd(vector_2, vector_2, 10).m128d_f64[0];
            value_11 = (int)amount_5 - value_10;
            result = (uint32)(value_11 - 385);
            if ((uint32)result >= 0xFFFFFE80) {
                value_22 = (int)amount_5 - value_10;
                value_23 = value_9;
                value_21 = value_9 - value_8;
                value_24 = *(int64 *)&wide_1;
                clear_coverage_buffer(value_9 - value_8 + 1, value_11);
                amount_6 = *(double *)&value_24;
                value_20 = value_10;
                round_2 = value_8;
                value_19 = value_1;
                amount_7 = -(double)value_8;
                amount_8 = (double)value_10;
                value_12 = 0;
                *(uint64 *)&amount_9 = *(uint64 *)&amount_8 ^ 0x8000000000000000LL;
                while (value_12 != value_1) {
                    value_13 = *(uint32 *)(arg_3 + 4 * value_12);
                    pointer_1 = (double *)(value_2 + 8);
                    value_14 = 0;
                    value_15 = value_13 - 1;
                    while (value_14 < value_13) {
                        value_16 = 2 * value_15;
                        amount_10 = *(double *)(value_2 + 8LL * value_16) * amount_6 + amount_7;
                        amount_11 = *(double *)(value_2 + 8LL * value_16 + 8) * amount_6 + amount_9;
                        amount_12 = *(pointer_1 - 1) * amount_6 + amount_7;
                        amount_13 = *pointer_1 * amount_6 + amount_9;
                        rasterize_line_coverage(amount_10, amount_11, amount_12, amount_13);
                        amount_6 = *(double *)&value_24;
                        value_13 = *(uint32 *)(arg_3 + 4 * value_12);
                        value_15 = value_14++;
                        pointer_1 += 2;
                    }
                    value_1 = value_19;
                    ++value_12;
                    value_2 += 16LL * value_13;
                }
                value_17 = 0;
                value_24 = long_3104a8;
                value_18 = long_3104a8 + 602112;
                while (1248LL * value_22 != value_17) {
                    memset((Vec256 *)(value_18 + value_17), 0, value_21 + 97);
                    value_17 += 1248;
                }
                accumulate_coverage_to_bytes(value_24 + 602144, 1248);
                scale = value_20;
                round = value_23 + 1;
                if (value_23 + 1 >= AT(uint32, arg_1, 12))
                    round = AT(uint32, arg_1, 12);
                if (AT(uint32, arg_1, 16) > value_20)
                    scale = AT(uint32, arg_1, 16);
                return blit_glyph_coverage(arg_1, round_2, value_20 + 32, round_2 & (uint32) ~(round_2 >> 31), round, scale);
            }
        }
    }
    return result;
}

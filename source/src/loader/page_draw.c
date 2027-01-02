// ============================================================================
//  Page Draw
//  Lays out web pages as styled text and packs them for the menu.
//
//  In this file:
//    Page Layout                                  2
//    Text Styling                                 3
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Page Layout
// ============================================================================

// Lays out a plain text document as a page.
int64 layout_plain_text(int64 text, int64 arg_1) {
    int64 result;
    uint64 value_1;
    uint32 value_2;

    memset(&plain_layout_state, 0, 0x3060u);
    is_web_page_truncated = 0;
    web_page_text_length = 0;
    *(uint32 *)web_page_line_count = 0;
    LOW32(web_page_link_count) = 0;
    web_page_item_count = 0;
    web_page_title = 0;
    web_page_output[0] = 0;
    snprintf(web_page_address_text, 0x400u, "%s", web_final_url);
    plain_layout_state = (int64)web_page_output;
    page_draw_long_40aa0c4 = 0xFFFF;
    page_draw_long_40aa0bc = 0xFFFF;
    page_draw_int_40aa0f0 = 1;
    html_add_text(&plain_layout_state, text, arg_1);
    if (page_draw_int_40aa0cc) {
        result = html_apply_text_style(&plain_layout_state, &data_b05470);
        if (!page_draw_int_40aa0d8) {
            result = plain_layout_state;
            value_1 = *(uint32 *)((char *)0x30000LL + plain_layout_state);
            if (value_1 < 0x2FFA0) {
                AT(uint8, plain_layout_state, value_1) = 10;
                value_2 = *(uint32 *)((char *)0x30000LL + result) + 1;
                *(uint32 *)((char *)0x30000LL + result) = value_2;
                AT(uint8, result, value_2) = 0;
            } else {
                AT(uint32, plain_layout_state, 370032) = 1;
                page_draw_int_40aa0d8 = 1;
            }
        }
        page_draw_int_40aa0cc = 0;
        page_draw_int_40aa0d4 = 0;
    }
    page_draw_int_40aa0d0 = 0;
    return result;
}

extern Vec256 ymmword_40754B0;

// Packs the laid out page into the block sent to the menu.
int64 pack_page_document(int arg_1, int arg_2, uint32 arg_3, int64 arg_4) {
    int64 current_web_page_link_count, value_1, value_2, value_11, current_web_page_link_count_2, value_12, value_15, value_17, value_18,
        value_19, value_20, value_21, value_22, value_23;
    int64 value_24, value_25, value_26, value_29, value_30, value_31, value_34, value_38, value_41, value_44, value_48, value_50, value_58,
        current_web_page_buffer;
    int64 value_65, value_71, value_73, value_76, current_web_page_buffer_2, result, value_80, value_82, n, value_83, value_87,
        current_web_page_link_count_4, value_90;
    uint64 value_3, value_7, value_9, value_13, value_32, value_39, value_60, value_74, value_81, value_86;
    int value_4, value_5, value_6, value_8, value_10, value_14, value_27, value_28, value_33, value_35, value_36, value_40, value_47,
        value_49;
    int value_51, value_53, value_54, value_55, value_56, value_57, value_61, value_62, current_web_page_link_count_3, value_64, value_67,
        value_68, value_77, value_78;
    int value_79, value_84, value_85, value_88, value_89;
    uint32 value_16, value_43, value_63, value_69, value_72, value_75, value_91;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec256 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_27, vector_28, vector_29,
        vector_30, vector_31, vector_32;
    Vec128 vector_10, vector_11, vector_25, vector_26, vector_33, vector_34, vector_35;
    int16 value_37;
    int32 value_42;
    bool value_45, value_46, value_66, value_70;
    char value_52, value_59;
    char *text_1;
    uint8 *pointer_1;
    char *current_web_page_output;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint8 *pointer_2;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    Vec256 *current_web_page_palette;
    void *pointer_3;
    Vec256 *current_web_page_palette_2;
    char s[360];
    char *text_13;

    value_87 = arg_4;
    current_web_page_link_count = 600;
    value_84 = arg_2;
    value_85 = arg_1;
    value_91 = arg_3;
    vector_35.m128i_i32[0] = web_page_link_count;
    if ((int)web_page_link_count < 600)
        current_web_page_link_count = (uint32)web_page_link_count;
    current_web_page_link_count_4 = current_web_page_link_count;
    if (*(int *)web_page_line_count <= 0LL) {
        value_2 = 0;
    } else {
        value_1 = 4LL * *(int *)web_page_line_count;
        LOW32(value_2) = 0;
        value_3 = 0;
        value_4 = 0;
        do {
            value_5 = 0;
            value_6 = -1;
            if (LOW32(ymmword_40754B0.m256_f32[value_3 / 4]) == 1)
                value_6 = value_4;
            LOW8(value_5) = LOW32(ymmword_40754B0.m256_f32[value_3 / 4]) == 1;
            *(uint32 *)&s[value_3 + 256] = value_6;
            value_4 += value_5;
            value_2 = (uint32)(value_5 + value_2);
            value_3 += 4LL;
        } while (value_1 != value_3);
    }
    value_83 = value_2;
    value_7 = strlen(web_final_url);
    value_8 = value_7;
    memcpy(packed_page_strings, web_final_url, value_7 + 1);
    value_82 = (uint32)(value_8 + 1);
    value_9 = strlen(&web_page_title);
    value_10 = value_9;
    memcpy(&packed_page_strings[value_82], &web_page_title, value_9 + 1);
    value_11 = (uint32)(value_8 + value_10 + 2);
    if (vector_35.m128i_i32[0]) {
        current_web_page_link_count_2 = (uint32)current_web_page_link_count_4;
        value_12 = 0;
        do {
            vector_35.m128i_i64[0] = value_11;
            text_1 = &web_page_output[*(uint32 *)&web_page_output[value_12 + 360456] + 196612];
            *(uint32 *)((char *)&page_draw_data_411dc70 + value_12) = value_11;
            pointer_1 = &packed_page_strings[(uint32)value_11];
            value_13 = strlen(text_1);
            value_14 = value_13;
            memcpy(pointer_1, text_1, value_13 + 1);
            value_12 += 4;
            --current_web_page_link_count_2;
            value_11 = (uint32)(vector_35.m128i_i32[0] + value_14 + 1);
        } while (current_web_page_link_count_2);
    }
    value_15 = 0;
    if ((uint32)value_83) {
        value_16 = value_91;
        if ((uint32)value_83 >= 9) {
            if ((uint32)value_83 >= 0x21) {
                value_18 = 32;
                *(uint128 *)vector_1.m256i_i8 = 0u;
                vector_1.m256i_i64[2] = 0;
                vector_1.m256i_i64[3] = 0;
                *(uint128 *)vector_2.m256i_i8 = 0u;
                vector_2.m256i_i64[2] = 0;
                vector_2.m256i_i64[3] = 0;
                *(uint128 *)vector_3.m256i_i8 = 0u;
                vector_3.m256i_i64[2] = 0;
                vector_3.m256i_i64[3] = 0;
                *(uint128 *)vector_4.m256i_i8 = 0u;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                if ((value_83 & 0x1F) != 0)
                    value_18 = value_83 & 0x1F;
                value_19 = 0;
                value_17 = (uint32)value_83 - value_18;
                do {
                    vector_5 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 32);
                    *(uint128 *)vector_6.m256i_i8 = 0u;
                    vector_6.m256i_i64[2] = 0;
                    vector_6.m256i_i64[3] = 0;
                    vector_7 = v256_pblendw(vector_5, vector_6, 238);
                    vector_8 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19);
                    vector_9 = v256_pblendw(vector_8, vector_6, 238);
                    vector_10 = v_pshufb(*(Vec128 *)vector_8.m256i_i8, (Vec128)page_draw_block_ab65b0);
                    vector_11 = *(Vec128 *)&vector_8.m256i_u64[2];
                    vector_35 = v_packusdw(v_packusdw(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]),
                                           v_packusdw(*(Vec128 *)vector_7.m256i_i8, *(Vec128 *)&vector_7.m256i_u64[2]));
                    vector_12 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 96);
                    vector_13 = v256_pblendw(vector_12, vector_6, 238);
                    vector_14 = v256_pblendw(*(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 64), vector_6, 238);
                    vector_15 = v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_14.m256i_i8, *(Vec128 *)&vector_14.m256i_u64[2]),
                                                         v_packusdw(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2])));
                    vector_16 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 160);
                    vector_17 = v256_pblendw(vector_16, vector_6, 238);
                    vector_2 = v256_paddd(
                        v256_pslld(
                            v256_pmulld(vector_15,
                                        v256_pmovzxwd(v_pblendd(
                                            v_punpckldq(v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes + 8 * value_19 + 64),
                                                                 (Vec128)page_draw_block_ab65b0),
                                                        v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes + 8 * value_19 + 80),
                                                                 (Vec128)page_draw_block_ab65b0)),
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_12.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                        v_pshufb(*(Vec128 *)&vector_12.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                            12))),
                            2),
                        vector_2);
                    vector_18 = v256_pblendw(*(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 128), vector_6, 238);
                    vector_19 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 224);
                    vector_20 = v256_pmulld(
                        v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_18.m256i_i8, *(Vec128 *)&vector_18.m256i_u64[2]),
                                                 v_packusdw(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]))),
                        v256_pmovzxwd(v_pblendd(
                            v_punpckldq(
                                v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes + 8 * value_19 + 128), (Vec128)page_draw_block_ab65b0),
                                v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes + 8 * value_19 + 144), (Vec128)page_draw_block_ab65b0)),
                            v_punpckldq(v_pshufb(*(Vec128 *)vector_16.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                        v_pshufb(*(Vec128 *)&vector_16.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                            12)));
                    vector_21 = v256_pblendw(vector_19, vector_6, 238);
                    vector_22 = *(Vec256 *)((char *)&web_page_image_sizes + 8 * value_19 + 192);
                    vector_23 = v256_pblendw(vector_22, vector_6, 238);
                    value_19 += 32;
                    vector_4 = v256_paddd(
                        v256_pslld(
                            v256_pmulld(
                                v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_23.m256i_i8, *(Vec128 *)&vector_23.m256i_u64[2]),
                                                         v_packusdw(*(Vec128 *)vector_21.m256i_i8, *(Vec128 *)&vector_21.m256i_u64[2]))),
                                v256_pmovzxwd(
                                    v_pblendd(v_punpckldq(v_pshufb(*(Vec128 *)vector_22.m256i_i8, (Vec128)page_draw_block_ab65b0),
                                                          v_pshufb(*(Vec128 *)&vector_22.m256i_u64[2], (Vec128)page_draw_block_ab65b0)),
                                              v_punpckldq(v_pshufb(*(Vec128 *)vector_19.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                          v_pshufb(*(Vec128 *)&vector_19.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                              12))),
                            2),
                        vector_4);
                    vector_1 = v256_paddd(
                        v256_pslld(v256_pmulld(v256_pmovzxwd(vector_35),
                                               v256_pmovzxwd(v_pblendd(
                                                   v_punpckldq(vector_10, v_pshufb(vector_11, (Vec128)page_draw_block_ab65b0)),
                                                   v_punpckldq(v_pshufb(*(Vec128 *)vector_5.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                               v_pshufb(*(Vec128 *)&vector_5.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                                   12))),
                                   2),
                        vector_1);
                    vector_3 = v256_paddd(v256_pslld(vector_20, 2), vector_3);
                } while (value_17 != value_19);
                vector_24 = v256_paddd(vector_4, v256_paddd(vector_3, v256_paddd(vector_2, vector_1)));
                vector_25 = v_paddd(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2]);
                vector_26 = v_paddd(vector_25, v_pshufd(vector_25, 238));
                LOW32(value_15) = v_paddd(vector_26, v_pshufd(vector_26, 85)).m128i_u32[0];
                if ((uint32)value_18 < 9)
                    goto LABEL_29;
            } else {
                value_17 = 0;
                LOW32(value_15) = 0;
            }
            value_20 = value_17;
            value_21 = 8;
            *(uint128 *)vector_27.m256i_i8 = (uint32)value_15;
            vector_27.m256i_i64[2] = 0;
            vector_27.m256i_i64[3] = 0;
            value_22 = value_11;
            *(uint128 *)vector_28.m256i_i8 = 0u;
            vector_28.m256i_i64[2] = 0;
            vector_28.m256i_i64[3] = 0;
            if ((value_83 & 7) != 0)
                value_21 = value_83 & 7;
            value_17 = (uint32)value_83 - value_21;
            value_23 = 0;
            value_24 = value_17 - value_20;
            value_25 = 8 * value_20;
            do {
                value_26 = value_25 + 8 * value_23;
                value_23 += 8;
                vector_29 = *(Vec256 *)((char *)&web_page_image_sizes + value_26 + 32);
                vector_30 = v256_pblendw(vector_29, vector_28, 238);
                vector_31 = *(Vec256 *)((char *)&web_page_image_sizes + value_26);
                vector_32 = v256_pblendw(vector_31, vector_28, 238);
                vector_27 = v256_paddd(
                    v256_pslld(v256_pmulld(
                                   v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_32.m256i_i8, *(Vec128 *)&vector_32.m256i_u64[2]),
                                                            v_packusdw(*(Vec128 *)vector_30.m256i_i8, *(Vec128 *)&vector_30.m256i_u64[2]))),
                                   v256_pmovzxwd(
                                       v_pblendd(v_punpckldq(v_pshufb(*(Vec128 *)vector_31.m256i_i8, (Vec128)page_draw_block_ab65b0),
                                                             v_pshufb(*(Vec128 *)&vector_31.m256i_u64[2], (Vec128)page_draw_block_ab65b0)),
                                                 v_punpckldq(v_pshufb(*(Vec128 *)vector_29.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                             v_pshufb(*(Vec128 *)&vector_29.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                                 12))),
                               2),
                    vector_27);
            } while (value_24 != value_23);
            value_11 = value_22;
            vector_33 = v_paddd(*(Vec128 *)vector_27.m256i_i8, *(Vec128 *)&vector_27.m256i_u64[2]);
            vector_34 = v_paddd(vector_33, v_pshufd(vector_33, 238));
            LOW32(value_15) = v_paddd(vector_34, v_pshufd(vector_34, 85)).m128i_u32[0];
        } else {
            value_17 = 0;
        }
        do {
        LABEL_29:
            value_27 = *((uint16 *)&web_page_image_sizes + 4 * value_17);
            value_28 = *((uint16 *)&web_page_image_sizes + 4 * value_17++ + 1);
            LOW32(value_15) = value_15 + 4 * value_27 * value_28;
        } while ((uint32)value_83 != value_17);
        value_15 = (uint32)value_15;
        goto LABEL_31;
    }
    value_16 = value_91;
LABEL_31:
    current_web_page_output = web_page_output;
    value_29 = 0;
    value_91 = 0;
    value_80 = (uint32)(8 * value_83 + 4 * current_web_page_link_count_4 + 88) + value_15 + 17;
    value_81 = value_16;
    n = (uint32)(4 * current_web_page_link_count_4);
    do {
        if (value_91)
            break;
        LOW8(value_30) = *current_web_page_output;
        if (!*current_web_page_output)
            break;
        value_90 = value_29;
        value_31 = value_11;
        text_2 = strchr(current_web_page_output, 10);
        text_13 = text_2;
        if (text_2)
            value_32 = text_2 - current_web_page_output;
        else
            value_32 = strlen(current_web_page_output);
        LOW32(value_30) = (uint8)value_30;
        text_3 = &current_web_page_output[value_32];
        if ((uint8)value_30 != 123) {
            text_4 = text_3;
            LOW32(value_39) = strncmp(current_web_page_output, "### ", 4u);
            if ((uint32)value_39) {
                LOW8(value_39) = 1;
                value_11 = value_31;
                vector_35.m128i_i32[0] = value_39;
                value_40 = (uint8)value_30 - 35;
                value_29 = value_90;
                text_5 = text_4;
                switch ((char)value_30) {
                case '#':
                    if (current_web_page_output[1] == 35 && current_web_page_output[2] == 32) {
                        text_6 = current_web_page_output + 3;
                        LOW8(value_40) = 3;
                    } else {
                        if (current_web_page_output[1] != 32)
                            goto LABEL_55;
                        text_6 = current_web_page_output + 2;
                        LOW8(value_40) = 2;
                    }
                LABEL_72:
                    vector_35.m128i_i32[0] = value_40;
                    break;
                case '$':
                case '%':
                case '&':
                case '\'':
                case '(':
                case ')':
                case '*':
                case ',':
                case '.':
                case '/':
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                case ':':
                case ';':
                case '<':
                case '=':
                    goto LABEL_55;
                case '+':
                    if (current_web_page_output[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output + 2;
                    LOW8(value_40) = 6;
                    goto LABEL_72;
                case '-':
                    if (current_web_page_output[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output + 2;
                    LOW8(value_40) = 5;
                    goto LABEL_72;
                case '>':
                    if (current_web_page_output[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output + 2;
                    LOW8(value_40) = 8;
                    goto LABEL_72;
                default:
                    value_29 = value_90;
                    value_41 = 0;
                    text_5 = text_4;
                    if ((uint8)value_30 == 96) {
                        value_42 = 1;
                        if (current_web_page_output[1] == 32)
                            value_42 = 7;
                        value_41 = 2 * (uint32)(current_web_page_output[1] == 32);
                        vector_35.m128i_i32[0] = value_42;
                    }
                    goto LABEL_56;
                }
            LABEL_73:
                LOW8(value_30) = 1;
                if (text_6 > text_5) {
                LABEL_74:
                    value_91 = 0;
                    goto LABEL_75;
                }
            LABEL_77:
                value_43 = value_11;
                value_89 = 0;
                value_88 = 0;
                LOW32(value_90) = value_30;
                value_86 = 0xFFFFFFFFLL;
                while (2) {
                    if ((text_6 >= text_5) | (uint8)value_30 ^ 1 || *text_6 != 123) {
                        value_45 = 0;
                        goto LABEL_85;
                    }
                    if (text_6[1] != 123) {
                        value_46 = 0;
                        goto LABEL_89;
                    }
                    value_45 = text_6[2] != 125;
                LABEL_85:
                    value_46 = text_6 == text_5;
                    if (text_6 == text_5 || value_45) {
                    LABEL_89:
                        value_47 = value_11 - value_43;
                        if ((uint32)value_11 > value_43) {
                            value_91 = 1;
                            if ((uint32)value_29 > 0x176F ||
                                (value_48 = 16LL * (uint32)value_29, value_48 + value_80 + (uint64)(uint32)value_11 > value_81)) {
                                value_11 = value_43;
                                goto LABEL_75;
                            }
                            value_29 = (uint32)(value_29 + 1);
                            *(uint32 *)&packed_page_buffer[value_48] = value_43;
                            value_49 = value_86;
                            *(uint32 *)&packed_page_buffer[value_48 + 4] = value_47;
                            *(uint32 *)&packed_page_buffer[value_48 + 8] = value_49;
                            *(uint16 *)&packed_page_buffer[value_48 + 12] = value_88;
                            LOW8(value_49) = vector_35.m128i_i8[0];
                            vector_35.m128i_i32[0] = 0;
                            packed_page_buffer[value_48 + 14] = value_49;
                            packed_page_buffer[value_48 + 15] = value_89;
                        }
                        if (value_46) {
                            value_91 = 0;
                            goto LABEL_75;
                        }
                        pointer_2 = text_6 + 1;
                        value_30 = value_29;
                        text_8 = text_5;
                        value_50 = value_11;
                        text_7 = strchr(text_6 + 1, 125);
                        if (text_7) {
                            text_5 = text_8;
                            value_11 = value_50;
                            if (text_7 <= text_8) {
                                switch (*pointer_2) {
                                case 'b':
                                    value_51 = value_89;
                                    LOW8(value_51) = value_89 | 1;
                                    value_89 = value_51;
                                    goto LABEL_114;
                                case 'c':
                                    text_11 = text_6 + 3;
                                    text_12 = text_7;
                                    value_86 = strtoul(text_11, 0, 16);
                                    text_5 = text_8;
                                    value_11 = value_50;
                                    text_7 = text_12;
                                    goto LABEL_114;
                                case 'd':
                                case 'e':
                                case 'f':
                                case 'g':
                                case 'h':
                                case 'j':
                                case 'k':
                                    goto LABEL_114;
                                case 'i':
                                    value_54 = value_89;
                                    LOW8(value_54) = value_89 | 2;
                                    value_89 = value_54;
                                    goto LABEL_114;
                                case 'l':
                                    text_9 = text_6 + 3;
                                    text_10 = text_7;
                                    value_55 = atoi(text_9);
                                    text_5 = text_8;
                                    value_11 = value_50;
                                    text_7 = text_10;
                                    value_56 = value_55 + 1;
                                    if (value_55 >= (int)current_web_page_link_count_4)
                                        value_56 = 0;
                                    if (value_55 < 0)
                                        value_56 = 0;
                                    value_88 = value_56;
                                    goto LABEL_114;
                                default:
                                    if (*pointer_2 == 47) {
                                        value_29 = value_30;
                                        LOW8(value_30) = value_90;
                                        switch (text_6[2]) {
                                        case 'b':
                                            value_53 = value_89;
                                            LOW8(value_53) = value_89 & 0x7E;
                                            value_89 = value_53;
                                            break;
                                        case 'c':
                                            value_86 = 0xFFFFFFFFLL;
                                            break;
                                        case 'd':
                                        case 'e':
                                        case 'f':
                                        case 'g':
                                        case 'h':
                                        case 'j':
                                        case 'k':
                                            break;
                                        case 'i':
                                            value_57 = value_89;
                                            LOW8(value_57) = value_89 & 0x7D;
                                            value_89 = value_57;
                                            break;
                                        case 'l':
                                            value_88 = 0;
                                            break;
                                        default:
                                            goto LABEL_115;
                                        }
                                        value_43 = value_11;
                                    } else {
                                    LABEL_114:
                                        value_29 = value_30;
                                    LABEL_115:
                                        LOW8(value_30) = value_90;
                                        value_43 = value_11;
                                    }
                                    break;
                                }
                                goto LABEL_79;
                            }
                            value_29 = value_30;
                            LOW8(value_30) = value_90;
                            value_43 = value_11;
                        } else {
                            LOW32(value_11) = value_50;
                            value_29 = value_30;
                            LOW8(value_30) = value_90;
                            text_5 = text_8;
                            value_43 = value_11;
                        }
                    }
                    value_52 = *text_6;
                    if (((uint8)value_30 & (*text_6 == 123)) == 1 && text_6[1] == 123 && text_6[2] == 125) {
                        text_6 += 2;
                        value_52 = 123;
                    }
                    value_44 = (uint32)value_11;
                    value_11 = (uint32)(value_11 + 1);
                    packed_page_strings[value_44] = value_52;
                    text_7 = text_6;
                LABEL_79:
                    text_6 = text_7 + 1;
                    if (text_7 + 1 > text_5)
                        goto LABEL_74;
                    continue;
                }
            }
        LABEL_57:
            value_11 = value_31;
            value_29 = value_90;
            LOW8(value_39) = 4;
            text_6 = current_web_page_output + 4;
            LOW8(value_30) = 1;
            text_5 = text_4;
        LABEL_58:
            vector_35.m128i_i32[0] = value_39;
            if (text_6 > text_5)
                goto LABEL_74;
            goto LABEL_77;
        }
        if (current_web_page_output[1] != 112 || current_web_page_output[2] != 58) {
            text_4 = text_3;
            LOW32(value_39) = strncmp(current_web_page_output, "### ", 4u);
            if ((uint32)value_39) {
                value_11 = value_31;
                value_29 = value_90;
                LOW8(value_39) = 1;
                text_5 = text_4;
                vector_35.m128i_i32[0] = value_39;
            LABEL_55:
                value_41 = 0;
            LABEL_56:
                text_6 = &current_web_page_output[value_41];
                goto LABEL_73;
            }
            goto LABEL_57;
        }
        value_33 = atoi(current_web_page_output + 3);
        value_91 = 0;
        if (value_33 < 0) {
            value_11 = value_31;
            value_29 = value_90;
        } else {
            value_11 = value_31;
            if (value_33 < *(int *)web_page_line_count) {
                value_34 = (uint32)value_33;
                value_35 = *(uint32 *)&s[4 * value_33 + 256];
                if (value_35 >= 0) {
                    value_36 = *(uint32 *)&web_page_output[4 * value_34 + 368652];
                    value_91 = 0;
                    value_29 = (uint32)(value_90 + 1);
                    value_37 = value_36 + 1;
                    value_38 = 16LL * (uint32)value_90;
                    if (value_36 >= (int)current_web_page_link_count_4)
                        value_37 = 0;
                    if (value_36 < 0)
                        value_37 = 0;
                    *(uint32 *)&packed_page_buffer[value_38] = value_35;
                    *(uint64 *)&packed_page_buffer[value_38 + 4] = 0xFFFFFFFF00000000LL;
                    *(uint16 *)&packed_page_buffer[value_38 + 12] = value_37;
                    *(uint16 *)&packed_page_buffer[value_38 + 14] = 11;
                    goto LABEL_75;
                }
                if (!LOW32(ymmword_40754B0.m256_f32[value_34])) {
                    value_58 = *(uint32 *)((char *)0x59FACLL + (uint64)&web_page_output[4 * value_34]);
                    if (web_page_output[value_58 + 196612]) {
                        text_6 = s;
                        LOW32(value_30) = 0;
                        snprintf(s, 0x100u, "%s", &web_page_output[value_58 + 196612]);
                        value_39 = strlen(s);
                        value_11 = value_31;
                        value_29 = value_90;
                        text_5 = &s[value_39];
                        LOW8(value_39) = 8;
                        goto LABEL_58;
                    }
                }
            }
            value_29 = value_90;
        }
    LABEL_75:
        current_web_page_output = text_13 + 1;
    } while (text_13);
    current_web_page_buffer = web_page_buffer;
    value_59 = value_84;
    vector_35.m128i_i64[0] = value_11;
    value_60 = (uint32)(value_11 + 1);
    packed_page_strings[(uint32)value_11] = 0;
    AT(uint32, current_web_page_buffer, 8) = 0;
    *(uint64 *)current_web_page_buffer = 0x1434F4457LL;
    AT(uint32, current_web_page_buffer, 12) = value_85;
    value_61 = value_82;
    AT(uint32, current_web_page_buffer, 16) = 0;
    AT(uint32, current_web_page_buffer, 20) = value_61;
    value_62 = value_91 | value_59 & 1;
    AT(uint32, current_web_page_buffer, 64) = -1;
    AT(uint64, current_web_page_buffer, 56) = -1;
    AT(uint32, current_web_page_buffer, 68) = value_62 != 0;
    AT(uint32, current_web_page_buffer, 28) = 72;
    AT(uint32, current_web_page_buffer, 24) = value_29;
    memcpy((void *)(current_web_page_buffer + 72), packed_page_buffer, 16LL * (uint32)value_29);
    value_63 = n;
    current_web_page_link_count_3 = current_web_page_link_count_4;
    value_64 = 16 * value_29;
    value_65 = (uint32)(value_64 + 72);
    AT(uint32, current_web_page_buffer, 36) = value_65;
    AT(uint32, current_web_page_buffer, 32) = current_web_page_link_count_3;
    memcpy((void *)(current_web_page_buffer + value_65), &page_draw_data_411dc70, value_63);
    value_66 = value_87 == 0;
    value_67 = value_83;
    value_68 = value_64 + value_63 + 72;
    value_69 = 0;
    AT(uint32, current_web_page_buffer, 44) = value_68;
    if (value_66)
        value_67 = 0;
    value_70 = !value_66;
    value_71 = (uint32)(value_68 + 8 * value_67);
    AT(uint32, current_web_page_buffer, 40) = value_67;
    AT(uint32, current_web_page_buffer, 48) = value_71;
    AT(uint32, current_web_page_buffer, 52) = value_60;
    memcpy((void *)(value_71 + current_web_page_buffer), packed_page_strings, value_60);
    value_72 = *(uint32 *)web_page_line_count;
    value_73 = (vector_35.m128i_i32[0] + (uint32)value_71 + 4) & 0xFFFFFFFC;
    if (value_70 && *(uint32 *)web_page_line_count != 0) {
        value_74 = 0;
        current_web_page_palette = &web_page_palette;
        do {
            if (LOW32(current_web_page_palette->m256_f32[0]) == 1) {
                value_75 = value_69;
                vector_35.m128i_i64[0] = value_73;
                value_76 = value_69;
                pointer_3 = (void *)(current_web_page_buffer + (uint32)value_73);
                value_77 = *((uint16 *)&web_page_image_sizes + 4 * value_69);
                value_78 = *((uint16 *)&web_page_image_sizes + 4 * value_69 + 1);
                *((uint32 *)&web_page_image_sizes + 2 * value_76 + 1) = value_73;
                current_web_page_buffer_2 = current_web_page_buffer;
                current_web_page_palette_2 = current_web_page_palette;
                value_79 = value_77 * value_78;
                memcpy(pointer_3, *(void **)(value_87 + 8 * value_74), (uint32)(4 * value_79));
                value_72 = *(uint32 *)web_page_line_count;
                current_web_page_palette = current_web_page_palette_2;
                current_web_page_buffer = current_web_page_buffer_2;
                value_73 = (uint32)(vector_35.m128i_i32[0] + 4 * value_79);
                value_69 = value_75 + 1;
            }
            ++value_74;
            current_web_page_palette = (Vec256 *)((char *)current_web_page_palette + 4);
        } while (value_74 < value_72);
    }
    if (value_87)
        memcpy((void *)(current_web_page_buffer + AT(uint32, current_web_page_buffer, 44)), &web_page_image_sizes,
               8LL * AT(uint32, current_web_page_buffer, 40));
    result = value_91;
    AT(uint32, current_web_page_buffer, 8) = value_73;
    return result;
}

// ============================================================================
//  Text Styling
// ============================================================================

// Ends the current line and adds a blank line if asked.
void html_break_line(int64 *pointer_1, int arg_1) {
    int64 value_1, value_4, value_5;
    uint64 value_2;
    uint32 value_3, value_6;

    if (*((uint32 *)pointer_1 + 3081)) {
        html_apply_text_style(pointer_1, &data_b05470);
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_1 = *pointer_1;
            value_2 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_2 < 0x2FFA0) {
                AT(uint8, value_1, value_2) = 10;
                value_3 = *(uint32 *)((char *)0x30000LL + value_1) + 1;
                *(uint32 *)((char *)0x30000LL + value_1) = value_3;
                AT(uint8, value_1, value_3) = 0;
            } else {
                AT(uint32, value_1, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
        *((uint32 *)pointer_1 + 3081) = 0;
        *((uint32 *)pointer_1 + 3083) = 0;
    }
    if (arg_1) {
        if (!*((uint32 *)pointer_1 + 3083)) {
            value_4 = *pointer_1;
            value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (*(uint32 *)((char *)0x30000LL + *pointer_1)) {
                if (!*((uint32 *)pointer_1 + 3084)) {
                    if ((uint32)value_5 < 0x2FFA0) {
                        AT(uint8, value_4, value_5) = 10;
                        value_6 = *(uint32 *)((char *)0x30000LL + value_4) + 1;
                        *(uint32 *)((char *)0x30000LL + value_4) = value_6;
                        AT(uint8, value_4, value_6) = 0;
                    } else {
                        AT(uint32, value_4, 370032) = 1;
                        *((uint32 *)pointer_1 + 3084) = 1;
                    }
                }
                *((uint32 *)pointer_1 + 3083) = 1;
            }
        }
    }
    *((uint32 *)pointer_1 + 3082) = 0;
}

// Writes style tags into the text when the style changes.
int64 html_apply_text_style(int64 *pointer_1, int16 *pointer_2) {
    int64 result, value_4, value_6, value_7, value_9, value_11, value_12, value_13, value_15, value_18, value_19, value_21, value_24,
        value_25;
    int64 value_26, value_28, value_30, value_31, value_33;
    int16 value_1;
    char value_2, value_3;
    uint64 value_5, value_8, value_10, value_14, value_17, value_23, value_27, value_29;
    int value_16, value_20, value_22, value_32;
    char buffer_1[72];

    result = *((uint16 *)pointer_1 + 6158);
    value_1 = *pointer_2;
    value_2 = 1;
    if ((uint16)result != *pointer_2 || *((uint32 *)pointer_1 + 3080) != *((uint32 *)pointer_2 + 1)) {
        value_3 = 1;
        if (!*((uint8 *)pointer_1 + 12319))
            goto LABEL_13;
        goto LABEL_9;
    }
    if ((*((uint8 *)pointer_1 + 12318) == 0) != (*((uint8 *)pointer_2 + 2) != 0)) {
        if ((*((uint8 *)pointer_1 + 12319) == 0) != (*((uint8 *)pointer_2 + 3) != 0))
            return result;
        value_2 = 0;
    }
    value_3 = 0;
    if (*((uint8 *)pointer_1 + 12319)) {
    LABEL_9:
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_4 = *pointer_1;
            value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_5 < 0x2FF9D) {
                AT(uint32, value_4, value_5) = 2104045435;
                value_6 = (uint32)(*(uint32 *)((char *)0x30000LL + value_4) + 4);
                *(uint32 *)((char *)0x30000LL + value_4) = value_6;
                AT(uint8, value_4, value_6) = 0;
            } else {
                AT(uint32, value_4, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
    }
LABEL_13:
    if (!value_2)
        goto LABEL_46;
    if (*((uint8 *)pointer_1 + 12318) && !*((uint32 *)pointer_1 + 3084)) {
        value_9 = *pointer_1;
        value_10 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (value_10 < 0x2FF9D) {
            AT(uint32, value_9, value_10) = 2103586683;
            value_11 = (uint32)(*(uint32 *)((char *)0x30000LL + value_9) + 4);
            *(uint32 *)((char *)0x30000LL + value_9) = value_11;
            AT(uint8, value_9, value_11) = 0;
            if (!value_3)
                goto LABEL_42;
        } else {
            AT(uint32, value_9, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
            if (!value_3)
                goto LABEL_42;
        }
    } else if (!value_3) {
        goto LABEL_42;
    }
    if (*((uint32 *)pointer_1 + 3080) && !*((uint32 *)pointer_1 + 3084)) {
        value_7 = *pointer_1;
        value_8 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (value_8 < 0x2FF9D) {
            AT(uint32, value_7, value_8) = 2103652219;
            value_12 = (uint32)(*(uint32 *)((char *)0x30000LL + value_7) + 4);
            *(uint32 *)((char *)0x30000LL + value_7) = value_12;
            AT(uint8, value_7, value_12) = 0;
        } else {
            AT(uint32, value_7, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
        }
    }
    if ((uint16)result != value_1) {
        if (*((int16 *)pointer_1 + 6158) >= 0 && !*((uint32 *)pointer_1 + 3084)) {
            value_13 = *pointer_1;
            value_14 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_14 < 0x2FF9D) {
                AT(uint32, value_13, value_14) = 2104242043;
                value_15 = (uint32)(*(uint32 *)((char *)0x30000LL + value_13) + 4);
                *(uint32 *)((char *)0x30000LL + value_13) = value_15;
                AT(uint8, value_13, value_15) = 0;
            } else {
                AT(uint32, value_13, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
        value_16 = *pointer_2;
        if (value_16 >= 0) {
            snprintf(buffer_1, 0x20u, "{l:%d}", value_16);
            value_17 = strlen(buffer_1);
            if (!*((uint32 *)pointer_1 + 3084)) {
                value_18 = *pointer_1;
                value_19 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                if (value_17 + value_19 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                    value_20 = value_17;
                    memcpy((void *)(value_18 + value_19), buffer_1, value_17);
                    value_21 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + value_20);
                    *(uint32 *)((char *)0x30000LL + value_18) = value_21;
                    AT(uint8, value_18, value_21) = 0;
                } else {
                    AT(uint32, value_18, 370032) = 1;
                    *((uint32 *)pointer_1 + 3084) = 1;
                }
            }
        }
    }
    value_22 = *((uint32 *)pointer_2 + 1);
    if (!value_22 ||
        (snprintf(buffer_1, 0x20u, "{c:%06X}", value_22 & 0xFFFFFF), value_23 = strlen(buffer_1), *((uint32 *)pointer_1 + 3084))) {
    LABEL_42:
        if (!*((uint8 *)pointer_2 + 2))
            goto LABEL_46;
        goto LABEL_43;
    }
    value_24 = *pointer_1;
    value_25 = *(uint32 *)((char *)0x30000LL + *pointer_1);
    if (value_23 + value_25 - 196513 <= 0xFFFFFFFFFFFCFFFELL) {
        AT(uint32, value_24, 370032) = 1;
        *((uint32 *)pointer_1 + 3084) = 1;
        goto LABEL_42;
    }
    value_32 = value_23;
    memcpy((void *)(value_24 + value_25), buffer_1, value_23);
    value_33 = (uint32)(*(uint32 *)((char *)0x30000LL + value_24) + value_32);
    *(uint32 *)((char *)0x30000LL + value_24) = value_33;
    AT(uint8, value_24, value_33) = 0;
    if (!*((uint8 *)pointer_2 + 2)) {
    LABEL_46:
        if (*((uint8 *)pointer_2 + 3))
            goto LABEL_47;
        goto LABEL_51;
    }
LABEL_43:
    if (*((uint32 *)pointer_1 + 3084))
        goto LABEL_46;
    value_26 = *pointer_1;
    value_27 = *(uint32 *)((char *)0x30000LL + *pointer_1);
    if (value_27 >= 0x2FF9E) {
        AT(uint32, value_26, 370032) = 1;
        *((uint32 *)pointer_1 + 3084) = 1;
        goto LABEL_46;
    }
    *(uint8 *)(value_26 + value_27 + 2) = 125;
    AT(uint16, value_26, value_27) = 25211;
    value_31 = (uint32)(*(uint32 *)((char *)0x30000LL + value_26) + 3);
    *(uint32 *)((char *)0x30000LL + value_26) = value_31;
    AT(uint8, value_26, value_31) = 0;
    if (*((uint8 *)pointer_2 + 3)) {
    LABEL_47:
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_28 = *pointer_1;
            value_29 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_29 < 0x2FF9E) {
                *(uint8 *)(value_28 + value_29 + 2) = 125;
                AT(uint16, value_28, value_29) = 27003;
                value_30 = (uint32)(*(uint32 *)((char *)0x30000LL + value_28) + 3);
                *(uint32 *)((char *)0x30000LL + value_28) = value_30;
                AT(uint8, value_28, value_30) = 0;
            } else {
                AT(uint32, value_28, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
    }
LABEL_51:
    result = *(uint64 *)pointer_2;
    *(int64 *)((char *)pointer_1 + 12316) = *(uint64 *)pointer_2;
    return result;
}

// Appends a string to the page text with an overflow flag.
uint64 html_append_raw(int64 *pointer_1, const char *text_1) {
    uint64 result;
    int64 value_1, value_2, value_4;
    int value_3;

    result = strlen(text_1);
    if (!*((uint32 *)pointer_1 + 3084)) {
        value_1 = *pointer_1;
        value_2 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (result + value_2 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
            value_3 = result;
            result = (uint64)memcpy((void *)(value_1 + value_2), text_1, result);
            value_4 = (uint32)(*(uint32 *)((char *)0x30000LL + value_1) + value_3);
            *(uint32 *)((char *)0x30000LL + value_1) = value_4;
            AT(uint8, value_1, value_4) = 0;
        } else {
            AT(uint32, value_1, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
        }
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Lays out a plain text document as a page.
int64 layout_plain_text_b40f0(int64 text, int64 arg_1) {
    int64 result;
    uint64 value_1;
    uint32 value_2;

    memset(&plain_layout_state_v1003, 0, 0x3060u);
    is_web_page_truncated_v1003 = 0;
    web_page_text_length_v1003 = 0;
    *(uint32 *)web_page_line_count_v1003 = 0;
    LOW32(web_page_link_count_v1003) = 0;
    web_page_item_count_v1003 = 0;
    web_page_title_v1003 = 0;
    web_page_output_v1003[0] = 0;
    snprintf(web_page_address_text_v1003, 0x400u, "%s", web_final_url_v1003);
    plain_layout_state_v1003 = (int64)web_page_output_v1003;
    page_draw_long_4e805e4 = 0xFFFF;
    page_draw_long_4e805dc = 0xFFFF;
    page_draw_int_4e80610 = 1;
    html_add_text_b8b30(&plain_layout_state_v1003, text, arg_1);
    if (page_draw_int_4e805ec) {
        result = html_apply_text_style_b92b0(&plain_layout_state_v1003, &data_b4b110);
        if (!page_draw_int_4e805f8) {
            result = plain_layout_state_v1003;
            value_1 = *(uint32 *)((char *)0x30000LL + plain_layout_state_v1003);
            if (value_1 < 0x2FFA0) {
                AT(uint8, plain_layout_state_v1003, value_1) = 10;
                value_2 = *(uint32 *)((char *)0x30000LL + result) + 1;
                *(uint32 *)((char *)0x30000LL + result) = value_2;
                AT(uint8, result, value_2) = 0;
            } else {
                AT(uint32, plain_layout_state_v1003, 370032) = 1;
                page_draw_int_4e805f8 = 1;
            }
        }
        page_draw_int_4e805ec = 0;
        page_draw_int_4e805f4 = 0;
    }
    page_draw_int_4e805f0 = 0;
    return result;
}

extern Vec256 ymmword_4E4B9D0;

// Packs the laid out page into the block sent to the menu.
int64 pack_page_document_b5f50(int arg_1, int arg_2, uint32 arg_3, int64 arg_4) {
    int64 current_web_page_link_count_v1003, value_1, value_2, value_11, current_web_page_link_count_v1003_2, value_12, value_15, value_17,
        value_18, value_19, value_20, value_21, value_22, value_23;
    int64 value_24, value_25, value_26, value_29, value_30, value_31, value_34, value_38, value_41, value_44, value_48, value_50, value_58,
        current_web_page_buffer_v1003;
    int64 value_65, value_71, value_73, value_76, current_web_page_buffer_v1003_2, result, value_80, value_82, n, value_83, value_87,
        current_web_page_link_count_v1003_4, value_90;
    uint64 value_3, value_7, value_9, value_13, value_32, value_39, value_60, value_74, value_81, value_86;
    int value_4, value_5, value_6, value_8, value_10, value_14, value_27, value_28, value_33, value_35, value_36, value_40, value_47,
        value_49;
    int value_51, value_53, value_54, value_55, value_56, value_57, value_61, value_62, current_web_page_link_count_v1003_3, value_64,
        value_67, value_68, value_77, value_78;
    int value_79, value_84, value_85, value_88, value_89;
    uint32 value_16, value_43, value_63, value_69, value_72, value_75, value_91;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec256 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_27, vector_28, vector_29,
        vector_30, vector_31, vector_32;
    Vec128 vector_10, vector_11, vector_25, vector_26, vector_33, vector_34, vector_35;
    int16 value_37;
    int32 value_42;
    bool value_45, value_46, value_66, value_70;
    char value_52, value_59;
    char *text_1;
    uint8 *pointer_1;
    char *current_web_page_output_v1003;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint8 *pointer_2;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    Vec256 *current_web_page_palette_v1003;
    void *pointer_3;
    Vec256 *current_web_page_palette_v1003_2;
    char s[360];
    char *text_13;

    value_87 = arg_4;
    current_web_page_link_count_v1003 = 600;
    value_84 = arg_2;
    value_85 = arg_1;
    value_91 = arg_3;
    vector_35.m128i_i32[0] = web_page_link_count_v1003;
    if ((int)web_page_link_count_v1003 < 600)
        current_web_page_link_count_v1003 = (uint32)web_page_link_count_v1003;
    current_web_page_link_count_v1003_4 = current_web_page_link_count_v1003;
    if (*(int *)web_page_line_count_v1003 <= 0LL) {
        value_2 = 0;
    } else {
        value_1 = 4LL * *(int *)web_page_line_count_v1003;
        LOW32(value_2) = 0;
        value_3 = 0;
        value_4 = 0;
        do {
            value_5 = 0;
            value_6 = -1;
            if (LOW32(ymmword_4E4B9D0.m256_f32[value_3 / 4]) == 1)
                value_6 = value_4;
            LOW8(value_5) = LOW32(ymmword_4E4B9D0.m256_f32[value_3 / 4]) == 1;
            *(uint32 *)&s[value_3 + 256] = value_6;
            value_4 += value_5;
            value_2 = (uint32)(value_5 + value_2);
            value_3 += 4LL;
        } while (value_1 != value_3);
    }
    value_83 = value_2;
    value_7 = strlen(web_final_url_v1003);
    value_8 = value_7;
    memcpy(packed_page_strings_v1003, web_final_url_v1003, value_7 + 1);
    value_82 = (uint32)(value_8 + 1);
    value_9 = strlen(&web_page_title_v1003);
    value_10 = value_9;
    memcpy(&packed_page_strings_v1003[value_82], &web_page_title_v1003, value_9 + 1);
    value_11 = (uint32)(value_8 + value_10 + 2);
    if (vector_35.m128i_i32[0]) {
        current_web_page_link_count_v1003_2 = (uint32)current_web_page_link_count_v1003_4;
        value_12 = 0;
        do {
            vector_35.m128i_i64[0] = value_11;
            text_1 = &web_page_output_v1003[*(uint32 *)&web_page_output_v1003[value_12 + 360456] + 196612];
            *(uint32 *)((char *)&page_draw_data_4ef4190 + value_12) = value_11;
            pointer_1 = &packed_page_strings_v1003[(uint32)value_11];
            value_13 = strlen(text_1);
            value_14 = value_13;
            memcpy(pointer_1, text_1, value_13 + 1);
            value_12 += 4;
            --current_web_page_link_count_v1003_2;
            value_11 = (uint32)(vector_35.m128i_i32[0] + value_14 + 1);
        } while (current_web_page_link_count_v1003_2);
    }
    value_15 = 0;
    if ((uint32)value_83) {
        value_16 = value_91;
        if ((uint32)value_83 >= 9) {
            if ((uint32)value_83 >= 0x21) {
                value_18 = 32;
                *(uint128 *)vector_1.m256i_i8 = 0u;
                vector_1.m256i_i64[2] = 0;
                vector_1.m256i_i64[3] = 0;
                *(uint128 *)vector_2.m256i_i8 = 0u;
                vector_2.m256i_i64[2] = 0;
                vector_2.m256i_i64[3] = 0;
                *(uint128 *)vector_3.m256i_i8 = 0u;
                vector_3.m256i_i64[2] = 0;
                vector_3.m256i_i64[3] = 0;
                *(uint128 *)vector_4.m256i_i8 = 0u;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                if ((value_83 & 0x1F) != 0)
                    value_18 = value_83 & 0x1F;
                value_19 = 0;
                value_17 = (uint32)value_83 - value_18;
                do {
                    vector_5 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 32);
                    *(uint128 *)vector_6.m256i_i8 = 0u;
                    vector_6.m256i_i64[2] = 0;
                    vector_6.m256i_i64[3] = 0;
                    vector_7 = v256_pblendw(vector_5, vector_6, 238);
                    vector_8 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19);
                    vector_9 = v256_pblendw(vector_8, vector_6, 238);
                    vector_10 = v_pshufb(*(Vec128 *)vector_8.m256i_i8, (Vec128)page_draw_block_ab65b0);
                    vector_11 = *(Vec128 *)&vector_8.m256i_u64[2];
                    vector_35 = v_packusdw(v_packusdw(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]),
                                           v_packusdw(*(Vec128 *)vector_7.m256i_i8, *(Vec128 *)&vector_7.m256i_u64[2]));
                    vector_12 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 96);
                    vector_13 = v256_pblendw(vector_12, vector_6, 238);
                    vector_14 = v256_pblendw(*(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 64), vector_6, 238);
                    vector_15 = v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_14.m256i_i8, *(Vec128 *)&vector_14.m256i_u64[2]),
                                                         v_packusdw(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2])));
                    vector_16 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 160);
                    vector_17 = v256_pblendw(vector_16, vector_6, 238);
                    vector_2 = v256_paddd(
                        v256_pslld(
                            v256_pmulld(vector_15,
                                        v256_pmovzxwd(v_pblendd(
                                            v_punpckldq(v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 64),
                                                                 (Vec128)page_draw_block_ab65b0),
                                                        v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 80),
                                                                 (Vec128)page_draw_block_ab65b0)),
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_12.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                        v_pshufb(*(Vec128 *)&vector_12.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                            12))),
                            2),
                        vector_2);
                    vector_18 = v256_pblendw(*(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 128), vector_6, 238);
                    vector_19 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 224);
                    vector_20 = v256_pmulld(
                        v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_18.m256i_i8, *(Vec128 *)&vector_18.m256i_u64[2]),
                                                 v_packusdw(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]))),
                        v256_pmovzxwd(v_pblendd(v_punpckldq(v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 128),
                                                                     (Vec128)page_draw_block_ab65b0),
                                                            v_pshufb(*(Vec128 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 144),
                                                                     (Vec128)page_draw_block_ab65b0)),
                                                v_punpckldq(v_pshufb(*(Vec128 *)vector_16.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                            v_pshufb(*(Vec128 *)&vector_16.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                                12)));
                    vector_21 = v256_pblendw(vector_19, vector_6, 238);
                    vector_22 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + 8 * value_19 + 192);
                    vector_23 = v256_pblendw(vector_22, vector_6, 238);
                    value_19 += 32;
                    vector_4 = v256_paddd(
                        v256_pslld(
                            v256_pmulld(
                                v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_23.m256i_i8, *(Vec128 *)&vector_23.m256i_u64[2]),
                                                         v_packusdw(*(Vec128 *)vector_21.m256i_i8, *(Vec128 *)&vector_21.m256i_u64[2]))),
                                v256_pmovzxwd(
                                    v_pblendd(v_punpckldq(v_pshufb(*(Vec128 *)vector_22.m256i_i8, (Vec128)page_draw_block_ab65b0),
                                                          v_pshufb(*(Vec128 *)&vector_22.m256i_u64[2], (Vec128)page_draw_block_ab65b0)),
                                              v_punpckldq(v_pshufb(*(Vec128 *)vector_19.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                          v_pshufb(*(Vec128 *)&vector_19.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                              12))),
                            2),
                        vector_4);
                    vector_1 = v256_paddd(
                        v256_pslld(v256_pmulld(v256_pmovzxwd(vector_35),
                                               v256_pmovzxwd(v_pblendd(
                                                   v_punpckldq(vector_10, v_pshufb(vector_11, (Vec128)page_draw_block_ab65b0)),
                                                   v_punpckldq(v_pshufb(*(Vec128 *)vector_5.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                               v_pshufb(*(Vec128 *)&vector_5.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                                   12))),
                                   2),
                        vector_1);
                    vector_3 = v256_paddd(v256_pslld(vector_20, 2), vector_3);
                } while (value_17 != value_19);
                vector_24 = v256_paddd(vector_4, v256_paddd(vector_3, v256_paddd(vector_2, vector_1)));
                vector_25 = v_paddd(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2]);
                vector_26 = v_paddd(vector_25, v_pshufd(vector_25, 238));
                LOW32(value_15) = v_paddd(vector_26, v_pshufd(vector_26, 85)).m128i_u32[0];
                if ((uint32)value_18 < 9)
                    goto LABEL_29;
            } else {
                value_17 = 0;
                LOW32(value_15) = 0;
            }
            value_20 = value_17;
            value_21 = 8;
            *(uint128 *)vector_27.m256i_i8 = (uint32)value_15;
            vector_27.m256i_i64[2] = 0;
            vector_27.m256i_i64[3] = 0;
            value_22 = value_11;
            *(uint128 *)vector_28.m256i_i8 = 0u;
            vector_28.m256i_i64[2] = 0;
            vector_28.m256i_i64[3] = 0;
            if ((value_83 & 7) != 0)
                value_21 = value_83 & 7;
            value_17 = (uint32)value_83 - value_21;
            value_23 = 0;
            value_24 = value_17 - value_20;
            value_25 = 8 * value_20;
            do {
                value_26 = value_25 + 8 * value_23;
                value_23 += 8;
                vector_29 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + value_26 + 32);
                vector_30 = v256_pblendw(vector_29, vector_28, 238);
                vector_31 = *(Vec256 *)((char *)&web_page_image_sizes_v1003 + value_26);
                vector_32 = v256_pblendw(vector_31, vector_28, 238);
                vector_27 = v256_paddd(
                    v256_pslld(v256_pmulld(
                                   v256_pmovzxwd(v_packusdw(v_packusdw(*(Vec128 *)vector_32.m256i_i8, *(Vec128 *)&vector_32.m256i_u64[2]),
                                                            v_packusdw(*(Vec128 *)vector_30.m256i_i8, *(Vec128 *)&vector_30.m256i_u64[2]))),
                                   v256_pmovzxwd(
                                       v_pblendd(v_punpckldq(v_pshufb(*(Vec128 *)vector_31.m256i_i8, (Vec128)page_draw_block_ab65b0),
                                                             v_pshufb(*(Vec128 *)&vector_31.m256i_u64[2], (Vec128)page_draw_block_ab65b0)),
                                                 v_punpckldq(v_pshufb(*(Vec128 *)vector_29.m256i_i8, (Vec128)page_draw_block_ab8f90),
                                                             v_pshufb(*(Vec128 *)&vector_29.m256i_u64[2], (Vec128)page_draw_block_ab8f90)),
                                                 12))),
                               2),
                    vector_27);
            } while (value_24 != value_23);
            value_11 = value_22;
            vector_33 = v_paddd(*(Vec128 *)vector_27.m256i_i8, *(Vec128 *)&vector_27.m256i_u64[2]);
            vector_34 = v_paddd(vector_33, v_pshufd(vector_33, 238));
            LOW32(value_15) = v_paddd(vector_34, v_pshufd(vector_34, 85)).m128i_u32[0];
        } else {
            value_17 = 0;
        }
        do {
        LABEL_29:
            value_27 = *((uint16 *)&web_page_image_sizes_v1003 + 4 * value_17);
            value_28 = *((uint16 *)&web_page_image_sizes_v1003 + 4 * value_17++ + 1);
            LOW32(value_15) = value_15 + 4 * value_27 * value_28;
        } while ((uint32)value_83 != value_17);
        value_15 = (uint32)value_15;
        goto LABEL_31;
    }
    value_16 = value_91;
LABEL_31:
    current_web_page_output_v1003 = web_page_output_v1003;
    value_29 = 0;
    value_91 = 0;
    value_80 = (uint32)(8 * value_83 + 4 * current_web_page_link_count_v1003_4 + 88) + value_15 + 17;
    value_81 = value_16;
    n = (uint32)(4 * current_web_page_link_count_v1003_4);
    do {
        if (value_91)
            break;
        LOW8(value_30) = *current_web_page_output_v1003;
        if (!*current_web_page_output_v1003)
            break;
        value_90 = value_29;
        value_31 = value_11;
        text_2 = strchr(current_web_page_output_v1003, 10);
        text_13 = text_2;
        if (text_2)
            value_32 = text_2 - current_web_page_output_v1003;
        else
            value_32 = strlen(current_web_page_output_v1003);
        LOW32(value_30) = (uint8)value_30;
        text_3 = &current_web_page_output_v1003[value_32];
        if ((uint8)value_30 != 123) {
            text_4 = text_3;
            LOW32(value_39) = strncmp(current_web_page_output_v1003, "### ", 4u);
            if ((uint32)value_39) {
                LOW8(value_39) = 1;
                value_11 = value_31;
                vector_35.m128i_i32[0] = value_39;
                value_40 = (uint8)value_30 - 35;
                value_29 = value_90;
                text_5 = text_4;
                switch ((char)value_30) {
                case '#':
                    if (current_web_page_output_v1003[1] == 35 && current_web_page_output_v1003[2] == 32) {
                        text_6 = current_web_page_output_v1003 + 3;
                        LOW8(value_40) = 3;
                    } else {
                        if (current_web_page_output_v1003[1] != 32)
                            goto LABEL_55;
                        text_6 = current_web_page_output_v1003 + 2;
                        LOW8(value_40) = 2;
                    }
                LABEL_72:
                    vector_35.m128i_i32[0] = value_40;
                    break;
                case '$':
                case '%':
                case '&':
                case '\'':
                case '(':
                case ')':
                case '*':
                case ',':
                case '.':
                case '/':
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                case ':':
                case ';':
                case '<':
                case '=':
                    goto LABEL_55;
                case '+':
                    if (current_web_page_output_v1003[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output_v1003 + 2;
                    LOW8(value_40) = 6;
                    goto LABEL_72;
                case '-':
                    if (current_web_page_output_v1003[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output_v1003 + 2;
                    LOW8(value_40) = 5;
                    goto LABEL_72;
                case '>':
                    if (current_web_page_output_v1003[1] != 32)
                        goto LABEL_55;
                    text_6 = current_web_page_output_v1003 + 2;
                    LOW8(value_40) = 8;
                    goto LABEL_72;
                default:
                    value_29 = value_90;
                    value_41 = 0;
                    text_5 = text_4;
                    if ((uint8)value_30 == 96) {
                        value_42 = 1;
                        if (current_web_page_output_v1003[1] == 32)
                            value_42 = 7;
                        value_41 = 2 * (uint32)(current_web_page_output_v1003[1] == 32);
                        vector_35.m128i_i32[0] = value_42;
                    }
                    goto LABEL_56;
                }
            LABEL_73:
                LOW8(value_30) = 1;
                if (text_6 > text_5) {
                LABEL_74:
                    value_91 = 0;
                    goto LABEL_75;
                }
            LABEL_77:
                value_43 = value_11;
                value_89 = 0;
                value_88 = 0;
                LOW32(value_90) = value_30;
                value_86 = 0xFFFFFFFFLL;
                while (2) {
                    if ((text_6 >= text_5) | (uint8)value_30 ^ 1 || *text_6 != 123) {
                        value_45 = 0;
                        goto LABEL_85;
                    }
                    if (text_6[1] != 123) {
                        value_46 = 0;
                        goto LABEL_89;
                    }
                    value_45 = text_6[2] != 125;
                LABEL_85:
                    value_46 = text_6 == text_5;
                    if (text_6 == text_5 || value_45) {
                    LABEL_89:
                        value_47 = value_11 - value_43;
                        if ((uint32)value_11 > value_43) {
                            value_91 = 1;
                            if ((uint32)value_29 > 0x176F ||
                                (value_48 = 16LL * (uint32)value_29, value_48 + value_80 + (uint64)(uint32)value_11 > value_81)) {
                                value_11 = value_43;
                                goto LABEL_75;
                            }
                            value_29 = (uint32)(value_29 + 1);
                            *(uint32 *)&packed_page_buffer_v1003[value_48] = value_43;
                            value_49 = value_86;
                            *(uint32 *)&packed_page_buffer_v1003[value_48 + 4] = value_47;
                            *(uint32 *)&packed_page_buffer_v1003[value_48 + 8] = value_49;
                            *(uint16 *)&packed_page_buffer_v1003[value_48 + 12] = value_88;
                            LOW8(value_49) = vector_35.m128i_i8[0];
                            vector_35.m128i_i32[0] = 0;
                            packed_page_buffer_v1003[value_48 + 14] = value_49;
                            packed_page_buffer_v1003[value_48 + 15] = value_89;
                        }
                        if (value_46) {
                            value_91 = 0;
                            goto LABEL_75;
                        }
                        pointer_2 = text_6 + 1;
                        value_30 = value_29;
                        text_8 = text_5;
                        value_50 = value_11;
                        text_7 = strchr(text_6 + 1, 125);
                        if (text_7) {
                            text_5 = text_8;
                            value_11 = value_50;
                            if (text_7 <= text_8) {
                                switch (*pointer_2) {
                                case 'b':
                                    value_51 = value_89;
                                    LOW8(value_51) = value_89 | 1;
                                    value_89 = value_51;
                                    goto LABEL_114;
                                case 'c':
                                    text_11 = text_6 + 3;
                                    text_12 = text_7;
                                    value_86 = strtoul(text_11, 0, 16);
                                    text_5 = text_8;
                                    value_11 = value_50;
                                    text_7 = text_12;
                                    goto LABEL_114;
                                case 'd':
                                case 'e':
                                case 'f':
                                case 'g':
                                case 'h':
                                case 'j':
                                case 'k':
                                    goto LABEL_114;
                                case 'i':
                                    value_54 = value_89;
                                    LOW8(value_54) = value_89 | 2;
                                    value_89 = value_54;
                                    goto LABEL_114;
                                case 'l':
                                    text_9 = text_6 + 3;
                                    text_10 = text_7;
                                    value_55 = atoi(text_9);
                                    text_5 = text_8;
                                    value_11 = value_50;
                                    text_7 = text_10;
                                    value_56 = value_55 + 1;
                                    if (value_55 >= (int)current_web_page_link_count_v1003_4)
                                        value_56 = 0;
                                    if (value_55 < 0)
                                        value_56 = 0;
                                    value_88 = value_56;
                                    goto LABEL_114;
                                default:
                                    if (*pointer_2 == 47) {
                                        value_29 = value_30;
                                        LOW8(value_30) = value_90;
                                        switch (text_6[2]) {
                                        case 'b':
                                            value_53 = value_89;
                                            LOW8(value_53) = value_89 & 0x7E;
                                            value_89 = value_53;
                                            break;
                                        case 'c':
                                            value_86 = 0xFFFFFFFFLL;
                                            break;
                                        case 'd':
                                        case 'e':
                                        case 'f':
                                        case 'g':
                                        case 'h':
                                        case 'j':
                                        case 'k':
                                            break;
                                        case 'i':
                                            value_57 = value_89;
                                            LOW8(value_57) = value_89 & 0x7D;
                                            value_89 = value_57;
                                            break;
                                        case 'l':
                                            value_88 = 0;
                                            break;
                                        default:
                                            goto LABEL_115;
                                        }
                                        value_43 = value_11;
                                    } else {
                                    LABEL_114:
                                        value_29 = value_30;
                                    LABEL_115:
                                        LOW8(value_30) = value_90;
                                        value_43 = value_11;
                                    }
                                    break;
                                }
                                goto LABEL_79;
                            }
                            value_29 = value_30;
                            LOW8(value_30) = value_90;
                            value_43 = value_11;
                        } else {
                            LOW32(value_11) = value_50;
                            value_29 = value_30;
                            LOW8(value_30) = value_90;
                            text_5 = text_8;
                            value_43 = value_11;
                        }
                    }
                    value_52 = *text_6;
                    if (((uint8)value_30 & (*text_6 == 123)) == 1 && text_6[1] == 123 && text_6[2] == 125) {
                        text_6 += 2;
                        value_52 = 123;
                    }
                    value_44 = (uint32)value_11;
                    value_11 = (uint32)(value_11 + 1);
                    packed_page_strings_v1003[value_44] = value_52;
                    text_7 = text_6;
                LABEL_79:
                    text_6 = text_7 + 1;
                    if (text_7 + 1 > text_5)
                        goto LABEL_74;
                    continue;
                }
            }
        LABEL_57:
            value_11 = value_31;
            value_29 = value_90;
            LOW8(value_39) = 4;
            text_6 = current_web_page_output_v1003 + 4;
            LOW8(value_30) = 1;
            text_5 = text_4;
        LABEL_58:
            vector_35.m128i_i32[0] = value_39;
            if (text_6 > text_5)
                goto LABEL_74;
            goto LABEL_77;
        }
        if (current_web_page_output_v1003[1] != 112 || current_web_page_output_v1003[2] != 58) {
            text_4 = text_3;
            LOW32(value_39) = strncmp(current_web_page_output_v1003, "### ", 4u);
            if ((uint32)value_39) {
                value_11 = value_31;
                value_29 = value_90;
                LOW8(value_39) = 1;
                text_5 = text_4;
                vector_35.m128i_i32[0] = value_39;
            LABEL_55:
                value_41 = 0;
            LABEL_56:
                text_6 = &current_web_page_output_v1003[value_41];
                goto LABEL_73;
            }
            goto LABEL_57;
        }
        value_33 = atoi(current_web_page_output_v1003 + 3);
        value_91 = 0;
        if (value_33 < 0) {
            value_11 = value_31;
            value_29 = value_90;
        } else {
            value_11 = value_31;
            if (value_33 < *(int *)web_page_line_count_v1003) {
                value_34 = (uint32)value_33;
                value_35 = *(uint32 *)&s[4 * value_33 + 256];
                if (value_35 >= 0) {
                    value_36 = *(uint32 *)&web_page_output_v1003[4 * value_34 + 368652];
                    value_91 = 0;
                    value_29 = (uint32)(value_90 + 1);
                    value_37 = value_36 + 1;
                    value_38 = 16LL * (uint32)value_90;
                    if (value_36 >= (int)current_web_page_link_count_v1003_4)
                        value_37 = 0;
                    if (value_36 < 0)
                        value_37 = 0;
                    *(uint32 *)&packed_page_buffer_v1003[value_38] = value_35;
                    *(uint64 *)&packed_page_buffer_v1003[value_38 + 4] = 0xFFFFFFFF00000000LL;
                    *(uint16 *)&packed_page_buffer_v1003[value_38 + 12] = value_37;
                    *(uint16 *)&packed_page_buffer_v1003[value_38 + 14] = 11;
                    goto LABEL_75;
                }
                if (!LOW32(ymmword_4E4B9D0.m256_f32[value_34])) {
                    value_58 = *(uint32 *)((char *)0x59FACLL + (uint64)&web_page_output_v1003[4 * value_34]);
                    if (web_page_output_v1003[value_58 + 196612]) {
                        text_6 = s;
                        LOW32(value_30) = 0;
                        snprintf(s, 0x100u, "%s", &web_page_output_v1003[value_58 + 196612]);
                        value_39 = strlen(s);
                        value_11 = value_31;
                        value_29 = value_90;
                        text_5 = &s[value_39];
                        LOW8(value_39) = 8;
                        goto LABEL_58;
                    }
                }
            }
            value_29 = value_90;
        }
    LABEL_75:
        current_web_page_output_v1003 = text_13 + 1;
    } while (text_13);
    current_web_page_buffer_v1003 = web_page_buffer_v1003;
    value_59 = value_84;
    vector_35.m128i_i64[0] = value_11;
    value_60 = (uint32)(value_11 + 1);
    packed_page_strings_v1003[(uint32)value_11] = 0;
    AT(uint32, current_web_page_buffer_v1003, 8) = 0;
    *(uint64 *)current_web_page_buffer_v1003 = 0x1434F4457LL;
    AT(uint32, current_web_page_buffer_v1003, 12) = value_85;
    value_61 = value_82;
    AT(uint32, current_web_page_buffer_v1003, 16) = 0;
    AT(uint32, current_web_page_buffer_v1003, 20) = value_61;
    value_62 = value_91 | value_59 & 1;
    AT(uint32, current_web_page_buffer_v1003, 64) = -1;
    AT(uint64, current_web_page_buffer_v1003, 56) = -1;
    AT(uint32, current_web_page_buffer_v1003, 68) = value_62 != 0;
    AT(uint32, current_web_page_buffer_v1003, 28) = 72;
    AT(uint32, current_web_page_buffer_v1003, 24) = value_29;
    memcpy((void *)(current_web_page_buffer_v1003 + 72), packed_page_buffer_v1003, 16LL * (uint32)value_29);
    value_63 = n;
    current_web_page_link_count_v1003_3 = current_web_page_link_count_v1003_4;
    value_64 = 16 * value_29;
    value_65 = (uint32)(value_64 + 72);
    AT(uint32, current_web_page_buffer_v1003, 36) = value_65;
    AT(uint32, current_web_page_buffer_v1003, 32) = current_web_page_link_count_v1003_3;
    memcpy((void *)(current_web_page_buffer_v1003 + value_65), &page_draw_data_4ef4190, value_63);
    value_66 = value_87 == 0;
    value_67 = value_83;
    value_68 = value_64 + value_63 + 72;
    value_69 = 0;
    AT(uint32, current_web_page_buffer_v1003, 44) = value_68;
    if (value_66)
        value_67 = 0;
    value_70 = !value_66;
    value_71 = (uint32)(value_68 + 8 * value_67);
    AT(uint32, current_web_page_buffer_v1003, 40) = value_67;
    AT(uint32, current_web_page_buffer_v1003, 48) = value_71;
    AT(uint32, current_web_page_buffer_v1003, 52) = value_60;
    memcpy((void *)(value_71 + current_web_page_buffer_v1003), packed_page_strings_v1003, value_60);
    value_72 = *(uint32 *)web_page_line_count_v1003;
    value_73 = (vector_35.m128i_i32[0] + (uint32)value_71 + 4) & 0xFFFFFFFC;
    if (value_70 && *(uint32 *)web_page_line_count_v1003 != 0) {
        value_74 = 0;
        current_web_page_palette_v1003 = &web_page_palette_v1003;
        do {
            if (LOW32(current_web_page_palette_v1003->m256_f32[0]) == 1) {
                value_75 = value_69;
                vector_35.m128i_i64[0] = value_73;
                value_76 = value_69;
                pointer_3 = (void *)(current_web_page_buffer_v1003 + (uint32)value_73);
                value_77 = *((uint16 *)&web_page_image_sizes_v1003 + 4 * value_69);
                value_78 = *((uint16 *)&web_page_image_sizes_v1003 + 4 * value_69 + 1);
                *((uint32 *)&web_page_image_sizes_v1003 + 2 * value_76 + 1) = value_73;
                current_web_page_buffer_v1003_2 = current_web_page_buffer_v1003;
                current_web_page_palette_v1003_2 = current_web_page_palette_v1003;
                value_79 = value_77 * value_78;
                memcpy(pointer_3, *(void **)(value_87 + 8 * value_74), (uint32)(4 * value_79));
                value_72 = *(uint32 *)web_page_line_count_v1003;
                current_web_page_palette_v1003 = current_web_page_palette_v1003_2;
                current_web_page_buffer_v1003 = current_web_page_buffer_v1003_2;
                value_73 = (uint32)(vector_35.m128i_i32[0] + 4 * value_79);
                value_69 = value_75 + 1;
            }
            ++value_74;
            current_web_page_palette_v1003 = (Vec256 *)((char *)current_web_page_palette_v1003 + 4);
        } while (value_74 < value_72);
    }
    if (value_87)
        memcpy((void *)(current_web_page_buffer_v1003 + AT(uint32, current_web_page_buffer_v1003, 44)), &web_page_image_sizes_v1003,
               8LL * AT(uint32, current_web_page_buffer_v1003, 40));
    result = value_91;
    AT(uint32, current_web_page_buffer_v1003, 8) = value_73;
    return result;
}

// Ends the current line and adds a blank line if asked.
void html_break_line_b91b0(int64 *pointer_1, int arg_1) {
    int64 value_1, value_4, value_5;
    uint64 value_2;
    uint32 value_3, value_6;

    if (*((uint32 *)pointer_1 + 3081)) {
        html_apply_text_style_b92b0(pointer_1, &data_b4b110);
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_1 = *pointer_1;
            value_2 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_2 < 0x2FFA0) {
                AT(uint8, value_1, value_2) = 10;
                value_3 = *(uint32 *)((char *)0x30000LL + value_1) + 1;
                *(uint32 *)((char *)0x30000LL + value_1) = value_3;
                AT(uint8, value_1, value_3) = 0;
            } else {
                AT(uint32, value_1, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
        *((uint32 *)pointer_1 + 3081) = 0;
        *((uint32 *)pointer_1 + 3083) = 0;
    }
    if (arg_1) {
        if (!*((uint32 *)pointer_1 + 3083)) {
            value_4 = *pointer_1;
            value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (*(uint32 *)((char *)0x30000LL + *pointer_1)) {
                if (!*((uint32 *)pointer_1 + 3084)) {
                    if ((uint32)value_5 < 0x2FFA0) {
                        AT(uint8, value_4, value_5) = 10;
                        value_6 = *(uint32 *)((char *)0x30000LL + value_4) + 1;
                        *(uint32 *)((char *)0x30000LL + value_4) = value_6;
                        AT(uint8, value_4, value_6) = 0;
                    } else {
                        AT(uint32, value_4, 370032) = 1;
                        *((uint32 *)pointer_1 + 3084) = 1;
                    }
                }
                *((uint32 *)pointer_1 + 3083) = 1;
            }
        }
    }
    *((uint32 *)pointer_1 + 3082) = 0;
}

// Writes style tags into the text when the style changes.
int64 html_apply_text_style_b92b0(int64 *pointer_1, int16 *pointer_2) {
    int64 result, value_4, value_6, value_7, value_9, value_11, value_12, value_13, value_15, value_18, value_19, value_21, value_24,
        value_25;
    int64 value_26, value_28, value_30, value_31, value_33;
    int16 value_1;
    char value_2, value_3;
    uint64 value_5, value_8, value_10, value_14, value_17, value_23, value_27, value_29;
    int value_16, value_20, value_22, value_32;
    char buffer_1[72];

    result = *((uint16 *)pointer_1 + 6158);
    value_1 = *pointer_2;
    value_2 = 1;
    if ((uint16)result != *pointer_2 || *((uint32 *)pointer_1 + 3080) != *((uint32 *)pointer_2 + 1)) {
        value_3 = 1;
        if (!*((uint8 *)pointer_1 + 12319))
            goto LABEL_13;
        goto LABEL_9;
    }
    if ((*((uint8 *)pointer_1 + 12318) == 0) != (*((uint8 *)pointer_2 + 2) != 0)) {
        if ((*((uint8 *)pointer_1 + 12319) == 0) != (*((uint8 *)pointer_2 + 3) != 0))
            return result;
        value_2 = 0;
    }
    value_3 = 0;
    if (*((uint8 *)pointer_1 + 12319)) {
    LABEL_9:
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_4 = *pointer_1;
            value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_5 < 0x2FF9D) {
                AT(uint32, value_4, value_5) = 2104045435;
                value_6 = (uint32)(*(uint32 *)((char *)0x30000LL + value_4) + 4);
                *(uint32 *)((char *)0x30000LL + value_4) = value_6;
                AT(uint8, value_4, value_6) = 0;
            } else {
                AT(uint32, value_4, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
    }
LABEL_13:
    if (!value_2)
        goto LABEL_46;
    if (*((uint8 *)pointer_1 + 12318) && !*((uint32 *)pointer_1 + 3084)) {
        value_9 = *pointer_1;
        value_10 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (value_10 < 0x2FF9D) {
            AT(uint32, value_9, value_10) = 2103586683;
            value_11 = (uint32)(*(uint32 *)((char *)0x30000LL + value_9) + 4);
            *(uint32 *)((char *)0x30000LL + value_9) = value_11;
            AT(uint8, value_9, value_11) = 0;
            if (!value_3)
                goto LABEL_42;
        } else {
            AT(uint32, value_9, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
            if (!value_3)
                goto LABEL_42;
        }
    } else if (!value_3) {
        goto LABEL_42;
    }
    if (*((uint32 *)pointer_1 + 3080) && !*((uint32 *)pointer_1 + 3084)) {
        value_7 = *pointer_1;
        value_8 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (value_8 < 0x2FF9D) {
            AT(uint32, value_7, value_8) = 2103652219;
            value_12 = (uint32)(*(uint32 *)((char *)0x30000LL + value_7) + 4);
            *(uint32 *)((char *)0x30000LL + value_7) = value_12;
            AT(uint8, value_7, value_12) = 0;
        } else {
            AT(uint32, value_7, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
        }
    }
    if ((uint16)result != value_1) {
        if (*((int16 *)pointer_1 + 6158) >= 0 && !*((uint32 *)pointer_1 + 3084)) {
            value_13 = *pointer_1;
            value_14 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_14 < 0x2FF9D) {
                AT(uint32, value_13, value_14) = 2104242043;
                value_15 = (uint32)(*(uint32 *)((char *)0x30000LL + value_13) + 4);
                *(uint32 *)((char *)0x30000LL + value_13) = value_15;
                AT(uint8, value_13, value_15) = 0;
            } else {
                AT(uint32, value_13, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
        value_16 = *pointer_2;
        if (value_16 >= 0) {
            snprintf(buffer_1, 0x20u, "{l:%d}", value_16);
            value_17 = strlen(buffer_1);
            if (!*((uint32 *)pointer_1 + 3084)) {
                value_18 = *pointer_1;
                value_19 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                if (value_17 + value_19 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                    value_20 = value_17;
                    memcpy((void *)(value_18 + value_19), buffer_1, value_17);
                    value_21 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + value_20);
                    *(uint32 *)((char *)0x30000LL + value_18) = value_21;
                    AT(uint8, value_18, value_21) = 0;
                } else {
                    AT(uint32, value_18, 370032) = 1;
                    *((uint32 *)pointer_1 + 3084) = 1;
                }
            }
        }
    }
    value_22 = *((uint32 *)pointer_2 + 1);
    if (!value_22 ||
        (snprintf(buffer_1, 0x20u, "{c:%06X}", value_22 & 0xFFFFFF), value_23 = strlen(buffer_1), *((uint32 *)pointer_1 + 3084))) {
    LABEL_42:
        if (!*((uint8 *)pointer_2 + 2))
            goto LABEL_46;
        goto LABEL_43;
    }
    value_24 = *pointer_1;
    value_25 = *(uint32 *)((char *)0x30000LL + *pointer_1);
    if (value_23 + value_25 - 196513 <= 0xFFFFFFFFFFFCFFFELL) {
        AT(uint32, value_24, 370032) = 1;
        *((uint32 *)pointer_1 + 3084) = 1;
        goto LABEL_42;
    }
    value_32 = value_23;
    memcpy((void *)(value_24 + value_25), buffer_1, value_23);
    value_33 = (uint32)(*(uint32 *)((char *)0x30000LL + value_24) + value_32);
    *(uint32 *)((char *)0x30000LL + value_24) = value_33;
    AT(uint8, value_24, value_33) = 0;
    if (!*((uint8 *)pointer_2 + 2)) {
    LABEL_46:
        if (*((uint8 *)pointer_2 + 3))
            goto LABEL_47;
        goto LABEL_51;
    }
LABEL_43:
    if (*((uint32 *)pointer_1 + 3084))
        goto LABEL_46;
    value_26 = *pointer_1;
    value_27 = *(uint32 *)((char *)0x30000LL + *pointer_1);
    if (value_27 >= 0x2FF9E) {
        AT(uint32, value_26, 370032) = 1;
        *((uint32 *)pointer_1 + 3084) = 1;
        goto LABEL_46;
    }
    *(uint8 *)(value_26 + value_27 + 2) = 125;
    AT(uint16, value_26, value_27) = 25211;
    value_31 = (uint32)(*(uint32 *)((char *)0x30000LL + value_26) + 3);
    *(uint32 *)((char *)0x30000LL + value_26) = value_31;
    AT(uint8, value_26, value_31) = 0;
    if (*((uint8 *)pointer_2 + 3)) {
    LABEL_47:
        if (!*((uint32 *)pointer_1 + 3084)) {
            value_28 = *pointer_1;
            value_29 = *(uint32 *)((char *)0x30000LL + *pointer_1);
            if (value_29 < 0x2FF9E) {
                *(uint8 *)(value_28 + value_29 + 2) = 125;
                AT(uint16, value_28, value_29) = 27003;
                value_30 = (uint32)(*(uint32 *)((char *)0x30000LL + value_28) + 3);
                *(uint32 *)((char *)0x30000LL + value_28) = value_30;
                AT(uint8, value_28, value_30) = 0;
            } else {
                AT(uint32, value_28, 370032) = 1;
                *((uint32 *)pointer_1 + 3084) = 1;
            }
        }
    }
LABEL_51:
    result = *(uint64 *)pointer_2;
    *(int64 *)((char *)pointer_1 + 12316) = *(uint64 *)pointer_2;
    return result;
}

// Appends a string to the page text with an overflow flag.
uint64 html_append_raw_b96f0(int64 *pointer_1, const char *text_1) {
    uint64 result;
    int64 value_1, value_2, value_4;
    int value_3;

    result = strlen(text_1);
    if (!*((uint32 *)pointer_1 + 3084)) {
        value_1 = *pointer_1;
        value_2 = *(uint32 *)((char *)0x30000LL + *pointer_1);
        if (result + value_2 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
            value_3 = result;
            result = (uint64)memcpy((void *)(value_1 + value_2), text_1, result);
            value_4 = (uint32)(*(uint32 *)((char *)0x30000LL + value_1) + value_3);
            *(uint32 *)((char *)0x30000LL + value_1) = value_4;
            AT(uint8, value_1, value_4) = 0;
        } else {
            AT(uint32, value_1, 370032) = 1;
            *((uint32 *)pointer_1 + 3084) = 1;
        }
    }
    return result;
}

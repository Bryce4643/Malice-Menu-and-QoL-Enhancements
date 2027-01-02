// ============================================================================
//  Html
//  Turns a downloaded HTML page into plain styled text with links and
//  pictures.
//
//  In this file:
//    Text Encoding                                3
//    Parsing The Page                             3
//    Building The Text                            2
//    Built Again For Game 1.003.001               8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Text Encoding
// ============================================================================

// Works out the text encoding of a downloaded page.
int64 detect_page_charset(const void *pointer_1, uint64 arg_1) {
    int64 sys_strcasestr_2, sys_strcasestr_3, value_5, value_6, result, value_10;
    uint64 value_1, value_2, value_3, value_4, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    int value_7;
    bool value_8;
    Vec256 dest, vector_14, vector_15, vector_16;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 buffer_1[4016];

    memset(&vector_16, 0, sizeof(vector_16));
    sys_strcasestr_2 = sys_strcasestr(&web_content_type, "charset=");
    value_9 = arg_1;
    value_10 = (int64)pointer_1;
    if (sys_strcasestr_2)
        goto LABEL_256;
    value_1 = 4096;
    if (arg_1 < 0x1000)
        value_1 = arg_1;
    memcpy(&dest, pointer_1, value_1);
    *((uint8 *)dest.m256_f32 + value_1) = 0;
    if (arg_1) {
        if (arg_1 < 0x10) {
            value_2 = 0;
            do {
            LABEL_249:
                if (!*((uint8 *)dest.m256_f32 + value_2))
                    *((uint8 *)dest.m256_f32 + value_2) = 32;
                ++value_2;
            LABEL_252:;
            } while (value_1 != value_2);
            goto LABEL_253;
        }
        if (arg_1 < 0x80) {
            value_2 = 0;
            goto LABEL_215;
        }
        value_3 = 0;
        value_2 = value_1 & 0x1F80;
        do {
            vector_2 = *(Vec128 *)&dest.m256_f32[value_3 / 4 + 4];
            vector_1 = *(Vec128 *)&dest.m256_f32[value_3 / 4];
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(dest.m256_f32[value_3 / 4]) = 32;
                BYTE2(dest.m256_f32[value_3 / 4]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4]) = 32;
                LOW8(dest.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[9] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 2]) = 32;
            vector_4 = *(Vec128 *)&vector_14.m256_f32[value_3 / 4 + 4];
            vector_3 = *(Vec128 *)&vector_14.m256_f32[value_3 / 4];
            vector_6 = *(Vec128 *)&vector_15.m256_f32[value_3 / 4 + 4];
            vector_5 = *(Vec128 *)&vector_15.m256_f32[value_3 / 4];
            vector_8 = *(Vec128 *)&buffer_1[value_3 + 16];
            vector_7 = *(Vec128 *)&buffer_1[value_3];
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[10] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_9 = v_pcmpeqb(vector_2, (Vec128)0LL);
            if ((vector_9.m128i_i8[0] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[1] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[2] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[3] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[4] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[5] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[6] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[7] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[8] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[9] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[10] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[11] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[12] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[13] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[14] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[15] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(vector_14.m256_f32[value_3 / 4]) = 32;
                BYTE2(vector_14.m256_f32[value_3 / 4]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4]) = 32;
                LOW8(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                BYTE1(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
                BYTE2(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_10 = v_pcmpeqb(vector_4, (Vec128)0LL);
            if ((vector_10.m128i_i8[0] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[1] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[2] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[3] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[4] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[5] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[6] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[7] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[8] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[9] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[10] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[11] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[12] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[13] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[14] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[15] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(vector_15.m256_f32[value_3 / 4]) = 32;
                BYTE2(vector_15.m256_f32[value_3 / 4]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4]) = 32;
                LOW8(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                BYTE1(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
                BYTE2(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_11 = v_pcmpeqb(vector_6, (Vec128)0LL);
            if ((vector_11.m128i_i8[0] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[1] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[2] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[3] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[4] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[5] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[6] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[7] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[8] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[9] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[10] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[11] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[12] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[13] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[14] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[15] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                buffer_1[value_3] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                buffer_1[value_3 + 1] = 32;
                buffer_1[value_3 + 2] = 32;
                buffer_1[value_3 + 3] = 32;
                buffer_1[value_3 + 4] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                buffer_1[value_3 + 5] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                buffer_1[value_3 + 6] = 32;
                buffer_1[value_3 + 7] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                buffer_1[value_3 + 8] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                buffer_1[value_3 + 9] = 32;
                buffer_1[value_3 + 10] = 32;
                buffer_1[value_3 + 11] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                buffer_1[value_3 + 12] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                buffer_1[value_3 + 13] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                buffer_1[value_3 + 14] = 32;
                buffer_1[value_3 + 15] = 32;
            }
            vector_12 = v_pcmpeqb(vector_8, (Vec128)0LL);
            if ((vector_12.m128i_i8[0] & 1) != 0)
                buffer_1[value_3 + 16] = 32;
            if ((vector_12.m128i_i8[1] & 1) != 0)
                buffer_1[value_3 + 17] = 32;
            if ((vector_12.m128i_i8[2] & 1) != 0)
                buffer_1[value_3 + 18] = 32;
            if ((vector_12.m128i_i8[3] & 1) != 0)
                buffer_1[value_3 + 19] = 32;
            if ((vector_12.m128i_i8[4] & 1) != 0)
                buffer_1[value_3 + 20] = 32;
            if ((vector_12.m128i_i8[5] & 1) != 0)
                buffer_1[value_3 + 21] = 32;
            if ((vector_12.m128i_i8[6] & 1) != 0)
                buffer_1[value_3 + 22] = 32;
            if ((vector_12.m128i_i8[7] & 1) != 0)
                buffer_1[value_3 + 23] = 32;
            if ((vector_12.m128i_i8[8] & 1) != 0)
                buffer_1[value_3 + 24] = 32;
            if ((vector_12.m128i_i8[9] & 1) != 0)
                buffer_1[value_3 + 25] = 32;
            if ((vector_12.m128i_i8[10] & 1) != 0)
                buffer_1[value_3 + 26] = 32;
            if ((vector_12.m128i_i8[11] & 1) != 0)
                buffer_1[value_3 + 27] = 32;
            if ((vector_12.m128i_i8[12] & 1) != 0)
                buffer_1[value_3 + 28] = 32;
            if ((vector_12.m128i_i8[13] & 1) != 0)
                buffer_1[value_3 + 29] = 32;
            if ((vector_12.m128i_i8[14] & 1) != 0)
                buffer_1[value_3 + 30] = 32;
            if ((vector_12.m128i_i8[15] & 1) != 0)
                buffer_1[value_3 + 31] = 32;
            value_3 += 128LL;
        } while (value_2 != value_3);
        if (value_1 != value_2) {
            if ((value_1 & 0x70) == 0)
                goto LABEL_249;
        LABEL_215:
            value_4 = value_2;
            value_2 = value_1 & 0x1FF0;
            do {
                vector_13 = v_pcmpeqb((Vec128)0LL, *(Vec128 *)((char *)dest.m256_f32 + value_4));
                if ((vector_13.m128i_i8[0] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4) = 32;
                if ((vector_13.m128i_i8[1] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[2] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[3] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[4] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4) = 32;
                if ((vector_13.m128i_i8[5] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[6] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[7] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[8] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4) = 32;
                if ((vector_13.m128i_i8[9] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[10] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[11] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[12] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4) = 32;
                if ((vector_13.m128i_i8[13] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[14] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[15] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 3) = 32;
                value_4 += 16LL;
            } while (value_2 != value_4);
            goto LABEL_252;
        }
    }
LABEL_253:
    sys_strcasestr_3 = sys_strcasestr((char *)&dest, "charset=");
    if (!pointer_1 || !sys_strcasestr_3)
        goto LABEL_262;
    sys_strcasestr_2 = value_10 + sys_strcasestr_3 - (uint64)&dest;
LABEL_256:
    value_5 = 0;
    value_6 = sys_strcasestr_2 + ((AT(uint8, sys_strcasestr_2, 8) == 34) | (uint8)(AT(uint8, sys_strcasestr_2, 8) == 39)) + 8;
    do {
        value_7 = AT(uint8, value_6, value_5);
        if (!AT(uint8, value_6, value_5) || !isalnum(AT(uint8, value_6, value_5)) && value_7 != 95 && value_7 != 45)
            break;
        *((uint8 *)vector_16.m256_f32 + value_5) = tolower(value_7);
        *((uint8 *)vector_16.m256_f32 + ++value_5) = 0;
    } while (value_5 != 31);
LABEL_262:
    text_1 = strstr((char *)&vector_16, "1250");
    result = 2;
    if (!text_1) {
        text_2 = strstr((char *)&vector_16, "8859-2");
        result = 3;
        if (!text_2) {
            if (strstr((char *)&vector_16, "8859_2") ||
                !(LOW32(vector_16.m256_f32[0]) ^ 0x6974616C | *(uint32 *)((char *)vector_16.m256_f32 + 3) ^ 0x326E69)) {
                return 3;
            } else {
                result = 3;
                if (LOW16(vector_16.m256_f32[0]) ^ 0x326C | BYTE2(vector_16.m256_f32[0])) {
                    text_3 = strstr((char *)&vector_16, "1252");
                    result = 1;
                    if (!text_3) {
                        if (strstr((char *)&vector_16, "8859-1") || strstr((char *)&vector_16, "8859_1") ||
                            strstr((char *)&vector_16, "latin1")) {
                            return 1;
                        } else {
                            value_8 = strstr((char *)&vector_16, "ascii") == 0;
                            result = 1;
                            if (value_8) {
                                text_4 = strstr((char *)&vector_16, "utf");
                                result = 0;
                                if (!text_4)
                                    return (uint32)is_valid_utf8(value_10, value_9) ^ 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Converts single byte code page text to UTF-8.
uint8 *convert_codepage_to_utf8(void *pointer_1, int64 arg_1, int64 detect_page_charset_2, int64 arg_2) {
    int64 value_1;
    char value_2;
    uint32 value_3;
    uint8 *pointer_2;

    pointer_2 = (uint8 *)arg_2;
    if (arg_1) {
        value_1 = 0;
        pointer_2 = (uint8 *)arg_2;
        do {
            value_2 = *((uint8 *)pointer_1 + value_1);
            if (value_2) {
                if (value_2 < 0 && (uint32)detect_page_charset_2 != 0) {
                    value_3 = *(uint16 *)(data_a36000[(uint32)detect_page_charset_2] + 2LL * (*((uint8 *)pointer_1 + value_1) & 0x7F));
                    if ((uint16)value_3 > 0x7Fu) {
                        if ((uint16)value_3 > 0x7FFu) {
                            *pointer_2 = ((uint16)value_3 >> 12) | 0xE0;
                            pointer_2[1] = ((uint16)value_3 >> 6) & 0x3F | 0x80;
                            pointer_2[2] = value_3 & 0x3F | 0x80;
                            pointer_2 += 3;
                        } else {
                            *pointer_2 = (value_3 >> 6) | 0xC0;
                            pointer_2[1] = value_3 & 0x3F | 0x80;
                            pointer_2 += 2;
                        }
                        goto LABEL_5;
                    }
                    *pointer_2 = value_3;
                } else {
                    *pointer_2 = value_2;
                }
            } else {
                *pointer_2 = 32;
            }
            ++pointer_2;
        LABEL_5:
            ++value_1;
        } while (arg_1 != value_1);
    }
    *pointer_2 = 0;
    return &pointer_2[-arg_2];
}

// Checks whether a buffer is valid UTF-8.
int64 is_valid_utf8(int64 arg_1, uint64 arg_2) {
    int64 result;
    uint64 value_1;
    int value_2, value_3;
    bool value_4;

    result = 1;
    if (arg_2) {
        value_1 = 0;
        do {
            value_2 = AT(uint8, arg_1, value_1);
            value_3 = 0;
            if ((value_2 & 0x80u) != 0) {
                if ((value_2 & 0xFFFFFFE0) == 0xC0) {
                    value_3 = 1;
                    if ((uint8)value_2 < 0xC2u)
                        return 0;
                } else {
                    value_3 = 2;
                    if ((value_2 & 0xFFFFFFF0) != 0xE0) {
                        value_3 = 3;
                        if ((value_2 & 0xFFFFFFF8) != 0xF0)
                            return 0;
                    }
                }
            }
            ++value_1;
            while (1) {
                value_4 = value_3-- != 0;
                if (!value_4 || value_1 >= arg_2)
                    break;
                if (*(uint8 *)(arg_1 + value_1++) >= 0xC0)
                    return 0;
            }
        } while (value_1 < arg_2);
    }
    return result;
}

// ============================================================================
//  Parsing The Page
// ============================================================================

// Parses HTML tags and builds the page text, links and pictures.
int64 layout_html_page(char *s1, int64 arg_1, int arg_2) {
    uint64 value_1, value_3, value_5, html_decode_entities_2, value_6, value_18, value_21, value_22, value_23, value_24, value_25,
        html_decode_entities_3, value_26, value_27;
    uint64 value_28, value_30, value_36, value_38, value_40, value_43, value_44, value_51, value_55, value_57, value_76, value_79, value_81,
        value_82;
    uint64 value_86, value_91, value_92, value_93;
    int value_2, value_4, value_7, value_8, value_15, current_html_stack_depth, current_html_stack_depth_2, current_html_stack_depth_3,
        strcmp_2, value_32, value_33, value_41, value_45, value_47;
    int current_html_stack_depth_4, value_49, current_html_stack_depth_5, attribute, value_63, strcasecmp_3, value_70, value_72, value_78,
        css_parse_color_2, current_html_hidden_depth, current_html_skip_tag, current_html_preformatted_depth, value_83;
    int value_84;
    char value_9, value_13, value_14, value_34, value_52, value_64;
    int64 value_10, value_11, value_12, value_17, value_20, value_29, value_35, value_37, value_39, value_46, current_html_current_style,
        value_48, value_50, value_54;
    int64 value_59, value_60, value_62, sys_strcasestr_2, sys_strcasestr_3, sys_strcasestr_4, value_65, value_66, sys_strcasestr_5,
        value_73, value_74, value_77, value_80, value_85;
    int64 result, value_88, value_89, value_90;
    bool value_16, value_19, value_53, value_56;
    uint32 value_31, value_42, value_58, value_61, value_67, value_68, value_69, value_87;
    BOOL strcasecmp_2;
    uint8 value_71;
    int16 value_75;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, src, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27;
    Vec256 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text;
    char *text_1;
    int64 *pointer_3;
    char *text_2;
    uint8 *pointer_4;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    uint8 *pointer_5;
    uint8 *pointer_6;
    char *text_7;
    char *text_8;
    uint8 *pointer_7;
    char *text_9;
    char **pointer_8;
    char *text_10;
    uint32 *pointer_9;
    char *i;
    Vec256 *sys_strcasestr_6;
    char *j;
    uint32 *pointer_10;
    char buffer_1[2048];
    char buffer_2[1024];
    char s[32];
    char nptr[16];
    char buffer_3[16];
    char *text_11;
    uint8 s2[44];

    value_1 = arg_1;
    memset(html_element_stack, 0, 0x3060u);
    is_web_page_truncated = 0;
    web_page_text_length = 0;
    *(uint32 *)web_page_line_count = 0;
    LOW32(web_page_link_count) = 0;
    LOW32(web_page_item_count) = 0;
    HIGH32(web_page_item_count) = arg_2;
    web_page_title = 0;
    web_page_output[0] = 0;
    snprintf(web_page_address_text, 0x400u, "%s", web_final_url);
    html_element_stack[0] = (int64)web_page_output;
    html_current_text = web_page_address_text;
    html_long_40ad124 = 0xFFFF;
    html_current_style = 0xFFFF;
    if (arg_2) {
        value_2 = 1;
        if (!sys_strcasestr(s1, "<main") && !sys_strcasestr(s1, "role=\"main\""))
            value_2 = 2 * (sys_strcasestr(s1, "<article") != 0);
        html_skip_tag = value_2;
    }
    if (!arg_1 || has_html_pending_space)
        goto LABEL_395;
    value_3 = 0;
    value_92 = arg_1;
    value_90 = -arg_1;
    do {
        if (s1[value_3] != 60) {
            pointer_2 = memchr(&s1[value_3], 60, value_1 - value_3);
            value_5 = (uint8 *)(pointer_2) - (uint8 *)(s1);
            if (!pointer_2)
                value_5 = value_1;
            html_decode_entities_2 = html_decode_entities(&s1[value_3], value_5 - value_3, (int64)&s1[value_3]);
            html_add_text(html_element_stack, (int64)&s1[value_3], html_decode_entities_2);
            value_3 = value_5;
            continue;
        }
        if (!strncmp(&s1[value_3], "<!--", 4u)) {
            pointer_1 = strstr(&s1[value_3 + 4], "-->");
            value_3 = (uint8 *)(pointer_1) - (uint8 *)(s1) + 3;
        LABEL_18:
            if (!pointer_1)
                value_3 = value_1;
            continue;
        }
        value_4 = (uint8)s1[value_3 + 1];
        if (value_4 == 63 || value_4 == 33) {
            value_1 = value_92;
            pointer_1 = memchr(&s1[value_3], 62, value_92 - value_3);
            value_3 = (uint8 *)(pointer_1) - (uint8 *)(s1) + 1;
            goto LABEL_18;
        }
        value_6 = ++value_3 + ((uint8)value_4 == 47);
        if (!isalpha((uint8)s1[value_6])) {
            text = "<";
            goto LABEL_33;
        }
        if (value_6 >= value_92) {
            value_11 = 0;
        } else {
            value_7 = 0;
            while (1) {
                value_8 = (uint8)s1[value_6];
                if (!isalnum(value_8) && value_8 != 58 && value_8 != 45)
                    break;
                if (value_7 <= 10) {
                    value_9 = tolower(value_8);
                    value_10 = value_7++;
                    s2[value_10] = value_9;
                }
                if (++value_6 >= value_92) {
                    value_6 = value_92;
                    break;
                }
            }
            value_11 = value_7;
        }
        value_3 = value_92;
        s2[value_11] = 0;
        if (value_3 <= value_6) {
        LABEL_51:
            value_16 = 0;
            value_12 = 0;
            if ((uint8)value_4 != 47)
                goto LABEL_66;
            goto LABEL_52;
        }
        text_1 = &s1[value_6];
        value_12 = 0;
        value_13 = 0;
        while (1) {
            value_14 = text_1[value_12];
            if (value_13) {
                value_19 = value_14 == value_13;
                value_14 = value_13;
                if (value_19)
                    value_14 = 0;
                goto LABEL_41;
            }
            if (value_14 == 34 || value_14 == 39) {
                value_15 = (uint8)text_1[value_12 - 1];
                if (value_15 == 61 || value_15 == 32)
                    goto LABEL_41;
                goto LABEL_49;
            }
            if (value_14 == 62)
                break;
        LABEL_49:
            value_14 = 0;
        LABEL_41:
            ++value_12;
            value_13 = value_14;
            if (!(value_12 + value_6 + value_90)) {
                value_3 = value_92;
                value_12 = value_92 - value_6;
                if (value_92 != value_6) {
                    value_19 = s1[value_92 - 1] == 47;
                    goto LABEL_65;
                }
                goto LABEL_51;
            }
        }
        value_3 = value_6 + value_12 + 1;
        if (!value_12)
            goto LABEL_51;
        value_19 = s1[value_6 - 1 + value_12] == 47;
    LABEL_65:
        value_16 = value_19;
        if ((uint8)value_4 != 47) {
        LABEL_66:
            value_20 = value_92;
            if (*(uint32 *)s2 ^ 0x6C746974 | *(uint16 *)&s2[4] ^ 0x65 && *(uint32 *)s2 ^ 0x69726373 | *(uint32 *)&s2[3] ^ 0x747069 &&
                *(uint32 *)s2 ^ 0x6C797473 | *(uint16 *)&s2[4] ^ 0x65 && *(uint64 *)s2 ^ 0x6165726174786574LL | s2[8] &&
                *(uint32 *)s2 != 7368056) {
                LOW32(text_11) = value_16;
                value_93 = strlen(s2);
                text_2 = strstr("area base br col embed hr img input link meta param source track wbr", s2);
                if (text_2) {
                    do {
                        if ((text_2 == "area base br col embed hr img input link meta param source track wbr" || *(text_2 - 1) == 32) &&
                            (text_2[value_93] & 0xDF) == 0) {
                            value_32 = 1;
                            goto LABEL_121;
                        }
                        text_2 = strstr(&text_2[value_93], s2);
                    } while (text_2);
                    value_32 = 0;
                LABEL_121:
                    LOW32(text_11) = value_32 | (uint32)text_11;
                }
                text_3 = strstr("address article aside blockquote caption center dd details dialog div dl dt fieldset figcaption figure "
                                "footer form h1 h2 h3 h4 h5 h6 header hgro"
                                "up hr legend li main menu nav ol p pre section summary table tbody tfoot thead tr ul",
                                s2);
                LOW8(value_33) = 1;
                LOW32(value_91) = value_33;
                while (text_3) {
                    if ((text_3 == "address article aside blockquote caption center dd details dialog div dl dt fieldset figcaption figure "
                                   "footer form h1 h2 h3 h4 h5 h6 head"
                                   "er hgroup hr legend li main menu nav ol p pre section summary table tbody tfoot thead tr ul" ||
                         *(text_3 - 1) == 32) &&
                        (text_3[value_93] & 0xDF) == 0) {
                        LOW8(text_3) = 1;
                        LOW32(value_91) = 0;
                        LOW32(value_93) = (uint32)text_3;
                        goto LABEL_131;
                    }
                    text_3 = strstr(&text_3[value_93], s2);
                }
                LOW32(value_93) = 0;
            LABEL_131:
                text_4 = &s1[value_6];
                if (!(*(uint32 *)s2 ^ 0x65736162 | s2[4]) && (uint32)html_get_attribute(text_4, value_12, "href", buffer_1, 2048) &&
                    !(uint32)((int64 (*)())resolve_link_url)(html_current_text)) {
                    snprintf((char *)(html_element_stack[0] + 369008), 0x400u, "%s", buffer_2);
                    html_current_text = (char *)(html_element_stack[0] + 369008);
                }
                if (*(uint32 *)s2 != 6778217) {
                    value_34 = s2[0];
                    switch (__ROR1__(s2[0] - 98, 1)) {
                    case 0:
                        if (s2[1] != 114 || s2[2])
                            goto LABEL_205;
                        if (html_hidden_depth || html_skip_tag && !html_preformatted_depth)
                            goto LABEL_57;
                        if (!(uint32)html_pending_break) {
                            if (html_line_width)
                                goto LABEL_285;
                            value_65 = html_element_stack[0];
                            value_66 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                            if (!*(uint32 *)((char *)0x30000LL + html_element_stack[0]))
                                goto LABEL_285;
                            if (has_html_pending_space)
                                goto LABEL_284;
                            if ((uint32)value_66 >= 0x2FFA0)
                                goto LABEL_283;
                            goto LABEL_273;
                        }
                        html_apply_text_style(html_element_stack, &data_b05470);
                        if (!has_html_pending_space) {
                            value_35 = html_element_stack[0];
                            value_36 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                            if (value_36 < 0x2FFA0) {
                                *(uint8 *)(html_element_stack[0] + value_36) = 10;
                                value_68 = *(uint32 *)((char *)0x30000LL + value_35) + 1;
                                *(uint32 *)((char *)0x30000LL + value_35) = value_68;
                                AT(uint8, value_35, value_68) = 0;
                            } else {
                                *(uint32 *)(html_element_stack[0] + 370032) = 1;
                                has_html_pending_space = 1;
                            }
                        }
                        value_1 = value_92;
                        html_pending_break = 0;
                        html_line_width = 0;
                        continue;
                    case 3:
                        if (s2[1] != 114 || s2[2])
                            goto LABEL_205;
                        if (html_hidden_depth || html_skip_tag && !html_preformatted_depth)
                            goto LABEL_57;
                        if ((uint32)html_pending_break) {
                            html_apply_text_style(html_element_stack, &data_b05470);
                            if (!has_html_pending_space) {
                                value_50 = html_element_stack[0];
                                value_51 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                                if (value_51 < 0x2FFA0) {
                                    *(uint8 *)(html_element_stack[0] + value_51) = 10;
                                    value_69 = *(uint32 *)((char *)0x30000LL + value_50) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_50) = value_69;
                                    AT(uint8, value_50, value_69) = 0;
                                } else {
                                    *(uint32 *)(html_element_stack[0] + 370032) = 1;
                                    has_html_pending_space = 1;
                                }
                            }
                            LOW32(html_pending_break) = 0;
                            html_line_width = 0;
                        } else if (html_line_width) {
                            goto LABEL_285;
                        }
                        value_65 = html_element_stack[0];
                        value_66 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                        if (*(uint32 *)((char *)0x30000LL + html_element_stack[0])) {
                            if (!has_html_pending_space) {
                                if ((uint32)value_66 < 0x2FFA0) {
                                LABEL_273:
                                    AT(uint8, value_65, value_66) = 10;
                                    value_67 = *(uint32 *)((char *)0x30000LL + value_65) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_65) = value_67;
                                    AT(uint8, value_65, value_67) = 0;
                                } else {
                                LABEL_283:
                                    AT(uint32, value_65, 370032) = 1;
                                    has_html_pending_space = 1;
                                }
                            }
                        LABEL_284:
                            html_line_width = 1;
                        }
                    LABEL_285:
                        value_1 = value_92;
                        HIGH32(html_pending_break) = 0;
                        continue;
                    case 7:
                        if (s2[1])
                            goto LABEL_205;
                        if (!html_stack_depth)
                            goto LABEL_205;
                        value_48 = 4LL * html_stack_depth;
                        if (LOW8(html_element_stack[value_48 - 2]) != 112 || *((uint8 *)&html_element_stack[value_48 - 1] - 7))
                            goto LABEL_205;
                        html_close_element();
                        value_34 = s2[0];
                        goto LABEL_176;
                    case 9:
                        if ((s2[1] == 104 || s2[1] == 100) && !s2[2] && (uint32)html_pending_break)
                            HIGH32(html_pending_break) = 1;
                        goto LABEL_205;
                    default:
                    LABEL_176:
                        if (value_34 != 108 || s2[1] != 105 || s2[2] || html_stack_depth <= 0)
                            goto LABEL_205;
                        current_html_stack_depth_4 = html_stack_depth;
                        pointer_5 = (char *)&html_element_stack[4 * html_stack_depth - 1] - 6;
                        break;
                    }
                    while (1) {
                        value_49 = (uint8) * (pointer_5 - 2);
                        if (value_49 == 108) {
                            if (*(pointer_5 - 1) == 105 && !*pointer_5) {
                                while (html_stack_depth >= current_html_stack_depth_4)
                                    html_close_element();
                            LABEL_205:
                                if (!(uint8)value_91) {
                                    if (s2[0] == 104) {
                                        value_52 = 1;
                                        if ((uint8)(s2[1] - 49) < 6u)
                                            goto LABEL_224;
                                    } else if (s2[0] == 112 && !s2[1]) {
                                    LABEL_223:
                                        value_52 = 1;
                                        goto LABEL_224;
                                    }
                                    if (!(*(uint32 *)s2 ^ 0x6C626174 | *(uint16 *)&s2[4] ^ 0x65))
                                        goto LABEL_223;
                                    value_52 = 0;
                                    if ((s2[0] == 111 || s2[0] == 117) && s2[1] == 108 && !s2[2]) {
                                        current_html_stack_depth_5 = html_stack_depth;
                                        if (html_stack_depth <= 0)
                                            goto LABEL_223;
                                        pointer_6 = (char *)&html_element_stack[4 * html_stack_depth - 1] - 6;
                                        while (*(pointer_6 - 2) != 108 || *(pointer_6 - 1) != 105 || *pointer_6) {
                                            pointer_6 -= 32;
                                            value_53 = current_html_stack_depth_5-- <= 1;
                                            if (value_53)
                                                goto LABEL_223;
                                        }
                                        value_52 = 0;
                                    }
                                LABEL_224:
                                    if ((uint32)html_pending_break) {
                                        html_apply_text_style(html_element_stack, &data_b05470);
                                        if (!has_html_pending_space) {
                                            value_54 = html_element_stack[0];
                                            value_55 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                                            if (value_55 < 0x2FFA0) {
                                                *(uint8 *)(html_element_stack[0] + value_55) = 10;
                                                value_58 = *(uint32 *)((char *)0x30000LL + value_54) + 1;
                                                *(uint32 *)((char *)0x30000LL + value_54) = value_58;
                                                AT(uint8, value_54, value_58) = 0;
                                            } else {
                                                *(uint32 *)(html_element_stack[0] + 370032) = 1;
                                                has_html_pending_space = 1;
                                            }
                                        }
                                        value_56 = 1;
                                        LOW32(html_pending_break) = 0;
                                        html_line_width = 0;
                                    } else {
                                        value_56 = html_line_width == 0;
                                    }
                                    if ((value_56 & (uint8)value_52) == 1) {
                                        value_59 = html_element_stack[0];
                                        value_60 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                                        if (*(uint32 *)((char *)0x30000LL + html_element_stack[0])) {
                                            if (!has_html_pending_space) {
                                                if ((uint32)value_60 < 0x2FFA0) {
                                                    *(uint8 *)(html_element_stack[0] + value_60) = 10;
                                                    value_61 = *(uint32 *)((char *)0x30000LL + value_59) + 1;
                                                    *(uint32 *)((char *)0x30000LL + value_59) = value_61;
                                                    AT(uint8, value_59, value_61) = 0;
                                                } else {
                                                    *(uint32 *)(html_element_stack[0] + 370032) = 1;
                                                    has_html_pending_space = 1;
                                                }
                                            }
                                            html_line_width = 1;
                                        }
                                    }
                                    HIGH32(html_pending_break) = 0;
                                }
                                if (!(uint32)text_11 && html_stack_depth <= 383LL) {
                                    value_62 = 4LL * html_stack_depth++;
                                    text_7 = (char *)&html_element_stack[value_62 + 2];
                                    *(uint128 *)text_7 = 0u;
                                    *(uint128 *)&html_element_stack[value_62 + 4] = 0u;
                                    text_11 = text_7;
                                    snprintf(text_7, 0xCu, "%s", s2);
                                    html_element_stack[value_62 + 5] = html_current_style;
                                    BYTE2(html_element_stack[value_62 + 4]) = value_93;
                                    value_93 = strlen(s2);
                                    text_8 = strstr("script style template svg math iframe object embed canvas video audio select button "
                                                    "textarea input head noembed",
                                                    s2);
                                    if (text_8) {
                                        while (text_8 != "script style template svg math iframe object embed canvas video audio select "
                                                         "button textarea input head noembed" &&
                                                   *(text_8 - 1) != 32 ||
                                               (text_8[value_93] & 0xDF) != 0) {
                                            text_8 = strstr(&text_8[value_93], s2);
                                            if (!text_8)
                                                goto LABEL_244;
                                        }
                                        strcasecmp_2 = 1;
                                    } else {
                                    LABEL_244:
                                        attribute = html_get_attribute(text_4, value_12, "hidden", buffer_1, 2048);
                                        strcasecmp_2 = 1;
                                        if (!attribute) {
                                            if ((uint32)html_get_attribute(text_4, value_12, "aria-hidden", buffer_1, 2048))
                                                strcasecmp_2 = strcasecmp(buffer_1, "true") == 0;
                                            else
                                                strcasecmp_2 = 0;
                                        }
                                    }
                                    LOW32(value_93) = strcasecmp_2;
                                    memset(&vector_16, 0, sizeof(vector_16));
                                    memset(&vector_15, 0, sizeof(vector_15));
                                    memset(&vector_14, 0, sizeof(vector_14));
                                    memset(&vector_13, 0, sizeof(vector_13));
                                    memset(&vector_12, 0, sizeof(vector_12));
                                    memset(&vector_11, 0, sizeof(vector_11));
                                    memset(&vector_10, 0, sizeof(vector_10));
                                    memset(&vector_9, 0, sizeof(vector_9));
                                    memset(&vector_8, 0, sizeof(vector_8));
                                    memset(&vector_7, 0, sizeof(vector_7));
                                    memset(&vector_6, 0, sizeof(vector_6));
                                    memset(&vector_5, 0, sizeof(vector_5));
                                    memset(&vector_4, 0, sizeof(vector_4));
                                    memset(&vector_3, 0, sizeof(vector_3));
                                    memset(&vector_2, 0, sizeof(vector_2));
                                    memset(&vector_1, 0, sizeof(vector_1));
                                    html_get_attribute(text_4, value_12, "style", &vector_1, 512);
                                    sys_strcasestr_2 = sys_strcasestr((char *)&vector_1, "display:none");
                                    pointer_7 = text_11;
                                    if (sys_strcasestr_2)
                                        goto LABEL_309;
                                    sys_strcasestr_3 = sys_strcasestr((char *)&vector_1, "display: none");
                                    pointer_7 = text_11;
                                    if (sys_strcasestr_3)
                                        goto LABEL_309;
                                    sys_strcasestr_4 = sys_strcasestr((char *)&vector_1, "visibility:hidden");
                                    pointer_7 = text_11;
                                    if (sys_strcasestr_4)
                                        goto LABEL_309;
                                    if (!*(uint32 *)((char *)0x5A574LL + html_element_stack[0]))
                                        goto LABEL_307;
                                    value_63 = value_93;
                                    if (!(uint32)value_93) {
                                        value_91 = strlen(s2);
                                        text_9 = strstr("nav header footer aside form", s2);
                                        value_64 = 1;
                                        if (text_9) {
                                            LOW32(value_93) = 0;
                                            while (text_9 != "nav header footer aside form" && *(text_9 - 1) != 32 ||
                                                   (text_9[value_91] & 0xDF) != 0) {
                                                text_9 = strstr(&text_9[value_91], s2);
                                                if (!text_9)
                                                    goto LABEL_288;
                                            }
                                            LOW32(value_93) = 1;
                                            value_64 = 0;
                                        } else {
                                            LOW32(value_93) = 0;
                                        }
                                    LABEL_288:
                                        memset(&vector_31, 0, sizeof(vector_31));
                                        memset(&vector_30, 0, sizeof(vector_30));
                                        memset(&vector_29, 0, sizeof(vector_29));
                                        memset(&vector_28, 0, sizeof(vector_28));
                                        memset(&vector_27, 0, sizeof(vector_27));
                                        memset(&vector_26, 0, sizeof(vector_26));
                                        memset(&vector_25, 0, sizeof(vector_25));
                                        memset(&vector_24, 0, sizeof(vector_24));
                                        memset(&vector_23, 0, sizeof(vector_23));
                                        memset(&vector_22, 0, sizeof(vector_22));
                                        memset(&vector_21, 0, sizeof(vector_21));
                                        memset(&vector_20, 0, sizeof(vector_20));
                                        memset(&vector_19, 0, sizeof(vector_19));
                                        memset(&vector_18, 0, sizeof(vector_18));
                                        memset(&vector_17, 0, sizeof(vector_17));
                                        memset(&src, 0, sizeof(src));
                                        memset(&vector_35, 0, sizeof(vector_35));
                                        memset(&vector_34, 0, sizeof(vector_34));
                                        memset(&vector_33, 0, sizeof(vector_33));
                                        memset(&vector_32, 0, sizeof(vector_32));
                                        html_get_attribute(text_4, value_12, "class", &src, 512);
                                        html_get_attribute(text_4, value_12, "id", &vector_32, 128);
                                        if (value_64) {
                                            pointer_8 = html_pointer_a36040;
                                            value_93 = 0;
                                            while (1) {
                                                text_10 = *pointer_8;
                                                value_91 = (uint64)pointer_8;
                                                if (sys_strcasestr((char *)&src, text_10))
                                                    break;
                                                sys_strcasestr_5 = sys_strcasestr((char *)&vector_32, text_10);
                                                if (!sys_strcasestr_5) {
                                                    pointer_8 = (char **)(value_91 + 8);
                                                    value_53 = value_93++ <= 0x16;
                                                    if (value_53)
                                                        continue;
                                                }
                                                LOW32(value_93) = sys_strcasestr_5 != 0;
                                                goto LABEL_295;
                                            }
                                            LOW32(value_93) = 1;
                                        }
                                    LABEL_295:
                                        html_get_attribute(text_4, value_12, "role", buffer_1, 2048);
                                        if (!strcasecmp(buffer_1, "navigation") || !strcasecmp(buffer_1, "banner") ||
                                            !strcasecmp(buffer_1, "contentinfo") || !strcasecmp(buffer_1, "complementary")) {
                                            LOW32(value_93) = 1;
                                        }
                                        if (html_skip_tag == 2) {
                                            pointer_7 = text_11;
                                            if (*(uint64 *)s2 == 0x656C6369747261LL)
                                                goto LABEL_306;
                                        } else {
                                            pointer_7 = text_11;
                                            if (html_skip_tag == 1) {
                                                if (!(*(uint32 *)s2 ^ 0x6E69616D | s2[4]) ||
                                                    (strcasecmp_3 = strcasecmp(buffer_1, "main"), pointer_7 = text_11, !strcasecmp_3)) {
                                                LABEL_306:
                                                    pointer_7[13] = 1;
                                                    ++html_preformatted_depth;
                                                }
                                            }
                                        }
                                    LABEL_307:
                                        value_63 = value_93;
                                    }
                                    if (value_63) {
                                    LABEL_309:
                                        pointer_7[12] = 1;
                                        ++html_hidden_depth;
                                    }
                                    value_70 = s2[0];
                                    if (s2[0] == 104 && (uint8)(s2[1] - 49) <= 5u && !s2[2]) {
                                        value_71 = s2[1];
                                        value_72 = s2[1] - 48;
                                        pointer_7[14] = 1;
                                        if (value_71 >= 0x33u)
                                            value_72 = 3;
                                        html_int_40ad148 = value_72;
                                    }
                                    if (*(uint64 *)s2 ^ 0x6F75716B636F6C62LL | *(uint64 *)&s2[3] ^ 0x65746F75716B63LL &&
                                        *(uint64 *)s2 ^ 0x6974706163676966LL | *(uint64 *)&s2[3] ^ 0x6E6F6974706163LL) {
                                        if (*(uint32 *)s2 != 6648432)
                                            goto LABEL_319;
                                    LABEL_324:
                                        pointer_7[16] = 1;
                                        ++HIGH32(html_list_depths);
                                        if (value_70 != 98)
                                            goto LABEL_325;
                                    LABEL_320:
                                        if (!s2[1] || !(*(uint32 *)s2 ^ 0x6F727473 | *(uint32 *)&s2[3] ^ 0x676E6F))
                                        LABEL_338:
                                            BYTE2(html_current_style) = 1;
                                    LABEL_339:
                                        if (!(*(uint32 *)s2 ^ 0x65746963 | s2[4]) || *(uint32 *)s2 == 7496054 || *(uint32 *)s2 == 7235172)
                                            goto LABEL_342;
                                    } else {
                                        pointer_7[15] = 1;
                                        LOW32(html_list_depths) = html_list_depths + 1;
                                        if (*(uint32 *)s2 == 6648432)
                                            goto LABEL_324;
                                    LABEL_319:
                                        if (value_70 == 98)
                                            goto LABEL_320;
                                    LABEL_325:
                                        if (*(uint32 *)s2 ^ 0x6F727473 | *(uint32 *)&s2[3] ^ 0x676E6F) {
                                            switch (value_70) {
                                            case 'd':
                                                if (s2[1] != 116)
                                                    goto LABEL_339;
                                                break;
                                            case 'e':
                                                goto LABEL_333;
                                            case 'i':
                                                goto LABEL_331;
                                            case 't':
                                                if (s2[1] != 104)
                                                    goto LABEL_339;
                                                break;
                                            default:
                                                goto LABEL_339;
                                            }
                                            if (!s2[2])
                                                goto LABEL_338;
                                            goto LABEL_339;
                                        }
                                        BYTE2(html_current_style) = 1;
                                        if (value_70 == 101) {
                                        LABEL_333:
                                            if (s2[1] != 109 || s2[2])
                                                goto LABEL_339;
                                        } else {
                                            if (value_70 != 105)
                                                goto LABEL_339;
                                        LABEL_331:
                                            if (s2[1])
                                                goto LABEL_339;
                                        }
                                    LABEL_342:
                                        BYTE3(html_current_style) = 1;
                                    }
                                    if (value_70 == 108) {
                                        if (s2[1] == 105 && !s2[2] && !html_hidden_depth && (!html_skip_tag || html_preformatted_depth)) {
                                            if (html_stack_depth < 2)
                                                goto LABEL_361;
                                            value_73 = (uint32)(html_stack_depth - 2);
                                            value_74 = value_73 + 1;
                                            pointer_9 = (uint32 *)&html_element_stack[4 * value_73 + 4] + 1;
                                            while (!*((uint8 *)pointer_9 - 3)) {
                                                pointer_9 -= 8;
                                                value_53 = value_74-- <= 1;
                                                if (value_53)
                                                    goto LABEL_361;
                                            }
                                            if (*((uint8 *)pointer_9 - 3) == 2) {
                                                value_75 = *pointer_9 + 1;
                                                *(uint16 *)pointer_9 = value_75;
                                                snprintf(html_list_marker_text, 0x10u, "+ %d. ", value_75);
                                            } else {
                                            LABEL_361:
                                                strcpy(html_list_marker_text, "- ");
                                            }
                                        }
                                    } else if ((value_70 == 111 || value_70 == 117) && s2[1] == 108 && !s2[2]) {
                                        pointer_7[17] = (value_70 == 111) + 1;
                                    }
                                    if (LOW8(vector_1.m256_f32[0])) {
                                        for (i = (char *)&vector_1;; i = (char *)&sys_strcasestr_6->m256_f32[1] + 1) {
                                            sys_strcasestr_6 = (Vec256 *)sys_strcasestr(i, "color");
                                            if (!sys_strcasestr_6)
                                                break;
                                            if (sys_strcasestr_6 != &vector_1) {
                                                value_76 = HIGH8(sys_strcasestr_6[-1].m256_f32[7]);
                                                if (value_76 > 0x3B)
                                                    continue;
                                                value_77 = 0x800000500000000LL;
                                                if (!_bittest64(&value_77, value_76))
                                                    continue;
                                            }
                                            for (j = (char *)&sys_strcasestr_6->m256_f32[1] + 2;; ++j) {
                                                value_78 = (uint8) * (j - 1);
                                                if (value_78 != 32)
                                                    break;
                                            }
                                            if (value_78 == 58) {
                                                css_parse_color_2 = css_parse_color(j);
                                                if (css_parse_color_2)
                                                    goto LABEL_377;
                                                break;
                                            }
                                        }
                                    }
                                    if (!(*(uint32 *)s2 ^ 0x746E6F66 | s2[4])) {
                                        if ((uint32)html_get_attribute(text_4, value_12, "color", buffer_1, 2048)) {
                                            css_parse_color_2 = css_parse_color(buffer_1);
                                            if (css_parse_color_2)
                                            LABEL_377:
                                                HIGH32(html_current_style) = css_parse_color_2;
                                        }
                                    }
                                    if (s2[0] == 97 && !s2[1] && (uint32)html_get_attribute(text_4, value_12, "href", buffer_1, 2048) &&
                                        !(uint32)((int64 (*)())resolve_link_url)(html_current_text)) {
                                        pointer_10 = (uint32 *)html_element_stack[0];
                                        current_html_hidden_depth = html_hidden_depth;
                                        if (*(int *)(html_element_stack[0] + 368456) > 1999)
                                            goto LABEL_389;
                                        if (!html_hidden_depth) {
                                            current_html_skip_tag = html_skip_tag;
                                            current_html_preformatted_depth = 0;
                                            if (html_preformatted_depth == 0 && html_skip_tag != 0)
                                                goto LABEL_391;
                                            value_79 = strlen(buffer_2);
                                            value_80 = *(uint32 *)(html_element_stack[0] + 360452);
                                            value_81 = value_79;
                                            value_82 = value_79 + value_80 + 1;
                                            current_html_preformatted_depth = html_preformatted_depth;
                                            if (value_82 > 0x28000)
                                                goto LABEL_391;
                                            memcpy((void *)(html_element_stack[0] + value_80 + 196612), buffer_2, value_81 + 1);
                                            value_83 = pointer_10[90113];
                                            pointer_10[90113] = value_83 + value_81 + 1;
                                            if (value_83 != -1) {
                                                value_1 = value_92;
                                                pointer_10[pointer_10[92114] + 90114] = value_83;
                                                value_84 = pointer_10[92114];
                                                pointer_10[92114] = value_84 + 1;
                                                LOW16(html_current_style) = value_84;
                                                goto LABEL_20;
                                            }
                                            current_html_hidden_depth = html_hidden_depth;
                                        LABEL_389:
                                            if (!current_html_hidden_depth) {
                                                current_html_skip_tag = html_skip_tag;
                                                current_html_preformatted_depth = html_preformatted_depth;
                                            LABEL_391:
                                                if (!current_html_skip_tag || current_html_preformatted_depth)
                                                    pointer_10[92508] = 1;
                                            }
                                        }
                                    }
                                }
                            LABEL_57:
                                value_1 = value_92;
                                goto LABEL_20;
                            }
                        } else if ((value_49 == 111 || value_49 == 117) && *(pointer_5 - 1) == 108 && !*pointer_5) {
                            goto LABEL_205;
                        }
                        if (current_html_stack_depth_4 - 1 <= 0)
                            goto LABEL_205;
                        pointer_5 -= 32;
                        --current_html_stack_depth_4;
                    }
                }
                value_89 = 0;
                memset(&vector_37, 0, sizeof(vector_37));
                memset(&vector_36, 0, sizeof(vector_36));
                memset(&vector_35, 0, sizeof(vector_35));
                memset(&vector_34, 0, sizeof(vector_34));
                memset(&vector_33, 0, sizeof(vector_33));
                memset(&vector_32, 0, sizeof(vector_32));
                *(uint128 *)nptr = 0u;
                *(uint128 *)buffer_3 = 0u;
                if (html_hidden_depth)
                    goto LABEL_57;
                value_37 = html_element_stack[0];
                if (html_skip_tag) {
                    if (!html_preformatted_depth)
                        goto LABEL_57;
                }
                html_get_attribute(text_4, value_12, "alt", &vector_32, 200);
                if ((uint32)html_get_attribute(text_4, value_12, "width", nptr, 16)) {
                    if ((uint32)(atoi(nptr) - 1) < 0x17)
                        goto LABEL_57;
                }
                if ((uint32)html_get_attribute(text_4, value_12, "height", buffer_3, 16) && (uint32)(atoi(buffer_3) - 1) < 0x17)
                    goto LABEL_57;
                if ((uint32)html_get_attribute(text_4, value_12, "src", &vector_1, 2048) && strncasecmp((char *)&vector_1, "data:", 5u) ||
                    (uint32)html_get_attribute(text_4, value_12, "data-src", &vector_1, 2048) ||
                    (uint32)html_get_attribute(text_4, value_12, "data-lazy-src", &vector_1, 2048) ||
                    (uint32)html_get_attribute(text_4, value_12, "data-original", &vector_1, 2048) ||
                    ((uint32)html_get_attribute(text_4, value_12, "srcset", &vector_1, 2048) ||
                     (uint32)html_get_attribute(text_4, value_12, "data-srcset", &vector_1, 2048)) &&
                        (*((uint8 *)vector_1.m256_f32 + strcspn((char *)&vector_1, " ,")) = 0, LOW8(vector_1.m256_f32[0]))) {
                    text_5 = strrchr((char *)&vector_1, 46);
                    if (!text_5 || (text_6 = text_5, strncasecmp(text_5, ".svg", 4u)) && strncasecmp(text_6, ".gif", 4u)) {
                        if (*(int *)&((char *)0x5A06CLL)[value_37] <= 23 && !(uint32)((int64 (*)())resolve_link_url)(html_current_text)) {
                            value_38 = strlen((char *)&src);
                            value_39 = AT(uint32, value_37, 360452);
                            if (value_38 + value_39 + 1 <= 0x28000) {
                                value_40 = value_38 + 1;
                                memcpy((void *)(value_37 + value_39 + 196612), &src, value_40);
                                value_41 = AT(uint32, value_37, 360452);
                                value_42 = value_41 + value_40;
                                LOW32(value_93) = value_41;
                                AT(uint32, value_37, 360452) = value_42;
                                if (value_41 != -1) {
                                    value_43 = strlen((char *)&vector_32);
                                    if (value_43 + value_42 + 1 <= 0x28000) {
                                        value_44 = value_43 + 1;
                                        memcpy((void *)(value_42 + value_37 + 196612), &vector_32, value_44);
                                        value_45 = AT(uint32, value_37, 360452);
                                        AT(uint32, value_37, 360452) = value_45 + value_44;
                                        if (value_45 != -1) {
                                            value_46 = *(int *)&((char *)0x5A06CLL)[value_37];
                                            value_47 = value_93;
                                            *(uint32 *)&((char *)0x5A06CLL)[value_37] = value_46 + 1;
                                            *(uint32 *)(value_37 + 4 * value_46 + 368460) = value_47;
                                            *(uint32 *)((char *)0x59FACLL + 4 * value_46 + value_37) = value_45;
                                            *(uint32 *)(value_37 + 4 * value_46 + 368652) = (int16)html_current_style;
                                            current_html_current_style = html_current_style;
                                            html_break_line(html_element_stack, 0);
                                            snprintf(s, 0x18u, "{p:%d}\n", value_46);
                                            html_append_raw(html_element_stack, s);
                                            value_1 = value_92;
                                            html_line_width = 0;
                                            html_current_style = current_html_current_style;
                                            continue;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if (!LOW8(vector_32.m256_f32[0]))
                    goto LABEL_57;
                html_add_text(html_element_stack, " ", 1u);
                value_57 = strlen((char *)&vector_32);
                html_add_text(html_element_stack, &vector_32, value_57);
                text = " ";
            LABEL_33:
                html_add_text(html_element_stack, text, 1u);
                value_1 = value_92;
                continue;
            }
            value_21 = strlen(s2);
            value_22 = value_92;
            if (value_21 + value_3 + 2 <= value_92) {
                value_22 = value_3;
                while (s1[value_22] != 60 || s1[value_22 + 1] != 47 || strncasecmp(&s1[value_22 + 2], s2, value_21)) {
                    value_23 = value_21 + 2 + value_22++ + 1;
                    if (value_23 > value_92) {
                        value_20 = value_92;
                        value_22 = value_92;
                        goto LABEL_88;
                    }
                }
                value_24 = value_92;
                pointer_4 = memchr(&s1[value_22], 62, value_92 - value_22);
                value_20 = (uint8 *)(pointer_4) - (uint8 *)(s1) + 1;
                if (!pointer_4)
                    value_20 = value_24;
            }
        LABEL_88:
            if (s2[0] != 116 || s2[1] != 105 || web_page_title) {
                value_3 = value_20;
                value_1 = value_92;
                continue;
            }
            value_25 = value_22 - value_3;
            if (value_25 >= 0x3FF)
                value_25 = 1023;
            html_decode_entities_3 = html_decode_entities(&s1[value_3], value_25, html_data_40ad170);
            if (!html_decode_entities_3) {
                value_30 = 0;
                goto LABEL_113;
            }
            value_26 = 1;
            value_27 = 0;
        LABEL_95:
            value_28 = html_data_40ad170[value_26 - 1];
            if (value_28 <= 0x20) {
                value_29 = 0x100002600LL;
                if (_bittest64(&value_29, value_28)) {
                    if (value_27) {
                        LOW8(value_28) = 32;
                        if (((char *)0x5A06FLL)[(uint64)&web_page_output[value_27]] != 32)
                            goto LABEL_99;
                    LABEL_100:
                        if (value_26 >= html_decode_entities_3)
                            goto LABEL_104;
                    } else {
                        value_27 = 0;
                        if (value_26 >= html_decode_entities_3)
                            goto LABEL_104;
                    }
                    ++value_26;
                    if (value_27 >= 0xFF) {
                    LABEL_104:
                        if (value_27) {
                            while (((char *)0x5A06FLL)[(uint64)&web_page_output[value_27]] == 32) {
                                if (!--value_27)
                                    goto LABEL_107;
                            }
                            do {
                                value_30 = value_27;
                                if (value_27 < 0xFF)
                                    break;
                                --value_27;
                            } while (((char *)0x5A06FLL)[(uint64)&web_page_output[value_30]] < -64);
                        } else {
                        LABEL_107:
                            value_30 = 0;
                        }
                    LABEL_113:
                        value_3 = value_20;
                        value_1 = value_92;
                        *((uint8 *)0x5A070LL + (uint64)&web_page_output[value_30]) = 0;
                        continue;
                    }
                    goto LABEL_95;
                }
            }
        LABEL_99:
            *((uint8 *)0x5A070LL + (uint64)&web_page_output[value_27++]) = value_28;
            goto LABEL_100;
        }
    LABEL_52:
        current_html_stack_depth = html_stack_depth;
        pointer_3 = &html_element_stack[4 * (uint32)html_stack_depth - 2];
        current_html_stack_depth_2 = html_stack_depth;
        while (current_html_stack_depth_2 > 0) {
            current_html_stack_depth_3 = current_html_stack_depth_2;
            strcmp_2 = strcmp(pointer_3, s2);
            current_html_stack_depth_2 = current_html_stack_depth_3 - 1;
            pointer_3 -= 4;
            if (!strcmp_2) {
                if (current_html_stack_depth >= current_html_stack_depth_3) {
                    do
                        html_close_element();
                    while (html_stack_depth >= current_html_stack_depth_3);
                }
                goto LABEL_57;
            }
        }
        value_1 = value_92;
        if (*(uint16 *)s2 == 112 || !(*(uint16 *)s2 ^ 0x7262 | s2[2])) {
            if ((uint32)html_pending_break) {
                html_apply_text_style(html_element_stack, &data_b05470);
                if (!has_html_pending_space) {
                    value_17 = html_element_stack[0];
                    value_18 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                    if (value_18 < 0x2FFA0) {
                        *(uint8 *)(html_element_stack[0] + value_18) = 10;
                        value_31 = *(uint32 *)((char *)0x30000LL + value_17) + 1;
                        *(uint32 *)((char *)0x30000LL + value_17) = value_31;
                        AT(uint8, value_17, value_31) = 0;
                    } else {
                        *(uint32 *)(html_element_stack[0] + 370032) = 1;
                        has_html_pending_space = 1;
                    }
                }
                LOW32(html_pending_break) = 0;
                html_line_width = 0;
            }
            HIGH32(html_pending_break) = 0;
        }
    LABEL_20:;
    } while (value_3 < value_1 && !has_html_pending_space);
LABEL_395:
    while (html_stack_depth)
        html_close_element();
    if ((uint32)html_pending_break) {
        html_apply_text_style(html_element_stack, &data_b05470);
        if (!has_html_pending_space) {
            value_85 = html_element_stack[0];
            value_86 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
            if (value_86 < 0x2FFA0) {
                *(uint8 *)(html_element_stack[0] + value_86) = 10;
                value_87 = *(uint32 *)((char *)0x30000LL + value_85) + 1;
                *(uint32 *)((char *)0x30000LL + value_85) = value_87;
                AT(uint8, value_85, value_87) = 0;
            } else {
                *(uint32 *)(html_element_stack[0] + 370032) = 1;
                has_html_pending_space = 1;
            }
        }
        LOW32(html_pending_break) = 0;
        html_line_width = 0;
    }
    HIGH32(html_pending_break) = 0;
    while (1) {
        result = (uint32)web_page_text_length;
        if (!web_page_text_length)
            break;
        value_88 = (uint32)(web_page_text_length - 1);
        if (web_page_text_length == 1)
            break;
        if (web_page_output[value_88] != 10)
            break;
        result = (uint32)(web_page_text_length - 2);
        if (web_page_output[result] != 10)
            break;
        --web_page_text_length;
        web_page_output[value_88] = 0;
    }
    return result;
}

// Decodes HTML character references.
int64 html_decode_entities(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2, value_5, value_6, value_7, value_8, value_10, value_18, value_22, value_23, value_24, value_25, value_26;
    int64 value_3, value_21;
    char value_4, value_9, value_27;
    int value_11, value_13, value_14, value_15, value_17, value_19, value_20, strcmp_2;
    uint32 value_12, src;
    uint32 value_16;
    Vec128 vector_1;
    uint8 *pointer_2;
    uint32 *p_src;
    char *text_1;
    void *pointer_3;
    uint32 *current_p_src;
    uint8 dest[9];
    void *pointer_4;
    void *pointer_5;
    uint8 *pointer_6;

    pointer_2 = (uint8 *)arg_2;
    pointer_4 = (void *)arg_2;
    if (arg_1) {
        pointer_2 = pointer_4;
        value_1 = arg_1;
        value_2 = 0;
        p_src = &src;
        value_3 = 0x1800004100000000LL;
        do {
            value_4 = *((uint8 *)pointer_1 + value_2);
            value_5 = value_2 + 1;
            if (value_4 == 38) {
                value_26 = value_2;
                value_24 = value_2 + 1;
                if (value_5 < value_1) {
                    value_6 = 2;
                    value_7 = value_26 + 1;
                    while (1) {
                        value_8 = *((uint8 *)pointer_1 + value_7);
                        if (value_8 <= 0x3C) {
                            if (_bittest64(&value_3, value_8))
                                break;
                        }
                        if (++value_7 < value_1 && value_6++ < 0xC)
                            continue;
                        if (value_7 >= value_1)
                            goto LABEL_40;
                        break;
                    }
                    if (*((uint8 *)pointer_1 + value_7) == 59) {
                        if (*((uint8 *)pointer_1 + value_26 + 1) == 35) {
                            value_9 = *((uint8 *)pointer_1 + value_26 + 2) & 0xDF;
                            value_10 = value_26 + (value_9 == 88) + 2;
                            if (value_10 < value_7) {
                                value_11 = 10;
                                if (value_9 == 88)
                                    value_11 = 16;
                                value_12 = 0;
                                while (1) {
                                    value_13 = *((char *)pointer_1 + value_10);
                                    value_14 = value_13 - 48;
                                    if ((uint32)(value_13 - 48) >= 0xA) {
                                        value_15 = value_13 | 0x20;
                                        value_16 = value_15 - 97;
                                        value_17 = value_15 - 87;
                                        if (value_16 >= 6)
                                            value_17 = -1;
                                        value_14 = value_17;
                                    }
                                    if (value_14 < 0 || value_14 >= 10 && value_9 != 88)
                                        break;
                                    ++value_10;
                                    value_12 = value_14 + value_11 * value_12;
                                    if (value_10 >= value_7)
                                        goto LABEL_37;
                                }
                            }
                        } else {
                            if (value_7 + ~value_26 - 1 > 7) {
                                value_12 = 0;
                            } else {
                                value_18 = value_7 + ~value_26;
                                pointer_6 = pointer_2;
                                pointer_5 = pointer_1;
                                value_25 = value_1;
                                memcpy(dest, (char *)pointer_1 + value_26 + 1, value_18);
                                value_19 = 0;
                                value_20 = 252;
                                dest[value_18] = 0;
                                while (1) {
                                    value_21 = (uint32)(value_20 + value_19) >> 1;
                                    strcmp_2 = strcmp(dest, &aAelig[12 * value_21]);
                                    if (!strcmp_2)
                                        break;
                                    if (strcmp_2 >= 0) {
                                        value_19 = value_21 + 1;
                                        if ((int)value_21 + 1 > value_20)
                                            goto LABEL_32;
                                    } else {
                                        value_20 = value_21 - 1;
                                        if (value_19 > (int)value_21 - 1) {
                                        LABEL_32:
                                            value_12 = 0;
                                            goto LABEL_35;
                                        }
                                    }
                                }
                                value_12 = *(uint16 *)&aAelig[12 * value_21 + 10];
                            LABEL_35:
                                value_1 = value_25;
                                pointer_1 = pointer_5;
                                pointer_2 = pointer_6;
                                p_src = &src;
                            }
                            value_3 = 0x1800004100000000LL;
                        LABEL_37:
                            if ((value_12 & 0xFFFFFFE0) == 0x80)
                                value_12 = html_data_b05170[value_12 - 128];
                            if ((value_12 & 0x1FF800) != 55296 && value_12 - 1114112 >= 0xFFEF0001) {
                                if (value_12 > 0x7F) {
                                    value_22 = value_26;
                                    if (value_12 > 0x7FF) {
                                        if (value_12 > 0xFFFF) {
                                            text_1 = &value_27;
                                            vector_1.m128i_i32[0] = value_12;
                                            vector_1.m128i_i32[1] = value_12;
                                            vector_1.m128i_i32[2] = value_12;
                                            vector_1.m128i_i32[3] = value_12;
                                            src =
                                                v_pshufb(v_psrlvd(vector_1, (Vec128)html_block_ab5d60), (Vec128)block_ab7310).m128i_u32[0] &
                                                    0x3F3F3F0F |
                                                0x808080F0;
                                        } else {
                                            text_1 = (char *)&src + 3;
                                            LOW8(src) = (value_12 >> 12) | 0xE0;
                                            BYTE1(src) = (value_12 >> 6) & 0x3F | 0x80;
                                            BYTE2(src) = value_12 & 0x3F | 0x80;
                                        }
                                    } else {
                                        text_1 = (char *)&src + 2;
                                        LOW8(src) = (value_12 >> 6) | 0xC0;
                                        BYTE1(src) = value_12 & 0x3F | 0x80;
                                    }
                                } else {
                                    value_22 = value_26;
                                    LOW8(src) = value_12;
                                    text_1 = (char *)&src + 1;
                                }
                                value_5 = value_7 + 1;
                                value_23 = text_1 - (char *)p_src;
                                if (value_23 <= value_5 - value_22) {
                                    pointer_3 = pointer_2;
                                    pointer_6 = pointer_2;
                                    current_p_src = p_src;
                                    memcpy(pointer_3, p_src, value_23);
                                    p_src = current_p_src;
                                    pointer_2 = &pointer_6[value_23];
                                } else {
                                    value_5 = value_24;
                                    *pointer_2++ = 38;
                                }
                                value_3 = 0x1800004100000000LL;
                                goto LABEL_42;
                            }
                        }
                    }
                }
            LABEL_40:
                value_5 = value_24;
                *pointer_2 = 38;
            } else {
                *pointer_2 = value_4;
            }
            ++pointer_2;
        LABEL_42:
            value_2 = value_5;
        } while (value_5 < value_1);
    }
    return pointer_2 - (uint8 *)pointer_4;
}

// Finds an attribute in a tag and copies its decoded value.
int64 html_get_attribute(void *pointer_1, int64 arg_1, int64 text, int64 text_2, int64 arg_2) {
    uint64 value_1, value_2, value_3, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_18,
        value_19;
    uint64 value_20, value_22, value_23;
    int64 value_4, value_5, value_6, value_17, value_21, text_6, value_24;
    int value_14;
    char *text_1;
    char *text_3;
    char *text_4;
    char *text_5;

    value_1 = strlen((char *)text);
    if (arg_1) {
        value_24 = arg_2;
        text_6 = text_2;
        value_2 = value_1;
        text_1 = (char *)pointer_1 + 2;
        value_3 = 0;
        value_4 = 0x2000800100002600LL;
        value_5 = 0x100002600LL;
        value_6 = 0x800100002600LL;
        value_22 = value_1;
        while (2) {
            value_7 = value_3++;
            if (arg_1 > value_3)
                value_3 = arg_1;
            while (1) {
                value_8 = *((uint8 *)pointer_1 + value_7);
                if (value_8 > 0x2F || !_bittest64(&value_6, value_8))
                    break;
                if (++value_7 >= arg_1)
                    goto LABEL_8;
            }
            value_9 = value_7;
            if (value_7 < arg_1) {
                value_9 = value_7;
                while (1) {
                    value_10 = *((uint8 *)pointer_1 + value_9);
                    if (value_10 <= 0x3D) {
                        if (_bittest64(&value_4, value_10))
                            break;
                    }
                    if (arg_1 == ++value_9) {
                        value_9 = arg_1;
                        value_3 = arg_1;
                        goto LABEL_23;
                    }
                }
            }
            if (value_9 >= arg_1) {
                value_3 = value_9;
            } else {
                value_11 = value_9 + 2;
                text_3 = &text_1[value_9];
                value_3 = value_9;
                while (1) {
                    value_12 = *((uint8 *)pointer_1 + value_3);
                    if (value_12 > 0x3D)
                        break;
                    if (!_bittest64(&value_5, value_12)) {
                        if (value_12 != 61)
                            break;
                        value_15 = value_3 + 1;
                        if (value_3 + 1 >= arg_1) {
                        LABEL_44:
                            value_3 = value_15;
                            if (value_15 < arg_1) {
                                while (1) {
                                    value_20 = *((uint8 *)pointer_1 + value_3);
                                    if (value_20 <= 0x20) {
                                        if (_bittest64(&value_5, value_20))
                                            break;
                                    }
                                    if (arg_1 == ++value_3)
                                        goto LABEL_34;
                                }
                            }
                        LABEL_49:
                            text_4 = (char *)pointer_1 + value_15;
                            value_13 = value_3 - value_15;
                        } else {
                            while (1) {
                                value_16 = (uint8) * ((char *)pointer_1 + value_11 - 1);
                                if (value_16 > 0x27)
                                    goto LABEL_43;
                                if (!_bittest64(&value_5, value_16))
                                    break;
                                ++text_3;
                                if (value_11++ >= arg_1) {
                                    value_15 = arg_1;
                                LABEL_34:
                                    value_3 = arg_1;
                                    goto LABEL_49;
                                }
                            }
                            value_17 = 0x8400000000LL;
                            if (!_bittest64(&value_17, value_16)) {
                            LABEL_43:
                                value_15 = value_11 - 1;
                                goto LABEL_44;
                            }
                            value_18 = value_11;
                            if (value_11 < arg_1) {
                                value_18 = value_11;
                                while (*text_3 != (uint8)value_16) {
                                    ++value_18;
                                    ++text_3;
                                    if (value_18 >= arg_1) {
                                        value_18 = arg_1;
                                        break;
                                    }
                                }
                            }
                            value_19 = value_18;
                            text_4 = (char *)pointer_1 + value_11;
                            value_3 = value_18 + 1;
                            value_13 = value_19 - value_11;
                        }
                        goto LABEL_25;
                    }
                    ++value_3;
                    ++value_11;
                    ++text_3;
                    if (arg_1 == value_3) {
                        value_3 = arg_1;
                        break;
                    }
                }
            }
        LABEL_23:
            if (value_9 == value_7) {
            LABEL_8:
                ++value_3;
                goto LABEL_9;
            }
            text_4 = &byte_a816a4;
            value_13 = 0;
        LABEL_25:
            if (!(value_7 + value_2 - value_9)) {
                value_23 = value_13;
                text_5 = (char *)text_4;
                value_14 = strncasecmp((char *)pointer_1 + value_7, (char *)text, value_2);
                value_2 = value_22;
                value_4 = 0x2000800100002600LL;
                text_1 = (char *)pointer_1 + 2;
                if (!value_14) {
                    value_21 = value_24 - 1;
                    if (value_23 < value_24 - 1)
                        value_21 = value_23;
                    *(uint8 *)(text_6 + html_decode_entities(text_5, value_21, text_6)) = 0;
                    return 1;
                }
            }
        LABEL_9:
            if (value_3 < arg_1)
                continue;
            break;
        }
    }
    return 0;
}

// ============================================================================
//  Building The Text
// ============================================================================

// Adds text to the page, collapsing white space.
void html_add_text(int64 *pointer_1, int64 text, uint64 arg_1) {
    int64 text_2, value_1, value_4, value_13, value_15, value_16, value_17, value_18, value_20, value_23, value_28, value_31, value_32,
        value_35;
    int64 value_39;
    uint64 value_2, value_3, value_5, value_6, value_8, value_9, value_11, value_12, value_19, value_25, value_29, value_30, value_37,
        value_38;
    int value_7, value_14, value_22, value_34, value_36, value_43;
    bool value_10, value_26, value_27, value_41, value_42;
    uint32 value_21, value_33;
    int16 value_24, value_40;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;

    if (!*((uint32 *)pointer_1 + 3085)) {
        text_2 = text;
        if ((!*((uint32 *)pointer_1 + 3086) || *((uint32 *)pointer_1 + 3087)) && *((uint32 *)pointer_1 + 3084) == 0 && arg_1 != 0) {
            value_1 = 0x100003200LL;
            value_2 = 0;
            do {
                value_3 = AT(uint8, text_2, value_2);
                if (value_3 <= 0x20) {
                    if (_bittest64(&value_1, value_3)) {
                        if (*((uint32 *)pointer_1 + 3090)) {
                            if ((value_3 & 0x2E) == 0xC)
                                goto LABEL_58;
                            if (*((uint32 *)pointer_1 + 3081)) {
                                if (*((uint32 *)pointer_1 + 3084))
                                    goto LABEL_58;
                            } else {
                                if (*((uint32 *)pointer_1 + 3088)) {
                                    text_3 = (char *)*((uint64 *)&html_pointer_a36020 + *((int *)pointer_1 + 3088));
                                } else {
                                    text_3 = (char *)pointer_1 + 12364;
                                    if (!*((uint8 *)pointer_1 + 12364))
                                        text_3 = "` ";
                                }
                                value_12 = strlen(text_3);
                                value_1 = 0x100003200LL;
                                if (!*((uint32 *)pointer_1 + 3084)) {
                                    value_13 = *pointer_1;
                                    value_14 = value_12;
                                    value_15 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                    if (value_12 + value_15 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                                        text_4 = text_3;
                                        value_16 = *pointer_1;
                                        memcpy((void *)(value_13 + value_15), text_4, value_12);
                                        value_17 = (uint32)(*(uint32 *)((char *)0x30000LL + value_16) + value_14);
                                        value_1 = 0x100003200LL;
                                        *(uint32 *)((char *)0x30000LL + value_16) = value_17;
                                        AT(uint8, value_16, value_17) = 0;
                                    } else {
                                        AT(uint32, value_13, 370032) = 1;
                                        *((uint32 *)pointer_1 + 3084) = 1;
                                    }
                                }
                                text_2 = text;
                                *((uint8 *)pointer_1 + 12364) = 0;
                                *(int64 *)((char *)pointer_1 + 12324) = 1;
                                *((uint32 *)pointer_1 + 3083) = 0;
                                if (*((uint32 *)pointer_1 + 3084))
                                    goto LABEL_58;
                            }
                            value_18 = *pointer_1;
                            value_19 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                            if (value_19 >= 0x2FFA0)
                                goto LABEL_51;
                            AT(uint8, value_18, value_19) = 32;
                            goto LABEL_53;
                        }
                    LABEL_19:
                        if (*((uint32 *)pointer_1 + 3081))
                            *((uint32 *)pointer_1 + 3082) = 1;
                        goto LABEL_58;
                    }
                    if (value_3 == 10) {
                        if (*((uint32 *)pointer_1 + 3090)) {
                            if (*((uint32 *)pointer_1 + 3081)) {
                                html_apply_text_style(pointer_1, data_b05470);
                                if (!*((uint32 *)pointer_1 + 3084)) {
                                    value_4 = *pointer_1;
                                    value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                    if (value_5 < 0x2FFA0) {
                                        AT(uint8, value_4, value_5) = 10;
                                        value_21 = *(uint32 *)((char *)0x30000LL + value_4) + 1;
                                        *(uint32 *)((char *)0x30000LL + value_4) = value_21;
                                        AT(uint8, value_4, value_21) = 0;
                                    } else {
                                        AT(uint32, value_4, 370032) = 1;
                                        *((uint32 *)pointer_1 + 3084) = 1;
                                    }
                                }
                                value_1 = 0x100003200LL;
                                *((uint32 *)pointer_1 + 3081) = 0;
                                *((uint32 *)pointer_1 + 3083) = 0;
                            }
                            *((uint32 *)pointer_1 + 3082) = 0;
                            goto LABEL_58;
                        }
                        goto LABEL_19;
                    }
                }
                if ((uint8)value_3 < 0x20u || (uint32)value_3 == 127)
                    goto LABEL_58;
                if ((uint32)value_3 != 194) {
                    if ((uint8)value_3 >= 0xF0u) {
                        value_8 = value_2 + 1;
                        value_9 = value_8;
                        if (arg_1 > value_8)
                            value_9 = arg_1;
                        value_6 = value_9 - 1;
                        while (value_8 < arg_1) {
                            value_10 = AT(uint8, text_2, value_8) < 0xC0;
                            value_11 = ++value_8;
                            if (!value_10) {
                                value_6 = value_11 - 2;
                                goto LABEL_59;
                            }
                        }
                        goto LABEL_59;
                    }
                    if ((uint32)value_3 == 239) {
                        value_6 = value_2 + 2;
                        if (value_2 + 2 < arg_1) {
                            value_22 = *(uint8 *)(text_2 + value_2 + 1);
                            if (value_22 == 187) {
                                if (AT(uint8, text_2, value_6) == 0xBF)
                                    goto LABEL_59;
                            } else if (value_22 == 184 && AT(char, text_2, value_6) < -112) {
                                goto LABEL_59;
                            }
                        }
                    } else if ((uint32)value_3 == 226) {
                        value_6 = value_2 + 2;
                        if (value_2 + 2 < arg_1 && __OFSUB__(0, *(uint8 *)(text_2 + value_2 + 1)) &&
                            (uint8)(AT(uint8, text_2, value_6) + 117) < 5u)
                            goto LABEL_59;
                    }
                LABEL_67:
                    if (*((uint32 *)pointer_1 + 3081)) {
                        if (*((uint32 *)pointer_1 + 3082)) {
                            value_23 = *(int64 *)((char *)pointer_1 + 12316);
                            value_24 = -1;
                            if (*((uint16 *)pointer_1 + 6154) == (uint16)value_23)
                                value_24 = *(int64 *)((char *)pointer_1 + 12316);
                            value_25 = HIGH32(*(uint64 *)((char *)pointer_1 + 12316));
                            value_40 = value_24;
                            value_26 = 0;
                            if (*((uint32 *)pointer_1 + 3078) != (uint32)value_25)
                                LOW32(value_25) = 0;
                            value_43 = value_25;
                            if ((value_23 & 0xFF0000) != 0)
                                value_26 = *((uint8 *)pointer_1 + 12310) != 0;
                            value_41 = value_26;
                            if (BYTE3(value_23))
                                value_27 = *((uint8 *)pointer_1 + 12311) != 0;
                            else
                                value_27 = 0;
                            value_42 = value_27;
                            html_apply_text_style(pointer_1, &value_40);
                            if (!*((uint32 *)pointer_1 + 3084)) {
                                value_28 = *pointer_1;
                                value_29 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                if (value_29 < 0x2FFA0) {
                                    AT(uint8, value_28, value_29) = 32;
                                    value_33 = *(uint32 *)((char *)0x30000LL + value_28) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_28) = value_33;
                                    AT(uint8, value_28, value_33) = 0;
                                } else {
                                    AT(uint32, value_28, 370032) = 1;
                                    *((uint32 *)pointer_1 + 3084) = 1;
                                }
                            }
                            *((uint32 *)pointer_1 + 3082) = 0;
                        }
                    } else {
                        if (*((uint32 *)pointer_1 + 3088)) {
                            text_5 = (char *)*((uint64 *)&html_pointer_a36020 + *((int *)pointer_1 + 3088));
                        } else {
                            text_5 = (char *)pointer_1 + 12364;
                            if (!*((uint8 *)pointer_1 + 12364)) {
                                text_5 = "` ";
                                if (!*((uint32 *)pointer_1 + 3090)) {
                                    text_5 = "> ";
                                    if (!*((uint32 *)pointer_1 + 3089))
                                        text_5 = &byte_a816a4;
                                }
                            }
                        }
                        value_30 = strlen(text_5);
                        if (!*((uint32 *)pointer_1 + 3084)) {
                            value_31 = *pointer_1;
                            value_32 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                            if (value_30 + value_32 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                                text_6 = text_5;
                                value_39 = *pointer_1;
                                value_34 = value_30;
                                memcpy((void *)(value_31 + value_32), text_6, value_30);
                                value_35 = (uint32)(*(uint32 *)((char *)0x30000LL + value_39) + value_34);
                                *(uint32 *)((char *)0x30000LL + value_39) = value_35;
                                AT(uint8, value_39, value_35) = 0;
                            } else {
                                AT(uint32, value_31, 370032) = 1;
                                *((uint32 *)pointer_1 + 3084) = 1;
                            }
                        }
                        text_2 = text;
                        *((uint8 *)pointer_1 + 12364) = 0;
                        *(int64 *)((char *)pointer_1 + 12324) = 1;
                        *((uint32 *)pointer_1 + 3083) = 0;
                    }
                    html_apply_text_style(pointer_1, (int16 *)pointer_1 + 6154);
                    value_18 = *pointer_1;
                    value_36 = *((uint32 *)pointer_1 + 3084);
                    if ((uint32)value_3 == 123) {
                        value_1 = 0x100003200LL;
                        if (value_36)
                            goto LABEL_58;
                        value_37 = *(uint32 *)((char *)0x30000LL + value_18);
                        if (value_37 < 0x2FF9E) {
                            *(uint8 *)(value_18 + value_37 + 2) = 125;
                            AT(uint16, value_18, value_37) = 31611;
                            value_20 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + 3);
                        LABEL_54:
                            *(uint32 *)((char *)0x30000LL + value_18) = value_20;
                            AT(uint8, value_18, value_20) = 0;
                        LABEL_58:
                            value_6 = value_2;
                            goto LABEL_59;
                        }
                    LABEL_51:
                        AT(uint32, value_18, 370032) = 1;
                        *((uint32 *)pointer_1 + 3084) = 1;
                        goto LABEL_58;
                    }
                    value_1 = 0x100003200LL;
                    if (value_36)
                        goto LABEL_58;
                    value_38 = *(uint32 *)((char *)0x30000LL + value_18);
                    if (value_38 >= 0x2FFA0)
                        goto LABEL_51;
                    AT(uint8, value_18, value_38) = AT(uint8, text_2, value_2);
                    value_1 = 0x100003200LL;
                LABEL_53:
                    value_20 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + 1);
                    goto LABEL_54;
                }
                value_6 = value_2 + 1;
                if (value_2 + 1 >= arg_1)
                    goto LABEL_67;
                value_7 = AT(uint8, text_2, value_6);
                if (value_7 != 173) {
                    if (value_7 == 160) {
                        if (*((uint32 *)pointer_1 + 3081))
                            *((uint32 *)pointer_1 + 3082) = 1;
                        goto LABEL_59;
                    }
                    goto LABEL_67;
                }
            LABEL_59:
                value_2 = value_6 + 1;
            } while (value_6 + 1 < arg_1);
        }
    }
}

// Pops the top open element and restores the style from before it.
char html_close_element(void) {
    int current_html_stack_depth;
    int64 value_1, value_2, value_5, value_8;
    char value_3, value_4;
    uint64 value_6;
    uint32 value_7, value_9;
    int64 *pointer_1;
    uint8 *pointer_2;

    current_html_stack_depth = html_stack_depth;
    value_1 = --html_stack_depth;
    pointer_1 = &html_element_stack[4 * value_1 + 2];
    html_hidden_depth -= BYTE4(html_element_stack[4 * value_1 + 3]);
    html_preformatted_depth -= BYTE5(html_element_stack[4 * value_1 + 3]);
    html_list_depths =
        v_psubd((Vec128)(uint64)html_list_depths, v_pmovzxbd((Vec128) * (uint16 *)((char *)&html_element_stack[4 * value_1 + 3] + 7)))
            .m128i_u64[0];
    LOW8(value_2) = BYTE6(html_element_stack[4 * value_1 + 3]);
    if ((uint8)value_2)
        html_int_40ad148 = 0;
    html_current_style = html_element_stack[4 * value_1 + 5];
    value_3 = *(uint8 *)pointer_1;
    if (*(uint8 *)pointer_1 == 108 && BYTE1(html_element_stack[4 * value_1 + 2]) == 105 && !BYTE2(html_element_stack[4 * value_1 + 2]))
        html_list_marker_text[0] = 0;
    if (BYTE2(html_element_stack[4 * value_1 + 4])) {
        value_4 = 1;
        if ((uint8)value_2 || value_3 == 112 && !BYTE1(html_element_stack[4 * value_1 + 2]) ||
            !(uint32)strcmp(&html_element_stack[4 * value_1 + 2], "table"))
            goto LABEL_9;
        if (BYTE1(html_element_stack[4 * value_1 + 4])) {
            if (current_html_stack_depth < 2) {
            LABEL_9:
                if ((uint32)html_pending_break) {
                    html_apply_text_style(html_element_stack, &data_b05470);
                    if (!has_html_pending_space) {
                        value_5 = html_element_stack[0];
                        value_6 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                        if (value_6 < 0x2FFA0) {
                            *(uint8 *)(html_element_stack[0] + value_6) = 10;
                            value_7 = *(uint32 *)((char *)0x30000LL + value_5) + 1;
                            *(uint32 *)((char *)0x30000LL + value_5) = value_7;
                            AT(uint8, value_5, value_7) = 0;
                        } else {
                            *(uint32 *)(html_element_stack[0] + 370032) = 1;
                            has_html_pending_space = 1;
                        }
                    }
                    LOW8(value_2) = 1;
                    LOW32(html_pending_break) = 0;
                    html_line_width = 0;
                } else {
                    LOW8(value_2) = html_line_width == 0;
                }
                if (((uint8)value_2 & (uint8)value_4) == 1) {
                    value_2 = html_element_stack[0];
                    value_8 = *(uint32 *)((char *)0x30000LL + html_element_stack[0]);
                    if (*(uint32 *)((char *)0x30000LL + html_element_stack[0])) {
                        if (!has_html_pending_space) {
                            if ((uint32)value_8 < 0x2FFA0) {
                                *(uint8 *)(html_element_stack[0] + value_8) = 10;
                                value_9 = *(uint32 *)((char *)0x30000LL + value_2) + 1;
                                *(uint32 *)((char *)0x30000LL + value_2) = value_9;
                                AT(uint8, value_2, value_9) = 0;
                            } else {
                                *(uint32 *)(html_element_stack[0] + 370032) = 1;
                                has_html_pending_space = 1;
                            }
                        }
                        html_line_width = 1;
                    }
                }
                HIGH32(html_pending_break) = 0;
                return value_2;
            }
            pointer_2 = (char *)&html_element_stack[4 * (uint32)value_1 - 1] - 6;
            while (*(pointer_2 - 2) != 108 || *(pointer_2 - 1) != 105 || *pointer_2) {
                LOW32(value_1) = value_1 - 1;
                pointer_2 -= 32;
                if ((int)value_1 <= 0)
                    goto LABEL_9;
            }
        }
        value_4 = 0;
        goto LABEL_9;
    }
    return value_2;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Works out the text encoding of a downloaded page.
int64 detect_page_charset_b3100(const void *pointer_1, uint64 arg_1) {
    int64 sys_strcasestr_2, sys_strcasestr_3, value_5, value_6, result, value_10;
    uint64 value_1, value_2, value_3, value_4, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    int value_7;
    bool value_8;
    Vec256 dest, vector_14, vector_15, vector_16;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 buffer_1[4016];

    memset(&vector_16, 0, sizeof(vector_16));
    sys_strcasestr_2 = sys_strcasestr(&web_content_type_v1003, "charset=");
    value_9 = arg_1;
    value_10 = (int64)pointer_1;
    if (sys_strcasestr_2)
        goto LABEL_256;
    value_1 = 4096;
    if (arg_1 < 0x1000)
        value_1 = arg_1;
    memcpy(&dest, pointer_1, value_1);
    *((uint8 *)dest.m256_f32 + value_1) = 0;
    if (arg_1) {
        if (arg_1 < 0x10) {
            value_2 = 0;
            do {
            LABEL_249:
                if (!*((uint8 *)dest.m256_f32 + value_2))
                    *((uint8 *)dest.m256_f32 + value_2) = 32;
                ++value_2;
            LABEL_252:;
            } while (value_1 != value_2);
            goto LABEL_253;
        }
        if (arg_1 < 0x80) {
            value_2 = 0;
            goto LABEL_215;
        }
        value_3 = 0;
        value_2 = value_1 & 0x1F80;
        do {
            vector_2 = *(Vec128 *)&dest.m256_f32[value_3 / 4 + 4];
            vector_1 = *(Vec128 *)&dest.m256_f32[value_3 / 4];
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(dest.m256_f32[value_3 / 4]) = 32;
                BYTE2(dest.m256_f32[value_3 / 4]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4]) = 32;
                LOW8(dest.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[9] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 2]) = 32;
            vector_4 = *(Vec128 *)&vector_14.m256_f32[value_3 / 4 + 4];
            vector_3 = *(Vec128 *)&vector_14.m256_f32[value_3 / 4];
            vector_6 = *(Vec128 *)&vector_15.m256_f32[value_3 / 4 + 4];
            vector_5 = *(Vec128 *)&vector_15.m256_f32[value_3 / 4];
            vector_8 = *(Vec128 *)&buffer_1[value_3 + 16];
            vector_7 = *(Vec128 *)&buffer_1[value_3];
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[10] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_1, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(dest.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(dest.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_9 = v_pcmpeqb(vector_2, (Vec128)0LL);
            if ((vector_9.m128i_i8[0] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[1] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[2] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[3] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_9.m128i_i8[4] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[5] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[6] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[7] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_9.m128i_i8[8] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[9] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[10] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[11] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_9.m128i_i8[12] & 1) != 0)
                LOW8(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[13] & 1) != 0)
                BYTE1(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[14] & 1) != 0)
                BYTE2(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_9.m128i_i8[15] & 1) != 0)
                HIGH8(dest.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(vector_14.m256_f32[value_3 / 4]) = 32;
                BYTE2(vector_14.m256_f32[value_3 / 4]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4]) = 32;
                LOW8(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                BYTE1(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
                BYTE2(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_3, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(vector_14.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_10 = v_pcmpeqb(vector_4, (Vec128)0LL);
            if ((vector_10.m128i_i8[0] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[1] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[2] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[3] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_10.m128i_i8[4] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[5] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[6] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[7] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_10.m128i_i8[8] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[9] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[10] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[11] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_10.m128i_i8[12] & 1) != 0)
                LOW8(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[13] & 1) != 0)
                BYTE1(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[14] & 1) != 0)
                BYTE2(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_10.m128i_i8[15] & 1) != 0)
                HIGH8(vector_14.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                BYTE1(vector_15.m256_f32[value_3 / 4]) = 32;
                BYTE2(vector_15.m256_f32[value_3 / 4]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4]) = 32;
                LOW8(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                BYTE2(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 1]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                BYTE1(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
                BYTE2(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 2]) = 32;
            }
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            if ((v_pcmpeqb(vector_5, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                BYTE2(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
                HIGH8(vector_15.m256_f32[value_3 / 4 + 3]) = 32;
            }
            vector_11 = v_pcmpeqb(vector_6, (Vec128)0LL);
            if ((vector_11.m128i_i8[0] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[1] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[2] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[3] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 4]) = 32;
            if ((vector_11.m128i_i8[4] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[5] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[6] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[7] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 5]) = 32;
            if ((vector_11.m128i_i8[8] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[9] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[10] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[11] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 6]) = 32;
            if ((vector_11.m128i_i8[12] & 1) != 0)
                LOW8(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[13] & 1) != 0)
                BYTE1(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[14] & 1) != 0)
                BYTE2(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((vector_11.m128i_i8[15] & 1) != 0)
                HIGH8(vector_15.m256_f32[value_3 / 4 + 7]) = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_u8[0] & 1) != 0)
                buffer_1[value_3] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[1] & 1) != 0) {
                buffer_1[value_3 + 1] = 32;
                buffer_1[value_3 + 2] = 32;
                buffer_1[value_3 + 3] = 32;
                buffer_1[value_3 + 4] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[5] & 1) != 0)
                buffer_1[value_3 + 5] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[6] & 1) != 0) {
                buffer_1[value_3 + 6] = 32;
                buffer_1[value_3 + 7] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[8] & 1) != 0)
                buffer_1[value_3 + 8] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[9] & 1) != 0) {
                buffer_1[value_3 + 9] = 32;
                buffer_1[value_3 + 10] = 32;
                buffer_1[value_3 + 11] = 32;
            }
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[12] & 1) != 0)
                buffer_1[value_3 + 12] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[13] & 1) != 0)
                buffer_1[value_3 + 13] = 32;
            if ((v_pcmpeqb(vector_7, (Vec128)0LL).m128i_i8[14] & 1) != 0) {
                buffer_1[value_3 + 14] = 32;
                buffer_1[value_3 + 15] = 32;
            }
            vector_12 = v_pcmpeqb(vector_8, (Vec128)0LL);
            if ((vector_12.m128i_i8[0] & 1) != 0)
                buffer_1[value_3 + 16] = 32;
            if ((vector_12.m128i_i8[1] & 1) != 0)
                buffer_1[value_3 + 17] = 32;
            if ((vector_12.m128i_i8[2] & 1) != 0)
                buffer_1[value_3 + 18] = 32;
            if ((vector_12.m128i_i8[3] & 1) != 0)
                buffer_1[value_3 + 19] = 32;
            if ((vector_12.m128i_i8[4] & 1) != 0)
                buffer_1[value_3 + 20] = 32;
            if ((vector_12.m128i_i8[5] & 1) != 0)
                buffer_1[value_3 + 21] = 32;
            if ((vector_12.m128i_i8[6] & 1) != 0)
                buffer_1[value_3 + 22] = 32;
            if ((vector_12.m128i_i8[7] & 1) != 0)
                buffer_1[value_3 + 23] = 32;
            if ((vector_12.m128i_i8[8] & 1) != 0)
                buffer_1[value_3 + 24] = 32;
            if ((vector_12.m128i_i8[9] & 1) != 0)
                buffer_1[value_3 + 25] = 32;
            if ((vector_12.m128i_i8[10] & 1) != 0)
                buffer_1[value_3 + 26] = 32;
            if ((vector_12.m128i_i8[11] & 1) != 0)
                buffer_1[value_3 + 27] = 32;
            if ((vector_12.m128i_i8[12] & 1) != 0)
                buffer_1[value_3 + 28] = 32;
            if ((vector_12.m128i_i8[13] & 1) != 0)
                buffer_1[value_3 + 29] = 32;
            if ((vector_12.m128i_i8[14] & 1) != 0)
                buffer_1[value_3 + 30] = 32;
            if ((vector_12.m128i_i8[15] & 1) != 0)
                buffer_1[value_3 + 31] = 32;
            value_3 += 128LL;
        } while (value_2 != value_3);
        if (value_1 != value_2) {
            if ((value_1 & 0x70) == 0)
                goto LABEL_249;
        LABEL_215:
            value_4 = value_2;
            value_2 = value_1 & 0x1FF0;
            do {
                vector_13 = v_pcmpeqb((Vec128)0LL, *(Vec128 *)((char *)dest.m256_f32 + value_4));
                if ((vector_13.m128i_i8[0] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4) = 32;
                if ((vector_13.m128i_i8[1] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[2] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[3] & 1) != 0)
                    *((uint8 *)dest.m256_f32 + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[4] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4) = 32;
                if ((vector_13.m128i_i8[5] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[6] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[7] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[1] + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[8] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4) = 32;
                if ((vector_13.m128i_i8[9] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[10] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[11] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[2] + value_4 + 3) = 32;
                if ((vector_13.m128i_i8[12] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4) = 32;
                if ((vector_13.m128i_i8[13] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 1) = 32;
                if ((vector_13.m128i_i8[14] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 2) = 32;
                if ((vector_13.m128i_i8[15] & 1) != 0)
                    *((uint8 *)&dest.m256_f32[3] + value_4 + 3) = 32;
                value_4 += 16LL;
            } while (value_2 != value_4);
            goto LABEL_252;
        }
    }
LABEL_253:
    sys_strcasestr_3 = sys_strcasestr((char *)&dest, "charset=");
    if (!pointer_1 || !sys_strcasestr_3)
        goto LABEL_262;
    sys_strcasestr_2 = value_10 + sys_strcasestr_3 - (uint64)&dest;
LABEL_256:
    value_5 = 0;
    value_6 = sys_strcasestr_2 + ((AT(uint8, sys_strcasestr_2, 8) == 34) | (uint8)(AT(uint8, sys_strcasestr_2, 8) == 39)) + 8;
    do {
        value_7 = AT(uint8, value_6, value_5);
        if (!AT(uint8, value_6, value_5) || !isalnum(AT(uint8, value_6, value_5)) && value_7 != 95 && value_7 != 45)
            break;
        *((uint8 *)vector_16.m256_f32 + value_5) = tolower(value_7);
        *((uint8 *)vector_16.m256_f32 + ++value_5) = 0;
    } while (value_5 != 31);
LABEL_262:
    text_1 = strstr((char *)&vector_16, "1250");
    result = 2;
    if (!text_1) {
        text_2 = strstr((char *)&vector_16, "8859-2");
        result = 3;
        if (!text_2) {
            if (strstr((char *)&vector_16, "8859_2") ||
                !(LOW32(vector_16.m256_f32[0]) ^ 0x6974616C | *(uint32 *)((char *)vector_16.m256_f32 + 3) ^ 0x326E69)) {
                return 3;
            } else {
                result = 3;
                if (LOW16(vector_16.m256_f32[0]) ^ 0x326C | BYTE2(vector_16.m256_f32[0])) {
                    text_3 = strstr((char *)&vector_16, "1252");
                    result = 1;
                    if (!text_3) {
                        if (strstr((char *)&vector_16, "8859-1") || strstr((char *)&vector_16, "8859_1") ||
                            strstr((char *)&vector_16, "latin1")) {
                            return 1;
                        } else {
                            value_8 = strstr((char *)&vector_16, "ascii") == 0;
                            result = 1;
                            if (value_8) {
                                text_4 = strstr((char *)&vector_16, "utf");
                                result = 0;
                                if (!text_4)
                                    return (uint32)is_valid_utf8_b8a80(value_10, value_9) ^ 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Converts single byte code page text to UTF-8.
uint8 *convert_codepage_to_utf8_b4010(void *pointer_1, int64 arg_1, int64 detect_page_charset_2, int64 arg_2) {
    int64 value_1;
    char value_2;
    uint32 value_3;
    uint8 *pointer_2;

    pointer_2 = (uint8 *)arg_2;
    if (arg_1) {
        value_1 = 0;
        pointer_2 = (uint8 *)arg_2;
        do {
            value_2 = *((uint8 *)pointer_1 + value_1);
            if (value_2) {
                if (value_2 < 0 && (uint32)detect_page_charset_2 != 0) {
                    value_3 = *(uint16 *)(data_a394d0[(uint32)detect_page_charset_2] + 2LL * (*((uint8 *)pointer_1 + value_1) & 0x7F));
                    if ((uint16)value_3 > 0x7Fu) {
                        if ((uint16)value_3 > 0x7FFu) {
                            *pointer_2 = ((uint16)value_3 >> 12) | 0xE0;
                            pointer_2[1] = ((uint16)value_3 >> 6) & 0x3F | 0x80;
                            pointer_2[2] = value_3 & 0x3F | 0x80;
                            pointer_2 += 3;
                        } else {
                            *pointer_2 = (value_3 >> 6) | 0xC0;
                            pointer_2[1] = value_3 & 0x3F | 0x80;
                            pointer_2 += 2;
                        }
                        goto LABEL_5;
                    }
                    *pointer_2 = value_3;
                } else {
                    *pointer_2 = value_2;
                }
            } else {
                *pointer_2 = 32;
            }
            ++pointer_2;
        LABEL_5:
            ++value_1;
        } while (arg_1 != value_1);
    }
    *pointer_2 = 0;
    return &pointer_2[-arg_2];
}

// Parses HTML tags and builds the page text, links and pictures.
int64 layout_html_page_b4250(char *s1, int64 arg_1, int arg_2) {
    uint64 value_1, value_3, value_5, html_decode_entities_2, value_6, value_18, value_21, value_22, value_23, value_24, value_25,
        html_decode_entities_3, value_26, value_27;
    uint64 value_28, value_30, value_36, value_38, value_40, value_43, value_44, value_51, value_55, value_57, value_76, value_79, value_81,
        value_82;
    uint64 value_86, value_91, value_92, value_93;
    int value_2, value_4, value_7, value_8, value_15, current_html_stack_depth_v1003, current_html_stack_depth_v1003_2,
        current_html_stack_depth_v1003_3, strcmp_2, value_32, value_33, value_41, value_45, value_47;
    int current_html_stack_depth_v1003_4, value_49, current_html_stack_depth_v1003_5, attribute_b9d70, value_63, strcasecmp_3, value_70,
        value_72, value_78, css_parse_color_2, current_html_hidden_depth_v1003, current_html_skip_tag_v1003,
        current_html_preformatted_depth_v1003, value_83;
    int value_84;
    char value_9, value_13, value_14, value_34, value_52, value_64;
    int64 value_10, value_11, value_12, value_17, value_20, value_29, value_35, value_37, value_39, value_46,
        current_html_current_style_v1003, value_48, value_50, value_54;
    int64 value_59, value_60, value_62, sys_strcasestr_2, sys_strcasestr_3, sys_strcasestr_4, value_65, value_66, sys_strcasestr_5,
        value_73, value_74, value_77, value_80, value_85;
    int64 result, value_88, value_89, value_90;
    bool value_16, value_19, value_53, value_56;
    uint32 value_31, value_42, value_58, value_61, value_67, value_68, value_69, value_87;
    BOOL strcasecmp_2;
    uint8 value_71;
    int16 value_75;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, src, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27;
    Vec256 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 *pointer_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint8 *pointer_4;
    uint8 *pointer_5;
    char *text_8;
    char *text_9;
    uint8 *pointer_6;
    char *text_10;
    char **pointer_7;
    char *text_11;
    uint32 *pointer_8;
    char *i;
    Vec256 *sys_strcasestr_6;
    char *j;
    uint32 *pointer_9;
    char buffer_1[2048];
    char buffer_2[1024];
    char s[32];
    char nptr[16];
    char buffer_3[16];
    char *text_12;
    uint8 s2[44];

    value_1 = arg_1;
    memset(html_element_stack_v1003, 0, 0x3060u);
    is_web_page_truncated_v1003 = 0;
    web_page_text_length_v1003 = 0;
    *(uint32 *)web_page_line_count_v1003 = 0;
    LOW32(web_page_link_count_v1003) = 0;
    LOW32(web_page_item_count_v1003) = 0;
    HIGH32(web_page_item_count_v1003) = arg_2;
    web_page_title_v1003 = 0;
    web_page_output_v1003[0] = 0;
    snprintf(web_page_address_text_v1003, 0x400u, "%s", web_final_url_v1003);
    html_element_stack_v1003[0] = (int64)web_page_output_v1003;
    html_current_text_v1003 = web_page_address_text_v1003;
    html_long_4e83644 = 0xFFFF;
    html_current_style_v1003 = 0xFFFF;
    if (arg_2) {
        value_2 = 1;
        if (!sys_strcasestr(s1, "<main") && !sys_strcasestr(s1, "role=\"main\""))
            value_2 = 2 * (sys_strcasestr(s1, "<article") != 0);
        html_skip_tag_v1003 = value_2;
    }
    if (!arg_1 || has_html_pending_space_v1003)
        goto LABEL_395;
    value_3 = 0;
    value_92 = arg_1;
    value_90 = -arg_1;
    do {
        if (s1[value_3] != 60) {
            pointer_2 = memchr(&s1[value_3], 60, value_1 - value_3);
            value_5 = (uint8 *)(pointer_2) - (uint8 *)(s1);
            if (!pointer_2)
                value_5 = value_1;
            html_decode_entities_2 = html_decode_entities_b9780(&s1[value_3], value_5 - value_3, (int64)&s1[value_3]);
            html_add_text_b8b30(html_element_stack_v1003, (int64)&s1[value_3], html_decode_entities_2);
            value_3 = value_5;
            continue;
        }
        if (!strncmp(&s1[value_3], "<!--", 4u)) {
            pointer_1 = strstr(&s1[value_3 + 4], "-->");
            value_3 = (uint8 *)(pointer_1) - (uint8 *)(s1) + 3;
        LABEL_18:
            if (!pointer_1)
                value_3 = value_1;
            continue;
        }
        value_4 = (uint8)s1[value_3 + 1];
        if (value_4 == 63 || value_4 == 33) {
            value_1 = value_92;
            pointer_1 = memchr(&s1[value_3], 62, value_92 - value_3);
            value_3 = (uint8 *)(pointer_1) - (uint8 *)(s1) + 1;
            goto LABEL_18;
        }
        value_6 = ++value_3 + ((uint8)value_4 == 47);
        if (!isalpha((uint8)s1[value_6])) {
            text = "<";
            goto LABEL_33;
        }
        if (value_6 >= value_92) {
            value_11 = 0;
        } else {
            value_7 = 0;
            while (1) {
                value_8 = (uint8)s1[value_6];
                if (!isalnum(value_8) && value_8 != 58 && value_8 != 45)
                    break;
                if (value_7 <= 10) {
                    value_9 = tolower(value_8);
                    value_10 = value_7++;
                    s2[value_10] = value_9;
                }
                if (++value_6 >= value_92) {
                    value_6 = value_92;
                    break;
                }
            }
            value_11 = value_7;
        }
        value_3 = value_92;
        s2[value_11] = 0;
        if (value_3 <= value_6) {
        LABEL_51:
            value_16 = 0;
            value_12 = 0;
            if ((uint8)value_4 != 47)
                goto LABEL_66;
            goto LABEL_52;
        }
        text_1 = &s1[value_6];
        value_12 = 0;
        value_13 = 0;
        while (1) {
            value_14 = text_1[value_12];
            if (value_13) {
                value_19 = value_14 == value_13;
                value_14 = value_13;
                if (value_19)
                    value_14 = 0;
                goto LABEL_41;
            }
            if (value_14 == 34 || value_14 == 39) {
                value_15 = (uint8)text_1[value_12 - 1];
                if (value_15 == 61 || value_15 == 32)
                    goto LABEL_41;
                goto LABEL_49;
            }
            if (value_14 == 62)
                break;
        LABEL_49:
            value_14 = 0;
        LABEL_41:
            ++value_12;
            value_13 = value_14;
            if (!(value_12 + value_6 + value_90)) {
                value_3 = value_92;
                value_12 = value_92 - value_6;
                if (value_92 != value_6) {
                    value_19 = s1[value_92 - 1] == 47;
                    goto LABEL_65;
                }
                goto LABEL_51;
            }
        }
        value_3 = value_6 + value_12 + 1;
        if (!value_12)
            goto LABEL_51;
        value_19 = s1[value_6 - 1 + value_12] == 47;
    LABEL_65:
        value_16 = value_19;
        if ((uint8)value_4 != 47) {
        LABEL_66:
            value_20 = value_92;
            if (*(uint32 *)s2 ^ 0x6C746974 | *(uint16 *)&s2[4] ^ 0x65 && *(uint32 *)s2 ^ 0x69726373 | *(uint32 *)&s2[3] ^ 0x747069 &&
                *(uint32 *)s2 ^ 0x6C797473 | *(uint16 *)&s2[4] ^ 0x65 && *(uint64 *)s2 ^ 0x6165726174786574LL | s2[8] &&
                *(uint32 *)s2 != 7368056) {
                LOW32(text_12) = value_16;
                value_93 = strlen(s2);
                text_3 = strstr("area base br col embed hr img input link meta param source track wbr", s2);
                if (text_3) {
                    do {
                        if ((text_3 == "area base br col embed hr img input link meta param source track wbr" || *(text_3 - 1) == 32) &&
                            (text_3[value_93] & 0xDF) == 0) {
                            value_32 = 1;
                            goto LABEL_121;
                        }
                        text_3 = strstr(&text_3[value_93], s2);
                    } while (text_3);
                    value_32 = 0;
                LABEL_121:
                    LOW32(text_12) = value_32 | (uint32)text_12;
                }
                text_4 = strstr("address article aside blockquote caption center dd details dialog div dl dt fieldset figcaption figure "
                                "footer form h1 h2 h3 h4 h5 h6 header hgro"
                                "up hr legend li main menu nav ol p pre section summary table tbody tfoot thead tr ul",
                                s2);
                LOW8(value_33) = 1;
                LOW32(value_91) = value_33;
                while (text_4) {
                    if ((text_4 == "address article aside blockquote caption center dd details dialog div dl dt fieldset figcaption figure "
                                   "footer form h1 h2 h3 h4 h5 h6 head"
                                   "er hgroup hr legend li main menu nav ol p pre section summary table tbody tfoot thead tr ul" ||
                         *(text_4 - 1) == 32) &&
                        (text_4[value_93] & 0xDF) == 0) {
                        LOW8(text_4) = 1;
                        LOW32(value_91) = 0;
                        LOW32(value_93) = (uint32)text_4;
                        goto LABEL_131;
                    }
                    text_4 = strstr(&text_4[value_93], s2);
                }
                LOW32(value_93) = 0;
            LABEL_131:
                text_5 = &s1[value_6];
                if (!(*(uint32 *)s2 ^ 0x65736162 | s2[4]) && (uint32)html_get_attribute_b9d70(text_5, value_12, "href", buffer_1, 2048) &&
                    !(uint32)((int64 (*)())resolve_link_url_b83e0)(html_current_text_v1003)) {
                    snprintf((char *)(html_element_stack_v1003[0] + 369008), 0x400u, "%s", buffer_2);
                    html_current_text_v1003 = (char *)(html_element_stack_v1003[0] + 369008);
                }
                if (*(uint32 *)s2 != 6778217) {
                    value_34 = s2[0];
                    switch (__ROR1__(s2[0] - 98, 1)) {
                    case 0:
                        if (s2[1] != 114 || s2[2])
                            goto LABEL_205;
                        if (html_hidden_depth_v1003 || html_skip_tag_v1003 && !html_preformatted_depth_v1003)
                            goto LABEL_57;
                        if (!(uint32)html_pending_break_v1003) {
                            if (html_line_width_v1003)
                                goto LABEL_285;
                            value_65 = html_element_stack_v1003[0];
                            value_66 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                            if (!*(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]))
                                goto LABEL_285;
                            if (has_html_pending_space_v1003)
                                goto LABEL_284;
                            if ((uint32)value_66 >= 0x2FFA0)
                                goto LABEL_283;
                            goto LABEL_273;
                        }
                        html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
                        if (!has_html_pending_space_v1003) {
                            value_35 = html_element_stack_v1003[0];
                            value_36 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                            if (value_36 < 0x2FFA0) {
                                *(uint8 *)(html_element_stack_v1003[0] + value_36) = 10;
                                value_68 = *(uint32 *)((char *)0x30000LL + value_35) + 1;
                                *(uint32 *)((char *)0x30000LL + value_35) = value_68;
                                AT(uint8, value_35, value_68) = 0;
                            } else {
                                *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                                has_html_pending_space_v1003 = 1;
                            }
                        }
                        value_1 = value_92;
                        html_pending_break_v1003 = 0;
                        html_line_width_v1003 = 0;
                        continue;
                    case 3:
                        if (s2[1] != 114 || s2[2])
                            goto LABEL_205;
                        if (html_hidden_depth_v1003 || html_skip_tag_v1003 && !html_preformatted_depth_v1003)
                            goto LABEL_57;
                        if ((uint32)html_pending_break_v1003) {
                            html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
                            if (!has_html_pending_space_v1003) {
                                value_50 = html_element_stack_v1003[0];
                                value_51 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                                if (value_51 < 0x2FFA0) {
                                    *(uint8 *)(html_element_stack_v1003[0] + value_51) = 10;
                                    value_69 = *(uint32 *)((char *)0x30000LL + value_50) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_50) = value_69;
                                    AT(uint8, value_50, value_69) = 0;
                                } else {
                                    *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                                    has_html_pending_space_v1003 = 1;
                                }
                            }
                            LOW32(html_pending_break_v1003) = 0;
                            html_line_width_v1003 = 0;
                        } else if (html_line_width_v1003) {
                            goto LABEL_285;
                        }
                        value_65 = html_element_stack_v1003[0];
                        value_66 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                        if (*(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0])) {
                            if (!has_html_pending_space_v1003) {
                                if ((uint32)value_66 < 0x2FFA0) {
                                LABEL_273:
                                    AT(uint8, value_65, value_66) = 10;
                                    value_67 = *(uint32 *)((char *)0x30000LL + value_65) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_65) = value_67;
                                    AT(uint8, value_65, value_67) = 0;
                                } else {
                                LABEL_283:
                                    AT(uint32, value_65, 370032) = 1;
                                    has_html_pending_space_v1003 = 1;
                                }
                            }
                        LABEL_284:
                            html_line_width_v1003 = 1;
                        }
                    LABEL_285:
                        value_1 = value_92;
                        HIGH32(html_pending_break_v1003) = 0;
                        continue;
                    case 7:
                        if (s2[1])
                            goto LABEL_205;
                        if (!html_stack_depth_v1003)
                            goto LABEL_205;
                        value_48 = 4LL * html_stack_depth_v1003;
                        if (LOW8(html_element_stack_v1003[value_48 - 2]) != 112 || *((uint8 *)&html_element_stack_v1003[value_48 - 1] - 7))
                            goto LABEL_205;
                        html_close_element_b9b30();
                        value_34 = s2[0];
                        goto LABEL_176;
                    case 9:
                        if ((s2[1] == 104 || s2[1] == 100) && !s2[2] && (uint32)html_pending_break_v1003)
                            HIGH32(html_pending_break_v1003) = 1;
                        goto LABEL_205;
                    default:
                    LABEL_176:
                        if (value_34 != 108 || s2[1] != 105 || s2[2] || html_stack_depth_v1003 <= 0)
                            goto LABEL_205;
                        current_html_stack_depth_v1003_4 = html_stack_depth_v1003;
                        pointer_4 = (char *)&html_element_stack_v1003[4 * html_stack_depth_v1003 - 1] - 6;
                        break;
                    }
                    while (1) {
                        value_49 = (uint8) * (pointer_4 - 2);
                        if (value_49 == 108) {
                            if (*(pointer_4 - 1) == 105 && !*pointer_4) {
                                while (html_stack_depth_v1003 >= current_html_stack_depth_v1003_4)
                                    html_close_element_b9b30();
                            LABEL_205:
                                if (!(uint8)value_91) {
                                    if (s2[0] == 104) {
                                        value_52 = 1;
                                        if ((uint8)(s2[1] - 49) < 6u)
                                            goto LABEL_224;
                                    } else if (s2[0] == 112 && !s2[1]) {
                                    LABEL_223:
                                        value_52 = 1;
                                        goto LABEL_224;
                                    }
                                    if (!(*(uint32 *)s2 ^ 0x6C626174 | *(uint16 *)&s2[4] ^ 0x65))
                                        goto LABEL_223;
                                    value_52 = 0;
                                    if ((s2[0] == 111 || s2[0] == 117) && s2[1] == 108 && !s2[2]) {
                                        current_html_stack_depth_v1003_5 = html_stack_depth_v1003;
                                        if (html_stack_depth_v1003 <= 0)
                                            goto LABEL_223;
                                        pointer_5 = (char *)&html_element_stack_v1003[4 * html_stack_depth_v1003 - 1] - 6;
                                        while (*(pointer_5 - 2) != 108 || *(pointer_5 - 1) != 105 || *pointer_5) {
                                            pointer_5 -= 32;
                                            value_53 = current_html_stack_depth_v1003_5-- <= 1;
                                            if (value_53)
                                                goto LABEL_223;
                                        }
                                        value_52 = 0;
                                    }
                                LABEL_224:
                                    if ((uint32)html_pending_break_v1003) {
                                        html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
                                        if (!has_html_pending_space_v1003) {
                                            value_54 = html_element_stack_v1003[0];
                                            value_55 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                                            if (value_55 < 0x2FFA0) {
                                                *(uint8 *)(html_element_stack_v1003[0] + value_55) = 10;
                                                value_58 = *(uint32 *)((char *)0x30000LL + value_54) + 1;
                                                *(uint32 *)((char *)0x30000LL + value_54) = value_58;
                                                AT(uint8, value_54, value_58) = 0;
                                            } else {
                                                *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                                                has_html_pending_space_v1003 = 1;
                                            }
                                        }
                                        value_56 = 1;
                                        LOW32(html_pending_break_v1003) = 0;
                                        html_line_width_v1003 = 0;
                                    } else {
                                        value_56 = html_line_width_v1003 == 0;
                                    }
                                    if ((value_56 & (uint8)value_52) == 1) {
                                        value_59 = html_element_stack_v1003[0];
                                        value_60 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                                        if (*(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0])) {
                                            if (!has_html_pending_space_v1003) {
                                                if ((uint32)value_60 < 0x2FFA0) {
                                                    *(uint8 *)(html_element_stack_v1003[0] + value_60) = 10;
                                                    value_61 = *(uint32 *)((char *)0x30000LL + value_59) + 1;
                                                    *(uint32 *)((char *)0x30000LL + value_59) = value_61;
                                                    AT(uint8, value_59, value_61) = 0;
                                                } else {
                                                    *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                                                    has_html_pending_space_v1003 = 1;
                                                }
                                            }
                                            html_line_width_v1003 = 1;
                                        }
                                    }
                                    HIGH32(html_pending_break_v1003) = 0;
                                }
                                if (!(uint32)text_12 && html_stack_depth_v1003 <= 383LL) {
                                    value_62 = 4LL * html_stack_depth_v1003++;
                                    text_8 = (char *)&html_element_stack_v1003[value_62 + 2];
                                    *(uint128 *)text_8 = 0u;
                                    *(uint128 *)&html_element_stack_v1003[value_62 + 4] = 0u;
                                    text_12 = text_8;
                                    snprintf(text_8, 0xCu, "%s", s2);
                                    html_element_stack_v1003[value_62 + 5] = html_current_style_v1003;
                                    BYTE2(html_element_stack_v1003[value_62 + 4]) = value_93;
                                    value_93 = strlen(s2);
                                    text_9 = strstr("script style template svg math iframe object embed canvas video audio select button "
                                                    "textarea input head noembed",
                                                    s2);
                                    if (text_9) {
                                        while (text_9 != "script style template svg math iframe object embed canvas video audio select "
                                                         "button textarea input head noembed" &&
                                                   *(text_9 - 1) != 32 ||
                                               (text_9[value_93] & 0xDF) != 0) {
                                            text_9 = strstr(&text_9[value_93], s2);
                                            if (!text_9)
                                                goto LABEL_244;
                                        }
                                        strcasecmp_2 = 1;
                                    } else {
                                    LABEL_244:
                                        attribute_b9d70 = html_get_attribute_b9d70(text_5, value_12, "hidden", buffer_1, 2048);
                                        strcasecmp_2 = 1;
                                        if (!attribute_b9d70) {
                                            if ((uint32)html_get_attribute_b9d70(text_5, value_12, "aria-hidden", buffer_1, 2048))
                                                strcasecmp_2 = strcasecmp(buffer_1, "true") == 0;
                                            else
                                                strcasecmp_2 = 0;
                                        }
                                    }
                                    LOW32(value_93) = strcasecmp_2;
                                    memset(&vector_16, 0, sizeof(vector_16));
                                    memset(&vector_15, 0, sizeof(vector_15));
                                    memset(&vector_14, 0, sizeof(vector_14));
                                    memset(&vector_13, 0, sizeof(vector_13));
                                    memset(&vector_12, 0, sizeof(vector_12));
                                    memset(&vector_11, 0, sizeof(vector_11));
                                    memset(&vector_10, 0, sizeof(vector_10));
                                    memset(&vector_9, 0, sizeof(vector_9));
                                    memset(&vector_8, 0, sizeof(vector_8));
                                    memset(&vector_7, 0, sizeof(vector_7));
                                    memset(&vector_6, 0, sizeof(vector_6));
                                    memset(&vector_5, 0, sizeof(vector_5));
                                    memset(&vector_4, 0, sizeof(vector_4));
                                    memset(&vector_3, 0, sizeof(vector_3));
                                    memset(&vector_2, 0, sizeof(vector_2));
                                    memset(&vector_1, 0, sizeof(vector_1));
                                    html_get_attribute_b9d70(text_5, value_12, "style", &vector_1, 512);
                                    sys_strcasestr_2 = sys_strcasestr((char *)&vector_1, "display:none");
                                    pointer_6 = text_12;
                                    if (sys_strcasestr_2)
                                        goto LABEL_309;
                                    sys_strcasestr_3 = sys_strcasestr((char *)&vector_1, "display: none");
                                    pointer_6 = text_12;
                                    if (sys_strcasestr_3)
                                        goto LABEL_309;
                                    sys_strcasestr_4 = sys_strcasestr((char *)&vector_1, "visibility:hidden");
                                    pointer_6 = text_12;
                                    if (sys_strcasestr_4)
                                        goto LABEL_309;
                                    if (!*(uint32 *)((char *)0x5A574LL + html_element_stack_v1003[0]))
                                        goto LABEL_307;
                                    value_63 = value_93;
                                    if (!(uint32)value_93) {
                                        value_91 = strlen(s2);
                                        text_10 = strstr("nav header footer aside form", s2);
                                        value_64 = 1;
                                        if (text_10) {
                                            LOW32(value_93) = 0;
                                            while (text_10 != "nav header footer aside form" && *(text_10 - 1) != 32 ||
                                                   (text_10[value_91] & 0xDF) != 0) {
                                                text_10 = strstr(&text_10[value_91], s2);
                                                if (!text_10)
                                                    goto LABEL_288;
                                            }
                                            LOW32(value_93) = 1;
                                            value_64 = 0;
                                        } else {
                                            LOW32(value_93) = 0;
                                        }
                                    LABEL_288:
                                        memset(&vector_31, 0, sizeof(vector_31));
                                        memset(&vector_30, 0, sizeof(vector_30));
                                        memset(&vector_29, 0, sizeof(vector_29));
                                        memset(&vector_28, 0, sizeof(vector_28));
                                        memset(&vector_27, 0, sizeof(vector_27));
                                        memset(&vector_26, 0, sizeof(vector_26));
                                        memset(&vector_25, 0, sizeof(vector_25));
                                        memset(&vector_24, 0, sizeof(vector_24));
                                        memset(&vector_23, 0, sizeof(vector_23));
                                        memset(&vector_22, 0, sizeof(vector_22));
                                        memset(&vector_21, 0, sizeof(vector_21));
                                        memset(&vector_20, 0, sizeof(vector_20));
                                        memset(&vector_19, 0, sizeof(vector_19));
                                        memset(&vector_18, 0, sizeof(vector_18));
                                        memset(&vector_17, 0, sizeof(vector_17));
                                        memset(&src, 0, sizeof(src));
                                        memset(&vector_35, 0, sizeof(vector_35));
                                        memset(&vector_34, 0, sizeof(vector_34));
                                        memset(&vector_33, 0, sizeof(vector_33));
                                        memset(&vector_32, 0, sizeof(vector_32));
                                        html_get_attribute_b9d70(text_5, value_12, "class", &src, 512);
                                        html_get_attribute_b9d70(text_5, value_12, "id", &vector_32, 128);
                                        if (value_64) {
                                            pointer_7 = html_pointer_a39510;
                                            value_93 = 0;
                                            while (1) {
                                                text_11 = *pointer_7;
                                                value_91 = (uint64)pointer_7;
                                                if (sys_strcasestr((char *)&src, text_11))
                                                    break;
                                                sys_strcasestr_5 = sys_strcasestr((char *)&vector_32, text_11);
                                                if (!sys_strcasestr_5) {
                                                    pointer_7 = (char **)(value_91 + 8);
                                                    value_53 = value_93++ <= 0x16;
                                                    if (value_53)
                                                        continue;
                                                }
                                                LOW32(value_93) = sys_strcasestr_5 != 0;
                                                goto LABEL_295;
                                            }
                                            LOW32(value_93) = 1;
                                        }
                                    LABEL_295:
                                        html_get_attribute_b9d70(text_5, value_12, "role", buffer_1, 2048);
                                        if (!strcasecmp(buffer_1, "navigation") || !strcasecmp(buffer_1, "banner") ||
                                            !strcasecmp(buffer_1, "contentinfo") || !strcasecmp(buffer_1, "complementary")) {
                                            LOW32(value_93) = 1;
                                        }
                                        if (html_skip_tag_v1003 == 2) {
                                            pointer_6 = text_12;
                                            if (*(uint64 *)s2 == 0x656C6369747261LL)
                                                goto LABEL_306;
                                        } else {
                                            pointer_6 = text_12;
                                            if (html_skip_tag_v1003 == 1) {
                                                if (!(*(uint32 *)s2 ^ 0x6E69616D | s2[4]) ||
                                                    (strcasecmp_3 = strcasecmp(buffer_1, "main"), pointer_6 = text_12, !strcasecmp_3)) {
                                                LABEL_306:
                                                    pointer_6[13] = 1;
                                                    ++html_preformatted_depth_v1003;
                                                }
                                            }
                                        }
                                    LABEL_307:
                                        value_63 = value_93;
                                    }
                                    if (value_63) {
                                    LABEL_309:
                                        pointer_6[12] = 1;
                                        ++html_hidden_depth_v1003;
                                    }
                                    value_70 = s2[0];
                                    if (s2[0] == 104 && (uint8)(s2[1] - 49) <= 5u && !s2[2]) {
                                        value_71 = s2[1];
                                        value_72 = s2[1] - 48;
                                        pointer_6[14] = 1;
                                        if (value_71 >= 0x33u)
                                            value_72 = 3;
                                        html_int_4e83668 = value_72;
                                    }
                                    if (*(uint64 *)s2 ^ 0x6F75716B636F6C62LL | *(uint64 *)&s2[3] ^ 0x65746F75716B63LL &&
                                        *(uint64 *)s2 ^ 0x6974706163676966LL | *(uint64 *)&s2[3] ^ 0x6E6F6974706163LL) {
                                        if (*(uint32 *)s2 != 6648432)
                                            goto LABEL_319;
                                    LABEL_324:
                                        pointer_6[16] = 1;
                                        ++HIGH32(html_list_depths_v1003);
                                        if (value_70 != 98)
                                            goto LABEL_325;
                                    LABEL_320:
                                        if (!s2[1] || !(*(uint32 *)s2 ^ 0x6F727473 | *(uint32 *)&s2[3] ^ 0x676E6F))
                                        LABEL_338:
                                            BYTE2(html_current_style_v1003) = 1;
                                    LABEL_339:
                                        if (!(*(uint32 *)s2 ^ 0x65746963 | s2[4]) || *(uint32 *)s2 == 7496054 || *(uint32 *)s2 == 7235172)
                                            goto LABEL_342;
                                    } else {
                                        pointer_6[15] = 1;
                                        LOW32(html_list_depths_v1003) = html_list_depths_v1003 + 1;
                                        if (*(uint32 *)s2 == 6648432)
                                            goto LABEL_324;
                                    LABEL_319:
                                        if (value_70 == 98)
                                            goto LABEL_320;
                                    LABEL_325:
                                        if (*(uint32 *)s2 ^ 0x6F727473 | *(uint32 *)&s2[3] ^ 0x676E6F) {
                                            switch (value_70) {
                                            case 'd':
                                                if (s2[1] != 116)
                                                    goto LABEL_339;
                                                break;
                                            case 'e':
                                                goto LABEL_333;
                                            case 'i':
                                                goto LABEL_331;
                                            case 't':
                                                if (s2[1] != 104)
                                                    goto LABEL_339;
                                                break;
                                            default:
                                                goto LABEL_339;
                                            }
                                            if (!s2[2])
                                                goto LABEL_338;
                                            goto LABEL_339;
                                        }
                                        BYTE2(html_current_style_v1003) = 1;
                                        if (value_70 == 101) {
                                        LABEL_333:
                                            if (s2[1] != 109 || s2[2])
                                                goto LABEL_339;
                                        } else {
                                            if (value_70 != 105)
                                                goto LABEL_339;
                                        LABEL_331:
                                            if (s2[1])
                                                goto LABEL_339;
                                        }
                                    LABEL_342:
                                        BYTE3(html_current_style_v1003) = 1;
                                    }
                                    if (value_70 == 108) {
                                        if (s2[1] == 105 && !s2[2] && !html_hidden_depth_v1003 &&
                                            (!html_skip_tag_v1003 || html_preformatted_depth_v1003)) {
                                            if (html_stack_depth_v1003 < 2)
                                                goto LABEL_361;
                                            value_73 = (uint32)(html_stack_depth_v1003 - 2);
                                            value_74 = value_73 + 1;
                                            pointer_8 = (uint32 *)&html_element_stack_v1003[4 * value_73 + 4] + 1;
                                            while (!*((uint8 *)pointer_8 - 3)) {
                                                pointer_8 -= 8;
                                                value_53 = value_74-- <= 1;
                                                if (value_53)
                                                    goto LABEL_361;
                                            }
                                            if (*((uint8 *)pointer_8 - 3) == 2) {
                                                value_75 = *pointer_8 + 1;
                                                *(uint16 *)pointer_8 = value_75;
                                                snprintf(html_list_marker_text_v1003, 0x10u, "+ %d. ", value_75);
                                            } else {
                                            LABEL_361:
                                                strcpy(html_list_marker_text_v1003, "- ");
                                            }
                                        }
                                    } else if ((value_70 == 111 || value_70 == 117) && s2[1] == 108 && !s2[2]) {
                                        pointer_6[17] = (value_70 == 111) + 1;
                                    }
                                    if (LOW8(vector_1.m256_f32[0])) {
                                        for (i = (char *)&vector_1;; i = (char *)&sys_strcasestr_6->m256_f32[1] + 1) {
                                            sys_strcasestr_6 = (Vec256 *)sys_strcasestr(i, "color");
                                            if (!sys_strcasestr_6)
                                                break;
                                            if (sys_strcasestr_6 != &vector_1) {
                                                value_76 = HIGH8(sys_strcasestr_6[-1].m256_f32[7]);
                                                if (value_76 > 0x3B)
                                                    continue;
                                                value_77 = 0x800000500000000LL;
                                                if (!_bittest64(&value_77, value_76))
                                                    continue;
                                            }
                                            for (j = (char *)&sys_strcasestr_6->m256_f32[1] + 2;; ++j) {
                                                value_78 = (uint8) * (j - 1);
                                                if (value_78 != 32)
                                                    break;
                                            }
                                            if (value_78 == 58) {
                                                css_parse_color_2 = css_parse_color_ba000(j);
                                                if (css_parse_color_2)
                                                    goto LABEL_377;
                                                break;
                                            }
                                        }
                                    }
                                    if (!(*(uint32 *)s2 ^ 0x746E6F66 | s2[4])) {
                                        if ((uint32)html_get_attribute_b9d70(text_5, value_12, "color", buffer_1, 2048)) {
                                            css_parse_color_2 = css_parse_color_ba000(buffer_1);
                                            if (css_parse_color_2)
                                            LABEL_377:
                                                HIGH32(html_current_style_v1003) = css_parse_color_2;
                                        }
                                    }
                                    if (s2[0] == 97 && !s2[1] &&
                                        (uint32)html_get_attribute_b9d70(text_5, value_12, "href", buffer_1, 2048) &&
                                        !(uint32)((int64 (*)())resolve_link_url_b83e0)(html_current_text_v1003)) {
                                        pointer_9 = (uint32 *)html_element_stack_v1003[0];
                                        current_html_hidden_depth_v1003 = html_hidden_depth_v1003;
                                        if (*(int *)(html_element_stack_v1003[0] + 368456) > 1999)
                                            goto LABEL_389;
                                        if (!html_hidden_depth_v1003) {
                                            current_html_skip_tag_v1003 = html_skip_tag_v1003;
                                            current_html_preformatted_depth_v1003 = 0;
                                            if (html_preformatted_depth_v1003 == 0 && html_skip_tag_v1003 != 0)
                                                goto LABEL_391;
                                            value_79 = strlen(buffer_2);
                                            value_80 = *(uint32 *)(html_element_stack_v1003[0] + 360452);
                                            value_81 = value_79;
                                            value_82 = value_79 + value_80 + 1;
                                            current_html_preformatted_depth_v1003 = html_preformatted_depth_v1003;
                                            if (value_82 > 0x28000)
                                                goto LABEL_391;
                                            memcpy((void *)(html_element_stack_v1003[0] + value_80 + 196612), buffer_2, value_81 + 1);
                                            value_83 = pointer_9[90113];
                                            pointer_9[90113] = value_83 + value_81 + 1;
                                            if (value_83 != -1) {
                                                value_1 = value_92;
                                                pointer_9[pointer_9[92114] + 90114] = value_83;
                                                value_84 = pointer_9[92114];
                                                pointer_9[92114] = value_84 + 1;
                                                LOW16(html_current_style_v1003) = value_84;
                                                goto LABEL_20;
                                            }
                                            current_html_hidden_depth_v1003 = html_hidden_depth_v1003;
                                        LABEL_389:
                                            if (!current_html_hidden_depth_v1003) {
                                                current_html_skip_tag_v1003 = html_skip_tag_v1003;
                                                current_html_preformatted_depth_v1003 = html_preformatted_depth_v1003;
                                            LABEL_391:
                                                if (!current_html_skip_tag_v1003 || current_html_preformatted_depth_v1003)
                                                    pointer_9[92508] = 1;
                                            }
                                        }
                                    }
                                }
                            LABEL_57:
                                value_1 = value_92;
                                goto LABEL_20;
                            }
                        } else if ((value_49 == 111 || value_49 == 117) && *(pointer_4 - 1) == 108 && !*pointer_4) {
                            goto LABEL_205;
                        }
                        if (current_html_stack_depth_v1003_4 - 1 <= 0)
                            goto LABEL_205;
                        pointer_4 -= 32;
                        --current_html_stack_depth_v1003_4;
                    }
                }
                value_89 = 0;
                memset(&vector_37, 0, sizeof(vector_37));
                memset(&vector_36, 0, sizeof(vector_36));
                memset(&vector_35, 0, sizeof(vector_35));
                memset(&vector_34, 0, sizeof(vector_34));
                memset(&vector_33, 0, sizeof(vector_33));
                memset(&vector_32, 0, sizeof(vector_32));
                *(uint128 *)nptr = 0u;
                *(uint128 *)buffer_3 = 0u;
                if (html_hidden_depth_v1003)
                    goto LABEL_57;
                value_37 = html_element_stack_v1003[0];
                if (html_skip_tag_v1003) {
                    if (!html_preformatted_depth_v1003)
                        goto LABEL_57;
                }
                html_get_attribute_b9d70(text_5, value_12, "alt", &vector_32, 200);
                if ((uint32)html_get_attribute_b9d70(text_5, value_12, "width", nptr, 16)) {
                    if ((uint32)(atoi(nptr) - 1) < 0x17)
                        goto LABEL_57;
                }
                if ((uint32)html_get_attribute_b9d70(text_5, value_12, "height", buffer_3, 16) && (uint32)(atoi(buffer_3) - 1) < 0x17)
                    goto LABEL_57;
                if ((uint32)html_get_attribute_b9d70(text_5, value_12, "src", &vector_1, 2048) &&
                        strncasecmp((char *)&vector_1, "data:", 5u) ||
                    (uint32)html_get_attribute_b9d70(text_5, value_12, "data-src", &vector_1, 2048) ||
                    (uint32)html_get_attribute_b9d70(text_5, value_12, "data-lazy-src", &vector_1, 2048) ||
                    (uint32)html_get_attribute_b9d70(text_5, value_12, "data-original", &vector_1, 2048) ||
                    ((uint32)html_get_attribute_b9d70(text_5, value_12, "srcset", &vector_1, 2048) ||
                     (uint32)html_get_attribute_b9d70(text_5, value_12, "data-srcset", &vector_1, 2048)) &&
                        (*((uint8 *)vector_1.m256_f32 + strcspn((char *)&vector_1, " ,")) = 0, LOW8(vector_1.m256_f32[0]))) {
                    text_6 = strrchr((char *)&vector_1, 46);
                    if (!text_6 || (text_7 = text_6, strncasecmp(text_6, ".svg", 4u)) && strncasecmp(text_7, ".gif", 4u)) {
                        if (*(int *)&((char *)0x5A06CLL)[value_37] <= 23 &&
                            !(uint32)((int64 (*)())resolve_link_url_b83e0)(html_current_text_v1003)) {
                            value_38 = strlen((char *)&src);
                            value_39 = AT(uint32, value_37, 360452);
                            if (value_38 + value_39 + 1 <= 0x28000) {
                                value_40 = value_38 + 1;
                                memcpy((void *)(value_37 + value_39 + 196612), &src, value_40);
                                value_41 = AT(uint32, value_37, 360452);
                                value_42 = value_41 + value_40;
                                LOW32(value_93) = value_41;
                                AT(uint32, value_37, 360452) = value_42;
                                if (value_41 != -1) {
                                    value_43 = strlen((char *)&vector_32);
                                    if (value_43 + value_42 + 1 <= 0x28000) {
                                        value_44 = value_43 + 1;
                                        memcpy((void *)(value_42 + value_37 + 196612), &vector_32, value_44);
                                        value_45 = AT(uint32, value_37, 360452);
                                        AT(uint32, value_37, 360452) = value_45 + value_44;
                                        if (value_45 != -1) {
                                            value_46 = *(int *)&((char *)0x5A06CLL)[value_37];
                                            value_47 = value_93;
                                            *(uint32 *)&((char *)0x5A06CLL)[value_37] = value_46 + 1;
                                            *(uint32 *)(value_37 + 4 * value_46 + 368460) = value_47;
                                            *(uint32 *)((char *)0x59FACLL + 4 * value_46 + value_37) = value_45;
                                            *(uint32 *)(value_37 + 4 * value_46 + 368652) = (int16)html_current_style_v1003;
                                            current_html_current_style_v1003 = html_current_style_v1003;
                                            html_break_line_b91b0(html_element_stack_v1003, 0);
                                            snprintf(s, 0x18u, "{p:%d}\n", value_46);
                                            html_append_raw_b96f0(html_element_stack_v1003, s);
                                            value_1 = value_92;
                                            html_line_width_v1003 = 0;
                                            html_current_style_v1003 = current_html_current_style_v1003;
                                            continue;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if (!LOW8(vector_32.m256_f32[0]))
                    goto LABEL_57;
                html_add_text_b8b30(html_element_stack_v1003, " ", 1u);
                value_57 = strlen((char *)&vector_32);
                html_add_text_b8b30(html_element_stack_v1003, &vector_32, value_57);
                text = " ";
            LABEL_33:
                html_add_text_b8b30(html_element_stack_v1003, text, 1u);
                value_1 = value_92;
                continue;
            }
            value_21 = strlen(s2);
            value_22 = value_92;
            if (value_21 + value_3 + 2 <= value_92) {
                value_22 = value_3;
                while (s1[value_22] != 60 || s1[value_22 + 1] != 47 || strncasecmp(&s1[value_22 + 2], s2, value_21)) {
                    value_23 = value_21 + 2 + value_22++ + 1;
                    if (value_23 > value_92) {
                        value_20 = value_92;
                        value_22 = value_92;
                        goto LABEL_88;
                    }
                }
                value_24 = value_92;
                pointer_3 = memchr(&s1[value_22], 62, value_92 - value_22);
                value_20 = (uint8 *)(pointer_3) - (uint8 *)(s1) + 1;
                if (!pointer_3)
                    value_20 = value_24;
            }
        LABEL_88:
            if (s2[0] != 116 || s2[1] != 105 || web_page_title_v1003) {
                value_3 = value_20;
                value_1 = value_92;
                continue;
            }
            value_25 = value_22 - value_3;
            if (value_25 >= 0x3FF)
                value_25 = 1023;
            html_decode_entities_3 = html_decode_entities_b9780(&s1[value_3], value_25, html_data_4e83690);
            if (!html_decode_entities_3) {
                value_30 = 0;
                goto LABEL_113;
            }
            value_26 = 1;
            value_27 = 0;
        LABEL_95:
            value_28 = html_data_4e83690[value_26 - 1];
            if (value_28 <= 0x20) {
                value_29 = 0x100002600LL;
                if (_bittest64(&value_29, value_28)) {
                    if (value_27) {
                        LOW8(value_28) = 32;
                        if (((char *)0x5A06FLL)[(uint64)&web_page_output_v1003[value_27]] != 32)
                            goto LABEL_99;
                    LABEL_100:
                        if (value_26 >= html_decode_entities_3)
                            goto LABEL_104;
                    } else {
                        value_27 = 0;
                        if (value_26 >= html_decode_entities_3)
                            goto LABEL_104;
                    }
                    ++value_26;
                    if (value_27 >= 0xFF) {
                    LABEL_104:
                        if (value_27) {
                            while (((char *)0x5A06FLL)[(uint64)&web_page_output_v1003[value_27]] == 32) {
                                if (!--value_27)
                                    goto LABEL_107;
                            }
                            do {
                                value_30 = value_27;
                                if (value_27 < 0xFF)
                                    break;
                                --value_27;
                            } while (((char *)0x5A06FLL)[(uint64)&web_page_output_v1003[value_30]] < -64);
                        } else {
                        LABEL_107:
                            value_30 = 0;
                        }
                    LABEL_113:
                        value_3 = value_20;
                        value_1 = value_92;
                        *((uint8 *)0x5A070LL + (uint64)&web_page_output_v1003[value_30]) = 0;
                        continue;
                    }
                    goto LABEL_95;
                }
            }
        LABEL_99:
            *((uint8 *)0x5A070LL + (uint64)&web_page_output_v1003[value_27++]) = value_28;
            goto LABEL_100;
        }
    LABEL_52:
        current_html_stack_depth_v1003 = html_stack_depth_v1003;
        text_2 = (char *)&html_element_stack_v1003[4 * (uint32)html_stack_depth_v1003 - 2];
        current_html_stack_depth_v1003_2 = html_stack_depth_v1003;
        while (current_html_stack_depth_v1003_2 > 0) {
            current_html_stack_depth_v1003_3 = current_html_stack_depth_v1003_2;
            strcmp_2 = strcmp(text_2, s2);
            current_html_stack_depth_v1003_2 = current_html_stack_depth_v1003_3 - 1;
            text_2 -= 32;
            if (!strcmp_2) {
                if (current_html_stack_depth_v1003 >= current_html_stack_depth_v1003_3) {
                    do
                        html_close_element_b9b30();
                    while (html_stack_depth_v1003 >= current_html_stack_depth_v1003_3);
                }
                goto LABEL_57;
            }
        }
        value_1 = value_92;
        if (*(uint16 *)s2 == 112 || !(*(uint16 *)s2 ^ 0x7262 | s2[2])) {
            if ((uint32)html_pending_break_v1003) {
                html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
                if (!has_html_pending_space_v1003) {
                    value_17 = html_element_stack_v1003[0];
                    value_18 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                    if (value_18 < 0x2FFA0) {
                        *(uint8 *)(html_element_stack_v1003[0] + value_18) = 10;
                        value_31 = *(uint32 *)((char *)0x30000LL + value_17) + 1;
                        *(uint32 *)((char *)0x30000LL + value_17) = value_31;
                        AT(uint8, value_17, value_31) = 0;
                    } else {
                        *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                        has_html_pending_space_v1003 = 1;
                    }
                }
                LOW32(html_pending_break_v1003) = 0;
                html_line_width_v1003 = 0;
            }
            HIGH32(html_pending_break_v1003) = 0;
        }
    LABEL_20:;
    } while (value_3 < value_1 && !has_html_pending_space_v1003);
LABEL_395:
    while (html_stack_depth_v1003)
        html_close_element_b9b30();
    if ((uint32)html_pending_break_v1003) {
        html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
        if (!has_html_pending_space_v1003) {
            value_85 = html_element_stack_v1003[0];
            value_86 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
            if (value_86 < 0x2FFA0) {
                *(uint8 *)(html_element_stack_v1003[0] + value_86) = 10;
                value_87 = *(uint32 *)((char *)0x30000LL + value_85) + 1;
                *(uint32 *)((char *)0x30000LL + value_85) = value_87;
                AT(uint8, value_85, value_87) = 0;
            } else {
                *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                has_html_pending_space_v1003 = 1;
            }
        }
        LOW32(html_pending_break_v1003) = 0;
        html_line_width_v1003 = 0;
    }
    HIGH32(html_pending_break_v1003) = 0;
    while (1) {
        result = (uint32)web_page_text_length_v1003;
        if (!web_page_text_length_v1003)
            break;
        value_88 = (uint32)(web_page_text_length_v1003 - 1);
        if (web_page_text_length_v1003 == 1)
            break;
        if (web_page_output_v1003[value_88] != 10)
            break;
        result = (uint32)(web_page_text_length_v1003 - 2);
        if (web_page_output_v1003[result] != 10)
            break;
        --web_page_text_length_v1003;
        web_page_output_v1003[value_88] = 0;
    }
    return result;
}

// Checks whether a buffer is valid UTF-8.
int64 is_valid_utf8_b8a80(int64 arg_1, uint64 arg_2) {
    int64 result;
    uint64 value_1;
    int value_2, value_3;
    bool value_4;

    result = 1;
    if (arg_2) {
        value_1 = 0;
        do {
            value_2 = AT(uint8, arg_1, value_1);
            value_3 = 0;
            if ((value_2 & 0x80u) != 0) {
                if ((value_2 & 0xFFFFFFE0) == 0xC0) {
                    value_3 = 1;
                    if ((uint8)value_2 < 0xC2u)
                        return 0;
                } else {
                    value_3 = 2;
                    if ((value_2 & 0xFFFFFFF0) != 0xE0) {
                        value_3 = 3;
                        if ((value_2 & 0xFFFFFFF8) != 0xF0)
                            return 0;
                    }
                }
            }
            ++value_1;
            while (1) {
                value_4 = value_3-- != 0;
                if (!value_4 || value_1 >= arg_2)
                    break;
                if (*(uint8 *)(arg_1 + value_1++) >= 0xC0)
                    return 0;
            }
        } while (value_1 < arg_2);
    }
    return result;
}

// Adds text to the page, collapsing white space.
void html_add_text_b8b30(int64 *pointer_1, int64 text, uint64 arg_1) {
    int64 text_2, value_1, value_4, value_13, value_15, value_16, value_17, value_18, value_20, value_23, value_28, value_31, value_32,
        value_35;
    int64 value_39;
    uint64 value_2, value_3, value_5, value_6, value_8, value_9, value_11, value_12, value_19, value_25, value_29, value_30, value_37,
        value_38;
    int value_7, value_14, value_22, value_34, value_36, value_43;
    bool value_10, value_26, value_27, value_41, value_42;
    uint32 value_21, value_33;
    int16 value_24, value_40;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;

    if (!*((uint32 *)pointer_1 + 3085)) {
        text_2 = text;
        if ((!*((uint32 *)pointer_1 + 3086) || *((uint32 *)pointer_1 + 3087)) && *((uint32 *)pointer_1 + 3084) == 0 && arg_1 != 0) {
            value_1 = 0x100003200LL;
            value_2 = 0;
            do {
                value_3 = AT(uint8, text_2, value_2);
                if (value_3 <= 0x20) {
                    if (_bittest64(&value_1, value_3)) {
                        if (*((uint32 *)pointer_1 + 3090)) {
                            if ((value_3 & 0x2E) == 0xC)
                                goto LABEL_58;
                            if (*((uint32 *)pointer_1 + 3081)) {
                                if (*((uint32 *)pointer_1 + 3084))
                                    goto LABEL_58;
                            } else {
                                if (*((uint32 *)pointer_1 + 3088)) {
                                    text_3 = (char *)*((uint64 *)&html_pointer_a394f0 + *((int *)pointer_1 + 3088));
                                } else {
                                    text_3 = (char *)pointer_1 + 12364;
                                    if (!*((uint8 *)pointer_1 + 12364))
                                        text_3 = "` ";
                                }
                                value_12 = strlen(text_3);
                                value_1 = 0x100003200LL;
                                if (!*((uint32 *)pointer_1 + 3084)) {
                                    value_13 = *pointer_1;
                                    value_14 = value_12;
                                    value_15 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                    if (value_12 + value_15 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                                        text_4 = text_3;
                                        value_16 = *pointer_1;
                                        memcpy((void *)(value_13 + value_15), text_4, value_12);
                                        value_17 = (uint32)(*(uint32 *)((char *)0x30000LL + value_16) + value_14);
                                        value_1 = 0x100003200LL;
                                        *(uint32 *)((char *)0x30000LL + value_16) = value_17;
                                        AT(uint8, value_16, value_17) = 0;
                                    } else {
                                        AT(uint32, value_13, 370032) = 1;
                                        *((uint32 *)pointer_1 + 3084) = 1;
                                    }
                                }
                                text_2 = text;
                                *((uint8 *)pointer_1 + 12364) = 0;
                                *(int64 *)((char *)pointer_1 + 12324) = 1;
                                *((uint32 *)pointer_1 + 3083) = 0;
                                if (*((uint32 *)pointer_1 + 3084))
                                    goto LABEL_58;
                            }
                            value_18 = *pointer_1;
                            value_19 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                            if (value_19 >= 0x2FFA0)
                                goto LABEL_51;
                            AT(uint8, value_18, value_19) = 32;
                            goto LABEL_53;
                        }
                    LABEL_19:
                        if (*((uint32 *)pointer_1 + 3081))
                            *((uint32 *)pointer_1 + 3082) = 1;
                        goto LABEL_58;
                    }
                    if (value_3 == 10) {
                        if (*((uint32 *)pointer_1 + 3090)) {
                            if (*((uint32 *)pointer_1 + 3081)) {
                                html_apply_text_style_b92b0(pointer_1, data_b4b110);
                                if (!*((uint32 *)pointer_1 + 3084)) {
                                    value_4 = *pointer_1;
                                    value_5 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                    if (value_5 < 0x2FFA0) {
                                        AT(uint8, value_4, value_5) = 10;
                                        value_21 = *(uint32 *)((char *)0x30000LL + value_4) + 1;
                                        *(uint32 *)((char *)0x30000LL + value_4) = value_21;
                                        AT(uint8, value_4, value_21) = 0;
                                    } else {
                                        AT(uint32, value_4, 370032) = 1;
                                        *((uint32 *)pointer_1 + 3084) = 1;
                                    }
                                }
                                value_1 = 0x100003200LL;
                                *((uint32 *)pointer_1 + 3081) = 0;
                                *((uint32 *)pointer_1 + 3083) = 0;
                            }
                            *((uint32 *)pointer_1 + 3082) = 0;
                            goto LABEL_58;
                        }
                        goto LABEL_19;
                    }
                }
                if ((uint8)value_3 < 0x20u || (uint32)value_3 == 127)
                    goto LABEL_58;
                if ((uint32)value_3 != 194) {
                    if ((uint8)value_3 >= 0xF0u) {
                        value_8 = value_2 + 1;
                        value_9 = value_8;
                        if (arg_1 > value_8)
                            value_9 = arg_1;
                        value_6 = value_9 - 1;
                        while (value_8 < arg_1) {
                            value_10 = AT(uint8, text_2, value_8) < 0xC0;
                            value_11 = ++value_8;
                            if (!value_10) {
                                value_6 = value_11 - 2;
                                goto LABEL_59;
                            }
                        }
                        goto LABEL_59;
                    }
                    if ((uint32)value_3 == 239) {
                        value_6 = value_2 + 2;
                        if (value_2 + 2 < arg_1) {
                            value_22 = *(uint8 *)(text_2 + value_2 + 1);
                            if (value_22 == 187) {
                                if (AT(uint8, text_2, value_6) == 0xBF)
                                    goto LABEL_59;
                            } else if (value_22 == 184 && AT(char, text_2, value_6) < -112) {
                                goto LABEL_59;
                            }
                        }
                    } else if ((uint32)value_3 == 226) {
                        value_6 = value_2 + 2;
                        if (value_2 + 2 < arg_1 && __OFSUB__(0, *(uint8 *)(text_2 + value_2 + 1)) &&
                            (uint8)(AT(uint8, text_2, value_6) + 117) < 5u)
                            goto LABEL_59;
                    }
                LABEL_67:
                    if (*((uint32 *)pointer_1 + 3081)) {
                        if (*((uint32 *)pointer_1 + 3082)) {
                            value_23 = *(int64 *)((char *)pointer_1 + 12316);
                            value_24 = -1;
                            if (*((uint16 *)pointer_1 + 6154) == (uint16)value_23)
                                value_24 = *(int64 *)((char *)pointer_1 + 12316);
                            value_25 = HIGH32(*(uint64 *)((char *)pointer_1 + 12316));
                            value_40 = value_24;
                            value_26 = 0;
                            if (*((uint32 *)pointer_1 + 3078) != (uint32)value_25)
                                LOW32(value_25) = 0;
                            value_43 = value_25;
                            if ((value_23 & 0xFF0000) != 0)
                                value_26 = *((uint8 *)pointer_1 + 12310) != 0;
                            value_41 = value_26;
                            if (BYTE3(value_23))
                                value_27 = *((uint8 *)pointer_1 + 12311) != 0;
                            else
                                value_27 = 0;
                            value_42 = value_27;
                            html_apply_text_style_b92b0(pointer_1, &value_40);
                            if (!*((uint32 *)pointer_1 + 3084)) {
                                value_28 = *pointer_1;
                                value_29 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                                if (value_29 < 0x2FFA0) {
                                    AT(uint8, value_28, value_29) = 32;
                                    value_33 = *(uint32 *)((char *)0x30000LL + value_28) + 1;
                                    *(uint32 *)((char *)0x30000LL + value_28) = value_33;
                                    AT(uint8, value_28, value_33) = 0;
                                } else {
                                    AT(uint32, value_28, 370032) = 1;
                                    *((uint32 *)pointer_1 + 3084) = 1;
                                }
                            }
                            *((uint32 *)pointer_1 + 3082) = 0;
                        }
                    } else {
                        if (*((uint32 *)pointer_1 + 3088)) {
                            text_5 = (char *)*((uint64 *)&html_pointer_a394f0 + *((int *)pointer_1 + 3088));
                        } else {
                            text_5 = (char *)pointer_1 + 12364;
                            if (!*((uint8 *)pointer_1 + 12364)) {
                                text_5 = "` ";
                                if (!*((uint32 *)pointer_1 + 3090)) {
                                    text_5 = "> ";
                                    if (!*((uint32 *)pointer_1 + 3089))
                                        text_5 = &byte_a816a4;
                                }
                            }
                        }
                        value_30 = strlen(text_5);
                        if (!*((uint32 *)pointer_1 + 3084)) {
                            value_31 = *pointer_1;
                            value_32 = *(uint32 *)((char *)0x30000LL + *pointer_1);
                            if (value_30 + value_32 - 196513 > 0xFFFFFFFFFFFCFFFELL) {
                                text_6 = text_5;
                                value_39 = *pointer_1;
                                value_34 = value_30;
                                memcpy((void *)(value_31 + value_32), text_6, value_30);
                                value_35 = (uint32)(*(uint32 *)((char *)0x30000LL + value_39) + value_34);
                                *(uint32 *)((char *)0x30000LL + value_39) = value_35;
                                AT(uint8, value_39, value_35) = 0;
                            } else {
                                AT(uint32, value_31, 370032) = 1;
                                *((uint32 *)pointer_1 + 3084) = 1;
                            }
                        }
                        text_2 = text;
                        *((uint8 *)pointer_1 + 12364) = 0;
                        *(int64 *)((char *)pointer_1 + 12324) = 1;
                        *((uint32 *)pointer_1 + 3083) = 0;
                    }
                    html_apply_text_style_b92b0(pointer_1, (int16 *)pointer_1 + 6154);
                    value_18 = *pointer_1;
                    value_36 = *((uint32 *)pointer_1 + 3084);
                    if ((uint32)value_3 == 123) {
                        value_1 = 0x100003200LL;
                        if (value_36)
                            goto LABEL_58;
                        value_37 = *(uint32 *)((char *)0x30000LL + value_18);
                        if (value_37 < 0x2FF9E) {
                            *(uint8 *)(value_18 + value_37 + 2) = 125;
                            AT(uint16, value_18, value_37) = 31611;
                            value_20 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + 3);
                        LABEL_54:
                            *(uint32 *)((char *)0x30000LL + value_18) = value_20;
                            AT(uint8, value_18, value_20) = 0;
                        LABEL_58:
                            value_6 = value_2;
                            goto LABEL_59;
                        }
                    LABEL_51:
                        AT(uint32, value_18, 370032) = 1;
                        *((uint32 *)pointer_1 + 3084) = 1;
                        goto LABEL_58;
                    }
                    value_1 = 0x100003200LL;
                    if (value_36)
                        goto LABEL_58;
                    value_38 = *(uint32 *)((char *)0x30000LL + value_18);
                    if (value_38 >= 0x2FFA0)
                        goto LABEL_51;
                    AT(uint8, value_18, value_38) = AT(uint8, text_2, value_2);
                    value_1 = 0x100003200LL;
                LABEL_53:
                    value_20 = (uint32)(*(uint32 *)((char *)0x30000LL + value_18) + 1);
                    goto LABEL_54;
                }
                value_6 = value_2 + 1;
                if (value_2 + 1 >= arg_1)
                    goto LABEL_67;
                value_7 = AT(uint8, text_2, value_6);
                if (value_7 != 173) {
                    if (value_7 == 160) {
                        if (*((uint32 *)pointer_1 + 3081))
                            *((uint32 *)pointer_1 + 3082) = 1;
                        goto LABEL_59;
                    }
                    goto LABEL_67;
                }
            LABEL_59:
                value_2 = value_6 + 1;
            } while (value_6 + 1 < arg_1);
        }
    }
}

// Decodes HTML character references.
int64 html_decode_entities_b9780(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2, value_5, value_6, value_7, value_8, value_10, value_18, value_22, value_23, value_24, value_25, value_26;
    int64 value_3, value_21;
    char value_4, value_9, value_27;
    int value_11, value_13, value_14, value_15, value_17, value_19, value_20, strcmp_2;
    uint32 value_12, src;
    uint32 value_16;
    Vec128 vector_1;
    uint8 *pointer_2;
    uint32 *p_src;
    char *text_1;
    void *pointer_3;
    uint32 *current_p_src;
    uint8 dest[9];
    void *pointer_4;
    void *pointer_5;
    uint8 *pointer_6;

    pointer_2 = (uint8 *)arg_2;
    pointer_4 = (void *)arg_2;
    if (arg_1) {
        pointer_2 = pointer_4;
        value_1 = arg_1;
        value_2 = 0;
        p_src = &src;
        value_3 = 0x1800004100000000LL;
        do {
            value_4 = *((uint8 *)pointer_1 + value_2);
            value_5 = value_2 + 1;
            if (value_4 == 38) {
                value_26 = value_2;
                value_24 = value_2 + 1;
                if (value_5 < value_1) {
                    value_6 = 2;
                    value_7 = value_26 + 1;
                    while (1) {
                        value_8 = *((uint8 *)pointer_1 + value_7);
                        if (value_8 <= 0x3C) {
                            if (_bittest64(&value_3, value_8))
                                break;
                        }
                        if (++value_7 < value_1 && value_6++ < 0xC)
                            continue;
                        if (value_7 >= value_1)
                            goto LABEL_40;
                        break;
                    }
                    if (*((uint8 *)pointer_1 + value_7) == 59) {
                        if (*((uint8 *)pointer_1 + value_26 + 1) == 35) {
                            value_9 = *((uint8 *)pointer_1 + value_26 + 2) & 0xDF;
                            value_10 = value_26 + (value_9 == 88) + 2;
                            if (value_10 < value_7) {
                                value_11 = 10;
                                if (value_9 == 88)
                                    value_11 = 16;
                                value_12 = 0;
                                while (1) {
                                    value_13 = *((char *)pointer_1 + value_10);
                                    value_14 = value_13 - 48;
                                    if ((uint32)(value_13 - 48) >= 0xA) {
                                        value_15 = value_13 | 0x20;
                                        value_16 = value_15 - 97;
                                        value_17 = value_15 - 87;
                                        if (value_16 >= 6)
                                            value_17 = -1;
                                        value_14 = value_17;
                                    }
                                    if (value_14 < 0 || value_14 >= 10 && value_9 != 88)
                                        break;
                                    ++value_10;
                                    value_12 = value_14 + value_11 * value_12;
                                    if (value_10 >= value_7)
                                        goto LABEL_37;
                                }
                            }
                        } else {
                            if (value_7 + ~value_26 - 1 > 7) {
                                value_12 = 0;
                            } else {
                                value_18 = value_7 + ~value_26;
                                pointer_6 = pointer_2;
                                pointer_5 = pointer_1;
                                value_25 = value_1;
                                memcpy(dest, (char *)pointer_1 + value_26 + 1, value_18);
                                value_19 = 0;
                                value_20 = 252;
                                dest[value_18] = 0;
                                while (1) {
                                    value_21 = (uint32)(value_20 + value_19) >> 1;
                                    strcmp_2 = ((int (*)())strcmp)(dest);
                                    if (!strcmp_2)
                                        break;
                                    if (strcmp_2 >= 0) {
                                        value_19 = value_21 + 1;
                                        if ((int)value_21 + 1 > value_20)
                                            goto LABEL_32;
                                    } else {
                                        value_20 = value_21 - 1;
                                        if (value_19 > (int)value_21 - 1) {
                                        LABEL_32:
                                            value_12 = 0;
                                            goto LABEL_35;
                                        }
                                    }
                                }
                                value_12 = *(uint16 *)&aAelig_0[12 * value_21 + 10];
                            LABEL_35:
                                value_1 = value_25;
                                pointer_1 = pointer_5;
                                pointer_2 = pointer_6;
                                p_src = &src;
                            }
                            value_3 = 0x1800004100000000LL;
                        LABEL_37:
                            if ((value_12 & 0xFFFFFFE0) == 0x80)
                                value_12 = html_data_b4ae10[value_12 - 128];
                            if ((value_12 & 0x1FF800) != 55296 && value_12 - 1114112 >= 0xFFEF0001) {
                                if (value_12 > 0x7F) {
                                    value_22 = value_26;
                                    if (value_12 > 0x7FF) {
                                        if (value_12 > 0xFFFF) {
                                            text_1 = &value_27;
                                            vector_1.m128i_i32[0] = value_12;
                                            vector_1.m128i_i32[1] = value_12;
                                            vector_1.m128i_i32[2] = value_12;
                                            vector_1.m128i_i32[3] = value_12;
                                            src =
                                                v_pshufb(v_psrlvd(vector_1, (Vec128)html_block_ab5d60), (Vec128)block_ab7310).m128i_u32[0] &
                                                    0x3F3F3F0F |
                                                0x808080F0;
                                        } else {
                                            text_1 = (char *)&src + 3;
                                            LOW8(src) = (value_12 >> 12) | 0xE0;
                                            BYTE1(src) = (value_12 >> 6) & 0x3F | 0x80;
                                            BYTE2(src) = value_12 & 0x3F | 0x80;
                                        }
                                    } else {
                                        text_1 = (char *)&src + 2;
                                        LOW8(src) = (value_12 >> 6) | 0xC0;
                                        BYTE1(src) = value_12 & 0x3F | 0x80;
                                    }
                                } else {
                                    value_22 = value_26;
                                    LOW8(src) = value_12;
                                    text_1 = (char *)&src + 1;
                                }
                                value_5 = value_7 + 1;
                                value_23 = text_1 - (char *)p_src;
                                if (value_23 <= value_5 - value_22) {
                                    pointer_3 = pointer_2;
                                    pointer_6 = pointer_2;
                                    current_p_src = p_src;
                                    memcpy(pointer_3, p_src, value_23);
                                    p_src = current_p_src;
                                    pointer_2 = &pointer_6[value_23];
                                } else {
                                    value_5 = value_24;
                                    *pointer_2++ = 38;
                                }
                                value_3 = 0x1800004100000000LL;
                                goto LABEL_42;
                            }
                        }
                    }
                }
            LABEL_40:
                value_5 = value_24;
                *pointer_2 = 38;
            } else {
                *pointer_2 = value_4;
            }
            ++pointer_2;
        LABEL_42:
            value_2 = value_5;
        } while (value_5 < value_1);
    }
    return pointer_2 - (uint8 *)pointer_4;
}

// Pops the top open element and restores the style from before it.
char html_close_element_b9b30(void) {
    int current_html_stack_depth_v1003;
    int64 value_1, value_2, value_5, value_8;
    char value_3, value_4;
    uint64 value_6;
    uint32 value_7, value_9;
    int64 *pointer_1;
    uint8 *pointer_2;

    current_html_stack_depth_v1003 = html_stack_depth_v1003;
    value_1 = --html_stack_depth_v1003;
    pointer_1 = &html_element_stack_v1003[4 * value_1 + 2];
    html_hidden_depth_v1003 -= BYTE4(html_element_stack_v1003[4 * value_1 + 3]);
    html_preformatted_depth_v1003 -= BYTE5(html_element_stack_v1003[4 * value_1 + 3]);
    html_list_depths_v1003 = v_psubd((Vec128)(uint64)html_list_depths_v1003,
                                     v_pmovzxbd((Vec128) * (uint16 *)((char *)&html_element_stack_v1003[4 * value_1 + 3] + 7)))
                                 .m128i_u64[0];
    LOW8(value_2) = BYTE6(html_element_stack_v1003[4 * value_1 + 3]);
    if ((uint8)value_2)
        html_int_4e83668 = 0;
    html_current_style_v1003 = html_element_stack_v1003[4 * value_1 + 5];
    value_3 = *(uint8 *)pointer_1;
    if (*(uint8 *)pointer_1 == 108 && BYTE1(html_element_stack_v1003[4 * value_1 + 2]) == 105 &&
        !BYTE2(html_element_stack_v1003[4 * value_1 + 2]))
        html_list_marker_text_v1003[0] = 0;
    if (BYTE2(html_element_stack_v1003[4 * value_1 + 4])) {
        value_4 = 1;
        if ((uint8)value_2 || value_3 == 112 && !BYTE1(html_element_stack_v1003[4 * value_1 + 2]) ||
            !(uint32)strcmp(&html_element_stack_v1003[4 * value_1 + 2], "table"))
            goto LABEL_9;
        if (BYTE1(html_element_stack_v1003[4 * value_1 + 4])) {
            if (current_html_stack_depth_v1003 < 2) {
            LABEL_9:
                if ((uint32)html_pending_break_v1003) {
                    html_apply_text_style_b92b0(html_element_stack_v1003, &data_b4b110);
                    if (!has_html_pending_space_v1003) {
                        value_5 = html_element_stack_v1003[0];
                        value_6 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                        if (value_6 < 0x2FFA0) {
                            *(uint8 *)(html_element_stack_v1003[0] + value_6) = 10;
                            value_7 = *(uint32 *)((char *)0x30000LL + value_5) + 1;
                            *(uint32 *)((char *)0x30000LL + value_5) = value_7;
                            AT(uint8, value_5, value_7) = 0;
                        } else {
                            *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                            has_html_pending_space_v1003 = 1;
                        }
                    }
                    LOW8(value_2) = 1;
                    LOW32(html_pending_break_v1003) = 0;
                    html_line_width_v1003 = 0;
                } else {
                    LOW8(value_2) = html_line_width_v1003 == 0;
                }
                if (((uint8)value_2 & (uint8)value_4) == 1) {
                    value_2 = html_element_stack_v1003[0];
                    value_8 = *(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0]);
                    if (*(uint32 *)((char *)0x30000LL + html_element_stack_v1003[0])) {
                        if (!has_html_pending_space_v1003) {
                            if ((uint32)value_8 < 0x2FFA0) {
                                *(uint8 *)(html_element_stack_v1003[0] + value_8) = 10;
                                value_9 = *(uint32 *)((char *)0x30000LL + value_2) + 1;
                                *(uint32 *)((char *)0x30000LL + value_2) = value_9;
                                AT(uint8, value_2, value_9) = 0;
                            } else {
                                *(uint32 *)(html_element_stack_v1003[0] + 370032) = 1;
                                has_html_pending_space_v1003 = 1;
                            }
                        }
                        html_line_width_v1003 = 1;
                    }
                }
                HIGH32(html_pending_break_v1003) = 0;
                return value_2;
            }
            pointer_2 = (char *)&html_element_stack_v1003[4 * (uint32)value_1 - 1] - 6;
            while (*(pointer_2 - 2) != 108 || *(pointer_2 - 1) != 105 || *pointer_2) {
                LOW32(value_1) = value_1 - 1;
                pointer_2 -= 32;
                if ((int)value_1 <= 0)
                    goto LABEL_9;
            }
        }
        value_4 = 0;
        goto LABEL_9;
    }
    return value_2;
}

// Finds an attribute in a tag and copies its decoded value.
int64 html_get_attribute_b9d70(void *pointer_1, int64 arg_1, int64 text, int64 text_2, int64 arg_2) {
    uint64 value_1, value_2, value_3, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_18,
        value_19;
    uint64 value_20, value_22, value_23;
    int64 value_4, value_5, value_6, value_17, value_21, text_6, value_24;
    int value_14;
    char *text_1;
    char *text_3;
    char *text_4;
    char *text_5;

    value_1 = strlen((char *)text);
    if (arg_1) {
        value_24 = arg_2;
        text_6 = text_2;
        value_2 = value_1;
        text_1 = (char *)pointer_1 + 2;
        value_3 = 0;
        value_4 = 0x2000800100002600LL;
        value_5 = 0x100002600LL;
        value_6 = 0x800100002600LL;
        value_22 = value_1;
        while (2) {
            value_7 = value_3++;
            if (arg_1 > value_3)
                value_3 = arg_1;
            while (1) {
                value_8 = *((uint8 *)pointer_1 + value_7);
                if (value_8 > 0x2F || !_bittest64(&value_6, value_8))
                    break;
                if (++value_7 >= arg_1)
                    goto LABEL_8;
            }
            value_9 = value_7;
            if (value_7 < arg_1) {
                value_9 = value_7;
                while (1) {
                    value_10 = *((uint8 *)pointer_1 + value_9);
                    if (value_10 <= 0x3D) {
                        if (_bittest64(&value_4, value_10))
                            break;
                    }
                    if (arg_1 == ++value_9) {
                        value_9 = arg_1;
                        value_3 = arg_1;
                        goto LABEL_23;
                    }
                }
            }
            if (value_9 >= arg_1) {
                value_3 = value_9;
            } else {
                value_11 = value_9 + 2;
                text_3 = &text_1[value_9];
                value_3 = value_9;
                while (1) {
                    value_12 = *((uint8 *)pointer_1 + value_3);
                    if (value_12 > 0x3D)
                        break;
                    if (!_bittest64(&value_5, value_12)) {
                        if (value_12 != 61)
                            break;
                        value_15 = value_3 + 1;
                        if (value_3 + 1 >= arg_1) {
                        LABEL_44:
                            value_3 = value_15;
                            if (value_15 < arg_1) {
                                while (1) {
                                    value_20 = *((uint8 *)pointer_1 + value_3);
                                    if (value_20 <= 0x20) {
                                        if (_bittest64(&value_5, value_20))
                                            break;
                                    }
                                    if (arg_1 == ++value_3)
                                        goto LABEL_34;
                                }
                            }
                        LABEL_49:
                            text_4 = (char *)pointer_1 + value_15;
                            value_13 = value_3 - value_15;
                        } else {
                            while (1) {
                                value_16 = (uint8) * ((char *)pointer_1 + value_11 - 1);
                                if (value_16 > 0x27)
                                    goto LABEL_43;
                                if (!_bittest64(&value_5, value_16))
                                    break;
                                ++text_3;
                                if (value_11++ >= arg_1) {
                                    value_15 = arg_1;
                                LABEL_34:
                                    value_3 = arg_1;
                                    goto LABEL_49;
                                }
                            }
                            value_17 = 0x8400000000LL;
                            if (!_bittest64(&value_17, value_16)) {
                            LABEL_43:
                                value_15 = value_11 - 1;
                                goto LABEL_44;
                            }
                            value_18 = value_11;
                            if (value_11 < arg_1) {
                                value_18 = value_11;
                                while (*text_3 != (uint8)value_16) {
                                    ++value_18;
                                    ++text_3;
                                    if (value_18 >= arg_1) {
                                        value_18 = arg_1;
                                        break;
                                    }
                                }
                            }
                            value_19 = value_18;
                            text_4 = (char *)pointer_1 + value_11;
                            value_3 = value_18 + 1;
                            value_13 = value_19 - value_11;
                        }
                        goto LABEL_25;
                    }
                    ++value_3;
                    ++value_11;
                    ++text_3;
                    if (arg_1 == value_3) {
                        value_3 = arg_1;
                        break;
                    }
                }
            }
        LABEL_23:
            if (value_9 == value_7) {
            LABEL_8:
                ++value_3;
                goto LABEL_9;
            }
            text_4 = &byte_a816a4;
            value_13 = 0;
        LABEL_25:
            if (!(value_7 + value_2 - value_9)) {
                value_23 = value_13;
                text_5 = (char *)text_4;
                value_14 = strncasecmp((char *)pointer_1 + value_7, (char *)text, value_2);
                value_2 = value_22;
                value_4 = 0x2000800100002600LL;
                text_1 = (char *)pointer_1 + 2;
                if (!value_14) {
                    value_21 = value_24 - 1;
                    if (value_23 < value_24 - 1)
                        value_21 = value_23;
                    *(uint8 *)(text_6 + html_decode_entities_b9780(text_5, value_21, text_6)) = 0;
                    return 1;
                }
            }
        LABEL_9:
            if (value_3 < arg_1)
                continue;
            break;
        }
    }
    return 0;
}

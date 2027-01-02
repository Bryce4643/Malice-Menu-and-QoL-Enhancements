// ============================================================================
//  Video Decode
//  Decodes video and sound with FFmpeg and hands the frames on to the menu.
//
//  In this file:
//    Video Frames                                 5
//    Media Decoder                                6
//    Memory Video                                 5
//    Built Again For Game 1.003.001               11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Video Frames
// ============================================================================

extern Vec256 ymmword_36C1198;
extern Vec256 ymmword_36C11B8;
extern Vec256 ymmword_36C11D8;
extern Vec256 ymmword_36C1018;
extern Vec256 ymmword_36C0FF8;
extern Vec256 ymmword_36C10F8;
extern Vec256 ymmword_36C10D8;

// Sets up and announces the ring of I420 video frames for the menu.
int64 publish_video_ring(uint32 *pointer_1, uint16 *pointer_2, uint16 *pointer_3) {
    uint32 value_1, value_2, value_3;
    int16 value_4, value_5, value_7;
    int64 result;
    uint16 value_6;

    if ((uint8)header_video_flags && !*pointer_1) {
        LOW8(ymmword_36C1018.m256_f32[1]) |= 1u;
        if (!is_direct_memory_access_enabled) {
            ((int64 (*)())write_game_memory)((void *)pid, header_video_address + 4120, (int64)&ymmword_36C0FF8.m256_f32[6], 28);
            if (!BYTE1(header_video_flags))
                goto LABEL_12;
            goto LABEL_6;
        }
        ((int64 (*)())copy_game_memory_direct)(header_video_address + 4120, (int64)&ymmword_36C0FF8.m256_f32[6], 0x1Cu, 1);
    }
    if (!BYTE1(header_video_flags))
        goto LABEL_12;
LABEL_6:
    if (!pointer_1[1]) {
        LOW8(ymmword_36C10F8.m256_f32[1]) |= 1u;
        if (is_direct_memory_access_enabled)
            ((int64 (*)())copy_game_memory_direct)(header_video_address + 4148, (int64)&ymmword_36C10D8.m256_f32[6], 0x1Cu, 1);
        else
            ((int64 (*)())write_game_memory)((void *)pid, header_video_address + 4148, (int64)&ymmword_36C10D8.m256_f32[6], 28);
    }
LABEL_12:
    *(&header_video_ring_header + 1) = (void *)1145656904;
    if (is_direct_memory_access_enabled)
        ((int64 (*)())copy_game_memory_direct)(header_video_address + 6144, (int64)(&header_video_ring_header + 1), 8u, 1);
    else
        ((int64 (*)())write_game_memory)((void *)pid, header_video_address + 6144, (int64)(&header_video_ring_header + 1), 8);
    *(uint128 *)&ymmword_36C11D8.m256_f32[4] = 0u;
    header_video_slot_tail = 0u;
    *(uint128 *)&ymmword_36C11B8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C11D8.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1198.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C11B8.m256_f32 = 0u;
    *(&size + 1) = 0u;
    *(uint128 *)ymmword_36C1198.m256_f32 = 0u;
    LOW8(header_video_flags) = *(uint8 *)pointer_1;
    *(&size + 2) = *pointer_1;
    if (*(&size + 2)) {
        *((uint16 *)&header_video_ring_header + 12) = *pointer_2;
        *((uint16 *)&header_video_ring_header + 14) = *pointer_3;
        value_1 = (((3 * *((uint16 *)&header_video_ring_header + 14) * (uint32)*pointer_2) >> 1) + 4095) & 0xFFFFF000;
    } else {
        *((uint16 *)&header_video_ring_header + 12) = 0;
        *((uint16 *)&header_video_ring_header + 14) = 0;
        value_1 = 0;
    }
    size = value_1;
    if (*pointer_1) {
        *(&header_video_frames_a + 2) = 0;
        *(uint64 *)&ymmword_36C0FF8.m256_f32[4] = 0;
        LOW32(ymmword_36C0FF8.m256_f32[0]) = 1;
        value_2 = 8;
        if (0xD0000 / value_1 < 8)
            value_2 = 0xD0000 / value_1;
        ((long (*)())free_thunk)(header_video_buffer);
        header_video_buffer = ((void *(*)())malloc_thunk)(size);
        if (!header_video_buffer)
            value_2 = 0;
    } else {
        value_2 = 8;
    }
    BYTE1(header_video_flags) = *((uint8 *)pointer_1 + 4);
    *(&size + 3) = pointer_1[1];
    if (*(&size + 3)) {
        *((uint16 *)&header_video_ring_header + 13) = pointer_2[1];
        *((uint16 *)&header_video_ring_header + 15) = pointer_3[1];
        value_3 = (((3 * *((uint16 *)&header_video_ring_header + 15) * (uint32)pointer_2[1]) >> 1) + 4095) & 0xFFFFF000;
    } else {
        value_3 = 0;
        *((uint16 *)&header_video_ring_header + 13) = 0;
        *((uint16 *)&header_video_ring_header + 15) = 0;
    }
    *(&size + 1) = value_3;
    if (pointer_1[1]) {
        *(&header_video_frames_b + 2) = 0;
        *(uint64 *)&ymmword_36C10D8.m256_f32[4] = 0;
        LOW32(ymmword_36C10D8.m256_f32[0]) = 1;
        if (0x50000 / value_3 < value_2)
            value_2 = 0x50000 / value_3;
        ((long (*)())free_thunk)(header_video_ring_header);
        header_video_ring_header = ((void *(*)())malloc_thunk)(*(&size + 1));
        if (!header_video_ring_header)
            value_2 = 0;
    }
    if (!*pointer_1) {
        if (pointer_1[1] && value_2 >= 3)
            goto LABEL_42;
    LABEL_40:
        ((long (*)())close_memory_video)(header_video_clock_a);
        ((long (*)())free_thunk)(header_video_buffer);
        header_video_clock_a = 0;
        header_video_buffer = 0;
        LOW8(header_video_flags) = 0;
        ((long (*)())close_memory_video)(header_video_clock_b);
        result = AS(int64, ((int64 (*)())free_thunk)(header_video_ring_header));
        header_video_clock_b = 0;
        BYTE1(header_video_flags) = 0;
        is_header_video_open = 0;
        *(uint128 *)ymmword_36C11D8.m256_f32 = 0u;
        *(uint128 *)&header_video_ring_header = 0u;
        *((uint128 *)&header_video_ring_header + 1) = 0u;
        size = 0u;
        *(&size + 1) = 0u;
        *(uint128 *)ymmword_36C1198.m256_f32 = 0u;
        *(uint128 *)&ymmword_36C1198.m256_f32[4] = 0u;
        *(uint128 *)ymmword_36C11B8.m256_f32 = 0u;
        *(uint128 *)&ymmword_36C11B8.m256_f32[4] = 0u;
        *(uint128 *)&ymmword_36C11D8.m256_f32[4] = 0u;
        header_video_slot_tail = 0u;
        return result;
    }
    if (value_2 <= 2)
        goto LABEL_40;
    value_4 = *pointer_2;
    value_5 = *pointer_3;
    *(uint64 *)&ymmword_36C0FF8.m256_f32[6] = 2;
    ymmword_36C1018.m256_f32[0] = -1.004043e17;
    LOW32(ymmword_36C1018.m256_f32[1]) = (LOW32(ymmword_36C1018.m256_f32[1]) | 1) + 1;
    LOW16(ymmword_36C1018.m256_f32[2]) = value_4;
    HIGH16(ymmword_36C1018.m256_f32[2]) = value_5;
    LOW16(ymmword_36C1018.m256_f32[3]) = value_4;
    HIGH16(ymmword_36C1018.m256_f32[3]) = value_5;
    LOW32(ymmword_36C1018.m256_f32[4]) = 900;
    if (is_direct_memory_access_enabled) {
        copy_game_memory_direct(header_video_address + 4120, (int64)&ymmword_36C0FF8.m256_f32[6], 0x1Cu, 1);
        if (!pointer_1[1])
            goto LABEL_45;
    } else {
        write_game_memory((void *)pid, header_video_address + 4120, (int64)&ymmword_36C0FF8.m256_f32[6], 28);
        if (!pointer_1[1])
            goto LABEL_45;
    }
LABEL_42:
    value_6 = pointer_2[1];
    value_7 = pointer_3[1];
    *(uint64 *)&ymmword_36C10D8.m256_f32[6] = 2;
    ymmword_36C10F8.m256_f32[0] = -7.3028336e18;
    LOW32(ymmword_36C10F8.m256_f32[1]) = (LOW32(ymmword_36C10F8.m256_f32[1]) | 1) + 1;
    LOW16(ymmword_36C10F8.m256_f32[2]) = value_6;
    HIGH16(ymmword_36C10F8.m256_f32[2]) = value_7;
    LOW16(ymmword_36C10F8.m256_f32[3]) = value_6;
    HIGH16(ymmword_36C10F8.m256_f32[3]) = value_7;
    LOW32(ymmword_36C10F8.m256_f32[4]) = 900;
    if (is_direct_memory_access_enabled)
        copy_game_memory_direct(header_video_address + 4148, (int64)&ymmword_36C10D8.m256_f32[6], 0x1Cu, 1);
    else
        write_game_memory((void *)pid, header_video_address + 4148, (int64)&ymmword_36C10D8.m256_f32[6], 28);
LABEL_45:
    *(&header_video_ring_header + 2) = (void *)header_video_tsc_rate;
    *((uint32 *)&header_video_ring_header + 3) = value_2;
    if (is_direct_memory_access_enabled)
        copy_game_memory_direct(header_video_address + 6144, (int64)(&header_video_ring_header + 1), 0xA8u, 1);
    else
        write_game_memory((void *)pid, header_video_address + 6144, (int64)(&header_video_ring_header + 1), 168);
    return log_printf("hdrpic: video ring %u x (%dx%d, %dx%d) I420", value_2, *((uint16 *)&header_video_ring_header + 12),
                      *((uint16 *)&header_video_ring_header + 14), *((uint16 *)&header_video_ring_header + 13),
                      *((uint16 *)&header_video_ring_header + 15));
}

// Decoder callback that keeps the stream's format information.
int64 store_video_format(void *pointer_1, int64 arg_1) {
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;

    result = AT(uint64, arg_1, 96);
    *((uint64 *)pointer_1 + 19) = result;
    wide_2 = AT(uint128, arg_1, 16);
    wide_1 = *(uint128 *)arg_1;
    wide_4 = AT(uint128, arg_1, 48);
    wide_3 = AT(uint128, arg_1, 32);
    wide_5 = AT(uint128, arg_1, 80);
    *(uint128 *)((char *)pointer_1 + 120) = AT(uint128, arg_1, 64);
    *(uint128 *)((char *)pointer_1 + 136) = wide_5;
    *(uint128 *)((char *)pointer_1 + 88) = wide_3;
    *(uint128 *)((char *)pointer_1 + 104) = wide_4;
    *(uint128 *)((char *)pointer_1 + 56) = wide_1;
    *(uint128 *)((char *)pointer_1 + 72) = wide_2;
    *((uint32 *)pointer_1 + 7) = 1;
    return result;
}

// Decoder callback that returns a frame buffer if one is free and large enough.
int64 get_free_video_frame(uint32 *pointer_1, int arg_1, int arg_2) {
    int64 value_1;

    if ((uint32)(pointer_1[18523] - pointer_1[18522]) > 3)
        return 0;
    if (arg_1 > pointer_1[12])
        return 0;
    if (arg_2 > pointer_1[13])
        return 0;
    value_1 = 3LL * (pointer_1[18523] & 3);
    pointer_1[2 * value_1 + 18500] = arg_1;
    pointer_1[2 * value_1 + 18501] = arg_2;
    return *(uint64 *)&pointer_1[2 * value_1 + 18498];
}

// Decoder callback that queues a finished frame.
int64 submit_video_frame(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 3LL * (AT(uint32, arg_1, 74092) & 3);
    *(uint64 *)(arg_1 + 24LL * ((AT(uint32, arg_1, 74092))++ & 3) + 74008) = arg_2;
    return result;
}

// Thread that starts the decoder on the downloaded stream.
void *run_stream_decode_thread(uint32 *pointer_1) {
    int128 wide_1;
    uint64 buffer_1[8];
    void *current_read_sound_stream_buffer;

    log_tv_message("diag: decode thread up", buffer_1[0]);
    buffer_1[0] = pointer_1;
    buffer_1[1] = &read_video_stream_buffer;
    buffer_1[2] = is_playback_cancelled;
    buffer_1[3] = store_video_format;
    buffer_1[4] = get_free_video_frame;
    buffer_1[5] = submit_video_frame;
    buffer_1[6] = get_audio_queue_space;
    buffer_1[7] = write_audio_queue;
    wide_1 = 0u;
    current_read_sound_stream_buffer = &read_sound_stream_buffer;
    pointer_1[9] = run_media_decoder(buffer_1, pointer_1[12], pointer_1[13]);
    pointer_1[6] = 1;
    return 0;
}

// ============================================================================
//  Media Decoder
// ============================================================================

extern _UNKNOWN loc_E0F;

// Opens a stream with FFmpeg and decodes its picture and sound. Careful: this C does not know where the original
// gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 run_media_decoder(uint64 *pointer_1, int arg_1, int arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    void (*value_10)(char *, ...);
    uint32 value_11;
    char *text_1;
    int64 value_12;
    bool value_13;
    int value_14;
    bool value_15;
    int64 (*current_ffmpeg_log_function)(char *, ...);
    uint32 value_16;
    uint32 value_17;
    uint32 value_18;
    char *text;
    uint32 value_19;
    uint64 **pointer_5;
    uint64 *pointer_6;
    void *pointer_7;
    int64 value_20;
    int64 (*current_seek_media_input)(uint64 **, int64, int);
    int64 value_21;
    uint64 *pointer_8;
    uint64 *pointer_9;
    uint32 value_22;
    char **pointer_10;
    char *text_2;
    int64 (*current_ffmpeg_log_function_2)(char *, ...);
    char *text_3;
    int value_23;
    int64 value_24;
    int64 value_25;
    uint64 *pointer_11;
    int64 value_26;
    int value_27;
    int64 value_28;
    uint32 value_29;
    int value_30;
    int64 value_31;
    void (*value_32)(char *, ...);
    int value_33;
    uint64 *pointer_12;
    void (*value_34)(char *, ...);
    uint64 value_35;
    int *pointer_13;
    int value_36;
    char *text_4;
    uint64 value_37;
    int64 value_38;
    int64 value_39;
    uint32 value_40;
    uint32 value_41;
    bool value_42;
    Vec128 vector_1;
    int64 value_43;
    Vec128 vector_2;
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
    int64 value_44;
    Vec128 vector_13;
    int32 *pointer_14;
    int64 value_45;
    Vec128 vector_14;
    Vec128 vector_15;
    Vec128 vector_16;
    Vec128 vector_17;
    Vec128 vector_18;
    Vec128 vector_19;
    Vec128 vector_20;
    int64 value_46;
    int64 value_47;
    int64 value_48;
    int64 value_49;
    int64 value_50;
    Vec128 vector_21;
    Vec128 vector_22;
    Vec128 vector_23;
    int value_51;
    uint32 value_52;
    int (*value_53)(uint64, uint64, uint64);
    void *pointer_15;
    int64 value_54;
    int64 value_55;
    uint64 *pointer_16;
    uint64 *pointer_17;
    uint64 *pointer_18;
    int value_56;
    int64 value_57;
    uint64 *pointer_19;
    int64 value_58;
    uint64 *pointer_20;
    int64 value_59;
    uint32 *pointer_21;
    int value_60;
    char *text_5;
    int64 value_61;
    int64 value_62;
    int64 value_63;
    uint32 *pointer_22;
    int value_64;
    int value_65;
    char *text_6;
    int value_66;
    double amount_1;
    uint64 *pointer_23;
    int64 value_67;
    int64 value_68;
    int64 value_69;
    int64 value_70;
    int64 value_71;
    int64 value_72;
    uint64 *pointer_24;
    char *codec_name_2;
    int64 value_73;
    int64 value_74;
    int64 value_75;
    int64 value_76;
    int64 value_77;
    uint64 *pointer_25;
    uint64 *pointer_26;
    uint64 value_78;
    int value_79;
    int64 value_80;
    double amount_2;
    int i;
    int64 value_81;
    int64 value_82;
    int64 value_83;
    int64 value_84;
    int64 value_85;
    int64 value_86;
    int64 value_87;
    int64 value_88;
    uint64 *pointer_27;
    uint64 *pointer_28;
    int value_89;
    int value_90;
    int value_91;
    int value_92;
    int value_93;
    int value_94;
    int64 value_95;
    int64 value_96;
    uint32 *pointer_29;
    uint32 value_97;
    void (*value_98)(char *, ...);
    uint32 value_99;
    uint64 *pointer_30;
    int value_100;
    int64 value_101;
    int value_102;
    int64 value_103;
    BOOL value_104;
    int value_105;
    int64 value_106;
    int64 value_107;
    int64 value_108;
    int value_109;
    int64 value_110;
    int value_111;
    uint32 value_112;
    int value_113;
    void (*value_114)(char *, ...);
    uint32 value_115;
    int value_116;
    int value_117;
    int value_118;
    int value_119;
    uint64 *pointer_31;
    uint64 *pointer_32;
    int64 value_120;
    int64 value_121;
    uint64 *pointer_33;
    char *text_7;
    uint64 *pointer_34;
    int value_122;
    char *text_8;
    int64 value_123;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    int64 value_124;
    uint64 *pointer_35;
    int64 value_125;
    int64 value_126;
    int64 value_127;
    int64 value_128;
    int64 value_129;
    int64 value_130;
    int64 value_131;
    int value_132;
    int64 value_133;
    int value_134;
    int value_135;
    uint64 **pointer_36;
    int value_136;
    int value_137;
    int64 value_138;
    int64 value_139;
    int value_140;
    int64 value_141;
    uint64 *pointer_37;
    int64 value_142;
    int value_143;
    uint32 *pointer_38;
    int64 value_144;
    int value_145;
    uint32 value_146;
    void (*value_147)(char *, ...);
    uint32 value_148;
    void (*value_149)(char *, ...);
    int value_150;
    int64 value_151;
    int64 value_152;
    double amount_3;
    uint32 value_153;
    char *codec_name;
    char *text_14;
    char *text_15;
    Vec256 vector_24;
    Vec256 vector_25;
    Vec256 vector_26;
    int64 value_154;
    int64 value_155;
    int64 value_156;
    int64 value_157;
    int64 value_158;
    uint128 *pointer_39;
    int64 value_159;
    uint64 *pointer_40;
    int64 value_160;
    Vec256 vector_27;
    int64 value_161;
    int64 value_162;
    char s[16];
    int64 value_163;
    int64 value_164;
    int64 value_165;
    int64 value_166;
    double amount_4;
    int64 value_167;
    uint64 *pointer_41;
    void *ptr_;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_69 = 0;
    value_70 = 0;
    value_71 = 0;
    value_72 = 0;
    value_81 = 0;
    value_82 = 0;
    value_83 = 0;
    value_84 = 0;
    value_85 = 0;
    value_86 = 0;
    value_87 = 0;
    value_88 = 0;
    pointer_2 = pointer_1;
    value_1 = 8552;
    pointer_3 = calloc(1u, 0x2168u);
    value_154 = 0;
    memset(&vector_26, 0, sizeof(vector_26));
    memset(&vector_25, 0, sizeof(vector_25));
    memset(&vector_24, 0, sizeof(vector_24));
    if (!pointer_3)
        return 5;
    pointer_4 = pointer_3;
    sub_839460(4294967288LL, 8552, value_2, value_3, value_4, value_5, 0.0, *(uint64 *)vector_24.m256_f32,
               *(uint64 *)&vector_24.m256_f32[2], *(uint64 *)&vector_24.m256_f32[4], *(uint64 *)&vector_24.m256_f32[6],
               *(uint64 *)vector_25.m256_f32, *(uint64 *)&vector_25.m256_f32[2], *(uint64 *)&vector_25.m256_f32[4],
               *(uint64 *)&vector_25.m256_f32[6], *(uint64 *)vector_26.m256_f32, *(uint64 *)&vector_26.m256_f32[2],
               *(uint64 *)&vector_26.m256_f32[4], *(uint64 *)&vector_26.m256_f32[6], value_154);
    ptr_ = pointer_4;
    pointer_41 = pointer_1;
    if (ffmpeg_log_function) {
        sub_839460(24, 8552, value_6, value_7, value_8, value_9, 0.0, *(uint64 *)vector_24.m256_f32, *(uint64 *)&vector_24.m256_f32[2],
                   *(uint64 *)&vector_24.m256_f32[4], *(uint64 *)&vector_24.m256_f32[6], *(uint64 *)vector_25.m256_f32,
                   *(uint64 *)&vector_25.m256_f32[2], *(uint64 *)&vector_25.m256_f32[4], *(uint64 *)&vector_25.m256_f32[6],
                   *(uint64 *)vector_26.m256_f32, *(uint64 *)&vector_26.m256_f32[2], *(uint64 *)&vector_26.m256_f32[4],
                   *(uint64 *)&vector_26.m256_f32[6], value_154);
        sub_839470(log_ffmpeg_message);
        value_10 = (void (*)(char *, ...))ffmpeg_log_function;
        value_11 = sub_82E870();
        text_1 = (char *)sub_4A4F20();
        value_1 = value_11;
        pointer_4 = ptr_;
        value_10("dec: cpu flags 0x%x, %s", value_1, text_1);
        pointer_2 = pointer_41;
    }
    *pointer_4 = pointer_2;
    *((uint32 *)pointer_4 + 2) = arg_1;
    *((uint32 *)pointer_4 + 3) = arg_2;
    pointer_4[6] = -1;
    pointer_4[10] = library_832640();
    pointer_4[11] = library_832640();
    value_12 = sub_468EC0();
    value_13 = pointer_4[10] == 0;
    value_14 = 5;
    value_162 = value_12;
    pointer_40 = pointer_4 + 11;
    if (!value_13 && pointer_4[11])
        value_14 = 5 * (value_12 == 0);
    value_15 = (sub_4A4F10() & 0xFFFF0000) == 0x3F0000 && (sub_1C0A50() & 0xFFFF0000) == 0x3F0000 && (sub_872770() & 0xFFFF0000) == 3997696;
    current_ffmpeg_log_function = ffmpeg_log_function;
    if (ffmpeg_log_function) {
        value_16 = (uint32)sub_4A4F10() >> 16;
        value_17 = (uint32)sub_1C0A50() >> 16;
        value_18 = sub_872770();
        text = "MISMATCH, not decoding";
        value_1 = 63;
        if (value_15)
            text = "ok";
        current_ffmpeg_log_function("dec: headers avcodec %d avformat %d avutil %d, library %u %u %u: %s", 63, 63, 61, value_16, value_17,
                                    HIGH16(value_18), text);
    }
    value_19 = 5;
    if (value_15)
        value_19 = value_14;
    media_decoder_stage = 1;
    pointer_5 = (uint64 **)ptr_;
    pointer_6 = pointer_41;
    if (!value_19) {
        pointer_7 = (void *)sub_83AFB0(0x8000);
        value_159 = 0;
        value_20 = sub_1BB9C0();
        *((uint64 *)ptr_ + 2) = value_20;
        if (!pointer_7 || !value_20)
            goto LABEL_30;
        current_seek_media_input = seek_media_input;
        if (!(*pointer_5)[8])
            current_seek_media_input = 0;
        value_1 = 0x8000;
        value_21 = sub_175430((uint32)pointer_7, 0x8000, 0, (uint32)pointer_5, (uint32)read_media_input, 0, current_seek_media_input);
        pointer_5[3] = (uint64 *)value_21;
        if (!value_21) {
        LABEL_30:
            free_2(pointer_7);
        LABEL_31:
            value_19 = 5;
            goto LABEL_155;
        }
        value_167 = (int64)(pointer_5 + 2);
        pointer_8 = pointer_5[2];
        pointer_8[4] = value_21;
        pointer_8[27] = check_media_interrupt;
        pointer_8[28] = pointer_5;
        pointer_9 = pointer_5[2];
        pointer_9[17] = 0x200000;
        pointer_9[18] = 2000000;
        sub_82FC70(&value_159, "merge_pmt_versions", "1", 0);
        media_decoder_stage = 2;
        if (ffmpeg_log_function)
            ffmpeg_log_function("diag: dec open_input");
        value_1 = 0;
        value_22 = sub_177B50(pointer_5 + 2, 0, 0, &value_159);
        sub_830170(&value_159);
        if ((value_22 & 0x80000000) != 0) {
            if ((*pointer_5)[8]) {
                sub_830E80(value_22, media_decoder_error_text, 80);
                pointer_5 = (uint64 **)ptr_;
                value_1 = 64;
                snprintf((char *)&vector_24.m256_f32[5], 0x40u, "format not supported (%s)", media_decoder_error_text);
            }
            current_ffmpeg_log_function_2 = ffmpeg_log_function;
            if (!ffmpeg_log_function)
                goto LABEL_48;
            sub_830E80(value_22, media_decoder_error_text, 80);
            text_3 = "dec: open_input: %d (%s)";
            value_1 = value_22;
        } else {
            media_decoder_stage = 3;
            if (ffmpeg_log_function) {
                pointer_10 = (char **)pointer_5[2][1];
                if (pointer_10)
                    text_2 = *pointer_10;
                else
                    text_2 = "?";
                ffmpeg_log_function("diag: dec find_stream_info (%s)", text_2);
            }
            value_1 = 0;
            value_23 = sub_17A940(pointer_5[2], 0);
            if (value_23 >= 0) {
                if ((*pointer_5)[8]) {
                    value_24 = (*pointer_5)[9];
                    value_25 = 0;
                    pointer_11 = pointer_5[2];
                    if (!__OFSUB__(-pointer_11[12], 1))
                        value_25 = pointer_11[12];
                    *(uint64 *)&vector_26.m256_f32[6] = pointer_11[13] & ~((int64)pointer_11[13] >> 63);
                    if (value_24 > 0) {
                        value_26 = value_24 + value_25;
                        value_27 = sub_1BFCD0(pointer_11, 0xFFFFFFFFLL, 0x8000000000000000LL, value_26, value_26, 0);
                        value_28 = (int64)*pointer_5;
                        if (value_27 < 0) {
                            value_31 = AT(uint64, value_28, 72);
                            value_32 = (void (*)(char *, ...))ffmpeg_log_function;
                            if (value_31 > 0 && ffmpeg_log_function != 0) {
                                value_33 = value_27;
                                sub_830E80((uint32)value_27, media_decoder_error_text, 80);
                                value_32("dec: seek to %lld us: %d (%s), from the start", value_31, value_33, media_decoder_error_text);
                            }
                        } else {
                            pointer_5[1053] = (uint64 *)sub_83A000(value_26, 0xF424000000001LL, 0x15F9000000001LL);
                            pointer_5[1052] = (uint64 *)0x100000001LL;
                            value_154 = AT(uint64, value_28, 72);
                        }
                    }
                }
                pointer_12 = pointer_5[2];
                if (*((uint32 *)pointer_12 + 11)) {
                    value_34 = (void (*)(char *, ...))ffmpeg_log_function;
                    value_35 = 0;
                    do {
                        if (value_34) {
                            pointer_13 = *(int **)(*(uint64 *)(pointer_12[6] + 8 * value_35) + 16LL);
                            value_36 = *pointer_13;
                            text_4 = (char *)library_4a4120((uint32)pointer_13[1]);
                            value_34("dec: stream %u: type %d codec %s %dx%d rate %d ch %d fmt %d", value_35, value_36, text_4,
                                     pointer_13[18], pointer_13[19], pointer_13[38], pointer_13[33], pointer_13[11]);
                            value_34 = (void (*)(char *, ...))ffmpeg_log_function;
                            pointer_12 = *(uint64 **)value_167;
                        } else {
                            value_34 = 0;
                        }
                        value_37 = *((uint32 *)pointer_12 + 11);
                        ++value_35;
                    } while (value_35 < value_37);
                    pointer_5 = (uint64 **)ptr_;
                    value_164 = 0;
                    value_165 = 0;
                    if (value_37) {
                        value_38 = pointer_12[6];
                        if ((uint32)value_37 < 4) {
                            value_39 = 0;
                            value_40 = 0;
                            value_41 = 0;
                            do {
                            LABEL_71:
                                value_51 = **(uint32 **)(*(uint64 *)(value_38 + 8 * value_39) + 16LL);
                                value_40 += value_51 == 0;
                                ++value_39;
                                value_41 += value_51 == 1;
                            } while (value_37 != value_39);
                        LABEL_72:
                            value_42 = value_40 != 0;
                            goto LABEL_73;
                        }
                        if ((uint32)value_37 >= 0x10) {
                            vector_1.m128i_i32[0] = 1;
                            vector_1.m128i_i32[1] = 1;
                            vector_1.m128i_i32[2] = 1;
                            vector_1.m128i_i32[3] = 1;
                            value_43 = 0;
                            vector_2 = AS(Vec128, 0u);
                            vector_3 = AS(Vec128, 0u);
                            vector_4 = AS(Vec128, 0u);
                            vector_5 = AS(Vec128, 0u);
                            vector_6 = AS(Vec128, 0u);
                            vector_7 = AS(Vec128, 0u);
                            vector_8 = AS(Vec128, 0u);
                            vector_9 = AS(Vec128, 0u);
                            value_39 = (uint32)value_37 & 0xFFFFFFF0;
                            do {
                                vector_10.m128i_i32[0] = **(uint32 **)(AT(uint64, value_38, value_43) + 16LL);
                                vector_10.m128i_i32[1] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 8) + 16LL);
                                vector_10.m128i_i32[2] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 16) + 16LL);
                                vector_10.m128i_i32[3] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 24) + 16LL);
                                vector_11.m128i_i32[0] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 32) + 16LL);
                                vector_11.m128i_i32[1] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 40) + 16LL);
                                vector_2 = v_psubd(vector_2, v_pcmpeqd(vector_10, (Vec128)0LL));
                                vector_6 = v_psubd(vector_6, v_pcmpeqd(vector_10, vector_1));
                                vector_11.m128i_i32[2] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 48) + 16LL);
                                vector_11.m128i_i32[3] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 56) + 16LL);
                                vector_12.m128i_i32[0] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 64) + 16LL);
                                vector_12.m128i_i32[1] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 72) + 16LL);
                                vector_3 = v_psubd(vector_3, v_pcmpeqd(vector_11, (Vec128)0LL));
                                vector_7 = v_psubd(vector_7, v_pcmpeqd(vector_11, vector_1));
                                vector_12.m128i_i32[2] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 80) + 16LL);
                                vector_12.m128i_i32[3] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 88) + 16LL);
                                value_44 = *(uint64 *)(value_38 + value_43 + 112);
                                vector_13.m128i_i32[0] = **(uint32 **)(*(uint64 *)(value_38 + value_43 + 96) + 16LL);
                                pointer_14 = *(int32 **)(*(uint64 *)(value_38 + value_43 + 104) + 16LL);
                                value_45 = *(uint64 *)(value_38 + value_43 + 120);
                                value_43 += 128;
                                vector_13.m128i_i32[1] = *pointer_14;
                                vector_4 = v_psubd(vector_4, v_pcmpeqd(vector_12, (Vec128)0LL));
                                vector_8 = v_psubd(vector_8, v_pcmpeqd(vector_12, vector_1));
                                vector_13.m128i_i32[2] = **(uint32 **)(value_44 + 16);
                                vector_13.m128i_i32[3] = **(uint32 **)(value_45 + 16);
                                vector_5 = v_psubd(vector_5, v_pcmpeqd(vector_13, (Vec128)0LL));
                                vector_9 = v_psubd(vector_9, v_pcmpeqd(vector_13, vector_1));
                            } while ((uint64)((uint32)value_37 >> 4) << 7 != value_43);
                            vector_14 = v_paddd(v_paddd(vector_5, vector_4), v_paddd(vector_3, vector_2));
                            vector_15 = v_paddd(vector_14, v_pshufd(vector_14, 238));
                            value_40 = v_paddd(vector_15, v_pshufd(vector_15, 85)).m128i_u32[0];
                            vector_16 = v_paddd(v_paddd(vector_9, vector_8), v_paddd(vector_7, vector_6));
                            vector_17 = v_paddd(vector_16, v_pshufd(vector_16, 238));
                            value_41 = v_paddd(vector_17, v_pshufd(vector_17, 85)).m128i_u32[0];
                            if ((uint32)value_39 == (uint32)value_37)
                                goto LABEL_72;
                            if ((value_37 & 0xC) == 0)
                                goto LABEL_71;
                        } else {
                            value_39 = 0;
                            value_40 = 0;
                            value_41 = 0;
                        }
                        vector_18.m128i_i32[0] = 1;
                        vector_18.m128i_i32[1] = 1;
                        vector_18.m128i_i32[2] = 1;
                        vector_18.m128i_i32[3] = 1;
                        vector_19 = (Vec128)value_40;
                        vector_20 = (Vec128)value_41;
                        value_46 = value_39;
                        value_39 = (uint32)value_37 & 0xFFFFFFFC;
                        do {
                            value_47 = *(uint64 *)(value_38 + 8 * value_46);
                            value_48 = *(uint64 *)(value_38 + 8 * value_46 + 8);
                            value_49 = *(uint64 *)(value_38 + 8 * value_46 + 16);
                            value_50 = *(uint64 *)(value_38 + 8 * value_46 + 24);
                            value_46 += 4;
                            vector_21.m128i_i32[0] = **(uint32 **)(value_47 + 16);
                            vector_21.m128i_i32[1] = **(uint32 **)(value_48 + 16);
                            vector_21.m128i_i32[2] = **(uint32 **)(value_49 + 16);
                            vector_21.m128i_i32[3] = **(uint32 **)(value_50 + 16);
                            vector_19 = v_psubd(vector_19, v_pcmpeqd(vector_21, (Vec128)0LL));
                            vector_20 = v_psubd(vector_20, v_pcmpeqd(vector_21, vector_18));
                        } while (value_39 != value_46);
                        vector_22 = v_paddd(vector_19, v_pshufd(vector_19, 238));
                        value_40 = v_paddd(vector_22, v_pshufd(vector_22, 85)).m128i_u32[0];
                        vector_23 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                        value_41 = v_paddd(vector_23, v_pshufd(vector_23, 85)).m128i_u32[0];
                        if ((uint32)value_39 == (uint32)value_37)
                            goto LABEL_72;
                        goto LABEL_71;
                    }
                } else {
                    value_164 = 0;
                    value_165 = 0;
                }
                value_41 = 0;
                value_42 = 0;
            LABEL_73:
                value_52 = library_174ad0(pointer_12, 0, 0xFFFFFFFFLL, 0xFFFFFFFFLL, &value_164, 0);
                *((uint32 *)pointer_5 + 12) = value_52;
                value_1 = 1;
                *((uint32 *)pointer_5 + 13) = library_174ad0(pointer_5[2], 1, 0xFFFFFFFFLL, value_52, &value_165, 0);
                value_53 = (int (*)(uint64, uint64, uint64))(*pointer_5)[10];
                if (value_53) {
                    value_1 = 0;
                    if (value_53(**pointer_5, 0, 0) > 0) {
                        pointer_15 = (void *)sub_83AFB0(0x8000);
                        *(uint64 *)vector_27.m256_f32 = 0;
                        if (pointer_15 && (value_54 = sub_1BB9C0(), (pointer_5[7] = (uint64 *)value_54) != 0) &&
                            (value_1 = 0x8000,
                             value_55 = sub_175430((uint32)pointer_15, 0x8000, 0, (uint32)pointer_5, (uint32)read_media_sound_input, 0, 0),
                             (pointer_5[8] = (uint64 *)value_55) != 0)) {
                            pointer_16 = pointer_5[7];
                            pointer_17 = pointer_5 + 7;
                            value_1 = 0;
                            pointer_16[4] = value_55;
                            pointer_16[27] = check_media_interrupt;
                            pointer_16[28] = pointer_5;
                            pointer_18 = pointer_5[7];
                            pointer_18[17] = 0x100000;
                            pointer_18[18] = 2000000;
                            value_56 = -1;
                            if ((int)sub_177B50(pointer_5 + 7, 0, 0, 0) >= 0) {
                                value_1 = 0;
                                if ((int)sub_17A940(*pointer_17, 0) >= 0) {
                                    value_1 = 1;
                                    value_56 = library_174ad0(*pointer_17, 1, 0xFFFFFFFFLL, 0xFFFFFFFFLL, &vector_27, 0);
                                }
                            }
                        } else {
                            free_2(pointer_15);
                            value_56 = -1;
                        }
                        if (ffmpeg_log_function) {
                            value_1 = (uint32)value_56;
                            ffmpeg_log_function("dec: separate sound: stream %d", value_56);
                        }
                        if (value_56 < 0) {
                            library_1782a0(pointer_5 + 7);
                            pointer_20 = pointer_5[8];
                            if (pointer_20) {
                                sub_83B100(pointer_20 + 1);
                                sub_175580(pointer_5 + 8);
                            }
                        } else {
                            value_57 = *(uint64 *)vector_27.m256_f32;
                            *((uint32 *)pointer_5 + 13) = value_56;
                            ++value_41;
                            value_165 = value_57;
                            pointer_19 = pointer_5[7];
                            value_58 = *((uint32 *)pointer_19 + 11);
                            if (*((uint32 *)pointer_19 + 11)) {
                                value_1 = 0;
                                do {
                                    if (value_56 != value_1)
                                        *(uint32 *)(*(uint64 *)(pointer_19[6] + 8 * value_1) + 68LL) = 48;
                                    ++value_1;
                                } while (value_58 != value_1);
                            }
                        }
                    }
                }
                if ((*pointer_5)[8] && *(uint32 *)(*(uint64 *)value_167 + 44LL)) {
                    value_59 = 0;
                    value_1 = *((uint32 *)pointer_5 + 12) >= 0;
                    while (1) {
                        pointer_21 = *(uint32 **)(*(uint64 *)(*(uint64 *)(*(uint64 *)value_167 + 48LL) + 8 * value_59) + 16LL);
                        if (*pointer_21 == (uint32)value_1 && (*((int *)pointer_5 + 12) < 0 || *((int *)pointer_5 + 13) < 0))
                            break;
                        if (*(uint32 *)(*(uint64 *)value_167 + 44LL) == ++value_59)
                            goto LABEL_118;
                    }
                    value_60 = pointer_21[1];
                    if (value_60 <= 171) {
                        switch (value_60) {
                        case 12:
                            text_5 = "MPEG-4";
                            break;
                        case 27:
                            text_5 = "H.264";
                            break;
                        case 166:
                            text_5 = "VP9";
                            break;
                        default:
                        LABEL_110:
                            text_5 = (char *)library_4a4120((uint32)value_60);
                            break;
                        }
                    } else {
                        switch (value_60) {
                        case 86016:
                            text_5 = "MP2";
                            break;
                        case 86017:
                            text_5 = "MP3";
                            break;
                        case 86018:
                        case 86065:
                            text_5 = "AAC";
                            break;
                        case 86019:
                            text_5 = "AC-3";
                            break;
                        case 86020:
                        case 86021:
                        case 86022:
                        case 86023:
                        case 86024:
                        case 86025:
                        case 86026:
                        case 86027:
                        case 86029:
                        case 86030:
                        case 86031:
                        case 86032:
                        case 86033:
                        case 86034:
                        case 86035:
                        case 86036:
                        case 86037:
                        case 86038:
                        case 86039:
                        case 86040:
                        case 86041:
                        case 86042:
                        case 86043:
                        case 86044:
                        case 86045:
                        case 86046:
                        case 86047:
                        case 86048:
                        case 86049:
                        case 86050:
                        case 86051:
                        case 86052:
                        case 86053:
                        case 86054:
                        case 86055:
                        case 86057:
                        case 86058:
                        case 86059:
                        case 86060:
                        case 86061:
                        case 86062:
                        case 86063:
                        case 86064:
                        case 86066:
                        case 86067:
                        case 86068:
                        case 86069:
                        case 86070:
                        case 86071:
                        case 86072:
                        case 86073:
                        case 86074:
                        case 86075:
                            goto LABEL_110;
                        case 86028:
                            text_5 = "FLAC";
                            break;
                        case 86056:
                            text_5 = "E-AC-3";
                            break;
                        case 86076:
                            text_5 = "Opus";
                            break;
                        default:
                            if (value_60 != 172)
                                goto LABEL_110;
                            text_5 = "HEVC";
                            break;
                        }
                    }
                    value_1 = 64;
                    snprintf((char *)&vector_24.m256_f32[5], 0x40u, "%s not supported", text_5);
                }
            LABEL_118:
                value_61 = *((int *)pointer_5 + 12);
                value_19 = 5;
                value_13 = !value_42 || value_61 >= 0;
                pointer_6 = pointer_41;
                if (!value_13)
                    goto LABEL_155;
                if ((int)value_61 < 0) {
                    value_66 = *((uint32 *)pointer_5 + 13);
                    if (value_66 < 0) {
                        value_19 = ((value_41 | 0x500000000uLL) - 1) >> 32;
                        goto LABEL_155;
                    }
                    amount_1 = 6.122628504566286e257;
                    value_161 = 0;
                    value_163 = 0;
                    vector_27 = video_decode_block_3484260;
                    *(uint128 *)s = video_decode_block_3484290;
                } else {
                    value_161 = 0;
                    value_163 = 0;
                    value_62 = *(uint64 *)value_167;
                    vector_27 = video_decode_block_3484260;
                    *(uint128 *)s = video_decode_block_3484290;
                    value_63 = *(uint64 *)(AT(uint64, value_62, 48) + 8 * value_61);
                    pointer_22 = *(uint32 **)(value_63 + 16);
                    value_64 = pointer_22[18];
                    if (value_64 > 1920 || (int)pointer_22[19] >= 1089) {
                        value_65 = pointer_22[1];
                        if (value_65 <= 171) {
                            switch (value_65) {
                            case 12:
                                text_6 = "MPEG-4";
                                break;
                            case 27:
                                text_6 = "H.264";
                                break;
                            case 166:
                                text_6 = "VP9";
                                break;
                            default:
                            LABEL_327:
                                value_152 = library_4a4120((uint32)value_65);
                                pointer_6 = pointer_41;
                                value_64 = pointer_22[18];
                                text_6 = (char *)value_152;
                                break;
                            }
                        } else {
                            switch (value_65) {
                            case 86016:
                                text_6 = "MP2";
                                break;
                            case 86017:
                                text_6 = "MP3";
                                break;
                            case 86018:
                            case 86065:
                                text_6 = "AAC";
                                break;
                            case 86019:
                                text_6 = "AC-3";
                                break;
                            case 86020:
                            case 86021:
                            case 86022:
                            case 86023:
                            case 86024:
                            case 86025:
                            case 86026:
                            case 86027:
                            case 86029:
                            case 86030:
                            case 86031:
                            case 86032:
                            case 86033:
                            case 86034:
                            case 86035:
                            case 86036:
                            case 86037:
                            case 86038:
                            case 86039:
                            case 86040:
                            case 86041:
                            case 86042:
                            case 86043:
                            case 86044:
                            case 86045:
                            case 86046:
                            case 86047:
                            case 86048:
                            case 86049:
                            case 86050:
                            case 86051:
                            case 86052:
                            case 86053:
                            case 86054:
                            case 86055:
                            case 86057:
                            case 86058:
                            case 86059:
                            case 86060:
                            case 86061:
                            case 86062:
                            case 86063:
                            case 86064:
                            case 86066:
                            case 86067:
                            case 86068:
                            case 86069:
                            case 86070:
                            case 86071:
                            case 86072:
                            case 86073:
                            case 86074:
                            case 86075:
                                goto LABEL_327;
                            case 86028:
                                text_6 = "FLAC";
                                break;
                            case 86056:
                                text_6 = "E-AC-3";
                                break;
                            case 86076:
                                text_6 = "Opus";
                                break;
                            default:
                                if (value_65 != 172)
                                    goto LABEL_327;
                                text_6 = "HEVC";
                                break;
                            }
                        }
                        value_1 = 64;
                        snprintf((char *)&vector_24.m256_f32[5], 0x40u, "%s %dx%d: above 1920x1080", text_6, value_64, pointer_22[19]);
                        goto LABEL_31;
                    }
                    amount_4 = AT(double, value_63, 16);
                    value_77 = sub_458EA0(value_164, 6.122628504566286e257);
                    value_19 = 5;
                    pointer_5[4] = (uint64 *)value_77;
                    if (!value_77)
                        goto LABEL_155;
                    value_1 = *(uint64 *)&amount_4;
                    if ((int)sub_1FAF80(value_77, *(uint64 *)&amount_4) < 0)
                        goto LABEL_155;
                    pointer_25 = pointer_5[4];
                    *((uint32 *)pointer_25 + 164) = 1;
                    *(uint64 *)((char *)pointer_25 + 92) = AT(uint64, value_63, 32);
                    pointer_26 = pointer_5[4];
                    if (*(int *)(*(uint64 *)&amount_4 + 76LL) >= 720)
                        *((uint32 *)pointer_26 + 174) = 48;
                    value_1 = value_164;
                    if ((int)sub_1F7FA0(pointer_26, value_164, 0) < 0)
                        goto LABEL_155;
                    value_78 = sub_174E70(pointer_5[2], value_63, 0);
                    value_79 = value_78;
                    value_80 = HIGH32(value_78);
                    if ((int)value_80 > 0)
                        amount_2 = (double)value_79 / (double)value_80;
                    else
                        amount_2 = 0.0;
                    amount_3 = amount_4;
                    if (value_79 <= 0)
                        amount_2 = 0.0;
                    value_153 = *(uint32 *)(*(uint64 *)&amount_4 + 96LL);
                    LOW32(vector_24.m256_f32[0]) = 1;
                    amount_4 = amount_2;
                    *(uint64 *)&vector_24.m256_f32[2] = *(uint64 *)(*(uint64 *)&amount_3 + 72LL);
                    LOW32(vector_24.m256_f32[4]) = (int)(amount_2 * 1000.0 + 0.5);
                    codec_name = get_codec_name(*(uint32 *)(*(uint64 *)&amount_3 + 4LL));
                    text_14 = "p";
                    value_1 = 40;
                    amount_1 = amount_4 + 0.5;
                    if (value_153 >= 2)
                        text_14 = "i";
                    snprintf((char *)&vector_27, 0x28u, "%s %dx%d %d%s", codec_name, *(uint32 *)(*(uint64 *)&amount_3 + 72LL),
                             *(uint32 *)(*(uint64 *)&amount_3 + 76LL), (uint32)(int)amount_1, text_14);
                    value_66 = *((uint32 *)pointer_5 + 13);
                    pointer_6 = pointer_41;
                    if (value_66 < 0) {
                        if (value_41) {
                            text_15 = (char *)&vector_24.m256_f32[5];
                            if (!LOW8(vector_24.m256_f32[5]))
                                text_15 = "sound not supported";
                            if (!(*pointer_5)[8])
                                text_15 = "sound not supported";
                            snprintf(s, 0x18u, "%s", text_15);
                        }
                    LABEL_134:
                        value_73 = *(uint64 *)value_167;
                        value_74 = *(uint32 *)(*(uint64 *)value_167 + 44LL);
                        if (*(uint32 *)(*(uint64 *)value_167 + 44LL)) {
                            value_75 = *((uint32 *)pointer_5 + 12);
                            value_76 = 0;
                            do {
                                if (value_75 != value_76 && (pointer_5[7] || value_76 != *((uint32 *)pointer_5 + 13)))
                                    *(uint32 *)(*(uint64 *)(AT(uint64, value_73, 48) + 8 * value_76) + 68LL) = 48;
                                ++value_76;
                            } while (value_74 != value_76);
                        }
                        value_1 = 64;
                        value_19 = 0;
                        snprintf((char *)&vector_24.m256_f32[5], 0x40u, "%s, %s", (char *)&vector_27, s);
                        pointer_5[1055] = (uint64 *)(&loc_E0F + 1);
                        goto LABEL_155;
                    }
                }
                pointer_23 = pointer_5[7];
                if (!pointer_23)
                    pointer_23 = *(uint64 **)value_167;
                value_67 = *(uint64 *)(pointer_23[6] + 8LL * (uint32)value_66);
                value_68 = sub_458EA0(value_165, amount_1);
                pointer_24 = pointer_5 + 5;
                pointer_5[5] = (uint64 *)value_68;
                if (value_68 && (value_1 = AT(uint64, value_67, 16), (int)sub_1FAF80(value_68, value_1) >= 0) &&
                    (*(uint64 *)(*pointer_24 + 92LL) = AT(uint64, value_67, 32), value_1 = value_165,
                     (int)sub_1F7FA0(*pointer_24, value_165, 0) >= 0)) {
                    LOW32(vector_24.m256_f32[1]) = 1;
                    codec_name_2 = get_codec_name(*(uint32 *)(AT(uint64, value_67, 16) + 4LL));
                    snprintf(s, 0x18u, "%s", codec_name_2);
                    pointer_6 = pointer_41;
                } else {
                    ((long (*)())library_459070)(pointer_5 + 5, value_1, value_69, value_70, value_71, value_72,
                                                 LOW32(vector_24.m256_f32[0]), *(uint64 *)&vector_24.m256_f32[2],
                                                 LOW32(vector_24.m256_f32[4]));
                    pointer_6 = pointer_41;
                    *((uint32 *)pointer_5 + 13) = -1;
                }
                goto LABEL_134;
            }
            current_ffmpeg_log_function_2 = ffmpeg_log_function;
            if (!ffmpeg_log_function) {
            LABEL_48:
                value_30 = ((int64 (*)(uint64))(*pointer_5)[2])(**pointer_5);
                pointer_6 = pointer_41;
                value_19 = 4 * (value_30 == 0);
                goto LABEL_155;
            }
            value_29 = value_23;
            sub_830E80((uint32)value_23, media_decoder_error_text, 80);
            text_3 = "dec: find_stream_info: %d (%s)";
            value_1 = value_29;
        }
        current_ffmpeg_log_function_2(text_3, value_1, media_decoder_error_text);
        goto LABEL_48;
    }
LABEL_155:
    media_decoder_stage = 4;
    if (ffmpeg_log_function) {
        value_1 = value_19;
        ffmpeg_log_function("diag: dec open done %d", value_19);
    }
    if (!value_19 || pointer_6[8] && LOW8(vector_24.m256_f32[5])) {
        value_1 = (int64)&vector_24;
        ((void (*)(uint64, Vec256 *))pointer_6[3])(*pointer_6, &vector_24);
    }
    if (value_19 != 0 && ffmpeg_log_function != 0) {
        value_1 = value_19;
        ffmpeg_log_function("dec: open failed: error %d", value_19);
        goto LABEL_166;
    }
    if (!value_19) {
        media_decoder_stage = 5;
        ++video_decode_data_54b170c;
        if (((uint32 (*)(uint64))pointer_6[2])(*pointer_6))
            goto LABEL_165;
        value_166 = 0;
        value_160 = 0;
        pointer_39 = pointer_5 + 1049;
    LABEL_175:
        if (ffmpeg_log_function && sub_848950() - value_160 >= 1000000) {
            value_160 = sub_848950();
            value_89 = *((uint32 *)pointer_5 + 2077) - *((uint32 *)pointer_5 + 2076);
            value_1 = *((uint32 *)pointer_5 + 2122);
            value_90 = *((uint32 *)pointer_5 + 2123);
            value_91 = *((uint32 *)pointer_5 + 2124);
            value_92 = *((uint32 *)pointer_5 + 2125);
            value_167 = *((uint32 *)pointer_5 + 2104);
            *(uint64 *)&amount_4 = *((uint32 *)pointer_5 + 2128);
            value_155 = *((uint32 *)pointer_5 + 2129);
            value_156 = *((uint32 *)pointer_5 + 2130);
            value_157 = *((uint32 *)pointer_5 + 24);
            value_158 = *((uint32 *)ptr_ + 2126);
            pointer_5 = (uint64 **)ptr_;
            ffmpeg_log_function("dec: pkts v %u (before key %u) a %u (before time0 %u), pend %u / %lld bytes, origin %d, v: frames %u "
                                "skipped %u put %u held %d sendErr %u (last %d) swsE"
                                "rr %u, a: frames %u dropped %u sendErr %u swrErr %u, pcm out %lld, eof %d",
                                value_1, value_90, value_91, value_92, value_89, *((uint64 *)ptr_ + 1039), value_167, LOW32(amount_4),
                                value_155, value_156, value_157, value_158, *((uint32 *)ptr_ + 2136), *((uint32 *)ptr_ + 2131),
                                *((uint32 *)ptr_ + 2132), *((uint32 *)ptr_ + 2135), *((uint32 *)ptr_ + 2133), *((uint32 *)ptr_ + 2134),
                                *((uint64 *)ptr_ + 1058), value_166);
        }
        if (!pointer_5[4]) {
            value_93 = 0;
            goto LABEL_262;
        }
        value_93 = 0;
        while (!*((uint32 *)pointer_5 + 24)) {
        LABEL_203:
            value_1 = (int64)pointer_5[11];
            value_112 = library_1f9160(pointer_5[4], value_1);
            if (value_112) {
                if (value_112 != -35) {
                    if (value_112 != -541478725) {
                        value_113 = *((uint32 *)pointer_5 + 2127);
                        value_114 = (void (*)(char *, ...))ffmpeg_log_function;
                        value_13 = ffmpeg_log_function == 0;
                        *((uint32 *)pointer_5 + 2127) = value_113 + 1;
                        if (value_113 == 0 && !value_13) {
                            LOW32(value_167) = value_93;
                            value_115 = value_112;
                            sub_830E80(value_112, media_decoder_error_text, 80);
                            value_93 = value_167;
                            value_1 = value_115;
                            value_114("dec: video receive_frame: %d (%s)", value_115, media_decoder_error_text);
                        }
                    }
                LABEL_262:
                    pointer_36 = pointer_5;
                    value_136 = *((uint32 *)pointer_5 + 2076);
                    value_137 = *((uint32 *)pointer_36 + 2077);
                    if (pointer_36[7]) {
                        if (!*((uint32 *)pointer_36 + 18)) {
                            if (*((uint32 *)pointer_36 + 2104)) {
                                if (((int (*)(uint64))pointer_41[6])(*pointer_41) >= 4800) {
                                    if (*(uint64 *)(*((uint64 *)ptr_ + 8) + 32LL) > *(uint64 *)(*((uint64 *)ptr_ + 8) + 24LL) ||
                                        (value_1 = 0, ((int (*)(uint64, uint64, int64))pointer_41[10])(*pointer_41, 0, 0xFFFFFFFFLL) > 0)) {
                                        pointer_38 = ptr_;
                                        value_144 = value_162;
                                        value_1 = value_162;
                                        value_145 = library_178e70(*((uint64 *)ptr_ + 7), value_162);
                                        if (value_145 >= 0) {
                                            ++pointer_38[2124];
                                            if (AT(uint32, value_144, 36) != pointer_38[13] ||
                                                (value_1 = value_144, (int)decode_audio_packet((uint64 **)ptr_) >= 0)) {
                                                sub_468FF0(value_144, value_1);
                                                value_93 = 1;
                                                goto LABEL_264;
                                            }
                                            sub_468FF0(value_144, value_144);
                                        LABEL_324:
                                            pointer_5 = (uint64 **)ptr_;
                                        LABEL_165:
                                            value_19 = 0;
                                            goto LABEL_166;
                                        }
                                        value_146 = value_145;
                                        if (((uint32 (*)(uint64))pointer_41[2])(*pointer_41))
                                            goto LABEL_324;
                                        value_147 = (void (*)(char *, ...))ffmpeg_log_function;
                                        if (ffmpeg_log_function) {
                                            LOW32(value_167) = value_146;
                                            sub_830E80(value_146, media_decoder_error_text, 80);
                                            value_1 = (uint32)value_167;
                                            value_147("dec: sound read_frame: %d (%s): end", value_167, media_decoder_error_text);
                                        }
                                        *((uint32 *)ptr_ + 18) = 1;
                                    }
                                }
                            }
                        }
                    }
                LABEL_264:
                    if ((uint32)value_166) {
                        value_166 = 1;
                        if (value_137 != value_136 || *((uint32 *)ptr_ + 24))
                            goto LABEL_299;
                        pointer_5 = (uint64 **)ptr_;
                        value_19 = 6;
                        goto LABEL_166;
                    }
                    value_166 = 0;
                    if ((uint32)(value_137 - value_136) <= 0x3FE && *((int64 *)ptr_ + 1039) <= 12582911) {
                        if (!*((uint64 *)ptr_ + 7) ||
                            *(uint64 *)(*((uint64 *)ptr_ + 3) + 32LL) > *(uint64 *)(*((uint64 *)ptr_ + 3) + 24LL) ||
                            (value_1 = 0, value_166 = 0,
                             ((int (*)(uint64, uint64, int64))pointer_41[1])(*pointer_41, 0, 0xFFFFFFFFLL) > 0)) {
                            if (*((uint64 *)ptr_ + 5) && !*((uint64 *)ptr_ + 7)) {
                                value_150 = ((int64 (*)(uint64))pointer_41[6])(*pointer_41);
                                value_166 = 0;
                                if (value_150 > 4799)
                                    goto LABEL_277;
                            } else if (value_137 == value_136 ||
                                       (value_1 = 1023,
                                        value_138 =
                                            *(uint64 *)(*((uint64 *)ptr_ + (((uint16) * ((uint32 *)ptr_ + 2077) - 1) & 0x3FF) + 14) +
                                                        16LL) -
                                            *(uint64 *)(*((uint64 *)ptr_ + (*((uint32 *)ptr_ + 2076) & 0x3FF) + 14) + 16LL),
                                        value_166 = 0, value_138 <= 269999)) {
                            LABEL_277:
                                pointer_5 = (uint64 **)ptr_;
                                value_139 = value_162;
                                value_1 = value_162;
                                value_140 = library_178e70(*((uint64 *)ptr_ + 2), value_162);
                                if (value_140 < 0) {
                                    value_148 = value_140;
                                    if (((uint32 (*)(uint64))pointer_41[2])(*pointer_41))
                                        goto LABEL_165;
                                    value_149 = (void (*)(char *, ...))ffmpeg_log_function;
                                    value_166 = 1;
                                    if (ffmpeg_log_function) {
                                        sub_830E80(value_148, media_decoder_error_text, 80);
                                        value_1 = value_148;
                                        value_149("dec: read_frame: %d (%s): end", value_148, media_decoder_error_text);
                                    }
                                    pointer_37 = pointer_41;
                                } else {
                                    value_141 = AT(int, value_139, 36);
                                    pointer_37 = pointer_41;
                                    if ((uint32)value_141 == *((uint32 *)pointer_5 + 12)) {
                                        ++*((uint32 *)pointer_5 + 2122);
                                        if (*((uint32 *)pointer_5 + 2104)) {
                                        LABEL_280:
                                            value_142 = sub_469820(value_139);
                                            if (value_142) {
                                                value_143 = *((uint32 *)pointer_5 + 2077);
                                                *((uint32 *)pointer_5 + 2077) = value_143 + 1;
                                                pointer_5[(value_143 & 0x3FF) + 14] = (uint64 *)value_142;
                                                pointer_5[1039] = (uint64 *)((char *)pointer_5[1039] + AT(int, value_142, 32));
                                            }
                                        } else if ((AT(uint8, value_139, 40) & 1) != 0) {
                                            if (AT(uint64, value_139, 8) == 0x8000000000000000LL)
                                                ++*((uint32 *)pointer_5 + 2123);
                                            if (AT(uint64, value_139, 8) != 0x8000000000000000LL) {
                                                *pointer_39 = 0u;
                                                value_1 = *(uint64 *)(*(uint64 *)(pointer_5[2][6] + 8 * value_141) + 32LL);
                                                pointer_5[1053] =
                                                    (uint64 *)sub_83A000(AT(uint64, value_139, 8), value_1, 0x15F9000000001LL);
                                                *((uint32 *)pointer_5 + 2104) = 1;
                                                goto LABEL_280;
                                            }
                                        } else {
                                            ++*((uint32 *)pointer_5 + 2123);
                                        }
                                        goto LABEL_319;
                                    }
                                    if (pointer_5[7] || (uint32)value_141 != *((uint32 *)pointer_5 + 13))
                                        goto LABEL_319;
                                    ++*((uint32 *)pointer_5 + 2124);
                                    if (*((uint32 *)pointer_5 + 2104)) {
                                    LABEL_307:
                                        value_1 = value_139;
                                        if ((int)decode_audio_packet(pointer_5) < 0) {
                                            sub_468FF0(value_139, value_139);
                                            goto LABEL_165;
                                        }
                                        goto LABEL_319;
                                    }
                                    if (pointer_5[4]) {
                                        ++*((uint32 *)pointer_5 + 2125);
                                        goto LABEL_319;
                                    }
                                    value_151 = AT(uint64, value_139, 8);
                                    if (value_151 != 0x8000000000000000LL) {
                                        pointer_5[1053] = (uint64 *)sub_83A000(
                                            value_151, *(uint64 *)(*(uint64 *)(pointer_5[2][6] + 8 * value_141) + 32LL), 0x15F9000000001LL);
                                        *((uint32 *)pointer_5 + 2104) = 1;
                                        goto LABEL_307;
                                    }
                                LABEL_319:
                                    sub_468FF0(value_139, value_1);
                                    value_166 = 0;
                                }
                            LABEL_302:
                                media_decoder_stage = 5;
                                ++video_decode_data_54b170c;
                                if (((uint32 (*)(uint64))pointer_37[2])(*pointer_37))
                                    goto LABEL_165;
                                goto LABEL_175;
                            }
                        }
                    }
                LABEL_299:
                    if (!value_93)
                        usleep(0x7D0u);
                    pointer_5 = (uint64 **)ptr_;
                    pointer_37 = pointer_41;
                    goto LABEL_302;
                }
                value_116 = *((uint32 *)pointer_5 + 2076);
                if (value_116 == *((uint32 *)pointer_5 + 2077))
                    goto LABEL_262;
                *((uint32 *)pointer_5 + 2076) = value_116 + 1;
                *(uint64 *)vector_27.m256_f32 = pointer_5[(value_116 & 0x3FF) + 14];
                pointer_5[1039] = (uint64 *)((char *)pointer_5[1039] - *(int *)(*(uint64 *)vector_27.m256_f32 + 32LL));
                if (pointer_5[5] && (int64)pointer_5[1058] >= 48001) {
                    value_117 = ((int64 (*)(uint64))(*pointer_5)[6])(**pointer_5);
                    value_118 = *((uint32 *)pointer_5 + 2119);
                    if (value_117 > value_118) {
                        value_118 = value_117;
                        *((uint32 *)pointer_5 + 2119) = value_117;
                    }
                    value_119 = value_118 - value_117;
                    if (value_119 <= 36000) {
                        if (value_119 <= 11999) {
                            if (*((uint32 *)pointer_5 + 2120)) {
                                pointer_35 = pointer_5[4];
                                if (*((uint32 *)pointer_35 + 176) != 8) {
                                    *((uint32 *)pointer_35 + 176) = 8;
                                    ++*((uint32 *)pointer_5 + 2121);
                                }
                            }
                        }
                    } else {
                        *((uint32 *)pointer_5 + 2120) = 1;
                        pointer_31 = pointer_5[4];
                        if (*((uint32 *)pointer_31 + 176))
                            *((uint32 *)pointer_31 + 176) = 0;
                    }
                }
                value_94 = sub_1FBC60(pointer_5[4], *(uint64 *)vector_27.m256_f32);
                library_468f10(&vector_27);
                if (value_94 < 0) {
                    *((uint32 *)pointer_5 + 2136) = value_94;
                    value_98 = (void (*)(char *, ...))ffmpeg_log_function;
                    value_99 = *((uint32 *)pointer_5 + 2126);
                    value_13 = ffmpeg_log_function == 0;
                    *((uint32 *)pointer_5 + 2126) = value_99 + 1;
                    if (value_99 < 5 && !value_13) {
                        sub_830E80((uint32)value_94, media_decoder_error_text, 80);
                        value_98("dec: video send_packet: %d (%s)", value_94, media_decoder_error_text);
                    }
                }
                value_93 = 1;
            } else {
                pointer_32 = pointer_5[11];
                value_120 = pointer_32[38];
                ++*((uint32 *)pointer_5 + 2128);
                if (value_120 == 0x8000000000000000LL)
                    goto LABEL_240;
                value_121 = *((int *)pointer_32 + 26);
                if (!*((uint32 *)pointer_32 + 26) || !*((uint32 *)pointer_32 + 27))
                    goto LABEL_240;
                pointer_33 = pointer_5[2];
                *(uint64 *)&amount_4 = *((int *)pointer_32 + 27);
                text_7 = (char *)pointer_5[1054];
                pointer_34 = pointer_5[1055];
                value_122 = *((uint32 *)pointer_5 + 2114);
                value_167 = (int64)pointer_32;
                text_8 = (char *)pointer_34 + (uint64)text_7;
                value_123 = sub_83A000(value_120, *(uint64 *)(*(uint64 *)(pointer_33[6] + 8LL * *((int *)pointer_5 + 12)) + 32LL),
                                       0x15F9000000001LL);
                text_9 = (char *)pointer_5[1049];
                text_10 = &text_9[value_123];
                if (value_122 && (uint64)(text_10 - text_8 - 90001) <= 0xFFFFFFFFFFFDF0A6LL) {
                    text_11 = (char *)*((uint64 *)ptr_ + 1050);
                    text_12 = &text_8[-value_123];
                    text_13 = text_11;
                    if ((uint8 *)((char *)0x2BF1FLL + (uint64)&text_11[value_123 - (uint64)text_8]) >= 0x57E3FLL)
                        text_13 = &text_8[-value_123];
                    pointer_5 = (uint64 **)ptr_;
                    value_124 = *(uint64 *)&amount_4;
                    if (text_11 != text_9)
                        text_12 = text_13;
                    pointer_32 = (uint64 *)value_167;
                    *((uint64 *)ptr_ + 1049) = text_12;
                    ++*((uint32 *)pointer_5 + 2102);
                    text_10 = &text_12[value_123];
                LABEL_232:
                    value_125 = text_10 - text_7;
                    if ((int64)text_10 > (int64)text_7 && value_125 <= 8999)
                        pointer_5[1055] = (uint64 *)value_125;
                    goto LABEL_235;
                }
                pointer_32 = (uint64 *)value_167;
                pointer_5 = (uint64 **)ptr_;
                value_124 = *(uint64 *)&amount_4;
                if (value_122)
                    goto LABEL_232;
            LABEL_235:
                pointer_5[1054] = text_10;
                *((uint32 *)pointer_5 + 2114) = 1;
                if (*((uint32 *)pointer_5 + 2105) && (int64)text_10 < (int64)pointer_5[1053] ||
                    *((uint32 *)pointer_5 + 2115) && text_10 - (char *)pointer_5[1056] < 2700 && (int64)text_10 >= (int64)pointer_5[1056]) {
                LABEL_240:
                    ++*((uint32 *)pointer_5 + 2129);
                    sub_832760(pointer_32);
                    value_93 = 1;
                } else {
                    *((uint32 *)pointer_5 + 2115) = 1;
                    pointer_5[1056] = text_10;
                    pointer_5[13] = 0;
                    value_126 = 1;
                    value_127 = 1;
                    if (*((int *)pointer_32 + 31) > 0LL && *((int *)pointer_32 + 32) > 0LL) {
                        value_126 = *((int *)pointer_32 + 31);
                        value_127 = *((int *)pointer_32 + 32);
                    }
                    value_128 = value_121 * value_126;
                    if (HIGH32(value_128)) {
                        value_129 = value_128 / value_127;
                        if (value_128 / value_127 >= 2)
                            goto LABEL_246;
                    LABEL_245:
                        value_129 = 1;
                        goto LABEL_246;
                    }
                    value_129 = (uint32)value_128 / (uint32)value_127;
                    if ((uint64)value_129 < 2)
                        goto LABEL_245;
                LABEL_246:
                    LOW32(value_130) = *((uint32 *)pointer_5 + 2);
                    value_131 = value_124 * (int)value_130;
                    if ((value_129 | (uint64)value_131) >> 32)
                        value_131 /= value_129;
                    else
                        LOW32(value_131) = (uint32)value_131 / (uint32)value_129;
                    value_132 = *((uint32 *)pointer_5 + 3);
                    if (value_132 < (int)value_131) {
                        value_133 = value_132 * value_129;
                        if ((value_124 | (uint64)value_133) >> 32)
                            value_130 = value_133 / value_124;
                        else
                            LOW32(value_130) = (uint32)value_133 / (uint32)value_124;
                        LOW32(value_131) = *((uint32 *)pointer_5 + 3);
                    }
                    value_134 = value_130 & 0xFFFFFFFE;
                    if (value_134 < 3)
                        value_134 = 2;
                    value_135 = value_131 & 0xFFFFFFFE;
                    if (value_135 < 3)
                        value_135 = 2;
                    *((uint32 *)pointer_5 + 2086) = value_134;
                    *((uint32 *)pointer_5 + 2087) = value_135;
                    *((uint32 *)pointer_5 + 24) = 1;
                    value_93 = 1;
                }
            }
        }
        value_1 = *((uint32 *)pointer_5 + 2086);
        value_95 = ((int64 (*)(uint64, int64, uint64))(*pointer_5)[4])(**pointer_5, value_1, *((uint32 *)pointer_5 + 2087));
        if (!value_95)
            goto LABEL_262;
        value_96 = value_95;
        pointer_29 = (uint32 *)*pointer_40;
        value_97 = *(uint32 *)(*pointer_40 + 292LL);
        if (value_97 != 1) {
            if (value_97 == 2)
                value_97 = 4 * (pointer_29[27] < 720) + 1;
            else
                value_97 = 5;
        }
        pointer_30 = pointer_5[1040];
        if (!pointer_30 || *((uint32 *)pointer_5 + 2082) != pointer_29[26] ||
            (value_100 = *((uint32 *)pointer_5 + 2083), value_100 != pointer_29[27]) || *((uint32 *)pointer_5 + 2084) != pointer_29[29] ||
            *((uint32 *)pointer_5 + 2085) != value_97) {
            value_167 = value_95;
            sub_7C3A30(pointer_30);
            value_101 = sub_7C3560(pointer_29[26], pointer_29[27], pointer_29[29], *((uint32 *)pointer_5 + 2086),
                                   *((uint32 *)pointer_5 + 2087), 0, 2, 0, 0, 0);
            pointer_5[1040] = (uint64 *)value_101;
            if (!value_101) {
                ++*((uint32 *)pointer_5 + 2131);
                if (ffmpeg_log_function)
                    ffmpeg_log_function("dec: sws_getContext %dx%d fmt %d -> %dx%d FAILED", pointer_29[26], pointer_29[27], pointer_29[29],
                                        *((uint32 *)pointer_5 + 2086), *((uint32 *)pointer_5 + 2087));
                goto LABEL_202;
            }
            value_102 = value_101;
            *(double *)&value_103 = AS_DOUBLE(library_7f2900(value_97));
            value_13 = pointer_29[70] == 2;
            amount_4 = *(double *)&value_103;
            value_104 = value_13;
            value_105 = library_7f2900(1);
            sub_7C0480(value_102, LOW32(amount_4), value_104, value_105, 0, 0, 0x10000, 0x10000);
            value_100 = pointer_29[27];
            value_96 = value_167;
            pointer_5[1041] = (uint64 *)*((uint64 *)pointer_29 + 13);
            *((uint32 *)pointer_5 + 2084) = pointer_29[29];
            *((uint32 *)pointer_5 + 2085) = value_97;
            pointer_30 = pointer_5[1040];
        }
        value_106 = *((int *)pointer_5 + 2086);
        value_107 = *((int *)pointer_5 + 2087);
        *(uint64 *)vector_27.m256_f32 = value_96;
        value_108 = value_106 * value_107;
        *(uint32 *)s = value_106;
        value_109 = 5 * value_108;
        value_110 = value_96 + value_108;
        value_111 = 5 * value_108 + 3;
        *(uint64 *)&vector_27.m256_f32[2] = value_110;
        if (value_109 >= 0)
            value_111 = value_109;
        *(uint128 *)&vector_27.m256_f32[4] = (uint64)(value_96 + (value_111 >> 2));
        *(uint32 *)&s[4] = (int)value_106 / 2;
        *(uint32 *)&s[8] = (int)value_106 / 2;
        *(uint32 *)&s[12] = 0;
        sub_6A8AB0((uint32)pointer_30, (uint32)pointer_29, (uint32)pointer_29 + 64, 0, value_100, (uint32)&vector_27, s);
        ((void (*)(uint64, uint64 *))(*pointer_5)[5])(**pointer_5, pointer_5[13]);
        ++*((uint32 *)pointer_5 + 2130);
    LABEL_202:
        sub_832760(pointer_5[11]);
        value_93 = 1;
        *((uint32 *)pointer_5 + 24) = 0;
        goto LABEL_203;
    }
LABEL_166:
    for (i = *((uint32 *)pointer_5 + 2076); i != *((uint32 *)pointer_5 + 2077); i = *((uint32 *)pointer_5 + 2076)) {
        *((uint32 *)pointer_5 + 2076) = i + 1;
        library_468f10(&pointer_5[(i & 0x3FF) + 14]);
    }
    library_468f10(&value_162);
    library_832730(pointer_5 + 10);
    library_832730(pointer_40);
    ((long (*)())library_459070)(pointer_5 + 4, value_1, value_81, value_82, value_83, value_84, LOW32(vector_24.m256_f32[0]),
                                 *(uint64 *)&vector_24.m256_f32[2], LOW32(vector_24.m256_f32[4]));
    ((long (*)())library_459070)(pointer_5 + 5, value_1, value_85, value_86, value_87, value_88, LOW32(vector_24.m256_f32[0]),
                                 *(uint64 *)&vector_24.m256_f32[2], LOW32(vector_24.m256_f32[4]));
    sub_7C3A30(pointer_5[1040]);
    sub_80B9AF(pointer_5 + 1044);
    free_thunk(pointer_5[1047]);
    library_1782a0(pointer_5 + 2);
    library_1782a0(pointer_5 + 7);
    pointer_27 = pointer_5[3];
    if (pointer_27) {
        sub_83B100(pointer_27 + 1);
        sub_175580(pointer_5 + 3);
    }
    pointer_28 = pointer_5[8];
    if (pointer_28) {
        sub_83B100(pointer_28 + 1);
        sub_175580(pointer_5 + 8);
    }
    free_thunk(pointer_5);
    return value_19;
}

// FFmpeg read callback that maps end and abort to error codes.
int64 read_media_input(uint64 **pointer_1) {
    int64 result;
    uint32 value_1;

    result = ((int64 (*)(uint64))(*pointer_1)[1])(**pointer_1);
    value_1 = -1414092869;
    if (!(uint32)result)
        value_1 = -541478725;
    if ((int)result <= 0)
        return value_1;
    return result;
}

// FFmpeg seek callback that forwards to the source.
int64 seek_media_input(uint64 **pointer_1, int64 arg_1, int arg_2) {
    return ((int64 (*)(uint64, int64, uint64))(*pointer_1)[8])(**pointer_1, arg_1, arg_2 & 0xFFFDFFFF);
}

// FFmpeg interrupt callback that asks the source whether to stop.
int64 check_media_interrupt(uint64 **pointer_1) {
    return ((int64 (*)(uint64))(*pointer_1)[2])(**pointer_1);
}

// FFmpeg read callback for the separate sound source.
int64 read_media_sound_input(uint64 **pointer_1) {
    int64 result;
    uint32 value_1;

    result = ((int64 (*)(uint64))(*pointer_1)[10])(**pointer_1);
    value_1 = -1414092869;
    if (!(uint32)result)
        value_1 = -541478725;
    if ((int)result <= 0)
        return value_1;
    return result;
}

// Returns a readable name for a codec number.
const char *get_codec_name(int arg_1) {
    char *result;

    if (arg_1 <= 171) {
        switch (arg_1) {
        case 12:
            return "MPEG-4";
        case 27:
            return "H.264";
        case 166:
            return "VP9";
        default:
            return (char *)((long (*)())library_4a4120)();
        }
    } else {
        switch (arg_1) {
        case 86016:
            result = "MP2";
            break;
        case 86017:
            result = "MP3";
            break;
        case 86018:
        case 86065:
            result = "AAC";
            break;
        case 86019:
            result = "AC-3";
            break;
        case 86020:
        case 86021:
        case 86022:
        case 86023:
        case 86024:
        case 86025:
        case 86026:
        case 86027:
        case 86029:
        case 86030:
        case 86031:
        case 86032:
        case 86033:
        case 86034:
        case 86035:
        case 86036:
        case 86037:
        case 86038:
        case 86039:
        case 86040:
        case 86041:
        case 86042:
        case 86043:
        case 86044:
        case 86045:
        case 86046:
        case 86047:
        case 86048:
        case 86049:
        case 86050:
        case 86051:
        case 86052:
        case 86053:
        case 86054:
        case 86055:
        case 86057:
        case 86058:
        case 86059:
        case 86060:
        case 86061:
        case 86062:
        case 86063:
        case 86064:
        case 86066:
        case 86067:
        case 86068:
        case 86069:
        case 86070:
        case 86071:
        case 86072:
        case 86073:
        case 86074:
        case 86075:
            return (char *)((long (*)())library_4a4120)();
        case 86028:
            result = "FLAC";
            break;
        case 86056:
            result = "E-AC-3";
            break;
        case 86076:
            result = "Opus";
            break;
        default:
            if (arg_1 != 172)
                return (char *)((long (*)())library_4a4120)();
            result = "HEVC";
            break;
        }
    }
    return result;
}

// ============================================================================
//  Memory Video
// ============================================================================

// Frees the contexts of a video decoder reading from memory.
void close_memory_video(uint64 *ptr_) {
    int64 value_1;

    if (ptr_) {
        sub_7C3A30(ptr_[8]);
        library_832730(ptr_ + 7);
        library_468f10(ptr_ + 6);
        library_459070(ptr_ + 5);
        if (ptr_[3])
            library_1782a0(ptr_ + 3);
        value_1 = ptr_[4];
        if (value_1) {
            sub_83B100(value_1 + 8);
            sub_175580(ptr_ + 4);
        }
        free_thunk(ptr_);
    }
}

// Opens a video held in memory and returns its size.
uint64 *open_memory_video(int64 arg_1, int64 arg_2, int *pointer_1, uint32 *pointer_2) {
    int64 value_2, value_3, value_4, value_6, value_7, value_8, value_9, value_10, value_11;
    int value_5, value_12;
    uint64 *value_1;
    void *pointer_3;
    uint64 buffer_1[6];

    value_1 = calloc(1u, 0x68u);
    pointer_3 = (void *)sub_83AFB0(0x8000);
    buffer_1[0] = 0;
    if (value_1 == 0 || pointer_3 == 0 ||
        (value_2 = sub_175430((uint32)pointer_3, 0x8000, 0, (uint32)value_1, (uint32)&read_memory_video, 0, seek_memory_video),
         (value_1[4] = value_2) == 0)) {
    LABEL_16:
        free_2(pointer_3);
    LABEL_17:
        close_memory_video(value_1);
        return 0;
    }
    value_3 = sub_1BB9C0();
    value_1[3] = value_3;
    if (!value_3) {
        if (value_1[4])
            pointer_3 = 0;
        goto LABEL_16;
    }
    *value_1 = arg_1;
    value_1[1] = arg_2;
    AT(uint64, value_3, 32) = value_1[4];
    AT(uint8, value_3, 128) |= 0x80u;
    value_4 = sub_180FF0("mov");
    if ((int)sub_177B50(value_1 + 3, 0, value_4, 0) < 0)
        goto LABEL_17;
    value_5 = library_174ad0(value_1[3], 0, 0xFFFFFFFFLL, 0xFFFFFFFFLL, buffer_1, 0);
    value_6 = buffer_1[0];
    *((uint32 *)value_1 + 18) = value_5;
    if (value_5 < 0 || value_6 == 0)
        goto LABEL_17;
    value_7 = ((long (*)())sub_458EA0)();
    value_1[5] = value_7;
    if (!value_7)
        goto LABEL_17;
    if ((int)sub_1FAF80(value_7, *(uint64 *)(*(uint64 *)(*(uint64 *)(value_1[3] + 48LL) + 8LL * *((int *)value_1 + 18)) + 16LL)) < 0)
        goto LABEL_17;
    value_8 = value_1[5];
    AT(uint32, value_8, 656) = 1;
    AT(uint64, value_8, 92) = *(uint64 *)(*(uint64 *)(*(uint64 *)(value_1[3] + 48LL) + 8LL * *((int *)value_1 + 18)) + 32LL);
    if ((int)sub_1F7FA0(value_1[5], buffer_1[0], 0) < 0)
        goto LABEL_17;
    value_9 = sub_468EC0();
    value_1[6] = value_9;
    if (!value_9)
        goto LABEL_17;
    value_10 = library_832640();
    value_1[7] = value_10;
    if (!value_10)
        goto LABEL_17;
    value_11 = value_1[5];
    value_12 = AT(uint32, value_11, 112);
    if (value_12 < 2 || AT(int, value_11, 116) <= 1)
        goto LABEL_17;
    *pointer_1 = value_12;
    *pointer_2 = AT(uint32, value_11, 116);
    return value_1;
}

// FFmpeg read callback over a memory buffer.
uint64 read_memory_video(uint64 *pointer_1, void *pointer_2, int arg_1) {
    int64 value_1;
    uint64 result, value_2, value_3;

    value_1 = pointer_1[2];
    result = 3753488571LL;
    value_2 = pointer_1[1] - value_1;
    if (value_2) {
        value_3 = arg_1;
        if (value_2 < arg_1)
            value_3 = pointer_1[1] - value_1;
        memcpy(pointer_2, (void *)(*pointer_1 + value_1), value_3);
        pointer_1[2] += value_3;
        return value_3;
    }
    return result;
}

// FFmpeg seek callback over a memory buffer.
int64 seek_memory_video(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result, value_2;
    uint32 value_1;

    if ((arg_3 & 0x10000) != 0)
        return AT(uint64, arg_1, 8);
    result = -1;
    value_1 = arg_3 & 0xFFFCFFFF;
    if (value_1) {
        if (value_1 == 1) {
            value_2 = 16;
        } else {
            if (value_1 != 2)
                return result;
            value_2 = 8;
        }
        arg_2 += AT(uint64, arg_1, value_2);
    }
    if (arg_2 >= 0 && arg_2 <= AT(uint64, arg_1, 8)) {
        result = arg_2;
        AT(uint64, arg_1, 16) = arg_2;
    }
    return result;
}

// Decodes the next frame and converts it into the given buffer.
int64 decode_next_video_frame(void *memory_video, int arg_1, int arg_2, int64 arg_3) {
    int value_1, value_4, value_5, value_7, value_8, value_10, value_12, value_20, value_24;
    uint32 value_2, value_21;
    int64 value_3, value_6, value_9, value_11, value_13, value_14, value_17, value_18, value_19, value_22, value_23;
    char *text_1;
    void *(**value_15)(void *, void *, uint64);
    void *(**value_16)(void *, void *, uint64);
    void *pointer_1;
    void *pointer_2;
    char *text_2;
    char *text_3;
    char *text_4;
    uint32 buffer_1[4];
    void *dest;

    value_24 = arg_3;
    LOW32(value_22) = arg_2;
    dest = *(void **)&arg_1;
    while (1) {
        value_1 = library_1f9160(*((uint64 *)memory_video + 5), *((uint64 *)memory_video + 7));
        value_2 = -1;
        if (value_1 != -35)
            break;
        if (*((uint32 *)memory_video + 24))
            return 0;
        if ((int)library_178e70(*((uint64 *)memory_video + 3), *((uint64 *)memory_video + 6)) < 0) {
            *((uint32 *)memory_video + 24) = 1;
            value_2 = 0;
            if ((int)sub_1FBC60(*((uint64 *)memory_video + 5), 0) < 0)
                return value_2;
            *((uint32 *)memory_video + 24) = 2;
        } else {
            value_3 = *((uint64 *)memory_video + 6);
            value_4 = 0;
            if (AT(uint32, value_3, 36) == *((uint32 *)memory_video + 18)) {
                value_5 = sub_1FBC60(*((uint64 *)memory_video + 5), value_3);
                value_3 = *((uint64 *)memory_video + 6);
                value_4 = value_5;
            }
            ((long (*)())sub_468FF0)(value_3);
            if (value_4 != -35 && value_4 < 0)
                return value_2;
        }
    }
    if (value_1 == -541478725)
        return 0;
    if (value_1)
        return value_2;
    text_1 = (char *)dest;
    value_2 = 1;
    if (dest) {
        value_6 = *((uint64 *)memory_video + 7);
        value_7 = value_22;
        value_8 = value_24;
        if (AT(uint64, value_6, 104) == JOIN64(value_24, value_22) && !AT(uint32, value_6, 116)) {
            if (value_24 > 0) {
                value_13 = *((uint64 *)memory_video + 7);
                value_23 = value_13;
                value_20 = (int)value_22 / 2;
                value_14 = 0;
                value_21 = value_24 / 2;
                value_22 = (uint32)value_24;
                value_15 = 0x56C4FE8LL;
                do {
                    value_16 = value_15;
                    ((void (*)(void *, void *, uint64))value_15)(text_1, (void *)(*(uint64 *)value_13 + value_14 * AT(int, value_13, 64)),
                                                                 value_7);
                    value_13 = value_23;
                    value_15 = value_16;
                    ++value_14;
                    text_1 += value_7;
                } while (value_22 != value_14);
                if (value_24 != 1) {
                    value_17 = value_20;
                    pointer_1 = 0;
                    dest = (void *)value_21;
                    do {
                        value_18 = value_17;
                        ((void (*)(char *, uint64, int64))value_16)(
                            text_1, AT(uint64, value_13, 8) + (uint64)pointer_1 * AT(int, value_13, 68), value_17);
                        value_13 = value_23;
                        value_17 = value_18;
                        pointer_1 = (char *)pointer_1 + 1;
                        text_1 += value_18;
                    } while (dest != pointer_1);
                    pointer_2 = 0;
                    do {
                        ((void (*)(char *, uint64, int64))value_16)(
                            text_1, AT(uint64, value_13, 16) + (uint64)pointer_2 * AT(int, value_13, 72), value_18);
                        value_13 = value_23;
                        pointer_2 = (char *)pointer_2 + 1;
                        text_1 += value_18;
                    } while (dest != pointer_2);
                }
            }
        LABEL_23:
            value_2 = 1;
            goto LABEL_26;
        }
        value_9 = *((uint64 *)memory_video + 8);
        if (!value_9 || *((uint32 *)memory_video + 19) != AT(uint32, value_6, 104) ||
            (value_10 = *((uint32 *)memory_video + 20), value_10 != AT(uint32, value_6, 108)) ||
            *((uint32 *)memory_video + 21) != AT(uint32, value_6, 116) || *((uint32 *)memory_video + 22) != (uint32)value_22 ||
            *((uint32 *)memory_video + 23) != value_24) {
            sub_7C3A30(value_9);
            value_11 =
                sub_7C3560(AT(uint32, value_6, 104), AT(uint32, value_6, 108), AT(uint32, value_6, 116), value_22, value_24, 0, 2, 0, 0, 0);
            *((uint64 *)memory_video + 8) = value_11;
            LOW32(value_9) = value_11;
            value_10 = AT(uint32, value_6, 108);
            *(uint64 *)((char *)memory_video + 76) = AT(uint64, value_6, 104);
            *((uint32 *)memory_video + 21) = AT(uint32, value_6, 116);
            *((uint32 *)memory_video + 22) = value_7;
            *((uint32 *)memory_video + 23) = value_8;
            if (!value_11) {
                value_2 = -1;
                goto LABEL_26;
            }
        }
        text_2 = text_1;
        buffer_1[0] = value_7;
        buffer_1[1] = value_7 / 2;
        buffer_1[2] = value_7 / 2;
        buffer_1[3] = 0;
        text_3 = &text_1[value_7 * value_8];
        text_4 = &text_3[value_7 / 2 * (value_8 / 2)];
        value_19 = 0;
        value_12 = sub_6A8AB0(value_9, value_6, (int)value_6 + 64, 0, value_10, (uint32)&text_2, buffer_1);
        value_2 = -1;
        if (value_12 == value_8)
            goto LABEL_23;
    }
LABEL_26:
    sub_832760(*((uint64 *)memory_video + 7));
    return value_2;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Sets up and announces the ring of I420 video frames for the menu.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/video_decode.s.
int64 publish_video_ring_981f0(uint32 *pointer_1, uint16 *pointer_2, uint16 *pointer_3) {
    uint32 value_1, value_2, value_3;
    int16 value_4, value_5, value_7;
    int64 result;
    uint16 value_6;

    if ((uint8)header_video_flags_v1003 && !*pointer_1) {
        LOW8(ymmword_4497538.m256_f32[1]) |= 1u;
        if (!is_direct_memory_access_enabled_v1003) {
            write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4120, (int64)&ymmword_4497518.m256_f32[6],
                                    28);
            if (!BYTE1(header_video_flags_v1003))
                goto LABEL_12;
            goto LABEL_6;
        }
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4120), (uint32)&ymmword_4497518.m256_f32[6], 28, 1);
    }
    if (!BYTE1(header_video_flags_v1003))
        goto LABEL_12;
LABEL_6:
    if (!pointer_1[1]) {
        LOW8(ymmword_4497618.m256_f32[1]) |= 1u;
        if (is_direct_memory_access_enabled_v1003)
            copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4148), (uint32)&ymmword_44975F8.m256_f32[6], 28, 1);
        else
            write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4148, (int64)&ymmword_44975F8.m256_f32[6],
                                    28);
    }
LABEL_12:
    *(&header_video_ring_header_v1003 + 1) = (void *)1145656904;
    if (is_direct_memory_access_enabled_v1003)
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 6144), (uint32)(&header_video_ring_header_v1003 + 1), 8, 1);
    else
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 6144,
                                (int64)(&header_video_ring_header_v1003 + 1), 8);
    *(uint128 *)&ymmword_44976F8.m256_f32[4] = 0u;
    header_video_slot_tail_v1003 = 0u;
    *(uint128 *)&ymmword_44976D8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_44976F8.m256_f32 = 0u;
    *(uint128 *)&ymmword_44976B8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_44976D8.m256_f32 = 0u;
    *(&header_video_ring_size_v1003 + 1) = 0u;
    *(uint128 *)ymmword_44976B8.m256_f32 = 0u;
    LOW8(header_video_flags_v1003) = *(uint8 *)pointer_1;
    *(&header_video_ring_size_v1003 + 2) = *pointer_1;
    if (*(&header_video_ring_size_v1003 + 2)) {
        *((uint16 *)&header_video_ring_header_v1003 + 12) = *pointer_2;
        *((uint16 *)&header_video_ring_header_v1003 + 14) = *pointer_3;
        value_1 = (((3 * *((uint16 *)&header_video_ring_header_v1003 + 14) * (uint32)*pointer_2) >> 1) + 4095) & 0xFFFFF000;
    } else {
        *((uint16 *)&header_video_ring_header_v1003 + 12) = 0;
        *((uint16 *)&header_video_ring_header_v1003 + 14) = 0;
        value_1 = 0;
    }
    header_video_ring_size_v1003 = value_1;
    if (*pointer_1) {
        *(&header_video_frames_a_v1003 + 2) = 0;
        *(uint64 *)&ymmword_4497518.m256_f32[4] = 0;
        LOW32(ymmword_4497518.m256_f32[0]) = 1;
        value_2 = 8;
        if (0xD0000 / value_1 < 8)
            value_2 = 0xD0000 / value_1;
        free_thunk(header_video_buffer_v1003);
        header_video_buffer_v1003 = (void *)malloc_thunk(header_video_ring_size_v1003);
        if (!header_video_buffer_v1003)
            value_2 = 0;
    } else {
        value_2 = 8;
    }
    BYTE1(header_video_flags_v1003) = *((uint8 *)pointer_1 + 4);
    *(&header_video_ring_size_v1003 + 3) = pointer_1[1];
    if (*(&header_video_ring_size_v1003 + 3)) {
        *((uint16 *)&header_video_ring_header_v1003 + 13) = pointer_2[1];
        *((uint16 *)&header_video_ring_header_v1003 + 15) = pointer_3[1];
        value_3 = (((3 * *((uint16 *)&header_video_ring_header_v1003 + 15) * (uint32)pointer_2[1]) >> 1) + 4095) & 0xFFFFF000;
    } else {
        value_3 = 0;
        *((uint16 *)&header_video_ring_header_v1003 + 13) = 0;
        *((uint16 *)&header_video_ring_header_v1003 + 15) = 0;
    }
    *(&header_video_ring_size_v1003 + 1) = value_3;
    if (pointer_1[1]) {
        *(&header_video_frames_b_v1003 + 2) = 0;
        *(uint64 *)&ymmword_44975F8.m256_f32[4] = 0;
        LOW32(ymmword_44975F8.m256_f32[0]) = 1;
        if (0x50000 / value_3 < value_2)
            value_2 = 0x50000 / value_3;
        free_thunk(header_video_ring_header_v1003);
        header_video_ring_header_v1003 = (void *)malloc_thunk(*(&header_video_ring_size_v1003 + 1));
        if (!header_video_ring_header_v1003)
            value_2 = 0;
    }
    if (!*pointer_1) {
        if (pointer_1[1] && value_2 >= 3)
            goto LABEL_42;
    LABEL_40:
        close_memory_video(header_video_clock_a_v1003);
        free_thunk(header_video_buffer_v1003);
        header_video_clock_a_v1003 = 0;
        header_video_buffer_v1003 = 0;
        LOW8(header_video_flags_v1003) = 0;
        close_memory_video(header_video_clock_b_v1003);
        result = free_thunk(header_video_ring_header_v1003);
        header_video_clock_b_v1003 = 0;
        BYTE1(header_video_flags_v1003) = 0;
        is_header_video_open_v1003 = 0;
        *(uint128 *)ymmword_44976F8.m256_f32 = 0u;
        *(uint128 *)&header_video_ring_header_v1003 = 0u;
        *((uint128 *)&header_video_ring_header_v1003 + 1) = 0u;
        header_video_ring_size_v1003 = 0u;
        *(&header_video_ring_size_v1003 + 1) = 0u;
        *(uint128 *)ymmword_44976B8.m256_f32 = 0u;
        *(uint128 *)&ymmword_44976B8.m256_f32[4] = 0u;
        *(uint128 *)ymmword_44976D8.m256_f32 = 0u;
        *(uint128 *)&ymmword_44976D8.m256_f32[4] = 0u;
        *(uint128 *)&ymmword_44976F8.m256_f32[4] = 0u;
        header_video_slot_tail_v1003 = 0u;
        return result;
    }
    if (value_2 <= 2)
        goto LABEL_40;
    value_4 = *pointer_2;
    value_5 = *pointer_3;
    *(uint64 *)&ymmword_4497518.m256_f32[6] = 2;
    ymmword_4497538.m256_f32[0] = -1.004043e17;
    LOW32(ymmword_4497538.m256_f32[1]) = (LOW32(ymmword_4497538.m256_f32[1]) | 1) + 1;
    LOW16(ymmword_4497538.m256_f32[2]) = value_4;
    HIGH16(ymmword_4497538.m256_f32[2]) = value_5;
    LOW16(ymmword_4497538.m256_f32[3]) = value_4;
    HIGH16(ymmword_4497538.m256_f32[3]) = value_5;
    LOW32(ymmword_4497538.m256_f32[4]) = 900;
    if (is_direct_memory_access_enabled_v1003) {
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4120), (uint32)&ymmword_4497518.m256_f32[6], 28, 1);
        if (!pointer_1[1])
            goto LABEL_45;
    } else {
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4120, (int64)&ymmword_4497518.m256_f32[6], 28);
        if (!pointer_1[1])
            goto LABEL_45;
    }
LABEL_42:
    value_6 = pointer_2[1];
    value_7 = pointer_3[1];
    *(uint64 *)&ymmword_44975F8.m256_f32[6] = 2;
    ymmword_4497618.m256_f32[0] = -7.3028336e18;
    LOW32(ymmword_4497618.m256_f32[1]) = (LOW32(ymmword_4497618.m256_f32[1]) | 1) + 1;
    LOW16(ymmword_4497618.m256_f32[2]) = value_6;
    HIGH16(ymmword_4497618.m256_f32[2]) = value_7;
    LOW16(ymmword_4497618.m256_f32[3]) = value_6;
    HIGH16(ymmword_4497618.m256_f32[3]) = value_7;
    LOW32(ymmword_4497618.m256_f32[4]) = 900;
    if (is_direct_memory_access_enabled_v1003)
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4148), (uint32)&ymmword_44975F8.m256_f32[6], 28, 1);
    else
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4148, (int64)&ymmword_44975F8.m256_f32[6], 28);
LABEL_45:
    *(&header_video_ring_header_v1003 + 2) = (void *)header_video_tsc_rate_v1003;
    *((uint32 *)&header_video_ring_header_v1003 + 3) = value_2;
    if (is_direct_memory_access_enabled_v1003)
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 6144), (uint32)(&header_video_ring_header_v1003 + 1), 168, 1);
    else
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 6144,
                                (int64)(&header_video_ring_header_v1003 + 1), 168);
    return log_printf_7eef0("hdrpic: video ring %u x (%dx%d, %dx%d) I420");
}
#endif

// Decoder callback that reads bytes from the movie file.
int64 read_movie_file_db700(void *pointer_1, int arg_1, int64 arg_2) {
    int64 result;

    result = read(*((uint32 *)pointer_1 + 30830), *(void **)&arg_1, (int)arg_2);
    if (result < 0)
        return -1;
    return result;
}

// Decoder callback that returns the stream's stop flag.
int64 is_stream_stop_requested(int64 arg_1) {
    return AT(uint32, arg_1, 16);
}

// Decoder callback that stores the stream's format data and marks it ready.
int64 on_stream_format_known(void *pointer_1, int64 arg_1) {
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;

    result = AT(uint64, arg_1, 96);
    *((uint64 *)pointer_1 + 19) = result;
    wide_2 = AT(uint128, arg_1, 16);
    wide_1 = *(uint128 *)arg_1;
    wide_4 = AT(uint128, arg_1, 48);
    wide_3 = AT(uint128, arg_1, 32);
    wide_5 = AT(uint128, arg_1, 80);
    *(uint128 *)((char *)pointer_1 + 120) = AT(uint128, arg_1, 64);
    *(uint128 *)((char *)pointer_1 + 136) = wide_5;
    *(uint128 *)((char *)pointer_1 + 88) = wide_3;
    *(uint128 *)((char *)pointer_1 + 104) = wide_4;
    *(uint128 *)((char *)pointer_1 + 56) = wide_1;
    *(uint128 *)((char *)pointer_1 + 72) = wide_2;
    *((uint32 *)pointer_1 + 7) = 1;
    return result;
}

// Returns a free picture buffer of the four frame queue if the size fits.
int64 get_free_video_frame_db780(uint32 *pointer_1, int arg_1, int arg_2) {
    int64 value_1;

    if ((uint32)(pointer_1[18523] - pointer_1[18522]) > 3)
        return 0;
    if (arg_1 > pointer_1[12])
        return 0;
    if (arg_2 > pointer_1[13])
        return 0;
    value_1 = 3LL * (pointer_1[18523] & 3);
    pointer_1[2 * value_1 + 18500] = arg_1;
    pointer_1[2 * value_1 + 18501] = arg_2;
    return *(uint64 *)&pointer_1[2 * value_1 + 18498];
}

// Stores the time of the filled frame and advances the queue.
int64 commit_video_frame(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 3LL * (AT(uint32, arg_1, 74092) & 3);
    *(uint64 *)(arg_1 + 24LL * ((AT(uint32, arg_1, 74092))++ & 3) + 74008) = arg_2;
    return result;
}

// Returns the free room in the decoded sound ring.
int64 get_free_audio_space(int64 arg_1) {
    return (uint32)(AT(uint32, arg_1, 74104) - AT(uint32, arg_1, 74108) + 0x10000);
}

// Copies decoded sound into the ring, waiting until there is room.
int64 write_decoded_audio(void *pointer_1, uint32 arg_1, int64 arg_2) {
    int64 result;
    uint32 value_1, value_2, value_4;
    int value_3;
    char *text_1;

    result = 0;
    if ((uint32)arg_2) {
        value_1 = arg_2;
        text_1 = *(char **)&arg_1;
        while (1) {
            value_3 = *((uint32 *)pointer_1 + 18527);
            value_4 = *((uint32 *)pointer_1 + 18526) - value_3 + 0x10000;
            if (value_1 < value_4)
                value_4 = value_1;
            if (*((uint32 *)pointer_1 + 4))
                break;
            if (*((uint32 *)pointer_1 + 18526) - *((uint32 *)pointer_1 + 18527) == -65536) {
                usleep(0xBB8u);
            } else {
                value_2 = 0x10000 - (uint16)value_3;
                if (value_4 < value_2)
                    value_2 = value_4;
                memcpy((void *)(*((uint64 *)pointer_1 + 9262) + 4 * (uint32)(uint16)value_3), text_1, 4 * value_2);
                *((uint32 *)pointer_1 + 18527) += value_2;
                text_1 += 4 * value_2;
                value_1 -= value_2;
                if (!value_1)
                    return 0;
            }
        }
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Decoder callback that seeks in the movie file or returns its size.
int64 seek_movie_file_db8e0(int64 arg_1, int64 arg_2, int arg_3) {
    int value_1, value_2;
    uint64 buffer_1[16];

    value_1 = AT(uint32, arg_1, 123320);
    if (arg_3 != 0x10000)
        return lseek(value_1, arg_2, arg_3);
    value_2 = fstat(value_1, buffer_1);
    return buffer_1[9] | -(int64)(value_2 != 0);
}

// Decoder read callback that takes bytes from the main stream ring.
int64 read_picture_stream_ring(uint32 *pointer_1, void *pointer_2, uint32 arg_1) {
    int value_1;
    uint64 value_2;
    uint32 value_3;
    int64 value_4;

    if ((arg_1 & 0x80000000) != 0) {
        LOW32(value_2) = 0x40000000;
        if (!pointer_1[18496])
            LOW32(value_2) = pointer_1[18495] - pointer_1[18494];
    } else {
        value_1 = pointer_1[18494];
        LOW32(value_2) = -1;
        if (!pointer_1[4]) {
            value_3 = pointer_1[18495] - pointer_1[18494];
            if (arg_1 < value_3)
                value_3 = arg_1;
            if (value_3) {
            LABEL_6:
                value_4 = value_1 & 0x3FFFFF;
                value_2 = (uint32)(0x400000 - value_4);
                if (value_3 < (uint32)value_2)
                    value_2 = value_3;
                memcpy(pointer_2, (void *)(*(uint64 *)((char *)0x120F0LL + (uint64)pointer_1) + value_4), value_2);
                pointer_1[18494] += value_2;
            } else {
                while (!pointer_1[18496] || pointer_1[18495] != pointer_1[18494]) {
                    usleep(0xBB8u);
                    value_1 = pointer_1[18494];
                    if (pointer_1[4])
                        return (uint32)value_2;
                    value_3 = pointer_1[18495] - pointer_1[18494];
                    if (arg_1 < value_3)
                        value_3 = arg_1;
                    if (value_3)
                        goto LABEL_6;
                }
                LOW32(value_2) = 0;
            }
        }
    }
    return (uint32)value_2;
}

// Decoder read callback that takes bytes from the second, sound only ring.
int64 read_sound_stream_ring(uint32 *pointer_1, void *pointer_2, uint32 arg_1) {
    int value_1, value_2, value_3;
    uint64 value_4;
    uint32 value_5;
    int64 value_6;

    if (arg_1) {
        if ((arg_1 & 0x80000000) != 0) {
            LOW32(value_4) = 0x40000000;
            if (!pointer_1[18532])
                LOW32(value_4) = pointer_1[18531] - pointer_1[18530];
        } else {
            value_1 = pointer_1[18531];
            value_2 = pointer_1[18530];
            value_3 = value_2;
            LOW32(value_4) = -1;
            if (!pointer_1[4]) {
                if (value_1 == value_2) {
                    while (!pointer_1[18532] || pointer_1[18531] != pointer_1[18530]) {
                        usleep(0xBB8u);
                        value_1 = pointer_1[18531];
                        value_2 = pointer_1[18530];
                        value_3 = value_2;
                        if (pointer_1[4])
                            return (uint32)value_4;
                        if (value_1 != value_2)
                            goto LABEL_9;
                    }
                    LOW32(value_4) = 0;
                } else {
                LABEL_9:
                    value_5 = value_1 - value_2;
                    value_6 = value_3 & 0xFFFFF;
                    if (arg_1 < value_5)
                        value_5 = arg_1;
                    value_4 = (uint32)(0x100000 - value_6);
                    if (value_5 < (uint32)value_4)
                        value_4 = value_5;
                    memcpy(pointer_2, (void *)(*(uint64 *)((char *)0x12180LL + (uint64)pointer_1) + value_6), value_4);
                    pointer_1[18530] += value_4;
                }
            }
        }
    } else {
        LOW32(value_4) = pointer_1[18533];
    }
    return (uint32)value_4;
}

// ============================================================================
//  Pictures
//  Header pictures, GIF animations, resizing, song covers and icons, and a
//  small JPEG decoder.
//
//  In this file:
//    Header Pictures                              7
//    Animated Pictures                            4
//    Decoding And Resizing                        5
//    Covers And Icons                             5
//    JPEG Decoder                                 4
//    Built Again For Game 1.003.001               17
// ============================================================================

#include "functions.h"

// ============================================================================
//  Header Pictures
// ============================================================================

// Stops the header picture thread and frees its buffers.
int64 stop_header_picture_thread(void) {
    int64 result;

    if (data_36beeac) {
        data_36beea8 = 0;
        pthread_join(data_36beea0, 0);
        data_36beeac = 0;
    }
    reset_header_media_state();
    header_video_address = 0;
    is_header_thread_running = 0;
    return result;
}

extern Vec256 ymmword_36BEF30;
extern Vec256 ymmword_36BEF10;
extern Vec256 ymmword_36BEEF0;
extern Vec256 ymmword_36C11D8;
extern Vec256 ymmword_36C11B8;
extern Vec256 ymmword_36C1198;
extern Vec256 ymmword_36C1038;
extern Vec256 ymmword_36C1098;
extern Vec256 ymmword_36C0F58;
extern Vec256 ymmword_36C0FB8;
extern Vec256 ymmword_36C1018;

// Thread that loads header pictures and videos and feeds their frames to the menu.
void *run_header_picture_thread() {
    int16 value_1; // fps OVERLAPPED
    uint32 value_2;
    uint64 value_3;
    int64 current_header_video_address;
    int game_memory;
    uint32 game_memory_direct;
    int value_4; // r8d OVERLAPPED
    uint64 value_5;
    Vec128 game_memory_direct_2;
    int128 wide_1;
    int64 value_6;
    uint64 value_7;
    int game_memory_direct_3;
    int value_8;
    int value_9;
    uint64 current_close_memory_video;
    int64 value_10; // r14 OVERLAPPED
    int64 value_11; // r15 OVERLAPPED
    char value_12;
    int value_13;
    int value_14;
    int64 value_15; // r13 OVERLAPPED
    int64 value_16; // r12 OVERLAPPED
    int64 value_17;
    int64 value_18;
    int64 TscFrequency;
    int128 wide_2; // rdx OVERLAPPED
    uint64 value_19;
    uint64 value_20;
    int64 value_21;
    int64 value_22;
    bool value_23;
    bool value_24;
    int value_25;
    uint32 value_26;
    int value_27;
    char *text;
    uint64 value_28;
    uint64 value_29;
    bool value_30;
    uint64 value_31;
    uint64 value_32;
    int *current_header_ring_position;
    uint32 value_33;
    uint64 value_34;
    uint64 value_35;
    int64 value_36;
    uint32 current_header_ring_position_2;
    int64 value_37;
    int64 *pointer_1;
    int value_38;
    bool value_39;
    uint32 current_header_ring_position_3;
    int value_40;
    bool value_41;
    uint32 current_header_ring_position_4;
    void *memory_video;
    uint32 value_42;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    int64 value_43;
    uint32 value_44;
    int current_header_ring_position_5;
    bool value_45;
    char *text_2;
    char *text_3;
    uint64 *pointer_6;
    int64 value_46;
    int value_47;
    char value_48;
    int64 value_49;
    char *text_1;
    int *pointer_7;
    uint32 value_50;
    int value_51;
    int value_52;
    int value_53;
    int64 value_54;
    int64 value_55;
    int value_56;
    uint32 value_57;
    int64 value_58;
    int value_59;
    uint32 value_60;
    uint16 value_61;
    uint32 value_62;
    uint32 value_63;
    uint32 value_64;
    uint64 value_65;
    uint32 value_66;
    uint32 value_67;
    int current_header_picture_count;
    uint32 *pointer_8;
    int64 value_68;
    uint32 value_69;
    char value_70;
    char value_71;
    uint32 *pointer_9;
    char value_72;
    int64 value_73;
    char value_74;
    char value_75;
    uint32 *pointer_10;
    int64 value_76;
    Vec256 *current_header_animation_a;
    int *pointer_11;
    char value_77;
    int64 value_78;
    char *text_4;
    char *text_5;
    uint32 *pointer_12;
    int64 value_79;
    int64 value_80;
    uint32 value_81;
    int64 value_82;
    int64 value_83;
    int gif_decode_next_frame_2;
    int64 value_84;
    uint64 value_85;
    uint64 value_86;
    uint64 value_87;
    int value_88;
    int value_89;
    uint32 *pointer_13;
    void *pointer_14;
    int value_90;
    int64 value_91;
    void **pointer_15;
    void **pointer_16;
    int value_92;
    void *header_picture;
    int64 value_93;
    char *text_6;
    void **pointer_17;
    uint32 *pointer_18;
    uint32 *pointer_19;
    int64 text_7;
    int64 value_94;
    int game_memory_direct_4;
    uint64 value_95;
    int64 value_96;
    char *text_8;
    uint64 value_97;
    uint64 value_98;
    int64 value_99;
    int64 value_100;
    int64 value_101;
    int value_102;
    uint64 value_103;
    uint64 value_104;
    int value_105;
    uint64 value_106;
    int write_picture_memory_2;
    int value_107;
    int64 value_108;
    int64 text_9;
    int64 value_109;
    uint64 value_110;
    uint64 value_111;
    int game_memory_direct_5;
    int value_112;
    int64 value_113;
    uint32 value_114;
    int64 value_115;
    int *pointer_20;
    int value_116;
    int64 value_117;
    int value_118;
    uint32 value_119;
    void *pointer_21;
    void *pointer_22;
    uint32 *malloc_thunk_2;
    uint32 *malloc_thunk_3;
    int64 decode_picture_file_2;
    void *malloc_thunk_4;
    int64 value_120;
    int64 decode_picture_file_3;
    int value_121;
    int value_122;
    int value_123;
    char *current_header_video_address_2;
    char *text_10;
    int value_124;
    char *text_11;
    char *text_12;
    void *pointer_23;
    void *pointer_24;
    int value_125;
    uint64 value_126;
    uint64 value_127;
    int64 current_header_next_frame_at;
    void *malloc_thunk_5;
    void *pointer_25;
    uint32 value_128;
    int64 value_129;
    int64 malloc_thunk_6;
    int64 malloc_thunk_7;
    int gif_open_2;
    int gif_open_3;
    int64 value_130;
    void *pointer_26;
    uint32 value_131;
    char *text_13;
    int64 value_132;
    char *text_14;
    char *text_15;
    int gif_decode_next_frame_3;
    int64 value_133;
    uint8 *pointer_27;
    uint8 *pointer_28;
    uint32 value_134;
    void *malloc_thunk_8;
    int value_135;
    int value_136;
    int value_137;
    int value_138;
    int value_139;
    int64 value_140;
    int current_header_video_address_3;
    uint32 *pointer_29;
    int64 value_141;
    int64 current_header_video_address_4;
    char *text_16;
    uint64 value_142;
    int64 value_143;
    int value_144;
    int value_145;
    int value_146;
    int64 value_147;
    int value_148;
    int value_149;
    int current_header_picture_table;
    int64 value_150;
    int *current_header_picture_table_2;
    int value_151;
    uint64 value_152;
    int64 value_153;
    int64 value_154;
    int *pointer_30;
    int game_memory_direct_6;
    uint32 value_155;
    int64 current_header_video_address_5;
    uint64 value_156;
    int *current_header_ring_position_6;
    uint32 value_157;
    int current_header_video_frame_total;
    uint64 value_158;
    uint64 value_159;
    int game_memory_direct_7;
    int value_160;
    int64 value_161;
    int128 wide_3; // rdx OVERLAPPED
    Vec128 current_close_memory_video_2;
    uint64 current_close_memory_video_3;
    uint64 value_162;
    int64 value_163;
    char *text_17;
    int64 value_164;
    int32 value_165;
    Vec128 vector_1;
    int value_166;
    int value_167;
    char value_168;
    uint16 value_169;
    uint16 value_170;
    int value_171;
    char value_172;
    uint16 value_173;
    uint16 value_174;
    uint64 value_175;
    uint32 value_176;
    int64 text_18;
    uint64 value_177;
    int64 text_19;
    int64 value_178;
    uint64 buffer_1[2];
    uint64 value_179;
    uint64 current_header_next_frame_at_2;
    uint64 value_180;
    int value_181;
    uint64 value_182;
    int *pointer_31;
    uint64 value_183;
    int64 value_184;
    int value_185;
    uint64 value_186;
    int64 current_header_video_address_6;
    int value_187;
    int value_188;
    uint64 value_189;
    uint64 value_190;
    uint64 value_191;
    int *current_header_ring_position_7;
    uint64 value_192;
    uint8 value_193;

    // Never set in the original either: leftovers of the registers.
    value_46 = 0;
    while (data_36beea8) {
        clock_gettime(4, &text_18);
        value_3 = 1000 * text_18 + value_177 / 0xF4240;
        value_186 = value_3;
        if (value_3 < header_next_check_at) {
            current_header_video_address = header_video_address;
            if (!header_video_address)
                goto LABEL_3;
            goto LABEL_17;
        }
        header_next_check_at = value_3 + 250;
        if (is_direct_memory_access_enabled)
            game_memory = copy_game_memory_direct(header_box_address + 65424, &text_18, 0x10u, 0);
        else
            game_memory = read_game_memory((void *)pid, (int)header_box_address + 65424, &text_18, 16);
        current_header_video_address = value_177;
        if ((game_memory | (uint32)text_18 ^ 0x31425048) != 0 || value_177 < 0x10000) {
            current_header_video_address = 0;
            value_177 = 0;
            if (header_video_address)
                goto LABEL_13;
        } else if (value_177 != header_video_address) {
        LABEL_13:
            reset_header_media_state();
            current_header_video_address = value_177;
            header_video_address = value_177;
            is_header_thread_running = 0;
            if (!value_177)
                goto LABEL_3;
            goto LABEL_17;
        }
        if (!current_header_video_address) {
        LABEL_3:
            value_2 = 250000;
            goto LABEL_4;
        }
    LABEL_17:
        if (is_direct_memory_access_enabled)
            game_memory_direct = copy_game_memory_direct(current_header_video_address, &value_165, 0x50u, 0);
        else
            game_memory_direct = read_game_memory((void *)pid, current_header_video_address, &value_165, 80);
        game_memory_direct_2 = (Vec128)game_memory_direct;
        game_memory_direct_2.m128i_i32[1] = value_165;
        wide_1 = *(uint128 *)&PUT_DOWN(v_punpcklqdq(game_memory_direct_2, vector_1)) ^ pictures_block_ab7680;
        if (!v_ptestz((Vec128)wide_1, (Vec128)wide_1)) {
            if (is_header_thread_running)
                log_printf("hdrpic: block 0x%lx not ours any more, let go", header_video_address);
            reset_header_media_state();
            is_header_thread_running = 0;
            header_video_address = 0;
            LOW32(value_6) = 250;
            header_next_check_at = value_186 + 250;
            goto LABEL_24;
        }
        if (!is_header_thread_running) {
            *(uint64 *)&wide_1 = 0;
            *(uint128 *)ymmword_36BEEF0.m256_f32 = 0u;
            *(uint128 *)&ymmword_36BEEF0.m256_f32[4] = 0u;
            *(uint128 *)ymmword_36BEF30.m256_f32 = 0u;
            *(uint128 *)&ymmword_36BEF30.m256_f32[4] = 0u;
            *(uint128 *)ymmword_36BEF10.m256_f32 = 0u;
            *(uint128 *)&ymmword_36BEF10.m256_f32[4] = 0u;
            LOW32(ymmword_36BEEF0.m256_f32[1]) = 1;
            if (is_direct_memory_access_enabled)
                game_memory_direct_3 = copy_game_memory_direct(header_video_address + 4096, &header_picture_list_state, 0x60u, 1);
            else
                game_memory_direct_3 = write_game_memory((void *)pid, (int)header_video_address + 4096, &header_picture_list_state, 96);
            LOW32(value_6) = 250;
            if (game_memory_direct_3)
                goto LABEL_24;
            ymmword_36BEEF0.m256_f32[0] = 9.1174627e11;
            if (is_direct_memory_access_enabled)
                copy_game_memory_direct(header_video_address + 4096, &header_picture_list_state, 4u, 1);
            else
                write_game_memory((void *)pid, header_video_address + 4096, &header_picture_list_state, 4);
            value_21 = value_186;
            text_18 = 1145656904;
            value_22 = header_video_address + 6144;
            if (is_direct_memory_access_enabled)
                copy_game_memory_direct(value_22, &text_18, 8u, 1);
            else
                write_game_memory((void *)pid, value_22, &text_18, 8);
            is_header_thread_running = 1;
            header_frame_number = value_166 - 1;
            header_last_selection = vector_1.m128i_i32[2];
            header_frame_time = value_21;
            log_printf("hdrpic: block 0x%lx taken", header_video_address);
        }
        value_7 = value_186;
        if (vector_1.m128i_i32[2] != header_last_selection) {
            header_last_selection = vector_1.m128i_i32[2];
            header_frame_time = value_186;
        }
        if (value_186 >= pictures_long_36beed0) {
            pictures_long_36beed0 = value_186 + 250;
            ++LOW32(ymmword_36BEEF0.m256_f32[2]);
            if (is_direct_memory_access_enabled)
                copy_game_memory_direct(header_video_address + 4104, (int64)&ymmword_36BEEF0.m256_f32[2], 4u, 1);
            else
                write_game_memory((void *)pid, header_video_address + 4104, (int64)&ymmword_36BEEF0.m256_f32[2], 4);
        }
        if (value_166 != header_frame_number) {
            header_frame_number = value_166;
            publish_header_picture_list();
            if (LOW32(ymmword_36C0F58.m256_f32[0])) {
                if (!LOW32(ymmword_36C1038.m256_f32[0]))
                    goto LABEL_79;
            } else {
                *(uint64 *)ymmword_36C0F58.m256_f32 = 0;
                if (!LOW32(ymmword_36C1038.m256_f32[0]))
                LABEL_79:
                    ymmword_36C1038.m256_f32[1] = 0.0;
            }
        }
        value_185 = 0;
        value_188 = 0;
        value_179 = value_7 - header_frame_time;
        if (value_168 != 2 || value_167 != -609068393 || !value_169 || !value_170) {
            LOW32(buffer_1[0]) = 0;
        LABEL_53:
            value_11 = 0;
            value_12 = 1;
            value_10 = 0;
            LOW32(current_close_memory_video) = 0;
            if (value_172 != 2)
                goto LABEL_67;
            goto LABEL_54;
        }
        LOW32(buffer_1[0]) = BYTE2(header_video_flags) == 0;
        if (BYTE2(header_video_flags))
            goto LABEL_53;
        value_8 = 2;
        value_9 = value_170;
        LOW32(current_close_memory_video) = 1;
        if (value_169 >= 3u)
            value_8 = value_169;
        value_10 = value_8 & 0xFFFFFFFE;
        if (value_169 >= 0x325u)
            value_10 = 806;
        if (value_170 < 3u)
            value_9 = 2;
        LOW16(value_185) = value_10;
        value_11 = value_9 & 0xFFFFFFFE;
        if (value_170 >= 0xD9u)
            value_11 = 218;
        value_12 = 0;
        LOW16(value_188) = value_11;
        if (value_172 != 2) {
        LABEL_67:
            HIGH32(buffer_1[0]) = 0;
            goto LABEL_68;
        }
    LABEL_54:
        if (value_171 != -557141567 || !value_173 || !value_174)
            goto LABEL_67;
        HIGH32(buffer_1[0]) = BYTE3(header_video_flags) == 0;
        if (!BYTE3(header_video_flags)) {
            value_13 = 2;
            value_14 = value_174;
            if (value_173 >= 3u)
                value_13 = value_173;
            value_15 = value_13 & 0xFFFFFFFE;
            if (value_173 >= 0x325u)
                value_15 = 806;
            if (value_174 < 3u)
                value_14 = 2;
            HIGH16(value_185) = value_15;
            value_16 = value_14 & 0xFFFFFFFE;
            value_17 = 1;
            if (value_174 >= 0x4Bu)
                value_16 = 76;
            HIGH16(value_188) = value_16;
            goto LABEL_74;
        }
    LABEL_68:
        value_17 = 0;
        value_15 = 0;
        value_16 = 0;
        if (value_12) {
            if ((uint16)header_video_flags || is_header_video_open) {
                value_18 = 250;
                text_18 = 0;
                value_187 = 0;
                if ((uint16)header_video_flags)
                    ((int64 (*)())publish_video_ring)(&text_18, &value_187, &value_187, 0);
                current_close_memory_video = (uint64)close_memory_video;
                close_memory_video(header_video_clock_a);
                free_thunk(header_video_buffer);
                header_video_clock_a = 0;
                header_video_buffer = 0;
                LOW8(header_video_flags) = 0;
                close_memory_video(header_video_clock_b);
                free_thunk(header_video_ring_header);
                *(uint64 *)&wide_1 = 0;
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
                goto LABEL_179;
            }
        LABEL_104:
            value_18 = 250;
            goto LABEL_179;
        }
    LABEL_74:
        if (header_video_tsc_rate)
            goto LABEL_95;
        LOW32(value_191) = value_17;
        if (!0x56C5270LL) {
            header_video_tsc_rate = 0;
        LABEL_85:
            LOW32(current_header_ring_position_7) = current_close_memory_video;
            clock_gettime(4, &text_18);
            current_header_next_frame_at_2 = text_18;
            wide_2 = value_177 >> 3;
            *(int128 *)((char *)&wide_2 - 8) = 0x20C49BA5E353F7CFuLL;
            value_182 = (uint64)((wide_2 * (uint128)0x20C49BA5E353F7CFuLL) >> 64) >> 4;
            value_19 = __rdtsc();
            value_192 = (uint32)value_19;
            usleep(0xC350u);
            __rdtsc();
            clock_gettime(4, &text_18);
            value_20 =
                ((uint64)(((value_177 >> 3) * (uint128)0LL) >> 64) >> 4) - value_182 + 1000000 * (text_18 - current_header_next_frame_at_2);
            if (HIGH32(value_20))
                TscFrequency = 0 / value_20;
            else
                TscFrequency = 0 / (uint32)value_20;
            LOW32(current_close_memory_video) = (uint32)current_header_ring_position_7;
            header_video_tsc_rate = TscFrequency;
            goto LABEL_94;
        }
        TscFrequency = sceKernelGetTscFrequency();
        header_video_tsc_rate = TscFrequency;
        if (!TscFrequency)
            goto LABEL_85;
    LABEL_94:
        log_printf("hdrpic: TSC %lu Hz", TscFrequency);
        value_17 = (uint32)value_191;
    LABEL_95:
        if ((uint32)current_close_memory_video != (uint8)header_video_flags ||
            (wide_1 =
                 (int128)AS(long, v_pmovsxwd(v_pcmpeqw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint32)value_10, *(Vec128 *)(&value_10 - 1), 1),
                                                                         *(Vec128 *)(&value_1 - 4), 2),
                                                                *(Vec128 *)(&value_15 - 1), 3),
                                                       (Vec128)(uint64) * (&header_video_ring_header + 3)))),
             (uint8)mm_movemask_ps((Vec128)wide_1) != 15) ||
            (uint32)value_17 != BYTE1(header_video_flags)) {
            ((int64 (*)())publish_video_ring)(buffer_1, &value_185, &value_188, value_17);
            if (!*((uint32 *)&header_video_ring_header + 3))
                goto LABEL_104;
        }
        value_23 = value_179 >= 0xBB8;
        value_24 = (value_176 & 1) == 0;
        value_25 = (value_176 >> 1) + 1;
        value_4 = header_ring_slot_count[0];
        if (is_header_video_open != 0 && is_header_reload_active == 0) {
            value_26 = value_176 + 1;
            if ((int)(value_176 + 1 - 2 * header_ring_slot_count[0]) >= 0)
                is_header_reload_requested = 1;
            value_27 = 0;
            if (value_25 == header_ring_slot_count[0])
                goto LABEL_111;
        LABEL_109:
            header_ring_slot_count[0] = (value_176 >> 1) + 1;
            value_27 = 1;
            is_header_reload_active = is_header_reload_requested != 0;
            header_ring_position = 0;
            is_header_video_open = 1;
            if (is_header_reload_requested)
                goto LABEL_113;
            goto LABEL_110;
        }
        if (!is_header_video_open || value_25 != header_ring_slot_count[0])
            goto LABEL_109;
        value_27 = 0;
        if (is_header_reload_active)
            goto LABEL_113;
    LABEL_110:
        value_26 = value_176 + 1;
    LABEL_111:
        if ((int)(value_26 + 2 * ~(value_176 >> 1)) >= 0)
            is_header_reload_requested = 1;
    LABEL_113:
        if (value_27) {
            *(uint64 *)&wide_1 = 0;
            *(uint128 *)&ymmword_36C11D8.m256_f32[4] = 0u;
            header_video_slot_tail = 0u;
            *(uint128 *)&ymmword_36C11B8.m256_f32[4] = 0u;
            *(uint128 *)ymmword_36C11D8.m256_f32 = 0u;
            *(uint128 *)&ymmword_36C1198.m256_f32[4] = 0u;
            *(uint128 *)ymmword_36C11B8.m256_f32 = 0u;
            *(&size + 1) = 0u;
            *(uint128 *)ymmword_36C1198.m256_f32 = 0u;
            if (is_direct_memory_access_enabled)
                copy_game_memory_direct(header_video_address + 6184, (int64)&size + 16, 0x80u, 1);
            else
                write_game_memory((void *)pid, header_video_address + 6184, (int64)&size + 16, 128);
            text = "loop";
            if (!is_header_reload_active)
                text = "intro";
            log_printf("hdrpic: video %s for open %u (intro played: %d)", text, (uint32)header_ring_slot_count[0],
                       (uint8)is_header_reload_requested, 0.0);
        }
        value_28 = 0;
        LOW8(current_close_memory_video) = value_23 || value_24;
        if (!(uint8)current_close_memory_video) {
            value_29 = __rdtsc();
            if (header_video_tsc_rate) {
                value_30 = value_29 <= value_175;
                value_31 = value_29 - value_175;
                if (!value_30) {
                    value_32 = 30 * value_31;
                    if ((header_video_tsc_rate | value_32) >> 32)
                        value_28 = value_32 / header_video_tsc_rate;
                    else
                        value_28 = (uint32)value_32 / (uint32)header_video_tsc_rate;
                }
            }
        }
        if (header_next_frame_at <= value_186) {
            current_header_ring_position = (int *)(uint32)header_ring_position;
            if ((uint32)value_28 >= header_ring_position + 900 && ((uint32)header_ring_position > 0x383 || is_header_reload_active == 1)) {
                current_header_ring_position = (int *)(900 * (((int)value_28 - header_ring_position) / 0x384u) + header_ring_position);
                header_ring_position += 900 * (((int)value_28 - header_ring_position) / 0x384u);
            }
            value_33 = *((uint32 *)&header_video_ring_header + 3) + value_28 - 2;
            if ((uint32)current_header_ring_position <= value_33) {
                value_189 = 0;
                value_182 = value_28;
                LOW8(pointer_31) = current_close_memory_video;
                current_header_video_address_6 = *((uint32 *)&header_video_ring_header + 3);
                LOW32(value_183) = *((uint32 *)&header_video_ring_header + 3) + value_28 - 2;
                while (2) {
                    current_close_memory_video = (uint64)&text_18;
                    current_header_ring_position_7 = current_header_ring_position;
                    clock_gettime(4, &text_18);
                    current_header_ring_position_2 = (uint32)current_header_ring_position_7;
                    value_37 = 0;
                    value_38 = (uint32)current_header_ring_position_7 - 900;
                    value_184 = text_18;
                    pointer_1 = &text_18;
                    value_180 = value_177;
                    LOW32(value_190) = (uint32)current_header_ring_position_7 - 900;
                    LOW8(value_38) = 1;
                    do {
                        if (*((uint8 *)&header_ring_slot_count[12] + value_37)) {
                            value_192 = (uint64)pointer_1;
                            LOW32(value_191) = value_38;
                            if (current_header_ring_position_2 >= (uint32)value_28)
                                current_header_next_frame_at_2 = *(uint64 *)&header_ring_slot_count[2 * value_37 + 14];
                            else
                                current_header_next_frame_at_2 = 0;
                            current_header_ring_position_3 = current_header_ring_position_2;
                            value_40 = 0;
                            value_41 = current_header_ring_position_2 < 0x384 && is_header_reload_active == 0;
                            if (!value_41) {
                                current_header_ring_position_4 = current_header_ring_position_2;
                                value_40 = 1;
                                if (!is_header_reload_active)
                                    current_header_ring_position_4 = value_190;
                                current_header_ring_position_3 = current_header_ring_position_4 % 0x384;
                            }
                            memory_video = *(void **)&header_ring_slot_count[2 * value_37 + 4];
                            if (!memory_video || header_ring_slot_count[value_37 + 8] != value_40 ||
                                (value_42 = header_ring_slot_count[value_37 + 10], value_42 > current_header_ring_position_3)) {
                                close_memory_video(*(uint64 **)&header_ring_slot_count[2 * value_37 + 4]);
                                value_39 = (value_191 & 1) == 0;
                                pointer_2 = &pictures_data_22bda40;
                                pointer_3 = &pictures_data_230912c;
                                pointer_4 = &pictures_data_21c9a50;
                                pointer_5 = &pictures_data_2217c85;
                                *(uint64 *)&header_ring_slot_count[2 * value_37 + 4] = 0;
                                if (!value_39) {
                                    pointer_2 = &data_2217c90;
                                    pointer_3 = &data_22bda3a;
                                    pointer_4 = &data_21130a0;
                                    pointer_5 = &data_21c9a41;
                                }
                                if (!value_41) {
                                    pointer_4 = pointer_2;
                                    pointer_5 = pointer_3;
                                }
                                value_43 = pointer_5 - pointer_4;
                                if (!value_43)
                                    goto LABEL_169;
                                memory_video = (void *)open_memory_video(pointer_4, value_43, &text_18, &value_187);
                                *(uint64 *)&header_ring_slot_count[2 * value_37 + 4] = memory_video;
                                if (!memory_video)
                                    goto LABEL_169;
                                value_42 = 0;
                                header_ring_slot_count[value_37 + 8] = value_40;
                                header_ring_slot_count[value_37 + 10] = 0;
                            }
                            if (value_42 < current_header_ring_position_3) {
                                while ((uint32)decode_next_video_frame(*(void **)&header_ring_slot_count[2 * value_37 + 4], 0, 0, 0) == 1) {
                                    value_44 = header_ring_slot_count[value_37 + 10] + 1;
                                    header_ring_slot_count[value_37 + 10] = value_44;
                                    if (value_44 >= current_header_ring_position_3) {
                                        memory_video = *(void **)&header_ring_slot_count[2 * value_37 + 4];
                                        goto LABEL_140;
                                    }
                                }
                            LABEL_169:
                                text_2 = "decode";
                                text_3 = "footer";
                                if ((uint32)current_header_ring_position_7 < (uint32)value_182)
                                    text_2 = "decode (catching up)";
                                *(uint64 *)&wide_1 = v_pmovzxbd((Vec128)(uint64)header_video_flags).m128i_u64[0];
                                text_18 = wide_1;
                                if ((value_191 & 1) != 0)
                                    text_3 = "header";
                                log_printf("hdrpic: %s video failed (%s): its picture instead", text_3, text_2);
                                *((uint8 *)&header_ring_slot_count[12] + value_37 + 2) = 1;
                                pointer_6 = *(uint64 **)&header_ring_slot_count[2 * value_37 + 4];
                                *(uint32 *)value_192 = 0;
                                close_memory_video(pointer_6);
                                *(uint64 *)&header_ring_slot_count[2 * value_37 + 4] = 0;
                                ((int64 (*)())publish_video_ring)(&text_18, &header_video_ring_header + 3,
                                                                  (char *)&header_video_ring_header + 28, value_46);
                                value_18 = 5;
                                goto LABEL_179;
                            }
                        LABEL_140:
                            if ((uint32)decode_next_video_frame(memory_video, current_header_next_frame_at_2,
                                                                *((uint16 *)&header_ring_slot_count[22] + value_37),
                                                                *((uint16 *)&header_ring_slot_count[23] + value_37)) != 1)
                                goto LABEL_169;
                            ++header_ring_slot_count[value_37 + 10];
                            LOW32(value_28) = value_182;
                            current_header_ring_position_2 = (uint32)current_header_ring_position_7;
                            LOW8(value_38) = value_191;
                        }
                        value_37 = 1;
                        pointer_1 = (int64 *)((char *)&text_18 + 4);
                        value_39 = (value_38 & 1) == 0;
                        value_38 = 0;
                    } while (!value_39);
                    ++header_ring_position;
                    clock_gettime(4, &text_18);
                    current_header_ring_position_5 = (int)current_header_ring_position_7;
                    if ((uint32)current_header_ring_position_7 >= (uint32)value_28) {
                        value_152 = text_18;
                        current_header_next_frame_at_2 = ((value_180 >> 3) * (uint128)0LL) >> 64;
                        value_191 = ((value_177 >> 3) * (uint128)0LL) >> 64;
                        current_close_memory_video = (uint32)current_header_ring_position_7 % *((uint32 *)&header_video_ring_header + 3);
                        value_153 = 4 * current_close_memory_video;
                        value_154 = 16 * ((uint32)current_header_ring_position_7 % *((uint32 *)&header_video_ring_header + 3)) + 6184;
                        header_ring_slot_count[value_153 + 28] |= 1u;
                        header_ring_slot_count[value_153 + 29] = header_ring_slot_count[0];
                        header_ring_slot_count[value_153 + 30] = current_header_ring_position_5;
                        pointer_30 = &header_ring_slot_count[4 * current_close_memory_video + 28];
                        if (is_direct_memory_access_enabled)
                            game_memory_direct_6 = copy_game_memory_direct(value_154 + header_video_address, pointer_30, 0x10u, 1);
                        else
                            game_memory_direct_6 =
                                write_game_memory((void *)pid, (int)value_154 + (int)header_video_address, pointer_30, 16);
                        if (game_memory_direct_6) {
                            value_18 = 250;
                            goto LABEL_179;
                        }
                        value_155 = 0;
                        current_header_video_address_5 = header_video_address;
                        value_182 = value_152;
                        if ((uint8)header_video_flags &&
                            (value_18 = 250,
                             (value_156 =
                                  *((uint16 *)&header_video_ring_header + 12) * (uint64) * ((uint16 *)&header_video_ring_header + 14) +
                                  ((*((uint16 *)&header_video_ring_header + 12) * (uint32) * ((uint16 *)&header_video_ring_header + 14)) >>
                                   1)) != 0)) {
                            if ((uint32)write_picture_memory(header_video_address + current_close_memory_video * size + 0x4000,
                                                             header_video_buffer, value_156))
                                goto LABEL_179;
                            current_header_video_address_5 = header_video_address;
                            current_header_ring_position_6 = pointer_30;
                            value_155 = 0;
                            value_157 = (uint32)(value_156 + 4095) >> 12;
                        } else {
                            value_157 = 0;
                            current_header_ring_position_6 = pointer_30;
                        }
                        current_header_video_frame_total = header_video_frame_total + value_157;
                        header_video_frame_total = current_header_video_frame_total;
                        if (BYTE1(header_video_flags)) {
                            value_18 = 250;
                            value_158 =
                                *((uint16 *)&header_video_ring_header + 13) * (uint64) * ((uint16 *)&header_video_ring_header + 15) +
                                ((*((uint16 *)&header_video_ring_header + 13) * (uint32) * ((uint16 *)&header_video_ring_header + 15)) >>
                                 1);
                            if (value_158) {
                                current_header_ring_position_7 = current_header_ring_position_6;
                                if ((uint32)write_picture_memory((int64)0xD4000LL + current_header_video_address_5 +
                                                                     current_close_memory_video * *(&size + 1),
                                                                 header_video_ring_header, value_158))
                                    goto LABEL_179;
                                current_header_video_frame_total = header_video_frame_total;
                                current_header_video_address_5 = header_video_address;
                                current_close_memory_video = value_191;
                                current_header_ring_position_6 = current_header_ring_position_7;
                                value_155 = (uint32)(value_158 + 4095) >> 12;
                            } else {
                                current_close_memory_video = value_191;
                            }
                        } else {
                            current_close_memory_video = value_191;
                            value_18 = 250;
                        }
                        value_159 = value_154 + current_header_video_address_5;
                        header_video_frame_total = value_155 + current_header_video_frame_total;
                        ++*current_header_ring_position_6;
                        if (is_direct_memory_access_enabled)
                            game_memory_direct_7 = copy_game_memory_direct(value_159, current_header_ring_position_6, 4u, 1);
                        else
                            game_memory_direct_7 = write_game_memory((void *)pid, value_159, current_header_ring_position_6, 4);
                        if (!game_memory_direct_7) {
                            value_160 = 1000000 * value_182;
                            value_191 = current_close_memory_video >> 4;
                            value_161 = -1000000 * value_184 - (current_header_next_frame_at_2 >> 4);
                            clock_gettime(4, &text_18);
                            wide_3 = value_177 >> 3;
                            *(int128 *)((char *)&wide_3 - 8) = 0x20C49BA5E353F7CFuLL;
                            LOW32(header_video_serial) = header_video_serial + 1;
                            current_close_memory_video =
                                ((uint64)((wide_3 * (uint128)0x20C49BA5E353F7CFuLL) >> 64) >> 4) + value_161 + 1000000 * text_18;
                            current_close_memory_video_2 = (Vec128)(uint32)current_close_memory_video;
                            current_close_memory_video_2.m128i_i32[1] = value_161 + value_160 + value_191;
                            *(uint64 *)&wide_1 =
                                v_paddd((Vec128) * ((uint64 *)&header_video_serial + 1), current_close_memory_video_2).m128i_u64[0];
                            *((uint64 *)&header_video_serial + 1) = wide_1;
                            clock_gettime(4, &text_18);
                            *(uint128 *)(&value_4 - 2) = 0x20C49BA5E353F7CFuLL;
                            current_close_memory_video_3 = current_close_memory_video;
                            LOW32(current_close_memory_video) = (uint8)pointer_31;
                            header_next_frame_at = current_close_memory_video_3 / 0x3E8 + 1000 * text_18;
                            value_33 = value_183;
                            if ((uint32)header_video_serial >= 0x12CuLL) {
                                value_162 = 30LL * DWORD2(header_video_serial);
                                if ((value_162 & 0x1F00000000LL) != 0)
                                    current_close_memory_video = value_162 / (uint32)header_video_serial;
                                else
                                    LOW32(current_close_memory_video) = (uint32)value_162 / (uint32)header_video_serial;
                                log_printf(
                                    "hdrpic: video %u frames, %u late, %u.%u ms a frame (%u.%u unpacking, %u pages), %u%% of 30 fps",
                                    (uint32)header_video_serial, DWORD1(header_video_serial),
                                    DWORD2(header_video_serial) / (uint32)header_video_serial / 0x3E8,
                                    DWORD2(header_video_serial) / (uint32)header_video_serial / 0x64 -
                                        10 * ((429496730 * (DWORD2(header_video_serial) / (uint32)header_video_serial / 0x64uLL)) >> 32),
                                    HIGH32(header_video_serial) / (uint32)header_video_serial / 0x3E8,
                                    HIGH32(header_video_serial) / (uint32)header_video_serial / 0x64 -
                                        10 * ((429496730 * (HIGH32(header_video_serial) / (uint32)header_video_serial / 0x64uLL)) >> 32),
                                    header_video_frame_total / (uint32)header_video_serial, (uint32)current_close_memory_video / 0x2710);
                                LOW32(current_close_memory_video) = (uint8)pointer_31;
                                value_33 = value_183;
                                *(uint64 *)&wide_1 = 0;
                                header_video_frame_total = 0;
                                header_video_serial = 0u;
                            }
                            break;
                        }
                        goto LABEL_179;
                    }
                    ++DWORD1(header_video_serial);
                    value_33 = value_183;
                    LOW32(current_close_memory_video) = (uint8)pointer_31;
                    current_header_ring_position = (int *)(uint32)header_ring_position;
                    if (header_ring_position <= (uint32)value_183) {
                        value_45 = (uint32)value_189 < 0x3B;
                        value_189 = (uint32)(value_189 + 1);
                        if (value_45)
                            continue;
                    }
                    break;
                }
            }
            value_18 = 50;
            if (header_ring_position <= value_33)
                value_18 = 1;
            if (!((header_ring_position <= value_33) | (uint8)current_close_memory_video)) {
                value_34 = value_175;
                value_35 = __rdtsc();
                value_36 = 1000 * (((uint64)(uint32)-HIGH32(value_35) << 32) + value_34 - (uint32)value_35);
                if ((header_video_tsc_rate | (uint64)value_36) >> 32)
                    value_18 = value_36 / header_video_tsc_rate;
                else
                    value_18 = (uint32)value_36 / (uint32)header_video_tsc_rate;
                if (value_18 < 2)
                    value_18 = 1;
                if (value_18 >= 50)
                    value_18 = 50;
            }
        } else {
            value_18 = (uint32)(header_next_frame_at - value_186);
        }
    LABEL_179:
        if (!LOW32(ymmword_36C1038.m256_f32[0]) || !*(uint64 *)ymmword_36C1098.m256_f32 ||
            *(int *)(*(uint64 *)ymmword_36C1098.m256_f32 + 40LL) < 2 ||
            LOW32(ymmword_36C0F58.m256_f32[0]) != LOW32(ymmword_36C1038.m256_f32[0]) || !*(uint64 *)ymmword_36C0FB8.m256_f32 ||
            *(int *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 40LL) < 2 ||
            *(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 32LL) != *(uint32 *)(*(uint64 *)ymmword_36C1098.m256_f32 + 32LL) ||
            (value_47 = 0,
             *(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 36LL) != *(uint32 *)(*(uint64 *)ymmword_36C1098.m256_f32 + 36LL))) {
            value_47 = pictures_int_36beeb4;
        }
        value_6 = value_18;
        value_48 = 0;
        LOW8(current_close_memory_video) = 1;
        LOW32(value_182) = value_47;
        value_163 = value_186 + 250;
        do {
            value_49 = ((uint8)value_47 + value_48) & 1;
            if (*((uint8 *)&header_ring_slot_count[12] + value_49))
                goto LABEL_190;
            value_191 = value_6;
            LOW32(current_header_ring_position_7) = current_close_memory_video;
            current_header_next_frame_at_2 = header_next_frame_at;
            LOW8(value_4) = value_179 < 0xBB8;
            LOW8(value_5) = vector_1.m128i_i32[3] != 0;
            text_1 = (char *)&data_36beea0 + 224 * value_49 + 8376;
            if (*((uint8 *)&value_167 + 20 * value_49 + 4) != 2) {
            LABEL_218:
                if (*(uint32 *)text_1 || *((uint32 *)&data_36beea0 + 56 * value_49 + 2095) ||
                    *((uint32 *)&data_36beea0 + 56 * value_49 + 2140)) {
                    close_gif_animation(text_1);
                    *((uint32 *)&data_36beea0 + 56 * value_49 + 2095) = 0;
                    *((uint64 *)&data_36beea0 + 28 * value_49 + 1070) = 0;
                    *((uint32 *)&data_36beea0 + 56 * value_49 + 2142) = 0;
                    value_58 = (uint32)(28 * value_49);
                    if (is_direct_memory_access_enabled)
                        copy_game_memory_direct(value_58 + header_video_address + 4120, (int64)&data_36beea0 + 224 * value_49 + 8560, 0x1Cu,
                                                1);
                    else
                        write_game_memory((void *)pid, value_58 + header_video_address + 4120, (int64)&data_36beea0 + 224 * value_49 + 8560,
                                          28);
                }
            LABEL_224:
                LOW32(value_54) = 250;
            LABEL_225:
                value_6 = value_191;
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                goto LABEL_226;
            }
            pointer_7 = &value_167 + 5 * value_49;
            value_50 = *pointer_7;
            if (*pointer_7 == 609500599) {
                if (data_3555300 != *((uint32 *)&data_36beea0 + 56 * value_49 + 2149))
                    *((uint32 *)&data_36beea0 + 56 * value_49 + 2095) = 0;
                if (*((uint8 *)pointer_7 + 4) != 2)
                    goto LABEL_218;
                value_50 = *pointer_7;
            } else if (!*((uint16 *)pointer_7 + 4) || !*((uint16 *)pointer_7 + 5)) {
                goto LABEL_218;
            }
            value_192 = (uint64)&data_36beea0 + 224 * value_49 + 8376;
            if (value_50 != *((uint32 *)&data_36beea0 + 56 * value_49 + 2095)) {
                *((uint32 *)&data_36beea0 + 56 * value_49 + 2095) = value_50;
                if (value_50) {
                    if (value_50 == pictures_data_b02a50[value_49] || value_50 == pictures_data_b02a50[value_49 + 2] ||
                        value_50 == pictures_data_b02a50[value_49 + 4] || value_50 == pictures_data_b02a50[value_49 + 6] ||
                        value_50 == pictures_data_b02a50[value_49 + 8] || value_50 == pictures_data_b02a50[value_49 + 10] ||
                        value_50 == pictures_data_b02a50[value_49 + 12] || value_50 == pictures_data_b02a50[value_49 + 14] ||
                        value_50 == pictures_data_b02a50[value_49 + 16] || value_50 == pictures_data_b02a50[value_49 + 18] ||
                        value_50 == pictures_data_b02a50[value_49 + 20]) {
                        LOW32(value_190) = value_50;
                        value_51 = value_4;
                        value_52 = value_5;
                        close_gif_animation(text_1);
                        text_1 = (char *)value_192;
                        LOW32(value_5) = value_52;
                        pointer_7 = &value_167 + 5 * value_49;
                        value_4 = value_51;
                        *(uint32 *)value_192 = value_190;
                        *((uint32 *)text_1 + 40) = 1;
                        AT(uint64, text_1, 204) = 0x100000000LL;
                        goto LABEL_214;
                    }
                    if (value_50 == -557141567 || value_50 == -609068393) {
                        pointer_27 = &pictures_data_2309130;
                        pointer_28 = &pictures_data_2340e7b;
                        value_187 = 4;
                        if (value_50 == -557141567) {
                            pointer_27 = &data_2340e80;
                            pointer_28 = &data_23525ee;
                        }
                        value_78 = pointer_28 - pointer_27;
                        value_190 = (uint64)pointer_27;
                        if (value_78) {
                            text_4 = "leonida_footer.png (built-in)";
                            value_77 = 1;
                            text_5 = "/data/leonida/data";
                            if (!(uint32)value_49)
                                text_4 = "leonida_header.png (built-in)";
                            goto LABEL_280;
                        }
                    LABEL_241:
                        current_header_picture_count = header_picture_count;
                        if (header_picture_count <= 0) {
                        LABEL_245:
                            value_69 = value_50;
                            value_70 = value_4;
                            value_71 = value_5;
                            publish_header_picture_list();
                            text_1 = (char *)value_192;
                            current_header_picture_count = header_picture_count;
                            LOW8(value_5) = value_71;
                            value_50 = value_69;
                            if (header_picture_count <= 0)
                                goto LABEL_283;
                            pointer_7 = &value_167 + 5 * value_49;
                            LOW8(value_4) = value_70;
                            pointer_9 = &pictures_data_36bef8c;
                            value_68 = 0;
                            while (*pointer_9 != value_69) {
                                ++value_68;
                                pointer_9 += 16;
                                if (header_picture_count == value_68)
                                    goto LABEL_283;
                            }
                        } else {
                            pointer_8 = &pictures_data_36bef8c;
                            value_68 = 0;
                            while (*pointer_8 != value_50) {
                                ++value_68;
                                pointer_8 += 16;
                                if (header_picture_count == value_68)
                                    goto LABEL_245;
                            }
                        }
                        if (current_header_picture_count <= (int)value_68) {
                        LABEL_283:
                            close_gif_animation(text_1);
                            *((uint64 *)text_1 + 23) = 0x100000003LL;
                            *((uint32 *)text_1 + 48) = value_50;
                            value_80 = (uint32)(28 * value_49);
                            if (is_direct_memory_access_enabled)
                                copy_game_memory_direct(value_80 + header_video_address + 4120, (int64)(text_1 + 184), 0x1Cu, 1);
                            else
                                write_game_memory((void *)pid, value_80 + header_video_address + 4120, (int64)(text_1 + 184), 28);
                            text_6 = "footer";
                            if (!(uint32)value_49)
                                text_6 = "header";
                            log_printf("hdrpic: %s: picture %08x not in the folder", text_6, value_50, *(double *)&wide_1);
                            goto LABEL_224;
                        }
                        value_77 = 0;
                        value_78 = 0;
                        text_4 = (char *)&data_36beea0 + 64 * (int64)(int)value_68 + 176;
                        text_5 = "/data/leonida/images";
                    LABEL_280:
                        value_193 = value_4;
                        LOW8(value_183) = value_5;
                        pointer_31 = pointer_7;
                        snprintf((char *)&text_18, 0xA0u, "%s/%s", text_5, text_4);
                        pointer_12 = (uint32 *)value_192;
                        value_39 = AT(uint32, value_192, 184) == 2;
                        value_189 = value_192 + 184;
                        if (!value_39) {
                            AT(uint64, value_192, 184) = 1;
                            pointer_12[48] = value_50;
                            value_79 = (uint32)(28 * value_49);
                            if (is_direct_memory_access_enabled)
                                copy_game_memory_direct(value_79 + header_video_address + 4120, value_189, 0x1Cu, 1);
                            else
                                write_game_memory((void *)pid, value_79 + header_video_address + 4120, value_189, 28);
                            pointer_12 = (uint32 *)value_192;
                        }
                        current_header_video_address_6 = (int64)text_4;
                        if (value_77) {
                            if (value_78 > 0x1000000) {
                                value_190 = value_78;
                                value_119 = 3;
                                goto LABEL_453;
                            }
                            if (value_78 <= 0) {
                                value_190 = value_78;
                                value_119 = 4;
                                goto LABEL_453;
                            }
                            malloc_thunk_2 = (uint32 *)malloc_thunk(value_78);
                            if (!malloc_thunk_2) {
                                value_190 = value_78;
                                value_119 = 6;
                                goto LABEL_452;
                            }
                            malloc_thunk_3 = malloc_thunk_2;
                            memcpy(malloc_thunk_2, (void *)value_190, value_78);
                        } else {
                            pointer_21 = fopen((char *)&text_18, "rb");
                            if (!pointer_21) {
                                value_119 = 4;
                                value_190 = -1;
                                goto LABEL_452;
                            }
                            pointer_22 = pointer_21;
                            value_119 = 4;
                            if (fseek(pointer_21, 0, 2)) {
                                value_190 = -1;
                                goto LABEL_451;
                            }
                            pointer_23 = pointer_22;
                            pointer_24 = (void *)ftell(pointer_22);
                            value_180 = (uint64)pointer_23;
                            fseek(pointer_23, 0, 0);
                            value_190 = (uint64)pointer_24;
                            if ((int64)pointer_24 > 0x1000000) {
                                pointer_22 = (void *)value_180;
                                value_119 = 3;
                                goto LABEL_451;
                            }
                            if ((int64)pointer_24 <= 0) {
                                pointer_22 = (void *)value_180;
                                goto LABEL_451;
                            }
                            malloc_thunk_5 = (void *)malloc_thunk(pointer_24);
                            if (!malloc_thunk_5) {
                                pointer_22 = (void *)value_180;
                                value_119 = 6;
                                goto LABEL_451;
                            }
                            pointer_25 = (void *)value_180;
                            value_184 = (int64)malloc_thunk_5;
                            if ((void *)fread(malloc_thunk_5, 1u, pointer_24, (void *)value_180) != pointer_24) {
                                free_thunk((void *)value_184);
                                pointer_22 = pointer_25;
                            LABEL_451:
                                fclose(pointer_22);
                            LABEL_452:
                                pointer_12 = (uint32 *)value_192;
                            LABEL_453:
                                close_gif_animation(pointer_12);
                                pointer_12[46] = 3;
                                pointer_12[47] = value_119;
                                pointer_12[48] = value_50;
                                value_132 = (uint32)(28 * value_49);
                                if (is_direct_memory_access_enabled)
                                    copy_game_memory_direct(value_132 + header_video_address + 4120, value_189, 0x1Cu, 1);
                                else
                                    write_game_memory((void *)pid, value_132 + header_video_address + 4120, value_189, 28);
                                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                                text_14 = "footer";
                                if (!(uint32)value_49)
                                    text_14 = "header";
                                log_printf("hdrpic: %s \"%s\": not read (%ld bytes, error %d)", text_14, current_header_video_address_6,
                                           value_190, value_119, *(double *)&wide_1);
                            LABEL_459:
                                value_6 = value_191;
                                LOW32(value_54) = 250;
                                goto LABEL_226;
                            }
                            fclose(pointer_25);
                            text_4 = (char *)current_header_video_address_6;
                            value_78 = value_190;
                            malloc_thunk_3 = (uint32 *)value_184;
                        }
                        close_gif_animation(value_192);
                        value_185 = 0;
                        value_188 = 0;
                        value_181 = 0;
                        if ((uint64)value_78 >= 6 && *malloc_thunk_3 == 944130375) {
                            value_184 = (int64)malloc_thunk_3;
                            malloc_thunk_6 = malloc_thunk(83056);
                            malloc_thunk_7 = malloc_thunk_6;
                            AT(uint64, value_192, 96) = malloc_thunk_6;
                            if (!malloc_thunk_6) {
                                free_thunk((void *)value_184);
                                value_131 = 6;
                            LABEL_461:
                                publish_picture_slot(value_49, value_50, value_131);
                                text_15 = "footer";
                                if (!(uint32)value_49)
                                    text_15 = "header";
                                log_printf("hdrpic: %s \"%s\": GIF refused (error %d)", text_15, text_4, value_131, *(double *)&wide_1);
                                goto LABEL_464;
                            }
                            gif_open_2 = gif_open(malloc_thunk_6, value_184, value_78);
                            if (gif_open_2) {
                                gif_open_3 = gif_open_2;
                                goto LABEL_442;
                            }
                            gif_decode_next_frame_3 = ((int64 (*)())gif_decode_next_frame)(malloc_thunk_7, &value_185, *(double *)&wide_1);
                            malloc_thunk_7 = AT(uint64, value_192, 96);
                            if (gif_decode_next_frame_3 != 1) {
                                gif_open_3 = -1;
                                if (!malloc_thunk_7) {
                                    free_thunk((void *)value_184);
                                    value_131 = 4;
                                    goto LABEL_461;
                                }
                            LABEL_442:
                                clear_decoder_frame_fields((void **)malloc_thunk_7);
                                value_130 = value_192;
                                free_thunk(*(void **)(value_192 + 96));
                                pointer_26 = (void *)value_184;
                                AT(uint64, value_130, 96) = 0;
                                free_thunk(pointer_26);
                                value_131 = 2 * (gif_open_3 == -4) + 4;
                                if (gif_open_3 == -3)
                                    value_131 = 3;
                                goto LABEL_461;
                            }
                            AT(uint64, value_192, 72) = value_184;
                            value_121 = AT(uint32, malloc_thunk_7, 32);
                            value_188 = value_121;
                            value_122 = AT(uint32, malloc_thunk_7, 36);
                            value_181 = value_122;
                            value_190 = AT(uint32, malloc_thunk_7, 40);
                            clock_gettime(4, buffer_1);
                            value_120 = value_192;
                            value_133 = (uint32)value_185;
                            if (value_185 < 34)
                                value_133 = 33;
                            value_123 = value_190;
                            AT(uint64, value_192, 168) = buffer_1[1] / 0xF4240uLL + 1000LL * buffer_1[0] + value_133;
                        } else {
                            decode_picture_file_2 = ((int64 (*)())decode_picture_file)(malloc_thunk_3, value_78, &value_188, &value_181,
                                                                                       &value_187, *(double *)&wide_1);
                            malloc_thunk_4 = malloc_thunk_3;
                            value_120 = value_192;
                            decode_picture_file_3 = decode_picture_file_2;
                            AT(uint64, value_192, 80) = decode_picture_file_2;
                            free_thunk(malloc_thunk_4);
                            if (!decode_picture_file_3) {
                                value_128 = value_187;
                                close_gif_animation(value_120);
                                AT(uint32, value_120, 184) = 3;
                                AT(uint32, value_120, 188) = value_128;
                                AT(uint32, value_120, 192) = value_50;
                                value_129 = (uint32)(28 * value_49);
                                if (is_direct_memory_access_enabled)
                                    copy_game_memory_direct(value_129 + header_video_address + 4120, value_189, 0x1Cu, 1);
                                else
                                    write_game_memory((void *)pid, value_129 + header_video_address + 4120, value_189, 28);
                                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                                text_13 = "footer";
                                if (!(uint32)value_49)
                                    text_13 = "header";
                                log_printf("hdrpic: %s \"%s\": refused (error %d)", text_13, text_4, value_128);
                                goto LABEL_459;
                            }
                            LOW16(value_121) = value_188;
                            value_122 = value_181;
                            value_123 = 1;
                            AT(uint32, value_120, 88) = value_188;
                            AT(uint32, value_120, 92) = value_122;
                        }
                        current_header_video_address_2 = (char *)current_header_video_address_6;
                        *(uint32 *)value_120 = value_50;
                        text_10 = (char *)(value_120 + 8);
                        AT(uint32, value_120, 160) = 1;
                        AT(uint16, value_120, 204) = value_121;
                        AT(uint16, value_120, 206) = value_122;
                        AT(uint32, value_120, 208) = value_123;
                        value_124 = value_123;
                        snprintf(text_10, 0x3Cu, "%s", current_header_video_address_2);
                        text_11 = "footer";
                        text_12 = " GIF";
                        if (!(uint32)value_49)
                            text_11 = "header";
                        if (!AT(uint64, value_192, 96))
                            text_12 = &byte_a816a4;
                        log_printf("hdrpic: %s \"%s\": %dx%d%s, %d frame(s)", text_11, text_10, value_188, value_181, text_12, value_124);
                        text_1 = (char *)value_192;
                    } else {
                        value_187 = 4;
                        if (value_50 != 609500599) {
                            text_5 = "/data/leonida/data";
                            value_77 = 0;
                            value_78 = 0;
                            text_4 = "vi2gether_header.png";
                            value_190 = 0;
                            if (value_50 == 1212336161)
                                goto LABEL_280;
                            goto LABEL_241;
                        }
                        LOW8(value_183) = value_5;
                        pointer_31 = &value_167 + 5 * value_49;
                        value_193 = value_4;
                        value_134 = (((uint32)value_49 == 0) << 19) | 0x50000;
                        malloc_thunk_8 = (void *)malloc_thunk(value_134);
                        if (!malloc_thunk_8) {
                            value_138 = 6;
                        LABEL_497:
                            free_thunk(malloc_thunk_8);
                            pointer_29 = (uint32 *)value_192;
                            close_gif_animation(value_192);
                            pointer_29[46] = 3;
                            pointer_29[47] = value_138;
                            pointer_29[48] = 609500599;
                            value_141 = (uint32)(28 * value_49);
                            if (is_direct_memory_access_enabled)
                                copy_game_memory_direct(value_141 + header_video_address + 4120, (int64)(pointer_29 + 46), 0x1Cu, 1);
                            else
                                write_game_memory((void *)pid, value_141 + header_video_address + 4120, (int64)(pointer_29 + 46), 28);
                        LABEL_464:
                            LOW32(value_54) = 250;
                            goto LABEL_225;
                        }
                        pthread_mutex_lock(&avatar_picture_lock);
                        value_135 = data_3555304;
                        if (data_3555304 == -8) {
                            value_136 = 0;
                            value_137 = 0;
                        } else {
                            value_136 = data_3555304 + 8;
                            value_137 = 256 / (data_3555304 + 8);
                        }
                        value_139 = data_3555308;
                        value_39 = data_3555308 == 0;
                        AT(uint32, value_192, 220) = data_3555300;
                        if (value_135 == 0 && !value_39) {
                            if (4 * value_139 * value_139 > value_134)
                                goto LABEL_496;
                            memcpy(malloc_thunk_8, &account_avatar_pixels, 4 * value_139 * (int64)value_139);
                            LOW32(current_header_video_address_6) = value_139;
                        } else {
                            if (value_135 == 0 || value_137 == 0 ||
                                (LOW32(current_header_video_address_6) = value_137 * value_136,
                                 4 * value_137 * value_136 * value_137 * value_136 > value_134)) {
                            LABEL_496:
                                pthread_mutex_unlock(&avatar_picture_lock);
                                value_138 = 1;
                                goto LABEL_497;
                            }
                            if ((int)current_header_video_address_6 > 0) {
                                current_header_video_address_4 = (uint32)current_header_video_address_6;
                                text_16 = 0;
                                value_142 = 0;
                                do {
                                    value_189 = value_142;
                                    value_143 = 0;
                                    value_190 = (uint64)text_16;
                                    value_144 = (int)value_142 / value_137;
                                    value_145 = (int)value_142 / value_137 - 4;
                                    do {
                                        value_148 = (int)value_143 / value_137 - 4;
                                        LOW8(value_149) = -1;
                                        if (value_145 < value_135 && value_144 >= 4 && (int)value_143 / value_137 >= 4 &&
                                            value_148 < value_135)
                                            value_149 = -(*((uint8 *)&avatar_picture_lock + (uint32)(value_135 * value_145) +
                                                            (uint64)(uint32)value_148 + 20) == 0);
                                        value_146 = (int)text_16;
                                        ++value_143;
                                        text_16 += 4;
                                        value_147 = value_146 & 0xFFFFFFFC;
                                        *((uint8 *)malloc_thunk_8 + value_147 + 2) = value_149;
                                        *((uint8 *)malloc_thunk_8 + value_147 + 1) = value_149;
                                        *((uint8 *)malloc_thunk_8 + value_147) = value_149;
                                        *((uint8 *)malloc_thunk_8 + value_147 + 3) = -1;
                                    } while (current_header_video_address_4 != value_143);
                                    value_142 = value_189 + 1;
                                    text_16 = (char *)(4 * current_header_video_address_4 + value_190);
                                } while (value_189 + 1 != current_header_video_address_4);
                            }
                        }
                        pthread_mutex_unlock(&avatar_picture_lock);
                        value_140 = value_192;
                        close_gif_animation(value_192);
                        current_header_video_address_3 = current_header_video_address_6;
                        AT(uint64, value_140, 80) = malloc_thunk_8;
                        text_1 = (char *)value_140;
                        AT(uint32, value_140, 92) = current_header_video_address_3;
                        AT(uint32, value_140, 88) = current_header_video_address_3;
                        *(uint32 *)value_140 = 609500599;
                        AT(uint32, value_140, 160) = 1;
                        AT(uint16, value_140, 204) = current_header_video_address_3;
                        AT(uint16, value_140, 206) = current_header_video_address_3;
                        AT(uint32, value_140, 208) = 1;
                    }
                    value_4 = value_193;
                    pointer_7 = pointer_31;
                    LOW32(value_5) = (uint8)value_183;
                    goto LABEL_214;
                }
                value_187 = 4;
                value_190 = 0;
                goto LABEL_241;
            }
        LABEL_214:
            value_53 = *(uint32 *)text_1;
            LOW32(value_54) = 250;
            if (!*(uint32 *)text_1)
                goto LABEL_225;
            value_55 = *((uint64 *)text_1 + 12);
            if (value_55) {
                LOW8(value_55) = AT(uint32, value_55, 40) >= 2;
                LOW32(value_190) = value_55;
                if (value_53 == 609500599)
                    goto LABEL_217;
            } else {
                LOW32(value_190) = 0;
                if (value_53 == 609500599) {
                LABEL_217:
                    value_56 = *((uint32 *)text_1 + 22);
                    value_57 = *((uint32 *)text_1 + 23);
                    goto LABEL_252;
                }
            }
            value_59 = pointer_7[2];
            if ((uint16)value_59 >= 0x800u)
                LOW16(value_59) = 2048;
            value_60 = (uint16)value_59;
            value_61 = *((uint16 *)pointer_7 + 5);
            if (value_61 >= 0x800u)
                value_61 = 2048;
            value_62 = value_61;
            value_63 = (value_60 + 1) >> 1;
            value_64 = ((uint32)value_61 + 1) >> 1;
            if (!(uint8)value_190) {
                value_63 = value_60;
                value_64 = value_62;
            }
            value_65 = ((uint8)((uint32)value_49 == 0) << 19) | 0x50000LL;
            if (value_65 >= 4 * value_64 * value_63) {
                value_66 = value_63;
                value_67 = value_64;
            } else {
                do {
                    value_64 = (7 * value_64) >> 3;
                    value_67 = value_64;
                    value_63 = (7 * value_63) >> 3;
                    value_66 = value_63;
                } while (value_64 * (uint64)(4 * value_63) > value_65);
            }
            value_56 = (value_66 == 0) + value_66;
            value_57 = (value_67 == 0) + value_67;
        LABEL_252:
            if (value_56 != *((uint16 *)text_1 + 100) || value_57 != *((uint16 *)text_1 + 101) ||
                *((uint8 *)pointer_7 + 5) != text_1[109] || (value_72 = *((uint8 *)pointer_7 + 6), value_72 != text_1[110]) ||
                value_72 && pointer_7[3] != *((uint32 *)text_1 + 29)) {
                *((uint32 *)text_1 + 40) = 1;
            }
            pointer_31 = pointer_7;
            if (pointer_7[4] == *((uint32 *)text_1 + 49) || (LOW32(value_73) = 0, value_186 - *((uint64 *)text_1 + 22) >= 0x3E9))
                value_73 = value_186 >= header_next_frame_at;
            value_74 = value_5 & value_4;
            clock_gettime(4, &text_18);
            value_180 = text_18;
            value_184 = ((value_177 >> 3) * (uint128)0LL) >> 64;
            if (!(uint32)value_49) {
                value_5 = value_192;
                current_header_animation_a = 0;
                value_75 = value_74;
                LOW32(value_76) = value_73;
            LABEL_287:
                LOW32(value_54) = 250;
                goto LABEL_288;
            }
            value_5 = value_192;
            value_75 = value_74;
            if (!*(uint32 *)value_192) {
                current_header_animation_a = 0;
                LOW32(value_76) = value_73;
                goto LABEL_287;
            }
            pointer_10 = *(uint32 **)(value_192 + 96);
            LOW32(value_76) = value_73;
            if (!pointer_10) {
                current_header_animation_a = 0;
                goto LABEL_287;
            }
            LOW32(value_54) = 250;
            if ((int)pointer_10[10] < 2)
                goto LABEL_285;
            current_header_animation_a = 0;
            if (LOW32(ymmword_36C0F58.m256_f32[0]) != *(uint32 *)value_192)
                goto LABEL_288;
            if (*(uint64 *)ymmword_36C0FB8.m256_f32 && *(int *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 40LL) >= 2 &&
                *(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 32LL) == pointer_10[8]) {
                current_header_animation_a = 0;
                if (*(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 36LL) == pointer_10[9])
                    current_header_animation_a = &header_animation_a;
                if (((uint8)value_74 & (*(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 36LL) == pointer_10[9])) == 1) {
                    if (LOW32(ymmword_36C1018.m256_f32[5]) != AT(uint32, value_192, 216)) {
                        pointer_11 = pointer_31;
                        AT(uint32, value_192, 160) = 1;
                        LOW8(value_76) = 1;
                        if (pointer_11[4] != AT(uint32, value_5, 196))
                            value_76 = value_186 - AT(uint64, value_5, 176) >= 0x3E9;
                    }
                LABEL_290:
                    value_75 = 1;
                    goto LABEL_300;
                }
            } else {
            LABEL_285:
                current_header_animation_a = 0;
            }
        LABEL_288:
            LOW8(value_76) = value_76;
            if ((uint8)value_190 & (current_header_animation_a == 0) & value_76 & (uint8)value_75) {
                LOW8(value_76) = 1;
                if (value_186 >= AT(uint64, value_5, 168)) {
                    value_81 = 0;
                    while (1) {
                        value_82 = AT(uint64, value_5, 96);
                        LOW32(text_18) = 0;
                        value_83 = value_5;
                        gif_decode_next_frame_2 = ((int64 (*)())gif_decode_next_frame)(value_82, &text_18, *(double *)&wide_1);
                        if (gif_decode_next_frame_2 == -4)
                            break;
                        value_39 = gif_decode_next_frame_2 == 1;
                        value_84 = (uint32)text_18;
                        value_85 = value_186;
                        value_5 = value_83;
                        AT(uint32, value_83, 160) |= value_39;
                        AT(uint32, value_83, 212) += value_39;
                        value_86 = AT(uint64, value_83, 168);
                        if ((int)value_84 < 34)
                            value_84 = 33;
                        if (value_86 + 250 < value_85)
                            value_86 = value_85;
                        value_87 = value_84 + value_86;
                        AT(uint64, value_83, 168) = value_87;
                        if (value_85 >= value_87) {
                            value_45 = value_81++ < 3;
                            if (value_45)
                                continue;
                        }
                        value_75 = 1;
                        LOW32(value_54) = 250;
                        LOW8(value_76) = 1;
                        goto LABEL_300;
                    }
                    value_90 = *(uint32 *)value_83;
                    close_gif_animation(value_83);
                    AT(uint64, value_83, 184) = 0x600000003LL;
                    AT(uint32, value_83, 192) = value_90;
                    value_91 = (uint32)(28 * value_49);
                    if (is_direct_memory_access_enabled)
                        copy_game_memory_direct(value_91 + header_video_address + 4120, value_83 + 184, 0x1Cu, 1);
                    else
                        write_game_memory((void *)pid, value_91 + header_video_address + 4120, value_83 + 184, 28);
                    goto LABEL_371;
                }
                goto LABEL_290;
            }
        LABEL_300:
            value_88 = AT(uint32, value_5, 160);
            if (!value_88 || !value_76)
                goto LABEL_421;
            value_193 = value_75;
            value_189 = 0;
            value_89 = *(uint32 *)value_5;
            if ((uint32)value_49) {
                pointer_13 = *(uint32 **)(value_5 + 96);
                if (!value_89) {
                    pointer_17 = (void **)(pointer_13 + 270);
                    if (!pointer_13)
                        pointer_17 = (void **)(value_5 + 80);
                    pointer_14 = *pointer_17;
                    goto LABEL_340;
                }
                if (pointer_13 && (int)pointer_13[10] >= 2 && LOW32(ymmword_36C0F58.m256_f32[0]) == value_89 &&
                    *(uint64 *)ymmword_36C0FB8.m256_f32 && *(int *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 40LL) >= 2 &&
                    *(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 32LL) == pointer_13[8] &&
                    *(uint32 *)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 36LL) == pointer_13[9]) {
                    pointer_14 = *(void **)(*(uint64 *)ymmword_36C0FB8.m256_f32 + 1080LL);
                    AT(float, value_5, 216) = ymmword_36C1018.m256_f32[5];
                } else {
                    pointer_15 = (void **)(pointer_13 + 270);
                    if (!pointer_13)
                        pointer_15 = (void **)(value_5 + 80);
                    pointer_14 = *pointer_15;
                }
            } else {
                pointer_13 = *(uint32 **)(value_5 + 96);
                pointer_16 = (void **)(pointer_13 + 270);
                if (!pointer_13)
                    pointer_16 = (void **)(value_5 + 80);
                pointer_14 = *pointer_16;
                if (!value_89)
                    goto LABEL_340;
            }
            value_92 = 0;
            if (value_89 == pictures_data_b02a50[value_49])
                goto LABEL_331;
            value_92 = 1;
            if (value_89 == pictures_data_b02a50[value_49 + 2])
                goto LABEL_331;
            value_92 = 2;
            if (value_89 == pictures_data_b02a50[value_49 + 4])
                goto LABEL_331;
            value_92 = 3;
            if (value_89 == pictures_data_b02a50[value_49 + 6] || (value_92 = 4, value_89 == pictures_data_b02a50[value_49 + 8]) ||
                (value_92 = 5, value_89 == pictures_data_b02a50[value_49 + 10]) ||
                (value_92 = 6, value_89 == pictures_data_b02a50[value_49 + 12]) ||
                (value_92 = 7, value_89 == pictures_data_b02a50[value_49 + 14]) ||
                (value_92 = 8, value_89 == pictures_data_b02a50[value_49 + 16]) ||
                (value_92 = 9, value_89 == pictures_data_b02a50[value_49 + 18]) ||
                (value_92 = 10, value_89 == pictures_data_b02a50[value_49 + 20])) {
            LABEL_331:
                header_picture = load_header_picture((uint32)value_49, value_92, value_56, 0);
                value_5 = value_192;
                if (!header_picture) {
                    value_107 = *(uint32 *)value_192;
                    value_108 = value_192;
                    close_gif_animation(value_192);
                    text_9 = value_108 + 184;
                    AT(uint64, value_108, 184) = 0x400000003LL;
                    AT(uint32, value_108, 192) = value_107;
                    goto LABEL_373;
                }
            LABEL_332:
                value_93 = value_5;
                memcpy(*(void **)(value_5 + 128), header_picture, value_189);
                goto LABEL_344;
            }
            if (value_89 == 609500599) {
                header_picture = *(void **)(value_5 + 80);
                if (header_picture)
                    goto LABEL_332;
            }
        LABEL_340:
            pointer_18 = (uint32 *)(value_5 + 92);
            pointer_19 = pointer_13 + 8;
            value_93 = value_5;
            if (pointer_13)
                pointer_18 = pointer_13 + 9;
            else
                pointer_19 = (uint32 *)(value_5 + 88);
            if (!(uint32)resize_picture(pointer_14, *pointer_19, *pointer_18, AT(uint64, value_5, 128), value_56, 0)) {
                value_112 = *(uint32 *)value_93;
                close_gif_animation(value_93);
                text_9 = value_93 + 184;
                AT(uint64, value_93, 184) = 0x600000003LL;
                AT(uint32, value_93, 192) = value_112;
            LABEL_373:
                value_113 = (uint32)(28 * value_49);
                if (is_direct_memory_access_enabled)
                    copy_game_memory_direct(value_113 + header_video_address + 4120, text_9, 0x1Cu, 1);
                else
                    write_game_memory((void *)pid, value_113 + header_video_address + 4120, text_9, 28);
                goto LABEL_225;
            }
        LABEL_344:
            AT(uint8, value_93, 196) |= 1u;
            text_7 = value_93 + 184;
            text_19 = value_93 + 184;
            value_94 = (uint32)(28 * value_49);
            value_164 = value_94 + 4120;
            if (is_direct_memory_access_enabled)
                game_memory_direct_4 = copy_game_memory_direct(value_94 + 4120 + header_video_address, text_7, 0x1Cu, 1);
            else
                game_memory_direct_4 = write_game_memory((void *)pid, (int)value_94 + 4120 + (int)header_video_address, text_7, 28);
            value_6 = value_191;
            value_95 = value_189;
            if (game_memory_direct_4) {
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
            } else {
                value_96 = value_192;
                value_178 = (uint32)(28 * value_49);
                text_8 = (char *)0xD4000LL + header_video_address;
                current_header_video_address_6 = header_video_address;
                if (!(uint32)value_49)
                    text_8 = (char *)(header_video_address + 0x4000);
                text_17 = text_8;
                if (value_189) {
                    value_5 = 0;
                    value_97 = 0;
                    while (1) {
                        value_98 = value_95 - value_97;
                        value_99 = ((uint16)value_97 + (uint16)current_header_video_address_6) & 0xFFF;
                        if (4096 - value_99 < value_95 - value_97)
                            value_98 = 4096 - value_99;
                        if (AT(uint64, value_96, 144) == value_95) {
                            value_100 = AT(uint64, value_96, 128);
                            value_101 = AT(uint64, value_96, 136);
                            value_183 = value_5;
                            value_102 = memcmp((void *)(value_97 + value_100), (void *)(value_97 + value_101), value_98);
                            value_5 = value_183;
                            value_95 = value_189;
                            value_103 = value_97 + value_98;
                            value_104 = value_97;
                            LOW8(value_105) = value_102 == 0;
                            if (value_102)
                                value_104 = value_103;
                            value_97 = value_103;
                        } else {
                            value_97 += value_98;
                            value_105 = 0;
                            value_104 = value_97;
                        }
                        if (((uint8)value_105 | (value_97 == value_95)) == 1 && value_104 > value_5) {
                            value_106 = value_5;
                            LOW32(value_183) = value_105;
                            write_picture_memory_2 = write_picture_memory((int64)&text_17[value_5], value_5 + AT(uint64, value_192, 128),
                                                                          (int)value_104 - (int)value_5);
                            LOW8(value_105) = value_183;
                            value_95 = value_189;
                            value_5 = value_106;
                            if (write_picture_memory_2)
                                break;
                        }
                        value_96 = value_192;
                        if ((uint8)value_105)
                            value_5 = value_97;
                        if (value_97 >= value_95)
                            goto LABEL_368;
                    }
                    AT(uint64, value_192, 144) = 0;
                LABEL_371:
                    value_6 = value_191;
                    LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                    LOW32(value_54) = 250;
                    goto LABEL_226;
                }
            LABEL_368:
                value_109 = value_96;
                value_110 = value_95;
                memcpy(*(void **)(value_96 + 136), *(void **)(value_96 + 128), value_95);
                AT(uint64, value_109, 144) = value_110;
                AT(uint64, value_109, 184) = 2;
                AT(uint32, value_109, 192) = *(uint32 *)value_109;
                AT(uint16, value_109, 200) = value_56;
                AT(uint16, value_109, 202) = 0;
                value_111 = header_video_address + value_164;
                if (is_direct_memory_access_enabled)
                    game_memory_direct_5 = copy_game_memory_direct(value_111, text_19, 0x1Cu, 1);
                else
                    game_memory_direct_5 = write_game_memory((void *)pid, value_111, text_19, 28);
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                LOW32(value_54) = 250;
                value_114 = value_178;
                value_6 = value_191;
                value_115 = value_192;
                value_39 = game_memory_direct_5 == 0;
                pointer_20 = pointer_31;
                if (value_39) {
                    wide_1 = *(uint128 *)pointer_31;
                    ++AT(uint32, value_192, 196);
                    value_116 = pointer_20[4];
                    value_117 = value_115;
                    value_189 = value_115 + 196;
                    AT(uint32, value_115, 120) = value_116;
                    AT(uint128, value_115, 104) = wide_1;
                    AT(uint32, value_115, 160) = 0;
                    clock_gettime(4, &text_18);
                    value_39 = is_direct_memory_access_enabled == 0;
                    AT(uint64, value_117, 176) = 1000 * text_18 + value_177 / 0xF4240;
                    value_118 = value_39 ? write_game_memory((void *)pid, value_114 + (uint32)header_video_address + 4132, value_189, 4)
                                         : copy_game_memory_direct(value_114 + header_video_address + 4132, value_189, 4u, 1);
                    value_6 = value_191;
                    LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                    value_5 = value_192;
                    value_75 = value_193;
                    if (!value_118) {
                        value_125 = *(uint32 *)value_192;
                        if (!*(uint32 *)value_192 ||
                            value_125 != pictures_data_b02a50[value_49] && value_125 != pictures_data_b02a50[value_49 + 2] &&
                                value_125 != pictures_data_b02a50[value_49 + 4] && value_125 != pictures_data_b02a50[value_49 + 6] &&
                                value_125 != pictures_data_b02a50[value_49 + 8] && value_125 != pictures_data_b02a50[value_49 + 10] &&
                                value_125 != pictures_data_b02a50[value_49 + 12] && value_125 != pictures_data_b02a50[value_49 + 14] &&
                                value_125 != pictures_data_b02a50[value_49 + 16] && value_125 != pictures_data_b02a50[value_49 + 18] &&
                                value_125 != pictures_data_b02a50[value_49 + 20]) {
                            value_126 = (uint64)value_184 >> 4;
                            clock_gettime(4, &text_18);
                            value_127 = 1000 * text_18 + value_177 / 0xF4240;
                            clock_gettime(4, &text_18);
                            value_75 = value_193;
                            value_5 = value_192;
                            *(uint128 *)(&value_4 - 2) = 0x20C49BA5E353F7CFuLL;
                            header_next_frame_at =
                                value_127 + 3 * (value_177 / 0x3E8 - value_126 + 1000000 * (text_18 - value_180)) / 0x3E8;
                        }
                        value_88 = AT(uint32, value_5, 160);
                    LABEL_421:
                        if (value_88) {
                            current_header_next_frame_at = header_next_frame_at;
                            value_6 = value_191;
                            LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                        } else {
                            current_header_next_frame_at = value_163;
                            value_6 = value_191;
                            LOW8(current_close_memory_video) = (uint8)current_header_ring_position_7;
                            if (((uint8)value_75 & (uint8)value_190) == 1) {
                                current_header_next_frame_at = header_next_frame_at;
                                if (AT(uint64, value_5, 168) > (uint64)header_next_frame_at)
                                    current_header_next_frame_at = AT(uint64, value_5, 168);
                            }
                        }
                        value_54 = current_header_next_frame_at - value_186;
                        if (value_54 < 6)
                            value_54 = 5;
                        if (value_54 >= 250)
                            LOW32(value_54) = 250;
                    }
                }
            }
        LABEL_226:
            if ((int)value_54 < (int)value_6)
                value_6 = (uint32)value_54;
            if (header_next_frame_at != current_header_next_frame_at_2)
                pictures_int_36beeb4 = value_49 ^ 1;
            LOW8(value_47) = value_182;
        LABEL_190:
            value_48 = 1;
            value_39 = (current_close_memory_video & 1) == 0;
            LOW32(current_close_memory_video) = 0;
        } while (!value_39);
        if (value_179 <= 0xBB7) {
            if (vector_1.m128i_i32[3]) {
                if ((int)value_6 > 33) {
                    LOW32(value_6) = 33;
                    if (!(uint16)header_video_flags) {
                        current_header_picture_table = header_picture_table;
                        if (header_picture_table) {
                            value_150 = 0;
                            if ((header_picture_flags & 1) == 0) {
                                current_header_picture_table_2 = &header_picture_table;
                                value_151 = 0;
                                goto LABEL_549;
                            }
                            value_151 = 1;
                            if ((header_picture_flags & 2) == 0)
                                goto LABEL_524;
                            value_151 = 2;
                            if ((header_picture_flags & 4) == 0 || (value_151 = 3, (header_picture_flags & 8) == 0) ||
                                (value_151 = 4, (header_picture_flags & 0x10) == 0) ||
                                (value_151 = 5, (header_picture_flags & 0x20) == 0) ||
                                (value_151 = 6, (header_picture_flags & 0x40) == 0) ||
                                (value_151 = 7, (header_picture_flags & 0x80u) == 0) ||
                                (value_151 = 8, (header_picture_flags & 0x100) == 0) ||
                                (value_151 = 9, (header_picture_flags & 0x200) == 0)) {
                            LABEL_524:
                                current_header_picture_table_2 = &header_picture_table;
                                goto LABEL_549;
                            }
                            value_151 = 10;
                            current_header_picture_table_2 = &header_picture_table;
                            LOW32(value_6) = 33;
                            if ((header_picture_flags & 0x400) == 0)
                                goto LABEL_549;
                        }
                        current_header_picture_table = header_picture_table_b;
                        if (header_picture_table_b) {
                            if ((header_picture_flags_b & 1) == 0) {
                                value_151 = 0;
                                value_150 = 1;
                                current_header_picture_table_2 = &header_picture_table_b;
                                goto LABEL_549;
                            }
                            value_150 = 1;
                            if ((header_picture_flags_b & 2) == 0) {
                                current_header_picture_table_2 = &header_picture_table_b;
                                value_151 = 1;
                                goto LABEL_549;
                            }
                            value_151 = 2;
                            if ((header_picture_flags_b & 4) == 0 || (value_151 = 3, (header_picture_flags_b & 8) == 0) ||
                                (value_151 = 4, (header_picture_flags_b & 0x10) == 0) ||
                                (value_151 = 5, (header_picture_flags_b & 0x20) == 0) ||
                                (value_151 = 6, (header_picture_flags_b & 0x40) == 0) ||
                                (value_151 = 7, (header_picture_flags_b & 0x80u) == 0) ||
                                (value_151 = 8, (header_picture_flags_b & 0x100) == 0) ||
                                (value_151 = 9, (header_picture_flags_b & 0x200) == 0)) {
                                current_header_picture_table_2 = &header_picture_table_b;
                                goto LABEL_549;
                            }
                            value_151 = 10;
                            current_header_picture_table_2 = &header_picture_table_b;
                            LOW32(value_6) = 33;
                            if ((header_picture_flags_b & 0x400) == 0) {
                            LABEL_549:
                                load_header_picture(value_150, value_151, current_header_picture_table, current_header_picture_table_2[1]);
                                LOW32(value_6) = 1;
                            }
                        }
                    }
                }
            }
        }
    LABEL_24:
        value_2 = 1000 * value_6;
    LABEL_4:
        usleep(value_2);
    }
    return 0;
}

extern Vec256 ymmword_36C1018;
extern Vec256 ymmword_36C0FF8;
extern Vec256 ymmword_36C0FB8;
extern Vec256 ymmword_36C0F98;
extern Vec256 ymmword_36C0F78;
extern Vec256 ymmword_36C0F58;
extern Vec256 ymmword_36C10F8;
extern Vec256 ymmword_36C10D8;
extern Vec256 ymmword_36C1098;
extern Vec256 ymmword_36C1078;
extern Vec256 ymmword_36C1058;
extern Vec256 ymmword_36C1038;
extern Vec256 ymmword_36C1198;
extern Vec256 ymmword_36C11B8;
extern Vec256 ymmword_36C11D8;

// Frees all buffers and clears the state of the header pictures and video.
void reset_header_media_state(void) {
    close_gif_animation(&header_animation_a);
    free_thunk(header_video_frames_a);
    free_thunk(*(&header_video_frames_a + 1));
    *(uint128 *)ymmword_36C1018.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1018.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C0FF8.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C0FF8.m256_f32[4] = 0u;
    *(uint128 *)&header_video_frames_a = 0u;
    *((uint128 *)&header_video_frames_a + 1) = 0u;
    *(uint128 *)ymmword_36C0FB8.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C0FB8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C0F98.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C0F98.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C0F78.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C0F78.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C0F58.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C0F58.m256_f32[4] = 0u;
    close_gif_animation(&header_animation_b);
    free_thunk(header_video_frames_b);
    free_thunk(*(&header_video_frames_b + 1));
    *(uint128 *)ymmword_36C10F8.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C10F8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C10D8.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C10D8.m256_f32[4] = 0u;
    *(uint128 *)&header_video_frames_b = 0u;
    *((uint128 *)&header_video_frames_b + 1) = 0u;
    *(uint128 *)ymmword_36C1098.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1098.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C1078.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1078.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C1058.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1058.m256_f32[4] = 0u;
    *(uint128 *)ymmword_36C1038.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1038.m256_f32[4] = 0u;
    close_memory_video(header_video_clock_a);
    free_thunk(header_video_buffer);
    header_video_clock_a = 0;
    header_video_buffer = 0;
    LOW8(header_video_flags) = 0;
    close_memory_video(header_video_clock_b);
    free_thunk(header_video_ring_header);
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
}

extern Vec256 ymmword_36BEEF0;

// Lists the pictures in the images folder and writes the list to the menu.
int64 publish_header_picture_list() {
    int value_1, value_5, value_6, value_8, value_9, value_10, value_13, value_14;
    uint64 value_2;
    int64 value_3, result, value_7, value_11, value_12;
    uint8 value_4;
    float amount_1, amount_2;
    DIR *pointer_1;
    DIR *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 *pointer_3;
    char *text;
    uint32 *pointer_4;
    DIR *dirp;

    pointer_1 = (DIR *)opendir("/data/leonida/images");
    if (pointer_1) {
        pointer_2 = pointer_1;
        text_1 = (char *)readdir(pointer_1);
        if (text_1) {
            text_2 = text_1;
            value_1 = 0;
            value_14 = 0;
            value_13 = 0;
            dirp = pointer_2;
            do {
                if (value_1 == 4096)
                    break;
                value_2 = strlen(text_2 + 8);
                if (text_2[8] != 46 && value_2 < 0x3C) {
                    text_3 = strrchr(text_2 + 8, 46);
                    if (text_3 &&
                        ((text_4 = text_3, !strcasecmp(text_3, ".png")) || !strcasecmp(text_4, ".jpg") || !strcasecmp(text_4, ".jpeg") ||
                         !strcasecmp(text_4, ".gif")) &&
                        (text_2[6] & 0xF7) == 0) {
                        pointer_2 = dirp;
                        if (value_13 == 128) {
                            value_13 = 128;
                            value_14 = 1;
                        } else {
                            value_3 = (int64)value_13 << 6;
                            *(uint128 *)((char *)&data_36beea0 + value_3 + 208) = 0u;
                            *(uint128 *)((char *)&data_36beea0 + value_3 + 224) = 0u;
                            *(uint128 *)((char *)&data_36beea0 + value_3 + 176) = 0u;
                            *(uint128 *)((char *)&data_36beea0 + value_3 + 192) = 0u;
                            pointer_4 = (uint32 *)((char *)&data_36beea0 + value_3 + 176);
                            memcpy(pointer_4, text_2 + 8, value_2);
                            value_4 = text_2[8];
                            if (value_4) {
                                pointer_3 = (uint8 *)(text_2 + 9);
                                value_5 = -2128831035;
                                do {
                                    value_5 = 16777619 * (value_5 ^ value_4);
                                    value_4 = *pointer_3++;
                                } while (value_4);
                            } else {
                                value_5 = -2128831035;
                            }
                            ++value_13;
                            pointer_4[15] = value_5;
                        }
                    } else {
                        pointer_2 = dirp;
                    }
                }
                ++value_1;
                text_2 = (char *)readdir(pointer_2);
            } while (text_2);
        } else {
            value_13 = 0;
            value_14 = 0;
        }
        closedir(pointer_2);
        amount_1 = *(float *)&value_14;
        value_6 = value_13;
    } else {
        amount_1 = 0.0;
        value_6 = 0;
    }
    qsort(&pictures_data_36bef50, value_6, 0x40u, j_strcasecmp);
    header_picture_count = value_6;
    LOW8(ymmword_36BEEF0.m256_f32[3]) |= 1u;
    amount_2 = amount_1;
    if (is_direct_memory_access_enabled) {
        result = copy_game_memory_direct(header_video_address + 4108, (int64)&ymmword_36BEEF0.m256_f32[3], 4u, 1);
        if ((uint32)result)
            return result;
    } else {
        result = write_game_memory((void *)pid, (int)header_video_address + 4108, (int64)&ymmword_36BEEF0.m256_f32[3], 4);
        if ((uint32)result)
            return result;
    }
    if (value_6 > 0) {
        value_7 = 0x2000;
        value_8 = 0;
        value_9 = value_6;
        do {
            value_10 = 64;
            if (value_9 < 64)
                value_10 = value_9;
            value_11 = header_video_address + ((uint32)value_7 & 0xFFFFF000);
            value_12 = (uint32)(value_10 << 6);
            if (is_direct_memory_access_enabled) {
                result = copy_game_memory_direct(value_11, (int64)&data_36beea0 + value_7 - 8016, value_12, 1);
                if ((uint32)result)
                    return result;
            } else {
                result = write_game_memory((void *)pid, value_11, (int64)&data_36beea0 + value_7 - 8016, value_12);
                if ((uint32)result)
                    return result;
            }
            value_7 += 4096;
            value_9 -= 64;
            value_8 += 64;
        } while (value_6 > value_8);
    }
    LOW32(ymmword_36BEEF0.m256_f32[4]) = value_6;
    ymmword_36BEEF0.m256_f32[5] = amount_2;
    if (is_direct_memory_access_enabled)
        copy_game_memory_direct(header_video_address + 4112, (int64)&ymmword_36BEEF0.m256_f32[4], 8u, 1);
    else
        write_game_memory((void *)pid, header_video_address + 4112, (int64)&ymmword_36BEEF0.m256_f32[4], 8);
    ++LOW32(ymmword_36BEEF0.m256_f32[3]);
    if (is_direct_memory_access_enabled)
        copy_game_memory_direct(header_video_address + 4108, (int64)&ymmword_36BEEF0.m256_f32[3], 4u, 1);
    else
        write_game_memory((void *)pid, header_video_address + 4108, (int64)&ymmword_36BEEF0.m256_f32[3], 4);
    text = " (more not listed)";
    if (amount_2 == 0.0)
        text = &byte_a816a4;
    LOW32(result) = log_printf("hdrpic: %s: %d pictures%s", "/data/leonida/images", (uint32)value_6, text);
    return result;
}

// Writes picture data into the game in page pieces, falling back between two write ways.
int64 write_picture_memory(int64 arg_1, int64 text, uint32 arg_2) {
    uint32 value_1, value_3;
    int value_2, write_game_memory_direct_2, is_direct_memory_access_enabled_2, write_kernel_memory_2, value_5;
    int64 kernel_process, value_4, value_6;
    char *text_2;
    char *text_3;
    uint32 s1[1024];
    uint64 s[133];
    uint64 n[6];

    value_1 = 0;
    memset(s, 0, sizeof(s));
    if (!arg_2)
        return value_1;
    value_6 = data_aba050 - 12LL;
    while (1) {
        value_3 = 4096 - (arg_1 & 0xFFF);
        is_direct_memory_access_enabled_2 = is_direct_memory_access_enabled;
        if (value_3 >= arg_2)
            value_3 = arg_2;
        if (!is_direct_memory_access_enabled || picture_write_budget <= 0)
            goto LABEL_16;
        pthread_mutex_lock(&mutex);
        write_game_memory_direct_2 = write_game_memory_direct((void *)arg_1, text, arg_2, s);
        pthread_mutex_unlock(&mutex);
        if (write_game_memory_direct_2 == -2)
            break;
        if (write_game_memory_direct_2 >= 0)
            goto LABEL_8;
        picture_write_budget = -1;
        log_printf("kio: short way failed, the long one from now on");
        is_direct_memory_access_enabled_2 = is_direct_memory_access_enabled;
    LABEL_16:
        if (is_direct_memory_access_enabled_2) {
            if ((uint32)copy_game_memory_direct(arg_1, text, value_3, 1))
                return (uint32)-1;
        } else if ((uint32)write_game_memory((void *)pid, arg_1, text, value_3)) {
            return (uint32)-1;
        }
        if (!is_direct_memory_access_enabled || picture_write_budget || value_3 < 0x40 ||
            !memcmp((void *)text, (void *)(text + 8), value_3 - 8))
            goto LABEL_7;
        pthread_mutex_lock(&mutex);
        if ((uint32)map_game_write_range((void *)arg_1, value_3, (int)s))
            goto LABEL_3;
        if (s[3]) {
            kernel_process = arg_1 + s[3] - s[1];
            if (!kernel_process)
                goto LABEL_3;
        } else {
            value_4 = s[((uint64)(arg_1 - s[1]) >> 12) + 5];
            if ((value_4 & 1) == 0 || (value_4 & 0x400000000000000LL) != 0 && (is_game_code_locked & 1) != 0)
                goto LABEL_3;
            kernel_process = s[4] + (value_4 & 0xFFFFFFFFFF000LL | arg_1 & 0xFFF);
            if (!kernel_process)
                goto LABEL_3;
        }
        if (!(uint32)read_kernel_memory(value_6 + s[0], s1, 16) && s1[3] == pid &&
            (is_direct_write_usable || s1[2] == 1 && (s1[0] & 0x2000) == 0)) {
            n[0] = value_3;
            if (!(uint32)read_kernel_memory(kernel_process, s1, value_3) && !memcmp(s1, (void *)text, n[0])) {
                write_kernel_memory_2 = write_kernel_memory(text, kernel_process, n[0]);
                pthread_mutex_unlock(&mutex);
                text_2 = "long";
                if (!write_kernel_memory_2)
                    text_2 = "short";
                value_2 = 2 * (write_kernel_memory_2 == 0) - 1;
                goto LABEL_4;
            }
        }
    LABEL_3:
        pthread_mutex_unlock(&mutex);
        value_2 = -1;
        text_2 = "long";
    LABEL_4:
        picture_write_budget = value_2;
        text_3 = "large";
        if (!s[3])
            text_3 = "4 KB";
        log_printf("kio: long writes the %s way (%s pages)", text_2, text_3);
        s[2] = 0;
    LABEL_7:
        write_game_memory_direct_2 = value_3;
    LABEL_8:
        arg_1 += (uint32)write_game_memory_direct_2;
        text += (uint32)write_game_memory_direct_2;
        arg_2 -= write_game_memory_direct_2;
        if (!arg_2)
            return 0;
    }
    value_5 = pictures_int_36c122c;
    value_1 = -1;
    ++pictures_int_36c122c;
    if (!value_5)
        log_printf("kio: the game is closing, nothing more is written");
    return value_1;
}

// Resets one picture slot and writes its new state to the menu.
int64 publish_picture_slot(uint32 arg_1, int arg_2, int arg_3) {
    int64 value_1, value_2;

    value_1 = 224LL * arg_1;
    close_gif_animation((int64)&data_36beea0 + value_1 + 8376);
    *(uint32 *)((char *)&data_36beea0 + value_1 + 8560) = 3;
    *(uint32 *)((char *)&data_36beea0 + value_1 + 8564) = arg_3;
    *(uint32 *)((char *)&data_36beea0 + value_1 + 8568) = arg_2;
    value_2 = 28 * arg_1;
    if (is_direct_memory_access_enabled)
        return copy_game_memory_direct(value_2 + header_video_address + 4120, (int64)&data_36beea0 + value_1 + 8560, 0x1Cu, 1);
    else
        return write_game_memory((void *)pid, (int)value_2 + (int)header_video_address + 4120, (int64)&data_36beea0 + value_1 + 8560, 28);
}

// Loads, decodes and resizes a header picture for a given size.
void *load_header_picture(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    int value_1;
    int value_2, value_3;
    int64 download_https_file_2, value_4, value_5, malloc_thunk_2, value_6;
    uint32 value_7;
    int *pointer_1;
    void *pointer_2;
    uint64 *pointer_3;
    void *decode_picture_file_2;
    char buffer_1[4];
    void *ptr_;
    uint32 buffer_2[11];

    value_1 = arg_2;
    value_6 = arg_1;
    pointer_1 = &((int *)&header_picture_table)[26 * (uint32)arg_1];
    if (*(uint64 *)pointer_1 == JOIN64(arg_4, arg_3)) {
        value_2 = pointer_1[2];
    } else {
        free_thunk(*((uint64 *)pointer_1 + 2));
        free_thunk(*((uint64 *)pointer_1 + 3));
        free_thunk(*((uint64 *)pointer_1 + 4));
        free_thunk(*((uint64 *)pointer_1 + 5));
        free_thunk(*((uint64 *)pointer_1 + 6));
        free_thunk(*((uint64 *)pointer_1 + 7));
        free_thunk(*((uint64 *)pointer_1 + 8));
        free_thunk(*((uint64 *)pointer_1 + 9));
        free_thunk(*((uint64 *)pointer_1 + 10));
        free_thunk(*((uint64 *)pointer_1 + 11));
        free_thunk(*((uint64 *)pointer_1 + 12));
        value_1 = arg_2;
        value_2 = 0;
        AT(uint128, pointer_1, 18) = 0u;
        AT(uint128, pointer_1, 22) = 0u;
        AT(uint128, pointer_1, 10) = 0u;
        AT(uint128, pointer_1, 14) = 0u;
        AT(uint128, pointer_1, 2) = 0u;
        AT(uint128, pointer_1, 6) = 0u;
        *pointer_1 = arg_3;
        pointer_1[1] = arg_4;
    }
    value_7 = 0;
    buffer_2[0] = 0;
    if (!_bittest(&value_2, value_1)) {
        pointer_1[2] = (1 << value_1) | value_2;
        if ((uint32)value_1 <= 0xA) {
            value_3 = pictures_data_b02a50[(uint32)(value_6 + 2 * value_1)];
            if (value_3 > 380409812) {
                if (value_3 <= 1113963714) {
                    if (value_3 <= 491988097) {
                        if (value_3 == 380409813) {
                            pointer_3 = &pictures_data_a345f0;
                        } else {
                            if (value_3 != 418753338)
                                goto LABEL_66;
                            pointer_3 = &pictures_data_a34550;
                        }
                    } else {
                        switch (value_3) {
                        case 491988098:
                            pointer_3 = &pictures_data_a34770;
                            break;
                        case 532917008:
                            pointer_3 = &pictures_data_a34690;
                            break;
                        case 786029424:
                            pointer_3 = &pictures_data_a347b0;
                            break;
                        default:
                            goto LABEL_66;
                        }
                    }
                } else if (value_3 > 1845342795) {
                    switch (value_3) {
                    case 1845342796:
                        pointer_3 = &pictures_data_a34710;
                        break;
                    case 1899520217:
                        pointer_3 = &pictures_data_a346b0;
                        break;
                    case 1990948456:
                        pointer_3 = &pictures_data_a34530;
                        break;
                    default:
                        goto LABEL_66;
                    }
                } else {
                    switch (value_3) {
                    case 1113963715:
                        pointer_3 = &pictures_data_a34610;
                        break;
                    case 1670632338:
                        pointer_3 = &pictures_data_a34630;
                        break;
                    case 1765186826:
                        pointer_3 = &pictures_data_a34570;
                        break;
                    default:
                        goto LABEL_66;
                    }
                }
            } else if (value_3 <= -1528861735) {
                if (value_3 <= -1843430665) {
                    if (value_3 == -2096656090) {
                        pointer_3 = &pictures_data_a346f0;
                    } else {
                        if (value_3 != -2042674638)
                            goto LABEL_66;
                        pointer_3 = &pictures_data_a34750;
                    }
                } else {
                    switch (value_3) {
                    case -1843430664:
                        pointer_3 = &pictures_data_a34650;
                        break;
                    case -1705841001:
                        pointer_3 = &pictures_data_a346d0;
                        break;
                    case -1699084982:
                        pointer_3 = &pictures_data_a345b0;
                        break;
                    default:
                        goto LABEL_66;
                    }
                }
            } else if (value_3 > -942151073) {
                switch (value_3) {
                case -942151072:
                    pointer_3 = &pictures_data_a34590;
                    break;
                case -85058912:
                    pointer_3 = &pictures_data_a345d0;
                    break;
                case -28419342:
                    pointer_3 = &pictures_data_a347d0;
                    break;
                default:
                    goto LABEL_66;
                }
            } else {
                switch (value_3) {
                case -1528861734:
                    pointer_3 = &pictures_data_a34670;
                    break;
                case -1235188816:
                    pointer_3 = &pictures_data_a34730;
                    break;
                case -1044163192:
                    pointer_3 = &pictures_data_a34790;
                    break;
                default:
                    goto LABEL_66;
                }
            }
            download_https_file_2 = pointer_3[2];
            value_4 = pointer_3[3] - download_https_file_2;
            if (value_4) {
                value_5 = pointer_3[1];
                if (value_5) {
                    value_6 = value_5;
                    decode_picture_file_2 = (void *)decode_picture_file(download_https_file_2, value_4, &value_7, buffer_2, buffer_1);
                    if (!decode_picture_file_2) {
                        pointer_2 = 0;
                        goto LABEL_70;
                    }
                    ptr_ = decode_picture_file_2;
                    malloc_thunk_2 = malloc_thunk(4 * arg_3 * (int64)arg_4);
                    if (malloc_thunk_2) {
                        pointer_2 = (void *)malloc_thunk_2;
                        if ((uint32)resize_picture(ptr_, value_7, buffer_2[0], malloc_thunk_2, arg_3, arg_4)) {
                        LABEL_65:
                            decode_picture_file_2 = ptr_;
                        LABEL_70:
                            free_thunk(decode_picture_file_2);
                            goto LABEL_67;
                        }
                        free_thunk(pointer_2);
                    }
                    pointer_2 = 0;
                    goto LABEL_65;
                }
            }
        }
    LABEL_66:
        pointer_2 = 0;
    LABEL_67:
        log_printf("hdrpic: \"%s\": %dx%d -> %dx%d%s");
        *(uint64 *)&pointer_1[2 * value_1 + 4] = pointer_2;
        return pointer_2;
    }
    return *(void **)&pointer_1[2 * value_1 + 4];
}

// ============================================================================
//  Animated Pictures
// ============================================================================

// Frees the buffers of one animated picture decoder.
void close_gif_animation(int64 arg_1) {
    void **pointer_1;

    pointer_1 = *(void ***)(arg_1 + 96);
    if (pointer_1) {
        free_thunk(pointer_1[135]);
        free_thunk(pointer_1[136]);
        free_thunk(pointer_1[137]);
        AT(uint128, pointer_1, 135) = 0u;
        AT(uint128, pointer_1, 137) = 0u;
        free_thunk(*(void **)(arg_1 + 96));
    }
    free_thunk(*(void **)(arg_1 + 72));
    free_thunk(*(void **)(arg_1 + 80));
    AT(uint64, arg_1, 96) = 0;
    *(uint32 *)arg_1 = 0;
    AT(uint128, arg_1, 72) = 0u;
}

// Probably: zeroes four pointer sized fields inside a decoder object.
void clear_decoder_frame_fields(void **pointer_1) {
    free_thunk(pointer_1[135]);
    free_thunk(pointer_1[136]);
    free_thunk(pointer_1[137]);
    AT(uint128, pointer_1, 135) = 0u;
    AT(uint128, pointer_1, 137) = 0u;
}

// Decodes the next frame of an animated picture and returns its delay.
int64 gif_decode_next_frame(int64 *pointer_1, int *pointer_2) {
    Vec256 vector_1, vector_17, vector_18, vector_28, vector_29, vector_39, vector_40, vector_50, vector_51, vector_61, vector_62,
        vector_72, vector_73, vector_83;
    Vec256 vector_84, vector_95, i, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107,
        vector_108, vector_109, vector_110;
    Vec256 vector_111, vector_112, vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120,
        vector_121, vector_122, vector_123, vector_124;
    Vec256 vector_125, vector_126, vector_127, vector_128, vector_129, vector_130, vector_131;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_97, vector_98, vector_99;
    uint64 value_1, value_2, value_4, value_7, value_13, value_19, value_20, value_22, value_23, value_25, value_36, value_37, value_38,
        value_39;
    uint64 value_41, value_42, value_43, value_44, value_50, value_51, value_55, value_62, value_68, value_107, value_108, value_109;
    int64 value_3, value_5, value_9, value_11, value_14, value_15, value_16, value_21, value_24, result, value_28, value_30, value_31,
        value_32;
    int64 value_33, value_34, value_35, value_40, realloc_thunk_2, value_45, value_47, value_58, value_59, value_70, value_73, value_76,
        value_78, value_79;
    int64 value_80, value_81, value_82, value_83, value_84, value_85, value_86, value_88, value_89, value_91, value_92, j, value_93, na;
    int64 value_117, value_118, value_119;
    int value_6, value_10, value_17, value_18, value_27, value_29, value_46, value_48, value_49, value_52, value_53, value_54, value_56,
        value_60;
    int value_61, value_63, value_66, value_71, value_72, value_74, value_75, value_90, value_94, value_95, value_96, value_97, value_98,
        value_99;
    int value_101, value_102, value_110, value_111, value_112, value_114, value_115, value_116;
    char value_8, value_77, value_106, value_120;
    uint32 value_12, value_26, value_57, value_64, value_65, value_67, value_100, value_103, value_104, value_105, n, value_113;
    Vec256 vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_19, vector_20,
        vector_21, vector_22;
    Vec256 vector_23, vector_24, vector_25, vector_26, vector_27, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35,
        vector_36, vector_37, vector_38;
    Vec256 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec256 vector_57, vector_58, vector_59, vector_60, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69,
        vector_70, vector_71, vector_74;
    Vec256 vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_82, vector_85, vector_86, vector_87,
        vector_88, vector_89, vector_90;
    Vec256 vector_91, vector_92, vector_93, vector_94, vector_96;
    int128 wide_1, wide_2;
    bool value_69, value_87;
    char *text_1;
    uint16 *pointer_3;
    uint8 *pointer_4;
    void *pointer_5;
    void *pointer_6;
    void *malloc_thunk_2;
    char *text_2;
    uint32 buffer_1[274];

    vector_1.m256_f32[0] = -1.7014118e38;
    vector_1.m256_f32[1] = -1.7014118e38;
    vector_1.m256_f32[2] = -1.7014118e38;
    vector_1.m256_f32[3] = -1.7014118e38;
    vector_1.m256_f32[4] = -1.7014118e38;
    vector_1.m256_f32[5] = -1.7014118e38;
    vector_1.m256_f32[6] = -1.7014118e38;
    vector_1.m256_f32[7] = -1.7014118e38;
    vector_2 = (Vec128)0x502808080808080uLL;
    vector_3 = (Vec128)0x80800F0C09060300LL;
    value_106 = 1;
    for (i = vector_1;; vector_1 = i) {
        value_1 = pointer_1[1];
        value_2 = pointer_1[3];
        value_101 = -1;
        value_105 = 0;
        value_102 = 0;
    LABEL_3:
        if (value_2 < value_1 && *((uint32 *)pointer_1 + 12) < *((uint32 *)pointer_1 + 11))
            break;
    LABEL_39:
        result = 0;
        if ((value_106 & 1) == 0 || !*((uint32 *)pointer_1 + 12))
            return result;
        value_106 = 0;
        pointer_1[3] = pointer_1[2];
        *((uint32 *)pointer_1 + 12) = 0;
        *((uint32 *)pointer_1 + 278) = 0;
        memset((void *)pointer_1[135], 0, 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9));
        vector_3 = (Vec128)0x80800F0C09060300LL;
        vector_2 = (Vec128)0x502808080808080uLL;
    }
    value_3 = *pointer_1;
    value_4 = value_2;
    value_5 = *pointer_1 + 12;
    while (1) {
        value_6 = AT(uint8, value_3, value_4);
        if (value_6 != 44) {
            if (value_6 != 33)
                goto LABEL_39;
            if (value_4 + 2 <= value_1) {
                value_23 = value_4 + 2;
                while (value_23 < value_1) {
                    value_24 = AT(uint8, value_3, value_23);
                    value_25 = value_23;
                    value_23 += value_24 + 1;
                    if (!value_24) {
                        value_2 = value_25 + 1;
                        pointer_1[3] = value_2;
                        if (value_4 + 7 < value_1 && *(uint8 *)(value_3 + value_4 + 1) == 0xF9 && *(uint8 *)(value_3 + value_4 + 2) >= 4u) {
                            value_26 = *(uint8 *)(value_3 + value_4 + 3);
                            value_101 = -1;
                            value_102 = (value_26 >> 2) & 7;
                            value_105 = 10 * *(uint16 *)(value_3 + value_4 + 4);
                            if ((value_26 & 1) != 0)
                                value_101 = *(uint8 *)(value_3 + value_4 + 6);
                        }
                        goto LABEL_3;
                    }
                }
            }
        LABEL_29:
            pointer_1[3] = value_1;
            value_2 = value_1;
            goto LABEL_3;
        }
        value_7 = value_4 + 10;
        if (value_4 + 10 > value_1)
            goto LABEL_29;
        vector_4 = (Vec128) * (uint64 *)(value_3 + value_4 + 1);
        value_8 = *(uint8 *)(value_3 + value_4 + 9);
        value_9 = *(uint16 *)(value_3 + value_4 + 3);
        value_10 = *(uint16 *)(value_3 + value_4 + 1);
        value_120 = value_8;
        if (value_8 < 0) {
            value_12 = value_8 & 7;
            value_13 = value_7 + (6LL << value_12);
            if (value_13 > value_1) {
                pointer_1[3] = value_1;
                goto LABEL_39;
            }
            value_14 = *(uint16 *)(value_3 + value_4 + 3);
            value_11 = (uint32)(2 << value_12);
            if (value_12 >= 3) {
                pointer_3 = (uint16 *)(value_3 + value_7);
                value_16 = 0;
                value_15 = value_11 + (value_11 | 0xFFFFFFFFFFFFFFF8LL);
                do {
                    vector_5 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(AT(Vec128, pointer_3, 1), vector_3)) |
                                        *(uint128 *)&PUT_DOWN(v_pshufb((Vec128)AT(uint64, pointer_3, 9), vector_2)));
                    vector_6 =
                        v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)*pointer_3,
                                                                                       (Vec128) * (uint16 *)((char *)pointer_3 + 3), 1),
                                                                              (Vec128)pointer_3[3], 2),
                                                                     (Vec128) * (uint16 *)((char *)pointer_3 + 9), 3),
                                                            (Vec128)pointer_3[6], 4),
                                                   (Vec128) * (uint16 *)((char *)pointer_3 + 15), 5),
                                          (Vec128)pointer_3[9], 6),
                                 (Vec128) * (uint16 *)((char *)pointer_3 + 21), 7);
                    pointer_3 += 12;
                    vector_7 = v256_pblendw(v256_pmovzxwd(vector_6), v256_pslld(v256_pmovzxbd(vector_5), 16), 170);
                    *(uint64 *)&wide_1 = vector_7.m256i_i64[0] | *(uint64 *)vector_1.m256_f32;
                    *((uint64 *)&wide_1 + 1) = vector_7.m256i_i64[1] | *(uint64 *)&vector_1.m256_f32[2];
                    *(uint64 *)&wide_2 = vector_7.m256i_i64[2] | *(uint64 *)&vector_1.m256_f32[4];
                    *((uint64 *)&wide_2 + 1) = vector_7.m256i_i64[3] | *(uint64 *)&vector_1.m256_f32[6];
                    *(uint128 *)&buffer_1[value_16] = wide_1;
                    *(uint128 *)&buffer_1[value_16 + 4] = wide_2;
                    value_16 += 8;
                } while (value_15 != value_16);
            } else {
                value_15 = 0;
            }
            pointer_4 = (uint8 *)(value_5 + 3 * value_15 + value_4);
            do {
                value_17 = *pointer_4;
                value_18 = *((uint16 *)pointer_4 - 1);
                pointer_4 += 3;
                buffer_1[value_15++] = value_18 | (value_17 << 16) | 0xFF000000;
            } while (value_11 != value_15);
            value_7 = value_13;
            text_1 = (char *)buffer_1;
            value_9 = value_14;
        } else {
            LOW32(value_11) = *((uint32 *)pointer_1 + 269);
            text_1 = (char *)pointer_1 + 52;
        }
        value_19 = value_7 + 1;
        value_4 = value_1;
        if (value_7 + 1 < value_1) {
            value_20 = value_7 + 1;
            while (value_20 < value_1) {
                value_21 = AT(uint8, value_3, value_20);
                value_22 = value_20;
                value_20 += value_21 + 1;
                if (!value_21) {
                    value_4 = value_22 + 1;
                    goto LABEL_24;
                }
            }
            value_4 = value_1;
        }
    LABEL_24:
        pointer_1[3] = value_4;
        if (value_7 < value_1)
            break;
        if (value_4 >= value_1)
            goto LABEL_39;
    }
    value_27 = *((uint32 *)pointer_1 + 278);
    value_118 = value_9;
    value_96 = value_10;
    if (value_27 == 3) {
        pointer_5 = (void *)pointer_1[136];
        if (pointer_5) {
            vector_97 = vector_4;
            memcpy((void *)pointer_1[135], pointer_5, 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9));
            vector_4 = vector_97;
            vector_1 = i;
            value_10 = value_96;
        }
    } else if (value_27 == 2) {
        value_28 = *((int *)pointer_1 + 282);
        if (value_28 > 0) {
            value_29 = *((uint32 *)pointer_1 + 281);
            value_30 = *((int *)pointer_1 + 280);
            value_31 = *((int *)pointer_1 + 279);
            value_32 = value_30 + value_28;
            value_33 = 4 * value_30;
            do {
                if (value_30 >= *((int *)pointer_1 + 9))
                    break;
                if (value_29 > 0) {
                    value_34 = value_31;
                    do {
                        value_35 = *((int *)pointer_1 + 8);
                        if (value_34 >= value_35)
                            break;
                        *(uint32 *)(pointer_1[135] + value_33 * value_35 + 4 * value_34++) = 0;
                    } while (value_34 < value_31 + value_29);
                }
                ++value_30;
                value_33 += 4;
            } while (value_30 < value_32);
        }
    }
    if (value_102 == 3) {
        pointer_6 = (void *)pointer_1[136];
        vector_98 = vector_4;
        value_36 = 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9);
        if (!pointer_6) {
            na = 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9);
            malloc_thunk_2 = malloc_thunk(value_36);
            value_36 = na;
            pointer_6 = malloc_thunk_2;
            pointer_1[136] = (int64)malloc_thunk_2;
            if (!malloc_thunk_2)
                return 4294967292LL;
        }
        memcpy(pointer_6, (void *)pointer_1[135], value_36);
        vector_1 = i;
        vector_4 = vector_98;
        value_10 = value_96;
    }
    vector_99 = v_pmovzxwd(vector_4);
    n = vector_4.m128i_u16[2];
    value_104 = vector_4.m128i_u16[3];
    if (vector_4.m128i_u16[2] == 0 || vector_4.m128i_i16[3] == 0)
        goto LABEL_138;
    value_110 = *(uint8 *)(*pointer_1 + value_7);
    if ((uint8)(value_110 - 9) < 0xF9u)
        goto LABEL_138;
    value_112 = 0;
    vector_8.m256i_i64[0] = (int)value_11;
    vector_8.m256i_i64[1] = (int)value_11;
    vector_8.m256i_i64[2] = (int)value_11;
    vector_8.m256i_i64[3] = (int)value_11;
    vector_9 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb800), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed720));
    vector_10 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]), 216)), 31);
    vector_11 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aead80));
    vector_12 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_11.m256i_i8, *(Vec128 *)&vector_11.m256i_u64[2]), 216)), 31);
    vector_13 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae92e0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9900));
    vector_14 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]), 216)), 31);
    vector_15 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeada0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aecde0));
    vector_16 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2]), 216)), 31);
    vector_17 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_12, *((Vec256 *)text_1 + 1)), (Vec256)vector_12);
    vector_18 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_14, *((Vec256 *)text_1 + 2)), (Vec256)vector_14);
    vector_19 = AT(Vec256, text_1, 3);
    vector_100 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_10, *(Vec256 *)text_1), (Vec256)vector_10);
    vector_101 = vector_17;
    vector_102 = vector_18;
    vector_20 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ea0));
    vector_21 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2]), 216)), 31);
    vector_22 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9920), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8780));
    vector_23 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_22.m256i_i8, *(Vec128 *)&vector_22.m256i_u64[2]), 216)), 31);
    vector_103 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_16, vector_19), (Vec256)vector_16);
    vector_24 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea4a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90a0));
    vector_25 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2]), 216)), 31);
    vector_26 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d40), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9940));
    vector_27 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_26.m256i_i8, *(Vec128 *)&vector_26.m256i_u64[2]), 216)), 31);
    vector_28 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_23, *((Vec256 *)text_1 + 5)), (Vec256)vector_23);
    vector_29 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_25, *((Vec256 *)text_1 + 6)), (Vec256)vector_25);
    vector_30 = AT(Vec256, text_1, 7);
    vector_104 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_21, *((Vec256 *)text_1 + 4)), (Vec256)vector_21);
    vector_105 = vector_28;
    vector_106 = vector_29;
    vector_31 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d60));
    vector_32 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_31.m256i_i8, *(Vec128 *)&vector_31.m256i_u64[2]), 216)), 31);
    vector_33 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8200), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8460));
    vector_34 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_33.m256i_i8, *(Vec128 *)&vector_33.m256i_u64[2]), 216)), 31);
    vector_107 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_27, vector_30), (Vec256)vector_27);
    vector_35 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9f80), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9640));
    vector_36 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_35.m256i_i8, *(Vec128 *)&vector_35.m256i_u64[2]), 216)), 31);
    vector_37 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a20), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9660));
    vector_38 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_37.m256i_i8, *(Vec128 *)&vector_37.m256i_u64[2]), 216)), 31);
    vector_39 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_34, *((Vec256 *)text_1 + 9)), (Vec256)vector_34);
    vector_40 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_36, *((Vec256 *)text_1 + 10)), (Vec256)vector_36);
    vector_41 = AT(Vec256, text_1, 11);
    vector_108 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_32, *((Vec256 *)text_1 + 8)), (Vec256)vector_32);
    vector_109 = vector_39;
    vector_110 = vector_40;
    vector_42 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aecb60), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9fa0));
    vector_43 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_42.m256i_i8, *(Vec128 *)&vector_42.m256i_u64[2]), 216)), 31);
    vector_44 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed740), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae87a0));
    vector_45 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_44.m256i_i8, *(Vec128 *)&vector_44.m256i_u64[2]), 216)), 31);
    vector_111 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_38, vector_41), (Vec256)vector_38);
    vector_46 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeadc0));
    vector_47 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_46.m256i_i8, *(Vec128 *)&vector_46.m256i_u64[2]), 216)), 31);
    vector_48 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebdc0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebbc0));
    vector_49 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_48.m256i_i8, *(Vec128 *)&vector_48.m256i_u64[2]), 216)), 31);
    vector_50 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_45, *((Vec256 *)text_1 + 13)), (Vec256)vector_45);
    vector_51 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_47, *((Vec256 *)text_1 + 14)), (Vec256)vector_47);
    vector_52 = AT(Vec256, text_1, 15);
    vector_112 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_43, *((Vec256 *)text_1 + 12)), (Vec256)vector_43);
    vector_113 = vector_50;
    vector_114 = vector_51;
    vector_53 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea820));
    vector_54 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2]), 216)), 31);
    vector_55 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed760), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90c0));
    vector_56 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]), 216)), 31);
    vector_115 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_49, vector_52), (Vec256)vector_49);
    vector_57 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed780), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed4a0));
    vector_58 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_57.m256i_i8, *(Vec128 *)&vector_57.m256i_u64[2]), 216)), 31);
    vector_59 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7e0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ec0));
    vector_60 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_59.m256i_i8, *(Vec128 *)&vector_59.m256i_u64[2]), 216)), 31);
    vector_61 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_56, *((Vec256 *)text_1 + 17)), (Vec256)vector_56);
    vector_62 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_58, *((Vec256 *)text_1 + 18)), (Vec256)vector_58);
    vector_63 = AT(Vec256, text_1, 19);
    vector_116 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_54, *((Vec256 *)text_1 + 16)), (Vec256)vector_54);
    vector_117 = vector_61;
    vector_118 = vector_62;
    vector_64 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec080));
    vector_65 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_64.m256i_i8, *(Vec128 *)&vector_64.m256i_u64[2]), 216)), 31);
    vector_66 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9300), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a40));
    vector_67 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_66.m256i_i8, *(Vec128 *)&vector_66.m256i_u64[2]), 216)), 31);
    vector_119 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_60, vector_63), (Vec256)vector_60);
    vector_68 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed7a0));
    vector_69 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_68.m256i_i8, *(Vec128 *)&vector_68.m256i_u64[2]), 216)), 31);
    vector_70 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea4c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9680));
    vector_71 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_70.m256i_i8, *(Vec128 *)&vector_70.m256i_u64[2]), 216)), 31);
    vector_72 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_67, *((Vec256 *)text_1 + 21)), (Vec256)vector_67);
    vector_73 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_69, *((Vec256 *)text_1 + 22)), (Vec256)vector_69);
    vector_74 = AT(Vec256, text_1, 23);
    vector_120 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_65, *((Vec256 *)text_1 + 20)), (Vec256)vector_65);
    vector_121 = vector_72;
    vector_122 = vector_73;
    vector_75 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a60), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9320));
    vector_76 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_75.m256i_i8, *(Vec128 *)&vector_75.m256i_u64[2]), 216)), 31);
    vector_77 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a80), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aece00));
    vector_78 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_77.m256i_i8, *(Vec128 *)&vector_77.m256i_u64[2]), 216)), 31);
    vector_123 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_71, vector_74), (Vec256)vector_71);
    vector_79 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ee0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeade0));
    vector_80 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_79.m256i_i8, *(Vec128 *)&vector_79.m256i_u64[2]), 216)), 31);
    vector_81 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec0a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3e0));
    vector_82 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_81.m256i_i8, *(Vec128 *)&vector_81.m256i_u64[2]), 216)), 31);
    vector_83 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_78, *((Vec256 *)text_1 + 25)), (Vec256)vector_78);
    vector_84 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_80, *((Vec256 *)text_1 + 26)), (Vec256)vector_80);
    vector_85 = AT(Vec256, text_1, 27);
    vector_124 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_76, *((Vec256 *)text_1 + 24)), (Vec256)vector_76);
    vector_125 = vector_83;
    vector_126 = vector_84;
    vector_86 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9fc0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90e0));
    vector_87 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_86.m256i_i8, *(Vec128 *)&vector_86.m256i_u64[2]), 216)), 31);
    vector_88 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae96a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebde0));
    vector_89 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_88.m256i_i8, *(Vec128 *)&vector_88.m256i_u64[2]), 216)), 31);
    vector_127 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_82, vector_85), (Vec256)vector_82);
    vector_90 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec800), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed140));
    vector_91 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_90.m256i_i8, *(Vec128 *)&vector_90.m256i_u64[2]), 216)), 31);
    vector_92 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec300), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d80));
    vector_93 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_92.m256i_i8, *(Vec128 *)&vector_92.m256i_u64[2]), 216)), 31);
    vector_94 = AT(Vec256, text_1, 30);
    vector_95 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_89, *((Vec256 *)text_1 + 29)), (Vec256)vector_89);
    vector_96 = AT(Vec256, text_1, 31);
    vector_128 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_87, *((Vec256 *)text_1 + 28)), (Vec256)vector_87);
    vector_129 = vector_95;
    vector_130 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_91, vector_94), (Vec256)vector_91);
    vector_131 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_93, vector_96), (Vec256)vector_93);
    value_37 = pointer_1[1];
    if (value_19 >= value_37)
        goto LABEL_73;
    value_38 = 0;
    while (1) {
        value_40 = *pointer_1;
        value_41 = *(uint8 *)(*pointer_1 + value_19);
        if (!*(uint8 *)(*pointer_1 + value_19)) {
            value_39 = value_38;
            goto LABEL_74;
        }
        value_42 = value_19 + 1;
        value_43 = value_37 - value_42;
        if (value_43 >= value_41)
            value_43 = value_41;
        realloc_thunk_2 = pointer_1[137];
        value_44 = value_43 + value_38;
        value_108 = value_43 + value_38;
        if (value_43 + value_38 > pointer_1[138])
            break;
    LABEL_63:
        memcpy((void *)(value_38 + realloc_thunk_2), (void *)(value_42 + value_40), value_43);
        value_39 = value_43 + value_38;
        value_19 = value_43 + value_42;
        value_37 = pointer_1[1];
        value_10 = value_96;
        value_38 = value_108;
        if (value_19 >= value_37)
            goto LABEL_74;
    }
    value_45 = 2 * value_44;
    realloc_thunk_2 = realloc_thunk(realloc_thunk_2, 2 * value_44);
    if (realloc_thunk_2) {
        pointer_1[137] = realloc_thunk_2;
        pointer_1[138] = value_45;
        value_40 = *pointer_1;
        goto LABEL_63;
    }
    value_10 = value_96;
LABEL_73:
    value_39 = 0;
LABEL_74:
    value_46 = n;
    value_47 = pointer_1[137];
    value_48 = -1;
    value_49 = 0;
    value_50 = 0;
    value_51 = 0;
    value_115 = 0;
    value_109 = value_39;
    value_119 = value_47;
    value_52 = (1 << value_110) + 1;
    value_53 = (1 << value_110) + 2;
    value_103 = 1 << value_110;
    value_111 = value_110 + 1;
    value_54 = value_111;
    value_55 = 0;
    value_114 = value_52;
    value_113 = value_53;
    value_100 = value_53;
    value_56 = 0;
    value_117 = (uint32)value_10;
    value_107 = n * (uint64)value_104;
    value_57 = 0;
    while (2) {
        while (value_56 < value_54) {
            if (value_55 >= value_39)
                goto LABEL_128;
            value_58 = *(uint8 *)(value_47 + value_55++);
            value_59 = value_58 << value_56;
            value_56 += 8;
            value_51 |= value_59;
        }
        value_60 = _bzhi_u32(value_51, value_54);
        if (value_60 != value_114) {
            if (value_60 == value_103) {
                value_61 = value_115;
                value_62 = value_50;
                value_100 = value_113;
                value_97 = value_111;
                value_63 = -1;
                goto LABEL_127;
            }
            value_99 = value_60;
            if (value_48 < 0) {
                if (value_60 >= value_103)
                    break;
                *((uint8 *)pointer_1 + 13420) = value_60;
                value_95 = value_60;
                value_71 = 1;
            } else {
                value_64 = value_100;
                if (value_60 > (int)value_100 || value_100 >= 0x1000 && value_60 == value_100)
                    break;
                value_98 = value_48;
                value_65 = 0;
                value_66 = value_60;
                if (value_60 == value_100) {
                    value_66 = value_98;
                    value_65 = 1;
                    *((uint8 *)pointer_1 + 13420) = value_115;
                }
                value_95 = value_66;
                if (value_66 >= (int)value_103) {
                    value_67 = value_66;
                    value_68 = value_65;
                    do {
                        value_65 = value_68 + 1;
                        *((uint8 *)pointer_1 + value_68 + 13420) = *((uint8 *)pointer_1 + value_67 + 9324);
                        value_67 = *((uint16 *)pointer_1 + value_67 + 566);
                        if (value_103 > value_67)
                            break;
                        value_69 = value_68++ < 0xFFF;
                    } while (value_69);
                    if (value_103 <= value_67)
                        break;
                    value_95 = value_67;
                    value_64 = value_100;
                }
                value_70 = value_65;
                value_71 = value_65 + 1;
                *((uint8 *)pointer_1 + value_70 + 13420) = value_95;
                if (value_64 <= 0xFFF) {
                    value_100 = value_64 + 1;
                    *((uint16 *)pointer_1 + value_64 + 566) = value_98;
                    *((uint8 *)pointer_1 + value_64 + 9324) = value_95;
                    value_72 = value_54 + (value_64 + 1 == 1 << value_54 && value_54 < 12);
                    goto LABEL_98;
                }
            }
            value_72 = value_54;
        LABEL_98:
            value_116 = value_54;
            value_97 = value_72;
            while (1) {
                value_62 = value_50;
                if (!value_71)
                    break;
                value_74 = value_46 - value_49;
                if (value_46 - value_49 >= value_71)
                    value_74 = value_71;
                value_75 = value_107 - value_50;
                if (value_107 - value_50 >= value_74)
                    value_75 = value_74;
                if (value_75 > 0) {
                    value_76 = 0;
                    text_2 = (char *)pointer_1 + value_71 + 13419;
                    do {
                        value_77 = *text_2--;
                        *((uint8 *)pointer_1 + value_49 + value_76++ + 17520) = value_77;
                    } while ((value_75 & 0x7FFFFFFF) != value_76);
                    value_71 -= value_76;
                    value_46 = n;
                    value_54 = value_116;
                }
                value_49 += value_75;
                if (value_49 == value_46) {
                    value_78 = value_118 + (int)value_57;
                    if ((int)value_78 < *((uint32 *)pointer_1 + 9)) {
                        value_79 = *((uint32 *)pointer_1 + 8);
                        if ((int)value_79 > value_96) {
                            value_80 = value_79 * value_78;
                            value_81 = (uint32)(value_79 - value_96);
                            value_82 = pointer_1[135] + 4 * value_80;
                            if (value_46 < (int)value_81)
                                value_81 = (uint32)value_46;
                            value_83 = 0;
                            value_84 = value_82 + 4 * value_117;
                            do {
                                value_85 = *((uint8 *)pointer_1 + value_83 + 17520);
                                if (value_101 != (uint32)value_85)
                                    *(float *)(value_84 + 4 * value_83) = vector_100.m256_f32[value_85];
                                ++value_83;
                            } while (value_81 != value_83);
                        }
                    }
                    if ((value_120 & 0x40) != 0) {
                        value_54 = value_116;
                        value_86 = value_112;
                        value_57 += pictures_data_aee298[value_112];
                        value_49 = 0;
                        if ((int)value_57 >= (int)value_104 && value_112 <= 2) {
                            do {
                                value_57 = pictures_data_aedcb4[value_86 + 1];
                                value_87 = value_86++ <= 1;
                            } while (value_87 && value_104 <= value_57);
                            value_112 = value_86;
                        }
                    } else {
                        value_54 = value_116;
                        ++value_57;
                        value_49 = 0;
                    }
                }
                value_73 = value_75;
                value_10 = value_96;
                value_50 = value_62 + value_73;
                if (value_50 >= value_107) {
                    value_62 = value_50;
                    break;
                }
            }
            value_39 = value_109;
            value_63 = value_99;
            value_61 = value_95;
        LABEL_127:
            value_51 >>= value_54;
            value_56 -= value_54;
            value_115 = value_61;
            value_50 = value_62;
            value_48 = value_63;
            value_54 = value_97;
            value_69 = value_62 < value_107;
            value_47 = value_119;
            if (!value_69)
                break;
            continue;
        }
        break;
    }
LABEL_128:
    if (value_49) {
        value_88 = value_118 + (int)value_57;
        if ((int)value_88 < *((uint32 *)pointer_1 + 9)) {
            value_89 = *((uint32 *)pointer_1 + 8);
            if ((int)value_89 > value_10) {
                value_90 = value_89 - value_10;
                if (value_49 < (int)value_89 - value_10)
                    value_90 = value_49;
                if (value_90 > 0) {
                    value_91 = pointer_1[135] + 4 * value_88 * value_89 + 4 * value_117;
                    value_92 = (uint32)value_90;
                    for (j = 0; j != value_92; ++j) {
                        value_93 = *((uint8 *)pointer_1 + j + 17520);
                        if (value_101 != (uint32)value_93)
                            *(float *)(value_91 + 4 * j) = vector_100.m256_f32[value_93];
                    }
                }
            }
        }
    }
LABEL_138:
    *((uint32 *)pointer_1 + 278) = value_102;
    value_94 = 100;
    *(Vec128 *)((char *)pointer_1 + 1116) = vector_99;
    ++*((uint32 *)pointer_1 + 12);
    if (value_105 >= 0x14)
        value_94 = value_105;
    *pointer_2 = value_94;
    return 1;
}

// Parses a GIF header and allocates the canvas for decoding.
int64 gif_open(int64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 result, value_10, value_16, value_21;
    int value_1, value_11, value_12, value_13, value_14;
    uint32 value_2, value_4, value_7;
    uint64 value_3, value_8, value_9, value_15, value_17, value_18, value_20, value_22;
    char value_5, value_19;
    uint8 value_6;
    Vec128 vector_1, vector_2;
    Vec256 vector_3;
    int128 wide_1, wide_2;
    uint16 *pointer_1;
    uint8 *pointer_2;
    void *pointer_3;

    memset((void *)(arg_1 + 16), 0, 0x14460u);
    *(uint64 *)arg_1 = arg_2;
    AT(uint64, arg_1, 8) = arg_3;
    AT(uint32, arg_1, 44) = 600;
    if (arg_3 < 0xD)
        return 0xFFFFFFFFLL;
    if (*(uint32 *)arg_2 != 944130375)
        return 0xFFFFFFFFLL;
    value_1 = AT(uint8, arg_2, 4);
    if (value_1 != 57 && value_1 != 55)
        return 0xFFFFFFFFLL;
    if (AT(uint8, arg_2, 5) != 97)
        return 0xFFFFFFFFLL;
    value_2 = AT(uint16, arg_2, 6);
    value_3 = 13;
    AT(uint32, arg_1, 32) = value_2;
    value_4 = AT(uint16, arg_2, 8);
    AT(uint32, arg_1, 36) = value_4;
    value_5 = AT(uint8, arg_2, 10);
    if (value_5 < 0) {
        value_6 = value_5 & 7;
        value_7 = 2 << value_6;
        AT(uint32, arg_1, 1076) = 2 << value_6;
        if (arg_3 < (6LL << value_6) + 13)
            return 0xFFFFFFFFLL;
        value_8 = arg_1 + 52;
        if (value_6 >= 3u && ((pointer_1 = (uint16 *)(arg_2 + 13), value_8 >= arg_2 + (3LL << (value_6 + 1)) + 13) ||
                              (uint64)pointer_1 >= arg_1 + 4 * (uint64)value_7 + 52)) {
            value_10 = 0;
            value_9 = value_7 + (value_7 | 0xFFFFFFFFFFFFFFF8LL);
            do {
                vector_1 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(AT(Vec128, pointer_1, 1), (Vec128)0x80800F0C09060300LL)) |
                                    *(uint128 *)&PUT_DOWN(v_pshufb((Vec128)AT(uint64, pointer_1, 9), (Vec128)0x502808080808080uLL)));
                vector_2 = v_pinsrw(
                    v_pinsrw(
                        v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)*pointer_1, (Vec128) * (uint16 *)((char *)pointer_1 + 3), 1),
                                                            (Vec128)pointer_1[3], 2),
                                                   (Vec128) * (uint16 *)((char *)pointer_1 + 9), 3),
                                          (Vec128)pointer_1[6], 4),
                                 (Vec128) * (uint16 *)((char *)pointer_1 + 15), 5),
                        (Vec128)pointer_1[9], 6),
                    (Vec128) * (uint16 *)((char *)pointer_1 + 21), 7);
                pointer_1 += 12;
                vector_3 = v256_pblendw(v256_pmovzxwd(vector_2), v256_pslld(v256_pmovzxbd(vector_1), 16), 170);
                *(uint64 *)&wide_1 = vector_3.m256i_i64[0] | 0xFF000000FF000000LL;
                *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] | 0xFF000000FF000000LL;
                *(uint64 *)&wide_2 = vector_3.m256i_i64[2] | 0xFF000000FF000000LL;
                *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] | 0xFF000000FF000000LL;
                *(uint128 *)(value_8 + 4 * value_10) = wide_1;
                *(uint128 *)(value_8 + 4 * value_10 + 16) = wide_2;
                value_10 += 8;
            } while (value_9 != value_10);
        } else {
            value_9 = 0;
        }
        pointer_2 = (uint8 *)(arg_2 + 3 * value_9 + 15);
        do {
            value_11 = *pointer_2;
            value_12 = *((uint16 *)pointer_2 - 1);
            pointer_2 += 3;
            *(uint32 *)(value_8 + 4 * value_9++) = value_12 | (value_11 << 16) | 0xFF000000;
        } while (value_7 != value_9);
        value_3 = (uint32)(3 * AT(uint32, arg_1, 1076)) + 13LL;
    }
    if (!value_2 || !(uint16)value_4)
        return 0xFFFFFFFFLL;
    result = 4294967293LL;
    if ((uint16)value_2 > 0x1000u || (uint16)value_4 > 0x1000u || value_2 * value_4 > 0x800000)
        return result;
    AT(uint64, arg_1, 24) = value_3;
    AT(uint64, arg_1, 16) = value_3;
    if (value_3 >= arg_3)
        return 0xFFFFFFFFLL;
    value_13 = 0;
LABEL_26:
    if (value_13 > 599)
        goto LABEL_42;
    value_14 = AT(uint8, arg_2, value_3);
    if (value_14 == 44) {
        value_18 = value_3 + 10;
        if (value_3 + 10 <= arg_3) {
            value_19 = *(uint8 *)(arg_2 + value_3 + 9);
            if (value_19 < 0)
                value_18 += 3LL << ((value_19 & 7u) + 1);
            value_20 = value_18 + 1;
            if (value_20 < arg_3) {
                while (value_20 < arg_3) {
                    value_21 = AT(uint8, arg_2, value_20);
                    value_22 = value_20;
                    value_20 += value_21 + 1;
                    if (!value_21) {
                        ++value_13;
                        value_3 = value_22 + 1;
                        AT(uint32, arg_1, 40) = value_13;
                    LABEL_40:
                        if (value_3 < arg_3)
                            goto LABEL_26;
                        break;
                    }
                }
            }
        }
    } else if (value_14 == 33) {
        value_15 = value_3 + 2;
        if (value_15 <= arg_3) {
            while (value_15 < arg_3) {
                value_16 = AT(uint8, arg_2, value_15);
                value_17 = value_15;
                value_15 += value_16 + 1;
                if (!value_16) {
                    value_3 = value_17 + 1;
                    goto LABEL_40;
                }
            }
        }
    }
    result = 0xFFFFFFFFLL;
    if (value_13) {
    LABEL_42:
        pointer_3 = calloc(value_2 * (uint64)value_4, 4u);
        AT(uint64, arg_1, 1080) = pointer_3;
        return 4 * (uint32)(pointer_3 != 0) - 4;
    }
    return result;
}

// ============================================================================
//  Decoding And Resizing
// ============================================================================

// Decodes a PNG, JPEG or other picture from memory into RGBA pixels.
int64 decode_picture_file(int64 download_https_file_2, uint64 arg_1, float *pointer_1, float *pointer_2, int *pointer_3) {
    int64 decode_jpeg_2, value_2, value_4, value_5, decode_jpeg_3, malloc_thunk_2, value_6, decode_jpeg_4, malloc_thunk_3, result,
        malloc_thunk_4, malloc_thunk_5, value_8, malloc_thunk_6;
    int64 value_12, value_14;
    int value_1, value_3;
    int16 value_7, value_13;
    uint64 value_9, value_10, value_11;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_11;
    Vec256 vector_7, vector_8, vector_9, vector_10, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_20, vector_21, vector_22;
    int *pointer_4;

    *pointer_3 = 2;
    if (arg_1 < 9) {
        if (arg_1 < 4)
            return 0;
    } else if (*(uint64 *)download_https_file_2 == 0xA1A0A0D474E5089LL) {
        value_14 = 0;
        memset(&vector_20, 0, sizeof(vector_20));
        memset(&vector_22, 0, sizeof(vector_22));
        memset(&vector_21, 0, sizeof(vector_21));
        LOW32(vector_20.m256_f32[2]) = 1;
        *pointer_3 = 4;
        if (!(uint32)png_image_begin_read_from_memory(&vector_20, download_https_file_2, arg_1))
            return 0;
        if ((uint32)(LOW32(vector_20.m256_f32[3]) - 4097) < 0xFFFFF000 || (uint32)(LOW32(vector_20.m256_f32[4]) - 4097) < 0xFFFFF000 ||
            (uint32)(LOW32(vector_20.m256_f32[3]) * LOW32(vector_20.m256_f32[4])) >= 0x800001) {
            png_image_free((int64 **)&vector_20);
            *pointer_3 = 3;
            return 0;
        }
        LOW32(vector_20.m256_f32[5]) = 3;
        malloc_thunk_4 = malloc_thunk((uint32)(4 * LOW32(vector_20.m256_f32[3]) * LOW32(vector_20.m256_f32[4])));
        if (!malloc_thunk_4) {
            png_image_free((int64 **)&vector_20);
            *pointer_3 = 6;
            return 0;
        }
        malloc_thunk_5 = malloc_thunk_4;
        if ((uint32)png_image_finish_read(&vector_20, 0, malloc_thunk_4, 0, 0)) {
            *pointer_1 = vector_20.m256_f32[3];
            value_8 = LOW_INT32(vector_20.m256_f32[4]);
            *pointer_2 = vector_20.m256_f32[4];
            value_9 = value_8 * *(int *)pointer_1;
            result = malloc_thunk_5;
            if (value_9) {
                if (value_9 < 8) {
                    value_10 = 0;
                    do {
                    LABEL_43:
                        value_13 = *(uint8 *)(malloc_thunk_5 + 4 * value_10 + 3);
                        *(uint8 *)(malloc_thunk_5 + 4 * value_10) =
                            (uint16)(value_13 * *(uint8 *)(malloc_thunk_5 + 4 * value_10) + 127) / 0xFFu;
                        *(uint8 *)(malloc_thunk_5 + 4 * value_10 + 1) =
                            (uint16)(value_13 * *(uint8 *)(malloc_thunk_5 + 4 * value_10 + 1) + 127) / 0xFFu;
                        *(uint8 *)(malloc_thunk_5 + 4 * value_10 + 2) =
                            (uint16)(value_13 * *(uint8 *)(malloc_thunk_5 + 4 * value_10 + 2) + 127) / 0xFFu;
                        ++value_10;
                    LABEL_44:;
                    } while (value_9 != value_10);
                    goto LABEL_45;
                }
                if (value_9 < 0x10) {
                    value_10 = 0;
                    goto LABEL_30;
                }
                *(uint128 *)vector_7.m256i_i8 = block_ab6580;
                vector_7.m256i_i64[2] = 0;
                vector_7.m256i_i64[3] = 0;
                value_12 = 0;
                value_10 = value_9 & 0xFFFFFFFFFFFFFFF0LL;
                do {
                    vector_8 = *(Vec256 *)(malloc_thunk_5 + 4 * value_12);
                    vector_9 = *(Vec256 *)(malloc_thunk_5 + 4 * value_12 + 32);
                    vector_10 = v256_pshufb(vector_8, (Vec256)pictures_block_ae9340);
                    vector_11 = v_pblendd(v_punpckldq(*(Vec128 *)vector_10.m256i_i8, *(Vec128 *)&vector_10.m256i_u64[2]),
                                          AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae9340))), 12);
                    vector_12 = v256_pshufb(vector_8, (Vec256)pictures_block_ae9fe0);
                    vector_13 = v256_pshufb(vector_8, (Vec256)pictures_block_ae8da0);
                    vector_14 = v256_pshufb(vector_8, (Vec256)pictures_block_ae7f00);
                    vector_15 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_12.m256i_i8, *(Vec128 *)&vector_12.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae9fe0))), 12));
                    vector_16 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_14.m256i_i8, *(Vec128 *)&vector_14.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae7f00))), 12));
                    *(Vec128 *)vector_13.m256i_i8 =
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae8da0))), 12);
                    vector_17 =
                        v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(v256_pmovzxbw(vector_11), vector_16), (Vec256)pictures_block_aec820),
                                                (Vec256)pictures_block_aeb400),
                                   7);
                    wide_1 = *(uint128 *)vector_17.m256i_i8;
                    vector_18 = v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(vector_15, vector_16), (Vec256)pictures_block_aec820),
                                                        (Vec256)pictures_block_aeb400),
                                           7);
                    wide_2 = *(uint128 *)vector_18.m256i_i8;
                    wide_3 = *(uint128 *)&vector_17.m256i_u64[2];
                    wide_4 = *(uint128 *)&vector_17.m256i_u64[2];
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12) = wide_1;
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 4) = BYTE2(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 8) = BYTE4(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 12) = BYTE6(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 16) = BYTE8(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 20) = BYTE10(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 24) = BYTE12(wide_1);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 28) = BYTE14(wide_1);
                    wide_5 = *(uint128 *)&vector_18.m256i_u64[2];
                    *(uint128 *)vector_17.m256i_i8 = *(uint128 *)&vector_18.m256i_u64[2];
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 32) = wide_4;
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 36) = BYTE2(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 40) = BYTE4(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 44) = BYTE6(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 48) = BYTE8(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 52) = BYTE10(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 56) = BYTE12(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 60) = BYTE14(wide_3);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 1) = wide_2;
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 5) = BYTE2(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 9) = BYTE4(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 13) = BYTE6(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 17) = BYTE8(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 21) = BYTE10(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 25) = BYTE12(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 29) = BYTE14(wide_2);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 33) = vector_17.m256i_i8[0];
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 37) = BYTE2(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 41) = BYTE4(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 45) = BYTE6(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 49) = BYTE8(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 53) = BYTE10(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 57) = BYTE12(wide_5);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 61) = BYTE14(wide_5);
                    vector_19 = v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(v256_pmovzxbw(*(Vec128 *)vector_13.m256i_i8), vector_16),
                                                                   (Vec256)pictures_block_aec820),
                                                        (Vec256)pictures_block_aeb400),
                                           7);
                    wide_6 = *(uint128 *)vector_19.m256i_i8;
                    wide_7 = *(uint128 *)&vector_19.m256i_u64[2];
                    *(uint128 *)vector_18.m256i_i8 = *(uint128 *)&vector_19.m256i_u64[2];
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 2) = wide_6;
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 6) = BYTE2(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 10) = BYTE4(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 14) = BYTE6(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 18) = BYTE8(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 22) = BYTE10(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 26) = BYTE12(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 30) = BYTE14(wide_6);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 34) = vector_18.m256i_i8[0];
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 38) = BYTE2(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 42) = BYTE4(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 46) = BYTE6(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 50) = BYTE8(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 54) = BYTE10(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 58) = BYTE12(wide_7);
                    *(uint8 *)(malloc_thunk_5 + 4 * value_12 + 62) = BYTE14(wide_7);
                    value_12 += 16;
                } while (value_10 != value_12);
                if (value_9 != value_10) {
                    if ((value_9 & 8) == 0)
                        goto LABEL_43;
                LABEL_30:
                    value_11 = value_10;
                    value_10 = value_9 & 0xFFFFFFFFFFFFFFF8LL;
                    do {
                        vector_1 = *(Vec128 *)(malloc_thunk_5 + 4 * value_11);
                        vector_2 = *(Vec128 *)(malloc_thunk_5 + 4 * value_11 + 16);
                        vector_3 = v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xF0B0703u), v_pshufb(vector_2, (Vec128)0xF0B0703u)));
                        vector_4 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xC080400u),
                                                                                                v_pshufb(vector_2, (Vec128)0xC080400u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        vector_5 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xE0A0602u),
                                                                                                v_pshufb(vector_2, (Vec128)0xE0A0602u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11) = vector_4.m128i_i8[0];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 4) = vector_4.m128i_i8[2];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 8) = vector_4.m128i_i8[4];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 12) = vector_4.m128i_i8[6];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 16) = vector_4.m128i_i8[8];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 20) = vector_4.m128i_i8[10];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 24) = vector_4.m128i_i8[12];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 28) = vector_4.m128i_i8[14];
                        vector_6 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xD090501u),
                                                                                                v_pshufb(vector_2, (Vec128)0xD090501u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 1) = vector_6.m128i_i8[0];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 5) = vector_6.m128i_i8[2];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 9) = vector_6.m128i_i8[4];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 13) = vector_6.m128i_i8[6];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 17) = vector_6.m128i_i8[8];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 21) = vector_6.m128i_i8[10];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 25) = vector_6.m128i_i8[12];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 29) = vector_6.m128i_i8[14];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 2) = vector_5.m128i_i8[0];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 6) = vector_5.m128i_i8[2];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 10) = vector_5.m128i_i8[4];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 14) = vector_5.m128i_i8[6];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 18) = vector_5.m128i_i8[8];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 22) = vector_5.m128i_i8[10];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 26) = vector_5.m128i_i8[12];
                        *(uint8 *)(malloc_thunk_5 + 4 * value_11 + 30) = vector_5.m128i_i8[14];
                        value_11 += 8LL;
                    } while (value_10 != value_11);
                    goto LABEL_44;
                }
            }
        LABEL_45:
            *pointer_3 = 0;
            return result;
        }
        malloc_thunk_6 = malloc_thunk_5;
    LABEL_40:
        free_thunk(malloc_thunk_6);
        return 0;
    }
    if (*(uint8 *)download_https_file_2 != 0xFF || AT(uint8, download_https_file_2, 1) != 0xD8)
        return 0;
    vector_20.m256_f32[0] = 0.0;
    if (arg_1 >= 0x7FFFFFFF) {
        *pointer_3 = 4;
        return 0;
    }
    decode_jpeg_2 = decode_jpeg(download_https_file_2, (uint32)arg_1, pointer_1, pointer_2, &vector_20);
    value_1 = 5;
    if (LOW32(vector_20.m256_f32[0]) != -2)
        value_1 = (LOW32(vector_20.m256_f32[0]) != -3) + 3;
    *pointer_3 = value_1;
    if (!decode_jpeg_2)
        return 0;
    value_2 = *(int *)pointer_1;
    pointer_4 = pointer_3;
    value_3 = 3;
    if (value_2 > 4096 || (value_4 = *(int *)pointer_2, value_4 > 4096)) {
    LABEL_39:
        malloc_thunk_6 = decode_jpeg_2;
        *pointer_4 = value_3;
        goto LABEL_40;
    }
    value_5 = value_2 * value_4;
    decode_jpeg_3 = decode_jpeg_2;
    malloc_thunk_2 = malloc_thunk(4 * value_5);
    if (!malloc_thunk_2) {
        value_3 = 6;
        pointer_4 = pointer_3;
        decode_jpeg_2 = decode_jpeg_3;
        goto LABEL_39;
    }
    if (value_5) {
        value_6 = 0;
        decode_jpeg_4 = decode_jpeg_3;
        do {
            *(uint8 *)(malloc_thunk_2 + 4 * value_6 + 2) = AT(uint8, decode_jpeg_4, 2);
            value_7 = *(uint16 *)decode_jpeg_4;
            decode_jpeg_4 += 3;
            *(uint16 *)(malloc_thunk_2 + 4 * value_6) = value_7;
            *(uint8 *)(malloc_thunk_2 + 4 * value_6++ + 3) = -1;
        } while (value_5 != value_6);
    }
    malloc_thunk_3 = malloc_thunk_2;
    free_thunk(decode_jpeg_3);
    result = malloc_thunk_3;
    *pointer_3 = 0;
    return result;
}

// Resamples an image to a new size with filter weights.
int64 resize_picture(void *pointer_1, uint32 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5) {
    int64 value_1, value_3, malloc_thunk_2, value_6, value_9, value_10, value_11, value_13, i, value_15, value_17, value_18, value_19,
        value_20;
    int64 value_21, value_22, j, value_24, result, malloc_thunk_3, value_39, value_42, k, value_51, value_53, value_54, value_61, value_62;
    int64 value_65, value_66, value_71, value_82, value_87, value_91, value_96, value_97, value_99, value_100, value_101, value_103,
        value_110, value_113;
    int64 value_114, value_121, value_122, value_123, value_125, value_144, value_151, value_155, value_157, value_158, value_159,
        value_165, value_167, value_168;
    int64 value_170, value_171, value_173, value_175, value_176, value_177, value_178;
    int value_2, value_4, value_5, value_23, value_25, value_27, value_28, value_33, value_34, value_36, value_37, value_38, value_44,
        value_45;
    int value_47, value_49, value_50, value_72, value_73, value_74, value_75, value_76, value_77, value_78, value_79, value_80, value_81,
        value_83;
    int value_84, value_86, value_88, value_92, value_94, value_95, value_102, value_104, value_107, value_108, value_127, value_128,
        value_129, value_130;
    int value_131, value_132, value_133, value_134, value_135, value_136, value_137, value_138, value_139, value_143, value_145, value_146,
        value_148, value_162;
    int value_163, value_164, value_179, value_180, value_182, value_183, value_184;
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_122;
    Vec128 vector_3, vector_8, vector_11, vector_12, vector_13, vector_14, vector_22, vector_23, vector_25, vector_29, vector_30, vector_31,
        vector_32, vector_33;
    Vec128 vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43, vector_44,
        vector_45, vector_46, vector_47;
    Vec128 vector_48, vector_49, vector_51, vector_52, vector_54, vector_55, vector_56, vector_57, vector_58, vector_60, vector_64,
        vector_65, vector_66, vector_67;
    Vec128 vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78,
        vector_80, vector_81, vector_83;
    Vec128 vector_84, vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_101, vector_109, vector_110, vector_111,
        vector_112, vector_113, vector_114;
    Vec128 vector_115, vector_116, vector_117, vector_118, vector_120, vector_121;
    double amount_1, amount_2;
    bool value_7, value_89;
    uint32 value_8, value_31, value_35, value_41, value_46, value_52, value_63, value_68, value_85, value_93, value_105, value_112,
        value_126, value_142;
    uint32 value_147, value_161;
    uint64 value_12, value_14, value_16, value_30, value_32, value_40, value_43, value_90, value_98, value_140, value_141, value_149,
        value_150, value_152;
    uint64 value_156, value_160, value_166, value_169, n, value_172, value_174, value_181;
    Vec128 vector_15, vector_20, vector_21;
    Vec256 vector_16, vector_17, vector_18, vector_19, vector_119;
    float amount_3;
    char value_26, value_29;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22;
    int32 value_48, value_55, value_56, value_57, value_58, value_59, value_60, value_64, value_67, value_69, value_70, value_106,
        value_109, value_111;
    int32 value_115, value_116, value_117, value_118, value_119, value_120, value_124;
    Vec256 vector_24, vector_26, vector_27, vector_28, vector_50, vector_53, vector_59, vector_61, vector_62, vector_63, vector_79,
        vector_82, vector_91, vector_92;
    Vec256 vector_93, vector_94, vector_95, vector_96, vector_97, vector_98, vector_99, vector_100, vector_102, vector_103, vector_104,
        vector_105, vector_106, vector_107;
    Vec256 vector_108;
    int16 value_153, value_154;
    char *text_1;
    uint32 *pointer_2;
    char *text_2;
    uint32 *pointer_3;
    char *text_3;
    int *pointer_4;
    int *pointer_5;
    void *pointer_6;
    uint8 *malloc_thunk_4;
    uint32 *pointer_7;
    uint32 *pointer_8;
    char *text_4;
    char *text_5;
    int *pointer_9;
    uint8 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;
    void *ptr_[2];
    void *pointer_13;
    char *text_6;
    void *pointer_14;
    int *pointer_15;
    uint32 *pointer_16;
    char *text_7;
    uint32 *pointer_17;

    value_1 = arg_4;
    text_6 = (char *)pointer_1;
    value_2 = arg_2;
    value_3 = (uint32)arg_4;
    value_173 = *(uint64 *)&arg_5;
    pointer_17 = *(uint32 **)&arg_3;
    value_160 = arg_4 * (int64)arg_5;
    memset(*(void **)&arg_3, 0, 4 * value_160);
    vector_1 = (Vec128)arg_1;
    LOW32(wide_22) = value_2;
    value_171 = value_1;
    value_177 = value_3;
    HIGH32(vector_1.m128d_f64[0]) = value_2;
    vector_2 = v_cvtdq2pd(vector_1);
    vector_3 = (Vec128)(uint32)value_1;
    vector_3.m128i_i32[1] = arg_5;
    vector_4 = v_shufpd(vector_2, vector_2, 1);
    vector_5 = (Vec128)0LL;
    vector_6 = v_cvtdq2pd((Vec128)vector_3);
    vector_7 = v_divpd(vector_6, vector_2);
    *(uint64 *)&amount_1 = *(uint128 *)&PUT_DOWN(v_shufpd(vector_7, vector_7, 1));
    if (value_182) {
        vector_8 = AS(Vec128, 0u);
        value_4 = value_3;
        value_5 = value_173;
        if (value_182 == 2) {
            value_5 = value_173;
            vector_9.m128d_f64[0] = max_double(vector_7.m128d_f64[0], amount_1);
            vector_9.m128d_f64[1] = vector_9.m128d_f64[0];
            vector_10 = v_divpd(vector_6, vector_9);
            value_4 = value_177;
            vector_5 = v_mulpd(v_subpd(vector_2, vector_10), (Vec128)block_ab6740);
            vector_4 = v_shufpd(vector_10, vector_10, 1);
            vector_2 = vector_10;
        }
    } else {
        vector_11.m128i_i64[0] = min_double(vector_7.m128d_f64[0], amount_1);
        vector_11.m128i_i64[1] = vector_11.m128i_i64[0];
        vector_12 = (Vec128)v_cvttpd2dq((Vec128)v_fmadd213pd((Vec128)vector_11, vector_2, (Vec128)block_ab6740));
        vector_11.m128i_i32[0] = 1;
        vector_11.m128i_i32[1] = 1;
        vector_11.m128i_i32[2] = 1;
        vector_11.m128i_i32[3] = 1;
        vector_13 = (Vec128)v_blendvps((Vec128)v_pminsd(vector_3, vector_12), (Vec128)vector_11, (Vec128)v_pcmpgtd(vector_11, vector_12));
        vector_14 = v_psubd(vector_3, vector_13);
        value_4 = vector_13.m128i_i32[0];
        value_5 = vector_13.m128i_i32[1];
        vector_8 = v_psrad(v_paddd(vector_14, v_psrld(vector_14, 31)), 1);
    }
    vector_120 = (Vec128)vector_5;
    vector_122 = vector_4;
    vector_121 = vector_8;
    pointer_13 = 0;
    *(uint128 *)ptr_ = 0u;
    memset(&vector_119, 0, sizeof(vector_119));
    if (!(uint32)build_resize_filter(&value_161, value_4, arg_1, vector_5.m128d_f64[0], vector_2.m128d_f64[0]) ||
        !(uint32)build_resize_filter(&vector_119, value_5, wide_22, *(double *)v_permilpd(vector_120, 1).m128i_i64,
                                     vector_122.m128d_f64[0])) {
        value_174 = 0;
        value_6 = 0;
    LABEL_50:
        pointer_5 = (int *)ptr_[1];
        pointer_6 = pointer_13;
        pointer_14 = *(void **)&vector_119.m256_f32[6];
        value_30 = *(uint64 *)&vector_119.m256_f32[4];
        goto LABEL_51;
    }
    value_176 = (int)arg_1;
    malloc_thunk_2 = malloc_thunk(16LL * (int)arg_1);
    value_6 = malloc_thunk_2;
    value_7 = malloc_thunk_2 == 0;
    LOW8(malloc_thunk_2) = malloc_thunk_2 != 0;
    value_174 = malloc_thunk_2;
    if (value_7 || value_5 <= 0)
        goto LABEL_50;
    value_8 = value_4;
    value_9 = value_161;
    value_176 *= 4;
    value_181 = 0;
    LOW32(value_170) = value_8;
    value_10 = 4 * value_162;
    value_179 = 4 * value_162;
    *(uint64 *)&vector_122.m128d_f64[0] = 4LL * (int)value_161;
    text_1 = (char *)(value_6 + 4 * value_10);
    value_165 = value_10;
    value_180 = 4 * LOW32(ptr_[0]) + 4;
    n = 16LL * (LOW32(ptr_[0]) - value_162 + 1);
    value_166 = (uint32)value_5;
    *(uint64 *)&wide_21 = vector_121.m128i_i32[1];
    value_175 = value_180;
    value_11 = vector_121.m128i_i32[0];
    vector_121.m128i_i64[0] = value_180 - value_10;
    value_12 = vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL;
    value_167 = value_11;
    value_172 = vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL;
    vector_120.m128i_i64[0] = value_8;
    *(uint64 *)&wide_22 = LOW32(vector_119.m256_f32[0]);
    pointer_14 = *(void **)&vector_119.m256_f32[6];
    value_168 = LOW_INT32(vector_119.m256_f32[0]);
    text_7 = (char *)pointer_13;
    value_178 = (int64)&text_6[value_10 + 24];
    value_169 = *(uint64 *)&vector_119.m256_f32[4];
    *(uint64 *)&wide_20 = (vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL) + value_10;
    pointer_15 = (int *)ptr_[1];
    do {
        memset(text_1, 0, n);
        pointer_2 = pointer_14;
        value_13 = value_175;
        if ((int)wide_22 > 0) {
            value_14 = value_168 * value_181;
            for (i = 0; i != (uint64)wide_22; ++i) {
                vector_15.m128_i32[0] = pointer_2[value_14 + i];
                if (vector_15.m128_f32[0] <= 0.0 || value_179 >= value_180)
                    continue;
                value_15 = value_176 * *(int *)(value_169 + 4 * (value_14 + i));
                text_2 = &text_6[value_15];
                if (vector_121.m128i_i64[0] >= 0x20uLL) {
                    value_17 = value_178 + value_15;
                    LOW32(vector_16.m256_f32[0]) = pointer_2[value_14 + i];
                    vector_16.m256_f32[1] = vector_16.m256_f32[0];
                    vector_16.m256_f32[2] = vector_16.m256_f32[0];
                    vector_16.m256_f32[3] = vector_16.m256_f32[0];
                    vector_16.m256_f32[4] = vector_16.m256_f32[0];
                    vector_16.m256_f32[5] = vector_16.m256_f32[0];
                    vector_16.m256_f32[6] = vector_16.m256_f32[0];
                    vector_16.m256_f32[7] = vector_16.m256_f32[0];
                    value_18 = 0;
                    do {
                        vector_17 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 16))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 32]);
                        vector_18 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 8))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 64]);
                        vector_19 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(AT(Vec128, value_17, value_18))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 96]);
                        *(Vec256 *)&text_1[4 * value_18] =
                            v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 24))), vector_16,
                                            *(Vec256 *)&text_1[4 * value_18]);
                        *(Vec256 *)&text_1[4 * value_18 + 32] = vector_17;
                        *(Vec256 *)&text_1[4 * value_18 + 64] = vector_18;
                        *(Vec256 *)&text_1[4 * value_18 + 96] = vector_19;
                        value_18 += 32;
                    } while (value_12 != value_18);
                    if (vector_121.m128i_i64[0] == value_12)
                        continue;
                    value_19 = wide_20;
                    value_16 = value_12;
                    if ((vector_121.m128i_i8[0] & 0x1C) == 0) {
                        do {
                            *(float *)(value_6 + 4 * value_19) =
                                (float)(vector_15.m128_f32[0] * (float)(uint8)text_2[value_19]) + *(float *)(value_6 + 4 * value_19);
                            ++value_19;
                        } while (value_13 != value_19);
                        continue;
                    }
                } else {
                    value_16 = 0;
                }
                value_20 = value_165 + value_16;
                vector_15.m128_i32[1] = vector_15.m128_i32[0];
                vector_15.m128_i32[2] = vector_15.m128_i32[0];
                vector_15.m128_i32[3] = vector_15.m128_i32[0];
                do {
                    *(Vec128 *)(value_6 + 4 * value_20) =
                        v_fmadd213ps(v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint32 *)&text_2[value_20])), vector_15,
                                     *(Vec128 *)(value_6 + 4 * value_20));
                    value_20 += 4;
                } while (value_13 != value_20);
            }
        }
        if ((int)value_170 > 0) {
            pointer_3 = &pointer_17[value_167 + value_171 * (value_181 + wide_21)];
            text_3 = text_7;
            pointer_4 = pointer_15;
            value_21 = 0;
            do {
                if ((int)value_9 <= 0) {
                    HIGH8(pointer_3[value_21]) = 0;
                    value_22 = (uint32)(4 * value_21);
                    LOW8(value_23) = 0;
                    *(uint16 *)((char *)pointer_3 + value_22) = 0;
                } else {
                    vector_20 = AS(Vec128, 0u);
                    for (j = 0; j != value_9; ++j) {
                        value_24 = pointer_4[j];
                        vector_21.m128_i32[0] = *(uint32 *)&text_3[4 * j];
                        vector_21.m128_i32[1] = vector_21.m128_i32[0];
                        vector_21.m128_i32[2] = vector_21.m128_i32[0];
                        vector_21.m128_i32[3] = vector_21.m128_i32[0];
                        vector_20 = v_fmadd231ps(vector_20, vector_21, *(Vec128 *)(value_6 + 16 * value_24));
                    }
                    value_25 = (int)(float)(v_shufps(vector_20, vector_20, 255).m128_f32[0] + 0.5);
                    amount_3 = vector_20.m128_f32[0] + 0.5;
                    value_23 = value_25 & ~(value_25 >> 31);
                    value_22 = (uint32)(4 * value_21);
                    if (value_23 >= 255)
                        value_23 = 255;
                    vector_20.m128_f32[0] = *(float *)v_shufpd((Vec128)vector_20, (Vec128)vector_20, 1).m128d_f64 + 0.5;
                    HIGH8(pointer_3[value_21]) = value_23;
                    value_26 = (int)amount_3;
                    value_27 = (int)(float)(vector_20.m128_f32[1] + 0.5);
                    if (value_23 < (int)amount_3)
                        value_26 = value_23;
                    value_28 = (int)vector_20.m128_f32[0];
                    if ((int)amount_3 < 0)
                        value_26 = 0;
                    *((uint8 *)pointer_3 + value_22) = value_26;
                    value_29 = (int)(float)(vector_20.m128_f32[1] + 0.5);
                    if (value_23 < value_27)
                        value_29 = value_23;
                    if (value_27 < 0)
                        value_29 = 0;
                    if (value_23 >= value_28)
                        LOW8(value_23) = (int)vector_20.m128_f32[0];
                    *((uint8 *)pointer_3 + value_22 + 1) = value_29;
                    if (value_28 < 0)
                        LOW8(value_23) = 0;
                    value_12 = value_172;
                }
                amount_2 = vector_122.m128d_f64[0];
                ++value_21;
                *((uint8 *)pointer_3 + value_22 + 2) = value_23;
                pointer_4 = (int *)((char *)pointer_4 + *(uint64 *)&amount_2);
                text_3 += *(uint64 *)&amount_2;
            } while (value_21 != vector_120.m128i_i64[0]);
        }
        ++value_181;
    } while (value_181 < value_166);
    value_30 = value_169;
    pointer_6 = text_7;
    pointer_5 = pointer_15;
LABEL_51:
    free_thunk(value_6);
    free_thunk(pointer_5);
    free_thunk(pointer_6);
    free_thunk(value_30);
    free_thunk(pointer_14);
    result = 0;
    if ((uint8)value_174) {
        if (!value_183)
            return 1;
        value_31 = value_173;
        value_32 = 1;
        if ((int)value_173 >= 80)
            value_32 = (uint32)value_173 / 0x28uLL;
        value_33 = value_177;
        value_175 = (uint32)value_173;
        value_34 = value_173;
        value_181 = value_32;
        if ((int)value_177 > (int)value_173)
            value_34 = value_177;
        malloc_thunk_3 = malloc_thunk(4LL * value_34);
        if (malloc_thunk_3) {
            malloc_thunk_4 = (uint8 *)malloc_thunk_3;
            value_35 = value_31;
            value_36 = value_33 - 1;
            wide_1 = pictures_block_ab9340;
            wide_2 = pictures_block_ab8550;
            wide_3 = pictures_block_ab65a0;
            wide_4 = pictures_block_ab9150;
            wide_5 = pictures_block_ab58f0;
            value_37 = value_31 - 1;
            value_171 *= 4;
            value_170 = (uint32)value_33;
            LOW32(wide_22) = value_33 - 1;
            LOW32(value_176) = value_37;
            value_157 = value_175 & 0x7FFFFFF8;
            n = 4 * value_33;
            vector_22.m128i_i32[0] = value_33 - 1;
            vector_22.m128i_i32[1] = value_33 - 1;
            vector_22.m128i_i32[2] = value_33 - 1;
            vector_22.m128i_i32[3] = value_33 - 1;
            value_38 = value_181 + 1;
            LOW32(value_178) = value_181 + 1;
            vector_117 = vector_22;
            pointer_14 = (void *)(uint32) - (int)value_181;
            text_6 = (char *)(value_181 & 0x3FFFFF8);
            value_169 = value_181 & 0x3FFFFE0;
            value_165 = (uint32)value_181 & 0xFFFFFFE0;
            pointer_15 = (int *)((uint32)value_181 & 0xFFFFFFF8);
            vector_23.m128i_i32[0] = value_37;
            vector_23.m128i_i32[1] = value_37;
            vector_23.m128i_i32[2] = value_37;
            vector_23.m128i_i32[3] = value_37;
            value_166 = (uint32)value_181 + 1LL;
            vector_118 = vector_23;
            value_39 = (value_35 >> 3) & 0xFFFFFFF;
            value_40 = value_181;
            value_41 = 2 * value_181 + 1;
            LOW32(text_7) = value_41;
            value_158 = 32 * value_39;
            value_156 = 4LL * (uint32)value_33;
            value_163 = value_169 + 1;
            LOW32(value_167) = (uint32)text_6 + 1;
            value_164 = value_165 + 1;
            LOW32(value_168) = (uint32)pointer_15 + 1;
            value_174 = 8 * n;
            value_42 = 0;
            while (1) {
                value_159 = value_42;
                if ((int)value_173 > 0) {
                    pointer_7 = pointer_17;
                    *(uint64 *)&wide_21 = 0;
                    do {
                        if (value_33 > 0) {
                            memcpy(malloc_thunk_4, (char *)pointer_17 + wide_21 * value_171, value_156);
                            wide_5 = pictures_block_ab58f0;
                            wide_4 = pictures_block_ab9150;
                            wide_3 = pictures_block_ab65a0;
                            wide_2 = pictures_block_ab8550;
                            wide_1 = pictures_block_ab9340;
                            vector_23 = vector_118;
                            vector_22 = vector_117;
                            value_36 = wide_22;
                            value_38 = value_178;
                            LOW32(value_40) = value_181;
                        }
                        pointer_16 = pointer_7;
                        value_43 = (uint64)pointer_7;
                        for (k = 0; k != 4; ++k) {
                            value_44 = malloc_thunk_4[k];
                            value_45 = 1;
                            value_172 = value_43;
                            value_46 = value_38 * value_44;
                            if ((uint32)value_40 < 8) {
                                value_47 = value_177;
                                do {
                                LABEL_94:
                                    value_84 = value_36;
                                    if (value_45 < value_36)
                                        value_84 = value_45;
                                    ++value_45;
                                    value_46 += malloc_thunk_4[4 * value_84 + (int)k];
                                } while (value_38 != value_45);
                                goto LABEL_97;
                            }
                            value_47 = value_177;
                            value_48 = k;
                            value_49 = 0;
                            if ((uint32)value_40 >= 0x20) {
                                *(uint128 *)vector_24.m256i_i8 = value_46;
                                vector_24.m256i_i64[2] = 0;
                                vector_24.m256i_i64[3] = 0;
                                wide_6 = wide_4;
                                wide_20 = (uint32)k;
                                vector_25.m128i_i32[0] = k;
                                vector_25.m128i_i32[1] = k;
                                vector_25.m128i_i32[2] = k;
                                vector_25.m128i_i32[3] = k;
                                *(uint128 *)vector_26.m256i_i8 = 0u;
                                vector_26.m256i_i64[2] = 0;
                                vector_26.m256i_i64[3] = 0;
                                value_50 = 0;
                                *(uint128 *)vector_27.m256i_i8 = 0u;
                                vector_27.m256i_i64[2] = 0;
                                vector_27.m256i_i64[3] = 0;
                                *(uint128 *)vector_28.m256i_i8 = 0u;
                                vector_28.m256i_i64[2] = 0;
                                vector_28.m256i_i64[3] = 0;
                                do {
                                    LOW32(wide_7) = value_50;
                                    DWORD1(wide_7) = value_50;
                                    DWORD2(wide_7) = value_50;
                                    HIGH32(wide_7) = value_50;
                                    vector_29 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_1 | wide_7), vector_22), 2), vector_25);
                                    LOW32(vector_122.m128d_f64[0]) = vector_29.m128i_i32[3];
                                    vector_30 = (Vec128)(wide_3 | wide_7);
                                    vector_31 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_2 | wide_7), vector_22), 2), vector_25);
                                    vector_120.m128i_i32[0] = vector_31.m128i_i32[3];
                                    value_51 = vector_29.m128i_i32[2];
                                    value_52 = malloc_thunk_4[vector_29.m128i_i32[0]];
                                    vector_32 = v_paddd(v_pslld(v_pminsd(vector_30, vector_22), 2), vector_25);
                                    value_53 = vector_31.m128i_i32[0];
                                    value_54 = vector_31.m128i_i32[1];
                                    vector_121.m128i_i32[0] = vector_32.m128i_i32[0];
                                    value_55 = vector_32.m128i_i32[1];
                                    value_179 = vector_32.m128i_i32[3];
                                    vector_33 =
                                        v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | pictures_block_ab8010), vector_22), 2), vector_25);
                                    value_56 = vector_33.m128i_i32[0];
                                    value_57 = vector_33.m128i_i32[1];
                                    value_58 = vector_33.m128i_i32[2];
                                    value_59 = vector_33.m128i_i32[3];
                                    vector_34 = v_pinsrb((Vec128)value_52, (Vec128)malloc_thunk_4[vector_29.m128i_i32[1]], 1);
                                    value_60 = vector_32.m128i_i32[2];
                                    value_61 = vector_31.m128i_i32[2];
                                    vector_35 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | wide_6), vector_22), 2), vector_25);
                                    vector_36 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_5 | wide_7), vector_22), 2), vector_25);
                                    value_180 = vector_35.m128i_i32[2];
                                    vector_37 = v_pinsrb(vector_34, (Vec128)malloc_thunk_4[value_51], 2);
                                    value_62 = LOW_INT32(vector_122.m128d_f64[0]);
                                    LOW32(vector_122.m128d_f64[0]) = vector_35.m128i_i32[1];
                                    value_63 = malloc_thunk_4[vector_35.m128i_i32[0]];
                                    vector_38 =
                                        v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | pictures_block_ab60f0), vector_22), 2), vector_25);
                                    vector_39 = v_pinsrb(v_pinsrb(vector_37, (Vec128)malloc_thunk_4[value_62], 3),
                                                         (Vec128)malloc_thunk_4[value_56], 4);
                                    value_64 = vector_35.m128i_i32[3];
                                    vector_40 = v_pinsrb((Vec128)malloc_thunk_4[value_53], (Vec128)malloc_thunk_4[value_54], 1);
                                    LOW32(value_54) = vector_36.m128i_i32[2];
                                    vector_41 = v_pinsrb(vector_39, (Vec128)malloc_thunk_4[value_57], 5);
                                    vector_42 = v_pinsrb(vector_40, (Vec128)malloc_thunk_4[value_61], 2);
                                    value_65 = value_55;
                                    value_66 = value_60;
                                    value_67 = vector_36.m128i_i32[0];
                                    value_68 = malloc_thunk_4[vector_38.m128i_i32[0]];
                                    vector_43 = v_pinsrb(vector_41, (Vec128)malloc_thunk_4[value_58], 6);
                                    LOW32(value_62) = vector_38.m128i_i32[1];
                                    value_69 = vector_36.m128i_i32[1];
                                    vector_44 = v_pinsrb(vector_43, (Vec128)malloc_thunk_4[value_59], 7);
                                    LOW32(value_53) = vector_38.m128i_i32[3];
                                    value_70 = vector_36.m128i_i32[3];
                                    wide_3 = pictures_block_ab65a0;
                                    vector_45 = v_pinsrb(v_pinsrb(v_pinsrb(vector_42, (Vec128)malloc_thunk_4[vector_120.m128i_i32[0]], 3),
                                                                  (Vec128)malloc_thunk_4[vector_121.m128i_i32[0]], 4),
                                                         (Vec128)malloc_thunk_4[value_65], 5);
                                    LOW32(value_65) = vector_38.m128i_i32[2];
                                    vector_24 = v256_paddd(vector_24, v256_pmovzxbd(vector_44));
                                    vector_26 = v256_paddd(vector_26,
                                                           v256_pmovzxbd(v_pinsrb(v_pinsrb(vector_45, (Vec128)malloc_thunk_4[value_66], 6),
                                                                                  (Vec128)malloc_thunk_4[value_179], 7)));
                                    vector_46 =
                                        v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)value_63,
                                                                            (Vec128)malloc_thunk_4[LOW_INT32(vector_122.m128d_f64[0])], 1),
                                                                   (Vec128)malloc_thunk_4[value_180], 2),
                                                          (Vec128)malloc_thunk_4[value_64], 3),
                                                 (Vec128)malloc_thunk_4[value_67], 4);
                                    value_71 = value_69;
                                    value_36 = wide_22;
                                    vector_27 = v256_paddd(
                                        vector_27, v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(vector_46, (Vec128)malloc_thunk_4[value_71], 5),
                                                                                   (Vec128)malloc_thunk_4[(int)value_54], 6),
                                                                          (Vec128)malloc_thunk_4[value_70], 7)));
                                    vector_47 = v_pinsrb((Vec128)value_68, (Vec128)malloc_thunk_4[(int)value_62], 1);
                                    value_72 = value_50 + 29;
                                    value_73 = value_50 + 30;
                                    vector_48 = v_pinsrb(v_pinsrb(vector_47, (Vec128)malloc_thunk_4[(int)value_65], 2),
                                                         (Vec128)malloc_thunk_4[(int)value_53], 3);
                                    value_74 = value_50 + 31;
                                    value_50 += 32;
                                    if (value_72 >= (int)wide_22)
                                        value_72 = wide_22;
                                    value_75 = k + 4 * value_72;
                                    if (value_73 >= (int)wide_22)
                                        value_73 = wide_22;
                                    if (value_74 >= (int)wide_22)
                                        value_74 = wide_22;
                                    vector_49 = v_pinsrb(v_pinsrb(v_pinsrb(vector_48, (Vec128)malloc_thunk_4[value_75], 4),
                                                                  (Vec128)malloc_thunk_4[4 * value_73 + (int)k], 5),
                                                         (Vec128)malloc_thunk_4[4 * value_74 + (int)k], 6);
                                    value_76 = wide_22;
                                    if (value_50 < (int)wide_22)
                                        value_76 = value_50;
                                    vector_28 = v256_paddd(
                                        vector_28, v256_pmovzxbd(v_pinsrb(vector_49, (Vec128)malloc_thunk_4[4 * value_76 + (int)k], 7)));
                                } while ((uint32)value_169 != value_50);
                                vector_50 = v256_paddd(vector_28, v256_paddd(vector_27, v256_paddd(vector_26, vector_24)));
                                vector_51 = v_paddd(*(Vec128 *)vector_50.m256i_i8, *(Vec128 *)&vector_50.m256i_u64[2]);
                                vector_52 = v_paddd(vector_51, v_pshufd(vector_51, 238));
                                value_46 = v_paddd(vector_52, v_pshufd(vector_52, 85)).m128i_u32[0];
                                if ((uint32)value_181 == (uint32)value_169) {
                                    wide_4 = pictures_block_ab9150;
                                    wide_5 = pictures_block_ab58f0;
                                    value_47 = value_177;
                                    value_37 = value_176;
                                    value_41 = (uint32)text_7;
                                    goto LABEL_97;
                                }
                                wide_4 = pictures_block_ab9150;
                                wide_5 = pictures_block_ab58f0;
                                value_48 = wide_20;
                                value_49 = value_169;
                                value_45 = value_163;
                                value_47 = value_177;
                                value_38 = value_178;
                                value_37 = value_176;
                                value_41 = (uint32)text_7;
                                if ((value_181 & 0x18) == 0)
                                    goto LABEL_94;
                            }
                            *(uint128 *)vector_53.m256i_i8 = value_46;
                            vector_53.m256i_i64[2] = 0;
                            vector_53.m256i_i64[3] = 0;
                            vector_54.m128i_i32[0] = value_48;
                            vector_54.m128i_i32[1] = value_48;
                            vector_54.m128i_i32[2] = value_48;
                            vector_54.m128i_i32[3] = value_48;
                            do {
                                LOW32(wide_8) = value_49;
                                value_77 = value_49 + 5;
                                value_78 = value_49 + 6;
                                value_79 = value_49 + 7;
                                value_49 += 8;
                                value_80 = value_36;
                                if (value_77 >= value_36)
                                    value_77 = value_36;
                                DWORD1(wide_8) = wide_8;
                                DWORD2(wide_8) = wide_8;
                                HIGH32(wide_8) = wide_8;
                                if (value_78 >= value_36)
                                    value_78 = value_36;
                                value_81 = k + 4 * value_77;
                                if (value_79 >= value_36)
                                    value_79 = value_36;
                                vector_55 = v_pminsd((Vec128)(wide_1 | wide_8), vector_22);
                                value_82 = (int)k + 4 * value_78;
                                value_83 = k + 4 * value_79;
                                if (value_49 < value_36)
                                    value_80 = value_49;
                                vector_56 = v_paddd(v_pslld(vector_55, 2), vector_54);
                                value_36 = wide_22;
                                vector_53 = v256_paddd(
                                    vector_53,
                                    v256_pmovzxbd(v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_56.m128i_i32[0]],
                                                                                         (Vec128)malloc_thunk_4[vector_56.m128i_i32[1]], 1),
                                                                                (Vec128)malloc_thunk_4[vector_56.m128i_i32[2]], 2),
                                                                       (Vec128)malloc_thunk_4[vector_56.m128i_i32[3]], 3),
                                                              (Vec128)malloc_thunk_4[value_81], 4),
                                                     (Vec128)malloc_thunk_4[value_82], 5),
                                            (Vec128)malloc_thunk_4[value_83], 6),
                                        (Vec128)malloc_thunk_4[4 * value_80 + (int)k], 7)));
                            } while ((uint32)text_6 != value_49);
                            value_45 = value_167;
                            value_38 = value_178;
                            vector_57 = v_paddd(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2]);
                            vector_58 = v_paddd(vector_57, v_pshufd(vector_57, 238));
                            value_46 = v_paddd(vector_58, v_pshufd(vector_58, 85)).m128i_u32[0];
                            if ((uint32)value_181 != (uint32)text_6)
                                goto LABEL_94;
                        LABEL_97:
                            value_85 = value_41;
                            value_86 = value_166;
                            value_87 = value_170;
                            value_88 = (int)pointer_14;
                            value_89 = value_47 <= 0;
                            value_90 = value_172;
                            if (!value_89) {
                                value_91 = 0;
                                do {
                                    *(uint8 *)(value_90 + 4 * value_91) = value_46 / value_85;
                                    value_92 = value_86 + value_91;
                                    if (value_86 + (int)value_91 >= value_36)
                                        value_92 = value_36;
                                    value_93 = value_46 + malloc_thunk_4[4 * value_92 + (int)k];
                                    value_94 = value_88 + value_91++;
                                    value_46 = value_93 - malloc_thunk_4[4 * (value_94 & (uint32) ~(value_94 >> 31)) + k];
                                } while (value_87 != value_91);
                            }
                            value_41 = value_85;
                            value_40 = value_181;
                            value_38 = value_178;
                            value_43 = value_90 + 1;
                        }
                        pointer_7 = (uint32 *)((char *)pointer_16 + value_171);
                        value_33 = value_177;
                        *(uint64 *)&wide_21 = wide_21 + 1;
                    } while ((uint64)wide_21 != value_175);
                }
                value_95 = (int)pointer_15;
                if (value_33 > 0)
                    break;
            LABEL_59:
                value_41 = (uint32)text_7;
                value_42 = (uint32)(value_159 + 1);
                if ((uint32)value_159 == 2) {
                    free_thunk(malloc_thunk_4);
                    goto LABEL_152;
                }
            }
            pointer_16 = pointer_17;
            value_96 = 0;
        LABEL_106:
            value_155 = value_96;
            value_97 = value_175;
            value_98 = n;
            if ((int)value_173 <= 0)
                goto LABEL_114;
            if ((uint32)value_173 >= 8) {
                pointer_8 = pointer_16;
                value_100 = value_158;
                value_101 = 0;
                do {
                    text_4 = (char *)pointer_8 + value_98;
                    LOW32(wide_9) = *pointer_8;
                    LOW32(wide_10) = *(uint32 *)((char *)pointer_8 + value_98 + value_98 + value_98 + value_98);
                    text_5 = (char *)pointer_8 + value_98 + value_98 + value_98 + value_98;
                    DWORD1(wide_9) = *(uint32 *)((char *)pointer_8 + value_98);
                    pointer_8 = (uint32 *)((char *)pointer_8 + value_174);
                    DWORD1(wide_10) = *(uint32 *)&text_5[value_98];
                    DWORD2(wide_9) = *(uint32 *)&text_4[value_98];
                    DWORD2(wide_10) = *(uint32 *)&text_5[value_98 + value_98];
                    HIGH32(wide_9) = *(uint32 *)&text_4[value_98 + value_98];
                    HIGH32(wide_10) = *(uint32 *)&text_5[value_98 + value_98 + value_98];
                    *(uint128 *)&malloc_thunk_4[value_101] = wide_9;
                    *(uint128 *)&malloc_thunk_4[value_101 + 16] = wide_10;
                    value_101 += 32;
                } while (value_100 != value_101);
                value_40 = value_181;
                value_99 = value_157;
                if ((uint32)value_157 == (uint32)value_97)
                    goto LABEL_114;
            } else {
                value_99 = 0;
            }
            pointer_9 = (uint32 *)((char *)pointer_16 + value_99 * value_98);
            do {
                value_102 = *pointer_9;
                pointer_9 = (int *)((char *)pointer_9 + value_98);
                *(uint32 *)&malloc_thunk_4[4 * value_99++] = value_102;
            } while (value_97 != value_99);
        LABEL_114:
            value_103 = 0;
            *(uint64 *)&wide_20 = pointer_16;
            while (1) {
                value_104 = 1;
                value_105 = value_38 * malloc_thunk_4[value_103];
                if ((uint32)value_40 < 8)
                    goto LABEL_142;
                value_106 = value_103;
                value_107 = 0;
                if ((uint32)value_40 < 0x20)
                    goto LABEL_131;
                *(uint128 *)vector_59.m256i_i8 = value_105;
                vector_59.m256i_i64[2] = 0;
                vector_59.m256i_i64[3] = 0;
                wide_11 = wide_4;
                wide_21 = (uint32)value_103;
                vector_60.m128i_i32[0] = value_103;
                vector_60.m128i_i32[1] = value_103;
                vector_60.m128i_i32[2] = value_103;
                vector_60.m128i_i32[3] = value_103;
                *(uint128 *)vector_61.m256i_i8 = 0u;
                vector_61.m256i_i64[2] = 0;
                vector_61.m256i_i64[3] = 0;
                value_108 = 0;
                *(uint128 *)vector_62.m256i_i8 = 0u;
                vector_62.m256i_i64[2] = 0;
                vector_62.m256i_i64[3] = 0;
                *(uint128 *)vector_63.m256i_i8 = 0u;
                vector_63.m256i_i64[2] = 0;
                vector_63.m256i_i64[3] = 0;
                do {
                    LOW32(wide_12) = value_108;
                    DWORD1(wide_12) = value_108;
                    DWORD2(wide_12) = value_108;
                    HIGH32(wide_12) = value_108;
                    vector_64 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_1 | wide_12), vector_23), 2), vector_60);
                    value_109 = vector_64.m128i_i32[3];
                    vector_65 = (Vec128)(wide_3 | wide_12);
                    vector_66 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_2 | wide_12), vector_23), 2), vector_60);
                    LOW32(vector_122.m128d_f64[0]) = vector_66.m128i_i32[3];
                    value_110 = vector_64.m128i_i32[2];
                    value_111 = vector_66.m128i_i32[2];
                    value_112 = malloc_thunk_4[vector_64.m128i_i32[0]];
                    vector_67 = v_paddd(v_pslld(v_pminsd(vector_65, vector_23), 2), vector_60);
                    value_113 = vector_66.m128i_i32[0];
                    vector_120.m128i_i32[0] = vector_67.m128i_i32[0];
                    vector_121.m128i_i32[0] = vector_67.m128i_i32[3];
                    value_114 = vector_66.m128i_i32[1];
                    vector_68 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | pictures_block_ab8010), vector_23), 2), vector_60);
                    value_115 = vector_68.m128i_i32[0];
                    value_116 = vector_68.m128i_i32[1];
                    value_117 = vector_68.m128i_i32[2];
                    value_118 = vector_68.m128i_i32[3];
                    vector_69 = v_pinsrb((Vec128)value_112, (Vec128)malloc_thunk_4[vector_64.m128i_i32[1]], 1);
                    value_119 = vector_67.m128i_i32[2];
                    value_120 = vector_67.m128i_i32[1];
                    vector_70 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | wide_11), vector_23), 2), vector_60);
                    vector_71 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_5 | wide_12), vector_23), 2), vector_60);
                    value_179 = vector_70.m128i_i32[1];
                    value_180 = vector_70.m128i_i32[2];
                    LOW32(value_172) = vector_70.m128i_i32[3];
                    vector_72 = v_pinsrb(vector_69, (Vec128)malloc_thunk_4[value_110], 2);
                    value_121 = value_109;
                    value_122 = value_111;
                    value_123 = vector_71.m128i_i32[0];
                    vector_73 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | pictures_block_ab60f0), vector_23), 2), vector_60);
                    vector_74 = v_pinsrb(v_pinsrb(vector_72, (Vec128)malloc_thunk_4[value_121], 3), (Vec128)malloc_thunk_4[value_115], 4);
                    value_124 = vector_71.m128i_i32[1];
                    vector_75 = v_pinsrb(v_pinsrb(vector_74, (Vec128)malloc_thunk_4[value_116], 5), (Vec128)malloc_thunk_4[value_117], 6);
                    value_125 = vector_71.m128i_i32[2];
                    vector_76 = v_pinsrb(vector_75, (Vec128)malloc_thunk_4[value_118], 7);
                    value_126 = malloc_thunk_4[value_113];
                    LOW32(value_113) = vector_71.m128i_i32[3];
                    wide_3 = pictures_block_ab65a0;
                    vector_59 = v256_paddd(vector_59, v256_pmovzxbd(vector_76));
                    vector_61 = v256_paddd(
                        vector_61,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)value_126, (Vec128)malloc_thunk_4[value_114], 1),
                                                                         (Vec128)malloc_thunk_4[value_122], 2),
                                                                (Vec128)malloc_thunk_4[LOW_INT32(vector_122.m128d_f64[0])], 3),
                                                       (Vec128)malloc_thunk_4[vector_120.m128i_i32[0]], 4),
                                              (Vec128)malloc_thunk_4[value_120], 5),
                                     (Vec128)malloc_thunk_4[value_119], 6),
                            (Vec128)malloc_thunk_4[vector_121.m128i_i32[0]], 7)));
                    vector_62 = v256_paddd(
                        vector_62,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_70.m128i_i32[0]],
                                                                                  (Vec128)malloc_thunk_4[vector_70.m128i_i32[1]], 1),
                                                                         (Vec128)malloc_thunk_4[vector_70.m128i_i32[2]], 2),
                                                                (Vec128)malloc_thunk_4[vector_70.m128i_i32[3]], 3),
                                                       (Vec128)malloc_thunk_4[value_123], 4),
                                              (Vec128)malloc_thunk_4[value_124], 5),
                                     (Vec128)malloc_thunk_4[value_125], 6),
                            (Vec128)malloc_thunk_4[(int)value_113], 7)));
                    value_127 = value_108 + 29;
                    value_128 = value_108 + 30;
                    vector_77 = v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_73.m128i_i32[0]],
                                                           (Vec128)malloc_thunk_4[vector_73.m128i_i32[1]], 1),
                                                  (Vec128)malloc_thunk_4[vector_73.m128i_i32[2]], 2),
                                         (Vec128)malloc_thunk_4[vector_73.m128i_i32[3]], 3);
                    value_129 = value_108 + 31;
                    value_108 += 32;
                    if (value_127 >= (int)value_176)
                        value_127 = value_176;
                    value_130 = value_103 + 4 * value_127;
                    if (value_128 >= (int)value_176)
                        value_128 = value_176;
                    if (value_129 >= (int)value_176)
                        value_129 = value_176;
                    vector_78 = v_pinsrb(v_pinsrb(v_pinsrb(vector_77, (Vec128)malloc_thunk_4[value_130], 4),
                                                  (Vec128)malloc_thunk_4[4 * value_128 + (int)value_103], 5),
                                         (Vec128)malloc_thunk_4[4 * value_129 + (int)value_103], 6);
                    value_131 = value_176;
                    if (value_108 < (int)value_176)
                        value_131 = value_108;
                    vector_63 = v256_paddd(vector_63,
                                           v256_pmovzxbd(v_pinsrb(vector_78, (Vec128)malloc_thunk_4[4 * value_131 + (int)value_103], 7)));
                } while ((uint32)value_165 != value_108);
                value_40 = value_181;
                vector_79 = v256_paddd(vector_63, v256_paddd(vector_62, v256_paddd(vector_61, vector_59)));
                vector_80 = v_paddd(*(Vec128 *)vector_79.m256i_i8, *(Vec128 *)&vector_79.m256i_u64[2]);
                vector_81 = v_paddd(vector_80, v_pshufd(vector_80, 238));
                value_105 = v_paddd(vector_81, v_pshufd(vector_81, 85)).m128i_u32[0];
                if ((uint32)value_181 != (uint32)value_165)
                    break;
                wide_4 = pictures_block_ab9150;
                wide_5 = pictures_block_ab58f0;
                value_37 = value_176;
            LABEL_145:
                value_140 = value_40;
                value_141 = n;
                value_142 = (uint32)text_7;
                if ((int)value_173 > 0) {
                    pointer_10 = (uint8 *)wide_20;
                    value_143 = value_178;
                    value_144 = value_175;
                    value_145 = (int)pointer_14;
                    do {
                        *pointer_10 = value_105 / value_142;
                        value_146 = value_37;
                        if (value_143 < value_37)
                            value_146 = value_143;
                        ++value_143;
                        pointer_10 += value_141;
                        value_147 = value_105 + malloc_thunk_4[4 * value_146 + (int)value_103];
                        value_148 = value_145 & ~(value_145 >> 31);
                        ++value_145;
                        --value_144;
                        value_105 = value_147 - malloc_thunk_4[value_103 + (uint32)(4 * value_148)];
                    } while (value_144);
                }
                *(uint64 *)&wide_20 = wide_20 + 1;
                value_38 = value_178;
                value_36 = wide_22;
                value_95 = (int)pointer_15;
                ++value_103;
                value_40 = value_140;
                if (value_103 == 4) {
                    ++pointer_16;
                    value_33 = value_177;
                    value_96 = value_155 + 1;
                    if (value_155 + 1 == value_170)
                        goto LABEL_59;
                    goto LABEL_106;
                }
            }
            wide_4 = pictures_block_ab9150;
            wide_5 = pictures_block_ab58f0;
            value_106 = wide_21;
            value_104 = value_164;
            value_38 = value_178;
            value_37 = value_176;
            value_95 = (int)pointer_15;
            value_107 = value_165;
            if ((value_181 & 0x18) != 0) {
            LABEL_131:
                *(uint128 *)vector_82.m256i_i8 = value_105;
                vector_82.m256i_i64[2] = 0;
                vector_82.m256i_i64[3] = 0;
                vector_83.m128i_i32[0] = value_106;
                vector_83.m128i_i32[1] = value_106;
                vector_83.m128i_i32[2] = value_106;
                vector_83.m128i_i32[3] = value_106;
                do {
                    LOW32(wide_13) = value_107;
                    value_132 = value_107 + 5;
                    value_133 = value_107 + 6;
                    value_134 = value_107 + 7;
                    value_107 += 8;
                    value_135 = value_37;
                    if (value_132 >= value_37)
                        value_132 = value_37;
                    DWORD1(wide_13) = wide_13;
                    DWORD2(wide_13) = wide_13;
                    HIGH32(wide_13) = wide_13;
                    value_136 = value_103 + 4 * value_132;
                    if (value_133 >= value_37)
                        value_133 = value_37;
                    value_137 = value_103 + 4 * value_133;
                    if (value_134 >= value_37)
                        value_134 = value_37;
                    vector_84 = v_pminsd((Vec128)(wide_1 | wide_13), vector_23);
                    value_138 = value_103 + 4 * value_134;
                    if (value_107 < value_37)
                        value_135 = value_107;
                    vector_85 = v_paddd(v_pslld(vector_84, 2), vector_83);
                    vector_82 = v256_paddd(
                        vector_82,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_85.m128i_i32[0]],
                                                                                  (Vec128)malloc_thunk_4[vector_85.m128i_i32[1]], 1),
                                                                         (Vec128)malloc_thunk_4[vector_85.m128i_i32[2]], 2),
                                                                (Vec128)malloc_thunk_4[vector_85.m128i_i32[3]], 3),
                                                       (Vec128)malloc_thunk_4[value_136], 4),
                                              (Vec128)malloc_thunk_4[value_137], 5),
                                     (Vec128)malloc_thunk_4[value_138], 6),
                            (Vec128)malloc_thunk_4[4 * value_135 + (int)value_103], 7)));
                } while (value_95 != value_107);
                value_104 = value_168;
                value_40 = value_181;
                value_38 = value_178;
                vector_86 = v_paddd(*(Vec128 *)vector_82.m256i_i8, *(Vec128 *)&vector_82.m256i_u64[2]);
                vector_87 = v_paddd(vector_86, v_pshufd(vector_86, 238));
                value_105 = v_paddd(vector_87, v_pshufd(vector_87, 85)).m128i_u32[0];
                if ((uint32)value_181 == value_95)
                    goto LABEL_145;
            }
            do {
            LABEL_142:
                value_139 = value_37;
                if (value_104 < value_37)
                    value_139 = value_104;
                ++value_104;
                value_105 += malloc_thunk_4[4 * value_139 + (int)value_103];
            } while (value_38 != value_104);
            goto LABEL_145;
        }
    LABEL_152:
        value_149 = value_160;
        result = 1;
        if (value_160) {
            if (value_160 < 4) {
                pointer_11 = pointer_17;
                value_150 = 0;
                do {
                LABEL_166:
                    value_153 = HIGH8(pointer_11[value_150]);
                    LOW8(pointer_17[value_150]) =
                        (uint16)(154 * LOW8(pointer_11[value_150]) + 102 * ((uint16)(value_153 * BYTE2(value_184)) / 0xFFu)) >> 8;
                    pointer_12 = pointer_17;
                    BYTE1(pointer_17[value_150]) =
                        (uint16)(154 * BYTE1(pointer_17[value_150]) + 102 * ((uint16)(value_153 * BYTE1(value_184)) / 0xFFu)) >> 8;
                    value_154 = BYTE2(pointer_12[value_150]);
                    pointer_11 = pointer_17;
                    BYTE2(pointer_17[value_150++]) =
                        (uint16)(154 * value_154 + 102 * ((uint16)((uint8)value_184 * value_153) / 0xFFu)) >> 8;
                LABEL_167:;
                } while (value_149 != value_150);
                return result;
            }
            pointer_11 = pointer_17;
            vector_88.m128i_i32[0] = BYTE2(value_184);
            vector_89.m128i_i32[0] = BYTE1(value_184);
            vector_90.m128i_i32[0] = (uint8)value_184;
            if (value_160 >= 0x10) {
                *(uint128 *)vector_91.m256i_i8 = block_ab6580;
                vector_91.m256i_i64[2] = 0;
                vector_91.m256i_i64[3] = 0;
                wide_22 = BYTE2(value_184);
                vector_92.m256i_i32[0] = BYTE2(value_184);
                vector_92.m256i_i32[1] = BYTE2(value_184);
                vector_92.m256i_i32[2] = BYTE2(value_184);
                vector_92.m256i_i32[3] = BYTE2(value_184);
                vector_92.m256i_i32[4] = BYTE2(value_184);
                vector_92.m256i_i32[5] = BYTE2(value_184);
                vector_92.m256i_i32[6] = BYTE2(value_184);
                vector_92.m256i_i32[7] = BYTE2(value_184);
                vector_122 = (Vec128)BYTE1(value_184);
                vector_93.m256i_i32[0] = BYTE1(value_184);
                vector_93.m256i_i32[1] = BYTE1(value_184);
                vector_93.m256i_i32[2] = BYTE1(value_184);
                vector_93.m256i_i32[3] = BYTE1(value_184);
                vector_93.m256i_i32[4] = BYTE1(value_184);
                vector_93.m256i_i32[5] = BYTE1(value_184);
                vector_93.m256i_i32[6] = BYTE1(value_184);
                vector_93.m256i_i32[7] = BYTE1(value_184);
                vector_94.m256i_i32[0] = (uint8)value_184;
                vector_94.m256i_i32[1] = (uint8)value_184;
                vector_94.m256i_i32[2] = (uint8)value_184;
                vector_94.m256i_i32[3] = (uint8)value_184;
                vector_94.m256i_i32[4] = (uint8)value_184;
                vector_94.m256i_i32[5] = (uint8)value_184;
                vector_94.m256i_i32[6] = (uint8)value_184;
                vector_94.m256i_i32[7] = (uint8)value_184;
                value_151 = 0;
                vector_120 = (Vec128)(uint8)value_184;
                value_150 = value_160 & 0xFFFFFFFFFFFFFFF0LL;
                vector_95 = v256_permq(v256_packusdw(vector_92, vector_92), 216);
                vector_96 = v256_permq(v256_packusdw(vector_93, vector_93), 216);
                vector_97 = v256_permq(v256_packusdw(vector_94, vector_94), 216);
                do {
                    vector_98 = *(Vec256 *)&pointer_11[value_151];
                    vector_99 = *(Vec256 *)&pointer_11[value_151 + 8];
                    vector_100 = v256_pshufb(vector_98, (Vec256)pictures_block_ae9340);
                    vector_101 = v_pblendd(v_punpckldq(*(Vec128 *)vector_100.m256i_i8, *(Vec128 *)&vector_100.m256i_u64[2]),
                                           AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae9340))), 12);
                    vector_102 = v256_pshufb(vector_98, (Vec256)pictures_block_ae9fe0);
                    vector_103 = v256_pshufb(vector_98, (Vec256)pictures_block_ae7f00);
                    vector_104 = v256_pshufb(vector_98, (Vec256)pictures_block_ae8da0);
                    vector_105 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_103.m256i_i8, *(Vec128 *)&vector_103.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae7f00))), 12));
                    vector_106 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_95, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40, v256_pmovzxbw(vector_101)));
                    wide_14 = *(uint128 *)vector_106.m256i_i8;
                    LOW8(pointer_11[value_151]) = BYTE1(wide_14);
                    LOW8(pointer_11[value_151 + 1]) = BYTE3(wide_14);
                    LOW8(pointer_11[value_151 + 2]) = BYTE5(wide_14);
                    LOW8(pointer_11[value_151 + 3]) = BYTE7(wide_14);
                    LOW8(pointer_11[value_151 + 4]) = BYTE9(wide_14);
                    LOW8(pointer_11[value_151 + 5]) = BYTE11(wide_14);
                    LOW8(pointer_11[value_151 + 6]) = BYTE13(wide_14);
                    LOW8(pointer_11[value_151 + 7]) = HIGH8(wide_14);
                    wide_15 = *(uint128 *)&vector_106.m256i_u64[2];
                    LOW8(pointer_11[value_151 + 8]) = BYTE1(wide_15);
                    LOW8(pointer_11[value_151 + 9]) = BYTE3(wide_15);
                    LOW8(pointer_11[value_151 + 10]) = BYTE5(wide_15);
                    LOW8(pointer_11[value_151 + 11]) = BYTE7(wide_15);
                    LOW8(pointer_11[value_151 + 12]) = BYTE9(wide_15);
                    LOW8(pointer_11[value_151 + 13]) = BYTE11(wide_15);
                    LOW8(pointer_11[value_151 + 14]) = BYTE13(wide_15);
                    LOW8(pointer_11[value_151 + 15]) = HIGH8(wide_15);
                    vector_107 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_96, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40,
                                    v256_pmovzxbw(v_pblendd(
                                        v_punpckldq(*(Vec128 *)vector_102.m256i_i8, *(Vec128 *)&vector_102.m256i_u64[2]),
                                        AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae9fe0))), 12))));
                    wide_16 = *(uint128 *)vector_107.m256i_i8;
                    BYTE1(pointer_11[value_151]) = BYTE1(wide_16);
                    BYTE1(pointer_11[value_151 + 1]) = BYTE3(wide_16);
                    BYTE1(pointer_11[value_151 + 2]) = BYTE5(wide_16);
                    BYTE1(pointer_11[value_151 + 3]) = BYTE7(wide_16);
                    BYTE1(pointer_11[value_151 + 4]) = BYTE9(wide_16);
                    BYTE1(pointer_11[value_151 + 5]) = BYTE11(wide_16);
                    BYTE1(pointer_11[value_151 + 6]) = BYTE13(wide_16);
                    BYTE1(pointer_11[value_151 + 7]) = HIGH8(wide_16);
                    wide_17 = *(uint128 *)&vector_107.m256i_u64[2];
                    BYTE1(pointer_11[value_151 + 8]) = BYTE1(wide_17);
                    BYTE1(pointer_11[value_151 + 9]) = BYTE3(wide_17);
                    BYTE1(pointer_11[value_151 + 10]) = BYTE5(wide_17);
                    BYTE1(pointer_11[value_151 + 11]) = BYTE7(wide_17);
                    BYTE1(pointer_11[value_151 + 12]) = BYTE9(wide_17);
                    BYTE1(pointer_11[value_151 + 13]) = BYTE11(wide_17);
                    BYTE1(pointer_11[value_151 + 14]) = BYTE13(wide_17);
                    BYTE1(pointer_11[value_151 + 15]) = HIGH8(wide_17);
                    vector_108 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_97, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40,
                                    v256_pmovzxbw(v_pblendd(
                                        v_punpckldq(*(Vec128 *)vector_104.m256i_i8, *(Vec128 *)&vector_104.m256i_u64[2]),
                                        AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae8da0))), 12))));
                    wide_18 = *(uint128 *)vector_108.m256i_i8;
                    BYTE2(pointer_11[value_151]) = BYTE1(wide_18);
                    BYTE2(pointer_11[value_151 + 1]) = BYTE3(wide_18);
                    BYTE2(pointer_11[value_151 + 2]) = BYTE5(wide_18);
                    BYTE2(pointer_11[value_151 + 3]) = BYTE7(wide_18);
                    BYTE2(pointer_11[value_151 + 4]) = BYTE9(wide_18);
                    BYTE2(pointer_11[value_151 + 5]) = BYTE11(wide_18);
                    BYTE2(pointer_11[value_151 + 6]) = BYTE13(wide_18);
                    BYTE2(pointer_11[value_151 + 7]) = HIGH8(wide_18);
                    wide_19 = *(uint128 *)&vector_108.m256i_u64[2];
                    BYTE2(pointer_11[value_151 + 8]) = BYTE1(wide_19);
                    BYTE2(pointer_11[value_151 + 9]) = BYTE3(wide_19);
                    BYTE2(pointer_11[value_151 + 10]) = BYTE5(wide_19);
                    BYTE2(pointer_11[value_151 + 11]) = BYTE7(wide_19);
                    BYTE2(pointer_11[value_151 + 12]) = BYTE9(wide_19);
                    BYTE2(pointer_11[value_151 + 13]) = BYTE11(wide_19);
                    BYTE2(pointer_11[value_151 + 14]) = BYTE13(wide_19);
                    BYTE2(pointer_11[value_151 + 15]) = HIGH8(wide_19);
                    value_151 += 16;
                } while (value_150 != value_151);
                if (value_149 == value_150)
                    return result;
                vector_88.m128i_i32[0] = wide_22;
                vector_89.m128i_i32[0] = LOW32(vector_122.m128d_f64[0]);
                vector_90.m128i_i32[0] = vector_120.m128i_i32[0];
                if ((value_149 & 0xC) == 0)
                    goto LABEL_166;
            } else {
                value_150 = 0;
            }
            value_152 = value_150;
            vector_88.m128i_i32[1] = vector_88.m128i_i32[0];
            vector_88.m128i_i32[2] = vector_88.m128i_i32[0];
            vector_88.m128i_i32[3] = vector_88.m128i_i32[0];
            vector_89.m128i_i32[1] = vector_89.m128i_i32[0];
            vector_89.m128i_i32[2] = vector_89.m128i_i32[0];
            vector_89.m128i_i32[3] = vector_89.m128i_i32[0];
            vector_90.m128i_i32[1] = vector_90.m128i_i32[0];
            vector_90.m128i_i32[2] = vector_90.m128i_i32[0];
            vector_90.m128i_i32[3] = vector_90.m128i_i32[0];
            value_150 = value_149 & 0xFFFFFFFFFFFFFFFCLL;
            do {
                vector_109 = *(Vec128 *)&pointer_11[value_152];
                vector_110 = v_psrld(vector_109, 24);
                vector_111 = v_pmaddwd(vector_110, vector_88);
                vector_112 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_111, vector_111), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab88a0), (Vec128)pictures_block_ab9350));
                LOW8(pointer_11[value_152]) = vector_112.m128i_i8[1];
                LOW8(pointer_11[value_152 + 1]) = vector_112.m128i_i8[3];
                LOW8(pointer_11[value_152 + 2]) = vector_112.m128i_i8[5];
                LOW8(pointer_11[value_152 + 3]) = vector_112.m128i_i8[7];
                vector_113 = v_pmaddwd(vector_110, vector_89);
                vector_114 = v_pmaddwd(vector_110, vector_90);
                vector_115 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_113, vector_113), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab8d90), (Vec128)pictures_block_ab9350));
                vector_116 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_114, vector_114), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab7490), (Vec128)pictures_block_ab9350));
                BYTE1(pointer_11[value_152]) = vector_115.m128i_i8[1];
                BYTE1(pointer_11[value_152 + 1]) = vector_115.m128i_i8[3];
                BYTE1(pointer_11[value_152 + 2]) = vector_115.m128i_i8[5];
                BYTE1(pointer_11[value_152 + 3]) = vector_115.m128i_i8[7];
                BYTE2(pointer_11[value_152]) = vector_116.m128i_i8[1];
                BYTE2(pointer_11[value_152 + 1]) = vector_116.m128i_i8[3];
                BYTE2(pointer_11[value_152 + 2]) = vector_116.m128i_i8[5];
                BYTE2(pointer_11[value_152 + 3]) = vector_116.m128i_i8[7];
                value_152 += 4LL;
            } while (value_150 != value_152);
            goto LABEL_167;
        }
    }
    return result;
}

// Computes the filter weights for one resize direction.
int64 build_resize_filter(int64 arg_1, int arg_2, int arg_3, double amount_1, double amount_2) {
    int value_1, value_2, value_5, value_6, value_13, value_14, value_18;
    uint64 value_3, value_7;
    int64 result, value_4, value_8, value_11, value_12, value_16, value_17, value_19;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_10, amount_11;
    Vec256 vector_1, vector_5, vector_6, vector_10, vector_15;
    Vec128 vector_2, vector_3, vector_4;
    bool value_9, value_10;
    float amount_8, amount_9;
    uint32 value_15, value_20;
    Vec256 vector_7;
    Vec128 vector_8;
    Vec256 vector_9, vector_16;
    Vec128 vector_11, vector_12, vector_13, vector_14;
    char *malloc_thunk_2;
    float *malloc_thunk_3;

    value_1 = arg_3;
    amount_10 = amount_2 / (double)arg_2;
    amount_11 = max_double(amount_10, 1.0);
    value_2 = (int)(amount_11 + amount_11) + 2;
    value_18 = (int)(amount_11 + amount_11);
    *(uint32 *)arg_1 = value_2;
    AT(uint32, arg_1, 4) = arg_3;
    AT(uint32, arg_1, 8) = 0;
    value_20 = value_2;
    value_3 = 4 * arg_2 * (int64)value_2;
    malloc_thunk_2 = (char *)malloc_thunk(value_3);
    AT(uint64, arg_1, 16) = malloc_thunk_2;
    malloc_thunk_3 = (float *)malloc_thunk(value_3);
    AT(uint64, arg_1, 24) = malloc_thunk_3;
    result = 0;
    if (malloc_thunk_2) {
        if (malloc_thunk_3) {
            result = 1;
            if (arg_2 > 0) {
                amount_3 = amount_1;
                amount_4 = amount_2 / (double)arg_2;
                amount_5 = amount_11;
                value_4 = (uint32)arg_2;
                value_5 = value_1 - 1;
                *(uint128 *)vector_1.m256i_i8 = 0u;
                vector_1.m256i_i64[2] = 0;
                vector_1.m256i_i64[3] = 0;
                value_6 = 0;
                value_7 = 0;
                value_19 = (uint32)arg_2;
                value_8 = 4LL * value_18 + 8;
                while (1) {
                    vector_2 = v_subpd((Vec128)v_punpckldq((Vec128)value_7, (Vec128)0x4530000043300000uLL), (Vec128)block_ab58e0);
                    vector_3 = v_shufpd(vector_2, vector_2, 1);
                    amount_6 = amount_4 * (vector_3.m128d_f64[0] + vector_2.m128d_f64[0] + 0.5) + amount_3 + -0.5;
                    if (value_18 < -1)
                        goto LABEL_6;
                    vector_4.m128d_f64[1] = vector_3.m128d_f64[1];
                    vector_4.m128d_f64[0] = amount_6 - amount_5;
                    amount_7 = v_roundsd(vector_4, vector_4, 11).m128d_f64[0];
                    value_9 = amount_7 < amount_6 - amount_5;
                    value_10 = amount_7 == amount_6 - amount_5;
                    *(double *)&value_11 = 0.0;
                    value_12 = 0;
                    value_13 = (int)(amount_6 - amount_5) - (!value_9 && !value_10) + 1;
                    do {
                        value_14 = value_6;
                        value_6 = value_13 + value_12;
                        if (value_13 + (int)value_12 >= value_5)
                            value_6 = value_5;
                        if (value_12 + value_13 < 0)
                            value_6 = 0;
                        *(uint32 *)&malloc_thunk_2[4 * value_12] = value_6;
                        if (value_6 < value_1)
                            value_1 = value_6;
                        if (value_6 <= value_14)
                            value_6 = value_14;
                        amount_8 = max_double(1.0 - max_double(-(((double)(value_13 + (int)value_12) - amount_6) / amount_5),
                                                               ((double)(value_13 + (int)value_12) - amount_6) / amount_5),
                                              0.0);
                        malloc_thunk_3[value_12++] = amount_8;
                        *(double *)&value_11 = *(double *)&value_11 + amount_8;
                    } while (value_20 != value_12);
                    value_15 = arg_1;
                    AT(uint32, arg_1, 4) = value_1;
                    AT(uint32, arg_1, 8) = value_6;
                    if (value_20 >= 8) {
                        vector_5 = (Vec256)pictures_block_aeb800;
                        vector_6 = (Vec256)pictures_block_aed720;
                        value_4 = value_19;
                        *(uint64 *)&vector_7.m256d_f64[0] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[1] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[2] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[3] = value_11;
                        LOW8(value_15) = *(double *)&value_11 > 0.0;
                        vector_8 = (Vec128)value_15;
                        value_17 = 0;
                        vector_9 = (Vec256)v256_pslld(v256_pmovzxwd(v_pbroadcastb(vector_8)), 31);
                        do {
                            if (*(double *)&value_11 <= 0.0) {
                                vector_10 =
                                    v256_permq(v256_packssdw(v256_pcmpeqq(vector_5, vector_1), v256_pcmpeqq(vector_6, vector_1)), 216);
                                vector_13.m128_u64[0] = vector_10.m256i_i64[0] & 0x3F8000003F800000LL;
                                vector_13.m128_u64[1] = vector_10.m256i_i64[1] & 0x3F8000003F800000LL;
                                vector_14.m128_u64[0] = vector_10.m256i_i64[2] & 0x3F8000003F800000LL;
                                vector_14.m128_u64[1] = vector_10.m256i_i64[3] & 0x3F8000003F800000LL;
                                vector_11 = vector_13;
                                vector_12 = vector_14;
                            } else {
                                vector_16 = v256_maskmovps(vector_9, *(Vec256 *)&malloc_thunk_3[value_17]);
                                vector_11 = v256_cvtpd2ps((Vec256)v256_divpd(v256_cvtps2pd(*(Vec128 *)vector_16.m256_f32), vector_7));
                                vector_12 = v256_cvtpd2ps((Vec256)v256_divpd(v256_cvtps2pd(*(Vec128 *)&vector_16.m256_f32[4]), vector_7));
                            }
                            vector_15.m256i_i64[0] = 8;
                            vector_15.m256i_i64[1] = 8;
                            vector_15.m256i_i64[2] = 8;
                            vector_15.m256i_i64[3] = 8;
                            *(Vec128 *)&malloc_thunk_3[value_17] = vector_11;
                            *(Vec128 *)&malloc_thunk_3[value_17 + 4] = vector_12;
                            value_17 += 8;
                            vector_5 = v256_paddq(vector_5, vector_15);
                            vector_6 = v256_paddq(vector_6, vector_15);
                        } while (8LL * (value_20 >> 3) != value_17);
                        amount_3 = amount_1;
                        amount_4 = amount_10;
                        amount_5 = amount_11;
                        value_16 = value_20 & 0xFFFFFFF8;
                        if ((value_20 & 0xFFFFFFF8) == value_20)
                            goto LABEL_5;
                    } else {
                        value_4 = value_19;
                        value_16 = 0;
                    }
                    do {
                        if (*(double *)&value_11 > 0.0) {
                            amount_9 = malloc_thunk_3[value_16] / *(double *)&value_11;
                        } else {
                            amount_9 = 1.0;
                            if (value_16)
                                amount_9 = 0.0;
                        }
                        malloc_thunk_3[value_16++] = amount_9;
                    } while (value_20 != value_16);
                LABEL_5:
                    value_8 = 4LL * value_18 + 8;
                LABEL_6:
                    ++value_7;
                    malloc_thunk_3 = (float *)((char *)malloc_thunk_3 + value_8);
                    malloc_thunk_2 += value_8;
                    if (value_7 == value_4)
                        return 1;
                }
            }
        }
    }
    return result;
}

// Shrinks an RGB image to RGBA by averaging source pixels.
void downscale_image(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    Vec128 vector_1, vector_2, vector_3;
    int64 value_1, value_2, value_3, value_7, value_8, value_11, value_12, value_13, value_16, value_17, value_20;
    int value_4, value_5, value_6, value_9, value_10, value_14;
    uint32 value_15, value_21;
    uint64 value_18, value_19, value_22, value_23;
    int64 value_24;
    int128 wide_1;
    int128 wide_2; // rcx OVERLAPPED
    uint64 value_25;
    int64 value_26;
    int64 value_27;
    int64 value_28;
    int64 value_29;
    int64 value_30;
    Vec256 vector_4;
    Vec256 vector_5;
    Vec256 vector_6;
    Vec256 vector_7;
    Vec256 vector_8;
    Vec256 vector_9;
    int64 value_31; // rcx OVERLAPPED
    uint64 value_32;
    Vec128 vector_10;
    Vec128 vector_11;
    Vec128 vector_12;
    Vec128 vector_13;
    Vec128 vector_14;
    Vec128 vector_15;
    bool value_33;
    Vec256 vector_16;
    Vec128 vector_17;
    Vec128 vector_18;
    Vec256 vector_19;
    Vec128 vector_20;
    Vec128 vector_21;
    Vec256 vector_22;
    Vec128 vector_23;
    Vec128 vector_24;
    Vec128 vector_25;
    Vec128 vector_26;
    Vec128 vector_27;
    int64 value_34;
    uint64 *pointer_1;
    uint64 value_35;
    Vec128 vector_28;
    Vec128 vector_29;
    Vec128 vector_30;
    Vec128 vector_31;
    uint64 value_36;
    int value_37;
    int value_38;
    int value_39;
    int64 value_40;
    int value_41;
    int64 value_42;
    int64 value_43;
    int64 value_44;
    int value_45;
    uint32 value_46;
    uint64 value_47;
    int64 value_48;
    int64 value_49;
    int64 value_50;
    int64 value_51;
    int64 value_52;
    int64 value_53;
    int64 value_54;
    int64 value_55;
    int64 value_56;
    int64 value_57;
    int64 value_58;
    int64 value_59;
    uint64 value_60;
    int64 value_61;
    int value_62;

    if (arg_5 > 0) {
        vector_1 = (Vec128)pictures_block_ab6370;
        vector_2 = (Vec128)pictures_block_ab78e0;
        vector_3 = (Vec128)pictures_block_ab5f50;
        value_1 = arg_1;
        value_2 = 3LL * arg_2;
        value_50 = arg_1 + 3;
        value_58 = -3LL * arg_2;
        value_49 = -3 - arg_1;
        value_3 = 0;
        while (1) {
            value_42 = value_3;
            value_4 = (int)value_3 * arg_3 / arg_5;
            value_48 = value_3 + 1;
            value_5 = arg_3 * ((int)value_3 + 1) / arg_5;
            value_6 = value_4 + 1;
            if (value_5 > value_4 + 1)
                value_6 = value_5;
            value_41 = value_6;
            if (arg_4 > 0)
                break;
        LABEL_3:
            value_3 = value_48;
            if (value_48 == arg_5)
                return;
        }
        value_7 = 0;
        value_52 = value_4;
        value_45 = value_6 - value_4;
        value_43 = (uint32)arg_4 * value_42;
        value_51 = value_4 * (int64)arg_2;
    LABEL_9:
        value_54 = value_7;
        value_9 = (int)value_7 * arg_2 / arg_4;
        value_53 = value_7 + 1;
        value_10 = value_9 + 1;
        value_11 = value_9;
        value_12 = value_52;
        value_57 = value_9;
        if (arg_2 * ((int)value_7 + 1) / arg_4 > value_9 + 1)
            value_10 = arg_2 * ((int)value_7 + 1) / arg_4;
        value_13 = 0;
        value_14 = value_10 - value_9;
        value_15 = 0;
        value_62 = value_14;
        value_46 = value_45 * value_14;
        value_55 = 3 * value_14;
        value_16 = 3 * (value_11 + value_51);
        value_17 = value_16 + value_1;
        value_18 = value_50 + value_16;
        value_19 = value_16 + value_1 + value_55;
        value_61 = value_16 + value_1;
        value_59 = value_50 + value_16;
        value_20 = value_49 - value_16;
        value_21 = 0;
        value_60 = value_19;
        value_44 = value_20;
        while (1) {
            value_22 = value_18;
            if (value_19 > value_18)
                value_22 = value_19;
            value_23 = value_59 + value_13 * value_2;
            if (value_13 * value_2 + value_60 > value_23)
                value_23 = value_13 * value_2 + value_60;
            value_24 = value_13 * value_58 - value_61 + value_23 != 3;
            wide_1 = value_13 * value_58 - value_61 + value_23 - 3 - value_24;
            wide_2 = *((uint64 *)&wide_1 + 1);
            *(uint64 *)&wide_2 = (*(int128 *)((char *)&wide_2 - 8) * (uint128) * ((uint64 *)&wide_1 + 1)) >> 64;
            if (value_62 > 0) {
                value_25 = value_24 + ((uint64)wide_2 >> 1) + 1;
                value_26 = value_1 + 3 * (value_57 + arg_2 * value_12);
                if (value_25 < 4) {
                    *(uint64 *)&wide_2 = value_1 + 3 * (value_57 + arg_2 * value_12);
                    goto LABEL_22;
                }
                value_27 = value_24;
                value_28 = value_24 + 1;
                value_47 = value_25;
                value_29 = -value_27;
                value_56 = value_29;
                if (value_25 < 0x10) {
                    value_30 = 0;
                    goto LABEL_29;
                }
                *(uint128 *)vector_4.m256i_i8 = value_21;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                *(uint128 *)vector_5.m256i_i8 = value_15;
                vector_5.m256i_i64[2] = 0;
                vector_5.m256i_i64[3] = 0;
                *(uint128 *)vector_6.m256i_i8 = DWORD2(wide_2);
                vector_6.m256i_i64[2] = 0;
                vector_6.m256i_i64[3] = 0;
                *(uint128 *)vector_7.m256i_i8 = 0u;
                vector_7.m256i_i64[2] = 0;
                vector_7.m256i_i64[3] = 0;
                *(uint128 *)vector_8.m256i_i8 = 0u;
                vector_8.m256i_i64[2] = 0;
                vector_8.m256i_i64[3] = 0;
                *(uint128 *)vector_9.m256i_i8 = 0u;
                vector_9.m256i_i64[2] = 0;
                vector_9.m256i_i64[3] = 0;
                value_30 = value_25 & 0x7FFFFFFFFFFFFFF0LL;
                *(uint128 *)(&value_31 - 1) = value_29 + value_22 + value_44;
                value_32 = value_28 & 0xFFFFFFFFFFFFFFF0LL;
                do {
                    vector_10 = (Vec128)AT(uint64, value_31, 16);
                    vector_11 = AT(Vec128, value_31, 24);
                    vector_12 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x80800F0C09060300LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x502808080808080uLL)));
                    vector_13 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x8080800D0A070401LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x603008080808080uLL)));
                    vector_14 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x8080800E0B080502LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x704018080808080uLL)));
                    vector_15 = (Vec128)AT(uint64, value_31, 40);
                    value_31 += 48;
                    value_33 = value_32 == 16;
                    value_32 -= 16LL;
                    vector_4 = v256_paddd(vector_4, v256_pmovzxbd(vector_12));
                    vector_9 = v256_paddd(
                        vector_9, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x502808080808080uLL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x80800F0C09060300LL)))));
                    vector_8 = v256_paddd(
                        vector_8, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x603008080808080uLL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x8080800D0A070401LL)))));
                    vector_7 = v256_paddd(
                        vector_7, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x8080800E0B080502LL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x704018080808080uLL)))));
                    vector_6 = v256_paddd(vector_6, v256_pmovzxbd(vector_13));
                    vector_5 = v256_paddd(vector_5, v256_pmovzxbd(vector_14));
                } while (!value_33);
                vector_16 = v256_paddd(vector_7, vector_5);
                value_25 = value_47;
                vector_17 = v_paddd(*(Vec128 *)vector_16.m256i_i8, *(Vec128 *)&vector_16.m256i_u64[2]);
                vector_18 = v_paddd(vector_17, v_pshufd(vector_17, 238));
                value_15 = v_paddd(vector_18, v_pshufd(vector_18, 85)).m128i_u32[0];
                vector_19 = v256_paddd(vector_8, vector_6);
                vector_20 = v_paddd(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2]);
                vector_21 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                DWORD2(wide_2) = v_paddd(vector_21, v_pshufd(vector_21, 85)).m128i_u32[0];
                vector_22 = v256_paddd(vector_9, vector_4);
                vector_23 = v_paddd(*(Vec128 *)vector_22.m256i_i8, *(Vec128 *)&vector_22.m256i_u64[2]);
                vector_24 = v_paddd(vector_23, v_pshufd(vector_23, 238));
                value_21 = v_paddd(vector_24, v_pshufd(vector_24, 85)).m128i_u32[0];
                if (value_47 != value_30) {
                    vector_1 = (Vec128)pictures_block_ab6370;
                    vector_2 = (Vec128)pictures_block_ab78e0;
                    vector_3 = (Vec128)pictures_block_ab5f50;
                    if ((value_47 & 0xC) != 0) {
                    LABEL_29:
                        vector_25 = (Vec128)value_21;
                        vector_26 = (Vec128)value_15;
                        vector_27 = (Vec128)DWORD2(wide_2);
                        value_34 = value_25 & 0x7FFFFFFFFFFFFFFCLL;
                        *(int128 *)((char *)&wide_2 - 8) = value_56 + value_44 + value_22;
                        pointer_1 = (uint64 *)(value_17 + 3 * value_30);
                        value_35 = value_30 - (value_28 & 0xFFFFFFFFFFFFFFFCLL);
                        do {
                            vector_28 = (Vec128)*pointer_1;
                            vector_28.m128i_i32[2] = *((uint32 *)pointer_1 + 2);
                            pointer_1 = (uint64 *)((char *)pointer_1 + 12);
                            value_33 = value_35 == -4;
                            value_35 += 4LL;
                            vector_25 = v_paddd(vector_25, v_pshufb(vector_28, vector_1));
                            vector_27 = v_paddd(vector_27, v_pshufb(vector_28, vector_2));
                            vector_26 = v_paddd(vector_26, v_pshufb(vector_28, vector_3));
                        } while (!value_33);
                        value_1 = arg_1;
                        vector_29 = v_paddd(vector_26, v_pshufd(vector_26, 238));
                        value_15 = v_paddd(vector_29, v_pshufd(vector_29, 85)).m128i_u32[0];
                        vector_30 = v_paddd(vector_27, v_pshufd(vector_27, 238));
                        DWORD2(wide_2) = v_paddd(vector_30, v_pshufd(vector_30, 85)).m128i_u32[0];
                        vector_31 = v_paddd(vector_25, v_pshufd(vector_25, 238));
                        value_21 = v_paddd(vector_31, v_pshufd(vector_31, 85)).m128i_u32[0];
                        value_33 = value_47 == value_34;
                        value_2 = 3LL * arg_2;
                        if (value_33)
                            goto LABEL_14;
                        goto LABEL_32;
                    }
                    value_40 = 3 * value_30;
                    value_1 = arg_1;
                    *(uint64 *)&wide_2 = value_26 + value_40;
                LABEL_22:
                    value_2 = 3LL * arg_2;
                LABEL_32:
                    value_36 = value_55 + value_26;
                    do {
                        value_37 = *(uint8 *)wide_2;
                        value_38 = AT(uint8, wide_2, 1);
                        value_39 = AT(uint8, wide_2, 2);
                        *(uint64 *)&wide_2 = wide_2 + 3;
                        value_21 += value_37;
                        DWORD2(wide_2) += value_38;
                        value_15 += value_39;
                    } while ((uint64)wide_2 < value_36);
                    goto LABEL_14;
                }
                vector_1 = (Vec128)pictures_block_ab6370;
                vector_2 = (Vec128)pictures_block_ab78e0;
                vector_3 = (Vec128)pictures_block_ab5f50;
                value_1 = arg_1;
            }
            value_2 = 3LL * arg_2;
        LABEL_14:
            value_44 -= value_2;
            ++value_12;
            ++value_13;
            value_19 += value_2;
            value_18 += value_2;
            value_17 += value_2;
            if (value_41 == (uint32)value_12) {
                value_8 = value_43 + value_54;
                *(uint8 *)(arg_6 + 4 * value_8) = value_21 / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 1) = DWORD2(wide_2) / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 2) = value_15 / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 3) = -1;
                value_7 = value_53;
                if (value_53 == arg_4)
                    goto LABEL_3;
                goto LABEL_9;
            }
        }
    }
}

// Probably: adjusts the corner pixels of a square picture, apparently to round them.
int64 round_picture_corners(int64 arg_1, int arg_2) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    int64 result, value_2, value_4;
    int value_1, value_3;
    Vec128 vector_1;

    amount_1 = (float)arg_2;
    amount_2 = (float)arg_2 / 5.0;
    result = (uint32)arg_2;
    value_1 = 0;
    value_2 = 0;
    amount_3 = amount_1 - amount_2;
    do {
        if (value_2 < 0) {
            amount_5 = (float)(((uint64)value_2 >> 1) | value_2 & 1);
            amount_4 = amount_5 + amount_5;
        } else {
            amount_4 = (float)value_2;
        }
        amount_6 = amount_4 + 0.5;
        amount_7 = (float)(amount_2 - amount_4) + -0.5;
        if (amount_2 <= amount_6)
            amount_7 = amount_6 - amount_3;
        value_3 = value_1;
        value_4 = 0;
        do {
            amount_8 = (float)(int)value_4 + 0.5;
            if (amount_2 <= amount_8) {
                amount_9 = 0.0;
                if (amount_8 > amount_3)
                    amount_9 = amount_8 - amount_3;
            } else {
                amount_9 = (float)(amount_2 - (float)(int)value_4) + -0.5;
            }
            if ((amount_6 > amount_3 || amount_2 > amount_6) && amount_9 > 0.0 && amount_7 > 0.0) {
                amount_10 = (float)(amount_9 * amount_9) + (float)(amount_7 * amount_7);
                if (amount_10 > (float)((float)(amount_2 + -1.0) * (float)(amount_2 + -1.0))) {
                    amount_11 = sqrtf(amount_10);
                    vector_1.m128_i32[0] = 0;
                    if (amount_11 >= amount_2 || (vector_1.m128_f32[0] = amount_2 - amount_11, (float)(amount_2 - amount_11) < 1.0)) {
                        vector_1.m128_i32[1] = vector_1.m128_i32[0];
                        vector_1.m128_i32[2] = vector_1.m128_i32[0];
                        vector_1.m128_i32[3] = vector_1.m128_i32[0];
                        *(uint32 *)(arg_1 + (value_3 & 0xFFFFFFFC)) =
                            v_pshufb((Vec128)v_cvttps2dq(v_mulps(
                                         vector_1, v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint32 *)(arg_1 + (value_3 & 0xFFFFFFFC)))))),
                                     (Vec128)0xC080400u)
                                .m128i_u32[0];
                    }
                }
            }
            ++value_4;
            value_3 += 4;
        } while (result != value_4);
        ++value_2;
        value_1 += 4 * result;
    } while (value_2 != result);
    return result;
}

// ============================================================================
//  Covers And Icons
// ============================================================================

// Decodes a received JPEG cover into the icon buffer and logs the result.
int set_airplay_cover_art(int64 arg_1, uint32 arg_2) {
    int decode_jpeg_thumbnail_2, result;
    uint8 value_1;
    uint32 value_2;
    uint8 tp[20];

    clock_gettime(4, tp);
    if (arg_1) {
        value_2 = arg_2;
        decode_jpeg_thumbnail_2 = decode_jpeg_thumbnail(arg_1, arg_2, 0x80u, &pictures_data_53b01c0);
        pthread_mutex_lock(&media_audio_lock);
        if (decode_jpeg_thumbnail_2) {
            value_1 = 0;
        } else {
            memcpy(&data_53c01c0, &pictures_data_53b01c0, 0x10000u);
            value_1 = 1;
        }
    } else {
        pthread_mutex_lock(&media_audio_lock);
        value_1 = 0;
    }
    cover_art_serial += (cover_art_serial == -1) + 1;
    cover_art_size = value_1;
    result = pthread_mutex_unlock(&media_audio_lock);
    if (arg_1) {
        clock_gettime(4, tp);
        return write_airplay_logf("airplay: cover %d bytes -> %s (%d ms)");
    }
    return result;
}

// Finds the cover of a song or folder and decodes it.
int load_song_cover_art(const char *text_1, uint32 arg_1, const char *text_2) {
    int result, decode_picture_to_icon_2, value_2;
    uint8 value_1;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25;
    int128 wide_1;
    int64 value_3;
    uint32 *small_file;
    uint32 *small_file_2;
    uint32 *embedded_cover;
    uint32 *embedded_cover_2;
    int64 tp[7];

    value_2 = 0;
    value_3 = 0;
    memset(&vector_25, 0, sizeof(vector_25));
    memset(&vector_24, 0, sizeof(vector_24));
    memset(&vector_23, 0, sizeof(vector_23));
    memset(&vector_22, 0, sizeof(vector_22));
    memset(&vector_21, 0, sizeof(vector_21));
    memset(&vector_20, 0, sizeof(vector_20));
    memset(&vector_19, 0, sizeof(vector_19));
    memset(&vector_18, 0, sizeof(vector_18));
    memset(&vector_17, 0, sizeof(vector_17));
    memset(&vector_16, 0, sizeof(vector_16));
    memset(&vector_15, 0, sizeof(vector_15));
    memset(&vector_14, 0, sizeof(vector_14));
    memset(&vector_13, 0, sizeof(vector_13));
    wide_1 = 0u;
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
    clock_gettime(4, tp);
    if (!text_1) {
        decode_picture_to_icon_2 = -4;
        goto LABEL_14;
    }
    snprintf((char *)&vector_1, 0x190u, "%s/%s", text_1, text_2);
    if (!(uint32)((int64 (*)())find_cover_image_file)(text_1, arg_1, text_2, &vector_13, 420, 0.0)) {
        decode_picture_to_icon_2 = -4;
        goto LABEL_11;
    }
    result = strcmp((char *)&vector_13, &pictures_byte_54a1410);
    if (!result)
        return result;
    tp[0] = 0;
    small_file = (uint32 *)read_small_file(&vector_13, 0x1000000, tp);
    if (small_file) {
        small_file_2 = small_file;
        decode_picture_to_icon_2 = decode_picture_to_icon(small_file, tp[0], &song_cover_icon);
        free_thunk(small_file_2);
        if (decode_picture_to_icon_2)
            goto LABEL_10;
    LABEL_14:
        value_1 = LOW8(vector_13.m256_f32[0]);
        goto LABEL_15;
    }
    decode_picture_to_icon_2 = -4;
LABEL_10:
    write_airplay_logf("player: cover %s -> %s", LOW_INT8(vector_1.m256_f32[0]));
LABEL_11:
    snprintf((char *)&vector_13, 0x1A4u, "tag:%s", (char *)&vector_1);
    result = strcmp((char *)&vector_13, &pictures_byte_54a1410);
    if (!result)
        return result;
    embedded_cover = (uint32 *)read_embedded_cover(&vector_1, 0x1000000, &value_3);
    if (embedded_cover) {
        embedded_cover_2 = embedded_cover;
        decode_picture_to_icon_2 = decode_picture_to_icon(embedded_cover, value_3, &song_cover_icon);
        free_thunk(embedded_cover_2);
        goto LABEL_14;
    }
    LOW8(vector_13.m256_f32[0]) = 0;
    value_1 = 0;
LABEL_15:
    result = (uint8)pictures_byte_54a1410;
    LOW8(result) = value_1 | pictures_byte_54a1410;
    if (value_1 | (uint8)pictures_byte_54a1410) {
        strcpy(&pictures_byte_54a1410, (char *)&vector_13);
        has_song_cover_art = value_1 != 0 && decode_picture_to_icon_2 == 0;
        if (value_1) {
            clock_gettime(4, tp);
            write_airplay_logf("player: cover %s -> %s (%d ms)", LOW_INT8(vector_1.m256_f32[0]));
        }
        result = (song_cover_art_result == -1) + song_cover_art_result + 1;
        song_cover_art_result = result;
    }
    return result;
}

// Decodes a PNG or JPEG and scales it to a 128 pixel icon.
int64 decode_picture_to_icon(uint32 *small_file, int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    int png_image_begin_read;
    Vec256 vector_1, vector_2, vector_3;
    char *malloc_thunk_2;
    char *malloc_thunk_3;

    if (arg_1 < 9 || *small_file != 1196314761)
        return decode_jpeg_thumbnail(small_file, (uint32)arg_1, 0x80u, arg_2);
    value_1 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    LOW32(vector_1.m256_f32[2]) = 1;
    png_image_begin_read = png_image_begin_read_from_memory(&vector_1, small_file, arg_1);
    result = 0xFFFFFFFFLL;
    if (png_image_begin_read) {
        if (LOW32(vector_1.m256_f32[3]) < 0x801 && LOW32(vector_1.m256_f32[4]) < 0x801 &&
            (malloc_thunk_2 = (char *)malloc_thunk((uint32)(3 * LOW32(vector_1.m256_f32[4]) * LOW32(vector_1.m256_f32[3])))) != 0) {
            malloc_thunk_3 = malloc_thunk_2;
            LOW32(vector_1.m256_f32[5]) = 2;
            if ((uint32)png_image_finish_read(&vector_1, &pictures_data_3480364, malloc_thunk_2, 0, 0)) {
                return scale_to_square_thumbnail(malloc_thunk_3, LOW_INT32(vector_1.m256_f32[3]), LOW_INT32(vector_1.m256_f32[4]), 128,
                                                 arg_2);
            } else {
                free_thunk(malloc_thunk_3);
                return 0xFFFFFFFFLL;
            }
        } else {
            png_image_free((int64 **)&vector_1);
            return 4294967293LL;
        }
    }
    return result;
}

// Decodes a JPEG and scales it to a square icon.
int64 decode_jpeg_thumbnail(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    int value_1, value_2;
    char *decode_jpeg_2;
    uint32 buffer_1[5];

    decode_jpeg_2 = (char *)decode_jpeg(arg_1, arg_2, &value_1, &value_2, buffer_1);
    if (decode_jpeg_2)
        return scale_to_square_thumbnail(decode_jpeg_2, value_1, value_2, arg_3, arg_4);
    else
        return buffer_1[0];
}

// Area averages the centre square of an RGB picture to RGBA of a given size. Careful: this C does not know where
// the original gets ymm0 from; the ELF uses the exact code.
int64 scale_to_square_thumbnail(char *text_1, int arg_1, int arg_2, int arg_3, int64 arg_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec128 vector_1, vector_28, vector_29, vector_30, vector_31;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_13, vector_16, vector_17, vector_32, vector_33;
    int value_1, value_3, value_6, value_9, value_12, value_19, value_21;
    uint64 value_2, n;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16;
    int64 value_4, value_5, value_7, value_8, value_10, value_11, value_13, value_14, value_15, value_16, value_17, value_22, value_23,
        value_24;
    int64 value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_32;
    Vec256 vector_9, vector_10, vector_11, vector_12, vector_14, vector_15, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24, vector_34;
    Vec256 vector_25, vector_26, vector_27;
    char value_18;
    uint32 value_20;
    int32 value_33;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    float *pointer_1;
    char *text_7;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_9);
    value_1 = arg_2;
    if (arg_1 < arg_2)
        value_1 = arg_1;
    value_21 = value_1;
    value_2 = 3LL * arg_3;
    value_22 = arg_3;
    text_2 = (char *)calloc(value_2, 4u);
    text_3 = (char *)calloc(value_2, 4u);
    value_3 = -3;
    if (text_2 != 0 && text_3 != 0) {
        if (arg_3 > 0) {
            vector_2.m128_f32[0] = (float)value_21;
            amount_1 = (float)(int)value_22;
            value_23 = 4 * value_22;
            n = 3 * value_23;
            value_27 = (arg_1 - value_21) / 2;
            value_4 = 0;
            value_32 = (uint32)(3 * arg_3);
            value_28 = arg_1;
            vector_3 = vector_2;
            vector_3.m128_f32[0] = (float)value_21 / amount_1;
            value_30 = (uint32)value_32 & 0xFFFFFFFC;
            value_5 = arg_4;
            value_26 = (uint32)value_32 & 0xFFFFFFE0;
            text_7 = text_1 + 2;
            value_31 = 3LL * arg_1;
            amount_15 = vector_3.m128_f32[0];
            amount_16 = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *(float *)&wide_2 = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_2 + 1) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_2 + 2) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_2 + 3) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *(float *)&wide_3 = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_3 + 1) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_3 + 2) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *((float *)&wide_3 + 3) = vector_3.m128_f32[0] * vector_3.m128_f32[0];
            *(uint128 *)vector_34.m256_f32 = wide_2;
            *(uint128 *)&vector_34.m256_f32[4] = wide_3;
            while (1) {
                value_24 = value_5;
                value_29 = value_4;
                if (value_4 < 0)
                    amount_2 = (float)(((uint64)value_4 >> 1) | value_4 & 1) + (float)(((uint64)value_4 >> 1) | value_4 & 1);
                else
                    amount_2 = (float)value_4;
                amount_3 = vector_3.m128_f32[0] * amount_2;
                vector_4 = vector_3;
                vector_4.m128_f32[0] = amount_3;
                memset(text_2, 0, n);
                value_6 = (int)amount_3;
                vector_3 = (Vec128)LOW32(amount_15);
                if (value_21 > (int)amount_3) {
                    amount_4 = amount_15 + amount_3;
                    amount_5 = v_cvtdq2ps(v_cvttps2dq(vector_4)).m128_f32[0];
                    if ((float)(amount_15 + amount_3) > amount_5) {
                        value_7 = value_6;
                        text_4 = &text_7[3 * value_27 + 3 * value_28 * (value_6 + (int64)((arg_2 - value_21) / 2))];
                        while (1) {
                            value_25 = value_7;
                            *(float *)&value_33 = minf(amount_5 + 1.0, amount_4) - maxf(amount_5, amount_3);
                            memset(text_3, 0, n);
                            vector_3 = (Vec128)LOW32(amount_15);
                            value_8 = 0;
                            do {
                                if (value_8 < 0) {
                                    amount_7 = (float)(((uint64)value_8 >> 1) | value_8 & 1);
                                    amount_6 = amount_7 + amount_7;
                                } else {
                                    amount_6 = (float)value_8;
                                }
                                amount_8 = amount_15 * amount_6;
                                vector_5 = (Vec128)LOW32(amount_15);
                                vector_5.m128_f32[0] = amount_8;
                                value_9 = (int)amount_8;
                                if (value_21 > (int)amount_8) {
                                    amount_9 = amount_15 + amount_8;
                                    amount_10 = v_cvtdq2ps(v_cvttps2dq(vector_5)).m128_f32[0];
                                    if ((float)(amount_15 + amount_8) > amount_10) {
                                        text_5 = text_4;
                                        vector_6 = (Vec128) * (uint64 *)&text_3[12 * value_8];
                                        wide_4 = *(uint32 *)&text_3[12 * value_8 + 8];
                                        value_10 = 3LL * value_9;
                                        value_11 = value_9 + 1LL;
                                        do {
                                            vector_7 = vector_6;
                                            wide_5 = wide_4;
                                            amount_11 = minf(amount_10 + 1.0, amount_9) - maxf(amount_10, amount_8);
                                            vector_8.m128_f32[0] = amount_11;
                                            vector_8.m128_f32[1] = amount_11;
                                            vector_8.m128_f32[2] = amount_11;
                                            vector_8.m128_f32[3] = amount_11;
                                            vector_6 = v_fmadd213ps(
                                                vector_8, v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint16 *)&text_5[value_10 - 2])),
                                                vector_7);
                                            wide_4 = wide_1;
                                            *(float *)&wide_4 = (float)(amount_11 * (float)(uint8)text_5[value_10]) + *(float *)&wide_5;
                                            if (value_11 >= value_21)
                                                break;
                                            value_12 = value_11;
                                            text_5 += 3;
                                            ++value_11;
                                            amount_10 = (float)value_12;
                                        } while (amount_9 > (float)value_12);
                                        *(uint64 *)&text_3[12 * value_8] = vector_6.m128_u64[0];
                                        *(uint32 *)&text_3[12 * value_8 + 8] = wide_4;
                                    }
                                }
                                ++value_8;
                            } while (value_8 != arg_3);
                            amount_4 = amount_15 + amount_3;
                            if ((uint32)value_32 >= 4) {
                                amount_12 = *(float *)&value_33;
                                if ((uint32)value_32 < 0x20) {
                                    value_14 = 0;
                                LABEL_33:
                                    value_13 = (uint32)value_32 & 0xFFFFFFFC;
                                    vector_13.m128_i32[0] = value_33;
                                    vector_13.m128_i32[1] = value_33;
                                    vector_13.m128_i32[2] = value_33;
                                    vector_13.m128_i32[3] = value_33;
                                    do {
                                        *(Vec128 *)&text_2[4 * value_14] =
                                            v_fmadd213ps(*(Vec128 *)&text_3[4 * value_14], vector_13, *(Vec128 *)&text_2[4 * value_14]);
                                        value_14 += 4;
                                    } while (value_30 != value_14);
                                    if ((uint32)value_30 == (uint32)value_32)
                                        goto LABEL_37;
                                    goto LABEL_36;
                                }
                                LOW32(vector_9.m256_f32[0]) = value_33;
                                LOW32(vector_9.m256_f32[1]) = value_33;
                                LOW32(vector_9.m256_f32[2]) = value_33;
                                LOW32(vector_9.m256_f32[3]) = value_33;
                                LOW32(vector_9.m256_f32[4]) = value_33;
                                LOW32(vector_9.m256_f32[5]) = value_33;
                                LOW32(vector_9.m256_f32[6]) = value_33;
                                LOW32(vector_9.m256_f32[7]) = value_33;
                                value_15 = 0;
                                do {
                                    vector_10 = v256_fmadd213ps(*(Vec256 *)&text_3[4 * value_15 + 32], vector_9,
                                                                *(Vec256 *)&text_2[4 * value_15 + 32]);
                                    vector_11 = v256_fmadd213ps(*(Vec256 *)&text_3[4 * value_15 + 64], vector_9,
                                                                *(Vec256 *)&text_2[4 * value_15 + 64]);
                                    vector_12 = v256_fmadd213ps(*(Vec256 *)&text_3[4 * value_15 + 96], vector_9,
                                                                *(Vec256 *)&text_2[4 * value_15 + 96]);
                                    *(Vec256 *)&text_2[4 * value_15] =
                                        v256_fmadd213ps(*(Vec256 *)&text_3[4 * value_15], vector_9, *(Vec256 *)&text_2[4 * value_15]);
                                    *(Vec256 *)&text_2[4 * value_15 + 32] = vector_10;
                                    *(Vec256 *)&text_2[4 * value_15 + 64] = vector_11;
                                    *(Vec256 *)&text_2[4 * value_15 + 96] = vector_12;
                                    value_15 += 32;
                                } while (value_26 != value_15);
                                if ((uint32)value_26 == (uint32)value_32)
                                    goto LABEL_37;
                                value_13 = (uint32)value_32 & 0xFFFFFFE0;
                                value_14 = value_13;
                                if (((3 * (uint8)arg_3) & 0x1C) != 0)
                                    goto LABEL_33;
                            } else {
                                amount_12 = *(float *)&value_33;
                                value_13 = 0;
                            }
                            do {
                            LABEL_36:
                                *(float *)&text_2[4 * value_13] =
                                    (float)(amount_12 * *(float *)&text_3[4 * value_13]) + *(float *)&text_2[4 * value_13];
                                ++value_13;
                            } while (value_32 != value_13);
                        LABEL_37:
                            value_7 = value_25 + 1;
                            if (value_25 + 1 < value_21) {
                                amount_5 = (float)value_7;
                                text_4 += value_31;
                                if ((float)(amount_15 + amount_3) > (float)value_7)
                                    continue;
                            }
                            break;
                        }
                    }
                }
                vector_14.m256_f32[0] = 0.5;
                vector_14.m256_f32[1] = 0.5;
                vector_14.m256_f32[2] = 0.5;
                vector_14.m256_f32[3] = 0.5;
                vector_14.m256_f32[4] = 0.5;
                vector_14.m256_f32[5] = 0.5;
                vector_14.m256_f32[6] = 0.5;
                vector_14.m256_f32[7] = 0.5;
                vector_15.m256_f32[0] = 255.0;
                vector_15.m256_f32[1] = 255.0;
                vector_15.m256_f32[2] = 255.0;
                vector_15.m256_f32[3] = 255.0;
                vector_15.m256_f32[4] = 255.0;
                vector_15.m256_f32[5] = 255.0;
                vector_15.m256_f32[6] = 255.0;
                vector_15.m256_f32[7] = 255.0;
                wide_1 = *(uint128 *)vector_15.m256_f32;
                vector_1 = v_pcmpeqd(vector_1, vector_1);
                if ((uint32)arg_3 < 8)
                    break;
                value_17 = 0;
                text_6 = text_2;
                do {
                    vector_18 = *(Vec256 *)text_6;
                    vector_19 = AT(Vec256, text_6, 1);
                    vector_20 = AT(Vec256, text_6, 2);
                    text_6 += 96;
                    vector_21 = v256_blendps(vector_18, vector_19, 146);
                    vector_22 = v256_blendps(vector_18, vector_19, 36);
                    vector_23 = v256_divps(
                        v256_blendps((Vec256)v256_permps((Vec256)pictures_block_aed180, (Vec256)v256_blendps(vector_19, vector_18, 36)),
                                     (Vec256)v256_permpd((Vec256)v256_shufps(vector_20, vector_20, 196), 196), 224),
                        vector_34);
                    vector_24 = v256_divps(
                        (Vec256)v256_permps((Vec256)pictures_block_ae96c0, (Vec256)v256_blendps(vector_21, vector_20, 36)), vector_34);
                    vector_25 = v256_cvttps2dq(v256_minps(vector_15, v256_addps(vector_14, vector_23)));
                    vector_26 = v256_cvttps2dq(v256_minps(
                        vector_15, v256_addps(vector_14, v256_divps((Vec256)v256_permps((Vec256)pictures_block_aec560,
                                                                                        (Vec256)v256_blendps(vector_22, vector_20, 73)),
                                                                    vector_34))));
                    vector_27 = v256_cvttps2dq(v256_minps(vector_15, v256_addps(vector_14, vector_24)));
                    vector_28 = v_packssdw(*(Vec128 *)vector_25.m256i_i8, *(Vec128 *)&vector_25.m256i_u64[2]);
                    vector_29 = v_packssdw(*(Vec128 *)vector_26.m256i_i8, *(Vec128 *)&vector_26.m256i_u64[2]);
                    vector_30 = v_packssdw(*(Vec128 *)vector_27.m256i_i8, *(Vec128 *)&vector_27.m256i_u64[2]);
                    vector_31 = v_punpcklbw(v_packuswb(vector_28, vector_28), vector_1);
                    *(Vec128 *)vector_27.m256i_i8 = v_punpcklbw(v_packuswb(vector_30, vector_30), v_packuswb(vector_29, vector_29));
                    *(Vec128 *)(value_24 + value_17 + 16) = v_punpckhwd(*(Vec128 *)vector_27.m256i_i8, vector_31);
                    AT(Vec128, value_24, value_17) = v_punpcklwd(*(Vec128 *)vector_27.m256i_i8, vector_31);
                    value_17 += 32;
                } while (32LL * (((uint32)arg_3 >> 3) & 0xFFFFFFF) != value_17);
                amount_13 = amount_16;
                vector_16.m128_i32[0] = 1056964608;
                vector_16.m128_i32[1] = 1056964608;
                vector_16.m128_i32[2] = 1056964608;
                vector_16.m128_i32[3] = 1056964608;
                vector_17.m128_i32[0] = 1132396544;
                vector_17.m128_i32[1] = 1132396544;
                vector_17.m128_i32[2] = 1132396544;
                vector_17.m128_i32[3] = 1132396544;
                value_16 = arg_3 & 0x7FFFFFF8;
                if ((arg_3 & 0x7FFFFFF8) != arg_3)
                    goto LABEL_44;
            LABEL_6:
                value_5 = value_23 + value_24;
                value_4 = value_29 + 1;
                if (value_29 + 1 == arg_3)
                    goto LABEL_49;
            }
            amount_13 = amount_16;
            vector_16.m128_i32[0] = 1056964608;
            vector_16.m128_i32[1] = 1056964608;
            vector_16.m128_i32[2] = 1056964608;
            vector_16.m128_i32[3] = 1056964608;
            vector_17.m128_i32[0] = 1132396544;
            vector_17.m128_i32[1] = 1132396544;
            vector_17.m128_i32[2] = 1132396544;
            vector_17.m128_i32[3] = 1132396544;
            value_16 = 0;
        LABEL_44:
            pointer_1 = (float *)&text_2[12 * value_16 + 8];
            do {
                vector_32 = v_addps(v_divps((Vec128) * ((uint64 *)pointer_1 - 1), *(Vec128 *)vector_34.m256_f32), vector_16);
                vector_33 = v_cmpltps(vector_17, vector_32);
                value_18 = mm_movemask_pd((Vec128)v_shufps(vector_33, vector_33, 80));
                *(uint8 *)(value_24 + 4 * value_16) = (value_18 & 1) != 0 ? -1 : (int)vector_32.m128_f32[0];
                value_19 = (int)vector_32.m128_f32[1];
                if ((value_18 & 2) != 0)
                    LOW8(value_19) = -1;
                *(uint8 *)(value_24 + 4 * value_16 + 1) = value_19;
                amount_14 = *pointer_1;
                pointer_1 += 3;
                *(uint8 *)(value_24 + 4 * value_16 + 2) = (int)minf(255.0, (float)(amount_14 / amount_13) + 0.5);
                *(uint8 *)(value_24 + 4 * value_16++ + 3) = -1;
            } while (arg_3 != value_16);
            goto LABEL_6;
        }
    LABEL_49:
        value_3 = 0;
    }
    value_20 = value_3;
    free_thunk(text_2);
    free_thunk(text_3);
    free_thunk(text_1);
    return value_20;
}

// ============================================================================
//  JPEG Decoder
// ============================================================================

extern Vec256 ymmword_54B1200;

// Decodes a baseline JPEG into an RGB picture.
// clang-format off
int64  decode_jpeg(uint8 *pointer_1, int arg_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4)
{
  __int64 _AX;
  __int64 _RDI;
  __int64 _CX;
  int128 wide_1, wide_2;
  uint32 value_1, value_12, value_14, value_30, value_33, jpeg_decode_scan_2;
  int64 value_2, value_4, value_7, value_9, value_11, value_13, value_17, value_19, value_28, value_31, value_32, value_39, value_42, value_44;
  int64 malloc_thunk_2, value_45, value_47, value_49, malloc_thunk_3, value_56, value_58, value_59, value_60, value_61, value_65, value_66, value_70, malloc_thunk_4;
  int64 value_75, value_76, value_77, value_78;
  int value_3, value_5, value_6, value_8, value_10, value_15, value_16, value_20, value_21, value_22, value_25, value_26, value_27, value_35;
  int value_36, value_38, value_40, value_41, value_50, value_51, value_52, value_54, value_55, value_57, value_62, value_63, value_64, value_67;
  int value_68, value_69, value_71, value_73, value_74, value_79;
  uint8 value_18, value_24;
  Vec128 vector_1, vector_2;
  bool value_23;
  int16 value_29;
  int value_34, value_37;
  uint64 value_43, value_46, value_53;
  char value_48, value_72;
  float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
  uint32 *pointer_5;
  uint32 *pointer_6;
  char *text_1;
  uint8 *pointer_7;
  uint8 *pointer_8;
  uint8 *pointer_9;
  uint32 *pointer_10;
  uint8 *pointer_11;
  char *text_2;
  uint8 *pointer_12;
  uint8 *pointer_13;
  uint32 *pointer_14;
  uint8 *pointer_15;
  uint64 *pointer_16;
  void *pointer_17;
  char *text_3;
  uint32 *pointer_18;
  uint8 *pointer_19;
  uint32 *pointer_20;
  uint8 *pointer_21;
  uint8 *pointer_22;
  uint8 *pointer_23;
  uint32 *pointer_24;
  uint32 *pointer_25;
  uint32 *pointer_26;
  uint32 *pointer_27;
  uint32 *pointer_28;
  uint32 *pointer_29;
  uint32 buffer_1[3];
  uint32 *pointer_30;
  uint64 *pointer_31;
  uint32 *pointer_32;
  uint8 *pointer_33;
  uint8 *pointer_34;
  char *text_4;

  pointer_5 = calloc(1u, 0x1170u);
  if ( !pointer_5 )
  {
    *pointer_4 = -3;
    return 0;
  }
  pointer_6 = pointer_5;
  pointer_28 = pointer_4;
  if ( ymmword_54B1200.m256_f32[0] == 0.0 )
  {
    pictures_block_54b12c0 = pictures_block_aea580;
    pictures_block_54b12a0 = pictures_block_ae7d20;
    pictures_block_54b12e0 = pictures_block_aeae20;
    pictures_block_54b1280 = pictures_block_ae8260;
    pictures_block_54b1260 = pictures_block_aeb4e0;
    pictures_block_54b1240 = pictures_block_aea040;
    LOW32(wide_1) = 1052050675;
    DWORD1(wide_1) = 1052050675;
    DWORD2(wide_1) = 1052050675;
    HIGH32(wide_1) = 1052050675;
    LOW32(wide_2) = 1052050675;
    DWORD1(wide_2) = 1052050675;
    DWORD2(wide_2) = 1052050675;
    HIGH32(wide_2) = 1052050675;
    pictures_block_54b1220 = pictures_block_aecba0;
    *(uint128 *)ymmword_54B1200.m256_f32 = wide_1;
    *(uint128 *)&ymmword_54B1200.m256_f32[4] = wide_2;
  }
  value_1 = -1;
  *(uint64 *)pointer_5 = pointer_1;
  pointer_5[2] = arg_1;
  if ( arg_1 < 4 || *pointer_1 != 0xFF )
    goto LABEL_6;
  pointer_29 = pointer_3;
  value_2 = 0;
  if ( pointer_1[1] != 0xD8 )
    goto LABEL_7;
  text_1 = (char *)(pointer_5 + 7);
  pointer_7 = pointer_1 + 1;
  value_3 = 0;
  pointer_5[3] = 2;
  LOW32(value_78) = 0;
  pointer_32 = pointer_5;
  value_4 = (uint32)-arg_1;
  pointer_30 = pointer_5 + 1075;
  pointer_31 = pointer_5 + 1082;
  while ( 1 )
  {
LABEL_14:
    value_5 = pointer_6[3];
    if ( value_5 >= arg_1 || pointer_1[value_5] == 0xFF )
      goto LABEL_20;
    pointer_8 = &pointer_7[value_5];
    value_6 = value_5 + 1;
    do
    {
      if ( arg_1 == value_6 )
      {
        pointer_6[3] = value_6;
LABEL_89:
        if ( (uint32)value_78 == 0 || value_3 == 0 )
          goto LABEL_6;
        text_3 = (char *)(uint32)pointer_6[1109];
        value_44 = (int)pointer_6[1110];
        value_76 = (int)text_3;
        malloc_thunk_2 = malloc_thunk(3 * value_44 * (int)text_3);
        if ( !malloc_thunk_2 )
          goto LABEL_125;
        if ( (int)value_44 <= 0 )
        {
LABEL_124:
          value_2 = malloc_thunk_2;
          *pointer_2 = (uint32)text_3;
          *pointer_29 = value_44;
          value_1 = 0;
          goto LABEL_7;
        }
        value_45 = 0;
        malloc_thunk_4 = malloc_thunk_2;
        text_4 = text_3;
        value_75 = value_44;
        pointer_18 = pointer_6 + 1073;
        pointer_27 = pointer_6 + 1073;
        while ( (int)text_3 <= 0 )
        {
LABEL_93:
          LOW32(value_44) = value_75;
          if ( ++value_45 == value_75 )
            goto LABEL_124;
        }
        value_46 = (uint32)pointer_6[1108];
        value_47 = value_76 * value_45;
        value_48 = pointer_6[1108];
        pointer_34 = (uint8 *)value_46;
        value_49 = value_48 & 3;
        if ( !(uint32)value_49 )
          value_49 = 4;
        pointer_19 = (uint8 *)(value_46 - value_49);
        pointer_20 = 0;
        pointer_33 = pointer_19;
        while ( (int)value_46 > 0 )
        {
          value_51 = pointer_6[1111];
          value_52 = pointer_6[1112];
          pointer_30 = pointer_20;
          LOW32(value_78) = value_51;
          if ( (uint32)value_46 >= 5 )
          {
            pointer_22 = 0;
            LOW32(pointer_31) = value_52;
            do
            {
              value_54 = value_45 * pointer_18[37];
              value_55 = (int)value_45 * pointer_18[1] / (int)pointer_31;
              value_56 = (int)value_45 * pointer_18[13] / (int)pointer_31;
              LOW32(value_77) = (int)value_45 * pointer_18[25] / (int)pointer_31;
              value_57 = value_54 / (int)pointer_31;
              value_58 = (int)pointer_18[5];
              value_59 = (int)pointer_18[29];
              value_60 = value_56 * (int)pointer_18[17];
              value_61 = (int)pointer_18[41];
              value_62 = (uint32)pointer_30 * pointer_18[12];
              value_63 = (uint32)pointer_30 * pointer_18[36];
              value_79 = value_57;
              value_64 = value_63 / (int)value_78;
              value_65 = (int)pointer_30 * *pointer_18 / value_51;
              pointer_23 = pointer_33;
              value_51 = value_78;
              vector_2 = v_pinsrb(
                       v_pinsrb(
                         (Vec128)*(uint8 *)(value_65 + AT(uint64, pointer_18, 9) + 8 * value_55 * value_58),
                         (Vec128)*(uint8 *)(value_62 / (int)value_78 + AT(uint64, pointer_18, 21) + 8 * value_60),
                         4),
                       (Vec128)*(uint8 *)((int)pointer_30 * pointer_18[24] / (int)value_78 + AT(uint64, pointer_18, 33) + 8 * (int)value_77 * value_59),
                       8);
              value_66 = AT(uint64, pointer_18, 45) + 8 * value_79 * value_61;
              pointer_18 += 48;
              *(Vec128 *)&buffer_1[(uint64)pointer_22] = v_pinsrb(vector_2, (Vec128)AT(uint8, value_64, value_66), 12);
              pointer_22 += 4;
            }
            while ( pointer_23 != pointer_22 );
            value_53 = (uint64)pointer_33;
            malloc_thunk_3 = malloc_thunk_4;
            pointer_18 = pointer_27;
            value_46 = (uint64)pointer_34;
            value_47 = value_76 * value_45;
            value_52 = (int)pointer_31;
          }
          else
          {
            malloc_thunk_3 = malloc_thunk_2;
            value_53 = 0;
          }
          pointer_24 = pointer_18;
          value_67 = value_78;
          pointer_25 = &pointer_18[12 * value_53];
          pointer_26 = pointer_30;
          do
          {
            value_68 = value_52;
            value_69 = (int)pointer_26 * *pointer_25 / value_67;
            value_70 = AT(uint64, pointer_25, 9) + 8 * (int)value_45 * pointer_25[1] / value_52 * (int64)(int)pointer_25[5];
            pointer_25 += 12;
            value_71 = AT(uint8, value_69, value_70);
            value_52 = value_68;
            buffer_1[value_53++] = value_71;
          }
          while ( value_46 != value_53 );
          pointer_20 = pointer_26;
          malloc_thunk_2 = malloc_thunk_3;
          pointer_21 = (uint8 *)(malloc_thunk_3 + 3 * ((uint64)pointer_26 + value_47));
          if ( (uint32)value_46 != 1 )
          {
            pointer_6 = pointer_32;
            text_3 = text_4;
            pointer_18 = pointer_24;
            goto LABEL_113;
          }
          value_72 = buffer_1[0];
          pointer_6 = pointer_32;
          text_3 = text_4;
          pointer_18 = pointer_24;
          pointer_21[2] = buffer_1[0];
          pointer_21[1] = value_72;
          *pointer_21 = value_72;
LABEL_100:
          pointer_20 = (uint32 *)((char *)pointer_20 + 1);
          if ( pointer_20 == (uint32 *)text_3 )
            goto LABEL_93;
        }
        pointer_21 = (uint8 *)(malloc_thunk_2 + 3 * ((uint64)pointer_20 + value_47));
LABEL_113:
        amount_1 = (float)buffer_1[1] + -128.0;
        amount_2 = (float)buffer_1[2] + -128.0;
        amount_3 = (float)buffer_1[0] + 0.5;
        amount_4 = (float)(amount_1 * 1.772) + amount_3;
        amount_5 = (float)(amount_2 * 1.402) + amount_3;
        amount_6 = (float)(amount_2 * -0.714136) + (float)((float)(amount_1 * -0.344136) + amount_3);
        if ( amount_5 >= 0.0 )
        {
          LOW8(value_73) = -1;
          if ( amount_5 <= 255.0 )
            value_73 = (int)amount_5;
        }
        else
        {
          LOW8(value_73) = 0;
        }
        *pointer_21 = value_73;
        if ( amount_6 >= 0.0 )
        {
          LOW8(value_74) = -1;
          if ( amount_6 <= 255.0 )
            value_74 = (int)amount_6;
        }
        else
        {
          LOW8(value_74) = 0;
        }
        pointer_21[1] = value_74;
        if ( amount_4 < 0.0 )
        {
          LOW8(value_50) = 0;
        }
        else
        {
          LOW8(value_50) = -1;
          if ( amount_4 <= 255.0 )
            value_50 = (int)amount_4;
        }
        pointer_21[2] = value_50;
        goto LABEL_100;
      }
      ++value_6;
    }
    while ( *pointer_8++ != 0xFF );
    value_5 = value_6 - 1;
    pointer_6[3] = value_5;
LABEL_20:
    if ( value_5 >= arg_1 )
      goto LABEL_89;
    value_7 = value_5;
    value_8 = value_5 + 1;
    pointer_9 = &pointer_1[value_7];
    value_9 = value_7 << 32;
    while ( *pointer_9 == 0xFF )
    {
      value_10 = value_8;
      pointer_6[3] = value_8;
      value_9 += 0x100000000LL;
      ++pointer_9;
      ++value_8;
      if ( !((uint32)value_4 + value_10) )
        goto LABEL_89;
    }
    pointer_6[3] = value_8;
    value_11 = value_9 >> 32;
    value_12 = (uint8)pointer_1[value_11];
    if ( value_12 == 217 )
      goto LABEL_89;
    if ( (uint8)(value_12 + 48) < 9u )
      continue;
    if ( value_8 + 2 > arg_1 )
      goto LABEL_7;
    value_13 = value_8;
    value_79 = value_3;
    value_14 = ((uint8)pointer_1[value_8] << 8) | (uint8)pointer_1[value_11 + 2];
    LOW32(value_77) = value_14 - 2;
    if ( value_14 < 2 )
      goto LABEL_7;
    value_15 = value_14 + value_8;
    if ( value_15 > arg_1 )
      goto LABEL_7;
    _RDI = &pointer_1[value_13];
    pointer_6[3] = value_15;
    if ( value_12 == 221 )
    {
      if ( value_14 >= 4 )
      {
        __asm { movbe   ax, [rdi+2] }
        value_3 = value_79;
        pointer_6[1115] = _AX;
        continue;
      }
      goto LABEL_7;
    }
    pointer_33 = &pointer_1[value_13 + 2];
    if ( value_12 != 219 )
      break;
    value_3 = value_79;
    if ( value_14 != 2 )
    {
      text_4 = text_1;
      value_21 = value_77;
      pointer_34 = (uint8 *)value_4;
      pointer_11 = &pointer_1[value_13 + 2];
      value_22 = 0;
      do
      {
        value_24 = pointer_33[value_22];
        if ( value_24 > 0x1Fu )
          goto LABEL_7;
        value_25 = value_24 & 0xF;
        if ( (uint8)value_25 > 3u )
          goto LABEL_7;
        value_26 = ((value_24 >= 0x10u) << 6) + value_22 + 65;
        if ( value_26 > value_21 )
          goto LABEL_7;
        value_27 = value_22 + 1;
        text_2 = &text_4[value_25 << 7];
        pointer_12 = &pointer_11[value_22 + 2];
        value_28 = 0;
        pointer_13 = &pointer_11[value_27];
        do
        {
          if ( value_24 < 0x10u )
            value_29 = (uint8)pointer_13[value_28];
          else
            value_29 = ((uint8)pointer_13[2 * value_28] << 8) | (uint8)pointer_12[2 * value_28];
          *(uint16 *)&text_2[2 * value_28++] = value_29;
        }
        while ( value_28 != 64 );
        value_21 = value_77;
        value_22 = value_26;
        pointer_7 = pointer_1 + 1;
        value_4 = (int64)pointer_34;
        value_23 = value_26 < (int)value_77;
        value_3 = value_79;
      }
      while ( value_23 );
      text_1 = text_4;
    }
  }
  if ( value_12 == 196 )
  {
    value_3 = value_79;
    if ( value_14 != 2 )
    {
      value_16 = 0;
      text_4 = text_1;
      pointer_34 = (uint8 *)value_4;
      do
      {
        value_17 = (uint32)value_16;
        value_18 = pointer_33[value_16];
        if ( value_18 > 0x1Fu )
          goto LABEL_6;
        value_19 = value_18 & 0xF;
        if ( (uint8)value_19 > 3u )
          goto LABEL_6;
        value_20 = value_16 + 17;
        if ( value_20 > (int)value_77 )
          goto LABEL_6;
        vector_1 = v_psadbw((Vec128)0, *(Vec128 *)&pointer_33[value_17 + 1]);
        value_16 = v_paddq(vector_1, v_pshufd(vector_1, 238)).m128i_u32[0] + value_20;
        if ( value_16 > (int)value_77 )
          goto LABEL_6;
        pointer_10 = pointer_6 + 135;
        if ( value_18 >= 0x10u )
          pointer_10 = pointer_6 + 603;
        if ( (uint32)((int64 (*)())jpeg_build_huffman_table)(&pointer_10[117 * value_19], &pointer_33[value_17 + 1], &pointer_33[value_17 + 17]) )
          goto LABEL_6;
        text_1 = text_4;
        value_4 = (int64)pointer_34;
        value_3 = value_79;
        pointer_7 = pointer_1 + 1;
      }
      while ( value_16 < (int)value_77 );
      value_2 = 0;
    }
    goto LABEL_14;
  }
  if ( (value_12 & 0xFE) != 0xC0 )
  {
    value_39 = value_12;
    value_3 = value_79;
    LOW8(value_39) = (value_12 & 0xFB) != 0xC8;
    if ( ((uint8)value_39 & ((uint8)(value_12 + 62) < 0xEu)) == 0 )
    {
      if ( value_12 != 218 )
        goto LABEL_14;
      pointer_34 = (uint8 *)value_4;
      text_4 = text_1;
      if ( (uint32)value_78 )
      {
        jpeg_decode_scan_2 = ((int64 (*)())jpeg_decode_scan)(pointer_6, pointer_33, (uint32)value_77, value_39, text_1, pointer_7);
        if ( !jpeg_decode_scan_2 )
        {
          text_1 = text_4;
          value_4 = (int64)pointer_34;
          LOW32(value_78) = 1;
          pointer_7 = pointer_1 + 1;
          value_3 = value_79 + 1;
          goto LABEL_14;
        }
        value_1 = jpeg_decode_scan_2;
      }
      goto LABEL_7;
    }
LABEL_127:
    value_1 = -2;
    goto LABEL_7;
  }
  if ( (uint32)value_78 || value_14 < 8 )
  {
    value_1 = ((uint32)value_78 != 0) | 0xFFFFFFFE;
    goto LABEL_6;
  }
  if ( pointer_1[value_13 + 2] != 8 )
    goto LABEL_127;
  __asm { movbe   cx, [rdi+3] }
  value_30 = _CX;
  pointer_6[1110] = _CX;
  __asm { movbe   cx, [rdi+5] }
  pointer_6[1109] = _CX;
  LOW32(value_31) = (uint8)(&_RDI)[7];
  pointer_6[1108] = value_31;
  if ( ((uint32)value_31 | 2) != 3 )
    goto LABEL_127;
  if ( (uint32)value_77 >= 3 * (int)value_31 + 6 && _CX && value_30 )
  {
    if ( value_30 <= 0x1000 && _CX <= 0x1000u )
    {
      pointer_34 = (uint8 *)value_4;
      text_4 = text_1;
      if ( value_30 * _CX <= 0x400000 )
      {
        pointer_14 = pointer_30;
        value_32 = (uint32)value_31;
        pointer_15 = &pointer_1[value_13 + 10];
        value_31 = (uint32)value_31;
        while ( 1 )
        {
          *(pointer_14 - 3) = *(pointer_15 - 2);
          value_33 = *(pointer_15 - 1);
          value_34 = value_33 >> 4;
          value_35 = *(pointer_15 - 1) & 0xF;
          *(pointer_14 - 2) = value_33 >> 4;
          *(pointer_14 - 1) = value_35;
          value_36 = *pointer_15;
          *pointer_14 = value_36;
          if ( value_33 > 0x4F || !(uint8)value_34 || (uint8)(value_35 - 5) < 0xFCu || (uint8)value_36 > 3u )
            goto LABEL_6;
          value_37 = pointer_6[1111];
          if ( value_37 < value_34 )
          {
            value_37 = value_33 >> 4;
            pointer_6[1111] = value_34;
          }
          value_38 = pointer_6[1112];
          if ( value_38 < value_35 )
          {
            value_38 = value_35;
            pointer_6[1112] = value_35;
          }
          pointer_15 += 3;
          pointer_14 += 12;
          if ( !--value_31 )
          {
            value_40 = (_CX + 8 * value_37 - 1) / (8 * value_37);
            pointer_6[1113] = value_40;
            value_41 = (int)(value_30 + 8 * value_38 - 1) / (8 * value_38);
            value_78 = value_40;
            pointer_6[1114] = value_41;
            pointer_16 = pointer_31;
            value_77 = value_41;
            while ( 1 )
            {
              value_42 = value_78 * *((int *)pointer_16 - 9);
              *((uint32 *)pointer_16 - 4) = value_42;
              value_43 = value_77 * *((int *)pointer_16 - 8);
              *((uint32 *)pointer_16 - 3) = value_43;
              pointer_17 = calloc(value_42 << 6, value_43);
              *pointer_16 = pointer_17;
              if ( !pointer_17 )
                break;
              pointer_16 += 6;
              if ( !--value_32 )
              {
                pointer_6 = pointer_32;
                text_1 = text_4;
                value_4 = (int64)pointer_34;
                value_3 = value_79;
                LOW32(value_78) = 1;
                value_2 = 0;
                pointer_7 = pointer_1 + 1;
                goto LABEL_14;
              }
            }
            pointer_6 = pointer_32;
            value_1 = -3;
            goto LABEL_6;
          }
        }
      }
LABEL_125:
      value_1 = -3;
LABEL_6:
      value_2 = 0;
      goto LABEL_7;
    }
    value_1 = -3;
  }
LABEL_7:
  free_thunk(*((uint64 *)pointer_6 + 541));
  free_thunk(*((uint64 *)pointer_6 + 547));
  free_thunk(*((uint64 *)pointer_6 + 553));
  free_thunk(pointer_6);
  *pointer_28 = value_1;
  if ( value_1 )
  {
    free_thunk(value_2);
    return 0;
  }
  return value_2;
}
// clang-format on

// Builds a Huffman decoding table from code counts.
int64 jpeg_build_huffman_table(uint32 *pointer_1, int64 arg_1, const void *pointer_2, int arg_2) {
    int value_1, value_3, value_4, value_5, value_6;
    int64 value_2, result;

    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    while (1) {
        pointer_1[value_2 + 19] = value_3;
        pointer_1[value_2 + 36] = value_1;
        value_4 = value_1;
        value_5 = AT(uint8, arg_1, value_2);
        value_6 = value_5 + value_1;
        pointer_1[value_2 + 1] = value_5 == 0 ? -1 : value_4 + value_5 - 1;
        result = 0xFFFFFFFFLL;
        if (value_6 > 1 << (value_2 + 1))
            break;
        value_3 += value_5;
        value_1 = 2 * value_6;
        if (++value_2 == 16) {
            if (arg_2 <= 256 && value_3 == arg_2) {
                memcpy(pointer_1 + 52, pointer_2, arg_2);
                result = 0;
                pointer_1[116] = 1;
                pointer_1[17] = 0x7FFFFFFF;
            }
            return result;
        }
    }
    return result;
}

// Decodes the image scan of a JPEG.
int64 jpeg_decode_scan(int64 *pointer_1, uint8 *pointer_2, int arg_1) {
    int64 value_1, value_2, result, value_3, value_4, value_5, value_8, value_9, value_10, value_12, value_14, value_15, value_22, value_25;
    int64 value_27, value_29, value_30, value_33, value_34, value_35, value_36, value_39;
    int value_6, value_11, value_13, jpeg_decode_block_2, value_16, value_17, value_18, value_19, value_20, value_21, value_23, value_24,
        value_26, value_31;
    int value_32, value_38, value_40;
    uint32 value_7, value_37;
    uint64 value_28;
    int64 *pointer_3;
    int64 *pointer_4;
    uint8 *pointer_5;
    uint64 buffer_1[3];
    int64 *pointer_6;

    value_1 = (uint8)*pointer_2;
    if (*pointer_2) {
        value_2 = *((uint32 *)pointer_1 + 1108);
        if ((int)value_2 >= (int)value_1 && arg_1 >= 2 * (int)value_1 + 4) {
            value_3 = (uint32)(2 * value_1);
            value_4 = 0;
            while (1) {
                buffer_1[value_4] = 0;
                value_5 = value_2;
                pointer_3 = pointer_1 + 536;
                pointer_4 = 0;
                value_6 = (uint8)pointer_2[2 * value_4 + 1];
                do {
                    if (*(uint32 *)pointer_3 == value_6) {
                        pointer_4 = pointer_3;
                        buffer_1[value_4] = pointer_3;
                    }
                    pointer_3 += 6;
                    --value_5;
                } while (value_5);
                if (!pointer_4)
                    break;
                value_7 = (uint8)pointer_2[2 * value_4 + 2];
                value_8 = value_7 >> 4;
                *((uint32 *)pointer_4 + 4) = value_8;
                value_9 = pointer_2[2 * value_4 + 2] & 0xF;
                *((uint32 *)pointer_4 + 5) = value_9;
                *((uint32 *)pointer_4 + 8) = 0;
                if (value_7 > 0x3F || (uint8)value_9 > 3u || !*((uint32 *)pointer_1 + 117 * value_8 + 251) ||
                    !*((uint32 *)pointer_1 + 117 * value_9 + 719))
                    break;
                if (++value_4 == (uint32)value_1) {
                    result = 4294967294LL;
                    if (pointer_2[value_3 + 1] || pointer_2[value_3 + 2] != 63 || pointer_2[value_3 + 3])
                        return result;
                    *(int64 *)((char *)pointer_1 + 20) = 0;
                    if (value_1 == 1) {
                        value_10 = (uint32)((*((uint32 *)pointer_1 + 1109) * *(uint32 *)(buffer_1[0] + 4LL) +
                                             8 * *((uint32 *)pointer_1 + 1111) - 1) /
                                            (8 * *((uint32 *)pointer_1 + 1111)));
                        value_11 =
                            (*((uint32 *)pointer_1 + 1110) * *(uint32 *)(buffer_1[0] + 8LL) + 8 * *((uint32 *)pointer_1 + 1112) - 1) /
                            (8 * *((uint32 *)pointer_1 + 1112));
                    } else {
                        value_10 = *((uint32 *)pointer_1 + 1113);
                        value_11 = *((uint32 *)pointer_1 + 1114);
                    }
                    if (value_11 <= 0) {
                    LABEL_55:
                        value_30 = *((int *)pointer_1 + 3);
                        value_31 = *((uint32 *)pointer_1 + 2);
                        result = 0;
                        value_32 = value_30 + 1;
                        if ((int)value_30 + 1 < value_31) {
                            pointer_5 = (uint8 *)(value_30 + *pointer_1 + 1);
                            do {
                                if (*(pointer_5 - 1) == 0xFF && *pointer_5 && (*pointer_5 & 0xF8) != 0xD0)
                                    break;
                                *((uint32 *)pointer_1 + 3) = value_32;
                                ++pointer_5;
                                ++value_32;
                            } while (value_31 != value_32);
                        }
                        return result;
                    }
                    value_12 = 0;
                    value_39 = 0;
                    pointer_6 = pointer_1;
                    value_38 = value_11;
                    value_34 = buffer_1[0];
                    while ((int)value_10 <= 0) {
                    LABEL_54:
                        value_39 = (uint32)(value_39 + 1);
                        if ((uint32)value_39 == value_11)
                            goto LABEL_55;
                    }
                    value_40 = 0;
                    value_37 = value_10 + value_12;
                    while (1) {
                        value_13 = *((uint32 *)pointer_1 + 1115);
                        if (value_13 && (uint32)value_12 && !((int)value_12 % value_13)) {
                            *(int64 *)((char *)pointer_1 + 20) = 0;
                            value_20 = *((uint32 *)pointer_1 + 3);
                            value_21 = *((uint32 *)pointer_1 + 2);
                            if (value_20 + 1 >= value_21)
                                return 0xFFFFFFFFLL;
                            value_22 = *pointer_1;
                            value_23 = value_20 + 2;
                            value_24 = -value_21;
                            value_25 = *((int *)pointer_1 + 3) + 1LL;
                            while (*(uint8 *)(value_22 + value_25 - 1) != 0xFF || (uint8)(AT(uint8, value_22, value_25) + 40) <= 0xF7u) {
                                value_26 = value_23;
                                *((uint32 *)pointer_1 + 3) = value_25++;
                                ++value_23;
                                if (!(value_24 + value_26))
                                    return 0xFFFFFFFFLL;
                            }
                            *((uint32 *)pointer_1 + 3) = value_23;
                            value_27 = *((int *)pointer_1 + 1108);
                            if (value_27 > 0) {
                                value_28 = 0;
                                value_29 = 48 * value_27;
                                do {
                                    LOW32(pointer_1[value_28 / 8 + 540]) = 0;
                                    value_28 += 48LL;
                                } while (value_29 != value_28);
                            }
                        }
                        if ((uint8)value_1 != 1)
                            break;
                        jpeg_decode_block_2 = jpeg_decode_block(pointer_6, value_34, value_40, value_39);
                        pointer_1 = pointer_6;
                        if (jpeg_decode_block_2)
                            return 0xFFFFFFFFLL;
                    LABEL_32:
                        value_12 = (uint32)(value_12 + 1);
                        if (++value_40 == (uint32)value_10) {
                            value_12 = value_37;
                            value_11 = value_38;
                            goto LABEL_54;
                        }
                    }
                    value_14 = 0;
                    value_35 = value_10;
                    value_36 = value_12;
                    while (1) {
                        value_15 = buffer_1[value_14];
                        value_33 = value_14;
                        value_16 = AT(uint32, value_15, 8);
                        if (value_16 > 0)
                            break;
                    LABEL_43:
                        value_10 = value_35;
                        LOW32(value_12) = value_36;
                        value_14 = value_33 + 1;
                        if (value_33 + 1 == (uint32)value_1)
                            goto LABEL_32;
                    }
                    value_17 = AT(uint32, value_15, 4);
                    value_18 = 0;
                    while (value_17 <= 0) {
                    LABEL_37:
                        if (++value_18 >= value_16)
                            goto LABEL_43;
                    }
                    value_19 = 0;
                    while (!(uint32)jpeg_decode_block(pointer_1, value_15, value_19 + value_40 * value_17,
                                                      value_18 + (int)value_39 * AT(uint32, value_15, 8))) {
                        value_17 = AT(uint32, value_15, 4);
                        pointer_1 = pointer_6;
                        if (++value_19 >= value_17) {
                            value_16 = AT(uint32, value_15, 8);
                            goto LABEL_37;
                        }
                    }
                    return 0xFFFFFFFFLL;
                }
            }
        }
    }
    return 0xFFFFFFFFLL;
}

// Decodes one 8x8 JPEG block and applies the inverse transform.
int64 jpeg_decode_block(int64 *pointer_1, int64 arg_1, int arg_2, int arg_3) {
    int value_1, value_3, value_7, value_8, value_12, value_14, value_15, value_18, value_19, value_20, value_22, value_23, value_28,
        value_29;
    int value_30, value_31, value_32, value_33, value_36, value_37, value_38;
    int64 value_2, value_4, value_5, value_9, value_10, result, value_16, value_17, value_21, value_24, value_25, value_34, value_35,
        value_39;
    int64 value_40;
    uint32 value_6, value_11, value_13, value_26, value_27;
    Vec256 current_jpeg_dct_table, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        vector_11, vector_12, vector_13;
    Vec256 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec256 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_40,
        vector_41, vector_42, vector_43;
    Vec256 vector_44, vector_45, vector_46, vector_47, vector_48;
    Vec256 vector_38;
    Vec128 vector_39;
    uint16 *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 *pointer_3;

    value_1 = 0;
    value_2 = -16;
    memset(&vector_47, 0, sizeof(vector_47));
    memset(&vector_46, 0, sizeof(vector_46));
    memset(&vector_45, 0, sizeof(vector_45));
    memset(&vector_44, 0, sizeof(vector_44));
    memset(&vector_43, 0, sizeof(vector_43));
    memset(&vector_42, 0, sizeof(vector_42));
    memset(&vector_41, 0, sizeof(vector_41));
    memset(&vector_40, 0, sizeof(vector_40));
    value_3 = *((uint32 *)pointer_1 + 5);
    value_4 = 468LL * AT(int, arg_1, 20);
    value_5 = 468LL * AT(int, arg_1, 16);
    pointer_2 = (uint16 *)&pointer_1[16 * (int64)AT(int, arg_1, 12) + 3] + 2;
    text_1 = (char *)pointer_1 + value_5 + 540;
    text_2 = (char *)pointer_1 + value_4 + 2412;
    while (1) {
        if (value_3) {
            value_6 = *((uint32 *)pointer_1 + 4);
            --value_3;
        } else {
            value_7 = *((uint32 *)pointer_1 + 2);
            value_8 = *((uint32 *)pointer_1 + 3);
            value_6 = 0;
            if (value_8 < value_7 && !*((uint32 *)pointer_1 + 6)) {
                value_9 = *pointer_1;
                value_10 = value_8 + 1LL;
                *((uint32 *)pointer_1 + 3) = value_10;
                value_6 = AT(uint8, value_9, value_8);
                if (value_6 == 255) {
                    if ((int)value_10 >= value_7 || AT(uint8, value_9, value_10)) {
                        value_6 = 0;
                        *((uint32 *)pointer_1 + 6) = 1;
                    } else {
                        value_8 += 2;
                        value_6 = 255;
                    }
                    *((uint32 *)pointer_1 + 3) = value_8;
                }
            }
            value_3 = 7;
            *((uint32 *)pointer_1 + 4) = value_6;
        }
        *((uint32 *)pointer_1 + 5) = value_3;
        value_1 = (2 * value_1) | (value_6 >> value_3) & 1;
        if (value_1 <= *(uint32 *)&text_1[4 * value_2 + 68])
            break;
        if (!++value_2)
            return 0xFFFFFFFFLL;
    }
    value_11 = (uint8)text_1[*(uint32 *)((char *)pointer_1 + 4 * value_2 + value_5 + 680) + value_1 -
                             *(uint32 *)((char *)pointer_1 + 4 * value_2 + value_5 + 748) + 208];
    result = 0xFFFFFFFFLL;
    if (value_11 <= 0xB) {
        value_12 = 0;
        if (value_11) {
            value_13 = value_11;
            do {
                if (value_3) {
                    --value_3;
                } else {
                    value_14 = *((uint32 *)pointer_1 + 2);
                    value_15 = *((uint32 *)pointer_1 + 3);
                    value_6 = 0;
                    if (value_15 < value_14 && !*((uint32 *)pointer_1 + 6)) {
                        value_16 = *pointer_1;
                        value_17 = value_15 + 1LL;
                        *((uint32 *)pointer_1 + 3) = value_17;
                        value_6 = AT(uint8, value_16, value_15);
                        if (value_6 == 255) {
                            if ((int)value_17 >= value_14 || AT(uint8, value_16, value_17)) {
                                value_6 = 0;
                                *((uint32 *)pointer_1 + 6) = 1;
                            } else {
                                value_15 += 2;
                                value_6 = 255;
                            }
                            *((uint32 *)pointer_1 + 3) = value_15;
                        }
                    }
                    value_3 = 7;
                    *((uint32 *)pointer_1 + 4) = value_6;
                }
                --value_13;
                *((uint32 *)pointer_1 + 5) = value_3;
                value_12 = (2 * value_12) | (value_6 >> value_3) & 1;
            } while (value_13);
            if (value_12 < 1 << (value_11 - 1))
                value_12 += (-1 << value_11) + 1;
        }
        value_18 = AT(uint32, arg_1, 32) + value_12;
        text_3 = (char *)pointer_1 + value_4 + 2556;
        value_19 = 1;
        AT(uint32, arg_1, 32) = value_18;
        vector_40.m256_f32[0] = (float)value_18 * (float)*pointer_2;
        do {
            while (1) {
                value_20 = 0;
                value_21 = -16;
                while (1) {
                    if (value_3) {
                        --value_3;
                    } else {
                        value_22 = *((uint32 *)pointer_1 + 2);
                        value_23 = *((uint32 *)pointer_1 + 3);
                        value_6 = 0;
                        if (value_23 < value_22 && !*((uint32 *)pointer_1 + 6)) {
                            value_24 = *pointer_1;
                            value_25 = value_23 + 1LL;
                            *((uint32 *)pointer_1 + 3) = value_25;
                            value_6 = AT(uint8, value_24, value_23);
                            if (value_6 == 255) {
                                if ((int)value_25 >= value_22 || AT(uint8, value_24, value_25)) {
                                    value_6 = 0;
                                    *((uint32 *)pointer_1 + 6) = 1;
                                } else {
                                    value_23 += 2;
                                    value_6 = 255;
                                }
                                *((uint32 *)pointer_1 + 3) = value_23;
                            }
                        }
                        value_3 = 7;
                        *((uint32 *)pointer_1 + 4) = value_6;
                    }
                    *((uint32 *)pointer_1 + 5) = value_3;
                    value_20 = (2 * value_20) | (value_6 >> value_3) & 1;
                    if (value_20 <= *(uint32 *)&text_3[4 * value_21 - 76])
                        break;
                    if (!++value_21)
                        return 0xFFFFFFFFLL;
                }
                value_26 = (uint8)text_2[*(uint32 *)&text_3[4 * value_21 - 4] + value_20 - *(uint32 *)&text_3[4 * value_21 + 64] + 208];
                value_27 = value_26 >> 4;
                value_28 = value_26 & 0xF;
                if (value_28)
                    break;
                if (value_27 == 15) {
                    value_19 += 16;
                    if (value_19 < 64)
                        continue;
                }
                goto LABEL_70;
            }
            value_29 = value_19 + value_27;
            if (value_29 > 63)
                return 0xFFFFFFFFLL;
            value_30 = 0;
            value_31 = value_28;
            do {
                if (value_3) {
                    --value_3;
                } else {
                    value_32 = *((uint32 *)pointer_1 + 2);
                    value_33 = *((uint32 *)pointer_1 + 3);
                    value_6 = 0;
                    if (value_33 < value_32 && !*((uint32 *)pointer_1 + 6)) {
                        value_34 = *pointer_1;
                        value_35 = value_33 + 1LL;
                        *((uint32 *)pointer_1 + 3) = value_35;
                        value_6 = AT(uint8, value_34, value_33);
                        if (value_6 == 255) {
                            if ((int)value_35 >= value_32 || AT(uint8, value_34, value_35)) {
                                value_6 = 0;
                                *((uint32 *)pointer_1 + 6) = 1;
                            } else {
                                value_33 += 2;
                                value_6 = 255;
                            }
                            *((uint32 *)pointer_1 + 3) = value_33;
                        }
                    }
                    value_3 = 7;
                    *((uint32 *)pointer_1 + 4) = value_6;
                }
                --value_31;
                *((uint32 *)pointer_1 + 5) = value_3;
                value_30 = (2 * value_30) | (value_6 >> value_3) & 1;
            } while (value_31);
            value_36 = 1 << (value_28 - 1);
            value_37 = (-1 << value_28) | 1;
            if (value_30 >= value_36)
                value_37 = 0;
            value_38 = value_30 + value_37;
            value_19 = value_29 + 1;
            vector_40.m256_f32[pictures_data_3480530[value_29]] = (float)(value_38 * pointer_2[value_29]);
        } while (value_29 + 1 < 64);
    LABEL_70:
        current_jpeg_dct_table = jpeg_dct_table;
        vector_1 = pictures_block_54b1220;
        vector_2 = pictures_block_54b1240;
        vector_3 = pictures_block_54b1260;
        vector_4 = pictures_block_54b1280;
        vector_5 = pictures_block_54b12a0;
        vector_6 = pictures_block_54b12c0;
        vector_7 = pictures_block_54b12e0;
        value_39 = 0;
        *(uint128 *)vector_8.m256_f32 = 0u;
        *(uint64 *)&vector_8.m256_f32[4] = 0;
        *(uint64 *)&vector_8.m256_f32[6] = 0;
        do {
            vector_9.m256_f32[0] = vector_40.m256_f32[value_39];
            vector_9.m256_f32[1] = vector_9.m256_f32[0];
            vector_9.m256_f32[2] = vector_9.m256_f32[0];
            vector_9.m256_f32[3] = vector_9.m256_f32[0];
            vector_9.m256_f32[4] = vector_9.m256_f32[0];
            vector_9.m256_f32[5] = vector_9.m256_f32[0];
            vector_9.m256_f32[6] = vector_9.m256_f32[0];
            vector_9.m256_f32[7] = vector_9.m256_f32[0];
            vector_10.m256_f32[0] = vector_40.m256_f32[value_39 + 1];
            vector_10.m256_f32[1] = vector_10.m256_f32[0];
            vector_10.m256_f32[2] = vector_10.m256_f32[0];
            vector_10.m256_f32[3] = vector_10.m256_f32[0];
            vector_10.m256_f32[4] = vector_10.m256_f32[0];
            vector_10.m256_f32[5] = vector_10.m256_f32[0];
            vector_10.m256_f32[6] = vector_10.m256_f32[0];
            vector_10.m256_f32[7] = vector_10.m256_f32[0];
            vector_11.m256_f32[0] = vector_40.m256_f32[value_39 + 2];
            vector_11.m256_f32[1] = vector_11.m256_f32[0];
            vector_11.m256_f32[2] = vector_11.m256_f32[0];
            vector_11.m256_f32[3] = vector_11.m256_f32[0];
            vector_11.m256_f32[4] = vector_11.m256_f32[0];
            vector_11.m256_f32[5] = vector_11.m256_f32[0];
            vector_11.m256_f32[6] = vector_11.m256_f32[0];
            vector_11.m256_f32[7] = vector_11.m256_f32[0];
            vector_12.m256_f32[0] = vector_40.m256_f32[value_39 + 3];
            vector_12.m256_f32[1] = vector_12.m256_f32[0];
            vector_12.m256_f32[2] = vector_12.m256_f32[0];
            vector_12.m256_f32[3] = vector_12.m256_f32[0];
            vector_12.m256_f32[4] = vector_12.m256_f32[0];
            vector_12.m256_f32[5] = vector_12.m256_f32[0];
            vector_12.m256_f32[6] = vector_12.m256_f32[0];
            vector_12.m256_f32[7] = vector_12.m256_f32[0];
            vector_13 = v256_fmadd231ps(v256_fmadd231ps(v256_fmadd213ps(vector_9, current_jpeg_dct_table, vector_8), vector_1, vector_10),
                                        vector_2, vector_11);
            vector_11.m256_f32[0] = vector_40.m256_f32[value_39 + 4];
            vector_11.m256_f32[1] = vector_11.m256_f32[0];
            vector_11.m256_f32[2] = vector_11.m256_f32[0];
            vector_11.m256_f32[3] = vector_11.m256_f32[0];
            vector_11.m256_f32[4] = vector_11.m256_f32[0];
            vector_11.m256_f32[5] = vector_11.m256_f32[0];
            vector_11.m256_f32[6] = vector_11.m256_f32[0];
            vector_11.m256_f32[7] = vector_11.m256_f32[0];
            vector_14 = v256_fmadd231ps(vector_13, vector_3, vector_12);
            vector_12.m256_f32[0] = vector_40.m256_f32[value_39 + 5];
            vector_12.m256_f32[1] = vector_12.m256_f32[0];
            vector_12.m256_f32[2] = vector_12.m256_f32[0];
            vector_12.m256_f32[3] = vector_12.m256_f32[0];
            vector_12.m256_f32[4] = vector_12.m256_f32[0];
            vector_12.m256_f32[5] = vector_12.m256_f32[0];
            vector_12.m256_f32[6] = vector_12.m256_f32[0];
            vector_12.m256_f32[7] = vector_12.m256_f32[0];
            vector_15 = v256_fmadd231ps(vector_14, vector_4, vector_11);
            vector_11.m256_f32[0] = vector_40.m256_f32[value_39 + 6];
            vector_11.m256_f32[1] = vector_11.m256_f32[0];
            vector_11.m256_f32[2] = vector_11.m256_f32[0];
            vector_11.m256_f32[3] = vector_11.m256_f32[0];
            vector_11.m256_f32[4] = vector_11.m256_f32[0];
            vector_11.m256_f32[5] = vector_11.m256_f32[0];
            vector_11.m256_f32[6] = vector_11.m256_f32[0];
            vector_11.m256_f32[7] = vector_11.m256_f32[0];
            vector_16 = v256_fmadd231ps(vector_15, vector_5, vector_12);
            vector_12.m256_f32[0] = vector_40.m256_f32[value_39 + 7];
            vector_12.m256_f32[1] = vector_12.m256_f32[0];
            vector_12.m256_f32[2] = vector_12.m256_f32[0];
            vector_12.m256_f32[3] = vector_12.m256_f32[0];
            vector_12.m256_f32[4] = vector_12.m256_f32[0];
            vector_12.m256_f32[5] = vector_12.m256_f32[0];
            vector_12.m256_f32[6] = vector_12.m256_f32[0];
            vector_12.m256_f32[7] = vector_12.m256_f32[0];
            *(Vec256 *)((char *)&vector_48 + value_39 * 4) =
                v256_fmadd231ps(v256_fmadd231ps(vector_16, vector_6, vector_11), vector_7, vector_12);
            value_39 += 8;
        } while (value_39 != 64);
        vector_17 = vector_48;
        vector_25.m256_f32[0] = 128.5;
        vector_25.m256_f32[1] = 128.5;
        vector_25.m256_f32[2] = 128.5;
        vector_25.m256_f32[3] = 128.5;
        vector_25.m256_f32[4] = 128.5;
        vector_25.m256_f32[5] = 128.5;
        vector_25.m256_f32[6] = 128.5;
        vector_25.m256_f32[7] = 128.5;
        vector_26.m256_f32[0] = 255.0;
        vector_26.m256_f32[1] = 255.0;
        vector_26.m256_f32[2] = 255.0;
        vector_26.m256_f32[3] = 255.0;
        vector_26.m256_f32[4] = 255.0;
        vector_26.m256_f32[5] = 255.0;
        vector_26.m256_f32[6] = 255.0;
        vector_26.m256_f32[7] = 255.0;
        *(uint128 *)vector_27.m256_f32 = 0u;
        *(uint64 *)&vector_27.m256_f32[4] = 0;
        *(uint64 *)&vector_27.m256_f32[6] = 0;
        pointer_3 = (uint64 *)(AT(uint64, arg_1, 40) + ((arg_3 * (int64)AT(int, arg_1, 24)) << 6) + 8LL * arg_2);
        value_40 = -8;
        result = 0;
        do {
            vector_28.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 8);
            vector_28.m256_f32[1] = vector_28.m256_f32[0];
            vector_28.m256_f32[2] = vector_28.m256_f32[0];
            vector_28.m256_f32[3] = vector_28.m256_f32[0];
            vector_28.m256_f32[4] = vector_28.m256_f32[0];
            vector_28.m256_f32[5] = vector_28.m256_f32[0];
            vector_28.m256_f32[6] = vector_28.m256_f32[0];
            vector_28.m256_f32[7] = vector_28.m256_f32[0];
            vector_29.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 16);
            vector_29.m256_f32[1] = vector_29.m256_f32[0];
            vector_29.m256_f32[2] = vector_29.m256_f32[0];
            vector_29.m256_f32[3] = vector_29.m256_f32[0];
            vector_29.m256_f32[4] = vector_29.m256_f32[0];
            vector_29.m256_f32[5] = vector_29.m256_f32[0];
            vector_29.m256_f32[6] = vector_29.m256_f32[0];
            vector_29.m256_f32[7] = vector_29.m256_f32[0];
            vector_30.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 32);
            vector_30.m256_f32[1] = vector_30.m256_f32[0];
            vector_30.m256_f32[2] = vector_30.m256_f32[0];
            vector_30.m256_f32[3] = vector_30.m256_f32[0];
            vector_30.m256_f32[4] = vector_30.m256_f32[0];
            vector_30.m256_f32[5] = vector_30.m256_f32[0];
            vector_30.m256_f32[6] = vector_30.m256_f32[0];
            vector_30.m256_f32[7] = vector_30.m256_f32[0];
            vector_31 = v256_fmadd231ps(v256_fmadd213ps(vector_28, vector_17, vector_25), vector_18, vector_29);
            vector_29.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 24);
            vector_29.m256_f32[1] = vector_29.m256_f32[0];
            vector_29.m256_f32[2] = vector_29.m256_f32[0];
            vector_29.m256_f32[3] = vector_29.m256_f32[0];
            vector_29.m256_f32[4] = vector_29.m256_f32[0];
            vector_29.m256_f32[5] = vector_29.m256_f32[0];
            vector_29.m256_f32[6] = vector_29.m256_f32[0];
            vector_29.m256_f32[7] = vector_29.m256_f32[0];
            vector_32 = v256_fmadd231ps(vector_31, vector_19, vector_29);
            vector_29.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 48);
            vector_29.m256_f32[1] = vector_29.m256_f32[0];
            vector_29.m256_f32[2] = vector_29.m256_f32[0];
            vector_29.m256_f32[3] = vector_29.m256_f32[0];
            vector_29.m256_f32[4] = vector_29.m256_f32[0];
            vector_29.m256_f32[5] = vector_29.m256_f32[0];
            vector_29.m256_f32[6] = vector_29.m256_f32[0];
            vector_29.m256_f32[7] = vector_29.m256_f32[0];
            vector_33 = v256_fmadd231ps(vector_32, vector_20, vector_30);
            vector_30.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 40);
            vector_30.m256_f32[1] = vector_30.m256_f32[0];
            vector_30.m256_f32[2] = vector_30.m256_f32[0];
            vector_30.m256_f32[3] = vector_30.m256_f32[0];
            vector_30.m256_f32[4] = vector_30.m256_f32[0];
            vector_30.m256_f32[5] = vector_30.m256_f32[0];
            vector_30.m256_f32[6] = vector_30.m256_f32[0];
            vector_30.m256_f32[7] = vector_30.m256_f32[0];
            vector_34 = v256_fmadd231ps(vector_33, vector_21, vector_30);
            vector_30.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 64);
            vector_30.m256_f32[1] = vector_30.m256_f32[0];
            vector_30.m256_f32[2] = vector_30.m256_f32[0];
            vector_30.m256_f32[3] = vector_30.m256_f32[0];
            vector_30.m256_f32[4] = vector_30.m256_f32[0];
            vector_30.m256_f32[5] = vector_30.m256_f32[0];
            vector_30.m256_f32[6] = vector_30.m256_f32[0];
            vector_30.m256_f32[7] = vector_30.m256_f32[0];
            vector_35 = v256_fmadd231ps(vector_34, vector_22, vector_29);
            vector_29.m256_f32[0] = *((float *)&jpeg_dct_table + value_40 + 56);
            vector_29.m256_f32[1] = vector_29.m256_f32[0];
            vector_29.m256_f32[2] = vector_29.m256_f32[0];
            vector_29.m256_f32[3] = vector_29.m256_f32[0];
            vector_29.m256_f32[4] = vector_29.m256_f32[0];
            vector_29.m256_f32[5] = vector_29.m256_f32[0];
            vector_29.m256_f32[6] = vector_29.m256_f32[0];
            vector_29.m256_f32[7] = vector_29.m256_f32[0];
            ++value_40;
            vector_36 = v256_fmadd231ps(v256_fmadd231ps(vector_35, vector_23, vector_29), vector_24, vector_30);
            vector_37 = v256_cmpltps(vector_36, vector_27);
            vector_38 = v256_cvttps2dq(v256_minps(vector_26, vector_36));
            vector_39 = v_packssdw(*(Vec128 *)vector_37.m256_f32, *(Vec128 *)&vector_37.m256_f32[4]);
            *pointer_3 = v_pblendvb(v_punpckldq(v_pshufb(*(Vec128 *)vector_38.m256i_i8, (Vec128)0xC080400u),
                                                v_pshufb(*(Vec128 *)&vector_38.m256i_u64[2], (Vec128)0xC080400u)),
                                    (Vec128)0LL, v_packsswb(vector_39, vector_39))
                             .m128i_u64[0];
            pointer_3 += AT(int, arg_1, 24);
        } while (value_40);
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Stops the header picture thread and frees its buffers.
int64 stop_header_picture_thread_92750(void) {
    int64 result;

    if (data_44953cc) {
        data_44953c8 = 0;
        pthread_join(data_44953c0, 0);
        data_44953cc = 0;
    }
    reset_header_media_state_97b80();
    header_video_address_v1003 = 0;
    is_header_thread_running_v1003 = 0;
    return result;
}

extern Vec256 ymmword_4495450;
extern Vec256 ymmword_4495430;
extern Vec256 ymmword_4495410;
extern Vec256 ymmword_44976F8;
extern Vec256 ymmword_44976D8;
extern Vec256 ymmword_44976B8;
extern Vec256 ymmword_4497558;
extern Vec256 ymmword_44975B8;
extern Vec256 ymmword_4497478;
extern Vec256 ymmword_44974D8;
extern Vec256 ymmword_4497538;

// Thread that loads header pictures and videos and feeds their frames to the menu.
void *run_header_picture_thread_949b0() {
    int16 value_1; // fps OVERLAPPED
    uint32 value_2;
    uint64 value_3;
    void *current_header_video_address_v1003;
    int game_memory_81670;
    uint32 game_memory_direct;
    int value_4; // r8d OVERLAPPED
    uint64 value_5;
    Vec128 game_memory_direct_2;
    int128 wide_1;
    int64 value_6;
    uint64 value_7;
    int game_memory_direct_3;
    int value_8;
    int value_9;
    uint64 current_close_memory_video;
    int64 value_10; // r14 OVERLAPPED
    int64 value_11; // r15 OVERLAPPED
    char value_12;
    int value_13;
    int value_14;
    int64 value_15; // r13 OVERLAPPED
    int64 value_16; // r12 OVERLAPPED
    int64 value_17;
    int64 value_18;
    int64 TscFrequency;
    int128 wide_2; // rdx OVERLAPPED
    uint64 value_19;
    uint64 value_20;
    int64 value_21;
    void *pointer_1;
    bool value_22;
    bool value_23;
    int value_24;
    uint32 value_25;
    int value_26;
    char *text;
    uint64 value_27;
    uint64 value_28;
    bool value_29;
    uint64 value_30;
    uint64 value_31;
    int *current_header_ring_position_v1003;
    uint32 value_32;
    uint64 value_33;
    uint64 value_34;
    int64 value_35;
    uint32 current_header_ring_position_v1003_2;
    int64 value_36;
    uint64 *pointer_2;
    int value_37;
    bool value_38;
    uint32 current_header_ring_position_v1003_3;
    int value_39;
    bool value_40;
    uint32 current_header_ring_position_v1003_4;
    void *memory_video;
    uint32 value_41;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    int64 value_42;
    uint32 value_43;
    int current_header_ring_position_v1003_5;
    bool value_44;
    char *text_2;
    char *text_3;
    uint64 *pointer_7;
    int64 value_45;
    int value_46;
    char value_47;
    int64 value_48;
    char *text_1;
    int *pointer_8;
    uint32 value_49;
    int value_50;
    int value_51;
    int value_52;
    int64 value_53;
    int64 value_54;
    int value_55;
    uint32 value_56;
    int64 value_57;
    int value_58;
    uint32 value_59;
    uint16 value_60;
    uint32 value_61;
    uint32 value_62;
    uint32 value_63;
    uint64 value_64;
    uint32 value_65;
    uint32 value_66;
    int current_header_picture_count_v1003;
    uint32 *pointer_9;
    int64 value_67;
    uint32 value_68;
    char value_69;
    char value_70;
    uint32 *pointer_10;
    char value_71;
    int64 value_72;
    char value_73;
    char value_74;
    uint32 *pointer_11;
    int64 value_75;
    Vec256 *current_header_animation_a_v1003;
    int *pointer_12;
    char value_76;
    int64 value_77;
    char *text_4;
    char *text_5;
    uint32 *pointer_13;
    int64 value_78;
    int64 value_79;
    uint32 value_80;
    int64 value_81;
    int64 value_82;
    int gif_decode_next_frame_2;
    int64 value_83;
    uint64 value_84;
    uint64 value_85;
    uint64 value_86;
    int value_87;
    int value_88;
    uint32 *pointer_14;
    void *pointer_15;
    int value_89;
    int64 value_90;
    void **pointer_16;
    void **pointer_17;
    int value_91;
    void *header_picture_9aa90;
    int64 value_92;
    char *text_6;
    void **pointer_18;
    uint32 *pointer_19;
    uint32 *pointer_20;
    int64 text_7;
    int64 value_93;
    int game_memory_direct_4;
    uint64 value_94;
    int64 value_95;
    char *text_8;
    uint64 value_96;
    uint64 value_97;
    int64 value_98;
    int64 value_99;
    int64 value_100;
    int value_101;
    uint64 value_102;
    uint64 value_103;
    int value_104;
    uint64 value_105;
    int write_picture_memory_2;
    int value_106;
    int64 value_107;
    int64 text_9;
    int64 value_108;
    uint64 value_109;
    void *pointer_21;
    int game_memory_direct_5;
    int value_110;
    int64 value_111;
    uint32 value_112;
    int64 value_113;
    int *pointer_22;
    int value_114;
    int64 value_115;
    int value_116;
    uint32 value_117;
    void *pointer_23;
    void *pointer_24;
    uint32 *malloc_thunk_2;
    uint32 *malloc_thunk_3;
    int64 decode_picture_file_2;
    uint32 *malloc_thunk_4;
    int64 value_118;
    int64 decode_picture_file_3;
    int value_119;
    int value_120;
    int value_121;
    char *current_header_video_address_v1003_2;
    char *text_10;
    int value_122;
    char *text_11;
    char *text_12;
    void *pointer_25;
    void *pointer_26;
    int value_123;
    uint64 value_124;
    uint64 value_125;
    int64 current_header_next_frame_at_v1003;
    void *malloc_thunk_5;
    void *pointer_27;
    uint32 value_126;
    int64 value_127;
    int64 malloc_thunk_6;
    int64 malloc_thunk_7;
    int gif_open_2;
    int gif_open_3;
    int64 value_128;
    uint64 value_129;
    uint32 value_130;
    char *text_13;
    int64 value_131;
    char *text_14;
    char *text_15;
    int gif_decode_next_frame_3;
    int64 value_132;
    uint8 *pointer_28;
    uint8 *pointer_29;
    uint32 value_133;
    void *malloc_thunk_8;
    int value_134;
    int value_135;
    int value_136;
    int value_137;
    int value_138;
    int64 value_139;
    int current_header_video_address_v1003_3;
    uint32 *pointer_30;
    int64 value_140;
    int64 current_header_video_address_v1003_4;
    char *text_16;
    uint64 value_141;
    int64 value_142;
    int value_143;
    int value_144;
    int value_145;
    int64 value_146;
    int value_147;
    int value_148;
    int current_header_picture_table_v1003;
    int64 value_149;
    int *current_header_picture_table_v1003_2;
    int value_150;
    uint64 value_151;
    int64 value_152;
    int64 value_153;
    int game_memory_direct_6;
    uint32 value_154;
    int64 current_header_video_address_v1003_5;
    uint64 value_155;
    int *current_header_ring_position_v1003_6;
    uint32 value_156;
    int header_video_frame_total_v1003_2;
    uint64 value_157;
    void *pointer_31;
    int game_memory_direct_7;
    int value_158;
    int64 value_159;
    int128 wide_3; // rdx OVERLAPPED
    Vec128 current_close_memory_video_2;
    uint64 current_close_memory_video_3;
    uint64 value_160;
    int64 value_161;
    char *text_17;
    int64 value_162;
    int32 value_163;
    Vec128 vector_1;
    int value_164;
    int value_165;
    char value_166;
    uint16 value_167;
    uint16 value_168;
    int value_169;
    char value_170;
    uint16 value_171;
    uint16 value_172;
    uint64 value_173;
    uint32 value_174;
    uint64 value_175;
    uint64 value_176;
    int64 text_18;
    int64 value_177;
    uint64 buffer_1[2];
    uint64 value_178;
    uint64 current_header_next_frame_at_v1003_2;
    uint64 value_179;
    int value_180;
    uint64 value_181;
    int *pointer_32;
    uint64 value_182;
    uint64 value_183;
    int value_184;
    uint64 value_185;
    int64 current_header_video_address_v1003_6;
    int value_186;
    int value_187;
    uint64 value_188;
    uint64 value_189;
    uint64 value_190;
    int *current_header_ring_position_v1003_7;
    uint64 value_191;
    uint8 value_192;

    // Never set in the original either: leftovers of the registers.
    value_45 = 0;
    while (data_44953c8) {
        clock_gettime(4, &value_175);
        value_3 = 1000 * value_175 + value_176 / 0xF4240;
        value_185 = value_3;
        if (value_3 < header_next_check_at_v1003) {
            current_header_video_address_v1003 = (void *)header_video_address_v1003;
            if (!header_video_address_v1003)
                goto LABEL_3;
            goto LABEL_17;
        }
        header_next_check_at_v1003 = value_3 + 250;
        if (is_direct_memory_access_enabled_v1003)
            game_memory_81670 = copy_game_memory_direct_944a0((void *)(header_box_address_v1003 + 65424), (uint32)&value_175, 16, 0);
        else
            game_memory_81670 =
                read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)header_box_address_v1003 + 65424, &value_175, 16);
        current_header_video_address_v1003 = (void *)value_176;
        if ((game_memory_81670 | (uint32)value_175 ^ 0x31425048) != 0 || value_176 < 0x10000) {
            current_header_video_address_v1003 = 0;
            value_176 = 0;
            if (header_video_address_v1003)
                goto LABEL_13;
        } else if (value_176 != header_video_address_v1003) {
        LABEL_13:
            reset_header_media_state_97b80();
            current_header_video_address_v1003 = (void *)value_176;
            header_video_address_v1003 = value_176;
            is_header_thread_running_v1003 = 0;
            if (!value_176)
                goto LABEL_3;
            goto LABEL_17;
        }
        if (!current_header_video_address_v1003) {
        LABEL_3:
            value_2 = 250000;
            goto LABEL_4;
        }
    LABEL_17:
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct = copy_game_memory_direct_944a0(current_header_video_address_v1003, (uint32)&value_163, 80, 0);
        else
            game_memory_direct =
                read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)current_header_video_address_v1003, &value_163, 80);
        game_memory_direct_2 = (Vec128)game_memory_direct;
        game_memory_direct_2.m128i_i32[1] = value_163;
        wide_1 = *(uint128 *)&PUT_DOWN(v_punpcklqdq(game_memory_direct_2, vector_1)) ^ pictures_block_ab7680;
        if (!v_ptestz((Vec128)wide_1, (Vec128)wide_1)) {
            if (is_header_thread_running_v1003)
                log_printf_7eef0("hdrpic: block 0x%lx not ours any more, let go", header_video_address_v1003);
            reset_header_media_state_97b80();
            is_header_thread_running_v1003 = 0;
            header_video_address_v1003 = 0;
            LOW32(value_6) = 250;
            header_next_check_at_v1003 = value_185 + 250;
            goto LABEL_24;
        }
        if (!is_header_thread_running_v1003) {
            *(uint64 *)&wide_1 = 0;
            *(uint128 *)ymmword_4495410.m256_f32 = 0u;
            *(uint128 *)&ymmword_4495410.m256_f32[4] = 0u;
            *(uint128 *)ymmword_4495450.m256_f32 = 0u;
            *(uint128 *)&ymmword_4495450.m256_f32[4] = 0u;
            *(uint128 *)ymmword_4495430.m256_f32 = 0u;
            *(uint128 *)&ymmword_4495430.m256_f32[4] = 0u;
            LOW32(ymmword_4495410.m256_f32[1]) = 1;
            if (is_direct_memory_access_enabled_v1003)
                game_memory_direct_3 = copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4096),
                                                                     (uint32)&header_picture_list_state_v1003, 96, 1);
            else
                game_memory_direct_3 = write_game_memory_83b50(
                    (void *)(uint32)game_process_pid_v1003, (int)header_video_address_v1003 + 4096, &header_picture_list_state_v1003, 96);
            LOW32(value_6) = 250;
            if (game_memory_direct_3)
                goto LABEL_24;
            ymmword_4495410.m256_f32[0] = 9.1174627e11;
            if (is_direct_memory_access_enabled_v1003)
                copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4096), (uint32)&header_picture_list_state_v1003, 4, 1);
            else
                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, header_video_address_v1003 + 4096,
                                        &header_picture_list_state_v1003, 4);
            value_21 = value_185;
            value_175 = 1145656904;
            pointer_1 = (void *)(header_video_address_v1003 + 6144);
            if (is_direct_memory_access_enabled_v1003)
                copy_game_memory_direct_944a0(pointer_1, (uint32)&value_175, 8, 1);
            else
                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_1, &value_175, 8);
            is_header_thread_running_v1003 = 1;
            header_frame_number_v1003 = value_164 - 1;
            header_last_selection_v1003 = vector_1.m128i_i32[2];
            header_frame_time_v1003 = value_21;
            log_printf_7eef0("hdrpic: block 0x%lx taken", header_video_address_v1003);
        }
        value_7 = value_185;
        if (vector_1.m128i_i32[2] != header_last_selection_v1003) {
            header_last_selection_v1003 = vector_1.m128i_i32[2];
            header_frame_time_v1003 = value_185;
        }
        if (value_185 >= pictures_long_44953f0) {
            pictures_long_44953f0 = value_185 + 250;
            ++LOW32(ymmword_4495410.m256_f32[2]);
            if (is_direct_memory_access_enabled_v1003)
                copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4104), (uint32)&ymmword_4495410.m256_f32[2], 4, 1);
            else
                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, header_video_address_v1003 + 4104,
                                        (int64)&ymmword_4495410.m256_f32[2], 4);
        }
        if (value_164 != header_frame_number_v1003) {
            header_frame_number_v1003 = value_164;
            publish_header_picture_list_97cf0();
            if (LOW32(ymmword_4497478.m256_f32[0])) {
                if (!LOW32(ymmword_4497558.m256_f32[0]))
                    goto LABEL_79;
            } else {
                *(uint64 *)ymmword_4497478.m256_f32 = 0;
                if (!LOW32(ymmword_4497558.m256_f32[0]))
                LABEL_79:
                    ymmword_4497558.m256_f32[1] = 0.0;
            }
        }
        value_184 = 0;
        value_187 = 0;
        value_178 = value_7 - header_frame_time_v1003;
        if (value_166 != 2 || value_165 != -609068393 || !value_167 || !value_168) {
            LOW32(buffer_1[0]) = 0;
        LABEL_53:
            value_11 = 0;
            value_12 = 1;
            value_10 = 0;
            LOW32(current_close_memory_video) = 0;
            if (value_170 != 2)
                goto LABEL_67;
            goto LABEL_54;
        }
        LOW32(buffer_1[0]) = BYTE2(header_video_flags_v1003) == 0;
        if (BYTE2(header_video_flags_v1003))
            goto LABEL_53;
        value_8 = 2;
        value_9 = value_168;
        LOW32(current_close_memory_video) = 1;
        if (value_167 >= 3u)
            value_8 = value_167;
        value_10 = value_8 & 0xFFFFFFFE;
        if (value_167 >= 0x325u)
            value_10 = 806;
        if (value_168 < 3u)
            value_9 = 2;
        LOW16(value_184) = value_10;
        value_11 = value_9 & 0xFFFFFFFE;
        if (value_168 >= 0xD9u)
            value_11 = 218;
        value_12 = 0;
        LOW16(value_187) = value_11;
        if (value_170 != 2) {
        LABEL_67:
            HIGH32(buffer_1[0]) = 0;
            goto LABEL_68;
        }
    LABEL_54:
        if (value_169 != -557141567 || !value_171 || !value_172)
            goto LABEL_67;
        HIGH32(buffer_1[0]) = BYTE3(header_video_flags_v1003) == 0;
        if (!BYTE3(header_video_flags_v1003)) {
            value_13 = 2;
            value_14 = value_172;
            if (value_171 >= 3u)
                value_13 = value_171;
            value_15 = value_13 & 0xFFFFFFFE;
            if (value_171 >= 0x325u)
                value_15 = 806;
            if (value_172 < 3u)
                value_14 = 2;
            HIGH16(value_184) = value_15;
            value_16 = value_14 & 0xFFFFFFFE;
            value_17 = 1;
            if (value_172 >= 0x4Bu)
                value_16 = 76;
            HIGH16(value_187) = value_16;
            goto LABEL_74;
        }
    LABEL_68:
        value_17 = 0;
        value_15 = 0;
        value_16 = 0;
        if (value_12) {
            if ((uint16)header_video_flags_v1003 || is_header_video_open_v1003) {
                value_18 = 250;
                value_175 = 0;
                value_186 = 0;
                if ((uint16)header_video_flags_v1003)
                    ((int64 (*)())publish_video_ring_981f0)(&value_175, &value_186, &value_186, 0);
                current_close_memory_video = (uint64)close_memory_video;
                close_memory_video(header_video_clock_a_v1003);
                free_thunk(header_video_buffer_v1003);
                header_video_clock_a_v1003 = 0;
                header_video_buffer_v1003 = 0;
                LOW8(header_video_flags_v1003) = 0;
                close_memory_video(header_video_clock_b_v1003);
                free_thunk(header_video_ring_header_v1003);
                *(uint64 *)&wide_1 = 0;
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
                goto LABEL_179;
            }
        LABEL_104:
            value_18 = 250;
            goto LABEL_179;
        }
    LABEL_74:
        if (header_video_tsc_rate_v1003)
            goto LABEL_95;
        LOW32(value_190) = value_17;
        if (!0x56C5270LL) {
            header_video_tsc_rate_v1003 = 0;
        LABEL_85:
            LOW32(current_header_ring_position_v1003_7) = current_close_memory_video;
            clock_gettime(4, &value_175);
            current_header_next_frame_at_v1003_2 = value_175;
            wide_2 = value_176 >> 3;
            *(int128 *)((char *)&wide_2 - 8) = 0x20C49BA5E353F7CFuLL;
            value_181 = (uint64)((wide_2 * (uint128)0x20C49BA5E353F7CFuLL) >> 64) >> 4;
            value_19 = __rdtsc();
            value_191 = (uint32)value_19;
            usleep(0xC350u);
            __rdtsc();
            clock_gettime(4, &value_175);
            value_20 = ((uint64)(((value_176 >> 3) * (uint128)0LL) >> 64) >> 4) - value_181 +
                       1000000 * (value_175 - current_header_next_frame_at_v1003_2);
            if (HIGH32(value_20))
                TscFrequency = 0 / value_20;
            else
                TscFrequency = 0 / (uint32)value_20;
            LOW32(current_close_memory_video) = (uint32)current_header_ring_position_v1003_7;
            header_video_tsc_rate_v1003 = TscFrequency;
            goto LABEL_94;
        }
        TscFrequency = sceKernelGetTscFrequency();
        header_video_tsc_rate_v1003 = TscFrequency;
        if (!TscFrequency)
            goto LABEL_85;
    LABEL_94:
        log_printf_7eef0("hdrpic: TSC %lu Hz", TscFrequency);
        value_17 = (uint32)value_190;
    LABEL_95:
        if ((uint32)current_close_memory_video != (uint8)header_video_flags_v1003 ||
            (wide_1 =
                 (int128)AS(long, v_pmovsxwd(v_pcmpeqw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint32)value_10, *(Vec128 *)(&value_10 - 1), 1),
                                                                         *(Vec128 *)(&value_1 - 4), 2),
                                                                *(Vec128 *)(&value_15 - 1), 3),
                                                       (Vec128)(uint64) * (&header_video_ring_header_v1003 + 3)))),
             (uint8)mm_movemask_ps((Vec128)wide_1) != 15) ||
            (uint32)value_17 != BYTE1(header_video_flags_v1003)) {
            ((int64 (*)())publish_video_ring_981f0)(buffer_1, &value_184, &value_187, value_17);
            if (!*((uint32 *)&header_video_ring_header_v1003 + 3))
                goto LABEL_104;
        }
        value_22 = value_178 >= 0xBB8;
        value_23 = (value_174 & 1) == 0;
        value_24 = (value_174 >> 1) + 1;
        value_4 = header_ring_slot_count_v1003[0];
        if (is_header_video_open_v1003 != 0 && is_header_reload_active_v1003 == 0) {
            value_25 = value_174 + 1;
            if ((int)(value_174 + 1 - 2 * header_ring_slot_count_v1003[0]) >= 0)
                is_header_reload_requested_v1003 = 1;
            value_26 = 0;
            if (value_24 == header_ring_slot_count_v1003[0])
                goto LABEL_111;
        LABEL_109:
            header_ring_slot_count_v1003[0] = (value_174 >> 1) + 1;
            value_26 = 1;
            is_header_reload_active_v1003 = is_header_reload_requested_v1003 != 0;
            header_ring_position_v1003 = 0;
            is_header_video_open_v1003 = 1;
            if (is_header_reload_requested_v1003)
                goto LABEL_113;
            goto LABEL_110;
        }
        if (!is_header_video_open_v1003 || value_24 != header_ring_slot_count_v1003[0])
            goto LABEL_109;
        value_26 = 0;
        if (is_header_reload_active_v1003)
            goto LABEL_113;
    LABEL_110:
        value_25 = value_174 + 1;
    LABEL_111:
        if ((int)(value_25 + 2 * ~(value_174 >> 1)) >= 0)
            is_header_reload_requested_v1003 = 1;
    LABEL_113:
        if (value_26) {
            *(uint64 *)&wide_1 = 0;
            *(uint128 *)&ymmword_44976F8.m256_f32[4] = 0u;
            header_video_slot_tail_v1003 = 0u;
            *(uint128 *)&ymmword_44976D8.m256_f32[4] = 0u;
            *(uint128 *)ymmword_44976F8.m256_f32 = 0u;
            *(uint128 *)&ymmword_44976B8.m256_f32[4] = 0u;
            *(uint128 *)ymmword_44976D8.m256_f32 = 0u;
            *(&header_video_ring_size_v1003 + 1) = 0u;
            *(uint128 *)ymmword_44976B8.m256_f32 = 0u;
            if (is_direct_memory_access_enabled_v1003)
                copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 6184), (uint32)&header_video_ring_size_v1003 + 16, 128,
                                              1);
            else
                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, header_video_address_v1003 + 6184,
                                        (int64)&header_video_ring_size_v1003 + 16, 128);
            text = "loop";
            if (!is_header_reload_active_v1003)
                text = "intro";
            log_printf_7eef0("hdrpic: video %s for open %u (intro played: %d)", text, (uint32)header_ring_slot_count_v1003[0],
                             (uint8)is_header_reload_requested_v1003, 0.0);
        }
        value_27 = 0;
        LOW8(current_close_memory_video) = value_22 || value_23;
        if (!(uint8)current_close_memory_video) {
            value_28 = __rdtsc();
            if (header_video_tsc_rate_v1003) {
                value_29 = value_28 <= value_173;
                value_30 = value_28 - value_173;
                if (!value_29) {
                    value_31 = 30 * value_30;
                    if ((header_video_tsc_rate_v1003 | value_31) >> 32)
                        value_27 = value_31 / header_video_tsc_rate_v1003;
                    else
                        value_27 = (uint32)value_31 / (uint32)header_video_tsc_rate_v1003;
                }
            }
        }
        if (header_next_frame_at_v1003 <= value_185) {
            current_header_ring_position_v1003 = (int *)(uint32)header_ring_position_v1003;
            if ((uint32)value_27 >= header_ring_position_v1003 + 900 &&
                ((uint32)header_ring_position_v1003 > 0x383 || is_header_reload_active_v1003 == 1)) {
                current_header_ring_position_v1003 =
                    (int *)(900 * (((int)value_27 - header_ring_position_v1003) / 0x384u) + header_ring_position_v1003);
                header_ring_position_v1003 += 900 * (((int)value_27 - header_ring_position_v1003) / 0x384u);
            }
            value_32 = *((uint32 *)&header_video_ring_header_v1003 + 3) + value_27 - 2;
            if ((uint32)current_header_ring_position_v1003 <= value_32) {
                value_188 = 0;
                value_181 = value_27;
                LOW8(pointer_32) = current_close_memory_video;
                current_header_video_address_v1003_6 = *((uint32 *)&header_video_ring_header_v1003 + 3);
                LOW32(value_182) = *((uint32 *)&header_video_ring_header_v1003 + 3) + value_27 - 2;
                while (2) {
                    current_close_memory_video = (uint64)&value_175;
                    current_header_ring_position_v1003_7 = current_header_ring_position_v1003;
                    clock_gettime(4, &value_175);
                    current_header_ring_position_v1003_2 = (uint32)current_header_ring_position_v1003_7;
                    value_36 = 0;
                    value_37 = (uint32)current_header_ring_position_v1003_7 - 900;
                    value_183 = value_175;
                    pointer_2 = &value_175;
                    value_179 = value_176;
                    LOW32(value_189) = (uint32)current_header_ring_position_v1003_7 - 900;
                    LOW8(value_37) = 1;
                    do {
                        if (*((uint8 *)&header_ring_slot_count_v1003[12] + value_36)) {
                            value_191 = (uint64)pointer_2;
                            LOW32(value_190) = value_37;
                            if (current_header_ring_position_v1003_2 >= (uint32)value_27)
                                current_header_next_frame_at_v1003_2 = *(uint64 *)&header_ring_slot_count_v1003[2 * value_36 + 14];
                            else
                                current_header_next_frame_at_v1003_2 = 0;
                            current_header_ring_position_v1003_3 = current_header_ring_position_v1003_2;
                            value_39 = 0;
                            value_40 = current_header_ring_position_v1003_2 < 0x384 && is_header_reload_active_v1003 == 0;
                            if (!value_40) {
                                current_header_ring_position_v1003_4 = current_header_ring_position_v1003_2;
                                value_39 = 1;
                                if (!is_header_reload_active_v1003)
                                    current_header_ring_position_v1003_4 = value_189;
                                current_header_ring_position_v1003_3 = current_header_ring_position_v1003_4 % 0x384;
                            }
                            memory_video = *(void **)&header_ring_slot_count_v1003[2 * value_36 + 4];
                            if (!memory_video || header_ring_slot_count_v1003[value_36 + 8] != value_39 ||
                                (value_41 = header_ring_slot_count_v1003[value_36 + 10], value_41 > current_header_ring_position_v1003_3)) {
                                close_memory_video(*(uint64 **)&header_ring_slot_count_v1003[2 * value_36 + 4]);
                                value_38 = (value_190 & 1) == 0;
                                pointer_3 = &pictures_data_22bda40;
                                pointer_4 = &pictures_data_230912c;
                                pointer_5 = &pictures_data_21c9a50;
                                pointer_6 = &pictures_data_2217c85;
                                *(uint64 *)&header_ring_slot_count_v1003[2 * value_36 + 4] = 0;
                                if (!value_38) {
                                    pointer_3 = &data_2217c90;
                                    pointer_4 = &data_22bda3a;
                                    pointer_5 = &data_21130a0;
                                    pointer_6 = &data_21c9a41;
                                }
                                if (!value_40) {
                                    pointer_5 = pointer_3;
                                    pointer_6 = pointer_4;
                                }
                                value_42 = pointer_6 - pointer_5;
                                if (!value_42)
                                    goto LABEL_169;
                                memory_video = (void *)open_memory_video(pointer_5, value_42, &value_175, &value_186);
                                *(uint64 *)&header_ring_slot_count_v1003[2 * value_36 + 4] = memory_video;
                                if (!memory_video)
                                    goto LABEL_169;
                                value_41 = 0;
                                header_ring_slot_count_v1003[value_36 + 8] = value_39;
                                header_ring_slot_count_v1003[value_36 + 10] = 0;
                            }
                            if (value_41 < current_header_ring_position_v1003_3) {
                                while ((uint32)decode_next_video_frame(*(void **)&header_ring_slot_count_v1003[2 * value_36 + 4], 0, 0,
                                                                       0) == 1) {
                                    value_43 = header_ring_slot_count_v1003[value_36 + 10] + 1;
                                    header_ring_slot_count_v1003[value_36 + 10] = value_43;
                                    if (value_43 >= current_header_ring_position_v1003_3) {
                                        memory_video = *(void **)&header_ring_slot_count_v1003[2 * value_36 + 4];
                                        goto LABEL_140;
                                    }
                                }
                            LABEL_169:
                                text_2 = "decode";
                                text_3 = "footer";
                                if ((uint32)current_header_ring_position_v1003_7 < (uint32)value_181)
                                    text_2 = "decode (catching up)";
                                *(uint64 *)&wide_1 = v_pmovzxbd((Vec128)(uint64)header_video_flags_v1003).m128i_u64[0];
                                value_175 = wide_1;
                                if ((value_190 & 1) != 0)
                                    text_3 = "header";
                                log_printf_7eef0("hdrpic: %s video failed (%s): its picture instead", text_3, text_2);
                                *((uint8 *)&header_ring_slot_count_v1003[12] + value_36 + 2) = 1;
                                pointer_7 = *(uint64 **)&header_ring_slot_count_v1003[2 * value_36 + 4];
                                *(uint32 *)value_191 = 0;
                                close_memory_video(pointer_7);
                                *(uint64 *)&header_ring_slot_count_v1003[2 * value_36 + 4] = 0;
                                ((int64 (*)())publish_video_ring_981f0)(&value_175, &header_video_ring_header_v1003 + 3,
                                                                        (char *)&header_video_ring_header_v1003 + 28, value_45);
                                value_18 = 5;
                                goto LABEL_179;
                            }
                        LABEL_140:
                            if ((uint32)decode_next_video_frame(memory_video, current_header_next_frame_at_v1003_2,
                                                                *((uint16 *)&header_ring_slot_count_v1003[22] + value_36),
                                                                *((uint16 *)&header_ring_slot_count_v1003[23] + value_36)) != 1)
                                goto LABEL_169;
                            ++header_ring_slot_count_v1003[value_36 + 10];
                            LOW32(value_27) = value_181;
                            current_header_ring_position_v1003_2 = (uint32)current_header_ring_position_v1003_7;
                            LOW8(value_37) = value_190;
                        }
                        value_36 = 1;
                        pointer_2 = (uint64 *)((char *)&value_175 + 4);
                        value_38 = (value_37 & 1) == 0;
                        value_37 = 0;
                    } while (!value_38);
                    ++header_ring_position_v1003;
                    clock_gettime(4, &value_175);
                    current_header_ring_position_v1003_5 = (int)current_header_ring_position_v1003_7;
                    if ((uint32)current_header_ring_position_v1003_7 >= (uint32)value_27) {
                        value_151 = value_175;
                        current_header_next_frame_at_v1003_2 = ((value_179 >> 3) * (uint128)0LL) >> 64;
                        value_190 = ((value_176 >> 3) * (uint128)0LL) >> 64;
                        current_close_memory_video =
                            (uint32)current_header_ring_position_v1003_7 % *((uint32 *)&header_video_ring_header_v1003 + 3);
                        value_152 = 4 * current_close_memory_video;
                        value_153 =
                            16 * ((uint32)current_header_ring_position_v1003_7 % *((uint32 *)&header_video_ring_header_v1003 + 3)) + 6184;
                        header_ring_slot_count_v1003[value_152 + 28] |= 1u;
                        header_ring_slot_count_v1003[value_152 + 29] = header_ring_slot_count_v1003[0];
                        header_ring_slot_count_v1003[value_152 + 30] = current_header_ring_position_v1003_5;
                        if (is_direct_memory_access_enabled_v1003)
                            game_memory_direct_6 =
                                copy_game_memory_direct_944a0((void *)(value_153 + header_video_address_v1003),
                                                              (uint32)&header_ring_slot_count_v1003[value_152] + 112, 16, 1);
                        else
                            game_memory_direct_6 = write_game_memory_83b50(
                                (void *)(uint32)game_process_pid_v1003, (int)value_153 + (int)header_video_address_v1003,
                                (int64)&header_ring_slot_count_v1003[4 * current_close_memory_video + 28], 16);
                        if (game_memory_direct_6) {
                            value_18 = 250;
                            goto LABEL_179;
                        }
                        value_154 = 0;
                        current_header_video_address_v1003_5 = header_video_address_v1003;
                        value_181 = value_151;
                        if ((uint8)header_video_flags_v1003 &&
                            (value_18 = 250, (value_155 = *((uint16 *)&header_video_ring_header_v1003 + 12) * (uint64) *
                                                              ((uint16 *)&header_video_ring_header_v1003 + 14) +
                                                          ((*((uint16 *)&header_video_ring_header_v1003 + 12) * (uint32) *
                                                            ((uint16 *)&header_video_ring_header_v1003 + 14)) >>
                                                           1)) != 0)) {
                            if ((uint32)write_picture_memory_987c0(header_video_address_v1003 +
                                                                       current_close_memory_video * header_video_ring_size_v1003 + 0x4000,
                                                                   header_video_buffer_v1003, value_155))
                                goto LABEL_179;
                            current_header_video_address_v1003_5 = header_video_address_v1003;
                            current_header_ring_position_v1003_6 = &header_ring_slot_count_v1003[4 * current_close_memory_video + 28];
                            value_154 = 0;
                            value_156 = (uint32)(value_155 + 4095) >> 12;
                        } else {
                            value_156 = 0;
                            current_header_ring_position_v1003_6 = &header_ring_slot_count_v1003[4 * current_close_memory_video + 28];
                        }
                        header_video_frame_total_v1003_2 = header_video_frame_total_v1003 + value_156;
                        header_video_frame_total_v1003 = header_video_frame_total_v1003_2;
                        if (BYTE1(header_video_flags_v1003)) {
                            value_18 = 250;
                            value_157 = *((uint16 *)&header_video_ring_header_v1003 + 13) * (uint64) *
                                            ((uint16 *)&header_video_ring_header_v1003 + 15) +
                                        ((*((uint16 *)&header_video_ring_header_v1003 + 13) * (uint32) *
                                          ((uint16 *)&header_video_ring_header_v1003 + 15)) >>
                                         1);
                            if (value_157) {
                                current_header_ring_position_v1003_7 = current_header_ring_position_v1003_6;
                                if ((uint32)write_picture_memory_987c0((int64)0xD4000LL + current_header_video_address_v1003_5 +
                                                                           current_close_memory_video *
                                                                               *(&header_video_ring_size_v1003 + 1),
                                                                       header_video_ring_header_v1003, value_157))
                                    goto LABEL_179;
                                header_video_frame_total_v1003_2 = header_video_frame_total_v1003;
                                current_header_video_address_v1003_5 = header_video_address_v1003;
                                current_close_memory_video = value_190;
                                current_header_ring_position_v1003_6 = current_header_ring_position_v1003_7;
                                value_154 = (uint32)(value_157 + 4095) >> 12;
                            } else {
                                current_close_memory_video = value_190;
                            }
                        } else {
                            current_close_memory_video = value_190;
                            value_18 = 250;
                        }
                        pointer_31 = (void *)(value_153 + current_header_video_address_v1003_5);
                        header_video_frame_total_v1003 = value_154 + header_video_frame_total_v1003_2;
                        ++*current_header_ring_position_v1003_6;
                        if (is_direct_memory_access_enabled_v1003)
                            game_memory_direct_7 =
                                copy_game_memory_direct_944a0(pointer_31, (uint32)current_header_ring_position_v1003_6, 4, 1);
                        else
                            game_memory_direct_7 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_31,
                                                                           current_header_ring_position_v1003_6, 4);
                        if (!game_memory_direct_7) {
                            value_158 = 1000000 * value_181;
                            value_190 = current_close_memory_video >> 4;
                            value_159 = -1000000LL * value_183 - (current_header_next_frame_at_v1003_2 >> 4);
                            clock_gettime(4, &value_175);
                            wide_3 = value_176 >> 3;
                            *(int128 *)((char *)&wide_3 - 8) = 0x20C49BA5E353F7CFuLL;
                            LOW32(header_video_serial_v1003) = header_video_serial_v1003 + 1;
                            current_close_memory_video =
                                ((uint64)((wide_3 * (uint128)0x20C49BA5E353F7CFuLL) >> 64) >> 4) + value_159 + 1000000 * value_175;
                            current_close_memory_video_2 = (Vec128)(uint32)current_close_memory_video;
                            current_close_memory_video_2.m128i_i32[1] = value_159 + value_158 + value_190;
                            *(uint64 *)&wide_1 =
                                v_paddd((Vec128) * ((uint64 *)&header_video_serial_v1003 + 1), current_close_memory_video_2).m128i_u64[0];
                            *((uint64 *)&header_video_serial_v1003 + 1) = wide_1;
                            clock_gettime(4, &value_175);
                            *(uint128 *)(&value_4 - 2) = 0x20C49BA5E353F7CFuLL;
                            current_close_memory_video_3 = current_close_memory_video;
                            LOW32(current_close_memory_video) = (uint8)pointer_32;
                            header_next_frame_at_v1003 = current_close_memory_video_3 / 0x3E8 + 1000 * value_175;
                            value_32 = value_182;
                            if ((uint32)header_video_serial_v1003 >= 0x12CuLL) {
                                value_160 = 30LL * DWORD2(header_video_serial_v1003);
                                if ((value_160 & 0x1F00000000LL) != 0)
                                    current_close_memory_video = value_160 / (uint32)header_video_serial_v1003;
                                else
                                    LOW32(current_close_memory_video) = (uint32)value_160 / (uint32)header_video_serial_v1003;
                                log_printf_7eef0(
                                    "hdrpic: video %u frames, %u late, %u.%u ms a frame (%u.%u unpacking, %u pages), %u%% of 30 fps",
                                    (uint32)header_video_serial_v1003, DWORD1(header_video_serial_v1003),
                                    DWORD2(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x3E8,
                                    DWORD2(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x64 -
                                        10 * ((429496730 *
                                               (DWORD2(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x64uLL)) >>
                                              32),
                                    HIGH32(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x3E8,
                                    HIGH32(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x64 -
                                        10 * ((429496730 *
                                               (HIGH32(header_video_serial_v1003) / (uint32)header_video_serial_v1003 / 0x64uLL)) >>
                                              32),
                                    header_video_frame_total_v1003 / (uint32)header_video_serial_v1003,
                                    (uint32)current_close_memory_video / 0x2710);
                                LOW32(current_close_memory_video) = (uint8)pointer_32;
                                value_32 = value_182;
                                *(uint64 *)&wide_1 = 0;
                                header_video_frame_total_v1003 = 0;
                                header_video_serial_v1003 = 0u;
                            }
                            break;
                        }
                        goto LABEL_179;
                    }
                    ++DWORD1(header_video_serial_v1003);
                    value_32 = value_182;
                    LOW32(current_close_memory_video) = (uint8)pointer_32;
                    current_header_ring_position_v1003 = (int *)(uint32)header_ring_position_v1003;
                    if (header_ring_position_v1003 <= (uint32)value_182) {
                        value_44 = (uint32)value_188 < 0x3B;
                        value_188 = (uint32)(value_188 + 1);
                        if (value_44)
                            continue;
                    }
                    break;
                }
            }
            value_18 = 50;
            if (header_ring_position_v1003 <= value_32)
                value_18 = 1;
            if (!((header_ring_position_v1003 <= value_32) | (uint8)current_close_memory_video)) {
                value_33 = value_173;
                value_34 = __rdtsc();
                value_35 = 1000 * (((uint64)(uint32)-HIGH32(value_34) << 32) + value_33 - (uint32)value_34);
                if ((header_video_tsc_rate_v1003 | (uint64)value_35) >> 32)
                    value_18 = value_35 / header_video_tsc_rate_v1003;
                else
                    value_18 = (uint32)value_35 / (uint32)header_video_tsc_rate_v1003;
                if (value_18 < 2)
                    value_18 = 1;
                if (value_18 >= 50)
                    value_18 = 50;
            }
        } else {
            value_18 = (uint32)(header_next_frame_at_v1003 - value_185);
        }
    LABEL_179:
        if (!LOW32(ymmword_4497558.m256_f32[0]) || !*(uint64 *)ymmword_44975B8.m256_f32 ||
            *(int *)(*(uint64 *)ymmword_44975B8.m256_f32 + 40LL) < 2 ||
            LOW32(ymmword_4497478.m256_f32[0]) != LOW32(ymmword_4497558.m256_f32[0]) || !*(uint64 *)ymmword_44974D8.m256_f32 ||
            *(int *)(*(uint64 *)ymmword_44974D8.m256_f32 + 40LL) < 2 ||
            *(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 32LL) != *(uint32 *)(*(uint64 *)ymmword_44975B8.m256_f32 + 32LL) ||
            (value_46 = 0,
             *(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 36LL) != *(uint32 *)(*(uint64 *)ymmword_44975B8.m256_f32 + 36LL))) {
            value_46 = pictures_int_44953d4;
        }
        value_6 = value_18;
        value_47 = 0;
        LOW8(current_close_memory_video) = 1;
        LOW32(value_181) = value_46;
        value_161 = value_185 + 250;
        do {
            value_48 = ((uint8)value_46 + value_47) & 1;
            if (*((uint8 *)&header_ring_slot_count_v1003[12] + value_48))
                goto LABEL_190;
            value_190 = value_6;
            LOW32(current_header_ring_position_v1003_7) = current_close_memory_video;
            current_header_next_frame_at_v1003_2 = header_next_frame_at_v1003;
            LOW8(value_4) = value_178 < 0xBB8;
            LOW8(value_5) = vector_1.m128i_i32[3] != 0;
            text_1 = (char *)&data_44953c0 + 224 * value_48 + 8376;
            if (*((uint8 *)&value_165 + 20 * value_48 + 4) != 2) {
            LABEL_218:
                if (*(uint32 *)text_1 || *((uint32 *)&data_44953c0 + 56 * value_48 + 2095) ||
                    *((uint32 *)&data_44953c0 + 56 * value_48 + 2140)) {
                    close_gif_animation_98100(text_1);
                    *((uint32 *)&data_44953c0 + 56 * value_48 + 2095) = 0;
                    *((uint64 *)&data_44953c0 + 28 * value_48 + 1070) = 0;
                    *((uint32 *)&data_44953c0 + 56 * value_48 + 2142) = 0;
                    value_57 = (uint32)(28 * value_48);
                    if (is_direct_memory_access_enabled_v1003)
                        copy_game_memory_direct_944a0((void *)(value_57 + header_video_address_v1003 + 4120),
                                                      (uint32)&data_44953c0 + 224 * value_48 + 8560, 28, 1);
                    else
                        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, value_57 + header_video_address_v1003 + 4120,
                                                (int64)&data_44953c0 + 224 * value_48 + 8560, 28);
                }
            LABEL_224:
                LOW32(value_53) = 250;
            LABEL_225:
                value_6 = value_190;
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                goto LABEL_226;
            }
            pointer_8 = &value_165 + 5 * value_48;
            value_49 = *pointer_8;
            if (*pointer_8 == 609500599) {
                if (data_35e86b0 != *((uint32 *)&data_44953c0 + 56 * value_48 + 2149))
                    *((uint32 *)&data_44953c0 + 56 * value_48 + 2095) = 0;
                if (*((uint8 *)pointer_8 + 4) != 2)
                    goto LABEL_218;
                value_49 = *pointer_8;
            } else if (!*((uint16 *)pointer_8 + 4) || !*((uint16 *)pointer_8 + 5)) {
                goto LABEL_218;
            }
            value_191 = (uint64)&data_44953c0 + 224 * value_48 + 8376;
            if (value_49 != *((uint32 *)&data_44953c0 + 56 * value_48 + 2095)) {
                *((uint32 *)&data_44953c0 + 56 * value_48 + 2095) = value_49;
                if (value_49) {
                    if (value_49 == pictures_data_b48720[value_48] || value_49 == pictures_data_b48720[value_48 + 2] ||
                        value_49 == pictures_data_b48720[value_48 + 4] || value_49 == pictures_data_b48720[value_48 + 6] ||
                        value_49 == pictures_data_b48720[value_48 + 8] || value_49 == pictures_data_b48720[value_48 + 10] ||
                        value_49 == pictures_data_b48720[value_48 + 12] || value_49 == pictures_data_b48720[value_48 + 14] ||
                        value_49 == pictures_data_b48720[value_48 + 16] || value_49 == pictures_data_b48720[value_48 + 18] ||
                        value_49 == pictures_data_b48720[value_48 + 20]) {
                        LOW32(value_189) = value_49;
                        value_50 = value_4;
                        value_51 = value_5;
                        close_gif_animation_98100(text_1);
                        text_1 = (char *)value_191;
                        LOW32(value_5) = value_51;
                        pointer_8 = &value_165 + 5 * value_48;
                        value_4 = value_50;
                        *(uint32 *)value_191 = value_189;
                        *((uint32 *)text_1 + 40) = 1;
                        AT(uint64, text_1, 204) = 0x100000000LL;
                        goto LABEL_214;
                    }
                    if (value_49 == -557141567 || value_49 == -609068393) {
                        pointer_28 = &pictures_data_2309130;
                        pointer_29 = &pictures_data_2340e7b;
                        value_186 = 4;
                        if (value_49 == -557141567) {
                            pointer_28 = &data_2340e80;
                            pointer_29 = &data_23525ee;
                        }
                        value_77 = pointer_29 - pointer_28;
                        value_189 = (uint64)pointer_28;
                        if (value_77) {
                            text_4 = "leonida_footer.png (built-in)";
                            value_76 = 1;
                            text_5 = "/data/leonida/data";
                            if (!(uint32)value_48)
                                text_4 = "leonida_header.png (built-in)";
                            goto LABEL_280;
                        }
                    LABEL_241:
                        current_header_picture_count_v1003 = header_picture_count_v1003;
                        if (header_picture_count_v1003 <= 0) {
                        LABEL_245:
                            value_68 = value_49;
                            value_69 = value_4;
                            value_70 = value_5;
                            publish_header_picture_list_97cf0();
                            text_1 = (char *)value_191;
                            current_header_picture_count_v1003 = header_picture_count_v1003;
                            LOW8(value_5) = value_70;
                            value_49 = value_68;
                            if (header_picture_count_v1003 <= 0)
                                goto LABEL_283;
                            pointer_8 = &value_165 + 5 * value_48;
                            LOW8(value_4) = value_69;
                            pointer_10 = &pictures_data_44954ac;
                            value_67 = 0;
                            while (*pointer_10 != value_68) {
                                ++value_67;
                                pointer_10 += 16;
                                if (header_picture_count_v1003 == value_67)
                                    goto LABEL_283;
                            }
                        } else {
                            pointer_9 = &pictures_data_44954ac;
                            value_67 = 0;
                            while (*pointer_9 != value_49) {
                                ++value_67;
                                pointer_9 += 16;
                                if (header_picture_count_v1003 == value_67)
                                    goto LABEL_245;
                            }
                        }
                        if (current_header_picture_count_v1003 <= (int)value_67) {
                        LABEL_283:
                            close_gif_animation_98100(text_1);
                            *((uint64 *)text_1 + 23) = 0x100000003LL;
                            *((uint32 *)text_1 + 48) = value_49;
                            value_79 = (uint32)(28 * value_48);
                            if (is_direct_memory_access_enabled_v1003)
                                copy_game_memory_direct_944a0((void *)(value_79 + header_video_address_v1003 + 4120), (uint32)text_1 + 184,
                                                              28, 1);
                            else
                                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                        value_79 + header_video_address_v1003 + 4120, (int64)(text_1 + 184), 28);
                            text_6 = "footer";
                            if (!(uint32)value_48)
                                text_6 = "header";
                            log_printf_7eef0("hdrpic: %s: picture %08x not in the folder", text_6, value_49, *(double *)&wide_1);
                            goto LABEL_224;
                        }
                        value_76 = 0;
                        value_77 = 0;
                        text_4 = (char *)&data_44953c0 + 64 * (int64)(int)value_67 + 176;
                        text_5 = "/data/leonida/images";
                    LABEL_280:
                        value_192 = value_4;
                        LOW8(value_182) = value_5;
                        pointer_32 = pointer_8;
                        snprintf((char *)&value_175, 0xA0u, "%s/%s", text_5, text_4);
                        pointer_13 = (uint32 *)value_191;
                        value_38 = AT(uint32, value_191, 184) == 2;
                        value_188 = value_191 + 184;
                        if (!value_38) {
                            AT(uint64, value_191, 184) = 1;
                            pointer_13[48] = value_49;
                            value_78 = (uint32)(28 * value_48);
                            if (is_direct_memory_access_enabled_v1003)
                                copy_game_memory_direct_944a0((void *)(value_78 + header_video_address_v1003 + 4120), value_188, 28, 1);
                            else
                                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                        value_78 + header_video_address_v1003 + 4120, value_188, 28);
                            pointer_13 = (uint32 *)value_191;
                        }
                        current_header_video_address_v1003_6 = (int64)text_4;
                        if (value_76) {
                            if (value_77 > 0x1000000) {
                                value_189 = value_77;
                                value_117 = 3;
                                goto LABEL_453;
                            }
                            if (value_77 <= 0) {
                                value_189 = value_77;
                                value_117 = 4;
                                goto LABEL_453;
                            }
                            malloc_thunk_2 = (uint32 *)malloc_thunk(value_77);
                            if (!malloc_thunk_2) {
                                value_189 = value_77;
                                value_117 = 6;
                                goto LABEL_452;
                            }
                            malloc_thunk_3 = malloc_thunk_2;
                            memcpy(malloc_thunk_2, (void *)value_189, value_77);
                        } else {
                            pointer_23 = fopen((char *)&value_175, "rb");
                            if (!pointer_23) {
                                value_117 = 4;
                                value_189 = -1;
                                goto LABEL_452;
                            }
                            pointer_24 = pointer_23;
                            value_117 = 4;
                            if (fseek(pointer_23, 0, 2)) {
                                value_189 = -1;
                                goto LABEL_451;
                            }
                            pointer_25 = pointer_24;
                            pointer_26 = (void *)ftell(pointer_24);
                            value_179 = (uint64)pointer_25;
                            fseek(pointer_25, 0, 0);
                            value_189 = (uint64)pointer_26;
                            if ((int64)pointer_26 > 0x1000000) {
                                pointer_24 = (void *)value_179;
                                value_117 = 3;
                                goto LABEL_451;
                            }
                            if ((int64)pointer_26 <= 0) {
                                pointer_24 = (void *)value_179;
                                goto LABEL_451;
                            }
                            malloc_thunk_5 = (void *)malloc_thunk(pointer_26);
                            if (!malloc_thunk_5) {
                                pointer_24 = (void *)value_179;
                                value_117 = 6;
                                goto LABEL_451;
                            }
                            pointer_27 = (void *)value_179;
                            value_183 = (uint64)malloc_thunk_5;
                            if ((void *)fread(malloc_thunk_5, 1u, pointer_26, (void *)value_179) != pointer_26) {
                                free_thunk(value_183);
                                pointer_24 = pointer_27;
                            LABEL_451:
                                fclose(pointer_24);
                            LABEL_452:
                                pointer_13 = (uint32 *)value_191;
                            LABEL_453:
                                close_gif_animation_98100(pointer_13);
                                pointer_13[46] = 3;
                                pointer_13[47] = value_117;
                                pointer_13[48] = value_49;
                                value_131 = (uint32)(28 * value_48);
                                if (is_direct_memory_access_enabled_v1003)
                                    copy_game_memory_direct_944a0((void *)(value_131 + header_video_address_v1003 + 4120), value_188, 28,
                                                                  1);
                                else
                                    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                            value_131 + header_video_address_v1003 + 4120, value_188, 28);
                                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                                text_14 = "footer";
                                if (!(uint32)value_48)
                                    text_14 = "header";
                                log_printf_7eef0("hdrpic: %s \"%s\": not read (%ld bytes, error %d)", text_14,
                                                 current_header_video_address_v1003_6, value_189, value_117, *(double *)&wide_1);
                            LABEL_459:
                                value_6 = value_190;
                                LOW32(value_53) = 250;
                                goto LABEL_226;
                            }
                            fclose(pointer_27);
                            text_4 = (char *)current_header_video_address_v1003_6;
                            value_77 = value_189;
                            malloc_thunk_3 = (uint32 *)value_183;
                        }
                        close_gif_animation_98100(value_191);
                        value_184 = 0;
                        value_187 = 0;
                        value_180 = 0;
                        if ((uint64)value_77 >= 6 && *malloc_thunk_3 == 944130375) {
                            value_183 = (uint64)malloc_thunk_3;
                            malloc_thunk_6 = malloc_thunk(83056);
                            malloc_thunk_7 = malloc_thunk_6;
                            AT(uint64, value_191, 96) = malloc_thunk_6;
                            if (!malloc_thunk_6) {
                                free_thunk(value_183);
                                value_130 = 6;
                            LABEL_461:
                                publish_picture_slot_99f50(value_48, value_49, value_130);
                                text_15 = "footer";
                                if (!(uint32)value_48)
                                    text_15 = "header";
                                log_printf_7eef0("hdrpic: %s \"%s\": GIF refused (error %d)", text_15, text_4, value_130,
                                                 *(double *)&wide_1);
                                goto LABEL_464;
                            }
                            gif_open_2 = gif_open_9a010(malloc_thunk_6, value_183, value_77);
                            if (gif_open_2) {
                                gif_open_3 = gif_open_2;
                                goto LABEL_442;
                            }
                            gif_decode_next_frame_3 =
                                ((int64 (*)())gif_decode_next_frame_98b50)(malloc_thunk_7, &value_184, *(double *)&wide_1);
                            malloc_thunk_7 = AT(uint64, value_191, 96);
                            if (gif_decode_next_frame_3 != 1) {
                                gif_open_3 = -1;
                                if (!malloc_thunk_7) {
                                    free_thunk(value_183);
                                    value_130 = 4;
                                    goto LABEL_461;
                                }
                            LABEL_442:
                                clear_decoder_frame_fields_98190((void **)malloc_thunk_7);
                                value_128 = value_191;
                                free_thunk(AT(uint64, value_191, 96));
                                value_129 = value_183;
                                AT(uint64, value_128, 96) = 0;
                                free_thunk(value_129);
                                value_130 = 2 * (gif_open_3 == -4) + 4;
                                if (gif_open_3 == -3)
                                    value_130 = 3;
                                goto LABEL_461;
                            }
                            AT(uint64, value_191, 72) = value_183;
                            value_119 = AT(uint32, malloc_thunk_7, 32);
                            value_187 = value_119;
                            value_120 = AT(uint32, malloc_thunk_7, 36);
                            value_180 = value_120;
                            value_189 = AT(uint32, malloc_thunk_7, 40);
                            clock_gettime(4, buffer_1);
                            value_118 = value_191;
                            value_132 = (uint32)value_184;
                            if (value_184 < 34)
                                value_132 = 33;
                            value_121 = value_189;
                            AT(uint64, value_191, 168) = buffer_1[1] / 0xF4240uLL + 1000LL * buffer_1[0] + value_132;
                        } else {
                            decode_picture_file_2 = ((uint8 * (*)()) decode_picture_file_9a310)(malloc_thunk_3, value_77, &value_187,
                                                                                                &value_180, &value_186, *(double *)&wide_1);
                            malloc_thunk_4 = malloc_thunk_3;
                            value_118 = value_191;
                            decode_picture_file_3 = decode_picture_file_2;
                            AT(uint64, value_191, 80) = decode_picture_file_2;
                            free_thunk(malloc_thunk_4);
                            if (!decode_picture_file_3) {
                                value_126 = value_186;
                                close_gif_animation_98100(value_118);
                                AT(uint32, value_118, 184) = 3;
                                AT(uint32, value_118, 188) = value_126;
                                AT(uint32, value_118, 192) = value_49;
                                value_127 = (uint32)(28 * value_48);
                                if (is_direct_memory_access_enabled_v1003)
                                    copy_game_memory_direct_944a0((void *)(value_127 + header_video_address_v1003 + 4120), value_188, 28,
                                                                  1);
                                else
                                    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                            value_127 + header_video_address_v1003 + 4120, value_188, 28);
                                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                                text_13 = "footer";
                                if (!(uint32)value_48)
                                    text_13 = "header";
                                log_printf_7eef0("hdrpic: %s \"%s\": refused (error %d)", text_13, text_4, value_126);
                                goto LABEL_459;
                            }
                            LOW16(value_119) = value_187;
                            value_120 = value_180;
                            value_121 = 1;
                            AT(uint32, value_118, 88) = value_187;
                            AT(uint32, value_118, 92) = value_120;
                        }
                        current_header_video_address_v1003_2 = (char *)current_header_video_address_v1003_6;
                        *(uint32 *)value_118 = value_49;
                        text_10 = (char *)(value_118 + 8);
                        AT(uint32, value_118, 160) = 1;
                        AT(uint16, value_118, 204) = value_119;
                        AT(uint16, value_118, 206) = value_120;
                        AT(uint32, value_118, 208) = value_121;
                        value_122 = value_121;
                        snprintf(text_10, 0x3Cu, "%s", current_header_video_address_v1003_2);
                        text_11 = "footer";
                        text_12 = " GIF";
                        if (!(uint32)value_48)
                            text_11 = "header";
                        if (!AT(uint64, value_191, 96))
                            text_12 = &byte_a816a4;
                        log_printf_7eef0("hdrpic: %s \"%s\": %dx%d%s, %d frame(s)", text_11, text_10, value_187, value_180, text_12,
                                         value_122);
                        text_1 = (char *)value_191;
                    } else {
                        value_186 = 4;
                        if (value_49 != 609500599) {
                            text_5 = "/data/leonida/data";
                            value_76 = 0;
                            value_77 = 0;
                            text_4 = "vi2gether_header.png";
                            value_189 = 0;
                            if (value_49 == 1212336161)
                                goto LABEL_280;
                            goto LABEL_241;
                        }
                        LOW8(value_182) = value_5;
                        pointer_32 = &value_165 + 5 * value_48;
                        value_192 = value_4;
                        value_133 = (((uint32)value_48 == 0) << 19) | 0x50000;
                        malloc_thunk_8 = (void *)malloc_thunk(value_133);
                        if (!malloc_thunk_8) {
                            value_137 = 6;
                        LABEL_497:
                            free_thunk(malloc_thunk_8);
                            pointer_30 = (uint32 *)value_191;
                            close_gif_animation_98100(value_191);
                            pointer_30[46] = 3;
                            pointer_30[47] = value_137;
                            pointer_30[48] = 609500599;
                            value_140 = (uint32)(28 * value_48);
                            if (is_direct_memory_access_enabled_v1003)
                                copy_game_memory_direct_944a0((void *)(value_140 + header_video_address_v1003 + 4120),
                                                              (uint32)pointer_30 + 184, 28, 1);
                            else
                                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                        value_140 + header_video_address_v1003 + 4120, (int64)(pointer_30 + 46), 28);
                        LABEL_464:
                            LOW32(value_53) = 250;
                            goto LABEL_225;
                        }
                        pthread_mutex_lock(&avatar_picture_lock_v1003);
                        value_134 = data_35e86b4;
                        if (data_35e86b4 == -8) {
                            value_135 = 0;
                            value_136 = 0;
                        } else {
                            value_135 = data_35e86b4 + 8;
                            value_136 = 256 / (data_35e86b4 + 8);
                        }
                        value_138 = data_35e86b8;
                        value_38 = data_35e86b8 == 0;
                        AT(uint32, value_191, 220) = data_35e86b0;
                        if (value_134 == 0 && !value_38) {
                            if (4 * value_138 * value_138 > value_133)
                                goto LABEL_496;
                            memcpy(malloc_thunk_8, &account_avatar_pixels_v1003, 4 * value_138 * (int64)value_138);
                            LOW32(current_header_video_address_v1003_6) = value_138;
                        } else {
                            if (value_134 == 0 || value_136 == 0 ||
                                (LOW32(current_header_video_address_v1003_6) = value_136 * value_135,
                                 4 * value_136 * value_135 * value_136 * value_135 > value_133)) {
                            LABEL_496:
                                pthread_mutex_unlock(&avatar_picture_lock_v1003);
                                value_137 = 1;
                                goto LABEL_497;
                            }
                            if ((int)current_header_video_address_v1003_6 > 0) {
                                current_header_video_address_v1003_4 = (uint32)current_header_video_address_v1003_6;
                                text_16 = 0;
                                value_141 = 0;
                                do {
                                    value_188 = value_141;
                                    value_142 = 0;
                                    value_189 = (uint64)text_16;
                                    value_143 = (int)value_141 / value_136;
                                    value_144 = (int)value_141 / value_136 - 4;
                                    do {
                                        value_147 = (int)value_142 / value_136 - 4;
                                        LOW8(value_148) = -1;
                                        if (value_144 < value_134 && value_143 >= 4 && (int)value_142 / value_136 >= 4 &&
                                            value_147 < value_134)
                                            value_148 = -(*((uint8 *)&avatar_picture_lock_v1003 + (uint32)(value_134 * value_144) +
                                                            (uint64)(uint32)value_147 + 20) == 0);
                                        value_145 = (int)text_16;
                                        ++value_142;
                                        text_16 += 4;
                                        value_146 = value_145 & 0xFFFFFFFC;
                                        *((uint8 *)malloc_thunk_8 + value_146 + 2) = value_148;
                                        *((uint8 *)malloc_thunk_8 + value_146 + 1) = value_148;
                                        *((uint8 *)malloc_thunk_8 + value_146) = value_148;
                                        *((uint8 *)malloc_thunk_8 + value_146 + 3) = -1;
                                    } while (current_header_video_address_v1003_4 != value_142);
                                    value_141 = value_188 + 1;
                                    text_16 = (char *)(4 * current_header_video_address_v1003_4 + value_189);
                                } while (value_188 + 1 != current_header_video_address_v1003_4);
                            }
                        }
                        pthread_mutex_unlock(&avatar_picture_lock_v1003);
                        value_139 = value_191;
                        close_gif_animation_98100(value_191);
                        current_header_video_address_v1003_3 = current_header_video_address_v1003_6;
                        AT(uint64, value_139, 80) = malloc_thunk_8;
                        text_1 = (char *)value_139;
                        AT(uint32, value_139, 92) = current_header_video_address_v1003_3;
                        AT(uint32, value_139, 88) = current_header_video_address_v1003_3;
                        *(uint32 *)value_139 = 609500599;
                        AT(uint32, value_139, 160) = 1;
                        AT(uint16, value_139, 204) = current_header_video_address_v1003_3;
                        AT(uint16, value_139, 206) = current_header_video_address_v1003_3;
                        AT(uint32, value_139, 208) = 1;
                    }
                    value_4 = value_192;
                    pointer_8 = pointer_32;
                    LOW32(value_5) = (uint8)value_182;
                    goto LABEL_214;
                }
                value_186 = 4;
                value_189 = 0;
                goto LABEL_241;
            }
        LABEL_214:
            value_52 = *(uint32 *)text_1;
            LOW32(value_53) = 250;
            if (!*(uint32 *)text_1)
                goto LABEL_225;
            value_54 = *((uint64 *)text_1 + 12);
            if (value_54) {
                LOW8(value_54) = AT(uint32, value_54, 40) >= 2;
                LOW32(value_189) = value_54;
                if (value_52 == 609500599)
                    goto LABEL_217;
            } else {
                LOW32(value_189) = 0;
                if (value_52 == 609500599) {
                LABEL_217:
                    value_55 = *((uint32 *)text_1 + 22);
                    value_56 = *((uint32 *)text_1 + 23);
                    goto LABEL_252;
                }
            }
            value_58 = pointer_8[2];
            if ((uint16)value_58 >= 0x800u)
                LOW16(value_58) = 2048;
            value_59 = (uint16)value_58;
            value_60 = *((uint16 *)pointer_8 + 5);
            if (value_60 >= 0x800u)
                value_60 = 2048;
            value_61 = value_60;
            value_62 = (value_59 + 1) >> 1;
            value_63 = ((uint32)value_60 + 1) >> 1;
            if (!(uint8)value_189) {
                value_62 = value_59;
                value_63 = value_61;
            }
            value_64 = ((uint8)((uint32)value_48 == 0) << 19) | 0x50000LL;
            if (value_64 >= 4 * value_63 * value_62) {
                value_65 = value_62;
                value_66 = value_63;
            } else {
                do {
                    value_63 = (7 * value_63) >> 3;
                    value_66 = value_63;
                    value_62 = (7 * value_62) >> 3;
                    value_65 = value_62;
                } while (value_63 * (uint64)(4 * value_62) > value_64);
            }
            value_55 = (value_65 == 0) + value_65;
            value_56 = (value_66 == 0) + value_66;
        LABEL_252:
            if (value_55 != *((uint16 *)text_1 + 100) || value_56 != *((uint16 *)text_1 + 101) ||
                *((uint8 *)pointer_8 + 5) != text_1[109] || (value_71 = *((uint8 *)pointer_8 + 6), value_71 != text_1[110]) ||
                value_71 && pointer_8[3] != *((uint32 *)text_1 + 29)) {
                *((uint32 *)text_1 + 40) = 1;
            }
            pointer_32 = pointer_8;
            if (pointer_8[4] == *((uint32 *)text_1 + 49) || (LOW32(value_72) = 0, value_185 - *((uint64 *)text_1 + 22) >= 0x3E9))
                value_72 = value_185 >= header_next_frame_at_v1003;
            value_73 = value_5 & value_4;
            clock_gettime(4, &value_175);
            value_179 = value_175;
            value_183 = ((value_176 >> 3) * (uint128)0LL) >> 64;
            if (!(uint32)value_48) {
                value_5 = value_191;
                current_header_animation_a_v1003 = 0;
                value_74 = value_73;
                LOW32(value_75) = value_72;
            LABEL_287:
                LOW32(value_53) = 250;
                goto LABEL_288;
            }
            value_5 = value_191;
            value_74 = value_73;
            if (!*(uint32 *)value_191) {
                current_header_animation_a_v1003 = 0;
                LOW32(value_75) = value_72;
                goto LABEL_287;
            }
            pointer_11 = *(uint32 **)(value_191 + 96);
            LOW32(value_75) = value_72;
            if (!pointer_11) {
                current_header_animation_a_v1003 = 0;
                goto LABEL_287;
            }
            LOW32(value_53) = 250;
            if ((int)pointer_11[10] < 2)
                goto LABEL_285;
            current_header_animation_a_v1003 = 0;
            if (LOW32(ymmword_4497478.m256_f32[0]) != *(uint32 *)value_191)
                goto LABEL_288;
            if (*(uint64 *)ymmword_44974D8.m256_f32 && *(int *)(*(uint64 *)ymmword_44974D8.m256_f32 + 40LL) >= 2 &&
                *(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 32LL) == pointer_11[8]) {
                current_header_animation_a_v1003 = 0;
                if (*(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 36LL) == pointer_11[9])
                    current_header_animation_a_v1003 = &header_animation_a_v1003;
                if (((uint8)value_73 & (*(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 36LL) == pointer_11[9])) == 1) {
                    if (LOW32(ymmword_4497538.m256_f32[5]) != AT(uint32, value_191, 216)) {
                        pointer_12 = pointer_32;
                        AT(uint32, value_191, 160) = 1;
                        LOW8(value_75) = 1;
                        if (pointer_12[4] != AT(uint32, value_5, 196))
                            value_75 = value_185 - AT(uint64, value_5, 176) >= 0x3E9;
                    }
                LABEL_290:
                    value_74 = 1;
                    goto LABEL_300;
                }
            } else {
            LABEL_285:
                current_header_animation_a_v1003 = 0;
            }
        LABEL_288:
            LOW8(value_75) = value_75;
            if ((uint8)value_189 & (current_header_animation_a_v1003 == 0) & value_75 & (uint8)value_74) {
                LOW8(value_75) = 1;
                if (value_185 >= AT(uint64, value_5, 168)) {
                    value_80 = 0;
                    while (1) {
                        value_81 = AT(uint64, value_5, 96);
                        LOW32(value_175) = 0;
                        value_82 = value_5;
                        gif_decode_next_frame_2 = ((int64 (*)())gif_decode_next_frame_98b50)(value_81, &value_175, *(double *)&wide_1);
                        if (gif_decode_next_frame_2 == -4)
                            break;
                        value_38 = gif_decode_next_frame_2 == 1;
                        value_83 = (uint32)value_175;
                        value_84 = value_185;
                        value_5 = value_82;
                        AT(uint32, value_82, 160) |= value_38;
                        AT(uint32, value_82, 212) += value_38;
                        value_85 = AT(uint64, value_82, 168);
                        if ((int)value_83 < 34)
                            value_83 = 33;
                        if (value_85 + 250 < value_84)
                            value_85 = value_84;
                        value_86 = value_83 + value_85;
                        AT(uint64, value_82, 168) = value_86;
                        if (value_84 >= value_86) {
                            value_44 = value_80++ < 3;
                            if (value_44)
                                continue;
                        }
                        value_74 = 1;
                        LOW32(value_53) = 250;
                        LOW8(value_75) = 1;
                        goto LABEL_300;
                    }
                    value_89 = *(uint32 *)value_82;
                    close_gif_animation_98100(value_82);
                    AT(uint64, value_82, 184) = 0x600000003LL;
                    AT(uint32, value_82, 192) = value_89;
                    value_90 = (uint32)(28 * value_48);
                    if (is_direct_memory_access_enabled_v1003)
                        copy_game_memory_direct_944a0((void *)(value_90 + header_video_address_v1003 + 4120), value_82 + 184, 28, 1);
                    else
                        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, value_90 + header_video_address_v1003 + 4120,
                                                value_82 + 184, 28);
                    goto LABEL_371;
                }
                goto LABEL_290;
            }
        LABEL_300:
            value_87 = AT(uint32, value_5, 160);
            if (!value_87 || !value_75)
                goto LABEL_421;
            value_192 = value_74;
            value_188 = 0;
            value_88 = *(uint32 *)value_5;
            if ((uint32)value_48) {
                pointer_14 = *(uint32 **)(value_5 + 96);
                if (!value_88) {
                    pointer_18 = (void **)(pointer_14 + 270);
                    if (!pointer_14)
                        pointer_18 = (void **)(value_5 + 80);
                    pointer_15 = *pointer_18;
                    goto LABEL_340;
                }
                if (pointer_14 && (int)pointer_14[10] >= 2 && LOW32(ymmword_4497478.m256_f32[0]) == value_88 &&
                    *(uint64 *)ymmword_44974D8.m256_f32 && *(int *)(*(uint64 *)ymmword_44974D8.m256_f32 + 40LL) >= 2 &&
                    *(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 32LL) == pointer_14[8] &&
                    *(uint32 *)(*(uint64 *)ymmword_44974D8.m256_f32 + 36LL) == pointer_14[9]) {
                    pointer_15 = *(void **)(*(uint64 *)ymmword_44974D8.m256_f32 + 1080LL);
                    AT(float, value_5, 216) = ymmword_4497538.m256_f32[5];
                } else {
                    pointer_16 = (void **)(pointer_14 + 270);
                    if (!pointer_14)
                        pointer_16 = (void **)(value_5 + 80);
                    pointer_15 = *pointer_16;
                }
            } else {
                pointer_14 = *(uint32 **)(value_5 + 96);
                pointer_17 = (void **)(pointer_14 + 270);
                if (!pointer_14)
                    pointer_17 = (void **)(value_5 + 80);
                pointer_15 = *pointer_17;
                if (!value_88)
                    goto LABEL_340;
            }
            value_91 = 0;
            if (value_88 == pictures_data_b48720[value_48])
                goto LABEL_331;
            value_91 = 1;
            if (value_88 == pictures_data_b48720[value_48 + 2])
                goto LABEL_331;
            value_91 = 2;
            if (value_88 == pictures_data_b48720[value_48 + 4])
                goto LABEL_331;
            value_91 = 3;
            if (value_88 == pictures_data_b48720[value_48 + 6] || (value_91 = 4, value_88 == pictures_data_b48720[value_48 + 8]) ||
                (value_91 = 5, value_88 == pictures_data_b48720[value_48 + 10]) ||
                (value_91 = 6, value_88 == pictures_data_b48720[value_48 + 12]) ||
                (value_91 = 7, value_88 == pictures_data_b48720[value_48 + 14]) ||
                (value_91 = 8, value_88 == pictures_data_b48720[value_48 + 16]) ||
                (value_91 = 9, value_88 == pictures_data_b48720[value_48 + 18]) ||
                (value_91 = 10, value_88 == pictures_data_b48720[value_48 + 20])) {
            LABEL_331:
                header_picture_9aa90 = load_header_picture_9aa90((uint32)value_48, value_91, value_55, 0);
                value_5 = value_191;
                if (!header_picture_9aa90) {
                    value_106 = *(uint32 *)value_191;
                    value_107 = value_191;
                    close_gif_animation_98100(value_191);
                    text_9 = value_107 + 184;
                    AT(uint64, value_107, 184) = 0x400000003LL;
                    AT(uint32, value_107, 192) = value_106;
                    goto LABEL_373;
                }
            LABEL_332:
                value_92 = value_5;
                memcpy(*(void **)(value_5 + 128), header_picture_9aa90, value_188);
                goto LABEL_344;
            }
            if (value_88 == 609500599) {
                header_picture_9aa90 = *(void **)(value_5 + 80);
                if (header_picture_9aa90)
                    goto LABEL_332;
            }
        LABEL_340:
            pointer_19 = (uint32 *)(value_5 + 92);
            pointer_20 = pointer_14 + 8;
            value_92 = value_5;
            if (pointer_14)
                pointer_19 = pointer_14 + 9;
            else
                pointer_20 = (uint32 *)(value_5 + 88);
            if (!(uint32)resize_picture_9aee0(pointer_15, *pointer_20, *pointer_19, AT(uint64, value_5, 128), value_55, 0)) {
                value_110 = *(uint32 *)value_92;
                close_gif_animation_98100(value_92);
                text_9 = value_92 + 184;
                AT(uint64, value_92, 184) = 0x600000003LL;
                AT(uint32, value_92, 192) = value_110;
            LABEL_373:
                value_111 = (uint32)(28 * value_48);
                if (is_direct_memory_access_enabled_v1003)
                    copy_game_memory_direct_944a0((void *)(value_111 + header_video_address_v1003 + 4120), text_9, 28, 1);
                else
                    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, value_111 + header_video_address_v1003 + 4120, text_9,
                                            28);
                goto LABEL_225;
            }
        LABEL_344:
            AT(uint8, value_92, 196) |= 1u;
            text_7 = value_92 + 184;
            text_18 = value_92 + 184;
            value_93 = (uint32)(28 * value_48);
            value_162 = value_93 + 4120;
            if (is_direct_memory_access_enabled_v1003)
                game_memory_direct_4 = copy_game_memory_direct_944a0((void *)(value_93 + 4120 + header_video_address_v1003), text_7, 28, 1);
            else
                game_memory_direct_4 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                               (int)value_93 + 4120 + (int)header_video_address_v1003, text_7, 28);
            value_6 = value_190;
            value_94 = value_188;
            if (game_memory_direct_4) {
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
            } else {
                value_95 = value_191;
                value_177 = (uint32)(28 * value_48);
                text_8 = (char *)0xD4000LL + header_video_address_v1003;
                current_header_video_address_v1003_6 = header_video_address_v1003;
                if (!(uint32)value_48)
                    text_8 = (char *)(header_video_address_v1003 + 0x4000);
                text_17 = text_8;
                if (value_188) {
                    value_5 = 0;
                    value_96 = 0;
                    while (1) {
                        value_97 = value_94 - value_96;
                        value_98 = ((uint16)value_96 + (uint16)current_header_video_address_v1003_6) & 0xFFF;
                        if (4096 - value_98 < value_94 - value_96)
                            value_97 = 4096 - value_98;
                        if (AT(uint64, value_95, 144) == value_94) {
                            value_99 = AT(uint64, value_95, 128);
                            value_100 = AT(uint64, value_95, 136);
                            value_182 = value_5;
                            value_101 = memcmp((void *)(value_96 + value_99), (void *)(value_96 + value_100), value_97);
                            value_5 = value_182;
                            value_94 = value_188;
                            value_102 = value_96 + value_97;
                            value_103 = value_96;
                            LOW8(value_104) = value_101 == 0;
                            if (value_101)
                                value_103 = value_102;
                            value_96 = value_102;
                        } else {
                            value_96 += value_97;
                            value_104 = 0;
                            value_103 = value_96;
                        }
                        if (((uint8)value_104 | (value_96 == value_94)) == 1 && value_103 > value_5) {
                            value_105 = value_5;
                            LOW32(value_182) = value_104;
                            write_picture_memory_2 = write_picture_memory_987c0(
                                (int64)&text_17[value_5], value_5 + AT(uint64, value_191, 128), (int)value_103 - (int)value_5);
                            LOW8(value_104) = value_182;
                            value_94 = value_188;
                            value_5 = value_105;
                            if (write_picture_memory_2)
                                break;
                        }
                        value_95 = value_191;
                        if ((uint8)value_104)
                            value_5 = value_96;
                        if (value_96 >= value_94)
                            goto LABEL_368;
                    }
                    AT(uint64, value_191, 144) = 0;
                LABEL_371:
                    value_6 = value_190;
                    LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                    LOW32(value_53) = 250;
                    goto LABEL_226;
                }
            LABEL_368:
                value_108 = value_95;
                value_109 = value_94;
                memcpy(*(void **)(value_95 + 136), *(void **)(value_95 + 128), value_94);
                AT(uint64, value_108, 144) = value_109;
                AT(uint64, value_108, 184) = 2;
                AT(uint32, value_108, 192) = *(uint32 *)value_108;
                AT(uint16, value_108, 200) = value_55;
                AT(uint16, value_108, 202) = 0;
                pointer_21 = (void *)(header_video_address_v1003 + value_162);
                if (is_direct_memory_access_enabled_v1003)
                    game_memory_direct_5 = copy_game_memory_direct_944a0(pointer_21, text_18, 28, 1);
                else
                    game_memory_direct_5 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_21, text_18, 28);
                LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                LOW32(value_53) = 250;
                value_112 = value_177;
                value_6 = value_190;
                value_113 = value_191;
                value_38 = game_memory_direct_5 == 0;
                pointer_22 = pointer_32;
                if (value_38) {
                    wide_1 = *(uint128 *)pointer_32;
                    ++AT(uint32, value_191, 196);
                    value_114 = pointer_22[4];
                    value_115 = value_113;
                    value_188 = value_113 + 196;
                    AT(uint32, value_113, 120) = value_114;
                    AT(uint128, value_113, 104) = wide_1;
                    AT(uint32, value_113, 160) = 0;
                    clock_gettime(4, &value_175);
                    value_38 = is_direct_memory_access_enabled_v1003 == 0;
                    AT(uint64, value_115, 176) = 1000 * value_175 + value_176 / 0xF4240;
                    value_116 =
                        value_38 ? write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                           value_112 + (uint32)header_video_address_v1003 + 4132, value_188, 4)
                                 : copy_game_memory_direct_944a0((void *)(value_112 + header_video_address_v1003 + 4132), value_188, 4, 1);
                    value_6 = value_190;
                    LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                    value_5 = value_191;
                    value_74 = value_192;
                    if (!value_116) {
                        value_123 = *(uint32 *)value_191;
                        if (!*(uint32 *)value_191 ||
                            value_123 != pictures_data_b48720[value_48] && value_123 != pictures_data_b48720[value_48 + 2] &&
                                value_123 != pictures_data_b48720[value_48 + 4] && value_123 != pictures_data_b48720[value_48 + 6] &&
                                value_123 != pictures_data_b48720[value_48 + 8] && value_123 != pictures_data_b48720[value_48 + 10] &&
                                value_123 != pictures_data_b48720[value_48 + 12] && value_123 != pictures_data_b48720[value_48 + 14] &&
                                value_123 != pictures_data_b48720[value_48 + 16] && value_123 != pictures_data_b48720[value_48 + 18] &&
                                value_123 != pictures_data_b48720[value_48 + 20]) {
                            value_124 = value_183 >> 4;
                            clock_gettime(4, &value_175);
                            value_125 = 1000 * value_175 + value_176 / 0xF4240;
                            clock_gettime(4, &value_175);
                            value_74 = value_192;
                            value_5 = value_191;
                            *(uint128 *)(&value_4 - 2) = 0x20C49BA5E353F7CFuLL;
                            header_next_frame_at_v1003 =
                                value_125 + 3 * (value_176 / 0x3E8 - value_124 + 1000000 * (value_175 - value_179)) / 0x3E8;
                        }
                        value_87 = AT(uint32, value_5, 160);
                    LABEL_421:
                        if (value_87) {
                            current_header_next_frame_at_v1003 = header_next_frame_at_v1003;
                            value_6 = value_190;
                            LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                        } else {
                            current_header_next_frame_at_v1003 = value_161;
                            value_6 = value_190;
                            LOW8(current_close_memory_video) = (uint8)current_header_ring_position_v1003_7;
                            if (((uint8)value_74 & (uint8)value_189) == 1) {
                                current_header_next_frame_at_v1003 = header_next_frame_at_v1003;
                                if (AT(uint64, value_5, 168) > (uint64)header_next_frame_at_v1003)
                                    current_header_next_frame_at_v1003 = AT(uint64, value_5, 168);
                            }
                        }
                        value_53 = current_header_next_frame_at_v1003 - value_185;
                        if (value_53 < 6)
                            value_53 = 5;
                        if (value_53 >= 250)
                            LOW32(value_53) = 250;
                    }
                }
            }
        LABEL_226:
            if ((int)value_53 < (int)value_6)
                value_6 = (uint32)value_53;
            if (header_next_frame_at_v1003 != current_header_next_frame_at_v1003_2)
                pictures_int_44953d4 = value_48 ^ 1;
            LOW8(value_46) = value_181;
        LABEL_190:
            value_47 = 1;
            value_38 = (current_close_memory_video & 1) == 0;
            LOW32(current_close_memory_video) = 0;
        } while (!value_38);
        if (value_178 <= 0xBB7) {
            if (vector_1.m128i_i32[3]) {
                if ((int)value_6 > 33) {
                    LOW32(value_6) = 33;
                    if (!(uint16)header_video_flags_v1003) {
                        current_header_picture_table_v1003 = header_picture_table_v1003;
                        if (header_picture_table_v1003) {
                            value_149 = 0;
                            if ((header_picture_flags_v1003 & 1) == 0) {
                                current_header_picture_table_v1003_2 = &header_picture_table_v1003;
                                value_150 = 0;
                                goto LABEL_549;
                            }
                            value_150 = 1;
                            if ((header_picture_flags_v1003 & 2) == 0)
                                goto LABEL_524;
                            value_150 = 2;
                            if ((header_picture_flags_v1003 & 4) == 0 || (value_150 = 3, (header_picture_flags_v1003 & 8) == 0) ||
                                (value_150 = 4, (header_picture_flags_v1003 & 0x10) == 0) ||
                                (value_150 = 5, (header_picture_flags_v1003 & 0x20) == 0) ||
                                (value_150 = 6, (header_picture_flags_v1003 & 0x40) == 0) ||
                                (value_150 = 7, (header_picture_flags_v1003 & 0x80u) == 0) ||
                                (value_150 = 8, (header_picture_flags_v1003 & 0x100) == 0) ||
                                (value_150 = 9, (header_picture_flags_v1003 & 0x200) == 0)) {
                            LABEL_524:
                                current_header_picture_table_v1003_2 = &header_picture_table_v1003;
                                goto LABEL_549;
                            }
                            value_150 = 10;
                            current_header_picture_table_v1003_2 = &header_picture_table_v1003;
                            LOW32(value_6) = 33;
                            if ((header_picture_flags_v1003 & 0x400) == 0)
                                goto LABEL_549;
                        }
                        current_header_picture_table_v1003 = header_picture_table_b_v1003;
                        if (header_picture_table_b_v1003) {
                            if ((header_picture_flags_b_v1003 & 1) == 0) {
                                value_150 = 0;
                                value_149 = 1;
                                current_header_picture_table_v1003_2 = &header_picture_table_b_v1003;
                                goto LABEL_549;
                            }
                            value_149 = 1;
                            if ((header_picture_flags_b_v1003 & 2) == 0) {
                                current_header_picture_table_v1003_2 = &header_picture_table_b_v1003;
                                value_150 = 1;
                                goto LABEL_549;
                            }
                            value_150 = 2;
                            if ((header_picture_flags_b_v1003 & 4) == 0 || (value_150 = 3, (header_picture_flags_b_v1003 & 8) == 0) ||
                                (value_150 = 4, (header_picture_flags_b_v1003 & 0x10) == 0) ||
                                (value_150 = 5, (header_picture_flags_b_v1003 & 0x20) == 0) ||
                                (value_150 = 6, (header_picture_flags_b_v1003 & 0x40) == 0) ||
                                (value_150 = 7, (header_picture_flags_b_v1003 & 0x80u) == 0) ||
                                (value_150 = 8, (header_picture_flags_b_v1003 & 0x100) == 0) ||
                                (value_150 = 9, (header_picture_flags_b_v1003 & 0x200) == 0)) {
                                current_header_picture_table_v1003_2 = &header_picture_table_b_v1003;
                                goto LABEL_549;
                            }
                            value_150 = 10;
                            current_header_picture_table_v1003_2 = &header_picture_table_b_v1003;
                            LOW32(value_6) = 33;
                            if ((header_picture_flags_b_v1003 & 0x400) == 0) {
                            LABEL_549:
                                load_header_picture_9aa90(value_149, value_150, current_header_picture_table_v1003,
                                                          current_header_picture_table_v1003_2[1]);
                                LOW32(value_6) = 1;
                            }
                        }
                    }
                }
            }
        }
    LABEL_24:
        value_2 = 1000 * value_6;
    LABEL_4:
        usleep(value_2);
    }
    return 0;
}

extern Vec256 ymmword_4497538;
extern Vec256 ymmword_4497518;
extern Vec256 ymmword_44974D8;
extern Vec256 ymmword_44974B8;
extern Vec256 ymmword_4497498;
extern Vec256 ymmword_4497478;
extern Vec256 ymmword_4497618;
extern Vec256 ymmword_44975F8;
extern Vec256 ymmword_44975B8;
extern Vec256 ymmword_4497598;
extern Vec256 ymmword_4497578;
extern Vec256 ymmword_4497558;
extern Vec256 ymmword_44976B8;
extern Vec256 ymmword_44976D8;
extern Vec256 ymmword_44976F8;

// Frees all buffers and clears the state of the header pictures and video.
void reset_header_media_state_97b80(void) {
    close_gif_animation_98100(&header_animation_a_v1003);
    free_thunk(header_video_frames_a_v1003);
    free_thunk(*(&header_video_frames_a_v1003 + 1));
    *(uint128 *)ymmword_4497538.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497538.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497518.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497518.m256_f32[4] = 0u;
    *(uint128 *)&header_video_frames_a_v1003 = 0u;
    *((uint128 *)&header_video_frames_a_v1003 + 1) = 0u;
    *(uint128 *)ymmword_44974D8.m256_f32 = 0u;
    *(uint128 *)&ymmword_44974D8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_44974B8.m256_f32 = 0u;
    *(uint128 *)&ymmword_44974B8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497498.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497498.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497478.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497478.m256_f32[4] = 0u;
    close_gif_animation_98100(&header_animation_b_v1003);
    free_thunk(header_video_frames_b_v1003);
    free_thunk(*(&header_video_frames_b_v1003 + 1));
    *(uint128 *)ymmword_4497618.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497618.m256_f32[4] = 0u;
    *(uint128 *)ymmword_44975F8.m256_f32 = 0u;
    *(uint128 *)&ymmword_44975F8.m256_f32[4] = 0u;
    *(uint128 *)&header_video_frames_b_v1003 = 0u;
    *((uint128 *)&header_video_frames_b_v1003 + 1) = 0u;
    *(uint128 *)ymmword_44975B8.m256_f32 = 0u;
    *(uint128 *)&ymmword_44975B8.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497598.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497598.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497578.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497578.m256_f32[4] = 0u;
    *(uint128 *)ymmword_4497558.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497558.m256_f32[4] = 0u;
    close_memory_video(header_video_clock_a_v1003);
    free_thunk(header_video_buffer_v1003);
    header_video_clock_a_v1003 = 0;
    header_video_buffer_v1003 = 0;
    LOW8(header_video_flags_v1003) = 0;
    close_memory_video(header_video_clock_b_v1003);
    free_thunk(header_video_ring_header_v1003);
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
}

extern Vec256 ymmword_4495410;

// Lists the pictures in the images folder and writes the list to the menu.
int64 publish_header_picture_list_97cf0() {
    int value_1, value_5, value_6, value_8, value_9, value_10, value_12, value_13;
    uint64 value_2;
    int64 value_3, result, value_7, value_11;
    uint8 value_4;
    float amount_1, amount_2;
    DIR *pointer_1;
    DIR *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 *pointer_3;
    void *pointer_4;
    char *text;
    uint32 *pointer_5;
    DIR *dirp;

    pointer_1 = (DIR *)opendir("/data/leonida/images");
    if (pointer_1) {
        pointer_2 = pointer_1;
        text_1 = (char *)readdir(pointer_1);
        if (text_1) {
            text_2 = text_1;
            value_1 = 0;
            value_13 = 0;
            value_12 = 0;
            dirp = pointer_2;
            do {
                if (value_1 == 4096)
                    break;
                value_2 = strlen(text_2 + 8);
                if (text_2[8] != 46 && value_2 < 0x3C) {
                    text_3 = strrchr(text_2 + 8, 46);
                    if (text_3 &&
                        ((text_4 = text_3, !strcasecmp(text_3, ".png")) || !strcasecmp(text_4, ".jpg") || !strcasecmp(text_4, ".jpeg") ||
                         !strcasecmp(text_4, ".gif")) &&
                        (text_2[6] & 0xF7) == 0) {
                        pointer_2 = dirp;
                        if (value_12 == 128) {
                            value_12 = 128;
                            value_13 = 1;
                        } else {
                            value_3 = (int64)value_12 << 6;
                            *(uint128 *)((char *)&data_44953c0 + value_3 + 208) = 0u;
                            *(uint128 *)((char *)&data_44953c0 + value_3 + 224) = 0u;
                            *(uint128 *)((char *)&data_44953c0 + value_3 + 176) = 0u;
                            *(uint128 *)((char *)&data_44953c0 + value_3 + 192) = 0u;
                            pointer_5 = (uint32 *)((char *)&data_44953c0 + value_3 + 176);
                            memcpy(pointer_5, text_2 + 8, value_2);
                            value_4 = text_2[8];
                            if (value_4) {
                                pointer_3 = (uint8 *)(text_2 + 9);
                                value_5 = -2128831035;
                                do {
                                    value_5 = 16777619 * (value_5 ^ value_4);
                                    value_4 = *pointer_3++;
                                } while (value_4);
                            } else {
                                value_5 = -2128831035;
                            }
                            ++value_12;
                            pointer_5[15] = value_5;
                        }
                    } else {
                        pointer_2 = dirp;
                    }
                }
                ++value_1;
                text_2 = (char *)readdir(pointer_2);
            } while (text_2);
        } else {
            value_12 = 0;
            value_13 = 0;
        }
        closedir(pointer_2);
        amount_1 = *(float *)&value_13;
        value_6 = value_12;
    } else {
        amount_1 = 0.0;
        value_6 = 0;
    }
    qsort(&pictures_data_4495470, value_6, 0x40u, j_strcasecmp_981e0);
    header_picture_count_v1003 = value_6;
    LOW8(ymmword_4495410.m256_f32[3]) |= 1u;
    amount_2 = amount_1;
    if (is_direct_memory_access_enabled_v1003) {
        result = copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4108), (uint32)&ymmword_4495410.m256_f32[3], 4, 1);
        if ((uint32)result)
            return result;
    } else {
        result = write_game_memory_83b50((void *)game_process_pid_v1003, (int)header_video_address_v1003 + 4108,
                                         (int64)&ymmword_4495410.m256_f32[3], 4);
        if ((uint32)result)
            return result;
    }
    if (value_6 > 0) {
        value_7 = 0x2000;
        value_8 = 0;
        value_9 = value_6;
        do {
            value_10 = 64;
            if (value_9 < 64)
                value_10 = value_9;
            pointer_4 = (void *)(header_video_address_v1003 + ((uint32)value_7 & 0xFFFFF000));
            value_11 = (uint32)(value_10 << 6);
            if (is_direct_memory_access_enabled_v1003) {
                result = copy_game_memory_direct_944a0(pointer_4, (uint32)value_7 + (uint32)&data_44953c0 - 8016, value_11, 1);
                if ((uint32)result)
                    return result;
            } else {
                result = write_game_memory_83b50((void *)game_process_pid_v1003, (uint32)pointer_4, (int64)&data_44953c0 + value_7 - 8016,
                                                 value_11);
                if ((uint32)result)
                    return result;
            }
            value_7 += 4096;
            value_9 -= 64;
            value_8 += 64;
        } while (value_6 > value_8);
    }
    LOW32(ymmword_4495410.m256_f32[4]) = value_6;
    ymmword_4495410.m256_f32[5] = amount_2;
    if (is_direct_memory_access_enabled_v1003)
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4112), (uint32)&ymmword_4495410.m256_f32[4], 8, 1);
    else
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4112, (int64)&ymmword_4495410.m256_f32[4], 8);
    ++LOW32(ymmword_4495410.m256_f32[3]);
    if (is_direct_memory_access_enabled_v1003)
        copy_game_memory_direct_944a0((void *)(header_video_address_v1003 + 4108), (uint32)&ymmword_4495410.m256_f32[3], 4, 1);
    else
        write_game_memory_83b50((void *)game_process_pid_v1003, header_video_address_v1003 + 4108, (int64)&ymmword_4495410.m256_f32[3], 4);
    text = " (more not listed)";
    if (amount_2 == 0.0)
        text = &byte_a816a4;
    LOW32(result) = log_printf_7eef0("hdrpic: %s: %d pictures%s", "/data/leonida/images", (uint32)value_6, text);
    return result;
}

// Frees the buffers of one animated picture decoder.
void close_gif_animation_98100(int64 arg_1) {
    uint64 *pointer_1;

    pointer_1 = *(uint64 **)(arg_1 + 96);
    if (pointer_1) {
        free_thunk(pointer_1[135]);
        free_thunk(pointer_1[136]);
        free_thunk(pointer_1[137]);
        AT(uint128, pointer_1, 135) = 0u;
        AT(uint128, pointer_1, 137) = 0u;
        free_thunk(AT(uint64, arg_1, 96));
    }
    free_thunk(AT(uint64, arg_1, 72));
    free_thunk(AT(uint64, arg_1, 80));
    AT(uint64, arg_1, 96) = 0;
    *(uint32 *)arg_1 = 0;
    AT(uint128, arg_1, 72) = 0u;
}

// Probably: zeroes four pointer sized fields inside a decoder object.
void clear_decoder_frame_fields_98190(void **pointer_1) {
    free_thunk(pointer_1[135]);
    free_thunk(pointer_1[136]);
    free_thunk(pointer_1[137]);
    AT(uint128, pointer_1, 135) = 0u;
    AT(uint128, pointer_1, 137) = 0u;
}

// Writes picture data into the game in page pieces, falling back between two write ways.
int64 write_picture_memory_987c0(int64 arg_1, int64 text, uint32 arg_2) {
    uint32 value_1, value_3;
    int value_2, write_game_memory_direct_2, is_direct_memory_access_enabled_v1003_2, write_kernel_memory_2, value_5;
    int64 kernel_process, value_4, value_6;
    char *text_2;
    char *text_3;
    uint32 s1[1024];
    uint64 s[133];
    uint64 n[6];

    value_1 = 0;
    memset(s, 0, sizeof(s));
    if (!arg_2)
        return value_1;
    value_6 = data_aba050 - 12LL;
    while (1) {
        value_3 = 4096 - (arg_1 & 0xFFF);
        is_direct_memory_access_enabled_v1003_2 = is_direct_memory_access_enabled_v1003;
        if (value_3 >= arg_2)
            value_3 = arg_2;
        if (!is_direct_memory_access_enabled_v1003 || picture_write_budget_v1003 <= 0)
            goto LABEL_16;
        pthread_mutex_lock(&game_memory_lock_v1003);
        write_game_memory_direct_2 = write_game_memory_direct_93ce0((void *)arg_1, text, arg_2, s);
        pthread_mutex_unlock(&game_memory_lock_v1003);
        if (write_game_memory_direct_2 == -2)
            break;
        if (write_game_memory_direct_2 >= 0)
            goto LABEL_8;
        picture_write_budget_v1003 = -1;
        log_printf_7eef0("kio: short way failed, the long one from now on");
        is_direct_memory_access_enabled_v1003_2 = is_direct_memory_access_enabled_v1003;
    LABEL_16:
        if (is_direct_memory_access_enabled_v1003_2) {
            if ((uint32)copy_game_memory_direct_944a0((void *)arg_1, text, value_3, 1))
                return (uint32)-1;
        } else if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, arg_1, text, value_3)) {
            return (uint32)-1;
        }
        if (!is_direct_memory_access_enabled_v1003 || picture_write_budget_v1003 || value_3 < 0x40 ||
            !memcmp((void *)text, (void *)(text + 8), value_3 - 8))
            goto LABEL_7;
        pthread_mutex_lock(&game_memory_lock_v1003);
        if ((uint32)map_game_write_range_93f10((void *)arg_1, value_3, (int)s))
            goto LABEL_3;
        if (s[3]) {
            kernel_process = arg_1 + s[3] - s[1];
            if (!kernel_process)
                goto LABEL_3;
        } else {
            value_4 = s[((uint64)(arg_1 - s[1]) >> 12) + 5];
            if ((value_4 & 1) == 0 || (value_4 & 0x400000000000000LL) != 0 && (is_game_code_locked_v1003 & 1) != 0)
                goto LABEL_3;
            kernel_process = s[4] + (value_4 & 0xFFFFFFFFFF000LL | arg_1 & 0xFFF);
            if (!kernel_process)
                goto LABEL_3;
        }
        if (!(uint32)read_kernel_memory(value_6 + s[0], s1, 16) && s1[3] == game_process_pid_v1003 &&
            (is_direct_write_usable_v1003 || s1[2] == 1 && (s1[0] & 0x2000) == 0)) {
            n[0] = value_3;
            if (!(uint32)read_kernel_memory(kernel_process, s1, value_3) && !memcmp(s1, (void *)text, n[0])) {
                write_kernel_memory_2 = write_kernel_memory(text, kernel_process, n[0]);
                pthread_mutex_unlock(&game_memory_lock_v1003);
                text_2 = "long";
                if (!write_kernel_memory_2)
                    text_2 = "short";
                value_2 = 2 * (write_kernel_memory_2 == 0) - 1;
                goto LABEL_4;
            }
        }
    LABEL_3:
        pthread_mutex_unlock(&game_memory_lock_v1003);
        value_2 = -1;
        text_2 = "long";
    LABEL_4:
        picture_write_budget_v1003 = value_2;
        text_3 = "large";
        if (!s[3])
            text_3 = "4 KB";
        log_printf_7eef0("kio: long writes the %s way (%s pages)", text_2, text_3);
        s[2] = 0;
    LABEL_7:
        write_game_memory_direct_2 = value_3;
    LABEL_8:
        arg_1 += (uint32)write_game_memory_direct_2;
        text += (uint32)write_game_memory_direct_2;
        arg_2 -= write_game_memory_direct_2;
        if (!arg_2)
            return 0;
    }
    value_5 = pictures_int_449774c;
    value_1 = -1;
    ++pictures_int_449774c;
    if (!value_5)
        log_printf_7eef0("kio: the game is closing, nothing more is written");
    return value_1;
}

// Decodes the next frame of an animated picture and returns its delay.
int64 gif_decode_next_frame_98b50(int64 *pointer_1, int *pointer_2) {
    Vec256 vector_1, vector_17, vector_18, vector_28, vector_29, vector_39, vector_40, vector_50, vector_51, vector_61, vector_62,
        vector_72, vector_73, vector_83;
    Vec256 vector_84, vector_95, i, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107,
        vector_108, vector_109, vector_110;
    Vec256 vector_111, vector_112, vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120,
        vector_121, vector_122, vector_123, vector_124;
    Vec256 vector_125, vector_126, vector_127, vector_128, vector_129, vector_130, vector_131;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_97, vector_98, vector_99;
    uint64 value_1, value_2, value_4, value_7, value_13, value_19, value_20, value_22, value_23, value_25, value_36, value_37, value_38,
        value_39;
    uint64 value_41, value_42, value_43, value_44, value_50, value_51, value_55, value_62, value_68, value_107, value_108, value_109;
    int64 value_3, value_5, value_9, value_11, value_14, value_15, value_16, value_21, value_24, result, value_28, value_30, value_31,
        value_32;
    int64 value_33, value_34, value_35, malloc_thunk_2, value_40, value_45, value_47, value_58, value_59, value_70, value_73, value_76,
        value_78, value_79;
    int64 value_80, value_81, value_82, value_83, value_84, value_85, value_86, value_88, value_89, value_91, value_92, j, value_93, na;
    int64 value_117, value_118, value_119;
    int value_6, value_10, value_17, value_18, value_27, value_29, value_46, value_48, value_49, value_52, value_53, value_54, value_56,
        value_60;
    int value_61, value_63, value_66, value_71, value_72, value_74, value_75, value_90, value_94, value_95, value_96, value_97, value_98,
        value_99;
    int value_101, value_102, value_110, value_111, value_112, value_114, value_115, value_116;
    char value_8, value_77, value_106, value_120;
    uint32 value_12, value_26, value_57, value_64, value_65, value_67, value_100, value_103, value_104, value_105, n, value_113;
    Vec256 vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_19, vector_20,
        vector_21, vector_22;
    Vec256 vector_23, vector_24, vector_25, vector_26, vector_27, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35,
        vector_36, vector_37, vector_38;
    Vec256 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec256 vector_57, vector_58, vector_59, vector_60, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69,
        vector_70, vector_71, vector_74;
    Vec256 vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_82, vector_85, vector_86, vector_87,
        vector_88, vector_89, vector_90;
    Vec256 vector_91, vector_92, vector_93, vector_94, vector_96;
    int128 wide_1, wide_2;
    bool value_69, value_87;
    char *text_1;
    uint16 *pointer_3;
    uint8 *pointer_4;
    void *pointer_5;
    void *pointer_6;
    char *realloc_thunk_2;
    char *text_2;
    uint32 buffer_1[274];

    vector_1.m256_f32[0] = -1.7014118e38;
    vector_1.m256_f32[1] = -1.7014118e38;
    vector_1.m256_f32[2] = -1.7014118e38;
    vector_1.m256_f32[3] = -1.7014118e38;
    vector_1.m256_f32[4] = -1.7014118e38;
    vector_1.m256_f32[5] = -1.7014118e38;
    vector_1.m256_f32[6] = -1.7014118e38;
    vector_1.m256_f32[7] = -1.7014118e38;
    vector_2 = (Vec128)0x502808080808080uLL;
    vector_3 = (Vec128)0x80800F0C09060300LL;
    value_106 = 1;
    for (i = vector_1;; vector_1 = i) {
        value_1 = pointer_1[1];
        value_2 = pointer_1[3];
        value_101 = -1;
        value_105 = 0;
        value_102 = 0;
    LABEL_3:
        if (value_2 < value_1 && *((uint32 *)pointer_1 + 12) < *((uint32 *)pointer_1 + 11))
            break;
    LABEL_39:
        result = 0;
        if ((value_106 & 1) == 0 || !*((uint32 *)pointer_1 + 12))
            return result;
        value_106 = 0;
        pointer_1[3] = pointer_1[2];
        *((uint32 *)pointer_1 + 12) = 0;
        *((uint32 *)pointer_1 + 278) = 0;
        memset((void *)pointer_1[135], 0, 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9));
        vector_3 = (Vec128)0x80800F0C09060300LL;
        vector_2 = (Vec128)0x502808080808080uLL;
    }
    value_3 = *pointer_1;
    value_4 = value_2;
    value_5 = *pointer_1 + 12;
    while (1) {
        value_6 = AT(uint8, value_3, value_4);
        if (value_6 != 44) {
            if (value_6 != 33)
                goto LABEL_39;
            if (value_4 + 2 <= value_1) {
                value_23 = value_4 + 2;
                while (value_23 < value_1) {
                    value_24 = AT(uint8, value_3, value_23);
                    value_25 = value_23;
                    value_23 += value_24 + 1;
                    if (!value_24) {
                        value_2 = value_25 + 1;
                        pointer_1[3] = value_2;
                        if (value_4 + 7 < value_1 && *(uint8 *)(value_3 + value_4 + 1) == 0xF9 && *(uint8 *)(value_3 + value_4 + 2) >= 4u) {
                            value_26 = *(uint8 *)(value_3 + value_4 + 3);
                            value_101 = -1;
                            value_102 = (value_26 >> 2) & 7;
                            value_105 = 10 * *(uint16 *)(value_3 + value_4 + 4);
                            if ((value_26 & 1) != 0)
                                value_101 = *(uint8 *)(value_3 + value_4 + 6);
                        }
                        goto LABEL_3;
                    }
                }
            }
        LABEL_29:
            pointer_1[3] = value_1;
            value_2 = value_1;
            goto LABEL_3;
        }
        value_7 = value_4 + 10;
        if (value_4 + 10 > value_1)
            goto LABEL_29;
        vector_4 = (Vec128) * (uint64 *)(value_3 + value_4 + 1);
        value_8 = *(uint8 *)(value_3 + value_4 + 9);
        value_9 = *(uint16 *)(value_3 + value_4 + 3);
        value_10 = *(uint16 *)(value_3 + value_4 + 1);
        value_120 = value_8;
        if (value_8 < 0) {
            value_12 = value_8 & 7;
            value_13 = value_7 + (6LL << value_12);
            if (value_13 > value_1) {
                pointer_1[3] = value_1;
                goto LABEL_39;
            }
            value_14 = *(uint16 *)(value_3 + value_4 + 3);
            value_11 = (uint32)(2 << value_12);
            if (value_12 >= 3) {
                pointer_3 = (uint16 *)(value_3 + value_7);
                value_16 = 0;
                value_15 = value_11 + (value_11 | 0xFFFFFFFFFFFFFFF8LL);
                do {
                    vector_5 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(AT(Vec128, pointer_3, 1), vector_3)) |
                                        *(uint128 *)&PUT_DOWN(v_pshufb((Vec128)AT(uint64, pointer_3, 9), vector_2)));
                    vector_6 =
                        v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)*pointer_3,
                                                                                       (Vec128) * (uint16 *)((char *)pointer_3 + 3), 1),
                                                                              (Vec128)pointer_3[3], 2),
                                                                     (Vec128) * (uint16 *)((char *)pointer_3 + 9), 3),
                                                            (Vec128)pointer_3[6], 4),
                                                   (Vec128) * (uint16 *)((char *)pointer_3 + 15), 5),
                                          (Vec128)pointer_3[9], 6),
                                 (Vec128) * (uint16 *)((char *)pointer_3 + 21), 7);
                    pointer_3 += 12;
                    vector_7 = v256_pblendw(v256_pmovzxwd(vector_6), v256_pslld(v256_pmovzxbd(vector_5), 16), 170);
                    *(uint64 *)&wide_1 = vector_7.m256i_i64[0] | *(uint64 *)vector_1.m256_f32;
                    *((uint64 *)&wide_1 + 1) = vector_7.m256i_i64[1] | *(uint64 *)&vector_1.m256_f32[2];
                    *(uint64 *)&wide_2 = vector_7.m256i_i64[2] | *(uint64 *)&vector_1.m256_f32[4];
                    *((uint64 *)&wide_2 + 1) = vector_7.m256i_i64[3] | *(uint64 *)&vector_1.m256_f32[6];
                    *(uint128 *)&buffer_1[value_16] = wide_1;
                    *(uint128 *)&buffer_1[value_16 + 4] = wide_2;
                    value_16 += 8;
                } while (value_15 != value_16);
            } else {
                value_15 = 0;
            }
            pointer_4 = (uint8 *)(value_5 + 3 * value_15 + value_4);
            do {
                value_17 = *pointer_4;
                value_18 = *((uint16 *)pointer_4 - 1);
                pointer_4 += 3;
                buffer_1[value_15++] = value_18 | (value_17 << 16) | 0xFF000000;
            } while (value_11 != value_15);
            value_7 = value_13;
            text_1 = (char *)buffer_1;
            value_9 = value_14;
        } else {
            LOW32(value_11) = *((uint32 *)pointer_1 + 269);
            text_1 = (char *)pointer_1 + 52;
        }
        value_19 = value_7 + 1;
        value_4 = value_1;
        if (value_7 + 1 < value_1) {
            value_20 = value_7 + 1;
            while (value_20 < value_1) {
                value_21 = AT(uint8, value_3, value_20);
                value_22 = value_20;
                value_20 += value_21 + 1;
                if (!value_21) {
                    value_4 = value_22 + 1;
                    goto LABEL_24;
                }
            }
            value_4 = value_1;
        }
    LABEL_24:
        pointer_1[3] = value_4;
        if (value_7 < value_1)
            break;
        if (value_4 >= value_1)
            goto LABEL_39;
    }
    value_27 = *((uint32 *)pointer_1 + 278);
    value_118 = value_9;
    value_96 = value_10;
    if (value_27 == 3) {
        pointer_5 = (void *)pointer_1[136];
        if (pointer_5) {
            vector_97 = vector_4;
            memcpy((void *)pointer_1[135], pointer_5, 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9));
            vector_4 = vector_97;
            vector_1 = i;
            value_10 = value_96;
        }
    } else if (value_27 == 2) {
        value_28 = *((int *)pointer_1 + 282);
        if (value_28 > 0) {
            value_29 = *((uint32 *)pointer_1 + 281);
            value_30 = *((int *)pointer_1 + 280);
            value_31 = *((int *)pointer_1 + 279);
            value_32 = value_30 + value_28;
            value_33 = 4 * value_30;
            do {
                if (value_30 >= *((int *)pointer_1 + 9))
                    break;
                if (value_29 > 0) {
                    value_34 = value_31;
                    do {
                        value_35 = *((int *)pointer_1 + 8);
                        if (value_34 >= value_35)
                            break;
                        *(uint32 *)(pointer_1[135] + value_33 * value_35 + 4 * value_34++) = 0;
                    } while (value_34 < value_31 + value_29);
                }
                ++value_30;
                value_33 += 4;
            } while (value_30 < value_32);
        }
    }
    if (value_102 == 3) {
        pointer_6 = (void *)pointer_1[136];
        vector_98 = vector_4;
        value_36 = 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9);
        if (!pointer_6) {
            na = 4 * *((int *)pointer_1 + 8) * (int64) * ((int *)pointer_1 + 9);
            malloc_thunk_2 = malloc_thunk(value_36);
            value_36 = na;
            pointer_6 = (void *)malloc_thunk_2;
            pointer_1[136] = malloc_thunk_2;
            if (!malloc_thunk_2)
                return 4294967292LL;
        }
        memcpy(pointer_6, (void *)pointer_1[135], value_36);
        vector_1 = i;
        vector_4 = vector_98;
        value_10 = value_96;
    }
    vector_99 = v_pmovzxwd(vector_4);
    n = vector_4.m128i_u16[2];
    value_104 = vector_4.m128i_u16[3];
    if (vector_4.m128i_u16[2] == 0 || vector_4.m128i_i16[3] == 0)
        goto LABEL_138;
    value_110 = *(uint8 *)(*pointer_1 + value_7);
    if ((uint8)(value_110 - 9) < 0xF9u)
        goto LABEL_138;
    value_112 = 0;
    vector_8.m256i_i64[0] = (int)value_11;
    vector_8.m256i_i64[1] = (int)value_11;
    vector_8.m256i_i64[2] = (int)value_11;
    vector_8.m256i_i64[3] = (int)value_11;
    vector_9 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb800), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed720));
    vector_10 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_9.m256i_i8, *(Vec128 *)&vector_9.m256i_u64[2]), 216)), 31);
    vector_11 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aead80));
    vector_12 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_11.m256i_i8, *(Vec128 *)&vector_11.m256i_u64[2]), 216)), 31);
    vector_13 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae92e0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9900));
    vector_14 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]), 216)), 31);
    vector_15 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeada0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aecde0));
    vector_16 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2]), 216)), 31);
    vector_17 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_12, *((Vec256 *)text_1 + 1)), (Vec256)vector_12);
    vector_18 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_14, *((Vec256 *)text_1 + 2)), (Vec256)vector_14);
    vector_19 = AT(Vec256, text_1, 3);
    vector_100 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_10, *(Vec256 *)text_1), (Vec256)vector_10);
    vector_101 = vector_17;
    vector_102 = vector_18;
    vector_20 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ea0));
    vector_21 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_20.m256i_i8, *(Vec128 *)&vector_20.m256i_u64[2]), 216)), 31);
    vector_22 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9920), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8780));
    vector_23 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_22.m256i_i8, *(Vec128 *)&vector_22.m256i_u64[2]), 216)), 31);
    vector_103 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_16, vector_19), (Vec256)vector_16);
    vector_24 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea4a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90a0));
    vector_25 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_24.m256i_i8, *(Vec128 *)&vector_24.m256i_u64[2]), 216)), 31);
    vector_26 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d40), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9940));
    vector_27 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_26.m256i_i8, *(Vec128 *)&vector_26.m256i_u64[2]), 216)), 31);
    vector_28 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_23, *((Vec256 *)text_1 + 5)), (Vec256)vector_23);
    vector_29 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_25, *((Vec256 *)text_1 + 6)), (Vec256)vector_25);
    vector_30 = AT(Vec256, text_1, 7);
    vector_104 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_21, *((Vec256 *)text_1 + 4)), (Vec256)vector_21);
    vector_105 = vector_28;
    vector_106 = vector_29;
    vector_31 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d60));
    vector_32 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_31.m256i_i8, *(Vec128 *)&vector_31.m256i_u64[2]), 216)), 31);
    vector_33 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8200), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8460));
    vector_34 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_33.m256i_i8, *(Vec128 *)&vector_33.m256i_u64[2]), 216)), 31);
    vector_107 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_27, vector_30), (Vec256)vector_27);
    vector_35 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9f80), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9640));
    vector_36 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_35.m256i_i8, *(Vec128 *)&vector_35.m256i_u64[2]), 216)), 31);
    vector_37 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a20), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9660));
    vector_38 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_37.m256i_i8, *(Vec128 *)&vector_37.m256i_u64[2]), 216)), 31);
    vector_39 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_34, *((Vec256 *)text_1 + 9)), (Vec256)vector_34);
    vector_40 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_36, *((Vec256 *)text_1 + 10)), (Vec256)vector_36);
    vector_41 = AT(Vec256, text_1, 11);
    vector_108 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_32, *((Vec256 *)text_1 + 8)), (Vec256)vector_32);
    vector_109 = vector_39;
    vector_110 = vector_40;
    vector_42 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aecb60), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9fa0));
    vector_43 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_42.m256i_i8, *(Vec128 *)&vector_42.m256i_u64[2]), 216)), 31);
    vector_44 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed740), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae87a0));
    vector_45 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_44.m256i_i8, *(Vec128 *)&vector_44.m256i_u64[2]), 216)), 31);
    vector_111 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_38, vector_41), (Vec256)vector_38);
    vector_46 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeadc0));
    vector_47 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_46.m256i_i8, *(Vec128 *)&vector_46.m256i_u64[2]), 216)), 31);
    vector_48 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebdc0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebbc0));
    vector_49 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_48.m256i_i8, *(Vec128 *)&vector_48.m256i_u64[2]), 216)), 31);
    vector_50 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_45, *((Vec256 *)text_1 + 13)), (Vec256)vector_45);
    vector_51 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_47, *((Vec256 *)text_1 + 14)), (Vec256)vector_47);
    vector_52 = AT(Vec256, text_1, 15);
    vector_112 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_43, *((Vec256 *)text_1 + 12)), (Vec256)vector_43);
    vector_113 = vector_50;
    vector_114 = vector_51;
    vector_53 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea820));
    vector_54 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2]), 216)), 31);
    vector_55 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed760), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90c0));
    vector_56 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]), 216)), 31);
    vector_115 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_49, vector_52), (Vec256)vector_49);
    vector_57 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed780), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed4a0));
    vector_58 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_57.m256i_i8, *(Vec128 *)&vector_57.m256i_u64[2]), 216)), 31);
    vector_59 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec7e0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ec0));
    vector_60 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_59.m256i_i8, *(Vec128 *)&vector_59.m256i_u64[2]), 216)), 31);
    vector_61 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_56, *((Vec256 *)text_1 + 17)), (Vec256)vector_56);
    vector_62 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_58, *((Vec256 *)text_1 + 18)), (Vec256)vector_58);
    vector_63 = AT(Vec256, text_1, 19);
    vector_116 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_54, *((Vec256 *)text_1 + 16)), (Vec256)vector_54);
    vector_117 = vector_61;
    vector_118 = vector_62;
    vector_64 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec080));
    vector_65 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_64.m256i_i8, *(Vec128 *)&vector_64.m256i_u64[2]), 216)), 31);
    vector_66 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9300), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a40));
    vector_67 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_66.m256i_i8, *(Vec128 *)&vector_66.m256i_u64[2]), 216)), 31);
    vector_119 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_60, vector_63), (Vec256)vector_60);
    vector_68 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8480), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed7a0));
    vector_69 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_68.m256i_i8, *(Vec128 *)&vector_68.m256i_u64[2]), 216)), 31);
    vector_70 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aea4c0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9680));
    vector_71 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_70.m256i_i8, *(Vec128 *)&vector_70.m256i_u64[2]), 216)), 31);
    vector_72 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_67, *((Vec256 *)text_1 + 21)), (Vec256)vector_67);
    vector_73 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_69, *((Vec256 *)text_1 + 22)), (Vec256)vector_69);
    vector_74 = AT(Vec256, text_1, 23);
    vector_120 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_65, *((Vec256 *)text_1 + 20)), (Vec256)vector_65);
    vector_121 = vector_72;
    vector_122 = vector_73;
    vector_75 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a60), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9320));
    vector_76 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_75.m256i_i8, *(Vec128 *)&vector_75.m256i_u64[2]), 216)), 31);
    vector_77 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8a80), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aece00));
    vector_78 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_77.m256i_i8, *(Vec128 *)&vector_77.m256i_u64[2]), 216)), 31);
    vector_123 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_71, vector_74), (Vec256)vector_71);
    vector_79 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae7ee0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeade0));
    vector_80 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_79.m256i_i8, *(Vec128 *)&vector_79.m256i_u64[2]), 216)), 31);
    vector_81 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec0a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aeb3e0));
    vector_82 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_81.m256i_i8, *(Vec128 *)&vector_81.m256i_u64[2]), 216)), 31);
    vector_83 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_78, *((Vec256 *)text_1 + 25)), (Vec256)vector_78);
    vector_84 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_80, *((Vec256 *)text_1 + 26)), (Vec256)vector_80);
    vector_85 = AT(Vec256, text_1, 27);
    vector_124 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_76, *((Vec256 *)text_1 + 24)), (Vec256)vector_76);
    vector_125 = vector_83;
    vector_126 = vector_84;
    vector_86 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae9fc0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae90e0));
    vector_87 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_86.m256i_i8, *(Vec128 *)&vector_86.m256i_u64[2]), 216)), 31);
    vector_88 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae96a0), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aebde0));
    vector_89 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_88.m256i_i8, *(Vec128 *)&vector_88.m256i_u64[2]), 216)), 31);
    vector_127 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_82, vector_85), (Vec256)vector_82);
    vector_90 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec800), v256_pcmpgtq(vector_8, (Vec256)pictures_block_aed140));
    vector_91 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_90.m256i_i8, *(Vec128 *)&vector_90.m256i_u64[2]), 216)), 31);
    vector_92 = v256_packssdw(v256_pcmpgtq(vector_8, (Vec256)pictures_block_aec300), v256_pcmpgtq(vector_8, (Vec256)pictures_block_ae8d80));
    vector_93 = v256_pslld(v256_pmovzxwd(v_pshufd(v_packssdw(*(Vec128 *)vector_92.m256i_i8, *(Vec128 *)&vector_92.m256i_u64[2]), 216)), 31);
    vector_94 = AT(Vec256, text_1, 30);
    vector_95 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_89, *((Vec256 *)text_1 + 29)), (Vec256)vector_89);
    vector_96 = AT(Vec256, text_1, 31);
    vector_128 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_87, *((Vec256 *)text_1 + 28)), (Vec256)vector_87);
    vector_129 = vector_95;
    vector_130 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_91, vector_94), (Vec256)vector_91);
    vector_131 = v256_blendvps(vector_1, (Vec256)v256_pmaskmovd(vector_93, vector_96), (Vec256)vector_93);
    value_37 = pointer_1[1];
    if (value_19 >= value_37)
        goto LABEL_73;
    value_38 = 0;
    while (1) {
        value_40 = *pointer_1;
        value_41 = *(uint8 *)(*pointer_1 + value_19);
        if (!*(uint8 *)(*pointer_1 + value_19)) {
            value_39 = value_38;
            goto LABEL_74;
        }
        value_42 = value_19 + 1;
        value_43 = value_37 - value_42;
        if (value_43 >= value_41)
            value_43 = value_41;
        realloc_thunk_2 = (char *)pointer_1[137];
        value_44 = value_43 + value_38;
        value_108 = value_43 + value_38;
        if (value_43 + value_38 > pointer_1[138])
            break;
    LABEL_63:
        memcpy(&realloc_thunk_2[value_38], (void *)(value_42 + value_40), value_43);
        value_39 = value_43 + value_38;
        value_19 = value_43 + value_42;
        value_37 = pointer_1[1];
        value_10 = value_96;
        value_38 = value_108;
        if (value_19 >= value_37)
            goto LABEL_74;
    }
    value_45 = 2 * value_44;
    realloc_thunk_2 = (char *)realloc_thunk(realloc_thunk_2, 2 * value_44);
    if (realloc_thunk_2) {
        pointer_1[137] = (int64)realloc_thunk_2;
        pointer_1[138] = value_45;
        value_40 = *pointer_1;
        goto LABEL_63;
    }
    value_10 = value_96;
LABEL_73:
    value_39 = 0;
LABEL_74:
    value_46 = n;
    value_47 = pointer_1[137];
    value_48 = -1;
    value_49 = 0;
    value_50 = 0;
    value_51 = 0;
    value_115 = 0;
    value_109 = value_39;
    value_119 = value_47;
    value_52 = (1 << value_110) + 1;
    value_53 = (1 << value_110) + 2;
    value_103 = 1 << value_110;
    value_111 = value_110 + 1;
    value_54 = value_111;
    value_55 = 0;
    value_114 = value_52;
    value_113 = value_53;
    value_100 = value_53;
    value_56 = 0;
    value_117 = (uint32)value_10;
    value_107 = n * (uint64)value_104;
    value_57 = 0;
    while (2) {
        while (value_56 < value_54) {
            if (value_55 >= value_39)
                goto LABEL_128;
            value_58 = *(uint8 *)(value_47 + value_55++);
            value_59 = value_58 << value_56;
            value_56 += 8;
            value_51 |= value_59;
        }
        value_60 = _bzhi_u32(value_51, value_54);
        if (value_60 != value_114) {
            if (value_60 == value_103) {
                value_61 = value_115;
                value_62 = value_50;
                value_100 = value_113;
                value_97 = value_111;
                value_63 = -1;
                goto LABEL_127;
            }
            value_99 = value_60;
            if (value_48 < 0) {
                if (value_60 >= value_103)
                    break;
                *((uint8 *)pointer_1 + 13420) = value_60;
                value_95 = value_60;
                value_71 = 1;
            } else {
                value_64 = value_100;
                if (value_60 > (int)value_100 || value_100 >= 0x1000 && value_60 == value_100)
                    break;
                value_98 = value_48;
                value_65 = 0;
                value_66 = value_60;
                if (value_60 == value_100) {
                    value_66 = value_98;
                    value_65 = 1;
                    *((uint8 *)pointer_1 + 13420) = value_115;
                }
                value_95 = value_66;
                if (value_66 >= (int)value_103) {
                    value_67 = value_66;
                    value_68 = value_65;
                    do {
                        value_65 = value_68 + 1;
                        *((uint8 *)pointer_1 + value_68 + 13420) = *((uint8 *)pointer_1 + value_67 + 9324);
                        value_67 = *((uint16 *)pointer_1 + value_67 + 566);
                        if (value_103 > value_67)
                            break;
                        value_69 = value_68++ < 0xFFF;
                    } while (value_69);
                    if (value_103 <= value_67)
                        break;
                    value_95 = value_67;
                    value_64 = value_100;
                }
                value_70 = value_65;
                value_71 = value_65 + 1;
                *((uint8 *)pointer_1 + value_70 + 13420) = value_95;
                if (value_64 <= 0xFFF) {
                    value_100 = value_64 + 1;
                    *((uint16 *)pointer_1 + value_64 + 566) = value_98;
                    *((uint8 *)pointer_1 + value_64 + 9324) = value_95;
                    value_72 = value_54 + (value_64 + 1 == 1 << value_54 && value_54 < 12);
                    goto LABEL_98;
                }
            }
            value_72 = value_54;
        LABEL_98:
            value_116 = value_54;
            value_97 = value_72;
            while (1) {
                value_62 = value_50;
                if (!value_71)
                    break;
                value_74 = value_46 - value_49;
                if (value_46 - value_49 >= value_71)
                    value_74 = value_71;
                value_75 = value_107 - value_50;
                if (value_107 - value_50 >= value_74)
                    value_75 = value_74;
                if (value_75 > 0) {
                    value_76 = 0;
                    text_2 = (char *)pointer_1 + value_71 + 13419;
                    do {
                        value_77 = *text_2--;
                        *((uint8 *)pointer_1 + value_49 + value_76++ + 17520) = value_77;
                    } while ((value_75 & 0x7FFFFFFF) != value_76);
                    value_71 -= value_76;
                    value_46 = n;
                    value_54 = value_116;
                }
                value_49 += value_75;
                if (value_49 == value_46) {
                    value_78 = value_118 + (int)value_57;
                    if ((int)value_78 < *((uint32 *)pointer_1 + 9)) {
                        value_79 = *((uint32 *)pointer_1 + 8);
                        if ((int)value_79 > value_96) {
                            value_80 = value_79 * value_78;
                            value_81 = (uint32)(value_79 - value_96);
                            value_82 = pointer_1[135] + 4 * value_80;
                            if (value_46 < (int)value_81)
                                value_81 = (uint32)value_46;
                            value_83 = 0;
                            value_84 = value_82 + 4 * value_117;
                            do {
                                value_85 = *((uint8 *)pointer_1 + value_83 + 17520);
                                if (value_101 != (uint32)value_85)
                                    *(float *)(value_84 + 4 * value_83) = vector_100.m256_f32[value_85];
                                ++value_83;
                            } while (value_81 != value_83);
                        }
                    }
                    if ((value_120 & 0x40) != 0) {
                        value_54 = value_116;
                        value_86 = value_112;
                        value_57 += pictures_data_aee298[value_112];
                        value_49 = 0;
                        if ((int)value_57 >= (int)value_104 && value_112 <= 2) {
                            do {
                                value_57 = pictures_data_aedcb4[value_86 + 1];
                                value_87 = value_86++ <= 1;
                            } while (value_87 && value_104 <= value_57);
                            value_112 = value_86;
                        }
                    } else {
                        value_54 = value_116;
                        ++value_57;
                        value_49 = 0;
                    }
                }
                value_73 = value_75;
                value_10 = value_96;
                value_50 = value_62 + value_73;
                if (value_50 >= value_107) {
                    value_62 = value_50;
                    break;
                }
            }
            value_39 = value_109;
            value_63 = value_99;
            value_61 = value_95;
        LABEL_127:
            value_51 >>= value_54;
            value_56 -= value_54;
            value_115 = value_61;
            value_50 = value_62;
            value_48 = value_63;
            value_54 = value_97;
            value_69 = value_62 < value_107;
            value_47 = value_119;
            if (!value_69)
                break;
            continue;
        }
        break;
    }
LABEL_128:
    if (value_49) {
        value_88 = value_118 + (int)value_57;
        if ((int)value_88 < *((uint32 *)pointer_1 + 9)) {
            value_89 = *((uint32 *)pointer_1 + 8);
            if ((int)value_89 > value_10) {
                value_90 = value_89 - value_10;
                if (value_49 < (int)value_89 - value_10)
                    value_90 = value_49;
                if (value_90 > 0) {
                    value_91 = pointer_1[135] + 4 * value_88 * value_89 + 4 * value_117;
                    value_92 = (uint32)value_90;
                    for (j = 0; j != value_92; ++j) {
                        value_93 = *((uint8 *)pointer_1 + j + 17520);
                        if (value_101 != (uint32)value_93)
                            *(float *)(value_91 + 4 * j) = vector_100.m256_f32[value_93];
                    }
                }
            }
        }
    }
LABEL_138:
    *((uint32 *)pointer_1 + 278) = value_102;
    value_94 = 100;
    *(Vec128 *)((char *)pointer_1 + 1116) = vector_99;
    ++*((uint32 *)pointer_1 + 12);
    if (value_105 >= 0x14)
        value_94 = value_105;
    *pointer_2 = value_94;
    return 1;
}

// Resets one picture slot and writes its new state to the menu.
int64 publish_picture_slot_99f50(uint32 arg_1, int arg_2, int arg_3) {
    int64 value_1, value_2;

    value_1 = 224LL * arg_1;
    close_gif_animation_98100((int64)&data_44953c0 + value_1 + 8376);
    *(uint32 *)((char *)&data_44953c0 + value_1 + 8560) = 3;
    *(uint32 *)((char *)&data_44953c0 + value_1 + 8564) = arg_3;
    *(uint32 *)((char *)&data_44953c0 + value_1 + 8568) = arg_2;
    value_2 = 28 * arg_1;
    if (is_direct_memory_access_enabled_v1003)
        return copy_game_memory_direct_944a0((void *)(value_2 + header_video_address_v1003 + 4120),
                                             (uint32)value_1 + (uint32)&data_44953c0 + 8560, 28, 1);
    else
        return write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_2 + (int)header_video_address_v1003 + 4120,
                                       (int64)&data_44953c0 + value_1 + 8560, 28);
}

// Parses a GIF header and allocates the canvas for decoding.
int64 gif_open_9a010(int64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 result, value_10, value_16, value_21;
    int value_1, value_11, value_12, value_13, value_14;
    uint32 value_2, value_4, value_7;
    uint64 value_3, value_8, value_9, value_15, value_17, value_18, value_20, value_22;
    char value_5, value_19;
    uint8 value_6;
    Vec128 vector_1, vector_2;
    Vec256 vector_3;
    int128 wide_1, wide_2;
    uint16 *pointer_1;
    uint8 *pointer_2;
    void *pointer_3;

    memset((void *)(arg_1 + 16), 0, 0x14460u);
    *(uint64 *)arg_1 = arg_2;
    AT(uint64, arg_1, 8) = arg_3;
    AT(uint32, arg_1, 44) = 600;
    if (arg_3 < 0xD)
        return 0xFFFFFFFFLL;
    if (*(uint32 *)arg_2 != 944130375)
        return 0xFFFFFFFFLL;
    value_1 = AT(uint8, arg_2, 4);
    if (value_1 != 57 && value_1 != 55)
        return 0xFFFFFFFFLL;
    if (AT(uint8, arg_2, 5) != 97)
        return 0xFFFFFFFFLL;
    value_2 = AT(uint16, arg_2, 6);
    value_3 = 13;
    AT(uint32, arg_1, 32) = value_2;
    value_4 = AT(uint16, arg_2, 8);
    AT(uint32, arg_1, 36) = value_4;
    value_5 = AT(uint8, arg_2, 10);
    if (value_5 < 0) {
        value_6 = value_5 & 7;
        value_7 = 2 << value_6;
        AT(uint32, arg_1, 1076) = 2 << value_6;
        if (arg_3 < (6LL << value_6) + 13)
            return 0xFFFFFFFFLL;
        value_8 = arg_1 + 52;
        if (value_6 >= 3u && ((pointer_1 = (uint16 *)(arg_2 + 13), value_8 >= arg_2 + (3LL << (value_6 + 1)) + 13) ||
                              (uint64)pointer_1 >= arg_1 + 4 * (uint64)value_7 + 52)) {
            value_10 = 0;
            value_9 = value_7 + (value_7 | 0xFFFFFFFFFFFFFFF8LL);
            do {
                vector_1 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(AT(Vec128, pointer_1, 1), (Vec128)0x80800F0C09060300LL)) |
                                    *(uint128 *)&PUT_DOWN(v_pshufb((Vec128)AT(uint64, pointer_1, 9), (Vec128)0x502808080808080uLL)));
                vector_2 = v_pinsrw(
                    v_pinsrw(
                        v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)*pointer_1, (Vec128) * (uint16 *)((char *)pointer_1 + 3), 1),
                                                            (Vec128)pointer_1[3], 2),
                                                   (Vec128) * (uint16 *)((char *)pointer_1 + 9), 3),
                                          (Vec128)pointer_1[6], 4),
                                 (Vec128) * (uint16 *)((char *)pointer_1 + 15), 5),
                        (Vec128)pointer_1[9], 6),
                    (Vec128) * (uint16 *)((char *)pointer_1 + 21), 7);
                pointer_1 += 12;
                vector_3 = v256_pblendw(v256_pmovzxwd(vector_2), v256_pslld(v256_pmovzxbd(vector_1), 16), 170);
                *(uint64 *)&wide_1 = vector_3.m256i_i64[0] | 0xFF000000FF000000LL;
                *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] | 0xFF000000FF000000LL;
                *(uint64 *)&wide_2 = vector_3.m256i_i64[2] | 0xFF000000FF000000LL;
                *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] | 0xFF000000FF000000LL;
                *(uint128 *)(value_8 + 4 * value_10) = wide_1;
                *(uint128 *)(value_8 + 4 * value_10 + 16) = wide_2;
                value_10 += 8;
            } while (value_9 != value_10);
        } else {
            value_9 = 0;
        }
        pointer_2 = (uint8 *)(arg_2 + 3 * value_9 + 15);
        do {
            value_11 = *pointer_2;
            value_12 = *((uint16 *)pointer_2 - 1);
            pointer_2 += 3;
            *(uint32 *)(value_8 + 4 * value_9++) = value_12 | (value_11 << 16) | 0xFF000000;
        } while (value_7 != value_9);
        value_3 = (uint32)(3 * AT(uint32, arg_1, 1076)) + 13LL;
    }
    if (!value_2 || !(uint16)value_4)
        return 0xFFFFFFFFLL;
    result = 4294967293LL;
    if ((uint16)value_2 > 0x1000u || (uint16)value_4 > 0x1000u || value_2 * value_4 > 0x800000)
        return result;
    AT(uint64, arg_1, 24) = value_3;
    AT(uint64, arg_1, 16) = value_3;
    if (value_3 >= arg_3)
        return 0xFFFFFFFFLL;
    value_13 = 0;
LABEL_26:
    if (value_13 > 599)
        goto LABEL_42;
    value_14 = AT(uint8, arg_2, value_3);
    if (value_14 == 44) {
        value_18 = value_3 + 10;
        if (value_3 + 10 <= arg_3) {
            value_19 = *(uint8 *)(arg_2 + value_3 + 9);
            if (value_19 < 0)
                value_18 += 3LL << ((value_19 & 7u) + 1);
            value_20 = value_18 + 1;
            if (value_20 < arg_3) {
                while (value_20 < arg_3) {
                    value_21 = AT(uint8, arg_2, value_20);
                    value_22 = value_20;
                    value_20 += value_21 + 1;
                    if (!value_21) {
                        ++value_13;
                        value_3 = value_22 + 1;
                        AT(uint32, arg_1, 40) = value_13;
                    LABEL_40:
                        if (value_3 < arg_3)
                            goto LABEL_26;
                        break;
                    }
                }
            }
        }
    } else if (value_14 == 33) {
        value_15 = value_3 + 2;
        if (value_15 <= arg_3) {
            while (value_15 < arg_3) {
                value_16 = AT(uint8, arg_2, value_15);
                value_17 = value_15;
                value_15 += value_16 + 1;
                if (!value_16) {
                    value_3 = value_17 + 1;
                    goto LABEL_40;
                }
            }
        }
    }
    result = 0xFFFFFFFFLL;
    if (value_13) {
    LABEL_42:
        pointer_3 = calloc(value_2 * (uint64)value_4, 4u);
        AT(uint64, arg_1, 1080) = pointer_3;
        return 4 * (uint32)(pointer_3 != 0) - 4;
    }
    return result;
}

// Decodes a PNG, JPEG or other picture from memory into RGBA pixels.
uint8 *decode_picture_file_9a310(int64 download_url_body_2, uint64 arg_1, float *pointer_1, float *pointer_2, int *pointer_3) {
    int64 decode_jpeg_2, value_2, value_4, value_5, value_6, value_8, value_12, value_14;
    int value_1, value_3;
    int16 value_7, value_13;
    uint64 value_9, value_10, value_11;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_11;
    Vec256 vector_7, vector_8, vector_9, vector_10, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_20, vector_21, vector_22;
    int *pointer_4;
    char *decode_jpeg_3;
    uint8 *malloc_thunk_2;
    char *decode_jpeg_4;
    uint8 *malloc_thunk_3;
    uint8 *result;
    uint8 *malloc_thunk_4;
    uint8 *malloc_thunk_5;
    void *malloc_thunk_6;

    *pointer_3 = 2;
    if (arg_1 < 9) {
        if (arg_1 < 4)
            return 0;
    } else if (*(uint64 *)download_url_body_2 == 0xA1A0A0D474E5089LL) {
        value_14 = 0;
        memset(&vector_20, 0, sizeof(vector_20));
        memset(&vector_22, 0, sizeof(vector_22));
        memset(&vector_21, 0, sizeof(vector_21));
        LOW32(vector_20.m256_f32[2]) = 1;
        *pointer_3 = 4;
        if (!(uint32)png_image_begin_read_from_memory(&vector_20, download_url_body_2, arg_1))
            return 0;
        if ((uint32)(LOW32(vector_20.m256_f32[3]) - 4097) < 0xFFFFF000 || (uint32)(LOW32(vector_20.m256_f32[4]) - 4097) < 0xFFFFF000 ||
            (uint32)(LOW32(vector_20.m256_f32[3]) * LOW32(vector_20.m256_f32[4])) >= 0x800001) {
            png_image_free((int64 **)&vector_20);
            *pointer_3 = 3;
            return 0;
        }
        LOW32(vector_20.m256_f32[5]) = 3;
        malloc_thunk_4 = malloc_thunk((uint32)(4 * LOW32(vector_20.m256_f32[3]) * LOW32(vector_20.m256_f32[4])));
        if (!malloc_thunk_4) {
            png_image_free((int64 **)&vector_20);
            *pointer_3 = 6;
            return 0;
        }
        malloc_thunk_5 = malloc_thunk_4;
        if ((uint32)png_image_finish_read(&vector_20, 0, malloc_thunk_4, 0, 0)) {
            *pointer_1 = vector_20.m256_f32[3];
            value_8 = LOW_INT32(vector_20.m256_f32[4]);
            *pointer_2 = vector_20.m256_f32[4];
            value_9 = value_8 * *(int *)pointer_1;
            result = malloc_thunk_5;
            if (value_9) {
                if (value_9 < 8) {
                    value_10 = 0;
                    do {
                    LABEL_43:
                        value_13 = (uint8)malloc_thunk_5[4 * value_10 + 3];
                        malloc_thunk_5[4 * value_10] = (uint16)(value_13 * (uint8)malloc_thunk_5[4 * value_10] + 127) / 0xFFu;
                        malloc_thunk_5[4 * value_10 + 1] = (uint16)(value_13 * (uint8)malloc_thunk_5[4 * value_10 + 1] + 127) / 0xFFu;
                        malloc_thunk_5[4 * value_10 + 2] = (uint16)(value_13 * (uint8)malloc_thunk_5[4 * value_10 + 2] + 127) / 0xFFu;
                        ++value_10;
                    LABEL_44:;
                    } while (value_9 != value_10);
                    goto LABEL_45;
                }
                if (value_9 < 0x10) {
                    value_10 = 0;
                    goto LABEL_30;
                }
                *(uint128 *)vector_7.m256i_i8 = block_ab6580;
                vector_7.m256i_i64[2] = 0;
                vector_7.m256i_i64[3] = 0;
                value_12 = 0;
                value_10 = value_9 & 0xFFFFFFFFFFFFFFF0LL;
                do {
                    vector_8 = *(Vec256 *)&malloc_thunk_5[4 * value_12];
                    vector_9 = *(Vec256 *)&malloc_thunk_5[4 * value_12 + 32];
                    vector_10 = v256_pshufb(vector_8, (Vec256)pictures_block_ae9340);
                    vector_11 = v_pblendd(v_punpckldq(*(Vec128 *)vector_10.m256i_i8, *(Vec128 *)&vector_10.m256i_u64[2]),
                                          AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae9340))), 12);
                    vector_12 = v256_pshufb(vector_8, (Vec256)pictures_block_ae9fe0);
                    vector_13 = v256_pshufb(vector_8, (Vec256)pictures_block_ae8da0);
                    vector_14 = v256_pshufb(vector_8, (Vec256)pictures_block_ae7f00);
                    vector_15 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_12.m256i_i8, *(Vec128 *)&vector_12.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae9fe0))), 12));
                    vector_16 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_14.m256i_i8, *(Vec128 *)&vector_14.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae7f00))), 12));
                    *(Vec128 *)vector_13.m256i_i8 =
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_7, v256_pshufb(vector_9, (Vec256)pictures_block_ae8da0))), 12);
                    vector_17 =
                        v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(v256_pmovzxbw(vector_11), vector_16), (Vec256)pictures_block_aec820),
                                                (Vec256)pictures_block_aeb400),
                                   7);
                    wide_1 = *(uint128 *)vector_17.m256i_i8;
                    vector_18 = v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(vector_15, vector_16), (Vec256)pictures_block_aec820),
                                                        (Vec256)pictures_block_aeb400),
                                           7);
                    wide_2 = *(uint128 *)vector_18.m256i_i8;
                    wide_3 = *(uint128 *)&vector_17.m256i_u64[2];
                    wide_4 = *(uint128 *)&vector_17.m256i_u64[2];
                    malloc_thunk_5[4 * value_12] = wide_1;
                    malloc_thunk_5[4 * value_12 + 4] = BYTE2(wide_1);
                    malloc_thunk_5[4 * value_12 + 8] = BYTE4(wide_1);
                    malloc_thunk_5[4 * value_12 + 12] = BYTE6(wide_1);
                    malloc_thunk_5[4 * value_12 + 16] = BYTE8(wide_1);
                    malloc_thunk_5[4 * value_12 + 20] = BYTE10(wide_1);
                    malloc_thunk_5[4 * value_12 + 24] = BYTE12(wide_1);
                    malloc_thunk_5[4 * value_12 + 28] = BYTE14(wide_1);
                    wide_5 = *(uint128 *)&vector_18.m256i_u64[2];
                    *(uint128 *)vector_17.m256i_i8 = *(uint128 *)&vector_18.m256i_u64[2];
                    malloc_thunk_5[4 * value_12 + 32] = wide_4;
                    malloc_thunk_5[4 * value_12 + 36] = BYTE2(wide_3);
                    malloc_thunk_5[4 * value_12 + 40] = BYTE4(wide_3);
                    malloc_thunk_5[4 * value_12 + 44] = BYTE6(wide_3);
                    malloc_thunk_5[4 * value_12 + 48] = BYTE8(wide_3);
                    malloc_thunk_5[4 * value_12 + 52] = BYTE10(wide_3);
                    malloc_thunk_5[4 * value_12 + 56] = BYTE12(wide_3);
                    malloc_thunk_5[4 * value_12 + 60] = BYTE14(wide_3);
                    malloc_thunk_5[4 * value_12 + 1] = wide_2;
                    malloc_thunk_5[4 * value_12 + 5] = BYTE2(wide_2);
                    malloc_thunk_5[4 * value_12 + 9] = BYTE4(wide_2);
                    malloc_thunk_5[4 * value_12 + 13] = BYTE6(wide_2);
                    malloc_thunk_5[4 * value_12 + 17] = BYTE8(wide_2);
                    malloc_thunk_5[4 * value_12 + 21] = BYTE10(wide_2);
                    malloc_thunk_5[4 * value_12 + 25] = BYTE12(wide_2);
                    malloc_thunk_5[4 * value_12 + 29] = BYTE14(wide_2);
                    malloc_thunk_5[4 * value_12 + 33] = vector_17.m256i_i8[0];
                    malloc_thunk_5[4 * value_12 + 37] = BYTE2(wide_5);
                    malloc_thunk_5[4 * value_12 + 41] = BYTE4(wide_5);
                    malloc_thunk_5[4 * value_12 + 45] = BYTE6(wide_5);
                    malloc_thunk_5[4 * value_12 + 49] = BYTE8(wide_5);
                    malloc_thunk_5[4 * value_12 + 53] = BYTE10(wide_5);
                    malloc_thunk_5[4 * value_12 + 57] = BYTE12(wide_5);
                    malloc_thunk_5[4 * value_12 + 61] = BYTE14(wide_5);
                    vector_19 = v256_psrlw(v256_pmulhuw(v256_paddw(v256_pmullw(v256_pmovzxbw(*(Vec128 *)vector_13.m256i_i8), vector_16),
                                                                   (Vec256)pictures_block_aec820),
                                                        (Vec256)pictures_block_aeb400),
                                           7);
                    wide_6 = *(uint128 *)vector_19.m256i_i8;
                    wide_7 = *(uint128 *)&vector_19.m256i_u64[2];
                    *(uint128 *)vector_18.m256i_i8 = *(uint128 *)&vector_19.m256i_u64[2];
                    malloc_thunk_5[4 * value_12 + 2] = wide_6;
                    malloc_thunk_5[4 * value_12 + 6] = BYTE2(wide_6);
                    malloc_thunk_5[4 * value_12 + 10] = BYTE4(wide_6);
                    malloc_thunk_5[4 * value_12 + 14] = BYTE6(wide_6);
                    malloc_thunk_5[4 * value_12 + 18] = BYTE8(wide_6);
                    malloc_thunk_5[4 * value_12 + 22] = BYTE10(wide_6);
                    malloc_thunk_5[4 * value_12 + 26] = BYTE12(wide_6);
                    malloc_thunk_5[4 * value_12 + 30] = BYTE14(wide_6);
                    malloc_thunk_5[4 * value_12 + 34] = vector_18.m256i_i8[0];
                    malloc_thunk_5[4 * value_12 + 38] = BYTE2(wide_7);
                    malloc_thunk_5[4 * value_12 + 42] = BYTE4(wide_7);
                    malloc_thunk_5[4 * value_12 + 46] = BYTE6(wide_7);
                    malloc_thunk_5[4 * value_12 + 50] = BYTE8(wide_7);
                    malloc_thunk_5[4 * value_12 + 54] = BYTE10(wide_7);
                    malloc_thunk_5[4 * value_12 + 58] = BYTE12(wide_7);
                    malloc_thunk_5[4 * value_12 + 62] = BYTE14(wide_7);
                    value_12 += 16;
                } while (value_10 != value_12);
                if (value_9 != value_10) {
                    if ((value_9 & 8) == 0)
                        goto LABEL_43;
                LABEL_30:
                    value_11 = value_10;
                    value_10 = value_9 & 0xFFFFFFFFFFFFFFF8LL;
                    do {
                        vector_1 = *(Vec128 *)&malloc_thunk_5[4 * value_11];
                        vector_2 = *(Vec128 *)&malloc_thunk_5[4 * value_11 + 16];
                        vector_3 = v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xF0B0703u), v_pshufb(vector_2, (Vec128)0xF0B0703u)));
                        vector_4 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xC080400u),
                                                                                                v_pshufb(vector_2, (Vec128)0xC080400u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        vector_5 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xE0A0602u),
                                                                                                v_pshufb(vector_2, (Vec128)0xE0A0602u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        malloc_thunk_5[4 * value_11] = vector_4.m128i_i8[0];
                        malloc_thunk_5[4 * value_11 + 4] = vector_4.m128i_i8[2];
                        malloc_thunk_5[4 * value_11 + 8] = vector_4.m128i_i8[4];
                        malloc_thunk_5[4 * value_11 + 12] = vector_4.m128i_i8[6];
                        malloc_thunk_5[4 * value_11 + 16] = vector_4.m128i_i8[8];
                        malloc_thunk_5[4 * value_11 + 20] = vector_4.m128i_i8[10];
                        malloc_thunk_5[4 * value_11 + 24] = vector_4.m128i_i8[12];
                        malloc_thunk_5[4 * value_11 + 28] = vector_4.m128i_i8[14];
                        vector_6 =
                            v_psrlw(v_pmulhuw(v_paddw(v_pmullw(vector_3, v_pmovzxbw(v_punpckldq(v_pshufb(vector_1, (Vec128)0xD090501u),
                                                                                                v_pshufb(vector_2, (Vec128)0xD090501u)))),
                                                      (Vec128)pictures_block_ab8540),
                                              (Vec128)pictures_block_ab6590),
                                    7);
                        malloc_thunk_5[4 * value_11 + 1] = vector_6.m128i_i8[0];
                        malloc_thunk_5[4 * value_11 + 5] = vector_6.m128i_i8[2];
                        malloc_thunk_5[4 * value_11 + 9] = vector_6.m128i_i8[4];
                        malloc_thunk_5[4 * value_11 + 13] = vector_6.m128i_i8[6];
                        malloc_thunk_5[4 * value_11 + 17] = vector_6.m128i_i8[8];
                        malloc_thunk_5[4 * value_11 + 21] = vector_6.m128i_i8[10];
                        malloc_thunk_5[4 * value_11 + 25] = vector_6.m128i_i8[12];
                        malloc_thunk_5[4 * value_11 + 29] = vector_6.m128i_i8[14];
                        malloc_thunk_5[4 * value_11 + 2] = vector_5.m128i_i8[0];
                        malloc_thunk_5[4 * value_11 + 6] = vector_5.m128i_i8[2];
                        malloc_thunk_5[4 * value_11 + 10] = vector_5.m128i_i8[4];
                        malloc_thunk_5[4 * value_11 + 14] = vector_5.m128i_i8[6];
                        malloc_thunk_5[4 * value_11 + 18] = vector_5.m128i_i8[8];
                        malloc_thunk_5[4 * value_11 + 22] = vector_5.m128i_i8[10];
                        malloc_thunk_5[4 * value_11 + 26] = vector_5.m128i_i8[12];
                        malloc_thunk_5[4 * value_11 + 30] = vector_5.m128i_i8[14];
                        value_11 += 8LL;
                    } while (value_10 != value_11);
                    goto LABEL_44;
                }
            }
        LABEL_45:
            *pointer_3 = 0;
            return result;
        }
        malloc_thunk_6 = malloc_thunk_5;
    LABEL_40:
        free_thunk(malloc_thunk_6);
        return 0;
    }
    if (*(uint8 *)download_url_body_2 != 0xFF || AT(uint8, download_url_body_2, 1) != 0xD8)
        return 0;
    vector_20.m256_f32[0] = 0.0;
    if (arg_1 >= 0x7FFFFFFF) {
        *pointer_3 = 4;
        return 0;
    }
    decode_jpeg_2 = decode_jpeg(download_url_body_2, (uint32)arg_1, pointer_1, pointer_2, &vector_20);
    value_1 = 5;
    if (LOW32(vector_20.m256_f32[0]) != -2)
        value_1 = (LOW32(vector_20.m256_f32[0]) != -3) + 3;
    *pointer_3 = value_1;
    if (!decode_jpeg_2)
        return 0;
    value_2 = *(int *)pointer_1;
    pointer_4 = pointer_3;
    value_3 = 3;
    if (value_2 > 4096 || (value_4 = *(int *)pointer_2, value_4 > 4096)) {
    LABEL_39:
        malloc_thunk_6 = (void *)decode_jpeg_2;
        *pointer_4 = value_3;
        goto LABEL_40;
    }
    value_5 = value_2 * value_4;
    decode_jpeg_3 = (char *)decode_jpeg_2;
    malloc_thunk_2 = malloc_thunk(4 * value_5);
    if (!malloc_thunk_2) {
        value_3 = 6;
        pointer_4 = pointer_3;
        decode_jpeg_2 = (int64)decode_jpeg_3;
        goto LABEL_39;
    }
    if (value_5) {
        value_6 = 0;
        decode_jpeg_4 = decode_jpeg_3;
        do {
            malloc_thunk_2[4 * value_6 + 2] = decode_jpeg_4[2];
            value_7 = *(uint16 *)decode_jpeg_4;
            decode_jpeg_4 += 3;
            *(uint16 *)&malloc_thunk_2[4 * value_6] = value_7;
            malloc_thunk_2[4 * value_6++ + 3] = -1;
        } while (value_5 != value_6);
    }
    malloc_thunk_3 = malloc_thunk_2;
    free_thunk(decode_jpeg_3);
    result = malloc_thunk_3;
    *pointer_3 = 0;
    return result;
}

// Loads, decodes and resizes a header picture for a given size.
void *load_header_picture_9aa90(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    int value_1;
    int value_2, value_4;
    uint32 value_5, value_8, value_10;
    int64 download_url_body_2, value_6, value_7, malloc_thunk_2, value_9;
    int *pointer_1;
    void *value_3;
    uint64 *pointer_2;
    void *decode_picture_file_2;
    char *text;
    char *text_2;
    char buffer_1[4];
    void *ptr_;
    uint32 buffer_2[11];

    value_1 = arg_2;
    value_9 = arg_1;
    pointer_1 = &((int *)&header_picture_table_v1003)[26 * (uint32)arg_1];
    if (*(uint64 *)pointer_1 == JOIN64(arg_4, arg_3)) {
        value_2 = pointer_1[2];
    } else {
        free_thunk(*((uint64 *)pointer_1 + 2));
        free_thunk(*((uint64 *)pointer_1 + 3));
        free_thunk(*((uint64 *)pointer_1 + 4));
        free_thunk(*((uint64 *)pointer_1 + 5));
        free_thunk(*((uint64 *)pointer_1 + 6));
        free_thunk(*((uint64 *)pointer_1 + 7));
        free_thunk(*((uint64 *)pointer_1 + 8));
        free_thunk(*((uint64 *)pointer_1 + 9));
        free_thunk(*((uint64 *)pointer_1 + 10));
        free_thunk(*((uint64 *)pointer_1 + 11));
        free_thunk(*((uint64 *)pointer_1 + 12));
        value_1 = arg_2;
        value_2 = 0;
        AT(uint128, pointer_1, 18) = 0u;
        AT(uint128, pointer_1, 22) = 0u;
        AT(uint128, pointer_1, 10) = 0u;
        AT(uint128, pointer_1, 14) = 0u;
        AT(uint128, pointer_1, 2) = 0u;
        AT(uint128, pointer_1, 6) = 0u;
        *pointer_1 = arg_3;
        pointer_1[1] = arg_4;
    }
    value_10 = 0;
    buffer_2[0] = 0;
    if (_bittest(&value_2, value_1))
        return *(void **)&pointer_1[2 * value_1 + 4];
    pointer_1[2] = (1 << value_1) | value_2;
    if ((uint32)value_1 > 0xA) {
    LABEL_66:
        value_5 = 0;
        goto LABEL_67;
    }
    value_4 = pictures_data_b48720[(uint32)(value_9 + 2 * value_1)];
    value_5 = 0;
    if (value_4 > 380409812) {
        if (value_4 <= 1113963714) {
            if (value_4 <= 491988097) {
                if (value_4 == 380409813) {
                    pointer_2 = &pictures_data_a37a40;
                    goto LABEL_58;
                }
                if (value_4 == 418753338) {
                    pointer_2 = &pictures_data_a379a0;
                    goto LABEL_58;
                }
            } else {
                switch (value_4) {
                case 491988098:
                    pointer_2 = &pictures_data_a37bc0;
                    goto LABEL_58;
                case 532917008:
                    pointer_2 = &pictures_data_a37ae0;
                    goto LABEL_58;
                case 786029424:
                    pointer_2 = &pictures_data_a37c00;
                    goto LABEL_58;
                }
            }
        } else if (value_4 > 1845342795) {
            switch (value_4) {
            case 1845342796:
                pointer_2 = &pictures_data_a37b60;
                goto LABEL_58;
            case 1899520217:
                pointer_2 = &pictures_data_a37b00;
                goto LABEL_58;
            case 1990948456:
                pointer_2 = &pictures_data_a37980;
                goto LABEL_58;
            }
        } else {
            switch (value_4) {
            case 1113963715:
                pointer_2 = &pictures_data_a37a60;
                goto LABEL_58;
            case 1670632338:
                pointer_2 = &pictures_data_a37a80;
                goto LABEL_58;
            case 1765186826:
                pointer_2 = &pictures_data_a379c0;
                goto LABEL_58;
            }
        }
    } else if (value_4 <= -1528861735) {
        if (value_4 <= -1843430665) {
            if (value_4 == -2096656090) {
                pointer_2 = &pictures_data_a37b40;
                goto LABEL_58;
            }
            if (value_4 == -2042674638) {
                pointer_2 = &pictures_data_a37ba0;
                goto LABEL_58;
            }
        } else {
            switch (value_4) {
            case -1843430664:
                pointer_2 = &pictures_data_a37aa0;
                goto LABEL_58;
            case -1705841001:
                pointer_2 = &pictures_data_a37b20;
                goto LABEL_58;
            case -1699084982:
                pointer_2 = &pictures_data_a37a00;
                goto LABEL_58;
            }
        }
    } else if (value_4 > -942151073) {
        switch (value_4) {
        case -942151072:
            pointer_2 = &pictures_data_a379e0;
            goto LABEL_58;
        case -85058912:
            pointer_2 = &pictures_data_a37a20;
            goto LABEL_58;
        case -28419342:
            pointer_2 = &pictures_data_a37c20;
            goto LABEL_58;
        }
    } else {
        switch (value_4) {
        case -1528861734:
            pointer_2 = &pictures_data_a37ac0;
            goto LABEL_58;
        case -1235188816:
            pointer_2 = &pictures_data_a37b80;
            goto LABEL_58;
        case -1044163192:
            pointer_2 = &pictures_data_a37be0;
        LABEL_58:
            download_url_body_2 = pointer_2[2];
            value_6 = pointer_2[3] - download_url_body_2;
            if (value_6) {
                value_7 = pointer_2[1];
                if (value_7) {
                    value_9 = value_7;
                    decode_picture_file_2 = (void *)decode_picture_file_9a310(download_url_body_2, value_6, &value_10, buffer_2, buffer_1);
                    if (!decode_picture_file_2) {
                        value_3 = 0;
                        goto LABEL_73;
                    }
                    ptr_ = decode_picture_file_2;
                    malloc_thunk_2 = malloc_thunk(4 * arg_3 * (int64)arg_4);
                    if (malloc_thunk_2) {
                        value_3 = (void *)malloc_thunk_2;
                        if ((uint32)resize_picture_9aee0(ptr_, value_10, buffer_2[0], malloc_thunk_2, arg_3, arg_4)) {
                        LABEL_65:
                            decode_picture_file_2 = ptr_;
                        LABEL_73:
                            free_thunk(decode_picture_file_2);
                            value_8 = value_10;
                            value_5 = buffer_2[0];
                            text = (char *)value_9;
                            goto LABEL_68;
                        }
                        free_thunk(value_3);
                    }
                    value_3 = 0;
                    goto LABEL_65;
                }
            }
            goto LABEL_66;
        }
    }
LABEL_67:
    value_8 = 0;
    value_3 = 0;
    text = "?";
LABEL_68:
    text_2 = &byte_a816a4;
    if (!value_3)
        text_2 = ": refused";
    log_printf_7eef0("hdrpic: \"%s\": %dx%d -> %dx%d%s", text, value_8, value_5, arg_3, arg_4, text_2);
    *(uint64 *)&pointer_1[2 * value_1 + 4] = value_3;
    return value_3;
}

// Resamples an image to a new size with filter weights.
int64 resize_picture_9aee0(void *pointer_1, uint32 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5) {
    int64 value_1, value_3, malloc_thunk_2, value_6, value_9, value_10, value_11, value_13, i, value_15, value_17, value_18, value_19,
        value_20;
    int64 value_21, value_22, j, value_24, result, malloc_thunk_3, value_39, value_42, k, value_51, value_53, value_54, value_61, value_62;
    int64 value_65, value_66, value_71, value_82, value_87, value_91, value_96, value_97, value_99, value_100, value_101, value_103,
        value_110, value_113;
    int64 value_114, value_121, value_122, value_123, value_125, value_144, value_151, value_155, value_157, value_158, value_159,
        value_165, value_167, value_168;
    int64 value_170, value_171, value_173, value_175, value_176, value_177, value_178;
    int value_2, value_4, value_5, value_23, value_25, value_27, value_28, value_33, value_34, value_36, value_37, value_38, value_44,
        value_45;
    int value_47, value_49, value_50, value_72, value_73, value_74, value_75, value_76, value_77, value_78, value_79, value_80, value_81,
        value_83;
    int value_84, value_86, value_88, value_92, value_94, value_95, value_102, value_104, value_107, value_108, value_127, value_128,
        value_129, value_130;
    int value_131, value_132, value_133, value_134, value_135, value_136, value_137, value_138, value_139, value_143, value_145, value_146,
        value_148, value_162;
    int value_163, value_164, value_179, value_180, value_182, value_183, value_184;
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_122;
    Vec128 vector_3, vector_8, vector_11, vector_12, vector_13, vector_14, vector_22, vector_23, vector_25, vector_29, vector_30, vector_31,
        vector_32, vector_33;
    Vec128 vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43, vector_44,
        vector_45, vector_46, vector_47;
    Vec128 vector_48, vector_49, vector_51, vector_52, vector_54, vector_55, vector_56, vector_57, vector_58, vector_60, vector_64,
        vector_65, vector_66, vector_67;
    Vec128 vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78,
        vector_80, vector_81, vector_83;
    Vec128 vector_84, vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_101, vector_109, vector_110, vector_111,
        vector_112, vector_113, vector_114;
    Vec128 vector_115, vector_116, vector_117, vector_118, vector_120, vector_121;
    double amount_1, amount_2;
    bool value_7, value_89;
    uint32 value_8, value_31, value_35, value_41, value_46, value_52, value_63, value_68, value_85, value_93, value_105, value_112,
        value_126, value_142;
    uint32 value_147, value_161;
    uint64 value_12, value_14, value_16, value_30, value_32, value_40, value_43, value_90, value_98, value_140, value_141, value_149,
        value_150, value_152;
    uint64 value_156, value_160, value_166, value_169, n, value_172, value_174, value_181;
    Vec128 vector_15, vector_20, vector_21;
    Vec256 vector_16, vector_17, vector_18, vector_19, vector_119;
    float amount_3;
    char value_26, value_29;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22;
    int32 value_48, value_55, value_56, value_57, value_58, value_59, value_60, value_64, value_67, value_69, value_70, value_106,
        value_109, value_111;
    int32 value_115, value_116, value_117, value_118, value_119, value_120, value_124;
    Vec256 vector_24, vector_26, vector_27, vector_28, vector_50, vector_53, vector_59, vector_61, vector_62, vector_63, vector_79,
        vector_82, vector_91, vector_92;
    Vec256 vector_93, vector_94, vector_95, vector_96, vector_97, vector_98, vector_99, vector_100, vector_102, vector_103, vector_104,
        vector_105, vector_106, vector_107;
    Vec256 vector_108;
    int16 value_153, value_154;
    char *text_1;
    uint32 *pointer_2;
    char *text_2;
    uint32 *pointer_3;
    char *text_3;
    int *pointer_4;
    int *pointer_5;
    void *pointer_6;
    uint8 *malloc_thunk_4;
    uint32 *pointer_7;
    uint32 *pointer_8;
    char *text_4;
    char *text_5;
    int *pointer_9;
    uint8 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;
    void *ptr_[2];
    void *pointer_13;
    char *text_6;
    void *pointer_14;
    int *pointer_15;
    uint32 *pointer_16;
    char *text_7;
    uint32 *pointer_17;

    value_1 = arg_4;
    text_6 = (char *)pointer_1;
    value_2 = arg_2;
    value_3 = (uint32)arg_4;
    value_173 = *(uint64 *)&arg_5;
    pointer_17 = *(uint32 **)&arg_3;
    value_160 = arg_4 * (int64)arg_5;
    memset(*(void **)&arg_3, 0, 4 * value_160);
    vector_1 = (Vec128)arg_1;
    LOW32(wide_22) = value_2;
    value_171 = value_1;
    value_177 = value_3;
    HIGH32(vector_1.m128d_f64[0]) = value_2;
    vector_2 = v_cvtdq2pd(vector_1);
    vector_3 = (Vec128)(uint32)value_1;
    vector_3.m128i_i32[1] = arg_5;
    vector_4 = v_shufpd(vector_2, vector_2, 1);
    vector_5 = (Vec128)0LL;
    vector_6 = v_cvtdq2pd((Vec128)vector_3);
    vector_7 = v_divpd(vector_6, vector_2);
    *(uint64 *)&amount_1 = *(uint128 *)&PUT_DOWN(v_shufpd(vector_7, vector_7, 1));
    if (value_182) {
        vector_8 = AS(Vec128, 0u);
        value_4 = value_3;
        value_5 = value_173;
        if (value_182 == 2) {
            value_5 = value_173;
            vector_9.m128d_f64[0] = max_double(vector_7.m128d_f64[0], amount_1);
            vector_9.m128d_f64[1] = vector_9.m128d_f64[0];
            vector_10 = v_divpd(vector_6, vector_9);
            value_4 = value_177;
            vector_5 = v_mulpd(v_subpd(vector_2, vector_10), (Vec128)block_ab6740);
            vector_4 = v_shufpd(vector_10, vector_10, 1);
            vector_2 = vector_10;
        }
    } else {
        vector_11.m128i_i64[0] = min_double(vector_7.m128d_f64[0], amount_1);
        vector_11.m128i_i64[1] = vector_11.m128i_i64[0];
        vector_12 = (Vec128)v_cvttpd2dq((Vec128)v_fmadd213pd((Vec128)vector_11, vector_2, (Vec128)block_ab6740));
        vector_11.m128i_i32[0] = 1;
        vector_11.m128i_i32[1] = 1;
        vector_11.m128i_i32[2] = 1;
        vector_11.m128i_i32[3] = 1;
        vector_13 = (Vec128)v_blendvps((Vec128)v_pminsd(vector_3, vector_12), (Vec128)vector_11, (Vec128)v_pcmpgtd(vector_11, vector_12));
        vector_14 = v_psubd(vector_3, vector_13);
        value_4 = vector_13.m128i_i32[0];
        value_5 = vector_13.m128i_i32[1];
        vector_8 = v_psrad(v_paddd(vector_14, v_psrld(vector_14, 31)), 1);
    }
    vector_120 = (Vec128)vector_5;
    vector_122 = vector_4;
    vector_121 = vector_8;
    pointer_13 = 0;
    *(uint128 *)ptr_ = 0u;
    memset(&vector_119, 0, sizeof(vector_119));
    if (!(uint32)build_resize_filter_9cb00(&value_161, value_4, arg_1, vector_5.m128d_f64[0], vector_2.m128d_f64[0]) ||
        !(uint32)build_resize_filter_9cb00(&vector_119, value_5, wide_22, *(double *)v_permilpd(vector_120, 1).m128i_i64,
                                           vector_122.m128d_f64[0])) {
        value_174 = 0;
        value_6 = 0;
    LABEL_50:
        pointer_5 = (int *)ptr_[1];
        pointer_6 = pointer_13;
        pointer_14 = *(void **)&vector_119.m256_f32[6];
        value_30 = *(uint64 *)&vector_119.m256_f32[4];
        goto LABEL_51;
    }
    value_176 = (int)arg_1;
    malloc_thunk_2 = malloc_thunk(16LL * (int)arg_1);
    value_6 = malloc_thunk_2;
    value_7 = malloc_thunk_2 == 0;
    LOW8(malloc_thunk_2) = malloc_thunk_2 != 0;
    value_174 = malloc_thunk_2;
    if (value_7 || value_5 <= 0)
        goto LABEL_50;
    value_8 = value_4;
    value_9 = value_161;
    value_176 *= 4;
    value_181 = 0;
    LOW32(value_170) = value_8;
    value_10 = 4 * value_162;
    value_179 = 4 * value_162;
    *(uint64 *)&vector_122.m128d_f64[0] = 4LL * (int)value_161;
    text_1 = (char *)(value_6 + 4 * value_10);
    value_165 = value_10;
    value_180 = 4 * LOW32(ptr_[0]) + 4;
    n = 16LL * (LOW32(ptr_[0]) - value_162 + 1);
    value_166 = (uint32)value_5;
    *(uint64 *)&wide_21 = vector_121.m128i_i32[1];
    value_175 = value_180;
    value_11 = vector_121.m128i_i32[0];
    vector_121.m128i_i64[0] = value_180 - value_10;
    value_12 = vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL;
    value_167 = value_11;
    value_172 = vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL;
    vector_120.m128i_i64[0] = value_8;
    *(uint64 *)&wide_22 = LOW32(vector_119.m256_f32[0]);
    pointer_14 = *(void **)&vector_119.m256_f32[6];
    value_168 = LOW_INT32(vector_119.m256_f32[0]);
    text_7 = (char *)pointer_13;
    value_178 = (int64)&text_6[value_10 + 24];
    value_169 = *(uint64 *)&vector_119.m256_f32[4];
    *(uint64 *)&wide_20 = (vector_121.m128i_i64[0] & 0xFFFFFFFFFFFFFFE0LL) + value_10;
    pointer_15 = (int *)ptr_[1];
    do {
        memset(text_1, 0, n);
        pointer_2 = pointer_14;
        value_13 = value_175;
        if ((int)wide_22 > 0) {
            value_14 = value_168 * value_181;
            for (i = 0; i != (uint64)wide_22; ++i) {
                vector_15.m128_i32[0] = pointer_2[value_14 + i];
                if (vector_15.m128_f32[0] <= 0.0 || value_179 >= value_180)
                    continue;
                value_15 = value_176 * *(int *)(value_169 + 4 * (value_14 + i));
                text_2 = &text_6[value_15];
                if (vector_121.m128i_i64[0] >= 0x20uLL) {
                    value_17 = value_178 + value_15;
                    LOW32(vector_16.m256_f32[0]) = pointer_2[value_14 + i];
                    vector_16.m256_f32[1] = vector_16.m256_f32[0];
                    vector_16.m256_f32[2] = vector_16.m256_f32[0];
                    vector_16.m256_f32[3] = vector_16.m256_f32[0];
                    vector_16.m256_f32[4] = vector_16.m256_f32[0];
                    vector_16.m256_f32[5] = vector_16.m256_f32[0];
                    vector_16.m256_f32[6] = vector_16.m256_f32[0];
                    vector_16.m256_f32[7] = vector_16.m256_f32[0];
                    value_18 = 0;
                    do {
                        vector_17 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 16))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 32]);
                        vector_18 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 8))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 64]);
                        vector_19 = v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(AT(Vec128, value_17, value_18))), vector_16,
                                                    *(Vec256 *)&text_1[4 * value_18 + 96]);
                        *(Vec256 *)&text_1[4 * value_18] =
                            v256_fmadd213ps(v256_cvtdq2ps(v256_pmovzxbd(*(Vec128 *)(value_17 + value_18 - 24))), vector_16,
                                            *(Vec256 *)&text_1[4 * value_18]);
                        *(Vec256 *)&text_1[4 * value_18 + 32] = vector_17;
                        *(Vec256 *)&text_1[4 * value_18 + 64] = vector_18;
                        *(Vec256 *)&text_1[4 * value_18 + 96] = vector_19;
                        value_18 += 32;
                    } while (value_12 != value_18);
                    if (vector_121.m128i_i64[0] == value_12)
                        continue;
                    value_19 = wide_20;
                    value_16 = value_12;
                    if ((vector_121.m128i_i8[0] & 0x1C) == 0) {
                        do {
                            *(float *)(value_6 + 4 * value_19) =
                                (float)(vector_15.m128_f32[0] * (float)(uint8)text_2[value_19]) + *(float *)(value_6 + 4 * value_19);
                            ++value_19;
                        } while (value_13 != value_19);
                        continue;
                    }
                } else {
                    value_16 = 0;
                }
                value_20 = value_165 + value_16;
                vector_15.m128_i32[1] = vector_15.m128_i32[0];
                vector_15.m128_i32[2] = vector_15.m128_i32[0];
                vector_15.m128_i32[3] = vector_15.m128_i32[0];
                do {
                    *(Vec128 *)(value_6 + 4 * value_20) =
                        v_fmadd213ps(v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint32 *)&text_2[value_20])), vector_15,
                                     *(Vec128 *)(value_6 + 4 * value_20));
                    value_20 += 4;
                } while (value_13 != value_20);
            }
        }
        if ((int)value_170 > 0) {
            pointer_3 = &pointer_17[value_167 + value_171 * (value_181 + wide_21)];
            text_3 = text_7;
            pointer_4 = pointer_15;
            value_21 = 0;
            do {
                if ((int)value_9 <= 0) {
                    HIGH8(pointer_3[value_21]) = 0;
                    value_22 = (uint32)(4 * value_21);
                    LOW8(value_23) = 0;
                    *(uint16 *)((char *)pointer_3 + value_22) = 0;
                } else {
                    vector_20 = AS(Vec128, 0u);
                    for (j = 0; j != value_9; ++j) {
                        value_24 = pointer_4[j];
                        vector_21.m128_i32[0] = *(uint32 *)&text_3[4 * j];
                        vector_21.m128_i32[1] = vector_21.m128_i32[0];
                        vector_21.m128_i32[2] = vector_21.m128_i32[0];
                        vector_21.m128_i32[3] = vector_21.m128_i32[0];
                        vector_20 = v_fmadd231ps(vector_20, vector_21, *(Vec128 *)(value_6 + 16 * value_24));
                    }
                    value_25 = (int)(float)(v_shufps(vector_20, vector_20, 255).m128_f32[0] + 0.5);
                    amount_3 = vector_20.m128_f32[0] + 0.5;
                    value_23 = value_25 & ~(value_25 >> 31);
                    value_22 = (uint32)(4 * value_21);
                    if (value_23 >= 255)
                        value_23 = 255;
                    vector_20.m128_f32[0] = *(float *)v_shufpd((Vec128)vector_20, (Vec128)vector_20, 1).m128d_f64 + 0.5;
                    HIGH8(pointer_3[value_21]) = value_23;
                    value_26 = (int)amount_3;
                    value_27 = (int)(float)(vector_20.m128_f32[1] + 0.5);
                    if (value_23 < (int)amount_3)
                        value_26 = value_23;
                    value_28 = (int)vector_20.m128_f32[0];
                    if ((int)amount_3 < 0)
                        value_26 = 0;
                    *((uint8 *)pointer_3 + value_22) = value_26;
                    value_29 = (int)(float)(vector_20.m128_f32[1] + 0.5);
                    if (value_23 < value_27)
                        value_29 = value_23;
                    if (value_27 < 0)
                        value_29 = 0;
                    if (value_23 >= value_28)
                        LOW8(value_23) = (int)vector_20.m128_f32[0];
                    *((uint8 *)pointer_3 + value_22 + 1) = value_29;
                    if (value_28 < 0)
                        LOW8(value_23) = 0;
                    value_12 = value_172;
                }
                amount_2 = vector_122.m128d_f64[0];
                ++value_21;
                *((uint8 *)pointer_3 + value_22 + 2) = value_23;
                pointer_4 = (int *)((char *)pointer_4 + *(uint64 *)&amount_2);
                text_3 += *(uint64 *)&amount_2;
            } while (value_21 != vector_120.m128i_i64[0]);
        }
        ++value_181;
    } while (value_181 < value_166);
    value_30 = value_169;
    pointer_6 = text_7;
    pointer_5 = pointer_15;
LABEL_51:
    free_thunk(value_6);
    free_thunk(pointer_5);
    free_thunk(pointer_6);
    free_thunk(value_30);
    free_thunk(pointer_14);
    result = 0;
    if ((uint8)value_174) {
        if (!value_183)
            return 1;
        value_31 = value_173;
        value_32 = 1;
        if ((int)value_173 >= 80)
            value_32 = (uint32)value_173 / 0x28uLL;
        value_33 = value_177;
        value_175 = (uint32)value_173;
        value_34 = value_173;
        value_181 = value_32;
        if ((int)value_177 > (int)value_173)
            value_34 = value_177;
        malloc_thunk_3 = malloc_thunk(4LL * value_34);
        if (malloc_thunk_3) {
            malloc_thunk_4 = (uint8 *)malloc_thunk_3;
            value_35 = value_31;
            value_36 = value_33 - 1;
            wide_1 = pictures_block_ab9340;
            wide_2 = pictures_block_ab8550;
            wide_3 = pictures_block_ab65a0;
            wide_4 = pictures_block_ab9150;
            wide_5 = pictures_block_ab58f0;
            value_37 = value_31 - 1;
            value_171 *= 4;
            value_170 = (uint32)value_33;
            LOW32(wide_22) = value_33 - 1;
            LOW32(value_176) = value_37;
            value_157 = value_175 & 0x7FFFFFF8;
            n = 4 * value_33;
            vector_22.m128i_i32[0] = value_33 - 1;
            vector_22.m128i_i32[1] = value_33 - 1;
            vector_22.m128i_i32[2] = value_33 - 1;
            vector_22.m128i_i32[3] = value_33 - 1;
            value_38 = value_181 + 1;
            LOW32(value_178) = value_181 + 1;
            vector_117 = vector_22;
            pointer_14 = (void *)(uint32) - (int)value_181;
            text_6 = (char *)(value_181 & 0x3FFFFF8);
            value_169 = value_181 & 0x3FFFFE0;
            value_165 = (uint32)value_181 & 0xFFFFFFE0;
            pointer_15 = (int *)((uint32)value_181 & 0xFFFFFFF8);
            vector_23.m128i_i32[0] = value_37;
            vector_23.m128i_i32[1] = value_37;
            vector_23.m128i_i32[2] = value_37;
            vector_23.m128i_i32[3] = value_37;
            value_166 = (uint32)value_181 + 1LL;
            vector_118 = vector_23;
            value_39 = (value_35 >> 3) & 0xFFFFFFF;
            value_40 = value_181;
            value_41 = 2 * value_181 + 1;
            LOW32(text_7) = value_41;
            value_158 = 32 * value_39;
            value_156 = 4LL * (uint32)value_33;
            value_163 = value_169 + 1;
            LOW32(value_167) = (uint32)text_6 + 1;
            value_164 = value_165 + 1;
            LOW32(value_168) = (uint32)pointer_15 + 1;
            value_174 = 8 * n;
            value_42 = 0;
            while (1) {
                value_159 = value_42;
                if ((int)value_173 > 0) {
                    pointer_7 = pointer_17;
                    *(uint64 *)&wide_21 = 0;
                    do {
                        if (value_33 > 0) {
                            memcpy(malloc_thunk_4, (char *)pointer_17 + wide_21 * value_171, value_156);
                            wide_5 = pictures_block_ab58f0;
                            wide_4 = pictures_block_ab9150;
                            wide_3 = pictures_block_ab65a0;
                            wide_2 = pictures_block_ab8550;
                            wide_1 = pictures_block_ab9340;
                            vector_23 = vector_118;
                            vector_22 = vector_117;
                            value_36 = wide_22;
                            value_38 = value_178;
                            LOW32(value_40) = value_181;
                        }
                        pointer_16 = pointer_7;
                        value_43 = (uint64)pointer_7;
                        for (k = 0; k != 4; ++k) {
                            value_44 = malloc_thunk_4[k];
                            value_45 = 1;
                            value_172 = value_43;
                            value_46 = value_38 * value_44;
                            if ((uint32)value_40 < 8) {
                                value_47 = value_177;
                                do {
                                LABEL_94:
                                    value_84 = value_36;
                                    if (value_45 < value_36)
                                        value_84 = value_45;
                                    ++value_45;
                                    value_46 += malloc_thunk_4[4 * value_84 + (int)k];
                                } while (value_38 != value_45);
                                goto LABEL_97;
                            }
                            value_47 = value_177;
                            value_48 = k;
                            value_49 = 0;
                            if ((uint32)value_40 >= 0x20) {
                                *(uint128 *)vector_24.m256i_i8 = value_46;
                                vector_24.m256i_i64[2] = 0;
                                vector_24.m256i_i64[3] = 0;
                                wide_6 = wide_4;
                                wide_20 = (uint32)k;
                                vector_25.m128i_i32[0] = k;
                                vector_25.m128i_i32[1] = k;
                                vector_25.m128i_i32[2] = k;
                                vector_25.m128i_i32[3] = k;
                                *(uint128 *)vector_26.m256i_i8 = 0u;
                                vector_26.m256i_i64[2] = 0;
                                vector_26.m256i_i64[3] = 0;
                                value_50 = 0;
                                *(uint128 *)vector_27.m256i_i8 = 0u;
                                vector_27.m256i_i64[2] = 0;
                                vector_27.m256i_i64[3] = 0;
                                *(uint128 *)vector_28.m256i_i8 = 0u;
                                vector_28.m256i_i64[2] = 0;
                                vector_28.m256i_i64[3] = 0;
                                do {
                                    LOW32(wide_7) = value_50;
                                    DWORD1(wide_7) = value_50;
                                    DWORD2(wide_7) = value_50;
                                    HIGH32(wide_7) = value_50;
                                    vector_29 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_1 | wide_7), vector_22), 2), vector_25);
                                    LOW32(vector_122.m128d_f64[0]) = vector_29.m128i_i32[3];
                                    vector_30 = (Vec128)(wide_3 | wide_7);
                                    vector_31 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_2 | wide_7), vector_22), 2), vector_25);
                                    vector_120.m128i_i32[0] = vector_31.m128i_i32[3];
                                    value_51 = vector_29.m128i_i32[2];
                                    value_52 = malloc_thunk_4[vector_29.m128i_i32[0]];
                                    vector_32 = v_paddd(v_pslld(v_pminsd(vector_30, vector_22), 2), vector_25);
                                    value_53 = vector_31.m128i_i32[0];
                                    value_54 = vector_31.m128i_i32[1];
                                    vector_121.m128i_i32[0] = vector_32.m128i_i32[0];
                                    value_55 = vector_32.m128i_i32[1];
                                    value_179 = vector_32.m128i_i32[3];
                                    vector_33 =
                                        v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | pictures_block_ab8010), vector_22), 2), vector_25);
                                    value_56 = vector_33.m128i_i32[0];
                                    value_57 = vector_33.m128i_i32[1];
                                    value_58 = vector_33.m128i_i32[2];
                                    value_59 = vector_33.m128i_i32[3];
                                    vector_34 = v_pinsrb((Vec128)value_52, (Vec128)malloc_thunk_4[vector_29.m128i_i32[1]], 1);
                                    value_60 = vector_32.m128i_i32[2];
                                    value_61 = vector_31.m128i_i32[2];
                                    vector_35 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | wide_6), vector_22), 2), vector_25);
                                    vector_36 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_5 | wide_7), vector_22), 2), vector_25);
                                    value_180 = vector_35.m128i_i32[2];
                                    vector_37 = v_pinsrb(vector_34, (Vec128)malloc_thunk_4[value_51], 2);
                                    value_62 = LOW_INT32(vector_122.m128d_f64[0]);
                                    LOW32(vector_122.m128d_f64[0]) = vector_35.m128i_i32[1];
                                    value_63 = malloc_thunk_4[vector_35.m128i_i32[0]];
                                    vector_38 =
                                        v_paddd(v_pslld(v_pminsd((Vec128)(wide_7 | pictures_block_ab60f0), vector_22), 2), vector_25);
                                    vector_39 = v_pinsrb(v_pinsrb(vector_37, (Vec128)malloc_thunk_4[value_62], 3),
                                                         (Vec128)malloc_thunk_4[value_56], 4);
                                    value_64 = vector_35.m128i_i32[3];
                                    vector_40 = v_pinsrb((Vec128)malloc_thunk_4[value_53], (Vec128)malloc_thunk_4[value_54], 1);
                                    LOW32(value_54) = vector_36.m128i_i32[2];
                                    vector_41 = v_pinsrb(vector_39, (Vec128)malloc_thunk_4[value_57], 5);
                                    vector_42 = v_pinsrb(vector_40, (Vec128)malloc_thunk_4[value_61], 2);
                                    value_65 = value_55;
                                    value_66 = value_60;
                                    value_67 = vector_36.m128i_i32[0];
                                    value_68 = malloc_thunk_4[vector_38.m128i_i32[0]];
                                    vector_43 = v_pinsrb(vector_41, (Vec128)malloc_thunk_4[value_58], 6);
                                    LOW32(value_62) = vector_38.m128i_i32[1];
                                    value_69 = vector_36.m128i_i32[1];
                                    vector_44 = v_pinsrb(vector_43, (Vec128)malloc_thunk_4[value_59], 7);
                                    LOW32(value_53) = vector_38.m128i_i32[3];
                                    value_70 = vector_36.m128i_i32[3];
                                    wide_3 = pictures_block_ab65a0;
                                    vector_45 = v_pinsrb(v_pinsrb(v_pinsrb(vector_42, (Vec128)malloc_thunk_4[vector_120.m128i_i32[0]], 3),
                                                                  (Vec128)malloc_thunk_4[vector_121.m128i_i32[0]], 4),
                                                         (Vec128)malloc_thunk_4[value_65], 5);
                                    LOW32(value_65) = vector_38.m128i_i32[2];
                                    vector_24 = v256_paddd(vector_24, v256_pmovzxbd(vector_44));
                                    vector_26 = v256_paddd(vector_26,
                                                           v256_pmovzxbd(v_pinsrb(v_pinsrb(vector_45, (Vec128)malloc_thunk_4[value_66], 6),
                                                                                  (Vec128)malloc_thunk_4[value_179], 7)));
                                    vector_46 =
                                        v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)value_63,
                                                                            (Vec128)malloc_thunk_4[LOW_INT32(vector_122.m128d_f64[0])], 1),
                                                                   (Vec128)malloc_thunk_4[value_180], 2),
                                                          (Vec128)malloc_thunk_4[value_64], 3),
                                                 (Vec128)malloc_thunk_4[value_67], 4);
                                    value_71 = value_69;
                                    value_36 = wide_22;
                                    vector_27 = v256_paddd(
                                        vector_27, v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(vector_46, (Vec128)malloc_thunk_4[value_71], 5),
                                                                                   (Vec128)malloc_thunk_4[(int)value_54], 6),
                                                                          (Vec128)malloc_thunk_4[value_70], 7)));
                                    vector_47 = v_pinsrb((Vec128)value_68, (Vec128)malloc_thunk_4[(int)value_62], 1);
                                    value_72 = value_50 + 29;
                                    value_73 = value_50 + 30;
                                    vector_48 = v_pinsrb(v_pinsrb(vector_47, (Vec128)malloc_thunk_4[(int)value_65], 2),
                                                         (Vec128)malloc_thunk_4[(int)value_53], 3);
                                    value_74 = value_50 + 31;
                                    value_50 += 32;
                                    if (value_72 >= (int)wide_22)
                                        value_72 = wide_22;
                                    value_75 = k + 4 * value_72;
                                    if (value_73 >= (int)wide_22)
                                        value_73 = wide_22;
                                    if (value_74 >= (int)wide_22)
                                        value_74 = wide_22;
                                    vector_49 = v_pinsrb(v_pinsrb(v_pinsrb(vector_48, (Vec128)malloc_thunk_4[value_75], 4),
                                                                  (Vec128)malloc_thunk_4[4 * value_73 + (int)k], 5),
                                                         (Vec128)malloc_thunk_4[4 * value_74 + (int)k], 6);
                                    value_76 = wide_22;
                                    if (value_50 < (int)wide_22)
                                        value_76 = value_50;
                                    vector_28 = v256_paddd(
                                        vector_28, v256_pmovzxbd(v_pinsrb(vector_49, (Vec128)malloc_thunk_4[4 * value_76 + (int)k], 7)));
                                } while ((uint32)value_169 != value_50);
                                vector_50 = v256_paddd(vector_28, v256_paddd(vector_27, v256_paddd(vector_26, vector_24)));
                                vector_51 = v_paddd(*(Vec128 *)vector_50.m256i_i8, *(Vec128 *)&vector_50.m256i_u64[2]);
                                vector_52 = v_paddd(vector_51, v_pshufd(vector_51, 238));
                                value_46 = v_paddd(vector_52, v_pshufd(vector_52, 85)).m128i_u32[0];
                                if ((uint32)value_181 == (uint32)value_169) {
                                    wide_4 = pictures_block_ab9150;
                                    wide_5 = pictures_block_ab58f0;
                                    value_47 = value_177;
                                    value_37 = value_176;
                                    value_41 = (uint32)text_7;
                                    goto LABEL_97;
                                }
                                wide_4 = pictures_block_ab9150;
                                wide_5 = pictures_block_ab58f0;
                                value_48 = wide_20;
                                value_49 = value_169;
                                value_45 = value_163;
                                value_47 = value_177;
                                value_38 = value_178;
                                value_37 = value_176;
                                value_41 = (uint32)text_7;
                                if ((value_181 & 0x18) == 0)
                                    goto LABEL_94;
                            }
                            *(uint128 *)vector_53.m256i_i8 = value_46;
                            vector_53.m256i_i64[2] = 0;
                            vector_53.m256i_i64[3] = 0;
                            vector_54.m128i_i32[0] = value_48;
                            vector_54.m128i_i32[1] = value_48;
                            vector_54.m128i_i32[2] = value_48;
                            vector_54.m128i_i32[3] = value_48;
                            do {
                                LOW32(wide_8) = value_49;
                                value_77 = value_49 + 5;
                                value_78 = value_49 + 6;
                                value_79 = value_49 + 7;
                                value_49 += 8;
                                value_80 = value_36;
                                if (value_77 >= value_36)
                                    value_77 = value_36;
                                DWORD1(wide_8) = wide_8;
                                DWORD2(wide_8) = wide_8;
                                HIGH32(wide_8) = wide_8;
                                if (value_78 >= value_36)
                                    value_78 = value_36;
                                value_81 = k + 4 * value_77;
                                if (value_79 >= value_36)
                                    value_79 = value_36;
                                vector_55 = v_pminsd((Vec128)(wide_1 | wide_8), vector_22);
                                value_82 = (int)k + 4 * value_78;
                                value_83 = k + 4 * value_79;
                                if (value_49 < value_36)
                                    value_80 = value_49;
                                vector_56 = v_paddd(v_pslld(vector_55, 2), vector_54);
                                value_36 = wide_22;
                                vector_53 = v256_paddd(
                                    vector_53,
                                    v256_pmovzxbd(v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_56.m128i_i32[0]],
                                                                                         (Vec128)malloc_thunk_4[vector_56.m128i_i32[1]], 1),
                                                                                (Vec128)malloc_thunk_4[vector_56.m128i_i32[2]], 2),
                                                                       (Vec128)malloc_thunk_4[vector_56.m128i_i32[3]], 3),
                                                              (Vec128)malloc_thunk_4[value_81], 4),
                                                     (Vec128)malloc_thunk_4[value_82], 5),
                                            (Vec128)malloc_thunk_4[value_83], 6),
                                        (Vec128)malloc_thunk_4[4 * value_80 + (int)k], 7)));
                            } while ((uint32)text_6 != value_49);
                            value_45 = value_167;
                            value_38 = value_178;
                            vector_57 = v_paddd(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2]);
                            vector_58 = v_paddd(vector_57, v_pshufd(vector_57, 238));
                            value_46 = v_paddd(vector_58, v_pshufd(vector_58, 85)).m128i_u32[0];
                            if ((uint32)value_181 != (uint32)text_6)
                                goto LABEL_94;
                        LABEL_97:
                            value_85 = value_41;
                            value_86 = value_166;
                            value_87 = value_170;
                            value_88 = (int)pointer_14;
                            value_89 = value_47 <= 0;
                            value_90 = value_172;
                            if (!value_89) {
                                value_91 = 0;
                                do {
                                    *(uint8 *)(value_90 + 4 * value_91) = value_46 / value_85;
                                    value_92 = value_86 + value_91;
                                    if (value_86 + (int)value_91 >= value_36)
                                        value_92 = value_36;
                                    value_93 = value_46 + malloc_thunk_4[4 * value_92 + (int)k];
                                    value_94 = value_88 + value_91++;
                                    value_46 = value_93 - malloc_thunk_4[4 * (value_94 & (uint32) ~(value_94 >> 31)) + k];
                                } while (value_87 != value_91);
                            }
                            value_41 = value_85;
                            value_40 = value_181;
                            value_38 = value_178;
                            value_43 = value_90 + 1;
                        }
                        pointer_7 = (uint32 *)((char *)pointer_16 + value_171);
                        value_33 = value_177;
                        *(uint64 *)&wide_21 = wide_21 + 1;
                    } while ((uint64)wide_21 != value_175);
                }
                value_95 = (int)pointer_15;
                if (value_33 > 0)
                    break;
            LABEL_59:
                value_41 = (uint32)text_7;
                value_42 = (uint32)(value_159 + 1);
                if ((uint32)value_159 == 2) {
                    free_thunk(malloc_thunk_4);
                    goto LABEL_152;
                }
            }
            pointer_16 = pointer_17;
            value_96 = 0;
        LABEL_106:
            value_155 = value_96;
            value_97 = value_175;
            value_98 = n;
            if ((int)value_173 <= 0)
                goto LABEL_114;
            if ((uint32)value_173 >= 8) {
                pointer_8 = pointer_16;
                value_100 = value_158;
                value_101 = 0;
                do {
                    text_4 = (char *)pointer_8 + value_98;
                    LOW32(wide_9) = *pointer_8;
                    LOW32(wide_10) = *(uint32 *)((char *)pointer_8 + value_98 + value_98 + value_98 + value_98);
                    text_5 = (char *)pointer_8 + value_98 + value_98 + value_98 + value_98;
                    DWORD1(wide_9) = *(uint32 *)((char *)pointer_8 + value_98);
                    pointer_8 = (uint32 *)((char *)pointer_8 + value_174);
                    DWORD1(wide_10) = *(uint32 *)&text_5[value_98];
                    DWORD2(wide_9) = *(uint32 *)&text_4[value_98];
                    DWORD2(wide_10) = *(uint32 *)&text_5[value_98 + value_98];
                    HIGH32(wide_9) = *(uint32 *)&text_4[value_98 + value_98];
                    HIGH32(wide_10) = *(uint32 *)&text_5[value_98 + value_98 + value_98];
                    *(uint128 *)&malloc_thunk_4[value_101] = wide_9;
                    *(uint128 *)&malloc_thunk_4[value_101 + 16] = wide_10;
                    value_101 += 32;
                } while (value_100 != value_101);
                value_40 = value_181;
                value_99 = value_157;
                if ((uint32)value_157 == (uint32)value_97)
                    goto LABEL_114;
            } else {
                value_99 = 0;
            }
            pointer_9 = (uint32 *)((char *)pointer_16 + value_99 * value_98);
            do {
                value_102 = *pointer_9;
                pointer_9 = (int *)((char *)pointer_9 + value_98);
                *(uint32 *)&malloc_thunk_4[4 * value_99++] = value_102;
            } while (value_97 != value_99);
        LABEL_114:
            value_103 = 0;
            *(uint64 *)&wide_20 = pointer_16;
            while (1) {
                value_104 = 1;
                value_105 = value_38 * malloc_thunk_4[value_103];
                if ((uint32)value_40 < 8)
                    goto LABEL_142;
                value_106 = value_103;
                value_107 = 0;
                if ((uint32)value_40 < 0x20)
                    goto LABEL_131;
                *(uint128 *)vector_59.m256i_i8 = value_105;
                vector_59.m256i_i64[2] = 0;
                vector_59.m256i_i64[3] = 0;
                wide_11 = wide_4;
                wide_21 = (uint32)value_103;
                vector_60.m128i_i32[0] = value_103;
                vector_60.m128i_i32[1] = value_103;
                vector_60.m128i_i32[2] = value_103;
                vector_60.m128i_i32[3] = value_103;
                *(uint128 *)vector_61.m256i_i8 = 0u;
                vector_61.m256i_i64[2] = 0;
                vector_61.m256i_i64[3] = 0;
                value_108 = 0;
                *(uint128 *)vector_62.m256i_i8 = 0u;
                vector_62.m256i_i64[2] = 0;
                vector_62.m256i_i64[3] = 0;
                *(uint128 *)vector_63.m256i_i8 = 0u;
                vector_63.m256i_i64[2] = 0;
                vector_63.m256i_i64[3] = 0;
                do {
                    LOW32(wide_12) = value_108;
                    DWORD1(wide_12) = value_108;
                    DWORD2(wide_12) = value_108;
                    HIGH32(wide_12) = value_108;
                    vector_64 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_1 | wide_12), vector_23), 2), vector_60);
                    value_109 = vector_64.m128i_i32[3];
                    vector_65 = (Vec128)(wide_3 | wide_12);
                    vector_66 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_2 | wide_12), vector_23), 2), vector_60);
                    LOW32(vector_122.m128d_f64[0]) = vector_66.m128i_i32[3];
                    value_110 = vector_64.m128i_i32[2];
                    value_111 = vector_66.m128i_i32[2];
                    value_112 = malloc_thunk_4[vector_64.m128i_i32[0]];
                    vector_67 = v_paddd(v_pslld(v_pminsd(vector_65, vector_23), 2), vector_60);
                    value_113 = vector_66.m128i_i32[0];
                    vector_120.m128i_i32[0] = vector_67.m128i_i32[0];
                    vector_121.m128i_i32[0] = vector_67.m128i_i32[3];
                    value_114 = vector_66.m128i_i32[1];
                    vector_68 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | pictures_block_ab8010), vector_23), 2), vector_60);
                    value_115 = vector_68.m128i_i32[0];
                    value_116 = vector_68.m128i_i32[1];
                    value_117 = vector_68.m128i_i32[2];
                    value_118 = vector_68.m128i_i32[3];
                    vector_69 = v_pinsrb((Vec128)value_112, (Vec128)malloc_thunk_4[vector_64.m128i_i32[1]], 1);
                    value_119 = vector_67.m128i_i32[2];
                    value_120 = vector_67.m128i_i32[1];
                    vector_70 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | wide_11), vector_23), 2), vector_60);
                    vector_71 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_5 | wide_12), vector_23), 2), vector_60);
                    value_179 = vector_70.m128i_i32[1];
                    value_180 = vector_70.m128i_i32[2];
                    LOW32(value_172) = vector_70.m128i_i32[3];
                    vector_72 = v_pinsrb(vector_69, (Vec128)malloc_thunk_4[value_110], 2);
                    value_121 = value_109;
                    value_122 = value_111;
                    value_123 = vector_71.m128i_i32[0];
                    vector_73 = v_paddd(v_pslld(v_pminsd((Vec128)(wide_12 | pictures_block_ab60f0), vector_23), 2), vector_60);
                    vector_74 = v_pinsrb(v_pinsrb(vector_72, (Vec128)malloc_thunk_4[value_121], 3), (Vec128)malloc_thunk_4[value_115], 4);
                    value_124 = vector_71.m128i_i32[1];
                    vector_75 = v_pinsrb(v_pinsrb(vector_74, (Vec128)malloc_thunk_4[value_116], 5), (Vec128)malloc_thunk_4[value_117], 6);
                    value_125 = vector_71.m128i_i32[2];
                    vector_76 = v_pinsrb(vector_75, (Vec128)malloc_thunk_4[value_118], 7);
                    value_126 = malloc_thunk_4[value_113];
                    LOW32(value_113) = vector_71.m128i_i32[3];
                    wide_3 = pictures_block_ab65a0;
                    vector_59 = v256_paddd(vector_59, v256_pmovzxbd(vector_76));
                    vector_61 = v256_paddd(
                        vector_61,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)value_126, (Vec128)malloc_thunk_4[value_114], 1),
                                                                         (Vec128)malloc_thunk_4[value_122], 2),
                                                                (Vec128)malloc_thunk_4[LOW_INT32(vector_122.m128d_f64[0])], 3),
                                                       (Vec128)malloc_thunk_4[vector_120.m128i_i32[0]], 4),
                                              (Vec128)malloc_thunk_4[value_120], 5),
                                     (Vec128)malloc_thunk_4[value_119], 6),
                            (Vec128)malloc_thunk_4[vector_121.m128i_i32[0]], 7)));
                    vector_62 = v256_paddd(
                        vector_62,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_70.m128i_i32[0]],
                                                                                  (Vec128)malloc_thunk_4[vector_70.m128i_i32[1]], 1),
                                                                         (Vec128)malloc_thunk_4[vector_70.m128i_i32[2]], 2),
                                                                (Vec128)malloc_thunk_4[vector_70.m128i_i32[3]], 3),
                                                       (Vec128)malloc_thunk_4[value_123], 4),
                                              (Vec128)malloc_thunk_4[value_124], 5),
                                     (Vec128)malloc_thunk_4[value_125], 6),
                            (Vec128)malloc_thunk_4[(int)value_113], 7)));
                    value_127 = value_108 + 29;
                    value_128 = value_108 + 30;
                    vector_77 = v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_73.m128i_i32[0]],
                                                           (Vec128)malloc_thunk_4[vector_73.m128i_i32[1]], 1),
                                                  (Vec128)malloc_thunk_4[vector_73.m128i_i32[2]], 2),
                                         (Vec128)malloc_thunk_4[vector_73.m128i_i32[3]], 3);
                    value_129 = value_108 + 31;
                    value_108 += 32;
                    if (value_127 >= (int)value_176)
                        value_127 = value_176;
                    value_130 = value_103 + 4 * value_127;
                    if (value_128 >= (int)value_176)
                        value_128 = value_176;
                    if (value_129 >= (int)value_176)
                        value_129 = value_176;
                    vector_78 = v_pinsrb(v_pinsrb(v_pinsrb(vector_77, (Vec128)malloc_thunk_4[value_130], 4),
                                                  (Vec128)malloc_thunk_4[4 * value_128 + (int)value_103], 5),
                                         (Vec128)malloc_thunk_4[4 * value_129 + (int)value_103], 6);
                    value_131 = value_176;
                    if (value_108 < (int)value_176)
                        value_131 = value_108;
                    vector_63 = v256_paddd(vector_63,
                                           v256_pmovzxbd(v_pinsrb(vector_78, (Vec128)malloc_thunk_4[4 * value_131 + (int)value_103], 7)));
                } while ((uint32)value_165 != value_108);
                value_40 = value_181;
                vector_79 = v256_paddd(vector_63, v256_paddd(vector_62, v256_paddd(vector_61, vector_59)));
                vector_80 = v_paddd(*(Vec128 *)vector_79.m256i_i8, *(Vec128 *)&vector_79.m256i_u64[2]);
                vector_81 = v_paddd(vector_80, v_pshufd(vector_80, 238));
                value_105 = v_paddd(vector_81, v_pshufd(vector_81, 85)).m128i_u32[0];
                if ((uint32)value_181 != (uint32)value_165)
                    break;
                wide_4 = pictures_block_ab9150;
                wide_5 = pictures_block_ab58f0;
                value_37 = value_176;
            LABEL_145:
                value_140 = value_40;
                value_141 = n;
                value_142 = (uint32)text_7;
                if ((int)value_173 > 0) {
                    pointer_10 = (uint8 *)wide_20;
                    value_143 = value_178;
                    value_144 = value_175;
                    value_145 = (int)pointer_14;
                    do {
                        *pointer_10 = value_105 / value_142;
                        value_146 = value_37;
                        if (value_143 < value_37)
                            value_146 = value_143;
                        ++value_143;
                        pointer_10 += value_141;
                        value_147 = value_105 + malloc_thunk_4[4 * value_146 + (int)value_103];
                        value_148 = value_145 & ~(value_145 >> 31);
                        ++value_145;
                        --value_144;
                        value_105 = value_147 - malloc_thunk_4[value_103 + (uint32)(4 * value_148)];
                    } while (value_144);
                }
                *(uint64 *)&wide_20 = wide_20 + 1;
                value_38 = value_178;
                value_36 = wide_22;
                value_95 = (int)pointer_15;
                ++value_103;
                value_40 = value_140;
                if (value_103 == 4) {
                    ++pointer_16;
                    value_33 = value_177;
                    value_96 = value_155 + 1;
                    if (value_155 + 1 == value_170)
                        goto LABEL_59;
                    goto LABEL_106;
                }
            }
            wide_4 = pictures_block_ab9150;
            wide_5 = pictures_block_ab58f0;
            value_106 = wide_21;
            value_104 = value_164;
            value_38 = value_178;
            value_37 = value_176;
            value_95 = (int)pointer_15;
            value_107 = value_165;
            if ((value_181 & 0x18) != 0) {
            LABEL_131:
                *(uint128 *)vector_82.m256i_i8 = value_105;
                vector_82.m256i_i64[2] = 0;
                vector_82.m256i_i64[3] = 0;
                vector_83.m128i_i32[0] = value_106;
                vector_83.m128i_i32[1] = value_106;
                vector_83.m128i_i32[2] = value_106;
                vector_83.m128i_i32[3] = value_106;
                do {
                    LOW32(wide_13) = value_107;
                    value_132 = value_107 + 5;
                    value_133 = value_107 + 6;
                    value_134 = value_107 + 7;
                    value_107 += 8;
                    value_135 = value_37;
                    if (value_132 >= value_37)
                        value_132 = value_37;
                    DWORD1(wide_13) = wide_13;
                    DWORD2(wide_13) = wide_13;
                    HIGH32(wide_13) = wide_13;
                    value_136 = value_103 + 4 * value_132;
                    if (value_133 >= value_37)
                        value_133 = value_37;
                    value_137 = value_103 + 4 * value_133;
                    if (value_134 >= value_37)
                        value_134 = value_37;
                    vector_84 = v_pminsd((Vec128)(wide_1 | wide_13), vector_23);
                    value_138 = value_103 + 4 * value_134;
                    if (value_107 < value_37)
                        value_135 = value_107;
                    vector_85 = v_paddd(v_pslld(vector_84, 2), vector_83);
                    vector_82 = v256_paddd(
                        vector_82,
                        v256_pmovzxbd(v_pinsrb(
                            v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)malloc_thunk_4[vector_85.m128i_i32[0]],
                                                                                  (Vec128)malloc_thunk_4[vector_85.m128i_i32[1]], 1),
                                                                         (Vec128)malloc_thunk_4[vector_85.m128i_i32[2]], 2),
                                                                (Vec128)malloc_thunk_4[vector_85.m128i_i32[3]], 3),
                                                       (Vec128)malloc_thunk_4[value_136], 4),
                                              (Vec128)malloc_thunk_4[value_137], 5),
                                     (Vec128)malloc_thunk_4[value_138], 6),
                            (Vec128)malloc_thunk_4[4 * value_135 + (int)value_103], 7)));
                } while (value_95 != value_107);
                value_104 = value_168;
                value_40 = value_181;
                value_38 = value_178;
                vector_86 = v_paddd(*(Vec128 *)vector_82.m256i_i8, *(Vec128 *)&vector_82.m256i_u64[2]);
                vector_87 = v_paddd(vector_86, v_pshufd(vector_86, 238));
                value_105 = v_paddd(vector_87, v_pshufd(vector_87, 85)).m128i_u32[0];
                if ((uint32)value_181 == value_95)
                    goto LABEL_145;
            }
            do {
            LABEL_142:
                value_139 = value_37;
                if (value_104 < value_37)
                    value_139 = value_104;
                ++value_104;
                value_105 += malloc_thunk_4[4 * value_139 + (int)value_103];
            } while (value_38 != value_104);
            goto LABEL_145;
        }
    LABEL_152:
        value_149 = value_160;
        result = 1;
        if (value_160) {
            if (value_160 < 4) {
                pointer_11 = pointer_17;
                value_150 = 0;
                do {
                LABEL_166:
                    value_153 = HIGH8(pointer_11[value_150]);
                    LOW8(pointer_17[value_150]) =
                        (uint16)(154 * LOW8(pointer_11[value_150]) + 102 * ((uint16)(value_153 * BYTE2(value_184)) / 0xFFu)) >> 8;
                    pointer_12 = pointer_17;
                    BYTE1(pointer_17[value_150]) =
                        (uint16)(154 * BYTE1(pointer_17[value_150]) + 102 * ((uint16)(value_153 * BYTE1(value_184)) / 0xFFu)) >> 8;
                    value_154 = BYTE2(pointer_12[value_150]);
                    pointer_11 = pointer_17;
                    BYTE2(pointer_17[value_150++]) =
                        (uint16)(154 * value_154 + 102 * ((uint16)((uint8)value_184 * value_153) / 0xFFu)) >> 8;
                LABEL_167:;
                } while (value_149 != value_150);
                return result;
            }
            pointer_11 = pointer_17;
            vector_88.m128i_i32[0] = BYTE2(value_184);
            vector_89.m128i_i32[0] = BYTE1(value_184);
            vector_90.m128i_i32[0] = (uint8)value_184;
            if (value_160 >= 0x10) {
                *(uint128 *)vector_91.m256i_i8 = block_ab6580;
                vector_91.m256i_i64[2] = 0;
                vector_91.m256i_i64[3] = 0;
                wide_22 = BYTE2(value_184);
                vector_92.m256i_i32[0] = BYTE2(value_184);
                vector_92.m256i_i32[1] = BYTE2(value_184);
                vector_92.m256i_i32[2] = BYTE2(value_184);
                vector_92.m256i_i32[3] = BYTE2(value_184);
                vector_92.m256i_i32[4] = BYTE2(value_184);
                vector_92.m256i_i32[5] = BYTE2(value_184);
                vector_92.m256i_i32[6] = BYTE2(value_184);
                vector_92.m256i_i32[7] = BYTE2(value_184);
                vector_122 = (Vec128)BYTE1(value_184);
                vector_93.m256i_i32[0] = BYTE1(value_184);
                vector_93.m256i_i32[1] = BYTE1(value_184);
                vector_93.m256i_i32[2] = BYTE1(value_184);
                vector_93.m256i_i32[3] = BYTE1(value_184);
                vector_93.m256i_i32[4] = BYTE1(value_184);
                vector_93.m256i_i32[5] = BYTE1(value_184);
                vector_93.m256i_i32[6] = BYTE1(value_184);
                vector_93.m256i_i32[7] = BYTE1(value_184);
                vector_94.m256i_i32[0] = (uint8)value_184;
                vector_94.m256i_i32[1] = (uint8)value_184;
                vector_94.m256i_i32[2] = (uint8)value_184;
                vector_94.m256i_i32[3] = (uint8)value_184;
                vector_94.m256i_i32[4] = (uint8)value_184;
                vector_94.m256i_i32[5] = (uint8)value_184;
                vector_94.m256i_i32[6] = (uint8)value_184;
                vector_94.m256i_i32[7] = (uint8)value_184;
                value_151 = 0;
                vector_120 = (Vec128)(uint8)value_184;
                value_150 = value_160 & 0xFFFFFFFFFFFFFFF0LL;
                vector_95 = v256_permq(v256_packusdw(vector_92, vector_92), 216);
                vector_96 = v256_permq(v256_packusdw(vector_93, vector_93), 216);
                vector_97 = v256_permq(v256_packusdw(vector_94, vector_94), 216);
                do {
                    vector_98 = *(Vec256 *)&pointer_11[value_151];
                    vector_99 = *(Vec256 *)&pointer_11[value_151 + 8];
                    vector_100 = v256_pshufb(vector_98, (Vec256)pictures_block_ae9340);
                    vector_101 = v_pblendd(v_punpckldq(*(Vec128 *)vector_100.m256i_i8, *(Vec128 *)&vector_100.m256i_u64[2]),
                                           AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae9340))), 12);
                    vector_102 = v256_pshufb(vector_98, (Vec256)pictures_block_ae9fe0);
                    vector_103 = v256_pshufb(vector_98, (Vec256)pictures_block_ae7f00);
                    vector_104 = v256_pshufb(vector_98, (Vec256)pictures_block_ae8da0);
                    vector_105 = v256_pmovzxbw(
                        v_pblendd(v_punpckldq(*(Vec128 *)vector_103.m256i_i8, *(Vec128 *)&vector_103.m256i_u64[2]),
                                  AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae7f00))), 12));
                    vector_106 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_95, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40, v256_pmovzxbw(vector_101)));
                    wide_14 = *(uint128 *)vector_106.m256i_i8;
                    LOW8(pointer_11[value_151]) = BYTE1(wide_14);
                    LOW8(pointer_11[value_151 + 1]) = BYTE3(wide_14);
                    LOW8(pointer_11[value_151 + 2]) = BYTE5(wide_14);
                    LOW8(pointer_11[value_151 + 3]) = BYTE7(wide_14);
                    LOW8(pointer_11[value_151 + 4]) = BYTE9(wide_14);
                    LOW8(pointer_11[value_151 + 5]) = BYTE11(wide_14);
                    LOW8(pointer_11[value_151 + 6]) = BYTE13(wide_14);
                    LOW8(pointer_11[value_151 + 7]) = HIGH8(wide_14);
                    wide_15 = *(uint128 *)&vector_106.m256i_u64[2];
                    LOW8(pointer_11[value_151 + 8]) = BYTE1(wide_15);
                    LOW8(pointer_11[value_151 + 9]) = BYTE3(wide_15);
                    LOW8(pointer_11[value_151 + 10]) = BYTE5(wide_15);
                    LOW8(pointer_11[value_151 + 11]) = BYTE7(wide_15);
                    LOW8(pointer_11[value_151 + 12]) = BYTE9(wide_15);
                    LOW8(pointer_11[value_151 + 13]) = BYTE11(wide_15);
                    LOW8(pointer_11[value_151 + 14]) = BYTE13(wide_15);
                    LOW8(pointer_11[value_151 + 15]) = HIGH8(wide_15);
                    vector_107 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_96, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40,
                                    v256_pmovzxbw(v_pblendd(
                                        v_punpckldq(*(Vec128 *)vector_102.m256i_i8, *(Vec128 *)&vector_102.m256i_u64[2]),
                                        AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae9fe0))), 12))));
                    wide_16 = *(uint128 *)vector_107.m256i_i8;
                    BYTE1(pointer_11[value_151]) = BYTE1(wide_16);
                    BYTE1(pointer_11[value_151 + 1]) = BYTE3(wide_16);
                    BYTE1(pointer_11[value_151 + 2]) = BYTE5(wide_16);
                    BYTE1(pointer_11[value_151 + 3]) = BYTE7(wide_16);
                    BYTE1(pointer_11[value_151 + 4]) = BYTE9(wide_16);
                    BYTE1(pointer_11[value_151 + 5]) = BYTE11(wide_16);
                    BYTE1(pointer_11[value_151 + 6]) = BYTE13(wide_16);
                    BYTE1(pointer_11[value_151 + 7]) = HIGH8(wide_16);
                    wide_17 = *(uint128 *)&vector_107.m256i_u64[2];
                    BYTE1(pointer_11[value_151 + 8]) = BYTE1(wide_17);
                    BYTE1(pointer_11[value_151 + 9]) = BYTE3(wide_17);
                    BYTE1(pointer_11[value_151 + 10]) = BYTE5(wide_17);
                    BYTE1(pointer_11[value_151 + 11]) = BYTE7(wide_17);
                    BYTE1(pointer_11[value_151 + 12]) = BYTE9(wide_17);
                    BYTE1(pointer_11[value_151 + 13]) = BYTE11(wide_17);
                    BYTE1(pointer_11[value_151 + 14]) = BYTE13(wide_17);
                    BYTE1(pointer_11[value_151 + 15]) = HIGH8(wide_17);
                    vector_108 = v256_paddw(
                        v256_pmullw((Vec256)pictures_block_ae9960,
                                    v256_psrlw(v256_pmulhuw((Vec256)pictures_block_aeb400, v256_pmullw(vector_97, vector_105)), 7)),
                        v256_pmullw((Vec256)pictures_block_ae9c40,
                                    v256_pmovzxbw(v_pblendd(
                                        v_punpckldq(*(Vec128 *)vector_104.m256i_i8, *(Vec128 *)&vector_104.m256i_u64[2]),
                                        AS(Vec128, v256_permd(vector_91, v256_pshufb(vector_99, (Vec256)pictures_block_ae8da0))), 12))));
                    wide_18 = *(uint128 *)vector_108.m256i_i8;
                    BYTE2(pointer_11[value_151]) = BYTE1(wide_18);
                    BYTE2(pointer_11[value_151 + 1]) = BYTE3(wide_18);
                    BYTE2(pointer_11[value_151 + 2]) = BYTE5(wide_18);
                    BYTE2(pointer_11[value_151 + 3]) = BYTE7(wide_18);
                    BYTE2(pointer_11[value_151 + 4]) = BYTE9(wide_18);
                    BYTE2(pointer_11[value_151 + 5]) = BYTE11(wide_18);
                    BYTE2(pointer_11[value_151 + 6]) = BYTE13(wide_18);
                    BYTE2(pointer_11[value_151 + 7]) = HIGH8(wide_18);
                    wide_19 = *(uint128 *)&vector_108.m256i_u64[2];
                    BYTE2(pointer_11[value_151 + 8]) = BYTE1(wide_19);
                    BYTE2(pointer_11[value_151 + 9]) = BYTE3(wide_19);
                    BYTE2(pointer_11[value_151 + 10]) = BYTE5(wide_19);
                    BYTE2(pointer_11[value_151 + 11]) = BYTE7(wide_19);
                    BYTE2(pointer_11[value_151 + 12]) = BYTE9(wide_19);
                    BYTE2(pointer_11[value_151 + 13]) = BYTE11(wide_19);
                    BYTE2(pointer_11[value_151 + 14]) = BYTE13(wide_19);
                    BYTE2(pointer_11[value_151 + 15]) = HIGH8(wide_19);
                    value_151 += 16;
                } while (value_150 != value_151);
                if (value_149 == value_150)
                    return result;
                vector_88.m128i_i32[0] = wide_22;
                vector_89.m128i_i32[0] = LOW32(vector_122.m128d_f64[0]);
                vector_90.m128i_i32[0] = vector_120.m128i_i32[0];
                if ((value_149 & 0xC) == 0)
                    goto LABEL_166;
            } else {
                value_150 = 0;
            }
            value_152 = value_150;
            vector_88.m128i_i32[1] = vector_88.m128i_i32[0];
            vector_88.m128i_i32[2] = vector_88.m128i_i32[0];
            vector_88.m128i_i32[3] = vector_88.m128i_i32[0];
            vector_89.m128i_i32[1] = vector_89.m128i_i32[0];
            vector_89.m128i_i32[2] = vector_89.m128i_i32[0];
            vector_89.m128i_i32[3] = vector_89.m128i_i32[0];
            vector_90.m128i_i32[1] = vector_90.m128i_i32[0];
            vector_90.m128i_i32[2] = vector_90.m128i_i32[0];
            vector_90.m128i_i32[3] = vector_90.m128i_i32[0];
            value_150 = value_149 & 0xFFFFFFFFFFFFFFFCLL;
            do {
                vector_109 = *(Vec128 *)&pointer_11[value_152];
                vector_110 = v_psrld(vector_109, 24);
                vector_111 = v_pmaddwd(vector_110, vector_88);
                vector_112 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_111, vector_111), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab88a0), (Vec128)pictures_block_ab9350));
                LOW8(pointer_11[value_152]) = vector_112.m128i_i8[1];
                LOW8(pointer_11[value_152 + 1]) = vector_112.m128i_i8[3];
                LOW8(pointer_11[value_152 + 2]) = vector_112.m128i_i8[5];
                LOW8(pointer_11[value_152 + 3]) = vector_112.m128i_i8[7];
                vector_113 = v_pmaddwd(vector_110, vector_89);
                vector_114 = v_pmaddwd(vector_110, vector_90);
                vector_115 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_113, vector_113), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab8d90), (Vec128)pictures_block_ab9350));
                vector_116 = v_paddw(v_pmullw(v_psrlw(v_pmulhuw(v_packusdw(vector_114, vector_114), (Vec128)pictures_block_ab6590), 7),
                                              (Vec128)pictures_block_ab6360),
                                     v_pmullw(v_pshufb(vector_109, (Vec128)pictures_block_ab7490), (Vec128)pictures_block_ab9350));
                BYTE1(pointer_11[value_152]) = vector_115.m128i_i8[1];
                BYTE1(pointer_11[value_152 + 1]) = vector_115.m128i_i8[3];
                BYTE1(pointer_11[value_152 + 2]) = vector_115.m128i_i8[5];
                BYTE1(pointer_11[value_152 + 3]) = vector_115.m128i_i8[7];
                BYTE2(pointer_11[value_152]) = vector_116.m128i_i8[1];
                BYTE2(pointer_11[value_152 + 1]) = vector_116.m128i_i8[3];
                BYTE2(pointer_11[value_152 + 2]) = vector_116.m128i_i8[5];
                BYTE2(pointer_11[value_152 + 3]) = vector_116.m128i_i8[7];
                value_152 += 4LL;
            } while (value_150 != value_152);
            goto LABEL_167;
        }
    }
    return result;
}

// Computes the filter weights for one resize direction.
int64 build_resize_filter_9cb00(int64 arg_1, int arg_2, int arg_3, double amount_1, double amount_2) {
    int value_1, value_2, value_5, value_6, value_13, value_14, value_18;
    int64 value_3, malloc_thunk_2, malloc_thunk_3, result, value_4, value_8, value_11, value_12, value_16, value_17, value_19;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_10, amount_11;
    Vec256 vector_1, vector_5, vector_6, vector_10, vector_15;
    uint64 value_7;
    Vec128 vector_2, vector_3, vector_4;
    bool value_9, value_10;
    float amount_8, amount_9;
    uint32 value_15, value_20;
    Vec256 vector_7;
    Vec128 vector_8;
    Vec256 vector_9, vector_16;
    Vec128 vector_11, vector_12, vector_13, vector_14;

    value_1 = arg_3;
    amount_10 = amount_2 / (double)arg_2;
    amount_11 = max_double(amount_10, 1.0);
    value_2 = (int)(amount_11 + amount_11) + 2;
    value_18 = (int)(amount_11 + amount_11);
    *(uint32 *)arg_1 = value_2;
    AT(uint32, arg_1, 4) = arg_3;
    AT(uint32, arg_1, 8) = 0;
    value_20 = value_2;
    value_3 = 4 * arg_2 * (int64)value_2;
    malloc_thunk_2 = malloc_thunk(value_3);
    AT(uint64, arg_1, 16) = malloc_thunk_2;
    malloc_thunk_3 = malloc_thunk(value_3);
    AT(uint64, arg_1, 24) = malloc_thunk_3;
    result = 0;
    if (malloc_thunk_2) {
        if (malloc_thunk_3) {
            result = 1;
            if (arg_2 > 0) {
                amount_3 = amount_1;
                amount_4 = amount_2 / (double)arg_2;
                amount_5 = amount_11;
                value_4 = (uint32)arg_2;
                value_5 = value_1 - 1;
                *(uint128 *)vector_1.m256i_i8 = 0u;
                vector_1.m256i_i64[2] = 0;
                vector_1.m256i_i64[3] = 0;
                value_6 = 0;
                value_7 = 0;
                value_19 = (uint32)arg_2;
                value_8 = 4LL * value_18 + 8;
                while (1) {
                    vector_2 = v_subpd((Vec128)v_punpckldq((Vec128)value_7, (Vec128)0x4530000043300000uLL), (Vec128)block_ab58e0);
                    vector_3 = v_shufpd(vector_2, vector_2, 1);
                    amount_6 = amount_4 * (vector_3.m128d_f64[0] + vector_2.m128d_f64[0] + 0.5) + amount_3 + -0.5;
                    if (value_18 < -1)
                        goto LABEL_6;
                    vector_4.m128d_f64[1] = vector_3.m128d_f64[1];
                    vector_4.m128d_f64[0] = amount_6 - amount_5;
                    amount_7 = v_roundsd(vector_4, vector_4, 11).m128d_f64[0];
                    value_9 = amount_7 < amount_6 - amount_5;
                    value_10 = amount_7 == amount_6 - amount_5;
                    *(double *)&value_11 = 0.0;
                    value_12 = 0;
                    value_13 = (int)(amount_6 - amount_5) - (!value_9 && !value_10) + 1;
                    do {
                        value_14 = value_6;
                        value_6 = value_13 + value_12;
                        if (value_13 + (int)value_12 >= value_5)
                            value_6 = value_5;
                        if (value_12 + value_13 < 0)
                            value_6 = 0;
                        *(uint32 *)(malloc_thunk_2 + 4 * value_12) = value_6;
                        if (value_6 < value_1)
                            value_1 = value_6;
                        if (value_6 <= value_14)
                            value_6 = value_14;
                        amount_8 = max_double(1.0 - max_double(-(((double)(value_13 + (int)value_12) - amount_6) / amount_5),
                                                               ((double)(value_13 + (int)value_12) - amount_6) / amount_5),
                                              0.0);
                        *(float *)(malloc_thunk_3 + 4 * value_12++) = amount_8;
                        *(double *)&value_11 = *(double *)&value_11 + amount_8;
                    } while (value_20 != value_12);
                    value_15 = arg_1;
                    AT(uint32, arg_1, 4) = value_1;
                    AT(uint32, arg_1, 8) = value_6;
                    if (value_20 >= 8) {
                        vector_5 = (Vec256)pictures_block_aeb800;
                        vector_6 = (Vec256)pictures_block_aed720;
                        value_4 = value_19;
                        *(uint64 *)&vector_7.m256d_f64[0] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[1] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[2] = value_11;
                        *(uint64 *)&vector_7.m256d_f64[3] = value_11;
                        LOW8(value_15) = *(double *)&value_11 > 0.0;
                        vector_8 = (Vec128)value_15;
                        value_17 = 0;
                        vector_9 = (Vec256)v256_pslld(v256_pmovzxwd(v_pbroadcastb(vector_8)), 31);
                        do {
                            if (*(double *)&value_11 <= 0.0) {
                                vector_10 =
                                    v256_permq(v256_packssdw(v256_pcmpeqq(vector_5, vector_1), v256_pcmpeqq(vector_6, vector_1)), 216);
                                vector_13.m128_u64[0] = vector_10.m256i_i64[0] & 0x3F8000003F800000LL;
                                vector_13.m128_u64[1] = vector_10.m256i_i64[1] & 0x3F8000003F800000LL;
                                vector_14.m128_u64[0] = vector_10.m256i_i64[2] & 0x3F8000003F800000LL;
                                vector_14.m128_u64[1] = vector_10.m256i_i64[3] & 0x3F8000003F800000LL;
                                vector_11 = vector_13;
                                vector_12 = vector_14;
                            } else {
                                vector_16 = v256_maskmovps(vector_9, AT(Vec256, malloc_thunk_3, value_17));
                                vector_11 = v256_cvtpd2ps((Vec256)v256_divpd(v256_cvtps2pd(*(Vec128 *)vector_16.m256_f32), vector_7));
                                vector_12 = v256_cvtpd2ps((Vec256)v256_divpd(v256_cvtps2pd(*(Vec128 *)&vector_16.m256_f32[4]), vector_7));
                            }
                            vector_15.m256i_i64[0] = 8;
                            vector_15.m256i_i64[1] = 8;
                            vector_15.m256i_i64[2] = 8;
                            vector_15.m256i_i64[3] = 8;
                            AT(Vec128, malloc_thunk_3, value_17) = vector_11;
                            *(Vec128 *)(malloc_thunk_3 + value_17 + 16) = vector_12;
                            value_17 += 32;
                            vector_5 = v256_paddq(vector_5, vector_15);
                            vector_6 = v256_paddq(vector_6, vector_15);
                        } while (32LL * (value_20 >> 3) != value_17);
                        amount_3 = amount_1;
                        amount_4 = amount_10;
                        amount_5 = amount_11;
                        value_16 = value_20 & 0xFFFFFFF8;
                        if ((value_20 & 0xFFFFFFF8) == value_20)
                            goto LABEL_5;
                    } else {
                        value_4 = value_19;
                        value_16 = 0;
                    }
                    do {
                        if (*(double *)&value_11 > 0.0) {
                            amount_9 = *(float *)(malloc_thunk_3 + 4 * value_16) / *(double *)&value_11;
                        } else {
                            amount_9 = 1.0;
                            if (value_16)
                                amount_9 = 0.0;
                        }
                        *(float *)(malloc_thunk_3 + 4 * value_16++) = amount_9;
                    } while (value_20 != value_16);
                LABEL_5:
                    value_8 = 4LL * value_18 + 8;
                LABEL_6:
                    ++value_7;
                    malloc_thunk_3 += value_8;
                    malloc_thunk_2 += value_8;
                    if (value_7 == value_4)
                        return 1;
                }
            }
        }
    }
    return result;
}

// Shrinks an RGB image to RGBA by averaging source pixels.
void downscale_image_b6d30(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    Vec128 vector_1, vector_2, vector_3;
    int64 value_1, value_2, value_3, value_7, value_8, value_11, value_12, value_13, value_16, value_17, value_20;
    int value_4, value_5, value_6, value_9, value_10, value_14;
    uint32 value_15, value_21;
    uint64 value_18, value_19, value_22, value_23;
    int64 value_24;
    int128 wide_1;
    int128 wide_2; // rcx OVERLAPPED
    uint64 value_25;
    int64 value_26;
    int64 value_27;
    int64 value_28;
    int64 value_29;
    int64 value_30;
    Vec256 vector_4;
    Vec256 vector_5;
    Vec256 vector_6;
    Vec256 vector_7;
    Vec256 vector_8;
    Vec256 vector_9;
    int64 value_31; // rcx OVERLAPPED
    uint64 value_32;
    Vec128 vector_10;
    Vec128 vector_11;
    Vec128 vector_12;
    Vec128 vector_13;
    Vec128 vector_14;
    Vec128 vector_15;
    bool value_33;
    Vec256 vector_16;
    Vec128 vector_17;
    Vec128 vector_18;
    Vec256 vector_19;
    Vec128 vector_20;
    Vec128 vector_21;
    Vec256 vector_22;
    Vec128 vector_23;
    Vec128 vector_24;
    Vec128 vector_25;
    Vec128 vector_26;
    Vec128 vector_27;
    int64 value_34;
    uint64 *pointer_1;
    uint64 value_35;
    Vec128 vector_28;
    Vec128 vector_29;
    Vec128 vector_30;
    Vec128 vector_31;
    uint64 value_36;
    int value_37;
    int value_38;
    int value_39;
    int64 value_40;
    int value_41;
    int64 value_42;
    int64 value_43;
    int64 value_44;
    int value_45;
    uint32 value_46;
    uint64 value_47;
    int64 value_48;
    int64 value_49;
    int64 value_50;
    int64 value_51;
    int64 value_52;
    int64 value_53;
    int64 value_54;
    int64 value_55;
    int64 value_56;
    int64 value_57;
    int64 value_58;
    int64 value_59;
    uint64 value_60;
    int64 value_61;
    int value_62;

    if (arg_5 > 0) {
        vector_1 = (Vec128)pictures_block_ab6370;
        vector_2 = (Vec128)pictures_block_ab78e0;
        vector_3 = (Vec128)pictures_block_ab5f50;
        value_1 = arg_1;
        value_2 = 3LL * arg_2;
        value_50 = arg_1 + 3;
        value_58 = -3LL * arg_2;
        value_49 = -3 - arg_1;
        value_3 = 0;
        while (1) {
            value_42 = value_3;
            value_4 = (int)value_3 * arg_3 / arg_5;
            value_48 = value_3 + 1;
            value_5 = arg_3 * ((int)value_3 + 1) / arg_5;
            value_6 = value_4 + 1;
            if (value_5 > value_4 + 1)
                value_6 = value_5;
            value_41 = value_6;
            if (arg_4 > 0)
                break;
        LABEL_3:
            value_3 = value_48;
            if (value_48 == arg_5)
                return;
        }
        value_7 = 0;
        value_52 = value_4;
        value_45 = value_6 - value_4;
        value_43 = (uint32)arg_4 * value_42;
        value_51 = value_4 * (int64)arg_2;
    LABEL_9:
        value_54 = value_7;
        value_9 = (int)value_7 * arg_2 / arg_4;
        value_53 = value_7 + 1;
        value_10 = value_9 + 1;
        value_11 = value_9;
        value_12 = value_52;
        value_57 = value_9;
        if (arg_2 * ((int)value_7 + 1) / arg_4 > value_9 + 1)
            value_10 = arg_2 * ((int)value_7 + 1) / arg_4;
        value_13 = 0;
        value_14 = value_10 - value_9;
        value_15 = 0;
        value_62 = value_14;
        value_46 = value_45 * value_14;
        value_55 = 3 * value_14;
        value_16 = 3 * (value_11 + value_51);
        value_17 = value_16 + value_1;
        value_18 = value_50 + value_16;
        value_19 = value_16 + value_1 + value_55;
        value_61 = value_16 + value_1;
        value_59 = value_50 + value_16;
        value_20 = value_49 - value_16;
        value_21 = 0;
        value_60 = value_19;
        value_44 = value_20;
        while (1) {
            value_22 = value_18;
            if (value_19 > value_18)
                value_22 = value_19;
            value_23 = value_59 + value_13 * value_2;
            if (value_13 * value_2 + value_60 > value_23)
                value_23 = value_13 * value_2 + value_60;
            value_24 = value_13 * value_58 - value_61 + value_23 != 3;
            wide_1 = value_13 * value_58 - value_61 + value_23 - 3 - value_24;
            wide_2 = *((uint64 *)&wide_1 + 1);
            *(uint64 *)&wide_2 = (*(int128 *)((char *)&wide_2 - 8) * (uint128) * ((uint64 *)&wide_1 + 1)) >> 64;
            if (value_62 > 0) {
                value_25 = value_24 + ((uint64)wide_2 >> 1) + 1;
                value_26 = value_1 + 3 * (value_57 + arg_2 * value_12);
                if (value_25 < 4) {
                    *(uint64 *)&wide_2 = value_1 + 3 * (value_57 + arg_2 * value_12);
                    goto LABEL_22;
                }
                value_27 = value_24;
                value_28 = value_24 + 1;
                value_47 = value_25;
                value_29 = -value_27;
                value_56 = value_29;
                if (value_25 < 0x10) {
                    value_30 = 0;
                    goto LABEL_29;
                }
                *(uint128 *)vector_4.m256i_i8 = value_21;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                *(uint128 *)vector_5.m256i_i8 = value_15;
                vector_5.m256i_i64[2] = 0;
                vector_5.m256i_i64[3] = 0;
                *(uint128 *)vector_6.m256i_i8 = DWORD2(wide_2);
                vector_6.m256i_i64[2] = 0;
                vector_6.m256i_i64[3] = 0;
                *(uint128 *)vector_7.m256i_i8 = 0u;
                vector_7.m256i_i64[2] = 0;
                vector_7.m256i_i64[3] = 0;
                *(uint128 *)vector_8.m256i_i8 = 0u;
                vector_8.m256i_i64[2] = 0;
                vector_8.m256i_i64[3] = 0;
                *(uint128 *)vector_9.m256i_i8 = 0u;
                vector_9.m256i_i64[2] = 0;
                vector_9.m256i_i64[3] = 0;
                value_30 = value_25 & 0x7FFFFFFFFFFFFFF0LL;
                *(uint128 *)(&value_31 - 1) = value_29 + value_22 + value_44;
                value_32 = value_28 & 0xFFFFFFFFFFFFFFF0LL;
                do {
                    vector_10 = (Vec128)AT(uint64, value_31, 16);
                    vector_11 = AT(Vec128, value_31, 24);
                    vector_12 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x80800F0C09060300LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x502808080808080uLL)));
                    vector_13 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x8080800D0A070401LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x603008080808080uLL)));
                    vector_14 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)value_31, (Vec128)0x8080800E0B080502LL)) |
                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_10, (Vec128)0x704018080808080uLL)));
                    vector_15 = (Vec128)AT(uint64, value_31, 40);
                    value_31 += 48;
                    value_33 = value_32 == 16;
                    value_32 -= 16LL;
                    vector_4 = v256_paddd(vector_4, v256_pmovzxbd(vector_12));
                    vector_9 = v256_paddd(
                        vector_9, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x502808080808080uLL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x80800F0C09060300LL)))));
                    vector_8 = v256_paddd(
                        vector_8, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x603008080808080uLL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x8080800D0A070401LL)))));
                    vector_7 = v256_paddd(
                        vector_7, v256_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(vector_11, (Vec128)0x8080800E0B080502LL)) |
                                                         *(uint128 *)&PUT_DOWN(v_pshufb(vector_15, (Vec128)0x704018080808080uLL)))));
                    vector_6 = v256_paddd(vector_6, v256_pmovzxbd(vector_13));
                    vector_5 = v256_paddd(vector_5, v256_pmovzxbd(vector_14));
                } while (!value_33);
                vector_16 = v256_paddd(vector_7, vector_5);
                value_25 = value_47;
                vector_17 = v_paddd(*(Vec128 *)vector_16.m256i_i8, *(Vec128 *)&vector_16.m256i_u64[2]);
                vector_18 = v_paddd(vector_17, v_pshufd(vector_17, 238));
                value_15 = v_paddd(vector_18, v_pshufd(vector_18, 85)).m128i_u32[0];
                vector_19 = v256_paddd(vector_8, vector_6);
                vector_20 = v_paddd(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2]);
                vector_21 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                DWORD2(wide_2) = v_paddd(vector_21, v_pshufd(vector_21, 85)).m128i_u32[0];
                vector_22 = v256_paddd(vector_9, vector_4);
                vector_23 = v_paddd(*(Vec128 *)vector_22.m256i_i8, *(Vec128 *)&vector_22.m256i_u64[2]);
                vector_24 = v_paddd(vector_23, v_pshufd(vector_23, 238));
                value_21 = v_paddd(vector_24, v_pshufd(vector_24, 85)).m128i_u32[0];
                if (value_47 != value_30) {
                    vector_1 = (Vec128)pictures_block_ab6370;
                    vector_2 = (Vec128)pictures_block_ab78e0;
                    vector_3 = (Vec128)pictures_block_ab5f50;
                    if ((value_47 & 0xC) != 0) {
                    LABEL_29:
                        vector_25 = (Vec128)value_21;
                        vector_26 = (Vec128)value_15;
                        vector_27 = (Vec128)DWORD2(wide_2);
                        value_34 = value_25 & 0x7FFFFFFFFFFFFFFCLL;
                        *(int128 *)((char *)&wide_2 - 8) = value_56 + value_44 + value_22;
                        pointer_1 = (uint64 *)(value_17 + 3 * value_30);
                        value_35 = value_30 - (value_28 & 0xFFFFFFFFFFFFFFFCLL);
                        do {
                            vector_28 = (Vec128)*pointer_1;
                            vector_28.m128i_i32[2] = *((uint32 *)pointer_1 + 2);
                            pointer_1 = (uint64 *)((char *)pointer_1 + 12);
                            value_33 = value_35 == -4;
                            value_35 += 4LL;
                            vector_25 = v_paddd(vector_25, v_pshufb(vector_28, vector_1));
                            vector_27 = v_paddd(vector_27, v_pshufb(vector_28, vector_2));
                            vector_26 = v_paddd(vector_26, v_pshufb(vector_28, vector_3));
                        } while (!value_33);
                        value_1 = arg_1;
                        vector_29 = v_paddd(vector_26, v_pshufd(vector_26, 238));
                        value_15 = v_paddd(vector_29, v_pshufd(vector_29, 85)).m128i_u32[0];
                        vector_30 = v_paddd(vector_27, v_pshufd(vector_27, 238));
                        DWORD2(wide_2) = v_paddd(vector_30, v_pshufd(vector_30, 85)).m128i_u32[0];
                        vector_31 = v_paddd(vector_25, v_pshufd(vector_25, 238));
                        value_21 = v_paddd(vector_31, v_pshufd(vector_31, 85)).m128i_u32[0];
                        value_33 = value_47 == value_34;
                        value_2 = 3LL * arg_2;
                        if (value_33)
                            goto LABEL_14;
                        goto LABEL_32;
                    }
                    value_40 = 3 * value_30;
                    value_1 = arg_1;
                    *(uint64 *)&wide_2 = value_26 + value_40;
                LABEL_22:
                    value_2 = 3LL * arg_2;
                LABEL_32:
                    value_36 = value_55 + value_26;
                    do {
                        value_37 = *(uint8 *)wide_2;
                        value_38 = AT(uint8, wide_2, 1);
                        value_39 = AT(uint8, wide_2, 2);
                        *(uint64 *)&wide_2 = wide_2 + 3;
                        value_21 += value_37;
                        DWORD2(wide_2) += value_38;
                        value_15 += value_39;
                    } while ((uint64)wide_2 < value_36);
                    goto LABEL_14;
                }
                vector_1 = (Vec128)pictures_block_ab6370;
                vector_2 = (Vec128)pictures_block_ab78e0;
                vector_3 = (Vec128)pictures_block_ab5f50;
                value_1 = arg_1;
            }
            value_2 = 3LL * arg_2;
        LABEL_14:
            value_44 -= value_2;
            ++value_12;
            ++value_13;
            value_19 += value_2;
            value_18 += value_2;
            value_17 += value_2;
            if (value_41 == (uint32)value_12) {
                value_8 = value_43 + value_54;
                *(uint8 *)(arg_6 + 4 * value_8) = value_21 / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 1) = DWORD2(wide_2) / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 2) = value_15 / value_46;
                *(uint8 *)(arg_6 + 4 * value_8 + 3) = -1;
                value_7 = value_53;
                if (value_53 == arg_4)
                    goto LABEL_3;
                goto LABEL_9;
            }
        }
    }
}

// Scales a fetched picture into a player's avatar slot and schedules a retry if it failed.
int store_player_avatar_d7980(char *text_1, int64 decode_picture_file_2, int arg_1, int arg_2, void *malloc_thunk_2) {
    int value_1, value_4, value_8, value_12, value_18, value_23, value_33;
    int64 value_2, value_3, value_5, value_6, value_7, value_9, value_13, value_15, value_16, value_19, value_22, i, tp, value_25;
    int64 value_26, value_27, value_28, value_29, value_30, value_31, value_32;
    uint32 value_10, value_11, value_14, value_17, value_21;
    bool value_20, value_34;
    char value_24;
    uint64 tp_8;
    char *text_2;
    char *text_3;
    char *s1;
    void *src;

    s1 = text_1;
    src = malloc_thunk_2;
    value_34 = decode_picture_file_2 != 0 && arg_1 > 0 && arg_2 > 0;
    if (value_34) {
        value_1 = arg_2;
        if (arg_1 < (uint32)arg_2)
            value_1 = arg_1;
        value_33 = value_1;
        value_32 = 4LL * (uint32)arg_1;
        value_2 = decode_picture_file_2 + 4LL * ((arg_1 - value_1) / 2) + 3;
        value_3 = 0;
        value_30 = (arg_2 - value_1) / 2;
        value_31 = value_2;
        do {
            value_4 = value_3 * value_33 + 63;
            if ((int)value_3 * value_33 >= 0)
                value_4 = value_3 * value_33;
            value_29 = value_3 + 1;
            value_5 = value_4 >> 6;
            value_25 = value_33 * ((int)value_3 + 1) / 64;
            text_3 = (char *)src + 256 * value_3;
            value_6 = 0;
            value_28 = value_31 + value_32 * (value_30 + value_5);
            do {
                value_26 = value_6;
                value_7 = value_5;
                value_8 = value_6 * value_33 + 63;
                if ((int)value_6 * value_33 >= 0)
                    value_8 = value_6 * value_33;
                value_27 = value_6 + 1;
                value_9 = value_8 >> 6;
                value_10 = 0;
                value_11 = 0;
                value_12 = 0;
                value_13 = value_33 * ((int)value_6 + 1) / 64;
                value_14 = 0;
                value_15 = value_28 + 4 * value_9;
                value_16 = value_9 + 1;
                value_17 = 0;
                do {
                    value_18 = value_12;
                    value_19 = 0;
                    do {
                        value_17 += *(uint8 *)(value_15 + 4 * value_19 - 3);
                        value_11 += *(uint8 *)(value_15 + 4 * value_19);
                        value_10 += *(uint8 *)(value_15 + 4 * value_19 - 2);
                        value_14 += *(uint8 *)(value_15 + 4 * value_19 - 1);
                        value_20 = value_16 + value_19++ < value_13;
                    } while (value_20 || value_19 == 0);
                    ++value_7;
                    value_12 = value_18 + value_19;
                    value_15 += value_32;
                } while (value_7 < value_25 || value_7 == value_5);
                value_21 = value_19 + value_18;
                text_2 = text_3;
                value_22 = value_26;
                text_3[4 * value_26] = value_17 / value_21;
                text_2[4 * value_22 + 1] = value_10 / value_21;
                text_2[4 * value_22 + 2] = value_14 / value_21;
                value_6 = value_27;
                text_2[4 * value_22 + 3] = value_11 / value_21;
            } while (value_6 != 64);
            value_3 = value_29;
        } while (value_29 != 64);
        round_avatar_corners(src, 64);
    }
    pthread_mutex_lock(&online_state_lock_v1003);
    for (i = 0; i != 526336; i += 16448) {
        if ((*((uint8 *)&online_state_lock_v1003 + i + 99) | 2) == 3 && !strncmp(s1, (char *)&online_state_lock_v1003 + i + 116, 0xCu)) {
            if (value_34) {
                memcpy((char *)&online_state_lock_v1003 + i + 160, src, 0x4000u);
                *(uint32 *)((char *)&online_state_lock_v1003 + i + 108) = ++pictures_int_35f967c;
                *((uint8 *)&online_state_lock_v1003 + i + 99) = 2;
                if (*((uint8 *)&online_state_lock_v1003 + i + 100))
                    log_printf_7eef0("vi2gether: a player's picture came at try %d", *((uint8 *)&online_state_lock_v1003 + i + 100) + 1);
            } else {
                clock_gettime(4, &tp);
                value_23 = *(uint32 *)((char *)&online_state_lock_v1003 + i + 100);
                value_24 = value_23;
                if ((uint8)value_23 >= 5u)
                    LOW8(value_23) = 5;
                *(uint64 *)((char *)&online_state_lock_v1003 + i + 136) = tp_8 / 0xF4240 + 1000 * tp + (2000LL << value_23);
                *((uint8 *)&online_state_lock_v1003 + i + 100) = value_24 + (value_24 != -1);
                *((uint8 *)&online_state_lock_v1003 + i + 99) = 0;
            }
        }
    }
    return pthread_mutex_unlock(&online_state_lock_v1003);
}

// Softens the alpha of a square picture's corners with a radius of one fifth of its side.
int64 round_avatar_corners(int64 arg_1, int arg_2) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    int64 result, value_2, value_4;
    int value_1, value_3;
    Vec128 vector_1;

    amount_1 = (float)arg_2;
    amount_2 = (float)arg_2 / 5.0;
    result = (uint32)arg_2;
    value_1 = 0;
    value_2 = 0;
    amount_3 = amount_1 - amount_2;
    do {
        if (value_2 < 0) {
            amount_5 = (float)(((uint64)value_2 >> 1) | value_2 & 1);
            amount_4 = amount_5 + amount_5;
        } else {
            amount_4 = (float)value_2;
        }
        amount_6 = amount_4 + 0.5;
        amount_7 = (float)(amount_2 - amount_4) + -0.5;
        if (amount_2 <= amount_6)
            amount_7 = amount_6 - amount_3;
        value_3 = value_1;
        value_4 = 0;
        do {
            amount_8 = (float)(int)value_4 + 0.5;
            if (amount_2 <= amount_8) {
                amount_9 = 0.0;
                if (amount_8 > amount_3)
                    amount_9 = amount_8 - amount_3;
            } else {
                amount_9 = (float)(amount_2 - (float)(int)value_4) + -0.5;
            }
            if ((amount_6 > amount_3 || amount_2 > amount_6) && amount_9 > 0.0 && amount_7 > 0.0) {
                amount_10 = (float)(amount_9 * amount_9) + (float)(amount_7 * amount_7);
                if (amount_10 > (float)((float)(amount_2 + -1.0) * (float)(amount_2 + -1.0))) {
                    amount_11 = sqrtf(amount_10);
                    vector_1.m128_i32[0] = 0;
                    if (amount_11 >= amount_2 || (vector_1.m128_f32[0] = amount_2 - amount_11, (float)(amount_2 - amount_11) < 1.0)) {
                        vector_1.m128_i32[1] = vector_1.m128_i32[0];
                        vector_1.m128_i32[2] = vector_1.m128_i32[0];
                        vector_1.m128_i32[3] = vector_1.m128_i32[0];
                        *(uint32 *)(arg_1 + (value_3 & 0xFFFFFFFC)) =
                            v_pshufb((Vec128)v_cvttps2dq(v_mulps(
                                         vector_1, v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint32 *)(arg_1 + (value_3 & 0xFFFFFFFC)))))),
                                     (Vec128)0xC080400u)
                                .m128i_u32[0];
                    }
                }
            }
            ++value_4;
            value_3 += 4;
        } while (result != value_4);
        ++value_2;
        value_1 += 4 * result;
    } while (value_2 != result);
    return result;
}

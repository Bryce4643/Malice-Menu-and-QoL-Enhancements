// ============================================================================
//  Sky
//  The sky switch flight: its stages, orbit, sprites and sound.
//
//  In this file:
//    Sky Flight                                   7
//    Effects And Sound                            8
//    Flight Helpers                               7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Sky Flight
// ============================================================================

extern Vec256 ymmword_2D8E8C;
extern Vec256 ymmword_2D8E6C;
extern Vec256 ymmword_2EBA9C;

// Drives the character switch flight through the sky with its camera and song. Careful: this C does not know
// where the original gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
char update_sky_switch_flight(double amount_1) {
    int free_game_memory_mb, value_3, value_6, value_9, value_10, free_game_memory_mb_2, value_16, player_position, value_19, value_20,
        value_21, value_22, value_23, value_24;
    int value_26, free_game_memory_mb_3, value_28, value_29, value_30, value_32, cast_ray_2, value_33, value_36, value_40, value_41,
        station_index, value_55, value_56;
    int value_57, current_sky_flight_variant_2, value_62, value_63, current_sky_flight_variant_3, value_65, value_68, value_70, value_71,
        value_75, value_76, value_80, value_81, value_82;
    int value_89;
    int64 value_1, entity, current_shared_helper_state, value_8, entity_2, value_13, player_switch_state, value_17,
        current_sky_flight_variant, entity_3, value_42, entity_4, value_43, radio_station_list;
    int64 value_45, radio_station_list_2, pointer_checked, radio_station_list_3, station, station_data_2, audio_metadata, value_59, i, j,
        value_64, value_69, value_72, value_73;
    int64 player_switch_state_2, current_sky_flight_heading, radio_station_list_4, value_86, pointer_checked_2, value_87, value_88;
    uint32 value_2, value_7, value_11, value_12, value_14, value_18, value_31, classify_flight_stage_2, value_34, value_35,
        classify_flight_stage_3, fly_data_2, value_37, value_38;
    uint32 value_39, classify_flight_stage_4, value_46, value_50, value_53, value_58, value_60, value_61, interior, vehicle_ped_is,
        value_79;
    int value_4;
    int value_5;
    char is_player_switch_in_progress, is_player_switch_in_progress_2, is_player_switch_in_progress_3, is_load_scene_loaded, value_48,
        value_49, value_54, value_83, free_game_memory_mb_4, is_player_switch_in_progress_4;
    bool value_15, value_27, value_44, value_47, station_data, value_52;
    double current_sky_flight_elapsed_seconds, smootherstep_2, smootherstep_3, amount_5, amount_12, amount_13, amount_14, amount_15;
    uint64 monotonic_time_us, value_74, value_77, value_78, value_85;
    float amount_2, amount_3, amount_4, float_native, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_16, amount_17,
        amount_18;
    int16 value_25, value_84;
    uint8 value_51, value_90;
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_8, vector_9, vector_10;
    Vec128 vector_3, vector_7;
    uint32 value_66, value_67;
    int128 fast_sine_2, fast_sine_3, current_camera_rotation_pitch_roll, fast_sine_4, model_hash, fast_sine_5, wide_1;
    Vec256 vector_11, current_sky_flight_path_start, current_sky_flight_path_end, vector_12;
    Vec256 *pointer_1;
    float *fly_data;
    const char *text;
    char *text_2;
    const char *text_3;
    const char *text_4;
    float *pointer_2;

    // Never set in the original either: leftovers of the registers.
    amount_12 = 0;
    amount_13 = 0;
    amount_15 = 0;
    value_1 = 0;
    if ((*(uint64 *)0x9200000800)) {
        if ((*(uint64 *)0x9200000800) != -64800) {
            value_1 = 0;
            if (*(uint32 *)((*(uint64 *)0x9200000800) + 64800LL) == 827084367)
                value_1 = (*(uint64 *)0x9200000800) + 64800LL;
        }
    }
    value_2 = 33;
    if (sky_int_2eba50 && (uint32)(menu_frame_counter - sky_int_2eba50) <= 0x1D) {
        free_game_memory_mb = 1000;
        value_2 = frame_time_microseconds * (menu_frame_counter - sky_int_2eba50) / 0x3E8u;
    }
    value_3 = int_2e0ccc;
    value_4 = block_2e0cb0;
    sky_int_2eba50 = menu_frame_counter;
    int_2e0cdc = menu_frame_counter;
    value_5 = 1;
    if ((uint32)block_2e0cb0 <= 7) {
        value_6 = 145;
        if (_bittest(&value_6, block_2e0cb0)) {
            value_5 = 0;
            if (value_1) {
                if (AT(uint8, value_1, 20) >= 3u)
                    value_5 = AT(uint8, value_1, 20) < 8u;
            }
        }
    }
    is_flight_overlay_wanted = value_5;
    if (int_2e0ccc | (uint32)block_2e0cb0 | is_menu_in_alternate_style)
        are_sky_textures_ready();
    LOW8(entity) = integrity_block_frame;
    if (value_4 && integrity_block_frame) {
        end_sky_flight();
        if (sky_byte_2e0ce0) {
            call_native_no_result_buffer(NATIVE_STOP_PLAYER_SWITCH, 0, 0);
            sky_byte_2e0ce0 = 0;
        }
        hold_or_release_flight_vehicle(0);
        switch_flight_song(0);
        LOW8(entity) = set_flight_audio_flags(0);
        int_2e0cd4 = 0;
        LOW32(block_2e0cb0) = 0;
        DWORD2(block_2e0cb0) = 0;
        return entity;
    }
    if (value_3 && ((int_2e0ccc = 0, !value_1) || int_2e0cd8 < 0 || AT(uint8, value_1, 20) < 4u ||
                    (LOW8(entity) = AT(uint8, value_1, 20), (uint8)entity >= 8u))) {
        if ((uint32)value_4 <= 7) {
            value_10 = 131;
            if (_bittest(&value_10, value_4)) {
                int_2e0cd0 = value_3;
                LOW32(block_2e0cb0) = 1;
                DWORD2(block_2e0cb0) = 0;
                if (is_sky_data_available()) {
                    get_fly_data(&current_sky_flight_path_start);
                    load_fpv_data();
                }
                if (sky_flight_stage[0] == 5)
                    end_sky_flight();
                free_game_memory_mb = get_free_game_memory_mb();
                write_log_line("sky: the game has %d MB left", free_game_memory_mb);
                if (!sky_flight_stage[0] && !(*(uint64 *)GAME_D05CEC0))
                    set_flight_stage(1);
                value_4 = 1;
            }
        }
    } else if (!value_4) {
        if (value_1) {
            LOW16(entity) = AT(uint16, value_1, 44);
            if ((uint16)entity == 2) {
                LOW8(entity) = AT(uint8, value_1, 20);
                if ((uint8)entity >= 4u) {
                    LOW8(entity) = AT(uint8, value_1, 20);
                    if ((uint8)entity <= 7u) {
                        current_shared_helper_state = shared_helper_state;
                        memset(&current_sky_flight_path_start, 0, 24);
                        if (shared_helper_state) {
                            value_7 = menu_frame_counter - sky_int_2eba7c;
                            LOW32(entity) = scale_by_frame_rate(30);
                            if (value_7 >= (uint32)entity) {
                                LOW8(entity) = menu_frame_counter;
                                sky_int_2eba7c = menu_frame_counter;
                                if (!game_blocking_state_flags) {
                                    LOW8(entity) = integrity_block_frame | teleport_state;
                                    if (!(integrity_block_frame | (uint32)teleport_state) && !(*(uint64 *)GAME_D05CEC0)) {
                                        LOW32(entity) = get_player_position(&current_camera_rotation_pitch_roll, &value_78);
                                        if ((uint32)entity) {
                                            pointer_1 = &vector_12;
                                            if (!get_ped_vehicle(&current_camera_rotation_pitch_roll, &vector_12))
                                                pointer_1 = (Vec256 *)&current_camera_rotation_pitch_roll;
                                            entity = get_entity_from_handle(pointer_1);
                                            value_8 = *(uint64 *)&pointer_1->m256_f32[2];
                                            entity_2 = entity;
                                            *(uint64 *)current_sky_flight_path_start.m256_f32 = *(uint64 *)pointer_1->m256_f32;
                                            *(uint64 *)&current_sky_flight_path_start.m256_f32[2] = value_8;
                                            if (entity) {
                                                LOW8(entity) = call_native_no_result_buffer(NATIVE_IS_ENTITY_IN_WATER,
                                                                                            &current_sky_flight_path_start, 2);
                                                if ((entity & 1) == 0) {
                                                    LOW8(entity) = call_native_no_result_buffer(NATIVE_IS_ENTITY_IN_AIR,
                                                                                                &current_sky_flight_path_start, 2);
                                                    if ((entity & 1) == 0) {
                                                        *(float *)&entity = AS_FLOAT(call_native_no_result_buffer(
                                                            NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND, &current_sky_flight_path_start, 3));
                                                        *(uint64 *)current_sky_flight_path_start.m256_f32 = value_78;
                                                        *(uint64 *)&current_sky_flight_path_start.m256_f32[2] = value_79;
                                                        value_89 = value_79;
                                                        wide_1 = value_78;
                                                        if (*(float *)&entity < 4.0) {
                                                            LOW32(entity) = call_native_no_result_buffer(NATIVE_GET_INTERIOR_AT_COORDS,
                                                                                                         &current_sky_flight_path_start, 2);
                                                            if (!(uint32)entity) {
                                                                value_9 = DWORD1(wide_1);
                                                                *(uint32 *)((char *)0x92C3CLL + current_shared_helper_state) = wide_1;
                                                                AT(uint32, current_shared_helper_state, 601152) = value_9;
                                                                *(uint32 *)((char *)0x92C44LL + current_shared_helper_state) = value_89;
                                                                AT(float, current_shared_helper_state, 601160) = AS(
                                                                    float,
                                                                    atan2_approx(AS(vec_f4, AS_DOUBLE(AT(uint32, entity_2, 80) ^
                                                                                                      0x8000000080000000LL)),
                                                                                 AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, entity_2, 84)))));
                                                                LOW32(entity) = AT(uint32, current_shared_helper_state, 601144) + 1;
                                                                AT(uint32, current_shared_helper_state, 601144) = entity;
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
        }
        return entity;
    }
    if (value_1) {
        value_11 = AT(uint32, value_1, 16);
        value_12 = AT(uint8, value_1, 20);
        value_13 = AT(uint16, value_1, 44);
    } else {
        value_11 = 0;
        value_12 = 0;
        value_13 = 0;
    }
    value_82 = 0;
    value_78 = JOIN64(value_12, value_11);
    value_79 = value_13;
    LOW32(wide_1) = value_2;
    radio_station_list_4 = value_13;
    if (value_1) {
        LOW8(value_13) = AT(uint8, value_1, 344);
        LOW8(free_game_memory_mb) = AT(uint8, value_1, 345);
    } else {
        LOW32(value_13) = 0;
        free_game_memory_mb = 0;
    }
    value_83 = value_13;
    LOW32(value_85) = value_13;
    free_game_memory_mb_4 = free_game_memory_mb;
    value_84 = 0;
    player_switch_state = 0;
    if (shared_helper_state) {
        free_game_memory_mb_2 = 0;
        value_14 = 0;
        if ((uint8)free_game_memory_mb) {
            LOW8(value_14) = AT(uint8, shared_helper_state, 48737);
            free_game_memory_mb_2 = free_game_memory_mb;
            LOW8(value_84) = value_14;
            if (AT(uint8, shared_helper_state, 48736) > (uint8)free_game_memory_mb)
                LOW8(free_game_memory_mb_2) = AT(uint8, shared_helper_state, 48736);
            HIGH8(value_84) = free_game_memory_mb_2;
        }
    } else {
        free_game_memory_mb_2 = 0;
        value_14 = 0;
    }
    value_77 = JOIN64(free_game_memory_mb_2, value_14);
    HIGH32(value_85) = free_game_memory_mb;
    LOW32(pointer_checked_2) = value_11;
    if (!sky_byte_2e0ce0) {
        is_player_switch_in_progress = 0;
    LABEL_71:
        is_player_switch_in_progress_2 = is_player_switch_in_progress;
        is_player_switch_in_progress = 1;
        value_15 = HIGH32(sky_long_2e0cc0) >= 0x15F;
        goto LABEL_72;
    }
    is_player_switch_in_progress = 0;
    player_switch_state = call_native_no_result_buffer(NATIVE_GET_PLAYER_SWITCH_STATE, 0, 0);
    if (!sky_byte_2e0ce0)
        goto LABEL_71;
    is_player_switch_in_progress = call_native_no_result_buffer(NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS, 0, 0) & 1;
    if (!sky_byte_2e0ce0)
        goto LABEL_71;
    is_player_switch_in_progress_2 = is_player_switch_in_progress;
    value_15 = (int)player_switch_state >= 8 || HIGH32(sky_long_2e0cc0) >= 0x1771;
LABEL_72:
    value_16 = value_15;
    player_switch_state_2 = player_switch_state;
    value_80 = value_15;
    value_90 = is_player_switch_in_progress_2 ^ 1;
    value_81 = (uint8)is_player_switch_in_progress_2 ^ 1;
    if (!is_player_switch_in_progress && !sky_byte_2e0ce2) {
        sky_byte_2e0ce0 = 0;
        value_80 = 1;
        value_16 = 1;
    }
    LOW32(value_17) = 0;
    value_76 = value_12;
    is_player_switch_in_progress_4 = is_player_switch_in_progress_2;
    value_89 = value_16;
    if (value_4 < 2) {
        LOW32(fly_data) = 0;
    } else {
        LOW32(fly_data) = 0;
        if (SDWORD1(block_2e0cb0) >= 14)
            LOW8(fly_data) = (uint32)classify_flight_stage(&value_78) == 4 || sky_int_2e0cc8 != 0;
    }
    current_sky_flight_elapsed_seconds = 0.0;
    value_18 = frame_time_microseconds * (menu_frame_counter - sky_stage_start_frame);
    memset(&vector_12, 0, sizeof(vector_12));
    if (!sky_flight_stage[0])
        goto LABEL_179;
    LOW32(value_87) = frame_time_microseconds * (menu_frame_counter - sky_stage_start_frame) / 0x3E8u;
    player_position = get_player_position(&model_hash, &value_86);
    if (player_position || sky_flight_stage[0] < 2) {
        if (!is_game_clock_overridden)
            goto LABEL_104;
        smootherstep_2 = 0.0;
        *(double *)current_sky_flight_path_start.m256_f32 = (double)(sky_int_2d88c4 + 60 * sky_int_2d88c0);
        if (sky_flight_stage[0] == 5)
            smootherstep_2 =
                AS(double, smootherstep(AS(vec_f4, (float)((float)((float)((float)(uint32)(menu_frame_counter - sky_stage_start_frame) *
                                                                           (float)(uint32)frame_time_microseconds) /
                                                                   1000000.0) /
                                                           3.5999999) +
                                                       -0.1)));
        if ((player_state_flags & 1) != 0) {
            LOW32(value_88) = LOW32(smootherstep_2);
            monotonic_time_us = get_monotonic_time_us();
            get_synced_clock_minutes(monotonic_time_us, (double *)current_sky_flight_path_start.m256_f32);
            *(uint64 *)&smootherstep_2 = (uint32)value_88;
        }
        if (sky_flight_target_status && *(float *)&sky_flight_elapsed_seconds >= *(float *)&sky_flight_descent_time) {
            value_20 = (int)*(double *)current_sky_flight_path_start.m256_f32 % 1440;
            amount_2 = ymmword_2D8E8C.m256_f32[2];
        } else {
            amount_2 = ymmword_2D8E8C.m256_f32[2];
            value_19 = 1360;
            if (ymmword_2D8E8C.m256_f32[2] <= 0.0)
                goto LABEL_95;
            LOW32(value_88) = LOW32(smootherstep_2);
            amount_18 = ymmword_2D8E8C.m256_f32[2];
            smootherstep_3 = AS(
                double,
                smootherstep(AS(
                    vec_f4, (float)((float)(*(float *)&sky_flight_elapsed_seconds - *(float *)&sky_flight_descent_time) + 14.0) / 10.0)));
            amount_2 = amount_18;
            *(uint64 *)&smootherstep_2 = (uint32)value_88;
            value_20 = ((int)(float)((float)(*(float *)&smootherstep_3 * 800.0) + 0.5) + 1360) % 1440;
        }
        value_19 = value_20;
    LABEL_95:
        value_21 = 960;
        value_22 = ((int)*(double *)current_sky_flight_path_start.m256_f32 - value_19 + 2880) % 1440;
        if (amount_2 > 0.0)
            value_21 = 720;
        value_23 = value_22 - 1440;
        if (value_22 <= value_21)
            value_23 = ((int)*(double *)current_sky_flight_path_start.m256_f32 - value_19 + 2880) % 1440;
        HIGH32(current_sky_flight_elapsed_seconds) = HIGH32(smootherstep_2);
        *(float *)&current_sky_flight_elapsed_seconds = *(float *)&smootherstep_2 * (float)value_23;
        value_24 = ((int)*(float *)&current_sky_flight_elapsed_seconds + value_19 + 1440) % 1440;
        value_25 = (int16)value_24 % 60;
        if ((*(uint64 *)GAME_E0EC6E0) == (int16)((int16)value_24 / 60)) {
            value_26 = value_25;
            if ((*(uint64 *)GAME_E0EC6E4) == value_25) {
            LABEL_104:
                if (is_load_stage_reached()) {
                    *(uint128 *)vector_12.m256_f32 = LOW32(ymmword_2D8E6C.m256_f32[5]) ^ 0x80000000;
                    call_native_no_result_buffer(NATIVE_CUT_GAMEPLAY_CAM_TO_RELATIVE_HEADING_AND_PITCH, &vector_12, 2);
                }
                LOW32(value_17) = 2;
                switch (sky_flight_stage[0]) {
                case 1:
                    LOW8(fly_data) = (player_position == 0) | (uint8)fly_data ^ 1;
                    if ((uint8)fly_data)
                        goto LABEL_178;
                    if (is_sky_data_available()) {
                        free_game_memory_mb_3 = get_free_game_memory_mb();
                        sky_byte_2d889e = free_game_memory_mb_3 < 40;
                        if (free_game_memory_mb_3 >= 40) {
                            if (value_18 >= 0x2625DE8)
                                goto LABEL_168;
                            goto LABEL_171;
                        }
                    } else {
                        sky_byte_2d889e = 1;
                    }
                    if (!set_flight_target((float *)&value_86)) {
                    LABEL_168:
                        end_sky_flight();
                        LOW32(value_17) = 0;
                        goto LABEL_179;
                    }
                    if (sky_byte_2d889e) {
                    LABEL_167:
                        value_70 = 3;
                        goto LABEL_176;
                    }
                LABEL_171:
                    if (get_fly_data(&value_75) && load_fpv_data()) {
                        value_33 = 3 - (sky_byte_2d889e == 0);
                    LABEL_177:
                        set_flight_stage(value_33);
                    }
                    goto LABEL_178;
                case 2:
                    if (value_18 < 0xAAE60)
                        goto LABEL_178;
                    if (sky_byte_2e0ce0) {
                        call_native_no_result_buffer(NATIVE_STOP_PLAYER_SWITCH, 0, 0);
                        sky_byte_2e0ce0 = 0;
                    }
                    goto LABEL_167;
                case 3:
                    if (!sky_byte_2d889e) {
                        is_player_switch_in_progress_3 = call_native_no_result_buffer(NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS, 0, 0);
                        LOW8(value_29) = 1;
                        if ((is_player_switch_in_progress_3 & 1) == 0)
                            value_29 = (uint8)(game_blocking_state_flags & 0x10) >> 4;
                        if (((value_18 < 0x2DC6C0) & (uint8)value_29) != 0)
                            goto LABEL_178;
                    }
                    value_30 = sky_int_2d88b8;
                    if (!sky_int_2d88b8)
                        value_30 = menu_frame_counter | 1;
                    sky_int_2d88b8 = value_30;
                    if ((uint32)(frame_time_microseconds * (menu_frame_counter - value_30)) < 0x3F7A0)
                        goto LABEL_178;
                    sky_int_2e0d00 = 0;
                    sky_long_2e0cf8 = 0;
                    hold_or_release_flight_vehicle(0);
                    if (get_ped_vehicle(&model_hash, &value_74)) {
                        if (value_18 >= 0x4C4F28) {
                            LOW32(value_17) = 0;
                            write_log_line("sky: no flight, he does not leave his seat", current_sky_flight_elapsed_seconds);
                            goto LABEL_152;
                        }
                        if ((menu_frame_counter & 7) == 0) {
                            *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)value_86;
                            set_entity_position(&model_hash, *(float *)&value_86, *((float *)&value_86 + 1), amount_17 + 1.5, 1000000000.0);
                        }
                        goto LABEL_178;
                    }
                    sky_int_2d8ebc = LOW32(amount_17);
                    sky_long_2d8eb4 = value_86;
                    if (sky_byte_2d889e)
                        goto LABEL_175;
                    fly_data = (float *)get_fly_data(&value_75);
                    value_58 = 0;
                    amount_10 = *(float *)&value_75;
                    if (fly_data) {
                        value_59 = value_75 & (uint32) ~(value_75 >> 31);
                        for (i = 0; 24LL * (value_75 & (uint32) ~(value_75 >> 31)) != i; i += 24) {
                            if (*(uint16 *)((char *)fly_data + i) != 1 ||
                                (value_60 = *(uint16 *)((char *)fly_data + i + 2), value_58 >= value_60))
                                value_60 = value_58;
                            value_58 = value_60;
                        }
                        if (value_58) {
                            amount_18 = *(float *)&value_75;
                            if (sky_flight_variant <= 0 || sky_flight_variant > (int)value_58) {
                                i = find_shared_marker_block();
                                value_61 = 0;
                                if (i && AT(uint16, i, 28))
                                    value_61 = AT(uint16, i, 28) - 1;
                                sky_flight_variant = value_61 % value_58 + 1;
                            }
                            current_sky_flight_variant_2 = sky_flight_variant;
                            vector_3 = v_pbroadcastb((Vec128)0xFFu);
                            value_62 = 0;
                            value_63 = 0;
                            value_87 = 0;
                            value_88 = 0;
                            *(uint128 *)&ymmword_2D8E6C.m256_f32[5] = sky_block_242550;
                            *(uint64 *)&ymmword_2D8E8C.m256_f32[1] = 1108869120;
                            while (value_62 != 2) {
                                current_sky_flight_variant_3 = current_sky_flight_variant_2;
                                pointer_2 = fly_data + 1;
                                if (!value_62)
                                    current_sky_flight_variant_3 = 0;
                                for (j = 0; j != value_59; ++j) {
                                    value_64 = i;
                                    i = (int64)&fly_data[6 * j];
                                    switch (*(uint16 *)i) {
                                    case 0:
                                        i = AT(uint16, i, 2);
                                        if (current_sky_flight_variant_3 == (uint32)i && value_63 <= 71) {
                                            for (i = 60; i != 80; i += 4) {
                                                *(int *)((char *)&sky_flight_stage[5 * value_63] + i) =
                                                    *(uint32 *)((char *)pointer_2 + i - 60);
                                                value_65 = i == 76;
                                                value_63 += value_65;
                                            }
                                        }
                                        break;
                                    case 1:
                                        if (!value_62 && current_sky_flight_variant_2 == AT(uint16, i, 2)) {
                                            *(Vec128 *)ymmword_2D8E6C.m256_f32 = v_mulps((Vec128)sky_block_241a80, AT(Vec128, i, 4));
                                            ymmword_2D8E6C.m256_f32[4] = AT(float, i, 20);
                                            i = 1;
                                            value_87 = 1;
                                        }
                                        break;
                                    case 2:
                                        if (current_sky_flight_variant_2 == AT(uint16, i, 2)) {
                                            ymmword_2D8E6C.m256_f32[5] = 0.017453292 * AT(float, i, 4);
                                            vector_4 = AT(Vec128, i, 8);
                                            value_66 = v_cmpltss(vector_4, (Vec128)0LL).m128_u32[0];
                                            vector_5 = v_cmpltps((Vec128)sky_block_240c60, vector_4);
                                            vector_4.m128_i32[0] = -1082130432;
                                            value_67 = value_66;
                                            vector_6 = vector_5;
                                            vector_6.m128_i32[0] = value_67;
                                            vector_7 = vector_3;
                                            vector_7.m128i_i32[3] = AT(float, i, 20) < 90.0;
                                            *(Vec128 *)&ymmword_2D8E6C.m256_f32[6] =
                                                v_blendvps((Vec128)sky_block_241b50, vector_4,
                                                           (Vec128)v_pslld((Vec128)(*(uint128 *)&vector_7 & *(uint128 *)&vector_6), 31));
                                        }
                                        break;
                                    case 3:
                                        i = AT(uint16, i, 2);
                                        if (current_sky_flight_variant_2 == (uint32)i) {
                                            i = (int64)&fly_data[6 * j + 1];
                                            value_88 = i;
                                        }
                                        break;
                                    default:
                                        i = value_64;
                                        break;
                                    }
                                    pointer_2 += 6;
                                }
                                ++value_62;
                            }
                            fly_data = (float *)value_88;
                            if (value_88) {
                                fast_sine_2 = 0x3FC90FDAu;
                                LOW32(fast_sine_5) = AT(uint32, value_88, 12);
                                amount_11 = *(float *)&fast_sine_5;
                                *(double *)&fast_sine_2 =
                                    ((float (*)())fast_sine)((float)(amount_11 * 0.017453292) + 1.5707963, amount_11, 0.0078125,
                                                             AS_DOUBLE(1119092736), *(double *)vector_3.m128i_i64, AS_DOUBLE(3212836864LL));
                                fast_sine_4 = fast_sine_2;
                                fast_sine_3 = (uint32)fast_sine_5;
                                *(double *)&fast_sine_3 = ((float (*)())fast_sine)(*(float *)&fast_sine_5 * 0.017453292, amount_11,
                                                                                   0.0078125, AS_DOUBLE(1119092736), amount_12, amount_13);
                                fast_sine_5 = fast_sine_3;
                                ymmword_2D8E8C.m256_f32[2] = 1.0;
                                ymmword_2D8E8C.m256_f32[3] = 0.017453292 * *fly_data;
                                ymmword_2D8E6C.m256_f32[7] = fly_data[1];
                                ymmword_2D8E8C.m256_f32[4] = fly_data[2];
                                compute_orbit_offset(current_sky_flight_path_start.m256_f32, ymmword_2D8E8C.m256_f32[3],
                                                     ymmword_2D8E6C.m256_f32[7], ymmword_2D8E8C.m256_f32[4]);
                                amount_14 = *(double *)&fast_sine_5;
                                vector_8.m128_i32[0] = fast_sine_4;
                                vector_8.m128_i32[1] = fast_sine_4;
                                vector_8.m128_i32[2] = fast_sine_4;
                                vector_8.m128_i32[3] = fast_sine_4;
                                vector_9 = v_shufps((Vec128) * (uint64 *)current_sky_flight_path_start.m256_f32,
                                                    (Vec128) * (uint64 *)current_sky_flight_path_start.m256_f32, 225);
                                LOW32(fast_sine_3) = fast_sine_5;
                                DWORD1(fast_sine_3) = fast_sine_5 ^ 0x80000000;
                                vector_10 = v_fmadd213ps(vector_8, (Vec128) * (uint64 *)current_sky_flight_path_start.m256_f32,
                                                         v_mulps((Vec128)(uint64)fast_sine_3, vector_9));
                                *(uint64 *)&ymmword_2D8E8C.m256_f32[5] =
                                    v_subps((Vec128) * (uint64 *)current_sky_flight_path_start.m256_f32, vector_10).m128_u64[0];
                                *(float *)&fast_sine_4 = fly_data[1];
                                *(float *)&fast_sine_5 = fly_data[2];
                                *(double *)&fast_sine_3 = ((float (*)())fast_sine)(
                                    0.017453292 * fly_data[4], current_sky_flight_path_start.m256_f32[0], amount_14,
                                    *(double *)vector_10.m128_u64, *(double *)vector_9.m128_u64, amount_15);
                                ymmword_2D8E8C.m256_f32[7] =
                                    (float)(*(float *)&fast_sine_3 * *(float *)&fast_sine_4) + *(float *)&fast_sine_5;
                            }
                            *(uint64 *)&current_sky_flight_elapsed_seconds = LOW32(ymmword_2D8E6C.m256_f32[3]);
                            amount_10 = amount_18;
                            value_68 = 0;
                            if ((uint32)value_87 != 0 && value_63 >= 8)
                                value_68 = value_63;
                            sky_flight_heading = LOW32(ymmword_2D8E6C.m256_f32[3]);
                            sky_camera_path_index = value_68;
                            if ((uint32)value_87 != 0 && value_63 >= 8) {
                                current_sky_flight_heading = sky_flight_heading;
                                current_sky_flight_path_end = sky_flight_path_end;
                                current_sky_flight_path_start = sky_flight_path_start;
                                sky_flight_target_status = set_flight_target(current_sky_flight_path_start.m256_f32);
                                if (sky_flight_target_status) {
                                    *(uint128 *)&ymmword_2D8E6C.m256_f32[6] = sky_block_241b50;
                                    *(float *)&sky_flight_heading = current_sky_flight_path_start.m256_f32[3];
                                    HIGH32(sky_flight_heading) = 1065353216;
                                } else {
                                    sky_flight_heading = current_sky_flight_heading;
                                    sky_flight_path_end = current_sky_flight_path_end;
                                    sky_flight_path_start = current_sky_flight_path_start;
                                }
                                sky_flight_descent_time = get_flight_stage_weight(sky_camera_path_index);
                                value_69 = 0;
                                *(float *)&sky_flight_end_time = (float)(*(float *)&sky_flight_descent_time + 3.5999999) + 7.5999999;
                                sky_flight_elapsed_seconds = 0;
                                is_sky_camera_updating = 0;
                                while (value_69 != 3) {
                                    sky_flight_stage[value_69 + 12] = *(uint32 *)(4 * value_69 + GAME_E0EC6E0);
                                    ++value_69;
                                }
                                is_game_clock_overridden = 1;
                                vehicle_ped_is = get_vehicle_ped_is_in(&model_hash);
                                if (vehicle_ped_is != -1569615261 && vehicle_ped_is && vehicle_ped_is != 1435859023 &&
                                    !is_long_gun_weapon(vehicle_ped_is)) {
                                    current_camera_rotation_pitch_roll = model_hash;
                                    vector_11 = block_2451c0;
                                    value_72 = 1;
                                    value_73 = 0;
                                    call_native_no_result_buffer(NATIVE_SET_CURRENT_PED_WEAPON, &current_camera_rotation_pitch_roll, 8);
                                }
                            LABEL_175:
                                *(uint64 *)&amount_5 = LOW32(ymmword_2D8E6C.m256_f32[2]);
                                *(uint64 *)&current_sky_flight_elapsed_seconds = LOW32(ymmword_2D8E6C.m256_f32[0]);
                                *(float *)&amount_5 = ymmword_2D8E6C.m256_f32[2] + 1.0;
                                teleport_player_to_coords(AS_DOUBLE((uint64)LOW32(ymmword_2D8E6C.m256_f32[0])),
                                                          AS_DOUBLE((uint64)LOW32(ymmword_2D8E6C.m256_f32[1])), amount_5,
                                                          AS_DOUBLE((uint64)LOW32(ymmword_2D8E6C.m256_f32[3])));
                                value_70 = 4;
                                goto LABEL_176;
                            }
                        LABEL_398:
                            LOW32(value_17) = 0;
                            write_log_line("sky: no flight (%d rows, end %d)", LOW32(amount_10), sky_flight_variant);
                        LABEL_152:
                            end_sky_flight();
                            goto LABEL_179;
                        }
                    } else {
                        amount_10 = 0.0;
                    }
                    sky_camera_path_index = 0;
                    goto LABEL_398;
                case 4:
                    if ((uint32)teleport_state)
                        goto LABEL_178;
                    current_sky_flight_elapsed_seconds = *(double *)ymmword_2D8E6C.m256_f32;
                    if ((float)((float)((float)(*(float *)&value_86 - ymmword_2D8E6C.m256_f32[0]) *
                                        (float)(*(float *)&value_86 - ymmword_2D8E6C.m256_f32[0])) +
                                (float)((float)(*((float *)&value_86 + 1) - ymmword_2D8E6C.m256_f32[1]) *
                                        (float)(*((float *)&value_86 + 1) - ymmword_2D8E6C.m256_f32[1]))) > 625.0 ||
                        (float)(ymmword_2D8E6C.m256_f32[2] + -3.0) > amount_17) {
                        current_sky_flight_variant = (uint32)sky_flight_variant;
                        text = "sky: no flight, he is not at end %d";
                        goto LABEL_151;
                    }
                    if (value_18 < 0x61A80)
                        goto LABEL_178;
                    sky_int_2d88b8 = 0;
                    if (!sky_byte_2d889e) {
                        *(uint64 *)vector_12.m256_f32 = *(uint64 *)ymmword_2D8E6C.m256_f32;
                        vector_12.m256_f32[2] = ymmword_2D8E6C.m256_f32[2] + 1.0;
                        vector_12.m256_f32[3] = 0.0;
                        interior = call_native_no_result_buffer(NATIVE_GET_INTERIOR_AT_COORDS, &vector_12, 2);
                        sky_int_2d88b4 = interior;
                        if (interior) {
                            *(uint64 *)vector_12.m256_f32 = interior;
                            call_native_no_result_buffer(NATIVE_PIN_INTERIOR_IN_MEMORY, &vector_12, 1);
                        }
                        camera_first_view_state = 0;
                        camera_second_view_state = 0;
                        camera_third_view_state = 0;
                        is_spooner_camera_active = 0;
                        is_custom_camera_view_active = 1;
                        value_70 = 6;
                        goto LABEL_176;
                    }
                    LOW32(value_17) = 0;
                    write_log_line("sky: put where he was last, at %d %d, after %u ms", (int)ymmword_2D8E6C.m256_f32[0],
                                   (int)ymmword_2D8E6C.m256_f32[1], value_87);
                    hold_or_release_flight_vehicle(1);
                    value_57 = 0;
                LABEL_386:
                    set_flight_stage(value_57);
                    goto LABEL_179;
                case 5:
                    LOW32(value_17) = 3;
                    if (value_18 < 0x401A28)
                        goto LABEL_179;
                    goto LABEL_152;
                case 6:
                    if (camera_view_mode == 5 && camera_view_setup_step >= 4) {
                        *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_int_2d88e8;
                        is_camera_focus_moved = 0;
                        *(uint64 *)vector_12.m256_f32 = sky_long_2d88e0;
                        *(uint128 *)&vector_12.m256_f32[2] = (uint32)sky_int_2d88e8;
                        *(uint64 *)&vector_12.m256_f32[6] = 1;
                        call_native_no_result_buffer(NATIVE_LOAD_SCENE_START_SPHERE, &vector_12, 4);
                        value_70 = 7;
                        goto LABEL_176;
                    }
                    if (is_custom_camera_view_active != 0 && value_18 < 0x5B9168)
                        goto LABEL_178;
                    current_sky_flight_variant = (uint32)is_custom_camera_view_active;
                    text = "sky: no flight, the camera did not come (%d)";
                LABEL_151:
                    LOW32(value_17) = 0;
                    write_log_line(text, current_sky_flight_variant, 3);
                    goto LABEL_152;
                case 7:
                    if (value_18 < 0x16E748)
                        goto LABEL_178;
                    if (is_in_first_person_view()) {
                        if (value_18 < 0x5B9168)
                            goto LABEL_178;
                    } else if (!(call_native_no_result_buffer(NATIVE_IS_LOAD_SCENE_LOADED, 0, 0) & 1 | (value_18 >= 0x5B9168))) {
                        goto LABEL_178;
                    }
                    write_log_line("sky: the start of the flight is in after %u ms (end %d, %d s, room %x)", value_87, sky_flight_variant,
                                   (int)*(float *)&sky_flight_end_time, sky_int_2d88b4);
                    call_native_no_result_buffer(NATIVE_LOAD_SCENE_STOP, 0, 0);
                    value_70 = 8;
                LABEL_176:
                    value_33 = value_70;
                    goto LABEL_177;
                case 8:
                    if (value_4 == 5) {
                        set_flight_stage(9);
                        value_28 = wide_1;
                    } else {
                        value_28 = wide_1;
                        if (!is_custom_camera_view_active)
                            end_sky_flight();
                    }
                    LOW32(value_17) = 2 * (sky_flight_stage[0] != 0);
                    goto LABEL_180;
                case 9:
                    *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_flight_elapsed_seconds;
                    amount_3 = *(float *)&sky_flight_descent_time;
                    if (sky_flight_target_status) {
                        amount_3 = *(float *)&sky_flight_descent_time + 99.0;
                        amount_4 = 0.0;
                    } else {
                        amount_4 = ymmword_2D8E6C.m256_f32[4];
                    }
                    *(float *)&current_sky_flight_elapsed_seconds =
                        combine_two_pulses(AS_DOUBLE(sky_flight_elapsed_seconds), amount_3, amount_4);
                    set_screen_effect_strength(*(float *)&current_sky_flight_elapsed_seconds);
                    if (sky_flight_target_status == 1 &&
                        (*(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_flight_elapsed_seconds,
                         *(float *)&sky_flight_elapsed_seconds >= *(float *)&sky_flight_descent_time)) {
                        *(uint64 *)&current_sky_flight_elapsed_seconds = LOW32(ymmword_2D8E6C.m256_f32[2]);
                        *(float *)&current_sky_flight_elapsed_seconds = ymmword_2D8E6C.m256_f32[2] + 1.0;
                        *(uint64 *)vector_12.m256_f32 = *(uint64 *)ymmword_2D8E6C.m256_f32;
                        vector_12.m256_f32[2] = ymmword_2D8E6C.m256_f32[2] + 1.0;
                        vector_12.m256_f32[3] = 0.0;
                        *(uint64 *)&vector_12.m256_f32[4] = 1114636288;
                        *(uint64 *)&vector_12.m256_f32[6] = 1;
                        call_native_no_result_buffer(NATIVE_LOAD_SCENE_START_SPHERE, &vector_12, 4);
                        sky_flight_target_status = 2;
                        sky_int_2d88a0 = menu_frame_counter;
                    } else if (sky_flight_target_status == 2) {
                        value_31 = frame_time_microseconds * (menu_frame_counter - sky_int_2d88a0);
                        LOW32(value_88) = value_31 / 0x3E8;
                        if (value_31 >= 0xDBF88) {
                            is_load_scene_loaded = call_native_no_result_buffer(NATIVE_IS_LOAD_SCENE_LOADED, 0, 0);
                            if (value_31 > 0x5B9167 || (is_load_scene_loaded & 1) != 0) {
                                value_32 = 0;
                                value_87 = 0;
                                *(uint64 *)&current_camera_rotation_pitch_roll = camera_rotation_pitch_roll;
                                *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)camera_rotation_yaw;
                                *(float *)&current_sky_flight_elapsed_seconds = *(float *)&camera_rotation_yaw + 0.5;
                                *((float *)&current_camera_rotation_pitch_roll + 2) = *(float *)&camera_rotation_yaw + 0.5;
                                while (value_32 != 4) {
                                    compute_orbit_offset((float *)&value_74, (float)value_32 * 0.80000001,
                                                         sky_data_242ad8[(uint32)value_32 < 2], 0.56);
                                    value_74 = v_addps((Vec128)(uint64)camera_rotation_pitch_roll, (Vec128)value_74).m128_u64[0];
                                    *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)camera_rotation_yaw;
                                    *(float *)&current_sky_flight_elapsed_seconds = *(float *)&camera_rotation_yaw + amount_16;
                                    amount_16 = *(float *)&camera_rotation_yaw + amount_16;
                                    cast_ray_2 = cast_ray((int)&current_camera_rotation_pitch_roll, (int)&value_74, 17, (int)&model_hash,
                                                          (int)&current_sky_flight_path_start, 0);
                                    ++value_32;
                                    value_87 = cast_ray_2 | (uint32)value_87;
                                }
                                if ((uint32)value_87) {
                                    *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_flight_end_time;
                                    text_4 = ", a wall there";
                                    *(float *)&current_sky_flight_elapsed_seconds = *(float *)&sky_flight_end_time + -1.0;
                                    *(float *)&sky_flight_elapsed_seconds = *(float *)&sky_flight_end_time + -1.0;
                                } else {
                                    text_4 = data_265828;
                                }
                                LOW32(fly_data) = value_88;
                                call_native_no_result_buffer(NATIVE_LOAD_SCENE_STOP, 0, 0);
                                sky_flight_target_status = 3;
                                write_log_line("sky: the film cuts to where he was last, %d %d, after %u ms%s",
                                               (int)ymmword_2D8E6C.m256_f32[0], (int)ymmword_2D8E6C.m256_f32[1], (uint32)fly_data, text_4);
                            }
                        }
                    }
                    if (is_sky_camera_updating || is_custom_camera_view_active == 0 || value_18 >= 0x55D4E68)
                        goto LABEL_385;
                    if (value_18 < 0x2DCAA8)
                        goto LABEL_179;
                    *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_flight_elapsed_seconds;
                    value_28 = wide_1;
                    if (*(float *)&sky_flight_elapsed_seconds != 0.0 || is_game_input_blocked)
                        goto LABEL_180;
                    if (is_in_first_person_view())
                        goto LABEL_179;
                LABEL_385:
                    *(uint64 *)&current_sky_flight_elapsed_seconds = (uint32)sky_flight_elapsed_seconds;
                    *(float *)&current_sky_flight_elapsed_seconds = *(float *)&sky_flight_elapsed_seconds * 1000.0;
                    write_log_line("sky: the flight is over (%d ms, camera %d)",
                                   (int)(float)(*(float *)&sky_flight_elapsed_seconds * 1000.0), is_custom_camera_view_active);
                    is_custom_camera_view_active = 0;
                    ++game_native_call_count;
                    value_57 = 10;
                    goto LABEL_386;
                case 0xA:
                    value_27 = value_18 < 0xF4240;
                    value_28 = wide_1;
                    if (!value_27 || camera_view_mode != 5) {
                        LOW32(value_17) = 3;
                        if (is_sky_camera_updating != 0 && shared_helper_state != 0)
                            AT(uint8, shared_helper_state, 601143) = 1;
                        current_sky_flight_elapsed_seconds = 0.0;
                        set_screen_effect_strength(0.0);
                        set_flight_stage(5);
                    }
                    goto LABEL_180;
                default:
                    goto LABEL_178;
                }
            }
        } else {
            value_26 = (int16)value_24 % 60;
        }
        (*(uint64 *)GAME_E0EC6E0) = (int16)value_24 / 60;
        (*(uint64 *)GAME_E0EC6E4) = value_26;
        goto LABEL_104;
    }
    if (value_18 >= 0x2DCAA8)
        end_sky_flight();
LABEL_178:
    value_17 = sky_flight_stage[0] != 0;
LABEL_179:
    value_28 = wide_1;
LABEL_180:
    value_82 = value_17;
    classify_flight_stage_2 = classify_flight_stage(&value_78);
    value_34 = value_28 + DWORD2(block_2e0cb0);
    DWORD2(block_2e0cb0) += value_28;
    value_35 = value_28 + HIGH32(block_2e0cb0);
    HIGH32(block_2e0cb0) += value_28;
    HIGH32(sky_long_2e0cc0) += value_28;
    value_36 = block_2e0cb0;
    fly_data_2 = (uint32)fly_data;
    classify_flight_stage_3 = classify_flight_stage_2;
    switch ((int)block_2e0cb0) {
    case 1:
        if ((uint32)pointer_checked_2 == 1 || classify_flight_stage_2 != 0) {
            *(uint64 *)&current_sky_flight_elapsed_seconds = 2;
            sky_int_2e0cc8 = 0;
            sky_long_2e0cc0 = 0;
            block_2e0cb0 = 2u;
            goto LABEL_231;
        }
        if (value_34 >= 0x7D1)
            goto LABEL_210;
        value_71 = 1;
        goto LABEL_232;
    case 2:
        value_36 = 4;
        if ((uint32)radio_station_list_4 > 2 || (value_39 = 0, (uint32)pointer_checked_2 != 1 && classify_flight_stage_3 == 0))
            value_39 = sky_long_2e0cc0 + value_28;
        LOW32(sky_long_2e0cc0) = value_39;
        if (value_34 >= 0xEA61 || value_39 >= 0x12D)
            goto LABEL_200;
        value_40 = DWORD1(block_2e0cb0);
        if (!value_89)
            goto LABEL_227;
        LOW32(wide_1) = DWORD1(block_2e0cb0);
        value_41 = sky_int_2e0cc8 | (classify_flight_stage_3 == 2 && value_35 >= 0x2329);
        sky_int_2e0cc8 = value_41;
        if (value_35 < (uint32)get_varied_delay_ms(SDWORD1(block_2e0cb0))) {
            value_40 = wide_1;
            goto LABEL_228;
        }
        value_40 = wide_1;
        if (classify_flight_stage_3 <= sky_data_277e10[(int)wide_1] && (value_41 == 0 || classify_flight_stage_3 != 2))
            goto LABEL_228;
        if (value_35 > 0x2327) {
            if ((uint32)wide_1 != 16)
                goto LABEL_226;
        } else {
            if ((uint32)wide_1 == 11) {
            LABEL_219:
                if ((uint8)value_85 < BYTE4(value_85))
                    goto LABEL_231;
                goto LABEL_226;
            }
            if ((uint32)wide_1 != 16) {
                if ((uint32)wide_1 != 13)
                    goto LABEL_226;
                value_85 = value_77;
                goto LABEL_219;
            }
        }
        if ((uint32)value_17 == 1 && value_35 < 0x61A8)
            goto LABEL_231;
    LABEL_226:
        value_40 = wide_1 + 1;
        DWORD1(block_2e0cb0) = wide_1 + 1;
    LABEL_227:
        HIGH32(block_2e0cb0) = 0;
    LABEL_228:
        if (value_40 == 17) {
            LOW32(block_2e0cb0) = 3;
            DWORD2(block_2e0cb0) = 0;
            goto LABEL_230;
        }
    LABEL_231:
        value_71 = 2;
        goto LABEL_232;
    case 3:
        value_37 = sky_long_2e0cc0 + value_28;
        value_38 = 0;
        if (classify_flight_stage_2 < 2 * (uint32)(sky_int_2e0cc8 == 0) + 2)
            value_38 = value_37;
        LOW32(sky_long_2e0cc0) = value_38;
        if (value_38 >= 0x5DD) {
            value_36 = 4;
        LABEL_200:
            LOW32(block_2e0cb0) = 4;
            goto LABEL_201;
        }
        if (value_34 >= 0x835) {
            value_36 = ((uint32)value_17 != 2) + 5;
            LOW32(block_2e0cb0) = value_36;
        LABEL_201:
            DWORD2(block_2e0cb0) = 0;
            goto LABEL_233;
        }
    LABEL_230:
        value_71 = 3;
    LABEL_232:
        value_36 = value_71;
    LABEL_233:
        classify_flight_stage_4 = value_36;
        if (value_36 != value_4)
            write_log_line("sky: stage %d -> %d, line %d, res %d state %d world %d, camera %d", value_4, value_36, DWORD1(block_2e0cb0),
                           pointer_checked_2, value_76, radio_station_list_4, player_switch_state_2);
        if (value_4 == 1 && value_36 == 2) {
            switch_flight_song(1);
            hold_or_release_flight_vehicle(1);
            set_flight_audio_flags(1);
            *(uint64 *)vector_12.m256_f32 = &sky_long_2eba90;
            if ((uint32)get_player_position((int128 *)&current_sky_flight_path_start, &current_camera_rotation_pitch_roll) &&
                (entity_3 = get_entity_from_handle(&current_sky_flight_path_start)) != 0)
                value_42 = AT(uint64, entity_3, 32);
            else
                value_42 = 0;
            sky_byte_2e0ce2 = 0;
            sky_byte_2e0ce0 = 0;
            if (!(uint32)is_valid_pointer(value_42) || camera_view_mode | game_blocking_state_flags || integrity_block_frame) {
                write_log_line("sky: no switch (guard %x, camera of ours %d)", game_blocking_state_flags, camera_view_mode);
            } else {
                current_sky_flight_elapsed_seconds = 0.0;
                *(uint128 *)&ymmword_2EBA9C.m256_f32[7] = 0u;
                *(uint128 *)ymmword_2EBA9C.m256_f32 = 0u;
                *(uint128 *)&ymmword_2EBA9C.m256_f32[4] = 0u;
                sky_int_2eba98 = DWORD2(current_camera_rotation_pitch_roll);
                sky_long_2eba90 = current_camera_rotation_pitch_roll;
                *(uint64 *)&ymmword_2EBA9C.m256_f32[7] = AT(uint64, value_42, 96);
                *(uint64 *)&ymmword_2EBA9C.m256_f32[5] = *(uint64 *)&ymmword_2EBA9C.m256_f32[7];
                sky_long_2ebac8 = 0x100010220LL;
                call_native_no_result_buffer(NATIVE_START_PLAYER_SWITCH_LONG, &vector_12, 1);
                text_2 = "up";
                sky_byte_2e0ce0 = call_native_no_result_buffer(NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS, 0, 0) & 1;
                if (!sky_byte_2e0ce0)
                    text_2 = "refused";
                write_log_line("sky: switch %s", text_2, 0.0);
            }
            value_44 = 0;
            classify_flight_stage_3 = 0;
        } else {
            if (value_36 == 6) {
                if (sky_byte_2e0ce0 && !sky_byte_2e0ce2 && (uint32)get_player_position(&current_camera_rotation_pitch_roll, &vector_12)) {
                    entity_4 = get_entity_from_handle(&current_camera_rotation_pitch_roll);
                    *(uint64 *)&current_sky_flight_elapsed_seconds = LOW32(vector_12.m256_f32[2]);
                    *(uint64 *)current_sky_flight_path_start.m256_f32 = *(uint64 *)vector_12.m256_f32;
                    *(uint64 *)&current_sky_flight_path_start.m256_f32[2] = LOW32(vector_12.m256_f32[2]);
                    if (entity_4) {
                        *(uint64 *)&current_sky_flight_elapsed_seconds = AT(uint32, entity_4, 80) ^ 0x8000000080000000LL;
                        *(float *)&current_sky_flight_elapsed_seconds =
                            AS(float, atan2_approx(AS(vec_f4, current_sky_flight_elapsed_seconds),
                                                   AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, entity_4, 84)))));
                        value_43 = LOW32(current_sky_flight_elapsed_seconds);
                    } else {
                        value_43 = 0;
                    }
                    *(uint64 *)&current_sky_flight_path_start.m256_f32[4] = value_43;
                    call_native_no_result_buffer(NATIVE_SET_SWITCH_TARGET_POS_AND_HEADING, &current_sky_flight_path_start, 3);
                    call_native_no_result_buffer(NATIVE_CLEAR_HALT_DESCENT, 0, 0);
                    sky_byte_2e0ce2 = 1;
                }
                value_44 = 0;
                classify_flight_stage_3 = 0;
            } else {
                LOW8(classify_flight_stage_3) = value_36 == 4;
                value_44 = value_36 == 0;
                if ((value_36 & 0xFFFFFFFB) != 0)
                    goto LABEL_261;
            }
            end_sky_flight();
        }
    LABEL_261:
        if ((uint32)(value_4 - 5) <= 1 && value_36 == 7) {
            if (is_player_switch_in_progress_4)
                call_native_no_result_buffer(NATIVE_STOP_PLAYER_SWITCH, 0, 0);
            sky_byte_2e0ce0 = 0;
            hold_or_release_flight_vehicle(0);
            set_flight_audio_flags(0);
        }
        if (value_44)
            switch_flight_song(0);
        radio_station_list = get_radio_station_list();
        value_45 = sky_long_2e0d08;
        radio_station_list_2 = radio_station_list;
        if (sky_long_2e0d08)
            pointer_checked = read_pointer_checked(sky_long_2e0d08 + 448);
        else
            pointer_checked = 0;
        if (value_45 == 0 || radio_station_list_2 == 0)
            goto LABEL_333;
        value_46 = menu_frame_counter - sky_int_2e0d14;
        value_47 = AT(uint8, value_45, 983) == 0;
        LOW32(wide_1) = classify_flight_stage_3;
        classify_flight_stage_3 = classify_flight_stage_4;
        radio_station_list_4 = radio_station_list_2;
        pointer_checked_2 = pointer_checked;
        value_48 = !value_47 && (uint32)get_station_name_hash(pointer_checked) == -1993798066;
        value_49 = sky_short_2e0d19;
        if ((uint8)sky_short_2e0d19 && !value_48 && !is_menu_state_in_range()) {
            sky_long_2e0d08 = 0;
            HIGH8(sky_short_2e0d19) = 0;
            flight_song_volume = 100;
            classify_flight_stage_4 = classify_flight_stage_3;
            LOW8(classify_flight_stage_3) = wide_1;
            goto LABEL_333;
        }
        LOW8(sky_short_2e0d19) = value_48 | value_49;
        radio_last_change_frame = menu_frame_counter;
        station_data = 0;
        if (value_48) {
            classify_flight_stage_4 = classify_flight_stage_3;
            LOW8(classify_flight_stage_3) = wide_1;
            if (flight_song_track_list)
                station_data = get_station_data(pointer_checked_2) == flight_song_track_list && current_station_track_hash == 0;
        } else {
            classify_flight_stage_4 = classify_flight_stage_3;
            LOW8(classify_flight_stage_3) = wide_1;
        }
        if (HIGH8(sky_short_2e0d19) == 1 && value_48) {
            value_50 = 54;
            if (!is_frame_rate_high)
                value_50 = 27;
            if (value_46 > value_50) {
                flight_song_track_list = request_station_track_list(pointer_checked_2, sky_block_2eba68);
                if (flight_song_track_list) {
                    HIGH8(sky_short_2e0d19) = 2;
                    sky_int_2e0d14 = menu_frame_counter;
                }
                goto LABEL_296;
            }
        }
        value_51 = ~value_48;
        if ((value_51 & (HIGH8(sky_short_2e0d19) == 1) & (value_46 >= 0x3D) & (sky_byte_2e0d1b < 4)) == 1) {
            ++sky_byte_2e0d1b;
            radio_station_list_3 = radio_station_list_4;
            sky_int_2e0d14 = menu_frame_counter;
            station_index = find_station_index_by_hash(radio_station_list_4, -1993798066);
            station = get_station_by_index(radio_station_list_3, station_index);
            query_station_track(value_45, station, 1);
            goto LABEL_296;
        }
        if (station_data && HIGH8(sky_short_2e0d19) == 2 && value_46 >= 7) {
            HIGH8(sky_short_2e0d19) = 3;
            write_log_line("sky: the song is on (try %d)", sky_byte_2e0d1b + 1);
            goto LABEL_296;
        }
        if ((value_46 < 0x83 || HIGH8(sky_short_2e0d19) != 2) && (HIGH8(sky_short_2e0d19) != 3) | (station_data | value_51) & 1) {
        LABEL_296:
            float_native = read_float_native(NATIVE_GET_CURRENT_TRACK_TIME, -1993798066);
            value_52 = HIGH8(sky_short_2e0d19) == 3 && menu_frame_counter - sky_int_2ebae4 == 1;
            amount_6 = *(float *)&sky_int_2ebad8;
            if ((uint32)flight_song_position_ms >= 0x186A1 && (!value_52 || float_native != *(float *)&sky_int_2ebad8)) {
                *(float *)&wide_1 = float_native;
                write_log_line("sky: the song stood still for %u ms at its %d s (stage %d, film %d ms)", flight_song_position_ms / 0x3E8u,
                               (int)float_native, (uint32)block_2e0cb0, (int)(float)(*(float *)&sky_flight_elapsed_seconds * 1000.0));
                float_native = *(float *)&wide_1;
                amount_6 = *(float *)&sky_int_2ebad8;
            }
            value_53 = 0;
            if (value_52 && float_native == amount_6)
                value_53 = flight_song_position_ms + frame_time_microseconds;
            flight_song_position_ms = value_53;
            if (value_52) {
                amount_7 = (float)(uint32)frame_time_microseconds / 1000000.0;
                if (sky_int_2d88b8) {
                    amount_8 = amount_7 * -4.5;
                } else if (value_53 >= 0x16378) {
                    amount_8 = -1.0;
                } else {
                    amount_8 = amount_7 * 1.25;
                }
                vector_1 = (Vec128)(uint32)sky_int_2ebadc;
                vector_1.m128_f32[0] = *(float *)&sky_int_2ebadc + amount_8;
                vector_2 = (Vec128)0x3F800000u;
                value_54 = HIGH8(sky_short_2e0d19);
                vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
                LOW32(amount_9) = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_u32[0];
            } else {
                value_54 = HIGH8(sky_short_2e0d19);
                if (HIGH8(sky_short_2e0d19) == 3)
                    amount_9 = 1.0;
                else
                    amount_9 = 0.0;
            }
            value_55 = 0;
            sky_int_2ebadc = LOW32(amount_9);
            if (value_54 == 3) {
                value_56 = 5000;
                if ((uint32)block_2e0cb0 == 7) {
                    value_56 = 5000;
                    if (((8000 - DWORD2(block_2e0cb0)) & ~((8000 - DWORD2(block_2e0cb0)) >> 31)) < 5000)
                        value_56 = (8000 - DWORD2(block_2e0cb0)) & ~((8000 - DWORD2(block_2e0cb0)) >> 31);
                }
                if (!(uint32)block_2e0cb0)
                    value_56 = 0;
                value_55 = (int)(float)(amount_9 * (float)(amount_9 * (float)(value_56 * value_56 / 0x3D090u)));
            }
            flight_song_volume = value_55;
            sky_int_2ebad8 = LOW32(float_native);
            sky_int_2ebae4 = menu_frame_counter;
            goto LABEL_333;
        }
        station_data_2 = get_station_data(pointer_checked_2);
        if (station_data_2 && *(uint8 *)station_data_2 == 15)
            audio_metadata = find_audio_metadata_of_type(AT(uint32, station_data_2, 16), 12);
        else
            audio_metadata = 0;
        text_3 = "nothing";
        if (audio_metadata)
            text_3 = (const char *)(audio_metadata + 12);
        write_log_line("sky: %s plays instead (stage %d, try %d)", text_3, (uint32)block_2e0cb0, (uint32)(sky_byte_2e0d1b + 1),
                       current_sky_flight_elapsed_seconds);
        if ((uint32)block_2e0cb0 == 7 || (++sky_byte_2e0d1b, sky_byte_2e0d1b >= 5)) {
            switch_flight_song(0);
        } else {
            HIGH8(sky_short_2e0d19) = 1;
            sky_int_2e0d14 = menu_frame_counter;
        }
    LABEL_333:
        LOW32(entity) = classify_flight_stage_4 == 3;
        if ((uint8)classify_flight_stage_3)
            LOW32(entity) = value_89;
        if (classify_flight_stage_4 == 2)
            LOW32(entity) = value_89;
        int_2e0cd4 = entity;
        return entity;
    case 4:
        value_36 = 4;
        if (!value_89)
            goto LABEL_201;
        if (value_34 >= 0xE11) {
            LOW32(block_2e0cb0) = 6;
            DWORD2(block_2e0cb0) = 0;
            value_36 = 6;
        }
        goto LABEL_233;
    case 5:
        if ((uint32)value_17 != 2 || value_34 >= 0x186A1)
            goto LABEL_204;
        value_71 = 5;
        goto LABEL_232;
    case 6:
        if (((value_34 >= 0x2BD) & value_90) != 0 || (value_36 = 6, value_34 >= 0x3A99)) {
        LABEL_204:
            LOW32(block_2e0cb0) = 7;
            DWORD2(block_2e0cb0) = 0;
            value_36 = 7;
        }
        goto LABEL_233;
    case 7:
        value_36 = 7;
        if (value_34 >= 0x1F41) {
        LABEL_210:
            LOW32(block_2e0cb0) = 0;
            DWORD2(block_2e0cb0) = 0;
            value_36 = 0;
        }
        goto LABEL_233;
    default:
        classify_flight_stage_3 = fly_data_2;
        goto LABEL_233;
    }
}

// Tells whether the sky flight of a switch is running.
int64 is_sky_switch_active(void) {
    int64 result;

    result = 0;
    if ((uint32)(block_2e0cb0 - 2) <= 3) {
        result = 1;
        if ((uint32)block_2e0cb0 == 5 && *(float *)&sky_flight_end_time > 0.0)
            return *(float *)&sky_flight_elapsed_seconds <= (float)(*(float *)&sky_flight_end_time + -1.8);
    }
    return result;
}

// Restores camera, effects and settings after the sky flight. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 end_sky_flight() {
    int64 value_1, result, text;

    if ((sky_flight_stage == 4 || sky_flight_stage >= 6 && sky_flight_stage <= 8) && !integrity_block_frame)
        teleport_player_to_coords(AS_DOUBLE((uint64)(uint32)sky_long_2d8eb4), AS_DOUBLE((uint64)HIGH32(sky_long_2d8eb4)),
                                  AS_DOUBLE(sky_int_2d8ebc), AS_DOUBLE(1315859240));
    if (sky_flight_stage >= 6)
        is_custom_camera_view_active = 0;
    if (is_game_clock_overridden) {
        is_game_clock_overridden = 0;
        if ((player_state_flags & 1) == 0) {
            (*(uint64 *)GAME_E0EC6E0) = sky_int_2d88c0;
            (*(uint64 *)GAME_E0EC6E4) = sky_int_2d88c4;
        }
    }
    value_1 = (uint32)sky_int_2d88b4;
    if (sky_int_2d88b4) {
        sky_int_2d88b4 = 0;
        text = value_1;
        call_native_no_result_buffer(NATIVE_UNPIN_INTERIOR, &text, 1);
    }
    set_screen_effect_strength(0.0);
    result = set_flight_stage(0);
    is_sky_camera_updating = 0;
    sky_flight_variant = 0;
    sky_int_2d88b8 = 0;
    return result;
}

// Freezes the entity for the flight and later restores its velocity.
char hold_or_release_flight_vehicle(int arg_1) {
    int64 entity, entity_2, value_1;
    int128 job_entity, wide_1;
    Vec256 vector_1;
    int value_2, value_3;
    float amount_1;
    int128 *pointer_1;
    uint64 buffer_1[2];

    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_1 == 0 || sky_byte_2e0ce1 != 0) {
        LOW8(entity) = sky_byte_2e0ce1 != 0;
        if (sky_byte_2e0ce1 != 0 && arg_1 == 0) {
            amount_1 = (float)(*(float *)&sky_int_2e0d00 * *(float *)&sky_int_2e0d00) +
                       (float)((float)(*(float *)&sky_long_2e0cf8 * *(float *)&sky_long_2e0cf8) +
                               (float)(*((float *)&sky_long_2e0cf8 + 1) * *((float *)&sky_long_2e0cf8 + 1)));
            LOW8(entity) = restore_entity_physics(&sky_block_2e0ce8, sky_int_2e0d04);
            sky_byte_2e0ce1 = 0;
            if (amount_1 > 25.0 && amount_1 < 100000.0) {
                entity = get_entity_from_handle(&sky_block_2e0ce8);
                if (entity) {
                    wide_1 = sky_block_2e0ce8;
                    value_1 = sky_long_2e0cf8;
                    value_2 = sky_int_2e0d00;
                    value_3 = 0;
                    LOW8(entity) = call_native_no_result_buffer(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4);
                }
            }
        }
    } else {
        entity = get_player_ped(&job_entity);
        if (entity) {
            pointer_1 = (int128 *)buffer_1;
            if (!get_ped_vehicle(&job_entity, buffer_1))
                pointer_1 = &job_entity;
            *(uint64 *)&sky_block_2e0ce8 = *(uint64 *)pointer_1;
            *(uint64 *)&wide_1 = sky_block_2e0ce8;
            *((uint64 *)&wide_1 + 1) = *((uint64 *)pointer_1 + 1);
            value_1 = 0;
            *((uint64 *)&sky_block_2e0ce8 + 1) = *((uint64 *)&wide_1 + 1);
            LOW32(entity) = is_held_entity(&sky_block_2e0ce8);
            if (!(uint32)entity) {
                entity_2 = get_entity_from_handle(&sky_block_2e0ce8);
                LOW32(entity) = is_ped_or_vehicle(entity_2);
                if ((uint32)entity) {
                    call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_1, 3u, &vector_1);
                    sky_long_2e0cf8 = *(uint64 *)vector_1.m256_f32;
                    sky_int_2e0d00 = LOW32(vector_1.m256_f32[2]);
                    set_entity_frozen(&sky_block_2e0ce8, 1u);
                    LOW32(entity) = get_zero_value();
                    sky_int_2e0d04 = entity;
                    sky_byte_2e0ce1 = 1;
                }
            }
        }
    }
    return entity;
}

// Maps a stage and substate to a small code.
int64 classify_flight_stage(int64 arg_1) {
    int value_1;
    int64 result;

    value_1 = AT(uint32, arg_1, 4);
    if (value_1 == 3)
        return 1;
    result = 0;
    if ((uint32)(value_1 - 8) >= 0xFFFFFFFC)
        return 2 * (uint32)(AT(uint32, arg_1, 8) == 2) + 2;
    return result;
}

// Stores the flight stage and the frame it started.
int64 set_flight_stage(int arg_1) {
    int64 result;

    sky_flight_stage[0] = arg_1;
    result = (uint32)menu_frame_counter;
    sky_stage_start_frame = menu_frame_counter;
    return result;
}

extern Vec256 ymmword_2D8E8C;
extern Vec256 ymmword_2D8E6C;

// Takes the stored destination and reports whether it is over 40 m away.
int64 set_flight_target(float *pointer_1) {
    int64 result;
    float amount_1, amount_2, amount_3, amount_4;
    int128 wide_1;

    result = 0;
    if (shared_helper_state && AT(uint8, shared_helper_state, 601140)) {
        if (*((uint8 *)0x92C36LL + shared_helper_state)) {
            amount_1 = AT(float, shared_helper_state, 601124);
            amount_2 = AT(float, shared_helper_state, 601128);
            wide_1 = AT(uint32, shared_helper_state, 601132);
            amount_3 = amount_2 - pointer_1[1];
            amount_4 = amount_1 - *pointer_1;
            *(uint128 *)&ymmword_2D8E8C.m256_f32[2] = 0u;
            *(uint128 *)&ymmword_2D8E8C.m256_f32[6] = 0u;
            *(uint128 *)&ymmword_2D8E6C.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2D8E8C.m256_f32 = 0u;
            ymmword_2D8E6C.m256_f32[0] = amount_1;
            ymmword_2D8E6C.m256_f32[1] = amount_2;
            ymmword_2D8E6C.m256_f32[2] = *(float *)&wide_1 + -1.0;
            result = (float)((float)(amount_4 * amount_4) + (float)(amount_3 * amount_3)) > 1600.0;
            ymmword_2D8E6C.m256_f32[3] = AT(float, shared_helper_state, 601136);
        }
    }
    return result;
}

// ============================================================================
//  Effects And Sound
// ============================================================================

// Loads all sky flight textures and reports whether every one is there.
int64 are_sky_textures_ready(void) {
    int64 loaded_texture;
    int i, j;
    uint32 buffer_1[9];

    if (is_sky_data_available()) {
        loaded_texture = get_loaded_texture("sky_shade") != 0;
        for (i = 0; i != 6; ++i) {
            if (!get_sky_pen_texture(i, buffer_1))
                LOW32(loaded_texture) = 0;
        }
    } else {
        LOW32(loaded_texture) = 1;
    }
    for (j = 0; j != 19; ++j) {
        if (!get_sky_sprite(j))
            LOW32(loaded_texture) = 0;
    }
    return loaded_texture;
}

// Plays a chosen song on the radio and restores the old one.
int64 switch_flight_song(int64 arg_1) {
    int64 radio_station_list, radio_station_list_2, station_track_list, value_1, station, station_2, result, station_3,
        current_station_track_table, value_4, value_5, value_6, value_7, pointer_checked;
    int station_index, value_2, collect_station_tracks_2, value_3, station_index_2;
    char value_8, value_10;
    bool value_9;
    uint32 station_track;
    char *text;

    radio_station_list = get_radio_station_list();
    radio_station_list_2 = radio_station_list;
    if (!radio_station_list) {
        station_2 = 0;
        value_1 = 0;
        value_2 = 0;
        value_3 = 0;
        if ((uint32)arg_1)
            goto LABEL_15;
    LABEL_7:
        result = sky_long_2e0d08;
        if (sky_long_2e0d08) {
            if (value_1 == sky_long_2e0d08) {
                station_index_2 = find_station_index_by_hash(radio_station_list_2, sky_int_2e0d10);
                station_3 = get_station_by_index(radio_station_list_2, station_index_2);
                query_station_track(value_1, station_3, sky_byte_2e0d18);
            }
            sky_long_2e0d08 = 0;
            HIGH8(sky_short_2e0d19) = 0;
            flight_song_volume = 100;
            result = (uint32)menu_frame_counter;
            radio_last_change_frame = menu_frame_counter;
        }
        return result;
    }
    station_track_list = find_station_track_list(radio_station_list);
    value_1 = station_track_list;
    if (!(uint32)arg_1)
        goto LABEL_7;
    if (station_track_list) {
        station_index = find_station_index_by_hash(radio_station_list_2, -1993798066);
        station = get_station_by_index(radio_station_list_2, station_index);
        value_2 = 1;
        if (station) {
            station_2 = station;
            collect_station_tracks_2 = collect_station_tracks(station, 200);
            value_2 = 1;
            value_3 = collect_station_tracks_2;
            goto LABEL_15;
        }
        station_2 = 0;
    } else {
        station_2 = 0;
        value_1 = 0;
        value_2 = 0;
    }
    value_3 = 0;
LABEL_15:
    current_station_track_table = station_track_table;
    value_4 = value_3 & (uint32) ~(value_3 >> 31);
    value_5 = 0;
    while (2) {
        if (value_5 != value_4) {
            value_6 = 0;
            value_7 = *(uint64 *)(station_track_table + 16 * value_5 + 8);
            while (value_6 != 16) {
                value_8 = *(uint8 *)(value_7 + value_6 + 12);
                value_9 = value_8 == 95;
                value_10 = value_8 | 0x20;
                if (value_9)
                    value_10 = 32;
                if (value_10 != ((uint8)aRunAwayWithMe[value_6] | 0x20))
                    goto LABEL_24;
                ++value_6;
            }
            if (AT(uint8, value_7, 28)) {
            LABEL_24:
                ++value_5;
                continue;
            }
            LOW32(value_4) = value_5;
        }
        break;
    }
    radio_list_cache_id = -2;
    if ((uint32)value_4 == value_3)
        return write_log_line("sky: no song (own radio %d, %d songs)", value_2, value_3);
    if (!sky_long_2e0d08) {
        pointer_checked = read_pointer_checked(value_1 + 448);
        sky_int_2e0d10 = get_station_name_hash(pointer_checked);
        sky_byte_2e0d18 = AT(uint8, value_1, 983) != 0;
    }
    sky_block_2eba68 = *(uint128 *)(current_station_track_table + 16LL * (uint32)value_4);
    flight_song_volume = 0;
    station_track = query_station_track(value_1, station_2, 1);
    sky_long_2e0d08 = value_1;
    sky_short_2e0d19 = 256;
    sky_byte_2e0d1b = 0;
    text = "on";
    sky_int_2e0d14 = menu_frame_counter;
    if (!sky_byte_2e0d18)
        text = "off";
    return write_log_line("sky: song %d of %d, tuning %d, his radio was %x %s", (uint32)value_4, (uint32)value_3, station_track,
                          (uint32)sky_int_2e0d10, text);
}

// Probably: calls a native for two indexes when the wanted state changes.
int64 set_flight_audio_flags(int arg_1) {
    int64 result, i;
    uint64 buffer_1[8];

    result = (uint32)sky_byte_2e0d1c;
    if (arg_1 != (uint32)result) {
        for (i = 0; i != 2; ++i) {
            buffer_1[0] = i;
            buffer_1[1] = arg_1 ^ 1u;
            result = call_native_no_result_buffer(NATIVE_UI_PROMPT_ALLOW_PROMPT_TYPE, buffer_1, 2);
        }
    }
    sky_byte_2e0d1c = arg_1;
    return result;
}

// Returns the sky texture for a sprite index.
int64 get_sky_sprite(int arg_1) {
    bool value_1;
    const char *text;

    if (!arg_1)
        return get_loaded_texture("sky_vig");
    if (arg_1 < 9)
        return get_loaded_texture("sky_dot");
    if (((0xB7u >> (arg_1 - 10)) & ((uint32)(arg_1 - 10) < 8)) != 0)
        return get_loaded_texture((int64)sky_pointer_23fb80[arg_1 - 10]);
    value_1 = (uint32)arg_1 < 0x12;
    text = "sky_glow";
    if (!value_1)
        text = "sky_spark";
    return get_loaded_texture(text);
}

// Checks that the loader's sky data flag is set.
int64 is_sky_data_available(void) {
    int64 result;

    if (sky_int_2eba58)
        return 1;
    result = 0;
    if (shared_helper_state) {
        if (AT(uint8, shared_helper_state, 601140))
            return AT(uint8, shared_helper_state, 601141) == 0;
    }
    return result;
}

extern long strcpy();

// Returns a numbered sky pen picture and its width.
int64 get_sky_pen_texture(char arg_1, uint32 *pointer_1) {
    int64 loaded_texture;
    int value_1;
    int buffer_1[8];

    strcpy((char *)buffer_1, "sky_pen0");
    HIGH8(buffer_1[1]) = arg_1 + 48;
    loaded_texture = get_loaded_texture(buffer_1);
    if (loaded_texture)
        value_1 = *(uint16 *)(get_data_file_entry(buffer_1, 0, &buffer_1[3]) + 24);
    else
        value_1 = 0;
    *pointer_1 = value_1;
    return loaded_texture;
}

// Applies or clears a screen modifier with the given strength.
char set_screen_effect_strength(float amount_1) {
    char result;
    int64 value_1, value_2, current_screen_effect_handle;

    current_screen_effect_handle = 4128693172LL;
    result = sky_byte_2eba5c;
    if (amount_1 <= 0.0099999998) {
        if ((sky_byte_2eba5c & 1) == 0)
            return result;
        value_2 = NATIVE_CLEAR_TIMECYCLE_MODIFIER;
        sky_byte_2eba5c = 0;
        current_screen_effect_handle = (uint32)screen_effect_handle;
        if (screen_effect_handle)
            value_2 = NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH;
        call_native_no_result_buffer(value_2, &current_screen_effect_handle, screen_effect_handle != 0);
        value_1 = 1065353216;
    } else {
        if ((sky_byte_2eba5c & 1) == 0) {
            sky_byte_2eba5c = 1;
            call_native_no_result_buffer(NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH, &current_screen_effect_handle, 1);
        }
        value_1 = LOW32(amount_1);
    }
    current_screen_effect_handle = value_1;
    return call_native_no_result_buffer(NATIVE_SET_TIMECYCLE_MODIFIER_STRENGTH, &current_screen_effect_handle, 1);
}

// Returns the larger of two smooth timing windows.
float combine_two_pulses(double amount_1, float amount_2, float amount_3) {
    double amount_4;
    float smooth_pulse_window_2, amount_5;

    amount_5 = *(float *)&amount_1;
    smooth_pulse_window_2 = smooth_pulse_window(amount_1, 0.1, 2.2);
    *(uint64 *)&amount_4 = LOW32(amount_5);
    *(float *)&amount_4 = (float)(amount_5 - amount_2) + amount_3;
    return maxf(smooth_pulse_window_2, smooth_pulse_window(amount_4, 0.5, 1.5));
}

// ============================================================================
//  Flight Helpers
// ============================================================================

// Probably: computes the address of a 96 byte entry in 14 tables of a big structure.
int64 get_cycle_entry_address(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 value_1;

    value_1 = arg_1 + 5376LL * arg_2 + 525852;
    if (arg_2 < 9)
        value_1 = arg_1 + 5376LL * arg_2 + 64;
    return value_1 + 96LL * arg_3;
}

// Checks a handle against the one currently held.
int64 is_held_entity(uint64 *pointer_1) {
    int64 result;

    result = 0;
    if (is_camera_holding_subject) {
        if ((uint64)camera_subject_handle == *pointer_1)
            return *((uint64 *)&camera_subject_handle + 1) == pointer_1[1];
    }
    return result;
}

// Restores a ped or vehicle after it was held.
int64 restore_entity_physics(int64 arg_1, uint32 arg_2) {
    int64 entity, entity_2, value_1, result;

    entity = get_entity_from_handle((uint64 *)arg_1);
    entity_2 = entity;
    if (entity && AT(uint8, entity, 48) == 3)
        value_1 = game_1A42400(entity);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        return game_3AD2390(value_1 + 16, 0, arg_2 | 0x48391B8700000000LL);
    result = is_ped_or_vehicle(entity_2);
    if ((uint32)result)
        return set_entity_frozen((int128 *)arg_1, 0);
    return result;
}

// Loads the v2g_fly data block and returns its size.
int64 get_fly_data(uint32 *pointer_1) {
    int64 result;
    int buffer_1[5];

    result = get_data_file_entry("v2g_fly", 0x18u, buffer_1);
    *pointer_1 = buffer_1[0];
    return result;
}

// Returns 0.75 per step above three.
float get_flight_stage_weight(int arg_1) {
    float result;

    result = 0.0;
    if (arg_1 >= 4)
        return (float)(arg_1 - 3) * 0.75;
    return result;
}

extern Vec256 ymmword_2D8E6C;

// Computes a rotated camera offset from two angles and a radius.
void compute_orbit_offset(float *pointer_1, float amount_1, float amount_2, float amount_3) {
    float fast_sine_2, fast_sine_3, fast_sine_4, amount_4, fast_sine_5;

    amount_4 = ymmword_2D8E6C.m256_f32[3];
    fast_sine_3 = fast_sine(AS(vec_f4, ymmword_2D8E6C.m256_f32[3]));
    fast_sine_5 = fast_sine(AS(vec_f4, amount_4 + 1.5707963));
    fast_sine_4 = fast_sine(AS(vec_f4, amount_1 + 1.5707963));
    fast_sine_2 = fast_sine(AS(vec_f4, amount_1));
    *pointer_1 = amount_2 * (float)((float)(fast_sine_5 * fast_sine_2) - (float)(fast_sine_3 * fast_sine_4));
    pointer_1[1] = amount_2 * (float)((float)(fast_sine_5 * fast_sine_4) + (float)(fast_sine_3 * fast_sine_2));
    pointer_1[2] = amount_3;
}

// Returns a pseudo-varied delay from an index.
int64 get_varied_delay_ms(int arg_1) {
    return 80 * (373 * arg_1 % 5u) + 700;
}

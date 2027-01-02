// ============================================================================
//  Weather
//  Weather, clouds, rain, the tornado and world options.
//
//  In this file:
//    Updates                                      4
//    Weather Changes                              9
//    Tornado                                      6
//    World Options                                6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Updates
// ============================================================================

// Runs the storm chase and rescue mission.
char update_storm_chase_mission() {
    int32 value_1, current_storm_target_position, random_below_5, value_51, value_60;
    Vec128 vector_1, vector_2, vector_3, current_storm_velocity_xy, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        current_storm_strength_factor, vector_11, vector_12;
    Vec128 vector_13, vector_14, vector_15, current_storm_distance_to_player, vector_16, vector_17, vector_18, vector_19, vector_20,
        vector_21, vector_22, vector_23, vector_24, vector_25;
    Vec128 current_storm_position_xy, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34,
        vector_35, vector_36, vector_37, current_storm_position_xy_2;
    Vec128 vector_38, vector_39, vector_40, vector_44, vector_45, vector_46, vector_47, current_storm_position_xy_3;
    int current_storm_job_stage, current_job_player_stats, value_18, current_storm_driver_task_state, value_19, value_24, job_table_value,
        value_28, current_job_weather_state, unused_weather_hash, unused_weather_hash_2, value_30, value_31, is_point_excluded_2;
    int value_33, is_point_excluded_3, value_34, value_35, value_36, value_37, was_weather_changed_elsewhere_2, road_spawn_point,
        random_below_4, job_table_value_2, value_42, value_44, value_45, value_46;
    int value_47, value_49, value_50, free_index, value_53, value_56, value_58, value_61, value_63, value_66, value_72,
        current_storm_distance_to_player_2;
    bool value_2, value_3, entity_3, value_27, value_39, value_43, value_48;
    int64 data_file_entry, data_file_entry_2, game_global_pointer, data_file_status_text, game_global_pointer_2, typed_pool_entry_2, entity,
        value_9, value_14, value_15, current_job_rank_table, value_16, entity_2, job_entity_2;
    int64 ped_vehicle, entity_4, text_11, text_12, current_storm_job_table, current_storm_job_table_2, m, current_storm_job_settings,
        current_storm_job_table_3, current_storm_job_settings_2, current_storm_job_table_4, current_storm_job_table_5, value_38,
        current_storm_job_table_6;
    int64 current_storm_job_table_7, data_table_record_7, data_table_record_8, current_storm_job_table_8, data_table_record_9,
        current_storm_job_table_9, current_storm_job_table_10, current_storm_job_settings_3, ped_vehicle_2, ped_vehicle_3,
        data_table_record_11, data_table_record_12, entity_5, value_54;
    int64 job_rank_5, data_table_record_14, n, current_storm_job_table_11, value_65, value_70, value_73, value_74;
    float amount_1, amount_2, distance_to_entity, amount_3, amount_4, amount_5, amount_6, scale_job_reward_2, amount_7, amount_8,
        scale_job_reward_3, amount_9, random_below_2, amount_10;
    float amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, job_table_value_3, scale_job_reward_4,
        scale_job_reward_5, amount_18, amount_20, amount_21, amount_22;
    float amount_23, amount_24, amount_25, amount_26, amount_27, amount_28, scale_job_reward_6, amount_30, amount_31, amount_32, amount_33,
        amount_34, amount_35, amount_36;
    float amount_37, amount_38, amount_39, amount_40, amount_41, amount_42, amount_43, amount_44, amount_45;
    uint32 value_4, value_5, value_6, value_7, value_10, value_11, value_12, value_13, value_17, value_20, value_21, value_22, value_23,
        value_25;
    uint32 value_26, job_rank, job_rank_2, value_29, job_rank_3, random_below, value_32, random_below_3, job_rank_4, job_setting_value,
        job_setting_value_2, job_setting_value_3, value_40, random_below_6;
    uint32 value_52, value_55, value_57, value_59, k, job_rank_6, value_62, value_64, job_rank_7, value_67, value_68, value_69, value_71,
        value_76;
    uint32 value_8;
    uint64 typed_pool_entry, i, value_75;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, current_storm_job_settings_4, model_hash;
    double remaining_time_fraction, amount_19, amount_29;
    uint16 value_41;
    Vec256 vector_41, vector_42;
    Vec128 vector_43;
    uint8 *text;
    uint8 *text_2;
    uint8 *text_3;
    uint32 *j;
    int128 *job_entity;
    uint8 *text_4;
    int64 *data_table_record;
    uint8 *text_5;
    uint8 *text_6;
    int128 *job_entity_3;
    uint8 *text_7;
    char *text_8;
    uint8 *text_9;
    int64 *current_storm_target_position_2;
    uint8 *text_10;
    uint32 *data_table_record_2;
    uint8 *append_string_capped_2;
    uint8 *append_string_capped_3;
    uint8 *format_number_2;
    uint8 *text_13;
    int *current_job_offer_table;
    uint8 *pointer_1;
    uint8 *text_14;
    uint8 *format_short_number_2;
    uint8 *text_15;
    uint8 *append_string_capped_4;
    uint8 *format_short_number_3;
    uint8 *format_short_number_4;
    char *text_16;
    uint8 *text_17;
    uint32 *data_table_record_3;
    uint8 *text_18;
    float *data_table_record_4;
    float *data_table_record_5;
    float *data_table_record_6;
    uint8 *text_19;
    uint8 *text_20;
    uint8 *append_string_capped_5;
    uint8 *append_string_capped_6;
    uint8 *format_number_3;
    uint8 *append_string_capped_7;
    uint8 *append_string_capped_8;
    uint8 *text_21;
    Vec256 *current_storm_target_height;
    int64 *data_table_record_10;
    uint8 *utf8_string;
    uint8 *utf8_string_2;
    uint8 *utf8_string_3;
    uint8 *utf8_string_4;
    uint32 *data_table_record_13;
    uint8 *utf8_string_5;
    uint8 *append_number_2;
    float *pointer_2;
    float *data_table_record_15;
    uint8 *text_22;
    uint8 *text_23;
    uint8 *text_24;
    uint8 *text_25;
    uint8 *append_string_capped_9;
    uint8 *append_string_capped_10;
    uint8 *text_26;
    uint8 *text_27;
    uint64 buffer_1[4];
    uint8 buffer_2[4];
    float entity_position[3];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    current_storm_position_xy_3.m128_i32[0] = (*(uint64 *)GAME_EB9961C);
    if (is_menu_open)
        LOW8(value_1) = menu_page_number == 176;
    else
        value_1 = 0;
    if (integrity_block_frame)
        clear_job_messages();
    current_storm_job_stage = storm_job_stage;
    if (!is_storm_job_finished && !((uint32)storm_job_stage | storm_job_request)) {
        if (int_2ec188 || int_2ec1b4 || storm_job_state || storm_chase_request || (uint32)storm_driver_task_state || storm_job_extra_blip ||
            (uint32)storm_job_finished_state) {
            value_2 = (*(uint64 *)GAME_D05CEC0) != 0;
        LABEL_20:
            LOW8(data_file_entry) = value_2 && is_storm_job_finished != 0;
            if ((uint8)data_file_entry == 1) {
                is_storm_job_finished = 0;
                ++game_script_call_count;
                text_3 = translate_text("Not during a mission");
                LOW8(data_file_entry) = show_refusal_message(text_3);
            }
            goto LABEL_23;
        }
        LOW8(data_file_entry) = value_1 | (get_entity_from_handle(&storm_job_ped_handle) != 0);
        if ((data_file_entry & 1) == 0) {
            if (storm_shared_job_block) {
                if (storm_shared_job_index) {
                    data_file_entry = 2552LL * (storm_shared_job_index & 1);
                    if (*(uint64 *)(storm_shared_job_block + data_file_entry + 1832)) {
                        memset((void *)(2552LL * ((storm_shared_job_index & 1) == 0) + storm_shared_job_block), 0, 0x9F8u);
                        LOW8(data_file_entry) = ++storm_shared_job_index;
                    }
                }
            }
            return data_file_entry;
        }
        current_storm_job_stage = storm_job_stage;
    }
    value_2 = (*(uint64 *)GAME_D05CEC0) != 0;
    if (!current_storm_job_stage)
        goto LABEL_20;
    if (!is_storm_job_finished || (*(uint64 *)GAME_D05CEC0) != 0 || integrity_block_frame != 0) {
        if ((*(uint64 *)GAME_D05CEC0) && is_storm_job_finished) {
            text = translate_text("THE STORM MOVES OFF");
            text_2 = translate_text("A mission has begun");
            push_job_message(text, text_2, 5.0);
        }
        is_storm_job_finished = 0;
        end_storm_job(0);
        LOW8(data_file_entry) = (uint8)append_string(storm_chase_status_text, data_265828);
        ++game_native_call_count;
        ++game_script_call_count;
        return data_file_entry;
    }
    LOW8(data_file_entry) = is_storm_job_finished;
LABEL_23:
    if ((game_blocking_state_flags & 0xFFFFFFFD) != 0)
        storm_job_mode = 0;
    if (!integrity_block_frame && !game_blocking_state_flags) {
        LOW32(data_file_entry) = get_player_position(&model_hash, &value_75);
        if ((uint32)data_file_entry) {
            if (value_2 && (uint32)storm_job_finished_state != 0 && (int)storm_job_finished_state < 4)
                replace_job_message(0, 0);
            vector_47.m128_i32[0] = value_1;
            if (storm_job_table)
                goto LABEL_40;
            value_3 = value_2;
            data_file_entry = get_data_file_entry("storm", 0, (int *)&vector_42);
            if (data_file_entry) {
                amount_1 = vector_42.m256_f32[0];
                data_file_entry_2 = data_file_entry;
                LOW8(data_file_entry) = LOW8(vector_42.m256_f32[0]) - 1;
                if ((uint32)(LOW32(vector_42.m256_f32[0]) - 524289) >= 0xFFF801AF && *(uint32 *)data_file_entry_2 == 827151443 &&
                    AT(uint32, data_file_entry_2, 4) == 1 && AT(uint32, data_file_entry_2, 8) == LOW32(vector_42.m256_f32[0]) &&
                    AT(uint32, data_file_entry_2, 12) == 52 && !*(uint8 *)(data_file_entry_2 + LOW32(vector_42.m256_f32[0]) - 1)) {
                    for (i = 0; i != 52; ++i) {
                        LOW32(data_file_entry) = *(uint16 *)(data_file_entry_2 + 8 * i + 20);
                        vector_46.m128_i32[0] = data_file_entry;
                        if (!(uint32)data_file_entry)
                            goto LABEL_39;
                        value_56 = 4;
                        if (i <= 0x10)
                            value_56 = weather_data_2791a0[i];
                        LOW32(data_file_entry) = *(uint16 *)(data_file_entry_2 + 8 * i + 22);
                        if (value_56 != (uint32)data_file_entry)
                            goto LABEL_39;
                        value_57 = *(uint32 *)(data_file_entry_2 + 8 * i + 16);
                        value_58 = 4 * (i == 11) + 3;
                        if (i == 2)
                            value_58 = 7;
                        if (LOW32(amount_1) < value_57)
                            goto LABEL_39;
                        if (value_57 < 0x1B0)
                            goto LABEL_39;
                        if ((value_57 & value_58) != 0)
                            goto LABEL_39;
                        LOW32(data_file_entry) = vector_46.m128_i32[0] * data_file_entry;
                        if ((uint32)data_file_entry > LOW32(amount_1) - value_57)
                            goto LABEL_39;
                        if (i >= 0x11) {
                            value_59 = 0;
                            while (vector_46.m128_i32[0] != value_59) {
                                data_file_entry = get_data_table_record_1517d9(data_file_entry_2, i, value_59++);
                                if (*(uint32 *)data_file_entry >= LOW32(amount_1))
                                    goto LABEL_39;
                            }
                        }
                    }
                    if (AT(uint16, data_file_entry_2, 20) == 6 && AT(uint16, data_file_entry_2, 44) == 5 &&
                        AT(uint16, data_file_entry_2, 124) == 25 && AT(uint16, data_file_entry_2, 108) >= 2u &&
                        AT(uint16, data_file_entry_2, 132) == 256 && AT(uint16, data_file_entry_2, 140) == 256 &&
                        AT(uint16, data_file_entry_2, 148) == 256) {
                        value_64 = 0;
                        while (1) {
                            amount_36 = amount_1;
                            if (value_64 == 6)
                                break;
                            data_file_entry = get_data_table_record_1517d9(data_file_entry_2, 0, value_64++);
                            if (*(uint32 *)data_file_entry >= LOW32(amount_1))
                                goto LABEL_39;
                        }
                        job_rank_7 = 0;
                        vector_46.m128_i32[0] = AT(uint16, data_file_entry_2, 28);
                        while (job_rank_7 != vector_46.m128_i32[0]) {
                            data_file_entry = get_data_table_record_1517d9(data_file_entry_2, 1u, job_rank_7);
                            if (*(uint32 *)data_file_entry >= LOW32(amount_1) || AT(uint32, data_file_entry, 4) >= LOW32(amount_1) ||
                                AT(float, data_file_entry, 16) <= 0.0 || AT(float, data_file_entry, 12) <= 0.0)
                                goto LABEL_39;
                            value_65 = -5;
                            while (value_65) {
                                if (*(uint32 *)(data_file_entry + 4 * value_65 + 88) < LOW32(amount_1)) {
                                    wide_5 = *(uint32 *)(data_file_entry + 4 * value_65++ + 68);
                                    if (*(float *)&wide_5 > 0.0)
                                        continue;
                                }
                                goto LABEL_39;
                            }
                            ++job_rank_7;
                        }
                        value_66 = AT(uint16, data_file_entry_2, 36);
                        value_67 = 0;
                        while (value_66 != value_67) {
                            data_file_entry = get_data_table_record_1517d9(data_file_entry_2, 2u, value_67++);
                            if (AT(uint32, data_file_entry, 8) >= LOW32(amount_36))
                                goto LABEL_39;
                        }
                        value_68 = 0;
                        while (value_68 != 5) {
                            data_file_entry = get_data_table_record_1517d9(data_file_entry_2, 3u, value_68++);
                            if (*(uint32 *)data_file_entry >= LOW32(amount_36))
                                goto LABEL_39;
                        }
                        LOW16(data_file_entry) = AT(uint16, data_file_entry_2, 52);
                        value_69 = 0;
                        vector_45.m128_i32[0] = (uint16)data_file_entry;
                        while (vector_45.m128_i32[0] != value_69) {
                            data_file_entry = get_data_table_record_1517d9(data_file_entry_2, 4u, value_69++);
                            if (*(uint32 *)data_file_entry >= LOW32(amount_36))
                                goto LABEL_39;
                        }
                        if (vector_46.m128_i32[0] == 8 && vector_45.m128_i32[0] == 6 && (uint16)value_66 == 7 &&
                            AT(uint16, data_file_entry_2, 100) == 8) {
                            value_2 = value_3;
                            LOW8(value_1) = vector_47.m128_i8[0];
                            storm_job_table = data_file_entry_2;
                            goto LABEL_40;
                        }
                    }
                }
            }
        LABEL_39:
            value_2 = value_3;
            LOW8(value_1) = vector_47.m128_i8[0];
            if (storm_job_table) {
            LABEL_40:
                vector_2 = (Vec128)0x3E800000u;
                value_4 = 30;
                if ((uint32)storm_job_stage) {
                    value_5 = 15;
                    if (is_frame_rate_high)
                        value_5 = 30;
                    if (menu_frame_counter % value_5 == 4 &&
                        (!HIGH32(storm_job_stage) ||
                         (AT(uint8, storm_job_settings, 8) & 1) != 0 && *(float *)&storm_distance_to_player < 200.0)) {
                        LOW8(amount_45) = value_2;
                        game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
                        vector_44.m128_u64[0] = get_entity_from_handle(&model_hash);
                        if (game_global_pointer)
                            value_6 = AT(uint32, game_global_pointer, 12);
                        else
                            value_6 = 0;
                        LOW32(amount_37) = 3;
                        memset(&vector_41, 0, sizeof(vector_41));
                        vector_46.m128_u64[0] = (uint32)weather_int_2eca48;
                        if (value_6 - 4097 >= 0xFFFFF000 && has_free_task_slots()) {
                            value_7 = 0;
                            call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)&vector_41);
                            vector_43 = (Vec128)value_76;
                            vector_45.m128_i32[0] = 3;
                            while (value_7 < value_6 && vector_45.m128_i32[0]) {
                                game_global_pointer_2 = game_global_pointer;
                                value_8 = value_7 + vector_46.m128_i32[0];
                                typed_pool_entry =
                                    get_typed_pool_entry(game_global_pointer, (value_7 + vector_46.m128_i32[0]) % value_6, 3);
                                if (typed_pool_entry) {
                                    typed_pool_entry_2 = typed_pool_entry;
                                    if (get_squared_distance_to_entity(typed_pool_entry, (float *)&value_75, entity_position) <= 6400.0) {
                                        entity = get_entity_from_handle(&vector_41);
                                        if ((uint32)is_ped_a_free_target(typed_pool_entry_2, vector_44.m128_i64[0], entity)) {
                                            if ((uint32)is_ped_safe_to_use(typed_pool_entry_2) &&
                                                (uint32)get_entity_handle_limited(typed_pool_entry_2, &current_storm_job_settings_4,
                                                                                  (int *)&amount_37) &&
                                                !is_entity_in_vehicle(&current_storm_job_settings_4)) {
                                                value_9 = 0;
                                                value_10 = 0;
                                                for (j = (uint32 *)(job_rank_table + 16);; j += 6) {
                                                    if (value_9 == 24)
                                                        goto LABEL_83;
                                                    if (*((uint128 *)j - 1) == current_storm_job_settings_4)
                                                        break;
                                                    value_11 = value_9;
                                                    if (*j >= *(uint32 *)(job_rank_table + 24LL * value_10 + 16))
                                                        value_11 = value_10;
                                                    ++value_9;
                                                    value_10 = value_11;
                                                }
                                                value_12 = menu_frame_counter - *j;
                                                value_13 = 1200;
                                                if (!is_frame_rate_high)
                                                    value_13 = 600;
                                                if (value_12 >= value_13) {
                                                    value_10 = value_9;
                                                LABEL_83:
                                                    *(uint128 *)vector_42.m256_f32 = current_storm_job_settings_4;
                                                    if ((uint32)get_random_below_1049e0(0x64u) > 0x40) {
                                                        value_15 = *((uint64 *)&model_hash + 1);
                                                        value_14 = NATIVE_TASK_COWER;
                                                        *(uint64 *)&vector_42.m256_f32[4] = 8000;
                                                        *(uint64 *)&vector_42.m256_f32[6] = model_hash;
                                                    } else {
                                                        value_14 = NATIVE_TASK_FLEE_COORD;
                                                        *(Vec128 *)&vector_42.m256_f32[4] =
                                                            v_unpcklpd((Vec128)(uint64)storm_position_xy, vector_43);
                                                        value_15 = 5;
                                                    }
                                                    value_70 = value_15;
                                                    buffer_1[0] = 0;
                                                    call_native_no_result_buffer(value_14, &vector_42, 6);
                                                    current_job_rank_table = job_rank_table;
                                                    value_16 = 24LL * (int)value_10;
                                                    AT(uint128, job_rank_table, value_16) = current_storm_job_settings_4;
                                                    --vector_45.m128_i32[0];
                                                    *(uint32 *)(current_job_rank_table + value_16 + 16) = menu_frame_counter;
                                                    weather_int_2eca48 = (value_8 + 1) % value_6;
                                                }
                                            }
                                        }
                                    }
                                }
                                game_global_pointer = game_global_pointer_2;
                                ++value_7;
                            }
                        }
                        value_2 = LOW8(amount_45);
                        LOW8(value_1) = vector_47.m128_i8[0];
                        value_4 = 30;
                        vector_2 = (Vec128)0x3E800000u;
                    }
                }
                vector_2.m128_i32[0] = minf(vector_2.m128_f32[0], current_storm_position_xy_3.m128_f32[0]);
                vector_46 = vector_2;
                vector_45 = v_cmpltss((Vec128)current_storm_position_xy_3.m128_u32[0], (Vec128)0);
                value_17 = 20;
                if (!is_frame_rate_high)
                    value_17 = 10;
                if (menu_frame_counter % value_17 != 1)
                    goto LABEL_189;
                if (is_job_save_loaded) {
                    amount_2 = *(float *)&storm_job_score;
                    current_job_player_stats = job_player_stats;
                    value_18 = HIGH32(job_player_stats);
                    if (!weather_byte_2eca4c) {
                        weather_byte_2eca4c = 1;
                        current_job_player_stats = weather_int_2eca54 + job_player_stats;
                        LOW32(job_player_stats) = weather_int_2eca54 + job_player_stats;
                        value_18 = weather_int_2eca58 + HIGH32(job_player_stats);
                        HIGH32(job_player_stats) += weather_int_2eca58;
                        amount_2 = *(float *)&storm_job_score + (float)int_2eca5c;
                        *(float *)&storm_job_score = amount_2;
                    }
                    weather_int_2eca54 = current_job_player_stats;
                    weather_int_2eca58 = value_18;
                    int_2eca5c = (int)amount_2;
                }
                if (!((uint32)storm_driver_task_state | storm_job_extra_blip) && !get_entity_from_handle(&storm_job_ped_handle)) {
                LABEL_148:
                    if ((uint32)storm_job_finished_state) {
                        if (int_2eca2c) {
                            LOW8(amount_45) = value_2;
                            job_entity_2 = find_job_entity_by_kind(8);
                            current_storm_target_position = storm_target_position;
                            job_entity_3 = (int128 *)job_entity_2;
                            current_storm_position_xy_3.m128_i32[0] = storm_target_position;
                            vector_44.m128_i32[0] = HIGH32(value_75);
                            LOW32(vector_43.m128d_f64[0]) = value_75;
                            amount_44 = *((float *)&storm_target_position + 1);
                            ped_vehicle = get_ped_vehicle(&model_hash, &vector_41);
                            if ((storm_job_finished_state & 0xFFFFFFFE) == 2 && job_entity_3 != 0 &&
                                (entity_4 = get_entity_from_handle(job_entity_3), !(uint32)is_ped_table_value_below_five(entity_4))) {
                            LABEL_167:
                                text_7 = translate_text("TOO LATE");
                                text_8 = "They did not make it";
                            LABEL_168:
                                text_10 = translate_text(text_8);
                                text_11 = (int64)text_7;
                                text_12 = (int64)text_10;
                            LABEL_187:
                                replace_job_message(text_11, text_12);
                            } else {
                                if (ped_vehicle)
                                    get_entity_speed((int128 *)&vector_41);
                                else
                                    current_storm_target_position = 0;
                                amount_4 =
                                    sqrtf((float)((float)(current_storm_position_xy_3.m128_f32[0] - *(float *)vector_43.m128d_f64) *
                                                  (float)(current_storm_position_xy_3.m128_f32[0] - *(float *)vector_43.m128d_f64)) +
                                          (float)((float)(amount_44 - vector_44.m128_f32[0]) * (float)(amount_44 - vector_44.m128_f32[0])));
                                amount_3 = amount_4;
                                switch ((int)storm_job_finished_state) {
                                case 1:
                                    value_23 = 36000;
                                    if (!is_frame_rate_high)
                                        value_23 = 18000;
                                    if (menu_frame_counter - int_2ec924 > value_23) {
                                        text_7 = translate_text("NOBODY WAITS ANY MORE");
                                        text_8 = "Somebody else picked them up";
                                        goto LABEL_168;
                                    }
                                    if (amount_4 < 450.0 && !HIGH32(storm_job_finished_state)) {
                                        current_storm_position_xy_3.m128_f32[0] = amount_4;
                                        road_spawn_point =
                                            find_road_spawn_point(&storm_target_position, &storm_road_spawn_point, entity_position, 150.0);
                                        amount_3 = current_storm_position_xy_3.m128_f32[0];
                                        if (road_spawn_point) {
                                            data_table_record_9 = get_data_table_record_1517d9(storm_job_table, 0xEu, 0);
                                            *(float *)&storm_target_position =
                                                (float)(5.0 *
                                                        *(float *)(data_table_record_9 +
                                                                   4LL * (uint8)((int)(float)(entity_position[0] * 40.743671) + 64))) +
                                                *(float *)&storm_road_spawn_point;
                                            *((float *)&storm_target_position + 1) =
                                                (float)(5.0 * *(float *)(data_table_record_9 +
                                                                         4LL * (uint8)(int)(float)(entity_position[0] * 40.743671))) +
                                                *((float *)&storm_road_spawn_point + 1);
                                            storm_target_height = weather_int_2ec91c;
                                            HIGH32(storm_job_finished_state) = 1;
                                            text_21 = translate_text("Stranded");
                                            update_job_blip(&storm_job_blip, &storm_target_position, -784380772, text_21);
                                            amount_3 = current_storm_position_xy_3.m128_f32[0];
                                        }
                                    }
                                    if (amount_3 < 160.0 && HIGH32(storm_job_finished_state) && !ped_spawn_request_state) {
                                        current_storm_target_height = (Vec256 *)&storm_target_height;
                                        long_2ecab0 = storm_target_position;
                                        int_2ecab8 = storm_target_height;
                                        if ((uint32)get_ground_height_at((int64)&vector_42,
                                                                         AS_DOUBLE((uint64)(uint32)storm_target_position),
                                                                         AS_DOUBLE((uint64)HIGH32(storm_target_position)),
                                                                         *(float *)&storm_target_height + 5.0) == 2)
                                            current_storm_target_height = &vector_42;
                                        current_storm_job_table_9 = storm_job_table;
                                        *(float *)&int_2ecab8 = current_storm_target_height->m256_f32[0] + 1.0;
                                        random_below_4 = get_random_below_1049e0((uint32)AT(uint16, storm_job_table, 108) - 1);
                                        data_table_record_10 =
                                            (int64 *)get_data_table_record_1517d9(current_storm_job_table_9, 0xBu, random_below_4 + 1);
                                        if ((uint32)request_ped_spawn(*data_table_record_10, 1, 8, 0)) {
                                            LOW32(storm_job_finished_state) = 2;
                                            goto LABEL_470;
                                        }
                                    }
                                    break;
                                case 2:
                                    if (job_entity_3) {
                                        if (amount_4 <= 320.0) {
                                            if (ped_vehicle) {
                                                current_storm_position_xy_3.m128_i32[0] = current_storm_target_position;
                                                if (get_ped_vehicle(job_entity_3, &current_storm_job_settings_4) &&
                                                    (entity_5 = get_entity_from_handle(&current_storm_job_settings_4),
                                                     entity_5 == get_entity_from_handle(&vector_41))) {
                                                    current_storm_job_table_11 = storm_job_table;
                                                    value_60 = 0;
                                                    pointer_2 = 0;
                                                    for (k = 0; k <= 1 && !pointer_2; ++k) {
                                                        value_61 = AT(uint16, current_storm_job_table_11, 60);
                                                        job_rank_6 = 0;
                                                        pointer_2 = 0;
                                                        while (value_61 != job_rank_6) {
                                                            current_storm_position_xy_3.m128_i32[0] = value_60;
                                                            data_table_record_15 = (float *)get_data_table_record_1517d9(
                                                                current_storm_job_table_11, 5u, job_rank_6);
                                                            amount_35 = sqrtf(
                                                                (float)((float)(*data_table_record_15 - *(float *)vector_43.m128d_f64) *
                                                                        (float)(*data_table_record_15 - *(float *)vector_43.m128d_f64)) +
                                                                (float)((float)(data_table_record_15[1] - vector_44.m128_f32[0]) *
                                                                        (float)(data_table_record_15[1] - vector_44.m128_f32[0])));
                                                            value_60 = LOW32(amount_35);
                                                            if (k || amount_35 >= 250.0) {
                                                                if (pointer_2 == 0 || current_storm_position_xy_3.m128_f32[0] > amount_35)
                                                                    pointer_2 = data_table_record_15;
                                                                else
                                                                    value_60 = current_storm_position_xy_3.m128_i32[0];
                                                            } else {
                                                                value_60 = current_storm_position_xy_3.m128_i32[0];
                                                            }
                                                            ++job_rank_6;
                                                        }
                                                    }
                                                    storm_job_finished_state = 0x100000003LL;
                                                    storm_road_spawn_point = *(uint64 *)pointer_2;
                                                    weather_int_2ec91c = *((uint32 *)pointer_2 + 2);
                                                    weather_int_2ec920 =
                                                        sqrtf((float)((float)(*pointer_2 - *(float *)vector_43.m128d_f64) *
                                                                      (float)(*pointer_2 - *(float *)vector_43.m128d_f64)) +
                                                              (float)((float)(pointer_2[1] - vector_44.m128_f32[0]) *
                                                                      (float)(pointer_2[1] - vector_44.m128_f32[0])));
                                                    remove_blip_if_possible(&storm_job_blip);
                                                    text_22 = translate_text("Shelter");
                                                    update_job_blip(&storm_job_blip, &storm_road_spawn_point, -1819893438, text_22);
                                                    text_23 = translate_text("THEY ARE IN");
                                                    text_24 = translate_text("Bring them to the shelter on the map");
                                                    push_job_message(text_23, text_24, 6.0);
                                                } else if (current_storm_position_xy_3.m128_f32[0] < 4.0 &&
                                                           get_distance_to_entity(job_entity_3, (float *)&value_75) < 18.0 &&
                                                           (uint32)is_ped_ready_for_task(job_entity_3)) {
                                                    if (!storm_chase_frame_counter)
                                                        goto LABEL_399;
                                                    value_52 = 360;
                                                    if (!is_frame_rate_high)
                                                        value_52 = 180;
                                                    if (menu_frame_counter - storm_phase_started_at > value_52) {
                                                    LABEL_399:
                                                        free_index = find_first_free_index(&vector_41);
                                                        wide_4 = *job_entity_3;
                                                        *(uint128 *)&vector_42.m256_f32[4] = *(uint128 *)vector_41.m256_f32;
                                                        *(uint128 *)vector_42.m256_f32 = wide_4;
                                                        value_70 = -1;
                                                        buffer_1[0] = free_index;
                                                        buffer_1[1] = 0x40000000;
                                                        buffer_1[2] = 1;
                                                        storm_phase_started_at = menu_frame_counter;
                                                        if (free_index < 0) {
                                                            text_27 = translate_text("No free seat for them");
                                                            set_game_text_translated(text_27);
                                                        } else {
                                                            value_53 = storm_chase_frame_counter++;
                                                            if (value_53 < 3)
                                                                call_native_no_result_buffer(NATIVE_TASK_ENTER_VEHICLE, &vector_42, 8);
                                                            else
                                                                call_two_point_native(job_entity_3, &vector_41, free_index);
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            remove_job_entities_of_kind(8);
                                            LOW32(storm_job_finished_state) = 1;
                                        }
                                    } else {
                                        if (ped_spawn_request_state) {
                                            value_42 = 2;
                                        } else {
                                            value_55 = 180;
                                            if (!is_frame_rate_high)
                                                value_55 = 90;
                                            value_42 = (menu_frame_counter - storm_phase_started_at < value_55) + 1;
                                        }
                                        LOW32(storm_job_finished_state) = value_42;
                                    }
                                    break;
                                case 3:
                                    if (!job_entity_3)
                                        goto LABEL_167;
                                    current_storm_position_xy_3.m128_i32[0] = current_storm_target_position;
                                    if (!get_ped_vehicle(job_entity_3, &current_storm_job_settings_4)) {
                                        get_entity_coords(job_entity_3, &storm_target_position);
                                        LOW32(storm_job_finished_state) = 2;
                                        storm_chase_frame_counter = 0;
                                        remove_blip_if_possible(&storm_job_blip);
                                        text_9 = translate_text("Stranded");
                                        current_storm_target_position_2 = &storm_target_position;
                                        value_24 = -784380772;
                                        goto LABEL_408;
                                    }
                                    amount_5 = *(float *)&storm_road_spawn_point;
                                    amount_6 = *((float *)&storm_road_spawn_point + 1);
                                    if (HIGH_INT32(storm_job_finished_state) <= 1 &&
                                        sqrtf((float)((float)(*(float *)&storm_road_spawn_point - *(float *)vector_43.m128d_f64) *
                                                      (float)(*(float *)&storm_road_spawn_point - *(float *)vector_43.m128d_f64)) +
                                              (float)((float)(*((float *)&storm_road_spawn_point + 1) - vector_44.m128_f32[0]) *
                                                      (float)(*((float *)&storm_road_spawn_point + 1) - vector_44.m128_f32[0]))) < 450.0) {
                                        if ((uint32)find_road_spawn_point(&storm_road_spawn_point, &storm_road_spawn_point, entity_position,
                                                                          150.0)) {
                                            HIGH32(storm_job_finished_state) = 2;
                                            text_9 = translate_text("Shelter");
                                            current_storm_target_position_2 = &storm_road_spawn_point;
                                            value_24 = -1819893438;
                                        LABEL_408:
                                            update_job_blip(&storm_job_blip, current_storm_target_position_2, value_24, text_9);
                                            break;
                                        }
                                        amount_5 = *(float *)&storm_road_spawn_point;
                                        amount_6 = *((float *)&storm_road_spawn_point + 1);
                                    }
                                    if (sqrtf((float)((float)(amount_5 - *(float *)vector_43.m128d_f64) *
                                                      (float)(amount_5 - *(float *)vector_43.m128d_f64)) +
                                              (float)((float)(amount_6 - vector_44.m128_f32[0]) *
                                                      (float)(amount_6 - vector_44.m128_f32[0]))) < 40.0 &&
                                        current_storm_position_xy_3.m128_f32[0] < 2.5 &&
                                        get_distance_to_entity(job_entity_3, (float *)&value_75) < 40.0 &&
                                        (uint32)is_ped_ready_for_task(job_entity_3)) {
                                        vector_38 = (Vec128)(uint32)weather_int_2ec920;
                                        vector_39 = (Vec128)0x459C4000u;
                                        vector_40.m128_i32[0] = 1140457472;
                                        vector_40.m128_i32[1] = 1140457472;
                                        vector_40.m128_i32[2] = 1140457472;
                                        vector_40.m128_i32[3] = 1140457472;
                                        vector_38.m128_f32[0] = (float)(*(float *)&weather_int_2ec920 * 0.5) + 500.0;
                                        vector_39.m128_i32[0] = minf(5000.0, vector_38.m128_f32[0]);
                                        value_62 =
                                            (int)v_blendvps(vector_39, vector_40, v_cmpltss(vector_38, (Vec128)0x43FA0000u)).m128_f32[0];
                                        call_native_int(NATIVE_TASK_LEAVE_ANY_VEHICLE, job_entity_3, 4, 0, 0, 0);
                                        storm_job_elapsed_total += value_62;
                                        value_63 = 300;
                                        if (!int_2ec1b4)
                                            value_63 = 0;
                                        *(float *)&storm_event_timer = (float)value_63 + *(float *)&storm_event_timer;
                                        text_25 = translate_text("RESCUED");
                                        append_string_capped_9 = append_string_capped(&vector_42, buffer_1, text_25);
                                        append_string_capped_10 = append_string_capped(append_string_capped_9, buffer_1, "  +$");
                                        format_number(append_string_capped_10, buffer_1, value_62, 1);
                                        text_26 = translate_text("They are safe now");
                                        push_job_message(&vector_42, text_26, 6.0);
                                        remove_blip_if_possible(&storm_job_blip);
                                        LOW32(storm_job_finished_state) = 4;
                                    LABEL_470:
                                        storm_phase_started_at = menu_frame_counter;
                                        storm_chase_frame_counter = 0;
                                    }
                                    break;
                                case 4:
                                    if (!job_entity_3 || storm_chase_frame_counter) {
                                        if (!job_entity_3) {
                                        LABEL_186:
                                            text_11 = 0;
                                            text_12 = 0;
                                            goto LABEL_187;
                                        }
                                    } else {
                                        value_25 = 240;
                                        if (!is_frame_rate_high)
                                            value_25 = 120;
                                        if (menu_frame_counter - storm_phase_started_at > value_25 &&
                                            (uint32)is_ped_ready_for_task(job_entity_3)) {
                                            storm_chase_frame_counter = 1;
                                            call_native_with_format(NATIVE_TASK_WANDER_WITH_FLAGS, job_entity_3, (uint8 *)"W", 4, 0);
                                        }
                                    }
                                    value_26 = 3600;
                                    if (!is_frame_rate_high)
                                        value_26 = 1800;
                                    if (menu_frame_counter - storm_phase_started_at > value_26 ||
                                        get_distance_to_entity(job_entity_3, (float *)&value_75) > 80.0)
                                        goto LABEL_186;
                                    break;
                                default:
                                    break;
                                }
                            }
                            value_2 = LOW8(amount_45);
                            LOW8(value_1) = vector_47.m128_i8[0];
                            value_4 = 30;
                        } else {
                            replace_job_message(0, 0);
                        }
                    }
                LABEL_189:
                    vector_3 = v_andnps(vector_45, vector_46);
                    vector_45 = vector_3;
                    if ((uint8)value_1) {
                        if (is_frame_rate_high)
                            value_4 = 60;
                        if (menu_frame_counter % value_4 == 5) {
                            current_storm_job_table = storm_job_table;
                            LOW8(amount_45) = value_2;
                            job_rank = get_job_rank(storm_job_table);
                            data_table_record_2 = (uint32 *)get_data_table_record_1517d9(current_storm_job_table, 3u, job_rank);
                            append_string_capped_2 = append_string_capped(weather_data_2ecac0, weather_data_2ecaf0,
                                                                          (uint8 *)(current_storm_job_table + *data_table_record_2));
                            append_string_capped_3 = append_string_capped(append_string_capped_2, weather_data_2ecaf0, ", ");
                            format_number_2 = format_number(append_string_capped_3, weather_data_2ecaf0, job_player_stats, 1);
                            text_13 = translate_text(" points");
                            append_string_capped(format_number_2, weather_data_2ecaf0, text_13);
                            if (!weather_int_2ec9b8 && !weather_int_2ec9d4 && !weather_int_2ec9f0) {
                                current_storm_job_table_2 = storm_job_table;
                                job_table_value = pick_job_table_value();
                                generate_job_offers(current_storm_job_table_2, job_table_value);
                            }
                            current_job_offer_table = (int *)&job_offer_table;
                            pointer_1 = &weather_data_2ecb20;
                            for (m = 0; m != 48; m += 16) {
                                value_27 = current_job_offer_table[2] == 0;
                                weather_data_2ecaf0[m] = 0;
                                if (value_27) {
                                    text_14 = translate_text("Taken");
                                    append_string_capped(pointer_1, (int64)(pointer_1 + 56), text_14);
                                } else {
                                    expand_message_template(pointer_1, (int64)(pointer_1 + 56), current_job_offer_table);
                                    format_money(&weather_data_2ecaf0[m], (int64)&weather_data_2ecaf0[m + 16], current_job_offer_table[4]);
                                }
                                current_job_offer_table += 7;
                                pointer_1 += 56;
                            }
                            storm_value_text = 0;
                            if (DWORD2(chosen_job_offer)) {
                                expand_message_template(aNoneTakeOneBel, &storm_chase_intensity, (int *)&chosen_job_offer);
                                value_2 = LOW8(amount_45);
                                if ((uint32)chosen_job_offer == 2)
                                    format_short_number_2 = (uint8 *)format_short_number(&storm_value_text, weather_data_2ecc00,
                                                                                         AS(vec_f4, *(float *)&int_2eca1c));
                                else
                                    format_short_number_2 =
                                        format_number(&storm_value_text, weather_data_2ecc00, (int64) * (float *)&int_2eca1c, 0);
                                append_string_capped_4 = append_string_capped(format_short_number_2, weather_data_2ecc00, " / ");
                                if ((uint32)chosen_job_offer == 2)
                                    format_short_number_3 = (uint8 *)format_short_number(append_string_capped_4, weather_data_2ecc00,
                                                                                         AS(vec_f4, (float)SDWORD2(chosen_job_offer)));
                                else
                                    format_short_number_3 =
                                        format_number(append_string_capped_4, weather_data_2ecc00, DWORD2(chosen_job_offer), 0);
                                format_short_number_4 = format_short_number_3;
                                text_16 = ", last storm";
                                if (SDWORD1(chosen_job_offer) >= 2)
                                    text_16 = ", 2 storms or more left";
                                text_17 = translate_text(text_16);
                                append_string_capped(format_short_number_4, weather_data_2ecc00, text_17);
                            } else {
                                text_15 = translate_text("None: take one below");
                                append_string_capped(aNoneTakeOneBel, &storm_chase_intensity, text_15);
                                value_2 = LOW8(amount_45);
                            }
                            format_money(weather_data_2ecc00, &weather_data_2ecc18, (int)*(float *)&storm_job_score);
                            format_money(weather_data_2ecc20, weather_data_2ecc30, storm_job_payout);
                            format_money(weather_data_2ecc30, &storm_job_money_earned, storm_job_money_earned);
                            format_number(weather_data_2ecc44, &int_2ecc50, HIGH32(job_player_stats), 1);
                            ++game_native_call_count;
                            vector_3.m128_u64[0] = vector_45.m128_u64[0];
                        }
                    }
                    if (!(uint32)storm_job_stage) {
                        if (!is_storm_job_finished && !value_2 && storm_job_request != 0) {
                            *(float *)&storm_job_clock = vector_45.m128_f32[0] + *(float *)&storm_job_clock;
                            current_storm_position_xy_3.m128_i32[0] = storm_job_clock;
                            data_table_record_3 = (uint32 *)get_data_table_record_1517d9(storm_job_table, 0xAu, storm_job_request - 1);
                            vector_3.m128_u64[0] = current_storm_position_xy_3.m128_u32[0];
                            if (current_storm_position_xy_3.m128_f32[0] > (float)((float)*data_table_record_3 * 60.0))
                                is_storm_job_finished = 1;
                        }
                        if (!is_storm_job_finished) {
                            LOW8(data_file_entry) = ((int64 (*)())update_storm_job)(&model_hash, &value_75, *(double *)vector_45.m128_u64,
                                                                                    *(double *)vector_3.m128_u64);
                            return data_file_entry;
                        }
                        if ((uint32)take_button_press(2) || !(uint32)get_unused_weather_hash((uint32 *)GAME_DB96D10) ||
                            !(uint32)get_unused_weather_hash((uint32 *)GAME_DB96D14)) {
                            is_storm_job_finished = 0;
                            storm_job_clock = 0;
                            text_18 = translate_text("The weather state could not be read");
                            LOW8(data_file_entry) = show_refusal_message(text_18);
                            return data_file_entry;
                        }
                        if (weather_int_2ecc60 <= 0) {
                            current_storm_job_table_10 = storm_job_table;
                            random_below_5 = get_random_below_1049e0(0x2710u);
                            job_table_value_2 = pick_job_table_value();
                            value_41 = 16;
                            if ((uint16)AT(uint32, current_storm_job_table_10, 28) < 0x10u)
                                value_41 = AT(uint32, current_storm_job_table_10, 28);
                            vector_44.m128_i32[0] = random_below_5;
                            vector_47.m128_i32[0] = job_table_value_2;
                            if (job_table_value_2 < 0)
                                job_table_value_3 = 1.0;
                            else
                                job_table_value_3 = (float)job_table_value_2;
                            value_54 = value_41;
                            job_rank_5 = 0;
                            vector_46.m128_f32[0] = job_table_value_3;
                            amount_30 = 0.0;
                            job_rank_3 = 0;
                            while (value_54 != job_rank_5) {
                                current_storm_position_xy_3.m128_f32[0] = amount_30;
                                data_table_record_14 = get_data_table_record_1517d9(current_storm_job_table_10, 1u, job_rank_5);
                                if ((AT(uint8, data_table_record_14, 8) & 1) != 0) {
                                    amount_31 = current_storm_position_xy_3.m128_f32[0];
                                    amount_32 = vector_46.m128_f32[0] * AT(float, data_table_record_14, 12);
                                } else {
                                    amount_31 = current_storm_position_xy_3.m128_f32[0];
                                    if (vector_47.m128_i32[0] < 0)
                                        amount_32 = 0.0;
                                    else
                                        amount_32 = AT(float, data_table_record_14, 12);
                                }
                                vector_42.m256_f32[job_rank_5] = amount_32;
                                amount_30 = amount_31 + amount_32;
                                if (amount_32 > 0.0)
                                    job_rank_3 = job_rank_5;
                                ++job_rank_5;
                            }
                            amount_33 = (float)vector_44.m128_u32[0] / 10000.0;
                            for (n = 0; value_54 != n; ++n) {
                                amount_34 = vector_42.m256_f32[n];
                                if (amount_34 > 0.0) {
                                    amount_33 = amount_33 - (float)(amount_34 / amount_30);
                                    if (amount_33 <= 0.0) {
                                        job_rank_3 = n;
                                        break;
                                    }
                                }
                            }
                        } else {
                            job_rank_3 = weather_int_2ecc60 - 1;
                        }
                        value_31 = 6;
                        current_storm_job_table_5 = storm_job_table;
                        value_71 = job_rank_3;
                        storm_job_settings = get_data_table_record_1517d9(storm_job_table, 1u, job_rank_3);
                        random_below = get_random_below_1049e0(AT(uint16, current_storm_job_table_5, 156));
                        value_32 = 0;
                        storm_job_title_text = (int64)get_data_string(current_storm_job_table_5, 17, random_below);
                        amount_39 = *((float *)&value_75 + 1);
                        amount_44 = *(float *)&value_75;
                        amount_40 = 0.0;
                        amount_41 = 0.0;
                        while (value_32 <= 0x1F && value_31) {
                            random_direction_2d(vector_42.m256_f32, vector_41.m256_f32);
                            random_below_2 = (float)(uint32)get_random_below_1049e0(0x258u) + 1600.0;
                            *(float *)vector_43.m128d_f64 = vector_42.m256_f32[0];
                            current_storm_position_xy_3.m128_f32[0] = (float)(vector_42.m256_f32[0] * random_below_2) + amount_44;
                            vector_44.m128_f32[0] = random_below_2;
                            amount_45 = vector_41.m256_f32[0];
                            vector_47.m128_f32[0] = (float)(vector_41.m256_f32[0] * random_below_2) + amount_39;
                            vector_46.m128_i32[0] = scale_job_reward(storm_job_table, storm_job_settings, 0);
                            is_point_excluded_2 = is_point_excluded(current_storm_position_xy_3.m128_f32[0], vector_47.m128_f32[0]);
                            value_33 =
                                is_point_excluded_2 +
                                is_point_excluded(vector_46.m128_f32[0] + current_storm_position_xy_3.m128_f32[0], vector_47.m128_f32[0]);
                            is_point_excluded_3 =
                                is_point_excluded(current_storm_position_xy_3.m128_f32[0] - vector_46.m128_f32[0], vector_47.m128_f32[0]);
                            value_34 =
                                value_33 + is_point_excluded_3 +
                                is_point_excluded(current_storm_position_xy_3.m128_f32[0], vector_46.m128_f32[0] + vector_47.m128_f32[0]);
                            value_35 = value_34 + is_point_excluded(current_storm_position_xy_3.m128_f32[0],
                                                                    vector_47.m128_f32[0] - vector_46.m128_f32[0]);
                            if (value_35 < value_31) {
                                value_31 = value_35;
                                amount_41 = vector_44.m128_f32[0] * *(float *)vector_43.m128d_f64;
                                amount_40 = vector_44.m128_f32[0] * amount_45;
                            }
                            ++value_32;
                        }
                        amount_10 = -1.0 / sqrtf((float)(amount_41 * amount_41) + (float)(amount_40 * amount_40));
                        *(float *)&storm_position_xy = amount_41 + amount_44;
                        *((float *)&storm_position_xy + 1) = amount_40 + amount_39;
                        *(float *)&storm_velocity_xy = amount_41 * amount_10;
                        *((float *)&storm_velocity_xy + 1) = amount_40 * amount_10;
                        weather_long_2ec0c0 = 0;
                        *(uint64 *)&weather_data_2ec0c8 = 1065353216;
                        weather_long_2ec0d0 = 0;
                        random_below_3 = get_random_below_1049e0(0x3E8u);
                        rotate_vector_2d((float *)&storm_velocity_xy, (float)((float)((float)random_below_3 / 1000.0) + -0.5) * 1.6);
                        storm_elapsed_seconds = 0;
                        storm_job_stage = 0x500000001LL;
                        long_2ec11c = 0;
                        LOW32(long_2ec10c) = 0;
                        storm_job_start_time = storm_job_score;
                        if ((uint32)(storm_job_finished_state - 1) < 2)
                            replace_job_message(0, 0);
                        weather_int_2ec108 = 0;
                        storm_countdown_values = 1086324736;
                        weather_long_2ec130 = 0;
                        write_log_line("storm: %s type %d at %d %d, %d of 5 spots wet", (const char *)storm_job_title_text, value_71,
                                       (int)*(float *)&storm_position_xy, (int)*((float *)&storm_position_xy + 1), value_31);
                        ++game_script_call_count;
                        vector_3.m128_i32[0] = vector_45.m128_i32[0];
                    }
                    *(float *)&storm_elapsed_seconds = vector_3.m128_f32[0] + *(float *)&storm_elapsed_seconds;
                    current_storm_job_settings = storm_job_settings;
                    current_storm_job_table_3 = storm_job_table;
                    if ((AT(uint8, storm_job_settings, 8) & 1) != 0) {
                        rotate_vector_2d(&weather_data_2ec0c8, vector_3.m128_f32[0] * 0.11);
                        rotate_vector_2d((float *)&storm_velocity_xy,
                                         (float)(*(float *)&weather_int_2ec0cc * 0.22) * vector_45.m128_f32[0]);
                        vector_3.m128_i32[0] = vector_45.m128_i32[0];
                    }
                    *(float *)&weather_long_2ec0d0 = *(float *)&weather_long_2ec0d0 - vector_3.m128_f32[0];
                    if (*(float *)&weather_long_2ec0d0 <= 0.0 &&
                        ((job_rank_2 = 0, scale_job_reward_2 = scale_job_reward(current_storm_job_table_3, current_storm_job_settings, 0),
                          amount_7 = AT(float, current_storm_job_settings, 20), weather_long_2ec0d0 = 0x40000000,
                          vector_46.m128_i32[0] = maxf(amount_7 * 40.0, maxf(350.0, scale_job_reward_2 * 1.5)),
                          (uint32)is_point_excluded(
                              (float)(vector_46.m128_f32[0] * *(float *)&storm_velocity_xy) + *(float *)&storm_position_xy,
                              (float)(vector_46.m128_f32[0] * *((float *)&storm_velocity_xy + 1)) + *((float *)&storm_position_xy + 1))) ||
                         (uint32)is_point_excluded(*(float *)&storm_position_xy, *((float *)&storm_position_xy + 1)))) {
                        while (1) {
                            value_28 = HIGH32(weather_long_2ec0d0);
                            if (job_rank_2 >= AT(uint16, current_storm_job_table_3, 84) || HIGH32(weather_long_2ec0d0))
                                break;
                            data_table_record_4 = (float *)get_data_table_record_1517d9(current_storm_job_table_3, 8u, job_rank_2);
                            wide_2 = *(uint32 *)data_table_record_4;
                            amount_8 = data_table_record_4[1];
                            current_storm_position_xy_3.m128_f32[0] = (float)(*(float *)&storm_velocity_xy * *(float *)&wide_2) -
                                                                      (float)(*((float *)&storm_velocity_xy + 1) * amount_8);
                            vector_47.m128_f32[0] = (float)(*(float *)&storm_velocity_xy * amount_8) +
                                                    (float)(*(float *)&wide_2 * *((float *)&storm_velocity_xy + 1));
                            if (!(uint32)is_point_excluded(
                                    (float)(current_storm_position_xy_3.m128_f32[0] * vector_46.m128_f32[0]) + *(float *)&storm_position_xy,
                                    (float)(vector_47.m128_f32[0] * vector_46.m128_f32[0]) + *((float *)&storm_position_xy + 1))) {
                                LOW32(weather_long_2ec0c0) = current_storm_position_xy_3.m128_i32[0];
                                HIGH32(weather_long_2ec0c0) = vector_47.m128_i32[0];
                                HIGH32(weather_long_2ec0d0) = 1;
                            }
                            ++job_rank_2;
                        }
                    } else {
                        value_28 = HIGH32(weather_long_2ec0d0);
                    }
                    if (value_28) {
                        current_storm_velocity_xy = (Vec128)(uint64)weather_long_2ec0c0;
                        vector_4.m128_i32[0] = HIGH32(storm_velocity_xy);
                        vector_4.m128_i32[1] = HIGH32(storm_velocity_xy);
                        vector_4.m128_i32[2] = (uint128)(uint64)storm_velocity_xy >> 96;
                        vector_4.m128_i32[3] = vector_4.m128_i32[2];
                        vector_5 = vector_4;
                        vector_5.m128_f32[0] = (float)(*(float *)&storm_velocity_xy * *((float *)&weather_long_2ec0c0 + 1)) -
                                               (float)(*((float *)&storm_velocity_xy + 1) * *(float *)&weather_long_2ec0c0);
                        vector_6 = vector_45;
                        vector_6.m128_f32[0] = vector_45.m128_f32[0] * 0.34999999;
                        LOW32(wide_1) = 0x80000000;
                        DWORD1(wide_1) = 0x80000000;
                        DWORD2(wide_1) = 0x80000000;
                        HIGH32(wide_1) = 0x80000000;
                        vector_7 = (Vec128)(*(uint128 *)&vector_6 ^ wide_1);
                        if ((float)((float)(*(float *)&weather_long_2ec0c0 * *(float *)&storm_velocity_xy) +
                                    (float)(*((float *)&storm_velocity_xy + 1) * *((float *)&weather_long_2ec0c0 + 1))) <= 0.0 ||
                            vector_6.m128_f32[0] <= vector_5.m128_f32[0] || vector_5.m128_f32[0] <= vector_7.m128_f32[0]) {
                            rotate_vector_2d((float *)&storm_velocity_xy,
                                             v_blendvps(vector_6, vector_7, v_cmpltss(vector_5, (Vec128)0LL)).m128_f32[0]);
                            current_storm_velocity_xy = (Vec128)(uint64)storm_velocity_xy;
                        } else {
                            storm_velocity_xy = weather_long_2ec0c0;
                            HIGH32(weather_long_2ec0d0) = 0;
                        }
                    } else {
                        current_storm_velocity_xy = (Vec128)(uint64)storm_velocity_xy;
                    }
                    vector_8.m128_i32[0] = AT(uint32, current_storm_job_settings, 20);
                    vector_8.m128_i32[1] = vector_8.m128_i32[0];
                    vector_8.m128_i32[2] = vector_8.m128_i32[0];
                    vector_8.m128_i32[3] = vector_8.m128_i32[0];
                    vector_9.m128_i32[0] = vector_45.m128_i32[0];
                    vector_9.m128_i32[1] = vector_45.m128_i32[0];
                    vector_9.m128_i32[2] = vector_45.m128_i32[0];
                    vector_9.m128_i32[3] = vector_45.m128_i32[0];
                    vector_10 = v_fmadd213ps(vector_9, v_mulps(current_storm_velocity_xy, vector_8), (Vec128)(uint64)storm_position_xy);
                    storm_position_xy = vector_10.m128_u64[0];
                    current_storm_job_settings_2 = storm_job_settings;
                    vector_46 = (Vec128)value_75;
                    current_storm_position_xy_3 = v_subps((Vec128)value_75, vector_10);
                    remaining_time_fraction = AS(double, get_remaining_time_fraction(storm_job_settings, *(float *)&storm_elapsed_seconds));
                    vector_47.m128_i32[0] = LOW32(remaining_time_fraction);
                    value_29 = 0;
                    storm_distance_to_player =
                        sqrtf((float)(current_storm_position_xy_3.m128_f32[0] * current_storm_position_xy_3.m128_f32[0]) +
                              AS_FLOAT(v_mulps(current_storm_position_xy_3, current_storm_position_xy_3).m128_i32[1]));
                    current_storm_job_table_4 = storm_job_table;
                    current_storm_position_xy_3.m128_f32[0] =
                        *(float *)&storm_distance_to_player / maxf(*(float *)&remaining_time_fraction, 0.050000001);
                    while (value_29 != 5) {
                        scale_job_reward_3 = scale_job_reward(current_storm_job_table_4, current_storm_job_settings_2, value_29);
                        if (current_storm_position_xy_3.m128_f32[0] <= scale_job_reward_3)
                            break;
                        ++value_29;
                    }
                    HIGH32(storm_job_stage) = value_29;
                    if (vector_47.m128_f32[0] <= 0.0) {
                        is_storm_job_finished = 0;
                        end_storm_job((float *)&value_75);
                        LOW8(data_file_entry) = (uint8)append_string(storm_chase_status_text, data_265828);
                        ++game_native_call_count;
                        return data_file_entry;
                    }
                    current_job_weather_state = job_weather_state;
                    if (value_29 < 5 && job_weather_state == 0) {
                        if ((*(uint64 *)GAME_DB96D30) >= 0)
                            goto LABEL_297;
                        job_previous_weather = get_unused_weather_hash((uint32 *)GAME_DB96D10);
                        unused_weather_hash = get_unused_weather_hash((uint32 *)GAME_DB96D14);
                        job_weather_hash = unused_weather_hash;
                        amount_9 = (*(uint64 *)GAME_DB96D18);
                        job_weather_blend = (*(uint64 *)GAME_DB96D18);
                        weather_type_set_by_menu = (*(uint64 *)GAME_DB96D4C);
                        if ((*(uint64 *)GAME_DB96D4C) < 0) {
                            value_30 = 0;
                        } else {
                            unused_weather_hash_2 = get_unused_weather_hash((uint32 *)GAME_DB96D4C);
                            amount_9 = *(float *)&job_weather_blend;
                            value_30 = unused_weather_hash_2;
                            unused_weather_hash = job_weather_hash;
                        }
                        has_job_changed_weather = value_30;
                        if (amount_9 < 0.5)
                            unused_weather_hash = job_previous_weather;
                        int_2ec158 = unused_weather_hash;
                        if ((*(uint64 *)GAME_D4B56B8))
                            value_36 = (*(uint64 *)GAME_D4B56B0);
                        else
                            value_36 = -1082130432;
                        weather_int_2ec160 = value_36;
                        weather_int_2ec164 = (*(uint64 *)GAME_DB96F94);
                        if ((*(uint64 *)GAME_E090A10))
                            value_37 = (int)(*(uint64 *)GAME_E090A14);
                        else
                            value_37 = -1;
                        weather_int_2ec168 = value_37;
                        value_38 = 0;
                        weather_int_2ec16c = (*(uint64 *)GAME_E090A11);
                        while (value_38 != 3) {
                            *((uint32 *)&storm_job_table + value_38 + 54) = get_weather_value_version(value_38);
                            ++value_38;
                        }
                        current_job_weather_state = job_previous_weather != 0 && job_weather_hash != 0;
                        job_weather_state = current_job_weather_state;
                        weather_changed_elsewhere_bits = 0;
                        weather_int_2ec148 = -1;
                        storm_stage_pair = 0x500000005LL;
                        storm_strength_factor = 1065353216;
                    }
                    if (current_job_weather_state) {
                        current_storm_strength_factor = (Vec128)(uint32)storm_strength_factor;
                        vector_11 = (Vec128)0x3F800000u;
                        job_rank_4 = HIGH32(storm_job_stage);
                        value_39 = *(float *)&storm_strength_factor < 1.0 || HIGH32(storm_stage_pair) != HIGH32(storm_job_stage);
                        if (HIGH32(storm_job_stage) == HIGH32(storm_stage_pair)) {
                            job_rank_4 = HIGH32(storm_stage_pair);
                        } else {
                            if (HIGH32(storm_job_stage) == (uint32)storm_stage_pair) {
                                wide_3 = 0x3F800000u;
                                *(float *)&wide_3 = 1.0 - *(float *)&storm_strength_factor;
                                current_storm_strength_factor =
                                    (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)(uint32)storm_strength_factor, (Vec128)0x3F800000u)) &
                                             wide_3);
                            } else {
                                current_storm_strength_factor = AS(Vec128, 0u);
                            }
                            LOW32(storm_stage_pair) = HIGH32(storm_stage_pair);
                            HIGH32(storm_stage_pair) = HIGH32(storm_job_stage);
                        }
                        current_storm_strength_factor.m128_f32[0] =
                            (float)(vector_45.m128_f32[0] * 0.34999999) + current_storm_strength_factor.m128_f32[0];
                        vector_11.m128_i32[0] = minf(1.0, current_storm_strength_factor.m128_f32[0]);
                        vector_12 = v_andnps(v_cmpltss(current_storm_strength_factor, (Vec128)0), vector_11);
                        storm_strength_factor = vector_12.m128_i32[0];
                        if (value_39 || menu_frame_counter % 0x96u == 7) {
                            current_storm_job_table_6 = storm_job_table;
                            current_storm_position_xy_3 = vector_12;
                            data_table_record_5 = (float *)get_data_table_record_1517d9(storm_job_table, 0, storm_stage_pair);
                            data_table_record_6 = (float *)get_data_table_record_1517d9(current_storm_job_table_6, 0, job_rank_4);
                            vector_47.m128_i32[0] = AT(uint32, storm_job_settings, 28);
                            was_weather_changed_elsewhere_2 = was_weather_changed_elsewhere();
                            if (was_weather_changed_elsewhere_2 || !has_job_changed_weather) {
                                if (!was_weather_changed_elsewhere_2) {
                                    job_setting_value_2 = get_job_setting_value(storm_stage_pair);
                                    job_setting_value_3 = get_job_setting_value(HIGH32(storm_stage_pair));
                                    set_weather_mix(job_setting_value_2, job_setting_value_3, 1u, current_storm_position_xy_3.m128_f32[0]);
                                }
                            } else if (weather_int_2ec148 != HIGH32(storm_stage_pair)) {
                                job_setting_value = get_job_setting_value(HIGH32(storm_stage_pair));
                                set_weather_now(job_setting_value);
                                weather_type_set_by_menu = (*(uint64 *)GAME_DB96D4C);
                            }
                            weather_int_2ec148 = HIGH32(storm_stage_pair);
                            apply_weather_value(0, 0,
                                                (float)((float)((float)(data_table_record_6[5] - data_table_record_5[5]) *
                                                                current_storm_position_xy_3.m128_f32[0]) +
                                                        data_table_record_5[5]) *
                                                    vector_47.m128_f32[0]);
                            apply_weather_value(1u, 0,
                                                (float)((float)(data_table_record_6[6] - data_table_record_5[6]) *
                                                        current_storm_position_xy_3.m128_f32[0]) +
                                                    data_table_record_5[6]);
                            vector_12 = (Vec128)0x41400000u;
                            vector_12.m128_i32[0] =
                                minf(12.0, (float)((float)((float)((float)(data_table_record_6[4] - data_table_record_5[4]) *
                                                                   current_storm_position_xy_3.m128_f32[0]) +
                                                           data_table_record_5[4]) *
                                                   (float)((float)(vector_47.m128_f32[0] * 0.40000001) + 0.60000002)) +
                                               0.5);
                            apply_weather_value(2u, 1, v_cvtdq2ps(v_cvttps2dq(vector_12)).m128_f32[0]);
                            vector_12.m128_i32[0] = storm_strength_factor;
                            job_rank_4 = HIGH32(storm_stage_pair);
                        }
                        if (job_rank_4 == 5 && vector_12.m128_f32[0] >= 1.0)
                            restore_job_weather();
                    }
                LABEL_297:
                    current_storm_job_table_7 = storm_job_table;
                    data_table_record_7 = get_data_table_record_1517d9(storm_job_table, 0, HIGH32(storm_job_stage));
                    if (AT(float, data_table_record_7, 28) > 0.0 && *(float *)&storm_strength_factor > 0.5) {
                        *((float *)&storm_elapsed_seconds + 1) = *((float *)&storm_elapsed_seconds + 1) - vector_45.m128_f32[0];
                        if (*((float *)&storm_elapsed_seconds + 1) <= 0.0) {
                            data_table_record_8 = data_table_record_7;
                            vector_13 = vector_1;
                            vector_13.m128_f32[0] = (float)(uint32)get_random_below_1049e0(0xC8u) + 60.0;
                            current_storm_position_xy_3 = vector_13;
                            random_direction_2d(&amount_42, &amount_43);
                            get_camera_position_rotation(entity_position, &amount_37);
                            amount_11 = 1.0 / (float)(sqrtf((float)(amount_37 * amount_37) + (float)(amount_38 * amount_38)) + 0.001);
                            amount_12 = amount_37 * amount_11;
                            amount_13 = amount_38 * amount_11;
                            amount_37 = amount_37 * amount_11;
                            amount_38 = amount_38 * amount_11;
                            if (storm_passed_count >= 2) {
                                vector_44.m128_f32[0] = amount_13;
                                vector_47.m128_f32[0] = amount_12;
                                if ((uint32)get_random_below_1049e0(0x64u) <= 0x40) {
                                    amount_14 =
                                        (float)((float)((float)(uint32)get_random_below_1049e0(0x3E8u) / 1000.0) + -0.5) * 0.69999999;
                                    amount_15 = (float)(vector_47.m128_f32[0] * amount_14) + vector_44.m128_f32[0];
                                    amount_16 = vector_47.m128_f32[0] - (float)(vector_44.m128_f32[0] * amount_14);
                                    amount_17 = 1.0 / sqrtf((float)(amount_16 * amount_16) + (float)(amount_15 * amount_15));
                                    amount_42 = amount_16 * amount_17;
                                    amount_43 = amount_15 * amount_17;
                                }
                                if (storm_passed_count >= 2 && (float)((float)(vector_47.m128_f32[0] * amount_42) +
                                                                       (float)(vector_44.m128_f32[0] * amount_43)) > 0.866) {
                                    current_storm_job_table_8 = storm_job_table;
                                    *(uint64 *)&current_storm_job_settings_4 = storm_job_settings;
                                    *((uint64 *)&current_storm_job_settings_4 + 1) = JOIN64(storm_passed_count, HIGH32(storm_job_stage));
                                    value_72 = 1;
                                    current_storm_distance_to_player_2 = storm_distance_to_player;
                                    value_73 = 1120272384;
                                    value_74 = 0;
                                    vector_47.m128_u64[0] = (uint64)translate_text("MONEY SHOT");
                                    text_19 = translate_text("Lightning");
                                    text_20 = translate_text(" m away caught on camera");
                                    ++int_2ec1b0;
                                    vector_46.m128_u64[0] = (uint64)text_20;
                                    *(float *)&storm_job_score = *(float *)&storm_job_score + 500.0;
                                    storm_intensity_level = minf(1.5, *(float *)&storm_intensity_level + 0.60000002);
                                    append_string_capped_5 = append_string_capped(&vector_42, buffer_2, text_19);
                                    append_string_capped_6 = append_string_capped(append_string_capped_5, buffer_2, " ");
                                    value_40 = 0;
                                    format_number_3 =
                                        format_number(append_string_capped_6, buffer_2, (int64)current_storm_position_xy_3.m128_f32[0], 0);
                                    append_string_capped(format_number_3, buffer_2, vector_46.m128_u64[0]);
                                    append_string_capped_7 = append_string_capped(&vector_41, &vector_42, vector_47.m128_u64[0]);
                                    append_string_capped_8 = append_string_capped(append_string_capped_7, &vector_42, "  +$");
                                    format_number(append_string_capped_8, &vector_42, 0x1F4u, 0);
                                    push_job_message(&vector_41, &vector_42, 4.0);
                                    while (value_40 <= 2 && int_2ec1b4) {
                                        generate_chat_line(current_storm_job_table_8, (uint32 *)&current_storm_job_settings_4, 4, 2, 0);
                                        ++value_40;
                                    }
                                    vector_46 = (Vec128)value_75;
                                }
                            }
                            vector_14 = (Vec128)LOW32(amount_42);
                            vector_15.m128_i32[0] = current_storm_position_xy_3.m128_i32[0];
                            vector_15.m128_i32[1] = current_storm_position_xy_3.m128_i32[0];
                            vector_15.m128_i32[2] = current_storm_position_xy_3.m128_i32[0];
                            vector_15.m128_i32[3] = current_storm_position_xy_3.m128_i32[0];
                            vector_14.m128_f32[1] = amount_43;
                            *(Vec128 *)vector_42.m256_f32 = v_movlhps(v_fmadd213ps(vector_15, vector_14, vector_46), (Vec128)value_76);
                            call_native_no_result_buffer(NATIVE_FORCE_LIGHTNING_STRIKE_AT_COORDS, &vector_42, 2);
                            current_storm_position_xy_3.m128_f32[0] =
                                AT(float, data_table_record_8, 28) * AT(float, storm_job_settings, 32);
                            *((float *)&storm_elapsed_seconds + 1) =
                                (float)((float)((float)(uint32)get_random_below_1049e0(0x320u) / 1000.0) + 0.60000002) *
                                current_storm_position_xy_3.m128_f32[0];
                            current_storm_job_table_7 = storm_job_table;
                        }
                    }
                    current_storm_job_settings_3 = storm_job_settings;
                    scale_job_reward_4 = scale_job_reward(current_storm_job_table_7, storm_job_settings, 0);
                    current_storm_distance_to_player = (Vec128)(uint32)storm_distance_to_player;
                    vector_16 = (Vec128)0x3F800000u;
                    vector_44.m128_f32[0] = scale_job_reward_4;
                    value_43 = scale_job_reward_4 < *(float *)&storm_distance_to_player;
                    vector_17 = (Vec128)0x3F800000u;
                    if (value_43) {
                        current_storm_position_xy_3.m128_i32[0] = storm_distance_to_player;
                        scale_job_reward_5 = scale_job_reward(current_storm_job_table_7, current_storm_job_settings_3, 1);
                        current_storm_distance_to_player = (Vec128)current_storm_position_xy_3.m128_u32[0];
                        vector_18 = (Vec128)current_storm_position_xy_3.m128_u32[0];
                        vector_18.m128_f32[0] = current_storm_position_xy_3.m128_f32[0] - vector_44.m128_f32[0];
                        amount_18 = (float)(current_storm_position_xy_3.m128_f32[0] - vector_44.m128_f32[0]) /
                                    (float)(scale_job_reward_5 - vector_44.m128_f32[0]);
                        vector_19 = vector_18;
                        vector_19.m128_f32[0] = amount_18;
                        vector_20 = (Vec128)0x3F800000u;
                        vector_20.m128_f32[0] = (float)(1.0 - minf(1.0, amount_18)) * 0.60000002;
                        vector_21.m128_i32[0] = 1058642330;
                        vector_21.m128_i32[1] = 1058642330;
                        vector_21.m128_i32[2] = 1058642330;
                        vector_21.m128_i32[3] = 1058642330;
                        vector_17 = v_blendvps(vector_20, vector_21, v_cmpltss(vector_19, (Vec128)0));
                        vector_16 = (Vec128)0x3F800000u;
                    }
                    current_storm_position_xy_3 = vector_17;
                    vector_22 = vector_16;
                    vector_22.m128_f32[0] = vector_16.m128_f32[0] / current_storm_distance_to_player.m128_f32[0];
                    vector_23.m128_i32[0] = 1065353216;
                    vector_23.m128_i32[1] = 1065353216;
                    vector_23.m128_i32[2] = 1065353216;
                    vector_23.m128_i32[3] = 1065353216;
                    vector_24 = v_cmpltss(vector_16, current_storm_distance_to_player);
                    vector_25.m128_i32[0] = -1105618534;
                    vector_25.m128_i32[1] = -1105618534;
                    vector_25.m128_i32[2] = -1105618534;
                    vector_25.m128_i32[3] = -1105618534;
                    vector_22.m128_i32[0] = v_blendvps(vector_23, vector_22, vector_24).m128_u32[0];
                    vector_22.m128_i32[1] = vector_22.m128_i32[0];
                    vector_22.m128_i32[2] = vector_22.m128_i32[0];
                    vector_22.m128_i32[3] = vector_22.m128_i32[0];
                    vector_46 = v_mulps(vector_22, v_subps(vector_46, (Vec128)(uint64)storm_position_xy));
                    vector_47 =
                        v_fmadd231ps(v_mulps(v_shufps(vector_46, vector_46, 225), vector_25), vector_46, (Vec128)(*(int128 *)0x242270LL));
                    memset(&vector_42, 0, sizeof(vector_42));
                    value_44 = AT(uint32, current_storm_job_settings_3, 8);
                    ped_vehicle_2 = get_ped_vehicle(&model_hash, &current_storm_job_settings_4);
                    amount_19 = *(double *)vector_45.m128_u64;
                    ped_vehicle_3 = ped_vehicle_2;
                    *(float *)&weather_int_2ec108 = *(float *)&weather_int_2ec108 - vector_45.m128_f32[0];
                    if ((value_44 & 1) != 0) {
                        current_storm_position_xy = current_storm_position_xy_3;
                        if (*(float *)&storm_distance_to_player >= 450.0)
                            value_45 = 3 * (*(float *)&storm_distance_to_player < 1600.0);
                        else
                            value_45 = 1;
                    } else {
                        current_storm_position_xy = current_storm_position_xy_3;
                        value_45 = 2 * (current_storm_position_xy_3.m128_f32[0] >= 0.5);
                    }
                    vector_26.m128_i32[0] = 1066683649;
                    vector_26.m128_i32[1] = 1066683649;
                    vector_26.m128_i32[2] = 1066683649;
                    vector_26.m128_i32[3] = 1066683649;
                    storm_job_mode = value_45;
                    vector_27 = v_mulps(vector_47, vector_26);
                    if ((value_45 & 1) != 0 && !is_weapon_test_blocked) {
                        *(float *)&storm_chase_intensity = vector_44.m128_f32[0] / 26.0;
                        int_2ecc70 = storm_position_xy;
                        amount_20 = AT(float, storm_job_settings, 20);
                        *(float *)&int_2ecc78 = amount_20 * *(float *)&storm_velocity_xy;
                        *(float *)&int_2ecc7c = amount_20 * *((float *)&storm_velocity_xy + 1);
                    }
                    vector_30.m128_i32[1] = 0;
                    vector_29.m128_i32[0] = vector_27.m128_i32[1];
                    *(uint64 *)((char *)vector_29.m128_u64 + 4) = JOIN64(vector_27.m128_u32[3], vector_27.m128_u32[1]);
                    vector_29.m128_i32[3] = vector_27.m128_i32[3];
                    vector_28 = vector_29;
                    vector_30.m128_f32[0] = (float)(current_storm_position_xy.m128_f32[0] * 10.0) + 12.0;
                    weather_int_2ecc88 = value_76;
                    tornado_center_position = value_75;
                    tornado_direction_vector = v_shufps(vector_27, vector_27, 225).m128_u64[0];
                    weather_int_2ecc94 = vector_30.m128_i32[0];
                    if (HIGH32(weather_long_2ec130)) {
                        value_46 = HIGH32(weather_long_2ec130) + 1;
                        HIGH32(weather_long_2ec130) = value_46;
                        if (value_46 == 8) {
                            vector_30.m128_u64[0] = vector_46.m128_u64[0];
                            vector_47 = vector_27;
                            vector_46 = vector_29;
                            amount_21 = (float)(vector_30.m128_f32[0] * 24.0) + (float)(vector_29.m128_f32[0] * 12.0);
                            vector_30.m128_f32[0] = (float)(24.0 * vector_30.m128_f32[1]) + (float)(vector_27.m128_f32[0] * 12.0);
                            set_entity_velocity(&model_hash, 0, amount_21, vector_30.m128_f32[0], 12.0);
                            vector_28 = vector_46;
                            vector_27 = vector_47;
                            current_storm_position_xy = current_storm_position_xy_3;
                            amount_19 = *(double *)vector_45.m128_u64;
                            value_46 = HIGH32(weather_long_2ec130);
                        }
                        value_47 = 0;
                        if (value_46 < 61)
                            value_47 = value_46;
                    } else {
                        value_47 = 0;
                    }
                    HIGH32(weather_long_2ec130) = value_47;
                    if ((value_44 & 1) != 0) {
                        if (!ped_vehicle_3 && !value_47 && *(float *)&weather_int_2ec108 <= 0.0 &&
                            (float)(vector_44.m128_f32[0] * 0.40000001) > *(float *)&storm_distance_to_player) {
                            set_ped_packed_value(&model_hash, 4000);
                            HIGH32(weather_long_2ec130) = 1;
                            weather_int_2ec108 = 1110704128;
                            call_native_with_arguments(NATIVE_SET_CONTROL_SHAKE, 3u, 0, 900, 255, 0);
                            goto LABEL_367;
                        }
                    } else {
                        if (current_storm_position_xy.m128_f32[0] >= 0.40000001) {
                            vector_31.m128_i32[0] = 1051931443;
                            vector_31.m128_i32[1] = 1051931443;
                            vector_31.m128_i32[2] = 1051931443;
                            vector_31.m128_i32[3] = 1051931443;
                            vector_32.m128_i32[0] = 1065353216;
                            vector_32.m128_i32[1] = 1065353216;
                            vector_32.m128_i32[2] = 1065353216;
                            vector_32.m128_i32[3] = 1065353216;
                            *(float *)&storm_countdown_values =
                                *(float *)&storm_countdown_values -
                                (float)(*(float *)&amount_19 *
                                        v_blendvps(vector_31, vector_32, v_cmpless((Vec128)0x3F733333u, current_storm_position_xy))
                                            .m128_f32[0]);
                            if (*(float *)&storm_countdown_values <= 0.0) {
                                vector_47 = vector_27;
                                vector_46 = vector_28;
                                *(float *)&storm_countdown_values =
                                    (float)((float)(uint32)get_random_below_1049e0(0x50u) * 0.1) + 7.4000001;
                                HIGH32(storm_countdown_values) = 1068708659;
                                LOW32(weather_long_2ec130) = 1;
                                call_native_with_arguments(
                                    NATIVE_SET_CONTROL_SHAKE, 3u, 0, 900,
                                    (int64)(float)(current_storm_position_xy_3.m128_f32[0] * 255.0) |
                                        ((int64)(float)(current_storm_position_xy_3.m128_f32[0] * 255.0) >> 63) &
                                            (int64)(float)((float)(current_storm_position_xy_3.m128_f32[0] * 255.0) - 9.223372e18),
                                    0);
                                call_native_with_arguments(NATIVE_SHAKE_GAMEPLAY_CAM, 2u, 147211845,
                                                           AS_UINT32(current_storm_position_xy_3.m128_f32[0] * 0.30000001), 0, 0);
                                vector_28 = vector_46;
                                vector_27 = vector_47;
                                current_storm_position_xy.m128_i32[0] = current_storm_position_xy_3.m128_i32[0];
                                amount_19 = *(double *)vector_45.m128_u64;
                            }
                        }
                        vector_33 = (Vec128)HIGH32(storm_countdown_values);
                        vector_30 = AS(Vec128, 0u);
                        if (*((float *)&storm_countdown_values + 1) > 0.0) {
                            *((float *)&storm_countdown_values + 1) = *((float *)&storm_countdown_values + 1) - *(float *)&amount_19;
                            vector_33.m128_f32[0] = (float)((float)(vector_33.m128_f32[0] - *(float *)&amount_19) / -1.4) + 1.0;
                            vector_34 = vector_33;
                            vector_34.m128_f32[0] = (float)(vector_33.m128_f32[0] * 4.0) * (float)(1.0 - vector_33.m128_f32[0]);
                            vector_30 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_33, (Vec128)0x3F800000u)) & *(uint128 *)&vector_34);
                        }
                        value_48 = (uint32)weather_long_2ec130 != 0 && vector_30.m128_f32[0] > 0.85000002;
                        if (!ped_vehicle_3) {
                            if (value_48 && *(float *)&weather_int_2ec108 <= 0.0) {
                                random_below_6 = get_random_below_1049e0(0x64u);
                                vector_37.m128_i32[0] = 1113325568;
                                vector_37.m128_i32[1] = 1113325568;
                                vector_37.m128_i32[2] = 1113325568;
                                vector_37.m128_i32[3] = 1113325568;
                                amount_19 = *(double *)vector_45.m128_u64;
                                current_storm_position_xy_2 = current_storm_position_xy_3;
                                current_storm_position_xy_2.m128_f32[0] = current_storm_position_xy_3.m128_f32[0] * 15.0;
                                vector_30 = v_cmpless((Vec128)0x3F733333u, current_storm_position_xy_3);
                                if (random_below_6 <
                                    (uint32)(int64)v_blendvps(current_storm_position_xy_2, vector_37, vector_30).m128_f32[0]) {
                                    set_ped_packed_value(&model_hash, 2500);
                                    amount_19 = *(double *)vector_45.m128_u64;
                                    weather_int_2ec108 = 1096810496;
                                }
                            }
                            value_50 = 0;
                            if (!value_48)
                                value_50 = weather_long_2ec130 & 1;
                            LOW32(weather_long_2ec130) = value_50;
                            goto LABEL_374;
                        }
                        if (current_storm_position_xy.m128_f32[0] >= 0.02 && !(menu_frame_counter % 3u)) {
                            vector_46 = vector_28;
                            vector_47 = vector_27;
                            *(uint128 *)vector_41.m256_f32 = current_storm_job_settings_4;
                            *(uint64 *)&vector_41.m256_f32[4] = 0;
                            vector_44 = vector_30;
                            call_native_with_result(NATIVE_GET_ENTITY_VELOCITY, &vector_41, 3, (char *)&vector_42);
                            amount_22 = vector_42.m256_f32[1];
                            amount_23 = vector_42.m256_f32[0];
                            amount_24 = vector_42.m256_f32[2];
                            value_49 = weather_long_2ec130 & 1;
                            vector_35 = (Vec128)LOW32(vector_42.m256_f32[1]);
                            vector_35.m128_f32[0] =
                                (float)(sqrtf((float)(amount_24 * amount_24) +
                                              (float)((float)(amount_23 * amount_23) + (float)(amount_22 * amount_22))) +
                                        -4.0) /
                                15.0;
                            vector_36 = (Vec128)0x3F800000u;
                            vector_36.m128_i32[0] = minf(1.0, vector_35.m128_f32[0]);
                            amount_25 = 0.0;
                            LOW32(amount_26) = v_andnps(v_cmpltss(vector_35, (Vec128)0), vector_36).m128_u32[0];
                            if (value_48)
                                amount_25 = current_storm_position_xy_3.m128_f32[0] * 5.5;
                            amount_19 = *(double *)vector_45.m128_u64;
                            if (value_48)
                                value_49 = 0;
                            LOW32(weather_long_2ec130) = value_49;
                            amount_27 = (float)((float)((float)((float)(current_storm_position_xy_3.m128_f32[0] * 1.6) *
                                                                (float)((float)(vector_44.m128_f32[0] * 1.5) + 0.80000001)) *
                                                        3.0) *
                                                vector_45.m128_f32[0]) +
                                        amount_25;
                            amount_28 = amount_27 * amount_26;
                            if (storm_hit_state) {
                                current_storm_position_xy_3.m128_i32[0] = LOW32(vector_42.m256_f32[2]);
                                vector_44.m128_i32[0] = LOW32(vector_42.m256_f32[1]);
                                *(float *)vector_43.m128d_f64 = vector_42.m256_f32[0];
                                amount_45 = amount_27 * amount_26;
                                data_table_record_11 = get_data_table_record_1517d9(storm_job_table, 2u, storm_hit_state - 1);
                                amount_23 = *(float *)vector_43.m128d_f64;
                                amount_22 = vector_44.m128_f32[0];
                                amount_24 = current_storm_position_xy_3.m128_f32[0];
                                amount_19 = *(double *)vector_45.m128_u64;
                                amount_28 = amount_45 * AT(float, data_table_record_11, 20);
                            }
                            vector_30.m128_u64[0] = vector_47.m128_u64[0];
                            if (amount_28 > 0.0) {
                                vector_30.m128_f32[0] = (float)(amount_28 * vector_47.m128_f32[0]) + amount_22;
                                set_entity_velocity(&current_storm_job_settings_4, 0,
                                                    (float)(amount_28 * vector_46.m128_f32[0]) + amount_23, vector_30.m128_f32[0],
                                                    amount_24);
                            LABEL_367:
                                amount_19 = *(double *)vector_45.m128_u64;
                            }
                        }
                    }
                LABEL_374:
                    ((int64 (*)())update_storm_job)(&model_hash, &value_75, amount_19, *(double *)vector_30.m128_u64);
                    LOW32(data_file_entry) = menu_frame_counter / 0x3Cu;
                    if (menu_frame_counter % 0x3Cu == 11) {
                        LOW32(amount_29) = HIGH32(storm_position_xy);
                        HIGH32(amount_29) = HIGH32(storm_position_xy);
                        *(uint64 *)&current_storm_job_settings_4 = storm_position_xy;
                        current_storm_position_xy_3 = (Vec128)(uint64)storm_position_xy;
                        value_51 = 0;
                        if ((uint32)get_ground_height_at(entity_position, *(double *)&storm_position_xy, amount_29, 1000.0))
                            value_51 = LOW32(entity_position[0]);
                        vector_47.m128_i32[0] = value_51;
                        DWORD2(current_storm_job_settings_4) = value_51;
                        if (storm_area_blip && does_blip_exist((uint32)storm_area_blip)) {
                            set_blip_position(storm_area_blip, &current_storm_job_settings_4);
                        } else {
                            storm_area_blip = add_blip_at_position(0x9A7FB0BF, &current_storm_job_settings_4);
                            call_native_with_arguments(NATIVE_SET_BLIP_SPRITE, 3u, (uint32)storm_area_blip, 1868768955, 0, 0);
                            set_blip_name(storm_area_blip, storm_job_title_text);
                        }
                        if (storm_target_blip && does_blip_exist((uint32)storm_target_blip)) {
                            set_blip_position(storm_target_blip, &current_storm_job_settings_4);
                        } else {
                            *(uint64 *)vector_42.m256_f32 = 3012174784LL;
                            scale_job_reward_6 = scale_job_reward(storm_job_table, storm_job_settings, 4);
                            memset(&vector_41, 0, sizeof(vector_41));
                            *(uint64 *)&vector_42.m256_f32[6] = LOW32(scale_job_reward_6);
                            value_70 = 0;
                            *(uint64 *)&vector_42.m256_f32[2] = current_storm_position_xy_3.m128_u64[0];
                            *(uint64 *)&vector_42.m256_f32[4] = vector_47.m128_u32[0];
                            call_native_with_result(NATIVE_BLIP_ADD_FOR_RADIUS, &vector_42, 5, (char *)&vector_41);
                            storm_target_blip = LOW32(vector_41.m256_f32[0]);
                        }
                        data_table_record_12 = get_data_table_record_1517d9(storm_job_table, 0, HIGH32(storm_job_stage));
                        utf8_string = copy_utf8_string(storm_chase_status_text, &storm_job_mode, storm_job_title_text);
                        utf8_string_2 = copy_utf8_string(utf8_string, &storm_job_mode, " ");
                        utf8_string_3 = copy_utf8_string(utf8_string_2, &storm_job_mode, storm_job_table + *(uint32 *)storm_job_settings);
                        utf8_string_4 = copy_utf8_string(utf8_string_3, &storm_job_mode, "  ");
                        data_table_record_13 = (uint32 *)(storm_job_settings + 4LL * HIGH_INT32(storm_job_stage) + 68);
                        if (HIGH_INT32(storm_job_stage) >= 5LL)
                            data_table_record_13 = (uint32 *)data_table_record_12;
                        utf8_string_5 = copy_utf8_string(utf8_string_4, &storm_job_mode, storm_job_table + *data_table_record_13);
                        data_file_entry = (int64)copy_utf8_string(utf8_string_5, &storm_job_mode, "  ");
                        if ((int64)&storm_job_mode - data_file_entry >= 13) {
                            append_number_2 = append_number((uint8 *)data_file_entry, (int)*(float *)&storm_distance_to_player);
                            LOW8(data_file_entry) = (uint8)append_string(append_number_2, " m");
                        }
                    }
                    return data_file_entry;
                }
                job_entity = (int128 *)find_job_entity_by_kind(7);
                entity_2 = get_entity_from_handle(&storm_job_ped_handle);
                if (get_ped_vehicle(&model_hash, &vector_42))
                    entity_3 = get_entity_from_handle(&vector_42) == entity_2;
                else
                    entity_3 = 0;
                if (entity_2)
                    distance_to_entity = get_distance_to_entity(&storm_job_ped_handle, (float *)&value_75);
                else
                    distance_to_entity = 0.0;
                current_storm_position_xy_3.m128_f32[0] = distance_to_entity;
                if (entity_3 || entity_2 == 0 || (uint32)storm_driver_task_state == 1 ||
                    !get_entity_coords(&storm_job_ped_handle, &vector_41)) {
                    remove_blip_if_possible(&storm_job_extra_blip);
                    current_storm_driver_task_state = storm_driver_task_state;
                    if (entity_2 == 0 && (uint32)storm_driver_task_state != 0) {
                        if ((uint32)storm_driver_task_state == 1 && *(uint32 *)job_spawn_shared_state) {
                        LABEL_115:
                            if ((uint32)is_entity_vehicle(entity_2)) {
                                if (!ped_spawn_request_state) {
                                    data_table_record = (int64 *)get_data_table_record_1517d9(storm_job_table, 0xBu, 0);
                                    if ((uint32)request_ped_spawn(*data_table_record, 1, 7, 4))
                                        LOW32(storm_driver_task_state) = 2;
                                }
                            }
                        } else {
                        LABEL_145:
                            remove_job_entities_of_kind(7);
                        LABEL_146:
                            LOW32(storm_driver_task_state) = 0;
                        }
                        goto LABEL_147;
                    }
                } else {
                    text_4 = translate_text("Chase vehicle");
                    update_job_blip(&storm_job_extra_blip, &vector_41, -473301995, text_4);
                    current_storm_driver_task_state = storm_driver_task_state;
                }
                switch (current_storm_driver_task_state) {
                case 1:
                    goto LABEL_115;
                case 2:
                    if (job_entity) {
                        LOW32(storm_driver_task_state) = 3;
                        storm_job_step_started_at = menu_frame_counter;
                        goto LABEL_112;
                    }
                    if (ped_spawn_request_state)
                        goto LABEL_147;
                    goto LABEL_146;
                case 3:
                    get_entity_speed(&storm_job_ped_handle);
                    value_19 = 0;
                    if (distance_to_entity < 1.0)
                        value_19 = HIGH32(storm_driver_task_state) + 1;
                    HIGH32(storm_driver_task_state) = value_19;
                    if (entity_3 || job_entity == 0 || current_storm_position_xy_3.m128_f32[0] <= 14.0) {
                        if (!job_entity) {
                        LABEL_139:
                            storm_driver_task_state = 4;
                            storm_job_step_started_at = menu_frame_counter;
                            text_5 = translate_text("CHASE VEHICLE");
                            text_6 = translate_text("It is here: drive into the storm");
                            push_job_message(text_5, text_6, 6.0);
                            goto LABEL_147;
                        }
                    } else if (value_19 < 4 || current_storm_position_xy_3.m128_f32[0] >= 30.0) {
                        value_20 = 2700;
                        if (!is_frame_rate_high)
                            value_20 = 1350;
                        if (menu_frame_counter - storm_job_step_started_at > value_20 &&
                            (uint32)find_road_spawn_point((int64 *)&value_75, &current_storm_job_settings_4, entity_position, 60.0)) {
                            set_entity_position(&storm_job_ped_handle, *(float *)&current_storm_job_settings_4,
                                                *((float *)&current_storm_job_settings_4 + 1),
                                                *((float *)&current_storm_job_settings_4 + 2) + 0.5, entity_position[0]);
                            storm_job_step_started_at = menu_frame_counter;
                        } else if ((uint32)is_entity_vehicle(entity_2) && (uint32)is_ped_ready_for_task(job_entity) &&
                                   (HIGH_INT32(storm_driver_task_state) > 15 ||
                                    sqrtf((float)((float)(*(float *)&value_75 - *(float *)&storm_ped_destination) *
                                                  (float)(*(float *)&value_75 - *(float *)&storm_ped_destination)) +
                                          (float)((float)(*((float *)&value_75 + 1) - *((float *)&storm_ped_destination + 1)) *
                                                  (float)(*((float *)&value_75 + 1) - *((float *)&storm_ped_destination + 1)))) > 20.0)) {
                            call_native_int(NATIVE_SET_VEHICLE_HANDBRAKE, &storm_job_ped_handle, 3, 0, 0, 0);
                            call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, &storm_job_ped_handle, 5, 1, 1, 0);
                        LABEL_112:
                            send_ped_to_point(job_entity, &value_75);
                        }
                    LABEL_147:
                        LOW8(value_1) = vector_47.m128_i8[0];
                        value_4 = 30;
                        goto LABEL_148;
                    }
                    if (!(uint32)is_ped_ready_for_task(job_entity))
                        goto LABEL_147;
                    call_native_int(NATIVE_TASK_LEAVE_ANY_VEHICLE, job_entity, 4, 0, 0, 0);
                    goto LABEL_139;
                case 4:
                    if (!job_entity || HIGH32(storm_driver_task_state)) {
                        if (!job_entity)
                            goto LABEL_145;
                    } else {
                        value_21 = 180;
                        if (!is_frame_rate_high)
                            value_21 = 90;
                        if (menu_frame_counter - storm_job_step_started_at > value_21 && (uint32)is_ped_ready_for_task(job_entity)) {
                            HIGH32(storm_driver_task_state) = 1;
                            call_native_with_format(NATIVE_TASK_WANDER_WITH_FLAGS, job_entity, (uint8 *)"W", 4, 0);
                        }
                    }
                    value_22 = 2400;
                    if (!is_frame_rate_high)
                        value_22 = 1200;
                    if (menu_frame_counter - storm_job_step_started_at > value_22 ||
                        get_distance_to_entity(job_entity, (float *)&value_75) > 60.0)
                        goto LABEL_145;
                    goto LABEL_147;
                default:
                    goto LABEL_147;
                }
            }
            if (is_storm_job_finished && !(uint32)storm_job_stage) {
                data_file_status_text = get_data_file_status_text("storm");
                LOW8(data_file_entry) = (uint8)copy_utf8_string(storm_chase_status_text, &storm_job_mode, data_file_status_text);
            }
        }
    }
    return data_file_entry;
}

// Probably: swaps entries of a game visual table according to the chosen mode.
char apply_timecycle_override(void) {
    uint64 game_global_pointer, value_11, value_13, m, value_19, value_26, value_27, jj;
    int64 game_global_pointer_2, value_2, value_5, value_6, i, value_7, kk, value_8, value_9, value_10, j, k, value_12, value_16;
    int64 n, value_17, value_18, value_20, ii, value_22, value_23, game_global_pointer_3, value_25, current_timecycle_modifier_data_2,
        value_29, value_30, value_31, game_global_pointer_4;
    int64 value_35, value_36, value_37, value_38, value_39, value_40, value_43, value_44, value_45, game_global_pointer_5;
    bool value_1, value_3, value_28, value_46;
    int current_timecycle_applied_modifier, current_timecycle_last_modifier_id, value_4, current_timecycle_applied_modifier_2, value_14,
        value_15, value_24, value_32, value_33, value_34, value_41, value_42;
    uint32 value_21;
    uint32 *current_timecycle_modifier_data;
    float *pointer_1;
    uint32 *pointer_2;
    int64 *pointer_3;
    uint32 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    int *pointer_7;
    uint64 *pointer_8;

    game_global_pointer = read_game_global_pointer(GAME_DB96A38);
    game_global_pointer_2 = read_game_global_pointer(GAME_DB96A18);
    value_1 = 1;
    if (!integrity_block_frame)
        value_1 = is_menu_shutting_down != 0;
    if (weather_override_mode == 1)
        current_timecycle_applied_modifier = 5;
    else
        current_timecycle_applied_modifier = int_2ef07c;
    current_timecycle_last_modifier_id = timecycle_last_modifier_id;
    if (timecycle_last_modifier_id != weather_int_2f62b0 || current_timecycle_applied_modifier != weather_int_2f62b4) {
        current_timecycle_last_modifier_id = timecycle_last_modifier_id;
        weather_int_2f62b4 = current_timecycle_applied_modifier;
        weather_int_2f62b0 = timecycle_last_modifier_id;
        weather_int_2f62c0 = menu_frame_counter;
    }
    if (value_1) {
        timecycle_applied_modifier = 0;
        timecycle_applied_strength = 0;
        int_2ebfa4 = 0;
        current_timecycle_applied_modifier = 0;
        current_timecycle_last_modifier_id = 0;
    } else if ((uint32)(menu_frame_counter - weather_int_2f62c0) <= 0x13) {
        current_timecycle_last_modifier_id = timecycle_applied_strength;
        current_timecycle_applied_modifier = timecycle_applied_modifier;
    } else {
        timecycle_applied_strength = current_timecycle_last_modifier_id;
        timecycle_applied_modifier = current_timecycle_applied_modifier;
    }
    value_2 = (*(uint64 *)GAME_DB96A00);
    value_45 = 0;
    value_3 = int_2ec080 != 0 && !value_1;
    value_4 = 0;
    if (!value_3)
        value_4 = weather_data_27e770[current_timecycle_last_modifier_id];
    game_global_pointer_5 = game_global_pointer_2;
    current_timecycle_applied_modifier_2 = 8 * value_3;
    if (current_timecycle_applied_modifier)
        current_timecycle_applied_modifier_2 = current_timecycle_applied_modifier;
    value_46 = (uint32)(current_timecycle_applied_modifier_2 - 1) < 9 && game_global_pointer_2 != 0;
    value_5 = value_45;
    value_6 = weather_long_2f62d0;
    if (value_46)
        value_5 = game_global_pointer_5 + (uint32)(368 * current_timecycle_applied_modifier_2) + 5520;
    value_45 = value_5;
    if (game_global_pointer_5 != weather_long_2f62d0 || game_global_pointer != weather_long_2f62d8) {
        current_timecycle_modifier_data = (uint32 *)timecycle_modifier_data;
        for (i = 512; i; --i)
            *current_timecycle_modifier_data++ = 0;
        weather_long_2f62d8 = game_global_pointer;
        if (game_global_pointer_5 != value_6) {
            weather_long_2f62c8 = 0;
            weather_long_2f62d0 = game_global_pointer_5;
        }
    }
    if (value_46 && value_3 && game_global_pointer != 0 && (uint32)(value_2 - 1) < 0x100 && (*(uint64 *)GAME_DB96A04) == 25 &&
        AT(uint32, game_global_pointer_5, 4784) == 1974067816 && AT(float, game_global_pointer_5, 5080) == 0.0099999998) {
        pointer_1 = (float *)(value_45 + 296);
        if (AT(float, game_global_pointer_5, 5084) != 0.5)
            pointer_1 = 0;
    } else {
        pointer_1 = 0;
    }
    value_7 = weather_long_2f62c8;
    if ((float *)weather_long_2f62c8 != pointer_1) {
        if (weather_long_2f62c8 && *(float *)weather_long_2f62c8 == 0.025 && AT(float, weather_long_2f62c8, 4) == 0.5) {
            *(uint32 *)weather_long_2f62c8 = 0;
            AT(uint32, value_7, 4) = 0;
        }
        weather_long_2f62c8 = 0;
        if (pointer_1 && *pointer_1 == 0.0 && pointer_1[1] == 0.0) {
            pointer_1[1] = 0.5;
            *pointer_1 = 0.025;
            weather_long_2f62c8 = (int64)pointer_1;
        }
    }
    LOW8(kk) = (uint32)(value_2 - 1) < 0x100;
    if (((uint8)kk & (game_global_pointer != 0)) == 1) {
        value_8 = long_2f62e8;
        value_9 = 56 * value_2;
        value_10 = 0;
        pointer_2 = (uint32 *)long_2f62e8;
        while (value_9 != value_10) {
            if (!value_4) {
                if (*pointer_2) {
                    *(uint32 *)(game_global_pointer + value_10 + 20) = *pointer_2;
                    *pointer_2 = 0;
                }
            }
            ++pointer_2;
            value_10 += 56;
        }
        if (weather_long_2f6320 != game_global_pointer) {
            for (j = 0; j != 6; j += 2)
                timecycle_saved_entries[j] = 0;
            weather_long_2f6320 = game_global_pointer;
        }
        pointer_3 = &value_43;
        for (k = 0; k != 24; k += 8) {
            pointer_4 = *(uint32 **)((char *)&weather_data_222780 + k);
            *(uint32 *)pointer_3 = *pointer_4;
            pointer_3 = (int64 *)((char *)pointer_3 + 4);
        }
        value_11 = game_global_pointer + value_9;
        value_12 = 0;
        value_44 = value_8;
        while (value_12 != 3) {
            value_13 = timecycle_saved_entries[2 * value_12];
            if (value_13) {
                pointer_5 = &timecycle_saved_entries[2 * value_12];
                value_14 = 0;
                for (m = 0; m < 3 && value_3; ++m) {
                    value_15 = value_14;
                    if (game_global_pointer + 56LL * *((uint32 *)&value_43 + m) == value_13)
                        value_15 = 1;
                    if (*((uint32 *)&value_43 + m) < (uint32)value_2)
                        value_14 = value_15;
                }
                if (!value_14) {
                    if (value_13 >= game_global_pointer && value_13 < value_11) {
                        if (AT(uint32, value_13, 4) == 1302725659)
                            AT(uint32, value_13, 4) = *((uint32 *)pointer_5 + 2);
                        if (AT(uint32, value_13, 20) == 411189259)
                            AT(uint32, value_13, 20) = *((uint32 *)pointer_5 + 3);
                    }
                    *pointer_5 = 0;
                }
            }
            ++value_12;
        }
        value_16 = value_44;
        if (value_3) {
            for (n = 0; n != 3; ++n) {
                value_17 = *((uint32 *)&value_43 + n);
                if ((uint32)value_17 < (uint32)value_2) {
                    value_18 = 0;
                    pointer_6 = 0;
                    value_19 = game_global_pointer + 56 * value_17;
                    while (value_18 != 6) {
                        value_20 = timecycle_saved_entries[value_18];
                        if (value_20 == value_19)
                            goto LABEL_90;
                        if (!value_20)
                            pointer_6 = &timecycle_saved_entries[value_18];
                        value_18 += 2;
                    }
                    if (pointer_6) {
                        *pointer_6 = value_19;
                        *((uint32 *)pointer_6 + 2) = AT(uint32, value_19, 4);
                        *((uint32 *)pointer_6 + 3) = AT(uint32, value_19, 20);
                        AT(uint32, value_19, 4) = 1302725659;
                        AT(uint32, value_19, 20) = 411189259;
                    }
                }
            LABEL_90:;
            }
        }
        for (ii = 0; ii != 3; ++ii) {
            value_21 = *((uint32 *)&value_43 + ii);
            if ((value_21 & 0x80000000) == 0 && value_21 < (uint32)value_2 && value_4) {
                value_22 = value_21;
                value_23 = 56LL * value_21;
                if (!*(uint32 *)(value_16 + 4 * value_22)) {
                    value_24 = *(uint32 *)(game_global_pointer + value_23 + 20);
                    if (value_24 != value_4)
                        *(uint32 *)(value_16 + 4 * value_22) = value_24;
                }
                *(uint32 *)(game_global_pointer + value_23 + 20) = value_4;
            }
        }
        value_40 = value_43;
        value_42 = (*(uint64 *)GAME_DB96D30);
        LOW32(value_44) = int_2ebfa4;
        game_global_pointer_3 = read_game_global_pointer(GAME_DB96A58);
        if (game_global_pointer_5) {
            value_25 = 0;
            if (AT(uint32, game_global_pointer_5, 8464) == -787013753)
                value_25 = game_global_pointer_5 + 8464;
        } else {
            value_25 = 0;
        }
        current_timecycle_modifier_data_2 = timecycle_modifier_data;
        value_26 = 64;
        if ((*(uint64 *)GAME_DB96A54) < 0x40u)
            value_26 = (*(uint64 *)GAME_DB96A54);
        value_27 = 0;
        value_28 = !value_46 && value_25 != 0;
        LOW32(game_global_pointer_5) = -1;
        while (value_28 && value_27 < 4) {
            value_29 = *((uint32 *)&value_40 + value_27);
            if ((uint32)value_29 < (uint32)value_2) {
                value_30 = 56 * value_29;
                pointer_7 = *(int **)(timecycle_modifier_data + 8 * value_29);
                if (pointer_7 || (pointer_7 = *(int **)(game_global_pointer + value_30 + 40)) != 0) {
                    value_31 = value_25;
                    value_32 = value_44;
                    for (jj = 0; game_global_pointer_3 && jj < value_26; ++jj) {
                        if (*(uint32 *)(game_global_pointer_3 + 8 * jj) == value_32)
                            value_32 = *(uint32 *)(game_global_pointer_3 + 8 * jj + 4);
                    }
                    if (value_32 && *(uint32 *)(game_global_pointer + 56 * value_29) == value_32) {
                        value_33 = *(uint32 *)(game_global_pointer + value_30 + 12);
                        value_25 = value_31;
                        if (value_33) {
                            if (value_33 != 61572534) {
                                value_34 = *pointer_7;
                                if (*pointer_7 == -1562687585 || value_34 == 1089428433 || value_34 == 1821962894 || value_34 == 1495122906)
                                    LOW32(game_global_pointer_5) = *((uint32 *)&value_40 + value_27);
                            }
                        }
                    } else {
                        value_25 = value_31;
                    }
                }
            }
            ++value_27;
        }
        game_global_pointer_4 = (uint32)game_global_pointer_5;
        value_35 = 0;
        pointer_8 = (uint64 *)(game_global_pointer + 40);
        while (value_2 != value_35) {
            value_36 = *(uint64 *)(current_timecycle_modifier_data_2 + 8 * value_35);
            if (!value_46 && value_36 != 0 && game_global_pointer_4 != value_35) {
                *pointer_8 = value_36;
                *(uint64 *)(current_timecycle_modifier_data_2 + 8 * value_35) = 0;
            }
            ++value_35;
            pointer_8 += 7;
        }
        for (kk = 0; kk != 4; ++kk) {
            value_37 = *((uint32 *)&value_40 + kk);
            if ((uint32)value_37 < (uint32)value_2) {
                value_38 = value_25;
                if ((uint32)value_37 == (uint32)game_global_pointer_5 || (value_38 = value_45, kk != 3)) {
                    if (value_38) {
                        value_39 = *(uint64 *)(game_global_pointer + 56 * value_37 + 40);
                        if (value_39) {
                            if (value_39 != value_38 && !*(uint64 *)(current_timecycle_modifier_data_2 + 8 * value_37))
                                *(uint64 *)(current_timecycle_modifier_data_2 + 8 * value_37) = value_39;
                            *(uint64 *)(game_global_pointer + 56 * value_37 + 40) = value_38;
                        }
                    }
                }
            }
        }
    }
    return kk;
}

// Applies the chosen timecycle modifier, cloud size and strength. Careful: this C does not know where the
// original gets pf, rdx from; the ELF uses the exact code.
// clang-format off
int  update_timecycle_and_clouds(vec_f4 _XMM0_in, double amount_1, vec_f4 _XMM2_in, vec_f4 _XMM3_in)
{
  __int64 _RDX;
  __int64 _R9;
  Vec128 _XMM4;
  Vec128 _XMM5;
  Vec128 _XMM1;
  Vec128 _XMM0 = {.f4 = _XMM0_in};
  Vec128 _XMM2 = {.f4 = _XMM2_in};
  Vec128 _XMM3 = {.f4 = _XMM3_in};
  int128 wide_1, current_cloud_saved_value_3, wide_2, wide_3, wide_4;
  int value_1, current_timecycle_strength_percent, current_cloud_saved_value, value_3, current_cloud_saved_value_2, value_4, current_world_engine_state_mode, value_7, value_9, value_10, value_12, value_14, value_16, value_17;
  int value_21, value_24, value_25, value_26, value_29, value_31, value_40, value_55, current_world_engine_state_mode_2, value_56, value_57;
  char value_2, value_8;
  int value_5;
  int64 value_6, registry_entry_value, value_15, value_18, value_19, value_20, value_22, value_23, i, value_27, value_28, value_30, value_32;
  int64 value_33, value_35, value_36, value_37, value_38, current_cloud_settings_data, game_global_pointer, value_39, game_global_pointer_2, value_42, current_cloud_settings_data_2, value_43, j, value_44;
  int64 k, value_46, value_47, current_cloud_settings_data_3, value_50, m, value_51, value_52, text_5, color_pair, value_53;
  uint32 value_11, value_41, value_45, value_48;
  uint64 value_13, value_49, value_58;
  float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, current_cloud_height_setting, current_cloud_amount_setting;
  bool value_34;
  int64 value_54;
  uint16 *pointer_1;
  uint32 *pointer_2;
  int *pointer_3;
  float *pointer_4;
  float *pointer_5;
  uint8 *text;
  float *pointer_6;
  char *text_1;
  char *text_2;
  uint128 *registry_entry_value_2;
  uint32 *pointer_7;
  uint32 *pointer_8;
  uint8 *text_3;
  char *registry_entry_value_3;
  char *text_4;
  uint64 buffer_1[98];
  uint8 buffer_2[8];
  uint8 buffer_3[40];
  char *text_6;

  // Never set in the original either: leftovers of the registers.
  memset_zero(wide_1);
  value_8 = 0;
  value_1 = 100;
  if ( integrity_block_frame || is_menu_shutting_down )
  {
    reset_zombie_counters();
    clear_zombie_switches();
    value_2 = 1;
    current_timecycle_strength_percent = 100;
  }
  else
  {
    current_timecycle_strength_percent = timecycle_strength_percent;
    value_2 = 0;
  }
  if ( (uint32)(current_timecycle_strength_percent - 201) >= 0xFFFFFF69 )
    value_1 = current_timecycle_strength_percent;
  current_cloud_saved_value = cloud_saved_value;
  if ( !cloud_saved_value && value_1 == 100 )
    goto LABEL_24;
  _XMM0 = AS(Vec128, (*(uint64 *)0xC245270));
  value_3 = 0;
  __asm { vucomiss xmm0, cs:int_23fd10 }
  if ( !__SETP__(0, 0) )
  {
    _XMM0 = AS(Vec128, (*(uint64 *)0xC245274));
    __asm { vucomiss xmm0, cs:int_24005c }
    _XMM0 = AS(Vec128, (*(uint64 *)0xC245278));
    __asm { vucomiss xmm0, cs:int_240034 }
    value_3 = v_cmpeqss((Vec128)0x44480000u, (Vec128)(*(uint64 *)0xC245280)).m128_u8[0] & 1;
  }
  _RDX = 203706976;
  current_cloud_saved_value_2 = 100;
  if ( cloud_saved_value )
    current_cloud_saved_value_2 = cloud_saved_value;
  _R9 = 0;
  current_cloud_saved_value_3 = wide_1;
  *(float *)&current_cloud_saved_value_3 = (float)current_cloud_saved_value_2;
  while ( _R9 != 12 )
  {
    _XMM2 = AS(Vec128, current_cloud_saved_value_3);
    *(float *)&_XMM2 = (float)(*(float *)&current_cloud_saved_value_3 * *(float *)((char *)&weather_data_27e7c4 + _R9)) / 100.0;
    __asm { vucomiss xmm2, dword ptr [rdx+r9] }
    value_3 = 0;
    if ( __SETP__(_R9, 12) )
      value_3 = 0;
    _R9 += 4;
  }
  if ( value_1 != current_cloud_saved_value_2 || !value_3 )
  {
    for ( i = 0; i != 12; i += 4 )
    {
      if ( value_3 )
      {
        AT(float, i, 203706976) = (float)((float)value_1 * *(float *)((char *)&weather_data_27e7c4 + i)) / 100.0;
      }
      else if ( current_cloud_saved_value )
      {
        _XMM4 = AS(Vec128, AT(uint32, i, 203706976));
        _XMM5 = AS(Vec128, *(uint32 *)((char *)&weather_data_27e7c4 + i));
        *(float *)&_XMM5 = (float)(*(float *)((char *)&weather_data_27e7c4 + i) * (float)current_cloud_saved_value) / 100.0;
        __asm { vucomiss xmm4, xmm5 }
      }
    }
  }
  value_4 = value_1;
  if ( !value_3 )
    value_4 = 0;
  current_world_engine_state_mode = 0;
  if ( value_1 == 100 )
    value_4 = 0;
  cloud_saved_value = value_4;
  if ( value_3 )
  {
LABEL_24:
    current_world_engine_state_mode = 0;
    value_5 = 0;
    if ( value_2 )
      goto LABEL_26;
    goto LABEL_25;
  }
  timecycle_strength_percent = 100;
  value_5 = 0;
  ++option_change_revision;
  if ( !value_2 )
  {
    text = translate_text("Cloud size unavailable");
    show_refusal_message(text);
LABEL_25:
    current_world_engine_state_mode = world_engine_state_mode;
    value_5 = is_weather_pad_bit_one != 0;
  }
LABEL_26:
  if ( ((uint8)is_cloud_change_active & (current_world_engine_state_mode == 0)) == 1 )
  {
    value_54 = weather_byte_2f6329 == 0;
    call_native_guarded(112722192, &value_54, 1u, buffer_3);
    is_cloud_change_active = 0;
  }
  value_6 = 0;
  value_55 = weather_int_2f6334;
  value_56 = weather_int_2f6338;
  pointer_1 = (uint16 *)&weather_data_27e790;
  value_7 = weather_int_2f6338 | weather_int_2f6334 | weather_int_2f633c;
  pointer_2 = &weather_data_2f6340;
  while ( value_6 != 26 )
  {
    _XMM0 = AS(Vec128, *(uint32 *)(4LL * *pointer_1 + 0xDB99580));
    if ( !_bittest(&value_7, value_6) )
    {
      __asm { vucomiss xmm0, xmm0 }
      if ( !value_8 )
        *pointer_2 = AS(uint32, _XMM0);
    }
    ++value_6;
    ++pointer_1;
    ++pointer_2;
  }
  current_world_engine_state_mode_2 = current_world_engine_state_mode;
  if ( value_2 )
  {
    weather_int_2f63ac = 0;
    value_9 = value_55;
    value_10 = value_56;
    LOW32(registry_entry_value) = 0;
    value_11 = 0;
    goto LABEL_112;
  }
  value_58 = 0;
  value_12 = 0;
  if ( is_weather_pad_bit_two )
    value_12 = ((*(uint64 *)0x9200000834) >> 7) & 1;
  weather_int_2f63ac = value_12;
  value_13 = 0;
  LOW32(text_6) = int_2ef070;
  value_14 = int_2cb184;
  while ( 1 )
  {
    value_15 = (int)value_58;
    if ( value_13 == 4 )
      break;
    color_pair = get_color_pair(value_13);
    if ( (uint32)color_pair && ((uint32)text_6 == 0 || value_13 != 1) )
    {
      value_16 = 0;
      if ( value_13 >= 2 )
        value_16 = 1065353216;
      value_17 = weather_data_242c78[value_13];
      value_18 = 12 * value_15;
      value_19 = value_15 << 32;
      pointer_3 = (int *)((char *)buffer_1 + value_18);
      pointer_4 = (float *)((char *)&buffer_1[1] + value_18 + 4);
      value_20 = 0;
      while ( value_20 != 3 )
      {
        amount_2 = (float)*((int *)&color_pair + value_20 + 1);
        value_21 = value_17 + value_20++;
        value_19 += 0x100000000LL;
        pointer_4 += 3;
        *(pointer_3 - 2) = value_21;
        *((float *)pointer_3 - 1) = amount_2 / 255.0;
        *pointer_3 = value_16;
        pointer_3 += 3;
      }
      if ( value_13 == 1 )
      {
        value_58 = (uint32)(value_58 + 4);
        value_22 = 12 * (value_19 >> 32);
        amount_3 = (float)int_2cb814;
        *(uint32 *)((char *)&buffer_1[-1] + value_22) = 461;
        *(float *)((char *)&text_5 + value_22 + 4) = amount_3;
        *(uint32 *)((char *)buffer_1 + value_22) = 0;
      }
      else if ( value_13 == 3 )
      {
        value_58 = (uint32)(value_58 + 9);
        value_23 = 0;
        while ( value_23 != 3 )
        {
          amount_4 = (float)*((int *)&color_pair + value_23 + 1);
          *((uint32 *)pointer_4 - 5) = value_23 | 0x248;
          value_24 = value_23++ + 593;
          amount_5 = amount_4 / 255.0;
          *(pointer_4 - 4) = amount_5;
          *(pointer_4 - 3) = 0.0;
          *((uint32 *)pointer_4 - 2) = value_24;
          *(pointer_4 - 1) = amount_5;
          *pointer_4 = 0.0;
          pointer_4 += 6;
        }
      }
      else
      {
        value_58 = (uint32)value_58 + 3LL;
      }
    }
    ++value_13;
  }
  if ( (uint32)text_6 )
  {
    amount_6 = 0.0;
    pointer_5 = (float *)&buffer_1[-1] + 3 * (int)value_58;
    *(uint32 *)pointer_5 = 461;
LABEL_68:
    value_25 = value_58;
    pointer_5[1] = amount_6;
    pointer_5[2] = 0.0;
    value_58 = (uint32)(value_25 + 1);
    goto LABEL_69;
  }
  if ( value_14 != 100 )
  {
    amount_6 = (float)((float)value_14 * 1.5) / 100.0;
    pointer_5 = (float *)&buffer_1[-1] + 3 * (int)value_58;
    *(uint32 *)pointer_5 = 459;
    goto LABEL_68;
  }
LABEL_69:
  if ( (uint32)(int_2ef074 - 1) <= 5 )
  {
    value_26 = weather_data_27e7d0[2 * int_2ef074 + 1];
    amount_7 = (float)weather_data_27e7d0[2 * int_2ef074];
    value_27 = 12LL * (int)value_58;
    value_58 = (uint32)(value_58 + 2);
    *(uint32 *)((char *)&buffer_1[-1] + value_27) = 1145;
    *(float *)((char *)&text_5 + value_27 + 4) = amount_7;
    *(uint64 *)((char *)buffer_1 + value_27) = 0x47A00000000LL;
    *(float *)((char *)&buffer_1[1] + value_27) = (float)value_26;
    *(uint32 *)((char *)&buffer_1[1] + value_27 + 4) = 0;
  }
  LOW32(registry_entry_value) = 0;
  value_57 = 0;
  if ( (uint32)(cloud_height_setting - 2001) >= 0xFFFFF84D )
  {
    current_cloud_height_setting = (float)cloud_height_setting;
    if ( weather_override_mode == 1 )
    {
      _XMM1 = AS(Vec128, (uint32)int_2ef05c);
      _XMM2 = AS(Vec128, 0u);
      value_57 = 0;
      __asm { vucomiss xmm1, xmm2 }
      _XMM2 = AS(Vec128, 0x461C4000u);
      value_57 = 0;
      __asm { vucomiss xmm2, xmm1 }
    }
    else
    {
      value_57 = 0;
      if ( weather_override_mode == 2 && (uint32)(cloud_amount_setting - 501) >= 0xFFFFFE0C )
      {
        current_cloud_amount_setting = (float)cloud_amount_setting;
        pointer_6 = (float *)&buffer_1[-1] + 3 * (int)value_58;
        *(uint32 *)pointer_6 = 532;
        pointer_6[1] = current_cloud_amount_setting;
        *((uint64 *)pointer_6 + 1) = 0x21500000000LL;
        pointer_6[4] = current_cloud_height_setting + current_cloud_amount_setting;
        pointer_6[5] = 0.0;
        value_57 = 2;
      }
    }
  }
  _XMM0 = AS(Vec128, 0x3F800000u);
  text_1 = 0;
  LOW32(value_28) = 0;
  while ( text_1 != (uint8 *)&loc_4 + 1 )
  {
    wide_2 = 0x3F800000u;
    value_29 = weather_data_2cb820[(uint64)text_1];
    if ( weather_int_2f63b8 )
    {
      wide_2 = 0x3F800000u;
      if ( !weather_int_2f63c0 )
      {
        wide_3 = wide_1;
        *(float *)&wide_3 = (float)value_29;
        wide_4 = wide_3;
        wide_2 = 0u;
        if ( value_29 >= 0 )
        {
          *(float *)&wide_4 = (float)value_29 / 100.0;
          wide_2 = wide_4;
        }
      }
    }
    value_28 = (int)value_28;
    text_6 = text_1;
    value_30 = 0;
    while ( value_28 < weather_data_27e898[(uint64)text_1] )
    {
      _XMM3 = AS(Vec128, 0u);
      if ( (uint32)(value_28 - 1) >= 9 )
        _XMM3 = AS(Vec128, wide_2);
      if ( !value_12 )
        _XMM3 = AS(Vec128, wide_2);
      if ( value_28 != 0 || !value_5 )
        __asm { vucomiss xmm0, xmm3 }
      ++value_28;
      value_30 += 2;
    }
    text_1 = text_6 + 1;
  }
  value_31 = value_58 + value_57;
  value_11 = 66;
  if ( !((uint32)value_58 + value_57) )
    value_11 = 14;
  if ( current_world_engine_state_mode_2 )
  {
    value_10 = value_56;
    value_32 = 156;
    if ( current_world_engine_state_mode_2 >= 2 )
      value_32 = 168;
    value_33 = 0;
    value_34 = (uint32)value_58 + value_57 == 0 && value_5 && current_world_engine_state_mode_2 >= 2;
    while ( value_32 != value_33 )
    {
      if ( !value_34 || value_33 != 144 )
      {
        value_35 = value_31;
        value_36 = *(uint64 *)((char *)&weather_data_27e7f0 + value_33);
        ++value_31;
        value_35 *= 12;
        *(uint32 *)((char *)buffer_1 + value_35) = *(uint32 *)((char *)&weather_data_27e7f0 + value_33 + 8);
        *(uint64 *)((char *)&buffer_1[-1] + value_35) = value_36;
      }
      value_33 += 12;
    }
  }
  else
  {
    value_10 = value_56;
  }
  if ( value_5 )
  {
    value_37 = value_31++;
    value_37 *= 12;
    *(uint32 *)((char *)&buffer_1[-1] + value_37) = 741;
    *(int64 *)((char *)&text_5 + value_37 + 4) = 0;
  }
  text_2 = (char *)&buffer_1[-1] + 12 * value_31;
  value_38 = value_31;
  if ( value_31 )
  {
    while ( value_38 < value_11 )
    {
      ++value_38;
      *((uint32 *)text_2 + 2) = buffer_1[0];
      *(uint64 *)text_2 = text_5;
      text_2 += 12;
    }
  }
  else
  {
    value_11 = 0;
  }
  value_9 = value_55;
LABEL_112:
  current_cloud_settings_data = cloud_settings_data;
  weather_int_2f633c = value_10;
  weather_int_2f6338 = value_9;
  weather_int_2f6334 = 0;
  if ( value_11 || AT(uint32, cloud_settings_data, 16) )
  {
    game_global_pointer = read_game_global_pointer(GAME_DB96A38);
    value_39 = (*(uint64 *)GAME_DB96A00);
    game_global_pointer_2 = game_global_pointer;
    registry_entry_value = 0;
    value_40 = -110173846;
    value_41 = -692164078;
    if ( value_11 != 66 )
      value_40 = 0;
    if ( value_11 != 14 )
      value_41 = value_40;
    if ( value_41 )
      registry_entry_value = get_registry_entry_value(value_41, value_11);
    value_42 = AT(uint32, current_cloud_settings_data, 16);
    text_6 = (char *)registry_entry_value;
    if ( (uint32)value_42 && (value_41 != (uint32)value_42 || *(uint64 *)current_cloud_settings_data != registry_entry_value || AT(uint64, current_cloud_settings_data, 8) != game_global_pointer_2) )
    {
      registry_entry_value_2 = (uint128 *)get_registry_entry_value(value_42, AT(uint32, current_cloud_settings_data, 20));
      current_cloud_settings_data_2 = cloud_settings_data;
      if ( (uint32)value_39 <= 0x100 && game_global_pointer_2 && game_global_pointer_2 == AT(uint64, cloud_settings_data, 8) )
      {
        value_43 = long_2f63c8;
        pointer_7 = (uint32 *)(game_global_pointer_2 + 28);
        for ( j = 0; value_39 != j; ++j )
        {
          value_44 = *(uint64 *)(value_43 + 8 * j);
          if ( value_44 && *pointer_7 == AT(uint32, current_cloud_settings_data_2, 16) )
            *pointer_7 = value_44;
          pointer_7 += 14;
        }
      }
      if ( registry_entry_value_2 && *(uint128 **)current_cloud_settings_data_2 == registry_entry_value_2 )
        memcpy(registry_entry_value_2, (char *)(current_cloud_settings_data_2 + 24), 12LL * AT(uint32, current_cloud_settings_data_2, 20));
      pointer_8 = (uint32 *)long_2f63c8;
      for ( k = 512; k; --k )
        *pointer_8++ = 0;
      AT(uint32, current_cloud_settings_data_2, 16) = 0;
      registry_entry_value = (int64)text_6;
    }
    if ( value_11 )
    {
      if ( !(uint32)is_valid_pointer(registry_entry_value) || (uint32)is_valid_pointer(game_global_pointer_2) == 0 || (uint32)(value_39 - 257) < 0xFFFFFF00 )
      {
        if ( value_11 == 66 )
        {
          reset_zombie_counters();
          weather_override_mode = 0;
          weather_int_2f63b8 = 0;
          ++option_change_revision;
          if ( (uint32)picked_timecycle_color >= 0x28000000 && (uint32)picked_timecycle_color <= 0x3BFFFFFF )
            colour_picker_owner = 2;
        }
        else
        {
          world_engine_state_mode = 0;
          is_weather_pad_bit_one = 0;
        }
        if ( weather_int_2f63ac )
          is_weather_pad_bit_two = 0;
        text_3 = translate_text("Timecycle modifier missing");
        show_refusal_message(text_3);
        LOW32(registry_entry_value) = write_log_line("timecycle: modifier %x missing", value_41);
        return registry_entry_value;
      }
      color_pair = (*(uint64 *)GAME_DB96D10);
      LOW32(value_53) = (*(uint64 *)GAME_DB96D4C);
      if ( value_11 != 66 )
      {
LABEL_169:
        current_cloud_settings_data_3 = cloud_settings_data;
        text_4 = text_6;
        if ( AT(uint32, cloud_settings_data, 16) )
        {
          value_49 = 12 * value_11;
        }
        else
        {
          *(uint64 *)cloud_settings_data = text_6;
          AT(uint64, current_cloud_settings_data_3, 8) = game_global_pointer_2;
          AT(uint32, current_cloud_settings_data_3, 16) = value_41;
          AT(uint32, current_cloud_settings_data_3, 20) = value_11;
          value_49 = 12 * value_11;
          memcpy((uint128 *)(current_cloud_settings_data_3 + 24), text_4, value_49);
        }
        if ( (uint32)memcmp(text_4, &text_5, value_49) )
          memcpy(text_4, (char *)&text_5, value_49);
        value_50 = long_2f63c8;
        for ( m = 0; m != 3; ++m )
        {
          value_51 = *((uint32 *)&color_pair + m);
          if ( (uint32)value_51 < (uint32)value_39 )
          {
            value_52 = *(uint32 *)(game_global_pointer_2 + 56 * value_51 + 28);
            if ( (uint32)value_52 != value_41 )
            {
              *(uint64 *)(value_50 + 8 * value_51) = value_52 | 0x100000000LL;
              *(uint32 *)(game_global_pointer_2 + 56 * value_51 + 28) = value_41;
            }
          }
        }
        LOW32(registry_entry_value) = current_world_engine_state_mode_2;
        if ( !current_world_engine_state_mode_2 || (is_cloud_change_active & 1) != 0 )
        {
          if ( !current_world_engine_state_mode_2 )
            return registry_entry_value;
          LOW32(registry_entry_value) = weather_int_2f632c;
          if ( weather_int_2f632c )
          {
            if ( (uint32)(menu_frame_counter - weather_int_2f632c) < 0x3C )
              return registry_entry_value;
          }
        }
        else
        {
          is_cloud_change_active = 1;
          weather_byte_2f6329 = (*(uint64 *)0xAD12C54);
        }
        value_54 = 1;
        weather_int_2f632c = menu_frame_counter | 1;
        LOW32(registry_entry_value) = call_native_guarded(112722192, &value_54, 1u, buffer_3);
        return registry_entry_value;
      }
      _XMM0 = AS(Vec128, (*(uint64 *)GAME_DB96D18));
      __asm { vucomiss xmm0, cs:int_240138 }
      value_45 = (*(uint64 *)GAME_DB96D14);
      if ( (*(uint64 *)GAME_DB96D4C) < (uint32)value_39 )
        value_45 = (*(uint64 *)GAME_DB96D4C);
      value_46 = 0;
      registry_entry_value_3 = 0;
      if ( value_45 >= (uint32)value_39 )
      {
LABEL_167:
        value_58 = (uint64)registry_entry_value_3;
        if ( (uint32)is_valid_pointer(registry_entry_value_3) )
          memcpy(&buffer_2[-12 * value_46], (char *)value_58, 12 * value_46);
        goto LABEL_169;
      }
      value_47 = *(uint64 *)(long_2f63c8 + 8LL * value_45);
      value_48 = *(uint32 *)(game_global_pointer_2 + 56LL * value_45 + 28);
      if ( !value_47 )
        value_47 = value_48;
      if ( value_48 != AT(uint32, cloud_settings_data, 16) )
        value_47 = value_48;
      LOW32(value_46) = 5;
      if ( (uint32)value_47 != -298272942 )
      {
        if ( (uint32)value_47 == 635170374 )
        {
LABEL_165:
          LOW32(value_46) = 6;
          goto LABEL_166;
        }
        if ( (uint32)value_47 != 1930511446 )
        {
          value_46 = 0;
          registry_entry_value_3 = 0;
          if ( (uint32)value_47 != 1876696894 )
            goto LABEL_167;
          goto LABEL_165;
        }
      }
LABEL_166:
      registry_entry_value_3 = (char *)get_registry_entry_value(value_47, value_46);
      value_46 = (uint32)value_46;
      goto LABEL_167;
    }
  }
  return registry_entry_value;
}
// clang-format on

// Sets the rain level, clamped to the allowed range.
int64 set_rain_level(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1;
    Vec128 vector_2, vector_3;

    value_1 = 0;
    if (!(*(uint64 *)GAME_EB586B1)) {
        vector_2 = (Vec128)0x3F800000u;
        vector_3.m128_i32[0] = 1028443341;
        vector_3.m128_i32[1] = 1028443341;
        vector_3.m128_i32[2] = 1028443341;
        vector_3.m128_i32[3] = 1028443341;
        vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
        value_1 = 1;
        call_native_with_arguments(NATIVE_SET_TIME_SCALE, 1u,
                                   v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0x3D4CCCCDu)).m128_u32[0], 0, 0, 0);
    }
    return value_1;
}

// ============================================================================
//  Weather Changes
// ============================================================================

// Probably: reads the hash of the current entry of a game cycle table.
int64 get_current_weather_hash(void) {
    int64 value_1, game_global_pointer, value_4;
    uint32 value_2, value_3;

    value_1 = (*(uint64 *)GAME_DB970C8);
    value_2 = (*(uint64 *)GAME_DB970CC);
    value_3 = 0;
    if ((*(uint64 *)GAME_DB970C8) < (uint32)(*(uint64 *)GAME_DB970C0) &&
        (game_global_pointer = read_game_global_pointer(GAME_DB970B8)) != 0 &&
        value_2 < *(uint16 *)(game_global_pointer + 24 * value_1 + 16))
        value_4 = *(uint64 *)(game_global_pointer + 24 * value_1 + 8);
    else
        value_4 = 0;
    if ((uint32)is_valid_pointer(value_4))
        return *(uint32 *)(value_4 + 40 * value_2);
    return value_3;
}

// Returns a weather slot's hash unless it is already in use.
int64 get_unused_weather_hash(uint32 *pointer_1) {
    int64 game_global_pointer, game_global_pointer_2, game_global_pointer_3, result;
    uint32 value_1;
    uint64 value_2;

    game_global_pointer = read_game_global_pointer(GAME_DB96A38);
    game_global_pointer_2 = read_game_global_pointer(GAME_DB96A58);
    value_1 = *pointer_1;
    game_global_pointer_3 = game_global_pointer_2;
    result = 0;
    if (game_global_pointer != 0 && (*pointer_1 & 0x80000000) == 0 && value_1 <= 0xFF && value_1 < (*(uint64 *)GAME_DB96A00)) {
        result = *(uint32 *)(game_global_pointer + 56LL * value_1);
        if ((uint32)result != 0 && game_global_pointer_3 != 0) {
            value_2 = 0;
            while (value_2 < (*(uint64 *)GAME_DB96A54) && value_2 <= 0x3F) {
                if (*(uint32 *)(game_global_pointer_3 + 8 * value_2++) == (uint32)result)
                    return 0;
            }
        }
    }
    return result;
}

// Puts the weather and its values back after the job changed them.
void restore_job_weather(void) {
    if (job_weather_state) {
        job_weather_state = 0;
        if ((uint32)was_weather_changed_elsewhere() == 0 && has_job_changed_weather != 0) {
            set_weather_now(has_job_changed_weather);
        } else if ((weather_changed_elsewhere_bits & 1) == 0) {
            set_weather_mix(job_previous_weather, job_weather_hash, 0, *(float *)&job_weather_blend);
        }
        apply_weather_value(0, 0, *(float *)&weather_int_2ec160);
        apply_weather_value(1u, 0, *(float *)&weather_int_2ec164);
        apply_weather_value(2u, weather_int_2ec16c, (float)weather_int_2ec168);
    }
}

// Notes when the game changed the weather itself.
int64 was_weather_changed_elsewhere(void) {
    int value_1;

    value_1 = (*(uint64 *)GAME_DB96D4C) != weather_type_set_by_menu || (*(uint64 *)GAME_DB96D30) >= 0;
    weather_changed_elsewhere_bits |= value_1;
    return weather_changed_elsewhere_bits & 1;
}

// Calls the persistent weather native.
int64 set_weather_now(uint32 arg_1) {
    int64 text, value_1, value_2;
    Vec256 vector_1;
    char buffer_1[32];

    text = arg_1;
    vector_1 = block_244f20;
    value_1 = 0;
    value_2 = 1;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_with_result(NATIVE_SET_WEATHER_TYPE, &text, 7, buffer_1);
}

// Calls the weather native with two types and a blend.
int64 set_weather_mix(uint32 arg_1, uint32 arg_2, uint32 arg_3, float amount_1) {
    uint64 buffer_1[4];
    char buffer_2[32];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = LOW32(amount_1);
    buffer_1[3] = arg_3;
    memset(buffer_2, 0, sizeof(buffer_2));
    return call_native_with_result(NATIVE_SET_CURR_WEATHER_STATE, buffer_1, 4, buffer_2);
}

// Sets one of three weather values once and remembers that it did.
int64 apply_weather_value(uint32 arg_1, int arg_2, float amount_1) {
    int64 result, value_2, value_3;
    int value_1;

    result = get_weather_value_version(arg_1);
    value_1 = 2 << arg_1;
    if ((uint32)result == *((uint32 *)&storm_job_table + arg_1 + 54)) {
        if ((value_1 & weather_changed_elsewhere_bits) == 0) {
            value_2 = weather_data_279194[arg_1];
            value_3 = LOW32(amount_1);
            if (arg_1 == 2)
                value_3 = (uint32)(int)amount_1;
            call_native_with_arguments(value_2, 2u, value_3, arg_2, 0, 0);
            result = get_weather_value_version(arg_1);
            *((uint32 *)&storm_job_table + arg_1 + 54) = result;
        }
    } else {
        weather_changed_elsewhere_bits |= value_1;
    }
    return result;
}

// Returns a counter showing whether a weather value can be set.
int64 get_weather_value_version(int arg_1) {
    int64 value_1, value_2, value_4;
    int value_3;

    value_1 = GAME_E090A14;
    if (arg_1 == 1)
        value_1 = GAME_DB96F94;
    value_2 = GAME_D4B56B0;
    if (arg_1)
        value_2 = value_1;
    value_3 = *(uint32 *)value_2;
    if (arg_1 == 1)
        return (uint32)(value_3 + 1);
    value_4 = GAME_E090A10;
    if (!arg_1)
        value_4 = GAME_D4B56B8;
    if (*(uint8 *)value_4)
        return (uint32)(value_3 + 1);
    else
        return 0;
}

// Probably: tests bit 1 in the table entry for the current value.
int64 is_current_weather_flagged(int64 item_hash) {
    return *((uint8 *)&data_26f930 + 28 * (int)find_weapon_index(item_hash) + 25) & 2;
}

// ============================================================================
//  Tornado
// ============================================================================

// Runs the tornado each frame, including its particle effects.
char update_tornado(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_28,
        vector_29, vector_32, vector_33;
    Vec128 vector_34, vector_35, vector_37, vector_38, vector_40;
    int32 value_1, value_7, value_12;
    int64 current_tornado_shared_data, current_tornado_shared_data_2, value_3, value_4, i, current_tornado_shared_data_3, value_5, value_6,
        value_8, value_9, value_10, value_14, value_15, game_global_pointer;
    int64 value_18, value_20;
    int value_2, value_13, value_17, value_19, value_21, value_22;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, sine, amount_9, amount_10, amount_11, amount_12;
    uint64 j, value_16;
    uint32 value_11;
    Vec128 vector_3, vector_4, vector_27, vector_36, vector_39;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec256 vector_30, vector_31;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = arg_1;
    LOW8(current_tornado_shared_data) = 30;
    value_2 = 60;
    if (!is_frame_rate_high)
        value_2 = 30;
    if ((uint32)arg_1) {
        LOW32(current_tornado_shared_data) = is_model_loaded();
        if (!(uint32)current_tornado_shared_data)
            return current_tornado_shared_data;
        current_tornado_shared_data_2 = tornado_shared_data;
        if (AT(uint32, tornado_shared_data, 2024) != 1) {
            vector_40.m128_i32[0] = arg_1;
            value_3 = tornado_shared_data + 16;
            value_4 = tornado_shared_data + 8;
            for (i = 0; i != 2016; i += 48) {
                *(uint32 *)(current_tornado_shared_data_2 + i + 40) = *(uint32 *)(current_tornado_shared_data_2 + i + 36) > 0;
                *(float *)(current_tornado_shared_data_2 + i + 24) = (float)(uint32)get_random_below_1049e0(0x3E8u) * 0.001;
                *(float *)(current_tornado_shared_data_2 + i + 28) = (float)(uint32)get_random_below_1049e0(0x3E8u) * 0.001;
                *(float *)(current_tornado_shared_data_2 + i + 32) = (float)(uint32)get_random_below_1049e0(0x898u) * 0.001;
                make_random_flat_offset((uint64 *)(value_4 + i));
                LOW8(current_tornado_shared_data) = make_random_flat_offset((uint64 *)(value_3 + i));
            }
            AT(uint32, current_tornado_shared_data_2, 2024) = 1;
            value_1 = vector_40.m128_i32[0];
            AT(uint64, current_tornado_shared_data_2, 2016) = v_unpcklps((Vec128)0, (Vec128)(uint32)tornado_height).m128_u64[0];
        }
    } else {
        current_tornado_shared_data_2 = tornado_shared_data;
        if (!AT(uint32, tornado_shared_data, 2024))
            return current_tornado_shared_data;
    }
    vector_2 = (Vec128)0x3FC00000u;
    value_22 = 0;
    value_21 = 0;
    amount_1 = 1.0 / (float)value_2;
    amount_2 = amount_1 + AT(float, current_tornado_shared_data_2, 2016);
    amount_11 = amount_1;
    AT(float, current_tornado_shared_data_2, 2016) = amount_2;
    AT(float, current_tornado_shared_data_2, 2020) =
        (float)(amount_1 * (float)((float)(*(float *)&tornado_height - AT(float, current_tornado_shared_data_2, 2020)) * 1.5)) +
        AT(float, current_tornado_shared_data_2, 2020);
    for (j = 0; j != 42; ++j) {
        current_tornado_shared_data_3 = tornado_shared_data;
        value_5 = tornado_shared_data + 48 * j;
        if (!value_1 || AT(uint32, value_5, 40)) {
            value_6 = AT(uint32, value_5, 36);
            if ((uint32)does_particle_exist(value_6)) {
                value_7 = value_1;
                value_8 = *(uint64 *)value_5;
                value_9 = game_2CD14D0(value_6);
                value_10 = value_8 != value_9;
                value_21 += value_10;
                AT(uint32, value_5, 40) = value_10;
                if (value_8 != value_9) {
                    LOW8(current_tornado_shared_data) = set_particle_value(AT(uint32, value_5, 36), 0.0);
                    value_1 = value_7;
                LABEL_22:
                    vector_2 = (Vec128)0x3FC00000u;
                    continue;
                }
                value_1 = value_7;
            } else {
                AT(uint32, value_5, 40) = 0;
            }
            LOW8(current_tornado_shared_data) = remove_tornado_effect((int *)(value_5 + 36), *(uint64 *)value_5, 9);
            goto LABEL_22;
        }
        amount_3 = AT(float, value_5, 24);
        amount_4 = AT(float, tornado_shared_data, 2016);
        value_11 = j - 35;
        vector_3 = (Vec128)0x41D00000u;
        *(float *)vector_3.m128d_f64 = 26.0 * *(float *)&storm_chase_intensity;
        vector_4 = vector_3;
        *(float *)vector_4.m128d_f64 = (float)(26.0 * *(float *)&storm_chase_intensity) * 0.079999998;
        if ((uint32)(j - 35) >= 0xFFFFFFFD) {
            *(float *)vector_4.m128d_f64 = *(float *)vector_4.m128d_f64 * vector_2.m128_f32[0];
            vector_39 = vector_4;
            vector_6.m128_u64[1] = 0;
            vector_38.m128_f32[0] = (float)(amount_4 * 2.2) + (float)(amount_3 * 6.2831855);
            *(double *)vector_6.m128_u64 = compute_sine((float)(vector_38.m128_f32[0] + 1.5707963));
            vector_40 = vector_6;
            vector_6.m128_u64[1] = vector_1.m128_u64[1];
            *(double *)vector_6.m128_u64 = compute_sine(vector_38.m128_f32[0]);
            vector_7.m128_i32[0] = LOW32(vector_39.m128d_f64[0]);
            vector_7.m128_i32[1] = LOW32(vector_39.m128d_f64[0]);
            vector_7.m128_i32[2] = LOW32(vector_39.m128d_f64[0]);
            vector_7.m128_i32[3] = LOW32(vector_39.m128d_f64[0]);
            vector_8 = v_mulps(vector_7, v_cvtpd2ps(v_movlhps(vector_40, vector_6)));
            amount_6 = 0.5;
            amount_7 = 2.0;
        } else {
            amount_10 = (float)((float)(26.0 * *(float *)&storm_chase_intensity) * vector_2.m128_f32[0]) + 200.0;
            vector_38.m128_f32[0] = amount_3 * 6.2831855;
            vector_36 = vector_3;
            vector_5 = vector_1;
            vector_5.m128_f32[0] = (float)(j & 0xF);
            amount_12 = vector_5.m128_f32[0] / 15.0;
            if (j < 0x23)
                amount_5 = (float)((float)((float)((float)(vector_5.m128_f32[0] / 15.0) *
                                                   (float)((float)(vector_5.m128_f32[0] / 15.0) *
                                                           (float)((float)(*(float *)vector_3.m128d_f64 * 0.60000002) -
                                                                   *(float *)vector_4.m128d_f64))) *
                                           (float)((float)((float)(vector_5.m128_f32[0] / 15.0) * 0.2) + 0.80000001)) +
                                   *(float *)vector_4.m128d_f64) *
                           weather_data_243c98[j >= 0x10];
            else
                amount_5 = *(float *)vector_3.m128d_f64 * 0.34999999;
            vector_9 = (Vec128)AT(uint64, value_5, 8);
            vector_10 = (Vec128)AT(uint64, value_5, 16);
            amount_8 = maxf(vector_2.m128_f32[0], amount_5);
            vector_11 = vector_2;
            vector_11.m128_f32[0] = amount_8;
            vector_40.m128_f32[0] = amount_4;
            vector_37 = vector_11;
            vector_12 = v_subps(vector_10, vector_9);
            *(float *)&value_12 =
                sqrtf((float)(vector_12.m128_f32[0] * vector_12.m128_f32[0]) + AS_FLOAT(v_mulps(vector_12, vector_12).m128_i32[1]));
            if ((float)((float)((float)((float)(amount_3 * vector_2.m128_f32[0]) + 2.5) * amount_11) / amount_8) >= *(float *)&value_12) {
                AT(uint64, value_5, 8) = vector_10.m128_u64[0];
                *(float *)vector_39.m128d_f64 = (float)(j & 0xF);
                make_random_flat_offset((uint64 *)(value_5 + 16));
                vector_5 = (Vec128)LOW32(vector_39.m128d_f64[0]);
                amount_4 = vector_40.m128_f32[0];
                vector_16 = (Vec128)AT(uint64, value_5, 8);
                amount_3 = AT(float, value_5, 24);
            } else {
                vector_13.m128_i32[0] = value_12;
                vector_13.m128_i32[1] = value_12;
                vector_13.m128_i32[2] = value_12;
                vector_13.m128_i32[3] = value_12;
                vector_14 = v_divps(vector_12, vector_13);
                vector_15.m128_f32[0] = (float)((float)((float)(amount_3 * vector_2.m128_f32[0]) + 2.5) * amount_11) / amount_8;
                vector_15.m128_f32[1] = vector_15.m128_f32[0];
                vector_15.m128_f32[2] = vector_15.m128_f32[0];
                vector_15.m128_f32[3] = vector_15.m128_f32[0];
                vector_16 = v_fmadd213ps(vector_15, vector_14, vector_9);
                AT(uint64, value_5, 8) = vector_16.m128_u64[0];
            }
            vector_32 = vector_16;
            vector_16.m128_i32[0] = 0;
            vector_16.m128_u64[1] = 0;
            *(float *)&wide_5 = amount_3;
            if (j < 0x10)
                vector_16 = vector_5;
            vector_17.m128_u64[1] = vector_16.m128_u64[1];
            *(float *)vector_39.m128d_f64 = (float)(amount_4 * 0.12) + vector_16.m128_f32[0];
            *(double *)vector_17.m128_u64 = compute_sine((float)(*(float *)vector_39.m128d_f64 + 1.5707963));
            vector_33 = vector_17;
            vector_17.m128_u64[1] = vector_1.m128_u64[1];
            *(double *)vector_17.m128_u64 = compute_sine(*(float *)vector_39.m128d_f64);
            vector_35 = vector_17;
            vector_18 = (Vec128)0x3F000000u;
            LOW32(vector_39.m128d_f64[0]) = AT(uint32, value_5, 28);
            *(double *)vector_18.m128_u64 =
                compute_sine((float)((float)(vector_40.m128_f32[0] * (float)((float)(*(float *)vector_39.m128d_f64 * 0.5) + 0.34999999)) +
                                     vector_38.m128_f32[0]));
            vector_34 = vector_18;
            *(double *)vector_18.m128_u64 =
                compute_sine((float)((float)((float)((float)(0.5 * *(float *)&wide_5) + 0.34999999) * vector_40.m128_f32[0]) +
                                     (float)(6.0 * *(float *)vector_39.m128d_f64)));
            LOW32(wide_1) = vector_32.m128_i32[1];
            *(uint64 *)((char *)&wide_1 + 4) = JOIN64(vector_32.m128_u32[3], vector_32.m128_u32[1]);
            HIGH32(wide_1) = vector_32.m128_i32[3];
            vector_19.m128_i32[0] = vector_32.m128_i32[0];
            vector_19.m128_i32[1] = vector_32.m128_i32[0];
            vector_19.m128_i32[2] = vector_32.m128_i32[0];
            vector_19.m128_i32[3] = vector_32.m128_i32[0];
            vector_20.m128_i32[0] = 1069547520;
            vector_20.m128_i32[1] = 1069547520;
            vector_20.m128_i32[2] = 1069547520;
            vector_20.m128_i32[3] = 1069547520;
            vector_21 = v_cvtpd2ps((Vec128)v_unpcklpd((Vec128)vector_33, (Vec128)vector_35));
            vector_22.m128_u64[1] = *((uint64 *)&wide_1 + 1);
            vector_22.m128_f32[0] = vector_32.m128_f32[1] * AS_FLOAT(vector_21.m128_i32[1] ^ 0x80000000);
            vector_22.m128_f32[1] = vector_32.m128_f32[1] * vector_21.m128_f32[0];
            vector_23 = v_fmadd213ps(vector_19, vector_21, vector_22);
            vector_22.m128_i32[0] = vector_37.m128_i32[0];
            vector_22.m128_i32[1] = vector_37.m128_i32[0];
            vector_22.m128_i32[2] = vector_37.m128_i32[0];
            vector_22.m128_i32[3] = vector_37.m128_i32[0];
            vector_37 =
                v_fmadd213ps(vector_22, vector_23, v_mulps(v_cvtpd2ps(v_movlhps(vector_34, (Vec128)vector_18.m128_u64[0])), vector_20));
            if (j < 0x23) {
                vector_24.m128_i32[0] = LOW32(vector_36.m128d_f64[0]);
                vector_24.m128_i32[1] = LOW32(vector_36.m128d_f64[0]);
                vector_24.m128_i32[2] = LOW32(vector_36.m128d_f64[0]);
                vector_24.m128_i32[3] = LOW32(vector_36.m128d_f64[0]);
                wide_5 = wide_1;
                vector_33 = v_mulps(vector_24, (Vec128)weather_block_2411b0);
                vector_25 = (Vec128)LOW32(amount_12);
                *(double *)vector_25.m128_u64 = compute_sine((float)(amount_12 * 3.1415927));
                vector_34 = vector_25;
                vector_26 = (Vec128)0x3E800000u;
                *(double *)vector_26.m128_u64 = compute_sine((float)(0.25 * vector_40.m128_f32[0]));
                vector_35 = vector_26;
                vector_27 = (Vec128)LOW32(amount_12);
                vector_27.m128d_f64[0] = compute_sine((float)(amount_12 * 6.2831855));
                vector_36 = vector_27;
                vector_28 = (Vec128)0x3E9EB852u;
                *(double *)vector_28.m128_u64 = compute_sine((float)((float)(vector_40.m128_f32[0] * 0.31) + 1.5707963));
                vector_37 = v_fmadd231ps(vector_37, v_mulps(v_cvtpd2ps((Vec128)v_unpcklpd((Vec128)vector_34, vector_36)), vector_33),
                                         v_cvtpd2ps(v_movlhps(vector_35, vector_28)));
                *(double *)vector_28.m128_u64 =
                    (float)((float)(vector_40.m128_f32[0] * (float)((float)(*(float *)vector_39.m128d_f64 * 0.69999999) + 0.5)) +
                            vector_38.m128_f32[0]);
                vector_40.m128_f32[0] =
                    (float)((float)(amount_10 + 6.0) * (float)((float)((float)((float)((float)(*(float *)vector_39.m128d_f64 * 0.5) +
                                                                                       (float)((float)((uint32)j >> 4) + -0.75)) *
                                                                               0.5) *
                                                                       0.0625) +
                                                               amount_12)) +
                    -6.0;
                vector_28.m128_f32[0] = compute_sine(*(double *)vector_28.m128_u64);
                amount_6 = (float)(vector_28.m128_f32[0] * 3.0) + vector_40.m128_f32[0];
                amount_7 = (float)((float)(*(float *)vector_39.m128d_f64 * 0.30000001) + 0.85000002) *
                           (float)((float)((float)((float)(amount_12 * 12.5) * (float)((float)(0.25 * amount_12) + 0.75)) + 7.6999998) *
                                   (float)((float)(sqrtf((float)(vector_32.m128_f32[0] * vector_32.m128_f32[0]) +
                                                         (float)(*(float *)&wide_5 * *(float *)&wide_5)) *
                                                   -0.30000001) +
                                           1.12));
            } else {
                *(float *)&wide_5 = (float)(8.0 * *(float *)&wide_5) + 1.0;
                sine = compute_sine((float)((float)(vector_40.m128_f32[0] * 1.1) + vector_38.m128_f32[0]));
                amount_6 = (float)(sine * 3.0) + *(float *)&wide_5;
                amount_7 = (float)(*(float *)vector_39.m128d_f64 * 4.0) + 6.0;
            }
            vector_8 = vector_37;
        }
        vector_2 = (Vec128)0x3FC00000u;
        value_13 = AT(uint32, value_5, 36);
        vector_29 = v_addps(vector_8, (Vec128)(uint64)tornado_position);
        amount_9 = amount_6 + AT(float, current_tornado_shared_data_3, 2020);
        if (value_13 > 0) {
            if (j != menu_frame_counter % 0x2Au)
                goto LABEL_42;
            vector_38 = vector_29;
            vector_40.m128_f32[0] = amount_9;
            *(float *)vector_39.m128d_f64 = amount_7;
            if ((uint32)does_particle_exist(value_13)) {
                vector_2 = (Vec128)0x3FC00000u;
                amount_7 = *(float *)vector_39.m128d_f64;
                amount_9 = vector_40.m128_f32[0];
                vector_29.m128_u64[0] = vector_38.m128_u64[0];
                if (AT(int, value_5, 36) > 0) {
                LABEL_42:
                    *(uint64 *)&wide_2 = 0;
                    memset(&vector_31, 0, sizeof(vector_31));
                    value_14 = AT(int, value_5, 36);
                    memset(&vector_30, 0, sizeof(vector_30));
                    *(uint64 *)vector_31.m256_f32 = value_14;
                    *(uint64 *)&vector_31.m256_f32[2] = vector_29.m128_u64[0];
                    *(uint64 *)&vector_31.m256_f32[4] = LOW32(amount_9);
                    LOW8(current_tornado_shared_data) =
                        call_native_guarded(NATIVE_SET_PARTICLE_FX_LOOPED_OFFSETS, &vector_31, 5u, &vector_30);
                    goto LABEL_22;
                }
            } else {
                AT(uint32, value_5, 36) = 0;
                vector_2 = (Vec128)0x3FC00000u;
                amount_7 = *(float *)vector_39.m128d_f64;
                vector_29.m128_u64[0] = vector_38.m128_u64[0];
                amount_9 = vector_40.m128_f32[0];
                AT(float, value_5, 32) = (float)(0.80000001 * AT(float, value_5, 24)) + (float)(AT(float, tornado_shared_data, 2016) + 0.2);
            }
            current_tornado_shared_data_3 = tornado_shared_data;
        }
        LOW8(current_tornado_shared_data) = AT(float, current_tornado_shared_data_3, 2016) >= AT(float, value_5, 32);
        if (((uint8)current_tornado_shared_data & (value_22 < 3)) == 1) {
            value_20 = 0;
            wide_3 = 0u;
            wide_4 = 0u;
            *(uint128 *)&vector_31.m256_f32[4] = 0u;
            wide_2 = 0u;
            value_15 = 3963138120LL;
            memset(&vector_30, 0, sizeof(vector_30));
            if (value_11 < 0xFFFFFFFD)
                value_15 = 1287615052;
            *(uint64 *)vector_31.m256_f32 = value_15;
            *(uint64 *)&vector_31.m256_f32[2] = vector_29.m128_u64[0];
            *(uint64 *)&vector_31.m256_f32[4] = LOW32(amount_9);
            *((uint64 *)&wide_2 + 1) = LOW32(amount_7);
            game_global_pointer = read_game_global_pointer(GAME_EB94B38);
            pointer_1 = (uint8 *)(game_global_pointer + 36);
            value_16 = 0;
            value_17 = -24;
            while (game_global_pointer && value_16 <= 0x7F) {
                value_17 += *pointer_1 == 0;
                ++value_16;
                pointer_1 += 40;
            }
            if (value_17 > 0 && (uint32)request_particle_asset(0x8D7EEA35) &&
                (call_native_guarded(NATIVE_START_PTFX_LOOPED_AT_COORD, &vector_31, 0xBu, &vector_30),
                 AT(float, value_5, 36) = vector_30.m256_f32[0], *(uint64 *)value_5 = game_2CD14D0(NATIVE_START_PTFX_LOOPED_AT_COORD),
                 value_18 = AT(int, value_5, 36), value_18 > 0)) {
                LOW8(current_tornado_shared_data) =
                    call_native_with_arguments(NATIVE_SET_PARTICLE_FX_LOOPED_FAR_CLIP_DIST, 2u, value_18, 1159479296, 0, 0);
                if (value_11 <= 0xFFFFFFFC)
                    LOW8(current_tornado_shared_data) = call_native_with_arguments(
                        NATIVE_SET_PARTICLE_FX_LOOPED_COLOUR, 5u, AT(int, value_5, 36), 1057803469, 1057300152, 1056293519);
                ++value_22;
            } else {
                LOW8(current_tornado_shared_data) = tornado_shared_data;
                AT(float, value_5, 32) = AT(float, tornado_shared_data, 2016) + 1.0;
            }
            goto LABEL_22;
        }
    }
    if (!value_1) {
        current_tornado_shared_data = tornado_shared_data;
        if (value_21) {
            if (AT(uint32, tornado_shared_data, 2024) == 1) {
                write_log_line("tornado: %d effects hidden, they wait for their script", value_21);
                current_tornado_shared_data = tornado_shared_data;
            }
            value_19 = 2;
        } else {
            value_19 = 0;
        }
        AT(uint32, current_tornado_shared_data, 2024) = value_19;
    }
    return current_tornado_shared_data;
}

// Probably: moves and times the objects swirling in the tornado.
char update_tornado_debris(int arg_1) {
    int64 value_1, entity, current_tornado_debris_table_2, value_9, current_tornado_debris_table_3, entity_2, value_10, value_11, value_13,
        value_14, current_tornado_debris_table_4, value_15, current_tornado_debris_table_5, text;
    int value_2, value_3, value_5, value_12;
    float amount_1, amount_2;
    uint32 value_4, value_6, value_8, value_16, value_17;
    uint64 value_7;
    uint32 *current_tornado_debris_table;
    uint64 *pointer_1;
    float buffer_1[3];

    current_tornado_debris_table = (uint32 *)tornado_debris_table;
    value_1 = AT(uint32, tornado_debris_table, 1168);
    if (storm_job_mode == 2)
        value_2 = 16 * (is_weapon_test_blocked != 0) + 16;
    else
        value_2 = 32;
    value_17 = value_2;
    value_3 = 60;
    if (!is_frame_rate_high)
        value_3 = 30;
    amount_1 = (float)value_3;
    if (AT(uint32, tornado_debris_table, 1180)) {
        if (AT(uint8, tornado_debris_table, 1160)) {
            value_4 = AT(uint32, tornado_debris_table, 1152);
            amount_2 = (float)value_3;
            entity = get_entity_by_script_index(value_4);
            if (entity != 0 && (uint32)value_1 < 0x20) {
                get_entity_script_handle(entity, (int64)&current_tornado_debris_table[4 * value_1]);
                current_tornado_debris_table_2 = tornado_debris_table;
                *(uint64 *)(tornado_debris_table + 8 * value_1 + 512) = entity;
                ++AT(uint32, current_tornado_debris_table_2, 1168);
                call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)(16 * value_1 + current_tornado_debris_table_2), 5, 0, 1, 0);
                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)(tornado_debris_table + 16 * value_1), 3, 1, 0, 0);
                current_tornado_debris_table = (uint32 *)tornado_debris_table;
            }
            amount_1 = amount_2;
            goto LABEL_12;
        }
        if ((uint32)(menu_frame_counter - AT(uint32, tornado_debris_table, 1176)) >= 0x12D)
        LABEL_12:
            current_tornado_debris_table[295] = 0;
    }
    value_5 = current_tornado_debris_table[296];
    value_6 = value_17;
    pointer_1 = weather_data_27a0c0;
    value_7 = 0;
    amount_2 = 1.0 / amount_1;
    while (value_5 && (!arg_1 || current_tornado_debris_table[292] >= value_6) && value_7 < 6) {
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, *pointer_1);
        current_tornado_debris_table = (uint32 *)tornado_debris_table;
        value_5 = value_7++ < 5;
        ++pointer_1;
        AT(uint32, tornado_debris_table, 1184) = value_5;
    }
    value_8 = 0;
LABEL_20:
    value_9 = 4LL * value_8;
    while (1) {
        LOW32(current_tornado_debris_table_3) = current_tornado_debris_table[292];
        if (value_8 >= (uint32)current_tornado_debris_table_3)
            break;
        if (arg_1) {
            entity_2 = get_entity_from_handle(&current_tornado_debris_table[value_9]);
            current_tornado_debris_table = (uint32 *)tornado_debris_table;
            *(uint64 *)(tornado_debris_table + 8LL * value_8 + 512) = entity_2;
            if (entity_2) {
                LOW8(value_12) = place_tornado_piece(value_8, (float *)&text, amount_2);
                if (value_12) {
                    *(float *)&current_tornado_debris_table[2 * value_8 + 192] =
                        (float)((float)(uint32)get_random_below_1049e0(0x64u) * weather_data_2435e8[value_8 % 3 == 0]) +
                        weather_data_243ca0[value_8 % 3 == 0];
                    *(float *)&current_tornado_debris_table[2 * value_8 + 193] =
                        (float)((float)(uint32)get_random_below_1049e0(0x41u) * 0.1) + 0.5;
                }
                call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)&current_tornado_debris_table[value_9], 8, &text, 1,
                                          0);
                buffer_1[0] = (float)((menu_frame_counter * (value_8 % 7 + 5) + 47 * value_8) % 0x168);
                current_tornado_debris_table = (uint32 *)tornado_debris_table;
                buffer_1[1] = (float)(menu_frame_counter * (value_8 % 5 + 3) % 0x168);
                buffer_1[2] = 8.0 * *(float *)(tornado_debris_table + 4LL * value_8 + 1024);
                if ((((uint8)value_8 ^ (uint8)menu_frame_counter) & 1) != 0) {
                    set_entity_rotation_radians((int128 *)(value_9 * 4 + tornado_debris_table), buffer_1);
                    current_tornado_debris_table = (uint32 *)tornado_debris_table;
                }
                ++value_8;
                goto LABEL_20;
            }
        }
        delete_tracked_entity(&current_tornado_debris_table[value_9], 4u);
        current_tornado_debris_table = (uint32 *)tornado_debris_table;
        value_10 = (uint32)(AT(uint32, tornado_debris_table, 1168) - 1);
        AT(uint32, tornado_debris_table, 1168) = value_10;
        *(uint128 *)&current_tornado_debris_table[4 * value_8] = *(uint128 *)&current_tornado_debris_table[4 * value_10];
        value_11 = (uint32)current_tornado_debris_table[292];
        *(uint64 *)&current_tornado_debris_table[2 * value_8 + 128] = *(uint64 *)&current_tornado_debris_table[2 * value_11 + 128];
        current_tornado_debris_table[value_8 + 256] = current_tornado_debris_table[value_11 + 256];
        *(uint64 *)&current_tornado_debris_table[2 * value_8 + 192] = *(uint64 *)&current_tornado_debris_table[2 * value_11 + 192];
        *(uint128 *)&current_tornado_debris_table[4 * value_11] = 0u;
        *(uint64 *)&current_tornado_debris_table[2 * value_11 + 128] = 0;
    }
    if (arg_1) {
        LOW8(current_tornado_debris_table_3) = current_tornado_debris_table[295] == 0 && (uint32)current_tornado_debris_table_3 < value_17;
        if ((uint8)current_tornado_debris_table_3 == 1) {
            value_13 = current_tornado_debris_table[293] % 6u;
            value_14 = weather_data_27a0c0[value_13];
            if ((uint32)find_item_table_index(weather_data_27a0c0[(uint32)value_13]) ||
                (uint32)call_native_one_argument(NATIVE_IS_MODEL_VALID, value_14)) {
                if ((uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, value_14)) {
                    current_tornado_debris_table_4 = tornado_debris_table;
                    value_15 = AT(uint32, tornado_debris_table, 1168);
                    random_direction_2d((float *)(tornado_debris_table + 8 * value_15 + 768),
                                        (float *)(tornado_debris_table + 8 * value_15 + 772));
                    *(float *)(current_tornado_debris_table_4 + 4 * value_15 + 1024) =
                        (float)(uint32)get_random_below_1049e0((int64)(float)(*(float *)&storm_chase_intensity * 45.0));
                    place_tornado_piece(value_15, (float *)&text, 0.0);
                    LOW32(current_tornado_debris_table_3) =
                        probe_for_ground_or_obstacle(&text, value_14, current_tornado_debris_table_4 + 1152);
                    if ((uint32)current_tornado_debris_table_3 != -2) {
                        current_tornado_debris_table_5 = tornado_debris_table;
                        AT(uint32, tornado_debris_table, 1180) = (int)current_tornado_debris_table_3 >= 0;
                        ++AT(uint32, current_tornado_debris_table_5, 1172);
                        LOW8(current_tornado_debris_table_3) = menu_frame_counter;
                        AT(uint32, current_tornado_debris_table_5, 1176) = menu_frame_counter;
                    }
                } else {
                    current_tornado_debris_table_3 = tornado_debris_table;
                    value_16 = 180;
                    if (!is_frame_rate_high)
                        value_16 = 90;
                    if (menu_frame_counter - AT(uint32, tornado_debris_table, 1176) <= value_16) {
                        if ((menu_frame_counter & 0xF) == 0) {
                            call_native_one_argument(NATIVE_REQUEST_MODEL, value_14);
                            LOW8(current_tornado_debris_table_3) = tornado_debris_table;
                            AT(uint32, tornado_debris_table, 1184) = 1;
                        }
                    } else {
                        ++AT(uint32, tornado_debris_table, 1172);
                        AT(uint32, current_tornado_debris_table_3, 1176) = menu_frame_counter;
                    }
                }
            } else {
                LOW8(current_tornado_debris_table_3) = tornado_debris_table;
                ++AT(uint32, tornado_debris_table, 1172);
            }
        }
    }
    return current_tornado_debris_table_3;
}

// Builds a random horizontal offset with a random length.
int64 make_random_flat_offset(uint64 *pointer_1) {
    int64 result;
    Vec128 vector_1;
    float random_below;

    random_below = (float)(uint32)get_random_below_1049e0(0x3E8u) * 0.001;
    result = random_direction_2d((float *)pointer_1, (float *)pointer_1 + 1);
    vector_1.m128_f32[0] = random_below * (float)((float)(random_below * 0.30000001) + 0.69999999);
    vector_1.m128_f32[1] = vector_1.m128_f32[0];
    vector_1.m128_f32[2] = vector_1.m128_f32[0];
    vector_1.m128_f32[3] = vector_1.m128_f32[0];
    *pointer_1 = v_mulps((Vec128)(uint64)*pointer_1, vector_1).m128_u64[0];
    return result;
}

// Removes a particle effect, or hides it until its script allows.
int64 remove_tornado_effect(int *pointer_1, int64 arg_1, int arg_2) {
    int value_1;
    int64 value_2, value_3, value_4, i, current_tornado_effect_state, value_8;
    uint32 does_particle_exist_2, value_6;
    char value_5, value_7;
    int value_9;
    const char *text;
    char *text_2;

    value_1 = *pointer_1;
    value_2 = arg_1;
    value_3 = (uint32)*pointer_1;
    does_particle_exist_2 = does_particle_exist(value_3);
    if (!does_particle_exist_2) {
        if (value_1 > 0) {
            value_9 = arg_2;
        LABEL_13:
            value_5 = 0;
            goto LABEL_14;
        }
    LABEL_7:
        *pointer_1 = 0;
        return 1;
    }
    value_4 = game_2CD14D0(value_3);
    if (value_1 <= 0)
        goto LABEL_7;
    value_9 = arg_2;
    if (arg_1 == value_4) {
        value_3 = (uint32)value_1;
        set_particle_flag(value_1);
        value_5 = 1;
    LABEL_14:
        *pointer_1 = 0;
        value_6 = 1;
        if (value_9 == 5) {
            value_7 = value_5;
            value_8 = game_2CD14D0(value_3);
            text = "hidden, waits for its script";
            text_2 = "removed";
            if (!does_particle_exist_2)
                text = "already gone";
            if (!value_7)
                text_2 = (char *)text;
            write_log_line("fx5 rm h %d exists %d owner %x now %x: %s", (uint32)value_1, does_particle_exist_2, value_2, value_8, text_2);
        }
        return value_6;
    }
    value_6 = 0;
    for (i = 0; i != 512; i += 16) {
        if (*(int *)(tornado_effect_state + i + 248) <= 0) {
            value_3 = (uint32)value_1;
            set_particle_value(value_1, 0.0);
            current_tornado_effect_state = tornado_effect_state;
            *(uint32 *)(tornado_effect_state + i + 248) = value_1;
            *(uint64 *)(current_tornado_effect_state + i + 240) = arg_1;
            value_2 = arg_1;
            goto LABEL_13;
        }
    }
    return value_6;
}

// Computes the next position of one swirling tornado piece.
bool place_tornado_piece(uint32 arg_1, float *pointer_1, float amount_1) {
    int64 current_tornado_debris_table, current_tornado_debris_table_2;
    Vec128 current_storm_chase_intensity, vector_1;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    bool result;

    if (storm_job_mode == 2 && !is_weapon_test_blocked) {
        current_tornado_debris_table_2 = tornado_debris_table;
        amount_10 =
            (float)((float)((float)((float)((float)((int)arg_1 % 5) * 0.1) + 0.80000001) * *(float *)&weather_int_2ecc94) * amount_1) +
            *(float *)(tornado_debris_table + 4LL * arg_1 + 1024);
        amount_11 = 0.0;
        if (amount_10 <= 110.0)
            amount_11 = amount_10;
        *(float *)(tornado_debris_table + 4LL * arg_1 + 1024) = amount_11;
        result = amount_10 > 110.0;
        amount_12 = *((float *)&tornado_direction_vector + 1);
        *pointer_1 =
            (float)((float)((float)(amount_11 + -55.0) * *(float *)&tornado_direction_vector) + *(float *)&tornado_center_position) -
            (float)(*((float *)&tornado_direction_vector + 1) * *(float *)(current_tornado_debris_table_2 + 8LL * arg_1 + 768));
        pointer_1[1] = (float)(*(float *)&tornado_direction_vector * *(float *)(current_tornado_debris_table_2 + 8LL * arg_1 + 768)) +
                       (float)((float)(amount_12 * (float)(amount_11 + -55.0)) + *((float *)&tornado_center_position + 1));
        amount_9 = *(float *)&weather_int_2ecc88 + *(float *)(current_tornado_debris_table_2 + 8LL * arg_1 + 772);
    } else {
        current_tornado_debris_table = tornado_debris_table;
        current_storm_chase_intensity = (Vec128)(uint32)storm_chase_intensity;
        current_storm_chase_intensity.m128_f32[0] = *(float *)&storm_chase_intensity * 45.0;
        amount_2 = *(float *)(tornado_debris_table + 8LL * arg_1 + 772);
        amount_3 = (float)((float)((float)((int)arg_1 % 3) * 0.2) + 0.75) *
                   (float)((float)(*(float *)&storm_chase_intensity * 18.0) *
                           (float)((float)((float)(*(float *)(tornado_debris_table + 4LL * arg_1 + 1024) * 0.60000002) /
                                           (float)(*(float *)&storm_chase_intensity * 45.0)) +
                                   0.25));
        amount_4 = *(float *)(tornado_debris_table + 8LL * arg_1 + 768);
        result = 0;
        amount_5 = amount_1 * (float)(25.0 / amount_3);
        amount_6 = (float)(amount_4 * amount_5) + amount_2;
        amount_7 = amount_4 - (float)(amount_2 * amount_5);
        amount_8 = 1.0 / sqrtf((float)(amount_7 * amount_7) + (float)(amount_6 * amount_6));
        vector_1 = (Vec128)0x40800000u;
        *(float *)(tornado_debris_table + 8LL * arg_1 + 768) = amount_7 * amount_8;
        *(float *)(current_tornado_debris_table + 8LL * arg_1 + 772) = amount_6 * amount_8;
        vector_1.m128_f32[0] = (float)(amount_1 * 4.0) + *(float *)(current_tornado_debris_table + 4LL * arg_1 + 1024);
        *(float *)(current_tornado_debris_table + 4LL * arg_1 + 1024) =
            vector_1.m128_f32[0] -
            AS_FLOAT(v_cmpltss(current_storm_chase_intensity, vector_1).m128_u32[0] & current_storm_chase_intensity.m128_i32[0]);
        *pointer_1 = (float)(amount_3 * *(float *)(current_tornado_debris_table + 8LL * arg_1 + 768)) + *(float *)&tornado_position;
        pointer_1[1] = (float)(amount_3 * *(float *)(current_tornado_debris_table + 8LL * arg_1 + 772)) + *((float *)&tornado_position + 1);
        amount_9 = (float)(*(float *)&tornado_height + 0.5) + *(float *)(current_tornado_debris_table + 4LL * arg_1 + 1024);
    }
    pointer_1[2] = amount_9;
    return result;
}

// Computes and applies the tornado's force on an entity.
int64 apply_tornado_pull(int64 arg_1, float *pointer_1, uint32 arg_2, float amount_1) {
    uint32 current_weapon_shared_block;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, current_storm_chase_intensity, vector_6, vector_7, vector_8, vector_9,
        vector_10, vector_11, vector_12, current_storm_chase_intensity_2;
    Vec128 vector_13, vector_14, vector_15;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int32 value_1;
    uint64 value_2;

    current_weapon_shared_block = weapon_shared_block;
    vector_1 = (Vec128) * (uint64 *)pointer_1;
    amount_2 = pointer_1[2];
    if (is_weapon_test_blocked || (current_weapon_shared_block = storm_job_mode, storm_job_mode == 1)) {
        vector_2 = (Vec128) * ((uint32 *)pointer_1 + 2);
        vector_2.m128_f32[0] = amount_2 - *(float *)&tornado_height;
        vector_3 = v_subps(vector_1, (Vec128)(uint64)tornado_position);
        *(float *)&value_1 =
            sqrtf((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) + AS_FLOAT(v_mulps(vector_3, vector_3).m128_i32[1]));
        vector_4.m128_i32[0] = value_1;
        vector_4.m128_i32[1] = value_1;
        vector_4.m128_i32[2] = value_1;
        vector_4.m128_i32[3] = value_1;
        LOW8(current_weapon_shared_block) = *(float *)&value_1 < 0.30000001;
        vector_5 = v_blendvps(v_divps(vector_3, vector_4), (Vec128)0x3F800000u,
                              (Vec128)v_pslld(v_pbroadcastb((Vec128)current_weapon_shared_block), 31));
        current_storm_chase_intensity = (Vec128)(uint32)storm_chase_intensity;
        if ((float)(amount_2 - *(float *)&tornado_height) > (float)(*(float *)&storm_chase_intensity * 45.0)) {
            vector_6.m128_i32[0] = 1103626240;
            vector_6.m128_i32[1] = 1103626240;
            vector_6.m128_i32[2] = 1103626240;
            vector_6.m128_i32[3] = 1103626240;
            vector_7.m128_i32[0] = 1061997773;
            vector_7.m128_i32[1] = 1061997773;
            vector_7.m128_i32[2] = 1061997773;
            vector_7.m128_i32[3] = 1061997773;
            amount_3 = 4.0;
            value_2 = v_mulps(v_mulps(vector_5, vector_6), vector_7).m128_u64[0];
            return set_entity_velocity((int128 *)arg_1, arg_2, *(float *)&value_2, *((float *)&value_2 + 1), amount_3);
        }
        current_storm_chase_intensity.m128_f32[0] = *(float *)&storm_chase_intensity * 18.0;
        if (*(float *)&value_1 <= (float)((float)(*(float *)&storm_chase_intensity * 18.0) * 1.6)) {
            vector_10 = (Vec128)0x3F19999Au;
            vector_11.m128_i32[0] = 1048576000;
            vector_11.m128_i32[1] = 1048576000;
            vector_11.m128_i32[2] = 1048576000;
            vector_11.m128_i32[3] = 1048576000;
            vector_10.m128_f32[0] =
                (float)((float)(vector_2.m128_f32[0] / (float)(*(float *)&storm_chase_intensity * 45.0)) * 0.60000002) + 0.25;
            amount_8 = v_blendvps(vector_10, vector_11, v_cmpltss(vector_2, (Vec128)0)).m128_f32[0];
            vector_12 = (Vec128)0xC1480000;
            amount_9 = current_storm_chase_intensity.m128_f32[0] * amount_8;
            current_storm_chase_intensity_2 = current_storm_chase_intensity;
            current_storm_chase_intensity_2.m128_f32[0] = (float)(amount_9 - *(float *)&value_1) * 1.5;
            vector_12.m128_i32[0] = maxf(-12.5, current_storm_chase_intensity_2.m128_f32[0]);
            vector_11.m128_i32[0] = 1095237632;
            vector_11.m128_i32[1] = 1095237632;
            vector_11.m128_i32[2] = 1095237632;
            vector_11.m128_i32[3] = 1095237632;
            current_storm_chase_intensity_2.m128_i32[0] =
                v_blendvps(vector_12, vector_11, v_cmpltss((Vec128)0x41480000u, current_storm_chase_intensity_2)).m128_u32[0];
            vector_12.m128_i32[0] = 0x80000000;
            vector_12.m128_i32[1] = 0x80000000;
            vector_12.m128_i32[2] = 0x80000000;
            vector_12.m128_i32[3] = 0x80000000;
            vector_11.m128_i32[0] = 1103626240;
            vector_11.m128_i32[1] = 1103626240;
            vector_11.m128_i32[2] = 1103626240;
            vector_11.m128_i32[3] = 1103626240;
            current_storm_chase_intensity_2.m128_i32[1] = current_storm_chase_intensity_2.m128_i32[0];
            current_storm_chase_intensity_2.m128_i32[2] = current_storm_chase_intensity_2.m128_i32[0];
            current_storm_chase_intensity_2.m128_i32[3] = current_storm_chase_intensity_2.m128_i32[0];
            vector_13 = v_blendps(vector_5, (Vec128)(*(uint128 *)&vector_5 ^ *(uint128 *)&vector_12), 2);
            vector_14 = v_fmadd213ps(vector_11, v_shufps(vector_13, vector_13, 225), v_mulps(vector_5, current_storm_chase_intensity_2));
            vector_15 = (Vec128)(uint32)int_2efc34;
            vector_15.m128_i32[1] = main_loop_int_2efc38;
            value_2 = v_addps(vector_14, vector_15).m128_u64[0];
            amount_3 = 12.0;
            return set_entity_velocity((int128 *)arg_1, arg_2, *(float *)&value_2, *((float *)&value_2 + 1), amount_3);
        }
    }
    amount_4 = AT(float, weapon_shared_block, 8) - vector_1.m128_f32[0];
    amount_5 = AT(float, weapon_shared_block, 12) - vector_1.m128_f32[1];
    vector_8 = (Vec128)AT(uint32, weapon_shared_block, 12);
    vector_8.m128_f32[0] = amount_5;
    amount_6 = AT(float, weapon_shared_block, 16) - amount_2;
    vector_9 = vector_8;
    vector_9.m128_f32[0] =
        sqrtf((float)(amount_6 * amount_6) + (float)((float)(amount_4 * amount_4) + (float)(vector_8.m128_f32[0] * vector_8.m128_f32[0]))) +
        0.0099999998;
    if (vector_9.m128_f32[0] < 3.0)
        amount_7 = 1.5;
    else
        amount_7 = amount_1 / vector_9.m128_f32[0];
    return set_entity_velocity((int128 *)arg_1, arg_2, amount_4 * amount_7, amount_5 * amount_7,
                               (float)(amount_7 * amount_6) +
                                   v_andnps(v_cmpltss(vector_9, (Vec128)0x40400000u), (Vec128)0x3F800000u).m128_f32[0]);
}

// ============================================================================
//  World Options
// ============================================================================

// Per frame handling of density, traffic and area options.
char update_world_options(void) {
    int value_1, value_3, value_7;
    uint64 entity;
    int64 value_2, value_4, entity_2, value_5, current_world_options_shared, value_6, entity_3, value_8;
    uint32 vehicle_seat_occupant;
    int128 model_hash, wide_1, wide_2, wide_3;
    Vec256 vector_1;
    uint64 *i;
    uint64 buffer_1[4];
    uint64 buffer_2[4];
    uint64 buffer_3[2];
    float buffer_4[3];
    double buffer_5[5];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_4 = 0;
    LOW32(buffer_5[0]) = 2;
    memset(&vector_1, 0, sizeof(vector_1));
    apply_world_engine_state();
    if ((uint32)weather_blend_percent < 0x64 && !(uint32)take_button_press(4)) {
        *(uint64 *)&wide_1 = AS_UINT32((float)weather_blend_percent * 0.0099999998);
        call_native_with_result(NATIVE_SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME, &wide_1, 1, (char *)&vector_1);
    }
    value_1 = AT(uint32, world_options_shared, 1172) | AT(uint32, world_options_shared, 1168) | area_entity_option_a |
              area_option_first_state | area_option_second_state;
    if (!weather_option_pending)
        update_ped_size_scaling(0);
    if (!world_option_master_switch)
        update_big_heads(0);
    if (world_engine_saved_option || world_chaos_option_c || world_chaos_option_b || world_chaos_option_a || weather_option_pending ||
        (LOW8(entity) = value_1 | world_option_master_switch, value_1 | world_option_master_switch)) {
        LOW32(entity) = get_player_position(&model_hash, buffer_4);
        if ((uint32)entity) {
            memset(buffer_1, 0, sizeof(buffer_1));
            memset(buffer_2, 0, sizeof(buffer_2));
            get_ped_vehicle(&model_hash, buffer_3);
            call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)buffer_2);
            call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)buffer_1);
            AT(uint64, world_options_shared, 368) = read_game_global_pointer(GAME_E0DBCB0);
            AT(uint64, world_options_shared, 376) = get_entity_from_handle(buffer_1);
            AT(uint64, world_options_shared, 384) = get_entity_from_handle(buffer_3);
            AT(uint64, world_options_shared, 392) = get_entity_from_handle(buffer_2);
            if (weather_option_pending)
                update_ped_size_scaling(buffer_4);
            if (world_option_master_switch)
                update_big_heads(1);
            LOW8(entity) = update_world_chaos_peds(buffer_4, buffer_5, value_2);
            if (value_1)
                LOW8(entity) = push_nearby_vehicles_away(buffer_4, buffer_5);
            if (world_engine_saved_option) {
                value_3 = 0;
                LOW32(entity) = menu_frame_counter / 0xAu;
                if (!(menu_frame_counter % 0xAu)) {
                    while (value_3 != 2) {
                        LOW8(entity) = world_options_shared;
                        if (AT(uint32, world_options_shared, 168) > 0xBu)
                            break;
                        entity = find_next_entity_in_ring(buffer_4, 0.0, 80.0);
                        if (entity) {
                            entity_2 = entity;
                            vehicle_seat_occupant = get_vehicle_seat_occupant(entity, 0, value_4);
                            value_5 = 0;
                            entity = AT(uint32, world_options_shared, 168);
                            for (i = (uint64 *)(world_options_shared + 176);; i += 2) {
                                if (entity == value_5) {
                                    LOW8(entity) = 0;
                                    goto LABEL_33;
                                }
                                if (*i == entity_2)
                                    break;
                                ++value_5;
                            }
                            LOW8(entity) = (uint32)entity > (uint32)value_5;
                        LABEL_33:
                            if (vehicle_seat_occupant != 0x1FFFF && !(uint8)entity) {
                                LOW32(entity) = get_entity_handle_limited(entity_2, &wide_3, (int *)buffer_5);
                                if ((uint32)entity) {
                                    entity = get_entity_from_handle(&wide_3);
                                    if (entity == entity_2) {
                                        wide_1 = wide_3;
                                        call_native_with_result(NATIVE_GET_VEHICLE_ENGINE_HEALTH, &wide_1, 2, (char *)&vector_1);
                                        current_world_options_shared = world_options_shared;
                                        value_6 = AT(uint32, world_options_shared, 168);
                                        value_7 = value_6 + 1;
                                        value_6 *= 16;
                                        AT(uint32, world_options_shared, 168) = value_7;
                                        *(uint64 *)(current_world_options_shared + value_6 + 176) = entity_2;
                                        *(uint32 *)(current_world_options_shared + value_6 + 184) = AT(uint32, entity_2, 156);
                                        *(float *)(current_world_options_shared + value_6 + 188) = vector_1.m256_f32[0];
                                        *(uint64 *)&wide_2 = 0;
                                        call_native_with_result(NATIVE_SET_VEHICLE_ENGINE_HEALTH, &wide_1, 3, (char *)&vector_1);
                                        *(uint64 *)&wide_2 = 0;
                                        *((uint64 *)&wide_2 + 1) = 1;
                                        value_8 = 1;
                                        call_native_with_result(NATIVE_SET_VEHICLE_ENGINE_ON, &wide_1, 5, (char *)&vector_1);
                                        entity = get_ped_by_pool_index(vehicle_seat_occupant);
                                        if (entity) {
                                            entity_3 = entity;
                                            LOW32(entity) = is_ped_safe_to_use(entity);
                                            if ((uint32)entity) {
                                                LOW32(entity) = has_free_task_slots();
                                                if ((uint32)entity) {
                                                    LOW32(entity) = get_entity_handle_limited(entity_3, &wide_3, (int *)buffer_5);
                                                    if ((uint32)entity) {
                                                        wide_1 = wide_3;
                                                        wide_2 = 0u;
                                                        LOW8(entity) = call_native_with_result(NATIVE_TASK_LEAVE_ANY_VEHICLE, &wide_1, 4,
                                                                                               (char *)&vector_1);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        ++value_3;
                    }
                }
            }
        }
    }
    return entity;
}

// Probably: applies a world toggle that switches vehicle engines and restores them.
uint64 apply_world_engine_state() {
    int value_1, current_world_chaos_option_b, value_2, unused_weather_hash, unused_weather_hash_2, value_8;
    int64 current_world_options_shared, value_10, value_11, value_12, value_13, value_14;
    bool value_3, value_4;
    uint32 value_5, value_6, value_7;
    uint64 result, i;
    int64 value_9;
    Vec256 vector_1;
    int128 wide_1;
    uint8 *text;
    uint128 buffer_1[4];

    value_1 = 1000;
    memset(&vector_1, 0, sizeof(vector_1));
    current_world_chaos_option_b = world_chaos_option_b;
    current_world_options_shared = world_options_shared;
    if (!world_chaos_option_b)
        value_1 = 0;
    if (value_1 != *(uint32 *)world_options_shared && !(uint32)take_button_press(2)) {
        value_2 = *(uint32 *)current_world_options_shared;
        if (!*(uint32 *)current_world_options_shared) {
            AT(uint32, world_options_shared, 144) = get_unused_weather_hash((uint32 *)GAME_DB96D10);
            unused_weather_hash = get_unused_weather_hash((uint32 *)GAME_DB96D14);
            current_world_options_shared = world_options_shared;
            AT(uint32, world_options_shared, 148) = unused_weather_hash;
            value_3 = (*(uint64 *)GAME_DB96D18) > 0.5;
            value_4 = (*(uint64 *)GAME_DB96D18) == 0.5;
            AT(uint32, current_world_options_shared, 172) = (*(uint64 *)GAME_DB96D18);
            AT(uint32, current_world_options_shared, 152) =
                *(uint32 *)(current_world_options_shared + 4LL * (value_3 | (uint8)value_4) + 144);
            if ((*(uint64 *)GAME_DB96D4C) < 0) {
                unused_weather_hash_2 = 0;
            } else {
                unused_weather_hash_2 = get_unused_weather_hash((uint32 *)GAME_DB96D4C);
                current_world_options_shared = world_options_shared;
            }
            AT(uint32, current_world_options_shared, 156) = unused_weather_hash_2;
            value_2 = *(uint32 *)current_world_options_shared;
        }
        if (value_2 == 1000) {
            value_5 = AT(uint32, current_world_options_shared, 156);
            if (value_5) {
                set_weather_now(value_5);
                current_world_options_shared = world_options_shared;
            }
        }
        value_6 = AT(uint32, current_world_options_shared, 144);
        if (value_6 && (value_7 = AT(uint32, current_world_options_shared, 148)) != 0) {
            if (current_world_chaos_option_b) {
                if (AT(uint32, current_world_options_shared, 156))
                    set_weather_now(0xB677829F);
                else
                    set_weather_mix(AT(uint32, current_world_options_shared, 152), 0xB677829F, 1u, 1.0);
                value_8 = 1000;
            } else {
                value_8 = 0;
                set_weather_mix(value_6, value_7, 0, AT(float, current_world_options_shared, 172));
            }
        } else {
            world_chaos_option_b = 0;
            text = translate_text("The weather state could not be read");
            show_refusal_message(text);
            value_8 = 0;
        }
        current_world_options_shared = world_options_shared;
        *(uint32 *)world_options_shared = value_8;
    }
    result = (uint32)world_engine_saved_option;
    value_9 = world_engine_saved_option != 0;
    if (AT(uint32, current_world_options_shared, 4) != value_9) {
        if (world_engine_saved_option) {
            AT(uint32, current_world_options_shared, 8) = world_engine_state_mode;
            world_engine_state_mode = 2;
        } else {
            if (world_engine_state_mode == 2)
                world_engine_state_mode = AT(uint32, current_world_options_shared, 8);
            value_10 = 0;
            for (i = 0;; ++i) {
                result = AT(uint32, current_world_options_shared, 168);
                if (i >= result)
                    break;
                value_11 = *(uint64 *)(current_world_options_shared + value_10 + 176);
                if (AT(uint32, value_11, 156) == *(uint32 *)(current_world_options_shared + value_10 + 184) &&
                    (uint32)is_entity_vehicle(*(uint64 *)(current_world_options_shared + value_10 + 176))) {
                    get_entity_script_handle(value_11, buffer_1);
                    if (get_entity_from_handle(buffer_1) == value_11) {
                        wide_1 = buffer_1[0];
                        value_12 = *(uint32 *)(world_options_shared + value_10 + 188);
                        call_native_with_result(NATIVE_SET_VEHICLE_ENGINE_HEALTH, &wide_1, 3, (char *)&vector_1);
                        value_12 = 0;
                        value_13 = 1;
                        value_14 = 0;
                        call_native_with_result(NATIVE_SET_VEHICLE_ENGINE_ON, &wide_1, 5, (char *)&vector_1);
                    }
                }
                current_world_options_shared = world_options_shared;
                value_10 += 16;
            }
            AT(uint32, current_world_options_shared, 168) = 0;
        }
        AT(uint32, current_world_options_shared, 4) = value_9;
    }
    return result;
}

// Applies and reverts world options on entities around the player.
char apply_area_entity_options(int64 arg_1, int64 text) {
    int64 current_world_options_shared, value_1, value_3, value_4, ped, entity, value_7, value_12, value_14, entity_2, entity_3, value_17,
        value_19, value_20;
    int value_2, value_5, value_6, value_8, value_9, value_10, value_21, value_22;
    int is_entity_within_radius_2, is_area_option_applicable_2;
    uint32 i, vehicle_seat_occupant, j, value_15;
    uint64 ped_2;
    char value_11, value_13;
    int128 wide_1;
    bool value_16, value_18;
    int128 *pointer_1;
    int128 *pointer_2;
    uint64 buffer_1[3];
    float *pointer_3;
    int128 *tracked_entity_slot;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    pointer_3 = (float *)arg_1;
    current_world_options_shared = world_options_shared;
    value_1 = AT(uint32, world_options_shared, 1168);
    value_21 = (area_option_second_state != 0) + 2 * (area_option_first_state != 0) + 4 * (area_entity_option_a != 0);
    while ((int)value_1 > 0) {
        value_2 = 0;
        value_22 = 0;
        value_20 = value_1 - 1;
        value_3 = 32 * (value_1 - 1);
        value_4 = current_world_options_shared + value_3 + 400;
        ped = *(uint64 *)(current_world_options_shared + value_3 + 416);
        tracked_entity_slot = (int128 *)value_4;
        if (AT(uint32, ped, 156) == AT(uint32, value_4, 24)) {
            value_2 = 0;
            if (AT(uint8, ped, 48) == 2) {
                entity = get_entity_from_handle(tracked_entity_slot);
                LOW8(value_5) = entity == ped;
                value_22 = value_5;
                if (pointer_3) {
                    if (entity == ped) {
                        is_entity_within_radius_2 = is_entity_within_radius(ped, pointer_3, 120.0);
                        LOW8(value_6) = 1;
                        value_22 = value_6;
                        if (is_entity_within_radius_2 && ped != AT(uint64, world_options_shared, 384) &&
                            ped != AT(uint64, world_options_shared, 392) && (uint32)is_entity_population_type(ped, 1u) &&
                            !has_entity_component_bit(ped)) {
                            for (i = 0; i != 16; ++i) {
                                vehicle_seat_occupant = get_vehicle_seat_occupant(ped, i, value_7);
                                if (vehicle_seat_occupant != 0x1FFFF) {
                                    ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                                    if (ped_2) {
                                        value_2 = 0;
                                        if (ped_2 == AT(uint64, world_options_shared, 368) ||
                                            ped_2 == AT(uint64, world_options_shared, 376) || !(uint32)is_entity_population_type(ped_2, 1u))
                                            goto LABEL_21;
                                    }
                                }
                            }
                            value_2 = value_21;
                        }
                    }
                }
            } else {
                value_22 = 0;
            }
        }
    LABEL_21:
        value_8 = value_2;
        value_9 = ~value_2;
        value_19 = ped;
        for (j = 1;; j *= 2) {
            current_world_options_shared = world_options_shared;
            if (j >= 0x40)
                break;
            value_10 = *(uint8 *)(world_options_shared + value_3 + 429);
            if ((value_10 & value_9 & j) != 0) {
                if ((uint8)value_22 && (*(uint8 *)(world_options_shared + value_3 + 428) & (uint8)j) != 0) {
                    set_area_entity_option(tracked_entity_slot, j, 0);
                    current_world_options_shared = world_options_shared;
                    value_11 = 12;
                    if (j != 4)
                        value_11 = *(uint8 *)(world_options_shared + value_3 + 430);
                    *(uint8 *)(world_options_shared + value_3 + 430) = value_11;
                }
                *(uint8 *)(current_world_options_shared + value_3 + 428) &= ~(uint8)j;
                *(uint8 *)(current_world_options_shared + value_3 + 429) &= ~(uint8)j;
            } else if ((j & value_8 & ~value_10) != 0) {
                value_12 = value_19;
                pointer_1 = tracked_entity_slot;
                *(uint8 *)(world_options_shared + value_3 + 429) = j | value_10;
                if (is_area_option_applicable(value_12, pointer_1, j)) {
                    pointer_2 = tracked_entity_slot;
                    *(uint8 *)(world_options_shared + value_3 + 428) |= j;
                    set_area_entity_option(pointer_2, j, 1u);
                    if (j == 4)
                        value_13 = 0;
                    else
                        value_13 = *(uint8 *)(world_options_shared + value_3 + 430);
                    *(uint8 *)(world_options_shared + value_3 + 430) = value_13;
                }
            }
        }
        if (*(uint8 *)(world_options_shared + value_3 + 430)) {
            if (!(uint8)value_22 || value_19 == AT(uint64, world_options_shared, 384)) {
                value_1 = value_20;
            LABEL_46:
                *(uint8 *)(current_world_options_shared + value_3 + 430) = 0;
                goto LABEL_48;
            }
            value_1 = value_20;
            if (value_19 == AT(uint64, world_options_shared, 392))
                goto LABEL_46;
            is_area_option_applicable_2 = is_area_option_applicable(value_19, tracked_entity_slot, 4);
            current_world_options_shared = world_options_shared;
            if (!is_area_option_applicable_2)
                goto LABEL_46;
            if (*(uint8 *)(world_options_shared + value_3 + 430) && !(menu_frame_counter % 5u)) {
                set_vehicle_doors_or_parts(tracked_entity_slot, 0);
                current_world_options_shared = world_options_shared;
                --*(uint8 *)(world_options_shared + value_3 + 430);
            }
        } else {
            value_1 = value_20;
        }
    LABEL_48:
        if (!*(uint8 *)(current_world_options_shared + value_3 + 428) && !*(uint8 *)(current_world_options_shared + value_3 + 430)) {
            value_14 = (uint32)(AT(uint32, current_world_options_shared, 1168) - 1);
            AT(uint32, current_world_options_shared, 1168) = value_14;
            value_14 *= 32;
            wide_1 = *(uint128 *)(current_world_options_shared + 400 + value_14 + 16);
            *(uint128 *)(current_world_options_shared + value_3 + 400) = *(uint128 *)(current_world_options_shared + 400 + value_14);
            *(uint128 *)(current_world_options_shared + value_3 + 416) = wide_1;
        }
    }
    value_15 = 0;
    value_16 = pointer_3 != 0 && value_21 != 0;
    while (1) {
        LOW8(entity_2) = value_16 && value_15 < 2;
        if ((uint8)entity_2 != 1)
            break;
        if (AT(uint32, current_world_options_shared, 1168) > 0x17u)
            break;
        LOW32(entity_2) = menu_frame_counter / 5u;
        if (menu_frame_counter % 5u)
            break;
        entity_2 = find_next_entity_in_ring(pointer_3, 0.0, 60.0);
        if (!entity_2)
            break;
        current_world_options_shared = world_options_shared;
        entity_3 = entity_2;
        value_17 = 32LL * AT(uint32, world_options_shared, 1168);
        entity_2 = -32;
        while (value_17 != entity_2 + 32) {
            value_18 = *(uint64 *)(world_options_shared + entity_2 + 448) == entity_3;
            entity_2 += 32;
            if (value_18)
                return entity_2;
        }
        if ((uint32)get_vehicle_kind(entity_3) - 3 >= 0xFFFFFFFE) {
            LOW32(entity_2) = get_entity_handle_limited(entity_3, buffer_1, (int *)text);
            if (!(uint32)entity_2)
                return entity_2;
            entity_2 = get_entity_from_handle(buffer_1);
            if (entity_2 != entity_3)
                return entity_2;
            current_world_options_shared = world_options_shared;
            *(uint64 *)(world_options_shared + value_17 + 400) = buffer_1[0];
            *(uint64 *)(current_world_options_shared + value_17 + 408) = buffer_1[1];
            *(uint64 *)(current_world_options_shared + value_17 + 416) = entity_3;
            *(uint32 *)(current_world_options_shared + value_17 + 424) = AT(uint32, entity_3, 156);
            *(uint8 *)(current_world_options_shared + value_17 + 430) = 0;
            *(uint16 *)(current_world_options_shared + value_17 + 428) = 0;
            ++AT(uint32, current_world_options_shared, 1168);
        }
        ++value_15;
    }
    return entity_2;
}

// Applies one option to an entity by kind.
int64 set_area_entity_option(int128 *tracked_entity_slot, int arg_1, uint32 arg_2) {
    int64 value_1, result, value_2;
    Vec256 vector_1;
    int128 wide_1;

    wide_1 = *tracked_entity_slot;
    memset(&vector_1, 0, sizeof(vector_1));
    switch (arg_1) {
    case 4:
        return set_vehicle_doors_or_parts(tracked_entity_slot, arg_2);
    case 2:
        value_2 = arg_2 ^ 1;
        value_1 = NATIVE_SET_ENTITY_VISIBLE;
        break;
    case 1:
        value_2 = arg_2;
        value_1 = NATIVE_FREEZE_ENTITY_POSITION;
        break;
    default:
        return result;
    }
    return call_native_with_result(value_1, &wide_1, 3, (char *)&vector_1);
}

// Checks an entity is visible or an unoccupied vehicle.
int64 is_area_option_applicable(int64 entity, int128 *pointer_1, int64 arg_1) {
    uint32 value_1, value_2;
    int vehicle_seat_occupant;
    Vec256 vector_1;
    int128 wide_1;

    wide_1 = *pointer_1;
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)arg_1 == 2)
        return call_native_with_result(NATIVE_IS_ENTITY_VISIBLE, &wide_1, 2, (char *)&vector_1) & 1;
    if ((uint32)arg_1 != 4)
        return 1;
    value_1 = 0;
    do {
        value_2 = value_1;
        if (value_1 == 16)
            break;
        vehicle_seat_occupant = get_vehicle_seat_occupant(entity, value_1, arg_1);
        value_1 = value_2 + 1;
    } while (vehicle_seat_occupant == 0x1FFFF);
    return value_2 >= 0x10;
}

// Steps through the pool for an entity between two distances.
int64 find_next_entity_in_ring(int64 arg_1, float amount_1, float amount_2) {
    int64 game_global_pointer, value_1, ped, value_5, game_global_pointer_2;
    uint32 value_2, value_3, value_4;
    int64 *current_world_options_shared;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if (game_global_pointer && (value_1 = AT(uint64, game_global_pointer, 32)) != 0) {
        value_2 = AT(uint32, game_global_pointer, 12);
        if (value_2 > 0x1000)
            return 0;
    } else {
        value_2 = 0;
        value_1 = 0;
    }
    value_3 = value_2;
    game_global_pointer_2 = game_global_pointer;
    while (value_3-- != 0) {
        current_world_options_shared = (int64 *)world_options_shared;
        value_4 = AT(uint32, world_options_shared, 160);
        AT(uint32, world_options_shared, 160) = value_4 + 1;
        value_5 = value_4 % value_2;
        if ((~*(uint32 *)(value_1 + 4 * value_5) & 0x1FFFF) == 0) {
            ped = *(uint64 *)game_global_pointer_2 + value_5 * AT(uint32, game_global_pointer_2, 8);
            if (*(uint64 *)game_global_pointer_2) {
                if (is_entity_within_radius(*(uint64 *)game_global_pointer_2 + value_5 * AT(uint32, game_global_pointer_2, 8),
                                            (float *)arg_1, amount_2) &&
                    !is_entity_within_radius(ped, (float *)arg_1, amount_1) &&
                    (uint32)is_ped_allowed_target(ped, 1, current_world_options_shared[46], current_world_options_shared[47],
                                                  current_world_options_shared[48], current_world_options_shared[49]) &&
                    !has_entity_component_bit(ped) && !is_known_vehicle_model(ped)) {
                    return ped;
                }
            }
        }
    }
    return 0;
}

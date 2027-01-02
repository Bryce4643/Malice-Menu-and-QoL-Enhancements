// ============================================================================
//  Missions
//  Extra jobs and their messages, vault doors and the mission menu pages.
//
//  In this file:
//    Job Messages                                 6
//    Running Jobs                                 22
//    Vault Doors                                  3
//    Menu Pages                                   4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Job Messages
// ============================================================================

// Removes the job's two timers or markers and clears pending values.
int64 clear_job_messages(void) {
    int64 result;

    remove_blip_if_possible(&storm_job_extra_blip);
    result = remove_blip_if_possible(&storm_job_blip);
    LOW32(storm_driver_task_state) = 0;
    LOW32(storm_job_finished_state) = 0;
    return result;
}

// Adds a title and text to a small message queue.
int64 push_job_message(int64 text, int64 text_2, float amount_1) {
    int current_storm_job_state;
    int64 value_1, result;

    current_storm_job_state = storm_job_state;
    if (storm_job_state == 3) {
        remove_array_element(&missions_data_2ec4f4, 124, 0, &storm_job_state);
        current_storm_job_state = storm_job_state;
    }
    value_1 = 31LL * current_storm_job_state;
    storm_job_state = current_storm_job_state + 1;
    append_string_capped(&storm_event_timer[value_1 + 218], (int64)&storm_event_timer[value_1 + 230], (uint8 *)text);
    result = (int64)append_string_capped(&storm_event_timer[value_1 + 230], (int64)&storm_event_timer[value_1 + 248], (uint8 *)text_2);
    *(float *)&storm_event_timer[value_1 + 248] = amount_1;
    ++storm_job_event_count;
    return result;
}

// Clears the job message queue and pushes one new message for six seconds.
int64 replace_job_message(int64 text, int64 text_2) {
    int64 result;

    remove_blip_if_possible(&storm_job_blip);
    result = remove_job_entities_of_kind(8);
    LOW32(storm_job_finished_state) = 0;
    if (text)
        return push_job_message(text, text_2, 6.0);
    return result;
}

// Fills a job message template with numbers.
int64 expand_message_template(uint16 *append_string_capped_2, int64 text, int *pointer_1) {
    int64 result;
    int value_1;
    uint8 *i;
    uint16 *format_short_number_2;

    for (i = translate_text((uint8 *)&missions_data_2791b4 + *((int *)&missions_data_2791b4 + *pointer_1));; ++i) {
        result = (uint8)*i;
        if (!*i || (uint64)append_string_capped_2 >= text - 1)
            break;
        if ((uint32)result == 38) {
            value_1 = pointer_1[3];
            goto LABEL_9;
        }
        if ((uint32)result == 37) {
            value_1 = pointer_1[2];
            if (*pointer_1 == 2) {
                format_short_number_2 = (uint16 *)format_short_number(append_string_capped_2, text, AS(vec_f4, (float)value_1));
            LABEL_10:
                append_string_capped_2 = format_short_number_2;
                continue;
            }
        LABEL_9:
            format_short_number_2 = format_number(append_string_capped_2, text, value_1, 0);
            goto LABEL_10;
        }
        *append_string_capped_2 = (uint8)result;
        append_string_capped_2 = (uint16 *)((char *)append_string_capped_2 + 1);
    }
    return result;
}

// Returns a random string from a text group.
int64 pick_random_phrase(int64 arg_1, uint32 arg_2) {
    uint32 random_below;

    random_below = get_random_below_1049e0(*(uint16 *)(arg_1 + 8LL * arg_2 + 20));
    return (int64)get_data_string(arg_1, arg_2, random_below);
}

// Joins random phrases into one comment.
int64 compose_chat_message(int64 arg_1, int arg_2, int64 arg_3, int64 text) {
    int value_1, value_2;
    int64 result;
    uint8 *random_phrase;
    uint8 *append_string_capped_2;
    uint8 *random_phrase_2;
    uint8 *random_phrase_3;

    value_1 = 5 * arg_2;
    if ((uint32)get_random_below_1049e0(0x64u) >= 0x28) {
        random_phrase = (uint8 *)pick_random_phrase(arg_1, value_1 + 44);
        append_string_capped_2 = append_string_capped((uint8 *)arg_3, text, random_phrase);
        random_phrase_2 = (uint8 *)pick_random_phrase(arg_1, value_1 + 45);
        arg_3 = (int64)append_string_capped(append_string_capped_2, text, random_phrase_2);
        result = get_random_below_1049e0(0x64u);
        if ((uint32)result > 0x2C)
            return result;
        value_2 = 46;
    } else {
        value_2 = 43;
    }
    random_phrase_3 = (uint8 *)pick_random_phrase(arg_1, value_2 + value_1);
    return (int64)append_string_capped((uint8 *)arg_3, text, random_phrase_3);
}

// ============================================================================
//  Running Jobs
// ============================================================================

// Ends or abandons the storm chasing job and cleans everything up. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 end_storm_job(float *pointer_1) {
    int64 value_1, current_storm_job_table, value_5, value_8, current_job_rank_table, value_9, entity, result;
    int current_storm_job_payout, job_table_value, value_2, job_table_value_2, value_3, value_4, value_6, value_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    uint32 random_below, value_11;
    float amount_1, amount_2, amount_3, amount_4;
    uint64 value_10;
    uint8 *text;
    uint8 *text_2;
    int *pointer_2;
    uint8 *text_3;
    uint8 *text_4;
    uint8 *text_5;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    LOW32(storm_job_stage) = 0;
    storm_job_clock = 0;
    storm_job_mode = 0;
    HIGH32(weather_long_2ec130) = 0;
    current_storm_job_payout = (int)(float)(*(float *)&storm_job_score - *(float *)&storm_job_start_time);
    if (storm_job_payout >= current_storm_job_payout)
        current_storm_job_payout = storm_job_payout;
    storm_job_payout = current_storm_job_payout;
    if (pointer_1) {
        current_storm_job_table = storm_job_table;
        job_table_value = pick_job_table_value();
        value_2 = DWORD2(chosen_job_offer);
        job_table_value_2 = job_table_value;
        if (DWORD2(chosen_job_offer)) {
            if (*(uint32 *)(get_data_table_record_1517d9(current_storm_job_table, 4u, chosen_job_offer) + 24))
                int_2eca1c = 0;
            value_3 = DWORD1(chosen_job_offer)--;
            value_4 = 0;
            if (value_3 >= 2)
                value_4 = value_2;
            DWORD2(chosen_job_offer) = value_4;
            generate_job_offers(current_storm_job_table, job_table_value_2);
            if (value_3 <= 1) {
                text = translate_text("CONTRACT EXPIRED");
                text_2 = translate_text("Weazel News has new offers");
                push_job_message(text, text_2, 6.0);
            }
        } else {
            generate_job_offers(current_storm_job_table, job_table_value);
        }
        if (int_2eca2c && !(uint32)storm_job_finished_state) {
            value_5 = long_2eca30;
            value_6 = long_2ec11c;
            vector_1 = (Vec128)0x44C80000u;
            vector_2.m128_i32[0] = 1065353216;
            vector_2.m128_i32[1] = 1065353216;
            vector_2.m128_i32[2] = 1065353216;
            vector_2.m128_i32[3] = 1065353216;
            random_below = get_random_below_1049e0(0x50u);
            value_7 = value_6 & ~(value_6 >> 31);
            while (value_7-- != 0) {
                value_8 = random_below % value_6;
                vector_3 = (Vec128) * (uint32 *)(value_5 + 8 * value_8 + 4);
                vector_3.m128_f32[0] = vector_3.m128_f32[0] - pointer_1[1];
                amount_1 = *(float *)(value_5 + 8LL * (uint32)value_8) - *pointer_1;
                vector_4 = vector_3;
                vector_4.m128_f32[0] = (float)(amount_1 * amount_1) + (float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]);
                vector_5 = vector_4;
                vector_5.m128_i32[0] = sqrtf(vector_4.m128_f32[0]);
                vector_6 = vector_1;
                vector_6.m128_f32[0] = vector_1.m128_f32[0] / vector_5.m128_f32[0];
                amount_2 = v_blendvps(vector_2, vector_6, v_cmpltss(vector_1, vector_5)).m128_f32[0];
                amount_3 = (float)(amount_1 * amount_2) + *pointer_1;
                *(float *)&storm_target_position = amount_3;
                amount_4 = (float)(amount_2 * vector_3.m128_f32[0]) + pointer_1[1];
                *((float *)&storm_target_position + 1) = amount_4;
                if (vector_5.m128_f32[0] >= 250.0) {
                    vector_2.m128_i32[0] = 1065353216;
                    vector_2.m128_i32[1] = 1065353216;
                    vector_2.m128_i32[2] = 1065353216;
                    vector_2.m128_i32[3] = 1065353216;
                    vector_1 = (Vec128)0x44C80000u;
                    if (!(uint32)is_point_excluded(amount_3, amount_4)) {
                        pointer_2 = (int *)(pointer_1 + 2);
                        if ((uint32)get_ground_height_at((int64)buffer_1, AS_DOUBLE((uint64)(uint32)storm_target_position),
                                                         AS_DOUBLE((uint64)HIGH32(storm_target_position)), 1000.0) == 2)
                            pointer_2 = buffer_1;
                        storm_target_height = *pointer_2;
                        storm_job_finished_state = 1;
                        int_2ec924 = menu_frame_counter;
                        text_3 = translate_text("Stranded");
                        update_job_blip(&storm_job_blip, &storm_target_position, -784380772, text_3);
                        text_4 = translate_text("SOMEBODY IS STRANDED");
                        text_5 = translate_text("Pick them up by car, the map shows where");
                        push_job_message(text_4, text_5, 8.0);
                        break;
                    }
                }
                ++random_below;
            }
        }
    }
    current_job_rank_table = job_rank_table;
    value_9 = 0;
    value_10 = 0;
    while (current_job_rank_table && value_10 <= 0x17) {
        entity = get_entity_from_handle((uint64 *)(value_9 + current_job_rank_table));
        if (entity && (uint32)is_ped_safe_to_use(entity) && !is_entity_in_vehicle(value_9 + job_rank_table)) {
            value_11 = 3600;
            if (!is_frame_rate_high)
                value_11 = 1800;
            if (menu_frame_counter - *(uint32 *)(job_rank_table + value_9 + 16) < value_11)
                call_native_with_format(NATIVE_CLEAR_PED_TASKS_ADVANCED, (int128 *)(value_9 + job_rank_table), data_27918c, 7, 0);
        }
        current_job_rank_table = job_rank_table;
        ++value_10;
        AT(uint128, job_rank_table, value_9) = 0u;
        *(uint32 *)(current_job_rank_table + value_9 + 16) = 0;
        value_9 += 24;
    }
    remove_blip_if_possible(&storm_area_blip);
    remove_blip_if_possible(&storm_target_blip);
    restore_job_weather();
    return result;
}

// Runs the storm chasing job: offers, filming, viewers, payment and messages.
int64 update_storm_job(int128 *model_hash, uint64 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int current_storm_hit_state, value_1, current_storm_hit_state_2, value_5, value_6, current_storm_job_state, value_8, value_9,
        current_storm_passed_count, mobile_phone_state_2, value_14, value_15, current_storm_hit_state_3, job_rank_3;
    int value_17, current_storm_chase_request, value_23, current_storm_job_stage, value_29, value_31, current_storm_distance_to_player,
        current_storm_job_stage_2, mobile_phone_state_3, value_38, value_39, value_41, current_storm_passed_count_2,
        current_storm_job_stage_3;
    int current_storm_distance_to_player_2, value_43, value_44, current_storm_job_stage_4, value_45, current_storm_passed_count_3, value_46;
    int64 model_hash_2, mobile_phone_state, current_storm_job_table, data_table_record_2, current_storm_job_settings,
        current_storm_job_table_2, value_7, value_12, value_13, current_storm_job_table_3, current_storm_job_table_4,
        current_storm_job_table_5, text_8, entity;
    int64 value_28, value_30, value_32, result, value_34, entity_2, current_storm_job_settings_3, entity_3, current_storm_job_settings_4,
        data_table_record_6, current_storm_job_table_6, mobile_phone_state_4, data_table_record_7;
    uint32 value_2, value_3, job_rank, job_rank_2, random_below_2, random_below_3, random_below_4, value_22, job_rank_4, job_rank_5,
        value_25, value_27, value_33, value_42;
    int value_4, value_37;
    float amount_1, amount_2, amount_3, random_below, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11,
        amount_12, scale_job_reward_2;
    float amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23,
        entity_position, amount_24;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_11, vector_12, vector_13, vector_14, vector_15,
        vector_16, vector_17;
    Vec128 vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, current_storm_elapsed_seconds, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    uint64 value_10, value_11, value_26, value_40;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    Vec128 vector_9, vector_10;
    char value_16, value_18, value_24;
    bool value_19, value_20, value_21, value_35;
    uint32 value_36;
    uint64 *data_table_record;
    uint8 *text;
    uint8 *text_2;
    uint8 *text_3;
    uint8 *append_string_capped_2;
    uint8 *format_short_number_2;
    uint8 *append_string_capped_3;
    uint8 *format_number_2;
    uint8 *text_4;
    float *current_storm_job_settings_2;
    char *text_1;
    uint8 *text_5;
    uint8 *append_string_capped_4;
    uint8 *append_string_capped_5;
    uint8 *text_6;
    uint8 *text_7;
    uint32 *data_table_record_3;
    uint64 *pointer_2;
    char *text_9;
    uint64 *data_table_record_4;
    int64 *data_table_record_5;
    uint8 *text_10;
    uint8 *text_11;
    uint8 *text_12;
    uint8 *current_storm_job_title_text;
    char buffer_1[12];
    uint64 buffer_2[6];
    char buffer_3[24];
    char buffer_4[8];
    uint64 *pointer_3;
    int128 *model_hash_3;
    float *current_storm_job_settings_5;

    vector_29 = vector_1;
    pointer_3 = pointer_1;
    value_46 = 10;
    model_hash_3 = model_hash;
    if (menu_frame_counter % 0xAu == 3) {
        current_storm_hit_state = 0;
        if (get_ped_vehicle(model_hash, buffer_2))
            model_hash_2 = get_model_hash_by_handle(buffer_2);
        else
            model_hash_2 = 0;
        value_1 = 2;
        mobile_phone_state = call_native_int(NATIVE_GET_MOBILE_PHONE_STATE_FOR_PED, model_hash_3, 2, 0, 0, 0);
        current_storm_job_table = storm_job_table;
        value_2 = 0;
        mobile_phone_state_4 = mobile_phone_state;
        while (1) {
            storm_hit_state = current_storm_hit_state;
            if (!model_hash_2) {
                current_storm_hit_state_2 = 0;
                value_1 = 3;
                goto LABEL_14;
            }
            if (value_2 >= AT(uint16, current_storm_job_table, 36))
                break;
            data_table_record = (uint64 *)get_data_table_record_1517d9(current_storm_job_table, 2u, value_2++);
            value_35 = *data_table_record == model_hash_2;
            value_3 = 0;
            if (value_35)
                value_3 = value_2;
            current_storm_hit_state |= value_3;
        }
        current_storm_hit_state_2 = current_storm_hit_state;
    LABEL_14:
        value_4 = current_storm_hit_state_2 != 0;
        if ((uint32)(mobile_phone_state_4 - 13) < 3)
            value_4 = value_1;
        storm_passed_count = value_4;
    } else {
        current_storm_hit_state = storm_hit_state;
    }
    if (current_storm_hit_state)
        data_table_record_2 = get_data_table_record_1517d9(storm_job_table, 2u, current_storm_hit_state - 1);
    else
        data_table_record_2 = 0;
    job_rank = HIGH32(storm_job_stage);
    current_storm_job_settings = 0;
    if ((uint32)storm_job_stage)
        current_storm_job_settings = storm_job_settings;
    current_storm_job_settings_5 = (float *)current_storm_job_settings;
    current_storm_job_settings_4 = current_storm_job_settings;
    value_45 = HIGH32(storm_job_stage);
    if (!(uint32)storm_job_stage)
        job_rank = 5;
    current_storm_job_stage_4 = storm_job_stage;
    value_42 = job_rank;
    current_storm_passed_count_2 = storm_passed_count;
    current_storm_job_stage_3 = storm_job_stage;
    amount_23 = *(float *)&storm_distance_to_player;
    current_storm_distance_to_player_2 = storm_distance_to_player;
    if ((uint32)storm_job_stage)
        amount_1 = AT(float, storm_job_settings, 16) - *(float *)&storm_elapsed_seconds;
    else
        amount_1 = 0.0;
    amount_16 = amount_1;
    vector_28.m128_u64[0] = storm_job_settings;
    current_storm_passed_count_3 = storm_passed_count;
    amount_22 = amount_1;
    if (data_table_record_2)
        value_5 = AT(int, data_table_record_2, 16);
    else
        *(float *)&value_5 = 1.0;
    current_storm_job_table_2 = storm_job_table;
    amount_24 = *(float *)&value_5;
    value_43 = value_5;
    job_rank_2 = get_job_rank(storm_job_table);
    value_6 = 0;
    amount_17 = *(float *)(get_data_table_record_1517d9(current_storm_job_table_2, 3u, job_rank_2) + 12);
    value_44 = 0;
    amount_21 = amount_17;
    data_table_record_6 = get_data_table_record_1517d9(current_storm_job_table_2, 0, job_rank);
    if (int_2ec188 != int_2ec1b4) {
        if (int_2ec188) {
            int_2ec1b4 = 1;
            missions_int_2ec1bc = 0;
            missions_int_2ec19c = 0;
            missions_long_2ec194 = 0;
            LOW32(missions_long_2ec1a8) = 0;
            *(float *)storm_event_timer = (float)(uint32)get_random_below_1049e0(0x3Cu) + 40.0;
            ++storm_job_event_count;
            amount_2 = 4.0;
            text = translate_text("YOU'RE LIVE");
            text_2 = translate_text("Film the storm to keep your viewers");
        } else {
            text_3 = translate_text("Peak viewers: ");
            append_string_capped_2 = append_string_capped(buffer_2, buffer_4, text_3);
            format_short_number_2 =
                (uint8 *)format_short_number(append_string_capped_2, buffer_4, AS(vec_f4, *((float *)&missions_long_2ec194 + 1)));
            append_string_capped_3 = append_string_capped(format_short_number_2, buffer_4, ", $");
            format_number_2 = format_number(append_string_capped_3, buffer_4, missions_long_2ec1a8, 1);
            text_4 = translate_text(" in tips");
            append_string_capped(format_number_2, buffer_4, text_4);
            storm_job_elapsed_total += HIGH32(missions_long_2ec1a8);
            HIGH32(missions_long_2ec1a8) = 0;
            int_2ec1b4 = 0;
            missions_int_2ec1bc = 0;
            amount_2 = 6.0;
            text = translate_text("STREAM ENDED");
            text_2 = buffer_2;
        }
        push_job_message(text, text_2, amount_2);
    }
    LOW32(wide_6) = 1;
    LOW32(mobile_phone_state_4) = job_rank;
    current_storm_job_table_6 = storm_job_table;
    data_table_record_7 = get_data_table_record_1517d9(storm_job_table, 0, job_rank);
    current_storm_job_state = storm_job_state;
    vector_2 = vector_29;
    while (value_6 < current_storm_job_state) {
        value_7 = 31LL * value_6;
        *(float *)&value_8 = *(float *)&storm_event_timer[value_7 + 248] - vector_2.m128_f32[0];
        storm_event_timer[value_7 + 248] = value_8;
        if (*(float *)&value_8 <= 0.0) {
            remove_array_element(&missions_data_2ec4f4, 124, value_6, &storm_job_state);
            vector_2 = vector_29;
            ++storm_job_event_count;
            --value_6;
            current_storm_job_state = storm_job_state;
        }
        ++value_6;
    }
    value_9 = missions_int_2ec1bc;
    value_10 = vector_28.m128_u64[0];
    current_storm_passed_count = current_storm_passed_count_3;
    value_11 = 0;
    value_12 = 136LL * (missions_int_2ec1bc & (uint32) ~(missions_int_2ec1bc >> 31));
    while (value_12 != value_11) {
        *(float *)&storm_event_timer[value_11 / 4 + 46] = vector_2.m128_f32[0] + *(float *)&storm_event_timer[value_11 / 4 + 46];
        value_11 += 136LL;
    }
    if (value_9 && *(float *)&missions_int_2ec244 > 15.0) {
        remove_array_element(&missions_data_2ec1c4, 136, 0, &missions_int_2ec1bc);
        vector_2 = vector_29;
        ++storm_job_event_count;
    }
    mobile_phone_state_2 = mobile_phone_state_4;
    if (current_storm_passed_count && current_storm_job_settings_5) {
        if (current_storm_passed_count != 1)
            amount_24 = 1.0;
        vector_3 = (Vec128)AT(uint32, data_table_record_7, 32);
        if (current_storm_passed_count == 3)
            amount_3 = 1.5;
        else
            amount_3 = amount_24;
        *(float *)&storm_job_score =
            (float)(vector_2.m128_f32[0] * (float)(amount_3 * (float)(vector_3.m128_f32[0] * AT(float, value_10, 36)))) +
            *(float *)&storm_job_score;
        *((float *)&storm_job_score + 1) =
            AS_FLOAT(v_cmpltss((Vec128)0, vector_3).m128_u32[0] & vector_2.m128_i32[0]) + *((float *)&storm_job_score + 1);
    }
    wide_1 = 0x3D4CCCCDu;
    vector_4 = vector_2;
    vector_4.m128_f32[0] = vector_2.m128_f32[0] * 0.050000001;
    *(float *)&wide_1 = *(float *)&storm_intensity_level - (float)(vector_2.m128_f32[0] * 0.050000001);
    wide_2 = *(uint128 *)&PUT_DOWN(v_cmpltss(vector_4, (Vec128)(uint32)storm_intensity_level)) & wide_1;
    storm_intensity_level = wide_2;
    if (!int_2ec1b4) {
        LOW32(wide_6) = current_storm_passed_count;
        goto LABEL_77;
    }
    wide_5 = wide_2;
    *(float *)&missions_long_2ec194 = vector_2.m128_f32[0] + *(float *)&missions_long_2ec194;
    missions_int_2ec1b8 = current_storm_passed_count == 0;
    amount_24 = *(float *)storm_event_timer;
    vector_5 = AS(Vec128, 0u);
    random_below = (float)(uint32)get_random_below_1049e0(0x3E8u) / 1000.0;
    if (current_storm_passed_count) {
        current_storm_job_settings_2 = (float *)&missions_data_2791cc;
        if (current_storm_job_settings_5)
            current_storm_job_settings_2 = current_storm_job_settings_5;
        value_13 = 0;
        if (current_storm_passed_count == 3) {
            amount_4 = 1.3;
        } else {
            LOW8(value_13) = current_storm_passed_count == 1;
            amount_4 = data_243c90[value_13];
        }
        vector_6 = (Vec128)0x3F800000u;
        vector_6.m128_f32[0] = amount_21 + 1.0;
        amount_5 = (float)(amount_21 + 1.0) *
                   (float)((float)((float)(*(float *)&wide_5 + 1.0) * (float)(amount_4 * AT(float, data_table_record_7, 36))) *
                           current_storm_job_settings_2[10]);
        vector_5 = vector_6;
        vector_5.m128_f32[0] = amount_5;
    }
    vector_7.m128_i32[0] = 1039516303;
    vector_7.m128_i32[1] = 1039516303;
    vector_7.m128_i32[2] = 1039516303;
    vector_7.m128_i32[3] = 1039516303;
    vector_8.m128_i32[0] = 1048576000;
    vector_8.m128_i32[1] = 1048576000;
    vector_8.m128_i32[2] = 1048576000;
    vector_8.m128_i32[3] = 1048576000;
    amount_6 = maxf((float)((float)((float)(random_below + -0.5) * 0.02) + 1.0) *
                        (float)((float)((float)(vector_5.m128_f32[0] - amount_24) *
                                        minf(vector_29.m128_f32[0] *
                                                 v_blendvps(vector_8, vector_7, v_cmpltss((Vec128)LOW32(amount_24), vector_5)).m128_f32[0],
                                             1.0)) +
                                amount_24),
                    0.0);
    *(float *)storm_event_timer = amount_6;
    HIGH32(missions_long_2ec194) = maxf(amount_6, *((float *)&missions_long_2ec194 + 1));
    if (!current_storm_passed_count) {
        LOW32(wide_6) = 0;
        goto LABEL_77;
    }
    *(float *)&missions_int_2ec19c = *(float *)&missions_int_2ec19c - vector_29.m128_f32[0];
    if (*(float *)&missions_int_2ec19c <= 0.0) {
        *(float *)&data_table_record_7 = (float)(amount_6 / 12000.0) + 0.34999999;
        *(float *)&missions_int_2ec19c =
            (float)((float)((float)(uint32)get_random_below_1049e0(0x3E8u) / 1000.0) + 0.5) / minf(3.0, *(float *)&data_table_record_7);
        LOW32(data_table_record_7) = missions_long_2ec194;
        random_below_2 = get_random_below_1049e0(0x64u);
        random_below_3 = get_random_below_1049e0(0x64u);
        if (current_storm_job_stage_4 && random_below_2 < 0x32 && amount_22 < 60.0)
            goto LABEL_74;
        if (*(float *)&data_table_record_7 < 25.0 && random_below_2 < 0x2D || random_below_2 < 6) {
            value_39 = 8;
        } else {
            if (random_below_3 >= 0x19 || mobile_phone_state_2 != 0) {
                value_46 = 5;
                if (random_below_3 < 0x28 && current_storm_passed_count == 1)
                    goto LABEL_74;
                value_19 = random_below_3 < 0x19 && current_storm_passed_count == 3;
                if (value_19 || mobile_phone_state_2 == 0) {
                    value_14 = 3 * value_19 + 3;
                } else {
                    value_46 = 2;
                    if (mobile_phone_state_2 == 1)
                        goto LABEL_74;
                    value_14 = mobile_phone_state_2 < 4;
                }
            LABEL_73:
                value_46 = value_14;
            LABEL_74:
                generate_chat_line(current_storm_job_table_6, (uint32 *)&current_storm_job_settings_4, value_46, 0, 0);
                goto LABEL_75;
            }
            value_39 = 7;
        }
        value_14 = value_39;
        goto LABEL_73;
    }
LABEL_75:
    if ((float)((float)((float)(*(float *)storm_event_timer / 40000.0) * vector_29.m128_f32[0]) * 1000000.0) >
        (float)(uint32)get_random_below_1049e0(0xF4240u)) {
        current_storm_job_table_3 = current_storm_job_table_6;
        random_below_4 = get_random_below_1049e0(AT(uint16, current_storm_job_table_6, 92));
        vector_9.m128i_i32[0] = *(uint32 *)get_data_table_record_1517d9(current_storm_job_table_3, 9u, random_below_4);
        vector_9.m128i_i32[1] = vector_9.m128i_i32[0];
        vector_9.m128i_i32[2] = vector_9.m128i_i32[0];
        vector_9.m128i_i32[3] = vector_9.m128i_i32[0];
        missions_long_2ec1a8 = v_paddd((Vec128)(uint64)missions_long_2ec1a8, vector_9).m128i_u64[0];
        LOW32(wide_6) = 1;
        generate_chat_line(current_storm_job_table_3, (uint32 *)&current_storm_job_settings_4, 9, 1, vector_9.m128i_u32[0]);
    }
LABEL_77:
    text_1 = data_265828;
    current_storm_job_table_4 = storm_job_table;
    if ((uint32)storm_job_stage) {
        amount_7 = AT(float, data_table_record_6, 20) * AT(float, storm_job_settings, 24);
        text_1 = (char *)(storm_job_table + *(uint32 *)storm_job_settings);
    } else {
        amount_7 = 0.0;
    }
    *(float *)&data_table_record_7 = amount_7;
    value_15 = int_2ec1b4;
    current_storm_hit_state_3 = storm_hit_state;
    value_16 = *text_1;
    current_storm_passed_count_3 = storm_event_timer[0];
    job_rank_3 = get_job_rank(storm_job_table);
    amount_8 = vector_29.m128_f32[0];
    value_17 = DWORD2(chosen_job_offer);
    if (DWORD2(chosen_job_offer)) {
        if ((uint32)chosen_job_offer == 2) {
            if (!value_15 || !current_storm_job_stage_4 ||
                (amount_9 = *(float *)&current_storm_passed_count_3, *(float *)&current_storm_passed_count_3 <= *(float *)&int_2eca1c))
                amount_9 = *(float *)&int_2eca1c;
            int_2eca1c = LOW32(amount_9);
        } else {
            current_storm_passed_count_3 = job_rank_3;
            if (current_storm_job_settings_5)
                value_18 = *(uint8 *)(vector_28.m128_u64[0] + 8) & 1;
            else
                value_18 = 0;
            if (current_storm_job_stage_4 && (uint32)wide_6) {
                switch ((int)chosen_job_offer) {
                case 0:
                    if (!value_18 || (float)HIGH_INT32(chosen_job_offer) < amount_23)
                        goto LABEL_106;
                    goto LABEL_104;
                case 1:
                    value_20 = value_15 != 0;
                    value_21 = value_45 == 0;
                    goto LABEL_103;
                case 3:
                    value_20 = (value_16 & 0xFE) == 52;
                    goto LABEL_102;
                case 4:
                    value_20 = current_storm_hit_state_3 != 0;
                LABEL_102:
                    value_21 = value_45 < 2;
                LABEL_103:
                    if (value_21 && value_20)
                        goto LABEL_104;
                    goto LABEL_106;
                case 5:
                    if (*(float *)&data_table_record_7 < (float)HIGH_INT32(chosen_job_offer))
                        goto LABEL_106;
                LABEL_104:
                    amount_9 = vector_29.m128_f32[0] + *(float *)&int_2eca1c;
                    *(float *)&int_2eca1c = vector_29.m128_f32[0] + *(float *)&int_2eca1c;
                    break;
                default:
                    goto LABEL_106;
                }
            } else {
            LABEL_106:
                if (*(uint32 *)(get_data_table_record_1517d9(current_storm_job_table_4, 4u, chosen_job_offer) + 24)) {
                    int_2eca1c = 0;
                    amount_9 = 0.0;
                } else {
                    amount_9 = *(float *)&int_2eca1c;
                }
                amount_8 = vector_29.m128_f32[0];
            }
            job_rank_3 = current_storm_passed_count_3;
        }
        if ((float)value_17 <= amount_9) {
            vector_10.m128i_i32[1] = 1;
            vector_10.m128i_i32[2] = 1;
            vector_10.m128i_i32[3] = 1;
            DWORD2(chosen_job_offer) = 0;
            vector_10.m128i_i32[0] = missions_int_2eca18;
            job_player_stats = v_paddd((Vec128)(uint64)job_player_stats, vector_10).m128i_u64[0];
            value_22 = missions_int_2eca14;
            if (missions_int_2eca14) {
                storm_job_elapsed_total += missions_int_2eca14;
                job_rank_4 = job_rank_3;
                text_5 = translate_text("CONTRACT DONE");
                append_string_capped_4 = append_string_capped(buffer_2, buffer_3, text_5);
                append_string_capped_5 = append_string_capped(append_string_capped_4, buffer_3, "  +$");
                format_number(append_string_capped_5, buffer_3, value_22, 1);
                text_6 = translate_text("Weazel News says thanks");
                push_job_message(buffer_2, text_6, 6.0);
                job_rank_5 = get_job_rank(storm_job_table);
                amount_8 = vector_29.m128_f32[0];
                if (job_rank_5 > job_rank_4) {
                    text_7 = translate_text("RANK UP");
                    current_storm_job_table_5 = storm_job_table;
                    text_8 = (int64)text_7;
                    data_table_record_3 = (uint32 *)get_data_table_record_1517d9(storm_job_table, 3u, job_rank_4 + 1);
                    push_job_message(text_8, current_storm_job_table_5 + *data_table_record_3, 6.0);
                    amount_8 = vector_29.m128_f32[0];
                }
            }
        }
    }
    current_storm_chase_request = storm_chase_request;
    storm_chase_request = 0;
    game_native_call_count -= (current_storm_chase_request == 0) - 1;
    value_23 = (int)*(float *)&storm_job_score;
    pointer_2 = pointer_3;
    if (current_storm_chase_request == 1 && (int)*(float *)&storm_job_score > 0) {
        storm_job_elapsed_total += value_23;
        storm_job_money_earned += value_23;
        storm_job_score = 0;
        int_2ec1b0 = 0;
        *(float *)&storm_job_start_time = *(float *)&storm_job_start_time - (float)value_23;
        int_2eca5c = 0;
        goto LABEL_156;
    }
    if (current_storm_chase_request == 1) {
        text_9 = "No footage yet: film a storm";
    LABEL_154:
        text_12 = translate_text(text_9);
        show_refusal_message(text_12);
        goto LABEL_155;
    }
    if (current_storm_chase_request != 6) {
        if (current_storm_chase_request == 5 && DWORD2(chosen_job_offer) != 0) {
            DWORD2(chosen_job_offer) = 0;
            goto LABEL_156;
        }
        if (current_storm_chase_request == 5) {
            text_9 = "There is no contract to give up";
        } else {
            value_27 = current_storm_chase_request - 2;
            if (value_27 > 2)
                goto LABEL_156;
            if (DWORD2(chosen_job_offer)) {
                text_9 = "One contract at a time";
            } else {
                value_28 = 28LL * value_27;
                if (*(uint32 *)((char *)&job_offer_table + value_28 + 8)) {
                    wide_4 = *(uint128 *)((char *)&job_offer_table + value_28);
                    *(int128 *)((char *)&chosen_job_offer + 12) = *(uint128 *)((char *)&job_offer_table + value_28 + 12);
                    chosen_job_offer = wide_4;
                    *(uint32 *)((char *)&job_offer_table + value_28 + 8) = 0;
                    goto LABEL_156;
                }
                text_9 = "This one is taken";
            }
        }
        goto LABEL_154;
    }
    entity_position = 0.0;
    if ((uint32)storm_driver_task_state) {
        text_9 = "It is on its way already";
        goto LABEL_154;
    }
    if (get_ped_vehicle(model_hash_3, buffer_2)) {
        entity = get_entity_from_handle(buffer_2);
        if (entity == get_entity_from_handle(storm_job_ped_handle)) {
            text_9 = "It is on its way already";
            if (!(uint32)storm_driver_task_state)
                text_9 = "Get out of the old one first";
            goto LABEL_154;
        }
    }
    get_camera_position_rotation(buffer_1, &amount_14);
    value_24 = 1;
    value_25 = 0;
    amount_10 = -1.0 / (float)(sqrtf((float)(amount_14 * amount_14) + (float)(amount_15 * amount_15)) + 0.001);
    *(float *)&current_storm_job_settings_5 = amount_15 * amount_10;
    LOW32(wide_3) = 0x80000000;
    DWORD1(wide_3) = 0x80000000;
    DWORD2(wide_3) = 0x80000000;
    HIGH32(wide_3) = 0x80000000;
    vector_11.m128_f32[0] = amount_14 * amount_10;
    vector_11.m128_f32[1] = amount_14 * amount_10;
    vector_11.m128_f32[2] = amount_14 * amount_10;
    vector_11.m128_f32[3] = amount_14 * amount_10;
    vector_28 = vector_11;
    wide_6 = wide_3;
    while ((value_24 & 1) != 0 && value_25 <= AT(uint16, storm_job_table, 84)) {
        vector_12 = (Vec128)0x3F800000u;
        if (value_25) {
            data_table_record_4 = (uint64 *)get_data_table_record_1517d9(storm_job_table, 8u, value_25 - 1);
            vector_12 = (Vec128)0x3F800000u;
            if (data_table_record_4)
                vector_12 = (Vec128)*data_table_record_4;
        }
        *(float *)&value_26 = *(float *)&current_storm_job_settings_5 * AS_FLOAT(vector_12.m128_i32[1] ^ wide_6);
        *((float *)&value_26 + 1) = *(float *)&current_storm_job_settings_5 * vector_12.m128_f32[0];
        vector_13 = v_fmadd231ps((Vec128)value_26, vector_12, vector_28);
        vector_14.m128_i32[0] = 1118437376;
        vector_14.m128_i32[1] = 1118437376;
        vector_14.m128_i32[2] = 1118437376;
        vector_14.m128_i32[3] = 1118437376;
        value_40 = v_fmadd213ps(vector_13, vector_14, (Vec128)*pointer_2).m128_u64[0];
        value_41 = *((uint32 *)pointer_2 + 2);
        if ((uint32)find_road_spawn_point((int64 *)&value_40, &amount_18, &entity_position, 45.0)) {
            vector_15 = (Vec128)LOW32(amount_19);
            vector_15.m128_f32[0] =
                (float)((float)(amount_18 - *(float *)pointer_2) * (float)(amount_18 - *(float *)pointer_2)) +
                (float)((float)(amount_19 - *((float *)pointer_2 + 1)) * (float)(amount_19 - *((float *)pointer_2 + 1)));
            vector_16 = vector_15;
            vector_16.m128_i32[0] = sqrtf(vector_15.m128_f32[0]);
        } else {
            vector_16 = AS(Vec128, 0u);
        }
        ++value_25;
        value_24 = v_cmpnltss((Vec128)0x42200000u, vector_16).m128_u8[0] | v_cmpnltss(vector_16, (Vec128)0x430C0000u).m128_u8[0];
    }
    amount_20 = amount_20 + 0.5;
    if ((value_24 & 1) != 0) {
        text_9 = "No road near you";
        goto LABEL_154;
    }
    data_table_record_5 = (int64 *)get_data_table_record_1517d9(storm_job_table, 2u, missions_int_2ecc54);
    if (!(uint32)request_job_model_spawn(*data_table_record_5, 4u, &amount_18, entity_position, model_hash_3)) {
        text_9 = "A vehicle is still loading";
        goto LABEL_154;
    }
    storm_driver_task_state = 1;
    storm_job_step_started_at = menu_frame_counter;
    text_10 = translate_text("CHASE VEHICLE");
    text_11 = translate_text("A mechanic is bringing it");
    push_job_message(text_10, text_11, 5.0);
LABEL_155:
    amount_8 = vector_29.m128_f32[0];
LABEL_156:
    *(float *)&long_2ec10c = *(float *)&long_2ec10c - amount_8;
    current_storm_job_stage = storm_job_stage;
    if (*(float *)&long_2ec10c <= 0.0 && (uint32)storm_job_stage != 0) {
        value_29 = long_2ec11c;
        value_30 = long_2eca30;
        if ((uint32)long_2ec11c == 80) {
            remove_array_element(long_2eca30, 8, 0, (int *)&long_2ec11c);
            amount_8 = vector_29.m128_f32[0];
            value_29 = long_2ec11c;
        }
        LOW32(long_2ec11c) = value_29 + 1;
        *(uint64 *)(value_30 + 8LL * value_29) = storm_position_xy;
        value_31 = 1;
        if ((float)(*(float *)&storm_distance_to_player - *((float *)&long_2ec10c + 1)) <= 8.0)
            value_31 = -((float)(*(float *)&storm_distance_to_player - *((float *)&long_2ec10c + 1)) < -8.0);
        HIGH32(long_2ec11c) = value_31;
        LOW32(value_32) = 1077936128;
        HIGH32(value_32) = storm_distance_to_player;
        long_2ec10c = value_32;
        current_storm_job_stage = storm_job_stage;
    }
    if (current_storm_job_stage) {
        vector_17 = (Vec128)0x3FACCCCDu;
        vector_18.m128_i32[0] = 1147207680;
        vector_18.m128_i32[1] = 1147207680;
        vector_18.m128_i32[2] = 1147207680;
        vector_18.m128_i32[3] = 1147207680;
        vector_17.m128_f32[0] = (float)(*(float *)&storm_distance_to_player * 1.35) + 400.0;
        vector_19 = (Vec128)0x45610000u;
        vector_19.m128_i32[0] = minf(3600.0, vector_17.m128_f32[0]);
        vector_20 = v_blendvps(vector_19, vector_18, v_cmpltss(vector_17, (Vec128)0x44610000u));
    } else {
        vector_20 = (Vec128)0x453B8000u;
    }
    amount_11 =
        v_blendvps(vector_20, (Vec128)(uint32)missions_int_2ec114, v_cmpltss((Vec128)0, (Vec128)(uint32)missions_int_2ec114)).m128_f32[0];
    *(float *)&missions_int_2ec118 = amount_8 + *(float *)&missions_int_2ec118;
    *(float *)&missions_int_2ec114 = (float)((float)(vector_20.m128_f32[0] - amount_11) * minf(amount_8 * 1.5, 1.0)) + amount_11;
    if (!(menu_frame_counter % 6u) || (result = (uint32)int_2ecc50, int_2ecc50 != storm_job_event_count)) {
        value_33 = storm_shared_job_index + 1;
        value_34 = storm_shared_job_block + 2552LL * (((uint8)storm_shared_job_index + 1) & 1);
        entity_2 = get_entity_from_handle(model_hash_3);
        current_storm_job_settings_3 = storm_job_settings;
        entity_3 = entity_2;
        if (!storm_job_settings)
            current_storm_job_settings_3 = get_data_table_record_1517d9(storm_job_table, 1u, 2u);
        current_storm_distance_to_player = 0;
        vector_21 = v_cmpltss((Vec128)0, (Vec128)HIGH32(storm_countdown_values));
        vector_22.m128_i32[0] = 1067450368;
        vector_22.m128_i32[1] = 1067450368;
        vector_22.m128_i32[2] = 1067450368;
        vector_22.m128_i32[3] = 1067450368;
        vector_23.m128_i32[0] = 1065353216;
        vector_23.m128_i32[1] = 1065353216;
        vector_23.m128_i32[2] = 1065353216;
        vector_23.m128_i32[3] = 1065353216;
        int_2ecc50 = storm_job_event_count;
        copy_memory((void *)value_34, storm_event_timer, 0x71Cu);
        AT(uint64, value_34, 1824) = current_storm_job_settings_3;
        current_storm_job_title_text = data_265828;
        LOW32(amount_12) = v_blendvps(vector_23, vector_22, vector_21).m128_u32[0];
        if (storm_job_title_text)
            current_storm_job_title_text = (uint8 *)storm_job_title_text;
        AT(uint64, value_34, 1832) = current_storm_job_title_text;
        value_35 = (uint32)storm_job_stage == 0;
        if ((uint32)storm_job_stage)
            current_storm_distance_to_player = storm_distance_to_player;
        AT(uint32, value_34, 1840) = current_storm_distance_to_player;
        if (value_35) {
            AT(float, value_34, 1844) = amount_12 + amount_12;
            AT(uint32, value_34, 1848) = missions_int_2ec114;
            value_36 = 0;
        } else {
            AT(float, value_34, 1844) =
                amount_12 * (float)(AT(float, data_table_record_6, 20) * AT(float, current_storm_job_settings_3, 24));
            AT(uint32, value_34, 1848) = missions_int_2ec114;
            current_storm_elapsed_seconds = (Vec128)(uint32)storm_elapsed_seconds;
            *(double *)current_storm_elapsed_seconds.m128_u64 =
                AS(double, get_remaining_time_fraction(current_storm_job_settings_3, *(float *)&storm_elapsed_seconds));
            vector_24 = (Vec128)0x3F800000u;
            vector_25.m128_i32[0] = 1041865114;
            vector_25.m128_i32[1] = 1041865114;
            vector_25.m128_i32[2] = 1041865114;
            vector_25.m128_i32[3] = 1041865114;
            vector_24.m128_i32[0] = minf(1.0, current_storm_elapsed_seconds.m128_f32[0]);
            value_36 = v_blendvps(vector_24, vector_25, v_cmpltss(current_storm_elapsed_seconds, (Vec128)0x3E19999Au)).m128_u32[0];
        }
        AT(uint32, value_34, 1852) = value_36;
        AT(uint32, value_34, 1856) = missions_int_2ec118;
        AT(uint32, value_34, 1860) = *(uint32 *)pointer_2;
        AT(uint32, value_34, 1864) = *((uint32 *)pointer_2 + 1);
        AT(uint64, value_34, 1868) = storm_position_xy;
        if (entity_3)
            AT(uint64, value_34, 1876) = AT(uint64, entity_3, 80);
        current_storm_job_stage_2 = storm_job_stage;
        mobile_phone_state_3 = mobile_phone_state_4;
        AT(uint32, value_34, 2524) = storm_job_stage;
        AT(uint32, value_34, 2528) = mobile_phone_state_3;
        if (storm_hit_state)
            value_37 = (current_storm_job_stage_2 | int_2ec1b4) != 0;
        else
            value_37 = 0;
        AT(uint32, value_34, 2532) = value_37;
        AT(uint32, value_34, 2536) = HIGH32(long_2ec11c);
        if (current_storm_job_stage_2) {
            vector_29.m128_i32[0] = storm_distance_to_player;
            scale_job_reward_2 = scale_job_reward(storm_job_table, current_storm_job_settings_3, 4);
            vector_26 = (Vec128)0x3F800000u;
            amount_13 = 1.0 - (float)(vector_29.m128_f32[0] / scale_job_reward_2);
            vector_27 = (Vec128)0x3F800000u;
            vector_27.m128_f32[0] = amount_13;
            vector_26.m128_i32[0] = minf(1.0, amount_13);
            vector_27.m128_f32[0] = v_andnps(v_cmpltss(vector_27, (Vec128)0), vector_26).m128_f32[0];
            value_38 =
                (int)(float)(1012.5 -
                             (float)(sqrtf(vector_27.m128_f32[0]) *
                                     (float)((float)(1012.0 - AT(float, current_storm_job_settings_3, 44)) * vector_27.m128_f32[0])));
        } else {
            value_38 = 1012;
        }
        AT(uint32, value_34, 2540) = value_38;
        AT(uint32, value_34, 2544) = long_2ec11c;
        copy_memory((void *)(value_34 + 1884), (const void *)long_2eca30, 0x280u);
        result = 2;
        if (value_33)
            result = value_33;
        storm_shared_job_index = result;
    }
    return result;
}

// Checks a map point against blocked rectangles and a native test.
int64 is_point_excluded(float amount_1, float amount_2) {
    int64 current_storm_job_table;
    uint32 job_rank, value_2;
    int value_1;
    Vec256 vector_1, vector_2;
    char value_3;
    float *data_table_record;
    uint64 buffer_1[6];

    current_storm_job_table = storm_job_table;
    *(float *)buffer_1 = amount_1;
    job_rank = 0;
    *((float *)buffer_1 + 1) = amount_2;
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&vector_2, 0, sizeof(vector_2));
    value_1 = AT(uint16, storm_job_table, 68);
    value_2 = 1;
    while (value_1 != job_rank) {
        data_table_record = (float *)get_data_table_record_1517d9(current_storm_job_table, 6u, job_rank);
        if (*(float *)buffer_1 >= *data_table_record && data_table_record[2] >= *(float *)buffer_1 &&
            *((float *)buffer_1 + 1) >= data_table_record[1] && data_table_record[3] >= *((float *)buffer_1 + 1))
            return value_2;
        ++job_rank;
    }
    *(uint64 *)vector_1.m256_f32 = buffer_1[0];
    *(uint64 *)&vector_1.m256_f32[2] = 1125515264;
    *(uint64 *)&vector_1.m256_f32[4] = &value_3;
    return call_native_with_result(NATIVE_GET_WATER_HEIGHT, &vector_1, 3, (char *)&vector_2) & 1;
}

// Returns the remaining share of a minute, from 0 to 1.
vec_f4 get_remaining_time_fraction(int64 arg_1, float amount_1) {
    Vec128 vector_1, vector_2;
    float amount_2;

    amount_2 = AT(float, arg_1, 16) - amount_1;
    vector_1 = (Vec128)AT(uint32, arg_1, 16);
    vector_1.m128_f32[0] = amount_2 / 60.0;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, amount_2 / 60.0);
    return AS(vec_f4, v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2));
}

// Returns one of four table bytes.
int64 pick_job_table_value(void) {
    return (uint32)missions_data_2469e0[missions_int_2eca28 & 3];
}

// Builds three random job offers for the current rank.
int64 generate_job_offers(int64 data_file_entry, int job_table_value) {
    uint32 job_rank, job_rank_2, random_below, value_4, random_below_2, value_6, value_11;
    int value_1, value_2, value_3, value_7, value_8, value_10;
    int64 result, data_table_record, value_9, data_table_record_3, job_rank_3;
    bool value_5;
    Vec128 vector_1;
    float amount_1, amount_2;
    uint32 *data_table_record_2;
    char *text_1;

    job_rank = get_job_rank(data_file_entry);
    data_table_record_3 = get_data_table_record_1517d9(data_file_entry, 3u, job_rank);
    value_1 = 1 << chosen_job_offer;
    missions_data_2ec9d0 = 0u;
    data_2ec9e0 = 0u;
    job_offer_table = 0u;
    data_2ec9c0 = 0u;
    missions_data_2ec9e4 = 0u;
    data_2ec9f4 = 0u;
    if (!DWORD2(chosen_job_offer))
        value_1 = 0;
    job_rank_3 = job_rank;
    result = 0;
    amount_2 = (float)((float)(int)job_rank * 0.15000001) + 1.0;
    while (result != 3) {
        value_11 = 0;
        value_9 = result;
        value_2 = 0;
        text_1 = (char *)&job_offer_table + 28 * result;
        while (value_2 != 2) {
            job_rank_2 = 0;
            random_below = 0;
            value_10 = value_2;
            if (value_2)
                random_below = get_random_below_1049e0(value_11);
            value_3 = AT(uint16, data_file_entry, 52);
            while (value_3 != job_rank_2) {
                data_table_record = get_data_table_record_1517d9(data_file_entry, 4u, job_rank_2);
                if (!_bittest(&value_1, job_rank_2)) {
                    data_table_record_2 = (uint32 *)data_table_record;
                    if (job_table_value | AT(uint32, data_table_record, 4) ^ 1) {
                        if (AT(uint32, data_table_record, 4) != 2 || job_table_value >= 0) {
                            value_4 = AT(uint32, data_table_record, 8);
                            if (value_10) {
                                value_5 = random_below < value_4;
                                random_below -= value_4;
                                if (value_5) {
                                    amount_1 = (float)data_table_record_2[3] * AT(float, data_table_record_3, 8);
                                    random_below_2 = get_random_below_1049e0(0xFAu);
                                    value_6 = data_table_record_2[5];
                                    value_1 |= 1 << job_rank_2;
                                    value_7 =
                                        50 * (int)(float)((float)((float)((float)((float)((float)random_below_2 / 1000.0) + 0.89999998) *
                                                                          amount_1) /
                                                                  50.0) +
                                                          0.5);
                                    value_8 = (int)(float)((float)((float)data_table_record_2[4] * amount_2) + 0.5);
                                    vector_1 = (Vec128)data_table_record_2[job_rank_3 + 7];
                                    vector_1.m128_i32[1] = data_table_record_2[job_rank_3 + 12];
                                    *(uint32 *)text_1 = job_rank_2;
                                    *((uint32 *)text_1 + 1) = value_6;
                                    *((uint64 *)text_1 + 1) = v_cvttps2dq(vector_1).m128_u64[0];
                                    *((uint32 *)text_1 + 4) = value_7;
                                    *((uint32 *)text_1 + 5) = value_8;
                                    *((uint32 *)text_1 + 6) = 0;
                                    break;
                                }
                            } else {
                                value_11 += value_4;
                            }
                        }
                    }
                }
                ++job_rank_2;
            }
            result = value_9;
            value_2 = value_10 + 1;
            if (!value_11)
                return result;
        }
        ++result;
    }
    return result;
}

// Returns the rank reached with the current score.
int64 get_job_rank(int64 data_file_entry) {
    uint32 current_job_player_stats, value_2, i;
    int value_1;

    current_job_player_stats = job_player_stats;
    value_1 = AT(uint16, data_file_entry, 44);
    value_2 = 0;
    for (i = 0; value_1 != i; ++i) {
        if (current_job_player_stats >= *(uint32 *)(get_data_table_record_1517d9(data_file_entry, 3u, i) + 4))
            value_2 = i;
    }
    return value_2;
}

// Moves the job's blip or creates it with a name.
int64 update_job_blip(uint32 *pointer_1, int64 arg_1, int arg_2, int64 text) {
    int64 add_blip;
    uint32 add_blip_2;

    add_blip = (uint32)*pointer_1;
    if ((uint32)add_blip && does_blip_exist(add_blip))
        return set_blip_position(*pointer_1, arg_1);
    add_blip_2 = add_blip_at_position(0x9A7FB0BF, arg_1);
    *pointer_1 = add_blip_2;
    call_native_with_arguments(NATIVE_SET_BLIP_SPRITE, 3u, add_blip_2, (uint32)arg_2, 0, 0);
    return set_blip_name(*pointer_1, text);
}

// Removes the job entities of one kind.
int64 remove_job_entities_of_kind(char arg_1) {
    return remove_job_entities_by_mask(1 << arg_1);
}

// Removes all job entities whose kind is in a mask.
int64 remove_job_entities_by_mask(int arg_1) {
    int64 value_1, i, result;

    value_1 = 16;
    for (i = 0; i != 32; ++i) {
        result = AT(uint32, menu_job_work_area, value_1);
        if (_bittest(&arg_1, result))
            result = remove_job_entity(i);
        value_1 += 24;
    }
    return result;
}

// Deletes one of the job's entities and clears its slot.
int64 remove_job_entity(int arg_1) {
    int64 value_1, result, current_menu_job_work_area;
    uint128 *pointer_1;

    value_1 = 24LL * arg_1;
    pointer_1 = (uint128 *)(value_1 + menu_job_work_area);
    result = get_entity_from_handle((uint64 *)(value_1 + menu_job_work_area));
    current_menu_job_work_area = menu_job_work_area;
    if (result && *(uint8 *)(menu_job_work_area + value_1 + 16)) {
        result = delete_spawned_entity(pointer_1);
        current_menu_job_work_area = menu_job_work_area;
    }
    *pointer_1 = 0u;
    *(uint8 *)(current_menu_job_work_area + value_1 + 16) = 0;
    return result;
}

// Returns the job's live entity of a kind.
int64 find_job_entity_by_kind(int arg_1) {
    int64 value_1, i;

    value_1 = 0;
    for (i = 0; i != 768; i += 24) {
        if (arg_1 == *(char *)(menu_job_work_area + i + 16) && get_entity_from_handle((uint64 *)(i + menu_job_work_area)))
            return menu_job_work_area + i;
    }
    return value_1;
}

// Returns the flat distance from a point to an entity.
float get_distance_to_entity(int64 job_entity, float *pointer_1) {
    float amount_1, amount_2;

    if (get_entity_coords((int128 *)job_entity, &amount_1))
        return sqrtf((float)((float)(amount_1 - *pointer_1) * (float)(amount_1 - *pointer_1)) +
                     (float)((float)(amount_2 - pointer_1[1]) * (float)(amount_2 - pointer_1[1])));
    else
        return 1000000000.0;
}

// Orders the job's ped toward a target when it is ready.
int64 send_ped_to_point(int64 job_entity, int64 arg_1) {
    int64 result;

    missions_int_2ec940 = AT(uint32, arg_1, 8);
    storm_ped_destination = *(uint64 *)arg_1;
    HIGH32(storm_driver_task_state) = 0;
    result = is_ped_ready_for_task(job_entity);
    if ((uint32)result)
        return task_ped_to_coords((int128 *)job_entity, &storm_job_ped_handle, (int64 *)arg_1, 0x104083u, 20.0, 8.0);
    return result;
}

// Asks a native for a road position and heading near a point.
int64 find_road_spawn_point(int64 *pointer_1, int64 arg_1, float *entity_position, float amount_1) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, text;
    int value_4, value_8, value_9, value_10, value_11;
    Vec256 vector_1;
    int128 wide_1, wide_2, wide_3;
    float amount_2;
    int128 *pointer_2;
    uint64 *pointer_3;
    float *entity_position_2;
    int128 *pointer_4;
    float *pointer_5;

    value_1 = *pointer_1;
    pointer_2 = (int128 *)LOW32(amount_1);
    entity_position_2 = entity_position;
    LOW8(value_2) = 1;
    value_6 = arg_1;
    value_7 = value_1;
    LOW32(value_1) = *((uint32 *)pointer_1 + 2);
    amount_2 = 0.0;
    value_8 = value_1;
    value_9 = 0;
    wide_1 = 0u;
    while (1) {
        value_5 = 0;
        memset(&vector_1, 0, sizeof(vector_1));
        wide_3 = 0u;
        text = value_7;
        value_10 = value_8;
        value_11 = 0;
        pointer_4 = &wide_1;
        pointer_5 = &amount_2;
        *(uint64 *)&wide_2 = 1;
        *((uint64 *)&wide_2 + 1) = 1077936128;
        call_native_with_result(NATIVE_GET_CLOSEST_VEHICLE_NODE_WITH_HEADING, &text, 7, (char *)&vector_1);
        value_3 = *(uint64 *)vector_1.m256_f32;
        if (*(uint64 *)vector_1.m256_f32)
            break;
        value_4 = *((uint32 *)pointer_1 + 2);
        text = *pointer_1;
        value_10 = value_4;
        value_11 = 0;
        pointer_4 = pointer_2;
        pointer_5 = (float *)(0x0LL + 1);
        wide_2 = 0u;
        *(uint64 *)&wide_3 = &value_7;
        *((uint64 *)&wide_3 + 1) = &value_5;
        if ((value_2 & 1) == 0)
            return value_3 != 0;
        call_native_with_result(NATIVE_GET_RANDOM_VEHICLE_NODE, &text, 8, (char *)&vector_1);
        LOW32(value_2) = 0;
        if (!*(uint64 *)vector_1.m256_f32)
            return (uint32)value_2;
    }
    pointer_3 = (uint64 *)value_6;
    AT(uint32, value_6, 8) = DWORD2(wide_1);
    *pointer_3 = wide_1;
    *entity_position_2 = amount_2 * 0.017453291;
    return value_3 != 0;
}

// Gives a movement task to a position through natives.
int64 task_ped_to_coords(int128 *tracked_entity_slot, uint128 *pointer_1, int64 *pointer_2, uint32 arg_1, float amount_1, float amount_2) {
    int128 wide_1;
    int64 i, value_2, value_5, value_6, value_7, value_8, value_9;
    int value_1, value_3, value_4;
    char buffer_1[32];
    uint128 buffer_2[2];

    wide_1 = *tracked_entity_slot;
    buffer_2[1] = *pointer_1;
    buffer_2[0] = wide_1;
    for (i = 32; i != 104; i += 8)
        *(uint64 *)((char *)buffer_2 + i) = 0;
    value_1 = *((uint32 *)pointer_2 + 2);
    value_2 = *pointer_2;
    value_3 = value_1;
    value_4 = 0;
    value_5 = LOW32(amount_1);
    value_6 = arg_1;
    value_7 = 1;
    value_9 = LOW32(amount_2);
    value_8 = LOW32(amount_2);
    call_native_with_result(NATIVE_TASK_VEHICLE_DRIVE_TO_DESTINATION, buffer_2, 13, buffer_1);
    return call_native_int(NATIVE_SET_PED_KEEP_TASK, tracked_entity_slot, 3, 1, 0, 0);
}

// Probably: returns the first of up to 16 entries a native accepts.
int64 find_first_free_index(uint64 *pointer_1) {
    int64 vehicle_max_number, value_1;
    uint32 value_2;

    if (*(uint128 *)pointer_1 == 0)
        vehicle_max_number = 0;
    else
        vehicle_max_number =
            (int)call_native_with_arguments(NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, 2u, *pointer_1, pointer_1[1], 0, 0);
    value_1 = 0;
    value_2 = -2;
    while (value_1 < vehicle_max_number && (uint64)value_1 <= 0xF) {
        if ((call_native_with_arguments(NATIVE_IS_VEHICLE_SEAT_FREE, 3u, *pointer_1, pointer_1[1], value_1, 0) & 1) != 0)
            return (uint32)value_1;
        ++value_1;
    }
    return value_2;
}

// Builds a random viewer comment or tip line for the stream.
char generate_chat_line(int64 arg_1, uint32 *pointer_1, int arg_2, int arg_3, uint32 arg_4) {
    int value_1, value_3, hash_text_nonzero_2, hash_text_nonzero_3, value_4, value_5, value_7, value_8, random_below, hash_text_nonzero_4,
        was_used_recently_2, hash_text_nonzero_5, value_12, value_13;
    int value_14, value_15;
    uint32 value_2, current_chat_line_write_index, value_9, current_chat_line_second_write_index, value_16;
    uint64 value_6;
    bool value_10;
    int64 value_11, data_string, text_4, text_6;
    char result, i;
    char *text_1;
    char *random_phrase;
    int *pointer_2;
    char *text_2;
    char *text_3;
    int *pointer_3;
    uint8 *append_string_capped_2;
    uint8 *format_number_2;
    char *text;
    uint32 *pointer_4;
    char *append_string_capped_3;
    char *append_string_capped_4;
    int *data_string_2;
    uint8 *text_5;
    int *pointer_5;

    if (*(uint64 *)pointer_1)
        value_1 = *(uint32 *)(*(uint64 *)pointer_1 + 8LL) & 1;
    else
        value_1 = 0;
    value_14 = value_1;
    text_1 = (char *)&data_265828;
    value_2 = arg_2 + 11 * value_1 + 20;
    value_3 = 9;
    while (--value_3) {
        random_phrase = (char *)pick_random_phrase(arg_1, value_2);
        current_chat_line_write_index = chat_line_write_index;
        text_1 = random_phrase;
        hash_text_nonzero_2 = hash_text_nonzero(random_phrase);
        if (!(uint32)was_used_recently(&missions_data_2ec7a8, current_chat_line_write_index, 0x28u, 0x28u, hash_text_nonzero_2))
            goto LABEL_9;
    }
    current_chat_line_write_index = chat_line_write_index;
LABEL_9:
    hash_text_nonzero_3 = hash_text_nonzero(text_1);
    chat_line_write_index = current_chat_line_write_index + 1;
    storm_event_timer[current_chat_line_write_index % 0x28 + 391] = hash_text_nonzero_3;
    value_4 = missions_int_2ec1bc;
    if (missions_int_2ec1bc == 6) {
        remove_array_element(&missions_data_2ec1c4, 136, 0, &missions_int_2ec1bc);
        value_4 = missions_int_2ec1bc;
    }
    value_5 = value_14;
    value_6 = 0;
    missions_int_2ec1bc = value_4 + 1;
    ++missions_int_2ec8a4;
    pointer_2 = &storm_event_timer[34 * value_4 + 14];
    *((uint128 *)pointer_2 + 6) = 0u;
    *((uint128 *)pointer_2 + 7) = 0u;
    *((uint128 *)pointer_2 + 4) = 0u;
    *((uint128 *)pointer_2 + 5) = 0u;
    *((uint128 *)pointer_2 + 2) = 0u;
    *((uint128 *)pointer_2 + 3) = 0u;
    *(uint128 *)pointer_2 = 0u;
    *((uint128 *)pointer_2 + 1) = 0u;
    pointer_2[32] = 0;
    pointer_2[33] = arg_3;
    ++storm_job_event_count;
    text_2 = (char *)&missions_data_2ec668;
    pointer_5 = pointer_2;
    while (value_6 <= 9 && !missions_byte_2ec788) {
        text_3 = text_2 + 32;
        compose_chat_message(arg_1, value_14, text_2, (int64)(text_2 + 32));
        ++value_6;
        text_2 = text_3;
    }
    text_5 = pointer_5 + 8;
    text_6 = (int64)(pointer_5 + 32);
    value_7 = 9;
    while (1) {
        value_8 = value_7 - 1;
        if (!value_8)
            break;
        value_15 = value_8;
        if ((uint32)get_random_below_1049e0(0x64u) > 0x20) {
            pointer_3 = pointer_5;
            compose_chat_message(arg_1, value_5, pointer_5, text_5);
            value_9 = 20;
        } else {
            random_below = get_random_below_1049e0(0xAu);
            pointer_3 = pointer_5;
            append_string_capped(pointer_5, text_5, &storm_event_timer[8 * random_below + 311]);
            value_9 = 5;
        }
        current_chat_line_second_write_index = chat_line_second_write_index;
        hash_text_nonzero_4 = hash_text_nonzero(pointer_3);
        was_used_recently_2 =
            was_used_recently(&missions_data_2ec848, current_chat_line_second_write_index, 0x14u, value_9, hash_text_nonzero_4);
        value_5 = value_14;
        value_10 = was_used_recently_2 == 0;
        value_7 = value_15;
        if (value_10)
            goto LABEL_23;
    }
    current_chat_line_second_write_index = chat_line_second_write_index;
LABEL_23:
    hash_text_nonzero_5 = hash_text_nonzero(pointer_5);
    chat_line_second_write_index = current_chat_line_second_write_index + 1;
    storm_event_timer[current_chat_line_second_write_index % 0x14 + 431] = hash_text_nonzero_5;
    if (arg_3 == 1) {
        append_string_capped_2 = append_string_capped(text_5, text_6, "tipped $");
        format_number_2 = format_number(append_string_capped_2, text_6, arg_4, 1);
        text = "  ";
        if (!*text_1)
            text = (char *)&data_265828;
        pointer_4 = pointer_1;
        value_11 = arg_1;
        append_string_capped_3 = append_string_capped(format_number_2, text_6, text);
    } else {
        pointer_4 = pointer_1;
        value_11 = arg_1;
        append_string_capped_3 = (char *)(pointer_5 + 8);
    }
    if (*(uint64 *)pointer_4)
        value_12 = 5 * (*(uint32 *)(*(uint64 *)pointer_4 + 8LL) & 1) + 42;
    else
        value_12 = 42;
    value_16 = value_12;
    while (1) {
        result = *text_1;
        if (!*text_1 || append_string_capped_3 >= (char *)pointer_5 + 127)
            break;
        if (result == 123) {
            value_13 = (uint8)text_1[1];
            for (i = 123; i && i != 125; i = *++text_1)
                ;
            *append_string_capped_3 = 0;
            text_1 += i == 125;
            switch (value_13) {
            case 'z':
                data_string = (int64)get_data_string(value_11, 19, pointer_4[2]);
                goto LABEL_48;
            case 'p':
                data_string = pick_random_phrase(value_11, value_16);
            LABEL_48:
                text_4 = (int64)(pointer_5 + 32);
                append_string_capped_4 = append_string_capped_3;
                data_string_2 = (int *)data_string;
                goto LABEL_50;
            case 'v':
                append_string_capped_3 =
                    (char *)format_short_number(append_string_capped_3, text_6, AS(vec_f4, *(float *)storm_event_timer));
                break;
            case 'd':
                append_string_capped_3 = (char *)format_distance(append_string_capped_3, text_6, 0, *((float *)pointer_4 + 5));
                break;
            default:
                text_4 = (int64)(pointer_5 + 32);
                append_string_capped_4 = append_string_capped_3;
                data_string_2 = &storm_event_timer[8 * (uint32)get_random_below_1049e0(0xAu) + 311];
            LABEL_50:
                append_string_capped_3 = append_string_capped(append_string_capped_4, text_4, data_string_2);
                break;
            }
        } else {
            *append_string_capped_3++ = result;
            ++text_1;
        }
    }
    *append_string_capped_3 = 0;
    return result;
}

// Queues an entity spawn for a free job slot and requests its model.
int64 request_job_model_spawn(int64 arg_1, uint32 arg_2, uint32 *pointer_1, float amount_1, int64 model_hash) {
    uint32 value_1;
    int64 current_job_spawn_shared_state;

    value_1 = 0;
    if (!*(uint32 *)job_spawn_shared_state && (uint32)delete_job_slot_entity(arg_2, model_hash)) {
        current_job_spawn_shared_state = job_spawn_shared_state;
        AT(uint32, job_spawn_shared_state, 24) = *pointer_1;
        AT(uint32, current_job_spawn_shared_state, 28) = pointer_1[1];
        AT(uint32, current_job_spawn_shared_state, 32) = pointer_1[2];
        AT(float, current_job_spawn_shared_state, 36) = amount_1;
        AT(uint64, current_job_spawn_shared_state, 16) = arg_1;
        AT(uint32, current_job_spawn_shared_state, 4) = arg_2;
        AT(uint64, current_job_spawn_shared_state, 8) = 0;
        *(uint32 *)current_job_spawn_shared_state = 1;
        job_slot_model_bits = job_slot_model_bits & ~(1 << arg_2) | ((arg_1 == 0x7261F9EAA39B720ELL) << arg_2);
        call_native_with_arguments(NATIVE_REQUEST_MODEL, 2u, arg_1, 0, 0, 0);
        return 1;
    }
    return value_1;
}

// Deletes a job slot's entity and notes whether it is gone.
int64 delete_job_slot_entity(int arg_1, int64 model_hash) {
    int delete_entity, value_1, value_2;
    int64 result;

    delete_entity = delete_entity_by_handle_15446a(&job_slot_entity_handles[arg_1], model_hash);
    result = 1;
    value_1 = 1 << arg_1;
    if (delete_entity) {
        value_2 = int_2ecc5c & ~value_1;
    } else {
        value_2 = int_2ecc5c | value_1;
        result = 0;
    }
    int_2ecc5c = value_2;
    return result;
}

// Multiplies a table factor by a per-offer value.
float scale_job_reward(int64 data_file_entry, int64 arg_1, int job_rank) {
    return *(float *)(get_data_table_record_1517d9(data_file_entry, 0, job_rank) + 12) * *(float *)(arg_1 + 4LL * job_rank + 48);
}

// Returns a job value from the data table or an override.
int64 get_job_setting_value(uint32 job_rank) {
    int64 result;

    if (!job_rank)
        return AT(uint32, storm_job_settings, 88);
    if (job_rank != 5)
        return *(uint32 *)(get_data_table_record_1517d9(storm_job_table, 0, job_rank) + 4);
    result = (uint32)has_job_changed_weather;
    if (!has_job_changed_weather)
        return (uint32)int_2ec158;
    return result;
}

// ============================================================================
//  Vault Doors
// ============================================================================

// Handles a known vault door and forces its lock flags and state.
void open_vault_door(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_4, value_5, current_vault_door_records, value_6, current_vault_door_records_2, value_7, value_8, value_10;
    bool value_3;
    uint32 door_level_value;
    int value_9, value_11, value_12, value_13, value_14;
    uint64 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = AT(uint64, arg_1, 32);
    value_2 = 0;
    while (value_2 != 64 && (uint32)is_valid_pointer(value_1)) {
        value_3 = AT(uint64, value_1, 96) == *(uint64 *)((char *)&missions_data_279a00 + value_2);
        value_2 += 8;
        if (value_3) {
            if (get_native_abs_float(NATIVE_GET_DOOR_OPEN_RATIO, arg_2) <= 0.5 &&
                get_native_abs_float(NATIVE_GET_DOOR_TARGET_OPEN_RATIO, arg_2) <= 0.5) {
                value_4 = 0;
                pointer_1 = (uint64 *)(vault_door_records + 384);
                while (AT(uint32, vault_door_records, 576) != value_4) {
                    if (*pointer_1 == arg_2)
                        goto LABEL_13;
                    ++value_4;
                    pointer_1 += 3;
                }
                LOW32(value_4) = AT(uint32, vault_door_records, 576);
            LABEL_13:
                if ((uint32)value_4 == 8) {
                    value_5 = 0;
                    call_native_with_arguments(NATIVE_CLOSE_DOOR, 3u, AT(uint64, vault_door_records, 384), 1, 2, 0);
                    reapply_vault_door_state(0);
                    current_vault_door_records = vault_door_records;
                    value_6 = vault_door_records + 384;
                    while (value_5 != 168) {
                        *(uint64 *)(value_6 + value_5 + 16) = *(uint64 *)(value_6 + value_5 + 40);
                        AT(uint128, value_6, value_5) = *(uint128 *)(value_6 + value_5 + 24);
                        value_5 += 24;
                    }
                    LOW32(value_4) = AT(uint32, current_vault_door_records, 576) - 1;
                    AT(uint32, current_vault_door_records, 576) = value_4;
                }
                door_level_value = find_door_level_value(arg_2);
                game_401050(GAME_EAB6F10);
                pointer_2 = (uint32 *)game_23BD310(arg_2);
                if (pointer_2 && (pointer_3 = pointer_2, ((pointer_2[40] | pointer_2[34] | pointer_2[36]) & 0x1200001) == 0)) {
                    current_vault_door_records_2 = vault_door_records;
                    if ((uint32)value_4 == AT(uint32, vault_door_records, 576)) {
                        value_7 = (uint32)value_4;
                        value_8 = 24LL * (uint32)value_4;
                        *(uint64 *)(vault_door_records + value_8 + 384) = arg_2;
                        *(uint32 *)(current_vault_door_records_2 + value_8 + 400) = 0;
                        *(uint64 *)(current_vault_door_records_2 + value_8 + 392) = 0;
                        if (door_level_value)
                            value_9 = (door_level_value >> 1) & 4;
                        else
                            value_9 = *((uint8 *)pointer_3 + 34) & 2;
                        *(uint32 *)(current_vault_door_records_2 + value_8 + 404) = value_9;
                        AT(uint32, current_vault_door_records_2, 576) = value_4 + 1;
                        write_log_line("vault: door %x, flags %x, level 8 %x", arg_2, pointer_3[13], pointer_3[32]);
                        current_vault_door_records_2 = vault_door_records;
                    } else {
                        value_7 = (uint32)value_4;
                    }
                    value_10 = 24 * value_7;
                    value_11 = pointer_3[32];
                    value_12 = pointer_3[33];
                    value_13 = *(uint32 *)(current_vault_door_records_2 + 24 * value_7 + 392);
                    value_14 = (pointer_3[13] | 0x1200000) & ~(value_13 & value_11 & ~value_12) & 0x1200001;
                    if ((value_13 & value_14) != 0)
                        *(uint32 *)(current_vault_door_records_2 + value_10 + 404) = 1;
                    *(uint32 *)(current_vault_door_records_2 + value_10 + 392) = value_14 | value_13;
                    *(uint32 *)(current_vault_door_records_2 + value_10 + 396) =
                        *(uint32 *)(current_vault_door_records_2 + value_10 + 396) & ~value_14 | value_14 & value_11;
                    *(uint32 *)(current_vault_door_records_2 + value_10 + 400) =
                        *(uint32 *)(current_vault_door_records_2 + value_10 + 400) & ~value_14 | value_14 & value_12;
                    game_401000(GAME_EAB6F10);
                    call_native_with_arguments(NATIVE_REQUEST_SET_DOOR_FLAGS, 5u, arg_2, 1,
                                               *(uint32 *)(vault_door_records + value_10 + 392), 0);
                    call_native_with_arguments(NATIVE_SET_DOOR_OPEN_RATIO, 4u, arg_2, 1065353216, 1, 2);
                } else {
                    game_401000(GAME_EAB6F10);
                }
            }
            return;
        }
    }
}

extern _UNKNOWN inside_10515b;

// Restores a recorded door's flags if the game has not kept them. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 reapply_vault_door_state(uint32 arg_1) {
    int64 value_1, value_2, value_4;
    int value_3, value_5;

    value_1 = 24LL * arg_1;
    value_2 = *(uint64 *)(vault_door_records + value_1 + 384);
    value_3 = *(uint32 *)(vault_door_records + value_1 + 392);
    game_401050(GAME_EAB6F10);
    value_4 = game_23BD310(value_2);
    if (value_4) {
        value_5 = value_3 & AT(uint32, value_4, 128) & ~AT(uint32, value_4, 132);
        game_401000(GAME_EAB6F10);
        if (!*(uint32 *)(vault_door_records + value_1 + 404) && value_5 == value_3)
            find_door_level_value(value_2);
        continue_at(inside_10515b);
    }
    return game_401000(GAME_EAB6F10);
}

// Looks an object up in three lists and returns twice its byte plus one.
int64 find_door_level_value(int64 arg_1) {
    int64 value_1, result, value_2, value_3;
    uint64 *pointer_1;
    uint64 buffer_1[13];

    buffer_1[0] = door_table_base;
    buffer_1[2] = door_table_base + 8;
    buffer_1[3] = door_table_base + 1032;
    value_1 = 0;
    buffer_1[4] = &data_2ca958;
    buffer_1[6] = &door_state_keys;
    buffer_1[7] = &door_state_values;
    buffer_1[8] = &ped_door_keys;
    buffer_1[10] = ped_door_value;
    buffer_1[11] = &ped_door_values;
    result = 0;
    while (value_1 != 3) {
        value_2 = 0;
        pointer_1 = &buffer_1[4 * value_1];
        while (*(uint32 *)*pointer_1 != value_2) {
            value_3 = value_2 + 1;
            if (*(uint64 *)(pointer_1[2] + 8 * value_2++) == arg_1)
                return 2 * (uint32) * (uint8 *)(pointer_1[3] + value_3 - 1) + 1;
        }
        ++value_1;
    }
    return result;
}

// ============================================================================
//  Menu Pages
// ============================================================================

// Returns row counts of the mission pages.
int64 count_mission_page_rows(int arg_1) {
    int64 result, i;
    int value_1;

    if (arg_1 == 215)
        return 10;
    if (arg_1 == 217)
        return 8;
    result = 0;
    if (arg_1 == 216) {
        for (i = 18; i != 2682; i += 24) {
            value_1 = selected_mission_category == data_278410[i];
            result = (uint32)(value_1 + result);
        }
    }
    return result;
}

extern Vec256 ymmword_2DF5C0;

// Checks the menu path for page 176.
int64 is_contracts_page_context(void) {
    int64 result;

    result = 0;
    if (is_menu_open) {
        if (menu_page_number == 176 && menu_tab_depth > 0)
            return LOW32(ymmword_2DF5C0.m256_f32[menu_tab_depth - 1]) == 176;
    }
    return result;
}

// Fills a row of the collectibles and map completion pages.
int64 build_collectibles_row(int arg_1, uint32 arg_2, int64 text, char *text_2) {
    int64 current_collectibles_data, result, current_collectibles_item_table, value_9, value_11, value_14, current_collectibles_data_2;
    uint32 current_collectibles_category_index;
    int value_1, value_4, value_5, value_12;
    uint64 value_2, value_3;
    char value_6, value_7, value_8;
    int value_10;
    float amount_1, amount_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    bool value_13;
    char *text_3;
    uint32 *pointer_1;
    uint32 *pointer_2;
    const char *text_4;
    uint8 *append_number_2;
    uint8 *append_string_2;
    uint8 *asset_data_entry;
    uint8 *text_5;
    uint8 *utf8_string;
    uint8 *append_string_3;
    uint8 *append_number_3;
    char *text_6;
    uint8 *append_string_4;
    uint8 *append_number_4;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint8 *append_number_5;
    uint8 *append_string_7;
    uint8 *append_number_6;
    uint8 *append_string_8;
    uint8 *append_number_7;
    char *text_7;

    current_collectibles_data = collectibles_data;
    text_3 = text_2;
    if (arg_1 == 168) {
        if (collectibles_data) {
            if (collectibles_category_index != 99) {
                if (arg_2) {
                    text_7 = text_2 + 152;
                    value_14 = collectibles_data + 20LL * collectibles_category_index + 28;
                    current_collectibles_data_2 = collectibles_data + 20LL * AT(uint16, collectibles_data, 12) + 28 +
                                                  32LL * (arg_2 + *(uint16 *)(collectibles_data + 20LL * collectibles_category_index + 44));
                    asset_data_entry = (uint8 *)get_asset_data_entry(collectibles_data, *(uint32 *)(current_collectibles_data_2 - 32));
                    text_5 = translate_text(asset_data_entry);
                    utf8_string = copy_utf8_string(text_2, text_7, text_5);
                    append_string_3 = append_string(utf8_string, "  ");
                    current_collectibles_item_table = collectibles_item_table;
                    if (*(uint16 *)(current_collectibles_data_2 - 2)) {
                        append_number_3 = append_number(
                            append_string_3, *(uint32 *)(collectibles_item_table + 4LL * (arg_2 + AT(uint16, value_14, 16)) + 508));
                        append_string_3 = append_string(append_number_3, " / ");
                    }
                    append_number(append_string_3, *(uint32 *)(current_collectibles_data_2 - 8));
                    value_5 = *(uint32 *)(current_collectibles_data_2 - 24);
                    value_6 = 0;
                    value_7 = 2;
                    value_8 = 0;
                    text_3 = 0;
                    text_4 = text_2;
                    value_9 = current_collectibles_item_table + 4LL * (AT(uint16, value_14, 16) + arg_2) - 4;
                    current_collectibles_category_index = 0;
                } else {
                    current_collectibles_category_index = collectibles_category_index;
                    value_5 = -1968646633;
                    text_4 = "All / none of these";
                    value_8 = 92;
                    value_7 = 0;
                    value_6 = 0;
                    value_9 = 0;
                    text_3 = 0;
                }
                goto LABEL_49;
            }
            value_4 = 0;
            if (arg_2)
                pointer_2 = (uint32 *)(get_asset_third_section(collectibles_data) + 28LL * arg_2 - 28);
            else
                pointer_2 = 0;
            value_10 = arg_2 - 1;
            value_11 = 48;
            if (pointer_2)
                value_11 = value_10;
            amount_1 = *(float *)(collectibles_item_table + 4 * value_11 + 18432);
            vector_1 = (Vec128) * (uint32 *)(collectibles_item_table + 4 * value_11 + 18628);
            if (amount_1 > 0.0 && amount_1 < 99.900002 && vector_1.m128_f32[0] >= 1.0) {
                vector_2 = (Vec128) * (uint32 *)(collectibles_item_table + 4 * value_11 + 18628);
                vector_2.m128_f32[0] = (float)(vector_1.m128_f32[0] * 100.0) / amount_1;
                if (vector_2.m128_f32[0] < 10000000.0) {
                    vector_3 = vector_2;
                    vector_3.m128_f32[0] = vector_2.m128_f32[0] + 0.5;
                    vector_4 = (Vec128)0x322BCC77u;
                    value_4 = 0;
                    vector_5 = v_cvtdq2ps(v_cvttps2dq(vector_3));
                    vector_6 = vector_2;
                    vector_4.m128_f32[0] =
                        (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) * 0.0000000099999999) + 0.0099999998;
                    vector_6.m128_f32[0] =
                        (float)(vector_2.m128_f32[0] - vector_5.m128_f32[0]) * (float)(vector_2.m128_f32[0] - vector_5.m128_f32[0]);
                    if (((v_cmpnltss(vector_6, vector_4).m128_u8[0] | v_cmpnless(vector_1, vector_5).m128_u8[0]) & 1) == 0)
                        value_4 = (int)(float)(vector_2.m128_f32[0] + 0.5);
                }
            }
            value_12 = 0;
            if (pointer_2)
                value_13 = pointer_2[3] == -719814330;
            else
                value_13 = 0;
            text_6 = text_3;
            if (amount_1 > 0.0)
                value_12 = (int)(float)(amount_1 * 10.0);
            if (pointer_2) {
                text_6 = text_3;
                if (vector_1.m128_f32[0] >= 1.0) {
                    if (value_13) {
                        amount_2 = *(float *)(collectibles_item_table + 4 * value_11 + 18628);
                        append_string_4 = append_string(text_3, "$");
                        append_number_4 = append_number(append_string_4, (int)(float)(amount_2 / 1000.0));
                        append_string_5 = append_string(append_number_4, "k");
                        if (value_4) {
                            append_string_6 = append_string(append_string_5, " / $");
                            append_number_5 = append_number(append_string_6, value_4 / 1000);
                            append_string_5 = append_string(append_number_5, "k");
                        }
                    } else {
                        append_string_5 = append_number(text_3, (int)vector_1.m128_f32[0]);
                        if (value_4) {
                            append_string_7 = append_string(append_string_5, " / ");
                            append_string_5 = append_number(append_string_7, value_4);
                        }
                    }
                    text_6 = append_string(append_string_5, "   ");
                }
            }
            append_number_6 = append_number(text_6, value_12 / 10);
            append_string_8 = append_string(append_number_6, ".");
            append_number_7 = append_number(append_string_8, value_12 % 10);
            append_string(append_number_7, " %");
            value_8 = 5;
            if (pointer_2) {
                text_4 = (const char *)get_asset_data_entry(current_collectibles_data, *pointer_2);
                value_5 = pointer_2[1];
                value_7 = 0;
            } else {
                value_7 = 0;
                value_5 = 771436394;
                text_4 = "Game completed";
            }
            value_6 = 0;
            current_collectibles_category_index = 0;
            goto LABEL_47;
        }
    LABEL_12:
        if (int_2f43e8)
            text_4 = translate_text("Data file differs (send the matching loader)");
        else
            text_4 = (const char *)get_data_file_status_text("imap");
        text_3 = (char *)&data_265828;
        value_6 = 0;
        value_7 = 5;
        value_8 = 0;
        current_collectibles_category_index = 0;
        value_9 = 0;
        value_5 = 0;
        goto LABEL_49;
    }
    result = 0;
    if (arg_1 == 140) {
        current_collectibles_category_index = arg_2 - 8;
        if (arg_2 >= 8) {
            if (collectibles_data) {
                value_1 = 0;
                pointer_1 = (uint32 *)(collectibles_data + 20LL * current_collectibles_category_index + 28);
                value_2 = *(uint16 *)(collectibles_data + 20LL * current_collectibles_category_index + 44);
                value_3 = value_2 + *(uint16 *)(collectibles_data + 20LL * current_collectibles_category_index + 46);
                while (value_2 < value_3)
                    value_1 -= (*(uint32 *)(collectibles_item_table + 4 * value_2++) == 0) - 1;
                append_number_2 = append_number(text_3, value_1);
                append_string_2 = append_string(append_number_2, " / ");
                append_number(append_string_2, *(uint16 *)(current_collectibles_data + 20LL * current_collectibles_category_index + 46));
                text_4 = (const char *)get_asset_data_entry(current_collectibles_data, *pointer_1);
                value_5 = *(uint32 *)(current_collectibles_data + 20LL * current_collectibles_category_index + 36);
                value_6 = -88;
                value_7 = 1;
                value_8 = 0;
            LABEL_47:
                value_9 = 0;
            LABEL_49:
                *(uint8 *)text = value_7;
                AT(uint8, text, 1) = value_6;
                AT(uint8, text, 2) = value_8;
                AT(uint8, text, 3) = 0;
                AT(uint32, text, 4) = current_collectibles_category_index;
                AT(uint64, text, 8) = text_4;
                AT(uint64, text, 16) = value_9;
                AT(uint64, text, 24) = 0;
                AT(uint32, text, 32) = 0;
                AT(uint32, text, 36) = value_5;
                AT(uint64, text, 40) = text_3;
                return 1;
            }
            goto LABEL_12;
        }
    }
    return result;
}

// Returns the title of a mission page.
int64 get_mission_page_title(int arg_1) {
    int64 result;
    int current_selected_mission_category;

    switch (arg_1) {
    case 215:
        return (int64)translate_text("Mission Replay");
    case 216:
        current_selected_mission_category = 0;
        if ((uint32)selected_mission_category < 6)
            current_selected_mission_category = selected_mission_category;
        return (int64)translate_text(pointer_23d080[current_selected_mission_category]);
    case 217:
        result = find_or_queue_cached_entry(*(uint32 *)&data_278410[24 * selected_mission_index + 4]);
        if (!result)
            return (int64)translate_text("Mission");
        break;
    default:
        return 0;
    }
    return result;
}

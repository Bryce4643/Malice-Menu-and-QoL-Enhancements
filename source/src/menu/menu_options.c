// ============================================================================
//  Menu Options
//  What options do and show when used: activating, changing values and their
//  states.
//
//  In this file:
//    Using Options                                7
//    Option States                                14
//    Saved And Catalog                            9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Using Options
// ============================================================================

extern _UNKNOWN loc_4F;
extern Vec256 ymmword_2F5110;
extern Vec256 ymmword_2F50F0;
extern Vec256 ymmword_2F4BB0;

// Carries out the action picked in the menu, such as loadouts, pets or parachute. Careful: this C does not know
// where the original gets edx, r8, r9, rcx from; the ELF uses the exact code.
int64 run_queued_menu_action() {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_26, vector_27, vector_28,
        vector_29, vector_30, vector_31;
    Vec128 vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_48,
        vector_50, vector_51, vector_52;
    Vec128 current_portal_effect_radius, vector_53, vector_54, current_portal_saved_direction, vector_55, vector_56, vector_57, vector_58,
        vector_59, vector_60, vector_61, vector_62, vector_63, vector_64;
    Vec128 vector_65, vector_66, vector_67, vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74, vector_75,
        vector_78, vector_80, vector_81;
    Vec128 vector_82, model_hash_5, vector_83;
    int value_1, value_2, value_4, value_5, current_2, value_8, value_9, value_13, value_14, value_18, value_20, value_23, ped_max_health,
        value_24;
    int seat_ped_is_using, value_29, vehicle_seat_occupant, value_33, value_37, value_44, value_55, seat_ped_is_using_2, value_58,
        current_bodyguard_formation_choice, value_63, value_67, value_69, value_70;
    int value_72, value_73, value_75, value_79, value_83, value_84, value_88, value_94, current_pressed_pad_buttons,
        current_is_scenario_on_ped_active, value_95, value_96, current_is_dive_move_active, value_99;
    int value_110, value_112, ped_health_state, value_113, value_114, value_115, value_116, value_118, collect_nearby_portal_entities_2,
        value_122, value_123, collect_nearby_portal_entities_3, current_is_outfit_restore_pending, value_128;
    int cast_ray_2, ground_height, ground_height_2, current_portal_base_height, current_spooner_slot_cursor,
        current_portal_object_slot_cursor, current_portal_object_index, value_143, value_147, value_154, value_163, value_164, value_165,
        value_167;
    int value_168, value_174, pool_used_size, is_valid_2, value_187, value_193, value_194, value_196, value_197, value_201,
        waypoint_position, value_207, waypoint_position_2, value_212;
    int current_is_weapon_effect_object_on, ground_height_3, item_table_index, current_is_weapon_effect_object_on_2, value_223,
        current_gun_effect_kind, current_gun_object_slot_cursor, value_225, value_226, value_229, item_table_index_2, free_bodyguard_slot,
        current_ped_spawn_request_kind, value_240;
    int value_245, value_252, free_bodyguard_slot_2, value_256, value_260, value_276, value_277, value_278,
        current_portal_effect_line_style, value_280, value_287, value_296, value_297;
    char value_3, is_entity_on_fire, value_97, value_98, value_106, value_131, value_141, value_185, value_186, value_208, value_261,
        current_ped_task_result_flag, value_282;
    int64 stored_entity_handle, stored_entity_handle_2, i12, entity, i, value_7, j, current_tornado_effect_state, game_global_pointer,
        value_17, value_19, entity_2, value_22, model_hash;
    int64 current_weapon_shared_state_2, value_25, current_menu_job_work_area, entity_3, value_26, value_27, value_28, value_31, value_34,
        value_35, value_36, value_39, value_40, value_42;
    int64 value_43, value_47, entity_4, entity_5, value_48, value_50, value_51, value_52, current_weapon_shared_state_3, value_53, value_54,
        value_57, entity_6, game_global_pointer_2;
    int64 ped_3, value_60, value_64, value_66, k, entity_7, entity_8, i13, entity_9, value_74, value_76, value_77, value_78, entity_10;
    int64 value_102, value_103, value_104, value_108, value_109, n, value_111, model_hash_2, entity_11, jj, value_120, value_121, value_124,
        current_pressed_pad_buttons_2;
    int64 value_125, entity_12, current_scenario_start_position, kk, value_133, entity_13, current_portal_object_index_2, entity_14,
        value_135, value_136, entity_15, value_137, value_139, mm;
    int64 entity_bone_index, value_142, entity_16, nn, value_151, value_153, current_menu_entity_table_one, current_menu_entity_table_two,
        value_155, value_156, entity_17, value_157, value_166, entity_18;
    int64 value_169, value_170, value_171, value_172, value_176, value_177, value_178, entity_20, pool_object_slot, pool_object_slot_2,
        value_181, value_182, value_183, entity_21;
    int64 entity_22, entity_23, value_188, value_189, value_190, value_191, value_198, i3, value_203, value_204, i4, value_211, i6,
        nearest_vehicle;
    int64 nearest_vehicle_2, i5, entity_24, value_218, explosion, i8, entity_25, entity_26, entity_27, entity_28, game_global_pointer_4,
        current_job_spawn_shared_state, game_global_pointer_5, game_global_pointer_6;
    int64 entity_29, value_235, current_job_spawn_shared_state_2, value_241, value_242, value_243, value_244, explosion_2, explosion_3,
        value_248, value_249, current_menu_job_work_area_2, value_250, current_bodyguard_handle_list;
    int64 i10, current_menu_job_work_area_3, value_253, i11, value_255, entity_30, value_258, value_259, entity_31, result, entity_32,
        entity_33, current_menu_job_work_area_4, i9;
    int64 value_263, value_264, value_265, value_266, current_bodyguard_weapon_hash, value_267, value_268, entity_34, i7, value_281,
        value_283, i2, i1, current_raycast_hit_position_xy;
    int64 value_288, value_291, value_292, entity_35, value_294, value_298, value_299, value_301;
    int64 value_6, value_41, value_56, are_handles_equal_2, value_105, value_119, value_130, value_144, value_254, value_262;
    uint64 value_10, value_11, value_12, value_21, vehicle_seat_count_2, value_38, ped_2, ped_4, ped_5, value_140, value_145, value_146,
        value_152, value_161;
    uint64 value_173, value_202, value_221, value_230, value_232, value_238, value_273, value_284, value_285, value_289, value_293,
        value_295, value_300;
    int32 value_15, value_32, value_80, value_100, value_126, value_129, value_132, value_138, current_3, current_portal_saved_direction_2,
        value_179, cast_ray_3, value_192, value_272;
    int32 value_274, value_286, value_290;
    int value_16, value_46, are_handles_equal_3, value_162;
    uint32 vehicle_seat_count, value_30, value_89;
    uint32 value_45, value_49, vehicle_seat_occupant_2, value_59, value_62, ammo_to_add, value_65, value_68, value_71, vehicle_kind,
        value_81, m, value_86, value_91;
    uint32 value_92, value_101, value_107, ii, value_117, vehicle_seat_occupant_3, is_valid, is_entity_excluded_from_effects_2, value_160,
        value_180, value_195, value_199, value_200, value_205;
    uint32 value_206, value_209, value_210, value_213, value_214, value_215, value_216, value_217, value_219, value_220, value_222,
        value_224, value_227, value_228;
    uint32 value_231, value_233, value_234, value_236, value_237, value_239, value_246, value_247, value_251, value_257, value_269,
        value_270, value_271;
    float amount_1, amount_2, amount_3, stat_value_native, amount_4, amount_5, amount_6, amount_8, amount_9, amount_10, amount_11,
        amount_12, amount_13, amount_14;
    float amount_15, amount_16, amount_17, portal_scale, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24,
        amount_25, amount_26, amount_27;
    float amount_28, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_39,
        amount_40, amount_41, amount_44;
    float amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_52, amount_53, amount_55, amount_56, amount_57,
        vector_distance, vector_distance_2, model_hash_3;
    float amount_58, amount_59;
    bool value_61, value_82, value_85, value_127, has_free_script_handle_slots_2, value_148, value_149, value_150, value_158, value_159,
        value_184, value_279;
    int value_87;
    uint8 value_90, value_93, value_134, value_175, vehicle_ped_is_using, value_275;
    Vec128 vector_9, vector_24, vector_25, vector_79;
    double amount_7, atan2_approx_2, atan2_approx_3, amount_38, amount_42, amount_43, amount_51, amount_54;
    int128 wide_1, wide_3, wide_4, wide_5, wide_6, wide_7, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14, wide_15, wide_16;
    int128 wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_25, wide_26, wide_27, vehicle_ped_is_using_2;
    uint128 wide_2, wide_8, current_pressed_pad_buttons_3, wide_24;
    Vec256 vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_49;
    Vec256 vector_76, vector_77, model_hash_4, job_entity_2;
    char *text;
    uint8 *text_2;
    uint8 *text_3;
    char *text_4;
    char *text_5;
    uint32 *current_weapon_shared_state;
    char *text_6;
    uint32 *pointer_1;
    uint8 *text_7;
    uint32 *pointer_2;
    char *text_8;
    const char *text_9;
    uint8 *text_10;
    uint8 *text_11;
    uint8 *text_12;
    uint64 *pointer_3;
    uint8 *text_13;
    uint64 *current_protection_detail_members;
    uint8 *text_14;
    Vec256 *pointer_4;
    Vec256 *pointer_5;
    Vec256 *pointer_6;
    uint8 *text_15;
    uint64 *pointer_7;
    int128 *pointer_8;
    uint8 *text_16;
    int *pointer_9;
    uint8 *pointer_10;
    uint8 *text_17;
    float *entity_19;
    int128 *current_preview_object_handles;
    char *text_1;
    uint64 *pointer_11;
    char *text_18;
    char *text_19;
    char *text_20;
    uint8 *text_21;
    char *text_22;
    uint8 *text_23;
    uint8 *text_24;
    uint8 *text_25;
    uint8 *text_26;
    uint128 *game_global_pointer_3;
    char *text_27;
    uint8 *text_28;
    int128 *pointer_12;
    uint8 *text_29;
    uint8 *text_30;
    uint8 *text_31;
    uint8 *text_32;
    int128 *tracked_entity_slot;
    int128 *pointer_13;
    uint8 *text_33;
    char *current_job_slot_entity_handles;
    char *text_34;
    uint64 *current_protection_detail_members_2;
    int128 *job_entity;
    uint8 *text_35;
    char *text_36;
    char *text_37;
    float buffer_1[3];
    uint32 *pointer_14;
    uint64 *pointer_15;
    uint8 buffer_2[24];
    uint64 *pointer_16;
    uint8 current_menu_saved_position_one[80];
    uint8 buffer_3[24];

    // Never set in the original either: leftovers of the registers.
    value_74 = 0;
    value_76 = 0;
    value_77 = 0;
    value_78 = 0;
    value_79 = 0;
    value_218 = 0;
    value_1 = int_2ceafc;
    if (!int_2ceafc)
        goto LABEL_368;
    int_2ceafc = 0;
    switch (value_1 >> 8) {
    case 0:
        if ((uint8)value_1 == 1) {
            value_2 = 0;
            ped_limit_option_count = 0;
            is_wound_healing_blocked = 0;
            ped_option_applied_value = 0;
            is_ped_option_applied = 0;
            menu_options_int_2f4940 = 0;
            int_2f4944 = 0;
            is_time_rewind_blocked = 0;
            is_wound_healing_enabled = 0;
            menu_options_int_2f4950 = 0;
            int_2f4954 = 0;
            menu_options_int_2f4958 = 0;
            menu_options_int_2f495c = 0;
            menu_options_int_2f4960 = 0;
            menu_options_int_2f4964 = 0;
            menu_options_int_2f4968 = 0;
            menu_options_int_2f496c = 0;
            is_ped_animation_speed_enabled = 0;
            is_possession_blocked = 0;
            menu_options_int_2f4974 = 0;
            menu_options_int_2f4978 = 0;
            menu_options_int_2f497c = 0;
            if (is_outfit_restore_pending && !is_outfit_change_busy())
                restore_previous_look();
            menu_options_int_2f49a0 = 0;
            menu_options_int_2f49a4 = 0;
            while (value_2 != 4) {
                delete_preview_object(value_2);
                value_3 = value_2++;
                *((uint8 *)&portal_placement_data + (value_3 & 1) + 64) = 0;
            }
            if (is_scenario_on_ped_active)
                end_scenario_on_ped();
            ++game_native_call_count;
            for (i = 0; i != 64; i += 4)
                *(uint32 *)((char *)&menu_slot_active_values + i) = 0;
            value_7 = 0;
            menu_options_int_2f4aa0 = 0;
            menu_options_int_2f4aa4 = 0;
            menu_options_int_2f4aa8 = 0;
            menu_options_int_2f4aac = 0;
            menu_options_int_2f4ab0 = 0;
            menu_options_int_2f4ab4 = 0;
            menu_options_int_2f4ab8 = 0;
            menu_options_int_2f4abc = 0;
            vehicle_part_flag_value = 0;
            menu_options_int_2f4ac8 = 0;
            LOW32(menu_options_long_2f4aec) = is_weapon_effect_object_on != 0;
            while (value_7 != 19)
                weapon_effect_toggles[value_7++] = 0;
            current_weapon_shared_state = (uint32 *)weapon_shared_state;
            AT(uint32, weapon_shared_state, 12) = 0;
            current_weapon_shared_state[11] = 0;
            current_weapon_shared_state[35] = 0;
            current_weapon_shared_state[9] = 0;
            if ((uint32)get_player_position((int128 *)current_menu_saved_position_one, &vector_74)) {
                for (j = 504; j != 600; j += 16) {
                    if (AT(uint128, weapon_shared_state, j) != 0) {
                        delete_entity_by_handle_15446a((uint128 *)(j + weapon_shared_state), current_menu_saved_position_one);
                        AT(uint128, weapon_shared_state, j) = 0u;
                    }
                }
            }
            area_entity_option_a = 0;
            area_option_first_state = 0;
            area_option_second_state = 0;
            world_option_master_switch = 0;
            weather_option_pending = 0;
            world_chaos_option_a = 0;
            world_chaos_option_b = 0;
            world_chaos_option_c = 0;
            world_engine_saved_option = 0;
            AT(uint32, world_options_shared, 1172) = 0;
            weather_blend_percent = 100;
            int_2cea64 = 0;
            apply_world_engine_state();
            *(uint32 *)current_menu_saved_position_one = 0;
            apply_area_entity_options(0, current_menu_saved_position_one);
            memset(current_menu_saved_position_one, 0, 32);
            particle_effect_mode = 0;
            int_2f4b5c = 0;
            vehicle_secondary_color_value = 0;
            int_2f4b60 = 0;
            is_particle_switch_one_on = 0;
            particle_color_mode = 0;
            is_particle_option_attached = 0;
            is_weapon_particle_effect_on = 0;
            is_particle_switch_two_on = 0;
            int_2f4b78 = 0;
            is_particle_switch_three_on = 0;
            is_particle_switch_four_on = 0;
            is_particle_switch_five_on = 0;
            int_2f4b88 = 0;
            AT(uint32, tornado_effect_state, 800) = 1;
            update_spawned_particle_effects();
            current_tornado_effect_state = tornado_effect_state;
            if (AT(uint32, tornado_effect_state, 784)) {
                handle_face_and_effect_action(7);
                current_tornado_effect_state = tornado_effect_state;
            }
            if (AT(uint32, current_tornado_effect_state, 788)) {
                if (get_alive_player_target(&job_entity_2)) {
                    vector_74 = *(Vec128 *)job_entity_2.m256_f32;
                    *(uint64 *)buffer_2 = 0;
                    call_native_guarded(NATIVE_IS_PED_USING_ANY_SCENARIO, &vector_74, 3u, current_menu_saved_position_one);
                    if ((current_menu_saved_position_one[0] & 1) != 0)
                        handle_face_and_effect_action(4);
                }
            }
            AT(uint32, tornado_effect_state, 788) = 0;
            is_custom_camera_view_active = 0;
            camera_first_view_state = 0;
            camera_second_view_state = 0;
            camera_third_view_state = 0;
            is_spooner_camera_active = 0;
            ++game_native_call_count;
            finish_pending_load_scene();
            reset_gun_effect_state();
            menu_options_int_2f4bec = 0;
            auto_drive_mode = 0;
            if (ped_spawn_request_state)
                cancel_ped_spawn();
            AT(uint32, job_spawn_shared_state, 8) = 1;
            remove_job_entities_by_mask(-1);
            if ((uint32)get_player_position((int128 *)current_menu_saved_position_one, &vector_74)) {
                update_auto_drive_task((int128 *)current_menu_saved_position_one, &vector_74);
                if (menu_options_byte_2f4bf8 == 1 && are_handles_equal(current_menu_saved_position_one, &possess_original_ped))
                    possess_ped((int128 *)current_menu_saved_position_one, vector_74.m128_f32, 2u);
                value_8 = 0;
                menu_options_byte_2f4bf8 = 0;
                while (value_8 != 5)
                    delete_job_slot_entity(value_8++, current_menu_saved_position_one);
            }
        }
        goto LABEL_368;
    case 1:
        if (!(uint32)get_player_position((int128 *)&job_entity_2, &vector_77))
            goto LABEL_368;
        value_4 = (uint8)value_1;
        if ((uint8)value_1 == 2) {
            value_9 = menu_options_int_2f4bfc;
            game_global_pointer = read_game_global_pointer(GAME_D17DC10);
            text_3 = 0;
            if (game_global_pointer == 0 || (*(uint64 *)GAME_D17DC18) >= 0x10000u)
                goto LABEL_216;
            value_10 = (*(uint64 *)GAME_D17DC18);
            value_11 = (uint32)-value_9;
            value_12 = 0;
            *(uint64 *)&vehicle_ped_is_using_2 = 2;
            vector_82.m128_u64[0] = game_global_pointer;
            vector_80.m128_u64[0] = value_11;
            vector_79.m128i_i64[0] = (*(uint64 *)GAME_D17DC18);
            while (2) {
                if (value_12 != value_10) {
                    pointer_1 = *(uint32 **)(game_global_pointer + 8 * value_12);
                    value_13 = value_11 + (uint32)text_3;
                    value_14 = 0;
                    vector_83.m128_u64[0] = value_12;
                    vector_81.m128_i32[0] = (uint32)text_3 + 64;
                    while (value_14 != 64) {
                        if (!(uint32)is_valid_pointer(pointer_1)) {
                            value_15 = value_14 + (uint32)text_3;
                            goto LABEL_94;
                        }
                        if (!(value_14 + value_13)) {
                            value_21 = *pointer_1;
                            if (*pointer_1) {
                                *(uint128 *)current_menu_saved_position_one = *(uint128 *)job_entity_2.m256_f32;
                                *(uint128 *)&current_menu_saved_position_one[16] = value_21;
                                *(uint64 *)&current_menu_saved_position_one[32] = 1065353216;
                                call_native_no_result_buffer(GAME_6C4A760, current_menu_saved_position_one, 5);
                                goto LABEL_208;
                            }
                            goto LABEL_143;
                        }
                        pointer_1 = (uint32 *)*((uint64 *)pointer_1 + 2);
                        ++value_14;
                    }
                    value_15 = vector_81.m128_i32[0];
                LABEL_94:
                    LOW32(text_3) = value_15;
                    LOW32(value_11) = vector_80.m128_i32[0];
                    game_global_pointer = vector_82.m128_u64[0];
                    value_10 = vector_79.m128i_i64[0];
                    value_12 = vector_83.m128_u64[0] + 1;
                    continue;
                }
                break;
            }
        LABEL_143:
            value_4 = vehicle_ped_is_using_2;
            value_16 = 0;
        } else {
            if ((uint8)value_1 == 1) {
                if (call_native_int(NATIVE_GET_VEHICLE_PED_IS_USING, (int128 *)&job_entity_2, 3, 0, 0, 0) || is_player_control_blocked ||
                    is_special_ped_state_active || int_2ee6c8 || int_2ee6cc) {
                    text = "Ragdoll: on foot, with God mode, No ragdoll, and Forcefield off";
                    text_2 = translate_text("Ragdoll: on foot, with God mode, No ragdoll, and Forcefield off");
                    set_game_text_translated(text_2);
                LABEL_20:
                    text_3 = translate_text(text);
                LABEL_216:
                    text_10 = text_3;
                    goto LABEL_367;
                }
                vector_83.m128_f32[0] = vector_77.m256_f32[2] + -0.69999999;
                vector_81 = v_addps((Vec128) * (uint64 *)vector_77.m256_f32, (Vec128)menu_options_block_242410);
                add_explosion_at_position(vector_81.m128_f32[0], vector_77.m256_f32[1], vector_77.m256_f32[2] + -1.0, 0.0);
                *(uint64 *)current_menu_saved_position_one = vector_81.m128_u64[0];
                *(uint64 *)&current_menu_saved_position_one[8] = vector_83.m128_u32[0];
                *(Vec256 *)&current_menu_saved_position_one[16] = menu_options_block_245380;
                *(uint128 *)&current_menu_saved_position_one[48] = 1u;
                call_native_guarded(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, current_menu_saved_position_one, 8u, &vector_74);
                goto LABEL_208;
            }
            value_16 = 1;
        }
        switch (value_4) {
        case 3:
            call_native_int(NATIVE_CLEAR_PED_BLOOD_DAMAGE, (int128 *)&job_entity_2, 2, 0, 0, 0);
            is_wound_healing_reset_requested = 1;
            break;
        case 4:
            menu_options_int_2f4974 += menu_options_int_2f4974 == 0;
            break;
        case 8:
            value_16 = 0;
            ped_max_health = call_native_int(NATIVE_GET_PED_MAX_HEALTH, (int128 *)&job_entity_2, 2, 0, 0, 0);
            if (menu_options_int_2cb5dc >= 5) {
                value_24 = 100;
                if (menu_options_int_2cb5dc <= 100)
                    value_24 = menu_options_int_2cb5dc;
            } else {
                value_24 = 5;
            }
            *(uint128 *)current_menu_saved_position_one = *(uint128 *)job_entity_2.m256_f32;
            *(uint64 *)&current_menu_saved_position_one[16] = ped_max_health * value_24 / 100;
            memset(&current_menu_saved_position_one[24], 0, 32);
            if (ped_max_health > 0) {
                value_16 = 0;
                if ((int)call_native_int(NATIVE_GET_PED_HEALTH_STATE, (int128 *)&job_entity_2, 2, 0, 0, 0) <= 4) {
                    refill_ped_model_stats(&job_entity_2);
                    value_16 = 1;
                    if (value_24 <= 99)
                        call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, current_menu_saved_position_one, 7);
                }
            }
            break;
        case 9:
            value_16 = menu_options_int_2f4978 != 0 && menu_options_int_2f49a0 == 0;
            menu_options_int_2f49a4 = value_16;
            break;
        default:
            break;
        }
        if (!value_16) {
            if ((uint8)value_1 == 8) {
                text = "Player is dead";
            } else {
                if (value_4 != 9) {
                    text_3 = 0;
                    goto LABEL_216;
                }
                text = "The last throw is still flying";
                if (!menu_options_int_2f4978)
                    text = "Psychokinesis is off";
            }
            goto LABEL_20;
        }
        goto LABEL_208;
    case 2:
        memset(&job_entity_2, 0, sizeof(job_entity_2));
        if ((uint8)value_1 == 22 && is_weapon_effect_object_on) {
            LOW32(menu_options_long_2f4aec) = 1;
            goto LABEL_368;
        }
        current_2 = get_current_or_last_vehicle((uint8)value_1 >= 0xAu, &vector_74);
        entity = get_entity_from_handle(&vector_74);
        if (!entity) {
            text_5 = "Get in a vehicle first";
            goto LABEL_99;
        }
        if ((uint8)value_1 != 21 && !current_2) {
            text_5 = "Last car is too far (not loaded): go closer";
        LABEL_99:
            text_7 = translate_text(text_5);
            set_game_text_translated(text_7);
            goto LABEL_368;
        }
        vector_79.m128i_i32[0] = (uint8)value_1;
        vector_82.m128_u64[0] = entity;
        get_player_ped(&job_entity_2);
        *(uint64 *)&vehicle_ped_is_using_2 = (uint8)value_1;
        vector_83.m128_u64[0] = 16;
        switch ((char)value_1) {
        case 1:
            value_17 = 20LL * (menu_options_int_2f4c00 % 7);
            spin_vehicle(&vector_74, *(float *)((char *)&menu_options_data_27d2d0 + value_17),
                         AS(vec_f4, *(float *)((char *)&menu_options_data_27d2d0 + value_17 + 4)), 0.0, 0.0);
            value_18 = 46;
            if (!is_frame_rate_high)
                value_18 = 23;
            value_19 = *(uint64 *)((char *)&menu_options_data_27d2d0 + value_17 + 8);
            menu_options_int_2f4ac8 = value_18;
            value_20 = *(uint32 *)((char *)&menu_options_data_27d2d0 + value_17 + 16);
            menu_options_block_2f4ad8 = (int128)AS(long, vector_74);
            menu_options_long_2f4acc = value_19;
            menu_options_int_2f4ad4 = value_20;
            play_ui_sound(3);
            entity_2 = vector_82.m128_u64[0];
            goto LABEL_347;
        case 2:
            vehicle_seat_count = get_vehicle_seat_count(vector_82.m128_i64[0]);
            seat_ped_is_using = call_native_int(NATIVE_GET_SEAT_PED_IS_USING, (int128 *)&job_entity_2, 2, 0, 0, 0);
            vehicle_seat_count_2 = vector_83.m128_u64[0];
            vector_81.m128_i32[0] = vehicle_seat_count;
            if (vehicle_seat_count < 0x10)
                vehicle_seat_count_2 = vehicle_seat_count;
            vector_83.m128_u64[0] = vehicle_seat_count_2;
            if (seat_ped_is_using < -1)
                goto LABEL_220;
            value_29 = seat_ped_is_using + 2;
            value_30 = 1;
            break;
        case 4:
            entity_2 = vector_82.m128_u64[0];
            if ((uint32)get_vehicle_seat_count(vector_82.m128_i64[0]) > 1) {
                if ((uint32)is_entity_excluded_from_effects(entity_2)) {
                    if (has_free_task_slots()) {
                        seat_ped_is_using_2 = call_native_int(NATIVE_GET_SEAT_PED_IS_USING, (int128 *)&job_entity_2, 2, 0, 0, 0);
                        *(Vec128 *)&current_menu_saved_position_one[16] = vector_74;
                        *(uint128 *)current_menu_saved_position_one = *(uint128 *)job_entity_2.m256_f32;
                        *(uint64 *)&current_menu_saved_position_one[32] = -(int64)(seat_ped_is_using_2 != 0xFFFFFFFFLL);
                        set_ped_seat_config_flag((int128 *)&job_entity_2, seat_ped_is_using_2 == 0xFFFFFFFFLL);
                        call_native_with_result(GAME_6D425B0, current_menu_saved_position_one, 5, 0);
                        play_ui_sound(3);
                        goto LABEL_347;
                    }
                    text_8 = "Busy: try again";
                } else {
                    text_8 = "Mission car: not touched";
                }
            } else {
                text_8 = "No other seat";
            }
            text_14 = translate_text(text_8);
            set_game_text_translated(text_14);
            goto LABEL_347;
        case 10:
            value_33 = menu_options_int_2f4c04 % 3;
            value_34 = game_411310(*(uint32 *)(vector_82.m128_u64[0] + 156));
            value_35 = 0;
            if (value_34 && (value_36 = AT(uint64, value_34, 48)) != 0) {
                value_37 = AT(uint32, value_34, 36) & ~(AT(int, value_34, 36) >> 31);
                value_38 = vector_83.m128_u64[0];
                if (value_37 < 16)
                    value_38 = (uint32)value_37;
                vector_83.m128_u64[0] = value_38;
            } else {
                value_36 = 0;
                vector_83.m128_u64[0] = 0;
            }
            value_55 = value_33;
            vector_81.m128_i32[0] = (value_33 == 0) + 4;
            value_56 = value_33 == 1;
            vector_80.m128_u64[0] = value_55;
            while (value_35 != vector_83.m128_u64[0]) {
                value_57 = *(uint32 *)(value_36 + 192 * value_35 + 96);
                if (menu_options_int_2f4c08) {
                    if (++value_35 != menu_options_int_2f4c08)
                        continue;
                } else {
                    ++value_35;
                }
                call_native_int(menu_options_data_27d360[vector_80.m128_u64[0]], (int128 *)&vector_74, vector_81.m128_u32[0], value_57,
                                value_56, 0);
            }
            goto LABEL_221;
        default:
            goto LABEL_221;
        }
        while (value_30 < vector_83.m128_i32[0]) {
            value_31 = (uint32)(value_29 >> 31);
            LOW32(value_31) = value_29 % vector_81.m128_i32[0];
            value_32 = value_29 % vector_81.m128_i32[0];
            vehicle_seat_occupant = get_vehicle_seat_occupant(vector_82.m128_i64[0], (uint32)(value_29 % vector_81.m128_i32[0]), value_31);
            ++value_30;
            ++value_29;
            if (vehicle_seat_occupant == 0x1FFFF) {
                *(Vec128 *)&current_menu_saved_position_one[16] = vector_74;
                *(uint128 *)current_menu_saved_position_one = *(uint128 *)job_entity_2.m256_f32;
                *(uint64 *)&current_menu_saved_position_one[32] = value_32 - 1;
                set_ped_seat_config_flag((int128 *)&job_entity_2, value_32 != 0);
                call_native_with_result(NATIVE_SET_PED_INTO_VEHICLE, current_menu_saved_position_one, 5, 0);
                goto LABEL_208;
            }
        }
    LABEL_220:
        text_11 = translate_text("No free seat");
        set_game_text_translated(text_11);
    LABEL_221:
        value_48 = menu_options_int_2f4c0c & 3;
        value_49 = 3 - (value_48 == 0);
        if ((uint8)value_1 == 21) {
            entity_2 = vector_82.m128_u64[0];
            value_53 = *(uint64 *)(vector_82.m128_u64[0] + 32);
            if ((uint32)is_valid_pointer(value_53))
                value_54 = AT(uint64, value_53, 96);
            else
                value_54 = 0;
            pointer_3 = &data_2668f0;
            for (k = 0;; ++k) {
                if (k == 327) {
                    value_67 = 327;
                    goto LABEL_305;
                }
                if (*pointer_3 == value_54)
                    break;
                pointer_3 += 2;
            }
            value_67 = k;
        LABEL_305:
            if (value_54 && (uint8)(AT(uint8, entity_2, 250) - 15) <= 0xFCu && (uint32)(value_67 - 327) < 0xFFFFFFF7) {
                if (!int_2ececc || !get_entity_from_handle(&current_vehicle_handle)) {
                LABEL_315:
                    if (k == 327)
                        forced_weapon_hash = value_54;
                    else
                        ped_model_picker_choice = value_67;
                    play_ui_sound(3);
                    goto LABEL_347;
                }
                text_13 = translate_text("Vehicle Menu deletes your last spawn: press again");
                if (menu_options_byte_2f4c24 == 1) {
                    value_68 = 180;
                    if (!is_frame_rate_high)
                        value_68 = 90;
                    if (menu_frame_counter - menu_options_int_2f4c20 < value_68) {
                        menu_options_byte_2f4c24 = 0;
                        goto LABEL_315;
                    }
                }
                menu_options_byte_2f4c24 = 1;
                menu_options_int_2f4c20 = menu_frame_counter;
            } else {
                text_13 = translate_text("Cannot clone this one");
            }
            set_game_text_translated(text_13);
            goto LABEL_347;
        }
        entity_2 = vector_82.m128_u64[0];
        if ((uint32)vehicle_ped_is_using_2 == 17) {
            sync_player_vehicle_scale_state(&vector_74);
            call_native_int(NATIVE_SET_VEHICLE_FIXED, (int128 *)&vector_74, 2, 0, 0, 0);
            goto LABEL_368;
        }
        if ((uint32)vehicle_ped_is_using_2 == 13) {
            value_50 = 12;
            if ((menu_options_int_2f4c0c & 3) == 0)
                value_50 = 1;
            value_51 = 0;
            value_52 = menu_options_data_244e00[value_48];
            while (value_50 != value_51)
                call_native_int(value_52, (int128 *)&vector_74, value_49, value_51++, 0, 0);
            goto LABEL_368;
        }
    LABEL_347:
        if (vector_79.m128i_i32[0] != 22)
            goto LABEL_368;
        memset(&vector_77, 0, sizeof(vector_77));
        if ((uint32)get_current_or_last_vehicle(0, current_menu_saved_position_one) &&
            *(uint128 *)current_menu_saved_position_one == *(uint128 *)&vector_74) {
            text_5 = "Get out of it first";
            goto LABEL_99;
        }
        vehicle_kind = get_vehicle_kind(entity_2);
        text_5 = "Cars, bikes and boats only";
        if (vehicle_kind > 4)
            goto LABEL_99;
        value_75 = 22;
        if (!_bittest(&value_75, vehicle_kind))
            goto LABEL_99;
        if ((uint32)get_vehicle_seat_occupant(entity_2, 0, value_74) != 0x1FFFF) {
            text_5 = "Someone is driving it";
            goto LABEL_99;
        }
        if (!(uint32)is_entity_excluded_from_effects(entity_2)) {
            text_5 = "Mission car: not touched";
            goto LABEL_99;
        }
        weapon_effect_target = (int128)AS(long, vector_74);
        menu_options_long_2f4aec = 0;
        *(uint128 *)vector_76.m256_f32 = menu_options_block_241050;
        call_native_with_result(NATIVE_REQUEST_MODEL, &vector_76, 2, 0);
        weapon_effect_model_request = game_2EC0430(0x4C526F3BBA2D8444LL, 0);
        menu_options_int_2f4b28 = value_79;
        if (!(uint32)weapon_effect_model_request) {
            call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, -1171422140);
            text_4 = "No outfit for the driver model";
        LABEL_232:
            text_10 = translate_text(text_4);
        LABEL_367:
            show_refusal_message(text_10);
            goto LABEL_368;
        }
        game_1D07E80(&weapon_effect_model_request, 0, &menu_options_data_2f4c10, value_76, value_77, value_78,
                     *(double *)vector_77.m256_f32, LOW32(vector_77.m256_f32[0]), LOW32(vector_77.m256_f32[2]),
                     LOW32(vector_77.m256_f32[4]), LOW32(vector_77.m256_f32[6]), LOW32(vector_77.m256_f32[0]), LOW32(vector_77.m256_f32[2]),
                     LOW32(vector_77.m256_f32[4]), LOW32(vector_77.m256_f32[6]));
        is_weapon_effect_object_on = 1;
    LABEL_208:
        play_ui_sound(3);
    LABEL_368:
        if ((uint32)(menu_frame_counter - int_2f4860) <= 0xA && !(menu_frame_counter % 5u)) {
            vector_74 = (Vec128)menu_options_block_2253b0;
            memset(current_menu_saved_position_one, 0, 32);
            menu_cleared_entity = 0u;
            call_native_guarded(NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, &vector_74, 2u, current_menu_saved_position_one);
            if ((current_menu_saved_position_one[0] & 1) != 0) {
                entity_10 = get_entity_from_handle(&menu_cleared_entity);
                if (entity_10) {
                    long_2f4838 = menu_cleared_entity;
                    if (AT(uint8, entity_10, 48) == 3) {
                        long_2f4848 = menu_cleared_entity;
                        menu_options_int_2f4858 = menu_frame_counter;
                    }
                }
            }
        }
        if ((game_blocking_state_flags & 5) != 0)
            update_wound_healing(0);
        if (!(uint32)get_player_position((int128 *)&model_hash_5, &wide_27))
            goto LABEL_713;
        are_handles_equal_2 = 0;
        value_80 = 0;
        value_81 = menu_frame_counter % 0x1Eu;
        vector_82.m128_i8[0] = menu_frame_counter % 0x1Eu == 0;
        *(uint64 *)&vehicle_ped_is_using_2 = call_native_int(NATIVE_GET_VEHICLE_PED_IS_USING, (int128 *)&model_hash_5, 3, 0, 0, 0);
        LOW8(value_301) = (uint64)vehicle_ped_is_using_2 == 0;
        if (menu_options_byte_2f4cd0 != 1)
            goto LABEL_391;
        if (!is_ped_option_applied || !are_handles_equal(&model_hash_5, &menu_last_ped)) {
            if (!get_entity_from_handle(&menu_last_ped)) {
            LABEL_387:
                menu_options_byte_2f4cd0 = 0;
            LABEL_390:
                are_handles_equal_2 = 0;
                goto LABEL_391;
            }
            is_entity_on_fire = call_native_int(NATIVE_IS_ENTITY_ON_FIRE, &menu_last_ped, 2, 0, 0, 0);
            if (!value_81 || (is_entity_on_fire & 1) == 0) {
                call_native_int(NATIVE_STOP_ENTITY_FIRE, &menu_last_ped, 4, 0, 0, 0);
                if ((is_entity_on_fire & 1) == 0) {
                    if (!are_handles_equal(&model_hash_5, &menu_last_ped) && !are_handles_equal(&menu_previous_ped, &menu_last_ped))
                        set_ped_damage_multiplier(&menu_last_ped, 8, 0);
                    goto LABEL_387;
                }
            }
        }
        if (menu_options_byte_2f4cd0 != 1)
            goto LABEL_390;
        are_handles_equal_2 = are_handles_equal(&model_hash_5, &menu_last_ped);
    LABEL_391:
        vector_81.m128_u64[0] = are_handles_equal_2;
        value_82 = are_handles_equal_2 || is_ped_option_applied != 0;
        if (!are_handles_equal(&model_hash_5, &menu_previous_ped)) {
            for (m = 0; m != 18 && get_entity_from_handle(&menu_previous_ped); ++m) {
                value_83 = menu_options_int_2f4d00;
                if (_bittest(&value_83, m) &&
                    (m != 8 || (menu_options_byte_2f4cd0 & 1) == 0 || !are_handles_equal(&menu_previous_ped, &menu_last_ped)))
                    set_ped_damage_multiplier(&menu_previous_ped, m, 0);
            }
            menu_options_int_2f4d00 = 0;
            value_80 = 0;
            menu_previous_ped = (int128)AS(long, model_hash_5);
        }
        value_84 = value_82;
        vector_83.m128_i32[0] = value_81;
        if (value_81) {
            if (is_invisibility_enabled)
                value_85 = menu_frame_counter % 0xFu == 0;
            else
                value_85 = 0;
        } else {
            value_85 = 1;
        }
        value_86 = value_84 << 8;
        value_87 = 0;
        vector_80.m128_i32[0] = -1;
        LOW8(value_80) = vector_82.m128_i8[0];
        vector_82.m128_i32[0] = value_80;
        while (value_87 != 18) {
            value_88 = menu_options_int_2f4d00 & (1 << value_87);
            if (((value_86 >> value_87) & 1) == 0) {
                if (!value_88)
                    goto LABEL_412;
            LABEL_411:
                set_ped_damage_multiplier(&model_hash_5, value_87, (value_86 >> value_87) & 1);
                goto LABEL_412;
            }
            if (value_85 || value_88 == 0)
                goto LABEL_411;
        LABEL_412:
            ++value_87;
        }
        menu_options_int_2f4d00 = value_86;
        value_89 = vector_82.m128_i32[0];
        apply_toggle_to_ped((uint32)menu_options_int_2f4940, &menu_options_data_2f4d08, &model_hash_5, set_ped_config_flag_option,
                            vector_82.m128_u32[0]);
        apply_toggle_to_ped((uint32)menu_options_int_2f496c, &menu_options_data_2f4d20, &model_hash_5, set_ped_float_option, 1);
        apply_toggle_to_ped((uint32)menu_options_int_2f4968, &menu_options_data_2f4d38, &model_hash_5, set_ped_bool_option, value_89);
        value_90 = value_301;
        apply_toggle_to_ped((uint8)value_301 & (is_ped_animation_speed_enabled == 1), &menu_options_data_2f4d50, &model_hash_5,
                            set_ped_animation_speed_flag, value_89);
        apply_toggle_to_ped(value_90 & (is_ped_animation_speed_enabled == 2), &menu_options_data_2f4d68, &model_hash_5,
                            set_ped_state_toggle, value_89);
        apply_toggle_to_ped((uint32)menu_options_int_2f4950, &menu_options_data_2f4d80, &model_hash_5, set_ped_limit_value, value_89);
        if (scenario_restore_ped != 0 && !is_dive_move_active && !int_2eeddc) {
            if (get_entity_from_handle(&scenario_restore_ped) && !is_scenario_on_ped_active)
                set_ped_collision_state(&scenario_restore_ped, 1u);
            scenario_restore_ped = 0u;
        }
        if (int_2f4944 == 0 || int_2f1ed0 != 0) {
            if (int_2f1ed0) {
                if (int_2f4944 && are_handles_equal(&model_hash_5, &scenario_last_checked_ped)) {
                LABEL_426:
                    if (int_2f4944) {
                        if (!is_dive_move_active && (uint32)get_zero_value() == menu_options_int_2f1ed4 &&
                            (uint32)++scenario_still_frame_count >= 0x1E) {
                            scenario_still_frame_count = 0;
                            goto LABEL_432;
                        }
                    }
                } else {
                    if (!get_entity_from_handle(&scenario_last_checked_ped) || (uint32)get_zero_value() == menu_options_int_2f1ed4)
                        goto LABEL_1450;
                    value_91 = 600;
                    value_92 = ++scenario_still_frame_count;
                    if (!is_frame_rate_high)
                        value_91 = 300;
                    if (value_92 <= value_91) {
                        if (int_2f1ed0)
                            goto LABEL_426;
                    } else {
                    LABEL_1450:
                        if (get_entity_from_handle(&scenario_last_checked_ped))
                            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &scenario_last_checked_ped, 3, 0, 0, 0);
                        int_2f1ed0 = 0;
                    }
                }
            }
        } else {
            int_2f1ed0 = 1;
            scenario_still_frame_count = 0;
            menu_options_int_2f1ed4 = get_zero_value();
            scenario_last_checked_ped = (int128)AS(long, model_hash_5);
        LABEL_432:
            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)&model_hash_5, 3, 1, 0, 0);
        }
        value_93 = value_301;
        if (!is_time_rewind_blocked)
            value_93 = value_301 & (int_2f4954 != 0);
        value_94 = 0;
        current_pressed_pad_buttons = 0;
        if (!is_menu_open) {
            value_94 = 0;
            if (!is_spooner_camera_active) {
                current_pressed_pad_buttons = pressed_pad_buttons;
                LOW8(value_94) = 1;
            }
        }
        current_is_scenario_on_ped_active = is_scenario_on_ped_active;
        value_95 = ((current_pressed_pad_buttons & 0x800) != 0) + (current_pressed_pad_buttons << 21 >> 31);
        if (((uint8)value_94 & value_93) == 1) {
            value_96 = 3074;
            if (!is_scenario_on_ped_active)
                value_96 = 2048;
            weapon_effect_flags |= value_96;
        }
        current_is_dive_move_active = is_dive_move_active;
        if (is_scenario_on_ped_active) {
            if ((value_93 & (is_dive_move_active == 0)) != 1 ||
                (vector_82.m128_i32[0] = ((current_pressed_pad_buttons & 0x800) != 0) + (current_pressed_pad_buttons << 21 >> 31),
                 value_97 = current_pressed_pad_buttons, current_pressed_pad_buttons = value_94,
                 are_handles_equal_3 = are_handles_equal(&model_hash_5, &scenario_ped), value_94 = current_pressed_pad_buttons,
                 LOW8(current_pressed_pad_buttons) = value_97, value_95 = vector_82.m128_i32[0], !are_handles_equal_3)) {
                end_scenario_on_ped();
                value_99 = 2;
                goto LABEL_460;
            }
        }
        value_98 = (current_is_dive_move_active == 0) & value_93;
        value_99 = 2;
        if (value_98 != 1 || is_game_input_blocked || value_95 <= 0 && current_is_scenario_on_ped_active == 0)
            goto LABEL_460;
        vector_82.m128_i32[0] = value_94;
        if (current_is_scenario_on_ped_active) {
            if (!(menu_frame_counter % 0x1Eu))
                set_ped_scenario_freeze(&model_hash_5, 0);
        } else {
            entity_12 = get_entity_from_handle(&model_hash_5);
            if ((uint32)is_valid_pointer(entity_12))
                atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(AT(uint32, entity_12, 80) ^ 0x8000000080000000LL)),
                                                         AS(vec_f4, AT(float, entity_12, 84))));
            else
                LOW32(atan2_approx_2) = 1315859240;
            menu_options_int_2f1ecc = LOW32(atan2_approx_2);
            is_scenario_on_ped_active = 1;
            idle_scenario_frame_count = 0;
            scenario_ped = (int128)AS(long, model_hash_5);
            set_ped_collision_state(&model_hash_5, 0);
            set_ped_scenario_freeze(&model_hash_5, 0);
            scenario_start_position = wide_27;
            menu_options_int_2f1ec8 = DWORD2(wide_27);
        }
        ++idle_scenario_frame_count;
        if (is_time_rewind_blocked | idle_scenario_state)
            update_idle_scenario_animation((int128 *)&model_hash_5, is_time_rewind_blocked != 0);
        vector_19.m128_i32[0] = 0x7FFFFFFF;
        vector_19.m128_i32[1] = 0x7FFFFFFF;
        vector_19.m128_i32[2] = 0x7FFFFFFF;
        vector_19.m128_i32[3] = 0x7FFFFFFF;
        if (fabs(*(float *)&wide_27 - *(float *)&scenario_start_position) > 2.0 ||
            fabs(*((float *)&wide_27 + 1) - *((float *)&scenario_start_position + 1)) > 2.0 ||
            fabs(*((float *)&wide_27 + 2) - *(float *)&menu_options_int_2f1ec8) > 2.0) {
            scenario_start_position = wide_27;
            menu_options_int_2f1ec8 = DWORD2(wide_27);
        }
        vector_79 = (Vec128)vector_19;
        vector_74 = AS(Vec128, 0u);
        *(uint128 *)buffer_2 = 0u;
        call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, &vector_74);
        vector_20 = (Vec128)(*(uint64 *)GAME_DC26980);
        vector_21 = AS(Vec128, 0u);
        vector_22 =
            v_blendvps((Vec128)0x3D088889u, (Vec128)vector_74.m128_u32[0], v_cmpless((Vec128)vector_74.m128_u32[0], (Vec128)0x3DCCCCCDu));
        *(float *)&value_129 = 0.0;
        vector_23 = v_cmpltss((Vec128)0, (Vec128)vector_74.m128_u32[0]);
        if (vector_82.m128_i8[0]) {
            vector_24.m128i_i32[1] = 128;
            vector_24.m128i_i32[2] = 128;
            vector_24.m128i_i32[3] = 128;
            vector_25.m128i_i32[0] = 128;
            vector_25.m128i_i32[2] = 128;
            vector_25.m128i_i32[3] = 128;
            vector_26.m128_i32[0] = 1123942400;
            vector_26.m128_i32[1] = 1123942400;
            vector_26.m128_i32[2] = 1123942400;
            vector_26.m128_i32[3] = 1123942400;
            vector_24.m128i_i32[0] = (uint8)left_stick_x;
            vector_25.m128i_i32[1] = (uint8)left_stick_y;
            vector_21 = v_divps(v_cvtdq2ps((Vec128)v_psubd(vector_24, vector_25)), vector_26);
        }
        vector_27 = v_blendvps((Vec128)0x3D088889u, vector_22, vector_23);
        vector_28.m128_i32[0] = 1041865114;
        vector_28.m128_i32[1] = 1041865114;
        vector_28.m128_i32[2] = 1041865114;
        vector_28.m128_i32[3] = 1041865114;
        value_130 = (current_pressed_pad_buttons & 2) == 0;
        vector_29 = v_cmpltps((Vec128)(*(uint128 *)&vector_21 & *(uint128 *)&vector_79), vector_28);
        value_131 = mm_movemask_pd((Vec128)v_shufps(vector_29, vector_29, 80));
        value_132 = 0;
        if ((value_131 & 1) == 0)
            value_132 = vector_21.m128_i32[0];
        amount_8 = sqrtf((float)((*(uint64 *)GAME_DC26980) * (*(uint64 *)GAME_DC26980)) +
                         (float)((*(uint64 *)GAME_DC26984) * (*(uint64 *)GAME_DC26984)));
        vector_30.m128_f32[0] = amount_8;
        vector_31.m128_i32[0] = menu_options_data_243798[value_130];
        vector_31.m128_i32[1] = vector_31.m128_i32[0];
        vector_31.m128_i32[2] = vector_31.m128_i32[0];
        vector_31.m128_i32[3] = vector_31.m128_i32[0];
        if ((value_131 & 2) == 0)
            value_129 = vector_21.m128_i32[1];
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        vector_30.m128_f32[1] = amount_8;
        vector_30.m128_f32[2] = amount_8;
        vector_30.m128_f32[3] = amount_8;
        vector_79 = (Vec128)vector_31;
        vector_82 = vector_27;
        wide_26 = wide_1;
        vector_20.m128_i32[1] = (*(uint64 *)GAME_DC26984);
        vector_32 = (Vec128)(*(uint64 *)GAME_DC26984);
        vector_32.m128_i32[1] = (*(uint64 *)GAME_DC26980) ^ 0x80000000;
        vector_33.m128_i32[0] = value_129;
        vector_33.m128_i32[1] = value_129;
        vector_33.m128_i32[2] = value_129;
        vector_33.m128_i32[3] = value_129;
        LOW8(value_130) = amount_8 > 0.0099999998;
        vector_76.m256_f32[0] = 0.0;
        vector_34 = v_blendvps((Vec128)0x3F800000u, v_divps(vector_32, vector_30), (Vec128)v_pslld(v_pbroadcastb((Vec128)value_130), 31));
        vector_32.m128_i32[0] = value_132;
        vector_32.m128_i32[1] = value_132;
        vector_32.m128_i32[2] = value_132;
        vector_32.m128_i32[3] = value_132;
        vector_35 = v_mulps(vector_31, v_fmadd213ps(vector_33, vector_20, v_mulps(vector_34, vector_32)));
        vector_33.m128_i32[0] = vector_27.m128_i32[0];
        vector_33.m128_i32[1] = vector_27.m128_i32[0];
        vector_33.m128_i32[2] = vector_27.m128_i32[0];
        vector_33.m128_i32[3] = vector_27.m128_i32[0];
        vector_36 = v_mulps(vector_33, vector_35);
        LOW32(wide_2) = vector_36.m128_i32[1];
        *(uint64 *)((char *)&wide_2 + 4) = JOIN64(vector_36.m128_u32[3], vector_36.m128_u32[1]);
        HIGH32(wide_2) = vector_36.m128_i32[3];
        vector_75 = vector_36;
        current_pressed_pad_buttons_3 = wide_2;
        amount_9 = *(float *)&menu_options_int_2f1ec8;
        amount_10 = vector_27.m128_f32[0] *
                    (float)(vector_31.m128_f32[0] * (float)((float)(*(float *)&value_129 * (*(uint64 *)GAME_DC26988)) + (float)value_95));
        vector_78.m128_f32[0] = (float)(vector_36.m128_f32[0] * vector_36.m128_f32[0]) +
                                (float)(*(float *)&current_pressed_pad_buttons_3 * *(float *)&current_pressed_pad_buttons_3);
        amount_11 = sqrtf((float)(amount_10 * amount_10) + vector_78.m128_f32[0]);
        current_scenario_start_position = scenario_start_position;
        if (amount_11 > 0.001) {
            vector_37.m128_f32[0] = (float)(0.60000002 / amount_11) + 1.0;
            vector_37.m128_f32[1] = vector_37.m128_f32[0];
            vector_37.m128_f32[2] = vector_37.m128_f32[0];
            vector_37.m128_f32[3] = vector_37.m128_f32[0];
            *(uint64 *)current_menu_saved_position_one =
                v_fmadd213ps(vector_37, vector_36, (Vec128)(uint64)scenario_start_position).m128_u64[0];
            *(float *)&current_menu_saved_position_one[8] = (float)(amount_10 * vector_37.m128_f32[0]) + *(float *)&menu_options_int_2f1ec8;
            *(float *)&wide_24 = amount_10;
            cast_ray_2 =
                cast_ray((int)&scenario_start_position, (int)current_menu_saved_position_one, 19, (int)&model_hash_5, (int)&vector_77, 0);
            amount_9 = *(float *)&menu_options_int_2f1ec8;
            if (!cast_ray_2) {
                amount_9 = *(float *)&wide_24 + *(float *)&menu_options_int_2f1ec8;
                scenario_start_position = v_addps(vector_75, (Vec128)(uint64)scenario_start_position).m128_u64[0];
                *(float *)&menu_options_int_2f1ec8 = *(float *)&wide_24 + *(float *)&menu_options_int_2f1ec8;
            }
            if (*(float *)&wide_24 < 0.0 && (uint32)idle_scenario_frame_count >= 0xB) {
                ground_height = get_ground_height_at((int64)&vector_76, AS_DOUBLE((uint64)(uint32)scenario_start_position),
                                                     AS_DOUBLE((uint64)HIGH32(scenario_start_position)), amount_9 + 0.5);
                amount_9 = *(float *)&menu_options_int_2f1ec8;
                if (ground_height) {
                    if ((float)(*(float *)&menu_options_int_2f1ec8 - vector_76.m256_f32[0]) < 1.3) {
                        end_scenario_on_ped();
                        goto LABEL_460;
                    }
                }
            }
            current_scenario_start_position = scenario_start_position;
        }
        *(Vec128 *)current_menu_saved_position_one = model_hash_5;
        *(uint128 *)&current_menu_saved_position_one[32] = 1u;
        *(uint128 *)&current_menu_saved_position_one[48] = 0u;
        *(uint64 *)&current_menu_saved_position_one[16] = current_scenario_start_position;
        *(uint64 *)&current_menu_saved_position_one[24] = LOW32(amount_9);
        call_native_guarded(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, current_menu_saved_position_one, 8u, &vector_74);
        if (vector_78.m128_f32[0] <= (float)(vector_82.m128_f32[0] * (float)((float)(*(float *)vector_79.m128i_i32 *
                                                                                     (float)(*(float *)vector_79.m128i_i32 * 0.0625)) *
                                                                             vector_82.m128_f32[0]))) {
            LOW32(atan2_approx_3) = menu_options_int_2f1ecc;
        } else {
            atan2_approx_3 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(vector_75.m128_u64[0] ^ wide_26)),
                                                     AS(vec_f4, *(float *)&current_pressed_pad_buttons_3)));
            menu_options_int_2f1ecc = LOW32(atan2_approx_3);
        }
        if (*(float *)&atan2_approx_3 < 100000000.0) {
            *(Vec128 *)job_entity_2.m256_f32 = model_hash_5;
            *(uint64 *)&job_entity_2.m256_f32[4] = LOW32(atan2_approx_3);
            call_native_guarded(NATIVE_SET_ENTITY_HEADING, &job_entity_2, 3u, &vector_74);
        }
    LABEL_460:
        value_100 = vector_83.m128_i32[0];
        LOW32(pointer_4) = vector_81.m128_i32[0];
        if (!(uint64)vehicle_ped_is_using_2 && !is_scenario_on_ped_active && (ped_limit_option_count > 0 || menu_options_int_2f4950) &&
            (call_native_int(GAME_6C393B0, (int128 *)&model_hash_5, 2, 0, 0, 0) & 1) != 0) {
            if (ped_limit_option_count > 0) {
                *(Vec128 *)job_entity_2.m256_f32 = model_hash_5;
                *(uint64 *)&job_entity_2.m256_f32[4] = 0;
                vector_74 = AS(Vec128, 0u);
                *(uint128 *)buffer_2 = 0u;
                call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &job_entity_2, 3u, &vector_74);
                vector_2.m128_i32[0] = vector_74.m128_i32[1];
                vector_2.m128_i32[1] = vector_74.m128_i32[1];
                vector_2.m128_i32[2] = (uint128)vector_74.m128_u64[0] >> 96;
                vector_2.m128_i32[3] = vector_2.m128_i32[2];
                vector_79 = (Vec128)vector_74.m128_u64[0];
                vector_3 = vector_2;
                amount_3 = sqrtf(
                    (float)(vector_74.m128_f32[2] * vector_74.m128_f32[2]) +
                    (float)((float)(vector_74.m128_f32[0] * vector_74.m128_f32[0]) + (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0])));
                vector_3.m128_f32[0] = amount_3;
                if (amount_3 >= 0.5) {
                    vector_4 = vector_1;
                    vector_75 = vector_2;
                    vector_82.m128_i32[0] = vector_74.m128_i32[2];
                    *(uint64 *)&job_entity_2.m256_f32[4] = 1;
                    vector_4.m128_f32[0] = (float)ped_limit_option_count * data_2438b8[is_frame_rate_high == 0];
                    vector_5 = vector_3;
                    vector_5.m128_f32[0] = amount_3 * vector_4.m128_f32[0];
                    vector_6 = (Vec128)0x3F800000u;
                    vector_6.m128_f32[0] = 1.0 / amount_3;
                    vector_78 = v_blendvps(vector_4, vector_6, v_cmpltss((Vec128)0x3F800000u, vector_5));
                    call_native_guarded(NATIVE_GET_ENTITY_COORDS, &job_entity_2, 3u, &vector_74);
                    vector_4.m128_i32[0] = 1069547520;
                    vector_4.m128_i32[1] = 1069547520;
                    vector_4.m128_i32[2] = 1069547520;
                    vector_4.m128_i32[3] = 1069547520;
                    *(Vec128 *)vector_77.m256_f32 = vector_74;
                    wide_26 = vector_74.m128_u64[0];
                    vector_6.m128_i32[0] = vector_78.m128_i32[0];
                    vector_6.m128_i32[1] = vector_78.m128_i32[0];
                    vector_6.m128_i32[2] = vector_78.m128_i32[0];
                    vector_6.m128_i32[3] = vector_78.m128_i32[0];
                    *(uint64 *)model_hash_4.m256_f32 =
                        v_fmadd213ps(vector_4, v_mulps(vector_6, (Vec128)vector_79), (Vec128)vector_74.m128_u64[0]).m128_u64[0];
                    vector_82.m128_f32[0] = (float)(vector_78.m128_f32[0] * vector_82.m128_f32[0]) + vector_74.m128_f32[2];
                    LOW32(model_hash_4.m256_f32[2]) = vector_82.m128_i32[0];
                    if (!(uint32)cast_ray((int)&vector_77, (int)&model_hash_4, 19, (int)&model_hash_5, (int)&vector_76, 0)) {
                        *(Vec128 *)current_menu_saved_position_one = model_hash_5;
                        *(uint128 *)&current_menu_saved_position_one[32] = 1u;
                        *(uint128 *)&current_menu_saved_position_one[48] = 0u;
                        *(float *)&current_menu_saved_position_one[16] =
                            (float)(vector_78.m128_f32[0] * *(float *)vector_79.m128i_i32) + *(float *)&wide_26;
                        *(float *)&current_menu_saved_position_one[20] =
                            (float)(vector_78.m128_f32[0] * vector_75.m128_f32[0]) + *((float *)&wide_26 + 1);
                        *(uint64 *)&current_menu_saved_position_one[24] = vector_82.m128_u32[0];
                        call_native_guarded(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, current_menu_saved_position_one, 8u, &vector_74);
                    }
                }
            }
            if (menu_options_int_2f4950) {
                vector_82 = (Vec128)(uint64)wide_27;
                *(uint64 *)job_entity_2.m256_f32 = wide_27;
                vector_79.m128i_i32[0] = DWORD2(wide_27);
                job_entity_2.m256_f32[2] = *((float *)&wide_27 + 2) + -1.2;
                if (!(uint32)cast_ray((int)&wide_27, (int)&job_entity_2, 1, (int)&model_hash_5, (int)&vector_74, 0)) {
                    *(Vec128 *)current_menu_saved_position_one = model_hash_5;
                    *(uint128 *)&current_menu_saved_position_one[32] = 1u;
                    *(uint128 *)&current_menu_saved_position_one[48] = 0u;
                    *(float *)&value_101 = *(float *)vector_79.m128i_i32 - menu_options_data_242fa0[is_frame_rate_high == 0];
                    *(uint64 *)&current_menu_saved_position_one[16] = vector_82.m128_u64[0];
                    *(uint64 *)&current_menu_saved_position_one[24] = value_101;
                    call_native_no_result_buffer(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, current_menu_saved_position_one, 8);
                }
            }
        }
        if (((is_ped_option_applied != 0) & (uint8)value_301 & (value_100 == 0)) == 1 &&
            (uint8)pointer_4 & 1 | ((menu_options_byte_2f4cd0 & 1) == 0) &&
            (call_native_int(NATIVE_IS_ENTITY_ON_FIRE, (int128 *)&model_hash_5, 2, 0, 0, 0) & 1) == 0 &&
            (call_native_int(NATIVE_IS_ENTITY_IN_WATER, (int128 *)&model_hash_5, 2, 0, 0, 0) & 1) == 0) {
            vector_74 = model_hash_5;
            *(uint64 *)buffer_2 = 1065353216;
            *(uint128 *)&buffer_2[8] = 0u;
            call_native_no_result_buffer(NATIVE_START_ENTITY_FIRE, &vector_74, 5);
            menu_options_byte_2f4cd0 = 1;
            menu_last_ped = (int128)AS(long, model_hash_5);
        }
        if (ped_option_applied_value != menu_options_int_2f4d98 || ped_option_applied_value && menu_frame_counter % 0x3Cu == 7) {
            if (ped_option_applied_value) {
                call_native_int(GAME_6C464E0, (int128 *)&model_hash_5, 3, AS_UINT32((float)ped_option_applied_value * 0.4975), 0, 0);
                value_102 = GAME_6C46390;
                value_103 = 1065353216;
                value_104 = 3;
            } else {
                value_104 = 2;
                value_102 = GAME_6C3C380;
                value_103 = 0;
            }
            call_native_int(value_102, (int128 *)&model_hash_5, value_104, value_103, 0, 0);
            menu_options_int_2f4d98 = ped_option_applied_value;
        }
        if (is_wound_healing_blocked && menu_frame_counter % 0x1Eu == 11) {
            call_native_int(NATIVE_CLEAR_PED_BLOOD_DAMAGE, (int128 *)&model_hash_5, 2, 0, 0, 0);
            call_native_int(NATIVE_CLEAR_PED_DAMAGE_DECAL_BY_ZONE, (int128 *)&model_hash_5, 4, 17, 0, 0);
            call_native_int(GAME_6C3C290, (int128 *)&model_hash_5, 2, 0, 0, 0);
        }
        if (!is_possession_blocked) {
            if (!menu_options_int_2f4da0)
                goto LABEL_510;
            goto LABEL_493;
        }
        if (menu_options_int_2f4da0) {
            if (!is_protection_detail_enabled) {
                if (are_handles_equal(&model_hash_5, &protected_guard_ped)) {
                    value_105 = is_frame_rate_high != 0;
                    goto LABEL_501;
                }
                value_106 = 1;
            LABEL_494:
                if (get_entity_from_handle(&protected_guard_ped) && (!is_protection_detail_enabled || protection_target_player <= 0 ||
                                                                     !are_handles_equal(&protected_guard_ped, &model_hash_5)))
                    call_native_int(NATIVE_RESET_ENTITY_ALPHA, &protected_guard_ped, 2, 0, 0, 0);
                menu_options_int_2f4da0 = 0;
                LOW32(value_105) = 0;
                if (value_106) {
                    LOW8(value_105) = is_frame_rate_high != 0;
                LABEL_501:
                    value_107 = 5 * value_105 + 5;
                LABEL_502:
                    if (!(menu_frame_counter % value_107)) {
                        if (((menu_frame_counter / value_107) & 1) != 0) {
                            value_108 = 4;
                            value_109 = NATIVE_SET_ENTITY_ALPHA;
                        } else {
                            value_108 = 2;
                            value_109 = NATIVE_RESET_ENTITY_ALPHA;
                        }
                        call_native_int(value_109, (int128 *)&model_hash_5, value_108, 0, 0, 0);
                        menu_options_int_2f4da0 = 1;
                        protected_guard_ped = (int128)AS(long, model_hash_5);
                    }
                }
                goto LABEL_510;
            }
        LABEL_493:
            value_106 = 0;
            goto LABEL_494;
        }
        value_110 = 0;
        if (!is_protection_detail_enabled) {
            LOW8(value_110) = is_frame_rate_high != 0;
            value_107 = 5 * value_110 + 5;
            goto LABEL_502;
        }
    LABEL_510:
        if (menu_options_int_2f4964 <= 0 || menu_options_int_2f4964 > 4) {
            if (menu_options_int_2f4db8[0]) {
                value_111 = 0;
                pointer_4 = (Vec256 *)menu_options_int_2f4db8;
                while (value_111 != 2) {
                    read_stat_value_native(value_111, 1, *(float *)&menu_options_int_2f4db8[value_111 + 2]);
                    ++value_111;
                }
                menu_options_int_2f4db8[0] = 0;
            }
        } else {
            if (!menu_options_int_2f4db8[0]) {
                for (n = 0; n != 2; menu_options_int_2f4db8[n++ + 2] = v_blendvps(vector_7, (Vec128)AS_UINT32(minf(stat_value_native, 1.0)),
                                                                                  v_cmpless((Vec128)0, (Vec128)LOW32(stat_value_native)))
                                                                           .m128_u32[0]) {
                    stat_value_native = read_stat_value_native(n, 0, 0.0);
                    vector_7.m128_i32[0] = 1065353216;
                    vector_7.m128_i32[1] = 1065353216;
                    vector_7.m128_i32[2] = 1065353216;
                    vector_7.m128_i32[3] = 1065353216;
                }
                if (!menu_options_int_2f4db8[0])
                    goto LABEL_524;
            }
            if (menu_options_int_2f4dbc != menu_options_int_2f4964 || menu_frame_counter % 0x3Cu == 21) {
            LABEL_524:
                for (ii = 0; ii != 2; ++ii)
                    read_stat_value_native(ii, 1, (float)(menu_options_int_2f4964 - 1) * 0.25);
            }
            menu_options_int_2f4db8[0] = 1;
            menu_options_int_2f4dbc = menu_options_int_2f4964;
        }
        if (menu_frame_counter % 0xFu == 4) {
            if (!menu_options_int_2f4960) {
                menu_options_int_2cb5f0 = -1;
                goto LABEL_534;
            }
            pointer_4 = (Vec256 *)&model_hash_5;
            value_112 = 2;
            ped_health_state = call_native_int(NATIVE_GET_PED_HEALTH_STATE, (int128 *)&model_hash_5, 2, 0, 0, 0);
            model_hash_2 = get_model_hash_by_handle(&model_hash_5);
            if (ped_health_state >= 5) {
                if (menu_options_int_2cb5f0 >= 0) {
                    menu_options_int_2f4de0 = 0;
                    menu_options_byte_2f4ddc = 1;
                }
                goto LABEL_536;
            }
            if (menu_options_byte_2f4ddc == 1) {
                value_116 = menu_options_int_2cb5f0;
                LOW32(pointer_4) = menu_options_int_2f4de0;
                if (model_hash_2 != *(uint64 *)(local_player_slot_table + 12LL * menu_options_int_2cb5f0) && menu_options_int_2f4de0 < 10) {
                    if (!(uint32)take_button_press(16)) {
                        if (!ped_health_state && !game_blocking_state_flags &&
                            !(pending_character_swap_steps | (uint32)model_change_stage)) {
                            value_117 = 120;
                            if (!is_frame_rate_high)
                                value_117 = 60;
                            if (menu_frame_counter - menu_options_int_2f4df0 >= value_117) {
                                LOW32(pointer_4) = (uint32)pointer_4 + 1;
                                pending_outfit_menu_action = value_116;
                                pending_character_swap_steps = 2;
                                menu_options_int_2f4de0 = (int)pointer_4;
                                menu_options_int_2f4df0 = menu_frame_counter;
                            }
                        }
                        goto LABEL_536;
                    }
                LABEL_535:
                    menu_options_byte_2f4ddc = 0;
                    goto LABEL_536;
                }
            LABEL_534:
                menu_options_long_2f4de8 = 0;
                goto LABEL_535;
            }
            if (model_hash_2 != menu_options_long_2f4de8) {
                menu_options_int_2cb5f0 = -1;
                menu_options_long_2f4de8 = model_hash_2;
                if (model_hash_2) {
                    for (jj = 24; jj != 29904; jj += 12) {
                        if (AT(uint64, local_player_slot_table, jj) == model_hash_2) {
                            menu_options_int_2cb5f0 = value_112;
                            break;
                        }
                        ++value_112;
                    }
                }
            }
        }
    LABEL_536:
        if ((game_blocking_state_flags & 4) == 0)
            update_wound_healing(&model_hash_5);
        value_113 = menu_options_int_2f4974;
        if (menu_options_int_2f4974 && (!is_frame_rate_high || (menu_frame_counter & 1) == 0)) {
            ++menu_options_int_2f4974;
            if (value_113 < 47) {
                value_114 = value_113 - 1;
                if ((value_114 & 3) == 0 || value_114 == 45) {
                    vector_83.m128_u64[0] = read_game_global_pointer(GAME_E0DBCB0);
                    memset(&job_entity_2, 0, sizeof(job_entity_2));
                    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &job_entity_2);
                    entity_11 = get_entity_from_handle(&job_entity_2);
                    if (value_114 == 45)
                        value_115 = 1050253722;
                    else
                        value_115 = 0;
                    LOW32(wide_24) = value_115;
                    if (value_114 == 45 || value_114 == 0) {
                        vector_82.m128_i32[0] = DWORD1(wide_27);
                        vector_81.m128_i32[0] = wide_27;
                        value_118 = 10;
                        vector_8.m128_i32[0] = 0x7FFFFFFF;
                        vector_8.m128_i32[1] = 0x7FFFFFFF;
                        vector_8.m128_i32[2] = 0x7FFFFFFF;
                        vector_8.m128_i32[3] = 0x7FFFFFFF;
                        vehicle_seat_occupant_3 = 0;
                        vector_79.m128i_i32[0] = DWORD2(wide_27);
                        vector_78 = vector_8;
                        while (vehicle_seat_occupant_3 <= 0x257 && value_118) {
                            ped_5 = get_ped_by_pool_index(vehicle_seat_occupant_3);
                            if ((uint32)is_ped_a_free_target(ped_5, vector_83.m128_i64[0], entity_11)) {
                                get_entity_coords_2d(ped_5, (float *)current_menu_saved_position_one);
                                if ((float)((float)((float)(*(float *)current_menu_saved_position_one - vector_81.m128_f32[0]) *
                                                    (float)(*(float *)current_menu_saved_position_one - vector_81.m128_f32[0])) +
                                            (float)((float)(*(float *)&current_menu_saved_position_one[4] - vector_82.m128_f32[0]) *
                                                    (float)(*(float *)&current_menu_saved_position_one[4] - vector_82.m128_f32[0]))) <=
                                        225.0 &&
                                    AS_FLOAT(AS_UINT32(AT(float, ped_5, 120) - *(float *)vector_79.m128i_i32) & vector_78.m128_i32[0]) <=
                                        10.0) {
                                    LOW32(current_pressed_pad_buttons_3) = AT(uint32, ped_5, 120);
                                    vector_75.m128_i32[0] = *(uint32 *)&current_menu_saved_position_one[4];
                                    LOW32(wide_26) = *(uint32 *)current_menu_saved_position_one;
                                    get_entity_script_handle(ped_5, &wide_25);
                                    get_ped_vehicle(&wide_25, &vector_77);
                                    if (*(uint128 *)vector_77.m256_f32 == 0) {
                                        add_explosion_at_position(*(float *)&wide_26 + 0.60000002, vector_75.m128_f32[0],
                                                                  *(float *)&current_pressed_pad_buttons_3 + -1.0, *(float *)&wide_24);
                                        --value_118;
                                    }
                                }
                            }
                            ++vehicle_seat_occupant_3;
                        }
                    }
                    value_119 = value_114 == 45;
                    collect_nearby_portal_entities_2 =
                        collect_nearby_portal_entities((float *)&wide_27, current_menu_saved_position_one, 12, 400.0);
                    value_120 = 0;
                    pointer_4 = &vector_76;
                    value_121 = collect_nearby_portal_entities_2 & (uint32) ~(collect_nearby_portal_entities_2 >> 31);
                    vector_83.m128_i32[0] = menu_options_data_242690[value_119];
                    while (value_121 != value_120) {
                        get_entity_script_handle(*(uint64 *)&current_menu_saved_position_one[8 * value_120], &model_hash_4);
                        call_native_guarded(NATIVE_ACTIVATE_PHYSICS, &model_hash_4, 2u, &vector_76);
                        *(uint64 *)&model_hash_4.m256_f32[4] = 0;
                        *(uint64 *)&model_hash_4.m256_f32[6] = vector_83.m128_u32[0];
                        call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &model_hash_4, 4u, &vector_76);
                        ++value_120;
                    }
                    value_99 = 2;
                }
            } else {
                menu_options_int_2f4974 = 0;
            }
        }
        if ((uint64)vehicle_ped_is_using_2 != 0 || menu_options_int_2f4978 == 0) {
            menu_options_int_2f49a0 = 0;
            menu_options_int_2f49a4 = 0;
            goto LABEL_601;
        }
        if (!is_frame_rate_high || (menu_frame_counter & 1) == 0) {
            value_122 = menu_options_int_2f49a0;
            if (!menu_options_int_2f49a0 || (--menu_options_int_2f49a0, value_122 == 1)) {
                model_hash_4.m256_f32[0] = 0.0;
                vector_82.m128_i32[0] = menu_options_int_2f49a4;
                *(float *)&wide_26 = *((float *)&wide_27 + 2) + 2.0;
                vector_81 = (Vec128)(uint64)wide_27;
                if (menu_options_int_2f49a4) {
                    value_123 = 61;
                    goto LABEL_586;
                }
                LOW32(amount_7) = DWORD1(wide_27);
                HIGH32(amount_7) = DWORD1(wide_27);
                if ((uint32)get_ground_height_at(&model_hash_4, *(double *)&wide_27, amount_7, *((float *)&wide_27 + 2) + 1.0)) {
                    value_123 = 0;
                    if (*(float *)&wide_26 > (float)(model_hash_4.m256_f32[0] + 3.0))
                        *(float *)&wide_26 = model_hash_4.m256_f32[0] + 3.0;
                LABEL_586:
                    menu_options_int_2f49a0 = value_123;
                    LOW8(pointer_4) = vector_82.m128_i32[0] == 0;
                    menu_options_int_2f49a4 = 0;
                    collect_nearby_portal_entities_3 =
                        collect_nearby_portal_entities((float *)&wide_27, current_menu_saved_position_one, 8, 625.0);
                    vector_9 = (Vec128)(uint32)pointer_4;
                    value_124 = 0;
                    pointer_5 = &vector_76;
                    current_pressed_pad_buttons_2 = collect_nearby_portal_entities_3 & (uint32) ~(collect_nearby_portal_entities_3 >> 31);
                    *(uint64 *)&current_pressed_pad_buttons_3 = current_pressed_pad_buttons_2;
                    vector_79 = v_pslld(v_pshufd(v_pbroadcastb(vector_9), 232), 31);
                    while (current_pressed_pad_buttons_2 != value_124) {
                        value_125 = *(uint64 *)&current_menu_saved_position_one[8 * value_124];
                        vector_83.m128_i32[0] = AT(uint32, value_125, 120);
                        get_entity_coords_2d(value_125, pointer_5->m256_f32);
                        vector_10 = v_subps((Vec128) * (uint64 *)vector_76.m256_f32, vector_81);
                        *(float *)&value_126 = sqrtf((float)(vector_10.m128_f32[0] * vector_10.m128_f32[0]) +
                                                     AS_FLOAT(v_mulps(vector_10, vector_10).m128_i32[1]));
                        if (*(float *)&value_126 >= 3.0) {
                            vector_11.m128_i32[0] = value_126;
                            vector_11.m128_i32[1] = value_126;
                            vector_11.m128_i32[2] = value_126;
                            vector_11.m128_i32[3] = value_126;
                            vector_12 = v_divps(vector_10, vector_11);
                            amount_4 = 8.0 - *(float *)&value_126;
                            vector_13 = v_mulps(v_shufps(vector_12, vector_12, 225), (Vec128)menu_options_block_2415e0);
                            amount_5 = vector_82.m128_i32[0] ? 6.0
                                                             : (float)(*(float *)&wide_26 - vector_83.m128_f32[0]) +
                                                                   (float)(*(float *)&wide_26 - vector_83.m128_f32[0]);
                            vector_14.m128_i32[0] = 1106247680;
                            vector_14.m128_i32[1] = 1106247680;
                            vector_14.m128_i32[2] = 1106247680;
                            vector_14.m128_i32[3] = 1106247680;
                            vector_15.m128_f32[1] = amount_4 * 1.5;
                            vector_15.m128_f32[2] = amount_4 * 1.5;
                            vector_15.m128_f32[3] = amount_4 * 1.5;
                            vector_15.m128_f32[0] = (float)(8.0 - *(float *)&value_126) * 1.5;
                            vector_16 =
                                v_blendvps(v_mulps(vector_12, vector_14), v_fmadd213ps(vector_15, vector_12, vector_13), (Vec128)vector_79);
                            amount_6 = sqrtf((float)(amount_5 * amount_5) + (float)((float)(vector_16.m128_f32[0] * vector_16.m128_f32[0]) +
                                                                                    AS_FLOAT(v_mulps(vector_16, vector_16).m128_i32[1])));
                            if (amount_6 < 100.0) {
                                pointer_6 = pointer_5;
                                vector_83 = vector_16;
                                vector_17 = (Vec128)0x41700000u;
                                vector_17.m128_f32[0] = 15.0 / amount_6;
                                LOW8(pointer_5) = vector_82.m128_i32[0] == 0 && amount_6 > 15.0;
                                vector_75 = vector_17;
                                if ((uint8)pointer_5)
                                    amount_5 = amount_5 * (float)(15.0 / amount_6);
                                vector_78.m128_f32[0] = amount_5;
                                get_entity_script_handle(value_125, &job_entity_2);
                                call_native_guarded(NATIVE_ACTIVATE_PHYSICS, &job_entity_2, 2u, &vector_77);
                                vector_18.m128_i32[0] = vector_75.m128_i32[0];
                                vector_18.m128_i32[1] = vector_75.m128_i32[0];
                                vector_18.m128_i32[2] = vector_75.m128_i32[0];
                                vector_18.m128_i32[3] = vector_75.m128_i32[0];
                                *(uint64 *)&job_entity_2.m256_f32[4] =
                                    v_blendvps(vector_83, v_mulps(vector_83, vector_18),
                                               (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)pointer_5), 31))
                                        .m128_u64[0];
                                *(uint64 *)&job_entity_2.m256_f32[6] = vector_78.m128_u32[0];
                                call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &job_entity_2, 4u, &vector_77);
                                pointer_5 = pointer_6;
                                current_pressed_pad_buttons_2 = current_pressed_pad_buttons_3;
                            }
                        }
                        ++value_124;
                    }
                }
                value_99 = 2;
            }
        }
    LABEL_601:
        current_is_outfit_restore_pending = is_outfit_restore_pending;
        if (is_outfit_restore_pending && (uint32)kept_look_state) {
            if (!is_outfit_change_busy())
                menu_options_int_2f497c = 0;
            current_is_outfit_restore_pending = is_outfit_restore_pending;
        }
        if (current_is_outfit_restore_pending && !are_handles_equal(&model_hash_5, &outfit_changed_ped))
            menu_options_int_2f497c = 0;
        value_127 = menu_options_int_2f497c > 0 && menu_options_int_2f497c < 4;
        if (value_127 || current_is_outfit_restore_pending == 0) {
        LABEL_615:
            if (!value_127 || is_outfit_change_busy())
                goto LABEL_657;
            if (is_outfit_restore_pending) {
                value_128 = 60;
                if (!is_frame_rate_high)
                    value_128 = 30;
                if (menu_frame_counter - menu_options_int_2f4998 < (uint32)(uint8)aP0[menu_options_int_2f497c + 4] * value_128)
                    goto LABEL_657;
            } else if (!(uint32)save_player_outfit_slot(0x1Eu)) {
                menu_options_int_2f497c = 0;
                text_15 = translate_text("The current look could not be stored");
                show_refusal_message(text_15);
                goto LABEL_657;
            }
            is_outfit_restore_pending = 1;
            outfit_changed_ped = (int128)AS(long, model_hash_5);
            stored_look_check_frames = 0;
            LOW32(kept_look_state) = 1;
            outfit_request_countdown = 0xFFFFFFFE00000002LL;
            menu_options_int_2f4998 = menu_frame_counter;
            goto LABEL_657;
        }
        if (!is_outfit_change_busy()) {
            restore_previous_look();
            goto LABEL_615;
        }
    LABEL_657:
        pointer_7 = &menu_options_data_2f4a08;
        for (kk = -2; kk; ++kk) {
            if (get_entity_from_handle(pointer_7 - 8) && !are_handles_equal(pointer_7, &model_hash_5))
                delete_preview_object(kk + 4);
            pointer_7 += 2;
        }
        if (!menu_options_int_2f4958) {
            value_99 = 0;
            if (menu_options_int_2f495c > 0 && menu_options_int_2f495c <= 2)
                value_99 = menu_options_int_2f495c;
        }
        *(uint64 *)vector_76.m256_f32 = 0;
        LOW32(wide_25) = 0;
        value_133 = 0;
        *(uint64 *)model_hash_4.m256_f32 = 0x3F80000000000000LL;
        while (value_133 != 2) {
            LOW32(vector_77.m256_f32[value_133]) = ensure_portal_object(value_133, value_99 != 0, &wide_27);
            ++value_133;
        }
        if (value_99) {
            LOW32(wide_26) = DWORD2(wide_27);
            vector_79.m128i_i32[0] = DWORD1(wide_27);
            vector_82.m128_i32[0] = wide_27;
            ground_height_2 = get_ground_height_at((int64)&wide_25, AS_DOUBLE((uint64)(uint32)wide_27), AS_DOUBLE((uint64)DWORD1(wide_27)),
                                                   *((float *)&wide_27 + 2) + 1.0);
            vector_78.m128_f32[0] = *(float *)&wide_26 + -1.0;
            if (value_99 != (uint8)menu_options_byte_2cb5db) {
                menu_options_byte_2cb5db = value_99;
                portal_base_height = vector_78.m128_i32[0];
            }
            if (value_99 == 1) {
                if (ground_height_2 == 1) {
                    current_portal_base_height = wide_25;
                    portal_base_height = wide_25;
                    goto LABEL_842;
                }
                current_portal_base_height = portal_base_height;
                value_141 = 0;
            LABEL_843:
                vector_75.m128_f32[0] = *(float *)&current_portal_base_height + -0.40000001;
                value_175 = value_141 & (vector_78.m128_f32[0] > (float)(*(float *)&current_portal_base_height + -0.40000001));
                *(Vec128 *)job_entity_2.m256_f32 = model_hash_5;
                *(uint64 *)&job_entity_2.m256_f32[4] = 0;
                memset(current_menu_saved_position_one, 0, 32);
                call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &job_entity_2, 3u, current_menu_saved_position_one);
                amount_20 = sqrtf((float)(*(float *)current_menu_saved_position_one * *(float *)current_menu_saved_position_one) +
                                  AS_FLOAT(v_mulps((Vec128) * (uint64 *)current_menu_saved_position_one,
                                                   (Vec128) * (uint64 *)current_menu_saved_position_one)
                                               .m128_i32[1]));
                vector_53.m128_f32[0] = amount_20;
                if (amount_20 <= 0.5 || amount_20 >= 100.0) {
                    get_player_facing_direction(&model_hash_4);
                    vector_54 = (Vec128) * (uint64 *)model_hash_4.m256_f32;
                } else {
                    vector_53.m128_f32[1] = amount_20;
                    vector_53.m128_f32[2] = amount_20;
                    vector_53.m128_f32[3] = amount_20;
                    vector_54 = v_divps((Vec128) * (uint64 *)current_menu_saved_position_one, vector_53);
                }
                amount_21 = *(float *)&portal_saved_direction;
                LOW32(wide_8) = 0x80000000;
                DWORD1(wide_8) = 0x80000000;
                DWORD2(wide_8) = 0x80000000;
                HIGH32(wide_8) = 0x80000000;
                amount_22 = *((float *)&portal_saved_direction + 1);
                vector_83 = vector_54;
                LOW32(wide_9) = vector_54.m128_i32[1];
                *(uint64 *)((char *)&wide_9 + 4) = JOIN64(vector_54.m128_u32[3], vector_54.m128_u32[1]);
                HIGH32(wide_9) = vector_54.m128_i32[3];
                LOW32(wide_10) = 0x7FFFFFFF;
                DWORD1(wide_10) = 0x7FFFFFFF;
                DWORD2(wide_10) = 0x7FFFFFFF;
                HIGH32(wide_10) = 0x7FFFFFFF;
                value_176 = 0;
                vehicle_ped_is_using_2 = wide_9;
                current_portal_saved_direction = (Vec128)(uint32)portal_saved_direction;
                current_portal_saved_direction.m128_f32[0] = *(float *)&portal_saved_direction + 0.60000002;
                vector_55 = (Vec128)HIGH32(portal_saved_direction);
                vector_55.m128_f32[0] = *((float *)&portal_saved_direction + 1) + 0.60000002;
                current_pressed_pad_buttons_3 = (uint32)portal_saved_direction ^ wide_8;
                wide_24 = HIGH32(portal_saved_direction) ^ wide_8;
                vector_81.m128_i32[0] = -1082130432;
                while (2) {
                    if (value_176 != 2) {
                        if (LOW32(vector_77.m256_f32[value_176])) {
                            if (*((uint8 *)&portal_placement_data + value_176 + 64)) {
                                amount_23 = *((float *)&portal_placement_data + value_176 + 6);
                                value_177 = *((uint32 *)&portal_placement_data + value_176 + 8);
                                amount_24 = vector_82.m128_f32[0] - *((float *)&portal_placement_data + value_176);
                                wide_12 = vector_79.m128i_u32[0];
                                *(float *)&wide_12 = *(float *)vector_79.m128i_i32 - *((float *)&portal_placement_data + value_176 + 2);
                                wide_11 = wide_12;
                                *(float *)&wide_11 = (float)(amount_24 * amount_23) + (float)(*(float *)&wide_12 * *(float *)&value_177);
                                *(float *)&wide_12 = (float)(*(float *)&value_177 * amount_24) - (float)(*(float *)&wide_12 * amount_23);
                                vector_1.m128_i32[1] = ((uint64)wide_11 & (uint64)wide_10) >> 32;
                                LOW32(vector_76.m256_f32[value_176]) =
                                    v_cmpltss((Vec128)(wide_11 & wide_10), current_portal_saved_direction).m128_u8[0] &
                                    v_cmpltss((Vec128)(wide_12 & wide_10), vector_55).m128_u8[0] & 1;
                                if (!(value_175 ^ 1 | (AS_FLOAT(wide_11 & 0x7FFFFFFF) >= amount_21)) &&
                                    AS_FLOAT(wide_12 & 0x7FFFFFFF) < amount_22) {
                                    vector_1.m128_i32[1] = HIGH32(value_177);
                                    vector_1.m128_f32[0] = (float)(amount_23 * vector_83.m128_f32[0]) +
                                                           (float)(*(float *)&value_177 * *(float *)&vehicle_ped_is_using_2);
                                    if (vector_1.m128_f32[0] > 0.0099999998) {
                                        amount_25 = amount_21 - *(float *)&wide_11;
                                        goto LABEL_857;
                                    }
                                    amount_26 = 1000000000.0;
                                    if (vector_1.m128_f32[0] < -0.0099999998) {
                                        amount_25 = *(float *)&current_pressed_pad_buttons_3 - *(float *)&wide_11;
                                    LABEL_857:
                                        amount_26 = amount_25 / vector_1.m128_f32[0];
                                    }
                                    amount_27 = (float)(*(float *)&value_177 * vector_83.m128_f32[0]) +
                                                (float)(AS_FLOAT(LOW32(amount_23) ^ 0x80000000) * *(float *)&vehicle_ped_is_using_2);
                                    if (amount_27 > 0.0099999998) {
                                        amount_28 = amount_22 - *(float *)&wide_12;
                                        goto LABEL_862;
                                    }
                                    amount_29 = 1000000000.0;
                                    if (amount_27 < -0.0099999998) {
                                        amount_28 = *(float *)&wide_24 - *(float *)&wide_12;
                                    LABEL_862:
                                        amount_29 = amount_28 / amount_27;
                                    }
                                    vector_80.m128_i32[0] = value_176;
                                    vector_81.m128_i32[0] = maxf(minf(amount_26, amount_29), vector_81.m128_f32[0]);
                                }
                            }
                        }
                        ++value_176;
                        continue;
                    }
                    break;
                }
                amount_30 = vector_83.m128_f32[0];
                current_preview_object_handles = preview_object_handles;
                value_178 = 0;
                *(float *)&wide_26 = *(float *)&wide_26 + 150.0;
                while (2) {
                    if (value_178 == 2)
                        goto LABEL_677;
                    if (!LOW32(vector_77.m256_f32[value_178]))
                        goto LABEL_891;
                    if (value_175) {
                        if (LOW32(vector_76.m256_f32[value_178])) {
                            if (fabs(*((float *)&portal_placement_data + value_178 + 4) - *(float *)&portal_base_height) > 0.0099999998) {
                                place_portal_beside_player(value_178, *((float *)&portal_placement_data + value_178),
                                                           *((float *)&portal_placement_data + value_178 + 2),
                                                           *((float *)&portal_placement_data + value_178 + 6),
                                                           *((float *)&portal_placement_data + value_178 + 8));
                                break;
                            }
                        LABEL_891:
                            ++value_178;
                            ++current_preview_object_handles;
                            continue;
                        }
                        if (vector_80.m128_i32[0] >= 0 && vector_81.m128_f32[0] > 3.0)
                            goto LABEL_891;
                        current_portal_saved_direction_2 = portal_saved_direction;
                        amount_32 = 0.0;
                        if (vector_80.m128_i32[0] >= 0)
                            amount_32 = *(float *)&portal_saved_direction;
                        amount_33 = (float)(amount_30 * amount_32) + vector_82.m128_f32[0];
                        amount_34 = (float)(*(float *)&vehicle_ped_is_using_2 * amount_32) + *(float *)vector_79.m128i_i32;
                        if (!*((uint8 *)&portal_placement_data + value_178 + 64) ||
                            (amount_35 = amount_34 - *((float *)&portal_placement_data + value_178 + 2),
                             (float)((float)((float)(amount_33 - *((float *)&portal_placement_data + value_178)) *
                                             (float)(amount_33 - *((float *)&portal_placement_data + value_178))) +
                                     (float)(amount_35 * amount_35)) > 0.25) ||
                            (float)((float)(amount_30 * *((float *)&portal_placement_data + value_178 + 6)) +
                                    (float)(*(float *)&vehicle_ped_is_using_2 * *((float *)&portal_placement_data + value_178 + 8))) <
                                0.99000001 ||
                            fabs(*((float *)&portal_placement_data + value_178 + 4) - *(float *)&portal_base_height) > 0.0099999998) {
                            place_portal_beside_player(value_178, amount_33, amount_34, amount_30, *(float *)&vehicle_ped_is_using_2);
                            current_portal_saved_direction_2 = portal_saved_direction;
                        }
                        if (vector_80.m128_i32[0] >= 0)
                            current_portal_saved_direction_2 = vector_81.m128_i32[0];
                        value_179 = vector_80.m128_i32[0];
                        vector_81.m128_i32[0] = current_portal_saved_direction_2;
                        if (vector_80.m128_i32[0] < 0)
                            value_179 = value_178;
                        vector_80.m128_i32[0] = value_179;
                    } else {
                        if (!*((uint8 *)&portal_placement_data + value_178 + 64) ||
                            LOW32(vector_76.m256_f32[value_178]) && vector_78.m128_f32[0] > vector_75.m128_f32[0])
                            goto LABEL_891;
                        amount_31 = *(float *)vector_79.m128i_i32;
                        *((uint8 *)&portal_placement_data + value_178 + 64) = 0;
                        set_entity_position(current_preview_object_handles, vector_82.m128_f32[0], amount_31,
                                            (float)(5.0 * (float)(int)value_178) + *(float *)&wide_26, 0.0);
                    }
                    break;
                }
                amount_30 = vector_83.m128_f32[0];
                goto LABEL_891;
            }
            if (is_menu_open) {
                current_portal_base_height = portal_base_height;
            } else {
                current_portal_base_height = portal_base_height;
                if (!(uint64)vehicle_ped_is_using_2 && !is_spooner_camera_active) {
                    amount_18 = 0.0;
                    amount_19 = 0.0;
                    if (_bittest(&pressed_pad_buttons, 0xBu))
                        amount_19 = menu_options_data_2445f0[is_frame_rate_high == 0];
                    if (_bittest(&pressed_pad_buttons, 0xAu))
                        amount_18 = menu_options_data_2445f0[is_frame_rate_high == 0];
                    *(float *)&current_portal_base_height = *(float *)&portal_base_height + (float)(amount_19 - amount_18);
                    portal_base_height = current_portal_base_height;
                    weapon_effect_flags |= 0xC00u;
                }
            }
            if (ground_height_2 == 2) {
                value_174 = wide_25;
                if (*(float *)&wide_25 > *(float *)&current_portal_base_height)
                    goto LABEL_841;
                if ((float)(*(float *)&current_portal_base_height + -1.0) > *(float *)&wide_25) {
                    value_141 = value_301;
                    value_174 = vector_78.m128_i32[0];
                    if ((float)(vector_78.m128_f32[0] - *(float *)&wide_25) >= 0.5)
                        goto LABEL_843;
                LABEL_841:
                    current_portal_base_height = value_174;
                    portal_base_height = value_174;
                }
            }
        LABEL_842:
            value_141 = value_301;
            goto LABEL_843;
        }
        menu_options_byte_2cb5db = 0;
    LABEL_677:
        value_134 = value_301;
        ensure_portal_object(2u, (uint8)value_301 & (menu_options_int_2f4958 != 0), &wide_27);
        ensure_portal_object(3u, value_134 & (int_2f4954 != 0), &wide_27);
        current_spooner_slot_cursor = spooner_slot_cursor;
        current_portal_object_slot_cursor = portal_object_slot_cursor;
        if (spooner_slot_cursor - portal_object_slot_cursor < 0) {
            current_portal_object_slot_cursor = spooner_slot_cursor;
            portal_object_slot_cursor = spooner_slot_cursor;
        }
        while (1) {
            current_portal_object_index = portal_object_index;
            if (!portal_object_index) {
                portal_object_slot_cursor = current_spooner_slot_cursor;
                goto LABEL_713;
            }
            if (current_spooner_slot_cursor == current_portal_object_slot_cursor ||
                (uint32)(current_spooner_slot_cursor - current_portal_object_slot_cursor) > 0x20)
                break;
            pointer_8 = (int128 *)(spawned_entity_handles + 16 * (current_portal_object_slot_cursor & 0x1Fu));
            entity_13 = get_entity_from_handle(pointer_8);
            if (entity_13) {
                current_portal_object_index_2 = portal_object_index;
                entity_14 = entity_13;
                if (get_model_hash_by_handle(pointer_8) == long_2f4a28) {
                    get_entity_coords_2d(entity_14, vector_77.m256_f32);
                    if ((float)((float)((float)(vector_77.m256_f32[0] - *(float *)&portal_object_position) *
                                        (float)(vector_77.m256_f32[0] - *(float *)&portal_object_position)) +
                                (float)((float)(vector_77.m256_f32[1] - *((float *)&portal_object_position + 1)) *
                                        (float)(vector_77.m256_f32[1] - *((float *)&portal_object_position + 1)))) < 9.0) {
                        portal_object_index = 0;
                        value_135 = *(uint64 *)pointer_8;
                        vector_83.m128_u64[0] = current_portal_object_index_2 - 1;
                        value_136 = current_portal_object_index_2 - 1;
                        *(uint64 *)&preview_object_handles[value_136] = value_135;
                        *((uint64 *)&preview_object_handles[value_136] + 1) = *((uint64 *)pointer_8 + 1);
                        add_to_spawned_list(pointer_8);
                        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, pointer_8, 3, (int)current_portal_object_index_2 < 3, 0, 0);
                        if ((int)current_portal_object_index_2 > 2) {
                            value_138 = vector_83.m128_i32[0];
                            value_139 = vector_83.m128_u32[0];
                            wide_3 = preview_object_handles[value_139];
                            *(Vec128 *)&current_menu_saved_position_one[16] = model_hash_5;
                            *(uint128 *)current_menu_saved_position_one = wide_3;
                            for (mm = 32; mm != 112; mm += 8)
                                *(uint64 *)&current_menu_saved_position_one[mm] = 0;
                            memset(&job_entity_2, 0, sizeof(job_entity_2));
                            entity_bone_index = -1;
                            value_140 = 0xBF80000000000000LL;
                            if (value_138 == 3) {
                                value_140 = 3196059648LL;
                                entity_bone_index =
                                    (int)call_native_int(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, (int128 *)&model_hash_5, 3, 725592405, 0, 0);
                            }
                            *(uint64 *)&current_menu_saved_position_one[32] = entity_bone_index;
                            *(uint32 *)&current_menu_saved_position_one[40] = 0;
                            *(uint64 *)&current_menu_saved_position_one[44] = value_140;
                            memset(&current_menu_saved_position_one[52], 0, 20);
                            value_299 = 2;
                            call_native_int(NATIVE_SET_ENTITY_COLLISION, &preview_object_handles[value_139], 5, 0, 1, 0);
                            call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, current_menu_saved_position_one, 0xEu, &job_entity_2);
                            preview_object_handles[value_139 + 4] = (int128)AS(long, model_hash_5);
                        } else {
                            call_native_int(NATIVE_SET_ENTITY_VISIBLE, pointer_8, 3, 0, 0, 0);
                            entity_15 = get_entity_from_handle(pointer_8);
                            value_137 = 0;
                            if (entity_15)
                                value_137 = AT(uint64, entity_15, 32);
                            is_valid = is_valid_pointer(value_137);
                            if (is_valid) {
                                vector_38 = (Vec128)AT(uint64, value_137, 48);
                                vector_39 = (Vec128)AT(uint64, value_137, 64);
                                vector_40 = v_subps(vector_39, vector_38);
                                if (vector_40.m128_f32[0] > 1.0 && vector_40.m128_f32[0] < 40.0 && vector_40.m128_f32[1] > 1.0 &&
                                    vector_40.m128_f32[1] < 40.0) {
                                    amount_12 = AT(float, value_137, 72);
                                    if (amount_12 > 0.1 && amount_12 < 10.0) {
                                        LOW8(is_valid) = vector_40.m128_f32[0] > vector_40.m128_f32[1];
                                        byte_2cb5da = vector_40.m128_f32[0] > vector_40.m128_f32[1];
                                        vector_41.m128_i32[0] = 1056964608;
                                        vector_41.m128_i32[1] = 1056964608;
                                        vector_41.m128_i32[2] = 1056964608;
                                        vector_41.m128_i32[3] = 1056964608;
                                        portal_saved_direction = v_mulps(v_blendvps(v_shufps(vector_40, vector_40, 225), vector_40,
                                                                                    (Vec128)v_pslld(v_pbroadcastb((Vec128)is_valid), 31)),
                                                                         vector_41)
                                                                     .m128_u64[0];
                                        int_2cb5c8 = LOW32(amount_12);
                                        portal_forward_vector = v_mulps(v_addps(vector_39, vector_38), vector_41).m128_u64[0];
                                    }
                                }
                            }
                            *((uint8 *)&portal_placement_data + vector_83.m128_u64[0] + 64) = 0;
                        }
                    }
                }
            }
            current_spooner_slot_cursor = spooner_slot_cursor;
            ++current_portal_object_slot_cursor;
        }
        portal_object_slot_cursor = current_spooner_slot_cursor;
        if ((uint32)++int_2f4a34 >= 0x385) {
            portal_object_index = 0;
            text_16 = translate_text("The object did not spawn");
            show_refusal_message(text_16);
            if (current_portal_object_index > 2) {
                pointer_9 = &int_2f4954;
                if (current_portal_object_index == 3)
                    pointer_9 = &menu_options_int_2f4958;
                *pointer_9 = 0;
            } else {
                menu_options_int_2f4958 = 0;
                menu_options_int_2f495c = 0;
            }
        }
    LABEL_713:
        memset(&model_hash_4, 0, sizeof(model_hash_4));
        if (menu_options_byte_2f4e0c & 1 | (menu_options_int_2f4a74 == 0)) {
            if (((uint8)menu_options_byte_2f4e0c & (menu_options_int_2f4a74 == 0)) == 1) {
                if (menu_options_int_2cae8c == 60)
                    menu_options_int_2cae8c = menu_options_int_2f4e10;
                if (menu_options_int_2cae90 == 40)
                    menu_options_int_2cae90 = menu_options_int_2f4e14;
                menu_options_byte_2f4e0c = 0;
            }
        } else {
            menu_options_byte_2f4e0c = 1;
            menu_options_int_2f4e10 = menu_options_int_2cae8c;
            menu_options_int_2f4e14 = menu_options_int_2cae90;
            menu_options_int_2cae8c = 60;
            menu_options_int_2cae90 = 40;
        }
        wide_4 = menu_options_block_2f4e34;
        vector_42.m256i_i32[0] = spawn_offset_value_a;
        vector_42.m256i_i32[1] = spawn_offset_value_a;
        vector_42.m256i_i32[2] = spawn_offset_value_a;
        vector_42.m256i_i32[3] = spawn_offset_value_a;
        vector_42.m256i_i32[4] = spawn_offset_value_a;
        vector_42.m256i_i32[5] = spawn_offset_value_a;
        vector_42.m256i_i32[6] = spawn_offset_value_a;
        vector_42.m256i_i32[7] = spawn_offset_value_a;
        DWORD1(wide_4) = menu_options_int_2f4e4c;
        *(uint128 *)vector_43.m256i_i8 = wide_4;
        vector_43.m256i_i64[2] = 0;
        vector_43.m256i_i64[3] = 0;
        vector_44 = v256_pblendd(vector_43, vector_42, 16);
        vector_42.m256i_i32[0] = is_weapon_effect_object_on;
        vector_42.m256i_i32[1] = is_weapon_effect_object_on;
        vector_42.m256i_i32[2] = is_weapon_effect_object_on;
        vector_42.m256i_i32[3] = is_weapon_effect_object_on;
        vector_42.m256i_i32[4] = is_weapon_effect_object_on;
        vector_42.m256i_i32[5] = is_weapon_effect_object_on;
        vector_42.m256i_i32[6] = is_weapon_effect_object_on;
        vector_42.m256i_i32[7] = is_weapon_effect_object_on;
        vector_45 = v256_pblendd(vector_44, vector_42, 32);
        vector_42.m256i_i32[0] = menu_options_int_2f4e98;
        vector_42.m256i_i32[1] = menu_options_int_2f4e98;
        vector_42.m256i_i32[2] = menu_options_int_2f4e98;
        vector_42.m256i_i32[3] = menu_options_int_2f4e98;
        vector_42.m256i_i32[4] = menu_options_int_2f4e98;
        vector_42.m256i_i32[5] = menu_options_int_2f4e98;
        vector_42.m256i_i32[6] = menu_options_int_2f4e98;
        vector_42.m256i_i32[7] = menu_options_int_2f4e98;
        vector_46 = v256_pblendd(vector_45, vector_42, 64);
        vector_42.m256i_i32[0] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[1] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[2] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[3] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[4] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[5] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[6] = menu_options_int_2f4ac8;
        vector_42.m256i_i32[7] = menu_options_int_2f4ac8;
        vector_47 = v256_pblendd(vector_46, vector_42, 128);
        *(uint64 *)&wide_5 = v_pshufd((Vec128)menu_options_block_2f4e50, 236).m128i_u64[0];
        *((uint64 *)&wide_5 + 1) = wide_5;
        *(uint128 *)vector_42.m256i_i8 = wide_5;
        vector_42.m256i_i64[2] = 0;
        vector_42.m256i_i64[3] = 0;
        vector_49 = v256_pblendd(vector_47, vector_42, 12);
        vector_48 = *(Vec128 *)vector_49.m256i_i8;
        value_142 = 0;
        value_143 = menu_options_int_2f4ab0 | menu_options_int_2f4ab4 | menu_options_int_2f4ab8 | menu_options_int_2f4abc |
                    menu_options_int_2f4aa0 | menu_options_int_2f4aa4 | menu_options_int_2f4aa8 | menu_options_int_2f4aac |
                    (v256_ptestz(vector_49, vector_49) == 0);
        while (value_142 != 64) {
            LOW32(value_144) = 1;
            if (!*(uint32 *)((char *)&menu_slot_active_values + value_142)) {
                LOW32(value_144) = 1;
                if (!*(uint64 *)(menu_entity_table_one + 4 * value_142)) {
                    LOW32(value_144) = 1;
                    if (!*(uint64 *)(menu_entity_table_one + 4 * value_142 + 8)) {
                        LOW32(value_144) = 1;
                        if (!*(uint64 *)(menu_entity_table_two + 4 * value_142))
                            value_144 = *(uint64 *)(menu_entity_table_two + 4 * value_142 + 8) != 0;
                    }
                }
            }
            value_143 |= value_144;
            value_142 += 4;
        }
        pointer_10 = &menu_options_data_2f4fd4;
        value_145 = 0;
        do {
            value_146 = value_145;
            if (value_145 == 8)
                break;
            has_free_script_handle_slots_2 = *pointer_10 == 0;
            ++value_145;
            pointer_10 += 24;
        } while (has_free_script_handle_slots_2);
        if (!((value_146 < 8 || menu_options_long_2f5080 != 0) | value_143)) {
            menu_options_int_2f4df4 = 0;
            LOW32(menu_options_long_2f4aec) = 0;
            goto LABEL_1169;
        }
        value_147 = 0;
        if ((uint32)get_current_or_last_vehicle(1, &vector_77)) {
            entity_16 = get_entity_from_handle(&vector_77);
            is_entity_excluded_from_effects_2 = is_entity_excluded_from_effects(entity_16);
            vector_82.m128_u64[0] = is_entity_excluded_from_effects_2;
        } else {
            LOW8(is_entity_excluded_from_effects_2) = 1;
            vector_82.m128_u64[0] = 0;
        }
        for (nn = 0; nn != 64; nn += 4) {
            value_148 = *(uint32 *)((char *)&menu_slot_active_values + nn) != 0;
            value_149 = nn != 20;
            value_150 = nn != 40;
            value_147 |= value_148 && value_149 && value_150;
        }
        if (!((value_147 == 0) | (uint8)is_entity_excluded_from_effects_2) && menu_options_long_2f4eb0 != *(uint128 *)vector_77.m256_f32) {
            text_17 = translate_text("Mission car: Vehicle rows skip it");
            set_game_text_translated(text_17);
            menu_options_long_2f4eb0 = *(uint128 *)vector_77.m256_f32;
        }
        value_151 = 0;
        value_152 = 0;
        value_153 = 0;
        while (2) {
            if (value_153 != 64) {
                current_menu_entity_table_one = menu_entity_table_one;
                current_menu_entity_table_two = menu_entity_table_two;
                value_154 = *(uint32 *)((char *)&menu_slot_active_values + value_153);
                value_155 = *(uint64 *)(menu_entity_table_one + 4 * value_153);
                if (!value_155 && !*(uint64 *)(menu_entity_table_one + 4 * value_153 + 8) ||
                    value_154 && *(uint128 *)(menu_entity_table_one + 4 * value_153) == *(uint128 *)vector_77.m256_f32)
                    goto LABEL_752;
                if (*(uint64 *)(menu_entity_table_two + 4 * value_153))
                    goto LABEL_754;
                if (!*(uint64 *)(menu_entity_table_two + 4 * value_153 + 8)) {
                    *(uint64 *)(menu_entity_table_two + 4 * value_153) = value_155;
                    vector_48.m128_u64[0] = 0;
                    *(uint64 *)(current_menu_entity_table_two + 4 * value_153 + 8) =
                        *(uint64 *)(current_menu_entity_table_one + 4 * value_153 + 8);
                    *(uint128 *)(current_menu_entity_table_one + 4 * value_153) = 0u;
                }
            LABEL_752:
                if (*(uint64 *)(current_menu_entity_table_two + 4 * value_153) ||
                    *(uint64 *)(current_menu_entity_table_two + 4 * value_153 + 8)) {
                LABEL_754:
                    vector_80.m128_i32[0] = value_154;
                    vector_81.m128_u64[0] = current_menu_entity_table_one;
                    value_156 = value_151;
                    vector_83.m128_u64[0] = value_152;
                    entity_17 = get_entity_from_handle((uint64 *)(current_menu_entity_table_two + value_152));
                    if ((uint32)is_entity_vehicle(entity_17)) {
                        value_151 = value_156;
                        apply_entity_option_toggle(value_156, current_menu_entity_table_two + value_152, 0);
                        value_152 = vector_83.m128_u64[0];
                        current_menu_entity_table_one = vector_81.m128_u64[0];
                        value_154 = vector_80.m128_i32[0];
                        goto LABEL_756;
                    }
                    value_152 = vector_83.m128_u64[0];
                    current_menu_entity_table_one = vector_81.m128_u64[0];
                    value_154 = vector_80.m128_i32[0];
                    has_free_script_handle_slots_2 = entity_17 == 0;
                    value_151 = value_156;
                    if (has_free_script_handle_slots_2) {
                    LABEL_756:
                        vector_48.m128_u64[0] = 0;
                        *(uint128 *)(current_menu_entity_table_two + 4 * value_153) = 0u;
                    }
                }
                value_157 = *(uint64 *)(current_menu_entity_table_one + 4 * value_153);
                value_158 = 1;
                if (!value_157)
                    value_158 = *(uint64 *)(current_menu_entity_table_one + 4 * value_153 + 8) != 0;
                value_159 = value_157 == *(uint64 *)vector_77.m256_f32 &&
                            *(uint64 *)(current_menu_entity_table_one + 4 * value_153 + 8) == *(uint64 *)&vector_77.m256_f32[2];
                if ((vector_82.m128_i8[0] & (value_154 != 0)) == 1) {
                    if (!value_158)
                        goto LABEL_770;
                    if (value_159) {
                        value_160 = 60;
                        if (!is_frame_rate_high)
                            value_160 = 30;
                        if (value_151 == menu_frame_counter % value_160 ||
                            value_154 != *(uint32 *)((char *)&menu_options_data_2f4ec0 + value_153)) {
                        LABEL_770:
                            apply_entity_option_toggle(value_151, &vector_77, value_154);
                            *(uint128 *)(current_menu_entity_table_one + 4 * value_153) = *(uint128 *)vector_77.m256_f32;
                            *(uint32 *)((char *)&menu_options_data_2f4ec0 + value_153) = value_154;
                        }
                    }
                }
                ++value_151;
                value_153 += 4;
                value_152 += 16LL;
                continue;
            }
            break;
        }
        if (!(uint32)get_player_position((int128 *)&model_hash_4, &value_289))
            goto LABEL_1169;
        *(uint64 *)&current_pressed_pad_buttons_3 = 0;
        current_3 = get_current_or_last_vehicle(0, &vector_76);
        if (current_3)
            vector_80.m128_u64[0] = get_entity_from_handle(&vector_76);
        else
            vector_80.m128_u64[0] = 0;
        if (!is_menu_open && !is_spooner_camera_active)
            *(uint64 *)&current_pressed_pad_buttons_3 = (uint32)pressed_pad_buttons;
        if (current_3)
            get_entity_speed((int128 *)&vector_76);
        else
            vector_48.m128_i32[0] = 0;
        amount_58 = 0.0;
        value_300 = 0;
        value_161 = vector_80.m128_u64[0];
        LOW32(wide_24) = vector_48.m128_i32[0];
        if (vector_80.m128_u64[0]) {
            get_entity_coords_2d(vector_80.m128_i64[0], (float *)&value_300);
            wide_6 = AT(uint32, value_161, 120);
            pointer_15 = (uint64 *)(value_161 + 64);
            vector_78.m128_u64[0] = value_161 + 80;
            pointer_14 = (uint32 *)(value_161 + 80);
            *(uint64 *)&wide_26 = value_161 + 96;
            amount_58 = *(float *)&wide_6;
            vector_82.m128_u64[0] = AT(uint64, value_161, 32);
        } else {
            pointer_14 = (uint32 *)(&loc_4F + 1);
            *(uint64 *)&wide_26 = 0;
            vector_78.m128_u64[0] = 0;
            pointer_15 = 0;
            vector_82.m128_u64[0] = 0;
        }
        value_162 = (current_pressed_pad_buttons_3 & 0x4100) == 16640;
        if (current_3 && menu_options_int_2f4aac && (current_pressed_pad_buttons_3 & 0x4100) == 0x4100 && !menu_options_int_2f4e00) {
            call_native_int(NATIVE_SET_VEHICLE_FORWARD_SPEED, (int128 *)&vector_76, 4, 0, 0, 0);
            menu_options_int_2f4df8 = menu_frame_counter;
        }
        menu_options_int_2f4e00 = value_162;
        if (current_3) {
            if (menu_options_int_2f4a88) {
                if ((uint8)(*(uint8 *)(vector_80.m128_u64[0] + 250) - 15) <= 0xFCu &&
                    (uint32)get_vehicle_kind(vector_80.m128_i64[0]) != 3) {
                    vector_83.m128_f32[0] = (float)menu_options_data_27d704[menu_options_int_2f4a88 % 6] / 3.5999999;
                    *(uint128 *)current_menu_saved_position_one = *(uint128 *)vector_76.m256_f32;
                    *(uint128 *)&current_menu_saved_position_one[16] = 0u;
                    vector_74 = AS(Vec128, 0u);
                    *(uint128 *)buffer_2 = 0u;
                    call_native_with_result(NATIVE_GET_ENTITY_SPEED_VECTOR, current_menu_saved_position_one, 3, (char *)&vector_74);
                    amount_13 = sqrtf((float)(vector_74.m128_f32[0] * vector_74.m128_f32[0]) +
                                      AS_FLOAT(v_mulps((Vec128) * (uint64 *)&vector_74, (Vec128) * (uint64 *)&vector_74).m128_i32[1]));
                    vector_50.m128_f32[0] = amount_13;
                    if (amount_13 > (float)(vector_83.m128_f32[0] + 0.2)) {
                        vector_50.m128_f32[1] = amount_13;
                        vector_50.m128_f32[2] = amount_13;
                        vector_50.m128_f32[3] = amount_13;
                        vector_51.m128_i32[0] = maxf(amount_13 - menu_options_data_243d88[is_frame_rate_high == 0], vector_83.m128_f32[0]);
                        vector_51.m128_i32[1] = vector_51.m128_i32[0];
                        vector_51.m128_i32[2] = vector_51.m128_i32[0];
                        vector_51.m128_i32[3] = vector_51.m128_i32[0];
                        *(uint64 *)&wide_7 = v_divps(v_mulps((Vec128)vector_74.m128_u64[0], vector_51), vector_50).m128_u64[0];
                        DWORD2(wide_7) = vector_74.m128_i32[2];
                        HIGH32(wide_7) = 0;
                        *(uint128 *)&current_menu_saved_position_one[16] = wide_7;
                        call_native_with_result(NATIVE_SET_ENTITY_VELOCITY, current_menu_saved_position_one, 4, 0);
                    }
                }
            }
        }
        value_163 = -1;
        if (!is_menu_open && !is_spooner_camera_active) {
            value_163 = 0;
            if ((current_pressed_pad_buttons_3 & 4) != 0) {
                value_164 = current_pressed_pad_buttons_3 & get_bound_button_mask();
                value_165 = -1;
                if (menu_chosen_index >= 0)
                    value_165 = menu_chosen_index + 1;
                value_163 = value_164 != 0 ? -1 : value_165;
            }
        }
        menu_chosen_index = value_163;
        value_166 = (uint32)(menu_options_int_2f4aa8 >> 31);
        LOW32(value_166) = menu_options_int_2f4aa8 % 6;
        value_167 = vector_80.m128_i32[0];
        value_301 = value_166;
        vector_74.m128_u64[0] = vector_80.m128_u64[0];
        vector_74.m128_u64[1] = (uint64)&vector_76;
        *(uint64 *)buffer_2 = &model_hash_4;
        *(uint64 *)&buffer_2[8] = pointer_15;
        *(uint64 *)&buffer_2[16] = vector_78.m128_u64[0];
        value_294 = wide_26;
        pointer_16 = &value_300;
        value_295 = vector_82.m128_u64[0];
        value_296 = wide_24;
        value_297 = 0;
        if (menu_options_int_2f4aa8 % 6) {
            value_167 = 5 * (is_frame_rate_high != 0) + 5;
            LOW32(amount_59) = value_163 > value_167;
        } else {
            amount_59 = 0.0;
        }
        entity_18 = vector_80.m128_u64[0];
        vector_75.m128_i32[0] = current_3;
        if (!vector_80.m128_u64[0]) {
            value_168 = value_301;
            LOW8(value_167) = (uint32)value_301 != 0;
            vector_79.m128i_i32[0] = value_167;
        LABEL_827:
            amount_59 = 0.0;
        LABEL_893:
            LOW8(vehicle_ped_is_using_2) = value_168 == 5;
            goto LABEL_894;
        }
        LOW32(entity_19) = is_valid_pointer(vector_82.m128_i64[0]);
        value_168 = value_301;
        if (!(uint32)entity_19) {
            if ((uint32)value_301) {
                LOW8(entity_19) = 1;
                amount_59 = 0.0;
                LOW8(vehicle_ped_is_using_2) = (uint32)value_301 == 5;
                vector_79.m128i_i32[0] = (int)entity_19;
                goto LABEL_909;
            }
            vector_79.m128i_i32[0] = 0;
            goto LABEL_827;
        }
        if (!(uint32)value_301) {
            vector_79.m128i_i32[0] = 0;
            goto LABEL_893;
        }
        if ((uint32)value_301 == 5) {
            LOW32(entity_19) = get_vehicle_kind(entity_18);
            amount_14 = amount_59;
            if ((uint32)entity_19 != 3)
                amount_14 = 0.0;
            amount_59 = amount_14;
        }
        if (portal_effect_center != entity_18) {
            value_169 = 0;
            portal_effect_center = vector_80.m128_u64[0];
            amount_15 = *(float *)(vector_82.m128_u64[0] + 56);
            *(float *)&portal_effect_half_height =
                (float)((float)(*(float *)(vector_82.m128_u64[0] + 72) - amount_15) * 0.44999999) + amount_15;
            vector_52.m128_i32[0] = 0x80000000;
            vector_52.m128_i32[1] = 0x80000000;
            vector_52.m128_i32[2] = 0x80000000;
            vector_52.m128_i32[3] = 0x80000000;
            *(float *)&portal_effect_vertical_offset = amount_15 + -1.5;
            vector_79 = (Vec128)vector_52;
            while (1) {
                amount_16 = *(float *)(vector_82.m128_u64[0] + 64);
                if (value_169 == 5)
                    break;
                entity_19 = menu_options_data_27d800;
                value_170 = 0;
                value_171 = value_169;
                *(uint64 *)&vehicle_ped_is_using_2 = 0;
                *(float *)&portal_effect_radius = amount_16 * menu_options_data_27d800[value_169];
                while (value_170 != 2) {
                    current_portal_effect_radius = (Vec128)(uint32)portal_effect_radius;
                    if (!value_170)
                        current_portal_effect_radius = (Vec128)((uint32)portal_effect_radius ^ *(uint128 *)&vector_79);
                    vector_81 = current_portal_effect_radius;
                    value_172 = vector_80.m128_u64[0];
                    *(uint128 *)job_entity_2.m256_f32 = 0u;
                    amount_17 = *(float *)(vector_82.m128_u64[0] + 68);
                    vector_83.m128_i32[0] = portal_effect_half_height;
                    offset_point_by_portal_matrix(vector_80.m128_i64[0], &wide_25, current_portal_effect_radius.m128_f32[0], amount_17,
                                                  *(float *)&portal_effect_half_height, 0.60000002);
                    offset_point_by_portal_matrix(value_172, &model_hash_5, vector_81.m128_f32[0], 0.0, vector_83.m128_f32[0], 0.0);
                    LOW32(entity_19) = has_free_script_handle_slots();
                    if ((uint32)entity_19) {
                        LOW32(entity_19) =
                            cast_ray((int)&wide_25, (int)&model_hash_5, 2, 0, (int)current_menu_saved_position_one, (int)&job_entity_2);
                        if ((uint32)entity_19) {
                            entity_19 = (float *)get_entity_from_handle(&job_entity_2);
                            value_173 = vector_80.m128_u64[0];
                            if (entity_19 == (float *)vector_80.m128_u64[0]) {
                                vector_83.m128_i32[0] = *(uint32 *)(vector_82.m128_u64[0] + 68);
                                vector_81.m128_f32[0] = 0.60000002 - get_vector_distance(&wide_25, current_menu_saved_position_one);
                                portal_scale = AS(float, get_portal_scale(value_173));
                                *((float *)&portal_effect_center + value_170 + 4) =
                                    (float)(vector_81.m128_f32[0] / portal_scale) + vector_83.m128_f32[0];
                                LOW32(entity_19) = vehicle_ped_is_using_2 + 1;
                                *(uint64 *)&vehicle_ped_is_using_2 = (uint32)(vehicle_ped_is_using_2 + 1);
                            }
                        }
                    }
                    ++value_170;
                    value_169 = value_171;
                }
                ++value_169;
                value_168 = value_301;
                if ((uint32)vehicle_ped_is_using_2 == 2)
                    goto LABEL_898;
            }
            LOW32(entity_19) = vector_82.m128_i32[0];
            *(float *)&portal_effect_radius = amount_16 * 0.72000003;
            *(float *)&menu_options_int_2f50b4 = *(float *)(vector_82.m128_u64[0] + 68) * 0.89999998;
            menu_options_int_2f50b0 = menu_options_int_2f50b4;
        }
    LABEL_898:
        LOW8(entity_19) = 1;
        vector_79.m128i_i32[0] = (int)entity_19;
        LOW8(vehicle_ped_is_using_2) = value_168 == 5;
        if (value_168 != 5) {
            entity_18 = vector_80.m128_u64[0];
        LABEL_894:
            if (value_168)
                goto LABEL_903;
            goto LABEL_909;
        }
        entity_18 = vector_80.m128_u64[0];
        if (amount_59 == 0.0)
            goto LABEL_894;
        offset_point_by_portal_matrix(vector_80.m128_i64[0], &wide_25, 0.0, 0.0, 0.0, 0.0);
        get_portal_exit_position(&vector_74, 0, &model_hash_5, 0.0);
        model_hash_5.m128_f32[2] = model_hash_5.m128_f32[2] + -1.0;
        has_free_script_handle_slots_2 = (uint32)has_free_script_handle_slots() == 0;
        cast_ray_3 = 1;
        if (!has_free_script_handle_slots_2)
            cast_ray_3 =
                cast_ray((int)&wide_25, (int)&model_hash_5, 19, (int)&vector_76, (int)current_menu_saved_position_one, (int)&job_entity_2);
        entity_18 = vector_80.m128_u64[0];
        menu_options_int_2f50c0 = cast_ray_3;
        LOW8(cast_ray_3) = 1;
        LOW8(vehicle_ped_is_using_2) = 1;
        vector_79.m128i_i32[0] = cast_ray_3;
        LOW8(cast_ray_3) = 1;
        amount_59 = *(float *)&cast_ray_3;
    LABEL_903:
        if (!entity_18 || !(uint32)is_valid_pointer(vector_82.m128_i64[0]) || is_menu_open || game_blocking_state_flags ||
            integrity_block_frame || is_menu_shutting_down) {
        LABEL_909:
            if ((int64 (*)(int64))portal_render_callback == draw_portal_effect)
                clear_render_callback();
            is_glow_line_override_on = 0;
        } else {
            if ((uint8)vehicle_ped_is_using_2 && (uint32)get_vehicle_kind(entity_18) != 3) {
                LOW8(vehicle_ped_is_using_2) = 1;
                goto LABEL_909;
            }
            *(uint128 *)job_entity_2.m256_f32 = *(uint128 *)vector_76.m256_f32;
            *(uint64 *)&job_entity_2.m256_f32[4] = 0;
            memset(current_menu_saved_position_one, 0, 32);
            if (portal_effect_entity != entity_18 || portal_effect_color_choice != value_168) {
                is_glow_line_override_on = 0;
                *(uint128 *)ymmword_2F5110.m256_f32 = 0u;
                *(uint128 *)&ymmword_2F5110.m256_f32[4] = 0u;
                *(uint128 *)ymmword_2F50F0.m256_f32 = 0u;
                *(uint128 *)&ymmword_2F50F0.m256_f32[4] = 0u;
            }
            portal_effect_color_choice[0] = value_168;
            portal_effect_entity = entity_18;
            value_277 = 2;
            if (!(uint8)vehicle_ped_is_using_2)
                value_277 = (0x34uLL >> value_168) & 1;
            portal_effect_line_style = value_277;
            vector_71 = (Vec128)(*(uint64 *)GAME_EB9961C);
            vector_71.m128_f32[0] = (*(uint64 *)GAME_EB9961C) + *(float *)&portal_effect_animation_phase;
            portal_effect_animation_phase = v_andnps(v_cmpltss((Vec128)0x447A0000u, vector_71), vector_71).m128_u32[0];
            value_278 = 3;
            call_native_with_result(NATIVE_GET_ENTITY_SPEED_VECTOR, &job_entity_2, 3, current_menu_saved_position_one);
            portal_effect_normal = *(uint64 *)current_menu_saved_position_one;
            menu_options_int_2f50e8 = *(uint32 *)&current_menu_saved_position_one[8];
            current_portal_effect_line_style = portal_effect_line_style;
            if (portal_effect_line_style) {
                get_portal_ring_point(value_168, vector_78.m128_i64[0], wide_26, &portal_effect_normal, &wide_23);
                if (current_portal_effect_line_style == 2) {
                    get_portal_exit_position(&vector_74, 0, &wide_27, 0.0);
                } else {
                    offset_point_by_portal_matrix(vector_80.m128_i64[0], &wide_27, 0.0, *(float *)&menu_options_int_2f50b0,
                                                  *(float *)&portal_effect_half_height, 0.40000001);
                    for (i1 = 0; i1 != 3; ++i1)
                        *((float *)&wide_27 + i1) =
                            (float)(*((float *)&wide_23 + i1) * (*(uint64 *)GAME_EB9961C)) + *((float *)&wide_27 + i1);
                }
                while (1) {
                    value_279 = value_278-- == 0;
                    if (value_279 || !(uint32)has_free_script_handle_slots())
                        break;
                    amount_57 = 9.8100004;
                    if (portal_effect_line_style != 1)
                        amount_57 = 0.0;
                    vector_81.m128_f32[0] = amount_57;
                    vector_83.m128_f32[0] = (float)HIGH_INT32(is_glow_line_override_on) * 0.15000001;
                    predict_ballistic_point(&wide_27, &wide_23, buffer_1, amount_57, vector_83.m128_f32[0]);
                    predict_ballistic_point(&wide_27, &wide_23, &model_hash_3, vector_81.m128_f32[0], vector_83.m128_f32[0] + 0.15000001);
                    if ((uint32)cast_ray((int)buffer_1, (int)&model_hash_3, 31, (int)&vector_76, (int)&model_hash_5, (int)&wide_25)) {
                        vector_81.m128_f32[0] = get_vector_distance(buffer_1, &model_hash_5) * 0.15000001;
                        vector_distance_2 = get_vector_distance(buffer_1, &model_hash_3);
                        text_37 = (char *)&data_2f5148;
                        *(float *)&int_2f5138 = (float)(vector_81.m128_f32[0] / (float)(vector_distance_2 + 0.001)) + vector_83.m128_f32[0];
                        is_glow_line_override_on = 1;
                        menu_options_long_2f513c = model_hash_5.m128_u64[0];
                        menu_options_int_2f5144 = model_hash_5.m128_i32[2];
                        goto LABEL_1440;
                    }
                    value_280 = HIGH32(is_glow_line_override_on)++;
                    if (value_280 >= 23)
                        is_glow_line_override_on = 0;
                }
            } else if ((uint32)has_free_script_handle_slots()) {
                value_282 = menu_options_int_2f50d0++;
                value_283 = value_282 & 1;
                get_portal_exit_position(&vector_74, 2 * (value_283 != 0) - 1, &wide_27, 0.0);
                value_284 = vector_78.m128_u64[0];
                for (i2 = 0; i2 != 3; ++i2)
                    *(&model_hash_3 + i2) = (float)(180.0 * *(float *)(value_284 + 4 * i2)) + *((float *)&wide_27 + i2);
                text_37 = (char *)&portal_effect_color_choice + (uint32)(32 * value_283) + 60;
                *((uint32 *)text_37 - 5) =
                    cast_ray((int)&wide_27, (int)&model_hash_3, 31, (int)&vector_76, (int)&model_hash_5, (int)&wide_25);
                vector_distance = get_vector_distance(&wide_27, &model_hash_5);
                value_285 = model_hash_5.m128_u64[0];
                value_286 = model_hash_5.m128_i32[2];
                *((float *)text_37 - 4) = vector_distance;
                *(uint64 *)(text_37 - 12) = value_285;
                *((uint32 *)text_37 - 1) = value_286;
            LABEL_1440:
                current_raycast_hit_position_xy = raycast_hit_position_xy;
                *((uint32 *)text_37 + 2) = raycast_hit_position_z;
                *(uint64 *)text_37 = current_raycast_hit_position_xy;
            }
            set_render_callback(draw_portal_effect, (*(uint64 *)GAME_EB99614));
            value_168 = value_301;
        }
        if (value_168 == 3)
            entity_20 = get_entity_from_handle(&model_hash_4);
        else
            entity_20 = 0;
        if ((uint32)is_valid_pointer(entity_20)) {
            value_180 = 0;
            pool_used_size = get_pool_used_size();
            while (pool_used_size != value_180) {
                pool_object_slot = get_pool_object_slot(value_180);
                if (pool_object_slot) {
                    pool_object_slot_2 = pool_object_slot;
                    if (is_object_flag_live(pool_object_slot) && _bittest64((const int64 *)(pool_object_slot_2 + 32), 0x36u) &&
                        AT(uint32, pool_object_slot_2, 364) == 535772349 &&
                        AT(uint32, pool_object_slot_2, 44) == AT(uint32, entity_20, 156)) {
                        AT(uint32, pool_object_slot_2, 692) = 0;
                    }
                }
                ++value_180;
            }
        }
        value_292 = (int)value_301;
        value_181 = 32LL * (int)value_301;
        value_182 = *(uint64 *)((char *)&data_27d740 + value_181 + 24);
        vector_83.m128_u64[0] = (uint64)&data_27d740 + value_181;
        value_291 = value_182;
        request_model_with_refcount(&menu_options_long_2f5080, value_182);
        vector_48.m128_i32[0] = 0x80000000;
        vector_48.m128_i32[1] = 0x80000000;
        vector_48.m128_i32[2] = 0x80000000;
        vector_48.m128_i32[3] = 0x80000000;
        value_183 = 0;
        vector_81 = vector_48;
        while (2) {
            if (value_183 != 8) {
                text_1 = (char *)&menu_hint_entry_table + 24 * value_183;
                if (text_1[20] && text_1[8] && (entity_21 = get_entity_by_script_index(*(uint32 *)text_1)) != 0) {
                    entity_22 = entity_21;
                    value_184 = 0;
                    value_185 = 1;
                    if (vector_80.m128_u64[0] && AT(uint8, entity_22, 48) == 4)
                        value_184 = (uint32)value_301 == (uint8)text_1[21];
                } else {
                    value_185 = 0;
                    entity_22 = 0;
                    value_184 = 0;
                }
                value_186 = value_185 + text_1[22];
                text_1[22] = value_186;
                if (value_184) {
                    is_valid_2 = is_valid_pointer(AT(uint64, entity_22, 56));
                    if (!is_valid_2 && (uint8)value_186 <= 0x1Du) {
                        get_entity_script_handle(entity_22, current_menu_saved_position_one);
                        vector_48.m128_u64[0] = 0;
                        set_entity_velocity((int128 *)current_menu_saved_position_one, 1, 0.0, 0.0, 0.0);
                    LABEL_960:
                        ++value_183;
                        continue;
                    }
                    if (value_185) {
                        if (is_valid_2) {
                            value_187 = text_1[23];
                            wide_25 = *(uint128 *)vector_76.m256_f32;
                            value_298 = 0;
                            memset(&job_entity_2, 0, sizeof(job_entity_2));
                            call_native_with_result(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_25, 3, (char *)&job_entity_2);
                            wide_23 = *(uint128 *)job_entity_2.m256_f32;
                            vector_48 = (Vec128)0x3ECCCCCDu;
                            get_portal_exit_position(&vector_74, value_187, buffer_1, AS_DOUBLE(1053609165));
                            get_portal_ring_point(value_301, vector_78.m128_i64[0], wide_26, &wide_23, &model_hash_3);
                            entity_23 = get_entity_from_handle(&model_hash_4);
                            entity_35 = entity_22;
                            vector_48.m128_f32[0] = get_vector_length(&model_hash_3);
                            if (*(uint64 *)(*(uint64 *)entity_22 + 376LL) == GAME_CODE_57A760) {
                                vector_56 = vector_48;
                                if (vector_48.m128_f32[0] >= 1.0) {
                                    amount_36 = model_hash_3;
                                    amount_37 = sqrtf(
                                        (float)(*((float *)&value_293 + 1) * *((float *)&value_293 + 1)) +
                                        (float)((float)(amount_36 * amount_36) + (float)(*(float *)&value_293 * *(float *)&value_293)));
                                    vector_57 =
                                        v_movlhps((Vec128)HIGH32(value_293), (Vec128)(LOW32(model_hash_3) ^ *(uint128 *)&vector_81));
                                    vector_57.m128_f32[3] = *(float *)&value_293 + amount_37;
                                    model_hash_5 = vector_57;
                                    *(uint64 *)&amount_38 = LOW32(model_hash_3);
                                    LOW32(amount_38) = sqrtf(
                                        (float)((float)(*(float *)&value_293 + amount_37) * (float)(*(float *)&value_293 + amount_37)) +
                                        (float)((float)(*((float *)&value_293 + 1) * *((float *)&value_293 + 1)) +
                                                (float)(amount_36 * amount_36)));
                                    if ((float)(amount_37 * 0.001) > *(float *)&amount_38) {
                                        *(uint64 *)&amount_38 = 1065353216;
                                        model_hash_5.m128_i32[2] = 1065353216;
                                    }
                                    vector_58.m128_i32[0] = vector_48.m128_i32[0];
                                    vector_58.m128_i32[1] = vector_48.m128_i32[0];
                                    vector_58.m128_i32[2] = vector_48.m128_i32[0];
                                    vector_58.m128_i32[3] = vector_48.m128_i32[0];
                                    value_188 = 0;
                                    vector_59 = AS(Vec128, 0u);
                                    vector_59.m128_f32[0] = model_hash_3 / vector_48.m128_f32[0];
                                    vector_60 = v_shufps(vector_59, v_divps((Vec128)value_293, vector_58), 76);
                                    vector_73 = v_shufps(vector_60, vector_60, 120);
                                    while (value_188 != 4) {
                                        model_hash_5.m128_f32[value_188] = model_hash_5.m128_f32[value_188] / *(float *)&amount_38;
                                        ++value_188;
                                    }
                                    vector_72 = vector_56;
                                    build_world_matrix((uint128 *)entity_22, buffer_1, (uint64 *)&model_hash_5,
                                                       current_menu_saved_position_one);
                                    game_401050(GAME_EAB6F10);
                                    game_57A760(entity_22, current_menu_saved_position_one, 1, 1, 1);
                                    vector_48.m128_u64[0] = 1112014848;
                                    LOW32(value_288) = 0;
                                    game_23D50E0(&entity_35, *(uint32 *)(vector_83.m128_u64[0] + 16), *(uint32 *)vector_83.m128_u64[0],
                                                 *(uint32 *)(vector_83.m128_u64[0] + 20), entity_23, 0, 50.0, 1.0, amount_38, value_288);
                                    if (entity_35 && (value_189 = game_C68B50(AT(uint32, entity_35, 156))) != 0) {
                                        value_190 = value_189;
                                        value_191 = game_5480960(AT(uint32, entity_35, 156));
                                        vector_48.m128_u64[0] = vector_73.m128_u64[0];
                                        if (value_191) {
                                            game_4453040(value_191, 1, 1, 0, 0, 0, *(double *)vector_73.m128_u64, 5.0,
                                                         *(double *)vector_72.m128_u64, 0, 0);
                                        } else {
                                            LOW32(value_288) = 0;
                                            game_4453430(value_190, 0, 1, 1, 0, 0, *(double *)vector_73.m128_u64, 5.0,
                                                         *(double *)vector_72.m128_u64, value_288, 0, 0, 0, 0);
                                        }
                                        game_401000(GAME_EAB6F10);
                                        get_entity_script_handle(entity_35, &wide_27);
                                        call_native_int(NATIVE_SET_ENTITY_COLLISION, &wide_27, 5, 1, 1, 0);
                                    } else {
                                        game_401000(GAME_EAB6F10);
                                    }
                                    goto LABEL_956;
                                }
                            }
                        }
                    LABEL_939:
                        remove_entity_from_world(entity_22);
                    }
                } else if (value_185) {
                    goto LABEL_939;
                }
            LABEL_956:
                if (text_1[20] && (text_1[8] || (uint32)(menu_frame_counter - *((uint32 *)text_1 + 4)) >= 0x259))
                    text_1[20] = 0;
                goto LABEL_960;
            }
            break;
        }
        if (!vector_80.m128_u64[0] || vector_79.m128i_i8[0] != 1)
            portal_effect_center = 0;
        value_192 = vector_75.m128_i32[0];
        vehicle_ped_is_using = vehicle_ped_is_using_2;
        if ((vector_79.m128i_i8[0] & LOW8(amount_59)) != 0) {
            value_193 = 0;
            amount_39 = *(float *)&menu_distance_value - (*(uint64 *)GAME_EB9961C);
            amount_40 = 1.0 / *(float *)(vector_83.m128_u64[0] + 4);
            while (amount_39 <= 0.0 && (uint32)value_193 <= 1) {
                amount_39 = amount_40 + amount_39;
                ++value_193;
                menu_distance_value = LOW32(amount_39);
            }
            menu_distance_value = maxf(0.0, amount_39);
            if (value_193 != 0 && (uint32)value_301 != 1)
                force_portal_entities_opaque((int128 *)&model_hash_4, (int128 *)&vector_76);
            vector_48.m128_u64[0] = 1036831949;
            value_194 = 1706663517;
            value_195 = -1620992897;
            if ((uint32)value_301 == 3)
                value_194 = -1972038573;
            if ((uint32)value_301 == 1) {
                vector_48.m128_u64[0] = 1069547520;
                amount_59 = 1.5;
            } else {
                value_195 = value_194;
                amount_59 = (float)(0.1 * *(float *)&wide_24) + 2.5;
            }
            vector_79.m128i_i64[0] = 1LL << value_292;
            while (value_193 > 0) {
                value_196 = 2 * ((menu_options_int_2f509c & 1) != 0) - 1;
                value_197 = value_196;
                if (vehicle_ped_is_using)
                    value_197 = 0;
                if ((vector_79.m128i_i8[0] & 0xB) == 0) {
                    vector_48.m128_u64[0] = 1053609165;
                    get_portal_exit_position(&vector_74, value_197, &job_entity_2, AS_DOUBLE(1053609165));
                    if (((menu_options_int_2f50c0 != 0) & vehicle_ped_is_using) == 0) {
                        for (i3 = 0; i3 != 192; i3 += 24) {
                            if (!*((uint8 *)&menu_hint_entry_table + i3 + 20)) {
                                if ((uint32)has_free_script_handle_slots() &&
                                    (int)probe_for_ground_or_obstacle(&job_entity_2, value_291, (int64)&menu_hint_entry_table + i3) >= 0) {
                                    *((uint8 *)&menu_hint_entry_table + i3 + 20) = 1;
                                    *((uint8 *)&menu_hint_entry_table + i3 + 22) = 0;
                                    *(uint32 *)((char *)&menu_hint_entry_table + i3 + 16) = menu_frame_counter;
                                    *((uint8 *)&menu_hint_entry_table + i3 + 21) = value_301;
                                    *((uint8 *)&menu_hint_entry_table + i3 + 23) = value_197;
                                    vehicle_ped_is_using = vehicle_ped_is_using_2;
                                    goto LABEL_991;
                                }
                                break;
                            }
                        }
                    }
                    menu_distance_value = 0;
                    value_192 = vector_75.m128_i32[0];
                    break;
                }
                get_portal_exit_position(&vector_74, value_197, &job_entity_2, AS_DOUBLE((uint64)LOW32(amount_59)));
                value_198 = *(uint32 *)vector_83.m128_u64[0];
                *(Vec256 *)&current_menu_saved_position_one[16] = menu_options_block_244ec0;
                *(uint64 *)&current_menu_saved_position_one[48] = value_198;
                *(uint128 *)&current_menu_saved_position_one[56] = *(uint128 *)model_hash_4.m256_f32;
                *(uint64 *)&current_menu_saved_position_one[72] = 1;
                vector_61.m128_i32[0] = 1125515264;
                vector_61.m128_i32[1] = 1125515264;
                vector_61.m128_i32[2] = 1125515264;
                vector_61.m128_i32[3] = 1125515264;
                *(uint64 *)buffer_3 = 3212836864LL;
                *(uint64 *)&buffer_3[8] = 1;
                *(uint64 *)current_menu_saved_position_one = *(uint64 *)job_entity_2.m256_f32;
                *(uint64 *)&current_menu_saved_position_one[8] = LOW32(job_entity_2.m256_f32[2]);
                *(float *)&value_199 = (float)(150.0 * *(float *)(vector_78.m128_u64[0] + 8)) + job_entity_2.m256_f32[2];
                *(uint64 *)&current_menu_saved_position_one[16] =
                    v_fmadd213ps((Vec128) * (uint64 *)vector_78.m128_u64[0], vector_61, (Vec128) * (uint64 *)job_entity_2.m256_f32)
                        .m128_u64[0];
                *(uint64 *)&current_menu_saved_position_one[24] = value_199;
                call_native_with_result(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS, current_menu_saved_position_one, 12, 0);
            LABEL_991:
                vector_48.m128_u64[0] = (*(uint64 *)GAME_EB9961C);
                if (!vehicle_ped_is_using) {
                    vector_48.m128_f32[0] = (float)((*(uint64 *)GAME_EB9961C) * *(float *)&wide_24) + 0.1;
                    get_portal_exit_position(&vector_74, value_196, current_menu_saved_position_one, *(double *)vector_48.m128_u64);
                    wide_13 = *(uint32 *)vector_78.m128_u64[0];
                    vector_48 = (Vec128) * (uint32 *)(vector_78.m128_u64[0] + 8);
                    vector_73.m128_i32[0] = *(uint32 *)(vector_78.m128_u64[0] + 4);
                    LOW32(value_292) = wide_13;
                    *(double *)vector_48.m128_u64 =
                        AS(double, atan2_approx(AS(vec_f4, *(double *)vector_48.m128_u64),
                                                AS(vec_f4, sqrtf((float)(*(float *)&wide_13 * *(float *)&wide_13) +
                                                                 (float)(vector_73.m128_f32[0] * vector_73.m128_f32[0])))));
                    vector_72 = (Vec128)(*(uint128 *)&vector_48 ^ *(uint128 *)&vector_81);
                    *(double *)vector_48.m128_u64 =
                        AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE((uint64)vector_73.m128_u32[0])), AS(vec_f4, *(float *)&value_292)));
                    amount_41 = vector_48.m128_f32[0];
                    vector_48.m128_u64[0] = 0;
                    start_effect_when_loaded(0xB6383A18, value_195, current_menu_saved_position_one, 0.0, vector_72.m128_f32[0], amount_41,
                                             1.0);
                }
                ++menu_options_int_2f509c;
                value_192 = vector_75.m128_i32[0];
                --value_193;
            }
        } else {
            menu_distance_value = 0;
        }
        value_200 = 0;
        if (value_192) {
            if (!is_menu_open && !is_spooner_camera_active)
                weapon_effect_flags |=
                    ((menu_options_int_2f4ab8 != 0) << 11) | (((menu_options_int_2f4aa4 != 0) << 10) + 4 * ((uint32)value_301 != 0));
            if (menu_options_int_2f4aa4)
                value_200 = ((uint32)current_pressed_pad_buttons_3 >> 10) & 1;
        }
        if (value_200 && !menu_options_int_2f4e08) {
            HIGH32(amount_42) = vector_1.m128_i32[1];
            *(float *)&amount_42 = (float)((float)((uint8)left_stick_x - 128) / 127.0) * 3.0;
            HIGH32(amount_43) = vector_1.m128_i32[1];
            *(float *)&amount_43 = (float)((float)(128 - (uint8)left_stick_y) / 127.0) * -3.0;
            vector_48.m128_u64[0] = 1082130432;
            spin_vehicle(&vector_76, 4.0, AS(vec_f4, 0.0), amount_42, amount_43);
        }
        menu_options_int_2f4e08 = value_200;
        if (((menu_options_int_2f4ab8 != 0) & (uint8)value_192 & ((current_pressed_pad_buttons_3 & 0x800) != 0)) == 1) {
            value_201 = menu_options_int_2f4ab8 % 5;
            value_202 = vector_80.m128_u64[0];
            value_203 = 0;
            if (((menu_options_int_2f4ab8 % 5) & 0xFFFFFFFD) == 1) {
                vector_48 = (Vec128)0x3EE66666u;
            } else {
                LOW8(value_203) = menu_options_int_2f4ab8 % 5 == 2;
                vector_48 = (Vec128) * ((uint32 *)&menu_options_data_242fa8 + value_203);
            }
            value_204 = 0;
            pointer_11 = pointer_15;
            vector_62 = (Vec128)0x40800000u;
            vector_63.m128_i32[0] = -1065353216;
            vector_63.m128_i32[1] = -1065353216;
            vector_63.m128_i32[2] = -1065353216;
            vector_63.m128_i32[3] = -1065353216;
            if (value_201 >= 3)
                pointer_11 = (uint64 *)vector_78.m128_u64[0];
            LOW8(value_204) = value_201 >= 3;
            vector_48.m128_f32[0] = (float)(vector_48.m128_f32[0] - *(float *)(vector_80.m128_u64[0] + 16 * (uint32)(value_201 < 3) + 72)) *
                                    menu_options_data_243218[value_204];
            vector_62.m128_i32[0] = minf(4.0, vector_48.m128_f32[0]);
            vector_48.m128_u64[0] = v_blendvps(vector_62, vector_63, v_cmpltss(vector_48, (Vec128)0xC0800000)).m128_u64[0];
            transform_velocity_through_portal((int128 *)&vector_76, pointer_11, 1, *(double *)vector_48.m128_u64);
        LABEL_1013:
            if (menu_options_int_2f4ab4 | menu_options_int_2f4e98) {
                vector_48.m128_u64[0] = 0;
                if (menu_options_int_2f4ab4)
                    vector_48.m128_u64[0] = 1084227584;
                transform_velocity_through_portal((int128 *)&vector_76, (uint64 *)wide_26, 0, *(double *)vector_48.m128_u64);
            }
        } else {
            value_202 = vector_80.m128_u64[0];
            if (value_192)
                goto LABEL_1013;
        }
        menu_options_int_2f4e98 = (uint8)value_192 & (menu_options_int_2f4ab4 != 0);
        if (menu_options_int_2f4ac8) {
            if (value_192 && *(uint128 *)vector_76.m256_f32 == menu_options_block_2f4ad8) {
                value_205 = --menu_options_int_2f4ac8;
                value_206 = 40;
                if (!is_frame_rate_high)
                    value_206 = 20;
                if (value_205 < value_206) {
                    vector_48.m128_u64[0] = (uint32)menu_options_long_2f4acc;
                    amount_44 = *((float *)&menu_options_long_2f4acc + 1);
                    amount_45 = *(float *)&menu_options_int_2f4ad4;
                    if (*(float *)&menu_options_long_2f4acc != 0.0 || *((float *)&menu_options_long_2f4acc + 1) != 0.0 ||
                        *(float *)&menu_options_int_2f4ad4 != 0.0) {
                        *(uint128 *)current_menu_saved_position_one = *(uint128 *)vector_76.m256_f32;
                        for (i4 = 0; i4 != 3; ++i4)
                            job_entity_2.m256_f32[i4] = (float)(amount_45 * *(float *)(value_202 + 4 * i4 + 96)) +
                                                        (float)((float)(vector_48.m128_f32[0] * *(float *)(value_202 + 4 * i4 + 80)) +
                                                                (float)(amount_44 * *(float *)(value_202 + 4 * i4 + 64)));
                        vector_48.m128_u64[0] = LOW32(job_entity_2.m256_f32[2]);
                        *(uint64 *)&current_menu_saved_position_one[16] = *(uint64 *)job_entity_2.m256_f32;
                        *(uint64 *)&current_menu_saved_position_one[24] = LOW32(job_entity_2.m256_f32[2]);
                        call_native_with_result(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, current_menu_saved_position_one, 4, 0);
                    }
                }
            } else {
                menu_options_int_2f4ac8 = 0;
            }
        }
        if (!(uint32)menu_options_block_2f4e50) {
            if (!menu_options_int_2f4abc) {
                HIGH32(menu_options_block_2f4e50) = 0;
                goto LABEL_1057;
            }
            if (value_192) {
                if ((uint32)call_native_int(NATIVE_GET_SEAT_PED_IS_USING, (int128 *)&model_hash_4, 2, 0, 0, 0) == -1) {
                    if ((uint32)get_waypoint_position(&job_entity_2)) {
                    LABEL_1110:
                        if (HIGH32(menu_options_block_2f4e50)) {
                            value_217 = 30;
                            if (!is_frame_rate_high)
                                value_217 = 15;
                            if (menu_frame_counter - HIGH32(menu_options_block_2f4e50) >= value_217 && has_free_task_slots()) {
                                HIGH32(menu_options_block_2f4e50) = 0;
                                *(float *)&amount_51 = job_entity_2.m256_f32[1];
                                HIGH32(amount_51) = LOW32(job_entity_2.m256_f32[1]);
                                vector_83 = (Vec128) * (uint64 *)job_entity_2.m256_f32;
                                ground_height_3 =
                                    get_ground_height_at(&wide_25, *(double *)job_entity_2.m256_f32, amount_51, amount_58 + 500.0);
                                amount_52 = *(float *)&wide_25;
                                amount_53 = amount_58;
                                *(uint128 *)&current_menu_saved_position_one[16] = *(uint128 *)vector_76.m256_f32;
                                *(uint128 *)current_menu_saved_position_one = *(uint128 *)model_hash_4.m256_f32;
                                for (i5 = 32; i5 != 104; i5 += 8)
                                    *(uint64 *)&current_menu_saved_position_one[i5] = 0;
                                if (ground_height_3 != 2)
                                    amount_52 = amount_53;
                                *(uint64 *)&current_menu_saved_position_one[32] = vector_83.m128_u64[0];
                                *(uint64 *)&current_menu_saved_position_one[40] = LOW32(amount_52);
                                *(uint64 *)buffer_3 = 1092616192;
                                *(Vec256 *)&current_menu_saved_position_one[48] = menu_options_block_244e20;
                                *(uint128 *)&buffer_3[8] = 0u;
                                call_native_with_result(NATIVE_TASK_VEHICLE_DRIVE_TO_DESTINATION, current_menu_saved_position_one, 13, 0);
                                LOW32(menu_options_block_2f4e50) = 1;
                                DWORD1(menu_options_block_2f4e50) = menu_options_int_2f4abc;
                                menu_saved_position_one = *(uint128 *)model_hash_4.m256_f32;
                                vector_48.m128_u64[0] = vector_83.m128_u64[0];
                                vector_48.m128_u64[1] = value_300;
                                menu_saved_position_two = (int128)AS(long, vector_48);
                                DWORD2(menu_options_block_2f4e50) = menu_frame_counter;
                                text_26 = translate_text("Auto-drive on: hands off, it stops at the waypoint");
                                set_game_text_translated(text_26);
                                value_202 = vector_80.m128_u64[0];
                            }
                        } else {
                            vector_48.m128_u64[0] = *(uint64 *)model_hash_4.m256_f32;
                            *(uint128 *)&current_menu_saved_position_one[16] = *(uint128 *)vector_76.m256_f32;
                            *(uint128 *)current_menu_saved_position_one = *(uint128 *)model_hash_4.m256_f32;
                            *(uint64 *)&current_menu_saved_position_one[32] = -1;
                            call_native_with_result(NATIVE_SET_PED_INTO_VEHICLE, current_menu_saved_position_one, 5, 0);
                            HIGH32(menu_options_block_2f4e50) = menu_frame_counter | 1;
                        }
                        goto LABEL_1057;
                    }
                    text_19 = "Set a waypoint first";
                } else {
                    text_19 = "Only from the driver seat";
                }
            } else {
                text_19 = "Get in a vehicle first";
            }
            text_25 = translate_text(text_19);
            if (text_25) {
                set_game_text_translated(text_25);
                menu_options_int_2f4abc = 0;
                ++game_native_call_count;
                goto LABEL_1057;
            }
            goto LABEL_1110;
        }
        vector_83.m128_f32[0] = *(float *)&value_300 - *(float *)&menu_saved_position_two;
        *(float *)vector_79.m128i_i32 = *((float *)&value_300 + 1) - *((float *)&menu_saved_position_two + 1);
        waypoint_position = get_waypoint_position(&job_entity_2);
        value_207 = menu_options_int_2f4abc;
        waypoint_position_2 = waypoint_position;
        value_208 = 1;
        amount_46 = job_entity_2.m256_f32[0] - *(float *)&menu_saved_position_two;
        amount_47 = job_entity_2.m256_f32[1] - *((float *)&menu_saved_position_two + 1);
        if ((uint32)menu_options_block_2f4e50 == 1) {
            value_209 = 360;
            value_210 = 360;
            if (!is_frame_rate_high) {
                value_209 = 180;
                value_210 = 180;
            }
            if (menu_frame_counter - DWORD2(menu_options_block_2f4e50) > value_210)
                LOW32(menu_options_block_2f4e50) = 2;
            if (menu_frame_counter - DWORD2(menu_options_block_2f4e50) > value_209 &&
                (float)((float)((float)(*(float *)&value_300 - *((float *)&menu_saved_position_two + 2)) *
                                (float)(*(float *)&value_300 - *((float *)&menu_saved_position_two + 2))) +
                        (float)((float)(*((float *)&value_300 + 1) - *((float *)&menu_saved_position_two + 3)) *
                                (float)(*((float *)&value_300 + 1) - *((float *)&menu_saved_position_two + 3)))) < 9.0) {
                *(float *)&vehicle_ped_is_using_2 = job_entity_2.m256_f32[0] - *(float *)&menu_saved_position_two;
                *(float *)&value_301 = job_entity_2.m256_f32[1] - *((float *)&menu_saved_position_two + 1);
                text_18 = translate_text("Auto-drive: the game did not start driving. Hands off R2 / L2 and the stick, try again");
                expand_button_names_to_icons(menu_hint_text, &menu_hint_entry_table, text_18);
                set_game_text_translated(menu_hint_text);
                amount_47 = *(float *)&value_301;
                amount_46 = *(float *)&vehicle_ped_is_using_2;
                value_208 = 0;
            }
        }
        if (((uint8)value_208 & (value_207 != 0) & vector_75.m128_i8[0]) != 0) {
            value_211 = *((uint64 *)&menu_saved_position_one + 1);
            if (*(uint128 *)model_hash_4.m256_f32 == menu_saved_position_one && waypoint_position_2) {
                value_202 = vector_80.m128_u64[0];
                if ((float)((float)(amount_46 * amount_46) + (float)(amount_47 * amount_47)) <= 400.0) {
                    vector_48.m128_u64[0] = vector_79.m128i_u32[0];
                    vector_48.m128_f32[0] = vector_48.m128_f32[0] * vector_48.m128_f32[0];
                    if ((float)((float)(vector_83.m128_f32[0] * vector_83.m128_f32[0]) + vector_48.m128_f32[0]) >= 400.0)
                        goto LABEL_1056;
                }
                goto LABEL_1051;
            }
        } else {
            value_211 = *((uint64 *)&menu_saved_position_one + 1);
        }
        value_202 = vector_80.m128_u64[0];
    LABEL_1051:
        vector_48.m128_u64[0] = 0;
        *(uint64 *)current_menu_saved_position_one = menu_saved_position_one;
        *(uint64 *)&current_menu_saved_position_one[8] = value_211;
        *(Vec256 *)&current_menu_saved_position_one[16] = block_244a20;
        *(uint64 *)&current_menu_saved_position_one[48] = 0;
        if (get_entity_from_handle(&menu_saved_position_one))
            call_native_with_result(NATIVE_CLEAR_PED_TASKS_ADVANCED, current_menu_saved_position_one, 7, 0);
        if (value_207) {
            menu_options_int_2f4abc = 0;
            ++game_native_call_count;
        }
        LOW32(menu_options_block_2f4e50) = 0;
    LABEL_1056:
        value_192 = vector_75.m128_i32[0];
    LABEL_1057:
        if (menu_options_int_2f4ab0 != spawn_offset_value_a) {
            value_212 = menu_options_int_2f4ab0 & 3;
            if (get_entity_from_handle(&menu_spawned_entity))
                call_native_int(NATIVE_DETACH_ENTITY, &menu_spawned_entity, 4, 1, 1, 0);
            if (((value_212 != 0) & (uint8)value_192) != 0) {
                if (get_entity_from_handle(&menu_spawned_entity) == value_202)
                    menu_spawned_entity = 0u;
                if (!get_entity_from_handle(&menu_spawned_entity)) {
                    nearest_vehicle = find_nearest_vehicle((float *)&value_300, &job_entity_2, 0, &wide_25, vector_80.m128_i64[0], 0, 0.0);
                    if (nearest_vehicle) {
                        nearest_vehicle_2 = nearest_vehicle;
                        if ((uint8)(AT(uint8, nearest_vehicle, 250) - 12) >= 3u &&
                            (uint32)is_entity_excluded_from_effects(nearest_vehicle) &&
                            !(uint32)is_entity_in_attached_list(nearest_vehicle_2) &&
                            (float)((float)((float)(job_entity_2.m256_f32[0] - *(float *)&value_300) *
                                            (float)(job_entity_2.m256_f32[0] - *(float *)&value_300)) +
                                    (float)((float)(job_entity_2.m256_f32[1] - *((float *)&value_300 + 1)) *
                                            (float)(job_entity_2.m256_f32[1] - *((float *)&value_300 + 1)))) < 400.0) {
                            get_entity_script_handle(nearest_vehicle_2, &menu_spawned_entity);
                        }
                    }
                }
                if (get_entity_from_handle(&menu_spawned_entity) && (uint32)is_valid_pointer(vector_82.m128_i64[0])) {
                    amount_48 = *(float *)(vector_82.m128_u64[0] + 68);
                    amount_49 = *(float *)(vector_82.m128_u64[0] + 72);
                    *(uint128 *)&current_menu_saved_position_one[16] = *(uint128 *)vector_76.m256_f32;
                    *(uint128 *)current_menu_saved_position_one = menu_spawned_entity;
                    *(uint64 *)&current_menu_saved_position_one[32] = -1;
                    for (i6 = 40; i6 != 112; i6 += 8)
                        *(uint64 *)&current_menu_saved_position_one[i6] = 0;
                    if (value_212 == 1) {
                        LOW32(amount_50) = AS_UINT32(amount_48 + 3.0) ^ vector_81.m128_i32[0];
                    } else if (value_212 == 3) {
                        amount_50 = amount_48 + 3.0;
                    } else {
                        amount_50 = 0.0;
                    }
                    if (value_212 == 2)
                        amount_56 = amount_49 + 0.80000001;
                    else
                        amount_56 = 0.60000002;
                    *(uint32 *)&current_menu_saved_position_one[40] = 0;
                    *(float *)&current_menu_saved_position_one[44] = amount_50;
                    *(float *)&current_menu_saved_position_one[48] = amount_56;
                    vector_48.m128_u64[0] = 0;
                    memset(&current_menu_saved_position_one[52], 0, 20);
                    value_299 = 2;
                    call_native_with_result(NATIVE_ATTACH_ENTITY_TO_ENTITY, current_menu_saved_position_one, 14, 0);
                    spawn_offset_value_a = value_212;
                    goto LABEL_1075;
                }
                text_20 = "No car within 20 m (mission, personal cars, trains skipped)";
            LABEL_1073:
                text_21 = translate_text(text_20);
                set_game_text_translated(text_21);
            } else if (value_212) {
                text_20 = "Get in a vehicle first";
                goto LABEL_1073;
            }
            vector_48.m128_u64[0] = 0;
            menu_spawned_entity = 0u;
            menu_options_int_2f4ab0 = 0;
            spawn_offset_value_a = 0;
        }
    LABEL_1075:
        if (!is_weapon_effect_object_on) {
            LOW32(menu_options_long_2f4aec) = 0;
            goto LABEL_1146;
        }
        text_22 = "Come to me: cancelled";
        if ((uint32)menu_options_long_2f4aec)
            goto LABEL_1077;
        if (!get_entity_from_handle(&weapon_effect_target)) {
        LABEL_1089:
            if (!(uint32)menu_options_long_2f4aec) {
                text_22 = "Come to me: timed out";
                if (!get_entity_from_handle(&weapon_effect_target))
                    text_22 = "Come to me: the car is gone";
            }
        LABEL_1077:
            text_23 = translate_text(text_22);
            cancel_weapon_effect_state(text_23);
            current_is_weapon_effect_object_on = is_weapon_effect_object_on;
        LABEL_1078:
            LOW32(menu_options_long_2f4aec) = 0;
            if (!current_is_weapon_effect_object_on)
                goto LABEL_1146;
            if (current_is_weapon_effect_object_on != 1)
                goto LABEL_1125;
            vector_48.m128_u64[0] = 0;
            memset(current_menu_saved_position_one, 0, 32);
            *(uint64 *)job_entity_2.m256_f32 = weapon_effect_model_request;
            *(uint64 *)&job_entity_2.m256_f32[2] = (uint32)menu_options_int_2f4b28;
            call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &job_entity_2, 2u, current_menu_saved_position_one);
            if ((current_menu_saved_position_one[0] & 1) != 0 && (uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, -1171422140)) {
                is_weapon_effect_object_on = 2;
            } else {
                value_215 = 600;
                value_216 = ++HIGH32(menu_options_long_2f4aec);
                if (!is_frame_rate_high)
                    value_215 = 300;
                if (value_216 > value_215) {
                    text_24 = translate_text("Come to me: the driver model did not load");
                    cancel_weapon_effect_state(text_24);
                }
                if (is_weapon_effect_object_on != 2)
                    goto LABEL_1146;
            }
            HIGH32(menu_options_long_2f4aec) = 0;
            goto LABEL_1146;
        }
        current_is_weapon_effect_object_on = is_weapon_effect_object_on;
        if (is_weapon_effect_object_on != 2)
            goto LABEL_1078;
        value_213 = 1200;
        value_214 = ++HIGH32(menu_options_long_2f4aec);
        if (!is_frame_rate_high)
            value_213 = 600;
        if (value_214 > value_213)
            goto LABEL_1089;
        LOW32(menu_options_long_2f4aec) = 0;
    LABEL_1125:
        game_global_pointer_3 = (uint128 *)read_game_global_pointer(GAME_E0DBCB0);
        entity_24 = get_entity_from_handle(&weapon_effect_target);
        item_table_index = find_item_table_index(0x4C526F3BBA2D8444uLL);
        current_is_weapon_effect_object_on_2 = is_weapon_effect_object_on;
        if (is_weapon_effect_object_on == 2) {
            if (has_free_task_slots() && (uint32)is_entity_vehicle(entity_24)) {
                if (game_global_pointer_3 != 0 && item_table_index != 0 &&
                    (uint32)get_vehicle_seat_occupant(entity_24, 0, value_218) == 0x1FFFF) {
                    get_entity_coords_2d(entity_24, job_entity_2.m256_f32);
                    vector_64.m128_i32[0] = -1071644672;
                    vector_64.m128_i32[1] = -1071644672;
                    vector_64.m128_i32[2] = -1071644672;
                    vector_64.m128_i32[3] = -1071644672;
                    job_entity_2.m256_f32[2] = AT(float, entity_24, 120) + 1.0;
                    vector_48 = (Vec128)AT(uint64, entity_24, 64);
                    *(uint64 *)job_entity_2.m256_f32 =
                        v_fmadd213ps(vector_64, vector_48, (Vec128) * (uint64 *)job_entity_2.m256_f32).m128_u64[0];
                    explosion = create_explosion(item_table_index, &job_entity_2, game_global_pointer_3, &weapon_effect_model_request);
                    game_2EEE7D0(&weapon_effect_model_request);
                    call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, -1171422140);
                    is_weapon_effect_object_on = 3;
                    if (explosion) {
                        get_entity_script_handle(explosion, &weapon_effect_entity);
                        vector_48.m128_u64[0] = weapon_effect_entity;
                        *(uint128 *)current_menu_saved_position_one = weapon_effect_entity;
                        *(uint128 *)&current_menu_saved_position_one[16] = weapon_effect_target;
                        *(uint64 *)&current_menu_saved_position_one[32] = -1;
                        call_native_with_result(NATIVE_SET_PED_INTO_VEHICLE, current_menu_saved_position_one, 5, 0);
                        call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, &weapon_effect_entity, 3, 1, 0, 0);
                        HIGH32(menu_options_long_2f4aec) = 0;
                        value_192 = vector_75.m128_i32[0];
                        menu_action_repeat_at = menu_frame_counter - 1000;
                        LOW32(menu_options_long_2f4b18) = 1315859240;
                        goto LABEL_1146;
                    }
                    text_27 = "Come to me: the driver could not be created";
                } else {
                    text_27 = "Someone is driving it";
                    if ((uint32)get_vehicle_seat_occupant(entity_24, 0, value_218) == 0x1FFFF)
                        text_27 = "Come to me: no driver model";
                }
                text_28 = translate_text(text_27);
                cancel_weapon_effect_state(text_28);
                value_192 = vector_75.m128_i32[0];
                goto LABEL_1146;
            }
            current_is_weapon_effect_object_on_2 = is_weapon_effect_object_on;
        }
        value_192 = vector_75.m128_i32[0];
        if (current_is_weapon_effect_object_on_2 == 3) {
            value_219 = ++HIGH32(menu_options_long_2f4aec);
            value_220 = 15;
            if (is_frame_rate_high)
                value_220 = 30;
            if (!(value_219 % value_220)) {
                get_ped_vehicle((int128 *)&model_hash_4, &job_entity_2);
                get_entity_coords_2d(entity_24, (float *)&wide_25);
                vector_48.m128_u64[0] = (uint32)wide_25;
                vector_79.m128i_i32[0] = DWORD1(wide_25);
                vector_81.m128_i32[0] = wide_25;
                vector_83 = (Vec128)value_289;
                if (!get_entity_from_handle(&weapon_effect_entity))
                    goto LABEL_1142;
                LOW32(value_221) = vector_83.m128_i32[1];
                HIGH32(value_221) = vector_83.m128_i32[1];
                vector_48.m128_u64[0] = value_221;
                if ((float)((float)((float)(vector_81.m128_f32[0] - vector_83.m128_f32[0]) *
                                    (float)(vector_81.m128_f32[0] - vector_83.m128_f32[0])) +
                            (float)((float)(*(float *)vector_79.m128i_i32 - vector_83.m128_f32[1]) *
                                    (float)(*(float *)vector_79.m128i_i32 - vector_83.m128_f32[1]))) < 144.0)
                    goto LABEL_1142;
                value_222 = 5400;
                if (!is_frame_rate_high)
                    value_222 = 2700;
                if (HIGH32(menu_options_long_2f4aec) > value_222 || *(uint128 *)job_entity_2.m256_f32 == weapon_effect_target) {
                LABEL_1142:
                    cancel_weapon_effect_state(0);
                } else {
                    vector_48.m128_f32[0] = (float)((float)(vector_83.m128_f32[0] - *(float *)&menu_options_long_2f4b18) *
                                                    (float)(vector_83.m128_f32[0] - *(float *)&menu_options_long_2f4b18)) +
                                            (float)((float)(vector_83.m128_f32[1] - *((float *)&menu_options_long_2f4b18 + 1)) *
                                                    (float)(vector_83.m128_f32[1] - *((float *)&menu_options_long_2f4b18 + 1)));
                    if (vector_48.m128_f32[0] > 625.0) {
                        value_271 = 180;
                        if (!is_frame_rate_high)
                            value_271 = 90;
                        if (menu_frame_counter - menu_action_repeat_at > value_271) {
                            if ((uint32)is_entity_vehicle(entity_24)) {
                                entity_34 = get_entity_from_handle(&weapon_effect_entity);
                                if ((uint32)is_ped_safe_to_use(entity_34)) {
                                    if (has_free_task_slots()) {
                                        value_272 = value_290;
                                        *(uint128 *)current_menu_saved_position_one = weapon_effect_entity;
                                        *(uint128 *)&current_menu_saved_position_one[16] = weapon_effect_target;
                                        for (i7 = 32; i7 != 72; i7 += 8)
                                            *(uint64 *)&current_menu_saved_position_one[i7] = 0;
                                        value_274 = value_272;
                                        value_273 = vector_83.m128_u64[0];
                                        vector_48.m128_i32[2] = value_274;
                                        vector_48.m128_i32[3] = 0;
                                        *(Vec128 *)&current_menu_saved_position_one[32] = vector_48;
                                        *(uint64 *)&current_menu_saved_position_one[48] = 1097859072;
                                        *(uint64 *)&current_menu_saved_position_one[56] = 1065091;
                                        *(uint64 *)&current_menu_saved_position_one[64] = 1090519040;
                                        call_native_with_result(GAME_6D33F10, current_menu_saved_position_one, 9, 0);
                                        vector_48.m128_u64[0] = vector_83.m128_u64[0];
                                        menu_options_long_2f4b18 = vector_83.m128_u64[0];
                                        menu_action_repeat_at = menu_frame_counter;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    LABEL_1146:
        if (value_192 && menu_options_int_2f4aa0 && !menu_options_int_2f4a64) {
            value_224 = 90;
            if (!is_frame_rate_high)
                value_224 = 45;
            if (menu_frame_counter - menu_options_int_2f4dfc > value_224) {
                vector_48.m128_u64[0] = (uint32)menu_options_int_2f4df4;
                if (*(float *)&menu_options_int_2f4df4 > 12.0) {
                    vector_48.m128_f32[0] = *(float *)&menu_options_int_2f4df4 - *(float *)&wide_24;
                    if ((float)(*(float *)&menu_options_int_2f4df4 - *(float *)&wide_24) > 8.0) {
                        if ((uint32)is_valid_pointer(vector_82.m128_i64[0])) {
                            vector_48 = (Vec128) * (uint32 *)(vector_82.m128_u64[0] + 68);
                            vector_48.m128_f32[0] = vector_48.m128_f32[0] + 1.5;
                            vector_83 = vector_48;
                            memset(current_menu_saved_position_one, 0, 64);
                            menu_options_int_2f4dfc = menu_frame_counter;
                            force_portal_entities_opaque((int128 *)&model_hash_4, (int128 *)&vector_76);
                            vector_65 = (Vec128)*pointer_14;
                            vector_48.m128_u64[0] = *(uint32 *)(vector_80.m128_u64[0] + 88);
                            vector_65.m128_i32[1] = *(uint32 *)(vector_80.m128_u64[0] + 84);
                            vector_48.m128_f32[0] = (float)(vector_83.m128_f32[0] * vector_48.m128_f32[0]) + amount_58;
                            vector_66.m128_i32[0] = vector_83.m128_i32[0];
                            vector_66.m128_i32[1] = vector_83.m128_i32[0];
                            vector_66.m128_i32[2] = vector_83.m128_i32[0];
                            vector_66.m128_i32[3] = vector_83.m128_i32[0];
                            *(uint64 *)current_menu_saved_position_one = v_fmadd213ps(vector_66, vector_65, (Vec128)value_300).m128_u64[0];
                            *(uint64 *)&current_menu_saved_position_one[8] = vector_48.m128_u32[0];
                            *(Vec256 *)&current_menu_saved_position_one[16] = menu_options_block_244a40;
                            *(uint64 *)&current_menu_saved_position_one[48] = 0;
                            *(uint64 *)&current_menu_saved_position_one[56] = 1065353216;
                            call_native_with_result(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, current_menu_saved_position_one, 8, 0);
                        }
                    }
                }
            }
        }
        if (!is_frame_rate_high || (menu_frame_counter & 1) != 0) {
            vector_48.m128_u64[0] = 0;
            if (value_192 && menu_options_int_2f4aa0) {
                if (menu_frame_counter - menu_options_int_2f4df8 <= 3 * (uint32)(is_frame_rate_high != 0) + 3)
                    LOW32(wide_24) = 0;
                vector_48.m128_u64[0] = (uint32)wide_24;
            }
            menu_options_int_2f4df4 = vector_48.m128_i32[0];
        }
        if (is_player_control_blocked && (uint32)menu_options_block_2f4e34)
            LOW32(menu_options_block_2f4e34) = menu_frame_counter | 1;
        pointer_12 = &menu_options_block_2f4e34;
        for (i8 = 0; i8 != 2; ++i8) {
            if (*(uint32 *)pointer_12) {
                if (integrity_block_frame)
                    goto LABEL_1167;
                value_223 = 90;
                if (!is_frame_rate_high)
                    value_223 = 45;
                if (menu_frame_counter - *(uint32 *)pointer_12 > value_223)
                LABEL_1167:
                    restore_entity_alpha(i8);
            }
            pointer_12 = (int128 *)((char *)pointer_12 + 24);
        }
    LABEL_1169:
        update_weapon_effects(*(double *)vector_48.m128_u64);
        update_world_options();
        update_spawned_particle_effects();
        update_scripted_cameras(*(double *)vector_48.m128_u64);
        memset(current_menu_saved_position_one, 0, 32);
        *(uint64 *)vector_76.m256_f32 = 0x3F80000000000000LL;
        if (integrity_block_frame) {
            if (!menu_options_int_2f4be4) {
                menu_options_int_2f4be4 = 1;
                reset_gun_effect_state();
            }
            goto LABEL_1232;
        }
        menu_options_int_2f4be4 = 0;
        if (!(uint32)get_player_position((int128 *)&vector_74, &job_entity_2))
            goto LABEL_1232;
        get_player_facing_direction(&vector_76);
        get_ped_vehicle((int128 *)&vector_74, current_menu_saved_position_one);
        entity_25 = get_entity_from_handle(current_menu_saved_position_one);
        entity_26 = get_entity_from_handle(&ymmword_2F4BB0.m256_f32[4]);
        if (HIGH32(gun_effect_state_words)) {
            if (menu_frame_counter - HIGH32(gun_effect_state_words) >= 0) {
                HIGH32(gun_effect_state_words) = 0;
                if (entity_26 != 0 && entity_26 == entity_25 &&
                    (call_native_int(NATIVE_IS_ENTITY_VISIBLE, (int128 *)&vector_74, 2, 0, 0, 0) & 1) == 0) {
                    release_gun_held_entity();
                    int_2f4be8 = 0;
                    text_29 = translate_text("Disguise hid me too: off");
                    set_game_text_translated(text_29);
                    text_30 = translate_text("Disguise hid me too: off");
                    show_refusal_message(text_30);
                }
            }
        }
        if (int_2f4be8) {
            if (*(uint128 *)&ymmword_2F4BB0.m256_f32[4] == 0) {
                if (entity_25) {
                    *(uint128 *)&ymmword_2F4BB0.m256_f32[4] = *(uint128 *)current_menu_saved_position_one;
                } else {
                    int_2f4be8 = 0;
                    text_31 = translate_text("Get in a vehicle");
                    set_game_text_translated(text_31);
                    text_32 = translate_text("Get in a vehicle");
                    show_refusal_message(text_32);
                }
            } else if (entity_26 && (!entity_25 || entity_25 == entity_26)) {
                current_gun_effect_kind = gun_effect_kind;
                if (gun_effect_kind == gun_effect_menu_choice + 1 && gun_effect_stage != 4) {
                    if (!get_entity_from_handle(&gun_held_entities))
                        goto LABEL_1183;
                    current_gun_effect_kind = gun_effect_kind;
                }
                if (current_gun_effect_kind == gun_effect_menu_choice + 1) {
                    if (int_2f4bd4 != carry_attach_mode && get_entity_from_handle(&gun_held_entities) && !(uint32)attach_carried_entity())
                        goto LABEL_1183;
                } else if (!gun_effect_stage) {
                    delete_gun_attached_object();
                    vector_69.m128_i32[0] = -1061158912;
                    vector_69.m128_i32[1] = -1061158912;
                    vector_69.m128_i32[2] = -1061158912;
                    vector_69.m128_i32[3] = -1061158912;
                    vector_70 =
                        v_fmadd213ps(vector_69, (Vec128) * (uint64 *)vector_76.m256_f32, (Vec128) * (uint64 *)job_entity_2.m256_f32);
                    *(uint64 *)vector_77.m256_f32 = vector_70.m128_u64[0];
                    vector_77.m256_f32[2] = job_entity_2.m256_f32[2] + -0.89999998;
                    if (gun_effect_stage ||
                        (vector_83 = vector_70,
                         text_36 = (char *)&data_279520 + 16 * (uint32)menu_options_data_27e3ed[gun_effect_menu_choice],
                         value_281 = *(uint64 *)text_36,
                         !(uint32)queue_object_spawn(*(uint64 *)text_36, &vector_77, 0, 0, &data_2792d0[*((uint16 *)text_36 + 4)]))) {
                        value_269 = 600;
                        value_270 = ++gun_effect_wait_count;
                        if (!is_frame_rate_high)
                            value_269 = 300;
                        if (value_270 >= value_269) {
                            gun_effect_wait_count = 0;
                            text_35 = translate_text("Spawn queue full for 10 s");
                            show_refusal_message(text_35);
                            release_gun_held_entity();
                            int_2f4be8 = 0;
                        }
                    } else {
                        gun_effect_stage = 4;
                        menu_options_long_2f4ba0 = value_281;
                        gun_object_slot_cursor = spooner_slot_cursor;
                        menu_options_int_2f4b98 = 0;
                        menu_reference_position = vector_83.m128_u64[0];
                        gun_effect_wait_count = 0;
                        gun_effect_kind = gun_effect_menu_choice + 1;
                    }
                }
            } else {
            LABEL_1183:
                release_gun_held_entity();
                int_2f4be8 = 0;
            }
        } else if (*(uint128 *)&ymmword_2F4BB0.m256_f32[4] != 0) {
            release_gun_held_entity();
        }
        current_gun_object_slot_cursor = gun_object_slot_cursor;
        if (spooner_slot_cursor - gun_object_slot_cursor < 0) {
            current_gun_object_slot_cursor = spooner_slot_cursor;
            gun_object_slot_cursor = spooner_slot_cursor;
        }
        tracked_entity_slot = 0;
        value_225 = -current_gun_object_slot_cursor;
        while (gun_effect_stage) {
            if (current_gun_object_slot_cursor == spooner_slot_cursor || (uint32)(value_225 + spooner_slot_cursor) > 0x20) {
                gun_object_slot_cursor = spooner_slot_cursor;
                break;
            }
            pointer_13 = (int128 *)(spawned_entity_handles + 16 * (current_gun_object_slot_cursor & 0x1Fu));
            entity_27 = get_entity_from_handle(pointer_13);
            if (entity_27) {
                entity_28 = entity_27;
                if (get_model_hash_by_handle(pointer_13) == menu_options_long_2f4ba0) {
                    get_entity_coords_2d(entity_28, model_hash_4.m256_f32);
                    if ((float)((float)((float)(model_hash_4.m256_f32[0] - *(float *)&menu_reference_position) *
                                        (float)(model_hash_4.m256_f32[0] - *(float *)&menu_reference_position)) +
                                (float)((float)(model_hash_4.m256_f32[1] - *((float *)&menu_reference_position + 1)) *
                                        (float)(model_hash_4.m256_f32[1] - *((float *)&menu_reference_position + 1)))) < 9.0)
                        tracked_entity_slot = pointer_13;
                }
            }
            ++current_gun_object_slot_cursor;
            --value_225;
        }
        if (tracked_entity_slot) {
            gun_effect_stage = 0;
            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot, 3, 0, 0, 0);
            *(uint128 *)ymmword_2F4BB0.m256_f32 = *tracked_entity_slot;
            if (!(uint32)gun_effect_state_words) {
                value_226 = 0;
                if ((call_native_int(NATIVE_IS_ENTITY_VISIBLE, (int128 *)&ymmword_2F4BB0.m256_f32[4], 2, 0, 0, 0) & 1) != 0) {
                    if ((call_native_int(NATIVE_IS_ENTITY_VISIBLE, (int128 *)&vector_74, 2, 0, 0, 0) & 1) != 0)
                        value_226 = menu_frame_counter + 15;
                    HIGH32(gun_effect_state_words) = value_226;
                    call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)&ymmword_2F4BB0.m256_f32[4], 3, 0, 0, 0);
                    LOW32(gun_effect_state_words) = 1;
                }
            }
            if ((uint32)attach_carried_entity()) {
                call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)&gun_held_entities, 3, 1, 0, 0);
                add_to_spawned_list(&gun_held_entities);
                play_ui_sound(3);
            } else {
                release_gun_held_entity();
                int_2f4be8 = 0;
                show_refusal_message(0);
            }
        }
        if (gun_effect_stage) {
            value_227 = 1800;
            value_228 = ++menu_options_int_2f4b98;
            if (!is_frame_rate_high)
                value_227 = 900;
            if (value_228 > value_227) {
                gun_effect_stage = 0;
                text_33 = translate_text("The prop did not spawn in 30 s");
                show_refusal_message(text_33);
                release_gun_held_entity();
                int_2f4be8 = 0;
            }
        }
    LABEL_1232:
        vector_67.m128_i32[0] = 0;
        memset(&vector_76, 0, sizeof(vector_76));
        if (!(uint32)get_player_position((int128 *)&model_hash_4, &model_hash_5))
            goto LABEL_1346;
        game_global_pointer_4 = read_game_global_pointer(GAME_DC27180);
        current_job_spawn_shared_state = job_spawn_shared_state;
        game_global_pointer_5 = game_global_pointer_4;
        value_229 = *(uint32 *)job_spawn_shared_state;
        if (*(uint32 *)job_spawn_shared_state) {
            if (!game_global_pointer_5)
                goto LABEL_1241;
            value_230 = AT(uint64, game_global_pointer_5, 32);
            value_231 = AT(uint32, game_global_pointer_5, 12);
            if (value_230 == 0 || value_231 >= 0x401)
                goto LABEL_1241;
            value_232 = AT(uint32, game_global_pointer_5, 8);
            if (value_229 == 1) {
                if (AT(uint32, job_spawn_shared_state, 8))
                    goto LABEL_1241;
            }
            value_233 = 1200;
            value_234 = AT(uint32, job_spawn_shared_state, 12) + 1;
            AT(uint32, job_spawn_shared_state, 12) = value_234;
            if (!is_frame_rate_high)
                value_233 = 600;
            if (value_234 > value_233) {
            LABEL_1241:
                remove_bodyguard_group();
            } else {
                value_238 = value_231;
                if (value_229 == 1) {
                    menu_spawn_result_value = 0;
                    value_239 = value_231;
                    text_34 = (char *)value_230;
                    memset((Vec256 *)&menu_spawn_parameters, 0, 0xB0u);
                    memset(menu_spawn_result_buffer, 0, sizeof(menu_spawn_result_buffer));
                    menu_spawn_parameters = AT(uint64, current_job_spawn_shared_state, 16);
                    menu_options_int_2f536c = -1;
                    menu_options_int_2f5370 = AT(uint32, current_job_spawn_shared_state, 24);
                    menu_options_int_2f5374 = AT(uint32, current_job_spawn_shared_state, 28);
                    menu_options_int_2f5378 = AT(uint32, current_job_spawn_shared_state, 32);
                    vector_67.m128_i32[0] = AT(uint32, current_job_spawn_shared_state, 36);
                    menu_options_int_2f5380 = vector_67.m128_i32[0];
                    menu_options_byte_2f538a = 1;
                    menu_options_byte_2f5395 = 1;
                    menu_options_int_2f53a4 = 1077936128;
                    memcpy((uint128 *)(current_job_spawn_shared_state + 40), text_34, 4 * value_239);
                    value_240 = game_71DD370(&menu_spawn_parameters, menu_spawn_result_buffer, &menu_spawn_result_value);
                    if (menu_spawn_result_value != 1) {
                        if (menu_spawn_result_value != 5 || value_240 == -1)
                            goto LABEL_1241;
                        current_job_spawn_shared_state_2 = job_spawn_shared_state;
                        *(uint32 *)job_spawn_shared_state = 2;
                        AT(uint32, current_job_spawn_shared_state_2, 12) = 0;
                    }
                } else {
                    value_241 = 0;
                    value_242 = 0;
                    vector_83.m128_u64[0] = value_230;
                    vector_81.m128_u64[0] = value_231;
                    vector_80.m128_u64[0] = value_232;
                    while (value_238 != value_242) {
                        if ((~*(uint32 *)(value_230 + 4 * value_242) & 0x1FFFF) == 0 &&
                            *(uint32 *)(value_230 + 4 * value_242) != *(uint32 *)(current_job_spawn_shared_state + 4 * value_242 + 40)) {
                            value_243 = *(uint64 *)(*(uint64 *)game_global_pointer_5 + value_241 + 32);
                            if (value_243) {
                                if (AT(uint64, value_243, 96) == AT(uint64, current_job_spawn_shared_state, 16)) {
                                    value_244 = value_241 + *(uint64 *)game_global_pointer_5;
                                    get_entity_coords_2d(value_244, (float *)current_menu_saved_position_one);
                                    value_232 = vector_80.m128_u64[0];
                                    value_238 = vector_81.m128_u64[0];
                                    value_230 = vector_83.m128_u64[0];
                                    vector_67.m128_f32[0] =
                                        *(float *)current_menu_saved_position_one - AT(float, current_job_spawn_shared_state, 24);
                                    if ((float)((float)(vector_67.m128_f32[0] * vector_67.m128_f32[0]) +
                                                (float)((float)(*(float *)&current_menu_saved_position_one[4] -
                                                                AT(float, current_job_spawn_shared_state, 28)) *
                                                        (float)(*(float *)&current_menu_saved_position_one[4] -
                                                                AT(float, current_job_spawn_shared_state, 28)))) <= 900.0) {
                                        if (AT(uint32, current_job_spawn_shared_state, 8)) {
                                            game_2CCA6B0(value_244);
                                        } else {
                                            get_entity_script_handle(value_244, (int64)&job_slot_entity_handles +
                                                                                    16 * AT(int, current_job_spawn_shared_state, 4));
                                            remember_spawned_car_keys((uint64 *)&job_slot_entity_handles +
                                                                      2 * AT(int, job_spawn_shared_state, 4));
                                        }
                                        clear_invalid_global();
                                        goto LABEL_1241;
                                    }
                                }
                            }
                        }
                        ++value_242;
                        value_241 += value_232;
                    }
                }
            }
        }
        if (ped_spawn_request_state == 3) {
            game_global_pointer_6 = read_game_global_pointer(GAME_E0DBCB0);
            item_table_index_2 = find_item_table_index(ped_spawn_request_model);
            free_bodyguard_slot = find_free_bodyguard_slot();
            if (!game_global_pointer_6 || !item_table_index_2 || free_bodyguard_slot < 0 || (int)ped_spawn_request_target <= 0)
                goto LABEL_1297;
            vector_67.m128_i32[0] = model_hash_5.m128_i32[0];
            vector_68.m128_i32[0] = 0x40000000;
            vector_68.m128_i32[1] = 0x40000000;
            vector_68.m128_i32[2] = 0x40000000;
            vector_68.m128_i32[3] = 0x40000000;
            current_ped_spawn_request_kind = ped_spawn_request_kind;
            *(uint64 *)&wide_25 =
                v_fmadd213ps(vector_68, (Vec128)AT(uint64, game_global_pointer_6, 80), (Vec128)model_hash_5.m128_u64[0]).m128_u64[0];
            DWORD2(wide_25) = model_hash_5.m128_i32[2];
            entity_29 = 0;
            vector_83.m128_i32[0] = -2;
            vector_81.m128_u64[0] = (uint32)(ped_spawn_request_kind - 1);
            switch (ped_spawn_request_kind) {
            case 1:
                vector_67 =
                    v_addps((Vec128)model_hash_5.m128_u64[0],
                            v_cvtdq2ps((Vec128)v_pmovsxbd((Vec128)menu_options_data_27e3f9[HIGH_INT32(ped_spawn_request_target) % 6])));
                LOW32(amount_54) = vector_67.m128_i32[1];
                HIGH32(amount_54) = vector_67.m128_i32[1];
                vector_80 = vector_67;
                if ((uint32)get_ground_height_at(&wide_27, *(double *)vector_67.m128_u64, amount_54, model_hash_5.m128_f32[2] + 30.0) ==
                    2) {
                    *(uint64 *)&wide_25 = vector_80.m128_u64[0];
                    vector_67.m128_f32[0] = *(float *)&wide_27 + 1.0;
                    *((float *)&wide_25 + 2) = *(float *)&wide_27 + 1.0;
                }
                goto LABEL_1285;
            case 4:
                get_ped_vehicle((int128 *)&model_hash_4, &vector_77);
                vector_83.m128_i32[0] = find_first_free_index(&vector_77);
                if (vector_83.m128_i32[0] <= -2)
                    goto LABEL_1297;
                goto LABEL_1285;
            case 5:
            case 6:
            case 7:
                current_job_slot_entity_handles = (char *)&job_slot_entity_handles;
                value_235 = 16LL * ped_spawn_request_variant;
                goto LABEL_1271;
            case 8:
                DWORD2(wide_25) = int_2ecab8;
                *(uint64 *)&wide_25 = long_2ecab0;
            LABEL_1285:
                entity_29 = 0;
                goto LABEL_1286;
            case 9:
                current_job_slot_entity_handles = (char *)&convoy_car_records;
                value_235 = (int64)ped_spawn_request_variant << 6;
            LABEL_1271:
                entity_29 = get_entity_from_handle(&current_job_slot_entity_handles[value_235]);
                if ((uint32)is_entity_vehicle(entity_29)) {
                    get_entity_coords_2d(entity_29, (float *)&wide_25);
                    vector_67.m128_f32[0] = AT(float, entity_29, 120) + 1.0;
                    *((float *)&wide_25 + 2) = vector_67.m128_f32[0];
                    value_245 = -1;
                    if (current_ped_spawn_request_kind == 6)
                        value_245 = HIGH32(ped_spawn_request_target) - 1;
                    vector_83.m128_i32[0] = value_245;
                LABEL_1286:
                    explosion_2 =
                        create_explosion(item_table_index_2, &wide_25, (uint128 *)game_global_pointer_6, &ped_spawn_model_request);
                    if (explosion_2) {
                        explosion_3 = explosion_2;
                        value_248 = 24LL * (uint32)free_bodyguard_slot;
                        value_249 = value_248 + menu_job_work_area;
                        get_entity_script_handle(explosion_2, value_248 + menu_job_work_area);
                        current_menu_job_work_area_2 = menu_job_work_area;
                        *(uint8 *)(menu_job_work_area + value_248 + 16) = current_ped_spawn_request_kind;
                        *(uint8 *)(current_menu_job_work_area_2 + value_248 + 17) = ped_spawn_request_variant;
                        *(uint8 *)(current_menu_job_work_area_2 + value_248 + 18) = vector_83.m128_i8[0];
                        *(uint8 *)(current_menu_job_work_area_2 + value_248 + 19) = -1;
                        vector_67.m128_u64[0] =
                            v_paddd((Vec128)(uint64)ped_spawn_request_target, (Vec128)menu_options_block_242420).m128i_u64[0];
                        ped_spawn_request_target = vector_67.m128_u64[0];
                        if (current_ped_spawn_request_kind <= 6 && current_ped_spawn_request_kind != 3 &&
                            current_ped_spawn_request_kind != 5) {
                            value_250 = AT(uint64, explosion_3, 32);
                            if ((uint32)is_valid_pointer(value_250)) {
                                if (AT(uint32, value_250, 612) == -156825994) {
                                    current_bodyguard_handle_list = bodyguard_handle_list;
                                    wide_14 = AT(uint128, bodyguard_handle_list, 16);
                                    wide_16 = AT(uint128, bodyguard_handle_list, 48);
                                    wide_15 = AT(uint128, bodyguard_handle_list, 32);
                                    wide_18 = AT(uint128, bodyguard_handle_list, 80);
                                    wide_17 = AT(uint128, bodyguard_handle_list, 64);
                                    *(uint128 *)current_menu_saved_position_one = *(uint128 *)bodyguard_handle_list;
                                    *(uint128 *)&current_menu_saved_position_one[16] = wide_14;
                                    *(uint128 *)&current_menu_saved_position_one[32] = wide_15;
                                    *(uint128 *)&current_menu_saved_position_one[48] = wide_16;
                                    *(uint128 *)&current_menu_saved_position_one[64] = wide_17;
                                    *(uint128 *)buffer_3 = wide_18;
                                    *(uint64 *)&buffer_3[16] = AT(uint64, bodyguard_handle_list, 96);
                                    *(uint64 *)bodyguard_handle_list = *(uint64 *)value_249;
                                    AT(uint64, current_bodyguard_handle_list, 8) = AT(uint64, value_249, 8);
                                    if (menu_options_int_2cb704) {
                                        give_guard_weapon(0, data_271470[menu_options_int_2cb704]);
                                        current_bodyguard_handle_list = bodyguard_handle_list;
                                    }
                                    AT(uint64, current_bodyguard_handle_list, 96) = *(uint64 *)&buffer_3[16];
                                    wide_19 = *(uint128 *)&current_menu_saved_position_one[16];
                                    vector_67 = *(Vec128 *)current_menu_saved_position_one;
                                    wide_21 = *(uint128 *)&current_menu_saved_position_one[48];
                                    wide_20 = *(uint128 *)&current_menu_saved_position_one[32];
                                    wide_22 = *(uint128 *)buffer_3;
                                    AT(uint128, current_bodyguard_handle_list, 64) = *(uint128 *)&current_menu_saved_position_one[64];
                                    AT(uint128, current_bodyguard_handle_list, 80) = wide_22;
                                    AT(uint128, current_bodyguard_handle_list, 32) = wide_20;
                                    AT(uint128, current_bodyguard_handle_list, 48) = wide_21;
                                    *(Vec128 *)current_bodyguard_handle_list = vector_67;
                                    AT(uint128, current_bodyguard_handle_list, 16) = wide_19;
                                }
                            }
                        }
                        if (entity_29) {
                            get_entity_script_handle(entity_29, &vector_77);
                            call_two_point_native((int128 *)value_249, &vector_77, vector_83.m128_i32[0]);
                            switch (vector_81.m128_i32[0]) {
                            case 0:
                                goto LABEL_1358;
                            case 1:
                                goto LABEL_1370;
                            case 2:
                                goto LABEL_1366;
                            case 3:
                            case 7:
                                goto LABEL_1403;
                            case 4:
                                goto LABEL_1376;
                            case 5:
                                goto LABEL_1377;
                            case 6:
                                goto LABEL_1375;
                            case 8:
                                goto LABEL_1379;
                            default:
                                goto LABEL_1298;
                            }
                        } else {
                            switch (vector_81.m128_i32[0]) {
                            case 0:
                            LABEL_1358:
                                LOW32(value_262) = 1;
                                goto LABEL_1378;
                            case 1:
                            LABEL_1370:
                                memset(&current_menu_saved_position_one[48], 0, 32);
                                *(uint128 *)current_menu_saved_position_one = *(uint128 *)value_249;
                                set_ped_hostile_attributes((uint64 *)value_249);
                                for (i9 = 0;; ++i9) {
                                    value_263 = *(uint64 *)value_249;
                                    value_264 = AT(uint64, value_249, 8);
                                    if (i9 == 8)
                                        break;
                                    call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_263, value_264, data_2447e8[i9],
                                                               1);
                                }
                                call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, value_263, value_264, 1, 0);
                                call_native_with_arguments(NATIVE_FREEZE_ENTITY_POSITION, 3u, *(uint64 *)value_249,
                                                           AT(uint64, value_249, 8), 1, 0);
                                call_native_with_arguments(GAME_6B32640, 4u, *(uint64 *)value_249, AT(uint64, value_249, 8), 1114636288, 0);
                                vector_67.m128_i32[0] = DWORD2(wide_25);
                                *(uint64 *)&current_menu_saved_position_one[16] = wide_25;
                                *(uint64 *)&current_menu_saved_position_one[24] = DWORD2(wide_25);
                                *(uint64 *)&current_menu_saved_position_one[32] = 1114636288;
                                *(uint64 *)&current_menu_saved_position_one[40] = -1;
                                if (has_free_task_slots())
                                    call_native_with_result(GAME_6D32350, current_menu_saved_position_one, 10, (char *)&vector_74);
                                goto LABEL_1298;
                            case 2:
                            LABEL_1366:
                                set_ped_hostile_attributes((uint64 *)value_249);
                                *(uint128 *)current_menu_saved_position_one = *(uint128 *)model_hash_4.m256_f32;
                                *(uint128 *)&current_menu_saved_position_one[16] = 0u;
                                vector_67.m128_i32[0] = 0;
                                vector_74 = AS(Vec128, 0u);
                                *(uint128 *)buffer_2 = 0u;
                                if (is_model_loaded()) {
                                    call_native_with_result(NATIVE_GET_PED_GROUP_INDEX, current_menu_saved_position_one, 2,
                                                            (char *)&vector_74);
                                    vector_67.m128_i32[0] = vector_74.m128_i32[0];
                                    *(uint128 *)current_menu_saved_position_one = *(uint128 *)value_249;
                                    *(Vec128 *)&current_menu_saved_position_one[16] = vector_74;
                                    call_native_with_result(NATIVE_SET_PED_AS_GROUP_MEMBER, current_menu_saved_position_one, 4,
                                                            (char *)&job_entity_2);
                                }
                                if (has_free_task_slots())
                                    give_ped_position_task((int128 *)value_249, &model_hash_4);
                                goto LABEL_1298;
                            case 3:
                                call_two_point_native((int128 *)value_249, &vector_77, vector_83.m128_i32[0]);
                                goto LABEL_1403;
                            case 4:
                            LABEL_1376:
                                *(uint128 *)current_menu_saved_position_one = *(uint128 *)model_hash_4.m256_f32;
                                set_ped_hostile_attributes((uint64 *)value_249);
                                call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, *(uint64 *)value_249, AT(uint64, value_249, 8),
                                                           1, 0);
                                vector_67.m128_i32[0] = wide_25;
                                warp_player_into_seat((int128 *)current_menu_saved_position_one, entity_29, 0,
                                                      AS_DOUBLE((uint64)(uint32)wide_25), AS_DOUBLE((uint64)DWORD1(wide_25)));
                                task_ped_to_aimed_point((int128 *)value_249, &vector_77, &model_hash_5);
                                goto LABEL_1298;
                            case 5:
                            LABEL_1377:
                                value_262 = vector_83.m128_i32[0] != -1;
                            LABEL_1378:
                                setup_bodyguard_attributes((int64 *)value_249, &model_hash_4, value_262);
                                goto LABEL_1298;
                            case 6:
                            LABEL_1375:
                                set_ped_hostile_attributes((uint64 *)value_249);
                                value_265 = *(uint64 *)value_249;
                                value_266 = AT(uint64, value_249, 8);
                                current_bodyguard_weapon_hash = 1;
                                goto LABEL_1380;
                            case 7:
                            LABEL_1403:
                                set_ped_hostile_attributes((uint64 *)value_249);
                                break;
                            case 8:
                            LABEL_1379:
                                set_ped_hostile_attributes((uint64 *)value_249);
                                set_ped_hostile_flags((uint64 *)value_249);
                                value_267 = (int64)ped_spawn_request_variant << 6;
                                *(uint64 *)((char *)&convoy_car_records + value_267 + 16) = *(uint64 *)value_249;
                                value_268 = AT(uint64, value_249, 8);
                                *(uint64 *)((char *)&convoy_car_records + value_267 + 24) = value_268;
                                convoy_option_used_at = menu_frame_counter;
                                call_native_with_arguments(GAME_6C3EC50, 3u, *(uint64 *)value_249, value_268, 1065353216, 0);
                                call_native_with_arguments(GAME_6C52CF0, 3u, *(uint64 *)value_249, AT(uint64, value_249, 8), 1065353216, 0);
                                value_265 = *(uint64 *)value_249;
                                value_266 = AT(uint64, value_249, 8);
                                current_bodyguard_weapon_hash = bodyguard_weapon_hash;
                            LABEL_1380:
                                call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, value_265, value_266,
                                                           current_bodyguard_weapon_hash, 0);
                                break;
                            default:
                                goto LABEL_1298;
                            }
                        }
                        break;
                    }
                    goto LABEL_1297;
                }
                if (!entity_29 && !*(uint32 *)job_spawn_shared_state)
                    goto LABEL_1297;
                value_246 = 1200;
                value_247 = ++ped_spawn_wait_count;
                if (!is_frame_rate_high)
                    value_246 = 600;
                if (value_247 >= value_246)
                    goto LABEL_1297;
                break;
            default:
                goto LABEL_1286;
            }
        } else if (ped_spawn_request_state == 2) {
            if ((call_native_with_arguments(NATIVE_HAS_OUTFIT_REQUEST_LOADED, 2u, ped_spawn_model_request, (uint32)int_2eca90, 0, 0) & 1) !=
                    0 &&
                (uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, ped_spawn_request_model)) {
                ped_spawn_request_state = 3;
                ped_spawn_wait_count = 0;
                goto LABEL_1298;
            }
            value_236 = 600;
            value_237 = ++ped_spawn_wait_count;
            if (!is_frame_rate_high)
                value_236 = 300;
            if (value_237 > value_236)
            LABEL_1297:
                cancel_ped_spawn();
        }
    LABEL_1298:
        if (int_2ecc5c) {
            value_251 = 0;
            if (!(menu_frame_counter % 0x1Eu)) {
                while (value_251 != 5) {
                    value_260 = int_2ecc5c;
                    if (_bittest(&value_260, value_251))
                        delete_job_slot_entity(value_251, &model_hash_4);
                    ++value_251;
                }
            }
        }
        if (menu_options_int_2f4bec && !guard_spawn_state) {
            current_protection_detail_members_2 = &protection_detail_members;
            for (i10 = 0; i10 != 8; ++i10) {
                value_252 = menu_options_int_2f4bec + 255;
                if (_bittest(&value_252, i10)) {
                    if (get_entity_from_handle(current_protection_detail_members_2)) {
                        free_bodyguard_slot_2 = find_free_bodyguard_slot();
                        if (free_bodyguard_slot_2 >= 0) {
                            current_menu_job_work_area_3 = menu_job_work_area;
                            vector_67.m128_i32[0] = 0;
                            value_253 = 24LL * (uint32)free_bodyguard_slot_2;
                            AT(uint64, menu_job_work_area, value_253) = *current_protection_detail_members_2;
                            *(uint64 *)(current_menu_job_work_area_3 + value_253 + 8) = current_protection_detail_members_2[1];
                            *(uint8 *)(current_menu_job_work_area_3 + value_253 + 16) = 1;
                            *(uint128 *)current_protection_detail_members_2 = 0u;
                            setup_bodyguard_attributes((int64 *)(current_menu_job_work_area_3 + value_253), &model_hash_4, 1);
                        }
                    }
                }
                current_protection_detail_members_2 += 2;
            }
            menu_options_int_2f4bec = 0;
        }
        if (menu_frame_counter % 0x1Eu == 15) {
            get_ped_vehicle((int128 *)&model_hash_4, &vector_74);
            value_254 = *(uint128 *)&vector_74 != 0;
            for (i11 = 0; i11 != 768; i11 += 24) {
                vector_67.m128_i32[0] = LOW32(model_hash_4.m256_f32[0]);
                LOW32(value_255) = 2;
                *(uint128 *)current_menu_saved_position_one = AT(uint128, menu_job_work_area, i11);
                *(uint128 *)&current_menu_saved_position_one[16] = *(uint128 *)model_hash_4.m256_f32;
                *(uint64 *)&current_menu_saved_position_one[32] = 0;
                *(uint64 *)&current_menu_saved_position_one[40] = 1097859072;
                value_256 = job_slot_model_bits & (1 << *(uint8 *)(menu_job_work_area + i11 + 17));
                if (!value_256)
                    LOW32(value_255) = value_254;
                if (*(uint8 *)(menu_job_work_area + i11 + 16) == 6 && *(uint8 *)(menu_job_work_area + i11 + 18) == 0xFF) {
                    job_entity = (int128 *)(i11 + menu_job_work_area);
                    entity_30 = get_entity_from_handle((uint64 *)(i11 + menu_job_work_area));
                    if ((uint32)is_ped_table_value_below_five(entity_30)) {
                        if (!value_256 && value_254) {
                            get_ped_vehicle(job_entity, &job_entity_2);
                            value_255 = *(uint128 *)job_entity_2.m256_f32 != 0;
                        }
                        if ((uint32)value_255 != *(char *)(menu_job_work_area + i11 + 19) && has_free_task_slots()) {
                            *(uint8 *)(menu_job_work_area + i11 + 19) = value_255;
                            if ((uint32)value_255) {
                                if ((uint32)value_255 == 2)
                                    call_native_with_result(GAME_6D1EC00, current_menu_saved_position_one, 6, (char *)&vector_76);
                                else
                                    call_native_with_result(GAME_6D26760, current_menu_saved_position_one, 5, (char *)&vector_76);
                            } else if (has_free_task_slots()) {
                                call_native_with_format(NATIVE_TASK_COMBAT_PED, job_entity, data_27d6f0, 8, (int128 *)&model_hash_4);
                            }
                        }
                    }
                }
            }
        }
        if (is_ped_sent_to_point != 1)
            goto LABEL_1345;
        value_257 = 60;
        if (!is_frame_rate_high)
            value_257 = 30;
        if (menu_frame_counter - ped_task_started_at < value_257)
            goto LABEL_1345;
        value_258 = 0;
        value_259 = 0;
        while (2) {
            if (value_258 == 768) {
                ped_task_started_at = menu_frame_counter;
                goto LABEL_1344;
            }
            if (*(uint8 *)(menu_job_work_area + value_258 + 16) != 5 ||
                (entity_31 = get_entity_from_handle((uint64 *)(value_258 + menu_job_work_area)),
                 !(uint32)is_ped_table_value_below_five(entity_31))) {
                value_259 -= 24;
                value_258 += 24;
                continue;
            }
            break;
        }
        ped_task_started_at = menu_frame_counter;
        entity_32 = get_entity_from_handle(&job_slot_entity_handles);
        if (!(uint32)is_entity_vehicle(entity_32) || !(uint32)get_waypoint_position(current_menu_saved_position_one) ||
            (entity_33 = get_entity_from_handle(&job_slot_entity_handles), get_entity_coords_2d(entity_33, vector_74.m128_f32),
             get_entity_speed((int128 *)&job_slot_entity_handles),
             amount_55 = (float)((float)(*(float *)current_menu_saved_position_one - vector_74.m128_f32[0]) *
                                 (float)(*(float *)current_menu_saved_position_one - vector_74.m128_f32[0])) +
                         (float)((float)(*(float *)&current_menu_saved_position_one[4] - vector_74.m128_f32[1]) *
                                 (float)(*(float *)&current_menu_saved_position_one[4] - vector_74.m128_f32[1])),
             amount_55 < 900.0)) {
        LABEL_1344:
            is_ped_sent_to_point = 0;
            goto LABEL_1345;
        }
        value_261 = menu_options_byte_2f4cb2;
        if (vector_67.m128_f32[0] > 5.0)
            value_261 = 0;
        menu_options_byte_2f4cb2 = value_261;
        current_ped_task_result_flag = ped_task_result_flag + 1;
        if (vector_67.m128_f32[0] >= 2.0)
            current_ped_task_result_flag = 0;
        ped_task_result_flag = current_ped_task_result_flag;
        if (!byte_2f4cb3) {
            vector_83.m128_f32[0] = (float)((float)(*(float *)current_menu_saved_position_one - vector_74.m128_f32[0]) *
                                            (float)(*(float *)current_menu_saved_position_one - vector_74.m128_f32[0])) +
                                    (float)((float)(*(float *)&current_menu_saved_position_one[4] - vector_74.m128_f32[1]) *
                                            (float)(*(float *)&current_menu_saved_position_one[4] - vector_74.m128_f32[1]));
            if ((uint32)get_ground_height_at((int64)&job_entity_2, AS_DOUBLE((uint64) * (uint32 *)current_menu_saved_position_one),
                                             AS_DOUBLE((uint64) * (uint32 *)&current_menu_saved_position_one[4]), 1500.0) == 2) {
                write_log_line("chauffeur: waypoint ground streamed in, task again");
                current_menu_job_work_area_4 = menu_job_work_area;
                goto LABEL_1427;
            }
            amount_55 = vector_83.m128_f32[0];
            current_ped_task_result_flag = ped_task_result_flag;
        }
        if ((uint8)current_ped_task_result_flag >= 3u) {
            vector_83.m128_f32[0] = amount_55;
            if (has_free_task_slots()) {
                value_275 = menu_options_byte_2f4cb2 + 1;
                menu_options_byte_2f4cb2 = value_275;
                value_276 = (int)sqrtf(vector_83.m128_f32[0]);
                if (value_275 < 5u) {
                    write_log_line("chauffeur: stuck 3 s (%d m to go), try %d", value_276, value_275);
                    call_native_int(NATIVE_SET_VEHICLE_HANDBRAKE, (int128 *)&job_slot_entity_handles, 3, 0, 0, 0);
                    call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, (int128 *)&job_slot_entity_handles, 5, 1, 1, 0);
                    current_menu_job_work_area_4 = menu_job_work_area;
                LABEL_1427:
                    task_ped_to_aimed_point((int128 *)(current_menu_job_work_area_4 - value_259), &job_slot_entity_handles, &model_hash_5);
                } else {
                    is_ped_sent_to_point = 0;
                    write_log_line("chauffeur: stuck after 4 tries, %d m to go", value_276);
                }
            }
        }
    LABEL_1345:
        update_auto_drive_task((int128 *)&model_hash_4, &model_hash_5);
    LABEL_1346:
        queued_pad_action = weapon_effect_flags;
        result = (uint32)menu_frame_counter;
        queued_vehicle_action_at = menu_frame_counter;
        weapon_effect_flags = 0;
        return result;
    case 3:
        if ((uint8)value_1 == 2) {
            if ((uint32)give_parachute())
                goto LABEL_208;
            text_4 = "You already have a parachute";
            if (!get_player_inventory())
                text_4 = "No player inventory";
        } else {
            if ((uint8)value_1 == 6) {
                if (AT(uint32, weapon_shared_state, 44)) {
                    text_6 = "Save loadout: Restore loadout is still running";
                } else {
                    if (!(uint32)get_player_position((int128 *)current_menu_saved_position_one, &job_entity_2))
                        goto LABEL_368;
                    vector_83.m128_u64[0] = AT(uint64, weapon_shared_state, 80);
                    memcpy(&vector_74, (char *)(weapon_shared_state + 56), sizeof(vector_74));
                    value_22 = 0;
                    memset((Vec256 *)(weapon_shared_state + 56), 0, 0x10u);
                    pointer_2 = (uint32 *)&data_26f930;
                    AT(uint64, weapon_shared_state, 80) = get_model_hash_by_handle(current_menu_saved_position_one);
                    value_23 = 0;
                    while (value_22 != 111) {
                        if ((uint32)is_entity_query_true((int128 *)current_menu_saved_position_one, *pointer_2)) {
                            ++value_23;
                            *(uint32 *)(weapon_shared_state + 4LL * ((uint32)value_22 >> 5) + 56) |= 1 << value_22;
                        }
                        ++value_22;
                        pointer_2 += 7;
                    }
                    if (value_23) {
                        *(uint8 *)format_string(&menu_options_data_2f4c30, &menu_options_data_2f4c6f, "Loadout saved: %d weapons",
                                                value_23) = 0;
                        set_game_text_translated(&menu_options_data_2f4c30);
                        goto LABEL_208;
                    }
                    current_weapon_shared_state_3 = weapon_shared_state;
                    memcpy((uint128 *)(weapon_shared_state + 56), (char *)&vector_74, 0x10u);
                    AT(uint64, current_weapon_shared_state_3, 80) = vector_83.m128_u64[0];
                    text_6 = "Save loadout: no weapons owned, the saved set is kept";
                }
            } else {
                if ((uint8)value_1 != 7)
                    goto LABEL_368;
                value_5 = 0;
                for (i12 = 0; i12 != 4; ++i12) {
                    value_6 = *(uint32 *)(weapon_shared_state + 4 * i12 + 56) != 0;
                    value_5 |= value_6;
                }
                if (value_5) {
                    if (AT(uint32, weapon_shared_state, 44)) {
                        text_6 = "Restore loadout: still running";
                    } else {
                        if ((uint32)get_player_position((int128 *)current_menu_saved_position_one, &job_entity_2)) {
                            model_hash = get_model_hash_by_handle(current_menu_saved_position_one);
                            current_weapon_shared_state_2 = weapon_shared_state;
                            if (model_hash == AT(uint64, weapon_shared_state, 80)) {
                                AT(uint64, weapon_shared_state, 44) = 1;
                                AT(uint32, current_weapon_shared_state_2, 72) = 0;
                                goto LABEL_368;
                            }
                        }
                        text_6 = "Restore loadout: it belongs to another character, switch back first";
                    }
                } else {
                    text_6 = "Restore loadout: save one first";
                }
            }
            text_12 = translate_text(text_6);
            set_game_text_translated(text_12);
        LABEL_231:
            text_4 = text_6;
        }
        goto LABEL_232;
    case 4:
        if ((uint8)value_1 != 3)
            goto LABEL_366;
        if ((uint32)get_player_position((int128 *)current_menu_saved_position_one, &vector_74)) {
            AT(uint32, world_options_shared, 1172) = 10;
            goto LABEL_208;
        }
        text_4 = "No player position";
        goto LABEL_232;
    case 5:
        handle_face_and_effect_action((uint8)value_1);
        goto LABEL_368;
    case 6:
        finish_effect_action((uint8)value_1);
        goto LABEL_368;
    case 8:
        memset(&job_entity_2, 0, sizeof(job_entity_2));
        if (!(uint32)get_player_position((int128 *)&model_hash_4, &model_hash_5))
            goto LABEL_368;
        switch ((char)value_1) {
        case 1:
            if (menu_options_int_2f4c90)
                value_40 = 2LL * (menu_options_int_2f4c90 == 1) + 1;
            else
                value_40 = 5;
            value_28 = data_279d70[value_40];
            value_27 = (uint32)menu_options_int_2cb5ec;
            goto LABEL_282;
        case 2:
            remove_job_entities_by_mask(66);
            if (ped_spawn_request_state && (ped_spawn_request_kind == 6 || ped_spawn_request_kind == 1))
                cancel_ped_spawn();
            if (*(uint32 *)job_spawn_shared_state)
                value_41 = AT(uint32, job_spawn_shared_state, 4) != 0;
            else
                LOW32(value_41) = 0;
            value_63 = 1;
            AT(uint32, job_spawn_shared_state, 8) |= value_41;
            while (value_63 != 4)
                delete_job_slot_entity(value_63++, &model_hash_4);
            goto LABEL_368;
        case 3:
            if (guard_spawn_state) {
                text_4 = "A clone is still loading";
                goto LABEL_232;
            }
            if (menu_options_int_2f4c94 == 1) {
                current_bodyguard_formation_choice = bodyguard_formation_choice;
                bodyguard_formation_choice = 0;
                start_protection_detail_spawn((int128 *)&model_hash_4, 1, 1);
                bodyguard_formation_choice = current_bodyguard_formation_choice;
            } else {
                value_72 = 0;
                current_protection_detail_members = &protection_detail_members;
                for (i13 = 0; i13 != 8; ++i13) {
                    entity_9 = get_entity_from_handle(current_protection_detail_members);
                    current_protection_detail_members += 2;
                    LOW32(entity_9) = (entity_9 == 0) << i13;
                    value_72 |= entity_9;
                }
                start_protection_detail_spawn((int128 *)&model_hash_4, 0, 1);
                value_73 = value_72 + 1;
                if (!guard_spawn_state)
                    value_73 = 0;
                if (menu_options_int_2f4c94 != 2)
                    value_73 = 0;
                menu_options_int_2f4bec = value_73;
            }
            goto LABEL_368;
        case 9:
            remove_job_entities_by_mask(126);
            if (ped_spawn_request_state)
                cancel_ped_spawn();
            value_44 = 0;
            AT(uint32, job_spawn_shared_state, 8) = 1;
            while (value_44 != 4)
                delete_job_slot_entity(value_44++, &model_hash_4);
            goto LABEL_368;
        case 10:
            value_45 = menu_options_int_2f4c98++;
            text_9 = "A ped is still loading";
            if (ped_spawn_request_state)
                goto LABEL_189;
            value_64 = 0x7261F9EAA39B720ELL;
            amount_2 = 0.0;
            value_65 = value_45 % 3 + 1;
            if (menu_options_int_2f4c9c)
                amount_2 = 40.0;
            else
                value_64 = 0x96CED66C211414EDLL;
            if ((uint32)spawn_item_ahead_on_ground(value_64, value_65, &model_hash_4, model_hash_5.m128_f32, AS(vec_f4, (Vec128)0xC20C0000),
                                                   amount_2)) {
                if (menu_options_int_2f4c90)
                    value_66 = 2LL * (menu_options_int_2f4c90 == 1) + 1;
                else
                    value_66 = 5;
                value_28 = data_279d70[value_66];
                value_27 = 2;
                value_69 = 6;
                value_70 = value_65;
            LABEL_323:
                request_ped_spawn(value_28, value_27, value_69, value_70);
                goto LABEL_368;
            }
            if (ped_spawn_request_state)
                goto LABEL_189;
            if (*(uint32 *)job_spawn_shared_state) {
                text_9 = "A vehicle is still loading";
            LABEL_189:
                text_4 = (char *)text_9;
                goto LABEL_232;
            }
        LABEL_366:
            text_10 = 0;
            break;
        case 11:
            get_ped_vehicle((int128 *)&model_hash_4, &job_entity_2);
            if ((int)find_first_free_index(&job_entity_2) < 0) {
                text_5 = "Sit in a vehicle with a free seat";
                goto LABEL_99;
            }
            if (menu_options_int_2f4c90)
                value_39 = 2LL * (menu_options_int_2f4c90 == 1) + 1;
            else
                value_39 = 5;
            value_28 = data_279d70[value_39];
            value_27 = (uint32)menu_options_int_2cb5ec;
            value_287 = 4;
            goto LABEL_322;
        case 12:
            if (menu_options_int_2f4c90)
                value_42 = 2LL * (menu_options_int_2f4c90 == 1) + 1;
            else
                value_42 = 5;
            value_28 = data_279d70[value_42];
            value_27 = 1;
            value_287 = 2;
            goto LABEL_322;
        case 13:
            if ((uint32)menu_options_int_2f4ca0 > 0xF)
                value_43 = 0;
            else
                value_43 = menu_options_int_2f4ca0;
            value_28 = menu_options_data_27d670[value_43];
            value_27 = 1;
            value_287 = 3;
            goto LABEL_322;
        case 14:
            value_47 = 0;
            while (2) {
                if (value_47 != 768) {
                    if (*(uint8 *)(menu_job_work_area + value_47 + 16) != 5 ||
                        (entity_4 = get_entity_from_handle((uint64 *)(value_47 + menu_job_work_area)),
                         !(uint32)is_ped_table_value_below_five(entity_4)) ||
                        (entity_5 = get_entity_from_handle(&job_slot_entity_handles), !(uint32)is_entity_vehicle(entity_5))) {
                        value_47 += 24;
                        continue;
                    }
                    get_ped_vehicle((int128 *)&model_hash_4, &job_entity_2);
                    entity_7 = get_entity_from_handle(&job_entity_2);
                    if (entity_7 != get_entity_from_handle(&job_slot_entity_handles)) {
                        entity_8 = get_entity_from_handle(&job_slot_entity_handles);
                        warp_player_into_seat((int128 *)&model_hash_4, entity_8, 0, AS_DOUBLE((uint64)model_hash_5.m128_u32[0]),
                                              AS_DOUBLE((uint64)model_hash_5.m128_u32[1]));
                    }
                    task_ped_to_aimed_point((int128 *)(menu_job_work_area + value_47), &job_slot_entity_handles, &model_hash_5);
                    goto LABEL_368;
                }
                break;
            }
            remove_job_entities_by_mask(32);
            text_6 = "A ped is still loading";
            if (ped_spawn_request_state)
                goto LABEL_231;
            if ((uint32)spawn_item_ahead_on_ground(0x96CED66C211414EDLL, 0, &model_hash_4, model_hash_5.m128_f32,
                                                   AS(vec_f4, (Vec128)0x41000000u), 0.0)) {
                value_28 = 0x4C526F3BBA2D8444LL;
                value_27 = 1;
                value_287 = 5;
            LABEL_322:
                value_69 = value_287;
                value_70 = 0;
                goto LABEL_323;
            }
            if (ped_spawn_request_state)
                goto LABEL_231;
            if (*(uint32 *)job_spawn_shared_state) {
                text_6 = "A vehicle is still loading";
                goto LABEL_231;
            }
            goto LABEL_366;
        case 15:
            remove_job_entities_by_mask(32);
            if (ped_spawn_request_state && ped_spawn_request_kind == 5)
                cancel_ped_spawn();
            if (*(uint32 *)job_spawn_shared_state)
                value_46 = AT(uint32, job_spawn_shared_state, 4) == 0;
            else
                value_46 = 0;
            AT(uint32, job_spawn_shared_state, 8) |= value_46;
            delete_job_slot_entity(0, &model_hash_4);
            goto LABEL_368;
        case 17:
            if ((uint32)take_button_press(16)) {
                text_4 = "No character change in a VI2GETHER session";
                goto LABEL_232;
            }
            entity_6 = get_entity_from_handle(&model_hash_4);
            game_global_pointer_2 = read_game_global_pointer(GAME_E0ECE80);
            vehicle_seat_occupant_2 = 0;
            value_58 = 0;
            *(uint128 *)vector_77.m256_f32 = 0u;
            memset(current_menu_saved_position_one, 0, 48);
            vector_74 = AS(Vec128, 0u);
            *(uint128 *)buffer_2 = 0u;
            if (game_global_pointer_2) {
                value_59 = AT(uint32, game_global_pointer_2, 12);
                value_58 = 4096;
                if (value_59 < 0x1000)
                    value_58 = value_59;
            }
            vector_83.m128_u64[0] = 0;
            vector_82.m128_i32[0] = model_hash_5.m128_i32[1];
            vector_80.m128_i32[0] = model_hash_5.m128_i32[0];
            vector_81.m128_i32[0] = 1147207680;
            while (value_58 != vehicle_seat_occupant_2) {
                ped_2 = get_ped_by_pool_index(vehicle_seat_occupant_2);
                ped_3 = ped_2;
                if (ped_2)
                    value_60 = AT(uint64, ped_2, 32);
                else
                    value_60 = 0;
                if ((uint32)is_valid_pointer(value_60) && ped_3 != entity_6 && AT(uint8, ped_3, 48) == 3 &&
                    AT(uint32, value_60, 612) != -156825994 && (uint32)is_ped_table_value_below_five(ped_3) &&
                    !is_entity_type_state_three(ped_3) && (uint32)can_take_over_ped(ped_3) && !(uint32)is_tracked_menu_entity(ped_3)) {
                    get_entity_coords_2d(ped_3, vector_76.m256_f32);
                    ped_4 = vector_83.m128_u64[0];
                    amount_1 = (float)((float)(vector_76.m256_f32[0] - vector_80.m128_f32[0]) *
                                       (float)(vector_76.m256_f32[0] - vector_80.m128_f32[0])) +
                               (float)((float)(vector_76.m256_f32[1] - vector_82.m128_f32[0]) *
                                       (float)(vector_76.m256_f32[1] - vector_82.m128_f32[0]));
                    value_61 = vector_81.m128_f32[0] <= amount_1;
                    vector_81.m128_i32[0] = minf(amount_1, vector_81.m128_f32[0]);
                    if (!value_61)
                        ped_4 = ped_3;
                    vector_83.m128_u64[0] = ped_4;
                }
                ++vehicle_seat_occupant_2;
            }
            if (vector_83.m128_u64[0]) {
                get_entity_script_handle(vector_83.m128_i64[0], &vector_77);
                *(uint128 *)&current_menu_saved_position_one[8] = *(uint128 *)vector_77.m256_f32;
                call_native_with_result(NATIVE_CHANGE_PLAYER_TO_PED, current_menu_saved_position_one, 6, (char *)&vector_74);
                if ((vector_74.m128_i8[0] & 1) == 0) {
                    text_4 = "The game refused the ped change";
                    goto LABEL_232;
                }
                if (possess_target_ped == 0)
                    possess_target_ped = *(uint128 *)model_hash_4.m256_f32;
                menu_options_byte_2f4bf8 = 1;
                possess_original_ped = *(uint128 *)vector_77.m256_f32;
                play_ui_sound(3);
                text_5 = "Return to your body before saving";
            } else {
                text_5 = "No animal within 30 m";
            }
            goto LABEL_99;
        case 18:
            menu_options_byte_2f4bf8 = 0;
            possess_ped((int128 *)&model_hash_4, model_hash_5.m128_f32, 2u);
            goto LABEL_368;
        case 19:
            if ((uint32)is_entity_query_true((int128 *)&model_hash_4, 0x7B806ACEu))
                goto LABEL_163;
            if (!menu_option_started_at)
                goto LABEL_319;
            value_62 = 180;
            if (!is_frame_rate_high)
                value_62 = 90;
            if (menu_frame_counter - menu_option_started_at >= value_62) {
            LABEL_319:
                text_5 = "Tennis: adds a racket to your saved weapons. Press again";
                menu_option_started_at = menu_frame_counter | 1;
                goto LABEL_99;
            }
            menu_option_started_at = 0;
            ammo_to_add = get_ammo_to_add(2072013518, 0, 90);
            give_weapon_by_index(100, ammo_to_add);
        LABEL_163:
            if (animation_flag_choice) {
                text_5 = "Animations: set Play on = me for the swing";
                goto LABEL_99;
            }
            start_animation_with_options(2850069370LL, 0, 0);
            goto LABEL_368;
        case 31:
            value_27 = (uint32)menu_options_int_2cb5ec;
            value_28 = 0x1CFE14F55D98CE23LL;
        LABEL_282:
            value_287 = 1;
            goto LABEL_322;
        case 40:
        case 41:
        case 42:
        case 43:
        case 44:
            if (!(uint32)get_player_position((int128 *)&vector_77, &wide_25))
                goto LABEL_368;
            vector_83.m128_u64[0] = 0;
            LOW32(vehicle_ped_is_using_2) = (uint8)value_1 - 40;
            if ((uint8)value_1 == 43) {
                stored_entity_handle = load_stored_entity_handle((int64 *)&vector_76, 1);
                if (!stored_entity_handle)
                    goto LABEL_29;
                stored_entity_handle_2 = stored_entity_handle;
                if (stored_entity_handle == get_entity_from_handle(&vector_77) || (uint32)is_tracked_menu_entity(stored_entity_handle_2) ||
                    !(uint32)is_ped_table_value_below_five(stored_entity_handle_2))
                    goto LABEL_29;
                value_71 = 1800;
                if (!is_frame_rate_high)
                    value_71 = 900;
                if (menu_frame_counter - menu_options_int_2f4858 > value_71) {
                LABEL_29:
                    text_4 = "Aim at a ped first";
                    goto LABEL_232;
                }
                vector_81.m128_u64[0] = 2;
            } else {
                vector_81.m128_u64[0] = 0;
            }
            vector_79.m128i_i64[0] = (uint8)value_1;
            value_25 = 0;
            vector_80.m128_u64[0] = (uint32)vehicle_ped_is_using_2 == 3;
            vector_82.m128_i8[0] = (uint32)vehicle_ped_is_using_2 != 4 ? -1 : 1;
            while (value_25 != 768) {
                current_menu_job_work_area = menu_job_work_area;
                if (*(uint8 *)(menu_job_work_area + value_25 + 16) == 3) {
                    entity_3 = get_entity_from_handle((uint64 *)(menu_job_work_area + value_25));
                    if ((uint32)is_ped_table_value_below_five(entity_3)) {
                        if (has_free_task_slots()) {
                            call_native_with_format(NATIVE_CLEAR_PED_TASKS_ADVANCED, (int128 *)(current_menu_job_work_area + value_25),
                                                    data_27918c, 7, 0);
                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_ABILITY, 3u, AT(uint64, current_menu_job_work_area, value_25),
                                                       *(uint64 *)(current_menu_job_work_area + value_25 + 8), vector_81.m128_i64[0], 0);
                            value_26 = vector_80.m128_u64[0];
                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u,
                                                       AT(uint64, current_menu_job_work_area, value_25),
                                                       *(uint64 *)(current_menu_job_work_area + value_25 + 8), 5, vector_80.m128_i64[0]);
                            HIGH32(value_288) = 0;
                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u,
                                                       AT(uint64, current_menu_job_work_area, value_25),
                                                       *(uint64 *)(current_menu_job_work_area + value_25 + 8), 46, value_26);
                            *(uint8 *)(menu_job_work_area + value_25 + 19) = vector_82.m128_i8[0];
                            if ((uint8)value_1 == 42) {
                                *(uint128 *)current_menu_saved_position_one = AT(uint128, current_menu_job_work_area, value_25);
                                *(uint128 *)&current_menu_saved_position_one[16] = *(uint128 *)vector_77.m256_f32;
                                *(uint64 *)&current_menu_saved_position_one[32] = -1;
                                *(uint64 *)&current_menu_saved_position_one[40] = 1069547520;
                                *(uint64 *)&current_menu_saved_position_one[48] = 1077936128;
                                call_native_with_result(NATIVE_TASK_GO_TO_ENTITY, current_menu_saved_position_one, 7, (char *)&vector_74);
                            } else if (vector_79.m128i_i32[0] == 41) {
                                *(uint128 *)current_menu_saved_position_one = AT(uint128, current_menu_job_work_area, value_25);
                                *(uint64 *)&current_menu_saved_position_one[16] = 600000;
                                call_native_with_result(NATIVE_TASK_STAND_STILL, current_menu_saved_position_one, 3, (char *)&vector_74);
                            } else if (vector_79.m128i_i32[0] == 40) {
                                give_ped_position_task((int128 *)(current_menu_job_work_area + value_25), &vector_77);
                            } else if ((uint32)vehicle_ped_is_using_2 == 3) {
                                if (has_free_task_slots())
                                    call_native_with_format(NATIVE_TASK_COMBAT_PED, (int128 *)(current_menu_job_work_area + value_25),
                                                            data_27d6f0, 8, (int128 *)&vector_76);
                            } else {
                                call_native_with_format(NATIVE_TASK_WANDER_WITH_FLAGS, (int128 *)(current_menu_job_work_area + value_25),
                                                        (uint8 *)"W", 4, 0);
                                int_2f4834 = menu_frame_counter | 1;
                            }
                            vector_83.m128_u64[0] = (uint32)(vector_83.m128_i32[0] + 1);
                        }
                    }
                }
                value_25 += 24;
            }
            if (vector_83.m128_i32[0])
                goto LABEL_208;
            text_4 = "Spawn a pet first";
            goto LABEL_232;
        default:
            goto LABEL_368;
        }
        goto LABEL_367;
    default:
        goto LABEL_368;
    }
}

// Adds an option to the favorites list or removes it.
int64 toggle_favorite_entry(int arg_1) {
    uint64 value_1;
    int favorite_slot;
    int64 current_outfit_config_data, i;
    uint64 *pointer_1;

    value_1 = *(uint64 *)(local_player_slot_table + 12LL * arg_1);
    if ((uint32)is_model_allowed(value_1))
        return 0;
    favorite_slot = find_favorite_slot(value_1);
    current_outfit_config_data = outfit_config_data;
    for (i = 0;; ++i) {
        if (i == 230) {
            if (favorite_slot < 0)
                return 0;
            goto LABEL_10;
        }
        if (!*(uint64 *)(outfit_config_data + 8 * i + 512))
            break;
    }
    if (favorite_slot < 0) {
        *(uint64 *)(outfit_config_data + 8 * i + 512) = value_1;
        goto LABEL_15;
    }
LABEL_10:
    pointer_1 = (uint64 *)(outfit_config_data + 8LL * (uint32)favorite_slot + 520);
    while (favorite_slot <= 228) {
        ++favorite_slot;
        *(pointer_1 - 1) = *pointer_1;
        ++pointer_1;
    }
    AT(uint64, current_outfit_config_data, 2344) = 0;
LABEL_15:
    ++game_native_call_count;
    return 1;
}

// Probably: calls a native for one action and plays the menu response.
int64 finish_effect_action(int arg_1) {
    Vec256 vector_1;

    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_1 == 20)
        call_native_guarded(NATIVE_SKIP_RADIO_FORWARD, 0, 0, &vector_1);
    return play_ui_sound(3);
}

// Keeps a set of saved float settings and the game memory fields they override in step.
void sync_saved_float_values(int64 arg_1, int arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int arg_6) {
    int64 value_1, registry_entry, value_5, value_6, value_7, value_9;
    int value_2, value_4;
    uint32 value_3;
    bool value_8;
    float amount_1;

    value_1 = 0;
    value_9 = arg_4 * arg_2;
    while (value_1 != value_9) {
        if (arg_6 || (value_2 = AT(uint32, arg_5, 96), _bittest(&value_2, value_1))) {
            value_3 = 0;
            value_4 = *(uint16 *)(arg_3 + 2LL * ((uint32)value_1 % arg_4));
            registry_entry = find_registry_entry_by_hash(*(uint32 *)(arg_1 + 4LL * ((uint32)value_1 / arg_4)));
            if (registry_entry && (value_3 = AT(uint32, registry_entry, 4), !AT(uint64, registry_entry, 40)))
                value_5 = AT(uint64, registry_entry, 8);
            else
                value_5 = 0;
            if (((uint8)is_valid_pointer(value_5) & (value_3 < 0x41)) == 1) {
                value_6 = 0;
                while (1) {
                    value_7 = value_6 + 12;
                    if (12LL * value_3 + 12 == value_6 + 12)
                        break;
                    value_8 = AT(uint32, value_5, value_6) == value_4;
                    value_6 += 12;
                    if (value_8) {
                        if (arg_6) {
                            amount_1 = *(float *)(value_5 + value_7 - 8);
                            if (amount_1 != 0.0) {
                                *(float *)(arg_5 + 4 * value_1) = amount_1;
                                AT(uint32, arg_5, 96) |= 1 << value_1;
                                *(uint32 *)(value_5 + value_7 - 8) = 0;
                            }
                        } else {
                            *(uint32 *)(value_5 + value_7 - 8) = *(uint32 *)(arg_5 + 4 * value_1);
                            AT(uint32, arg_5, 96) &= __ROL4__(-2, value_1);
                        }
                        break;
                    }
                }
            }
        }
        ++value_1;
    }
}

extern Vec256 ymmword_2F6790;
extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2F2FD0;
extern Vec256 ymmword_2F2FB0;
extern Vec256 ymmword_2CA290;
extern Vec256 ymmword_2CA270;

// Runs the pressed option, with refusal messages and logging of the action.
char activate_menu_option(int64 text) {
    int64 text_5, active_plugin_record, current_menu_page_number, value_3, data_table_record, value_6, current_plugin_shared_data, value_9,
        value_10, current_menu_tab_depth, to_option_index, value_11, value_12, i;
    int64 value_14, current_menu_tab_depth_2, value_17, value_18, current_collectibles_data, value_20, value_26, value_28,
        current_wardrobe_group_data, value_29, current_collectibles_item_table, value_37, value_39, k;
    int64 value_40, value_45;
    int value_1, value_4, value_5, value_7, stepped_list_value, value_13, value_16, value_19, value_24, value_27, value_30, value_31,
        value_33, value_35;
    int current_spawn_file_delete_step, current_spawn_file_page_id, value_42, value_46, value_47, value_48, value_49;
    uint64 value_2, value_22, value_23, value_34;
    int value_8;
    uint32 value_15, value_43;
    char value_21;
    int32 value_25;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    bool value_32, value_41;
    int value_36, value_44;
    int64 value_38;
    float amount_1;
    uint8 *text_2;
    uint8 *text_3;
    char *text_4;
    uint8 *text_6;
    int *pointer_1;
    void *blocked_reason_text;
    uint32 *theme_settings_block;
    Vec256 *current_held_key_codes;
    int *current_wardrobe_entry_values;
    uint32 *j;
    Vec256 *current_held_key_codes_2;
    uint8 *text_7;
    uint32 *theme_settings_block_2;
    int *current_soft_swap_reload_stage;
    uint8 *text_8;
    char *text_9;

    text_2 = *(uint8 **)(text + 8);
    if (text_2)
        text_3 = translate_text(text_2);
    else
        text_3 = data_265828;
    copy_utf8_string(&byte_2d43dc, &refusal_message_count, text_3);
    if (integrity_failure_code) {
        text_4 = "This copy of Leonida was modified";
        goto LABEL_6;
    }
    current_menu_page_number = (uint32)menu_page_number;
    pointer_1 = *(int **)(text + 16);
    if (pointer_1)
        value_1 = *pointer_1;
    else
        value_1 = 0;
    write_log_line("act p%d '%s' a%d v%d", menu_page_number, *(const char **)(text + 8), AT(uint32, text, 4), value_1);
    LOW32(active_plugin_record) = AT(uint8, text, 2);
    value_2 = (uint32)(active_plugin_record - 30);
    if ((uint32)value_2 > 0x38)
        goto LABEL_18;
    value_3 = 0x41400000E0001LL;
    if (_bittest64(&value_3, value_2))
        goto LABEL_19;
    if (value_2 == 56) {
        value_4 = AT(uint32, text, 4);
        if (value_4 == 3 || value_4 == 6) {
        LABEL_47:
            if (get_helper_status_block()) {
                LOW8(active_plugin_record) = value_4 != 8;
                if (value_4 < 16 && value_4 != 8) {
                    if (value_4 == 1) {
                        LOW8(active_plugin_record) = plugin_shared_data;
                        AT(uint32, plugin_shared_data, 123120) = 1;
                        return active_plugin_record;
                    }
                } else {
                    LOW32(active_plugin_record) = is_overlay_blocking_screen();
                    if ((uint32)active_plugin_record || game_blocking_state_flags || integrity_block_frame) {
                        text_4 = "Play in story mode to use this action";
                        goto LABEL_6;
                    }
                }
                current_plugin_shared_data = plugin_shared_data;
                value_9 = *(uint32 *)((char *)0x1E0F8LL + plugin_shared_data);
                if (value_4 == 8) {
                    if (!is_menu_open)
                        return active_plugin_record;
                    LOW8(active_plugin_record) = menu_page_number;
                    if (menu_page_number != 164)
                        return active_plugin_record;
                    active_plugin_record = get_active_plugin_record();
                    if ((uint32)value_9 != AT(uint32, active_plugin_record, 728))
                        return active_plugin_record;
                    value_10 = AT(uint32, current_plugin_shared_data, 123124);
                    if ((uint32)value_10 >= AT(uint32, active_plugin_record, 732))
                        return active_plugin_record;
                    if (*(uint32 *)(active_plugin_record + 360 * value_10 + 988) != 4)
                        return active_plugin_record;
                    value_9 = *(uint32 *)(active_plugin_record + 4 * value_10 + 272);
                    if (!(uint32)value_9)
                        return active_plugin_record;
                } else {
                    LOW32(value_10) = AT(uint32, plugin_shared_data, 123124);
                }
                active_plugin_record = atomic_compare_exchange((volatile int64 *)(current_plugin_shared_data + 123048),
                                                               (value_9 << 32) | (uint32)((uint32)value_10 << 8) | (uint32)value_4, 0);
                if (!active_plugin_record)
                    return active_plugin_record;
                text_4 = "Please wait for the loader";
                goto LABEL_6;
            }
            text_4 = "Update LeonidaLoader for Lua plugins";
        LABEL_6:
            text_5 = (int64)translate_text(text_4);
        LABEL_7:
            text_6 = (uint8 *)text_5;
            goto LABEL_8;
        }
    } else {
    LABEL_18:
        if ((uint32)(active_plugin_record - 1) < 5)
            goto LABEL_19;
    }
    if (game_blocking_state_flags && (uint32)(menu_frame_counter - menu_open_changed_frame) <= 0x3B) {
        blocked_reason_text = (void *)get_blocked_reason_text(game_blocking_state_flags);
        show_refusal_message(blocked_reason_text);
        LOW8(active_plugin_record) = log_bad_pointer_guard(5u, AT(uint8, text, 2), (uint32)game_blocking_state_flags);
        return active_plugin_record;
    }
LABEL_19:
    value_5 = active_plugin_record - 1;
    switch (AT(uint8, text, 2)) {
    case 1:
        value_13 = AT(uint32, text, 4);
        get_theme_settings_block()[open_picture_setting_index + 2] = value_13;
        start_theme_apply_delay(8);
        goto LABEL_234;
    case 2:
        LOW8(active_plugin_record) = play_frontend_sound(data_281620[AT(int, text, 4)]);
        return active_plugin_record;
    case 4:
        for (i = 0; i != 28; i += 4)
            *(uint32 *)((char *)&menu_options_data_2cb840 + i) = *(uint32 *)((char *)&menu_options_data_2c4050 + i);
        goto LABEL_250;
    case 5:
        return active_plugin_record;
    case 6:
    case 7:
    case 8:
    case 9:
    case 0xA:
    case 0xB:
    case 0xC:
        picked_option_value = AT(uint8, text, 2);
        return active_plugin_record;
    case 0xD:
    case 0xE:
        data_table_record = get_data_table_record(((uint32)active_plugin_record == 14) | 2u, AT(uint32, text, 4), &value_47);
        if (!data_table_record) {
            text_4 = "This place's data is not loaded yet";
            goto LABEL_6;
        }
        block_2e0ee0 = *(uint128 *)data_table_record;
        value_6 = AT(uint64, data_table_record, 16);
        menu_options_int_2e0ef0 = 0;
        menu_options_long_2e0ef4 = value_6;
        menu_options_int_2e0efc = 0;
    LABEL_27:
        int_2e0ecc = AT(uint32, text, 4);
        LOW8(active_plugin_record) = AT(uint8, text, 2);
        picked_option_value = (uint8)active_plugin_record;
        return active_plugin_record;
    case 0xF:
        goto LABEL_27;
    case 0x10:
        current_menu_tab_depth = (uint32)menu_tab_depth;
        to_option_index = AT(uint32, text, 4);
        current_held_key_codes = &held_key_codes;
        value_11 = 0;
        value_12 = menu_tab_depth & (uint32) ~(menu_tab_depth >> 31);
        while (2) {
            if (value_12 != value_11) {
                if (LOW32(current_held_key_codes->m256_f32[0]) != 66) {
                    ++value_11;
                    current_held_key_codes = (Vec256 *)((char *)current_held_key_codes + 4);
                    continue;
                }
                LOW32(value_12) = value_11;
            }
            break;
        }
        if ((uint32)value_12 != menu_tab_depth && (uint32)to_option_index < 0x9BC) {
            LOW8(active_plugin_record) = open_model_picker(to_option_index, *(uint64 *)(local_player_slot_table + 12 * to_option_index), 0);
            return active_plugin_record;
        }
        while ((int)current_menu_tab_depth > 0) {
            value_32 = LOW32(ymmword_2DF5C0.m256_f32[current_menu_tab_depth - 1]) == 231;
            value_33 = --current_menu_tab_depth;
            if (value_32) {
                if ((uint32)to_option_index <= 0x9BB) {
                    amount_1 = ymmword_2F6790.m256_f32[value_33];
                    chosen_nearby_ped_handle = 0u;
                    value_41 = LOW_INT32(amount_1) < 2;
                    LOW32(active_plugin_record) = LOW32(amount_1) - 2;
                    if (value_41 || (int)active_plugin_record >= nearby_ped_count ||
                        (active_plugin_record = 24LL * (uint32)active_plugin_record,
                         *(uint8 *)(nearby_ped_list + active_plugin_record + 20))) {
                        if (!nearby_ped_filter && !picked_entity_count) {
                            text_8 = translate_text("Select peds first: Peds Menu, Square on a ped");
                            set_game_text_translated(text_8);
                            text_4 = "Select peds first: Peds Menu, Square on a ped";
                            goto LABEL_6;
                        }
                    } else {
                        *(uint64 *)&chosen_nearby_ped_handle = AT(uint64, active_plugin_record, nearby_ped_list);
                        active_plugin_record = *(uint64 *)(active_plugin_record + nearby_ped_list + 8);
                        *((uint64 *)&chosen_nearby_ped_handle + 1) = active_plugin_record;
                    }
                    pending_ped_row_action = to_option_index + 1;
                    return active_plugin_record;
                }
                break;
            }
        }
        LOW8(active_plugin_record) = menu_page_number;
        if (menu_page_number == 79 && wardrobe_filter_setting) {
            if ((uint32)to_option_index >= 0x9BC) {
                LOW8(active_plugin_record) = show_refusal_message(0);
                return active_plugin_record;
            }
            if (wardrobe_filter_setting == 1) {
                int_2ed4a4 = 1;
                int_2ed2e0 = to_option_index | 0x200000;
                goto LABEL_251;
            }
            LOW8(active_plugin_record) = open_model_picker(to_option_index, *(uint64 *)(local_player_slot_table + 12 * to_option_index), 0);
            pending_ped_effect_action = 6;
        } else {
            if ((int)to_option_index >= 2492) {
                active_plugin_record = get_list_item_hash(to_option_index);
                long_2e0f10 = active_plugin_record;
                LOW32(to_option_index) = -2;
            }
            pending_outfit_menu_action = to_option_index;
            pending_character_swap_steps = 2;
        }
        return active_plugin_record;
    case 0x11:
        LOW8(active_plugin_record) = model_list_kind;
        if (model_list_kind == 3) {
            if (dress_target_mode) {
                int_2e2b6c = open_theme_part_index;
                active_plugin_record = get_highlighted_preset_hash(AT(uint32, text, 4));
                pending_dress_item = active_plugin_record;
            } else {
                active_plugin_record = get_highlighted_preset_hash(AT(uint32, text, 4));
                selected_preview_item = active_plugin_record;
            }
        } else if (model_group_entries) {
            value_31 = AT(uint32, text, 4);
            if (value_31 >= 0 && value_31 < model_group_entry_count) {
                current_soft_swap_reload_stage = &soft_swap_reload_stage;
                if (!model_list_kind)
                    current_soft_swap_reload_stage = &soft_swap_stage;
                active_plugin_record = (int64)&soft_swap_wait_stage;
                if (model_list_kind != 2)
                    active_plugin_record = (int64)current_soft_swap_reload_stage;
                *(uint32 *)active_plugin_record = *(uint32 *)(model_group_entries + (uint32)(32 * value_31));
            }
        }
        return active_plugin_record;
    case 0x12:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2ebe70 = active_plugin_record;
        return active_plugin_record;
    case 0x13:
        active_plugin_record = AT(uint32, text, 4);
        if (active_plugin_record == 4294966296LL) {
            current_wardrobe_entry_values = wardrobe_entry_values;
            value_14 = 0;
            for (j = (uint32 *)(wardrobe_group_data + 44);; j += 12) {
                LOW8(active_plugin_record) = wardrobe_entry_count;
                if (value_14 >= wardrobe_entry_count)
                    break;
                if (*(j - 2) && !*(j - 1) && *j == 7)
                    update_recent_list(*(j - 11), j[*current_wardrobe_entry_values - 10], 1);
                ++value_14;
                ++current_wardrobe_entry_values;
            }
            menu_command_code = 14;
            return active_plugin_record;
        }
        if ((int)active_plugin_record > -2) {
            if ((int)active_plugin_record >= 0) {
                LOW32(active_plugin_record) =
                    *(uint32 *)(model_entry_table + 8 * (category_model_starts[selected_item_category] + (int64)(int)active_plugin_record));
            LABEL_267:
                LOW32(outfit_apply_stage) = active_plugin_record;
                return active_plugin_record;
            }
        } else {
            value_28 = 4294967294LL - active_plugin_record;
            if (-2 - (int)active_plugin_record < wardrobe_entry_count) {
                current_wardrobe_group_data = wardrobe_group_data;
                value_29 = 48 * value_28;
                value_30 = *(uint32 *)(wardrobe_group_data + 48 * value_28 + 4LL * wardrobe_entry_values[value_28] + 4);
                update_recent_list(*(uint32 *)(wardrobe_group_data + 48 * value_28), value_30,
                                   *(uint32 *)(wardrobe_group_data + 48 * value_28 + 40) == 0);
                if (!*(uint32 *)(current_wardrobe_group_data + value_29 + 40))
                    value_30 = 0;
                chosen_variant_value = value_30;
                LOW32(active_plugin_record) = AT(uint32, current_wardrobe_group_data, value_29);
                goto LABEL_267;
            }
        }
        value_40 = 20LL * (uint32)open_submenu_index;
        if (AT(uint32, item_info_records, value_40) == 1412956220)
            LOW32(active_plugin_record) = 1;
        else
            LOW32(active_plugin_record) = *(uint8 *)(value_40 + item_info_records + 18) + 1;
        pending_character_choice = active_plugin_record;
        return active_plugin_record;
    case 0x14:
        LOW32(active_plugin_record) = (&pointer_224fc0)[2 * AT(int, text, 4) + 1];
        chaos_weapon_choice = active_plugin_record;
        return active_plugin_record;
    case 0x15:
        chaos_weapon_choice = 1;
        return active_plugin_record;
    case 0x16:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2ecd90 = active_plugin_record;
        return active_plugin_record;
    case 0x17:
        LOW32(active_plugin_record) = *((uint32 *)*(&pointer_23c930 + 3 * label_group_id) + 2 * AT(int, text, 4) + 1);
        selected_chaos_effect = active_plugin_record;
        return active_plugin_record;
    case 0x18:
        selected_chaos_effect = 1;
        return active_plugin_record;
    case 0x19:
        current_menu_tab_depth_2 = (uint32)menu_tab_depth;
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        current_held_key_codes_2 = &held_key_codes;
        value_17 = 0;
        value_18 = menu_tab_depth & (uint32) ~(menu_tab_depth >> 31);
        while (2) {
            if (value_18 != value_17) {
                if (LOW32(current_held_key_codes_2->m256_f32[0]) != 159) {
                    ++value_17;
                    current_held_key_codes_2 = (Vec256 *)((char *)current_held_key_codes_2 + 4);
                    continue;
                }
                LOW32(value_18) = value_17;
            }
            break;
        }
        if ((uint32)value_18 == menu_tab_depth || (uint32)active_plugin_record >= 0x147) {
            do {
                if ((int)current_menu_tab_depth_2 <= 0)
                    goto LABEL_220;
                value_32 = LOW32(ymmword_2DF5C0.m256_f32[--current_menu_tab_depth_2]) == 234;
            } while (!value_32);
            if ((uint32)active_plugin_record > 0x146) {
            LABEL_220:
                ped_model_picker_choice = AT(uint32, text, 4);
                return active_plugin_record;
            }
            pending_ped_option_action = AT(uint32, text, 4);
            chosen_ped_voice_index = 538;
        } else {
            LOW32(active_plugin_record) = active_plugin_record + 1;
            convoy_option_choice = active_plugin_record;
        }
        return active_plugin_record;
    case 0x1A:
        int_2ece38 = 1;
        return active_plugin_record;
    case 0x1B:
        int_2efff4 = 1;
        return active_plugin_record;
    case 0x1C:
        LOW32(active_plugin_record) = *(uint32 *)(model_entry_table + 8LL * AT(int, text, 4));
        int_2efd98 = active_plugin_record;
        return active_plugin_record;
    case 0x1D:
        int_2effa0 = 1;
        return active_plugin_record;
    case 0x1E:
        value_16 = AT(uint32, text, 4);
        if (value_16) {
            if (value_16 == 2) {
                vehicle_size_percent = 100;
                int_2d8fb8 = 1;
            } else {
                for (k = 0; k != 80; k += 4)
                    *(uint32 *)((char *)&vehicle_slider_values + k) = 0;
            }
        } else {
            reset_handling_sliders();
        }
        goto LABEL_250;
    case 0x1F:
    case 0x20:
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
        vehicle_menu_offset_choice = active_plugin_record - 30;
        return active_plugin_record;
    case 0x28:
        active_plugin_record = AT(int, text, 4);
        if (active_plugin_record <= 255) {
            int_2f1798 = 0;
        } else {
            int_2f1798 = data_270560[4 * active_plugin_record - 1023];
            LOW32(active_plugin_record) = data_281ff0[active_plugin_record - 256];
        }
        LOW32(active_plugin_record) = active_plugin_record + 1;
        int_2f177c = active_plugin_record;
        return active_plugin_record;
    case 0x29:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2f1780 = active_plugin_record;
        return active_plugin_record;
    case 0x2A:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2edb64 = active_plugin_record;
        return active_plugin_record;
    case 0x2B:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2e2dfc = active_plugin_record;
        return active_plugin_record;
    case 0x2C:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2ee614 = active_plugin_record;
        return active_plugin_record;
    case 0x2D:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        chaos_option_request = active_plugin_record;
        return active_plugin_record;
    case 0x2E:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        ped_option_apply_delay = active_plugin_record;
        return active_plugin_record;
    case 0x2F:
        handle_theme_option(text);
        goto LABEL_234;
    case 0x30:
        reset_shared_palette();
        theme_settings_block_2 = get_theme_settings_block();
        push_theme_colors_to_shared(theme_settings_block_2[9]);
        goto LABEL_234;
    case 0x31:
        save_layout_file();
        theme_settings_block = get_theme_settings_block();
        save_theme_file(theme_settings_block);
        goto LABEL_251;
    case 0x32:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        pending_ped_effect_action = active_plugin_record;
        return active_plugin_record;
    case 0x33:
        LOW32(active_plugin_record) = (AT(uint32, text, 4) == 0) + AT(uint32, text, 4);
        vehicle_paint_menu_choice = active_plugin_record;
        return active_plugin_record;
    case 0x34:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        if ((uint32)active_plugin_record == 40) {
            int_2fff48 = 1;
        } else if ((int)active_plugin_record <= 40) {
            if ((uint32)(active_plugin_record - 20) <= 1) {
                value_32 = !is_entry_currently_chosen((int)active_plugin_record - 20, current_menu_page_number);
                LOW32(active_plugin_record) = 12;
                if (value_32)
                    LOW32(active_plugin_record) = 2;
            }
            menu_command_code = active_plugin_record;
        } else {
            LOW32(active_plugin_record) = active_plugin_record - 40;
            int_2fffd4 = active_plugin_record;
        }
        return active_plugin_record;
    case 0x35:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        spooner_action_cooldown = active_plugin_record;
        return active_plugin_record;
    case 0x36:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2ed2e4 = active_plugin_record;
        return active_plugin_record;
    case 0x37:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2ed2e0 = active_plugin_record;
        return active_plugin_record;
    case 0x38:
        active_plugin_record = AT(int, text, 4);
        if (active_plugin_record >= 0 && (int)active_plugin_record < catalog_list_mode) {
            active_plugin_record *= 16;
            int_2e0ed0 = *(uint32 *)(position_record_list + active_plugin_record + 4);
            int_2e0ed4 = *(uint32 *)(position_record_list + active_plugin_record + 8);
            int_2e0ed8 = *(uint32 *)(position_record_list + active_plugin_record + 12);
            picked_option_value = 56;
        }
        return active_plugin_record;
    case 0x39:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2ceafc = active_plugin_record;
        return active_plugin_record;
    case 0x3A:
        int_2f3b08 = 1;
        return active_plugin_record;
    case 0x3B:
        int_2effec = 1;
        return active_plugin_record;
    case 0x3C:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2ee278 = active_plugin_record;
        return active_plugin_record;
    case 0x3D:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2f2408 = active_plugin_record;
        return active_plugin_record;
    case 0x3E:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        radio_action_request = active_plugin_record;
        return active_plugin_record;
    case 0x3F:
        if (!integrity_block_frame) {
            has_integrity_block_override = 1;
            integrity_block_frame = menu_frame_counter + 1;
        }
        goto LABEL_251;
    case 0x40:
        vehicle_part_save_state = 1;
        return active_plugin_record;
    case 0x41:
        value_24 = AT(uint32, text, 4);
        if (value_24 >= 0 && !int_2f68c8) {
            int_2e0e18 = AT(uint32, text, 4);
            picked_option_value = 65;
            return active_plugin_record;
        }
        if (value_24 >= teleport_entry_count)
            goto LABEL_176;
        value_25 = 10;
        if (value_24 >= 0)
            value_25 = (value_24 << 8) | 0xC;
        if (atomic_compare_exchange(&teleport_file_request, value_25, 0)) {
        LABEL_176:
            text_4 = "The file list is out of date";
            if (value_24 < teleport_entry_count)
                text_4 = "Busy with another file job";
            goto LABEL_6;
        }
        if (value_24 <= 0 || value_24 != teleport_entry_count - 1)
            goto LABEL_251;
        goto LABEL_309;
    case 0x42:
        value_15 = AT(uint32, text, 4);
        if ((value_15 & 0x80000000) != 0) {
            if (!__OFSUB__(-value_15, 1) && menu_page_number == 186 &&
                !atomic_compare_exchange((volatile int32 *)(spawn_queue_state + 12076), -value_15, 0))
                goto LABEL_251;
            text_6 = 0;
            if (!__OFSUB__(-value_15, 1) && menu_page_number == 186) {
                text_4 = "A map is still unloading";
                goto LABEL_6;
            }
        LABEL_8:
            LOW8(active_plugin_record) = show_refusal_message(text_6);
            return active_plugin_record;
        }
        LOW32(active_plugin_record) = (value_15 >> 4) & 7;
        if ((value_15 & 0x7FFFFF0F) != 2) {
            if ((value_15 & 0x7FFFFF0F) == 1) {
                int_2f3048 = (value_15 >> 4) & 7;
                return active_plugin_record;
            }
            if (value_15 <= 0xFF) {
                spawn_file_state = 0;
                goto LABEL_251;
            }
            current_spawn_file_page_id = spawn_file_page_id;
            LOW8(value_5) = 1;
            value_49 = 2;
            if (menu_page_number == 186) {
                value_46 = 4;
            } else {
                if (menu_page_number != 187) {
                    value_42 = menu_page_number - 244;
                    if (menu_page_number == 245) {
                        value_49 = 4;
                        value_42 = 1;
                        value_5 = 0;
                    } else {
                        if ((uint32)(menu_page_number - 247) >= 2)
                            value_49 = (value_42 == 5) + 1;
                        LOW8(value_5) = 1;
                    }
                LABEL_297:
                    value_43 = value_15 - 256;
                    if ((uint32)(value_42 - 1) <= 4 && spawn_file_state == value_42 && value_43 < spawn_file_progress_count &&
                        ((uint32)value_42 < 4 || !*(uint32 *)spawn_queue_state)) {
                        value_48 = value_5;
                        text_6 = translate_text("Busy with another file job");
                        if (value_42 & 0xFFFFFFFE ^ 4 | current_spawn_file_page_id ^ 1) {
                            if (!((current_spawn_file_page_id == value_49) | (uint8)value_48) && !spawn_file_load_step)
                                spawn_file_menu_generation = menu_page_open_count;
                            value_44 = 0;
                            if (!spawn_file_operation && value_42 == *(uint8 *)(spawn_file_list_data + 88LL * value_43 + 2235))
                                value_44 = atomic_compare_exchange(&spawn_file_load_step,
                                                                   ((current_spawn_file_page_id << 12) + (value_42 << 8) +
                                                                    2 * (current_spawn_file_page_id == value_49) + 14) |
                                                                       (value_43 << 16),
                                                                   0) == 0;
                        } else {
                            value_44 = 0;
                            if (!spawn_file_operation && !spawn_file_load_step && !int_2f3040 && !spawn_file_delete_step && !int_2f3048) {
                                value_45 = 88LL * value_43;
                                if (value_42 == *(uint8 *)(spawn_file_list_data + value_45 + 2235)) {
                                    wide_5 = *(uint128 *)(spawn_file_list_data + value_45 + 2168);
                                    wide_4 = *(uint128 *)(spawn_file_list_data + value_45 + 2152);
                                    wide_7 = *(uint128 *)(spawn_file_list_data + value_45 + 2200);
                                    wide_6 = *(uint128 *)(spawn_file_list_data + value_45 + 2184);
                                    wide_8 = *(uint128 *)(spawn_file_list_data + value_45 + 2224);
                                    *(uint128 *)&ymmword_2F2FD0.m256_f32[6] = *(uint128 *)(spawn_file_list_data + value_45 + 2208);
                                    data_2f2ff8 = wide_8;
                                    *(uint128 *)ymmword_2F2FD0.m256_f32 = wide_6;
                                    *(uint128 *)&ymmword_2F2FD0.m256_f32[4] = wide_7;
                                    *(uint128 *)ymmword_2F2FB0.m256_f32 = wide_4;
                                    *(uint128 *)&ymmword_2F2FB0.m256_f32[4] = wide_5;
                                    spawn_file_chosen_slot = value_42;
                                    spawn_file_operation = 1;
                                    value_44 = 1;
                                }
                            }
                        }
                    } else {
                        if (value_42 >= 4 && *(uint32 *)spawn_queue_state)
                            text_9 = "Spawns still loading";
                        else
                            text_9 = "The file list is out of date";
                        text_6 = translate_text(text_9);
                        value_44 = 0;
                    }
                    if (value_15 != 256 && value_44 && current_spawn_file_page_id == value_49) {
                        if (value_15 - 255 == spawn_file_progress_count)
                        LABEL_309:
                            set_page_selection_keep_scroll((uint32)menu_page_number, (uint32)(selected_menu_row - 1));
                    } else if (!value_44) {
                        goto LABEL_8;
                    }
                    goto LABEL_251;
                }
                value_46 = 5;
            }
            value_42 = value_46;
            goto LABEL_297;
        }
        current_spawn_file_delete_step = spawn_file_delete_step;
        if (spawn_file_delete_step)
            LOW32(active_plugin_record) = spawn_file_delete_step;
        else
            spawn_file_slot_cursor = 0;
        spawn_file_delete_step = active_plugin_record;
        text_5 = (int64)translate_text("An export is already running");
        if (current_spawn_file_delete_step)
            goto LABEL_7;
    LABEL_251:
        LOW8(active_plugin_record) = play_ui_sound(3);
        return active_plugin_record;
    case 0x43:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 2;
        int_2ebc6c = active_plugin_record;
        return active_plugin_record;
    case 0x44:
        int_2ecd74 = 1;
        return active_plugin_record;
    case 0x45:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 2;
        int_2e23cc = active_plugin_record;
        return active_plugin_record;
    case 0x46:
        value_26 = AT(uint32, text, 4);
        if ((int)value_26 < 0) {
            value_27 = 1;
            goto LABEL_246;
        }
        active_plugin_record = find_media_entry_by_name(value_26);
        if (active_plugin_record && !is_map_teleport_pending) {
            value_27 = 2;
            wide_2 = AT(uint128, active_plugin_record, 16);
            wide_1 = *(uint128 *)active_plugin_record;
            wide_3 = AT(uint128, active_plugin_record, 48);
            *(uint128 *)ymmword_2CA290.m256_f32 = AT(uint128, active_plugin_record, 32);
            *(uint128 *)&ymmword_2CA290.m256_f32[4] = wide_3;
            *(uint128 *)ymmword_2CA270.m256_f32 = wide_1;
            *(uint128 *)&ymmword_2CA270.m256_f32[4] = wide_2;
        LABEL_246:
            int_2ebc84 = value_27;
            return active_plugin_record;
        }
        text_4 = "Still reading the last map";
        if (!active_plugin_record)
            text_4 = "The list is not loaded yet";
        break;
    case 0x47:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        if ((uint32)active_plugin_record == 1 && (uint32)(menu_frame_counter - last_option_press_frame) >= 0x78) {
            last_option_press_frame = menu_frame_counter;
            text_7 = translate_text("Press Replay again. Back up your save first: the game autosaves.");
            LOW8(active_plugin_record) = set_game_text_translated(text_7);
        } else {
            last_option_press_frame = 0x80000000;
            int_2ebde0 = active_plugin_record;
        }
        return active_plugin_record;
    case 0x48:
        active_plugin_record = AT(uint64, text, 16);
        if (active_plugin_record)
            LOW32(active_plugin_record) = *(uint32 *)active_plugin_record + 3;
        else
            LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2f2f70 = active_plugin_record;
        return active_plugin_record;
    case 0x49:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        convoy_spawn_request = active_plugin_record;
        return active_plugin_record;
    case 0x4A:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        int_2fffdc = active_plugin_record;
        return active_plugin_record;
    case 0x4B:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        vehicle_menu_option_value = active_plugin_record;
        return active_plugin_record;
    case 0x4C:
        int_2e2ac4 = 1;
        return active_plugin_record;
    case 0x4D:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2deac0 = active_plugin_record;
        return active_plugin_record;
    case 0x4E:
        if (AT(uint32, text, 4) == 2)
            int_2eddc0 = 1;
        else
            int_2edd74 = 1;
        return active_plugin_record;
    case 0x4F:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        pending_ped_action = active_plugin_record;
        return active_plugin_record;
    case 0x50:
        play_ui_sound(3);
        LOW8(active_plugin_record) = post_sound_or_event_code(AT(uint32, text, 4));
        return active_plugin_record;
    case 0x51:
        value_8 = AT(uint32, text, 4);
        if (value_8 < 0) {
            LOW8(active_plugin_record) = restore_saved_menu_position();
            int_2f3800 = 1;
            int_2f37f8 = 1;
        } else {
            LOW8(active_plugin_record) = jump_to_search_result(value_8);
        }
        return active_plugin_record;
    case 0x52:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        if ((active_plugin_record & 0xFFFFFFFE) == 0x3C) {
            vehicle_menu_entry_argument = AT(uint32, text, 4);
        } else {
            LOW32(active_plugin_record) = active_plugin_record + 1;
            vehicle_drive_option_choice = active_plugin_record;
        }
        return active_plugin_record;
    case 0x54:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2f9158 = active_plugin_record;
        return active_plugin_record;
    case 0x55:
        value_19 = AT(uint32, text, 4);
        if (value_19 == -4)
            goto LABEL_134;
        if (value_19 == -1) {
            int_2ede48 = 1;
        LABEL_134:
            is_outfit_pose_enabled = 0;
            int_2ca1f0 = 1;
            int_2ca1f4 = 1;
        }
        pending_preview_item = value_19;
        goto LABEL_251;
    case 0x56:
        value_4 = AT(uint32, text, 4);
        goto LABEL_47;
    case 0x57:
        LOW8(active_plugin_record) = queue_menu_command(AT(uint32, text, 4));
        return active_plugin_record;
    case 0x58:
        LOW32(active_plugin_record) = AT(uint32, text, 4) + 1;
        int_2e23d8 = active_plugin_record;
        return active_plugin_record;
    case 0x59:
        if ((*(uint64 *)GAME_D05CEC0)) {
            LOW32(active_plugin_record) = AT(uint32, text, 4);
            int_303568 = active_plugin_record;
            return active_plugin_record;
        }
        text_4 = "No mission is running";
        goto LABEL_6;
    case 0x5A:
        pee_action_request = 1;
        return active_plugin_record;
    case 0x5B:
        active_plugin_record = AT(uint32, text, 4);
        if ((uint64)active_plugin_record > 9)
            return active_plugin_record;
        LOW32(active_plugin_record) = data_222860[6 * active_plugin_record];
        goto LABEL_267;
    case 0x5C:
        current_collectibles_data = collectibles_data;
        if (collectibles_data) {
            value_20 = AT(uint32, text, 4);
            if ((int)value_20 < 0 || (uint32)value_20 >= AT(uint16, collectibles_data, 12)) {
                value_23 = AT(uint16, collectibles_data, 14);
                value_22 = 0;
                value_21 = 0;
            } else {
                value_21 = 1;
                value_22 = *(uint16 *)(collectibles_data + 20 * value_20 + 44);
                value_23 = value_22 + *(uint16 *)(collectibles_data + 20 * value_20 + 46);
            }
            current_collectibles_item_table = collectibles_item_table;
            value_34 = value_22;
            value_35 = value_20 == -1;
            while (((value_34 < value_23) & (uint8)value_21) != 0) {
                value_36 = *(uint32 *)(collectibles_item_table + 4 * value_34++) == 0;
                value_35 |= value_36;
            }
            value_37 = (uint32)(32 * value_22) + collectibles_data + 52;
            while (value_22 < value_23) {
                LOW32(value_38) = value_35;
                if ((uint32)value_20 == -3) {
                    value_39 = AT(uint16, current_collectibles_data, 12);
                    if (*(uint16 *)(value_37 + 20 * value_39 + 6))
                        value_38 =
                            *(uint32 *)(current_collectibles_item_table + 4 * value_22 + 512) < *(uint32 *)(value_37 + 20 * value_39);
                    else
                        LOW32(value_38) = 0;
                }
                *(uint32 *)(current_collectibles_item_table + 4 * value_22++) = value_38;
                value_37 += 32;
            }
        LABEL_250:
            ++game_native_call_count;
            goto LABEL_251;
        }
        if (int_2f43e8) {
            text_4 = "Data file differs (send the matching loader)";
            goto LABEL_6;
        }
        text_5 = get_data_file_status_text("imap");
        goto LABEL_7;
    case 0x5D:
        LOW32(active_plugin_record) = AT(uint32, text, 4);
        storm_chase_request = active_plugin_record;
        return active_plugin_record;
    case 0x5E:
        LOW32(active_plugin_record) = 1 << AT(uint8, text, 4);
        portal_shot_request_bits |= active_plugin_record;
        return active_plugin_record;
    case 0x5F:
        value_7 = AT(uint32, text, 4);
        if (value_7 == 1) {
            stepped_list_value = find_stepped_list_value(&menu_options_data_2c406c, 8u, camera_step_setting, 1);
            if (stepped_list_value == camera_step_setting) {
                text_4 = "Already at the highest value";
                goto LABEL_6;
            }
        } else {
            stepped_list_value = find_stepped_list_value(&menu_options_data_2c406c, 8u, camera_step_setting, -1);
            if (!value_7) {
                reset_camera_settings();
                goto LABEL_251;
            }
            if (stepped_list_value == camera_step_setting) {
                text_4 = "Already at the lowest value";
                goto LABEL_6;
            }
        }
        camera_step_setting = stepped_list_value;
        ++game_script_call_count;
        ++option_change_revision;
    LABEL_234:
        LOW8(active_plugin_record) = play_ui_sound(5);
        return active_plugin_record;
    case 0x60:
        int_2f1e78 = 1;
        return active_plugin_record;
    default:
        goto LABEL_251;
    }
    goto LABEL_6;
}

extern Vec256 ymmword_2CABD0;

// Steps an option's value up or down within limits and logs it.
int64 change_option_value(int64 text, int arg_1, int arg_2) {
    int64 result, value_1, value_2, value_4, i, j, value_15;
    char value_3, value_11;
    int value_5, value_7, value_8, value_13, value_16, value_18;
    bool value_6, value_12;
    uint32 value_9, value_10, value_14, value_17;
    Vec256 *pointer_1;
    int *current_random_outfit_second_option;
    char *text_2;
    char *text_3;
    uint32 *pointer_2;
    int *current_is_colour_picker_open;
    uint8 *pointer_3;
    float *pointer_4;
    uint8 *text_4;

    LOW8(result) = *(uint8 *)text;
    pointer_1 = *(Vec256 **)(text + 16);
    if ((uint8)(*(uint8 *)text - 3) <= 1u) {
        edited_option_value_pointer = AT(uint64, text, 16);
        if ((uint8)result == 4)
            value_1 = AT(uint64, text, 40);
        else
            value_1 = 0;
        edited_option_callback = value_1;
        value_2 = 0;
        do {
            if (value_2 == 47)
                break;
            value_3 = *(uint8 *)(AT(uint64, text, 8) + value_2);
            ((uint8 *)&data_3031a0)[value_2++] = value_3;
        } while (value_3);
        LOW8(result) = *(uint8 *)text;
    }
    if ((uint8)result == 4) {
        if (arg_1 + LOW32(pointer_1->m256_f32[0]) < 0) {
            value_5 = AT(uint32, text, 28);
        } else {
            value_5 = 0;
            if (arg_1 + LOW32(pointer_1->m256_f32[0]) <= AT(uint32, text, 28))
                value_5 = LOW32(pointer_1->m256_f32[0]) + arg_1;
        }
        LOW32(pointer_1->m256_f32[0]) = value_5;
    LABEL_37:
        if (pointer_1 == (Vec256 *)&cloud_amount_setting || pointer_1 == (Vec256 *)&cloud_height_setting && !weather_override_mode) {
            weather_override_mode = 2;
        } else {
            for (i = 0;; i += 4) {
                if (i == 20) {
                    value_11 = 1;
                    goto LABEL_52;
                }
                pointer_2 = (uint32 *)&ymmword_2CABD0.m256_f32[i];
                value_10 = LOW32(ymmword_2CABD0.m256_f32[i]) - 2;
                if ((Vec256 *)((char *)&theme_color_slots + i * 4) == pointer_1 && value_10 < 0xD)
                    break;
                if (((Vec256 *)&ymmword_2CABD0.m256_f32[i + 1] == pointer_1 || (Vec256 *)&ymmword_2CABD0.m256_f32[i + 2] == pointer_1 ||
                     (Vec256 *)&ymmword_2CABD0.m256_f32[i + 3] == pointer_1) &&
                        *pointer_2 != 1 ||
                    (!((uint64)pointer_1 ^ (uint64)&int_2cb814 | (i * 4) ^ 0x10) ||
                     !((uint64)pointer_1 ^ (uint64)&int_2cabc8 | (i * 4) ^ 0x40)) &&
                        !*pointer_2) {
                    LOW32(ymmword_2CABD0.m256_f32[i]) = 1;
                    goto LABEL_51;
                }
            }
            value_12 = i == 16;
            pointer_3 = (uint8 *)&data_2bf240;
            pointer_4 = &ymmword_2CABD0.m256_f32[i + 1];
            if (value_12)
                pointer_3 = (uint8 *)&data_2bf210;
            for (j = 0; j != 3; ++j) {
                value_13 = pointer_3[3 * value_10 + j];
                *(uint32 *)pointer_4++ = value_13;
            }
        }
    LABEL_51:
        value_11 = 0;
    LABEL_52:
        if (is_colour_picker_open && menu_options_int_2cac10) {
            current_is_colour_picker_open = &menu_options_int_2cac10;
            if (pointer_1 != (Vec256 *)&is_colour_picker_open)
                current_is_colour_picker_open = &is_colour_picker_open;
            *current_is_colour_picker_open = 0;
        } else if (value_11 && !(uint32)get_color_list_kind((uint32)menu_page_number, text)) {
            goto LABEL_60;
        }
        ++option_change_revision;
    LABEL_60:
        ++game_script_call_count;
        return play_ui_sound(5);
    }
    result = (uint8)result;
    if ((uint8)result != 3) {
        if ((uint8)result == 2) {
            LOW32(pointer_1->m256_f32[0]) ^= 1u;
            if (LOW32(pointer_1->m256_f32[0]) &&
                (pointer_1 == (Vec256 *)&random_outfit_first_option || pointer_1 == (Vec256 *)&random_outfit_second_option)) {
                current_random_outfit_second_option = &random_outfit_second_option;
                if (pointer_1 != (Vec256 *)&random_outfit_first_option)
                    current_random_outfit_second_option = &random_outfit_first_option;
                *current_random_outfit_second_option = 0;
                ++game_native_call_count;
            }
            text_2 = "ON";
            if (!LOW32(pointer_1->m256_f32[0]))
                text_2 = "off";
            write_log_line("set p%d '%s' %s", (uint32)menu_page_number, AT(uint64, text, 8), text_2);
            goto LABEL_37;
        }
        return result;
    }
    value_4 = LOW_INT32(pointer_1->m256_f32[0]);
    if (arg_1 < 0) {
        if ((int)value_4 <= AT(uint32, text, 24)) {
            text_3 = "Already at the lowest value";
            goto LABEL_69;
        }
    } else if (arg_1 && (int)value_4 >= AT(uint32, text, 28)) {
        text_3 = "Already at the highest value";
    LABEL_69:
        text_4 = translate_text(text_3);
        return show_refusal_message(text_4);
    }
    if (pointer_1 == (Vec256 *)&camera_step_setting) {
        result = find_stepped_list_value(&menu_options_data_2c4080, 0x14u, value_4, arg_1);
    } else {
        value_18 = AT(uint32, text, 32);
        value_16 = AT(uint32, text, 24);
        value_17 = AT(uint32, text, 28);
        if (is_slider_with_marker(text)) {
            result = AT(uint32, text, 40);
            value_6 = (uint32)value_4 != (uint32)result || arg_1 <= 0;
            if (arg_2 && !value_6)
                return result;
            if (value_6 && (int)value_4 <= (int)result) {
                value_7 = value_16;
                value_8 = value_18;
                value_9 = AT(uint32, text, 40);
            } else {
                value_8 = AT(uint32, text, 44);
                value_9 = value_17;
                value_7 = AT(uint32, text, 40);
            }
        } else {
            value_7 = value_16;
            value_9 = value_17;
            value_8 = value_18;
        }
        result = value_7;
        value_14 = value_9;
        value_15 = value_4 + arg_1 * (int64)value_8;
        if (value_15 < (int)value_9)
            value_14 = value_15;
        if (value_15 >= result)
            result = value_14;
    }
    if ((uint32)result != (uint32)value_4) {
        LOW32(pointer_1->m256_f32[0]) = result;
        goto LABEL_37;
    }
    return result;
}

// Probably: sets a pending request value, or toggles a flag for code -4.
int64 queue_menu_command(int arg_1) {
    int64 result;

    if (arg_1 == -4) {
        result = is_emote_group_mode_on == 0;
        is_emote_group_mode_on = is_emote_group_mode_on == 0;
        ++game_native_call_count;
    } else {
        if (arg_1 == -5 || arg_1 >= 0) {
            is_emote_file_loaded = 1;
            ++game_native_call_count;
        }
        result = arg_1 + (uint32)(arg_1 >= 0);
        queued_menu_command = arg_1 + (arg_1 >= 0);
    }
    return result;
}

// ============================================================================
//  Option States
// ============================================================================

// Tells whether an option's value counts as on, not Off or Game.
int64 is_setting_value_on(int64 arg_1) {
    int64 result;
    int value_1;
    uint8 *pointer_1;
    uint8 **pointer_2;

    pointer_1 = 0;
    if (*(uint8 *)arg_1 == 4) {
        pointer_2 = *(uint8 ***)(arg_1 + 40);
        if (pointer_2)
            pointer_1 = *pointer_2;
        else
            pointer_1 = 0;
    }
    if (!AT(uint64, arg_1, 16))
        return 0;
    result = 1;
    if (*(uint8 *)arg_1 == 2)
        return result;
    if (!pointer_1)
        return 0;
    value_1 = *pointer_1;
    if (value_1 == 71) {
        if (pointer_1[1] == 97) {
            result = 0;
            if (pointer_1[2] == 109)
                return pointer_1[3] == 101;
            return result;
        }
        return 0;
    }
    if (value_1 != 79 || pointer_1[1] != 102 || pointer_1[2] != 102)
        return 0;
    return result;
}

// Returns the hash behind a row number of a dynamic list.
int64 get_list_item_hash(int64 to_option_index) {
    if ((int)to_option_index < 3004) {
        if ((int)to_option_index >= 2492 && (int)to_option_index - 2492 < spawn_file_entry_state)
            return *(uint64 *)(long_2e1db8 + 8LL * (uint32)(to_option_index - 2492));
    } else if ((int)to_option_index - 3004 < (uint32)get_saved_item_count()) {
        return *(uint64 *)(favorite_vehicle_list + 32LL * (uint32)(to_option_index - 3004) + 16);
    }
    return 0;
}

// Finds an option's table index by its key, with a small cache.
int64 find_option_index_by_key(int64 arg_1) {
    int64 result, value_1;
    uint64 *current_local_player_slot_table;

    result = menu_options_data_2e1b90[(uint8)arg_1];
    current_local_player_slot_table = (uint64 *)local_player_slot_table;
    if (*(uint64 *)(local_player_slot_table + 12 * result) != arg_1) {
        value_1 = 0;
        result = -1;
        while (value_1 != 2492) {
            if (*current_local_player_slot_table == arg_1) {
                result = (uint32)value_1;
                menu_options_data_2e1b90[(uint8)arg_1] = value_1;
                return result;
            }
            ++value_1;
            current_local_player_slot_table = (uint64 *)((char *)current_local_player_slot_table + 12);
        }
    }
    return result;
}

// Returns the text explaining why an action cannot run now.
int64 get_blocked_reason_text(char arg_1) {
    bool value_1;
    char *text;

    if ((arg_1 & 1) != 0)
        return (int64)translate_text("NO PLAYER");
    if ((arg_1 & 4) != 0)
        return (int64)translate_text("LOADING");
    if ((arg_1 & 2) != 0)
        return (int64)translate_text("PAUSED");
    if ((arg_1 & 0x10) != 0)
        return (int64)translate_text("SWITCHING");
    if ((arg_1 & 0x40) != 0)
        return (int64)translate_text("PLAYER DEAD");
    value_1 = (arg_1 & 8) == 0;
    text = "SCREEN FADED";
    if (value_1)
        text = "NO CONTROL";
    return (int64)translate_text(text);
}

// Probably: tests whether a row kind belongs to a fixed set.
int64 is_special_menu_row_kind(uint32 arg_1) {
    uint32 value_1;
    int64 value_2;
    int value_3;

    value_1 = 1;
    if (arg_1 <= 0x30) {
        value_2 = 0x1028000048680LL;
        if (_bittest64(&value_2, arg_1))
            return value_1;
    }
    if (arg_1 - 216 <= 9) {
        value_3 = 515;
        if (_bittest(&value_3, arg_1 - 216))
            return value_1;
    }
    if (arg_1 == 113)
        return value_1;
    if (arg_1 == 123)
        return value_1;
    if ((uint32)is_row_in_listed_set(arg_1))
        return value_1;
    value_1 = 0;
    if (arg_1 != 155)
        return value_1;
    else
        return is_picture_feature_enabled(1);
}

// Probably: checks whether the selected row's hash is in a fixed list for certain row kinds.
int64 is_row_in_listed_set(int arg_1) {
    uint64 value_1;
    int64 value_2, result, value_3, value_8;
    uint32 value_4, value_6, value_7, value_9;
    bool value_5;

    value_1 = (uint32)(arg_1 - 23);
    if ((uint32)value_1 <= 0x2D && (value_2 = 0x200000000101LL, _bittest64(&value_2, value_1)) || (result = 0, arg_1 == 255)) {
        value_3 = 0;
        value_4 = *(uint32 *)(item_info_records + 20LL * (uint32)open_submenu_index);
        result = 1;
        while (value_3 != 48) {
            value_5 = *(uint32 *)((char *)&menu_options_data_27dba0 + value_3) == value_4;
            value_3 += 4;
            if (value_5)
                return result;
        }
        value_6 = 203;
        value_7 = 0;
        while (value_7 < value_6) {
            value_8 = (value_6 + value_7) >> 1;
            value_9 = menu_options_data_27dbd0[value_8];
            if (value_9 == value_4)
                return result;
            if (value_9 >= value_4)
                value_6 = (value_6 + value_7) >> 1;
            else
                value_7 = value_8 + 1;
        }
        return 0;
    }
    return result;
}

// Probably: walks 51 listed toggles and returns a matching active one or a count.
int64 find_active_toggle_entry(int arg_1, int64 favourite_vehicle_index, uint64 arg_2) {
    uint64 value_1, value_7, value_10, value_11, value_14, value_17, value_18, value_19;
    int64 value_2, current_active_toggle_bits, value_12, value_13, result;
    uint32 value_3, value_5, value_8, value_15, value_20;
    int value_4, is_toggle_active_2, value_21;
    bool value_6, value_9, value_16;
    int **pointer_1;
    int *pointer_2;

    value_21 = arg_1;
    if (!first_person_option_choice) {
        value_10 = 0;
        value_11 = 1;
        value_12 = 0x7BFEFBFBF7FBELL;
        value_20 = 0;
        while (value_10 != 51) {
            if (_bittest64(&value_12, value_10))
                is_toggle_active_2 = is_toggle_active(menu_options_data_27e3b0[value_10]);
            else
                is_toggle_active_2 = 0;
            arg_2 = value_10;
            value_13 = 1LL << value_10;
            value_19 = value_11;
            value_18 = arg_2;
            value_17 = arg_2 + 1;
            while ((value_13 & 0x401040408041LL) != 0 && value_11 <= 0x32 && _bittest64(&value_12, value_11) && !is_toggle_active_2)
                is_toggle_active_2 = is_toggle_active(menu_options_data_27e3b0[value_11++]);
            if (is_toggle_active_2) {
                arg_1 = value_21;
                value_14 = value_19;
                if (value_20 == value_21) {
                    value_15 = value_20 + 1;
                    LOW32(arg_2) = menu_options_data_27e3b0[value_18];
                    value_16 = value_18 >= 0x33;
                    goto LABEL_35;
                }
                ++value_20;
            } else {
                arg_1 = value_21;
                value_14 = value_19;
            }
            value_10 = value_17;
            value_11 = value_14 + 1;
        }
        value_15 = value_20;
        value_16 = 1;
    LABEL_35:
        result = -99;
        if (arg_1 < 0)
            result = value_15;
        if (!value_16)
            return (uint32)arg_2;
        return result;
    }
    value_1 = 0;
    pointer_1 = (int **)&menu_options_data_225430;
    value_2 = 0x40210104021LL;
    value_3 = 0;
    value_4 = -1;
    value_5 = 0;
    while (1) {
        value_6 = int_2ede38 == 0 || value_1 >= 0x2F;
        if (value_6) {
            value_8 = value_3;
            goto LABEL_41;
        }
        if (_bittest64(&value_2, value_1)) {
            value_4 = value_1;
            goto LABEL_15;
        }
        if (((1LL << value_1) & 0x7BFDEFEFBFCELL) == 0)
            break;
        pointer_2 = *pointer_1;
        if (*pointer_1 == &int_2edeec)
            break;
        if (pointer_2 == &player_size_percent)
            break;
        if (pointer_2 == &int_2edee8)
            break;
        current_active_toggle_bits = active_toggle_bits;
        arg_1 = value_21;
        value_7 = value_5++;
        if (_bittest64(&current_active_toggle_bits, value_7))
            break;
    LABEL_15:
        ++value_1;
        pointer_1 += 6;
    }
    if (value_4 >= 0) {
        value_8 = value_3 + 1;
        value_9 = value_3++ == arg_1;
        if (value_9)
            goto LABEL_41;
    }
    value_9 = value_3++ == arg_1;
    if (!value_9) {
        value_4 = -1;
        goto LABEL_15;
    }
    value_8 = value_3;
    value_4 = value_1;
LABEL_41:
    result = -99;
    if (arg_1 < 0)
        result = value_8;
    if (!value_6)
        return (uint32)value_4;
    return result;
}

// Tells whether the option with this id is currently switched on.
uint64 is_toggle_active(uint32 arg_1) {
    if (arg_1 == 63)
        return (uint32)int_2ede38;
    if (arg_1 <= 0x3F)
        return wardrobe_slot_counts[arg_1] >= 2;
    return ((uint64)active_toggle_bits >> arg_1) & 1;
}

// Returns why an option cannot be used, or nothing.
const char *get_option_unavailable_reason(int *pointer_1) {
    const char *result;

    if ((*(uint64 *)0x9200000834) >= 0)
        return 0;
    if (pointer_1 == &is_display_bit5_on) {
        if (!are_display_hooks_installed())
            return "not available";
    } else if (pointer_1 == &is_display_bit6_on) {
        return "needs an unlocked game";
    }
    if (pointer_1 != &display_option_first_setting && pointer_1 != &display_option_second_setting) {
        if (pointer_1 == &is_outfit_protection_enabled)
            return "Model Swap does it";
        result = 0;
        if (pointer_1 == &is_video_flag_bit20_enabled)
            result = "needs an unlocked game";
        if (pointer_1 == (int *)&menu_options_data_2ceb18)
            result = "needs an unlocked game";
        if (pointer_1 == &is_display_bit7_on)
            return "needs an unlocked game";
        return result;
    }
    if (!are_display_hooks_installed())
        return "not available";
    result = 0;
    if (!(*(uint64 *)GAME_E4E7650))
        return "PS5 Pro only";
    return result;
}

// Returns whether one of three graphics options should be active.
int64 is_display_option_on(int arg_1) {
    bool value_1;

    if (!arg_1)
        return is_display_feature_allowed(is_display_bit5_on);
    if (!(*(uint64 *)GAME_E4E7650))
        return is_display_feature_allowed(0);
    if (arg_1 == 1)
        value_1 = display_option_first_setting == 1;
    else
        value_1 = display_option_second_setting == 2;
    return is_display_feature_allowed(value_1);
}

// Checks whether a list entry's stored id equals the active one.
int64 is_entry_currently_chosen(int arg_1, int64 arg_2) {
    return chosen_entry_hash && chosen_entry_hash == *(uint32 *)(local_player_slot_table + 12LL * arg_1 + 8);
}

// Scans a byte list in a direction for the next value past the current one.
int64 find_stepped_list_value(int64 arg_1, uint32 arg_2, int arg_3, int arg_4) {
    uint32 value_1;
    int64 result;

    value_1 = 0;
    if (arg_4 <= 0)
        value_1 = arg_2 - 1;
    while (value_1 < arg_2) {
        result = AT(uint8, arg_1, value_1);
        if (arg_4 <= 0) {
            if (arg_3 > (int)result)
                return result;
        } else if (arg_3 < (int)result) {
            return result;
        }
        value_1 += arg_4;
    }
    return (uint32)arg_3;
}

// Says whether a number option has a default value strictly inside its range.
int64 is_slider_with_marker(int64 text) {
    int64 result;
    int value_1;

    result = 0;
    if (*(uint8 *)text == 3 && AT(int, text, 44) > 0) {
        value_1 = AT(uint32, text, 40);
        if (AT(uint32, text, 24) < value_1)
            return value_1 < AT(uint32, text, 28);
    }
    return result;
}

// Returns the first and last value of an option's list of choices.
int64 get_choice_range(int arg_1, int64 text, uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1;
    uint64 value_2;
    int value_3, value_5, shifted_accent_color;
    int64 value_4, value_6;

    value_1 = 0;
    switch (arg_1) {
    case '6':
        if (*(uint8 *)text == 1) {
            value_2 = AT(uint32, text, 4);
            goto LABEL_10;
        }
        break;
    case '7':
        if (*(uint8 *)text == 5) {
            value_2 = (get_theme_traits() - (char *)data_27f5d0) / 3;
            goto LABEL_10;
        }
        break;
    case '8':
        if (!*(uint8 *)text) {
            value_3 = data_2c1720[AT(uint8, text, 4)];
            *pointer_2 = value_3;
            *pointer_1 = value_3;
            goto LABEL_17;
        }
        break;
    case '9':
        if (!*(uint8 *)text) {
            value_2 = AT(uint8, text, 4);
        LABEL_10:
            if ((uint32)value_2 <= 0x24) {
                value_4 = 0x100400841LL;
                if (!_bittest64(&value_4, value_2)) {
                    value_5 = data_27f5d0[3 * (uint32)value_2];
                    value_6 = 1LL << value_2;
                    shifted_accent_color = get_shifted_accent_color(data_27f5d0[3 * (uint32)value_2]);
                    *pointer_1 = shifted_accent_color;
                    if ((value_6 & 0x1CFFAAF738LL) == 0)
                        shifted_accent_color = get_shifted_accent_color((uint32)(value_5 + 1));
                    goto LABEL_16;
                }
            }
        }
        break;
    case ';':
        if (!*(uint8 *)text) {
            *pointer_1 = data_2665a0[10 * AT(uint8, text, 4) + 2];
            shifted_accent_color = data_2665a0[10 * AT(uint8, text, 4) + 3];
        LABEL_16:
            *pointer_2 = shifted_accent_color;
        LABEL_17:
            value_1 = 1;
        }
        break;
    default:
        return value_1;
    }
    return value_1;
}

// ============================================================================
//  Saved And Catalog
// ============================================================================

// Returns the position of the nth saved item of a kind.
int64 find_nth_saved_item(int64 arg_1, int arg_2) {
    uint64 saved_item_count, value_1;
    int64 i;

    saved_item_count = (uint32)get_saved_item_count();
    value_1 = 0;
    for (i = favorite_vehicle_list + 16;; i += 32) {
        if (arg_2 < 0 || value_1 >= saved_item_count)
            return -1;
        if ((uint32)is_saved_item_of_kind(i, arg_1)) {
            if (arg_2-- == 0)
                break;
        }
        ++value_1;
    }
    return (uint32)value_1;
}

// Returns the number of saved items, at most 200.
int64 get_saved_item_count(void) {
    uint16 value_1;

    if (!are_favorites_loaded)
        return 0;
    value_1 = 200;
    if ((uint16)AT(uint32, favorite_vehicle_list, 8) < 0xC8u)
        return (uint16)AT(uint32, favorite_vehicle_list, 8);
    return value_1;
}

// Checks the kind of a saved item and that its model is allowed.
int64 is_saved_item_of_kind(int64 arg_1, int arg_2) {
    uint32 value_1;
    int value_2, value_4;
    bool value_3;
    int64 result;

    value_1 = AT(uint32, arg_1, 8);
    value_2 = value_1 >> 28;
    value_3 = (value_1 & 0xF0800000) == 1350565888;
    value_4 = 6;
    if (!value_3)
        value_4 = value_2;
    result = 0;
    if (value_4 == arg_2) {
        if (arg_2 != 3 && arg_2)
            return 1;
        else
            return (uint32)is_model_allowed(*(uint64 *)arg_1) ^ 1;
    }
    return result;
}

// Builds a catalog entry's display name with gender tag in a rotating buffer.
char *get_catalog_entry_name(uint32 to_option_index) {
    int64 value_1;
    int catalog_gender_code;
    char *value_2;

    value_1 = 85LL * (menu_options_int_2e2864++ & 3);
    value_2 = &catalog_entry_name_buffer[value_1];
    catalog_entry_name_buffer[value_1] = 0;
    if (to_option_index <= 0x9BB && copy_catalog_label((int64)&catalog_entry_name_buffer[value_1], 4u, to_option_index)) {
        catalog_gender_code = get_catalog_gender_code(to_option_index);
        append_gender_tag(value_2, catalog_gender_code);
    }
    return value_2;
}

// Copies the game label of a catalog entry, or a built-in fallback text. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 copy_catalog_label(int64 text, uint32 arg_1, uint32 to_option_index) {
    int64 value_1, data_table_record;
    char *data_status_text;
    int buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    data_table_record = get_data_table_record(arg_1, to_option_index, buffer_1);
    if (data_table_record)
        data_status_text = (char *)(data_table_record + data_268180[10 * arg_1 + 6]);
    else
        data_status_text = get_data_status_text(buffer_1[0]);
    copy_label_text(text, data_status_text);
    return data_table_record != 0;
}

// Returns the two bit gender code of a catalog entry.
int64 get_catalog_gender_code(uint32 arg_1) {
    return (uint32)menu_options_data_240654[(*(uint8 *)(menu_options_long_2d16d8 + (arg_1 >> 2)) >> ((2 * arg_1) & 6)) & 3];
}

// Returns the favorites slot holding a key, or -1.
int64 find_favorite_slot(int64 arg_1) {
    int64 result, i, value_1;

    result = -1;
    if (arg_1) {
        for (i = 0; i != 230; ++i) {
            value_1 = *(uint64 *)(outfit_config_data + 8 * i + 512);
            if (!value_1)
                break;
            if (value_1 == arg_1)
                return (uint32)i;
        }
    }
    return result;
}

// Finds the option table index of a ped's model.
int64 find_catalog_index_of_ped(int64 entity) {
    int64 value_1, value_2, result, i;

    value_1 = AT(uint64, entity, 32);
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 96);
    else
        value_2 = 0;
    result = 1;
    for (i = 0; i != 29904; i += 12) {
        if (AT(uint64, local_player_slot_table, i) == value_2)
            return result;
        result = (uint32)(result + 1);
    }
    return 2493;
}

// Returns a text from a string table by entry index.
char *get_catalog_group_text(int arg_1) {
    return (char *)&data_26eb50 + *((uint16 *)&data_2668f0 + 8 * arg_1 + 7);
}

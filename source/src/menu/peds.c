// ============================================================================
//  Peds
//  Options for peds: zombies, spawning, nearby peds, possessing and ped
//  states.
//
//  In this file:
//    Menu Updates                                 7
//    Nearby Peds                                  10
//    Zombie Mode                                  11
//    Spawning And Removing                        9
//    Ped Checks                                   23
//    Ped Actions                                  18
//    Ped Values                                   26
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Updates
// ============================================================================

extern Vec256 ymmword_244AE0;

// Runs the options that act on nearby or selected peds each frame. Careful: this C does not know where the
// original gets edx, r8, r9, rcx from; the ELF uses the exact code.
int64 update_ped_options(double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_8, vector_9, vector_10, vector_11, vector_13, vector_14, vector_15, vector_16, vector_19,
        vector_20, vector_21;
    Vec128 vector_22, vector_23, vector_25, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34,
        vector_35, vector_36, vector_37;
    Vec128 vector_38, vector_39, vector_40, vector_41, vector_42, vector_49, vector_50, vector_51, vector_52;
    Vec256 vector_4, vector_6, vector_7;
    Vec256 vector_5, vector_17, vector_24, vector_44, vector_45, vector_46, model_hash_7;
    int i, value_4, worn_items, value_14, value_16, value_18, current_ped_action_wait_frames, value_20, nearby_ped_handles, value_21,
        value_22, value_26, value_31, native_result;
    int nearby_ped_handles_2, value_52, held_entity_index, value_57, ii, value_64, value_67, value_72, held_entity_index_3,
        marked_ped_index, value_85, value_86, value_90, i6;
    int story_character_kind, ped_health_state_2, value_95, value_101, value_102, value_105, value_108, value_109, value_111, value_112,
        value_113, value_116, set_number_plate_text_2, nearby_vehicle_handles;
    int value_120, nearby_vehicle_index, value_126, value_129, player_position, drop_object, give_ped_weapon, value_130, value_132,
        value_133, saved_flags_index, story_character_kind_2, is_entity_in_attach_list_2, value_138;
    int story_character_kind_3, ped_relationship_group_hash, value_142, ped_relationship_group_hash_2, native_result_2, value_147,
        value_148, nearby_vehicle_handles_2, value_152, i14, value_154, value_155, value_156, value_157;
    int value_159, value_160, value_161, is_dead_ped_unlisted_2, nearby_vehicle_index_2, value_172, nearby_vehicle_handles_3,
        current_ped_toggle_choice, current_ped_toggle_choice_2, value_178, value_186, i18, value_189, value_195;
    int value_204, value_207, value_209, value_211, value_213, squared_rainbow_color, value_225, value_227, value_231, value_232, value_243,
        vehicle_seat_occupant_4, listed_object_index, listed_object_handles_2;
    int value_247, i25, i26, listed_object_handles_3, value_262, apply_toggle_to_object_2, value_268, value_270, value_271, i29, value_288,
        value_291, collision_flag, value_303;
    int value_314, value_315, value_316, value_327, value_328, value_333, value_335, value_336, value_342, value_344, value_348,
        can_control_entity_2, value_355, tracked_entity_slot_9;
    int ped_task_info_value_2, entity_45, value_358, ped_gender_letter, ped_gender_letter_2, entity_ped_gender, ped_gender_letter_3,
        value_361, entity_48, entity_49, value_368, is_entity_visible_native_2, value_373, value_377;
    int current_pending_ped_option_action, value_378, value_380, nearby_ped_handles_3, value_382, value_383, value_384, value_386,
        apply_outfit_request_2, nearby_ped_handles_4, value_391, native_result_4, value_396, value_397;
    int value_398, value_405, player_position_2;
    int64 value_1, current_picked_entity_list, current_pending_ped_action, current_picked_entity_list_2, j, game_global_pointer, entity,
        entity_2, value_3, value_5, value_6, current_ped_record_table, value_7, entity_3;
    int64 value_9, value_10, value_11, value_12, value_13, k, current_ped_record_table_2, value_17, entity_4, entity_5,
        current_ped_record_table_3, value_19, current_pending_ped_row_action, current_player_ped_data_pointer;
    int64 current_player_ped_data_pointer_2, entity_6, current_outfit_base_records, value_24, value_25, item_property, value_27, value_29,
        value_30, entity_7, current_player_ped_data_pointer_3, value_32, value_33, value_34;
    int64 value_36, value_38, current_ped_queue_table, value_39, value_40, i2, value_42, value_43, i3, current_ped_saved_value_list_2, i4,
        value_44, current_bodyguard_handle_list, value_46;
    int64 current_ped_saved_value_list_3, value_47, entity_8, value_48, value_49, value_53, value_54, value_55, i1, value_56,
        current_ped_queue_table_2, value_58, value_60, entity_9;
    int64 value_61, jj, entity_10, value_63, value_65, value_66, value_68, value_69, value_70, value_71, ped_vehicle, value_73, value_74,
        value_76;
    int64 value_77, value_79, value_80, current_ped_saved_value_list_4, value_82, value_83, value_84, kk, current_bodyguard_handle_list_2,
        value_89, value_91, i5, current_first_timed_ped_list, current_first_timed_ped_list_2;
    int64 current_second_timed_ped_list, value_93, entity_11, ped_2, ped_health_state, current_second_timed_ped_list_2, entity_12,
        game_global_pointer_2, value_97, value_99, entity_13, current_ped_parameter_copy_buffer_2, current_zombie_ped_list, value_100;
    int64 current_second_timed_ped_list_3, value_103, value_104, i7, value_106, value_107, value_110, current_queued_ped_handles_2,
        current_current_ped_job_state, value_114, value_117, i10, value_118, entity_14;
    int64 entity_15, value_119, i12, current_chosen_ped_voice_index, value_121, i13, entity_16, entity_17, value_122, value_123,
        current_nearby_vehicle_list, value_124, value_125, value_127;
    int64 entity_18, current_first_timed_ped_list_3, entity_19, ped_3, current_ped_spawn_group_size, value_131, i9, value_134, i8,
        value_135, value_136, ped_4, ped_vehicle_2, value_137;
    int64 value_139, vehicle_game_value, current_saved_ped_flag_list, value_140, value_141, value_149, current_picked_vehicle_handles,
        value_150, current_ped_order_queue, current_ped_order_queue_2, value_153, current_picked_vehicle_handles_2, entity_20,
        current_zombie_ped_list_2;
    int64 value_158, entity_21, entity_22, value_162, entity_23, entity_24, value_163, game_global_pointer_3, game_global_pointer_4,
        value_166, value_168, value_169, entity_25, entity_26;
    int64 value_170, current_picked_vehicle_handles_3, value_171, current_ped_order_queue_4, i16, value_174, i17, value_177, value_179,
        value_180, value_181, value_182, value_184, value_185;
    int64 value_187, value_188, entity_27, current_ped_order_queue_5, value_192, value_193, value_194, value_197, ped_8, value_198,
        value_199, value_200, value_201, value_202;
    int64 value_203, value_206, i19, i20, value_208, current_effect_entity_lists, value_212, value_214, entity_28, entity_29, value_215,
        value_217, value_221, i21;
    int64 entity_30, value_222, value_223, entity_31, entity_32, game_global_pointer_5, entity_33, entity_35, value_230, value_233,
        value_234, i22, value_235, i23;
    int64 value_237, value_238, current_nearby_vehicle_list_2, value_239, value_240, entity_36, value_241, entity_37,
        current_nearby_vehicle_list_3, current_chosen_ped_style_index, current_listed_object_records, value_245, value_246, value_248;
    int64 i24, value_249, current_listed_object_handles, value_250, value_251, current_listed_object_handles_2, entity_38, value_253, i27,
        value_255, value_256, value_257, value_258, value_259;
    int64 value_260, value_261, value_264, value_265, value_266, value_269, value_276, value_278, value_279, value_280, i28, value_282,
        value_283, entity_39;
    int64 entity_40, value_284, value_285, entity_41, entity_42, value_286, value_289, entity_43, value_292, value_293, value_294,
        value_295, value_296, value_297;
    int64 value_298, value_299, model_hash, model_hash_2, value_300, value_302, current_ped_order_choice, current_targeted_ped_handles,
        value_304, value_305, value_306, i31, model_hash_3, model_hash_4;
    int64 value_307, value_308, value_309, value_310, value_311, value_313, native_result_3, current_ped_order_list, i32, value_317,
        value_318, value_319, value_320, value_321;
    int64 value_322, value_323, value_324, value_325, i30, value_326, game_global_pointer_6, game_global_pointer_7, value_334,
        game_global_pointer_8, value_337, value_340, value_343, typed_pool_entry;
    int64 value_345, value_346, i34, value_349, value_350, i35, value_351, entity_44, value_353, ped_9, current_listed_object_records_2,
        value_354, archetype, current_listed_object_records_3;
    int64 result, i36, entity_46, entity_47, value_359, bodyguard_slot_5, game_global_pointer_9, ped_11, value_363, entity_50, entity_51,
        i37, value_367, value_369;
    int64 entity_52, value_370, value_371, value_374, current_nearby_ped_list_2, value_375, value_376, current_object_scan_result_buffer_2,
        entity_53, current_outfit_change_queue, current_outfit_change_queue_2, value_381, value_385, value_387;
    int64 item_property_2, n, value_388, value_389, value_394, current_queued_ped_handles_3, current_ped_record_table_4, value_400,
        value_401, value_402, value_404, value_406, value_407, value_408;
    int64 value_409, value_410;
    uint32 value_2, value_8, reserve_look_record_slot_2, value_28, value_35, value_98, value_151, value_164, vehicle_seat_occupant,
        value_196, vehicle_seat_occupant_2, vehicle_seat_occupant_3, value_205, closest_paint_token;
    uint32 value_216, value_218, value_220, value_226, value_272, value_273, value_274, value_275, value_277, value_287, value_301,
        ped_task_info_value, value_312, value_338;
    uint32 value_357, value_360, vehicle_seat_occupant_5, value_362, i15, value_379, item_category_hash, value_393, value_395, value_399;
    bool value_15, value_87, value_88, value_143, value_144, value_145, value_183, value_330, value_331, value_332, value_347, value_372,
        value_392;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, model_hash_5, wide_22, wide_23, current_current_vehicle_handle,
        wide_24, wide_25, entity_55;
    int64 m, worn_items_2, value_37, value_41;
    uint64 current_pending_dress_item, value_45, value_50, mm, nn, value_59, value_62, value_75, value_78, value_81, value_96, i11, ped_5,
        ped_6;
    uint64 value_167, value_173, value_175, value_190, ped_7, value_210, entity_34, value_228, value_229, value_236, value_242, value_244,
        value_252, value_254;
    uint64 value_263, value_267, value_281, value_339, i33, value_341, value_352, ped_10, value_364;
    int64 value_23, queue_spawn;
    uint8 value_51, value_92, value_365, value_366, value_403;
    int held_entity_index_2, show_two_line_text_2, is_entity_type_state_three_2, is_entity_type_state_three_3, is_ped_mission_population_2,
        has_free_task_slots_2, is_entity_in_effect_list_2, is_locked_target_entity_2, value_329;
    Vec128 vector_12, vector_18, vector_26, vector_43, vector_47, vector_48;
    char player_info_byte, value_94, value_115, current_is_vehicle_task_running, value_128, value_146, value_176, value_224,
        is_entity_vehicle_2, value_356, value_390;
    float amount_2, atan2_approx_2, atan2_approx_3, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12, amount_13;
    float amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, squared_distance_to_entity,
        amount_23, amount_24, current_zombie_count_setting, current_zombie_count_setting_2;
    float amount_25, amount_26, score_entity, amount_27, amount_28;
    int32 is_entity_on_native_check_2, value_165, value_219, value_290;
    uint32 value_191;
    int16 catalog_index;
    uint64 *current_nearby_ped_list;
    char *text_2;
    int64 *current_picked_entity_list_3;
    int128 *tracked_entity_slot;
    uint8 *text_3;
    char *text_4;
    uint8 *text_5;
    uint32 *current_worn_item_buffer;
    uint32 *pointer_1;
    uint8 *text_6;
    uint64 *bodyguard_slot;
    uint8 *text_7;
    int64 *bodyguard_slot_2;
    uint64 *pointer_2;
    char *text_8;
    uint8 *text_9;
    const char *text_10;
    int64 *job_entity;
    uint64 *current_ped_saved_value_list;
    Vec128 *pointer_3;
    int128 *job_entity_2;
    int128 *tracked_entity_slot_2;
    int128 *tracked_entity_slot_3;
    int64 *tracked_entity_slot_4;
    int *current_ped_parameter_copy_buffer;
    int64 *pointer_4;
    uint32 *current_queued_ped_handles;
    uint8 *text_11;
    uint8 *text_12;
    uint32 *current_current_ped_job_state_2;
    uint8 *text_13;
    uint8 *text_14;
    const char *text_15;
    uint8 *text_16;
    const char *text_17;
    char *text_18;
    int128 *job_entity_3;
    const char *text_19;
    const char *text_20;
    uint32 *current_ped_scan_result_buffer;
    char *text_21;
    uint8 *text_22;
    char *text_23;
    uint8 *text_24;
    uint32 *current_ped_scan_result_buffer_2;
    int64 *pointer_5;
    uint32 *current_ped_order_queue_3;
    const char *text_25;
    char *text_26;
    uint64 *pointer_6;
    uint8 *text_27;
    Vec256 *pointer_7;
    int64 *pointer_8;
    int128 *tracked_entity_slot_5;
    Vec256 *pointer_9;
    uint8 *text_28;
    int64 *tracked_entity_slot_6;
    int128 *pointer_10;
    uint64 *pointer_11;
    uint64 *pointer_12;
    Vec128 *pointer_13;
    int128 *pointer_14;
    uint8 *pointer_15;
    int128 *tracked_entity_slot_7;
    uint32 *current_object_scan_result_buffer;
    uint8 *text_29;
    int128 *tracked_entity_slot_8;
    uint64 *pointer_16;
    char *text_30;
    uint8 *text_31;
    int64 *pointer_17;
    uint64 *bodyguard_slot_3;
    uint64 *bodyguard_slot_4;
    uint8 *text_32;
    char *text_33;
    uint8 *text_34;
    int *ped_anim_set_field;
    int *ped_anim_set_field_2;
    char *catalog_group_text;
    char *text_35;
    uint32 *current_ped_parameter_copy_buffer_3;
    uint8 *text_36;
    uint8 *text_37;
    char buffer_1[12];
    Vec256 job_entity_4[32];
    uint128 buffer_2[2];
    uint8 current_ped_door_value[48];
    int128 *pointer_18;
    int128 model_hash_6[2];
    uint8 *entity_54;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_3);
    value_31 = 0;
    value_32 = 0;
    value_33 = 0;
    value_34 = 0;
    value_122 = 0;
    value_192 = 0;
    value_193 = 0;
    for (i = 0; i <= 63 && i < picked_entity_count; ++i) {
        value_1 = 16LL * i;
        if (!get_entity_from_handle((uint64 *)(value_1 + picked_entity_list))) {
            current_picked_entity_list = picked_entity_list;
            --i;
            AT(uint64, picked_entity_list, value_1) = *(uint64 *)(picked_entity_list + 16LL * picked_entity_count - 16);
            *(uint64 *)(current_picked_entity_list + value_1 + 8) =
                *(uint64 *)(current_picked_entity_list + 16LL * picked_entity_count-- - 8);
        }
    }
    current_pending_ped_action = (uint32)pending_ped_action;
    value_2 = pending_ped_action - 3;
    if ((uint32)(pending_ped_action - 3) > 0x7C) {
        if (!pending_ped_action)
            goto LABEL_51;
    LABEL_12:
        pending_ped_action = 0;
        if ((uint32)current_pending_ped_action == 2) {
            picked_entity_count = 0;
        } else {
            if ((uint32)current_pending_ped_action == 1) {
                current_nearby_ped_list = (uint64 *)nearby_ped_list;
                current_picked_entity_list_2 = picked_entity_list;
                for (j = 0; j < nearby_ped_count && picked_entity_count <= 63; ++j) {
                    if ((int)find_picked_vehicle_index(current_nearby_ped_list) < 0) {
                        *(uint64 *)(current_picked_entity_list_2 + 16LL * picked_entity_count) = *current_nearby_ped_list;
                        *(uint64 *)(current_picked_entity_list_2 + 16LL * picked_entity_count++ + 8) = current_nearby_ped_list[1];
                    }
                    current_nearby_ped_list += 3;
                }
                goto LABEL_50;
            }
            if ((int)current_pending_ped_action >= 256 && (int)current_pending_ped_action < nearby_ped_count + 256) {
                toggle_picked_entity((uint64 *)(nearby_ped_list + 24 * current_pending_ped_action - 6144));
            LABEL_24:
                play_ui_sound(3);
                goto LABEL_50;
            }
            if ((current_pending_ped_action & 0xFFFFFE00) == 0x400) {
                chosen_ped_style_index = current_pending_ped_action;
                goto LABEL_50;
            }
            if ((current_pending_ped_action & 0xFFFFFE00) == 0x200) {
                chosen_ped_voice_index = current_pending_ped_action;
                goto LABEL_50;
            }
            if ((uint32)current_pending_ped_action == 132) {
                start_dressing_peds(0);
                goto LABEL_50;
            }
            if ((uint32)current_pending_ped_action == 129) {
                *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)picked_entity_list;
                game_global_pointer = read_game_global_pointer(GAME_B4F6398);
                entity = get_entity_from_handle(job_entity_4);
                if (picked_entity_count == 1 && entity != 0 &&
                    (!game_global_pointer || *(uint8 *)(game_global_pointer + (AT(uint32, entity, 156) & 0x1FFFF)) < 5u)) {
                    start_copy_outfit_from_ped(job_entity_4);
                    goto LABEL_50;
                }
                text_2 = "Select one living ped first";
                goto LABEL_46;
            }
            if ((current_pending_ped_action & 0xFFFFFFFE) == 0x82) {
                if ((uint32)current_pending_ped_action != 130) {
                    if ((uint8)walk_copy_state_bytes) {
                        restore_copied_walk_style();
                        goto LABEL_24;
                    }
                    text_4 = "Nothing to reset yet";
                    goto LABEL_47;
                }
                if (picked_entity_count == 1) {
                    current_picked_entity_list_3 = &picked_entity_list;
                } else {
                    if (picked_entity_count || !nearby_ped_count)
                        goto LABEL_1421;
                    current_picked_entity_list_3 = &nearby_ped_list;
                }
                tracked_entity_slot = (int128 *)*current_picked_entity_list_3;
                if (*current_picked_entity_list_3) {
                    entity_2 = get_entity_from_handle((uint64 *)*current_picked_entity_list_3);
                    goto LABEL_1422;
                }
            LABEL_1421:
                tracked_entity_slot = 0;
                entity_2 = 0;
            LABEL_1422:
                if (get_player_ped(job_entity_4))
                    entity_53 = get_entity_from_handle(job_entity_4);
                else
                    entity_53 = 0;
                if (!entity_2) {
                    text_4 = "No peds nearby";
                    if (picked_entity_count >= 2)
                        text_4 = "Select one living ped first";
                    goto LABEL_47;
                }
                vector_46.m256_f32[0] = 0.0;
                ped_anim_set_field = (int *)get_ped_anim_set_field(entity_2, &vector_47);
                if (entity_53)
                    ped_anim_set_field_2 = (int *)get_ped_anim_set_field(entity_53, &vector_46);
                else
                    ped_anim_set_field_2 = 0;
                if (vector_47.m128i_i32[0]) {
                    value_381 = *(uint64 *)tracked_entity_slot;
                    if (!ped_anim_set_field) {
                        value_384 = 0;
                        value_383 = vector_47.m128i_i32[0];
                        goto LABEL_1475;
                    }
                    value_382 = *ped_anim_set_field;
                    value_383 = vector_47.m128i_i32[0];
                } else {
                    if (!ped_anim_set_field) {
                        value_381 = *(uint64 *)tracked_entity_slot;
                        value_383 = 0;
                        value_384 = 0;
                        goto LABEL_1475;
                    }
                    value_382 = *ped_anim_set_field;
                    value_381 = *(uint64 *)tracked_entity_slot;
                    value_383 = *ped_anim_set_field;
                }
                value_384 = value_382;
            LABEL_1475:
                *(uint64 *)&entity_55 = entity_53;
                if (ped_anim_set_field_2)
                    value_391 = *ped_anim_set_field_2;
                else
                    value_391 = 0;
                value_392 = LOW32(vector_46.m256_f32[0]) != 0;
                write_log_line("walk copy: ped %x set %x / %x -> me %x set %x / %x", value_381, value_384, vector_47.m128i_i32[0],
                               LOW32(job_entity_4[0].m256_f32[0]), value_391, LOW32(vector_46.m256_f32[0]));
                if (!value_392 && ped_anim_set_field_2 != 0 && value_383 != 0 && !(uint32)take_button_press(16)) {
                    if (!(uint8)walk_copy_state_bytes || !are_handles_equal(job_entity_4, &walk_style_source_ped) &&
                                                             (restore_copied_walk_style(), !(uint8)walk_copy_state_bytes)) {
                        walk_style_source_ped = *(uint128 *)job_entity_4[0].m256_f32;
                        copied_walk_anim_set = *ped_anim_set_field_2;
                        LOW8(walk_copy_state_bytes) = 1;
                        int_2ceae8 = call_native_int(GAME_6C62160, (int128 *)job_entity_4, 3, 3496992350LL, 0, 0);
                    }
                    walk_style_original_model = value_383;
                    set_ped_anim_set(entity_55, ped_anim_set_field_2, value_383);
                    native_result_4 = call_native_int(GAME_6C62160, tracked_entity_slot, 3, 3496992350LL, 0, 0);
                    if (native_result_4 || HIGH8(walk_copy_state_bytes))
                        schedule_walk_copy_update(native_result_4);
                    goto LABEL_24;
                }
                text_4 = "Not possible right now";
                goto LABEL_47;
            }
            if ((uint32)current_pending_ped_action == 128) {
                if (picked_entity_count == 1 && (uint32)remember_ped_scale_target((uint64 *)picked_entity_list, 0))
                    goto LABEL_24;
                text_2 = "Select one eligible ped first";
                goto LABEL_46;
            }
            value_151 = current_pending_ped_action - 32;
            if ((uint32)(current_pending_ped_action - 32) > 0x5F) {
                if (value_2 <= 2) {
                    current_outfit_change_queue = outfit_change_queue;
                    AT(uint32, outfit_change_queue, 1036) = 0;
                    AT(uint64, current_outfit_change_queue, 1024) = 0;
                    value_380 = -1;
                    if ((uint32)current_pending_ped_action != 3)
                        value_380 = 3 * ((uint32)current_pending_ped_action == 4) - 5;
                    AT(uint32, current_outfit_change_queue, 1032) = value_380;
                    nearby_ped_handles_3 = get_nearby_ped_handles(current_outfit_change_queue, 0);
                    current_outfit_change_queue_2 = outfit_change_queue;
                    AT(uint32, outfit_change_queue, 1024) = nearby_ped_handles_3;
                    AT(uint32, current_outfit_change_queue_2, 1036) = 0;
                    if (is_apply_to_all_peds && !menu_command_code) {
                        value_395 = 8 * ((uint32)current_pending_ped_action != 4) + 6;
                        if ((uint32)current_pending_ped_action == 3)
                            value_395 = 4;
                        menu_command_code = value_395;
                        write_log_line("po: me too (outfit req %d)", value_395, amount_1);
                        goto LABEL_50;
                    }
                    if (!nearby_ped_handles_3) {
                        text_2 = "Select peds first: Peds Menu, Square on a ped";
                    LABEL_46:
                        text_3 = translate_text(text_2);
                        set_game_text_translated(text_3);
                        text_4 = text_2;
                    LABEL_47:
                        text_5 = translate_text(text_4);
                        goto LABEL_48;
                    }
                }
            } else {
                if (peds_int_2ca890)
                    value_152 = (value_151 & 0x7E) == 0x12 || value_151 == 16;
                else
                    value_152 = 0;
                nearby_ped_handles_4 = get_nearby_ped_handles(job_entity_4, value_152);
                if (is_apply_to_all_peds && (uint32)get_player_position((int128 *)&model_hash_7, &wide_24)) {
                    value_390 = 0;
                    switch ((int)current_pending_ped_action) {
                    case ' ':
                        pending_ped_effect_action = 5;
                        goto LABEL_1501;
                    case '!':
                        vector_5 = block_244ae0;
                        vector_2 = *(Vec128 *)ymmword_244AE0.m256_f32;
                        vector_1 = (Vec128)(uint64)wide_24;
                        *(uint128 *)vector_4.m256i_i8 = (uint64)wide_24;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        vector_47 = *(Vec128 *)model_hash_7.m256_f32;
                        *(Vec256 *)&current_ped_door_value[16] = block_244ae0;
                        value_404 = 1053609165;
                        *(uint64 *)current_ped_door_value = wide_24;
                        *(uint64 *)&current_ped_door_value[8] = DWORD2(wide_24);
                        value_393 = 9;
                        value_394 = NATIVE_ADD_OWNED_EXPLOSION;
                        goto LABEL_1497;
                    case '"':
                        vector_47 = *(Vec128 *)model_hash_7.m256_f32;
                        *(uint64 *)current_ped_door_value = 1065353216;
                        *(uint128 *)&current_ped_door_value[8] = 0u;
                        value_393 = 5;
                        value_394 = NATIVE_START_ENTITY_FIRE;
                        goto LABEL_1497;
                    case '#':
                        break;
                    case '$':
                        int_2ceafc = 257;
                        goto LABEL_1501;
                    case '%':
                        int_2e2dfc = 40;
                        goto LABEL_1501;
                    default:
                        if ((uint32)current_pending_ped_action == 47) {
                            ped_option_apply_delay = 10;
                        } else if ((uint32)current_pending_ped_action != 55) {
                            if ((uint32)current_pending_ped_action != 58)
                                break;
                            vector_47 = *(Vec128 *)model_hash_7.m256_f32;
                            *(uint64 *)current_ped_door_value = 7;
                            *(uint128 *)&current_ped_door_value[8] = 0u;
                            value_393 = 5;
                            value_394 = NATIVE_PLAY_PAIN;
                        LABEL_1497:
                            call_native_guarded(value_394, &vector_47, value_393, &vector_46);
                        }
                    LABEL_1501:
                        write_log_line("pm: act %d on me", value_151);
                        value_390 = 1;
                        break;
                    }
                } else {
                    value_390 = 0;
                }
                if (!((nearby_ped_handles_4 != 0) | (uint8)value_390 & (value_151 == 23))) {
                    if (value_390)
                        goto LABEL_24;
                    if (is_apply_to_all_peds) {
                        text_35 = "Not possible on yourself";
                    } else {
                        text_35 = "No peds nearby";
                        if (!nearby_ped_filter)
                            text_35 = "Select peds first: Peds Menu, Square on a ped";
                    }
                    text_36 = translate_text(text_35);
                    if (!text_36)
                        goto LABEL_24;
                    text_37 = text_36;
                    set_game_text_translated(text_36);
                    text_5 = text_37;
                LABEL_48:
                    show_refusal_message(text_5);
                    goto LABEL_50;
                }
                if (value_151 >= 6 || value_151 == 3) {
                    if ((uint32)current_pending_ped_action == 44 && animation_request_kind == 7 && (uint32)animation_request_state) {
                        stop_running_animations();
                        peds_int_2e2dd8 = 0;
                        peds_int_2e2ddc = 0;
                        peds_int_2e2de0 = 0;
                        peds_int_2e2de4 = 0;
                    } else {
                        if ((uint32)current_pending_ped_action == 47) {
                            ped_option_apply_delay = 10;
                            goto LABEL_50;
                        }
                        if ((uint32)current_pending_ped_action == 55) {
                            peds_int_2e2dd8 = 0;
                            peds_int_2e2ddc = 0;
                            peds_int_2e2de0 = 0;
                            peds_int_2e2de4 = 0;
                            request_animation_play(0xF5CAB7B3, 0, 0, 7, 0, 0);
                            goto LABEL_50;
                        }
                    }
                    current_queued_ped_handles_3 = queued_ped_handles;
                    value_396 = AT(uint32, queued_ped_handles, 1024);
                    if (value_396) {
                        value_397 = AT(uint32, queued_ped_handles, 1028);
                        if (value_397 < value_396) {
                            write_log_line("pm: action %d replaced at %d of %d", AT(uint32, queued_ped_handles, 1032), value_397,
                                           value_396);
                            current_queued_ped_handles_3 = queued_ped_handles;
                        }
                    }
                    copy_memory((void *)current_queued_ped_handles_3, job_entity_4, 0x400u);
                    AT(uint32, current_queued_ped_handles_3, 1024) = nearby_ped_handles_4;
                    AT(uint128, current_queued_ped_handles_3, 1036) = 0u;
                    AT(uint32, current_queued_ped_handles_3, 1028) = 0;
                    AT(uint32, current_queued_ped_handles_3, 1032) = value_151;
                    AT(uint32, current_queued_ped_handles_3, 1116) = 0;
                    AT(uint32, current_queued_ped_handles_3, 1120) = menu_frame_counter;
                    AT(uint128, current_queued_ped_handles_3, 1052) = 0u;
                    AT(uint128, current_queued_ped_handles_3, 1068) = 0u;
                    AT(uint128, current_queued_ped_handles_3, 1084) = 0u;
                    AT(uint128, current_queued_ped_handles_3, 1100) = 0u;
                    goto LABEL_50;
                }
                current_ped_parameter_copy_buffer_3 = (uint32 *)ped_parameter_copy_buffer;
                copy_memory((void *)ped_parameter_copy_buffer, job_entity_4, 0x400u);
                current_ped_parameter_copy_buffer_3[256] = nearby_ped_handles_4;
                current_ped_parameter_copy_buffer_3[257] = peds_data_271448[value_151];
                current_ped_parameter_copy_buffer_3[258] = 0;
                current_ped_parameter_copy_buffer_3[259] = menu_frame_counter;
            }
        }
    LABEL_50:
        ++game_native_call_count;
        goto LABEL_51;
    }
    if (!nearby_ped_filter || (uint32)(menu_frame_counter - peds_int_2e2b40) < 9)
        goto LABEL_12;
    nearby_list_refresh_flags = 1;
LABEL_51:
    LOW32(value_3) = ped_action_wait_frames;
    value_4 = 0;
    LOW32(entity_55) = ped_action_wait_frames;
    while (value_4 < (int)value_3) {
        value_5 = 40LL * value_4;
        *(uint64 *)model_hash_7.m256_f32 = *(uint64 *)(ped_record_table + value_5 + 8);
        value_6 = *(uint32 *)(ped_record_table + value_5 + 16);
        vector_47 = AS(Vec128, 0u);
        *(uint128 *)current_ped_door_value = 0u;
        *(uint64 *)&model_hash_7.m256_f32[2] = value_6;
        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &model_hash_7, 2u, &vector_47);
        current_ped_record_table = ped_record_table;
        value_7 = ped_record_table + value_5;
        if ((vector_47.m128i_i8[0] & 1) != 0) {
            entity_3 = get_entity_from_handle((uint64 *)(value_7 + 24));
            current_ped_record_table = ped_record_table;
            if (entity_3) {
                *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)(ped_record_table + value_5 + 24);
                *(uint64 *)&job_entity_4[0].m256_f32[4] = *(uint64 *)(ped_record_table + value_5 + 8);
                value_9 = *(uint32 *)(ped_record_table + value_5 + 16);
                memset(&vector_46, 0, sizeof(vector_46));
                *(uint64 *)&job_entity_4[0].m256_f32[6] = value_9;
                *(uint64 *)job_entity_4[1].m256_f32 = 0;
                call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, job_entity_4, 5u, &vector_46);
                LOW32(value_10) = 1;
                if ((LOW8(vector_46.m256_f32[0]) & 1) == 0) {
                    if (peds_to_dress[0]) {
                        worn_items = read_worn_items(ped_record_table + value_5 + 24, worn_item_buffer);
                        value_11 = 0;
                        value_12 = AT(int, ready_outfit_data, 2040);
                        while (value_11 != ((uint32)value_12 & ~(AT(int, ready_outfit_data, 2040) >> 31))) {
                            value_13 = value_11;
                            value_14 = *(uint32 *)(ready_outfit_data + 8 * value_11);
                            current_worn_item_buffer = (uint32 *)worn_item_buffer;
                            value_15 = value_14 == 0;
                            for (k = 0; k < worn_items && !value_15; ++k) {
                                value_15 = *current_worn_item_buffer == value_14;
                                current_worn_item_buffer += 4;
                            }
                            value_11 = value_13 + 1;
                            if (!value_15)
                                goto LABEL_69;
                        }
                        value_13 = (uint32)value_12 & ~(AT(int, ready_outfit_data, 2040) >> 31);
                    LABEL_69:
                        value_10 = value_13 >= value_12;
                    } else {
                        LOW32(value_10) = 0;
                    }
                }
                pointer_1 = (uint32 *)(outfit_change_queue + 1036);
                if ((uint32)dress_queue_position)
                    pointer_1 = (uint32 *)&dress_queue_position + 2;
                *pointer_1 += value_10;
                if ((uint32)outfit_retry_schedule)
                    HIGH32(outfit_retry_schedule) = menu_frame_counter + 30;
                current_ped_record_table = ped_record_table;
            }
        LABEL_75:
            *(uint64 *)model_hash_7.m256_f32 = *(uint32 *)(current_ped_record_table + 40LL * value_4);
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &model_hash_7, 1u, &vector_47);
            current_ped_record_table_2 = ped_record_table;
            value_3 = --ped_action_wait_frames;
            *(uint64 *)(ped_record_table + value_5 + 32) = *(uint64 *)(ped_record_table + 40 * value_3 + 32);
            wide_1 = *(uint128 *)(current_ped_record_table_2 + 40 * value_3 + 16);
            *(uint128 *)(current_ped_record_table_2 + 40LL * value_4) = *(uint128 *)(current_ped_record_table_2 + 40 * value_3);
            *(uint128 *)(current_ped_record_table_2 + value_5 + 16) = wide_1;
        } else {
            value_8 = AT(uint32, value_7, 4) + 1;
            AT(uint32, value_7, 4) = value_8;
            if (value_8 > 0x12C)
                goto LABEL_75;
            LOW32(value_3) = ped_action_wait_frames;
            ++value_4;
        }
    }
    if ((uint32)entity_55) {
        if (!(uint32)value_3) {
            value_16 = AT(uint32, outfit_change_queue, 1024);
            if (AT(uint32, outfit_change_queue, 1028) >= value_16 && !(uint32)dress_queue_position) {
                write_log_line("po: %d of %d peds dressed (mode %d)", AT(uint32, outfit_change_queue, 1036), value_16,
                               AT(uint32, outfit_change_queue, 1032));
                if (AT(uint32, outfit_change_queue, 1036)) {
                    play_ui_sound(3);
                } else {
                    text_6 = translate_text("No ped was dressed");
                    show_refusal_message(text_6);
                }
            }
        }
    }
    for (m = 2 * (uint32)(AT(uint32, outfit_change_queue, 1032) != -2) + 1;
         (int)m > 0 && AT(uint32, outfit_change_queue, 1028) < AT(uint32, outfit_change_queue, 1024) && ped_action_wait_frames != 16 &&
         !DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
         !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage &&
         !(menu_command_code | (uint32)dress_queue_position) && has_free_task_slots();
         m = (uint32)(m - 1)) {
        value_17 = AT(int, outfit_change_queue, 1028);
        value_18 = value_17 + 1;
        bodyguard_slot = (uint64 *)(outfit_change_queue + 16 * value_17);
        AT(uint32, outfit_change_queue, 1028) = value_18;
        entity_4 = get_entity_from_handle(bodyguard_slot);
        if (entity_4) {
            entity_5 = entity_4;
            if ((uint32)is_ped_safe_to_use(entity_4))
                reserve_look_record_slot(bodyguard_slot, 1);
            if ((uint32)is_ped_safe_to_use(entity_5) &&
                (uint32)apply_outfit_to_ped(bodyguard_slot, AT(uint32, outfit_change_queue, 1032))) {
                if (HIGH32(outfit_apply_stage) == 3) {
                    current_ped_action_wait_frames = ped_action_wait_frames;
                    current_ped_record_table_3 = ped_record_table;
                    value_19 = 40LL * ped_action_wait_frames;
                    AT(uint32, ped_record_table, value_19) = captured_outfit_header;
                    *(uint128 *)(current_ped_record_table_3 + value_19 + 8) = captured_outfit_block;
                    *(uint32 *)(current_ped_record_table_3 + value_19 + 4) = 0;
                    *(uint64 *)(current_ped_record_table_3 + value_19 + 24) = *bodyguard_slot;
                    *(uint64 *)(current_ped_record_table_3 + value_19 + 32) = bodyguard_slot[1];
                    HIGH32(outfit_apply_stage) = 0;
                    LOW32(kept_look_state) = 0;
                    ped_action_wait_frames = current_ped_action_wait_frames + 1;
                } else {
                    LOW32(kept_look_state) = 1;
                    ++AT(uint32, outfit_change_queue, 1036);
                }
            }
        }
    }
    current_pending_dress_item = pending_dress_item;
    if (integrity_block_frame) {
        pending_dress_item = 0;
        if ((uint32)dress_queue_position) {
            text_7 = 0;
            goto LABEL_109;
        }
        goto LABEL_110;
    }
    if (pending_dress_item) {
        pending_dress_item = 0;
        start_dressing_peds(current_pending_dress_item);
    }
    if (!(uint32)dress_queue_position || ped_action_wait_frames || DWORD1(outfits_block_2d1528) || (uint32)outfit_change_busy_state ||
        (uint32)model_change_stage || (is_model_change_locked & 1) != 0 || is_redress_pending || HIGH32(outfit_apply_stage) ||
        !has_free_task_slots()) {
        goto LABEL_110;
    }
    value_21 = DWORD1(dress_queue_position);
    if (!DWORD1(dress_queue_position))
        *(uint64 *)((char *)&dress_queue_position + 4) = 0;
    if (value_21 >= (int)dress_queue_position) {
        text_17 = "No compatible clothes";
        text_18 = "Not cut for this body: XXL outfits are for XXL people only";
        if (!peds_to_dress[0])
            text_17 = "Nothing to reset yet";
        if (!HIGH32(dress_queue_progress))
            text_18 = (char *)text_17;
        goto LABEL_499;
    }
    if (!peds_to_dress[0]) {
    LABEL_134:
        bodyguard_slot_2 = &peds_to_dress[2 * value_21 + 1];
        entity_6 = get_entity_from_handle(bodyguard_slot_2);
        value_22 = 0;
        if (entity_6 && (uint32)is_ped_safe_to_use(entity_6)) {
            value_22 = 0;
            LOW32(value_23) = 0;
            if (peds_to_dress[0]) {
                if ((uint32)get_entity_ped_gender(bodyguard_slot_2) != HIGH32(dress_queue_position)) {
                    LOW32(dress_queue_progress) = dress_queue_progress + 1;
                LABEL_627:
                    value_22 = 0;
                    goto LABEL_1528;
                }
                value_23 = peds_to_dress[0] != 0;
            }
            reserve_look_record_slot_2 = reserve_look_record_slot(bodyguard_slot_2, value_23);
            m = reserve_look_record_slot_2;
            if ((reserve_look_record_slot_2 & 0x80000000) != 0 && peds_to_dress[0] == 0)
                goto LABEL_1528;
            if (!peds_to_dress[0]) {
                current_outfit_base_records = outfit_base_records;
                value_24 = 160LL * (int)m;
                *(uint64 *)(outfit_base_records + value_24 - 5448) = *(uint64 *)(outfit_base_records + value_24 - 5520);
                wide_3 = *(uint128 *)(current_outfit_base_records + value_24 - 5584 + 16);
                wide_2 = *(uint128 *)(current_outfit_base_records + value_24 - 5584);
                vector_4 = *(Vec256 *)(current_outfit_base_records + value_24 - 5552);
                vector_1 = *(Vec128 *)(current_outfit_base_records + value_24 - 5552);
                *(Vec256 *)(current_outfit_base_records + value_24 - 5480) = vector_4;
                *(uint128 *)(current_outfit_base_records + value_24 - 5512) = wide_2;
                *(uint128 *)(current_outfit_base_records + value_24 - 5512 + 16) = wide_3;
            }
            if (is_look_record_still_fresh(bodyguard_slot_2))
                goto LABEL_110;
            if (peds_to_dress[0]) {
                if (!(uint32)apply_ready_outfit_to_ped(peds_to_dress[0], bodyguard_slot_2))
                    goto LABEL_1528;
                vector_47.m128i_i32[0] = 0;
                job_entity_4[0].m256_f32[0] = 0.0;
                worn_items_2 = (int)read_worn_items(bodyguard_slot_2, worn_item_buffer);
                value_25 = 8;
                item_property = 0;
                for (m = 0; m < worn_items_2 && !item_property; ++m) {
                    value_26 = AT(uint32, worn_item_buffer, value_25);
                    if (value_26 == 1150442493 || value_26 == 941036317) {
                        value_27 = game_82DEB0(GAME_E95FB08, *(uint32 *)(worn_item_buffer + value_25 - 8));
                        item_property = find_item_property(value_27, 978821372, job_entity_4);
                    } else {
                        item_property = 0;
                    }
                    value_25 += 16;
                }
                if (item_property) {
                    value_385 = LOW32(job_entity_4[0].m256_f32[0]);
                    value_386 = 0;
                    for (m = 0; m < AT(int, ready_outfit_data, 2040); ++m) {
                        item_category_hash = get_item_category_hash(*(uint32 *)(ready_outfit_data + 8 * m));
                        if (item_category_hash == 1500363448)
                            goto LABEL_1526;
                        if ((uint32)get_item_slot_category(item_category_hash) - 3 <= 1) {
                            value_387 = game_82DEB0(GAME_E95FB08, *(uint32 *)(ready_outfit_data + 8 * m));
                            item_property_2 = find_item_property(value_387, 978821372, &vector_47);
                            if (item_property_2) {
                                for (n = 0; n != vector_47.m128i_u32[0]; ++n) {
                                    value_388 = 0;
                                    while (value_385 != value_388) {
                                        value_143 = *(uint32 *)(item_property_2 + 4 * n) == *(uint32 *)(item_property + 4 * value_388++);
                                        if (value_143)
                                            goto LABEL_1526;
                                    }
                                }
                            }
                            value_386 |= item_property_2 != 0;
                        }
                    }
                    if (value_386) {
                        ++HIGH32(dress_queue_progress);
                        goto LABEL_627;
                    }
                }
            LABEL_1526:
                apply_outfit_request_2 = apply_outfit_request(bodyguard_slot_2, -7, 1u);
            } else {
                apply_outfit_request_2 = apply_outfit_to_ped(bodyguard_slot_2, (uint32)m);
            }
            value_22 = apply_outfit_request_2;
        }
    LABEL_1528:
        ++DWORD1(dress_queue_position);
        if (value_22) {
            if (HIGH32(outfit_apply_stage) == 3) {
                current_ped_record_table_4 = ped_record_table;
                *(uint32 *)ped_record_table = captured_outfit_header;
                AT(uint128, current_ped_record_table_4, 8) = captured_outfit_block;
                AT(uint32, current_ped_record_table_4, 4) = 0;
                AT(uint128, current_ped_record_table_4, 24) = outfit_target_ped_handle;
                HIGH32(outfit_apply_stage) = 0;
                LOW32(kept_look_state) = 0;
                ped_action_wait_frames = 1;
            } else {
                ++DWORD2(dress_queue_position);
                LOW32(kept_look_state) = 1;
            }
        }
        goto LABEL_110;
    }
    if ((uint32)is_asset_loaded(peds_to_dress[0])) {
        value_21 = DWORD1(dress_queue_position);
        goto LABEL_134;
    }
    if ((uint32)(menu_frame_counter - int_2e1490) < 0x385)
        goto LABEL_110;
    text_18 = "The outfit did not load";
LABEL_499:
    text_7 = translate_text(text_18);
LABEL_109:
    finish_dressing_peds(text_7);
LABEL_110:
    vector_47 = AS(Vec128, 0u);
    *(uint128 *)current_ped_door_value = 0u;
    memset(&vector_46, 0, sizeof(vector_46));
    current_pending_ped_row_action = pending_ped_row_action;
    current_player_ped_data_pointer = player_ped_data_pointer;
    value_20 = *(uint32 *)player_ped_data_pointer;
    if (pending_ped_row_action != 0 && *(uint32 *)player_ped_data_pointer == 0) {
        pending_ped_row_action = 0;
        AT(uint64, player_ped_data_pointer, 24) = *(uint64 *)(local_player_slot_table + 12 * current_pending_ped_row_action - 12);
        AT(uint128, current_player_ped_data_pointer, 4) = 0u;
        if (get_entity_from_handle(&chosen_nearby_ped_handle)) {
            current_player_ped_data_pointer_2 = player_ped_data_pointer;
            AT(uint128, player_ped_data_pointer, 48) = chosen_nearby_ped_handle;
            nearby_ped_handles = 1;
        } else {
            nearby_ped_handles = get_nearby_ped_handles(player_ped_data_pointer + 48, 0);
            current_player_ped_data_pointer_2 = player_ped_data_pointer;
        }
        AT(uint32, current_player_ped_data_pointer_2, 8) = nearby_ped_handles;
        AT(uint64, current_player_ped_data_pointer_2, 32) = game_2EC0430(AT(uint64, current_player_ped_data_pointer_2, 24), 0);
        AT(uint32, current_player_ped_data_pointer_2, 40) = value_31;
        current_player_ped_data_pointer_3 = player_ped_data_pointer;
        if (AT(uint32, player_ped_data_pointer, 8) && (uint32)find_item_table_index(AT(uint64, player_ped_data_pointer, 24)) &&
            AT(uint32, current_player_ped_data_pointer_3, 32)) {
            *(uint128 *)job_entity_4[0].m256_f32 = AT(uint64, current_player_ped_data_pointer_3, 24);
            call_native_guarded(NATIVE_REQUEST_MODEL, job_entity_4, 2u, &vector_47);
            game_1D07E80(player_ped_data_pointer + 32, 0, &peds_data_2e2f30, value_32, value_33, value_34, *(double *)vector_46.m256_f32,
                         LOW32(vector_46.m256_f32[0]), LOW32(vector_46.m256_f32[2]), LOW32(vector_46.m256_f32[4]),
                         LOW32(vector_46.m256_f32[6]), LOW32(vector_46.m256_f32[0]), LOW32(vector_46.m256_f32[2]),
                         LOW32(vector_46.m256_f32[4]), LOW32(vector_46.m256_f32[6]));
            *(uint32 *)player_ped_data_pointer = 1;
        } else {
            write_log_line("po: change model %x refused (peds %d, outfit %x)", AT(uint64, current_player_ped_data_pointer_3, 24),
                           AT(uint32, current_player_ped_data_pointer_3, 8), AT(uint64, current_player_ped_data_pointer_3, 32));
            if (AT(uint32, player_ped_data_pointer, 8)) {
                text_8 = "This model has no outfit";
                if (!(uint32)find_item_table_index(AT(uint64, player_ped_data_pointer, 24)))
                    text_8 = "Not a ped model";
            } else {
                text_8 = "Select peds first: Peds Menu, Square on a ped";
            }
            text_9 = translate_text(text_8);
            show_refusal_message(text_9);
        }
    } else if (value_20 == 1) {
        *(uint64 *)job_entity_4[0].m256_f32 = AT(uint64, player_ped_data_pointer, 32);
        *(uint64 *)&job_entity_4[0].m256_f32[2] = AT(uint32, player_ped_data_pointer, 40);
        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, job_entity_4, 2u, &vector_47);
        if ((vector_47.m128i_i8[0] & 1) != 0 &&
            (uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, AT(uint64, player_ped_data_pointer, 24))) {
            *(uint32 *)player_ped_data_pointer = 2;
        } else {
            value_35 = AT(uint32, player_ped_data_pointer, 16) + 1;
            AT(uint32, player_ped_data_pointer, 16) = value_35;
            if (value_35 >= 0x12D)
            LABEL_171:
                finish_model_change_on_peds();
        }
    } else {
        value_28 = 0;
        m = (int64)&model_hash_7;
        while (value_20 == 2 && value_28 <= 7) {
            value_29 = AT(int, current_player_ped_data_pointer, 4);
            if ((int)value_29 >= AT(uint32, current_player_ped_data_pointer, 8))
                goto LABEL_171;
            AT(uint32, current_player_ped_data_pointer, 4) = value_29 + 1;
            pointer_2 = (uint64 *)(current_player_ped_data_pointer + 16 * value_29 + 48);
            *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)pointer_2;
            *(uint64 *)&job_entity_4[0].m256_f32[4] = AT(uint64, current_player_ped_data_pointer, 32);
            value_30 = AT(uint32, current_player_ped_data_pointer, 40);
            memset(&model_hash_7, 0, sizeof(model_hash_7));
            *(uint64 *)&job_entity_4[0].m256_f32[6] = value_30;
            *(uint64 *)job_entity_4[1].m256_f32 = 0;
            entity_7 = get_entity_from_handle(pointer_2);
            if (entity_7 && (uint32)is_ped_safe_to_use(entity_7)) {
                call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, job_entity_4, 5u, &model_hash_7);
                AT(uint32, player_ped_data_pointer, 12) += LOW8(model_hash_7.m256_f32[0]) & 1;
            }
            current_player_ped_data_pointer = player_ped_data_pointer;
            ++value_28;
            value_20 = *(uint32 *)player_ped_data_pointer;
        }
    }
    if ((uint8)walk_copy_state_bytes &&
        (integrity_block_frame || get_player_ped(job_entity_4) && !are_handles_equal(job_entity_4, &walk_style_source_ped)))
        restore_copied_walk_style();
    if (walk_copy_scheduled_value && menu_frame_counter - int_2ceaf0 >= 0) {
        if (get_entity_from_handle(&walk_style_source_ped)) {
            call_native_int(GAME_6C5DA80, &walk_style_source_ped, 3, (uint32)walk_copy_scheduled_value, 0, 0);
            native_result = call_native_int(GAME_6C62160, &walk_style_source_ped, 3, 3496992350LL, 0, 0);
        } else {
            native_result = 0;
        }
        text_10 = "ours";
        if (!is_walk_copy_requested)
            text_10 = "own back";
        HIGH8(walk_copy_state_bytes) = native_result == walk_copy_scheduled_value && is_walk_copy_requested != 0;
        write_log_line("walk copy: type %x (%s) -> %x", walk_copy_scheduled_value, text_10, native_result);
        walk_copy_scheduled_value = 0;
    }
    player_position_2 = get_player_position(model_hash_6, &vector_45);
    if (player_position_2)
        entity_54 = (uint8 *)get_entity_from_handle(model_hash_6);
    else
        entity_54 = 0;
    nearby_ped_handles_2 = -1;
    value_406 = 8;
    value_36 = 0;
    LOW32(pointer_18) = 4;
    while (value_36 != 7) {
        vector_48.m128i_i64[0] = value_36;
        if (**((uint32 **)&peds_pointer_224460 + value_36) && !integrity_block_frame) {
            value_56 = vector_48.m128i_i64[0];
            m = (uint32)nearby_ped_handles_2;
            current_ped_queue_table_2 = ped_queue_table;
            value_143 = player_position_2 == 0;
            value_57 = *(uint32 *)(ped_queue_table + 1032 * vector_48.m128i_i64[0] + 1028);
            vector_52.m128_u64[0] = 1032 * vector_48.m128i_i64[0];
            *(uint32 *)(ped_queue_table + 1032 * vector_48.m128i_i64[0] + 1028) = 1;
            if (!value_143 && ((menu_frame_counter + 7 * (int)value_56) % 0x1Eu == 0 && value_56 != 4 || !value_57)) {
                value_58 = vector_48.m128i_i64[0];
                value_59 = vector_52.m128_u64[0];
                for (ii = 0; ii < *(uint32 *)(current_ped_queue_table_2 + value_59 + 1024); ++ii) {
                    value_60 = 16LL * ii;
                    entity_9 = get_entity_from_handle((uint64 *)(value_60 + value_59 + current_ped_queue_table_2));
                    current_ped_queue_table_2 = ped_queue_table;
                    if (!entity_9) {
                        value_61 = *(int *)(ped_queue_table + value_59 + 1024);
                        --ii;
                        *(uint32 *)(ped_queue_table + value_59 + 1024) = value_61 - 1;
                        *(uint128 *)(value_60 + current_ped_queue_table_2 + value_59) =
                            *(uint128 *)(16 * value_61 + current_ped_queue_table_2 + value_59 - 16);
                    }
                }
                nearby_ped_handles_2 = m;
                if ((int)m < 0)
                    nearby_ped_handles_2 = get_nearby_ped_handles(job_entity_4, 0);
                LOW32(value_408) = nearby_ped_handles_2;
                processed_ped_type_count += value_58 == 3;
                vector_51.m128_u64[0] = nearby_ped_handles_2 & (uint32) ~(nearby_ped_handles_2 >> 31);
                for (jj = 0; jj != vector_51.m128_u64[0]; jj = entity_55 + 1) {
                    value_62 = value_59;
                    *(uint64 *)&entity_55 = jj;
                    job_entity_2 = (int128 *)job_entity_4 + jj;
                    entity_10 = get_entity_from_handle(job_entity_2);
                    value_63 = 0;
                    value_64 = *(uint32 *)(ped_queue_table + value_62 + 1024);
                    value_65 = value_406 + ped_queue_table;
                    value_66 = 16LL * (value_64 & (uint32) ~(value_64 >> 31));
                    while (1) {
                        LOW8(m) = value_66 != value_63;
                        if (value_66 == value_63)
                            break;
                        if (*(uint64 *)(value_65 + value_63 - 8) == *(uint64 *)job_entity_2 &&
                            AT(uint64, value_65, value_63) == *((uint64 *)job_entity_2 + 1)) {
                            if (!entity_10)
                                goto LABEL_319;
                            value_67 = 1;
                            if ((uint8 *)entity_10 == entity_54)
                                goto LABEL_319;
                            goto LABEL_279;
                        }
                        value_63 += 16;
                    }
                    if (!entity_10)
                        goto LABEL_319;
                    if ((uint8 *)entity_10 == entity_54)
                        goto LABEL_319;
                    value_67 = 0;
                    if (value_64 > 63)
                        goto LABEL_319;
                LABEL_279:
                    switch (vector_48.m128i_i32[0]) {
                    case 0:
                        value_68 = NATIVE_FREEZE_ENTITY_POSITION;
                        tracked_entity_slot_2 = job_entity_2;
                        value_69 = 3;
                        value_70 = 1;
                        goto LABEL_284;
                    case 1:
                        value_72 = value_67;
                        held_entity_index_3 = find_held_entity_index(job_entity_2);
                        if (held_entity_index_3 >= 0 && (*(uint8 *)(held_entity_states + 24LL * (uint32)held_entity_index_3 + 21) & 4) != 0)
                            goto LABEL_286;
                        if ((uint32)is_foreign_live_ped(entity_10, entity_54)) {
                            hold_entity_state(job_entity_2, 4);
                            held_entity_index_2 = (int)find_held_entity_index(job_entity_2) >= 0;
                        } else {
                        LABEL_301:
                            held_entity_index_2 = value_72;
                        }
                        goto LABEL_315;
                    case 2:
                        if (value_66 != value_63 && (call_native_with_arguments(NATIVE_IS_ENTITY_VISIBLE, 2u, *(uint64 *)job_entity_2,
                                                                                *((uint64 *)job_entity_2 + 1), 0, 0) &
                                                     1) == 0)
                            goto LABEL_319;
                        value_68 = NATIVE_SET_ENTITY_VISIBLE;
                        tracked_entity_slot_2 = job_entity_2;
                        value_69 = 3;
                        value_70 = 0;
                    LABEL_284:
                        value_71 = 0;
                        goto LABEL_285;
                    case 4:
                        if (value_66 != value_63)
                            goto LABEL_319;
                        marked_ped_index = find_marked_ped_index(entity_10);
                        if (marked_ped_index >= 0)
                            release_guard_record(marked_ped_index);
                        m = 0;
                        value_73 = 0;
                        break;
                    case 5:
                        if (value_66 != value_63 || !(uint32)is_ped_safe_to_use(entity_10) || !has_free_task_slots() ||
                            get_ped_vehicle(job_entity_2, &model_hash_7))
                            goto LABEL_319;
                        vector_47 = (Vec128)*job_entity_2;
                        *(uint64 *)current_ped_door_value = -1;
                        call_native_guarded(GAME_6D19D80, &vector_47, 3u, &vector_46);
                        m = 0;
                        goto LABEL_286;
                    case 6:
                        value_72 = value_67;
                        vector_1 = AS(Vec128, 0u);
                        *(uint128 *)vector_4.m256i_i8 = 0u;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        if (AS_FLOAT(call_native_int(GAME_6C38F80, job_entity_2, 2, 0, 0, 0)) > 0.0 ||
                            (uint32)is_entity_owned_by_online(entity_10))
                            goto LABEL_301;
                        value_68 = NATIVE_SET_PED_DRUNKNESS;
                        value_71 = 1065353216;
                        tracked_entity_slot_2 = job_entity_2;
                        value_69 = 4;
                        value_70 = 1;
                    LABEL_285:
                        call_native_int(value_68, tracked_entity_slot_2, value_69, value_70, value_71, 0);
                        goto LABEL_286;
                    default:
                        LOW32(wide_23) = processed_ped_type_count;
                        vector_50.m128_i32[0] = value_67;
                        get_entity_coords_2d(entity_10, (float *)&wide_24);
                        get_entity_coords_2d(entity_54, (float *)buffer_2);
                        vector_1 = (Vec128)DWORD1(wide_24);
                        vector_1.m128_f32[0] = *((float *)&wide_24 + 1) - *((float *)buffer_2 + 1);
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        vector_49.m128_f32[0] = *(float *)&wide_24 - *(float *)buffer_2;
                        *(float *)&wide_22 = *((float *)&wide_24 + 1) - *((float *)buffer_2 + 1);
                        if ((uint32)is_ped_safe_to_use(entity_10) && has_free_task_slots()) {
                            ped_vehicle = get_ped_vehicle(job_entity_2, &model_hash_7);
                            vector_2 = (Vec128)vector_49.m128_u32[0];
                            *(uint128 *)vector_5.m256_f32 = vector_49.m128_u32[0];
                            *(uint64 *)&vector_5.m256_f32[4] = 0;
                            *(uint64 *)&vector_5.m256_f32[6] = 0;
                            value_143 = ped_vehicle == 0;
                            held_entity_index_2 = vector_50.m128_i32[0];
                            if (value_143) {
                                vector_2.m128_f32[0] = (float)(vector_49.m128_f32[0] * vector_49.m128_f32[0]) +
                                                       (float)(*(float *)&wide_22 * *(float *)&wide_22);
                                *(Vec128 *)vector_5.m256_f32 = vector_2;
                                *(uint64 *)&vector_5.m256_f32[4] = 0;
                                *(uint64 *)&vector_5.m256_f32[6] = 0;
                                if (value_66 == value_63 ||
                                    (held_entity_index_2 = 1, !((int)wide_23 % 3)) && vector_2.m128_f32[0] >= 16.0) {
                                    vector_9.m128_i32[0] = 1065353216;
                                    vector_9.m128_i32[1] = 1065353216;
                                    vector_9.m128_i32[2] = 1065353216;
                                    vector_9.m128_i32[3] = 1065353216;
                                    vector_10.m128_i32[0] = 0x40000000;
                                    vector_10.m128_i32[1] = 0x40000000;
                                    vector_10.m128_i32[2] = 0x40000000;
                                    vector_10.m128_i32[3] = 0x40000000;
                                    vector_11 = v_blendvps(vector_9, vector_10, v_cmpltss((Vec128)0x41C80000u, vector_2));
                                    vector_10.m128_i32[0] = 1077936128;
                                    vector_10.m128_i32[1] = 1077936128;
                                    vector_10.m128_i32[2] = 1077936128;
                                    vector_10.m128_i32[3] = 1077936128;
                                    vector_12 = (Vec128)*job_entity_2;
                                    vector_1 = (Vec128)model_hash_6[0];
                                    *(uint128 *)vector_4.m256i_i8 = model_hash_6[0];
                                    vector_4.m256i_i64[2] = 0;
                                    vector_4.m256i_i64[3] = 0;
                                    *(uint128 *)current_ped_door_value = model_hash_6[0];
                                    vector_47 = vector_12;
                                    *(uint64 *)&current_ped_door_value[16] = -1;
                                    *(uint64 *)&current_ped_door_value[24] = 0x40000000;
                                    *(uint64 *)&current_ped_door_value[32] =
                                        v_blendvps(vector_11, vector_10, v_cmpltss((Vec128)0x43C80000u, vector_2)).m128_u32[0];
                                    call_native_guarded(NATIVE_TASK_GO_TO_ENTITY, &vector_47, 7u, &vector_46);
                                LABEL_286:
                                    held_entity_index_2 = 1;
                                }
                            }
                        } else {
                            held_entity_index_2 = vector_50.m128_i32[0];
                        }
                        goto LABEL_315;
                    }
                    while (value_73 != 50) {
                        if (!get_entity_from_handle((uint64 *)(m + bodyguard_handle_list))) {
                            if (!is_entity_type_state_three(entity_10) && !(uint32)get_story_character_kind(entity_10)) {
                                if ((uint32)is_ped_safe_to_use(entity_10)) {
                                    if (!is_ped_mission_population(entity_10)) {
                                        value_78 = game_73A3C0(AT(uint32, entity_10, 156));
                                        value_79 = game_AC5720(AT(uint32, entity_10, 156));
                                        wide_6 = *job_entity_2;
                                        value_80 = *(uint64 *)job_entity_2;
                                        vector_50.m128_u64[0] = value_79;
                                        vector_49.m128_u64[0] = value_78;
                                        wide_24 = wide_6;
                                        *(uint64 *)&wide_25 = 0;
                                        vector_47 = AS(Vec128, 0u);
                                        *(uint128 *)current_ped_door_value = 0u;
                                        if ((uint32)is_valid_pointer(value_78) != 0 && ped_process_count < 50) {
                                            current_ped_saved_value_list_4 = ped_saved_value_list;
                                            value_81 = vector_49.m128_u64[0];
                                            value_82 = 48LL * ped_process_count;
                                            AT(uint64, ped_saved_value_list, value_82) = value_80;
                                            value_83 = vector_50.m128_u64[0];
                                            value_84 = current_ped_saved_value_list_4 + value_82;
                                            *(uint64 *)(current_ped_saved_value_list_4 + value_82 + 8) = *((uint64 *)job_entity_2 + 1);
                                            *(uint32 *)(current_ped_saved_value_list_4 + value_82 + 20) = 0;
                                            value_85 = 0;
                                            for (kk = 0; kk != 13; ++kk) {
                                                value_86 = ((*(uint32 *)(value_81 + 4LL * (peds_data_27144e[kk] >> 5) + 5576) >>
                                                             peds_data_27144e[kk]) &
                                                            1)
                                                           << kk;
                                                value_85 |= value_86;
                                                AT(uint32, value_84, 20) = value_85;
                                            }
                                            vector_1 = (Vec128)0x3F000000u;
                                            *(uint128 *)vector_4.m256i_i8 = 0x3F000000u;
                                            vector_4.m256i_i64[2] = 0;
                                            vector_4.m256i_i64[3] = 0;
                                            AT(uint32, value_84, 24) = AT(uint32, value_81, 5552);
                                            AT(uint32, value_84, 28) = AT(uint32, value_81, 5604);
                                            AT(uint32, value_84, 32) = AT(uint32, value_81, 5608);
                                            AT(uint32, value_84, 36) = AT(uint32, value_81, 5704);
                                            AT(uint32, value_84, 40) = (int64)(float)((float)(AT(float, value_81, 5936) * 100.0) + 0.5);
                                            if ((uint32)is_valid_pointer(value_83))
                                                value_87 = (AT(uint8, value_83, 16) & 0x10) != 0;
                                            else
                                                value_87 = 0;
                                            AT(uint8, value_84, 44) = value_87;
                                            call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &wide_24, 2u, &vector_47);
                                            AT(uint32, value_84, 16) = vector_47.m128i_i32[0];
                                            *(uint64 *)&wide_25 = 222;
                                            call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, &wide_24, 3u, &vector_47);
                                            AT(uint8, value_84, 45) = vector_47.m128i_i8[0] & 1;
                                            vector_47.m128i_i64[0] = 0;
                                            *(uint64 *)&wide_25 = 69;
                                            call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, &wide_24, 3u, &vector_47);
                                            AT(uint8, value_84, 45) |= (2 * vector_47.m128i_i8[0]) & 2;
                                            ++ped_process_count;
                                            current_bodyguard_handle_list_2 = bodyguard_handle_list;
                                            AT(uint64, bodyguard_handle_list, m) = *(uint64 *)job_entity_2;
                                            *(uint64 *)(current_bodyguard_handle_list_2 + m + 8) = *((uint64 *)job_entity_2 + 1);
                                            equip_bodyguard(value_73, model_hash_6, 1);
                                            m = 0;
                                            held_entity_index_2 = 1;
                                        LABEL_315:
                                            if (!(uint8)m && held_entity_index_2) {
                                                value_74 = *(int *)(ped_queue_table + vector_52.m128_u64[0] + 1024);
                                                if (value_74 <= 63) {
                                                    value_75 = vector_52.m128_u64[0] + ped_queue_table;
                                                    value_76 = 16LL * *(int *)(ped_queue_table + vector_52.m128_u64[0] + 1024);
                                                    AT(uint64, value_75, value_76) = *(uint64 *)job_entity_2;
                                                    value_77 = *((uint64 *)job_entity_2 + 1);
                                                    AT(uint32, value_75, 1024) = value_74 + 1;
                                                    *(uint64 *)(value_75 + value_76 + 8) = value_77;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            break;
                        }
                        ++value_73;
                        m += 104LL;
                    }
                LABEL_319:
                    nearby_ped_handles_2 = value_408;
                    value_59 = vector_52.m128_u64[0];
                }
            }
        } else {
            LOW32(value_408) = nearby_ped_handles_2;
            value_37 = 0;
            LOW32(wide_23) = 0;
            value_38 = 1032 * vector_48.m128i_i64[0];
            *(uint64 *)&wide_22 = vector_48.m128i_u32[0];
            vector_49.m128_u64[0] = 1032 * vector_48.m128i_i64[0];
            while (1) {
                current_ped_queue_table = ped_queue_table;
                value_39 = *(int *)(ped_queue_table + value_38 + 1024);
                if (value_37 >= value_39)
                    break;
                vector_50.m128_u64[0] = value_37;
                value_40 = 16 * value_37;
                if (get_entity_from_handle((uint64 *)(value_40 + value_38 + ped_queue_table))) {
                    value_41 = m;
                    m = value_40 + value_38 + ped_queue_table;
                    vector_51.m128_u64[0] = m;
                    switch ((int64)wide_22) {
                    case 0LL:
                        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)(value_40 + value_38 + ped_queue_table), 3, 0, 0, 0);
                        break;
                    case 1LL:
                        held_entity_index = find_held_entity_index((uint64 *)(value_40 + value_38 + ped_queue_table));
                        if (held_entity_index >= 0)
                            *(uint8 *)(held_entity_states + 24LL * (uint32)held_entity_index + 21) &= ~4u;
                        break;
                    case 2LL:
                        call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)(value_40 + value_38 + ped_queue_table), 3, 1, 0, 0);
                        entity_8 = get_entity_from_handle((uint64 *)m);
                        value_48 = 0;
                        if (entity_8)
                            value_48 = game_1A42400(entity_8);
                        if ((uint32)is_valid_pointer(value_48)) {
                            value_49 = AT(uint64, value_48, 80);
                            value_50 = AT(uint32, value_48, 72);
                            value_51 = (value_50 < 0x41) & is_valid_pointer(value_49);
                            value_52 = 0;
                            for (mm = 0; (value_51 & (mm < value_50)) == 1; ++mm) {
                                for (nn = 0; nn <= 0xF && value_52 < 16; ++nn) {
                                    if (AT(char, value_49, nn) >= 0 && *(uint32 *)(value_49 + 8 * nn + 20) == 1211702151) {
                                        value_53 = value_52++;
                                        vector_47.m128i_i64[value_53] = *(uint32 *)(value_49 + 8 * nn + 16) | 0x48391B8700000000LL;
                                    }
                                }
                                value_49 += 144;
                            }
                            value_55 = value_48 + 16;
                            for (i1 = 0; (value_52 & ~(value_52 >> 31)) != i1; ++i1)
                                game_3AD2390(value_55, 3, vector_47.m128i_i64[i1]);
                            write_log_line("unhide: %d keys", value_52);
                            value_38 = vector_49.m128_u64[0];
                            m = vector_51.m128_u64[0];
                        }
                        call_native_with_arguments(NATIVE_RESET_ENTITY_ALPHA, 2u, *(uint64 *)m, AT(uint64, m, 8), 0, 0);
                        break;
                    case 3LL:
                        if (!has_free_task_slots())
                            goto LABEL_242;
                        call_entity_task_native((int128 *)m);
                        break;
                    case 4LL:
                        for (i2 = 0; i2 != 50; ++i2) {
                            job_entity = (int64 *)(104 * i2 + bodyguard_handle_list);
                            vector_52.m128_u64[0] = 104 * i2;
                            if (are_handles_equal(job_entity, (uint64 *)m)) {
                                current_ped_saved_value_list = (uint64 *)ped_saved_value_list;
                                *(uint64 *)&entity_55 = i2;
                                vector_47 = AS(Vec128, 0u);
                                *(uint128 *)current_ped_door_value = 0u;
                                value_42 = ped_process_count & (uint32) ~(ped_process_count >> 31);
                                value_43 = 16;
                                for (i3 = 0; value_42 != i3; ++i3) {
                                    if (are_handles_equal(current_ped_saved_value_list, job_entity)) {
                                        if (get_entity_from_handle(job_entity)) {
                                            current_ped_saved_value_list_2 = ped_saved_value_list;
                                            call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, *job_entity, job_entity[1], 0, 0);
                                            call_native_with_arguments(NATIVE_REMOVE_PED_FROM_GROUP, 2u, *job_entity, job_entity[1], 0, 0);
                                            call_native_with_arguments(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, 3u, *job_entity,
                                                                       job_entity[1], AT(uint32, current_ped_saved_value_list_2, value_43),
                                                                       0);
                                            for (i4 = 0; i4 != 13; ++i4) {
                                                *(uint128 *)vector_46.m256_f32 = *(uint128 *)job_entity;
                                                *(uint64 *)&vector_46.m256_f32[4] = peds_data_27144e[i4];
                                                *(uint64 *)&vector_46.m256_f32[6] =
                                                    (*(uint32 *)(current_ped_saved_value_list_2 + value_43 + 4) >> i4) & 1;
                                                call_native_guarded(NATIVE_SET_PED_COMBAT_ATTRIBUTES, &vector_46, 4u, &vector_47);
                                            }
                                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_ABILITY, 3u, *job_entity, job_entity[1],
                                                                       *(uint32 *)(current_ped_saved_value_list_2 + value_43 + 12), 0);
                                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_RANGE, 3u, *job_entity, job_entity[1],
                                                                       *(uint32 *)(current_ped_saved_value_list_2 + value_43 + 16), 0);
                                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_MOVEMENT, 3u, *job_entity, job_entity[1],
                                                                       *(uint32 *)(current_ped_saved_value_list_2 + value_43 + 8), 0);
                                            value_44 = *(uint32 *)(current_ped_saved_value_list_2 + value_43 + 24);
                                            if ((uint32)value_44 >= 0x64)
                                                value_44 = 100;
                                            call_native_with_arguments(NATIVE_SET_PED_ACCURACY, 3u, *job_entity, job_entity[1], value_44,
                                                                       0);
                                            *(uint128 *)model_hash_7.m256_f32 = *(uint128 *)job_entity;
                                            *(uint64 *)&model_hash_7.m256_f32[4] = 8;
                                            *(uint64 *)&model_hash_7.m256_f32[6] =
                                                *(uint32 *)(current_ped_saved_value_list_2 + value_43 + 20);
                                            call_native_guarded(NATIVE_SET_COMBAT_FLOAT, &model_hash_7, 4u, &vector_47);
                                            call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *job_entity,
                                                                       job_entity[1],
                                                                       *(uint8 *)(current_ped_saved_value_list_2 + value_43 + 28), 0);
                                            call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, *job_entity, job_entity[1], 222,
                                                                       *(uint8 *)(current_ped_saved_value_list_2 + value_43 + 29) & 1);
                                            call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, *job_entity, job_entity[1], 69,
                                                                       (*(uint8 *)(current_ped_saved_value_list_2 + value_43 + 29) >> 1) &
                                                                           1);
                                            if (get_ped_vehicle((int128 *)job_entity, &vector_46) && has_free_task_slots()) {
                                                wide_24 = *(uint128 *)job_entity;
                                                wide_25 = 0u;
                                                call_native_guarded(NATIVE_TASK_LEAVE_ANY_VEHICLE, &wide_24, 4u, &vector_47);
                                            } else if (has_free_task_slots()) {
                                                call_entity_task_native((int128 *)job_entity);
                                            }
                                        }
                                        release_guard_blip(entity_55);
                                        current_bodyguard_handle_list = bodyguard_handle_list;
                                        value_45 = vector_52.m128_u64[0];
                                        *(uint64 *)(bodyguard_handle_list + vector_52.m128_u64[0] + 96) = 0;
                                        *(uint128 *)(current_bodyguard_handle_list + value_45 + 64) = 0u;
                                        *(uint128 *)(current_bodyguard_handle_list + value_45 + 80) = 0u;
                                        *(uint128 *)(current_bodyguard_handle_list + value_45 + 32) = 0u;
                                        *(uint128 *)(current_bodyguard_handle_list + value_45 + 48) = 0u;
                                        AT(uint128, current_bodyguard_handle_list, value_45) = 0u;
                                        *(uint128 *)(current_bodyguard_handle_list + value_45 + 16) = 0u;
                                        value_46 = 48 * i3;
                                        current_ped_saved_value_list_3 = ped_saved_value_list;
                                        value_47 = --ped_process_count;
                                        value_47 *= 48;
                                        pointer_3 = (Vec128 *)(ped_saved_value_list + value_47 + 16);
                                        vector_8 = *pointer_3;
                                        wide_4 = AT(uint128, ped_saved_value_list, value_47);
                                        vector_4 = *(Vec256 *)pointer_3->m128_i8;
                                        vector_1 = *pointer_3;
                                        *(Vec128 *)(ped_saved_value_list + value_46 + 16) = *pointer_3;
                                        *(uint128 *)(current_ped_saved_value_list_3 + 48 * i3 + 32) = *(uint128 *)&vector_4.m256i_u64[2];
                                        AT(uint128, current_ped_saved_value_list_3, value_46) = wide_4;
                                        *(Vec128 *)(current_ped_saved_value_list_3 + 48 * i3 + 16) = vector_8;
                                        break;
                                    }
                                    value_43 += 48;
                                    current_ped_saved_value_list += 6;
                                }
                                value_38 = vector_49.m128_u64[0];
                                m = vector_51.m128_u64[0];
                                i2 = entity_55;
                            }
                        }
                        break;
                    case 5LL:
                        vector_47 = *(Vec128 *)m;
                        *(uint128 *)current_ped_door_value = 0u;
                        if (has_free_task_slots()) {
                            call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &vector_47, 4u, &vector_46);
                        } else {
                        LABEL_242:
                            wide_5 = *(uint128 *)(value_40 + value_38 + ped_queue_table);
                            value_54 = 16LL * (int)wide_23;
                            LOW32(wide_23) = wide_23 + 1;
                            *(uint128 *)(value_54 + value_38 + ped_queue_table) = wide_5;
                        }
                        break;
                    case 6LL:
                        call_native_int(NATIVE_SET_PED_DRUNKNESS, (int128 *)(value_40 + value_38 + ped_queue_table), 4, 0, 0, 0);
                        break;
                    default:
                        m = value_41;
                        break;
                    }
                }
                value_37 = vector_50.m128_u64[0] + 1;
            }
            if ((uint32)value_39 != 0 && (uint32)wide_23 == 0) {
                write_log_line("pm: toggle %d off on %d peds", vector_48.m128i_i32[0], value_39);
                current_ped_queue_table = ped_queue_table;
            }
            value_143 = (uint32)wide_23 == 0;
            *(uint32 *)(current_ped_queue_table + value_38 + 1024) = wide_23;
            *(uint32 *)(current_ped_queue_table + value_38 + 1028) = 0;
            if (value_143 && vector_48.m128i_i64[0] == 4)
                ped_process_count = 0;
            nearby_ped_handles_2 = value_408;
        }
        value_406 += 1032;
        value_36 = vector_48.m128i_i64[0] + 1;
    }
    if (peds_int_2e2de4)
        value_88 = integrity_block_frame == 0;
    else
        value_88 = 0;
    if (peds_int_2e2de0 != value_88) {
        peds_int_2e2de0 = value_88;
        if (value_88) {
            peds_int_2e2dd8 = 0;
            peds_int_2e2ddc = 0;
            request_animation_play(0xA1BF7C53, 0, 0, 7, 1, 0);
        } else if (animation_request_kind == 7 && (uint32)animation_request_state) {
            stop_running_animations();
        }
    }
    if (integrity_block_frame) {
        peds_int_2e2ddc = 0;
        if (peds_int_2e2dd8) {
            peds_int_2e2dd8 = 0;
        LABEL_345:
            if (animation_request_kind == 7 && (uint32)animation_request_state)
                stop_running_animations();
        }
    } else if (peds_int_2e2ddc != peds_int_2e2dd8) {
        peds_int_2e2dd8 = peds_int_2e2ddc;
        if (peds_int_2e2ddc <= 0)
            goto LABEL_345;
        peds_int_2e2de0 = 0;
        peds_int_2e2de4 = 0;
        if ((uint32)peds_int_2e2ddc >= 0xA)
            goto LABEL_345;
        request_animation_play(peds_data_271490[peds_int_2e2ddc], 0, 0, 7, 1, 0);
    }
    LOW32(value_89) = first_ped_timer_count;
    value_90 = 0;
    while (2) {
        if (value_90 < (int)value_89) {
            value_91 = 32LL * value_90;
            if (menu_frame_counter - *(uint32 *)(first_timed_ped_list + value_91 + 20) >= 0) {
                tracked_entity_slot_3 = (int128 *)(value_91 + first_timed_ped_list);
                *(uint64 *)job_entity_4[0].m256_f32 = AT(uint64, value_91, first_timed_ped_list);
                vector_1 = (Vec128) * (uint32 *)(value_91 + first_timed_ped_list + 16);
                *(Vec128 *)vector_4.m256i_i8 = vector_1;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                *(Vec128 *)&job_entity_4[0].m256_f32[2] = v_movlhps((Vec128) * (uint64 *)(value_91 + first_timed_ped_list + 8), vector_1);
                *(uint128 *)&job_entity_4[0].m256_f32[6] = 0u;
                for (i5 = 10; i5 != 16; i5 += 2)
                    *(uint64 *)&job_entity_4[0].m256_f32[i5] = 0;
                vector_47 = AS(Vec128, 0u);
                *(uint128 *)current_ped_door_value = 0u;
                if (get_entity_from_handle(tracked_entity_slot_3)) {
                    call_native_guarded(NATIVE_HAS_PED_GOT_WEAPON, job_entity_4, 5u, &vector_47);
                    if ((vector_47.m128i_i8[0] & 1) != 0) {
                        call_native_int(NATIVE_SET_ALLOW_ANY_WEAPON_DROP, tracked_entity_slot_3, 3, 1, 0, 0);
                        *(Vec256 *)((char *)job_entity_4 + 24) = block_244d80;
                        *(uint64 *)&job_entity_4[1].m256_f32[6] = 0;
                        call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, job_entity_4, 8u, &vector_47);
                        write_log_line("pm: weapon %x drawn by %x", *(uint32 *)(first_timed_ped_list + value_91 + 16),
                                       *(uint64 *)tracked_entity_slot_3);
                    } else {
                        current_first_timed_ped_list = first_timed_ped_list;
                        LOW32(value_89) = first_ped_timer_count;
                        value_92 = *(uint8 *)(first_timed_ped_list + value_91 + 24) + 1;
                        *(uint8 *)(first_timed_ped_list + value_91 + 24) = value_92;
                        if (value_92 < 0xCu) {
                            *(uint32 *)(value_91 + current_first_timed_ped_list + 20) = menu_frame_counter + 3;
                            goto LABEL_363;
                        }
                    }
                }
                current_first_timed_ped_list_2 = first_timed_ped_list;
                --value_90;
                value_89 = --first_ped_timer_count;
                wide_7 = *(uint128 *)(first_timed_ped_list + 32 * value_89 + 16);
                AT(uint128, first_timed_ped_list, value_91) = *(uint128 *)(first_timed_ped_list + 32 * value_89);
                *(uint128 *)(current_first_timed_ped_list_2 + value_91 + 16) = wide_7;
            }
        LABEL_363:
            ++value_90;
            continue;
        }
        break;
    }
    if (second_ped_timer_count && has_free_task_slots()) {
        LOW32(current_second_timed_ped_list) = second_ped_timer_count;
        for (i6 = 0; i6 < (int)current_second_timed_ped_list && (uint32)pointer_18; ++i6) {
            value_93 = 24LL * i6;
            if (menu_frame_counter - *(uint32 *)(second_timed_ped_list + value_93 + 16) >= 0) {
                tracked_entity_slot_4 = (int64 *)(value_93 + second_timed_ped_list);
                entity_11 = get_entity_from_handle((uint64 *)(value_93 + second_timed_ped_list));
                if (!entity_11 ||
                    (ped_2 = entity_11,
                     ped_health_state = call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, *tracked_entity_slot_4,
                                                                   tracked_entity_slot_4[1], 0, 0),
                     *(uint64 *)&entity_55 =
                         call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, (int128 *)tracked_entity_slot_4, 2, 0, 0, 0),
                     player_info_byte = get_player_info_byte(entity_55), vector_52.m128_u64[0] = ped_health_state,
                     (int)ped_health_state > 4) ||
                    *(uint8 *)(second_timed_ped_list + value_93 + 20) > 2u ||
                    (value_94 = player_info_byte, !(uint32)is_ped_safe_to_use(ped_2)) || is_entity_type_state_three(ped_2) ||
                    (story_character_kind = get_story_character_kind(ped_2), (uint32)entity_55 == 1862763509) || story_character_kind ||
                    (uint8)(value_94 - 1) <= 1u) {
                    current_second_timed_ped_list_2 = second_timed_ped_list;
                    --i6;
                    current_second_timed_ped_list = --second_ped_timer_count;
                    *(uint64 *)(second_timed_ped_list + value_93 + 16) =
                        *(uint64 *)(second_timed_ped_list + 24 * current_second_timed_ped_list + 16);
                    AT(uint128, current_second_timed_ped_list_2, value_93) =
                        *(uint128 *)(current_second_timed_ped_list_2 + 24 * current_second_timed_ped_list);
                } else {
                    *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)tracked_entity_slot_4;
                    *(uint128 *)&job_entity_4[0].m256_f32[4] = 0u;
                    memset(&job_entity_4[1], 0, 24);
                    call_native_guarded(NATIVE_SET_ENTITY_HEALTH, job_entity_4, 7u, &vector_47);
                    write_log_line("pm kill %x: state %d, again", *tracked_entity_slot_4, vector_52.m128_i32[0]);
                    current_second_timed_ped_list = second_timed_ped_list;
                    ++*(uint8 *)(second_timed_ped_list + value_93 + 20);
                    LOW32(pointer_18) = (uint32)pointer_18 - 1;
                    *(uint32 *)(current_second_timed_ped_list + value_93 + 16) = menu_frame_counter + 20;
                    LOW32(current_second_timed_ped_list) = second_ped_timer_count;
                }
            }
        }
    }
    if (delayed_task_ped_handle != 0 && menu_frame_counter - int_2e31b0 >= 0 && has_free_task_slots()) {
        entity_12 = get_entity_from_handle(&delayed_task_ped_handle);
        if (entity_12)
            ped_health_state_2 = call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, delayed_task_ped_handle,
                                                            *((int64 *)&delayed_task_ped_handle + 1), 0, 0);
        else
            ped_health_state_2 = 6;
        if (ped_health_state_2 <= 4 && (uint8)byte_2e31b4 <= 2u && (uint32)is_ped_safe_to_use(entity_12)) {
            *(uint128 *)job_entity_4[0].m256_f32 = delayed_task_ped_handle;
            *(uint128 *)&job_entity_4[0].m256_f32[4] = 0u;
            memset(&job_entity_4[1], 0, 24);
            call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, job_entity_4, 7);
            write_log_line("se ped kill %x: state %d, again", (uint32)delayed_task_ped_handle, ped_health_state_2);
            ++byte_2e31b4;
            int_2e31b0 = menu_frame_counter + 20;
        } else {
            delayed_task_ped_handle = 0u;
        }
    }
    if (AT(uint32, ped_parameter_copy_buffer, 1028) && !chaos_ped_behaviour_mode &&
        menu_frame_counter - AT(uint32, ped_parameter_copy_buffer, 1036) >= 0) {
        game_global_pointer_2 = read_game_global_pointer(GAME_B4F6398);
        current_ped_parameter_copy_buffer = (int *)ped_parameter_copy_buffer;
        value_95 = 0;
        value_96 = 0;
        value_97 = 0;
        value_98 = AT(uint32, ped_parameter_copy_buffer, 1028) - 3;
        while (2) {
            value_99 = current_ped_parameter_copy_buffer[256];
            if (value_97 >= value_99 || value_98 <= 1) {
                if (value_98 < 2 && !current_ped_parameter_copy_buffer[258]) {
                    copy_memory((void *)zombie_ped_list, current_ped_parameter_copy_buffer, 0x400u);
                    LOW32(value_99) = current_ped_parameter_copy_buffer[256];
                    value_95 = value_99;
                }
                value_101 = current_ped_parameter_copy_buffer[258];
                value_102 = current_ped_parameter_copy_buffer[257];
                if (value_95 == 0 || value_101 >= 4) {
                    write_log_line("pm: nearby act %d: %d rounds, %d of %d still left", value_102, value_101, value_95, value_99);
                    AT(uint32, ped_parameter_copy_buffer, 1028) = 0;
                } else {
                    if (value_102 == 1) {
                        current_second_timed_ped_list_3 = second_timed_ped_list;
                        value_103 = value_95 & (uint32) ~(value_95 >> 31);
                        if ((int)value_103 >= 64)
                            value_103 = 64;
                        pointer_4 = (int64 *)(zombie_ped_list + 8);
                        value_104 = 24 * value_103;
                        value_105 = 1;
                        for (i7 = 0; value_104 != i7; i7 += 24) {
                            AT(uint64, current_second_timed_ped_list_3, i7) = *(pointer_4 - 1);
                            value_106 = *pointer_4;
                            pointer_4 += 2;
                            *(uint64 *)(current_second_timed_ped_list_3 + i7 + 8) = value_106;
                            *(uint32 *)(current_second_timed_ped_list_3 + i7 + 16) = menu_frame_counter + 30;
                            *(uint8 *)(current_second_timed_ped_list_3 + i7 + 20) = 0;
                            second_ped_timer_count = value_105++;
                        }
                    }
                    current_ped_parameter_copy_buffer[258] = value_101 + 1;
                    zombie_ped_count = value_95;
                    chaos_ped_behaviour_mode = value_102;
                    peds_byte_2e31c8 = 0;
                    peds_byte_2e31c4 = 0;
                    peds_int_2e31c0 = 0;
                    peds_int_2e31bc = 0;
                    peds_byte_2e31d0 = 0;
                    current_ped_parameter_copy_buffer[259] = menu_frame_counter + 60;
                }
                break;
            }
            entity_13 = get_entity_from_handle(&current_ped_parameter_copy_buffer[value_96 / 4]);
            if (entity_13 && (!game_global_pointer_2 || *(uint8 *)(game_global_pointer_2 + (AT(uint32, entity_13, 156) & 0x1FFFF)) <= 4u)) {
                current_ped_parameter_copy_buffer_2 = ped_parameter_copy_buffer;
                if (AT(uint32, ped_parameter_copy_buffer, 1028) != 5)
                    goto LABEL_404;
                if ((call_native_int(NATIVE_IS_ENTITY_ON_FIRE, (int128 *)(value_96 + ped_parameter_copy_buffer), 2, 0, 0, 0) & 1) == 0) {
                    current_ped_parameter_copy_buffer_2 = ped_parameter_copy_buffer;
                LABEL_404:
                    current_zombie_ped_list = zombie_ped_list;
                    value_100 = value_95++;
                    value_100 *= 16;
                    AT(uint64, zombie_ped_list, value_100) = AT(uint64, current_ped_parameter_copy_buffer_2, value_96);
                    *(uint64 *)(current_zombie_ped_list + value_100 + 8) = *(uint64 *)(current_ped_parameter_copy_buffer_2 + value_96 + 8);
                }
            }
            current_ped_parameter_copy_buffer = (int *)ped_parameter_copy_buffer;
            ++value_97;
            value_96 += 16LL;
            continue;
        }
    }
    current_queued_ped_handles = (uint32 *)queued_ped_handles;
    LOW32(value_107) = AT(uint32, queued_ped_handles, 1024);
    if (!(uint32)value_107)
        goto LABEL_439;
    if (AT(uint32, queued_ped_handles, 1028) >= (int)value_107) {
        value_110 = 0;
        value_111 = 0;
        while (((uint32)value_107 & ~((int)value_107 >> 31)) != value_110) {
            value_112 = *(uint8 *)(queued_ped_handles + value_110++ + 1052) == 3;
            value_111 += value_112;
        }
        if (value_111 && (value_113 = AT(uint32, queued_ped_handles, 1040), value_113 <= 2)) {
            AT(uint32, queued_ped_handles, 1040) = value_113 + 1;
            current_queued_ped_handles[257] = 0;
            LOW32(value_107) = menu_frame_counter + 30;
            current_queued_ped_handles[280] = menu_frame_counter + 30;
            current_queued_ped_handles[261] += value_111;
        } else {
            write_log_line("pm: action %d on %d of %d peds (retried %d, refused %d, still waiting %d)",
                           AT(uint32, queued_ped_handles, 1032), AT(uint32, queued_ped_handles, 1036), value_107,
                           AT(uint32, queued_ped_handles, 1044), AT(uint32, queued_ped_handles, 1048), value_111);
            current_queued_ped_handles_2 = queued_ped_handles;
            if (AT(uint32, queued_ped_handles, 1032) == 28 && AT(uint32, queued_ped_handles, 1036)) {
                text_11 = translate_text("Police called. It may take a moment before units arrive.");
                set_game_text_translated(text_11);
                current_queued_ped_handles_2 = queued_ped_handles;
            }
            if (AT(uint32, current_queued_ped_handles_2, 1036)) {
                play_ui_sound(3);
            } else {
                text_12 = translate_text("No ped took the action");
                show_refusal_message(text_12);
            }
            ++game_native_call_count;
            AT(uint64, queued_ped_handles, 1024) = 0;
        }
        goto LABEL_439;
    }
    if (menu_frame_counter - AT(uint32, queued_ped_handles, 1120) < 0)
        goto LABEL_439;
    value_108 = AT(uint32, queued_ped_handles, 1032);
    value_109 = 4;
    if (value_108 == 18)
        goto LABEL_503;
    if (value_108 == 19) {
        value_398 = 6;
    LABEL_502:
        value_109 = value_398;
    LABEL_503:
        LOW32(wide_8) = 0x80000000;
        DWORD1(wide_8) = 0x80000000;
        DWORD2(wide_8) = 0x80000000;
        HIGH32(wide_8) = 0x80000000;
        vector_52.m128_u64[0] = 3296329728LL;
        entity_55 = wide_8;
        while (1) {
            while (1) {
                if (value_109 <= 0)
                    goto LABEL_439;
                value_127 = (int)current_queued_ped_handles[257];
                if ((int)value_127 >= current_queued_ped_handles[256])
                    goto LABEL_439;
                LOW32(value_107) = *((uint8 *)current_queued_ped_handles + value_127 + 1052);
                if (3 * (current_queued_ped_handles[260] != 0) == (uint32)value_107)
                    break;
                current_queued_ped_handles[257] = value_127 + 1;
            }
            job_entity_3 = (int128 *)&current_queued_ped_handles[4 * value_127];
            entity_18 = get_entity_from_handle(job_entity_3);
            value_128 = 2;
            if (!entity_18)
                goto LABEL_518;
            vector_51.m128_u64[0] = entity_18;
            value_129 = AT(uint32, queued_ped_handles, 1032);
            memset(&vector_46, 0, sizeof(vector_46));
            player_position = get_player_position(&wide_24, model_hash_6);
            LOW32(current_first_timed_ped_list_3) = 0;
            if (player_position) {
                entity_19 = get_entity_from_handle(&wide_24);
                ped_3 = vector_51.m128_u64[0];
                if (vector_51.m128_u64[0] == entity_19) {
                    value_128 = 2;
                LABEL_518:
                    LOW32(current_first_timed_ped_list_3) = 0;
                    goto LABEL_586;
                }
                value_128 = 2;
                LOW32(current_first_timed_ped_list_3) = 0;
                switch (value_129) {
                case 6:
                case 20:
                case 21:
                case 22:
                case 24:
                case 26:
                case 27:
                    if (!(uint32)is_ped_safe_to_use(vector_51.m128_i64[0]) || !has_free_task_slots())
                        goto LABEL_603;
                    *(uint128 *)&job_entity_4[0].m256_f32[4] = 0u;
                    memset(&job_entity_4[1], 0, 64);
                    *(uint128 *)job_entity_4[0].m256_f32 = *job_entity_3;
                    if (value_129 == 26) {
                        *(uint64 *)&job_entity_4[0].m256_f32[4] = peds_data_2714cc[(int)value_127 % 3];
                        *(uint128 *)&job_entity_4[0].m256_f32[6] = 0u;
                        call_native_guarded(NATIVE_PLAY_PAIN, job_entity_4, 5u, &vector_46);
                    } else {
                        if (!get_ped_vehicle(job_entity_3, &vector_47))
                            call_entity_task_native(job_entity_3);
                        switch (value_129) {
                        case 20:
                            goto LABEL_572;
                        case 21:
                            *(uint64 *)&job_entity_4[0].m256_f32[4] = peds_data_2714c0[(int)value_127 % 3];
                            *(Vec256 *)((char *)job_entity_4 + 24) = block_244f80;
                            *(uint64 *)&job_entity_4[1].m256_f32[6] = 0;
                            call_native_guarded(NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH, job_entity_4, 8u, &vector_46);
                            goto LABEL_584;
                        case 22:
                            *(uint128 *)&job_entity_4[0].m256_f32[4] = vector_52.m128_u64[0];
                            call_native_guarded(NATIVE_TASK_WANDER_WITH_FLAGS, job_entity_4, 4u, &vector_46);
                            goto LABEL_584;
                        case 23:
                            goto LABEL_575;
                        case 24:
                            *(uint64 *)&job_entity_4[0].m256_f32[4] = -1;
                            call_native_guarded(GAME_6D19D80, job_entity_4, 3u, &vector_46);
                            goto LABEL_584;
                        default:
                            if (value_129 != 6)
                                goto LABEL_575;
                        LABEL_572:
                            call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *(uint64 *)job_entity_3,
                                                       *((uint64 *)job_entity_3 + 1), 1, 0);
                            if (value_129 == 20) {
                                *(uint64 *)&job_entity_4[0].m256_f32[4] = 10000;
                                value_141 = NATIVE_TASK_COWER;
                                *(uint128 *)&job_entity_4[0].m256_f32[6] = wide_24;
                                *(uint64 *)&job_entity_4[1].m256_f32[2] = 0;
                            } else {
                                if (value_129 != 6) {
                                LABEL_575:
                                    *(uint128 *)&job_entity_4[0].m256_f32[4] = wide_24;
                                    *(uint64 *)job_entity_4[1].m256_f32 = -1;
                                    *(uint64 *)&job_entity_4[1].m256_f32[2] = 0x40000000;
                                    *(uint64 *)&job_entity_4[1].m256_f32[4] = 1077936128;
                                    call_native_guarded(NATIVE_TASK_GO_TO_ENTITY, job_entity_4, 7u, &vector_46);
                                    goto LABEL_584;
                                }
                                value_141 = NATIVE_TASK_FLEE_PED;
                                *(uint128 *)&job_entity_4[0].m256_f32[4] = wide_24;
                                *(uint128 *)job_entity_4[1].m256_f32 = 0u;
                            }
                            call_native_guarded(value_141, job_entity_4, 6u, &vector_46);
                            break;
                        }
                    }
                    goto LABEL_584;
                case 7:
                case 10:
                case 11:
                case 15:
                case 17:
                case 23:
                case 25:
                    break;
                case 8:
                    LOW32(current_first_timed_ped_list_3) =
                        drop_object_on_target(job_entity_3, vector_51.m128_i64[0], 0x4BAD542Cu, &wide_24, 0);
                    goto LABEL_578;
                case 9:
                    value_133 = AT(uint32, queued_ped_handles, 1024);
                    if (value_133 < 2)
                        break;
                    if ((uint32)value_127)
                        value_133 = value_127;
                    drop_object = drop_object_on_target(job_entity_3, vector_51.m128_i64[0], 0xE3410BC9,
                                                        (uint128 *)(queued_ped_handles + 16LL * value_133 - 16), 0x4000000u);
                    goto LABEL_543;
                case 12:
                    saved_flags_index = find_saved_flags_index(job_entity_3);
                    if (get_vehicle_game_value(job_entity_3)) {
                        is_entity_on_native_check_2 = is_entity_on_native_check(job_entity_3);
                        if (is_entity_on_native_check_2 != -1) {
                            vector_51.m128_i32[0] = is_entity_on_native_check_2;
                            call_native_with_arguments(GAME_6BBEF90, 1u, is_entity_on_native_check_2, 0, 0, 0);
                            call_native_with_arguments(NATIVE_CLEAR_PLAYER_WANTED_LEVEL, 2u, *(uint64 *)job_entity_3,
                                                       *((uint64 *)job_entity_3 + 1), 0, 0);
                            write_log_line("pm calm: law incident %d of ped %x ended", vector_51.m128_i32[0], *(uint64 *)job_entity_3);
                        }
                    }
                    if (saved_flags_index >= 0) {
                        *(uint64 *)job_entity_4[0].m256_f32 = *(uint64 *)job_entity_3;
                        value_134 = 24LL * (uint32)saved_flags_index;
                        *(uint64 *)&job_entity_4[0].m256_f32[2] = *((uint64 *)job_entity_3 + 1);
                        *(uint64 *)&job_entity_4[0].m256_f32[4] = *(uint32 *)(saved_ped_flag_list + value_134 + 16);
                        call_native_guarded(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, job_entity_4, 3u, &vector_46);
                        for (i8 = 0;; ++i8) {
                            value_135 = *(uint64 *)job_entity_3;
                            value_136 = *((uint64 *)job_entity_3 + 1);
                            if (i8 == 7)
                                break;
                            call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_135, value_136, peds_data_2714b8[i8],
                                                       (*(uint16 *)(saved_ped_flag_list + value_134 + 20) >> i8) & 1);
                        }
                        call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_135, value_136, 8,
                                                   *(uint16 *)(saved_ped_flag_list + value_134 + 20) >> 15);
                        current_saved_ped_flag_list = saved_ped_flag_list;
                        value_140 = --saved_ped_flag_count;
                        value_140 *= 24;
                        AT(uint128, saved_ped_flag_list, value_134) = AT(uint128, saved_ped_flag_list, value_140);
                        *(uint64 *)(current_saved_ped_flag_list + value_134 + 16) =
                            *(uint64 *)(current_saved_ped_flag_list + value_140 + 16);
                    }
                    call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *(uint64 *)job_entity_3,
                                               *((uint64 *)job_entity_3 + 1), 0, 0);
                    vector_47 = (Vec128)*job_entity_3;
                    *(uint128 *)current_ped_door_value = 0u;
                    has_free_task_slots_2 = has_free_task_slots();
                    LOW32(current_first_timed_ped_list_3) = -1;
                    if (has_free_task_slots_2) {
                        if (get_ped_vehicle(job_entity_3, job_entity_4))
                            call_entity_task_native(job_entity_3);
                        else
                            call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &vector_47, 4u, &vector_46);
                        LOW32(current_first_timed_ped_list_3) = 1;
                    }
                    goto LABEL_578;
                case 13:
                    current_ped_spawn_group_size = 1;
                    if (ped_spawn_group_size > 0 && ped_spawn_group_size <= 6)
                        current_ped_spawn_group_size = ped_spawn_group_size;
                    vector_51.m128_i32[0] = data_271470[current_ped_spawn_group_size];
                    give_ped_weapon = give_ped_weapon_by_hash(job_entity_3, vector_51.m128_i32[0]);
                    value_128 = 2;
                    LOW32(current_first_timed_ped_list_3) = 0;
                    if (give_ped_weapon) {
                        LOW32(current_first_timed_ped_list_3) = 1;
                        if (first_ped_timer_count <= 63LL) {
                            current_first_timed_ped_list_3 = first_timed_ped_list;
                            value_130 = first_ped_timer_count + 1;
                            value_131 = 32LL * first_ped_timer_count;
                            AT(uint64, first_timed_ped_list, value_131) = *(uint64 *)job_entity_3;
                            *(uint64 *)(current_first_timed_ped_list_3 + value_131 + 8) = *((uint64 *)job_entity_3 + 1);
                            *(uint32 *)(current_first_timed_ped_list_3 + value_131 + 16) = vector_51.m128_i32[0];
                            *(uint32 *)(current_first_timed_ped_list_3 + value_131 + 20) = menu_frame_counter + 15;
                            first_ped_timer_count = value_130;
                            *(uint8 *)(current_first_timed_ped_list_3 + value_131 + 24) = 0;
                            LOW32(current_first_timed_ped_list_3) = 1;
                        }
                    }
                    break;
                case 14:
                    *(uint128 *)job_entity_4[0].m256_f32 = *job_entity_3;
                    *(Vec256 *)((char *)job_entity_4 + 16) = block_244b40;
                    *(uint128 *)&job_entity_4[1].m256_f32[4] = 1u;
                    call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, job_entity_4, 8u, &vector_46);
                    for (i9 = 1; i9 != 4; ++i9) {
                        vector_47 = (Vec128)*job_entity_3;
                        *(uint128 *)current_ped_door_value = (uint64)i9;
                        call_native_guarded(NATIVE_REMOVE_ALL_PED_WEAPONS_OF_CATEGORY, &vector_47, 4u, &vector_46);
                    }
                    goto LABEL_584;
                case 16:
                    if (!has_free_task_slots())
                        goto LABEL_603;
                    call_entity_task_native(job_entity_3);
                    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, job_entity_3, 3, 0, 0, 0);
                    vector_13 = vector_3;
                    amount_2 = 1.0;
                    value_132 = AT(uint32, queued_ped_handles, 1024);
                    if (value_132)
                        amount_2 = (float)value_132;
                    vector_51.m128_f32[0] = (float)((float)((float)(int)value_127 * 6.2831855) / amount_2) + -3.1415925;
                    vector_13.m128_f32[0] = cos_approx(vector_51.m128_f32[0]);
                    vector_14 = vector_13;
                    vector_15 = vector_13;
                    vector_15.m128_f32[0] = vector_13.m128_f32[0] * vector_13.m128_f32[0];
                    *(uint128 *)vector_6.m256i_i8 = vector_51.m128_u32[0];
                    vector_6.m256i_i64[2] = 0;
                    vector_6.m256i_i64[3] = 0;
                    vector_14.m128_i32[0] = sqrtf(1.0 - (float)(vector_13.m128_f32[0] * vector_13.m128_f32[0]));
                    vector_16 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_15, (Vec128)0x3F800000u)) & *(uint128 *)&vector_14);
                    vector_1 = v_blendvps(vector_16, (Vec128)(*(uint128 *)&vector_16 ^ entity_55),
                                          v_cmpltss((Vec128)vector_51.m128_u32[0], (Vec128)0));
                    vector_2 = (Vec128)vector_51.m128_u32[0];
                    vector_2.m128_f32[0] = vector_51.m128_f32[0] + 3.1415925;
                    *(Vec128 *)vector_5.m256_f32 = vector_2;
                    *(uint64 *)&vector_5.m256_f32[4] = 0;
                    *(uint64 *)&vector_5.m256_f32[6] = 0;
                    *(uint128 *)job_entity_4[0].m256_f32 = *job_entity_3;
                    vector_1.m128_f32[0] = (float)(2.0 * vector_1.m128_f32[0]) + *((float *)model_hash_6 + 1);
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    set_entity_position((int128 *)job_entity_4, (float)(2.0 * vector_13.m128_f32[0]) + *(float *)model_hash_6,
                                        vector_1.m128_f32[0], *((float *)model_hash_6 + 2), vector_51.m128_f32[0] + 3.1415925);
                LABEL_584:
                    LOW32(current_first_timed_ped_list_3) = 1;
                    goto LABEL_585;
                case 18:
                    is_entity_type_state_three_2 = is_entity_type_state_three(vector_51.m128_i64[0]);
                    LOW32(current_first_timed_ped_list_3) = 0;
                    value_128 = 2;
                    if (is_entity_type_state_three_2)
                        break;
                    drop_object = revive_picked_ped((int64 *)job_entity_3, vector_51.m128_i64[0]);
                LABEL_543:
                    LOW32(current_first_timed_ped_list_3) = drop_object;
                LABEL_578:
                    value_128 = 2;
                    if ((int)current_first_timed_ped_list_3 < 0)
                        goto LABEL_603;
                    break;
                case 19:
                    ped_4 = vector_51.m128_u64[0];
                    is_entity_type_state_three_3 = is_entity_type_state_three(vector_51.m128_i64[0]);
                    text_19 = "mission";
                    if (is_entity_type_state_three_3 ||
                        (story_character_kind_2 = get_story_character_kind(ped_3), text_19 = "ours", story_character_kind_2) ||
                        (is_entity_in_attach_list_2 = is_entity_in_attach_list(ped_3), text_19 = "zombie", is_entity_in_attach_list_2) ||
                        (ped_vehicle_2 = get_ped_vehicle(job_entity_3, job_entity_4), text_19 = "seated", ped_vehicle_2)) {
                        value_137 = *(uint64 *)job_entity_3;
                        value_138 = 0;
                        write_log_line("pm delete %x: skipped (%s)", value_137, text_19);
                    } else {
                        get_ped_vehicle_entity(ped_4);
                        value_138 = 1;
                    }
                    value_128 = 2;
                    LOW32(current_first_timed_ped_list_3) = value_138;
                    break;
                case 28:
                    value_139 = *(uint64 *)(vector_51.m128_u64[0] + 32);
                    if (!(uint32)is_ped_safe_to_use(vector_51.m128_i64[0]))
                        goto LABEL_603;
                    text_20 = "more than 6 a press";
                    if ((int)value_127 > 5)
                        goto LABEL_566;
                    text_20 = "not a human";
                    if (!value_139)
                        goto LABEL_566;
                    text_20 = "not a human";
                    if (AT(uint32, value_139, 612) != -156825994)
                        goto LABEL_566;
                    if (is_entity_type_state_three(vector_51.m128_i64[0])) {
                        vehicle_game_value = get_vehicle_game_value(job_entity_3);
                        text_20 = "mission ped";
                        if (!vehicle_game_value)
                            goto LABEL_566;
                    }
                    story_character_kind_3 = get_story_character_kind(vector_51.m128_i64[0]);
                    text_20 = "our guard / clone";
                    if (story_character_kind_3 ||
                        (is_ped_mission_population_2 = is_ped_mission_population(vector_51.m128_i64[0]), text_20 = "dead",
                         is_ped_mission_population_2) ||
                        (ped_relationship_group_hash = call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, job_entity_3, 2, 0, 0, 0),
                         text_20 = "companion", ped_relationship_group_hash == 1862763509)) {
                    LABEL_566:
                        write_log_line("pm cops: ped %x skipped (%s)", *(uint64 *)job_entity_3, text_20);
                        LOW32(current_first_timed_ped_list_3) = 0;
                        goto LABEL_585;
                    }
                    ped_relationship_group_hash_2 = call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, job_entity_3, 2, 0, 0, 0);
                    *(uint64 *)&model_hash_7.m256_f32[2] = *(uint32 *)(vector_51.m128_u64[0] + 120);
                    memset(job_entity_4, 0, 176);
                    get_entity_coords_2d(vector_51.m128_i64[0], model_hash_7.m256_f32);
                    *(uint128 *)&job_entity_4[0].m256_f32[6] = *(uint128 *)model_hash_7.m256_f32;
                    job_entity_4[1].m256_f32[2] = 1.3172063e-19;
                    wide_9 = *job_entity_3;
                    *(uint64 *)vector_45.m256_f32 = job_entity_4;
                    *(uint128 *)&job_entity_4[1].m256_f32[3] = wide_9;
                    *(uint128 *)&job_entity_4[1].m256_f32[7] = wide_24;
                    LOW32(job_entity_4[4].m256_f32[3]) = 2;
                    BYTE1(job_entity_4[4].m256_f32[7]) = 1;
                    BYTE2(job_entity_4[4].m256_f32[6]) = 1;
                    HIGH8(job_entity_4[4].m256_f32[5]) = 1;
                    BYTE2(job_entity_4[4].m256_f32[4]) = 1;
                    call_native_no_result_buffer(GAME_6BB9660, &vector_45, 1);
                    vector_1 = *(Vec128 *)model_hash_7.m256_f32;
                    *(uint128 *)vector_4.m256i_i8 = *(uint128 *)model_hash_7.m256_f32;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    vector_47 = (Vec128)*job_entity_3;
                    *(Vec256 *)&current_ped_door_value[16] = peds_block_245520;
                    value_404 = 0;
                    *(uint128 *)current_ped_door_value = *(uint128 *)model_hash_7.m256_f32;
                    native_result_2 = call_native_no_result_buffer(GAME_6BBD120, &vector_47, 9);
                    if (native_result_2 != -1) {
                        if ((*(uint64 *)GAME_CF25DE4) >= 2)
                            call_native_with_arguments(NATIVE_SET_WANTED_LEVEL_FOR_PED, 3u, *(uint64 *)job_entity_3,
                                                       *((uint64 *)job_entity_3 + 1), 2, 0);
                        call_native_with_arguments(GAME_6BBA030, 1u, native_result_2, 0, 0, 0);
                    }
                    vector_50.m128_u64[0] = get_vehicle_game_value(job_entity_3);
                    if (native_result_2 != -1)
                        make_ped_fearless(job_entity_3, vector_51.m128_i64[0], ped_relationship_group_hash_2, -1185955016);
                    value_147 = -1;
                    value_148 = -1;
                    if (vector_50.m128_u64[0]) {
                        value_147 = *(uint32 *)(vector_50.m128_u64[0] + 24312);
                        value_148 = *(uint32 *)(vector_50.m128_u64[0] + 24316);
                    }
                    write_log_line("pm cops: crime %x reported on ped %x, law incident %d, stars %d (points %d)", 538673694,
                                   *(uint64 *)job_entity_3, native_result_2, value_148, value_147);
                    if (native_result_2 == -1 || AT(int, queued_ped_handles, 1040) > 2 || !vector_50.m128_u64[0] ||
                        (*(uint64 *)GAME_CF25DE4) < 2 || *(int *)(vector_50.m128_u64[0] + 24316) >= 2) {
                        current_first_timed_ped_list_3 = native_result_2 != -1;
                        goto LABEL_585;
                    }
                LABEL_603:
                    value_128 = 3;
                    if (has_free_task_slots()) {
                        LOW32(current_first_timed_ped_list_3) = -1;
                    } else {
                        LOW32(value_107) = AT(uint32, queued_ped_handles, 1116) + 1;
                        AT(uint32, queued_ped_handles, 1116) = value_107;
                        LOW32(current_first_timed_ped_list_3) = -1;
                        if ((uint32)value_107 < 0x12C)
                            goto LABEL_439;
                    }
                    break;
                default:
                    goto LABEL_518;
                }
            } else {
            LABEL_585:
                value_128 = 2;
            }
        LABEL_586:
            current_queued_ped_handles = (uint32 *)queued_ped_handles;
            --value_109;
            value_142 = 0;
            LOW32(value_107) = 0;
            ++AT(uint32, queued_ped_handles, 1028);
            value_143 = (uint32)current_first_timed_ped_list_3 == 0;
            value_144 = (int)current_first_timed_ped_list_3 < 0;
            value_145 = (int)current_first_timed_ped_list_3 <= 0;
            value_146 = value_128;
            if (!value_145)
                value_146 = 1;
            LOW8(value_142) = !value_144 && !value_143;
            LOW8(value_107) = value_143;
            *((uint8 *)current_queued_ped_handles + value_127 + 1052) = value_146;
            current_queued_ped_handles[259] += value_142;
            current_queued_ped_handles[262] += value_107;
        }
    }
    if (value_108 != 26) {
        value_398 = 8;
        goto LABEL_502;
    }
    LOW32(value_107) = 3;
    if (!(menu_frame_counter % 3u)) {
        value_398 = 1;
        goto LABEL_502;
    }
LABEL_439:
    current_current_ped_job_state = current_ped_job_state;
    if (*(uint32 *)current_ped_job_state == 2) {
        if (menu_frame_counter - AT(uint32, current_ped_job_state, 4) >= 0) {
            value_116 = 0;
            value_117 = 8;
            for (i10 = 0;; ++i10) {
                value_118 = AT(int, current_current_ped_job_state, 1032);
                if (i10 >= value_118)
                    break;
                entity_14 = get_entity_from_handle((uint64 *)(value_117 + current_current_ped_job_state));
                set_number_plate_text_2 = 0;
                if (entity_14) {
                    entity_15 = entity_14;
                    if ((uint32)is_entity_vehicle(entity_14))
                        set_number_plate_text_2 = set_number_plate_text(entity_15, custom_plate_text);
                }
                current_current_ped_job_state = current_ped_job_state;
                value_116 += set_number_plate_text_2;
                value_117 += 16;
            }
            write_log_line("vi: plate '%s' on %d of %d cars", custom_plate_text, value_116, value_118);
            if (value_116) {
                play_ui_sound(3);
            } else {
                text_13 = translate_text("No plate could be set");
                show_refusal_message(text_13);
            }
            *(uint32 *)current_ped_job_state = 0;
        }
    } else if (*(uint32 *)current_ped_job_state == 1) {
        if ((*(uint64 *)GAME_C7757FC)) {
            *(uint32 *)current_ped_job_state = 0;
            if ((*(uint64 *)GAME_C7757FC) == 1) {
                value_114 = GAME_C775810;
                do
                    value_115 = *(uint8 *)value_114++;
                while (value_115 == 32);
                for (i11 = 0; value_115 && i11 <= 7; ++i11) {
                    custom_plate_text[i11] = value_115;
                    value_115 = AT(uint8, value_114, i11);
                }
                custom_plate_text[i11] = 0;
                nearby_vehicle_handles = get_nearby_vehicle_handles(current_current_ped_job_state + 8);
                current_current_ped_job_state_2 = (uint32 *)current_ped_job_state;
                AT(uint32, current_ped_job_state, 1032) = nearby_vehicle_handles;
                value_119 = 2;
                for (i12 = 0; i12 < nearby_vehicle_handles; ++i12) {
                    call_native_int(NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT, (int128 *)&current_current_ped_job_state_2[value_119], 2, 0, 0,
                                    0);
                    current_current_ped_job_state_2 = (uint32 *)current_ped_job_state;
                    value_119 += 4;
                    nearby_vehicle_handles = AT(uint32, current_ped_job_state, 1032);
                }
                *current_current_ped_job_state_2 = 2;
                current_current_ped_job_state_2[1] = menu_frame_counter + 8;
            }
        }
    }
    if (has_fearless_list_changed) {
        has_fearless_list_changed = 0;
        is_first_ped_list_dirty = 1;
    }
    current_chosen_ped_voice_index = (uint32)chosen_ped_voice_index;
    if (!chosen_ped_voice_index)
        goto LABEL_642;
    chosen_ped_voice_index = 0;
    if ((uint32)current_chosen_ped_voice_index == 767) {
        nearby_vehicle_count = 0;
        ++game_native_call_count;
        goto LABEL_642;
    }
    if ((uint32)(current_chosen_ped_voice_index - 765) <= 1) {
        value_120 = 0;
        value_121 = 0;
        for (i13 = 0; i13 < picked_vehicle_count; ++i13) {
            entity_16 = get_entity_from_handle((uint64 *)(value_121 + nearby_vehicle_list));
            if (entity_16) {
                entity_17 = entity_16;
                if (is_entity_type_state_three(entity_16) && ((uint32)current_chosen_ped_voice_index == 765 ||
                                                              (uint32)get_vehicle_seat_occupant(entity_17, 0, value_122) == 0x1FFFF)) {
                    vector_47.m128i_i64[0] = AT(uint64, nearby_vehicle_list, value_121);
                    value_123 = *(uint64 *)(nearby_vehicle_list + value_121 + 8);
                    *(uint64 *)vector_46.m256_f32 = &vector_47;
                    vector_47.m128i_i64[1] = value_123;
                    call_native_guarded(NATIVE_SET_VEHICLE_AS_NO_LONGER_NEEDED, &vector_46, 1u, job_entity_4);
                    ++value_120;
                }
            }
            value_121 += 24;
        }
        write_log_line("vi: released %d empty script cars", value_120);
        goto LABEL_642;
    }
    if ((int)current_chosen_ped_voice_index < 768) {
        if ((uint32)current_chosen_ped_voice_index != 545)
            goto LABEL_491;
        if ((uint32)get_nearby_vehicle_handles(job_entity_4)) {
            current_is_vehicle_task_running = is_vehicle_task_running;
            value_126 = *(uint32 *)current_ped_job_state;
            if (!*(uint32 *)current_ped_job_state && (is_vehicle_task_running & 1) == 0 && !is_ped_control_taken) {
                if ((*(uint64 *)GAME_C7757FC)) {
                    text_14 = translate_text("Plate text (8 letters / digits)");
                    show_two_line_text_2 = show_two_line_text(text_14, custom_plate_text);
                    LOW32(value_107) = current_ped_job_state;
                    if (show_two_line_text_2) {
                        *(uint32 *)current_ped_job_state = 1;
                        goto LABEL_642;
                    }
                    value_126 = *(uint32 *)current_ped_job_state;
                    current_is_vehicle_task_running = is_vehicle_task_running;
                } else {
                    current_is_vehicle_task_running = 0;
                    value_126 = 0;
                }
            }
            text_23 = "The game's keyboard is busy";
            if ((current_is_vehicle_task_running & 1) != 0)
                text_23 = "A plate is still being set";
            if (value_126)
                text_23 = "A plate is still being set";
            goto LABEL_641;
        }
    LABEL_611:
        text_15 = "No vehicles nearby";
        text_21 = "No vehicles nearby";
        if (!nearby_vehicle_filter)
            text_21 = "Select vehicles first (Square on a car)";
        text_22 = translate_text(text_21);
        set_game_text_translated(text_22);
        if (!nearby_vehicle_filter)
            text_15 = "Select vehicles first (Square on a car)";
    LABEL_615:
        text_23 = (char *)text_15;
    LABEL_641:
        text_24 = translate_text(text_23);
        show_refusal_message(text_24);
        goto LABEL_642;
    }
    if ((int)current_chosen_ped_voice_index < picked_vehicle_count + 768) {
        current_nearby_vehicle_list = nearby_vehicle_list;
        value_124 = 24 * current_chosen_ped_voice_index;
        nearby_vehicle_index = find_nearby_vehicle_index((uint64 *)(nearby_vehicle_list + value_124 - 18432));
        if (nearby_vehicle_index >= 0) {
            value_125 = nearby_vehicle_count - 1LL;
            *(uint128 *)(picked_vehicle_handles + 16LL * (uint32)nearby_vehicle_index) =
                *(uint128 *)(picked_vehicle_handles + 16 * value_125);
            goto LABEL_618;
        }
        if (nearby_vehicle_count <= 63) {
            value_149 = value_124 + current_nearby_vehicle_list;
            current_picked_vehicle_handles = picked_vehicle_handles;
            LOW32(value_125) = nearby_vehicle_count + 1;
            value_150 = 16LL * nearby_vehicle_count;
            AT(uint64, picked_vehicle_handles, value_150) = *(uint64 *)(value_149 - 18432);
            *(uint64 *)(current_picked_vehicle_handles + value_150 + 8) = *(uint64 *)(value_149 - 18424);
        LABEL_618:
            nearby_vehicle_count = value_125;
        }
        ++game_native_call_count;
        play_ui_sound(3);
        goto LABEL_642;
    }
LABEL_491:
    if ((current_chosen_ped_voice_index & 0xFFFFFFC0) != 0x200)
        goto LABEL_642;
    if (AT(uint32, ped_order_queue, 1032) == 26 && AT(uint32, ped_order_queue, 1028) < AT(uint32, ped_order_queue, 1024)) {
        text_15 = "Changing models: wait until it is done";
        text_16 = translate_text("Changing models: wait until it is done");
        set_game_text_translated(text_16);
        goto LABEL_615;
    }
    nearby_vehicle_handles_2 = get_nearby_vehicle_handles(job_entity_4);
    if (!nearby_vehicle_handles_2)
        goto LABEL_611;
    if ((uint32)current_chosen_ped_voice_index > 0x204) {
        if (current_chosen_ped_voice_index != 538) {
            if ((uint32)current_chosen_ped_voice_index != 548) {
                current_ped_order_queue_2 = ped_order_queue;
                copy_memory((void *)ped_order_queue, job_entity_4, 0x400u);
                LOW32(value_107) = 0;
                AT(uint32, current_ped_order_queue_2, 1024) = nearby_vehicle_handles_2;
                AT(Vec128, current_ped_order_queue_2, 1028) =
                    v_pshufb((Vec128)(uint32)(current_chosen_ped_voice_index - 512), (Vec128)peds_block_240c50);
                AT(uint32, current_ped_order_queue_2, 1044) = menu_frame_counter;
                goto LABEL_642;
            }
            pending_ped_option_action = -1;
        }
        current_ped_order_queue = ped_order_queue;
        copy_memory((void *)ped_order_queue, job_entity_4, 0x400u);
        LOW32(value_107) = 0;
        AT(uint32, current_ped_order_queue, 1024) = nearby_vehicle_handles_2;
        AT(uint128, current_ped_order_queue, 1028) = 0x1A00000000uLL;
        peds_long_2e3420 = 0;
    } else {
        current_ped_scan_result_buffer = (uint32 *)ped_scan_result_buffer;
        copy_memory((void *)ped_scan_result_buffer, job_entity_4, 0x400u);
        LOW32(value_107) = 0;
        current_ped_scan_result_buffer[256] = nearby_vehicle_handles_2;
        current_ped_scan_result_buffer[257] = 0;
        current_ped_scan_result_buffer[258] = current_chosen_ped_voice_index - 506;
        current_ped_scan_result_buffer[259] = menu_frame_counter;
    }
LABEL_642:
    for (i14 = 0; i14 <= 63 && i14 < nearby_vehicle_count; ++i14) {
        value_153 = 16LL * i14;
        if (!get_entity_from_handle((uint64 *)(value_153 + picked_vehicle_handles))) {
            current_picked_vehicle_handles_2 = picked_vehicle_handles;
            --i14;
            AT(uint64, picked_vehicle_handles, value_153) = *(uint64 *)(picked_vehicle_handles + 16LL * nearby_vehicle_count - 16);
            value_107 = *(uint64 *)(current_picked_vehicle_handles_2 + 16LL * nearby_vehicle_count - 8);
            *(uint64 *)(current_picked_vehicle_handles_2 + value_153 + 8) = value_107;
            --nearby_vehicle_count;
        }
    }
    current_ped_scan_result_buffer_2 = (uint32 *)ped_scan_result_buffer;
    value_154 = AT(uint32, ped_scan_result_buffer, 1032);
    if (value_154) {
        if (!chaos_ped_behaviour_mode) {
            LOW32(value_107) = menu_frame_counter;
            if (menu_frame_counter - AT(uint32, ped_scan_result_buffer, 1036) >= 0) {
                value_155 = 8;
                if (value_154 == 10)
                    value_155 = 64;
                if (value_154 == 7)
                    value_155 = 64;
                LOW32(value_107) = AT(uint32, ped_scan_result_buffer, 1028);
                value_156 = 0;
                while (1) {
                    value_157 = current_ped_scan_result_buffer_2[256];
                    if ((int)value_107 >= value_157 || value_156 >= value_155)
                        break;
                    entity_20 = get_entity_from_handle(&current_ped_scan_result_buffer_2[4 * (int)value_107]);
                    current_ped_scan_result_buffer_2 = (uint32 *)ped_scan_result_buffer;
                    value_107 = AT(int, ped_scan_result_buffer, 1028);
                    if (entity_20) {
                        current_zombie_ped_list_2 = zombie_ped_list;
                        value_158 = value_156++;
                        value_158 *= 16;
                        AT(uint64, zombie_ped_list, value_158) = *(uint64 *)(ped_scan_result_buffer + 16 * value_107);
                        *(uint64 *)(current_zombie_ped_list_2 + value_158 + 8) =
                            *(uint64 *)&current_ped_scan_result_buffer_2[4 * value_107 + 2];
                    }
                    LOW32(value_107) = value_107 + 1;
                    current_ped_scan_result_buffer_2[257] = value_107;
                }
                if (value_156) {
                    zombie_ped_count = value_156;
                    value_159 = current_ped_scan_result_buffer_2[258];
                    peds_int_2e31c0 = 0;
                    peds_int_2e31bc = 0;
                    chaos_ped_behaviour_mode = value_159;
                    peds_byte_2e31c8 = 0;
                    peds_byte_2e31c4 = 0;
                    peds_byte_2e31d0 = 0;
                    current_ped_scan_result_buffer_2[259] = menu_frame_counter;
                } else {
                    write_log_line("vi: nearby act %d done on %d cars", current_ped_scan_result_buffer_2[258], value_157);
                    AT(uint32, ped_scan_result_buffer, 1032) = 0;
                }
            }
        }
    }
    memset(&vector_45, 0, sizeof(vector_45));
    if (AT(uint32, ped_order_queue, 1032) != 26)
        goto LABEL_718;
    LOW32(value_107) = AT(uint32, ped_order_queue, 1028);
    if ((int)value_107 >= AT(uint32, ped_order_queue, 1024) || !(uint32)get_player_position(&model_hash_5, buffer_1))
        goto LABEL_718;
    pointer_5 = (int64 *)(ped_order_queue + 16LL * AT(int, ped_order_queue, 1028));
    entity_21 = get_entity_from_handle(pointer_5);
    if (!(uint32)peds_long_2e3420) {
        entity_22 = entity_21;
        if (entity_21) {
            if ((uint32)is_entity_vehicle(entity_21) && !(uint32)is_dead_ped_unlisted(entity_22, pointer_5) &&
                are_vehicle_seats_clear(entity_22)) {
                if (ped_model_picker_choice >= 0 || forced_weapon_hash)
                    goto LABEL_718;
                current_pending_ped_option_action = pending_ped_option_action;
                LOW32(value_107) = -1;
                if (pending_ped_option_action < 0)
                    current_pending_ped_option_action = -1;
                value_378 = 0;
                for (i15 = 0; i15 <= 0x3F && current_pending_ped_option_action < 0; ++i15) {
                    current_pending_ped_option_action = -1;
                    value_379 = value_378 + ((uint32)(-1640531535 * menu_frame_counter) >> 7) -
                                327 * ((value_378 + ((uint32)(-1640531535 * menu_frame_counter) >> 7)) / 0x147);
                    if (value_379 <= 0xB1)
                        current_pending_ped_option_action = (data_2668f0[16 * value_379 + 13] & 0x3F) != 0 ? -1 : value_379;
                    value_378 += 97;
                }
                if (current_pending_ped_option_action >= 0) {
                    get_entity_coords_2d(entity_22, job_entity_4[0].m256_f32);
                    follow_anchor_position_xy = *(uint64 *)job_entity_4[0].m256_f32;
                    *(float *)&follow_anchor_position_z = AT(float, entity_22, 120) + -30.0;
                    vector_1 = (Vec128)AT(uint32, entity_22, 84);
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    follow_anchor_heading = AS(
                        int, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, entity_22, 80) ^ 0x80000000)), AS(vec_f4, vector_1.m128_f32[0])));
                    is_spawn_request_busy = 1;
                    selected_task_ped_handle = *(uint128 *)pointer_5;
                    previous_target_handle = current_vehicle_handle;
                    peds_int_2e3460 = menu_frame_counter;
                    LOW32(peds_long_2e3420) = 1;
                    is_spawn_request_pending = 1;
                    peds_int_2e3464 = convoy_change_value;
                    ped_model_picker_choice = current_pending_ped_option_action;
                    value_389 = *pointer_5;
                    catalog_group_text = get_catalog_group_text(current_pending_ped_option_action);
                    write_log_line("vi: model %x -> %s", value_389, catalog_group_text);
                    goto LABEL_718;
                }
                goto LABEL_717;
            }
            value_162 = *pointer_5;
            if ((uint32)is_entity_vehicle(entity_22)) {
                is_dead_ped_unlisted_2 = is_dead_ped_unlisted(entity_22, pointer_5);
                text_25 = "mission";
                if (!is_dead_ped_unlisted_2)
                    text_25 = "player inside";
            } else {
                text_25 = "far";
            }
        } else {
            value_162 = *pointer_5;
            text_25 = "gone";
        }
        write_log_line("vi: model change skips %x (%s)", value_162, text_25);
    LABEL_717:
        current_ped_order_queue_4 = ped_order_queue;
        ++AT(uint32, ped_order_queue, 1040);
        ++AT(uint32, current_ped_order_queue_4, 1028);
        goto LABEL_718;
    }
    LOW32(value_107) = DWORD2(current_vehicle_handle);
    if (current_vehicle_handle == 0 ||
        (wide_10 = previous_target_handle ^ (uint64)current_vehicle_handle, previous_target_handle == current_vehicle_handle)) {
        if (convoy_change_value == peds_int_2e3464 && (uint32)(menu_frame_counter - peds_int_2e3460) <= 0x258) {
            current_ped_order_queue_3 = (uint32 *)ped_order_queue;
        } else {
            LOW32(peds_long_2e3420) = 0;
            current_ped_order_queue_3 = (uint32 *)ped_order_queue;
            LOW32(value_107) = ped_scan_round_counter;
            value_160 = ++ped_scan_round_counter;
            value_161 = AT(uint32, ped_order_queue, 1024);
            if ((int)value_107 >= 3) {
                write_log_line("vi: the spawner refuses (%d in a row): %d cars left", value_160,
                               value_161 - AT(uint32, ped_order_queue, 1028));
                current_ped_order_queue_3 = (uint32 *)ped_order_queue;
                LOW32(value_107) = AT(uint32, ped_order_queue, 1024);
                AT(uint32, ped_order_queue, 1040) += value_107 - AT(uint32, ped_order_queue, 1028);
                current_ped_order_queue_3[257] = value_107;
                goto LABEL_709;
            }
            if (value_161 <= 63) {
                value_166 = 4LL * AT(int, ped_order_queue, 1024);
                *(uint64 *)(ped_order_queue + value_166 * 4) = *pointer_5;
                value_107 = pointer_5[1];
                *(uint64 *)&current_ped_order_queue_3[value_166 + 2] = value_107;
                current_ped_order_queue_3[256] = value_161 + 1;
                ++current_ped_order_queue_3[257];
            }
        }
    } else {
        int_2e34b0 = 0;
        int_2e34b4 = 0;
        current_current_vehicle_handle = current_vehicle_handle;
        *(uint64 *)&current_vehicle_handle = previous_target_handle;
        *((uint64 *)&current_vehicle_handle + 1) = *((uint64 *)&wide_10 + 1);
        *(uint64 *)&follow_target_handle = previous_target_handle;
        *((uint64 *)&follow_target_handle + 1) = *((uint64 *)&wide_10 + 1);
        entity_23 = get_entity_from_handle(&selected_task_ped_handle);
        if (entity_23) {
            entity_24 = entity_23;
            if (get_entity_from_handle(&current_current_vehicle_handle)) {
                game_global_pointer_3 = read_game_global_pointer(GAME_B4F6398);
                value_164 = 0;
                LOW32(entity_55) = 0;
                buffer_2[0] = selected_task_ped_handle;
                buffer_2[1] = 0u;
                memset(&vector_44, 0, sizeof(vector_44));
                while (value_164 != 16) {
                    vehicle_seat_occupant = get_vehicle_seat_occupant(entity_24, value_164, value_163);
                    if (vehicle_seat_occupant != 0x1FFFF) {
                        ped_5 = get_ped_by_pool_index(vehicle_seat_occupant);
                        if (ped_5) {
                            ped_6 = ped_5;
                            if (!game_global_pointer_3 || *(uint8 *)(game_global_pointer_3 + (AT(uint32, ped_5, 156) & 0x1FFFF)) <= 4u) {
                                game_global_pointer_4 = game_global_pointer_3;
                                vector_52.m128_u64[0] = (int)entity_55;
                                text_26 = (char *)job_entity_4 + 16 * (int)entity_55;
                                get_entity_script_handle(ped_5, text_26);
                                pointer_6 = text_26;
                                game_global_pointer_3 = game_global_pointer_4;
                                if (get_entity_from_handle(pointer_6) == ped_6) {
                                    value_163 = vector_52.m128_u64[0];
                                    value_165 = vector_52.m128_i32[0] + 1;
                                    vector_47.m128i_i32[vector_52.m128_u64[0]] = value_164 - 1;
                                    LOW32(entity_55) = value_165;
                                }
                            }
                        }
                    }
                    ++value_164;
                }
                call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, buffer_2, 3u, &vector_44);
                vector_52.m128_i32[0] = AT(uint32, entity_24, 120);
                vector_51.m128_i32[0] = AS(
                    int, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, entity_24, 80) ^ 0x80000000)), AS(vec_f4, AT(float, entity_24, 84))));
                get_entity_coords_2d(entity_24, (float *)&value_399);
                *(uint128 *)vector_6.m256i_i8 = value_399;
                vector_6.m256i_i64[2] = 0;
                vector_6.m256i_i64[3] = 0;
                vector_50.m128_i32[0] = value_399;
                vector_49.m128_f32[0] = amount_27;
                set_entity_position(&selected_task_ped_handle, *(float *)&value_399, amount_27, vector_52.m128_f32[0] + -40.0, 0.0);
                vector_2 = (Vec128)vector_51.m128_u32[0];
                *(uint128 *)vector_5.m256_f32 = vector_51.m128_u32[0];
                *(uint64 *)&vector_5.m256_f32[4] = 0;
                *(uint64 *)&vector_5.m256_f32[6] = 0;
                set_entity_position(&current_current_vehicle_handle, vector_50.m128_f32[0], vector_49.m128_f32[0],
                                    vector_52.m128_f32[0] + 0.15000001, vector_51.m128_f32[0]);
                *(uint128 *)vector_17.m256_f32 = current_current_vehicle_handle;
                *(uint64 *)&vector_17.m256_f32[4] = 0;
                *(uint64 *)&vector_17.m256_f32[6] = 0;
                wide_24 = current_current_vehicle_handle;
                model_hash_7 = v256_blendps(vector_17, natives_block_245060, 240);
                value_409 = 0;
                *(uint64 *)&wide_25 = 1;
                *((uint64 *)&wide_25 + 1) = 1;
                value_410 = 0;
                call_native_guarded(NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY, &model_hash_7, 5u, &vector_45);
                call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_ON, &wide_24, 5u, &vector_45);
                value_167 = 0;
                value_168 = 4LL * ((uint32)entity_55 & ~((int)entity_55 >> 31));
                while (value_168 != value_167) {
                    wide_11 = *(uint128 *)&job_entity_4[0].m256_f32[value_167];
                    value_169 = vector_47.m128i_i32[value_167 / 4];
                    model_hash_6[1] = current_current_vehicle_handle;
                    model_hash_6[0] = wide_11;
                    value_407 = value_169;
                    call_native_guarded(NATIVE_SET_PED_INTO_VEHICLE, model_hash_6, 5u, &vector_45);
                    if (value_169 == -1 && has_free_task_slots()) {
                        wide_12 = *(uint128 *)&job_entity_4[0].m256_f32[value_167];
                        *(uint128 *)&vector_46.m256_f32[4] = current_current_vehicle_handle;
                        *(uint128 *)vector_46.m256_f32 = wide_12;
                        value_400 = 1101004800;
                        value_401 = 1065091;
                        value_402 = 0;
                        call_native_guarded(NATIVE_TASK_VEHICLE_DRIVE_WANDER, &vector_46, 7u, &vector_45);
                    }
                    value_167 += 4LL;
                }
                vector_1 = *(Vec128 *)vector_44.m256_f32;
                *(uint128 *)vector_4.m256i_i8 = *(uint128 *)vector_44.m256_f32;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                *(uint128 *)&vector_46.m256_f32[4] = *(uint128 *)vector_44.m256_f32;
                *(uint128 *)vector_46.m256_f32 = current_current_vehicle_handle;
                call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &vector_46, 4u, &vector_45);
                call_entity_cleanup_native(&current_current_vehicle_handle);
                entity_25 = get_entity_from_handle(&selected_task_ped_handle);
                if (entity_25) {
                    entity_26 = entity_25;
                    if (are_vehicle_seats_clear(entity_25))
                        remove_entity_from_world(entity_26);
                }
                write_log_line("vi: model changed, %d people moved", (uint32)entity_55);
            }
        }
        value_170 = 16 * (remembered_ped_count++ & 0x3Fu);
        AT(uint128, remembered_ped_handles, value_170) = current_current_vehicle_handle;
        nearby_vehicle_index_2 = find_nearby_vehicle_index(&selected_task_ped_handle);
        if (nearby_vehicle_index_2 >= 0) {
            current_picked_vehicle_handles_3 = picked_vehicle_handles;
            value_171 = 16LL * (uint32)nearby_vehicle_index_2;
            AT(uint64, picked_vehicle_handles, value_171) = current_current_vehicle_handle;
            LOW32(value_107) = DWORD2(current_current_vehicle_handle);
            *(uint64 *)(current_picked_vehicle_handles_3 + value_171 + 8) = *((uint64 *)&current_current_vehicle_handle + 1);
        }
        current_ped_order_queue_3 = (uint32 *)ped_order_queue;
        ++AT(uint32, ped_order_queue, 1036);
        ++current_ped_order_queue_3[257];
        LOW32(peds_long_2e3420) = 0;
    LABEL_709:
        ped_scan_round_counter = 0;
    }
    value_172 = current_ped_order_queue_3[256];
    if (current_ped_order_queue_3[257] >= value_172) {
        write_log_line("vi: changed %d of %d", current_ped_order_queue_3[259], value_172);
        if (AT(uint32, ped_order_queue, 1036)) {
            play_ui_sound(3);
        } else {
            text_27 = translate_text("No car could be changed");
            show_refusal_message(text_27);
        }
        AT(uint32, ped_order_queue, 1024) = 0;
        is_first_ped_list_dirty = 1;
    }
LABEL_718:
    nearby_vehicle_handles_3 = -1;
    value_173 = 0;
    for (i16 = 0; i16 != 20; ++i16) {
        if (**((uint32 **)&peds_pointer_2244a0 + i16) && !integrity_block_frame) {
            value_176 = peds_data_2e34d0[i16];
            if (i16 == 5) {
                current_ped_toggle_choice = ped_toggle_choice;
                peds_data_2e34d0[5] = 1;
                if (current_ped_toggle_choice != peds_int_2e34e4) {
                    vector_51.m128_u64[0] = value_173;
                    current_ped_toggle_choice_2 = ped_toggle_choice;
                    peds_int_2e34e4 = ped_toggle_choice;
                    LOW8(current_ped_toggle_choice_2) = 1;
                    LOW32(entity_55) = current_ped_toggle_choice_2;
                LABEL_738:
                    value_177 = 2056 * i16;
                    value_178 = 0;
                    peds_int_2e34e8 += i16 == 10;
                    while (value_178 < *(uint32 *)(effect_entity_lists + value_177 + 2048)) {
                        value_179 = 16LL * value_178;
                        if (!get_entity_from_handle((uint64 *)(value_179 + value_177 + effect_entity_lists))) {
                            --value_178;
                            value_180 = *(int *)(effect_entity_lists + value_177 + 2048);
                            value_181 = effect_entity_lists + value_177;
                            AT(uint32, value_181, 2048) = value_180 - 1;
                            AT(uint128, value_179, value_181) = *(uint128 *)(16 * value_180 + value_181 - 16);
                        }
                        ++value_178;
                    }
                    pointer_7 = job_entity_4;
                    if (nearby_vehicle_handles_3 < 0)
                        nearby_vehicle_handles_3 = get_nearby_vehicle_handles(job_entity_4);
                    vector_52.m128_i32[0] = nearby_vehicle_handles_3;
                    LOW32(value_107) = nearby_vehicle_handles_3 >> 31;
                    value_182 = nearby_vehicle_handles_3 & (uint32) ~(nearby_vehicle_handles_3 >> 31);
                    LOW8(entity_55) = entity_55 | ((i16 & 0x1B) == 0 || i16 == 1);
                    while (2) {
                        value_183 = value_182-- == 0;
                        if (value_183) {
                            value_173 = vector_51.m128_u64[0];
                            goto LABEL_726;
                        }
                        is_entity_in_effect_list_2 = is_entity_in_effect_list(i16, pointer_7);
                        if (is_entity_in_effect_list_2 || *(int *)(effect_entity_lists + value_177 + 2048) <= 127) {
                            if ((uint8)entity_55) {
                            LABEL_750:
                                apply_toggle_to_entity(i16, (int128 *)pointer_7, 1u);
                                if (!is_entity_in_effect_list_2) {
                                    LOW32(value_107) = effect_entity_lists;
                                    value_184 = *(int *)(effect_entity_lists + value_177 + 2048);
                                    value_185 = effect_entity_lists + value_177;
                                    value_186 = value_184 + 1;
                                    value_184 *= 16;
                                    AT(uint64, value_184, value_185) = *(uint64 *)pointer_7->m256_f32;
                                    value_187 = *(uint64 *)&pointer_7->m256_f32[2];
                                    AT(uint32, value_185, 2048) = value_186;
                                    *(uint64 *)(value_184 + value_185 + 8) = value_187;
                                }
                            } else {
                                if (i16 == 10) {
                                    LOW32(value_107) = 0;
                                    if (!(peds_int_2e34e8 % 3u))
                                        goto LABEL_750;
                                } else if (i16 == 9) {
                                    LOW32(value_107) = 60;
                                    LOW8(value_107) = menu_frame_counter / 0x1Eu % 0x3C == 0;
                                } else {
                                    LOW32(value_107) = 0;
                                }
                                if (!is_entity_in_effect_list_2 || (uint8)value_107)
                                    goto LABEL_750;
                            }
                        }
                        pointer_7 = (Vec256 *)((char *)pointer_7 + 16);
                        continue;
                    }
                }
            } else {
                peds_data_2e34d0[i16] = 1;
            }
            if (!value_176) {
                vector_51.m128_u64[0] = value_173;
                LOW32(entity_55) = 0;
                goto LABEL_738;
            }
            LOW32(value_107) = 30;
            if (i16 == 4)
                LOW32(value_107) = 10;
            if (!((menu_frame_counter + 3 * (int)i16) % (uint32)value_107)) {
                LOW32(entity_55) = 0;
                vector_51.m128_u64[0] = value_173;
                goto LABEL_738;
            }
        } else {
            vector_52.m128_i32[0] = nearby_vehicle_handles_3;
            value_174 = 2056 * i16;
            value_175 = value_173;
            for (i17 = 0; i17 < *(int *)(effect_entity_lists + value_174 + 2048); ++i17) {
                apply_toggle_to_entity(i16, (int128 *)(value_173 + effect_entity_lists), 0);
                value_173 += 16LL;
            }
            value_173 = value_175;
            *(uint32 *)(value_174 + effect_entity_lists + 2048) = 0;
            peds_data_2e34d0[i16] = 0;
        LABEL_726:
            nearby_vehicle_handles_3 = vector_52.m128_i32[0];
        }
        value_173 += 2056LL;
    }
    for (i18 = 0; i18 != 8; ++i18) {
        LOW32(value_107) = AT(uint32, ped_order_queue, 1024);
        if (!(uint32)value_107)
            break;
        if (AT(uint32, ped_order_queue, 1032) == 26)
            break;
        value_188 = AT(int, ped_order_queue, 1028);
        if ((int)value_188 >= (int)value_107)
            break;
        LOW32(value_107) = menu_frame_counter;
        if (menu_frame_counter - AT(uint32, ped_order_queue, 1044) < 0)
            break;
        pointer_8 = (int64 *)(16 * value_188 + ped_order_queue);
        entity_27 = get_entity_from_handle(pointer_8);
        current_ped_order_queue_5 = ped_order_queue;
        if (entity_27) {
            LOW32(entity_55) = i18;
            value_189 = AT(uint32, ped_order_queue, 1028);
            value_190 = AT(uint32, ped_order_queue, 1032);
            memset(&vector_46, 0, sizeof(vector_46));
            value_191 = -1;
            if ((uint32)get_player_position((int128 *)&model_hash_7, &wide_24)) {
                if ((uint32)is_entity_vehicle(entity_27) ||
                    (value_191 = 0, (uint32)value_190 <= 0x23) && (value_194 = 0xC00030000LL, _bittest64(&value_194, value_190))) {
                    value_191 = 0;
                    switch ((int)value_190) {
                    case 5:
                    case 6:
                    case 7:
                    case 8:
                    case 9:
                    case 10:
                        value_195 = peds_data_2714cf[value_190 - 5];
                        is_locked_target_entity_2 = 1;
                        if (!is_entity_in_effect_list(1, pointer_8))
                            is_locked_target_entity_2 = is_locked_target_entity(pointer_8);
                        apply_vehicle_action(pointer_8, value_195, is_locked_target_entity_2);
                        *(uint64 *)job_entity_4[0].m256_f32 = *pointer_8;
                        vector_18 = (Vec128)(uint64)pointer_8[1];
                        *(uint128 *)&job_entity_4[0].m256_f32[6] = 1u;
                        *(uint128 *)current_ped_door_value = peds_block_2413e0;
                        vector_47 = v_punpcklqdq((Vec128) * (uint64 *)job_entity_4[0].m256_f32, vector_18);
                        *(uint64 *)&current_ped_door_value[16] = 1;
                        *(Vec128 *)&job_entity_4[0].m256_f32[2] = v_punpcklqdq(vector_18, (Vec128)(value_190 == 8));
                        if (value_190 == 8) {
                            call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_ON, &vector_47, 5u, &vector_46);
                        } else if ((value_190 & 0xFFFFFFFD) != 5) {
                            goto LABEL_781;
                        }
                        call_native_guarded(NATIVE_SET_VEHICLE_UNDRIVEABLE, job_entity_4, 3u, &vector_46);
                        goto LABEL_781;
                    case 11:
                        value_205 = 2;
                        value_206 = NATIVE_RESET_ALL_VEHICLE_DIRT;
                        pointer_9 = (Vec256 *)pointer_8;
                        goto LABEL_842;
                    case 12:
                        value_202 = 1097859072;
                        goto LABEL_829;
                    case 13:
                        launch_entity_upward((int128 *)pointer_8);
                        break;
                    case 14:
                        value_198 = 4;
                        value_200 = NATIVE_SET_VEHICLE_FORWARD_SPEED;
                        goto LABEL_832;
                    case 15:
                        value_202 = 1109393408;
                        goto LABEL_829;
                    case 16:
                        amount_3 = 1.0;
                        value_204 = AT(uint32, ped_order_queue, 1024);
                        if (value_204)
                            amount_3 = (float)value_204;
                        vector_19 = vector_3;
                        vector_19.m128_f32[0] = (float)value_189 * 6.2831855;
                        amount_4 = vector_19.m128_f32[0] / amount_3;
                        vector_20 = vector_19;
                        vector_52.m128_f32[0] = amount_4 + -3.1415925;
                        vector_20.m128_f32[0] = cos_approx(amount_4 + -3.1415925);
                        vector_21 = vector_20;
                        vector_22 = vector_20;
                        vector_22.m128_f32[0] = vector_20.m128_f32[0] * vector_20.m128_f32[0];
                        *(uint128 *)vector_6.m256i_i8 = vector_52.m128_u32[0];
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        vector_21.m128_i32[0] = sqrtf(1.0 - (float)(vector_20.m128_f32[0] * vector_20.m128_f32[0]));
                        vector_23 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_22, (Vec128)0x3F800000u)) & *(uint128 *)&vector_21);
                        vector_21.m128_i32[0] = 0x80000000;
                        vector_21.m128_i32[1] = 0x80000000;
                        vector_21.m128_i32[2] = 0x80000000;
                        vector_21.m128_i32[3] = 0x80000000;
                        *(uint64 *)&vector_24.m256_f32[4] = 0;
                        *(uint64 *)&vector_24.m256_f32[6] = 0;
                        vector_2 = (Vec128)vector_52.m128_u32[0];
                        vector_2.m128_f32[0] = vector_52.m128_f32[0] + 1.5707963;
                        *(Vec128 *)vector_5.m256_f32 = vector_2;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        vector_47 = *(Vec128 *)pointer_8;
                        *(Vec128 *)vector_24.m256_f32 = vector_47;
                        job_entity_4[0] = v256_blendps(vector_24, natives_block_245060, 240);
                        *(uint64 *)job_entity_4[1].m256_f32 = 0;
                        set_entity_position((int128 *)vector_47.m128i_i8, (float)(6.0 * vector_20.m128_f32[0]) + *(float *)&wide_24,
                                            (float)(6.0 * v_blendvps(vector_23, (Vec128)(*(uint128 *)&vector_23 ^ *(uint128 *)&vector_21),
                                                                     v_cmpltss((Vec128)vector_52.m128_u32[0], (Vec128)0))
                                                              .m128_f32[0]) +
                                                *((float *)&wide_24 + 1),
                                            *((float *)&wide_24 + 2) + 0.5, vector_52.m128_f32[0] + 1.5707963);
                        value_205 = 5;
                        value_206 = NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY;
                        goto LABEL_825;
                    case 17:
                        if ((uint32)is_dead_ped_unlisted(entity_27, pointer_8) || !are_vehicle_seats_clear(entity_27))
                            goto LABEL_850;
                        remove_entity_from_world(entity_27);
                        break;
                    case 18:
                        value_191 = 0;
                        vehicle_seat_occupant_2 = get_vehicle_seat_occupant(entity_27, 0, value_192);
                        if (vehicle_seat_occupant_2 == 0x1FFFF)
                            goto LABEL_850;
                        vehicle_seat_occupant_3 = vehicle_seat_occupant_2;
                        ped_7 = get_ped_by_pool_index(vehicle_seat_occupant_2);
                        if (!ped_7)
                            goto LABEL_850;
                        ped_8 = ped_7;
                        if (ped_7 == read_game_global_pointer(GAME_E0DBCB0) || is_entity_type_state_three(ped_8))
                            goto LABEL_850;
                        teleport_beside_vehicle((float *)entity_27, vehicle_seat_occupant_3);
                        break;
                    case 19:
                        if (!get_vehicle_driver_ped(entity_27, &vector_47, value_192, value_193))
                            goto LABEL_850;
                        value_191 = -1;
                        if (!has_free_task_slots())
                            goto LABEL_850;
                        *(Vec128 *)job_entity_4[0].m256_f32 = vector_47;
                        *(uint128 *)&job_entity_4[0].m256_f32[4] = *(uint128 *)model_hash_7.m256_f32;
                        *(uint128 *)job_entity_4[1].m256_f32 = 0u;
                        call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, vector_47.m128i_i64[0],
                                                   vector_47.m128i_i64[1], 1, 0);
                        value_205 = 6;
                        value_206 = NATIVE_TASK_FLEE_PED;
                    LABEL_825:
                        pointer_9 = job_entity_4;
                    LABEL_842:
                        call_native_guarded(value_206, pointer_9, value_205, &vector_46);
                        break;
                    case 20:
                        if (!get_vehicle_driver_ped(entity_27, &vector_47, value_192, value_193))
                            goto LABEL_850;
                        value_191 = -1;
                        if (!has_free_task_slots())
                            goto LABEL_850;
                        *(Vec128 *)job_entity_4[0].m256_f32 = vector_47;
                        *(uint128 *)&job_entity_4[0].m256_f32[4] = *(uint128 *)pointer_8;
                        *(uint64 *)job_entity_4[1].m256_f32 = 1106247680;
                        *(uint128 *)&job_entity_4[1].m256_f32[2] = 0x104083u;
                        call_native_guarded(NATIVE_TASK_VEHICLE_DRIVE_WANDER, job_entity_4, 7u, &vector_46);
                        value_202 = 1086324736;
                    LABEL_829:
                        boost_vehicle_forward(pointer_8, AS(vec_f4, *(double *)&value_202));
                        break;
                    case 21:
                        value_191 = 0;
                        if ((uint32)peds_int_2e34f8 >= 0xC)
                            value_208 = 0;
                        else
                            value_208 = peds_int_2e34f8;
                        closest_paint_token =
                            find_closest_paint_token(0, HIGH16(peds_data_2714e0[value_208]), (uint8)BYTE1(peds_data_2714e0[value_208]),
                                                     (uint8)peds_data_2714e0[value_208]);
                        if (!closest_paint_token)
                            goto LABEL_850;
                        apply_vehicle_recipe_token((int128 *)pointer_8, closest_paint_token, 0, 2);
                    LABEL_846:
                        AT(uint32, ped_order_queue, 1044) = menu_frame_counter + 3;
                        break;
                    case 22:
                    case 23:
                        upgrade_vehicle_mods(pointer_8, (uint32)((uint32)value_190 != 22) + 1);
                        goto LABEL_846;
                    case 24:
                        value_198 = 2;
                        value_200 = NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT;
                        goto LABEL_832;
                    case 25:
                        get_entity_coords_2d(entity_27, (float *)vector_47.m128i_i32);
                        vector_2 = (Vec128)0x42100000u;
                        *(uint128 *)vector_5.m256_f32 = 0x42100000u;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        value_191 = 0;
                        if ((float)((float)((float)(*(float *)vector_47.m128i_i32 - *(float *)&wide_24) *
                                            (float)(*(float *)vector_47.m128i_i32 - *(float *)&wide_24)) +
                                    (float)((float)(*(float *)&vector_47.m128i_i32[1] - *((float *)&wide_24 + 1)) *
                                            (float)(*(float *)&vector_47.m128i_i32[1] - *((float *)&wide_24 + 1)))) >= 36.0) {
                            *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)model_hash_7.m256_f32;
                            job_entity_4[1] = peds_block_2451e0;
                            *(uint64 *)job_entity_4[2].m256_f32 = 1036831949;
                            amount_5 = AT(float, entity_27, 120);
                            *(uint64 *)&job_entity_4[0].m256_f32[4] = vector_47.m128i_i64[0];
                            *(uint64 *)&job_entity_4[0].m256_f32[6] = AS_UINT32(amount_5 + 0.30000001);
                            call_native_guarded(NATIVE_ADD_OWNED_EXPLOSION, job_entity_4, 9u, &vector_46);
                            AT(uint32, ped_order_queue, 1044) = menu_frame_counter + 4;
                        LABEL_781:
                            value_191 = 1;
                        }
                        goto LABEL_850;
                    case 27:
                        value_198 = 4;
                        value_199 = 1;
                        value_200 = NATIVE_STOP_ENTITY_FIRE;
                        tracked_entity_slot_5 = (int128 *)pointer_8;
                        value_201 = 1;
                        goto LABEL_833;
                    case 29:
                        value_191 = -1;
                        if (!has_free_task_slots())
                            goto LABEL_850;
                        value_198 = 3;
                        value_200 = GAME_6D36C40;
                    LABEL_832:
                        tracked_entity_slot_5 = (int128 *)pointer_8;
                        value_199 = 0;
                        value_201 = 0;
                    LABEL_833:
                        call_native_int(value_200, tracked_entity_slot_5, value_198, value_199, value_201, 0);
                        break;
                    case 30:
                    case 31:
                        if (!get_vehicle_driver_ped(entity_27, &vector_47, value_192, value_193))
                            goto LABEL_850;
                        value_191 = -1;
                        if (!has_free_task_slots())
                            goto LABEL_850;
                        *(Vec128 *)job_entity_4[0].m256_f32 = vector_47;
                        *(uint128 *)&job_entity_4[0].m256_f32[4] = *(uint128 *)pointer_8;
                        *(uint128 *)job_entity_4[1].m256_f32 = *(uint128 *)model_hash_7.m256_f32;
                        if ((uint32)value_190 == 30) {
                            *(uint64 *)&job_entity_4[1].m256_f32[4] = 1097859072;
                            *(uint64 *)&job_entity_4[1].m256_f32[6] = 9453847;
                            *(uint64 *)job_entity_4[2].m256_f32 = 1086324736;
                            value_196 = 9;
                            value_197 = NATIVE_TASK_VEHICLE_GO_TO_ENTITY;
                        } else {
                            *(Vec256 *)((char *)&job_entity_4[1] + 16) = peds_block_245480;
                            *(uint128 *)&job_entity_4[2].m256_f32[4] = 0x41A00000u;
                            value_196 = 12;
                            value_197 = GAME_6D3FB50;
                        }
                        call_native_guarded(value_197, job_entity_4, value_196, &vector_46);
                        call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, vector_47.m128i_i64[0],
                                                   vector_47.m128i_i64[1], 1, 0);
                        break;
                    case 34:
                    case 35:
                        atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, entity_27, 80) ^ 0x80000000)),
                                                                 AS(vec_f4, AT(float, entity_27, 84)))) *
                                         57.29578;
                        vector_47.m128i_i32[0] = 0;
                        if (value_190 == 34)
                            atan2_approx_3 = atan2_approx_2 + 90.0;
                        else
                            atan2_approx_3 = atan2_approx_2;
                        if (value_190 == 35)
                            value_207 = 1127481344;
                        else
                            value_207 = 0;
                        *(int64 *)((char *)vector_47.m128i_i64 + 4) = JOIN64(LOW32(atan2_approx_3), value_207);
                        if (value_190 == 35) {
                            vector_52.m128_f32[0] = atan2_approx_2;
                            get_entity_coords_2d(entity_27, (float *)model_hash_6);
                            vector_2 = (Vec128)vector_52.m128_u32[0];
                            vector_2.m128_f32[0] = vector_52.m128_f32[0] / 57.29578;
                            *(Vec128 *)vector_5.m256_f32 = vector_2;
                            *(uint64 *)&vector_5.m256_f32[4] = 0;
                            *(uint64 *)&vector_5.m256_f32[6] = 0;
                            *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)pointer_8;
                            set_entity_position((int128 *)job_entity_4, *(float *)model_hash_6, *((float *)model_hash_6 + 1),
                                                AT(float, entity_27, 120) + 1.5, vector_52.m128_f32[0] / 57.29578);
                        }
                        set_entity_rotation_radians((int128 *)pointer_8, (float *)vector_47.m128i_i32);
                        break;
                    case 37:
                        *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)pointer_8;
                        value_191 = 1;
                        set_entity_velocity((int128 *)pointer_8, 1, 0.0, 0.0, 9.0);
                        vector_25.m128_i32[0] = 1091567616;
                        vector_25.m128_i32[1] = 1091567616;
                        vector_25.m128_i32[2] = 1091567616;
                        vector_25.m128_i32[3] = 1091567616;
                        *(uint128 *)&job_entity_4[0].m256_f32[4] = v_mulps((Vec128)AT(uint64, entity_27, 80), vector_25).m128_u64[0];
                        call_native_guarded(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, job_entity_4, 4u, &vector_46);
                        goto LABEL_850;
                    case 38:
                        *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)pointer_8;
                        if ((uint32)peds_int_2e34fc >= 4)
                            value_203 = 0;
                        else
                            value_203 = peds_int_2e34fc;
                        pointer_9 = job_entity_4;
                        *(uint128 *)&job_entity_4[0].m256_f32[4] = peds_data_2401c8[value_203];
                        *(uint64 *)job_entity_4[1].m256_f32 = 1148846080;
                        value_205 = 5;
                        value_206 = NATIVE_SET_VEHICLE_TYRE_BURST;
                        goto LABEL_842;
                    case 39:
                        for (i19 = 0; i19 != 8; ++i19)
                            call_native_int(GAME_6D9B0C0, (int128 *)pointer_8, 3, i19, 0, 0);
                        break;
                    case 40:
                        value_198 = 2;
                        value_200 = GAME_6D94AE0;
                        goto LABEL_832;
                    case 41:
                        for (i20 = 0; i20 != 8; ++i20)
                            call_native_int(GAME_6D921C0, (int128 *)pointer_8, 3, i20, 0, 0);
                        break;
                    default:
                        goto LABEL_850;
                    }
                    value_191 = 1;
                }
            }
        LABEL_850:
            current_ped_order_queue_5 = ped_order_queue;
            i18 = entity_55;
        } else {
            value_191 = 0;
        }
        vector_26.m128i_i32[1] = 1;
        vector_26.m128i_i32[2] = 1;
        vector_26.m128i_i32[3] = 1;
        LOW32(value_107) = AT(uint32, current_ped_order_queue_5, 1024);
        vector_1 = (Vec128)v_pshufb((Vec128)value_191, (Vec128)peds_block_240c50);
        *(Vec128 *)vector_4.m256i_i8 = vector_1;
        vector_4.m256i_i64[2] = 0;
        vector_4.m256i_i64[3] = 0;
        value_209 = AT(uint32, current_ped_order_queue_5, 1028) + 1;
        AT(uint32, current_ped_order_queue_5, 1028) = value_209;
        vector_26.m128i_i32[0] = value_191;
        value_210 = v_psubd((Vec128)AT(uint64, current_ped_order_queue_5, 1036), v_pcmpgtd(vector_26, (Vec128)vector_1)).m128i_u64[0];
        AT(uint64, current_ped_order_queue_5, 1036) = value_210;
        if (value_209 >= (int)value_107) {
            write_log_line("vi: action %d on %d of %d cars", AT(uint32, current_ped_order_queue_5, 1032), value_210, value_107);
            if (AT(uint32, ped_order_queue, 1036)) {
                play_ui_sound(3);
            } else {
                text_28 = translate_text("It worked on none of the cars");
                show_refusal_message(text_28);
            }
            AT(uint32, ped_order_queue, 1024) = 0;
            ++game_native_call_count;
        }
    }
    if (is_menu_open) {
        LOW8(value_107) = 1;
        if (menu_page_number != 233)
            LOW8(value_107) = menu_page_number == 234;
    } else {
        LOW32(value_107) = 0;
    }
    player_position_2 = value_107;
    if (nearby_vehicle_filter) {
        value_211 = peds_int_2e3334 | is_passenger_ride_active | peds_int_2e332c | peds_int_2e3328 | peds_int_2e3324 | peds_int_2e3320 |
                    peds_int_2e331c | peds_int_2e3318 | peds_int_2e3314 | peds_int_2e3310 | peds_int_2e330c | peds_int_2e3308 |
                    peds_int_2e3304 | peds_int_2e3300 | ped_toggle_choice | peds_int_2e32f8 | is_driving_ped_vehicle | peds_int_2e32f0 |
                    peds_int_2e32ec | peds_int_2e32e8;
        LOW8(value_211) = value_211 != 0;
        value_405 = value_211;
    } else {
        value_405 = 0;
    }
    if ((uint32)get_player_position((int128 *)&vector_46, &model_hash_7)) {
        current_effect_entity_lists = effect_entity_lists;
        value_212 = 0;
        value_213 = 0;
        tracked_entity_slot_6 = (int64 *)(effect_entity_lists + 22616);
        while (value_212 < AT(int, current_effect_entity_lists, 24664)) {
            squared_rainbow_color =
                get_squared_rainbow_color((uint32)(value_213 + (menu_frame_counter << ((is_frame_rate_high == 0) + 1))));
            mark_vehicle_custom_record(tracked_entity_slot_6, squared_rainbow_color);
            ++value_212;
            tracked_entity_slot_6 += 2;
            value_213 += 128;
        }
        value_406 = peds_int_2e3318;
        if (peds_int_2e3318 > 0) {
            value_214 = 0;
            entity_54 = &data_272720[3 * value_406];
            pointer_18 = (int128 *)(entity_54 - 3);
            while (value_214 < AT(int, current_effect_entity_lists, 26720)) {
                entity_28 = get_entity_from_handle((uint64 *)(current_effect_entity_lists + 16 * value_214 + 24672));
                entity_29 = entity_28;
                if (entity_28)
                    value_215 = AT(uint64, entity_28, 32);
                else
                    value_215 = 0;
                if ((uint32)is_valid_pointer(value_215)) {
                    vector_52.m128_u64[0] = value_215;
                    value_408 = value_214;
                    if ((uint32)value_406 < 0xA) {
                        pointer_10 = pointer_18;
                        value_216 = *((uint16 *)entity_54 - 1);
                    } else {
                        pointer_10 = model_hash_6;
                        convert_hue_to_rgb(((uint32)value_214 << 7) + 4 * menu_frame_counter, (char *)model_hash_6);
                        value_216 = *(uint16 *)((char *)model_hash_6 + 1);
                    }
                    vector_48 = (Vec128)value_216;
                    value_217 = *(uint8 *)pointer_10;
                    get_entity_coords_2d(entity_29, (float *)&wide_24);
                    value_218 = 0;
                    LOW32(entity_55) = AT(uint32, entity_29, 120);
                    wide_13 = 0x3F666666u;
                    *(float *)&wide_13 = 0.89999998 * *(float *)(vector_52.m128_u64[0] + 64);
                    vector_27 = (Vec128)0x3F4CCCCDu;
                    vector_27.m128_f32[0] = 0.80000001 * *(float *)(vector_52.m128_u64[0] + 68);
                    amount_6 = *(float *)(vector_52.m128_u64[0] + 56) + 0.1;
                    wide_22 = wide_13;
                    vector_52 = vector_27;
                    vector_51.m128_f32[0] = amount_6;
                    LOW32(wide_14) = 0x80000000;
                    DWORD1(wide_14) = 0x80000000;
                    DWORD2(wide_14) = 0x80000000;
                    HIGH32(wide_14) = 0x80000000;
                    vector_50 = (Vec128)(wide_13 ^ wide_14);
                    wide_23 = *(uint128 *)&vector_27 ^ wide_14;
                    vector_49 = (Vec128)(uint64)wide_24;
                    vector_48 = v_pmovzxbq((Vec128)vector_48.m128i_u16[0]);
                    while (value_218 != 4) {
                        value_219 = vector_50.m128_i32[0];
                        if (value_218)
                            value_219 = wide_22;
                        vector_28.m128_i32[0] = vector_52.m128_i32[0];
                        if (value_218 != 3)
                            vector_28.m128_i32[0] = wide_23;
                        if (value_218 < 2)
                            vector_28.m128_i32[0] = 0;
                        else
                            *(float *)&value_219 = 0.0;
                        vector_29.m128_i32[0] = value_219;
                        vector_29.m128_i32[1] = value_219;
                        vector_29.m128_i32[2] = value_219;
                        vector_29.m128_i32[3] = value_219;
                        vector_2 = v_fmadd213ps((Vec128)AT(uint64, entity_29, 64), vector_29, vector_49);
                        *(Vec128 *)vector_5.m256_f32 = vector_2;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        vector_28.m128_i32[1] = vector_28.m128_i32[0];
                        vector_28.m128_i32[2] = vector_28.m128_i32[0];
                        vector_28.m128_i32[3] = vector_28.m128_i32[0];
                        *(float *)&value_220 =
                            (float)((float)(vector_28.m128_f32[0] * AT(float, entity_29, 88)) +
                                    (float)((float)(*(float *)&value_219 * AT(float, entity_29, 72)) + *(float *)&entity_55)) +
                            vector_51.m128_f32[0];
                        *(uint64 *)job_entity_4[0].m256_f32 =
                            v_fmadd213ps(vector_28, (Vec128)AT(uint64, entity_29, 80), vector_2).m128_u64[0];
                        *(uint64 *)&job_entity_4[0].m256_f32[2] = value_220;
                        *(uint64 *)&job_entity_4[0].m256_f32[4] = value_217;
                        *(Vec128 *)&job_entity_4[0].m256_f32[6] = vector_48;
                        *(uint64 *)&job_entity_4[1].m256_f32[2] = 1080033280;
                        *(uint64 *)&job_entity_4[1].m256_f32[4] = 1086324736;
                        call_native_guarded(NATIVE_DRAW_LIGHT_WITH_RANGE, job_entity_4, 7u, &vector_47);
                        ++value_218;
                    }
                    value_214 = value_408;
                }
                current_effect_entity_lists = effect_entity_lists;
                ++value_214;
            }
        }
        value_221 = 28784;
        for (i21 = 0; !(menu_frame_counter % 5u) && i21 < AT(int, effect_entity_lists, 30832); ++i21) {
            *(uint128 *)job_entity_4[0].m256_f32 = AT(uint128, effect_entity_lists, value_221);
            *(uint128 *)&job_entity_4[0].m256_f32[4] = 0u;
            entity_30 = get_entity_from_handle((uint64 *)(effect_entity_lists + value_221));
            if ((uint32)is_entity_vehicle(entity_30)) {
                *(uint128 *)&job_entity_4[0].m256_f32[4] = peds_block_241cc0;
                call_native_guarded(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, job_entity_4, 4u, &vector_47);
            }
            value_221 += 16;
        }
        vector_1 = (Vec128)LOW32(model_hash_7.m256_f32[2]);
        *(uint128 *)vector_4.m256i_i8 = LOW32(model_hash_7.m256_f32[2]);
        vector_4.m256i_i64[2] = 0;
        vector_4.m256i_i64[3] = 0;
        value_222 = 30840;
        value_223 = 0;
        vector_52.m128_i32[0] = LOW32(model_hash_7.m256_f32[1]);
        *(float *)&entity_55 = model_hash_7.m256_f32[0];
        vector_51.m128_i32[0] = LOW32(model_hash_7.m256_f32[2]);
        while (!(menu_frame_counter % 3u) && value_223 < AT(int, effect_entity_lists, 32888)) {
            entity_31 = get_entity_from_handle((uint64 *)(value_222 + effect_entity_lists));
            if (entity_31) {
                entity_32 = entity_31;
                if ((uint32)is_entity_vehicle(entity_31)) {
                    get_entity_coords_2d(entity_32, job_entity_4[0].m256_f32);
                    vector_1 = (Vec128)vector_52.m128_u32[0];
                    vector_1.m128_f32[0] = vector_52.m128_f32[0] - job_entity_4[0].m256_f32[1];
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    amount_7 = *(float *)&entity_55 - job_entity_4[0].m256_f32[0];
                    amount_8 = vector_51.m128_f32[0] - AT(float, entity_32, 120);
                    vector_2 = vector_1;
                    amount_9 = sqrtf((float)(amount_8 * amount_8) +
                                     (float)((float)(amount_7 * amount_7) + (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0])));
                    vector_2.m128_f32[0] = amount_9;
                    *(Vec128 *)vector_5.m256_f32 = vector_2;
                    *(uint64 *)&vector_5.m256_f32[4] = 0;
                    *(uint64 *)&vector_5.m256_f32[6] = 0;
                    if (amount_9 > 8.0) {
                        *(uint128 *)vector_6.m256i_i8 = 0x41600000u;
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] / amount_9) * 14.0;
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        set_entity_velocity((int128 *)(value_222 + effect_entity_lists), 1, (float)(amount_7 / amount_9) * 14.0,
                                            vector_1.m128_f32[0], (float)(14.0 * (float)(amount_8 / amount_9)) + 1.0);
                    }
                }
            }
            ++value_223;
            value_222 += 16;
        }
    }
    value_224 = value_405 | player_position_2;
    if (ped_health_setting == peds_int_2e3338) {
        if ((value_224 & 1) != 0 && (menu_frame_counter & 0x3F) == 0) {
            value_225 = 1;
            goto LABEL_909;
        }
    } else {
        value_225 = value_224 & 1;
    LABEL_909:
        peds_int_2e3338 = ped_health_setting;
        is_first_ped_list_dirty |= value_225;
    }
    *(uint128 *)&vector_46.m256_f32[4] = 0u;
    memset(&model_hash_7, 0, sizeof(model_hash_7));
    if (!is_first_ped_list_dirty || !(uint32)get_player_position(&wide_24, model_hash_6))
        goto LABEL_961;
    game_global_pointer_5 = read_game_global_pointer(GAME_DC27180);
    *(uint64 *)&entity_55 = game_global_pointer_5;
    if (game_global_pointer_5 && AT(uint64, game_global_pointer_5, 32)) {
        value_226 = AT(uint32, game_global_pointer_5, 12);
        vector_52.m128_u64[0] = AT(uint64, game_global_pointer_5, 32);
    } else {
        vector_52.m128_u64[0] = 0;
        value_226 = 0;
    }
    get_ped_vehicle(&wide_24, &vector_46);
    value_227 = 0;
    call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &model_hash_7);
    entity_33 = get_entity_from_handle(&vector_46);
    entity_34 = entity_33;
    if (ped_health_setting <= 999) {
        if (ped_health_setting < 10)
            amount_10 = 6400.0;
        else
            amount_10 = (float)ped_health_setting * (float)ped_health_setting;
    } else {
        amount_10 = 9.9999998e17;
    }
    entity_35 = entity_55;
    value_228 = vector_52.m128_u64[0];
    value_229 = 0;
    vector_50.m128_f32[0] = amount_10;
    vector_51.m128_u64[0] = entity_33;
    vector_49.m128_i32[0] = model_hash_6[0];
    vector_1 = (Vec128)DWORD2(model_hash_6[0]);
    *(uint128 *)vector_4.m256i_i8 = DWORD2(model_hash_6[0]);
    vector_4.m256i_i64[2] = 0;
    vector_4.m256i_i64[3] = 0;
    LOW32(wide_22) = DWORD2(model_hash_6[0]);
    vector_48.m128i_i32[0] = DWORD1(model_hash_6[0]);
    while (2) {
        if (value_226 <= 0x1000 && value_229 < value_226) {
            if ((~*(uint32 *)(value_228 + 4 * value_229) & 0x1FFFF) != 0 || !*(uint64 *)entity_35 ||
                (value_230 = value_229 * AT(uint32, entity_35, 8) + *(uint64 *)entity_35, value_230 == entity_34) ||
                AT(uint8, value_230, 48) != 2) {
            LABEL_931:
                value_231 = value_227;
            } else {
                if (!(uint32)is_valid_pointer(AT(uint64, value_230, 56)) ||
                    (get_entity_coords_2d(value_230, vector_45.m256_f32), vector_1 = (Vec128)LOW32(vector_45.m256_f32[0]),
                     vector_1.m128_f32[0] = vector_45.m256_f32[0] - vector_49.m128_f32[0], *(Vec128 *)vector_4.m256i_i8 = vector_1,
                     vector_4.m256i_i64[2] = 0, vector_4.m256i_i64[3] = 0,
                     amount_11 = (float)((float)(AT(float, value_230, 120) - *(float *)&wide_22) *
                                         (float)(AT(float, value_230, 120) - *(float *)&wide_22)) +
                                 (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                         (float)((float)(vector_45.m256_f32[1] - *(float *)vector_48.m128i_i32) *
                                                 (float)(vector_45.m256_f32[1] - *(float *)vector_48.m128i_i32))),
                     amount_11 > vector_50.m128_f32[0])) {
                    entity_35 = entity_55;
                    value_228 = vector_52.m128_u64[0];
                    entity_34 = vector_51.m128_u64[0];
                    goto LABEL_931;
                }
                entity_35 = entity_55;
                value_228 = vector_52.m128_u64[0];
                entity_34 = vector_51.m128_u64[0];
                if (value_227 != 64 || (value_231 = 64, amount_11 < amount_28)) {
                    value_232 = 63;
                    if (value_227 < 64)
                        value_232 = value_227;
                    value_231 = value_227 + (value_227 < 64);
                    value_233 = value_232;
                    value_234 = value_232;
                    for (i22 = (int64)value_232 << 32;; i22 -= 0x100000000LL) {
                        value_183 = value_234-- == 0;
                        if (value_183)
                            break;
                        vector_1 = (Vec128)vector_47.m128i_u32[value_234];
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        if (vector_1.m128_f32[0] <= amount_11)
                            break;
                        value_235 = *(uint64 *)&job_entity_4[0].m256_f32[2 * value_234];
                        vector_47.m128i_i32[value_233] = vector_1.m128_i32[0];
                        *(uint64 *)&job_entity_4[0].m256_f32[2 * value_233] = value_235;
                        value_233 = value_234;
                    }
                    *(float *)((char *)vector_47.m128i_i32 + (i22 >> 30)) = amount_11;
                    *(uint64 *)((char *)job_entity_4[0].m256_f32 + (i22 >> 29)) = value_230;
                }
            }
            ++value_229;
            value_227 = value_231;
            continue;
        }
        break;
    }
    value_236 = 0;
    vector_50.m128_u64[0] = value_227 & (uint32) ~(value_227 >> 31);
    for (i23 = 0; i23 != vector_50.m128_u64[0]; i23 = entity_36 + 1) {
        *(uint64 *)&entity_55 = i23;
        value_237 = *(uint64 *)&job_entity_4[0].m256_f32[2 * i23];
        value_238 = 24LL * (int)value_236;
        get_entity_script_handle(value_237, value_238 + nearby_vehicle_list);
        current_nearby_vehicle_list_2 = nearby_vehicle_list;
        if (AT(uint128, nearby_vehicle_list, value_238) == 0) {
            entity_36 = entity_55;
        } else {
            vector_52.m128_u64[0] = value_236;
            value_239 = AT(uint64, value_237, 32);
            if ((uint32)is_valid_pointer(value_239))
                value_240 = AT(uint64, value_239, 96);
            else
                value_240 = 0;
            value_241 = value_238 + current_nearby_vehicle_list_2;
            pointer_11 = data_2668f0;
            value_242 = 0;
            value_243 = -1;
            while (value_240 && value_242 <= 0x146 && value_243 < 0) {
                value_243 = -1;
                if (*pointer_11 == value_240)
                    value_243 = value_242;
                ++value_242;
                pointer_11 += 2;
            }
            vector_51.m128_u64[0] = value_238;
            entity_37 = value_237;
            entity_36 = entity_55;
            AT(uint16, value_241, 16) = value_243;
            AT(uint16, value_241, 18) = (int)sqrtf(*(float *)&vector_47.m128i_i32[entity_36]);
            vehicle_seat_occupant_4 = get_vehicle_seat_occupant(entity_37, 0, value_242);
            current_nearby_vehicle_list_3 = nearby_vehicle_list;
            value_244 = vector_51.m128_u64[0];
            *(uint8 *)(nearby_vehicle_list + vector_51.m128_u64[0] + 20) = vehicle_seat_occupant_4 != 0x1FFFF;
            *(uint8 *)(current_nearby_vehicle_list_3 + value_244 + 21) = is_entity_type_state_three(entity_37);
            is_entity_vehicle_2 = is_entity_vehicle(entity_37);
            value_236 = (uint32)(vector_52.m128_i32[0] + 1);
            *(uint8 *)(nearby_vehicle_list + value_244 + 22) = is_entity_vehicle_2 ^ 1;
        }
    }
    if ((uint32)value_236 != picked_vehicle_count)
        write_log_line("vi: %d nearby vehicles in %d m", value_236, ped_health_setting);
    int_2e35e0 = value_236;
    picked_vehicle_count = value_236;
    is_first_ped_list_dirty = 0;
    ++game_native_call_count;
LABEL_961:
    if (has_object_list_changed) {
        has_object_list_changed = 0;
        is_second_ped_list_dirty = 1;
    }
    current_chosen_ped_style_index = (uint32)chosen_ped_style_index;
    if (chosen_ped_style_index) {
        chosen_ped_style_index = 0;
        if ((uint32)current_chosen_ped_style_index == 1279) {
            listed_object_count = 0;
            ++game_native_call_count;
            goto LABEL_986;
        }
        if ((int)current_chosen_ped_style_index < 1280 || (int)current_chosen_ped_style_index >= listed_saved_object_count + 1280) {
            if ((current_chosen_ped_style_index & 0xFFFFFFC0) == 0x400) {
                listed_object_handles_2 = get_listed_object_handles(job_entity_4);
                value_247 = peds_int_2e3654;
                if (current_chosen_ped_style_index == 1038 && peds_int_2e3654 != 0) {
                    value_248 = 0;
                    for (i24 = 0; i24 < value_247; ++i24) {
                        if (get_entity_from_handle((uint64 *)(value_248 + targeted_ped_handles))) {
                            call_native_int(NATIVE_DETACH_ENTITY, (int128 *)(value_248 + targeted_ped_handles), 4, 1, 1, 0);
                            call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)(value_248 + targeted_ped_handles), 5, 1, 1, 0);
                            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)(value_248 + targeted_ped_handles), 3, 0, 0, 0);
                        }
                        value_247 = peds_int_2e3654;
                        value_248 += 16;
                    }
                    write_log_line("oi: dropped %d carried objects", value_247);
                    peds_int_2e3654 = 0;
                    is_second_ped_list_dirty = 1;
                } else if (current_chosen_ped_style_index == 1043) {
                    vector_47.m128i_i64[0] = (int64)&ped_door_keys;
                    vector_47.m128i_i64[1] = 32;
                    *(uint64 *)current_ped_door_value = ped_door_value;
                    *(uint64 *)&current_ped_door_value[8] = &ped_door_values;
                    release_deleted_entity_states();
                } else {
                    if ((uint32)current_chosen_ped_style_index != 1051) {
                        if (listed_object_handles_2) {
                            current_object_scan_result_buffer_2 = object_scan_result_buffer;
                            copy_memory((void *)object_scan_result_buffer, job_entity_4, 0x400u);
                            AT(uint32, current_object_scan_result_buffer_2, 1024) = listed_object_handles_2;
                            AT(Vec128, current_object_scan_result_buffer_2, 1028) =
                                v_pshufb((Vec128)(uint32)(current_chosen_ped_style_index - 1024), (Vec128)peds_block_240c50);
                            AT(uint32, current_object_scan_result_buffer_2, 1044) = menu_frame_counter;
                        } else {
                            text_33 = "No objects nearby";
                            if (!nearby_object_filter)
                                text_33 = "Select objects first (Square on an object)";
                            text_34 = translate_text(text_33);
                            set_game_text_translated(text_34);
                            show_refusal_message(text_34);
                        }
                        goto LABEL_986;
                    }
                    draw_queued_marker_lines();
                }
                goto LABEL_985;
            }
        } else {
            current_listed_object_records = listed_object_records;
            value_245 = 40 * current_chosen_ped_style_index;
            listed_object_index = find_listed_object_index((uint64 *)(listed_object_records + value_245 - 51200));
            if (listed_object_index >= 0) {
                value_246 = listed_object_count - 1LL;
                *(uint128 *)(listed_object_handles + 16LL * (uint32)listed_object_index) =
                    *(uint128 *)(listed_object_handles + 16 * value_246);
                goto LABEL_983;
            }
            if (listed_object_count <= 63) {
                value_249 = value_245 + current_listed_object_records;
                current_listed_object_handles = listed_object_handles;
                LOW32(value_246) = listed_object_count + 1;
                value_250 = 16LL * listed_object_count;
                AT(uint64, listed_object_handles, value_250) = *(uint64 *)(value_249 - 51200);
                *(uint64 *)(current_listed_object_handles + value_250 + 8) = *(uint64 *)(value_249 - 51192);
            LABEL_983:
                listed_object_count = value_246;
            }
            ++game_native_call_count;
        LABEL_985:
            play_ui_sound(3);
        }
    }
LABEL_986:
    for (i25 = 0; i25 <= 63 && i25 < listed_object_count; ++i25) {
        value_251 = 16LL * i25;
        if (!get_entity_from_handle((uint64 *)(value_251 + listed_object_handles))) {
            current_listed_object_handles_2 = listed_object_handles;
            --i25;
            AT(uint64, listed_object_handles, value_251) = *(uint64 *)(listed_object_handles + 16LL * listed_object_count - 16);
            *(uint64 *)(current_listed_object_handles_2 + value_251 + 8) =
                *(uint64 *)(current_listed_object_handles_2 + 16LL * listed_object_count-- - 8);
        }
    }
    vector_50.m128_i32[0] = -1;
    value_252 = 0;
    entity_38 = 0;
    vector_52.m128_u64[0] = 8;
    while (entity_38 != 13) {
        if (**((uint32 **)&peds_pointer_224540 + entity_38) && !integrity_block_frame) {
            value_143 = ped_slot_flags[entity_38] == 0;
            ped_slot_flags[entity_38] = 1;
            if (value_143 || !((menu_frame_counter + 3 * (int)entity_38) % 0x1Eu)) {
                value_255 = 2056 * entity_38;
                vector_49.m128_u64[0] = value_252;
                for (i26 = 0; i26 < *(uint32 *)(ped_group_lists + value_255 + 2048); ++i26) {
                    value_256 = 16LL * i26;
                    if (!get_entity_from_handle((uint64 *)(value_256 + value_255 + ped_group_lists))) {
                        --i26;
                        value_257 = *(int *)(ped_group_lists + value_255 + 2048);
                        value_258 = ped_group_lists + value_255;
                        AT(uint32, value_258, 2048) = value_257 - 1;
                        AT(uint128, value_256, value_258) = *(uint128 *)(16 * value_257 + value_258 - 16);
                    }
                }
                listed_object_handles_3 = vector_50.m128_i32[0];
                if (vector_50.m128_i32[0] < 0)
                    listed_object_handles_3 = get_listed_object_handles(job_entity_4);
                value_259 = 0;
                vector_50.m128_i32[0] = listed_object_handles_3;
                *(uint64 *)&entity_55 = entity_38;
                vector_51.m128_u64[0] = 2056 * entity_38;
                value_260 = listed_object_handles_3 & (uint32) ~(listed_object_handles_3 >> 31);
                while (value_259 != value_260) {
                    value_261 = 0;
                    pointer_12 = (uint64 *)&job_entity_4[0].m256_f32[4 * value_259];
                    value_262 = *(uint32 *)(ped_group_lists + value_255 + 2048);
                    value_263 = vector_52.m128_u64[0] + ped_group_lists;
                    value_264 = 16LL * (value_262 & (uint32) ~(value_262 >> 31));
                    while (1) {
                        if (value_264 == value_261) {
                            if (value_262 > 127)
                                goto LABEL_1025;
                            goto LABEL_1022;
                        }
                        if (*(uint64 *)(value_263 + value_261 - 8) == *pointer_12 && AT(uint64, value_263, value_261) == pointer_12[1])
                            break;
                        value_261 += 16;
                    }
                    if ((entity_55 & 0xB) != 0)
                        goto LABEL_1025;
                LABEL_1022:
                    value_265 = value_260;
                    apply_toggle_to_object_2 = apply_toggle_to_object(entity_55, &job_entity_4[0].m256_f32[4 * value_259], 1u);
                    value_260 = value_265;
                    value_255 = vector_51.m128_u64[0];
                    if (value_264 == value_261 && apply_toggle_to_object_2) {
                        value_266 = *(int *)(ped_group_lists + vector_51.m128_u64[0] + 2048);
                        value_267 = ped_group_lists + vector_51.m128_u64[0];
                        value_268 = value_266 + 1;
                        value_266 *= 16;
                        AT(uint64, value_266, value_267) = *pointer_12;
                        value_269 = pointer_12[1];
                        AT(uint32, value_267, 2048) = value_268;
                        *(uint64 *)(value_266 + value_267 + 8) = value_269;
                    }
                LABEL_1025:
                    entity_38 = entity_55;
                    ++value_259;
                }
                value_252 = vector_49.m128_u64[0];
            }
        } else {
            value_253 = 2056 * entity_38;
            value_254 = value_252;
            for (i27 = 0; i27 < *(int *)(ped_group_lists + value_253 + 2048); ++i27) {
                if (get_entity_from_handle((uint64 *)(value_252 + ped_group_lists)))
                    apply_toggle_to_object(entity_38, (uint128 *)(value_252 + ped_group_lists), 0);
                value_252 += 16LL;
            }
            value_252 = value_254;
            *(uint32 *)(value_253 + ped_group_lists + 2048) = 0;
            ped_slot_flags[entity_38] = 0;
        }
        ++entity_38;
        vector_52.m128_u64[0] += 2056LL;
        value_252 += 2056LL;
    }
    if ((uint32)get_player_position((int128 *)&model_hash_7, &wide_24)) {
        value_270 = peds_int_2e36a8;
        value_271 = 0;
        while ((menu_frame_counter & 3) == 0 && value_271 < value_270) {
            value_272 = ((value_271 << 7) + 4 * menu_frame_counter) % 0x600u;
            value_273 = (uint8)value_272;
            value_274 = value_272 >> 8;
            pointer_13 = (Vec128 *)(ped_order_list + 16LL * value_271);
            vector_47 = *pointer_13;
            value_275 = 255;
            switch (value_272 >> 8) {
            case 0u:
            case 5u:
                break;
            case 1u:
                value_275 = (uint8)value_272 ^ 0xFF;
                break;
            case 4u:
                value_275 = (uint8)value_272;
                break;
            default:
                value_275 = 0;
                break;
            }
            value_276 = 0;
            value_277 = (uint8)value_272;
            if (value_274 - 1 < 2)
                value_277 = 255;
            value_278 = (uint8)value_272 ^ 0xFFu;
            if (value_274 == 3)
                value_276 = (uint32)value_278;
            if (value_272 < 0x300)
                value_276 = value_277;
            if (value_274 - 3 < 2)
                value_273 = 255;
            if (value_274 != 5)
                value_278 = 0;
            *(uint64 *)current_ped_door_value = value_275;
            *(uint64 *)&current_ped_door_value[8] = value_276;
            if (value_274 - 2 < 3)
                value_278 = value_273;
            *(uint64 *)&current_ped_door_value[16] = value_278;
            if (get_entity_from_handle(pointer_13)) {
                call_native_guarded(GAME_6B83D80, &vector_47, 5u, &vector_46);
                value_270 = peds_int_2e36a8;
                ++value_271;
            } else {
                value_270 = peds_int_2e36a8 - 1;
                value_279 = 16LL * peds_int_2e36a8--;
                *(uint128 *)(ped_order_list + 16LL * value_271) = *(uint128 *)(ped_order_list + value_279 - 16);
            }
        }
        value_280 = 12336;
        for (i28 = 0; i28 < AT(int, ped_group_lists, 14384); ++i28) {
            vector_47 = AT(Vec128, ped_group_lists, value_280);
            *(uint128 *)current_ped_door_value = 0u;
            if (get_entity_from_handle((uint64 *)(ped_group_lists + value_280))) {
                *(uint128 *)current_ped_door_value = peds_block_2420c0;
                call_native_guarded(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &vector_47, 4u, &vector_46);
            }
            value_280 += 16;
        }
        vector_51.m128_i32[0] = DWORD1(wide_24);
        vector_52.m128_i32[0] = wide_24;
        vector_50.m128_f32[0] = *((float *)&wide_24 + 2) + 0.5;
        value_281 = 7;
        *(uint64 *)&entity_55 = 0;
        while (2) {
            if (value_281 <= 9) {
                value_282 = 14392;
                value_283 = 0;
            LABEL_1058:
                if (menu_frame_counter % 3u || value_283 >= *(int *)(ped_group_lists + 2056 * value_281 + 2048)) {
                    *(uint64 *)&entity_55 = entity_55 + 4112;
                    value_281 += 2LL;
                    continue;
                }
                entity_39 = get_entity_from_handle((uint64 *)(value_282 + entity_55 + ped_group_lists));
                if (entity_39) {
                    entity_40 = entity_39;
                    get_entity_coords_2d(entity_39, (float *)vector_47.m128i_i32);
                    vector_1 = (Vec128)vector_51.m128_u32[0];
                    wide_15 = vector_52.m128_u32[0];
                    vector_1.m128_f32[0] = vector_51.m128_f32[0] - *(float *)&vector_47.m128i_i32[1];
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    *(float *)&wide_15 = vector_52.m128_f32[0] - *(float *)vector_47.m128i_i32;
                    amount_12 = vector_50.m128_f32[0] - AT(float, entity_40, 120);
                    vector_2 = vector_1;
                    vector_2.m128_f32[0] =
                        sqrtf((float)(*(float *)&wide_15 * *(float *)&wide_15) + (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0])) +
                        0.0099999998;
                    *(Vec128 *)vector_5.m256_f32 = vector_2;
                    *(uint64 *)&vector_5.m256_f32[4] = 0;
                    *(uint64 *)&vector_5.m256_f32[6] = 0;
                    if (value_281 == 7 && vector_2.m128_f32[0] > 3.0) {
                        amount_13 = *(float *)&wide_15 / vector_2.m128_f32[0];
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] / vector_2.m128_f32[0];
                        vector_2 = (Vec128)0x3F800000u;
                        *(uint128 *)vector_5.m256_f32 = 0x3F800000u;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        *(uint128 *)vector_6.m256i_i8 = 0x41400000u;
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        amount_14 = (float)(amount_12 * 2.0) + 1.0;
                        pointer_14 = (int128 *)(value_282 + ped_group_lists);
                        amount_15 = amount_13 * 12.0;
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] * 12.0;
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        goto LABEL_1066;
                    }
                    if (value_281 == 9) {
                        wide_16 = wide_15;
                        *(float *)&wide_16 = *(float *)&wide_15 / vector_2.m128_f32[0];
                        *(uint128 *)vector_6.m256i_i8 = wide_16;
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        vector_30 = vector_2;
                        vector_30.m128_f32[0] = vector_2.m128_f32[0] + -4.0;
                        *(Vec128 *)vector_7.m256i_i8 = vector_30;
                        vector_7.m256i_i64[2] = 0;
                        vector_7.m256i_i64[3] = 0;
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] / vector_2.m128_f32[0];
                        vector_2 = (Vec128)0x41000000u;
                        *(uint128 *)vector_5.m256_f32 = 0x41000000u;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        amount_14 = amount_12 * 3.0;
                        pointer_14 = (int128 *)(ped_group_lists + value_282 + 4112);
                        amount_15 = (float)((float)(*(float *)&wide_16 * vector_30.m128_f32[0]) +
                                            (float)(*(float *)&wide_16 * vector_30.m128_f32[0])) -
                                    (float)(vector_1.m128_f32[0] * 8.0);
                        vector_1.m128_f32[0] =
                            (float)(8.0 * *(float *)&wide_16) + (float)((float)(vector_1.m128_f32[0] * vector_30.m128_f32[0]) +
                                                                        (float)(vector_1.m128_f32[0] * vector_30.m128_f32[0]));
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                    LABEL_1066:
                        set_entity_velocity(pointer_14, 1, amount_15, vector_1.m128_f32[0], amount_14);
                    }
                }
                ++value_283;
                value_282 += 16;
                goto LABEL_1058;
            }
            break;
        }
        if ((uint32)(selected_ped_outfit_number - 1) <= 8) {
            value_284 = 16448;
            value_285 = 0;
            pointer_15 = &data_272720[3 * selected_ped_outfit_number];
            while (value_285 < AT(int, ped_group_lists, 18496)) {
                entity_41 = get_entity_from_handle((uint64 *)(value_284 + ped_group_lists));
                if (entity_41) {
                    entity_42 = entity_41;
                    get_entity_coords_2d(entity_41, (float *)model_hash_6);
                    value_286 = *(pointer_15 - 1);
                    *(float *)&value_287 = AT(float, entity_42, 120) + 0.5;
                    vector_47.m128i_i64[0] = *(uint64 *)&model_hash_6[0];
                    vector_1 = (Vec128)v_pmovzxbq((Vec128) * (uint16 *)(pointer_15 - 3));
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    vector_47.m128i_i64[1] = value_287;
                    *(Vec128 *)current_ped_door_value = vector_1;
                    *(uint64 *)&current_ped_door_value[16] = value_286;
                    *(uint64 *)&current_ped_door_value[24] = 1082130432;
                    *(uint64 *)&current_ped_door_value[32] = 1090519040;
                    call_native_guarded(NATIVE_DRAW_LIGHT_WITH_RANGE, &vector_47, 7u, &vector_46);
                }
                ++value_285;
                value_284 += 16;
            }
        }
    }
    for (i29 = 0; i29 != 8; ++i29) {
        value_288 = AT(uint32, object_scan_result_buffer, 1024);
        if (!value_288)
            break;
        value_289 = AT(int, object_scan_result_buffer, 1028);
        if ((int)value_289 >= value_288 || menu_frame_counter - AT(uint32, object_scan_result_buffer, 1044) < 0)
            break;
        tracked_entity_slot_7 = (int128 *)(16 * value_289 + object_scan_result_buffer);
        entity_43 = get_entity_from_handle(tracked_entity_slot_7);
        current_object_scan_result_buffer = (uint32 *)object_scan_result_buffer;
        if (entity_43) {
            value_290 = AT(uint32, object_scan_result_buffer, 1028);
            value_291 = AT(uint32, object_scan_result_buffer, 1032);
            vector_47 = AS(Vec128, 0u);
            *(uint128 *)current_ped_door_value = 0u;
            vector_52.m128_i32[0] = value_290;
            LOW32(queue_spawn) = 0;
            if ((uint32)get_player_position((int128 *)&vector_46, &model_hash_7)) {
                LOW32(entity_55) = i29;
                vector_51.m128_i32[0] = get_saved_object_flags(tracked_entity_slot_7);
                collision_flag = get_collision_flag_from_state(vector_51.m128_i8[0]);
                if (collision_flag && ((value_291 & 0xFFFFFFFC) == 4 || value_291 == 23 || (uint32)(value_291 - 9) < 5 && value_291 != 12))
                    release_held_object(tracked_entity_slot_7, entity_43);
                get_entity_coords_2d(entity_43, (float *)&wide_24);
                vector_31 = (Vec128)AT(uint32, entity_43, 120);
                DWORD2(wide_24) = AT(uint32, entity_43, 120);
                value_292 = vector_7.m256i_i64[3];
                value_293 = vector_7.m256i_i64[2];
                wide_17 = *(uint128 *)vector_7.m256i_i8;
                value_294 = vector_6.m256i_i64[3];
                value_295 = vector_6.m256i_i64[2];
                wide_18 = *(uint128 *)vector_6.m256i_i8;
                value_296 = vector_4.m256i_i64[3];
                value_297 = vector_4.m256i_i64[2];
                wide_19 = *(uint128 *)vector_4.m256i_i8;
                vector_32 = vector_1;
                value_298 = *(uint64 *)&vector_5.m256_f32[6];
                value_299 = *(uint64 *)&vector_5.m256_f32[4];
                wide_20 = *(uint128 *)vector_5.m256_f32;
                vector_33 = vector_2;
                vector_2 = (Vec128)(uint64)wide_24;
                *(uint128 *)vector_5.m256_f32 = (uint64)wide_24;
                *(uint64 *)&vector_5.m256_f32[4] = 0;
                *(uint64 *)&vector_5.m256_f32[6] = 0;
                vector_1 = (Vec128) * (uint64 *)model_hash_7.m256_f32;
                *(uint128 *)vector_4.m256i_i8 = *(uint64 *)model_hash_7.m256_f32;
                vector_4.m256i_i64[2] = 0;
                vector_4.m256i_i64[3] = 0;
                vector_34 = v_subps((Vec128)(uint64)wide_24, (Vec128) * (uint64 *)model_hash_7.m256_f32);
                *(Vec128 *)vector_6.m256i_i8 = vector_34;
                vector_6.m256i_i64[2] = 0;
                vector_6.m256i_i64[3] = 0;
                vector_35.m128_i32[0] = vector_34.m128_i32[1];
                *(uint64 *)((char *)vector_35.m128_u64 + 4) = JOIN64(vector_34.m128_u32[3], vector_34.m128_u32[1]);
                vector_35.m128_i32[3] = vector_34.m128_i32[3];
                *(Vec128 *)vector_7.m256i_i8 = vector_35;
                vector_7.m256i_i64[2] = 0;
                vector_7.m256i_i64[3] = 0;
                amount_16 = (float)(vector_34.m128_f32[0] * vector_34.m128_f32[0]) +
                            (float)(*(float *)vector_7.m256i_i32 * *(float *)vector_7.m256i_i32);
                switch (value_291) {
                case 0:
                case 1:
                    vector_1 = (Vec128)0x42100000u;
                    *(uint128 *)vector_4.m256i_i8 = 0x42100000u;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    i29 = entity_55;
                    if (amount_16 >= 36.0 || is_player_control_blocked) {
                        vector_1 = vector_31;
                        vector_1.m128_f32[0] = vector_31.m128_f32[0] + 0.2;
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        *(uint128 *)job_entity_4[0].m256_f32 = *(uint128 *)vector_46.m256_f32;
                        *(uint128 *)job_entity_4[1].m256_f32 = 2 * (uint32)(value_291 != 0);
                        *(uint128 *)&job_entity_4[1].m256_f32[4] = 1u;
                        *(uint64 *)job_entity_4[2].m256_f32 = ((uint8)(value_291 == 0) << 24) + 1036831949LL;
                        *(uint64 *)&job_entity_4[0].m256_f32[4] = wide_24;
                        job_entity_4[0].m256_f32[6] = vector_31.m128_f32[0] + 0.2;
                        job_entity_4[0].m256_f32[7] = 0.0;
                        call_native_guarded(NATIVE_ADD_OWNED_EXPLOSION, job_entity_4, 9u, &vector_47);
                        AT(uint32, object_scan_result_buffer, 1044) = menu_frame_counter + 4;
                        goto LABEL_1194;
                    }
                    break;
                case 2:
                    value_307 = 4;
                    value_308 = 1;
                    value_309 = NATIVE_STOP_ENTITY_FIRE;
                    tracked_entity_slot_8 = tracked_entity_slot_7;
                    value_310 = 1;
                    goto LABEL_1152;
                case 3:
                    value_311 = AT(uint64, entity_43, 56);
                    value_312 = 0;
                    if ((uint32)is_valid_pointer(value_311))
                        value_313 = AT(uint64, value_311, 408);
                    else
                        value_313 = 0;
                    i29 = entity_55;
                    if ((uint32)is_valid_pointer(value_313))
                        value_312 = AT(uint16, value_313, 54);
                    LOW32(queue_spawn) = 0;
                    if ((AT(uint8, entity_43, 176) & 0x10) == 0 || (vector_51.m128_i8[0] & 2) != 0 || !value_312)
                        break;
                    value_324 = 9;
                    if (value_312 < 9uLL)
                        value_324 = value_312;
                    value_325 = -value_324;
                    for (i30 = 1; value_325 + i30 != 1; ++i30)
                        call_native_int(GAME_6C1BAA0, tracked_entity_slot_7, 3, i30, 0, 0);
                    goto LABEL_1194;
                case 4:
                case 5:
                case 6:
                    value_143 = collision_flag == 0;
                    i29 = entity_55;
                    if (value_143)
                        break;
                    if (value_291 == 5) {
                        amount_21 = sqrtf(amount_16) + 0.0099999998;
                        vector_1 = vector_35;
                        amount_18 = (float)(vector_34.m128_f32[0] / amount_21) * 18.0;
                        vector_1.m128_f32[0] = (float)(vector_35.m128_f32[0] / amount_21) * 18.0;
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        amount_17 = 4.0;
                        goto LABEL_1169;
                    }
                    if (value_291 == 4) {
                        amount_17 = 22.0;
                        amount_18 = (float)(int)(menu_frame_counter % 9u - 4);
                        vector_1 = vector_3;
                        vector_1.m128_f32[0] = (float)(int)(menu_frame_counter / 9u % 9 - 4);
                        *(Vec128 *)vector_4.m256i_i8 = vector_1;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                    LABEL_1169:
                        LOW32(queue_spawn) = 1;
                        goto LABEL_1171;
                    }
                    amount_17 = 8.0;
                    LOW32(queue_spawn) = 1;
                    amount_18 = 0.0;
                    vector_1 = AS(Vec128, 0u);
                    *(uint128 *)vector_4.m256i_i8 = 0u;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                LABEL_1171:
                    set_entity_velocity(tracked_entity_slot_7, 1, amount_18, vector_1.m128_f32[0], amount_17);
                    break;
                case 7:
                    value_143 = collision_flag == 0;
                    i29 = entity_55;
                    if (value_143)
                        break;
                    amount_19 = 1.0;
                    vector_51 = (Vec128) * (uint64 *)model_hash_7.m256_f32;
                    value_314 = AT(uint32, object_scan_result_buffer, 1024);
                    if (value_314)
                        amount_19 = (float)value_314;
                    vector_38 = vector_3;
                    vector_38.m128_f32[0] = (float)vector_52.m128_i32[0] * 6.2831855;
                    amount_20 = vector_38.m128_f32[0] / amount_19;
                    vector_39 = vector_38;
                    vector_52.m128_f32[0] = amount_20 + -3.1415925;
                    vector_39.m128_f32[0] = cos_approx(amount_20 + -3.1415925);
                    vector_40 = vector_39;
                    vector_41 = vector_39;
                    vector_41.m128_f32[0] = vector_39.m128_f32[0] * vector_39.m128_f32[0];
                    *(uint128 *)vector_6.m256i_i8 = vector_52.m128_u32[0];
                    vector_6.m256i_i64[2] = 0;
                    vector_6.m256i_i64[3] = 0;
                    vector_2 = v_cmpltss((Vec128)vector_52.m128_u32[0], (Vec128)0);
                    *(Vec128 *)vector_5.m256_f32 = vector_2;
                    *(uint64 *)&vector_5.m256_f32[4] = 0;
                    *(uint64 *)&vector_5.m256_f32[6] = 0;
                    vector_40.m128_i32[0] = sqrtf(1.0 - (float)(vector_39.m128_f32[0] * vector_39.m128_f32[0]));
                    vector_42 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_41, (Vec128)0x3F800000u)) & *(uint128 *)&vector_40);
                    vector_40.m128_i32[0] = 0x80000000;
                    vector_40.m128_i32[1] = 0x80000000;
                    vector_40.m128_i32[2] = 0x80000000;
                    vector_40.m128_i32[3] = 0x80000000;
                    vector_1 = v_blendvps(vector_42, (Vec128)(*(uint128 *)&vector_42 ^ *(uint128 *)&vector_40), vector_2);
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    vector_40.m128_i32[0] = 1075838976;
                    vector_40.m128_i32[1] = 1075838976;
                    vector_40.m128_i32[2] = 1075838976;
                    vector_40.m128_i32[3] = 1075838976;
                    vector_39.m128_i32[1] = vector_1.m128_i32[0];
                    *(uint64 *)job_entity_4[0].m256_f32 = v_fmadd213ps(vector_40, vector_39, vector_51).m128_u64[0];
                    job_entity_4[0].m256_f32[2] = model_hash_7.m256_f32[2] + 0.30000001;
                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, tracked_entity_slot_7, 8, (int64 *)job_entity_4, 1, 0);
                LABEL_1136:
                    detach_entity_from_ped(tracked_entity_slot_7, entity_43);
                    goto LABEL_1194;
                case 8:
                    if (!vector_52.m128_i32[0]) {
                        vector_37.m128_i32[0] = DWORD1(wide_24);
                        vector_37.m128_i32[1] = DWORD1(wide_24);
                        vector_37.m128_i32[2] = (uint128)(uint64)wide_24 >> 96;
                        vector_37.m128_i32[3] = vector_37.m128_i32[2];
                        vector_50 = vector_31;
                        vector_49 = (Vec128)(uint64)wide_24;
                        vector_52 = vector_37;
                        get_vehicle_or_self_entity(&vector_46, job_entity_4);
                        vector_2 = (Vec128)0x4E6E6B28u;
                        *(uint128 *)vector_5.m256_f32 = 0x4E6E6B28u;
                        *(uint64 *)&vector_5.m256_f32[4] = 0;
                        *(uint64 *)&vector_5.m256_f32[6] = 0;
                        vector_1 = vector_52;
                        *(Vec128 *)vector_4.m256i_i8 = vector_52;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        set_entity_position((int128 *)job_entity_4, vector_49.m128_f32[0], vector_52.m128_f32[0],
                                            vector_50.m128_f32[0] + 1.5, 1000000000.0);
                    }
                    goto LABEL_1153;
                case 9:
                    value_143 = collision_flag == 0;
                    i29 = entity_55;
                    if (value_143)
                        break;
                    goto LABEL_1136;
                case 10:
                case 11:
                    if (!collision_flag)
                        goto LABEL_1145;
                    get_entity_rotation_degrees(tracked_entity_slot_7, job_entity_4);
                    job_entity_4[0].m256_f32[(value_291 == 10) + 1] =
                        peds_data_243790[value_291 == 10] + job_entity_4[0].m256_f32[(value_291 == 10) + 1];
                    set_entity_rotation_radians(tracked_entity_slot_7, job_entity_4[0].m256_f32);
                    goto LABEL_1153;
                case 12:
                    if ((collision_flag == 0) | ((uint8)(vector_51.m128_i8[0] & 4) >> 2))
                        goto LABEL_1154;
                    model_hash_3 = get_model_hash_by_handle(tracked_entity_slot_7);
                    i29 = entity_55;
                    if (model_hash_3) {
                        model_hash_4 = model_hash_3;
                        text_29 = translate_text("Copy");
                        queue_spawn = (uint32)queue_spawn_with_parent(model_hash_4, tracked_entity_slot_7, &wide_24, 0, text_29) != 0;
                    }
                    break;
                case 13:
                    value_143 = collision_flag == 0;
                    i29 = entity_55;
                    if (!value_143) {
                        LOW32(queue_spawn) = 1;
                        attach_entity_to_target(tracked_entity_slot_7, &vector_46, 1u, 0, peds_data_272700, 0);
                        if (peds_int_2e3654 <= 63LL) {
                            current_targeted_ped_handles = targeted_ped_handles;
                            value_303 = peds_int_2e3654 + 1;
                            value_304 = 16LL * peds_int_2e3654;
                            AT(uint64, targeted_ped_handles, value_304) = *(uint64 *)tracked_entity_slot_7;
                            value_305 = *((uint64 *)tracked_entity_slot_7 + 1);
                            peds_int_2e3654 = value_303;
                            *(uint64 *)(current_targeted_ped_handles + value_304 + 8) = value_305;
                        }
                    }
                    break;
                case 14:
                    call_native_int(NATIVE_DETACH_ENTITY, tracked_entity_slot_7, 4, 1, 1, 0);
                    call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot_7, 5, 1, 1, 0);
                    value_307 = 3;
                    value_309 = NATIVE_FREEZE_ENTITY_POSITION;
                    goto LABEL_1138;
                case 15:
                    *(uint128 *)job_entity_4[0].m256_f32 = *tracked_entity_slot_7;
                    if ((vector_51.m128_i8[0] & 0x20) != 0) {
                        delete_tracked_entity(job_entity_4, 4u);
                    LABEL_1153:
                        LOW32(queue_spawn) = 1;
                    } else if (collision_flag) {
                        *(uint64 *)&model_hash_6[0] = job_entity_4;
                        does_entity_need_control((int128 *)job_entity_4);
                        LOW32(queue_spawn) = 1;
                        call_native_guarded(NATIVE_DELETE_OBJECT, model_hash_6, 1u, &vector_47);
                    } else {
                    LABEL_1145:
                        LOW32(queue_spawn) = 0;
                    }
                LABEL_1154:
                    i29 = entity_55;
                    break;
                case 16:
                    i29 = entity_55;
                    value_306 = 0;
                    for (i31 = 0; i31 < listed_saved_object_count; ++i31) {
                        if (AT(uint64, listed_object_records, value_306) == *(uint64 *)tracked_entity_slot_7 &&
                            *(uint64 *)(listed_object_records + value_306 + 8) == *((uint64 *)tracked_entity_slot_7 + 1)) {
                            *(uint64 *)job_entity_4[0].m256_f32 = &ped_door_keys;
                            *(uint64 *)&job_entity_4[0].m256_f32[2] = 32;
                            *(uint64 *)&job_entity_4[0].m256_f32[4] = ped_door_value;
                            *(uint64 *)&job_entity_4[0].m256_f32[6] = &ped_door_values;
                            freeze_entity_once(*(uint64 *)(listed_object_records + value_306 + 24), ped_door_value, &ped_door_values,
                                               &ped_door_keys);
                        }
                        value_306 += 40;
                    }
                    goto LABEL_1194;
                case 17:
                    ped_task_info_value = get_ped_task_info_value(entity_43, (int *)model_hash_6);
                    *(uint64 *)job_entity_4[0].m256_f32 = ped_task_info_value;
                    *(uint128 *)&job_entity_4[0].m256_f32[2] = *(uint128 *)vector_46.m256_f32;
                    *(uint64 *)&job_entity_4[0].m256_f32[6] = 1;
                    *(uint64 *)job_entity_4[1].m256_f32 = 1;
                    if (!ped_task_info_value)
                        goto LABEL_1145;
                    call_native_guarded(GAME_6D04050, job_entity_4, 5u, &vector_47);
                    goto LABEL_1153;
                case 18:
                    i29 = entity_55;
                    if ((vector_51.m128_i8[0] & 2) != 0)
                        break;
                    *(uint128 *)job_entity_4[0].m256_f32 = *tracked_entity_slot_7;
                    *(uint128 *)&job_entity_4[0].m256_f32[4] = 0u;
                    memset(&job_entity_4[1], 0, 24);
                    value_301 = 7;
                    value_302 = NATIVE_SET_ENTITY_HEALTH;
                    goto LABEL_1179;
                case 20:
                    native_result_3 = call_native_with_arguments(GAME_6C18860, 2u, *(uint64 *)tracked_entity_slot_7,
                                                                 *((uint64 *)tracked_entity_slot_7 + 1), 0, 0);
                    value_308 = ((native_result_3 << 32) + 0x100000000LL) >> 32;
                    if ((int)native_result_3 >= 15)
                        value_308 = 0;
                    value_307 = 3;
                    value_309 = NATIVE_SET_OBJECT_TINT_INDEX;
                    tracked_entity_slot_8 = tracked_entity_slot_7;
                    goto LABEL_1151;
                case 21:
                    value_307 = 2;
                    value_309 = NATIVE_FIX_OBJECT_FRAGMENT;
                LABEL_1138:
                    tracked_entity_slot_8 = tracked_entity_slot_7;
                    value_308 = 0;
                LABEL_1151:
                    value_310 = 0;
                LABEL_1152:
                    call_native_int(value_309, tracked_entity_slot_8, value_307, value_308, value_310, 0);
                    goto LABEL_1153;
                case 22:
                    i29 = entity_55;
                    if ((vector_51.m128_i8[0] & 0x1E) != 0)
                        break;
                    vector_51 = vector_34;
                    vector_52 = vector_35;
                    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_7, 3, 0, 0, 0);
                    call_native_int(NATIVE_SET_ENTITY_DYNAMIC, tracked_entity_slot_7, 3, 1, 0, 0);
                    vector_1 = (Vec128)0x3D4CCCCDu;
                    amount_17 = 1.0;
                    amount_18 = 0.050000001 * vector_51.m128_f32[0];
                    vector_1.m128_f32[0] = 0.050000001 * vector_52.m128_f32[0];
                    *(Vec128 *)vector_4.m256i_i8 = vector_1;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    goto LABEL_1169;
                case 23:
                    value_143 = collision_flag == 0;
                    i29 = entity_55;
                    if (value_143)
                        break;
                    *(uint128 *)job_entity_4[0].m256_f32 = *tracked_entity_slot_7;
                    *(uint64 *)&job_entity_4[0].m256_f32[4] = 1;
                    *(Vec256 *)((char *)&job_entity_4[1] + 24) = block_244a20;
                    *(uint64 *)&job_entity_4[2].m256_f32[6] = 1;
                    *(uint64 *)job_entity_4[3].m256_f32 = 0;
                    vector_36.m128_f32[0] = sqrtf(amount_16) + 0.0099999998;
                    vector_36.m128_f32[1] = vector_36.m128_f32[0];
                    vector_36.m128_f32[2] = vector_36.m128_f32[0];
                    vector_36.m128_f32[3] = vector_36.m128_f32[0];
                    vector_36.m128_u64[0] = v_divps(vector_34, vector_36).m128_u64[0];
                    vector_36.m128_u64[1] = 0x3F8000003F800000LL;
                    vector_1 = (Vec128)peds_block_241150;
                    *(uint128 *)vector_4.m256i_i8 = peds_block_241150;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    *(Vec128 *)&job_entity_4[0].m256_f32[6] = v_mulps(vector_36, (Vec128)peds_block_240e20);
                    *(uint128 *)&job_entity_4[1].m256_f32[2] = peds_block_241150;
                    value_301 = 13;
                    value_302 = NATIVE_APPLY_FORCE_TO_ENTITY;
                    goto LABEL_1179;
                case 24:
                    current_ped_order_list = ped_order_list;
                    pointer_16 = (uint64 *)(ped_order_list + 8);
                    value_315 = -1;
                    i29 = entity_55;
                    for (i32 = 0; i32 < peds_int_2e36a8 && value_315 < 0; ++i32) {
                        if (*(pointer_16 - 1) == *(uint64 *)tracked_entity_slot_7) {
                            value_315 = -1;
                            if (*pointer_16 == *((uint64 *)tracked_entity_slot_7 + 1))
                                value_315 = i32;
                        } else {
                            value_315 = -1;
                        }
                        pointer_16 += 2;
                    }
                    if (peds_int_2ca8b8 > 9) {
                        LOW32(queue_spawn) = 1;
                        if (peds_int_2e36a8 <= 63 && value_315 < 0) {
                            value_316 = peds_int_2e36a8 + 1;
                            value_317 = 16LL * peds_int_2e36a8;
                            AT(uint64, ped_order_list, value_317) = *(uint64 *)tracked_entity_slot_7;
                            value_318 = *((uint64 *)tracked_entity_slot_7 + 1);
                            peds_int_2e36a8 = value_316;
                            *(uint64 *)(current_ped_order_list + value_317 + 8) = value_318;
                        }
                        break;
                    }
                    if (value_315 >= 0) {
                        value_319 = peds_int_2e36a8 - 1LL;
                        value_320 = 16LL * (uint32)value_315;
                        AT(uint64, ped_order_list, value_320) = *(uint64 *)(ped_order_list + 16LL * peds_int_2e36a8 - 16);
                        peds_int_2e36a8 = value_319;
                        *(uint64 *)(current_ped_order_list + value_320 + 8) = *(uint64 *)(current_ped_order_list + 16 * value_319 + 8);
                    }
                    value_321 = 5;
                    if (peds_int_2ca8b8 > 0 && peds_int_2ca8b8 <= 9)
                        value_321 = peds_int_2ca8b8 - 1LL;
                    value_322 = 3 * value_321;
                    *(uint128 *)job_entity_4[0].m256_f32 = *tracked_entity_slot_7;
                    vector_43 = v_pmovzxbq((Vec128) * (uint16 *)&data_272720[value_322]);
                    value_323 = data_272720[value_322 + 2];
                    *(Vec128 *)&job_entity_4[0].m256_f32[4] = vector_43;
                    *(uint64 *)job_entity_4[1].m256_f32 = value_323;
                    value_301 = 5;
                    value_302 = GAME_6B83D80;
                LABEL_1179:
                    call_native_guarded(value_302, job_entity_4, value_301, &vector_47);
                    goto LABEL_1194;
                case 25:
                    current_ped_order_choice = 3;
                    if (ped_order_choice < 0) {
                        i29 = entity_55;
                    } else {
                        i29 = entity_55;
                        if (ped_order_choice <= 3)
                            current_ped_order_choice = ped_order_choice;
                    }
                    call_native_int(GAME_6B69C30, tracked_entity_slot_7, 3, current_ped_order_choice, 0, 0);
                    goto LABEL_1194;
                case 26:
                    vector_49 = (Vec128)(uint64)wide_24;
                    vector_50 = vector_31;
                    model_hash = get_model_hash_by_handle(tracked_entity_slot_7);
                    *(uint64 *)&job_entity_4[0].m256_f32[4] = 1109393408;
                    *(uint64 *)job_entity_4[1].m256_f32 = 0;
                    model_hash_2 = model_hash;
                    i29 = entity_55;
                    *(uint64 *)&job_entity_4[1].m256_f32[2] = 1;
                    LOW32(queue_spawn) = 0;
                    if (model_hash == 0 || marker_line_count >= 8)
                        break;
                    vector_1 = vector_50;
                    *(Vec128 *)vector_4.m256i_i8 = vector_50;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    value_300 = 0;
                    while (24LL * (marker_line_count & (uint32) ~(marker_line_count >> 31)) + 24 != value_300 + 24) {
                        value_143 = *(uint64 *)((char *)&peds_data_2e36c0 + value_300 + 16) == model_hash;
                        value_300 += 24;
                        if (value_143)
                            goto LABEL_1194;
                    }
                    *(uint64 *)&wide_21 = vector_49.m128_u64[0];
                    DWORD2(wide_21) = vector_50.m128_i32[0];
                    HIGH32(wide_21) = 0;
                    *(uint64 *)&job_entity_4[0].m256_f32[6] = model_hash;
                    *(uint128 *)job_entity_4[0].m256_f32 = wide_21;
                    call_native_guarded(GAME_6B5CEF0, job_entity_4, 6u, &vector_47);
                    value_326 = 24LL * marker_line_count++;
                    *(uint64 *)((char *)&peds_data_2e36c0 + value_326) = vector_49.m128_u64[0];
                    *(uint32 *)((char *)&peds_data_2e36c0 + value_326 + 8) = vector_50.m128_i32[0];
                    *(uint64 *)((char *)&peds_data_2e36c0 + value_326 + 16) = model_hash_2;
                LABEL_1194:
                    LOW32(queue_spawn) = 1;
                    break;
                case 28:
                    i29 = entity_55;
                    if ((vector_51.m128_i8[0] & 2) != 0)
                        break;
                    vector_1 = (Vec128)0x42C80000u;
                    *(uint128 *)vector_4.m256i_i8 = 0x42C80000u;
                    vector_4.m256i_i64[2] = 0;
                    vector_4.m256i_i64[3] = 0;
                    hook_entity_scale((int64 *)entity_43, tracked_entity_slot_7, (float)peds_int_2ca8bc / 100.0);
                    set_matrix_scale(entity_43, (float)peds_int_2ca8bc / 100.0);
                    goto LABEL_1194;
                case 29:
                    release_entity_scale_slots(entity_43);
                    set_matrix_scale(entity_43, 1.0);
                    goto LABEL_1153;
                default:
                    vector_2 = vector_33;
                    *(uint128 *)vector_5.m256_f32 = wide_20;
                    *(uint64 *)&vector_5.m256_f32[4] = value_299;
                    *(uint64 *)&vector_5.m256_f32[6] = value_298;
                    vector_1 = vector_32;
                    *(uint128 *)vector_4.m256i_i8 = wide_19;
                    vector_4.m256i_i64[2] = value_297;
                    vector_4.m256i_i64[3] = value_296;
                    *(uint128 *)vector_6.m256i_i8 = wide_18;
                    vector_6.m256i_i64[2] = value_295;
                    vector_6.m256i_i64[3] = value_294;
                    *(uint128 *)vector_7.m256i_i8 = wide_17;
                    vector_7.m256i_i64[2] = value_293;
                    vector_7.m256i_i64[3] = value_292;
                    goto LABEL_1154;
                }
            }
            current_object_scan_result_buffer = (uint32 *)object_scan_result_buffer;
        } else {
            LOW32(queue_spawn) = 0;
        }
        value_327 = current_object_scan_result_buffer[256];
        value_328 = current_object_scan_result_buffer[257] + 1;
        current_object_scan_result_buffer[257] = value_328;
        value_329 = queue_spawn + current_object_scan_result_buffer[259];
        current_object_scan_result_buffer[259] = value_329;
        current_object_scan_result_buffer[260] += !queue_spawn;
        if (value_328 >= value_327) {
            write_log_line("oi: action %d on %d of %d objects", current_object_scan_result_buffer[258], value_329, value_327);
            if (AT(uint32, object_scan_result_buffer, 1036)) {
                play_ui_sound(3);
            } else {
                if (AT(int, object_scan_result_buffer, 1032) > 1 ||
                    (text_30 = "Too close: the blast would kill you", is_player_control_blocked))
                    text_30 = "No object took the action";
                text_31 = translate_text(text_30);
                show_refusal_message(text_31);
            }
            AT(uint32, object_scan_result_buffer, 1024) = 0;
            ++game_native_call_count;
            is_second_ped_list_dirty = 1;
        }
    }
    if (is_menu_open) {
        value_330 = 1;
        if (menu_page_number != 244)
            value_330 = menu_page_number == 189;
    } else {
        value_330 = 0;
    }
    if (nearby_object_filter)
        value_331 = (peds_int_2e3648 | peds_int_2e3644 | peds_int_2e3640 | peds_int_2e363c | selected_ped_outfit_number | peds_int_2e3634 |
                     peds_int_2e3630 | peds_int_2e362c | peds_int_2e3628 | peds_int_2e3624 | peds_int_2e3620 | peds_int_2e361c |
                     peds_int_2e3618) != 0;
    else
        value_331 = 0;
    if (integrity_block_frame && marker_line_count)
        draw_queued_marker_lines();
    value_332 = value_331 || value_330;
    if (ped_armor_setting == peds_int_2e3650) {
        if (value_332 && (menu_frame_counter & 0x3F) == 0) {
            value_333 = 1;
            goto LABEL_1220;
        }
    } else {
        value_333 = value_332;
    LABEL_1220:
        peds_int_2e3650 = ped_armor_setting;
        is_second_ped_list_dirty |= value_333;
    }
    if (!is_second_ped_list_dirty || !(uint32)get_player_position((int128 *)&model_hash_7, &wide_24))
        goto LABEL_1286;
    game_global_pointer_6 = read_game_global_pointer(GAME_EB99520);
    game_global_pointer_7 = game_global_pointer_6;
    if (game_global_pointer_6)
        value_334 = AT(uint64, game_global_pointer_6, 32);
    else
        value_334 = 0;
    vector_52.m128_u64[0] = value_334;
    if (!(uint32)is_valid_pointer(value_334)) {
        value_335 = 0;
        if (game_global_pointer_7)
            goto LABEL_1229;
        goto LABEL_1236;
    }
    value_335 = AT(uint32, game_global_pointer_7, 12);
LABEL_1229:
    if ((uint32)(value_335 - 0x8000) < 0xFFFF8001 || AT(uint32, game_global_pointer_7, 8) != 272) {
    LABEL_1236:
        is_second_ped_list_dirty = 0;
        goto LABEL_1286;
    }
    *(uint64 *)&entity_55 = *(uint64 *)game_global_pointer_7;
    game_global_pointer_8 = read_game_global_pointer(GAME_DC27178);
    value_336 = 0;
    if (game_global_pointer_8 && (value_337 = AT(uint64, game_global_pointer_8, 32)) != 0) {
        value_338 = AT(uint32, game_global_pointer_8, 12);
        value_339 = 256;
        if (value_338 < 0x100)
            value_339 = value_338;
    } else {
        value_337 = 0;
        value_339 = 0;
    }
    for (i33 = 0;; ++i33) {
        value_340 = value_336;
        if (i33 >= value_339 || value_336 >= 16)
            break;
        if ((~*(uint32 *)(value_337 + 4 * i33) & 0x1FFFF) == 0) {
            ++value_336;
            *(uint64 *)&vector_46.m256_f32[2 * value_340] =
                *(uint64 *)(*(uint64 *)game_global_pointer_8 + i33 * AT(uint32, game_global_pointer_8, 8) + 8) & 0xFFFFFFFFFFFFFFF0LL;
        }
    }
    if (ped_armor_setting <= 999) {
        value_341 = vector_52.m128_u64[0];
        if (ped_armor_setting < 5)
            amount_22 = 900.0;
        else
            amount_22 = (float)ped_armor_setting * (float)ped_armor_setting;
    } else {
        amount_22 = 9.9999998e17;
        value_341 = vector_52.m128_u64[0];
    }
    vector_51.m128_f32[0] = amount_22;
    value_342 = 0;
    value_343 = 0;
    while (2) {
        if (value_343 != value_335) {
            if ((~*(uint32 *)(value_341 + 4 * value_343) & 0x1FFFF) == 0) {
                typed_pool_entry = entity_55 + 272 * value_343;
                if (AT(uint8, typed_pool_entry, 48) == 4) {
                    if (!(uint32)is_valid_pointer(AT(uint64, typed_pool_entry, 32)))
                        goto LABEL_1273;
                    squared_distance_to_entity = get_squared_distance_to_entity(typed_pool_entry, (float *)&wide_24, (float *)model_hash_6);
                    if (squared_distance_to_entity > vector_51.m128_f32[0])
                        goto LABEL_1273;
                    value_341 = vector_52.m128_u64[0];
                    if (squared_distance_to_entity >= 0.25) {
                        if (value_342 == 64) {
                            value_344 = 64;
                            if (squared_distance_to_entity >= amount_28)
                                goto LABEL_1265;
                        }
                        value_345 = AT(uint32, typed_pool_entry, 156);
                        vector_50.m128_f32[0] = squared_distance_to_entity;
                        value_346 = game_417710(value_345);
                        if (!value_346 || !AT(uint8, value_346, 332)) {
                            amount_23 = vector_50.m128_f32[0];
                            value_347 = 1;
                            for (i34 = 0; i34 < value_340 && value_347; ++i34)
                                value_347 = *(uint64 *)&vector_46.m256_f32[2 * i34] != typed_pool_entry;
                            if (value_347) {
                                value_348 = 63;
                                if (value_342 < 64)
                                    value_348 = value_342;
                                value_344 = value_342 + (value_342 < 64);
                                value_349 = value_348;
                                value_350 = value_348;
                                for (i35 = (int64)value_348 << 32;; i35 -= 0x100000000LL) {
                                    value_183 = value_350-- == 0;
                                    if (value_183)
                                        break;
                                    amount_24 = *(float *)&vector_47.m128i_i32[value_350];
                                    if (amount_24 <= amount_23)
                                        break;
                                    value_351 = *(uint64 *)&job_entity_4[0].m256_f32[2 * value_350];
                                    *(float *)&vector_47.m128i_i32[value_349] = amount_24;
                                    *(uint64 *)&job_entity_4[0].m256_f32[2 * value_349] = value_351;
                                    value_349 = value_350;
                                }
                                *(float *)((char *)vector_47.m128i_i32 + (i35 >> 30)) = amount_23;
                                *(uint64 *)((char *)job_entity_4[0].m256_f32 + (i35 >> 29)) = typed_pool_entry;
                            LABEL_1274:
                                value_341 = vector_52.m128_u64[0];
                            LABEL_1265:
                                ++value_343;
                                value_342 = value_344;
                                continue;
                            }
                        }
                    LABEL_1273:
                        value_344 = value_342;
                        goto LABEL_1274;
                    }
                }
            }
            value_344 = value_342;
            goto LABEL_1265;
        }
        break;
    }
    entity_44 = 0;
    value_352 = value_342 & (uint32) ~(value_342 >> 31);
    value_353 = 0;
    vector_51.m128_u64[0] = value_352;
    while (vector_51.m128_u64[0] != value_353) {
        ped_9 = *(uint64 *)&job_entity_4[0].m256_f32[2 * value_353];
        current_listed_object_records_2 = listed_object_records;
        *(uint64 *)&entity_55 = entity_44;
        value_354 = 40LL * (int)entity_44;
        pointer_17 = (int64 *)(listed_object_records + value_354);
        vector_52.m128_i32[0] = AT(uint32, ped_9, 156);
        get_entity_script_handle(ped_9, listed_object_records + value_354);
        if (AT(uint128, current_listed_object_records_2, value_354) != 0 && get_entity_from_handle(pointer_17) == ped_9) {
            can_control_entity_2 = can_control_entity(ped_9);
            value_355 = can_control_entity_2 + 2 * is_entity_type_state_three(ped_9) + 4 * (AT(uint8, ped_9, 176) & 0x10);
            vector_52.m128_i32[0] = value_355 + 4 * (game_7DBE80(vector_52.m128_u32[0]) != 0);
            tracked_entity_slot_9 = find_tracked_entity_slot(pointer_17, (uint32 *)&vector_45);
            value_356 = 32 * (tracked_entity_slot_9 >= 0 && LOW32(vector_45.m256_f32[0]) == 1);
            ped_task_info_value_2 = get_ped_task_info_value(ped_9, (int *)buffer_2);
            LOW8(value_355) = vector_52.m128_i8[0] | value_356 | (16 * (ped_task_info_value_2 != 0));
            archetype = find_archetype_by_name(ped_9);
            current_listed_object_records_3 = listed_object_records;
            entity_45 = entity_55;
            *(uint64 *)(listed_object_records + value_354 + 24) = archetype;
            entity_44 = (uint32)(entity_45 + 1);
            *(uint64 *)(current_listed_object_records_3 + value_354 + 16) = *(uint64 *)(AT(uint64, ped_9, 32) + 96LL);
            *(uint16 *)(current_listed_object_records_3 + value_354 + 32) = (int)sqrtf(*(float *)&vector_47.m128i_i32[value_353]);
            *(uint8 *)(current_listed_object_records_3 + value_354 + 34) = value_355;
        } else {
            entity_44 = entity_55;
        }
        ++value_353;
    }
    if ((uint32)entity_44 != listed_saved_object_count)
        write_log_line("oi: %d nearby objects in %d m", entity_44, ped_armor_setting);
    int_2e39fc = entity_44;
    listed_saved_object_count = entity_44;
    is_second_ped_list_dirty = 0;
    ++game_native_call_count;
LABEL_1286:
    if (is_menu_open) {
        LOW8(result) = 1;
        if (menu_page_number != 251 && menu_page_number != 230 && menu_page_number != 231 && menu_page_number != 232)
            LOW8(result) = menu_page_number == 229;
    } else {
        LOW8(result) = 0;
    }
    result = (uint8)result;
    if (zombie_count_setting != peds_int_2e2b00 || (uint8)result && (menu_frame_counter & 0x3F) == 0) {
        peds_int_2e2b00 = zombie_count_setting;
        nearby_list_refresh_flags |= (uint8)result;
    }
    if (nearby_ped_filter && (result = peds_int_2e2b20 | peds_int_2e2b1c | peds_int_2e2b18 | peds_int_2e2b14 | peds_int_2e2b10 |
                                       peds_int_2e2b0c | (uint32)peds_int_2e2b08) != 0) {
        if (!is_menu_open && (menu_frame_counter & 0x3F) == 0)
            nearby_list_refresh_flags = 1;
        result = (uint32)is_menu_open;
    LABEL_1305:
        if (is_menu_open) {
            if ((menu_frame_counter & 7) == 0) {
                for (i36 = 0; i36 != 50; ++i36) {
                    bodyguard_slot_4 = (uint64 *)get_bodyguard_slot(i36);
                    entity_46 = get_entity_from_handle(bodyguard_slot_4);
                    if (entity_46)
                        catalog_index = find_catalog_index_of_ped(entity_46);
                    else
                        catalog_index = 0;
                    *(uint16 *)(ped_model_usage_table + 2 * i36) = catalog_index;
                }
            }
            if ((menu_frame_counter & 7) == 0) {
                value_357 = selected_ped_model_number - 1;
                if ((uint32)(selected_ped_model_number - 1) <= 0x31 && (value_358 = *(int16 *)(ped_model_usage_table + 2LL * value_357),
                                                                        *(uint16 *)(ped_model_usage_table + 2LL * value_357))) {
                    bodyguard_slot_3 = (uint64 *)get_bodyguard_slot(value_357);
                    build_ped_display_name(peds_data_2ca860, value_358, bodyguard_slot_3);
                } else {
                    text_32 = translate_text("no guard");
                    append_string(peds_data_2ca860, text_32);
                }
            }
            if (dress_target_mode && (uint32)get_outfit_target_ped((int64 *)&vector_45, buffer_2) &&
                (entity_47 = get_entity_from_handle(&vector_45)) != 0)
                value_359 = AT(uint64, entity_47, 32);
            else
                value_359 = 0;
            if ((uint32)is_valid_pointer(value_359)) {
                chosen_bodyguard_model = AT(uint32, value_359, 104);
                ped_gender_letter = get_ped_gender_letter(value_359);
            } else {
                chosen_bodyguard_model = 0;
                ped_gender_letter = 0;
            }
            peds_int_2e1148 = ped_gender_letter;
            value_360 = 0;
            ped_gender_letter_2 = ped_gender_letter;
            while (1) {
                result = (uint32)dress_target_mode;
                if (dress_target_mode != 2 || dress_bodyguard_number || value_360 >= 0x32)
                    break;
                bodyguard_slot_5 = get_bodyguard_slot(value_360);
                entity_ped_gender = get_entity_ped_gender(bodyguard_slot_5);
                ped_gender_letter_3 = 0;
                if (entity_ped_gender == ped_gender_letter_2)
                    ped_gender_letter_3 = ped_gender_letter_2;
                if (entity_ped_gender)
                    ped_gender_letter_2 = ped_gender_letter_3;
                ++value_360;
            }
            if (ped_gender_letter_2 != animation_category_choice) {
                animation_category_choice = ped_gender_letter_2;
                ++game_native_call_count;
            }
        }
        if (nearby_list_refresh_flags) {
            result = get_player_position(model_hash_6, buffer_2);
            if ((uint32)result) {
                vector_52.m128_u64[0] = get_entity_from_handle(model_hash_6);
                vector_51.m128_u64[0] = read_game_global_pointer(GAME_B4F6398);
                game_global_pointer_9 = read_game_global_pointer(GAME_E0ECE80);
                vehicle_seat_occupant_5 = 0;
                value_361 = 0;
                if (game_global_pointer_9) {
                    value_362 = AT(uint32, game_global_pointer_9, 12);
                    value_361 = 4096;
                    if (value_362 < 0x1000)
                        value_361 = value_362;
                }
                LOW32(entity_55) = 0;
                vector_49.m128_i32[0] = DWORD1(buffer_2[0]);
                vector_50.m128_i32[0] = buffer_2[0];
                vector_48.m128i_i32[0] = DWORD2(buffer_2[0]);
                while (vehicle_seat_occupant_5 != value_361) {
                    ped_10 = get_ped_by_pool_index(vehicle_seat_occupant_5);
                    ped_11 = ped_10;
                    if (ped_10)
                        value_363 = AT(uint64, ped_10, 32);
                    else
                        value_363 = 0;
                    if (!(uint32)is_valid_pointer(value_363))
                        goto LABEL_1363;
                    if (ped_11 == vector_52.m128_u64[0])
                        goto LABEL_1363;
                    if (AT(uint32, value_363, 612) != -156825994)
                        goto LABEL_1363;
                    if (!(uint32)is_ped_safe_to_use(ped_11))
                        goto LABEL_1363;
                    value_364 = vector_51.m128_u64[0];
                    if (vector_51.m128_u64[0] != 0 && peds_int_2ca890 == 0 &&
                        *(uint8 *)(vector_51.m128_u64[0] + (AT(uint32, ped_11, 156) & 0x1FFFF)) > 4u)
                        goto LABEL_1363;
                    get_entity_coords_2d(ped_11, model_hash_7.m256_f32);
                    if (value_364)
                        value_365 = *(uint8 *)(value_364 + (AT(uint32, ped_11, 156) & 0x1FFFF)) >= 5u;
                    else
                        value_365 = 0;
                    current_zombie_count_setting = 1000000000.0;
                    if (zombie_count_setting <= 999) {
                        current_zombie_count_setting = 60.0;
                        if (zombie_count_setting >= 5)
                            current_zombie_count_setting = (float)zombie_count_setting;
                    }
                    current_zombie_count_setting_2 = 1000000000.0;
                    if (zombie_count_setting <= 999) {
                        current_zombie_count_setting_2 = 60.0;
                        if (zombie_count_setting >= 5)
                            current_zombie_count_setting_2 = (float)zombie_count_setting;
                    }
                    amount_25 = (float)((float)(AT(float, ped_11, 120) - *(float *)vector_48.m128i_i32) *
                                        (float)(AT(float, ped_11, 120) - *(float *)vector_48.m128i_i32)) +
                                (float)((float)((float)(model_hash_7.m256_f32[0] - vector_50.m128_f32[0]) *
                                                (float)(model_hash_7.m256_f32[0] - vector_50.m128_f32[0])) +
                                        (float)((float)(model_hash_7.m256_f32[1] - vector_49.m128_f32[0]) *
                                                (float)(model_hash_7.m256_f32[1] - vector_49.m128_f32[0])));
                    if (amount_25 <= (float)(current_zombie_count_setting * current_zombie_count_setting_2)) {
                        if ((uint32)entity_55 != 64 || value_365 < value_403 ||
                            (entity_48 = 64, value_365 == value_403) && amount_28 > amount_25) {
                            entity_49 = 63;
                            if ((int)entity_55 < 64)
                                entity_49 = entity_55;
                            entity_48 = entity_55 + ((int)entity_55 < 64);
                            entity_50 = entity_49;
                            entity_51 = entity_49;
                            for (i37 = (int64)entity_49 << 32;; i37 -= 0x100000000LL) {
                                value_183 = entity_51-- == 0;
                                if (value_183)
                                    break;
                                value_366 = *((uint8 *)&wide_22 + entity_50 + 15);
                                if (value_365 >= value_366) {
                                    if (value_365 != value_366)
                                        break;
                                    amount_26 = *(float *)&vector_47.m128i_i32[entity_51];
                                    if (amount_26 <= amount_25)
                                        break;
                                } else {
                                    amount_26 = *(float *)&vector_47.m128i_i32[entity_51];
                                }
                                value_367 = *(uint64 *)&job_entity_4[0].m256_f32[2 * entity_51];
                                *(float *)&vector_47.m128i_i32[entity_50] = amount_26;
                                *((uint8 *)vector_46.m256_f32 + entity_50) = value_366;
                                *(uint64 *)&job_entity_4[0].m256_f32[2 * entity_50] = value_367;
                                entity_50 = entity_51;
                            }
                            *(float *)((char *)vector_47.m128i_i32 + (i37 >> 30)) = amount_25;
                            *(uint64 *)((char *)job_entity_4[0].m256_f32 + (i37 >> 29)) = ped_11;
                            *((uint8 *)vector_46.m256_f32 + (i37 >> 32)) = value_365;
                        }
                    } else {
                    LABEL_1363:
                        entity_48 = entity_55;
                    }
                    ++vehicle_seat_occupant_5;
                    LOW32(entity_55) = entity_48;
                }
                setup_camera_aim_ray(&model_hash_7, (float *)buffer_2);
                vector_52.m128_u64[0] = (uint32)entity_55 & ~((int)entity_55 >> 31);
                value_368 = 0;
                value_369 = 0;
                vector_50.m128_i32[0] = -1;
                vector_51.m128_i32[0] = 1064782791;
                while (vector_52.m128_u64[0] != value_369) {
                    entity_52 = *(uint64 *)&job_entity_4[0].m256_f32[2 * value_369];
                    value_370 = 24LL * value_368;
                    get_entity_script_handle(entity_52, value_370 + nearby_ped_list);
                    if (AT(uint128, nearby_ped_list, value_370) != 0) {
                        value_371 = value_370 + nearby_ped_list;
                        AT(uint16, value_371, 16) = find_catalog_index_of_ped(entity_52);
                        AT(uint16, value_371, 18) = (int)sqrtf(*(float *)&vector_47.m128i_i32[value_369]);
                        AT(uint8, value_371, 20) = *((uint8 *)vector_46.m256_f32 + value_369);
                        AT(uint8, value_371, 21) = 0;
                        score_entity = score_entity_in_view(model_hash_7.m256_f32, entity_52);
                        if (score_entity > vector_51.m128_f32[0]) {
                            vector_49.m128_f32[0] = score_entity;
                            is_entity_visible_native_2 = is_entity_visible_native((uint64 *)value_371);
                            value_372 = is_entity_visible_native_2 == 0;
                            if (is_entity_visible_native_2)
                                vector_51.m128_i32[0] = vector_49.m128_i32[0];
                            value_373 = vector_50.m128_i32[0];
                            if (!value_372)
                                value_373 = value_368;
                            vector_50.m128_i32[0] = value_373;
                        }
                        ++value_368;
                    }
                    ++value_369;
                }
                if (vector_50.m128_i32[0] < 0) {
                    if (peds_long_2e2b38) {
                        peds_long_2e2b38 = 0;
                        value_377 = -1;
                        LOW32(value_376) = 0;
                    LABEL_1398:
                        write_log_line("po: in view %x (%d m)", value_376, value_377);
                    }
                } else {
                    value_374 = vector_50.m128_u32[0];
                    current_nearby_ped_list_2 = nearby_ped_list;
                    value_375 = nearby_ped_list + 24LL * vector_50.m128_u32[0];
                    wide_24 = *(uint128 *)value_375;
                    *(uint64 *)&wide_25 = AT(uint64, value_375, 16);
                    while (value_374 > 0) {
                        --value_374;
                        AT(uint64, value_375, 16) = *(uint64 *)(value_375 - 8);
                        *(uint128 *)value_375 = *(uint128 *)(value_375 - 24);
                        value_375 -= 24;
                    }
                    AT(uint64, current_nearby_ped_list_2, 16) = wide_25;
                    *(uint128 *)current_nearby_ped_list_2 = wide_24;
                    AT(uint8, current_nearby_ped_list_2, 21) = 1;
                    value_376 = *(uint64 *)current_nearby_ped_list_2;
                    if (*(uint64 *)current_nearby_ped_list_2 != peds_long_2e2b38) {
                        peds_long_2e2b38 = *(uint64 *)current_nearby_ped_list_2;
                        value_377 = AT(int16, current_nearby_ped_list_2, 18);
                        goto LABEL_1398;
                    }
                }
                if (value_368 != nearby_ped_count)
                    write_log_line("po: %d nearby peds of %d in %d m", value_368, (uint32)entity_55, zombie_count_setting);
                nearby_ped_count = value_368;
                nearby_list_refresh_flags = 0;
                result = (uint32)menu_frame_counter;
                peds_int_2e2b40 = menu_frame_counter;
                ++game_native_call_count;
            }
        }
    } else if (is_menu_open || nearby_list_refresh_flags) {
        goto LABEL_1305;
    }
    return result;
}

// Runs ped actions such as custom guard models, revive, suicide and animal forms. Careful: this C does not know
// where the original gets kr540_16 from; the ELF uses the exact code.
void update_ped_model_actions(double amount_1) {
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_39, vector_40, vector_41, vector_42,
        vector_43, vector_44, vector_45;
    Vec128 vector_46, vector_47, vector_48, vector_49, vector_50, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57,
        vector_58, vector_59, vector_60;
    Vec128 vector_61, vector_62, vector_63, vector_65, vector_66, vector_67, vector_68;
    Vec256 vector_3;
    bool value_1, value_2, value_5, value_7, j, value_16, value_27, value_46, value_49, value_50, value_51, value_91, entity_16, value_118;
    bool value_126, value_145, value_179;
    int current_protection_target_player, value_6, value_14, ground_height, value_20, ped_health_state, ped_health_state_2, ped_max_health,
        ped_health_state_3, value_29, value_31, value_32, value_33, is_valid_2;
    int value_35, value_40, value_41, value_45, value_47, value_48, current_is_menu_open, current_is_game_input_blocked,
        current_animal_attack_state, current_is_menu_open_2, current_animal_attack_state_2, value_52, ped_model_type_byte, value_54;
    int value_64, value_66, value_68, value_69, value_71, has_anim_dict_loaded, value_76, value_79, item_table_index,
        current_animal_attack_state_3, value_90, is_ped_free_to_target_2, value_93, value_95;
    int value_97, value_99, ped_relationship_group_hash, value_102, value_104, is_playing_menu_animation_2, value_113, value_121, value_125,
        value_129, value_130, value_132, vehicle_max_number, vehicle_max_number_2;
    int current_menu_frame_counter, value_136, value_137, value_140, value_141, value_142, value_146, current_ped_action_done_bits,
        current_menu_frame_counter_2, i2, value_169, current_bodyguard_weapon_hash, value_172, current_bodyguard_model_hash;
    int value_173, write_log_line_3;
    int64 entity_2, entity_3, entity_4, entity_5, value_3, value_4, zero_value, value_8, entity_6, current_tracked_ped_list, value_9,
        game_global_pointer, game_global_pointer_2, i;
    int64 value_12, value_13, current_tracked_ped_list_2, value_15, entity_7, value_21, value_24, entity_8, game_global_pointer_3,
        game_global_pointer_4, ped_4, value_26, ped_5, ped_max_health_2;
    int64 ped_max_health_3, entity_9, value_28, entity_10, value_30, value_38, to_option_index, value_39, value_42, game_global_pointer_5,
        entity_11, entity_12, game_global_pointer_6, game_global_pointer_7;
    int64 value_55, value_56, value_57, value_58, value_60, value_61, value_62, ped_7, value_72, current_bodyguard_count_limit, value_73,
        value_75, entity_13, value_77;
    int64 k, value_78, value_80, m, value_82, explosion, value_86, value_87, value_88, value_89, game_global_pointer_8, entity_14, ped_9,
        value_92;
    int64 game_global_pointer_9, entity_15, value_94, entity_17, entity_18, value_96, game_global_pointer_10, game_global_pointer_11,
        value_98, ped_12, entity_19, entity_20, current_guard_spawned_ped, value_100;
    int64 value_101, value_105, game_global_pointer_12, value_107, value_108, value_109, current_bodyguard_handle_list_2,
        current_bodyguard_handle_list_3, current_bodyguard_handle_list_4, entity_coords_2d, current_bodyguard_handle_list_5, entity_21,
        entity_22, current_bodyguard_handle_list_6;
    int64 kk, value_122, current_bodyguard_handle_list_7, value_133, i1, value_134, nn, current_bodyguard_handle_list_8, value_138,
        value_139, current_bodyguard_handle_list_9, value_147, value_148, value_149;
    int64 current_bodyguard_handle_list_10, value_153, entity_23, current_bodyguard_handle_list_11, current_bodyguard_handle_list_12,
        value_159, value_160, entity_24, value_161, current_bodyguard_handle_list_13, value_162, value_164, value_165, value_166;
    int64 value_167, value_168, value_170, write_log_line_2, value_171, value_174, game_global_pointer_14;
    int128 wide_1, wide_2, current_animal_attacker_ped, current_animal_attacker_ped_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8,
        wide_9, wide_10, wide_11, wide_12;
    int128 wide_13, wide_14, wide_15, current_animal_attacker_ped_4, wide_16, current_guard_spawned_ped_2, model_hash, job_entity;
    uint32 vehicle_seat_occupant, value_10, value_18, atan2, vehicle_seat_occupant_2, value_25, value_34, current_animal_attack_step_count,
        vehicle_seat_occupant_3, value_59, value_65, value_67, value_81, vehicle_seat_occupant_4;
    uint32 vehicle_seat_occupant_5, value_103, vehicle_seat_count, value_150, value_151, frame_time, value_163;
    uint64 ped_2, value_11, value_19, i3, value_23, ped_3, ped_6, value_74, value_83, value_84, ped_8, ped_10, n, ped_11;
    uint64 ii, jj, value_106, value_110, value_112, value_114, value_116, value_117, value_120, value_123, value_127, value_131, value_143,
        value_144;
    uint64 value_152, value_154, mm, value_156, value_157, value_175, value_176;
    double amount_2, control_axis_deadzoned, amount_4, amount_5, amount_24, amount_25, amount_34, amount_35;
    char value_17, value_22, value_43, value_111, value_124, value_128, value_155, is_vehicle_seat_free;
    float amount_3, amount_6, atan2_2, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16, amount_17;
    float amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, atan2_3, amount_26, amount_27, amount_28, amount_29, amount_30,
        amount_31, amount_32;
    float amount_33, amount_36, amount_37, amount_38, amount_39, amount_40, atan2_4;
    int typed_model;
    int32 is_valid, value_37, value_70, value_115, value_119, value_135;
    uint8 value_36, value_44, value_63, value_158;
    int has_free_task_slots_2, are_handles_equal_2, are_handles_equal_3, are_handles_equal_4, is_guard_too_far_2, has_free_task_slots_3;
    int16 value_53;
    int64 value_85;
    Vec128 vector_37, vector_38, vector_51;
    Vec256 vector_64;
    uint32 value_177, value_178;
    Vec256 *pointer_1;
    int64 *pointer_2;
    uint8 *text;
    char *text_2;
    const char *text_3;
    const char *text_4;
    uint8 *text_5;
    uint64 *current_local_player_slot_table;
    Vec256 *pointer_3;
    char **pointer_4;
    char *text_6;
    uint8 *text_7;
    const char *text_8;
    uint32 *pointer_5;
    const char *text_9;
    char *text_10;
    uint8 *text_11;
    void *blocked_reason_text;
    char *text_1;
    uint8 *text_12;
    uint128 *current_protection_detail_members;
    uint8 *text_13;
    uint64 *current_protection_detail_members_2;
    uint64 *current_protection_detail_members_3;
    uint64 *current_protection_detail_members_4;
    char *text_14;
    const char *text_15;
    uint64 *current_bodyguard_handle_list;
    uint64 *pointer_6;
    float *pointer_7;
    const char *text_16;
    uint32 *pointer_8;
    const char *text_17;
    const char *text_18;
    const char *text_19;
    int64 *pointer_9;
    float *game_global_pointer_13;
    float *pointer_10;
    Vec256 buffer_1[12];
    uint8 current_animal_attacker_ped_3[56];
    float *game_global_pointer_15;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    memset_zero(vector_37);
    LOW32(game_global_pointer_15) = pending_ped_effect_action;
    if ((uint32)get_player_position(&model_hash, &value_176)) {
        pending_ped_effect_action = 0;
        if (!peds_byte_2ee764) {
            peds_byte_2ee764 = 1;
            sweep_protection_detail(&model_hash, 3u, 0);
        }
        if (integrity_block_frame && peds_int_2ee768 != integrity_block_frame) {
            peds_int_2ee768 = integrity_block_frame;
            sweep_protection_detail(&model_hash, 3u, 1);
        }
        value_1 = 1;
        if (!int_2ed2d0) {
            if (resize_ride_state)
                value_1 = ped_size_option != 0;
            else
                value_1 = 0;
        }
        current_protection_target_player = 0;
        value_2 = 0;
        if (!integrity_block_frame)
            value_2 = value_1 || is_protection_detail_enabled != 0;
        if (!value_1 && protection_target_player >= 0) {
            if (protection_target_player <= 100)
                current_protection_target_player = protection_target_player;
            else
                current_protection_target_player = 100;
        }
        if (peds_int_2ee838) {
            if (value_2 && are_handles_equal(&model_hash, &swapped_player_ped)) {
                if (peds_int_2ee83c == current_protection_target_player && menu_frame_counter % 0x1Eu != 9)
                    goto LABEL_41;
                goto LABEL_29;
            }
            entity_2 = get_entity_from_handle(&swapped_player_ped);
            if (entity_2) {
                entity_3 = entity_2;
                if (AT(uint8, entity_2, 48) == 3) {
                    restore_visibility_after_swap(entity_2);
                    update_possessed_ped_state(entity_3, 0);
                }
            }
            possession_state = 0;
            peds_int_2ee838 = 0;
            swap_hidden_state = 0;
        }
        if (!value_2)
            goto LABEL_41;
    LABEL_29:
        entity_4 = get_entity_from_handle(&model_hash);
        if (entity_4) {
            entity_5 = entity_4;
            if (AT(uint8, entity_4, 48) == 3) {
                peds_int_2ee838 = 1;
                peds_int_2ee83c = current_protection_target_player;
                swapped_player_ped = model_hash;
                if (!current_protection_target_player) {
                    update_possessed_ped_state(entity_4, 0);
                    if ((call_native_int(NATIVE_IS_ENTITY_VISIBLE, &swapped_player_ped, 2, 0, 0, 0) & 1) == 0)
                        goto LABEL_41;
                    value_3 = game_1A42400(entity_5);
                    if (value_3) {
                        value_4 = value_3;
                        if (!(uint32)is_valid_pointer(value_3) || AT(uint32, value_4, 76))
                            goto LABEL_41;
                        LOW32(possession_state) = 0;
                        zero_value = (uint32)get_zero_value() | 0x48391B8700000000LL;
                    } else {
                        zero_value = 0;
                        LOW32(possession_state) = 1;
                    }
                    swap_hidden_state = zero_value;
                    call_native_int(NATIVE_SET_ENTITY_VISIBLE, &swapped_player_ped, 3, 0, 0, 0);
                    write_log_line("invisible hide direct %d key %x", possession_state, swap_hidden_state);
                    goto LABEL_41;
                }
                restore_visibility_after_swap(entity_4);
                if ((call_native_int(NATIVE_IS_ENTITY_VISIBLE, &model_hash, 2, 0, 0, 0) & 1) != 0)
                    update_possessed_ped_state(entity_5, 255 * current_protection_target_player / 100);
            }
        }
    LABEL_41:
        value_5 = 1;
        if (!peds_int_2eddfc)
            value_5 = is_protection_detail_enabled != 0;
        if ((((uint8)byte_2ee878 | !value_5) & 1) != 0) {
            if (((uint8)byte_2ee878 & !value_5) == 1) {
                if (is_model_option_one_disabled)
                    is_model_option_one_enabled = 0;
                if (is_model_option_two_disabled)
                    is_model_option_two_enabled = 0;
                byte_2ee878 = 0;
            LABEL_55:
                if (!peds_int_2ee858) {
                LABEL_70:
                    if (value_5) {
                        peds_int_2ee858 = 1;
                        last_flagged_player_ped = model_hash;
                        peds_int_2ee860 = return_zero();
                        peds_int_2ee864 = 0;
                        peds_int_2ee85c =
                            (call_native_with_arguments(NATIVE_GET_PED_CONFIG_FLAG, 3u, model_hash, *((int64 *)&model_hash + 1), 57, 0) &
                             1) == 0;
                        call_native_with_arguments(NATIVE_REMOVE_ALL_SHOCKING_EVENTS, 1u, 0, 0, 0, 0);
                        call_native_with_arguments(NATIVE_SET_EVERYONE_IGNORE_PLAYER, 3u, model_hash, *((int64 *)&model_hash + 1), 1, 0);
                    LABEL_72:
                        if (menu_frame_counter % 0x1Eu == 7) {
                            if (peds_int_2ee85c)
                                call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, model_hash, *((int64 *)&model_hash + 1), 57, 1);
                            if ((uint32)return_zero() == peds_int_2ee860)
                                call_native_with_arguments(NATIVE_SET_EVERYONE_IGNORE_PLAYER, 3u, model_hash, *((int64 *)&model_hash + 1),
                                                           1, 0);
                        }
                        call_native_with_arguments(NATIVE_SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME, 0, 0, 0, 0, 0);
                        call_native_with_arguments(NATIVE_SUPPRESS_AGITATION_EVENTS_NEXT_FRAME, 0, 0, 0, 0, 0);
                        value_171 = 0;
                        call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME, 1u, 1, 0, 0, 0);
                    }
                LABEL_78:
                    value_6 = 0;
                    value_7 = 0;
                    if (!peds_int_2eddfc)
                        value_7 = is_protection_detail_enabled == 0;
                    pointer_1 = buffer_1;
                    vector_68 = (Vec128)value_176;
                    LOW32(wide_1) = HIGH32(value_176);
                    DWORD1(wide_1) = HIGH32(value_176);
                    DWORD2(wide_1) = (uint128)value_176 >> 96;
                    HIGH32(wide_1) = DWORD2(wide_1);
                    job_entity = wide_1;
                    while (value_6 < tracked_ped_count) {
                        value_8 = 32LL * value_6;
                        entity_6 = get_entity_from_handle((uint64 *)(value_8 + tracked_ped_list));
                        if (entity_6 && entity_6 == *(uint64 *)(tracked_ped_list + value_8 + 16) &&
                            (pointer_2 = (int64 *)(value_8 + tracked_ped_list),
                             AT(uint32, entity_6, 156) == *(uint32 *)(value_8 + tracked_ped_list + 24))) {
                            get_entity_coords_2d(entity_6, buffer_1[0].m256_f32);
                            if (value_7 || (vector_1 = (Vec128)0x44C80000u, *(uint128 *)vector_3.m256i_i8 = 0x44C80000u,
                                            vector_3.m256i_i64[2] = 0, vector_3.m256i_i64[3] = 0,
                                            (float)((float)((float)(buffer_1[0].m256_f32[0] - vector_68.m128_f32[0]) *
                                                            (float)(buffer_1[0].m256_f32[0] - vector_68.m128_f32[0])) +
                                                    (float)((float)(buffer_1[0].m256_f32[1] - *(float *)&job_entity) *
                                                            (float)(buffer_1[0].m256_f32[1] - *(float *)&job_entity))) >= 1600.0)) {
                                value_171 = 0;
                                call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *pointer_2, pointer_2[1], 0, 0);
                                goto LABEL_89;
                            }
                            ++value_6;
                        } else {
                        LABEL_89:
                            current_tracked_ped_list = tracked_ped_list;
                            value_9 = --tracked_ped_count;
                            value_9 *= 32;
                            wide_2 = *(uint128 *)(tracked_ped_list + value_9 + 16);
                            *(uint128 *)(tracked_ped_list + 32LL * value_6) = AT(uint128, tracked_ped_list, value_9);
                            *(uint128 *)(current_tracked_ped_list + value_8 + 16) = wide_2;
                        }
                    }
                    if (!value_7 && menu_frame_counter % 0xAu == 5) {
                        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
                        game_global_pointer_2 = read_game_global_pointer(GAME_E0ECE80);
                        for (i = 0; i != 5200; i += 104) {
                            *(uint64 *)pointer_1->m256_f32 = get_entity_from_handle((uint64 *)(i + bodyguard_handle_list));
                            pointer_1 = (Vec256 *)((char *)pointer_1 + 8);
                        }
                        vehicle_seat_occupant = 0;
                        value_10 = 0;
                        if (game_global_pointer_2) {
                            value_10 = 4096;
                            if (AT(uint32, game_global_pointer_2, 12) < 0x1000u)
                                value_10 = AT(uint32, game_global_pointer_2, 12);
                        }
                        while (vehicle_seat_occupant < value_10 && tracked_ped_count < 48) {
                            ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                            value_11 = 0;
                            for (j = 0; value_11 <= 0x31 && ped_2 && !j; j = *(uint64 *)&buffer_1[0].m256_f32[2 * value_11++] == ped_2)
                                ;
                            if (!j && ped_2 != 0 && ped_2 != game_global_pointer && AT(uint8, ped_2, 48) == 3) {
                                get_entity_coords_2d(ped_2, (float *)current_animal_attacker_ped_3);
                                if ((float)((float)((float)(*(float *)current_animal_attacker_ped_3 - vector_68.m128_f32[0]) *
                                                    (float)(*(float *)current_animal_attacker_ped_3 - vector_68.m128_f32[0])) +
                                            (float)((float)(*(float *)&current_animal_attacker_ped_3[4] - *(float *)&job_entity) *
                                                    (float)(*(float *)&current_animal_attacker_ped_3[4] - *(float *)&job_entity))) <=
                                    625.0) {
                                    value_12 = game_AC5720(AT(uint32, ped_2, 156));
                                    if ((uint32)is_valid_pointer(value_12)) {
                                        if ((AT(uint8, value_12, 16) & 0x10) == 0) {
                                            value_13 = 32LL * tracked_ped_count;
                                            vector_67.m128_u64[0] = tracked_ped_list;
                                            get_entity_script_handle(ped_2, tracked_ped_list + value_13);
                                            current_tracked_ped_list_2 = tracked_ped_list;
                                            value_14 = tracked_ped_count + 1;
                                            value_15 = 32LL * tracked_ped_count;
                                            *(uint64 *)(tracked_ped_list + value_15 + 16) = ped_2;
                                            *(uint32 *)(current_tracked_ped_list_2 + value_15 + 24) = AT(uint32, ped_2, 156);
                                            tracked_ped_count = value_14;
                                            value_171 = 0;
                                            call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u,
                                                                       *(uint64 *)(vector_67.m128_u64[0] + value_13),
                                                                       *(uint64 *)(vector_67.m128_u64[0] + value_13 + 8), 1, 0);
                                        }
                                    }
                                }
                            }
                            ++vehicle_seat_occupant;
                        }
                    }
                    amount_2 = 0.0;
                    memset(&vector_64, 0, sizeof(vector_64));
                    get_ped_vehicle(&model_hash, current_animal_attacker_ped_3);
                    if (peds_int_2ee890) {
                        value_16 = 0;
                        if (!is_map_switch_streaming && !*(uint64 *)current_animal_attacker_ped_3)
                            value_16 = *(uint64 *)&current_animal_attacker_ped_3[8] == 0;
                    } else {
                        value_16 = 0;
                    }
                    if (is_player_model_hidden) {
                        if (!value_16 || !are_handles_equal(&model_hash, &peds_block_2ee8a8)) {
                            if (get_entity_from_handle(&peds_block_2ee8a8))
                                freeze_ped_without_collision((int64 *)&peds_block_2ee8a8, 0);
                            is_player_model_hidden = 0;
                            goto LABEL_124;
                        }
                    LABEL_126:
                        entity_7 = get_entity_from_handle(&model_hash);
                        if (entity_7 && (AT(uint8, entity_7, 49) & 4) == 0) {
                            value_171 = 0;
                            call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u, model_hash,
                                                       *((int64 *)&model_hash + 1), 0, 0);
                        }
                        if (!(uint32)teleport_state) {
                            vector_4 = (Vec128)value_177;
                            value_171 = 0;
                            value_17 = 0;
                            vector_67.m128_i32[0] = value_177;
                            LOW32(amount_3) = call_native_with_arguments(NATIVE_GET_FRAME_TIME, 0, 0, 0, 0, 0);
                            *(double *)vector_4.m128_u64 = AS(double, read_control_axis_deadzoned(1301263553));
                            vector_65 = vector_4;
                            control_axis_deadzoned = AS(double, read_control_axis_deadzoned(4255658384LL));
                            if (vector_65.m128_f32[0] != 0.0 || *(float *)&control_axis_deadzoned != 0.0) {
                                if ((float)((float)((float)(vector_68.m128_f32[0] - *(float *)&ped_action_last_position) *
                                                    (float)(vector_68.m128_f32[0] - *(float *)&ped_action_last_position)) +
                                            (float)((float)(*(float *)&job_entity - *((float *)&ped_action_last_position + 1)) *
                                                    (float)(*(float *)&job_entity - *((float *)&ped_action_last_position + 1)))) >=
                                    0.00039999999) {
                                    value_17 = 0;
                                } else {
                                    vector_5 = (Vec128)(*(uint64 *)GAME_DC26980);
                                    LOW32(value_19) = vector_65.m128_i32[0];
                                    HIGH32(value_19) = vector_65.m128_i32[0] ^ 0x80000000;
                                    vector_5.m128_i32[1] = (*(uint64 *)GAME_DC26984);
                                    vector_6.m128_i32[0] = LOW32(control_axis_deadzoned) ^ 0x80000000;
                                    vector_6.m128_i32[1] = vector_6.m128_i32[0];
                                    vector_6.m128_i32[2] = vector_6.m128_i32[0];
                                    vector_6.m128_i32[3] = vector_6.m128_i32[0];
                                    vector_7.m128_i32[0] = sqrtf((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) +
                                                                 (float)((*(uint64 *)GAME_DC26984) * (*(uint64 *)GAME_DC26984)));
                                    vector_7.m128_i32[1] = vector_7.m128_i32[0];
                                    vector_7.m128_i32[2] = vector_7.m128_i32[0];
                                    vector_7.m128_i32[3] = vector_7.m128_i32[0];
                                    LOW8(value_18) = vector_7.m128_f32[0] > 0.0099999998;
                                    vector_8 = v_blendvps((Vec128)0x3F80000000000000uLL, v_divps(vector_5, vector_7),
                                                          (Vec128)v_pslld(v_pbroadcastb((Vec128)value_18), 31));
                                    vector_9 =
                                        v_fmadd213ps(vector_6, vector_8, v_mulps((Vec128)value_19, v_shufps(vector_8, vector_8, 225)));
                                    if ((v_cmpltss((Vec128)0LL, (Vec128)LOW32(amount_3)).m128_u8[0] &
                                         v_cmpless((Vec128)LOW32(amount_3), (Vec128)0x3DCCCCCDu).m128_u8[0] & 1) != 0)
                                        vector_10.m128_f32[0] = amount_3 * 5.0;
                                    else
                                        vector_10.m128_i32[0] = 1042983595;
                                    vector_10.m128_i32[1] = vector_10.m128_i32[0];
                                    vector_10.m128_i32[2] = vector_10.m128_i32[0];
                                    vector_10.m128_i32[3] = vector_10.m128_i32[0];
                                    LOW32(amount_4) = vector_9.m128_i32[1];
                                    HIGH32(amount_4) = vector_9.m128_i32[1];
                                    vector_68 = v_fmadd231ps(vector_68, vector_9, vector_10);
                                    *(float *)&atan2 =
                                        AS(float, compute_atan2(AS(vec_f4, *(double *)vector_9.m128_u64), AS(vec_f4, amount_4)));
                                    *(uint128 *)buffer_1[0].m256_f32 = model_hash;
                                    *(uint64 *)&buffer_1[0].m256_f32[4] = atan2;
                                    call_native_guarded(NATIVE_SET_ENTITY_HEADING, buffer_1, 3u, &vector_64);
                                    value_17 = 1;
                                }
                            }
                            LOW32(amount_5) = vector_68.m128_i32[1];
                            HIGH32(amount_5) = vector_68.m128_i32[1];
                            ground_height = get_ground_height_at(&current_animal_attacker_ped_4, *(double *)vector_68.m128_u64, amount_5,
                                                                 vector_67.m128_f32[0] + -0.40000001);
                            vector_11 = (Vec128)vector_67.m128_u32[0];
                            vector_12 = (Vec128)vector_67.m128_u32[0];
                            if (ground_height == 2) {
                                vector_13 = (Vec128)vector_67.m128_u32[0];
                                vector_13.m128_f32[0] = vector_67.m128_f32[0] + -0.5;
                                vector_12 = vector_13;
                                vector_12.m128_i32[0] = maxf(vector_67.m128_f32[0] + -0.5, *(float *)&current_animal_attacker_ped_4 + 1.0);
                            }
                            vector_14 = vector_12;
                            vector_14.m128_f32[0] = vector_12.m128_f32[0] - vector_67.m128_f32[0];
                            vector_11.m128_f32[0] = vector_67.m128_f32[0] - vector_12.m128_f32[0];
                            vector_1 = v_cmpltss((Vec128)0x3CF5C28Fu, vector_11);
                            *(Vec128 *)vector_3.m256i_i8 = vector_1;
                            vector_3.m256i_i64[2] = 0;
                            vector_3.m256i_i64[3] = 0;
                            if ((((uint8)(v_cmpltss((Vec128)0x3CF5C28Fu, vector_14).m128_u8[0] | vector_1.m128_i8[0]) | (uint8)value_17) &
                                 1) != 0) {
                                vector_1 = vector_68;
                                *(Vec128 *)vector_3.m256i_i8 = vector_68;
                                vector_3.m256i_i64[2] = 0;
                                vector_3.m256i_i64[3] = 0;
                                *(uint128 *)buffer_1[0].m256_f32 = model_hash;
                                *(uint128 *)buffer_1[1].m256_f32 = 1u;
                                *(uint128 *)&buffer_1[1].m256_f32[4] = 0u;
                                *(uint64 *)&buffer_1[0].m256_f32[4] = vector_68.m128_u64[0];
                                *(uint64 *)&buffer_1[0].m256_f32[6] = vector_12.m128_u32[0];
                                call_native_guarded(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, buffer_1, 8u, &vector_64);
                            }
                            amount_2 = *(double *)vector_68.m128_u64;
                            ped_action_last_position = vector_68.m128_u64[0];
                        }
                    } else {
                    LABEL_124:
                        if (value_16) {
                            freeze_ped_without_collision((int64 *)&model_hash, 1);
                            amount_2 = *(double *)&model_hash;
                            is_player_model_hidden = 1;
                            peds_block_2ee8a8 = model_hash;
                            ped_action_last_position = vector_68.m128_u64[0];
                            goto LABEL_126;
                        }
                    }
                    if (ghost_mode_stage | (uint32)game_global_pointer_15 ^ 5) {
                        if (!ghost_mode_stage)
                            goto LABEL_156;
                    } else {
                        saved_invincibility_switch = is_player_control_blocked;
                        saved_invisibility_switch = is_invisibility_enabled;
                        is_invisibility_enabled = 0;
                        is_player_control_blocked = 0;
                        ghost_mode_stage = 1;
                        ghost_mode_frame_count = 0;
                    }
                    value_171 = 0;
                    value_20 = 2;
                    ped_health_state =
                        call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, model_hash, *((int64 *)&model_hash + 1), 0, 0);
                    if (((ghost_mode_stage == 1) & ((uint32)++ghost_mode_frame_count >= 2)) == 1) {
                        if (ped_health_state > 4 ||
                            (*(uint128 *)buffer_1[0].m256_f32 = model_hash, amount_2 = 0.0, memset(&buffer_1[0].m256_f32[4], 0, 40),
                             memset(current_animal_attacker_ped_3, 0, 32),
                             call_native_guarded(NATIVE_SET_ENTITY_HEALTH, buffer_1, 7u, current_animal_attacker_ped_3),
                             (uint32)ghost_mode_frame_count >= 0x1F)) {
                            write_log_line("suicide: state %d", ped_health_state);
                        LABEL_155:
                            ghost_mode_stage = value_20;
                        }
                    } else if (ghost_mode_stage == 2 && ((uint32)ghost_mode_frame_count >= 0x5B && ped_health_state == 0 ||
                                                         ghost_mode_frame_count > (uint32)(900 * script_time_offset_level + 1800))) {
                        is_player_control_blocked = (is_player_control_blocked | saved_invincibility_switch) != 0;
                        value_20 = 0;
                        is_invisibility_enabled = (is_invisibility_enabled | saved_invisibility_switch) != 0;
                        goto LABEL_155;
                    }
                LABEL_156:
                    if ((uint32)game_global_pointer_15 == 12) {
                        if (!((is_ped_control_taken != 0) | is_ped_action_allowed_flag & 1)) {
                            if ((*(uint64 *)GAME_C7757FC)) {
                                text = translate_text("Bodyguard model (e.g. cs_tal_kb)");
                                if (show_two_line_text(text, 0)) {
                                    is_ped_action_allowed_flag = 1;
                                    goto LABEL_216;
                                }
                            }
                        }
                        text_2 = "The game's keyboard is busy";
                    LABEL_215:
                        text_5 = translate_text(text_2);
                        show_refusal_message(text_5);
                    LABEL_216:
                        entity_9 = get_entity_from_handle(&model_hash);
                        if (entity_9)
                            value_28 = AT(uint64, entity_9, 32);
                        else
                            value_28 = 0;
                        is_valid = is_valid_pointer(value_28);
                        if (is_valid && AT(uint32, value_28, 612) != -156825994) {
                            LOW8(is_valid) = peds_int_2cb060 != 0;
                            vector_65.m128_i32[0] = is_valid;
                        } else {
                            vector_65.m128_i32[0] = 0;
                        }
                        entity_10 = get_entity_from_handle(&model_hash);
                        value_29 = 0;
                        if (entity_10)
                            value_30 = AT(uint64, entity_10, 32);
                        else
                            value_30 = 0;
                        value_31 = 512;
                        value_32 = peds_int_2ee8e4;
                        value_33 = peds_int_2ee8e0;
                        peds_int_2ee8e4 = pressed_pad_buttons & 0x200;
                        if (!is_menu_open)
                            value_29 = pressed_pad_buttons & 0x200;
                        peds_int_2ee8e0 = value_29;
                        if (peds_data_2cec60) {
                            peds_data_2cec60 = 0;
                            vector_63.m128_i32[0] = 512;
                        } else {
                            value_31 = pressed_pad_buttons & 0x200 & ~value_32;
                            vector_63.m128_i32[0] = value_29 & ~value_33;
                        }
                        is_valid_2 = is_valid_pointer(value_30);
                        if (is_valid_2)
                            value_34 = AT(uint32, value_30, 612);
                        else
                            value_34 = 0;
                        value_35 = value_34;
                        value_36 = is_valid_2 & (value_34 != -156825994);
                        value_37 = value_36;
                        vector_68.m128_i32[0] = value_36;
                        if (peds_int_2cb0a0 != value_36) {
                            peds_int_2cb0a0 = value_36;
                            write_log_line("animal check: ped %x model info %x species %x -> animal %d", entity_10, value_30, value_34,
                                           value_36, amount_2);
                            value_37 = vector_68.m128_i32[0];
                        }
                        vector_67.m128_u64[0] = entity_10;
                        *(uint64 *)&job_entity = value_30;
                        if (value_37 && value_30 != peds_long_2ee8f0) {
                            value_38 = value_30;
                            current_animal_attack_step_count = animal_attack_step_count;
                            to_option_index = 0;
                            ++animal_attack_step_count;
                            value_39 = AT(uint64, value_38, 96);
                            current_local_player_slot_table = (uint64 *)local_player_slot_table;
                            while (to_option_index != 2492) {
                                if (*current_local_player_slot_table == value_39) {
                                    memset(buffer_1, 0, 81);
                                    if (!copy_catalog_label(buffer_1, 4u, to_option_index)) {
                                        if (current_animal_attack_step_count <= 0x59) {
                                            animal_attack_chosen_index = -1;
                                            value_30 = job_entity;
                                            goto LABEL_259;
                                        }
                                        LOW8(buffer_1[0].m256_f32[0]) = 0;
                                    }
                                    goto LABEL_247;
                                }
                                ++to_option_index;
                                current_local_player_slot_table = (uint64 *)((char *)current_local_player_slot_table + 12);
                            }
                            memset(buffer_1, 0, 81);
                        LABEL_247:
                            value_40 = 11;
                            value_41 = 1;
                            while (1) {
                                if (value_40 < 0) {
                                    value_45 = value_41;
                                    write_log_line("animal kind: model %d '%s' -> %s", to_option_index, (const char *)buffer_1,
                                                   (&peds_pointer_224ab0)[value_41]);
                                    animal_attack_chosen_index = value_45;
                                    value_46 = value_45 < 0;
                                    value_30 = job_entity;
                                    if (!value_46) {
                                        animal_attack_step_count = 0;
                                        peds_long_2ee8f0 = job_entity;
                                    }
                                    break;
                                }
                                pointer_3 = buffer_1;
                                pointer_4 = &(&peds_pointer_224ae0)[2 * (uint32)value_40];
                            LABEL_250:
                                if (!LOW8(pointer_3->m256_f32[0]))
                                    goto LABEL_256;
                                value_42 = 0;
                                while (1) {
                                    value_43 = (*pointer_4)[value_42];
                                    if (!value_43)
                                        break;
                                    value_44 = *((uint8 *)pointer_3->m256_f32 + value_42++);
                                    if ((value_44 | 0x20) != value_43) {
                                        pointer_3 = (Vec256 *)((char *)pointer_3 + 1);
                                        goto LABEL_250;
                                    }
                                }
                                value_41 = *((uint32 *)pointer_4 + 2);
                            LABEL_256:
                                --value_40;
                            }
                        }
                    LABEL_259:
                        value_47 = value_31;
                        if (value_31 && value_36) {
                            value_48 = peds_int_2cb060;
                            current_is_menu_open = is_menu_open;
                            current_is_game_input_blocked = is_game_input_blocked;
                            current_animal_attack_state = animal_attack_state;
                            has_free_task_slots_2 = has_free_task_slots();
                            current_is_menu_open_2 = current_is_menu_open;
                            value_30 = job_entity;
                            write_log_line("animal press %x: toggle %d menu open %d ui %d busy %d task room %d", value_47, value_48,
                                           current_is_menu_open_2, current_is_game_input_blocked, current_animal_attack_state,
                                           has_free_task_slots_2);
                        } else if (value_31 && (uint32)(menu_frame_counter - peds_int_2ee8e8) >= 0x385) {
                            peds_int_2ee8e8 = menu_frame_counter;
                            write_log_line("animal press %x ignored: not an animal (species %x)", value_31, value_35);
                        }
                        game_global_pointer_5 = read_game_global_pointer(GAME_B4F6398);
                        entity_11 = get_entity_from_handle(&animal_attacker_ped);
                        vector_15.m128_u64[0] = 0;
                        memset(&vector_64, 0, sizeof(vector_64));
                        current_animal_attack_state_2 = 0;
                        value_49 = 0;
                        if (entity_11 != 0 && game_global_pointer_5 != 0)
                            value_49 = *(uint8 *)(game_global_pointer_5 + (AT(uint32, entity_11, 156) & 0x1FFFF)) >= 5u;
                        if (!animal_attack_state)
                            goto LABEL_295;
                        if (!vector_68.m128_i32[0]) {
                            text_6 = "not an animal";
                            goto LABEL_280;
                        }
                        if (!is_menu_open) {
                            text_6 = "cancel";
                            value_50 = entity_11 != 0;
                            value_51 = _bittest(&pressed_pad_buttons, 0xDu);
                            if (!value_51)
                                text_6 = "gone";
                            if (value_50 && !value_51)
                                goto LABEL_276;
                        LABEL_280:
                            text_7 = translate_text(text_6);
                            if (!text_7) {
                                current_animal_attack_state_2 = animal_attack_state;
                                goto LABEL_295;
                            }
                            LOW32(text_8) = (uint32)text_7;
                            goto LABEL_282;
                        }
                        if (!entity_11) {
                            text_6 = "gone";
                            goto LABEL_280;
                        }
                    LABEL_276:
                        if ((uint32)(menu_frame_counter - animal_attack_started_at) > 0xF0) {
                            text_6 = "8 s";
                            goto LABEL_280;
                        }
                        current_animal_attack_state_2 = animal_attack_state;
                        if (animal_attack_state < 3 && value_49) {
                            text_6 = "target down";
                            goto LABEL_280;
                        }
                    LABEL_295:
                        value_56 = 8LL * animal_attack_type;
                        value_57 = data_279cb0[value_56];
                        pointer_5 = &data_279cb0[value_56];
                        if (current_animal_attack_state_2 == 1) {
                            value_58 = 8LL * (peds_int_2ee908 != 0) + 4;
                            job_entity = pointer_5[5];
                            get_entity_coords(&animal_attacker_ped, &wide_14);
                            vector_1 = (Vec128)value_176;
                            *(uint128 *)vector_3.m256i_i8 = value_176;
                            vector_3.m256i_i64[2] = 0;
                            vector_3.m256i_i64[3] = 0;
                            vector_15 = v_subps((Vec128)(uint64)wide_14, (Vec128)value_176);
                            vector_16.m128_i32[0] = vector_15.m128_i32[1];
                            *(uint64 *)((char *)vector_16.m128_u64 + 4) = JOIN64(vector_15.m128_u32[3], vector_15.m128_u32[1]);
                            vector_16.m128_i32[3] = vector_15.m128_i32[3];
                            vector_17 = vector_16;
                            vector_17.m128_f32[0] = sqrtf((float)(vector_15.m128_f32[0] * vector_15.m128_f32[0]) +
                                                          (float)(vector_16.m128_f32[0] * vector_16.m128_f32[0])) +
                                                    0.001;
                            vector_68 = vector_17;
                            if (peds_int_2ee90c) {
                                value_59 = menu_frame_counter - animal_attack_started_at;
                                vector_15.m128_i32[1] = DWORD1(job_entity);
                                value_60 = (uint32)(menu_frame_counter - animal_attack_started_at);
                                vector_15.m128_f32[0] = *(float *)&job_entity + 0.60000002;
                                if (!((menu_frame_counter - animal_attack_started_at) % 0xFu)) {
                                    *(float *)&job_entity = *(float *)&job_entity + 0.60000002;
                                    write_log_line("animal charge frame %d: %d dm", menu_frame_counter - animal_attack_started_at,
                                                   (int64)(float)(vector_17.m128_f32[0] * 10.0) |
                                                       ((int64)(float)(vector_17.m128_f32[0] * 10.0) >> 63) &
                                                           (int64)(float)((float)(vector_17.m128_f32[0] * 10.0) - 9.223372e18));
                                    vector_15.m128_u64[0] = (uint32)job_entity;
                                    vector_17.m128_i32[0] = vector_68.m128_i32[0];
                                }
                                if (value_59 >= 0x79 || vector_15.m128_f32[0] >= vector_17.m128_f32[0]) {
                                    LOW32(job_entity) = vector_15.m128_i32[0];
                                    call_native_with_arguments(NATIVE_CLEAR_PED_TASKS, 4u, model_hash, *((int64 *)&model_hash + 1), 0, 0);
                                    vector_15.m128_i32[1] = vector_68.m128_i32[1];
                                    peds_int_2ee90c = 0;
                                    text_9 = "animal charge: %d dm after %d frames, slide the rest";
                                    vector_15.m128_f32[0] = vector_68.m128_f32[0] * 10.0;
                                    if (*(float *)&job_entity >= vector_68.m128_f32[0])
                                        text_9 = "animal charge reached it at %d dm after %d frames";
                                    value_61 = (int64)vector_15.m128_f32[0];
                                    vector_15.m128_f32[0] = vector_15.m128_f32[0] - 9.223372e18;
                                    write_log_line(text_9, value_61 | (value_61 >> 63) & (int64)vector_15.m128_f32[0], value_60);
                                }
                            } else {
                                vector_62 = (Vec128)value_176;
                                vector_57 = vector_16;
                                vector_63 = vector_15;
                                atan2_2 = AS(float, compute_atan2(AS(vec_f4, *(double *)vector_15.m128_u64),
                                                                  AS(vec_f4, *(double *)vector_16.m128_u64)));
                                vector_18.m128_i32[0] = vector_68.m128_i32[0];
                                vector_18.m128_i32[1] = vector_68.m128_i32[0];
                                vector_18.m128_i32[2] = vector_68.m128_i32[0];
                                vector_18.m128_i32[3] = vector_68.m128_i32[0];
                                vector_61.m128_f32[0] = atan2_2;
                                vector_1 = (Vec128)model_hash;
                                *(uint128 *)vector_3.m256i_i8 = model_hash;
                                vector_3.m256i_i64[2] = 0;
                                vector_3.m256i_i64[3] = 0;
                                *(uint128 *)current_animal_attacker_ped_3 = model_hash;
                                *(uint64 *)&current_animal_attacker_ped_3[16] = LOW32(atan2_2);
                                vector_60 = v_divps(vector_63, vector_18);
                                call_native_guarded(NATIVE_SET_ENTITY_HEADING, current_animal_attacker_ped_3, 3u, &vector_64);
                                has_anim_dict_loaded = call_native_one_argument(NATIVE_HAS_ANIM_DICT_LOADED, value_57);
                                value_72 = *(uint32 *)((char *)pointer_5 + value_58 + 4);
                                vector_15.m128_i32[1] = DWORD1(job_entity);
                                vector_15.m128_f32[0] = *(float *)&job_entity + peds_data_242998[value_72 == 0];
                                if (vector_68.m128_f32[0] <= vector_15.m128_f32[0]) {
                                    if (has_anim_dict_loaded) {
                                        value_86 = value_58;
                                        if (*(uint32 *)((char *)pointer_5 + value_58 + 4)) {
                                            vector_67.m128_u64[0] = (uint64)pointer_5;
                                            current_animal_attacker_ped_4 = animal_attacker_ped;
                                            *(uint128 *)buffer_1[0].m256_f32 = animal_attacker_ped;
                                            *(uint64 *)&wide_16 = 1;
                                            *(uint128 *)buffer_1[1].m256_f32 = 1u;
                                            *(uint128 *)&buffer_1[1].m256_f32[4] = 0u;
                                            if (!peds_int_2ee908)
                                                vector_61.m128_i32[0] =
                                                    AS(int,
                                                       compute_atan2(AS(vec_f4, AS_DOUBLE(vector_63.m128_u64[0] ^ 0x8000000080000000LL)),
                                                                     AS(vec_f4, AS_DOUBLE(vector_57.m128_u64[0] ^ 0x8000000080000000LL))));
                                            call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, &current_animal_attacker_ped_4,
                                                                3u, &vector_64);
                                            vector_20.m128_i32[0] = job_entity;
                                            vector_20.m128_i32[1] = job_entity;
                                            vector_20.m128_i32[2] = job_entity;
                                            vector_20.m128_i32[3] = job_entity;
                                            *(Vec128 *)&buffer_1[0].m256_f32[4] =
                                                v_movlhps(v_fmadd213ps(vector_20, vector_60, vector_62), (Vec128)DWORD2(wide_14));
                                            call_native_guarded(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, buffer_1, 8u, &vector_64);
                                            *(uint128 *)current_animal_attacker_ped_3 = animal_attacker_ped;
                                            *(uint32 *)&current_animal_attacker_ped_3[16] = vector_61.m128_i32[0];
                                            call_native_guarded(NATIVE_SET_ENTITY_HEADING, current_animal_attacker_ped_3, 3u, &vector_64);
                                            play_animation_default(&animal_attacker_ped, (uint32)value_57, (uint32)value_72, 2);
                                            pointer_5 = (uint32 *)vector_67.m128_u64[0];
                                            value_86 = value_58;
                                        }
                                        value_87 = *(uint32 *)((char *)pointer_5 + value_86);
                                        play_animation_default(&model_hash, (uint32)value_57, (uint32)value_87, 0);
                                        animal_attack_state = 2;
                                        text_14 = "back";
                                        vector_15.m128_i32[1] = vector_68.m128_i32[1];
                                        vector_15.m128_f32[0] = vector_68.m128_f32[0] * 10.0;
                                        animal_attack_step_started_at = menu_frame_counter;
                                        if (!peds_int_2ee908)
                                            text_14 = "front";
                                        value_88 = (int64)vector_15.m128_f32[0];
                                        vector_15.m128_f32[0] = vector_15.m128_f32[0] - 9.223372e18;
                                        write_log_line("animal clips %x/%x on player, %x on target (%s, %s) at %d dm", value_57, value_87,
                                                       value_72, (&peds_pointer_224ab0)[animal_attack_type], text_14,
                                                       value_88 | (value_88 >> 63) & (int64)vector_15.m128_f32[0]);
                                    } else if (menu_frame_counter - animal_attack_started_at == 60) {
                                        write_log_line("animal attack: dict %x not loaded after 60 frames", value_57);
                                    }
                                } else {
                                    *(uint128 *)buffer_1[0].m256_f32 = model_hash;
                                    vector_19.m128_i32[0] = minf(vector_68.m128_f32[0] - vector_15.m128_f32[0], 0.30000001);
                                    vector_19.m128_i32[1] = vector_19.m128_i32[0];
                                    vector_19.m128_i32[2] = vector_19.m128_i32[0];
                                    vector_19.m128_i32[3] = vector_19.m128_i32[0];
                                    *(uint128 *)buffer_1[1].m256_f32 = 1u;
                                    *(uint128 *)&buffer_1[1].m256_f32[4] = 0u;
                                    vector_15 = v_movlhps(v_fmadd213ps(vector_19, vector_60, vector_62), (Vec128)value_177);
                                    *(Vec128 *)&buffer_1[0].m256_f32[4] = vector_15;
                                    call_native_guarded(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, buffer_1, 8u, &vector_64);
                                }
                            }
                            goto LABEL_283;
                        }
                        if (current_animal_attack_state_2 <= 1) {
                            if (vector_68.m128_i32[0] && peds_int_2cb060 && vector_63.m128_i32[0] && has_free_task_slots()) {
                                if (peds_long_2ee8f0 == value_30) {
                                    wide_3 = *(uint32 *)(vector_67.m128_u64[0] + 84);
                                    vector_62.m128_i32[0] = *(uint32 *)(vector_67.m128_u64[0] + 80);
                                    vector_60.m128_i32[0] = wide_3;
                                    game_global_pointer_8 = read_game_global_pointer(GAME_E0ECE80);
                                    entity_14 = get_entity_from_handle(&new_player_ped_handle);
                                    vehicle_seat_occupant_4 = 0;
                                    value_90 = 0;
                                    vector_68.m128_u64[0] = get_entity_from_handle(&target_player_ped_handle);
                                    if (game_global_pointer_8) {
                                        value_90 = 4096;
                                        if (AT(uint32, game_global_pointer_8, 12) < 0x1000u)
                                            value_90 = AT(uint32, game_global_pointer_8, 12);
                                    }
                                    vector_15.m128_u64[0] = (uint32)value_176;
                                    vector_1 = (Vec128)HIGH32(value_176);
                                    *(uint128 *)vector_3.m256i_i8 = HIGH32(value_176);
                                    vector_3.m256i_i64[2] = 0;
                                    vector_3.m256i_i64[3] = 0;
                                    vector_63.m128_u64[0] = 0;
                                    vector_57.m128_i32[0] = HIGH32(value_176);
                                    vector_61.m128_i32[0] = value_176;
                                    LOW32(job_entity) = 1115684864;
                                    while (value_90 != vehicle_seat_occupant_4) {
                                        ped_8 = get_ped_by_pool_index(vehicle_seat_occupant_4);
                                        if (ped_8) {
                                            ped_9 = ped_8;
                                            if (ped_8 != vector_67.m128_u64[0] && ped_8 != entity_14 && ped_8 != vector_68.m128_u64[0] &&
                                                AT(uint8, ped_8, 48) == 3 &&
                                                (!game_global_pointer_5 ||
                                                 *(uint8 *)(game_global_pointer_5 + (AT(uint32, ped_8, 156) & 0x1FFFF)) <= 4u)) {
                                                get_entity_coords_2d(ped_8, buffer_1[0].m256_f32);
                                                vector_21 = (Vec128)LOW32(buffer_1[0].m256_f32[1]);
                                                vector_21.m128_f32[0] = buffer_1[0].m256_f32[1] - vector_57.m128_f32[0];
                                                vector_1 = vector_21;
                                                vector_1.m128_f32[0] = vector_21.m128_f32[0] * vector_21.m128_f32[0];
                                                amount_17 = (float)((float)(buffer_1[0].m256_f32[0] - vector_61.m128_f32[0]) *
                                                                    vector_62.m128_f32[0]) +
                                                            (float)((float)(buffer_1[0].m256_f32[1] - vector_57.m128_f32[0]) *
                                                                    vector_60.m128_f32[0]);
                                                vector_1.m128_f32[0] = (float)((float)(buffer_1[0].m256_f32[0] - vector_61.m128_f32[0]) *
                                                                               (float)(buffer_1[0].m256_f32[0] - vector_61.m128_f32[0])) +
                                                                       vector_1.m128_f32[0];
                                                *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                vector_3.m256i_i64[2] = 0;
                                                vector_3.m256i_i64[3] = 0;
                                                if (amount_17 <= 0.0 ||
                                                    (float)(amount_17 * amount_17) <= (float)(vector_1.m128_f32[0] * 0.25)) {
                                                    vector_1.m128_f32[0] = vector_1.m128_f32[0] * 4.0;
                                                    *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                    vector_3.m256i_i64[2] = 0;
                                                    vector_3.m256i_i64[3] = 0;
                                                }
                                                vector_15.m128_u64[0] = (uint32)job_entity;
                                                if (*(float *)&job_entity > vector_1.m128_f32[0]) {
                                                    value_178 = vector_1.m128_i32[0];
                                                    is_ped_free_to_target_2 = is_ped_free_to_target(ped_9, &model_hash);
                                                    vector_15.m128_u64[0] = value_178;
                                                    value_91 = is_ped_free_to_target_2 == 0;
                                                    ped_10 = vector_63.m128_u64[0];
                                                    if (value_91)
                                                        ped_10 = ped_9;
                                                    vector_63.m128_u64[0] = ped_10;
                                                    if (!value_91)
                                                        vector_15.m128_u64[0] = (uint32)job_entity;
                                                    LOW32(job_entity) = vector_15.m128_i32[0];
                                                }
                                            }
                                        }
                                        ++vehicle_seat_occupant_4;
                                    }
                                    value_92 = vector_63.m128_u64[0];
                                    if (vector_63.m128_u64[0]) {
                                        get_entity_script_handle(vector_63.m128_i64[0], &animal_attacker_ped);
                                        get_entity_coords_2d(value_92, (float *)&wide_14);
                                        peds_int_2ee908 =
                                            (float)((float)((float)(*(float *)&wide_14 - *(float *)&value_176) * AT(float, value_92, 80)) +
                                                    (float)((float)(*((float *)&wide_14 + 1) - *((float *)&value_176 + 1)) *
                                                            AT(float, value_92, 84))) > 0.0;
                                        animal_attack_type = animal_attack_chosen_index;
                                        animal_attack_state = 1;
                                        value_93 = data_279cb0[8 * animal_attack_chosen_index];
                                        animal_attack_started_at = menu_frame_counter;
                                        call_native_one_argument(NATIVE_REQUEST_ANIM_DICT, value_93);
                                        peds_int_2ee90c = 1;
                                        *(uint128 *)buffer_1[0].m256_f32 = model_hash;
                                        *(uint128 *)&buffer_1[0].m256_f32[4] = animal_attacker_ped;
                                        *(uint128 *)buffer_1[1].m256_f32 = 0u;
                                        call_native_guarded(NATIVE_TASK_COMBAT_ANIMAL_CHARGE_PED, buffer_1, 6u, &vector_64);
                                        current_animal_attacker_ped_4 = animal_attacker_ped;
                                        memset(current_animal_attacker_ped_3, 0, 32);
                                        call_native_guarded(NATIVE_GET_ENTITY_HEALTH, &current_animal_attacker_ped_4, 2u,
                                                            current_animal_attacker_ped_3);
                                        write_log_line("animal charge given, target health %d", *(uint32 *)current_animal_attacker_ped_3);
                                        vector_15.m128_i32[1] = vector_2.m128_i32[1];
                                        text_15 = "from behind";
                                        amount_18 = sqrtf(*(float *)&job_entity) * 10.0;
                                        vector_15.m128_f32[0] = amount_18 - 9.223372e18;
                                        if (!peds_int_2ee908)
                                            text_15 = "from the front";
                                        write_log_line("animal attack %x at %d dm: %s, dict %x, %s", (uint64)animal_attacker_ped,
                                                       (int64)amount_18 |
                                                           ((int64)amount_18 >> 63) & (int64)(float)(amount_18 - 9.223372e18),
                                                       (&peds_pointer_224ab0)[animal_attack_chosen_index],
                                                       data_279cb0[8 * animal_attack_chosen_index], text_15, value_171);
                                    } else {
                                        write_log_line("animal attack: nobody in front", *(double *)vector_15.m128_u64);
                                    }
                                } else {
                                    write_log_line("animal attack: model name not in yet", 0.0);
                                }
                            }
                        } else {
                            value_62 = pointer_5[2 * (peds_int_2ee908 != 0) + 1];
                            vector_67.m128_u64[0] = (uint64)&data_279cb0[value_56];
                            *(uint64 *)&job_entity = 8LL * (peds_int_2ee908 != 0) + 4;
                            vector_68.m128_i32[0] = get_animation_progress(&model_hash, value_57, value_62);
                            *(uint128 *)buffer_1[0].m256_f32 = model_hash;
                            *(uint64 *)&buffer_1[0].m256_f32[4] = value_57;
                            *(uint64 *)&buffer_1[0].m256_f32[6] = value_62;
                            vector_15.m128_u64[0] = 0;
                            *(uint64 *)buffer_1[1].m256_f32 = 1;
                            memset(current_animal_attacker_ped_3, 0, 32);
                            call_native_guarded(NATIVE_IS_ENTITY_PLAYING_ANIM, buffer_1, 5u, current_animal_attacker_ped_3);
                            value_63 = current_animal_attacker_ped_3[0];
                            value_64 = menu_frame_counter - animal_attack_step_started_at;
                            if (!((menu_frame_counter - animal_attack_step_started_at) % 10)) {
                                vector_15.m128_u64[0] = vector_68.m128_u32[0];
                                vector_15.m128_f32[0] = vector_68.m128_f32[0] * 100.0;
                                value_65 = *(uint32 *)(vector_67.m128_u64[0] + job_entity + 4);
                                value_66 = (int)(float)(vector_68.m128_f32[0] * 100.0);
                                if (value_65) {
                                    value_67 = value_57;
                                    value_68 = (int)(float)(vector_68.m128_f32[0] * 100.0);
                                    vector_15.m128_f32[0] = get_animation_progress(&animal_attacker_ped, value_67, value_65) * 100.0;
                                    value_66 = value_68;
                                    value_69 = (int)vector_15.m128_f32[0];
                                } else {
                                    value_69 = 0;
                                }
                                write_log_line("animal clip frame %d phase %d%% playing %d, target phase %d%%", value_64, value_66,
                                               value_63 & 1, value_69);
                            }
                            current_animal_attack_state_3 = animal_attack_state;
                            if (animal_attack_state == 2 && value_64 >= 6) {
                                vector_15.m128_u64[0] = vector_68.m128_u32[0];
                                current_animal_attack_state_3 = 2;
                                if ((value_63 & (vector_68.m128_f32[0] < *(float *)&data_279cb0[8 * animal_attack_type + 6] &&
                                                 (uint32)value_64 < 0x1F)) == 0) {
                                    *(uint128 *)buffer_1[0].m256_f32 = animal_attacker_ped;
                                    current_animal_attacker_ped_4 = animal_attacker_ped;
                                    *(uint128 *)&buffer_1[0].m256_f32[6] = model_hash;
                                    *(uint128 *)&buffer_1[1].m256_f32[2] = 0u;
                                    call_native_guarded(NATIVE_GET_ENTITY_HEALTH, &current_animal_attacker_ped_4, 2u, &vector_64);
                                    amount_16 = vector_64.m256_f32[0];
                                    if (animal_attack_type != 5 && animal_attack_type)
                                        value_89 = 0;
                                    else
                                        value_89 = LOW32(vector_64.m256_f32[0]) + LOW_INT32(vector_64.m256_f32[0]) / -3;
                                    *(uint64 *)&buffer_1[0].m256_f32[4] = value_89;
                                    if (!*(uint32 *)(vector_67.m128_u64[0] + job_entity + 4)) {
                                        *(uint128 *)current_animal_attacker_ped_3 = animal_attacker_ped;
                                        *(uint128 *)&current_animal_attacker_ped_3[16] = 0u;
                                        call_native_guarded(NATIVE_CLEAR_PED_TASKS, current_animal_attacker_ped_3, 4u, &vector_64);
                                        get_entity_coords(&animal_attacker_ped, &wide_14);
                                        add_explosion_toward_target((float *)&wide_14, &value_176);
                                    }
                                    call_native_guarded(NATIVE_SET_ENTITY_HEALTH, buffer_1, 7u, &vector_64);
                                    vector_15.m128_u64[0] = vector_68.m128_u32[0];
                                    animal_attack_state = 3;
                                    vector_15.m128_f32[0] = vector_68.m128_f32[0] * 100.0;
                                    write_log_line("animal bite at frame %d phase %d%%: health %d -> %d", value_64,
                                                   (int)(float)(vector_68.m128_f32[0] * 100.0), LOW32(amount_16),
                                                   LOW32(buffer_1[0].m256_f32[4]));
                                    current_animal_attack_state_3 = animal_attack_state;
                                }
                            }
                            if (value_64 >= 6 && current_animal_attack_state_3 == 3 && (value_63 & 1) == 0) {
                                text_8 = "clip over";
                            LABEL_282:
                                end_animal_attack(&model_hash, (int)text_8);
                            }
                        }
                    LABEL_283:
                        value_52 = peds_long_2ee770;
                        value_53 = peds_int_2ee778;
                        if (!peds_int_2ee780 || is_menu_open) {
                            peds_long_2ee770 = 0;
                            peds_int_2ee778 = 0;
                            goto LABEL_286;
                        }
                        if ((uint32)peds_int_2ee784 > 0xA)
                            value_55 = 0;
                        else
                            value_55 = peds_int_2ee784;
                        if ((uint32)detect_tap_or_hold(&peds_long_2ee770, (uint16)(data_279c90[value_55] & pressed_pad_buttons) != 0,
                                                       menu_frame_counter)) {
                            if (vector_65.m128_i8[0])
                                goto LABEL_286;
                            value_71 = 10;
                            if (game_blocking_state_flags) {
                                write_log_line("possess hold refused: game state %x", game_blocking_state_flags);
                                blocked_reason_text = (void *)get_blocked_reason_text(game_blocking_state_flags);
                                show_refusal_message(blocked_reason_text);
                                goto LABEL_286;
                            }
                        LABEL_345:
                            if (ped_animation_choice)
                                goto LABEL_346;
                            goto LABEL_369;
                        }
                        if ((uint8)value_53 && !HIGH8(value_53) && !(uint8)peds_int_2ee778 &&
                            (uint32)(menu_frame_counter - peds_int_2ee77c) >= 0x1F) {
                            peds_int_2ee77c = menu_frame_counter;
                            write_log_line("possess hold: let go after %d frames, needs %d", menu_frame_counter - value_52 - 4, 15);
                        }
                    LABEL_286:
                        if (((uint32)game_global_pointer_15 & 0xFFFFFFFE) != 0xE)
                            goto LABEL_330;
                        entity_12 = get_entity_from_handle(&model_hash);
                        game_global_pointer_6 = read_game_global_pointer(GAME_E0ECE80);
                        vehicle_seat_occupant_3 = 0;
                        if (entity_12) {
                            game_global_pointer_7 = game_global_pointer_6;
                            ped_model_type_byte = get_ped_model_type_byte(entity_12);
                            if (game_global_pointer_7 != 0 && ped_model_type_byte >= 0) {
                                value_54 = 4096;
                                if (AT(uint32, game_global_pointer_7, 12) < 0x1000u)
                                    value_54 = AT(uint32, game_global_pointer_7, 12);
                            LABEL_309:
                                vector_68.m128_i32[0] = 0;
                                while (2) {
                                    if (value_54 != vehicle_seat_occupant_3) {
                                        ped_6 = get_ped_by_pool_index(vehicle_seat_occupant_3);
                                        if (!ped_6)
                                            goto LABEL_317;
                                        ped_7 = ped_6;
                                        if (ped_6 == entity_12 || AT(uint8, ped_6, 48) != 3 || !(uint32)is_ped_safe_to_use(ped_6) ||
                                            (uint32)get_ped_model_type_byte(ped_7) != ped_model_type_byte ||
                                            (uint32)get_story_character_kind(ped_7)) {
                                            goto LABEL_317;
                                        }
                                        if ((uint32)game_global_pointer_15 == 15) {
                                            if (!(uint32)is_ped_free_to_target(ped_7, &model_hash) && !is_entity_type_state_three(ped_7)) {
                                                remove_entity_from_world(ped_7);
                                                goto LABEL_324;
                                            }
                                        } else {
                                            get_entity_script_handle(ped_7, buffer_1);
                                            if (*(uint128 *)buffer_1[0].m256_f32 != 0) {
                                                call_native_with_arguments(NATIVE_REMOVE_PED_FROM_GROUP, 2u, *(int64 *)buffer_1[0].m256_f32,
                                                                           *(int64 *)&buffer_1[0].m256_f32[2], 0, 0);
                                            LABEL_324:
                                                ++vector_68.m128_i32[0];
                                            }
                                        }
                                    LABEL_317:
                                        ++vehicle_seat_occupant_3;
                                        continue;
                                    }
                                    break;
                                }
                                value_70 = vector_68.m128_i32[0];
                                text_10 = "disbanded";
                                if ((uint32)game_global_pointer_15 == 15)
                                    text_10 = "deleted";
                                write_log_line("companions %s: %d (group %d)", text_10, vector_68.m128_i32[0], ped_model_type_byte,
                                               *(double *)vector_15.m128_u64);
                                if (value_70) {
                                    play_ui_sound(3);
                                } else {
                                    text_11 = translate_text("No companions");
                                    show_refusal_message(text_11);
                                }
                            LABEL_330:
                                value_71 = (int)game_global_pointer_15;
                                if ((uint32)game_global_pointer_15 != 8)
                                    goto LABEL_345;
                                value_71 = 8;
                            LABEL_346:
                                vector_57.m128_i32[0] = value_71;
                                if ((uint32)(ped_animation_choice - 1) > 0x6E) {
                                    if (bodyguard_count_limit > 6)
                                        current_bodyguard_count_limit = 0;
                                    else
                                        current_bodyguard_count_limit = bodyguard_count_limit;
                                    text_1 = (char *)&data_271470 + 4 * current_bodyguard_count_limit;
                                } else {
                                    text_1 = (char *)&data_26f930 + 28 * (uint32)ped_animation_choice - 28;
                                }
                                value_73 = *(uint32 *)text_1;
                                value_74 = 0;
                                value_75 = 0;
                                value_76 = 0;
                                ped_animation_choice = 0;
                                while (value_74 <= 0x31 && (uint32)value_73) {
                                    entity_13 = get_entity_from_handle((uint64 *)(value_75 + bodyguard_handle_list));
                                    if (entity_13)
                                        value_77 = game_1EDFF60(AT(uint32, entity_13, 156));
                                    else
                                        value_77 = 0;
                                    if ((uint32)is_valid_pointer(value_77) && (uint32)is_valid_pointer(AT(uint64, value_77, 24))) {
                                        give_guard_weapon(value_74, value_73);
                                        ++value_76;
                                    }
                                    ++value_74;
                                    value_75 += 104;
                                }
                                write_log_line("guards given weapon %x: %d", value_73, value_76);
                                if (value_76) {
                                    play_ui_sound(3);
                                } else {
                                    if (value_73)
                                        text_12 = translate_text("No bodyguards to arm");
                                    else
                                        text_12 = 0;
                                    show_refusal_message(text_12);
                                }
                                value_71 = vector_57.m128_i32[0];
                            LABEL_369:
                                vector_57.m128_i32[0] = value_71;
                                if (value_71 == 3 || value_71 == 6)
                                    goto LABEL_379;
                                if (value_71 == 9) {
                                    for (k = 0; k != 5200; k += 104) {
                                        if (get_entity_from_handle((uint64 *)(k + bodyguard_handle_list))) {
                                            *(uint64 *)buffer_1[0].m256_f32 = AT(uint64, bodyguard_handle_list, k);
                                            value_78 = *(uint64 *)(bodyguard_handle_list + k + 8);
                                            memset(current_animal_attacker_ped_3, 0, 32);
                                            *(uint64 *)&buffer_1[0].m256_f32[2] = value_78;
                                            memset(&buffer_1[0].m256_f32[4], 0, 40);
                                            call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, *(int64 *)buffer_1[0].m256_f32,
                                                                       value_78, 0, 0);
                                            call_native_guarded(NATIVE_SET_ENTITY_HEALTH, buffer_1, 7u, current_animal_attacker_ped_3);
                                        }
                                        value_71 = vector_57.m128_i32[0];
                                    }
                                    if (value_71 == 3 || value_71 == 6) {
                                    LABEL_379:
                                        value_79 = 1;
                                        if (value_71 == 6 && peds_int_2cb064 > 0) {
                                            if (peds_int_2cb064 <= 50)
                                                value_79 = peds_int_2cb064;
                                            else
                                                value_79 = 50;
                                        }
                                        start_protection_detail_spawn(&model_hash, value_71 == 6, value_79);
                                        value_71 = vector_57.m128_i32[0];
                                    }
                                }
                                value_80 = 50;
                                current_protection_detail_members = &protection_detail_members;
                                if (value_71 == 4)
                                    value_80 = 8;
                                for (m = 0; value_80 != m; ++m) {
                                    if (value_71 != 4 && value_71 != 7)
                                        goto LABEL_397;
                                    if (value_71 == 4)
                                        delete_spawned_entity(current_protection_detail_members);
                                    else
                                        remove_guard_slot(m);
                                    value_71 = vector_57.m128_i32[0];
                                    ++current_protection_detail_members;
                                }
                                if (value_71 == 4 || value_71 == 7) {
                                    sweep_protection_detail(&model_hash, (value_71 != 4) + 1, 1);
                                LABEL_403:
                                    play_ui_sound(3);
                                } else {
                                LABEL_397:
                                    if (value_71 == 16) {
                                        if ((uint32)(selected_ped_model_number - 51) >= 0xFFFFFFCE) {
                                            value_81 = selected_ped_model_number - 1;
                                            if (get_entity_from_handle(
                                                    (uint64 *)(bodyguard_handle_list + 104LL * (uint32)(selected_ped_model_number - 1)))) {
                                                write_log_line("guard %d deleted (I54)", value_81);
                                                remove_guard_slot(value_81);
                                                goto LABEL_403;
                                            }
                                        }
                                        text_13 = translate_text("No bodyguard with that number");
                                        show_refusal_message(text_13);
                                    }
                                }
                                memset(buffer_1, 0, 32);
                                if ((uint32)(guard_spawn_state - 1) <= 1) {
                                    *(uint64 *)current_animal_attacker_ped_3 = guard_model_request;
                                    *(uint64 *)&current_animal_attacker_ped_3[8] = DWORD2(guard_model_request);
                                    call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, current_animal_attacker_ped_3, 2u, buffer_1);
                                    if ((LOW8(buffer_1[0].m256_f32[0]) & 1) != 0 &&
                                        (uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, guard_model_hash)) {
                                        guard_spawn_state = 3;
                                        goto LABEL_501;
                                    }
                                    if ((uint32)++guard_spawn_wait_frames < 0x12D)
                                        goto LABEL_501;
                                LABEL_499:
                                    LOW32(value_85) = 0;
                                LABEL_500:
                                    finish_protection_detail_spawn(value_85);
                                    goto LABEL_501;
                                }
                                if (guard_spawn_state != 3)
                                    goto LABEL_501;
                                current_protection_detail_members_2 = &protection_detail_members;
                                current_protection_detail_members_3 = 0;
                                value_82 = 0;
                                value_83 = 0;
                                game_global_pointer_15 = (float *)read_game_global_pointer(GAME_E0DBCB0);
                                while (1) {
                                    value_84 = 50;
                                    if (!guard_spawn_type)
                                        value_84 = 8;
                                    if (value_83 >= value_84 || current_protection_detail_members_3)
                                        break;
                                    current_protection_detail_members_4 = (uint64 *)(value_82 + bodyguard_handle_list);
                                    if (!guard_spawn_type)
                                        current_protection_detail_members_4 = current_protection_detail_members_2;
                                    if (get_entity_from_handle(current_protection_detail_members_4)) {
                                        current_protection_detail_members_3 = 0;
                                    } else {
                                        current_protection_detail_members_3 = current_protection_detail_members_2;
                                        if (guard_spawn_type)
                                            current_protection_detail_members_3 = (uint64 *)(bodyguard_handle_list + 104 * value_83);
                                    }
                                    ++value_83;
                                    value_82 += 104;
                                    current_protection_detail_members_2 += 2;
                                }
                                item_table_index = find_item_table_index(guard_model_hash);
                                if (item_table_index == 0 || current_protection_detail_members_3 == 0 || game_global_pointer_15 == 0 ||
                                    guards_left_to_spawn <= 0) {
                                    value_85 = guards_left_to_spawn <= 0;
                                    goto LABEL_500;
                                }
                                amount_7 = (float)((spawned_guard_count - 8) % 7 - 3) * 1.5;
                                amount_8 = -4.5 - (float)(1.5 * (float)((spawned_guard_count - 8) / 7));
                                amount_9 = game_global_pointer_15[16];
                                if (spawned_guard_count >= 8LL) {
                                    amount_10 = (float)(amount_7 * amount_9) + *(float *)&value_176;
                                    amount_11 = -4.5 - (float)(1.5 * (float)((spawned_guard_count - 8) / 7));
                                } else {
                                    amount_10 = (float)(amount_9 * peds_data_279db0[2 * spawned_guard_count]) + *(float *)&value_176;
                                    amount_11 = peds_data_279db0[2 * spawned_guard_count + 1];
                                }
                                amount_12 = (float)(game_global_pointer_15[20] * amount_11) + amount_10;
                                amount_13 = game_global_pointer_15[17];
                                amount_14 = game_global_pointer_15[21];
                                *(float *)current_animal_attacker_ped_3 = amount_12;
                                vector_1 = (Vec128)HIGH32(value_176);
                                *(uint128 *)vector_3.m256i_i8 = HIGH32(value_176);
                                vector_3.m256i_i64[2] = 0;
                                vector_3.m256i_i64[3] = 0;
                                if (spawned_guard_count >= 8) {
                                    amount_15 = (float)(amount_13 * amount_7) + *((float *)&value_176 + 1);
                                } else {
                                    vector_1.m128_f32[0] =
                                        (float)(amount_13 * peds_data_279db0[2 * spawned_guard_count]) + *((float *)&value_176 + 1);
                                    *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                    vector_3.m256i_i64[2] = 0;
                                    vector_3.m256i_i64[3] = 0;
                                    amount_8 = peds_data_279db0[2 * spawned_guard_count + 1];
                                    amount_15 = vector_1.m128_f32[0];
                                }
                                *(float *)&current_animal_attacker_ped_3[4] = (float)(amount_14 * amount_8) + amount_15;
                                *(uint32 *)&current_animal_attacker_ped_3[8] = value_177;
                                explosion = create_explosion(item_table_index, current_animal_attacker_ped_3, game_global_pointer_15,
                                                             &guard_model_request);
                                if (!explosion)
                                    goto LABEL_499;
                                get_entity_script_handle(explosion, current_protection_detail_members_3);
                                ++spawned_guard_count;
                                --guards_left_to_spawn;
                                if (guard_spawn_type)
                                    equip_bodyguard(((uint64)current_protection_detail_members_3 - bodyguard_handle_list) / 0x68,
                                                    &model_hash, 1);
                                else
                                    set_ped_hostile_flags(current_protection_detail_members_3);
                                if (guard_spawn_type && int_2eea10 && !is_guard_spawn_in_flight && guards_left_to_spawn > 0) {
                                    game_2EEE7D0(&guard_model_request);
                                    if ((uint32)pick_guard_outfit()) {
                                        guard_spawn_state = 2;
                                        guard_spawn_wait_frames = 0;
                                        goto LABEL_501;
                                    }
                                    guard_spawn_state = 1;
                                    goto LABEL_499;
                                }
                            LABEL_501:
                                memset(&vector_64, 0, sizeof(vector_64));
                                current_bodyguard_weapon_hash = bodyguard_weapon_hash;
                                value_172 = peds_int_2cb0a4;
                                current_bodyguard_model_hash = bodyguard_model_hash;
                                value_173 = peds_int_2cb0a8;
                                peds_int_2cb0a4 = bodyguard_weapon_hash;
                                peds_int_2cb0a8 = bodyguard_model_hash;
                                current_guard_spawned_ped_2 = guard_spawned_ped;
                                game_global_pointer_9 = read_game_global_pointer(GAME_B4F6398);
                                entity_15 = get_entity_from_handle(&current_guard_spawned_ped_2);
                                if (entity_15 != 0 && game_global_pointer_9 != 0 &&
                                    *(uint8 *)(game_global_pointer_9 + (AT(uint32, entity_15, 156) & 0x1FFFF)) >= 5u) {
                                    current_guard_spawned_ped_2 = 0u;
                                    guard_spawned_ped = 0u;
                                }
                                if (current_guard_spawned_ped_2 != 0 && (uint32)(menu_frame_counter - peds_int_2eea30) >= 0x1C3) {
                                    write_log_line("guards: target %x expired", (uint32)current_guard_spawned_ped_2);
                                    current_guard_spawned_ped_2 = 0u;
                                    guard_spawned_ped = 0u;
                                }
                                entity_16 = 1;
                                value_94 = 0;
                                for (n = 0; n <= 0x31 && entity_16; ++n) {
                                    entity_16 = get_entity_from_handle((uint64 *)(value_94 + bodyguard_handle_list)) == 0;
                                    value_94 += 104;
                                }
                                value_95 = 0;
                                if (!entity_16) {
                                    if (int_2cb0ac) {
                                        value_95 = 0;
                                        if (menu_frame_counter % 0xAu == 3) {
                                            *(uint64 *)current_animal_attacker_ped_3 = 0;
                                            peds_block_2eea40 = 0u;
                                            *(uint64 *)&current_animal_attacker_ped_3[8] = &peds_block_2eea40;
                                            call_native_guarded(NATIVE_GET_ENTITY_PLAYER_IS_FREE_AIMING_AT, current_animal_attacker_ped_3,
                                                                2u, &vector_64);
                                            if ((LOW8(vector_64.m256_f32[0]) & 1) != 0) {
                                                entity_17 = get_entity_from_handle(&peds_block_2eea40);
                                                if (entity_17) {
                                                    entity_18 = entity_17;
                                                    if (AT(uint8, entity_17, 48) == 3 &&
                                                        !(uint32)is_ped_free_to_target(entity_17, &model_hash) &&
                                                        (!game_global_pointer_9 ||
                                                         *(uint8 *)(game_global_pointer_9 + (AT(uint32, entity_18, 156) & 0x1FFFF)) <=
                                                             4u)) {
                                                        if (int_2eea80 &&
                                                            ((value_96 = guard_shared_state, !AT(uint8, guard_shared_state, 225)) ||
                                                             (uint32)(menu_frame_counter - AT(uint32, guard_shared_state, 20)) >= 0x1E)) {
                                                            if (!are_handles_equal(&peds_block_2eea40, (uint64 *)guard_shared_state)) {
                                                                AT(uint128, value_96, 244) = 0u;
                                                                AT(uint128, value_96, 260) = 0u;
                                                                AT(uint128, value_96, 226) = 0u;
                                                                AT(uint128, value_96, 242) = 0u;
                                                            }
                                                            *(uint128 *)value_96 = peds_block_2eea40;
                                                            AT(uint32, value_96, 16) = menu_frame_counter;
                                                            AT(uint8, value_96, 224) = 1;
                                                        } else {
                                                            current_guard_spawned_ped_2 = peds_block_2eea40;
                                                            value_95 = 1;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        value_95 = 0;
                                    }
                                    value_97 = 0;
                                    if (menu_frame_counter % 0xFu == 8) {
                                        *(uint64 *)&job_entity = game_global_pointer_9;
                                        memset(buffer_1, 0, 32);
                                        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
                                        game_global_pointer_10 = read_game_global_pointer(GAME_E0DBCB0);
                                        game_global_pointer_11 = read_game_global_pointer(GAME_E0ECE80);
                                        game_global_pointer_15 = (float *)get_entity_from_handle(buffer_1);
                                        vector_63.m128_i32[0] = value_95;
                                        if (game_global_pointer_10) {
                                            get_entity_coords_2d(game_global_pointer_10, (float *)&wide_14);
                                            if (game_global_pointer_11) {
                                                value_97 = 4096;
                                                if (AT(uint32, game_global_pointer_11, 12) < 0x1000u)
                                                    value_97 = AT(uint32, game_global_pointer_11, 12);
                                            }
                                        }
                                        vector_1 = (Vec128)DWORD1(wide_14);
                                        *(uint128 *)vector_3.m256i_i8 = DWORD1(wide_14);
                                        vector_3.m256i_i64[2] = 0;
                                        vector_3.m256i_i64[3] = 0;
                                        value_98 = job_entity;
                                        vehicle_seat_occupant_5 = 0;
                                        vector_65.m128_i32[0] = DWORD1(wide_14);
                                        vector_67.m128_i32[0] = wide_14;
                                        vector_68.m128_i32[0] = 1163984896;
                                        while (2) {
                                            if (vehicle_seat_occupant_5 == value_97) {
                                                value_95 = vector_63.m128_i32[0];
                                                break;
                                            }
                                            ped_11 = get_ped_by_pool_index(vehicle_seat_occupant_5);
                                            if (ped_11) {
                                                ped_12 = ped_11;
                                                if (ped_11 != game_global_pointer_10 && (float *)ped_11 != game_global_pointer_15 &&
                                                    AT(uint8, ped_11, 48) == 3 && !(uint32)is_ped_free_to_target(ped_11, &model_hash) &&
                                                    (!value_98 || *(uint8 *)(value_98 + (AT(uint32, ped_12, 156) & 0x1FFFF)) <= 4u)) {
                                                    get_entity_coords_2d(ped_12, (float *)&value_175);
                                                    if ((float)((float)((float)(*(float *)&value_175 - vector_67.m128_f32[0]) *
                                                                        (float)(*(float *)&value_175 - vector_67.m128_f32[0])) +
                                                                (float)((float)(*((float *)&value_175 + 1) - vector_65.m128_f32[0]) *
                                                                        (float)(*((float *)&value_175 + 1) - vector_65.m128_f32[0]))) <
                                                        vector_68.m128_f32[0]) {
                                                        vector_62.m128_f32[0] =
                                                            (float)((float)(*(float *)&value_175 - vector_67.m128_f32[0]) *
                                                                    (float)(*(float *)&value_175 - vector_67.m128_f32[0])) +
                                                            (float)((float)(*((float *)&value_175 + 1) - vector_65.m128_f32[0]) *
                                                                    (float)(*((float *)&value_175 + 1) - vector_65.m128_f32[0]));
                                                        current_animal_attacker_ped_4 = 0u;
                                                        get_entity_script_handle(ped_12, &current_animal_attacker_ped_4);
                                                        current_bodyguard_handle_list = (uint64 *)bodyguard_handle_list;
                                                        are_handles_equal_2 = 0;
                                                        for (ii = 0; ii <= 0x31 && !are_handles_equal_2; ++ii) {
                                                            are_handles_equal_2 = are_handles_equal(&current_animal_attacker_ped_4,
                                                                                                    current_bodyguard_handle_list);
                                                            current_bodyguard_handle_list += 13;
                                                        }
                                                        if (are_handles_equal_2) {
                                                        LABEL_546:
                                                            value_98 = job_entity;
                                                            goto LABEL_537;
                                                        }
                                                        *(uint128 *)current_animal_attacker_ped_3 = current_animal_attacker_ped_4;
                                                        *(uint128 *)&current_animal_attacker_ped_3[16] = model_hash;
                                                        *(uint128 *)&current_animal_attacker_ped_3[32] = 0u;
                                                        call_native_guarded(NATIVE_IS_PED_IN_COMBAT, current_animal_attacker_ped_3, 4u,
                                                                            &vector_64);
                                                        value_99 = 1;
                                                        value_98 = job_entity;
                                                        if ((LOW8(vector_64.m256_f32[0]) & 1) != 0) {
                                                        LABEL_556:
                                                            vector_63.m128_i32[0] = value_99;
                                                            current_guard_spawned_ped_2 = current_animal_attacker_ped_4;
                                                            vector_68.m128_i32[0] = vector_62.m128_i32[0];
                                                            goto LABEL_537;
                                                        }
                                                        if (int_2cb0ac) {
                                                            pointer_6 = (uint64 *)long_2eea50;
                                                            are_handles_equal_3 = 0;
                                                            for (jj = 0; jj <= 0xF && !are_handles_equal_3; ++jj) {
                                                                are_handles_equal_3 =
                                                                    are_handles_equal(&current_animal_attacker_ped_4, pointer_6);
                                                                pointer_6 += 2;
                                                            }
                                                            if (are_handles_equal_3)
                                                                goto LABEL_546;
                                                            call_native_guarded(NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY,
                                                                                current_animal_attacker_ped_3, 6u, &vector_64);
                                                            value_98 = job_entity;
                                                            if ((LOW8(vector_64.m256_f32[0]) & (vector_63.m128_i32[0] == 0)) == 1) {
                                                                value_99 = (2 * LOW8(vector_64.m256_f32[0])) & 2;
                                                                goto LABEL_556;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        LABEL_537:
                                            ++vehicle_seat_occupant_5;
                                            continue;
                                        }
                                    }
                                }
                                if (current_guard_spawned_ped_2 != 0) {
                                    memset(buffer_1, 0, 32);
                                    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
                                    entity_19 = get_entity_from_handle(&current_guard_spawned_ped_2);
                                    if (entity_19) {
                                        entity_20 = entity_19;
                                        ped_relationship_group_hash = call_native_with_arguments(
                                            NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, 2u, current_guard_spawned_ped_2,
                                            *((int64 *)&current_guard_spawned_ped_2 + 1), 0, 0);
                                        if (entity_20 != get_entity_from_handle(buffer_1) &&
                                            !(uint32)is_ped_free_to_target(entity_20, &model_hash) &&
                                            ped_relationship_group_hash != 1862763509 && ped_relationship_group_hash != -1538724068)
                                            goto LABEL_564;
                                        write_log_line("guards: %x is a friend (rel %x), not a target", (uint32)current_guard_spawned_ped_2,
                                                       ped_relationship_group_hash);
                                    }
                                    value_95 = 0;
                                    current_guard_spawned_ped_2 = 0u;
                                    guard_spawned_ped = 0u;
                                }
                            LABEL_564:
                                if (value_95 == 2) {
                                    value_101 = long_2eea50;
                                    value_102 = peds_int_2eea58 + 1;
                                    value_103 = 16 * (peds_int_2eea58 & 0xF);
                                    AT(uint64, long_2eea50, value_103) = current_guard_spawned_ped_2;
                                    value_100 = *((uint64 *)&current_guard_spawned_ped_2 + 1);
                                    *(uint64 *)(value_101 + value_103 + 8) = *((uint64 *)&current_guard_spawned_ped_2 + 1);
                                    peds_int_2eea58 = value_102;
                                } else {
                                    if (!value_95) {
                                        value_100 = *((uint64 *)&current_guard_spawned_ped_2 + 1);
                                        current_guard_spawned_ped = current_guard_spawned_ped_2;
                                        goto LABEL_572;
                                    }
                                    value_100 = *((uint64 *)&current_guard_spawned_ped_2 + 1);
                                }
                                current_guard_spawned_ped = current_guard_spawned_ped_2;
                                if (value_100 | (uint64)current_guard_spawned_ped_2) {
                                    peds_int_2eea30 = menu_frame_counter;
                                } else {
                                    value_100 = 0;
                                    current_guard_spawned_ped = 0;
                                }
                            LABEL_572:
                                if (value_100 | current_guard_spawned_ped &&
                                    !are_handles_equal(&current_guard_spawned_ped_2, &guard_spawned_ped)) {
                                    *(uint64 *)&guard_spawned_ped = current_guard_spawned_ped;
                                    *((uint64 *)&guard_spawned_ped + 1) = value_100;
                                    write_log_line_2 = write_log_line("guards attack %x (by %d)", current_guard_spawned_ped, value_95);
                                    LOW8(write_log_line_2) = 1;
                                    write_log_line_3 = write_log_line_2;
                                } else {
                                    write_log_line_3 = 0;
                                }
                                wide_16 = 0u;
                                get_ped_vehicle(&model_hash, &current_animal_attacker_ped_4);
                                game_global_pointer_14 = read_game_global_pointer(GAME_E0DBCB0);
                                LOW8(value_178) = 1;
                                if (ped_action_saved_choice == peds_int_2cb0b0)
                                    LOW8(value_178) = peds_int_2cb0b8 != peds_int_2cb0b4;
                                value_104 = 0;
                                value_105 = 0;
                                peds_int_2cb0b0 = ped_action_saved_choice;
                                peds_int_2cb0b4 = peds_int_2cb0b8;
                                while (value_105 != 5200) {
                                    value_104 -= (get_entity_from_handle((uint64 *)(value_105 + bodyguard_handle_list)) == 0) - 1;
                                    value_105 += 104;
                                }
                                amount_19 = 1.5;
                                if ((uint32)value_104 >= 9)
                                    amount_19 = (float)value_104 * 0.19;
                                amount_40 = amount_19;
                                LOW32(wide_4) = 0x80000000;
                                DWORD1(wide_4) = 0x80000000;
                                DWORD2(wide_4) = 0x80000000;
                                HIGH32(wide_4) = 0x80000000;
                                game_global_pointer_12 = game_global_pointer_14;
                                vector_67.m128_u64[0] = 0;
                                amount_38 = (float)((value_104 == 0) + value_104);
                                vector_22 = vector_2;
                                vector_22.m128_f32[0] = (float)(value_104 - 1);
                                value_179 = game_global_pointer_14 == 0;
                                pointer_7 = 0;
                                value_106 = 0;
                                wide_11 = wide_4;
                                vector_55 = (Vec128)(*(uint128 *)&vector_22 ^ wide_4);
                                while (2) {
                                    if (value_106 != 50) {
                                        value_107 = 104 * value_106;
                                        game_global_pointer_15 = pointer_7;
                                        *(uint64 *)&job_entity = 104 * value_106 + bodyguard_handle_list;
                                        vector_63.m128_u64[0] = get_entity_from_handle((uint64 *)job_entity);
                                        if (!vector_63.m128_u64[0]) {
                                            value_110 = vector_67.m128_u64[0];
                                        LABEL_765:
                                            ++value_106;
                                            vector_67.m128_u64[0] = value_110;
                                            pointer_7 = game_global_pointer_15 + 26;
                                            continue;
                                        }
                                        vector_23 = (Vec128)0x3F800000u;
                                        if (peds_int_2cb0b8 > 0) {
                                            vector_23 = (Vec128)0x41000000u;
                                            if (peds_int_2cb0b8 <= 8) {
                                                vector_23 = vector_2;
                                                vector_23.m128_f32[0] = (float)peds_int_2cb0b8;
                                            }
                                        }
                                        vector_25 = (Vec128) * ((uint32 *)&data_2438c0 + ((vector_67.m128_i8[0] & 1) == 0));
                                        vector_62.m128_i32[0] = vector_67.m128_i32[0] + 1;
                                        amount_20 = vector_25.m128_f32[0];
                                        value_108 = vector_3.m256i_i64[3];
                                        value_109 = vector_3.m256i_i64[2];
                                        wide_5 = *(uint128 *)vector_3.m256i_i8;
                                        vector_24 = vector_1;
                                        vector_1 = vector_2;
                                        vector_1.m128_f32[0] = (float)(vector_67.m128_i32[0] / 2 + 1);
                                        *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                        vector_3.m256i_i64[2] = 0;
                                        vector_3.m256i_i64[3] = 0;
                                        vector_25.m128_f32[0] = vector_25.m128_f32[0] * vector_1.m128_f32[0];
                                        switch (ped_action_saved_choice) {
                                        case 1:
                                            vector_26 = vector_2;
                                            vector_1 = vector_55;
                                            *(Vec128 *)vector_3.m256i_i8 = vector_55;
                                            vector_3.m256i_i64[2] = 0;
                                            vector_3.m256i_i64[3] = 0;
                                            vector_26.m128_f32[0] =
                                                (float)((float)(vector_55.m128_f32[0] * 0.5) + (float)vector_67.m128_i32[0]) *
                                                vector_23.m128_f32[0];
                                            *(uint128 *)&vector_23 ^= wide_11;
                                            vector_60 = vector_26;
                                            goto LABEL_595;
                                        case 2:
                                            vector_23.m128_f32[0] =
                                                vector_23.m128_f32[0] * AS_FLOAT(AS_UINT32((float)(vector_67.m128_i32[0] + 1)) ^ wide_11);
                                            vector_61 = vector_23;
                                            vector_60 = AS(Vec128, 0u);
                                            goto LABEL_596;
                                        case 3:
                                            vector_25.m128_f32[0] = vector_25.m128_f32[0] * vector_23.m128_f32[0];
                                            vector_60 = vector_25;
                                            vector_23.m128_f32[0] = vector_23.m128_f32[0] * AS_FLOAT(vector_1.m128_i32[0] ^ wide_11);
                                            goto LABEL_595;
                                        case 4:
                                            vector_28 = vector_2;
                                            vector_29.m128_i32[0] = -1069547520;
                                            vector_29.m128_i32[1] = -1069547520;
                                            vector_29.m128_i32[2] = -1069547520;
                                            vector_29.m128_i32[3] = -1069547520;
                                            vector_28.m128_f32[0] = (float)((float)vector_67.m128_i32[0] * 6.2831855) / amount_38;
                                            vector_68.m128_f32[0] = vector_23.m128_f32[0] * amount_40;
                                            vector_30 = vector_28;
                                            vector_30.m128_f32[0] = vector_28.m128_f32[0] + -6.2831855;
                                            vector_1 = v_cmpltss((Vec128)0x40490FDBu, vector_28);
                                            *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                            vector_3.m256i_i64[2] = 0;
                                            vector_3.m256i_i64[3] = 0;
                                            vector_31 = v_blendvps(vector_28, vector_30, vector_1);
                                            vector_28.m128_i32[0] = 1065353216;
                                            vector_28.m128_i32[1] = 1065353216;
                                            vector_28.m128_i32[2] = 1065353216;
                                            vector_28.m128_i32[3] = 1065353216;
                                            vector_65 = vector_31;
                                            vector_32 = v_blendvps(vector_29, vector_28, v_cmpltss((Vec128)0xBFC90FDB, vector_31));
                                            vector_32.m128_f32[0] =
                                                cos_approx((float)(-1.5707964 * vector_32.m128_f32[0]) + vector_31.m128_f32[0]);
                                            vector_32.m128_f32[0] = vector_32.m128_f32[0] * vector_68.m128_f32[0];
                                            vector_60 = vector_32;
                                            vector_23 = vector_65;
                                            vector_23.m128_f32[0] = cos_approx(vector_65.m128_f32[0]) * vector_68.m128_f32[0];
                                            goto LABEL_595;
                                        case 5:
                                            amount_21 = vector_25.m128_f32[0] * vector_23.m128_f32[0];
                                            vector_27 = vector_25;
                                            vector_27.m128_f32[0] = amount_21;
                                            vector_60 = vector_27;
                                            vector_23 = AS(Vec128, 0u);
                                            goto LABEL_595;
                                        default:
                                            vector_1 = vector_24;
                                            *(uint128 *)vector_3.m256i_i8 = wide_5;
                                            vector_3.m256i_i64[2] = value_109;
                                            vector_3.m256i_i64[3] = value_108;
                                            vector_25.m128_f32[0] = amount_20;
                                            vector_33 = vector_25;
                                            vector_33.m128_f32[0] = (float)(amount_20 * 1.5) * (float)(vector_67.m128_i32[0] / 4 + 1);
                                            vector_60 = vector_33;
                                            vector_23 = (Vec128)0xC0000000;
                                            vector_23.m128_f32[0] = -2.0 - (float)(vector_67.m128_i32[0] / 2 % 2);
                                        LABEL_595:
                                            vector_61 = vector_23;
                                        LABEL_596:
                                            is_playing_menu_animation_2 = is_playing_menu_animation((uint64 *)job_entity);
                                            vector_68.m128_u64[0] = 104 * value_106;
                                            if (is_playing_menu_animation_2 ||
                                                AT(uint8, guard_shared_state, 224) && *(uint8 *)(guard_shared_state + value_106 + 226) ||
                                                is_handle_registered((uint128 *)(value_107 + bodyguard_handle_list)))
                                                goto LABEL_597;
                                            if ((uint32)(menu_frame_counter - int_2ee284) <= 0x257 &&
                                                (*(uint64 *)&wide_14 = *(uint64 *)job_entity, value_122 = AT(uint64, job_entity, 8),
                                                 memset(buffer_1, 0, 32), *((uint64 *)&wide_14 + 1) = value_122, *(uint64 *)&wide_15 = 1,
                                                 call_native_guarded(NATIVE_IS_PED_RUNNING_TASK_ITEM_INTERACTION, &wide_14, 3u, buffer_1),
                                                 LOW8(buffer_1[0].m256_f32[0]))) {
                                                *(uint32 *)(bodyguard_handle_list + value_107 + 44) = 0;
                                            LABEL_597:
                                                *(uint32 *)(bodyguard_handle_list + value_107 + 36) = 0;
                                                value_111 = 1;
                                            } else {
                                                value_111 = 0;
                                            }
                                            if ((uint8)value_178) {
                                                current_bodyguard_handle_list_2 = bodyguard_handle_list;
                                                value_112 = vector_68.m128_u64[0];
                                                *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 40) = menu_frame_counter;
                                                *(uint32 *)(current_bodyguard_handle_list_2 + value_112 + 20) = 0;
                                            }
                                            vector_65.m128_u64[0] = value_106;
                                            if ((uint8)value_111 | (bodyguard_model_hash == 0))
                                                goto LABEL_601;
                                            wide_15 = 0u;
                                            get_ped_vehicle((int128 *)job_entity, &wide_14);
                                            if (current_animal_attacker_ped_4 == 0 ||
                                                (entity_21 = get_entity_from_handle(&current_animal_attacker_ped_4)) == 0) {
                                                if (*(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 28) != -2 && wide_14 != 0 &&
                                                    has_free_task_slots()) {
                                                    *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                    *(uint128 *)&buffer_1[0].m256_f32[4] = 0u;
                                                    call_native_guarded(NATIVE_TASK_LEAVE_ANY_VEHICLE, buffer_1, 4u, &vector_64);
                                                    current_bodyguard_handle_list_7 = bodyguard_handle_list;
                                                    value_123 = vector_68.m128_u64[0];
                                                    *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 28) = -2;
                                                    *(uint32 *)(current_bodyguard_handle_list_7 + value_123 + 40) = menu_frame_counter + 60;
                                                    write_log_line("guard %d leave vehicle", vector_65.m128_u64[0]);
                                                    goto LABEL_601;
                                                }
                                                value_124 = 0;
                                            } else {
                                                entity_22 = entity_21;
                                                if (!are_handles_equal(&current_animal_attacker_ped_4, &driven_guard_entity)) {
                                                    current_bodyguard_handle_list_6 = bodyguard_handle_list;
                                                    driven_guard_entity = current_animal_attacker_ped_4;
                                                    for (kk = 52; kk != 5252; kk += 104) {
                                                        *(uint32 *)(current_bodyguard_handle_list_6 + kk - 24) = -2;
                                                        AT(uint32, current_bodyguard_handle_list_6, kk) = 0;
                                                    }
                                                    ped_action_done_bits = 0;
                                                }
                                                value_124 = 1;
                                                if (!are_handles_equal(&wide_14, &current_animal_attacker_ped_4) &&
                                                    (uint32)(menu_frame_counter -
                                                             *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 52)) >= 0x4C &&
                                                    has_free_task_slots()) {
                                                    value_135 = 0;
                                                    vector_66.m128_u64[0] = *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 28);
                                                    vehicle_max_number = call_native_with_arguments(
                                                        NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, 2u, current_animal_attacker_ped_4,
                                                        *((int64 *)&current_animal_attacker_ped_4 + 1), 0, 0);
                                                    vehicle_seat_count = get_vehicle_seat_count(entity_22);
                                                    vehicle_max_number_2 = vehicle_max_number;
                                                    if (vehicle_max_number >= 0) {
                                                        if (vehicle_seat_count <= vehicle_max_number) {
                                                            value_135 = vehicle_seat_count - 1;
                                                        } else {
                                                            if ((uint32)vehicle_max_number >= 0xF)
                                                                vehicle_max_number_2 = 15;
                                                            value_135 = vehicle_max_number_2;
                                                        }
                                                    }
                                                    value_152 = vector_66.m128_u64[0];
                                                    if (vector_66.m128_i32[0] < 0) {
                                                        if (vector_66.m128_i32[0] >= value_135)
                                                            goto LABEL_774;
                                                    } else {
                                                        if (*(uint8 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 100) > 4u) {
                                                            ped_action_done_bits |= 1 << vector_66.m128_i8[0];
                                                            write_log_line("guard %d gave up seat %d", vector_65.m128_i32[0],
                                                                           vector_66.m128_i32[0]);
                                                            goto LABEL_774;
                                                        }
                                                        if (vector_66.m128_i32[0] >= value_135 ||
                                                            (value_91 = (call_native_with_arguments(
                                                                             NATIVE_IS_VEHICLE_SEAT_FREE, 3u, current_animal_attacker_ped_4,
                                                                             *((int64 *)&current_animal_attacker_ped_4 + 1),
                                                                             vector_66.m128_i64[0], 0) &
                                                                         1) == 0,
                                                             value_152 = vector_66.m128_u64[0], value_91)) {
                                                        LABEL_774:
                                                            value_152 = -2;
                                                        }
                                                    }
                                                    game_global_pointer_13 = game_global_pointer_15;
                                                    value_153 = 0;
                                                    vector_66.m128_u64[0] = value_135;
                                                    while (1) {
                                                        value_154 = value_152;
                                                        if ((value_152 & 0x80000000) == 0LL || value_153 >= vector_66.m128_i64[0])
                                                            break;
                                                        current_ped_action_done_bits = ped_action_done_bits;
                                                        if (_bittest(&current_ped_action_done_bits, value_153)) {
                                                            value_155 = 0;
                                                        } else {
                                                            is_vehicle_seat_free = call_native_with_arguments(
                                                                NATIVE_IS_VEHICLE_SEAT_FREE, 3u, current_animal_attacker_ped_4,
                                                                *((int64 *)&current_animal_attacker_ped_4 + 1), value_153, 0);
                                                            game_global_pointer_13 = game_global_pointer_15;
                                                            value_155 = is_vehicle_seat_free & 1;
                                                        }
                                                        pointer_10 = 0;
                                                        for (mm = 0; mm <= 0x31 && (value_155 & 1) != 0; ++mm) {
                                                            value_155 = 1;
                                                            if (game_global_pointer_13 != pointer_10 &&
                                                                value_153 == *(uint32 *)((char *)pointer_10 + bodyguard_handle_list + 28)) {
                                                                entity_23 = get_entity_from_handle(
                                                                    (float *)((char *)pointer_10 + bodyguard_handle_list));
                                                                game_global_pointer_13 = game_global_pointer_15;
                                                                value_155 = entity_23 == 0;
                                                            }
                                                            pointer_10 += 26;
                                                        }
                                                        value_91 = (value_155 & 1) == 0;
                                                        value_152 = value_154;
                                                        if (!value_91) {
                                                            current_bodyguard_handle_list_11 = bodyguard_handle_list;
                                                            value_156 = vector_68.m128_u64[0];
                                                            *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 56) =
                                                                menu_frame_counter;
                                                            value_152 = (uint32)value_153;
                                                            *(uint8 *)(current_bodyguard_handle_list_11 + value_156 + 100) = 0;
                                                        }
                                                        game_global_pointer_12 = game_global_pointer_14;
                                                        ++value_153;
                                                    }
                                                    current_bodyguard_handle_list_12 = bodyguard_handle_list;
                                                    *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 28) = value_154;
                                                    current_menu_frame_counter_2 = 1;
                                                    if (menu_frame_counter)
                                                        current_menu_frame_counter_2 = menu_frame_counter;
                                                    value_157 = vector_68.m128_u64[0] + current_bodyguard_handle_list_12;
                                                    AT(uint32, value_157, 52) = current_menu_frame_counter_2;
                                                    if ((value_154 & 0x80000000) != 0LL) {
                                                        *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                        *(uint128 *)&buffer_1[0].m256_f32[4] = current_animal_attacker_ped_4;
                                                        *(uint64 *)buffer_1[1].m256_f32 = -1;
                                                        *(uint64 *)&buffer_1[1].m256_f32[2] = 1082130432;
                                                        *(uint64 *)&buffer_1[1].m256_f32[4] = 1077936128;
                                                        call_native_guarded(NATIVE_TASK_GO_TO_ENTITY, buffer_1, 7u, &vector_64);
                                                        write_log_line("guard %d: no free seat, running after the vehicle",
                                                                       vector_65.m128_u64[0]);
                                                    } else {
                                                        value_158 = AT(uint8, value_157, 100) + 1;
                                                        AT(uint8, value_157, 100) = value_158;
                                                        if (value_158 < 5u) {
                                                            amount_37 = *(float *)&current_animal_attacker_ped_4;
                                                            *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                            *(uint128 *)&buffer_1[0].m256_f32[4] = current_animal_attacker_ped_4;
                                                            *(uint64 *)buffer_1[1].m256_f32 = -1;
                                                            *(uint128 *)&buffer_1[1].m256_f32[2] = (uint32)value_154;
                                                            *(uint64 *)&buffer_1[1].m256_f32[6] = 1;
                                                            if ((call_native_int(NATIVE_IS_PED_GETTING_INTO_A_VEHICLE, (int128 *)job_entity,
                                                                                 2, 0, 0, 0) &
                                                                 1) == 0) {
                                                                get_entity_speed(&current_animal_attacker_ped_4);
                                                                if (amount_37 < 3.0) {
                                                                    call_native_guarded(NATIVE_TASK_ENTER_VEHICLE, buffer_1, 8u,
                                                                                        &vector_64);
                                                                    write_log_line("guard %d enter vehicle seat %d of %d",
                                                                                   vector_65.m128_i32[0], value_154, vector_66.m128_i32[0]);
                                                                }
                                                            }
                                                        } else {
                                                            *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                            *(uint128 *)&buffer_1[0].m256_f32[4] = current_animal_attacker_ped_4;
                                                            *(uint64 *)buffer_1[1].m256_f32 = (uint32)value_154;
                                                            call_native_guarded(NATIVE_SET_PED_INTO_VEHICLE, buffer_1, 5u, &vector_64);
                                                            write_log_line("guard %d placed in seat %d", vector_65.m128_i32[0], value_154);
                                                        }
                                                    }
                                                    goto LABEL_601;
                                                }
                                            }
                                            if (!value_124 && wide_14 == 0 &&
                                                *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 28) != -2) {
                                                pointer_8 = (uint32 *)(vector_68.m128_u64[0] + bodyguard_handle_list);
                                                pointer_8[7] = -2;
                                                pointer_8[11] = 0;
                                                pointer_8[10] = menu_frame_counter;
                                            }
                                        LABEL_601:
                                            current_bodyguard_handle_list_3 = bodyguard_handle_list;
                                            if (!((bodyguard_model_hash == 0) | (value_179 | (uint8)value_111) & 1) &&
                                                current_guard_spawned_ped_2 == 0 &&
                                                menu_frame_counter != *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 48) &&
                                                !((vector_65.m128_i32[0] + menu_frame_counter) % 0x1Eu)) {
                                                amount_39 = 0.0;
                                                get_entity_coords_2d(vector_63.m128_i64[0], (float *)&wide_14);
                                                get_entity_coords_2d(game_global_pointer_12, (float *)&value_175);
                                                LOW32(wide_13) = HIGH32(value_175);
                                                vector_56.m128_i32[0] = value_175;
                                                vector_58.m128_f32[0] = *(float *)&wide_14 - *(float *)&value_175;
                                                vector_59.m128_f32[0] = *((float *)&wide_14 + 1) - *((float *)&value_175 + 1);
                                                vector_66.m128_i32[0] = AT(uint32, game_global_pointer_12, 80);
                                                atan2_4 = AT(float, game_global_pointer_12, 84);
                                                *(uint128 *)&buffer_1[0].m256_f32[4] = 0u;
                                                get_ped_vehicle((int128 *)job_entity, buffer_1);
                                                vector_34 = (Vec128)LOW32(atan2_4);
                                                amount_22 = sqrtf((float)(vector_66.m128_f32[0] * vector_66.m128_f32[0]) +
                                                                  (float)(vector_34.m128_f32[0] * vector_34.m128_f32[0]));
                                                vector_34.m128_f32[0] = amount_22;
                                                vector_1 = vector_34;
                                                vector_1.m128_f32[0] = amount_22 + 0.001;
                                                *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                vector_3.m256i_i64[2] = 0;
                                                vector_3.m256i_i64[3] = 0;
                                                amount_23 = (float)(vector_58.m128_f32[0] * vector_58.m128_f32[0]) +
                                                            (float)(vector_59.m128_f32[0] * vector_59.m128_f32[0]);
                                                if (amount_23 > 22500.0) {
                                                    if (current_animal_attacker_ped_4 == 0)
                                                        goto LABEL_609;
                                                    vector_58.m128_f32[0] = (float)(vector_58.m128_f32[0] * vector_58.m128_f32[0]) +
                                                                            (float)(vector_59.m128_f32[0] * vector_59.m128_f32[0]);
                                                    vector_59.m128_f32[0] = amount_22 + 0.001;
                                                    are_handles_equal_4 = are_handles_equal(buffer_1, &current_animal_attacker_ped_4);
                                                    vector_1 = (Vec128)vector_59.m128_u32[0];
                                                    *(uint128 *)vector_3.m256i_i8 = vector_59.m128_u32[0];
                                                    vector_3.m256i_i64[2] = 0;
                                                    vector_3.m256i_i64[3] = 0;
                                                    amount_23 = vector_58.m128_f32[0];
                                                    if (!are_handles_equal_4 && !int_2eea74) {
                                                    LABEL_609:
                                                        if ((uint32)(menu_frame_counter -
                                                                     *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 52)) >=
                                                            0x97) {
                                                            vector_58.m128_f32[0] = amount_23;
                                                            *(uint64 *)&amount_24 = vector_66.m128_u32[0];
                                                            *(uint64 *)&amount_25 = LOW32(atan2_4);
                                                            *(float *)&amount_24 =
                                                                vector_56.m128_f32[0] -
                                                                (float)(20.0 * (float)(vector_66.m128_f32[0] / vector_1.m128_f32[0]));
                                                            *(float *)&amount_25 = *(float *)&wide_13 -
                                                                                   (float)(20.0 * (float)(atan2_4 / vector_1.m128_f32[0]));
                                                            vector_1 = (Vec128)0x41F00000u;
                                                            vector_1.m128_f32[0] = AT(float, game_global_pointer_12, 120) + 30.0;
                                                            *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                            vector_3.m256i_i64[2] = 0;
                                                            vector_3.m256i_i64[3] = 0;
                                                            vector_59.m128_i32[0] = LOW32(amount_24);
                                                            LOW32(wide_13) = LOW32(amount_25);
                                                            if ((uint32)get_ground_height_at(&amount_39, amount_24, amount_25,
                                                                                             vector_1.m128_f32[0]) == 2) {
                                                                vector_56.m128_f32[0] = amount_39 + 1.0;
                                                                atan2_3 =
                                                                    AS(float,
                                                                       compute_atan2(AS(vec_f4, AS_DOUBLE((uint64)vector_66.m128_u32[0])),
                                                                                     AS(vec_f4, AS_DOUBLE((uint64)LOW32(atan2_4)))));
                                                                vector_1 = (Vec128)vector_56.m128_u32[0];
                                                                *(uint128 *)vector_3.m256i_i8 = vector_56.m128_u32[0];
                                                                vector_3.m256i_i64[2] = 0;
                                                                vector_3.m256i_i64[3] = 0;
                                                                set_entity_position((int128 *)job_entity, vector_59.m128_f32[0],
                                                                                    *(float *)&wide_13, vector_56.m128_f32[0], atan2_3);
                                                                value_113 = 1;
                                                                if (menu_frame_counter)
                                                                    value_113 = menu_frame_counter - 120;
                                                                current_bodyguard_handle_list_4 = bodyguard_handle_list;
                                                                value_114 = vector_68.m128_u64[0];
                                                                *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 52) = value_113;
                                                                *(uint32 *)(current_bodyguard_handle_list_4 + value_114 + 44) = 0;
                                                                amount_26 = sqrtf(vector_58.m128_f32[0]);
                                                                value_115 = vector_65.m128_i32[0];
                                                                *(uint32 *)(current_bodyguard_handle_list_4 + value_114 + 40) =
                                                                    menu_frame_counter + 15;
                                                                *(uint32 *)(current_bodyguard_handle_list_4 + value_114 + 36) = 0;
                                                                write_log_line(
                                                                    "guard %d %d m behind: placed 20 m behind the player", value_115,
                                                                    (int64)amount_26 |
                                                                        ((int64)amount_26 >> 63) & (int64)(float)(amount_26 - 9.223372e18));
                                                            }
                                                        }
                                                    }
                                                }
                                                current_bodyguard_handle_list_3 = bodyguard_handle_list;
                                            }
                                            if (((bodyguard_model_hash != 0) & (game_global_pointer_12 != 0) & (uint8)~value_111) != 1) {
                                                value_116 = vector_68.m128_u64[0];
                                            LABEL_721:
                                                value_137 = *(uint32 *)(current_bodyguard_handle_list_3 + value_116 + 36);
                                                value_106 = vector_65.m128_u64[0];
                                                if (!value_137 || (uint32)(menu_frame_counter - value_137) < 0x1E)
                                                    goto LABEL_742;
                                                value_138 = vector_63.m128_u64[0];
                                                value_139 = game_4788D0(*(uint32 *)(vector_63.m128_u64[0] + 156));
                                                get_entity_coords_2d(value_138, buffer_1[0].m256_f32);
                                                if (value_139) {
                                                    value_140 = AT(uint32, value_139, 296);
                                                    value_141 = AT(uint8, value_139, 300);
                                                } else {
                                                    value_140 = 0;
                                                    value_141 = 99;
                                                }
                                                value_116 = vector_68.m128_u64[0];
                                                vector_67.m128_i32[0] =
                                                    sqrtf((float)((float)(buffer_1[0].m256_f32[0] -
                                                                          *(float *)(bodyguard_handle_list + vector_68.m128_u64[0] + 60)) *
                                                                  (float)(buffer_1[0].m256_f32[0] -
                                                                          *(float *)(bodyguard_handle_list + vector_68.m128_u64[0] + 60))) +
                                                          (float)((float)(buffer_1[0].m256_f32[1] -
                                                                          *(float *)(bodyguard_handle_list + vector_68.m128_u64[0] + 64)) *
                                                                  (float)(buffer_1[0].m256_f32[1] -
                                                                          *(float *)(bodyguard_handle_list + vector_68.m128_u64[0] + 64))));
                                                write_log_line("guard %d after 1 s: cmd %x status %d moved %d dm", value_106, value_140,
                                                               value_141,
                                                               (int64)(float)(vector_67.m128_f32[0] * 10.0) |
                                                                   ((int64)(float)(vector_67.m128_f32[0] * 10.0) >> 63) &
                                                                       (int64)(float)((float)(vector_67.m128_f32[0] * 10.0) - 9.223372e18));
                                                amount_36 = vector_67.m128_f32[0];
                                                if (vector_67.m128_f32[0] >= 0.5) {
                                                    if (vector_67.m128_f32[0] <= 12.0)
                                                        goto LABEL_741;
                                                    current_bodyguard_handle_list_9 = bodyguard_handle_list;
                                                    value_142 = *(uint32 *)(bodyguard_handle_list + value_116 + 20);
                                                } else {
                                                    current_bodyguard_handle_list_9 = bodyguard_handle_list;
                                                    value_142 = *(uint32 *)(bodyguard_handle_list + value_116 + 20);
                                                    if (value_142 == 2) {
                                                        value_143 = value_116 + bodyguard_handle_list;
                                                        AT(uint32, value_143, 20) = 0;
                                                        AT(uint32, value_143, 44) = 0;
                                                        write_log_line("guard %d: go-straight did not move it, using follow", value_106);
                                                    LABEL_741:
                                                        game_global_pointer_12 = game_global_pointer_14;
                                                        *(uint32 *)(bodyguard_handle_list + value_116 + 36) = 0;
                                                    LABEL_742:
                                                        if (current_bodyguard_model_hash != value_173) {
                                                            if (bodyguard_model_hash && is_model_loaded()) {
                                                                memset(buffer_1, 0, 32);
                                                                wide_14 = model_hash;
                                                                wide_15 = 0u;
                                                                call_native_guarded(NATIVE_GET_PED_GROUP_INDEX, &wide_14, 2u, buffer_1);
                                                                pointer_9 = (int64 *)job_entity;
                                                                wide_14 = *(uint128 *)job_entity;
                                                                wide_15 = *(uint128 *)buffer_1[0].m256_f32;
                                                                call_native_guarded(NATIVE_SET_PED_AS_GROUP_MEMBER, &wide_14, 4u,
                                                                                    &vector_64);
                                                                value_147 = *pointer_9;
                                                                value_148 = pointer_9[1];
                                                                value_116 = vector_68.m128_u64[0];
                                                                wide_9 = *(uint128 *)buffer_1[0].m256_f32;
                                                                value_149 = NATIVE_SET_PED_CAN_TELEPORT_TO_GROUP_LEADER;
                                                                value_150 = 5;
                                                            } else {
                                                                value_149 = NATIVE_REMOVE_PED_FROM_GROUP;
                                                                value_147 = *(uint64 *)job_entity;
                                                                value_148 = AT(uint64, job_entity, 8);
                                                                value_150 = 2;
                                                                wide_9 = 0u;
                                                            }
                                                            call_native_with_arguments(value_149, value_150, value_147, value_148, wide_9,
                                                                                       *((int64 *)&wide_9 + 1));
                                                        }
                                                        current_bodyguard_handle_list_10 = bodyguard_handle_list;
                                                        value_151 = *(uint32 *)(bodyguard_handle_list + value_116 + 32);
                                                        if (current_bodyguard_weapon_hash != value_172 ||
                                                            !((menu_frame_counter + 7 * (int)value_106) % 0x96u)) {
                                                            call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u,
                                                                                       *(uint64 *)job_entity, AT(uint64, job_entity, 8),
                                                                                       bodyguard_weapon_hash, 0);
                                                            current_bodyguard_handle_list_10 = bodyguard_handle_list;
                                                        }
                                                        if (*(uint32 *)(current_bodyguard_handle_list_10 + vector_68.m128_u64[0] + 16) ==
                                                                1 &&
                                                            !(((int)value_106 + menu_frame_counter) % 0xFu)) {
                                                            if (value_151) {
                                                                *(uint64 *)current_animal_attacker_ped_3 = *(uint64 *)job_entity;
                                                                *(Vec128 *)&current_animal_attacker_ped_3[8] =
                                                                    v_punpcklqdq((Vec128)AT(uint64, job_entity, 8), (Vec128)value_151);
                                                                *(uint128 *)&current_animal_attacker_ped_3[24] = 0u;
                                                                call_native_guarded(NATIVE_HAS_PED_GOT_WEAPON,
                                                                                    current_animal_attacker_ped_3, 5u, &vector_64);
                                                                if ((LOW8(vector_64.m256_f32[0]) & 1) != 0) {
                                                                    *(Vec256 *)&current_animal_attacker_ped_3[24] = block_244d80;
                                                                    value_174 = 0;
                                                                    call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON,
                                                                                        current_animal_attacker_ped_3, 8u, &vector_64);
                                                                    *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 16) = 2;
                                                                }
                                                            }
                                                        }
                                                        if (((uint8)write_log_line_3 ||
                                                             !((menu_frame_counter + 37 * (int)value_106) % 0x12Cu) &&
                                                                 current_guard_spawned_ped_2 != 0) &&
                                                            has_free_task_slots() && !is_guard_too_far(value_106)) {
                                                            *(uint128 *)current_animal_attacker_ped_3 = *(uint128 *)job_entity;
                                                            *(uint128 *)&current_animal_attacker_ped_3[16] = current_guard_spawned_ped_2;
                                                            call_native_guarded(NATIVE_IS_PED_IN_COMBAT, current_animal_attacker_ped_3, 4u,
                                                                                &vector_64);
                                                            if ((uint8)write_log_line_3 || (LOW8(vector_64.m256_f32[0]) & 1) == 0) {
                                                                *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                                *(uint128 *)&buffer_1[0].m256_f32[4] = current_guard_spawned_ped_2;
                                                                buffer_1[1] = block_245120;
                                                                call_native_guarded(NATIVE_TASK_COMBAT_PED, buffer_1, 8u, &vector_64);
                                                            }
                                                        }
                                                        value_110 = vector_62.m128_u32[0];
                                                        goto LABEL_765;
                                                    }
                                                }
                                                if (value_142 <= 1) {
                                                    value_144 = value_116 + current_bodyguard_handle_list_9;
                                                    value_145 = game_global_pointer_14 != 0;
                                                    value_146 = value_142 + 1;
                                                    if (vector_67.m128_f32[0] > 12.0)
                                                        value_146 = 2;
                                                    AT(uint32, value_144, 20) = value_146;
                                                    AT(uint32, value_144, 44) = 0;
                                                    if (value_145 && value_146 == 2) {
                                                        get_entity_coords_2d(game_global_pointer_14, (float *)(value_144 + 88));
                                                        amount_36 = vector_67.m128_f32[0];
                                                        value_146 = AT(uint32, value_144, 20);
                                                    }
                                                    text_18 = "task did not move it";
                                                    if (amount_36 > 12.0)
                                                        text_18 = "warped by the navmesh task";
                                                    text_19 = "go-to-entity";
                                                    if (value_146 == 2)
                                                        text_19 = "go-straight";
                                                    write_log_line("guard %d: %s, using %s", value_106, text_18, text_19);
                                                }
                                                goto LABEL_741;
                                            }
                                            vector_66 = (Vec128)AT(uint64, game_global_pointer_12, 80);
                                            get_entity_coords_2d(vector_63.m128_i64[0], (float *)&wide_14);
                                            entity_coords_2d = get_entity_coords_2d(game_global_pointer_12, (float *)&value_175);
                                            vector_35.m128_i32[0] = sqrtf((float)(vector_66.m128_f32[0] * vector_66.m128_f32[0]) +
                                                                          AS_FLOAT(v_mulps(vector_66, vector_66).m128_i32[1]));
                                            vector_35.m128_i32[1] = vector_35.m128_i32[0];
                                            vector_35.m128_i32[2] = vector_35.m128_i32[0];
                                            vector_35.m128_i32[3] = vector_35.m128_i32[0];
                                            LOW8(entity_coords_2d) = vector_35.m128_f32[0] > 0.0099999998;
                                            vector_36 = v_blendvps((Vec128)0x3F80000000000000uLL, v_divps(vector_66, vector_35),
                                                                   (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)entity_coords_2d), 31));
                                            LOW32(vector_37.m128d_f64[0]) = vector_36.m128_i32[1];
                                            *(uint64 *)((char *)vector_37.m128d_f64 + 4) =
                                                JOIN64(vector_36.m128_u32[3], vector_36.m128_u32[1]);
                                            HIGH32(vector_37.m128d_f64[1]) = vector_36.m128_i32[3];
                                            vector_66 = vector_36;
                                            vector_58 = (Vec128)vector_37;
                                            vector_36.m128_f32[0] = AS(float, compute_atan2(AS(vec_f4, *(double *)vector_36.m128_u64),
                                                                                            AS(vec_f4, vector_37.m128d_f64[0])));
                                            vector_38 = (Vec128)(uint64)wide_14;
                                            value_116 = vector_68.m128_u64[0];
                                            atan2_4 = vector_36.m128_f32[0];
                                            vector_39 = (Vec128)value_175;
                                            value_117 = current_bodyguard_handle_list_3 + vector_68.m128_u64[0];
                                            LOW32(wide_6) = DWORD1(wide_14);
                                            DWORD1(wide_6) = DWORD1(wide_14);
                                            DWORD2(wide_6) = (uint128)(uint64)wide_14 >> 96;
                                            HIGH32(wide_6) = DWORD2(wide_6);
                                            amount_27 = *((float *)&wide_14 + 1);
                                            if ((float)((float)((float)(*(float *)&wide_14 - *(float *)(current_bodyguard_handle_list_3 +
                                                                                                        vector_68.m128_u64[0] + 76)) *
                                                                (float)(*(float *)&wide_14 - *(float *)(current_bodyguard_handle_list_3 +
                                                                                                        vector_68.m128_u64[0] + 76))) +
                                                        (float)((float)(*((float *)&wide_14 + 1) -
                                                                        *(float *)(current_bodyguard_handle_list_3 + vector_68.m128_u64[0] +
                                                                                   80)) *
                                                                (float)(*((float *)&wide_14 + 1) -
                                                                        *(float *)(current_bodyguard_handle_list_3 + vector_68.m128_u64[0] +
                                                                                   80)))) > 0.090000004) {
                                                AT(uint64, value_117, 76) = wide_14;
                                                AT(uint32, value_117, 48) = menu_frame_counter;
                                            }
                                            LOW32(wide_8) = vector_39.m128_i32[1];
                                            *(uint64 *)((char *)&wide_8 + 4) = JOIN64(vector_39.m128_u32[3], vector_39.m128_u32[1]);
                                            HIGH32(wide_8) = vector_39.m128_i32[3];
                                            wide_7 = wide_8;
                                            value_118 =
                                                (*((uint64 *)&current_animal_attacker_ped_4 + 1) | (uint64)current_animal_attacker_ped_4 |
                                                 (uint64)current_guard_spawned_ped_2 | *((uint64 *)&current_guard_spawned_ped_2 + 1)) == 0;
                                            if (AT(uint32, value_117, 20) == 2 &&
                                                (float)((float)((float)(vector_39.m128_f32[0] - AT(float, value_117, 88)) *
                                                                (float)(vector_39.m128_f32[0] - AT(float, value_117, 88))) +
                                                        (float)((float)(vector_39.m128_f32[1] - AT(float, value_117, 92)) *
                                                                (float)(vector_39.m128_f32[1] - AT(float, value_117, 92)))) > 1600.0) {
                                                AT(uint32, value_117, 20) = 0;
                                                AT(uint32, value_117, 44) = 0;
                                            }
                                            vector_1 = vector_66;
                                            *(Vec128 *)vector_3.m256i_i8 = vector_66;
                                            vector_3.m256i_i64[2] = 0;
                                            vector_3.m256i_i64[3] = 0;
                                            vector_40 = vector_58;
                                            vector_40.m128_i32[1] = vector_66.m128_i32[0] ^ wide_11;
                                            vector_41.m128_i32[0] = vector_60.m128_i32[0];
                                            vector_41.m128_i32[1] = vector_60.m128_i32[0];
                                            vector_41.m128_i32[2] = vector_60.m128_i32[0];
                                            vector_41.m128_i32[3] = vector_60.m128_i32[0];
                                            vector_42 = v_fmadd213ps(vector_41, vector_40, vector_39);
                                            vector_40.m128_i32[0] = vector_61.m128_i32[0];
                                            vector_40.m128_i32[1] = vector_61.m128_i32[0];
                                            vector_40.m128_i32[2] = vector_61.m128_i32[0];
                                            vector_40.m128_i32[3] = vector_61.m128_i32[0];
                                            vector_43 = v_fmadd213ps(vector_40, vector_66, vector_42);
                                            vector_44.m128_i32[0] = vector_43.m128_i32[1];
                                            *(uint64 *)((char *)vector_44.m128_u64 + 4) =
                                                JOIN64(vector_43.m128_u32[3], vector_43.m128_u32[1]);
                                            vector_44.m128_i32[3] = vector_43.m128_i32[3];
                                            vector_58 = vector_43;
                                            vector_56 = vector_44;
                                            vector_66.m128_f32[0] =
                                                (float)((float)(*(float *)vector_38.m128d_f64 - vector_43.m128_f32[0]) *
                                                        (float)(*(float *)vector_38.m128d_f64 - vector_43.m128_f32[0])) +
                                                (float)((float)(*(float *)&wide_6 - vector_44.m128_f32[0]) *
                                                        (float)(*(float *)&wide_6 - vector_44.m128_f32[0]));
                                            if (value_118 && ped_action_saved_choice && vector_66.m128_f32[0] > 100.0 &&
                                                (uint32)(menu_frame_counter - AT(uint32, value_117, 48)) >= 0x97) {
                                                wide_12 = wide_6;
                                                vector_1 = (Vec128)AT(uint32, game_global_pointer_12, 120);
                                                *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                vector_3.m256i_i64[2] = 0;
                                                vector_3.m256i_i64[3] = 0;
                                                vector_59 = vector_39;
                                                wide_13 = wide_8;
                                                set_entity_position((int128 *)job_entity, vector_58.m128_f32[0], vector_56.m128_f32[0],
                                                                    vector_1.m128_f32[0], atan2_4);
                                                current_bodyguard_handle_list_5 = bodyguard_handle_list;
                                                *(uint64 *)(bodyguard_handle_list + value_116 + 76) = vector_58.m128_u64[0];
                                                *(uint32 *)(current_bodyguard_handle_list_5 + value_116 + 36) = 0;
                                                *(uint32 *)(current_bodyguard_handle_list_5 + value_116 + 48) = menu_frame_counter;
                                                amount_28 = sqrtf(vector_66.m128_f32[0]);
                                                value_119 = vector_65.m128_i32[0];
                                                *(uint32 *)(current_bodyguard_handle_list_5 + value_116 + 40) = menu_frame_counter + 30;
                                                *(uint32 *)(current_bodyguard_handle_list_5 + value_116 + 24) = 0;
                                                write_log_line("guard %d stuck %d m off its slot: placed", value_119,
                                                               (int64)amount_28 |
                                                                   ((int64)amount_28 >> 63) & (int64)(float)(amount_28 - 9.223372e18));
                                                amount_27 = *(float *)&wide_12;
                                                wide_7 = wide_13;
                                                vector_39 = vector_59;
                                                current_bodyguard_handle_list_3 = bodyguard_handle_list;
                                            }
                                            if (menu_frame_counter - *(uint32 *)(current_bodyguard_handle_list_3 + value_116 + 40) < 0)
                                                goto LABEL_720;
                                            value_120 = value_116 + current_bodyguard_handle_list_3;
                                            value_121 = 30;
                                            if (!ped_action_saved_choice)
                                                value_121 = 90;
                                            vector_45 = (Vec128)LOW32(atan2_4);
                                            AT(uint32, value_120, 40) = menu_frame_counter + value_121;
                                            vector_45.m128_f32[0] = vector_45.m128_f32[0] - AT(float, value_120, 84);
                                            if (vector_45.m128_f32[0] <= 3.1415927) {
                                                vector_46 = vector_45;
                                                vector_46.m128_f32[0] = vector_45.m128_f32[0] + 6.2831855;
                                                vector_1 = v_cmpltss(vector_45, (Vec128)0xC0490FDB);
                                                *(Vec128 *)vector_3.m256i_i8 = vector_1;
                                                vector_3.m256i_i64[2] = 0;
                                                vector_3.m256i_i64[3] = 0;
                                                LOW32(amount_29) = v_blendvps(vector_45, vector_46, vector_1).m128_u32[0];
                                            } else {
                                                amount_29 = vector_45.m128_f32[0] + -6.2831855;
                                            }
                                            if (AS_FLOAT(LOW32(amount_29) & 0x7FFFFFFF) > 0.34999999 ||
                                                (float)((float)((float)(vector_58.m128_f32[0] - AT(float, value_120, 68)) *
                                                                (float)(vector_58.m128_f32[0] - AT(float, value_120, 68))) +
                                                        (float)((float)(vector_56.m128_f32[0] - AT(float, value_120, 72)) *
                                                                (float)(vector_56.m128_f32[0] - AT(float, value_120, 72)))) > 1.0) {
                                                value_125 = AT(uint32, value_120, 44);
                                                value_126 = 1;
                                            } else {
                                                value_125 = AT(uint32, value_120, 44);
                                                value_126 = (uint32)(menu_frame_counter - value_125) >= 0x5B;
                                            }
                                            value_127 = vector_65.m128_u64[0];
                                            value_128 = 1;
                                            *(float *)&wide_12 =
                                                (float)((float)(*(float *)vector_38.m128d_f64 - vector_39.m128_f32[0]) *
                                                        (float)(*(float *)vector_38.m128d_f64 - vector_39.m128_f32[0])) +
                                                (float)((float)(amount_27 - *(float *)&wide_7) * (float)(amount_27 - *(float *)&wide_7));
                                            if (value_125) {
                                                if (ped_action_saved_choice) {
                                                    if (!(uint8)value_178)
                                                        value_128 = value_126 && vector_66.m128_f32[0] > 1.0;
                                                } else {
                                                    value_128 = *(float *)&wide_12 > 64.0;
                                                }
                                            }
                                            vector_59 = vector_39;
                                            wide_13 = wide_7;
                                            if (current_guard_spawned_ped_2 != 0) {
                                                is_guard_too_far_2 = is_guard_too_far(vector_65.m128_i32[0]);
                                                LOW32(wide_7) = wide_13;
                                                vector_39.m128_i32[0] = vector_59.m128_i32[0];
                                                value_129 = 1;
                                                if (!is_guard_too_far_2)
                                                    goto LABEL_673;
                                            }
                                            value_130 = 0;
                                            if (((current_animal_attacker_ped_4 == 0) & (uint8)value_128) == 1) {
                                                has_free_task_slots_3 = has_free_task_slots();
                                                LOW32(wide_7) = wide_13;
                                                vector_39.m128_i32[0] = vector_59.m128_i32[0];
                                                value_129 = 4;
                                                if (has_free_task_slots_3) {
                                                    vector_47 = (Vec128)(uint32)wide_12;
                                                    if (ped_action_saved_choice)
                                                        vector_47 = (Vec128)vector_66.m128_u32[0];
                                                    vector_48.m128_i32[0] = 0x40000000;
                                                    vector_48.m128_i32[1] = 0x40000000;
                                                    vector_48.m128_i32[2] = 0x40000000;
                                                    vector_48.m128_i32[3] = 0x40000000;
                                                    vector_49.m128_i32[0] = 1065353216;
                                                    vector_49.m128_i32[1] = 1065353216;
                                                    vector_49.m128_i32[2] = 1065353216;
                                                    vector_49.m128_i32[3] = 1065353216;
                                                    value_131 = vector_68.m128_u64[0];
                                                    value_132 = *(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 20);
                                                    vector_50 = v_blendvps(vector_49, vector_48, v_cmpltss((Vec128)0x41C80000u, vector_47));
                                                    vector_49.m128_i32[0] = 1077936128;
                                                    vector_49.m128_i32[1] = 1077936128;
                                                    vector_49.m128_i32[2] = 1077936128;
                                                    vector_49.m128_i32[3] = 1077936128;
                                                    value_133 = v_blendvps(vector_50, vector_49, v_cmpltss((Vec128)0x43C80000u, vector_47))
                                                                    .m128_u32[0];
                                                    if (value_132 == 2) {
                                                        *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                        *(uint128 *)&buffer_1[0].m256_f32[4] = model_hash;
                                                        for (nn = 8; nn != 18; nn += 2)
                                                            *(uint64 *)&buffer_1[0].m256_f32[nn] = 0;
                                                        *(uint128 *)buffer_1[1].m256_f32 =
                                                            JOIN64(vector_61.m128_u32[0], vector_60.m128_u32[0]);
                                                        *(uint64 *)&buffer_1[1].m256_f32[4] = value_133;
                                                        *(uint64 *)&buffer_1[1].m256_f32[6] = -1;
                                                        *(uint64 *)buffer_1[2].m256_f32 = 0;
                                                        call_native_guarded(NATIVE_TASK_GO_STRAIGHT_TO_COORD_RELATIVE_TO_ENTITY, buffer_1,
                                                                            9u, &vector_64);
                                                    } else if (value_132) {
                                                        *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                        *(uint128 *)&buffer_1[0].m256_f32[4] = model_hash;
                                                        *(uint64 *)buffer_1[1].m256_f32 = -1;
                                                        *(uint64 *)&buffer_1[1].m256_f32[2] = 1077936128;
                                                        *(uint64 *)&buffer_1[1].m256_f32[4] = value_133;
                                                        call_native_guarded(NATIVE_TASK_GO_TO_ENTITY, buffer_1, 7u, &vector_64);
                                                    } else {
                                                        *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                        *(uint128 *)&buffer_1[0].m256_f32[4] = model_hash;
                                                        for (i1 = 8; i1 != 28; i1 += 2)
                                                            *(uint64 *)&buffer_1[0].m256_f32[i1] = 0;
                                                        *(uint128 *)buffer_1[1].m256_f32 =
                                                            JOIN64(vector_61.m128_u32[0], vector_60.m128_u32[0]);
                                                        *(uint64 *)&buffer_1[1].m256_f32[4] = value_133;
                                                        *(uint64 *)&buffer_1[1].m256_f32[6] = -1;
                                                        value_134 = 1053609165;
                                                        if (!ped_action_saved_choice)
                                                            value_134 = 0x40000000;
                                                        *(uint64 *)buffer_1[2].m256_f32 = value_134;
                                                        *(uint64 *)&buffer_1[2].m256_f32[2] = 1;
                                                        call_native_guarded(NATIVE_TASK_FOLLOW_TO_OFFSET_OF_ENTITY, buffer_1, 0xEu,
                                                                            &vector_64);
                                                    }
                                                    if (*(float *)&wide_12 > 36.0 ||
                                                        (current_menu_frame_counter = 0, vector_66.m128_f32[0] > 36.0)) {
                                                        current_menu_frame_counter = 1;
                                                        if (menu_frame_counter)
                                                            current_menu_frame_counter = menu_frame_counter;
                                                    }
                                                    vector_51 = v_unpcklpd(vector_38, (Vec128)vector_58);
                                                    current_bodyguard_handle_list_8 = bodyguard_handle_list;
                                                    text_17 = "goto";
                                                    vector_1 = (Vec128)0x41200000u;
                                                    *(uint128 *)vector_3.m256i_i8 = 0x41200000u;
                                                    vector_3.m256i_i64[2] = 0;
                                                    vector_3.m256i_i64[3] = 0;
                                                    *(uint32 *)(bodyguard_handle_list + value_131 + 36) = current_menu_frame_counter;
                                                    *(Vec128 *)(current_bodyguard_handle_list_8 + value_131 + 60) = vector_51;
                                                    *(float *)(current_bodyguard_handle_list_8 + value_131 + 84) = atan2_4;
                                                    amount_30 = sqrtf(*(float *)&wide_12);
                                                    *(uint32 *)(current_bodyguard_handle_list_8 + value_131 + 44) = menu_frame_counter;
                                                    *(uint32 *)(current_bodyguard_handle_list_8 + value_131 + 24) = 0;
                                                    value_136 = *(uint32 *)(current_bodyguard_handle_list_8 + value_131 + 20);
                                                    if (!value_136)
                                                        text_17 = "offset";
                                                    if (value_136 == 2)
                                                        text_17 = "straight";
                                                    value_129 = 0;
                                                    amount_31 = sqrtf(vector_66.m128_f32[0]);
                                                    write_log_line("guard %d follow (%s) d %d m slot %d,%d dm off %d dm form %d", value_127,
                                                                   text_17,
                                                                   (int64)amount_30 |
                                                                       ((int64)amount_30 >> 63) & (int64)(float)(amount_30 - 9.223372e18),
                                                                   (int64)(float)(10.0 * vector_60.m128_f32[0]),
                                                                   (int64)(float)(10.0 * vector_61.m128_f32[0]),
                                                                   (int64)(float)(amount_31 * 10.0) |
                                                                       ((int64)(float)(amount_31 * 10.0) >> 63) &
                                                                           (int64)(float)((float)(amount_31 * 10.0) - 9.223372e18),
                                                                   ped_action_saved_choice);
                                                    vector_39.m128_i32[0] = vector_59.m128_i32[0];
                                                    LOW32(wide_7) = wide_13;
                                                LABEL_709:
                                                    amount_32 = vector_39.m128_f32[0] - *(float *)&peds_int_2eea78;
                                                    amount_33 = *(float *)&wide_7 - *(float *)&peds_int_2eea7c;
                                                    if (!vector_67.m128_i32[0]) {
                                                        peds_int_2eea78 = vector_39.m128_i32[0];
                                                        peds_int_2eea7c = wide_7;
                                                    }
                                                    value_91 = value_129 == 3;
                                                    value_116 = vector_68.m128_u64[0];
                                                    if (value_91) {
                                                        if (ped_action_saved_choice) {
                                                            if (!*(uint32 *)(bodyguard_handle_list + vector_68.m128_u64[0] + 24)) {
                                                                vector_1 = (Vec128)0x3F800000u;
                                                                *(uint128 *)vector_3.m256i_i8 = 0x3F800000u;
                                                                vector_3.m256i_i64[2] = 0;
                                                                vector_3.m256i_i64[3] = 0;
                                                                if (vector_66.m128_f32[0] < 1.0) {
                                                                    vector_1 = (Vec128)0x3D23D70Au;
                                                                    *(uint128 *)vector_3.m256i_i8 = 0x3D23D70Au;
                                                                    vector_3.m256i_i64[2] = 0;
                                                                    vector_3.m256i_i64[3] = 0;
                                                                    if ((float)((float)(amount_32 * amount_32) +
                                                                                (float)(amount_33 * amount_33)) < 0.039999999 &&
                                                                        has_free_task_slots()) {
                                                                        if (ped_action_saved_choice == 4) {
                                                                            HIGH32(amount_34) = vector_58.m128_i32[1];
                                                                            *(float *)&amount_34 =
                                                                                vector_58.m128_f32[0] - vector_59.m128_f32[0];
                                                                            vector_1 = vector_56;
                                                                            *(Vec128 *)vector_3.m256i_i8 = vector_56;
                                                                            vector_3.m256i_i64[2] = 0;
                                                                            vector_3.m256i_i64[3] = 0;
                                                                            HIGH32(amount_35) = vector_56.m128_i32[1];
                                                                            *(float *)&amount_35 =
                                                                                vector_56.m128_f32[0] - *(float *)&wide_13;
                                                                            atan2_4 = AS(float, compute_atan2(AS(vec_f4, amount_34),
                                                                                                              AS(vec_f4, amount_35)));
                                                                        }
                                                                        *(uint128 *)buffer_1[0].m256_f32 = *(uint128 *)job_entity;
                                                                        *(uint128 *)&buffer_1[0].m256_f32[4] = LOW32(atan2_4);
                                                                        call_native_guarded(NATIVE_TASK_ACHIEVE_HEADING, buffer_1, 4u,
                                                                                            &vector_64);
                                                                        *(uint32 *)(bodyguard_handle_list + value_116 + 24) = 1;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                LABEL_720:
                                                    current_bodyguard_handle_list_3 = bodyguard_handle_list;
                                                    goto LABEL_721;
                                                }
                                            } else {
                                                LOW8(value_130) = current_animal_attacker_ped_4 == 0;
                                                value_129 = value_130 | 2;
                                            }
                                        LABEL_673:
                                            if (!value_127 && value_129 != 3 && menu_frame_counter % 0x5Au <= 0x1D) {
                                                text_16 = "task pool full";
                                                if (value_129 == 2)
                                                    text_16 = "player in vehicle";
                                                if (value_129 == 1)
                                                    text_16 = "combat target";
                                                write_log_line("guards follow skipped: %s", text_16);
                                                LOW32(wide_7) = wide_13;
                                                vector_39.m128_i32[0] = vector_59.m128_i32[0];
                                            }
                                            goto LABEL_709;
                                        }
                                    }
                                    break;
                                }
                                game_global_pointer_15 = (float *)read_game_global_pointer(GAME_B4F6398);
                                frame_time = call_native_with_arguments(NATIVE_GET_FRAME_TIME, 0, 0, 0, 0, 0);
                                vector_67 = v_blendvps(
                                    (Vec128)0x3D088889u,
                                    v_blendvps((Vec128)0x3D088889u, (Vec128)frame_time, v_cmpless((Vec128)frame_time, (Vec128)0x3DCCCCCDu)),
                                    v_cmpltss((Vec128)0, (Vec128)frame_time));
                                value_159 = 0;
                                value_160 = 0;
                                for (i2 = 0;; ++i2) {
                                    if (value_160 == 5200) {
                                        possess_ped(&model_hash, (float *)&value_176, vector_57.m128_u32[0]);
                                        return;
                                    }
                                    entity_24 = get_entity_from_handle((uint64 *)(value_160 + bodyguard_handle_list));
                                    if (!entity_24 ||
                                        (value_161 = entity_24, game_global_pointer_15) &&
                                            *((uint8 *)game_global_pointer_15 + (AT(uint32, entity_24, 156) & 0x1FFFF)) >= 5u) {
                                        if (*(uint32 *)(bodyguard_handle_list + value_160 + 96))
                                            release_guard_blip(i2);
                                    } else {
                                        memset(buffer_1, 0, 64);
                                        memset(current_animal_attacker_ped_3, 0, 32);
                                        get_entity_coords_2d(entity_24, (float *)&wide_14);
                                        current_bodyguard_handle_list_13 = bodyguard_handle_list;
                                        vector_52 = (Vec128)AT(uint32, value_161, 120);
                                        value_162 = long_2eea90;
                                        value_163 = *(uint32 *)(bodyguard_handle_list + value_160 + 96);
                                        if (!value_163) {
                                            *(uint8 *)(long_2eea90 + value_159 + 24) = 0;
                                            vector_68 = vector_52;
                                            if (!peds_byte_2eea98) {
                                                *(uint64 *)buffer_1[0].m256_f32 = 4205537449LL;
                                                *(uint128 *)&buffer_1[0].m256_f32[2] =
                                                    AT(uint128, current_bodyguard_handle_list_13, value_160);
                                                *(uint64 *)&buffer_1[0].m256_f32[6] = 4205537449LL;
                                                call_native_guarded(NATIVE_BLIP_ADD_FOR_ENTITY, buffer_1, 8u,
                                                                    current_animal_attacker_ped_3);
                                                value_168 = *(uint64 *)current_animal_attacker_ped_3;
                                                *(uint32 *)(bodyguard_handle_list + value_160 + 96) =
                                                    *(uint32 *)current_animal_attacker_ped_3;
                                                *(uint8 *)(long_2eea90 + value_159 + 24) = value_168 != 0;
                                                if (!(uint32)value_168)
                                                    peds_byte_2eea98 = 1;
                                                write_log_line("guard %d entity blip %x", i2, value_168);
                                                vector_52.m128_i32[0] = vector_68.m128_i32[0];
                                                if (*(uint32 *)(bodyguard_handle_list + value_160 + 96)) {
                                                    *(uint128 *)vector_64.m256_f32 = *(uint32 *)(bodyguard_handle_list + value_160 + 96);
                                                    job_entity = (uint64)wide_14;
                                                    goto LABEL_820;
                                                }
                                            }
                                            *(uint64 *)&wide_10 = wide_14;
                                            *(uint64 *)buffer_1[0].m256_f32 = 4205537449LL;
                                            job_entity = (uint64)wide_14;
                                            DWORD2(wide_10) = vector_52.m128_i32[0];
                                            HIGH32(wide_10) = 0;
                                            *(uint128 *)&buffer_1[0].m256_f32[2] = wide_10;
                                            call_native_guarded(NATIVE_BLIP_ADD_FOR_COORDS, buffer_1, 3u, current_animal_attacker_ped_3);
                                            value_169 = *(uint32 *)current_animal_attacker_ped_3;
                                            *(uint32 *)(bodyguard_handle_list + value_160 + 96) = *(uint32 *)current_animal_attacker_ped_3;
                                            write_log_line("guard %d coords blip %x", i2, value_169);
                                            *(uint128 *)vector_64.m256_f32 = *(uint32 *)(bodyguard_handle_list + value_160 + 96);
                                            if (*(uint64 *)vector_64.m256_f32)
                                            LABEL_820:
                                                call_native_guarded(NATIVE_BLIP_SET_TEXT_BY_HASH, &vector_64, 2u,
                                                                    current_animal_attacker_ped_3);
                                            value_170 = long_2eea90;
                                            AT(uint64, long_2eea90, value_159) = job_entity;
                                            *(uint32 *)(value_170 + value_159 + 8) = vector_68.m128_i32[0];
                                            *(uint32 *)(value_170 + value_159 + 20) = menu_frame_counter;
                                            goto LABEL_822;
                                        }
                                        if (!*(uint8 *)(long_2eea90 + value_159 + 24)) {
                                            vector_53 = (Vec128)AT(uint32, long_2eea90, value_159);
                                            if (*(float *)&wide_14 == vector_53.m128_f32[0] &&
                                                *((float *)&wide_14 + 1) == *(float *)(long_2eea90 + value_159 + 4)) {
                                                vector_53.m128_i32[1] = *(uint32 *)(long_2eea90 + value_159 + 4);
                                            } else {
                                                value_164 = AT(uint64, bodyguard_handle_list, value_160);
                                                vector_68 = (Vec128)AT(uint32, value_161, 120);
                                                job_entity = (uint64)wide_14;
                                                *(uint64 *)&current_animal_attacker_ped_4 = value_164;
                                                value_165 = *(uint64 *)(bodyguard_handle_list + value_160 + 8);
                                                memset(&vector_64, 0, sizeof(vector_64));
                                                *((uint64 *)&current_animal_attacker_ped_4 + 1) = value_165;
                                                *(uint64 *)&wide_16 = 0;
                                                call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &current_animal_attacker_ped_4, 3u,
                                                                    &vector_64);
                                                value_162 = long_2eea90;
                                                value_166 = *(uint64 *)vector_64.m256_f32;
                                                AT(uint64, long_2eea90, value_159) = job_entity;
                                                *(uint32 *)(value_162 + value_159 + 8) = vector_68.m128_i32[0];
                                                *(uint64 *)(value_162 + value_159 + 12) = value_166;
                                                *(uint32 *)(value_162 + value_159 + 20) = menu_frame_counter;
                                                vector_53 = (Vec128)AT(uint64, value_162, value_159);
                                                value_163 = *(uint32 *)(bodyguard_handle_list + value_160 + 96);
                                            }
                                            value_167 = (uint32)(menu_frame_counter - *(uint32 *)(value_162 + value_159 + 20));
                                            *(uint64 *)buffer_1[0].m256_f32 = value_163;
                                            vector_54.m128_i32[0] = minf(0.5, (float)value_167 * vector_67.m128_f32[0]);
                                            vector_54.m128_i32[1] = vector_54.m128_i32[0];
                                            vector_54.m128_i32[2] = vector_54.m128_i32[0];
                                            vector_54.m128_i32[3] = vector_54.m128_i32[0];
                                            *(Vec128 *)&buffer_1[0].m256_f32[2] = v_movlhps(
                                                v_fmadd213ps(vector_54, (Vec128) * (uint64 *)(value_162 + value_159 + 12), vector_53),
                                                (Vec128) * (uint32 *)(value_162 + value_159 + 8));
                                            call_native_guarded(NATIVE_SET_BLIP_COORDS, buffer_1, 3u, current_animal_attacker_ped_3);
                                        }
                                    }
                                LABEL_822:
                                    value_160 += 104;
                                    value_159 += 28;
                                }
                            }
                        } else {
                            ped_model_type_byte = -1;
                        }
                        value_54 = 0;
                        goto LABEL_309;
                    }
                    if ((is_ped_action_allowed_flag & 1) != 0) {
                        if ((*(uint64 *)GAME_C7757FC)) {
                            is_ped_action_allowed_flag = 0;
                            if ((*(uint64 *)GAME_C7757FC) == 1) {
                                typed_model = -1;
                                value_21 = GAME_C775810;
                                do
                                    value_22 = *(uint8 *)value_21++;
                                while (value_22 == 32);
                                for (i3 = 0; value_22 && i3 < 0x27; ++i3) {
                                    *((uint8 *)buffer_1[0].m256_f32 + i3) = value_22;
                                    value_22 = AT(uint8, value_21, i3);
                                }
                                do {
                                    value_23 = i3;
                                    value_51 = i3-- == 0;
                                } while (!value_51 && *((uint8 *)&wide_11 + value_23 + 15) == 32);
                                *((uint8 *)buffer_1[0].m256_f32 + value_23) = 0;
                                *(uint64 *)current_animal_attacker_ped_3 = 0;
                                if (LOW8(buffer_1[0].m256_f32[0])) {
                                    typed_model = resolve_typed_model(buffer_1, (int64 *)current_animal_attacker_ped_3);
                                    value_24 = *(uint64 *)current_animal_attacker_ped_3;
                                } else {
                                    value_24 = 0;
                                }
                                if (typed_model >= 0 || value_24 != 0) {
                                    if (typed_model >= 0)
                                        value_24 = *(uint64 *)(local_player_slot_table + 12LL * (uint32)typed_model);
                                    open_model_picker(typed_model, value_24, buffer_1);
                                } else {
                                    write_log_line("guard model: no match for '%s'", (const char *)buffer_1);
                                    text_3 = translate_text("Nothing matches");
                                    notify_formatted("%s \"%s\"", text_3, (const char *)buffer_1);
                                }
                            }
                        }
                    }
                    if ((uint32)game_global_pointer_15 != 11)
                        goto LABEL_216;
                    vehicle_seat_occupant_2 = 0;
                    memset(&vector_64, 0, sizeof(vector_64));
                    current_animal_attacker_ped_4 = 0u;
                    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_64);
                    entity_8 = get_entity_from_handle(&model_hash);
                    vector_68.m128_u64[0] = get_entity_from_handle(&vector_64);
                    game_global_pointer_3 = read_game_global_pointer(GAME_E0ECE80);
                    game_global_pointer_4 = read_game_global_pointer(GAME_B4F6398);
                    value_25 = 0;
                    if (game_global_pointer_3) {
                        value_25 = 4096;
                        if (AT(uint32, game_global_pointer_3, 12) < 0x1000u)
                            value_25 = AT(uint32, game_global_pointer_3, 12);
                    }
                    *(uint64 *)&amount_2 = (uint32)value_176;
                    vector_1 = (Vec128)0x42C80000u;
                    *(uint128 *)vector_3.m256i_i8 = 0x42C80000u;
                    vector_3.m256i_i64[2] = 0;
                    vector_3.m256i_i64[3] = 0;
                    *(uint64 *)&job_entity = 0;
                    vector_63.m128_i32[0] = HIGH32(value_176);
                    vector_65.m128_i32[0] = value_176;
                    vector_67.m128_i32[0] = 1120403456;
                    vector_62.m128_i32[0] = value_177;
                    while (game_global_pointer_4 && vehicle_seat_occupant_2 < value_25) {
                        ped_3 = get_ped_by_pool_index(vehicle_seat_occupant_2);
                        ped_4 = ped_3;
                        if (ped_3)
                            value_26 = AT(uint64, ped_3, 32);
                        else
                            value_26 = 0;
                        if (value_26 && ped_4 != entity_8 && ped_4 != vector_68.m128_u64[0] && AT(uint8, ped_4, 48) == 3 &&
                            AT(uint32, value_26, 612) == -156825994 &&
                            *(uint8 *)(game_global_pointer_4 + (AT(uint32, ped_4, 156) & 0x1FFFF)) >= 5u &&
                            !is_entity_type_state_three(ped_4) && (uint32)is_ped_safe_to_use(ped_4)) {
                            get_entity_coords_2d(ped_4, buffer_1[0].m256_f32);
                            vector_1 = (Vec128)AT(uint32, ped_4, 120);
                            ped_5 = job_entity;
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] - vector_62.m128_f32[0];
                            *(Vec128 *)vector_3.m256i_i8 = vector_1;
                            vector_3.m256i_i64[2] = 0;
                            vector_3.m256i_i64[3] = 0;
                            amount_6 = (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                       (float)((float)((float)(buffer_1[0].m256_f32[0] - vector_65.m128_f32[0]) *
                                                       (float)(buffer_1[0].m256_f32[0] - vector_65.m128_f32[0])) +
                                               (float)((float)(buffer_1[0].m256_f32[1] - vector_63.m128_f32[0]) *
                                                       (float)(buffer_1[0].m256_f32[1] - vector_63.m128_f32[0])));
                            value_27 = vector_67.m128_f32[0] <= amount_6;
                            HIGH32(amount_2) = 0;
                            LOW32(amount_2) = minf(amount_6, vector_67.m128_f32[0]);
                            vector_67.m128_i32[0] = LOW32(amount_2);
                            if (!value_27)
                                ped_5 = ped_4;
                            *(uint64 *)&job_entity = ped_5;
                        }
                        ++vehicle_seat_occupant_2;
                    }
                    if ((uint64)job_entity) {
                        get_entity_script_handle(job_entity, &current_animal_attacker_ped_4);
                        current_animal_attacker_ped = current_animal_attacker_ped_4;
                    } else {
                        current_animal_attacker_ped = 0u;
                    }
                    if (current_animal_attacker_ped == 0) {
                        ped_health_state_2 = -1;
                    } else {
                        value_171 = 0;
                        ped_health_state_2 = call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, current_animal_attacker_ped,
                                                                        *((int64 *)&current_animal_attacker_ped + 1), 0, 0);
                        if (ped_health_state_2 >= 5) {
                            if (has_free_task_slots()) {
                                call_native_with_arguments(NATIVE_RESURRECT_PED, 2u, current_animal_attacker_ped_4,
                                                           *((int64 *)&current_animal_attacker_ped_4 + 1), 0, 0);
                                ped_max_health = call_native_with_arguments(NATIVE_GET_PED_MAX_HEALTH, 2u, current_animal_attacker_ped_4,
                                                                            *((int64 *)&current_animal_attacker_ped_4 + 1), 0, 0);
                                value_27 = ped_max_health <= 0;
                                ped_max_health_2 = ped_max_health;
                                ped_max_health_3 = 200;
                                amount_2 = 0.0;
                                if (!value_27)
                                    ped_max_health_3 = ped_max_health_2;
                                *(uint128 *)current_animal_attacker_ped_3 = current_animal_attacker_ped_4;
                                *(uint128 *)buffer_1[0].m256_f32 = current_animal_attacker_ped_4;
                                *(uint64 *)&buffer_1[0].m256_f32[4] = ped_max_health_3;
                                memset(&buffer_1[0].m256_f32[6], 0, sizeof(Vec256));
                                *(Vec256 *)&current_animal_attacker_ped_3[16] = block_244a20;
                                *(uint64 *)&current_animal_attacker_ped_3[48] = 0;
                                call_native_guarded(NATIVE_SET_ENTITY_HEALTH, buffer_1, 7u, &vector_64);
                                call_native_guarded(NATIVE_CLEAR_PED_TASKS_ADVANCED, current_animal_attacker_ped_3, 7u, &vector_64);
                                value_171 = 0;
                                current_animal_attacker_ped_2 = current_animal_attacker_ped_4;
                                ped_health_state_3 =
                                    call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, current_animal_attacker_ped_4,
                                                               *((int64 *)&current_animal_attacker_ped_4 + 1), 0, 0);
                                write_log_line("revive %x: state %d -> %d, health %d", (uint32)current_animal_attacker_ped_2,
                                               ped_health_state_2 & 0x7FFFFFFF, ped_health_state_3, ped_max_health_2);
                                play_ui_sound(3);
                                goto LABEL_216;
                            }
                            ped_health_state_2 &= ~0x80000000;
                            text_4 = "The game's task pool is full";
                        LABEL_214:
                            write_log_line("revive: nobody dead within 10 m (state %d)", ped_health_state_2);
                            text_2 = (char *)text_4;
                            goto LABEL_215;
                        }
                    }
                    text_4 = "Nobody dead within 10 m";
                    goto LABEL_214;
                }
                if (value_5 && are_handles_equal(&model_hash, &last_flagged_player_ped))
                    goto LABEL_72;
            LABEL_61:
                if (get_entity_from_handle(&last_flagged_player_ped)) {
                    if (!int_2eddf8 && (uint32)return_zero() != peds_int_2ee860 && (uint32)++peds_int_2ee864 < 0x12D)
                        goto LABEL_78;
                    if (peds_int_2ee85c) {
                        value_171 = 0;
                        call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, last_flagged_player_ped,
                                                   *((int64 *)&last_flagged_player_ped + 1), 57, 0);
                    }
                    if (!int_2eddf8) {
                        value_171 = 0;
                        call_native_with_arguments(NATIVE_SET_EVERYONE_IGNORE_PLAYER, 3u, last_flagged_player_ped,
                                                   *((int64 *)&last_flagged_player_ped + 1), 0, 0);
                    }
                }
                peds_int_2ee858 = 0;
                goto LABEL_70;
            }
            if (!value_5) {
                if (!peds_int_2ee858)
                    goto LABEL_78;
                goto LABEL_61;
            }
        } else {
            byte_2ee878 = 1;
            is_model_option_one_disabled = is_model_option_one_enabled == 0;
            is_model_option_two_disabled = is_model_option_two_enabled == 0;
            is_model_option_one_enabled = 1;
            is_model_option_two_enabled = 1;
        }
        if (menu_frame_counter % 0x1Eu == 13 && !ped_option_apply_delay) {
            value_171 = 0;
            if ((int)call_native_with_arguments(NATIVE_GET_PLAYER_WANTED_LEVEL, 2u, model_hash, *((int64 *)&model_hash + 1), 0, 0) > 0)
                ped_option_apply_delay = 2;
        }
        goto LABEL_55;
    }
}

extern Vec256 ymmword_2EF120;
extern Vec256 ymmword_244B60;

// Runs area actions on nearby targets such as zombie cleanup, fire and chaos. Careful: this C does not know
// where the original gets edx, xmm1_8, xmm2, xmm3 from; the ELF uses the exact code.
char update_world_chaos_options() {
    double amount_1, amount_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, model_hash, vector_28, vector_30;
    int player_position, player_position_2, value_1, value_2, current_zombie_count_setting, value_3, current_chaos_status_text, value_5,
        has_entity_component_bit_2, value_15, value_16, value_17, value_18, current_chaos_retry_at;
    int delete_leftover_zombies_2, has_model_loaded_2, value_21, value_22, value_25, value_28, value_35, value_38, game_global_pointer_3,
        value_47, value_50, value_53, value_58, value_59;
    int current_zombie_ped_count, value_61, game_global_pointer_8, value_65, value_66, ped_exclusion_reason, is_entity_a_bodyguard_2,
        is_ped_allowed_target_2, value_79, value_80, game_global_pointer_9, value_81, value_82, value_83;
    int is_ped_allowed_target_3, game_global_pointer_10, current_changed_ped_flag_count, value_89, value_91, game_global_pointer_11,
        value_98, value_101, value_103, current_changed_ped_flag_count_2, current_intimacy_route_choice, value_107, value_108,
        current_menu_frame_counter;
    int value_110, value_113, current_chaos_phase_started_at, current_changed_ped_flag_count_3, value_121, value_131, is_valid, value_137,
        value_140, value_142, value_143, squared_rainbow_color, value_147, current_wound_healing_mode;
    int value_155, value_156, current_wound_healing_mode_2, value_160, value_161, value_163, nearby_vehicle_handles, value_164, value_165,
        value_173, value_177;
    uint32 random_below, value_6, value_12, value_23, value_24, random_below_2, random_below_3, random_below_4, random_below_5, value_31,
        value_32, m, vehicle_seat_occupant, value_44;
    uint32 value_45, value_48, value_49, value_51, value_55, value_62, value_68, value_71, value_94, value_100, value_102, random_below_9,
        value_114, vehicle_seat_occupant_2;
    uint32 value_119, nn, value_120, value_122, random_below_11, value_130, value_132, random_below_12, random_below_13, value_145,
        value_146, value_148, value_154;
    int64 current_zombie_shared_counter, value_4, value_7, value_8, value_9, game_global_pointer, value_11, k, entity, entity_2, value_13,
        entity_3, entity_4, value_19;
    int64 current_zombie_mode_state, current_zombie_mode_state_2, value_26, explosion, current_zombie_mode_state_3, value_27, value_29, j,
        value_30, value_33, value_34, current_zombie_mode_state_4, value_36, value_37;
    int64 current_zombie_mode_state_5, entity_5, entity_6, entity_7, game_global_pointer_2, value_39, ped, value_42, value_46,
        game_global_pointer_4, game_global_pointer_5, game_global_pointer_6, value_52, n;
    int64 entity_8, entity_9, game_global_pointer_7, entity_10, current_chaos_ped_behaviour_mode_2, entity_11, value_63, value_64,
        entity_12, entity_13, current_chaos_position_owner_list, value_67, value_70, ii;
    int64 ped_exclusion_reason_2, ped_protection_reason, value_72, value_73, value_74, value_75, current_chaos_position_owner_list_2,
        value_76, value_78, value_84, value_85, value_87, current_body_prop_slots, value_88;
    int64 current_chaos_position_list, value_92, value_95, value_96, value_97, entity_14, value_104, current_chaos_position_list_2,
        value_106, ped_5, value_109, value_111, value_112, value_115;
    int64 game_global_pointer_12, ped_7, kk, game_global_pointer_13, game_global_pointer_14, value_116, ped_8, value_118, ped_9, value_123,
        value_124, value_125, game_global_pointer_15, value_126;
    int64 value_128, value_129, value_133, ped_10, value_134, value_135, value_136, value_138, value_139, value_141, i1, entity_15,
        game_global_pointer_16, value_144;
    int64 entity_16, game_global_pointer_17, ped_11, value_150, value_151, value_152, value_153, value_157, value_158, value_159,
        game_global_pointer_18, game_global_pointer_19, value_168, entity_17;
    int64 entity_18, value_170, current_chaos_ped_pair_list, value_171, value_172, current_zombie_entry_list_2, value_174, value_175,
        value_178, value_180, entity_19, value_181, game_global_pointer_20, entity_20;
    int64 entity_21, random_below_14, game_global_pointer_21, game_global_pointer_23, value_183;
    int128 wide_1, wide_2, wide_3, random_below_6, wide_4, wide_5, wide_6, wide_7, wide_8, game_global_pointer_22, game_global_pointer_24;
    float cos_approx_2, amount_2, amount_3, amount_4, amount_5, amount_6, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float random_below_7, amount_16, random_below_8, amount_17, random_below_10, amount_18, amount_19, amount_20, amount_21, amount_22,
        amount_23, amount_24, amount_25, amount_26;
    float amount_27, amount_28, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34;
    char value_10, value_14, current_chaos_option_mask, is_entity_population_type_2, value_54, value_56, value_60, player_info_byte,
        value_166;
    uint64 value_20, i, value_40, value_41, ped_2, value_43, ped_3, ped_4, value_99, ped_6, value_117, mm, value_127, i3;
    uint64 value_162, value_167, i4, i2, value_176, value_179, value_182;
    bool value_57, value_69, value_77, value_86, value_90, value_149, value_169;
    int64 value_93;
    uint8 value_105;
    int is_entity_within_radius_2;
    Vec256 vector_23, vector_24, vector_25, vector_26, vector_27, vector_29;
    int **pointer_1;
    int *pointer_2;
    uint8 *text;
    uint8 *utf8_string;
    uint8 *text_2;
    char *text_3;
    uint8 *text_4;
    char *text_5;
    uint32 *pointer_3;
    char *text_1;
    int *current_chaos_ped_behaviour_mode;
    int128 *pointer_4;
    uint32 *pointer_5;
    int128 *pointer_6;
    uint8 *pointer_7;
    uint8 *text_6;
    float *jj;
    Vec128 *pointer_8;
    Vec128 *pointer_9;
    Vec256 *pointer_10;
    int128 *pointer_11;
    int *current_chaos_ped_behaviour_mode_3;
    uint8 *text_7;
    char *text_8;
    char *text_9;
    int64 *tracked_entity_slot;
    int64 *pointer_12;
    uint64 *current_zombie_entry_list;
    uint64 *pointer_13;
    uint32 *pointer_14;
    uint64 *pointer_15;
    uint8 *text_10;
    uint8 buffer_1[48];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    memset_zero(vector_1);
    memset_zero(vector_2);
    memset_zero(vector_3);
    value_33 = 0;
    value_34 = 0;
    value_35 = 0;
    value_38 = 0;
    value_42 = 0;
    value_95 = 0;
    value_96 = 0;
    value_150 = 0;
    value_153 = 0;
    value_158 = 0;
    if (chaos_option_request == 17) {
        chaos_option_request = 0;
        reset_zombie_counters();
        ++option_change_revision;
    }
    if (chaos_option_request == 18) {
        chaos_option_request = 0;
        reset_zombie_settings();
        ++option_change_revision;
    }
    if (chaos_option_request == 19) {
        chaos_option_request = 0;
        clear_zombie_switches();
        ++option_change_revision;
    }
    player_position = get_player_position((int128 *)&model_hash, &value_182);
    vector_4 = (Vec128)LOW32(amount_34);
    player_position_2 = player_position;
    *(float *)&value_183 = amount_34;
    if (!player_position)
        vector_4 = (Vec128)0xBF800000;
    int_2ef05c = vector_4.m128_i32[0];
    update_timecycle_and_clouds(AS(vec_f4, vector_4), amount_1, AS(vec_f4, vector_1), AS(vec_f4, vector_2));
    if (peds_int_2ef098) {
        if (!chaos_next_run_at || menu_frame_counter - chaos_next_run_at >= 0) {
            value_1 = 150;
            if (peds_int_2cb194 >= 5)
                value_1 = 30 * peds_int_2cb194;
            chaos_next_run_at = menu_frame_counter + value_1;
            if (chaos_shared_block) {
                *(uint32 *)chaos_shared_block = 0;
                chaos_shared_block = 0;
            }
            random_below = get_random_below_1049e0(0xCu);
            pointer_1 = &(&peds_pointer_224ea0)[3 * random_below];
            if (random_below == 11) {
                chaos_weapon_choice = (int)(&pointer_224fc0)[2 * (uint32)get_random_below_1049e0(0xEu) + 1];
                peds_byte_2ef08c = 1;
            } else {
                pointer_2 = *pointer_1;
                if (**pointer_1)
                    goto LABEL_26;
                value_2 = *((uint32 *)pointer_1 + 2);
                chaos_shared_block = (int64)*pointer_1;
                *pointer_2 = value_2;
            }
            text = translate_text("Chaos: ");
            utf8_string = copy_utf8_string(&peds_data_2ef0a0, &chaos_status_text, text);
            text_2 = translate_text(pointer_1[2]);
            copy_utf8_string(utf8_string, &chaos_status_text, text_2);
            set_game_text_translated(&peds_data_2ef0a0);
        }
    } else {
        if (chaos_shared_block) {
            *(uint32 *)chaos_shared_block = 0;
            chaos_shared_block = 0;
        }
        if (peds_byte_2ef08c == 1) {
            chaos_weapon_choice = 1;
            peds_byte_2ef08c = 0;
        }
        chaos_next_run_at = 0;
    }
LABEL_26:
    current_zombie_count_setting = 200;
    if (zombie_count_setting <= 200)
        current_zombie_count_setting = zombie_count_setting;
    peds_int_2cb170 = current_zombie_count_setting;
    LOW32(current_zombie_shared_counter) = chaos_option_request;
    if (!player_position_2)
        return current_zombie_shared_counter;
    if (chaos_option_request == 4) {
        chaos_option_request = 0;
        if ((uint32)teleport_state) {
            LOW32(teleport_state) = 0;
            call_native_guarded(NATIVE_CLEAR_FOCUS, 0, 0, &vector_22);
        }
        get_vehicle_or_self_entity(&model_hash, &vector_25);
        set_entity_position((int128 *)&vector_25, *(float *)&value_182, *((float *)&value_182 + 1),
                            maxf((float)peds_int_2cb180, *(float *)&value_183 + 50.0), 1000000000.0);
        goto LABEL_39;
    }
    if (chaos_option_request != 3) {
        if ((uint32)(chaos_option_request - 15) >= 0xFFFFFFF6 && chaos_ped_behaviour_mode == 0) {
            chaos_option_request = 0;
            chaos_ped_behaviour_mode = current_zombie_shared_counter - 4;
            peds_byte_2e31d0 = 0;
            peds_byte_2e31c8 = 0;
            peds_byte_2e31c4 = 0;
            peds_int_2e31bc = 0;
            peds_int_2e31c0 = 0;
            goto LABEL_48;
        }
        if (!(chaos_ped_behaviour_mode | chaos_option_request ^ 0xF)) {
            chaos_option_request = 0;
            chaos_ped_behaviour_mode = 7;
            peds_byte_2e31c4 = 1;
            peds_int_2e31c0 = 1;
            peds_byte_2e31c8 = 0;
            peds_byte_2e31d0 = 0;
            peds_int_2e31bc = 0;
            goto LABEL_48;
        }
        if (chaos_option_request != 16)
            goto LABEL_48;
        chaos_option_request = 0;
        vector_29.m256_f32[0] = 0.0;
        memset(&vector_25, 0, sizeof(vector_25));
        if (!(uint32)get_waypoint_position(&vector_27)) {
            text_5 = "Set a waypoint on the map first";
            goto LABEL_739;
        }
        *(float *)&wide_1 = vector_27.m256_f32[1];
        DWORD1(wide_1) = LOW32(vector_27.m256_f32[1]);
        if ((float)((float)((float)(vector_27.m256_f32[0] - *(float *)&value_182) * (float)(vector_27.m256_f32[0] - *(float *)&value_182)) +
                    (float)((float)(vector_27.m256_f32[1] - *((float *)&value_182 + 1)) *
                            (float)(vector_27.m256_f32[1] - *((float *)&value_182 + 1)))) < 6400.0) {
            text_5 = "The waypoint is too close: the blast would kill you";
        LABEL_739:
            text_10 = translate_text(text_5);
            set_game_text_translated(text_10);
            text_3 = text_5;
            goto LABEL_35;
        }
        vector_22 = v_movlhps((Vec128) * (uint64 *)vector_27.m256_f32, (Vec128)0x447A0000u);
        *(uint64 *)buffer_1 = 1;
        *(uint64 *)&buffer_1[8] = &vector_29;
        HIGH32(wide_1) = (uint128) * (uint64 *)vector_27.m256_f32 >> 96;
        DWORD2(wide_1) = HIGH32(wide_1);
        game_global_pointer_24 = wide_1;
        game_global_pointer_22 = *(uint64 *)vector_27.m256_f32;
        call_native_guarded(NATIVE_TEST_VERTICAL_PROBE_AGAINST_ALL_WATER, &vector_22, 4u, &vector_25);
        chaos_saved_choice = game_global_pointer_22;
        peds_int_2ef0dc = game_global_pointer_24;
        if ((v_cmpltps((Vec128)0xC2480000, (Vec128)LOW32(vector_29.m256_f32[0])).m128_u8[0] &
             v_cmpltps((Vec128)LOW32(vector_29.m256_f32[0]), (Vec128)0x44610000u).m128_u8[0] & 1) != 0)
            amount_29 = vector_29.m256_f32[0] + 1.0;
        else
            amount_29 = *(float *)&value_183;
        if (!LOW32(vector_25.m256_f32[0]))
            amount_29 = *(float *)&value_183;
        peds_int_2ef0e0 = LOW32(amount_29);
        chaos_status_text = 1;
        chaos_loop_index = 0;
        chaos_wait_until = menu_frame_counter;
        write_log_line("nuke at %d %d %d (ground %d)", (int)*(float *)&game_global_pointer_22, (int)*(float *)&game_global_pointer_24,
                       (int)amount_29, LOW32(vector_25.m256_f32[0]));
    LABEL_39:
        play_ui_sound(3);
        goto LABEL_48;
    }
    chaos_option_request = 0;
    int_2df840 = 0;
    chaos_option_mask = ((peds_int_2cb174 != 0) + 2 * (peds_int_2cb178 != 0) + 4 * (peds_int_2ef060 != 0)) | (8 * (peds_int_2ef064 != 0));
    byte_2df844 = 0;
    *(float *)&chaos_option_radius = (float)peds_int_2cb17c;
    value_3 = 60;
    if (!chaos_option_mask)
        value_3 = 0;
    chaos_option_wait_frames = value_3;
    if (!(((peds_int_2cb174 != 0) + 2 * (peds_int_2cb178 != 0) + 4 * (peds_int_2ef060 != 0)) | (8 * (peds_int_2ef064 != 0)))) {
        text_3 = "Nothing selected to clear";
    LABEL_35:
        text_4 = translate_text(text_3);
        show_refusal_message(text_4);
    }
LABEL_48:
    current_chaos_status_text = chaos_status_text;
    if (chaos_status_text && menu_frame_counter - chaos_wait_until >= 0) {
        if (chaos_status_text < 7) {
            value_4 = 12 * (chaos_status_text - 1LL);
            value_5 = *(uint32 *)((char *)&peds_data_279f20 + value_4 + 4);
            pointer_3 = (uint32 *)((char *)&peds_data_279f20 + value_4);
            vector_5 = vector_3;
            for (vector_5.m128_f32[0] = (float)((float)(chaos_status_text - 1) * 0.40000001) +
                                        (float)((float)((float)chaos_loop_index * 6.2831855) / (float)value_5);
                 vector_5.m128_f32[0] > 3.1415925; vector_5.m128_f32[0] = vector_5.m128_f32[0] + -6.2831855) {
                ;
            }
            vector_6 = vector_5;
            vector_6.m128_f32[0] = vector_5.m128_f32[0] + -1.5707963;
            vector_7 = vector_6;
            vector_7.m128_f32[0] = (float)(vector_5.m128_f32[0] + -1.5707963) + 6.2831855;
            wide_2 = *pointer_3;
            vector_30 = v_blendvps(vector_6, vector_7, v_cmpltss(vector_6, (Vec128)0xC0490FDA));
            LOW32(game_global_pointer_22) = chaos_saved_choice;
            LOW32(game_global_pointer_24) = wide_2;
            *(float *)&game_global_pointer_22 =
                (float)(cos_approx(vector_5.m128_f32[0]) * *(float *)&wide_2) + *(float *)&game_global_pointer_22;
            LOW32(wide_8) = peds_int_2ef0dc;
            cos_approx_2 = cos_approx(vector_30.m128_f32[0]);
            vector_22.m128_i32[3] = 0;
            *(uint64 *)&buffer_1[8] = 0;
            *(uint64 *)&buffer_1[32] = 0;
            value_6 = current_chaos_status_text - 5;
            amount_2 = (float)(cos_approx_2 * *(float *)&game_global_pointer_24) + *(float *)&wide_8;
            if (value_6 < 2)
                amount_3 = 0.5;
            else
                amount_3 = 0.0;
            value_7 = (int)pointer_3[2];
            vector_22.m128_u64[0] = JOIN64(LOW32(amount_2), game_global_pointer_22);
            vector_22.m128_f32[2] = amount_3 + *(float *)&peds_int_2ef0e0;
            *(uint64 *)buffer_1 = value_7;
            value_8 = 1084227584;
            if (value_6 < 2)
                value_8 = 0;
            *(uint64 *)&buffer_1[16] = value_8;
            value_9 = 0x40000000;
            *(uint64 *)&buffer_1[24] = 1;
            if (value_6 < 2)
                value_9 = 1053609165;
            *(uint64 *)&buffer_1[40] = value_9;
            call_native_guarded(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, &vector_22, 8u, &vector_25);
            if (++chaos_loop_index >= value_5) {
                chaos_loop_index = 0;
                ++chaos_status_text;
                chaos_wait_until = menu_frame_counter + 8;
            }
        } else {
            chaos_status_text = 0;
        }
    }
    if (peds_byte_2e31c8 == 1 && !peds_int_2ef06c) {
        current_chaos_ped_behaviour_mode = &chaos_ped_behaviour_mode;
        text_1 = &peds_byte_2e31c4;
        value_10 = 0;
        goto LABEL_73;
    }
    if (peds_int_2ef06c && !chaos_ped_behaviour_mode && !chaos_option_request && !game_blocking_state_flags &&
        (uint32)(menu_frame_counter - peds_int_2ef068) >= 0x5B) {
        text_1 = &peds_byte_2e31d0;
        value_10 = 1;
        chaos_ped_behaviour_mode = 7;
        peds_byte_2e31c4 = 1;
        peds_int_2e31c0 = 1;
        peds_int_2ef068 = menu_frame_counter;
        current_chaos_ped_behaviour_mode = &peds_int_2e31bc;
    LABEL_73:
        *current_chaos_ped_behaviour_mode = 0;
        peds_byte_2e31c8 = value_10;
        *text_1 = 0;
    }
    if (int_2df834) {
        chaos_retry_at = 0;
        if (menu_frame_counter % 0x12Cu == 150)
            delete_leftover_zombies();
        if (!peds_byte_2ef0e8) {
            int_2df840 = 0;
            chaos_option_wait_frames = 60;
            chaos_option_mask = 2;
            chaos_option_radius = 1125515264;
            peds_byte_2ef0e8 = 1;
            byte_2df844 = 1;
        }
        if (!(uint32)take_button_press(4)) {
            vector_22.m128_u64[0] = 0;
            call_native_guarded(NATIVE_SET_PED_DENSITY_MULTIPLIER_THIS_FRAME, &vector_22, 1u, &vector_29);
            call_native_guarded(NATIVE_SET_SCENARIO_PED_DENSITY_MULTIPLIER_THIS_FRAME, &vector_22, 1u, &vector_29);
        }
        game_global_pointer = read_game_global_pointer(GAME_B4F6398);
        vector_30.m128_i32[0] = 30;
        if (menu_frame_counter % 0x1Eu) {
        LABEL_82:
            if (peds_int_2cb198 <= 0) {
                value_177 = 1;
            } else {
                if (peds_int_2cb198 <= 48) {
                    value_15 = peds_int_2cb198;
                LABEL_111:
                    if (peds_int_2ef0f0 < 0) {
                        value_16 = 0;
                    } else if (peds_int_2ef0f0 <= 2) {
                        value_16 = peds_int_2ef0f0;
                        value_17 = 30;
                        if (peds_int_2ef0f0)
                            value_17 = 8 * (peds_int_2ef0f0 == 1) + 2;
                        vector_30.m128_i32[0] = value_17;
                    } else {
                        value_16 = 2;
                        vector_30.m128_i32[0] = 2;
                    }
                    value_18 = *(uint32 *)zombie_mode_state;
                    if (*(uint32 *)zombie_mode_state == 3) {
                        vector_22.m128_u64[0] = AT(uint64, zombie_mode_state, 24);
                        vector_22.m128_u64[1] = AT(uint32, zombie_mode_state, 32);
                        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &vector_22, 2u, &vector_29);
                        if ((LOW8(vector_29.m256_f32[0]) & 1) != 0) {
                            *(uint32 *)zombie_mode_state = 2;
                            goto LABEL_179;
                        }
                        value_24 = AT(uint32, zombie_mode_state, 16) + 1;
                        AT(uint32, zombie_mode_state, 16) = value_24;
                        if (value_24 < 0x12D)
                            goto LABEL_179;
                        goto LABEL_178;
                    }
                    value_19 = AT(int, zombie_mode_state, 4);
                    value_20 = peds_data_279f70[value_19];
                    if (value_18 != 1) {
                        if (!value_18) {
                            if (AT(uint32, zombie_mode_state, 12) < value_15 &&
                                (uint32)menu_frame_counter % vector_30.m128_i32[0] == (uint32)vector_30.m128_i32[0] >> 1) {
                                vector_22 = (Vec128)value_20;
                                call_native_guarded(NATIVE_REQUEST_MODEL, &vector_22, 2u, &vector_29);
                                current_zombie_mode_state = zombie_mode_state;
                                *(uint32 *)zombie_mode_state = 1;
                                AT(uint32, current_zombie_mode_state, 16) = 0;
                                AT(uint32, current_zombie_mode_state, 8) = 0;
                            }
                            goto LABEL_179;
                        }
                        LOW32(game_global_pointer_21) = 6 << value_16;
                        *(uint64 *)&game_global_pointer_22 = read_game_global_pointer(GAME_E0DBCB0);
                        LOW32(game_global_pointer_24) = find_item_table_index(value_20);
                        value_25 = -2;
                        if (value_16 >= -1)
                            value_25 = value_16;
                        value_26 = 0;
                        LOW32(game_global_pointer_23) = value_25 + 2;
                        *(float *)&entity_21 = *(float *)&value_183 + 30.0;
                        LOW32(random_below_14) = value_15;
                        while ((uint32)value_26 != (uint32)game_global_pointer_23 && AT(uint32, zombie_mode_state, 12) < value_15 &&
                               AT(uint32, zombie_mode_state, 8) < (int)game_global_pointer_21 && (uint64)game_global_pointer_22 &&
                               (uint32)game_global_pointer_24) {
                            *(uint64 *)&wide_8 = value_26;
                            random_below_2 = get_random_below_1049e0(0xC9u);
                            random_below_3 = get_random_below_1049e0(0xC9u);
                            random_below_4 = get_random_below_1049e0(0x10u);
                            vector_23.m256_f32[0] = 0.0;
                            vector_8.m128_f32[0] = (float)random_below_4 + 20.0;
                            random_below_5 = random_below_2;
                            vector_9 = vector_3;
                            vector_9.m128_f32[0] = (float)random_below_2;
                            vector_10 = vector_9;
                            vector_10.m128_f32[1] = (float)random_below_3;
                            vector_9.m128_i32[0] = -1027080192;
                            vector_9.m128_i32[1] = -1027080192;
                            vector_9.m128_i32[2] = -1027080192;
                            vector_9.m128_i32[3] = -1027080192;
                            vector_11 = v_addps(vector_10, vector_9);
                            amount_6 = sqrtf((float)(vector_11.m128_f32[0] * vector_11.m128_f32[0]) +
                                             AS_FLOAT(v_mulps(vector_11, vector_11).m128_i32[1]));
                            vector_8.m128_i32[1] = vector_8.m128_i32[0];
                            vector_8.m128_i32[2] = vector_8.m128_i32[0];
                            vector_8.m128_i32[3] = vector_8.m128_i32[0];
                            LOW8(random_below_5) = amount_6 < 1.0;
                            vector_12 = v_mulps(vector_8, v_blendvps(vector_11, (Vec128)0x3F800000u,
                                                                     (Vec128)v_pslld(v_pbroadcastb((Vec128)random_below_5), 31)));
                            vector_11.m128_i32[0] = maxf(1.0, amount_6);
                            vector_11.m128_i32[1] = vector_11.m128_i32[0];
                            vector_11.m128_i32[2] = vector_11.m128_i32[0];
                            vector_11.m128_i32[3] = vector_11.m128_i32[0];
                            vector_13 = v_addps((Vec128)value_182, v_divps(vector_12, vector_11));
                            LOW32(amount_7) = vector_13.m128_i32[1];
                            HIGH32(amount_7) = vector_13.m128_i32[1];
                            vector_30 = vector_13;
                            if ((uint32)get_ground_height_at(&vector_23, *(double *)vector_13.m128_u64, amount_7, *(float *)&entity_21) !=
                                    2 ||
                                (*(uint64 *)vector_24.m256_f32 = vector_30.m128_u64[0], vector_24.m256_f32[2] = vector_23.m256_f32[0] + 1.0,
                                 (explosion = create_explosion(game_global_pointer_24, &vector_24, (uint128 *)game_global_pointer_22,
                                                               zombie_mode_state + 24)) == 0)) {
                                value_15 = random_below_14;
                                break;
                            }
                            pointer_6 = (int128 *)(zombie_mode_state + 16LL * AT(int, zombie_mode_state, 12) + 40);
                            get_entity_script_handle(explosion, pointer_6);
                            current_zombie_mode_state_3 = zombie_mode_state;
                            value_27 = AT(int, zombie_mode_state, 12);
                            AT(uint32, zombie_mode_state, 12) = value_27 + 1;
                            *(uint32 *)(current_zombie_mode_state_3 + 4 * value_27 + 808) = 0;
                            ++AT(uint32, current_zombie_mode_state_3, 8);
                            value_28 = AT(uint32, current_zombie_mode_state_3, 4);
                            *(uint128 *)vector_25.m256_f32 = *pointer_6;
                            *(uint128 *)&vector_25.m256_f32[4] = 0xF2BFE2u;
                            call_native_guarded(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, &vector_25, 3u, &vector_27);
                            value_29 = 1241501659;
                            if (value_28 != 2) {
                                value_29 = 3034486046LL;
                                if (peds_int_2ef110 == 2)
                                    value_29 = 1241501659;
                            }
                            *(uint64 *)&vector_25.m256_f32[4] = value_29;
                            call_native_guarded(NATIVE_SET_PED_BRAWLING_STYLE, &vector_25, 3u, &vector_27);
                            vector_30.m128_u64[0] = (uint64)pointer_6;
                            apply_zombie_ped_settings(pointer_6);
                            for (i = 0; i != 10; ++i) {
                                pointer_7 = (uint8 *)&peds_data_27a00f + i - 7;
                                if (i < 7)
                                    pointer_7 = (uint8 *)&peds_data_27a008 + i;
                                *(uint64 *)&vector_25.m256_f32[4] = *pointer_7;
                                *(uint64 *)&vector_25.m256_f32[6] = i < 7;
                                call_native_guarded(NATIVE_SET_PED_COMBAT_ATTRIBUTES, &vector_25, 4u, &vector_27);
                            }
                            *(uint64 *)&vector_25.m256_f32[4] = 2;
                            call_native_guarded(NATIVE_SET_PED_COMBAT_MOVEMENT, &vector_25, 3u, &vector_27);
                            *(uint128 *)&vector_25.m256_f32[4] = 8u;
                            call_native_guarded(NATIVE_SET_COMBAT_FLOAT, &vector_25, 4u, &vector_27);
                            *(uint64 *)&vector_25.m256_f32[4] = 1;
                            call_native_guarded(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, &vector_25, 3u, &vector_27);
                            *(uint64 *)&vector_25.m256_f32[4] = 169;
                            *(uint64 *)&vector_25.m256_f32[6] = 1;
                            call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, &vector_25, 4u, &vector_27);
                            *(uint64 *)&vector_25.m256_f32[4] = 197;
                            *(uint64 *)&vector_25.m256_f32[6] = 1;
                            call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, &vector_25, 4u, &vector_27);
                            if (peds_int_2ef110) {
                                *(uint64 *)&vector_25.m256_f32[4] = 2;
                                call_native_guarded(NATIVE_SET_PED_COMBAT_ABILITY, &vector_25, 3u, &vector_27);
                                *(uint64 *)&vector_25.m256_f32[4] = ((uint8)(peds_int_2ef110 != 1) << 22) | 0x40000000LL;
                                call_native_guarded(NATIVE_SET_PED_MIN_MOVE_BLEND_RATIO, &vector_25, 3u, &vector_27);
                                call_native_guarded(NATIVE_SET_PED_MAX_MOVE_BLEND_RATIO, &vector_25, 3u, &vector_27);
                                for (j = 0; j != 9; ++j) {
                                    *(uint64 *)&vector_25.m256_f32[4] = data_27a012[j];
                                    value_30 = 1051260355;
                                    if (peds_int_2ef110 == 1)
                                        value_30 = 1056964608;
                                    *(uint64 *)&vector_25.m256_f32[6] = value_30;
                                    call_native_guarded(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, &vector_25, 4u, &vector_27);
                                }
                            }
                            if (has_free_task_slots()) {
                                *(uint128 *)vector_25.m256_f32 = *(uint128 *)vector_30.m128_u64[0];
                                *(Vec128 *)&vector_25.m256_f32[4] = model_hash;
                                vector_26 = block_245120;
                                call_native_guarded(NATIVE_TASK_COMBAT_PED, &vector_25, 8u, &vector_29);
                            }
                            value_15 = random_below_14;
                            value_26 = (uint32)(wide_8 + 1);
                        }
                        if (AT(uint32, zombie_mode_state, 12) < value_15 &&
                            AT(uint32, zombie_mode_state, 8) < (int)game_global_pointer_21) {
                            if ((uint32)game_global_pointer_24) {
                                value_31 = AT(uint32, zombie_mode_state, 16) + 1;
                                AT(uint32, zombie_mode_state, 16) = value_31;
                                if (value_31 < 0x79)
                                    goto LABEL_179;
                            }
                        }
                    LABEL_178:
                        advance_zombie_update_phase();
                        goto LABEL_179;
                    }
                    has_model_loaded_2 = call_native_one_argument(NATIVE_HAS_MODEL_LOADED, peds_data_279f70[value_19]);
                    current_zombie_mode_state_2 = zombie_mode_state;
                    if (!has_model_loaded_2) {
                        value_32 = AT(uint32, zombie_mode_state, 16) + 1;
                        AT(uint32, zombie_mode_state, 16) = value_32;
                        if (value_32 < 0x12D)
                            goto LABEL_179;
                        goto LABEL_178;
                    }
                    value_21 = AT(uint32, zombie_mode_state, 4);
                    if (value_21) {
                        value_22 = 0;
                        if (value_21 != 1)
                            goto LABEL_174;
                        value_23 = 10;
                        pointer_5 = &peds_data_279fe0;
                    } else {
                        pointer_5 = &peds_data_279f90;
                        value_23 = 17;
                    }
                    value_22 = pointer_5[(uint32)get_random_below_1049e0(value_23)];
                LABEL_174:
                    AT(uint64, current_zombie_mode_state_2, 24) = game_2EC0430(value_20, value_22);
                    AT(uint32, current_zombie_mode_state_2, 32) = value_35;
                    current_zombie_mode_state_4 = zombie_mode_state;
                    value_36 = AT(uint32, zombie_mode_state, 24);
                    LOW8(value_37) = value_36 != 0;
                    if (value_36 == 0 && value_22 != 0) {
                        AT(uint64, current_zombie_mode_state_4, 24) = game_2EC0430(value_20, 0);
                        AT(uint32, current_zombie_mode_state_4, 32) = value_38;
                        current_zombie_mode_state_4 = zombie_mode_state;
                        value_36 = AT(uint32, zombie_mode_state, 24);
                    }
                    if (value_36) {
                        memset(&vector_25, 0, sizeof(vector_25));
                        game_1D07E80(current_zombie_mode_state_4 + 24, 0, &peds_data_2ef100, value_37, value_33, value_34, 0.0, 0, 0, 0,
                                     LOW32(vector_25.m256_f32[6]), 0, 0, 0, LOW32(vector_25.m256_f32[6]));
                        current_zombie_mode_state_5 = zombie_mode_state;
                        *(uint32 *)zombie_mode_state = 3;
                        AT(uint32, current_zombie_mode_state_5, 16) = 0;
                        goto LABEL_179;
                    }
                    goto LABEL_178;
                }
                value_177 = 48;
            }
            value_15 = value_177;
            goto LABEL_111;
        }
        value_12 = AT(uint32, zombie_mode_state, 12);
        LOW32(game_global_pointer_22) = HIGH32(value_182);
        LOW32(game_global_pointer_24) = value_182;
        wide_8 = (int128)AS(long, model_hash);
        while (1) {
            while (1) {
                if ((int)value_12 <= 0)
                    goto LABEL_82;
                value_13 = 16LL * --value_12;
                entity_3 = get_entity_from_handle((uint64 *)(zombie_mode_state + value_13 + 40));
                if (entity_3)
                    break;
                remove_zombie_from_list(value_12, 0);
            }
            entity_4 = entity_3;
            get_entity_coords_2d(entity_3, vector_27.m256_f32);
            amount_4 = vector_27.m256_f32[0];
            amount_5 = vector_27.m256_f32[1];
            if (game_global_pointer && (uint8)(*(uint8 *)(game_global_pointer + (AT(uint32, entity_4, 156) & 0x1FFFF)) - 5) <= 1u) {
                value_14 = 1;
                if (!*(uint32 *)(zombie_mode_state + 4LL * value_12 + 808))
                    *(uint32 *)(zombie_mode_state + 4LL * value_12 + 808) = menu_frame_counter;
            } else {
                value_14 = 0;
            }
            if ((float)((float)((float)(amount_4 - *(float *)&game_global_pointer_24) *
                                (float)(amount_4 - *(float *)&game_global_pointer_24)) +
                        (float)((float)(amount_5 - *(float *)&game_global_pointer_22) *
                                (float)(amount_5 - *(float *)&game_global_pointer_22))) <= 22500.0) {
                if (value_14) {
                    if ((uint32)(menu_frame_counter - *(uint32 *)(zombie_mode_state + 4LL * value_12 + 808)) >= 0x259)
                        goto LABEL_100;
                } else if (!(menu_frame_counter % 0x78u) && has_free_task_slots()) {
                    pointer_4 = (int128 *)(zombie_mode_state + value_13 + 40);
                    *(uint128 *)vector_25.m256_f32 = *pointer_4;
                    *(uint128 *)&vector_25.m256_f32[4] = wide_8;
                    vector_26 = block_245120;
                    apply_zombie_ped_settings(pointer_4);
                    call_native_guarded(NATIVE_TASK_COMBAT_PED, &vector_25, 8u, &vector_29);
                }
            } else {
            LABEL_100:
                remove_zombie_from_list(value_12, 1);
            }
        }
    }
    if (peds_byte_2ef0e8 == 1) {
        value_11 = 40;
        for (k = 0; k < AT(int, zombie_mode_state, 12); ++k) {
            vector_22 = AT(Vec128, zombie_mode_state, value_11);
            entity = get_entity_from_handle(&vector_22);
            delete_entity_by_handle((int128 *)&vector_22);
            has_entity_component_bit_2 = -1;
            if (entity)
                has_entity_component_bit_2 = has_entity_component_bit(entity);
            entity_2 = get_entity_from_handle((uint64 *)(value_11 + zombie_mode_state));
            write_log_line("zombie %d %x: DELETE_PED, owned %d, gone now %d", k, entity, has_entity_component_bit_2, entity_2 == 0);
            value_11 += 16;
        }
        AT(uint32, zombie_mode_state, 12) = 0;
        advance_zombie_update_phase();
        peds_byte_2ef0e8 = 0;
        current_chaos_retry_at = menu_frame_counter + 15;
        chaos_retry_at = menu_frame_counter + 15;
    } else {
        current_chaos_retry_at = chaos_retry_at;
    }
    if (current_chaos_retry_at && menu_frame_counter - current_chaos_retry_at >= 0) {
        delete_leftover_zombies_2 = delete_leftover_zombies();
        write_log_line("zombie sweep: %d removed", delete_leftover_zombies_2);
        chaos_retry_at = 0;
    }
LABEL_179:
    if (chaos_option_wait_frames) {
        --chaos_option_wait_frames;
        LOW32(game_global_pointer_22) = chaos_option_radius;
        *(uint128 *)buffer_1 = 0u;
        memset(&vector_25, 0, sizeof(vector_25));
        memset(&vector_27, 0, sizeof(vector_27));
        get_ped_vehicle((int128 *)&model_hash, &vector_22);
        *(uint64 *)&wide_8 = 0;
        call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &vector_25);
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_27);
        *(uint64 *)&game_global_pointer_24 = read_game_global_pointer(GAME_E0DBCB0);
        entity_5 = get_entity_from_handle(&vector_22);
        entity_6 = get_entity_from_handle(&vector_25);
        entity_7 = get_entity_from_handle(&vector_27);
        game_global_pointer_2 = read_game_global_pointer(GAME_DC27180);
        vector_30.m128_u64[0] = entity_7;
        if (game_global_pointer_2) {
            value_39 = AT(uint64, game_global_pointer_2, 32);
            game_global_pointer_3 = 6;
            if (value_39) {
                value_40 = AT(uint32, game_global_pointer_2, 12);
            } else {
                value_39 = 0;
                value_40 = 0;
            }
        } else {
            value_39 = 0;
            value_40 = 0;
            game_global_pointer_3 = 6;
        }
        value_41 = 0;
        game_global_pointer_21 = game_global_pointer_2;
        game_global_pointer_23 = value_39;
        LOW32(wide_7) = HIGH32(value_182);
        LOW32(entity_21) = value_182;
        *(float *)&random_below_14 = *(float *)&game_global_pointer_22 * *(float *)&game_global_pointer_22;
        while (1) {
            current_chaos_option_mask = chaos_option_mask;
            if ((chaos_option_mask & 1) == 0 || value_41 >= value_40 || !game_global_pointer_3)
                break;
            if ((~*(uint32 *)(value_39 + 4 * value_41) & 0x1FFFF) == 0) {
                ped = *(uint64 *)game_global_pointer_2 + value_41 * AT(uint32, game_global_pointer_2, 8);
                if (AT(uint8, ped, 48) == 2 && ped != entity_5 && ped != entity_6) {
                    LOW32(game_global_pointer_22) = game_global_pointer_3;
                    if ((uint32)is_entity_population_type(ped, 1u) && !(uint32)is_entity_owned_by_online(ped) &&
                        (get_entity_coords_2d(ped, vector_29.m256_f32),
                         (float)((float)((float)(AT(float, ped, 120) - *(float *)&value_183) *
                                         (float)(AT(float, ped, 120) - *(float *)&value_183)) +
                                 (float)((float)((float)(vector_29.m256_f32[0] - *(float *)&entity_21) *
                                                 (float)(vector_29.m256_f32[0] - *(float *)&entity_21)) +
                                         (float)((float)(vector_29.m256_f32[1] - *(float *)&wide_7) *
                                                 (float)(vector_29.m256_f32[1] - *(float *)&wide_7)))) <= *(float *)&random_below_14)) {
                        entity_19 = entity_6;
                        entity_20 = entity_5;
                        is_entity_population_type_2 = 1;
                        for (m = 0; m <= 0xF && (is_entity_population_type_2 & 1) != 0; ++m) {
                            vehicle_seat_occupant = get_vehicle_seat_occupant(ped, m, value_42);
                            is_entity_population_type_2 = 1;
                            if (vehicle_seat_occupant != 0x1FFFF) {
                                ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                                if (ped_2) {
                                    is_entity_population_type_2 = 0;
                                    if (ped_2 != (uint64)game_global_pointer_24 && ped_2 != vector_30.m128_u64[0])
                                        is_entity_population_type_2 = is_entity_population_type(ped_2, 1u);
                                }
                            }
                        }
                        if ((is_entity_population_type_2 & 1) != 0) {
                            game_2CCA6B0(ped);
                            game_global_pointer_3 = game_global_pointer_22 - 1;
                            *(uint64 *)&wide_8 = (uint32)(wide_8 + 1);
                        } else {
                            game_global_pointer_3 = game_global_pointer_22;
                        }
                        entity_5 = entity_20;
                        entity_6 = entity_19;
                    } else {
                        game_global_pointer_3 = game_global_pointer_22;
                    }
                    game_global_pointer_2 = game_global_pointer_21;
                    value_39 = game_global_pointer_23;
                }
            }
            ++value_41;
        }
        value_43 = vector_30.m128_u64[0];
        value_44 = 0;
        LOW32(game_global_pointer_22) = 6;
        while ((current_chaos_option_mask & 6) != 0 && value_44 <= 0x257 && (uint32)game_global_pointer_22) {
            value_45 = peds_int_2df84c++;
            ped_3 = get_ped_by_pool_index(value_45 % 0x258);
            if (ped_3 != 0 && ped_3 != (uint64)game_global_pointer_24 && ped_3 != value_43 && AT(uint8, ped_3, 48) == 3 &&
                (uint32)is_entity_population_type(ped_3, 2u) && !(uint32)is_entity_in_attach_list(ped_3) &&
                !(uint32)is_entity_owned_by_online(ped_3)) {
                value_46 = AT(uint64, ped_3, 32);
                value_47 = 4;
                if (value_46)
                    value_47 = 2 * (AT(uint32, value_46, 612) != -156825994) + 2;
                if ((value_47 & chaos_option_mask) != 0) {
                    get_entity_coords_2d(ped_3, vector_28.m128_f32);
                    if ((float)((float)((float)(AT(float, ped_3, 120) - *(float *)&value_183) *
                                        (float)(AT(float, ped_3, 120) - *(float *)&value_183)) +
                                (float)((float)((float)(vector_28.m128_f32[0] - *(float *)&entity_21) *
                                                (float)(vector_28.m128_f32[0] - *(float *)&entity_21)) +
                                        (float)((float)(vector_28.m128_f32[1] - *(float *)&wide_7) *
                                                (float)(vector_28.m128_f32[1] - *(float *)&wide_7)))) <= *(float *)&random_below_14) {
                        *(uint128 *)vector_23.m256_f32 = 0u;
                        get_entity_script_handle(ped_3, &vector_23);
                        *(uint128 *)vector_29.m256_f32 = *(uint128 *)vector_23.m256_f32;
                        *(uint64 *)&vector_29.m256_f32[4] = 0;
                        call_native_guarded(NATIVE_GET_VEHICLE_PED_IS_USING, &vector_29, 3u, &vector_24);
                        if (*(uint128 *)vector_24.m256_f32 == 0) {
                            call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &vector_29, 2u, &vector_24);
                            if (LOW32(vector_24.m256_f32[0]) != 1862763509 && !has_entity_component_bit(ped_3)) {
                                get_ped_vehicle_entity(ped_3);
                                LOW32(game_global_pointer_22) = game_global_pointer_22 - 1;
                                *(uint64 *)&wide_8 = (uint32)(wide_8 + 1);
                            }
                        }
                    }
                }
            }
            current_chaos_option_mask = chaos_option_mask;
            ++value_44;
        }
        game_global_pointer_4 = read_game_global_pointer(GAME_EB99520);
        game_global_pointer_5 = game_global_pointer_4;
        value_48 = 0;
        if (game_global_pointer_4 && (game_global_pointer_6 = AT(uint64, game_global_pointer_4, 32)) != 0) {
            value_49 = AT(uint32, game_global_pointer_4, 12);
        } else {
            game_global_pointer_6 = 0;
            value_49 = 0;
        }
        value_50 = 6;
        *(uint64 *)&game_global_pointer_24 = game_global_pointer_6;
        while ((chaos_option_mask & 8) != 0 && value_48 < value_49 && value_50) {
            value_51 = peds_int_2df850++ % value_49;
            if ((~*(uint32 *)(game_global_pointer_6 + 4LL * value_51) & 0x1FFFF) == 0) {
                value_52 = *(uint64 *)game_global_pointer_5 + value_51 * (uint64)AT(uint32, game_global_pointer_5, 8);
                if (AT(uint8, value_52, 48) == 4) {
                    if ((uint32)can_control_entity(*(uint64 *)game_global_pointer_5 +
                                                   value_51 * (uint64)AT(uint32, game_global_pointer_5, 8))) {
                        get_entity_coords_2d(value_52, (float *)&value_179);
                        amount_8 = (float)((float)(AT(float, value_52, 120) - *(float *)&value_183) *
                                           (float)(AT(float, value_52, 120) - *(float *)&value_183)) +
                                   (float)((float)((float)(*(float *)&value_179 - *(float *)&entity_21) *
                                                   (float)(*(float *)&value_179 - *(float *)&entity_21)) +
                                           (float)((float)(*((float *)&value_179 + 1) - *(float *)&wide_7) *
                                                   (float)(*((float *)&value_179 + 1) - *(float *)&wide_7)));
                        if (amount_8 <= *(float *)&random_below_14 && amount_8 >= 1.0) {
                            *(uint128 *)vector_23.m256_f32 = 0u;
                            get_entity_script_handle(value_52, &vector_23);
                            does_entity_need_control((int128 *)&vector_23);
                            *(uint64 *)vector_29.m256_f32 = &vector_28;
                            vector_28 = *(Vec128 *)vector_23.m256_f32;
                            call_native_guarded(NATIVE_DELETE_OBJECT, &vector_29, 1u, &vector_24);
                            --value_50;
                            *(uint64 *)&wide_8 = (uint32)(wide_8 + 1);
                        }
                    }
                    game_global_pointer_6 = game_global_pointer_24;
                }
            }
            ++value_48;
        }
        value_53 = wide_8 + int_2df840;
        int_2df840 += wide_8;
        if (!chaos_option_wait_frames || (uint32)wide_8 == 0 && chaos_option_wait_frames < 45) {
            chaos_option_wait_frames = 0;
            if (!byte_2df844) {
                if (value_53) {
                    play_ui_sound(3);
                } else {
                    text_6 = translate_text("Nothing to clear nearby");
                    show_refusal_message(text_6);
                }
            }
        }
    }
    for (n = 0; n != 384; n += 24) {
        if ((AT(uint64, body_prop_slots, n) || *(uint64 *)(body_prop_slots + n + 8)) &&
            (uint32)(menu_frame_counter - *(uint32 *)(body_prop_slots + n + 16)) >= 0xA) {
            entity_8 = get_entity_from_handle((uint64 *)(n + body_prop_slots));
            if (entity_8) {
                entity_9 = entity_8;
                if (AT(uint8, entity_8, 48) == 3) {
                    vector_22 = AT(Vec128, body_prop_slots, n);
                    call_native_guarded(NATIVE_IS_ENTITY_ON_FIRE, &vector_22, 2u, &vector_25);
                    value_54 = LOW8(vector_25.m256_f32[0]);
                    write_log_line("fun fire %x: on fire %d", AT(uint64, body_prop_slots, n), LOW8(vector_25.m256_f32[0]) & 1);
                    if ((value_54 & 1) == 0) {
                        get_entity_coords_2d(entity_9, vector_27.m256_f32);
                        *(float *)&value_55 = AT(float, entity_9, 120) + -0.89999998;
                        *(uint64 *)buffer_1 = *(uint64 *)vector_27.m256_f32;
                        *(uint64 *)&buffer_1[8] = value_55;
                        *(Vec256 *)&buffer_1[16] = peds_block_2451e0;
                        value_178 = 1036831949;
                        call_native_guarded(NATIVE_ADD_OWNED_EXPLOSION, &vector_22, 9u, &vector_25);
                    }
                }
            }
            AT(uint128, body_prop_slots, n) = 0u;
            break;
        }
    }
    is_target_filter_special = (is_zombie_mode_on | chaos_ped_behaviour_mode ^ 7) == 0;
    if (!chaos_ped_behaviour_mode)
        goto LABEL_416;
    game_global_pointer_7 = read_game_global_pointer(GAME_E0DBCB0);
    *(uint64 *)&wide_8 = 0;
    memset(&vector_27, 0, sizeof(vector_27));
    memset(&vector_24, 0, sizeof(vector_24));
    memset(&vector_23, 0, sizeof(vector_23));
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_27);
    entity_10 = get_entity_from_handle(&vector_27);
    current_chaos_ped_behaviour_mode_2 = (uint32)chaos_ped_behaviour_mode;
    *(uint64 *)&game_global_pointer_22 = entity_10;
    LOW8(amount_33) = (uint32)chaos_ped_behaviour_mode < 7;
    value_56 = 0x64u >> chaos_ped_behaviour_mode;
    game_global_pointer_20 = read_game_global_pointer(GAME_DC27180);
    game_global_pointer_23 = game_global_pointer_7;
    *(uint64 *)&game_global_pointer_24 = current_chaos_ped_behaviour_mode_2;
    game_global_pointer_21 = 0;
    value_57 = (int)current_chaos_ped_behaviour_mode_2 >= 6;
    if ((int)current_chaos_ped_behaviour_mode_2 >= 6) {
        get_ped_vehicle((int128 *)&model_hash, &vector_24);
        call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &vector_23);
        game_global_pointer_7 = game_global_pointer_23;
        game_global_pointer_21 = get_entity_from_handle(&vector_24);
        entity_11 = get_entity_from_handle(&vector_23);
        LOW32(current_chaos_ped_behaviour_mode_2) = game_global_pointer_24;
        *(uint64 *)&wide_8 = entity_11;
    }
    if ((uint32)current_chaos_ped_behaviour_mode_2 > 9)
        goto LABEL_271;
    value_58 = 22;
    if (_bittest(&value_58, current_chaos_ped_behaviour_mode_2)) {
        amount_9 = 150.0;
    LABEL_272:
        value_60 = 0;
        goto LABEL_273;
    }
    value_59 = 832;
    if (!_bittest(&value_59, current_chaos_ped_behaviour_mode_2)) {
    LABEL_271:
        amount_9 = peds_data_243390[(uint32)current_chaos_ped_behaviour_mode_2 == 5];
        goto LABEL_272;
    }
    amount_9 = 100.0;
    value_60 = 1;
LABEL_273:
    LOW8(amount_33) &= value_56;
    current_zombie_ped_count = zombie_ped_count;
    if ((float)peds_int_2cb170 <= amount_9 && zombie_ped_count == 0)
        amount_9 = (float)peds_int_2cb170;
    LOW32(entity_19) = value_57;
    value_61 = 16 * (LOW8(amount_33) ^ 1) + 16;
    if (value_60)
        value_61 = 8;
    game_global_pointer_8 = game_global_pointer_24;
    LOW32(value_183) = value_61;
    if (!peds_byte_2e31d0) {
        peds_byte_2e31d0 = 1;
        peds_int_2ef118 = 0;
        peds_int_2ef11c = 0;
        *(uint128 *)ymmword_2EF120.m256_f32 = 0u;
        *(uint128 *)&ymmword_2EF120.m256_f32[4] = 0u;
        *(uint128 *)&ymmword_2EF120.m256_f32[5] = 0u;
        *(uint128 *)&chaos_ped_total_count = 0u;
        peds_int_2e31cc = menu_frame_counter;
        if (game_global_pointer_20 != 0 && (int)game_global_pointer_24 >= 6) {
            value_181 = AT(uint64, game_global_pointer_20, 32);
            if (value_181) {
                value_62 = AT(uint32, game_global_pointer_20, 12);
            } else {
                value_181 = 0;
                value_62 = 0;
            }
        } else {
            value_62 = 600;
            value_181 = 0;
            if ((int)game_global_pointer_24 >= 6)
                value_62 = 0;
        }
        value_63 = 0;
        value_64 = 0;
        value_65 = 0;
        vector_30.m128_f32[0] = amount_9;
        *(float *)&random_below_14 = amount_9 * amount_9;
        LOW32(wide_7) = HIGH32(value_182);
        LOW32(entity_21) = value_182;
        *(float *)&entity_20 = amount_34;
        while (value_63 < current_zombie_ped_count && value_65 < 64) {
            entity_12 = get_entity_from_handle((uint64 *)(value_64 + zombie_ped_list));
            if (entity_12) {
                entity_13 = entity_12;
                if ((int)game_global_pointer_24 < 6 ? is_ped_allowed_target(entity_12, 0, game_global_pointer_23, game_global_pointer_22,
                                                                            game_global_pointer_21, wide_8)
                                                    : can_zombie_attack_target(entity_12, game_global_pointer_24, game_global_pointer_23,
                                                                               game_global_pointer_22, game_global_pointer_21, wide_8)) {
                    get_entity_coords_2d(entity_13, vector_22.m128_f32);
                    amount_10 = (float)((float)(AT(float, entity_13, 120) - *(float *)&entity_20) *
                                        (float)(AT(float, entity_13, 120) - *(float *)&entity_20)) +
                                (float)((float)((float)(vector_22.m128_f32[0] - *(float *)&entity_21) *
                                                (float)(vector_22.m128_f32[0] - *(float *)&entity_21)) +
                                        (float)((float)(vector_22.m128_f32[1] - *(float *)&wide_7) *
                                                (float)(vector_22.m128_f32[1] - *(float *)&wide_7)));
                    if (*(float *)&random_below_14 >= amount_10) {
                        current_chaos_position_owner_list = chaos_position_owner_list;
                        value_66 = peds_int_2ef11c + 1;
                        value_67 = 16LL * peds_int_2ef11c;
                        AT(uint64, chaos_position_owner_list, value_67) = entity_13;
                        *(uint32 *)(current_chaos_position_owner_list + value_67 + 8) = AT(uint32, entity_13, 156);
                        peds_int_2ef11c = value_66;
                        *(float *)(current_chaos_position_owner_list + value_67 + 12) = amount_10;
                    }
                }
            }
            amount_9 = vector_30.m128_f32[0];
            current_zombie_ped_count = zombie_ped_count;
            value_65 = peds_int_2ef11c;
            ++value_63;
            value_64 += 16;
        }
        is_zombie_mode_on = current_zombie_ped_count > 0;
        if (current_zombie_ped_count) {
            zombie_ped_count = 0;
            game_global_pointer_7 = game_global_pointer_23;
            game_global_pointer_8 = game_global_pointer_24;
            value_68 = 0;
        LABEL_299:
            value_70 = value_68;
            for (ii = 0;; ++ii) {
                if (ii == value_70)
                    goto LABEL_328;
                if (game_global_pointer_8 < 6) {
                    ped_4 = get_ped_by_pool_index(ii);
                } else if ((~*(uint32 *)(value_181 + 4 * ii) & 0x1FFFF) != 0) {
                    ped_4 = 0;
                } else {
                    ped_4 = *(uint64 *)game_global_pointer_20 + ii * AT(uint32, game_global_pointer_20, 8);
                }
                if (ped_4 != 0 && ped_4 != game_global_pointer_7 && ped_4 != (uint64)game_global_pointer_22) {
                    get_entity_coords_2d(ped_4, vector_22.m128_f32);
                    amount_11 = vector_22.m128_f32[0] - *(float *)&entity_21;
                    amount_12 = AT(float, ped_4, 120) - *(float *)&entity_20;
                    if ((float)((float)(amount_12 * amount_12) +
                                (float)((float)(amount_11 * amount_11) + (float)((float)(vector_22.m128_f32[1] - *(float *)&wide_7) *
                                                                                 (float)(vector_22.m128_f32[1] - *(float *)&wide_7)))) <=
                        *(float *)&random_below_14) {
                        ++LOW32(ymmword_2EF120.m256_f32[0]);
                        amount_32 = (float)(amount_12 * amount_12) +
                                    (float)((float)(amount_11 * amount_11) + (float)((float)(vector_22.m128_f32[1] - *(float *)&wide_7) *
                                                                                     (float)(vector_22.m128_f32[1] - *(float *)&wide_7)));
                        if ((int)game_global_pointer_24 < 6) {
                            value_71 = AT(uint32, ped_4, 156);
                            is_entity_a_bodyguard_2 = is_entity_a_bodyguard(ped_4);
                            ped_protection_reason = get_ped_protection_reason(ped_4, is_entity_a_bodyguard_2);
                            if (!(uint32)ped_protection_reason)
                                ped_protection_reason = 5;
                            ++LOW32(ymmword_2EF120.m256_f32[ped_protection_reason]);
                            LOW32(ymmword_2EF120.m256_f32[6]) += is_valid_pointer(AT(uint64, ped_4, 56)) ^ 1;
                            value_72 = game_6864E0(value_71);
                            value_73 = value_71;
                            game_global_pointer_7 = game_global_pointer_23;
                            LOW32(ymmword_2EF120.m256_f32[7]) += value_72 == 0;
                            peds_int_2ef140 += game_897140(value_73) == 0;
                        } else if (AT(uint8, ped_4, 48) == 2) {
                            ped_exclusion_reason = get_ped_exclusion_reason(ped_4);
                            ped_exclusion_reason_2 = 5;
                            if (ped_exclusion_reason)
                                ped_exclusion_reason_2 = (uint32)get_ped_exclusion_reason(ped_4);
                            ++LOW32(ymmword_2EF120.m256_f32[ped_exclusion_reason_2]);
                            LOW32(ymmword_2EF120.m256_f32[4]) += game_9F3320(AT(uint32, ped_4, 156)) == 0;
                        }
                        is_ped_allowed_target_2 = is_ped_allowed_target(ped_4, entity_19, game_global_pointer_7, game_global_pointer_22,
                                                                        game_global_pointer_21, wide_8);
                        amount_13 = amount_32;
                        if (is_ped_allowed_target_2) {
                            value_74 = peds_int_2ef11c;
                            if (peds_int_2ef11c == 64) {
                                value_75 = 63;
                                if (amount_32 >= AT(float, chaos_position_owner_list, 1020))
                                    goto LABEL_327;
                            } else {
                                value_75 = 63;
                                if (peds_int_2ef11c <= 63) {
                                    ++peds_int_2ef11c;
                                    value_75 = value_74;
                                }
                            }
                            current_chaos_position_owner_list_2 = chaos_position_owner_list;
                            value_76 = value_75 << 32;
                            for (jj = (float *)(chaos_position_owner_list + 16 * value_75);; jj -= 4) {
                                value_77 = value_75-- == 0;
                                if (value_77 || *(jj - 1) <= amount_13)
                                    break;
                                value_76 -= 0x100000000LL;
                                *(uint128 *)jj = *((uint128 *)jj - 1);
                            }
                            value_78 = value_76 >> 28;
                            AT(uint64, current_chaos_position_owner_list_2, value_78) = ped_4;
                            *(uint32 *)(current_chaos_position_owner_list_2 + value_78 + 8) = AT(uint32, ped_4, 156);
                            *(float *)(current_chaos_position_owner_list_2 + value_78 + 12) = amount_13;
                        }
                    }
                }
            LABEL_327:
                amount_9 = vector_30.m128_f32[0];
                game_global_pointer_8 = game_global_pointer_24;
            }
        }
        value_68 = value_62;
        game_global_pointer_7 = game_global_pointer_23;
        value_69 = value_62 <= 0x1000;
        game_global_pointer_8 = game_global_pointer_24;
        if (value_69)
            goto LABEL_299;
    LABEL_328:
        if (!peds_byte_2e31c8) {
            write_log_line("fun act %d: %d in %d m, seen %d", game_global_pointer_8, peds_int_2ef11c, (int)amount_9,
                           LOW32(ymmword_2EF120.m256_f32[0]));
            if (game_global_pointer_8 < 6) {
                game_global_pointer_7 = game_global_pointer_23;
                write_log_line("fun why: type %d perm %d dead %d nocomp %d ok %d | info nophys %d nohp %d nophyscomp %d",
                               LOW32(ymmword_2EF120.m256_f32[1]), LOW32(ymmword_2EF120.m256_f32[2]), LOW32(ymmword_2EF120.m256_f32[3]),
                               LOW32(ymmword_2EF120.m256_f32[4]), LOW32(ymmword_2EF120.m256_f32[5]), LOW32(ymmword_2EF120.m256_f32[6]),
                               LOW32(ymmword_2EF120.m256_f32[7]), peds_int_2ef140);
            } else {
                write_log_line("fun vwhy: nophys %d nophyscomp %d novehcomp %d no9F3320 %d ok %d", LOW32(ymmword_2EF120.m256_f32[1]),
                               LOW32(ymmword_2EF120.m256_f32[2]), LOW32(ymmword_2EF120.m256_f32[3]), LOW32(ymmword_2EF120.m256_f32[4]),
                               LOW32(ymmword_2EF120.m256_f32[5]));
            }
            game_global_pointer_8 = game_global_pointer_24;
        }
    }
    value_79 = 4 * (game_global_pointer_8 == 3) + 4;
    value_80 = 2;
    if (!is_zombie_mode_on)
        value_79 = 2;
    amount_31 = *(float *)&value_79;
    if (has_free_task_slots()) {
        if (LOW8(amount_33)) {
            value_80 = (menu_frame_counter & 3) == 0 || is_zombie_mode_on != 0 && peds_int_2ef118 == 0;
            game_global_pointer_9 = game_global_pointer_24;
        } else {
            if (is_zombie_mode_on)
                value_80 = 8;
            game_global_pointer_9 = game_global_pointer_24;
            if ((uint32)game_global_pointer_24 != 3 && is_zombie_mode_on)
                value_80 = 2 * ((uint32)game_global_pointer_24 == 1) + 2;
        }
    } else {
        game_global_pointer_9 = game_global_pointer_24;
        value_80 = 0;
    }
    value_81 = peds_int_2ef118;
    pointer_8 = &vector_28;
    entity_20 = (uint32)(game_global_pointer_9 - 3);
    while (1) {
        value_82 = peds_int_2ef11c;
        value_83 = peds_int_2e31bc;
        if (value_81 >= peds_int_2ef11c || !value_80 || peds_int_2e31bc >= (int)value_183)
            break;
        value_84 = 16LL * value_81;
        value_85 = AT(uint64, chaos_position_owner_list, value_84);
        if (AT(uint32, value_85, 156) != *(uint32 *)(chaos_position_owner_list + value_84 + 8) ||
            ((pointer_9 = pointer_8, (int)game_global_pointer_24 < 6) || !is_zombie_mode_on
                 ? (is_ped_allowed_target_3 =
                        is_ped_allowed_target(AT(uint64, chaos_position_owner_list, value_84), entity_19, game_global_pointer_7,
                                              game_global_pointer_22, game_global_pointer_21, wide_8))
                 : (is_ped_allowed_target_3 =
                        can_zombie_attack_target(AT(uint64, chaos_position_owner_list, value_84), game_global_pointer_24,
                                                 game_global_pointer_7, game_global_pointer_22, game_global_pointer_21, wide_8)),
             !is_ped_allowed_target_3)) {
            ++chaos_ped_total_count;
            goto LABEL_369;
        }
        LOW32(wide_7) = AT(uint32, value_85, 120);
        get_entity_coords_2d(value_85, (float *)&value_179);
        LOW32(random_below_14) = HIGH32(value_182);
        LOW32(entity_21) = value_182;
        vector_30 = (Vec128)value_179;
        if (!(uint32)get_entity_handle_limited(value_85, pointer_8, (int *)&amount_31)) {
            if (amount_31 == 0.0) {
                value_81 = peds_int_2ef118;
                value_82 = peds_int_2ef11c;
                value_83 = peds_int_2e31bc;
                break;
            }
        LABEL_367:
            ++peds_int_2ef148;
        LABEL_368:
            pointer_8 = pointer_9;
            goto LABEL_369;
        }
        if (get_entity_from_handle(pointer_8) != value_85)
            goto LABEL_367;
        game_global_pointer_10 = game_global_pointer_24;
        if ((int)game_global_pointer_24 <= 5) {
            if ((uint32)game_global_pointer_24 != 3 && ((uint32)game_global_pointer_24 == 4 || !is_zombie_mode_on)) {
                vector_22 = vector_28;
                *(uint64 *)buffer_1 = 0;
                call_native_guarded(NATIVE_GET_VEHICLE_PED_IS_USING, &vector_22, 3u, &vector_29);
                if (*(uint128 *)vector_29.m256_f32 != 0) {
                    ++peds_int_2ef14c;
                    goto LABEL_368;
                }
            }
            vector_22 = vector_28;
            call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &vector_22, 2u, &vector_29);
            amount_14 = vector_29.m256_f32[0];
            player_info_byte = get_player_info_byte(LOW_INT32(vector_29.m256_f32[0]));
            game_global_pointer_10 = game_global_pointer_24;
            value_86 = LOW32(amount_14) == 1862763509;
            game_global_pointer_7 = game_global_pointer_23;
            if (value_86 || (uint8)(player_info_byte - 3) >= 0xFEu) {
                peds_int_2ef14c += 0x10000;
                goto LABEL_368;
            }
        }
        LOW32(wide_3) = vector_30.m128_i32[1];
        *(uint64 *)((char *)&wide_3 + 4) = JOIN64(vector_30.m128_u32[3], vector_30.m128_u32[1]);
        HIGH32(wide_3) = vector_30.m128_i32[3];
        if (game_global_pointer_10 != 2) {
            if (game_global_pointer_10 == 1) {
                *(Vec128 *)vector_25.m256_f32 = vector_28;
                *(uint128 *)&vector_25.m256_f32[4] = 0u;
                memset(&vector_26, 0, 24);
                call_native_guarded(NATIVE_SET_ENTITY_HEALTH, &vector_25, 7u, &vector_29);
            } else {
                if (game_global_pointer_10 != 5) {
                    switch ((int)entity_20) {
                    case 0:
                        LOW32(game_global_pointer_20) = peds_int_2e31c0;
                        vector_22 = vector_28;
                        *(uint64 *)buffer_1 = 0;
                        *(float *)&value_181 = amount_34;
                        amount_32 = *(float *)&peds_int_2e31bc;
                        *(Vec256 *)&buffer_1[8] = peds_block_244fa0;
                        wide_7 = wide_3;
                        call_native_guarded(NATIVE_CLEAR_PED_TASKS_ADVANCED, &vector_22, 7u, &vector_29);
                        *(uint64 *)buffer_1 = 0;
                        call_native_guarded(NATIVE_FREEZE_ENTITY_POSITION, &vector_22, 3u, &vector_29);
                        amount_15 = *(float *)&wide_7;
                        current_changed_ped_flag_count = changed_ped_flag_count;
                        while (current_changed_ped_flag_count > 0) {
                            if (*(uint64 *)(changed_ped_flag_list + 24LL * (uint32)--current_changed_ped_flag_count) == value_85) {
                                restore_changed_entity_flags(current_changed_ped_flag_count);
                                amount_15 = *(float *)&wide_7;
                            }
                        }
                        value_89 = 0;
                        value_90 = (uint32)game_global_pointer_20 == 0;
                        pointer_11 = (int128 *)pointer_9;
                        value_91 = LOW_INT32(amount_32) % 8;
                        if (!peds_int_2e31c0) {
                            vector_14 = vector_3;
                            vector_14.m128_f32[0] = (float)((float)(uint32)get_random_below_1049e0(9u) + *(float *)&entity_21) + -4.0;
                            vector_30 = vector_14;
                            pointer_11 = (int128 *)pointer_9;
                            amount_15 = (float)((float)(uint32)get_random_below_1049e0(9u) + *(float *)&random_below_14) + -4.0;
                        }
                        LOW8(value_89) = value_90;
                        *(float *)&random_below_14 =
                            (float)((float)value_91 * *(float *)((char *)&peds_data_2446e0 + (uint32)(4 * value_89))) +
                            (float)(*(float *)&value_181 + *(float *)((char *)&peds_data_243fc8 + (uint32)(4 * value_89)));
                        set_entity_position(pointer_11, vector_30.m128_f32[0], amount_15, *(float *)&random_below_14, 1000000000.0);
                        current_chaos_position_list = chaos_position_list;
                        random_below_6 = (uint32)random_below_14;
                        value_92 = 32LL * (peds_int_2e31bc % 32);
                        AT(Vec128, chaos_position_list, value_92) = vector_28;
                        *(uint32 *)(current_chaos_position_list + value_92 + 16) = random_below_6;
                        game_global_pointer_7 = game_global_pointer_23;
                        *(uint32 *)(current_chaos_position_list + value_92 + 20) = menu_frame_counter;
                        *(uint8 *)(current_chaos_position_list + value_92 + 24) = 0;
                        goto LABEL_381;
                    case 1:
                        if ((uint32)play_clip_on_ped(value_85, (int128 *)pointer_8, 0xBB8u))
                            goto LABEL_381;
                        ++peds_int_2ef150;
                        break;
                    case 3:
                        *(Vec128 *)vector_25.m256_f32 = vector_28;
                        *(uint128 *)&vector_25.m256_f32[4] = 1u;
                        *(uint128 *)vector_26.m256_f32 = 0u;
                        call_native_guarded(NATIVE_EXPLODE_VEHICLE, &vector_25, 6u, &vector_29);
                        goto LABEL_381;
                    case 4:
                        vector_30.m128_f32[0] = (float)(uint32)get_random_below_1049e0(9u) + -4.0;
                        *(float *)&random_below_14 = (float)(uint32)get_random_below_1049e0(9u) + -4.0;
                        value_94 = 20;
                        if (!peds_int_2e31c0)
                            value_94 = 10;
                        value_93 = peds_int_2e31c0 == 0;
                        random_below_7 = (float)(uint32)get_random_below_1049e0(value_94) + peds_data_242688[value_93];
                        game_global_pointer_7 = game_global_pointer_23;
                        set_entity_velocity((int128 *)pointer_8, 1, vector_30.m128_f32[0], *(float *)&random_below_14, random_below_7);
                        goto LABEL_381;
                    case 5:
                        vector_22 = vector_28;
                        *(uint64 *)buffer_1 = 0;
                        *(uint64 *)&buffer_1[8] = 1;
                        *(uint64 *)&buffer_1[16] = 1;
                        call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_ON, &vector_22, 5u, &vector_29);
                        *(uint64 *)buffer_1 = 0;
                        call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_HEALTH, &vector_22, 3u, &vector_29);
                        if (game_4029D0(AT(uint32, value_85, 156), &vector_22, value_95, value_96)) {
                            *(uint64 *)buffer_1 = 1;
                            call_native_guarded(NATIVE_SET_VEHICLE_UNDRIVEABLE, &vector_22, 3u, &vector_29);
                        }
                        goto LABEL_381;
                    case 6:
                        value_87 = GAME_4EF2620;
                        pointer_10 = &vector_25;
                        *(Vec128 *)vector_25.m256_f32 = vector_28;
                        *(uint128 *)&vector_25.m256_f32[4] = *(uint128 *)ymmword_244B60.m256_f32;
                        *(uint128 *)vector_26.m256_f32 = *(uint128 *)&ymmword_244B60.m256_f32[4];
                        *(uint128 *)&vector_26.m256_f32[4] = 0u;
                        value_180 = 0;
                        goto LABEL_377;
                    default:
                        call_native_guarded(NATIVE_START_VEHICLE_ALARM, pointer_8, 2u, &vector_29);
                        goto LABEL_381;
                    }
                    goto LABEL_368;
                }
                vector_22 = vector_28;
                *(uint64 *)buffer_1 = 1065353216;
                *(uint128 *)&buffer_1[8] = 0u;
                call_native_guarded(NATIVE_START_ENTITY_FIRE, &vector_22, 5u, &vector_29);
                current_body_prop_slots = body_prop_slots;
                value_88 = 24LL * (peds_int_2e31bc % 16);
                AT(Vec128, body_prop_slots, value_88) = vector_28;
                *(uint32 *)(current_body_prop_slots + value_88 + 16) = menu_frame_counter;
            }
            goto LABEL_381;
        }
        if ((float)((float)((float)(vector_30.m128_f32[0] - *(float *)&entity_21) * (float)(vector_30.m128_f32[0] - *(float *)&entity_21)) +
                    (float)((float)(vector_30.m128_f32[1] - *(float *)&random_below_14) *
                            (float)(vector_30.m128_f32[1] - *(float *)&random_below_14))) >= 25.0) {
            value_87 = NATIVE_ADD_OWNED_EXPLOSION;
            pointer_10 = (Vec256 *)&vector_22;
            vector_22 = model_hash;
            *(uint64 *)buffer_1 = vector_30.m128_u64[0];
            *(uint64 *)&buffer_1[8] = (uint32)wide_7;
            *(Vec256 *)&buffer_1[16] = block_244ae0;
            value_178 = 1053609165;
        LABEL_377:
            call_native_guarded(value_87, pointer_10, 9u, &vector_29);
        LABEL_381:
            ++peds_int_2e31bc;
            --value_80;
            goto LABEL_368;
        }
    LABEL_369:
        value_81 = ++peds_int_2ef118;
    }
    if (value_81 >= value_82 || value_83 >= (int)value_183 || (uint32)(menu_frame_counter - peds_int_2e31cc) >= 0x259) {
        if (!peds_byte_2e31c8)
            write_log_line("fun act %d done %d: changed %d nohandle %d seated %d friend %d notasks %d", (uint32)game_global_pointer_24,
                           value_83, chaos_ped_total_count, peds_int_2ef148, (uint16)peds_int_2ef14c, HIGH16(peds_int_2ef14c),
                           peds_int_2ef150);
        if (peds_byte_2e31c4 == 1) {
            current_chaos_ped_behaviour_mode_3 = &peds_int_2e31bc;
            chaos_ped_behaviour_mode = 3;
            peds_int_2e31c0 += peds_int_2e31bc;
            peds_byte_2e31c4 = 0;
            peds_byte_2e31d0 = 0;
        } else if (peds_byte_2e31c8) {
            current_chaos_ped_behaviour_mode_3 = &chaos_ped_behaviour_mode;
        } else {
            current_chaos_ped_behaviour_mode_3 = &chaos_ped_behaviour_mode;
            if (peds_int_2e31bc || peds_int_2e31c0 >= 2) {
                play_ui_sound(3);
            } else {
                text_7 = translate_text("No nearby targets found");
                show_refusal_message(text_7);
            }
        }
        *current_chaos_ped_behaviour_mode_3 = 0;
    }
LABEL_416:
    game_global_pointer_11 = 2;
    value_97 = 0;
    value_98 = 1;
    value_99 = 0;
    LOW32(game_global_pointer_22) = 3;
    while (2) {
        if (value_99 <= 0x1F && game_global_pointer_11) {
            value_100 = value_98;
            value_101 = *(uint8 *)(chaos_position_list + value_97 + 24);
            if (*(uint8 *)(chaos_position_list + value_97 + 24)) {
                if (value_101 == 1)
                    value_100 = 30;
                else
                    value_100 = 20 * value_101 + 30;
            }
            value_102 = menu_frame_counter - *(uint32 *)(chaos_position_list + value_97 + 20);
            if ((AT(uint64, chaos_position_list, value_97) || *(uint64 *)(chaos_position_list + value_97 + 8)) && value_102 >= value_100) {
                LOW32(game_global_pointer_24) = game_global_pointer_11;
                value_103 = value_98;
                entity_14 = get_entity_from_handle((uint64 *)(chaos_position_list + value_97));
                if (!entity_14 || (value_104 = entity_14, AT(uint8, entity_14, 48) != 3 || value_102 >= 0x12D)) {
                    current_chaos_position_list_2 = chaos_position_list;
                    goto LABEL_429;
                }
                current_chaos_position_list_2 = chaos_position_list;
                value_105 = *(uint8 *)(chaos_position_list + value_97 + 24) + 1;
                *(uint8 *)(chaos_position_list + value_97 + 24) = value_105;
                amount_16 = AT(float, value_104, 120);
                vector_22 = AT(Vec128, current_chaos_position_list_2, value_97);
                if (value_102 < 2) {
                LABEL_435:
                    *(float *)&value_183 = amount_16;
                    if (value_105 >= 3u) {
                        *(Vec128 *)vector_29.m256_f32 = vector_22;
                        *(uint64 *)&vector_29.m256_f32[4] = 0;
                        *(Vec128 *)vector_27.m256_f32 = vector_22;
                        *(uint128 *)&vector_27.m256_f32[4] = 0u;
                        call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &vector_27, 4u, &vector_25);
                        call_native_guarded(NATIVE_FREEZE_ENTITY_POSITION, &vector_29, 3u, &vector_25);
                    }
                    get_entity_coords_2d(value_104, vector_27.m256_f32);
                    add_explosion_at_position(vector_27.m256_f32[0] + 0.60000002, vector_27.m256_f32[1], *(float *)&value_183 + -1.0, 0.0);
                    value_98 = value_103;
                    set_entity_velocity((int128 *)(value_97 + chaos_position_list), value_103, 0.0, 0.0, -4.0);
                    game_global_pointer_11 = game_global_pointer_24 - 1;
                } else {
                    if ((float)(*(float *)(current_chaos_position_list_2 + value_97 + 16) + -3.0) <= amount_16) {
                        *(float *)&value_183 = amount_16;
                        call_native_guarded(NATIVE_IS_PED_RAGDOLL, &vector_22, 2u, &vector_25);
                        current_chaos_position_list_2 = chaos_position_list;
                        if ((LOW8(vector_25.m256_f32[0]) & 1) == 0) {
                            amount_16 = *(float *)&value_183;
                            value_105 = *(uint8 *)(chaos_position_list + value_97 + 24);
                            goto LABEL_435;
                        }
                    }
                LABEL_429:
                    value_98 = value_103;
                    game_global_pointer_11 = game_global_pointer_24;
                    AT(uint128, current_chaos_position_list_2, value_97) = 0u;
                }
            }
            ++value_99;
            value_97 += 32;
            continue;
        }
        break;
    }
    if (peds_int_2ef178) {
        *(float *)&game_global_pointer_24 = (float)peds_int_2cb170;
        current_changed_ped_flag_count_2 = changed_ped_flag_count;
        *(float *)&value_183 = (float)peds_int_2cb170 + 20.0;
        while (current_changed_ped_flag_count_2 > 0 && !(menu_frame_counter % 0xAu)) {
            value_106 = 24LL * (uint32)--current_changed_ped_flag_count_2;
            ped_5 = AT(uint64, changed_ped_flag_list, value_106);
            if (AT(uint32, ped_5, 156) != *(uint32 *)(changed_ped_flag_list + value_106 + 8) ||
                !is_entity_within_radius(ped_5, (float *)&value_182, *(float *)&value_183))
                restore_changed_entity_flags(current_changed_ped_flag_count_2);
        }
        *(uint128 *)buffer_1 = 0u;
        get_ped_vehicle((int128 *)&model_hash, &vector_22);
        game_global_pointer_12 = read_game_global_pointer(GAME_E0DBCB0);
        vehicle_seat_occupant_2 = 0;
        vector_30.m128_u64[0] = get_entity_from_handle(&vector_22);
        while (vehicle_seat_occupant_2 <= 0x257 && changed_ped_flag_count < 96) {
            ped_6 = get_ped_by_pool_index(vehicle_seat_occupant_2);
            if (ped_6) {
                ped_7 = ped_6;
                if (ped_6 != game_global_pointer_12 && AT(uint8, ped_6, 48) == 3 &&
                    is_entity_within_radius(ped_6, (float *)&value_182, *(float *)&game_global_pointer_24)) {
                    for (kk = 0; kk != 1024; kk += 32) {
                        if ((AT(uint64, chaos_position_list, kk) || *(uint64 *)(chaos_position_list + kk + 8)) &&
                            get_entity_from_handle((uint64 *)(kk + chaos_position_list)) == ped_7)
                            goto LABEL_511;
                    }
                    set_tracked_entity_flags(ped_7);
                }
            }
        LABEL_511:
            ++vehicle_seat_occupant_2;
        }
        game_global_pointer_13 = read_game_global_pointer(GAME_DC27180);
        game_global_pointer_14 = read_game_global_pointer(GAME_EB99520);
        if (game_global_pointer_13)
            value_116 = AT(uint64, game_global_pointer_13, 32);
        else
            value_116 = 0;
        if (game_global_pointer_14)
            value_183 = AT(uint64, game_global_pointer_14, 32);
        else
            value_183 = 0;
        *(uint64 *)&wide_8 = game_global_pointer_14;
        if (value_116)
            value_117 = AT(uint32, game_global_pointer_13, 12);
        else
            value_117 = 0;
        for (mm = 0;; ++mm) {
            current_changed_ped_flag_count_3 = changed_ped_flag_count;
            if (mm >= value_117 || changed_ped_flag_count >= 96)
                break;
            if ((~*(uint32 *)(value_116 + 4 * mm) & 0x1FFFF) == 0) {
                ped_8 = *(uint64 *)game_global_pointer_13 + mm * AT(uint32, game_global_pointer_13, 8);
                if (AT(uint8, ped_8, 48) == 2 && ped_8 != vector_30.m128_u64[0] &&
                    is_entity_within_radius(*(uint64 *)game_global_pointer_13 + mm * AT(uint32, game_global_pointer_13, 8),
                                            (float *)&value_182, *(float *)&game_global_pointer_24) &&
                    !(uint32)get_ped_exclusion_reason(ped_8)) {
                    set_tracked_entity_flags(ped_8);
                }
            }
        }
        if (value_183) {
            value_118 = wide_8;
            value_119 = AT(uint32, wide_8, 12);
            if (value_119) {
                for (nn = 0; nn <= value_119 >> 2 && current_changed_ped_flag_count_3 < 96; ++nn) {
                    value_120 = peds_int_2ef17c++ % value_119;
                    if ((~*(uint32 *)(value_183 + 4LL * value_120) & 0x1FFFF) == 0) {
                        ped_9 = *(uint64 *)value_118 + value_120 * (uint64)AT(uint32, value_118, 8);
                        if (AT(uint8, ped_9, 48) == 4 &&
                            (uint32)can_control_entity(*(uint64 *)value_118 + value_120 * (uint64)AT(uint32, value_118, 8)) &&
                            is_entity_within_radius(ped_9, (float *)&value_182, *(float *)&game_global_pointer_24)) {
                            set_tracked_entity_flags(ped_9);
                        }
                    }
                    current_changed_ped_flag_count_3 = changed_ped_flag_count;
                }
            }
        }
        value_121 = 0;
        LOW32(vector_23.m256_f32[0]) = 2;
        *(float *)&game_global_pointer_24 = amount_34 + 5.0;
        wide_4 = 0u;
        wide_5 = 0u;
        vector_30.m128_i32[0] = 1;
        while (2) {
            if (value_121 >= current_changed_ped_flag_count_3 || !(uint32)game_global_pointer_22)
                goto LABEL_447;
            value_122 = peds_int_2ef180++;
            value_123 = 24LL * (int)(value_122 % current_changed_ped_flag_count_3);
            value_124 = AT(uint64, changed_ped_flag_list, value_123);
            *(uint128 *)vector_25.m256_f32 = wide_4;
            *(uint128 *)&vector_25.m256_f32[4] = wide_5;
            if (AT(uint32, value_124, 156) == *(uint32 *)(changed_ped_flag_list + value_123 + 8) &&
                AT(float, value_124, 120) <= *(float *)&game_global_pointer_24) {
                LOW32(value_183) = AT(uint32, value_124, 120);
                if ((uint32)get_entity_handle_limited(value_124, &vector_27, (int *)&vector_23)) {
                    LOW32(game_global_pointer_22) = game_global_pointer_22 - 1;
                    if (*(uint8 *)(changed_ped_flag_list + value_123 + 12) != 3 ||
                        (*(uint128 *)vector_29.m256_f32 = *(uint128 *)vector_27.m256_f32,
                         call_native_guarded(NATIVE_IS_PED_RAGDOLL, &vector_29, 2u, &vector_25), (LOW8(vector_25.m256_f32[0]) & 1) != 0)) {
                        *(float *)&value_183 = (float)((float)(uint32)get_random_below_1049e0(0xBu) + -5.0) * 0.1;
                        random_below_11 = get_random_below_1049e0(0xBu);
                        set_entity_velocity((int128 *)&vector_27, 1, *(float *)&value_183, (float)((float)random_below_11 + -5.0) * 0.1,
                                            1.5);
                    } else {
                        if (!vector_30.m128_i32[0])
                            goto LABEL_553;
                        if ((uint32)(menu_frame_counter - *(uint32 *)(changed_ped_flag_list + value_123 + 20)) < 0x5B) {
                            vector_30.m128_i32[0] = 1;
                        } else {
                            *(uint32 *)(value_123 + changed_ped_flag_list + 20) = menu_frame_counter;
                            get_entity_coords_2d(value_124, vector_24.m256_f32);
                            add_explosion_at_position(vector_24.m256_f32[0] + 0.60000002, vector_24.m256_f32[1],
                                                      *(float *)&value_183 + -1.0, 0.0);
                        LABEL_553:
                            vector_30.m128_i32[0] = 0;
                        }
                    }
                    wide_4 = 0u;
                    wide_5 = 0u;
                } else {
                    wide_4 = 0u;
                    wide_5 = 0u;
                    if (!LOW32(vector_23.m256_f32[0]))
                        goto LABEL_447;
                }
            }
            current_changed_ped_flag_count_3 = changed_ped_flag_count;
            ++value_121;
            continue;
        }
    }
    while (changed_ped_flag_count)
        restore_changed_entity_flags(changed_ped_flag_count - 1);
LABEL_447:
    vector_15 = model_hash;
    *(Vec128 *)vector_25.m256_f32 = model_hash;
    *(uint128 *)&vector_25.m256_f32[4] = 0u;
    random_direction_2d(&amount_31, &amount_30);
    current_intimacy_route_choice = intimacy_route_choice;
    value_107 = 941657225;
    vector_22 = AS(Vec128, 0u);
    *(uint128 *)buffer_1 = 0u;
    if (!intimacy_route_choice)
        value_107 = 0;
    if (value_107 != chaos_last_mode_value && chaos_last_mode_value != 0) {
        *(uint64 *)vector_27.m256_f32 = 1;
        call_native_guarded(NATIVE_STOP_GAMEPLAY_CAM_SHAKING, &vector_27, 1u, &vector_22);
    }
    if (current_intimacy_route_choice && (chaos_last_mode_value != 941657225 || menu_frame_counter - peds_int_2ef1a8 >= 0)) {
        peds_int_2ef1a8 = menu_frame_counter + 30;
        call_native_guarded(NATIVE_IS_GAMEPLAY_CAM_SHAKING, 0, 0, &vector_22);
        if (chaos_last_mode_value != 941657225 || (vector_22.m128_i8[0] & 1) == 0) {
            *(uint64 *)vector_27.m256_f32 = 941657225;
            *(uint64 *)&vector_27.m256_f32[2] = 1065353216;
            call_native_guarded(NATIVE_SHAKE_GAMEPLAY_CAM, &vector_27, 2u, &vector_22);
        }
    }
    chaos_last_mode_value = value_107;
    if (intimacy_route_choice == chaos_last_intimacy_choice) {
        if (intimacy_route_choice) {
            if (!(menu_frame_counter % 0x96u))
                goto LABEL_460;
        LABEL_467:
            if (menu_frame_counter - chaos_intimacy_next_at >= 0) {
                get_ped_vehicle((int128 *)&model_hash, &vector_22);
                if (*(uint128 *)&vector_22 == 0)
                    add_explosion_at_position((float)(0.69999999 * amount_31) + *(float *)&value_182,
                                              (float)(0.69999999 * amount_30) + *((float *)&value_182 + 1), amount_34 + -1.0, 0.0);
                current_menu_frame_counter = menu_frame_counter;
                chaos_intimacy_next_at = current_menu_frame_counter + get_random_below_1049e0(0x78u) + 180;
            }
        }
    } else {
    LABEL_460:
        if (intimacy_route_choice != chaos_last_intimacy_choice) {
            value_108 = -1838450830;
            if (!intimacy_route_choice)
                value_108 = 1;
            selected_chaos_effect = value_108;
            chaos_intimacy_next_at = menu_frame_counter + 180;
        }
        value_109 = 1065353216;
        *(Vec128 *)vector_25.m256_f32 = vector_15;
        chaos_last_intimacy_choice = intimacy_route_choice;
        *(uint64 *)&vector_25.m256_f32[4] = intimacy_route_choice;
        if (!intimacy_route_choice)
            value_109 = 0;
        *(uint64 *)&vector_25.m256_f32[6] = value_109;
        call_native_guarded(NATIVE_SET_PED_DRUNKNESS, &vector_25, 4u, &vector_27);
        if (chaos_last_intimacy_choice)
            goto LABEL_467;
    }
    if (peds_int_2ef18c && menu_frame_counter % 0xCu == 6) {
        random_below_8 = (float)(uint32)get_random_below_1049e0(0x32u) + 30.0;
        *(float *)&value_183 = amount_34 + 25.0;
        *(float *)&game_global_pointer_24 = (float)(random_below_8 * amount_31) + *(float *)&value_182;
        *(float *)&game_global_pointer_22 = (float)(random_below_8 * amount_30) + *((float *)&value_182 + 1);
        random_below_9 = get_random_below_1049e0(0x14u);
        add_zombie_explosion(0x15u, AS_DOUBLE((uint64)(uint32)game_global_pointer_24), *(float *)&game_global_pointer_22,
                             (float)random_below_9 + *(float *)&value_183, 0.0, 0.0);
    }
    value_110 = 0;
    value_111 = 20;
    while (2) {
        if (value_111 != 164) {
            value_112 = *(uint64 *)((char *)&chaos_tracked_ped_records + value_111 - 20);
            if (value_112) {
                if (AT(uint32, value_112, 156) != *(uint32 *)((char *)&chaos_tracked_ped_records + value_111 - 12) ||
                    AT(uint8, value_112, 48) != 4)
                    goto LABEL_488;
                amount_17 = AT(float, value_112, 120);
                value_113 = 0;
                if (amount_17 > (float)(*(float *)((char *)&chaos_tracked_ped_records + value_111 - 4) + -0.15000001))
                    value_113 = *(uint32 *)((char *)&chaos_tracked_ped_records + value_111) + 1;
                value_114 = menu_frame_counter - *(uint32 *)((char *)&chaos_tracked_ped_records + value_111 - 8);
                *(uint32 *)((char *)&chaos_tracked_ped_records + value_111) = value_113;
                *(float *)((char *)&chaos_tracked_ped_records + value_111 - 4) = amount_17;
                if (peds_int_2ef240 && value_114 <= 0x12C && (value_114 < 0xB || value_113 < 3)) {
                    ++value_110;
                } else {
                    if (peds_int_2ef240 && value_114 <= 0x12C) {
                        *(float *)&game_global_pointer_24 = amount_17;
                        get_entity_coords_2d(value_112, vector_22.m128_f32);
                        LOW32(value_183) = vector_22.m128_i32[1];
                        LOW32(game_global_pointer_22) = vector_22.m128_i32[0];
                        add_zombie_explosion(5u, AS_DOUBLE((uint64)vector_22.m128_u32[0]), vector_22.m128_f32[1],
                                             *(float *)&game_global_pointer_24, 1.0, 0.60000002);
                        add_zombie_explosion(2u, AS_DOUBLE((uint64)(uint32)game_global_pointer_22), *(float *)&value_183,
                                             *(float *)&game_global_pointer_24, 1.0, 0.0);
                    }
                    remove_entity_from_world(value_112);
                LABEL_488:
                    *(uint64 *)((char *)&chaos_tracked_ped_records + value_111 - 20) = 0;
                }
            }
            value_111 += 24;
            continue;
        }
        break;
    }
    if (peds_int_2ef240) {
        current_chaos_phase_started_at = chaos_phase_started_at;
        if (value_110 <= 5 && (uint32)(menu_frame_counter - chaos_phase_started_at) >= 0x2E) {
            random_direction_2d(vector_24.m256_f32, vector_23.m256_f32);
            random_direction_2d(vector_28.m128_f32, (float *)&value_179);
            random_below_10 = (float)(uint32)get_random_below_1049e0(0x1Au) + 10.0;
            value_115 = 0;
            amount_18 = (float)(random_below_10 * vector_28.m128_f32[0]) + *(float *)&value_182;
            amount_19 = (float)(random_below_10 * *(float *)&value_179) + *((float *)&value_182 + 1);
            vector_22.m128_f32[0] = (float)(vector_24.m256_f32[0] * 60.0) + amount_18;
            vector_29.m256_f32[0] = amount_18 - vector_22.m128_f32[0];
            vector_22.m128_f32[1] = (float)(60.0 * vector_23.m256_f32[0]) + amount_19;
            vector_22.m128_f32[2] = amount_34 + 70.0;
            vector_29.m256_f32[1] = amount_19 - vector_22.m128_f32[1];
            vector_29.m256_f32[2] = amount_34 - (float)(amount_34 + 70.0);
            amount_20 = sqrtf((float)(vector_29.m256_f32[2] * vector_29.m256_f32[2]) +
                              (float)((float)(vector_29.m256_f32[0] * vector_29.m256_f32[0]) +
                                      (float)(vector_29.m256_f32[1] * vector_29.m256_f32[1]))) +
                        0.0099999998;
            while (value_115 != 3) {
                vector_29.m256_f32[value_115] = (float)(vector_29.m256_f32[value_115] / amount_20) * 45.0;
                ++value_115;
            }
            value_125 = peds_data_2452e0[(uint32)get_random_below_1049e0(4u)];
            text_8 = translate_text("Meteor");
            if ((uint32)queue_object_spawn(value_125, &vector_22, &vector_29, 0, text_8)) {
                current_chaos_phase_started_at = menu_frame_counter;
                chaos_phase_started_at = menu_frame_counter;
            } else {
                current_chaos_phase_started_at = chaos_phase_started_at;
            }
        }
        if ((uint32)(menu_frame_counter - current_chaos_phase_started_at) <= 0x96) {
            game_global_pointer_15 = read_game_global_pointer(GAME_EB99520);
            if (game_global_pointer_15) {
                value_126 = AT(uint64, game_global_pointer_15, 32);
                if (value_126) {
                    value_127 = AT(uint32, game_global_pointer_15, 12);
                    if ((uint32)(value_127 - 0x10000) >= 0xFFFF0001) {
                        value_128 = *(uint64 *)game_global_pointer_15;
                        value_129 = AT(uint32, game_global_pointer_15, 8);
                        value_130 = peds_int_2ef248;
                        value_131 = 0;
                        value_183 = value_126;
                        vector_30.m128_u64[0] = value_127;
                        value_132 = ((uint32)value_127 >> 2) + 1;
                        LOW32(wide_8) = value_132;
                        *(uint64 *)&game_global_pointer_24 = value_128;
                        *(uint64 *)&game_global_pointer_22 = value_129;
                        *(float *)&game_global_pointer_21 = amount_34 + 15.0;
                        while (value_131 != value_132) {
                            value_133 = value_130 % (uint32)value_127;
                            if ((~*(uint32 *)(value_126 + 4 * value_133) & 0x1FFFF) == 0) {
                                ped_10 = game_global_pointer_24 + game_global_pointer_22 * value_133;
                                if (AT(uint8, ped_10, 48) == 4) {
                                    value_134 = AT(uint64, ped_10, 32);
                                    is_valid = is_valid_pointer(value_134);
                                    value_132 = wide_8;
                                    LOW32(value_127) = vector_30.m128_i32[0];
                                    value_126 = value_183;
                                    if (is_valid) {
                                        value_135 = 0;
                                        while (value_135 != 144) {
                                            value_86 = *(uint64 *)((char *)&chaos_tracked_ped_records + value_135) == ped_10;
                                            value_135 += 24;
                                            if (value_86)
                                                goto LABEL_585;
                                        }
                                        value_136 = AT(uint64, value_134, 96);
                                        if ((value_136 == 0xB99790C7B0BD7BE9LL || value_136 == 0xDBBEB4BF32A21874LL ||
                                             value_136 == 0x7795F744C7EA9EABLL || value_136 == 0x33C5883D0DC2AE41LL) &&
                                            *(float *)&game_global_pointer_21 <= AT(float, ped_10, 120)) {
                                            LOW32(game_global_pointer_23) = AT(uint32, ped_10, 120);
                                            is_entity_within_radius_2 = is_entity_within_radius(ped_10, (float *)&value_182, 150.0);
                                            value_137 = game_global_pointer_23;
                                            value_132 = wide_8;
                                            LOW32(value_127) = vector_30.m128_i32[0];
                                            value_126 = value_183;
                                            if (is_entity_within_radius_2) {
                                                value_138 = 0;
                                                while (1) {
                                                    value_139 = value_138 + 24;
                                                    if (value_138 == 144)
                                                        break;
                                                    value_86 = *(uint64 *)((char *)&chaos_tracked_ped_records + value_138) == 0;
                                                    value_138 += 24;
                                                    if (value_86) {
                                                        *(uint64 *)((char *)&chaos_tracked_ped_records + value_139 - 24) = ped_10;
                                                        *(uint32 *)((char *)&chaos_tracked_ped_records + value_139 - 16) =
                                                            AT(uint32, ped_10, 156);
                                                        *(uint32 *)((char *)&chaos_tracked_ped_records + value_139 - 12) =
                                                            menu_frame_counter;
                                                        *(uint32 *)((char *)&chaos_tracked_ped_records + value_139 - 8) = value_137;
                                                        *(uint32 *)((char *)&chaos_tracked_ped_records + value_139 - 4) = 0;
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        LABEL_585:
                            ++value_130;
                            ++value_131;
                        }
                        peds_int_2ef248 = value_130;
                    }
                }
            }
        }
    }
    if (peds_int_2ef190 && !(menu_frame_counter % 0x2Du)) {
        random_below_12 = get_random_below_1049e0(0xBu);
        random_below_13 = get_random_below_1049e0(0xBu);
        vector_29.m256_f32[2] = -1.0;
        *(uint64 *)vector_29.m256_f32 = 0;
        vector_16 = vector_3;
        vector_16.m128_f32[0] = (float)random_below_12;
        vector_17 = vector_16;
        vector_17.m128_f32[1] = (float)random_below_13;
        vector_16.m128_i32[0] = -1063256064;
        vector_16.m128_i32[1] = -1063256064;
        vector_16.m128_i32[2] = -1063256064;
        vector_16.m128_i32[3] = -1063256064;
        vector_22.m128_u64[0] = v_addps(v_addps((Vec128)value_182, vector_17), vector_16).m128_u64[0];
        vector_22.m128_f32[2] = amount_34 + 12.0;
        if (int_2cad60 <= 0)
            value_140 = 1000;
        else
            value_140 = int_2cad60;
        text_9 = translate_text("Money rain");
        queue_object_spawn(0xCC8B2EC5037E818DLL, &vector_22, &vector_29, value_140, text_9);
    }
    value_141 = 0;
    value_142 = 0;
    for (i1 = 0; i1 != 16; ++i1) {
        if (AT(uint64, chaos_ped_pair_list, value_141) || *(uint64 *)(chaos_ped_pair_list + value_141 + 8)) {
            entity_15 = get_entity_from_handle((uint64 *)(value_141 + chaos_ped_pair_list));
            if (entity_15 && AT(uint8, entity_15, 48) == 2) {
                if (!is_zombie_spread_throttled || (((uint8)i1 ^ (uint8)menu_frame_counter) & 7) == 0) {
                    if (is_zombie_spread_throttled)
                        value_143 = _bittest(&menu_frame_counter, 3u) + 1;
                    else
                        value_143 = 0;
                    set_ped_movement_override(value_141 + chaos_ped_pair_list, value_143);
                }
                if (is_zombie_spread_throttled) {
                    tracked_entity_slot = (int64 *)(value_141 + chaos_ped_pair_list);
                    squared_rainbow_color = get_squared_rainbow_color(85 * (value_142 + ((uint32)menu_frame_counter >> 4)));
                    mark_vehicle_custom_record(tracked_entity_slot, squared_rainbow_color);
                } else {
                    AT(uint128, chaos_ped_pair_list, value_141) = 0u;
                }
            } else {
                AT(uint128, chaos_ped_pair_list, value_141) = 0u;
            }
        }
        value_141 += 16;
        value_142 += 5;
    }
    if (is_zombie_spread_throttled && !(menu_frame_counter % 0xAu)) {
        value_162 = 0;
        pointer_13 = (uint64 *)(chaos_ped_pair_list + 8);
        value_163 = -1;
        while (value_162 <= 0xF && value_163 < 0) {
            if (!*(pointer_13 - 1) && !*pointer_13)
                value_163 = value_162;
            ++value_162;
            pointer_13 += 2;
        }
        LOW32(game_global_pointer_22) = value_163;
        if (value_163 < 0) {
            game_global_pointer_18 = 0;
        } else {
            nearby_vehicle_handles = get_nearby_vehicle_handles(&vector_22);
            game_global_pointer_18 = nearby_vehicle_handles & (uint32) ~(nearby_vehicle_handles >> 31);
        }
        value_168 = 0;
        *(uint64 *)&game_global_pointer_24 = game_global_pointer_18;
        while (value_168 != game_global_pointer_18) {
            pointer_15 = (uint64 *)(&vector_22 + value_168);
            entity_17 = get_entity_from_handle(pointer_15);
            if (entity_17) {
                entity_18 = entity_17;
                if (AT(uint8, entity_17, 48) == 2 && !(uint32)get_ped_exclusion_reason(entity_17)) {
                    value_169 = 1;
                    value_170 = 0;
                    for (i2 = 0; i2 <= 0xF && value_169; ++i2) {
                        value_169 = !AT(uint64, chaos_ped_pair_list, value_170) && !*(uint64 *)(chaos_ped_pair_list + value_170 + 8) ||
                                    get_entity_from_handle((uint64 *)(value_170 + chaos_ped_pair_list)) != entity_18;
                        value_170 += 16;
                    }
                    game_global_pointer_18 = game_global_pointer_24;
                    if (value_169) {
                        current_chaos_ped_pair_list = chaos_ped_pair_list;
                        value_171 = 16LL * (int)game_global_pointer_22;
                        AT(uint64, chaos_ped_pair_list, value_171) = *pointer_15;
                        *(uint64 *)(current_chaos_ped_pair_list + value_171 + 8) = pointer_15[1];
                        break;
                    }
                }
            }
            ++value_168;
        }
    }
    game_global_pointer_16 = read_game_global_pointer(GAME_DC27180);
    *(uint64 *)&game_global_pointer_24 = read_game_global_pointer(GAME_E0DBCB0);
    if (game_global_pointer_16 && (value_144 = AT(uint64, game_global_pointer_16, 32)) != 0) {
        value_145 = AT(uint32, game_global_pointer_16, 12);
    } else {
        value_144 = 0;
        value_145 = 0;
    }
    if (peds_int_2ef250) {
        if (!value_145)
            goto LABEL_644;
    LABEL_620:
        if (value_145 < 0x1001 && (uint64)game_global_pointer_24 != 0) {
            *(uint64 *)&game_global_pointer_22 = value_144;
            *(uint128 *)buffer_1 = 0u;
            memset(&vector_25, 0, sizeof(vector_25));
            memset(&vector_27, 0, sizeof(vector_27));
            memset(&vector_29, 0, sizeof(vector_29));
            get_ped_vehicle((int128 *)&model_hash, &vector_22);
            value_146 = 0;
            call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &vector_25);
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_27);
            entity_16 = get_entity_from_handle(&vector_22);
            random_below_14 = get_entity_from_handle(&vector_25);
            entity_21 = get_entity_from_handle(&vector_27);
            game_global_pointer_23 = entity_16;
            amount_32 = 0.0;
            LOW32(game_global_pointer_20) = 0;
            amount_33 = 0.0;
            if (peds_int_2ef254 != 0 && entity_16 != 0) {
                *(Vec128 *)vector_24.m256_f32 = vector_22;
                *(uint64 *)&vector_24.m256_f32[4] = 0;
                call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &vector_24, 3u, &vector_29);
                *(float *)&game_global_pointer_20 = vector_29.m256_f32[1];
                amount_33 = vector_29.m256_f32[0];
                amount_32 = vector_29.m256_f32[2];
            }
            vector_28.m128_i32[0] = 2;
            LOW32(wide_8) = HIGH32(value_182);
            vector_30.m128_i32[0] = value_182;
            value_147 = 6;
            game_global_pointer_17 = game_global_pointer_22;
            value_183 = game_global_pointer_16;
            *(float *)&game_global_pointer_21 = amount_34;
            while (value_146 < value_145 && value_147) {
                value_148 = peds_int_2ef24c++ % value_145;
                if ((~*(uint32 *)(game_global_pointer_17 + 4LL * value_148) & 0x1FFFF) == 0) {
                    ped_11 = *(uint64 *)game_global_pointer_16 + value_148 * (uint64)AT(uint32, game_global_pointer_16, 8);
                    if (AT(uint8, ped_11, 48) == 2) {
                        get_entity_coords_2d(*(uint64 *)game_global_pointer_16 + value_148 * (uint64)AT(uint32, game_global_pointer_16, 8),
                                             vector_23.m256_f32);
                        amount_21 = vector_23.m256_f32[0] - vector_30.m128_f32[0];
                        amount_22 = vector_23.m256_f32[1] - *(float *)&wide_8;
                        amount_23 = AT(float, ped_11, 120) - *(float *)&game_global_pointer_21;
                        amount_24 = 900.0;
                        amount_25 =
                            (float)(amount_23 * amount_23) + (float)((float)(amount_21 * amount_21) + (float)(amount_22 * amount_22));
                        value_149 = peds_int_2ef254 != 0 && amount_25 < 900.0;
                        if ((value_149 || peds_int_2ef250 && (amount_24 = 22500.0, amount_25 < 22500.0)) &&
                            (*(float *)&value_181 =
                                 (float)(amount_23 * amount_23) + (float)((float)(amount_21 * amount_21) + (float)(amount_22 * amount_22)),
                             *(float *)&entity_19 = vector_23.m256_f32[0] - vector_30.m128_f32[0],
                             *(float *)&entity_20 = vector_23.m256_f32[1] - *(float *)&wide_8, *(float *)&wide_7 = amount_23,
                             (uint32)is_ped_allowed_target(ped_11, 1, game_global_pointer_24, entity_21, game_global_pointer_23,
                                                           random_below_14)) &&
                            !is_known_vehicle_model(ped_11) &&
                            (value_149 || (uint32)get_vehicle_seat_occupant(ped_11, 0, value_150) != 0x1FFFF) &&
                            (uint32)get_entity_handle_limited(ped_11, &vector_24, (int *)&vector_28)) {
                            if (value_149) {
                                amount_26 = sqrtf(*(float *)&value_181);
                                vector_18 = vector_3;
                                vector_18.m128_f32[0] = amount_26;
                                vector_19 = (Vec128)0x41C80000u;
                                vector_20 = vector_18;
                                vector_20.m128_f32[0] = amount_26 + 0.0099999998;
                                vector_21 = vector_20;
                                vector_21.m128_f32[0] = (float)((float)(amount_26 + 0.0099999998) + -5.0) * 1.2;
                                vector_19.m128_i32[0] = minf(25.0, vector_21.m128_f32[0]);
                                amount_27 = v_andnps(v_cmpltss(vector_21, (Vec128)0), vector_19).m128_f32[0];
                                set_entity_velocity(
                                    (int128 *)&vector_24, 1,
                                    amount_33 - (float)(amount_27 * (float)(*(float *)&entity_19 / (float)(amount_26 + 0.0099999998))),
                                    *(float *)&game_global_pointer_20 -
                                        (float)(amount_27 * (float)(*(float *)&entity_20 / (float)(amount_26 + 0.0099999998))),
                                    AS_FLOAT(v_cmpltss((Vec128)0x41000000u, vector_20).m128_u32[0] & 0x3F800000) +
                                        (float)(amount_32 -
                                                (float)(amount_27 * (float)(*(float *)&wide_7 / (float)(amount_26 + 0.0099999998)))));
                                --value_147;
                                goto LABEL_633;
                            }
                            get_entity_speed((int128 *)&vector_24);
                            game_global_pointer_16 = value_183;
                            if (amount_24 > 3.0 && amount_24 < 50.0) {
                                boost_vehicle_forward(&vector_24, AS(vec_f4, 3.0));
                                --value_147;
                            }
                        } else {
                        LABEL_633:
                            game_global_pointer_16 = value_183;
                        }
                        game_global_pointer_17 = game_global_pointer_22;
                    }
                }
                ++value_146;
                continue;
            }
        }
    } else if (value_145 != 0 && peds_int_2ef254 != 0) {
        goto LABEL_620;
    }
LABEL_644:
    current_wound_healing_mode = 0;
    if ((uint32)wound_healing_mode <= 2)
        current_wound_healing_mode = wound_healing_mode;
    current_zombie_shared_counter = zombie_shared_counter;
    if (current_wound_healing_mode != *(uint32 *)zombie_shared_counter) {
        if (*(uint32 *)zombie_shared_counter) {
            (*(uint64 *)GAME_DB733F4) = AT(uint32, zombie_shared_counter, 4);
            (*(uint64 *)GAME_D1C6644) = AT(uint32, zombie_shared_counter, 8);
            (*(uint64 *)GAME_DB733F8) = AT(uint8, zombie_shared_counter, 12);
            (*(uint64 *)GAME_DB733F9) = AT(uint8, zombie_shared_counter, 13);
        }
        value_151 = 0;
        value_152 = 0;
        while (value_151 != 32) {
            if (AT(uint64, zombie_entry_list, value_152)) {
                if (is_zombie_entry_valid(value_151))
                    set_zombie_config_flags(value_151, 0, value_153);
                AT(uint64, zombie_entry_list, value_152) = 0;
            }
            ++value_151;
            value_152 += 40;
        }
        current_zombie_shared_counter = zombie_shared_counter;
        *(uint32 *)zombie_shared_counter = current_wound_healing_mode;
    }
    if (current_wound_healing_mode) {
        amount_28 = peds_data_242c88[current_wound_healing_mode == 1];
        if ((*(uint64 *)GAME_DB733F4) != amount_28 || (*(uint64 *)GAME_D1C6644) != amount_28 ||
            (*(uint64 *)GAME_DB733F8) != (current_wound_healing_mode == 1) || (*(uint64 *)GAME_DB733F9) != (*(uint64 *)GAME_DB733F8)) {
            AT(uint32, current_zombie_shared_counter, 4) = (*(uint64 *)GAME_DB733F4);
            AT(uint32, current_zombie_shared_counter, 8) = (*(uint64 *)GAME_D1C6644);
            AT(uint8, current_zombie_shared_counter, 12) = (*(uint64 *)GAME_DB733F8);
            AT(uint8, current_zombie_shared_counter, 13) = (*(uint64 *)GAME_DB733F9);
            (*(uint64 *)GAME_D1C6644) = LOW32(amount_28);
            (*(uint64 *)GAME_DB733F4) = LOW32(amount_28);
            (*(uint64 *)GAME_DB733F9) = current_wound_healing_mode == 1;
            (*(uint64 *)GAME_DB733F8) = current_wound_healing_mode == 1;
        }
        *(uint64 *)&game_global_pointer_22 = read_game_global_pointer(GAME_E0DBCB0);
        current_zombie_shared_counter = read_game_global_pointer(GAME_B4F6398);
        game_global_pointer_21 = current_zombie_shared_counter;
        if (current_wound_healing_mode == 1) {
            value_154 = 0;
            vector_30.m128_i32[0] = HIGH32(value_182);
            LOW32(value_183) = value_182;
            LOW32(game_global_pointer_24) = 4;
            while (value_154 <= 0x1F && (uint32)game_global_pointer_24) {
                value_155 = AT(uint32, zombie_shared_counter, 16);
                value_156 = value_155 + 1;
                value_157 = value_155 & 0x1F;
                AT(uint32, zombie_shared_counter, 16) = value_156;
                LOW8(current_zombie_shared_counter) = zombie_entry_list;
                if (*(uint64 *)(zombie_entry_list + 40 * value_157)) {
                    current_wound_healing_mode_2 = current_wound_healing_mode;
                    LOW32(current_zombie_shared_counter) = is_zombie_entry_valid(value_157);
                    pointer_12 = (int64 *)(40 * value_157 + zombie_entry_list);
                    if ((uint32)current_zombie_shared_counter) {
                        get_entity_coords_2d(*pointer_12, vector_27.m256_f32);
                        if ((float)((float)((float)(vector_27.m256_f32[0] - *(float *)&value_183) *
                                            (float)(vector_27.m256_f32[0] - *(float *)&value_183)) +
                                    (float)((float)(vector_27.m256_f32[1] - vector_30.m128_f32[0]) *
                                            (float)(vector_27.m256_f32[1] - vector_30.m128_f32[0]))) <= 2025.0) {
                            value_159 = pointer_12[2];
                            LOW32(game_global_pointer_24) = game_global_pointer_24 - 1;
                            vector_22.m128_u64[0] = value_159;
                            vector_22.m128_u64[1] = pointer_12[3];
                            *(uint128 *)buffer_1 = 0x11u;
                            call_native_guarded(NATIVE_CLEAR_PED_BLOOD_DAMAGE, &vector_22, 2u, &vector_25);
                            LOW8(current_zombie_shared_counter) =
                                call_native_guarded(NATIVE_CLEAR_PED_DAMAGE_DECAL_BY_ZONE, &vector_22, 4u, &vector_25);
                        } else {
                            set_zombie_config_flags(value_157, 0, value_158);
                            LOW8(current_zombie_shared_counter) = zombie_entry_list;
                            *(uint64 *)(zombie_entry_list + 40 * value_157) = 0;
                        }
                    } else {
                        *pointer_12 = 0;
                    }
                    current_wound_healing_mode = current_wound_healing_mode_2;
                }
                ++value_154;
            }
        }
        if ((menu_frame_counter & 3) == 0) {
            LOW32(vector_24.m256_f32[0]) = 1;
            value_160 = -1;
            current_zombie_entry_list = (uint64 *)zombie_entry_list;
            for (i3 = 0; current_wound_healing_mode == 1 && i3 <= 0x1F && value_160 < 0; ++i3) {
                value_161 = -(*current_zombie_entry_list != 0);
                current_zombie_entry_list += 5;
                value_160 = i3 | value_161;
            }
            current_zombie_shared_counter = 0;
            if (value_160 >= 0 || current_wound_healing_mode == 2) {
                LOW8(current_zombie_shared_counter) = current_wound_healing_mode == 1;
                value_164 = 0;
                wide_6 = *((uint32 *)&peds_data_244510 + current_zombie_shared_counter);
                vector_30.m128_i32[0] = HIGH32(value_182);
                LOW32(value_183) = value_182;
                LOW32(game_global_pointer_24) = wide_6;
                *(float *)&wide_8 = amount_34;
                LOW8(current_zombie_shared_counter) = 1;
                LOW32(game_global_pointer_23) = 1;
                while (value_164 != 601) {
                    game_global_pointer_19 = game_global_pointer_22;
                    if (value_164) {
                        current_zombie_shared_counter = get_ped_by_pool_index(value_164 - 1);
                        game_global_pointer_19 = current_zombie_shared_counter;
                    }
                    if (game_global_pointer_19) {
                        LOW8(current_zombie_shared_counter) = value_164 != 0;
                        if (AT(uint8, game_global_pointer_19, 48) == 3) {
                            LOW8(current_zombie_shared_counter) =
                                (game_global_pointer_19 == (uint64)game_global_pointer_22) & current_zombie_shared_counter;
                            if (!(uint8)current_zombie_shared_counter) {
                                value_165 = AT(uint32, game_global_pointer_19, 156);
                                LOW8(current_zombie_shared_counter) = get_entity_coords_2d(game_global_pointer_19, vector_29.m256_f32);
                                if ((float)((float)((float)(AT(float, game_global_pointer_19, 120) - *(float *)&wide_8) *
                                                    (float)(AT(float, game_global_pointer_19, 120) - *(float *)&wide_8)) +
                                            (float)((float)((float)(vector_29.m256_f32[0] - *(float *)&value_183) *
                                                            (float)(vector_29.m256_f32[0] - *(float *)&value_183)) +
                                                    (float)((float)(vector_29.m256_f32[1] - vector_30.m128_f32[0]) *
                                                            (float)(vector_29.m256_f32[1] - vector_30.m128_f32[0])))) <=
                                    *(float *)&game_global_pointer_24) {
                                    LOW32(current_zombie_shared_counter) = is_ped_safe_to_use(game_global_pointer_19);
                                    if ((uint32)current_zombie_shared_counter) {
                                        if (current_wound_healing_mode != 2 ||
                                            game_global_pointer_21 &&
                                                (value_166 = *(uint8 *)(game_global_pointer_21 + (value_165 & 0x1FFFF)),
                                                 value_77 = value_166 == 5, LOW8(current_zombie_shared_counter) = value_166 - 5,
                                                 value_77 || (uint8)current_zombie_shared_counter == 1)) {
                                            LOW8(current_zombie_shared_counter) = 1;
                                            value_167 = 0;
                                            pointer_14 = (uint32 *)(zombie_entry_list + 8);
                                            while (current_wound_healing_mode == 1 && value_167 <= 0x1F &&
                                                   (current_zombie_shared_counter & 1) != 0) {
                                                LOW8(current_zombie_shared_counter) = 1;
                                                if (*((uint64 *)pointer_14 - 1) == game_global_pointer_19)
                                                    LOW8(current_zombie_shared_counter) = *pointer_14 != value_165;
                                                ++value_167;
                                                pointer_14 += 10;
                                            }
                                            for (i4 = 0;
                                                 current_wound_healing_mode == 2 && i4 <= 0x3F && (current_zombie_shared_counter & 1) != 0;
                                                 ++i4)
                                                LOW8(current_zombie_shared_counter) =
                                                    *(uint32 *)(zombie_shared_counter + 4 * i4 + 20) != value_165;
                                            if ((current_zombie_shared_counter & 1) != 0) {
                                                if ((uint32)get_entity_handle_limited(game_global_pointer_19, &vector_27,
                                                                                      (int *)&vector_24)) {
                                                    value_172 = *(uint64 *)vector_27.m256_f32;
                                                    vector_22 = *(Vec128 *)vector_27.m256_f32;
                                                    if (current_wound_healing_mode == 2) {
                                                        call_native_guarded(NATIVE_ADD_BLOOD_POOLS_FOR_PED, &vector_22, 2u, &vector_25);
                                                        current_zombie_shared_counter = zombie_shared_counter;
                                                        value_173 = AT(uint32, zombie_shared_counter, 276);
                                                        AT(uint32, zombie_shared_counter, 276) = value_173 + 1;
                                                        *(uint32 *)(current_zombie_shared_counter + 4LL * (value_173 & 0x3F) + 20) =
                                                            value_165;
                                                    } else {
                                                        current_zombie_entry_list_2 = zombie_entry_list;
                                                        value_174 = 40LL * value_160;
                                                        AT(uint64, zombie_entry_list, value_174) = game_global_pointer_19;
                                                        *(uint32 *)(current_zombie_entry_list_2 + value_174 + 8) = value_165;
                                                        *(uint64 *)(current_zombie_entry_list_2 + value_174 + 16) = value_172;
                                                        value_175 = 0;
                                                        *(uint64 *)(current_zombie_entry_list_2 + value_174 + 24) =
                                                            *(uint64 *)&vector_27.m256_f32[2];
                                                        *(uint8 *)(current_zombie_entry_list_2 + value_174 + 32) = 0;
                                                        while (value_175 != 3) {
                                                            *(uint64 *)buffer_1 = peds_data_27a028[value_175];
                                                            call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, &vector_22, 3u, &vector_25);
                                                            value_176 = (uint64)(LOW8(vector_25.m256_f32[0]) & 1) << value_175++;
                                                            *(uint8 *)(zombie_entry_list + value_174 + 32) |= value_176;
                                                        }
                                                        LOW8(current_zombie_shared_counter) =
                                                            set_zombie_config_flags(value_160, 1, current_zombie_entry_list_2);
                                                    }
                                                    return current_zombie_shared_counter;
                                                }
                                                LOW8(current_zombie_shared_counter) = LOW8(vector_24.m256_f32[0]);
                                                *(float *)&game_global_pointer_23 = vector_24.m256_f32[0];
                                            }
                                            if (!(uint32)game_global_pointer_23)
                                                return current_zombie_shared_counter;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    ++value_164;
                }
            }
        }
    }
    return current_zombie_shared_counter;
}

// Probably: toggles a native state on the possessed entity as its stance changes.
int64 update_possessed_ped_state(int64 entity, uint32 arg_1) {
    int64 result, value_4, value_5, value_6;
    int value_1, value_3;
    bool value_2;
    int64 value_7;

    result = arg_1 | HIGH32(possession_state);
    if (arg_1 | HIGH32(possession_state)) {
        value_1 = 0;
        if ((AT(uint8, entity, 232) & 0x40) != 0)
            value_1 = 2 - ((AT(uint8, entity, 53) & 0x10) == 0);
        result = (uint8)call_native_int(NATIVE_GET_ENTITY_ALPHA, &swapped_player_ped, 2, 0, 0, 0);
        value_2 = HIGH32(possession_state) != 0 && (value_1 ^ 1 | (uint8)result ^ HIGH32(possession_state)) == 0;
        if (arg_1) {
            if (!value_2) {
                value_3 = (uint8)result;
                if ((uint8)result)
                    LOW32(result) = value_1;
                if (!is_possession_blocked)
                    LOW32(result) = value_1;
                possessed_ped_health_state = result;
                peds_int_2ee848 = value_3;
            }
            value_4 = (int)arg_1;
            value_5 = 4;
            value_6 = NATIVE_SET_ENTITY_ALPHA;
        } else {
            if (!value_2)
                goto LABEL_14;
            if (possessed_ped_health_state) {
                value_4 = peds_int_2ee848;
                value_7 = possessed_ped_health_state == 2;
                value_5 = 4;
                value_6 = NATIVE_SET_ENTITY_ALPHA;
                goto LABEL_13;
            }
            value_5 = 2;
            value_6 = NATIVE_RESET_ENTITY_ALPHA;
            value_4 = 0;
        }
        value_7 = 0;
    LABEL_13:
        result = call_native_int(value_6, &swapped_player_ped, value_5, value_4, value_7, 0);
    LABEL_14:
        HIGH32(possession_state) = arg_1;
    }
    return result;
}

// Probably: scales nearby entities by a percentage and restores them when off.
void update_ped_size_scaling(float *pointer_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17;
    int value_1, value_9, value_10, value_15, value_17;
    int64 game_global_pointer, game_global_pointer_2, value_2, value_3, value_4, value_5, value_6, ped, value_8, value_11, value_12,
        value_13, current_world_options_shared, current_world_options_shared_2;
    int64 current_world_options_shared_3, value_14, vehicle_seat_occupant, ped_3, current_world_options_shared_4,
        current_world_options_shared_5, game_global_pointer_3, value_16, value_18, value_19;
    uint128 wide_1, wide_2, wide_3;
    bool value_7;
    uint64 ped_2;

    if (pointer_1 || peds_int_2f52b8) {
        peds_int_2f52b8 = pointer_1 != 0;
        if (ped_size_percent >= 10) {
            if (ped_size_percent <= 100)
                amount_1 = (float)ped_size_percent * 0.0099999998;
            else
                amount_1 = 1.0;
        } else {
            amount_1 = 0.099999994;
        }
        if (pointer_1) {
            value_1 = 26;
            if (!is_frame_rate_high)
                value_1 = 13;
            vector_1 = (Vec128)0x40000000u;
            vector_2.m128_f32[0] = (float)(int)(menu_frame_counter % (uint32)value_1) / (float)value_1;
            vector_3 = vector_2;
            vector_3.m128_f32[0] = vector_2.m128_f32[0] + vector_2.m128_f32[0];
            vector_1.m128_f32[0] = (float)(vector_2.m128_f32[0] * -2.0) + 2.0;
            vector_2.m128_f32[0] = v_blendvps(vector_1, vector_3, v_cmpltss(vector_2, (Vec128)0x3F000000u)).m128_f32[0];
            amount_2 = (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) * (float)((float)(vector_2.m128_f32[0] * -2.0) + 3.0);
        } else {
            amount_2 = 0.0;
        }
        amount_14 = amount_2;
        amount_12 = (float)(amount_1 / -3.0) + 1.0;
        game_global_pointer = read_game_global_pointer(GAME_DC27180);
        game_global_pointer_2 = game_global_pointer;
        if (game_global_pointer)
            value_2 = AT(uint64, game_global_pointer, 32);
        else
            value_2 = 0;
        amount_16 = (float)((float)((float)(amount_1 + 1.0) - (float)((float)(amount_1 / -3.0) + 1.0)) * amount_2) + amount_12;
        game_global_pointer_3 = game_global_pointer;
        if ((uint32)is_valid_pointer(value_2) && *(uint64 *)game_global_pointer_2)
            value_3 = AT(uint32, game_global_pointer_2, 12);
        else
            value_3 = 0;
        amount_3 = (float)((float)((float)(amount_1 + 1.0) - (float)((float)(amount_1 / -3.0) + 1.0)) * amount_2) + amount_12;
        value_4 = 4 * value_3;
        value_5 = 0;
        value_6 = 0;
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        value_16 = value_4;
        wide_3 = wide_1;
        amount_15 = (float)((float)(amount_12 - (float)(amount_1 + 1.0)) * amount_14) + (float)(amount_1 + 1.0);
        while (value_4 != value_6) {
            ped = *(uint64 *)game_global_pointer_3 + value_5 * AT(uint32, game_global_pointer_3, 8);
            value_7 = (~AT(uint32, value_2, value_6) & 0x1FFFF) == 0 && AT(uint8, ped, 48) == 2;
            value_8 = (uint32)value_5 >> 3;
            value_9 = *(uint8 *)(world_options_shared + value_8 + 1176);
            value_10 = peds_int_2f52bc;
            if (value_6 == 3072)
                break;
            value_18 = value_6;
            value_19 = value_5;
            value_17 = 1 << (value_5 & 7);
            if (pointer_1 != 0 && value_7 && is_entity_within_radius(ped, pointer_1, 60.0) && (uint32)is_entity_vehicle(ped)) {
                value_11 = AT(uint64, ped, 32);
                if ((uint32)is_valid_pointer(value_11))
                    vector_4 = (Vec128)(AT(uint32, value_11, 56) ^ wide_3);
                else
                    vector_4 = AS(Vec128, 0u);
                vector_6 = vector_4;
                if ((value_9 & value_17) == 0) {
                    current_world_options_shared_2 = world_options_shared;
                    *(uint32 *)(world_options_shared + 4 * value_18 + 1696) = AT(uint32, ped, 92);
                    *(uint32 *)(current_world_options_shared_2 + 4 * value_18 + 1700) = AT(uint32, ped, 108);
                    *(uint8 *)(current_world_options_shared_2 + value_8 + 1176) |= value_17;
                }
                amount_4 = 1.0;
                amount_5 = 1.0;
                if (value_10) {
                    amount_5 = amount_15;
                    amount_4 = amount_16;
                }
                scale_matrix_axes_193df3(ped + 64, amount_5, amount_4);
                current_world_options_shared_3 = world_options_shared;
                value_13 = value_18;
                amount_6 = *(float *)(world_options_shared + 4 * value_18 + 1696);
                if (value_10) {
                    AT(float, ped, 92) = amount_6;
                    amount_3 = amount_16;
                    amount_7 = *(float *)(current_world_options_shared_3 + 4 * value_18 + 1700);
                } else {
                    amount_3 = amount_16;
                    AT(float, ped, 92) = (float)((float)(amount_6 + 1.0) * amount_15) + -1.0;
                    amount_7 = (float)(amount_16 * (float)(*(float *)(current_world_options_shared_3 + 4 * value_18 + 1700) + 1.0)) + -1.0;
                }
                AT(float, ped, 108) = amount_7;
                value_12 = value_19;
                amount_8 = AT(float, ped, 120);
                if ((value_9 & value_17) != 0 && amount_8 == *(float *)(current_world_options_shared_3 + 4 * value_18 + 1692))
                    amount_8 = *(float *)(current_world_options_shared_3 + 4 * value_18 + 1688);
                else
                    *(float *)(current_world_options_shared_3 + 4 * value_18 + 1688) = amount_8;
                amount_9 = AT(float, ped, 104);
                if (!value_10)
                    amount_9 = amount_3 * amount_9;
                vector_5 = (Vec128)0x40200000u;
                vector_5.m128_i32[0] = minf(2.5, vector_6.m128_f32[0]);
                amount_10 =
                    amount_8 +
                    (float)((float)((float)(v_andnps(v_cmpltss(vector_6, (Vec128)0), vector_5).m128_f32[0] * (float)(amount_16 + -1.0)) *
                                    amount_9) /
                            amount_3);
                AT(float, ped, 120) = amount_10;
                *(float *)(current_world_options_shared_3 + 4 * value_18 + 1692) = amount_10;
            } else {
                amount_3 = amount_16;
                value_12 = value_19;
                value_13 = value_18;
                if ((value_9 & value_17) != 0) {
                    if (value_7) {
                        scale_matrix_axes_193df3(ped + 64, 1.0, 1.0);
                        value_13 = value_18;
                        current_world_options_shared = world_options_shared;
                        AT(uint32, ped, 92) = *(uint32 *)(world_options_shared + 4 * value_18 + 1696);
                        AT(uint32, ped, 108) = *(uint32 *)(current_world_options_shared + 4 * value_18 + 1700);
                        if (AT(float, ped, 120) == *(float *)(current_world_options_shared + 4 * value_18 + 1692))
                            AT(uint32, ped, 120) = *(uint32 *)(current_world_options_shared + 4 * value_18 + 1688);
                        amount_3 = amount_16;
                        value_12 = value_19;
                    } else {
                        current_world_options_shared = world_options_shared;
                    }
                    *(uint8 *)(current_world_options_shared + value_8 + 1176) &= ~(uint8)value_17;
                }
            }
            value_4 = value_16;
            value_5 = value_12 + 1;
            value_6 = value_13 + 4;
        }
        value_14 = 13984;
        vehicle_seat_occupant = 0;
        LOW32(wide_2) = 0x7FFFFFFF;
        DWORD1(wide_2) = 0x7FFFFFFF;
        DWORD2(wide_2) = 0x7FFFFFFF;
        HIGH32(wide_2) = 0x7FFFFFFF;
        amount_13 = maxf(amount_15, 1.0);
        amount_17 = maxf(amount_3, 1.0);
        while (vehicle_seat_occupant != 600) {
            ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
            if (ped_2 && (ped_3 = ped_2, AT(uint8, ped_2, 48) == 3)) {
                current_world_options_shared_4 = world_options_shared;
                value_15 = AT(uint32, ped_2, 156);
                if (*(uint32 *)(world_options_shared + value_14 - 8) == value_15) {
                    amount_11 = *(float *)(world_options_shared + value_14 - 4);
                } else {
                    *(uint32 *)(world_options_shared + value_14 - 8) = value_15;
                    AT(uint8, current_world_options_shared_4, value_14) = 0;
                    LOW32(amount_11) = v_cmpeqss((Vec128)AT(uint32, ped_3, 92), (Vec128)AT(uint32, ped_3, 108)).m128_u32[0] &
                                       v_cmpltss((Vec128)(AT(uint32, ped_3, 92) & wide_2), (Vec128)0x3E99999Au).m128_u32[0] &
                                       AS_UINT32(AT(float, ped_3, 92) + 1.0);
                    *(float *)(current_world_options_shared_4 + value_14 - 4) = amount_11;
                }
                if (pointer_1 && amount_11 > 0.0 && ped_3 != AT(uint64, current_world_options_shared_4, 368) &&
                    is_entity_within_radius(ped_3, pointer_1, 40.0)) {
                    AT(float, ped_3, 92) = (float)(amount_11 * amount_13) + -1.0;
                    AT(float, ped_3, 108) = (float)(amount_11 * amount_17) + -1.0;
                    AT(uint8, current_world_options_shared_4, value_14) = 1;
                } else if (AT(uint8, current_world_options_shared_4, value_14)) {
                    AT(float, ped_3, 108) = amount_11 + -1.0;
                    AT(float, ped_3, 92) = amount_11 + -1.0;
                    AT(uint8, current_world_options_shared_4, value_14) = 0;
                }
            } else {
                current_world_options_shared_5 = world_options_shared;
                *(uint32 *)(world_options_shared + value_14 - 8) = 0;
                AT(uint8, current_world_options_shared_5, value_14) = 0;
            }
            ++vehicle_seat_occupant;
            value_14 += 12;
        }
    }
}

// Scales the heads of nearby humans and restores them when switched off.
char update_big_heads(int arg_1) {
    char result, value_8, value_11;
    float amount_1, amount_2, amount_3;
    int value_1, value_6, value_10, value_12, value_13, value_14;
    uint32 value_2, vehicle_seat_occupant, value_3;
    uint64 ped;
    int64 ped_2, value_4, current_world_options_shared, value_5, entity_weapon_object, value_9, current_world_options_shared_2;
    bool value_7;
    Vec128 vector_1;
    float *pointer_1;

    result = big_heads_applied_state;
    if (!arg_1 && !big_heads_applied_state && !peds_byte_2f52c1)
        return result;
    if (big_heads_applied_state == 0 && arg_1 != 0) {
        AT(uint32, world_options_shared, 30776) = 0;
        big_heads_second_count = 0;
        big_heads_first_count = 0;
        peds_byte_2f52c2 = 0;
    }
    big_heads_applied_state = arg_1;
    if (big_head_size_percent >= 125) {
        if (big_head_size_percent <= 300)
            amount_1 = (float)(big_head_size_percent - 100);
        else
            amount_1 = 200.0;
    } else {
        amount_1 = 25.0;
    }
    amount_3 = amount_1 / 40.0;
    value_1 = 32;
    value_13 = 0;
    if (!arg_1)
        value_1 = 600;
    value_2 = 0;
    value_12 = value_1;
    while (value_12 != value_2) {
        vehicle_seat_occupant = value_2;
        if (arg_1) {
            value_3 = AT(uint32, world_options_shared, 30776);
            AT(uint32, world_options_shared, 30776) = value_3 + 1;
            vehicle_seat_occupant = value_3 % 0x258;
        }
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        ped_2 = ped;
        if (ped && AT(uint8, ped, 48) == 3 && (value_14 = AT(uint32, ped, 156)) != 0) {
            value_4 = AT(uint64, ped, 32);
        } else {
            value_14 = 0;
            value_4 = 0;
        }
        current_world_options_shared = world_options_shared;
        value_5 = 16LL * vehicle_seat_occupant;
        if (*(uint8 *)(world_options_shared + value_5 + 21188) && *(uint32 *)(world_options_shared + value_5 + 21176) != value_14)
            *(uint8 *)(world_options_shared + value_5 + 21188) = 0;
        if (arg_1 && (uint32)is_valid_pointer(value_4) && AT(uint32, value_4, 612) == -156825994 &&
            ped_2 != AT(uint64, current_world_options_shared, 368) && ped_2 != AT(uint64, current_world_options_shared, 376)) {
            if (!(uint32)is_entity_owned_by_online(ped_2)) {
                value_8 = 1;
                value_6 = 1;
                goto LABEL_33;
            }
            current_world_options_shared = world_options_shared;
        }
        value_6 = 0;
        value_7 = *(uint8 *)(current_world_options_shared + value_5 + 21188) == 0;
        value_8 = 0;
        if (value_7)
            goto LABEL_40;
    LABEL_33:
        entity_weapon_object = get_entity_weapon_object(ped_2);
        if (!entity_weapon_object ||
            (value_9 = entity_weapon_object, (pointer_1 = (float *)find_float_parameter_by_hash(entity_weapon_object, -1353264206)) == 0)) {
        LABEL_40:
            current_world_options_shared_2 = world_options_shared;
            big_heads_second_count += value_6;
            value_13 += *(uint8 *)(world_options_shared + value_5 + 21188);
            goto LABEL_41;
        }
        if (value_8) {
            current_world_options_shared_2 = world_options_shared;
            vector_1 = (Vec128) * (uint32 *)pointer_1;
            if (*(uint8 *)(world_options_shared + value_5 + 21188) &&
                vector_1.m128_f32[0] == *(float *)(world_options_shared + value_5 + 21184))
                vector_1 = (Vec128) * (uint32 *)(world_options_shared + value_5 + 21180);
            else
                *(uint32 *)(world_options_shared + value_5 + 21180) = vector_1.m128_i32[0];
            amount_2 = vector_1.m128_f32[0] - amount_3;
            value_10 = 0;
            value_11 = v_cmpltss((Vec128)0xBF800000, vector_1).m128_u8[0] & v_cmpltss(vector_1, (Vec128)0x40000000u).m128_u8[0];
            *(uint8 *)(current_world_options_shared_2 + value_5 + 21188) = value_11 & 1;
            if ((value_11 & 1) != 0) {
                value_10 = 1;
                if (*pointer_1 != amount_2) {
                    game_DCDC90(value_9, 2941703090LL, amount_2);
                    current_world_options_shared_2 = world_options_shared;
                    value_10 = *(uint8 *)(world_options_shared + value_5 + 21188);
                }
            }
            *(uint32 *)(current_world_options_shared_2 + value_5 + 21176) = value_14;
            *(float *)(current_world_options_shared_2 + value_5 + 21184) = amount_2;
            big_heads_first_count += value_10;
        } else {
            current_world_options_shared_2 = world_options_shared;
            if (*pointer_1 == *(float *)(world_options_shared + value_5 + 21184)) {
                game_DCDC90(value_9, 2941703090LL, *(float *)(world_options_shared + value_5 + 21180));
                ++big_heads_frame_count;
                current_world_options_shared_2 = world_options_shared;
            }
            *(uint8 *)(current_world_options_shared_2 + value_5 + 21188) = 0;
        }
    LABEL_41:
        if (arg_1 && !(AT(uint32, current_world_options_shared_2, 30776) % 0x258u)) {
            if (!peds_byte_2f52c2) {
                write_log_line("big heads: %d peds, %d humans out of reach, size %d", big_heads_first_count, big_heads_second_count,
                               big_head_size_percent);
                peds_byte_2f52c2 = 1;
            }
            big_heads_second_count = 0;
            big_heads_first_count = 0;
        }
        ++value_2;
    }
    result = arg_1 == 0;
    peds_byte_2f52c1 = arg_1 == 0 && value_13 != 0;
    if (!(value_13 | arg_1)) {
        result = write_log_line("big heads off: %d heads back", big_heads_frame_count);
        big_heads_frame_count = 0;
    }
    return result;
}

// Probably: periodically picks nearby peds or vehicles and pushes them or gives them velocity.
int16 update_world_chaos_peds(float *pointer_1, double *pointer_2, int64 arg_1) {
    Vec128 vector_1, vector_2;
    uint32 value_1, value_5, random_below, value_12;
    int value_2, value_7, value_8, value_13;
    int64 random_ped, value_6, random_ped_2, random_ped_3, i, vehicle_ped_is_using, current_world_options_shared, value_9, random_ped_4,
        value_10, value_11, random_ped_5, random_ped_6, value_14;
    int64 value_15, value_16, value_17, value_19, value_20, value_21, value_22;
    bool value_3;
    uint8 value_4;
    float random_below_2, random_below_3;
    double amount_1, amount_2, amount_3, amount_4;
    int64 value_18;
    Vec256 vector_3, vector_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int *pointer_3;
    float *pointer_4;
    uint32 buffer_1[12];

    pointer_3 = (int *)pointer_2;
    pointer_4 = pointer_1;
    memset(&vector_3, 0, sizeof(vector_3));
    value_1 = 60;
    if (!is_frame_rate_high)
        value_1 = 30;
    value_2 = 0;
    random_ped = (uint8)value_1 / 3u;
    BYTE1(random_ped) = (uint8)value_1 % 3u;
    value_3 = is_frame_rate_high != 0;
    value_4 = (uint8)value_1 / 3u;
    if (world_chaos_option_c) {
        LOW32(random_ped) = menu_frame_counter / value_1;
        if (!(menu_frame_counter % value_1)) {
            LOW32(random_ped) = get_waypoint_position(&amount_4);
            if ((uint32)random_ped) {
                random_below = get_random_below_1049e0(9u);
                random_below_2 = (float)(uint32)get_random_below_1049e0(9u);
                vector_1.m128_f32[0] = (float)random_below;
                LOW16(random_ped) = (uint16)pointer_4;
                random_below_3 = random_below_2;
                vector_2 = vector_1;
                vector_2.m128_f32[1] = random_below_3;
                vector_1.m128_i32[0] = -1065353216;
                vector_1.m128_i32[1] = -1065353216;
                vector_1.m128_i32[2] = -1065353216;
                vector_1.m128_i32[3] = -1065353216;
                *(uint64 *)&amount_1 = v_addps((Vec128) * (uint64 *)&amount_4, v_addps(vector_2, vector_1)).m128_u64[0];
                amount_4 = amount_1;
                LOW32(amount_2) = HIGH32(amount_1);
                HIGH32(amount_2) = HIGH32(amount_1);
                if ((float)((float)((float)(*(float *)&amount_1 - *pointer_4) * (float)(*(float *)&amount_1 - *pointer_4)) +
                            (float)((float)(*((float *)&amount_1 + 1) - pointer_4[1]) *
                                    (float)(*((float *)&amount_1 + 1) - pointer_4[1]))) > 900.0) {
                    LOW32(random_ped) = get_ground_height_at(buffer_1, amount_1, amount_2, 1000.0);
                    if ((uint32)random_ped == 2) {
                        LOW32(random_ped) = is_area_clear_of_entities(&amount_4, 10.5);
                        if ((uint32)random_ped) {
                            amount_3 = amount_4;
                            value_12 = buffer_1[0];
                            value_13 = 0;
                            value_14 = peds_data_27da08[(uint32)get_random_below_1049e0(3u)];
                            value_15 = 0;
                            value_16 = 1065353216;
                            value_17 = 1;
                            value_18 = world_chaos_option_c == 2;
                            value_19 = 1050253722;
                            LOW16(random_ped) =
                                call_native_with_result(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, &amount_3, 8, (char *)&vector_3);
                        }
                    }
                }
            }
        }
    }
    if (world_chaos_option_b) {
        LOW32(random_ped) = menu_frame_counter / (uint32)value_4;
        if (!(menu_frame_counter % (uint32)value_4)) {
            if (((menu_frame_counter / (uint32)value_4) & 1) != 0) {
                random_ped = find_random_ped_in_ring(pointer_4, 15.0, 80.0);
                if (!random_ped)
                    goto LABEL_7;
                random_ped_5 = random_ped;
                get_entity_coords_2d(random_ped, (float *)&amount_4);
                buffer_1[0] = AT(uint32, random_ped_5, 120);
                LOW32(random_ped) = is_area_clear_of_entities(&amount_4, 8.0);
                if (!(uint32)random_ped)
                    goto LABEL_7;
                LOW32(random_ped) = get_entity_handle_limited(random_ped_5, &wide_5, pointer_3);
                if (!(uint32)random_ped)
                    goto LABEL_7;
                LOW32(random_ped) = is_special_surface_at_point(&wide_5);
                if ((uint32)random_ped)
                    goto LABEL_7;
                wide_1 = wide_5;
                vector_4 = block_2453e0;
                value_20 = 1058642330;
                *(double *)&wide_2 = amount_4;
                *((uint64 *)&wide_2 + 1) = buffer_1[0];
                call_native_with_result(NATIVE_FORCE_LIGHTNING_FLASH, 0, 0, (char *)&vector_3);
                value_10 = 9;
                value_11 = NATIVE_ADD_OWNED_EXPLOSION;
            } else {
                random_ped = find_next_entity_in_ring(pointer_4, 15.0, 80.0);
                if (!random_ped)
                    goto LABEL_7;
                random_ped_4 = random_ped;
                get_entity_coords_2d(random_ped, (float *)&amount_4);
                buffer_1[0] = AT(uint32, random_ped_4, 120);
                LOW32(random_ped) = is_area_clear_of_entities(&amount_4, 12.0);
                if (!(uint32)random_ped)
                    goto LABEL_7;
                LOW32(random_ped) = get_entity_handle_limited(random_ped_4, &wide_5, pointer_3);
                if (!(uint32)random_ped)
                    goto LABEL_7;
                wide_1 = wide_5;
                wide_2 = 1u;
                *(uint128 *)vector_4.m256_f32 = 0u;
                value_10 = 6;
                value_11 = NATIVE_EXPLODE_VEHICLE;
            }
            LOW16(random_ped) = call_native_with_result(value_11, &wide_1, value_10, (char *)&vector_3);
        }
    }
LABEL_7:
    if (world_chaos_option_a) {
        LOW8(value_2) = value_3;
        LOW32(random_ped) = 8 * value_2 + 7;
        if (((uint32)random_ped & menu_frame_counter) == 0) {
            value_5 = 2 * value_1;
            value_6 = 0;
            value_7 = 0;
            value_21 = (uint32)(8 * value_2 + 8);
            wide_1 = 0u;
            wide_2 = 0u;
            while (value_7 != 2) {
                random_ped_2 = find_random_ped_in_ring(pointer_4, 0.0, 40.0);
                if (!random_ped_2)
                    break;
                random_ped_3 = random_ped_2;
                if (random_ped_2 == value_6 || !has_free_task_slots())
                    break;
                value_8 = AT(uint32, random_ped_3, 156);
                if (!value_6)
                    value_6 = random_ped_3;
                for (i = 0; i != 16; ++i) {
                    if (*(uint32 *)(world_options_shared + 8 * i + 12) == value_8 &&
                        menu_frame_counter - *(uint32 *)(world_options_shared + 8 * i + 16) < value_5)
                        goto LABEL_26;
                }
                if ((uint32)get_entity_handle_limited(random_ped_3, &wide_4, pointer_3)) {
                    if (!(uint32)is_special_surface_at_point(&wide_4)) {
                        wide_3 = wide_4;
                        value_22 = 0;
                        vehicle_ped_is_using = call_native_with_result(NATIVE_GET_VEHICLE_PED_IS_USING, &wide_3, 3, (char *)&wide_1);
                        if (!(*((uint64 *)&wide_1 + 1) | vehicle_ped_is_using) &&
                            (call_native_with_result(NATIVE_IS_PED_JUMPING, &wide_3, 2, (char *)&wide_1) & 1) == 0) {
                            value_22 = 0;
                            call_native_with_result(NATIVE_TASK_JUMP, &wide_3, 3, (char *)&wide_1);
                            current_world_options_shared = world_options_shared;
                            value_9 = AT(uint32, world_options_shared, 140);
                            *(uint32 *)(world_options_shared + 8 * value_9 + 12) = value_8;
                            *(uint32 *)(current_world_options_shared + 8 * value_9 + 16) = menu_frame_counter;
                            AT(uint32, current_world_options_shared, 140) = ((uint8)value_9 + 1) & 0xF;
                        }
                    }
                }
            LABEL_26:
                ++value_7;
            }
            LOW32(random_ped) = 2 * value_21 - 1;
            if (((uint32)random_ped & menu_frame_counter) == 0) {
                random_ped = find_next_entity_in_ring(pointer_4, 0.0, 40.0);
                if (random_ped) {
                    random_ped_6 = random_ped;
                    LOW32(random_ped) = get_vehicle_kind(random_ped) - 1;
                    if ((uint32)random_ped <= 1) {
                        get_entity_coords_2d(random_ped_6, (float *)&amount_4);
                        buffer_1[0] = AT(uint32, random_ped_6, 120);
                        LOW32(random_ped) = get_ground_height_at((int64)&wide_4, AS_DOUBLE((uint64)LOW32(amount_4)),
                                                                 AS_DOUBLE((uint64)HIGH32(amount_4)), *(float *)buffer_1 + 1.0);
                        if ((uint32)random_ped == 2 && (float)(*(float *)buffer_1 - *(float *)&wide_4) < 1.5) {
                            LOW32(random_ped) = get_entity_handle_limited(random_ped_6, &wide_5, pointer_3);
                            if ((uint32)random_ped) {
                                wide_3 = wide_5;
                                value_22 = 0;
                                wide_1 = 0u;
                                wide_2 = 0u;
                                LOW16(random_ped) = call_native_with_result(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_3, 3, (char *)&wide_1);
                                if (AS_FLOAT(DWORD2(wide_1) & 0x7FFFFFFF) < 0.5)
                                    LOW16(random_ped) = set_entity_velocity(&wide_5, 1, *(float *)&wide_1, *((float *)&wide_1 + 1),
                                                                            *((float *)&wide_1 + 2) + 6.0);
                            }
                        }
                    }
                }
            }
        }
    }
    return random_ped;
}

// ============================================================================
//  Nearby Peds
// ============================================================================

// Checks that a ped is a living ordinary bystander.
int64 is_ped_a_free_target(int64 ped, int64 arg_1, int64 entity) {
    uint32 value_1;
    int64 value_2, game_global_pointer;

    value_1 = 0;
    if (ped != 0 && ped != arg_1 && ped != entity && AT(uint8, ped, 48) == 3) {
        value_2 = AT(uint64, ped, 32);
        game_global_pointer = read_game_global_pointer(GAME_B4F6398);
        if (value_2) {
            if (AT(uint32, value_2, 612) == -156825994 &&
                (!game_global_pointer || (uint8)(*(uint8 *)(game_global_pointer + (AT(uint32, ped, 156) & 0x1FFFF)) - 5) >= 2u) &&
                (AT(uint32, ped, 232) & 0x380000) != 0x180000) {
                return (uint32)get_story_character_kind(ped) == 0;
            }
        }
    }
    return value_1;
}

// Stores handles and ids of nearby peds that pass a filter.
int64 collect_nearby_peds_snapshot(int64 model_hash) {
    int64 entity, entity_2, current_nearby_ped_snapshot, result, value_1, value_2, current_nearby_ped_snapshot_2, value_3, value_4;
    uint64 *pointer_1;
    uint8 tracked_entity_slot[1024];
    uint64 buffer_1[10];

    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
    entity = get_entity_from_handle((uint64 *)model_hash);
    entity_2 = get_entity_from_handle(buffer_1);
    current_nearby_ped_snapshot = nearby_ped_snapshot;
    pointer_1 = tracked_entity_slot;
    AT(uint64, nearby_ped_snapshot, 1280) = 0;
    AT(uint32, current_nearby_ped_snapshot, 1300) = menu_frame_counter;
    result = get_nearby_ped_handles(tracked_entity_slot, 0);
    value_1 = (uint32)result & ~((int)result >> 31);
    while (value_1-- != 0) {
        result = get_entity_from_handle(pointer_1);
        if (result) {
            value_2 = result;
            result = is_ped_new_and_eligible(result, entity, entity_2);
            if ((uint32)result) {
                current_nearby_ped_snapshot_2 = nearby_ped_snapshot;
                value_3 = AT(int, nearby_ped_snapshot, 1280);
                value_4 = 16 * value_3;
                AT(uint64, nearby_ped_snapshot, value_4) = *pointer_1;
                *(uint64 *)(current_nearby_ped_snapshot_2 + value_4 + 8) = pointer_1[1];
                result = AT(uint32, value_2, 156);
                AT(uint32, current_nearby_ped_snapshot_2, 1280) = value_3 + 1;
                *(uint32 *)(current_nearby_ped_snapshot_2 + 4 * value_3 + 1024) = result;
            }
        }
        pointer_1 += 2;
    }
    return result;
}

// Returns the gender letter of the currently targeted ped.
int64 get_target_ped_gender(int64 arg_1) {
    int item_table_index;
    int64 table_object;

    item_table_index = find_item_table_index(arg_1);
    if (item_table_index && (table_object = get_table_object_by_index(item_table_index, 1)) != 0)
        return get_ped_gender_letter(table_object);
    else
        return 0;
}

// Decides whether a ped or vehicle may be affected, excluding players and mission ones.
int64 is_ped_allowed_target(int64 ped, int entity, int64 game_global_pointer, int64 game_global_pointer_2, int64 game_global_pointer_3,
                            int64 arg_1) {
    uint32 value_1, i, vehicle_seat_occupant;
    int current_is_target_filter_special, is_entity_a_bodyguard_2;
    int64 value_2;
    uint64 ped_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    read_game_global_pointer(GAME_B4F6398);
    if (entity) {
        value_1 = 0;
        if (ped != game_global_pointer_3 && AT(uint8, ped, 48) == 2) {
            current_is_target_filter_special = is_target_filter_special;
            if ((ped != arg_1 || is_target_filter_special != 0) &&
                current_is_target_filter_special | (uint32)is_entity_population_type(ped, 1u) && !(uint32)get_ped_exclusion_reason(ped) &&
                !(uint32)is_entity_owned_by_online(ped)) {
                for (i = 0; i != 16; ++i) {
                    vehicle_seat_occupant = get_vehicle_seat_occupant(ped, i, value_2);
                    if (vehicle_seat_occupant != 0x1FFFF) {
                        ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                        if (ped_2) {
                            value_1 = 0;
                            if (ped_2 == game_global_pointer || ped_2 == game_global_pointer_2 ||
                                !(is_target_filter_special | (uint32)is_entity_population_type(ped_2, 1u)))
                                return value_1;
                        }
                    }
                }
                return 1;
            }
        }
    } else {
        value_1 = 0;
        if (ped != game_global_pointer && ped != game_global_pointer_2) {
            is_entity_a_bodyguard_2 = is_entity_a_bodyguard(ped);
            return (uint32)get_ped_protection_reason(ped, is_entity_a_bodyguard_2) == 0;
        }
    }
    return value_1;
}

// Copies handles of nearby peds from one of two scan lists.
int64 get_nearby_ped_handles(int64 tracked_entity_slot, int arg_1) {
    int64 game_global_pointer, value_2, value_3, entity, value_5, game_global_pointer_2;
    int current_nearby_ped_filter, value_1;
    uint32 value_4;
    bool value_6;
    int *current_nearby_ped_count;
    uint64 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    current_nearby_ped_filter = nearby_ped_filter;
    current_nearby_ped_count = &nearby_ped_count;
    if (!nearby_ped_filter)
        current_nearby_ped_count = &picked_entity_count;
    game_global_pointer_2 = game_global_pointer;
    value_6 = arg_1 == 0 && game_global_pointer != 0;
    value_1 = *current_nearby_ped_count & ~(*current_nearby_ped_count >> 31);
    value_2 = 64;
    if (value_1 < 64)
        value_2 = (uint32)value_1;
    value_3 = 0;
    value_4 = 0;
    while (value_3 != value_2) {
        pointer_1 = (uint64 *)(picked_entity_list + 16 * value_3);
        if (current_nearby_ped_filter)
            pointer_1 = (uint64 *)(nearby_ped_list + 24 * value_3);
        entity = get_entity_from_handle(pointer_1);
        if (entity && (!value_6 || *(uint8 *)(game_global_pointer_2 + (AT(uint32, entity, 156) & 0x1FFFF)) <= 4u)) {
            value_5 = (int)value_4++;
            value_5 *= 16;
            AT(uint64, tracked_entity_slot, value_5) = *pointer_1;
            *(uint64 *)(tracked_entity_slot + value_5 + 8) = pointer_1[1];
        }
        ++value_3;
    }
    return value_4;
}

// Picks a random model from a group and requests it.
int64 request_random_ped_of_group(uint32 arg_1) {
    int64 value_1, current_local_player_slot_table, value_3, value_4, result;
    uint32 value_2;
    int random_below;

    value_1 = 0;
    current_local_player_slot_table = local_player_slot_table;
    if (arg_1 < 7)
        value_1 = arg_1;
    value_2 = *(uint16 *)&text_26ea10[12 * value_1 + 30];
    value_3 = *(uint16 *)&text_26ea10[12 * value_1 + 28];
    value_4 = *(uint64 *)(current_local_player_slot_table + 12 * (value_3 + (int)get_random_below_1049e0(value_2)));
    random_below = get_random_below_1049e0(value_2);
    result = request_ped_spawn_model(value_4, random_below + (int)value_3);
    HIGH32(ped_preview_load_state) = value_1;
    return result;
}

// Checks a ped is not the player, protected or a special model.
int64 is_ped_free_to_target(int64 ped, int64 model_hash) {
    int64 value_1, value_2;
    uint32 value_3;
    Vec256 vector_1;

    memset(&vector_1, 0, sizeof(vector_1));
    if (ped)
        value_1 = AT(uint64, ped, 32);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 96);
    else
        value_2 = 0;
    value_3 = 1;
    if (ped && ped != get_entity_from_handle((uint64 *)model_hash) && !(uint32)get_story_character_kind(ped) &&
        value_2 != 0xFBF1DAE41545B75DLL && value_2 != 0x6B13B6B43F959856LL) {
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_1);
        return ped == get_entity_from_handle(&vector_1);
    }
    return value_3;
}

// Returns the resolved ped only if it is alive.
int64 get_alive_player_target(int64 job_entity) {
    int64 entity, entity_2, result;
    int is_ped_safe_to_use_2;

    get_player_ped((uint64 *)job_entity);
    entity = get_entity_from_handle((uint64 *)job_entity);
    if (!entity)
        return 0;
    entity_2 = entity;
    is_ped_safe_to_use_2 = is_ped_safe_to_use(entity);
    result = 0;
    if (is_ped_safe_to_use_2)
        return entity_2;
    return result;
}

// Checks the ped and vehicle pools for entities occupying a radius around a point.
int64 is_area_clear_of_entities(int64 text, float amount_1) {
    uint32 i, value_1, value_2, j, vehicle_seat_occupant;
    uint64 ped, value_3, ped_4, value_6;
    int64 ped_2, game_global_pointer, value_4, ped_3, value_5, ped_5, game_global_pointer_2, value_7;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    for (i = 0; i != 600; ++i) {
        ped = get_ped_by_pool_index(i);
        if (ped) {
            ped_2 = ped;
            if (AT(uint8, ped, 48) == 3 && is_entity_within_radius(ped, (float *)text, amount_1)) {
                value_1 = 0;
                if (ped_2 == AT(uint64, world_options_shared, 368) || ped_2 == AT(uint64, world_options_shared, 376) ||
                    is_entity_type_state_three(ped_2) || !(uint32)is_entity_population_type(ped_2, 2u) ||
                    (uint32)get_story_character_kind(ped_2) || has_entity_component_bit(ped_2)) {
                    return value_1;
                }
            }
        }
    }
    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer && (value_7 = AT(uint64, game_global_pointer, 32)) != 0) {
        value_2 = AT(uint32, game_global_pointer, 12);
    } else {
        value_7 = 0;
        value_2 = 0;
    }
    value_3 = 0;
    value_6 = value_2;
    while ((uint32)value_6 < 0x1001 && value_3 < value_6) {
        if ((~*(uint32 *)(value_7 + 4 * value_3) & 0x1FFFF) == 0) {
            if (*(uint64 *)game_global_pointer_2) {
                value_4 = value_3 * AT(uint32, game_global_pointer_2, 8);
                ped_3 = value_4 + *(uint64 *)game_global_pointer_2;
                if (AT(uint8, ped_3, 48) == 2 &&
                    is_entity_within_radius(value_4 + *(uint64 *)game_global_pointer_2, (float *)text, amount_1)) {
                    if (ped_3 == AT(uint64, world_options_shared, 384) || ped_3 == AT(uint64, world_options_shared, 392) ||
                        !(uint32)is_entity_population_type(ped_3, 1u))
                        return ((uint32)value_6 >= 0x1001) | (uint8)(value_3 >= value_6);
                    for (j = 0; j != 16; ++j) {
                        vehicle_seat_occupant = get_vehicle_seat_occupant(ped_3, j, value_5);
                        if (vehicle_seat_occupant != 0x1FFFF) {
                            ped_4 = get_ped_by_pool_index(vehicle_seat_occupant);
                            if (ped_4) {
                                ped_5 = ped_4;
                                value_1 = 0;
                                if (ped_4 == AT(uint64, world_options_shared, 368) || ped_4 == AT(uint64, world_options_shared, 376) ||
                                    !(uint32)is_entity_population_type(ped_4, 1u) || (uint32)get_story_character_kind(ped_5)) {
                                    return value_1;
                                }
                            }
                        }
                    }
                }
            }
        }
        ++value_3;
    }
    return ((uint32)value_6 >= 0x1001) | (uint8)(value_3 >= value_6);
}

// Cycles the ped pool for a suitable ped between two distances.
int64 find_random_ped_in_ring(int64 arg_1, float amount_1, float amount_2) {
    int value_1;
    uint32 value_2;
    uint64 ped;
    int64 ped_2, value_3;

    value_1 = 600;
    while (value_1-- != 0) {
        value_2 = AT(uint32, world_options_shared, 164);
        AT(uint32, world_options_shared, 164) = value_2 + 1;
        ped = get_ped_by_pool_index(value_2 % 0x258);
        if (ped) {
            ped_2 = ped;
            if (AT(uint8, ped, 48) == 3) {
                value_3 = AT(uint64, ped, 32);
                if (value_3) {
                    if (AT(uint32, value_3, 612) == -156825994 && is_entity_within_radius(ped_2, (float *)arg_1, amount_2) &&
                        !is_entity_within_radius(ped_2, (float *)arg_1, amount_1) &&
                        (uint32)is_ped_allowed_target(ped_2, 0, AT(uint64, world_options_shared, 368),
                                                      AT(uint64, world_options_shared, 376), 0, 0) &&
                        !(uint32)get_story_character_kind(ped_2) && !has_entity_component_bit(ped_2) &&
                        !(uint32)is_entity_in_attach_list(ped_2)) {
                        return ped_2;
                    }
                }
            }
        }
    }
    return 0;
}

// ============================================================================
//  Zombie Mode
// ============================================================================

extern Vec256 ymmword_2CABD0;

// Clears zombie state values and sets one setting to 100.
int64 reset_zombie_counters(void) {
    int64 i, result;

    for (i = 0; i != 16; i += 4)
        ymmword_2CABD0.m256_f32[i] = 0.0;
    result = 0;
    int_2cb184 = 100;
    int_2ef070 = 0;
    int_2ef074 = 0;
    return result;
}

// Restores default zombie settings.
void reset_zombie_settings(void) {
    weather_override_mode = 0;
    cloud_amount_setting = 200;
    cloud_height_setting = 190;
    timecycle_strength_percent = 100;
}

// Clears two zombie mode flags.
int64 clear_zombie_switches(void) {
    int64 result;

    reset_zombie_settings();
    result = 0;
    peds_int_2cac00 = 0;
    int_2ef07c = 0;
    return result;
}

// Resets a pending action and rotates the three step update phase.
int64 advance_zombie_update_phase(void) {
    int value_1;
    int64 result;
    uint32 *current_zombie_mode_state;

    current_zombie_mode_state = (uint32 *)zombie_mode_state;
    value_1 = *(uint32 *)zombie_mode_state;
    if (*(int *)zombie_mode_state >= 2) {
        game_2EEE7D0(zombie_mode_state + 24);
        current_zombie_mode_state = (uint32 *)zombie_mode_state;
        value_1 = *(uint32 *)zombie_mode_state;
    }
    if (value_1) {
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, peds_data_279f70[current_zombie_mode_state[1]]);
        current_zombie_mode_state = (uint32 *)zombie_mode_state;
    }
    *current_zombie_mode_state = 0;
    result = (uint32)((current_zombie_mode_state[1] + 1) / 3);
    current_zombie_mode_state[1] = (current_zombie_mode_state[1] + 1) % 3;
    return result;
}

// Deletes pool peds with zombie models that are no longer tracked.
int64 delete_leftover_zombies(void) {
    int64 game_global_pointer, entity, ped_2, value_1, value_2;
    uint32 vehicle_seat_occupant, value_3;
    uint64 ped;
    uint64 buffer_1[4];

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
    entity = get_entity_from_handle(buffer_1);
    vehicle_seat_occupant = 0;
    value_3 = 0;
    while (vehicle_seat_occupant != 600) {
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        if (ped) {
            ped_2 = ped;
            if (AT(uint8, ped, 48) == 3 && ped != game_global_pointer && ped != entity) {
                value_1 = AT(uint64, ped, 32);
                if (value_1) {
                    value_2 = AT(uint64, value_1, 96);
                    if ((value_2 == 0xCF33E8150110E5C8LL || value_2 == 0x45AB7E764CE674A0LL || value_2 == 0xFBC06C02C6060292LL) &&
                        !(uint32)is_entity_in_attach_list(ped_2) && !has_entity_component_bit(ped_2)) {
                        write_log_line("zombie %x left (pool %d): engine delete", ped_2, vehicle_seat_occupant);
                        get_ped_vehicle_entity(ped_2);
                        ++value_3;
                    }
                }
            }
        }
        ++vehicle_seat_occupant;
    }
    return value_3;
}

// Removes an entry from the zombie list by swapping in the last one.
int64 remove_zombie_from_list(uint32 arg_1, int arg_2) {
    int64 entity, result, value_1;

    if (arg_2) {
        entity = get_entity_from_handle((uint64 *)(zombie_mode_state + 16LL * arg_1 + 40));
        get_ped_vehicle_entity(entity);
    }
    result = zombie_mode_state;
    value_1 = AT(int, zombie_mode_state, 12);
    AT(uint32, zombie_mode_state, 12) = value_1 - 1;
    *(uint128 *)(result + 16LL * arg_1 + 40) = *(uint128 *)(result + 16 * (value_1 - 1) + 40);
    *(uint32 *)(result + 4LL * arg_1 + 808) = *(uint32 *)(result + 4 * value_1 + 804);
    return result;
}

// Probably: calls one native four times with different settings for a ped.
int64 apply_zombie_ped_settings(int128 *pointer_1) {
    int64 result, i, value_1, value_2, value_3, value_4;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    vector_1 = block_244b40;
    value_1 = 1;
    value_2 = 0;
    result = call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, &wide_1, 8u, buffer_1);
    for (i = 1; i != 4; ++i) {
        wide_2 = *pointer_1;
        value_3 = i;
        value_4 = 0;
        result = call_native_guarded(NATIVE_REMOVE_ALL_PED_WEAPONS_OF_CATEGORY, &wide_2, 4u, buffer_1);
    }
    return result;
}

// Checks a target vehicle or ped has no protected or excluded occupant.
int64 can_zombie_attack_target(int64 ped, int game_global_pointer, int64 game_global_pointer_2, int64 game_global_pointer_3,
                               int64 game_global_pointer_4, int64 arg_1) {
    int64 value_1, game_global_pointer_5, game_global_pointer_6;
    int ped_exclusion_reason;
    int64 result;
    uint32 i, vehicle_seat_occupant;
    uint64 ped_2;
    bool value_2;

    game_global_pointer_5 = read_game_global_pointer(GAME_B4F6398);
    if (AT(uint8, ped, 48) == 2) {
        ped_exclusion_reason = get_ped_exclusion_reason(ped);
        LOW8(value_1) = AT(uint8, ped, 48) != 2;
    } else {
        ped_exclusion_reason = 9;
        LOW8(value_1) = 1;
    }
    result = 0;
    if (ped != arg_1 && ped != game_global_pointer_4 && !(uint8)value_1) {
        if (game_global_pointer == 10 || game_global_pointer == 7) {
            game_global_pointer_6 = game_global_pointer_3;
            if (ped_exclusion_reason && ped_exclusion_reason != 3)
                return result;
        } else {
            game_global_pointer_6 = game_global_pointer_3;
            if (ped_exclusion_reason)
                return result;
        }
        for (i = 0; i != 16; ++i) {
            vehicle_seat_occupant = get_vehicle_seat_occupant(ped, i, value_1);
            if (vehicle_seat_occupant != 0x1FFFF) {
                ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                value_2 = game_global_pointer_5 != 0 && ped_2 != 0 &&
                          *(uint8 *)(game_global_pointer_5 + (AT(uint32, ped_2, 156) & 0x1FFFF)) >= 5u;
                if (ped_2 && !value_2 && (ped_2 == game_global_pointer_2 || ped_2 == game_global_pointer_6))
                    break;
            }
        }
        return i >= 0x10;
    }
    return result;
}

// Creates an explosion of a given type at a position.
int64 add_zombie_explosion(uint32 arg_1, double amount_1, float amount_2, float amount_3, float amount_4, float amount_5) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6;
    float buffer_1[4];
    uint8 buffer_2[32];

    buffer_1[0] = *(float *)&amount_1;
    buffer_1[1] = amount_2;
    buffer_1[2] = amount_3;
    buffer_1[3] = 0.0;
    value_1 = arg_1;
    value_2 = 0;
    value_3 = LOW32(amount_4);
    value_4 = 1;
    value_5 = 0;
    value_6 = LOW32(amount_5);
    return call_native_guarded(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, buffer_1, 8u, buffer_2);
}

// Checks a zombie record still refers to the same entity.
int64 is_zombie_entry_valid(int arg_1) {
    int64 value_1, entity;
    int64 result;

    value_1 = 40LL * arg_1;
    entity = get_entity_from_handle((uint64 *)(zombie_entry_list + value_1 + 16));
    result = 0;
    if (entity) {
        if (entity == *(uint64 *)(zombie_entry_list + 40LL * arg_1))
            return AT(uint32, entity, 156) == *(uint32 *)(value_1 + zombie_entry_list + 8);
    }
    return result;
}

// Sets three ped config flags from the record or forces them.
int64 set_zombie_config_flags(int arg_1, int arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, result, value_4, value_5;
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    value_1 = 0;
    value_2 = 40LL * arg_1;
    value_3 = *(uint64 *)(zombie_entry_list + value_2 + 16);
    value_5 = value_2;
    buffer_2[0] = value_3;
    result = *(uint64 *)(zombie_entry_list + value_2 + 24);
    buffer_2[1] = result;
    while (value_1 != 3) {
        buffer_2[2] = peds_data_27a028[value_1];
        value_4 = 1;
        if (!arg_2)
            value_4 = (*(uint8 *)(zombie_entry_list + value_5 + 32) >> value_1) & 1;
        buffer_2[3] = value_4;
        result = call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, buffer_2, 4u, buffer_1);
        ++value_1;
    }
    return result;
}

// ============================================================================
//  Spawning And Removing
// ============================================================================

extern Vec256 ymmword_2E0DB8;

// Probably: searches the menu's ped records for a ped.
int64 is_ped_spawned_by_menu(int64 ped) {
    int64 value_1;
    uint32 value_2;
    int does_ped_record_match_2;
    Vec256 *pointer_1;

    pointer_1 = &block_2e0d20;
    value_1 = -1;
    value_2 = 1;
    while (++value_1 < LOW_INT32(ymmword_2E0DB8.m256_f32[5])) {
        does_ped_record_match_2 = does_ped_record_match(pointer_1, ped);
        pointer_1 = (Vec256 *)((char *)pointer_1 + 40);
        if (does_ped_record_match_2)
            return value_2;
    }
    return 0;
}

extern Vec256 ymmword_2E1DD0;
extern _UNKNOWN data_2e1df0;

// Probably: fills a parameter block and creates a game effect at a point.
int64 create_explosion(int item_table_index, int64 text, uint128 *game_global_pointer, int64 arg_1) {
    int128 wide_1, wide_2;
    int value_1;
    int64 value_2;

    memset((Vec256 *)&explosion_script_parameters, 0, 0x400u);
    wide_1 = game_global_pointer[5];
    wide_2 = game_global_pointer[6];
    *(uint128 *)ymmword_2E1DD0.m256_f32 = game_global_pointer[4];
    *(uint128 *)&ymmword_2E1DD0.m256_f32[4] = wide_1;
    *(uint128 *)data_2e1df0 = wide_2;
    value_1 = AT(uint32, text, 8);
    peds_long_2e1e00 = *(uint64 *)text;
    peds_int_2e1e08 = value_1;
    peds_int_2e1e0c = 0;
    peds_int_2e1dcc = item_table_index;
    peds_long_2e1e14 = *(uint64 *)arg_1;
    peds_int_2e1e1c = AT(uint32, arg_1, 8);
    peds_long_2e1e38 = 0xDFFFFFFFFLL;
    peds_int_2e1e64 = 16;
    peds_int_2e1ecc = 0x1FFFF;
    peds_long_2e1ee8 = 0xFFFFFFFF0001FFFFLL;
    peds_block_2e1f1c = peds_block_241c90;
    explosion_script_parameters = 1;
    peds_int_2e1dc4 = 7;
    peds_short_2e1dc8 = 6;
    peds_byte_2e1e20 = 0;
    peds_byte_2e1e24 = 1;
    peds_byte_2e1e29 = 1;
    value_2 = game_57A8970(&explosion_script_parameters);
    if (value_2)
        game_23CD9A0(value_2, 0, 0);
    if (peds_long_2e1ef0)
        game_1C32910(peds_long_2e1ef0, &peds_long_2e1ef0);
    if ((uint64)peds_long_2e1ed0 >= 0x100001 && (uint64)peds_long_2e1ed0 >> 39 == 0)
        (*(void (**)(int64))(*(uint64 *)peds_long_2e1ed0 + 16LL))(peds_long_2e1ed0);
    return value_2;
}

// Starts loading a model for a new ped, one at a time. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 request_ped_spawn(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    uint32 value_1;
    int64 value_2, value_3, value_4;
    uint8 *text;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if (ped_spawn_request_state) {
        text = translate_text("A ped is still loading");
        show_refusal_message(text);
        return 0;
    } else {
        ped_spawn_request_target = (uint32)arg_2;
        ped_spawn_wait_count = 0;
        value_1 = 0;
        ped_spawn_request_model = arg_1;
        ped_spawn_request_kind = arg_3;
        ped_spawn_request_variant = arg_4;
        ped_spawn_request_state = 1;
        call_native_with_arguments(NATIVE_REQUEST_MODEL, 2u, arg_1, 0, 0, 0);
        ped_spawn_model_request = game_2EC0430(arg_1, 0);
        if ((uint32)ped_spawn_model_request) {
            game_1D07E80(&ped_spawn_model_request, 0, &peds_data_2ecaa0, value_2, value_3, value_4, 0.0, 0, 0, 0, 0, 0, 0, 0, 0);
            ped_spawn_request_state = 2;
            return 1;
        } else {
            cancel_ped_spawn();
        }
    }
    return value_1;
}

// Releases the pending model request and reports a failure.
int64 cancel_ped_spawn(void) {
    int64 result;
    uint8 *text;

    result = (uint32)ped_spawn_request_state;
    if (ped_spawn_request_state >= 2) {
        game_2EEE7D0(&ped_spawn_model_request);
        result = (uint32)ped_spawn_request_state;
    }
    if ((uint32)result)
        result = call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, ped_spawn_request_model);
    if (HIGH32(ped_spawn_request_target)) {
        result = play_ui_sound(3);
    } else if (ped_spawn_request_kind <= 6) {
        text = translate_text("No ped was spawned");
        result = show_refusal_message(text);
    }
    ped_spawn_request_state = 0;
    return result;
}

// Waits for the requested ped model to load, retrying or giving up. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
int16 poll_preview_model() {
    uint32 value_1;
    int64 value_2, value_3, value_4, current_ped_preview_model_request, value_6;
    uint16 value_5;
    Vec256 vector_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    LOW16(value_1) = ped_preview_load_state;
    if ((uint32)ped_preview_load_state == 2) {
        memset(&vector_1, 0, sizeof(vector_1));
        current_ped_preview_model_request = ped_preview_model_request;
        value_6 = (uint32)peds_int_2ed490;
        LOW16(value_1) = call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &current_ped_preview_model_request, 2u, &vector_1);
        if ((LOW8(vector_1.m256_f32[0]) & 1) != 0) {
            LOW32(ped_preview_load_state) = 3;
        } else {
            value_1 = ped_preview_wait_frames + 1;
            LOW32(ped_preview_wait_frames) = value_1;
            if (value_1 >= 0x12D)
                LOW16(value_1) = drop_pending_ped_spawn();
        }
    } else {
        if ((uint32)ped_preview_load_state != 1)
            return value_1;
        if ((uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, ped_preview_model_hash)) {
            ped_preview_model_request = game_2EC0430(ped_preview_model_hash, 0);
            if ((uint32)ped_preview_model_request) {
                *(uint128 *)vector_1.m256_f32 = 0u;
                LOW16(value_1) =
                    game_1D07E80(&ped_preview_model_request, 0, &peds_data_2ed5c0, value_2, value_3, value_4, 0.0, 0, 0, 0, 0, 0, 0, 0, 0);
                LOW32(ped_preview_load_state) = 2;
                LOW32(ped_preview_wait_frames) = 0;
                return value_1;
            }
        LABEL_12:
            LOW16(value_1) = drop_pending_ped_spawn();
            return value_1;
        }
        value_1 = ped_preview_wait_frames + 1;
        LOW32(ped_preview_wait_frames) = value_1;
        if (value_1 >= 0x12D)
            goto LABEL_12;
        value_5 = value_1;
        LOW16(value_1) = (uint16)value_1 / 0x1Eu;
        if (!(value_5 % 0x1Eu)) {
            memset(&vector_1, 0, sizeof(vector_1));
            current_ped_preview_model_request = ped_preview_model_hash;
            value_6 = 0;
            LOW16(value_1) = call_native_guarded(NATIVE_REQUEST_MODEL, &current_ped_preview_model_request, 2u, &vector_1);
        }
    }
    return value_1;
}

// Releases the spawned peds selected by a bit mask.
int64 remove_spawned_peds_by_mask(int arg_1) {
    int64 value_1, i, result;

    value_1 = 0;
    for (i = 0; i != 32; ++i) {
        if (_bittest(&arg_1, i))
            result = delete_tracked_entity((uint64 *)(value_1 + bodyguard_handles), 3u);
        value_1 += 16;
    }
    spawned_ped_first_mask &= ~arg_1;
    return result;
}

// Requests a ped model and records the pending spawn.
int64 request_ped_spawn_model(int64 arg_1, int arg_2) {
    int64 result;
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    drop_pending_ped_spawn();
    result = is_model_allowed(arg_1);
    if (!(uint32)result) {
        buffer_2[0] = arg_1;
        buffer_2[1] = 0;
        memset(buffer_1, 0, sizeof(buffer_1));
        call_native_guarded(NATIVE_REQUEST_MODEL, buffer_2, 2u, buffer_1);
        result = 0xFFFFFFFF00000001LL;
        ped_preview_model_hash = arg_1;
        peds_int_2ed470 = arg_2;
        ped_preview_load_state = 0xFFFFFFFF00000001LL;
        ped_preview_wait_frames = 0;
    }
    return result;
}

// Creates the loaded ped near the player and stores it.
int64 create_requested_ped(int64 text, int arg_1) {
    int64 game_global_pointer, explosion, explosion_2;
    uint32 value_1;
    int item_table_index, store_placed_entity_2, current_spawned_ped_first_mask, current_spawned_ped_second_mask, value_2, value_3, value_4,
        value_5;
    uint128 *game_global_pointer_2;
    uint128 buffer_1[4];

    if ((int)find_free_bit_slot(bodyguard_handles, scaled_bodyguard_mask, scale_target_ring_position & 0x1F) < 0)
        return 0;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    value_1 = 0;
    item_table_index = 0;
    if ((uint32)ped_preview_load_state != 3 ||
        (game_global_pointer_2 = (uint128 *)game_global_pointer, item_table_index = find_item_table_index(ped_preview_model_hash),
         item_table_index == 0 || game_global_pointer_2 == 0) ||
        (explosion = create_explosion(item_table_index, text, game_global_pointer_2, &ped_preview_model_request)) == 0) {
        write_log_line("spp create refused id %u st %d", item_table_index, ped_preview_load_state);
        return value_1;
    }
    explosion_2 = explosion;
    buffer_1[0] = 0u;
    get_entity_script_handle(explosion, buffer_1);
    value_1 = 1;
    store_placed_entity_2 = store_placed_entity(bodyguard_handles, &scale_target_ring_position, buffer_1, 1);
    if (store_placed_entity_2 == -1) {
        remove_entity_from_world(explosion_2);
        return 0;
    }
    current_spawned_ped_first_mask = spawned_ped_first_mask;
    current_spawned_ped_second_mask = spawned_ped_second_mask;
    value_2 = spawned_ped_first_mask & ~(1 << store_placed_entity_2);
    value_3 = spawned_ped_second_mask & ~(1 << store_placed_entity_2);
    spawned_ped_slot_ids[store_placed_entity_2] = peds_int_2ed470;
    value_4 = current_spawned_ped_first_mask | (1 << store_placed_entity_2);
    value_5 = current_spawned_ped_second_mask | (1 << store_placed_entity_2);
    if (int_2ed4a4)
        value_3 = value_5;
    spawned_ped_second_mask = value_3;
    if (arg_1)
        value_2 = value_4;
    spawned_ped_first_mask = value_2;
    if (!arg_1)
        write_log_line("spp made %x model %x", explosion_2, ped_preview_model_hash);
    ++HIGH32(ped_preview_wait_frames);
    return value_1;
}

// Cancels a pending ped spawn and releases its model.
int64 drop_pending_ped_spawn() {
    int current_ped_preview_load_state;
    int64 result;

    current_ped_preview_load_state = ped_preview_load_state;
    if ((uint32)ped_preview_load_state && (uint32)ped_preview_load_state != 3) {
        result =
            write_log_line("spp model %x dropped in state %d f%u", ped_preview_model_hash, ped_preview_load_state, ped_preview_wait_frames);
        current_ped_preview_load_state = ped_preview_load_state;
    }
    if (current_ped_preview_load_state >= 2)
        result = game_2EEE7D0(&ped_preview_model_request);
    if (ped_preview_model_hash)
        result = call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, ped_preview_model_hash);
    LOW32(ped_preview_load_state) = 0;
    ped_preview_model_hash = 0;
    return result;
}

// ============================================================================
//  Ped Checks
// ============================================================================

// Probably: tells whether an index into the selected ped list is valid.
int64 is_current_ped_marked(int64 entity) {
    int marked_ped_index;

    marked_ped_index = find_marked_ped_index(entity);
    return marked_ped_index >= 0 && marked_ped_index < marked_prop_count;
}

// Probably: checks a per-ped byte in a game table.
int64 is_ped_table_value_below_five(int64 entity) {
    int64 game_global_pointer;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    value_1 = 0;
    if (entity != 0 && game_global_pointer != 0)
        return *(uint8 *)(game_global_pointer + (AT(uint32, entity, 156) & 0x1FFFF)) < 5u;
    return value_1;
}

// Checks that a ped in a pool slot is safe and in the wanted state.
int64 is_pool_ped_usable(int64 vehicle_seat_occupant) {
    uint64 ped;
    uint32 value_1;
    int64 ped_2;
    int128 buffer_1[3];

    ped = get_ped_by_pool_index(vehicle_seat_occupant);
    value_1 = 0;
    if (ped) {
        ped_2 = ped;
        if ((uint32)is_ped_safe_to_use(ped)) {
            if (!(uint32)is_entity_owned_by_online(ped_2)) {
                get_entity_script_handle(ped_2, buffer_1);
                if (get_entity_from_handle(buffer_1) == ped_2)
                    return (call_native_int(NATIVE_IS_PED_A_PLAYER, buffer_1, 2, 0, 0, 0) & 1) == 0;
            }
        }
    }
    return value_1;
}

// Tests a ped's state bits for being a usable target.
int64 are_ped_flags_eligible(int64 arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = AT(uint32, arg_1, 160);
    result = 0;
    if ((~(uint16)AT(uint32, arg_1, 164) & 0x7FFE) != 0 && (value_1 & 0x8000u) == 0) {
        if ((value_1 & 0x10000) != 0)
            LOW8(result) = value_1 < 0x4000000;
        else
            LOW8(result) = value_1 < 0x7C0000 || (value_1 & 0x20000) != 0;
        return (uint8)result;
    }
    return result;
}

// Checks that a usable ped is close to a point. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 is_ped_near_point(int64 arg_1, int64 arg_2, int64 entity, float *pointer_1) {
    int64 entity_model_hash;
    uint32 value_1;
    Vec128 vector_1, vector_2, vector_3;
    uint64 buffer_1[4];

    value_1 = 0;
    if ((uint32)is_ped_a_free_target(arg_1, arg_2, entity)) {
        if ((uint32)is_ped_safe_to_use(arg_1)) {
            if ((uint32)are_ped_flags_eligible(arg_1)) {
                entity_model_hash = get_entity_model_hash(arg_1);
                if (entity_model_hash != 0xFBF1DAE41545B75DLL && entity_model_hash && entity_model_hash != 0x6B13B6B43F959856LL) {
                    get_entity_coords_2d(arg_1, (float *)buffer_1);
                    vector_1 = (Vec128)HIGH32(buffer_1[0]);
                    vector_2 = (Vec128)AT(uint32, arg_1, 120);
                    vector_2.m128_f32[0] = vector_2.m128_f32[0] - pointer_1[2];
                    vector_3 = vector_2;
                    vector_3.m128_f32[0] = vector_2.m128_f32[0] * vector_2.m128_f32[0];
                    vector_1.m128_f32[0] =
                        (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) +
                        (float)((float)((float)(*(float *)buffer_1 - *pointer_1) * (float)(*(float *)buffer_1 - *pointer_1)) +
                                (float)((float)(vector_1.m128_f32[0] - pointer_1[1]) * (float)(vector_1.m128_f32[0] - pointer_1[1])));
                    return v_cmpless(vector_1, (Vec128)0x43A20000u).m128_u8[0] & v_cmpless(vector_3, (Vec128)0x41C80000u).m128_u8[0] & 1;
                }
            }
        }
    }
    return value_1;
}

// Checks that a stored record still names the same ped. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 does_ped_record_match(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint32 value_2;
    uint32 buffer_1[7];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    value_2 = 0;
    if (*(uint64 *)arg_1 == arg_2 && (uint32)get_pool_handle_of_pointer(GAME_E0ECE80, arg_2, buffer_1) &&
        buffer_1[0] == AT(uint32, arg_1, 24) && AT(uint8, arg_2, 48) == 3)
        return AT(uint32, arg_2, 156) == AT(uint32, arg_1, 28);
    return value_2;
}

// Tells whether a ped passes the filters and is not already listed.
int64 is_ped_new_and_eligible(int64 ped, int64 entity, int64 entity_2) {
    int64 value_1, value_2;
    uint64 value_3, value_4;

    value_1 = AT(uint64, ped, 32);
    LOW32(value_2) = 0;
    if ((uint32)is_valid_pointer(value_1)) {
        if (AT(uint32, value_1, 612) == -156825994 && ped != get_entity_from_handle(&new_player_ped_handle)) {
            LOW32(value_2) = 0;
            if ((uint32)is_ped_allowed_target(ped, 0, entity, entity_2, 0, 0)) {
                value_3 = 0;
                do {
                    value_4 = value_3;
                    if (value_3 == 256)
                        break;
                    ++value_3;
                } while (*(uint32 *)(long_2e2ad0 + 4 * value_4) != AT(uint32, ped, 156));
                return value_4 >= 0x100;
            }
        }
    }
    return (uint32)value_2;
}

// Tests an entity's population type bits against a minimum and six.
int64 is_entity_population_type(int64 ped, uint32 arg_1) {
    return (((AT(uint32, ped, 232) >> 18) & 0xFu) >= arg_1) & (uint8)(((AT(uint32, ped, 232) >> 18) & 0xFu) < 6);
}

// Tells whether an entity is a living ped other than the given one and not scripted.
int64 is_foreign_live_ped(int64 entity, int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    if (entity && entity != arg_1 && (uint32)is_ped_safe_to_use(entity))
        return (uint32)is_ped_mission_population(entity) ^ 1;
    return value_1;
}

// Tells whether an entity's pool flag marks it as mission owned.
int64 is_ped_mission_population(int64 entity) {
    int64 game_global_pointer, value_1;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    if (game_global_pointer)
        return *(uint8 *)(game_global_pointer + (AT(uint32, entity, 156) & 0x1FFFF)) >= 5u;
    else
        LOW32(value_1) = 0;
    return (uint32)value_1;
}

// Tells whether an entity's pool flag is four or higher.
int64 is_entity_script_owned(int64 arg_1) {
    int64 game_global_pointer, value_1;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    if (game_global_pointer)
        return *(uint8 *)(game_global_pointer + (AT(uint32, arg_1, 156) & 0x1FFFF)) >= 4u;
    else
        LOW32(value_1) = 0;
    return (uint32)value_1;
}

// Tells whether a dead entity is not yet in a remembered list.
int64 is_dead_ped_unlisted(int64 entity, int64 arg_1) {
    if (is_entity_type_state_three(entity))
        return (uint32)is_handle_in_remembered_list((uint64 *)arg_1) ^ 1;
    else
        return 0;
}

// Tells whether a handle is in a list of up to 64.
int64 is_handle_in_remembered_list(uint64 *pointer_1) {
    int current_remembered_ped_count;
    int64 result, value_1, i;

    current_remembered_ped_count = 64;
    if ((uint32)remembered_ped_count < 0x40)
        current_remembered_ped_count = remembered_ped_count;
    result = 0;
    value_1 = (uint32)(16 * current_remembered_ped_count);
    for (i = 0; value_1 != i; i += 16) {
        if (AT(uint64, remembered_ped_handles, i) == *pointer_1 && *(uint64 *)(remembered_ped_handles + i + 8) == pointer_1[1])
            return 1;
    }
    return result;
}

// Checks whether the ped's state byte is 1, 5 or 6.
int64 is_ped_motion_state_kind(int64 arg_1) {
    return (0x62u >> AT(uint8, arg_1, 250)) & (AT(uint8, arg_1, 250) < 7u);
}

// Checks whether a vehicle can be read from the ped.
int64 is_ped_in_vehicle(int64 job_entity, int64 text) {
    return get_ped_vehicle((int128 *)job_entity, (uint64 *)text) != 0;
}

// Checks whether a vehicle can be read from the entity.
int64 is_entity_in_vehicle(int64 job_entity) {
    int64 text;

    return get_ped_vehicle((int128 *)job_entity, &text) != 0;
}

// Probably: checks an entity is a ped and passes a second test.
int64 is_ped_ready_for_task(int64 job_entity) {
    int64 entity;

    entity = get_entity_from_handle((uint64 *)job_entity);
    return entity && (uint32)is_ped_safe_to_use(entity) && has_free_task_slots();
}

// Runs a range of state natives on a ped and reports if any is true.
int64 is_any_ped_state_active(int64 model_hash, uint32 arg_1, uint32 arg_2) {
    uint64 value_1, value_2;
    int value_3;
    int64 *pointer_1;

    value_1 = arg_1;
    value_2 = arg_2;
    value_3 = 0;
    pointer_1 = (int64 *)((char *)&peds_data_279e90 + 8 * arg_1);
    while (value_1 < value_2) {
        value_3 |= call_native_int(*pointer_1, (int128 *)model_hash, 3, 0, 0, 0);
        ++value_1;
        ++pointer_1;
    }
    return value_3 & 1;
}

// Returns false if any of eight state natives is true.
int64 is_ped_free_to_act(int64 model_hash, int arg_1) {
    int64 i;
    uint32 value_1;
    char native_result;

    for (i = 0; i != 64; i += 8) {
        value_1 = 0;
        native_result = call_native_int(*(uint64 *)((char *)&peds_data_27b6b0 + i), (int128 *)model_hash, 2, 0, 0, 0);
        if ((native_result & 1) != 0)
            return value_1;
    }
    return arg_1 || (uint32)call_native_int(NATIVE_GET_PED_GRAPPLE_STATE, (int128 *)model_hash, 2, 0, 0, 0) == -1;
}

// Probably: asks a native about a ped with a 16 byte argument and returns a bit.
int64 is_ped_in_queried_state(int64 tracked_entity_slot, int64 *pointer_1) {
    int64 value_1, value_2;

    if (pointer_1) {
        value_1 = *pointer_1;
        value_2 = pointer_1[1];
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    return call_native_int(NATIVE_IS_PED_IN_COMBAT, (int128 *)tracked_entity_slot, 4, value_1, value_2, 0) & 1;
}

// Checks whether the ped has task type 207.
int64 has_ped_task_207(int64 typed_pool_entry) {
    return has_ped_task(typed_pool_entry, 0xCFu);
}

// Searches the ped's task list for a task type.
int64 has_ped_task(int64 typed_pool_entry, uint16 arg_1) {
    int64 ped_component, value_2, value_4;
    int value_1, value_3;
    uint32 value_5;
    bool value_6;

    ped_component = get_ped_component(GAME_CODE_411360, typed_pool_entry);
    if (ped_component) {
        value_1 = AT(uint32, ped_component, 952);
        value_2 = 26;
        if (value_1 < 26)
            value_2 = (uint32)value_1;
    } else {
        value_2 = 0;
    }
    value_3 = value_2 + 1;
    value_4 = 4 * value_2 - 4;
    value_5 = 1;
    while (--value_3 > 0) {
        value_6 = *(uint16 *)(ped_component + ((uint32)value_4 & 0xFFFFFFFC) + 850) == arg_1;
        value_4 -= 4;
        if (value_6)
            return value_5;
    }
    return 0;
}

// Probably: tests that a ped component's state nibble equals 6.
int64 is_ped_in_ragdoll_state(int64 arg_1) {
    int64 ped_component;

    ped_component = get_ped_component(GAME_575EF0, arg_1);
    return ped_component && (AT(uint8, ped_component, 1196) & 0xF) == 6;
}

// ============================================================================
//  Ped Actions
// ============================================================================

// Sets two ped config flags and returns what they now are.
int64 set_and_read_ped_flags(int128 *pointer_1, uint32 arg_1, int arg_2) {
    int64 value_1, value_4, value_7, value_8;
    uint32 value_2, value_3, value_9, value_10;
    uint8 value_5;
    uint64 value_6;
    int128 wide_1;
    Vec256 vector_1;
    uint16 *pointer_2;
    int128 *pointer_3;

    pointer_2 = (uint16 *)&peds_data_23feec;
    value_1 = 0;
    value_2 = 0;
    pointer_3 = pointer_1;
    value_9 = arg_1;
    value_10 = arg_1 | arg_2;
    while (value_1 != 2) {
        value_3 = value_10;
        value_4 = *pointer_2;
        wide_1 = *pointer_3;
        value_7 = value_4;
        memset(&vector_1, 0, sizeof(vector_1));
        value_5 = _bittest((const int *)&value_3, value_1);
        value_8 = (value_9 >> value_1) & 1;
        if (value_5)
            call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, &wide_1, 4u, &vector_1);
        *(uint64 *)vector_1.m256_f32 = 0;
        call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, &wide_1, 3u, &vector_1);
        ++pointer_2;
        value_6 = (uint64)(LOW8(vector_1.m256_f32[0]) & 1) << value_1++;
        LOW8(value_2) = value_6 | value_2;
    }
    return value_2;
}

// Probably: records an eligible ped in a small slot list for later processing.
int64 remember_ped_scale_target(uint64 *pointer_1, int arg_1) {
    uint32 value_1, tracked_entity_slot, catalog_index, value_4;
    int128 wide_1, wide_2;
    int64 entity, entity_2, game_global_pointer, value_2, current_bodyguard_handles, i, j, spawned_entity_state,
        current_bodyguard_handles_2, entity_3, game_global_pointer_2, value_5;
    int current_scaled_bodyguard_mask, value_3;
    int16 catalog_index_2;
    Vec256 vector_1;
    int64 *pointer_2;
    uint8 buffer_1[32];
    uint64 job_entity[3];
    int64 *tracked_entity_slot_2;

    memset(&vector_1, 0, sizeof(vector_1));
    value_1 = 0;
    if (get_player_ped(job_entity)) {
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_1);
        wide_1 = *(uint128 *)vector_1.m256_f32;
        tracked_entity_slot_2 = pointer_1;
        entity = get_entity_from_handle(pointer_1);
        if (entity) {
            entity_2 = entity;
            value_5 = AT(uint64, entity, 32);
            game_global_pointer = read_game_global_pointer(GAME_B4F6398);
            if (AT(uint8, entity_2, 48) == 3) {
                game_global_pointer_2 = game_global_pointer;
                if ((uint32)is_ped_safe_to_use(entity_2)) {
                    if ((uint32)is_valid_pointer(value_5) && (arg_1 || AT(uint32, value_5, 612) == -156825994) &&
                        (*tracked_entity_slot_2 != job_entity[0] || tracked_entity_slot_2[1] != job_entity[1]) &&
                        *(uint128 *)tracked_entity_slot_2 != wide_1 && !is_entity_type_state_three(entity_2) &&
                        !(uint32)get_story_character_kind(entity_2) && !(uint32)is_entity_in_attach_list(entity_2) &&
                        !(uint32)is_entity_owned_by_online(entity_2) && !has_entity_component_bit(entity_2) &&
                        (!game_global_pointer_2 || *(uint8 *)(game_global_pointer_2 + (AT(uint32, entity_2, 156) & 0x1FFFF)) <= 4u)) {
                        wide_2 = *(uint128 *)tracked_entity_slot_2;
                        memset(buffer_1, 0, sizeof(buffer_1));
                        call_native_guarded(NATIVE_IS_PED_A_PLAYER, &wide_2, 2u, buffer_1);
                        if ((buffer_1[0] & 1) == 0) {
                            value_2 = AT(uint64, value_5, 96);
                            if (value_2 != 0xFBF1DAE41545B75DLL && value_2 != 0x6B13B6B43F959856LL) {
                                current_bodyguard_handles = bodyguard_handles;
                                if (bodyguard_handles && *(uint128 *)tracked_entity_slot_2 != 0) {
                                    for (i = 0; i != 512; i += 16) {
                                        if (AT(uint64, bodyguard_handles, i) == *tracked_entity_slot_2 &&
                                            *(uint64 *)(bodyguard_handles + i + 8) == tracked_entity_slot_2[1])
                                            return value_1;
                                    }
                                }
                                if ((int)find_tracked_entity_slot(tracked_entity_slot_2, &value_4) < 0 && current_bodyguard_handles) {
                                    current_scaled_bodyguard_mask = scaled_bodyguard_mask;
                                    value_1 = 0;
                                    tracked_entity_slot = 0;
                                    for (j = 0; j != 64; j += 2) {
                                        if (!_bittest(&current_scaled_bodyguard_mask, tracked_entity_slot) &&
                                            *(uint128 *)(current_bodyguard_handles + 8 * j) == 0) {
                                            spawned_entity_state =
                                                get_spawned_entity_state(2, tracked_entity_slot, tracked_entity_slot_2, 1);
                                            if (spawned_entity_state) {
                                                pointer_2 = tracked_entity_slot_2;
                                                AT(uint128, spawned_entity_state, 48) = 0u;
                                                AT(uint128, spawned_entity_state, 64) = 0u;
                                                AT(uint128, spawned_entity_state, 32) = 0u;
                                                AT(uint128, spawned_entity_state, 48) = 0u;
                                                *(uint128 *)spawned_entity_state = 0u;
                                                AT(uint128, spawned_entity_state, 16) = 0u;
                                                *(uint64 *)spawned_entity_state = *pointer_2;
                                                AT(uint64, spawned_entity_state, 8) = pointer_2[1];
                                                AT(uint16, spawned_entity_state, 59) = 257;
                                                AT(uint16, spawned_entity_state, 56) = 100;
                                                current_bodyguard_handles_2 = bodyguard_handles;
                                                *(uint64 *)(bodyguard_handles + 8 * j) = *pointer_2;
                                                *(uint64 *)(current_bodyguard_handles_2 + 8 * j + 8) = pointer_2[1];
                                                scaled_bodyguard_mask |= 1 << tracked_entity_slot;
                                                scale_target_ring_position +=
                                                    (((uint8)tracked_entity_slot - (uint8)scale_target_ring_position) & 0x1F) + 1;
                                                entity_3 = get_entity_from_handle(pointer_2);
                                                catalog_index = find_catalog_index_of_ped(entity_3) - 1;
                                                catalog_index_2 = -1;
                                                value_3 = ~(1 << tracked_entity_slot);
                                                if (catalog_index < 0x9BC)
                                                    catalog_index_2 = catalog_index;
                                                spawned_ped_first_mask &= value_3;
                                                spawned_ped_second_mask &= value_3;
                                                value_1 = 1;
                                                *(uint16 *)((char *)&spawned_ped_slot_ids + j) = catalog_index_2;
                                                ++game_native_call_count;
                                            }
                                            return value_1;
                                        }
                                        ++tracked_entity_slot;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            read_game_global_pointer(GAME_B4F6398);
        }
    }
    return value_1;
}

// Releases the model and reports how many peds got it.
int64 finish_model_change_on_peds(void) {
    int64 current_player_ped_data_pointer, result;
    uint8 *text;

    current_player_ped_data_pointer = player_ped_data_pointer;
    if (*(int *)player_ped_data_pointer > 0) {
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, AT(uint64, player_ped_data_pointer, 24));
        game_2EEE7D0(player_ped_data_pointer + 32);
        current_player_ped_data_pointer = player_ped_data_pointer;
    }
    write_log_line("po: %d of %d peds got model %x", AT(uint32, current_player_ped_data_pointer, 12),
                   AT(uint32, current_player_ped_data_pointer, 8), AT(uint64, current_player_ped_data_pointer, 24));
    if (AT(uint32, player_ped_data_pointer, 12)) {
        play_ui_sound(3);
    } else {
        text = translate_text("No ped took the model");
        show_refusal_message(text);
    }
    result = player_ped_data_pointer;
    *(uint32 *)player_ped_data_pointer = 0;
    ++game_native_call_count;
    return result;
}

// Saves a ped's flags and relationship, then sets combat attributes.
int64 make_ped_fearless(uint64 *job_entity, int64 arg_1, int arg_2, int arg_3) {
    int64 value_1, value_2, current_saved_ped_flag_list, value_3, value_5, value_6, value_7;
    uint32 ped_config_flag, ped_config_flag_2;
    int value_4, value_8;

    if ((int)find_saved_flags_index(job_entity) >= 0 || saved_ped_flag_count >= 48) {
        value_2 = job_entity[1];
    } else {
        value_8 = arg_2;
        value_1 = 0;
        ped_config_flag = (uint32)get_ped_config_flag(arg_1, 8u) << 15;
        while (value_1 != 7) {
            ped_config_flag_2 = (uint32)get_ped_config_flag(arg_1, peds_data_2714b8[value_1]) << value_1;
            ++value_1;
            LOW16(ped_config_flag) = ped_config_flag_2 | ped_config_flag;
        }
        current_saved_ped_flag_list = saved_ped_flag_list;
        value_3 = 24LL * saved_ped_flag_count;
        value_4 = saved_ped_flag_count + 1;
        AT(uint64, saved_ped_flag_list, value_3) = *job_entity;
        value_2 = job_entity[1];
        *(uint64 *)(current_saved_ped_flag_list + value_3 + 8) = value_2;
        *(uint32 *)(current_saved_ped_flag_list + value_3 + 16) = value_8;
        saved_ped_flag_count = value_4;
        *(uint16 *)(current_saved_ped_flag_list + value_3 + 20) = ped_config_flag;
    }
    value_5 = 0;
    call_native_with_arguments(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, 3u, *job_entity, value_2, (uint32)arg_3, 0);
    while (1) {
        value_6 = *job_entity;
        value_7 = job_entity[1];
        if (value_5 == 7)
            break;
        call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_6, value_7, peds_data_2714b8[value_5++], 1);
    }
    return call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_6, value_7, 8, 0);
}

// Revives a dead or downed ped and logs the state change.
int64 revive_picked_ped(int64 *job_entity, int64 arg_1) {
    int ped_health_state, ped_max_health, ped_health_state_2;
    int64 ped_max_health_2, value_1, ped_max_health_3, value_2;
    int128 wide_1, wide_2, wide_3, wide_4;
    int64 value_3;
    uint64 buffer_1[4];
    uint8 buffer_2[32];

    if (!has_free_task_slots())
        return -1;
    ped_health_state = call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, *job_entity, job_entity[1], 0, 0);
    if (ped_health_state >= 4) {
        call_native_with_arguments(NATIVE_RESURRECT_PED, 2u, *job_entity, job_entity[1], 0, 0);
        if (ped_health_state == 4 &&
            (call_native_with_arguments(NATIVE_WAS_PED_KNOCKED_OUT, 2u, *job_entity, job_entity[1], 0, 0) & 1) != 0)
            call_native_with_arguments(NATIVE_REMOVE_KNOCKED_OUT_STATE, 2u, *job_entity, job_entity[1], 0, 0);
    }
    if (!(uint32)is_ped_safe_to_use(arg_1))
        return ped_health_state >= 5;
    ped_max_health = call_native_with_arguments(NATIVE_GET_PED_MAX_HEALTH, 2u, *job_entity, job_entity[1], 0, 0);
    ped_max_health_2 = 200;
    if (ped_max_health > 0)
        ped_max_health_2 = ped_max_health;
    wide_1 = *(uint128 *)job_entity;
    ped_max_health_3 = ped_max_health_2;
    wide_2 = 0u;
    wide_3 = 0u;
    call_native_guarded(NATIVE_SET_ENTITY_HEALTH, &wide_1, 7u, buffer_2);
    if (ped_health_state >= 4) {
        wide_4 = *(uint128 *)job_entity;
        value_2 = 0;
        value_3 = ped_health_state == 4;
        if (get_ped_vehicle((int128 *)job_entity, buffer_1))
            call_entity_task_native((int128 *)job_entity);
        else
            call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &wide_4, 4u, buffer_2);
        value_1 = *job_entity;
        ped_health_state_2 = call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, *job_entity, job_entity[1], 0, 0);
        write_log_line("pm revive %x: state %d -> %d", value_1, ped_health_state & 0x7FFFFFFF, ped_health_state_2);
    }
    return 1;
}

// Sets or clears invincibility in the way that suits the entity type.
int64 set_entity_invincible(int64 entity, int64 tracked_entity_slot, int arg_1) {
    int64 value_1;

    if (!entity || AT(uint8, entity, 48) == 3)
        return call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)tracked_entity_slot, 3, arg_1 != 0, 0, 0);
    game_401050(GAME_EAB6F10);
    (*(void (**)(int64, int64, bool, uint64))(*(uint64 *)entity + 488LL))(entity, 2, arg_1 != 0, 0);
    value_1 = game_8493B0(AT(uint32, entity, 156));
    if (value_1) {
        if (AT(uint32, value_1, 84))
            game_C24F40(entity, 0, 0, 0);
    }
    return game_401000(GAME_EAB6F10);
}

// Probably: sets or resets a pair of movement values on a ped.
int64 set_ped_movement_override(int64 tracked_entity_slot, int arg_1) {
    int64 value_1, value_2, value_3;
    int128 *tracked_entity_slot_2;

    if (arg_1) {
        value_1 = arg_1;
        value_2 = 3;
        value_3 = NATIVE_SET_VEHICLE_LIGHTS;
        tracked_entity_slot_2 = (int128 *)tracked_entity_slot;
    } else {
        call_native_int(NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT, (int128 *)tracked_entity_slot, 5, 3332556018LL, 0, 0);
        value_3 = NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT;
        value_1 = 1054707548;
        tracked_entity_slot_2 = (int128 *)tracked_entity_slot;
        value_2 = 5;
    }
    return call_native_int(value_3, tracked_entity_slot_2, value_2, value_1, 0, 0);
}

// Copies up to ten entries from a ped's component 50.
int64 copy_ped_task_list(int64 entity, int64 text) {
    int value_1;
    int64 entity_extension, i;

    value_1 = 0;
    if ((uint32)is_entity_vehicle(entity))
        entity_extension = get_entity_extension(entity, 0x32u);
    else
        entity_extension = 0;
    if ((uint32)are_vehicle_wheels_consistent(entity_extension, entity)) {
        value_1 = 10;
        if (AT(int, entity_extension, 148) < 10)
            value_1 = AT(uint32, entity_extension, 148);
    }
    for (i = 0; (value_1 & ~(value_1 >> 31)) != i; ++i)
        *(uint64 *)(text + 8 * i) = *(uint64 *)(AT(uint64, entity_extension, 152) + 8 * i);
    return (uint32)value_1;
}

// Probably: passes a fixed packed value to a ped native.
int64 set_ped_packed_value(int64 model_hash, int arg_1) {
    int64 result;

    result = model_hash;
    peds_long_2ecca0 = 0x3E84349E22BLL;
    peds_int_2ecca8 = arg_1;
    if (!is_special_ped_state_active || int_2eaa98)
        return call_native_int(NATIVE_REQUEST_RAGDOLL_FOR_PED, (int128 *)model_hash, 3, &peds_long_2ecca0, 0, 0);
    return result;
}

// Takes control of the selected, nearest or viewed ped.
void possess_ped(int128 *model_hash, float *pointer_1, uint32 arg_1) {
    uint32 value_1, vehicle_seat_occupant, value_16;
    int64 entity, entity_2, value_2, entity_3, game_global_pointer, value_4, value_5, value_6, ped_3, value_7, value_8, ped_4, value_13,
        entity_4;
    int64 entity_5, entity_6, value_14, game_global_pointer_2, value_17;
    int128 current_possess_target_ped, wide_1, wide_2, wide_3;
    int value_3, i, value_12, value_15;
    Vec128 vector_1;
    double amount_1;
    uint64 ped_2, model_hash_3;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    uint8 value_9;
    char value_10;
    bool value_11;
    Vec256 vector_2;
    int128 *model_hash_2;
    uint8 *text;
    int128 *bodyguard_handle;
    const char *text_2;
    int128 *bodyguard_handle_2;
    uint64 *bodyguard_handle_3;
    char *text_3;
    const char *text_4;
    char *text_5;
    uint8 *text_6;
    const char *text_7;
    char *text_8;
    const char *text_9;
    float buffer_1[8];
    uint128 buffer_2[3];
    float *pointer_2;
    int128 *model_hash_4;

    value_1 = arg_1;
    model_hash_2 = model_hash;
    if (arg_1 == 1) {
    LABEL_5:
        if ((uint32)take_button_press(16)) {
            text = translate_text("Not allowed in a VI2GETHER session");
            show_refusal_message(text);
            return;
        }
        goto LABEL_7;
    }
    if (arg_1 != 2) {
        if (arg_1 != 13 && arg_1 != 10)
            return;
        goto LABEL_5;
    }
LABEL_7:
    entity = get_entity_from_handle(model_hash);
    memset(buffer_2, 0, sizeof(buffer_2));
    memset(&vector_2, 0, sizeof(vector_2));
    wide_3 = 0u;
    game_global_pointer_2 = read_game_global_pointer(GAME_B4F6398);
    value_14 = value_1;
    if (value_1 == 2) {
        entity_2 = get_entity_from_handle(&possess_target_ped);
        if (!entity_2 || (value_2 = entity_2, are_handles_equal(model_hash, &possess_target_ped)) ||
            game_global_pointer_2 && *(uint8 *)(game_global_pointer_2 + (AT(uint32, value_2, 156) & 0x1FFFF)) >= 5u) {
            possess_target_ped = 0u;
            pending_character_swap_steps = 4;
            return;
        }
        current_possess_target_ped = possess_target_ped;
        goto LABEL_73;
    }
    value_16 = value_1;
    if (value_1 == 13) {
        bodyguard_handle = (int128 *)get_bodyguard_handle(-1);
        text_2 = "No ped selected";
        if (bodyguard_handle) {
            bodyguard_handle_2 = bodyguard_handle;
            entity_3 = get_entity_from_handle(bodyguard_handle);
            if (entity_3 && entity_3 != entity) {
                if (AT(uint8, entity_3, 48) == 3 &&
                    (!game_global_pointer_2 || *(uint8 *)(game_global_pointer_2 + (AT(uint32, entity_3, 156) & 0x1FFFF)) <= 4u) &&
                    (uint32)can_take_over_ped(entity_3)) {
                    current_possess_target_ped = *bodyguard_handle_2;
                    value_1 = value_16;
                LABEL_73:
                    value_12 = value_14;
                    wide_3 = current_possess_target_ped;
                    goto LABEL_74;
                }
                goto LABEL_78;
            }
            if (entity_3)
            LABEL_78:
                text_2 = "This ped can't be possessed";
        }
        text_5 = (char *)text_2;
        goto LABEL_80;
    }
    vehicle_seat_occupant = 0;
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_2);
    model_hash_4 = model_hash;
    entity_5 = get_entity_from_handle(model_hash);
    entity_6 = get_entity_from_handle(&vector_2);
    game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
    amount_10 = (float)peds_int_2cb0c0;
    *(float *)&value_17 = (float)peds_int_2cb0c0;
    pointer_2 = pointer_1;
    setup_camera_aim_ray(buffer_1, pointer_1);
    value_15 = 0;
    if (game_global_pointer) {
        value_3 = 4096;
        if (AT(uint32, game_global_pointer, 12) < 0x1000u)
            value_3 = AT(uint32, game_global_pointer, 12);
        value_15 = value_3;
    }
    vector_1.m128_u64[0] = (uint32)value_17;
    value_4 = 0;
    value_5 = 0;
    vector_1.m128_f32[0] = *(float *)&value_17 * amount_10;
    amount_7 = 0.96600002;
    amount_1 = *(double *)vector_1.m128_u64;
    amount_5 = *(float *)&value_17 * amount_10;
    amount_8 = *(float *)&value_17 * amount_10;
    value_17 = 0;
    while (vehicle_seat_occupant != value_15) {
        amount_10 = *(float *)&amount_1;
        value_6 = value_4;
        ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
        ped_3 = ped_2;
        if (ped_2)
            value_7 = AT(uint64, ped_2, 32);
        else
            value_7 = 0;
        vector_1.m128_u64[0] = LOW32(amount_10);
        if (!value_7 || ped_2 == entity_5 || ped_2 == entity_6 || AT(uint8, ped_2, 48) != 3 ||
            game_global_pointer_2 && *(uint8 *)(game_global_pointer_2 + (AT(uint32, ped_2, 156) & 0x1FFFF)) > 4u) {
            *(uint64 *)&amount_1 = LOW32(amount_10);
            goto LABEL_36;
        }
        if (!(uint32)can_take_over_ped(ped_2))
            goto LABEL_59;
        if (is_entity_type_state_three(ped_3)) {
            for (i = 0;; ++i) {
                bodyguard_handle_3 = (uint64 *)get_bodyguard_handle(i);
                if (!bodyguard_handle_3)
                    break;
                if (*(uint128 *)bodyguard_handle_3 != 0 && get_entity_from_handle(bodyguard_handle_3) == ped_3)
                    goto LABEL_46;
            }
        LABEL_59:
            *(uint64 *)&amount_1 = LOW32(amount_10);
        LABEL_36:
            value_4 = value_6;
            goto LABEL_37;
        }
        if (AT(uint32, value_7, 612) != -156825994)
            goto LABEL_59;
    LABEL_46:
        get_entity_coords_2d(ped_3, &amount_3);
        vector_1 = (Vec128)LOW32(amount_3);
        vector_1.m128_f32[0] = amount_3 - *pointer_2;
        amount_2 = AT(float, ped_3, 120) - pointer_2[2];
        if ((float)((float)(amount_2 * amount_2) + (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                           (float)((float)(amount_4 - pointer_2[1]) * (float)(amount_4 - pointer_2[1])))) >=
            amount_5)
            goto LABEL_59;
        amount_9 = (float)(amount_2 * amount_2) + (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                          (float)((float)(amount_4 - pointer_2[1]) * (float)(amount_4 - pointer_2[1])));
        vector_1.m128_f32[0] = score_entity_in_view(buffer_1, ped_3);
        value_8 = LOW32(amount_9);
        value_4 = value_6;
        value_9 = v_cmpltss((Vec128)LOW32(amount_9), (Vec128)LOW32(amount_10)).m128_u8[0];
        if (amount_8 > amount_9)
            value_5 = ped_3;
        value_10 = v_cmpltss((Vec128)0x3F000000u, vector_1).m128_u8[0] & value_9;
        *(uint64 *)&amount_1 = LOW32(amount_9);
        value_11 = (value_10 & 1) == 0;
        if ((value_10 & 1) == 0)
            *(uint64 *)&amount_1 = LOW32(amount_10);
        ped_4 = value_17;
        if (!value_11)
            ped_4 = ped_3;
        value_17 = ped_4;
        if (vector_1.m128_f32[0] > amount_7) {
            amount_6 = vector_1.m128_f32[0];
            amount_10 = *(float *)&amount_1;
            get_entity_script_handle(ped_3, &wide_2);
            if (wide_2 != 0 && (uint32)is_entity_visible_native(&wide_2)) {
                amount_7 = amount_6;
                value_4 = ped_3;
            }
            *(uint64 *)&amount_1 = LOW32(amount_10);
            value_8 = LOW32(amount_9);
        }
        vector_1.m128_i32[1] = HIGH32(value_8);
        vector_1.m128_i32[0] = minf(*(float *)&value_8, amount_8);
        amount_8 = vector_1.m128_f32[0];
    LABEL_37:
        ++vehicle_seat_occupant;
    }
    value_1 = value_16;
    value_12 = value_14;
    value_13 = value_4;
    if (value_4 || (value_13 = value_17) != 0) {
    LABEL_65:
        text_3 = "nearest in the view's 60 deg";
        text_4 = "in view";
        if (!value_17)
            text_3 = "nearest";
        if (!value_4)
            text_4 = text_3;
        write_log_line("possess (req %d): %s", value_14, text_4, text_3, *(double *)vector_1.m128_u64, amount_1);
        get_entity_script_handle(value_13, &wide_3);
        model_hash_2 = model_hash_4;
    LABEL_74:
        entity_4 = get_entity_from_handle(&wide_3);
        if (!(uint32)can_take_over_ped(entity_4) ||
            (model_hash_3 = get_model_hash_by_handle(&wide_3), (uint32)is_model_allowed(model_hash_3))) {
            write_log_line("possess (req %d): ped %x not available", value_12, (uint32)wide_3);
            text_5 = "This ped can't be possessed";
        LABEL_80:
            text_6 = translate_text(text_5);
            show_refusal_message(text_6);
            return;
        }
        *(uint128 *)((char *)buffer_2 + 8) = wide_3;
        call_native_guarded(NATIVE_CHANGE_PLAYER_TO_PED, buffer_2, 6u, &vector_2);
        if ((LOW8(vector_2.m256_f32[0]) & 1) == 0) {
            write_log_line("possess (req %d): the game refused ped %x", value_12, (uint32)wide_3);
            text_5 = "The game refused the ped";
            goto LABEL_80;
        }
        write_log_line("possess %x (req %d)", (uint32)wide_3, value_12);
        if (value_1 == 2) {
            wide_1 = 0u;
        } else {
            if (possess_target_ped != 0) {
            LABEL_89:
                possess_original_ped = wide_3;
                play_ui_sound(3);
                return;
            }
            wide_1 = *model_hash_2;
        }
        possess_target_ped = wide_1;
        goto LABEL_89;
    }
    if (value_16 == 1 && value_5) {
        value_13 = value_5;
        goto LABEL_65;
    }
    text_7 = "in view";
    text_8 = "Nobody in view within";
    if (!value_5) {
        text_7 = "at all";
        text_8 = "Nobody within";
    }
    write_log_line("possess (req %d): nobody %s within %d m", value_14, text_7, peds_int_2cb0c0, *(double *)vector_1.m128_u64, amount_1);
    text_9 = translate_text(text_8);
    notify_formatted("%s %d m", text_9, peds_int_2cb0c0);
}

// Freezes or unfreezes an entity and sets its collision, restoring the old state.
int64 freeze_ped_without_collision(int64 *pointer_1, int arg_1) {
    int64 entity, value_1;
    int value_2;
    int value_3;

    entity = get_entity_from_handle(pointer_1);
    if (arg_1 != 0 && entity != 0) {
        value_1 = game_4113B0(AT(uint32, entity, 156));
        peds_int_2ee89c = (AT(uint8, entity, 49) >> 1) & 1;
        if (value_1)
            value_2 = (AT(uint8, value_1, 555) & 0x10) == 0;
        else
            value_2 = 1;
        peds_int_2ee8a0 = value_2;
        goto LABEL_8;
    }
    if (arg_1 | peds_int_2ee89c)
    LABEL_8:
        call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u, *pointer_1, pointer_1[1], arg_1 == 0, 0);
    value_3 = 0;
    if (!arg_1)
        value_3 = peds_int_2ee8a0;
    return call_native_with_arguments(NATIVE_SET_PED_GRAVITY, 3u, *pointer_1, pointer_1[1], value_3, 0);
}

// Freezes, hides collision and stops an entity, or undoes it.
int64 set_ped_parked_state(int128 *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 entity, entity_2, value_5;
    int value_2, value_4;
    bool value_3;
    Vec256 vector_1;
    int128 wide_1, wide_2;

    value_1 = arg_2;
    wide_1 = *pointer_1;
    *((uint64 *)&wide_2 + 1) = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)arg_2) {
        entity = get_entity_from_handle(pointer_1);
        if (entity)
            value_2 = (AT(uint8, entity, 49) >> 1) & 1;
        else
            value_2 = 1;
        peds_int_2eede0 = value_2;
        goto LABEL_8;
    }
    if (peds_int_2eede0)
    LABEL_8:
        set_entity_frozen_1642ec(pointer_1, value_1 ^ 1);
    *(uint64 *)&wide_2 = value_1;
    call_native_guarded(NATIVE_FREEZE_ENTITY_POSITION, &wide_1, 3u, &vector_1);
    entity_2 = get_entity_from_handle(pointer_1);
    value_3 = 1;
    if ((uint32)arg_1 != 0 && entity_2 != 0)
        value_3 = game_4113B0(AT(uint32, entity_2, 156)) != 0;
    value_4 = 0;
    if (!value_1)
        value_4 = int_2eee00;
    value_5 = NATIVE_SET_PED_GRAVITY;
    if (!value_3)
        value_5 = NATIVE_SET_ENTITY_HAS_GRAVITY;
    *(uint64 *)&wide_2 = value_4;
    if (!(uint32)arg_1)
        value_5 = NATIVE_SET_ENTITY_HAS_GRAVITY;
    call_native_guarded(value_5, &wide_1, 3u, &vector_1);
    wide_2 = 0u;
    return call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4u, &vector_1);
}

// Makes nearby peds react to the player peeing and may raise the wanted level.
char react_witnesses_to_peeing(int128 *pointer_1, int64 arg_1, float *pointer_2, uint32 arg_2) {
    int64 entity, entity_2, entity_3, entity_4, value_5, value_6, value_7, value_9, value_19, text, text_2, value_22, entity_5;
    int value_1, value_2, ped_relationship_group_hash, value_21, value_24;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    uint32 vehicle_seat_occupant, value_8, value_14, value_15, value_16, value_18, value_23;
    uint64 current_pee_witness_count, value_3, value_4, value_20;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    Vec128 vector_5;
    char value_10, value_13;
    bool value_11, is_any_ped_state_active_2, value_17;
    uint8 value_12;
    double atan2_approx_2;
    Vec256 vector_6;
    uint64 buffer_1[4];
    float *pointer_3;
    float buffer_2[3];
    float buffer_3[2];
    int128 *model_hash;

    value_23 = arg_2;
    pointer_3 = pointer_2;
    value_22 = arg_1;
    model_hash = pointer_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)buffer_1);
    entity = get_entity_from_handle(buffer_1);
    entity_2 = entity;
    value_1 = 3;
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    LOW32(wide_2) = 0x7FFFFFFF;
    DWORD1(wide_2) = 0x7FFFFFFF;
    DWORD2(wide_2) = 0x7FFFFFFF;
    HIGH32(wide_2) = 0x7FFFFFFF;
    vehicle_seat_occupant = 0;
    entity_5 = entity;
    wide_6 = wide_1;
    wide_5 = wide_2;
    while (vehicle_seat_occupant <= 0x257) {
        if (!value_1)
            break;
        if ((uint8)pee_witness_count > 0x17u)
            break;
        LOW32(entity) = has_free_task_slots();
        if (!(uint32)entity)
            break;
        entity = get_ped_by_pool_index(vehicle_seat_occupant);
        if (entity) {
            entity_3 = entity;
            if (entity == entity_2 || (LOW32(entity) = is_ped_a_free_target(entity, value_22, entity_2), (uint32)entity)) {
                value_24 = value_1;
                value_2 = AT(uint32, entity_3, 156);
                current_pee_witness_count = (uint8)pee_witness_count;
                value_3 = 0;
                do {
                    value_4 = value_3;
                    if ((uint8)pee_witness_count == value_3)
                        break;
                    ++value_3;
                } while (pee_action_frame_state[value_4 + 3] != value_2);
                text_2 = *(uint64 *)pointer_3;
                amount_6 = pointer_3[2] + 0.60000002;
                get_entity_coords_2d(entity_3, buffer_2);
                entity = 0;
                buffer_2[2] = AT(float, entity_3, 120) + 0.60000002;
                while (entity != 3) {
                    *(&amount_3 + entity) = buffer_2[entity] - *((float *)&text_2 + entity);
                    ++entity;
                }
                if (value_4 < current_pee_witness_count) {
                    entity_2 = entity_5;
                LABEL_32:
                    value_1 = value_24;
                    goto LABEL_33;
                }
                entity_2 = entity_5;
                vector_1 = (Vec128)LOW32(amount_4);
                wide_3 = LOW32(amount_5);
                vector_1.m128_f32[0] = (float)(amount_3 * amount_3) + (float)(amount_4 * amount_4);
                *(float *)&wide_3 = (float)(amount_5 * amount_5) + vector_1.m128_f32[0];
                if (*(float *)&wide_3 > 81.0)
                    goto LABEL_32;
                wide_12 = LOW32(amount_5);
                wide_10 = wide_3;
                wide_9 = LOW32(amount_4);
                amount_7 = amount_3;
                vector_7 = vector_1;
                get_entity_script_handle(entity_3, &wide_11);
                entity = get_ped_vehicle(&wide_11, &text);
                entity_4 = entity;
                amount_1 = AT(float, value_22, 84);
                amount_2 = AT(float, value_22, 80);
                vector_2 = vector_7;
                vector_2.m128_f32[1] = (float)(amount_2 * amount_2) + (float)(amount_1 * amount_1);
                vector_3 = v_sqrtps(vector_2);
                vector_4 = v_cmpltps(vector_3, (Vec128)peds_block_240bb0);
                vector_5 = (Vec128)v_shufps(vector_4, vector_4, 80);
                if (!v_testpdz(vector_5, vector_5) || (entity = entity != 0, vector_3.m128_f32[0] > peds_data_242a08[entity]) ||
                    AS_FLOAT(wide_12 & wide_5) > 1.8 ||
                    (LOW8(entity) = 1, value_5 = 1,
                     (float)((float)(amount_2 * amount_7) + (float)(amount_1 * *(float *)&wide_9)) <
                         (float)((float)(vector_3.m128_f32[0] * peds_data_244140[entity_4 != 0]) * vector_3.m128_f32[1]))) {
                    if (entity_4)
                        goto LABEL_32;
                    value_5 = 0;
                    if (*(float *)&wide_10 > 4.0) {
                        LOW32(entity) = cast_ray((int)&text_2, (int)buffer_2, 1, (int)model_hash, 0, 0);
                        value_5 = 0;
                        if ((uint32)entity)
                            goto LABEL_32;
                    }
                }
                *(uint64 *)&wide_12 = entity_4;
                vector_7.m128_i8[0] = entity_3 == entity_2;
                wide_4 = *model_hash;
                wide_7 = wide_11;
                wide_8 = wide_4;
                vector_6 = block_244d60;
                value_6 = value_5;
                ped_relationship_group_hash = call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &wide_11, 2, 0, 0, 0);
                value_7 = value_6;
                value_8 = (value_23 - 1640531535 * AT(uint32, entity_3, 156)) % 0x64;
                LOW8(entity) = ped_relationship_group_hash == -1533126372;
                value_9 = (uint8)(vector_7.m128_i8[0] | (ped_relationship_group_hash == 1862763509));
                if ((uint8)value_9) {
                    value_7 = 0;
                    value_8 = 99;
                }
                value_10 = entity & ((vector_7.m128_i8[0] | (ped_relationship_group_hash == 1862763509)) ^ 1);
                if (value_23 <= 0x257 && value_10 && !(uint32)value_7 && *(float *)&wide_10 < 30.25)
                    goto LABEL_32;
                value_11 = *(float *)&wide_10 < 30.25;
                if (!((uint8)value_9 | ((uint64)wide_12 != 0))) {
                    vector_7.m128_i32[0] = (uint8)(vector_7.m128_i8[0] | (ped_relationship_group_hash == 1862763509));
                    LOW32(wide_10) = value_8;
                    *(uint64 *)&wide_12 = value_7;
                    call_entity_task_native(&wide_11);
                    LOW32(value_7) = wide_12;
                    value_8 = wide_10;
                    LOW8(value_9) = vector_7.m128_i8[0];
                }
                value_12 = (value_7 | value_11) & value_10;
                if ((uint32)value_7) {
                    entity_2 = entity_5;
                    if (value_12) {
                        raise_wanted_to_minimum(model_hash, 2);
                        goto LABEL_47;
                    }
                    value_14 = value_8;
                    is_any_ped_state_active_2 = (uint32)is_any_ped_state_active(&wide_11, 9u, 0xAu) == 0;
                    value_15 = 35;
                    if (is_any_ped_state_active_2)
                        value_15 = 20;
                    if (value_14 < value_15) {
                    LABEL_47:
                        value_13 = 0;
                        call_native_no_result_buffer(NATIVE_TASK_COMBAT_PED, &wide_7, 8);
                    LABEL_56:
                        entity = (uint8)pee_witness_count;
                        pee_action_frame_state[(uint8)pee_witness_count + 3] = value_2;
                        value_21 = value_24;
                        pee_witness_count = entity + 1;
                        *((uint8 *)&pee_action_frame_state[28] + entity) = value_13;
                        value_1 = value_21 - 1;
                        goto LABEL_33;
                    }
                    call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, wide_11, *((int64 *)&wide_11 + 1), 1, 0);
                    value_19 = NATIVE_TASK_FLEE_PED;
                    value_20 = 0;
                    if (value_14 <= 0x36) {
                        *(uint64 *)&wide_8 = 4500;
                        value_19 = NATIVE_TASK_COWER;
                        *((uint64 *)&wide_8 + 1) = *(uint64 *)model_hash;
                        value_20 = *((uint64 *)model_hash + 1);
                    }
                    *(uint128 *)vector_6.m256_f32 = value_20;
                } else {
                    entity_2 = entity_5;
                    if (!(value_12 | (value_8 >= 0x23))) {
                        value_16 = value_8;
                        get_entity_coords_2d(entity_3, buffer_3);
                        value_17 = value_16 < 0x16;
                        value_18 = -1915984211;
                        if (value_17)
                            value_18 = -147496924;
                        vector_7.m128_f32[0] = buffer_3[0];
                        *(float *)&wide_10 = buffer_3[1];
                        LOW32(wide_12) = AT(uint32, entity_3, 120);
                        atan2_approx_2 =
                            AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE((uint64)LOW32(amount_7))), AS(vec_f4, AS_FLOAT(wide_9 ^ wide_6))));
                        create_explosion_at(&wide_11, value_18, vector_7.m128_f32[0], *(float *)&wide_10, *(float *)&wide_12,
                                            *(float *)&atan2_approx_2);
                        value_13 = 1;
                        goto LABEL_56;
                    }
                    if (value_12 | (value_8 >= 0x46)) {
                        if (value_12)
                            raise_wanted_to_minimum(model_hash, 1);
                        *(uint64 *)vector_6.m256_f32 = 5000;
                        *(uint128 *)&vector_6.m256_f32[2] = 0u;
                        value_13 = (value_12 | value_9) ^ 1;
                        call_native_no_result_buffer(NATIVE_TASK_TURN_PED_TO_FACE_ENTITY, &wide_7, 7);
                        goto LABEL_56;
                    }
                    value_19 = NATIVE_TASK_FLEE_PED;
                    *(uint128 *)vector_6.m256_f32 = 0u;
                }
                value_13 = 0;
                call_native_no_result_buffer(value_19, &wide_7, 6);
                goto LABEL_56;
            }
        }
    LABEL_33:
        ++vehicle_seat_occupant;
    }
    return entity;
}

// Undoes the flags and value set on a tracked entity and drops its record.
int64 restore_changed_entity_flags(int arg_1) {
    int64 value_1, value_2, value_5, value_6, result, value_7;
    int value_3;
    char value_4;
    float amount_1;
    uint64 *physics_flags_pointer;

    value_1 = 24LL * arg_1;
    value_2 = AT(uint64, changed_ped_flag_list, value_1);
    value_3 = AT(uint32, value_2, 156);
    if (value_3 == *(uint32 *)(changed_ped_flag_list + value_1 + 8)) {
        value_4 = AT(uint8, value_2, 48);
        if (value_4 == *(uint8 *)(value_1 + changed_ped_flag_list + 12)) {
            if (value_4 == 3) {
                value_5 = game_4113B0(value_3);
                if ((uint32)is_valid_pointer(value_5))
                    AT(uint32, value_5, 552) &= ~0x10000000u;
            } else {
                physics_flags_pointer = (uint64 *)get_physics_flags_pointer(value_2);
                if (physics_flags_pointer)
                    *physics_flags_pointer &= ~0x40uLL;
                if (value_4 == 2)
                    value_6 = game_574910(value_3);
                else
                    value_6 = 0;
                if ((uint32)is_valid_pointer(value_6)) {
                    amount_1 = *(float *)(changed_ped_flag_list + value_1 + 16);
                    if (amount_1 > 0.0)
                        AT(float, value_6, 1080) = amount_1;
                }
            }
        }
    }
    result = changed_ped_flag_list;
    value_7 = --changed_ped_flag_count;
    value_7 *= 24;
    *(uint64 *)(changed_ped_flag_list + value_1 + 16) = *(uint64 *)(changed_ped_flag_list + value_7 + 16);
    AT(uint128, result, value_1) = AT(uint128, result, value_7);
    return result;
}

// Sets flags on an entity and records them for later restore.
void set_tracked_entity_flags(int64 ped) {
    int value_1, value_5, current_changed_ped_flag_count;
    char value_2;
    int64 i, value_3, value_4, current_changed_ped_flag_list, value_6;
    uint64 *physics_flags_pointer;

    if (changed_ped_flag_count <= 95) {
        value_1 = AT(uint32, ped, 156);
        value_2 = AT(uint8, ped, 48);
        for (i = 0; 24LL * (changed_ped_flag_count & (uint32) ~(changed_ped_flag_count >> 31)) != i; i += 24) {
            if (AT(uint64, changed_ped_flag_list, i) == ped && *(uint32 *)(changed_ped_flag_list + i + 8) == value_1)
                return;
        }
        if (value_2 == 3) {
            value_3 = game_4113B0(value_1);
            if ((uint32)is_valid_pointer(value_3) && (AT(uint8, value_3, 533) & 0x10) == 0 && (AT(uint8, value_3, 555) & 0x10) == 0) {
                AT(uint32, value_3, 552) |= 0x10000000u;
                goto LABEL_19;
            }
        } else {
            physics_flags_pointer = (uint64 *)get_physics_flags_pointer(ped);
            if (physics_flags_pointer && (*(uint8 *)physics_flags_pointer & 0x40) == 0) {
                *physics_flags_pointer |= 0x40uLL;
                if (value_2 == 2)
                    value_4 = game_574910(value_1);
                else
                    value_4 = 0;
                if ((uint32)is_valid_pointer(value_4)) {
                    value_5 = AT(uint32, value_4, 1080);
                    AT(uint32, value_4, 1080) = 0;
                LABEL_20:
                    current_changed_ped_flag_count = changed_ped_flag_count;
                    current_changed_ped_flag_list = changed_ped_flag_list;
                    value_6 = 24LL * changed_ped_flag_count;
                    AT(uint64, changed_ped_flag_list, value_6) = ped;
                    *(uint32 *)(current_changed_ped_flag_list + value_6 + 8) = value_1;
                    *(uint8 *)(current_changed_ped_flag_list + value_6 + 12) = value_2;
                    *(uint32 *)(current_changed_ped_flag_list + value_6 + 16) = value_5;
                    *(uint32 *)(current_changed_ped_flag_list + value_6 + 20) = 0;
                    changed_ped_flag_count = current_changed_ped_flag_count + 1;
                    return;
                }
            LABEL_19:
                value_5 = 0;
                goto LABEL_20;
            }
        }
    }
}

// Probably: calls two natives on a ped with a given value.
int64 clear_and_set_ped_reaction(int128 *pointer_1, uint32 arg_1, uint32 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4;
    uint8 buffer_1[64];

    wide_1 = *pointer_1;
    wide_2 = 1u;
    wide_3 = 0u;
    wide_4 = 0u;
    call_native_guarded(NATIVE_SET_ALLOW_ANY_WEAPON_DROP, &wide_1, 3u, buffer_1);
    wide_2 = arg_1;
    *(uint64 *)&wide_3 = 0;
    *((uint64 *)&wide_3 + 1) = arg_2;
    wide_4 = 1u;
    return call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, &wide_1, 8u, buffer_1);
}

// Probably: casts a ray and gives a task toward the hit point, warning when the task pool is full.
int64 task_ped_to_aimed_point(int128 *pointer_1, uint128 *pointer_2, int64 model_hash) {
    int128 wide_1;
    int64 i, value_1, result, value_3, value_4, value_5, value_6;
    int value_2, ground_height, value_7;
    float amount_1;
    uint8 *text;
    char buffer_1[32];
    uint128 buffer_2[2];

    wide_1 = *pointer_1;
    buffer_2[1] = *pointer_2;
    buffer_2[0] = wide_1;
    for (i = 32; i != 72; i += 8)
        *(uint64 *)((char *)buffer_2 + i) = 0;
    if ((uint32)peds_int_2f4ca8 <= 2)
        value_1 = peds_int_2f4ca8;
    else
        value_1 = 0;
    value_2 = peds_data_27d6f5[value_1];
    if (has_free_task_slots()) {
        amount_1 = (float)value_2;
        if ((uint32)get_waypoint_position(&value_6)) {
            ground_height = get_ground_height_at(&value_7, AS_DOUBLE((uint64)(uint32)value_6), AS_DOUBLE((uint64)HIGH32(value_6)), 1500.0);
            byte_2f4cb3 = ground_height == 2;
            if (ground_height != 2)
                value_7 = AT(uint32, model_hash, 8);
            task_ped_to_coords(pointer_1, pointer_2, &value_6, peds_data_27d6f8[value_1], amount_1, 10.0);
            is_ped_sent_to_point = 1;
            result = (uint32)menu_frame_counter;
            ped_task_result_flag = 0;
            ped_task_started_at = menu_frame_counter;
        } else {
            value_3 = LOW32(amount_1);
            value_4 = peds_data_27d6f8[value_1];
            value_5 = 0;
            result = call_native_with_result(NATIVE_TASK_VEHICLE_DRIVE_WANDER, buffer_2, 7, buffer_1);
            is_ped_sent_to_point = 0;
        }
    } else {
        text = translate_text("Game task pool is full");
        return show_refusal_message(text);
    }
    return result;
}

// Probably: issues a 14-argument task native with a position and fixed blend values.
int64 give_ped_position_task(int128 *pointer_1, uint128 *pointer_2) {
    int128 wide_1;
    int64 i;
    char buffer_1[32];
    uint128 buffer_2[3];
    Vec256 buffer_3[2];

    wide_1 = *pointer_1;
    buffer_2[1] = *pointer_2;
    buffer_2[0] = wide_1;
    for (i = 32; i != 112; i += 8)
        *(uint64 *)((char *)buffer_2 + i) = 0;
    buffer_2[2] = 0xBFC000003F800000LL;
    buffer_3[0] = peds_block_245160;
    return call_native_with_result(NATIVE_TASK_FOLLOW_TO_OFFSET_OF_ENTITY, buffer_2, 14, buffer_1);
}

// ============================================================================
//  Ped Values
// ============================================================================

// Returns the index of a ped in the selected ped list.
int64 find_marked_ped_index(int64 entity) {
    int64 result, i;
    uint32 *pointer_1;

    result = -1;
    if (entity) {
        pointer_1 = (uint32 *)(tracked_prop_list + 8272);
        for (i = 0; (tracked_prop_count & ~(tracked_prop_count >> 31)) != i; ++i) {
            if (*pointer_1 == AT(uint32, entity, 156))
                return (uint32)i;
            pointer_1 += 18;
        }
    }
    return result;
}

// Collects a ped's health related structures.
int64 get_ped_health_objects(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, value_3;

    AT(uint64, arg_1, 32) = 0;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    value_1 = game_11A4EB0(arg_2, 0.0);
    value_2 = game_9F3320(arg_2);
    if ((uint32)is_valid_pointer(value_2))
        value_3 = AT(uint64, value_2, 32);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_1)) {
        *(uint64 *)arg_1 = value_1;
        AT(uint64, arg_1, 16) = AT(uint64, value_1, 16);
        AT(uint64, arg_1, 24) = AT(uint64, value_1, 24);
    }
    if ((uint32)is_valid_pointer(value_3)) {
        AT(uint64, arg_1, 8) = value_3;
        AT(uint32, arg_1, 32) = AT(uint32, value_3, 180);
    }
    return arg_1;
}

// Returns whether and what kind of story character a ped is.
int64 get_story_character_kind(int64 ped) {
    uint32 value_1, value_3;
    int64 value_2, i;
    int value_4;

    value_1 = 0;
    if (ped) {
        if ((uint32)is_ped_spawned_by_menu(ped))
            return 4;
        value_2 = game_73A3C0(AT(uint32, ped, 156));
    } else {
        value_2 = 0;
    }
    if ((uint32)is_valid_pointer(value_2)) {
        for (i = 0; i != 3; ++i) {
            value_3 = data_27c9f0[i];
            value_4 = *(uint32 *)(value_2 + 4LL * (value_3 >> 5) + 5576);
            if (!_bittest(&value_4, value_3))
                return 0;
        }
        return 2 - (uint32)(AT(uint8, value_2, 5576) >= 0);
    }
    return value_1;
}

// Probably: reads one value from a ped's sub-object.
int64 get_ped_weapon_value(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    if (arg_1)
        value_2 = game_1A42400(arg_1);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        return AT(uint32, value_2, 40);
    return value_1;
}

// Returns 'M' or 'F' for a human ped model by a flag bit, else zero.
int64 get_ped_gender_letter(int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    if ((AT(uint8, arg_1, 153) & 7) == 6 && AT(uint32, arg_1, 612) == -156825994 && !(uint32)is_model_allowed(AT(uint64, arg_1, 96))) {
        value_1 = 77;
        if ((AT(uint8, arg_1, 660) & 4) == 0)
            return 70;
    }
    return value_1;
}

// Returns why a ped must be left alone, or zero.
int64 get_ped_exclusion_reason(int64 ped) {
    uint32 value_1;

    value_1 = AT(uint32, ped, 156);
    if (!(uint32)is_valid_pointer(AT(uint64, ped, 56)))
        return 1;
    if (game_897140(value_1))
        return 3 * (uint32)(game_422430(value_1) == 0);
    return 2;
}

// Returns a code for why a ped is protected: owned, mission or dead.
int64 get_ped_protection_reason(int64 ped, int arg_1) {
    int64 game_global_pointer, game_global_pointer_2;
    int value_1;
    int is_entity_type_state_three_2;
    uint32 value_2;

    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    if (AT(uint8, ped, 48) != 3)
        return 1;
    value_1 = AT(uint32, ped, 156);
    game_global_pointer_2 = game_global_pointer;
    is_entity_type_state_three_2 = is_entity_type_state_three(ped);
    value_2 = 2;
    if ((arg_1 || !is_entity_type_state_three_2) && !(uint32)is_entity_owned_by_online(ped)) {
        if (!game_global_pointer_2 || (uint8)(*(uint8 *)(game_global_pointer_2 + (value_1 & 0x1FFFF)) - 5) >= 2u)
            return 4 * (uint32)((uint32)is_ped_safe_to_use(ped) == 0);
        return 3;
    }
    return value_2;
}

// Builds a ped's name from catalog, model hash or a default, with gender tag.
uint8 *build_ped_display_name(uint8 *text, int arg_1, uint64 *bodyguard_slot) {
    int64 entity, value_1;
    uint64 value_2, value_3;
    int i, ped_gender_letter;
    uint8 *text_2;
    uint8 *append_string_2;
    uint8 *append_string_3;
    char *catalog_entry_name;

    if ((uint32)(arg_1 - 2493) >= 0xFFFFF644 || bodyguard_slot == 0 || (entity = get_entity_from_handle(bodyguard_slot)) == 0)
        value_1 = 0;
    else
        value_1 = AT(uint64, entity, 32);
    if ((uint32)is_valid_pointer(value_1) && (value_2 = AT(uint64, value_1, 96)) != 0) {
        text_2 = translate_text("Ped ");
        append_string_2 = append_string(text, text_2);
        append_string_3 = append_string(append_string_2, "0x");
        for (i = 60; i >= 0; i -= 4) {
            value_3 = value_2 >> i;
            *append_string_3++ = a0123456789abcd_1[value_3 & 0xF];
        }
        *append_string_3 = 0;
        ped_gender_letter = get_ped_gender_letter(value_1);
        return (uint8 *)append_gender_tag(text, ped_gender_letter);
    } else {
        if ((uint32)(arg_1 - 2493) >= 0xFFFFF644)
            catalog_entry_name = get_catalog_entry_name(arg_1 - 1);
        else
            catalog_entry_name = translate_text("Ped");
        return append_string(text, catalog_entry_name);
    }
}

// Returns the gender letter of the ped behind a handle.
int64 get_entity_ped_gender(int64 bodyguard_slot) {
    int64 entity, value_1;

    if (bodyguard_slot && (entity = get_entity_from_handle((uint64 *)bodyguard_slot)) != 0)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        return get_ped_gender_letter(value_1);
    else
        return 0;
}

// Finds a handle in the list of entities with saved ped flags.
int64 find_saved_flags_index(uint64 *job_entity) {
    int64 value_1, result;
    uint64 *pointer_1;

    value_1 = 0;
    pointer_1 = (uint64 *)(saved_ped_flag_list + 8);
    result = -1;
    while ((saved_ped_flag_count & ~(saved_ped_flag_count >> 31)) != value_1) {
        if (*(pointer_1 - 1) == *job_entity && *pointer_1 == job_entity[1])
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 3;
    }
    return result;
}

// Returns the vehicle of a ped other than the player, else the input.
int64 get_ped_vehicle_entity(int64 ped) {
    int64 result;

    result = read_game_global_pointer(GAME_E0DBCB0);
    if (ped && ped != result && AT(uint8, ped, 48) == 3)
        return remove_entity_from_world(ped);
    return result;
}

// Reads one bit of a ped's flag array.
int64 get_ped_config_flag(int64 arg_1, uint32 arg_2) {
    int64 value_1;

    value_1 = game_73A3C0(AT(uint32, arg_1, 156));
    if ((uint32)is_valid_pointer(value_1))
        return (*(uint32 *)(value_1 + 4LL * (arg_2 >> 5) + 5576) >> arg_2) & 1;
    else
        return 0;
}

// Returns a value and type code from a ped's current intelligence object.
int64 get_ped_task_info_value(int64 arg_1, int *pointer_1) {
    int64 value_1, value_3, value_4, value_5;
    uint32 value_2;
    int value_6, value_7;

    value_1 = game_7D79C0(AT(uint32, arg_1, 156));
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 16);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        value_4 = *(uint64 *)value_3;
        value_5 = 180;
        if (*(uint64 *)value_3 == GAME_A4F5F68) {
            value_7 = 4;
        } else {
            if (value_4 == GAME_A4F6EB8) {
                value_6 = 4;
                value_5 = 184;
            LABEL_12:
                *pointer_1 = value_6;
                game_401050(GAME_EAB6F10);
                value_2 = game_41A5490((*(uint64 *)GAME_C96BE08), (*(uint64 *)GAME_C96BE10), value_5 + value_3);
            LABEL_13:
                game_401000(GAME_EAB6F10);
                return value_2;
            }
            if (value_4 != GAME_A6DF878) {
                *pointer_1 = 8 * (value_4 == GAME_A4F5CE8);
                game_401050(GAME_EAB6F10);
                value_2 = 0;
                if (*pointer_1 == 8)
                    value_2 = AT(uint32, value_3, 236);
                goto LABEL_13;
            }
            value_7 = 1;
        }
        value_6 = value_7;
        goto LABEL_12;
    }
    return value_2;
}

// Probably: returns a validated pointer from a component of a type 4 object.
int64 get_ped_task_data(int64 arg_1) {
    int64 entity_component_checked, value_1, value_2;
    int is_valid;

    if (arg_1 && AT(uint8, arg_1, 48) == 4 && (entity_component_checked = get_entity_component_checked(GAME_CODE_7975A0, arg_1)) != 0)
        value_1 = AT(uint64, entity_component_checked, 7944);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Probably: reads one of two values from a ped component.
int64 get_ped_component_value(int64 arg_1, int arg_2) {
    int64 entity_component_checked, value_2;
    uint32 value_1;

    entity_component_checked = get_entity_component_checked(GAME_CODE_411500, arg_1);
    value_1 = 0;
    if (entity_component_checked)
        value_2 = AT(uint64, entity_component_checked, 7856);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        return *(uint32 *)(value_2 + 4LL * (arg_2 == 0) + 180);
    return value_1;
}

// Returns a ped's validated component 12.
int64 get_ped_motion_component_13bc89(int64 entity) {
    int64 entity_extension, value_1;
    int is_valid;

    if ((uint32)is_entity_vehicle(entity))
        entity_extension = get_entity_extension(entity, 0xCu);
    else
        entity_extension = 0;
    is_valid = is_valid_pointer(entity_extension);
    value_1 = 0;
    if (is_valid)
        return entity_extension;
    return value_1;
}

// Returns bit 2 of a flag byte in a ped's component 18.
int64 get_ped_component_flag(int64 entity) {
    uint32 value_1;
    int64 entity_extension;

    value_1 = 0;
    if ((uint32)is_entity_vehicle(entity))
        entity_extension = get_entity_extension(entity, 0x12u);
    else
        entity_extension = 0;
    if ((uint32)is_valid_pointer(entity_extension))
        return (AT(uint8, entity_extension, 16) >> 2) & 1;
    return value_1;
}

// Probably: fetches an entry by hash from data attached to the ped model.
int64 get_ped_data_entry(int64 arg_1, int arg_2) {
    int64 value_1, value_2, result, value_3;
    int is_valid;

    if (!(uint32)is_valid_pointer(arg_1))
        return 0;
    value_1 = game_411360(AT(uint32, arg_1, 156));
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 1640);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_3 = game_20684D0(value_2, arg_2);
    else
        value_3 = 0;
    is_valid = is_valid_pointer(value_3);
    result = 0;
    if (is_valid)
        return value_3;
    return result;
}

// Returns the game data fetched for an entity's model, or zero.
int64 get_ped_movement_data(int64 arg_1) {
    if (arg_1)
        return game_411500(AT(uint32, arg_1, 156));
    else
        return 0;
}

// Probably: reads one bit from data of the ped model's active entry.
int64 get_ped_weapon_state_flag(int64 arg_1) {
    int64 value_1, result, value_2, value_3, value_4, value_5;

    value_1 = game_8D3E50(AT(uint32, arg_1, 156));
    result = 0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 48);
        if (value_2) {
            value_3 = 0;
            result = 0;
            while (value_3 != 6) {
                value_4 = *(uint8 *)(value_2 + 6LL * (*(uint64 *)GAME_C54EF60) + 24 + value_3++);
                if (value_4 != 30) {
                    value_5 = *(uint64 *)(value_2 + 8 * value_4 + 160);
                    if (value_5)
                        return (AT(uint32, value_5, 1452) >> 1) & 1;
                    return result;
                }
            }
        }
    }
    return result;
}

// Probably: returns a byte from data of the entity's model, or -1.
int64 get_ped_model_type_byte(int64 arg_1) {
    int64 value_1, result;
    int is_valid;

    value_1 = game_9B45F0(AT(uint32, arg_1, 156));
    is_valid = is_valid_pointer(value_1);
    result = -1;
    if (is_valid) {
        if (AT(int, value_1, 24) > 0)
            return AT(uint8, value_1, 20);
    }
    return result;
}

// Returns bit 5 of a flag in the ped model data.
int64 get_ped_model_flag_five(int64 arg_1) {
    int64 value_1;

    value_1 = game_411560(AT(uint32, arg_1, 156));
    if (value_1)
        return (AT(uint8, value_1, 16) >> 5) & 1;
    else
        return 0;
}

// Probably: returns the current 20 byte record of an array on the object.
int64 get_ped_current_record(int64 arg_1) {
    int64 value_1, value_2;

    if ((AT(uint8, arg_1, 4539) & 2) == 0)
        return 0;
    value_1 = AT(uint64, arg_1, 808);
    value_2 = AT(uint32, arg_1, 824);
    if ((uint32)is_valid_pointer(value_1) && (uint32)value_2 < AT(uint16, arg_1, 816))
        return value_1 + 20 * value_2 + 12;
    else
        return 0;
}

// Probably: returns a sub-object of a ped component when its flag is set.
int64 get_ped_motion_object(int64 entity) {
    int64 ped_component;

    ped_component = get_ped_component(GAME_CODE_417710, entity);
    if (ped_component && AT(uint8, ped_component, 332))
        return read_pointer_safely(ped_component + 16);
    else
        return 0;
}

// Probably: reads a value at offset 196 of a ped component.
int64 get_ped_component_value_1a491f(int64 arg_1) {
    int64 ped_component;

    ped_component = get_ped_component(GAME_AC6080, arg_1);
    if (ped_component)
        return AT(uint32, ped_component, 196);
    else
        return 0;
}

// Returns an id from the ped's most recent wound entry.
int64 get_ped_latest_wound_id(int64 entity) {
    int64 vehicle_type_data, vehicle_part_definition;
    uint32 value_1;
    int value_2;

    vehicle_type_data = get_vehicle_type_data(entity);
    value_1 = 0;
    if (vehicle_type_data) {
        value_2 = AT(uint32, vehicle_type_data, 5140);
        if (value_2) {
            vehicle_part_definition = get_vehicle_part_definition(vehicle_type_data, value_2 - 1);
            if (vehicle_part_definition)
                return AT(uint32, vehicle_part_definition, 96);
        }
    }
    return value_1;
}

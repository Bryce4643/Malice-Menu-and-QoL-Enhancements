// ============================================================================
//  Outfits
//  Changing the player model and dressing peds: previews, applying, copying
//  and removing clothing.
//
//  In this file:
//    Model Changing                               26
//    Applying Outfits                             12
//    Outfit Bases                                 10
//    Copying Looks                                14
//    Removing And Conflicts                       6
//    Item Lookup                                  35
//    Names And Labels                             19
// ============================================================================

#include "functions.h"

// ============================================================================
//  Model Changing
// ============================================================================

// Releases the pending model request and clears the change state.
int64 cancel_model_change(void) {
    int64 result;

    delete_old_player_ped();
    if ((uint64)preloaded_model_request)
        game_2EEE7D0(&preloaded_model_request);
    release_script_resource(&new_model_request);
    preloaded_model_request = 0u;
    model_change_target_hash = 0;
    requested_model_hash = 0;
    model_change_result = 0;
    model_change_stage = 0;
    model_change_wait_state = 0;
    return result;
}

// Releases one of the three preloaded model slots.
int64 drop_preloaded_model(int arg_1) {
    int64 value_1, result;
    char *text_1;

    value_1 = 40LL * arg_1;
    text_1 = (char *)&preloaded_model_list + value_1;
    if (*(uint64 *)((char *)&preloaded_model_list + value_1 + 16))
        game_2EEE7D0((char *)&preloaded_model_list + value_1 + 16);
    release_script_resource(text_1);
    *((uint128 *)text_1 + 1) = 0u;
    *((uint64 *)text_1 + 4) = 0;
    return result;
}

// Removes the former ped after a model change if nothing else uses it.
void delete_old_player_ped(void) {
    int64 game_global_pointer, game_global_pointer_2, entity, entity_2;

    if (old_player_ped_to_delete) {
        if ((game_blocking_state_flags & 1) == 0) {
            game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
            if (game_global_pointer) {
                game_global_pointer_2 = game_global_pointer;
                entity = get_entity_from_handle(&old_player_ped_handle);
                if (entity != game_global_pointer_2) {
                    entity_2 = entity;
                    if (entity == old_player_ped_to_delete && entity != get_entity_from_handle(&target_player_ped_handle) &&
                        entity_2 != get_entity_from_handle(&previous_player_ped_handle) &&
                        entity_2 != get_entity_from_handle(&new_player_ped_handle) &&
                        get_model_hash_by_handle(&old_player_ped_handle) == outfits_long_2d15b0) {
                        delete_entity_by_handle((int128 *)&old_player_ped_handle);
                    }
                }
                old_player_ped_to_delete = 0;
            }
        }
    }
}

extern Vec256 ymmword_2DE950;

// Releases the request held for the current preview.
int64 clear_preview_request(void) {
    int64 result;

    if (*(uint64 *)&ymmword_2DE950.m256_f32[4])
        result = game_2EEE7D0(&ymmword_2DE950.m256_f32[4]);
    if (*(uint64 *)&ymmword_2DE950.m256_f32[2])
        result = request_model_asset(*(int64 *)&ymmword_2DE950.m256_f32[2], 0);
    preview_request_serial_value = 0;
    *(uint128 *)ymmword_2DE950.m256_f32 = 0u;
    *(uint128 *)&ymmword_2DE950.m256_f32[4] = 0u;
    return result;
}

extern Vec256 ymmword_2DE950;

// Starts and hands over the loading for the highlighted preview.
int64 update_preview_request(void) {
    int64 current_preview_loading_item, result;
    uint64 current_preview_request;
    int128 current_preview_model_request;

    if (!(uint32)is_preview_still_wanted(preview_request) || *(uint64 *)ymmword_2DE950.m256_f32) {
        current_preview_request = preview_request;
    } else {
        current_preview_loading_item = preview_loading_item;
        current_preview_request = preview_request;
        if (preview_loading_item) {
            preview_loading_item = 0;
            *(uint64 *)ymmword_2DE950.m256_f32 = preview_request;
            *(uint64 *)&ymmword_2DE950.m256_f32[2] = current_preview_loading_item;
        } else if (HIGH32(preview_request) == 1 && (uint64)preview_model_request) {
            current_preview_model_request = preview_model_request;
            *(uint64 *)&preview_model_request = 0;
            *(uint64 *)ymmword_2DE950.m256_f32 = preview_request;
            *(uint128 *)&ymmword_2DE950.m256_f32[4] = current_preview_model_request;
            LOW32(preview_request_serial_value) = outfits_int_2d1524;
        }
    }
    if (HIGH32(current_preview_request) - 3 <= 1) {
        if ((uint64)preview_item_pair == current_preview_request)
            reset_preview_state();
        preview_request = 0;
    }
    take_over_next_preview();
    *(uint32 *)outfit_kit_count_pointer = 0;
    release_asset_request(&preview_model_request);
    result = release_asset_request(&preview_asset_request);
    if (preview_loading_item)
        result = request_model_asset(preview_loading_item, 0);
    preview_loading_item = 0;
    outfits_block_2d1528 = 1u;
    return result;
}

// Checks that the previewed item is still the highlighted one.
int64 is_preview_still_wanted(int64 arg_1) {
    int64 result;
    bool value_1;

    if (arg_1 && !integrity_block_frame && !game_blocking_state_flags && !(pending_character_swap_steps | (uint32)model_change_stage)) {
        if (!(uint32)take_button_press(16) && (uint32)(HIGH32(arg_1) - 3) >= 2) {
            if (HIGH32(arg_1)) {
                if (HIGH32(arg_1) == 1)
                    value_1 = soft_swap_stage == (uint32)arg_1;
                else
                    value_1 = selected_preview_item == arg_1;
                goto LABEL_16;
            }
            if (!dress_target_mode) {
                value_1 = arg_1 == outfit_apply_stage;
            LABEL_16:
                LOW8(result) = value_1;
                return (uint8)result;
            }
        }
        LOW8(result) = 0;
        return (uint8)result;
    }
    LOW8(result) = 0;
    return (uint8)result;
}

// Clears the preview request state.
int64 reset_preview_state(void) {
    int64 result;

    if (DWORD1(outfits_block_2d1528) && *((uint64 *)&preview_item_pair + 1) | previewed_item_key && menu_page_number == 19)
        preview_variant_setting = preview_variant_wanted;
    result = 0;
    previewed_item_key = 0;
    preview_item_pair = 0u;
    has_preview_variants = 0;
    outfits_int_2de9b4 = 0;
    if (preview_stage) {
        preview_stage = 0;
        ++game_native_call_count;
    }
    return result;
}

extern Vec256 ymmword_2DE950;
extern Vec256 ymmword_2D1560;
extern Vec256 ymmword_2D1540;

// Moves the waiting preview request into the active slot.
int64 take_over_next_preview(void) {
    int128 wide_1;
    int64 result;

    if (*(uint64 *)&ymmword_2D1540.m256_f32[2]) {
        if (!(uint32)is_preview_still_wanted(*(int64 *)ymmword_2D1540.m256_f32) || *(uint64 *)ymmword_2DE950.m256_f32) {
            if (*(uint64 *)&ymmword_2D1540.m256_f32[2])
                request_model_asset(*(int64 *)&ymmword_2D1540.m256_f32[2], 0);
        } else {
            wide_1 = *(uint128 *)ymmword_2D1540.m256_f32;
            *(uint64 *)&ymmword_2D1540.m256_f32[2] = 0;
            *(uint128 *)ymmword_2DE950.m256_f32 = wide_1;
        }
    }
    result = release_asset_request((int64)&ymmword_2D1540.m256_f32[4]);
    *(uint128 *)ymmword_2D1560.m256_f32 = 0u;
    *(uint128 *)&ymmword_2D1560.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2D1540.m256_f32 = 0u;
    *(uint128 *)&ymmword_2D1540.m256_f32[4] = 0u;
    return result;
}

extern Vec256 ymmword_2D1540;
extern Vec256 ymmword_2D1560;
extern Vec256 ymmword_2E1AD0;
extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2E1A70;
extern Vec256 ymmword_2E1A90;
extern Vec256 ymmword_2E1AB0;
extern Vec256 ymmword_2DE950;

// Runs model changes, outfit dressing and their previews each frame. Careful: this C does not know where the
// original gets edx, r8, r9 from; the ELF uses the exact code.
char update_model_and_outfit_changer(double amount_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_52, vector_55, vector_56, vector_57;
    int value_1, value_4, value_5, value_6, value_7, worn_items, value_19, value_30, value_31, protagonist_slot_choice, ped_head_values,
        value_51, value_53, ped_gender_letter;
    int current_outfit_change_busy_state, value_59, current_soft_swap_stage_2, value_60, outfit_target_ped, value_62, worn_items_2,
        value_63, value_66, wait, current_outfit_change_retry_count, protagonist_model_key, value_76, value_77;
    int value_78, value_79, value_83, item_category_hash, value_87, item_category_hash_2, value_88, ped_worn_items_5, value_91, value_94,
        item_category_hash_3, value_97, item_category_hash_4, current_item_index_built_version;
    int value_101, value_102, value_103, current_item_index_built_version_2, value_106, value_107, grouped_item_variants,
        grouped_item_variants_2, value_108, value_110, share_base_name, value_114, value_124, value_127;
    int value_129, compare_text_ignoring_case_2, value_132, i10, value_146, current_item_name_offsets_2, value_151, value_154,
        compare_text_ignoring_case_3, outfit_target_ped_2, value_159, worn_items_3, value_162, value_163;
    int item_category_hash_5, current_pending_character_choice_2, item_category_hash_6, current_pending_character_choice_3,
        item_slot_unless_special_2, value_179, item_category_hash_8, item_category_hash_9, item_category_hash_10, worn_items_4, value_190,
        value_192, value_197, item_category_hash_11;
    int value_205, value_208, value_209, value_211, value_215, value_220, current_item_name_offsets_4, i23, value_231,
        current_item_name_offsets_5, value_233, current_worn_item_buffer_7, value_241, value_243;
    int value_250, value_257, value_258, value_269, value_270, value_271, value_272, current_preview_variant_setting, value_282, value_286,
        value_287, value_291, current_pending_character_swap_steps, current_model_change_stage;
    int item_table_index, value_294, value_295, worn_items_6, current_item_name_offsets_6, item_2, value_306, value_308,
        game_global_pointer_10, current_model_change_wait_state, request_model_asset_2, can_take_over_ped_2, value_318, value_319;
    int item_category_hash_12, value_322, value_328, value_330, value_337, is_asset_loaded_2, model_hash_10, item_category_hash_13,
        item_category_hash_14, category_layer_value, value_352, request_model_asset_3, worn_items_7, value_359;
    int value_360, current_outfit_apply_stage_2, current_item_index_built_version_3, value_361, value_364, item_slot_unless_special_4;
    int64 value_2, value_3, value_310, value_349;
    int64 game_global_pointer, entity, pointer, pointer_2, j, value_8, value_9, value_10, keyed_record, value_11, value_12, value_13,
        value_14, value_15;
    int64 k, value_18, current_worn_item_buffer, value_20, m, value_22, value_26, value_28, pointer_8, pointer_9, i, value_36, value_38,
        value_42;
    int64 value_45, value_46, value_47, value_48, entity_2, entity_3, entity_4, value_50, game_global_pointer_2,
        current_preview_asset_request, value_57, entity_5, entity_6, check_worn_outfit_kits_3;
    int64 model_hash, value_64, n, value_65, game_global_pointer_3, value_68, value_70, value_72, model_hash_2, current_worn_items_before,
        mm, i3, entity_7, value_84;
    int64 value_89, value_90, current_worn_items_copy_count_2, value_99, ped_worn_items_6, value_100, i7, item_label_text, value_104,
        value_109, current_sorted_item_indices, value_111, value_112, value_113;
    int64 current_item_group_sizes, value_116, i9, value_118, value_119, value_120, value_121, value_122, value_125, value_128, value_130,
        value_133, current_brand_group_sizes, current_item_group_fill_counts;
    int64 current_brand_group_name_ids, current_item_group_start_offsets, current_category_item_order, value_135, value_137, value_138,
        value_139, current_item_group_sizes_2, current_item_group_start_offsets_2, current_category_item_order_2, value_140, value_141,
        value_142, value_143;
    int64 current_item_group_fill_counts_2, current_brand_group_start_offsets, current_brand_group_sizes_2, current_brand_group_name_ids_2,
        value_144, value_147, value_152, value_155, current_brand_group_sizes_3, current_brand_group_name_ids_3, value_157,
        current_item_name_offsets_3, value_158, value_161;
    int64 current_worn_item_buffer_3, i11, current_pending_name_request_count, i12, value_167, current_pending_character_choice, value_169,
        current_chosen_variant_value, value_171, value_172, value_173, value_178, value_181, value_183;
    int64 value_185, value_186, current_recent_item_list, current_recent_item_list_2, worn_items_5, value_189, value_191,
        current_worn_item_buffer_4, value_193, i17, current_wardrobe_source_data, value_200, current_item_info_records, i18;
    int64 value_201, i19, value_203, value_204, value_206, value_207, value_210, value_212, current_wardrobe_group_data, value_213,
        value_214, value_216, i21, value_222;
    int64 value_223, value_224, shop_item_label, current_wardrobe_group_data_2, current_wardrobe_group_data_3, current_item_info_records_2,
        value_235, current_wardrobe_name_table, text_16, value_237, i24, game_global_pointer_4, game_global_pointer_5, value_238;
    int64 value_239, value_240, value_244, i27, game_global_pointer_6, value_247, model_hash_3, value_248, game_global_pointer_7, value_249,
        value_253, value_254, value_255, value_256;
    int64 value_259, value_260, current_wardrobe_action_table, value_261, current_item_info_records_3, value_262, value_263, value_265,
        value_266, i28, i29, value_273, value_275, value_276;
    int64 value_277, value_279, current_wardrobe_action_table_2, i31, current_wardrobe_action_table_3, i32, value_280, i33, value_281,
        current_preview_variant_wanted, value_283, game_global_pointer_8, ped_3, value_289;
    int64 value_290, entity_8, value_292, current_pending_outfit_menu_action, model_hash_5, value_293, value_296, value_298, value_300,
        entity_9, model_hash_7, explosion, explosion_2, entity_10;
    int64 entity_11, value_312, value_313, value_314, current_old_player_ped_handle, value_315, value_316, value_317, value_320, i14,
        value_323, value_324, value_325, value_326;
    int64 current_local_player_slot_table, value_327, value_331, i15, value_332, value_336, entity_12, model_hash_9, game_global_pointer_12,
        i35, current_chosen_variant_value_2, value_340, current_chosen_variant_value_3, value_342;
    int64 value_343, value_345, value_350, current_queued_preview_item, value_354, highlighted_model, highlighted_model_2, value_356,
        value_357, value_358, current_chosen_variant_value_4, current_item_info_records_4, value_362, value_363;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float amount_16, tone_blend_weight, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, green_share, amount_24,
        amount_25, tone_blend_weight_2;
    bool value_16, value_29, value_32, value_34, value_35, value_40, value_41, value_49, value_52, value_69, value_71, value_75, value_81,
        value_85;
    bool value_92, value_95, value_98, value_168, value_176, value_184, value_187, value_195, value_199, value_299, value_307, model_hash_6,
        value_321, value_344;
    uint64 value_17, value_37, value_39, check_worn_outfit_kits_2, value_43, value_44, value_54, value_55, value_61, ped_worn_items_2, i4,
        i5, i6, ped_worn_items_4;
    uint64 ii, jj, kk, i8, current_worn_item_buffer_2, value_126, value_134, value_145, i13, value_174, value_175, value_182, nn, i1;
    uint64 i2, value_194, value_218, value_225, value_226, value_227, current_worn_item_buffer_6, value_228, value_230, value_232,
        value_234, value_236, i26, value_251;
    uint64 value_252, value_264, value_267, value_268, i30, value_274, value_284, i34, value_285, ped_2, protagonist_model_key_4, value_297,
        current_worn_item_buffer_8, i25;
    uint64 value_302, value_305, value_309, protagonist_model_key_5, game_global_pointer_11, model_hash_8, value_329, value_333, i16,
        value_334, value_335, check_worn_outfit_kits_5, value_339, value_341;
    uint64 value_346, value_347, value_355, value_365, current_worn_item_buffer_9;
    int128 wide_1, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int are_keys_equal_2, value_56, value_188, value_198, value_221, value_242, does_clothing_item_exist_2, are_model_components_ready_2;
    uint32 value_21, value_23, value_24, value_25, current_pending_preview_item, check_worn_outfit_kits_4, value_67, value_74, value_80,
        value_82, value_86, ped_worn_items_3, current_worn_items_copy_count, value_93;
    uint32 value_96, protagonist_model_key_2, value_131, value_160, value_164, value_166, current_outfit_apply_stage, value_177,
        item_category_hash_7, value_180, value_196, value_202, value_217, value_219;
    uint32 i20, value_245, value_246, value_278, vehicle_seat_occupant, value_288, protagonist_model_key_3, value_301, value_303, value_304,
        value_311, item_slot_unless_special_3, value_338, value_348;
    uint32 value_351;
    char value_27, value_33, value_58, value_73, value_165, value_170, value_229, value_353;
    uint128 wide_2;
    uint32 ped_worn_items;
    int value_105, item_slot_unless_special;
    int16 value_115, value_117, value_123, push_item_name_string_2, value_136, value_148, value_149, value_150, value_153, value_156;
    uint8 is_category_allowed_for_model_2;
    int32 ped_head_values_2;
    Vec256 vector_48, vector_49, vector_50, vector_51, vector_53, vector_54;
    int *current_random_outfit_second_option;
    float *pointer_1;
    int64 *pointer_3;
    int64 *pointer_4;
    int16 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    int64 *pointer_10;
    char *nested_ped_data;
    int *current_soft_swap_reload_stage;
    int *current_soft_swap_stage;
    char *text;
    uint32 *pointer_11;
    const char *text_2;
    char *text_3;
    uint8 *text_4;
    const char *text_5;
    uint128 *current_worn_items_after;
    char *text_6;
    const char *text_7;
    const char *text_8;
    uint32 *current_item_name_strings;
    uint32 *pointer_12;
    uint32 *current_item_name_offsets;
    uint32 *pointer_13;
    uint32 *pointer_14;
    char *text_1;
    char *text_9;
    char *text_10;
    uint32 *pointer_15;
    uint32 *item_list;
    uint32 *item_list_2;
    char *text_11;
    uint8 *text_12;
    void *pointer_16;
    char *text_13;
    uint8 *text_14;
    uint32 *pointer_17;
    uint32 *pointer_18;
    uint32 *pointer_19;
    uint32 *current_worn_item_buffer_5;
    uint32 *pointer_20;
    uint32 *pointer_21;
    uint32 *pointer_22;
    char *i22;
    uint8 *text_15;
    uint8 *utf8_string;
    char *item_category_name;
    uint8 *text_17;
    uint8 *utf8_string_2;
    char *text_18;
    uint8 *utf8_string_3;
    int *current_wardrobe_group_data_4;
    uint32 *model_hash_4;
    Vec256 *pointer_23;
    Vec256 *pointer_24;
    Vec256 *pointer_25;
    uint32 *item_property;
    uint32 *pointer_26;
    char *text_19;
    uint8 *text_20;
    uint128 *game_global_pointer_9;
    const char *text_21;
    char *text_22;
    uint32 *pointer_27;
    uint8 *text_23;
    char *text_24;
    uint8 *pointer_28;
    char *text_25;
    uint8 *text_26;
    const char *text_27;
    uint8 *text_28;
    uint32 *pointer_29;
    char *item_category_name_2;
    uint32 *current_item_name_offsets_7;
    uint8 *text_29;
    char buffer_1[12];
    Vec256 buffer_2[6];
    uint32 *pointer_30;
    uint32 *current_item_name_offsets_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_6 = 0;
    value_30 = 0;
    value_45 = 0;
    value_46 = 0;
    value_47 = 0;
    value_62 = 0;
    value_315 = 0;
    value_316 = 0;
    value_330 = 0;
    value_1 = 0;
    if (!integrity_block_frame) {
        value_2 = random_outfit_second_option != 0;
        value_1 = (outfit_capture_mode == 1 && value_2) + 1;
        if (!random_outfit_first_option)
            value_1 = 2 * value_2;
    }
    if (random_outfit_first_option && random_outfit_second_option) {
        current_random_outfit_second_option = &random_outfit_second_option;
        if (value_1 == 2)
            current_random_outfit_second_option = &random_outfit_first_option;
        *current_random_outfit_second_option = 0;
        ++game_native_call_count;
    }
    if (value_1 || outfit_capture_mode || int_2ceb7c) {
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        if (int_2ceb7c) {
            entity = get_entity_from_handle(&outfits_block_2e0fd0);
            if (int_2ceb7c) {
                if (entity == 0 || entity != game_global_pointer) {
                    pointer_8 = read_pointer_at_offset(entity, 0x28u);
                    pointer_9 = read_pointer_at_offset(pointer_8, 0x150u);
                    pointer_10 = outfits_long_2e0f20;
                    for (i = 0; i != 3; ++i) {
                        if (*pointer_10) {
                            nested_ped_data = find_nested_ped_data(pointer_9, i);
                            restore_saved_entry(nested_ped_data, value_30, pointer_10);
                            *pointer_10 = 0;
                        }
                        pointer_10 += 7;
                    }
                }
            }
        }
        LOW32(value_3) = 0;
        vector_2 = AS(Vec128, 0u);
        LOW32(current_worn_item_buffer_9) = value_1;
        memset(&vector_54, 0, 24);
        if (!value_1 || game_blocking_state_flags)
            goto LABEL_17;
        if ((int)get_protagonist_slot_choice(game_global_pointer) < 0) {
            vector_3 = AS(Vec128, 0u);
            value_4 = 0;
            vector_2 = AS(Vec128, 0u);
            goto LABEL_18;
        }
        vector_2 = AS(Vec128, 0u);
        if (preview_stage != 2) {
            if (preview_stage != 3) {
            LABEL_17:
                vector_3 = AS(Vec128, 0u);
                value_4 = 0;
            LABEL_18:
                vector_55 = vector_3;
                if (value_4 || outfits_long_2e0f20[0] || outfits_long_2e0f58 || (value_5 = 0, outfits_long_2e0f90)) {
                    vector_56 = vector_2;
                    pointer = read_pointer_at_offset(game_global_pointer, 0x28u);
                    pointer_2 = read_pointer_at_offset(pointer, 0x150u);
                    pointer_1 = &vector_50.m256_f32[2];
                    for (j = 0; j != 3; ++j) {
                        *((uint64 *)pointer_1 - 1) = find_nested_ped_data(pointer_2, j);
                        *(uint32 *)pointer_1 = value_6;
                        pointer_1 += 4;
                    }
                    LOW32(current_item_name_offsets_8) = value_4;
                    memset(buffer_2, 0, 24);
                    value_7 = 1;
                    vector_4.m128_i32[0] = 0x7FFFFFFF;
                    vector_4.m128_i32[1] = 0x7FFFFFFF;
                    vector_4.m128_i32[2] = 0x7FFFFFFF;
                    vector_4.m128_i32[3] = 0x7FFFFFFF;
                    vector_2 = vector_56;
                    value_8 = 0;
                    vector_57 = vector_4;
                    while (value_8 != 3) {
                        if (vector_54.m256_f32[value_8] != 0.0) {
                            value_9 = *(uint64 *)&vector_50.m256_f32[4 * value_8];
                            value_10 = LOW32(vector_50.m256_f32[4 * value_8 + 2]);
                            keyed_record =
                                find_keyed_record(value_9, LOW32(vector_50.m256_f32[4 * value_8 + 2]), &outfits_long_2e0f20[7 * value_8]);
                            *(uint64 *)&buffer_2[0].m256_f32[2 * value_8] = keyed_record;
                            if (keyed_record) {
                                vector_2 = vector_56;
                            } else {
                                amount_2 = 2.0;
                                vector_2 = vector_56;
                                value_11 = 32 * value_10;
                                value_12 = 0;
                                value_13 = 0;
                                while (value_11 != value_12) {
                                    value_14 = (uint32)value_12 & 0xFFFFFFE0;
                                    if (*(float *)(value_9 + value_14 + 4) == 0.0) {
                                        value_15 = value_9 + value_14;
                                        if (AT(float, value_15, 8) == 0.0) {
                                            LOW32(amount_3) = AT(uint32, value_15, 12) & vector_57.m128_i32[0];
                                            if (amount_3 <= 1.0) {
                                                amount_4 = AT(float, value_15, 16);
                                                if (amount_4 >= 0.0 && amount_4 <= 2.0) {
                                                    amount_5 = AT(float, value_15, 20);
                                                    if (amount_5 >= 0.0 && amount_5 <= 1.0) {
                                                        amount_6 = amount_3 * amount_5;
                                                        value_16 = amount_2 <= amount_6;
                                                        amount_2 = minf(amount_6, amount_2);
                                                        if (!value_16)
                                                            value_13 = value_15;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    value_12 += 32;
                                }
                                *(uint64 *)&buffer_2[0].m256_f32[2 * value_8] = value_13;
                                if (!value_13)
                                    value_7 = 0;
                            }
                        }
                        ++value_8;
                    }
                    value_17 = 0;
                    for (k = 0; k != 21; k += 7) {
                        pointer_3 = &outfits_long_2e0f20[k];
                        if (value_7 && (value_18 = *(uint64 *)&buffer_2[0].m256_f32[value_17]) != 0) {
                            if (!find_keyed_record(*(uint64 *)&vector_50.m256_f32[value_17 * 2],
                                                   LOW32(vector_50.m256_f32[value_17 * 2 + 2]), pointer_3)) {
                                outfits_long_2e0f20[k] = value_18;
                                *(uint128 *)&outfits_long_2e0f20[k + 1] = *(uint128 *)value_18;
                                outfits_long_2e0f20[k + 3] = AT(uint64, value_18, 16);
                            }
                            wide_1 = LOW32(vector_54.m256_f32[value_17 / 2]);
                            amount_7 = vector_54.m256_f32[value_17 / 2 + 3];
                            pointer_4 = &outfits_long_2e0f20[k + 4];
                            *(uint32 *)pointer_4 = 0;
                            *((uint32 *)pointer_4 + 1) = wide_1;
                            *((uint32 *)pointer_4 + 2) = 0;
                            *((float *)pointer_4 + 3) = amount_7;
                            pointer_4[2] = 0x3F8000003F800000LL;
                            are_keys_equal_2 = are_keys_equal(value_18, pointer_4);
                            vector_2 = vector_56;
                            if (!are_keys_equal_2) {
                                AT(uint64, value_18, 16) = outfits_long_2e0f20[k + 6];
                                *(uint128 *)value_18 = *(uint128 *)pointer_4;
                            }
                        } else if (*pointer_3) {
                            restore_saved_entry(*(uint64 *)&vector_50.m256_f32[value_17 * 2], LOW32(vector_50.m256_f32[value_17 * 2 + 2]),
                                                pointer_3);
                            vector_2 = vector_56;
                        }
                        value_17 += 2LL;
                    }
                    value_3 = (outfits_long_2e0f90 | outfits_long_2e0f20[0] | outfits_long_2e0f58) != 0;
                    if (value_7) {
                        value_5 = 0;
                        value_1 = current_worn_item_buffer_9;
                        int_2ceb7c = (outfits_long_2e0f90 | outfits_long_2e0f20[0] | outfits_long_2e0f58) != 0;
                        if ((uint32)current_item_name_offsets_8)
                            value_5 = 2 - ((v_cmpneqss((Vec128)0, (Vec128)vector_55.m128_u32[0]).m128_u8[0] |
                                            v_cmpneqss(vector_2, (Vec128)0).m128_u8[0]) &
                                               1 |
                                           (vector_54.m256_f32[2] != 0.0));
                        goto LABEL_91;
                    }
                    value_5 = -1;
                    value_1 = current_worn_item_buffer_9;
                }
                int_2ceb7c = value_3;
            LABEL_91:
                if (outfits_int_2e0fcc != value_5 || outfit_capture_mode != value_1) {
                    write_log_line("skin match %d status %d face %d torso %d legs %d", value_1, value_5,
                                   (int)(float)(10000.0 * vector_55.m128_f32[0]), (int)(float)(vector_2.m128_f32[0] * 10000.0),
                                   (int)(float)(10000.0 * vector_54.m256_f32[2]));
                    outfits_int_2e0fcc = value_5;
                    outfit_capture_mode = value_1;
                }
                goto LABEL_94;
            }
            vector_3 = AS(Vec128, 0u);
            value_4 = 0;
            if (has_preview_variants)
                goto LABEL_18;
        }
        get_entity_script_handle(game_global_pointer, buffer_2);
        worn_items = read_worn_items(buffer_2, worn_item_buffer);
        current_worn_item_buffer = worn_item_buffer;
        value_19 = -1000;
        memset(&vector_54, 0, 24);
        memset(&vector_50, 0, 24);
        value_20 = worn_items & (uint32) ~(worn_items >> 31);
        for (m = 0; m != value_20; ++m) {
            value_21 = *(uint32 *)(current_worn_item_buffer + 16 * m);
            if (*(uint32 *)(current_worn_item_buffer + 16 * m + 8) == 729783240) {
                value_22 = 0;
                pointer_5 = (int16 *)&outfits_data_26866e;
                while (value_22 != 131) {
                    ++pointer_5;
                    value_29 = value_21 == outfits_data_268460[value_22++];
                    if (value_29) {
                        value_19 = *pointer_5;
                        break;
                    }
                }
            } else if (*(uint32 *)(current_worn_item_buffer + 16 * m + 4) == 1155669136) {
                value_23 = 1700;
                value_24 = 0;
                do {
                    while (1) {
                        if (value_23 <= value_24) {
                            value_1 = current_worn_item_buffer_9;
                            goto LABEL_83;
                        }
                        value_25 = (value_23 - value_24) >> 1;
                        value_26 = value_25 + value_24;
                        if (outfits_data_268780[2 * value_26] < value_21)
                            break;
                        value_23 = value_25 + value_24;
                        if (outfits_data_268780[2 * value_26] == value_21)
                            goto LABEL_76;
                    }
                    value_24 += value_25 + 1;
                } while (outfits_data_268780[2 * value_26] != value_21);
            LABEL_76:
                pointer_6 = &outfits_data_268780[2 * value_26];
                value_27 = *((uint8 *)pointer_6 + 7);
                value_28 = value_27 == 4;
                if (value_27 == 5)
                    value_28 = 2;
                pointer_7 = *(uint32 **)&vector_50.m256_f32[2 * value_28];
                value_29 = pointer_7 != 0 && pointer_7 != pointer_6;
                value_1 = current_worn_item_buffer_9;
                if (pointer_7 == 0 || pointer_7 == pointer_6)
                    pointer_7 = pointer_6;
                *(uint64 *)&vector_50.m256_f32[2 * value_28] = pointer_7;
                if (value_29) {
                    value_4 = 0;
                    vector_2 = AS(Vec128, 0u);
                    goto LABEL_1132;
                }
            }
        LABEL_83:;
        }
        value_42 = *(uint64 *)&vector_50.m256_f32[4];
        vector_57.m128_i32[0] = value_19;
        vector_2 = AS(Vec128, 0u);
        LOW8(current_worn_item_buffer) = *(uint64 *)vector_50.m256_f32 != 0 && *(uint64 *)&vector_50.m256_f32[2] != 0;
        value_4 = 0;
        if (((uint8)current_worn_item_buffer & (*(uint64 *)&vector_50.m256_f32[4] != 0)) != 1 ||
            **(uint32 **)vector_50.m256_f32 == 340684515) {
        LABEL_1132:
            vector_3 = AS(Vec128, 0u);
        } else {
            vector_3 = AS(Vec128, 0u);
            if (**(uint32 **)vector_50.m256_f32 != 536499420) {
                if (value_1 == 1) {
                    value_43 = *(uint64 *)&vector_50.m256_f32[2];
                    value_44 = *(uint64 *)vector_50.m256_f32;
                    vector_3.m128_f32[0] =
                        AS(float, ((vec_f4 (*)())compute_skin_brightness_correction)(
                                      *(uint64 *)&vector_50.m256_f32[2], *(uint64 *)vector_50.m256_f32, *(uint64 *)vector_50.m256_f32,
                                      current_worn_item_buffer, outfits_data_268780, 0.0));
                    vector_56 = vector_3;
                    LOW32(vector_54.m256_f32[1]) = vector_3.m128_i32[0];
                    vector_3.m128_f32[0] = AS(float, ((vec_f4 (*)())compute_skin_brightness_correction)(
                                                         value_42, value_44, value_45, value_46, value_47, *(double *)vector_3.m128_u64));
                    vector_2 = vector_56;
                    vector_5 = vector_3;
                    LOW32(vector_54.m256_f32[2]) = vector_3.m128_i32[0];
                    vector_3 = AS(Vec128, 0u);
                    wide_2 = JOIN128(value_43, value_44);
                } else {
                    wide_2 = *(uint128 *)vector_50.m256_f32;
                    vector_3.m128_f32[0] =
                        AS(float, ((vec_f4 (*)())compute_skin_brightness_correction)(
                                      *(uint64 *)vector_50.m256_f32, *(uint64 *)&vector_50.m256_f32[2], *(uint64 *)vector_50.m256_f32,
                                      current_worn_item_buffer, outfits_data_268780, 0.0));
                    vector_2 = AS(Vec128, 0u);
                    vector_5 = AS(Vec128, 0u);
                    LOW32(vector_54.m256_f32[0]) = vector_3.m128_i32[0];
                }
                value_310 = (uint32)current_worn_item_buffer_9 == 1;
                vector_7 = (Vec128)LOW32(vector_54.m256_f32[value_310]);
                if (vector_7.m128_f32[0] == 0.0) {
                    value_1 = current_worn_item_buffer_9;
                    pointer_28 = (uint8 *)*((uint64 *)&wide_2 + 1);
                LABEL_1279:
                    *(uint64 *)&wide_6 = vector_3.m128_u64[0] & 0x7FFFFFFF7FFFFFFFLL;
                    vector_36.m128_u64[0] = vector_2.m128_u64[0] & 0x7FFFFFFF7FFFFFFFLL;
                    value_4 = 1;
                    if ((float)(AS_FLOAT(vector_2.m128_i32[0] & 0x7FFFFFFF) + AS_FLOAT(vector_3.m128_i32[0] & 0x7FFFFFFF)) > 0.0) {
                        vector_36.m128_u64[1] = vector_2.m128_u64[1] & 0x7FFFFFFF7FFFFFFFLL;
                        vector_52 = vector_36;
                        vector_56 = vector_2;
                        vector_55 = vector_3;
                        *((uint64 *)&wide_6 + 1) = vector_3.m128_u64[1] & 0x7FFFFFFF7FFFFFFFLL;
                        *(float *)&current_item_name_offsets_8 = vector_36.m128_f32[0] + *(float *)&wide_6;
                        wide_9 = wide_6;
                        LOW32(value_365) = get_green_share_of_color(pointer_28);
                        green_share = get_green_share_of_color((uint8 *)wide_2);
                        vector_2 = vector_56;
                        amount_24 = *(float *)&value_365 - green_share;
                        vector_37 = (Vec128)(uint32)value_365;
                        vector_37.m128_f32[0] = amount_24;
                        vector_38 = vector_37;
                        vector_38.m128_f32[0] = amount_24 * 6.0;
                        vector_39 = vector_56;
                        vector_39.m128_f32[0] = vector_56.m128_f32[0] - vector_55.m128_f32[0];
                        vector_40 = vector_38;
                        vector_40.m128_f32[0] = (float)(amount_24 * 6.0) * 0.30000001;
                        vector_41 = vector_39;
                        vector_41.m128_f32[0] = (float)(vector_56.m128_f32[0] - vector_55.m128_f32[0]) * (float)(amount_24 * 6.0);
                        vector_42 = v_blendvps(vector_38, vector_40, v_cmpltss(vector_41, (Vec128)0));
                        vector_43 = (Vec128)0x3DCCCCCDu;
                        vector_40.m128_i32[0] = -1110651699;
                        vector_40.m128_i32[1] = -1110651699;
                        vector_40.m128_i32[2] = -1110651699;
                        vector_40.m128_i32[3] = -1110651699;
                        vector_43.m128_i32[0] = minf(0.1, vector_42.m128_f32[0]);
                        vector_44 = v_blendvps(vector_43, vector_40, v_cmpltss(vector_42, (Vec128)0xBDCCCCCD));
                        amount_25 = *(float *)&current_item_name_offsets_8;
                        vector_54.m256_f32[3] = (float)(*(float *)&wide_9 / *(float *)&current_item_name_offsets_8) *
                                                AS_FLOAT(vector_44.m128_i32[0] ^ 0x80000000);
                        if (vector_56.m128_f32[0] > 0.0 && vector_44.m128_f32[0] > 0.0) {
                            value_328 = vector_57.m128_i32[0];
                            vector_57 = vector_44;
                            tone_blend_weight_2 = AS(Vec128, get_tone_blend_weight(value_328)).m128_f32[0];
                            vector_45 = (Vec128)0x3FC00000u;
                            amount_25 = *(float *)&current_item_name_offsets_8;
                            vector_2 = vector_56;
                            vector_45.m128_f32[0] = (float)(tone_blend_weight_2 * 1.5) + 1.0;
                            vector_46 = vector_45;
                            vector_46.m128_f32[0] = vector_45.m128_f32[0] * vector_57.m128_f32[0];
                            vector_47 = (Vec128)0x3E6147AEu;
                            vector_47.m128_i32[0] = minf(0.22, vector_46.m128_f32[0]);
                            vector_44.m128_i32[0] = v_andnps(v_cmpltss(vector_46, (Vec128)0), vector_47).m128_u32[0];
                        }
                        vector_54.m256_f32[5] = (float)(vector_52.m128_f32[0] / amount_25) * vector_44.m128_f32[0];
                        vector_54.m256_f32[4] = vector_54.m256_f32[5];
                        vector_3 = vector_55;
                    }
                    goto LABEL_1133;
                }
                pointer_28 = (uint8 *)*((uint64 *)&wide_2 + 1);
                if (vector_57.m128_i32[0] != -1000) {
                    vector_8 = vector_1;
                    vector_8.m128_f32[0] = (float)vector_57.m128_i32[0];
                    vector_9 = vector_8;
                    vector_9.m128_f32[0] = (float)vector_57.m128_i32[0] * 0.001;
                    vector_10 = (Vec128)0x3EFC0000u;
                    vector_11.m128_i32[0] = 1006632960;
                    vector_11.m128_i32[1] = 1006632960;
                    vector_11.m128_i32[2] = 1006632960;
                    vector_11.m128_i32[3] = 1006632960;
                    vector_12.m128_i32[0] = 1065353216;
                    vector_12.m128_i32[1] = 1065353216;
                    vector_12.m128_i32[2] = 1065353216;
                    vector_12.m128_i32[3] = 1065353216;
                    vector_13.m128_i32[0] = 1064346583;
                    vector_13.m128_i32[1] = 1064346583;
                    vector_13.m128_i32[2] = 1064346583;
                    vector_13.m128_i32[3] = 1064346583;
                    vector_14 = (Vec128)0x3EFC0000u;
                    vector_14.m128_i32[0] = minf(0.4921875, vector_9.m128_f32[0]);
                    vector_15 = v_blendvps(vector_14, vector_11, v_cmpltss(vector_9, (Vec128)0x3C000000u));
                    LOW32(amount_16) = v_blendvps(vector_13, vector_12, v_cmpltss(vector_15, (Vec128)0x3DA3D70Au)).m128_u32[0];
                    if (vector_15.m128_f32[0] > 0.079999998 && vector_15.m128_f32[0] < 0.34999999) {
                        vector_56 = vector_2;
                        vector_55 = vector_5;
                        *(float *)&current_item_name_offsets_8 = (float)vector_57.m128_i32[0] * 0.001;
                        vector_52 = vector_15;
                        LOW32(wide_9) = vector_7.m128_i32[0];
                        tone_blend_weight = AS(Vec128, get_tone_blend_weight(vector_57.m128_i32[0])).m128_f32[0];
                        vector_12.m128_i32[0] = 1065353216;
                        vector_12.m128_i32[1] = 1065353216;
                        vector_12.m128_i32[2] = 1065353216;
                        vector_12.m128_i32[3] = 1065353216;
                        vector_7 = (Vec128)(uint32)wide_9;
                        vector_15 = vector_52;
                        vector_11.m128_i32[0] = 1006632960;
                        vector_11.m128_i32[1] = 1006632960;
                        vector_11.m128_i32[2] = 1006632960;
                        vector_11.m128_i32[3] = 1006632960;
                        vector_10 = (Vec128)0x3EFC0000u;
                        vector_9.m128_i32[0] = (int)current_item_name_offsets_8;
                        vector_5.m128_i32[0] = vector_55.m128_i32[0];
                        vector_2.m128_i32[0] = vector_56.m128_i32[0];
                        pointer_28 = (uint8 *)*((uint64 *)&wide_2 + 1);
                        amount_16 = (float)(tone_blend_weight * -0.07) + 0.86000001;
                    }
                    LOW32(wide_4) = 0x80000000;
                    DWORD1(wide_4) = 0x80000000;
                    DWORD2(wide_4) = 0x80000000;
                    HIGH32(wide_4) = 0x80000000;
                    vector_16 = vector_15;
                    vector_16.m128_f32[0] = vector_15.m128_f32[0] + -0.0078125;
                    vector_17 = vector_7;
                    vector_17.m128_f32[0] = vector_7.m128_f32[0] * amount_16;
                    vector_18 = vector_10;
                    vector_18.m128_f32[0] = vector_10.m128_f32[0] - vector_15.m128_f32[0];
                    value_313 = 0;
                    vector_19 = v_blendvps(vector_16, vector_18, v_cmpltss((Vec128)(*(uint128 *)&vector_17 ^ wide_4), vector_17));
                    LOW32(wide_5) = 0x7FFFFFFF;
                    DWORD1(wide_5) = 0x7FFFFFFF;
                    DWORD2(wide_5) = 0x7FFFFFFF;
                    HIGH32(wide_5) = 0x7FFFFFFF;
                    vector_20 = vector_19;
                    vector_20.m128_f32[0] = vector_19.m128_f32[0] / AS_FLOAT(vector_17.m128_i32[0] & 0x7FFFFFFF);
                    vector_21 = v_blendvps(vector_12, vector_20, v_cmpltss(vector_19, (Vec128)(*(uint128 *)&vector_17 & wide_5)));
                    vector_21.m128_f32[0] = 1.0 - (float)((float)((float)(vector_21.m128_f32[0] * 0.5) + 0.5) *
                                                          (float)(vector_21.m128_f32[0] * vector_21.m128_f32[0]));
                    if (vector_17.m128_f32[0] <= AS_FLOAT(vector_17.m128_i32[0] ^ 0x80000000))
                        vector_18 = (Vec128)(*(uint128 *)&vector_19 ^ wide_4);
                    LOW8(value_313) = (uint32)current_worn_item_buffer_9 != 1;
                    LOW32(vector_54.m256_f32[value_310]) = v_blendvps(vector_17, vector_18, v_cmpltss((Vec128)0, vector_21)).m128_u32[0];
                    vector_54.m256_f32[value_313] = vector_21.m128_f32[0] * AS_FLOAT(vector_17.m128_i32[0] ^ 0x80000000);
                    vector_22.m128_i32[0] = -1100920914;
                    vector_22.m128_i32[1] = -1100920914;
                    vector_22.m128_i32[2] = -1100920914;
                    vector_22.m128_i32[3] = -1100920914;
                    value_1 = current_worn_item_buffer_9;
                    value_314 = 0;
                    vector_54.m256_f32[2] =
                        (float)((float)(vector_5.m128_f32[0] - vector_2.m128_f32[0]) * amount_16) + vector_54.m256_f32[1];
                    while (value_314 != 3) {
                        amount_17 = vector_54.m256_f32[value_314];
                        if (amount_17 != 0.0) {
                            amount_18 = vector_15.m128_f32[0] + amount_17;
                            vector_23 = vector_15;
                            vector_23.m128_f32[0] = amount_18;
                            vector_24 = vector_10;
                            vector_24.m128_i32[0] = minf(vector_10.m128_f32[0], amount_18);
                            vector_25 = v_blendvps(vector_24, vector_11, v_cmpltss(vector_23, (Vec128)0x3C000000u));
                            vector_25.m128_f32[0] = vector_25.m128_f32[0] - vector_9.m128_f32[0];
                            vector_26 = (Vec128)0x3E6147AEu;
                            vector_26.m128_i32[0] = minf(0.22, vector_25.m128_f32[0]);
                            LOW32(vector_54.m256_f32[value_314]) =
                                v_blendvps(vector_26, vector_22, v_cmpltss(vector_25, (Vec128)0xBE6147AE)).m128_u32[0];
                        }
                        ++value_314;
                    }
                    vector_3 = (Vec128)LOW32(vector_54.m256_f32[0]);
                    vector_2 = (Vec128)LOW32(vector_54.m256_f32[1]);
                    goto LABEL_1279;
                }
                if (vector_3.m128_f32[0] >= 0.0) {
                    value_1 = current_worn_item_buffer_9;
                    if (vector_3.m128_f32[0] <= 0.0)
                        goto LABEL_1277;
                    vector_27 = vector_3;
                    vector_27.m128_f32[0] = vector_3.m128_f32[0] * 0.5;
                    vector_28 = (Vec128)0x3CA3D70Au;
                    vector_29 = vector_3;
                    vector_28.m128_i32[0] = minf(0.02, vector_3.m128_f32[0] * 0.5);
                    amount_20 = v_andnps(v_cmpltss(vector_27, (Vec128)0), vector_28).m128_f32[0];
                    vector_30 = (Vec128)0x3E6147AEu;
                    amount_21 = vector_29.m128_f32[0] + amount_20;
                    vector_31 = vector_29;
                    vector_31.m128_f32[0] = amount_21;
                    vector_30.m128_i32[0] = minf(0.22, amount_21);
                    vector_3 = v_andnps(v_cmpltss(vector_31, (Vec128)0), vector_30);
                } else {
                    vector_3.m128_f32[0] = vector_3.m128_f32[0] * 0.75999999;
                    value_1 = current_worn_item_buffer_9;
                }
                LOW32(vector_54.m256_f32[0]) = vector_3.m128_i32[0];
            LABEL_1277:
                if (vector_2.m128_f32[0] < 0.0) {
                    vector_32 = (Vec128)0x3E6147AEu;
                    vector_33.m128_i32[0] = -1100920914;
                    vector_33.m128_i32[1] = -1100920914;
                    vector_33.m128_i32[2] = -1100920914;
                    vector_33.m128_i32[3] = -1100920914;
                    vector_34 = (Vec128)0xBD3851EC;
                    vector_34.m128_i32[0] = maxf(-0.045000002, vector_2.m128_f32[0]);
                    vector_3 = vector_2;
                    vector_3.m128_f32[0] = vector_2.m128_f32[0] * -0.89999998;
                    amount_22 = vector_34.m128_f32[0] - vector_2.m128_f32[0];
                    vector_2 = vector_34;
                    amount_23 = vector_5.m128_f32[0] + amount_22;
                    vector_35 = vector_5;
                    vector_35.m128_f32[0] = amount_23;
                    vector_32.m128_i32[0] = minf(0.22, amount_23);
                    *(uint64 *)vector_54.m256_f32 = JOIN64(vector_34.m128_u32[0], vector_3.m128_u32[0]);
                    LOW32(vector_54.m256_f32[2]) = v_blendvps(vector_32, vector_33, v_cmpltss(vector_35, (Vec128)0xBE6147AE)).m128_u32[0];
                }
                goto LABEL_1279;
            }
        }
    LABEL_1133:
        outfits_block_2e0fd0 = *(uint128 *)buffer_2[0].m256_f32;
        goto LABEL_18;
    }
LABEL_94:
    if (old_player_ped_to_delete && !(uint32)model_change_stage)
        delete_old_player_ped();
    if (integrity_block_frame) {
        is_model_changer_camera_on = 0;
        is_outfit_pose_enabled = 0;
        int_2ca1f0 = 1;
        int_2ca1f4 = 1;
    }
    amount_8 = ymmword_2DE950.m256_f32[0];
    if (*(uint64 *)ymmword_2DE950.m256_f32 && !(uint32)is_preview_still_wanted(*(int64 *)ymmword_2DE950.m256_f32))
        clear_preview_request();
    if (previewed_item_key | (uint64)preview_item_pair | preview_request || pending_preview_item ||
        is_menu_open && (menu_page_number == 157 || menu_page_number == 158 || menu_page_number == 20 || menu_page_number == 120 ||
                         menu_page_number == 31 || menu_page_number == 255 || menu_page_number == 68 || menu_page_number == 23)) {
        value_31 = DWORD2(pending_outfit_item) | pending_outfit_item;
        value_32 = 1;
        if (pending_outfit_item != 0 || pending_character_choice || pending_character_swap_steps || (uint32)model_change_stage ||
            (uint32)outfit_change_busy_state || soft_swap_stage || soft_swap_reload_stage || soft_swap_wait_stage ||
            (value_31 = menu_command_code | outfit_request_countdown) != 0 || (player_state_flags & 0x10) != 0) {
            LOW8(value_31) = 1;
            value_33 = 1;
        } else {
            value_33 = 0;
            if (!outfit_apply_stage && (is_model_change_locked & 1) == 0) {
                if (outfit_settle_until_frame | is_redress_pending) {
                    LOW8(amount_8) = is_redress_pending != 0;
                    *(float *)&current_worn_item_buffer_9 = amount_8;
                } else {
                    LOW32(current_worn_item_buffer_9) = 0;
                    value_32 = HIGH32(outfit_retry_schedule) != 0;
                }
                value_33 = 0;
            LABEL_108:
                vector_56.m128_i32[0] = value_32;
                value_34 = HIGH32(outfit_retry_schedule) != 0;
                vector_57.m128_u64[0] = (uint32)menu_page_number;
                current_pending_preview_item = pending_preview_item;
                value_35 = is_menu_open != 0 && (uint32)(menu_page_number - 157) < 2;
                if (!value_35 && previewed_item_key == 0 && (uint64)preview_item_pair == 0 && pending_preview_item == 0)
                    goto LABEL_194;
                vector_55.m128_u64[0] = read_game_global_pointer(GAME_E0DBCB0);
                protagonist_slot_choice = get_protagonist_slot_choice(vector_55.m128_i64[0]);
                if (outfit_changer_model_group != protagonist_slot_choice) {
                    if (current_pending_preview_item == -3) {
                        current_pending_preview_item = 0;
                        pending_preview_item = 0;
                    }
                    if (protagonist_slot_choice != 1 && int_2ca1f4 >= 8)
                        int_2ca1f4 = 1;
                    outfit_changer_model_group = protagonist_slot_choice;
                    ++game_native_call_count;
                }
                if (current_pending_preview_item) {
                    pending_preview_item = 0;
                    if (current_pending_preview_item == -4)
                        current_pending_preview_item = -((*((uint64 *)&preview_item_pair + 1) & 0xFFFFFFFF00000000LL) == 0x400000000LL ||
                                                         (previewed_item_key & 0xFFFFFFFF00000000LL) == 0x400000000LL);
                } else {
                    current_pending_preview_item = 0;
                }
                if ((uint64)preview_item_pair) {
                    if (preview_applied_ped == vector_55.m128_u64[0] && protagonist_slot_choice == (uint32)preview_item_pair >= 0x222)
                        goto LABEL_147;
                    reset_preview_state();
                }
                if (protagonist_slot_choice < 0) {
                LABEL_193:
                    reset_preview_state();
                    goto LABEL_194;
                }
            LABEL_147:
                if (integrity_block_frame || current_pending_preview_item == -1)
                    goto LABEL_193;
                if (is_menu_open) {
                    if (vector_57.m128_i32[0] <= 0x3Eu) {
                        value_36 = 0x4000000008500000LL;
                        if (_bittest64(&value_36, vector_57.m128_u32[0]))
                            goto LABEL_193;
                    }
                    value_37 = (uint32)(vector_57.m128_i32[0] - 213);
                    if ((uint32)value_37 <= 0x20) {
                        value_38 = 0x110000001LL;
                        if (_bittest64(&value_38, value_37))
                            goto LABEL_193;
                    }
                }
                if (game_blocking_state_flags) {
                    if ((game_blocking_state_flags == 2 || game_blocking_state_flags == 34) &&
                        !(vector_56.m128_i32[0] | current_pending_preview_item) && preview_stage == 3) {
                        value_39 = *((uint64 *)&preview_item_pair + 1);
                        if (*((uint64 *)&preview_item_pair + 1)) {
                            if ((uint64)preview_item_pair == *((uint64 *)&preview_item_pair + 1) &&
                                preview_built_variant == preview_variant_setting) {
                                if (DWORD1(outfits_block_2d1528)) {
                                    if (!DWORD2(outfits_block_2d1528) && preview_request == *((uint64 *)&preview_item_pair + 1)) {
                                        value_40 = 1;
                                        value_41 = 1;
                                        check_worn_outfit_kits_2 = *((uint64 *)&preview_item_pair + 1);
                                        if (!LOW32(ymmword_2D1560.m256_f32[6])) {
                                        LABEL_1432:
                                            if (check_worn_outfit_kits_2 == value_39 && value_41 && value_40) {
                                                if (is_model_changer_camera_on && (preview_stage == 3 || !HIGH32(preview_request))) {
                                                    highlighted_model = get_highlighted_model();
                                                    highlighted_model_2 = highlighted_model;
                                                    if (highlighted_model != outfits_long_2d14e8) {
                                                        outfits_long_2d14e8 = 0;
                                                        highlighted_model = 0;
                                                    }
                                                    if ((uint64)(highlighted_model_2 - 1) <= 0xFFFFFFFE && highlighted_model == 0 &&
                                                        !is_model_available(highlighted_model_2))
                                                        value_39 = highlighted_model_2;
                                                }
                                                check_worn_outfit_kits_2 = value_39;
                                            }
                                        LABEL_195:
                                            if ((check_worn_outfit_kits_2 & 0xFFFFFFFF00000000LL) == 0x100000000LL &&
                                                check_worn_outfit_kits())
                                                check_worn_outfit_kits_2 = check_worn_outfit_kits() | (uint32)check_worn_outfit_kits_2;
                                            if (vector_56.m128_i32[0]) {
                                                value_49 = 0;
                                            } else {
                                                value_49 = 1;
                                                if (!is_model_changer_camera_on)
                                                    value_49 = HIGH32(check_worn_outfit_kits_2) - 3 < 2;
                                            }
                                            *(uint128 *)vector_50.m256_f32 = 0u;
                                            if (preview_asset_request) {
                                                entity_3 = get_entity_from_handle(&preview_ped_handle);
                                                if (!entity_3 || (entity_4 = entity_3, get_model_hash_by_handle(&preview_ped_handle) !=
                                                                                           preview_ped_model_hash)) {
                                                LABEL_208:
                                                    if (DWORD1(outfits_block_2d1528))
                                                        reset_preview_state();
                                                    goto LABEL_210;
                                                }
                                                ped_head_values = read_ped_head_values(entity_4, &vector_50);
                                                value_50 = *(uint64 *)vector_50.m256_f32;
                                                value_29 = ped_head_values == 0;
                                                value_51 = DWORD1(outfits_block_2d1528);
                                                if (*(uint64 *)vector_50.m256_f32 == 0 || value_29) {
                                                    if (DWORD1(outfits_block_2d1528)) {
                                                        game_global_pointer_2 = read_game_global_pointer(GAME_E0DBCB0);
                                                        if (entity_4 != game_global_pointer_2)
                                                            goto LABEL_208;
                                                    LABEL_1165:
                                                        if (!(uint32)model_change_stage && model_change_target_hash)
                                                            goto LABEL_1167;
                                                        return game_global_pointer_2;
                                                    }
                                                LABEL_210:
                                                    update_preview_request();
                                                    goto LABEL_266;
                                                }
                                            } else {
                                                value_51 = DWORD1(outfits_block_2d1528);
                                                value_50 = 0;
                                                entity_4 = 0;
                                            }
                                            if (!value_51) {
                                            LABEL_249:
                                                if ((check_worn_outfit_kits_2 != preview_request) | (uint8)current_worn_item_buffer_9 ||
                                                    (current_preview_asset_request = preview_asset_request,
                                                     !value_49 && preview_asset_request != 0)) {
                                                    value_56 = 0;
                                                    if (check_worn_outfit_kits_2) {
                                                        value_56 = 1;
                                                        if (pending_outfit_item == 0 && !outfit_apply_stage && !soft_swap_stage) {
                                                            value_56 = 0;
                                                            if ((uint32)outfits_block_2d1528)
                                                                value_56 = check_worn_outfit_kits_2 == preview_request;
                                                        }
                                                    }
                                                    if (preview_loading_item | (uint64)preview_model_request)
                                                        update_preview_request();
                                                    preview_request = check_worn_outfit_kits_2;
                                                    preview_started_frame = menu_frame_counter;
                                                    *(uint64 *)((char *)&outfits_block_2d1528 + 12) = 0;
                                                    outfits_int_2d1524 = 0;
                                                    LOW32(outfits_block_2d1528) = value_56;
                                                    goto LABEL_266;
                                                }
                                                if (!check_worn_outfit_kits_2 || (uint32)outfits_block_2d1528)
                                                    goto LABEL_266;
                                                value_55 = HIGH32(check_worn_outfit_kits_2);
                                                if ((uint32)(menu_frame_counter - preview_started_frame) > 0x384) {
                                                LABEL_254:
                                                    if (value_55 - 3 > 1)
                                                        goto LABEL_210;
                                                LABEL_255:
                                                    if (!(uint32)queue_next_preview(check_worn_outfit_kits_2))
                                                        show_refusal_message(0);
                                                    goto LABEL_210;
                                                }
                                                check_worn_outfit_kits_4 = 0;
                                                if (!value_55)
                                                    check_worn_outfit_kits_4 = check_worn_outfit_kits_2;
                                                vector_56.m128_i32[0] = check_worn_outfit_kits_4;
                                                if (!HIGH32(outfits_block_2d1528)) {
                                                    if (check_worn_outfit_kits_2 >> 33) {
                                                        if (value_55 - 3 > 1) {
                                                            if ((uint32)is_model_allowed(HIGH32(check_worn_outfit_kits_2)) ||
                                                                !(uint32)request_model_asset(check_worn_outfit_kits_2, 1))
                                                                goto LABEL_254;
                                                            preview_loading_item = check_worn_outfit_kits_2;
                                                        } else {
                                                            item_2 = resolve_item_from_data(check_worn_outfit_kits_2, &preview_outfit_data,
                                                                                            &preview_loading_item);
                                                            value_306 = 2 * (item_2 == 0);
                                                            value_307 = item_2 < 0;
                                                            value_308 = 1;
                                                            if (!value_307)
                                                                value_308 = value_306;
                                                            if (value_308) {
                                                                if (value_308 != 2)
                                                                    goto LABEL_266;
                                                                goto LABEL_255;
                                                            }
                                                        }
                                                    } else if (check_worn_outfit_kits_4) {
                                                        *(uint64 *)buffer_2[0].m256_f32 = 0;
                                                        if ((int)get_outfit_data_record(check_worn_outfit_kits_4, buffer_2, 0) < 0)
                                                            goto LABEL_266;
                                                        value_312 = *(uint64 *)buffer_2[0].m256_f32;
                                                        if (*(uint64 *)buffer_2[0].m256_f32) {
                                                            vector_57.m128_u64[0] = *(uint64 *)buffer_2[0].m256_f32;
                                                            if ((uint32)is_model_allowed(LOW32(buffer_2[0].m256_f32[1])))
                                                                goto LABEL_254;
                                                            request_model_asset_2 = request_model_asset(vector_57.m128_i64[0], 1);
                                                            value_312 = vector_57.m128_u64[0];
                                                            if (!request_model_asset_2)
                                                                goto LABEL_254;
                                                        }
                                                        preview_loading_item = value_312;
                                                    } else {
                                                        if (!(uint32)get_player_position(&preview_ped_handle, buffer_2))
                                                            goto LABEL_254;
                                                        model_hash_8 = get_model_hash_by_handle(&preview_ped_handle);
                                                        preview_ped_model_hash = model_hash_8;
                                                        if (!model_hash_8)
                                                            goto LABEL_254;
                                                        if ((uint32)is_model_allowed(model_hash_8))
                                                            goto LABEL_254;
                                                        value_329 = game_2EC0430(preview_ped_model_hash, check_worn_outfit_kits_2);
                                                        LOW32(current_worn_item_buffer_9) = value_330;
                                                        if (!(uint32)value_329)
                                                            goto LABEL_254;
                                                        vector_57.m128_u64[0] = value_329;
                                                        if ((uint32)is_model_allowed(HIGH32(value_329)) ||
                                                            !(uint32)request_asset_into_record(
                                                                &preview_model_request, vector_57.m128_i64[0],
                                                                current_worn_item_buffer_9 & 0xFF00FFFF | 0xF0000)) {
                                                            goto LABEL_254;
                                                        }
                                                    }
                                                    HIGH32(outfits_block_2d1528) = 1;
                                                    current_preview_asset_request = preview_asset_request;
                                                }
                                                if ((uint64)preview_model_request) {
                                                    if (!current_preview_asset_request) {
                                                        if (get_model_hash_by_handle(&preview_ped_handle) != preview_ped_model_hash)
                                                            goto LABEL_254;
                                                        vector_57.m128_u64[0] = get_entity_from_handle(&preview_ped_handle);
                                                        game_global_pointer_3 = read_game_global_pointer(GAME_E0DBCB0);
                                                        if (vector_57.m128_u64[0] != game_global_pointer_3)
                                                            goto LABEL_254;
                                                    }
                                                }
                                                if (value_49) {
                                                    value_66 = menu_frame_counter - preview_started_frame;
                                                    if ((uint32)(menu_frame_counter - preview_started_frame) > 9)
                                                        goto LABEL_347;
                                                    if ((uint32)(HIGH32(check_worn_outfit_kits_2) - 3) < 2)
                                                        goto LABEL_266;
                                                    if (HIGH32(check_worn_outfit_kits_2) != 1) {
                                                    LABEL_347:
                                                        if (preview_asset_request) {
                                                        LABEL_348:
                                                            if (value_50 == preview_shown_item) {
                                                                value_67 = value_66;
                                                                if (entity_4 == read_game_global_pointer(GAME_E0DBCB0)) {
                                                                    if (value_67 < 0xA)
                                                                        goto LABEL_266;
                                                                    *(uint128 *)vector_54.m256_f32 = preview_model_request;
                                                                    if (!(uint32)is_appearance_asset_ready(&preview_asset_request))
                                                                        goto LABEL_266;
                                                                    if (!(HIGH32(check_worn_outfit_kits_2) == 1
                                                                              ? wait_for_asset_variant(&vector_54, &outfits_int_2d1524)
                                                                              : (uint32)is_appearance_asset_ready(&vector_54)))
                                                                        goto LABEL_266;
                                                                    if ((uint32)forward_game_yes_no_check(
                                                                            entity_4, *(int64 *)vector_54.m256_f32,
                                                                            LOW_INT32(vector_54.m256_f32[2]))) {
                                                                        write_log_line("wd try %x: on, %d frames after the cursor",
                                                                                       check_worn_outfit_kits_2,
                                                                                       menu_frame_counter - preview_started_frame);
                                                                        DWORD1(outfits_block_2d1528) = 1;
                                                                        preview_started_frame = menu_frame_counter;
                                                                        goto LABEL_266;
                                                                    }
                                                                }
                                                            }
                                                            goto LABEL_254;
                                                        }
                                                        if (preview_loading_item) {
                                                            value_337 = menu_frame_counter - preview_started_frame;
                                                            is_asset_loaded_2 = is_asset_loaded(preview_loading_item);
                                                            value_66 = value_337;
                                                            if (!is_asset_loaded_2)
                                                                goto LABEL_266;
                                                        }
                                                        value_338 = value_66;
                                                        if (!(uint32)get_player_position(&preview_ped_handle, buffer_2))
                                                            goto LABEL_254;
                                                        preview_ped_model_hash = get_model_hash_by_handle(&preview_ped_handle);
                                                        if (!preview_ped_model_hash)
                                                            goto LABEL_254;
                                                        entity_12 = get_entity_from_handle(&preview_ped_handle);
                                                        if (!entity_12)
                                                            goto LABEL_254;
                                                        entity_4 = entity_12;
                                                        ped_head_values_2 = read_ped_head_values(entity_12, &vector_50);
                                                        value_50 = *(uint64 *)vector_50.m256_f32;
                                                        vector_57.m128_i32[0] = ped_head_values_2;
                                                        if (ped_head_values_2 == 0 || *(uint64 *)vector_50.m256_f32 == 0)
                                                            goto LABEL_254;
                                                        preview_shown_item = *(uint64 *)vector_50.m256_f32;
                                                        if (check_worn_outfit_kits_2 >> 33) {
                                                            if (value_55 - 3 >= 2 && !(uint32)apply_ready_outfit_to_ped(
                                                                                         check_worn_outfit_kits_2, &preview_ped_handle))
                                                                goto LABEL_254;
                                                            check_worn_outfit_kits_5 = check_worn_outfit_kits_2;
                                                        } else {
                                                            if (!vector_56.m128_i32[0]) {
                                                                if ((uint64)preview_model_request == *(uint64 *)vector_50.m256_f32)
                                                                    goto LABEL_254;
                                                                goto LABEL_1492;
                                                            }
                                                            current_worn_item_buffer_9 = worn_item_buffer;
                                                            worn_items_7 = read_worn_items(&preview_ped_handle, worn_item_buffer);
                                                            if (do_outfit_items_match((uint32 *)current_worn_item_buffer_9, worn_items_7,
                                                                                      4u, vector_56.m128_u32[0]))
                                                                goto LABEL_254;
                                                            check_worn_outfit_kits_5 = vector_56.m128_u32[0];
                                                        }
                                                        if (!(uint32)build_model_change_outfit(&preview_model_request,
                                                                                               check_worn_outfit_kits_5))
                                                            goto LABEL_254;
                                                    LABEL_1492:
                                                        if ((vector_57.m128_i32[0] != 1 || !(uint32)is_appearance_asset_ready(&vector_50) ||
                                                             !(uint32)request_asset_into_record(&preview_asset_request, value_50,
                                                                                                LOW_INT32(vector_50.m256_f32[2]))) &&
                                                            !(uint32)build_model_change_outfit(&preview_asset_request, 0)) {
                                                            goto LABEL_254;
                                                        }
                                                        if (value_55 - 3 <= 1)
                                                            goto LABEL_266;
                                                        if (value_338 >= 0xA) {
                                                            if (get_entity_from_handle(&preview_ped_handle) != entity_4 ||
                                                                get_model_hash_by_handle(&preview_ped_handle) != preview_ped_model_hash ||
                                                                !(uint32)read_ped_head_values(entity_4, &vector_50)) {
                                                                goto LABEL_254;
                                                            }
                                                            value_50 = *(uint64 *)vector_50.m256_f32;
                                                        }
                                                        value_66 = value_338;
                                                        goto LABEL_348;
                                                    }
                                                } else if (HIGH32(check_worn_outfit_kits_2) != 1) {
                                                    goto LABEL_266;
                                                }
                                                if (!outfits_int_2d1538) {
                                                    *(uint128 *)buffer_2[0].m256_f32 = preview_model_request;
                                                    outfits_int_2d1538 = wait_for_asset_variant(buffer_2, &outfits_int_2d1524);
                                                }
                                                goto LABEL_266;
                                            }
                                            value_52 = value_49 && DWORD2(outfits_block_2d1528) == 0;
                                            if (LOW32(ymmword_2D1560.m256_f32[6]) == 2) {
                                                if (value_50 == *(uint64 *)&ymmword_2D1540.m256_f32[4]) {
                                                    release_asset_request(&preview_model_request);
                                                    if (preview_loading_item)
                                                        request_model_asset(preview_loading_item, 0);
                                                    outfits_long_2d1518 = *(uint64 *)ymmword_2D1560.m256_f32;
                                                    preview_model_request = *(uint128 *)&ymmword_2D1540.m256_f32[4];
                                                    preview_loading_item = *(uint64 *)&ymmword_2D1540.m256_f32[2];
                                                    preview_request = *(uint64 *)ymmword_2D1540.m256_f32;
                                                    preview_started_frame = menu_frame_counter;
                                                    if ((uint64)LOW32(ymmword_2D1540.m256_f32[1]) - 3 <= 1) {
                                                        outfits_int_2de9a0 = LOW32(ymmword_2D1560.m256_f32[5]);
                                                        preview_outfit_data = *(uint64 *)&ymmword_2D1560.m256_f32[3];
                                                    }
                                                    *(uint128 *)ymmword_2D1560.m256_f32 = 0u;
                                                    *(uint128 *)&ymmword_2D1560.m256_f32[4] = 0u;
                                                    *(uint128 *)ymmword_2D1540.m256_f32 = 0u;
                                                    *(uint128 *)&ymmword_2D1540.m256_f32[4] = 0u;
                                                } else {
                                                    if (value_50 == (uint64)preview_model_request) {
                                                        LOW8(game_global_pointer_2) = menu_frame_counter - LOW8(ymmword_2D1560.m256_f32[2]);
                                                        if ((uint32)(menu_frame_counter - LOW32(ymmword_2D1560.m256_f32[2])) < 0x18)
                                                            goto LABEL_1165;
                                                    }
                                                    value_52 = 0;
                                                    outfits_long_2d14e8 = *(uint64 *)ymmword_2D1540.m256_f32;
                                                }
                                            }
                                            if (value_50 == (uint64)preview_model_request) {
                                                if (value_49 && check_worn_outfit_kits_2 == preview_request &&
                                                    !DWORD2(outfits_block_2d1528) && entity_4 == read_game_global_pointer(GAME_E0DBCB0)) {
                                                    take_over_next_preview();
                                                    if (HIGH32(check_worn_outfit_kits_2) - 3 > 1 || preview_stage != 1)
                                                        goto LABEL_266;
                                                    worn_items_2 = read_worn_items(&preview_ped_handle, worn_item_buffer);
                                                    value_63 = 0;
                                                    value_64 = worn_items_2 & (uint32) ~(worn_items_2 >> 31);
                                                    for (n = 0; n != value_64; ++n) {
                                                        value_65 = 0;
                                                        pointer_11 = (uint32 *)(worn_item_buffer + 16 * n);
                                                        while (value_65 != 3) {
                                                            if (*pointer_11 == *((uint32 *)&preview_item_pair + value_65 + 8) &&
                                                                ((preview_request & 0xFFFFFFFF00000000LL) != 0x400000000LL ||
                                                                 pointer_11[1] == *((uint32 *)&preview_item_pair + value_65 + 11))) {
                                                                value_63 |= 1 << value_65;
                                                            }
                                                            ++value_65;
                                                        }
                                                    }
                                                    if (value_63 == 7) {
                                                        preview_stage = (outfits_int_2de9b4 == 0) + 2;
                                                        ++game_native_call_count;
                                                        goto LABEL_266;
                                                    }
                                                    LOW8(game_global_pointer_2) = menu_frame_counter - preview_started_frame;
                                                    if ((uint32)(menu_frame_counter - preview_started_frame) < 0x3C)
                                                        goto LABEL_1165;
                                                    if (!(uint32)queue_next_preview(check_worn_outfit_kits_2)) {
                                                        reset_preview_state();
                                                        text_23 = translate_text("The face did not show");
                                                        show_refusal_message(text_23);
                                                    }
                                                    goto LABEL_1159;
                                                }
                                                if (!value_52 || !check_worn_outfit_kits_2 || HIGH32(check_worn_outfit_kits_2) > 4 ||
                                                    (value_53 = 25, !_bittest(&value_53, HIGH32(check_worn_outfit_kits_2))) ||
                                                    HIGH32(preview_request) > 4 || !_bittest(&value_53, HIGH32(preview_request)) ||
                                                    !*(uint32 *)outfit_kit_count_pointer ||
                                                    (value_54 = HIGH32(check_worn_outfit_kits_2) - 3, value_54 >= 2) &&
                                                        is_model_available(check_worn_outfit_kits_2) ||
                                                    entity_4 != read_game_global_pointer(GAME_E0DBCB0)) {
                                                LABEL_237:
                                                    if (*((uint64 *)&preview_item_pair + 1) != 0 && value_52 &&
                                                        !HIGH32(check_worn_outfit_kits_2)) {
                                                        outfits_long_2d14e8 = check_worn_outfit_kits_2;
                                                        take_over_next_preview();
                                                        goto LABEL_266;
                                                    }
                                                LABEL_1159:
                                                    if (!DWORD2(outfits_block_2d1528) ||
                                                        (LOW8(game_global_pointer_2) = menu_frame_counter - preview_started_frame,
                                                         (uint32)(menu_frame_counter - preview_started_frame) >= 0xC)) {
                                                        LOW32(game_global_pointer_2) =
                                                            forward_game_yes_no_check(entity_4, preview_asset_request, outfits_int_2d14f8);
                                                        if ((uint32)game_global_pointer_2) {
                                                            if (!DWORD2(outfits_block_2d1528))
                                                                write_log_line("wd try: %x off, own look back", preview_request);
                                                            DWORD2(outfits_block_2d1528) = 1;
                                                            LOW8(game_global_pointer_2) = menu_frame_counter;
                                                            preview_started_frame = menu_frame_counter;
                                                            if (!outfits_int_2d1504) {
                                                                LOW32(game_global_pointer_2) = is_preview_still_wanted(preview_request);
                                                                if ((uint32)game_global_pointer_2) {
                                                                    game_global_pointer_2 = read_game_global_pointer(GAME_E0DBCB0);
                                                                    if (entity_4 == game_global_pointer_2) {
                                                                        game_global_pointer_2 = get_entity_from_handle(&preview_ped_handle);
                                                                        if (game_global_pointer_2 == entity_4) {
                                                                            game_global_pointer_2 =
                                                                                get_model_hash_by_handle(&preview_ped_handle);
                                                                            if (game_global_pointer_2 == preview_ped_model_hash) {
                                                                                LOW32(game_global_pointer_2) =
                                                                                    read_ped_head_values(entity_4, &vector_50);
                                                                                if ((uint32)game_global_pointer_2 == 1) {
                                                                                    LOW8(game_global_pointer_2) =
                                                                                        LOW8(vector_50.m256_f32[0]);
                                                                                    if (*(uint64 *)vector_50.m256_f32 ==
                                                                                        preview_asset_request) {
                                                                                        LOW8(game_global_pointer_2) =
                                                                                            LOW8(vector_50.m256_f32[2]);
                                                                                        if (LOW32(vector_50.m256_f32[2]) ==
                                                                                            outfits_int_2d14f8)
                                                                                            goto LABEL_210;
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                    goto LABEL_1165;
                                                }
                                                if (*(uint64 *)ymmword_2D1540.m256_f32 != check_worn_outfit_kits_2) {
                                                    take_over_next_preview();
                                                    *(uint64 *)ymmword_2D1540.m256_f32 = check_worn_outfit_kits_2;
                                                    LOW8(game_global_pointer_2) = menu_frame_counter;
                                                    LOW32(ymmword_2D1560.m256_f32[2]) = menu_frame_counter;
                                                    goto LABEL_1248;
                                                }
                                                value_311 = menu_frame_counter - LOW32(ymmword_2D1560.m256_f32[2]);
                                                if ((uint32)(menu_frame_counter - LOW32(ymmword_2D1560.m256_f32[2])) > 0x12C)
                                                    goto LABEL_237;
                                                if (!LOW32(ymmword_2D1560.m256_f32[6])) {
                                                    *(uint64 *)buffer_2[0].m256_f32 = 0;
                                                    if (value_54 > 1) {
                                                        LOW32(game_global_pointer_2) =
                                                            get_outfit_data_record(check_worn_outfit_kits_2, buffer_2, 0);
                                                        if ((int)game_global_pointer_2 < 0)
                                                            goto LABEL_1248;
                                                        if (*(uint64 *)buffer_2[0].m256_f32) {
                                                            vector_56.m128_u64[0] = *(uint64 *)buffer_2[0].m256_f32;
                                                            if ((uint32)is_model_allowed(LOW32(buffer_2[0].m256_f32[1])))
                                                                goto LABEL_237;
                                                            request_model_asset_3 = request_model_asset(vector_56.m128_i64[0], 1);
                                                            value_355 = vector_56.m128_u64[0];
                                                            if (!request_model_asset_3)
                                                                goto LABEL_237;
                                                        } else {
                                                            value_355 = 0;
                                                        }
                                                    } else {
                                                        LOW32(game_global_pointer_2) =
                                                            resolve_item_from_data(check_worn_outfit_kits_2,
                                                                                   (int64)&ymmword_2D1560.m256_f32[3], (int64 *)buffer_2);
                                                        if ((int)game_global_pointer_2 < 0)
                                                            goto LABEL_1248;
                                                        if (!(uint32)game_global_pointer_2)
                                                            goto LABEL_237;
                                                        value_355 = *(uint64 *)buffer_2[0].m256_f32;
                                                    }
                                                    *(uint64 *)&ymmword_2D1540.m256_f32[2] = value_355;
                                                    LOW32(ymmword_2D1560.m256_f32[6]) = 1;
                                                }
                                                LOW32(game_global_pointer_2) = 16;
                                                if (preview_request != *((uint64 *)&preview_item_pair + 1))
                                                    LOW32(game_global_pointer_2) = 10;
                                                if (check_worn_outfit_kits_2 == *((uint64 *)&preview_item_pair + 1) ||
                                                    value_311 >= (uint32)game_global_pointer_2) {
                                                    if (!*(uint64 *)&ymmword_2D1540.m256_f32[2] ||
                                                        (LOW32(game_global_pointer_2) =
                                                             is_asset_loaded(*(int64 *)&ymmword_2D1540.m256_f32[2]),
                                                         (uint32)game_global_pointer_2)) {
                                                        if (!LOW32(ymmword_2D1560.m256_f32[1]) &&
                                                            !(uint32)build_model_change_outfit((int64)&ymmword_2D1540.m256_f32[4],
                                                                                               check_worn_outfit_kits_2))
                                                            goto LABEL_237;
                                                        LOW32(game_global_pointer_2) =
                                                            is_appearance_asset_ready((int64)&ymmword_2D1540.m256_f32[4]);
                                                        if ((uint32)game_global_pointer_2) {
                                                            if (!(uint32)forward_game_yes_no_check(entity_4,
                                                                                                   *(int64 *)&ymmword_2D1540.m256_f32[4],
                                                                                                   LOW_INT32(ymmword_2D1540.m256_f32[6])))
                                                                goto LABEL_237;
                                                            write_log_line("wd try %x: over the last one, %d frames after the cursor",
                                                                           check_worn_outfit_kits_2, value_311);
                                                            LOW32(ymmword_2D1560.m256_f32[6]) = 2;
                                                            LOW8(game_global_pointer_2) = menu_frame_counter;
                                                            LOW32(ymmword_2D1560.m256_f32[2]) = menu_frame_counter;
                                                            if (*((uint64 *)&preview_item_pair + 1) && value_54 >= 2) {
                                                                preview_stage = 1;
                                                                ++game_native_call_count;
                                                            }
                                                        }
                                                    }
                                                }
                                            LABEL_1248:
                                                if (LOW32(ymmword_2D1560.m256_f32[6]) != 2)
                                                    goto LABEL_266;
                                                goto LABEL_1165;
                                            }
                                            if (DWORD2(outfits_block_2d1528) || value_50 != preview_shown_item) {
                                                if (DWORD2(outfits_block_2d1528))
                                                    goto LABEL_246;
                                            } else {
                                                LOW8(game_global_pointer_2) = menu_frame_counter - preview_started_frame;
                                                if ((uint32)(menu_frame_counter - preview_started_frame) < 0x18)
                                                    goto LABEL_1165;
                                            }
                                            reset_preview_state();
                                        LABEL_246:
                                            update_preview_request();
                                            if ((HIGH32(check_worn_outfit_kits_2) == 3 || HIGH32(check_worn_outfit_kits_2) == 4) &&
                                                !(uint64)preview_item_pair)
                                                goto LABEL_266;
                                            goto LABEL_249;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    goto LABEL_193;
                }
                if (previewed_item_key) {
                    if (!current_pending_preview_item && !(dress_target_mode | (uint8)(value_34 | value_33))) {
                        if (outfit_apply_stage) {
                            value_48 = 0;
                            while (value_48 != 131) {
                                value_29 = outfit_apply_stage == outfits_data_268460[value_48++];
                                if (value_29)
                                    goto LABEL_183;
                            }
                        } else {
                        LABEL_183:
                            if (preview_applied_ped == vector_55.m128_u64[0]) {
                                entity_2 = get_entity_from_handle(&preview_ped_handle);
                                if (entity_2 == vector_55.m128_u64[0] && protagonist_slot_choice == (uint32)previewed_item_key >= 0x222) {
                                    if (vector_56.m128_i32[0] || DWORD1(outfits_block_2d1528) ||
                                        vector_57.m128_i32[0] == 19 && preview_variant_wanted != preview_variant_setting)
                                        goto LABEL_194;
                                    *((uint64 *)&preview_item_pair + 1) = previewed_item_key;
                                    *(uint64 *)&preview_item_pair = previewed_item_key;
                                    previewed_item_key = 0;
                                    preview_built_variant = preview_variant_setting;
                                    preview_stage = 1;
                                    ++game_native_call_count;
                                    goto LABEL_354;
                                }
                            }
                        }
                    }
                    reset_preview_state();
                }
                if (vector_56.m128_i32[0])
                    goto LABEL_193;
            LABEL_354:
                value_68 = 0;
                value_69 = (current_pending_preview_item ^ 0xFFFFFFFD | vector_57.m128_i32[0] ^ 0x9D) == 0;
                if (!(current_pending_preview_item ^ 0xFFFFFFFD | vector_57.m128_i32[0] ^ 0x9D)) {
                    value_70 = 0;
                    if (*((uint64 *)&preview_item_pair + 1) &&
                        (*((uint64 *)&preview_item_pair + 1) & 0xFFFFFFFF00000000LL) != 0x400000000LL) {
                        current_pending_preview_item = -3;
                        value_71 = 0;
                        goto LABEL_1391;
                    }
                    if ((uint32)protagonist_slot_choice > 1) {
                        value_71 = 0;
                        current_pending_preview_item = 0;
                        goto LABEL_1391;
                    }
                    if (int_2ca1f4 - 1 >= (uint32)(protagonist_slot_choice + 7) || (uint32)(int_2ca1f0 - 1) > 1) {
                        value_71 = 0;
                        current_pending_preview_item = 0;
                        goto LABEL_1390;
                    }
                    current_pending_preview_item = data_26bca0[48 * protagonist_slot_choice + 6 * (int_2ca1f4 - 1) + int_2ca1f0 - 1];
                }
                if (value_35 && current_pending_preview_item - 1 < 0x572) {
                    LOW8(value_68) = value_69;
                    value_349 = current_pending_preview_item >= 0x222;
                    value_70 = 0;
                    value_350 = ((value_68 << 32) | current_pending_preview_item) + 0x300000000LL;
                    value_71 = protagonist_slot_choice == value_349;
                    if (protagonist_slot_choice == value_349)
                        value_70 = value_350;
                LABEL_1391:
                    if (value_70 == 0 && value_35 && vector_57.m128_i32[0] == 158) {
                        if (is_model_changer_camera_on) {
                            value_351 = 849;
                            if (!protagonist_slot_choice)
                                value_351 = 545;
                            if (selected_menu_row < value_351) {
                                value_352 = 546;
                                if (!protagonist_slot_choice)
                                    value_352 = 1;
                                value_70 = (uint32)(selected_menu_row + value_352) | 0x300000000LL;
                                goto LABEL_1400;
                            }
                        }
                    } else if (value_70) {
                    LABEL_1400:
                        value_353 = 0;
                        goto LABEL_1402;
                    }
                    queued_preview_item = 0;
                    value_353 = 1;
                    value_70 = 0;
                LABEL_1402:
                    if (value_71) {
                        if ((uint64)preview_item_pair == value_70 && outfits_int_2de9b4) {
                            *((uint64 *)&preview_item_pair + 1) = value_70;
                            outfits_int_2de9b4 = 0;
                            if (preview_stage == 2) {
                                preview_stage = 3;
                            LABEL_1415:
                                ++game_native_call_count;
                            }
                        LABEL_1416:
                            if (current_pending_preview_item == -2 && preview_stage == 2 && DWORD1(outfits_block_2d1528) &&
                                !DWORD2(outfits_block_2d1528)) {
                                *((uint64 *)&preview_item_pair + 1) = preview_item_pair;
                                outfits_int_2de9b4 = 0;
                                preview_stage = 3;
                                ++game_native_call_count;
                            }
                            has_preview_variants = (*((uint64 *)&preview_item_pair + 1) & 0xFFFFFFFF00000000LL) == 0x400000000LL;
                            if (vector_57.m128_i32[0] == 19 && dress_target_mode == 0 && *((uint64 *)&preview_item_pair + 1) != 0 &&
                                preview_built_variant != preview_variant_setting) {
                                previewed_item_key = *((uint64 *)&preview_item_pair + 1);
                                preview_item_pair = 0u;
                                outfits_int_2de9b4 = 0;
                                preview_stage = 0;
                                ++game_native_call_count;
                            } else if (!value_35 && preview_stage != 3 &&
                                           (uint64)preview_item_pair != *((uint64 *)&preview_item_pair + 1) ||
                                       preview_built_variant != preview_variant_setting) {
                                reset_preview_state();
                            }
                            check_worn_outfit_kits_2 = preview_item_pair;
                            if ((uint64)preview_item_pair) {
                                value_39 = *((uint64 *)&preview_item_pair + 1);
                                value_41 = DWORD1(outfits_block_2d1528) != 0;
                                value_40 = DWORD2(outfits_block_2d1528) == 0;
                                goto LABEL_1432;
                            }
                        LABEL_194:
                            check_worn_outfit_kits_2 = get_highlighted_model();
                            goto LABEL_195;
                        }
                    } else {
                        current_queued_preview_item = queued_preview_item;
                        if ((uint8)(value_353 | ((uint64)preview_item_pair == value_70)) | (value_70 == queued_preview_item)) {
                            if ((uint64)preview_item_pair != value_70) {
                                if (value_353)
                                    current_queued_preview_item = 0;
                                queue_next_preview(current_queued_preview_item);
                            }
                            goto LABEL_1416;
                        }
                    }
                    value_354 = value_70;
                    if (!value_71)
                        value_354 = *((uint64 *)&preview_item_pair + 1);
                    *((uint64 *)&preview_item_pair + 1) = value_354;
                    *(uint64 *)&preview_item_pair = value_70;
                    outfits_int_2de9b4 = value_70 != value_354;
                    preview_applied_ped = vector_55.m128_u64[0];
                    preview_built_variant = preview_variant_setting;
                    preview_stage = 1;
                    goto LABEL_1415;
                }
                value_71 = 0;
            LABEL_1390:
                value_70 = 0;
                goto LABEL_1391;
            }
            LOW8(value_31) = 1;
        }
        LOW32(current_worn_item_buffer_9) = value_31;
        goto LABEL_108;
    }
LABEL_266:
    memset(buffer_2, 0, 32);
    if ((menu_page_number == 62 || menu_page_number == 196 || menu_page_number == 197) &&
        ((menu_frame_counter & 0xF) == 0 || !chosen_entry_hash)) {
        value_57 = 0;
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_2);
        entity_5 = get_entity_from_handle(buffer_2);
        if (entity_5)
            value_57 = AT(uint64, entity_5, 32);
        if ((uint32)is_valid_pointer(value_57)) {
            chosen_entry_hash = AT(uint32, value_57, 104);
            ped_gender_letter = get_ped_gender_letter(value_57);
        } else {
            chosen_entry_hash = 0;
            ped_gender_letter = 0;
        }
        outfits_int_2e1144 = ped_gender_letter;
    }
    if (!soft_swap_stage)
        is_look_reapply_allowed = 0;
    current_outfit_change_busy_state = outfit_change_busy_state;
    if ((uint32)outfit_change_busy_state && !outfits_int_2e1134) {
        if (soft_swap_stage == (uint32)outfits_block_2d15c8) {
            entity_6 = get_entity_from_handle(&changer_ped_handle);
            if (entity_6 == read_game_global_pointer(GAME_E0DBCB0))
                soft_swap_stage = 0;
        }
        current_outfit_change_busy_state = outfit_change_busy_state;
    }
    value_58 = 1;
    if (current_outfit_change_busy_state) {
        if (integrity_block_frame || !outfits_int_2e1134 && soft_swap_stage) {
            game_2EEE7D0(&outfits_block_2d15c8);
            LOW32(outfit_change_busy_state) = 0;
        } else {
            value_58 = 0;
        }
    }
    if (integrity_block_frame) {
        soft_swap_wait_stage = 0;
        soft_swap_reload_stage = 0;
        soft_swap_stage = 0;
        goto LABEL_388;
    }
    if (value_58) {
        if (soft_swap_stage) {
            if (!is_look_reapply_allowed && !(uint32)take_button_press(16)) {
                check_worn_outfit_kits_3 = check_worn_outfit_kits();
                if (check_worn_outfit_kits_3) {
                    *((uint64 *)&pending_outfit_item + 1) = (uint32)soft_swap_stage | (uint64)check_worn_outfit_kits_3;
                    soft_swap_stage = 0;
                }
            }
        }
        current_soft_swap_reload_stage = &soft_swap_reload_stage;
        if (soft_swap_stage) {
            current_soft_swap_stage = &soft_swap_stage;
        } else {
            current_soft_swap_stage = &soft_swap_reload_stage;
            if (!soft_swap_reload_stage) {
                if (!soft_swap_wait_stage || (uint32)choose_dress_target_ped())
                    goto LABEL_388;
                current_soft_swap_stage = &soft_swap_wait_stage;
            }
        }
        value_59 = *current_soft_swap_stage;
        if (!*current_soft_swap_stage)
            goto LABEL_388;
        current_soft_swap_stage_2 = soft_swap_stage;
        outfits_int_2e1134 = soft_swap_stage == 0;
        if (soft_swap_stage) {
            is_look_reapply_allowed = 0;
            current_soft_swap_reload_stage = &soft_swap_stage;
            value_60 = 0;
        } else {
            value_60 = soft_swap_reload_stage == 0;
            if (!soft_swap_reload_stage)
                current_soft_swap_reload_stage = &soft_swap_wait_stage;
        }
        outfits_int_2e1130 = value_60;
        *current_soft_swap_reload_stage = 0;
        if (!(value_60 & 1 | (current_soft_swap_stage_2 != 0))) {
            *(uint128 *)buffer_2[0].m256_f32 = 0u;
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_2);
            value_60 = outfits_int_2e1130;
            changer_ped_handle = *(uint128 *)buffer_2[0].m256_f32;
        }
        if (value_60) {
            outfit_target_ped = get_outfit_target_ped((int64 *)&changer_ped_handle, &vector_51);
        } else {
            if (outfits_int_2e1134) {
                if (!get_entity_from_handle(&changer_ped_handle))
                    goto LABEL_320;
                goto LABEL_316;
            }
            outfit_target_ped = get_player_position(&changer_ped_handle, &vector_51);
        }
        if (!outfit_target_ped)
            goto LABEL_320;
    LABEL_316:
        if (get_model_hash_by_handle(&changer_ped_handle)) {
            model_hash = get_model_hash_by_handle(&changer_ped_handle);
            value_61 = game_2EC0430(model_hash, value_59);
            *(uint64 *)&outfits_block_2d15c8 = value_61;
            DWORD2(outfits_block_2d15c8) = value_62;
            if (!(uint32)value_61 || (uint32)is_model_allowed(HIGH32(value_61))) {
                text = "This outfit is not for this model";
            LABEL_387:
                text_4 = translate_text(text);
                show_refusal_message(text_4);
                goto LABEL_388;
            }
            if (!outfits_int_2e1134)
                BYTE10(outfits_block_2d15c8) = 15;
            outfits_int_2e1138 = 0;
            if (*(uint64 *)&ymmword_2DE950.m256_f32[4] == (uint64)outfits_block_2d15c8 &&
                LOW32(ymmword_2DE950.m256_f32[6]) == DWORD2(outfits_block_2d15c8)) {
                *(uint64 *)ymmword_2DE950.m256_f32 = 0;
                *(uint64 *)&ymmword_2DE950.m256_f32[4] = 0;
                outfits_int_2e1138 = preview_request_serial_value;
            } else if (!start_asset_request(&outfits_block_2d15c8)) {
                goto LABEL_386;
            }
            outfit_change_busy_state = 1;
            goto LABEL_366;
        }
    LABEL_320:
        text = "No ped to dress";
        goto LABEL_387;
    }
LABEL_366:
    *(uint128 *)vector_53.m256_f32 = outfits_block_2d15c8;
    wait = wait_for_asset_variant(&vector_53, &outfits_int_2e1138);
    if (wait) {
        text_2 = "apply refused";
        if (get_entity_from_handle(&changer_ped_handle)) {
            value_72 = LOW32(vector_53.m256_f32[2]);
            *(uint128 *)vector_50.m256_f32 = changer_ped_handle;
            *(uint64 *)&vector_50.m256_f32[4] = *(uint64 *)vector_53.m256_f32;
            *(uint64 *)&vector_50.m256_f32[6] = LOW32(vector_53.m256_f32[2]);
            value_357 = 0;
            memset(&vector_54, 0, sizeof(vector_54));
            call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, &vector_50, 5u, &vector_54);
            value_73 = LOW8(vector_54.m256_f32[0]);
            last_look_change_frame = menu_frame_counter;
            if ((LOW8(vector_54.m256_f32[0]) & 1) != 0 && outfits_int_2e1130)
                find_same_look_peer((int128 *)&vector_50);
            text_3 = "on";
            if ((value_73 & 1) == 0)
                text_3 = "apply refused";
            write_log_line("ready outfit %x: %s after %d frames, flags %x", (uint32)outfits_block_2d15c8, text_3,
                           HIGH32(outfit_change_busy_state), value_72, 0.0);
            game_2EEE7D0(&outfits_block_2d15c8);
            LOW32(outfit_change_busy_state) = 0;
            if ((value_73 & 1) != 0) {
                play_ui_sound(3);
                goto LABEL_388;
            }
            goto LABEL_383;
        }
        value_74 = HIGH32(outfit_change_busy_state);
        goto LABEL_382;
    }
    text_2 = "not loaded";
    value_74 = HIGH32(outfit_change_busy_state) + 1;
    HIGH32(outfit_change_busy_state) = value_74;
    if (value_74 >= 0x385 && !outfits_int_2e1138) {
    LABEL_382:
        write_log_line("ready outfit %x: %s after %d frames, flags %x", (uint32)outfits_block_2d15c8, text_2, value_74,
                       LOW32(vector_53.m256_f32[2]));
        game_2EEE7D0(&outfits_block_2d15c8);
        LOW32(outfit_change_busy_state) = 0;
        if (wait) {
        LABEL_383:
            text = "The game refused the outfit";
            if (!get_entity_from_handle(&changer_ped_handle))
                text = "The ped is gone";
            goto LABEL_387;
        }
    LABEL_386:
        text = "The outfit did not load";
        goto LABEL_387;
    }
    if (soft_swap_stage || soft_swap_reload_stage) {
        if (value_74 <= 0x1E)
            goto LABEL_388;
        goto LABEL_382;
    }
    if (value_74 >= 0x1F && soft_swap_wait_stage)
        goto LABEL_382;
LABEL_388:
    memset(&vector_51, 0, sizeof(vector_51));
    memset(&vector_54, 0, sizeof(vector_54));
    if (is_redress_pending == 1) {
        *(uint64 *)vector_50.m256_f32 = redress_item_record;
        *(uint64 *)&vector_50.m256_f32[2] = DWORD2(redress_item_record);
        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &vector_50, 2u, &vector_54);
        if ((LOW8(vector_54.m256_f32[0]) & 1) != 0 || (++redress_wait_frames, (uint32)redress_wait_frames >= 0x12D)) {
            *(uint64 *)buffer_2[1].m256_f32 = 0;
            *(uint128 *)buffer_2[0].m256_f32 = redress_ped_handle;
            *(uint64 *)&buffer_2[0].m256_f32[4] = redress_item_record;
            memset(&vector_53, 0, sizeof(vector_53));
            *(uint64 *)&buffer_2[0].m256_f32[6] = DWORD2(redress_item_record);
            if ((LOW8(vector_54.m256_f32[0]) & 1) != 0) {
                call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, buffer_2, 5u, &vector_53);
                text_5 = "applied";
                if ((LOW8(vector_53.m256_f32[0]) & 1) == 0)
                    text_5 = "FAILED";
                if ((LOW8(vector_54.m256_f32[0]) & 1) == 0)
                    text_5 = "FAILED";
            } else {
                text_5 = "FAILED";
            }
            write_log_line("wdbg REDRESS %s (%d frames)", text_5, redress_wait_frames);
            *(uint64 *)vector_50.m256_f32 = (uint32)redress_item_id;
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_50, 1u, &vector_54);
            is_redress_pending = 0;
        }
    }
    if (outfit_change_retry_count >= 2 && (uint32)get_player_position((int128 *)buffer_2, &vector_54)) {
        current_outfit_change_retry_count = outfit_change_retry_count;
        outfit_change_retry_count = 0;
        if (current_outfit_change_retry_count == 6) {
            model_hash_2 = get_model_hash_by_handle(buffer_2);
            protagonist_model_key = get_protagonist_model_key(model_hash_2);
            apply_body_type_request(protagonist_model_key == 120274932, (int128 *)buffer_2);
            goto LABEL_486;
        }
        if ((current_outfit_change_retry_count & 0xFFFFFFFE) == 4) {
            if (!is_redress_pending) {
                if (current_outfit_change_retry_count == 4)
                    redress_ped_from_records((int128 *)buffer_2);
                else
                    request_remove_clothing_item((int128 *)buffer_2, outfits_int_2cec4c);
            }
            goto LABEL_486;
        }
        ped_worn_items_3 = read_ped_worn_items((int128 *)buffer_2, worn_items_before);
        ped_worn_items_4 = ped_worn_items_3;
        if (current_outfit_change_retry_count == 2) {
            ped_worn_items_5 = ped_worn_items_3;
            memcpy((uint128 *)worn_items_copy, (char *)worn_items_before, 8 * ped_worn_items_3);
            worn_items_copy_count = ped_worn_items_5;
            write_log_line("wdbg SNAP stored %d", ped_worn_items_4, 0.0);
            goto LABEL_486;
        }
        value_90 = 0;
        value_91 = 0;
        while (1) {
            current_worn_items_copy_count = worn_items_copy_count;
            if (value_90 == ped_worn_items_4)
                break;
            value_92 = 1;
            for (ii = 0; ii < (uint32)worn_items_copy_count && value_92; ++ii) {
                value_92 = 1;
                if (*(uint32 *)(worn_items_copy + 8 * ii) == *(uint32 *)(worn_items_before + 8 * value_90))
                    value_92 = *(uint32 *)(worn_items_copy + 8 * ii + 4) != *(uint32 *)(worn_items_before + 8 * value_90 + 4);
            }
            if (value_92) {
                value_93 = *(uint32 *)(worn_items_before + 8 * value_90);
                value_94 = *(uint32 *)(worn_items_before + 8 * value_90 + 4);
                ++value_91;
                item_category_hash_3 = get_item_category_hash(value_93);
                write_log_line("wdbg SNAP + %x/%x cat %x", value_93, value_94, item_category_hash_3);
            }
            ++value_90;
        }
        for (jj = 0;; ++jj) {
            current_worn_items_copy_count_2 = current_worn_items_copy_count;
            if (jj >= current_worn_items_copy_count)
                break;
            value_95 = 1;
            for (kk = 0; kk < ped_worn_items_4 && value_95; ++kk) {
                value_95 = 1;
                if (*(uint32 *)(worn_items_copy + 8 * jj) == *(uint32 *)(worn_items_before + 8 * kk))
                    value_95 = *(uint32 *)(worn_items_copy + 8 * jj + 4) != *(uint32 *)(worn_items_before + 8 * kk + 4);
            }
            if (value_95) {
                value_96 = *(uint32 *)(worn_items_copy + 8 * jj);
                value_97 = *(uint32 *)(worn_items_copy + 8 * jj + 4);
                ++value_91;
                item_category_hash_4 = get_item_category_hash(value_96);
                write_log_line("wdbg SNAP - %x/%x cat %x", value_96, value_97, item_category_hash_4);
                current_worn_items_copy_count = worn_items_copy_count;
            }
        }
        value_98 = value_91 == 0;
        text_6 = "same";
        text_7 = "diff";
        value_99 = value_91;
        text_8 = "wdbg SNAP %s (%d now, %d stored, %d differ)";
        ped_worn_items_6 = ped_worn_items_4;
        goto LABEL_480;
    }
    if (outfit_retry_at_frame && menu_frame_counter - outfit_retry_at_frame >= 0) {
        value_75 = 0;
        if (!outfit_apply_stage && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage)
            value_75 = soft_swap_stage == 0;
    } else {
        value_75 = 0;
    }
    if ((value_75 || outfit_change_retry_count != 0 || outfits_int_2cd4c0 && menu_frame_counter % 0x1Eu == 17) &&
        (uint32)get_player_position((int128 *)buffer_2, &vector_54)) {
        ped_worn_items = read_ped_worn_items((int128 *)buffer_2, worn_items_before);
        current_worn_items_before = worn_items_before;
        ped_worn_items_2 = ped_worn_items;
        value_76 = 0;
        for (mm = 0; ped_worn_items != mm; ++mm) {
            value_77 = 31 * value_76;
            value_78 = 7 * *(uint32 *)(worn_items_before + 8 * mm + 4);
            value_79 = *(uint32 *)(worn_items_before + 8 * mm) + value_77;
            value_76 = value_79 + value_78;
        }
        if (!ped_worn_items || value_76 == outfits_int_2e14e8) {
            if (!value_75 && !outfit_change_retry_count)
                goto LABEL_486;
            outfit_retry_at_frame = 0;
            outfit_change_retry_count = 0;
            entity_7 = get_entity_from_handle(buffer_2);
            if (entity_7)
                value_84 = AT(uint64, entity_7, 32);
            else
                value_84 = 0;
            if (!(uint32)is_valid_pointer(value_84) ||
                (value_89 = AT(uint64, value_84, 96), value_89 != 0x6B13B6B43F959856LL) && value_89 != 0xFBF1DAE41545B75DLL ||
                is_character_change_running()) {
                write_log_line("wdbg AUDIT skipped (not Jason's / Lucia's own model)", current_worn_items_before, 0.0);
                goto LABEL_486;
            }
            protagonist_model_key_2 = get_protagonist_model_key(value_89);
            *(uint64 *)vector_51.m256_f32 = 0;
            *(uint128 *)vector_50.m256_f32 = protagonist_model_key_2;
            call_native_guarded(NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT, &vector_50, 2u, &vector_51);
            if ((LOW16(vector_51.m256_f32[0]) & 0xFFC0u) >= 0xC0) {
                write_log_line("wdbg AUDIT no look slot (%x)", LOW32(vector_51.m256_f32[0]), 0.0);
                goto LABEL_486;
            }
            value_180 = 0;
            value_181 = *(uint64 *)((LOW16(vector_51.m256_f32[0]) << 7) + 0xB5065C0LL);
            if (value_181)
                value_180 = *(uint32 *)((LOW16(vector_51.m256_f32[0]) << 7) + 0xB5065BCLL);
            value_182 = value_180;
            value_183 = 0;
            vector_57.m128_i32[0] = 0;
            LOW32(current_worn_item_buffer_9) = 0;
            while (value_183 != ped_worn_items_2) {
                item_category_hash_8 = get_item_category_hash(*(uint32 *)(worn_items_before + 8 * value_183));
                if (item_category_hash_8) {
                    item_category_hash_9 = item_category_hash_8;
                    if ((uint32)get_category_layer_value(item_category_hash_8)) {
                        value_184 = 1;
                        value_185 = 0;
                        for (nn = 0; (uint32)value_182 <= 0xFF && nn < value_182 && value_184; ++nn) {
                            value_184 = *(uint32 *)(value_181 + 4LL * ((uint32)value_185 & 0xFFFFFFFE)) !=
                                        *(uint32 *)(worn_items_before + 8 * value_183);
                            value_185 += 2;
                        }
                        LOW32(current_worn_item_buffer_9) = current_worn_item_buffer_9 + 1;
                        if (value_184) {
                            ++vector_57.m128_i32[0];
                            write_log_line("wdbg AUDIT worn-only %x/%x cat %x", *(uint32 *)(worn_items_before + 8 * value_183),
                                           *(uint32 *)(worn_items_before + 8 * value_183 + 4), item_category_hash_9);
                        }
                    }
                }
                ++value_183;
            }
            for (i1 = 0; (uint32)value_182 <= 0xFF && i1 < value_182; i1 = vector_56.m128_u64[0] + 1) {
                value_186 = (uint32)(2 * i1);
                vector_56.m128_u64[0] = i1;
                item_category_hash_10 = get_item_category_hash(*(uint32 *)(value_181 + 4 * value_186));
                value_187 = 1;
                for (i2 = 0; i2 < ped_worn_items_2 && value_187; ++i2)
                    value_187 = *(uint32 *)(worn_items_before + 8 * i2) != *(uint32 *)(value_181 + 4 * value_186);
                if (item_category_hash_10 != 0 && value_187 && (uint32)get_category_layer_value(item_category_hash_10)) {
                    ++vector_57.m128_i32[0];
                    write_log_line("wdbg AUDIT slot-only %x/%x cat %x", *(uint32 *)(value_181 + 4 * value_186),
                                   *(uint32 *)(value_181 + 4 * value_186 + 4), item_category_hash_10);
                }
            }
            ped_worn_items_6 = (uint32)current_worn_item_buffer_9;
            text_6 = "ok";
            text_7 = "FAIL";
            text_8 = "wdbg AUDIT %s (%d appearance items worn, slot %d, %d bad)";
            value_98 = vector_57.m128_i32[0] == 0;
            value_99 = vector_57.m128_u32[0];
            current_worn_items_copy_count_2 = value_182;
        LABEL_480:
            if (value_98)
                text_7 = text_6;
            write_log_line(text_8, text_7, ped_worn_items_6, current_worn_items_copy_count_2, value_99, 0.0);
            goto LABEL_486;
        }
        vector_56.m128_i32[0] = ped_worn_items;
        write_log_line("wdbg CHANGE (%d items)", ped_worn_items);
        value_80 = outfits_int_2e14e4;
        for (i3 = 0;; ++i3) {
            current_worn_items_after = (uint128 *)worn_items_after;
            if (i3 == ped_worn_items_2)
                break;
            value_81 = 1;
            for (i4 = 0; i4 < value_80 && value_81; ++i4) {
                value_81 = 1;
                if (*(uint32 *)(worn_items_after + 8 * i4) == *(uint32 *)(worn_items_before + 8 * i3))
                    value_81 = *(uint32 *)(worn_items_after + 8 * i4 + 4) != *(uint32 *)(worn_items_before + 8 * i3 + 4);
            }
            if (value_81 && value_80 != 0) {
                value_82 = *(uint32 *)(worn_items_before + 8 * i3);
                value_83 = *(uint32 *)(worn_items_before + 8 * i3 + 4);
                item_category_hash = get_item_category_hash(value_82);
                write_log_line("wdbg   + %x/%x cat %x", value_82, value_83, item_category_hash);
                value_80 = outfits_int_2e14e4;
            }
        }
        for (i5 = 0; i5 < value_80; ++i5) {
            value_85 = 1;
            for (i6 = 0; i6 < ped_worn_items_2 && value_85; ++i6) {
                value_85 = 1;
                if (*((uint32 *)current_worn_items_after + 2 * i5) == *(uint32 *)(worn_items_before + 8 * i6))
                    value_85 = *((uint32 *)current_worn_items_after + 2 * i5 + 1) != *(uint32 *)(worn_items_before + 8 * i6 + 4);
            }
            if (value_85) {
                value_86 = *((uint32 *)current_worn_items_after + 2 * i5);
                value_87 = *((uint32 *)current_worn_items_after + 2 * i5 + 1);
                item_category_hash_2 = get_item_category_hash(value_86);
                write_log_line("wdbg   - %x/%x cat %x", value_86, value_87, item_category_hash_2);
                value_80 = outfits_int_2e14e4;
                current_worn_items_after = (uint128 *)worn_items_after;
            }
        }
        value_88 = vector_56.m128_i32[0];
        memcpy(current_worn_items_after, (char *)worn_items_before, (uint32)(8 * vector_56.m128_i32[0]));
        outfits_int_2e14e4 = value_88;
        outfits_int_2e14e8 = value_76;
        outfit_retry_at_frame = menu_frame_counter + 90;
    }
LABEL_486:
    *(uint64 *)&wide_3 = 0;
    memset(&vector_51, 0, sizeof(vector_51));
    current_item_index_built_version = item_index_built_version;
    if (item_index_build_state == 2 && item_index_built_version == item_index_version) {
        if (outfits_int_2ca1fc != item_index_built_version) {
            item_name_string_used = 0;
            current_item_name_offsets_3 = item_name_offsets;
            value_158 = 0;
            outfits_int_2ca1fc = item_index_built_version;
            while (value_158 != 1024)
                *(uint16 *)(current_item_name_offsets_3 + 2 * value_158++) = -2;
        }
        value_100 = 1024;
        current_item_index_built_version_3 = current_item_index_built_version;
        value_101 = (outfits_int_2e1570 + outfits_int_2e157c) & ~((outfits_int_2e1570 + outfits_int_2e157c) >> 31);
        if (value_101 < 1024)
            value_100 = (uint32)value_101;
        value_102 = 0;
        for (i7 = 0; i7 != value_100; ++i7) {
            if (*(uint16 *)(item_name_offsets + 2 * i7) == 0xFFFE) {
                item_label_text = get_item_label_text(*(uint32 *)(long_2e1580 + 4 * i7), &vector_50);
                value_103 = 1;
                if (LOW32(vector_50.m256_f32[0]) != 1) {
                    for (i8 = 0; item_label_text && i8 <= 0x4F && AT(uint8, item_label_text, i8); ++i8)
                        ;
                    *(uint16 *)(item_name_offsets + 2 * i7) = push_item_name_string(item_label_text, i8);
                    value_103 = value_102;
                    *(uint16 *)(sorted_item_indices + 2 * i7) = i7;
                }
                value_102 = value_103;
            }
        }
        current_item_index_built_version_2 = current_item_index_built_version_3;
        if (!value_102 && current_item_index_built_version_3 == item_index_version) {
            value_104 = 0;
            value_105 = 0;
            value_364 = 0;
            while (value_104 != 3) {
                value_106 = name_sort_bucket_starts[value_104];
                value_107 = 1024 - value_106;
                if (name_sort_bucket_counts[value_104] + value_106 < 1025)
                    value_107 = name_sort_bucket_counts[value_104];
                sort_item_indices_by_name(name_sort_bucket_starts[value_104], value_107, 0);
                grouped_item_variants = count_grouped_item_variants(value_106, value_107, 0);
                value_363 = value_104;
                sort_item_indices_by_name(value_106, value_107, 1u);
                grouped_item_variants_2 = count_grouped_item_variants(value_106, value_107, 1u);
                value_108 = 5 * grouped_item_variants;
                value_109 = value_363;
                grouped_item_variants_2 *= 4;
                LOW32(value_365) = value_108;
                LOW32(wide_9) = grouped_item_variants_2;
                vector_55.m128_i32[0] = grouped_item_variants_2 > value_108;
                data_2e1588[value_363] = vector_55.m128_i32[0];
                if (grouped_item_variants_2 <= value_108)
                    sort_item_indices_by_name(value_106, value_107, 0);
                value_110 = value_364;
                category_name_offsets[value_109] = value_105;
                vector_52.m128_i32[0] = value_107 + value_106;
                category_sorted_starts[value_109] = value_110;
                vector_56.m128_u64[0] = value_107 + value_106;
                LOW32(current_item_info_records_4) = value_107 + value_106 - 1;
                while (1) {
                    value_361 = value_105;
                    pointer_30 = (uint32 *)value_105;
                    if (value_106 >= vector_52.m128_i32[0]) {
                        current_item_name_strings = (uint32 *)item_name_strings;
                        goto LABEL_579;
                    }
                    current_sorted_item_indices = sorted_item_indices;
                    current_item_name_strings = (uint32 *)item_name_strings;
                    value_111 = value_106;
                    value_112 = *(uint16 *)(sorted_item_indices + 2LL * value_106);
                    current_item_name_offsets_8 = (uint32 *)item_name_offsets;
                    current_worn_item_buffer_9 = item_name_strings;
                    if (*(int16 *)(item_name_offsets + 2 * value_112) < 0 || !item_name_strings)
                        break;
                    value_113 = value_106 + 1LL;
                    vector_57.m128_i32[0] = value_106;
                    while (value_113 < vector_56.m128_i64[0]) {
                        share_base_name = do_items_share_base_name(value_112, *(uint16 *)(current_sorted_item_indices + 2 * value_113),
                                                                   vector_55.m128_u32[0]);
                        ++value_106;
                        ++value_113;
                        if (!share_base_name) {
                            value_114 = value_106 - 1;
                            goto LABEL_520;
                        }
                    }
                    value_114 = current_item_info_records_4;
                    value_106 = vector_52.m128_i32[0];
                LABEL_520:
                    value_115 = value_106 - vector_57.m128_i16[0];
                    current_item_group_sizes = item_group_sizes;
                    value_105 = value_361;
                    value_116 = value_111;
                    if (value_106 - vector_57.m128_i32[0] < 3 || value_361 >= 1024) {
                        current_brand_group_sizes = brand_group_sizes;
                        current_item_group_fill_counts = item_group_fill_counts;
                        current_brand_group_name_ids = brand_group_name_ids;
                        current_item_group_start_offsets = item_group_start_offsets;
                        current_category_item_order = category_item_order;
                        vector_57.m128_u64[0] = brand_group_start_offsets;
                        while (value_116 <= value_114) {
                            value_135 = *(uint16 *)(current_sorted_item_indices + 2 * value_116);
                            if (*(uint16 *)(current_item_group_sizes + 2 * value_135) == 1 || value_105 >= 1024) {
                                value_136 = *(uint16 *)(current_item_group_start_offsets + 2 * value_135);
                                value_137 = value_364++;
                                *(uint16 *)(current_category_item_order + 2 * value_137) = value_136;
                            } else {
                                value_138 = value_105;
                                value_139 = (uint32)(2 * value_135);
                                ++value_105;
                                *(uint16 *)(vector_57.m128_u64[0] + 2 * value_138) = value_116;
                                *(uint16 *)(current_brand_group_sizes + 2 * value_138) = 1;
                                *(uint16 *)(current_item_group_fill_counts + 2 * value_138) =
                                    AT(uint16, current_item_group_sizes, value_139);
                                *(uint16 *)(current_brand_group_name_ids + 2 * value_138) =
                                    *(uint16 *)((char *)current_item_name_offsets_8 + value_139);
                            }
                            ++value_116;
                        }
                        value_109 = value_363;
                    } else {
                        value_117 = 0;
                        for (i9 = value_111; i9 <= value_114; ++i9) {
                            value_118 = *(uint16 *)(current_sorted_item_indices + 2 * i9);
                            value_117 += *(uint16 *)(item_group_sizes + 2 * value_118);
                        }
                        pointer_12 = pointer_30;
                        current_worn_item_buffer_2 = current_worn_item_buffer_9;
                        *(uint16 *)(brand_group_start_offsets + 2LL * (uint64)pointer_30) = vector_57.m128_i16[0];
                        *(uint16 *)(brand_group_sizes + 2LL * (uint64)pointer_12) = value_115;
                        current_item_name_offsets = current_item_name_offsets_8;
                        *(uint16 *)(item_group_fill_counts + 2LL * (uint64)pointer_12) = value_117;
                        value_119 = *((uint16 *)current_item_name_offsets + *(uint16 *)(current_sorted_item_indices + 2 * value_111));
                        value_120 = current_worn_item_buffer_2 + value_119;
                        value_121 = *((uint16 *)current_item_name_offsets + *(uint16 *)(current_sorted_item_indices + 2LL * value_106 - 2));
                        value_122 = current_worn_item_buffer_2 + value_119;
                        if ((value_119 & 0x8000u) != 0LL)
                            value_122 = 0;
                        vector_57.m128_u64[0] = value_122;
                        value_123 = value_121;
                        pointer_13 = (uint32 *)(current_worn_item_buffer_2 + value_121);
                        pointer_14 = pointer_13;
                        if (value_123 < 0)
                            pointer_14 = 0;
                        current_item_name_offsets_8 = pointer_14;
                        split_name_number_suffix(value_122, vector_55.m128_i32[0], (int *)&vector_50, buffer_2);
                        if ((int)wide_9 <= (int)value_365) {
                            value_129 = LOW32(buffer_2[0].m256_f32[0]);
                            text_1 = (char *)vector_57.m128_u64[0];
                            value_130 = 0;
                            current_worn_item_buffer_9 = (uint64)pointer_13;
                            while (1) {
                                value_131 = (uint8)text_1[value_130];
                                if (!text_1[value_130])
                                    break;
                                compare_text_ignoring_case_2 = compare_text_ignoring_case(
                                    vector_57.m128_u64[0] + value_130, (int64)current_item_name_offsets_8 + value_130, 1);
                                text_1 = (char *)vector_57.m128_u64[0];
                                if (compare_text_ignoring_case_2)
                                    break;
                                value_132 = value_129;
                                if ((int)value_130 > value_129)
                                    value_132 = value_130;
                                if (value_131 == 32)
                                    value_129 = value_132;
                                ++value_130;
                            }
                            if (value_129 < (int)value_130 && value_131 <= 0x2C &&
                                (value_133 = 0x100100000001LL, _bittest64(&value_133, value_131))) {
                                value_109 = value_363;
                                value_134 = AT(uint8, current_worn_item_buffer_9, value_130);
                                if (value_134 <= 0x2C && _bittest64(&value_133, value_134))
                                    value_129 = value_130;
                            } else {
                                value_109 = value_363;
                            }
                            value_127 = value_361;
                            do {
                                value_124 = value_129;
                                if (value_129 <= 0)
                                    break;
                                for (i10 = value_129; i10 > 0; --i10) {
                                    if (*(uint8 *)(value_120 + (uint32)i10 - 1) == 32)
                                        goto LABEL_556;
                                }
                                i10 = 0;
                            LABEL_556:
                                value_129 = i10 - 1;
                                if (!i10)
                                    break;
                            } while (value_124 - i10 < 3);
                        } else {
                            value_124 = LOW32(buffer_2[0].m256_f32[0]);
                            value_109 = value_363;
                            value_125 = 0;
                            value_126 = current_worn_item_buffer_2 + LOW_INT32(vector_50.m256_f32[0]);
                            value_127 = value_361;
                            value_128 = value_119 + value_126;
                            while (LOW_INT32(vector_50.m256_f32[0]) + value_125 <
                                   LOW_INT32(vector_50.m256_f32[0]) + (int64)LOW_INT32(buffer_2[0].m256_f32[0])) {
                                if (AT(uint8, value_128, value_125) == 32) {
                                    if ((int)value_125 <= 2) {
                                        text_1 = (char *)(value_125 + value_119 + LOW_INT32(vector_50.m256_f32[0]) +
                                                          current_worn_item_buffer_9 + 1);
                                        value_124 = LOW32(buffer_2[0].m256_f32[0]) + ~(uint32)value_125;
                                        goto LABEL_562;
                                    }
                                    break;
                                }
                                ++value_125;
                            }
                            text_1 = (char *)(LOW_INT32(vector_50.m256_f32[0]) + vector_57.m128_u64[0]);
                        }
                    LABEL_562:
                        push_item_name_string_2 = push_item_name_string(text_1, value_124);
                        value_105 = value_127 + 1;
                        *(uint16 *)(brand_group_name_ids + 2LL * (uint64)pointer_30) = push_item_name_string_2;
                    }
                }
                current_item_group_sizes_2 = item_group_sizes;
                current_item_group_start_offsets_2 = item_group_start_offsets;
                current_category_item_order_2 = category_item_order;
                while (value_111 != vector_56.m128_u64[0]) {
                    value_140 = value_364;
                    value_141 = 0;
                    value_142 = current_category_item_order_2 + 2LL * value_364;
                    while (1) {
                        value_143 = *(uint16 *)(current_sorted_item_indices + 2 * value_111);
                        if ((uint32)value_141 >= *(uint16 *)(current_item_group_sizes_2 + 2 * value_143) || value_140 + value_141 >= 2560)
                            break;
                        *(uint16 *)(value_142 + 2 * value_141) =
                            value_141 + *(uint16 *)(current_item_group_start_offsets_2 + 2 * value_143);
                        ++value_141;
                    }
                    value_364 += value_141;
                    current_item_name_strings = (uint32 *)current_worn_item_buffer_9;
                    ++value_111;
                }
                value_109 = value_363;
            LABEL_579:
                current_item_group_fill_counts_2 = item_group_fill_counts;
                current_brand_group_start_offsets = brand_group_start_offsets;
                current_brand_group_sizes_2 = brand_group_sizes;
                current_brand_group_name_ids_2 = brand_group_name_ids;
                current_worn_item_buffer_9 = (uint64)current_item_name_strings;
                value_144 = category_name_offsets[value_109];
                vector_52.m128_u64[0] = item_group_fill_counts;
                value_358 = value_144;
                LOW32(value_145) = value_105 - value_144;
                value_360 = value_105 - value_144;
                while ((uint32)(value_145 + 1) > 2) {
                    value_145 = (uint32)((int)value_145 / 2);
                    value_146 = value_358;
                    vector_55.m128_u64[0] = value_145;
                    current_item_name_offsets_2 = value_145 + value_358;
                    value_147 = (int)value_145 + (int)value_358;
                    LOW32(current_item_name_offsets_8) = value_145 + value_358;
                    while (value_147 < (int64)pointer_30) {
                        value_148 = *(uint16 *)(current_brand_group_start_offsets + 2 * value_147);
                        value_149 = *(uint16 *)(current_brand_group_sizes_2 + 2 * value_147);
                        value_150 = *(uint16 *)(current_item_group_fill_counts_2 + 2 * value_147);
                        *(uint64 *)&wide_9 = value_147;
                        text_9 = 0;
                        value_151 = value_146;
                        LOW32(value_365) = value_146;
                        LOW16(current_item_info_records_4) = value_148;
                        value_152 = *(uint16 *)(current_brand_group_name_ids_2 + 2 * value_147);
                        LOW16(value_362) = value_149;
                        LOW16(item_slot_unless_special_4) = value_150;
                        value_153 = value_152;
                        text_10 = (char *)current_item_name_strings + value_152;
                        LOW16(current_chosen_variant_value_4) = value_153;
                        vector_56.m128_u64[0] = (uint64)text_10;
                        if (value_153 >= 0)
                            text_9 = text_10;
                        vector_57.m128_u64[0] = (uint64)text_9;
                        while (1) {
                            value_154 = value_145 + value_151;
                            if ((int)value_145 + value_151 < current_item_name_offsets_2)
                                break;
                            value_155 = *(int16 *)(current_brand_group_name_ids_2 + 2LL * value_151);
                            if (text_9 && current_item_name_strings != 0 && value_155 >= 0) {
                                current_brand_group_sizes_3 = current_brand_group_sizes_2;
                                current_brand_group_name_ids_3 = current_brand_group_name_ids_2;
                                compare_text_ignoring_case_3 =
                                    compare_text_ignoring_case(vector_56.m128_i64[0], (int64)current_item_name_strings + value_155, -1);
                                current_brand_group_name_ids_2 = current_brand_group_name_ids_3;
                                current_brand_group_sizes_2 = current_brand_group_sizes_3;
                                LOW32(value_145) = vector_55.m128_i32[0];
                                current_item_name_offsets_2 = (int)current_item_name_offsets_8;
                                current_item_group_fill_counts_2 = vector_52.m128_u64[0];
                                text_9 = (char *)vector_57.m128_u64[0];
                                current_item_name_strings = (uint32 *)current_worn_item_buffer_9;
                                if (compare_text_ignoring_case_3 >= 0)
                                    break;
                            } else if (current_item_name_strings != 0 && value_155 >= 0 || text_9 == 0) {
                                break;
                            }
                            *(uint16 *)(current_brand_group_start_offsets + 2LL * value_154) =
                                *(uint16 *)(current_brand_group_start_offsets + 2LL * value_151);
                            *(uint16 *)(current_brand_group_sizes_2 + 2LL * value_154) =
                                *(uint16 *)(current_brand_group_sizes_2 + 2LL * value_151);
                            *(uint16 *)(current_item_group_fill_counts_2 + 2LL * value_154) =
                                *(uint16 *)(current_item_group_fill_counts_2 + 2LL * value_151);
                            value_156 = *(uint16 *)(current_brand_group_name_ids_2 + 2LL * value_151);
                            value_151 -= value_145;
                            *(uint16 *)(current_brand_group_name_ids_2 + 2LL * value_154) = value_156;
                        }
                        *(uint16 *)(current_brand_group_start_offsets + 2LL * value_154) = current_item_info_records_4;
                        *(uint16 *)(current_brand_group_sizes_2 + 2LL * value_154) = value_362;
                        *(uint16 *)(current_item_group_fill_counts_2 + 2LL * value_154) = item_slot_unless_special_4;
                        *(uint16 *)(current_brand_group_name_ids_2 + 2LL * value_154) = current_chosen_variant_value_4;
                        value_147 = wide_9 + 1;
                        value_146 = value_365 + 1;
                    }
                    value_105 = value_361;
                }
                value_157 = value_363;
                category_first_values[value_363] = value_360;
                category_sorted_counts[value_157] = value_364 - category_sorted_starts[value_157];
                current_item_index_built_version_2 = current_item_index_built_version_3;
                value_104 = value_157 + 1;
            }
            if (current_item_index_built_version_2 == item_index_version) {
                category_model_counts = category_count_work_buffer;
                int_2e10f0 = int_2e15b8;
                item_index_build_state = 0;
                ++game_native_call_count;
            }
        }
    }
    if ((!DWORD1(outfits_block_2d1528) ||
         preview_request == *((uint64 *)&preview_item_pair + 1) && LOW32(ymmword_2D1560.m256_f32[6]) != 2) &&
        (uint32)(menu_frame_counter - outfits_int_2e1650) >= 0xF) {
        outfits_int_2e1650 = menu_frame_counter;
        if ((uint32)get_player_position((int128 *)&vector_50, buffer_2) && get_model_hash_by_handle(&vector_50) != listed_ped_model_hash) {
            listed_ped_model_hash = get_model_hash_by_handle(&vector_50);
            game_native_call_count += menu_page_number == 18;
        }
        if (menu_page_number == 23 || menu_page_number == 31 || menu_page_number == 255 || menu_page_number == 68 ||
            menu_page_number == 120) {
            outfit_target_ped_2 = get_outfit_target_ped((int64 *)&vector_50, buffer_2);
            value_159 = 0;
            value_160 = 0;
            if (outfit_target_ped_2) {
                worn_items_3 = read_worn_items(&vector_50, worn_item_buffer);
                value_160 = worn_items_3 & ~(worn_items_3 >> 31);
            }
            value_161 = long_2e10f8;
            current_worn_item_buffer_3 = worn_item_buffer;
            for (i11 = 0; 4LL * value_160 != i11; i11 += 4) {
                value_162 = *(uint32 *)(current_worn_item_buffer_3 + 4 * i11);
                value_29 = AT(uint32, value_161, i11) == value_162;
                AT(uint32, value_161, i11) = value_162;
                value_159 |= !value_29;
            }
            if (value_160 != current_body_type || value_159) {
                ++game_native_call_count;
                current_body_type = value_160;
            }
        }
    }
    if (pending_name_request_count) {
        current_pending_name_request_count = 32;
        if ((uint32)pending_name_request_count < 0x20)
            current_pending_name_request_count = (uint32)pending_name_request_count;
        value_163 = 0;
        for (i12 = 0; i12 != current_pending_name_request_count; ++i12) {
            value_164 = pending_name_requests[i12];
            LOW8(vector_50.m256_f32[0]) = 0;
            is_item_name_incomplete = 0;
            build_clothing_item_name(&vector_50, value_164);
            value_165 = LOW8(vector_50.m256_f32[0]);
            if (is_item_name_incomplete == 0 && LOW8(vector_50.m256_f32[0]) != 0) {
                value_166 = outfits_int_2e1644++;
                pointer_15 = (uint32 *)(item_name_cache + ((value_166 % 0x60) << 6));
                *pointer_15 = 0;
                for (i13 = 0; value_165 && i13 < 0x3B; ++i13) {
                    *((uint8 *)pointer_15 + i13 + 4) = value_165;
                    value_165 = *((uint8 *)vector_50.m256_f32 + i13 + 1);
                }
                while ((int)i13 > 0) {
                    value_167 = (uint32)i13;
                    LOW32(i13) = i13 - 1;
                    if (*((char *)pointer_15 + value_167 + 3) >= -64)
                        goto LABEL_635;
                }
                value_167 = 0;
            LABEL_635:
                ++value_163;
                *((uint8 *)pointer_15 + value_167 + 4) = 0;
                *pointer_15 = value_164;
            }
        }
        pending_name_request_count = 0;
        if (value_163)
            ++game_native_call_count;
    }
    if (!is_model_change_locked) {
        current_outfit_apply_stage = outfit_apply_stage;
        current_pending_character_choice = 0;
        current_outfit_apply_stage_2 = outfit_apply_stage;
        if (!outfit_apply_stage)
            current_pending_character_choice = (uint32)pending_character_choice;
        if (!((uint32)current_pending_character_choice | outfit_apply_stage) || (uint32)outfit_change_busy_state ||
            (uint32)model_change_stage)
            goto LABEL_743;
        if (outfit_apply_stage) {
            value_169 = *(uint64 *)&ymmword_2DE950.m256_f32[2];
            LOW32(buffer_2[0].m256_f32[0]) = outfit_apply_stage;
            *(uint64 *)vector_50.m256_f32 = *(uint64 *)&ymmword_2DE950.m256_f32[2];
            if (!dress_target_mode && *(uint64 *)&ymmword_2DE950.m256_f32[2] && *(uint64 *)ymmword_2DE950.m256_f32 == outfit_apply_stage &&
                does_clothing_item_exist(outfit_apply_stage) && (uint32)is_asset_loaded(value_169)) {
                hold_outfit_assets(0, &vector_50, 1, 1);
                AT(uint8, outfit_load_work_area, 120) = 0;
                item_category_hash_5 = get_item_category_hash(current_outfit_apply_stage);
                if ((uint32)get_category_layer_value(item_category_hash_5))
                    pin_appearance_pack(item_category_hash_5, value_169);
                clear_preview_request();
            } else if (!(uint32)load_outfit_items((uint32 *)buffer_2, 1, 1u, dress_target_mode != 0, 1u)) {
                goto LABEL_743;
            }
        }
        if ((uint32)choose_dress_target_ped())
            goto LABEL_743;
        current_chosen_variant_value = (uint32)chosen_variant_value;
        outfit_apply_stage = 0;
        chosen_variant_value = 0;
        pending_character_choice = 0;
        if (!(uint32)get_outfit_target_ped((int64 *)&wide_8, buffer_1)) {
            text_13 = "No ped to dress";
        LABEL_740:
            text_14 = translate_text(text_13);
            goto LABEL_741;
        }
        item_list = get_look_item_list((uint32 *)&current_outfit_apply_stage_2, &value_359);
        item_list_2 = item_list;
        if ((uint32)current_pending_character_choice) {
            pointer_30 = item_list;
            item_slot_unless_special = current_pending_character_choice - 1;
            current_pending_character_choice_2 = current_pending_character_choice;
        } else {
            item_category_hash_6 = get_item_category_hash(*item_list);
            if (!item_category_hash_6) {
                text_13 = "Unknown item category";
                goto LABEL_740;
            }
            current_pending_character_choice_2 = item_category_hash_6;
            pointer_30 = item_list_2;
            item_slot_unless_special = get_item_slot_unless_special(item_category_hash_6);
        }
        current_pending_character_choice_3 = current_pending_character_choice_2;
        LOW32(current_item_info_records_4) = current_pending_character_choice_2;
        value_171 = 0;
        write_log_line("wd wear %x var %x cat %x", current_outfit_apply_stage, current_chosen_variant_value,
                       current_pending_character_choice_3);
        if ((uint32)item_slot_unless_special < 0xB)
            value_171 = long_2e1548 + 208LL * item_slot_unless_special;
        current_item_name_offsets_8 = (uint32 *)(long_2e1548 + 208LL * item_slot_unless_special);
        vector_57.m128_u64[0] = value_171;
        if ((uint32)current_pending_character_choice) {
            if (!vector_57.m128_u64[0] || !current_item_name_offsets_8[1] ||
                (value_172 = *((uint64 *)current_item_name_offsets_8 + 1), value_172 != get_model_hash_by_handle(&wide_8))) {
                text_14 = translate_text("Nothing to undo here yet");
                set_game_text_translated(text_14);
                goto LABEL_741;
            }
        }
        if (!dress_target_mode)
            save_default_player_outfit();
        call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_51);
        amount_9 = vector_51.m256_f32[0];
        requested_item_hash = LOW32(vector_51.m256_f32[0]);
        if (LOW16(vector_51.m256_f32[0]) == 0xFFFF) {
            text_13 = "No free outfit handle";
            goto LABEL_740;
        }
        *(uint64 *)&wide_3 = wide_8;
        *(uint64 *)vector_51.m256_f32 = 0;
        requested_item_data = (LOW16(amount_9) << 7) + 189818224LL;
        *(uint128 *)vector_53.m256_f32 = wide_8;
        *(uint64 *)&vector_53.m256_f32[4] = LOW32(amount_9);
        call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &vector_53, 3u, &vector_51);
        if ((LOW8(vector_51.m256_f32[0]) & 1) == 0)
            goto LABEL_735;
        capture_and_repair_outfit(&wide_8, requested_item_hash);
        value_173 = LOW8(vector_51.m256_f32[0]) & 1;
        if (value_173 != 0 && current_outfit_apply_stage != 0) {
            remove_incompatible_items(&wide_8, requested_item_hash, current_outfit_apply_stage);
            value_173 = LOW8(vector_51.m256_f32[0]) & 1;
        }
        if (!value_173) {
        LABEL_735:
            text_14 = 0;
            goto LABEL_736;
        }
        current_chosen_variant_value_4 = current_chosen_variant_value;
        pointer_17 = 0;
        value_174 = 0;
        item_slot_unless_special_4 = item_slot_unless_special;
        vector_56.m128_i32[0] = 0;
        value_362 = 0;
        *(uint64 *)&wide_9 = current_pending_character_choice;
        value_175 = AT(uint32, requested_item_data, 76);
        pointer_18 = *(uint32 **)(requested_item_data + 80);
        value_365 = value_175;
        while (1) {
            vector_52.m128_u64[0] = vector_56.m128_u32[0];
            if (!pointer_18 || (uint32)value_175 > 0xFF || value_174 >= value_175) {
                LOW32(current_worn_item_buffer_9) =
                    current_outfit_apply_stage != 0 && (uint32)current_chosen_variant_value_4 == 0 &&
                    do_outfit_items_match(pointer_18, AT(uint32, requested_item_data, 76), 2u, current_outfit_apply_stage);
                item_category_hash_12 = current_item_info_records_4;
                item_slot_unless_special_3 = item_slot_unless_special_4;
                text_28 = 0;
                if ((uint32)current_pending_character_choice) {
                    LOW32(value_320) = value_362;
                } else {
                    LOW32(value_320) = value_362;
                    if ((uint8)current_worn_item_buffer_9) {
                        value_321 = value_359 >= 2 && (uint32)current_item_info_records_4 == -2041904210;
                        value_320 = (value_359 - value_321) & (uint32) ~((value_359 - value_321) >> 31);
                        pointer_29 = &pointer_30[value_321];
                        for (i14 = 0; value_320 != i14; ++i14)
                            LOW32(vector_54.m256_f32[i14]) = pointer_29[i14];
                        if ((uint32)get_category_layer_value(item_category_hash_12)) {
                            if (item_slot_unless_special_3 <= 8 && (value_322 = 386, _bittest(&value_322, item_slot_unless_special_3))) {
                                value_323 = 516;
                                text_28 = 0;
                                value_324 = item_info_records - 20;
                                while (--value_323) {
                                    value_325 = value_324 + 20;
                                    value_29 = AT(uint32, value_324, 20) == item_category_hash_12;
                                    value_324 += 20;
                                    if (value_29) {
                                        item_category_name_2 = get_item_category_name(value_325) - 7;
                                        value_326 = -1;
                                        do {
                                            ++value_326;
                                            value_29 = item_category_name_2[7] == 0;
                                            ++item_category_name_2;
                                        } while (!value_29);
                                        if (value_326 >= 6 && !(uint32)memcmp(item_category_name_2, "Colour", 6u))
                                            goto LABEL_1466;
                                        goto LABEL_1266;
                                    }
                                }
                            } else {
                            LABEL_1466:
                                value_356 = 4;
                                text_28 = 0;
                                while (value_356 != 244) {
                                    value_29 = *(uint32 *)((char *)&data_222860 + value_356) == item_category_hash_12;
                                    value_356 += 24;
                                    if (value_29)
                                        goto LABEL_1293;
                                }
                                text_28 = 0;
                                if (!value_321 && item_category_hash_12 != 1412956220) {
                                    text_28 = translate_text("This part cannot be taken off");
                                    set_game_text_translated(text_28);
                                    *(uint64 *)vector_51.m256_f32 = 0;
                                    LOW32(value_320) = 0;
                                }
                            }
                        } else {
                        LABEL_1266:
                            text_28 = 0;
                        }
                    }
                }
            LABEL_1293:
                vector_55.m128_u64[0] = (uint64)text_28;
                value_331 = (uint32)value_320 & ~((int)value_320 >> 31);
                for (i15 = 0; value_331 != i15; ++i15) {
                    *(uint64 *)vector_53.m256_f32 = (uint32)requested_item_hash;
                    *(uint64 *)&vector_53.m256_f32[2] = LOW32(vector_54.m256_f32[i15]);
                    call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &vector_53, 2u, &vector_51);
                }
                if ((uint32)wide_9) {
                    value_332 = 0;
                    value_333 = vector_52.m128_u64[0];
                    while (value_333 != value_332) {
                        *(uint64 *)vector_53.m256_f32 = (uint32)requested_item_hash;
                        *(uint64 *)&vector_53.m256_f32[2] = LOW32(buffer_2[0].m256_f32[2 * value_332]);
                        call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &vector_53, 2u, &vector_51);
                        ++value_332;
                    }
                    for (i16 = 0;; ++i16) {
                        value_334 = *current_item_name_offsets_8;
                        if (i16 >= value_334)
                            break;
                        *(uint64 *)vector_53.m256_f32 = (uint32)requested_item_hash;
                        value_335 = (uint64) * (uint32 *)(vector_57.m128_u64[0] + 8 * i16 + 20) << 32;
                        if (!*(uint32 *)(vector_57.m128_u64[0] + 8 * i16 + 20))
                            value_335 = 0x44E21C9000000000LL;
                        *(uint64 *)&vector_53.m256_f32[2] = *(uint32 *)(vector_57.m128_u64[0] + 8 * i16 + 16) | value_335;
                        call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &vector_53, 2u, &vector_51);
                    }
                    write_log_line("wd undo group %d: %d off, %d back", item_slot_unless_special_4, vector_56.m128_i32[0], value_334);
                    *(uint64 *)vector_51.m256_f32 = 1;
                } else if (!(uint8)current_worn_item_buffer_9) {
                    current_chosen_variant_value_2 = current_chosen_variant_value_4;
                    text_29 = (uint8 *)vector_55.m128_u64[0];
                    value_339 = 0;
                    value_340 = AT(uint64, requested_item_data, 80);
                    value_341 = AT(uint32, requested_item_data, 76);
                    while (value_340 && (uint32)value_341 <= 0xFF && value_339 < value_341 && value_339 < 0x40) {
                        *(uint64 *)&vector_50.m256_f32[2 * value_339] = *(uint64 *)(value_340 + 8 * value_339);
                        ++value_339;
                    }
                    current_chosen_variant_value_3 = 1155669136;
                    if ((uint32)current_chosen_variant_value_2)
                        current_chosen_variant_value_3 = current_chosen_variant_value_2;
                    current_worn_item_buffer_9 = (uint32)current_outfit_apply_stage_2;
                    are_model_components_ready_2 =
                        are_model_components_ready(requested_item_hash, current_outfit_apply_stage_2, current_chosen_variant_value_3);
                    *(uint64 *)vector_51.m256_f32 = are_model_components_ready_2;
                    if (!are_model_components_ready_2)
                        text_29 = translate_text("The game refused the outfit");
                    value_342 = 0;
                    vector_55.m128_u64[0] = (uint64)text_29;
                    value_343 = AT(uint64, requested_item_data, 80);
                    while (value_339 != value_342) {
                        if (!value_343)
                            goto LABEL_1382;
                        value_344 = 1;
                        value_345 = 0;
                        value_346 = 0;
                        value_347 = AT(uint32, requested_item_data, 76);
                        while ((uint32)value_347 <= 0xFF && value_346 < value_347 && value_344) {
                            value_344 =
                                *(uint32 *)(value_343 + 4LL * ((uint32)value_345 & 0xFFFFFFFE)) != LOW32(vector_50.m256_f32[2 * value_342]);
                            ++value_346;
                            value_345 += 2;
                        }
                        if (value_344) {
                        LABEL_1382:
                            value_348 = LOW32(vector_50.m256_f32[2 * value_342]);
                            item_category_hash_13 = get_item_category_hash(value_348);
                            item_category_hash_14 = get_item_category_hash(value_348);
                            category_layer_value = get_category_layer_value(item_category_hash_14);
                            write_log_line("wd add %x dropped %x cat %x mand %d", current_worn_item_buffer_9, value_348,
                                           item_category_hash_13, category_layer_value);
                        }
                        ++value_342;
                    }
                }
                text_14 = (uint8 *)vector_55.m128_u64[0];
                value_336 = LOW8(vector_51.m256_f32[0]) & 1;
                if ((LOW8(vector_51.m256_f32[0]) & 1) != 0 && vector_57.m128_u64[0]) {
                    current_item_name_offsets_7 = current_item_name_offsets_8;
                    *current_item_name_offsets_8 = vector_56.m128_i32[0];
                    current_item_name_offsets_7[1] = 1;
                    *((uint64 *)current_item_name_offsets_7 + 1) = get_model_hash_by_handle(&wide_8);
                    copy_memory(current_item_name_offsets_7 + 4, buffer_2, 0xC0u);
                    value_336 = LOW8(vector_51.m256_f32[0]) & 1;
                }
                *(uint64 *)&wide_3 = 0;
                memset(&vector_50, 0, sizeof(vector_50));
                if (value_336) {
                    *(uint64 *)&wide_3 = *(uint64 *)vector_50.m256_f32;
                    vector_49 = vector_50;
                    vector_48 = vector_50;
                    if ((uint8)game_6048470(requested_item_hash, 6, *(double *)vector_50.m256_f32)) {
                        wide_3 = *(uint128 *)requested_item_data;
                        requested_item_key = *(uint128 *)requested_item_data;
                        requested_item_ped = wide_8;
                        write_log_line("wd req: h %x key %x/%x", requested_item_hash, (uint32)requested_item_key,
                                       DWORD2(requested_item_key));
                        outfits_int_2e1514 = 0;
                        is_model_change_locked = 1;
                        break;
                    }
                }
            LABEL_736:
                *(uint64 *)vector_53.m256_f32 = (uint32)requested_item_hash;
                call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_53, 1u, &vector_51);
            LABEL_741:
                pointer_16 = text_14;
            LABEL_742:
                show_refusal_message(pointer_16);
                goto LABEL_743;
            }
            current_worn_item_buffer_9 = (uint64)pointer_17;
            vector_55.m128_u64[0] = value_174;
            value_176 = vector_57.m128_u64[0] != 0;
            value_177 = (uint32)pointer_17 & 0xFFFFFFFE;
            item_category_hash_7 = get_item_category_hash(pointer_18[value_177]);
            if (value_176 && vector_56.m128_i32[0] < 0x18u) {
                item_slot_unless_special_2 = get_item_slot_unless_special(item_category_hash_7);
                LOW32(current_pending_character_choice) = wide_9;
                if (item_slot_unless_special_2 == item_slot_unless_special_4) {
                    value_178 = *(uint64 *)&pointer_18[value_177];
                    ++vector_56.m128_i32[0];
                    *(uint64 *)&buffer_2[0].m256_f32[2 * vector_52.m128_u64[0]] = value_178;
                }
            } else {
                LOW32(current_pending_character_choice) = wide_9;
            }
            if (!(uint32)current_pending_character_choice) {
                if (current_chosen_variant_value_4) {
                    value_179 = value_362;
                    if ((int)value_362 >= 16 || item_category_hash_7 != (uint32)current_item_info_records_4)
                        goto LABEL_706;
                LABEL_705:
                    amount_10 = *(float *)&pointer_18[value_177];
                    value_362 = (uint32)(value_179 + 1);
                    vector_54.m256_f32[value_179] = amount_10;
                    goto LABEL_706;
                }
                is_category_allowed_for_model_2 = is_category_allowed_for_model(item_category_hash_7, current_outfit_apply_stage);
                value_179 = value_362;
                if ((is_category_allowed_for_model_2 & ((int)value_362 < 16)) == 1)
                    goto LABEL_705;
            }
        LABEL_706:
            value_175 = value_365;
            value_174 = vector_55.m128_u64[0] + 1;
            pointer_17 = (uint32 *)(current_worn_item_buffer_9 + 2);
        }
    }
    *(uint64 *)vector_51.m256_f32 = 0;
    *(uint64 *)vector_53.m256_f32 = requested_item_key;
    *(uint64 *)&vector_53.m256_f32[2] = DWORD2(requested_item_key);
    call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &vector_53, 2u, &vector_51);
    if ((LOW8(vector_51.m256_f32[0]) & 1) != 0) {
        if (get_entity_from_handle(&requested_item_ped)) {
            *(uint128 *)vector_50.m256_f32 = requested_item_ped;
            *(uint64 *)&vector_50.m256_f32[4] = requested_item_key;
            *(uint64 *)&wide_3 = 0;
            memset(buffer_2, 0, 32);
            *(uint64 *)&vector_50.m256_f32[6] = DWORD2(requested_item_key);
            value_357 = 0;
            call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, &vector_50, 5u, buffer_2);
            value_170 = LOW8(buffer_2[0].m256_f32[0]);
            last_look_change_frame = menu_frame_counter;
            find_same_look_peer((int128 *)&vector_50);
            value_168 = (value_170 & 1) == 0;
            if (!value_168)
                outfit_settle_until_frame = menu_frame_counter + 45;
        } else {
            value_168 = 1;
        }
    } else {
        value_168 = 1;
        if ((uint32)++outfits_int_2e1514 < 0x12D)
            goto LABEL_743;
    }
    if ((LOW8(vector_51.m256_f32[0]) & 1) != 0) {
        text_11 = "The game refused the outfit";
        if (!get_entity_from_handle(&requested_item_ped))
            text_11 = "The ped is gone";
    } else {
        text_11 = "The outfit did not load";
    }
    text_12 = translate_text(text_11);
    *(uint64 *)vector_53.m256_f32 = (uint32)requested_item_hash;
    call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_53, 1u, &vector_51);
    is_model_change_locked = 0;
    if (menu_page_number == 26 || menu_page_number == 214)
        outfit_refresh_at_frame = menu_frame_counter + 10;
    if (value_168) {
        pointer_16 = text_12;
        goto LABEL_742;
    }
    play_ui_sound(3);
LABEL_743:
    if (outfit_refresh_at_frame && menu_frame_counter - outfit_refresh_at_frame >= 0) {
        outfit_refresh_at_frame = 0;
        value_188 = 1;
        if (menu_page_number != 26)
            value_188 = menu_page_number == 214;
        wardrobe_refresh_state = value_188;
    }
    if (wardrobe_refresh_state) {
        wardrobe_refresh_state = 0;
        wardrobe_entry_count = 0;
        if ((uint32)get_outfit_target_ped((int64 *)&vector_50, buffer_2)) {
            current_recent_item_list = recent_item_list;
            if (*(uint64 *)recent_item_list != *(uint64 *)vector_50.m256_f32) {
                *(uint64 *)recent_item_list = *(uint64 *)vector_50.m256_f32;
                AT(uint32, current_recent_item_list, 8) = 0;
            }
            item_slot_unless_special_4 = -1;
            worn_items_4 = read_worn_items(&vector_50, worn_item_buffer);
            current_recent_item_list_2 = recent_item_list;
            worn_items_5 = worn_items_4;
            value_189 = 0;
            value_190 = 0;
            while (1) {
                value_191 = AT(int, current_recent_item_list_2, 8);
                vector_55.m128_u64[0] = value_190;
                if (value_189 >= worn_items_5 + value_191 || value_190 >= 48)
                    break;
                current_worn_item_buffer_4 = worn_item_buffer;
                value_192 = 0;
                value_193 = 16 * value_189;
                value_194 = value_189 - worn_items_5;
                pointer_19 = (uint32 *)(current_recent_item_list_2 + 8 * (value_189 - worn_items_5) + 12);
                value_195 = value_189 >= worn_items_5;
                if (value_189 < worn_items_5)
                    pointer_19 = (uint32 *)(worn_item_buffer + 16 * value_189);
                value_196 = *pointer_19;
                if (value_189 < worn_items_5) {
                    item_category_hash_11 = *(uint32 *)(worn_item_buffer + 16 * value_189 + 8);
                } else {
                    vector_57.m128_i8[0] = 1;
                    vector_56.m128_u64[0] = value_189 - worn_items_5;
                    value_197 = value_190;
                    item_category_hash_11 = get_item_category_hash(value_196);
                    value_190 = value_197;
                    value_193 = 16 * value_189;
                    value_195 = vector_57.m128_i8[0];
                    value_194 = vector_56.m128_u64[0];
                    current_recent_item_list_2 = recent_item_list;
                    current_worn_item_buffer_4 = worn_item_buffer;
                    value_192 = 0;
                }
                LOW8(value_192) = value_195;
                value_198 = 0;
                current_worn_item_buffer_5 = (uint32 *)current_worn_item_buffer_4;
                for (i17 = 0; value_189 >= worn_items_5 && i17 < worn_items_5 && !value_198; ++i17) {
                    value_198 = *current_worn_item_buffer_5 == value_196;
                    current_worn_item_buffer_5 += 4;
                }
                value_29 = !value_198;
                current_wardrobe_source_data = wardrobe_source_data;
                value_199 = !value_29;
                value_200 = 0;
                pointer_20 = (uint32 *)(wardrobe_source_data + 4);
                while (value_200 < vector_55.m128_i64[0] && !value_199) {
                    value_199 = *pointer_20 == value_196;
                    ++value_200;
                    pointer_20 += 4;
                }
                current_item_info_records = item_info_records;
                for (i18 = 0; i18 != 515; ++i18) {
                    if (*(uint32 *)current_item_info_records == item_category_hash_11) {
                        if (!value_199 && (AT(uint8, current_item_info_records, 19) & 1) == 0) {
                            ++value_190;
                            value_201 = vector_55.m128_u64[0] << 32;
                            for (i19 = wardrobe_source_data + 16 * vector_55.m128_u64[0]; vector_55.m128_u64[0]-- != 0; i19 -= 16) {
                                value_202 = *(uint32 *)(i19 - 16);
                                if (value_202 <= (uint32)i18)
                                    break;
                                *(uint32 *)i19 = value_202;
                                AT(uint64, i19, 4) = *(uint64 *)(i19 - 12);
                                AT(uint32, i19, 12) = *(uint32 *)(i19 - 4);
                                value_201 -= 0x100000000LL;
                            }
                            value_203 = value_201 >> 28;
                            pointer_21 = (uint32 *)(current_worn_item_buffer_4 + value_193 + 4);
                            AT(uint32, current_wardrobe_source_data, value_203) = i18;
                            *(uint32 *)(current_wardrobe_source_data + value_203 + 4) = value_196;
                            if (value_189 >= worn_items_5)
                                pointer_21 = (uint32 *)(current_recent_item_list_2 + 8 * value_194 + 16);
                            *(uint32 *)(current_wardrobe_source_data + value_203 + 8) = *pointer_21;
                            *(uint32 *)(current_wardrobe_source_data + value_203 + 12) = value_192;
                        }
                        break;
                    }
                    current_item_info_records += 20;
                }
                ++value_189;
            }
            value_204 = 0;
            value_205 = 0;
        LABEL_784:
            if (value_204 < vector_55.m128_i64[0] && value_205 <= 47) {
                value_362 = value_204;
                value_206 = 16 * value_204;
                value_207 = AT(uint32, wardrobe_source_data, value_206);
                value_208 = *(uint32 *)(wardrobe_source_data + value_206 + 4);
                current_item_info_records_4 = item_info_records;
                LOW32(wide_9) = value_208;
                value_209 = *(uint32 *)(wardrobe_source_data + value_206 + 8);
                value_210 = 20 * value_207;
                LOW32(value_365) = *(uint32 *)(wardrobe_source_data + value_206 + 12);
                value_211 = *(uint8 *)(item_info_records + 20 * value_207 + 18);
                LOW32(current_item_name_offsets_8) = value_209;
                if (item_slot_unless_special_4 == value_211)
                    goto LABEL_789;
                if (value_205 <= 46) {
                    value_212 = value_205;
                    current_wardrobe_group_data = wardrobe_group_data;
                    ++value_205;
                    value_213 = 48 * value_212;
                    AT(uint32, wardrobe_group_data, value_213) = 0;
                    *(uint64 *)(current_wardrobe_group_data + value_213 + 36) = 0;
                    *(uint32 *)(current_wardrobe_group_data + value_213 + 44) = value_211;
                    wardrobe_entry_values[value_212] = 0;
                    wardrobe_entry_offsets[value_212] = 0;
                    item_slot_unless_special_4 = value_211;
                LABEL_789:
                    if ((uint32)value_365)
                        value_214 = 0;
                    else
                        value_214 = game_82DEB0(GAME_E95FB08, (uint32)wide_9);
                    current_item_info_records_4 += value_210;
                    value_215 = 0;
                    value_216 = 48LL * value_205;
                    vector_57.m128_u64[0] = value_205;
                    value_217 = 0;
                    vector_56.m128_u64[0] = value_216;
                    while (value_214 && value_217 < 8) {
                        value_218 = vector_56.m128_u64[0] + wardrobe_group_data;
                        pointer_22 = *(uint32 **)(value_214 + 16);
                        value_219 = AT(uint32, value_214, 12);
                        for (i20 = 0; pointer_22 && value_219 <= 0x3F && i20 < value_219 && value_215 <= 7; ++i20) {
                            value_220 = 0;
                            for (i21 = 0; (value_215 & ~(value_215 >> 31)) != i21; ++i21) {
                                value_221 = *(uint32 *)(value_218 + 4 * i21 + 4) == *pointer_22;
                                value_220 |= value_221;
                            }
                            if (!value_220) {
                                value_222 = value_215++;
                                *(uint32 *)(value_218 + 4 * value_222 + 4) = *pointer_22;
                            }
                            pointer_22 += 46;
                        }
                        value_223 = AT(uint32, value_214, 4);
                        if ((uint32)value_223)
                            value_214 = game_82DEB0(GAME_E95FB08, value_223);
                        else
                            value_214 = 0;
                        ++value_217;
                    }
                    if (value_215 < 2) {
                        current_item_name_offsets_4 = (int)current_item_name_offsets_8;
                        if (!(uint32)current_item_name_offsets_8)
                            current_item_name_offsets_4 = 1155669136;
                        *(uint32 *)(wardrobe_group_data + vector_56.m128_u64[0] + 4) = current_item_name_offsets_4;
                        value_215 = 1;
                    }
                    value_224 = 160 * vector_57.m128_u64[0];
                    value_225 = 0;
                    value_226 = 0;
                    vector_52.m128_u64[0] = (uint32)value_215;
                    while (1) {
                        if ((uint32)value_215 < 2 || value_226 >= vector_52.m128_u64[0]) {
                            value_233 = value_365;
                            current_wardrobe_group_data_3 = wardrobe_group_data;
                            value_234 = vector_56.m128_u64[0];
                            current_item_info_records_2 = current_item_info_records_4;
                            current_worn_item_buffer_9 = value_225;
                            *(uint32 *)(wardrobe_group_data + vector_56.m128_u64[0]) = wide_9;
                            *(uint32 *)(current_wardrobe_group_data_3 + value_234 + 36) = value_215;
                            *(uint32 *)(current_wardrobe_group_data_3 + value_234 + 40) = value_233;
                            value_235 = 96 * vector_57.m128_u64[0];
                            *(uint32 *)(current_wardrobe_group_data_3 + value_234 + 44) = AT(uint8, current_item_info_records_2, 18);
                            current_wardrobe_name_table = wardrobe_name_table;
                            text_16 = wardrobe_name_table + value_235 + 8LL * (value_233 == 0) + 13;
                            item_category_name = get_item_category_name(current_item_info_records_2);
                            text_17 = translate_text(item_category_name);
                            utf8_string_2 = copy_utf8_string(current_wardrobe_name_table + value_235, text_16, text_17);
                            text_18 = ": ";
                            if (value_233)
                                text_18 = translate_text(" (off): ");
                            utf8_string_3 = copy_utf8_string(utf8_string_2, current_wardrobe_name_table + value_235 + 23, text_18);
                            is_item_name_incomplete = 0;
                            build_clothing_item_name(utf8_string_3, wide_9);
                            if (is_item_name_incomplete != 0 && outfit_refresh_at_frame == 0 && (uint32)wardrobe_page_age < 3) {
                                ++wardrobe_page_age;
                                outfit_refresh_at_frame = menu_frame_counter + 15;
                            }
                            value_236 = vector_57.m128_u64[0];
                            current_worn_item_buffer_7 = current_worn_item_buffer_9;
                            wardrobe_entry_values[vector_57.m128_u64[0]] = current_worn_item_buffer_9;
                            wardrobe_entry_offsets[value_236] = current_worn_item_buffer_7;
                            value_205 = value_236 + 1;
                            value_204 = value_362 + 1;
                            goto LABEL_784;
                        }
                        current_worn_item_buffer_9 = value_224;
                        shop_item_label =
                            get_shop_item_label(*(uint32 *)(vector_56.m128_u64[0] + wardrobe_group_data + 4 * value_226 + 4), &vector_54);
                        value_227 = long_2e1858 + 160 * vector_57.m128_u64[0] + 20 * value_226;
                        if (shop_item_label == 0 && LOW32(vector_54.m256_f32[0]) == 1 && (uint32)wardrobe_page_age < 3)
                            break;
                        if (!shop_item_label)
                            goto LABEL_824;
                        current_worn_item_buffer_6 = current_worn_item_buffer_9;
                        value_228 = 0;
                        for (i22 = (char *)(current_worn_item_buffer_9 + long_2e1858);; i22[value_228++] = value_229) {
                            value_229 = AT(uint8, shop_item_label, value_228);
                            if (!value_229 || value_228 > 0x12)
                                break;
                        }
                        i22[value_228] = 0;
                        current_wardrobe_group_data_2 = wardrobe_group_data;
                    LABEL_829:
                        value_232 = vector_56.m128_u64[0] + current_wardrobe_group_data_2;
                        current_item_name_offsets_5 = (int)current_item_name_offsets_8;
                        *(uint64 *)(long_2e1868 + (vector_57.m128_u64[0] << 6) + 8 * value_226) = value_227;
                        if (*(uint32 *)(value_232 + 4 * value_226 + 4) == current_item_name_offsets_5)
                            value_225 = (uint32)value_226;
                        ++value_226;
                        value_224 = current_worn_item_buffer_6 + 20;
                    }
                    ++wardrobe_page_age;
                    outfit_refresh_at_frame = menu_frame_counter + 15;
                LABEL_824:
                    text_15 = translate_text("Variant ");
                    utf8_string = copy_utf8_string(value_227, value_227 + 15, text_15);
                    current_wardrobe_group_data_2 = wardrobe_group_data;
                    value_230 = wardrobe_group_data + vector_56.m128_u64[0];
                    for (i23 = 12; i23 >= 0; i23 -= 4) {
                        value_231 = *(uint32 *)(value_230 + 4 * value_226 + 4) >> i23;
                        *utf8_string++ = a0123456789abcd_1[value_231 & 0xF];
                    }
                    current_worn_item_buffer_6 = current_worn_item_buffer_9;
                    *utf8_string = 0;
                    goto LABEL_829;
                }
                value_205 = 47;
            }
            wardrobe_entry_count = value_205;
        }
        ++game_native_call_count;
    } else {
        current_wardrobe_group_data_4 = (int *)wardrobe_group_data;
        value_237 = 0;
        for (i24 = 0; (menu_page_number == 26 || menu_page_number == 214) && !outfit_apply_stage && i24 < wardrobe_entry_count; ++i24) {
            if (wardrobe_entry_offsets[value_237] != wardrobe_entry_values[value_237] && (int)wardrobe_entry_offsets[value_237] >= 0 &&
                wardrobe_entry_offsets[value_237] < current_wardrobe_group_data_4[9]) {
                wardrobe_entry_values[value_237] = wardrobe_entry_offsets[value_237];
                chosen_variant_value = current_wardrobe_group_data_4[wardrobe_entry_offsets[value_237] + 1];
                outfit_apply_stage = *current_wardrobe_group_data_4;
                break;
            }
            ++value_237;
            current_wardrobe_group_data_4 += 12;
        }
    }
    if (outfit_settle_until_frame) {
        if (menu_frame_counter - outfit_settle_until_frame >= 0 && !outfit_apply_stage && !(uint32)outfit_change_busy_state &&
            !(uint32)model_change_stage) {
            outfit_settle_until_frame = 0;
            *(uint64 *)&wide_3 = 0;
            memset(&vector_53, 0, sizeof(vector_53));
            if ((uint32)get_player_position((int128 *)&vector_51, &wide_8)) {
                if (previous_player_ped_handle == 0) {
                    if (is_character_change_running()) {
                        write_log_line("look not committed: Soft swap on (the body's items never go into Jason's / Lucia's record)", 0.0);
                    } else {
                        entity_8 = get_entity_from_handle(&vector_51);
                        if (entity_8)
                            value_292 = AT(uint64, entity_8, 32);
                        else
                            value_292 = 0;
                        if ((uint32)is_valid_pointer(value_292)) {
                            value_293 = AT(uint64, value_292, 96);
                            if (value_293 == 0x6B13B6B43F959856LL || value_293 == 0xFBF1DAE41545B75DLL) {
                                protagonist_model_key_3 = get_protagonist_model_key(value_293);
                                if (protagonist_model_key_3) {
                                    protagonist_model_key_4 = protagonist_model_key_3;
                                    text_22 = "Lucia";
                                    if (protagonist_model_key_3 == 120274932)
                                        text_22 = "Jason";
                                    value_294 = 0;
                                    *(uint64 *)&wide_9 = protagonist_model_key_3;
                                    vector_52.m128_u64[0] = (uint64)text_22;
                                    while (value_294 != 2) {
                                        call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_53);
                                        amount_14 = vector_53.m256_f32[0];
                                        if (LOW16(vector_53.m256_f32[0]) == 0xFFFF)
                                            break;
                                        *(uint64 *)&wide_3 = *(uint64 *)vector_51.m256_f32;
                                        *(uint64 *)vector_53.m256_f32 = 0;
                                        LOW32(current_item_name_offsets_8) = value_294;
                                        current_worn_item_buffer_9 = LOW32(amount_14);
                                        *(uint128 *)vector_54.m256_f32 = *(uint128 *)vector_51.m256_f32;
                                        *(uint64 *)&vector_54.m256_f32[4] = LOW32(amount_14);
                                        call_native_guarded(NATIVE_COPY_APPEARANCE_OF_PED_TO_OUTFIT_COLLECTION, &vector_54, 3u, &vector_53);
                                        value_295 = 0;
                                        vector_55.m128_u64[0] = LOW8(vector_53.m256_f32[0]) & 1;
                                        if ((LOW8(vector_53.m256_f32[0]) & 1) != 0) {
                                            value_296 = *(uint64 *)((LOW16(amount_14) << 7) + 0xB5065C0LL);
                                            value_297 = *(uint32 *)((LOW16(amount_14) << 7) + 0xB5065BCLL);
                                            worn_items_6 = read_worn_items(&vector_51, worn_item_buffer);
                                            current_worn_item_buffer_8 = current_worn_item_buffer_9;
                                            value_298 = 0;
                                            vector_56.m128_u64[0] = worn_items_6 & (uint32) ~(worn_items_6 >> 31);
                                            while (value_298 != vector_56.m128_u64[0]) {
                                                if ((uint32)get_category_layer_value(*(uint32 *)(worn_item_buffer + 16 * value_298 + 8))) {
                                                    pointer_27 = (uint32 *)(worn_item_buffer + 16 * value_298);
                                                    if (!value_296)
                                                        goto LABEL_1093;
                                                    value_299 = 1;
                                                    value_300 = 0;
                                                    for (i25 = 0; (uint32)value_297 <= 0xFF && i25 < value_297 && value_299; ++i25) {
                                                        value_299 =
                                                            *(uint32 *)(value_296 + 4LL * ((uint32)value_300 & 0xFFFFFFFE)) != *pointer_27;
                                                        value_300 += 2;
                                                    }
                                                    if (value_299) {
                                                    LABEL_1093:
                                                        value_301 = *pointer_27;
                                                        value_302 = pointer_27[1];
                                                        value_303 = pointer_27[2];
                                                        vector_57.m128_u64[0] = value_302;
                                                        does_clothing_item_exist_2 = does_clothing_item_exist(value_301);
                                                        value_304 = value_301;
                                                        current_worn_item_buffer_8 = current_worn_item_buffer_9;
                                                        write_log_line("look commit dropped %x/%x cat %x (in map: %d)", value_304,
                                                                       vector_57.m128_i32[0], value_303, does_clothing_item_exist_2);
                                                    }
                                                }
                                                ++value_298;
                                            }
                                            *(uint64 *)vector_53.m256_f32 = 0;
                                            protagonist_model_key_4 = wide_9;
                                            *(uint64 *)vector_54.m256_f32 = wide_9;
                                            *(uint64 *)&vector_54.m256_f32[2] = current_worn_item_buffer_8;
                                            *(uint64 *)&vector_54.m256_f32[4] = 1035335258;
                                            call_native_guarded(NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT, &vector_54, 3u,
                                                                &vector_53);
                                            value_295 = LOW8(vector_53.m256_f32[0]) & 1;
                                        }
                                        *(uint64 *)vector_54.m256_f32 = current_worn_item_buffer_9;
                                        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_54, 1u, &vector_53);
                                        value_305 = vector_55.m128_u64[0];
                                        write_log_line("body shape: look committed to %s: copy %d set %d",
                                                       (const char *)vector_52.m128_u64[0], vector_55.m128_i32[0], value_295);
                                        if (value_295) {
                                            *(uint64 *)&wide_3 = 0;
                                            protagonist_model_key_5 = protagonist_model_key_4;
                                            *(uint128 *)vector_50.m256_f32 = protagonist_model_key_4;
                                            memset(buffer_2, 0, 32);
                                            call_native_guarded(NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH, &vector_50, 2u, buffer_2);
                                            if (LOW32(buffer_2[0].m256_f32[0]) == 2636536077LL) {
                                                call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_2);
                                                amount_19 = buffer_2[0].m256_f32[0];
                                                if (LOW16(buffer_2[0].m256_f32[0]) != 0xFFFF) {
                                                    *(uint64 *)&wide_3 = *(uint64 *)vector_51.m256_f32;
                                                    *(uint64 *)buffer_2[0].m256_f32 = 0;
                                                    value_317 = LOW32(amount_19);
                                                    *(uint128 *)vector_50.m256_f32 = *(uint128 *)vector_51.m256_f32;
                                                    *(uint64 *)&vector_50.m256_f32[4] = LOW32(amount_19);
                                                    call_native_guarded(GAME_6BB4460, &vector_50, 3u, buffer_2);
                                                    value_318 = LOW8(buffer_2[0].m256_f32[0]) & 1;
                                                    if ((LOW8(buffer_2[0].m256_f32[0]) & 1) != 0) {
                                                        *(uint64 *)vector_50.m256_f32 = protagonist_model_key_5;
                                                        *(uint64 *)&vector_50.m256_f32[2] = value_317;
                                                        *(uint64 *)&vector_50.m256_f32[4] = 2636536077LL;
                                                        *(uint64 *)buffer_2[0].m256_f32 = 0;
                                                        call_native_guarded(NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT, &vector_50,
                                                                            3u, buffer_2);
                                                        value_319 = LOW8(buffer_2[0].m256_f32[0]) & 1;
                                                    } else {
                                                        value_319 = 0;
                                                    }
                                                    *(uint64 *)vector_50.m256_f32 = value_317;
                                                    call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_50, 1u, buffer_2);
                                                    write_log_line("outfit: clothes committed: copy %d set %d", value_318, value_319);
                                                }
                                            } else {
                                                write_log_line("outfit: clothes not committed (active slot %x is not the own outfit)",
                                                               LOW32(buffer_2[0].m256_f32[0]));
                                            }
                                            break;
                                        }
                                        current_item_name_offsets_6 = (int)current_item_name_offsets_8;
                                        if (!value_305)
                                            break;
                                        *(uint64 *)vector_53.m256_f32 = 0;
                                        *(uint64 *)vector_54.m256_f32 = protagonist_model_key_4;
                                        *(uint64 *)&vector_54.m256_f32[2] = 1035335258;
                                        call_native_guarded(NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT, &vector_54, 2u, &vector_53);
                                        if (LOW32(vector_53.m256_f32[0]) != -1)
                                            break;
                                        call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_53);
                                        *(uint64 *)vector_54.m256_f32 = protagonist_model_key_4;
                                        *(uint128 *)&vector_54.m256_f32[2] = LOW32(vector_53.m256_f32[0]);
                                        call_native_guarded(GAME_6BB19B0, &vector_54, 3u, &vector_53);
                                        value_294 = current_item_name_offsets_6 + 1;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    if (!wardrobe_rebuild_flags) {
        value_239 = 0;
        value_240 = 0;
        for (i26 = 0; menu_page_number == 27 && !outfit_apply_stage && i26 <= 0x26; ++i26) {
            value_241 = *(uint32 *)((char *)&wardrobe_slot_values + value_239 * 4);
            value_242 = value_239 == 0;
            value_243 = value_241 - value_242;
            if (value_241 != outfits_data_2e1920[value_239] && value_241 - value_242 >= 0 && value_243 < wardrobe_slot_counts[value_239]) {
                outfits_data_2e1920[value_239] = value_241;
                chosen_variant_value = 1155669136;
                outfit_apply_stage = *(uint32 *)(value_240 + wardrobe_action_table + 4LL * (uint32)value_243);
                outfit_settle_until_frame = menu_frame_counter + 45;
                goto LABEL_879;
            }
            value_240 += 128;
            ++value_239;
        }
        goto LABEL_879;
    }
    *(uint64 *)&wide_3 = 0;
    memset(buffer_2, 0, 32);
    game_global_pointer_4 = read_game_global_pointer(GAME_E0DBCB0);
    game_global_pointer_5 = game_global_pointer_4;
    if (game_global_pointer_4)
        value_238 = AT(uint64, game_global_pointer_4, 32);
    else
        value_238 = 0;
    value_244 = (*(uint64 *)GAME_E95FB28);
    value_245 = (*(uint64 *)GAME_E95FB20);
    if (value_238 == 0 || (*(uint64 *)GAME_E95FB18) == 0 || (*(uint64 *)GAME_E95FB28) == 0 || (*(uint64 *)GAME_E95FB20) >= 0x10001u ||
        (vector_57.m128_u64[0] = (*(uint64 *)GAME_E95FB18), !(uint32)get_player_position((int128 *)&vector_53, &vector_51))) {
        for (i27 = 0; i27 != 39; ++i27)
            wardrobe_slot_counts[i27] = 0;
        outfits_int_2e1b0c = 0;
    LABEL_878:
        wardrobe_rebuild_flags = 0;
        ++game_native_call_count;
        goto LABEL_879;
    }
    *(uint64 *)vector_50.m256_f32 = game_global_pointer_5;
    *(uint64 *)&vector_50.m256_f32[2] = value_238;
    *(uint64 *)&vector_50.m256_f32[4] = vector_57.m128_u64[0];
    *(uint64 *)&vector_50.m256_f32[6] = value_244;
    current_worn_item_buffer_9 = value_245;
    value_357 = value_245;
    if (!(uint32)memcmp(&vector_50, &wardrobe_work_vector, 0x28u)) {
        value_246 = outfits_int_2e1b0c;
        if (outfits_int_2e1b0c)
            goto LABEL_897;
    } else {
        outfits_int_2e1b0c = 0;
        outfits_long_2e1b30 = value_357;
        wardrobe_work_vector = vector_50;
    }
    *(uint64 *)&wide_3 = 0;
    value_246 = 0;
    *(uint128 *)&ymmword_2E1AD0.m256_f32[7] = 0u;
    data_2e1afc = 0u;
    *(uint128 *)ymmword_2E1AD0.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E1AD0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2E1AB0.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E1AB0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2E1A90.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E1A90.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2E1A70.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E1A70.m256_f32[4] = 0u;
LABEL_897:
    value_250 = 472588819;
    value_251 = vector_57.m128_u64[0];
    pointer_23 = &outfits_block_2e1a70;
    if ((AT(uint8, value_238, 660) & 4) == 0)
        value_250 = 1830115867;
    LOW32(current_item_name_offsets_8) = value_250;
    vector_55.m128_i32[0] = ((uint32)current_worn_item_buffer_9 >> 2) + value_246 + 1;
    value_252 = 208LL * value_246 + value_244;
    while (value_246 < (uint32)current_worn_item_buffer_9 && value_246 < vector_55.m128_i32[0]) {
        value_253 = 0;
        vector_56.m128_u64[0] = value_252;
        while (value_253 != 16) {
            if (AT(char, value_252, value_253) >= 0) {
                value_254 = 0;
                value_255 = 0;
                value_256 = value_251 + 88LL * *(uint32 *)(value_252 + 12 * value_253 + 20);
                value_257 = AT(uint32, value_256, 24);
                LOW32(wide_8) = 0;
                while (1) {
                    if (value_255 == 39)
                        goto LABEL_917;
                    if (value_257 == outfits_data_268390[value_255])
                        break;
                    ++value_255;
                    value_254 += 256;
                }
                if (value_255 * 4) {
                    value_258 = LOW32(pointer_23->m256_f32[value_255]);
                    if (value_258 >= 32)
                        goto LABEL_917;
                    pointer_24 = (Vec256 *)((char *)pointer_23 + value_255 * 4);
                LABEL_912:
                    value_259 = *(uint64 *)(value_252 + 12 * value_253 + 16);
                    value_260 = long_2e1b38 + 8LL * value_258;
                    LOW32(pointer_24->m256_f32[0]) = value_258 + 1;
                    AT(uint64, value_254, value_260) = value_259;
                    goto LABEL_917;
                }
                pointer_25 = pointer_23;
                item_property = (uint32 *)find_item_property(value_256, -99125608, &wide_8);
                pointer_23 = pointer_25;
                value_252 = vector_56.m128_u64[0];
                value_251 = vector_57.m128_u64[0];
                value_258 = LOW32(ymmword_2E1A70.m256_f32[0]);
                if (LOW_INT32(ymmword_2E1A70.m256_f32[0]) < 32) {
                    if (item_property) {
                        if ((uint32)wide_8) {
                            pointer_24 = pointer_23;
                            if (*item_property == (uint32)current_item_name_offsets_8)
                                goto LABEL_912;
                        }
                    }
                }
            }
        LABEL_917:
            ++value_253;
        }
        value_252 += 208LL;
        value_246 = ++outfits_int_2e1b0c;
    }
    if (value_246 >= (uint32)current_worn_item_buffer_9) {
        outfits_int_2e1b0c = 0;
        current_wardrobe_action_table = wardrobe_action_table;
        value_261 = long_2e1b40;
        current_item_info_records_3 = item_info_records;
        value_262 = 0;
        value_263 = long_2e1b38 + 8;
        vector_57.m128_u64[0] = long_2e1b38;
        while (value_262 != 39) {
            vector_56.m128_u64[0] = value_263;
            value_264 = vector_57.m128_u64[0] + (value_262 << 8);
            value_265 = LOW_INT32(ymmword_2E1A70.m256_f32[value_262]);
            value_266 = value_263;
            for (i28 = 1; i28 < value_265; ++i28) {
                value_267 = *(uint64 *)(value_264 + 8 * i28);
                for (i29 = 0; i29 + i28; --i29) {
                    value_268 = *(uint64 *)(value_266 + 8 * i29 - 8);
                    if (value_268 <= value_267)
                        break;
                    *(uint64 *)(value_266 + 8 * i29) = value_268;
                }
                *(uint64 *)(value_266 + 8 * i29) = value_267;
                value_266 += 8;
            }
            value_269 = 19;
            for (i30 = 0; ((uint32)value_265 & ~((int)value_265 >> 31)) != i30; ++i30) {
                if (value_262) {
                    if ((uint32)value_265 == 21) {
                        value_270 = i30 - 11;
                        if (i30 == 10)
                            value_270 = 20;
                        if (i30 < 0xA)
                            value_270 = value_269;
                    } else {
                        value_271 = i30;
                        if (!i30)
                            value_271 = value_265;
                        value_270 = value_271 - 1;
                    }
                } else {
                    value_270 = i30;
                }
                --value_269;
                *(uint32 *)(current_wardrobe_action_table + 4 * i30) = *(uint32 *)(value_264 + 8LL * value_270);
            }
            outfits_data_2e1920[value_262] = -1;
            *(uint64 *)(value_261 + 8 * value_262) = 0;
            value_272 = outfits_data_268390[value_262];
            value_273 = 8;
            value_274 = vector_56.m128_u64[0];
            while (value_273 != 10308) {
                if (*(uint32 *)(current_item_info_records_3 + value_273 - 8) == value_272)
                    *(uint64 *)(value_261 + 8 * value_262) = &aHair[AT(uint32, current_item_info_records_3, value_273)];
                value_273 += 20;
            }
            ++value_262;
            value_263 = value_274 + 256;
            current_wardrobe_action_table += 128;
        }
        value_275 = 0;
        call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_2);
        amount_11 = buffer_2[0].m256_f32[0];
        if (LOW16(buffer_2[0].m256_f32[0]) != 0xFFFF) {
            *(uint64 *)&wide_3 = *(uint64 *)vector_53.m256_f32;
            value_276 = LOW32(buffer_2[0].m256_f32[0]);
            *(uint64 *)buffer_2[0].m256_f32 = 0;
            value_277 = LOW16(amount_11) << 7;
            *(uint128 *)vector_54.m256_f32 = *(uint128 *)vector_53.m256_f32;
            *(uint64 *)&vector_54.m256_f32[4] = LOW32(amount_11);
            call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &vector_54, 3u, buffer_2);
            value_278 = AT(uint32, value_277, GAME_B5065BC);
            if (value_278 <= 0xFF && (LOW8(buffer_2[0].m256_f32[0]) & 1) != 0) {
                value_279 = AT(uint64, value_277, GAME_B5065C0);
                if (value_279) {
                    current_wardrobe_action_table_2 = wardrobe_action_table;
                    for (i31 = 0; i31 != value_278; ++i31) {
                        current_wardrobe_action_table_3 = current_wardrobe_action_table_2;
                        for (i32 = 0; i32 != 39; ++i32) {
                            value_280 = LOW32(ymmword_2E1A70.m256_f32[i32]) & (uint32) ~(LOW_INT32(ymmword_2E1A70.m256_f32[i32]) >> 31);
                            for (i33 = 0; value_280 != i33; ++i33) {
                                if (*(uint32 *)(current_wardrobe_action_table_3 + 4 * i33) == *(uint32 *)(value_279 + 8 * i31))
                                    outfits_data_2e1920[i32] = (i32 == 0) + (uint32)i33;
                            }
                            current_wardrobe_action_table_3 += 128;
                        }
                    }
                }
            }
            *(uint64 *)vector_54.m256_f32 = value_276;
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_54, 1u, buffer_2);
        }
        while (value_275 != 39) {
            value_286 = outfits_data_2e1920[value_275];
            if (value_286 < 0) {
                value_286 = 1;
                if (value_275 * 4) {
                    value_286 = 0;
                    if (LOW32(ymmword_2E1A70.m256_f32[value_275]) == 21)
                        value_286 = 10;
                }
                outfits_data_2e1920[value_275] = value_286;
            }
            *(uint32 *)((char *)&wardrobe_slot_values + value_275 * 4) = value_286;
            wardrobe_slot_counts[value_275] = LOW32(ymmword_2E1A70.m256_f32[value_275]);
            ++value_275;
        }
        goto LABEL_878;
    }
LABEL_879:
    if (menu_page_number != 19) {
        outfits_byte_2e1b4c = 0;
        goto LABEL_888;
    }
    if (!outfit_apply_stage && !is_redress_pending && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
        (uint32)get_player_position((int128 *)&vector_54, &vector_53)) {
        game_global_pointer_6 = read_game_global_pointer(GAME_E0DBCB0);
        if (game_global_pointer_6)
            value_247 = AT(uint64, game_global_pointer_6, 32);
        else
            value_247 = 0;
        if ((uint32)is_valid_pointer(value_247))
            value_281 = AT(uint64, value_247, 96);
        else
            value_281 = 0;
        if (outfits_byte_2e1b4c) {
            current_preview_variant_wanted = preview_variant_wanted;
            if (preview_variant_setting != preview_variant_wanted && !preview_stage) {
                current_preview_variant_setting = preview_variant_setting;
                preview_variant_wanted = preview_variant_setting;
                if (preview_variant_setting || (current_preview_variant_setting = outfits_int_2e1b48) != 0) {
                    chosen_variant_value = 1155669136;
                    outfit_apply_stage = outfits_data_268460[current_preview_variant_setting - 1];
                LABEL_975:
                    outfit_settle_until_frame = menu_frame_counter + 45;
                    goto LABEL_888;
                }
                if (!(uint32)current_preview_variant_wanted)
                    goto LABEL_975;
                request_remove_clothing_item((int128 *)&vector_54, outfits_data_268460[current_preview_variant_wanted - 1]);
            }
        } else {
            *(uint64 *)&wide_3 = 0;
            outfits_byte_2e1b4c = 1;
            value_282 = 0;
            memset(&vector_50, 0, sizeof(vector_50));
            call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_50);
            amount_12 = vector_50.m256_f32[0];
            if (LOW16(vector_50.m256_f32[0]) != 0xFFFF) {
                *(uint64 *)&wide_3 = *(uint64 *)vector_54.m256_f32;
                *(uint64 *)vector_50.m256_f32 = 0;
                *(uint128 *)buffer_2[0].m256_f32 = *(uint128 *)vector_54.m256_f32;
                *(uint64 *)&buffer_2[0].m256_f32[4] = LOW32(amount_12);
                call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, buffer_2, 3u, &vector_50);
                value_282 = 0;
                if ((LOW8(vector_50.m256_f32[0]) & 1) != 0) {
                    value_283 = *(uint64 *)((LOW16(amount_12) << 7) + 0xB5065C0LL);
                    if (value_283) {
                        value_284 = *(uint32 *)((LOW16(amount_12) << 7) + 0xB5065BCLL);
                        value_282 = 0;
                        for (i34 = 0; (uint32)value_284 <= 0xFF && i34 < value_284 && !value_282; ++i34) {
                            value_282 = 0;
                            pointer_26 = outfits_data_268460;
                            value_285 = 0;
                            while (value_285 <= 0x82 && !value_282) {
                                ++value_285;
                                value_282 = 0;
                                if (*pointer_26 == *(uint32 *)(value_283 + 4LL * (uint32)(2 * i34)))
                                    value_282 = value_285;
                                ++pointer_26;
                            }
                        }
                    }
                }
                *(uint64 *)buffer_2[0].m256_f32 = LOW32(amount_12);
                call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, buffer_2, 1u, &vector_50);
            }
            if (value_281 == outfits_long_2e1b50) {
                value_291 = 0;
                if (value_282 != outfits_int_2e1b48)
                    value_291 = value_282;
            } else {
                value_291 = 0;
                outfits_long_2e1b50 = value_281;
                outfits_int_2e1b48 = value_282;
            }
            preview_variant_setting = value_291;
            preview_variant_wanted = value_291;
        }
    }
LABEL_888:
    if (!outfits_byte_2e0f00) {
        outfits_byte_2e0f00 = 1;
        *(uint128 *)buffer_2[0].m256_f32 = (*(uint64 *)0x92000008B0);
        *(uint128 *)vector_54.m256_f32 = (*(uint64 *)0x92000008C0);
        model_hash_3 = get_model_hash_by_handle(buffer_2);
        model_hash_4 = (uint32 *)get_model_hash_by_handle(&vector_54);
        if (model_hash_3 == *(uint64 *)local_player_slot_table || model_hash_3 == AT(uint64, local_player_slot_table, 12)) {
            *(uint64 *)&wide_3 = *(uint64 *)buffer_2[0].m256_f32;
            new_player_ped_handle = *(uint128 *)buffer_2[0].m256_f32;
        } else {
            vector_57.m128_u64[0] = model_hash_3;
            value_248 = 0;
            *(uint128 *)vector_53.m256_f32 = 0u;
            memset(&vector_50, 0, sizeof(vector_50));
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_50);
            *(uint64 *)&wide_3 = *(uint64 *)vector_50.m256_f32;
            *(uint128 *)vector_53.m256_f32 = *(uint128 *)vector_50.m256_f32;
            game_global_pointer_7 = read_game_global_pointer(GAME_E0DBCB0);
            vector_56.m128_u64[0] = get_entity_from_handle(&vector_53);
            if (game_global_pointer_7)
                value_248 = AT(uint64, game_global_pointer_7, 32);
            if ((uint32)is_valid_pointer(value_248))
                value_249 = AT(uint64, value_248, 96);
            else
                value_249 = 0;
            current_worn_item_buffer_9 = (uint64)model_hash_4;
            if (value_249 == *(uint64 *)local_player_slot_table || value_249 == AT(uint64, local_player_slot_table, 12))
                game_global_pointer_7 = 0;
            game_global_pointer_8 = read_game_global_pointer(GAME_E0ECE80);
            value_287 = 0;
            vehicle_seat_occupant = 0;
            if (game_global_pointer_8 != 0 && game_global_pointer_7 != 0) {
                value_288 = AT(uint32, game_global_pointer_8, 12);
                value_287 = 4096;
                if (value_288 < 0x1000)
                    value_287 = value_288;
            }
            while (value_287 != vehicle_seat_occupant) {
                ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                ped_3 = ped_2;
                if (ped_2)
                    value_289 = AT(uint64, ped_2, 32);
                else
                    value_289 = 0;
                if ((uint32)is_valid_pointer(value_289))
                    value_290 = AT(uint64, value_289, 96);
                else
                    value_290 = 0;
                if (ped_3 && ped_3 != game_global_pointer_7 && ped_3 != vector_56.m128_u64[0] &&
                    (value_290 == *(uint64 *)local_player_slot_table || value_290 == AT(uint64, local_player_slot_table, 12)) &&
                    !(uint32)get_story_character_kind(ped_3)) {
                    get_entity_script_handle(ped_3, &new_player_ped_handle);
                    write_log_line("model state: protagonist body found in the pool %x", (uint32)new_player_ped_handle);
                    break;
                }
                ++vehicle_seat_occupant;
            }
            LOW32(model_hash_3) = vector_57.m128_i32[0];
            model_hash_4 = (uint32 *)current_worn_item_buffer_9;
        }
        if (model_hash_4 && model_hash_4 != *(uint32 **)local_player_slot_table &&
            model_hash_4 != *(uint32 **)(local_player_slot_table + 12)) {
            *(uint64 *)&wide_3 = *(uint64 *)vector_54.m256_f32;
            previous_player_ped_handle = *(uint128 *)vector_54.m256_f32;
        }
        write_log_line("model state kept: orig %x (model %x) made %x (model %x)", LOW32(buffer_2[0].m256_f32[0]), model_hash_3,
                       LOW32(vector_54.m256_f32[0]), (uint32)model_hash_4);
    }
    (*(uint64 *)0x92000008B0) = new_player_ped_handle;
    (*(uint64 *)0x92000008C0) = previous_player_ped_handle;
    if (ped_takeover_until_frame) {
        *(uint64 *)&wide_3 = 0;
        memset(&vector_50, 0, sizeof(vector_50));
        if (menu_frame_counter - ped_takeover_until_frame >= 0 || pressed_pad_buttons || (uint8)left_stick_x < 0x64u ||
            (uint8)left_stick_x > 0x9Cu || (uint8)left_stick_y < 0x64u || (uint8)left_stick_y >= 0x9Du) {
            ped_takeover_until_frame = 0;
        } else if ((menu_frame_counter & 7) == 0) {
            if ((uint32)get_player_position((int128 *)&vector_53, &vector_51)) {
                *(uint64 *)&wide_3 = 0;
                memset(buffer_2, 0, 32);
                memset(&vector_54, 0, sizeof(vector_54));
                *(uint128 *)vector_50.m256_f32 = *(uint128 *)vector_53.m256_f32;
                call_native_guarded(NATIVE_GET_VEHICLE_PED_IS_USING, &vector_50, 3u, buffer_2);
                if (*(uint128 *)buffer_2[0].m256_f32 == 0)
                    call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &vector_50, 4u, &vector_54);
            }
        }
    }
    current_pending_character_swap_steps = pending_character_swap_steps;
    LOW8(game_global_pointer_2) = pending_character_swap_steps | model_change_stage;
    if (!(pending_character_swap_steps | (uint32)model_change_stage)) {
        if (!is_menu_open)
            goto LABEL_1341;
        if (is_game_input_blocked)
            goto LABEL_1341;
        if (game_blocking_state_flags)
            goto LABEL_1341;
        LOW8(game_global_pointer_2) = integrity_block_frame != 0;
        if (integrity_block_frame != 0 || selected_menu_row < 0)
            goto LABEL_1341;
        if (menu_page_number != 115) {
            if (menu_page_number != 79) {
                if (menu_page_number != 18) {
                    LOW8(game_global_pointer_2) = menu_page_number == 248;
                    if (menu_page_number != 248 || (uint32)selected_menu_row >= 0x1000)
                        goto LABEL_1341;
                    LOW8(game_global_pointer_2) = saved_list_header;
                    if (selected_menu_row >= *(uint32 *)saved_list_header)
                        goto LABEL_1341;
                    game_global_pointer_10 = *(uint16 *)(saved_list_header + 2LL * (uint32)selected_menu_row + 8);
                    goto LABEL_1118;
                }
                LOW32(game_global_pointer_2) = map_row_to_option_index(option_list_page_id, selected_menu_row);
            LABEL_1117:
                game_global_pointer_10 = game_global_pointer_2;
            LABEL_1118:
                if (game_global_pointer_10 < 2)
                    goto LABEL_1341;
                LOW8(game_global_pointer_2) = take_button_press(16);
                if ((uint8)game_global_pointer_2 | ((uint32)menu_tab_depth >= 9))
                    goto LABEL_1341;
                value_309 = 0;
                game_global_pointer_2 = 4LL * (uint32)menu_tab_depth;
                while (game_global_pointer_2 != value_309) {
                    amount_15 = ymmword_2DF5C0.m256_f32[value_309 / 4];
                    if (LOW32(amount_15) == 66 || LOW32(amount_15) == 231)
                        goto LABEL_1341;
                    value_309 += 4LL;
                }
                if (game_global_pointer_10 > 2491) {
                    game_global_pointer_2 = get_list_item_hash((uint32)game_global_pointer_10);
                    game_global_pointer_11 = game_global_pointer_2;
                } else {
                    current_local_player_slot_table = local_player_slot_table;
                    value_327 = 12LL * (uint32)game_global_pointer_10;
                    LOW32(game_global_pointer_2) = is_model_allowed(*(uint32 *)(local_player_slot_table + value_327 + 8));
                    if ((uint32)game_global_pointer_2)
                        goto LABEL_1341;
                    game_global_pointer_11 = AT(uint64, value_327, current_local_player_slot_table);
                }
                if (game_global_pointer_11 != listed_ped_model_hash) {
                    LOW32(game_global_pointer_2) = is_model_allowed(game_global_pointer_11);
                    game_global_pointer_12 = 0;
                    if (!(uint32)game_global_pointer_2)
                        game_global_pointer_12 = game_global_pointer_11;
                LABEL_1342:
                    if (game_global_pointer_12 != model_change_target_hash) {
                        if (model_change_result == 1 && !(uint32)model_change_stage && !old_player_ped_to_delete &&
                            (uint64)preloaded_model_request) {
                            drop_preloaded_model(2);
                            for (i35 = 80; i35; i35 -= 40) {
                                *(uint64 *)((char *)&preloaded_model_list + i35 + 32) =
                                    *(uint64 *)((char *)&preloaded_model_list + i35 - 8);
                                wide_7 = *(int128 *)((char *)&preloaded_model_list + i35 - 24);
                                *(int128 *)((char *)&preloaded_model_list + i35) = *(int128 *)((char *)&preloaded_model_list + i35 - 40);
                                *(int128 *)((char *)&preloaded_model_list + i35 + 16) = wide_7;
                            }
                            preloaded_model_list = new_model_request;
                            outfits_block_2de8e0 = preloaded_model_request;
                            outfits_long_2de8f0 = requested_model_hash;
                            new_model_request = 0u;
                            preloaded_model_request = 0u;
                        }
                        cancel_model_change();
                        model_change_target_hash = game_global_pointer_12;
                        LOW8(game_global_pointer_2) = menu_frame_counter;
                        model_change_started_frame = menu_frame_counter;
                    }
                    if (game_global_pointer_12) {
                        if (!model_change_result) {
                            LOW8(game_global_pointer_2) = menu_frame_counter - model_change_started_frame;
                            if (menu_frame_counter - model_change_started_frame >= 2 * (uint32)(is_frame_rate_high != 0) + 2) {
                                if (!requested_model_hash) {
                                    LOW32(game_global_pointer_2) = is_valid_ped_model(game_global_pointer_12);
                                    if (!(uint32)game_global_pointer_2) {
                                        model_change_result = -1;
                                        return game_global_pointer_2;
                                    }
                                    requested_model_hash = game_global_pointer_12;
                                    if (!(uint64)preloaded_model_request)
                                        take_preloaded_model(game_global_pointer_12);
                                }
                                LOW32(game_global_pointer_2) = wait_for_model_and_outfit(&vector_50);
                                if ((uint32)game_global_pointer_2)
                                    model_change_result = 1;
                            }
                        }
                    }
                    return game_global_pointer_2;
                }
            LABEL_1341:
                game_global_pointer_12 = 0;
                goto LABEL_1342;
            }
            LOW8(game_global_pointer_2) = wardrobe_filter_setting == 0;
            if (wardrobe_filter_setting != 0 || (uint32)selected_menu_row < 2)
                goto LABEL_1341;
        }
        LOW32(game_global_pointer_2) = get_list_row_target(menu_page_number, selected_menu_row);
        goto LABEL_1117;
    }
    if (integrity_block_frame || (uint32)take_button_press(16)) {
        pending_character_swap_steps = 0;
        LOW8(game_global_pointer_2) = cancel_model_change();
        if (integrity_block_frame)
            return game_global_pointer_2;
        text_19 = "No model change in a VI2GETHER session";
        goto LABEL_1051;
    }
    current_model_change_stage = model_change_stage;
    LOW32(game_global_pointer_2) = model_change_stage != 0;
    if ((uint32)model_change_stage == 0 && current_pending_character_swap_steps != 0) {
        current_pending_outfit_menu_action = (uint32)pending_outfit_menu_action;
        model_hash_5 = long_2e0f10;
        pending_character_swap_steps = 0;
        *(uint128 *)vector_54.m256_f32 = 0u;
        if (!(uint32)get_player_position((int128 *)buffer_2, &player_saved_position)) {
            text_21 = "No player ped";
            goto LABEL_1101;
        }
        get_ped_vehicle((int128 *)buffer_2, &vector_54);
        if (*(uint128 *)vector_54.m256_f32 != 0) {
            text_21 = "Get out of the vehicle first";
        LABEL_1101:
            cancel_model_change();
            text_19 = (char *)text_21;
            goto LABEL_1051;
        }
        target_player_ped_handle = *(uint128 *)buffer_2[0].m256_f32;
        *(uint128 *)vector_53.m256_f32 = 0u;
        memset(&vector_50, 0, sizeof(vector_50));
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_50);
        *(uint128 *)vector_53.m256_f32 = *(uint128 *)vector_50.m256_f32;
        if (current_pending_character_swap_steps == 3) {
            *(uint64 *)vector_51.m256_f32 = 0x3F80000000000000LL;
            get_player_facing_direction(&vector_51);
            vector_6.m128_i32[0] = 1077936128;
            vector_6.m128_i32[1] = 1077936128;
            vector_6.m128_i32[2] = 1077936128;
            vector_6.m128_i32[3] = 1077936128;
            player_saved_position =
                v_fmadd213ps(vector_6, (Vec128) * (uint64 *)vector_51.m256_f32, (Vec128)(uint64)player_saved_position).m128_u64[0];
            outfits_int_2d1588 = 1;
        } else {
            outfits_int_2d1588 = 0;
            if (current_pending_character_swap_steps == 1) {
                model_hash_5 = get_model_hash_by_handle(&vector_53);
                goto LABEL_1328;
            }
        }
        if ((uint32)current_pending_outfit_menu_action > 0x9BB) {
            if ((uint32)current_pending_outfit_menu_action != -2)
                model_hash_5 = get_list_item_hash((uint32)current_pending_outfit_menu_action);
        } else {
            model_hash_5 = *(uint64 *)(local_player_slot_table + 12 * current_pending_outfit_menu_action);
        }
        if (current_pending_character_swap_steps == 4) {
            model_hash_6 = 1;
            if (get_model_hash_by_handle(buffer_2) != *(uint64 *)local_player_slot_table)
                model_hash_6 = get_model_hash_by_handle(buffer_2) == AT(uint64, local_player_slot_table, 12);
            entity_9 = get_entity_from_handle(&new_player_ped_handle);
            if (entity_9 && model_hash_6) {
                if (get_entity_from_handle(&vector_53)) {
                    model_hash_7 = get_model_hash_by_handle(&new_player_ped_handle);
                    if (model_hash_7 == get_model_hash_by_handle(&vector_53))
                        goto LABEL_1146;
                }
            } else if (!entity_9) {
            LABEL_1146:
                if (model_hash_6) {
                    model_hash_5 = get_model_hash_by_handle(buffer_2);
                } else {
                    model_hash_5 = target_ped_model_hash;
                    if (!target_ped_model_hash) {
                        model_hash_9 = get_model_hash_by_handle(&vector_53);
                        model_hash_5 = *(uint64 *)local_player_slot_table;
                        if (model_hash_9 == *(uint64 *)local_player_slot_table)
                            model_hash_5 = AT(uint64, local_player_slot_table, 12);
                    }
                }
                text_27 = "none";
                new_player_ped_handle = 0u;
                goto LABEL_1327;
            }
            model_hash_5 = get_model_hash_by_handle(&new_player_ped_handle);
            text_27 = "kept";
        LABEL_1327:
            model_hash_10 = get_model_hash_by_handle(&vector_53);
            write_log_line("back to my character: body %s, other protagonist model %x", text_27, model_hash_10);
        }
    LABEL_1328:
        write_log_line("model req %d idx %d model %x", current_pending_character_swap_steps, current_pending_outfit_menu_action,
                       model_hash_5);
        if ((uint32)is_model_allowed(model_hash_5) ||
            (current_pending_character_swap_steps & 0xFFFFFFFE) == 2 && (uint32)current_pending_outfit_menu_action < 0x9BC &&
                (uint32)is_model_allowed(*(uint32 *)(local_player_slot_table + 12 * current_pending_outfit_menu_action + 8))) {
            cancel_model_change();
            text_19 = "Model unavailable";
            goto LABEL_1051;
        }
        if (model_hash_5) {
            if (model_hash_5 == get_model_hash_by_handle(buffer_2))
                goto LABEL_1334;
            if (model_hash_5 == get_model_hash_by_handle(&vector_53)) {
                cancel_model_change();
                LOW32(game_global_pointer_2) = take_over_ped((int128 *)&vector_53, 0);
                if ((uint32)game_global_pointer_2)
                    return game_global_pointer_2;
            LABEL_1472:
                text_19 = "The game refused the switch";
                goto LABEL_1051;
            }
            if (model_hash_5 == get_model_hash_by_handle(&new_player_ped_handle) && get_entity_from_handle(&new_player_ped_handle)) {
                cancel_model_change();
                *(uint128 *)vector_51.m256_f32 = new_player_ped_handle;
                LOW32(game_global_pointer_2) = take_over_ped((int128 *)&vector_51, 0);
                if ((uint32)game_global_pointer_2) {
                    new_player_ped_handle = 0u;
                    return game_global_pointer_2;
                }
                goto LABEL_1472;
            }
        }
        if ((uint32)is_valid_ped_model(model_hash_5)) {
            if (model_hash_5 != requested_model_hash)
                cancel_model_change();
            if (!(uint64)preloaded_model_request)
                take_preloaded_model(model_hash_5);
            requested_model_hash = model_hash_5;
            LOW32(model_change_stage) = 1;
            LOW32(model_change_wait_state) = 0;
            goto LABEL_1063;
        }
        cancel_model_change();
        text_19 = "Not a valid ped model";
    LABEL_1051:
        text_20 = translate_text(text_19);
        LOW8(game_global_pointer_2) = show_refusal_message(text_20);
        return game_global_pointer_2;
    }
    if ((uint32)model_change_stage == 4) {
    LABEL_1201:
        entity_10 = get_entity_from_handle(&old_player_ped_handle);
        if (!entity_10 || (entity_11 = entity_10, entity_10 != old_player_ped_to_delete)) {
        LABEL_1234:
            text_24 = "The game refused the switch";
            goto LABEL_1235;
        }
        LOW32(game_global_pointer_2) = can_take_over_ped(entity_10);
        current_model_change_wait_state = model_change_wait_state;
        if ((uint32)game_global_pointer_2) {
            if (!(uint32)model_change_wait_state)
                goto LABEL_1232;
        } else {
            LOW32(model_change_wait_state) = model_change_wait_state + 1;
            if ((uint32)(current_model_change_wait_state + 1) < 0x96)
                return game_global_pointer_2;
        }
        LOW32(game_global_pointer_2) = can_switch_player_model();
        if (!(uint32)game_global_pointer_2)
            return game_global_pointer_2;
        current_old_player_ped_handle = old_player_ped_handle;
        can_take_over_ped_2 = can_take_over_ped(entity_11);
        text_25 = "complete";
        if (!can_take_over_ped_2)
            text_25 = "still incomplete";
        write_log_line("model: ped %x %s after %d frames", current_old_player_ped_handle, text_25, (uint32)model_change_wait_state,
                       value_315, value_316, *(double *)&wide_3, *(uint128 *)vector_48.m256_f32, *(uint128 *)&vector_48.m256_f32[4],
                       *(uint128 *)vector_49.m256_f32, *(uint128 *)&vector_49.m256_f32[4]);
    LABEL_1232:
        if ((uint32)take_over_ped(&old_player_ped_handle, 1)) {
            old_player_ped_to_delete = 0;
        LABEL_1167:
            LOW8(game_global_pointer_2) = cancel_model_change();
            return game_global_pointer_2;
        }
        goto LABEL_1234;
    }
    if ((uint32)model_change_stage != 1)
        return game_global_pointer_2;
LABEL_1063:
    LOW32(game_global_pointer_2) = wait_for_model_and_outfit(&vector_50);
    if ((uint32)game_global_pointer_2) {
        if (!current_model_change_stage || outfits_int_2d1588 ||
            (LOW32(game_global_pointer_2) = can_switch_player_model(), (uint32)game_global_pointer_2)) {
            game_global_pointer_9 = (uint128 *)read_game_global_pointer(GAME_E0DBCB0);
            item_table_index = find_item_table_index(requested_model_hash);
            if (outfits_int_2d1588)
                amount_13 = 0.0;
            else
                amount_13 = 1.5;
            vector_54.m256_f32[0] = amount_13 + *(float *)&player_saved_position;
            *(uint64 *)&vector_54.m256_f32[1] = *(int64 *)((char *)&player_saved_position + 4);
            if (item_table_index == 0 || game_global_pointer_9 == 0 ||
                (explosion = create_explosion(item_table_index, &vector_54, game_global_pointer_9, &vector_50)) == 0) {
                LOW32(game_global_pointer_2) = HIGH32(model_change_stage)++;
                if ((int)game_global_pointer_2 < 10)
                    return game_global_pointer_2;
                goto LABEL_1207;
            }
            explosion_2 = explosion;
            write_log_line("model: detail %x after %u frames, prefetched %d", BYTE2(vector_50.m256_f32[2]), model_change_wait_state,
                           model_change_result);
            *(uint64 *)&wide_3 = 0;
            *(uint128 *)buffer_2[0].m256_f32 = 0u;
            get_entity_script_handle(explosion_2, buffer_2);
            if (!outfits_int_2d1588) {
                if (*(uint128 *)buffer_2[0].m256_f32 != 0) {
                    old_player_ped_to_delete = explosion_2;
                    outfits_long_2d15b0 = requested_model_hash;
                    old_player_ped_handle = *(uint128 *)buffer_2[0].m256_f32;
                    LOW32(model_change_stage) = 4;
                    LOW32(model_change_wait_state) = 0;
                    goto LABEL_1201;
                }
                remove_entity_from_world(explosion_2);
            LABEL_1207:
                text_24 = "Could not create the ped";
            LABEL_1235:
                text_26 = translate_text(text_24);
                LOW8(game_global_pointer_2) = abort_model_change(text_26);
                return game_global_pointer_2;
            }
        LABEL_1334:
            cancel_model_change();
            LOW8(game_global_pointer_2) = play_ui_sound(3);
        }
    }
    return game_global_pointer_2;
}

// Checks that a hash is an allowed ped model.
int64 is_valid_ped_model(int64 arg_1) {
    if (arg_1 && !(uint32)is_model_allowed(arg_1) && (uint32)call_native_one_argument(NATIVE_IS_MODEL_VALID, arg_1))
        return call_native_one_argument(NATIVE_IS_MODEL_A_PED, arg_1);
    else
        return 0;
}

// Takes a model out of the three preloaded slots.
int128 *take_preloaded_model(int64 arg_1) {
    uint64 i;
    int128 wide_1, wide_2;
    int128 *result;

    result = &preloaded_model_list;
    for (i = 0; i != 3; ++i) {
        if (arg_1 && *((uint64 *)result + 4) == arg_1) {
            wide_1 = result[1];
            new_model_request = *result;
            preloaded_model_request = wide_1;
            while (i <= 1) {
                ++i;
                *((uint64 *)result + 4) = *((uint64 *)result + 9);
                wide_2 = *(int128 *)((char *)result + 56);
                *result = *(int128 *)((char *)result + 40);
                result[1] = wide_2;
                result = (int128 *)((char *)result + 40);
            }
            *((uint64 *)result + 4) = 0;
            *result = 0u;
            result[1] = 0u;
            return result;
        }
        result = (int128 *)((char *)result + 40);
    }
    return result;
}

// Waits for a chosen model and its outfit to load, with a timeout. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
int64 wait_for_model_and_outfit(uint128 *pointer_1) {
    int has_model_loaded_2, current_model_change_wait_state, value_3, value_4, value_5;
    uint32 value_1;
    uint64 value_2;
    int128 wide_1;
    char *text;
    uint8 *text_2;
    uint8 *text_3;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    has_model_loaded_2 = call_native_one_argument(NATIVE_HAS_MODEL_LOADED, requested_model_hash);
    if (!(uint64)preloaded_model_request) {
        current_model_change_wait_state = model_change_wait_state;
        if ((uint32)model_change_wait_state != 0 && has_model_loaded_2 == 0) {
        LABEL_11:
            LOW32(model_change_wait_state) = current_model_change_wait_state + 1;
            if ((uint32)(current_model_change_wait_state + 1) < 0x12D) {
                request_model_with_refcount((int64 *)&new_model_request, requested_model_hash);
                return 0;
            }
            text = "The model did not load in 10 s";
        LABEL_23:
            text_3 = translate_text(text);
            abort_model_change(text_3);
            return 0;
        }
        wide_1 = 0u;
        if ((uint32)find_item_table_index(requested_model_hash)) {
            value_2 = game_2EC0430(requested_model_hash, 0);
            value_3 = value_2;
            value_5 = value_4;
            *(uint64 *)&wide_1 = value_2;
            if ((value_4 & 0xF) == 4 && (uint32)is_model_allowed(HIGH32(value_2))) {
                text = "Model unavailable";
                goto LABEL_23;
            }
        } else {
            value_5 = 0;
            value_3 = 0;
        }
        DWORD2(wide_1) = value_5 & 0xFF00FFFF | 0xF0000;
        if (value_3 && start_asset_request(&wide_1)) {
            preloaded_model_request = wide_1;
            LOW32(model_change_wait_state) = 0;
        } else if (has_model_loaded_2) {
            text = "This model has no outfit";
            goto LABEL_23;
        }
    }
    if (!has_model_loaded_2) {
        current_model_change_wait_state = model_change_wait_state;
        goto LABEL_11;
    }
    *pointer_1 = preloaded_model_request;
    if ((uint32)wait_for_asset_variant(pointer_1, (uint32 *)&model_change_wait_state + 1)) {
        return 1;
    } else {
        value_1 = 0;
        LOW32(model_change_wait_state) = model_change_wait_state + 1;
        if ((uint32)model_change_wait_state >= 0x12D && !HIGH32(model_change_wait_state)) {
            text_2 = translate_text("The outfit did not load in 10 s");
            abort_model_change(text_2);
        }
    }
    return value_1;
}

// Refuses a model switch that is not possible now.
int64 can_switch_player_model(void) {
    int64 text_3;
    int128 model_hash;
    char *text;
    uint8 *text_2;

    text = "The game refused the switch";
    if (!(uint32)get_player_position(&model_hash, &player_saved_position) || model_hash != target_player_ped_handle)
        goto LABEL_5;
    if (get_ped_vehicle(&model_hash, &text_3)) {
        text = "Get out of the vehicle first";
    LABEL_5:
        text_2 = translate_text(text);
        abort_model_change(text_2);
        return 0;
    }
    return 1;
}

// Cancels a model change and shows why.
int64 abort_model_change(int64 text) {
    int64 current_requested_model_hash, result;
    int current_model_change_stage;

    current_requested_model_hash = requested_model_hash;
    current_model_change_stage = model_change_stage;
    result = cancel_model_change();
    model_change_result = -1;
    model_change_target_hash = current_requested_model_hash;
    if (current_model_change_stage)
        return show_refusal_message((void *)text);
    return result;
}

// Returns the model of the highlighted row in the model lists.
int64 get_highlighted_model(void) {
    int64 result;
    int to_model_index;

    if (!is_menu_open || game_blocking_state_flags || integrity_block_frame || is_game_input_blocked != 0 || selected_menu_row < 0)
        return 0;
    if (!(menu_page_number ^ 0x14 | model_list_kind ^ 3)) {
        if (!dress_target_mode)
            return get_highlighted_preset_hash(selected_menu_row);
        return 0;
    }
    if (menu_page_number != 20) {
        if (menu_page_number == 120) {
            if (dress_target_mode == 0 && (uint32)(selected_menu_row - 1) < 0xA)
                return data_222860[6 * selected_menu_row - 6];
        } else if (!dress_target_mode) {
            to_model_index = map_row_to_model_index(selected_menu_row);
            if (to_model_index >= 0)
                return *(uint32 *)(model_entry_table + 8LL * (uint32)to_model_index);
        }
        return 0;
    }
    result = 0;
    if (!model_list_kind && model_group_entries && selected_menu_row < model_group_entry_count)
        return *(uint32 *)(model_group_entries + (uint32)(32 * selected_menu_row)) | 0x100000000LL;
    return result;
}

// Checks that a model or all of its group is in the loaded list.
int64 is_model_available(int arg_1) {
    uint8 value_1;
    uint64 i;
    int is_model_available_2;
    int value_2;
    int64 value_3, value_4;
    int64 result;
    char *model_group_record;
    char *text_1;

    model_group_record = find_model_group_record(arg_1);
    if (model_group_record && (value_1 = model_group_record[13], text_1 = model_group_record, value_1 >= 2u)) {
        for (i = 0; i < value_1; ++i) {
            is_model_available_2 = is_model_available(*(uint32 *)&text_1[4 * i + 16]);
            value_1 = text_1[13];
            if (!is_model_available_2)
                break;
        }
        return value_1 == i;
    } else {
        value_2 = current_body_type & ~(current_body_type >> 31);
        value_3 = 256;
        if (value_2 < 256)
            value_3 = (uint32)value_2;
        result = 0;
        value_4 = 0;
        while (value_3 != value_4) {
            if (*(uint32 *)(long_2e10f8 + 4 * value_4++) == arg_1)
                return 1;
        }
    }
    return result;
}

// Sets the next item to preview.
int64 queue_next_preview(int64 arg_1) {
    if (!outfits_int_2de9b4)
        return 0;
    queued_preview_item = arg_1;
    if (*((uint64 *)&preview_item_pair + 1)) {
        *(uint64 *)&preview_item_pair = *((uint64 *)&preview_item_pair + 1);
        outfits_int_2de9b4 = 0;
        preview_stage = 1;
        ++game_native_call_count;
    } else {
        reset_preview_state();
    }
    return 1;
}

// Probably: forwards to one game function and returns yes or no.
int64 forward_game_yes_no_check(int64 entity, int64 arg_1, int arg_2) {
    uint32 value_1;

    game_401050(GAME_EAB6F10);
    value_1 = (uint8)game_1F5C5E0(entity, arg_1, arg_2, 2, 0, 0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    game_401000(GAME_EAB6F10);
    return value_1;
}

extern Vec256 ymmword_2D1560;

// Prepares the appearance for a model about to be worn.
int64 build_model_change_outfit(int64 arg_1, uint64 arg_2) {
    int capture_ped_appearance_2, save_outfit_tag_maps_3, strip_kits;
    int64 value_1, capture_ped_appearance_3, value_3, value_4, save_outfit_tag_maps_2, current_outfit_kit_count_pointer_2, value_6,
        current_captured_outfit_header_2, value_7;
    uint32 current_captured_outfit_header, value_2, item_category_hash;
    uint64 value_5;
    Vec256 vector_1;
    int *current_outfit_kit_count_pointer;
    uint128 *current_outfit_work_buffer;
    char *current_outfit_work_buffer_2;
    int64 *current_preview_outfit_data;
    uint64 *pointer_1;
    uint8 buffer_1[32];
    uint128 *pointer_2;

    memset(&vector_1, 0, sizeof(vector_1));
    capture_ped_appearance_2 = capture_ped_appearance(&preview_ped_handle);
    LOW32(value_1) = 0;
    if (capture_ped_appearance_2 < 0)
        return (uint32)value_1;
    current_captured_outfit_header = captured_outfit_header;
    LOW32(capture_ped_appearance_3) = capture_ped_appearance_2;
    value_2 = arg_2;
    pointer_2 = (uint128 *)arg_1;
    AT(uint32, arg_1, 16) = captured_outfit_header;
    AT(uint32, arg_1, 20) = 1;
    if (!DWORD1(outfits_block_2d1528)) {
        if ((uint32)arg_2 == 0 || HIGH32(arg_2) != 0)
            goto LABEL_18;
        if (find_model_group_record(arg_2)) {
            remove_incompatible_items(&preview_ped_handle, current_captured_outfit_header, arg_2);
            capture_ped_appearance_3 = AT(int, ped_appearance_data, 76);
            if (capture_ped_appearance_3 > 255)
                return (uint32)value_1;
            memcpy((uint128 *)outfit_work_buffer, *(char **)(ped_appearance_data + 80), 8 * capture_ped_appearance_3);
        }
        save_outfit_tag_maps_3 = save_outfit_tag_maps(ped_appearance_data, capture_ped_appearance_3);
        current_outfit_kit_count_pointer_2 = outfit_kit_count_pointer;
        save_outfit_tag_maps_2 = save_outfit_tag_maps_3;
        *(uint32 *)outfit_kit_count_pointer = save_outfit_tag_maps_3;
        AT(uint32, current_outfit_kit_count_pointer_2, 4) = 0;
        current_outfit_work_buffer = (uint128 *)(current_outfit_kit_count_pointer_2 + 8);
        current_outfit_work_buffer_2 = (char *)outfit_work_buffer;
        goto LABEL_17;
    }
    value_3 = 0;
    AT(uint32, ped_appearance_data, 76) = 0;
    current_outfit_kit_count_pointer = (int *)outfit_kit_count_pointer;
    while (1) {
        value_4 = *current_outfit_kit_count_pointer;
        if (value_3 >= value_4)
            break;
        if ((current_outfit_kit_count_pointer[2 * value_3 + 2] & 0xFFFFFC00) != 0xF0F10000) {
            if (!(uint32)append_item_to_list(ped_appearance_data, current_outfit_kit_count_pointer[2 * value_3 + 2],
                                             current_outfit_kit_count_pointer[2 * value_3 + 3]))
                goto LABEL_34;
            current_outfit_kit_count_pointer = (int *)outfit_kit_count_pointer;
        }
        ++value_3;
    }
    restore_outfit_tag_maps(ped_appearance_data, captured_outfit_header, (int64)(current_outfit_kit_count_pointer + 2), value_4);
    LOW32(capture_ped_appearance_3) = *(uint32 *)outfit_kit_count_pointer;
    memcpy((uint128 *)outfit_work_buffer, (char *)(outfit_kit_count_pointer + 8), 8LL * *(int *)outfit_kit_count_pointer);
    LOW32(value_1) = 0;
    if (*((uint64 *)&preview_item_pair + 1) != 0 && HIGH32(arg_2) == 0) {
        if (!(uint32)strip_face_kits(&preview_outfit_data, HIGH32(preview_item_pair) == 4))
            goto LABEL_34;
        current_outfit_work_buffer = (uint128 *)outfit_work_buffer;
        LOW32(capture_ped_appearance_3) = AT(uint32, ped_appearance_data, 76);
        current_outfit_work_buffer_2 = *(char **)(ped_appearance_data + 80);
        save_outfit_tag_maps_2 = (int)capture_ped_appearance_3;
    LABEL_17:
        memcpy(current_outfit_work_buffer, current_outfit_work_buffer_2, 8 * save_outfit_tag_maps_2);
    }
LABEL_18:
    value_5 = HIGH32(arg_2);
    if ((uint32)(value_5 - 3) < 2) {
        current_preview_outfit_data = (int64 *)&ymmword_2D1560.m256_f32[3];
        if (!DWORD1(outfits_block_2d1528))
            current_preview_outfit_data = &preview_outfit_data;
        strip_kits = strip_face_kits(current_preview_outfit_data, value_5 == 4);
    LABEL_30:
        if (!strip_kits)
            return (uint32)value_1;
        goto LABEL_31;
    }
    if ((uint32)value_5) {
        strip_kits = remove_conflicting_kits(&preview_ped_handle, 1);
        goto LABEL_30;
    }
    if (value_2) {
        value_6 = 0;
        memset(buffer_1, 0, sizeof(buffer_1));
        current_captured_outfit_header_2 = (uint32)captured_outfit_header;
        value_7 = 0;
        while (((uint32)capture_ped_appearance_3 & ~((int)capture_ped_appearance_3 >> 31)) != value_6) {
            item_category_hash = get_item_category_hash(*(uint32 *)(outfit_work_buffer + 8 * value_6));
            if ((uint32)is_category_allowed_for_model(item_category_hash, value_2)) {
                value_7 = *(uint32 *)(outfit_work_buffer + 8 * value_6);
                call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u, buffer_1);
            }
            ++value_6;
        }
        LOW32(value_1) = 0;
        if (!are_model_components_ready(captured_outfit_header, value_2, 1155669136)) {
        LABEL_34:
            LOW32(value_1) = 0;
            return (uint32)value_1;
        }
    }
LABEL_31:
    if ((uint8)game_6048470(captured_outfit_header, 6, *(double *)vector_1.m256_f32)) {
        pointer_1 = pointer_2;
        *pointer_2 = *(uint128 *)ped_appearance_data;
        return *pointer_1 != 0;
    }
    return (uint32)value_1;
}

// Returns the hash of the highlighted ready outfit.
uint64 get_highlighted_preset_hash(uint32 arg_1) {
    uint64 result;
    uint32 value_1, i, value_3;
    int value_2;
    uint32 *ready_outfit_list;

    result = 0;
    if (model_list_kind == 3) {
        if (model_group_entries) {
            value_1 = arg_1;
            if (arg_1 < model_group_entry_count) {
                value_3 = 0;
                ready_outfit_list = (uint32 *)get_ready_outfit_list((uint32)ready_outfit_list_id, &value_3);
                if ((uint32)is_valid_pointer(ready_outfit_list)) {
                    result = 0;
                    if (value_3 <= 0x140 && value_3 == int_2e100c) {
                        result = 0;
                        for (i = 0; value_3 != i; ++i) {
                            value_2 = *((uint8 *)&ready_outfit_list_id + (i >> 2) + 8);
                            if (_bittest(&value_2, i & 3)) {
                                if (value_1-- == 0) {
                                    result = (uint32)*ready_outfit_list | ((uint64)(uint32)ready_outfit_list_id << 32);
                                    if (!*ready_outfit_list)
                                        return (uint32)*ready_outfit_list;
                                    return result;
                                }
                            }
                            ready_outfit_list += 8;
                        }
                    }
                } else {
                    return 0;
                }
            }
        }
    }
    return result;
}

// Returns the protagonist key matching the player or a given model hash.
int64 get_protagonist_model_key(int64 arg_1) {
    int64 result, player_index;
    uint32 value_1;

    player_index = call_native_no_result_buffer(NATIVE_GET_PLAYER_INDEX, 0, 0);
    result = call_native_no_result_buffer(NATIVE_VI_GET_PLAYER_CHARACTER_HASH, &player_index, 1);
    if ((uint32)result != -799506017 && (uint32)result != 120274932) {
        value_1 = -799506017;
        if (arg_1 != 0x6B13B6B43F959856LL)
            value_1 = 0;
        result = 120274932;
        if (arg_1 != 0xFBF1DAE41545B75DLL)
            return value_1;
    }
    return result;
}

// Returns 0, 1 or 2 by which protagonist model the ped is.
int64 get_protagonist_index_fccd6(int64 model_hash) {
    int64 ped_model_key;
    uint32 value_1;

    ped_model_key = get_ped_model_key((uint64 *)model_hash);
    value_1 = 0;
    if (ped_model_key != 0x6B13B6B43F959856LL)
        return (uint32)(ped_model_key != 0xFBF1DAE41545B75DLL) + 1;
    return value_1;
}

// Tells whether a saved key matches the ped's protagonist or model.
int64 is_model_of_protagonist(int64 text, int64 arg_1) {
    if (!arg_1)
        return 0;
    if (arg_1 == get_ped_model_key((uint64 *)text))
        return 1;
    return arg_1 == get_model_hash_by_handle((uint64 *)text);
}

// Probably: sets a request flag only when no other action is running.
int64 request_outfit_change_if_idle(int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    if (!DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
        !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage &&
        !(uint32)outfit_request_countdown && !outfit_file_request && !menu_command_code &&
        AT(uint32, outfit_change_queue, 1028) >= AT(uint32, outfit_change_queue, 1024) && has_free_task_slots() &&
        (uint32)apply_outfit_to_ped(arg_1, -1)) {
        LOW32(kept_look_state) = 1;
        return 1;
    }
    return value_1;
}

// Checks whether any look change is still pending.
int64 is_outfit_change_busy(void) {
    int64 result;

    result = 1;
    if (!menu_command_code && !outfit_file_request && !(uint32)outfit_request_countdown && !(uint32)model_change_stage &&
        !(uint32)outfit_change_busy_state && !pending_character_swap_steps)
        return outfit_apply_stage != 0;
    return result;
}

// Puts the saved look back, or says it cannot.
int64 restore_previous_look(void) {
    int64 result;
    uint8 *text;

    is_outfit_restore_pending = 0;
    LOW32(kept_look_state) = 0;
    if (!get_entity_from_handle(&outfit_changed_ped) || !AT(uint16, outfit_config_data, 506) ||
        !is_model_of_protagonist(&outfit_changed_ped, AT(uint64, outfit_config_data, 496)) ||
        (result = apply_outfit_to_ped(&outfit_changed_ped, 30), !(uint32)result)) {
        text = translate_text("The old look cannot come back (ped gone or other model)");
        return show_refusal_message(text);
    }
    return result;
}

// ============================================================================
//  Applying Outfits
// ============================================================================

// Returns the outfit list and count of a model.
int64 get_ready_outfit_list(int64 arg_1, uint32 *pointer_1) {
    int64 model_outfit_entry;

    model_outfit_entry = find_model_outfit_entry(arg_1);
    if (!model_outfit_entry)
        return 0;
    *pointer_1 = AT(uint32, model_outfit_entry, 12);
    return AT(uint64, model_outfit_entry, 16);
}

extern Vec256 ymmword_2DFA00;
extern Vec256 ymmword_2DFA20;
extern Vec256 ymmword_2DFA40;
extern Vec256 ymmword_2DFA60;
extern Vec256 ymmword_2DFA80;
extern Vec256 ymmword_2DFAA0;
extern Vec256 ymmword_2DFAC0;
extern Vec256 ymmword_2DF9E0;

// Loads a list of clothing items and waits until they are in.
int64 load_outfit_items(uint32 *pointer_1, int64 arg_1, uint32 arg_2, uint32 arg_3, uint32 arg_4) {
    int value_1, value_6, value_10, outfit_data_record, value_12, value_16, current_menu_frame_counter, value_22, value_29, value_30,
        value_31, item_category_hash, item_category_hash_2, value_42;
    int is_asset_loaded_2, value_45;
    uint32 value_2, value_5, value_13, value_14, value_23, value_26, j, value_38, value_43;
    int64 value_3, value_4, value_7, value_8, value_9, value_15, value_18, value_21, current_outfit_asset_need_header, value_24, value_25,
        current_outfit_asset_need_header_2, current_outfit_asset_need_list, value_27;
    int64 current_outfit_asset_need_header_3, current_outfit_asset_need_list_2, value_28, i, value_32, value_33, value_34, value_36,
        value_37, value_41, value_44;
    char value_11, value_17;
    int does_clothing_item_exist_2;
    bool value_19, value_20, value_35, value_39;
    uint64 k;
    uint8 value_40;
    Vec256 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    int64 *pointer_7;
    uint8 *text;
    char *text_2;
    uint32 *pointer_8;

    value_1 = 256;
    value_42 = arg_1;
    pointer_8 = pointer_1;
    value_2 = arg_3 ^ 0x811C9DC5;
    if ((int)arg_1 < 256)
        value_1 = arg_1;
    value_3 = 4LL * arg_2;
    value_45 = value_1;
    value_4 = value_1 & (uint32) ~(value_1 >> 31);
    value_41 = value_4;
    while (value_4-- != 0) {
        value_5 = *pointer_1 ^ value_2;
        pointer_1 = (uint32 *)((char *)pointer_1 + value_3);
        value_2 = 16777619 * value_5;
    }
    if (value_2 != outfits_int_2dfae0) {
        outfits_int_2dfae0 = value_2;
        *(uint128 *)ymmword_2DF9E0.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF9E0.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFA00.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFA00.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFA20.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFA20.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFA40.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFA40.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFA60.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFA60.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFA80.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFA80.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFAA0.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFAA0.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DFAC0.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DFAC0.m256_f32[4] = 0u;
        outfits_int_2dfae4 = menu_frame_counter;
    }
    value_6 = 0;
    pointer_2 = &outfits_block_2df9e0;
    value_43 = value_2;
    value_44 = 112LL * arg_4 + 224LL * arg_3 + outfit_load_work_area;
    value_7 = 8 * value_41;
    pointer_3 = pointer_8;
    value_8 = 0;
    is_asset_loaded_2 = 1;
    while (value_7 != value_8) {
        if (!LOW8(pointer_2->m256_f32[0])) {
            value_9 = value_3;
            value_10 = value_6;
            outfit_data_record = get_outfit_data_record(*pointer_3, (uint64 *)(value_8 + outfit_item_data_base), 0);
            value_11 = 2 * (outfit_data_record == 0);
            if (outfit_data_record > 0)
                value_11 = 1;
            value_12 = value_10;
            value_3 = value_9;
            LOW8(pointer_2->m256_f32[0]) = value_11;
            value_7 = 8 * value_41;
            value_6 = ((uint32)outfit_data_record >> 31) + value_12;
        }
        pointer_2 = (Vec256 *)((char *)pointer_2 + 1);
        pointer_3 = (uint32 *)((char *)pointer_3 + value_3);
        value_8 += 8;
    }
    if (value_6) {
        value_13 = 0;
        if ((uint32)(menu_frame_counter - outfits_int_2dfae4) < 0x3C)
            return value_13;
    }
    pointer_4 = pointer_8;
    value_14 = 0;
    value_15 = 0;
    value_16 = 0;
    while (value_41 != value_15) {
        does_clothing_item_exist_2 = does_clothing_item_exist(*pointer_4);
        value_17 = *((uint8 *)ymmword_2DF9E0.m256_f32 + value_15);
        if (value_17 == 1)
            value_18 = *(uint64 *)(outfit_item_data_base + 8 * value_15);
        else
            value_18 = 0;
        *(uint64 *)(outfit_item_record_list + 8 * value_15) = value_18;
        value_19 = !does_clothing_item_exist_2;
        value_20 = value_17 == 1 && does_clothing_item_exist_2;
        pointer_4 = (uint32 *)((char *)pointer_4 + value_3);
        outfit_load_item_flags[value_15++] = value_20;
        value_16 += value_20;
        value_14 += value_18 != 0 && value_19;
    }
    value_21 = value_44;
    if (!AT(uint8, value_44, 8) || *(uint32 *)value_44 != value_43) {
        value_23 = arg_3;
        if (value_16) {
            current_outfit_asset_need_header = outfit_asset_need_header;
            value_24 = long_2dfb00;
            pointer_5 = pointer_8;
            value_25 = 0;
            pointer_6 = (uint32 *)(outfit_asset_need_header + 12);
            while (value_41 != value_25) {
                *(uint64 *)(value_24 + 8 * value_25) = 0;
                if (outfit_load_item_flags[value_25])
                    value_26 = *pointer_5;
                else
                    value_26 = 0;
                *(pointer_6 - 3) = value_26;
                *pointer_6 = 0;
                *((uint64 *)pointer_6 - 1) = 0;
                ++value_25;
                pointer_6 += 4;
                pointer_5 = (uint32 *)((char *)pointer_5 + value_3);
            }
            collect_item_asset_needs(current_outfit_asset_need_header, value_45, outfit_asset_need_list, long_2dfb18);
            resolve_item_variants(outfit_asset_need_list, value_45, value_24);
            current_outfit_asset_need_header_2 = outfit_asset_need_header;
            current_outfit_asset_need_list = outfit_asset_need_list;
            value_27 = 0;
            current_outfit_asset_need_header_3 = outfit_asset_need_header;
            current_outfit_asset_need_list_2 = outfit_asset_need_list;
            while (value_27 != value_41) {
                value_28 = *(uint64 *)(value_24 + 8 * value_27);
                for (i = 0; i != 4; ++i) {
                    value_29 = 0;
                    if (!value_28)
                        value_29 = *(uint32 *)(current_outfit_asset_need_list_2 + 4 * i);
                    *(uint32 *)(current_outfit_asset_need_header_3 + 4 * i) = value_29;
                }
                ++value_27;
                current_outfit_asset_need_list_2 += 16;
                current_outfit_asset_need_header_3 += 16;
            }
            collect_item_asset_needs(current_outfit_asset_need_header_2, value_45, current_outfit_asset_need_list, long_2dfb18);
            resolve_item_variants(outfit_asset_need_list, value_45, value_24);
            value_21 = value_44;
        }
        AT(uint8, value_21, 10) = 0;
        pointer_7 = (int64 *)(value_21 + 16);
        if (value_42 <= 0) {
            value_37 = 0;
            goto LABEL_80;
        }
        value_30 = value_45;
        value_31 = 0;
        for (j = 0;; j += value_36) {
            if (j >= 2) {
                value_23 = arg_3;
                value_37 = AT(uint8, value_44, 10);
            LABEL_80:
                hold_outfit_assets(value_23, pointer_7, value_37, arg_4);
                if (value_42 == 1 && !value_23 && arg_4) {
                    value_40 = AT(uint8, value_44, 10);
                    if (value_40 == 1) {
                        item_category_hash = get_item_category_hash(*pointer_8);
                        if ((uint32)get_category_layer_value(item_category_hash)) {
                            item_category_hash_2 = get_item_category_hash(*pointer_8);
                            pin_appearance_pack(item_category_hash_2, *pointer_7);
                        }
                        goto LABEL_86;
                    }
                } else {
                LABEL_86:
                    value_40 = AT(uint8, value_44, 10);
                }
                if (value_40)
                    write_log_line("item load: %d of %d items not loaded, %d outfits held (ped kind %d, first %x)", value_14, value_45,
                                   value_40, value_23, *pointer_7);
                if (value_14) {
                    value_13 = 0;
                    *(uint32 *)value_44 = value_43;
                    AT(uint32, value_44, 4) = menu_frame_counter;
                    AT(uint16, value_44, 8) = 1;
                    return value_13;
                }
                AT(uint8, value_44, 8) = 0;
                return 1;
            }
            if (outfit_load_item_flags[value_31]) {
                value_32 = *(uint64 *)(long_2dfb00 + 8LL * value_31);
                if (value_32) {
                    if (!j)
                        goto LABEL_67;
                } else {
                    if (!j)
                        goto LABEL_67;
                    value_32 = *(uint64 *)(outfit_item_record_list + 8LL * value_31);
                }
            } else {
                value_32 = *(uint64 *)(outfit_item_record_list + 8LL * value_31);
                if (j) {
                    value_30 = value_45;
                    if (!does_clothing_item_exist(pointer_8[arg_2 * value_31]))
                        goto LABEL_67;
                } else {
                    if (!value_32)
                        goto LABEL_67;
                    value_30 = value_45;
                    if (does_clothing_item_exist(pointer_8[arg_2 * value_31]))
                        goto LABEL_67;
                }
            }
            value_33 = 0;
            value_34 = AT(uint8, value_44, 10);
            while (1) {
                if (value_34 == value_33) {
                    value_35 = 1;
                    goto LABEL_63;
                }
                if (pointer_7[value_33] == value_32)
                    break;
                ++value_33;
            }
            value_35 = value_34 == value_33;
        LABEL_63:
            if (value_32 && (uint8)value_34 <= 0xBu && value_35) {
                AT(uint8, value_44, 10) = value_34 + 1;
                *(uint64 *)(value_44 + 8 * value_34 + 16) = value_32;
            }
        LABEL_67:
            value_36 = ++value_31 >= value_30;
            if (value_31 >= value_30)
                value_31 = 0;
        }
    }
    current_menu_frame_counter = menu_frame_counter;
    value_22 = AT(uint32, value_44, 4);
    for (k = 0; k < AT(uint8, value_44, 10) && is_asset_loaded_2; ++k)
        is_asset_loaded_2 = is_asset_loaded(*(uint64 *)(value_44 + 8 * k + 16));
    value_38 = current_menu_frame_counter - value_22;
    if (!value_14 || value_38 > 0x96 || value_38 >= 0x2E && is_asset_loaded_2 != 0) {
        text_2 = "dressing anyway";
        if (!value_14)
            text_2 = "ready";
        write_log_line("item load: %s after %d frames, %d items still not loaded", text_2, value_38, value_14);
        AT(uint8, value_44, 8) = 0;
        return 1;
    }
    value_39 = value_38 >= 0x10;
    value_13 = 0;
    if (AT(uint8, value_44, 9) == 0 && value_39) {
        AT(uint8, value_44, 9) = 1;
        text = translate_text("Loading outfit...");
        set_game_text_translated(text);
    }
    return value_13;
}

// Applies an outfit to a ped without extra options.
int64 apply_outfit_to_ped(int64 arg_1, int64 arg_2) {
    return apply_outfit_request((int64 *)arg_1, arg_2, 0);
}

// Matches chosen items to the model's variants.
int64 resolve_item_variants(int64 arg_1, int arg_2, int64 arg_3) {
    int64 game_global_pointer, value_1, i, result, value_4, value_5, value_6, j, value_7, value_8, value_9;
    uint32 value_2, value_3, value_12, value_13, value_14;
    bool is_valid;
    uint8 value_10;
    uint64 k;
    int value_11;
    uint32 *pointer_1;
    uint32 *pointer_2;

    game_global_pointer = read_game_global_pointer(GAME_B50C730);
    if (game_global_pointer)
        pointer_1 = *(uint32 **)(game_global_pointer + 8);
    else
        pointer_1 = 0;
    value_1 = arg_2 & (uint32) ~(arg_2 >> 31);
    for (i = 0; value_1 != i; ++i)
        item_variant_choices[i] = 4;
    value_2 = 0;
    value_3 = 0;
    if (game_global_pointer)
        value_3 = *(uint32 *)game_global_pointer;
    value_13 = value_3;
    while (1) {
        is_valid = (uint32)is_valid_pointer(pointer_1) == 0;
        result = value_13;
        if (is_valid || value_13 > 0x10000 || value_2 >= value_13)
            break;
        pointer_2 = pointer_1;
        value_4 = *pointer_1;
        value_12 = value_2;
        if ((uint32)value_4) {
            value_5 = *((uint64 *)pointer_2 + 2);
            value_14 = pointer_2[3];
            if (!((value_14 >= 0x1000) | ((uint32)is_valid_pointer(value_5) == 0))) {
                value_6 = value_4 << 32;
                for (j = 0; j != value_14; ++j) {
                    value_7 = arg_1;
                    value_8 = 0;
                    value_9 = (uint32)(32 * j);
                    while (value_8 != value_1) {
                        value_10 = item_variant_choices[value_8];
                        for (k = 0; k < value_10; ++k) {
                            value_11 = *(uint32 *)(value_7 + 4 * k);
                            if (!value_11 || value_10 == 4 && *(uint64 *)(arg_3 + 8 * value_8))
                                break;
                            if (*(uint32 *)(value_5 + value_9 + 4) == value_11) {
                                *(uint64 *)(arg_3 + 8 * value_8) = value_6 | AT(uint32, value_5, value_9);
                                value_10 = k;
                                item_variant_choices[value_8] = k;
                            }
                        }
                        ++value_8;
                        value_7 += 16;
                    }
                }
            }
        }
        value_2 = value_12 + 1;
        pointer_1 = pointer_2 + 6;
    }
    return result;
}

// Dresses a ped with a ready outfit, preset or stored list of items.
int64 apply_outfit_request(int64 *pointer_1, int64 arg_1, uint32 arg_2) {
    int value_1, capture_ped_appearance_2, capture_ped_appearance_3, value_9, current_body_item_count, is_valid, is_valid_2,
        current_body_item_count_2, value_14, worn_items, value_15, value_21, item_category_hash, value_26;
    int value_28, value_30, random_below, value_32, current_outfit_random_state, item_category_hash_2, classify_item_tags_2,
        is_hash_in_sorted_list_2, random_below_2, value_44, item_category_hash_3, value_48, current_body_item_count_4, value_49;
    int item_category_hash_4, value_72, append_item_to_list_2, value_73, value_74, value_77, value_79, value_86;
    int64 entity, current_captured_outfit_buffer, value_3, value_5, result, value_6, current_ped_appearance_data, entity_2, value_7,
        ready_outfit_list, ready_outfit_list_2, current_outfit_removed_kit_list, worn_items_2, value_16;
    int64 item_info_record, value_17, value_18, value_19, value_20, current_outfit_work_buffer, i, value_22, j, value_23,
        item_info_record_2, value_24, current_captured_outfit_buffer_2, current_outfit_removed_kit_list_2;
    int64 m, item_info_record_3, value_33, value_34, current_captured_outfit_buffer_3, value_35, value_36, value_37, n, value_38, value_39,
        value_40, value_41, item_info_record_4;
    int64 value_43, ii, value_45, jj, value_46, value_47, current_body_item_count_3, value_50, value_51, value_52, value_53, value_54,
        current_body_item_count_5, value_55;
    int64 value_56, value_58, value_60, value_61, value_62, item_info_record_5, nn, item_info_record_6, value_63, value_64, value_66,
        value_67, value_68, value_69;
    int64 value_71, value_75, current_ped_appearance_data_2, value_76, value_78, current_captured_outfit_buffer_5, entity_3,
        capture_ped_appearance_4, ready_outfit_list_3, value_81, value_82, value_83, value_84, current_captured_outfit_header_2;
    int64 value_85, current_body_item_count_6;
    uint32 value_2, value_4, value_10, value_65, kk, value_70, mm, current_captured_outfit_header, value_80, value_87;
    int is_not_player_ped_2;
    float amount_1;
    uint64 value_8, value_11, value_12, value_29;
    bool value_13, value_27, value_31, value_57, value_59;
    uint8 k, value_25;
    uint16 value_42;
    Vec256 vector_1, vector_2;
    int64 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    int *pointer_6;
    int *pointer_7;
    uint32 *current_body_item_pairs;
    uint32 *pointer_8;
    const char *text;
    int64 *pointer_9;
    int64 *current_captured_outfit_buffer_4;
    int64 *pointer_10;
    uint32 *pointer_11;

    value_1 = arg_1;
    pointer_2 = pointer_1;
    memset(&vector_2, 0, sizeof(vector_2));
    entity = get_entity_from_handle(pointer_1);
    if ((uint32)arg_1 == -7) {
        if (!(uint32)apply_pending_ready_outfit(pointer_1))
            return 0;
        if (!arg_2 && !(uint32)load_outfit_items((uint32 *)ready_outfit_data, AT(uint32, ready_outfit_data, 2040), 2u, 0, 1u)) {
            LOW32(outfit_request_countdown) = 4;
            *(uint64 *)&outfit_target_ped_handle = *pointer_1;
            value_34 = pointer_1[1];
            pending_ready_outfit_index = -7;
            *((uint64 *)&outfit_target_ped_handle + 1) = value_34;
            return 1;
        }
    }
    value_87 = arg_1;
    value_81 = (uint32)arg_1;
    if ((int)arg_1 >= 0 || (uint32)arg_1 == -3) {
        value_2 = arg_2;
        if ((int)arg_1 < 0) {
            value_3 = 2308LL * (uint32)outfit_apply_slot;
            pointer_3 = (uint32 *)(swap_slot_table + value_3 + 12);
            value_4 = AT(uint32, swap_slot_table, value_3);
        } else {
            if ((uint32)arg_1 < 0x1F) {
                current_captured_outfit_buffer = outfit_config_data + 16LL * (uint32)arg_1 + 16;
                pointer_3 = (uint32 *)(outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + 16LL * (uint32)arg_1 + 24) + 3072);
            } else {
                if ((uint32)arg_1 == 31)
                    current_captured_outfit_buffer = captured_outfit_buffer;
                else
                    current_captured_outfit_buffer = outfit_preset_records + 2056LL * (uint32)arg_1 - 65792;
                pointer_3 = (uint32 *)(current_captured_outfit_buffer + 16);
            }
            value_4 = AT(uint16, current_captured_outfit_buffer, 10);
        }
        is_not_player_ped_2 = is_not_player_ped(pointer_1);
        if (!(uint32)load_outfit_items(pointer_3, value_4, 2u, is_not_player_ped_2, 0)) {
            LOW32(outfit_request_countdown) = 4;
            *(uint64 *)&outfit_target_ped_handle = *pointer_1;
            value_5 = pointer_1[1];
            pending_ready_outfit_index = value_87;
            *((uint64 *)&outfit_target_ped_handle + 1) = value_5;
            return 1;
        }
        value_1 = value_87;
        if ((value_87 & 0x80000000) == 0 && entity != 0) {
            arg_2 = value_2;
            LOW32(value_82) = (int)submit_appearance_request(value_87, pointer_1) > 0;
            has_outfit_config_changed = value_82;
        LABEL_24:
            capture_ped_appearance_2 = capture_ped_appearance((int128 *)pointer_1);
            has_outfit_config_changed = 0;
            capture_ped_appearance_3 = capture_ped_appearance_2;
            result = 0;
            if (capture_ped_appearance_3 < 0)
                return result;
            value_6 = *pointer_1;
            pointer_10 = pointer_1;
            entity_3 = entity;
            value_86 = arg_2;
            *(uint64 *)&outfit_target_ped_handle = value_6;
            *((uint64 *)&outfit_target_ped_handle + 1) = pointer_1[1];
            if (value_1 == -6) {
                LOW32(capture_ped_appearance_4) = capture_ped_appearance_3;
                restore_stored_outfit_base(pointer_1, ped_appearance_data, 1);
                current_ped_appearance_data = ped_appearance_data;
                entity_2 = get_entity_from_handle(pointer_1);
                if (entity_2)
                    value_7 = AT(uint64, entity_2, 32);
                else
                    value_7 = 0;
                amount_1 = 0.0;
                if (AT(uint32, current_ped_appearance_data, 108))
                    pointer_11 = *(uint32 **)(current_ped_appearance_data + 112);
                else
                    pointer_11 = 0;
                vector_1.m256_f32[0] = 0.0;
                value_1 = value_87;
                if ((uint32)is_valid_pointer(value_7)) {
                    ready_outfit_list = get_ready_outfit_list(AT(uint32, value_7, 104), &vector_1);
                    amount_1 = vector_1.m256_f32[0];
                } else {
                    ready_outfit_list = 0;
                }
                body_item_count = 0;
                value_8 = LOW32(amount_1);
                LOW32(current_captured_outfit_header_2) = 32;
                value_84 = ready_outfit_list + 4;
                value_9 = 32;
                current_body_item_count = 0;
                value_10 = 0;
                ready_outfit_list_2 = ready_outfit_list;
                current_body_item_count_6 = 0;
                ready_outfit_list_3 = ready_outfit_list;
                while (value_10 <= 1 && !current_body_item_count) {
                    is_valid = is_valid_pointer(ready_outfit_list_2);
                    current_body_item_count = 0;
                    if (is_valid && (uint32)value_8 <= 0x140) {
                        pointer_4 = (uint32 *)value_84;
                        value_11 = 0;
                        current_body_item_count = current_body_item_count_6;
                        while (2) {
                            if (value_11 >= value_8 || current_body_item_count || !value_9) {
                                value_1 = value_87;
                                ready_outfit_list_2 = ready_outfit_list_3;
                                break;
                            }
                            if (value_10) {
                            LABEL_46:
                                collect_body_items(*pointer_4, 0, &current_captured_outfit_header_2);
                                value_9 = current_captured_outfit_header_2;
                                current_body_item_count = body_item_count;
                                current_body_item_count_6 = (uint32)body_item_count;
                            } else {
                                LOW32(value_83) = value_9;
                                value_12 = value_8;
                                pointer_5 = pointer_11;
                                is_valid_2 = is_valid_pointer(pointer_11);
                                current_body_item_count = 0;
                                if (is_valid_2) {
                                    value_13 = *(pointer_4 - 1) == *pointer_5;
                                    value_8 = value_12;
                                    value_10 = 0;
                                    value_9 = value_83;
                                    if (value_13)
                                        goto LABEL_46;
                                } else {
                                    value_8 = value_12;
                                    value_10 = 0;
                                    value_9 = value_83;
                                }
                            }
                            ++value_11;
                            pointer_4 += 8;
                            continue;
                        }
                    }
                    ++value_10;
                }
                pointer_6 = pointer_11;
                current_body_item_count_2 = current_body_item_count;
                if ((uint32)is_valid_pointer(pointer_11))
                    value_14 = *pointer_6;
                else
                    value_14 = 0;
                pointer_2 = pointer_10;
                write_log_line("reset body: %d step(s) of the model's ready outfit %x", current_body_item_count_2, value_14);
                arg_2 = value_86;
                capture_ped_appearance_3 = capture_ped_appearance_4;
            }
            if (value_1 == -5) {
                worn_items = read_worn_items(pointer_2, worn_item_buffer);
                current_outfit_removed_kit_list = outfit_removed_kit_list;
                worn_items_2 = worn_items;
                value_15 = 0;
                value_16 = 0;
                pointer_7 = (int *)(worn_item_buffer + 8);
                while (value_16 < worn_items_2 && value_15 < 64) {
                    item_info_record = find_item_info_record(*pointer_7);
                    if (item_info_record && AT(uint8, item_info_record, 18) == 7) {
                        value_17 = value_15++;
                        *(uint32 *)(current_outfit_removed_kit_list + 4 * value_17 + 1532) = *(pointer_7 - 2);
                    }
                    ++value_16;
                    pointer_7 += 4;
                }
                pointer_2 = pointer_10;
                value_18 = 0;
                value_19 = value_15 & (uint32) ~(value_15 >> 31);
                value_1 = value_87;
                while (value_19 != value_18)
                    remove_outfit_kit(pointer_2, captured_outfit_header, *(uint32 *)(outfit_removed_kit_list + 4 * value_18++ + 1532));
                arg_2 = value_86;
                value_20 = AT(uint64, ped_appearance_data, 80);
                value_21 = 255;
                if (AT(int, ped_appearance_data, 76) < 255)
                    value_21 = AT(uint32, ped_appearance_data, 76);
                if (value_20) {
                    current_outfit_work_buffer = outfit_work_buffer;
                    for (i = 0; (value_21 & ~(value_21 >> 31)) != i; ++i) {
                        *(uint32 *)(current_outfit_work_buffer + 8 * i) = *(uint32 *)(value_20 + 8 * i);
                        *(uint32 *)(current_outfit_work_buffer + 8 * i + 4) = *(uint32 *)(value_20 + 8 * i + 4);
                    }
                }
                capture_ped_appearance_3 = value_21 & ~(value_21 >> 31);
            }
            if (value_1 == -7) {
                if (!(uint32)remove_conflicting_kits(pointer_2, arg_2))
                    goto LABEL_269;
                goto LABEL_264;
            }
            capture_ped_appearance_4 = (uint32)capture_ped_appearance_3;
            if (value_1 == -2) {
                value_22 = 0;
                for (j = 0;; ++j) {
                    value_23 = (int)value_22;
                    value_84 = value_22;
                    if (j == capture_ped_appearance_4)
                        break;
                    item_category_hash = get_item_category_hash(*(uint32 *)(outfit_work_buffer + 8 * j));
                    item_info_record_2 = find_item_info_record(item_category_hash);
                    value_24 = 0;
                    for (k = 0; value_24 < value_23 && (k & 1) == 0;
                         k = *(uint32 *)(outfit_removed_kit_list + 4 * value_24++ + 1020) == item_category_hash)
                        ;
                    if (item_info_record_2 && (AT(uint8, item_info_record_2, 19) & 1) == 0) {
                        value_25 = AT(uint8, item_info_record_2, 18);
                        value_26 = value_84;
                        if (value_25 >= 7u) {
                            value_27 = value_25 != 8;
                            k |= (int)value_84 >= 64;
                        } else {
                            value_27 = (int)value_84 >= 64;
                        }
                        if (((value_27 | k) & 1) == 0) {
                            *(uint32 *)(outfit_removed_kit_list + 4 * value_23 + 1020) = item_category_hash;
                            value_84 = (uint32)(value_26 + 1);
                        }
                    }
                    value_22 = value_84;
                }
                value_28 = value_84;
                current_outfit_removed_kit_list_2 = outfit_removed_kit_list;
                value_29 = 0;
                current_body_item_count_6 = (int)value_22;
                value_30 = value_84;
                while (1) {
                    value_82 = value_30;
                    if (value_29 > 2 || value_30 > 63)
                        break;
                    value_31 = 1;
                    for (m = 0; m < current_body_item_count_6 && value_31; ++m) {
                        item_info_record_3 = find_item_info_record(*(uint32 *)(current_outfit_removed_kit_list_2 + 4 * m + 1020));
                        if (item_info_record_3)
                            value_31 = value_29 + 3 != AT(uint8, item_info_record_3, 18);
                        else
                            value_31 = 1;
                    }
                    if (value_31) {
                        value_28 = value_84;
                        if (value_29 != 1 || (random_below = get_random_below(2u), value_32 = -1854729816, !random_below))
                            value_32 = outfits_data_268378[value_29];
                        ++value_30;
                        *(uint32 *)(current_outfit_removed_kit_list_2 + 4 * value_82 + 1020) = value_32;
                    } else {
                        value_28 = value_84;
                    }
                    ++value_29;
                }
                value_33 = AT(uint64, entity_3, 32);
                if (value_33)
                    value_86 = (AT(uint8, value_33, 660) & 4) == 0;
                else
                    value_86 = 1;
                value_35 = (*(uint64 *)GAME_E95FB28);
                value_36 = 0;
                ready_outfit_list_3 = (*(uint64 *)GAME_E95FB18);
                value_80 = (*(uint64 *)GAME_E95FB20);
                value_37 = value_30 & (uint32) ~(value_30 >> 31);
                while ((uint32)value_37 != value_36) {
                    random_outfit_choices[value_36] = 0;
                    *(uint32 *)(current_outfit_removed_kit_list_2 + 1 * value_36++ + 1276) = 0;
                }
                current_outfit_random_state = 625341585;
                if (outfit_random_state)
                    current_outfit_random_state = outfit_random_state;
                outfit_random_state = current_outfit_random_state ^ (-1640531535 * menu_frame_counter);
                if (ready_outfit_list_3 != 0 && value_80 < 0x10001) {
                    for (n = 0; value_35 && (uint32)n < value_80; n = (uint32)(entity_3 + 1)) {
                        value_38 = 0;
                        entity_3 = n;
                        pointer_11 = (uint32 *)value_35;
                        while (value_38 != 16) {
                            if (AT(char, value_35, value_38) >= 0) {
                                value_83 = 12 * value_38;
                                value_39 = ready_outfit_list_3 + 88LL * *(uint32 *)(value_35 + 12 * value_38 + 20);
                                value_40 = 0;
                                while (value_37 != value_40) {
                                    item_category_hash_2 = AT(uint32, value_39, 24);
                                    value_41 = value_40 + 1;
                                    value_13 =
                                        item_category_hash_2 == *(uint32 *)(current_outfit_removed_kit_list_2 + 4 * value_40++ + 1020);
                                    if (value_13) {
                                        item_info_record_4 = find_item_info_record(item_category_hash_2);
                                        value_35 = (int64)pointer_11;
                                        if (item_info_record_4 && (AT(uint8, item_info_record_4, 19) & 4) != 0 ||
                                            (classify_item_tags_2 = classify_item_tags(value_39), value_35 = (int64)pointer_11,
                                             classify_item_tags_2 == value_86)) {
                                            is_hash_in_sorted_list_2 = is_hash_in_sorted_list(*(uint32 *)(value_35 + value_83 + 16));
                                            value_35 = (int64)pointer_11;
                                            if (!is_hash_in_sorted_list_2) {
                                                value_42 = random_outfit_choices[value_41 - 1] + 1;
                                                random_outfit_choices[value_41 - 1] = value_42;
                                                random_below_2 = get_random_below(value_42);
                                                value_35 = (int64)pointer_11;
                                                if (!random_below_2)
                                                    *(uint32 *)(current_outfit_removed_kit_list_2 + 4 * value_41 + 1272) =
                                                        *(uint32 *)((char *)pointer_11 + value_83 + 16);
                                            }
                                        }
                                        break;
                                    }
                                }
                            }
                            ++value_38;
                        }
                        value_28 = value_84;
                        value_35 += 208;
                    }
                }
                value_43 = 0;
                value_44 = value_28 & ~(value_28 >> 31);
                while (value_43 != capture_ped_appearance_4) {
                    item_category_hash_3 = get_item_category_hash(*(uint32 *)(outfit_work_buffer + 8 * value_43));
                    for (ii = 0; value_44 != ii; ++ii) {
                        if (*(uint32 *)(outfit_removed_kit_list + 4 * ii + 1020) == item_category_hash_3) {
                            value_45 = *(uint32 *)(outfit_removed_kit_list + 4 * ii + 1276);
                            if (*(uint32 *)(outfit_removed_kit_list + 4 * ii + 1276)) {
                                if ((uint32)value_45 != *(uint32 *)(outfit_work_buffer + 8 * value_43)) {
                                    *(uint64 *)vector_2.m256_f32 = 0;
                                    current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                                    value_85 = value_45 | 0x44E21C9000000000LL;
                                    call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u,
                                                        &vector_2);
                                    if ((LOW8(vector_2.m256_f32[0]) & 1) != 0) {
                                        value_85 = *(uint32 *)(outfit_work_buffer + 8 * value_43);
                                        call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u,
                                                            &vector_2);
                                    }
                                }
                            }
                        }
                    }
                    ++value_43;
                }
                for (jj = current_body_item_count_6; jj < value_82; ++jj) {
                    value_46 = *(uint32 *)(outfit_removed_kit_list + 4 * jj + 1276);
                    if (*(uint32 *)(outfit_removed_kit_list + 4 * jj + 1276)) {
                        *(uint64 *)vector_2.m256_f32 = 0;
                        current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                        value_85 = value_46 | 0x44E21C9000000000LL;
                        call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u, &vector_2);
                    }
                }
            LABEL_247:
                value_1 = value_87;
                if ((value_87 & 0x80000000) != 0) {
                    pointer_2 = pointer_10;
                    if (value_87 != -3) {
                    LABEL_264:
                        memset(&vector_1, 0, sizeof(vector_1));
                        if (!(uint8)game_6048470(captured_outfit_header, 6, 0.0)) {
                        LABEL_269:
                            current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_header_2, 1u, &vector_2);
                            return 0;
                        }
                        captured_outfit_block = *(uint128 *)ped_appearance_data;
                        LOW32(outfit_request_countdown) = 3;
                        stored_look_check_frames = 0;
                        value_79 = -1;
                        if (value_1 >= 0)
                            value_79 = value_1;
                        outfit_retry_schedule = (uint32)(value_79 + 1);
                        worn_items_source = *pointer_2;
                        outfits_long_2d16c0 = pointer_2[1];
                        return 1;
                    }
                    current_ped_appearance_data_2 = ped_appearance_data;
                    current_captured_outfit_header = captured_outfit_header;
                    value_76 = swap_slot_table + 2308LL * (uint32)outfit_apply_slot + 2052;
                    value_77 = *(uint32 *)(swap_slot_table + 2308LL * (uint32)outfit_apply_slot + 4);
                } else {
                    pointer_2 = pointer_10;
                    if (value_87 < 0x1F) {
                        current_captured_outfit_buffer_4 = (int64 *)(outfit_config_data + 16 * value_81 + 16);
                    } else if (value_87 == 31) {
                        current_captured_outfit_buffer_4 = (int64 *)captured_outfit_buffer;
                    } else {
                        current_captured_outfit_buffer_4 = (int64 *)(outfit_preset_records + 2056 * value_81 - 65792);
                    }
                    value_78 = *current_captured_outfit_buffer_4;
                    if (value_78 != get_ped_model_key(&outfit_target_ped_handle))
                        goto LABEL_264;
                    current_ped_appearance_data_2 = ped_appearance_data;
                    current_captured_outfit_header = captured_outfit_header;
                    if ((uint32)value_1 < 0x1F) {
                        current_captured_outfit_buffer_5 = outfit_config_data + 16 * value_81 + 16;
                        value_76 = outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + 16 * value_81 + 24) + 3072;
                    } else {
                        if (value_1 == 31)
                            current_captured_outfit_buffer_5 = captured_outfit_buffer;
                        else
                            current_captured_outfit_buffer_5 = outfit_preset_records + 2056 * value_81 - 65792;
                        value_76 = current_captured_outfit_buffer_5 + 16;
                    }
                    value_77 = AT(uint16, current_captured_outfit_buffer_5, 10);
                }
                restore_outfit_tag_maps(current_ped_appearance_data_2, current_captured_outfit_header, value_76, value_77);
                goto LABEL_264;
            }
            if (value_82 & 1 | (value_1 == -3)) {
                if ((uint8)value_82) {
                    if (value_1 < 31) {
                        current_captured_outfit_buffer_2 = outfit_config_data + 16LL * value_1 + 16;
                        current_body_item_count_3 = outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + 16LL * value_1 + 24) + 3072;
                    } else {
                        if (value_1 == 31)
                            current_captured_outfit_buffer_2 = captured_outfit_buffer;
                        else
                            current_captured_outfit_buffer_2 = outfit_preset_records + 2056 * value_81 - 65792;
                        current_body_item_count_3 = current_captured_outfit_buffer_2 + 16;
                    }
                    value_48 = AT(uint16, current_captured_outfit_buffer_2, 10);
                    copy_base_outfit_requests(ped_appearance_data);
                } else {
                    value_47 = 2308LL * (uint32)outfit_apply_slot;
                    current_body_item_count_3 = swap_slot_table + value_47 + 12;
                    value_48 = AT(uint32, swap_slot_table, value_47);
                }
                value_63 = 0;
                LOW32(pointer_11) = value_48;
                current_body_item_count_6 = current_body_item_count_3;
                AT(uint32, ped_appearance_data, 76) = 0;
                value_64 = value_48 & (uint32) ~(value_48 >> 31);
                value_83 = value_64;
                while (value_63 != value_64) {
                    value_65 = *(uint32 *)(current_body_item_count_3 + 8 * value_63);
                    if ((value_65 & 0xFFFFFC00) != 0xF0F10000) {
                        value_66 = *(uint32 *)(current_body_item_count_3 + 8 * value_63 + 4);
                        if (value_1 == 31) {
                            value_67 = GAME_E95FB08;
                            if (!(uint32)value_66)
                                value_66 = 1155669136;
                            do {
                                value_68 = value_67;
                                value_67 += 48;
                                if (value_67 == GAME_E95FB98) {
                                    current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                                    value_85 = *(uint32 *)(current_body_item_count_6 + 8 * value_63) | (uint64)(value_66 << 32);
                                    current_body_item_count_3 = current_body_item_count_6;
                                    call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u,
                                                        &vector_2);
                                    value_1 = value_87;
                                    value_64 = value_83;
                                    goto LABEL_235;
                                }
                                value_69 = game_82DEB0(value_68, value_65);
                            } while (!value_69);
                            for (kk = 0; value_69 && kk <= 7; ++kk) {
                                value_70 = AT(uint32, value_69, 12);
                                if (value_70 <= 0x3F) {
                                    pointer_8 = *(uint32 **)(value_69 + 16);
                                    for (mm = 0; pointer_8 && mm < value_70; ++mm) {
                                        if (*pointer_8 == (uint32)value_66) {
                                            value_72 = value_66;
                                            goto LABEL_233;
                                        }
                                        pointer_8 += 46;
                                    }
                                }
                                value_71 = AT(uint32, value_69, 4);
                                if ((uint32)value_71)
                                    value_69 = game_82DEB0(value_68, value_71);
                                else
                                    value_69 = 0;
                            }
                            value_72 = 1155669136;
                            if ((uint32)value_66 != 1155669136)
                                write_log_line("xml outfit: %x variant %x not listed: default", value_65, value_66);
                        LABEL_233:
                            value_1 = value_87;
                        } else {
                            value_72 = value_66;
                        }
                        current_body_item_count_3 = current_body_item_count_6;
                        append_item_to_list_2 =
                            append_item_to_list(ped_appearance_data, *(uint32 *)(current_body_item_count_6 + 8 * value_63), value_72);
                        value_64 = value_83;
                        if (!append_item_to_list_2)
                            break;
                    }
                LABEL_235:
                    ++value_63;
                }
                value_73 = AT(uint32, ped_appearance_data, 108);
                if (value_73) {
                    text = "soft swap";
                    pointer_9 = *(int64 **)(ped_appearance_data + 112);
                    if ((uint8)value_82)
                        text = "preset";
                    value_74 = (int)pointer_11;
                    if (pointer_9) {
                        value_75 = *pointer_9;
                    LABEL_246:
                        write_log_line("%s dress: %d stored items, %d base request(s) %x", text, value_74, value_73, value_75);
                        goto LABEL_247;
                    }
                } else {
                    value_74 = (int)pointer_11;
                    text = "soft swap";
                    if ((uint8)value_82)
                        text = "preset";
                }
                LOW32(value_75) = 0;
                goto LABEL_246;
            }
            if (value_1 < 0) {
                if (value_1 == -6) {
                    current_body_item_count_4 = body_item_count;
                    current_body_item_pairs = &body_item_pairs;
                } else {
                    current_body_item_pairs = 0;
                    current_body_item_count_4 = 0;
                }
            } else {
                if ((uint32)value_1 < 0x1F) {
                    current_captured_outfit_buffer_3 = outfit_config_data + 16 * value_81 + 16;
                    current_body_item_pairs =
                        (uint32 *)(outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + 16 * value_81 + 24) + 3072);
                } else {
                    if (value_1 == 31)
                        current_captured_outfit_buffer_3 = captured_outfit_buffer;
                    else
                        current_captured_outfit_buffer_3 = outfit_preset_records + 2056 * value_81 - 65792;
                    current_body_item_pairs = (uint32 *)(current_captured_outfit_buffer_3 + 16);
                }
                current_body_item_count_4 = AT(uint16, current_captured_outfit_buffer_3, 10);
            }
            value_49 = 0;
            value_50 = 0;
            LOW32(current_body_item_count_6) = current_body_item_count_4;
            value_51 = current_body_item_count_4 & (uint32) ~(current_body_item_count_4 >> 31);
            while (1) {
                value_52 = value_49;
                if (value_51 == value_50)
                    break;
                value_53 = (uint32)current_body_item_pairs[2 * value_50];
                if ((current_body_item_pairs[2 * value_50] & 0xFFFFFC00) != 0xF0F10000) {
                    current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                    value_54 = (uint32)current_body_item_pairs[2 * value_50 + 1];
                    *(uint64 *)vector_2.m256_f32 = 0;
                    value_85 = value_53 | (value_54 << 32);
                    call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u, &vector_2);
                    if ((LOW8(vector_2.m256_f32[0]) & 1) != 0) {
                        ++value_49;
                        *(uint32 *)(outfit_removed_kit_list + 4 * value_52) = get_item_category_hash(current_body_item_pairs[2 * value_50]);
                    }
                }
                ++value_50;
            }
            current_body_item_count_5 = (int)current_body_item_count_6;
            value_55 = 0;
            value_83 = value_52;
            while (1) {
                if (value_55 == capture_ped_appearance_4)
                    goto LABEL_247;
                current_body_item_count_6 = value_55;
                value_56 = *(uint32 *)(outfit_work_buffer + 8 * value_55);
                value_57 = (value_87 & 0x80000000) == 0;
                item_category_hash_4 = get_item_category_hash(*(uint32 *)(outfit_work_buffer + 8 * value_55));
                value_58 = 0;
                value_59 = value_57 || item_category_hash_4 != 0;
                value_60 = value_83;
                while (value_58 < current_body_item_count_5 && value_59)
                    value_59 = current_body_item_pairs[2 * value_58++] != (uint32)value_56;
                LOW32(value_61) = 1;
                if (value_59) {
                    if ((uint32)get_category_layer_value(item_category_hash_4)) {
                        value_62 = 0;
                        LOW32(value_61) = 1;
                        while (value_62 < value_60 && (uint32)value_61)
                            value_61 = *(uint32 *)(outfit_removed_kit_list + 4 * value_62++) != item_category_hash_4;
                    } else {
                        LOW32(value_61) = 0;
                    }
                }
                if (value_87 == -5) {
                    item_info_record_5 = find_item_info_record(item_category_hash_4);
                    if (item_info_record_5 && AT(uint8, item_info_record_5, 18) == 7)
                        goto LABEL_204;
                } else {
                    if (value_87 == -6) {
                        LOW32(value_61) = is_listed_body_item(item_category_hash_4) ^ 1;
                        for (nn = 0; nn < current_body_item_count_5 && !(uint32)value_61; ++nn)
                            LOW32(value_61) = current_body_item_pairs[2 * nn] == value_56;
                    }
                    if (!(uint32)value_61 &&
                        (value_87 < 0xFFFFFFFC || (item_info_record_6 = find_item_info_record(item_category_hash_4)) != 0 &&
                                                      (AT(uint8, item_info_record_6, 19) & 1) == 0)) {
                    LABEL_204:
                        current_captured_outfit_header_2 = (uint32)captured_outfit_header;
                        value_85 = value_56;
                        call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header_2, 2u, &vector_2);
                    }
                }
                value_55 = current_body_item_count_6 + 1;
            }
        }
        has_outfit_config_changed = 0;
        if (entity) {
            arg_2 = value_2;
            goto LABEL_23;
        }
    } else {
        has_outfit_config_changed = 0;
        if (entity) {
        LABEL_23:
            LOW32(value_82) = 0;
            goto LABEL_24;
        }
    }
    has_outfit_config_changed = 0;
    return 0;
}

// Applies the waiting outfit again if the ped is still the right one.
int64 apply_pending_ready_outfit(uint64 *pointer_1) {
    uint32 value_1;
    uint8 buffer_1[12];
    int128 model_hash[2];

    if (AT(uint32, ready_outfit_data, 2048)) {
        if (!get_entity_from_handle(pointer_1))
            return 0;
        return get_ped_model_key(pointer_1) == AT(uint64, ready_outfit_data, 2056);
    }
    value_1 = 0;
    if (!(uint32)take_button_press(16) && (uint32)get_player_position(model_hash, buffer_1) && *(uint64 *)&model_hash[0] == *pointer_1 &&
        *((uint64 *)&model_hash[0] + 1) == pointer_1[1]) {
        pointer_1 = model_hash;
        return get_ped_model_key(pointer_1) == AT(uint64, ready_outfit_data, 2056);
    }
    return value_1;
}

// Builds an appearance request from a list and hands it on.
int64 submit_appearance_request(int arg_1, int64 text) {
    int64 entity, value_1, current_captured_outfit_buffer, ped_model_key, current_captured_outfit_buffer_2, value_3,
        current_captured_outfit_buffer_3;
    int value_2, value_5, value_6;
    uint32 value_4;
    int128 wide_1, wide_2, wide_3;
    uint64 buffer_1[2];

    entity = get_entity_from_handle((uint64 *)text);
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    if (arg_1 >= 35)
        return hold_outfit_base(outfit_base_records + 160LL * (uint32)arg_1 - 5584, text);
    if (arg_1 < 31) {
        current_captured_outfit_buffer = outfit_config_data + 16LL * arg_1 + 16;
    } else if (arg_1 == 31) {
        current_captured_outfit_buffer = captured_outfit_buffer;
    } else {
        current_captured_outfit_buffer = outfit_preset_records + 2056LL * (uint32)arg_1 - 65792;
    }
    if (AT(uint32, current_captured_outfit_buffer, 12) && (uint32)is_valid_pointer(value_1)) {
        ped_model_key = get_ped_model_key((uint64 *)text);
        if (arg_1 < 31) {
            current_captured_outfit_buffer_2 = outfit_config_data + 16LL * arg_1 + 16;
        } else if (arg_1 == 31) {
            current_captured_outfit_buffer_2 = captured_outfit_buffer;
        } else {
            current_captured_outfit_buffer_2 = outfit_preset_records + 2056LL * (uint32)arg_1 - 65792;
        }
        value_3 = game_2EC0430(ped_model_key, AT(uint32, current_captured_outfit_buffer_2, 12));
    } else {
        value_2 = 0;
        value_3 = 0;
    }
    if (arg_1 < 31) {
        current_captured_outfit_buffer_3 = outfit_config_data + 16LL * arg_1 + 16;
    } else if (arg_1 == 31) {
        current_captured_outfit_buffer_3 = captured_outfit_buffer;
    } else {
        current_captured_outfit_buffer_3 = outfit_preset_records + 2056LL * (uint32)arg_1 - 65792;
    }
    value_4 = -1;
    if (value_3) {
        if (JOIN64(AT(uint32, value_1, 104), AT(uint32, current_captured_outfit_buffer_3, 12)) == value_3) {
            buffer_1[0] = 1;
            wide_1 = 0u;
            wide_2 = 0u;
            wide_3 = 0u;
            buffer_1[1] = value_3;
            value_5 = value_2;
            value_6 = 0;
            return (uint32)hold_outfit_base(buffer_1, text);
        }
    }
    return value_4;
}

// Puts a model's ready outfit on a ped.
int64 apply_ready_outfit_to_ped(uint64 arg_1, uint64 *pointer_1) {
    int64 entity, entity_2, value_2, game_global_pointer, ready_outfit_list, ped_model_key_2, current_ready_outfit_data;
    uint32 value_1, value_4, value_7, value_8;
    uint64 ped_model_key, value_6;
    int value_3, value_5, value_9;
    bool value_10;
    int *pointer_2;

    value_6 = arg_1;
    entity = get_entity_from_handle(pointer_1);
    entity_2 = entity;
    value_1 = 0;
    if (entity)
        value_2 = AT(uint64, entity, 32);
    else
        value_2 = 0;
    value_7 = 0;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    value_9 = 0;
    value_10 = entity_2 != game_global_pointer;
    if ((uint32)is_valid_pointer(value_2)) {
        if ((uint32)is_ped_safe_to_use(entity_2)) {
            if (AT(uint32, value_2, 612) == -156825994 && !(uint32)is_model_allowed(HIGH32(value_6))) {
                ped_model_key = get_ped_model_key(pointer_1);
                if (!(uint32)is_model_allowed(ped_model_key) && (entity_2 != game_global_pointer || !(uint32)take_button_press(16))) {
                    ready_outfit_list = get_ready_outfit_list(HIGH32(value_6), &value_7);
                    value_8 = value_7;
                    if (value_7 <= 0x140) {
                        value_3 = value_9;
                        value_1 = 0;
                        value_4 = 0;
                        pointer_2 = (int *)(ready_outfit_list + 4);
                        LOW8(value_3) = value_10;
                        value_9 = value_3;
                        while ((uint32)is_valid_pointer(ready_outfit_list) && value_4 < value_8) {
                            if (*(pointer_2 - 1) == (uint32)value_6) {
                                missing_required_item = 0;
                                value_5 = 32;
                                ped_model_key_2 = get_ped_model_key(pointer_1);
                                current_ready_outfit_data = ready_outfit_data;
                                value_1 = 0;
                                AT(uint64, ready_outfit_data, 2056) = ped_model_key_2;
                                LOW32(ped_model_key_2) = value_9;
                                AT(uint64, current_ready_outfit_data, 2040) = 0;
                                AT(uint32, current_ready_outfit_data, 2048) = ped_model_key_2;
                                if ((uint32)are_required_items_present(*pointer_2, 0, &value_5) && AT(uint32, ready_outfit_data, 2040))
                                    return (uint32)apply_pending_ready_outfit(pointer_1);
                                return value_1;
                            }
                            ++value_4;
                            pointer_2 += 8;
                            ready_outfit_list += 32;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Builds an appearance request with one gender body item and applies it to a ped.
int64 apply_body_type_request(uint32 arg_1, int128 *pointer_1) {
    int64 result, value_1, value_2;
    int128 wide_1;
    uint64 buffer_1[10];

    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_1);
    result = buffer_1[0];
    if (LOW16(buffer_1[0]) != 0xFFFF) {
        value_1 = LOW32(buffer_1[0]);
        wide_1 = *pointer_1;
        value_2 = LOW32(buffer_1[0]);
        call_native_guarded(NATIVE_COPY_APPEARANCE_OF_PED_TO_OUTFIT_COLLECTION, &wide_1, 3u, buffer_1);
        *(uint64 *)&wide_1 = *((uint32 *)&data_2440e0 + arg_1);
        *((uint64 *)&wide_1 + 1) = value_1;
        value_2 = 1035335258;
        call_native_guarded(NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT, &wide_1, 3u, buffer_1);
        *(uint64 *)&wide_1 = value_1;
        return call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &wide_1, 1u, buffer_1);
    }
    return result;
}

// Builds an appearance request that removes one clothing item from a ped.
int64 request_remove_clothing_item(int128 *pointer_1, uint32 arg_1) {
    int64 result, value_3;
    uint32 value_1;
    int128 wide_1, wide_2;
    int value_2;
    uint64 buffer_1[10];

    memset(buffer_1, 0, 32);
    result = call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_1);
    value_1 = buffer_1[0];
    if (LOW16(buffer_1[0]) != 0xFFFF) {
        wide_1 = *pointer_1;
        buffer_1[0] = 0;
        wide_2 = wide_1;
        value_3 = value_1;
        call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &wide_2, 3u, buffer_1);
        if ((buffer_1[0] & 1) != 0)
            capture_and_repair_outfit(pointer_1, value_1);
        buffer_1[0] = 0;
        *(uint64 *)&wide_2 = value_1;
        *((uint64 *)&wide_2 + 1) = arg_1;
        call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &wide_2, 2u, buffer_1);
        value_2 = buffer_1[0] & 1;
        if ((buffer_1[0] & 1) != 0 && (uint8)game_6048470(value_1, 6, 0.0)) {
            redress_item_id = value_1;
            redress_item_record = *(uint128 *)(((uint16)value_1 << 7) + 0xB506570LL);
            redress_ped_handle = *pointer_1;
            redress_wait_frames = 0;
            is_redress_pending = 1;
            outfit_settle_until_frame = menu_frame_counter + 60;
            return write_log_line("wdbg REMOVE %x requested", arg_1);
        } else {
            *(uint64 *)&wide_2 = value_1;
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &wide_2, 1u, buffer_1);
            return write_log_line("wdbg REMOVE %x failed (remove %d)", arg_1, value_2);
        }
    }
    return result;
}

// Returns the item array and count of an appearance request record.
int64 get_request_item_array(int64 ped_appearance_record, uint32 *pointer_1) {
    int64 result;
    int value_1;

    if (ped_appearance_record && (result = AT(uint64, ped_appearance_record, 80)) != 0) {
        value_1 = 0;
        if (AT(uint32, ped_appearance_record, 76) < 0x100u)
            value_1 = AT(uint32, ped_appearance_record, 76);
    } else {
        result = 0;
        value_1 = 0;
    }
    *pointer_1 = value_1;
    return result;
}

// Fills an appearance request from saved items and applies it to a ped.
int64 apply_saved_items_to_ped(uint32 swapped_model_name, uint8 *ped_appearance_record) {
    uint32 value_1, swapped_model_name_4;
    int64 value_2, swapped_model_name_2, value_3, swapped_model_name_3;
    int append_item_to_list_2, value_4;
    Vec256 vector_1;
    uint8 *pointer_1;
    uint64 buffer_1[4];

    vector_1 = outfits_block_244b80;
    if (!ped_appearance_record || ped_appearance_record[123] != 1 || ped_appearance_record[124] ||
        (pointer_1 = ped_appearance_record, ped_appearance_record[125] == 1)) {
        value_1 = 0;
        call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_1);
        if (LOW16(vector_1.m256_f32[0]) > 0xBFuLL)
            return value_1;
        pointer_1 = (uint8 *)((LOW16(vector_1.m256_f32[0]) << 7) + 189818224LL);
    }
    game_401050(GAME_B4F8B50);
    *((uint32 *)pointer_1 + 19) = 0;
    swapped_model_name_4 = swapped_model_name;
    value_2 = 0;
    swapped_model_name_3 = swapped_model_name;
    do {
        if (value_2 >= *(int *)(saved_item_sets + 2044LL * swapped_model_name))
            break;
        append_item_to_list_2 =
            append_item_to_list(pointer_1, *(uint32 *)(2044LL * swapped_model_name + 8 + saved_item_sets + 8 * value_2 - 4),
                                *(uint32 *)(2044LL * swapped_model_name + 8 + saved_item_sets + 8 * value_2));
        ++value_2;
    } while (append_item_to_list_2);
    game_401000(GAME_B4F8B50);
    if (pointer_1 == ped_appearance_record) {
        return 1;
    } else {
        swapped_model_name_2 = swapped_model_name_3;
        value_3 = LOW32(vector_1.m256_f32[0]);
        value_4 = *(uint32 *)(4 * swapped_model_name_3 + 0x92000008F0LL);
        *(uint32 *)(4 * swapped_model_name_3 + 0x92000008F0LL) = 0;
        buffer_1[0] = *((uint32 *)&data_2440e0 + swapped_model_name_2);
        buffer_1[1] = value_3;
        buffer_1[2] = 1035335258;
        call_native_guarded(NATIVE_COPY_OUTFIT_COLLECTION_TO_PERSCHAR_OUTFIT, buffer_1, 3u, &vector_1);
        buffer_1[0] = value_3;
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, buffer_1, 1u, &vector_1);
        *(uint32 *)(4 * swapped_model_name_2 + 0x92000008F0LL) = value_4;
        return find_ped_appearance_record(swapped_model_name_4, 0x3DB5F65Au) == (uint64)pointer_1;
    }
}

// ============================================================================
//  Outfit Bases
// ============================================================================

extern Vec256 ymmword_2DE950;

// Saves and puts back each character's clothes and head, with fallbacks.
char keep_stored_character_look(double amount_1) {
    int64 text, current_outfit_config_data, j, value_1, i, swapped_model_name, value_5, value_6, value_7, value_8, value_9, value_10,
        game_global_pointer_2, entity;
    int64 ped_appearance_record, request_item_array_3, swapped_model_name_3, ped_appearance_record_2, swapped_model_name_4,
        ped_appearance_record_3, current_saved_item_sets_2, bodyguard_handle, value_13, k, value_16, value_17, value_19, catalog_entry_name;
    int64 value_20, value_22, value_23, value_24, value_26, value_27, value_28, table_object, value_29, swapped_model_name_5, ii, kk,
        value_32, current_appearance_pack_table;
    int64 mm, nn, value_33, i1, entity_2, value_37, i3, current_pending_menu_row_action, value_38, value_39, n, value_42, value_45,
        value_46;
    int64 value_47, value_48, value_49, value_52, current_queued_outfit_file_request, value_54, current_outfit_retry_schedule, value_56,
        current_captured_outfit_buffer, current_captured_outfit_buffer_2, value_58, worn_items_2, value_59, value_60;
    int64 value_61, swapped_model_name_6, value_63, i4, value_67, value_68, value_74, value_76, i5, value_82, value_83, value_84, entity_3,
        value_85;
    int64 entity_4, entity_5, value_87, value_88, value_93, item_table_value_2, table_object_2, value_98, current_swap_slot_table, value_99,
        table_object_3, table_object_4, table_object_5, ped_wardrobe_container;
    int64 ped_wardrobe_container_2, value_106, entity_6, entity_7, value_107, value_108, i2, value_111, entity_8, value_112,
        current_nearby_ped_snapshot, entity_9, game_global_pointer_4, ped_3;
    int64 value_116, swapped_model_name_8, value_118, entity_10, entity_11, entity_12, value_119, item_table_value_4, bodyguard_handle_2,
        swapped_model_name_9, value_121, swapped_model_name_10, value_122, item_table_value_6;
    int64 value_124, bodyguard_slot, current_captured_outfit_buffer_3, entity_13, value_128, current_captured_outfit_buffer_5, value_129,
        current_outfit_config_data_5, value_131, value_132, value_133, table_object_6, value_136, entity_14;
    int64 entity_15, value_140, value_141, game_global_pointer_5, bodyguard_handle_4, swapped_model_name_11;
    int ped_body_state, ped_body_state_2, value_2, value_3, memcmp_2, value_4, do_pairs_contain_item_2, current_outfit_config_data_3,
        does_outfit_cover_body_2, game_global_pointer, items_to_ped, value_11, does_outfit_cover_body_3, value_12;
    int value_14, current_outfit_file_request, value_15, value_18, value_25, value_30, jj, value_31, current_soft_swap_status_size,
        value_34, current_is_look_keeping_requested, value_36, value_40, is_entity_query_true_2;
    int current_outfit_part_check_index, value_53, value_55, target_ped_gender, worn_items, game_global_pointer_3, swapped_model_name_7,
        value_65, value_66, value_69, value_72, value_75, value_77, value_78;
    int current_menu_command_code, value_79, target_ped_gender_2, value_86, value_89, value_91, give_weapon, value_95, item_table_index,
        value_101, value_102, value_105, item_category_hash, value_109;
    int value_110, entity_health, ped_max_health, ped_max_health_2, value_113, value_114, is_valid, protagonist_index, value_123,
        current_animation_target_limit, current_animation_target_limit_2, ped_model_key_2, outfit_to_ped, current_missing_required_item;
    int value_134, ped_head_item, ped_head_item_2, value_135, value_137, value_138;
    uint8 current_outfit_config_data_2;
    uint32 swapped_model_name_2, file_2, value_21, value_62, value_64, value_80, current_menu_command_code_2, value_90, value_92,
        current_soft_swap_status_size_2, value_96, value_97, value_100, value_104;
    uint32 compare_worn_items_2, vehicle_seat_occupant, value_115, value_139;
    int filter_usable_outfit_items_2;
    uint64 current_pending_outfit_item, value_43, value_44, value_57, value_71, value_94, value_103, ped_2, value_120, ped_model_key;
    int16 value_35;
    bool value_41, value_50, value_70, value_73, value_117, value_125, value_126, value_130;
    char value_51, value_81, value_127;
    float amount_2, amount_3;
    Vec256 vector_1, model_hash, vector_2;
    int128 current_captured_outfit_block, model_hash_2;
    uint32 *current_saved_item_sets;
    uint32 *pointer_1;
    int *current_character_swap_records;
    Vec256 *pointer_2;
    char *request_item_array;
    char *request_item_array_2;
    const char *text_2;
    uint128 *pointer_3;
    char *text_1;
    const char *text_3;
    const char *text_4;
    char *text_5;
    const char *text_6;
    uint8 *ped_appearance_record_4;
    uint32 *loader_file_channel;
    uint32 *current_outfit_config_data_4;
    char *text_7;
    uint8 *pointer_4;
    uint8 *m;
    uint64 *pointer_5;
    char *text_8;
    uint8 *text_9;
    int *item_table_value;
    char *text_10;
    uint8 *text_11;
    uint8 *utf8_string;
    uint8 *utf8_string_2;
    uint8 *text_12;
    int *current_character_swap_records_2;
    uint64 *pointer_6;
    uint32 *current_outfit_load_work_area;
    uint32 *pointer_7;
    char *text_13;
    uint64 *current_local_player_slot_table;
    char *text_14;
    uint8 *text_15;
    uint8 *text_16;
    uint8 *catalog_entry_name_2;
    uint32 *current_worn_item_buffer;
    const char *text_17;
    uint32 *pointer_8;
    char *text_18;
    uint8 *text_19;
    Vec256 *pointer_9;
    uint8 *text_20;
    uint8 *text_21;
    int64 *pointer_10;
    uint8 *pointer_11;
    uint8 *utf8_string_3;
    char *text_22;
    uint8 *append_string_2;
    uint8 *append_number_2;
    uint8 *text_23;
    uint8 *text_24;
    uint8 *text_25;
    int128 *item_table_value_3;
    uint64 *pointer_12;
    uint8 *text_26;
    uint8 *text_27;
    char *text_28;
    uint8 *text_29;
    int128 *item_table_value_5;
    char *text_30;
    char *text_31;
    const char *text_32;
    uint64 *bodyguard_handle_3;
    char *text_33;
    uint8 *text_34;
    int64 *current_captured_outfit_buffer_4;
    int64 *pointer_13;
    int *pointer_14;
    const char *text_35;
    int64 *pointer_15;
    int64 *current_captured_outfit_buffer_6;
    uint32 *item_definition;
    Vec256 *pointer_16;
    Vec256 *pointer_17;
    int *pointer_18;
    int buffer_1[3];
    uint8 *ped_appearance_record_5;
    int *current_character_swap_records_3;
    int128 *pointer_19;

    if ((*(uint64 *)0x9200000E30) != outfits_int_2e2644) {
        current_outfit_config_data = (*(uint64 *)0x9200000E30);
        text = "stored look: a write of the story stopped (%d)";
        outfits_int_2e2644 = (*(uint64 *)0x9200000E30);
        write_log_line("stored look: a write of the story stopped (%d)", (*(uint64 *)0x9200000E30));
    }
    if ((game_blocking_state_flags & 5) == 0) {
        if (!(*(uint64 *)0x92000008F0) && !is_character_change_running() && (menu_frame_counter & 0xF) != 0)
            goto LABEL_109;
        *(uint128 *)&model_hash.m256_f32[4] = 0u;
        memset(&vector_1, 0, sizeof(vector_1));
        if (!(uint32)get_player_position((int128 *)&model_hash, &model_hash_2))
            *(uint128 *)model_hash.m256_f32 = 0u;
        text = NATIVE_GET_PARTNER_PED;
        current_outfit_config_data = 0;
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_1);
        amount_1 = *(double *)vector_1.m256_f32;
        *(uint128 *)&model_hash.m256_f32[4] = *(uint128 *)vector_1.m256_f32;
        value_1 = 4;
        for (i = 0;; i = swapped_model_name_11 + 1) {
            if (i == 2)
                goto LABEL_109;
            text = (uint32)i;
            current_outfit_config_data = (int64)&model_hash;
            ped_body_state = get_ped_body_state(i, &model_hash);
            swapped_model_name_11 = i;
            LOW32(current_character_swap_records_3) = ped_body_state;
            if (ped_body_state)
                break;
            text = (uint32)i;
            current_outfit_config_data = (int64)&model_hash.m256_f32[4];
            ped_body_state_2 = get_ped_body_state(i, (int64)&model_hash.m256_f32[4]);
            pointer_2 = (Vec256 *)&model_hash.m256_f32[4];
            i = swapped_model_name_11;
            if (ped_body_state_2 == 1)
                goto LABEL_23;
            if (ped_body_state_2) {
                current_outfit_config_data = 0;
                text = 0;
                pointer_2 = (Vec256 *)&model_hash.m256_f32[4];
            LABEL_27:
                value_2 = *((uint32 *)&data_2440e0 + i);
                goto LABEL_28;
            }
            current_outfit_config_data = 0;
            LOW8(text) = 1;
            pointer_2 = (Vec256 *)&model_hash.m256_f32[4];
            if (character_swap_records[38 * swapped_model_name_11])
                goto LABEL_27;
        LABEL_29:
            pointer_19 = (int128 *)pointer_2;
            if ((player_state_flags & 0x10) != 0)
                goto LABEL_60;
            swapped_model_name = swapped_model_name_11;
            LOW32(entity_15) = text;
            LOW32(bodyguard_handle_4) = current_outfit_config_data;
            ped_appearance_record_5 = (uint8 *)find_ped_appearance_record(swapped_model_name_11, 0x3DB5F65Au);
            request_item_array = (char *)get_request_item_array(ped_appearance_record_5, &value_138);
            value_3 = value_138;
            request_item_array_2 = request_item_array;
            value_141 = value_1;
            game_global_pointer_5 = value_138;
            if (value_138 && value_138 == *(uint32 *)(saved_item_sets + 2044 * swapped_model_name)) {
                text = (int64)request_item_array;
                memcmp_2 = memcmp(request_item_array, (uint64 *)(2044 * swapped_model_name + saved_item_sets + 4), 8LL * value_138);
                value_3 = game_global_pointer_5;
                LOW8(text) = memcmp_2 == 0;
            } else {
                text = 0;
            }
            current_outfit_config_data = (uint32)bodyguard_handle_4;
            if (!((uint8)text | (uint8)bodyguard_handle_4)) {
                if (*(uint32 *)(4 * swapped_model_name + 0x92000008F0LL)) {
                    value_136 = 2044 * swapped_model_name;
                    LOW32(entity_14) = *(uint32 *)(saved_item_sets + 2044 * swapped_model_name);
                    if ((uint32)entity_14) {
                        value_4 = 0;
                        if (value_3) {
                            value_5 = value_141 + saved_item_sets;
                            value_6 = 0;
                            value_139 = text;
                            value_7 = (uint32)entity_14 & ~((int)entity_14 >> 31);
                            while (value_7 != value_6) {
                                do_pairs_contain_item_2 =
                                    do_pairs_contain_item(request_item_array_2, value_3, *(uint32 *)(value_5 + 8 * value_6));
                                value_3 = game_global_pointer_5;
                                value_4 += do_pairs_contain_item_2;
                                ++value_6;
                            }
                            current_outfit_config_data = (uint32)bodyguard_handle_4;
                            text = value_139;
                            if (2 * value_4 >= (int)entity_14) {
                                swapped_model_name = swapped_model_name_11;
                                LOW8(value_4) =
                                    (uint32)(menu_frame_counter - *((uint32 *)&item_retry_records + 3 * swapped_model_name_11 + 2)) > 0x12B
                                        ? 0
                                        : *((uint8 *)&item_retry_records + 12 * swapped_model_name_11 + 2) + 1;
                                text_2 = "a script had changed some";
                            } else {
                                swapped_model_name = swapped_model_name_11;
                                LOW8(value_4) = 0;
                                text_2 = "the story had written the other body's";
                            }
                        } else {
                            text_2 = "the story had written the other body's";
                        }
                        value_8 = 12 * swapped_model_name;
                        *((uint8 *)&item_retry_records + value_8 + 2) = value_4;
                        *(uint32 *)((char *)&item_retry_records + value_8 + 8) = menu_frame_counter;
                        if ((uint8)value_4 <= 2u) {
                            current_outfit_config_data = (int64)ped_appearance_record_5;
                            text = (uint32)swapped_model_name;
                            text_3 = text_2;
                            items_to_ped = apply_saved_items_to_ped(swapped_model_name, ped_appearance_record_5);
                            value_1 = value_141;
                            if (!items_to_ped)
                                goto LABEL_60;
                            value_10 = 6 * swapped_model_name_11;
                            game_global_pointer_2 = AT(uint32, saved_item_sets, value_136);
                            text = "stored look: %s's put back (%d pieces, %s)";
                            text_4 = text_3;
                            goto LABEL_63;
                        }
                    }
                }
            }
            if (!ped_appearance_record_5) {
                *(uint32 *)(4 * swapped_model_name + 0x92000008F0LL) = 0;
                value_1 = value_141;
                goto LABEL_60;
            }
            value_1 = value_141;
            if (((value_3 == 0) & (uint8)entity_15) != 0)
                goto LABEL_60;
            if ((uint8)text)
                goto LABEL_56;
            current_outfit_config_data_2 = current_outfit_config_data;
            current_outfit_config_data_3 = (uint8)current_outfit_config_data;
            current_outfit_config_data = (int64)request_item_array_2;
            text = swapped_model_name_11;
            LOW32(ped_appearance_record_5) = current_outfit_config_data_3;
            does_outfit_cover_body_2 =
                does_outfit_cover_body(swapped_model_name_11, request_item_array_2, value_3, current_outfit_config_data_3);
            if (!(current_outfit_config_data_2 ^ 1 | (does_outfit_cover_body_2 >= 0))) {
                text = get_entity_from_handle(pointer_19);
                does_outfit_cover_body_2 = get_ped_head_item(text);
            }
            if (does_outfit_cover_body_2) {
                game_global_pointer = game_global_pointer_5;
                pointer_3 = (uint128 *)(saved_item_sets + 2044 * swapped_model_name_11 + 4);
                text = (int64)pointer_3;
                memcpy(pointer_3, request_item_array_2, 8 * game_global_pointer_5);
                current_outfit_config_data = (uint32)bodyguard_handle_4;
                *((uint32 *)pointer_3 - 1) = game_global_pointer;
            LABEL_56:
                value_9 = 12 * swapped_model_name_11;
                *(uint32 *)((char *)&item_retry_records + value_9 + 4) = 0;
                LOW8(current_outfit_config_data) = (*((uint8 *)&item_retry_records + value_9 + 1) == 0) | current_outfit_config_data ^ 1;
                if (!(uint8)current_outfit_config_data) {
                    text_1 = (char *)&item_retry_records + value_9;
                    text = get_entity_from_handle(pointer_19);
                    if ((uint32)get_ped_head_item(text)) {
                        text_1[1] = 0;
                    } else {
                        current_outfit_config_data = game_global_pointer_5;
                        if ((uint32)current_character_swap_records_3) {
                            if ((uint32)(menu_frame_counter - *((uint32 *)text_1 + 2)) >= 0x3D && !is_redress_pending &&
                                !DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
                                !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage &&
                                !outfit_apply_stage && !menu_command_code) {
                                text = saved_item_sets + 2044 * swapped_model_name_11 + 4;
                                if ((uint32)load_outfit_items((uint32 *)text, game_global_pointer_5, 2u, 0, 1u)) {
                                    text = (int64)&model_hash;
                                    text_1[1] = (text_1[1] + 1) & 3;
                                    *((uint32 *)text_1 + 2) = menu_frame_counter;
                                    redress_ped_from_records((int128 *)&model_hash);
                                }
                            }
                        }
                    }
                }
                goto LABEL_60;
            }
            value_11 = *((uint32 *)&item_retry_records + 3 * swapped_model_name_11 + 1);
            if (!value_11)
                value_11 = menu_frame_counter | 1;
            text_5 = (char *)&item_retry_records + 12 * swapped_model_name_11;
            *((uint32 *)text_5 + 1) = value_11;
            if (menu_frame_counter - value_11 >= 45 && (uint8)*text_5 <= 3u && !is_redress_pending && !DWORD1(outfits_block_2d1528) &&
                !(uint32)outfit_change_busy_state && !(uint32)model_change_stage && !pending_character_swap_steps && !soft_swap_stage &&
                !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage && !menu_command_code) {
                if (!(uint8)bodyguard_handle_4)
                    goto LABEL_81;
                entity = get_entity_from_handle(pointer_19);
                if (!(uint32)get_ped_head_item(entity) ||
                    (swapped_model_name_2 = swapped_model_name_11, *(uint32 *)(4 * swapped_model_name_11 + 0x92000008F0LL) = 0,
                     apply_body_type_request(swapped_model_name_2, pointer_19),
                     ped_appearance_record = find_ped_appearance_record(swapped_model_name_2, 0x3DB5F65Au),
                     request_item_array_3 = get_request_item_array(ped_appearance_record, buffer_1),
                     does_outfit_cover_body_3 = does_outfit_cover_body(swapped_model_name_2, request_item_array_3, buffer_1[0], 1),
                     text_6 = "what is worn", !does_outfit_cover_body_3)) {
                LABEL_81:
                    swapped_model_name_3 = swapped_model_name_11;
                    bodyguard_handle_4 = 2044 * swapped_model_name_11;
                    text_6 = "the last good look";
                    if (!(uint32)does_outfit_cover_body(swapped_model_name_11, saved_item_sets + 2044 * swapped_model_name_11 + 4,
                                                        *(uint32 *)(saved_item_sets + 2044 * swapped_model_name_11),
                                                        (int)ped_appearance_record_5)) {
                        ped_appearance_record_2 = find_ped_appearance_record(swapped_model_name_3, 0x13CBED55u);
                        text_6 = "the second look";
                        if (!filter_usable_outfit_items(swapped_model_name_3, ped_appearance_record_2, (uint32)ped_appearance_record_5)) {
                            *(uint64 *)&amount_1 = 0xFFFF;
                            value_137 = 0;
                            current_captured_outfit_block = *((uint32 *)&data_2440e0 + swapped_model_name_3);
                            pointer_18 = &value_137;
                            vector_2 = outfits_block_244b80;
                            call_native_guarded(NATIVE_GET_DEFAULT_OUTFIT_COLLECTION_FOR_PERSCHAR, &current_captured_outfit_block, 3u,
                                                &vector_2);
                            if (LOW16(vector_2.m256_f32[0]) > 0xBFuLL) {
                                *(uint64 *)&current_captured_outfit_block = LOW32(vector_2.m256_f32[0]);
                                call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_block, 1u, &vector_2);
                            } else {
                                filter_usable_outfit_items_2 =
                                    filter_usable_outfit_items(swapped_model_name_11, (LOW16(vector_2.m256_f32[0]) << 7) + 189818224LL,
                                                               (uint32)ped_appearance_record_5);
                                *(uint64 *)&current_captured_outfit_block = LOW32(vector_2.m256_f32[0]);
                                call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_block, 1u, &vector_2);
                                text_6 = "the game's default";
                                if (filter_usable_outfit_items_2)
                                    goto LABEL_104;
                            }
                            swapped_model_name_4 = swapped_model_name_11;
                            ped_appearance_record_3 = find_ped_appearance_record(swapped_model_name_11, 0x3DB5F65Au);
                            filter_usable_outfit_items(swapped_model_name_4, ped_appearance_record_3, (uint32)ped_appearance_record_5);
                            current_saved_item_sets_2 = saved_item_sets;
                            bodyguard_handle = bodyguard_handle_4;
                            value_12 = AT(uint32, saved_item_sets, bodyguard_handle_4);
                            value_13 = saved_item_sets + bodyguard_handle_4;
                            if (value_12 == 255)
                                value_12 = 254;
                            value_14 = outfits_data_243788[swapped_model_name_4];
                            text_6 = "the rest and the own head";
                            *(uint32 *)(value_13 + 8LL * value_12 + 4) = value_14;
                            AT(uint32, current_saved_item_sets_2, bodyguard_handle) = value_12 + 1;
                            *(uint32 *)(value_13 + 8LL * value_12 + 8) = 1155669136;
                        LABEL_104:
                            LOW32(swapped_model_name_3) = swapped_model_name_11;
                        }
                    }
                    ped_appearance_record_4 = (uint8 *)find_ped_appearance_record(swapped_model_name_3, 0x3DB5F65Au);
                    if (!(uint32)apply_saved_items_to_ped(swapped_model_name_3, ped_appearance_record_4))
                        text_6 = "nothing, it could not be written";
                }
                value_10 = 6 * swapped_model_name_11;
                ++*text_5;
                text_5[1] = 1;
                AT(uint64, text_5, 4) = 0;
                game_global_pointer_2 = game_global_pointer_5;
                text = "stored look: %s's had no head (%d pieces), made from %s";
                text_4 = text_6;
            LABEL_63:
                current_outfit_config_data = (int64)&aLucia_1[value_10];
                write_log_line(text, current_outfit_config_data, game_global_pointer_2, text_4);
            }
        LABEL_60:
            value_1 += 2044;
        }
        pointer_2 = &model_hash;
        if (ped_body_state != 1) {
            current_outfit_config_data = 0;
            text = 0;
            pointer_2 = &model_hash;
            goto LABEL_27;
        }
    LABEL_23:
        LOW8(current_outfit_config_data) = 1;
        if (*((uint8 *)&item_retry_records + 12 * i + 1)) {
            LOW8(text) = 1;
            goto LABEL_27;
        }
        value_2 = 0;
        LOW8(text) = 1;
    LABEL_28:
        *(uint32 *)(4 * i + 0x92000008F0LL) = value_2;
        goto LABEL_29;
    }
    current_saved_item_sets = (uint32 *)saved_item_sets;
    pointer_1 = &outfits_data_2e2658;
    current_character_swap_records = character_swap_records;
    current_outfit_config_data = 0;
    text = (int64)&data_2440e0;
    for (j = 0; j != 8 && (game_blocking_state_flags & 4) != 0; j += 4) {
        *((uint64 *)pointer_1 - 1) = 0;
        *pointer_1 = 0;
        *current_saved_item_sets = 0;
        if (*current_character_swap_records)
            AT(uint32, j, 0x92000008F0LL) = *(uint32 *)((char *)&data_2440e0 + j);
        pointer_1 += 3;
        current_saved_item_sets += 511;
        current_character_swap_records += 38;
    }
LABEL_109:
    loader_file_channel = (uint32 *)get_loader_file_channel();
    if (outfits_byte_2e2670) {
        current_outfit_file_request = outfit_file_request;
        if (outfit_file_request) {
            if (!loader_file_channel) {
            LABEL_122:
                if (current_outfit_file_request == 1) {
                    current_outfit_config_data_4 = (uint32 *)outfit_config_data;
                    for (k = 768; k; --k)
                        *current_outfit_config_data_4++ = 0;
                }
                text_7 = "helper not answering";
                goto LABEL_130;
            }
            if (loader_file_channel[3] == loader_file_channel[2]) {
                value_15 = loader_file_channel[8];
                if (outfit_file_request == 1) {
                    if (value_15)
                        text = -1;
                    else
                        text = (uint32)loader_file_channel[7];
                    load_outfit_presets_data(text);
                    goto LABEL_131;
                }
                text_7 = "write error";
                if (!value_15)
                    text_7 = "saved";
            LABEL_130:
                text = (int64)translate_text(text_7);
                set_outfit_status_text(text);
            LABEL_131:
                outfit_file_request = 0;
                goto LABEL_132;
            }
            if (menu_frame_counter - int_2e2674 >= 301) {
                current_outfit_file_request = outfit_file_request;
                goto LABEL_122;
            }
        }
    } else {
        outfits_byte_2e2670 = 1;
        if (loader_file_channel) {
            current_outfit_config_data = 1;
            text = (int64)loader_file_channel;
            post_outfit_file_request(loader_file_channel, 1, 0);
        } else if (get_old_loader_block()) {
            text = (int64)translate_text("loader update needed: not read");
            set_outfit_status_text(text);
        } else {
            current_outfit_config_data = outfit_config_data;
            file_2 = read_file_into_buffer("/data/leonida/config/outfits.cfg", outfit_config_data, 0x4000u);
            text = file_2;
            load_outfit_presets_data(file_2);
        }
    }
LABEL_132:
    if ((uint32)(selected_outfit_slot - 31) >= 0xFFFFFFE2) {
        value_16 = selected_outfit_slot - 1LL;
        text = 16 * value_16;
        value_17 = outfit_config_data + 16;
        value_18 = *(uint32 *)(outfit_config_data + 16 * value_16 + 16) ^
                   ((AT(uint32, outfit_config_data, 8) << 8) + *(uint16 *)(outfit_config_data + 16 * value_16 + 26));
        pointer_4 = (uint8 *)(outfit_config_data + 24LL * (uint32)value_16 + 2352);
        for (m = pointer_4;; ++m) {
            current_outfit_config_data = *m;
            if (!*m)
                break;
            value_18 = current_outfit_config_data + 31 * value_18;
        }
        if ((uint32)value_16 != applied_outfit_slot_index || value_18 != outfit_status_text_size) {
            applied_outfit_slot_index = selected_outfit_slot - 1;
            outfit_status_text_size = value_18;
            value_19 = 16LL * (uint32)value_16;
            if (*(uint16 *)(value_17 + value_19 + 10)) {
                pointer_5 = (uint64 *)(value_19 + value_17);
                if (!(uint32)is_model_allowed(*pointer_5)) {
                    value_39 = *pointer_5;
                    current_local_player_slot_table = (uint64 *)local_player_slot_table;
                    for (n = 0;; ++n) {
                        if (n == 2492) {
                            catalog_entry_name_2 = &vector_2;
                            *(uint64 *)vector_2.m256_f32 = 63;
                            target_ped_gender = get_target_ped_gender(value_39);
                            append_gender_tag(&vector_2, target_ped_gender);
                            goto LABEL_438;
                        }
                        if (*current_local_player_slot_table == value_39)
                            break;
                        current_local_player_slot_table = (uint64 *)((char *)current_local_player_slot_table + 12);
                    }
                    *(uint64 *)vector_2.m256_f32 = 63;
                    target_ped_gender_2 = get_target_ped_gender(value_39);
                    append_gender_tag(&vector_2, target_ped_gender_2);
                    catalog_entry_name_2 = get_catalog_entry_name(n);
                LABEL_438:
                    if (*catalog_entry_name_2 == 46)
                        applied_outfit_slot_index = -1;
                    if (*pointer_4) {
                        copy_text_escaping_markup(&outfit_status_markup, 28, pointer_4);
                        pointer_11 = &outfits_data_2e26bf;
                        do
                            value_130 = *++pointer_11 == 0;
                        while (!value_130);
                        current_outfit_config_data = (int64)&outfits_data_2e270c;
                        text = (int64)append_string(pointer_11, " / ");
                        catalog_entry_name = (int64)catalog_entry_name_2;
                        goto LABEL_144;
                    }
                    utf8_string_3 = copy_utf8_string(&outfit_status_markup, &outfits_data_2e26f4, catalog_entry_name_2);
                    value_88 = 0;
                    value_89 = *(uint16 *)(outfit_config_data + value_19 + 26);
                    while (value_89 != (uint32)value_88) {
                        if ((*(uint32 *)(outfit_config_data + 8 * (value_88 + *(uint16 *)(outfit_config_data + value_19 + 24)) + 3072) &
                             0xFFFFFC00) == 0xF0F10000) {
                            value_89 = value_88;
                            break;
                        }
                        ++value_88;
                    }
                    append_string_2 = append_string(utf8_string_3, " (");
                    append_number_2 = append_number(append_string_2, value_89);
                    text_9 = translate_text(" items)");
                    current_outfit_config_data = (int64)&outfits_data_2e270c;
                    text = (int64)append_number_2;
                LABEL_143:
                    catalog_entry_name = (int64)text_9;
                LABEL_144:
                    copy_utf8_string(text, &outfits_data_2e270c, catalog_entry_name);
                    ++game_native_call_count;
                    goto LABEL_145;
                }
                text_8 = "Model unavailable";
            } else {
                text_8 = "empty";
            }
            text_9 = translate_text(text_8);
            text = (int64)&outfit_status_markup;
            current_outfit_config_data = (int64)&outfits_data_2e270c;
            goto LABEL_143;
        }
    }
LABEL_145:
    if (outfit_file_request || menu_command_code | HIGH32(outfit_apply_stage))
        goto LABEL_147;
    LOW8(current_outfit_config_data) = menu_page_number == 62;
    LOW8(text) = menu_page_number == 62 && (uint32)selected_menu_row < 0x13;
    if ((uint8)text == 1) {
        value_29 = 48LL * (uint32)selected_menu_row;
        text_10 = (char *)&outfits_data_222d00;
    LABEL_275:
        text_14 = &text_10[value_29];
        goto LABEL_276;
    }
    LOW8(current_outfit_config_data) = menu_page_number == 196;
    LOW8(text) = menu_page_number == 196 && (uint32)selected_menu_row < 2;
    if ((uint8)text == 1) {
        value_29 = 48LL * (uint32)selected_menu_row;
        text_10 = (char *)&outfits_data_223090;
        goto LABEL_275;
    }
    LOW8(current_outfit_config_data) = (uint32)selected_menu_row < 2;
    LOW8(text) = (uint32)selected_menu_row < 2 && menu_page_number == 197;
    if ((uint8)text == 1) {
        value_29 = 48LL * (uint32)selected_menu_row;
        text_10 = (char *)&outfits_data_2230f0;
        goto LABEL_275;
    }
    text_14 = (char *)&outfits_data_223150 + 48 * selected_menu_row;
    current_outfit_config_data = 0;
    if ((uint32)selected_menu_row >= 0xB)
        text_14 = 0;
    if (menu_page_number != 252)
        text_14 = 0;
LABEL_276:
    value_40 = -1;
    if (!is_menu_open || is_game_input_blocked || game_blocking_state_flags || integrity_block_frame || !text_14)
        goto LABEL_279;
    if (text_14[2] == 52 && (value_90 = *((uint32 *)text_14 + 1), value_90 <= 0x1E) &&
        (value_91 = 1076887556, _bittest(&value_91, value_90))) {
        value_92 = selected_outfit_slot - 1;
        if ((uint32)(selected_outfit_slot - 1) > 0x1D)
            goto LABEL_279;
    } else {
        if (*text_14 != 3)
            goto LABEL_279;
        value_92 = selected_outfit_slot - 1;
        if ((uint32)(selected_outfit_slot - 1) >= 0x1E || *((uint64 *)text_14 + 2) != (uint64)&selected_outfit_slot)
            goto LABEL_279;
    }
    value_40 = *(uint16 *)(outfit_config_data + 16LL * value_92 + 26) == 0 ? -1 : value_92;
LABEL_279:
    if (value_40 == LOW32(held_model_requests[0])) {
        value_41 = is_stored_look_applied != 0;
    } else {
        release_held_model_requests();
        LOW32(held_model_requests[0]) = value_40;
        outfits_int_2ca144 = menu_frame_counter;
        is_stored_look_applied = 0;
        value_41 = 0;
    }
    if (value_40 >= 0 && !value_41 && menu_frame_counter - outfits_int_2ca144 >= 4 * (uint32)(is_frame_rate_high != 0) + 4) {
        value_42 = (uint32)value_40;
        LOW32(swapped_model_name_11) = value_40;
        value_43 = 0;
        value_42 *= 16;
        value_44 = *(uint16 *)(outfit_config_data + value_42 + 26);
        value_45 = outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + value_42 + 24) + 3072;
        while (value_43 < value_44 && value_43 <= 0xFE && HIGH_INT32(held_model_requests[0]) <= 11) {
            *(uint64 *)vector_2.m256_f32 = 0;
            if ((*(uint32 *)(value_45 + 8 * value_43) & 0xFFFFFC00) != 0xF0F10000 &&
                !does_clothing_item_exist(*(uint32 *)(value_45 + 8 * value_43))) {
                text = *(uint32 *)(value_45 + 8 * value_43);
                current_outfit_config_data = (int64)&vector_2;
                if ((int)get_outfit_data_record(text, &vector_2, 0) < 0)
                    goto LABEL_147;
                value_46 = *(uint64 *)vector_2.m256_f32;
                value_47 = 0;
                value_48 = HIGH32(held_model_requests[0]) & (uint32) ~(HIGH_INT32(held_model_requests[0]) >> 31);
                while (value_48 != value_47) {
                    if (held_model_requests[value_47 + 2] == *(uint64 *)vector_2.m256_f32) {
                        LOW32(value_48) = value_47;
                        break;
                    }
                    ++value_47;
                }
                if (*(uint64 *)vector_2.m256_f32 != 0 && (uint32)value_48 == HIGH32(held_model_requests[0]) &&
                    !(uint32)is_model_allowed(LOW32(vector_2.m256_f32[1])) && (uint32)request_model_asset(value_46, 1)) {
                    value_49 = HIGH_INT32(held_model_requests[0]);
                    ++HIGH32(held_model_requests[0]);
                    held_model_requests[value_49 + 2] = value_46;
                }
            }
            ++value_43;
        }
        current_outfit_config_data = (uint32)swapped_model_name_11;
        text = "preset prefetch: slot %d, %d packs requested";
        is_stored_look_applied = 1;
        write_log_line("preset prefetch: slot %d, %d packs requested", swapped_model_name_11, HIGH32(held_model_requests[0]));
    }
LABEL_147:
    if (!outfits_byte_2e2868) {
        outfits_byte_2e2868 = 1;
        swapped_model_name_11 = get_swapped_model_name();
        if ((*(uint64 *)0x92000008D4) == 827348819) {
            current_outfit_config_data = 0;
            value_20 = ((*(uint64 *)0x92000008E8) << 32) & 0xFF00000000LL;
            value_21 = (*(uint64 *)0x92000008D0);
            text = (*(uint64 *)0x92000008E0);
            value_22 = 16 * (uint32)((*(uint64 *)0x92000008D8) == AT(uint64, local_player_slot_table, 12));
            (*(uint64 *)0x92000008E8) = 0;
            (*(uint64 *)0x92000008E0) = 0;
            (*(uint64 *)0x92000008D8) = 0;
            (*(uint64 *)0x92000008D0) = 0;
            AT(uint64, value_22, 0x92000008D0LL) = value_20 | value_21 | 0x5357320000000000LL;
            AT(uint64, value_22, 0x92000008D8LL) = text;
        }
        value_23 = 0x92000008D0LL;
        value_24 = 0;
        value_25 = 0;
        while (value_24 != 24) {
            if (*(uint64 *)value_23 >> 40 == 5461810) {
                item_table_value = (int *)find_item_table_value(AT(uint64, value_23, 8));
                value_26 = AT(uint64, local_player_slot_table, value_24);
                value_27 = AT(uint64, value_23, 8);
                value_28 = *(uint64 *)value_23;
                if (item_table_value)
                    table_object = get_table_object_by_index(*item_table_value, 0);
                else
                    table_object = 0;
                text = value_26;
                current_outfit_config_data = value_27;
                restore_soft_swap_model_map(value_26, value_27, value_28, table_object);
                if ((*(uint64 *)value_23 & 0xFF00000000LL) != 0) {
                    text = "soft swap undo: %d voice fields of the earlier image not restored (restart the game)";
                    current_outfit_config_data = (uint8)BYTE4(*(uint64 *)value_23);
                    write_log_line("soft swap undo: %d voice fields of the earlier image not restored (restart the game)",
                                   current_outfit_config_data);
                }
                AT(uint64, value_23, 8) = 0;
                *(uint64 *)value_23 = 0;
                value_25 = 1;
            }
            value_23 += 16;
            value_24 += 12;
        }
        if (value_25) {
            text = (int64)translate_text("off (earlier swap undone: load a save)");
            set_soft_swap_status(text);
        } else {
            swapped_model_name_5 = swapped_model_name_11;
            if (swapped_model_name_11) {
                text_11 = translate_text("off (VI-Patch: ");
                utf8_string = copy_utf8_string(&soft_swap_status_text, &soft_swap_status_size, text_11);
                utf8_string_2 = copy_utf8_string(utf8_string, &soft_swap_status_size, swapped_model_name_5);
                text_12 = translate_text(" replaces Lucia)");
                text = (int64)utf8_string_2;
                current_outfit_config_data = (int64)&soft_swap_status_size;
                copy_utf8_string(utf8_string_2, &soft_swap_status_size, text_12);
                ++game_native_call_count;
            }
        }
    }
    value_30 = -1;
    current_character_swap_records_2 = character_swap_records;
    for (ii = 0; ii != 2 && integrity_block_frame; ++ii) {
        if (*current_character_swap_records_2) {
            write_log_line("soft swap: menu reload / unload, undoing it", current_outfit_config_data, amount_1);
            text = (uint32)ii;
            undo_soft_character_swap(ii);
        }
        current_character_swap_records_2 += 38;
    }
    for (jj = 0; jj != 2 && integrity_block_frame; ++jj) {
        active_outfit_base_slot = jj;
        release_outfit_base(text);
    }
    if (integrity_block_frame) {
        value_31 = 0;
        for (kk = 0; kk != 256; kk += 16) {
            value_32 = *(uint64 *)(appearance_pack_table + kk + 8);
            if (value_32) {
                request_model_asset(value_32, 0);
                current_appearance_pack_table = appearance_pack_table;
                ++value_31;
                *(uint64 *)(appearance_pack_table + kk + 8) = 0;
                AT(uint32, current_appearance_pack_table, kk) = 0;
            }
        }
        pointer_6 = &data_2dfc20;
        for (mm = 0; mm != 2; ++mm) {
            for (nn = 0; nn != 12; ++nn) {
                value_33 = pointer_6[nn];
                if (value_33) {
                    request_model_asset(value_33, 0);
                    pointer_6[nn] = 0;
                    ++value_31;
                }
            }
            pointer_6 += 12;
        }
        if (value_31)
            write_log_line("item load: %d held outfits released", value_31);
        current_outfit_load_work_area = (uint32 *)outfit_load_work_area;
        for (i1 = 112; i1; --i1)
            *current_outfit_load_work_area++ = 0;
    }
    current_pending_outfit_item = pending_outfit_item;
    active_outfit_base_slot = 0;
    *(uint64 *)vector_1.m256_f32 = pending_outfit_item;
    if (!pending_outfit_item && !selected_preview_item)
        goto LABEL_204;
    if (integrity_block_frame || game_blocking_state_flags || (uint32)take_button_press(16)) {
        selected_preview_item = 0;
    LABEL_201:
        if (current_pending_outfit_item)
            request_model_asset(current_pending_outfit_item, 0);
        pending_outfit_item = 0;
        goto LABEL_204;
    }
    if (DWORD1(outfits_block_2d1528))
        goto LABEL_204;
    if (!current_pending_outfit_item) {
        value_50 = 0;
        goto LABEL_503;
    }
    if (selected_preview_item == current_pending_outfit_item)
        selected_preview_item = 0;
    if (selected_preview_item) {
        request_model_asset(current_pending_outfit_item, 0);
        *(uint64 *)vector_1.m256_f32 = 0;
        pending_outfit_item = 0;
        value_50 = DWORD1(outfits_block_2d1528) != 0;
    LABEL_503:
        current_pending_outfit_item = 0;
        goto LABEL_518;
    }
    value_50 = 0;
LABEL_518:
    if (!value_50 && (uint32)outfit_change_busy_state == 0 && (uint32)model_change_stage == 0 && !pending_character_swap_steps &&
        !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage && !(uint32)outfit_apply_stage &&
        JOIN64(HIGH32(outfit_apply_stage), 0) == outfit_file_request && !menu_command_code && !pending_character_choice &&
        (is_model_change_locked & 1) == 0 && !is_redress_pending) {
        if (current_pending_outfit_item) {
            if ((uint32)(menu_frame_counter - outfits_int_2e2888) <= 0x383 &&
                (uint32)get_player_position((int128 *)&vector_2, &model_hash) && *(uint128 *)vector_2.m256_f32 == outfits_long_2e2870) {
                value_30 = -1;
                if (get_ped_model_key(&vector_2) == outfits_long_2e2880) {
                LABEL_821:
                    if (!(uint32)is_asset_loaded(current_pending_outfit_item))
                        goto LABEL_204;
                    if ((uint32)apply_ready_outfit_to_ped(current_pending_outfit_item, &outfits_long_2e2870))
                        goto LABEL_840;
                    value_30 = -1;
                    if ((uint32)++outfits_int_2e288c < 0x3C)
                        goto LABEL_204;
                    are_required_items_checked = 1;
                    outfit_to_ped = apply_ready_outfit_to_ped(current_pending_outfit_item, &outfits_long_2e2870);
                    current_missing_required_item = missing_required_item;
                    value_134 = outfits_int_2e1114;
                    LOW32(swapped_model_name_11) = outfit_to_ped;
                    are_required_items_checked = 0;
                    item_definition = find_item_definition(missing_required_item);
                    write_log_line("ready outfit %x: piece %x of kit %x not known (kit there %d, list %d)", current_pending_outfit_item,
                                   current_missing_required_item, value_134, item_definition != 0, (*(uint64 *)GAME_E95FB30));
                    if ((uint32)swapped_model_name_11) {
                        if (AT(int, ready_outfit_data, 2040) >= 2) {
                        LABEL_840:
                            save_default_player_outfit();
                            if ((uint32)save_player_outfit_slot(0x1Eu)) {
                                if ((uint32)apply_outfit_request((int64 *)&outfits_long_2e2870, -7, 1u)) {
                                    hold_outfit_assets(0, &vector_1, 1, 1);
                                    value_30 = -1;
                                    data_2d1654 = -7;
                                    goto LABEL_201;
                                }
                            }
                        }
                    }
                    goto LABEL_688;
                }
            LABEL_524:
                text_24 = translate_text("No compatible clothes");
                set_game_text_translated(text_24);
                text_25 = translate_text("No compatible clothes");
                show_refusal_message(text_25);
                goto LABEL_201;
            }
        LABEL_688:
            value_30 = -1;
            goto LABEL_524;
        }
        current_pending_outfit_item = selected_preview_item;
        selected_preview_item = 0;
        if (!(uint32)get_player_position(&outfits_long_2e2870, &model_hash) ||
            (ped_model_key = get_ped_model_key(&outfits_long_2e2870), (outfits_long_2e2880 = ped_model_key) == 0) ||
            (uint32)is_model_allowed(ped_model_key) || (uint32)is_model_allowed(HIGH32(current_pending_outfit_item))) {
        LABEL_687:
            current_pending_outfit_item = 0;
            goto LABEL_688;
        }
        if (*(uint64 *)&ymmword_2DE950.m256_f32[2] && *(uint64 *)ymmword_2DE950.m256_f32 == current_pending_outfit_item) {
            amount_1 = 0.0;
            *(uint128 *)ymmword_2DE950.m256_f32 = 0u;
        } else if (!(uint32)request_model_asset(current_pending_outfit_item, 1)) {
            goto LABEL_687;
        }
        *(uint64 *)vector_1.m256_f32 = current_pending_outfit_item;
        pending_outfit_item = current_pending_outfit_item;
        value_30 = -1;
        outfits_int_2e288c = 0;
        outfits_int_2e2888 = menu_frame_counter;
        goto LABEL_821;
    }
    if (current_pending_outfit_item)
        goto LABEL_524;
    if (pending_character_swap_steps | (uint32)model_change_stage || menu_command_code || (uint32)outfit_apply_stage ||
        pending_character_choice)
        selected_preview_item = 0;
LABEL_204:
    LOW32(entity_2) = get_player_position(&model_hash_2, buffer_1);
    if (!(uint32)entity_2) {
        if ((game_blocking_state_flags & 5) != 0)
            LOW8(entity_2) = soft_swap_character(0);
        goto LABEL_258;
    }
    if (model_hash_2 == outfits_long_2e28a0) {
        if (!outfits_int_2e28b4) {
        LABEL_268:
            soft_swap_status_size = -1;
            goto LABEL_221;
        }
        current_soft_swap_status_size = soft_swap_status_size;
        if (soft_swap_status_size < 0) {
            value_51 = outfit_part_check_index & 7;
            is_entity_query_true_2 = is_entity_query_true(&model_hash_2, *(uint32 *)&data_26f930[28 * outfit_part_check_index]);
            current_outfit_part_check_index = outfit_part_check_index;
            value_52 = outfit_part_check_index >> 3;
            value_53 = *((uint8 *)&outfit_missing_part_bits + value_52) | (1 << value_51);
            if (!is_entity_query_true_2)
                LOW8(value_53) = *((uint8 *)&outfit_missing_part_bits + value_52) & ~(1 << value_51);
            *((uint8 *)&outfit_missing_part_bits + value_52) = value_53;
            outfit_part_check_index = (current_outfit_part_check_index + 1) % 111;
        } else if ((menu_frame_counter & 3) == 0) {
            pointer_7 = (uint32 *)&data_26f930[28 * soft_swap_status_size];
            while (current_soft_swap_status_size <= 110) {
                value_34 = *((uint8 *)&outfit_missing_part_bits + ((uint32)current_soft_swap_status_size >> 3));
                if (_bittest(&value_34, current_soft_swap_status_size & 7)) {
                    if (!(uint32)is_entity_query_true(&model_hash_2, *pointer_7)) {
                        current_soft_swap_status_size_2 = soft_swap_status_size;
                        give_weapon = give_weapon_by_index(soft_swap_status_size, 0xFAu);
                        text_22 = "given";
                        if (!give_weapon)
                            text_22 = "FAILED";
                        write_log_line("keep weapons: row %d %s", current_soft_swap_status_size_2, text_22, amount_1);
                    }
                    ++soft_swap_status_size;
                    goto LABEL_221;
                }
                ++current_soft_swap_status_size;
                pointer_7 += 7;
                soft_swap_status_size = current_soft_swap_status_size;
            }
            goto LABEL_268;
        }
    } else {
        if (outfits_int_2e28b4 && (uint64)model_hash_2 == (uint64)previous_player_ped_handle) {
            outfits_long_2e28a0 = model_hash_2;
            outfit_part_check_index = 0;
            soft_swap_status_size = -(*((uint64 *)&model_hash_2 + 1) != *((uint64 *)&previous_player_ped_handle + 1));
            if (*((uint64 *)&model_hash_2 + 1) == *((uint64 *)&previous_player_ped_handle + 1))
                goto LABEL_221;
        } else {
            outfit_part_check_index = 0;
            soft_swap_status_size = -1;
            outfits_long_2e28a0 = model_hash_2;
        }
        *(int64 *)((char *)&outfit_missing_part_bits + 6) = 0;
        outfit_missing_part_bits = 0;
    }
LABEL_221:
    if (previous_outfit_protection && (integrity_block_frame || previous_outfit_protection != is_outfit_protection_enabled)) {
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, outfits_data_244c80[2 * previous_outfit_protection - 2]);
        previous_outfit_protection = 0;
        outfits_int_2e2ab4 = 0;
    }
    if (!integrity_block_frame) {
        current_is_look_keeping_requested = is_look_keeping_requested;
        if (is_look_keeping_requested && !character_swap_records[0]) {
            current_is_look_keeping_requested = 0;
            is_outfit_protection_enabled = 0;
            is_look_keeping_requested = 0;
            ++game_script_call_count;
        }
        value_35 = (*(uint64 *)0x9200000844);
        if ((*(uint64 *)0x9200000834) < 0 || get_swapped_model_name() && (value_35 & 0x600) == 0 || game_blocking_state_flags ||
            (value_36 = is_outfit_protection_enabled, is_outfit_protection_enabled == current_is_look_keeping_requested) ||
            !current_is_look_keeping_requested && character_swap_records[0]) {
            outfits_int_2e2ab4 = 0;
            goto LABEL_237;
        }
        if (current_is_look_keeping_requested) {
            undo_soft_character_swap(0);
            is_look_keeping_requested = 0;
        LABEL_507:
            if (is_menu_open)
                set_game_text_translated(&soft_swap_status_text);
            goto LABEL_237;
        }
        value_93 = 2LL * is_outfit_protection_enabled;
        swapped_model_name_11 = (int64)outfits_data_244c80;
        value_94 = outfits_data_244c80[value_93 - 2];
        value_95 = outfits_int_2e2ab4;
        *(uint128 *)vector_1.m256_f32 = value_94;
        if (!outfits_int_2e2ab4)
            value_95 = menu_frame_counter | 1;
        outfits_int_2e2ab4 = value_95;
        previous_outfit_protection = is_outfit_protection_enabled;
        if ((menu_frame_counter & 0xF) == 0)
            call_native_guarded(NATIVE_REQUEST_MODEL, &vector_1, 2u, &model_hash);
        bodyguard_handle_4 = value_94;
        item_table_index = find_item_table_index(value_94);
        item_table_value_2 = find_item_table_value(*(uint64 *)local_player_slot_table);
        value_96 = (*(uint64 *)GAME_EB58068);
        item_table_value_3 = (int128 *)item_table_value_2;
        if (item_table_index)
            table_object_2 = get_table_object_by_index(item_table_index, 1);
        else
            table_object_2 = 0;
        pointer_19 = item_table_value_3;
        if (item_table_value_3) {
            table_object_3 = table_object_2;
            table_object_4 = get_table_object_by_index(*(uint32 *)item_table_value_3, 0);
            table_object_2 = table_object_3;
            table_object_5 = table_object_4;
        } else {
            table_object_5 = 0;
        }
        value_141 = table_object_2;
        if (table_object_2) {
            swapped_model_name_11 += value_93 * 8;
            value_100 = 0;
            while ((uint32)get_protagonist_index(table_object_5)) {
                if (value_96 > 0x1FFFF || value_100 >= value_96)
                    goto LABEL_561;
                table_object_5 = get_table_object_by_index(value_100++, 0);
            }
            ped_wardrobe_container = get_ped_wardrobe_container(0, 0x3DB5F65Au);
            if (ped_wardrobe_container) {
                LOW32(current_character_swap_records_3) = value_36;
                ped_wardrobe_container_2 = ped_wardrobe_container;
                value_101 = 340684515;
                value_102 = 0;
                value_103 = 0;
                game_global_pointer_5 = table_object_5;
                while (value_103 < AT(uint32, ped_wardrobe_container_2, 76)) {
                    value_104 = *(uint32 *)(AT(uint64, ped_wardrobe_container_2, 80) + 4LL * (value_102 & 0xFFFFFFFE));
                    if (value_104 != *(uint32 *)(swapped_model_name_11 - 8)) {
                        value_105 = value_101;
                        item_category_hash = get_item_category_hash(value_104);
                        value_101 = value_105;
                        table_object_5 = game_global_pointer_5;
                        if (item_category_hash == 931844364)
                            value_101 = value_104;
                    }
                    ++value_103;
                    value_102 += 2;
                }
                value_36 = (int)current_character_swap_records_3;
            } else {
                value_101 = 340684515;
            }
            value_106 = value_141;
            outfits_int_2e2ab4 = 0;
            previous_outfit_protection = 0;
            is_look_keeping_requested = value_36;
            apply_soft_character_swap(0, bodyguard_handle_4, value_141, table_object_5, value_101);
            patch_voice_info_field((int *)soft_swap_voice_records, table_object_5, value_106, 368, 20);
            apply_saved_body_values(0, saved_body_slot);
            *(uint32 *)pointer_19 = outfits_int_2d17dc;
            entity_6 = get_entity_from_handle(&model_hash_2);
            value_30 = -1;
            if (entity_6) {
                entity_7 = entity_6;
                if (AT(uint64, entity_6, 32) == value_106) {
                    value_107 = game_23FAE10(AT(uint32, entity_6, 156));
                    if (value_107) {
                        value_108 = value_107;
                        if (!AT(uint64, value_107, 48)) {
                            value_109 = game_6227E20(3495461279LL);
                            if (value_109) {
                                value_110 = value_109;
                                entity_health = call_native_int(NATIVE_GET_ENTITY_HEALTH, &model_hash_2, 2, 0, 0, 0);
                                ped_max_health = call_native_int(NATIVE_GET_PED_MAX_HEALTH, &model_hash_2, 2, 0, 0, 0);
                                game_440FA90(value_108, value_110);
                                game_2AE6490(entity_7, 1);
                                if (entity_health < ped_max_health) {
                                    amount_1 = *(double *)&model_hash_2;
                                    *(uint128 *)vector_2.m256_f32 = model_hash_2;
                                    *(uint64 *)&vector_2.m256_f32[4] = entity_health;
                                    for (i2 = 6; i2 != 14; i2 += 2)
                                        *(uint64 *)&vector_2.m256_f32[i2] = 0;
                                    call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, &vector_2, 7);
                                }
                                ped_max_health_2 = call_native_int(NATIVE_GET_PED_MAX_HEALTH, &model_hash_2, 2, 0, 0, 0);
                                write_log_line("soft swap Lucia: made before the menu was there, attributes %x given, full health %d -> %d",
                                               value_110, ped_max_health, ped_max_health_2);
                                value_30 = -1;
                            } else {
                                write_log_line("soft swap Lucia: made before the menu was there, and no attributes known for her",
                                               amount_1);
                            }
                        }
                    }
                }
            }
            goto LABEL_507;
        }
    LABEL_561:
        value_30 = -1;
        if (menu_frame_counter - outfits_int_2e2ab4 >= 601) {
            call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, bodyguard_handle_4);
            outfits_int_2e2ab4 = 0;
            previous_outfit_protection = 0;
            is_outfit_protection_enabled = 0;
            ++game_script_call_count;
            text_26 = translate_text("Model unavailable");
            set_game_text_translated(text_26);
            text_27 = translate_text("Model unavailable");
            show_refusal_message(text_27);
        }
    }
LABEL_237:
    soft_swap_character(&model_hash_2);
    entity_2 = get_entity_from_handle(&model_hash_2);
    if (entity_2)
        value_37 = AT(uint64, entity_2, 32);
    else
        value_37 = 0;
    if (!int_2e0010) {
        entity_2 = swap_slot_table;
        stored_look_object = 0;
        AT(uint32, swap_slot_table, 4616) = 0;
        AT(uint32, entity_2, 4624) = 0;
        goto LABEL_258;
    }
    if (entity_2 && (uint32)(menu_frame_counter - outfits_int_2d1910) >= 0x3C && value_37 && !DWORD1(outfits_block_2d1528) &&
        !(uint32)outfit_change_busy_state && !(uint32)model_change_stage && !pending_character_swap_steps && !soft_swap_stage &&
        !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage) {
        outfits_int_2d1910 = menu_frame_counter;
        for (i3 = 0; i3 != 76; i3 += 38) {
            if (character_swap_records[i3] && *(uint64 *)&character_swap_records[i3 + 30] == value_37)
                goto LABEL_258;
        }
        if (stored_look_object != value_37) {
            current_swap_slot_table = swap_slot_table;
            stored_look_object = value_37;
            AT(uint32, swap_slot_table, 4616) = 0;
            AT(uint32, current_swap_slot_table, 4624) = 0;
        }
        if (outfits_long_2d18f8 == (uint64)model_hash_2) {
            value_99 = *((uint64 *)&model_hash_2 + 1);
            if (outfits_long_2d1900 == *((uint64 *)&model_hash_2 + 1))
                goto LABEL_572;
        } else {
            value_99 = *((uint64 *)&model_hash_2 + 1);
        }
        outfits_long_2d18f8 = model_hash_2;
        outfits_long_2d1900 = value_99;
        outfits_int_2d18e4 = 0;
        outfits_int_2d1920 = 0;
    LABEL_572:
        model_hash.m256_f32[0] = 0.0;
        pointer_17 = &model_hash;
        pointer_16 = &vector_2;
        compare_worn_items_2 = compare_worn_items(entity_2, 0, 0, 0, 0, 0);
        LOW32(pointer_16) = 0;
        LOW8(entity_2) = keep_character_look(2u, &model_hash_2, compare_worn_items_2, LOW32(vector_2.m256_f32[0]), 0, 0, amount_1);
    }
LABEL_258:
    if (DWORD1(outfits_block_2d1528))
        return entity_2;
    current_pending_menu_row_action = pending_menu_row_action;
    if (!pending_menu_row_action || outfit_file_request)
        goto LABEL_316;
    pending_menu_row_action = 0;
    if ((int)current_pending_menu_row_action > 2492) {
        text_13 = "Model unavailable";
    } else {
        value_38 = current_pending_menu_row_action - 1;
        if ((uint32)toggle_favorite_entry(value_38)) {
            save_outfits_config();
            play_ui_sound(5);
            goto LABEL_316;
        }
        text_13 = "Model unavailable";
        if (!(uint32)is_model_allowed(*(uint64 *)(local_player_slot_table + 12 * value_38)))
            text_13 = "Favorites are full";
    }
    text_15 = translate_text(text_13);
    show_refusal_message(text_15);
LABEL_316:
    if (queued_outfit_file_request && !outfit_file_request) {
        current_queued_outfit_file_request = queued_outfit_file_request;
        queued_outfit_file_request = 0;
        if (*(uint16 *)(outfit_config_data + 16 * (current_queued_outfit_file_request - 1) + 26)) {
            value_54 = outfit_config_data + 24 * (current_queued_outfit_file_request - 1) + 2352;
            AT(uint64, value_54, 16) = outfits_long_2e2620;
            amount_1 = *(double *)&block_2e2610;
            *(uint128 *)value_54 = block_2e2610;
            write_log_line("outfits: slot %d named '%s'", current_queued_outfit_file_request, (const char *)value_54);
            save_outfits_config();
            play_ui_sound(3);
        } else {
            text_16 = translate_text("Slot empty");
            show_refusal_message(text_16);
        }
    }
    value_55 = HIGH32(outfit_apply_stage);
    if (HIGH32(outfit_retry_schedule) && (uint32)menu_frame_counter >= HIGH32(outfit_retry_schedule) && HIGH32(outfit_apply_stage) == 0) {
        current_outfit_retry_schedule = (int)outfit_retry_schedule;
        value_56 = (int)outfit_retry_schedule - 1LL;
        if ((int)outfit_retry_schedule < 32LL) {
            current_captured_outfit_buffer = outfit_config_data + 16 * value_56 + 16;
        } else if ((uint32)outfit_retry_schedule == 32) {
            current_captured_outfit_buffer = captured_outfit_buffer;
        } else {
            current_captured_outfit_buffer = outfit_preset_records + 2056LL * (int)outfit_retry_schedule - 67848;
        }
        value_57 = AT(uint16, current_captured_outfit_buffer, 10);
        worn_items = read_worn_items(&worn_items_source, worn_item_buffer);
        bodyguard_handle_4 = value_56;
        if ((int)current_outfit_retry_schedule < 32) {
            value_58 = outfit_config_data + 8LL * *(uint16 *)(outfit_config_data + 16LL * (int)value_56 + 24) + 3072;
        } else {
            if ((uint32)value_56 == 31)
                current_captured_outfit_buffer_2 = captured_outfit_buffer;
            else
                current_captured_outfit_buffer_2 = outfit_preset_records + 2056 * current_outfit_retry_schedule - 67848;
            value_58 = current_captured_outfit_buffer_2 + 16;
        }
        outfit_retry_schedule = 0;
        worn_items_2 = worn_items;
        value_59 = 1155669136;
        value_60 = 0;
        value_61 = 0;
        swapped_model_name_6 = 0;
        game_global_pointer_3 = 0;
        LOW32(pointer_19) = worn_items;
        while (value_60 != value_57) {
            value_62 = *(uint32 *)(value_58 + 8 * value_60 + 4);
            value_63 = *(uint32 *)(value_58 + 8 * value_60);
            value_64 = value_62;
            if (!value_62)
                value_64 = 1155669136;
            if ((*(uint32 *)(value_58 + 8 * value_60) & 0xFFFFFC00) != 0xF0F10000) {
                swapped_model_name_7 = swapped_model_name_6;
                current_worn_item_buffer = (uint32 *)worn_item_buffer;
                value_65 = value_61;
                value_66 = 0;
                for (i4 = 0; i4 < worn_items_2 && !value_66; ++i4) {
                    if (*current_worn_item_buffer == (uint32)value_63) {
                        value_59 = (value_62 == 0) | (uint8)(current_worn_item_buffer[1] == value_64);
                        value_66 = 2 - value_59;
                    } else {
                        value_66 = current_worn_item_buffer[3] == value_63;
                    }
                    current_worn_item_buffer += 4;
                }
                ++game_global_pointer_3;
                swapped_model_name_6 = (uint32)(value_66 == 0) + swapped_model_name_7;
                value_61 = (uint32)(value_66 == 2) + value_65;
                if (value_66 != 1 && (int)swapped_model_name_6 + (int)value_61 < 9) {
                    text_17 = "worn in another variant";
                    swapped_model_name_11 = (uint32)(value_66 == 0) + swapped_model_name_7;
                    LOW32(game_global_pointer_5) = game_global_pointer_3;
                    value_67 = (uint32)(value_66 == 2) + value_65;
                    if (!value_66)
                        text_17 = "NOT worn";
                    write_log_line("preset check: %x/%x %s", value_63, value_64, text_17, value_61, value_59, amount_1, pointer_16,
                                   pointer_17);
                    value_61 = value_67;
                    swapped_model_name_6 = swapped_model_name_11;
                    game_global_pointer_3 = game_global_pointer_5;
                }
                value_59 = 1155669136;
            }
            ++value_60;
        }
        game_global_pointer_5 = value_61;
        value_68 = 0;
        value_69 = 0;
        swapped_model_name_11 = swapped_model_name_6;
        while (value_68 != ((uint32)pointer_19 & ~((int)pointer_19 >> 31))) {
            value_70 = 1;
            value_71 = 0;
            pointer_8 = (uint32 *)(worn_item_buffer + 16 * value_68);
            while (value_70 && value_71 < value_57) {
                value_72 = *(uint32 *)(value_58 + 8 * value_71);
                value_70 = value_72 != *pointer_8 && (pointer_8[3] == 0 || value_72 != pointer_8[3]);
                ++value_71;
            }
            ++value_68;
            value_69 += value_70;
        }
        write_log_line("preset check: slot %d on %x: %d stored, %d worn, %d missing, %d other variant, %d worn not stored",
                       bodyguard_handle_4, worn_items_source, game_global_pointer_3, (uint32)pointer_19, swapped_model_name_11,
                       game_global_pointer_5, value_69);
        value_55 = HIGH32(outfit_apply_stage);
        value_30 = -1;
    }
    switch (value_55) {
    case 1:
        if ((uint32)++stored_look_check_frames >= 0x385) {
            text_18 = "The model change took too long";
            goto LABEL_420;
        }
        LOW8(entity_2) = pending_character_swap_steps | model_change_stage;
        if (!(pending_character_swap_steps | (uint32)model_change_stage)) {
            if (!(uint32)get_player_position(&model_hash_2, buffer_1))
                goto LABEL_782;
            if ((int)data_2d1654 < 31LL)
                pointer_10 = (int64 *)(outfit_config_data + 16LL * (int)data_2d1654 + 16);
            else
                pointer_10 =
                    (int64 *)(data_2d1654 == 31 ? captured_outfit_buffer : outfit_preset_records + 2056LL * (int)data_2d1654 - 65792);
            LOW32(entity_2) = is_model_of_protagonist(&model_hash_2, *pointer_10);
            if (!(uint32)entity_2)
                goto LABEL_782;
            HIGH32(outfit_apply_stage) = 2;
            stored_look_check_frames = 0;
        }
        return entity_2;
    case 2:
        LOW32(entity_2) = stored_look_check_frames + 1;
        stored_look_check_frames = entity_2;
        if ((uint32)entity_2 >= 0xA) {
            if ((uint32)entity_2 > 0x12B || (data_2d1654 & 0x80000000) != 0 || !(uint32)get_player_position(&model_hash_2, buffer_1) ||
                (LOW32(entity_2) = submit_appearance_request(data_2d1654, &model_hash_2), (uint32)entity_2)) {
                HIGH32(outfit_apply_stage) = 0;
                if (!(uint32)get_player_position(&model_hash_2, buffer_1))
                    goto LABEL_782;
                value_74 = data_2d1654;
                pointer_9 = (Vec256 *)&model_hash_2;
                goto LABEL_384;
            }
        }
        return entity_2;
    case 3:
        memset(&model_hash, 0, sizeof(model_hash));
        *(uint64 *)&current_captured_outfit_block = captured_outfit_block;
        *((uint64 *)&current_captured_outfit_block + 1) = DWORD2(captured_outfit_block);
        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &current_captured_outfit_block, 2u, &model_hash);
        if ((LOW8(model_hash.m256_f32[0]) & 1) != 0) {
            value_73 = 1;
            if (get_entity_from_handle(&outfit_target_ped_handle) &&
                (data_2d1654 != -7 || (uint32)apply_pending_ready_outfit(&outfit_target_ped_handle))) {
                *(uint128 *)vector_2.m256_f32 = outfit_target_ped_handle;
                *(uint64 *)&vector_2.m256_f32[4] = captured_outfit_block;
                memset(&vector_1, 0, sizeof(vector_1));
                *(uint64 *)&vector_2.m256_f32[6] = DWORD2(captured_outfit_block);
                value_140 = 0;
                call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, &vector_2, 5u, &vector_1);
                value_81 = LOW8(vector_1.m256_f32[0]);
                if ((LOW8(vector_1.m256_f32[0]) & 1) != 0 && HIGH32(kept_look_state))
                    find_same_look_peer((int128 *)&vector_2);
                if ((value_81 & 1) != 0 && (uint32)outfit_retry_schedule)
                    HIGH32(outfit_retry_schedule) = menu_frame_counter + 30;
                if ((uint32)kept_look_state) {
                    value_73 = (value_81 & 1) == 0;
                } else {
                    value_73 = 1;
                    last_look_change_frame = menu_frame_counter;
                    if ((value_81 & 1) != 0) {
                        value_73 = 0;
                        outfit_settle_until_frame = menu_frame_counter + 45;
                    }
                }
            }
        } else {
            value_73 = 1;
            LOW32(entity_2) = stored_look_check_frames + 1;
            stored_look_check_frames = entity_2;
            if ((uint32)entity_2 < 0x12D)
                return entity_2;
        }
        *(uint64 *)&current_captured_outfit_block = (uint32)captured_outfit_header;
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_block, 1u, &model_hash);
        HIGH32(outfit_apply_stage) = 0;
        if (menu_page_number == 26)
            outfit_refresh_at_frame = menu_frame_counter + 10;
        LOW8(entity_2) = menu_page_number;
        wardrobe_rebuild_flags |= menu_page_number == 27;
        if (data_2d1654 == -6) {
            LOW8(entity_2) = menu_frame_counter + 45;
            outfit_settle_until_frame = menu_frame_counter + 45;
            int_2e2ac4 = 1;
        }
        if (!(uint32)kept_look_state) {
            if (value_73) {
                if ((uint32)stored_look_check_frames < 0x12D)
                    text_23 = 0;
                else
                    text_23 = translate_text("The outfit did not load in time");
                LOW8(entity_2) = show_refusal_message(text_23);
            } else {
                LOW8(entity_2) = play_ui_sound(3);
            }
        }
        if (data_2d1654 == -7)
            data_2d1654 = 0;
        kept_look_state = 0;
        return entity_2;
    case 4:
        HIGH32(outfit_apply_stage) = 0;
        *(uint128 *)vector_2.m256_f32 = outfit_target_ped_handle;
        if (!get_entity_from_handle(&vector_2) ||
            (LOW32(entity_2) = apply_outfit_to_ped(&vector_2, (uint32)pending_ready_outfit_index), !(uint32)entity_2)) {
            if (pending_ready_outfit_index == -7)
                data_2d1654 = 0;
            kept_look_state = 0;
            if (get_entity_from_handle(&vector_2))
                text_19 = 0;
            else
                text_19 = translate_text("The ped is gone");
            goto LABEL_784;
        }
        return entity_2;
    default:
        value_75 = 30;
        entity_2 = (int64)character_swap_records;
        value_76 = 0;
        for (i5 = 0; i5 != 2; ++i5) {
            value_77 = *(uint32 *)((char *)&swap_slot_saved_models + value_76 * 4);
            if (applied_swap_models[value_76] == value_77 || menu_command_code) {
                if (!menu_command_code && applied_swap_models[value_76] == value_77) {
                    value_78 = *(uint32 *)entity_2;
                    if (applied_swap_models[value_76] != *(uint32 *)entity_2) {
                        *(uint32 *)((char *)&swap_slot_saved_models + value_76 * 4) = value_78;
                        applied_swap_models[value_76] = value_78;
                    }
                }
            } else {
                *(uint32 *)((char *)&swap_slot_saved_models + value_76 * 4) = applied_swap_models[value_76];
                menu_command_code = (applied_swap_models[value_76] == 0) + 9;
                outfits_int_2e2630 = i5;
            }
            ++value_76;
            entity_2 += 152;
        }
        if (menu_command_code)
            goto LABEL_397;
        LOW32(entity_2) = get_player_position(&model_hash_2, buffer_1);
        if (!(uint32)entity_2)
            goto LABEL_397;
        LOW8(entity_2) = nearby_ped_snapshot;
        if (AT(uint32, nearby_ped_snapshot, 1288) || outfits_int_2e2ac8) {
            if ((uint32)(menu_frame_counter - AT(uint32, nearby_ped_snapshot, 1296)) >= 4 && !(uint32)model_change_stage &&
                !(uint32)outfit_change_busy_state && !pending_character_swap_steps && !(uint32)outfit_apply_stage) {
                LOW32(entity_2) = has_free_task_slots();
                if ((uint32)entity_2) {
                    LOW8(entity_2) = nearby_ped_snapshot;
                    value_82 = AT(int, nearby_ped_snapshot, 1284);
                    if ((int)value_82 >= AT(uint32, nearby_ped_snapshot, 1280)) {
                        if (AT(uint32, nearby_ped_snapshot, 1288)) {
                            write_log_line("strip nearby: %d stripped", AT(uint32, nearby_ped_snapshot, 1292));
                            if (AT(uint32, nearby_ped_snapshot, 1292)) {
                                play_ui_sound(3);
                            } else {
                                text_29 = translate_text("No ped was stripped");
                                show_refusal_message(text_29);
                            }
                            entity_2 = nearby_ped_snapshot;
                            AT(uint32, nearby_ped_snapshot, 1288) = 0;
                            AT(uint32, entity_2, 1280) = 0;
                        } else if ((uint32)(menu_frame_counter - AT(uint32, nearby_ped_snapshot, 1300)) >= 0x1E) {
                            LOW8(entity_2) = collect_nearby_peds_snapshot(&model_hash_2);
                        }
                    } else {
                        amount_1 = 0.0;
                        value_83 = 16 * value_82;
                        memset(&vector_2, 0, sizeof(vector_2));
                        *(uint64 *)vector_1.m256_f32 = AT(uint64, nearby_ped_snapshot, value_83);
                        value_84 = *(uint64 *)(nearby_ped_snapshot + value_83 + 8);
                        memset(&model_hash, 0, sizeof(model_hash));
                        *(uint64 *)&vector_1.m256_f32[2] = value_84;
                        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_2);
                        entity_3 = get_entity_from_handle(&vector_1);
                        entity_2 = nearby_ped_snapshot;
                        value_85 = AT(int, nearby_ped_snapshot, 1284);
                        AT(uint32, nearby_ped_snapshot, 1284) = value_85 + 1;
                        if (entity_3) {
                            value_86 = *(uint32 *)(entity_2 + 4 * value_85 + 1024);
                            if (AT(uint32, entity_3, 156) == value_86) {
                                entity_4 = get_entity_from_handle(&model_hash_2);
                                entity_5 = get_entity_from_handle(&vector_2);
                                LOW32(entity_2) = is_ped_new_and_eligible(entity_3, entity_4, entity_5);
                                if ((uint32)entity_2) {
                                    amount_1 = *(double *)vector_1.m256_f32;
                                    current_captured_outfit_block = *(uint128 *)vector_1.m256_f32;
                                    call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &current_captured_outfit_block, 2u,
                                                        &model_hash);
                                    LOW8(entity_2) = get_player_info_byte(LOW_INT32(model_hash.m256_f32[0]));
                                    value_87 = (uint8)outfits_int_2e2ad8++;
                                    *(uint32 *)(long_2e2ad0 + 4 * value_87) = value_86;
                                    if (LOW32(model_hash.m256_f32[0]) != 1862763509) {
                                        LOW8(entity_2) = entity_2 - 1;
                                        if ((uint8)entity_2 >= 2u) {
                                            LOW32(entity_2) = apply_outfit_to_ped(&vector_1, -1);
                                            if ((uint32)entity_2) {
                                                entity_2 = nearby_ped_snapshot;
                                                LOW32(kept_look_state) = 1;
                                                ++AT(uint32, nearby_ped_snapshot, 1292);
                                                AT(uint32, entity_2, 1296) = menu_frame_counter;
                                                return entity_2;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            AT(uint64, nearby_ped_snapshot, 1280) = 0;
        }
    LABEL_397:
        current_menu_command_code = menu_command_code;
        if (menu_command_code == 5)
            goto LABEL_400;
        LOW8(entity_2) = menu_command_code & 0xFC;
        if ((menu_command_code & 0xFFFFFFFC) == 0x10) {
            value_75 = 31;
        LABEL_400:
            value_79 = menu_command_code - 17;
            value_30 = value_75;
        } else if (menu_command_code == 34) {
            LOW32(entity_2) = get_player_position(&model_hash_2, buffer_1);
            value_79 = 17;
            if ((uint32)entity_2) {
                LOW32(entity_2) = get_protagonist_index_fccd6(&model_hash_2);
                value_30 = entity_2 | 0x20;
            }
        } else {
            LOW8(entity_2) = selected_outfit_slot - 1;
            value_79 = menu_command_code - 17;
            value_30 = selected_outfit_slot - 1;
        }
        if (!current_menu_command_code)
            return entity_2;
        if (outfit_file_request)
            return entity_2;
        if ((uint32)(current_menu_command_code - 30) <= 3) {
            LOW32(entity_2) = choose_dress_target_ped();
            if ((uint32)entity_2)
                return entity_2;
        }
        value_80 = value_30;
        menu_command_code = 0;
        current_menu_command_code_2 = 12;
        if (current_menu_command_code == 16)
            current_menu_command_code_2 = 2;
        if (value_80 != 31)
            current_menu_command_code_2 = current_menu_command_code;
        write_log_line("outfits req %d (slot %d, model st %d wear %d mdlReq %d wdReq %x)", current_menu_command_code_2, value_80,
                       (uint32)model_change_stage, (uint32)outfit_change_busy_state, (uint32)pending_character_swap_steps, amount_1,
                       (uint32)outfit_apply_stage, pointer_17);
        if (value_80 > 0x22 || (uint32)model_change_stage || (uint32)outfit_change_busy_state || pending_character_swap_steps ||
            (uint32)outfit_apply_stage || (value_97 = value_80, !(uint32)get_player_position(&model_hash_2, buffer_1))) {
            write_log_line("outfits req %d refused: busy (a model / outfit change is running) or no player ped",
                           current_menu_command_code_2);
            if (current_menu_command_code_2 - 9 <= 1) {
                text_20 = translate_text("busy, try again");
                set_soft_swap_status(text_20);
            }
            if (!((uint32)model_change_stage | (uint32)outfit_change_busy_state) && !pending_character_swap_steps &&
                !(uint32)outfit_apply_stage)
                goto LABEL_782;
            text_18 = "Busy: a model or outfit change is running";
            goto LABEL_420;
        }
        swapped_model_name_11 = value_80;
        if (current_menu_command_code_2 <= 0x22) {
            value_98 = 0x440001024LL;
            if (_bittest64(&value_98, current_menu_command_code_2)) {
                if (value_80 < 0x1F)
                    pointer_12 = (uint64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16);
                else
                    pointer_12 =
                        (uint64 *)(value_80 == 31 ? captured_outfit_buffer : outfit_preset_records + 2056 * swapped_model_name_11 - 65792);
                if ((uint32)is_model_allowed(*pointer_12)) {
                    text_28 = "Model unavailable";
                LABEL_592:
                    text_21 = translate_text(text_28);
                    set_game_text_translated(text_21);
                    goto LABEL_783;
                }
            }
        }
        if (current_menu_command_code_2 - 9 <= 1) {
            value_111 = (uint32)outfits_int_2e2630;
            if (current_menu_command_code_2 != 9) {
                undo_soft_character_swap(outfits_int_2e2630);
                goto LABEL_763;
            }
            entity_8 = get_entity_from_handle(&model_hash_2);
            entity_14 = entity_8;
            if (entity_8)
                value_112 = AT(uint64, entity_8, 32);
            else
                value_112 = 0;
            is_valid = is_valid_pointer(value_112);
            bodyguard_handle_4 = value_111;
            game_global_pointer_5 = value_112;
            LOW32(ped_appearance_record_5) = is_valid;
            if (is_valid)
                swapped_model_name_11 = AT(uint64, value_112, 96);
            else
                swapped_model_name_11 = 0;
            value_118 = 0;
            *(uint128 *)model_hash.m256_f32 = 0u;
            memset(&vector_2, 0, sizeof(vector_2));
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_2);
            *(uint128 *)model_hash.m256_f32 = *(uint128 *)vector_2.m256_f32;
            entity_10 = get_entity_from_handle(&new_player_ped_handle);
            entity_11 = get_entity_from_handle(&model_hash);
            entity_12 = entity_11;
            if (entity_10)
                value_118 = AT(uint64, entity_10, 32);
            if (entity_11)
                value_119 = AT(uint64, entity_11, 32);
            else
                value_119 = 0;
            protagonist_index = get_protagonist_index(value_118);
            item_table_value_4 = 0;
            LOW32(current_character_swap_records_3) = get_protagonist_index(value_119);
            LOW32(value_141) = protagonist_index;
            if ((uint32)current_character_swap_records_3 != (uint32)bodyguard_handle_4)
                entity_12 = 0;
            if (protagonist_index == (uint32)bodyguard_handle_4)
                entity_12 = entity_10;
            bodyguard_handle_2 = bodyguard_handle_4;
            entity_15 = entity_12;
            value_120 = *(uint64 *)(local_player_slot_table + 12 * bodyguard_handle_4);
            item_table_value_5 = (int128 *)find_item_table_value(value_120);
            swapped_model_name_9 = swapped_model_name_11;
            pointer_19 = item_table_value_5;
            if (swapped_model_name_11)
                item_table_value_4 = find_item_table_value(swapped_model_name_11);
            value_121 = 38 * bodyguard_handle_2;
            swapped_model_name_10 = get_swapped_model_name();
            write_log_line("soft swap: player model %x info %x, left %x (prot %d), secondary %x (prot %d)", swapped_model_name_9,
                           game_global_pointer_5, (uint32)new_player_ped_handle, value_141, LOW32(model_hash.m256_f32[0]),
                           (uint32)current_character_swap_records_3);
            text_30 = "no";
            value_141 = swapped_model_name_10;
            if (swapped_model_name_10)
                text_30 = (char *)swapped_model_name_10;
            write_log_line("soft swap: protagonist %x, map slots %x / %x, VI-Patch swap %s", value_120, item_table_value_4, pointer_19,
                           text_30);
            current_character_swap_records_3 = character_swap_records;
            if (character_swap_records[value_121]) {
                text_31 = "already on (switch it off first)";
                goto LABEL_670;
            }
            if (swapped_model_name_9 == 0 || (uint32)ped_appearance_record_5 == 0) {
                text_31 = "no player ped";
                goto LABEL_670;
            }
            value_122 = value_121 * 4;
            item_table_value_6 = item_table_value_4;
            text_31 = "Model unavailable";
            if (!(uint32)is_model_allowed(swapped_model_name_11) && !(uint32)is_model_allowed(AT(uint32, game_global_pointer_5, 104))) {
                if ((int)get_protagonist_index(game_global_pointer_5) >= 0) {
                    text_31 = "change model first (you are Jason / Lucia)";
                    goto LABEL_670;
                }
                pointer_14 = &character_swap_records[38 * (bodyguard_handle_4 ^ 1)];
                if (*pointer_14 && *((uint64 *)pointer_14 + 15) == game_global_pointer_5) {
                    value_130 = bodyguard_handle_4 == 0;
                    text_35 = "this model already plays Jason";
                    text_31 = "this model already plays Lucia";
                } else {
                    if (swapped_model_name_11 == *(uint64 *)local_player_slot_table ||
                        swapped_model_name_11 == AT(uint64, local_player_slot_table, 12)) {
                        text_31 = "body renamed: restart the game";
                        if (value_141)
                            text_31 = "this body is VI-Patch's Lucia";
                        goto LABEL_670;
                    }
                    if (value_141 != 0 && bodyguard_handle_4 == 0) {
                        text_31 = "VI-Patch already replaces Lucia";
                        goto LABEL_670;
                    }
                    if (entity_15) {
                        text_31 = "model not in the game's model map";
                        if (pointer_19 && item_table_value_6) {
                            current_character_swap_records_3 = (int *)((char *)current_character_swap_records_3 + value_122);
                            table_object_6 = get_table_object_by_index(*(uint32 *)pointer_19, 0);
                            if (!table_object_6)
                                table_object_6 = AT(uint64, entity_15, 32);
                            ped_head_item = get_ped_head_item(entity_15);
                            apply_soft_character_swap(bodyguard_handle_4, swapped_model_name_11, game_global_pointer_5, table_object_6,
                                                      ped_head_item);
                            ped_head_item_2 = get_ped_head_item(entity_14);
                            current_character_swap_records_3[21] = ped_head_item_2 != 0;
                            goto LABEL_763;
                        }
                        goto LABEL_670;
                    }
                    value_130 = bodyguard_handle_4 == 0;
                    text_35 = "Lucia not found: change model from her";
                    text_31 = "Jason not found: change model from him";
                }
                if (value_130)
                    text_31 = (char *)text_35;
            }
        LABEL_670:
            text_32 = translate_text(text_31);
            if (text_32) {
                text_21 = text_32;
                write_log_line("soft swap refused: %s", text_32);
                set_soft_swap_status(text_21);
                goto LABEL_783;
            }
        LABEL_763:
            LOW8(entity_2) = play_ui_sound(3);
            return entity_2;
        }
        if (current_menu_command_code_2 == 11) {
            collect_nearby_peds_snapshot(&model_hash_2);
            current_nearby_ped_snapshot = nearby_ped_snapshot;
            AT(uint64, nearby_ped_snapshot, 1288) = 1;
            LOW8(entity_2) = write_log_line("strip nearby: %d of the Inspector's peds", AT(uint32, current_nearby_ped_snapshot, 1280));
            return entity_2;
        }
        if (current_menu_command_code_2 <= 0xD) {
            value_113 = 8576;
            if (_bittest(&value_113, current_menu_command_code_2)) {
                entity_9 = get_entity_from_handle(&model_hash_2);
                game_global_pointer_5 = read_game_global_pointer(GAME_B4F6398);
                game_global_pointer_4 = read_game_global_pointer(GAME_E0ECE80);
                vehicle_seat_occupant = 0;
                value_114 = 0;
                if (game_global_pointer_4) {
                    value_115 = AT(uint32, game_global_pointer_4, 12);
                    value_114 = 4096;
                    if (value_115 < 0x1000)
                        value_114 = value_115;
                }
                swapped_model_name_11 = 0;
                LOW32(value_141) = buffer_1[1];
                LOW32(pointer_19) = buffer_1[0];
                LOW32(bodyguard_handle_4) = 1147207680;
                LOW32(current_character_swap_records_3) = buffer_1[2];
                while (value_114 != vehicle_seat_occupant) {
                    ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                    if (ped_2) {
                        ped_3 = ped_2;
                        value_116 = AT(uint64, ped_2, 32);
                        if (value_116) {
                            if (ped_3 != entity_9 && AT(uint8, ped_3, 48) == 3 && AT(uint32, value_116, 612) == -156825994 &&
                                (uint32)is_ped_safe_to_use(ped_3) &&
                                (!game_global_pointer_5 || *(uint8 *)(game_global_pointer_5 + (AT(uint32, ped_3, 156) & 0x1FFFF)) <= 4u)) {
                                get_entity_coords_2d(ped_3, vector_2.m256_f32);
                                swapped_model_name_8 = swapped_model_name_11;
                                amount_2 = (float)((float)(AT(float, ped_3, 120) - *(float *)&current_character_swap_records_3) *
                                                   (float)(AT(float, ped_3, 120) - *(float *)&current_character_swap_records_3)) +
                                           (float)((float)((float)(vector_2.m256_f32[0] - *(float *)&pointer_19) *
                                                           (float)(vector_2.m256_f32[0] - *(float *)&pointer_19)) +
                                                   (float)((float)(vector_2.m256_f32[1] - *(float *)&value_141) *
                                                           (float)(vector_2.m256_f32[1] - *(float *)&value_141)));
                                value_117 = *(float *)&bodyguard_handle_4 <= amount_2;
                                LOW32(bodyguard_handle_4) = minf(amount_2, *(float *)&bodyguard_handle_4);
                                if (!value_117)
                                    swapped_model_name_8 = ped_3;
                                swapped_model_name_11 = swapped_model_name_8;
                            }
                        }
                    }
                    ++vehicle_seat_occupant;
                }
                if (swapped_model_name_11) {
                    get_entity_script_handle(swapped_model_name_11, &vector_2);
                    value_74 = -2;
                    if (current_menu_command_code_2 != 7)
                        value_74 = current_menu_command_code_2 != 13 ? -1 : 0xFFFFFFFB;
                    pointer_9 = &vector_2;
                LABEL_384:
                    LOW32(entity_2) = apply_outfit_to_ped(pointer_9, value_74);
                    if ((uint32)entity_2)
                        return entity_2;
                }
            LABEL_782:
                text_21 = 0;
                goto LABEL_783;
            }
        }
        if (current_menu_command_code_2 - 30 <= 3) {
            if ((uint32)get_outfit_target_ped((int64 *)&vector_2, &model_hash)) {
                if (current_menu_command_code_2 != 30) {
                    if (current_menu_command_code_2 == 31)
                        value_97 = -1;
                    else
                        value_97 = 3 * (current_menu_command_code_2 == 32) - 5;
                LABEL_712:
                    LOW32(entity_2) = apply_outfit_to_ped(&vector_2, value_97);
                    if ((uint32)entity_2) {
                        HIGH32(kept_look_state) = 1;
                        return entity_2;
                    }
                    goto LABEL_782;
                }
                if (*(uint16 *)(outfit_config_data + 16 * swapped_model_name_11 + 26) &&
                    is_model_of_protagonist(&vector_2, *(uint64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16)))
                    goto LABEL_712;
            } else if (current_menu_command_code_2 != 30) {
                goto LABEL_689;
            }
            if ((uint32)get_outfit_target_ped((int64 *)&vector_2, &model_hash)) {
                text_28 = "Pick a slot saved on this model";
                goto LABEL_592;
            }
        LABEL_689:
            text_28 = "Nobody to dress here";
            goto LABEL_592;
        }
        if (current_menu_command_code_2 == 12) {
            value_123 = 0;
            memset(&vector_2, 0, sizeof(vector_2));
            if (value_97 ^ 0x1F | value_79 ^ 1)
                bodyguard_handle_4 = 0;
            else
                bodyguard_handle_4 = get_bodyguard_handle(-1);
            if (animation_target_limit <= 0) {
                LOW32(game_global_pointer_5) = 0;
            } else {
                current_animation_target_limit = animation_target_limit;
                value_123 = 0;
                LOW32(game_global_pointer_5) = 0;
                if (animation_target_limit <= 50) {
                    LOW8(current_animation_target_limit) = 1;
                    LOW32(game_global_pointer_5) = current_animation_target_limit;
                    value_123 = animation_target_limit - 1;
                }
            }
            bodyguard_handle_3 = (uint64 *)bodyguard_handle_4;
            value_125 = (value_79 ^ 2 | value_97 ^ 0x1F) == 0;
            while (1) {
                if (!value_125) {
                    bodyguard_handle_3 = (uint64 *)bodyguard_handle_4;
                    value_126 = bodyguard_handle_4 == 0;
                    goto LABEL_730;
                }
                current_animation_target_limit_2 = 50;
                if ((uint8)game_global_pointer_5)
                    current_animation_target_limit_2 = animation_target_limit;
                if (value_123 >= current_animation_target_limit_2 || bodyguard_handle_3)
                    break;
                bodyguard_slot = get_bodyguard_slot(value_123);
                if (is_model_of_protagonist(bodyguard_slot, *(uint64 *)captured_outfit_buffer))
                    bodyguard_handle_3 = (uint64 *)get_bodyguard_slot(value_123);
                else
                    bodyguard_handle_3 = 0;
                ++value_123;
            }
            if (bodyguard_handle_3) {
                if (current_menu_command_code >= 18) {
                LABEL_734:
                    if (get_entity_from_handle(bodyguard_handle_3)) {
                        entity_13 = get_entity_from_handle(bodyguard_handle_3);
                        if ((uint32)is_ped_safe_to_use(entity_13))
                            *(uint128 *)vector_2.m256_f32 = *(uint128 *)bodyguard_handle_3;
                    }
                    goto LABEL_737;
                }
                goto LABEL_731;
            }
            text_33 = "No bodyguard of the outfit's model";
            if ((uint8)game_global_pointer_5)
                text_33 = "This guard is another model than the outfit";
            text_34 = translate_text(text_33);
            set_game_text_translated(text_34);
            value_126 = 1;
            bodyguard_handle_3 = 0;
        LABEL_730:
            if (value_97 == 31 && current_menu_command_code >= 18) {
                if (value_126)
                    goto LABEL_737;
                goto LABEL_734;
            }
        LABEL_731:
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_2);
            if (value_97 < 0x1F) {
                value_127 = 0;
                current_captured_outfit_buffer_4 = (int64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16);
                goto LABEL_741;
            }
        LABEL_737:
            if (value_97 == 31)
                current_captured_outfit_buffer_4 = (int64 *)captured_outfit_buffer;
            else
                current_captured_outfit_buffer_4 = (int64 *)(outfit_preset_records + 2056 * swapped_model_name_11 - 65792);
            value_127 = 1;
        LABEL_741:
            value_128 = *current_captured_outfit_buffer_4;
            amount_3 = vector_2.m256_f32[0];
            ped_model_key_2 = get_ped_model_key(&vector_2);
            write_log_line("outfits: slot %d (model %x) on ped %x (model %x)", value_97, value_128, LOW32(amount_3), ped_model_key_2);
            if (value_127) {
                if (value_97 == 31)
                    current_captured_outfit_buffer_5 = captured_outfit_buffer;
                else
                    current_captured_outfit_buffer_5 = outfit_preset_records + 2056 * swapped_model_name_11 - 65792;
            } else {
                current_captured_outfit_buffer_5 = outfit_config_data + 16 * swapped_model_name_11 + 16;
            }
            if (!AT(uint16, current_captured_outfit_buffer_5, 10) || !get_entity_from_handle(&vector_2))
                goto LABEL_782;
            if (value_127)
                pointer_13 =
                    (int64 *)(value_97 == 31 ? captured_outfit_buffer : outfit_preset_records + 2056 * swapped_model_name_11 - 65792);
            else
                pointer_13 = (int64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16);
            if (!is_model_of_protagonist(&vector_2, *pointer_13))
                goto LABEL_782;
            pointer_9 = &vector_2;
            value_74 = value_97;
            goto LABEL_384;
        }
        if (current_menu_command_code_2 > 0x22)
            goto LABEL_718;
        value_124 = 49232;
        if (_bittest64(&value_124, current_menu_command_code_2)) {
        LABEL_678:
            save_default_player_outfit();
            if (current_menu_command_code_2 == 5)
                goto LABEL_801;
            goto LABEL_777;
        }
        if (current_menu_command_code_2 == 5)
            goto LABEL_724;
        if (current_menu_command_code_2 == 34) {
            if (value_80 < 0x1F) {
                if (!*(uint16 *)(outfit_config_data + 16 * swapped_model_name_11 + 26))
                    goto LABEL_818;
                value_131 = outfit_config_data + 16 * swapped_model_name_11 + 16;
            } else {
                value_131 = outfit_preset_records + 2056 * swapped_model_name_11 - 65792;
                if (!AT(uint16, value_131, 10))
                    goto LABEL_818;
            }
            if (is_model_of_protagonist(&model_hash_2, *(uint64 *)value_131)) {
                save_player_outfit_slot(0x1Eu);
                goto LABEL_801;
            }
        LABEL_818:
            text_28 = "Nothing to reset yet";
            goto LABEL_592;
        }
    LABEL_718:
        switch (current_menu_command_code_2) {
        case 3u:
            goto LABEL_721;
        case 2u:
        LABEL_724:
            if (value_80 < 0x1F) {
                current_captured_outfit_buffer_3 = outfit_config_data + 16 * swapped_model_name_11 + 16;
            } else if (value_80 == 31) {
                current_captured_outfit_buffer_3 = captured_outfit_buffer;
            } else {
                current_captured_outfit_buffer_3 = outfit_preset_records + 2056 * swapped_model_name_11 - 65792;
            }
            if (!AT(uint16, current_captured_outfit_buffer_3, 10))
                goto LABEL_782;
            switch (current_menu_command_code_2) {
            case 2u:
                goto LABEL_678;
            case 5u:
                goto LABEL_801;
            case 4u:
                goto LABEL_678;
            }
            break;
        case 1u:
        LABEL_721:
            has_preset_slot_pairs = 0;
            if (current_menu_command_code_2 == 1) {
                if (!(uint32)save_player_outfit_slot(value_80))
                    goto LABEL_768;
            } else {
                if (!(uint32)write_preset_slot_pairs(value_80, 0, 0)) {
                LABEL_768:
                    if (has_preset_slot_pairs != 1)
                        goto LABEL_782;
                    text_18 = "Presets file full: clear a slot";
                LABEL_420:
                    text_21 = translate_text(text_18);
                    goto LABEL_783;
                }
                if (current_menu_command_code_2 == 3 && value_80 < 0x1E) {
                    value_129 = 24 * swapped_model_name_11;
                    current_outfit_config_data_5 = outfit_config_data;
                    *(uint64 *)(outfit_config_data + value_129 + 2368) = 0;
                    *(uint128 *)(current_outfit_config_data_5 + value_129 + 2352) = 0u;
                }
            }
            save_outfits_config();
            goto LABEL_763;
        }
    LABEL_777:
        save_player_outfit_slot(0x1Eu);
        switch (current_menu_command_code_2) {
        case 4u:
            value_135 = -1;
            goto LABEL_788;
        case 0xFu:
            value_135 = -6;
            goto LABEL_788;
        case 0xEu:
            value_135 = -5;
            goto LABEL_788;
        case 6u:
            value_135 = -2;
        LABEL_788:
            LOW32(entity_2) = value_135;
            goto LABEL_802;
        }
    LABEL_801:
        LOW32(entity_2) = value_80;
    LABEL_802:
        data_2d1654 = entity_2;
        stored_look_check_frames = 0;
        HIGH32(outfit_apply_stage) = 2;
        if ((int)entity_2 < 0)
            return entity_2;
        if (value_80 < 0x1F)
            pointer_15 = (int64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16);
        else
            pointer_15 = (int64 *)(value_80 == 31 ? captured_outfit_buffer : outfit_preset_records + 2056 * swapped_model_name_11 - 65792);
        LOW32(entity_2) = is_model_of_protagonist(&model_hash_2, *pointer_15);
        if ((uint32)entity_2)
            return entity_2;
        entity_2 = local_player_slot_table;
        current_captured_outfit_buffer_6 = (int64 *)(outfit_preset_records + 2056 * swapped_model_name_11 - 65792);
        if (value_80 == 31)
            current_captured_outfit_buffer_6 = (int64 *)captured_outfit_buffer;
        if (value_80 < 0x1F)
            current_captured_outfit_buffer_6 = (int64 *)(outfit_config_data + 16 * swapped_model_name_11 + 16);
        text_21 = 0;
        value_132 = 0;
        value_133 = *current_captured_outfit_buffer_6;
        while (value_132 != 2492) {
            if (*(uint64 *)entity_2 == value_133) {
                pending_outfit_menu_action = value_132;
                pending_character_swap_steps = 2;
                HIGH32(outfit_apply_stage) = 1;
                return entity_2;
            }
            ++value_132;
            entity_2 += 12;
        }
    LABEL_783:
        HIGH32(outfit_apply_stage) = 0;
        text_19 = text_21;
    LABEL_784:
        LOW8(entity_2) = show_refusal_message(text_19);
        return entity_2;
    }
}

// Puts a model's stored base outfit back. Careful: this C does not know where the original gets edx from; the
// ELF uses the exact code.
int64 restore_stored_outfit_base(int64 text, int64 arg_1, int arg_2) {
    int64 entity, value_2, result, value_4, model_hash, value_6, value_7, value_8, current_active_outfit_base_slot, value_9, value_11,
        value_12, model_hash_2;
    uint32 value_1, value_3;
    float amount_1;
    int value_5, value_10;
    char *text_1;
    float *pointer_1;
    Vec256 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_11 = 0;
    value_12 = 0;
    entity = get_entity_from_handle((uint64 *)text);
    value_1 = 0;
    if (entity)
        value_2 = AT(uint64, entity, 32);
    else
        value_2 = 0;
    model_hash_2 = get_model_hash_by_handle((uint64 *)text);
    if ((uint32)is_valid_pointer(value_2))
        value_1 = AT(uint32, value_2, 104);
    value_3 = AT(uint32, arg_1, 108);
    if (value_3)
        text_1 = *(char **)(arg_1 + 112);
    else
        text_1 = 0;
    result = select_outfit_base_slot(text);
    if (!has_outfit_config_changed) {
        value_4 = value_1;
        LOW32(amount_1) = 1;
        if (text_1 && (uint32)value_4) {
            value_5 = *((uint32 *)text_1 + 1);
            model_hash = model_hash_2;
            if (value_5 != (uint32)value_4 &&
                (value_5 == AT(uint32, local_player_slot_table, 8) || value_5 == AT(uint32, local_player_slot_table, 20))) {
                value_3 = 0;
                write_log_line("outfit base: %x/%x is a protagonist's, not model key %x's", *(uint64 *)text_1, *((uint32 *)text_1 + 2),
                               value_4);
                model_hash = model_hash_2;
                arg_2 = 1;
            }
        } else {
            model_hash = model_hash_2;
        }
        if (value_3 != 0 || arg_2 == 0 ||
            LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[2]) &&
                *(uint64 *)outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32 == value_4) {
            value_6 = 0;
            value_7 = 0;
        } else {
            value_8 = game_2EC0430(model_hash, 0);
            value_7 = value_8;
            LOW32(amount_1) = 1;
        }
        if ((model_hash == *(uint64 *)local_player_slot_table || model_hash == AT(uint64, local_player_slot_table, 12)) &&
            (uint32)value_4 != HIGH32(value_7))
            value_7 = 0;
        current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
        if (value_3 || (uint32)value_7) {
            if (*(uint64 *)outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32 != value_4) {
                release_outfit_base(value_6);
                LOW32(amount_1) = 1;
                current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
            }
            value_9 = 3 * current_active_outfit_base_slot;
            value_10 = 4;
            if (value_3 < 4)
                value_10 = value_3;
            *(uint64 *)outfit_base_slots[value_9].m256_f32 = value_4;
            if (value_3)
                amount_1 = *(float *)&value_10;
            outfit_base_slots[value_9].m256_f32[2] = amount_1;
            if (value_3) {
                pointer_1 = &outfit_base_slots[value_9].m256_f32[4];
                model_hash = (int64)text_1;
                memcpy(pointer_1, text_1, (uint32)(12 * value_10));
            } else {
                pointer_2 = &outfit_base_slots[value_9];
                *(uint64 *)&pointer_2->m256_f32[4] = value_7;
                LOW32(pointer_2->m256_f32[6]) = value_6;
                pointer_2->m256_f32[7] = 0.0;
                pointer_1 = (float *)"outfit base: none stored, model %x's first outfit";
                write_log_line("outfit base: none stored, model %x's first outfit", model_hash);
            }
            result = (int64)keep_outfit_base_loaded(pointer_1, model_hash, value_11, value_12);
            if (value_3)
                return result;
            LOW32(current_active_outfit_base_slot) = active_outfit_base_slot;
        }
        result = 96LL * (uint32)current_active_outfit_base_slot;
        if (*(uint32 *)((char *)&outfit_base_slots[0].m256_f32[2] + result)) {
            result += (int64)outfit_base_slots;
            if (*(uint64 *)result == value_4) {
                copy_base_outfit_requests(arg_1);
                return write_log_line("outfit base: %d request(s) of model %x back (%x/%x)",
                                      LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[2]), model_hash_2,
                                      *(uint64 *)&outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[4],
                                      LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[6]));
            }
        }
    }
    return result;
}

// Gives a record its own copy of the base outfit list.
int64 copy_base_outfit_requests(int64 arg_1) {
    int64 result, current_active_outfit_base_slot, value_1, value_2;

    result = game_9D0100(12LL * LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[2]), 4);
    if (result) {
        current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
        value_1 = result;
        memcpy((uint128 *)result, (char *)&outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[4],
               (uint32)(12 * LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[2])));
        value_2 = AT(uint64, arg_1, 112);
        if (value_2) {
            game_7A4CA0(value_2);
            current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
        }
        AT(uint64, arg_1, 112) = value_1;
        result = LOW32(outfit_base_slots[3 * current_active_outfit_base_slot].m256_f32[2]);
        AT(uint32, arg_1, 108) = result;
        AT(uint32, arg_1, 104) = result;
    }
    return result;
}

// Writes the stored tag maps back into an appearance.
int64 restore_outfit_tag_maps(int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int64 current_outfit_work_buffer, result, value_1, value_2, value_5, value_6, value_7, value_8, i, value_10,
        current_outfit_work_buffer_2, value_13, value_15;
    int value_3, value_4, value_11, value_12;
    bool value_9;
    uint32 value_14;
    uint32 buffer_1[2];

    current_outfit_work_buffer = outfit_work_buffer;
    result = arg_4;
    value_1 = 0;
    value_14 = arg_2;
    value_15 = arg_1;
    value_2 = arg_4 & (uint32) ~(arg_4 >> 31);
    while (value_2 != value_1) {
        if ((*(uint32 *)(arg_3 + 8 * value_1) & 0xFFFFFC00) == 0xF0F10000) {
            LOW32(value_2) = value_1;
            break;
        }
        ++value_1;
    }
    value_3 = value_2;
    while (value_3 < arg_4) {
        value_4 = *(uint32 *)(arg_3 + 8LL * value_3);
        if (value_4 == -252640767) {
            ++value_3;
        } else {
            if ((value_4 & 0xFFFFFE00) != 0xF0F10000 || value_3 + (uint8)value_4 + 1 > arg_4)
                break;
            value_5 = 0;
            while ((uint8)value_4 != value_5) {
                if (*(uint32 *)(arg_3 + 8 + 8LL * value_3 + 8 * value_5++) != -252640768)
                    goto LABEL_17;
            }
            value_3 += (uint8)value_4 + 1;
        }
    }
LABEL_17:
    if ((uint32)value_2 == arg_4 || value_3 != arg_4) {
        if (value_1 < arg_4)
            return write_log_line("outfit tags: malformed at pair %d of %d: not used", value_3, arg_4);
    } else {
        value_6 = value_15;
        value_7 = 0;
        AT(uint16, value_15, 40) = 0;
        AT(uint8, value_6, 24) = 1;
        AT(uint16, value_6, 64) = 0;
        AT(uint8, value_6, 48) = 1;
        while ((int)value_2 < arg_4) {
            value_8 = *(uint32 *)(arg_3 + 8LL * (uint32)value_2);
            if (value_8 == 4042326529LL) {
                if ((~*(uint32 *)(arg_3 + 8LL * (uint32)value_2 + 4) & 0x7F800000) != 0)
                    AT(uint32, value_15, 92) = *(uint32 *)(arg_3 + 8LL * (uint32)value_2 + 4);
            } else {
                value_13 = value_7;
                for (i = 0; (uint8)value_8 != i; ++i)
                    *(uint32 *)(current_outfit_work_buffer + 4 * i) = *(uint32 *)(arg_3 + 4 + 8LL * (uint32)(value_2 + 1) + 8 * i);
                buffer_1[0] = (uint8)value_8;
                buffer_1[1] = (uint8)value_8;
                current_outfit_work_buffer_2 = current_outfit_work_buffer;
                value_9 = (value_8 & 0x100) != 0;
                value_10 = GAME_6034F60;
                if (!value_9)
                    value_10 = GAME_6034DC0;
                ((void (*)(uint64, uint32 *, uint64))value_10)(*(uint32 *)(arg_3 + 8LL * (uint32)value_2 + 4), buffer_1, value_14);
                value_7 = (uint32)(value_13 + 1);
            }
            value_11 = *(uint32 *)(arg_3 + 8LL * (uint32)value_2);
            value_12 = (uint8)value_11 + 1;
            if (value_11 == -252640767)
                value_12 = 1;
            LOW32(value_2) = value_12 + value_2;
        }
        return write_log_line("outfit tags: %d map keys back (maps %d / %d)", value_7, AT(uint16, value_15, 40), AT(uint16, value_15, 64));
    }
    return result;
}

// Stores a base outfit request and asks whether it is loaded.
int64 hold_outfit_base(int64 arg_1, int64 text) {
    int64 entity, value_1, value_3, value_4, value_5, value_6, value_7;
    uint32 value_2;
    int128 wide_1, wide_2, wide_3;
    uint8 buffer_1[32];
    uint64 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    entity = get_entity_from_handle((uint64 *)text);
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    value_2 = -1;
    if (*(uint32 *)arg_1 && (uint32)is_valid_pointer(value_1)) {
        select_outfit_base_slot(text);
        value_3 = 3LL * (uint32)active_outfit_base_slot;
        *(uint64 *)outfit_base_slots[value_3].m256_f32 = AT(uint32, value_1, 104);
        outfit_base_slots[value_3].m256_f32[2] = *(float *)arg_1;
        wide_1 = AT(uint128, arg_1, 24);
        wide_3 = AT(uint128, arg_1, 56);
        wide_2 = AT(uint128, arg_1, 40);
        *(uint128 *)&outfit_base_slots[value_3].m256_f32[4] = AT(uint128, arg_1, 8);
        *(uint128 *)outfit_base_slots[value_3 + 1].m256_f32 = wide_1;
        *(uint128 *)&outfit_base_slots[value_3 + 1].m256_f32[4] = wide_2;
        *(uint128 *)outfit_base_slots[value_3 + 2].m256_f32 = wide_3;
        keep_outfit_base_loaded(text, text, value_4, value_3 * 32);
        memset(buffer_1, 0, sizeof(buffer_1));
        value_5 = 3LL * (uint32)active_outfit_base_slot;
        value_6 = *(uint64 *)&outfit_base_slots[value_5 + 2].m256_f32[4];
        value_7 = LOW32(outfit_base_slots[value_5 + 2].m256_f32[6]);
        buffer_2[0] = value_6;
        buffer_2[1] = value_7;
        call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, buffer_2, 2u, buffer_1);
        return buffer_1[0] & 1;
    }
    return value_2;
}

extern Vec256 ymmword_2DFEB0;
extern Vec256 ymmword_2DFED0;
extern Vec256 ymmword_2DFF30;
extern Vec256 ymmword_2DFEF0;
extern Vec256 ymmword_2DFF10;

// Chooses the base outfit slot for the player or another ped.
int64 select_outfit_base_slot(int64 arg_1) {
    int64 entity, entity_2, value_2, result;
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;

    entity = get_entity_from_handle((uint64 *)arg_1);
    entity_2 = entity;
    value_1 = 0;
    if (entity)
        value_2 = AT(uint64, entity, 32);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_1 = AT(uint32, value_2, 104);
    result = read_game_global_pointer(GAME_E0DBCB0);
    if (value_1 && *(uint64 *)outfit_base_slots[3 * (entity_2 != result)].m256_f32 != value_1 &&
        *(uint64 *)outfit_base_slots[3 * (entity_2 == result)].m256_f32 == value_1) {
        wide_2 = *(uint128 *)&outfit_base_slots[0].m256_f32[4];
        wide_1 = *(uint128 *)outfit_base_slots[0].m256_f32;
        wide_4 = *(uint128 *)&ymmword_2DFEB0.m256_f32[4];
        wide_3 = *(uint128 *)ymmword_2DFEB0.m256_f32;
        wide_5 = *(uint128 *)ymmword_2DFED0.m256_f32;
        wide_6 = *(uint128 *)&ymmword_2DFED0.m256_f32[4];
        outfit_base_slots[0] = outfits_block_2dfef0;
        outfits_block_2dfeb0 = outfits_block_2dff10;
        outfits_block_2dfed0 = outfits_block_2dff30;
        *(uint128 *)ymmword_2DFF30.m256_f32 = wide_5;
        *(uint128 *)&ymmword_2DFF30.m256_f32[4] = wide_6;
        *(uint128 *)ymmword_2DFEF0.m256_f32 = wide_1;
        *(uint128 *)&ymmword_2DFEF0.m256_f32[4] = wide_2;
        *(uint128 *)ymmword_2DFF10.m256_f32 = wide_3;
        *(uint128 *)&ymmword_2DFF10.m256_f32[4] = wide_4;
        outfit_base_load_frames =
            v_shufps((Vec128)(uint64)outfit_base_load_frames, (Vec128)(uint64)outfit_base_load_frames, 225).m128_u64[0];
        outfit_base_slot_values =
            v_shufps((Vec128)(uint64)outfit_base_slot_values, (Vec128)(uint64)outfit_base_slot_values, 225).m128_u64[0];
    }
    active_outfit_base_slot = entity_2 != result;
    return result;
}

// Requests the stored base outfit so it stays in memory.
char *keep_outfit_base_loaded(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, current_active_outfit_base_slot;
    int value_4;
    int128 wide_1;
    char *result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 96LL * (uint32)active_outfit_base_slot;
    value_4 = *(uint32 *)((char *)&outfit_base_slots[0].m256_f32[3] + value_3);
    result = (char *)outfit_base_slots + value_3;
    if (!value_4 || (value_3 = *((uint64 *)result + 10), value_3 != *((uint64 *)result + 2)) ||
        (value_3 = *((uint32 *)result + 22), (uint32)value_3 != *((uint32 *)result + 6))) {
        wide_1 = *((uint128 *)result + 5);
        *((uint128 *)result + 5) = *((uint128 *)result + 1);
        *((uint32 *)result + 3) = 1;
        game_1D07E80(result + 80, 0, &outfits_data_2dff70, value_3, value_1, value_2, 0.0, 0, 0, 0, 0, 0, 0, 0, 0);
        current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
        *((uint32 *)&outfit_base_slot_values + (uint32)active_outfit_base_slot) = 0;
        *((uint32 *)&outfit_base_load_frames + current_active_outfit_base_slot) = menu_frame_counter;
        if (value_4) {
            game_2EEE7D0(&wide_1);
            current_active_outfit_base_slot = (uint32)active_outfit_base_slot;
        }
        return (char *)write_log_line("outfit base: holding %x/%x (model key %x)",
                                      *(uint64 *)&outfit_base_slots[3 * current_active_outfit_base_slot + 2].m256_f32[4],
                                      LOW32(outfit_base_slots[3 * current_active_outfit_base_slot + 2].m256_f32[6]),
                                      *(uint64 *)outfit_base_slots[3 * current_active_outfit_base_slot].m256_f32);
    }
    return result;
}

// Releases the held base outfit.
int64 release_outfit_base(int64 arg_1) {
    int64 result, value_1;

    result = (uint32)active_outfit_base_slot;
    value_1 = 3LL * (uint32)active_outfit_base_slot;
    if (LOW32(outfit_base_slots[value_1].m256_f32[3])) {
        game_2EEE7D0(&outfit_base_slots[value_1 + 2].m256_f32[4]);
        result = 96LL * (uint32)active_outfit_base_slot;
        *(float *)((char *)&outfit_base_slots[0].m256_f32[3] + result) = 0.0;
    }
    return result;
}

// Stores the tag maps of an appearance as pairs.
int64 save_outfit_tag_maps(int64 arg_1, int capture_ped_appearance_2) {
    int64 current_outfit_work_buffer, result, value_1, value_6, value_7, value_8, i;
    int value_2, value_5;
    uint32 value_3, value_4, value_9;
    int *pointer_1;

    current_outfit_work_buffer = outfit_work_buffer;
    LOW32(result) = capture_ped_appearance_2;
    value_1 = 0;
    value_2 = result;
    value_9 = result;
LABEL_2:
    if (value_1 != 2) {
        value_3 = 0;
        pointer_1 = *(int **)(arg_1 + 24 * value_1 + 32);
        value_4 = *(uint16 *)(arg_1 + 24 * value_1 + 40);
        while (1) {
            if (!pointer_1 || value_3 >= value_4) {
                ++value_1;
                goto LABEL_2;
            }
            value_5 = *pointer_1;
            value_6 = (uint32)pointer_1[3];
            value_7 = *((uint64 *)pointer_1 + 2);
            if (!value_1 || value_5 != -1601234126) {
                if ((uint32)value_6 > 0xFF || value_6 != 0 && value_7 == 0 || value_2 + (int)value_6 + 2 > 255) {
                    write_log_line("outfit tags: map %d key %x (%d values) does not fit: none stored", value_1, value_5, value_6);
                    return value_9;
                }
                *(uint32 *)(current_outfit_work_buffer + 8LL * value_2) = ((uint32)value_1 << 8) | 0xF0F10000 | value_6;
                *(uint32 *)(current_outfit_work_buffer + 8LL * value_2 + 4) = value_5;
                value_8 = current_outfit_work_buffer + 12 + 8LL * value_2;
                for (i = 0; value_6 != i; ++i) {
                    *(uint32 *)(value_8 + 8 * i - 4) = -252640768;
                    *(uint32 *)(value_8 + 8 * i) = *(uint32 *)(value_7 + 4 * i);
                }
                value_2 += i + 1;
            }
            ++value_3;
            pointer_1 += 6;
        }
    }
    result = (uint32)result;
    if (value_2 <= 254) {
        *(uint32 *)(current_outfit_work_buffer + 8LL * value_2) = -252640767;
        result = (uint32)(value_2 + 1);
        *(uint32 *)(current_outfit_work_buffer + 8LL * value_2 + 4) = AT(uint32, arg_1, 92);
    }
    return result;
}

// Writes a saved value back into its record.
int64 restore_saved_entry(int64 arg_1, int arg_2, int64 arg_3) {
    int64 result;

    if (arg_2) {
        result = find_keyed_record(arg_1, arg_2, (uint64 *)arg_3);
        if (result) {
            AT(uint64, result, 16) = AT(uint64, arg_3, 24);
            *(uint128 *)result = AT(uint128, arg_3, 8);
        }
        *(uint64 *)arg_3 = 0;
    }
    return result;
}

// ============================================================================
//  Copying Looks
// ============================================================================

// Finds an item's record in a table of 515 entries.
int64 find_item_info_record(int item_category_hash) {
    int64 value_1, value_2, result;
    bool value_3;

    if (item_category_hash) {
        value_1 = 516;
        value_2 = item_info_records - 20;
        while (--value_1) {
            result = value_2 + 20;
            value_3 = AT(uint32, value_2, 20) == item_category_hash;
            value_2 += 20;
            if (value_3)
                return result;
        }
    }
    return 0;
}

// Reads a ped's current items into a list through a new request.
int64 capture_ped_appearance(int128 *pointer_1) {
    uint32 value_1, value_2, value_5;
    int128 wide_1, current_captured_outfit_header;
    bool value_3;
    int64 value_4, current_outfit_work_buffer, i, value_6;
    uint16 buffer_1[32];

    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_1);
    value_1 = *(uint32 *)buffer_1;
    captured_outfit_header = *(uint32 *)buffer_1;
    value_2 = -1;
    if (buffer_1[0] != 0xFFFF) {
        ped_appearance_data = (buffer_1[0] << 7) + 189818224LL;
        wide_1 = *pointer_1;
        *(uint64 *)buffer_1 = 0;
        current_captured_outfit_header = wide_1;
        value_6 = value_1;
        call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &current_captured_outfit_header, 3u, buffer_1);
        value_3 = 1;
        if ((buffer_1[0] & 1) != 0) {
            capture_and_repair_outfit(pointer_1, captured_outfit_header);
            value_3 = (buffer_1[0] & 1) == 0;
        }
        value_4 = AT(uint64, ped_appearance_data, 80);
        value_5 = AT(uint32, ped_appearance_data, 76);
        if (value_3 || value_4 == 0 || value_5 - 256 < 0xFFFFFF01) {
            *(uint64 *)&current_captured_outfit_header = (uint32)captured_outfit_header;
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_header, 1u, buffer_1);
        } else {
            current_outfit_work_buffer = outfit_work_buffer;
            for (i = 0; value_5 != i; ++i) {
                *(uint32 *)(current_outfit_work_buffer + 8 * i) = *(uint32 *)(value_4 + 8 * i);
                *(uint32 *)(current_outfit_work_buffer + 8 * i + 4) = *(uint32 *)(value_4 + 8 * i + 4);
            }
            return value_5;
        }
    }
    return value_2;
}

// Records worn items and adds back the pieces that went missing.
int64 capture_and_repair_outfit(uint64 *bodyguard_slot, uint32 arg_1) {
    int64 entity, entity_2, value_1, value_6, current_outfit_base_records, value_7, value_8, value_9, result, value_12, value_13, value_14,
        value_17, value_21;
    int64 value_22, value_23, value_26, value_27;
    uint32 value_2, ped_outfit_slot, value_10, value_11, value_15, value_20, value_25;
    bool value_3, value_4;
    int64 value_5;
    int128 wide_1, wide_2, wide_3;
    uint64 value_16, value_19;
    int value_18, value_24, entity_3;
    int item_category_hash;
    Vec256 vector_1;
    int *pointer_1;
    uint64 buffer_1[2];
    uint32 *pointer_2;

    entity = get_entity_from_handle(bodyguard_slot);
    entity_2 = entity;
    LOW8(entity) = 1;
    entity_3 = entity;
    if (entity_2 && (value_1 = game_985520(AT(uint32, entity_2, 156))) != 0) {
        value_27 = value_1;
        value_2 = AT(uint32, value_1, 352);
        value_3 = value_2 < *(uint32 *)(((uint16)arg_1 << 7) + 0xB5065BCLL);
        value_4 = value_2 == *(uint32 *)(((uint16)arg_1 << 7) + 0xB5065BCLL);
        entity_3 = 0;
        value_5 = !value_3 && !value_4;
    } else {
        value_27 = 0;
        LOW32(value_5) = 0;
    }
    value_26 = ((uint16)arg_1 << 7) + 189818224LL;
    restore_stored_outfit_base(bodyguard_slot, value_26, value_5);
    ped_outfit_slot = find_ped_outfit_slot(bodyguard_slot);
    if (entity_2 != 0 && (ped_outfit_slot & 0x80000000) == 0) {
        value_6 = 3LL * (uint32)active_outfit_base_slot;
        if (*(uint64 *)outfit_base_slots[value_6].m256_f32 == *(uint32 *)(AT(uint64, entity_2, 32) + 104LL)) {
            current_outfit_base_records = outfit_base_records;
            value_7 = 160LL * ped_outfit_slot;
            *(float *)(outfit_base_records + value_7 + 88) = outfit_base_slots[value_6].m256_f32[2];
            wide_1 = *(uint128 *)outfit_base_slots[value_6 + 1].m256_f32;
            wide_3 = *(uint128 *)outfit_base_slots[value_6 + 2].m256_f32;
            wide_2 = *(uint128 *)&outfit_base_slots[value_6 + 1].m256_f32[4];
            *(uint128 *)(current_outfit_base_records + value_7 + 96) = *(uint128 *)&outfit_base_slots[value_6].m256_f32[4];
            *(uint128 *)(current_outfit_base_records + value_7 + 112) = wide_1;
            *(uint128 *)(current_outfit_base_records + value_7 + 128) = wide_2;
            *(uint128 *)(current_outfit_base_records + value_7 + 144) = wide_3;
        }
    }
    if ((uint8)entity_3) {
        value_8 = value_26;
        value_9 = value_27;
        value_10 = 0;
        pointer_2 = (uint32 *)(value_26 + 76);
    } else {
        value_9 = value_27;
        value_8 = value_26;
        value_10 = AT(uint32, value_27, 352);
        pointer_2 = (uint32 *)(value_26 + 76);
        if (value_10 > 0xFF)
            return write_log_line("outfit capture: worn %d, held %d", AT(uint32, value_9, 352), *pointer_2);
    }
    value_25 = value_10;
    value_22 = arg_1;
    for (result = 0; (uint32)result != value_10; result = (uint32)(value_24 + 1)) {
        value_24 = result;
        value_11 = (uint32)result % 3;
        value_12 = *(uint64 *)(value_9 + 8 * ((uint32)result / 3) + 360);
        if (value_12) {
            value_13 = 40LL * value_11;
            value_14 = AT(uint64, value_12, value_13);
            if (value_14) {
                pointer_1 = *(int **)(value_12 + value_13 + 8);
                value_15 = AT(uint32, value_14, 84);
                if (pointer_1 != 0 && value_15 != 0) {
                    value_16 = AT(uint32, value_8, 76);
                    value_17 = AT(uint64, value_8, 80);
                    value_18 = 0;
                    value_19 = 0;
                    item_category_hash = 0;
                    value_23 = value_15;
                    while (value_17 && value_19 < value_16 && !item_category_hash) {
                        value_20 = *(uint32 *)(value_17 + 4LL * (value_18 & 0xFFFFFFFE));
                        item_category_hash = 1;
                        if (value_20 != *pointer_1)
                            item_category_hash = get_item_category_hash(value_20) == value_23;
                        ++value_19;
                        value_18 += 2;
                    }
                    value_8 = value_26;
                    value_9 = value_27;
                    value_10 = value_25;
                    if (!item_category_hash && (uint32)value_16 <= 0xFE) {
                        buffer_1[0] = value_22;
                        value_21 = *(uint64 *)pointer_1;
                        memset(&vector_1, 0, sizeof(vector_1));
                        buffer_1[1] = value_21;
                        call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, buffer_1, 2u, &vector_1);
                        write_log_line("outfit repair: +%x/%x cat %x add %d", *pointer_1, pointer_1[1], value_23,
                                       LOW8(vector_1.m256_f32[0]) & 1);
                        if ((LOW8(vector_1.m256_f32[0]) & 1) == 0) {
                            result = append_item_to_list(value_8, *pointer_1, pointer_1[1]);
                            if (!(uint32)result)
                                return result;
                        }
                    }
                }
            }
        }
    }
    if (!(uint8)entity_3)
        return write_log_line("outfit capture: worn %d, held %d", AT(uint32, value_9, 352), *pointer_2);
    return result;
}

// Looks up a model in a table of 57 groups.
char *find_model_group_record(int arg_1) {
    int64 i, value_1;
    char *result;

    result = 0;
    for (i = 0;; i += 32) {
        value_1 = i + 32;
        if (i == 1824)
            break;
        if (*(uint32 *)((char *)&data_26bd60 + i) == arg_1)
            return (char *)&data_26bd60 + value_1 - 32;
    }
    return result;
}

// Picks the ped to dress and, for listed peds, copies look slots and checks the request window.
int64 choose_dress_target_ped(void) {
    uint32 value_1, i;
    uint64 *bodyguard_slot;
    uint8 buffer_1[12];
    int64 buffer_2[4];

    value_1 = 0;
    if (dress_target_mode) {
        if ((uint32)get_outfit_target_ped(buffer_2, buffer_1)) {
            value_1 = 1;
            if (!((uint32)outfit_request_countdown | (uint32)dress_queue_position) && !pending_dress_item) {
                for (i = 0; dress_target_mode == 2 && !dress_bodyguard_number && i < 0x32; ++i) {
                    bodyguard_slot = (uint64 *)get_bodyguard_slot(i);
                    reserve_look_record_slot(bodyguard_slot, 1);
                }
                reserve_look_record_slot(buffer_2, 1);
                return is_look_record_still_fresh(buffer_2);
            }
        }
    }
    return value_1;
}

// Finds or creates a ped's saved look record slot, recycling the oldest of 128.
int64 reserve_look_record_slot(uint64 *bodyguard_slot, int arg_1) {
    int ped_outfit_slot, current_look_record_next_slot, value_4;
    uint32 value_1, value_6;
    int64 entity, entity_2, value_2, value_3, value_5, current_outfit_base_records;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec256 *pointer_1;

    ped_outfit_slot = find_ped_outfit_slot(bodyguard_slot);
    if (ped_outfit_slot < 0) {
        entity = get_entity_from_handle(bodyguard_slot);
        entity_2 = entity;
        value_1 = -1;
        if ((uint32)outfit_request_countdown == 0 && arg_1 != 0 && entity != 0 && (uint32)is_ped_safe_to_use(entity)) {
            value_2 = 0;
            value_3 = 0;
            while (value_2 != 128) {
                if (!get_entity_from_handle((uint64 *)(value_3 + outfit_base_records)))
                    goto LABEL_10;
                ++value_2;
                value_3 += 160;
            }
            current_look_record_next_slot = look_record_next_slot;
            value_4 = look_record_next_slot++ >> 31;
            LOW32(value_2) = __SPAIR64__(value_4, current_look_record_next_slot) % 128;
        LABEL_10:
            value_5 = 160LL * (int)value_2;
            value_6 = value_2 + 35;
            AT(uint128, outfit_base_records, value_5) = 0u;
            if ((uint32)store_outfit_preset_slot(bodyguard_slot, value_6)) {
                amount_1 = 0.0;
                pointer_1 = &outfit_base_slots[3 * (uint32)active_outfit_base_slot];
                if (*(uint64 *)pointer_1->m256_f32 == *(uint32 *)(AT(uint64, entity_2, 32) + 104LL))
                    amount_1 = pointer_1->m256_f32[2];
                current_outfit_base_records = outfit_base_records;
                value_1 = value_6;
                *(float *)(outfit_base_records + value_5 + 16) = amount_1;
                wide_1 = *(uint128 *)pointer_1[1].m256_f32;
                wide_3 = *(uint128 *)pointer_1[2].m256_f32;
                wide_2 = *(uint128 *)&pointer_1[1].m256_f32[4];
                *(uint128 *)(current_outfit_base_records + value_5 + 24) = *(uint128 *)&pointer_1->m256_f32[4];
                *(uint128 *)(current_outfit_base_records + value_5 + 40) = wide_1;
                *(uint128 *)(current_outfit_base_records + value_5 + 56) = wide_2;
                *(uint128 *)(current_outfit_base_records + value_5 + 72) = wide_3;
                wide_4 = *(uint128 *)(current_outfit_base_records + value_5 + 32);
                *(uint128 *)(current_outfit_base_records + value_5 + 88) = *(uint128 *)(current_outfit_base_records + value_5 + 16);
                *(uint128 *)(current_outfit_base_records + value_5 + 104) = wide_4;
                wide_5 = *(uint128 *)(current_outfit_base_records + value_5 + 64);
                *(uint128 *)(current_outfit_base_records + value_5 + 120) = *(uint128 *)(current_outfit_base_records + value_5 + 48);
                *(uint128 *)(current_outfit_base_records + value_5 + 136) = wide_5;
                *(uint64 *)(current_outfit_base_records + value_5 + 152) = *(uint64 *)(current_outfit_base_records + value_5 + 80);
                AT(uint64, current_outfit_base_records, value_5) = *bodyguard_slot;
                *(uint64 *)(current_outfit_base_records + value_5 + 8) = bodyguard_slot[1];
            }
        }
    } else {
        return (uint32)(ped_outfit_slot + 35);
    }
    return value_1;
}

// Tells whether a ped's look record stayed unchanged for less than 300 frames.
int64 is_look_record_still_fresh(uint64 *bodyguard_slot) {
    int ped_outfit_slot, current_menu_frame_counter;

    ped_outfit_slot = find_ped_outfit_slot(bodyguard_slot);
    if (ped_outfit_slot < 0 || (uint32)hold_outfit_base(outfit_base_records + 160LL * (uint32)ped_outfit_slot + 88, bodyguard_slot)) {
        last_look_record_key = 0;
        return 0;
    } else {
        if (last_look_record_key == (*bodyguard_slot ^ bodyguard_slot[1]) && (uint32)(menu_frame_counter - outfits_int_2e14b4) <= 0x1E) {
            current_menu_frame_counter = outfits_int_2e14b0;
        } else {
            last_look_record_key = *bodyguard_slot ^ bodyguard_slot[1];
            current_menu_frame_counter = menu_frame_counter;
            outfits_int_2e14b0 = menu_frame_counter;
        }
        outfits_int_2e14b4 = menu_frame_counter;
        return (uint32)(menu_frame_counter - current_menu_frame_counter) < 0x12C;
    }
}

// Rebuilds a ped's clothes from the game's records with a new appearance request. Careful: this C does not know
// where the original gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 redress_ped_from_records(int128 *pointer_1) {
    int64 entity, value_1, value_2, protagonist_model_key, result, value_4, value_6, value_9, value_10, value_11, value_12,
        protagonist_model_key_2, value_14, value_15;
    int64 value_16, protagonist_model_key_3;
    int value_3;
    uint64 value_5, value_7, i, value_13;
    uint32 value_8;
    float amount_1;
    Vec256 vector_1;

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    entity = get_entity_from_handle(pointer_1);
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 96);
    else
        value_2 = 0;
    protagonist_model_key = (uint32)get_protagonist_model_key(value_2);
    protagonist_model_key_2 = protagonist_model_key;
    value_13 = 0;
    value_14 = 0x3DB5F65A9D26590DLL;
    call_native_guarded(NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH, &protagonist_model_key_2, 2u, &vector_1);
    if (LOW32(vector_1.m256_f32[0]))
        *(float *)&value_14 = vector_1.m256_f32[0];
    value_3 = 0;
    *(uint64 *)vector_1.m256_f32 = 0;
    call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_1);
    result = *(uint64 *)vector_1.m256_f32;
    if (LOW16(vector_1.m256_f32[0]) != 0xFFFF) {
        amount_1 = vector_1.m256_f32[0];
        value_4 = 0;
        protagonist_model_key_3 = protagonist_model_key;
        value_15 = LOW32(vector_1.m256_f32[0]);
        while (value_4 != 2) {
            value_5 = *((uint32 *)&value_14 + value_4);
            *(uint64 *)vector_1.m256_f32 = 0;
            protagonist_model_key_2 = protagonist_model_key;
            value_13 = value_5;
            call_native_guarded(NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT, &protagonist_model_key_2, 2u, &vector_1);
            if ((LOW16(vector_1.m256_f32[0]) & 0xFFC0u) <= 0xBF) {
                value_16 = value_4;
                value_6 = *(uint64 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065C0LL);
                value_7 = *(uint32 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065BCLL);
                value_8 = 1;
                for (i = 0; value_6 && (uint32)value_7 <= 0xFF && i < value_7; ++i) {
                    protagonist_model_key_2 = value_15;
                    value_13 = *(uint32 *)(value_6 + 4LL * (value_8 - 1)) | ((uint64) * (uint32 *)(value_6 + 4LL * value_8) << 32);
                    call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &protagonist_model_key_2, 2u, &vector_1);
                    value_8 += 2;
                    value_3 += LOW8(vector_1.m256_f32[0]) & 1;
                }
                protagonist_model_key = protagonist_model_key_3;
                value_4 = value_16;
            }
            ++value_4;
        }
        if ((uint8)game_6048470(LOW32(amount_1), 6, 0.0)) {
            redress_item_id = LOW32(amount_1);
            redress_item_record = *(uint128 *)((LOW16(amount_1) << 7) + 0xB506570LL);
            redress_ped_handle = *pointer_1;
            redress_wait_frames = 0;
            is_redress_pending = 1;
            return write_log_line("wdbg REDRESS from the records: %d items", value_3);
        } else {
            protagonist_model_key_2 = value_15;
            call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &protagonist_model_key_2, 1u, &vector_1);
            return write_log_line("wdbg REDRESS request FAILED", &protagonist_model_key_2, value_9, value_10, value_11, value_12, 0, 0,
                                  (uint128)0LL, 0, 0, (uint128)0LL, 0, 0, (uint128)0LL);
        }
    }
    return result;
}

// Looks up a ped's appearance request for a body item and returns its record.
int64 find_ped_appearance_record(uint32 swapped_model_name, uint32 arg_1) {
    int64 result;
    Vec256 vector_1;
    uint64 buffer_1[4];

    buffer_1[0] = *((uint32 *)&data_2440e0 + swapped_model_name);
    buffer_1[1] = arg_1;
    vector_1 = outfits_block_244b80;
    call_native_guarded(NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT, buffer_1, 2u, &vector_1);
    if (LOW16(vector_1.m256_f32[0]) > 0xBFuLL ||
        HIGH16(vector_1.m256_f32[0]) != *(uint16 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065E8LL))
        return 0;
    result = 0;
    if (*(uint8 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065EALL))
        return (LOW16(vector_1.m256_f32[0]) << 7) + 189818224LL;
    return result;
}

// Checks that clothes of another ped can be worn and starts copying them.
int64 start_copy_outfit_from_ped(int64 arg_1) {
    char *text;
    uint8 *text_2;
    char *text_3;
    uint8 *text_4;
    uint8 buffer_1[12];
    int128 model_hash[2];

    if (DWORD1(outfits_block_2d1528) || (uint32)outfit_change_busy_state || (uint32)model_change_stage || pending_character_swap_steps ||
        soft_swap_stage || soft_swap_reload_stage || soft_swap_wait_stage || outfit_apply_stage || (uint32)outfit_request_countdown ||
        outfit_file_request || menu_command_code || AT(uint32, outfit_change_queue, 1028) < AT(uint32, outfit_change_queue, 1024) ||
        !(uint32)get_player_position(model_hash, buffer_1) || (uint32)take_button_press(16)) {
        text = "Outfit unavailable right now";
    LABEL_9:
        text_2 = translate_text(text);
        set_game_text_translated(text_2);
        text_3 = text;
    LABEL_10:
        text_4 = translate_text(text_3);
        show_refusal_message(text_4);
        return 0;
    }
    if (!(uint32)merge_compatible_clothes(arg_1, model_hash)) {
        text = "No compatible clothes";
        goto LABEL_9;
    }
    int_2e2b68 = count_already_worn_items();
    if (int_2e2b68 == AT(uint32, ready_outfit_data, 2040)) {
        text = "You already wear these clothes";
        goto LABEL_9;
    }
    save_default_player_outfit();
    if (!(uint32)save_player_outfit_slot(0x1Eu) || !(uint32)apply_outfit_to_ped(model_hash, -7)) {
        text_3 = "The outfit copy failed";
        goto LABEL_10;
    }
    HIGH32(outfit_request_countdown) = -7;
    return 1;
}

// Collects the target ped or all listed peds and dresses them in a look.
int64 start_dressing_peds(uint64 arg_1) {
    int64 result, value_1;
    int i;
    uint64 *bodyguard_slot;
    uint8 *text;
    uint8 buffer_1[12];
    int128 buffer_2[3];

    if ((uint32)dress_queue_position)
        finish_dressing_peds(0);
    peds_to_dress[0] = arg_1;
    int_2e1490 = menu_frame_counter;
    dress_queue_progress = 0;
    dress_queue_position = (int128)AS(long, v_pslldq((Vec128)(uint32)int_2e2b6c, 12));
    result = (uint32)dress_target_mode;
    if (dress_target_mode == 2 && !dress_bodyguard_number) {
        for (i = 0; i != 50; ++i) {
            bodyguard_slot = (uint64 *)get_bodyguard_slot(i);
            result = get_entity_from_handle(bodyguard_slot);
            if (result) {
                peds_to_dress[2 * (int)dress_queue_position + 1] = *(uint64 *)get_bodyguard_slot(i);
                result = *(uint64 *)(get_bodyguard_slot(i) + 8);
                value_1 = 2LL * (int)dress_queue_position;
                LOW32(dress_queue_position) = dress_queue_position + 1;
                peds_to_dress[value_1 + 2] = result;
            }
        }
    } else if (dress_target_mode) {
        result = get_outfit_target_ped((int64 *)buffer_2, buffer_1);
        if ((uint32)result) {
            outfits_block_2e1158 = buffer_2[0];
            LOW32(dress_queue_position) = 1;
            goto LABEL_14;
        }
    }
    if (!(uint32)dress_queue_position) {
    LABEL_16:
        peds_to_dress[0] = 0;
        text = translate_text("No ped to dress");
        return finish_dressing_peds(text);
    }
LABEL_14:
    if (arg_1) {
        if ((uint32)is_model_allowed(HIGH32(arg_1)))
            goto LABEL_16;
        result = request_model_asset(arg_1, 1);
        if (!(uint32)result)
            goto LABEL_16;
    }
    return result;
}

// Builds the list of another ped's clothes that fit the target's build.
int64 merge_compatible_clothes(int64 text, int64 text_2) {
    int64 entity, entity_2, value_1, value_2, value_3, current_ready_outfit_data, value_4, value_6, value_7, value_8, value_10;
    uint64 ped_model_key, ped_model_key_2;
    int worn_items, value_9, value_11;
    uint32 value_5, item_category_hash;

    entity = get_entity_from_handle((uint64 *)text);
    entity_2 = get_entity_from_handle((uint64 *)text_2);
    LOW32(value_1) = 0;
    if (entity != 0 && entity_2 != 0 && entity != entity_2) {
        if ((uint32)is_ped_safe_to_use(entity)) {
            if ((uint32)is_ped_safe_to_use(entity_2)) {
                value_2 = AT(uint64, entity, 32);
                value_3 = AT(uint64, entity_2, 32);
                if ((uint32)is_valid_pointer(value_2)) {
                    if ((uint32)is_valid_pointer(value_3)) {
                        if (AT(uint32, value_2, 612) == -156825994 && AT(uint32, value_3, 612) == -156825994) {
                            ped_model_key = get_ped_model_key((uint64 *)text);
                            if (!(uint32)is_model_allowed(ped_model_key)) {
                                ped_model_key_2 = get_ped_model_key((uint64 *)text_2);
                                if (!(uint32)is_model_allowed(ped_model_key_2)) {
                                    current_ready_outfit_data = ready_outfit_data;
                                    value_11 = (AT(uint8, value_3, 660) & 4) == 0;
                                    AT(uint64, current_ready_outfit_data, 2056) = get_ped_model_key((uint64 *)text_2);
                                    AT(uint32, current_ready_outfit_data, 2048) = 0;
                                    AT(uint64, current_ready_outfit_data, 2040) = 0;
                                    worn_items = read_worn_items(text, worn_item_buffer);
                                    value_4 = 0;
                                    value_10 = 16LL * (worn_items & (uint32) ~(worn_items >> 31));
                                    while (value_10 != value_4 && AT(int, current_ready_outfit_data, 2040) < 255) {
                                        value_5 = AT(uint32, worn_item_buffer, value_4);
                                        if (value_5) {
                                            item_category_hash = *(uint32 *)(worn_item_buffer + value_4 + 8);
                                            if ((uint32)get_item_slot_category(item_category_hash)) {
                                                value_6 = game_82DEB0(GAME_E95FB08, value_5);
                                                if (value_6) {
                                                    value_7 = value_6;
                                                    if (AT(uint32, value_6, 24) == item_category_hash &&
                                                        ((*(uint8 *)(find_item_info_record(item_category_hash) + 19) & 4) != 0 ||
                                                         (uint32)classify_item_tags(value_7) == value_11)) {
                                                        *(uint32 *)(current_ready_outfit_data +
                                                                    8LL * AT(int, current_ready_outfit_data, 2040)) = value_5;
                                                        value_8 = AT(int, current_ready_outfit_data, 2040);
                                                        value_9 = *(uint32 *)(worn_item_buffer + value_4 + 4);
                                                        AT(uint32, current_ready_outfit_data, 2040) = value_8 + 1;
                                                        *(uint32 *)(current_ready_outfit_data + 8 * value_8 + 4) = value_9;
                                                    }
                                                }
                                            }
                                        }
                                        value_4 += 16;
                                    }
                                    if (AT(uint64, current_ready_outfit_data, 2056))
                                        return AT(uint32, current_ready_outfit_data, 2040) != 0;
                                    else
                                        LOW32(value_1) = 0;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return (uint32)value_1;
}

// Logs and reports how many peds got the look.
int64 finish_dressing_peds(void *pointer_1) {
    int64 current_peds_to_dress, result;
    int current_peds_to_dress_2;
    const char *text;
    char *text_2;
    uint8 *text_3;

    current_peds_to_dress = peds_to_dress;
    if (peds_to_dress) {
        if (DWORD2(dress_queue_position)) {
            hold_outfit_assets(1u, &peds_to_dress, 1, 1);
            current_peds_to_dress = peds_to_dress;
        }
        request_model_asset(current_peds_to_dress, 0);
        current_peds_to_dress_2 = peds_to_dress;
    } else {
        current_peds_to_dress_2 = 0;
    }
    result = write_log_line("po look %x: %d of %d dressed, %d of the other sex, %d of another build", current_peds_to_dress_2,
                            DWORD2(dress_queue_position), (uint32)dress_queue_position, dress_queue_progress, HIGH32(dress_queue_progress));
    if (!DWORD2(dress_queue_position))
        goto LABEL_14;
    if (!dress_queue_progress)
        goto LABEL_13;
    text = "Only the women were dressed";
    text_2 = "It did not fit everybody";
    if (HIGH32(dress_queue_position) == 77)
        text = "Only the men were dressed";
    if (!HIGH32(dress_queue_progress))
        text_2 = (char *)text;
    text_3 = translate_text(text_2);
    result = set_game_text_translated(text_3);
    if (DWORD2(dress_queue_position)) {
    LABEL_13:
        result = play_ui_sound(3);
    } else {
    LABEL_14:
        if (pointer_1) {
            set_game_text_translated(pointer_1);
            result = show_refusal_message(pointer_1);
        }
    }
    LOW32(dress_queue_position) = 0;
    peds_to_dress[0] = 0;
    return result;
}

// Returns the record of an appearance request handle after validating it.
int64 get_appearance_request_record(uint32 arg_1) {
    int64 result;

    if ((uint32)(uint16)arg_1 >= (*(uint64 *)GAME_B50656C))
        return 0;
    result = 0;
    if (HIGH16(arg_1) == *(uint16 *)(((uint16)arg_1 << 7) + 0xB5065E8LL))
        return ((uint16)arg_1 << 7) + 189818224LL;
    return result;
}

// ============================================================================
//  Removing And Conflicts
// ============================================================================

// Takes apart a kit item and puts back its single pieces.
uint32 *remove_outfit_kit(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int worn_items, append_item_to_list_2;
    uint32 value_1;
    int64 i, value_2, value_3, value_4, value_5, current_worn_item_buffer, value_6, value_7, text, value_8, value_9, value_10, value_11,
        value_12;
    uint32 *result;
    uint64 buffer_1[4];

    worn_items = read_worn_items(arg_1, worn_item_buffer);
    result = (uint32 *)worn_item_buffer;
    value_1 = 0;
    for (i = 0; i < worn_items && !value_1; ++i) {
        value_1 = 0;
        if (*result == arg_3)
            value_1 = result[3];
        result += 4;
    }
    if (value_1) {
        result = (uint32 *)does_list_contain_item(((uint16)arg_2 << 7) + 189818224LL, arg_3);
        if (!(uint32)result) {
            result = (uint32 *)does_list_contain_item(((uint16)arg_2 << 7) + 189818224LL, value_1);
            if ((uint32)result) {
                value_12 = ((uint16)arg_2 << 7) + 189818224LL;
                text = arg_2;
                memset(buffer_1, 0, sizeof(buffer_1));
                value_9 = value_1;
                value_8 = value_1;
                result = (uint32 *)call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &text, 2u, buffer_1);
                if ((buffer_1[0] & 1) != 0) {
                    value_2 = value_12;
                    value_11 = 0;
                    value_3 = worn_items & (uint32) ~(worn_items >> 31);
                    value_4 = 0;
                    value_5 = 16 * value_3;
                    value_10 = value_5;
                    while (value_5 != value_4) {
                        current_worn_item_buffer = worn_item_buffer;
                        if (*(uint32 *)(worn_item_buffer + value_4 + 12) == value_1) {
                            value_6 = AT(uint32, worn_item_buffer, value_4);
                            if ((uint32)does_list_contain_item(value_2, AT(uint32, worn_item_buffer, value_4))) {
                                value_2 = value_12;
                                value_5 = value_10;
                            } else {
                                value_7 = *(uint32 *)(current_worn_item_buffer + value_4 + 4);
                                buffer_1[0] = 0;
                                value_8 = value_6 | (value_7 << 32);
                                call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &text, 2u, buffer_1);
                                value_2 = value_12;
                                value_5 = value_10;
                                if ((buffer_1[0] & 1) == 0) {
                                    append_item_to_list_2 = append_item_to_list(value_12, AT(uint32, worn_item_buffer, value_4),
                                                                                *(uint32 *)(worn_item_buffer + value_4 + 4));
                                    value_2 = value_12;
                                    if (!append_item_to_list_2)
                                        return (uint32 *)write_log_line("outfit unkit: kit %x -> %d items (for %x)", value_9, value_11,
                                                                        arg_3);
                                }
                                value_11 = (uint32)(value_11 + 1);
                            }
                        }
                        value_4 += 16;
                    }
                    return (uint32 *)write_log_line("outfit unkit: kit %x -> %d items (for %x)", value_9, value_11, arg_3);
                }
            }
        }
    }
    return result;
}

// Removes kits that collide with the items being put on.
int64 remove_conflicting_kits(int64 arg_1, int arg_2) {
    int64 current_ready_outfit_data, value_1, current_worn_item_buffer, value_3, value_4, value_5, value_8, value_10, value_11, value_14,
        current_captured_outfit_header, value_15, value_17;
    int worn_items, value_2, item_slot_category, value_6, value_7, value_9, value_12, value_16, value_18;
    uint32 item_category_hash, item_category_hash_2;
    char item_slot_category_2;
    int value_13;
    uint64 buffer_1[5];

    value_16 = arg_2;
    current_ready_outfit_data = ready_outfit_data;
    value_17 = arg_1;
    worn_items = read_worn_items(arg_1, worn_item_buffer);
    value_1 = 0;
    value_14 = worn_items & (uint32) ~(worn_items >> 31);
    while (16 * value_14 != value_1) {
        current_worn_item_buffer = worn_item_buffer;
        value_2 = *(uint32 *)(worn_item_buffer + value_1 + 12);
        if (value_2 && (uint32)get_item_slot_category(*(uint32 *)(worn_item_buffer + value_1 + 8))) {
            if ((uint32)does_list_contain_item(ped_appearance_data, value_2))
                remove_outfit_kit(value_17, captured_outfit_header, AT(uint32, current_worn_item_buffer, value_1));
        }
        value_1 += 16;
    }
    value_3 = 0;
    value_17 = 0;
    value_18 = 0;
    current_captured_outfit_header = (uint32)captured_outfit_header;
    value_15 = 0;
    memset(buffer_1, 0, 32);
    while (value_3 < AT(int, current_ready_outfit_data, 2040)) {
        value_4 = *(uint32 *)(current_ready_outfit_data + 8 * value_3);
        item_category_hash = get_item_category_hash(*(uint32 *)(current_ready_outfit_data + 8 * value_3));
        item_slot_category = get_item_slot_category(item_category_hash);
        if (item_slot_category) {
            item_slot_category_2 = item_slot_category;
            value_17 |= (uint32)(1 << item_slot_category);
            value_5 = *(uint32 *)(current_ready_outfit_data + 8 * value_3 + 4);
            buffer_1[0] = 0;
            value_15 = value_4 | (value_5 << 32);
            call_native_guarded(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header, 2u, buffer_1);
            if ((buffer_1[0] & 1) != 0) {
                value_6 = (1 << item_slot_category_2) | value_18;
                if (AT(uint32, current_ready_outfit_data, 2044) &&
                    (item_category_hash == -1870114129 || item_category_hash == -1400722069 || item_category_hash == -530089825 ||
                     item_category_hash == 1500363448 || item_category_hash == 530786418))
                    value_6 |= 0x10u;
                value_18 = value_6;
            } else {
                if (AT(uint32, current_ready_outfit_data, 2044))
                    return 0;
                *(uint32 *)(current_ready_outfit_data + 8 * value_3) = 0;
            }
        }
        ++value_3;
    }
    if (!value_18)
        return 0;
    value_7 = ~(uint8)value_17 & 0x44;
    if ((value_18 & 0x18) == 0)
        value_7 = value_18 & 0x18;
    if (!value_16)
        value_7 = 0;
    value_8 = 0;
    value_9 = value_18 | value_7;
    while (value_8 != value_14) {
        item_category_hash_2 = *(uint32 *)(worn_item_buffer + 16 * value_8 + 8);
        value_10 = *(uint32 *)(worn_item_buffer + 16 * value_8);
        if (_bittest(&value_9, get_item_slot_category(item_category_hash_2)) && !(uint32)get_category_layer_value(item_category_hash_2) &&
            (!value_16 || (*(uint8 *)(find_item_info_record(item_category_hash_2) + 19) & 2) == 0)) {
            value_11 = 0;
            value_12 = 0;
            while ((AT(uint32, current_ready_outfit_data, 2040) & ~(AT(int, current_ready_outfit_data, 2040) >> 31)) != value_11) {
                value_13 = *(uint32 *)(current_ready_outfit_data + 8 * value_11++) == value_10;
                value_12 |= value_13;
            }
            if (!value_12) {
                value_15 = value_10;
                call_native_guarded(NATIVE_REMOVE_OUTFIT_COLLECTION_ITEM, &current_captured_outfit_header, 2u, buffer_1);
            }
        }
        ++value_8;
    }
    return 1;
}

// Probably: rechecks the worn kits when the ped's appearance changes.
int64 check_worn_outfit_kits(void) {
    int64 entity, value_1, entity_2, value_2, value_3, ready_outfit_list, ready_outfit_list_2, value_9, value_10, i, text;
    uint32 value_4, value_11;
    char is_valid;
    uint64 value_5, value_7;
    bool value_6;
    uint8 value_8;
    int has_items_without_slot_2, value_12, worn_items;
    float amount_1;
    Vec256 vector_1;
    int128 model_hash;
    uint32 *pointer_1;
    char buffer_1[12];

    if ((uint32)get_player_position(&model_hash, buffer_1) && (entity = get_entity_from_handle(&model_hash)) != 0) {
        value_1 = AT(uint64, entity, 32);
        entity_2 = entity;
    } else {
        entity_2 = 0;
        value_1 = 0;
    }
    if (!DWORD1(outfits_block_2d1528) && (uint32)is_valid_pointer(value_1) && (uint32)read_ped_head_values(entity_2, &text) &&
        text != outfits_long_2e1100) {
        value_3 = AT(uint32, value_1, 104);
        outfits_long_2e1100 = text;
        if (HIGH32(text) == (uint32)value_3)
            goto LABEL_32;
        if ((int)get_protagonist_index(value_1) >= 0)
            goto LABEL_32;
        value_4 = 0;
        if (AT(uint32, value_1, 612) != -156825994)
            goto LABEL_32;
        value_11 = 0;
        value_12 = 32;
        memset(&vector_1, 0, sizeof(vector_1));
        select_outfit_base_slot(&model_hash);
        worn_items = read_worn_items(&model_hash, worn_item_buffer);
        if (LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[2])) {
            if (*(uint64 *)outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32 == value_3) {
                ready_outfit_list = get_ready_outfit_list((uint32)value_3, &value_11);
                value_4 = value_11;
                ready_outfit_list_2 = ready_outfit_list;
                goto LABEL_19;
            }
            value_4 = 0;
        }
        ready_outfit_list_2 = 0;
    LABEL_19:
        is_valid = is_valid_pointer(ready_outfit_list_2);
        value_5 = value_4;
        value_6 = value_4 < 0x141;
        pointer_1 = (uint32 *)(ready_outfit_list_2 + 4);
        value_7 = 0;
        value_8 = is_valid & value_6;
        has_items_without_slot_2 = 0;
        while (((value_7 < value_5) & value_8) != 0) {
            if (*(pointer_1 - 1) == LOW32(outfit_base_slots[3 * (uint32)active_outfit_base_slot].m256_f32[4]))
                has_items_without_slot_2 = has_items_without_slot(*pointer_1, (uint32)worn_items, &vector_1, 0, &value_12);
            ++value_7;
            pointer_1 += 8;
        }
        if (has_items_without_slot_2) {
        LABEL_25:
            value_2 = value_3 << 32;
        LABEL_33:
            outfits_long_2e1108 = value_2;
            return value_2;
        }
        value_9 = worn_items & (uint32) ~(worn_items >> 31);
        value_10 = 8;
        for (i = 0; value_9 != i; ++i) {
            amount_1 = vector_1.m256_f32[(uint32)i >> 5];
            if (!_bittest((const int *)&amount_1, i) && (uint32)get_category_layer_value(AT(uint32, worn_item_buffer, value_10)) &&
                !(uint32)get_item_slot_category(AT(uint32, worn_item_buffer, value_10))) {
                goto LABEL_25;
            }
            value_10 += 16;
        }
    LABEL_32:
        value_2 = 0;
        goto LABEL_33;
    }
    return outfits_long_2e1108;
}

// Searches an item's children for one with no wear category.
int64 has_items_without_slot(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, uint32 *pointer_1) {
    uint32 value_1, value_2, item_category_hash, value_6, value_8;
    int64 value_3;
    int value_4, value_7;
    int value_5;
    uint32 *item_definition;
    uint32 *pointer_2;
    uint32 *item_definition_2;
    uint32 *pointer_3;

    value_1 = 0;
    if (arg_4 <= 4 && *pointer_1 && (--*pointer_1, (item_definition = find_item_definition(arg_1)) != 0)) {
        pointer_2 = (uint32 *)*((uint64 *)item_definition + 8);
        item_definition_2 = item_definition;
    } else {
        item_definition_2 = 0;
        pointer_2 = 0;
    }
    if ((uint32)is_valid_pointer((uint64)pointer_2 & 0xFFFFFFFFFFFFFFFBLL))
        value_1 = item_definition_2[15];
    value_7 = arg_4 + 1;
    value_2 = 0;
    value_8 = 0;
    value_6 = value_1;
    while (value_1 <= 0xFF && value_2 < value_1) {
        item_category_hash = get_item_category_hash(*pointer_2);
        value_3 = 0;
        value_4 = 0;
        pointer_3 = (uint32 *)(worn_item_buffer + 8);
        while (((uint32)arg_2 & ~((int)arg_2 >> 31)) != value_3) {
            if (*(pointer_3 - 2) == *pointer_2) {
                *(uint32 *)(arg_3 + 4LL * ((uint32)value_3 >> 5)) |= 1 << value_3;
                goto LABEL_21;
            }
            value_5 = *pointer_3 == item_category_hash;
            ++value_3;
            pointer_3 += 4;
            value_4 |= value_5;
        }
        if (!item_category_hash && !does_clothing_item_exist(*pointer_2)) {
            value_8 |= has_items_without_slot(*pointer_2, (uint32)arg_2, arg_3, value_7, pointer_1);
            goto LABEL_21;
        }
        if (value_4) {
        LABEL_21:
            value_1 = value_6;
            goto LABEL_22;
        }
        value_1 = value_6;
        if ((uint32)get_category_layer_value(item_category_hash))
            value_8 |= (uint32)get_item_slot_category(item_category_hash) == 0;
    LABEL_22:
        ++value_2;
        pointer_2 += 2;
    }
    return value_8;
}

// Checks recursively that all needed parts of an item are held.
int64 are_required_items_present(int arg_1, uint32 arg_2, uint32 *pointer_1) {
    int64 value_1, value_2, current_ready_outfit_data, i, value_5, value_6;
    uint32 value_3, value_4, item_category_hash;
    int value_7;
    uint32 *item_definition;
    uint32 *pointer_2;

    LOW32(value_1) = 0;
    if (arg_2 <= 4) {
        if (*pointer_1) {
            --*pointer_1;
            item_definition = find_item_definition(arg_1);
            if (item_definition) {
                value_2 = *((uint64 *)item_definition + 8);
                value_3 = item_definition[15];
                if ((uint32)is_valid_pointer(value_2 & 0xFFFFFFFFFFFFFFFBLL) != 0 && value_3 - 256 >= 0xFFFFFF01) {
                    pointer_2 = pointer_1;
                    current_ready_outfit_data = ready_outfit_data;
                    value_4 = value_3;
                    for (i = 0; value_4 != (uint32)i; ++i) {
                        item_category_hash = get_item_category_hash(*(uint32 *)(value_2 + 8 * i));
                        if ((uint32)get_item_slot_category(item_category_hash)) {
                            value_5 = AT(int, current_ready_outfit_data, 2040);
                            if (value_5 > 254)
                                break;
                            *(uint32 *)(current_ready_outfit_data + 8 * value_5) = *(uint32 *)(value_2 + 8 * i);
                            value_6 = AT(int, current_ready_outfit_data, 2040);
                            value_7 = *(uint32 *)(value_2 + 8 * i + 4);
                            AT(uint32, current_ready_outfit_data, 2040) = value_6 + 1;
                            *(uint32 *)(current_ready_outfit_data + 8 * value_6 + 4) = value_7;
                        } else if (!item_category_hash && !does_clothing_item_exist(*(uint32 *)(value_2 + 8 * i)) &&
                                   !(uint32)are_required_items_present(*(uint32 *)(value_2 + 8 * i), arg_2 + 1, pointer_2)) {
                            if (!missing_required_item) {
                                missing_required_item = *(uint32 *)(value_2 + 8 * i);
                                outfits_int_2e1114 = arg_1;
                            }
                            if (are_required_items_checked != 1)
                                break;
                        }
                    }
                    return (uint32)i >= value_4;
                }
            }
        }
    }
    return (uint32)value_1;
}

// Takes off items that do not fit the new model group.
int64 remove_incompatible_items(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 result, value_1, value_2;
    uint32 value_3;
    char *model_group_record;

    model_group_record = find_model_group_record(arg_3);
    result = read_worn_items(arg_1, worn_item_buffer);
    value_1 = 0;
    value_2 = 16LL * ((uint32)result & ~((int)result >> 31));
    while (value_2 != value_1) {
        result = worn_item_buffer;
        if (!*(uint32 *)(worn_item_buffer + value_1 + 12))
            goto LABEL_9;
        value_3 = arg_3;
        if (AT(uint32, worn_item_buffer, value_1) == arg_3)
            goto LABEL_8;
        if (model_group_record) {
            result = is_category_allowed_for_model(*(uint32 *)(worn_item_buffer + value_1 + 8), arg_3);
            if ((uint32)result) {
                value_3 = AT(uint32, worn_item_buffer, value_1);
            LABEL_8:
                result = (int64)remove_outfit_kit(arg_1, arg_2, value_3);
            }
        }
    LABEL_9:
        value_1 += 16;
    }
    return result;
}

// ============================================================================
//  Item Lookup
// ============================================================================

// Looks up a hash in a game item table and returns its value address.
int64 find_item_table_value(uint64 arg_1) {
    uint64 value_1;
    int64 value_2, value_3, result, i, value_4;

    if (!(*(uint64 *)GAME_E961804))
        return 0;
    value_1 = 88 * (arg_1 % (*(uint64 *)GAME_E961804));
    value_2 = AT(uint64, value_1, GAME_E961810);
    value_3 = AT(uint64, value_1, GAME_E961820);
    result = 0;
    if (value_2 != 0 && value_3 != 0) {
        result = 0;
        for (i = 0; 4LL * *(uint32 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E96180C) != i; i += 4) {
            value_4 = i + 4;
            if (*(uint64 *)(value_2 + 2 * i) == arg_1)
                return value_3 + value_4 - 4;
        }
    }
    return result;
}

// Returns an object from a game table if its slot is in use.
int64 get_table_object_by_index(int item_table_index, int arg_1) {
    uint32 value_1;
    int64 game_global_pointer, game_global_pointer_2, value_3, result;
    int value_2, is_valid;

    value_1 = item_table_index & 0x3FFFFF;
    game_global_pointer = read_game_global_pointer(GAME_EB58078);
    game_global_pointer_2 = read_game_global_pointer(GAME_EB58058);
    if ((item_table_index & 0x3FFFFF) == 0x3FFFFF || game_global_pointer_2 == 0)
        return 0;
    if (arg_1) {
        if (!game_global_pointer)
            return 0;
        value_2 = *(uint8 *)(game_global_pointer + (value_1 >> 3));
        if (!_bittest(&value_2, item_table_index & 7))
            return 0;
    }
    value_3 = *(uint64 *)(game_global_pointer_2 + value_1 * (uint64)(*(uint64 *)GAME_EB58060));
    is_valid = is_valid_pointer(value_3);
    result = 0;
    if (is_valid)
        return value_3;
    return result;
}

// Returns the hash of the ped's worn item of one category.
int64 get_ped_head_item(int64 entity) {
    int value_1;
    int64 value_2, value_3, value_6, value_7, value_8;
    uint32 value_4, value_5, i;
    uint32 *pointer_1;

    value_1 = 0;
    value_2 = 360;
    if (entity) {
        value_3 = game_985520(AT(uint32, entity, 156));
        value_4 = 0;
        if (value_3) {
            value_4 = AT(uint32, value_3, 352);
            value_5 = 0;
            if (value_4 > 0xFF)
                return value_5;
            value_2 = value_3 + 360;
        }
    } else {
        value_4 = 0;
    }
    for (i = 0;; ++i) {
        value_5 = 0;
        if (value_4 == i)
            break;
        value_6 = *(uint64 *)(value_2 + 8 * (i / 3));
        if (value_6) {
            value_7 = value_1 - 120 * (i / 3);
            value_8 = AT(uint64, value_6, value_7);
            pointer_1 = *(uint32 **)(value_6 + value_7 + 8);
            if (value_8 != 0 && pointer_1 != 0 && AT(uint32, value_8, 84) == 931844364)
                return *pointer_1;
        }
        value_1 += 40;
    }
    return value_5;
}

// Walks a ped's worn items and compares them with stored lists.
int64 compare_worn_items(int64 entity, int64 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, uint32 *pointer_1) {
    int64 value_1, value_2, value_6, value_8, j, i;
    uint32 value_3, value_4, value_5, value_12;
    int value_7, value_9, value_10;
    int value_11;
    uint32 *pointer_2;
    int *pointer_3;
    int *pointer_4;

    value_1 = game_985520(AT(uint32, entity, 156));
    value_2 = value_1;
    value_3 = 0;
    value_4 = 0;
    *pointer_3 = -2128831035;
    if (value_1)
        value_4 = AT(uint32, value_1, 352);
    value_5 = 4096;
    if (arg_2 >= 0x1000)
        arg_2 = 4096;
    if (arg_4 < 0x1000)
        value_5 = arg_4;
    value_6 = 32 * arg_2;
    value_7 = 32 * value_5;
    value_12 = 0;
    while (value_4 <= 0xFF && value_3 < value_4) {
        value_8 = *(uint64 *)(value_2 + 8 * (value_3 / 3) + 360);
        if (value_8) {
            pointer_2 = *(uint32 **)(value_8 + 40LL * (value_3 % 3) + 8);
            if (pointer_2) {
                value_9 = pointer_2[4];
                value_10 = 16777619 * (*pointer_3 ^ *pointer_2);
                *pointer_3 = value_10;
                *pointer_3 = 16777619 * (pointer_2[1] ^ value_10);
                if (arg_1 && value_9 && value_9 != 1121846900) {
                    for (i = 0; value_6 != i && !*pointer_4; i += 32) {
                        value_11 = *(uint32 *)(arg_1 + i + 4) == value_9;
                        *pointer_4 = value_11;
                    }
                }
                ++value_12;
                if (arg_3 && value_9) {
                    for (j = 0; value_7 != j; j += 32) {
                        if (*(uint32 *)(arg_3 + j + 4) == value_9)
                            *pointer_1 = AT(uint32, arg_3, j);
                    }
                }
            }
        }
        ++value_3;
    }
    return value_12;
}

// Looks up a model in the game's outfit hash table.
int64 find_model_outfit_entry(uint32 arg_1) {
    uint32 value_1, value_5;
    int64 game_global_pointer, value_3, result, value_6;
    int value_2, value_4, value_7;

    value_1 = arg_1;
    game_global_pointer = read_game_global_pointer(GAME_B50C730);
    if (game_global_pointer) {
        value_2 = *(uint32 *)game_global_pointer;
        value_3 = AT(uint64, game_global_pointer, 8);
    } else {
        value_2 = 0;
        value_3 = 0;
    }
    value_4 = value_2 - 1;
    if (value_2 == 0 || arg_1 == 0 || value_3 == 0)
        return 0;
    result = 0;
    while (value_2-- != 0) {
        value_5 = value_4 & arg_1;
        value_6 = 24LL * value_5;
        value_7 = AT(uint32, value_3, value_6);
        if (!value_7)
            break;
        if (value_7 == value_1)
            return value_6 + value_3;
        arg_1 = value_5 + 1;
    }
    return result;
}

// Tells whether a handle differs from the player's ped.
int64 is_not_player_ped(uint64 *pointer_1) {
    int player_position;
    int64 result;
    int128 model_hash;
    uint8 buffer_1[12];

    player_position = get_player_position(&model_hash, buffer_1);
    result = 1;
    if (player_position) {
        if ((uint64)model_hash == *pointer_1)
            return *((uint64 *)&model_hash + 1) != pointer_1[1];
    }
    return result;
}

// Checks that the game knows an item hash.
int64 does_clothing_item_exist(uint32 arg_1) {
    return game_82DEB0(GAME_E95FB08, arg_1) != 0;
}

// Copies the list of items a ped wears.
int64 read_worn_items(int64 arg_1, int64 arg_2) {
    int64 entity, value_2, value_4, value_7, value_8, value_9, value_10, value_12;
    int value_1, value_6, value_11;
    uint32 value_3, value_5;
    uint32 *pointer_1;

    entity = get_entity_from_handle((uint64 *)arg_1);
    value_1 = 0;
    if (entity && (value_2 = game_985520(AT(uint32, entity, 156))) != 0) {
        value_3 = AT(uint32, value_2, 352);
        value_4 = value_2;
    } else {
        value_4 = 0;
        value_3 = 0;
    }
    value_5 = 0;
    value_6 = 0;
    while (value_3 <= 0xFF && value_5 < value_3 && value_6 < 256) {
        value_7 = *(uint64 *)(value_4 + 8 * (value_5 / 3) + 360);
        if (value_7) {
            value_8 = value_1 - 120 * (value_5 / 3);
            pointer_1 = *(uint32 **)(value_7 + value_8 + 8);
            if (pointer_1) {
                value_9 = AT(uint64, value_7, value_8);
                value_10 = 16LL * value_6;
                AT(uint32, arg_2, value_10) = *pointer_1;
                *(uint32 *)(arg_2 + value_10 + 4) = pointer_1[1];
                if (value_9)
                    value_11 = AT(uint32, value_9, 84);
                else
                    value_11 = 0;
                value_12 = arg_2 + value_10;
                ++value_6;
                AT(uint32, value_12, 8) = value_11;
                AT(uint32, value_12, 12) = pointer_1[4];
            }
        }
        ++value_5;
        value_1 += 40;
    }
    return (uint32)value_6;
}

// Adds an item pair to a growable list.
int64 append_item_to_list(int64 arg_1, int arg_2, int arg_3) {
    uint32 value_1, value_3;
    int64 value_2, value_4, value_5, i;
    int value_6;

    value_1 = AT(uint32, arg_1, 76);
    value_2 = AT(uint64, arg_1, 80);
    if (value_1 < AT(uint32, arg_1, 72) && value_2 != 0) {
        value_3 = 2 * value_1;
        value_4 = AT(uint64, arg_1, 80);
    LABEL_10:
        *(uint32 *)(value_4 + 4LL * value_3) = arg_2;
        *(uint32 *)(value_4 + 4LL * value_3 + 4) = arg_3;
        AT(uint32, arg_1, 76) = value_1 + 1;
        return 1;
    }
    value_6 = arg_3;
    value_5 = game_9D0100(8LL * (value_1 + 8), 4);
    if (value_5) {
        value_4 = value_5;
        value_3 = 2 * value_1;
        if (value_2) {
            for (i = 0; value_3 != i; ++i)
                *(uint32 *)(value_5 + 4 * i) = *(uint32 *)(value_2 + 4 * i);
            game_7A4CA0(value_2);
        }
        arg_3 = value_6;
        AT(uint64, arg_1, 80) = value_4;
        AT(uint32, arg_1, 72) = value_1 + 8;
        goto LABEL_10;
    }
    return 0;
}

// Tells whether a category is in a fixed list of 39.
int64 is_listed_body_item(int item_category_hash) {
    int64 result, i;

    result = 0;
    if (item_category_hash) {
        for (i = 0; i != 156; i += 4) {
            if (*(uint32 *)((char *)&outfits_data_268390 + i) == item_category_hash)
                return 1;
        }
    }
    return result;
}

// Returns the key under which a ped's outfit is stored.
int64 get_ped_model_key(uint64 *pointer_1) {
    int64 entity, value_1, i, value_3;
    int value_2;

    entity = get_entity_from_handle(pointer_1);
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1)) {
        value_2 = AT(uint32, value_1, 104);
        if (value_2) {
            for (i = -12;; i += 12) {
                value_3 = i + 12;
                if (i == 29892)
                    break;
                if (*(uint32 *)(local_player_slot_table + i + 20) == value_2)
                    return AT(uint64, local_player_slot_table, value_3);
            }
        }
    }
    return get_model_hash_by_handle(pointer_1);
}

// Finds a ped among 128 outfit records.
int64 find_ped_outfit_slot(uint64 *bodyguard_slot) {
    int64 value_1, result;
    uint64 *pointer_1;

    value_1 = 0;
    pointer_1 = (uint64 *)(outfit_base_records + 8);
    result = -1;
    while (value_1 != 128) {
        if (*(pointer_1 - 1) == *bodyguard_slot && *pointer_1 == bodyguard_slot[1])
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 20;
    }
    return result;
}

// Gathers body items from an item and its children.
int64 collect_body_items(int64 arg_1, int arg_2, uint32 *pointer_1) {
    uint32 value_1, value_3;
    int64 value_2, result, i;
    int item_category_hash, current_body_item_count, value_4;
    uint32 *item_definition;
    uint32 *item_definition_2;

    value_1 = 0;
    if (arg_2 <= 4 && *pointer_1 && (--*pointer_1, (item_definition = find_item_definition(arg_1)) != 0)) {
        value_2 = *((uint64 *)item_definition + 8);
        item_definition_2 = item_definition;
    } else {
        item_definition_2 = 0;
        value_2 = 0;
    }
    result = is_valid_pointer(value_2 & 0xFFFFFFFFFFFFFFFBLL);
    if (!(uint32)result || (value_1 = item_definition_2[15], value_1 <= 0xFF)) {
        value_3 = value_1;
        for (i = 0; value_3 != (uint32)i && *pointer_1; ++i) {
            item_category_hash = get_item_category_hash(*(uint32 *)(value_2 + 8 * i));
            result = is_listed_body_item(item_category_hash);
            current_body_item_count = body_item_count;
            if (((uint8)result & (body_item_count < 39)) == 1) {
                result = body_item_count;
                body_item_pairs[2 * body_item_count] = *(uint32 *)(value_2 + 8 * i);
                value_4 = *(uint32 *)(value_2 + 8 * i + 4);
                body_item_count = current_body_item_count + 1;
                body_item_pairs[2 * current_body_item_count + 1] = value_4;
            } else if (!item_category_hash) {
                result = does_clothing_item_exist(*(uint32 *)(value_2 + 8 * i));
                if (!(uint32)result)
                    result = collect_body_items(*(uint32 *)(value_2 + 8 * i), arg_2 + 1, pointer_1);
            }
        }
    }
    return result;
}

// Finds an item's definition in the game's catalogue.
uint32 *find_item_definition(int arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_3, i, value_5;
    uint32 value_2;
    bool is_valid;
    int value_4;
    uint32 *result;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    game_global_pointer = read_game_global_pointer(GAME_E95FB70);
    if (!arg_1)
        return 0;
    game_global_pointer_2 = game_global_pointer;
    if (!(uint32)is_valid_pointer(game_global_pointer))
        return 0;
    value_1 = AT(uint64, game_global_pointer_2, 16);
    value_2 = AT(uint32, game_global_pointer_2, 24);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    value_3 = AT(uint64, game_global_pointer_2, 32);
    is_valid = (uint32)is_valid_pointer(value_3) == 0;
    result = 0;
    if (!is_valid && value_2 < 0x10001) {
        pointer_1 = (uint32 *)(value_3 + 20);
        value_4 = 0;
    LABEL_6:
        if (value_4 != value_2) {
            pointer_2 = pointer_1;
            for (i = 0;; ++i) {
                if (i == 16) {
                    ++value_4;
                    value_3 += 208;
                    pointer_1 += 52;
                    goto LABEL_6;
                }
                if (AT(char, value_3, i) >= 0 && *(pointer_2 - 1) == arg_1) {
                    value_5 = *pointer_2;
                    if ((uint32)value_5 < 16 * value_2)
                        break;
                }
                pointer_2 += 3;
            }
            pointer_3 = (uint32 *)(80 * value_5 + value_1);
            if ((uint32)is_valid_pointer(pointer_3)) {
                result = 0;
                if (*pointer_3 == arg_1)
                    return pointer_3;
                return result;
            }
            return 0;
        }
    }
    return result;
}

// Checks whether an item list holds a hash.
int64 does_list_contain_item(int64 arg_1, int arg_2) {
    int64 value_1, result, value_3, i;
    uint32 value_2;

    value_1 = AT(uint64, arg_1, 80);
    value_2 = AT(uint32, arg_1, 76);
    result = 0;
    if (value_1 != 0 && value_2 < 0x100) {
        value_3 = 2LL * value_2 + 2;
        result = 0;
        for (i = 0; value_3 != i + 2; i += 2) {
            if (*(uint32 *)(value_1 + 4LL * ((uint32)i & 0xFFFFFFFE)) == arg_2)
                return 1;
        }
    }
    return result;
}

// Returns a class from the tags of a clothing item. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 classify_item_tags(int64 arg_1) {
    int64 value_1, item_property, result;
    uint64 value_2, value_3;
    int value_4, value_5;
    int value_6, value_7;
    uint32 value_8;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    item_property = find_item_property(arg_1, 978821372, buffer_1);
    value_2 = 32;
    if (buffer_1[0] < 0x20)
        value_2 = buffer_1[0];
    result = 0;
    value_3 = 0;
    value_4 = 0;
    while (item_property && value_3 < value_2) {
        value_5 = *(uint32 *)(item_property + 4 * value_3);
        value_6 = 1;
        if (value_5 != 472588819) {
            value_6 = 1;
            if (value_5 != 1774163193)
                value_6 = value_5 == -326883633;
        }
        value_7 = 1;
        if (value_5 != 1544281375) {
            value_7 = 1;
            if (value_5 != 1830115867)
                value_7 = value_5 == 1477457102;
        }
        value_4 |= value_6;
        result = value_7 | (uint32)result;
        ++value_3;
    }
    value_8 = 2 - (value_4 == 0 && (uint32)result != 0);
    if ((uint32)result)
        result = value_8;
    if (!value_4)
        return value_8;
    return result;
}

// Looks up a property of an item and its parents.
int64 find_item_property(int64 arg_1, int arg_2, uint32 *pointer_1) {
    uint32 i, j;
    int64 value_1, value_3;
    int value_2;

    for (i = 0; arg_1 && i <= 7; ++i) {
        value_1 = AT(uint64, arg_1, 48);
        for (j = 0; value_1 && j < AT(uint16, arg_1, 56); ++j) {
            if (*(uint32 *)value_1 == arg_2) {
                value_2 = AT(uint32, value_1, 12);
                if (value_2) {
                    *pointer_1 = value_2;
                    return AT(uint64, value_1, 16);
                }
            }
            value_1 += 24;
        }
        value_3 = AT(uint32, arg_1, 4);
        if ((uint32)value_3)
            arg_1 = game_82DEB0(GAME_E95FB08, value_3);
        else
            arg_1 = 0;
    }
    *pointer_1 = 0;
    return 0;
}

// Checks whether a pair list holds an item.
int64 do_pairs_contain_item(int64 arg_1, int arg_2, int arg_3) {
    int64 result, value_1;

    result = 0;
    value_1 = 0;
    while ((arg_2 & ~(arg_2 >> 31)) != value_1) {
        if (*(uint32 *)(arg_1 + 8 * value_1++) == arg_3)
            return 1;
    }
    return result;
}

// Returns the game's clothing container of a ped.
int64 get_ped_wardrobe_container(int arg_1, uint32 arg_2) {
    int64 value_1, result;
    Vec256 vector_1;
    uint64 buffer_1[4];

    value_1 = 120274932;
    if (!arg_1)
        value_1 = 3495461279LL;
    buffer_1[0] = value_1;
    buffer_1[1] = arg_2;
    vector_1 = outfits_block_244b80;
    call_native_guarded(NATIVE_GET_HANDLE_OF_PERSCHAR_OUTFIT, buffer_1, 2u, &vector_1);
    if (LOW16(vector_1.m256_f32[0]) > 0xBFuLL || !*(uint64 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065C0LL))
        return 0;
    result = 0;
    if ((uint32)(*(uint32 *)((LOW16(vector_1.m256_f32[0]) << 7) + 0xB5065BCLL) - 1) < 0xFF)
        return (LOW16(vector_1.m256_f32[0]) << 7) + 189818224LL;
    return result;
}

// Returns the index stored for a hash in an item table.
int64 find_item_table_index(uint64 arg_1) {
    int64 value_1, value_2, result, value_3, value_4, value_5, value_6, value_8;
    int value_7, value_9;
    uint32 value_10;

    if (!(*(uint64 *)GAME_E961804))
        return 0;
    value_1 = *(uint64 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E961810);
    value_2 = *(uint64 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E961820);
    result = 0;
    if (value_1 != 0 && value_2 != 0) {
        value_3 = *(uint32 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E96182C);
        value_4 = *(uint64 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E961830);
        result = 0;
        value_5 = 0;
        while (*(uint32 *)(88 * (arg_1 % (*(uint64 *)GAME_E961804)) + GAME_E96180C) != value_5) {
            value_6 = value_5 + 1;
            if (*(uint64 *)(value_1 + 8 * value_5++) == arg_1) {
                value_7 = *(uint32 *)(value_2 + 4 * value_6 - 4);
                if (value_4) {
                    value_8 = 0;
                    while (value_3 != value_8) {
                        value_9 = *(uint32 *)(value_4 + 4 * value_8++);
                        if (((value_7 ^ value_9) & 0x3FFFFF) == 0)
                            return 0;
                    }
                }
                result = 0;
                value_10 = value_7 & 0x3FFFFF;
                if (value_10 != 0x3FFFFF)
                    return value_10;
                return result;
            }
        }
    }
    return result;
}

// Checks that a list of items fits a model group.
int64 do_outfit_items_match(uint32 *pointer_1, int arg_1, uint32 arg_2, uint32 arg_3) {
    int value_1, value_2, value_4, is_category_allowed_for_model_2, value_10, item_category_hash_3, value_13;
    int64 value_3, i, value_9, value_12;
    int value_5;
    uint32 item_category_hash, value_6, item_category_hash_2, value_7, value_8, value_11;
    uint32 *item_list;

    value_10 = arg_1;
    value_11 = arg_3;
    value_7 = arg_3;
    item_list = get_look_item_list(&value_7, (int *)&value_8);
    item_category_hash_3 = get_item_category_hash(*item_list);
    value_1 = 0;
    value_2 = 0;
    value_9 = arg_2;
    value_12 = value_8;
    value_3 = value_8 & ~((int)value_8 >> 31);
    while (pointer_1 && value_2 < value_10) {
        value_4 = 0;
        for (i = 0; value_3 != i; ++i) {
            value_5 = *pointer_1 == item_list[i];
            value_4 |= value_5;
        }
        item_category_hash = 0;
        if (!value_4) {
            value_6 = *pointer_1;
            value_13 = value_1;
            item_category_hash_2 = get_item_category_hash(value_6);
            value_1 = value_13;
            item_category_hash = item_category_hash_2;
        }
        if (item_category_hash != item_category_hash_3) {
            value_13 = value_1;
            is_category_allowed_for_model_2 = is_category_allowed_for_model(item_category_hash, value_11);
            value_1 = value_13;
            HIGH32(value_12) |= is_category_allowed_for_model_2;
        }
        value_1 += value_4;
        ++value_2;
        pointer_1 += value_9;
    }
    return value_12 == value_1;
}

// Turns a menu row into an index of the model list.
int64 map_row_to_model_index(int arg_1) {
    int64 current_selected_item_category, value_4;
    uint32 value_1, available_model, value_2, value_5;
    int value_3;

    current_selected_item_category = (uint32)selected_item_category;
    value_1 = -1;
    if (arg_1 < 0 || item_index_build_state)
        return value_1;
    if (menu_page_number != 255 || (uint32)selected_item_group >= 0x400 ||
        arg_1 >= (uint32) * (uint16 *)(item_group_sizes + 2LL * (uint32)selected_item_group)) {
        if (menu_page_number == 31 && (uint32)selected_brand_group < 0x400) {
            if (arg_1 >= (uint32) * (uint16 *)(brand_group_sizes + 2LL * (uint32)selected_brand_group))
                return value_1;
            value_2 = *(uint16 *)(sorted_item_indices +
                                  2LL * ((uint32) * (uint16 *)(brand_group_start_offsets + 2LL * (uint32)selected_brand_group) + arg_1));
            goto LABEL_9;
        }
        if (menu_page_number != 23 || arg_1 == 0) {
            if (menu_page_number == 68) {
            LABEL_24:
                if (arg_1 >= category_sorted_counts[selected_item_category])
                    return value_1;
                value_5 = category_sorted_starts[selected_item_category] + arg_1;
                if (value_5 > 0x9FF)
                    return value_1;
                available_model = *(uint16 *)(category_item_order + 2LL * value_5);
                goto LABEL_10;
            }
            if (menu_page_number != 23)
                return value_1;
            value_3 = category_first_values[selected_item_category];
        } else {
            value_3 = category_first_values[selected_item_category];
            if (arg_1 <= value_3) {
                value_4 = arg_1 + category_name_offsets[selected_item_category] - 1;
                if (*(uint16 *)(brand_group_sizes + 2 * value_4) != 1)
                    return value_1;
                value_2 = *(uint16 *)(sorted_item_indices + 2LL * *(uint16 *)(brand_group_start_offsets + 2 * value_4));
            LABEL_9:
                available_model = find_available_model_in_group(value_2);
                goto LABEL_10;
            }
        }
        if (!arg_1 || value_3)
            return value_1;
        --arg_1;
        goto LABEL_24;
    }
    available_model = *(uint16 *)(item_group_start_offsets + 2LL * (uint32)selected_item_group) + arg_1;
LABEL_10:
    if (available_model <= 0x9FF && available_model - category_model_starts[current_selected_item_category] <
                                        *((uint32 *)&category_model_counts + current_selected_item_category))
        return available_model;
    return value_1;
}

// Returns the first usable model of a group.
int64 find_available_model_in_group(uint32 arg_1) {
    int64 current_item_group_sizes, value_3;
    uint64 value_1;
    uint32 value_2;

    current_item_group_sizes = item_group_sizes;
    value_1 = 0;
    value_2 = *(uint16 *)(item_group_start_offsets + 2LL * arg_1);
    value_3 = model_entry_table + 8 * value_2;
    while (value_1 < *(uint16 *)(current_item_group_sizes + 2LL * arg_1)) {
        if (is_model_available(*(uint32 *)(value_3 + 8 * value_1++)))
            return value_2 + (uint32)value_1 - 1;
    }
    return value_2;
}

// Returns the item array and count of a looked-up ped appearance record.
uint32 *get_look_item_list(uint32 *pointer_1, int *pointer_2) {
    int value_1;
    char *model_group_record;
    uint32 *value_2;

    model_group_record = find_model_group_record(*pointer_1);
    if (model_group_record)
        value_1 = (uint8)model_group_record[13];
    else
        value_1 = 1;
    value_2 = (uint32 *)(model_group_record + 16);
    *pointer_2 = value_1;
    if (!model_group_record)
        return pointer_1;
    return value_2;
}

// Probably: tests whether a value is one of five fixed hashes.
int64 is_special_hash_of_five(int item_category_hash) {
    int64 result;

    result = 1;
    if (item_category_hash != -158085247 && item_category_hash != 437907077 && item_category_hash != 1154642079 &&
        item_category_hash != 1510936434)
        return item_category_hash == 312230673;
    return result;
}

// Returns the handle of the ped the outfit menu acts on: player, bodyguard or aimed ped.
int64 get_outfit_target_ped(int64 *pointer_1, int64 text) {
    int64 bodyguard_slot, entity;
    uint32 value_1;
    int64 *current_dress_target_ped_handle;

    if (dress_target_mode == 3) {
        current_dress_target_ped_handle = &dress_target_ped_handle;
        goto LABEL_7;
    }
    if (dress_target_mode == 2)
        bodyguard_slot = get_bodyguard_slot(dress_bodyguard_number - 1);
    else
        bodyguard_slot = get_bodyguard_handle(-1);
    current_dress_target_ped_handle = (int64 *)bodyguard_slot;
    if (bodyguard_slot) {
    LABEL_7:
        entity = get_entity_from_handle(current_dress_target_ped_handle);
        if (dress_target_mode) {
            value_1 = 0;
            if (entity) {
                if ((uint32)is_ped_safe_to_use(entity)) {
                    *pointer_1 = *current_dress_target_ped_handle;
                    pointer_1[1] = current_dress_target_ped_handle[1];
                    AT(uint32, text, 8) = 0;
                    *(uint64 *)text = 0;
                    return 1;
                }
            }
            return value_1;
        }
        return get_player_position((int128 *)pointer_1, text);
    }
    value_1 = 0;
    if (dress_target_mode)
        return value_1;
    return get_player_position((int128 *)pointer_1, text);
}

// Finds another listed ped of the same model and copies its saved look record to the target.
int64 find_same_look_peer(int128 *pointer_1) {
    uint32 value_1, ped_outfit_slot, ped_outfit_slot_2;
    int64 result, model_hash, current_outfit_base_records, value_2, value_3;
    int128 wide_1, wide_2, wide_3;
    uint64 *bodyguard_slot;
    uint8 buffer_1[32];
    uint128 buffer_2[4];

    value_1 = 0;
    buffer_2[0] = *pointer_1;
    while (1) {
        result = (uint32)dress_target_mode;
        if (dress_target_mode != 2 || dress_bodyguard_number || value_1 >= 0x32)
            break;
        bodyguard_slot = (uint64 *)get_bodyguard_slot(value_1);
        if (*bodyguard_slot != *(uint64 *)&buffer_2[0] || bodyguard_slot[1] != *((uint64 *)&buffer_2[0] + 1)) {
            if (get_entity_from_handle(bodyguard_slot)) {
                model_hash = get_model_hash_by_handle(bodyguard_slot);
                if (model_hash == get_model_hash_by_handle(buffer_2)) {
                    *pointer_1 = *(uint128 *)bodyguard_slot;
                    call_native_guarded(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, pointer_1, 5u, buffer_1);
                    ped_outfit_slot = find_ped_outfit_slot(bodyguard_slot);
                    ped_outfit_slot_2 = find_ped_outfit_slot(buffer_2);
                    if (((ped_outfit_slot_2 | ped_outfit_slot) & 0x80000000) == 0) {
                        current_outfit_base_records = outfit_base_records;
                        value_2 = 160LL * ped_outfit_slot_2;
                        value_3 = 160LL * ped_outfit_slot;
                        *(uint64 *)(outfit_base_records + value_3 + 152) = *(uint64 *)(outfit_base_records + value_2 + 152);
                        wide_2 = *(uint128 *)(current_outfit_base_records + value_2 + 104);
                        wide_1 = *(uint128 *)(current_outfit_base_records + value_2 + 88);
                        wide_3 = *(uint128 *)(current_outfit_base_records + value_2 + 136);
                        *(uint128 *)(current_outfit_base_records + value_3 + 120) =
                            *(uint128 *)(current_outfit_base_records + value_2 + 120);
                        *(uint128 *)(current_outfit_base_records + value_3 + 136) = wide_3;
                        *(uint128 *)(current_outfit_base_records + value_3 + 88) = wide_1;
                        *(uint128 *)(current_outfit_base_records + value_3 + 104) = wide_2;
                    }
                }
            }
        }
        ++value_1;
    }
    return result;
}

// Merges a ped's look into a temporary request and copies out its item pairs.
int64 read_ped_worn_items(int128 *pointer_1, int64 arg_1) {
    uint64 i, value_3;
    uint32 value_1;
    int128 wide_1, wide_2;
    int64 value_2, value_5;
    uint8 value_4;
    uint64 buffer_1[8];

    LOW32(i) = 0;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, buffer_1);
    value_1 = buffer_1[0];
    if (LOW16(buffer_1[0]) != 0xFFFF) {
        wide_1 = *pointer_1;
        buffer_1[0] = 0;
        wide_2 = wide_1;
        value_5 = value_1;
        call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &wide_2, 3u, buffer_1);
        value_2 = *(uint64 *)(((uint16)value_1 << 7) + 0xB5065C0LL);
        value_3 = *(uint32 *)(((uint16)value_1 << 7) + 0xB5065BCLL);
        value_4 = buffer_1[0] & (value_2 != 0);
        for (i = 0; (((uint32)value_3 < 0x100 && i < value_3) & value_4) != 0; ++i) {
            *(uint32 *)(arg_1 + 8 * i) = *(uint32 *)(value_2 + 8 * i);
            *(uint32 *)(arg_1 + 8 * i + 4) = *(uint32 *)(value_2 + 8 * i + 4);
        }
        *(uint64 *)&wide_2 = value_1;
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &wide_2, 1u, buffer_1);
    }
    return (uint32)i;
}

// Looks up an item's slot except for one special item hash, which gives zero.
int64 get_item_slot_unless_special(int item_category_hash) {
    if (item_category_hash == 1412956220)
        return 0;
    else
        return find_category_slot_index(item_category_hash);
}

// Tells whether a ped already has the chosen gender's model or body.
int64 get_ped_body_state(int arg_1, int64 arg_2) {
    int64 entity, entity_2, value_1, result;
    bool protagonist_index;
    uint32 *pointer_1;

    entity = get_entity_from_handle((uint64 *)arg_2);
    if (entity) {
        entity_2 = entity;
        value_1 = game_4226D0(AT(uint32, entity, 156));
        if (value_1)
            pointer_1 = *(uint32 **)(value_1 + 88);
        else
            pointer_1 = 0;
        protagonist_index = (uint32)get_protagonist_index(AT(uint64, entity_2, 32)) == arg_1;
    } else {
        pointer_1 = 0;
        protagonist_index = 0;
    }
    if (!(uint32)is_valid_pointer(pointer_1))
        return protagonist_index;
    result = 0;
    if (*pointer_1 == data_2440e0[arg_1])
        return 2 - (uint32)protagonist_index;
    return result;
}

// Checks whether an item list contains what the body type needs to be fully dressed.
int64 does_outfit_cover_body(int swapped_model_name, int64 request_item_array, int arg_1, int ped_appearance_record) {
    int64 value_1, value_4, i;
    int value_2, value_3, item_category_key, value_6, item_category_hash;
    uint32 value_5;

    value_1 = 0;
    value_2 = 1;
    while ((arg_1 & ~(arg_1 >> 31)) != value_1) {
        value_3 = *(uint32 *)(request_item_array + 8 * value_1++);
        if (value_3 == outfits_data_243788[swapped_model_name])
            return (uint32)value_2;
    }
    value_4 = arg_1;
    value_2 = 0;
    for (i = 0; i < value_4 && value_2 <= 0; ++i) {
        value_5 = *(uint32 *)(request_item_array + 8 * i);
        item_category_key = get_item_category_key(value_5);
        if (item_category_key == 931844364) {
            if (value_5 == -412161588 || (value_6 = 1, value_5 == -633228882)) {
                if (!ped_appearance_record || (item_category_hash = get_item_category_hash(value_5), value_6 = 1, !item_category_hash))
                    value_6 = value_2;
            }
        } else {
            value_6 = item_category_key == 0 ? -1 : value_2;
        }
        value_2 = value_6;
    }
    return (uint32)value_2;
}

// Copies the usable items of a request into a preset and checks it covers the body. Careful: this C does not
// know where the original gets eax from; the ELF uses the exact code.
int64 filter_usable_outfit_items(uint32 swapped_model_name, int64 ped_appearance_record, uint32 ped_appearance_record_2) {
    int value_5, value_6;
    int64 request_item_array, value_1, value_2, value_3, value_4;
    uint32 item_category_key, ped_appearance_record_3;
    uint32 *pointer_1;

    ped_appearance_record_3 = ped_appearance_record_2;
    request_item_array = get_request_item_array(ped_appearance_record, &value_6);
    value_1 = 0;
    value_2 = 2044LL * swapped_model_name;
    AT(uint32, saved_item_sets, value_2) = 0;
    value_3 = value_6 & (uint32) ~(value_6 >> 31);
    while (value_3 != value_1) {
        item_category_key = get_item_category_key(*(uint32 *)(request_item_array + 8 * value_1));
        if (item_category_key < 2 || (uint32)get_category_layer_value(item_category_key)) {
            value_4 = *(int *)(saved_item_sets + 2044LL * swapped_model_name);
            pointer_1 = (uint32 *)(saved_item_sets + value_2);
            pointer_1[2 * value_4 + 1] = *(uint32 *)(request_item_array + 8 * value_1);
            value_5 = *(uint32 *)(request_item_array + 8 * value_1 + 4);
            *pointer_1 = value_4 + 1;
            pointer_1[2 * value_4 + 2] = value_5;
        }
        ++value_1;
    }
    return (uint32)does_outfit_cover_body(swapped_model_name, saved_item_sets + 2044LL * swapped_model_name + 4,
                                          *(uint32 *)(saved_item_sets + 2044LL * swapped_model_name), ped_appearance_record_3) != 0;
}

// Counts how many of the chosen items the player already wears.
int64 count_already_worn_items(void) {
    uint32 value_1;
    int worn_items, value_3, value_4;
    int64 value_2, i, j;
    uint8 buffer_1[12];
    int128 model_hash[2];

    value_1 = 0;
    if ((uint32)get_player_position(model_hash, buffer_1)) {
        worn_items = read_worn_items(model_hash, worn_item_buffer);
        value_2 = worn_items & (uint32) ~(worn_items >> 31);
    } else {
        value_2 = 0;
    }
    for (i = 0; i != value_2; ++i) {
        for (j = 0; (AT(uint32, ready_outfit_data, 2040) & ~(AT(int, ready_outfit_data, 2040) >> 31)) != j; ++j) {
            value_3 = *(uint32 *)(worn_item_buffer + 16 * i);
            value_4 = 0;
            if (value_3)
                LOW8(value_4) = value_3 == *(uint32 *)(ready_outfit_data + 8 * j);
            value_1 += value_4;
        }
    }
    return value_1;
}

// Probably: thunk to an outfit helper.
int64 thunk_outfit_helper(int64 arg_1) {
    return does_clothing_item_exist(arg_1);
}

// Maps a flat list index to a category item id.
int64 get_wardrobe_item_by_index(int arg_1) {
    int64 value_1, result, value_2, value_6;
    uint32 value_3, value_4;
    int value_5, value_7;

    value_1 = 0;
    result = 0xFFFFFFFFLL;
    LOW32(value_2) = 0;
    while (value_1 != 14) {
        if (!arg_1)
            return (uint32)value_1 | 0x200;
        --arg_1;
        value_3 = data_2729b0[6 * value_1];
        value_4 = value_3 + data_2729b0[6 * value_1 + 1];
    LABEL_5:
        if (value_3 < value_4) {
            if (!arg_1)
                return value_3;
            value_2 = (int)value_2;
            value_5 = 128;
            if ((int)value_2 >= 129)
                value_5 = value_2;
            while (value_2 <= 127) {
                if (value_3 <= data_281ff0[value_2]) {
                    value_5 = value_2;
                    break;
                }
                ++value_2;
            }
            value_6 = value_5;
            LOW32(value_2) = 128;
            value_7 = arg_1 - 1;
            if (value_5 >= 129)
                LOW32(value_2) = value_5;
            while (1) {
                if (value_6 > 127)
                    goto LABEL_20;
                if (value_3 != data_281ff0[value_6]) {
                    LOW32(value_2) = value_6;
                LABEL_20:
                    ++value_3;
                    arg_1 = value_7;
                    goto LABEL_5;
                }
                if (value_7-- == 0)
                    return (uint32)(value_5 + arg_1 + 255);
                ++value_6;
            }
        }
        ++value_1;
    }
    return result;
}

// ============================================================================
//  Names And Labels
// ============================================================================

// Returns the wear category 2 to 6 of an item.
int64 get_item_slot_category(int64 item_category_hash) {
    int64 item_info_record, result;
    uint8 value_1;

    item_info_record = find_item_info_record(item_category_hash);
    result = 0;
    if (item_info_record && (AT(uint8, item_info_record, 19) & 1) == 0) {
        value_1 = 0;
        if ((uint8)(AT(uint8, item_info_record, 18) - 2) < 5u)
            return AT(uint8, item_info_record, 18);
        return value_1;
    }
    return result;
}

// Returns the category hash of a clothing item.
int64 get_item_category_hash(uint32 arg_1) {
    int64 value_1;

    value_1 = game_82DEB0(GAME_E95FB08, arg_1);
    if (value_1)
        return AT(uint32, value_1, 24);
    else
        return 0;
}

// Looks up a byte for a category in the game's table.
int64 get_category_layer_value(int item_category_hash) {
    int64 game_global_pointer, result;
    uint32 i;

    game_global_pointer = read_game_global_pointer(GAME_E95FC38);
    result = 0;
    for (i = 0; game_global_pointer && i < (*(uint64 *)GAME_E95FC40); ++i) {
        if (*(uint32 *)game_global_pointer == item_category_hash)
            return AT(uint8, game_global_pointer, 32);
        game_global_pointer += 40;
    }
    return result;
}

// Binary search for a hash in a sorted list of 152.
int64 is_hash_in_sorted_list(uint32 arg_1) {
    uint32 value_1, value_2, value_4;
    int64 result, value_3;

    value_1 = 152;
    result = 0;
    value_2 = 0;
    while (value_2 < value_1) {
        value_3 = (value_1 + value_2) >> 1;
        value_4 = *(uint32 *)(outfits_long_2d16f0 + 4 * value_3);
        if (value_4 == arg_1)
            return 1;
        if (value_4 >= arg_1)
            value_1 = (value_1 + value_2) >> 1;
        else
            value_2 = value_3 + 1;
    }
    return result;
}

// Checks whether an item category belongs to a model group.
int64 is_category_allowed_for_model(uint32 item_category_hash, uint32 arg_1) {
    int64 value_1, i;
    int value_2, item_category_hash_2, item_category_hash_3, value_5;
    uint32 value_3, value_4, value_6;
    uint32 *item_list;
    uint32 *item_list_2;

    value_6 = arg_1;
    value_4 = arg_1;
    item_list = get_look_item_list(&value_4, &value_5);
    value_1 = value_5;
    item_list_2 = item_list;
    value_2 = 0;
    for (i = 0; item_category_hash && i < value_1; ++i) {
        item_category_hash_2 = get_item_category_hash(item_list_2[i]);
        value_2 |= item_category_hash_2 == item_category_hash;
    }
    value_3 = 1;
    if (!value_2) {
        if (!is_special_hash_of_five(item_category_hash) || !find_model_group_record(value_6) ||
            (item_category_hash_3 = get_item_category_hash(*item_list_2), !is_special_hash_of_five(item_category_hash_3))) {
            value_3 = 0;
            if (item_category_hash == 1412956220)
                return (uint32)get_item_category_hash(*item_list_2) == -2041904210;
        }
    }
    return value_3;
}

// Looks up an item's text label and returns a pointer to it.
int64 get_item_label_text(uint32 arg_1, uint32 *pointer_1) {
    int64 data_table_record, result;

    *pointer_1 = 2;
    if (!arg_1)
        return 0;
    data_table_record = get_data_table_record(0xDu, arg_1, pointer_1);
    result = data_table_record + 4;
    if (!data_table_record)
        return 0;
    return result;
}

// Merge sorts an array of item indices by their names.
int64 sort_item_indices_by_name(int arg_1, int arg_2, uint32 arg_3) {
    int64 current_sorted_item_indices, current_item_name_strings, current_item_name_offsets, result, value_4, value_7, value_9, value_11,
        value_15, text, current_sorted_item_indices_2, current_item_name_offsets_2, current_item_name_strings_2, value_21;
    int64 value_22, value_24;
    int value_1, value_2, value_3, value_6, value_8, value_14, value_16, value_17, value_18, compare_text_ignoring_case_2,
        compare_text_ignoring_case_3, value_19, value_20, value_23;
    int value_25, value_26, value_27, value_28, value_29, value_31;
    uint16 value_5, value_10, value_32, value_33;
    bool value_12, value_13;
    uint32 value_30;

    current_sorted_item_indices = sorted_item_indices;
    current_item_name_strings = item_name_strings;
    value_30 = arg_3;
    value_1 = arg_2 + arg_1;
    current_item_name_offsets = item_name_offsets;
    value_22 = value_1;
    current_sorted_item_indices_2 = sorted_item_indices;
    current_item_name_strings_2 = item_name_strings;
    current_item_name_offsets_2 = item_name_offsets;
LABEL_2:
    result = (uint32)(arg_2 / 2);
    if ((uint32)(arg_2 + 1) > 2) {
        arg_2 /= 2;
        value_2 = arg_1;
        value_20 = arg_2;
        value_3 = arg_2 + arg_1;
        value_4 = arg_2 + arg_1;
        value_29 = arg_2 + arg_1;
        while (1) {
            if (value_4 >= value_22)
                goto LABEL_2;
            value_21 = value_4;
            value_5 = *(uint16 *)(current_sorted_item_indices + 2 * value_4);
            value_6 = value_2;
            value_31 = value_2;
            value_7 = value_5;
            value_33 = value_5;
            value_24 = value_5;
            while (1) {
                value_8 = arg_2 + value_6;
                if (arg_2 + value_6 < value_3)
                    break;
                value_9 = *(int16 *)(current_item_name_offsets + 2 * value_7);
                value_10 = *(uint16 *)(current_sorted_item_indices + 2LL * value_6);
                value_11 = *(int16 *)(current_item_name_offsets + 2LL * value_10);
                value_23 = value_10;
                value_12 = current_item_name_strings != 0 && value_9 >= 0;
                value_13 = current_item_name_strings != 0 && value_11 >= 0;
                if (value_12 && value_13) {
                    value_19 = value_6;
                    value_14 = value_30;
                    value_15 = current_item_name_strings + value_9;
                    value_32 = value_10;
                    text = current_item_name_strings + value_11;
                    split_name_number_suffix(value_15, value_30, &value_25, &value_26);
                    split_name_number_suffix(text, value_14, &value_27, &value_28);
                    value_16 = value_28;
                    value_17 = value_26;
                    value_18 = value_28;
                    if (value_26 < value_28)
                        value_18 = value_26;
                    compare_text_ignoring_case_2 = compare_text_ignoring_case(value_15 + value_25, text + value_27, value_18);
                    if (!compare_text_ignoring_case_2) {
                        compare_text_ignoring_case_2 = value_17 - value_16;
                        if (value_17 == value_16) {
                            compare_text_ignoring_case_3 = compare_text_ignoring_case(value_15, text, -1);
                            compare_text_ignoring_case_2 = value_24 - value_23;
                            if (compare_text_ignoring_case_3)
                                compare_text_ignoring_case_2 = compare_text_ignoring_case_3;
                        }
                    }
                    value_10 = value_32;
                    current_sorted_item_indices = current_sorted_item_indices_2;
                    current_item_name_offsets = current_item_name_offsets_2;
                    current_item_name_strings = current_item_name_strings_2;
                    arg_2 = value_20;
                    value_3 = value_29;
                    value_7 = value_24;
                    value_6 = value_19;
                } else {
                    compare_text_ignoring_case_2 = value_7 - value_10;
                    if (value_13)
                        compare_text_ignoring_case_2 = 1;
                    if (value_12)
                        goto LABEL_20;
                }
                if (compare_text_ignoring_case_2 >= 0)
                    break;
            LABEL_20:
                value_6 -= arg_2;
                *(uint16 *)(current_sorted_item_indices + 2LL * value_8) = value_10;
            }
            *(uint16 *)(current_sorted_item_indices + 2LL * value_8) = value_33;
            value_4 = value_21 + 1;
            value_2 = value_31 + 1;
        }
    }
    return result;
}

// Counts items in a sorted range that belong to groups of three or more with the same base name.
int64 count_grouped_item_variants(int arg_1, int arg_2, uint32 arg_3) {
    int64 current_sorted_item_indices, result, value_3, value_4;
    int value_1, value_2, share_base_name, value_5, value_6, value_7;

    current_sorted_item_indices = sorted_item_indices;
    value_1 = arg_1 + arg_2;
    value_2 = arg_1;
    result = 0;
    while (value_2 < value_1) {
        value_3 = value_2;
        value_6 = result;
        value_7 = value_2;
        value_4 = value_2 + 1LL;
        while (value_4 < value_1) {
            share_base_name = do_items_share_base_name(*(uint16 *)(current_sorted_item_indices + 2 * value_3),
                                                       *(uint16 *)(current_sorted_item_indices + 2 * value_4), arg_3);
            ++value_2;
            ++value_4;
            if (!share_base_name)
                goto LABEL_8;
        }
        value_2 = value_1;
    LABEL_8:
        value_5 = value_2 - value_7;
        if (value_2 - value_7 < 3)
            value_5 = 0;
        result = (uint32)(value_5 + value_6);
    }
    return result;
}

// Tells whether two item names match apart from their number suffix.
int64 do_items_share_base_name(uint32 arg_1, uint32 arg_2, uint32 arg_3) {
    uint16 value_1;
    uint32 value_2;
    int64 value_3, value_4;
    int value_5, value_6, value_7;
    uint32 buffer_1[11];

    value_1 = *(uint16 *)(item_name_offsets + 2LL * arg_2);
    value_2 = 0;
    if (item_name_strings != 0 && ((value_1 | *(uint16 *)(item_name_offsets + 2LL * arg_1)) & 0x8000u) == 0) {
        value_3 = item_name_strings + *(uint16 *)(item_name_offsets + 2LL * arg_1);
        value_4 = item_name_strings + value_1;
        split_name_number_suffix(value_3, arg_3, &value_6, &value_5);
        split_name_number_suffix(value_4, arg_3, &value_7, buffer_1);
        if (value_5) {
            if (value_5 == buffer_1[0])
                return (uint32)compare_text_ignoring_case(value_6 + value_3, value_7 + value_4, value_5) == 0;
        }
    }
    return value_2;
}

// Splits a name into base length and trailing number.
int64 split_name_number_suffix(int64 arg_1, int arg_2, int *pointer_1, uint32 *pointer_2) {
    int64 i, value_7, result;
    int value_1, value_2, value_3, value_4, j, value_6, value_8, value_10;
    char value_5, value_9;

    for (i = 0;; ++i) {
        value_1 = AT(uint8, arg_1, i);
        if (!AT(uint8, arg_1, i) || value_1 == 44 || (uint8)(value_1 - 58) > 0xF5u)
            break;
    }
    while (1) {
        if ((int)i <= 0) {
            value_2 = 0;
            goto LABEL_11;
        }
        if (*(uint8 *)(arg_1 + (uint32)i - 1) != 32)
            break;
        LOW32(i) = i - 1;
    }
    value_2 = i;
LABEL_11:
    if (arg_2) {
        value_3 = 0;
        value_4 = 0;
        for (j = value_2; j > 0; --j) {
            value_5 = *(uint8 *)(arg_1 + (uint32)j - 1);
            value_6 = value_4 + 1;
            if (value_5 == 32 && value_4 == 1) {
                value_3 = j;
                break;
            }
            if (value_5 != 32)
                value_6 = value_4;
            value_4 = value_6;
        }
        result = (uint32)(value_2 - value_3);
        *pointer_1 = value_3;
    } else {
        value_7 = 0;
        result = (uint32)i & ~((int)i >> 31);
        value_8 = 0;
        while (result != value_7) {
            value_9 = AT(uint8, arg_1, value_7);
            value_10 = value_8 + 1;
            if (value_9 == 32 && value_8 == 1) {
                result = (uint32)value_7;
                break;
            }
            if (value_9 != 32)
                value_10 = value_8;
            ++value_7;
            value_8 = value_10;
        }
        *pointer_1 = 0;
    }
    *pointer_2 = result;
    return result;
}

// Composes the menu name of a clothing item, with a hex fallback when it has no label.
int64 build_clothing_item_name(uint8 *pointer_1, uint32 arg_1) {
    uint32 item_name_hash, value_3, value_5, value_6, value_8;
    int64 result, data_table_record, value_1, shop_item_label, item_info_record, item_info_record_2, value_4;
    uint64 value_2;
    int item_category_hash, outfit_data_record, value_7;
    uint8 *clean_item_text;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *append_string_2;
    uint8 *clean_item_text_2;
    int *pointer_4;
    uint8 *utf8_string;
    uint32 *item_property;
    uint8 *utf8_string_2;
    char *item_category_name;
    uint8 *utf8_string_3;
    uint8 *text;
    uint8 *utf8_string_4;
    uint32 buffer_1[11];

    item_name_hash = find_item_name_hash(arg_1, &value_6);
    clean_item_text = (uint8 *)get_clean_item_text(item_name_hash);
    if (clean_item_text) {
        result = copy_text_escaping_markup(pointer_1, 40, clean_item_text);
        if (value_6) {
            if (value_6 != item_name_hash) {
                result = (int64)get_clean_item_text(value_6);
                if (result) {
                    pointer_2 = (uint8 *)result;
                    pointer_3 = pointer_1 - 1;
                    while (*++pointer_3 != 0)
                        ;
                    append_string_2 = append_string(pointer_3, " - ");
                    return copy_text_escaping_markup(append_string_2, 30, pointer_2);
                }
            }
        }
    } else {
        if (is_item_name_incomplete)
            return (int64)append_string(pointer_1, "...");
        data_table_record = get_data_table_record(0, arg_1, &value_7);
        is_item_name_incomplete |= value_7 == 1;
        if (data_table_record) {
            clean_item_text_2 = (uint8 *)get_clean_item_text(AT(uint32, data_table_record, 4));
            if (clean_item_text_2)
                return copy_text_escaping_markup(pointer_1, 40, clean_item_text_2);
            if (AT(uint8, data_table_record, 8))
                return (int64)copy_utf8_string(pointer_1, (int64)(pointer_1 + 41), data_table_record + 8);
        }
        if (is_item_name_incomplete)
            return (int64)append_string(pointer_1, "...");
        value_8 = arg_1;
        value_1 = game_82DEB0(GAME_E95FB08, arg_1);
        pointer_4 = (int *)&outfits_data_26c48c;
        value_2 = 0;
        utf8_string = pointer_1;
        while (value_1 && value_2 < 3) {
            item_property = (uint32 *)find_item_property(value_1, *pointer_4, buffer_1);
            if (item_property) {
                if (buffer_1[0]) {
                    shop_item_label = get_shop_item_label(*item_property, &value_7);
                    if (shop_item_label) {
                        utf8_string_2 = copy_utf8_string(utf8_string, (int64)(pointer_1 + 68), shop_item_label);
                        utf8_string = copy_utf8_string(utf8_string_2, (int64)(pointer_1 + 69), " ");
                    }
                }
            }
            ++value_2;
            ++pointer_4;
        }
        value_3 = value_8;
        if (utf8_string == pointer_1) {
            item_category_hash = get_item_category_hash(value_8);
            item_info_record = find_item_info_record(item_category_hash);
            buffer_1[0] = 0;
            item_info_record_2 = item_info_record;
            outfit_data_record = 0;
            if (!item_info_record_2)
                outfit_data_record = get_outfit_data_record(value_3, 0, buffer_1);
            is_item_name_incomplete |= (uint32)outfit_data_record >> 31;
            if (outfit_data_record > 0) {
                value_4 = buffer_1[0] & 0x3FFF;
                if ((uint32)value_4 <= 0x202)
                    item_info_record_2 = item_info_records + 20 * value_4;
            }
            if (!item_info_record_2) {
                text = translate_text("Item ");
                utf8_string_4 = copy_utf8_string(pointer_1, (int64)(pointer_1 + 63), text);
                return (int64)append_hex_number(utf8_string_4, value_3);
            }
            item_category_name = get_item_category_name(item_info_record_2);
            utf8_string_3 = copy_utf8_string(pointer_1, (int64)(pointer_1 + 68), item_category_name);
            utf8_string = append_string(utf8_string_3, " ");
        }
        result = 12;
        while ((int)result >= 0) {
            value_5 = value_3 >> result;
            result = (uint32)(result - 4);
            *utf8_string++ = a0123456789abcd_1[value_5 & 0xF];
        }
        *utf8_string = 0;
    }
    return result;
}

// Searches the game's item table for an item's name and tint label hashes.
int64 find_item_name_hash(uint32 arg_1, uint32 *pointer_1) {
    int64 game_global_pointer, value_1, value_5, value_7, value_8, value_9, result;
    int value_2, value_3, value_4;
    uint32 value_6, value_12, value_13, i;
    uint16 value_10, value_11;
    char *model_group_record;

LABEL_1:
    game_global_pointer = read_game_global_pointer(GAME_E0EDB10);
    if (!game_global_pointer) {
        *pointer_1 = 0;
        goto LABEL_5;
    }
    value_1 = AT(uint64, game_global_pointer, 272);
    *pointer_1 = 0;
    if (!value_1) {
    LABEL_5:
        value_1 = 0;
        value_2 = -1;
        goto LABEL_6;
    }
    value_2 = AT(uint16, game_global_pointer, 280) - 1;
LABEL_6:
    value_3 = 0;
    while (value_3 <= value_2) {
        value_4 = (value_3 + value_2) >> 1;
        value_5 = 48LL * value_4;
        value_6 = AT(uint32, value_1, value_5);
        if (value_6 == arg_1) {
            value_9 = *(uint64 *)(value_1 + value_5 + 16);
            value_10 = *(uint16 *)(value_1 + value_5 + 24);
            value_11 = 16;
            if (value_10 < 0x10u)
                value_11 = value_10;
            value_12 = 0;
            value_13 = value_11;
            for (i = 0; value_9 && i < value_13; ++i) {
                if (AT(uint16, value_9, 16)) {
                    if (*(uint32 *)value_9 == 1930979378) {
                        *pointer_1 = **(uint32 **)(value_9 + 8);
                    } else if (*(uint32 *)value_9 == 506634683) {
                        value_12 = **(uint32 **)(value_9 + 8);
                    }
                }
                value_9 += 24;
            }
            model_group_record = find_model_group_record(arg_1);
            if (!model_group_record)
                return value_12;
            result = *((uint32 *)model_group_record + 2);
            if (!(uint32)result)
                return value_12;
            return result;
        }
        if (value_6 > arg_1)
            value_2 = value_4 - 1;
        else
            value_3 = value_4 + 1;
    }
    value_7 = 0;
    while (value_7 != 48) {
        value_8 = value_7 + 1;
        if (outfits_data_26c4a0[2 * value_7++] == arg_1) {
            arg_1 = outfits_data_26c4a0[2 * value_8 - 1];
            goto LABEL_1;
        }
    }
    return 0;
}

// Returns an item label's text with case markup removed and applied.
const char *get_clean_item_text(int64 arg_1) {
    int64 value_1, i, value_4;
    uint64 value_2, value_3, value_8;
    char value_5, value_6;
    int value_7;
    const char *current_cleaned_item_text;
    char *item_label_text;
    char *item_label_text_2;
    char *text_1;

    if ((uint32)arg_1 == -663358103)
        return "Top Knot & Hair Tie";
    item_label_text = (char *)get_item_label_text(arg_1, &value_7);
    is_item_name_incomplete |= value_7 == 1;
    if (!item_label_text)
        return 0;
    value_1 = -12;
    value_2 = 0;
    item_label_text_2 = item_label_text;
    while (value_2 != 59) {
        if (item_label_text[value_2] == 126) {
            if (!(uint32)compare_text_ignoring_case((int64)&item_label_text[value_2], "~case_lower~", 12)) {
                for (i = 0; value_2 + i != 68; ++i) {
                    if (!item_label_text_2[i + 12] || item_label_text_2[i + 12] == 126) {
                        value_8 = i - value_1;
                        if ((uint64)(i - value_1) > 0x46 ||
                            (uint32)compare_text_ignoring_case((int64)&item_label_text_2[i + 12], "~case_end~", 10))
                            break;
                        current_cleaned_item_text = (const char *)&cleaned_item_text;
                        memcpy(&cleaned_item_text, item_label_text, value_2);
                        text_1 = &item_label_text_2[i + 22];
                        value_3 = value_8;
                        LOW32(value_4) = 58 - i;
                        while (value_2 + 12 < value_3) {
                            value_5 = item_label_text[value_2 + 12];
                            value_6 = value_5 + 32;
                            if ((uint8)(value_5 - 65) >= 0x1Au)
                                value_6 = item_label_text[value_2 + 12];
                            LOW32(value_4) = value_4 + 1;
                            *((uint8 *)&cleaned_item_text + value_2++) = value_6;
                        }
                        value_4 = (uint32)value_4;
                        while ((uint32)value_4 != value_2) {
                            if (!*text_1) {
                                value_4 = (uint32)value_2;
                                break;
                            }
                            *((uint8 *)&cleaned_item_text + value_2++) = *text_1++;
                        }
                        *((uint8 *)&cleaned_item_text + value_4) = 0;
                        return current_cleaned_item_text;
                    }
                }
            }
        } else if (!item_label_text[value_2]) {
            return item_label_text;
        }
        ++value_2;
        ++item_label_text_2;
        --value_1;
    }
    return item_label_text;
}

// Looks up a label of type 8 for an item and returns its text.
int64 get_shop_item_label(uint32 arg_1, int64 text) {
    int64 result;

    result = get_data_table_record(8u, arg_1, (uint32 *)text);
    if (result)
        result += 4;
    return result;
}

// Returns the category name of an item entry, or a default Hair-based one.
char *get_item_category_name(int64 arg_1) {
    int64 i, value_1, value_2;

    for (i = 0;; i += 28) {
        value_1 = i + 28;
        if (i == 1064)
            break;
        value_2 = 20LL * *(uint16 *)&outfits_text_26c640[i];
        if (item_info_records + value_2 == arg_1)
            return &outfits_text_26c640[value_1 - 26];
    }
    return &aHair[AT(uint32, arg_1, 8)];
}

// Finds a category hash in the category table and returns its slot byte.
int64 find_category_slot_index(int item_category_hash) {
    int64 value_1, result, value_2;
    bool value_3;

    value_1 = 0;
    result = -1;
    while (1) {
        value_2 = value_1 + 20;
        if (value_1 == 10300)
            break;
        value_3 = AT(uint32, item_info_records, value_1) == item_category_hash;
        value_1 += 20;
        if (value_3)
            return *(uint8 *)(item_info_records + value_2 - 2);
    }
    return result;
}

// Returns the category hash of a clothing item.
int64 get_item_category_key(uint32 arg_1) {
    uint32 item_category_hash;
    int64 value_1;
    uint32 buffer_1[5];

    item_category_hash = get_item_category_hash(arg_1);
    if (!item_category_hash) {
        item_category_hash = 0;
        if ((uint32)get_outfit_data_record(arg_1, 0, buffer_1) == 1) {
            value_1 = buffer_1[0] & 0x3FFF;
            if ((uint32)value_1 > 0x202)
                return 1;
            else
                return *(uint32 *)(item_info_records + 20 * value_1);
        }
    }
    return item_category_hash;
}

// Appends an outfit's name or a numbered fallback.
uint8 *append_outfit_name(int64 text, int64 arg_1, int arg_2) {
    int64 data_table_record;
    uint8 *text_2;
    uint8 *append_string_2;
    char *data_status_text;
    int buffer_1[5];

    data_table_record = get_data_table_record(1u, arg_1, buffer_1);
    if (data_table_record)
        return (uint8 *)copy_label_text(text, data_table_record + 8);
    if (buffer_1[0] == 2) {
        text_2 = translate_text("Outfit #");
        append_string_2 = append_string((uint8 *)text, text_2);
        return append_number(append_string_2, arg_2 + 1);
    } else {
        data_status_text = get_data_status_text(buffer_1[0]);
        return append_string((uint8 *)text, data_status_text);
    }
}

// Returns the translated costume category name.
int64 get_costume_category_name(int arg_1) {
    if (arg_1 == 20)
        return (int64)translate_text("More characters");
    if (arg_1)
        return (int64)translate_text(&data_27f670[data_280940[data_281fd0[arg_1]]]);
    return (int64)translate_text("Costumes");
}

// ============================================================================
//  Menu Pages
//  Building the menu's pages: rows, counts, lists of entries and item names.
//
//  In this file:
//    Building Pages                               7
//    Counting Rows                                8
//    Item Cache                                   10
//    Item Names                                   6
//    Finding Entries                              15
// ============================================================================

#include "functions.h"

// ============================================================================
//  Building Pages
// ============================================================================

// Sets up the list with the picked model's name or Any.
int64 open_model_picker(uint32 to_option_index, int64 arg_1, int64 arg_2) {
    uint64 i;
    char value_1, value_2;
    int target_ped_gender;
    Vec256 vector_1;
    int128 wide_1, wide_2, wide_3;
    char *catalog_entry_name;

    value_2 = 0;
    wide_3 = 0u;
    wide_1 = 0u;
    wide_2 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (!arg_2) {
        if (copy_catalog_label(&vector_1, 4u, to_option_index))
            catalog_entry_name = get_catalog_entry_name(to_option_index);
        else
            catalog_entry_name = translate_text("Picked model");
        arg_2 = (int64)catalog_entry_name;
    }
    for (i = 0;; ++i) {
        value_1 = AT(uint8, arg_2, i);
        if (!value_1 || i > 0x2A)
            break;
        aAnyPickBelow[i] = value_1;
    }
    aAnyPickBelow[i] = 0;
    if (i <= 0x27) {
        target_ped_gender = get_target_ped_gender(arg_1);
        append_gender_tag(aAnyPickBelow, target_ped_gender);
    }
    picked_guard_model = arg_1;
    bodyguard_formation_choice = 6;
    ++game_native_call_count;
    return play_ui_sound(3);
}

extern Vec256 ymmword_2CA230;
extern Vec256 ymmword_2F2BC0;
extern Vec256 ymmword_2DF5C0;

// Fills the label, type and value pointer of one row on a page.
int64 get_page_row(uint32 arg_1, uint32 arg_2, char *text_2, char **pointer_1) {
    uint32 value_1, value_2, value_13, animation_table_index, value_20, value_21, value_28, value_42, value_43, value_62, value_64,
        value_68, plugin_control_flags, value_87;
    uint32 value_103, value_118, favourite_vehicle_index_6, value_134, nth_entry, remap_component_hash_2, current_settings_counter_value,
        value_148, value_168, value_174, filtered_slots_2, value_184, nth_filtered_slot_2, history_page;
    uint32 value_197, value_204, wardrobe_item_2, value, value_217, value_224, value_226, to_option_index_3, value_232, value_244,
        value_254, value_263, category_list_entry_2, value_285;
    uint32 to_option_index_4, value_338, unique_group_entry_2, value_348, value_349, value_350, value_353, value_359, active_toggle_entry,
        value_376, to_option_index_6, value_378;
    int used_hotkeys, value_89, value_90, to_option_index, mm, nth_filtered_slot, to_option_index_2, category_list_entry;
    int value_3, current_animation_play_state, value_15, value_19, current_menu_page_scroll_offset, has_entry_flag_2, value_26, value_27,
        value_29, value_32, value_33, value_34, favourite_vehicle_index, value_35;
    int value_37, is_player_model_human_2, value_40, value_45, value_46, value_49, value_50, value_51, value_52, value_53, value_54,
        value_55, value_57, value_59;
    int value_60, value_61, value_66, value_70, value_72, value_73, value_74, value_76, current_picked_entity_count, value_77, value_78,
        value_79, value_81, value_82;
    int value_83, value_84, value_92, value_93, value_95, target_ped_gender, current_vehicle_list_range, value_98, value_104, value_105,
        favourite_vehicle_index_2, favourite_vehicle_index_3, value_108, current_current_menu_page;
    int search_matches, value_112, value_113, value_114, value_115, value_116, nth_class_vehicle, nth_class_vehicle_2, value_119, value_120,
        value_121, value_124, value_125, nth_saved_item;
    int value_127, value_131, value_132, filtered_slots, value_135, value_136, fourth_list, favourite_vehicle_index_7, value_139, value_140,
        value_141, nth_entry_2, value_142, current_page_entry_list_2;
    int component_definition, value_144, page_condition_flags, nth_allowed_item, nth_saved_item_2, nth_saved_item_3, fourth_list_2,
        value_149, value_151, value_154, current_selected_object_page_flag, value_157, value_158, value_159;
    int list_item_hash, value_160, favorite_index, current_handling_slider_state, value_161, station_count, current_selected_list_entry,
        station_count_2, value_163, value_166, value_167, favourite_vehicle_index_8, favourite_vehicle_index_9, value_169;
    int value_170, value_171, value_172, value_173, value_175, value_177, value_178, channel_category_color, value_179, value_180,
        value_181, helper_station_name, value_182, helper_station_name_2;
    int channel_category_color_2, current_selected_spooner_list, current_selected_spooner_index, entity_ped_gender,
        current_page_entry_list_5, value_195, value_196, value_199, station_index, current_current_radio_station_index, value_202,
        value_203, current_current_radio_station_index_2, value_205;
    int wardrobe_item, nth_used_index, value_209, value_211, favourite_vehicle_index_11, current_nearby_ped_filter, station_name_hash,
        value_222, favourite_vehicle_index_12, value_225, value_228, picked_vehicle_index, value_236, favourite_vehicle_index_13;
    int list_item_hash_2, value_240, favourite_vehicle_index_14, favourite_vehicle_index_15, parent_index_path, menu_row, value_253,
        favourite_vehicle_index_16, value_255, value_256, value_258, value_259, value_260, value_261;
    int value_262, media_playback_position, value_265, search_matches_2, value_266, value_268, favorite_index_2, value_271, value_274,
        favourite_vehicle_index_18, value_275, value_278, value_281, value_283;
    int value_284, category_member_position, value_288, favourite_vehicle_index_19, value_292, value_295, cached_item_name, value_303,
        entry_category, value_311, value_312, value_313, value_315, value_318;
    int entry_3, value_322, value_325, has_available_group_item_2, value_328, value_333, value_337, favourite_vehicle_index_20,
        category_item, favourite_vehicle_index_21, unique_group_entry, group_name_length, nth_vehicle, value_351;
    int favourite_vehicle_index_22, value_355, value_357, to_option_index_5, value_358, value_360, value_361, has_available_group_item_3,
        value_365, value_370, target_ped_gender_2, i3, value_381, value_382;
    int value_383, current_television_station_index;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35;
    int64 value_4, result, value_5, value_6, value_7, value_8, value_9, value_10, value_11, j, k, value_16, value_22, active_plugin_record;
    int64 entry, entry_2, i, selected_plugin_control, value_39, text_18, value_44, value_56, value_58, value_63, value_67, text_24,
        value_69, value_71;
    int64 n, text_28, value_75, text_39, value_80, value_85, value_88, value_91, value_94, value_96, media_entry, media_entry_2, value_99,
        value_100;
    int64 value_101, value_102, value_110, value_111, current_selected_item_category, table_record, text_64, favourite_vehicle_index_4,
        text_68, favourite_vehicle_index_5, value_117, ii, value_126, current_selected_item_category_2;
    int64 value_128, value_133, text_81, text_82, value_137, value_138, current_weapon_editor_data, current_weapon_mod_option_list,
        current_page_entry_list, current_page_entry_list_3, current_current_page_row_table, value_143, current_selected_item_category_3,
        value_145;
    int64 value_146, current_note_page_selection, value_150, value_155, television_shared_block, value_164, value_165, kk,
        current_selected_item_category_4, helper_media_block, value_185, nn, value_187, spawned_entity_slot;
    int64 value_191, value_193, value_194, current_page_entry_list_6, value_198, radio_station_list, station_2, station_3, value_200,
        current_station_track_table, value_201, station_4, media_track_block, favourite_vehicle_index_10;
    int64 value_207, value_208, current_nearby_vehicle_list, value_210, value_212, current_listed_object_records, text_146, value_214,
        value_216, format_station_name_2, value_218, current_selected_item_category_5, value_220, value_221;
    int64 text_168, value_223, data_table_record, current_nearby_ped_list, value_230, value_238, value_239, value_242, value_243,
        current_selected_item_category_6, value_245, value_246, value_247, value_248;
    int64 value_249, value_250, parent_index_path_2, value_251, value_252, replacement_station, favourite_vehicle_index_17,
        current_nearby_ped_list_2, media_mailbox, media_mailbox_2, value_267, value_270, value_273, data_table_record_2;
    int64 value_277, value_279, value_282, value_286, jj, text_255, value_287, value_289, value_290, value_291, highlighted_preset_hash_2,
        value_293, value_294, value_297;
    int64 current_model_entry_table, value_301, value_304, table_label, current_selected_item_group, current_item_group_start_offsets,
        value_305, current_model_entry_table_2, value_306, value_307, i2, current_selected_item_category_7, value_314, value_316;
    int64 value_317, value_319, value_320, current_wardrobe_group_data, value_321, value_323, text_280, value_329, value_330, value_332,
        value_335, value_336, value_340, value_341;
    int64 text_289, current_selected_item_category_8, current_model_entry_table_3, value_343, value_344, value_345, group_name_length_2,
        value_346, value_347, value_352, value_354, value_356, current_brand_group_sizes, value_363;
    int64 value_364, value_366, value_367, value_369, value_371, value_372, value_374, value_375, list_item_hash_3, value_377, value_384,
        value_385, text_325, value_392;
    int64 current_spawned_ped_slot_ids, current_page_entry_list_7, current_selected_item_category_9, text_327, favourite_vehicle_index_23;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    char value_12, value_17, value_18, value_23, value_24, value_25, value_36, value_38, value_41, value_47, value_48, value_123, value_129,
        value_130;
    char value_153, value_156, value_186, current_is_tv_takeover_active, value_213, value_219, value_231, value_233, value_234, value_235,
        current_media_player_state_bits, value_264, value_280, value_296;
    char value_298, value_302, value_308, value_310, value_326, value_327, value_362, value_368, value_386, value_387, value_388, value_390,
        value_391;
    uint64 value_14, m, value_30, value_31, value_86, value_106, value_206, value_215, value_227, value_237, value_257, value_269,
        value_272, highlighted_preset_hash;
    uint64 value_276, value_299, value_331, value_334, value_339, value_342, list_item_hash_4, value_379;
    float amount_1, amount_2, amount_3, amount_4;
    int is_model_available_2, is_station_list_ready_2, value_300, value_380;
    bool outfit_packs_block, value_65, value_107, value_122, value_147, value_152, value_162, station_count_3, value_188, value_189,
        value_190, value_229, value_241;
    uint8 value_97, value_109, value_176, value_309, value_373;
    int64 value_183, value_192;
    int16 value_324;
    uint16 value_389;
    Vec256 vector_6;
    const char *text_3;
    char *text_1;
    int *pointer_2;
    const char *option_unavailable_reason;
    uint8 *current_animation_name;
    char *text_4;
    char **pointer_3;
    char **pointer_4;
    const char *text_5;
    char *text_6;
    uint32 *active_text_view;
    const char *text_7;
    uint8 *text_8;
    uint8 *utf8_string;
    uint8 *append_string_2;
    char *append_string_3;
    uint8 *text_9;
    uint8 *append_string_4;
    uint128 *pointer_5;
    char *text_10;
    char *text_11;
    char *text_12;
    uint8 *or_queue_cached_entry;
    char *text_13;
    uint8 *append_string_5;
    uint8 *append_number_2;
    uint8 *append_string_6;
    uint8 *append_number_3;
    char *text_14;
    uint8 *append_number_4;
    uint8 *append_string_7;
    uint8 *text_15;
    uint32 *pointer_6;
    uint8 *append_number_5;
    uint8 *append_string_8;
    const char *text_16;
    const char *text_17;
    const char *text_19;
    int *pointer_7;
    const char *text_20;
    const char *text_21;
    const char *text_22;
    uint8 *pointer_8;
    char **pointer_9;
    const char *text_23;
    char *data_status_text;
    uint8 *or_queue_cached_entry_2;
    int *pointer_10;
    char *text_25;
    char *text_26;
    uint8 *pointer_11;
    uint8 *append_string_9;
    uint8 *text_27;
    uint8 *utf8_string_2;
    uint8 *current_item_name_strings;
    char *text_29;
    char *text_30;
    uint8 *text_31;
    uint8 *append_string_10;
    uint8 *append_string_11;
    char *append_number_6;
    char *text_32;
    char *text_33;
    uint8 *current_item_name_strings_2;
    char *text_34;
    uint8 *current_item_name_strings_3;
    const char *text_35;
    char *text_36;
    char *text_37;
    uint8 *current_item_name_strings_4;
    int *current_aim_offset_side_percent;
    const char *text_38;
    char *text_40;
    const char *text_41;
    char *text_42;
    const char *text_43;
    const char *text_44;
    const char *text_45;
    uint8 *pointer_12;
    const char *text_46;
    char *text_47;
    char *text_48;
    char *text_49;
    char *text_50;
    char *text_51;
    char *text_52;
    char *text_53;
    uint8 *append_string_12;
    uint8 *append_number_7;
    uint8 *append_string_13;
    const char *text_54;
    const char *text_55;
    char *text_56;
    char *text_57;
    char *text_58;
    char *text_59;
    char *text_60;
    char *text_61;
    char *text_62;
    char *text_63;
    char *text_65;
    const char *text_66;
    char **pointer_13;
    char *text_67;
    const char *text_69;
    const char *text_70;
    uint8 *pointer_14;
    char *vehicle_name;
    char *text_71;
    char *text_72;
    char *text_73;
    char *text_74;
    char *text_75;
    char *text_76;
    uint8 *ped_display_name;
    uint8 *append_string_14;
    uint8 *text_77;
    uint8 *append_string_15;
    char *text_78;
    char *weapon_name;
    uint8 *append_string_16;
    uint8 *append_string_17;
    int *current_radio_boost_setting;
    char *text_79;
    char *text_80;
    char *text_83;
    uint32 *current_selected_brand_group;
    char *text_84;
    char *vehicle_name_2;
    char *text_85;
    uint8 *text_86;
    uint8 *utf8_string_3;
    uint8 *append_string_18;
    char *text_87;
    uint8 *vehicle_class_name;
    uint8 *append_string_19;
    uint8 *append_string_20;
    uint8 *append_number_8;
    char *text_88;
    char *text_89;
    char *text_90;
    char *text_91;
    char *text_92;
    char *catalog_entry_name;
    char *text_93;
    char *text_94;
    const char *text_95;
    char *vehicle_name_3;
    char *vehicle_name_4;
    char *text_96;
    char *text_97;
    uint32 *pointer_15;
    uint32 *current_selected_brand_group_2;
    char *vehicle_name_5;
    char *text_98;
    char *text_99;
    char *text_100;
    char *text_101;
    uint32 *current_selected_brand_group_3;
    const char *text_102;
    const char *text_103;
    const char *text_104;
    char *text_105;
    char *text_106;
    uint32 *current_selected_brand_group_4;
    uint8 *text_107;
    char *text_108;
    char *text_109;
    uint8 *append_string_21;
    char *text_110;
    const char *television_hint;
    uint32 *current_selected_brand_group_5;
    char *text_111;
    char *text_112;
    char *text_113;
    uint8 *text_114;
    uint8 *utf8_string_4;
    uint32 *pointer_16;
    uint8 *current_page_entry_list_4;
    char *text_115;
    const char *text_116;
    int *current_is_aim_offset_readout_on;
    char *text_117;
    char *text_118;
    uint32 *current_selected_brand_group_6;
    char *text_119;
    uint32 *current_selected_brand_group_7;
    const char *text_120;
    uint8 *text_121;
    uint8 *append_string_22;
    uint8 *append_number_9;
    uint8 *append_string_23;
    char *catalog_entry_name_2;
    char *text_122;
    char *text_123;
    char *text_124;
    char *text_125;
    char *text_126;
    char *text_127;
    uint8 *text_128;
    uint128 *tracked_entity_slot;
    char *text_129;
    int *pointer_17;
    uint8 *append_string_24;
    const char *text_130;
    uint32 *current_selected_brand_group_8;
    const char *text_131;
    const char *text_132;
    char *text_133;
    char *fixed_page_layout;
    char *append_string_25;
    char *text_134;
    const char *text_135;
    char *text_136;
    char *text_137;
    uint8 *text_138;
    uint8 *append_string_26;
    uint8 *append_string_27;
    uint8 *append_number_10;
    char *text_139;
    uint8 *text_140;
    const char *text_141;
    uint8 *utf8_string_5;
    uint8 *append_string_28;
    uint8 *append_number_11;
    char *text_142;
    uint32 *current_selected_brand_group_9;
    char *text_143;
    uint128 *pointer_18;
    uint8 *text_144;
    char *catalog_group_text;
    char *text_145;
    uint8 *write_spooner_prop_name_2;
    uint8 *append_string_29;
    uint8 *append_number_12;
    uint8 *append_string_30;
    char *text_147;
    char *text_148;
    uint32 *current_selected_brand_group_10;
    char *text_149;
    char *text_150;
    uint8 *text_151;
    uint8 *append_string_31;
    uint8 *append_number_13;
    uint8 *append_string_32;
    uint64 *bodyguard_slot;
    uint8 *text_152;
    uint8 *append_string_33;
    uint8 *append_string_34;
    uint8 *append_number_14;
    char *text_153;
    char *text_154;
    uint8 *text_155;
    const char *text_156;
    char *text_157;
    char *text_158;
    const char *text_159;
    char *text_160;
    const char *text_161;
    const char *text_162;
    char *text_163;
    char *text_164;
    char *text_165;
    char *text_166;
    uint8 *append_string_35;
    uint8 *append_string_36;
    uint8 *text_167;
    char *text_169;
    char *text_170;
    uint8 *append_string_37;
    uint8 *append_string_38;
    char *append_number_15;
    char *text_171;
    char *text_172;
    char *catalog_entry_name_3;
    uint8 *label_text;
    uint8 *append_string_39;
    char *text_173;
    const char *current_media_artist_text;
    char *text_174;
    char *text_175;
    const char *text_176;
    char *text_177;
    const char *current_now_playing_text_one;
    const char *current_now_playing_text_three;
    char *text_178;
    uint64 *catalog_entry;
    uint8 *label_text_2;
    uint8 *append_string_40;
    uint8 *append_number_16;
    char **append_string_41;
    char *text_179;
    char *text_180;
    uint16 *pointer_19;
    uint16 *pointer_20;
    char *text_181;
    uint8 *text_182;
    uint8 *append_string_42;
    uint8 *append_string_43;
    char *text_183;
    uint64 *picture_shared_block;
    char *text_184;
    char *text_185;
    uint8 *text_186;
    uint8 *text_187;
    uint8 *utf8_string_6;
    char *append_string_44;
    uint8 *text_188;
    char *text_189;
    uint32 *current_selected_brand_group_11;
    char **pointer_21;
    char *page_title;
    uint8 *text_190;
    char *text_191;
    char *text_192;
    uint8 *append_number_17;
    uint8 *text_193;
    uint8 *utf8_string_7;
    uint8 *text_194;
    uint8 *append_number_18;
    uint8 *append_string_45;
    uint8 *append_number_19;
    uint8 *append_string_46;
    uint8 *append_number_20;
    uint8 *text_195;
    uint8 *text_196;
    uint8 *text_197;
    char *text_198;
    char *text_199;
    char *text_200;
    uint8 *pointer_22;
    char *text_201;
    char *text_202;
    uint8 *append_string_47;
    uint8 *append_string_48;
    uint8 *append_number_21;
    char *append_string_49;
    char *text_203;
    char *text_204;
    const char *text_205;
    char *text_206;
    char *text_207;
    char *text_208;
    int *current_radio_vehicle_switch;
    int64 *pointer_23;
    uint64 *pointer_24;
    char *format_station_name_3;
    char *text_209;
    char *text_210;
    char *text_211;
    uint8 *ped_display_name_2;
    uint8 *append_string_50;
    uint8 *current_item_name_strings_5;
    char *text_212;
    char *text_213;
    const char *text_214;
    uint8 *text_215;
    uint8 *append_string_51;
    const char *text_216;
    char *text_217;
    uint32 *current_selected_brand_group_12;
    char *text_218;
    char *text_219;
    uint8 *append_time_minutes_seconds_2;
    uint8 *append_string_52;
    char *text_220;
    char *text_221;
    const char *text_222;
    char *text_223;
    uint8 *utf8_string_8;
    uint32 *media_track_block_2;
    char *text_224;
    const char *text_225;
    char *text_226;
    char *current_item_group_sizes;
    char *text_227;
    uint128 *pointer_25;
    uint8 *text_228;
    uint8 *append_string_53;
    char *text_229;
    uint8 *append_number_22;
    char *text_230;
    uint8 *append_font_color_tag_2;
    uint8 *text_231;
    uint8 *utf8_string_9;
    uint8 *text_232;
    uint8 *utf8_string_10;
    char *text_233;
    int *current_vehicle_part_group_counts;
    char *text_234;
    char *text_235;
    const char *text_236;
    char *text_237;
    char *text_238;
    const char *text_239;
    const char *text_240;
    char *text_241;
    char *text_242;
    uint8 *text_243;
    char *text_244;
    char *text_245;
    char *text_246;
    char *text_247;
    char **pointer_26;
    const char *text_248;
    const char *text_249;
    const char *text_250;
    char *text_251;
    uint8 *text_252;
    uint8 *append_string_54;
    char *text_253;
    char *text_254;
    char *text_256;
    char *text_257;
    uint8 *append_font_color_tag_3;
    char *text_258;
    char *text_259;
    uint8 *text_260;
    uint8 *append_string_55;
    uint8 *append_string_56;
    uint8 *append_string_57;
    char *text_261;
    char *text_262;
    uint8 *costume_category_name;
    char *text_263;
    const char *text_264;
    char *mod_group_info;
    char *mod_group_info_2;
    const char *text_265;
    uint8 *current_item_name_strings_6;
    char *current_item_group_sizes_2;
    uint8 *text_266;
    char *table_label_2;
    uint8 *append_string_58;
    int *current_is_outfit_pose_enabled;
    uint8 *text_267;
    uint8 *label_text_3;
    uint8 *append_gender_tag_2;
    uint8 *append_string_59;
    uint8 *append_number_23;
    char *text_268;
    char *text_269;
    char *text_270;
    uint8 *append_string_60;
    char *text_271;
    uint8 *append_number_24;
    uint8 *append_number_25;
    uint8 *append_string_61;
    char *text_272;
    uint8 *text_273;
    char *current_item_group_sizes_3;
    char *text_274;
    char *text_275;
    char *text_276;
    char *text_277;
    char *text_278;
    uint8 *text_279;
    uint8 *utf8_string_11;
    char *text_281;
    char *text_282;
    char *text_283;
    char *text_284;
    uint8 *text_285;
    char *text_286;
    char *text_287;
    char *text_288;
    uint8 *text_290;
    char *text_291;
    char *text_292;
    char *text_293;
    char *text_294;
    char *text_295;
    uint32 *current_selected_brand_group_13;
    uint8 *append_string_62;
    uint8 *append_string_63;
    char *text_296;
    char *current_item_group_sizes_4;
    char *text_297;
    uint128 *pointer_27;
    uint8 *text_298;
    char *text_299;
    uint8 *utf8_string_12;
    char *text_300;
    char *text_301;
    uint8 *text_302;
    uint8 *append_string_64;
    uint8 *i1;
    uint8 *append_string_65;
    uint8 *text_303;
    const char *text_304;
    char *text_305;
    char *text_306;
    uint8 *text_307;
    uint8 *append_string_66;
    char *text_308;
    uint8 *append_number_26;
    char *text_309;
    char *text_310;
    char *text_311;
    char *text_312;
    uint8 *append_category_name_2;
    char *current_item_group_sizes_5;
    char *text_313;
    char *text_314;
    char *text_315;
    char *text_316;
    uint8 *append_category_name_3;
    uint32 *animation_entry;
    uint8 *current_animation_name_2;
    char *text_317;
    char *text_318;
    uint8 *favorite_custom_name;
    uint8 *append_category_name_4;
    const char *text_319;
    uint8 *text_320;
    uint8 *append_string_67;
    uint8 *append_string_68;
    char *text_321;
    char *text_322;
    uint8 *append_hex_number_2;
    uint8 *append_string_69;
    char *append_string_70;
    char *text_323;
    char buffer_1[8];
    uint8 *text_324;
    int buffer_2[12];
    char *text_326;
    char *current_item_group_sizes_6;
    char *current_selected_brand_group_14;
    uint8 *current_item_name_strings_7;
    char *text_328;
    char *text_329;

    // Never set in the original either: leftovers of the registers.
    value_206 = 0;
    value_286 = 0;
    value_304 = 0;
    value_344 = 0;
    value_346 = 0;
    value_347 = 0;
    value_1 = 0;
    if ((arg_2 & 0x80000000) != 0)
        return value_1;
    value_2 = arg_2;
    if ((int)arg_2 >= (int)get_page_row_count(arg_1))
        return value_1;
    value_1 = 1;
    if ((uint32)get_page_note_rows(arg_1, 0) && (int)arg_2 >= (int)count_page_options(arg_1)) {
        *(uint16 *)text_2 = 0;
        text_2[2] = 5;
        AT(uint32, text_2, 3) = 0;
        text_3 = data_265828;
        wide_1 = 0u;
        wide_2 = 0u;
        text_2[7] = 0;
    LABEL_26:
        *((uint64 *)text_2 + 1) = text_3;
        *((uint128 *)text_2 + 1) = wide_1;
        *((uint128 *)text_2 + 2) = wide_2;
        return value_1;
    }
    if (arg_1 == 61 && arg_2 >= 6) {
        used_hotkeys = count_used_hotkeys();
        if ((int)(arg_2 - 6) <= used_hotkeys) {
            if (arg_2 != 6) {
                value_4 = arg_2 - 7;
                *(uint64 *)text_2 = 4;
                *((uint64 *)text_2 + 1) = "(row not found)";
                *((uint64 *)text_2 + 2) = &favourite_slot_values[value_4];
                AT(Vec128, text_2, 24) = v_pmovsxbd((Vec128)0xA00u);
                *((uint64 *)text_2 + 5) = pointer_23a100;
                if (does_hotkey_target_exist(favourite_slot_targets[value_4], &wide_34))
                    *((uint64 *)text_2 + 1) = *((uint64 *)&wide_34 + 1);
                return value_1;
            }
            *text_2 = 6;
            AT(uint32, text_2, 1) = 0;
            *((uint32 *)text_2 + 1) = 0;
            text_3 = "Custom: Square on a row adds / removes";
            goto LABEL_25;
        }
        value_3 = arg_2 - 7 - used_hotkeys;
        if (!value_3) {
            *text_2 = 6;
            AT(uint32, text_2, 1) = 0;
            *((uint32 *)text_2 + 1) = 0;
            text_3 = "Animations: Square on a clip adds";
        LABEL_25:
            wide_1 = 0u;
            wide_2 = 0u;
            goto LABEL_26;
        }
        if (value_3 <= (int)find_free_slot_of_six()) {
            *(uint64 *)text_2 = 4;
            value_6 = value_3 - 1;
            *((uint64 *)text_2 + 1) = data_265828;
            *((uint64 *)text_2 + 2) = &hotkey_slot_values[value_6];
            AT(Vec128, text_2, 24) = v_pmovsxbd((Vec128)0xA00u);
            *((uint64 *)text_2 + 5) = pointer_23a100;
            format_place_label(pointer_1, (uint32 *)&saved_place_slots + 8 * value_6);
            *((uint64 *)text_2 + 1) = pointer_1;
            return value_1;
        }
        return 0;
    }
    if (arg_1 == 147) {
        if (!arg_2)
            goto LABEL_31;
        return build_helper_setting_row(arg_1, arg_2, text_2, pointer_1);
    }
    if (arg_2 != 0 && arg_1 == 153)
        return build_helper_setting_row(arg_1, arg_2, text_2, pointer_1);
    if (arg_1 == 176) {
        value_1 = 1;
        if (is_contracts_page_context() && arg_2 < 0xC) {
            value_5 = 48LL * arg_2;
            text_1 = (char *)&menu_pages_data_23cc70;
            goto LABEL_23;
        }
    } else if (arg_1 == 140 && arg_2 >= 8) {
        return build_collectibles_row(140, arg_2, text_2, (char *)pointer_1);
    }
LABEL_31:
    value_7 = (int64) * (&pointer_2381d0 + 3 * (int)arg_1);
    if (value_7) {
        if (arg_1 == 63 && arg_2 >= 0x19)
            value_2 = menu_pages_data_27f657[arg_2 - 25] + 25;
        value_8 = 48LL * value_2;
        wide_7 = *(uint128 *)(value_7 + value_8 + 16);
        wide_6 = AT(uint128, value_7, value_8);
        wide_8 = *(uint128 *)(value_7 + value_8 + 32);
        *((uint128 *)text_2 + 1) = wide_7;
        *((uint128 *)text_2 + 2) = wide_8;
        *(uint128 *)text_2 = wide_6;
        *((uint128 *)text_2 + 1) = wide_7;
        pointer_2 = (int *)*((uint64 *)text_2 + 2);
        if (pointer_2 == &is_frame_rate_high) {
            if (((*(uint64 *)0x9200000834) & 0x82) == 0) {
                outfit_packs_block = ((*(uint64 *)0x9200000834) & 4) == 0;
                text_4 = "other FPS patch on";
                *(uint64 *)text_2 = 5;
                if (outfit_packs_block)
                    text_4 = "not available";
                *((uint64 *)text_2 + 2) = 0;
                AT(uint128, text_2, 24) = 0u;
                *((uint64 *)text_2 + 5) = text_4;
                goto LABEL_74;
            }
        } else if (!pointer_2) {
        LABEL_74:
            if ((*(uint64 *)0x9200000834) < 0) {
                pointer_3 = (char **)*((uint64 *)text_2 + 5);
                if (pointer_3 == menu_pages_pointer_23b4d0) {
                    pointer_4 = menu_pages_pointer_23c990;
                } else if (pointer_3 == menu_pages_pointer_23b4f0) {
                    pointer_4 = menu_pages_pointer_23c9b0;
                } else {
                    pointer_4 = menu_pages_pointer_23c9d0;
                    if (pointer_3 != menu_pages_pointer_23b530)
                        pointer_4 = (char **)*((uint64 *)text_2 + 5);
                }
                *((uint64 *)text_2 + 5) = pointer_4;
            }
            return value_1;
        }
        option_unavailable_reason = get_option_unavailable_reason(pointer_2);
        if (!option_unavailable_reason)
            goto LABEL_74;
        *(uint64 *)text_2 = 5;
        *((uint64 *)text_2 + 2) = 0;
        vector_1 = AS(Vec128, 0u);
        goto LABEL_48;
    }
    vector_1 = AS(Vec128, 0u);
    *(uint32 *)text_2 = 0;
    *((uint32 *)text_2 + 1) = arg_2;
    *((uint64 *)text_2 + 1) = pointer_1;
    *((uint64 *)text_2 + 2) = 0;
    AT(uint128, text_2, 24) = 0u;
    *((uint64 *)text_2 + 5) = 0;
    if ((arg_1 & 0xFFFFFFFE) == 0x46) {
        if (arg_1 == 71) {
            current_animation_play_state = animation_play_state;
            if ((uint32)animation_play_state == 2) {
                if (arg_2) {
                    *((uint16 *)text_2 + 1) = 53;
                    value_9 = arg_2 - 1;
                    *((uint32 *)text_2 + 1) = arg_2 + 4095;
                    *((uint64 *)text_2 + 1) = pointer_1;
                    *((uint64 *)text_2 + 2) = 0;
                    AT(uint128, text_2, 24) = 0u;
                    *((uint64 *)text_2 + 5) = 0;
                    if (*(uint8 *)(animation_row_flags + 32 * value_9)) {
                        append_string(pointer_1, (uint8 *)(32 * value_9 + animation_row_flags));
                    } else {
                        value_26 = 7;
                        value_27 = 28;
                        while (value_26 >= 0) {
                            text_9 = data_265828;
                            if (value_26 == 7)
                                text_9 = translate_text("clip 0x");
                            append_string_4 = append_string(pointer_1, text_9);
                            pointer_1 = (char **)(append_string_4 + 1);
                            --value_26;
                            value_28 = (uint32)menu_page_key_cache_id[value_9 + 134] >> value_27;
                            value_27 -= 4;
                            *append_string_4 = a0123456789abcd_0[value_28 & 0xF];
                            append_string_4[1] = 0;
                        }
                    }
                    if ((uint32)is_animation_entry_active(*((uint32 *)text_2 + 1))) {
                        *((uint64 *)text_2 + 5) = "Playing";
                        *((uint32 *)text_2 + 9) = -1968646633;
                    }
                    return 1;
                }
                goto LABEL_88;
            }
            if (!arg_2) {
            LABEL_88:
                *((uint16 *)text_2 + 1) = 53;
                *((uint32 *)text_2 + 1) = 5;
                *((uint64 *)text_2 + 1) = "Stop animation";
                goto LABEL_89;
            }
            if ((int)animation_play_state > 0)
                current_animation_play_state = 1;
            text_6 = menu_pages_pointer_23ceb0[current_animation_play_state + 2];
            *(uint64 *)text_2 = 5;
            *((uint64 *)text_2 + 1) = text_6;
            goto LABEL_145;
        }
        if (menu_page_subgroup >= 0) {
            value_13 = 0;
            if (arg_2 | menu_page_subgroup ^ 5) {
                LOW8(value_13) = menu_page_subgroup == 5;
                value_1 = 0;
                if (arg_2 >= value_13) {
                    value_14 = arg_2 - (uint64)value_13;
                    if ((int)value_14 < menu_subgroup_row_count) {
                        value_1 = 1;
                        animation_table_index = *((uint8 *)&menu_page_key_cache_id[18] + value_14);
                        value_15 = animation_table_index + 2048;
                        if (menu_page_subgroup == 5) {
                            value_16 = *(uint64 *)&data_224d80[4 * animation_table_index + 2];
                            *((uint16 *)text_2 + 1) = 53;
                            *((uint32 *)text_2 + 1) = value_15;
                            *((uint64 *)text_2 + 1) = value_16;
                            *((uint64 *)text_2 + 2) = 0;
                            AT(uint128, text_2, 24) = 0u;
                            *((uint64 *)text_2 + 5) = 0;
                        } else {
                            *((uint16 *)text_2 + 1) = 53;
                            *((uint32 *)text_2 + 1) = animation_table_index + 16;
                            *((uint64 *)text_2 + 1) = pointer_1;
                            *((uint64 *)text_2 + 2) = 0;
                            AT(uint128, text_2, 24) = 0u;
                            *((uint64 *)text_2 + 5) = 0;
                            copy_animation_label(pointer_1, 0xC0u, animation_table_index);
                            value_15 = *((uint32 *)text_2 + 1);
                        }
                        if ((uint32)is_animation_entry_active(value_15)) {
                            *((uint64 *)text_2 + 5) = "Playing";
                            *((uint32 *)text_2 + 9) = -1968646633;
                        }
                    }
                }
                return value_1;
            }
            goto LABEL_88;
        }
        text_327 = (int64)(text_2 + 16);
        outfit_packs_block = get_outfit_packs_block() == 0;
        current_menu_page_scroll_offset = menu_page_scroll_offset;
        if (!outfit_packs_block && menu_page_scroll_offset == 0) {
            if (HIGH_INT32(long_2c9a88) <= 0 || (entry = find_entry_by_name(arg_2)) == 0) {
                *(uint16 *)text_2 = 0;
                text_2[2] = 5;
                pointer_5 = (uint128 *)text_327;
                AT(uint32, text_2, 3) = 0;
                text_2[7] = 0;
                *((uint64 *)text_2 + 1) = "...";
                *pointer_5 = 0u;
                pointer_5[1] = 0u;
                return value_1;
            }
            entry_2 = entry;
            for (i = 0; i != 24; ++i) {
                value_23 = *(uint8 *)(entry_2 + i + 8);
                if (!value_23)
                    break;
                *((uint8 *)pointer_1 + i) = value_23;
            }
            *((uint8 *)pointer_1 + i) = 0;
            if (AT(uint32, entry_2, 4)) {
                append_string_5 = append_string((uint8 *)pointer_1 + i, " (");
                append_number_2 = append_number(append_string_5, AT(uint32, entry_2, 4));
                append_string(append_number_2, ")");
                value_36 = (AT(uint32, entry_2, 4) == 0) | 0x46;
            } else {
                value_36 = 71;
            }
            value_51 = long_2c9a88 + arg_2;
            *text_2 = 1;
            text_2[1] = value_36;
            *((uint16 *)text_2 + 1) = 0;
            *((uint32 *)text_2 + 1) = value_51;
            *((uint64 *)text_2 + 1) = pointer_1;
        LABEL_89:
            *((uint64 *)text_2 + 2) = 0;
            AT(uint128, text_2, 24) = 0u;
            *((uint64 *)text_2 + 5) = 0;
            return value_1;
        }
        text_7 = "Needs the loader's helper (LeonidaLoader)";
        *(uint64 *)text_2 = 5;
        vector_1 = AS(Vec128, 0u);
        if (current_menu_page_scroll_offset)
            text_7 = "Read error (see menu.log)";
    LABEL_144:
        *((uint64 *)text_2 + 1) = text_7;
    LABEL_145:
        *((uint64 *)text_2 + 2) = 0;
        option_unavailable_reason = data_265828;
        goto LABEL_48;
    }
    switch (arg_1) {
    case 0xC2u:
        if (arg_2 > 2) {
            value_21 = arg_2 - 3;
            if ((int)(arg_2 - 3) < teleport_entry_count) {
                value_22 = 80LL * value_21;
                copy_text_escaping_markup(pointer_1, 96, (uint8 *)(teleport_file_data + value_22 + 112));
                text_2[2] = 65;
                *((uint32 *)text_2 + 1) = value_21;
                *((uint32 *)text_2 + 9) = -628178355;
                if (*(uint8 *)(teleport_file_data + value_22 + 144)) {
                    text_8 = translate_text("by");
                    utf8_string = copy_utf8_string((uint64)(pointer_1 + 12), (int64)(pointer_1 + 15), text_8);
                    append_string_2 = append_string(utf8_string, " ");
                    copy_text_escaping_markup(append_string_2, 70, (uint8 *)(teleport_file_data + value_22 + 144));
                    *((uint64 *)text_2 + 5) = pointer_1 + 12;
                }
                return value_1;
            }
            pointer_1 += 12;
            append_number(pointer_1, teleport_entry_total - teleport_entry_count);
            *(uint64 *)text_2 = 5;
            *((uint64 *)text_2 + 1) = "More locations not shown";
            *((uint64 *)text_2 + 2) = 0;
            AT(uint128, text_2, 24) = menu_pages_block_2422a0;
        LABEL_244:
            *((uint64 *)text_2 + 5) = pointer_1;
            return value_1;
        }
        value_5 = 48LL * arg_2;
        text_1 = (char *)&menu_pages_data_23cf00;
    LABEL_23:
        wide_4 = *(uint128 *)&text_1[value_5 + 16];
        wide_3 = *(uint128 *)&text_1[value_5];
        wide_5 = *(uint128 *)&text_1[value_5 + 32];
        *((uint128 *)text_2 + 1) = wide_4;
        *((uint128 *)text_2 + 2) = wide_5;
        *(uint128 *)text_2 = wide_3;
        *((uint128 *)text_2 + 1) = wide_4;
        return value_1;
    case 0x83u:
        if (arg_2 >= (uint32)get_emote_count()) {
            text_5 = "VI-Emotes";
            value_18 = 5;
            if (is_emote_file_loaded) {
                option_unavailable_reason = "Loading...";
            } else {
                option_unavailable_reason = "Loading...";
                if (!emote_load_error_state)
                    option_unavailable_reason = "Enable first";
            }
            value_17 = 0;
            value_2 = 0;
        } else {
            text_5 = (const char *)format_readable_name(arg_2, pointer_1);
            value_17 = 87;
            if (selected_time_effect_entry == arg_2 + 1) {
                option_unavailable_reason = "Playing";
                value_18 = 0;
            } else {
                has_entry_flag_2 = has_entry_flag(arg_2);
                value_18 = 0;
                outfit_packs_block = has_entry_flag_2 == 0;
                option_unavailable_reason = 0;
                if (!outfit_packs_block)
                    option_unavailable_reason = "Walk";
            }
        }
        vector_1 = (Vec128)menu_pages_block_2411d0;
        *text_2 = value_18;
        text_2[1] = 0;
        text_2[2] = value_17;
        text_2[3] = 0;
        *((uint32 *)text_2 + 1) = value_2;
        *((uint64 *)text_2 + 1) = text_5;
        *((uint64 *)text_2 + 2) = 0;
        goto LABEL_48;
    case 0x45u:
        if (!arg_2) {
            vector_1 = v_pmovsxbd((Vec128)0x400u);
            *(uint64 *)text_2 = 4;
            *((uint64 *)text_2 + 1) = "Show";
            *((uint64 *)text_2 + 2) = &hotkey_toggle_value;
            option_unavailable_reason = (const char *)menu_pages_pointer_23ced0;
        LABEL_48:
            AT(Vec128, text_2, 24) = vector_1;
        LABEL_49:
            *((uint64 *)text_2 + 5) = option_unavailable_reason;
            return value_1;
        }
        if (!catalog_list_mode) {
            outfit_packs_block = int_2f3ae0 == 0;
            text_7 = "None on the map";
            *(uint64 *)text_2 = 5;
            if (outfit_packs_block)
                text_7 = "Looking...";
            goto LABEL_144;
        }
        value_10 = arg_2 - 1;
        value_11 = 16 * value_10;
        current_animation_name = get_current_animation_name(*(uint32 *)(position_record_list + 16 * value_10));
        if (current_animation_name) {
            for (j = 0; j != 3; ++j) {
                for (k = 0;; ++k) {
                    value_12 = *((uint8 *)&menu_pages_data_28174c + *((int *)&menu_pages_data_28174c + j) + k);
                    if (!value_12)
                        break;
                    if (current_animation_name[k] != value_12)
                        goto LABEL_63;
                }
                current_animation_name += k;
            LABEL_63:;
            }
            for (m = 0;; ++m) {
                value_24 = current_animation_name[m];
                if (!value_24 || m >= 0x28)
                    break;
                value_25 = 32;
                if (value_24 != 95) {
                    value_25 = value_24 - 32;
                    if ((uint8)(value_24 - 97) >= 0x1Au)
                        value_25 = current_animation_name[m];
                    if (m)
                        value_25 = current_animation_name[m];
                }
                *((uint8 *)pointer_1 + m) = value_25;
            }
            append_string_3 = (char *)pointer_1 + m;
            *((uint8 *)pointer_1 + m) = 0;
        } else {
            append_string_3 = append_string(pointer_1, "...");
        }
        amount_1 = *(float *)(position_record_list + value_11 + 4);
        amount_2 = *(float *)(position_record_list + value_11 + 8);
        text_327 = position_record_list + value_11;
        value_37 = (int)sqrtf(get_distance_squared_from_stored(amount_1, amount_2));
        append_string_6 = append_string(append_string_3, "  ");
        if (value_37 > 999) {
            append_number_4 = append_number(append_string_6, value_37 / 0x3E8u);
            append_string_7 = append_string(append_number_4, ".");
            append_number_3 = append_number(append_string_7, value_37 % 0x3E8u / 0x64);
            text_14 = " km";
        } else {
            append_number_3 = append_number(append_string_6, value_37);
            text_14 = " m";
        }
        value_1 = 1;
        text_15 = translate_text(text_14);
        append_string(append_number_3, text_15);
        pointer_6 = (uint32 *)text_327;
        text_2[2] = 56;
        *((uint32 *)text_2 + 1) = value_10;
        *((uint32 *)text_2 + 9) = *pointer_6;
        return value_1;
    }
    current_item_name_strings_7 = text_2 + 3;
    value_19 = 4;
    if (arg_1 - 165 >= 0xFFFFFFFE) {
        active_plugin_record = get_active_plugin_record();
        *(uint64 *)text_2 = 5;
        *((uint64 *)text_2 + 1) = data_265828;
        *((uint64 *)text_2 + 2) = 0;
        AT(uint128, text_2, 24) = menu_pages_block_241bb0;
        *((uint64 *)text_2 + 5) = data_265828;
        if (arg_1 != 163) {
            text_327 = active_plugin_record;
            selected_plugin_control = get_selected_plugin_control(active_plugin_record);
            if (!selected_plugin_control) {
                text_16 = "List changed. Choose a script again";
            LABEL_204:
                *((uint64 *)text_2 + 1) = text_16;
                return 1;
            }
            if (AT(uint32, selected_plugin_control, 144) == 4) {
                build_plugin_permission_row(text_327, selected_plugin_control, arg_2, text_2, pointer_1);
                return 1;
            }
            current_item_name_strings_7 = (uint8 *)selected_plugin_control;
            value_45 = AT(uint32, text_327, 268);
            favourite_vehicle_index_23 = (selected_plugin_control - text_327 - 844) / 360;
            if (_bittest(&value_45, favourite_vehicle_index_23) && arg_2 == (uint32)count_plugin_page_rows(arg_1) - 1) {
                *text_2 = 0;
                *((uint64 *)text_2 + 1) = "Stop and forget permissions";
                text_2[2] = 86;
                *((uint32 *)text_2 + 1) = 9;
                *((uint32 *)text_2 + 9) = -921464653;
                return 1;
            }
            if (arg_2 <= 1) {
                value_52 = 0;
                text_21 = "Start script";
                value_53 = -1968646633;
                text_22 = "Reload script";
                outfit_packs_block = *((uint32 *)current_item_name_strings_7 + 36) == 1;
                *text_2 = 0;
                text_2[2] = 86;
                if (outfit_packs_block)
                    text_21 = "Stop script";
                LOW8(value_52) = outfit_packs_block;
                if (outfit_packs_block)
                    value_53 = -921464653;
                value_54 = value_52 | 2;
                value_55 = 1281439051;
                if (!value_2) {
                    value_19 = value_54;
                    text_22 = text_21;
                    value_55 = value_53;
                }
                *((uint32 *)text_2 + 1) = value_19;
                *((uint64 *)text_2 + 1) = text_22;
                *((uint32 *)text_2 + 9) = value_55;
                return 1;
            }
            text_329 = text_2;
            *(uint8 *)pointer_1 = 0;
            *((uint64 *)text_2 + 1) = pointer_1;
            pointer_9 = pointer_1;
            value_61 = arg_2 - 2;
            value_62 = 0;
            value_63 = 0;
            value_64 = *((uint32 *)current_item_name_strings_7 + 37);
            while (value_62 != 7) {
                if (_bittest((const int *)&value_64, value_62)) {
                    value_65 = value_61-- == 0;
                    if (value_65) {
                        text_26 = text_329;
                        *text_329 = 0;
                        *((uint64 *)text_26 + 1) = (char *)&menu_pages_data_281758 + *(int *)((char *)&menu_pages_data_281758 + value_63);
                        *((uint64 *)text_26 + 5) = (char *)&menu_pages_data_281774 + *(int *)((char *)&menu_pages_data_281774 + value_63);
                        text_26[2] = 86;
                        *((uint32 *)text_26 + 1) = value_62 + 16;
                        value_73 = -55437786;
                        if (value_62 <= 6)
                            value_73 = *(uint32 *)((char *)&menu_pages_data_2c742c + value_63);
                        *((uint32 *)text_329 + 9) = value_73;
                        return 1;
                    }
                }
                ++value_62;
                value_63 += 4;
            }
            value_68 = 0;
            value_69 = -160;
            while (value_68 != 3) {
                if (((value_64 >> value_68) & 0x80u) != 0) {
                    value_65 = value_61-- == 0;
                    if (value_65) {
                        current_item_name_strings_2 = current_item_name_strings_7;
                        text_34 = text_329;
                        current_item_name_strings_3 = current_item_name_strings_7;
                        *text_329 = 0;
                        *((uint64 *)text_34 + 1) = &current_item_name_strings_3[-value_69];
                        text_34[2] = 86;
                        *((uint32 *)text_34 + 1) = value_68 + 23;
                        *((uint32 *)text_34 + 9) = 1281439051;
                        LOW32(current_item_name_strings_3) = *((uint32 *)current_item_name_strings_2 + 38);
                        value_1 = 1;
                        if (_bittest((const int *)&current_item_name_strings_3, value_68)) {
                            value_77 = 1 << value_68;
                            text_35 = "On";
                            text_36 = text_329;
                            if ((value_77 & *((uint32 *)current_item_name_strings_7 + 39)) == 0)
                                text_35 = "Off";
                            *((uint64 *)text_329 + 5) = text_35;
                            *((uint32 *)text_36 + 9) = -1968646633;
                        }
                        return value_1;
                    }
                }
                ++value_68;
                value_69 -= 24;
            }
            for (n = 232; n != 360; n += 64) {
                value_61 -= split_text_into_lines(&current_item_name_strings_7[n], value_61, pointer_1);
                if (value_61 < 0)
                    return 1;
            }
            value_78 = value_61 - split_text_into_lines(current_item_name_strings_7, value_61, pointer_1);
            if (!value_78) {
                text_37 = text_329;
                current_item_name_strings_4 = current_item_name_strings_7;
                *((uint64 *)text_329 + 1) = "Status";
                *((uint64 *)text_37 + 5) = menu_pages_pointer_23cfa0[*((uint32 *)current_item_name_strings_4 + 36)];
                return 1;
            }
            if (value_78 <= 0)
                return 1;
            value_83 = value_78 - 1;
            plugin_control_flags = get_plugin_control_flags((uint32 *)text_327, current_item_name_strings_7);
            if (plugin_control_flags) {
                if (value_78 <= plugin_control_flags) {
                    if (plugin_control_flags == 1)
                        value_83 = 1;
                    *((uint64 *)text_329 + 5) = pointer_1;
                    switch (value_83) {
                    case 2:
                        text_64 = text_327;
                        favourite_vehicle_index_4 = favourite_vehicle_index_23;
                        text_65 = text_329;
                        text_66 = "HUD skipped";
                        value_114 = -1960014161;
                        if (!*(uint8 *)(text_327 + 8 * favourite_vehicle_index_23 + 13)) {
                            text_66 = "HUD commands";
                            value_114 = 53787486;
                        }
                        *((uint64 *)text_329 + 1) = text_66;
                        *((uint32 *)text_65 + 9) = value_114;
                        value_113 = *(uint8 *)(text_64 + 8 * favourite_vehicle_index_4 + 12);
                        break;
                    case 1:
                        text_63 = text_329;
                        *((uint64 *)text_329 + 1) = "Peak memory (KiB)";
                        *((uint32 *)text_63 + 9) = 2077545428;
                        value_113 = *(uint16 *)(text_327 + 8 * favourite_vehicle_index_23 + 10);
                        break;
                    case 0:
                        *((uint64 *)text_329 + 1) = "VM memory (KiB)";
                        append_count_fraction(pointer_1, *(uint16 *)(text_327 + 8 * favourite_vehicle_index_23 + 8), 0x4000);
                        return 1;
                    default:
                        text_67 = text_329;
                        text_68 = text_327;
                        favourite_vehicle_index_5 = favourite_vehicle_index_23;
                        value_115 = -1960014161;
                        *((uint64 *)text_329 + 1) = "Skipped HUD frames";
                        value_116 = *(uint16 *)(text_68 + 8 * favourite_vehicle_index_5 + 14);
                        if (!*(uint16 *)(text_68 + 8 * favourite_vehicle_index_5 + 14))
                            value_115 = -55437786;
                        *((uint32 *)text_67 + 9) = value_115;
                        append_number_6 = append_number(pointer_9, value_116);
                        if (*(uint16 *)(text_68 + 8 * favourite_vehicle_index_5 + 14) == 0xFFFF) {
                            text_32 = "+";
                            goto LABEL_294;
                        }
                        return 1;
                    }
                    pointer_13 = pointer_1;
                LABEL_497:
                    append_number(pointer_13, value_113);
                    return 1;
                }
                value_83 -= plugin_control_flags;
            }
            split_text_into_lines(current_item_name_strings_7 + 64, value_83, pointer_1);
            value_84 = -1696957239;
            if (*((uint32 *)current_item_name_strings_7 + 36) == 3)
                value_84 = -1960014161;
            *((uint32 *)text_329 + 9) = value_84;
            return 1;
        }
        if (!arg_2) {
            *text_2 = 0;
            *((uint64 *)text_2 + 1) = "Refresh list";
            text_2[2] = 86;
            *((uint32 *)text_2 + 1) = 1;
            *((uint32 *)text_2 + 9) = 2031478856;
            return 1;
        }
        if (arg_2 == 1) {
            *text_2 = 0;
            *((uint64 *)text_2 + 1) = "Stop all scripts";
            text_2[2] = 86;
            *((uint32 *)text_2 + 1) = 6;
            *((uint32 *)text_2 + 9) = -921464653;
            append_count_fraction(pointer_1, AT(uint32, active_plugin_record, 736), 16);
            goto LABEL_112;
        }
        value_42 = AT(uint32, active_plugin_record, 732);
        value_43 = arg_2 - 2;
        text_327 = active_plugin_record;
        if (!value_42) {
            if (arg_2 == 2) {
                if (get_helper_status_block()) {
                    if (AT(uint32, text_327, 744)) {
                        text_16 = "Cannot read the plugins folder";
                    } else if (AT(uint32, plugin_shared_data, 123120)) {
                        text_16 = "Reading folder...";
                    } else {
                        text_16 = "No scripts in plugins/lua4u/";
                        if (AT(uint32, plugin_shared_data, 123116) == 1)
                            text_16 = "Reading folder...";
                    }
                } else {
                    text_16 = "Update LeonidaLoader for Lua plugins";
                }
                goto LABEL_204;
            }
            value_43 = arg_2 - 3;
        }
        if (value_43 >= value_42) {
            value_60 = AT(uint32, text_327, 740);
            if (value_60 == 0 || value_43 != value_42) {
                if (!has_plugin_choices((uint32 *)text_327))
                    return 1;
                text_24 = text_327;
                if (value_43 == value_42 - ((value_60 == 0) - 1)) {
                    *((uint64 *)text_2 + 1) = "Total VM memory (KiB)";
                    append_number(pointer_1, AT(uint32, text_24, 4));
                } else {
                    *((uint64 *)text_2 + 1) = "Shared HUD";
                    *((uint32 *)text_2 + 9) = 53787486;
                    append_count_fraction(pointer_1, AT(uint32, text_24, 12372), 72);
                }
                goto LABEL_112;
            }
            append_number(pointer_1, value_60);
            *((uint64 *)text_2 + 1) = "Skipped files";
            *((uint64 *)text_2 + 5) = pointer_1;
        } else {
            text_18 = text_327;
            *(uint16 *)text_2 = -23551;
            value_44 = 360LL * value_43;
            *((uint64 *)text_2 + 1) = text_18 + value_44 + 844;
            *((uint32 *)text_2 + 1) = value_43 | (AT(uint32, text_18, 728) << 8);
            *((uint64 *)text_2 + 5) = menu_pages_pointer_23cfa0[*(uint32 *)(text_18 + value_44 + 988)];
            if (*(uint32 *)(text_18 + value_44 + 988) != 3)
                return 1;
        }
        *((uint32 *)text_2 + 9) = -1960014161;
        return 1;
    }
    if (arg_1 == 183) {
        value_1 = 1;
        if (arg_2) {
            value_29 = 0;
            value_30 = arg_2 - 2;
            if (arg_2 == 1)
                value_30 = 0;
            value_31 = 7;
            if (arg_2 != 1)
                value_31 = arg_2 - 1;
            value_32 = 0;
            while (value_30 < value_31) {
                value_33 = stat_group_counters[2 * value_30 + 1];
                if (value_33)
                    value_34 = stat_group_counters[2 * value_30];
                else
                    value_34 = 0;
                value_32 += value_34;
                value_29 += value_33;
                ++value_30;
            }
            LOW32(text_327) = value_2 - 2;
            *(uint8 *)pointer_1 = 0;
            if (value_29) {
                append_number_5 = append_number(pointer_1, value_32);
                append_string_8 = append_string(append_number_5, " / ");
                append_number(append_string_8, value_29);
            } else {
                if ((value_2 & 0x7FFFFFFE) == 2)
                    value_59 = 2 * is_data_unavailable() + 1;
                else
                    value_59 = 1;
                data_status_text = get_data_status_text(value_59);
                append_string(pointer_1, data_status_text);
            }
            if (value_2 == 1) {
                value_46 = 695757307;
                text_20 = "Found (all types here)";
                value_47 = 0;
                value_48 = 5;
                value_49 = 0;
            } else {
                value_49 = text_327;
                value_48 = 0;
                value_67 = 3LL * (int)text_327;
                text_20 = (&pointer_222c50)[value_67];
                value_46 = (int)(&pointer_222c50)[value_67 + 1];
                value_47 = 88;
            }
            pointer_7 = 0;
            value_50 = 0;
        } else {
            pointer_1 = menu_pages_pointer_23cfd0;
            value_46 = -1650672734;
            pointer_7 = &int_2e2418;
            text_20 = "Cross on a type";
            value_47 = 0;
            value_48 = 4;
            value_49 = 0;
            value_50 = 1;
        }
        *text_2 = value_48;
        text_2[1] = 0;
        text_2[2] = value_47;
        text_2[3] = 0;
        *((uint32 *)text_2 + 1) = value_49;
        *((uint64 *)text_2 + 1) = text_20;
        *((uint64 *)text_2 + 2) = pointer_7;
        *((uint32 *)text_2 + 6) = 0;
        *((uint32 *)text_2 + 7) = value_50;
        *((uint32 *)text_2 + 8) = 0;
        *((uint32 *)text_2 + 9) = value_46;
        goto LABEL_244;
    }
    if (arg_1 == 210) {
        text_327 = (int64)(text_2 + 16);
        active_text_view = (uint32 *)get_active_text_view();
        if (arg_2 >= active_text_view[2464])
            value_20 = 32;
        else
            value_20 = *((uint16 *)active_text_view + arg_2 + 4932);
        *(uint64 *)text_2 = 5;
        *((uint64 *)text_2 + 1) = data_265828;
        *((uint64 *)text_2 + 2) = 0;
        AT(uint128, text_2, 24) = 0u;
        *((uint64 *)text_2 + 5) = data_265828;
        if (!active_text_view[2464]) {
            text_19 = "helper not answering";
            if (!text_view_page)
                text_19 = "Reading folder...";
            text_16 = "Update LeonidaLoader for PC mods";
            if (text_view_page != 1)
                text_16 = text_19;
            goto LABEL_204;
        }
        if (value_20 >= 0x8000) {
            text_16 = (char *)active_text_view + value_20 - 22104;
            goto LABEL_204;
        }
        if (value_20 <= 0x1F) {
            value_56 = 76LL * value_20;
            pointer_8 = &active_text_view[value_56 + 32];
            value_57 = active_text_view[value_56 + 106];
            text_327 = (int64)pointer_8;
            if (*(uint32 *)(thirdparty_mods_data + 4LL * value_20 + 55188)) {
                LOW32(value_58) = 0;
                if (value_57 == 1 || value_57 == 4)
                    goto LABEL_278;
            } else {
                LOW32(value_58) = 1;
                if (!value_57 || value_57 == 3) {
                LABEL_278:
                    current_item_name_strings_7 = (uint8 *)(thirdparty_mods_data + 4LL * value_20 + 55188);
                    copy_text_escaping_markup(pointer_1, 64, (uint8 *)text_327);
                    pointer_11 = (char *)pointer_1 - 1;
                    do
                        outfit_packs_block = *++pointer_11 == 0;
                    while (!outfit_packs_block);
                    if (text_view_line_width > 25 || (uint32)value_58 == 2 || (uint32)value_58 == 5) {
                        value_58 = (uint32)value_58;
                        append_string_9 = append_string(pointer_11, "  (");
                        text_27 = translate_text((uint8 *)&menu_pages_data_281790 + *((int *)&menu_pages_data_281790 + (uint32)value_58));
                        utf8_string_2 = copy_utf8_string(append_string_9, (int64)pointer_1 + 191, text_27);
                        append_string(utf8_string_2, ")");
                    } else {
                        value_58 = (uint32)value_58;
                    }
                    *((uint64 *)text_2 + 1) = pointer_1;
                    text_28 = text_327;
                    *((uint32 *)text_2 + 9) = menu_pages_data_2817b0[value_58];
                    if (AT(uint32, text_28, 296) != 5) {
                        current_item_name_strings = current_item_name_strings_7;
                        *text_2 = 2;
                    LABEL_286:
                        *((uint64 *)text_2 + 2) = current_item_name_strings;
                    }
                    return 1;
                }
            }
            LOW32(value_58) = value_57;
            goto LABEL_278;
        }
        switch (value_20) {
        case ' ':
            *((uint64 *)text_2 + 1) = "GoodLoader";
            value_66 = active_text_view[2];
            if (value_66 && AT(uint32, thirdparty_mods_data, 55320)) {
                text_23 = "Stops with the game";
                goto LABEL_393;
            }
            value_80 = 0;
            value_81 = 0;
            while (2) {
                if (76LL * (uint32)active_text_view[5] != value_80) {
                    value_82 = active_text_view[value_80 + 106];
                    if (value_82) {
                        if (value_82 == 2) {
                            text_23 = "Running";
                        LABEL_393:
                            *((uint64 *)text_2 + 5) = text_23;
                            *((uint32 *)text_2 + 9) = 1549147611;
                            return 1;
                        }
                    } else {
                        value_81 |= active_text_view[value_80 + 107] != 0;
                    }
                    value_80 += 76;
                    continue;
                }
                break;
            }
            text_46 = "Waiting for the next start";
            if (!value_81)
                text_46 = "Running";
            text_23 = "Not running";
            if (value_66)
                text_23 = text_46;
            goto LABEL_393;
        case '"':
            append_number(pointer_1, active_text_view[6]);
            *((uint64 *)text_2 + 1) = "More mods not shown";
            *((uint64 *)text_2 + 5) = pointer_1;
            *((uint32 *)text_2 + 9) = 520479649;
            return 1;
        case '#':
            vector_2 = (Vec128)menu_pages_block_241810;
            current_aim_offset_side_percent = (int *)(thirdparty_mods_data + 55316);
            *(uint64 *)text_2 = 2;
            *((uint64 *)text_2 + 1) = "Start GoodLoader with Leonida";
            goto LABEL_304;
        case '$':
            *((uint64 *)text_2 + 1) = "Stop GoodLoader";
            *((uint32 *)text_2 + 9) = 839449466;
            if (active_text_view[2]) {
                *text_2 = 2;
                current_item_name_strings = (uint8 *)(thirdparty_mods_data + 55320);
                goto LABEL_286;
            }
            text_42 = "Not running";
            goto LABEL_488;
        default:
            text_38 = "Add a mod";
            *text_2 = 6;
            if (value_20 == 33)
                text_38 = "Mods";
            *((uint32 *)text_2 + 1) = 0;
            AT(uint32, text_2, 1) = 0;
            *((uint64 *)text_2 + 1) = text_38;
            goto LABEL_311;
        }
    }
    if (arg_1 == 120 && arg_2 < 0xB) {
        is_player_model_human_2 = is_player_model_human();
        value_38 = 5;
        if (is_player_model_human_2) {
            if (arg_2) {
                value_39 = arg_2 - 1;
                text_17 = *(const char **)&data_222860[6 * value_39 + 2];
                is_model_available_2 = is_model_available(data_222860[6 * value_39]);
                value_40 = -1968646633;
                value_41 = 91;
                if (!is_model_available_2)
                    value_40 = 1220578456;
                value_38 = 0;
                option_unavailable_reason = 0;
                goto LABEL_247;
            }
            option_unavailable_reason = "Wear / take off";
            text_17 = "Cross on a scar";
        } else {
            option_unavailable_reason = data_265828;
            text_17 = "Nothing for this character";
        }
        value_41 = 0;
        LOW32(value_39) = 0;
        value_40 = 0;
    LABEL_247:
        value_1 = 1;
        *text_2 = value_38;
        text_2[1] = 0;
        text_2[2] = value_41;
        text_2[3] = 0;
        *((uint32 *)text_2 + 1) = value_39;
        *((uint64 *)text_2 + 1) = text_17;
        *((uint128 *)text_2 + 1) = 0u;
        *((uint32 *)text_2 + 8) = 0;
        *((uint32 *)text_2 + 9) = value_40;
        goto LABEL_49;
    }
    current_selected_brand_group_14 = text_2 + 1;
    current_selected_item_category_9 = arg_2;
    text_327 = (int64)(text_2 + 16);
    if ((uint32)build_helper_setting_row(arg_1, arg_2, text_2, pointer_1))
        return 1;
    favourite_vehicle_index_23 = arg_2;
    text_329 = text_2;
    text_328 = (char *)pointer_1;
    if ((uint32)count_media_list_rows(arg_1)) {
        text_10 = text_329;
        favourite_vehicle_index = favourite_vehicle_index_23;
        text_11 = text_328;
        wide_9 = 0u;
        *(uint32 *)text_329 = 4587520;
        *((uint32 *)text_10 + 1) = favourite_vehicle_index;
        *((uint64 *)text_10 + 1) = text_11;
        *((uint64 *)text_10 + 2) = 0;
        AT(uint128, text_10, 24) = 0u;
        *((uint64 *)text_10 + 5) = 0;
        *text_11 = 0;
        if (!(favourite_vehicle_index | arg_1 ^ 0xFD)) {
            text_12 = text_329;
            *(uint64 *)text_329 = -4290379776LL;
            *((uint64 *)text_12 + 1) = "Unload / back";
            *((uint64 *)text_12 + 2) = 0;
            AT(uint128, text_12, 24) = menu_pages_block_240fb0;
            *((uint64 *)text_12 + 5) = 0;
            if (!map_switch_state)
                return 1;
            or_queue_cached_entry = (uint8 *)&block_2ca250;
            value_35 = 64;
            text_13 = text_328;
            goto LABEL_168;
        }
        if ((uint32)current_media_page_state == 2) {
            if (arg_1 == 253) {
                value_74 = favourite_vehicle_index_23 - 1;
                value_75 = 32LL * (int)favourite_vehicle_index_23;
                value_76 = 10;
                text_29 = text_329;
                text_30 = text_328;
                if ((uint32)favourite_vehicle_index_23 < 0xC)
                    value_76 = favourite_vehicle_index_23 - 1;
                *(uint32 *)text_329 = 65025;
                *((uint32 *)text_29 + 1) = value_74;
                *((uint64 *)text_29 + 1) = text_30;
                *((uint64 *)text_29 + 2) = 0;
                AT(Vec128, text_29, 24) = v_pslldq((Vec128)menu_pages_data_2817e0[value_76], 12);
                *((uint64 *)text_29 + 5) = 0;
                text_31 = translate_text(((char **)&pointer_23cfe0)[value_76]);
                append_string_10 = append_string(text_30, text_31);
                append_string_11 = append_string(append_string_10, " (");
                current_picked_entity_count = *(uint32 *)(value_75 + media_list_table - 28);
                goto LABEL_292;
            }
            if ((uint32)favourite_vehicle_index_23 >= 0x3E8) {
                pointer_1 = (char **)(text_328 + 96);
                append_number(text_328 + 96, *(uint32 *)(media_list_table + 32LL * selected_media_folder + 4) - 1000);
                text_2 = text_329;
                text_44 = "More not shown";
            LABEL_343:
                *(uint64 *)text_2 = 5;
                wide_10 = menu_pages_block_2422a0;
            LABEL_344:
                *((uint64 *)text_2 + 1) = text_44;
                *((uint64 *)text_2 + 2) = 0;
                AT(uint128, text_2, 24) = wide_10;
                goto LABEL_112;
            }
            media_entry = find_media_entry_by_name(favourite_vehicle_index_23);
            if (media_entry) {
                wide_11 = AT(uint128, media_entry, 48);
                media_entry_2 = media_entry;
                wide_34 = AT(uint128, media_entry, 32);
                wide_35 = wide_11;
                LOW8(value_385) = 0;
                copy_text_escaping_markup(text_328, 96, (uint8 *)&wide_34);
                value_97 = 0;
                if (AT(uint8, media_entry_2, 30) < 0xBu)
                    value_97 = AT(uint8, media_entry_2, 30);
                *((uint32 *)text_329 + 9) = menu_pages_data_2817e0[value_97];
                if (map_switch_state && *(uint64 *)media_entry_2 == *(uint64 *)ymmword_2CA230.m256_f32)
                    *((uint64 *)text_329 + 5) = "loaded";
                return 1;
            }
            text_2 = text_329;
            favourite_vehicle_index_2 = favourite_vehicle_index_23;
            *(uint32 *)text_329 = 4587520;
            *((uint32 *)text_2 + 1) = favourite_vehicle_index_2;
            text_56 = "...";
            goto LABEL_440;
        }
        value_79 = -(int)current_media_page_state & ((int)current_media_page_state >> 31);
        text_40 = (char *)&menu_pages_data_2817c8;
        goto LABEL_313;
    }
    if ((uint32)count_mission_page_rows(arg_1)) {
        *text_328 = 0;
        if (arg_1 != 215) {
            if (arg_1 != 216) {
                switch (current_selected_item_category_9) {
                case 0LL:
                    text_2 = text_329;
                    text_42 = (char *)*(&menu_pages_pointer_23d040 + data_2ebcf0[selected_mission_index]);
                    text_45 = "On this save";
                    *(uint64 *)text_329 = 5;
                    goto LABEL_459;
                case 1LL:
                    if (int_2cab28 == selected_mission_index)
                        text_42 = world_change_definition;
                    else
                        text_42 = "-";
                    text_2 = text_329;
                    vector_3 = (Vec128)block_241f20;
                    text_45 = "Status";
                    goto LABEL_484;
                case 2LL:
                    text_2 = text_329;
                    text_43 = "Replay (press twice)";
                    *(uint64 *)text_329 = 0x100470000LL;
                    goto LABEL_340;
                case 3LL:
                    goto LABEL_414;
                case 4LL:
                    goto LABEL_416;
                case 5LL:
                    text_2 = text_329;
                    text_41 = "Restore undoes the menu's change";
                    goto LABEL_462;
                case 6LL:
                    text_2 = text_329;
                    text_41 = "not money, items or story results";
                LABEL_462:
                    *(uint64 *)text_2 = 5;
                    wide_9 = block_241f20;
                    goto LABEL_315;
                case 7LL:
                    text_2 = text_329;
                    value_109 = 0;
                    if (data_2ebd70[selected_mission_index] < 5u)
                        value_109 = data_2ebd70[selected_mission_index];
                    value_110 = value_109;
                    text_45 = "Who can play it";
                    value_111 = menu_pages_data_28180c[value_110];
                    *(uint64 *)text_329 = 5;
                    text_42 = (char *)menu_pages_data_28180c + value_111;
                LABEL_459:
                    vector_3 = (Vec128)menu_pages_block_241430;
                    goto LABEL_485;
                default:
                    goto LABEL_347;
                }
            }
            or_queue_cached_entry_2 = 0;
            pointer_10 = (int *)&menu_pages_data_278414;
            text_25 = "...";
            value_70 = 111;
            value_71 = 0;
            value_72 = 0;
            while (1) {
                if (value_71 == 111) {
                    value_96 = 0;
                    goto LABEL_408;
                }
                if (selected_mission_category == *((uint8 *)pointer_10 + 14)) {
                    if (value_72 == (uint32)favourite_vehicle_index_23) {
                        value_98 = *pointer_10;
                        or_queue_cached_entry_2 = (uint8 *)find_or_queue_cached_entry((uint32)*pointer_10);
                        outfit_packs_block = (uint32)lookup_name_override(value_98) == 0;
                        text_25 = "?";
                        if (outfit_packs_block)
                            text_25 = "...";
                        value_96 = data_2ebcf0[value_71];
                        value_70 = value_71;
                    LABEL_408:
                        text_49 = text_329;
                        value_99 = (int64) * (&menu_pages_pointer_23d040 + value_96);
                        *(uint32 *)text_329 = 55553;
                        *((uint32 *)text_49 + 1) = value_70;
                        *((uint64 *)text_49 + 1) = text_25;
                        *((uint64 *)text_49 + 2) = 0;
                        AT(uint128, text_49, 24) = menu_pages_block_241430;
                        *((uint64 *)text_49 + 5) = value_99;
                        if (or_queue_cached_entry_2) {
                            text_50 = text_328;
                            copy_text_escaping_markup(text_328, 96, or_queue_cached_entry_2);
                            goto LABEL_410;
                        }
                        return 1;
                    }
                    ++value_72;
                }
                ++value_71;
                pointer_10 += 6;
            }
        }
        if ((uint32)favourite_vehicle_index_23 <= 5) {
            value_85 = 0;
            text_2 = text_329;
            if ((uint32)favourite_vehicle_index_23 != 5)
                value_85 = (uint32)(favourite_vehicle_index_23 + 1);
            text_43 = pointer_23d080[value_85];
            *(uint32 *)text_329 = 55297;
            *((uint32 *)text_2 + 1) = value_85;
        LABEL_340:
            *((uint64 *)text_2 + 1) = text_43;
            vector_2 = (Vec128)menu_pages_block_241430;
            goto LABEL_505;
        }
        if ((uint32)favourite_vehicle_index_23 == 8) {
        LABEL_414:
            text_2 = text_329;
            *(uint64 *)text_329 = 0x200470000LL;
            *((uint64 *)text_2 + 1) = "Restore";
            *((uint64 *)text_2 + 2) = 0;
        LABEL_415:
            vector_2 = (Vec128)menu_pages_block_240fb0;
            goto LABEL_506;
        }
        if ((uint32)favourite_vehicle_index_23 != 7) {
            if ((uint32)favourite_vehicle_index_23 == 6) {
                text_48 = text_329;
                *(uint64 *)text_329 = 5;
                *((uint64 *)text_48 + 1) = "Replayed";
                *((uint64 *)text_48 + 2) = 0;
                AT(uint128, text_48, 24) = menu_pages_block_2422a0;
                *((uint64 *)text_48 + 5) = "none";
                if (!world_change_step_count || !find_or_queue_cached_entry(*((uint32 *)&data_278410 + 6 * world_change_active_id + 1)))
                    return 1;
                value_35 = 96;
                text_13 = text_328;
                or_queue_cached_entry = (uint8 *)find_or_queue_cached_entry(*((uint32 *)&data_278410 + 6 * world_change_active_id + 1));
            LABEL_168:
                copy_text_escaping_markup(text_13, value_35, or_queue_cached_entry);
                *((uint64 *)text_329 + 5) = text_13;
                return 1;
            }
        LABEL_416:
            text_2 = text_329;
            vector_3 = (Vec128)block_241f20;
            *(uint64 *)text_329 = 5;
            *((uint64 *)text_2 + 1) = "Back up your save first";
            *((uint64 *)text_2 + 2) = 0;
            text_42 = "the game autosaves";
            goto LABEL_487;
        }
        text_2 = text_329;
        vector_3 = (Vec128)block_241f20;
        text_45 = "Status";
        text_42 = world_change_definition;
    LABEL_484:
        *(uint64 *)text_2 = 5;
        goto LABEL_485;
    }
LABEL_347:
    current_item_group_sizes_6 = text_329 + 2;
    value_86 = arg_1 - 186;
    value_87 = 5;
    if ((uint32)value_86 <= 0x3E) {
        value_88 = 0x3800000000000003LL;
        if (_bittest64(&value_88, value_86)) {
            value_89 = arg_1 - 244;
            if (arg_1 == 187)
                value_89 = 5;
            if (arg_1 == 186)
                value_89 = 4;
            value_90 = value_89;
            value_91 = value_89 - 1LL;
            value_92 = favourite_vehicle_index_23 - *((uint32 *)&menu_pages_pointer_23c840 + 4 * value_91 + 2);
            if (arg_1 == 186 && value_92 >= 0) {
                value_93 = 0;
                if (spawn_file_state != 4 ||
                    (value_93 = (spawn_file_progress_count < (uint32)spawn_file_total_count) + spawn_file_progress_count,
                     __SPAIR64__(value_92, spawn_file_progress_count) >= __SPAIR64__(spawn_file_progress_count, spawn_file_total_count))) {
                    value_94 = 8;
                    pointer_12 = (uint8 *)(spawn_queue_state + 1964);
                    value_95 = value_92 - value_93;
                    while (1) {
                        value_65 = value_94-- == 0;
                        if (value_65)
                            goto LABEL_433;
                        if (*((uint32 *)pointer_12 - 1)) {
                            value_65 = value_95-- == 0;
                            if (value_65)
                                break;
                        }
                        pointer_12 += 1264;
                    }
                    value_105 = *((uint32 *)pointer_12 - 1);
                    append_string_12 = append_string(text_328, "#");
                    append_number_7 = append_number(append_string_12, value_105);
                    append_string_13 = append_string(append_number_7, " ");
                    copy_text_escaping_markup(append_string_13, 80, pointer_12);
                    if (value_105 && value_105 == *((uint32 *)pointer_12 - 1)) {
                        text_2 = text_329;
                        vector_3 = (Vec128)menu_pages_block_240fb0;
                        text_54 = "Unload map";
                        *(uint32 *)text_329 = 4325376;
                        *((uint32 *)text_2 + 1) = -value_105;
                    LABEL_432:
                        *((uint64 *)text_2 + 1) = text_54;
                        *((uint64 *)text_2 + 2) = 0;
                        text_42 = text_328;
                    LABEL_487:
                        AT(Vec128, text_2, 24) = vector_3;
                        goto LABEL_488;
                    }
                    goto LABEL_433;
                }
            } else if (value_92 < 0) {
                value_100 = (int64) * (&menu_pages_pointer_23c840 + 2 * value_91);
                value_101 = 48 * current_selected_item_category_9;
                goto LABEL_412;
            }
            if (spawn_file_list_data && value_89 == spawn_file_state &&
                (value_92 < (uint32)spawn_file_progress_count ||
                 value_92 == spawn_file_progress_count && spawn_file_total_count > (uint32)spawn_file_progress_count)) {
                if (value_92 >= spawn_file_progress_count) {
                    pointer_1 = (char **)(text_328 + 96);
                    append_number(text_328 + 96, spawn_file_total_count - spawn_file_progress_count);
                    text_2 = text_329;
                    text_44 = "More files not shown";
                    goto LABEL_343;
                }
                if ((uint32)value_92 <= 0xC7) {
                    value_392 = 88LL * (uint32)value_92;
                    if (value_89 == *(uint8 *)(spawn_file_list_data + value_392 + 2235)) {
                        copy_text_escaping_markup(text_328, 92, (uint8 *)(spawn_file_list_data + value_392 + 2152));
                        text_47 = text_329;
                        text_329[2] = 66;
                        *((uint32 *)text_47 + 1) = value_92 | 0x100;
                        *((uint32 *)text_47 + 9) = menu_pages_data_281820[value_91];
                        if (value_90 == 3) {
                            if (!spawn_file_page_id) {
                                text_85 = text_329;
                                *(uint16 *)text_329 = -2047;
                                text_85[2] = 0;
                                *((uint32 *)text_85 + 1) = value_92;
                            }
                        } else if (value_90 == 1) {
                            target_ped_gender = get_target_ped_gender(*(uint64 *)(spawn_file_list_data + value_392 + 2216));
                            append_gender_tag(text_328, target_ped_gender);
                        }
                        if (*(uint8 *)(spawn_file_list_data + value_392 + 2184)) {
                            text_86 = translate_text("by");
                            utf8_string_3 = copy_utf8_string((uint64)(text_328 + 96), (int64)(text_328 + 120), text_86);
                            append_string_18 = append_string(utf8_string_3, " ");
                            copy_text_escaping_markup(append_string_18, 70, (uint8 *)(spawn_file_list_data + value_392 + 2184));
                            *((uint64 *)text_329 + 5) = text_328 + 96;
                        }
                        return 1;
                    }
                }
            }
        LABEL_396:
            LOW8(value_392) = (uint32)favourite_vehicle_index_23 != 0;
            goto LABEL_397;
        }
        if (value_86 == 62) {
            if (*(int *)saved_list_header <= 0) {
                text_61 = "No models in this list";
                if (*(int *)saved_list_header < 0)
                    text_61 = "Reading...";
            LABEL_470:
                text_2 = text_329;
            LABEL_471:
                *(uint64 *)text_2 = 5;
                *((uint64 *)text_2 + 1) = text_61;
            LABEL_819:
                *((uint64 *)text_2 + 2) = 0;
                wide_9 = 0u;
            LABEL_316:
                AT(uint128, text_2, 24) = wide_9;
            LABEL_317:
                text_42 = data_265828;
            LABEL_488:
                *((uint64 *)text_2 + 5) = text_42;
                return 1;
            }
            goto LABEL_396;
        }
    }
LABEL_433:
    LOW8(value_392) = (uint32)favourite_vehicle_index_23 != 0;
    if ((uint32)favourite_vehicle_index_23 == 0 && arg_1 == 79) {
        vector_3 = (Vec128)menu_pages_block_242100;
        text_2 = text_329;
        *(uint64 *)text_329 = 4;
        *((uint64 *)text_2 + 1) = "Cross on a favorite";
        *((uint64 *)text_2 + 2) = &wardrobe_filter_setting;
        text_42 = (char *)menu_pages_pointer_23d0b0;
        goto LABEL_487;
    }
    if (!(arg_1 ^ 0x4F | (uint32)favourite_vehicle_index_23 ^ 1)) {
        text_2 = text_329;
        vector_2 = (Vec128)block_241f20;
        value_106 = 0x2A00340000LL;
        text_55 = "Delete spawned peds";
        goto LABEL_436;
    }
    if (arg_1 == 115) {
        if (!(uint32)count_search_matches(3u)) {
            text_2 = text_329;
            text_70 = "No models yet";
            goto LABEL_817;
        }
        goto LABEL_445;
    }
    if (!((uint32)favourite_vehicle_index_23 | arg_1 ^ 0x71)) {
        text_2 = text_329;
        *(uint64 *)text_329 = 0x2900340000LL;
        text_69 = "Favorite current vehicle";
    LABEL_503:
        *((uint64 *)text_2 + 1) = text_69;
        goto LABEL_504;
    }
    if (arg_1 == 113) {
        if ((int)get_favourite_vehicle_index((int)favourite_vehicle_index_23 - 1) < 0) {
            value_1 = 1;
            search_matches = count_search_matches(1u);
            text_2 = text_329;
            text_7 = "Vehicle not in this version";
            vector_1 = AS(Vec128, 0u);
            if (!search_matches)
                text_7 = "No favourites yet: Square on a vehicle";
            *(uint64 *)text_329 = 5;
            goto LABEL_144;
        }
        goto LABEL_445;
    }
    if (!((uint32)favourite_vehicle_index_23 | arg_1 ^ 0x72)) {
        vector_3 = (Vec128)menu_pages_block_241820;
        text_2 = text_329;
        *(uint64 *)text_329 = 4;
        *((uint64 *)text_2 + 1) = "Square on a clip";
        *((uint64 *)text_2 + 2) = &int_2cb930;
        text_42 = (char *)menu_pages_pointer_23d0d0;
        goto LABEL_487;
    }
    if (arg_1 == 114) {
        nth_saved_item = find_nth_saved_item(2, (int)favourite_vehicle_index_23 - 1);
        if (nth_saved_item >= 0) {
            value_126 = 32LL * (uint32)nth_saved_item;
            wide_18 = *(uint128 *)(favorite_vehicle_list + value_126 + 32);
            wide_34 = *(uint128 *)(favorite_vehicle_list + value_126 + 16);
            wide_35 = wide_18;
            BYTE11(wide_34) = 0;
            HIGH8(wide_35) = 0;
            format_place_label(text_328, (uint32 *)&wide_34);
            text_73 = text_329;
            value_127 = favourite_vehicle_index_23 + 65541;
            text_329[2] = 53;
            *((uint32 *)text_73 + 1) = value_127;
            *((uint32 *)text_73 + 9) = 14630035;
            return 1;
        }
        text_2 = text_329;
        text_70 = "No favourites yet: Square on a clip";
        goto LABEL_817;
    }
    if (arg_1 == 124 && (uint32)favourite_vehicle_index_23 < 0xF) {
        value_137 = 3 * current_selected_item_category_9;
        favourite_vehicle_index_7 = favourite_vehicle_index_23;
        value_138 = 285;
        text_2 = text_329;
        value_65 = _bittest64(&value_138, favourite_vehicle_index_23);
        text_87 = (&pointer_23be60)[3 * current_selected_item_category_9];
        *text_329 = 1;
        text_2[1] = 4 * !value_65 + 125;
        *((uint16 *)text_2 + 1) = 0;
        *((uint32 *)text_2 + 1) = favourite_vehicle_index_7;
        *((uint64 *)text_2 + 1) = text_87;
        *((uint64 *)text_2 + 2) = 0;
        vector_4 = (Vec128)LOW32((&pointer_23be60)[value_137 + 1]);
    LABEL_586:
        vector_2 = v_pslldq(vector_4, 12);
        goto LABEL_506;
    }
LABEL_397:
    if (arg_1 == 129 || arg_1 == 125) {
        if (arg_1 == 129) {
            if ((uint32)favourite_vehicle_index_23 >= *((uint16 *)&pointer_23be60 + 12 * open_model_list_id + 7))
                goto LABEL_445;
            current_vehicle_list_range = *((uint16 *)&pointer_23be60 + 12 * open_model_list_id + 6);
        } else {
            if ((uint32)favourite_vehicle_index_23 >= HIGH16(vehicle_list_range))
                goto LABEL_445;
            current_vehicle_list_range = (uint16)vehicle_list_range;
        }
        text_52 = text_329;
        text_53 = text_328;
        value_102 = 3LL * open_model_list_id;
        value_103 = favourite_vehicle_index_23 + current_vehicle_list_range;
        *(uint64 *)text_329 = 327680;
        *((uint64 *)text_52 + 1) = text_53;
        *((uint64 *)text_52 + 2) = 0;
        AT(Vec128, text_52, 24) = v_pslldq((Vec128)LOW32((&pointer_23be60)[value_102 + 1]), 12);
        *((uint64 *)text_52 + 5) = 0;
        if (!(uint32)read_list_entry_row(value_103, (int *)&wide_34, text_53))
            return 1;
        if (arg_1 == 129) {
            if ((uint16)wide_34 != 327 || DWORD2(wide_34) == 0 || DWORD1(wide_34) > 0xFFFF || DWORD2(wide_34) > 0xFFFF - DWORD1(wide_34))
                return 1;
            value_104 = (DWORD2(wide_34) << 16) | DWORD1(wide_34);
            *(uint16 *)text_329 = 32001;
        } else {
            if ((uint16)wide_34 > 0x146u)
                return 1;
            value_104 = value_103 + 16;
            text_329[2] = 77;
        }
        *((uint32 *)text_329 + 1) = value_104;
        return 1;
    }
LABEL_445:
    if ((uint32)count_special_page_rows(arg_1)) {
        text_57 = text_329;
        favourite_vehicle_index_3 = favourite_vehicle_index_23;
        text_58 = text_328;
        wide_9 = 0u;
        *(uint32 *)text_329 = 0;
        *((uint32 *)text_57 + 1) = favourite_vehicle_index_3;
        *((uint64 *)text_57 + 1) = text_58;
        *((uint64 *)text_57 + 2) = 0;
        AT(uint128, text_57, 24) = 0u;
        *((uint64 *)text_57 + 5) = 0;
        *text_58 = 0;
        if (arg_1 == 72) {
            current_current_menu_page = current_menu_page;
            if ((uint32)current_menu_page == 2) {
                text_60 = text_329;
                current_selected_item_category = current_selected_item_category_9;
                text_32 = (char *)&wide_34;
                *(uint16 *)text_329 = 18689;
                *((uint32 *)text_60 + 9) = -426236132;
                current_selected_item_category *= 32;
                wide_34 = *(uint128 *)(spooner_catalog_categories + current_selected_item_category + 8);
                *(uint64 *)&wide_35 = *(uint64 *)(spooner_catalog_categories + current_selected_item_category + 24);
                BYTE8(wide_35) = 0;
            LABEL_465:
                text_33 = text_328;
                goto LABEL_295;
            }
            goto LABEL_467;
        }
        if (arg_1 == 65) {
            *(uint64 *)&wide_34 = 0;
            if (get_catalog_model_name(favourite_vehicle_index_23, (int64 *)&wide_34)) {
                text_59 = text_329;
                text_329[2] = 54;
                value_107 = (int)favourite_vehicle_index_23 < (int)count_search_matches(6u);
                value_108 = 14630035;
                if (!value_107)
                    value_108 = 0;
                *((uint32 *)text_59 + 9) = value_108;
                text_32 = (char *)wide_34;
                goto LABEL_465;
            }
            goto LABEL_675;
        }
        current_current_menu_page = current_menu_page;
        if ((uint32)current_menu_page != 2 && arg_1 == 73) {
        LABEL_467:
            value_79 = -current_current_menu_page & (current_current_menu_page >> 31);
            text_40 = (char *)&menu_pages_data_281854;
        LABEL_313:
            text_2 = text_329;
            text_41 = &text_40[*(int *)&text_40[4 * value_79]];
        LABEL_314:
            *(uint64 *)text_2 = 5;
        LABEL_315:
            *((uint64 *)text_2 + 1) = text_41;
            *((uint64 *)text_2 + 2) = 0;
            goto LABEL_316;
        }
        if (arg_1 == 73) {
            table_record = get_table_record_by_key(favourite_vehicle_index_23);
            if (table_record) {
                value_385 = AT(uint64, table_record, 40);
                wide_16 = AT(uint128, table_record, 24);
                wide_34 = AT(uint128, table_record, 8);
                wide_35 = wide_16;
                value_386 = 0;
                copy_object_short_name(buffer_2, &wide_34);
                text_62 = text_329;
                text_33 = text_328;
                text_32 = (char *)buffer_2;
                value_112 = favourite_vehicle_index_23 + 0x100000;
                text_329[2] = 55;
                *((uint32 *)text_62 + 1) = value_112;
                goto LABEL_295;
            }
            text_2 = text_329;
            text_56 = "...";
            value_132 = favourite_vehicle_index_23 + 0x100000;
            *(uint32 *)text_329 = 3604480;
            *((uint32 *)text_2 + 1) = value_132;
            goto LABEL_440;
        }
        switch (arg_1) {
        case 'J':
            value_133 = 12 * current_selected_item_category_9;
            *(uint16 *)text_329 = 19201;
            weapon_name = get_weapon_name(*(uint32 *)&text_26ea10[value_133]);
            append_string_16 = append_string(text_328, weapon_name);
            append_string_17 = append_string(append_string_16, " (");
            favourite_vehicle_index_6 = favourite_vehicle_index_23;
            goto LABEL_562;
        case 'K':
            to_option_index = map_row_to_option_index(edited_weapon_index, favourite_vehicle_index_23);
            if (to_option_index < 0)
                goto LABEL_675;
            text_92 = text_329;
            text_329[2] = 55;
            *((uint32 *)text_92 + 1) = to_option_index + 0x200000;
            catalog_entry_name = get_catalog_entry_name(to_option_index);
            goto LABEL_622;
        case 'L':
            if (spawned_history_count) {
                text_93 = text_329;
                current_selected_item_category_3 = current_selected_item_category_9;
                text_94 = text_328;
                *(uint16 *)text_329 = 19713;
                value_145 = spawned_history_entries[2 * current_selected_item_category_3];
                *((uint32 *)text_93 + 9) = menu_pages_data_281840[value_145];
                format_spawned_entry_label(text_94, value_145, spawned_history_entries[2 * current_selected_item_category_3 + 1]);
                return 1;
            }
            text_2 = text_329;
            text_41 = "Nothing spawned yet";
            goto LABEL_314;
        case 'M':
            page_condition_flags = get_page_condition_flags();
            nth_allowed_item = get_nth_allowed_item(page_condition_flags, favourite_vehicle_index_23);
            if (nth_allowed_item < 0)
                goto LABEL_675;
            favourite_vehicle_index_23 = (uint32)(nth_allowed_item - 40);
            if ((uint32)favourite_vehicle_index_23 <= 0x13) {
            LABEL_628:
                if ((uint32)favourite_vehicle_index_23 >= 7) {
                    switch ((int)favourite_vehicle_index_23) {
                    case 7:
                        text_2 = text_329;
                        text_95 = "Move with camera";
                        goto LABEL_833;
                    case 8:
                        vector_2 = (Vec128)menu_pages_block_240da0;
                        text_2 = text_329;
                        *(uint64 *)text_329 = 33554435;
                        *((uint64 *)text_2 + 1) = "Distance (m)";
                        current_aim_offset_side_percent = &aim_offset_side_percent;
                        goto LABEL_304;
                    case 9:
                        vector_2 = (Vec128)menu_pages_block_241710;
                        text_2 = text_329;
                        *(uint64 *)text_329 = 33554435;
                        *((uint64 *)text_2 + 1) = "Raise (m)";
                        current_aim_offset_side_percent = &int_2ed870;
                        goto LABEL_304;
                    case 10:
                        text_2 = text_329;
                        *(uint64 *)text_329 = 2;
                        *((uint64 *)text_2 + 1) = "Stick to ground";
                        *((uint64 *)text_2 + 2) = &int_2ed86c;
                        goto LABEL_935;
                    case 12:
                        text_129 = text_328;
                        pointer_17 = (int *)&long_2ed860;
                        value_191 = 0;
                        break;
                    default:
                        text_2 = text_329;
                        *(uint64 *)text_329 = 2;
                        *((uint64 *)text_2 + 1) = "Rotate with camera";
                        current_is_aim_offset_readout_on = &is_aim_offset_readout_on;
                        goto LABEL_904;
                    }
                    while (1) {
                        if (value_191) {
                            if (value_191 == 3) {
                                text_2 = text_329;
                                vector_3 = (Vec128)menu_pages_block_2410c0;
                                text_54 = "Size (cm)";
                                goto LABEL_877;
                            }
                            text_129 = append_string(text_129, " x ");
                        }
                        text_129 = append_number(text_129, *pointer_17);
                        ++value_191;
                        ++pointer_17;
                    }
                }
                if ((uint32)favourite_vehicle_index_23) {
                    current_settings_counter_value = settings_counter_value;
                    value_148 = favourite_vehicle_index_23 - 1;
                    current_note_page_selection = 2;
                    if ((uint32)note_page_selection <= 4)
                        current_note_page_selection = note_page_selection;
                    text_2 = text_329;
                    pointer_15 = &menu_pages_data_281920;
                    value_149 = 180;
                    value_150 = menu_pages_data_281864[value_148];
                    if ((uint32)favourite_vehicle_index_23 < 4)
                        pointer_15 = &menu_pages_data_281900;
                    value_151 = -180;
                    value_152 = (uint32)favourite_vehicle_index_23 < 4;
                    if ((uint32)favourite_vehicle_index_23 < 4) {
                        value_151 = -10000000;
                        value_149 = 10000000;
                    }
                    *((uint32 *)text_329 + 1) = 0;
                    value_153 = 2 - (current_settings_counter_value < 0x1E846D);
                    value_65 = current_settings_counter_value < 0xA2C25;
                    value_154 = menu_pages_data_281880[value_148];
                    value_155 = *((uint64 *)&menu_pages_pointer_23d140 + value_148);
                    *(uint16 *)text_2 = 3;
                    text_2[2] = 0;
                    text_2[3] = 2 * value_152;
                    value_156 = value_153;
                    *((uint64 *)text_2 + 1) = (char *)menu_pages_data_281864 + value_150;
                    if (value_65)
                        value_156 = 0;
                    *((uint64 *)text_2 + 2) = value_155;
                    *((uint32 *)text_2 + 6) = value_151;
                    *((uint32 *)text_2 + 7) = value_149;
                    *((uint32 *)text_2 + 8) = pointer_15[current_note_page_selection] << value_156;
                    *((uint32 *)text_2 + 9) = value_154;
                    goto LABEL_507;
                }
                vector_3 = (Vec128)menu_pages_block_241ac0;
                text_2 = text_329;
                *(uint64 *)text_329 = 4;
                *((uint64 *)text_2 + 1) = "Step (L1 / R1)";
                *((uint64 *)text_2 + 2) = &note_page_selection;
                text_42 = (char *)menu_pages_pointer_23d190;
                goto LABEL_487;
            }
            break;
        default:
            if (arg_1 == 95)
                goto LABEL_628;
            if (arg_1 != 98)
                goto LABEL_512;
            if ((uint32)favourite_vehicle_index_23 < 5) {
                switch (current_selected_item_category_9) {
                case 0LL:
                    current_selected_object_page_flag = selected_object_page_flag;
                    text_2 = text_329;
                    outfit_packs_block = selected_object_page_flag == 4;
                    *(uint64 *)text_329 = 4;
                    *((uint64 *)text_2 + 1) = "Attach to";
                    *((uint64 *)text_2 + 2) = &selected_object_page_flag;
                    text_42 = (char *)&menu_pages_pointer_23d0e0;
                    value_157 = outfit_packs_block + 3;
                    outfit_packs_block = current_selected_object_page_flag == 3;
                    value_158 = -1326513260;
                    if (outfit_packs_block)
                        value_158 = 595080084;
                    *((uint32 *)text_2 + 6) = 0;
                    *((uint32 *)text_2 + 7) = value_157;
                    *((uint32 *)text_2 + 8) = 0;
                    *((uint32 *)text_2 + 9) = value_158;
                    goto LABEL_488;
                case 1LL:
                    vector_3 = (Vec128)menu_pages_block_2422b0;
                    text_2 = text_329;
                    *(uint64 *)text_329 = 4;
                    *((uint64 *)text_2 + 1) = "Bone (me or ped)";
                    *((uint64 *)text_2 + 2) = &int_2ed6c4;
                    text_42 = (char *)&menu_pages_pointer_23d110;
                    goto LABEL_487;
                case 2LL:
                    text_2 = text_329;
                    *(uint64 *)text_329 = 2;
                    *((uint64 *)text_2 + 1) = "Collision while attached";
                    *((uint64 *)text_2 + 2) = &int_2ed6dc;
                    goto LABEL_415;
                case 3LL:
                    text_2 = text_329;
                    *(uint64 *)text_329 = 0x1600370000LL;
                    *((uint64 *)text_2 + 1) = "Detach";
                    *((uint64 *)text_2 + 2) = 0;
                LABEL_935:
                    vector_2 = (Vec128)menu_pages_block_241d30;
                    goto LABEL_506;
                default:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_2410d0;
                    value_106 = 0x1700370000LL;
                    text_55 = "Remove spooner props stuck on me";
                    goto LABEL_436;
                }
            }
            current_page_entry_list_7 = 64;
            current_current_page_row_table = current_page_row_table;
            value_143 = 0;
            current_spawned_ped_slot_ids = (int64)spawned_ped_slot_ids;
            value_144 = favourite_vehicle_index_23 - 5;
            while (2) {
                if (value_143 == 512)
                    goto LABEL_512;
                if (AT(uint128, current_page_row_table, value_143) == 0 || (value_65 = value_144 == 0, --value_144, !value_65)) {
                    value_143 += 16;
                    current_page_entry_list_7 = (uint32)(current_page_entry_list_7 + 1);
                    current_spawned_ped_slot_ids += 2;
                    continue;
                }
                break;
            }
            text_121 = translate_text("Attach to ped ");
            append_string_22 = append_string(text_328, text_121);
            spawned_entity_slot = value_143 + current_current_page_row_table;
            append_number_9 = append_number(append_string_22, (int)current_page_entry_list_7 - 63);
            if (is_same_handle(spawned_entity_slot, (uint64 *)(bodyguard_handles + value_143)) &&
                (to_option_index_2 = *(int16 *)current_spawned_ped_slot_ids, to_option_index_2 >= 0)) {
                append_string_23 = append_string(append_number_9, menu_pages_data_2652bd);
                catalog_entry_name_2 = get_catalog_entry_name(to_option_index_2);
                append_string(append_string_23, catalog_entry_name_2);
            } else {
                entity_ped_gender = get_entity_ped_gender(spawned_entity_slot);
                append_gender_tag(text_328, entity_ped_gender);
            }
            text_2 = text_329;
            current_page_entry_list_5 = current_page_entry_list_7;
            text_55 = text_328;
            vector_2 = (Vec128)menu_pages_block_242210;
            *(uint32 *)text_329 = 3604480;
            *((uint32 *)text_2 + 1) = current_page_entry_list_5;
            goto LABEL_437;
        }
        switch (nth_allowed_item) {
        case '<':
            goto LABEL_936;
        case '=':
            text_2 = text_329;
            text_95 = "Carry on the crosshair";
        LABEL_833:
            *(uint64 *)text_2 = 2;
            *((uint64 *)text_2 + 1) = text_95;
            current_is_aim_offset_readout_on = &is_spooner_edit_button_down;
        LABEL_904:
            *((uint64 *)text_2 + 2) = current_is_aim_offset_readout_on;
            goto LABEL_905;
        case '>':
            text_2 = text_329;
            vector_2 = (Vec128)menu_pages_block_241e10;
            value_106 = 0x1B00370000LL;
            text_55 = "Put back where it was";
            goto LABEL_436;
        case '?':
            vector_2 = (Vec128)menu_pages_block_242640;
            text_2 = text_329;
            *(uint64 *)text_329 = 3;
            *((uint64 *)text_2 + 1) = "See-through (%)";
            current_aim_offset_side_percent = &int_2ed6d8;
            goto LABEL_304;
        case '@':
            outfit_packs_block = selected_spooner_list == 2;
            text_2 = text_329;
            text_131 = "Give it back to the game";
            value_196 = -333410127;
            *(uint64 *)text_329 = 0x1C00370000LL;
            if (outfit_packs_block) {
                text_131 = "Release NPC to world";
                value_196 = -1360941341;
            }
            goto LABEL_1137;
        case 'A':
            list_item_hash_2 = long_2ed720;
            value_237 = HIGH32(long_2ed720);
            if (selected_spooner_list != 2) {
                if ((int)find_favorite_index(5 * (uint32)(selected_spooner_list != 4) + 1, long_2ed720, HIGH_INT32(long_2ed720)) >= 0) {
                    text_176 = "Remove from favourites";
                    goto LABEL_1242;
                }
                goto LABEL_1241;
            }
            text_176 = "Remove from favourites";
            if ((int)find_favorite_slot(long_2ed720) < 0 && (int)find_favorite_index(0, list_item_hash_2, value_237) < 0)
            LABEL_1241:
                text_176 = "Save as favourite";
        LABEL_1242:
            text_2 = text_329;
            *(uint64 *)text_329 = 0x1D00370000LL;
            *((uint64 *)text_2 + 1) = text_176;
            break;
        default:
            if (nth_allowed_item == 8 || nth_allowed_item == 1) {
            LABEL_936:
                text_130 = "Move";
                text_83 = text_329;
                if (nth_allowed_item == 8)
                    text_130 = "Properties";
                outfit_packs_block = nth_allowed_item == 1;
                text_84 = "Actions";
                if (!outfit_packs_block)
                    text_84 = (char *)text_130;
                current_selected_brand_group_8 = current_selected_brand_group_14;
                *text_329 = 6;
                *(uint32 *)((char *)current_selected_brand_group_8 + 3) = 0;
                *current_selected_brand_group_8 = 0;
                goto LABEL_1018;
            }
            if (!nth_allowed_item) {
                current_selected_spooner_list = selected_spooner_list;
                current_selected_spooner_index = selected_spooner_index;
                tracked_entity_slot = (uint128 *)get_tracked_entity_slot(selected_spooner_list, selected_spooner_index);
                if (current_selected_spooner_list) {
                    format_spawned_entry_label(text_328, current_selected_spooner_list, current_selected_spooner_index);
                } else {
                    text_197 = translate_text("Entity");
                    append_string(text_328, text_197);
                }
                text_198 = text_328;
                do
                    outfit_packs_block = *text_198++ == 0;
                while (!outfit_packs_block);
                append_hex_number(text_198, int_2ed728);
                value_254 = menu_pages_data_281840[selected_spooner_list];
                if (tracked_entity_slot) {
                    if (*tracked_entity_slot == 0)
                        text_198 = "gone";
                } else {
                    text_198 = "gone";
                }
                text_199 = text_329;
                text_200 = text_328;
                *(uint64 *)text_329 = 5;
                *((uint64 *)text_199 + 1) = text_200;
                *((uint64 *)text_199 + 2) = 0;
                AT(Vec128, text_199, 24) = v_pslldq((Vec128)value_254, 12);
                *((uint64 *)text_199 + 5) = text_198;
                return 1;
            }
            if ((uint32)nth_allowed_item <= 7) {
                value_238 = (uint32)(nth_allowed_item - 2);
                text_177 = text_329;
                value_239 = menu_pages_data_2818a8[value_238];
                value_240 = menu_pages_data_2818e0[value_238];
                *(uint32 *)text_329 = 3604480;
                *((uint32 *)text_177 + 1) = value_240;
                *((uint64 *)text_177 + 1) = (char *)menu_pages_data_2818a8 + value_239;
                *((uint64 *)text_177 + 2) = 0;
                AT(Vec128, text_177, 24) = v_pslldq((Vec128)menu_pages_data_2818c0[value_238], 12);
                *((uint64 *)text_177 + 5) = 0;
                if (nth_allowed_item == 4 && is_spooner_mode_on) {
                    text_163 = text_329;
                    text_162 = "Go to it";
                    goto LABEL_1060;
                }
                return 1;
            }
            if ((uint32)nth_allowed_item <= 0xC) {
                text_2 = text_329;
                value_249 = menu_pages_data_281898[nth_allowed_item - 9];
                value_250 = *((uint64 *)&menu_pages_pointer_23d170 + nth_allowed_item - 9);
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = (char *)menu_pages_data_281898 + value_249;
                *((uint64 *)text_2 + 2) = value_250;
                vector_4 = (Vec128)menu_pages_data_241300[nth_allowed_item - 9];
                goto LABEL_586;
            }
            switch (nth_allowed_item) {
            case 15:
                text_2 = text_329;
                vector_2 = (Vec128)menu_pages_block_241700;
                text_216 = "Attachment";
                *(uint64 *)text_329 = 25089;
                goto LABEL_1374;
            case 14:
                text_2 = text_329;
                *(uint64 *)text_329 = 24321;
                *((uint64 *)text_2 + 1) = "Manual Placement";
                *((uint64 *)text_2 + 2) = 0;
            LABEL_905:
                vector_2 = (Vec128)menu_pages_block_2418f0;
                goto LABEL_506;
            case 13:
                text_2 = text_329;
                value_255 = 1000;
                value_256 = selected_spooner_list - 2;
                *(uint64 *)text_329 = 3;
                *((uint64 *)text_2 + 1) = "Size (%)";
                *((uint64 *)text_2 + 2) = &aim_offset_vertical_percent;
                *((uint32 *)text_2 + 6) = 10;
                if ((value_256 & 0xFFFFFFFD) == 0)
                    value_255 = 200;
                *((uint32 *)text_2 + 7) = value_255;
                value_257 = 0xE698271C0000000ALL;
            LABEL_1249:
                *((uint64 *)text_2 + 4) = value_257;
                goto LABEL_507;
            }
            value_266 = nth_allowed_item - 23;
            if ((uint32)(nth_allowed_item - 23) <= 2) {
                text_2 = text_329;
                value_267 = menu_pages_data_281934[value_266];
                *(uint32 *)text_329 = 3604480;
                *((uint32 *)text_2 + 1) = nth_allowed_item + 1;
                *((uint64 *)text_2 + 1) = (char *)menu_pages_data_281934 + value_267;
                *((uint64 *)text_2 + 2) = 0;
                vector_4 = (Vec128)menu_pages_data_281940[value_266];
                goto LABEL_586;
            }
            if (nth_allowed_item != 26 || selected_spooner_list != 2) {
                switch (nth_allowed_item) {
                case 16:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241d20;
                    value_106 = 0x500003F01LL;
                    text_55 = "Animations (play on it)";
                    goto LABEL_436;
                case 17:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241e20;
                    value_106 = 0x100001601LL;
                    text_55 = "Outfit Changer (dress it)";
                    goto LABEL_436;
                case 18:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241540;
                    value_106 = 0x100006401LL;
                    text_55 = "Weapon Editor (its gun)";
                    goto LABEL_436;
                case 19:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_242200;
                    value_106 = 0x100006301LL;
                    text_55 = "Consumables (it uses them)";
                    goto LABEL_436;
                case 21:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241530;
                    value_106 = 0xD00320000LL;
                    text_55 = "Possess this ped";
                    goto LABEL_436;
                case 22:
                    vector_3 = (Vec128)menu_pages_block_241520;
                    text_2 = text_329;
                    *(uint64 *)text_329 = 4;
                    *((uint64 *)text_2 + 1) = "Relationship";
                    *((uint64 *)text_2 + 2) = &int_2ed718;
                    text_42 = (char *)menu_pages_pointer_23d1c0;
                    goto LABEL_487;
                default:
                    goto LABEL_1536;
                }
            }
            if (has_selection_extra_rows) {
                pointer_1 = (char **)text_328;
                append_hex_number(text_328, has_selection_extra_rows);
                text_2 = text_329;
                wide_10 = menu_pages_block_241d20;
                text_44 = "Scenario ID";
                *(uint64 *)text_329 = 5;
                goto LABEL_344;
            }
        LABEL_1536:
            text_2 = text_329;
            vector_2 = (Vec128)menu_pages_block_241900;
            value_106 = 0x10000FC01LL;
            text_55 = "Outfit presets (dress it)";
            goto LABEL_436;
        }
    LABEL_504:
        vector_2 = (Vec128)menu_pages_block_240fc0;
        goto LABEL_505;
    }
LABEL_512:
    switch (arg_1) {
    case 0x79u:
        switch (current_selected_item_category_9) {
        case 0LL:
            value_122 = handling_slider_state == 0;
            text_71 = text_329;
            wide_17 = menu_pages_block_241810;
            text_72 = data_265828;
            *(uint64 *)text_329 = 5373952;
            *((uint64 *)text_71 + 1) = "Car's own handling";
            goto LABEL_837;
        case 1LL:
            text_2 = text_329;
            *(uint64 *)text_329 = 0x100520000LL;
            text_69 = "Remember this car's handling";
            goto LABEL_503;
        case 2LL:
            if (handling_vehicle_record_id)
                vehicle_name_2 = get_vehicle_name_by_hash(handling_vehicle_record_id);
            else
                vehicle_name_2 = 0;
            vehicle_name_4 = data_265828;
            text_96 = "...";
            if (vehicle_name_2) {
                vehicle_name_4 = vehicle_name_2;
                text_96 = text_328;
            }
            append_string(text_328, vehicle_name_4);
            outfit_packs_block = handling_vehicle_record_id == 0;
            text_2 = text_329;
            vector_3 = (Vec128)menu_pages_block_242390;
            text_42 = "none";
            *(uint64 *)text_329 = 0x200520000LL;
            text_45 = "Use remembered handling";
            if (!outfit_packs_block)
                text_42 = text_96;
            goto LABEL_485;
        case 3LL:
            text_2 = text_329;
            *(uint64 *)text_329 = 0x3200520000LL;
            text_69 = "Favorite this car's handling";
            goto LABEL_503;
        case 4LL:
            text_83 = text_329;
            current_selected_brand_group = current_selected_brand_group_14;
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group + 3) = 0;
            *current_selected_brand_group = 0;
            text_84 = "Favorites";
            goto LABEL_1018;
        default:
            value_136 = favourite_vehicle_index_23 - 5;
            if ((uint32)count_fourth_list())
                fourth_list = count_fourth_list();
            else
                fourth_list = 1;
            if (value_136 >= fourth_list) {
                if ((uint32)count_fourth_list())
                    fourth_list_2 = count_fourth_list();
                else
                    fourth_list_2 = 1;
                if (value_136 == fourth_list_2) {
                    text_83 = text_329;
                    current_selected_brand_group_2 = current_selected_brand_group_14;
                    *text_329 = 6;
                    *(uint32 *)((char *)current_selected_brand_group_2 + 3) = 0;
                    *current_selected_brand_group_2 = 0;
                    text_84 = "Drift cars";
                    goto LABEL_1018;
                }
                value_159 = ~fourth_list_2 + value_136;
                if (value_159 <= 5) {
                    list_item_hash = data_27b260[value_159];
                    vehicle_name_5 = get_vehicle_name_by_hash(list_item_hash);
                    if (!vehicle_name_5)
                        vehicle_name_5 = translate_text("...");
                    text_98 = text_328;
                    append_string(text_328, vehicle_name_5);
                    value_160 = value_159 + 3;
                    favorite_index = find_favorite_index(4, list_item_hash, 0);
                    current_handling_slider_state = handling_slider_state;
                    text_99 = text_329;
                    value_161 = -1573312848;
                    text_100 = data_265828;
                    if (favorite_index >= 0)
                        value_161 = 14630035;
                    *(uint32 *)text_329 = 5373952;
                    *((uint32 *)text_99 + 1) = value_160;
                    *((uint64 *)text_99 + 1) = text_98;
                    *((uint128 *)text_99 + 1) = 0u;
                    if (current_handling_slider_state == list_item_hash)
                        text_100 = "On";
                    *((uint32 *)text_99 + 8) = 0;
                    *((uint32 *)text_99 + 9) = value_161;
                LABEL_674:
                    *((uint64 *)text_99 + 5) = text_100;
                    return 1;
                }
                goto LABEL_675;
            }
            nth_saved_item_2 = find_nth_saved_item(4, value_136);
            if (nth_saved_item_2 < 0) {
                text_2 = text_329;
                text_70 = "None yet: Square on a drift car";
                goto LABEL_817;
            }
            nth_saved_item_3 = nth_saved_item_2;
            value_146 = 32LL * (uint32)nth_saved_item_2;
            if (*(uint8 *)(favorite_vehicle_list + value_146 + 28)) {
                vehicle_name_3 = (char *)(favorite_vehicle_list + value_146 + 28);
            } else {
                vehicle_name_3 = get_vehicle_name_by_hash(*(uint32 *)(favorite_vehicle_list + value_146 + 16));
                if (!vehicle_name_3)
                    vehicle_name_3 = translate_text("...");
            }
            text_117 = text_328;
            append_string(text_328, vehicle_name_3);
            text_71 = text_329;
            wide_17 = menu_pages_block_240fc0;
            value_122 = handling_slider_state == *(uint32 *)(favorite_vehicle_list + value_146 + 16);
            text_72 = data_265828;
            *(uint32 *)text_329 = 5373952;
            *((uint32 *)text_71 + 1) = nth_saved_item_3 + 100;
            *((uint64 *)text_71 + 1) = text_117;
        LABEL_837:
            if (value_122)
                text_72 = "On";
            break;
        }
        goto LABEL_839;
    case 0x7Au:
        if ((uint32)favourite_vehicle_index_23) {
            text_72 = data_265828;
            value_123 = 5;
            if (int_2f66bc) {
                value_124 = 0;
                for (ii = 0; ii != 24; ++ii) {
                    value_125 = vehicle_class_has_entries[ii];
                    if (vehicle_class_has_entries[ii]) {
                        outfit_packs_block = (uint32)favourite_vehicle_index_23 == 1;
                        favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 - 1);
                        if (outfit_packs_block) {
                            vehicle_class_name = (uint8 *)get_vehicle_class_name(ii);
                            append_string_19 = append_string(text_328, vehicle_class_name);
                            append_string_20 = append_string(append_string_19, " (");
                            append_number_8 = append_number(append_string_20, value_125);
                            append_string(append_number_8, ")");
                            value_130 = 123;
                            value_123 = 1;
                            value_129 = 0;
                            value_124 = ii;
                            goto LABEL_553;
                        }
                    }
                }
                text_328 = "No engine sounds found";
                value_130 = 0;
                value_129 = 0;
                value_131 = 0;
            } else {
                value_130 = 0;
                value_124 = 0;
                value_131 = 0;
                text_328 = "Reading engine sounds...";
                value_129 = 0;
            }
            goto LABEL_556;
        }
        value_131 = -1072528923;
        value_129 = 84;
        value_130 = 0;
        value_124 = 0;
        text_328 = "Restore engine sound";
        value_123 = 0;
    LABEL_555:
        text_72 = 0;
    LABEL_556:
        text_71 = text_329;
        *text_329 = value_123;
        text_71[1] = value_130;
        text_71[2] = value_129;
        text_78 = text_328;
        text_71[3] = 0;
        *((uint32 *)text_71 + 1) = value_124;
        *((uint64 *)text_71 + 1) = text_78;
        *((uint128 *)text_71 + 1) = 0u;
        *((uint32 *)text_71 + 8) = 0;
        *((uint32 *)text_71 + 9) = value_131;
        goto LABEL_557;
    case 0x7Bu:
        nth_class_vehicle = get_nth_class_vehicle(favourite_vehicle_index_23);
        if (nth_class_vehicle < 0)
            goto LABEL_675;
        nth_class_vehicle_2 = nth_class_vehicle;
        value_117 = 16LL * (uint32)nth_class_vehicle;
        value_118 = *(uint32 *)&((uint8 *)&data_2668f0)[value_117 + 8];
        pointer_14 = &((uint8 *)&data_2668f0)[value_117];
        vehicle_name = get_vehicle_name_by_hash(value_118);
        if (vehicle_name && *vehicle_name) {
            append_string(text_328, vehicle_name);
        } else {
            text_77 = translate_text("Vehicle ");
            append_string_15 = append_string(text_328, text_77);
            append_hex_number(append_string_15, value_118);
        }
        ii = pointer_14[12];
        value_124 = nth_class_vehicle_2 + 1;
        value_129 = 84;
        value_123 = 0;
        value_130 = 0;
    LABEL_553:
        value_131 = menu_pages_data_281950[ii];
        goto LABEL_555;
    case 0x96u:
        if (nearby_ped_count != 0 && (uint32)favourite_vehicle_index_23 < 0x40) {
            current_selected_item_category_2 = current_selected_item_category_9;
            text_74 = text_329;
            text_75 = text_328;
            text_76 = (char *)&data_2efc70 + 4 * current_selected_item_category_9;
            *(uint64 *)text_329 = 2;
            *((uint64 *)text_74 + 1) = text_75;
            *((uint64 *)text_74 + 2) = text_76;
            AT(uint128, text_74, 24) = menu_pages_block_241e30;
            *((uint64 *)text_74 + 5) = 0;
            value_128 = 24 * current_selected_item_category_2;
            ped_display_name = build_ped_display_name(text_75, *(int16 *)(nearby_ped_list + 24 * current_selected_item_category_2 + 16),
                                                      (uint64 *)(24 * current_selected_item_category_2 + nearby_ped_list));
            append_string_14 = append_string(ped_display_name, " (");
            append_number_6 = append_number(append_string_14, *(int16 *)(nearby_ped_list + value_128 + 18));
            text_32 = " m)";
            goto LABEL_294;
        }
        text_61 = "Looking for peds...";
        if (!nearby_list_refresh_flags)
            text_61 = "No peds nearby";
        goto LABEL_470;
    case 0xA1u:
        if ((uint32)favourite_vehicle_index_23 == 2) {
            vector_2 = (Vec128)menu_pages_block_241f30;
            text_2 = text_329;
            *(uint64 *)text_329 = 3;
            *((uint64 *)text_2 + 1) = "Target guard (0 = all)";
            current_aim_offset_side_percent = &animation_target_limit;
        LABEL_304:
            *((uint64 *)text_2 + 2) = current_aim_offset_side_percent;
            goto LABEL_506;
        }
        if ((uint32)favourite_vehicle_index_23 == 1) {
            text_2 = text_329;
            *(uint64 *)text_329 = 2;
            *((uint64 *)text_2 + 1) = "Keep earlier animations";
            current_radio_boost_setting = &int_2ca894;
        LABEL_564:
            *((uint64 *)text_2 + 2) = current_radio_boost_setting;
            goto LABEL_442;
        }
        if ((uint32)favourite_vehicle_index_23) {
            value_134 = favourite_vehicle_index_23 - 3;
            if ((int)favourite_vehicle_index_23 - 3 < guard_list_row_count) {
                text_79 = text_329;
                text_80 = text_328;
                value_135 = favourite_vehicle_index_23 + 61;
                *(uint32 *)text_329 = 4784128;
                text_81 = (int64)(text_80 + 72);
                *((uint32 *)text_79 + 1) = value_135;
                *((uint64 *)text_79 + 1) = text_80;
                *((uint64 *)text_79 + 2) = 0;
                AT(uint128, text_79, 24) = 0u;
                *((uint64 *)text_79 + 5) = 0;
                text_82 = guard_list_rows + 88LL * value_134 + 16;
            LABEL_568:
                copy_utf8_string(text_80, text_81, text_82);
                return 1;
            }
            text_2 = text_329;
            text_70 = "Nothing is playing";
            goto LABEL_817;
        }
        text_2 = text_329;
        *(uint64 *)text_329 = 0x400490000LL;
        text_56 = "Stop all animations";
    LABEL_440:
        *((uint64 *)text_2 + 1) = text_56;
    LABEL_441:
        *((uint64 *)text_2 + 2) = 0;
    LABEL_442:
        vector_2 = AS(Vec128, 0u);
    LABEL_506:
        AT(Vec128, text_2, 24) = vector_2;
    LABEL_507:
        *((uint64 *)text_2 + 5) = 0;
        return 1;
    }
    if (arg_1 - 100 > 7)
        goto LABEL_953;
    value_119 = 131;
    if (!_bittest(&value_119, arg_1 - 100))
        goto LABEL_953;
    value_120 = 0;
    *text_328 = 0;
    if (arg_1 == 100) {
        if (weapon_editor_target_kind != 2)
            value_87 = 4 * (weapon_editor_target_kind != 0);
        if ((uint32)favourite_vehicle_index_23 < value_87) {
            favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 + 5);
            if (weapon_editor_target_kind == 2)
                value_121 = -5;
            else
                value_121 = 4 * (weapon_editor_target_kind == 0) - 4;
            value_101 = (int64)&menu_pages_data_23d1e0;
            value_100 = 48LL * (uint32)(value_121 + favourite_vehicle_index_23);
        LABEL_412:
            wide_12 = AT(uint128, value_100, value_101);
            wide_13 = *(uint128 *)(value_100 + value_101 + 16);
            wide_14 = wide_13;
            wide_15 = *(uint128 *)(value_100 + value_101 + 32);
            text_51 = text_329;
        LABEL_413:
            *((uint128 *)text_51 + 1) = wide_14;
            *((uint128 *)text_51 + 2) = wide_15;
            *(uint128 *)text_51 = wide_12;
            *((uint128 *)text_51 + 1) = wide_13;
            return 1;
        }
        if (weapon_editor_target_kind == 2)
            value_120 = -5;
        else
            value_120 = 4 * (weapon_editor_target_kind == 0) - 4;
    }
    current_weapon_editor_data = weapon_editor_data;
    value_139 = *(uint32 *)weapon_editor_data;
    if (*(uint32 *)weapon_editor_data != 2) {
        if (arg_1 == 100) {
            if (value_139 == -2) {
                text_70 = "No such bodyguard / ped";
            } else {
                if (value_139) {
                    value_147 = weapon_editor_target_kind == 0;
                    text_97 = "Hold a gun to edit it";
                    text_70 = "No gun to edit in its hands";
                    goto LABEL_814;
                }
                text_70 = "Reading the weapon...";
            }
        } else {
            text_70 = "Weapon changed: go back";
        }
    LABEL_816:
        text_2 = text_329;
        goto LABEL_817;
    }
    value_140 = favourite_vehicle_index_23 + value_120;
    if (arg_1 != 100) {
        if (arg_1 == 107) {
            nth_entry_2 = get_nth_entry_of_type(value_140);
            if (nth_entry_2 >= 0) {
                text_88 = text_329;
                text_89 = text_328;
                nth_entry = nth_entry_2;
                goto LABEL_604;
            }
        LABEL_675:
            get_radio_station_list();
            goto LABEL_676;
        }
        current_weapon_mod_option_list = weapon_mod_option_list;
        if (!AT(uint32, weapon_mod_option_list, 4) ||
            (current_spawned_ped_slot_ids = selected_list_owner_id, *(uint32 *)weapon_mod_option_list != selected_list_owner_id)) {
            text_2 = text_329;
            text_70 = "Reading...";
            goto LABEL_817;
        }
        text_90 = text_329;
        text_91 = text_328;
        value_142 = value_140 - AT(uint32, weapon_mod_option_list, 8);
        *(uint32 *)text_329 = 3997696;
        *((uint32 *)text_90 + 1) = value_140;
        *((uint64 *)text_90 + 1) = text_91;
        *((uint64 *)text_90 + 2) = 0;
        AT(uint128, text_90, 24) = 0u;
        *((uint64 *)text_90 + 5) = data_265828;
        LOW32(current_page_entry_list_7) = value_142;
        if (value_142 < 0) {
            text_128 = translate_text("None");
            append_string(text_328, text_128);
            value_190 = *(uint32 *)(current_weapon_editor_data + 32 * current_spawned_ped_slot_ids + 60) == 0;
        } else {
            if ((int)current_page_entry_list_7 >= AT(uint32, current_weapon_mod_option_list, 4))
                goto LABEL_952;
            current_page_entry_list = (uint32)current_page_entry_list_7;
            current_page_entry_list_2 = 0;
            current_page_entry_list_3 = (uint32)current_page_entry_list_7;
            while (1) {
                value_65 = current_page_entry_list-- == 0;
                if (value_65)
                    break;
                remap_component_hash_2 =
                    remap_component_hash(*(uint32 *)(current_weapon_mod_option_list + 4 * current_page_entry_list + 12));
                component_definition = find_component_definition(remap_component_hash_2, &wide_34);
                current_weapon_mod_option_list = weapon_mod_option_list;
                if (component_definition)
                    goto LABEL_948;
                ++current_page_entry_list_2;
            }
            current_page_entry_list_2 = current_page_entry_list_7;
        LABEL_948:
            current_page_entry_list_6 = current_page_entry_list_3;
            value_197 = *(uint32 *)(current_weapon_mod_option_list + 4 * current_page_entry_list_3 + 12);
            value_198 = 32 * current_spawned_ped_slot_ids;
            format_part_name(text_328, value_197, weapon_editor_data + 32 * current_spawned_ped_slot_ids + 56,
                             current_page_entry_list_2 + 1);
            current_weapon_mod_option_list = weapon_mod_option_list;
            value_190 = *(uint32 *)(weapon_mod_option_list + 4 * current_page_entry_list_6 + 12) ==
                        *(uint32 *)(weapon_editor_data + value_198 + 60);
        }
        text_132 = data_265828;
        if (value_190)
            text_132 = "Current";
        *((uint64 *)text_329 + 5) = text_132;
    LABEL_952:
        if ((int)current_page_entry_list_7 < AT(uint32, current_weapon_mod_option_list, 4))
            return 1;
        goto LABEL_953;
    }
    if (value_140 >= (int)build_grouped_row_layout(&wide_34))
        goto LABEL_675;
    value_141 = *((char *)&wide_34 + value_140);
    if (value_141 >= 0) {
        text_88 = text_329;
        text_89 = text_328;
        nth_entry = *((char *)&wide_34 + value_140);
    LABEL_604:
        build_mod_part_row(text_88, text_89, nth_entry);
        return 1;
    }
    if ((uint8)value_141 == 0xFA) {
        text_2 = text_329;
        vector_2 = (Vec128)menu_pages_block_2410d0;
        value_106 = 0xFFFFFFFE003D0000LL;
        text_55 = "Reset look to stock";
    LABEL_436:
        *(uint64 *)text_2 = value_106;
    LABEL_437:
        *((uint64 *)text_2 + 1) = text_55;
        goto LABEL_505;
    }
    if ((uint8)value_141 == 255) {
        pointer_16 = &data_26f930;
        value_187 = 0;
        current_page_entry_list_7 = page_entry_list;
        while (value_187 != 111) {
            if (*pointer_16 == AT(uint32, current_weapon_editor_data, 4)) {
                current_page_entry_list_4 = (uint8 *)current_page_entry_list_7;
                if (!page_row_marks[value_187])
                    current_page_entry_list_4 = &data_27c1a0[*((uint16 *)pointer_16 + 11)];
                append_string(text_328, current_page_entry_list_4);
            }
            current_page_entry_list_7 += 32;
            ++value_187;
            pointer_16 += 7;
        }
        text_124 = text_329;
        *(uint64 *)text_329 = 5;
        *((uint64 *)text_124 + 1) = "Weapon";
        *((uint64 *)text_124 + 2) = 0;
        text_125 = text_328;
        AT(uint128, text_124, 24) = 0u;
        *((uint64 *)text_124 + 5) = text_125;
    } else {
        if ((value_141 & 0xFFFFFFFE) == 0xFFFFFFF8) {
            text_2 = text_329;
            text_102 = "Max out + gold";
            value_173 = -1695105481;
            value_172 = value_141 | 4;
            if ((uint8)value_141 == 0xF9) {
                text_102 = "Max out (best parts)";
                value_173 = 1386679441;
            }
            *(uint32 *)text_329 = 3997696;
            goto LABEL_728;
        }
        if ((uint8)value_141 >= 0xFCu) {
            value_194 = (uint32)(-2 - value_141);
            text_2 = text_329;
            value_195 = -1695105481;
            text_131 = ((char **)&pointer_23d2d0)[value_194];
            if ((uint8)value_141 == 0xFD)
                value_195 = -2062694130;
            value_196 = 1076029628;
            if ((uint8)value_141 != 0xFE)
                value_196 = value_195;
            *(uint32 *)text_329 = 27393;
            *((uint32 *)text_2 + 1) = value_194;
        LABEL_1137:
            *((uint64 *)text_2 + 1) = text_131;
            *((uint128 *)text_2 + 1) = 0u;
            *((uint32 *)text_2 + 8) = 0;
            *((uint32 *)text_2 + 9) = value_196;
            goto LABEL_507;
        }
    }
    if ((uint8)value_141 != 0xF7)
        return 1;
LABEL_953:
    radio_station_list = get_radio_station_list();
    if (arg_1 - 105 <= 4 && (value_199 = 25, _bittest(&value_199, arg_1 - 105))) {
        *text_328 = 0;
    } else {
        if (arg_1 - 200 >= 5)
            goto LABEL_676;
        value_65 = (uint32)favourite_vehicle_index_23 < 0xB;
        *text_328 = 0;
        if (!value_65 && arg_1 == 204) {
            value_204 = favourite_vehicle_index_23 - 11;
            if (value_204 >= (uint32)get_custom_track_count())
                goto LABEL_984;
            text_133 = text_328;
            append_string_25 = text_328 + 64;
            media_track_block = get_media_track_block();
            append_number(append_string_25, *(uint32 *)(media_track_block + 72LL * value_204 + 144));
            LOW32(text_327) = 5 * (venue_station_slots[value_204] == 0);
            value_205 = data_2f2940[value_204] + 256;
            get_track_title(value_204, text_133);
            vector_3 = AS(Vec128, 0u);
            text_42 = "Playing";
            if (media_selected_item != (uint32)favourite_vehicle_index_23 - 10)
                text_42 = append_string_25;
            text_2 = text_329;
            *text_329 = text_327;
            AT(uint16, text_2, 1) = 15872;
            text_2[3] = 0;
            *((uint32 *)text_2 + 1) = value_205;
            goto LABEL_966;
        }
    }
    if (arg_1 == 109) {
        if ((int)favourite_vehicle_index_23 >= radio_track_count) {
            text_135 = "No songs on this station";
            if (radio_list_cache_id == 255)
                text_135 = "Radio is off";
            if (radio_list_cache_id < 0)
                text_135 = "Radio is off";
            text_134 = text_329;
            *(uint64 *)text_329 = 5;
            *((uint64 *)text_134 + 1) = text_135;
            goto LABEL_983;
        }
        current_station_track_table = station_track_table;
        value_201 = 16 * current_selected_item_category_9;
        text_133 = text_328;
        sanitize_label_text(text_328, *(uint64 *)(station_track_table + 16 * current_selected_item_category_9 + 8) + 12LL, 64);
        append_track_names(text_133 + 64, *(uint64 *)(current_station_track_table + value_201 + 8), 60);
        vector_3 = AS(Vec128, 0u);
        value_202 = favourite_vehicle_index_23 + 4096;
        text_42 = "Playing";
        if (*(uint64 *)(station_track_table + value_201 + 8) != current_radio_track_id)
            text_42 = text_133 + 64;
        text_2 = text_329;
        *(uint32 *)text_329 = 4063232;
        *((uint32 *)text_2 + 1) = value_202;
    LABEL_966:
        *((uint64 *)text_2 + 1) = text_133;
        goto LABEL_486;
    }
    if (arg_1 == 108) {
        if ((int)favourite_vehicle_index_23 < radio_station_count) {
            station_index = radio_station_order[current_selected_item_category_9];
            station_2 = get_station_by_index(radio_station_list, station_index);
            if (station_2) {
                station_3 = station_2;
                LOW32(text_327) = get_station_kind_flags(station_2);
                current_current_radio_station_index = current_radio_station_index;
                if (radio_list_page_id)
                    value_200 = *(uint64 *)(radio_station_names + 8 * current_selected_item_category_9);
                else
                    value_200 = 0;
                format_station_name_2 = format_station_name(text_328, (int64)(text_328 + 192), station_3, value_200);
                if (current_current_radio_station_index == station_index) {
                    text_156 = "Playing";
                } else if ((uint32)text_327 > 1) {
                    text_156 = "Hidden";
                } else {
                    text_156 = "Locked";
                    if (!(uint32)text_327)
                        text_156 = data_265828;
                }
                text_164 = text_329;
                *(uint32 *)text_329 = 4063232;
                *((uint32 *)text_164 + 1) = station_index + 256;
                *((uint64 *)text_164 + 1) = format_station_name_2;
                *((uint64 *)text_164 + 2) = 0;
                AT(uint128, text_164, 24) = 0u;
                *((uint64 *)text_164 + 5) = text_156;
                if (radio_list_page_id != 2) {
                    if (radio_list_page_id) {
                        text_165 = text_329;
                        current_selected_item_category_5 = current_selected_item_category_9;
                        *(uint16 *)text_329 = 27905;
                        *((uint32 *)text_165 + 1) = radio_station_order[current_selected_item_category_5];
                        *((uint32 *)text_165 + 9) = 1322370617;
                    }
                    return 1;
                }
                text_71 = text_329;
                *((uint32 *)text_329 + 1) = favourite_vehicle_index_23 + 512;
                station_name_hash = get_station_name_hash(station_3);
                text_72 = data_265828;
                if (station_name_hash == current_station_name_hash)
                    text_72 = "Selected";
            LABEL_557:
                *((uint64 *)text_71 + 5) = text_72;
                return 1;
            }
        }
        text_134 = text_329;
        *(uint64 *)text_329 = 5;
        *((uint64 *)text_134 + 1) = "No stations";
    LABEL_983:
        *((uint64 *)text_134 + 2) = 0;
        outfit_packs_block = (uint32)favourite_vehicle_index_23 == 0;
        AT(uint128, text_134, 24) = 0u;
        *((uint64 *)text_134 + 5) = data_265828;
        if (outfit_packs_block)
            return 1;
        goto LABEL_984;
    }
    fixed_page_layout = (char *)get_fixed_page_layout(arg_1, (int *)&wide_34);
    if ((int)favourite_vehicle_index_23 < (int)wide_34) {
        value_203 = fixed_page_layout[current_selected_item_category_9];
        if (value_203 < 0) {
            text_83 = text_329;
            current_selected_brand_group_10 = current_selected_brand_group_14;
            value_214 = *((int *)&menu_pages_data_281a18 + (uint8) ~(uint8)value_203);
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group_10 + 3) = 0;
            *current_selected_brand_group_10 = 0;
            text_84 = (char *)&menu_pages_data_281a18 + value_214;
            goto LABEL_1018;
        }
        current_current_radio_station_index_2 = current_radio_station_index;
        station_4 = get_station_by_index(radio_station_list, current_radio_station_index);
        if (station_4)
            current_spawned_ped_slot_ids = current_radio_track_id;
        else
            current_spawned_ped_slot_ids = 0;
        LOW32(current_page_entry_list_7) = (uint8)value_203;
        if ((uint8)value_203 <= 2u && is_radio_track_timer_on) {
            text_157 = menu_pages_pointer_23d2f0[value_203];
            if ((uint32)current_page_entry_list_7) {
                if ((media_player_feature_bits & 2) == 0) {
                    text_72 = data_265828;
                LABEL_1122:
                    text_71 = text_329;
                    wide_17 = 0u;
                    *(uint64 *)text_329 = 5;
                    *((uint64 *)text_71 + 1) = text_157;
                LABEL_839:
                    *((uint64 *)text_71 + 2) = 0;
                    AT(uint128, text_71, 24) = wide_17;
                    goto LABEL_557;
                }
                value_229 = (uint8)value_203 == 1;
                current_media_artist_text = (const char *)&media_artist_text;
                text_72 = (char *)&media_title_text;
            } else {
                if ((media_player_feature_bits & 1) == 0) {
                    text_72 = "AirPlay (receiver not running)";
                    goto LABEL_1122;
                }
                value_229 = (media_player_feature_bits & 2) == 0;
                current_media_artist_text = "AirPlay (nothing connected)";
                text_72 = "AirPlay";
            }
            if (value_229)
                text_72 = (char *)current_media_artist_text;
            goto LABEL_1122;
        }
        if ((uint8)value_203 > 2u || !is_radio_paused_custom) {
            switch ((int)current_page_entry_list_7) {
            case 0:
                if (station_4) {
                    text_42 = (char *)format_station_name(text_328, (int64)(text_328 + 192), station_4, 0);
                } else {
                    text_42 = "...";
                    if (current_current_radio_station_index_2 == 255)
                        text_42 = "Radio off";
                }
                text_2 = text_329;
                text_116 = "Station";
                goto LABEL_915;
            case 1:
            case 2:
                if (current_spawned_ped_slot_ids == 0 || (uint32)current_page_entry_list_7 != 1) {
                    if (current_spawned_ped_slot_ids)
                        append_track_names(text_328, current_spawned_ped_slot_ids, 100);
                } else {
                    sanitize_label_text(text_328, current_spawned_ped_slot_ids + 12, 64);
                }
                text_225 = "Artist";
                text_100 = data_265828;
                text_99 = text_329;
                if ((uint8)value_203 == 1)
                    text_225 = "Track";
                if (station_4)
                    text_100 = "-";
                outfit_packs_block = current_spawned_ped_slot_ids == 0;
                *(uint64 *)text_329 = 5;
                *((uint64 *)text_99 + 1) = text_225;
                if (!outfit_packs_block)
                    text_100 = text_328;
                *((uint64 *)text_99 + 2) = 0;
                AT(uint128, text_99, 24) = 0u;
                goto LABEL_674;
            case 3:
                text_218 = text_328;
                text_219 = data_265828;
                if (station_4)
                    text_219 = text_328;
                media_playback_position = get_media_playback_position(station_4 != 0, buffer_2);
                append_time_minutes_seconds_2 = (uint8 *)append_time_minutes_seconds(text_218, media_playback_position / 1000);
                append_string_52 = append_string(append_time_minutes_seconds_2, " / ");
                value_263 = 0;
                if (buffer_2[0] > 0)
                    value_263 = buffer_2[0] / 0x3E8u;
                append_time_minutes_seconds(append_string_52, value_263);
                text_220 = text_329;
                *(uint64 *)text_329 = 5;
                *((uint64 *)text_220 + 1) = "Time";
                *((uint64 *)text_220 + 2) = 0;
                AT(uint128, text_220, 24) = 0u;
                goto LABEL_1306;
            case 4:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x1003E0000LL;
                text_56 = "Skip track";
                goto LABEL_440;
            case 5:
                text_221 = text_329;
                *(uint64 *)text_329 = 0x5003E0000LL;
                *((uint64 *)text_221 + 1) = "Forward 30 seconds";
                *((uint64 *)text_221 + 2) = 0;
                AT(uint128, text_221, 24) = 0u;
                *((uint64 *)text_221 + 5) = 0;
                if (!is_radio_track_timer_on && !is_radio_paused_custom)
                    return 1;
                text_162 = "Previous track";
                goto LABEL_1059;
            case 6:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x2003E0000LL;
                text_56 = "Next station";
                goto LABEL_440;
            case 7:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x3003E0000LL;
                text_56 = "Previous station";
                goto LABEL_440;
            case 8:
                text_2 = text_329;
                vector_2 = (Vec128)menu_pages_block_2425a0;
                text_216 = "Stations";
                *(uint64 *)text_329 = 27649;
                goto LABEL_1374;
            case 9:
                text_2 = text_329;
                *(uint64 *)text_329 = -4294939391LL;
                text_216 = "Songs of this station";
                goto LABEL_1316;
            case 10:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x100006C01LL;
                text_216 = "Songs of all stations";
            LABEL_1316:
                vector_2 = (Vec128)menu_pages_block_2411d0;
                goto LABEL_1374;
            case 11:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "Radio on foot (headphones)";
                current_radio_boost_setting = &radio_boost_setting;
                goto LABEL_564;
            case 12:
                text_2 = text_329;
                text_222 = "Radio on";
                if (station_4)
                    text_222 = "Radio off";
                *(uint64 *)text_329 = 0x4003E0000LL;
            LABEL_1321:
                *((uint64 *)text_2 + 1) = text_222;
                goto LABEL_441;
            case 13:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "AirPlay station on the wheel";
                current_radio_boost_setting = &radio_menu_switch_one;
                goto LABEL_564;
            case 15:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x6003E0000LL;
                text_56 = "AirPlay: play / pause";
                goto LABEL_440;
            case 16:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "AirPlay: auto pause";
                current_radio_boost_setting = &radio_menu_option_value;
                goto LABEL_564;
            case 17:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "Leonida Player on the wheel";
                current_radio_boost_setting = &radio_page_option_value;
                goto LABEL_564;
            case 18:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x7003E0000LL;
                text_56 = "Next song";
                goto LABEL_440;
            case 19:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x8003E0000LL;
                text_56 = "Previous song";
                goto LABEL_440;
            case 20:
                text_2 = text_329;
                *(uint64 *)text_329 = 0x9003E0000LL;
                text_56 = "Play / pause";
                goto LABEL_440;
            case 21:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "Shuffle";
                current_radio_boost_setting = &int_2f2c28;
                goto LABEL_564;
            case 22:
                media_mailbox = get_media_mailbox();
                current_media_player_state_bits = media_player_state_bits;
                media_mailbox_2 = media_mailbox;
                if ((media_player_state_bits & 2) != 0) {
                    text_223 = text_328;
                    if (LOW8(ymmword_2F2BC0.m256_f32[0])) {
                        utf8_string_8 = copy_utf8_string(text_328, (int64)(text_328 + 90), &now_playing_text_three);
                        text_223 = append_string(utf8_string_8, " - ");
                    }
                    copy_utf8_string(text_223, (int64)(text_328 + 192), &now_playing_text_one);
                }
                outfit_packs_block = (current_media_player_state_bits & 1) == 0;
                text_42 = "Copy MP3s to /data/leonida/player";
                value_264 = ~current_media_player_state_bits;
                if (outfit_packs_block)
                    text_42 = "Helper not running";
                if ((value_264 & 3) == 0) {
                    if (media_mailbox_2 && !AT(uint32, media_mailbox_2, 16))
                        text_42 = "Paused";
                    else
                        text_42 = text_328;
                }
                text_2 = text_329;
                text_116 = "Song";
            LABEL_915:
                *(uint64 *)text_2 = 5;
                goto LABEL_916;
            case 23:
                vector_2 = v_pmovsxwd((Vec128)0xA01900000uLL);
                text_2 = text_329;
                *(uint64 *)text_329 = 3;
                *((uint64 *)text_2 + 1) = "Volume (%)";
                current_aim_offset_side_percent = &menu_delay_setting;
                goto LABEL_304;
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
                value_219 = value_203 - 80;
                value_220 = (uint32)(value_203 - 24);
                text_2 = text_329;
                value_221 = (int64) * (&pointer_23d310 + value_220);
                *text_329 = 1;
                text_2[1] = value_219;
                *((uint16 *)text_2 + 1) = 0;
                *((uint32 *)text_2 + 1) = 0;
                *((uint64 *)text_2 + 1) = value_221;
                *((uint64 *)text_2 + 2) = 0;
                vector_4 = (Vec128)menu_pages_data_281a20[value_220];
                goto LABEL_586;
            case 29:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "Folder stations on the wheel";
                current_radio_boost_setting = &is_custom_radio_enabled;
                goto LABEL_564;
            case 30:
                media_track_block_2 = (uint32 *)get_media_track_block();
                value_265 = 0;
                if (media_track_block_2 && *media_track_block_2 == 826430293)
                    value_265 = media_track_block_2[2];
                text_224 = text_328;
                append_number(text_328, value_265);
                outfit_packs_block = (media_player_state_bits & 1) == 0;
                text_2 = text_329;
                text_42 = "Helper not running";
                *(uint64 *)text_329 = 0xD003E0000LL;
                text_116 = "Rescan folder stations";
                if (!outfit_packs_block)
                    text_42 = text_224;
            LABEL_916:
                *((uint64 *)text_2 + 1) = text_116;
                *((uint64 *)text_2 + 2) = 0;
                vector_3 = AS(Vec128, 0u);
                goto LABEL_487;
            case 31:
            case 32:
                current_radio_vehicle_switch = &radio_vehicle_switch;
                pointer_23 = &long_2f6a30;
                if ((uint8)value_203 == 31) {
                    pointer_23 = &long_2f6a28;
                    current_radio_vehicle_switch = &radio_player_switch;
                }
                pointer_24 = (uint64 *)*pointer_23;
                text_327 = (int64)current_radio_vehicle_switch;
                value_258 = *current_radio_vehicle_switch;
                replacement_station = pick_replacement_station(radio_station_list, *current_radio_vehicle_switch, buffer_2);
                value_259 = buffer_2[0];
                value_260 = value_258 - buffer_2[0];
                if (value_258 <= buffer_2[0]) {
                    if (replacement_station) {
                        format_station_name_3 = (char *)format_station_name(text_328, (int64)(text_328 + 192), replacement_station, 0);
                        goto LABEL_1473;
                    }
                } else {
                    if (value_260 <= 2) {
                        format_station_name_3 = (char *)*(&pointer_23d310 + value_258 + ~buffer_2[0] + 3);
                        goto LABEL_1473;
                    }
                    if (value_260 - 3 < (uint32)get_custom_track_count()) {
                        get_track_title(value_260 - 3, text_328);
                        goto LABEL_1474;
                    }
                    if (value_259 - value_258 >= -10) {
                        text_252 = translate_text("Folder station ");
                        append_string_54 = append_string(text_328, text_252);
                        append_number(append_string_54, value_260 - 2);
                        goto LABEL_1474;
                    }
                }
                format_station_name_3 = "...";
            LABEL_1473:
                text_328 = format_station_name_3;
            LABEL_1474:
                text_253 = text_328;
                for (jj = 0; jj != 35; ++jj)
                    pointer_24[jj] = text_253;
                outfit_packs_block = (uint32)current_page_entry_list_7 == 32;
                text_254 = text_329;
                text_255 = text_327;
                *pointer_24 = "Off";
                *(uint64 *)text_254 = 4;
                *((uint64 *)text_254 + 1) = "Station in every car";
                *((uint64 *)text_254 + 2) = text_255;
                AT(uint128, text_254, 24) = menu_pages_block_2410e0;
                *((uint64 *)text_254 + 5) = pointer_24;
                if (outfit_packs_block) {
                    text_256 = text_329;
                    *((uint64 *)text_329 + 1) = "Shop & club music";
                    *((uint32 *)text_256 + 9) = 765492811;
                }
                break;
            case 33:
                text_2 = text_329;
                *(uint64 *)text_329 = 2;
                *((uint64 *)text_2 + 1) = "Repeat one song";
                current_radio_boost_setting = &radio_shared_state_switch;
                goto LABEL_564;
            case 34:
                vector_3 = (Vec128)menu_pages_block_2422c0;
                text_2 = text_329;
                *(uint64 *)text_329 = 4;
                *((uint64 *)text_2 + 1) = "Seek step (L2 / R2 on the wheel)";
                *((uint64 *)text_2 + 2) = &int_2cb938;
                text_42 = (char *)&menu_pages_pointer_23d340;
                goto LABEL_487;
            default:
                goto LABEL_676;
            }
            return 1;
        }
        text_158 = menu_pages_pointer_23d2f0[value_203];
        if ((uint32)current_page_entry_list_7) {
            if ((media_player_state_bits & 2) == 0) {
                text_159 = data_265828;
            LABEL_1118:
                text_328 = (char *)text_159;
            LABEL_1183:
                text_2 = text_329;
                text_42 = text_328;
                vector_3 = AS(Vec128, 0u);
                *(uint64 *)text_329 = 5;
                *((uint64 *)text_2 + 1) = text_158;
                goto LABEL_486;
            }
            value_241 = (uint8)value_203 == 1;
            current_now_playing_text_one = (const char *)&now_playing_text_one;
            current_now_playing_text_three = (const char *)&now_playing_text_three;
        } else {
            if ((media_player_state_bits & 1) == 0) {
                text_159 = "Leonida Player (helper not running)";
                goto LABEL_1118;
            }
            if (media_selected_item) {
                get_track_title(media_selected_item - 1, text_328);
                goto LABEL_1183;
            }
            value_241 = (media_player_state_bits & 2) == 0;
            current_now_playing_text_one = "Leonida Player (no songs)";
            current_now_playing_text_three = "Leonida Player";
        }
        if (value_241)
            current_now_playing_text_three = current_now_playing_text_one;
        text_328 = (char *)current_now_playing_text_three;
        goto LABEL_1183;
    }
LABEL_676:
    if (arg_1 - 198 < 2)
        goto LABEL_682;
    switch (arg_1) {
    case 0x85u:
        if (!menu_image_hook_target)
            break;
        if (!(uint32)favourite_vehicle_index_23) {
        LABEL_829:
            text_2 = text_329;
            *(uint64 *)text_329 = 5;
            *((uint64 *)text_2 + 1) = "Results for";
            *((uint64 *)text_2 + 2) = 0;
            AT(uint128, text_2, 24) = 0u;
            text_42 = data_2f6a60;
            goto LABEL_488;
        }
        value_169 = favourite_vehicle_index_23 - 1;
        if (AT(uint32, menu_search_data, 1516)) {
            if ((uint32)favourite_vehicle_index_23 == 1) {
            LABEL_830:
                text_2 = text_329;
                vector_2 = (Vec128)menu_pages_block_240fd0;
                value_106 = -4289658880LL;
                text_55 = "Search this list row by row";
                goto LABEL_436;
            }
            value_169 = favourite_vehicle_index_23 - 2;
        }
        value_170 = AT(uint32, menu_search_data, 1508);
        if (value_170) {
            value_171 = value_169 - 1;
            if (!value_169) {
                value_383 = -3;
            LABEL_861:
                value_171 = value_383;
            LABEL_862:
                text_119 = text_329;
                current_selected_brand_group_7 = current_selected_brand_group_14;
                text_120 = "Elsewhere in the menu";
                if (value_171 == -3)
                    text_120 = "On this page";
                *text_329 = 6;
                *(uint32 *)((char *)current_selected_brand_group_7 + 3) = 0;
                *current_selected_brand_group_7 = 0;
                *((uint64 *)text_119 + 1) = text_120;
                goto LABEL_311;
            }
            if (value_169 <= value_170) {
            LABEL_827:
                if (value_171 != -2) {
                    if (value_171 == -1)
                        goto LABEL_829;
                    if (value_171 < 0)
                        goto LABEL_862;
                    if (value_171 >= AT(uint32, menu_search_data, 1504))
                        return 1;
                    history_page = *(uint8 *)(menu_search_data + 4LL * (uint32)value_171 + 1024);
                    if ((uint32)get_menu_row((char **)*(uint8 *)(menu_search_data + 4LL * (uint32)value_171 + 1024),
                                             *(uint16 *)(menu_search_data + 4LL * (uint32)value_171 + 1026), (int64)&text_325,
                                             (int64)text_328)) {
                        text_122 = text_326;
                    } else {
                        text_122 = "?";
                        memset(&vector_6, 0, sizeof(vector_6));
                        text_325 = 0;
                        text_326 = "?";
                    }
                    text_188 = text_328 + 192;
                    text_189 = text_328;
                    if (text_122 >= text_328 && text_122 < text_328 + 192) {
                        while (text_122 < text_328 + 191) {
                            outfit_packs_block = *text_122 == 0;
                            text_189 = ++text_122;
                            if (outfit_packs_block)
                                goto LABEL_1193;
                        }
                        text_189 = text_122;
                    }
                LABEL_1193:
                    pointer_21 = (char **)(text_328 + 191);
                    if (text_189 <= text_328 + 184)
                        pointer_21 = (char **)text_189;
                    *(uint8 *)pointer_21 = 0;
                    pointer_1 = pointer_21;
                    parent_index_path = build_parent_index_path(menu_search_data, history_page, buffer_2);
                    if (parent_index_path <= 1) {
                        page_title = get_page_title(history_page);
                        copy_utf8_string(pointer_1, text_188, page_title);
                    }
                    parent_index_path_2 = parent_index_path;
                    value_251 = 0;
                    text_327 = (int64)pointer_1;
                LABEL_1198:
                    value_252 = value_251;
                    while (1) {
                        value_251 = value_252 + 1;
                        if (value_252 + 1 >= parent_index_path_2)
                            break;
                        menu_row = get_menu_row((char **)(uint32)buffer_2[value_252],
                                                *(uint16 *)(menu_search_data + 2LL * buffer_2[value_252 + 1] + 512), (int64)buffer_1,
                                                (int64)&wide_34);
                        value_252 = value_251;
                        if (menu_row) {
                            if (value_251 != 1)
                                text_327 = (int64)copy_utf8_string(text_327, text_188, " > ");
                            text_190 = translate_text(text_324);
                            text_327 = (int64)copy_utf8_string(text_327, text_188, text_190);
                            goto LABEL_1198;
                        }
                    }
                    amount_3 = vector_6.m256_f32[5];
                    text_191 = text_326;
                    text_2 = text_329;
                    value_253 = 2031478856;
                    outfit_packs_block = LOW32(vector_6.m256_f32[5]) == 0;
                    *(uint32 *)text_329 = 5308416;
                    *((uint32 *)text_2 + 1) = value_171;
                    *((uint64 *)text_2 + 1) = text_191;
                    *((uint128 *)text_2 + 1) = 0u;
                    if (!outfit_packs_block)
                        value_253 = LOW32(amount_3);
                    *((uint32 *)text_2 + 8) = 0;
                    *((uint32 *)text_2 + 9) = value_253;
                LABEL_112:
                    *((uint64 *)text_2 + 5) = pointer_1;
                    return 1;
                }
                goto LABEL_830;
            }
            value_169 = value_171 - value_170;
        }
        if (!value_169) {
            value_383 = -4;
            goto LABEL_861;
        }
        value_171 = value_170 + value_169 - 1;
        goto LABEL_827;
    case 0x8Du:
        value_163 = 0;
        switch ((uint32)favourite_vehicle_index_23 + 5 * ((uint32)favourite_vehicle_index_23 < 5)) {
        case 5:
            text_101 = (char *)&menu_pages_data_281a84;
            value_164 = (uint32)favourite_vehicle_index_23 >= 5;
        LABEL_697:
            text_84 = &text_101[*(int *)&text_101[4 * value_164]];
        LABEL_698:
            text_83 = text_329;
            current_selected_brand_group_3 = current_selected_brand_group_14;
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group_3 + 3) = 0;
            *current_selected_brand_group_3 = 0;
            goto LABEL_1018;
        case 6:
            LOW8(value_163) = (uint32)favourite_vehicle_index_23 >= 5;
            value_183 = (uint32)favourite_vehicle_index_23 >= 5;
            if (header_picture_load_states[value_183] != 2) {
                text_115 = "None";
                if (!header_picture_load_states[value_183])
                    text_115 = "Game default";
                text_107 = translate_text(text_115);
                goto LABEL_810;
            }
            value_184 = 0;
            text_327 = "...";
            while (is_helper_station_list_ready() && value_184 < AT(uint32, picture_loader_shared, 4112)) {
                helper_station_name_2 = read_helper_station_name(value_184++, text_328);
                if (helper_station_name_2 == theme_custom_colors[value_183]) {
                    text_107 = text_328;
                LABEL_810:
                    text_327 = (int64)text_107;
                    break;
                }
            }
            text_2 = text_329;
            vector_3 = (Vec128)menu_pages_block_242110;
            *(uint32 *)text_329 = 36353;
            *((uint32 *)text_2 + 1) = value_163;
            *((uint64 *)text_2 + 1) = "Picture";
            *((uint64 *)text_2 + 2) = 0;
            text_42 = (char *)text_327;
            goto LABEL_487;
        case 7:
            vector_3 = v_pmovsxbd((Vec128)0x200u);
            value_65 = (uint32)favourite_vehicle_index_23 < 5;
            text_2 = text_329;
            *(uint64 *)text_329 = 4;
            *((uint64 *)text_2 + 1) = "Picture fit";
            *((uint64 *)text_2 + 2) = &theme_toggle_values[!value_65];
            text_42 = (char *)menu_pages_pointer_23d3b0;
            goto LABEL_487;
        case 8:
            value_65 = (uint32)favourite_vehicle_index_23 < 5;
            text_2 = text_329;
            *(uint64 *)text_329 = 2;
            *((uint64 *)text_2 + 1) = "Under blur";
            current_radio_boost_setting = (int *)((char *)&theme_second_values + 4 * !value_65);
            goto LABEL_564;
        default:
            helper_media_block = get_helper_media_block();
            if (picture_loader_shared)
                value_185 = picture_loader_shared + 28LL * ((uint32)favourite_vehicle_index_23 >= 5) + 4120;
            else
                value_185 = 0;
            if (helper_media_block) {
                if (AT(uint32, helper_media_block, 4)) {
                    if (byte_2f532c) {
                        text_118 = "Out of memory";
                    } else {
                        value_192 = (uint32)favourite_vehicle_index_23 >= 5;
                        if (header_picture_load_states[value_192] != 2) {
                            text_123 = "-";
                            goto LABEL_875;
                        }
                        if (value_185 && AT(uint32, picture_loader_shared, 4096) == 1398032464) {
                            if (*(uint32 *)value_185 == 3 && AT(uint32, value_185, 8) == theme_custom_colors[value_192]) {
                                if (AT(uint32, value_185, 4) > 6u)
                                    value_193 = 0;
                                else
                                    value_193 = AT(int, value_185, 4);
                                text_118 = (char *)menu_pages_data_281aa4 + menu_pages_data_281aa4[value_193];
                            } else {
                                if (*(uint32 *)value_185 == 2 && AT(uint32, value_185, 8) == theme_custom_colors[value_192]) {
                                    append_number_18 = append_number(text_328, AT(uint16, value_185, 20));
                                    append_string_45 = append_string(append_number_18, "x");
                                    append_number_19 = append_number(append_string_45, AT(uint16, value_185, 22));
                                    if (AT(uint32, value_185, 24) >= 2u) {
                                        append_string_46 = append_string(append_number_19, ", ");
                                        append_number_20 = append_number(append_string_46, AT(uint32, value_185, 24));
                                        text_195 = text_328 + 64;
                                        text_196 = translate_text(" frames");
                                        copy_utf8_string(append_number_20, text_195, text_196);
                                    }
                                LABEL_876:
                                    text_2 = text_329;
                                    text_54 = "Status";
                                    vector_3 = AS(Vec128, 0u);
                                LABEL_877:
                                    *(uint64 *)text_2 = 5;
                                    goto LABEL_432;
                                }
                                text_118 = "Loading...";
                            }
                        } else {
                            text_118 = "Waiting for the helper";
                        }
                    }
                } else {
                    text_118 = "Not available (no kernel access)";
                }
            } else {
                text_118 = "Needs loader update";
            }
            text_123 = translate_text(text_118);
        LABEL_875:
            text_328 = text_123;
            goto LABEL_876;
        }
    case 0x8Eu:
        value_165 = title_page_variant & 1;
        value_166 = header_picture_load_states[value_165];
        if (is_helper_station_list_ready())
            value_167 = (AT(uint32, picture_loader_shared, 4108) << 11) & 0xFFF000;
        else
            value_167 = 0;
        value_180 = value_167 | ((uint32)value_165 << 24);
        if ((uint32)favourite_vehicle_index_23 <= 2) {
            current_selected_item_category_4 = current_selected_item_category_9;
            text_104 = "Selected";
            value_181 = favourite_vehicle_index_23 | value_180;
            text_105 = (char *)menu_pages_data_281a98 + menu_pages_data_281a98[current_selected_item_category_9];
            if (value_166 != (uint32)favourite_vehicle_index_23)
                text_104 = 0;
            if ((uint32)favourite_vehicle_index_23 == 2)
                text_104 = 0;
            text_106 = text_329;
            *(uint32 *)text_329 = 4849664;
            *((uint32 *)text_106 + 1) = value_181;
            *((uint64 *)text_106 + 1) = text_105;
            *((uint64 *)text_106 + 2) = 0;
            AT(Vec128, text_106, 24) = v_pslldq((Vec128)menu_pages_data_281a8c[current_selected_item_category_4], 12);
            *((uint64 *)text_106 + 5) = text_104;
            return 1;
        }
        if ((uint32)favourite_vehicle_index_23 == 3) {
            text_83 = text_329;
            current_selected_brand_group_4 = current_selected_brand_group_14;
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group_4 + 3) = 0;
            *current_selected_brand_group_4 = 0;
            text_84 = "Pictures";
            goto LABEL_1018;
        }
        helper_station_name = read_helper_station_name((int)favourite_vehicle_index_23 - 4, text_328);
        if (helper_station_name) {
            value_182 = (favourite_vehicle_index_23 - 1) | value_180;
            if (value_166 == 2) {
                outfit_packs_block = helper_station_name == theme_custom_colors[value_165];
                text_42 = " ";
                if (outfit_packs_block)
                    text_42 = "Selected";
            } else {
                text_42 = " ";
            }
            text_2 = text_329;
            text_45 = text_328;
            vector_3 = (Vec128)menu_pages_block_242110;
            *(uint32 *)text_329 = 4849664;
            *((uint32 *)text_2 + 1) = value_182;
        LABEL_485:
            *((uint64 *)text_2 + 1) = text_45;
        LABEL_486:
            *((uint64 *)text_2 + 2) = 0;
            goto LABEL_487;
        }
        if (get_helper_media_block()) {
            value_147 = !is_helper_station_list_ready();
            text_97 = "...";
            text_70 = "No pictures in /data/leonida/images";
        LABEL_814:
            if (value_147)
                text_70 = text_97;
            goto LABEL_816;
        }
        text_70 = "Needs loader update";
        goto LABEL_816;
    case 0x94u:
        if (!menu_image_hook_target)
            break;
        favourite_vehicle_index_8 = favourite_vehicle_index_23;
        for (kk = 0;; ++kk) {
            if ((AT(uint32, menu_shared_list_data, 1504) & ~(AT(int, menu_shared_list_data, 1504) >> 31)) == kk)
                goto LABEL_770;
            if (!kk || *(uint8 *)(menu_shared_list_data + 4 * kk + 1024) != *(uint8 *)(menu_shared_list_data + 4 * kk + 1020)) {
                value_65 = favourite_vehicle_index_8-- == 0;
                if (value_65)
                    break;
            }
            if (!favourite_vehicle_index_8)
                goto LABEL_769;
            --favourite_vehicle_index_8;
        }
        LOW32(kk) = ~(uint32)kk;
    LABEL_769:
        if ((uint32)kk == 120) {
        LABEL_770:
            text_2 = text_329;
            text_70 = "Nothing is switched on";
            goto LABEL_817;
        }
        if ((int)kk >= 0) {
            if ((uint32)get_page_row(*(uint8 *)(menu_shared_list_data + 4LL * (uint32)kk + 1024),
                                     *(uint16 *)(menu_shared_list_data + 4LL * (uint32)kk + 1026), text_329, (char **)text_328))
                return 1;
            break;
        }
        text_84 = get_page_title(*(uint8 *)(menu_shared_list_data + 4LL * (uint32) ~(uint32)kk + 1024));
        text_83 = text_329;
        current_selected_brand_group_6 = current_selected_brand_group_14;
        *text_329 = 6;
        *current_selected_brand_group_6 = 0;
        *(uint32 *)((char *)current_selected_brand_group_6 + 3) = 0;
    LABEL_1018:
        *((uint64 *)text_83 + 1) = text_84;
    LABEL_311:
        text_39 = text_327;
        *(uint128 *)text_327 = 0u;
        AT(uint128, text_39, 16) = 0u;
        return 1;
    case 0xBCu:
    LABEL_682:
        is_station_list_ready_2 = is_station_list_ready();
        current_spawned_ped_slot_ids = 0;
        value_162 = is_station_list_ready_2 && is_television_feed_alive();
        current_page_entry_list_7 = television_shared_data;
        television_shared_block = get_television_shared_block();
        if (value_162)
            current_spawned_ped_slot_ids = AT(uint32, current_page_entry_list_7, 4108);
        current_television_station_index = television_station_index;
        *text_328 = 0;
        if (arg_1 == 188) {
            if ((uint32)favourite_vehicle_index_23 >= (((uint32)channel_filter_kind | 0x300000000uLL) - 1) >> 32) {
                favourite_vehicle_index_9 = (channel_filter_kind == 0) + (uint32)favourite_vehicle_index_23 + 6;
            } else {
                value_168 = 2118;
                if (!channel_filter_kind)
                    value_168 = 132;
                favourite_vehicle_index_9 = (value_168 >> (4 * favourite_vehicle_index_23)) & 0xE;
            }
        } else {
            if (arg_1 == 199) {
                station_count = get_station_count_1b5bcd();
                current_selected_list_entry = selected_list_entry;
                station_count_2 = station_count;
                if (selected_list_entry >= 0) {
                    for (mm = 0; station_count_2 != mm; ++mm) {
                        if ((uint32)get_screen_entry_count(mm) == current_selected_list_entry) {
                            value_65 = (uint32)favourite_vehicle_index_23 == 0;
                            favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 - 1);
                            if (value_65)
                                goto LABEL_733;
                        }
                    }
                LABEL_740:
                    station_count_3 = (uint32)get_station_count_1b5bcd() == 0;
                    text_103 = "No channels";
                    text_61 = "...";
                    goto LABEL_741;
                }
                filtered_slots_2 = count_filtered_slots();
                if ((uint32)favourite_vehicle_index_23 >= filtered_slots_2)
                    goto LABEL_740;
                mm = favourite_vehicle_index_23 + channel_filter_kind * (station_count_2 - filtered_slots_2);
            LABEL_733:
                if (mm < 0 || !(uint32)read_station_data(buffer_2, (mm << 6) + 2048, 0x40u, current_television_station_index))
                    goto LABEL_740;
                value_388 = 0;
                copy_printable_utf8(text_328, 0xC0u, (char *)buffer_2);
                LOW32(current_item_name_strings_7) = AT(uint32, current_page_entry_list_7, 20);
                value_175 = AT(uint32, current_page_entry_list_7, 4140);
                LOW32(favourite_vehicle_index_23) = AT(uint32, current_page_entry_list_7, 24);
                value_176 = value_390 - 3;
                LOW8(current_selected_item_category_9) = value_391;
                value_177 = 5;
                if ((uint8)(value_390 - 3) >= 2u)
                    value_177 = 5 * ((value_391 & 2) != 0);
                LOW32(text_327) = value_177;
                value_178 = mm | (current_television_station_index << 12) & 0x7FFFE000 | 0x1000;
                channel_category_color = get_channel_category_color(value_389, &text_325);
                if ((uint32)current_item_name_strings_7 == mm) {
                    value_179 = favourite_vehicle_index_23 ^ value_175;
                    if (!(value_179 | (uint32)current_spawned_ped_slot_ids ^ 4)) {
                        text_72 = "Playing";
                    LABEL_890:
                        text_71 = text_329;
                        text_127 = text_328;
                        *text_329 = text_327;
                        AT(uint16, text_71, 1) = 18432;
                        text_71[3] = 0;
                        *((uint32 *)text_71 + 1) = value_178;
                        *((uint64 *)text_71 + 1) = text_127;
                        *((uint128 *)text_71 + 1) = 0u;
                        *((uint32 *)text_71 + 8) = 0;
                        *((uint32 *)text_71 + 9) = channel_category_color;
                        goto LABEL_557;
                    }
                    text_126 = "Error";
                    value_189 = ((uint32)current_spawned_ped_slot_ids ^ 5 | value_179) == 0;
                    text_72 = "Opening";
                } else {
                    if (value_176 < 2u) {
                        text_72 = "Unsupported";
                        goto LABEL_890;
                    }
                    value_189 = (current_selected_item_category_9 & 2) == 0;
                    text_126 = " ";
                    text_72 = "Offline";
                }
                if (value_189)
                    text_72 = text_126;
                goto LABEL_890;
            }
            if ((uint32)favourite_vehicle_index_23 == 4) {
            LABEL_722:
                text_2 = text_329;
                *text_329 = 5 * !is_station_list_ready_2;
                AT(uint16, text_2, 1) = 18432;
                text_2[3] = 0;
                *((uint32 *)text_2 + 1) = 2;
                text_70 = "Stop";
            LABEL_818:
                *((uint64 *)text_2 + 1) = text_70;
                goto LABEL_819;
            }
            favourite_vehicle_index_9 = favourite_vehicle_index_23;
            value_172 = favourite_vehicle_index_23 - 5;
            if ((uint32)favourite_vehicle_index_23 >= 5) {
                text_2 = text_329;
                text_102 = "Custom videos (experimental)";
                value_173 = 1795287611;
                if ((uint32)favourite_vehicle_index_23 == 5) {
                    text_102 = "M3U channels";
                    value_173 = 53787486;
                }
                *(uint32 *)text_329 = 48129;
            LABEL_728:
                *((uint32 *)text_2 + 1) = value_172;
                *((uint64 *)text_2 + 1) = text_102;
                *((uint128 *)text_2 + 1) = 0u;
                *((uint32 *)text_2 + 8) = 0;
                *((uint32 *)text_2 + 9) = value_173;
                goto LABEL_507;
            }
        }
        value_174 = current_spawned_ped_slot_ids - 3;
        switch (favourite_vehicle_index_9) {
        case 0:
            text_2 = text_329;
            *(uint64 *)text_329 = 2;
            *((uint64 *)text_2 + 1) = "Custom TV";
            current_radio_boost_setting = &tv_page_switch;
            goto LABEL_564;
        case 1:
            if (!television_shared_block) {
                text_110 = "Needs loader update";
                goto LABEL_1364;
            }
            if (byte_2f2edd) {
                text_110 = "Out of memory";
                goto LABEL_1364;
            }
            text_110 = "Off";
            if (tv_page_switch)
                text_110 = "Waiting for the helper";
            if (!value_162 || tv_page_switch == 0)
                goto LABEL_1364;
            if (television_station_count != 0 && (uint32)current_spawned_ped_slot_ids == 5) {
                if (AT(uint32, current_page_entry_list_7, 4112) != 2 || AT(int, current_page_entry_list_7, 4116) <= 0) {
                    if (AT(uint32, current_page_entry_list_7, 4112) > 6u)
                        value_248 = 0;
                    else
                        value_248 = AT(int, current_page_entry_list_7, 4112);
                    text_110 = (char *)menu_pages_data_281a34 + menu_pages_data_281a34[value_248];
                LABEL_1364:
                    text_2 = text_329;
                    pointer_1 = (char **)text_328;
                    text_44 = "Status";
                    wide_10 = 0u;
                    *(uint64 *)text_329 = 5;
                    if (text_110)
                        pointer_1 = (char **)text_110;
                    goto LABEL_344;
                }
                append_string_24 = append_string(text_328, "HTTP ");
                append_number(append_string_24, AT(uint32, current_page_entry_list_7, 4116));
            } else if (value_174 >= 2 || television_station_count == 0 || (uint32)current_spawned_ped_slot_ids == 1) {
                if (television_station_count == 0 || (uint32)current_spawned_ped_slot_ids == 1) {
                    text_110 = "Put .m3u in mods/tv/m3u";
                    goto LABEL_1364;
                }
                text_192 = text_328;
                append_number_17 = append_number(text_328, television_station_count);
                text_193 = translate_text(" channels");
                utf8_string_7 = copy_utf8_string(append_number_17, (int64)(text_192 + 80), text_193);
                if (AT(uint32, current_page_entry_list_7, 4132))
                    text_194 = translate_text(" (list cut)");
                else
                    text_194 = data_265828;
                copy_utf8_string(utf8_string_7, (int64)(text_192 + 192), text_194);
            } else {
                text_184 = text_328;
                text_185 = "Opening";
                text_186 = text_328 + 64;
                if ((uint32)current_spawned_ped_slot_ids == 4)
                    text_185 = "Playing";
                text_187 = translate_text(text_185);
                utf8_string_6 = copy_utf8_string(text_184, text_186, text_187);
                append_string_44 = append_string(utf8_string_6, ": ");
                if (AT(int, current_page_entry_list_7, 4136) >= 0 &&
                    (uint32)read_station_data(buffer_2, (AT(uint32, current_page_entry_list_7, 4136) << 6) + 2048, 0x40u,
                                              current_television_station_index)) {
                    value_388 = 0;
                    copy_printable_utf8(append_string_44, (uint32)text_328 - (uint32)append_string_44 + 192, (char *)buffer_2);
                }
            }
            text_110 = 0;
            goto LABEL_1364;
        case 2:
            for (nn = 0; nn != 64; ++nn) {
                if (value_174 > 1)
                    value_186 = 0;
                else
                    value_186 = *(uint8 *)(current_page_entry_list_7 + nn + 4220);
                *((uint8 *)&wide_34 + nn) = value_186;
            }
            value_387 = 0;
            copy_printable_utf8(text_328, 0xC0u, (char *)&wide_34);
            if (television_shared_block == 0 || !is_station_list_ready_2 || (AT(uint32, television_shared_block, 4) & 1) != 0) {
                text_42 = "-";
                if (*text_328)
                    text_42 = text_328;
            } else {
                text_42 = "Needs loader update";
            }
            text_2 = text_329;
            text_116 = "Stream";
            goto LABEL_915;
        case 3:
            current_is_tv_takeover_active = is_tv_takeover_active;
            if (value_174 < 2 && is_tv_takeover_active != 2)
                television_hint = get_television_hint();
            else
                television_hint = 0;
            text_116 = "Television";
            value_188 = television_hint == 0;
            if (television_hint)
                text_116 = television_hint;
            text_42 = data_265828;
            if (value_188)
                text_42 = "-";
            if (is_station_list_ready_2 && value_188) {
                if (current_is_tv_takeover_active == 2) {
                    text_42 = "Custom TV";
                } else {
                    text_42 = "None nearby";
                    if (current_is_tv_takeover_active == 1)
                        text_42 = "Game channel";
                }
            }
            text_2 = text_329;
            goto LABEL_915;
        case 4:
            text_2 = text_329;
            *text_329 = 5 * !is_station_list_ready_2;
            AT(uint16, text_2, 1) = 18432;
            text_2[3] = 0;
            *((uint32 *)text_2 + 1) = 1;
            text_70 = "Reload playlist";
            goto LABEL_818;
        case 5:
            goto LABEL_722;
        case 6:
            vector_3 = v_pmovsxbd((Vec128)0x900u);
            text_2 = text_329;
            *(uint64 *)text_329 = 4718596;
            *((uint64 *)text_2 + 1) = "Movie";
            *((uint64 *)text_2 + 2) = &menu_pages_data_2f6a38;
            text_42 = (char *)menu_pages_pointer_23d360;
            goto LABEL_487;
        case 7:
            text_83 = text_329;
            current_selected_brand_group_5 = current_selected_brand_group_14;
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group_5 + 3) = 0;
            *current_selected_brand_group_5 = 0;
            text_84 = "Channels";
            goto LABEL_1018;
        case 8:
            text_111 = text_329;
            text_112 = text_328;
            text_113 = "All videos";
            *(uint64 *)text_329 = -4294916351LL;
            *((uint64 *)text_111 + 1) = text_112;
            *((uint64 *)text_111 + 2) = 0;
            AT(uint128, text_111, 24) = menu_pages_block_242470;
            *((uint64 *)text_111 + 5) = 0;
            if (!channel_filter_kind)
                text_113 = "All channels";
            text_114 = translate_text(text_113);
            utf8_string_4 = copy_utf8_string(text_112, (int64)(text_112 + 176), text_114);
            append_string_17 = append_string(utf8_string_4, " (");
            filtered_slots = count_filtered_slots();
            goto LABEL_793;
        default:
            nth_filtered_slot = get_nth_filtered_slot(favourite_vehicle_index_9 - 9);
            if (nth_filtered_slot < 0)
                goto LABEL_984;
            nth_filtered_slot_2 = nth_filtered_slot;
            channel_category_color_2 = get_channel_category_color(nth_filtered_slot, &text_325);
            text_108 = text_329;
            text_109 = text_328;
            *(uint32 *)text_329 = 50945;
            *((uint32 *)text_108 + 1) = nth_filtered_slot_2;
            *((uint64 *)text_108 + 1) = text_109;
            *((uint128 *)text_108 + 1) = 0u;
            *((uint32 *)text_108 + 8) = 0;
            *((uint32 *)text_108 + 9) = channel_category_color_2;
            *((uint64 *)text_108 + 5) = 0;
            append_string_21 = append_string(text_109, &text_325);
            append_string_11 = append_string(append_string_21, " (");
            current_picked_entity_count = *((uint16 *)&television_shared_data + nth_filtered_slot_2 + 15);
            goto LABEL_292;
        }
    }
LABEL_984:
    favourite_vehicle_index_10 = favourite_vehicle_index_23;
    if ((uint32)build_collectibles_row(arg_1, favourite_vehicle_index_23, text_329, text_328))
        return 1;
    switch (arg_1) {
    case 0xFAu:
        if ((uint32)favourite_vehicle_index_23)
            nth_used_index = get_nth_used_index((int)favourite_vehicle_index_23 - 1);
        else
            nth_used_index = -1;
        if ((int)get_nth_used_index(0) < 0) {
            text_2 = text_329;
            *(uint64 *)text_329 = 5;
            *((uint64 *)text_2 + 1) = "No bodyguards";
            *((uint64 *)text_2 + 2) = 0;
            AT(uint128, text_2, 24) = 0u;
            text_42 = "spawn some first";
            goto LABEL_488;
        }
        if (nth_used_index >= 0) {
            text_149 = text_329;
            text_150 = text_328;
            *(uint32 *)text_329 = 5633;
            *((uint32 *)text_149 + 1) = nth_used_index + 17;
            *((uint64 *)text_149 + 1) = text_150;
            *((uint64 *)text_149 + 2) = 0;
            AT(uint128, text_149, 24) = menu_pages_block_241e20;
            *((uint64 *)text_149 + 5) = 0;
            text_151 = translate_text("Bodyguard ");
            append_string_31 = append_string(text_150, text_151);
            append_number_13 = append_number(append_string_31, nth_used_index + 1);
            append_string_32 = append_string(append_number_13, ": ");
            LOW32(text_150) = *(int16 *)(ped_model_usage_table + 2LL * (uint32)nth_used_index);
            bodyguard_slot = (uint64 *)get_bodyguard_slot(nth_used_index);
            build_ped_display_name(append_string_32, (int)text_150, bodyguard_slot);
            return 1;
        }
        text_2 = text_329;
        vector_2 = (Vec128)menu_pages_block_242480;
        value_106 = 0x1000001601LL;
        text_55 = "ALL BODYGUARDS";
        goto LABEL_436;
    case 0xE9u:
        if ((uint32)favourite_vehicle_index_23 <= 8) {
            outfit_packs_block = (uint32)favourite_vehicle_index_23 == 8;
            wide_20 = menu_pages_data_23dcc0[3 * current_selected_item_category_9 + 1];
            wide_19 = menu_pages_data_23dcc0[3 * current_selected_item_category_9];
            wide_21 = menu_pages_data_23dcc0[3 * current_selected_item_category_9 + 2];
            text_137 = text_329;
            *((uint128 *)text_329 + 1) = wide_20;
            *((uint128 *)text_137 + 2) = wide_21;
            *(uint128 *)text_137 = wide_19;
            *((uint128 *)text_137 + 1) = wide_20;
            if (outfit_packs_block) {
                if (!nearby_vehicle_filter)
                    return 1;
                text_162 = "Nearby vehicles (all targeted)";
                goto LABEL_1059;
            }
            if ((uint32)favourite_vehicle_index_23 == 6) {
                menu_pages_byte_2f6ce0[0] = 0;
                text_50 = menu_pages_byte_2f6ce0;
                text_138 = translate_text("Clear selection");
                append_string_26 = append_string(menu_pages_byte_2f6ce0, text_138);
                append_string_27 = append_string(append_string_26, " (");
                append_number_10 = append_number(append_string_27, nearby_vehicle_count);
                append_string(append_number_10, ")");
            LABEL_410:
                *((uint64 *)text_329 + 1) = text_50;
            }
            return 1;
        }
        if (picked_vehicle_count) {
            value_208 = 24 * current_selected_item_category_9;
            current_nearby_vehicle_list = nearby_vehicle_list;
            value_209 = *(int16 *)(nearby_vehicle_list + 24 * current_selected_item_category_9 - 200);
            value_210 = nearby_vehicle_list + 24 * current_selected_item_category_9;
            if (value_209 < 0) {
                catalog_group_text = 0;
                value_211 = 5;
            } else {
                catalog_group_text = get_catalog_group_text(value_209);
                value_211 = ((uint8 *)&data_2668f0)[16 * value_209 + 12];
            }
            LOW32(text_327) = value_211;
            value_222 = -1960014161;
            outfit_packs_block = *(uint8 *)(value_210 - 194) == 0;
            favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 + 759);
            if (outfit_packs_block) {
                value_222 = -1968646633;
                if (!nearby_vehicle_filter &&
                    (int)find_nearby_vehicle_index((uint64 *)(current_nearby_vehicle_list + value_208 - 216)) < 0) {
                    text_168 = 5;
                    if ((uint32)text_327 < 0x18)
                        text_168 = (uint32)text_327;
                    value_222 = menu_pages_data_282070[text_168];
                }
            }
            text_169 = text_329;
            favourite_vehicle_index_12 = favourite_vehicle_index_23;
            text_170 = text_328;
            *(uint32 *)text_329 = 5177344;
            *((uint32 *)text_169 + 1) = favourite_vehicle_index_12;
            *((uint64 *)text_169 + 1) = text_170;
            *((uint128 *)text_169 + 1) = 0u;
            *((uint32 *)text_169 + 8) = 0;
            *((uint32 *)text_169 + 9) = value_222;
            *((uint64 *)text_169 + 5) = 0;
            if (!catalog_group_text)
                catalog_group_text = translate_text("Vehicle");
            append_string_37 = append_string(text_328, catalog_group_text);
            append_string_38 = append_string(append_string_37, " (");
            append_number_15 = append_number(append_string_38, *(int16 *)(value_210 - 198));
            if (*(uint8 *)(value_210 - 194)) {
                text_32 = " m, <font color=\"#FFD23C\">FAR</font>)";
            LABEL_1288:
                text_33 = append_number_15;
                goto LABEL_295;
            }
            if (*(uint8 *)(value_210 - 196)) {
                text_171 = " m, driven)";
            LABEL_1286:
                text_32 = translate_text(text_171);
                goto LABEL_1288;
            }
        LABEL_1287:
            text_32 = " m)";
            goto LABEL_1288;
        }
        station_count_3 = is_first_ped_list_dirty == 0;
        text_103 = "No vehicles nearby";
        text_61 = "Looking for vehicles...";
        goto LABEL_741;
    case 0xF4u:
        if ((uint32)favourite_vehicle_index_23 <= 8) {
            outfit_packs_block = (uint32)favourite_vehicle_index_23 == 8;
            wide_23 = menu_pages_data_23de70[3 * current_selected_item_category_9 + 1];
            wide_22 = menu_pages_data_23de70[3 * current_selected_item_category_9];
            wide_24 = menu_pages_data_23de70[3 * current_selected_item_category_9 + 2];
            text_139 = text_329;
            *((uint128 *)text_329 + 1) = wide_23;
            *((uint128 *)text_139 + 2) = wide_24;
            *(uint128 *)text_139 = wide_22;
            *((uint128 *)text_139 + 1) = wide_23;
            if (outfit_packs_block) {
                if (!nearby_object_filter)
                    return 1;
                text_141 = "Nearby objects (all targeted)";
            } else {
                if ((uint32)favourite_vehicle_index_23 != 6)
                    return 1;
                text_140 = translate_text("Clear selection");
                text_141 = (const char *)&menu_pages_data_2f6d10;
                utf8_string_5 = copy_utf8_string(&menu_pages_data_2f6d10, &menu_pages_data_2f6d31, text_140);
                append_string_28 = append_string(utf8_string_5, " (");
                append_number_11 = append_number(append_string_28, listed_object_count);
                append_string(append_number_11, ")");
            }
            value_384 = 8;
            goto LABEL_1064;
        }
        if (!listed_saved_object_count) {
            outfit_packs_block = is_second_ped_list_dirty == 0;
            text_160 = text_329;
            text_161 = "Looking for objects...";
            text_141 = data_265828;
            *(uint64 *)text_329 = 5;
            if (outfit_packs_block)
                text_161 = "No objects nearby";
            *((uint64 *)text_160 + 1) = text_161;
            *((uint64 *)text_160 + 2) = 0;
            AT(uint128, text_160, 24) = 0u;
            value_384 = 40;
        LABEL_1064:
            value_218 = value_384;
        LABEL_1132:
            *(uint64 *)&text_329[value_218] = text_141;
            return 1;
        }
        text_145 = text_328;
        value_212 = 40LL * (uint32)(favourite_vehicle_index_23 - 9);
        value_213 = *(uint8 *)(listed_object_records + value_212 + 34);
        write_spooner_prop_name_2 = (uint8 *)write_spooner_prop_name((int)favourite_vehicle_index_23 - 9, text_328, 0);
        append_string_29 = append_string(write_spooner_prop_name_2, " (");
        current_listed_object_records = listed_object_records;
        append_number_12 = append_number(append_string_29, *(int16 *)(listed_object_records + value_212 + 32));
        append_string_30 = append_string(append_number_12, " m");
        text_146 = (int64)(text_145 + 192);
        if ((value_213 & 2) != 0) {
            text_166 = ", mission)";
        } else {
            if ((uint32)get_collision_flag_from_state(value_213)) {
                text_147 = ")";
                goto LABEL_1125;
            }
            text_166 = ", fixed)";
        }
        text_147 = translate_text(text_166);
    LABEL_1125:
        copy_utf8_string(append_string_30, text_146, text_147);
        value_236 = -1968646633;
        favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 + 1271);
        if (!nearby_object_filter && (int)find_listed_object_index((uint64 *)(value_212 + current_listed_object_records)) < 0) {
            value_236 = -910380470;
            if ((value_213 & 8) == 0) {
                value_236 = 320359723;
                if ((value_213 & 0x10) == 0) {
                    value_236 = -1311810708;
                    if ((value_213 & 4) == 0)
                        value_236 = 1281439051;
                }
            }
        }
        text_174 = text_329;
        favourite_vehicle_index_13 = favourite_vehicle_index_23;
        text_175 = text_328;
        *(uint32 *)text_329 = 5177344;
        *((uint32 *)text_174 + 1) = favourite_vehicle_index_13;
        *((uint64 *)text_174 + 1) = text_175;
        *((uint128 *)text_174 + 1) = 0u;
        *((uint32 *)text_174 + 8) = 0;
        *((uint32 *)text_174 + 9) = value_236;
        value_218 = 40;
        text_141 = 0;
        goto LABEL_1132;
    case 0xE1u:
        wardrobe_item = get_wardrobe_item_by_index(favourite_vehicle_index_23);
        if ((wardrobe_item & 0xFFFFFF00) == 0x100) {
            text_136 = text_329;
            value_207 = (uint32)(wardrobe_item - 256);
            wardrobe_item_2 = data_281ff0[wardrobe_item - 256];
            text_329[2] = 40;
            *((uint32 *)text_136 + 1) = wardrobe_item;
            if (data_2e2270[value_207]) {
                text_32 = (char *)(long_2e22f0 + 32 * value_207);
                goto LABEL_465;
            }
        LABEL_1032:
            if (page_row_marks[wardrobe_item_2])
                text_155 = (uint8 *)(page_entry_list + 32LL * wardrobe_item_2);
            else
                text_155 = &data_27c1a0[*((uint16 *)&data_26f930 + 14 * wardrobe_item_2 + 11)];
            append_string_35 = append_string(text_328, text_155);
            if (wardrobe_item < 256)
                return 1;
            append_string_36 = append_string(append_string_35, " (");
            text_167 = translate_text("variant");
            append_number_6 = append_string(append_string_36, text_167);
            goto LABEL_293;
        }
        if (wardrobe_item >= 512) {
            text_142 = text_329;
            current_selected_brand_group_9 = current_selected_brand_group_14;
            text_143 = text_328;
            pointer_18 = (uint128 *)text_327;
            *text_329 = 6;
            *(uint32 *)((char *)current_selected_brand_group_9 + 3) = 0;
            *current_selected_brand_group_9 = 0;
            *((uint64 *)text_142 + 1) = text_143;
            *pointer_18 = 0u;
            pointer_18[1] = 0u;
            text_144 = translate_text(&data_27c1a0[data_2729b0[3 * wardrobe_item - 1535]]);
            text_80 = text_143;
            text_81 = (int64)(text_143 + 184);
        LABEL_1007:
            text_82 = (int64)text_144;
            goto LABEL_568;
        }
        if (wardrobe_item >= 0) {
            text_154 = text_329;
            wardrobe_item_2 = wardrobe_item;
            text_329[2] = 40;
            *((uint32 *)text_154 + 1) = wardrobe_item;
            goto LABEL_1032;
        }
    LABEL_1759:
        text_308 = text_328;
        value_358 = favourite_vehicle_index_23 + 1;
        *current_item_group_sizes_6 = 2;
        append_number_26 = append_number(text_308, value_358);
        append_number_6 = append_string(append_number_26, ". ");
        value_359 = data_281620[current_selected_item_category_9];
        switch (value_359) {
        case 0x81D1C4A0:
            text_32 = "cheat_heal";
            break;
        case 0x8D54393F:
            text_32 = "armor_remove";
            break;
        case 0x92ED4F09:
            text_32 = "achievement";
            break;
        case 0x987AA508:
            text_32 = "activity_lose";
            break;
        case 0x9D8CDDC8:
            text_32 = "pause";
            break;
        case 0xA36048B4:
            text_32 = "up_down";
            break;
        case 0xA4A0B4D3:
            text_32 = "notification_negative";
            break;
        case 0xB05F2BE8:
            text_32 = "area_stinger";
            break;
        case 0xB18082D7:
            text_32 = "enter";
            break;
        case 0xB8ACB047:
            text_32 = "health_full_notification";
            break;
        case 0xC38ECBD4:
            text_32 = "cheat_cash";
            break;
        case 0xC9206CAC:
            text_32 = "error";
            break;
        case 0xC930C5E4:
            text_32 = "restock_notification";
            break;
        case 0xC9CC3857:
            text_32 = "bag_remove";
            break;
        case 0xCAB12F17:
            text_32 = "notification_boat_dock";
            break;
        case 0xD8599BE1:
            text_32 = "cheat_law";
            break;
        case 0xEF111ED3:
            text_32 = "scroll_zoom";
            break;
        case 0xEFECD48B:
            text_32 = "cheat_inventory";
            break;
        case 0xF4A698BA:
            text_32 = "cheat_world";
            break;
        case 0xF7ADBA02:
            text_32 = "threat_indicator";
            break;
        case 0xFA31CBA5:
            text_32 = "cheat_generic";
            break;
        case 0xFBD0172C:
            text_32 = "trick_shot";
            break;
        case 0x6C0BA6Fu:
            text_32 = "objective_completed";
            break;
        case 0x7DAED077u:
            text_32 = "achievement_special";
            break;
        case 0xD109C91u:
            text_32 = "toggle_character";
            break;
        case 0x117472FDu:
            text_32 = "activity_win";
            break;
        case 0x218A23C4u:
            text_32 = "cheat_deactivate";
            break;
        case 0x229093E8u:
            text_32 = "toll_booth_pass";
            break;
        case 0x2505A370u:
            text_32 = "resume";
            break;
        case 0x271C2BCFu:
            text_32 = "cheat_vehicle";
            break;
        case 0x2C84219Du:
            text_32 = "notification_positive";
            break;
        case 0x34409E67u:
            text_32 = "sell_vehicle";
            break;
        case 0x37418674u:
            text_32 = "back";
            break;
        case 0x43B53327u:
            text_32 = "cheat_powerup";
            break;
        case 0x43FCFEEBu:
            text_32 = "cheat_clock";
            break;
        case 0x45021B6Fu:
            text_32 = "select";
            break;
        case 0x476D6530u:
            text_32 = "help_text";
            break;
        case 0x485F0A8Fu:
            text_32 = "cash_counter";
            break;
        case 0x59B2C700u:
            text_32 = "weapon_discovery_toast";
            break;
        case 0x5E1D47A4u:
            text_32 = "left_right";
            break;
        case 0x5EF4B8A6u:
            text_32 = "bag_stow";
            break;
        case 0x643F918Eu:
            text_32 = "health_increment";
            break;
        case 0x64EF6849u:
            text_32 = "animal_discovery_toast";
            break;
        case 0x687F2B4Du:
            text_32 = "vehicle_discovery_toast";
            break;
        case 0x68C0CFAEu:
            text_32 = "mission_choice";
            break;
        case 0x70C0EB35u:
            text_32 = "cash_till_open";
            break;
        case 0x747D8197u:
            text_32 = "change_value";
            break;
        case 0x74CDE4C6u:
            text_32 = "notification_boat_undock";
            break;
        case 0x7B418F1Bu:
            text_32 = "notification_neutral";
            break;
        case 0xC8D8754u:
            text_32 = "activity_completed";
            break;
        default:
            append_hex_number(append_number_6, value_359);
            return 1;
        }
        goto LABEL_294;
    }
    switch (arg_1) {
    case 2u:
        text_148 = text_328;
        favourite_vehicle_index_11 = favourite_vehicle_index_23;
        *current_item_group_sizes_6 = 1;
        append_font_name(text_148, favourite_vehicle_index_11);
        return 1;
    case 3u:
    case 4u:
    case 5u:
    case 6u:
    case 7u:
    case 0xBu:
    case 0xFu:
        goto LABEL_1094;
    case 8u:
        text_178 = (char *)&data_23bfd0 + 24 * current_selected_item_category_9;
        value_242 = 16910593;
        if (_bittest64(&value_242, favourite_vehicle_index_23)) {
            text_84 = (char *)*((uint64 *)text_178 + 1);
            goto LABEL_698;
        }
        favourite_vehicle_index_16 = favourite_vehicle_index_23;
        text_201 = text_329;
        text_202 = text_328;
        *(uint32 *)text_329 = 2305;
        *((uint32 *)text_201 + 1) = favourite_vehicle_index_16;
        *((uint64 *)text_201 + 1) = text_202;
        *((uint64 *)text_201 + 2) = 0;
        AT(uint128, text_201, 24) = 0u;
        *((uint64 *)text_201 + 5) = 0;
        append_string_47 = append_string(text_202, *((uint8 **)text_178 + 1));
        append_string_48 = append_string(append_string_47, " (");
        append_number_21 = append_number(append_string_48, *((uint16 *)text_178 + 9));
        append_string_49 = append_string(append_number_21, ")");
        if (((1LL << favourite_vehicle_index_16) & 0x3FFFFFFEE1C600LL) == 0)
            return 1;
        text_203 = text_328;
        text_204 = " - streamed";
        goto LABEL_1230;
    case 9u:
        catalog_entry = get_catalog_entry(favourite_vehicle_index_23, &wide_34);
        *current_item_group_sizes_6 = 5;
        if (catalog_entry) {
            label_text_2 = (uint8 *)copy_label_text(text_328, (int64)(catalog_entry + 1));
            append_string_40 = append_string(label_text_2, "  ");
            append_number_16 = append_number(append_string_40, WORD2(wide_34));
            append_string_41 = (char **)append_string(append_number_16, "x");
            value_113 = WORD3(wide_34);
            pointer_13 = append_string_41;
            goto LABEL_497;
        }
        text_33 = text_328;
        text_32 = "...";
        goto LABEL_295;
    case 0xAu:
        value_243 = 7 * current_selected_item_category_9;
        *current_item_group_sizes_6 = 5;
        text_32 = pointer_23e040[value_243];
        goto LABEL_465;
    case 0xCu:
        text_179 = text_329;
        favourite_vehicle_index_14 = favourite_vehicle_index_23;
        text_180 = text_328;
        current_selected_item_category_6 = current_selected_item_category_9;
        pointer_19 = (uint16 *)&data_27fd30;
        pointer_20 = data_270d60;
        *(uint32 *)text_329 = 3329;
        goto LABEL_1158;
    case 0xDu:
        text_181 = text_329;
        text_329[2] = 13;
        value_244 = data_270d60[6 * selected_first_table_list + 2] + (uint32)favourite_vehicle_index_23;
        *((uint32 *)text_181 + 1) = value_244;
        append_item_name(text_328, 2u, value_244);
        return 1;
    case 0xEu:
        text_179 = text_329;
        favourite_vehicle_index_14 = favourite_vehicle_index_23;
        text_180 = text_328;
        current_selected_item_category_6 = current_selected_item_category_9;
        pointer_19 = (uint16 *)&data_27fda0;
        pointer_20 = data_270fc0;
        *(uint32 *)text_329 = 3841;
    LABEL_1158:
        *((uint32 *)text_179 + 1) = favourite_vehicle_index_14;
        *((uint64 *)text_179 + 1) = text_180;
        *((uint64 *)text_179 + 2) = 0;
        AT(uint128, text_179, 24) = 0u;
        *((uint64 *)text_179 + 5) = 0;
        value_245 = 6 * current_selected_item_category_6;
        text_182 = translate_text(&data_27f670[pointer_19[current_selected_item_category_6]]);
        append_string_42 = append_string(text_180, text_182);
        append_string_43 = append_string(append_string_42, " (");
        current_picked_entity_count = pointer_20[value_245 + 3];
        goto LABEL_1159;
    case 0x10u:
        if (!*((uint32 *)get_picture_shared_block() + 2)) {
            text_2 = text_329;
            text_70 = "No personal vehicles";
            goto LABEL_817;
        }
        text_183 = text_329;
        favourite_vehicle_index_15 = favourite_vehicle_index_23;
        text_329[2] = 15;
        *((uint32 *)text_183 + 1) = favourite_vehicle_index_15;
        picture_shared_block = get_picture_shared_block();
        value_246 = 5 * current_selected_item_category_9;
        value_247 = (int64)&picture_shared_block[5 * current_selected_item_category_9 + 2];
        if (LOW32(picture_shared_block[5 * current_selected_item_category_9 + 5]) &&
            *((uint32 *)get_picture_shared_block() + current_selected_item_category_9 + 324) == AT(uint32, value_247, 24) &&
            LOW8(get_picture_shared_block()[value_246 + 82])) {
            catalog_entry_name = (char *)&get_picture_shared_block()[value_246 + 82];
            page_row_marked_bits |= 1 << favourite_vehicle_index_23;
        } else {
            page_row_marked_bits &= __ROL4__(-2, favourite_vehicle_index_23);
            catalog_entry_name = get_current_animation_name(AT(uint32, value_247, 4));
            if (catalog_entry_name) {
                if (*catalog_entry_name == 98)
                    catalog_entry_name += 5 * (catalog_entry_name[4] == 95);
            } else {
                text_209 = "vehicle";
            LABEL_1269:
                catalog_entry_name = translate_text(text_209);
            }
        }
        goto LABEL_622;
    default:
        if (arg_1 - 52 < 8)
            goto LABEL_1004;
        value_215 = arg_1 - 193;
        if ((uint32)value_215 > 0x3A)
            goto LABEL_1094;
        value_216 = 0x400006000000000LL;
        if (_bittest64(&value_216, value_215)) {
            value = get_value_for_special_id(arg_1);
            current_nearby_ped_filter = nearby_ped_filter;
            value_217 = favourite_vehicle_index_23 - value;
            if ((uint32)favourite_vehicle_index_23 < value) {
                page_row_text_buffer[0] = 0;
                text_152 = translate_text("Clear selection");
                append_string_33 = append_string(page_row_text_buffer, text_152);
                append_string_34 = append_string(append_string_33, " (");
                append_number_14 = append_number(append_string_34, picked_entity_count);
                append_string(append_number_14, ")");
                if (arg_1 == 230) {
                    outfit_packs_block = (uint32)favourite_vehicle_index_23 == 10;
                    wide_26 = menu_pages_data_23d990[3 * current_selected_item_category_9 + 1];
                    wide_25 = menu_pages_data_23d990[3 * current_selected_item_category_9];
                    wide_27 = menu_pages_data_23d990[3 * current_selected_item_category_9 + 2];
                    text_153 = text_329;
                    *((uint128 *)text_329 + 1) = wide_26;
                    *((uint128 *)text_153 + 2) = wide_27;
                    *(uint128 *)text_153 = wide_25;
                    *((uint128 *)text_153 + 1) = wide_26;
                    if (outfit_packs_block) {
                        *((uint64 *)text_329 + 1) = page_row_text_buffer;
                        return 1;
                    }
                    if ((uint32)favourite_vehicle_index_23 == 15 && current_nearby_ped_filter != 0) {
                        text_162 = "Nearby peds (all targeted)";
                    LABEL_1059:
                        text_163 = text_329;
                    LABEL_1060:
                        *((uint64 *)text_163 + 1) = text_162;
                        return 1;
                    }
                    return 1;
                }
                if (arg_1 == 231) {
                    if ((uint32)favourite_vehicle_index_23) {
                        text_83 = text_329;
                        current_selected_brand_group_11 = current_selected_brand_group_14;
                        *text_329 = 6;
                        *(uint32 *)((char *)current_selected_brand_group_11 + 3) = 0;
                        *current_selected_brand_group_11 = 0;
                        text_84 = "Or one ped";
                        goto LABEL_1018;
                    }
                    outfit_packs_block = current_nearby_ped_filter == 0;
                    text_212 = text_328;
                    text_213 = text_329;
                    text_214 = "All nearby peds";
                    if (outfit_packs_block)
                        text_214 = text_328;
                    *(uint64 *)text_329 = 4353;
                    *((uint64 *)text_213 + 1) = text_214;
                    *((uint64 *)text_213 + 2) = 0;
                    AT(uint128, text_213, 24) = menu_pages_block_242480;
                    *((uint64 *)text_213 + 5) = 0;
                    text_215 = translate_text("Selected peds");
                    append_string_51 = append_string(text_212, text_215);
                    append_string_43 = append_string(append_string_51, " (");
                    current_picked_entity_count = picked_entity_count;
                    goto LABEL_1159;
                }
                if ((favourite_vehicle_index_23 & 0xFFFFFFFB) == 0) {
                    if (current_nearby_ped_filter != 0 && (uint32)favourite_vehicle_index_23 == 0)
                        text_205 = "Outfit for all nearby peds";
                    else
                        text_205 = menu_pages_pointer_23dc90[current_selected_item_category_9];
                    text_217 = text_329;
                    current_selected_brand_group_12 = current_selected_brand_group_14;
                    *text_329 = 6;
                    *(uint32 *)((char *)current_selected_brand_group_12 + 3) = 0;
                    *current_selected_brand_group_12 = 0;
                    outfit_packs_block = ((current_nearby_ped_filter != 0) | (uint8)value_392) == 0;
                    LOW8(value_392) = (current_nearby_ped_filter != 0) | value_392;
                    *((uint64 *)text_217 + 1) = text_205;
                    *((uint128 *)text_217 + 1) = 0u;
                    *((uint128 *)text_217 + 2) = 0u;
                    if (!outfit_packs_block || picked_entity_count || is_apply_to_all_peds)
                        return 1;
                    text_162 = "Select peds in the Peds Menu";
                    goto LABEL_1059;
                }
                text_2 = text_329;
                vector_2 = (Vec128)menu_pages_block_241e20;
                text_216 = menu_pages_pointer_23dc90[current_selected_item_category_9];
                value_262 = favourite_vehicle_index_23 + 2;
                *(uint32 *)text_329 = 5177344;
                *((uint32 *)text_2 + 1) = value_262;
            LABEL_1374:
                *((uint64 *)text_2 + 1) = text_216;
            LABEL_505:
                *((uint64 *)text_2 + 2) = 0;
                goto LABEL_506;
            }
            if (nearby_ped_count) {
                current_nearby_ped_list = nearby_ped_list;
                value_230 = 24LL * value_217;
                favourite_vehicle_index_23 = nearby_ped_list + value_230;
                picked_vehicle_index = find_picked_vehicle_index((uint64 *)(nearby_ped_list + value_230));
                value_231 = *(uint8 *)(current_nearby_ped_list + value_230 + 20);
                current_item_name_strings_7 = (uint8 *)value_230;
                LOW8(text_327) = value_231;
                if (arg_1 == 230) {
                    value_232 = value_217 + 256;
                    value_233 = 79;
                    value_234 = 0;
                    value_235 = 0;
                } else {
                    if ((uint8)text_327) {
                        pointer_22 = data_265828;
                        value_235 = 0;
                        value_234 = 5;
                        value_233 = 0;
                        value_232 = 0;
                        goto LABEL_1274;
                    }
                    value_232 = value_217 + 256;
                    value_233 = 0;
                    value_234 = 1;
                    if (arg_1 == 231)
                        value_232 = 0;
                    value_235 = 5 * (arg_1 != 231) + 17;
                }
                pointer_22 = 0;
            LABEL_1274:
                text_210 = text_329;
                value_261 = 1392949774;
                *((uint32 *)text_329 + 8) = 0;
                outfit_packs_block = (uint8)text_327 == 0;
                *text_210 = value_234;
                text_210[1] = value_235;
                favourite_vehicle_index_17 = favourite_vehicle_index_23;
                text_210[2] = value_233;
                text_210[3] = 0;
                *((uint32 *)text_210 + 1) = value_232;
                if (outfit_packs_block)
                    value_261 = -1135096635;
                outfit_packs_block = current_nearby_ped_filter == 0;
                text_211 = text_328;
                if (!outfit_packs_block)
                    value_261 = -1968646633;
                if (picked_vehicle_index >= 0)
                    value_261 = -1968646633;
                *((uint64 *)text_210 + 1) = text_328;
                *((uint128 *)text_210 + 1) = 0u;
                *((uint64 *)text_210 + 5) = pointer_22;
                *((uint32 *)text_210 + 9) = value_261;
                ped_display_name_2 =
                    build_ped_display_name(text_211, AT(int16, favourite_vehicle_index_17, 16), (uint64 *)favourite_vehicle_index_17);
                append_string_50 = append_string(ped_display_name_2, " (");
                current_nearby_ped_list_2 = nearby_ped_list;
                current_item_name_strings_5 = current_item_name_strings_7;
                append_number_15 = append_number(append_string_50, *(int16 *)&current_item_name_strings_7[nearby_ped_list + 18]);
                if (current_item_name_strings_5[current_nearby_ped_list_2 + 21]) {
                    text_171 = " m, dead, in view)";
                    if (!(uint8)text_327)
                        text_171 = " m, in view)";
                    goto LABEL_1286;
                }
                if ((uint8)text_327) {
                    text_171 = " m, dead)";
                    goto LABEL_1286;
                }
                goto LABEL_1287;
            }
            station_count_3 = nearby_list_refresh_flags == 0;
            text_103 = "No peds nearby";
            text_61 = "Looking for peds...";
        LABEL_741:
            text_2 = text_329;
            if (station_count_3)
                text_61 = (char *)text_103;
            goto LABEL_471;
        }
        value_223 = 2147483649LL;
        if (!_bittest64(&value_223, value_215)) {
        LABEL_1094:
            if (arg_1 - 157 <= 1) {
                if (arg_1 == 158) {
                    value_224 = 849;
                    value_225 = 545;
                    if (outfit_changer_model_group != 1)
                        value_224 = 0;
                    if (!outfit_changer_model_group)
                        value_224 = 545;
                    if ((uint32)favourite_vehicle_index_23 >= value_224) {
                        text_172 = "Story character required";
                    } else {
                        if (!outfit_changer_model_group)
                            value_225 = 0;
                        value_226 = favourite_vehicle_index_23 + value_225;
                        data_table_record = get_data_table_record(0x11u, value_226, &wide_34);
                        if (data_table_record) {
                            to_option_index_3 = AT(uint16, data_table_record, 20);
                            text_172 = "Unavailable";
                            if ((uint16)(to_option_index_3 - 2492) >= 0xF646u) {
                                value_227 = *(uint32 *)(local_player_slot_table + 12LL * AT(uint16, data_table_record, 20) + 8);
                                if ((uint32)value_227 == *(uint32 *)data_table_record) {
                                    value_228 = AT(uint16, data_table_record, 22);
                                    if (!(uint32)is_model_allowed(value_227)) {
                                        catalog_entry_name_3 = get_catalog_entry_name(to_option_index_3);
                                        label_text = (uint8 *)copy_label_text(text_328, catalog_entry_name_3);
                                        if ((uint16)value_228 >= 2u) {
                                            append_string_39 = append_string(label_text, " #");
                                            append_number(append_string_39, value_228);
                                        }
                                        text_173 = text_329;
                                        text_329[2] = 85;
                                        *((uint32 *)text_173 + 1) = value_226 + 1;
                                    LABEL_1602:
                                        *((uint32 *)text_329 + 9) = -79475861;
                                        return 1;
                                    }
                                }
                            }
                        } else {
                            text_172 = get_data_status_text(wide_34);
                        }
                    }
                    text_2 = text_329;
                    *(uint64 *)text_329 = 5;
                    *((uint64 *)text_2 + 1) = text_172;
                    goto LABEL_819;
                }
                switch (current_selected_item_category_9) {
                case 0LL:
                    text_206 = text_329;
                    *(uint64 *)text_329 = 2;
                    *((uint64 *)text_206 + 1) = "Wardrobe cam";
                    *((uint64 *)text_206 + 2) = &camera_second_view_state;
                    goto LABEL_1407;
                case 1LL:
                    text_238 = text_329;
                    *(uint64 *)text_329 = 5;
                    *((uint64 *)text_238 + 1) = "Right stick";
                    *((uint64 *)text_238 + 2) = 0;
                    text_239 = "Orbit / zoom";
                    AT(uint128, text_238, 24) = 0u;
                    goto LABEL_1601;
                case 2LL:
                    text_206 = text_329;
                    vector_5 = (Vec128)menu_pages_block_241910;
                    *(uint64 *)text_329 = 40449;
                    *((uint64 *)text_206 + 1) = "Face presets";
                    *((uint64 *)text_206 + 2) = 0;
                    goto LABEL_1408;
                case 3LL:
                    if (preview_stage == 2) {
                        text_206 = text_329;
                        *(uint64 *)text_329 = 0xFFFFFFFE00550000LL;
                        text_240 = "Keep face until outfit change";
                    LABEL_1406:
                        *((uint64 *)text_206 + 1) = text_240;
                        *((uint64 *)text_206 + 2) = 0;
                    LABEL_1407:
                        vector_5 = AS(Vec128, 0u);
                    LABEL_1408:
                        AT(Vec128, text_206, 24) = vector_5;
                    LABEL_1409:
                        *((uint64 *)text_206 + 5) = 0;
                    } else {
                        text_248 = "Eyes";
                        text_249 = "Original";
                        if (!has_preview_variants)
                            text_248 = "Face preset";
                        if (preview_stage == 1)
                            text_249 = "Loading...";
                        text_250 = "Kept";
                        if (preview_stage != 3)
                            text_250 = text_249;
                        text_251 = text_329;
                        *(uint64 *)text_329 = 5;
                        *((uint64 *)text_251 + 1) = text_248;
                        *((uint64 *)text_251 + 2) = 0;
                        AT(uint128, text_251, 24) = 0u;
                        *((uint64 *)text_251 + 5) = text_250;
                    }
                    goto LABEL_1602;
                default:
                    if ((favourite_vehicle_index_23 & 0x7FFFFFFE) == 4) {
                        text_236 = "Ear shape";
                        if ((uint32)favourite_vehicle_index_23 == 4)
                            text_236 = "Head scale";
                        if ((((uint64)active_toggle_bits >> 36) & ((uint32)((uint32)favourite_vehicle_index_23 != 4) + 1)) != 0) {
                            outfit_packs_block = (uint32)favourite_vehicle_index_23 == 4;
                            text_237 = text_329;
                            *(uint64 *)text_329 = 3;
                            *((uint64 *)text_237 + 1) = text_236;
                            *((uint64 *)text_237 + 2) = (char *)&data_2ede50 + 4 * (outfit_packs_block ^ 0x25u);
                            *((uint64 *)text_237 + 3) = 0x6400000000LL;
                            *((uint32 *)text_237 + 8) = 5;
                        LABEL_1401:
                            *((uint64 *)text_237 + 5) = 0;
                            goto LABEL_1602;
                        }
                        text_238 = text_329;
                        *(uint64 *)text_329 = 5;
                        *((uint64 *)text_238 + 1) = text_236;
                        *((uint128 *)text_238 + 1) = 0u;
                        *((uint32 *)text_238 + 8) = 0;
                    LABEL_1600:
                        text_239 = "Unavailable";
                    } else {
                        switch ((int)favourite_vehicle_index_23) {
                        case 6:
                            text_2 = text_329;
                            vector_2 = (Vec128)menu_pages_block_241f40;
                            text_216 = "Scars";
                            *(uint64 *)text_329 = 30721;
                            goto LABEL_1374;
                        case 7:
                            text_206 = text_329;
                            *(uint64 *)text_329 = -4289396736LL;
                            text_240 = "Reset face";
                            goto LABEL_1406;
                        case 11:
                            if (is_model_group_preview_on && (uint32)outfit_changer_model_group <= 1) {
                                vector_5 = v_pmovsxbd((Vec128)0x20CF4u);
                                text_206 = text_329;
                                *(uint64 *)text_329 = 3;
                                *((uint64 *)text_206 + 1) = "Eye size (%)";
                                current_is_outfit_pose_enabled = &is_outfit_pose_enabled;
                                goto LABEL_1633;
                            }
                            text_238 = text_329;
                            *(uint64 *)text_329 = 5;
                            *((uint64 *)text_238 + 1) = "Eye size (%)";
                            *((uint64 *)text_238 + 2) = 0;
                            AT(uint128, text_238, 24) = 0u;
                            goto LABEL_1600;
                        case 12:
                            text_206 = text_329;
                            *(uint64 *)text_329 = 0xFFFFFFFC00550000LL;
                            text_240 = "Reset eyes";
                            goto LABEL_1406;
                        default:
                            if ((uint32)outfit_changer_model_group >= 2) {
                                text_238 = text_329;
                                *(uint64 *)text_329 = 5;
                                *((uint64 *)text_238 + 1) = "Story character required";
                                *((uint128 *)text_238 + 1) = 0u;
                                *((uint32 *)text_238 + 8) = 0;
                                text_239 = data_265828;
                                break;
                            }
                            if ((uint32)favourite_vehicle_index_23 == 9) {
                                vector_5 = v_pmovsxbd((Vec128)0x10201u);
                                text_206 = text_329;
                                *(uint64 *)text_329 = 3;
                                *((uint64 *)text_206 + 1) = "Eye type";
                                current_is_outfit_pose_enabled = &int_2ca1f0;
                            LABEL_1633:
                                *((uint64 *)text_206 + 2) = current_is_outfit_pose_enabled;
                                goto LABEL_1408;
                            }
                            if ((uint32)favourite_vehicle_index_23 == 8) {
                                text_237 = text_329;
                                value_311 = (((uint32)outfit_changer_model_group | 0x800000000uLL) - 1) >> 32;
                                *(uint64 *)text_329 = 3;
                                *((uint64 *)text_237 + 1) = "Eye color";
                                *((uint64 *)text_237 + 2) = &int_2ca1f4;
                                *((uint32 *)text_237 + 6) = 1;
                                *((uint32 *)text_237 + 7) = value_311;
                                *((uint32 *)text_237 + 8) = 1;
                                goto LABEL_1401;
                            }
                            if (!preview_stage || has_preview_variants) {
                                text_206 = text_329;
                                *(uint64 *)text_329 = 0xFFFFFFFD00550000LL;
                                *((uint64 *)text_206 + 1) = "Apply eyes";
                                *((uint128 *)text_206 + 1) = 0u;
                                *((uint32 *)text_206 + 8) = 0;
                                goto LABEL_1409;
                            }
                            text_238 = text_329;
                            *(uint64 *)text_329 = 5;
                            *((uint64 *)text_238 + 1) = "Apply eyes";
                            *((uint128 *)text_238 + 1) = 0u;
                            *((uint32 *)text_238 + 8) = 0;
                            text_239 = "Reset face first";
                            break;
                        }
                    }
                LABEL_1601:
                    *((uint64 *)text_238 + 5) = text_239;
                    goto LABEL_1602;
                }
            }
            switch (arg_1) {
            case '(':
                if ((uint32)favourite_vehicle_index_23 == 1) {
                    vector_2 = (Vec128)menu_pages_block_241340;
                    text_2 = text_329;
                    *(uint64 *)text_329 = 2;
                    *((uint64 *)text_2 + 1) = "Bulletproof (armoured car)";
                    current_aim_offset_side_percent = &int_2f59e0;
                    goto LABEL_304;
                }
                value_278 = (int)favourite_vehicle_index_23 > 1;
                outfit_packs_block = (uint32)favourite_vehicle_index_23 == value_278;
                value_279 = (uint32)(favourite_vehicle_index_23 - value_278);
                text_56 = "Styles (whole car)";
                favourite_vehicle_index_23 = value_279;
                value_280 = 41;
                if (outfit_packs_block)
                    goto LABEL_1486;
                value_281 = 0;
                value_282 = 0;
                value_283 = 0;
                value_284 = -1;
                while (value_284 < 0 && value_282 < vehicle_part_order_count) {
                    value_285 = LOW8(data_271590[4 * vehicle_part_order[value_282] + 3]);
                    value_284 = -1;
                    if (value_281 + 1 == (uint32)favourite_vehicle_index_23)
                        value_284 = LOW8(data_271590[4 * vehicle_part_order[value_282] + 3]);
                    if (_bittest(&value_283, value_285))
                        value_284 = -1;
                    else
                        ++value_281;
                    value_283 |= 1 << value_285;
                    ++value_282;
                }
                if (value_284 < 0) {
                LABEL_1486:
                    value_284 = -1;
                } else {
                    text_56 = (char *)data_23e820[2 * (uint32)value_284 + 1];
                    value_280 = 43;
                }
                text_2 = text_329;
                *text_329 = 1;
                text_2[1] = value_280;
                *((uint16 *)text_2 + 1) = 0;
                *((uint32 *)text_2 + 1) = value_284;
                goto LABEL_440;
            case ')':
                if (!livery_sticker_split_count)
                    goto LABEL_1547;
                text_329[2] = 28;
                if (int_2efe94 &&
                        (value_268 = -1968646633, int_2efe94 == *(uint32 *)(model_entry_table + 8 * current_selected_item_category_9)) ||
                    (uint32)open_menu_page_id <= 0x7A &&
                        (favorite_index_2 = find_favorite_index(5, *(uint32 *)(model_entry_table + 8 * current_selected_item_category_9),
                                                                *(uint32 *)&data_271590[4 * open_menu_page_id]),
                         value_268 = 14630035, favorite_index_2 >= 0)) {
                    *((uint32 *)text_329 + 9) = value_268;
                }
                if (open_menu_page_id <= -2) {
                    text_230 = text_328;
                    value_269 = *(uint64 *)(model_entry_table + 8 * current_selected_item_category_9);
                    append_font_color_tag_2 = append_font_color_tag(text_328, HIGH32(value_269) & 0xFFFFFF, &wide_34);
                    text_230 += 183;
                    text_231 =
                        translate_text((uint8 *)&menu_pages_data_2803d0 + *((int *)&menu_pages_data_2803d0 + ((value_269 >> 58) & 3)));
                    utf8_string_9 = copy_utf8_string(append_font_color_tag_2, text_230, text_231);
                    text_232 = translate_text((uint8 *)&menu_pages_data_2803e0 + *((int *)&menu_pages_data_2803e0 + (value_269 >> 60)));
                    utf8_string_10 = copy_utf8_string(utf8_string_9, text_230, text_232);
                    text_33 = append_string(utf8_string_10, " #");
                    text_32 = (char *)&wide_34;
                    goto LABEL_295;
                }
                if (open_menu_page_id == 111) {
                    value_287 = HIGH32(*(uint64 *)(model_entry_table + 8 * current_selected_item_category_9));
                    text_327 = (int64)text_328;
                    if ((uint32)value_287 > 0xFA)
                        goto LABEL_1519;
                    append_font_color_tag_3 = append_font_color_tag(text_328, menu_pages_data_280420[value_287], buffer_2);
                } else {
                    append_font_color_tag_3 = text_328;
                }
                text_327 = (int64)append_font_color_tag_3;
            LABEL_1519:
                if (open_menu_page_id < 0) {
                    current_model_entry_table = model_entry_table;
                } else {
                    mod_group_info = find_mod_group_info(*(uint32 *)&data_271590[4 * open_menu_page_id]);
                    current_model_entry_table = model_entry_table;
                    if (mod_group_info) {
                        mod_group_info_2 = mod_group_info;
                        value_298 = 1;
                        value_299 = HIGH32(*(uint64 *)(model_entry_table + 8 * current_selected_item_category_9));
                        if (value_299 > (uint8)mod_group_info[5])
                            LOW32(value_299) = 0;
                    LABEL_1551:
                        value_301 = *(uint32 *)(current_model_entry_table + 8 * current_selected_item_category_9);
                        cached_item_name = get_cached_item_name((uint8 *)text_327, value_301);
                        if (!value_298) {
                            if (!cached_item_name) {
                                if (open_menu_page_id == -1) {
                                    text_266 = translate_text("Style");
                                } else if (selected_livery_slot < 0 || is_livery_slot(open_menu_page_id)) {
                                    text_266 = (uint8 *)get_rim_category_name(open_menu_page_id);
                                } else {
                                    text_266 = (uint8 *)get_table_label(selected_livery_slot, value_301, value_304);
                                }
                                append_string_62 = append_string((uint8 *)text_327, text_266);
                                append_string_63 = append_string(append_string_62, " ");
                                append_number(append_string_63, favourite_vehicle_index_23 + 1);
                            }
                            goto LABEL_1715;
                        }
                        if (!(uint32)value_299 && cached_item_name) {
                        LABEL_1715:
                            if (!*(uint32 *)get_thread_text_buffer() && menu_pages_int_2f6dc0 != menu_frame_counter && long_2f6db8 &&
                                livery_sticker_split_count > 0) {
                                value_348 = 0;
                                menu_pages_int_2f6dc0 = menu_frame_counter;
                                while ((int)value_348 < livery_sticker_split_count) {
                                    if (value_348 > 0x3F)
                                        break;
                                    value_349 = menu_pages_int_2f6dc4++;
                                    value_350 = *(uint32 *)(model_entry_table + 8LL * (value_349 % livery_sticker_split_count));
                                    if (value_350) {
                                        if (*(uint32 *)get_name_cache_slot(value_350) != value_350 &&
                                            (int)get_cached_item_name(&wide_34, value_350) < 0)
                                            break;
                                    }
                                    ++value_348;
                                }
                            }
                            return 1;
                        }
                        text_328 += 180;
                        value_302 = mod_group_info_2[6];
                        if ((uint32)value_299) {
                            if (value_302 == 2) {
                                value_303 = menu_pages_data_241a60[(uint32)value_299 - 1];
                                goto LABEL_1619;
                            }
                            value_303 = ((uint32)value_299 < 0x1F) + 30 - value_299;
                        } else {
                            value_303 = 0;
                        }
                        if (!value_302) {
                            append_number_25 = append_number(text_328, value_299);
                            append_string_61 = append_string(append_number_25, " / ");
                            append_number(append_string_61, (uint8)mod_group_info_2[5]);
                        LABEL_1626:
                            *((uint64 *)text_329 + 5) = text_328;
                            if (!cached_item_name) {
                                if ((uint32)value_299 && mod_group_info_2[6] == 2) {
                                    value_312 = 45709;
                                    if (_bittest(&value_312, (uint8)(value_299 - 1)))
                                        text_272 = "Turbo";
                                    else
                                        text_272 = "Supercharger";
                                    text_273 = translate_text(text_272);
                                } else {
                                    text_273 = (uint8 *)get_rim_category_name(open_menu_page_id);
                                }
                                append_string((uint8 *)text_327, text_273);
                            }
                            goto LABEL_1715;
                        }
                    LABEL_1619:
                        text_270 = data_265828;
                        if (value_303 > 0)
                            text_270 = "+";
                        append_string_60 = append_string(text_328, text_270);
                        text_271 = " cm";
                        append_number_24 = append_number(append_string_60, value_303);
                        if (mod_group_info_2[6] == 2)
                            text_271 = " %";
                        append_string(append_number_24, text_271);
                        goto LABEL_1626;
                    }
                }
                value_298 = 0;
                mod_group_info_2 = 0;
                LOW32(value_299) = 0;
                goto LABEL_1551;
            case '*':
                goto LABEL_1367;
            case '+':
                if (vehicle_part_page_id || !vehicle_part_order_count)
                    goto LABEL_1387;
                if ((uint32)favourite_vehicle_index_23 <= 5) {
                    text_51 = text_329;
                    wide_12 = menu_pages_data_23c9f0[3 * current_selected_item_category_9];
                    wide_13 = menu_pages_data_23c9f0[3 * current_selected_item_category_9 + 1];
                    wide_14 = wide_13;
                    wide_15 = menu_pages_data_23c9f0[3 * current_selected_item_category_9 + 2];
                    goto LABEL_413;
                }
                favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 - 6);
            LABEL_1387:
                if (vehicle_part_page_id == 2) {
                    if ((uint32)favourite_vehicle_index_23 <= 6) {
                        text_233 = text_329;
                        value_270 = 48LL * (uint32)favourite_vehicle_index_23;
                        wide_29 = *(uint128 *)((char *)&menu_pages_data_23cb10 + value_270 + 16);
                        wide_28 = *(uint128 *)((char *)&menu_pages_data_23cb10 + value_270);
                        wide_30 = *(uint128 *)((char *)&menu_pages_data_23cb10 + value_270 + 32);
                        *((uint128 *)text_329 + 1) = wide_29;
                        *((uint128 *)text_233 + 2) = wide_30;
                        *(uint128 *)text_233 = wide_28;
                        *((uint128 *)text_233 + 1) = wide_29;
                        *((uint32 *)text_233 + 9) = 17554035;
                        return 1;
                    }
                    favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 - 7);
                }
                if (vehicle_part_page_id == 7 && (int)favourite_vehicle_index_23 < 3) {
                    if ((int)favourite_vehicle_index_23 >= 2) {
                        vector_2 = (Vec128)menu_pages_block_240e80;
                        text_2 = text_329;
                        *(uint64 *)text_329 = 2;
                        *((uint64 *)text_2 + 1) = "No plate";
                        current_aim_offset_side_percent = &handling_file_row_value;
                        goto LABEL_304;
                    }
                    outfit_packs_block = (uint32)favourite_vehicle_index_23 == 0;
                    *(uint32 *)text_329 = 4915200;
                    text_2 = text_329;
                    if (outfit_packs_block) {
                        text_56 = "Plate text (PS5 keyboard)";
                        *((uint32 *)text_329 + 1) = 1;
                    } else {
                        text_56 = "Random plate";
                        *((uint32 *)text_329 + 1) = 2;
                    }
                    goto LABEL_440;
                }
                value_292 = 0;
                value_293 = 0;
                LOW32(value_294) = -1;
                while (value_293 < vehicle_part_order_count && (int)value_294 < 0) {
                    value_294 = vehicle_part_order[value_293];
                    value_295 = LOW8(data_271590[4 * value_294 + 3]);
                    if (value_292 != (uint32)favourite_vehicle_index_23 + 3 * (vehicle_part_page_id != 7) - 3)
                        LOW32(value_294) = -1;
                    if (vehicle_part_page_id != value_295)
                        LOW32(value_294) = -1;
                    ++value_293;
                    value_292 += vehicle_part_page_id == value_295;
                }
                if ((int)value_294 >= 0) {
                    value_296 = 44;
                    if ((uint32)value_294 && !is_livery_slot(value_294))
                        value_296 = 3 * ((uint32)value_294 == 84) + 41;
                    text_2 = text_329;
                    text_264 = "Rims";
                    value_297 = data_271590[4 * (uint32)value_294 + 2];
                    *text_329 = 1;
                    text_2[1] = value_296;
                    *((uint16 *)text_2 + 1) = 0;
                    *((uint32 *)text_2 + 1) = value_294;
                LABEL_1516:
                    text_222 = &text_264[value_297];
                    goto LABEL_1321;
                }
                if (!vehicle_part_page_id && (uint32)favourite_vehicle_index_23) {
                    text_83 = text_329;
                    current_item_group_sizes_2 = current_item_group_sizes_6;
                    *(uint16 *)text_329 = 28161;
                    *((uint16 *)current_item_group_sizes_2 + 2) = 0;
                    *(uint32 *)current_item_group_sizes_2 = 0;
                    text_84 = "Rim size";
                    goto LABEL_1018;
                }
                goto LABEL_1547;
            case ',':
                value_271 = -1;
                current_vehicle_part_group_counts = vehicle_part_group_counts;
                value_272 = 0;
                while (2) {
                    if (value_272 == 11)
                        goto LABEL_1547;
                    value_271 += *current_vehicle_part_group_counts > 0;
                    if (value_271 < (int)favourite_vehicle_index_23) {
                        ++value_272;
                        ++current_vehicle_part_group_counts;
                        continue;
                    }
                    break;
                }
                category_member_position = *current_vehicle_part_group_counts;
                if (!*current_vehicle_part_group_counts) {
                LABEL_1547:
                    text_2 = text_329;
                    text_70 = "Nothing for this vehicle";
                    break;
                }
                text_247 = text_329;
                *(uint32 *)text_329 = 10497;
                *((uint32 *)text_247 + 1) = value_272 + 1000;
                *((uint64 *)text_247 + 1) = text_328;
                *((uint64 *)text_247 + 2) = 0;
                AT(uint128, text_247, 24) = 0u;
                *((uint64 *)text_247 + 5) = 0;
                if (!is_livery_slot(open_menu_page_id)) {
                    table_label = get_table_label(value_272, favourite_vehicle_index_10, value_286);
                LABEL_1567:
                    table_label_2 = (char *)table_label;
                    goto LABEL_1569;
                }
                if (open_menu_page_id == 116) {
                    if (value_272 < 5) {
                        pointer_26 = menu_pages_pointer_23eb20;
                    LABEL_1566:
                        table_label = (int64)translate_text(pointer_26[value_272]);
                        goto LABEL_1567;
                    }
                } else if (value_272 <= 8) {
                    pointer_26 = (char **)&menu_pages_pointer_23eb50;
                    goto LABEL_1566;
                }
                table_label_2 = "?";
            LABEL_1569:
                append_string_58 = append_string(text_328, table_label_2);
                append_string_11 = append_string(append_string_58, " (");
                goto LABEL_1570;
            case '-':
                if ((int)favourite_vehicle_index_23 <= 7) {
                    text_2 = text_329;
                    value_273 = 4 * current_selected_item_category_9;
                    text_234 = (&pointer_224970)[4 * current_selected_item_category_9];
                    text_235 = (char *)&vehicle_handling_slider_values + 4 * current_selected_item_category_9;
                    value_274 = data_27b4c0[4 * current_selected_item_category_9 + 2];
                    *(uint64 *)text_329 = 33554435;
                    *((uint64 *)text_2 + 1) = text_234;
                    *((uint64 *)text_2 + 2) = text_235;
                    *((uint64 *)text_2 + 3) = *(uint64 *)&data_27b4c0[value_273];
                    *((uint32 *)text_2 + 8) = value_274;
                    *((uint32 *)text_2 + 9) = 0;
                    goto LABEL_507;
                }
                switch ((uint32)favourite_vehicle_index_23) {
                case 0xA:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241bb0;
                    value_106 = 0x3D00520000LL;
                    text_55 = "Load handling from file";
                    goto LABEL_436;
                case 9:
                    text_2 = text_329;
                    vector_2 = (Vec128)menu_pages_block_241440;
                    value_106 = 0x3C00520000LL;
                    text_55 = "Save handling to file";
                    goto LABEL_436;
                case 8:
                    vector_2 = v_pmovsxbd((Vec128)0x5649Du);
                    text_2 = text_329;
                    *(uint64 *)text_329 = 327683;
                    *((uint64 *)text_2 + 1) = "Top speed (%)";
                    current_aim_offset_side_percent = &handling_loaded_model;
                    goto LABEL_304;
                }
                text_83 = text_329;
                current_item_name_strings_6 = current_item_name_strings_7;
                *(uint16 *)text_329 = 0;
                text_83[2] = 30;
                *(uint32 *)current_item_name_strings_6 = 0;
                current_item_name_strings_6[4] = 0;
                text_84 = "Reset handling";
                goto LABEL_1018;
            default:
                if (arg_1 != 20) {
                    if (arg_1 == 24 || arg_1 == 128) {
                        text_207 = text_329;
                        *text_329 = 1;
                        *((uint32 *)text_207 + 9) = 159744639;
                        if (arg_1 == 24) {
                            if ((uint32)favourite_vehicle_index_23 == 1) {
                                text_261 = text_329;
                                if (dress_target_mode) {
                                    *((uint64 *)text_329 + 1) = "Reset outfit";
                                    *text_261 = 0;
                                    text_261[2] = 79;
                                    *((uint32 *)text_261 + 1) = 132;
                                } else {
                                    *((uint64 *)text_329 + 1) = "Undo last change";
                                    *text_261 = 0;
                                    text_261[2] = 52;
                                    *((uint32 *)text_261 + 1) = 5;
                                }
                                return 1;
                            }
                            if (!(uint32)favourite_vehicle_index_23) {
                                text_208 = text_329;
                                *((uint64 *)text_329 + 1) = "Current model";
                                text_208[1] = 20;
                                *((uint32 *)text_208 + 1) = 4 * (dress_target_mode != 0);
                                return 1;
                            }
                            outfit_packs_block = (uint32)favourite_vehicle_index_23 == 2;
                            value_290 = (uint32)(favourite_vehicle_index_23 - 2);
                            text_262 = text_329;
                            value_291 = data_281fd0[value_290];
                            text_329[1] = 0x80;
                            *((uint32 *)text_262 + 1) = value_290;
                            if (!outfit_packs_block && (uint32)favourite_vehicle_index_23 != 22)
                                *((uint32 *)text_329 + 9) = menu_pages_data_281c00[value_291];
                            costume_category_name = (uint8 *)get_costume_category_name(value_290);
                            goto LABEL_1616;
                        }
                        category_list_entry = get_category_list_entry(favourite_vehicle_index_23);
                        if (category_list_entry < 0) {
                            text_2 = text_329;
                            text_257 = "No outfits";
                            *text_329 = 5;
                        } else {
                            category_list_entry_2 = category_list_entry;
                            data_table_record_2 = get_data_table_record(0x10u, category_list_entry, &wide_34);
                            if (data_table_record_2) {
                                value_275 = AT(uint16, data_table_record_2, 6);
                                if (*(uint32 *)data_table_record_2 == 741043634) {
                                    text_243 = translate_text("Furry - No Paws Clause");
                                } else {
                                    to_option_index_4 = AT(uint16, data_table_record_2, 4);
                                    if ((uint16)to_option_index_4 > 0x9BBu) {
                                        text_267 = translate_text("Character #");
                                        label_text_3 = (uint8 *)copy_label_text(text_328, text_267);
                                        append_number(label_text_3, favourite_vehicle_index_23 + 1);
                                        goto LABEL_1579;
                                    }
                                    text_243 = get_catalog_entry_name(to_option_index_4);
                                }
                                copy_label_text(text_328, text_243);
                            LABEL_1579:
                                entry_category = get_entry_category(category_list_entry_2);
                                append_gender_tag_2 = (uint8 *)append_gender_tag(text_328, entry_category);
                                append_string_59 = append_string(append_gender_tag_2, " (");
                                append_number_23 = append_number(append_string_59, value_275);
                                append_string(append_number_23, ")");
                                text_268 = text_329;
                                text_329[1] = 20;
                                *((uint32 *)text_268 + 1) = category_list_entry_2 + 16;
                                return 1;
                            }
                            text_2 = text_329;
                            *text_329 = 5;
                            text_257 = get_data_status_text(wide_34);
                        }
                        *((uint64 *)text_2 + 1) = text_257;
                        goto LABEL_317;
                    }
                LABEL_1367:
                    if (!((uint8)value_392 | (arg_1 != 38))) {
                        text_244 = text_329;
                        text_245 = text_329 + 2;
                        *(uint16 *)text_329 = 31745;
                        *((uint16 *)text_245 + 2) = 0;
                        *(uint32 *)text_245 = 0;
                        *((uint64 *)text_244 + 1) = "Game Ready Vehicles";
                        *((uint128 *)text_244 + 1) = 0u;
                        *((uint128 *)text_244 + 2) = 0u;
                        value_276 = 0;
                        value_277 = 4LL * (menu_tab_depth & (uint32) ~(menu_tab_depth >> 31));
                        while (value_277 != value_276) {
                            amount_4 = ymmword_2DF5C0.m256_f32[value_276 / 4];
                            if (LOW32(amount_4) == 234 || LOW32(amount_4) == 159) {
                                text_246 = text_329;
                                *text_329 = 5;
                                *((uint64 *)text_246 + 5) = "Vehicle Menu only";
                            }
                            value_276 += 4LL;
                        }
                        return 1;
                    }
                    if (!((uint32)favourite_vehicle_index_23 ^ 1 | arg_1 ^ 0x26)) {
                        text_226 = text_329;
                        current_item_group_sizes = current_item_group_sizes_6;
                        text_227 = text_328;
                        *(uint16 *)text_329 = 28929;
                        *((uint16 *)current_item_group_sizes + 2) = 0;
                        *(uint32 *)current_item_group_sizes = 0;
                        pointer_25 = (uint128 *)text_327;
                        *((uint64 *)text_226 + 1) = text_227;
                        *pointer_25 = 0u;
                        pointer_25[1] = 0u;
                        text_228 = translate_text("Favorites (");
                        append_string_53 = append_string(text_227, text_228);
                        value_1 = 1;
                        search_matches_2 = count_search_matches(1u);
                        text_229 = ")";
                        append_number_22 = append_number(append_string_53, search_matches_2);
                        goto LABEL_1370;
                    }
                    if (arg_1 == 38) {
                        text_258 = text_329;
                        text_259 = text_328;
                        value_288 = favourite_vehicle_index_23 - 2;
                        *(uint32 *)text_329 = 9985;
                        *((uint32 *)text_258 + 1) = value_288;
                        *((uint64 *)text_258 + 1) = text_259;
                        *((uint64 *)text_258 + 2) = 0;
                        AT(uint128, text_258, 24) = 0u;
                        *((uint64 *)text_258 + 5) = 0;
                        LOW32(text_258) = value_288;
                        value_289 = 12LL * value_288;
                        text_260 = translate_text(&data_26eb50[*(uint32 *)((char *)&data_267d60[2] + value_289)]);
                        append_string_55 = append_string(text_259, text_260);
                        append_string_56 = append_string(append_string_55, " (");
                        LOW32(value_289) = *(uint16 *)((char *)&data_267d60[1] + value_289);
                        append_string_57 = append_string_56;
                        category_member_position = get_category_member_position((uint32)text_258) + value_289;
                        append_string_11 = append_string_57;
                    LABEL_1570:
                        current_picked_entity_count = category_member_position;
                        goto LABEL_292;
                    }
                    switch (arg_1) {
                    case 0x16u:
                        if (!(uint32)favourite_vehicle_index_23) {
                            vector_2 = (Vec128)menu_pages_block_242110;
                            text_2 = text_329;
                            *(uint64 *)text_329 = 2;
                            *((uint64 *)text_2 + 1) = "Wardrobe cam (right stick turns)";
                            current_aim_offset_side_percent = &camera_second_view_state;
                            goto LABEL_304;
                        }
                        value_300 = dress_target_mode != 0 && (int)favourite_vehicle_index_23 >= 3;
                        if ((uint32)favourite_vehicle_index_23 + value_300 == 14) {
                            text_2 = text_329;
                            text_265 = "Save current outfit (Outfit presets)";
                            *(uint64 *)text_329 = 15873;
                            goto LABEL_1704;
                        }
                        value_351 = value_300 + favourite_vehicle_index_23;
                        if (value_300 + (int)favourite_vehicle_index_23 >= 4) {
                            text_2 = text_329;
                            text_264 = "Hair";
                            value_352 = (uint32)(value_351 - 4);
                            value_297 = data_280850[value_352];
                            *(uint32 *)text_329 = 6401;
                            *((uint32 *)text_2 + 1) = value_352;
                            goto LABEL_1516;
                        }
                        if (value_351 == 3) {
                            text_2 = text_329;
                            *(uint64 *)text_329 = 2;
                            *((uint64 *)text_2 + 1) = "Preview on me before equip";
                            *((uint64 *)text_2 + 2) = &is_model_changer_camera_on;
                            goto LABEL_1705;
                        }
                        if ((uint32)favourite_vehicle_index_23 + value_300 != 1) {
                            text_83 = text_329;
                            current_item_group_sizes_5 = current_item_group_sizes_6;
                            *(uint16 *)text_329 = 6657;
                            *((uint16 *)current_item_group_sizes_5 + 2) = 0;
                            *(uint32 *)current_item_group_sizes_5 = 0;
                            text_84 = "Worn items (Cross: take off)";
                            goto LABEL_1018;
                        }
                        outfit_packs_block = dress_target_mode == 0;
                        *text_329 = 1;
                        text_2 = text_329;
                        if (outfit_packs_block) {
                            text_216 = "Game Ready Outfits";
                            AT(uint16, text_329, 1) = 24;
                        } else {
                            text_216 = "Outfit presets";
                            AT(uint16, text_329, 1) = 252;
                        }
                        text_2[3] = 0;
                        *((uint32 *)text_2 + 1) = 0;
                        vector_2 = (Vec128)menu_pages_block_241900;
                        goto LABEL_1374;
                    case 0x17u:
                        if (!(uint8)value_392) {
                            text_2 = text_329;
                            *(uint64 *)text_329 = -4293722112LL;
                            text_265 = "Undo last change";
                            goto LABEL_1704;
                        }
                        current_selected_item_category_7 = (uint32)selected_item_category;
                        if (!*((uint32 *)&category_model_counts + (uint32)selected_item_category)) {
                            station_count_3 = item_index_build_state == 0;
                            text_103 = "No items";
                            text_61 = "Loading...";
                            goto LABEL_741;
                        }
                        value_313 = category_first_values[selected_item_category];
                        value_314 = (int)favourite_vehicle_index_23 - 1LL;
                        if (value_313 == 0 || (int)value_314 > value_313) {
                            value_315 = 0;
                            if (!value_313)
                                value_315 = favourite_vehicle_index_23 - 1;
                            value_316 = value_315;
                            text_274 = text_329;
                            value_317 = *(uint16 *)(category_item_order + 2 * (category_sorted_starts[selected_item_category] + value_316));
                            text_329[2] = 19;
                            value_318 = category_model_starts[current_selected_item_category_7];
                            goto LABEL_1688;
                        }
                        if ((uint32)value_314 == value_313) {
                            text_305 = text_329;
                            text_306 = text_328;
                            *(uint64 *)text_329 = 17409;
                            *((uint64 *)text_305 + 1) = text_306;
                            *((uint64 *)text_305 + 2) = 0;
                            AT(uint128, text_305, 24) = menu_pages_block_241e40;
                            *((uint64 *)text_305 + 5) = 0;
                            text_307 = translate_text("Other");
                            append_string_66 = append_string(text_306, text_307);
                            append_string_43 = append_string(append_string_66, " (");
                            current_picked_entity_count = category_sorted_counts[current_selected_item_category_7];
                        } else {
                            current_brand_group_sizes = brand_group_sizes;
                            value_363 = value_314 + (int)category_name_offsets[selected_item_category];
                            if (*(uint16 *)(brand_group_sizes + 2 * value_363) == 1) {
                                value_364 = *(uint16 *)(sorted_item_indices + 2LL * *(uint16 *)(brand_group_start_offsets + 2 * value_363));
                                has_available_group_item_3 = has_available_group_item(
                                    *(uint16 *)(sorted_item_indices + 2LL * *(uint16 *)(brand_group_start_offsets + 2 * value_363)));
                                text_311 = text_329;
                                text_312 = text_328;
                                value_365 = -1968646633;
                                if (!has_available_group_item_3)
                                    value_365 = 159744639;
                                value_366 = 0;
                                *(uint32 *)text_329 = 65281;
                                *((uint32 *)text_311 + 1) = value_364;
                                *((uint64 *)text_311 + 1) = text_312;
                                *((uint128 *)text_311 + 1) = 0u;
                                *((uint32 *)text_311 + 8) = 0;
                                *((uint32 *)text_311 + 9) = value_365;
                                *((uint64 *)text_311 + 5) = 0;
                                value_367 = *(int16 *)(brand_group_name_ids + 2 * value_363);
                                if (value_367 >= 0)
                                    value_366 = value_367 + item_name_strings;
                                append_category_name_2 = (uint8 *)append_category_name(text_312, value_366);
                                append_string_43 = append_string(append_category_name_2, " (");
                                current_picked_entity_count = *(uint16 *)(item_group_sizes + 2 * value_364);
                            } else {
                                text_315 = text_329;
                                text_316 = text_328;
                                value_371 = 0;
                                *(uint32 *)text_329 = 7937;
                                *((uint32 *)text_315 + 1) = value_363;
                                *((uint64 *)text_315 + 1) = text_316;
                                *((uint64 *)text_315 + 2) = 0;
                                AT(uint128, text_315, 24) = menu_pages_block_241e40;
                                *((uint64 *)text_315 + 5) = 0;
                                value_372 = *(int16 *)(brand_group_name_ids + 2 * value_363);
                                if (value_372 >= 0)
                                    value_371 = value_372 + item_name_strings;
                                append_category_name_3 = (uint8 *)append_category_name(text_316, value_371);
                                append_string_43 = append_string(append_category_name_3, " (");
                                current_picked_entity_count = *(uint16 *)(current_brand_group_sizes + 2 * value_363);
                            }
                        }
                        goto LABEL_1159;
                    case 0x18u:
                    case 0x1Cu:
                    case 0x1Du:
                    case 0x1Eu:
                    case 0x20u:
                    case 0x21u:
                    case 0x22u:
                    case 0x24u:
                    case 0x25u:
                    case 0x26u:
                        goto LABEL_1637;
                    case 0x19u:
                        text_275 = text_329;
                        text_276 = text_328;
                        value_319 = data_27df70[first_person_row_offset + (int64)(int)favourite_vehicle_index_23];
                        value_320 = item_info_records + 20 * value_319;
                        *(uint32 *)text_329 = 5889;
                        *((uint32 *)text_275 + 1) = value_319;
                        *((uint64 *)text_275 + 1) = text_276;
                        *((uint64 *)text_275 + 2) = 0;
                        AT(uint128, text_275, 24) = 0u;
                        *((uint64 *)text_275 + 5) = 0;
                        catalog_entry_name = get_item_category_name(value_320);
                        text_33 = text_276;
                        goto LABEL_623;
                    case 0x1Au:
                        if (dress_target_mode)
                            goto LABEL_1650;
                        if (!(uint8)value_392) {
                            text_2 = text_329;
                            *(uint64 *)text_329 = 0xFFFFFC1800130000LL;
                            text_56 = "Remove all tattoos";
                            goto LABEL_440;
                        }
                        favourite_vehicle_index_23 = (uint32)(favourite_vehicle_index_23 - 1);
                    LABEL_1650:
                        if (!wardrobe_entry_count)
                            goto LABEL_1728;
                        entry_3 = get_entry_by_group(-1, favourite_vehicle_index_23);
                        if (entry_3 < 0)
                            return 0;
                        current_wardrobe_group_data = wardrobe_group_data;
                        text_277 = text_329;
                        text_278 = text_328;
                        value_321 = 48LL * (uint32)entry_3;
                        value_322 = *(uint32 *)(wardrobe_group_data + value_321 + 44);
                        *(uint32 *)text_329 = 54785;
                        *((uint32 *)text_277 + 1) = value_322;
                        *((uint64 *)text_277 + 1) = text_278;
                        *((uint64 *)text_277 + 2) = 0;
                        AT(uint128, text_277, 24) = 0u;
                        *((uint64 *)text_277 + 5) = 0;
                        text_279 = translate_text(&aHair[data_280850[*(int *)(current_wardrobe_group_data + value_321 + 44)]]);
                        utf8_string_11 = copy_utf8_string(text_278, (int64)(text_278 + 176), text_279);
                        append_string_17 = append_string(utf8_string_11, " (");
                        filtered_slots = get_entry_by_group(*(uint32 *)(current_wardrobe_group_data + value_321 + 44), -1);
                        goto LABEL_793;
                    case 0x1Bu:
                        if (!(uint8)value_392) {
                            vector_3 = (Vec128)menu_pages_block_2411e0;
                            text_2 = text_329;
                            *(uint64 *)text_329 = 4;
                            *((uint64 *)text_2 + 1) = "Controls";
                            *((uint64 *)text_2 + 2) = &first_person_option_choice;
                            text_42 = (char *)&menu_pages_pointer_23cc60;
                            goto LABEL_487;
                        }
                        if ((uint32)favourite_vehicle_index_23 == 1) {
                            text_2 = text_329;
                            *(uint64 *)text_329 = 0xF00340000LL;
                            text_265 = "Reset body";
                        LABEL_1704:
                            *((uint64 *)text_2 + 1) = text_265;
                            *((uint64 *)text_2 + 2) = 0;
                        LABEL_1705:
                            vector_2 = (Vec128)menu_pages_block_241e40;
                            goto LABEL_506;
                        }
                        if ((int)favourite_vehicle_index_23 <= 3) {
                            outfit_packs_block = (uint32)favourite_vehicle_index_23 == 2;
                            text_2 = text_329;
                            text_304 = "Until game restart";
                            value_357 = -333410127;
                            *(uint64 *)text_329 = 5;
                            if (outfit_packs_block) {
                                text_304 = "Kept in your save";
                                value_357 = -1968646633;
                            }
                            *((uint64 *)text_2 + 1) = text_304;
                            *((uint128 *)text_2 + 1) = 0u;
                            *((uint32 *)text_2 + 8) = 0;
                            *((uint32 *)text_2 + 9) = value_357;
                            goto LABEL_317;
                        }
                        active_toggle_entry =
                            find_active_toggle_entry((int)favourite_vehicle_index_23 - 4, favourite_vehicle_index_10, value_206);
                        if (active_toggle_entry == -99) {
                            text_2 = text_329;
                            text_70 = "Nothing for this character";
                            goto LABEL_817;
                        }
                        if (active_toggle_entry <= 0x2E && first_person_option_choice) {
                            value_369 = 48LL * active_toggle_entry;
                            wide_32 = *(uint128 *)((char *)&menu_pages_data_225420 + value_369 + 16);
                            wide_31 = *(uint128 *)((char *)&menu_pages_data_225420 + value_369);
                            wide_33 = *(uint128 *)((char *)&menu_pages_data_225420 + value_369 + 32);
                            text_314 = text_329;
                            *(uint128 *)text_329 = wide_31;
                            *((uint128 *)text_314 + 1) = wide_32;
                            *((uint128 *)text_314 + 1) = wide_32;
                            *((uint128 *)text_314 + 2) = wide_33;
                            value_370 = (uint8)*text_314;
                            if (value_370) {
                                if (value_370 == 3 && !*((uint32 *)text_329 + 9))
                                    *((uint32 *)text_329 + 9) = -333410127;
                            } else {
                                *((uint32 *)text_329 + 9) = 1701079207;
                            }
                            return 1;
                        }
                        if ((active_toggle_entry & 0x80000000) != 0) {
                            value_164 = ~active_toggle_entry;
                            text_101 = (char *)&menu_pages_data_28087c;
                            goto LABEL_697;
                        }
                        if (active_toggle_entry == 63) {
                            vector_3 = (Vec128)menu_pages_block_241830;
                            text_2 = text_329;
                            *(uint64 *)text_329 = 3;
                            *((uint64 *)text_2 + 1) = "Player Size (%)";
                            *((uint64 *)text_2 + 2) = &player_size_percent;
                            text_42 = (char *)0x19000000C8LL;
                            goto LABEL_487;
                        }
                        if (active_toggle_entry > 0x3F) {
                            value_378 = active_toggle_entry - 64;
                            switch (active_toggle_entry) {
                            case 'F':
                                text_319 = "Cleavage";
                                break;
                            case 'O':
                                text_319 = "Hip width";
                                break;
                            case '\\':
                                text_319 = "Biceps";
                                break;
                            default:
                                text_319 = "Triceps";
                                break;
                            }
                            text_2 = text_329;
                            text_323 = (char *)&data_2ede50 + 4 * value_378;
                            value_382 = *((char *)&data_272ba0 + 12 * value_378 + 9);
                            *(uint64 *)text_329 = 3;
                            *((uint64 *)text_2 + 1) = text_319;
                            *((uint64 *)text_2 + 2) = text_323;
                            *((uint32 *)text_2 + 6) = value_382;
                            AT(uint64, text_2, 28) = 0x500000096LL;
                            *((uint32 *)text_2 + 9) = -333410127;
                            goto LABEL_507;
                        }
                        text_321 = (char *)menu_pages_data_280898 + menu_pages_data_280898[active_toggle_entry];
                        text_322 = (char *)&wardrobe_slot_values + 4 * active_toggle_entry;
                        value_380 = active_toggle_entry == 0;
                        if (active_toggle_entry)
                            value_381 = wardrobe_slot_counts[active_toggle_entry] - 1;
                        else
                            value_381 = wardrobe_slot_counts[0];
                        text_2 = text_329;
                        *(uint64 *)text_329 = 3;
                        *((uint64 *)text_2 + 1) = text_321;
                        value_257 = 0x8AA8D61700000001LL;
                        *((uint64 *)text_2 + 2) = text_322;
                        *((uint32 *)text_2 + 6) = value_380;
                        *((uint32 *)text_2 + 7) = value_381;
                        goto LABEL_1249;
                    case 0x1Fu:
                        current_selected_brand_group_14 = (char *)selected_brand_group;
                        value_323 =
                            *(uint16 *)(sorted_item_indices + 2LL * (*(uint16 *)(brand_group_start_offsets + 2LL * selected_brand_group) +
                                                                     (uint32)favourite_vehicle_index_23));
                        value_324 = *(uint16 *)(item_group_sizes + 2 * value_323);
                        current_item_group_sizes_6 = (char *)item_group_sizes;
                        value_325 = value_323;
                        LOW8(current_item_name_strings_7) = value_324 != 1;
                        value_326 = -(value_324 != 1);
                        current_selected_item_category_9 = (uint32)selected_item_category;
                        text_327 = value_323;
                        LOW16(favourite_vehicle_index_23) = value_324;
                        value_327 = 19;
                        if (value_324 == 1)
                            value_325 = *(uint16 *)(item_group_start_offsets + 2 * text_327) -
                                        category_model_starts[current_selected_item_category_9];
                        else
                            value_327 = 0;
                        text_280 = text_327;
                        has_available_group_item_2 = has_available_group_item(text_327);
                        value_328 = -1968646633;
                        text_281 = text_329;
                        if (!has_available_group_item_2)
                            value_328 = 159744639;
                        *text_329 = (char)current_item_name_strings_7;
                        text_282 = text_328;
                        text_281[1] = value_326;
                        text_281[2] = value_327;
                        text_281[3] = 0;
                        *((uint32 *)text_281 + 1) = value_325;
                        *((uint64 *)text_281 + 1) = text_282;
                        *((uint128 *)text_281 + 1) = 0u;
                        *((uint32 *)text_281 + 8) = 0;
                        *((uint32 *)text_281 + 9) = value_328;
                        *((uint64 *)text_281 + 5) = 0;
                        value_329 = *(uint16 *)(item_name_offsets + 2 * text_280);
                        text_283 = 0;
                        current_item_name_strings_7 = (uint8 *)item_name_strings;
                        text_284 = (char *)(item_name_strings + value_329);
                        value_392 = value_329;
                        if ((value_329 & 0x8000u) == 0LL)
                            text_283 = (char *)(item_name_strings + value_329);
                        text_329 = text_283;
                        if (!text_283)
                            goto LABEL_1932;
                        value_330 = *(uint16 *)(brand_group_name_ids + 2LL * (uint64)current_selected_brand_group_14);
                        if ((value_330 & 0x8000u) != 0LL || !current_item_name_strings_7)
                            goto LABEL_1932;
                        text_285 = &current_item_name_strings_7[value_330];
                        value_331 = 0;
                        value_332 = 0x100000000LL;
                        value_333 = data_2e1588[current_selected_item_category_9];
                        do {
                            value_334 = value_331;
                            value_335 = value_332;
                            ++value_331;
                            value_332 += 0x100000000LL;
                        } while (text_284[value_334]);
                        value_336 = 0;
                        do {
                            value_335 -= 0x100000000LL;
                            outfit_packs_block = text_285[value_336++] == 0;
                        } while (!outfit_packs_block);
                        value_337 = value_336 - 1;
                        if (value_336 - 1 >= value_334 || value_334 >= 0x40)
                            goto LABEL_1868;
                        current_selected_item_category_9 = (uint32)menu_pages_int_2f6e50 ^ 1LL;
                        menu_pages_int_2f6e50 ^= 1u;
                        if (value_333) {
                            if (!(uint32)compare_text_ignoring_case((int64)&text_284[value_331 - value_336], text_285, value_337) &&
                                text_284[(value_335 >> 32) - 1] == 32) {
                                value_338 = value_331 - value_336;
                                value_339 = (int)value_338;
                                current_selected_item_category_9 <<= 6;
                                text_286 = &page_item_marked_bytes[current_selected_item_category_9];
                                value_340 = value_338;
                                value_341 = 0x304100000000LL;
                                while ((int)value_340 > 0) {
                                    value_342 = (uint8)current_item_name_strings_7[value_392 - 1 + value_340];
                                    if (value_342 > 0x2D || !_bittest64(&value_341, value_342))
                                        goto LABEL_1906;
                                    --value_340;
                                    --value_339;
                                }
                                if (value_340) {
                                LABEL_1906:
                                    memcpy(&page_item_marked_bytes[current_selected_item_category_9], text_284, value_339);
                                    page_item_marked_bytes[value_339 + current_selected_item_category_9] = 0;
                                LABEL_1933:
                                    append_category_name_4 = (uint8 *)append_category_name(text_328, text_286);
                                    if ((uint16)favourite_vehicle_index_23 == 1)
                                        return 1;
                                    append_string_43 = append_string(append_category_name_4, " (");
                                    current_picked_entity_count = *(uint16 *)&current_item_group_sizes_6[2 * text_327];
                                LABEL_1159:
                                    append_string_11 = append_string_43;
                                    goto LABEL_292;
                                }
                            }
                        } else if (!(uint32)compare_text_ignoring_case(text_284, text_285, value_337)) {
                            text_286 = text_284;
                            if (text_329[value_336 - 1] == 32) {
                                value_373 = 32;
                                text_286 = &text_329[value_336 - 1];
                                value_374 = 0x304100000000LL;
                                while (1) {
                                    if (value_373 > 0x2Du)
                                        goto LABEL_1933;
                                    if (!_bittest64(&value_374, value_373))
                                        break;
                                    value_373 = *++text_286;
                                }
                                if (!value_373)
                                LABEL_1932:
                                    text_286 = text_329;
                            }
                            goto LABEL_1933;
                        }
                    LABEL_1868:
                        text_286 = text_284;
                        goto LABEL_1933;
                    case 0x23u:
                        *current_item_group_sizes_6 = 23;
                        copy_catalog_label(text_328, 7u,
                                           *((uint32 *)*(&pointer_23c930 + 3 * label_group_id) + 2 * current_selected_item_category_9));
                        return 1;
                    case 0x27u:
                        if ((int)favourite_vehicle_index_23 < data_267d60[6 * selected_vehicle_category + 1]) {
                            favourite_vehicle_index_23 = data_267d60[6 * selected_vehicle_category] + (uint32)favourite_vehicle_index_23;
                            goto LABEL_1692;
                        }
                        nth_vehicle = find_nth_vehicle_in_category(
                            selected_vehicle_category, (uint32)favourite_vehicle_index_23 - data_267d60[6 * selected_vehicle_category + 1]);
                        text_299 = text_329;
                        text_329[2] = 77;
                        *((uint32 *)text_299 + 1) = nth_vehicle;
                        if (nth_vehicle < 0)
                            return 1;
                        text_209 = (char *)menu_pages_data_28080c + menu_pages_data_28080c[nth_vehicle];
                        goto LABEL_1269;
                    default:
                        switch (arg_1) {
                        case 0x2Fu:
                            text_287 = text_329;
                            favourite_vehicle_index_20 = favourite_vehicle_index_23;
                            text_288 = text_328;
                            *(uint32 *)text_329 = 12289;
                            *((uint32 *)text_287 + 1) = favourite_vehicle_index_20;
                            *((uint64 *)text_287 + 1) = text_288;
                            *((uint64 *)text_287 + 2) = 0;
                            AT(uint128, text_287, 24) = 0u;
                            *((uint64 *)text_287 + 5) = 0;
                            text_289 = (int64)(text_288 + 184);
                            if (favourite_vehicle_index_20 > 13)
                                text_290 = translate_text("Hidden weapons");
                            else
                                text_290 = translate_text(&data_27c1a0[data_2729b0[3 * current_selected_item_category_9 + 1]]);
                            utf8_string_12 = copy_utf8_string(text_328, text_289, text_290);
                            append_string_17 = append_string(utf8_string_12, " (");
                            filtered_slots = get_category_item_1b5141(favourite_vehicle_index_23, -1, value_346, value_347);
                            break;
                        case 0x30u:
                            category_item = get_category_item_1b5141(open_item_category, favourite_vehicle_index_23, value_206, 26);
                            text_291 = text_329;
                            text_329[2] = 40;
                            *((uint32 *)text_291 + 1) = category_item;
                            if (page_row_marks[category_item])
                                text_32 = (char *)(page_entry_list + 32LL * category_item);
                            else
                                text_32 = &data_27c1a0[*((uint16 *)&data_26f930 + 14 * category_item + 11)];
                            goto LABEL_465;
                        case 0x44u:
                            current_selected_item_category_8 = (uint32)selected_item_category;
                            if (category_sorted_counts[selected_item_category]) {
                                text_274 = text_329;
                                value_317 = *(uint16 *)(category_item_order + 2 * (category_sorted_starts[selected_item_category] +
                                                                                   (int64)(int)favourite_vehicle_index_23));
                                text_329[2] = 19;
                                value_318 = category_model_starts[current_selected_item_category_8];
                            LABEL_1688:
                                *((uint32 *)text_274 + 1) = value_317 - value_318;
                                current_model_entry_table_3 = model_entry_table;
                                if (is_model_available(*(uint32 *)(model_entry_table + 8 * value_317)))
                                    *((uint32 *)text_329 + 9) = -1968646633;
                                request_item_display_name(text_328, *(uint32 *)(current_model_entry_table_3 + 8 * value_317));
                                return 1;
                            }
                            goto LABEL_1701;
                        case 0x71u:
                            favourite_vehicle_index_23 = get_favourite_vehicle_index((int)favourite_vehicle_index_23 - 1);
                        LABEL_1692:
                            if ((uint32)favourite_vehicle_index_23 > 0x146)
                                return 0;
                            favourite_vehicle_index_21 = favourite_vehicle_index_23;
                            value_343 = 16LL * (uint32)favourite_vehicle_index_23;
                            text_292 = &data_26eb50[*(uint16 *)&((uint8 *)&data_2668f0)[value_343 + 14]];
                            text_293 = text_329;
                            text_329[2] = 25;
                            *((uint32 *)text_293 + 1) = favourite_vehicle_index_21;
                            value_1 = 1;
                            if ((int)find_favorite_index(1, *(uint64 *)&((uint8 *)&data_2668f0)[value_343],
                                                         HIGH32(*(uint64 *)&((uint8 *)&data_2668f0)[value_343])) >= 0)
                                *((uint32 *)text_329 + 9) = 14630035;
                            append_number_22 = text_328;
                            text_229 = text_292;
                        LABEL_1370:
                            append_string(append_number_22, text_229);
                            return value_1;
                        case 0xD6u:
                            unique_group_entry = get_unique_group_entry(favourite_vehicle_index_23, favourite_vehicle_index_10, value_206);
                            if (unique_group_entry != -1) {
                                unique_group_entry_2 = unique_group_entry;
                                if (unique_group_entry < -1) {
                                    value_345 = (uint32)(-2 - unique_group_entry);
                                    group_name_length =
                                        get_group_name_length(-2 - unique_group_entry, favourite_vehicle_index_10, value_344);
                                    text_294 = text_328;
                                    group_name_length_2 = group_name_length;
                                    memcpy(text_328, (char *)(wardrobe_name_table + 96 * value_345), group_name_length);
                                    text_295 = text_329;
                                    current_selected_brand_group_13 = current_selected_brand_group_14;
                                    text_294[group_name_length_2] = 0;
                                    *text_295 = 6;
                                    *(uint32 *)((char *)current_selected_brand_group_13 + 3) = 0;
                                    *current_selected_brand_group_13 = 0;
                                    *((uint64 *)text_295 + 1) = text_294;
                                    goto LABEL_311;
                                }
                                value_354 = 96LL * (uint32)unique_group_entry;
                                for (i1 = (uint8 *)(wardrobe_name_table + value_354 + 2);; ++i1) {
                                    value_355 = (uint8) * (i1 - 2);
                                    if (!*(i1 - 2) || value_355 == 58)
                                        break;
                                }
                                if (!(uint8)value_355)
                                    i1 = (uint8 *)(wardrobe_name_table + value_354);
                                append_string_65 = append_string(text_328, i1);
                                value_356 = wardrobe_group_data + 48LL * unique_group_entry_2;
                                if (AT(uint32, value_356, 40))
                                    text_303 = translate_text(" (off)");
                                else
                                    text_303 = data_265828;
                                append_string(append_string_65, text_303);
                                value_360 = AT(uint32, value_356, 36);
                                if (value_360 < 2) {
                                    value_362 = 0;
                                    text_309 = 0;
                                    value_361 = 0;
                                    text_219 = 0;
                                } else {
                                    value_361 = value_360 - 1;
                                    value_362 = 4;
                                    text_309 = (char *)&wardrobe_entry_offsets + 4 * unique_group_entry_2;
                                    text_219 = (char *)(long_2e1868 + ((uint64)unique_group_entry_2 << 6));
                                }
                                text_220 = text_329;
                                *text_329 = value_362;
                                AT(uint16, text_220, 1) = 4864;
                                text_220[3] = 0;
                                text_310 = text_328;
                                *((uint32 *)text_220 + 1) = -2 - unique_group_entry_2;
                                *((uint64 *)text_220 + 1) = text_310;
                                *((uint64 *)text_220 + 2) = text_309;
                                *((uint32 *)text_220 + 6) = 0;
                                *((uint32 *)text_220 + 7) = value_361;
                                *((uint64 *)text_220 + 4) = 0;
                            LABEL_1306:
                                *((uint64 *)text_220 + 5) = text_219;
                                return 1;
                            }
                            if ((uint32)get_unique_group_entry(-1, favourite_vehicle_index_10, value_344))
                                return 0;
                        LABEL_1728:
                            text_2 = text_329;
                            text_70 = "Nothing worn";
                            goto LABEL_817;
                        case 0xFFu:
                            current_selected_item_group = selected_item_group;
                            if (*(uint16 *)(item_group_sizes + 2LL * selected_item_group)) {
                                text_269 = text_329;
                                text_329[2] = 19;
                                current_item_group_start_offsets = item_group_start_offsets;
                                value_305 = (uint32)favourite_vehicle_index_23 +
                                            *(uint16 *)(item_group_start_offsets + 2 * current_selected_item_group);
                                *((uint32 *)text_269 + 1) = favourite_vehicle_index_23 +
                                                            *(uint16 *)(item_group_start_offsets + 2 * current_selected_item_group) -
                                                            category_model_starts[selected_item_category];
                                current_model_entry_table_2 = model_entry_table;
                                if (is_model_available(*(uint32 *)(model_entry_table + 8 * value_305)))
                                    *((uint32 *)text_329 + 9) = -1968646633;
                                if ((uint32)request_item_display_name(
                                        text_328,
                                        *(uint32 *)(current_model_entry_table_2 +
                                                    8LL * (*(uint16 *)(current_item_group_start_offsets + 2 * current_selected_item_group) +
                                                           (uint32)favourite_vehicle_index_23)))) {
                                    value_306 = *(uint16 *)(item_name_offsets + 2 * current_selected_item_group);
                                    if ((value_306 & 0x8000u) == 0LL && item_name_strings != 0) {
                                        value_307 = value_306 + item_name_strings;
                                        for (i2 = 0;; ++i2) {
                                            value_308 = AT(uint8, value_307, i2);
                                            value_309 = text_328[i2];
                                            if (!value_308)
                                                break;
                                            if (!value_309)
                                                return 1;
                                            if (value_308 != value_309) {
                                                value_310 = value_308 | 0x20;
                                                if ((uint8)(value_310 - 97) > 0x19u || value_310 != (value_309 | 0x20))
                                                    return 1;
                                            }
                                        }
                                        if (value_309 == 44 || value_309 == 32) {
                                            while ((uint32)value_309 - 44 < 2 || value_309 == 32)
                                                value_309 = text_328[++i2];
                                            if (value_309) {
                                                do {
                                                    text_313 = text_328;
                                                    value_368 = text_328[i2];
                                                    *text_328 = value_368;
                                                    text_328 = text_313 + 1;
                                                } while (value_368);
                                            }
                                        }
                                    }
                                }
                                return 1;
                            }
                        LABEL_1701:
                            text_2 = text_329;
                            text_70 = "No items";
                            goto LABEL_817;
                        default:
                        LABEL_1637:
                            if ((uint8)value_392 | (arg_1 != 17)) {
                                if (!((uint32)favourite_vehicle_index_23 ^ 1 | arg_1 ^ 0x11)) {
                                    text_83 = text_329;
                                    current_item_group_sizes_3 = current_item_group_sizes_6;
                                    *(uint16 *)text_329 = 29441;
                                    *((uint16 *)current_item_group_sizes_3 + 2) = 0;
                                    *(uint32 *)current_item_group_sizes_3 = 0;
                                    text_84 = "Last 10 models";
                                    goto LABEL_1018;
                                }
                                switch (arg_1) {
                                case 0x11u:
                                    favourite_vehicle_index_22 = favourite_vehicle_index_23;
                                    text_300 = text_329;
                                    text_301 = text_328;
                                    value_353 = favourite_vehicle_index_23 - 2;
                                    *(uint32 *)text_329 = 4609;
                                    *((uint32 *)text_300 + 1) = value_353;
                                    *((uint64 *)text_300 + 1) = text_301;
                                    *((uint64 *)text_300 + 2) = 0;
                                    AT(uint128, text_300, 24) = 0u;
                                    *((uint64 *)text_300 + 5) = 0;
                                    text_302 = translate_text(&data_27f670[data_280940[favourite_vehicle_index_22 - 2]]);
                                    append_string_64 = append_string(text_301, text_302);
                                    append_string_17 = append_string(append_string_64, " (");
                                    favourite_vehicle_index_6 = value_353;
                                LABEL_562:
                                    filtered_slots = map_row_to_option_index(favourite_vehicle_index_6, -1);
                                    goto LABEL_793;
                                case 7u:
                                    animation_entry = (uint32 *)get_animation_entry(favourite_vehicle_index_23);
                                    costume_category_name =
                                        (uint8 *)lookup_animation_name(data_280980[current_selected_item_category_9], &wide_34);
                                    *current_item_group_sizes_6 = 5;
                                    if (!costume_category_name) {
                                        catalog_entry_name = get_data_status_text(wide_34);
                                    LABEL_622:
                                        text_33 = text_328;
                                    LABEL_623:
                                        text_32 = catalog_entry_name;
                                        goto LABEL_295;
                                    }
                                    if (!*costume_category_name) {
                                        value_375 = animation_entry[1];
                                        if ((uint32)value_375)
                                            current_animation_name_2 = get_current_animation_name(value_375);
                                        else
                                            current_animation_name_2 = 0;
                                        append_hex_number_2 = append_hex_number(text_328, *animation_entry);
                                        if (!current_animation_name_2)
                                            return 1;
                                        append_string_69 = append_string(append_hex_number_2, " (");
                                        append_string_70 = append_string(append_string_69, current_animation_name_2);
                                        text_203 = text_328;
                                        text_204 = " variant)";
                                        append_string_49 = append_string_70;
                                    LABEL_1230:
                                        text_144 = translate_text(text_204);
                                        text_80 = append_string_49;
                                        text_81 = (int64)(text_203 + 192);
                                        goto LABEL_1007;
                                    }
                                LABEL_1616:
                                    copy_label_text(text_328, costume_category_name);
                                    return 1;
                                case 0xFu:
                                    text_317 = text_329;
                                    text_329[2] = 14;
                                    value_376 = data_270fc0[6 * selected_second_table_list + 2] + (uint32)favourite_vehicle_index_23;
                                    *((uint32 *)text_317 + 1) = value_376;
                                    append_item_name(text_328, 3u, value_376);
                                    return 1;
                                case 0x12u:
                                    to_option_index_5 = map_row_to_option_index(option_list_page_id, favourite_vehicle_index_23);
                                    break;
                                default:
                                    if (arg_1 != 79) {
                                        if (arg_1 == 248) {
                                            to_option_index_6 =
                                                *(uint16 *)(saved_list_header + 2 * (favourite_vehicle_index_23 & 0xFFF) + 8);
                                            goto LABEL_1916;
                                        }
                                        if (arg_1 != 115)
                                            goto LABEL_1759;
                                    }
                                    to_option_index_5 = get_list_row_target(arg_1, favourite_vehicle_index_23);
                                    break;
                                }
                                to_option_index_6 = to_option_index_5;
                                if (to_option_index_5 < 0) {
                                    text_2 = text_329;
                                    text_70 = "No favourites yet: Square on a model";
                                    goto LABEL_817;
                                }
                            LABEL_1916:
                                text_318 = text_329;
                                text_329[2] = 16;
                                *((uint32 *)text_318 + 1) = to_option_index_6;
                                if (to_option_index_6 < 0x9BC) {
                                    value_377 = *(uint64 *)(local_player_slot_table + 12LL * to_option_index_6);
                                    if ((int)find_favorite_slot(value_377) >= 0)
                                        *((uint32 *)text_329 + 9) = 14630035;
                                    if (listed_ped_model_hash == value_377)
                                        *((uint32 *)text_329 + 9) = -1968646633;
                                    costume_category_name = get_catalog_entry_name(to_option_index_6);
                                    goto LABEL_1616;
                                }
                                list_item_hash_3 = get_list_item_hash(to_option_index_6);
                                if ((int)find_favorite_index(0, list_item_hash_3, HIGH_INT32(list_item_hash_3)) >= 0)
                                    *((uint32 *)text_329 + 9) = 14630035;
                                list_item_hash_4 = get_list_item_hash(to_option_index_6);
                                favorite_custom_name = get_favorite_custom_name(list_item_hash_4);
                                if (!favorite_custom_name) {
                                    if (to_option_index_6 > 0xBBB || spawn_file_entry_state != 1 || !(uint8)spawn_file_name) {
                                        text_320 = translate_text("Model ");
                                        append_string_67 = append_string(text_328, text_320);
                                        append_string_68 = append_string(append_string_67, "0x");
                                        for (i3 = 60; i3 >= 0; i3 -= 4) {
                                            value_379 = list_item_hash_4 >> i3;
                                            *append_string_68++ = a0123456789abcd_1[value_379 & 0xF];
                                        }
                                        *append_string_68 = 0;
                                        goto LABEL_1925;
                                    }
                                    favorite_custom_name = (uint8 *)&spawn_file_name;
                                }
                                copy_text_escaping_markup(text_328, 96, favorite_custom_name);
                            LABEL_1925:
                                target_ped_gender_2 = get_target_ped_gender(list_item_hash_4);
                                append_gender_tag(text_328, target_ped_gender_2);
                                return 1;
                            }
                            text_296 = text_329;
                            current_item_group_sizes_4 = current_item_group_sizes_6;
                            text_297 = text_328;
                            *(uint16 *)text_329 = 20225;
                            *((uint16 *)current_item_group_sizes_4 + 2) = 0;
                            *(uint32 *)current_item_group_sizes_4 = 0;
                            pointer_27 = (uint128 *)text_327;
                            *((uint64 *)text_296 + 1) = text_297;
                            *pointer_27 = 0u;
                            pointer_27[1] = 0u;
                            text_298 = translate_text("Favorites (");
                            append_string_17 = append_string(text_297, text_298);
                            filtered_slots = count_two_list_entries();
                            break;
                        }
                    LABEL_793:
                        append_string_11 = append_string_17;
                        current_picked_entity_count = filtered_slots;
                    LABEL_292:
                        append_number_6 = append_number(append_string_11, current_picked_entity_count);
                    LABEL_293:
                        text_32 = ")";
                    LABEL_294:
                        text_33 = append_number_6;
                    LABEL_295:
                        append_string(text_33, text_32);
                        return 1;
                    }
                }
                if (model_group_entry_count) {
                    text_241 = text_329;
                    favourite_vehicle_index_18 = favourite_vehicle_index_23;
                    text_329[2] = 17;
                    *((uint32 *)text_241 + 1) = favourite_vehicle_index_18;
                    if (model_list_kind == 3) {
                        highlighted_preset_hash = get_highlighted_preset_hash(favourite_vehicle_index_23);
                        if (HIGH32(highlighted_preset_hash) == 741043634) {
                            switch ((uint32)highlighted_preset_hash) {
                            case 0x459CAB43:
                                text_242 = "Furry 1 (alternate)";
                                goto LABEL_1615;
                            case 0xC4300669:
                                text_242 = "Furry 2 (wrap)";
                                goto LABEL_1615;
                            case 0xCD3AE3E5:
                                text_242 = "Furry 2";
                                goto LABEL_1615;
                            case 0xA4B6B621:
                                text_242 = "Furry 1";
                            LABEL_1615:
                                costume_category_name = translate_text(text_242);
                                goto LABEL_1616;
                            }
                        }
                        text_263 = text_328;
                        favourite_vehicle_index_19 = favourite_vehicle_index_23;
                        highlighted_preset_hash_2 = (uint32)highlighted_preset_hash;
                    } else {
                        favourite_vehicle_index_19 = favourite_vehicle_index_23;
                        text_263 = text_328;
                        highlighted_preset_hash_2 = *(uint32 *)(model_group_entries + (uint32)(32 * favourite_vehicle_index_23));
                    }
                    append_outfit_name(text_263, highlighted_preset_hash_2, favourite_vehicle_index_19);
                    return 1;
                }
                text_2 = text_329;
                text_70 = "No outfits";
                break;
            }
        LABEL_817:
            *(uint64 *)text_2 = 5;
            goto LABEL_818;
        }
    LABEL_1004:
        result = build_settings_row(arg_1, favourite_vehicle_index_23, text_329, text_328);
        break;
    }
    return result;
}

// Builds a row order with headings grouped by entry type.
int64 build_grouped_row_layout(uint8 *pointer_1) {
    int64 value_1, current_weapon_editor_data, value_5;
    int value_2, value_3, value_4;
    uint32 value_6;
    char value_7;
    uint8 *i;

    *pointer_1 = -1;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    current_weapon_editor_data = weapon_editor_data;
    value_4 = 1;
    for (i = (uint8 *)(weapon_editor_data + 82);; i += 32) {
        value_5 = value_4;
        if (value_1 >= AT(int, current_weapon_editor_data, 48))
            break;
        value_6 = *i;
        if (value_6 == 3) {
            value_7 = value_1;
        } else {
            if (_bittest(&value_2, value_6))
                goto LABEL_8;
            value_2 |= 1 << value_6;
            value_7 = -2 - value_6;
        }
        ++value_4;
        pointer_1[value_5] = value_7;
    LABEL_8:
        ++value_1;
        value_3 |= value_6 != 0;
    }
    if (value_3) {
        ++value_4;
        pointer_1[value_5] = -6;
    }
    *(uint16 *)&pointer_1[value_4] = -1799;
    return (uint32)(value_4 + 2);
}

// Probably: rebuilds the ordered index list for a page.
char build_sorted_list(int arg_1) {
    int current_radio_list_page_id, station_index, value_1, collect_station_tracks_2, value_7, current_radio_station_count_2, value_12,
        current_radio_list_page_id_2, collect_station_tracks_4;
    uint32 station_index_2, current_sorted_list_source_id_3;
    int64 station, value_2, current_radio_station_names, value_3, current_radio_station_count, station_2, current_station_track_table,
        value_4, value_5, value_6, current_radio_station_names_2, value_8, station_3, value_9;
    int64 value_10, value_11, current_sorted_list_source_id_2, radio_station_list, collect_station_tracks_3;
    uint8 station_index_3;
    int *current_sorted_list_source_id;
    int *current_current_radio_station_index;
    uint128 *pointer_1;

    radio_station_list = get_radio_station_list();
    current_sorted_list_source_id = &sorted_list_source_id;
    current_current_radio_station_index = &current_radio_station_index;
    current_radio_list_page_id = radio_list_page_id;
    if (sorted_list_source_id >= 0)
        current_current_radio_station_index = &sorted_list_source_id;
    station_index = *current_current_radio_station_index;
    if (arg_1 == 108 && radio_list_page_id != sorted_list_page_id) {
        radio_station_count = 0;
        radio_list_cache_id = -2;
        LOW32(current_sorted_list_source_id) = get_station_count(radio_station_list);
        value_1 = 0;
        station_index_2 = 0;
        current_sorted_list_source_id_3 = (uint32)current_sorted_list_source_id;
        current_radio_list_page_id_2 = current_radio_list_page_id;
        while (1) {
            if (station_index_2 >= current_sorted_list_source_id_3 || value_1 >= 144) {
                if (current_radio_list_page_id == 2) {
                    current_radio_station_names_2 = radio_station_names;
                    value_7 = 0;
                    value_8 = 0;
                    LOW32(current_sorted_list_source_id) = value_1 & ~(value_1 >> 31);
                    current_sorted_list_source_id_2 = (uint32)current_sorted_list_source_id;
                    while (current_sorted_list_source_id_2 != value_8) {
                        station_index_3 = radio_station_order[value_8];
                        station_3 = get_station_by_index(radio_station_list, station_index_3);
                        if ((uint32)get_station_kind_flags(station_3) > 1 ||
                            (LOW32(current_sorted_list_source_id) = get_station_name_hash(station_3),
                             (uint32)current_sorted_list_source_id == custom_station_id)) {
                            value_9 = value_7++;
                            *(uint64 *)(current_radio_station_names_2 + 8 * value_9) =
                                *(uint64 *)(current_radio_station_names_2 + 8 * value_8);
                            current_sorted_list_source_id = (int *)radio_station_order;
                            radio_station_order[value_9] = station_index_3;
                        }
                        ++value_8;
                    }
                    current_radio_list_page_id = current_radio_list_page_id_2;
                    radio_station_count = value_7;
                }
                sorted_list_page_id = current_radio_list_page_id;
                return (char)current_sorted_list_source_id;
            }
            station = get_station_by_index(radio_station_list, station_index_2);
            if (current_radio_list_page_id != 0 && station != 0)
                break;
            if (station)
                goto LABEL_12;
            LOW8(current_sorted_list_source_id) = 1;
            value_2 = 0;
        LABEL_19:
            current_radio_station_names = radio_station_names;
            value_3 = 0;
            current_radio_station_count = radio_station_count;
            current_radio_station_count_2 = radio_station_count;
            while (value_3 < current_radio_station_count && ((uint8)current_sorted_list_source_id & 1) == 0) {
                if ((uint32)get_station_kind_flags(station) < 2)
                    goto LABEL_25;
                LOW8(current_sorted_list_source_id) = *(uint64 *)(current_radio_station_names + 8 * value_3++) == value_2;
            }
            if (((uint8)current_sorted_list_source_id & 1) != 0)
                goto LABEL_26;
        LABEL_25:
            *(uint64 *)(current_radio_station_names + 8 * current_radio_station_count) = value_2;
            current_radio_station_count_2 = current_radio_station_count + 1;
            radio_station_count = current_radio_station_count + 1;
            current_sorted_list_source_id = (int *)radio_station_order;
            radio_station_order[current_radio_station_count] = station_index_2;
        LABEL_26:
            current_radio_list_page_id = current_radio_list_page_id_2;
            value_1 = current_radio_station_count_2;
            ++station_index_2;
        }
        if ((uint32)collect_station_tracks(station, 1))
            value_2 = AT(uint64, station_track_table, 8);
        else
        LABEL_12:
            value_2 = 0;
        if ((uint32)get_station_name_hash(station)) {
            if (current_radio_list_page_id)
                LOW8(current_sorted_list_source_id) = value_2 == 0;
            else
                LOW8(current_sorted_list_source_id) = (uint32)get_station_kind_flags(station) >= 2;
        } else {
            LOW8(current_sorted_list_source_id) = 1;
        }
        goto LABEL_19;
    }
    if (arg_1 == 109 && station_index != radio_list_cache_id) {
        value_12 = *current_current_radio_station_index;
        station_2 = get_station_by_index(radio_station_list, station_index);
        collect_station_tracks_2 = collect_station_tracks(station_2, 200);
        current_station_track_table = station_track_table;
        collect_station_tracks_4 = collect_station_tracks_2;
        collect_station_tracks_3 = collect_station_tracks_2;
        value_4 = 1;
        value_5 = 16;
        while (value_4 < collect_station_tracks_3) {
            value_11 = value_5;
            value_6 = *(uint64 *)(current_station_track_table + 16 * value_4 + 8);
            value_10 = *(uint64 *)(current_station_track_table + 16 * value_4);
            while (value_5 && (int)compare_strings_63(*(uint64 *)(current_station_track_table + value_5 - 8) + 12LL, value_6 + 12) > 0) {
                pointer_1 = (uint128 *)(current_station_track_table + value_5 - 16);
                value_5 -= 16;
                pointer_1[1] = *pointer_1;
            }
            ++value_4;
            AT(uint64, current_station_track_table, value_5) = value_10;
            *(uint64 *)(current_station_track_table + value_5 + 8) = value_6;
            value_5 = value_11 + 16;
        }
        LOW8(current_sorted_list_source_id) = value_12;
        radio_list_cache_id = value_12;
        radio_track_count = collect_station_tracks_4;
    }
    return (char)current_sorted_list_source_id;
}

// Returns the fixed row layout table of a few pages.
void *get_fixed_page_layout(int arg_1, int *pointer_1) {
    int value_1, value_2;
    void *result;

    value_1 = 11;
    switch (arg_1) {
    case 200:
        result = &menu_pages_data_27e94b;
        goto LABEL_8;
    case 201:
        result = &menu_pages_data_27e950;
        value_2 = 3;
        goto LABEL_11;
    case 202:
        result = &menu_pages_data_27e953;
    LABEL_8:
        value_2 = 5;
        goto LABEL_11;
    case 203:
        result = &menu_pages_data_27e958;
        value_2 = 4;
    LABEL_11:
        value_1 = value_2;
        break;
    case 204:
        result = &menu_pages_data_27e95c;
        break;
    default:
        if (arg_1 == 105) {
            result = &menu_pages_data_27e940;
        } else {
            value_1 = 0;
            result = 0;
        }
        break;
    }
    *pointer_1 = value_1;
    return result;
}

// Builds and caches the list of usable items for one of two targets.
int64 build_available_item_list(int arg_1) {
    int64 value_1;
    int value_2, selected_theme_id;
    int64 value_3;
    char *text_1;

    value_1 = arg_1 != 0;
    value_2 = menu_pages_data_2f67b0[value_1];
    if (!value_2) {
        text_1 = (char *)&menu_pages_data_2f67c0 + 62 * value_1;
        *(uint16 *)text_1 = 5888;
        text_1[2] = 34;
        selected_theme_id = 1;
        value_2 = 3;
        while (selected_theme_id != 62) {
            if (!(uint32)is_theme_excluded(selected_theme_id)) {
                if ((uint32)is_theme_allowed(selected_theme_id, value_1)) {
                    value_3 = value_2++;
                    text_1[value_3] = selected_theme_id;
                }
            }
            ++selected_theme_id;
        }
        menu_pages_data_2f67b0[value_1] = value_2;
    }
    return (uint32)value_2;
}

// Gets a row and adjusts its flags for favorites and hotkeys.
int64 get_menu_row(char **pointer_1, int arg_1, int64 text, int64 text_2) {
    int value_1, value_2, value_3, value_5, value_7, value_13, value_14, value_15;
    bool value_4, value_6, active_theme_id, value_16;
    int64 result, current_animation_list_category, value_8, value_9, value_12;
    char value_10, value_11;
    uint32 *pointer_2;
    char **pointer_3;
    uint32 *pointer_4;
    int *pointer_5;

    value_1 = (int)pointer_1;
    if (!(uint32)get_page_row((uint32)pointer_1, arg_1, (char *)text, (char **)text_2))
        return 0;
    if (*(uint8 *)text <= 1u && !AT(uint32, text, 36)) {
        switch ((int)pointer_1) {
        case 12:
            if (arg_1 > 49)
                goto LABEL_82;
            current_animation_list_category = arg_1;
            pointer_2 = &menu_pages_data_281ac0;
            goto LABEL_72;
        case 13:
        case 15:
        case 16:
        case 18:
        case 19:
        case 20:
        case 21:
        case 24:
        case 27:
        case 28:
        case 29:
        case 30:
        LABEL_29:
            if (((uint32)pointer_1 & 0xFFFFFFFE) != 0x46)
                goto LABEL_32;
        LABEL_30:
            current_animation_list_category = (uint32)animation_list_category;
            if ((uint32)animation_list_category > 0xDuLL)
                goto LABEL_82;
            goto LABEL_34;
        case 14:
            if (arg_1 > 25)
                goto LABEL_82;
            current_animation_list_category = arg_1;
            pointer_2 = &menu_pages_data_281b90;
            goto LABEL_72;
        case 17:
            if (!arg_1) {
            LABEL_49:
                value_5 = 14630035;
                goto LABEL_83;
            }
            if (arg_1 == 1) {
                value_5 = -55437786;
                goto LABEL_83;
            }
            if (arg_1 > 27)
                goto LABEL_82;
            value_12 = arg_1;
            pointer_4 = &menu_pages_data_281c00;
        LABEL_79:
            value_5 = pointer_4[value_12 - 2];
            goto LABEL_83;
        case 22:
            value_6 = dress_target_mode != 0 && arg_1 >= 3;
            value_7 = arg_1 + value_6;
            if ((value_7 < 0) ^ __OFADD__(arg_1, value_6) | (value_7 == 0)) {
                value_5 = 1795287611;
                goto LABEL_83;
            }
            if ((uint32)value_7 <= 3) {
                value_5 = menu_pages_data_281cdc[value_7 - 1];
                goto LABEL_83;
            }
            if ((uint32)value_7 > 0xE)
                goto LABEL_82;
            value_5 = menu_pages_data_281cb0[value_7 - 4];
            goto LABEL_83;
        case 23:
        case 25:
        case 31:
            current_animation_list_category = (uint32)open_submenu_kind;
            goto LABEL_19;
        case 26:
            if (AT(uint8, text, 1) != 0xD6) {
                current_animation_list_category = 7;
            LABEL_68:
                pointer_2 = menu_pages_data_281cb0;
                goto LABEL_72;
            }
            current_animation_list_category = AT(uint32, text, 4);
        LABEL_19:
            if ((uint64)current_animation_list_category <= 0xA)
                goto LABEL_68;
        LABEL_82:
            value_5 = 0;
        LABEL_83:
            AT(uint32, text, 36) = value_5;
            break;
        default:
            switch ((int)pointer_1) {
            case '&':
                if (!arg_1) {
                    value_5 = -1573312848;
                    goto LABEL_83;
                }
                if (arg_1 == 1)
                    goto LABEL_49;
                if (arg_1 > 25)
                    goto LABEL_82;
                value_12 = arg_1;
                pointer_4 = &menu_pages_data_281950;
                goto LABEL_79;
            case '\'':
            case ')':
            case '*':
            case '-':
            case '.':
                goto LABEL_29;
            case '(':
                value_5 = -1573312848;
                if (AT(uint8, text, 1) != 43)
                    goto LABEL_83;
                current_animation_list_category = AT(int, text, 4);
                if (current_animation_list_category <= 7)
                    goto LABEL_52;
                goto LABEL_82;
            case '+':
            case ',':
                value_5 = 0;
                if ((uint32)vehicle_part_page_id >= 8)
                    goto LABEL_83;
                current_animation_list_category = vehicle_part_page_id;
            LABEL_52:
                pointer_2 = &menu_pages_data_245580;
                goto LABEL_72;
            case '/':
                if (arg_1 > 14)
                    goto LABEL_82;
                current_animation_list_category = arg_1;
                pointer_2 = &menu_pages_data_281c70;
                goto LABEL_72;
            default:
                if ((uint32)((uint32)pointer_1 - 70) < 2)
                    goto LABEL_24;
                switch ((uint32)pointer_1) {
                case 8:
                    value_5 = -1531761328;
                    goto LABEL_83;
                case 0x3F:
                LABEL_24:
                    if (AT(uint8, text, 2) == 53) {
                        value_5 = -644890820;
                        if (AT(uint32, text, 4) == 5)
                            goto LABEL_83;
                    }
                    if ((uint32)pointer_1 != 70)
                        goto LABEL_29;
                    if (*(uint8 *)text == 0 && (uint32)menu_page_subgroup < 9) {
                        current_animation_list_category = (uint32)menu_page_subgroup;
                        goto LABEL_71;
                    }
                    goto LABEL_30;
                case 0x4A:
                    if (arg_1 > 25)
                        goto LABEL_82;
                    current_animation_list_category = arg_1;
                    pointer_2 = &menu_pages_data_281c00;
                    goto LABEL_72;
                }
                if ((uint32)pointer_1 != 85)
                    goto LABEL_29;
                if (AT(uint8, text, 2) == 57) {
                    value_2 = AT(uint8, text, 4);
                    value_3 = -644890820;
                    if (value_2 == 6)
                        value_3 = -1996152331;
                    value_4 = value_2 == 2;
                    value_5 = -79475861;
                    if (!value_4)
                        value_5 = value_3;
                    goto LABEL_83;
                }
                break;
            }
        LABEL_32:
            if (AT(uint8, text, 1) == 70) {
                current_animation_list_category = AT(uint32, text, 4);
                if ((uint64)current_animation_list_category > 0xD) {
                    LOW32(current_animation_list_category) = current_animation_list_category - 0x100000;
                    if ((uint32)current_animation_list_category > 8)
                        goto LABEL_82;
                    current_animation_list_category = (uint32)current_animation_list_category;
                LABEL_71:
                    pointer_2 = &menu_pages_data_281cf0;
                } else {
                LABEL_34:
                    pointer_2 = &menu_pages_data_281d20;
                }
            LABEL_72:
                value_5 = pointer_2[current_animation_list_category];
            } else {
                if (!*(&pointer_2381d0 + 3 * (int)pointer_1))
                    goto LABEL_82;
                value_5 = 0;
                value_8 = 0;
                do {
                    if (value_8 == 88)
                        goto LABEL_83;
                    value_9 = 0;
                    pointer_3 = &(&menu_pages_pointer_23d3d0)[2 * value_8];
                    while (1) {
                        value_10 = (*pointer_3)[value_9];
                        value_11 = *(uint8 *)(AT(uint64, text, 8) + value_9);
                        if (!value_10 || value_10 != value_11)
                            break;
                        ++value_9;
                    }
                    ++value_8;
                } while (value_10 != value_11);
                value_5 = *((uint32 *)pointer_3 + 2);
            }
            goto LABEL_83;
        }
    }
    if ((uint32)(value_1 - 126) < 2 || value_1 == 50) {
        pointer_5 = *(int **)(text + 16);
        value_13 = 2;
        if (pointer_5 == (int *)&data_2ee658 || pointer_5 == (int *)&menu_pages_data_2ee65c) {
            value_14 = *pointer_5;
            if ((uint32)*pointer_5 >= 4)
                value_14 = 2;
            AT(uint32, text, 36) = menu_pages_data_242670[value_14];
        }
        if (value_1 == 50 && pointer_5 == &int_2caf90) {
            if ((uint32)int_2caf90 < 4)
                value_13 = int_2caf90;
            AT(uint32, text, 36) = menu_pages_data_241390[value_13];
        }
    }
    active_theme_id = (uint32)get_active_theme_id() != 52;
    result = 1;
    if (!active_theme_id && value_1 != 0 && *(uint8 *)text != 1) {
        if (*(&pointer_2381d0 + 3 * value_1) ||
            (value_15 = AT(uint32, text, 36), value_15 != -1968646633) && value_15 != 14630035 && value_1 ^ 0x1B | value_15 ^ 0xEC2090B1 &&
                (value_16 = (value_1 ^ 0xE9 | value_15 ^ 0x8B2C8EAF) == 0, value_1 != 210) && !value_16) {
            AT(uint32, text, 36) = 0;
        }
    }
    return result;
}

// ============================================================================
//  Counting Rows
// ============================================================================

// Returns the number of rows on a page including padding for note rows.
int64 get_page_row_count(uint32 arg_1) {
    uint32 page_options;
    int rows_per_page, current_visible_rows_per_page, rows_per_page_2;

    page_options = count_page_options(arg_1);
    rows_per_page = get_rows_per_page(arg_1);
    current_visible_rows_per_page = visible_rows_per_page;
    rows_per_page_2 = rows_per_page;
    if ((uint32)get_page_note_rows(arg_1, 0))
        page_options += ((page_options + rows_per_page_2 - current_visible_rows_per_page) &
                         ~((int)(page_options + rows_per_page_2 - current_visible_rows_per_page) >> 31)) +
                        1;
    return page_options;
}

// Returns how many options a page has.
int64 count_page_options(uint32 arg_1) {
    int emote_count, weather_table_byte_2, value_3, search_matches, value_4, fourth_list, value_5, value_6, value_7, grouped_row_layout,
        nth_filtered_slot, nth_filtered_slot_2, value_13, value_15;
    int value_16, value_17, nth_used_index, value_21, value, value_22, current_nearby_ped_count_2, current_catalog_list_mode, value_23,
        value_24, value_25, entry, entry_2, current_picked_vehicle_count;
    int value_28, value_30, value_32, used_hotkeys, theme_tab_index, current_menu_sub_tab_index;
    int64 result, i, value_9, current_selected_list_entry, value_10, value_11, value_12, current_selected_first_table_list,
        current_label_group_id, j, current_brand_group_sizes, current_selected_brand_group, value_27, value_29;
    int64 k, value_33, value_34;
    uint32 plugin_page_rows, current_nearby_ped_count, value_1, value_2, helper_setting_index, weather_table_byte, value_14, value_20,
        value_26, value_31, selected_theme_id;
    bool is_player_model_human_2, station_count;
    uint64 value_8, value_18;
    uint16 value_19;
    int *current_radio_station_count;
    uint16 *pointer_1;
    uint8 **pointer_2;
    char *text_1;
    int favourite_vehicle_index[24];

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_9 = 0;
    value_18 = 0;
    value_27 = 0;
    if (arg_1 == 131) {
        emote_count = get_emote_count();
        return (uint32)(emote_count == 0) + emote_count;
    }
    plugin_page_rows = count_plugin_page_rows(*(int64 *)&arg_1);
    if (plugin_page_rows)
        return plugin_page_rows;
    switch (arg_1) {
    case 0x78u:
        is_player_model_human_2 = (uint32)is_player_model_human() == 0;
        value_1 = 1;
        current_nearby_ped_count = 11;
        goto LABEL_13;
    case 0xB7u:
        return 9;
    case 0xD2u:
        emote_count = *(uint32 *)(get_active_text_view() + 9856);
        return (uint32)(emote_count == 0) + emote_count;
    }
    value_2 = 1;
    helper_setting_index = get_helper_setting_index(arg_1);
    weather_table_byte = get_weather_table_byte(shared_helper_state, helper_setting_index);
    if (helper_setting_index <= 0xD) {
        weather_table_byte_2 = 56;
        if (weather_table_byte < 0x38)
            weather_table_byte_2 = weather_table_byte;
        if (!weather_table_byte)
            weather_table_byte_2 = 1;
        value_3 = 3 * (arg_1 == 153);
        if (arg_1 == 147)
            value_3 = 1;
        current_nearby_ped_count = weather_table_byte_2 + value_3;
        if (current_nearby_ped_count)
            return current_nearby_ped_count;
    }
    plugin_page_rows = count_media_list_rows(arg_1);
    if (plugin_page_rows)
        return plugin_page_rows;
    plugin_page_rows = count_mission_page_rows(arg_1);
    if (plugin_page_rows)
        return plugin_page_rows;
    if (arg_1 == 113) {
    LABEL_33:
        search_matches = count_search_matches(value_2);
        current_nearby_ped_count = (search_matches == 0) + search_matches + 1;
        if ((search_matches == 0) + search_matches != -1)
            return current_nearby_ped_count;
        goto LABEL_42;
    }
    if (arg_1 == 176) {
        if (is_contracts_page_context())
            return 12;
    } else {
        switch (arg_1) {
        case 0x73u:
            emote_count = count_search_matches(3u);
            return (uint32)(emote_count == 0) + emote_count;
        case 0x7Du:
            current_nearby_ped_count = HIGH16(vehicle_list_range);
            break;
        case 0x81u:
            current_nearby_ped_count = *((uint16 *)&pointer_23be60 + 12 * open_model_list_id + 7);
            break;
        case 0x72u:
            value_2 = 2;
            goto LABEL_33;
        default:
            goto LABEL_42;
        }
        if (current_nearby_ped_count)
            return current_nearby_ped_count;
    }
LABEL_42:
    plugin_page_rows = count_special_page_rows(arg_1);
    if (plugin_page_rows)
        return plugin_page_rows;
    switch (arg_1) {
    case 0x79u:
        if (!(uint32)count_fourth_list())
            return 13;
        fourth_list = count_fourth_list();
        current_nearby_ped_count = fourth_list + 12;
        if (fourth_list != -12)
            return current_nearby_ped_count;
        goto LABEL_83;
    case 0x7Au:
        current_nearby_ped_count = 2;
        if (!int_2f66bc)
            return current_nearby_ped_count;
        value_4 = 1;
        for (i = 0; i != 24; ++i)
            value_4 -= (vehicle_class_has_entries[i] == 0) - 1;
        if (value_4 == 1)
            return current_nearby_ped_count;
        goto LABEL_62;
    case 0x7Bu:
        value_4 = vehicle_class_has_entries[open_vehicle_class];
    LABEL_62:
        current_nearby_ped_count = value_4;
        if (value_4)
            return current_nearby_ped_count;
        goto LABEL_63;
    case 0x96u:
        if (!nearby_ped_count)
            return 1;
        current_nearby_ped_count = nearby_ped_count;
    LABEL_82:
        if (current_nearby_ped_count)
            return current_nearby_ped_count;
        goto LABEL_83;
    }
    if (arg_1 != 161) {
    LABEL_63:
        if (arg_1 == 100) {
            if (weapon_editor_target_kind == 2)
                value_6 = 5;
            else
                value_6 = 4 * (weapon_editor_target_kind != 0);
            if (*(uint32 *)weapon_editor_data == 2)
                grouped_row_layout = build_grouped_row_layout(favourite_vehicle_index);
            else
                grouped_row_layout = 1;
            current_nearby_ped_count = value_6 + grouped_row_layout;
        } else {
            if (arg_1 != 101 && arg_1 != 107)
                goto LABEL_83;
            current_nearby_ped_count = 1;
            if (*(uint32 *)weapon_editor_data != 2)
                return current_nearby_ped_count;
            if (arg_1 != 101) {
                value_7 = -1;
                do
                    ++value_7;
                while ((int)get_nth_entry_of_type(value_7) >= 0);
                return (uint32)(value_7 == 0) + value_7;
            }
            value_5 = AT(uint32, weapon_mod_option_list, 4);
            if (!value_5 || *(uint32 *)weapon_mod_option_list != selected_list_owner_id)
                return current_nearby_ped_count;
            current_nearby_ped_count = AT(uint32, weapon_mod_option_list, 8) + value_5;
        }
        goto LABEL_82;
    }
    if (!guard_list_row_count)
        return 4;
    current_nearby_ped_count = guard_list_row_count + 3;
    if (guard_list_row_count != -3)
        return current_nearby_ped_count;
LABEL_83:
    build_sorted_list(arg_1);
    get_fixed_page_layout(arg_1, favourite_vehicle_index);
    switch (arg_1) {
    case 0xCCu:
        current_nearby_ped_count = favourite_vehicle_index[0] + get_custom_track_count();
        goto LABEL_91;
    case 0x6Cu:
        current_radio_station_count = &radio_station_count;
        goto LABEL_89;
    case 0x6Du:
        current_radio_station_count = &radio_track_count;
    LABEL_89:
        emote_count = *current_radio_station_count;
        return (uint32)(emote_count == 0) + emote_count;
    }
    current_nearby_ped_count = favourite_vehicle_index[0];
LABEL_91:
    if (current_nearby_ped_count)
        return current_nearby_ped_count;
    switch (arg_1) {
    case 0x85u:
        if (menu_image_hook_target) {
            value_13 = AT(uint32, menu_search_data, 1508);
            value_14 = value_13 + 1;
            if (!value_13)
                value_14 = 0;
            value_15 = AT(uint32, menu_search_data, 1504);
            value_16 = (JOIN64(value_14, AT(uint32, menu_search_data, 1516)) - 1) >> 32;
            value_17 = value_15 - value_13 + 1;
            if (value_15 <= value_13)
                value_17 = 0;
            current_nearby_ped_count = value_16 + value_17 + 2;
            if (current_nearby_ped_count)
                return current_nearby_ped_count;
        }
        goto LABEL_154;
    case 0x8Du:
        return 10;
    case 0x8Eu:
        current_nearby_ped_count = 5;
        if (!is_helper_station_list_ready())
            return current_nearby_ped_count;
        if (!AT(uint32, picture_loader_shared, 4112))
            return current_nearby_ped_count;
        current_nearby_ped_count = AT(uint32, picture_loader_shared, 4112) + 4;
        if (AT(uint32, picture_loader_shared, 4112) != -4)
            return current_nearby_ped_count;
        goto LABEL_154;
    case 0x94u:
        if (menu_image_hook_target) {
            value_10 = 0;
            emote_count = AT(uint32, menu_shared_list_data, 1504);
            value_11 = emote_count & (uint32) ~(emote_count >> 31);
            while (value_11 != value_10) {
                LOW32(value_12) = 1;
                if (value_10)
                    value_12 =
                        *(uint8 *)(menu_shared_list_data + 4 * value_10 + 1024) != *(uint8 *)(menu_shared_list_data + 4 * value_10 + 1020);
                emote_count += value_12;
                ++value_10;
            }
            return (uint32)(emote_count == 0) + emote_count;
        }
    LABEL_154:
        current_label_group_id = (int)arg_1;
        pointer_2 = &pointer_2381d0;
        return LOW32(pointer_2[3 * current_label_group_id + 1]);
    case 0xBCu:
        nth_filtered_slot = get_nth_filtered_slot(-1);
        nth_filtered_slot_2 = 0;
        if (nth_filtered_slot >= 2)
            nth_filtered_slot_2 = nth_filtered_slot;
        current_nearby_ped_count = ((((uint32)channel_filter_kind | 0x300000000uLL) - 1) >> 32) + nth_filtered_slot_2;
        if (current_nearby_ped_count)
            return current_nearby_ped_count;
        goto LABEL_154;
    case 0xC6u:
        return 7;
    case 0xC7u:
        current_selected_list_entry = selected_list_entry;
        if (selected_list_entry < 0LL) {
            emote_count = count_filtered_slots();
        } else {
            station_count = (uint32)get_station_count_1b5bcd() != 0 && (uint32)current_selected_list_entry < 0x40;
            emote_count = 0;
            if (station_count)
                emote_count = *((uint16 *)&television_shared_data + current_selected_list_entry + 15);
        }
        return (uint32)(emote_count == 0) + emote_count;
    }
    switch (arg_1) {
    case 9u:
        return data_23bfd0[12 * open_vehicle_list_id + 9];
    case 0xAu:
    case 0xBu:
    case 0xCu:
    case 0xEu:
    case 0x11u:
        goto LABEL_135;
    case 0xDu:
        current_selected_first_table_list = selected_first_table_list;
        pointer_1 = (uint16 *)&data_270d60;
        return pointer_1[6 * current_selected_first_table_list + 3];
    case 0xFu:
        current_selected_first_table_list = selected_second_table_list;
        pointer_1 = (uint16 *)&data_270fc0;
        return pointer_1[6 * current_selected_first_table_list + 3];
    case 0x10u:
        if (!*((uint32 *)get_picture_shared_block() + 2))
            return 1;
        return *((uint32 *)get_picture_shared_block() + 2);
    case 0x12u:
        return map_row_to_option_index(option_list_page_id, -1);
    default:
        switch (arg_1) {
        case 0u:
            if (menu_pages_int_2f6664)
                goto LABEL_154;
            return 18;
        case 0x1Bu:
            if ((uint32)find_active_toggle_entry(-1, favourite_vehicle_index, value_8))
                return (uint32)find_active_toggle_entry(-1, favourite_vehicle_index, value_18) + 4;
            return 5;
        case 0x4Fu:
            if ((uint32)count_two_list_entries())
                return (uint32)count_two_list_entries() + 2;
            return 3;
        case 0xC2u:
            return (uint32)(teleport_entry_count < (uint32)teleport_entry_total) + teleport_entry_count + 3;
        case 0xA8u:
            if (collectibles_data) {
                if (collectibles_category_index == 99) {
                    value_19 = AT(uint16, collectibles_data, 16);
                LABEL_187:
                    current_catalog_list_mode = value_19;
                    return (uint32)(current_catalog_list_mode + 1);
                }
                if (collectibles_category_index < AT(uint16, collectibles_data, 12)) {
                    value_19 = *(uint16 *)(collectibles_data + 20LL * collectibles_category_index + 46);
                    goto LABEL_187;
                }
            }
            value_19 = 0;
            goto LABEL_187;
        case 0x8Cu:
            current_nearby_ped_count = 9;
            if (collectibles_data)
                return (uint32)AT(uint16, collectibles_data, 12) + 8;
            return current_nearby_ped_count;
        }
    LABEL_135:
        if (arg_1 - 245 < 4) {
            if (arg_1 == 248) {
                if (*(int *)saved_list_header > 0)
                    return *(uint32 *)saved_list_header;
                return 1;
            }
        LABEL_172:
            value_20 = 5;
            if (arg_1 != 187)
                value_20 = arg_1 - 244;
            value_21 = 4;
            if (arg_1 != 186)
                value_21 = value_20;
            value = 0;
            value_22 = 0;
            if (arg_1 == 186) {
                value_22 = 0;
                for (j = 1960; j != 12072; j += 1264)
                    value_22 -= (AT(uint32, spawn_queue_state, j) == 0) - 1;
            }
            current_nearby_ped_count_2 = *((uint32 *)&menu_pages_pointer_23c840 + 4 * (uint32)(value_21 - 1) + 2) + value_22;
            if (spawn_file_state == value_21)
                value = (spawn_file_progress_count < (uint32)spawn_file_total_count) + spawn_file_progress_count;
            return (uint32)(value + current_nearby_ped_count_2);
        }
        switch (arg_1) {
        case 0x14u:
            emote_count = model_group_entry_count;
            return (uint32)(emote_count == 0) + emote_count;
        case 0x15u:
        case 0x18u:
        case 0x1Bu:
        case 0x1Cu:
        case 0x1Du:
        case 0x1Eu:
        case 0x20u:
        case 0x21u:
        case 0x22u:
            goto LABEL_193;
        case 0x16u:
            return 2 * (uint32)(dress_target_mode == 0) + 13;
        case 0x17u:
            if (*((uint32 *)&category_model_counts + (uint32)selected_item_category)) {
                value_23 = category_first_values[selected_item_category];
                value_24 = category_sorted_counts[selected_item_category];
                if (value_23)
                    current_catalog_list_mode = value_23 - ((value_24 == 0) - 1);
                else
                    current_catalog_list_mode = (value_24 == 0) + value_24;
            } else {
                current_catalog_list_mode = 1;
            }
            return (uint32)(current_catalog_list_mode + 1);
        case 0x19u:
            return (uint32)first_person_row_count;
        case 0x1Au:
            value_25 = dress_target_mode == 0;
            if (wardrobe_entry_count) {
                entry = get_entry_by_group(-1, -1);
                goto LABEL_208;
            }
            entry_2 = 1;
            return (uint32)(value_25 + entry_2);
        case 0x1Fu:
            current_brand_group_sizes = brand_group_sizes;
            current_selected_brand_group = selected_brand_group;
            return (uint16)((*(uint16 *)(current_brand_group_sizes + 2 * current_selected_brand_group) == 0) +
                            *(uint16 *)(current_brand_group_sizes + 2 * current_selected_brand_group));
        case 0x23u:
            current_label_group_id = label_group_id;
            pointer_2 = &pointer_23c930;
            return LOW32(pointer_2[3 * current_label_group_id + 1]);
        default:
            if (arg_1 - 186 < 2)
                goto LABEL_172;
            if (arg_1 - 230 < 2)
                goto LABEL_191;
            switch (arg_1) {
            case 0x44u:
                emote_count = category_sorted_counts[selected_item_category];
                return (uint32)(emote_count == 0) + emote_count;
            case 0x45u:
                if (catalog_list_mode) {
                    current_catalog_list_mode = catalog_list_mode;
                    return (uint32)(current_catalog_list_mode + 1);
                }
                return 2;
            case 0x80u:
                if (!(uint32)get_category_list_entry(-1))
                    return 1;
                return get_category_list_entry(-1);
            case 0x9Eu:
                value_26 = 1;
                if (outfit_changer_model_group == 1)
                    value_26 = 849;
                current_nearby_ped_count = 545;
                if (outfit_changer_model_group)
                    return value_26;
                return current_nearby_ped_count;
            case 0xD6u:
                if (!(uint32)get_unique_group_entry(-1, favourite_vehicle_index, value_8))
                    return 1;
                return get_unique_group_entry(-1, favourite_vehicle_index, value_27);
            case 0xE9u:
                if (!picked_vehicle_count)
                    return 10;
                current_picked_vehicle_count = picked_vehicle_count;
                return (uint32)(current_picked_vehicle_count + 9);
            case 0xF4u:
                if (!listed_saved_object_count)
                    return 10;
                current_picked_vehicle_count = listed_saved_object_count;
                return (uint32)(current_picked_vehicle_count + 9);
            case 0xFFu:
                current_brand_group_sizes = item_group_sizes;
                current_selected_brand_group = selected_item_group;
                return (uint16)((*(uint16 *)(current_brand_group_sizes + 2 * current_selected_brand_group) == 0) +
                                *(uint16 *)(current_brand_group_sizes + 2 * current_selected_brand_group));
            case 0xFBu:
            LABEL_191:
                value = get_value_for_special_id(arg_1);
                if (nearby_ped_count)
                    current_nearby_ped_count_2 = nearby_ped_count;
                else
                    current_nearby_ped_count_2 = 1;
                return (uint32)(value + current_nearby_ped_count_2);
            case 0xFAu:
                current_nearby_ped_count = 0;
                do
                    nth_used_index = get_nth_used_index(current_nearby_ped_count++);
                while (nth_used_index >= 0);
                return current_nearby_ped_count;
            }
        LABEL_193:
            if ((arg_1 & 0xFFFFFFFE) == 0x46) {
                if (arg_1 != 71) {
                    if (menu_page_subgroup >= 0)
                        return menu_subgroup_row_count + (uint32)(menu_page_subgroup == 5);
                    result = 1;
                    if (HIGH_INT32(long_2c9a88) >= 2)
                        return HIGH32(long_2c9a88);
                    return result;
                }
                if ((uint32)animation_play_state == 2) {
                    current_catalog_list_mode = 256;
                    if (DWORD1(selected_animation_state) < 0x100)
                        current_catalog_list_mode = DWORD1(selected_animation_state);
                    return (uint32)(current_catalog_list_mode + 1);
                }
                return 2;
            }
            switch (arg_1) {
            case '0':
                return get_category_item_1b5141(open_item_category, -1, value_8, value_9);
            case ')':
                if (livery_sticker_split_count)
                    return (uint32)livery_sticker_split_count;
                return 1;
            case '\'':
                value_25 = data_267d60[6 * selected_vehicle_category + 1];
                entry = get_category_member_position(selected_vehicle_category);
            LABEL_208:
                entry_2 = entry;
                return (uint32)(value_25 + entry_2);
            }
            current_nearby_ped_count = 12;
            switch (arg_1) {
            case '(':
            case '+':
                value_28 = 0;
                value_29 = 0;
                value_30 = 0;
                break;
            case ')':
            case '*':
            case '.':
            case '/':
            case '0':
            case '1':
            case '2':
            case '3':
            case '<':
                goto LABEL_154;
            case ',':
                value_32 = 0;
                for (k = 0; k != 11; ++k) {
                    value_33 = vehicle_part_group_counts[k] > 0;
                    value_32 += value_33;
                }
                return (uint32)(value_32 == 0) + value_32;
            case '-':
                return current_nearby_ped_count;
            case '4':
            case '5':
            case '6':
            case '7':
            case '8':
            case '9':
            case ':':
            case ';':
                goto LABEL_247;
            case '=':
                used_hotkeys = count_used_hotkeys();
                return used_hotkeys + (uint32)find_free_slot_of_six() + 8;
            default:
                if (arg_1 != 193 && arg_1 != 224)
                    goto LABEL_154;
            LABEL_247:
                switch (arg_1) {
                case '4':
                    return 13;
                case '5':
                    return 9;
                case '6':
                case '9':
                    return 37;
                case '7':
                    return (uint32)build_theme_page_layout(favourite_vehicle_index);
                case '8':
                    return 24;
                case ':':
                    return 5;
                case ';':
                    return 11;
                default:
                    if (arg_1 == 193) {
                        theme_tab_index = get_theme_tab_index();
                        if (theme_tab_index < 0)
                            return 7;
                        current_menu_sub_tab_index = menu_sub_tab_index;
                        if (theme_tab_index == 6)
                            return (uint32)build_available_item_list(menu_sub_tab_index);
                        current_nearby_ped_count = 0;
                        if ((uint32)theme_tab_index <= 5) {
                            current_nearby_ped_count = 0;
                            value_34 = 0;
                            text_1 = (char *)&menu_pages_data_27f570 + 16 * (uint32)theme_tab_index;
                            while (value_34 != 16) {
                                selected_theme_id = (uint8)text_1[value_34];
                                if (selected_theme_id == 62)
                                    break;
                                current_nearby_ped_count += is_theme_allowed(selected_theme_id, current_menu_sub_tab_index);
                                ++value_34;
                            }
                        }
                    } else {
                        if (arg_1 == 224)
                            return 8;
                        current_nearby_ped_count = 0;
                    }
                    break;
                }
                return current_nearby_ped_count;
            }
            while (value_29 < vehicle_part_order_count) {
                value_31 = data_271590[8 * vehicle_part_order[value_29] + 6];
                if (arg_1 == 43) {
                    if (vehicle_part_page_id != value_31)
                        goto LABEL_266;
                LABEL_265:
                    ++value_28;
                    value_30 |= 1 << value_31;
                    goto LABEL_266;
                }
                if (!_bittest(&value_30, value_31))
                    goto LABEL_265;
            LABEL_266:
                ++value_29;
            }
            if (arg_1 == 43) {
                if (vehicle_part_page_id == 2)
                    return (uint32)(value_28 + 7);
                if (vehicle_part_page_id == 7)
                    return (uint32)(value_28 + 3);
                if (vehicle_part_page_id == 0 && value_28 != 0)
                    return (uint32)(value_28 + 7);
            }
            value_1 = value_28 + 2;
            current_nearby_ped_count = (value_28 == 0) + value_28;
            is_player_model_human_2 = arg_1 == 40;
        LABEL_13:
            if (is_player_model_human_2)
                return value_1;
            return current_nearby_ped_count;
        }
    }
}

// Returns the number of visible rows for a page.
int64 get_rows_per_page(int arg_1) {
    if (arg_1 == text_panel_page_id && rich_text_rows_per_page > 0)
        return (uint32)rich_text_rows_per_page;
    else
        return (uint32)visible_rows_per_page;
}

// Returns a page's note lines, after checking the download notice was not altered.
int64 get_page_note_rows(int arg_1, int64 **pointer_1) {
    int64 result, value_1, value_3, i, value_10, value_12;
    int value_2, value_4, value_5, value_9, value_11;
    char value_6, value_7, value_8;
    int64 *pointer_2;
    uint8 *pointer_3;

    if (arg_1 == 243) {
        value_1 = (uint32)menu_pages_int_2cb8f8;
        value_2 = -2128831035;
        value_3 = 0;
        menu_pages_long_2f6860 = "This copy of Leonida was modified. Download Leonida from the official link.";
        menu_pages_long_2f6868 = "\n";
        while (menu_pages_int_2cb8f8 != value_3) {
            value_4 = *((uint8 *)&menu_pages_pointer_2cb8f0 + value_3 + 20);
            ++value_3;
            value_2 = 16777619 * (value_4 ^ value_2);
        }
        value_5 = menu_pages_int_2cb900;
        if (value_2 != menu_pages_int_2cb900) {
            pointer_3 = menu_pages_pointer_2cb8f0;
            value_6 = menu_pages_byte_2cb8fc;
            value_7 = menu_pages_byte_2cb8fd;
            for (i = 0; value_1 != i; ++i) {
                value_8 = value_6 ^ pointer_3[i];
                value_6 += value_7;
                *((uint8 *)&menu_pages_pointer_2cb8f0 + i + 20) = value_8;
            }
            value_9 = -2128831035;
            value_10 = 0;
            *((uint8 *)&menu_pages_pointer_2cb8f0 + value_1 + 20) = 0;
            while (value_1 != value_10) {
                value_11 = *((uint8 *)&menu_pages_pointer_2cb8f0 + value_10 + 20);
                ++value_10;
                value_9 = 16777619 * (value_11 ^ value_9);
            }
            if (value_9 != value_5)
                memset(&menu_pages_data_2cb904, 0, (uint32)(value_1 + 1));
        }
        pointer_2 = &menu_pages_long_2f6860;
        menu_pages_long_2f6870 = (int64)&menu_pages_data_2cb904;
        value_12 = 3;
    } else {
        if (arg_1 != 217 || int_2ebd60 != selected_mission_index + 1) {
            result = 0;
            pointer_2 = 0;
            goto LABEL_20;
        }
        pointer_2 = (int64 *)menu_pages_pointer_2cb8d0;
        menu_pages_long_2cb8e8 = long_2ebd68;
        value_12 = 4;
    }
    result = value_12;
LABEL_20:
    if (pointer_1)
        *pointer_1 = pointer_2;
    return result;
}

// Returns row counts for a range of dynamic pages.
int64 count_special_page_rows(int arg_1) {
    int64 result;
    int page_condition_flags;

    switch (arg_1) {
    case 'A':
        return pick_offset_after_49();
    case 'B':
    case 'C':
    case 'D':
    case 'E':
    case 'F':
    case 'G':
        return 0;
    case 'H':
        if ((uint32)current_menu_page == 2)
            return (uint32)extra_catalog_category_count;
        return 1;
    case 'I':
        result = 1;
        if ((uint32)current_menu_page == 2 && selected_catalog_category >= 0 && selected_catalog_category < extra_catalog_category_count)
            return *(uint32 *)(spooner_catalog_categories + 32LL * (uint32)selected_catalog_category + 4);
        return result;
    case 'J':
        return 26;
    case 'K':
        return map_row_to_option_index(edited_weapon_index, -1);
    case 'L':
        collect_spawned_history();
        return (uint32)(spawned_history_count == 0) + spawned_history_count;
    case 'M':
        page_condition_flags = get_page_condition_flags();
        return get_nth_allowed_item(page_condition_flags, -1);
    default:
        if (arg_1 == 95) {
            if (selected_spooner_list == 1) {
                result = 7;
                if (!selected_object_page_flag)
                    return 13;
            } else {
                return 7;
            }
        } else if (arg_1 == 98) {
            return (uint32)(option_page_row_base + 5);
        } else {
            return 0;
        }
        return result;
    }
}

// Adds the counts of two lists.
int64 count_two_list_entries() {
    int favorite_entries;

    favorite_entries = count_favorite_entries();
    return favorite_entries + (uint32)count_search_matches(0);
}

// Returns the count of list number 4.
int64 count_fourth_list(void) {
    return count_search_matches(4u);
}

// Says whether a page number is a normal page whose rows can be listed.
int64 does_page_have_static_rows(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = 1;
    if ((arg_1 == 191 || !*(&pointer_2381d0 + 3 * arg_1) && arg_1 - 52 >= 2 && arg_1 != 224) &&
        (arg_1 == 55 || arg_1 - 52 >= 8 && arg_1 != 224 && arg_1 != 193))
        return *((uint32 *)&pointer_2381d0 + 6 * arg_1 + 2) > 0;
    return result;
}

// ============================================================================
//  Item Cache
// ============================================================================

// Counts the valid stored favorite entries.
int64 count_favorite_entries(void) {
    return find_nth_favorite_slot(-1);
}

// Returns the slot of the nth valid favorite, or the count for -1.
int64 find_nth_favorite_slot(int arg_1) {
    int64 current_outfit_config_data, value_1;
    uint32 value_2;
    uint64 value_3;

    current_outfit_config_data = outfit_config_data;
    value_1 = 0;
    value_2 = 0;
    while (value_1 != 230) {
        value_3 = *(uint64 *)(current_outfit_config_data + 8 * value_1 + 512);
        if (!value_3)
            break;
        if (!(uint32)is_model_allowed(value_3)) {
            if (value_2 == arg_1)
                return (uint32)value_1;
            ++value_2;
        }
        ++value_1;
    }
    if (arg_1 >= 0)
        return (uint32)-1;
    return value_2;
}

// Returns the first item index of the page being filled.
int64 get_cache_page_offset(uint32 *pointer_1) {
    int64 result;

    result = 0;
    if (*pointer_1 == pointer_1[6])
        result = (uint32)(32 * pointer_1[4]);
    pointer_1[3] = result;
    return result;
}

// Counts the received items and marks the page as loaded.
int64 finish_cache_page(uint32 *pointer_1, uint32 arg_1) {
    int64 result;
    uint32 value_1, value_2;
    int i;

    result = *pointer_1;
    if ((uint32)result == pointer_1[6]) {
        result = pointer_1[5];
        value_1 = 0;
        for (i = 0; i < (int)result && arg_1 > value_1; ++i) {
            value_1 += 32;
            value_2 = i + pointer_1[4];
            pointer_1[(value_2 & 1) + 1] = value_2;
        }
    }
    return result;
}

// Chooses which 32-item page of a list to fetch next.
int64 request_cache_page(uint32 *pointer_1, uint32 arg_1, int arg_2, int *pointer_2) {
    uint32 value_1, value_3, value_6;
    int value_2, value_4, value_5, value_7, value_8;
    int64 result;

    value_1 = *pointer_1;
    value_2 = pointer_1[3];
    pointer_1[3] = -1;
    if (value_1 != arg_1) {
        *pointer_1 = arg_1;
        AT(uint64, pointer_1, 1) = -1;
        value_2 &= ~(value_2 >> 31);
    }
    if (value_2 < 0 || value_2 >= arg_2 || (int)get_cached_item_index(pointer_1, arg_1, value_2) >= 0)
        return 0;
    value_3 = (uint32)value_2 >> 5;
    value_4 = value_3 & 1;
    value_5 = pointer_1[!(value_3 & 1) + 1];
    if (value_5 < 0 || (value_6 = 1, value_5 != value_3 - 1) && value_5 != value_3 + 1) {
        AT(uint64, pointer_1, 1) = -1;
        value_3 &= 0x3FFFFFEu;
        value_6 = 2;
        value_4 = 0;
    }
    pointer_1[value_4 + 1] = -1;
    pointer_1[4] = value_3;
    value_7 = 32 * value_3;
    pointer_1[5] = value_6;
    result = 32 * value_6;
    pointer_1[6] = arg_1;
    value_8 = arg_2 - value_7;
    *pointer_2 = value_7;
    if (value_8 < (int)result)
        return (uint32)value_8;
    return result;
}

// Returns an item's position in the cache when its page is loaded.
int64 get_cached_item_index(uint32 *pointer_1, int arg_1, int arg_2) {
    int64 result;
    uint32 value_1;
    bool value_2;

    result = -1;
    if (arg_2 >= 0 && *pointer_1 == arg_1) {
        value_1 = arg_2 & 0x3F;
        value_2 = pointer_1[((arg_2 & 0x20) != 0) + 1] == (uint32)arg_2 >> 5;
        result = -1;
        if (value_2)
            return value_1;
    }
    return result;
}

// Returns the name for a hash, resolving and caching it. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 get_cached_item_name(uint8 *text, uint32 arg_1) {
    int64 value_1, vehicle_model_info, value_3, value_4, data_table_record;
    char value_2, value_9;
    uint32 part_definition, value_7;
    bool value_5;
    int value_6;
    uint64 value_8;
    uint32 *pointer_1;
    uint32 *name_cache_slot;
    uint8 *item_label_text;
    char *pattern_name;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    pointer_1 = 0;
    value_2 = 1;
    *text = 0;
    if (arg_1 && long_2f6db8) {
        name_cache_slot = (uint32 *)get_name_cache_slot(arg_1);
        if (name_cache_slot) {
            pointer_1 = name_cache_slot;
            if (*name_cache_slot == arg_1) {
                copy_utf8_string(text, (int64)(text + 44), (int64)(name_cache_slot + 1));
                return 1;
            }
            value_2 = 0;
        } else {
            pointer_1 = 0;
        }
    }
    if (open_menu_page_id >= 0 && (vehicle_model_info = find_vehicle_model_info(arg_1)) != 0)
        part_definition = find_part_definition(vehicle_model_info);
    else
        part_definition = 0;
    item_label_text = (uint8 *)get_item_label_text(part_definition, buffer_1);
    if (!item_label_text) {
        if (open_menu_page_id == 115) {
            item_label_text = 0;
            value_3 = 0;
            while (1) {
                value_4 = value_3 + 16;
                if (value_3 == 448)
                    break;
                value_5 = *(uint32 *)((char *)&menu_pages_data_23ebb0 + value_3) == arg_1;
                value_3 += 16;
                if (value_5) {
                    item_label_text = *(uint8 **)((char *)&menu_pages_data_23ebb0 + value_4 - 8);
                    break;
                }
            }
        } else {
            item_label_text = 0;
        }
    }
    value_6 = buffer_1[0];
    if (item_label_text != 0 || buffer_1[0] == 1) {
        if (item_label_text) {
            copy_text_escaping_markup(text, 81, item_label_text);
            goto LABEL_32;
        }
        goto LABEL_26;
    }
    if (open_menu_page_id >= 0) {
        data_table_record = get_data_table_record(9u, arg_1, buffer_1);
        if (data_table_record) {
            copy_label_text(text, data_table_record + 4);
            goto LABEL_32;
        }
        value_6 = buffer_1[0];
    LABEL_26:
        if (value_6 == 1) {
            append_string(text, "...");
            return (uint32)-1;
        }
    }
    value_7 = 0;
    if (open_menu_page_id < 0)
        return value_7;
    pattern_name = get_pattern_name(arg_1);
    if (!pattern_name)
        return value_7;
    append_string(text, pattern_name);
LABEL_32:
    value_7 = 1;
    if (!value_2 && !*(uint32 *)get_thread_text_buffer()) {
        value_8 = 0;
        *pointer_1 = 0;
        while (1) {
            value_9 = text[value_8];
            if (!value_9 || value_8 >= 0x2B)
                break;
            *((uint8 *)pointer_1 + value_8++ + 4) = value_9;
        }
        while ((int)value_8 > 0) {
            if (*((char *)pointer_1 + (uint32)value_8 + 3) > -65)
                goto LABEL_42;
            LOW32(value_8) = value_8 - 1;
        }
        LOW32(value_8) = 0;
    LABEL_42:
        *((uint8 *)pointer_1 + (uint32)value_8 + 4) = 0;
        *pointer_1 = arg_1;
    }
    return value_7;
}

// Returns the cache slot for a hash.
int64 get_name_cache_slot(int arg_1) {
    return long_2f6db8 + 48LL * ((uint32)(-1640531535 * arg_1) >> 23);
}

// Probably: removes one of six saved entries, shifts the rest and saves.
int64 remove_favourite_slot(int arg_1) {
    int64 i;

    for (i = arg_1; i <= 4; ++i) {
        favourite_slot_targets[i] = favourite_slot_targets[i + 1];
        favourite_slot_values[i] = favourite_slot_values[i + 1];
    }
    int_2f6854 = 0;
    int_2f6894 = 10;
    ++game_native_call_count;
    return play_ui_sound(4);
}

// Removes an entry from a 48 long list and optionally appends it again.
int64 update_recent_list(int arg_1, int arg_2, int arg_3) {
    int64 current_recent_item_list, result, i, value_1;

    current_recent_item_list = recent_item_list;
    result = AT(uint32, recent_item_list, 8);
    for (i = 0; ((uint32)result & ~(AT(int, recent_item_list, 8) >> 31)) != i; ++i) {
        if (*(uint32 *)(recent_item_list + 8 * i + 12) == arg_1) {
            value_1 = (int)result - 1LL;
            AT(uint32, recent_item_list, 8) = value_1;
            while (i < value_1) {
                *(uint64 *)(current_recent_item_list + 8 * i + 12) = *(uint64 *)(current_recent_item_list + 8 * i + 20);
                ++i;
            }
            result = (uint32)value_1;
            break;
        }
    }
    if (arg_3) {
        if ((uint32)result == 48) {
            update_recent_list(AT(uint32, current_recent_item_list, 12), 0, 0);
            LOW32(result) = AT(uint32, current_recent_item_list, 8);
        }
        result = (int)result;
        *(uint32 *)(current_recent_item_list + 8LL * (int)result + 12) = arg_1;
        *(uint32 *)(current_recent_item_list + 8LL * (int)result + 16) = arg_2;
        ++AT(uint32, current_recent_item_list, 8);
    }
    return result;
}

// ============================================================================
//  Item Names
// ============================================================================

// Returns the length of an entry's group prefix.
uint64 get_group_name_length(int arg_1, int64 favourite_vehicle_index, int64 arg_2) {
    uint64 result;
    int64 value_1;
    uint32 value_2;

    result = 0;
    value_1 = wardrobe_name_table + 96LL * arg_1;
    while (AT(uint8, value_1, result) && AT(uint8, value_1, result) != 58)
        ++result;
    if (result > 6) {
        value_2 = result - 6;
        if (!*(uint32 *)(wardrobe_group_data + 48LL * arg_1 + 40))
            return (uint32)result;
        return value_2;
    }
    return result;
}

// Appends an item's own or default name to a text.
int64 append_item_name(int64 text, uint32 arg_1, uint32 arg_2) {
    int64 data_table_record;
    char *data_status_text;
    int buffer_1[5];

    data_table_record = get_data_table_record(arg_1, arg_2, buffer_1);
    if (data_table_record)
        return copy_label_text(text, data_268180[10 * arg_1 + 6] + data_table_record);
    data_status_text = get_data_status_text(buffer_1[0]);
    return (int64)append_string((uint8 *)text, data_status_text);
}

// Copies a known name or queues the hash to be resolved.
int64 request_item_display_name(uint8 *text, int arg_1) {
    int64 current_item_name_cache, value_1, value_2, result, i;
    char value_3;
    int current_pending_name_request_count, current_pending_name_request_count_2, value_5, value_6;
    uint64 value_4;

    current_item_name_cache = item_name_cache;
    value_1 = 0;
    value_2 = item_name_cache + 4;
    result = 1;
    while (value_1 != 96) {
        if (*(uint32 *)(current_item_name_cache + (value_1 << 6)) == arg_1) {
            for (i = 0; i != 59; ++i) {
                value_3 = AT(uint8, value_2, i);
                if (!value_3)
                    break;
                text[i] = value_3;
            }
            text[i] = 0;
            if (*(uint32 *)(current_item_name_cache + (value_1 << 6)) == arg_1)
                return result;
        }
        ++value_1;
        value_2 += 64;
    }
    *text = 0;
    ++data_request_count;
    current_pending_name_request_count = pending_name_request_count;
    current_pending_name_request_count_2 = 32;
    if ((uint32)pending_name_request_count < 0x20)
        current_pending_name_request_count_2 = pending_name_request_count;
    value_4 = 0;
    value_5 = 4 * current_pending_name_request_count_2;
    while (value_5 != value_4) {
        value_6 = pending_name_requests[value_4 / 4];
        value_4 += 4LL;
        if (value_6 == arg_1)
            return 0;
    }
    result = 0;
    if ((uint32)pending_name_request_count <= 0x1F) {
        pending_name_requests[pending_name_request_count] = arg_1;
        pending_name_request_count = current_pending_name_request_count + 1;
    }
    return result;
}

// Appends the text before a slash, or Other.
int64 append_category_name(int64 text, int64 arg_1) {
    int64 value_1;
    uint8 *text_2;

    if (arg_1) {
        copy_text_escaping_markup(text, 47, (uint8 *)arg_1);
        value_1 = text - 1;
        while (*(uint8 *)++value_1 != 0)
            ;
        return value_1;
    } else {
        text_2 = translate_text("Other");
        return (int64)append_string((uint8 *)text, text_2);
    }
}

// Translates an entry name or title cases it.
int64 format_readable_name(int64 arg_1, int64 arg_2) {
    int64 result, value_1, i;
    char value_2, value_3;
    char *entry_name;

    entry_name = (char *)get_entry_name(arg_1);
    result = (int64)translate_text(entry_name);
    if ((char *)result == entry_name) {
        value_1 = 1;
        while (1) {
            value_2 = entry_name[value_1 - 1];
            if (!value_2)
                break;
            if (value_2 >= 0 && (uint8)(value_2 - 97) >= 0x1Au && (uint32)value_1++ != 48)
                continue;
            return (int64)entry_name;
        }
        for (i = 0; value_1-- != 0; ++i) {
            if (i) {
                value_3 = entry_name[i];
                if ((uint8)(value_3 - 65) <= 0x19u) {
                    value_3 |= 0x20u;
                    if (entry_name[(uint32)(i - 1)] == 32)
                        value_3 = entry_name[i];
                }
            } else {
                value_3 = *entry_name;
            }
            AT(uint8, arg_2, i) = value_3;
        }
        return arg_2;
    }
    return result;
}

// Returns the name of a dynamic list entry.
void *get_entry_name(int64 arg_1) {
    bool value_1;
    void *result;

    value_1 = (uint32)arg_1 < (uint32)get_emote_count();
    result = &data_265828;
    if (value_1)
        return (void *)(emote_table + ((int64)(int)arg_1 << 7) + 40);
    return result;
}

// ============================================================================
//  Finding Entries
// ============================================================================

// Probably: returns the record for the selected number from 1 to 30.
int64 get_selected_slot_record(void) {
    uint32 value_1;

    value_1 = selected_outfit_slot - 1;
    if ((uint32)(selected_outfit_slot - 1) > 0x1D || !*(uint16 *)(outfit_config_data + 16LL * value_1 + 26))
        return 0;
    int_2cb3b0 = selected_outfit_slot - 1;
    return outfit_config_data + 24LL * value_1 + 2352;
}

// Returns the nth entry of the category that matches the filter, or the count.
int64 get_category_list_entry(int arg_1) {
    uint32 value_1, value_2, value_3;
    int current_animation_category_choice;

    value_1 = 0;
    current_animation_category_choice = 0;
    value_2 = menu_pages_data_27e970[open_costume_category];
    value_3 = menu_pages_data_27e970[open_costume_category + 1];
    if (dress_target_mode)
        current_animation_category_choice = animation_category_choice;
    while (value_2 < value_3) {
        if (!current_animation_category_choice || (uint32)get_entry_category(value_2) == current_animation_category_choice) {
            if (value_1 == arg_1)
                return value_2;
            ++value_1;
        }
        ++value_2;
    }
    if (arg_1 >= 0)
        return (uint32)-1;
    return value_1;
}

// Returns the nth list entry belonging to a group, or the count.
int64 get_entry_by_group(int arg_1, int arg_2) {
    int64 value_1, result;
    int value_2;
    uint32 *pointer_1;

    value_1 = 0;
    result = 0;
    pointer_1 = (uint32 *)(wardrobe_group_data + 44);
    while (value_1 < wardrobe_entry_count) {
        value_2 = *(pointer_1 - 2);
        if (arg_1 < 0) {
            if (value_2)
                goto LABEL_10;
        } else if (!value_2 || *pointer_1 != arg_1) {
            goto LABEL_10;
        }
        if ((uint32)result == arg_2)
            return (uint32)value_1;
        result = (uint32)(result + 1);
    LABEL_10:
        ++value_1;
        pointer_1 += 12;
    }
    if (arg_2 >= 0)
        return 0xFFFFFFFFLL;
    return result;
}

// Returns the nth entry whose name prefix differs from the previous one.
int64 get_unique_group_entry(int arg_1, int64 favourite_vehicle_index, int64 arg_2) {
    int current_first_person_group_id, value_1, group_name_length, value_4, value_5, value_6, current_first_person_group_id_2, value_8;
    int64 value_2, current_wardrobe_name_table_2;
    uint32 value_3, value_7;
    uint64 *current_wardrobe_name_table;
    uint32 *pointer_1;

    current_first_person_group_id = first_person_group_id;
    current_wardrobe_name_table = (uint64 *)wardrobe_name_table;
    pointer_1 = (uint32 *)(wardrobe_group_data + 44);
    value_1 = -1;
    value_2 = 0;
    value_3 = 0;
    current_wardrobe_name_table_2 = wardrobe_name_table;
    value_8 = arg_1;
    current_first_person_group_id_2 = first_person_group_id;
    while (value_2 < wardrobe_entry_count) {
        if (*(pointer_1 - 2) && *pointer_1 == current_first_person_group_id) {
            group_name_length = get_group_name_length(value_2, favourite_vehicle_index, arg_2);
            if (value_1 >= 0 &&
                (value_7 = value_3, value_4 = group_name_length, value_5 = get_group_name_length(value_1, favourite_vehicle_index, arg_2),
                 value_6 = value_4, value_3 = value_7, value_6 == value_5) &&
                (favourite_vehicle_index = current_wardrobe_name_table_2 + 96LL * (uint32)value_1,
                 !(uint32)memcmp(current_wardrobe_name_table, (uint64 *)favourite_vehicle_index, value_6))) {
                arg_1 = value_8;
            } else {
                arg_1 = value_8;
                if (value_3 == value_8)
                    return (uint32)(-2 - value_2);
                ++value_3;
            }
            current_first_person_group_id = current_first_person_group_id_2;
            if (value_3 == arg_1)
                return (uint32)value_2;
            ++value_3;
            value_1 = value_2;
        }
        ++value_2;
        pointer_1 += 12;
        current_wardrobe_name_table += 12;
    }
    if (arg_1 >= 0)
        return (uint32)-1;
    return value_3;
}

// Returns and caches the position of an item within its category.
int64 get_category_member_position(uint32 arg_1) {
    int64 result;
    uint8 value_1;
    int value_2, value_3;

    result = 0;
    if (arg_1 <= 0x17) {
        value_1 = menu_pages_data_2f6770[arg_1];
        if (!value_1) {
            value_2 = 0;
            value_1 = 1;
            while (1) {
                value_3 = 14;
                switch (value_2) {
                case 8:
                    goto LABEL_9;
                case 9:
                    value_3 = 13;
                    goto LABEL_9;
                case 14:
                    value_3 = 17;
                    goto LABEL_9;
                case 15:
                    value_3 = 19;
                    goto LABEL_9;
                case 16:
                    menu_pages_data_2f6770[arg_1] = value_1;
                    return (uint32)value_1 - 1;
                default:
                    value_3 = 16;
                LABEL_9:
                    ++value_2;
                    value_1 += value_3 == arg_1;
                    break;
                }
            }
        }
        return (uint32)value_1 - 1;
    }
    return result;
}

// Returns the nth item id of a category.
int64 get_category_item_1b5141(int arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_2;
    uint32 *pointer_1;

    if (arg_1 >= 14) {
        value_2 = 0;
        pointer_1 = &menu_pages_data_26f934;
        result = 0;
        while (value_2 != 111) {
            if (!*pointer_1) {
                if ((uint32)result == arg_2)
                    return (uint32)value_2;
                result = (uint32)(result + 1);
            }
            ++value_2;
            pointer_1 += 7;
        }
        if (arg_2 >= 0)
            return 0xFFFFFFFFLL;
    } else {
        value_1 = 12LL * arg_1;
        result = *(uint16 *)((char *)&data_2729b0 + value_1 + 2);
        if (arg_2 >= 0) {
            if (arg_2 >= (uint32)result)
                return -1;
            else
                return (uint32) * (uint16 *)((char *)&data_2729b0 + value_1) + arg_2;
        }
    }
    return result;
}

// Returns the nth list item allowed by a bit mask, or the count.
int64 get_nth_allowed_item(int page_condition_flags, int arg_1) {
    uint32 value_1, value_2, value_3;
    uint64 i;
    int64 result;

    value_1 = ~page_condition_flags;
    value_2 = 0;
    for (i = 0;; ++i) {
        if (i == 40) {
            value_3 = value_2;
            goto LABEL_9;
        }
        if (((uint8)value_1 & menu_pages_data_27e8f0[2 * i + 1]) == 0)
            break;
    LABEL_6:;
    }
    value_3 = value_2 + 1;
    if (value_2 != arg_1) {
        ++value_2;
        goto LABEL_6;
    }
    value_1 = menu_pages_data_27e8f0[2 * i];
LABEL_9:
    result = -1;
    if (arg_1 < 0)
        result = value_3;
    if (i < 0x28)
        return value_1;
    return result;
}

// Builds a bit mask of conditions that decide which rows show.
int64 get_page_condition_flags(void) {
    int current_selected_spooner_list, current_is_spooner_mode_on, is_tracked_slot_used_2, value_1, value_2;

    current_selected_spooner_list = selected_spooner_list;
    current_is_spooner_mode_on = is_spooner_mode_on;
    is_tracked_slot_used_2 = is_tracked_slot_used(selected_spooner_list, selected_spooner_index);
    value_1 = 0;
    value_2 = 0;
    if (current_selected_spooner_list == 2) {
        value_2 = 8 * (has_selection_extra_rows != 0);
        value_1 = 2;
    }
    return ((current_is_spooner_mode_on != 0) + 4 * is_tracked_slot_used_2) | value_2 | (uint32)value_1;
}

// Returns the index of the nth entry with the selected type.
int64 get_nth_entry_of_type(int arg_1) {
    int64 value_1, result;
    uint8 *pointer_1;

    value_1 = 0;
    pointer_1 = (uint8 *)(weapon_editor_data + 82);
    result = -1;
    while ((AT(uint32, weapon_editor_data, 48) & ~(AT(int, weapon_editor_data, 48) >> 31)) != value_1) {
        if (open_entry_type == *pointer_1 && arg_1-- == 0)
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 32;
    }
    return result;
}

// Returns the category of a list entry.
int64 get_entry_category(uint32 arg_1) {
    if (arg_1 > 0x96F)
        return 0;
    else
        return get_catalog_gender_code(arg_1 + 2492);
}

// Returns the entry at an index of the current catalog section. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
uint64 *get_catalog_entry(int arg_1, uint64 *pointer_1) {
    int64 value_1;
    int value_2;
    uint64 *result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 < 0)
        return 0;
    value_2 = HIGH32(value_1);
    if (arg_1 >= (uint32)data_23bfd0[12 * open_vehicle_list_id + 9])
        return 0;
    result = (uint64 *)get_data_table_record(6u, (uint32)data_23bfd0[12 * open_vehicle_list_id + 8] + arg_1, &value_2);
    if (!result)
        return 0;
    *pointer_1 = *result;
    return result;
}

// Checks whether any item of a group exists in the game.
int64 has_available_group_item(uint32 arg_1) {
    int64 current_item_group_sizes, current_model_entry_table, current_item_group_start_offsets, i;

    current_item_group_sizes = item_group_sizes;
    current_model_entry_table = model_entry_table;
    current_item_group_start_offsets = item_group_start_offsets;
    for (i = 0; (uint32)i < *(uint16 *)(current_item_group_sizes + 2LL * arg_1); ++i) {
        if (is_model_available(
                *(uint32 *)(current_model_entry_table + 8 * (i + *(uint16 *)(current_item_group_start_offsets + 2LL * arg_1)))))
            return 1;
    }
    return 0;
}

// Tests flag bit 1 of a dynamic list entry.
int64 has_entry_flag(int64 arg_1) {
    uint32 emote_count;
    int64 result;

    emote_count = get_emote_count();
    result = 0;
    if ((uint32)arg_1 < emote_count)
        return (*(uint32 *)(emote_table + ((int64)(int)arg_1 << 7) + 88) >> 1) & 1;
    return result;
}

// Returns the nth usable item of a group.
int64 get_group_item_id(uint32 theme_tab_index, int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2, value_3;
    int64 value_4;
    char *text_1;

    value_1 = -1;
    if (theme_tab_index < 7 && (int)arg_1 >= 0) {
        value_2 = arg_2;
        value_3 = arg_1;
        if (theme_tab_index == 6) {
            if ((int)arg_1 < (int)build_available_item_list(arg_2)) {
                value_1 = 0;
                if ((uint32)arg_1 < (uint32)build_available_item_list(value_2))
                    return menu_pages_data_2f67c0[62 * (value_2 != 0) + (uint32)arg_1];
            }
        } else {
            value_4 = 0;
            text_1 = (char *)&menu_pages_data_27f570 + 16 * theme_tab_index;
            while (value_4 != 16) {
                value_1 = (uint8)text_1[value_4];
                if (value_1 == 62)
                    break;
                if ((uint32)is_theme_allowed((uint8)text_1[value_4], value_2)) {
                    if (value_3-- == 0)
                        return value_1;
                }
                ++value_4;
            }
            return (uint32)-1;
        }
    }
    return value_1;
}

// Says whether a page number is one of a small set from 36 to 42.
int64 is_special_page_number(int selected_theme_id) {
    return ((uint32)(selected_theme_id - 36) < 7) & (0x47u >> (selected_theme_id - 36)) | (selected_theme_id == 40);
}

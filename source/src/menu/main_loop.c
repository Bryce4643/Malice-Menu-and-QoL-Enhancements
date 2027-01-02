// ============================================================================
//  Main Loop
//  The menu's start and the hooks that run it every frame.
//
//  In this file:
//    Start And Hooks                              5
//    Running Once                                 3
// ============================================================================

#include "functions.h"

// ============================================================================
//  Start And Hooks
// ============================================================================

// The main loop of the menu: runs with every picture, from the start checks over all options to the drawing.
// run_menu_each_frame could not be turned into C (272863 bytes). The ELF has it from exact/menu/main_loop.s.

extern _UNKNOWN arg_2;

// Per-frame interface hook that draws the menu and notices lost input.
char hook_flash_frame_draw(int64 arg_1) {
    int64 current_loader_arguments, value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    bool value_8;
    char value_9;
    uint8 *text;

    main_loop_long_2cebd0();
    current_loader_arguments = loader_arguments;
    if (loader_arguments) {
        LOW8(value_1) = AT(uint64, loader_arguments, 248) == 0 || AT(uint64, loader_arguments, 248) != arg_1;
        if (!(uint8)value_1)
            LOW8(value_1) = (uint8)run_queued_game_thread_call(loader_arguments);
        if (menu_image_hook_target) {
            if (AT(uint64, current_loader_arguments, 256) == 0 || AT(uint64, current_loader_arguments, 256) != arg_1) {
                value_2 = AT(uint64, arg_1, 192);
                if ((uint32)is_valid_pointer(value_2))
                    value_3 = AT(uint64, value_2, 72);
                else
                    value_3 = 0;
                LOW32(value_1) = is_valid_pointer(value_3);
                if ((uint32)value_1) {
                    value_1 = AT(uint64, value_3, 104);
                    if ((uint64)(value_1 - 0x800000000000LL) >= 0xFFFF800000010000LL) {
                        value_5 = 0;
                        value_6 = AT(uint64, value_3, 104);
                    LABEL_27:
                        if (value_5 != 112 && AT(uint8, value_1, value_5)) {
                            value_7 = 0;
                            while (value_7 != 9) {
                                value_8 = AT(uint8, value_6, value_7) == (uint8)(&arg_2)[value_7];
                                ++value_7;
                                if (!value_8) {
                                    ++value_5;
                                    ++value_6;
                                    goto LABEL_27;
                                }
                            }
                            LOW8(value_1) = draw_phone_browser_overlay(arg_1);
                        }
                    }
                }
            } else {
                main_loop_long_2ce9b0 = (int64)&value_9;
                ++main_loop_int_2cebd8;
                main_loop_int_2cebdc = menu_frame_counter;
                if (menu_frame_counter == main_loop_int_2cebe0) {
                    if (++main_loop_int_2cebe4 == 360 && (main_loop_byte_2cebe8 & 1) == 0) {
                        main_loop_byte_2cebe8 = 1;
                        log_bad_pointer_guard(0xCu, *(uint64 *)(AT(uint64, loader_arguments, 16) + 171878272LL), hook_pad_read_main_tick);
                        text = translate_text("~BLIP_EMOJI_FIRE~ Leonida: menu input lost - another tool took the controller hook. Restart "
                                              "the game to use the menu.");
                        set_game_text_translated(text);
                    }
                } else {
                    main_loop_int_2cebe4 = 0;
                    main_loop_int_2cebe0 = menu_frame_counter;
                }
                ((void (*)())draw_menu_with_flash)(arg_1);
                flush_cached_draw_calls();
                value_4 = 0;
                value_1 = 32LL * (draw_cache_entry_count & (uint32) ~(draw_cache_entry_count >> 31));
                while (value_1 != value_4) {
                    if (draw_cache_entries[value_4 + 28] && (draw_cache_entries[value_4 + 29] || draw_cache_entries[value_4 + 30]))
                        *(uint64 *)&draw_cache_entries[value_4 + 8] = *(uint64 *)&draw_cache_entries[value_4 + 16];
                    draw_cache_entries[value_4 + 28] = 0;
                    value_4 += 32;
                }
                is_draw_cache_enabled = 0;
            }
        }
    } else {
        LOW8(value_1) = menu_image_hook_target;
    }
    return value_1;
}

extern Vec256 ymmword_30B990;
extern Vec256 ymmword_30B970;
extern Vec256 ymmword_30B9B0;
extern Vec256 ymmword_30B9D0;
extern Vec256 ymmword_2D80E8;

// Main hook on the controller read that runs setup and every feature each frame.
int64 hook_pad_read_main_tick(int arg_1, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_33,
        vector_34, vector_35;
    Vec128 vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43, vector_44;
    int value_2, current_menu_frame_counter, value_6, current_menu_frame_counter_2, value_8, value_9, value_10,
        collect_new_button_presses_2, collect_new_button_presses_3, value_11, value_12, value_16, current_menu_frame_counter_3, value_18;
    int current_data_shared_sequence, value_20, value_21, current_data_load_status, value_26, value_28, nn, value_31, i2, value_35,
        value_36, value_38, current_has_data_argument_error, value_42;
    int value_43, value_45, value_46, value_47, current_custom_station_id, current_third_custom_station_id, station_index, station_index_2,
        station_index_3, value_50, station_index_4, value_53, value_54, value_56;
    int value_60, value_62, value_65, value_68, is_valid, value_69, value_70, value_71, current_menu_delay_setting, value_82, value_83,
        value_87, value_88, value_89;
    int value_90, value_94, value_95, value_96, current_pressed_pad_buttons, value_100, value_103, value_104, value_105, value_106,
        value_107, value_108, value_109, value_110;
    int value_111, value_119, value_120, value_121, value_122, current_game_blocking_state_flags, value_123, free_game_memory_mb, value_124,
        value_127, value_131, value_132, value_134, value_135;
    int value_137, value_138, value_139, value_141, value_148, value_152, value_154, is_display_option_on_2, byte, byte_2, byte_3,
        is_display_feature_allowed_2, is_display_feature_allowed_3, is_display_feature_allowed_4;
    int value_162, value_163, value_167, value_171, value_174, value_184, value_185, clamp_window_after_margin_2, value_188, value_189,
        value_190, value_191, current_menu_shoulder_button_bits, value_192;
    int value_193, value_194, value_195, helper_setting_index, theme_picture_id, is_theme_video_wanted_2, value_196, value_197,
        current_theme_picture_requested_index, group_item_id, theme_picture_id_2, selected_theme_id, value_211, value_212;
    int value_213, value_214, value_216, value_218, value_221, value_223, value_231, value_233, value_234, value_236, value_237, value_238,
        value_240, value_241;
    int value_242, i20, value_245, value_249, value_250, value_254, used_hotkeys, value_257, value_258, value_262, value_263, value_264,
        free_slot, value_266;
    int value_268, value_270, value_276, value_280, collect_item_part_keys_2, value_284, value_287, is_menu_input_blocked_2, value_289,
        value_294, is_menu_input_blocked_3, value_300, current_menu_input_block_value, value_301;
    int value_305, value_306, value_308, value_310, value_311, value_312, emote_count, value_317, current_pad_held_high_bit, value_318,
        value_321, value_322, value_324, value_328;
    int current_is_game_input_blocked, current_is_menu_open, value_332, value_333, configured_button_code, value_334, value_335, value_336,
        value_337, value_339, value_340, value_341, value_345, value_351;
    int value_353, value_354, value_355, value_357, value_358, value_359, value_360, value_361, current_is_portal_view_blocking, value_363,
        value_366, current_pressed_pad_buttons_2, current_is_drone_hud_alternate, current_is_game_input_blocked_2;
    int value_370, value_371, value_372, value_373, value_374, merge_analog_override_2, merge_analog_override_3, merge_analog_override_4,
        merge_analog_override_5, current_is_game_input_blocked_3, value_381, value_383, value_384, current_pad_hook_handle_value;
    int value_386, value_387, value_388, value_389, value_392, value_393, value_394, value_395, value_396, value_397, value_398, value_399,
        value_400, value_401;
    int current_emote_wheel_rotation, value_402, value_403, value_404, value_408, value_409, value_410, value_417, value_418, value_419,
        value_420, value_421, value_428, value_442;
    int value_443, tv_takeover, tv_takeover_2, value_450, value_451, current_is_menu_open_2, value_452, value_454,
        current_spooner_activity_flags, value_456, value_458, value_466, value_475, current_menu_scroll_top_index;
    int value_476, value_477, value_478, current_menu_page_number_2, value_480, current_theme_picture_requested_index_2, value_486,
        current_is_emote_wheel_open, value_491, value_492, value_494, value_498, current_catalog_list_mode, current_menu_page_number_3;
    int value_500, value_502, value_504, value_509, value_510, value_511, value_514, value_516, value_519, value_520, value_524,
        page_row_count_2, visible_row_height_count, value_530;
    int value_534, value_536, current_selected_menu_row, current_is_game_input_blocked_4, current_is_game_input_blocked_5, value_548,
        configured_button_code_2, value_549, current_is_menu_open_3, value_553;
    uint32 value_3, value_23, value_24, current_data_table_last_status, value_32, value_49, value_52, value_61, value_91, value_92,
        value_114, value_125, value_126, value_136;
    uint32 value_143, value_147, value_160, value_161, value_165, value_175, value_179, value_182, value_183, value_187, value_200,
        value_204, value_205, theme_tab_index;
    uint32 value_206, value_209, value_215, value_243, value_248, value_256, value_265, value_272, current_menu_page_number,
        shifted_accent_color, value_274, value_275, value_277, value_278;
    uint32 value_290, value_304, clamp_window_after_margin_3, value_309, value_331, value_338, value_346, value_356, value_422, value_423,
        value_424, value_425, value_426, value_453;
    uint32 value_462, value_467, value_470, value_471, value_482, value_489, value_490, value_493, value_507, value_512, value_515,
        value_525, value_527, value_529;
    uint32 value_531, value_537, value_539, value_545, value_552;
    char value_4, value_37, value_39, value_64, is_audio_voice_marked_2, value_80, value_86, value_99, value_112, value_146, value_169,
        value_170, value_201, value_203;
    char value_210, value_225, value_226, value_228, value_230, value_232, value_329, value_344, value_362, value_378,
        current_is_tv_takeover_active, value_390, value_405, value_457;
    char value_473, value_503, value_542;
    bool value_5, value_29, value_44, value_51, value_55, value_79, value_81, is_station_list_ready_2, value_102, value_181, value_199,
        value_202, value_217, value_219;
    bool value_220, is_game_state_four_2, value_281, value_285, value_313, value_348, value_349, value_350, value_377, value_463, value_469,
        value_487, value_499, value_523;
    bool value_528, value_540, value_546;
    int64 i, j, value_13, k, value_14, value_15, n, ii, data_shared_block, data_shared_block_2, value_19, value_22,
        current_data_cache_next_slot, jj;
    int64 value_25, kk, mm, current_data_table_memory, value_30, value_33, i3, i1, i29, current_data_request_buffer, i30, value_40,
        value_41, radio_station_list;
    int64 station_2, value_48, station_3, station_4, station_5, station_6, station_7, i4, i5, game_global_pointer, value_57, value_58,
        value_59, game_global_pointer_2;
    int64 i6, game_system_object, value_84, game_global_pointer_3, value_85, i8, i9, old_loader_block, value_93, i7, value_97, value_98,
        i25, current_menu_shared_list_data;
    int64 value_113, value_115, value_116, value_117, value_118, value_128, value_129, value_130, value_133, value_140, value_142,
        value_144, value_145, value_149;
    int64 value_150, value_151, i24, value_153, game_global_pointer_4, value_155, value_156, value_157, value_158, game_global_pointer_5,
        game_global_pointer_6, vehicle_pool_entry, value_168, i10;
    int64 i12, value_172, game_global_pointer_7, game_global_pointer_8, value_176, value_177, value_178, value_180, game_global_pointer_9,
        value_186, game_global_pointer_11, game_global_pointer_12, value_198, value_207;
    int64 value_208, i17, current_picture_loader_shared, value_222, value_224, i18, value_229, i19, value_239, value_244, value_246, i21,
        value_251, value_252;
    int64 value_255, value_260, value_267, value_269, value_273, page_row_count, value_279, highlighted_preview_item,
        highlighted_preview_item_2, value_282, value_283, game_global_pointer_14, value_288, hashed_record_entry;
    int64 value_291, hashed_record_entry_2, value_296, value_297, value_298, valid_heap_pointer, value_299, game_global_pointer_15,
        value_302, value_303, valid_heap_pointer_2, valid_heap_pointer_3, value_307, valid_heap_pointer_4;
    int64 i15, i16, value_319, value_325, value_326, value_342, value_343, value_352, i22, value_364, value_365, value_368, m, value_375;
    int64 value_376, value_379, i23, value_407, screen_texture_buffer, screen_texture_buffer_2, value_411, value_412, value_413, value_414,
        value_415, value_416, i26, value_427;
    int64 value_429, value_430, value_431, value_432, value_433, value_434, value_435, value_436, value_438, value_440, value_441,
        value_444, current_hook_pad_read_main_tick_2, value_445;
    int64 value_446, i28, value_449, value_455, game_global_pointer_16, current_hotkey_toggle_value, value_459, value_460, value_461,
        value_464, value_465, value_468, value_472, value_474;
    int64 value_479, value_484, value_485, value_488, value_496, value_501, value_505, value_517, value_518, value_521,
        current_position_record_list, value_522, value_526, current_television_shared_data_2;
    int64 value_533, value_535, value_538, value_541, value_544, value_550, value_551, value_554, value_555, value_556, value_557,
        value_558, value_559, value_560;
    int64 value_561, value_562, value_563;
    uint8 value_7, value_17, value_63, value_173, value_227, value_369, merge_analog_override_6, current_tv_current_buffer_index, value_448;
    int value_27, value_101, is_recent_activity_flag_set_2, is_hotkey_match_2, value_382, value_385, is_game_state_four_3,
        is_game_state_four_4;
    uint64 value_34, value_159, value_164, value_166, game_global_pointer_13, value_235, value_247, button_hint_text, value_253, value_259,
        value_261, value_271, hash_key_list_2, value_286;
    uint64 i14, value_292, value_295, value_314, value_315, value_316, value_320, value_323, value_327, value_391, i27, value_437,
        value_439, value_447;
    uint64 current_menu_panel_width_5, names_to_icons, value_495, value_506, value_513, value_547;
    int16 value_66, value_367, value_508, value_543;
    int64 value_67, current_menu_audio_mixer_callback, value_293;
    int32 value_72, value_73, value_74, value_75, value_380, value_481, value_483, value_497;
    uint32 value_76, value_77, value_78, value_330;
    float distance_squared, amount_1, amount_2, amount_3, amount_4, amount_14, amount_15, amount_16, amount_17, amount_18,
        normalize_trigger_axis_2, amount_19, amount_22, amount_23;
    float smooth_value_double_2, amount_24, amount_25, amount_26, amount_27, amount_28, amount_29, amount_32, dot_product_3d_2, amount_34,
        amount_35, amount_36, amount_38, amount_39;
    float amount_44, normalize_trigger_axis_3, normalize_trigger_pressure_2, amount_45, amount_48, amount_50, amount_51;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, current_menu_panel_width_3, wide_7, wide_8, wide_9;
    double amount_5, amount_6, amount_7, scale_to_screen_pixels_2, scale_to_screen_pixels_3, scale_to_screen_pixels_4, amount_8, amount_9,
        amount_10, amount_11, amount_12, amount_13, style_corner_radius, amount_20;
    double amount_21, amount_30, amount_31, amount_33, row_text_size, amount_37, amount_40, amount_41, amount_42, scale_to_screen_pixels_5,
        amount_43, row_height, amount_46, scale_to_screen_pixels_6;
    double amount_47, amount_49;
    Vec128 current_menu_footer_height, vector_4, vector_5, current_menu_panel_width, vector_6, vector_7, vector_8,
        current_menu_panel_width_2, vector_9, vector_10, vector_12, vector_13, vector_15, vector_16;
    Vec128 vector_20, vector_21, current_menu_panel_width_4, current_menu_footer_height_2, vector_45, vector_46, vector_48, vector_49,
        vector_50;
    Vec256 vector_11, vector_14, vector_17, vector_18, vector_19, vector_22;
    uint16 value_347, value_406, value_532;
    Vec128 vector_32;
    Vec256 vector_47, vector_51, vector_52, vector_53, vector_54, vector_55;
    uint8 *pointer_1;
    const char *text;
    uint32 *current_cached_record_keys;
    uint32 *current_cached_record_last_used;
    char *current_cached_record_states;
    uint32 *current_data_request_buffer_2;
    const char *text_2;
    const char *text_3;
    const char *text_4;
    int *current_second_custom_station_id;
    int *current_second_custom_station_id_2;
    uint32 *current_pad_hook_shared_pointer;
    uint8 *pointer_2;
    int *current_display_option_first_setting;
    uint8 *text_5;
    char *text_6;
    uint32 *current_television_shared_data;
    const char *text_7;
    int64 *current_tv_texture_views;
    int64 (*current_hook_pad_read_main_tick)(uint32, int64, Vec128);
    uint8 *text_8;
    uint8 *text_9;
    uint8 *text_10;
    uint8 *text_11;
    uint8 *text_12;
    uint8 *text_13;
    uint64 *current_loader_arguments;
    const char *text_14;
    const char *text_15;
    uint8 *text_16;
    int64 (*current_run_menu_each_frame)();
    uint8 *text_17;
    uint8 *text_18;
    int *pointer_3;
    char *text_1;
    uint16 *pointer_4;
    float *pointer_5;
    char *current_animation_name;
    char *text_19;
    char *i11;
    int *current_game_native_call_count;
    int64 *i13;
    float *pointer_6;
    uint32 *game_global_pointer_10;
    uint32 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint8 *pointer_10;
    uint32 *theme_settings_block;
    uint8 *text_20;
    uint32 *theme_settings_block_2;
    int *current_menu_open_second_button;
    uint32 *theme_settings_block_3;
    uint32 *theme_settings_block_4;
    uint128 *pointer_11;
    uint32 *current_hotkey_slot_values;
    uint128 *pointer_12;
    uint128 *pointer_13;
    uint128 *pointer_14;
    uint8 *text_21;
    uint8 *utf8_string;
    uint8 *text_22;
    uint8 *utf8_string_2;
    char *text_23;
    int *pointer_15;
    void *blocked_reason_text;
    uint32 *pointer_16;
    char *text_24;
    uint8 *text_25;
    char *text_26;
    uint8 *text_27;
    char *text_28;
    uint8 *text_29;
    char *text_30;
    int *pointer_17;
    void *blocked_reason_text_2;
    uint32 *pointer_18;
    char *hash_table_entry;
    char *animation_entry;
    char *animation_entry_2;
    uint8 *item_part_record;
    uint32 *pointer_19;
    uint8 *packed_part;
    uint16 *pointer_20;
    char *text_31;
    int *pointer_21;
    uint32 *pointer_22;
    int64 *pointer_23;
    int *pointer_24;
    uint32 *pointer_25;
    Vec128 *pointer_26;
    char *text_32;
    uint64 *pointer_27;
    uint32 *pointer_28;
    uint32 *pointer_29;
    uint16 *pointer_30;
    float *pointer_31;
    int64 *pointer_32;
    uint64 *pointer_33;
    Vec128 *pointer_34;
    char *text_33;
    char *text_34;
    char *text_35;
    uint8 *text_36;
    char *text_37;
    uint128 *pointer_35;
    uint32 *pointer_36;
    uint8 *utf8_string_3;
    uint8 *pointer_37;
    uint8 buffer_1[48];
    int64 (*current_hook_pad_read_main_tick_3)(uint32, int64, Vec128);
    char (*current_hook_flash_frame_draw)(int64);
    uint128 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_246 = 0;
    value_365 = 0;
    value_368 = 0;
    value_2 = arg_1;
    value_3 = ((long (*)())original_pad_read)(*(double *)vector_1.m128_u64);
    if (pad_hook_handle_value) {
        if (arg_1 != pad_hook_handle_value) {
            value_4 = 0;
            goto LABEL_7;
        }
    } else {
        pad_hook_handle_value = arg_1;
    }
    value_4 = 1;
    if (value_3 != 0 || arg_2 == 0) {
        is_rewind_requested = 1;
        main_loop_int_300014 = 0;
        main_loop_int_2ff7a0 = 1;
        packed_pad_state = 0x8000;
    }
LABEL_7:
    if (menu_image_hook_target) {
        value_5 = value_3 == 0 && arg_2 != 0;
        if ((value_5 & (uint8)value_4) != 1) {
        LABEL_1635:
            if (value_5) {
                value_384 = value_2;
                current_pad_hook_handle_value = pad_hook_handle_value;
                if (value_384 != pad_hook_handle_value && main_loop_int_300014 != 0)
                    clear_pad_buttons(arg_2, main_loop_int_300014);
                if (arg_1 != current_pad_hook_handle_value) {
                    block_game_input_for_menu(arg_2, *(uint32 *)arg_2, 0);
                    filter_input_in_vehicle((uint8 *)arg_2, 0);
                    update_phone_browser_input(arg_2, 0);
                    if (is_game_input_blocked)
                        value_385 = 1;
                    else
                        value_385 = is_menu_open != 0;
                    mask_consumed_buttons((int *)arg_2, 0, value_385, menu_frame_counter);
                    if (main_loop_int_300034) {
                        neutralize_pad_state(arg_2);
                    } else if (free_camera_input_override) {
                        clear_pad_except_basics(arg_2);
                    } else if (is_recent_game_event) {
                        clear_pad_and_sticks(arg_2);
                    }
                }
            }
            return value_3;
        }
        value_527 = 0;
        value_528 = value_3 == 0 && arg_2 != 0;
        value_552 = value_3;
        if (is_menu_open) {
            if (!is_game_input_blocked) {
                current_menu_frame_counter_2 = menu_frame_counter;
                if (main_loop_data_2cebf8) {
                    if ((main_loop_byte_301e48 & 1) == 0) {
                        value_8 = main_loop_data_2cebf8((uint32)arg_1, &main_loop_data_300040, 64);
                        value_9 = current_menu_frame_counter_2 - main_loop_int_301e44;
                        value_10 = value_8;
                        main_loop_int_301e44 = current_menu_frame_counter_2;
                        collect_new_button_presses_2 = 0;
                        if ((uint32)(value_8 - 1) <= 0x3F &&
                            (collect_new_button_presses_2 = collect_new_button_presses(&main_loop_data_300040, value_8),
                             collect_new_button_presses_2 == -1)) {
                            main_loop_byte_301e48 = 1;
                            value_527 = 0;
                            write_log_line("pad history off: %d samples, not as expected", value_10);
                        } else {
                            collect_new_button_presses_3 = collect_new_button_presses(arg_2, 1);
                            value_11 = 0;
                            value_12 = collect_new_button_presses_2 | collect_new_button_presses_3;
                            if (value_9 == 1)
                                value_11 = value_12;
                            value_527 = value_11;
                        }
                    }
                }
            }
        }
        *(uint32 *)arg_2 |= main_loop_int_300018;
        if (forced_pad_stick_value)
            AT(uint32, arg_2, 4) = forced_pad_stick_value;
        ++menu_frame_counter;
        long_2ce9a0 = (int64)buffer_1;
        if (protected_block_state) {
            if (menu_frame_counter - next_random_event_at >= 0) {
                if ((uint32)hash_image_in_steps(main_loop_data_301ef0, 0x4000u)) {
                    current_menu_frame_counter = menu_frame_counter;
                    next_random_event_at = current_menu_frame_counter + (uint32)get_random_number() % 0x1C20 + 1800;
                    if (integrity_seal_magic == 1279346003 && integrity_seal_version == 1) {
                        if (integrity_check_count) {
                            if ((uint32)integrity_check_count <= 8) {
                                value_6 = 0;
                                for (i = 0; i != 32; ++i) {
                                    value_7 = main_loop_data_301ef0[i + 120] ^ *((uint8 *)&integrity_seal_magic + i + 8);
                                    value_6 |= value_7;
                                }
                                if (value_6)
                                    flag_integrity_failure(4u, 1);
                            }
                        }
                    }
                }
            }
        } else if ((uint32)hash_image_in_steps(background_image_hash_input, 0x10000u)) {
            for (j = 0; j != 32; ++j)
                protected_block_key[j] = background_image_hash_input[j + 120];
            value_13 = 0xCBF29CE484222325LL;
            for (k = 0; k != 32; ++k) {
                value_14 = protected_block_key[k];
                value_13 = 0x100000001B3LL * (value_14 ^ value_13);
            }
            if (integrity_seal_magic == 1279346003 && integrity_seal_version == 1 && integrity_check_count &&
                (uint32)integrity_check_count <= 8 && (*(uint64 *)0x9200000180) == 1414743380 && ((*(uint64 *)0x9200000184) & 4) != 0) {
                value_15 = 0;
                for (m = 0; m != 32; ++m) {
                    value_369 = *((uint8 *)&integrity_seal_magic + m + 456) ^ AT(uint8, m, 0x92000001B8LL);
                    value_15 = 0x100000001B3LL * (value_369 ^ (uint64)value_15);
                }
            } else {
                value_15 = 0;
            }
            native_pointer_key = value_13 ^ value_15 ^ data_2c9168 ^ 0x4C5A4B3164726976LL;
            decrypt_protected_block();
            if (integrity_seal_magic == 1279346003 && integrity_seal_version == 1 && integrity_check_count &&
                (uint32)integrity_check_count <= 8) {
                value_16 = 0;
                for (n = 0; n != 32; ++n) {
                    value_17 = *((uint8 *)&integrity_seal_magic + n + 8) ^ background_image_hash_input[n + 120];
                    value_16 |= value_17;
                }
                if (value_16)
                    flag_integrity_failure(1u, 0);
                verify_menu_integrity();
                verify_seal_header(3);
            }
            current_menu_frame_counter_3 = menu_frame_counter;
            next_random_event_at = current_menu_frame_counter_3 + (uint32)get_random_number() % 0xE10 + 900;
        }
        if (startup_delay_frames > 0) {
            *(uint32 *)arg_2 |= main_loop_int_2d0de4;
            pointer_1 = (uint8 *)(arg_2 + 4);
            for (ii = 0; ii != 16; ii += 4) {
                if (*(uint32 *)((char *)&main_loop_data_2d0df0 + ii))
                    *pointer_1 = *(uint32 *)((char *)&main_loop_data_2d0df0 + ii);
                ++pointer_1;
            }
            --startup_delay_frames;
        }
        refresh_object_pool_cache(menu_frame_counter & 0x1F);
        data_shared_block = get_data_shared_block();
        if (!data_shared_block)
            goto LABEL_177;
        data_shared_block_2 = data_shared_block;
        if (main_loop_byte_2df3ac != 1) {
        LABEL_85:
            current_data_load_status = data_load_status;
            if (data_load_status < 0 || data_load_failure_count > 2)
                goto LABEL_177;
            value_22 = 16;
            if (data_load_status) {
                current_data_cache_next_slot = (uint32)data_cache_next_slot;
                if ((uint32)data_cache_next_slot >= 0x10)
                    current_data_cache_next_slot = 16;
                value_23 = 0;
                for (jj = 0; jj != current_data_cache_next_slot; ++jj) {
                    value_24 = data_request_slot_queue[jj];
                    value_25 = value_23;
                    value_26 = 0;
                    for (kk = 0; value_23 != kk; ++kk) {
                        value_27 = *(uint32 *)&buffer_1[4 * kk] == value_24;
                        value_26 |= value_27;
                    }
                    for (mm = 0; mm != 24; ++mm) {
                        value_28 = cached_record_keys[mm];
                        value_26 |= value_28 == value_24;
                    }
                    if (!value_26 && (!value_23 || (value_24 ^ *(uint32 *)buffer_1) <= 0xFFFFFF)) {
                        ++value_23;
                        *(uint32 *)&buffer_1[4 * value_25] = value_24;
                    }
                }
                data_cache_next_slot = 0;
            } else {
                *(uint32 *)buffer_1 = 16777217;
                value_23 = 1;
            }
            is_game_state_four_2 = current_data_load_status == 0;
            value_29 = current_data_load_status < 0;
            current_data_table_memory = data_table_memory;
            if (value_23 == 0 && !value_29 && !is_game_state_four_2 && data_table_memory != 0) {
                if (!random_event_counter || menu_frame_counter - main_loop_int_301f98 >= 0) {
                    for (nn = -1;; ++nn) {
                        if (nn == 19)
                            goto LABEL_115;
                        if (nn < 0) {
                            current_data_table_last_status = data_table_last_status;
                            if (data_table_last_status < 0)
                                continue;
                        } else {
                            current_data_table_last_status = main_loop_data_2c1300[nn];
                        }
                        value_30 = 5LL * current_data_table_last_status;
                        value_31 = cached_record_sizes[current_data_table_last_status];
                        value_32 = data_268180[value_30 + 1] - value_31;
                        if (value_32) {
                            if (value_32 < 0x10)
                                value_22 = value_32;
                            for (i1 = 0; value_22 != i1; ++i1) {
                                value_38 = value_31 + data_268180[value_30];
                                ++value_31;
                                *(uint32 *)(data_shared_block_2 + 4 * i1 + 32) = value_38;
                                *(uint16 *)(data_shared_block_2 + 2 * i1 + 96) = value_38 - 1;
                            }
                            AT(uint32, data_shared_block_2, 12) = 1;
                            AT(uint64, data_shared_block_2, 16) = current_data_table_memory;
                            AT(uint32, data_shared_block_2, 24) = value_22;
                            main_loop_int_2cb970 = current_data_table_last_status;
                            main_loop_int_301f94 = value_22;
                            goto LABEL_147;
                        }
                    }
                }
            } else {
            LABEL_115:
                if (value_23) {
                    value_33 = 0;
                    while (2) {
                        if (value_33 != value_23) {
                            current_cached_record_keys = cached_record_keys;
                            value_34 = 0;
                            for (i2 = -1; value_34 <= 0x17 && i2 < 0; i2 = value_34++ | value_35)
                                value_35 = -(*current_cached_record_keys++ != 0);
                            current_cached_record_last_used = cached_record_last_used;
                            for (i3 = 0; i3 != 24; ++i3) {
                                if (i2 >= 0 && !cached_record_keys[i2])
                                    goto LABEL_133;
                                if (cached_record_states[i3] == 2 && (uint32)(menu_frame_counter - *current_cached_record_last_used) >= 2 &&
                                    (i2 < 0 || *current_cached_record_last_used - cached_record_last_used[i2] < 0))
                                    i2 = i3;
                                ++current_cached_record_last_used;
                            }
                            if (i2 >= 0) {
                            LABEL_133:
                                cached_record_states[i2] = 1;
                                value_36 = *(uint32 *)&buffer_1[4 * value_33];
                                cached_record_keys[i2] = value_36;
                                *(uint32 *)(data_shared_block_2 + 4 * value_33 + 32) = (value_36 & 0xFFFFFF) - 1;
                                *(uint16 *)(data_shared_block_2 + 2 * value_33++ + 96) = i2;
                                continue;
                            }
                            value_23 = value_33;
                        }
                        break;
                    }
                    if (value_23) {
                        AT(uint32, data_shared_block_2, 12) = buffer_1[3];
                        AT(uint64, data_shared_block_2, 16) = data_request_buffer;
                        AT(uint32, data_shared_block_2, 24) = value_23;
                    LABEL_147:
                        data_shared_sequence = (AT(uint32, data_shared_block_2, 4) | 1) + 1;
                        main_loop_byte_2df3ac = 1;
                        main_loop_int_2df3bc = menu_frame_counter;
                        AT(uint32, data_shared_block_2, 4) = data_shared_sequence;
                    }
                    goto LABEL_177;
                }
            }
            if ((uint32)(menu_frame_counter - last_data_request_frame) > 1 || (uint32)(menu_frame_counter - main_loop_int_2df3c0) < 0x1F) {
            LABEL_177:
                if ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3) {
                    is_menu_shutting_down = 1;
                    (*(uint64 *)0x9200000DC0) = 0;
                    (*(uint64 *)0x9200000DD0) = 0;
                    restore_all_patched_pointers();
                }
                if ((*(uint64 *)0x9200000810) == 3 && !integrity_block_frame) {
                    integrity_block_frame = menu_frame_counter + 1;
                    log_bad_pointer_guard(0xDu, 0, 0);
                }
                value_44 = 1;
                if ((*(uint64 *)0x9200000810) != 1 && (*(uint64 *)0x9200000810) != 3)
                    value_44 = integrity_block_frame != 0;
                if (main_loop_byte_301f9c)
                    goto LABEL_293;
                if (!menu_audio_mixer_callback) {
                    if ((*(uint64 *)GAME_A795598) != GAME_CODE_A049F0 || (*(uint64 *)GAME_A7955A0) != GAME_87732C0) {
                        main_loop_byte_301f9c = 1;
                        write_log_line("ri: wave player table %x holds %x: other game build, radio inject off", GAME_A795598,
                                       (*(uint64 *)GAME_A795598));
                        goto LABEL_293;
                    }
                    copy_memory(&main_loop_data_301fa0, (const void *)GAME_A795588, 0x110u);
                    menu_audio_mixer_callback = (int64)mix_menu_audio;
                    write_log_line("ri: on, wave player table copied, GenerateFrame %x -> %x", GAME_CODE_A049F0, (uint32)mix_menu_audio);
                }
                value_451 = 0;
                value_45 = -1;
                value_473 = value_44;
                if (value_44) {
                    value_46 = -1;
                    value_458 = 0;
                    value_519 = 0;
                    radio_station_list = 0;
                    value_47 = -1;
                    value_478 = -1;
                } else {
                    current_second_custom_station_id = &second_custom_station_id;
                    current_custom_station_id = custom_station_id;
                    if (media_selected_item)
                        current_second_custom_station_id = (int *)((char *)&venue_station_slots + 4 * media_selected_item - 4);
                    value_519 = *current_second_custom_station_id;
                    current_third_custom_station_id = third_custom_station_id;
                    radio_station_list = get_radio_station_list();
                    if (radio_station_list != 0 && current_custom_station_id != 0) {
                        station_index = find_station_index_by_hash(radio_station_list, current_custom_station_id);
                        station_2 = get_station_by_index(radio_station_list, station_index);
                    } else {
                        station_2 = 0;
                    }
                    value_48 = 0;
                    if (radio_station_list && value_519) {
                        station_3 = station_2;
                        station_index_2 = find_station_index_by_hash(radio_station_list, value_519);
                        station_4 = get_station_by_index(radio_station_list, station_index_2);
                        station_2 = station_3;
                        value_48 = station_4;
                    }
                    if (radio_station_list != 0 && current_third_custom_station_id != 0) {
                        station_5 = station_2;
                        station_index_3 = find_station_index_by_hash(radio_station_list, current_third_custom_station_id);
                        station_6 = get_station_by_index(radio_station_list, station_index_3);
                        station_2 = station_5;
                    } else {
                        station_6 = 0;
                    }
                    value_44 = 0;
                    value_47 = -1;
                    value_478 = -1;
                    if (station_2 && AT(uint16, station_2, 8) < 0xCDu)
                        value_47 = AT(uint16, station_2, 8);
                    value_46 = -1;
                    if (value_48 && AT(uint16, value_48, 8) < 0xCDu)
                        value_46 = AT(uint16, value_48, 8);
                    value_458 = current_custom_station_id;
                    if (station_6) {
                        value_49 = AT(uint16, station_6, 8);
                        value_50 = -1;
                        if (value_49 < 0xCD)
                            value_50 = value_49;
                        value_478 = value_50;
                    }
                }
                vector_1 = AS(Vec128, 0u);
                if (value_46 == value_47)
                    value_46 = -1;
                memset(buffer_1, 0, 28);
                value_51 = value_44 || radio_station_list == 0;
                value_486 = value_47;
                value_502 = value_46;
                while (!value_51 && value_45 < 8) {
                    value_52 = 0xFFFF;
                    current_second_custom_station_id_2 = (int *)((char *)&venue_station_slots + 4 * (uint32)value_45);
                    if (value_45 < 0)
                        current_second_custom_station_id_2 = &second_custom_station_id;
                    if (*current_second_custom_station_id_2) {
                        station_index_4 = find_station_index_by_hash(radio_station_list, *current_second_custom_station_id_2);
                        station_7 = get_station_by_index(radio_station_list, station_index_4);
                        value_46 = value_502;
                        value_47 = value_486;
                        if (station_7)
                            value_52 = AT(uint16, station_7, 8);
                    }
                    if (value_52 <= 0xCC && value_52 != value_47 && value_52 != value_46) {
                        *(uint32 *)&buffer_1[4 * (value_52 >> 5)] |= 1 << value_52;
                        value_451 = 1;
                    }
                    ++value_45;
                }
                for (i4 = 0; i4 != 28; i4 += 4)
                    *(uint32 *)((char *)&data_3020b0 + i4) = *(uint32 *)&buffer_1[i4];
                menu_audio_left_level = value_47;
                menu_audio_right_level = value_46;
                if (value_46 != main_loop_int_2cb978)
                    int_2f2c30 = 0;
                if (value_473)
                    value_53 = -1;
                else
                    value_53 = (uint8)menu_audio_source_state - 1;
                value_54 = 0;
                for (i5 = 0; i5 != 7; ++i5) {
                    if (value_473)
                        radio_channel_volumes[i5] = 0;
                    else
                        value_54 |= radio_channel_volumes[i5];
                }
                value_55 = (value_46 & value_47) >= 0;
                if ((value_46 & value_47) < 0 && value_478 < 0 && value_53 < 0 && !value_451 && !value_54 &&
                    ((is_radio_pad_blocked != 0) & (uint8)~value_473) == 0 && !main_loop_int_2cb97c) {
                LABEL_252:
                    value_56 = 0;
                LABEL_284:
                    if (value_47 != main_loop_int_2cb974 || value_46 != main_loop_int_2cb978 || value_56 > 0 == main_loop_int_2cb97c <= 0) {
                        value_69 = value_47;
                        value_70 = value_46;
                        value_71 = value_56;
                        write_log_line("ri: station %x clock %d (was %d), player %x clock %d, hooked sources %d", value_458, value_47,
                                       main_loop_int_2cb974, value_519, value_46, value_56);
                        value_56 = value_71;
                        main_loop_int_2cb974 = value_69;
                        main_loop_int_2cb978 = value_70;
                    }
                    main_loop_int_2cb97c = value_56;
                    if (menu_frame_counter % 0x3Cu == 0 && value_55) {
                        value_72 = atomic_exchange(&int_3020cc, 0);
                        value_73 = atomic_exchange(&int_3020d0, 0);
                        value_74 = atomic_exchange(&int_3020d4, 0);
                        value_75 = atomic_exchange(&int_3020d8, 0);
                        if (value_56 | value_72)
                            write_log_line("ri: 1s sources %d callbacks %u frames %u underruns %u muted %u", value_56, value_72, value_73,
                                           value_74, value_75);
                        value_76 = atomic_exchange(&int_3020dc, 0);
                        value_77 = atomic_exchange(&int_3020e0, 0);
                        value_78 = atomic_exchange(&int_3020e4, 0);
                        if (value_78)
                            write_log_line("ri: level station %u ours %u", value_76 / value_78, value_77 / value_78);
                    }
                LABEL_293:
                    if ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3 || integrity_block_frame)
                        int_2f9158 = 0;
                    if ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3) {
                        value_79 = flight_song_volume == 100;
                        current_menu_delay_setting = 100;
                    } else {
                        current_menu_delay_setting = 100;
                        if (!integrity_block_frame && (main_loop_byte_3025a0 & 1) == 0) {
                            if (menu_delay_setting < 0) {
                                current_menu_delay_setting = 0;
                            } else {
                                current_menu_delay_setting = 400;
                                if (menu_delay_setting <= 400)
                                    current_menu_delay_setting = menu_delay_setting;
                            }
                        }
                        value_79 = flight_song_volume == 100;
                        if (flight_song_volume != 100 && integrity_block_frame == 0) {
                            value_79 = 0;
                            current_menu_delay_setting = current_menu_delay_setting * flight_song_volume / 100;
                        }
                    }
                    game_global_pointer_2 = read_game_global_pointer(GAME_E1B0408);
                    if (current_menu_delay_setting == main_loop_int_2cb988 || game_global_pointer_2 == 0) {
                    LABEL_317:
                        value_80 = 1;
                        if ((*(uint64 *)0x9200000810) != 1 && (*(uint64 *)0x9200000810) != 3 && !integrity_block_frame) {
                            if (is_online_player_ready) {
                                value_81 = (uint32)(menu_frame_counter - is_online_player_ready) < 0x78;
                                value_80 = 0;
                                goto LABEL_321;
                            }
                            value_80 = 0;
                        }
                        value_81 = 0;
                    LABEL_321:
                        if (value_81 || (main_loop_byte_3025a4 & 1) != 0) {
                            value_82 = 0;
                            value_487 = value_81;
                            value_503 = value_80;
                            for (i6 = 0; i6 != 16; i6 += 4) {
                                value_83 = *(uint32 *)((char *)&data_241380 + i6);
                                game_system_object = find_game_system_object(value_83);
                                if (game_system_object) {
                                    value_82 = 1;
                                    if (value_487) {
                                        value_84 = AT(uint64, game_system_object, 8);
                                        if (!i6)
                                            hand_back_game_pause((uint64 *)(game_system_object + 184), 29649618);
                                        value_82 = 1;
                                        if ((uint32)is_valid_pointer(value_84)) {
                                            hand_back_game_pause((uint64 *)(value_84 + 32), value_83);
                                            value_82 = 1;
                                        }
                                    }
                                }
                            }
                            game_global_pointer_3 = read_game_global_pointer(GAME_E0DBCB0);
                            if (game_global_pointer_3)
                                value_85 = AT(uint64, game_global_pointer_3, 4176);
                            else
                                value_85 = 0;
                            if (!(uint32)is_valid_pointer(value_85))
                                goto LABEL_341;
                            if (value_82 != 0 && value_487 && !_bittest((const int32 *)(value_85 + 196), 0xAu)) {
                                atomic_or((volatile int32 *)(value_85 + 196), 0x400u);
                                value_86 = 1;
                            LABEL_342:
                                main_loop_byte_3025a4 = value_86;
                                goto LABEL_343;
                            }
                            if (((uint8)main_loop_byte_3025a4 & (uint8)((value_82 == 0) | value_503) & 1) != 0) {
                                atomic_and((volatile int32 *)(value_85 + 196), 0xFFFFFBFF);
                            LABEL_341:
                                value_86 = 0;
                                goto LABEL_342;
                            }
                        }
                    LABEL_343:
                        if ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3 || integrity_block_frame) {
                            finish_render_shutdown();
                            remove_render_hook();
                        }
                        value_87 = *(uint32 *)arg_2;
                        value_475 = *(uint32 *)arg_2;
                        if ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3 || integrity_block_frame) {
                            stop_tv_takeover();
                            goto LABEL_351;
                        }
                        current_television_shared_data = (uint32 *)television_shared_data;
                        if (television_shared_data)
                            is_station_list_ready_2 = is_station_list_ready();
                        else
                            is_station_list_ready_2 = 0;
                        vector_55.m256_f32[0] = 0.0;
                        *(uint64 *)&buffer_2[0] = 0;
                        is_screen_video_wanted = is_station_list_ready_2;
                        if (!is_station_list_ready_2 || !are_screen_buffers_ready() || current_television_shared_data[1024] != 1397577300 ||
                            current_television_shared_data[1025] != 2 || (uint32)(current_television_shared_data[1027] - 3) > 2) {
                        LABEL_1652:
                            current_is_tv_takeover_active = is_tv_takeover_active;
                            if (is_station_list_ready_2 || is_tv_takeover_active == 2 || is_tv_takeover_pending != 0) {
                                if (is_tv_takeover_pending != 0 || is_tv_takeover_active == 2 || (menu_frame_counter & 0x1F) == 0) {
                                    stop_tv_takeover();
                                    is_screen_video_wanted = is_station_list_ready_2;
                                    if (current_is_tv_takeover_active == 2) {
                                        main_loop_int_302858 = 0;
                                        main_loop_byte_302854 = 0;
                                    }
                                }
                            } else {
                                is_tv_takeover_active = 0;
                                free_unused_tv_views();
                            }
                            goto LABEL_351;
                        }
                        current_television_shared_data_2 = (int64)current_television_shared_data;
                        current_tv_texture_views = (int64 *)&tv_texture_views;
                        for (i7 = 0; i7 != 3; ++i7) {
                            current_hook_pad_read_main_tick_3 = 0;
                            value_97 = *current_tv_texture_views;
                            if (!get_screen_texture_buffer(i7, &current_hook_pad_read_main_tick_3, (uint32 *)&vector_52) ||
                                (main_loop_byte_30285c & 1) != 0)
                                goto LABEL_1652;
                            if (value_97) {
                                if (*(int64(**)(uint32, int64, Vec128))(value_97 + 8) != current_hook_pad_read_main_tick_3)
                                    goto LABEL_1652;
                            } else {
                                vector_1.m128_u64[0] = 0;
                                current_hook_pad_read_main_tick = current_hook_pad_read_main_tick_3;
                                *(uint128 *)buffer_1 = main_loop_block_2417a0;
                                value_98 = game_1FC71C0(current_hook_pad_read_main_tick_3, buffer_1, 0);
                                if (!(uint32)is_valid_pointer(value_98) || *(uint64 *)value_98 != GAME_A798CF8 ||
                                    *(int64(**)(uint32, int64, Vec128))(value_98 + 8) != current_hook_pad_read_main_tick) {
                                    main_loop_byte_30285c = 1;
                                    write_log_line("tvt: view factory gave %x for texture %x: TV picture off", value_98,
                                                   (uint32)current_hook_pad_read_main_tick);
                                    value_87 = value_475;
                                    goto LABEL_1652;
                                }
                                write_log_line("tvt: view %d %x for texture %x (format %x)", i7, value_98,
                                               (uint32)current_hook_pad_read_main_tick, AT(uint8, value_98, 19));
                                *current_tv_texture_views = value_98;
                                value_87 = value_475;
                            }
                            ++current_tv_texture_views;
                        }
                        value_386 = AT(uint32, current_television_shared_data_2, 4144);
                        value_387 = AT(uint32, current_television_shared_data_2, 4096);
                        value_388 = AT(uint32, current_television_shared_data_2, 4100);
                        value_389 = AT(uint32, current_television_shared_data_2, 4108);
                        value_464 = AT(uint16, current_television_shared_data_2, 4148);
                        value_534 = value_386;
                        value_517 = AT(uint16, current_television_shared_data_2, 4150);
                        value_484 = AT(uint32, current_television_shared_data_2, 4152);
                        value_456 = AT(uint32, current_television_shared_data_2, 4188);
                        if (AT(uint32, current_television_shared_data_2, 4140) == main_loop_int_302858) {
                            value_390 = main_loop_byte_30285d;
                            if (!(main_loop_byte_30285d & 1 | (value_389 != 4))) {
                                value_390 = 0;
                                goto LABEL_1666;
                            }
                        } else {
                            main_loop_int_302858 = AT(uint32, current_television_shared_data_2, 4140);
                            value_390 = 1;
                            main_loop_byte_30285d = 1;
                        }
                        main_loop_int_302860 = menu_frame_counter;
                        if (value_389 != 4)
                            goto LABEL_1748;
                    LABEL_1666:
                        if (value_387 == 1397577300 && value_388 == 2 && !((value_386 == 0) | value_386 & 1)) {
                            if (!value_464 || (uint16)value_464 > 0x400u || (uint16)(value_517 - 1) > 0x3FFu)
                                goto LABEL_1747;
                            value_391 = AT(uint32, current_television_shared_data_2, 40);
                            if (value_456) {
                                if (value_456 != 1 || (value_464 & 1) != 0 || (value_517 & 1) != 0 ||
                                    (uint32)value_484 != (uint32)value_464 ||
                                    value_517 * (uint32)value_464 + (uint64)((uint32)(value_517 * value_464) >> 1) > value_391) {
                                LABEL_1747:
                                    value_87 = value_475;
                                    goto LABEL_1748;
                                }
                            } else if ((value_484 & 3) != 0 || (uint32)value_484 < 4 * (int)value_464 ||
                                       value_517 * value_484 > value_391) {
                                goto LABEL_1747;
                            }
                            value_87 = value_475;
                            if (value_386 != AT(uint32, current_television_shared_data_2, 48)) {
                                value_405 = 0;
                                goto LABEL_1749;
                            }
                        }
                    LABEL_1748:
                        value_405 = 1;
                        if ((value_390 & 1) == 0) {
                            if (value_389 != 4 || main_loop_byte_302854 != 0) {
                                if (main_loop_byte_302854)
                                    goto LABEL_1795;
                            } else if ((uint32)(menu_frame_counter - main_loop_int_302860) <= 0x78) {
                            LABEL_1795:
                                tv_takeover = update_tv_takeover(1, &vector_55, buffer_2);
                                amount_27 = vector_55.m256_f32[0];
                                tv_takeover_2 = tv_takeover;
                                value_448 = tv_takeover != 0;
                                value_449 = 0;
                                if (LOW32(vector_55.m256_f32[0])) {
                                    value_449 = *(uint64 *)&buffer_2[0];
                                    value_448 = 2;
                                }
                                hook_movie_audio(current_television_shared_data_2, value_449);
                                if (value_448 != is_tv_takeover_active)
                                    write_log_line("tvt: state %u -> %u (TVs on %d, ours %d, front texture %u)",
                                                   (uint8)is_tv_takeover_active, value_448, tv_takeover_2, LOW32(amount_27),
                                                   (uint8)tv_current_buffer_index);
                                is_tv_takeover_active = value_448;
                            LABEL_351:
                                value_88 = (uint8)main_loop_byte_3028c0;
                                value_89 = *(uint32 *)arg_2;
                                value_90 = *(uint32 *)arg_2 & 0xA0;
                                main_loop_byte_3028c0 = *(uint8 *)arg_2 & 0xA0;
                                if (main_loop_byte_3028c1) {
                                    if (((uint8)main_loop_byte_3028c1 & (uint8)value_89) != 0)
                                        *(uint32 *)arg_2 = value_89 & ~(uint8)main_loop_byte_3028c1;
                                    else
                                        main_loop_byte_3028c1 = 0;
                                }
                                if (is_station_list_ready()) {
                                    value_91 = value_90 & ~value_88;
                                    if (value_91 && (value_89 & 0x100) != 0 && !is_menu_open && !is_game_input_blocked &&
                                        __popcnt(value_91) <= 1) {
                                        pointer_2 = 0;
                                        for (i8 = 0; i8 != 192; i8 += 24) {
                                            if (tv_screen_slots[i8 + 17] &&
                                                (!pointer_2 || *(uint32 *)&tv_screen_slots[i8 + 12] > *((uint32 *)pointer_2 + 3)))
                                                pointer_2 = &tv_screen_slots[i8];
                                        }
                                        byte_302735 = 0;
                                        if (pointer_2) {
                                            pointer_2[17] = 0;
                                            text_7 = "press passed";
                                            if (value_91 == (uint8)pointer_2[18])
                                                text_7 = "press eaten";
                                            write_log_line("tvt: TV %x off Leonida M3U (%s)", *(uint64 *)pointer_2, text_7,
                                                           tv_screen_slots);
                                            if (value_91 == (uint8)pointer_2[18]) {
                                                main_loop_byte_3028c1 = value_91;
                                                *(uint32 *)arg_2 &= ~value_91;
                                                goto LABEL_372;
                                            }
                                            byte_302735 = 1;
                                        }
                                        byte_302734 = value_91;
                                        tv_slot_refreshed_at = menu_frame_counter;
                                    }
                                } else {
                                    for (i9 = 17; i9 != 209; i9 += 24)
                                        tv_screen_slots[i9] = 0;
                                    tv_slot_refreshed_at = 0;
                                }
                            LABEL_372:
                                if ((*(uint64 *)0x9200000810) == 1 && !is_render_shutdown_started) {
                                    (*(uint64 *)0x9200000818) = is_menu_open;
                                    is_menu_open = 0;
                                    ++game_native_call_count;
                                    (*(uint64 *)0x9200000810) = 2;
                                    (*(uint64 *)0x9200000814) = 1;
                                }
                                old_loader_block = get_old_loader_block();
                                if (!old_loader_block) {
                                LABEL_493:
                                    if (menu_frame_counter == 1) {
                                        current_menu_shared_list_data = menu_shared_list_data;
                                        value_113 = 0;
                                        AT(uint32, menu_shared_list_data, 2600) = 0;
                                        build_menu_search_results(current_menu_shared_list_data, 0xFFFFFFFF, 0);
                                        while (value_113 < AT(int, current_menu_shared_list_data, 1504)) {
                                            value_114 = *(uint8 *)(current_menu_shared_list_data + 4 * value_113 + 1024);
                                            if (value_114 != 192 &&
                                                (uint32)get_page_row(value_114,
                                                                     *(uint16 *)(current_menu_shared_list_data + 4 * value_113 + 1026),
                                                                     (char *)&current_hook_pad_read_main_tick_3, (char **)buffer_1)) {
                                                value_115 = AT(int, current_menu_shared_list_data, 2600);
                                                value_116 = *(uint64 *)vector_53.m256_f32;
                                                AT(uint32, current_menu_shared_list_data, 2600) = value_115 + 1;
                                                *(uint64 *)(current_menu_shared_list_data + 8 * value_115 + 1640) = value_116;
                                            }
                                            ++value_113;
                                        }
                                        AT(uint32, current_menu_shared_list_data, 1504) = 0;
                                        vector_1.m128_u64[0] = 0;
                                        current_loader_arguments = (uint64 *)loader_arguments;
                                        memset(buffer_1, 0, 28);
                                        read_system_date_time(buffer_1);
                                        value_117 = current_loader_arguments[32];
                                        LOW32(value_118) = 0;
                                        write_log_line("==== Leonida menu v0.8 boot %d-%d-%d (file log %d, size %d)",
                                                       *(uint32 *)&buffer_1[20], *(uint32 *)&buffer_1[16] + 1, *(uint32 *)&buffer_1[12],
                                                       (*(uint64 *)0x9200000830), log_bytes_written);
                                        if (value_117)
                                            value_118 = AT(uint64, value_117, 192);
                                        value_119 = 0;
                                        write_log_line("img %x ctrl %x ext %x hud %x movie %x", current_loader_arguments[4],
                                                       (uint32)current_loader_arguments, (*(uint64 *)0x9200000800), value_117, value_118);
                                        if ((*(uint64 *)GAME_A6CAFE8) == GAME_12C4030) {
                                            text_14 = "UNKNOWN";
                                            if ((*(uint64 *)GAME_A6CAFF8) == GAME_1B53790)
                                                text_14 = "ok";
                                        } else {
                                            text_14 = "UNKNOWN";
                                        }
                                        write_log_line("build %s, game profile %d", text_14, 2);
                                        write_log_line("hook pad %x ours %x chain %x",
                                                       *(uint64 *)(current_loader_arguments[2] + 171878272LL),
                                                       (uint32)hook_pad_read_main_tick, (uint32)original_pad_read);
                                        write_log_line("hook acq %x ours %x chain %x", (*(uint64 *)GAME_A6CAFF0),
                                                       (uint32)hook_flash_frame_draw, main_loop_long_2cebd0);
                                        write_log_line("hook img %x ours %x chain %x", (*(uint64 *)GAME_A7DF5A0),
                                                       (uint32)hook_menu_image_draw, (uint32)original_image_draw);
                                        if ((*(uint64 *)0x9200000900) == 1196379207)
                                            value_119 = (*(uint64 *)0x9200000904);
                                        write_log_line("clock %x/%x guards %u", (uint32)clock_gettime_function, (uint32)log_guard_function,
                                                       value_119);
                                        if (((*(uint64 *)0x9200000834) & 2) != 0) {
                                            text_15 = "ready";
                                        } else if ((*(uint64 *)0x9200000834) < 0) {
                                            text_15 = "ready (locked code: held as data)";
                                        } else {
                                            text_15 = "off (other FPS patch)";
                                            if (((*(uint64 *)0x9200000834) & 4) == 0)
                                                text_15 = "off";
                                        }
                                        write_log_line("loader flags %x: full menu, 60 FPS %s", (*(uint64 *)0x9200000834), text_15);
                                        log_bad_pointer_guard(1u, AT(uint64, loader_arguments, 32), hook_pad_read_main_tick);
                                    }
                                    if (!(menu_frame_counter % 0x708u)) {
                                        value_120 = main_loop_int_2ce9b8;
                                        value_121 = main_loop_int_2cebd8;
                                        value_122 = -1;
                                        current_is_emote_wheel_open = is_emote_wheel_open;
                                        value_504 = (*(uint64 *)GAME_C30D454);
                                        current_is_menu_open_2 = is_menu_open;
                                        current_menu_page_number_2 = menu_page_number;
                                        value_520 = (*(uint64 *)GAME_E0DBCB0);
                                        if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -31744)
                                            value_122 = *(uint32 *)((*(uint64 *)0x9200000800) + 32144LL);
                                        current_game_blocking_state_flags = game_blocking_state_flags;
                                        value_123 = int_2d19bc;
                                        free_game_memory_mb = get_free_game_memory_mb();
                                        write_log_line(
                                            "hb script %u acq %u open %d p%d ped %x blur %d/%d held %d bad %x drop %u left %d MB",
                                            value_120, value_121, current_is_menu_open_2, current_menu_page_number_2, value_520,
                                            current_is_emote_wheel_open, value_504, value_122, current_game_blocking_state_flags, value_123,
                                            free_game_memory_mb);
                                        value_87 = value_475;
                                    }
                                    value_124 = main_loop_int_2cb96c;
                                    if ((JOIN64(main_loop_int_2cb96c, menu_frame_counter - menu_open_changed_frame) - 60) >> 32) {
                                        ++game_native_call_count;
                                        main_loop_int_2cb96c ^= 1u;
                                        if (value_124 != 1) {
                                            value_126 = 3;
                                            value_125 = menu_open_changed_frame - main_loop_int_300024;
                                        } else {
                                            main_loop_int_300024 = menu_open_changed_frame;
                                            value_125 = menu_frame_counter - menu_open_changed_frame;
                                            value_126 = 2;
                                        }
                                        log_bad_pointer_guard(value_126, value_125, bad_pointer_record);
                                    }
                                    if (!main_loop_int_2cb96c && (main_loop_byte_300020 & 1) == 0 &&
                                        (uint32)(menu_frame_counter - menu_open_changed_frame) >= 0x12D &&
                                        read_game_global_pointer(GAME_B3B1B18) && (*(uint64 *)GAME_B3A9500)) {
                                        main_loop_byte_300020 = 1;
                                        text_16 = translate_text("Leonida: actions paused (script hook not running)");
                                        set_game_text_translated(text_16);
                                        log_bad_pointer_guard(0xBu, 1, 0);
                                    }
                                    if ((uint32)menu_frame_counter >= 0x12D && (menu_frame_counter & 0x7F) == 0) {
                                        value_127 = 0;
                                        value_128 = *(uint64 *)(AT(uint64, loader_arguments, 16) + 171878272LL);
                                        current_hook_pad_read_main_tick_3 = hook_pad_read_main_tick;
                                        *(uint64 *)buffer_1 = value_128;
                                        current_hook_flash_frame_draw = hook_flash_frame_draw;
                                        *(uint64 *)&buffer_1[8] = (*(uint64 *)GAME_A6CAFF0);
                                        *(uint64 *)vector_53.m256_f32 = hook_menu_image_draw;
                                        *(uint64 *)&buffer_1[16] = (*(uint64 *)GAME_A7DF5A0);
                                        if (bad_pointer_record) {
                                            value_129 = AT(uint64, bad_pointer_record, 64);
                                            current_run_menu_each_frame = run_menu_each_frame;
                                        } else {
                                            current_run_menu_each_frame = 0;
                                            value_129 = 0;
                                        }
                                        *(uint64 *)&vector_53.m256_f32[2] = current_run_menu_each_frame;
                                        value_130 = 0;
                                        *(uint64 *)&buffer_1[24] = value_129;
                                        while (value_130 != 4) {
                                            value_131 = (*(uint64 *)&buffer_1[8 * value_130] !=
                                                         (uint64) * (&current_hook_pad_read_main_tick_3 + value_130))
                                                        << value_130;
                                            ++value_130;
                                            value_127 |= value_131;
                                        }
                                        value_132 = main_loop_int_3028e8;
                                        value_133 = 0;
                                        main_loop_int_3028e8 = value_127;
                                        value_134 = value_127 ^ value_132;
                                        while (value_133 != 4) {
                                            if (_bittest(&value_134, value_133))
                                                log_bad_pointer_guard(value_133 + 7, *(uint64 *)&buffer_1[8 * value_133],
                                                                      (int64) * (&current_hook_pad_read_main_tick_3 + value_133));
                                            ++value_133;
                                        }
                                        if (((uint8)value_127 & (uint8)value_134 & 4) != 0 && is_emote_wheel_open) {
                                            is_emote_wheel_open = 0;
                                            ++game_native_call_count;
                                        }
                                        value_135 = 0;
                                        if ((value_127 & 2) != 0 && (uint32)(menu_frame_counter - main_loop_int_2cebdc) >= 0x3D) {
                                            value_135 = 1;
                                            if (!is_menu_open_blocked) {
                                                is_menu_open = 0;
                                                ++game_native_call_count;
                                                release_blur_requests();
                                                if (!main_loop_byte_3028f0 && read_game_global_pointer(GAME_B3B1B18) &&
                                                    (*(uint64 *)GAME_B3A9500)) {
                                                    main_loop_byte_3028f0 = 1;
                                                    text_17 = translate_text("Leonida: menu hidden (another mod replaced its UI hook)");
                                                    set_game_text_translated(text_17);
                                                    log_bad_pointer_guard(0xBu, 2, 0);
                                                }
                                            }
                                        }
                                        is_menu_open_blocked = value_135;
                                    }
                                    value_136 = (*(uint64 *)0x9200000834);
                                    value_137 = (uint8)((*(uint64 *)0x9200000834) & 8) >> 3;
                                    if (!value_137 && ((*(uint64 *)0x9200000834) & 0x80) != 0)
                                        LOW8(value_137) = (*(uint64 *)0x9200000850) == 1;
                                    if (((*(uint64 *)0x9200000834) & 0x82) == 0) {
                                        is_frame_rate_high = 0;
                                        goto LABEL_606;
                                    }
                                    value_138 = 3;
                                    if ((value_137 & 1) == 0)
                                        value_138 = is_frame_rate_high & 3;
                                    if ((is_frame_rate_high & 3) != 2)
                                        value_138 = is_frame_rate_high & 3;
                                    value_139 = main_loop_int_302910;
                                    if (value_138 != 0 && main_loop_int_302910 == 0) {
                                        value_140 = 0;
                                        value_141 = ((*(uint64 *)0x9200000834) >> 7) & 1;
                                        value_142 = (uint32)(8 * value_141);
                                        value_143 = 4 * value_141;
                                        while (1) {
                                            value_144 = value_143 + value_140;
                                            if (value_144 == 16)
                                                break;
                                            value_145 = value_142 + 2 * value_140;
                                            value_140 += 4;
                                            *(int *)((char *)&main_loop_int_302900 + value_144) =
                                                **(uint32 **)((char *)&main_loop_data_2227a0 + value_145);
                                        }
                                        main_loop_byte_302914 = (*(uint64 *)GAME_EBBBB08);
                                    }
                                    if (value_139 | value_138 ^ 1) {
                                        if (value_138 == 1) {
                                            value_146 = 3;
                                        } else if (value_138 == 3) {
                                            value_146 = ((value_137 & ((value_136 & 0x80u) != 0)) - 1) | 2;
                                        } else {
                                            value_146 = main_loop_byte_302914;
                                        }
                                    } else {
                                        value_139 = 0;
                                        value_146 = 3;
                                        if (is_menu_open && (*(uint64 *)0x9200000850) != 1) {
                                            text_18 = translate_text("40 FPS needs 120 Hz: turn on 120 Hz (restart) below (60 Hz: 20 FPS)");
                                            set_game_text_translated(text_18);
                                            value_139 = main_loop_int_302910;
                                        }
                                    }
                                    if (value_138 == value_139 || value_138 == 0) {
                                        if (value_138 && (value_136 & 0x80) != 0) {
                                            pointer_3 = &main_loop_int_302900;
                                            if (value_138 != 2)
                                                pointer_3 = (int *)((char *)&main_loop_data_2c1470 + (uint32)(16 * value_138));
                                            if ((*(uint64 *)GAME_E7BE220) != pointer_3[1]) {
                                                (*(uint64 *)GAME_EBBBB08) = value_146;
                                                write_log_line("fps mode %u: the game had put its own back", value_138);
                                            }
                                        } else if (!(value_138 | value_139)) {
                                        LABEL_602:
                                            if (((uint8)value_137 & (value_138 == 0 && (value_136 & 0x80u) != 0)) == 1 &&
                                                (*(uint64 *)GAME_EBBBB08) != 4)
                                                (*(uint64 *)GAME_EBBBB08) = 4;
                                            main_loop_int_302910 = value_138;
                                        LABEL_606:
                                            value_154 = 0;
                                            if ((uint32)(menu_frame_counter - menu_open_changed_frame) <= 4 &&
                                                (game_blocking_state_flags & 0x1D) == 0)
                                                value_154 = forced_values_source + 1;
                                            forced_values_source = value_154;
                                            game_global_pointer_4 = read_game_global_pointer(GAME_EB6F510);
                                            if (game_global_pointer_4) {
                                                value_155 = AT(uint64, game_global_pointer_4, 8);
                                                if ((uint32)is_valid_pointer(value_155)) {
                                                    if (value_155 && (uint8 *)value_155 != &forced_values_copy &&
                                                        are_display_hooks_installed() && !AT(uint8, value_155, 8944) &&
                                                        !AT(uint8, value_155, 8947)) {
                                                        value_156 = value_155 + 7144;
                                                        value_157 = value_155 + 2056;
                                                        value_158 = value_155 + 3752;
                                                        value_521 = value_155;
                                                        pointer_4 = (uint16 *)&data_284180;
                                                        value_159 = 0;
                                                        value_452 = 0;
                                                        value_505 = value_156;
                                                        value_488 = value_157;
                                                        value_479 = value_158;
                                                        while (1) {
                                                            if (value_159 == 11) {
                                                                value_87 = value_475;
                                                                if (value_452) {
                                                                    game_73771C0(value_521, value_479);
                                                                    write_log_line("settings: %u numbers asked for, with a reset",
                                                                                   value_452);
                                                                }
                                                                break;
                                                            }
                                                            is_display_option_on_2 = is_display_option_on(*((uint8 *)pointer_4 + 3));
                                                            byte = read_byte_or_int_field(value_505, pointer_4);
                                                            byte_2 = read_byte_or_int_field(value_488, pointer_4);
                                                            if (is_display_option_on_2) {
                                                                byte_3 = *((uint32 *)pointer_4 + 1);
                                                                if (byte_2 == byte_3)
                                                                    goto LABEL_631;
                                                            } else {
                                                                if (byte_2 == byte)
                                                                    goto LABEL_631;
                                                                byte_3 = byte;
                                                                byte = *((uint32 *)pointer_4 + 1);
                                                            }
                                                            if (byte_2 == byte && (!value_159 || (uint32)forced_values_source >= 0x12D)) {
                                                                if (value_159 <= 1) {
                                                                    write_byte_or_int_field(value_488, pointer_4, byte_3);
                                                                    write_log_line("settings +%x: %u > %u", *pointer_4, byte_2, byte_3);
                                                                } else {
                                                                    if (!value_452)
                                                                        game_4373070(value_479, value_488);
                                                                    ++value_452;
                                                                    write_byte_or_int_field(value_479, pointer_4, byte_3);
                                                                }
                                                            }
                                                        LABEL_631:
                                                            ++value_159;
                                                            pointer_4 += 4;
                                                        }
                                                    }
                                                }
                                            }
                                            is_display_feature_allowed_2 = is_display_feature_allowed(is_display_pad_bit_on);
                                            if (!(is_display_feature_allowed_2 | display_feature_state))
                                                goto LABEL_643;
                                            game_global_pointer_5 = read_game_global_pointer(GAME_C71F240);
                                            if (!game_global_pointer_5)
                                                goto LABEL_643;
                                            value_160 = AT(uint32, game_global_pointer_5, 164);
                                            if (value_160 > 4)
                                                goto LABEL_643;
                                            if (is_display_feature_allowed_2) {
                                                value_160 = 0;
                                                if (!AT(uint32, game_global_pointer_5, 440)) {
                                                LABEL_642:
                                                    display_feature_state = is_display_feature_allowed_2;
                                                LABEL_643:
                                                    is_display_feature_allowed_3 = is_display_feature_allowed(is_weather_pad_bit_one);
                                                    sync_saved_float_values(&main_loop_data_2c14b0, 3, &main_loop_data_2c14bc, 1u,
                                                                            &main_loop_data_302918, is_display_feature_allowed_3);
                                                    is_display_feature_allowed_4 = is_display_feature_allowed(is_weather_pad_bit_two);
                                                    sync_saved_float_values(&main_loop_data_2c14c0, 4, &main_loop_data_2c14d0, 6u,
                                                                            &main_loop_data_30297c, is_display_feature_allowed_4);
                                                    if (!is_menu_open || menu_page_number != 69 || !int_2f3ae0 ||
                                                        main_loop_int_2cb9a4 == hotkey_toggle_value &&
                                                            (uint32)(menu_frame_counter - main_loop_int_3029e4) < 0xF) {
                                                        goto LABEL_689;
                                                    }
                                                    current_catalog_list_mode = catalog_list_mode;
                                                    current_hotkey_toggle_value = hotkey_toggle_value;
                                                    main_loop_int_2cb9a4 = hotkey_toggle_value;
                                                    main_loop_int_3029e4 = menu_frame_counter;
                                                    game_global_pointer_6 = read_game_global_pointer(GAME_EB69488);
                                                    value_161 = 0;
                                                    value_162 = 0;
                                                    if (game_global_pointer_6)
                                                        value_162 = AT(uint32, game_global_pointer_6, 12);
                                                    value_163 = 0;
                                                    value_466 = value_162;
                                                    while (value_161 != value_162) {
                                                        vehicle_pool_entry = get_vehicle_pool_entry(value_161);
                                                        if (!vehicle_pool_entry)
                                                            goto LABEL_681;
                                                        value_164 = AT(uint64, vehicle_pool_entry, 208);
                                                        value_165 = AT(uint32, vehicle_pool_entry, 256);
                                                        value_480 = AT(uint32, vehicle_pool_entry, 216);
                                                        value_506 = value_164;
                                                        distance_squared = get_distance_squared_from_stored(*(float *)&value_164,
                                                                                                            *((float *)&value_164 + 1));
                                                        vector_1.m128_u64[0] = v_cmpeqss((Vec128)0, (Vec128)(uint32)value_506).m128_u64[0] &
                                                                               v_cmpeqss((Vec128)0, (Vec128)HIGH32(value_164)).m128_u64[0];
                                                        if ((vector_1.m128_i8[0] & 1) != 0)
                                                            goto LABEL_681;
                                                        vector_1.m128_u64[0] = 1091567616;
                                                        if (distance_squared < 9.0)
                                                            goto LABEL_681;
                                                        if ((int)current_hotkey_toggle_value <= 3) {
                                                            current_animation_name = get_current_animation_name(value_165);
                                                            if (current_animation_name) {
                                                                for (i10 = 0;; ++i10) {
                                                                    text_19 = (&(
                                                                        &main_loop_pointer_23eec0)[5 * current_hotkey_toggle_value])[i10];
                                                                    if (!text_19)
                                                                        break;
                                                                    for (i11 = current_animation_name;; i11 += -(value_169 == 0) + 1) {
                                                                        value_169 = *i11;
                                                                        if (!*i11)
                                                                            break;
                                                                        for (i12 = 0;; ++i12) {
                                                                            value_170 = text_19[i12];
                                                                            value_171 = (uint8)i11[i12];
                                                                            if (!value_170)
                                                                                break;
                                                                            if ((uint8)value_171 != value_170)
                                                                                goto LABEL_677;
                                                                        }
                                                                        if (!i11[i12] || value_171 == 95)
                                                                            goto LABEL_656;
                                                                    LABEL_677:
                                                                        while (value_169 && value_169 != 95)
                                                                            value_169 = *++i11;
                                                                    }
                                                                }
                                                            }
                                                        LABEL_681:
                                                            value_167 = value_163;
                                                            goto LABEL_685;
                                                        }
                                                    LABEL_656:
                                                        value_453 = value_165;
                                                        value_166 = 40;
                                                        if (value_163 < 40)
                                                            value_166 = (uint32)value_163;
                                                        value_167 = value_163 + (value_163 < 40);
                                                        value_168 = value_166 << 32;
                                                        pointer_5 = (float *)(position_record_list + 16 * value_166);
                                                        current_position_record_list = position_record_list;
                                                        while ((int)value_166 > 0) {
                                                            vector_1.m128_u64[0] = *((uint32 *)pointer_5 - 3);
                                                            vector_1.m128_f32[0] =
                                                                get_distance_squared_from_stored(vector_1.m128_f32[0], *(pointer_5 - 2));
                                                            if (vector_1.m128_f32[0] <= distance_squared) {
                                                                if (value_166 > 0x27)
                                                                    goto LABEL_684;
                                                                break;
                                                            }
                                                            if (value_166 <= 0x27)
                                                                *(uint128 *)pointer_5 = *((uint128 *)pointer_5 - 1);
                                                            --value_166;
                                                            pointer_5 -= 4;
                                                            value_168 -= 0x100000000LL;
                                                        }
                                                        vector_1.m128_u64[0] = value_506;
                                                        value_172 = value_168 >> 28;
                                                        AT(uint32, current_position_record_list, value_172) = value_453;
                                                        *(uint64 *)(current_position_record_list + value_172 + 4) = value_506;
                                                        *(uint32 *)(current_position_record_list + value_172 + 12) = value_480;
                                                    LABEL_684:
                                                        value_162 = value_466;
                                                    LABEL_685:
                                                        ++value_161;
                                                        value_163 = value_167;
                                                    }
                                                    catalog_list_mode = value_163;
                                                    current_game_native_call_count = &game_native_call_count;
                                                    if (value_163 == current_catalog_list_mode)
                                                        current_game_native_call_count = &option_change_revision;
                                                    ++*current_game_native_call_count;
                                                    value_87 = value_475;
                                                LABEL_689:
                                                    if ((menu_frame_counter & 7) == 0) {
                                                        game_global_pointer_7 = read_game_global_pointer(GAME_B41FD50);
                                                        if (game_global_pointer_7) {
                                                            game_global_pointer_8 = game_global_pointer_7;
                                                            if (main_loop_int_2f6504 && !integrity_block_frame) {
                                                                vector_1.m128_u64[0] = 1105199104;
                                                                amount_1 = 0.039999999;
                                                                value_173 = 1;
                                                                amount_39 = 0.02;
                                                                *(float *)&value_174 = 14.0;
                                                            } else {
                                                                vector_1.m128_u64[0] = 1096810496;
                                                                amount_1 = 0.02;
                                                                value_173 = 0;
                                                                amount_39 = 0.039999999;
                                                                *(float *)&value_174 = 28.0;
                                                            }
                                                            value_481 = vector_1.m128_i32[0];
                                                            amount_28 = *(float *)&value_174;
                                                            value_522 = game_global_pointer_7 + 160;
                                                            game_401050(game_global_pointer_7 + 160);
                                                            value_175 = AT(uint32, game_global_pointer_8, 40);
                                                            if (value_175 && (value_176 = AT(uint64, game_global_pointer_8, 32),
                                                                              (uint32)is_valid_pointer(value_176))) {
                                                                for (i13 = (int64 *)(value_176 + 8LL * (0x23 % value_175));;
                                                                     i13 = (int64 *)(value_177 + 40)) {
                                                                    value_177 = *i13;
                                                                    if (!(uint32)is_valid_pointer(value_177) || *(uint32 *)value_177 == 35)
                                                                        break;
                                                                }
                                                            } else {
                                                                value_177 = 0;
                                                            }
                                                            if ((uint32)is_valid_pointer(value_177))
                                                                value_178 = AT(uint64, value_177, 8);
                                                            else
                                                                value_178 = 0;
                                                            value_179 = 0;
                                                            while (2) {
                                                                if (!(uint32)is_valid_pointer(value_178) || value_179 >= 0x40) {
                                                                    game_401000(value_522);
                                                                    value_87 = value_475;
                                                                    goto LABEL_740;
                                                                }
                                                                if (*(uint64 *)(value_178 - 696) != GAME_A7C8740)
                                                                    goto LABEL_724;
                                                                int_3029e8 = menu_frame_counter;
                                                                if (value_178 - 696 == main_loop_long_3029f0 &&
                                                                    main_loop_int_3029f8 == value_173) {
                                                                    pointer_6 = (float *)(value_178 + 244);
                                                                } else {
                                                                    main_loop_long_3029f0 = value_178 - 696;
                                                                    main_loop_int_3029f8 = value_173;
                                                                    pointer_6 = (float *)(value_178 + 244);
                                                                    write_log_line("wide map %x on %x zoomMin %x isoMin %x fov %x floor %x",
                                                                                   value_178 - 696, value_173, AT(uint32, value_178, 244),
                                                                                   AT(uint32, value_178, 420), AT(uint32, value_178, 376),
                                                                                   AT(uint32, value_178, 252));
                                                                }
                                                                if (*pointer_6 == amount_1)
                                                                    *pointer_6 = amount_39;
                                                                if (AT(float, value_178, 420) == amount_1)
                                                                    AT(float, value_178, 420) = amount_39;
                                                                if (AT(float, value_178, 376) == amount_28)
                                                                    AT(uint32, value_178, 376) = value_481;
                                                                if (*(float *)(value_178 - 112) == amount_28)
                                                                    *(uint32 *)(value_178 - 112) = value_481;
                                                                vector_1.m128_u64[0] = AT(uint32, value_178, 420);
                                                                if (vector_1.m128_f32[0] != amount_39) {
                                                                LABEL_724:
                                                                    value_178 = AT(uint64, value_178, 24);
                                                                    ++value_179;
                                                                    continue;
                                                                }
                                                                break;
                                                            }
                                                            vector_1.m128_u64[0] = AT(uint32, value_178, 252);
                                                            if (value_173) {
                                                                if (vector_1.m128_f32[0] != 0.039999999)
                                                                    goto LABEL_724;
                                                                value_180 = *(uint64 *)(value_178 - 248);
                                                                if (value_180) {
                                                                    if (!(uint32)is_valid_pointer(*(uint64 *)(value_178 - 248)))
                                                                        goto LABEL_724;
                                                                    value_459 = AT(uint64, value_180, 109624);
                                                                    if (!(uint32)is_valid_pointer(value_459))
                                                                        goto LABEL_724;
                                                                    value_460 = AT(uint64, value_459, 104896);
                                                                    if (!(uint32)is_valid_pointer(value_460))
                                                                        goto LABEL_724;
                                                                    value_461 = AT(uint64, value_460, 32);
                                                                    if (!(uint32)is_valid_pointer(value_461))
                                                                        goto LABEL_724;
                                                                    vector_1 = (Vec128) * (uint32 *)((char *)0x19A4CLL + value_180);
                                                                    vector_3 = (Vec128)AT(uint32, value_461, 4);
                                                                    vector_1.m128_i32[1] = AT(uint32, value_180, 105040);
                                                                    vector_3.m128_i32[1] = AT(uint32, value_461, 8);
                                                                    vector_1.m128_u64[0] = v_divps(vector_1, vector_3).m128_u64[0];
                                                                    vector_1.m128_i32[0] = maxf(vector_1.m128_f32[0], vector_1.m128_f32[1]);
                                                                    if (vector_1.m128_f32[0] >= 1.0e30)
                                                                        goto LABEL_724;
                                                                } else {
                                                                    vector_1.m128_i32[0] = 0;
                                                                }
                                                                amount_2 = maxf(amount_39, vector_1.m128_f32[0]);
                                                                vector_1.m128_u64[0] = LOW32(amount_39);
                                                                vector_1.m128_f32[0] = amount_2;
                                                            } else {
                                                                value_181 = vector_1.m128_f32[0] >= 0.039999999;
                                                                vector_1.m128_u64[0] = 1025758986;
                                                                if (value_181)
                                                                    goto LABEL_724;
                                                            }
                                                            AT(uint32, value_178, 252) = vector_1.m128_i32[0];
                                                            goto LABEL_724;
                                                        }
                                                    }
                                                LABEL_740:
                                                    value_182 = (*(uint64 *)GAME_EB99610);
                                                    value_183 = main_loop_int_3029fc;
                                                    game_global_pointer_9 = read_game_global_pointer(GAME_C71E808);
                                                    value_184 = HIGH32(main_loop_int_2f64f8);
                                                    main_loop_int_3029fc = value_182;
                                                    if (HIGH32(main_loop_int_2f64f8)) {
                                                        game_global_pointer_10 = (uint32 *)game_global_pointer_9;
                                                        if ((uint32)is_valid_pointer(game_global_pointer_9) &&
                                                            game_global_pointer_10[473] == 2 && !game_global_pointer_10[297]) {
                                                            *(uint64 *)buffer_1 = game_global_pointer_10 + 298;
                                                            *(uint64 *)&buffer_1[8] = game_global_pointer_10 + 303;
                                                            value_185 = game_global_pointer_10[296];
                                                            clamp_window_after_margin_2 =
                                                                clamp_window_after_margin(value_182, value_183, value_185);
                                                            value_186 = 0;
                                                            game_global_pointer_10[296] = clamp_window_after_margin_2 + value_185;
                                                            while (value_186 != 2) {
                                                                pointer_7 = *(uint32 **)&buffer_1[8 * value_186];
                                                                if (*pointer_7)
                                                                    *pointer_7 += clamp_window_after_margin_2;
                                                                ++value_186;
                                                            }
                                                            value_184 = HIGH32(main_loop_int_2f64f8);
                                                        }
                                                    } else {
                                                        value_184 = 0;
                                                    }
                                                    value_187 = (*(uint64 *)GAME_EB99610);
                                                    value_489 = main_loop_int_302a00;
                                                    value_188 = (*(uint64 *)GAME_E0EC6E8) + 3600 * (*(uint64 *)GAME_E0EC6E0) +
                                                                60 * (*(uint64 *)GAME_E0EC6E4);
                                                    value_189 = (*(uint64 *)GAME_EB99610) - main_loop_int_302a04;
                                                    main_loop_int_302a04 = (*(uint64 *)GAME_EB99610);
                                                    value_507 = (value_188 - main_loop_int_302a08 + 86400) % 0x15180u;
                                                    main_loop_int_3030c4 = value_189;
                                                    value_190 = main_loop_int_2f64f8 | value_184;
                                                    if (value_190 | (uint32)is_menu_input_blocked() &&
                                                        ((game_blocking_state_flags & 5) != 0 || (*(uint64 *)GAME_C759740) == 6 ||
                                                         (*(uint64 *)GAME_C45D768) > 0))
                                                        goto LABEL_757;
                                                    main_loop_int_302a00 = value_187;
                                                    main_loop_int_302a08 = value_188;
                                                    game_global_pointer_11 = read_game_global_pointer(GAME_EBC5210);
                                                    game_global_pointer_12 = read_game_global_pointer(GAME_EBC5248);
                                                    value_191 = HIGH32(main_loop_int_2f64f8) | main_loop_int_2f64f8;
                                                    game_global_pointer_13 = game_global_pointer_12;
                                                    if (!(value_191 | (uint32)is_menu_input_blocked()) || (*(uint64 *)GAME_B3AD5F0) ||
                                                        !(*(uint64 *)GAME_AFC28C8) || !game_global_pointer_11 ||
                                                        heap_range_start != game_global_pointer_11 ||
                                                        heap_range_size != game_global_pointer_13) {
                                                        heap_range_start = game_global_pointer_11;
                                                        heap_range_size = game_global_pointer_13;
                                                        main_loop_long_3030b8 = 0;
                                                        main_loop_long_3030c8 = 0;
                                                        pad_hook_next_run_at = menu_frame_counter;
                                                        goto LABEL_757;
                                                    }
                                                    value_197 = pad_hook_next_run_at - menu_frame_counter;
                                                    value_198 = main_loop_long_3030b8;
                                                    if (main_loop_long_3030b8 ||
                                                        value_197 > 0 && ((uint32)value_197 < 0x1F || !(uint32)is_menu_input_blocked())) {
                                                        value_199 = value_198 != 0;
                                                        goto LABEL_1208;
                                                    }
                                                    game_global_pointer_14 = read_game_global_pointer(GAME_C71FCD8);
                                                    value_287 = 0;
                                                    pointer_20 = (uint16 *)&main_loop_data_2c14ec;
                                                    value_288 = 0;
                                                    game_global_pointer_16 = game_global_pointer_14;
                                                    while (2) {
                                                        if (value_288 != 18) {
                                                            if ((uint32)value_288 == 17) {
                                                                is_menu_input_blocked_2 = is_menu_input_blocked();
                                                                game_global_pointer_14 = game_global_pointer_16;
                                                                if (is_menu_input_blocked_2)
                                                                    goto LABEL_1194;
                                                            } else {
                                                                if ((uint32)value_288 == 16) {
                                                                    if (!(uint32)main_loop_int_2f64f8)
                                                                        goto LABEL_1199;
                                                                } else if (!HIGH32(main_loop_int_2f64f8)) {
                                                                    goto LABEL_1199;
                                                                }
                                                            LABEL_1194:
                                                                if (value_288 == 17 || ((1LL << value_288) & 0x20180) == 0 ||
                                                                    game_global_pointer_14 && AT(uint8, game_global_pointer_14, 405)) {
                                                                    hashed_record_entry =
                                                                        find_hashed_record_entry(*((uint32 *)pointer_20 - 1), *pointer_20,
                                                                                                 *(uint64 *)(pointer_20 - 6));
                                                                    game_global_pointer_14 = game_global_pointer_16;
                                                                LABEL_1200:
                                                                    main_loop_data_302a10[value_288++ + 192] = hashed_record_entry;
                                                                    pointer_20 += 16;
                                                                    value_287 |= hashed_record_entry != 0;
                                                                    continue;
                                                                }
                                                            }
                                                        LABEL_1199:
                                                            hashed_record_entry = 0;
                                                            goto LABEL_1200;
                                                        }
                                                        break;
                                                    }
                                                    value_289 = 150;
                                                    if (!HIGH32(main_loop_long_3030c8))
                                                        value_289 = 30;
                                                    value_87 = value_475;
                                                    value_199 = value_287 != 0;
                                                    pad_hook_next_run_at = menu_frame_counter + value_289;
                                                LABEL_1208:
                                                    value_290 = value_187 - value_489;
                                                    if (value_187 < value_489 || game_global_pointer_13 < 0x10000 ||
                                                        game_global_pointer_13 > 0x8000000 ||
                                                        !value_199 && (uint32)main_loop_long_3030c8 == 0)
                                                        goto LABEL_757;
                                                    value_523 = value_199;
                                                    game_164D160(&current_hook_pad_read_main_tick_3, 2);
                                                    game_164C990();
                                                    i14 = value_507;
                                                    main_loop_long_3030a0 =
                                                        find_hashed_record_entry(0x8D17348u, 0x4DEBu, 0xAE6F955DF5893D4BLL);
                                                    HIGH32(main_loop_long_3030c8) = 0;
                                                    value_539 = value_290 + 500;
                                                    if (value_507 >= 0xE11)
                                                        i14 = 0;
                                                    value_291 = value_290 + 200;
                                                    value_512 = i14;
                                                    value_545 = value_290 + 200;
                                                    value_292 = 0;
                                                    value_468 = 24;
                                                LABEL_1215:
                                                    value_482 = value_292;
                                                    value_293 = (int64)&main_loop_data_302a10[3 * (uint32)value_292];
                                                    pointer_34 = (Vec128 *)value_293;
                                                    while (2) {
                                                        value_294 = main_loop_long_3030c8;
                                                        if ((int)value_292 < (int)main_loop_long_3030c8) {
                                                            value_295 = AT(int, value_293, 20);
                                                            if (value_295 == 17) {
                                                                is_menu_input_blocked_3 = is_menu_input_blocked();
                                                                value_293 = (int64)pointer_34;
                                                                value_292 = value_482;
                                                                if (!is_menu_input_blocked_3)
                                                                    goto LABEL_1226;
                                                            } else if ((uint32)value_295 == 16) {
                                                                if (!(uint32)main_loop_int_2f64f8)
                                                                    goto LABEL_1226;
                                                            } else if (!HIGH32(main_loop_int_2f64f8)) {
                                                            LABEL_1226:
                                                                LOW32(main_loop_long_3030c8) = value_294 - 1;
                                                                value_296 = 3 * (value_294 - 1LL);
                                                                value_291 = main_loop_data_302a10[value_296 + 2];
                                                                AT(uint64, value_293, 16) = value_291;
                                                                vector_1 = *(Vec128 *)&main_loop_data_302a10[value_296];
                                                                *(Vec128 *)value_293 = vector_1;
                                                                pad_hook_next_run_at = menu_frame_counter;
                                                                continue;
                                                            }
                                                            text_31 = (char *)&main_loop_data_2c14e0 + 32 * value_295;
                                                            i14 = *((uint32 *)text_31 + 2);
                                                            hashed_record_entry_2 =
                                                                find_hashed_record_entry(i14, *((uint16 *)text_31 + 6), *(uint64 *)text_31);
                                                            value_293 = (int64)pointer_34;
                                                            value_292 = value_482;
                                                            if (hashed_record_entry_2) {
                                                                i14 = pointer_34->m128_u64[0];
                                                                if (*(uint64 *)pointer_34->m128_u64[0] == hashed_record_entry_2) {
                                                                    pointer_36 = (uint32 *)pointer_34->m128_u64[0];
                                                                    if ((uint32)value_295 == 17) {
                                                                        i14 += 72LL;
                                                                        valid_heap_pointer = read_valid_heap_pointer((int64 *)i14);
                                                                        if (valid_heap_pointer) {
                                                                            value_298 = value_468;
                                                                            if (AT(uint8, valid_heap_pointer, 40) != 5) {
                                                                                pointer_21 = 0;
                                                                                goto LABEL_1282;
                                                                            }
                                                                            if (main_loop_int_2f4708) {
                                                                                value_299 = *((uint32 *)text_31 + 5);
                                                                                value_300 = *(uint32 *)((char *)pointer_36 + value_299);
                                                                                if (value_300 >= main_loop_int_2f4708) {
                                                                                    current_menu_input_block_value = menu_input_block_value;
                                                                                    if (!menu_input_block_value) {
                                                                                        current_menu_input_block_value =
                                                                                            *(uint32 *)((char *)pointer_36 + value_299);
                                                                                        menu_input_block_value =
                                                                                            current_menu_input_block_value;
                                                                                    }
                                                                                    if ((uint32)(value_300 -
                                                                                                 current_menu_input_block_value) <= 0x7530)
                                                                                        *(uint32 *)((char *)pointer_36 + value_299) =
                                                                                            current_menu_input_block_value +
                                                                                            get_script_time_offset();
                                                                                    goto LABEL_1307;
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        if ((uint32)value_295 == 16) {
                                                                            value_297 = *((uint32 *)text_31 + 5);
                                                                            value_298 = value_468;
                                                                            vector_1.m128_u64[0] = AT(uint32, i14, value_297);
                                                                            if (vector_1.m128_f32[0] > 0.0)
                                                                                pad_hook_next_run_at = menu_frame_counter;
                                                                            if (vector_1.m128_f32[0] > 50.0) {
                                                                                pointer_21 = 0;
                                                                                if (vector_1.m128_f32[0] <= 100.0) {
                                                                                    AT(uint32, i14, value_297) = 1112014848;
                                                                                    goto LABEL_1279;
                                                                                }
                                                                            LABEL_1282:
                                                                                pointer_34->m128_u64[1] = (uint64)pointer_21;
                                                                                value_291 = pointer_21 != 0;
                                                                                value_292 = value_482 + 1;
                                                                                HIGH32(main_loop_long_3030c8) |= value_291;
                                                                                value_468 = value_298 + 24;
                                                                                goto LABEL_1215;
                                                                            }
                                                                        LABEL_1279:
                                                                            pointer_21 = 0;
                                                                            goto LABEL_1282;
                                                                        }
                                                                        i14 = GAME_C71FCD8;
                                                                        game_global_pointer_15 = read_game_global_pointer(GAME_C71FCD8);
                                                                        value_301 = -1;
                                                                        if (game_global_pointer_15)
                                                                            value_301 = AT(uint32, game_global_pointer_15, 372);
                                                                        pointer_22 = pointer_36;
                                                                        vector_1.m128_u64[0] = 0;
                                                                        memset(buffer_1, 0, 24);
                                                                        if (value_295 - 3 >= 0xF) {
                                                                            if (*(uint32 *)((char *)pointer_36 +
                                                                                            *((uint16 *)text_31 + 7)) == 5) {
                                                                                value_536 = value_301;
                                                                                if (*(uint32 *)((char *)pointer_36 +
                                                                                                *((uint16 *)text_31 + 8)) -
                                                                                        value_489 + 500 <=
                                                                                    value_539) {
                                                                                    value_535 = 1LL << value_295;
                                                                                    goto LABEL_1250;
                                                                                }
                                                                            }
                                                                        } else {
                                                                            value_535 = 1LL << value_295;
                                                                            value_302 = 248824;
                                                                            if (_bittest64(&value_302, value_295)) {
                                                                                value_536 = value_301;
                                                                                goto LABEL_1250;
                                                                            }
                                                                            i14 = (uint64)pointer_36 + *((uint16 *)text_31 + 8);
                                                                            valid_heap_pointer_4 = read_valid_heap_pointer((int64 *)i14);
                                                                            if (valid_heap_pointer_4) {
                                                                                pointer_22 = pointer_36;
                                                                                value_536 = value_301;
                                                                                if (AT(uint32, valid_heap_pointer_4, 168) != value_301) {
                                                                                    value_87 = value_475;
                                                                                    value_298 = value_468;
                                                                                    goto LABEL_1279;
                                                                                }
                                                                            LABEL_1250:
                                                                                value_303 = main_loop_long_3030a0;
                                                                                for (i14 = 0; i14 != 3; ++i14) {
                                                                                    value_304 = *(uint32 *)&text_31[4 * i14 + 20];
                                                                                    if (!value_304)
                                                                                        break;
                                                                                    valid_heap_pointer_2 = (int64)pointer_22;
                                                                                    if (HIGH16(value_304)) {
                                                                                        valid_heap_pointer_2 = read_valid_heap_pointer(
                                                                                            (int64 *)((char *)pointer_22 +
                                                                                                      HIGH16(value_304)));
                                                                                        pointer_22 = pointer_36;
                                                                                    }
                                                                                    if (valid_heap_pointer_2) {
                                                                                        pointer_23 = (int64 *)((uint16)value_304 +
                                                                                                               valid_heap_pointer_2);
                                                                                        if ((value_535 & 0x4878) != 0) {
                                                                                            valid_heap_pointer_3 =
                                                                                                read_valid_heap_pointer(pointer_23);
                                                                                            if (value_303 != 0 &&
                                                                                                valid_heap_pointer_3 != 0) {
                                                                                                if (*(uint64 *)valid_heap_pointer_3 ==
                                                                                                    value_303) {
                                                                                                    value_305 =
                                                                                                        AT(uint32, valid_heap_pointer_3, 8);
                                                                                                    pointer_23 =
                                                                                                        (int64 *)(valid_heap_pointer_3 +
                                                                                                                  12);
                                                                                                    if ((value_305 & 3) != 1)
                                                                                                        pointer_23 = 0;
                                                                                                } else {
                                                                                                    pointer_23 = 0;
                                                                                                }
                                                                                                pointer_22 = pointer_36;
                                                                                            } else {
                                                                                                pointer_22 = pointer_36;
                                                                                                pointer_23 = 0;
                                                                                            }
                                                                                        }
                                                                                    } else {
                                                                                        pointer_23 = 0;
                                                                                    }
                                                                                    *(uint64 *)&buffer_1[8 * i14] = pointer_23;
                                                                                }
                                                                                pointer_24 = *(int **)buffer_1;
                                                                                value_87 = value_475;
                                                                                value_298 = value_468;
                                                                                if (!*(uint64 *)buffer_1) {
                                                                                    if ((value_535 & 0x4878) == 0)
                                                                                        goto LABEL_1279;
                                                                                    pointer_24 = *(int **)&buffer_1[8];
                                                                                    pointer_21 = 0;
                                                                                    if (!*(uint64 *)&buffer_1[8])
                                                                                        goto LABEL_1282;
                                                                                }
                                                                                value_306 = *pointer_24;
                                                                                if (!*pointer_24)
                                                                                    goto LABEL_1279;
                                                                                value_307 = 0;
                                                                                while (value_468 != value_307 * 8 + 24) {
                                                                                    is_game_state_four_2 =
                                                                                        main_loop_data_302a10[value_307 + 1] ==
                                                                                        (uint64)pointer_24;
                                                                                    value_307 += 3;
                                                                                    if (is_game_state_four_2)
                                                                                        goto LABEL_1279;
                                                                                }
                                                                                if (value_295 - 7 > 2) {
                                                                                    clamp_window_after_margin_3 = 0;
                                                                                    if ((uint32)value_295 == 15) {
                                                                                        value_310 = pointer_36[231];
                                                                                        if (value_310 <= 0)
                                                                                            goto LABEL_1307;
                                                                                        value_311 = pointer_36[232];
                                                                                        if (value_310 > value_311)
                                                                                            goto LABEL_1307;
                                                                                        value_312 = pointer_36[233];
                                                                                        if (value_311 > value_312)
                                                                                            goto LABEL_1307;
                                                                                        value_313 = pointer_36[234] >= value_312 &&
                                                                                                    pointer_36[234] - value_312 < 86401;
                                                                                        clamp_window_after_margin_3 = value_512;
                                                                                        if (!value_313)
                                                                                            goto LABEL_1307;
                                                                                    }
                                                                                    for (i15 = 0; i15 != 3; ++i15) {
                                                                                        pointer_25 = *(uint32 **)&buffer_1[8 * i15];
                                                                                        if (pointer_25) {
                                                                                            value_309 = *pointer_25;
                                                                                            if (*pointer_25) {
                                                                                                if ((uint32)value_295 != 15 &&
                                                                                                    ((value_535 & 0x4878) != 0 ||
                                                                                                     i15 == 0)) {
                                                                                                    if (value_187 <= value_489 ||
                                                                                                        (clamp_window_after_margin_3 =
                                                                                                             value_187 - value_489,
                                                                                                         value_309 <= value_187)) {
                                                                                                        i14 = value_187;
                                                                                                        value_462 = *pointer_25;
                                                                                                        clamp_window_after_margin_3 =
                                                                                                            clamp_window_after_margin(
                                                                                                                value_187, value_489,
                                                                                                                value_309);
                                                                                                        value_309 = value_462;
                                                                                                    }
                                                                                                }
                                                                                                *pointer_25 =
                                                                                                    clamp_window_after_margin_3 + value_309;
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                LABEL_1290:
                                                                                    pointer_21 = pointer_24;
                                                                                } else {
                                                                                    if (value_306 > 0 && (uint32)(value_306 - value_536 -
                                                                                                                  501) >= 0xFFFFFC17) {
                                                                                        if (!pointer_34->m128_u64[1] ||
                                                                                            (value_308 = pointer_34[1].m128_i32[0],
                                                                                             value_308 - value_306 + 100 > value_545)) {
                                                                                            pointer_34[1].m128_i32[0] = value_306;
                                                                                            value_308 = value_306;
                                                                                        }
                                                                                        *pointer_24 = main_loop_int_3030c4 + value_308;
                                                                                        goto LABEL_1290;
                                                                                    }
                                                                                LABEL_1307:
                                                                                    pointer_21 = 0;
                                                                                }
                                                                                value_87 = value_475;
                                                                            LABEL_1281:
                                                                                value_298 = value_468;
                                                                                goto LABEL_1282;
                                                                            }
                                                                        }
                                                                    }
                                                                    pointer_21 = 0;
                                                                    goto LABEL_1281;
                                                                }
                                                            }
                                                            goto LABEL_1226;
                                                        }
                                                        break;
                                                    }
                                                    if (value_523) {
                                                        value_314 = main_loop_long_3030b8;
                                                        value_315 = -1;
                                                        pointer_26 = 0;
                                                        for (i16 = 0; i16 != 18; ++i16) {
                                                            value_316 = main_loop_data_302a10[i16 + 192];
                                                            value_292 = value_315;
                                                            value_293 = (int64)pointer_26;
                                                            if (value_316 < value_315)
                                                                value_292 = main_loop_data_302a10[i16 + 192];
                                                            if (value_316 > (uint64)pointer_26)
                                                                value_293 = main_loop_data_302a10[i16 + 192];
                                                            if (value_316) {
                                                                pointer_26 = (Vec128 *)value_293;
                                                                value_315 = value_292;
                                                            }
                                                        }
                                                        i14 = heap_range_size - 1792;
                                                        value_513 = value_315;
                                                        if (main_loop_long_3030b8 + 0x100000 < (uint64)(heap_range_size - 1792))
                                                            i14 = main_loop_long_3030b8 + 0x100000;
                                                        text_32 = (char *)pointer_26 - value_315;
                                                        value_495 = i14;
                                                        text_33 = text_32;
                                                        while (value_314 < i14) {
                                                            value_319 = AT(uint64, heap_range_start, value_314);
                                                            if (value_319 - value_315 <= (uint64)text_32) {
                                                                value_320 = 0;
                                                                value_321 = value_294;
                                                                value_322 = 0;
                                                                while (value_320 <= 0x11 && value_321 <= 63) {
                                                                    if (value_319 == main_loop_data_302a10[value_320 + 192]) {
                                                                        value_293 = value_322;
                                                                        value_292 = (uint32)value_321;
                                                                        value_323 = value_314 + heap_range_start;
                                                                        if (value_322 > value_321)
                                                                            value_292 = (uint32)value_322;
                                                                        pointer_27 = &main_loop_data_302a10[3 * value_322];
                                                                        while (value_293 < value_321) {
                                                                            if (*pointer_27 == value_323) {
                                                                                value_292 = (uint32)value_293;
                                                                                break;
                                                                            }
                                                                            ++value_293;
                                                                            pointer_27 += 3;
                                                                        }
                                                                        if ((uint32)value_292 == value_321) {
                                                                            value_325 = 3LL * value_321;
                                                                            value_293 = value_320;
                                                                            main_loop_data_302a10[value_325] = value_323;
                                                                            main_loop_data_302a10[value_325 + 1] = 0;
                                                                            LOW32(main_loop_long_3030c8) = value_321 + 1;
                                                                            HIGH32(main_loop_data_302a10[value_325 + 2]) = value_320;
                                                                            write_log_line("freeze: clock %d at heap +%x", value_320,
                                                                                           value_314);
                                                                            value_294 = main_loop_long_3030c8;
                                                                            value_324 = main_loop_long_3030c8;
                                                                        } else {
                                                                            value_324 = value_321;
                                                                            value_321 = value_292;
                                                                        }
                                                                    } else {
                                                                        value_324 = value_321;
                                                                        value_321 = value_322;
                                                                    }
                                                                    value_322 = value_321;
                                                                    ++value_320;
                                                                    value_321 = value_324;
                                                                }
                                                                value_87 = value_475;
                                                                i14 = value_495;
                                                                value_315 = value_513;
                                                                text_32 = text_33;
                                                            }
                                                            value_314 += 8LL;
                                                        }
                                                        value_291 = 0;
                                                        if (i14 < heap_range_size - 1792)
                                                            value_291 = i14;
                                                        main_loop_long_3030b8 = value_291;
                                                    }
                                                    game_164CE80(i14, value_293, value_292, value_291, main_loop_data_302a10);
                                                    game_164CCA0(&current_hook_pad_read_main_tick_3);
                                                LABEL_757:
                                                    current_menu_shoulder_button_bits = menu_shoulder_button_bits;
                                                    value_192 = int_2ed714;
                                                    int_300028 = ((value_527 & 0x4000) == 0) & (uint8)int_300028;
                                                    int_30002c = ((value_527 & 0x2000) == 0) & (uint8)int_30002c;
                                                    colour_picker_held_buttons &= ~value_527;
                                                    value_193 = 0;
                                                    value_194 = int_2f352c;
                                                    if ((value_527 & 0x50) != 0)
                                                        current_menu_shoulder_button_bits = 0;
                                                    menu_shoulder_button_bits = current_menu_shoulder_button_bits;
                                                    if ((value_527 & 0x50) != 0)
                                                        value_194 = 0;
                                                    int_2f352c = value_194;
                                                    if ((value_527 & 0xA0) != 0)
                                                        value_192 = 0;
                                                    else
                                                        value_193 = int_2f3544;
                                                    int_2ed714 = value_192;
                                                    int_2f3544 = value_193;
                                                    menu_stick_raw_value = AT(uint32, arg_2, 4);
                                                    value_195 = *(uint32 *)arg_2;
                                                    handle_menu_frame((Vec256 *)(value_527 | value_87), value_527,
                                                                      *(double *)vector_1.m128_u64);
                                                    helper_setting_index = 1;
                                                    if (menu_page_number != 143)
                                                        helper_setting_index = (uint32)get_helper_setting_index(menu_page_number) < 0xE;
                                                    header_picture_override = helper_setting_index;
                                                    if (helper_setting_index == is_menu_in_alternate_style) {
                                                        main_loop_int_303574 = menu_frame_counter;
                                                        goto LABEL_798;
                                                    }
                                                    if (is_menu_open) {
                                                        if (picture_loader_shared && AT(uint32, picture_loader_shared, 4096) == 1398032464)
                                                            pointer_8 = (uint32 *)(picture_loader_shared + 4120);
                                                        else
                                                            pointer_8 = 0;
                                                        theme_picture_id = 1212336161;
                                                        if (!helper_setting_index) {
                                                            is_theme_video_wanted_2 = is_theme_video_wanted(0);
                                                            helper_setting_index = 0;
                                                            theme_picture_id = -609068393;
                                                            if (!is_theme_video_wanted_2) {
                                                                theme_picture_id = get_theme_picture_id(0, 0);
                                                                helper_setting_index = 0;
                                                            }
                                                        }
                                                        if (helper_setting_index == 0 && theme_picture_id != -609068393 && pointer_8 != 0 &&
                                                            *pointer_8 == 3) {
                                                            if (!theme_picture_id || pointer_8[2] == theme_picture_id)
                                                                goto LABEL_797;
                                                        } else if (pointer_8 == 0 || theme_picture_id == 0) {
                                                            goto LABEL_797;
                                                        }
                                                        if (*pointer_8 == 2) {
                                                            value_196 = pointer_8[2];
                                                            if (theme_picture_id == -609068393 && value_196 == -609068393) {
                                                                if (!is_shared_video_frame_valid(0) || (int)select_video_frame() >= 0)
                                                                    goto LABEL_797;
                                                            } else if (value_196 == theme_picture_id) {
                                                                goto LABEL_797;
                                                            }
                                                        }
                                                        value_200 = menu_frame_counter - main_loop_int_303574;
                                                        if (value_200 >= (uint32)scale_by_frame_rate(15))
                                                            goto LABEL_797;
                                                    } else {
                                                    LABEL_797:
                                                        is_menu_in_alternate_style = helper_setting_index;
                                                        request_menu_refresh(0x1Fu);
                                                        ++game_native_call_count;
                                                    }
                                                LABEL_798:
                                                    if ((value_87 & 0x10) != 0) {
                                                        value_202 = 0;
                                                        if (is_flight_overlay_wanted && shared_helper_state && !main_loop_int_300034)
                                                            value_202 = !is_menu_open && !is_game_input_blocked && !is_spooner_mode_on &&
                                                                        !game_blocking_state_flags && (value_87 & 0xFFF) == 16;
                                                        value_203 = main_loop_byte_30357c;
                                                        if (!main_loop_byte_30357c) {
                                                            value_203 = 2;
                                                            if (value_202)
                                                                value_203 = 2 - ((int)get_cellphone_ui_state() <= 0);
                                                            main_loop_byte_30357c = value_203;
                                                            main_loop_int_303578 = menu_frame_counter;
                                                        }
                                                        value_201 = 2;
                                                        if (!value_202) {
                                                            pointer_9 = (uint32 *)arg_2;
                                                            goto LABEL_818;
                                                        }
                                                        value_204 = menu_frame_counter - main_loop_int_303578;
                                                        value_181 = value_204 <= (uint32)scale_by_frame_rate(11);
                                                        pointer_9 = (uint32 *)arg_2;
                                                        if (!value_181)
                                                            goto LABEL_818;
                                                        value_205 = value_203 != 1 ? -1 : 0xFFFFFFEF;
                                                    } else {
                                                        if (main_loop_byte_30357c == 1)
                                                            post_sound_or_event_code(18);
                                                        pointer_9 = (uint32 *)arg_2;
                                                        value_201 = 0;
                                                    LABEL_818:
                                                        main_loop_byte_30357c = value_201;
                                                        value_205 = -1;
                                                    }
                                                    *pointer_9 &= value_205;
                                                    current_theme_picture_requested_index = theme_picture_requested_index;
                                                    group_item_id = -1;
                                                    if (is_menu_open && menu_page_number == 193) {
                                                        theme_tab_index = get_theme_tab_index();
                                                        group_item_id = get_group_item_id(theme_tab_index, (uint32)selected_menu_row,
                                                                                          (uint32)menu_sub_tab_index);
                                                    }
                                                    value_508 = value_195;
                                                    value_490 = value_205;
                                                    if (current_theme_picture_requested_index) {
                                                        current_theme_picture_requested_index_2 = current_theme_picture_requested_index;
                                                        if (!is_menu_open)
                                                            goto LABEL_866;
                                                        if ((*(uint64 *)0x9200000800))
                                                            pointer_33 = (uint64 *)((*(uint64 *)0x9200000800) + 14848LL);
                                                        else
                                                            pointer_33 = 0;
                                                        if (picture_loader_shared &&
                                                            AT(uint32, picture_loader_shared, 4096) == 1398032464) {
                                                            value_207 = 1032;
                                                            value_208 = 44;
                                                            for (i17 = 0;; ++i17) {
                                                                if (i17 == 2)
                                                                    goto LABEL_866;
                                                                current_picture_loader_shared = picture_loader_shared;
                                                                if ((uint32)is_theme_video_wanted(i17)) {
                                                                    theme_picture_id_2 = -557141567;
                                                                    if (!i17)
                                                                        theme_picture_id_2 = -609068393;
                                                                } else {
                                                                    theme_picture_id_2 = get_theme_picture_id(i17, 0);
                                                                    if (!theme_picture_id_2)
                                                                        goto LABEL_849;
                                                                }
                                                                if ((*(uint32 *)(current_picture_loader_shared + 4 * value_207 - 8) != 3 ||
                                                                     *(uint32 *)(current_picture_loader_shared + 4 * value_207) !=
                                                                         theme_picture_id_2) &&
                                                                    !(uint32)is_helper_picture_ready(i17)) {
                                                                    if ((uint32)get_theme_picture_id(i17, 0) ||
                                                                        *(uint32 *)(current_picture_loader_shared + 4 * value_207 - 8) !=
                                                                            2 ||
                                                                        *(uint32 *)(current_picture_loader_shared + 4 * value_207) !=
                                                                            theme_picture_id_2 ||
                                                                        is_shared_video_frame_valid(i17) && (int)select_video_frame() < 0) {
                                                                        break;
                                                                    }
                                                                    if (pointer_33 && *pointer_33 == 0x3147504858464748LL) {
                                                                        if (*((uint8 *)pointer_33 + i17 + 206)) {
                                                                            if (LOW32(pointer_33[value_208]) &&
                                                                                (*((uint32 *)pointer_33 + i17 + 110) !=
                                                                                     theme_picture_id_2 ||
                                                                                 !pointer_33[i17 + 53]))
                                                                                break;
                                                                        } else if (*((uint32 *)pointer_33 + i17 + 74) !=
                                                                                       theme_picture_id_2 ||
                                                                                   *((uint32 *)pointer_33 + i17 + 49) ||
                                                                                   !pointer_33[i17 + 20]) {
                                                                            break;
                                                                        }
                                                                    }
                                                                }
                                                            LABEL_849:
                                                                value_207 += 7;
                                                                value_208 += 6;
                                                            }
                                                        }
                                                        value_209 = menu_frame_counter - main_loop_int_303580;
                                                        if (value_209 >= (uint32)scale_by_frame_rate(45))
                                                        LABEL_866:
                                                            apply_theme_gui_preset(current_theme_picture_requested_index_2 - 1);
                                                    } else {
                                                        if (group_item_id != main_loop_int_303588) {
                                                            main_loop_int_303588 = group_item_id;
                                                            main_loop_int_303584 = menu_frame_counter;
                                                        }
                                                        main_loop_int_303580 = menu_frame_counter;
                                                        if (group_item_id >= 0 &&
                                                            (is_menu_in_alternate_style ||
                                                             (selected_theme_id = get_selected_theme_id(),
                                                              !(uint32)is_video_theme_index(selected_theme_id))) &&
                                                            can_capture_photo_theme()) {
                                                            if (group_item_id != (uint32)get_selected_theme_id()) {
                                                                if ((uint32)theme_has_picture((uint32)group_item_id)) {
                                                                    if (!is_theme_picture_change_pending) {
                                                                        value_206 = menu_frame_counter - main_loop_int_303584;
                                                                        if (value_206 >= (uint32)scale_by_frame_rate(4))
                                                                            header_picture_index = group_item_id + 1;
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            header_picture_index = 0;
                                                        }
                                                    }
                                                    value_210 = value_475;
                                                    value_211 = value_475 & value_490;
                                                    if (is_menu_shutting_down || integrity_failure_code ||
                                                        !is_menu_open && is_recent_activity_flag_set())
                                                        pointer_10 = 0;
                                                    else
                                                        pointer_10 = (uint8 *)arg_2;
                                                    value_212 = main_loop_int_30358c;
                                                    main_loop_int_303590 &= value_211;
                                                    main_loop_int_30358c = value_475 & value_490;
                                                    if (!pointer_10 || !is_emote_file_loaded || is_menu_open || is_menu_hidden_by_layout ||
                                                        is_game_input_blocked || integrity_block_frame || !int_2d1184 ||
                                                        is_menu_shutting_down || game_blocking_state_flags ||
                                                        (emote_count = get_emote_count(), emote_count <= 0) ||
                                                        (value_317 = emote_count, (value_475 & 4) != 0) && !is_emote_wheel_enabled) {
                                                        value_213 = 0;
                                                        pad_held_high_bit = -((value_475 & 0x80u) != 0);
                                                        is_emote_wheel_enabled = 0;
                                                        main_loop_int_303590 = 0;
                                                        goto LABEL_879;
                                                    }
                                                    current_pad_held_high_bit = pad_held_high_bit;
                                                    value_494 = value_475 & value_490;
                                                    if ((value_475 & 0x80u) != 0 && pad_held_high_bit == 0) {
                                                        if ((value_475 & 0x500) != 0)
                                                            value_318 = -2;
                                                        else
                                                            value_318 = 3 * ((uint32)get_cellphone_ui_state() != 1) - 2;
                                                        pad_held_high_bit = value_318;
                                                        pad_press_time_us = get_time_microseconds_1cde3c();
                                                        main_loop_int_3035a0 = -1;
                                                        current_pad_held_high_bit = pad_held_high_bit;
                                                        value_210 = value_475;
                                                    }
                                                    if (current_pad_held_high_bit <= 0 || value_210 >= 0 || is_emote_wheel_enabled ||
                                                        (uint32)get_time_microseconds_1cde3c() - pad_press_time_us < 0x2BF20) {
                                                        if (!is_emote_wheel_enabled) {
                                                            if ((value_475 & 0x80u) == 0 && pad_held_high_bit > 0) {
                                                                if (main_loop_int_2f64ac &&
                                                                    (uint32)get_time_microseconds_1cde3c() - pad_press_time_us <= 0x2BF1F)
                                                                    queued_menu_command = -3;
                                                                goto LABEL_1734;
                                                            }
                                                            goto LABEL_1711;
                                                        }
                                                        value_392 = value_211 & ~value_212;
                                                        value_457 = 0;
                                                    } else {
                                                        value_392 = 0;
                                                        play_pending_sound_event();
                                                        value_457 = 1;
                                                    }
                                                    main_loop_int_303590 |= value_475 & 0xFF84;
                                                    value_393 = pointer_10[6];
                                                    value_394 = pointer_10[7];
                                                    value_395 = value_393 - 128;
                                                    value_396 = value_394 - 128;
                                                    if ((uint32)(value_395 * value_395 + value_396 * value_396) >= 0x170B) {
                                                        value_398 = 128 - value_393;
                                                        if (value_395 > 0)
                                                            value_398 = value_393 - 128;
                                                        value_399 = 128 - value_394;
                                                        if (value_396 > 0)
                                                            value_399 = value_394 - 128;
                                                        if (1000 * value_398 >= (uint32)(414 * value_399)) {
                                                            if (1000 * value_399 >= (uint32)(414 * value_398)) {
                                                                value_400 = 1;
                                                                if ((uint8)value_393 < 0x81u)
                                                                    value_400 = 7;
                                                                value_397 = 2 * ((uint8)value_393 < 0x81u) + 3;
                                                                if ((value_394 & 0x80u) == 0)
                                                                    value_397 = value_400;
                                                            } else {
                                                                value_397 = 4 * ((uint8)value_393 < 0x81u) + 2;
                                                            }
                                                        } else {
                                                            value_397 = 4 * ((uint8)value_394 >> 7);
                                                        }
                                                    } else {
                                                        value_397 = -1;
                                                    }
                                                    emote_wheel_stick_position = value_393 | (value_394 << 8);
                                                    emote_wheel_input_flag = 0;
                                                    *((uint16 *)pointer_10 + 3) = -32640;
                                                    if ((value_392 & 0xA000) == 0) {
                                                        if ((value_475 & 0x80u) == 0) {
                                                            is_emote_wheel_enabled = 0;
                                                            value_404 = main_loop_int_3035a0 + 8 * main_loop_int_30359c;
                                                            if (main_loop_int_3035a0 >= 0 && value_404 < value_317) {
                                                                emote_wheel_input_flag = 1;
                                                                queue_menu_command(value_404);
                                                            }
                                                            play_pending_sound_event();
                                                            goto LABEL_1734;
                                                        }
                                                        if ((value_392 & 0x1000) != 0)
                                                            queue_menu_command(-4);
                                                        value_401 = ((value_392 & 0x800) != 0) + (value_392 << 21 >> 31);
                                                        current_emote_wheel_rotation = value_401;
                                                        if (!value_401)
                                                            current_emote_wheel_rotation = emote_wheel_rotation;
                                                        emote_wheel_rotation = current_emote_wheel_rotation;
                                                        value_402 =
                                                            (int)(main_loop_int_30359c + value_401 + ((uint32)(value_317 + 7) >> 3)) %
                                                            (int)((uint32)(value_317 + 7) >> 3);
                                                        main_loop_int_30359c = value_402;
                                                        if (value_397 < 0)
                                                            value_397 = main_loop_int_3035a0;
                                                        value_181 = value_397 + 8 * value_402 < value_317;
                                                        value_403 = -1;
                                                        if (value_181)
                                                            value_403 = value_397;
                                                        if (!value_457 &&
                                                            (value_401 || value_403 >= 0 && value_403 != main_loop_int_3035a0)) {
                                                            play_pending_sound_event();
                                                            value_402 = main_loop_int_30359c;
                                                        }
                                                        main_loop_int_3035a0 = value_403;
                                                        emote_wheel_selected_index = value_403 + 16 * value_402 + 1;
                                                        is_emote_wheel_enabled = 1;
                                                    LABEL_1727:
                                                        value_213 = main_loop_int_303590;
                                                        if (pad_held_high_bit != -2) {
                                                            value_213 = main_loop_int_303590 | 0x80;
                                                            main_loop_int_303590 |= 0x80u;
                                                        }
                                                        goto LABEL_1735;
                                                    }
                                                    is_emote_wheel_enabled = 0;
                                                    pad_held_high_bit = -1;
                                                    if ((value_392 & 0x8000u) != 0)
                                                        queued_menu_command = -2;
                                                    play_pending_sound_event();
                                                LABEL_1711:
                                                    if ((value_475 & 0x80u) == 0) {
                                                    LABEL_1734:
                                                        pad_held_high_bit = 0;
                                                        value_213 = main_loop_int_303590;
                                                    LABEL_1735:
                                                        if ((value_213 & 0x100) != 0 || is_emote_wheel_enabled)
                                                            pointer_10[8] = 0;
                                                        if ((value_213 & 0x200) != 0 || is_emote_wheel_enabled)
                                                            pointer_10[9] = 0;
                                                        value_211 = value_494;
                                                    LABEL_879:
                                                        *(uint32 *)arg_2 &= ~value_213;
                                                        value_214 = 1;
                                                        update_phone_browser_input(arg_2, 1);
                                                        value_215 = *(uint32 *)arg_2 | 0xFFEF0008;
                                                        value_216 = value_508 & 0xC00;
                                                        value_217 = is_rewind_active != 0 && rewind_last_active_frame != 0 &&
                                                                    (uint32)(menu_frame_counter - rewind_last_active_frame) <= 4 &&
                                                                    !is_menu_open && !is_game_input_blocked && !integrity_block_frame &&
                                                                    !is_menu_shutting_down && !integrity_failure_code &&
                                                                    !is_spooner_mode_on && !is_custom_camera_view_active &&
                                                                    !(is_map_switch_streaming | main_loop_int_300034) &&
                                                                    !is_emote_wheel_enabled && !phone_browser_state &&
                                                                    AT(uint8, arg_2, 76) && (*(uint32 *)arg_2 & 0xC00) == value_216;
                                                        if (!value_217 && rewind_last_active_frame != 0)
                                                            is_rewind_requested = 1;
                                                        if (!value_217 || value_216 == 0) {
                                                            if ((value_508 & 0xC00) == 0 || is_menu_open) {
                                                                value_214 = 0;
                                                                value_218 = 2 * (value_216 != 0);
                                                            } else {
                                                                value_218 = 1;
                                                                if (!main_loop_byte_3035ec) {
                                                                    value_214 = main_loop_int_3035f0 == 1;
                                                                    value_218 = 2 - value_214;
                                                                }
                                                            }
                                                            main_loop_int_3035e4 = 0;
                                                            main_loop_int_3035f0 = value_218;
                                                            main_loop_byte_3035e8 = 0;
                                                            main_loop_byte_3035ec = 0;
                                                            goto LABEL_903;
                                                        }
                                                        value_214 = main_loop_int_3035f0;
                                                        if (main_loop_int_3035f0 == 2) {
                                                            value_214 = 0;
                                                        LABEL_903:
                                                            value_219 = value_214 != 0;
                                                        LABEL_904:
                                                            value_220 = 0;
                                                            goto LABEL_905;
                                                        }
                                                        if (value_216 != 3072) {
                                                            if (main_loop_byte_3035ec == 1) {
                                                                main_loop_int_3035f0 = 1;
                                                                value_214 = 1;
                                                            }
                                                            if (!main_loop_byte_3035e8) {
                                                                main_loop_byte_3035e8 = 1;
                                                                main_loop_int_3035e4 = menu_frame_counter;
                                                            }
                                                            main_loop_byte_3035ec = 0;
                                                            goto LABEL_903;
                                                        }
                                                        if (main_loop_int_3035f0) {
                                                            if ((main_loop_byte_3035ec & 1) == 0) {
                                                                value_219 = 1;
                                                                goto LABEL_904;
                                                            }
                                                        } else {
                                                            if (!(((main_loop_byte_3035e8 & 1) == 0) | main_loop_byte_3035ec & 1)) {
                                                                value_256 = 12;
                                                                if (!is_frame_rate_high)
                                                                    value_256 = 6;
                                                                value_214 = 0;
                                                                if (menu_frame_counter - main_loop_int_3035e4 > value_256)
                                                                    goto LABEL_903;
                                                            }
                                                            main_loop_byte_3035ec = 1;
                                                        }
                                                        value_219 = 1;
                                                        value_220 = rewind_status_packed != 0;
                                                    LABEL_905:
                                                        if (value_217) {
                                                            value_221 = 3;
                                                            if (!value_220)
                                                                value_221 = (uint8)main_loop_byte_3035ec;
                                                            if ((value_508 & 0x100) == 0)
                                                                value_221 = (uint8)main_loop_byte_3035ec;
                                                        } else {
                                                            value_221 = 2;
                                                        }
                                                        int_2f5af4 = value_221;
                                                        value_222 = 3072;
                                                        if (value_220)
                                                            value_222 = 65282;
                                                        value_223 = 0;
                                                        if (value_219)
                                                            value_223 = value_222;
                                                        main_loop_int_300014 = value_223;
                                                        if (value_219)
                                                            clear_pad_buttons(arg_2, value_222);
                                                        value_548 = value_211 & value_215 & ~(value_213 | value_223);
                                                        if (!(integrity_failure_code | main_loop_int_300034)) {
                                                            theme_settings_block = get_theme_settings_block();
                                                            if (*((uint8 *)get_theme_settings_block() + 200)) {
                                                                *((uint8 *)get_theme_settings_block() + 200) = 0;
                                                                write_log_line("hotkeys: saved First person binding dropped", value_222);
                                                                value_491 = 1;
                                                            } else {
                                                                value_491 = 0;
                                                            }
                                                            value_224 = 0;
                                                            for (i18 = 0; i18 != 4; ++i18) {
                                                                value_225 = *((uint8 *)theme_settings_block + i18 + 201);
                                                                if (value_225 == main_loop_data_303610[i18]) {
                                                                    if (*(uint32 *)((char *)&option_shortcut_keys + value_224) !=
                                                                        *(uint32 *)((char *)&previous_shortcut_keys + value_224)) {
                                                                        *(uint32 *)((char *)&previous_shortcut_keys + value_224) =
                                                                            *(uint32 *)((char *)&option_shortcut_keys + value_224);
                                                                        value_226 =
                                                                            *(uint32 *)((char *)&option_shortcut_keys + value_224) + 1;
                                                                        main_loop_data_303610[i18] = value_226;
                                                                        *((uint8 *)theme_settings_block + i18 + 201) = value_226;
                                                                        value_491 = 1;
                                                                        if (*(uint32 *)((char *)&option_shortcut_keys + value_224) != 10) {
                                                                            value_491 = 1;
                                                                            if (int_2cb86c) {
                                                                                int_2cb86c = 0;
                                                                                ++game_native_call_count;
                                                                                text_20 = translate_text(
                                                                                    "Leonida: Hotkeys turned On (Settings > Hotkeys)");
                                                                                set_game_text_translated(text_20);
                                                                                value_491 = 1;
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    main_loop_data_303610[i18] = value_225;
                                                                    value_227 = value_225 - 1;
                                                                    if (value_227 <= 0xAu)
                                                                        *(uint32 *)((char *)&option_shortcut_keys + value_224) = value_227;
                                                                    *(uint32 *)((char *)&previous_shortcut_keys + value_224) =
                                                                        *(uint32 *)((char *)&option_shortcut_keys + value_224);
                                                                }
                                                                value_224 += 4;
                                                            }
                                                            value_228 = *((uint8 *)theme_settings_block + 205);
                                                            if (value_228 == favourite_slot_marker) {
                                                                if (int_2cb86c != main_loop_int_2cb9f0) {
                                                                    main_loop_int_2cb9f0 = int_2cb86c;
                                                                    favourite_slot_marker = int_2cb86c + 1;
                                                                    *((uint8 *)theme_settings_block + 205) = int_2cb86c + 1;
                                                                    value_491 = 1;
                                                                }
                                                            } else {
                                                                favourite_slot_marker = *((uint8 *)theme_settings_block + 205);
                                                                if (value_228 > 0)
                                                                    int_2cb86c = (uint8)value_228 - 1;
                                                                main_loop_int_2cb9f0 = int_2cb86c;
                                                            }
                                                            value_229 = 0;
                                                            for (i19 = 0; i19 != 2; ++i19) {
                                                                theme_settings_block_2 = get_theme_settings_block();
                                                                value_230 = *((uint8 *)theme_settings_block_2 + i19 + 206);
                                                                if (value_230 == main_loop_data_303615[i19]) {
                                                                    value_231 = ((int *)&bound_button_choice_one)[value_229];
                                                                    if (value_231 !=
                                                                        *(uint32 *)((char *)&main_loop_data_303618 + value_229 * 4)) {
                                                                        *(uint32 *)((char *)&main_loop_data_303618 + value_229 * 4) =
                                                                            value_231;
                                                                        value_232 = value_231 + 1;
                                                                        main_loop_data_303615[i19] = value_232;
                                                                        *((uint8 *)theme_settings_block_2 + i19 + 206) = value_232;
                                                                        value_491 = 1;
                                                                    }
                                                                } else {
                                                                    current_menu_open_second_button = &menu_open_second_button;
                                                                    main_loop_data_303615[i19] = value_230;
                                                                    value_233 = value_230 - 1;
                                                                    if (!(value_229 * 4))
                                                                        current_menu_open_second_button = &menu_open_first_button;
                                                                    if (2 * (value_229 == 0) + 5 < value_230)
                                                                        value_233 = 0;
                                                                    if (value_230 <= 0)
                                                                        value_233 = 0;
                                                                    ((int *)&bound_button_choice_one)[value_229] = value_233;
                                                                    *(uint32 *)((char *)&main_loop_data_303618 + value_229 * 4) = value_233;
                                                                    *current_menu_open_second_button = value_233;
                                                                    ++game_native_call_count;
                                                                }
                                                                ++value_229;
                                                            }
                                                            if (value_491)
                                                                start_theme_apply_delay(0);
                                                            theme_settings_block_3 = get_theme_settings_block();
                                                            if (*((uint8 *)theme_settings_block_3 + 211) != 72) {
                                                                vector_1.m128_u64[0] = 0;
                                                                AT(uint128, theme_settings_block_3, 57) = 0u;
                                                                AT(uint128, theme_settings_block_3, 61) = 0u;
                                                                AT(uint128, theme_settings_block_3, 53) = 0u;
                                                                AT(uint128, theme_settings_block_3, 57) = 0u;
                                                                *((uint8 *)theme_settings_block_3 + 211) = 72;
                                                            }
                                                            value_234 = 0;
                                                            value_235 = 0;
                                                            value_236 = 0;
                                                            while (value_235 != 24) {
                                                                value_237 = theme_settings_block_3[value_235 / 2 + 53];
                                                                value_238 = theme_settings_block_3[value_235 / 2 + 54];
                                                                value_239 = 2 * value_235;
                                                                if (value_237 ==
                                                                        *(uint32 *)((char *)&favourite_saved_entries + 2 * value_235) &&
                                                                    value_238 ==
                                                                        *(uint32 *)((char *)&favourite_saved_entries + 2 * value_235 + 4)) {
                                                                    value_240 = favourite_slot_targets[value_235 / 4];
                                                                    if (value_240 != value_237 ||
                                                                        favourite_slot_values[value_235 / 4] !=
                                                                            *(uint32 *)((char *)&favourite_saved_values + value_235)) {
                                                                        value_241 = favourite_slot_values[value_235 / 4];
                                                                        *(uint32 *)((char *)&favourite_saved_entries + value_239) =
                                                                            value_240;
                                                                        *(uint32 *)((char *)&favourite_saved_values + value_235) =
                                                                            value_241;
                                                                        theme_settings_block_3[value_235 / 2 + 53] = value_240;
                                                                        value_236 = 1;
                                                                        value_242 = favourite_slot_values[value_235 / 4] + 1;
                                                                        *(uint32 *)((char *)&favourite_saved_entries + 2 * value_235 + 4) =
                                                                            value_242;
                                                                        theme_settings_block_3[value_235 / 2 + 54] = value_242;
                                                                    }
                                                                } else {
                                                                    *(uint32 *)((char *)&favourite_saved_entries + value_239) = value_237;
                                                                    *(uint32 *)((char *)&favourite_saved_entries + 2 * value_235 + 4) =
                                                                        value_238;
                                                                    value_243 = value_238 - 1;
                                                                    favourite_slot_targets[value_235 / 4] = value_237;
                                                                    if (value_243 >= 0xB)
                                                                        value_243 = 10;
                                                                    *(uint32 *)((char *)&favourite_saved_values + value_235) = value_243;
                                                                    favourite_slot_values[value_235 / 4] = value_243;
                                                                    value_234 = 1;
                                                                    ++game_native_call_count;
                                                                }
                                                                value_235 += 4LL;
                                                            }
                                                            if (value_234) {
                                                                for (i20 = 0; i20 < 6; ++i20) {
                                                                    value_244 = i20;
                                                                    value_245 = favourite_slot_targets[i20] & 0xFFFFFF;
                                                                    if (value_245 &&
                                                                        (value_245 ==
                                                                             (hash_string_fnv("First person (on foot)") & 0xFFFFFF) ||
                                                                         value_245 == (hash_string_fnv("First person") & 0xFFFFFF) ||
                                                                         value_245 == (hash_string_fnv("First person in vehicles (?)") &
                                                                                       0xFFFFFF))) {
                                                                        while (value_244 < 5) {
                                                                            favourite_slot_targets[value_244] =
                                                                                favourite_slot_targets[value_244 + 1];
                                                                            favourite_slot_values[value_244] =
                                                                                favourite_slot_values[value_244 + 1];
                                                                            ++value_244;
                                                                        }
                                                                        int_2f6854 = 0;
                                                                        int_2f6894 = 10;
                                                                        --i20;
                                                                        write_log_line("hotkeys: custom First person bind dropped", 1,
                                                                                       value_246, favourite_slot_values,
                                                                                       *(double *)vector_1.m128_u64);
                                                                    }
                                                                }
                                                            }
                                                            if (value_236)
                                                                start_theme_apply_delay(0);
                                                            theme_settings_block_4 = get_theme_settings_block();
                                                            pointer_11 = theme_settings_block_4 + 65;
                                                            if (*((uint8 *)theme_settings_block_4 + 209) != 65) {
                                                                AT(uint128, theme_settings_block_4, 105) = 0u;
                                                                AT(uint128, theme_settings_block_4, 109) = 0u;
                                                                AT(uint128, theme_settings_block_4, 97) = 0u;
                                                                AT(uint128, theme_settings_block_4, 101) = 0u;
                                                                AT(uint128, theme_settings_block_4, 89) = 0u;
                                                                AT(uint128, theme_settings_block_4, 93) = 0u;
                                                                AT(uint128, theme_settings_block_4, 81) = 0u;
                                                                AT(uint128, theme_settings_block_4, 85) = 0u;
                                                                AT(uint128, theme_settings_block_4, 73) = 0u;
                                                                AT(uint128, theme_settings_block_4, 77) = 0u;
                                                                *pointer_11 = 0u;
                                                                AT(uint128, theme_settings_block_4, 69) = 0u;
                                                                *((uint8 *)theme_settings_block_4 + 209) = 65;
                                                            }
                                                            current_hotkey_slot_values = (uint32 *)&hotkey_slot_values;
                                                            value_247 = 0;
                                                            value_509 = 0;
                                                            while (value_247 != 192) {
                                                                is_game_state_four_2 =
                                                                    *(uint32 *)((char *)&saved_place_slots + value_247) == 0;
                                                                pointer_12 = (uint128 *)((char *)&saved_place_slots + value_247);
                                                                memset(buffer_1, 0, 32);
                                                                if (!is_game_state_four_2) {
                                                                    wide_1 = pointer_12[1];
                                                                    *(uint128 *)buffer_1 = *pointer_12;
                                                                    *(uint128 *)&buffer_1[16] = wide_1;
                                                                    *(uint32 *)&buffer_1[8] = (*current_hotkey_slot_values << 24) +
                                                                                              (*(uint32 *)&buffer_1[8] & 0xFFFFFF) +
                                                                                              0x1000000;
                                                                }
                                                                pointer_35 = (uint128 *)((char *)&saved_place_slots + value_247);
                                                                pointer_13 = &pointer_11[value_247 / 0x10];
                                                                pointer_14 = (uint128 *)((char *)&main_loop_data_303670 + value_247);
                                                                if (are_eight_words_equal((int64)&pointer_11[value_247 / 0x10],
                                                                                          (int64)&main_loop_data_303670 + value_247)) {
                                                                    if (!are_eight_words_equal(buffer_1,
                                                                                               (int64)&main_loop_data_303670 + value_247)) {
                                                                        wide_2 = *(uint128 *)&buffer_1[16];
                                                                        wide_4 = *(uint128 *)&buffer_1[16];
                                                                        wide_3 = *(uint128 *)buffer_1;
                                                                        *pointer_14 = *(uint128 *)buffer_1;
                                                                        pointer_14[1] = wide_2;
                                                                        *pointer_13 = wide_3;
                                                                        pointer_13[1] = wide_4;
                                                                        value_509 = 1;
                                                                    }
                                                                } else {
                                                                    wide_5 = pointer_13[1];
                                                                    *pointer_14 = *pointer_13;
                                                                    pointer_14[1] = wide_5;
                                                                    wide_6 = pointer_13[1];
                                                                    value_248 = BYTE11(pointer_11[value_247 / 0x10]) - 1;
                                                                    *pointer_35 = *pointer_13;
                                                                    pointer_35[1] = wide_6;
                                                                    *((uint8 *)&saved_place_slots + value_247 + 11) = 0;
                                                                    *((uint8 *)&saved_place_slots + value_247 + 31) = 0;
                                                                    if (value_248 >= 0xA)
                                                                        value_248 = 10;
                                                                    *current_hotkey_slot_values = value_248;
                                                                    ++game_native_call_count;
                                                                }
                                                                value_247 += 32LL;
                                                                ++current_hotkey_slot_values;
                                                            }
                                                            if (value_509)
                                                                start_theme_apply_delay(0);
                                                            if (main_loop_int_303730 == menu_open_first_button &&
                                                                main_loop_int_303734 == menu_open_second_button) {
                                                                if (main_loop_int_303738 &&
                                                                    (uint32)(menu_frame_counter - main_loop_int_303738) >= 0x3C) {
                                                                    main_loop_int_303738 = 0;
                                                                    text_21 = translate_text("Leonida: open menu = ");
                                                                    utf8_string = copy_utf8_string(&main_loop_data_303740,
                                                                                                   &pad_hook_message_text, text_21);
                                                                    button_hint_text =
                                                                        build_button_hint_text(utf8_string, &main_loop_data_3037f0, 1);
                                                                    text_22 = translate_text("~n~Saved once it has opened the menu");
                                                                    utf8_string_2 =
                                                                        copy_utf8_string(button_hint_text, &pad_hook_message_text, text_22);
                                                                    LOW16(button_hint_text) = get_configured_button_code(0);
                                                                    if ((((uint16)button_hint_text |
                                                                          (uint16)get_configured_button_code(1)) &
                                                                         0x302) != 0) {
                                                                        text_23 = translate_text(
                                                                            "~n~~o~The game gets it too: L2 aims, R2 fires, L3 sprints~s~");
                                                                        expand_button_names_to_icons(utf8_string_2, &pad_hook_message_text,
                                                                                                     text_23);
                                                                    }
                                                                    set_game_text_translated(&main_loop_data_303740);
                                                                }
                                                            } else {
                                                                main_loop_int_303730 = menu_open_first_button;
                                                                main_loop_int_303734 = menu_open_second_button;
                                                                if (is_menu_open)
                                                                    value_249 = menu_frame_counter | 1;
                                                                else
                                                                    value_249 = 0;
                                                                main_loop_int_303738 = value_249;
                                                            }
                                                            pointer_15 = (int *)arg_2;
                                                            value_250 = *(uint32 *)arg_2 & 0x1000;
                                                            if (!main_loop_int_2eee30 || is_menu_open || is_game_input_blocked ||
                                                                (is_game_state_four_2 = (uint32)is_game_state_four() == 0,
                                                                 pointer_15 = (int *)arg_2, is_game_state_four_2)) {
                                                                pad_hook_message_text = value_250;
                                                            } else {
                                                                if (value_250 && !pad_hook_message_text)
                                                                    main_loop_int_2eee34 = 1;
                                                                pad_hook_message_text = value_250;
                                                                AT(uint8, arg_2, 1) &= ~0x10u;
                                                            }
                                                            if (slow_motion_level > 0) {
                                                                pointer_15 = (int *)arg_2;
                                                                if (slow_motion_level <= 3) {
                                                                    main_loop_int_2cb9cc = slow_motion_level;
                                                                    pointer_15 = (int *)arg_2;
                                                                }
                                                            }
                                                            if (vehicle_hotkey_feature_mode) {
                                                                main_loop_int_2cb9d0 = vehicle_hotkey_feature_mode;
                                                                pointer_15 = (int *)arg_2;
                                                            }
                                                            if (vehicle_feature_hotkey_mode) {
                                                                main_loop_int_2cb9d4 = vehicle_feature_hotkey_mode;
                                                                pointer_15 = (int *)arg_2;
                                                            }
                                                            value_492 = *pointer_15;
                                                            for (i21 = 0; i21 != 16; i21 += 4) {
                                                                if (*(uint32 *)((char *)&main_loop_data_303600 + i21) !=
                                                                    *(uint32 *)((char *)&option_shortcut_keys + i21)) {
                                                                    *(uint32 *)((char *)&main_loop_data_303600 + i21) =
                                                                        *(uint32 *)((char *)&option_shortcut_keys + i21);
                                                                    ++game_native_call_count;
                                                                }
                                                            }
                                                            if (!is_menu_open && !is_game_input_blocked && int_2cb86c == 0 &&
                                                                (value_492 & 4) != 0) {
                                                                value_251 = 0;
                                                                value_252 = 0;
                                                                value_510 = 0;
                                                                while (1) {
                                                                    if (value_252 == 4) {
                                                                        used_hotkeys = count_used_hotkeys();
                                                                        value_257 = value_510;
                                                                        value_258 = value_492;
                                                                        value_259 = 0;
                                                                        value_260 = 4LL * (used_hotkeys & (uint32) ~(used_hotkeys >> 31));
                                                                        while (value_260 != value_259) {
                                                                            value_261 = (uint32)favourite_slot_values[value_259 / 4];
                                                                            value_262 = 0;
                                                                            if (value_261 <= 9) {
                                                                                value_262 = data_2c4030[value_261];
                                                                                if ((value_262 & (uint32)get_bound_button_mask()) != 0)
                                                                                    value_262 = 0;
                                                                            }
                                                                            if (value_262 && (value_258 & value_262) != 0 &&
                                                                                ((main_loop_int_3035f4 & 4) == 0 ||
                                                                                 (value_262 & main_loop_int_3035f4) == 0)) {
                                                                                if (does_hotkey_target_exist(
                                                                                        favourite_slot_targets[value_259 / 4], buffer_1)) {
                                                                                    write_log_line("hotkey '%s'",
                                                                                                   *(const char **)&buffer_1[8]);
                                                                                    if (*(int **)&buffer_1[16] ==
                                                                                            &vehicle_feature_hotkey_mode ||
                                                                                        *(int **)&buffer_1[16] == &slow_motion_level ||
                                                                                        *(int **)&buffer_1[16] ==
                                                                                            &vehicle_hotkey_feature_mode) {
                                                                                        value_263 = 0;
                                                                                        value_264 = 4;
                                                                                        text_30 = " off";
                                                                                        if (!**(uint32 **)&buffer_1[16]) {
                                                                                            if (*(int **)&buffer_1[16] ==
                                                                                                &vehicle_hotkey_feature_mode) {
                                                                                                value_263 = main_loop_int_2cb9d0;
                                                                                            } else {
                                                                                                pointer_17 = &main_loop_int_2cb9cc;
                                                                                                if (*(int **)&buffer_1[16] ==
                                                                                                    &vehicle_feature_hotkey_mode)
                                                                                                    pointer_17 = &main_loop_int_2cb9d4;
                                                                                                value_263 = *pointer_17;
                                                                                            }
                                                                                            value_264 = 3;
                                                                                            text_30 = " ON";
                                                                                        }
                                                                                        **(uint32 **)&buffer_1[16] = value_263;
                                                                                        value_265 = value_264;
                                                                                        show_leonida_message(*(int64 *)&buffer_1[8],
                                                                                                             text_30, -1);
                                                                                        play_ui_sound(value_265);
                                                                                        value_258 = value_492;
                                                                                    } else if (buffer_1[0] == 2) {
                                                                                        text_28 = " ON";
                                                                                        is_game_state_four_2 =
                                                                                            **(uint32 **)&buffer_1[16] == 1;
                                                                                        **(uint32 **)&buffer_1[16] ^= 1u;
                                                                                        is_game_state_four_4 = is_game_state_four_2;
                                                                                        if (is_game_state_four_2)
                                                                                            text_28 = " off";
                                                                                        show_leonida_message(*(int64 *)&buffer_1[8],
                                                                                                             text_28, -1);
                                                                                        play_ui_sound((uint32)(is_game_state_four_4 + 3));
                                                                                    } else {
                                                                                        if (buffer_1[2] == 60)
                                                                                            int_2ee27c = 0;
                                                                                        activate_menu_option(buffer_1);
                                                                                    }
                                                                                    ++game_script_call_count;
                                                                                } else {
                                                                                    text_29 = translate_text(
                                                                                        "This hotkey's row no longer exists");
                                                                                    show_refusal_message(text_29);
                                                                                }
                                                                            }
                                                                            value_257 |= value_262;
                                                                            value_259 += 4LL;
                                                                        }
                                                                        value_511 = value_257;
                                                                        value_454 = main_loop_int_3035f4;
                                                                        free_slot = find_free_slot_of_six();
                                                                        value_266 = 0x10000;
                                                                        value_267 = 0;
                                                                        value_268 = 0;
                                                                        value_269 = 4LL * (free_slot & (uint32) ~(free_slot >> 31));
                                                                        while (value_269 != value_267) {
                                                                            value_270 = 0;
                                                                            value_271 =
                                                                                *(uint32 *)((char *)&hotkey_slot_values + value_267);
                                                                            if (value_271 <= 9) {
                                                                                value_270 = data_2c4030[value_271];
                                                                                if ((value_270 & (uint32)get_bound_button_mask()) != 0)
                                                                                    value_270 = 0;
                                                                            }
                                                                            if ((value_270 & value_492) != 0 &&
                                                                                ((value_454 & 4) == 0 || (value_454 & value_270) == 0)) {
                                                                                if (game_blocking_state_flags) {
                                                                                    blocked_reason_text_2 = (void *)get_blocked_reason_text(
                                                                                        game_blocking_state_flags);
                                                                                    show_refusal_message(blocked_reason_text_2);
                                                                                } else if (!spooner_action_cooldown) {
                                                                                    spooner_action_cooldown = value_266;
                                                                                }
                                                                            }
                                                                            value_268 |= value_270;
                                                                            value_267 += 4;
                                                                            ++value_266;
                                                                        }
                                                                        *(uint32 *)arg_2 = value_492 & ~(value_511 | value_268);
                                                                        break;
                                                                    }
                                                                    value_253 = *(uint32 *)((char *)&option_shortcut_keys + value_251);
                                                                    value_254 = 0;
                                                                    if (value_253 <= 9)
                                                                        value_254 = data_2c4030[value_253];
                                                                    if ((value_254 & (uint32)get_bound_button_mask()) == 0 && value_254 &&
                                                                        (value_492 & value_254) != 0 &&
                                                                        ((main_loop_int_3035f4 & 4) == 0 ||
                                                                         (value_254 & main_loop_int_3035f4) == 0)) {
                                                                        if ((uint32)value_252 && (uint32)value_252 != 3) {
                                                                            pointer_16 = (uint32 *)*((uint64 *)&data_23ef60 + value_251);
                                                                            is_game_state_four_2 = *pointer_16 == 1;
                                                                            *pointer_16 ^= 1u;
                                                                            text_24 = " ON";
                                                                            if (is_game_state_four_2)
                                                                                text_24 = " off";
                                                                            is_game_state_four_3 = is_game_state_four_2;
                                                                            text_37 = text_24;
                                                                            text_36 = (uint8 *)*((uint64 *)&data_23ef60 + value_251 + 3);
                                                                            text_25 = translate_text("Leonida: ");
                                                                            utf8_string_3 = copy_utf8_string(
                                                                                &main_loop_data_303850, &main_loop_data_3038c8, text_25);
                                                                            text_26 = translate_text(text_36);
                                                                            names_to_icons = expand_button_names_to_icons(
                                                                                utf8_string_3, &main_loop_data_3038c8, text_26);
                                                                            text_27 = translate_text(text_37);
                                                                            copy_utf8_string(names_to_icons, &blocked_input_text, text_27);
                                                                            set_game_text_translated(&main_loop_data_303850);
                                                                            value_255 = (uint32)(is_game_state_four_3 + 3);
                                                                        } else {
                                                                            if (game_blocking_state_flags) {
                                                                                blocked_reason_text = (void *)get_blocked_reason_text(
                                                                                    game_blocking_state_flags);
                                                                                show_refusal_message(blocked_reason_text);
                                                                                goto LABEL_1036;
                                                                            }
                                                                            **((uint32 **)&data_23ef60 + value_251 + 1) =
                                                                                *((uint32 *)&data_23ef60 + 2 * value_251 + 4);
                                                                            value_255 = 3;
                                                                        }
                                                                        play_ui_sound(value_255);
                                                                        ++game_script_call_count;
                                                                        write_log_line("hotkey '%s'",
                                                                                       *((const char **)&data_23ef60 + value_251 + 3));
                                                                    }
                                                                LABEL_1036:
                                                                    value_510 |= value_254;
                                                                    ++value_252;
                                                                    value_251 += 4;
                                                                }
                                                            }
                                                            main_loop_int_3035f4 = value_492;
                                                        }
                                                        block_game_input_for_menu(arg_2, value_548 | value_527, 1);
                                                        value_272 = value_548 & ~(uint32)filter_input_in_vehicle((uint8 *)arg_2, 1);
                                                        load_layout_config();
                                                        sync_theme_config();
                                                        if (!is_menu_open && !is_menu_hidden_by_layout || is_game_input_blocked)
                                                            goto LABEL_1363;
                                                        value_467 = value_272;
                                                        current_menu_page_number = menu_page_number;
                                                        current_menu_scroll_top_index = menu_scroll_top_index;
                                                        current_selected_menu_row = selected_menu_row;
                                                        visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
                                                        current_menu_page_number_3 = current_menu_page_number;
                                                        page_row_count_2 = get_page_row_count(current_menu_page_number);
                                                        amount_33 =
                                                            *(double *)&menu_right_edge - 0.5 * *((double *)&menu_content_width + 1);
                                                        row_height = get_row_height();
                                                        row_text_size = get_row_text_size();
                                                        amount_40 = *(double *)&screen_stage_width;
                                                        amount_41 = amount_40 - get_side_margin_width() * 0.5;
                                                        shifted_accent_color = get_shifted_accent_color(38);
                                                        value_273 = 0;
                                                        page_row_count = (int)get_page_row_count(0);
                                                        pointer_18 = (uint32 *)&data_225d74;
                                                        amount_3 = amount_41 / 3840.0;
                                                        amount_29 = amount_3;
                                                        amount_4 = row_text_size / 3840.0;
                                                        amount_36 = amount_4;
                                                        while ((uint32)get_active_theme_id() == 19 && !(uint32)is_new_menu_style_active() &&
                                                               *(double *)&screen_stage_width > amount_41 && value_273 < page_row_count) {
                                                            hash_table_entry = find_hash_table_entry(*pointer_18);
                                                            if (hash_table_entry) {
                                                                value_274 = *((uint32 *)hash_table_entry + 1);
                                                                if (value_274) {
                                                                    amount_5 = (row_height * ((double)(int)value_273 + 0.5) +
                                                                                *(double *)&menu_top_position) /
                                                                               2160.0;
                                                                    HIGH32(amount_6) = HIGH32(amount_5);
                                                                    *(float *)&amount_6 = amount_5;
                                                                    draw_sprite_square(value_274, HIGH16(shifted_accent_color),
                                                                                       BYTE1(shifted_accent_color),
                                                                                       (uint8)shifted_accent_color,
                                                                                       AS_DOUBLE((uint64)LOW32(amount_29)), amount_6,
                                                                                       AS_DOUBLE((uint64)LOW32(amount_36)));
                                                                }
                                                            }
                                                            ++value_273;
                                                            pointer_18 += 12;
                                                        }
                                                        if (current_menu_page_number == 9) {
                                                            value_275 = 0;
                                                            amount_7 = 0.0;
                                                            while ((visible_row_height_count & ~(visible_row_height_count >> 31)) !=
                                                                       value_275 &&
                                                                   (int)(current_menu_scroll_top_index + value_275) < page_row_count_2) {
                                                                amount_42 = amount_7;
                                                                amount_46 = *((double *)&menu_row_height + 1);
                                                                amount_30 = amount_7 * *((double *)&menu_row_height + 1) +
                                                                            *(double *)&menu_first_row_position;
                                                                amount_31 = amount_30 - get_style_offset(value_275) +
                                                                            *(double *)&list_scroll_animation_offset -
                                                                            *(double *)&list_scroll_animation_offset +
                                                                            *(double *)&long_303908;
                                                                amount_37 = amount_46 * 0.5;
                                                                scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(44.0));
                                                                is_game_state_four_2 =
                                                                    get_catalog_entry(current_menu_scroll_top_index + value_275,
                                                                                      buffer_1) == 0;
                                                                if (!is_game_state_four_2 && *(uint16 *)&buffer_1[4] != 0 &&
                                                                    *(uint16 *)&buffer_1[6] != 0) {
                                                                    if (*(uint16 *)&buffer_1[4] >= *(uint16 *)&buffer_1[6]) {
                                                                        scale_to_screen_pixels_3 = scale_to_screen_pixels_6;
                                                                        scale_to_screen_pixels_2 =
                                                                            scale_to_screen_pixels_6 * ((double)*(uint16 *)&buffer_1[6] /
                                                                                                        (double)*(uint16 *)&buffer_1[4]);
                                                                    } else {
                                                                        scale_to_screen_pixels_2 = scale_to_screen_pixels_6;
                                                                        scale_to_screen_pixels_3 =
                                                                            scale_to_screen_pixels_6 * ((double)*(uint16 *)&buffer_1[4] /
                                                                                                        (double)*(uint16 *)&buffer_1[6]);
                                                                    }
                                                                    draw_sprite_in_pixels(
                                                                        *(uint64 *)&data_23bfd0[12 * open_vehicle_list_id],
                                                                        *(uint32 *)buffer_1, amount_33, amount_37 + amount_31,
                                                                        scale_to_screen_pixels_3, scale_to_screen_pixels_2);
                                                                }
                                                                ++value_275;
                                                                amount_7 = amount_42 + 1.0;
                                                            }
                                                        }
                                                        value_272 = value_467;
                                                        if (((current_selected_menu_row < page_row_count_2) &
                                                             (uint8)is_special_menu_row_kind(current_menu_page_number) &
                                                             (current_menu_page_number != 155) & (current_selected_menu_row >= 0)) == 0)
                                                            goto LABEL_1363;
                                                        amount_47 = *(double *)&menu_left_edge;
                                                        current_menu_panel_width_4 = (Vec128)(uint64)menu_panel_width;
                                                        scale_to_screen_pixels_5 = *(double *)&menu_panel_width * 0.5;
                                                        current_menu_footer_height = (Vec128)(uint64)menu_footer_height;
                                                        current_menu_footer_height.m128d_f64[0] =
                                                            *(double *)&menu_footer_height + *((double *)&menu_row_height + 1);
                                                        current_menu_footer_height_2 = current_menu_footer_height;
                                                        scale_to_screen_pixels_4 = *(double *)&menu_panel_width * 0.5;
                                                        if ((uint32)get_active_theme_id() == 52)
                                                            scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(520.0) * 0.5);
                                                        vector_4 = (Vec128) * (uint64 *)&scale_to_screen_pixels_5;
                                                        vector_4.m128d_f64[0] = scale_to_screen_pixels_5 + amount_47;
                                                        vector_45 = vector_4;
                                                        if (current_menu_page_number > 0x30 ||
                                                            (value_279 = 0x1028000048000LL,
                                                             !_bittest64(&value_279, current_menu_page_number))) {
                                                            if (current_menu_page_number - 216 > 9 ||
                                                                (value_276 = 515, !_bittest(&value_276, current_menu_page_number - 216))) {
                                                                if (current_menu_page_number != 113 && current_menu_page_number != 123 &&
                                                                    !(uint32)is_row_in_listed_set(current_menu_page_number)) {
                                                                    amount_43 = scale_to_screen_pixels_4 +
                                                                                current_menu_footer_height_2.m128d_f64[0];
                                                                    if (current_menu_page_number == 7) {
                                                                        animation_entry = get_animation_entry(current_selected_menu_row);
                                                                        value_277 = *((uint32 *)animation_entry + 1);
                                                                        if (value_277) {
                                                                            animation_entry_2 = animation_entry;
                                                                            value_278 = *((uint32 *)animation_entry + 2);
                                                                            amount_8 = vector_4.m128d_f64[0] / 3840.0;
                                                                            HIGH32(amount_9) = HIGH32(amount_8);
                                                                            *(float *)&amount_9 = vector_45.m128d_f64[0] / 3840.0;
                                                                            amount_10 = amount_43 / 2160.0;
                                                                            HIGH32(amount_11) = HIGH32(amount_10);
                                                                            *(float *)&amount_11 = amount_43 / 2160.0;
                                                                            amount_12 = *(double *)&menu_scale_factors / 3840.0;
                                                                            HIGH32(amount_13) = HIGH32(amount_12);
                                                                            *(float *)&amount_13 = *(double *)&menu_scale_factors / 3840.0;
                                                                            if (value_278) {
                                                                                *(float *)&value_493 = vector_45.m128d_f64[0] / 3840.0;
                                                                                draw_sprite_square(value_278, 0xFFu, 0xFFu, 0xFFu, amount_9,
                                                                                                   amount_11, amount_13);
                                                                                *(uint64 *)&amount_13 = LOW32(amount_13);
                                                                                *(uint64 *)&amount_11 = LOW32(amount_11);
                                                                                *(uint64 *)&amount_9 = value_493;
                                                                                value_277 = *((uint32 *)animation_entry_2 + 1);
                                                                            }
                                                                            draw_sprite_square(value_277, 0xFFu, 0xFFu, 0xFFu, amount_9,
                                                                                               amount_11, amount_13);
                                                                        }
                                                                    } else {
                                                                        amount_49 = *(double *)&menu_scale_factors;
                                                                        is_game_state_four_2 =
                                                                            get_catalog_entry(current_selected_menu_row, buffer_1) == 0;
                                                                        if (!is_game_state_four_2 && *(uint16 *)&buffer_1[4] != 0 &&
                                                                            *(uint16 *)&buffer_1[6] != 0) {
                                                                            if (*(uint16 *)&buffer_1[4] >= *(uint16 *)&buffer_1[6]) {
                                                                                amount_21 = amount_49;
                                                                                amount_20 = amount_49 * ((double)*(uint16 *)&buffer_1[6] /
                                                                                                         (double)*(uint16 *)&buffer_1[4]);
                                                                            } else {
                                                                                amount_20 = amount_49;
                                                                                amount_21 = amount_49 * ((double)*(uint16 *)&buffer_1[4] /
                                                                                                         (double)*(uint16 *)&buffer_1[6]);
                                                                            }
                                                                            draw_sprite_in_pixels(
                                                                                *(uint64 *)&data_23bfd0[12 * open_vehicle_list_id],
                                                                                *(uint32 *)buffer_1, vector_4.m128d_f64[0], amount_43,
                                                                                amount_21, amount_20);
                                                                        }
                                                                    }
                                                                    goto LABEL_1363;
                                                                }
                                                            }
                                                        }
                                                        highlighted_preview_item = get_highlighted_preview_item(&value_553);
                                                        vector_5.m128d_f64[1] = 0.0;
                                                        memset(&vector_55, 0, sizeof(vector_55));
                                                        if (*(double *)&description_scroll_time == 0.0)
                                                            goto LABEL_1363;
                                                        highlighted_preview_item_2 = highlighted_preview_item;
                                                        if (!(uint32)is_row_in_listed_set(current_menu_page_number_3)) {
                                                            if (current_menu_page_number_3 == 15) {
                                                                current_menu_panel_width = current_menu_panel_width_4;
                                                                if ((uint32)get_active_theme_id() != 52)
                                                                    goto LABEL_1155;
                                                                vector_5 = (Vec128)0x4080400000000000uLL;
                                                                vector_5.m128d_f64[0] = AS(double, scale_to_screen_pixels(520.0));
                                                            LABEL_1154:
                                                                current_menu_panel_width = vector_5;
                                                            LABEL_1155:
                                                                value_280 = value_553;
                                                                if (value_553 == 2) {
                                                                    if ((uint32)get_active_theme_id() == 52) {
                                                                        vector_6 = (Vec128)0x4080400000000000uLL;
                                                                        vector_6.m128d_f64[0] = AS(double, scale_to_screen_pixels(520.0));
                                                                        current_menu_panel_width_4 = vector_6;
                                                                    }
                                                                    if ((uint32)get_active_theme_id() == 52)
                                                                        scale_to_screen_pixels_5 =
                                                                            AS(double, scale_to_screen_pixels(520.0) * 0.5);
                                                                    vector_7 = (Vec128) * (uint64 *)&scale_to_screen_pixels_5;
                                                                    vector_8 = vector_45;
                                                                    current_menu_panel_width_2 = current_menu_panel_width_4;
                                                                    amount_14 = 0.0;
                                                                    value_281 = highlighted_preview_item_2 != 0;
                                                                    goto LABEL_1358;
                                                                }
                                                                current_menu_panel_width_3 = (int128)AS(long, current_menu_panel_width);
                                                                if (value_553 != 3)
                                                                    current_menu_panel_width_3 = *(uint64 *)&scale_to_screen_pixels_5;
                                                                vector_7 = (Vec128) * (uint64 *)&scale_to_screen_pixels_5;
                                                                current_menu_panel_width_5 = current_menu_panel_width_3;
                                                                if ((value_553 & 0xFFFFFFFB) == 0) {
                                                                    vector_7.m128d_f64[1] = *((double *)&current_menu_panel_width_3 + 1);
                                                                    vector_7.m128d_f64[0] = get_style_corner_radius() * -2.0 +
                                                                                            current_menu_panel_width_4.m128d_f64[0];
                                                                }
                                                                value_281 = highlighted_preview_item_2 != 0;
                                                                if (highlighted_preview_item_2 != 0 && value_280 == 4) {
                                                                    style_corner_radius = get_style_corner_radius();
                                                                    draw_vertical_gradient(style_corner_radius + amount_47,
                                                                                           current_menu_footer_height_2.m128d_f64[0],
                                                                                           vector_7.m128d_f64[0], scale_to_screen_pixels_5);
                                                                    amount_14 = 0.25;
                                                                    current_menu_panel_width_2 = (Vec128)current_menu_panel_width_5;
                                                                    vector_8 = vector_45;
                                                                LABEL_1167:
                                                                    value_281 = 1;
                                                                    goto LABEL_1358;
                                                                }
                                                                if (highlighted_preview_item_2 == 0 || value_280 != 3) {
                                                                    vector_8 = vector_45;
                                                                    if (value_280 == 4)
                                                                        amount_14 = 0.25;
                                                                    else
                                                                        amount_14 = 0.0;
                                                                    current_menu_panel_width_2 = (Vec128)current_menu_panel_width_5;
                                                                LABEL_1358:
                                                                    vector_20 = v_unpcklpd(vector_7, current_menu_panel_width_2);
                                                                    *(uint64 *)buffer_1 = highlighted_preview_item_2;
                                                                    *(uint64 *)&buffer_1[8] = highlighted_preview_item_2;
                                                                    vector_21.m128d_f64[1] = current_menu_panel_width.m128d_f64[1];
                                                                    vector_21.m128d_f64[0] = current_menu_panel_width.m128d_f64[0] * 0.5 +
                                                                                             *(double *)&menu_footer_height +
                                                                                             *((double *)&menu_row_height + 1);
                                                                    *(Vec128 *)vector_22.m256d_f64 = v_unpcklpd(vector_8, vector_21);
                                                                    *(Vec128 *)&vector_22.m256d_f64[2] = vector_20;
                                                                    *(Vec256 *)&buffer_1[16] = v256_pmovzxdq((Vec128)v256_cvtpd2ps(
                                                                        (Vec256)v256_divpd(vector_22, (Vec256)main_loop_block_2450a0)));
                                                                    vector_51 = main_loop_block_245200;
                                                                    value_554 = 255;
                                                                    value_555 = 0;
                                                                    value_556 = LOW32(amount_14);
                                                                    value_557 = 1065353216;
                                                                    value_558 = AS_UINT32(1.0 - amount_14);
                                                                    if (value_281 && (*(uint64 *)GAME_EAB6FE8) < 2u) {
                                                                        value_326 = 32008LL * (*(uint64 *)GAME_EAB6FE8);
                                                                        game_401050(GAME_EAB6F10);
                                                                        value_327 = AT(uint32, value_326, GAME_C74ABE0);
                                                                        call_native_guarded(GAME_6B848F0, buffer_1, 0xFu, &vector_55);
                                                                        if (value_327 <= 0x18F) {
                                                                            pointer_28 = (uint32 *)(value_326 + GAME_C74ABE0);
                                                                            if (*pointer_28 == (uint32)value_327 + 1)
                                                                                clone_text_format_object(&pointer_28[20 * value_327 - 8000],
                                                                                                         4u);
                                                                        }
                                                                        game_401000(GAME_EAB6F10);
                                                                    }
                                                                    goto LABEL_1363;
                                                                }
                                                                vector_9.m128d_f64[0] = get_style_corner_radius();
                                                                vector_10.m128d_f64[1] = current_menu_panel_width_4.m128d_f64[1];
                                                                vector_10.m128d_f64[0] =
                                                                    vector_9.m128d_f64[0] * -2.0 + current_menu_panel_width_4.m128d_f64[0];
                                                                vector_50 = v_blendvpd(
                                                                    vector_10, current_menu_panel_width,
                                                                    v_cmpltsd(current_menu_panel_width, current_menu_panel_width_4));
                                                                if (HIGH32(highlighted_preview_item_2) != -1569052766) {
                                                                    draw_vertical_gradient(vector_9.m128d_f64[0] + amount_47,
                                                                                           current_menu_footer_height_2.m128d_f64[0],
                                                                                           vector_10.m128d_f64[0],
                                                                                           current_menu_panel_width.m128d_f64[0]);
                                                                    current_menu_panel_width_2 = (Vec128)current_menu_panel_width_5;
                                                                    vector_8 = vector_45;
                                                                    vector_7 = vector_50;
                                                                    amount_14 = 0.0;
                                                                    goto LABEL_1167;
                                                                }
                                                                item_part_record =
                                                                    (uint8 *)find_item_part_record(highlighted_preview_item_2);
                                                                if (item_part_record != 0 && (*(uint64 *)GAME_EAB6FE8) < 2u) {
                                                                    vector_9 = (Vec128) * (uint64 *)&vector_9.m128d_f64[0];
                                                                    value_282 = (*(uint64 *)GAME_EAB6FE8);
                                                                    vector_9.m128d_f64[0] = vector_9.m128d_f64[0] + amount_47;
                                                                    vector_46 = vector_9;
                                                                    collect_item_part_keys_2 = collect_item_part_keys(
                                                                        (uint32)highlighted_preview_item_2, buffer_1);
                                                                    vector_11.m256d_f64[2] = 0.0;
                                                                    vector_11.m256d_f64[3] = 0.0;
                                                                    vector_12.m128d_f64[0] = vector_50.m128d_f64[0];
                                                                    vector_12.m128d_f64[1] = vector_50.m128d_f64[0];
                                                                    hash_key_list_2 =
                                                                        hash_key_list((uint64 *)buffer_1, collect_item_part_keys_2);
                                                                    value_283 = 32008 * value_282;
                                                                    buffer_2[0] = 0u;
                                                                    buffer_2[1] = *(uint128 *)&vector_11.m256d_f64[2];
                                                                    pointer_19 = (uint32 *)(32008 * value_282 + GAME_C74ABE0);
                                                                    vector_52 = main_loop_block_244ac0;
                                                                    vector_48 =
                                                                        v_subpd(v_unpcklpd(vector_10, current_menu_panel_width), vector_12);
                                                                    amount_15 =
                                                                        (vector_10.m128d_f64[0] * 0.5 + vector_9.m128d_f64[0]) / 3840.0;
                                                                    *(float *)vector_12.m128d_f64 =
                                                                        (current_menu_panel_width.m128d_f64[0] * 0.5 +
                                                                         current_menu_footer_height_2.m128d_f64[0]) /
                                                                        2160.0;
                                                                    amount_16 = vector_10.m128d_f64[0] / 3840.0;
                                                                    amount_17 = current_menu_panel_width.m128d_f64[0] / 2160.0;
                                                                    ((int64 (*)())draw_rect_native)(
                                                                        item_part_record[1], item_part_record[2], item_part_record[3],
                                                                        buffer_2, amount_15, *(float *)vector_12.m128d_f64, amount_16,
                                                                        amount_17);
                                                                    vector_13.m128d_f64[0] = 0.5;
                                                                    vector_13.m128d_f64[1] = 0.5;
                                                                    vector_14.m256d_f64[0] = 0.0001220703125;
                                                                    vector_14.m256d_f64[1] = 0.0001220703125;
                                                                    vector_14.m256d_f64[2] = 0.0001220703125;
                                                                    vector_14.m256d_f64[3] = 0.0001220703125;
                                                                    value_284 = *item_part_record;
                                                                    packed_part = item_part_record + 4;
                                                                    value_455 = value_283 + GAME_C742EE0;
                                                                    *(Vec128 *)vector_11.m256d_f64 =
                                                                        v_addpd(v_unpcklpd(vector_46, current_menu_footer_height_2),
                                                                                v_mulpd(vector_13, vector_48));
                                                                    vector_11.m256d_f64[2] = 0.0;
                                                                    vector_11.m256d_f64[3] = 0.0;
                                                                    vector_47 = (Vec256)v256_blendpd(vector_14, vector_11, 3);
                                                                    vector_13.m128d_f64[0] = 0.0001220703125;
                                                                    vector_13.m128d_f64[1] = 0.0001220703125;
                                                                    vector_49 = vector_13;
                                                                    while (1) {
                                                                        value_285 = value_284-- == 0;
                                                                        if (value_285)
                                                                            break;
                                                                        packed_part = parse_packed_part(packed_part, &vector_52);
                                                                        current_hook_pad_read_main_tick_3 =
                                                                            (int64 (*)(uint32, int64,
                                                                                       Vec128))data_2b9930[LOW32(vector_52.m256_f32[0])];
                                                                        current_hook_flash_frame_draw = (char (*)(int64))hash_key_list_2;
                                                                        vector_15.m128d_f64[1] = vector_50.m128d_f64[1];
                                                                        vector_15.m128d_f64[0] = vector_50.m128d_f64[0] *
                                                                                                 (double)LOW_INT16(vector_52.m256_f32[4]);
                                                                        vector_16.m128d_f64[1] = vector_50.m128d_f64[1];
                                                                        vector_16.m128d_f64[0] = vector_50.m128d_f64[0] *
                                                                                                 (double)HIGH_INT16(vector_52.m256_f32[4]);
                                                                        *(Vec128 *)vector_17.m256d_f64 = v_unpcklpd(vector_15, vector_16);
                                                                        *(Vec128 *)&vector_17.m256d_f64[2] = vector_50;
                                                                        *(Vec128 *)vector_18.m256d_f64 = vector_49;
                                                                        *(Vec128 *)&vector_18.m256d_f64[2] = v_cvtdq2pd((Vec128)v_pmovsxwd(
                                                                            (Vec128) * (uint64 *)&vector_52.m256_f32[5]));
                                                                        vector_19 =
                                                                            v256_mulpd(v256_shufpd(vector_17, vector_17, 2), vector_18);
                                                                        LOW32(vector_16.m128d_f64[0]) = 1132396544;
                                                                        HIGH32(vector_16.m128d_f64[0]) = 1132396544;
                                                                        LOW32(vector_16.m128d_f64[1]) = 1132396544;
                                                                        HIGH32(vector_16.m128d_f64[1]) = 1132396544;
                                                                        vector_53 =
                                                                            (Vec256)v256_pmovzxdq((Vec128)v256_cvtpd2ps((Vec256)v256_divpd(
                                                                                v256_blendpd(v256_addpd((Vec256)vector_47, vector_19),
                                                                                             v256_mulpd((Vec256)vector_47, vector_19), 12),
                                                                                (Vec256)main_loop_block_2450a0)));
                                                                        value_559 =
                                                                            AS_UINT32((float)LOW_INT16(vector_52.m256_f32[6]) / 100.0);
                                                                        value_560 = (uint8) * *(uint8 **)&vector_52.m256_f32[2];
                                                                        value_561 = *(uint8 *)(*(uint64 *)&vector_52.m256_f32[2] + 1LL);
                                                                        value_562 = *(uint8 *)(*(uint64 *)&vector_52.m256_f32[2] + 2LL);
                                                                        value_563 = *(uint8 *)(*(uint64 *)&vector_52.m256_f32[2] + 3LL);
                                                                        vector_54 = (Vec256)v256_pmovzxdq((Vec128)v_divps(
                                                                            v_cvtdq2ps((Vec128)v_pmovzxbd(
                                                                                (Vec128) * (uint32 *)((char *)&vector_52.m256_f32[6] + 2))),
                                                                            (Vec128)vector_16));
                                                                        game_401050(GAME_EAB6F10);
                                                                        value_286 = (uint32)*pointer_19;
                                                                        call_native_guarded(GAME_6B848F0,
                                                                                            &current_hook_pad_read_main_tick_3, 0xFu,
                                                                                            buffer_2);
                                                                        if (value_286 <= 0x18F && *pointer_19 == (uint32)value_286 + 1 &&
                                                                            !(uint32)clone_text_format_object(
                                                                                (uint64 *)(value_455 + 80 * value_286),
                                                                                LOW32(vector_52.m256_f32[1]))) {
                                                                            *pointer_19 = value_286;
                                                                        }
                                                                        game_401000(GAME_EAB6F10);
                                                                    }
                                                                    value_272 = value_467;
                                                                }
                                                            LABEL_1363:
                                                                (*(uint64 *)0x920000081C) =
                                                                    (is_menu_open != 0) + 2 * is_flight_overlay_wanted;
                                                                AT(uint32, loader_arguments, 264) = *(uint32 *)arg_2;
                                                                value_328 = 0;
                                                                current_is_game_input_blocked = is_game_input_blocked;
                                                                if (!is_game_input_blocked)
                                                                    value_328 = value_272;
                                                                pressed_pad_buttons = value_328;
                                                                pointer_37 = (uint8 *)(arg_2 + 4);
                                                                if (is_game_input_blocked) {
                                                                    pack_pad_state(value_272, 0);
                                                                    value_329 = 0x80;
                                                                    left_stick_x = 0x80;
                                                                    left_stick_y = 0x80;
                                                                    right_stick_x = 0x80;
                                                                } else {
                                                                    pointer_29 = 0;
                                                                    if (!(is_menu_open | free_camera_input_override))
                                                                        pointer_29 = (uint32 *)(arg_2 + 4);
                                                                    pack_pad_state(value_272, pointer_29);
                                                                    left_stick_x = AT(uint8, arg_2, 4);
                                                                    left_stick_y = AT(uint8, arg_2, 5);
                                                                    right_stick_x = AT(uint8, arg_2, 6);
                                                                    value_329 = AT(uint8, arg_2, 7);
                                                                }
                                                                right_stick_y = value_329;
                                                                value_330 = atomic_exchange(&spooner_requested_button_bits, 0);
                                                                if (value_330 && !is_game_input_blocked && (*(uint64 *)0x920000083C) &&
                                                                    !is_menu_open_blocked) {
                                                                    if (is_menu_open && (uint32)is_selection_still_current() &&
                                                                        selected_spooner_list == (uint8)value_330 &&
                                                                        selected_spooner_index == BYTE1(value_330)) {
                                                                        play_ui_sound(3);
                                                                    } else {
                                                                        reset_all_tab_positions();
                                                                        value_364 = 0;
                                                                        open_menu_page(0x4Cu, 0, value_365);
                                                                        while ((spawned_history_count & ~(spawned_history_count >> 31)) !=
                                                                               value_364) {
                                                                            if (spawned_history_entries[value_364] == (uint16)value_330) {
                                                                                set_page_selection_keep_scroll(76, (uint32)value_364);
                                                                                open_menu_page(0x4Du, value_364, value_368);
                                                                                is_spooner_edit_button_down = (value_330 >> 17) & 1;
                                                                                break;
                                                                            }
                                                                            ++value_364;
                                                                        }
                                                                        if (!is_menu_open) {
                                                                            is_menu_open = 1;
                                                                            int_2cebb4 = 1;
                                                                            play_ui_sound(0);
                                                                        }
                                                                        ++game_native_call_count;
                                                                        write_log_line("menu open: the editor of %d/%d", (uint8)value_330,
                                                                                       BYTE1(value_330));
                                                                    }
                                                                }
                                                                current_is_menu_open = is_menu_open;
                                                                is_recent_activity_flag_set_2 = is_recent_activity_flag_set();
                                                                free_camera_input_override = is_recent_activity_flag_set_2;
                                                                if (is_recent_activity_flag_set_2 &&
                                                                    current_is_menu_open == main_loop_int_30ba08) {
                                                                    main_loop_int_30ba08 = current_is_menu_open;
                                                                } else {
                                                                    *(uint128 *)&ymmword_30B9D0.m256_f32[6] = 0u;
                                                                    data_30b9f8 = 0u;
                                                                    *(uint128 *)ymmword_30B970.m256_f32 = 0u;
                                                                    *(uint128 *)&ymmword_30B970.m256_f32[4] = 0u;
                                                                    *(uint128 *)ymmword_30B9D0.m256_f32 = 0u;
                                                                    *(uint128 *)&ymmword_30B9D0.m256_f32[4] = 0u;
                                                                    *(uint128 *)ymmword_30B9B0.m256_f32 = 0u;
                                                                    *(uint128 *)&ymmword_30B9B0.m256_f32[4] = 0u;
                                                                    *(uint128 *)ymmword_30B990.m256_f32 = 0u;
                                                                    *(uint128 *)&ymmword_30B990.m256_f32[4] = 0u;
                                                                    ymmword_30B970.m256_f32[1] = NAN;
                                                                    spooner_pad_button_bits = 0;
                                                                    spooner_pressed_button_bits = 0;
                                                                    spooner_dpad_input_word = 0;
                                                                    main_loop_int_30ba08 = current_is_menu_open;
                                                                    if (!is_recent_activity_flag_set_2) {
                                                                        is_game_state_four_2 =
                                                                            (pressed_pad_buttons & pad_held_release_mask) == 0;
                                                                        value_363 = pressed_pad_buttons & pad_held_release_mask;
                                                                        pad_held_release_mask &= pressed_pad_buttons;
                                                                        if (!is_game_state_four_2) {
                                                                            *(uint32 *)arg_2 &= ~value_363;
                                                                            pressed_pad_buttons &= ~value_363;
                                                                            if ((value_363 & 0x300) != 0)
                                                                                AT(uint16, arg_2, 8) = 0;
                                                                        }
                                                                        goto LABEL_1456;
                                                                    }
                                                                }
                                                                current_is_game_input_blocked_4 = current_is_game_input_blocked;
                                                                LOW32(ymmword_30B9B0.m256_f32[5]) = current_is_menu_open;
                                                                current_is_menu_open_3 = current_is_menu_open;
                                                                if (current_is_menu_open) {
                                                                    value_331 = -4097;
                                                                    if (!int_2f34f0)
                                                                        value_331 = is_menu_input_captured == 0 ? -1 : 0xFFFFEFFF;
                                                                } else {
                                                                    value_331 = -1;
                                                                }
                                                                value_332 = pressed_pad_buttons & value_331;
                                                                current_spooner_activity_flags = spooner_activity_flags;
                                                                value_333 = 30;
                                                                if (!is_frame_rate_high)
                                                                    value_333 = 15;
                                                                value_531 = value_333;
                                                                configured_button_code = get_configured_button_code(0);
                                                                value_334 = 1;
                                                                configured_button_code_2 = get_configured_button_code(1);
                                                                value_335 = value_332 & LOW32(ymmword_30B970.m256_f32[1]);
                                                                LOW32(ymmword_30B970.m256_f32[1]) = value_335;
                                                                value_336 = value_335 ^ value_332;
                                                                value_337 = value_336 & ~LOW32(ymmword_30B970.m256_f32[0]);
                                                                if (((uint8)value_336 & (uint8)~LOW8(ymmword_30B970.m256_f32[0]) & 4) != 0)
                                                                    LOW32(ymmword_30B9B0.m256_f32[4]) = 1;
                                                                if ((value_336 & 4) != 0 && (value_337 & 0xFFFFFFFB) != 0) {
                                                                    ymmword_30B9B0.m256_f32[4] = 0.0;
                                                                    value_337 &= 0xF06u;
                                                                    value_338 = value_336 & ~LOW32(ymmword_30B970.m256_f32[0]) & 0xFFFFF0F9;
                                                                    value_339 = value_338 | value_335;
                                                                    value_340 = value_336 ^ value_338;
                                                                    LOW32(ymmword_30B970.m256_f32[1]) = value_339;
                                                                } else {
                                                                    value_340 = value_336;
                                                                }
                                                                value_341 = 0;
                                                                amount_50 = *(float *)&value_340;
                                                                if ((~(uint16)current_spooner_activity_flags & 0x2100) == 0)
                                                                    value_341 =
                                                                        value_340 & (LOW32(ymmword_30B970.m256_f32[2]) | value_337 & 0x300);
                                                                LOW32(ymmword_30B970.m256_f32[2]) = value_341;
                                                                if ((current_spooner_activity_flags & 8) == 0 && value_341 == 768) {
                                                                    value_450 = 3;
                                                                LABEL_1393:
                                                                    value_334 = value_450;
                                                                    goto LABEL_1397;
                                                                }
                                                                if ((value_341 & 0x100) == 0) {
                                                                    if ((value_341 & 0x200) != 0) {
                                                                        value_450 = 2;
                                                                        goto LABEL_1393;
                                                                    }
                                                                    value_334 = 4 * ((~(uint16)value_340 & 0xC00) == 0);
                                                                }
                                                            LABEL_1397:
                                                                value_549 = configured_button_code | configured_button_code_2;
                                                                value_476 = LOW32(ymmword_30B970.m256_f32[0]) & ~value_336;
                                                                if (LOW32(ymmword_30B9B0.m256_f32[5]))
                                                                    value_334 = 5;
                                                                value_342 = 0;
                                                                LOW32(ymmword_30B9B0.m256_f32[3]) = value_334;
                                                                ymmword_30B9D0.m256_f32[0] = 0.0;
                                                                *(uint64 *)&ymmword_30B9B0.m256_f32[6] = 0;
                                                                while (value_342 != 12)
                                                                    *((uint32 *)&main_loop_block_30b970 + value_342++ + 25) = 0;
                                                                value_477 = value_340 | value_476;
                                                                value_343 = 2;
                                                                value_524 = value_337;
                                                                while (value_343 != 16) {
                                                                    if (_bittest(&value_337, value_343)) {
                                                                        *((uint8 *)&ymmword_30B970.m256_f32[3] + value_343) =
                                                                            current_spooner_activity_flags & 0xF;
                                                                        *((uint8 *)&ymmword_30B970.m256_f32[7] + value_343) =
                                                                            LOW8(ymmword_30B9B0.m256_f32[3]);
                                                                        *((uint16 *)&main_loop_block_30b970 + value_343 + 22) = 0;
                                                                        value_344 = current_spooner_activity_flags & 0xF;
                                                                    } else {
                                                                        value_344 = *((uint8 *)&ymmword_30B970.m256_f32[3] + value_343);
                                                                    }
                                                                    value_345 = 1 << value_343;
                                                                    if (((1 << value_343) & value_477) != 0 && value_344) {
                                                                        value_346 = value_549 & value_345;
                                                                        value_347 = *((uint16 *)&main_loop_block_30b970 + value_343 + 22);
                                                                        if ((value_549 & value_345) != 0)
                                                                            value_346 = value_531 / 5;
                                                                        if ((value_345 & LOW32(amount_50)) != 0 && value_347 < 0x7530u)
                                                                            *((uint16 *)&main_loop_block_30b970 + value_343 + 22) =
                                                                                value_347 + 1;
                                                                        value_348 = value_347 <= value_346;
                                                                        value_537 = value_347 - value_346;
                                                                        value_349 = (value_345 & LOW32(amount_50)) != 0;
                                                                        if ((value_345 & LOW32(amount_50)) != 0)
                                                                            value_348 = value_347 == value_346;
                                                                        value_350 = 4 * value_531 / 5 + value_346 <= value_347;
                                                                        value_351 = 3 * (3 * value_531 < value_347) + 1;
                                                                        value_463 =
                                                                            value_531 <= value_347 || (value_345 & LOW32(amount_50)) == 0;
                                                                        value_546 = value_531 <= value_347 && value_349;
                                                                        value_529 = 255 * value_347;
                                                                        value_514 = LOW32(ymmword_30B9B0.m256_f32[3]);
                                                                        value_540 = value_349 && value_350;
                                                                        if (6 * value_531 < value_347)
                                                                            value_351 = 10;
                                                                        pointer_30 = (uint16 *)&data_23efe0;
                                                                        value_352 = 0;
                                                                        value_496 = value_343;
                                                                        value_500 = value_351;
                                                                        value_469 =
                                                                            value_531 <= value_347 || value_349 ||
                                                                            value_343 == 2 && LOW32(ymmword_30B9B0.m256_f32[4]) == 0;
                                                                        while (value_352 != 74) {
                                                                            value_353 = pointer_30[4];
                                                                            if (((uint16)(value_353 | pointer_30[3]) & (uint16)value_345) !=
                                                                                    0 &&
                                                                                (*((uint8 *)&ymmword_30B970.m256_f32[3] + value_343) &
                                                                                 *pointer_30) != 0 &&
                                                                                *((uint8 *)pointer_30 + 2) ==
                                                                                    *((uint8 *)&ymmword_30B970.m256_f32[7] + value_343)) {
                                                                                is_hotkey_match_2 = is_hotkey_match(
                                                                                    pointer_30, current_spooner_activity_flags, value_514);
                                                                                value_343 = value_496;
                                                                                if (is_hotkey_match_2) {
                                                                                    switch (*((uint8 *)pointer_30 + 3)) {
                                                                                    case 0:
                                                                                        if (!value_348)
                                                                                            break;
                                                                                        goto LABEL_1441;
                                                                                    case 1:
                                                                                        if (value_469)
                                                                                            break;
                                                                                        goto LABEL_1441;
                                                                                    case 2:
                                                                                        if (value_463) {
                                                                                            if (value_546) {
                                                                                            LABEL_1441:
                                                                                                *(uint64 *)&ymmword_30B9B0.m256_f32[6] |=
                                                                                                    1LL << *((uint8 *)pointer_30 + 4);
                                                                                                *((uint8 *)&ymmword_30B970.m256_f32[3] +
                                                                                                  value_496) = 0;
                                                                                                goto LABEL_1442;
                                                                                            }
                                                                                        } else {
                                                                                            LOW32(ymmword_30B9D0.m256_f32[0]) =
                                                                                                (*((uint8 *)pointer_30 + 4) << 8) |
                                                                                                (value_529 / value_531);
                                                                                        }
                                                                                        break;
                                                                                    case 3:
                                                                                        if (value_348 ||
                                                                                            value_540 && !(value_537 % (value_531 / 7))) {
                                                                                            value_354 = 1;
                                                                                            if ((value_352 & 0x7E) == 8)
                                                                                                value_354 = value_500;
                                                                                            value_355 = -value_354;
                                                                                            if (value_345 == value_353)
                                                                                                value_355 = value_354;
                                                                                            *((uint32 *)&main_loop_block_30b970 +
                                                                                              *((uint8 *)pointer_30 + 4) + 25) += value_355;
                                                                                        }
                                                                                        break;
                                                                                    default:
                                                                                        break;
                                                                                    }
                                                                                }
                                                                            }
                                                                            ++value_352;
                                                                            pointer_30 += 12;
                                                                        }
                                                                    }
                                                                LABEL_1442:
                                                                    value_337 = value_524;
                                                                    ++value_343;
                                                                }
                                                                ymmword_30B970.m256_f32[0] = amount_50;
                                                                if (*(uint64 *)&ymmword_30B9B0.m256_f32[6])
                                                                    _InterlockedOr64(&spooner_pending_input_bits,
                                                                                     *(uint64 *)&ymmword_30B9B0.m256_f32[6]);
                                                                current_is_game_input_blocked = current_is_game_input_blocked_4;
                                                                for (i22 = 0; i22 != 48; i22 += 4) {
                                                                    value_356 = *(uint32 *)((char *)&main_loop_block_30b970 + i22 + 100);
                                                                    if (value_356)
                                                                        atomic_add((volatile int32 *)((char *)&data_2ed8c0 + i22),
                                                                                   value_356);
                                                                }
                                                                if (current_is_menu_open_3) {
                                                                    ymmword_30B9B0.m256_f32[3] = 0.0;
                                                                    value_357 = (LOW8(amount_50) & 2) + 4 * (LOW16(amount_50) & 0x300);
                                                                    amount_18 = 0.0;
                                                                } else {
                                                                    amount_18 = ymmword_30B9B0.m256_f32[3];
                                                                    value_357 = LOW32(amount_50);
                                                                }
                                                                spooner_dpad_input_word = LOW32(ymmword_30B9D0.m256_f32[0]);
                                                                spooner_pressed_button_bits = value_357;
                                                                spooner_pad_button_bits = LOW32(amount_18);
                                                                pad_held_release_mask = pressed_pad_buttons & 0xFFF6;
                                                                value_358 = 2;
                                                                if (amount_18 == 0.0)
                                                                    value_358 = 3074;
                                                                pressed_pad_buttons = value_357 & value_358;
                                                                clear_pad_except_basics(arg_2);
                                                            LABEL_1456:
                                                                if (!is_custom_camera_view_active || is_load_stage_reached() ||
                                                                    camera_view_mode != 5 || is_menu_open || is_game_input_blocked ||
                                                                    integrity_block_frame) {
                                                                    is_recent_game_event = 0;
                                                                } else {
                                                                    is_recent_game_event =
                                                                        (uint32)(menu_frame_counter - drone_last_update_frame) < 0x14;
                                                                    if ((uint32)(menu_frame_counter - drone_last_update_frame) < 0x14) {
                                                                        current_pressed_pad_buttons_2 = pressed_pad_buttons;
                                                                        current_is_drone_hud_alternate = is_drone_hud_alternate;
                                                                        current_is_game_input_blocked_2 = current_is_game_input_blocked;
                                                                        value_367 = 0;
                                                                        if ((pressed_pad_buttons & 4) == 0)
                                                                            value_367 = pressed_pad_buttons & ~(uint16)main_loop_int_30ba10;
                                                                        ymmword_2D80E8.m256_f32[4] =
                                                                            normalize_trigger_axis((uint8)left_stick_x - 128);
                                                                        normalize_trigger_axis_3 =
                                                                            normalize_trigger_axis(128 - (uint8)left_stick_y);
                                                                        ymmword_2D80E8.m256_f32[5] = normalize_trigger_axis_3;
                                                                        ymmword_2D80E8.m256_f32[6] =
                                                                            normalize_trigger_axis((uint8)right_stick_x - 128);
                                                                        ymmword_2D80E8.m256_f32[7] =
                                                                            normalize_trigger_axis(128 - (uint8)right_stick_y);
                                                                        *(uint64 *)ymmword_2D80E8.m256_f32 = ((
                                                                            int64 *)&fpv_drone_data)[(current_is_drone_hud_alternate < 2) +
                                                                                                     28];
                                                                        ymmword_2D80E8.m256_f32[2] = *(float *)&((
                                                                            int64 *)&fpv_drone_data)[(current_is_drone_hud_alternate >= 2) +
                                                                                                     28];
                                                                        if (current_is_drone_hud_alternate < 2) {
                                                                            normalize_trigger_axis_2 = 0.0;
                                                                            if (normalize_trigger_axis_3 > 0.0)
                                                                                normalize_trigger_axis_2 = normalize_trigger_axis_3;
                                                                        } else {
                                                                            normalize_trigger_pressure_2 =
                                                                                AS(float, normalize_trigger_pressure(AT(uint8, arg_2, 9)));
                                                                            normalize_trigger_axis_2 = AS(
                                                                                float, normalize_trigger_pressure_2 -
                                                                                           normalize_trigger_pressure(AT(uint8, arg_2, 8)));
                                                                        }
                                                                        ymmword_2D80E8.m256_f32[3] = normalize_trigger_axis_2;
                                                                        atomic_or(&drone_pending_buttons, value_367 & 0x7200);
                                                                        if (current_is_drone_hud_alternate <= 1 && value_367 < 0) {
                                                                            is_drone_hud_alternate = is_drone_hud_alternate == 0;
                                                                            ++game_script_call_count;
                                                                        }
                                                                        value_370 = (current_pressed_pad_buttons_2 << 18 >> 31) &
                                                                                    (main_loop_int_30ba18 + 1);
                                                                        main_loop_int_30ba18 = value_370;
                                                                        value_371 = 50;
                                                                        if (!is_frame_rate_high)
                                                                            value_371 = 25;
                                                                        if (value_370 == value_371)
                                                                            is_drone_tick_requested = 1;
                                                                        if ((current_pressed_pad_buttons_2 & 0xC00) != 0 &&
                                                                            ((value_367 & 0xC00) != 0 ||
                                                                             (uint32)(menu_frame_counter - main_loop_int_30ba1c) >= 5)) {
                                                                            main_loop_int_30ba1c = menu_frame_counter;
                                                                            value_372 =
                                                                                drone_mode_index +
                                                                                ((current_pressed_pad_buttons_2 & 0x800) != 0 ? 1 : -1);
                                                                            value_181 = value_372 < -20;
                                                                            value_373 = (int)minf(80.0, (float)value_372);
                                                                            value_374 = -20;
                                                                            if (!value_181)
                                                                                value_374 = value_373;
                                                                            drone_mode_index = value_374;
                                                                            ++game_script_call_count;
                                                                        }
                                                                        main_loop_int_30ba10 = current_pressed_pad_buttons_2;
                                                                        main_loop_int_30ba14 = current_pressed_pad_buttons_2 & 0xFFF6;
                                                                        pressed_pad_buttons = 0;
                                                                        clear_pad_and_sticks(arg_2);
                                                                        current_is_game_input_blocked = current_is_game_input_blocked_2;
                                                                    LABEL_1464:
                                                                        if (!is_portal_gun_enabled || !is_portal_shot_held ||
                                                                            is_menu_open || is_game_input_blocked ||
                                                                            integrity_block_frame || is_portal_view_blocking ||
                                                                            is_recent_game_event || free_camera_input_override) {
                                                                            main_loop_int_30ba20 = 768;
                                                                        } else {
                                                                            value_366 = main_loop_int_30ba20;
                                                                            main_loop_int_30ba20 = pressed_pad_buttons & 0x300;
                                                                            if ((pressed_pad_buttons & 4) == 0)
                                                                                atomic_or(
                                                                                    &portal_shot_request_bits,
                                                                                    ((pressed_pad_buttons & (uint32)~value_366) >> 8) & 3);
                                                                            AT(uint8, arg_2, 1) &= 0xFCu;
                                                                            AT(uint16, arg_2, 8) = 0;
                                                                            pressed_pad_buttons &= 0xFFFFFCFF;
                                                                        }
                                                                        if (*(float *)&portal_view_roll_amount != 0.0) {
                                                                            value_360 = AT(uint8, arg_2, 4);
                                                                            value_361 = AT(uint8, arg_2, 5);
                                                                            if ((float)((float)((float)((float)value_360 + -128.0) *
                                                                                                (float)((float)value_360 + -128.0)) +
                                                                                        (float)((float)(128.0 - (float)value_361) *
                                                                                                (float)(128.0 - (float)value_361))) >=
                                                                                100.0) {
                                                                                amount_44 = (float)value_360 + -128.0;
                                                                                *(float *)&value_515 = 128.0 - (float)value_361;
                                                                                ((void (*)())compute_sine_cosine)(
                                                                                    buffer_1, &current_hook_pad_read_main_tick_3);
                                                                                vector_23 = (Vec128)value_515;
                                                                                vector_23.m128_f32[0] =
                                                                                    (float)(amount_44 * *(float *)buffer_1) -
                                                                                    (float)(*(float *)&value_515 *
                                                                                            *(float *)&current_hook_pad_read_main_tick_3);
                                                                                vector_24 = vector_23;
                                                                                vector_24.m128_f32[0] = vector_23.m128_f32[0] + 128.0;
                                                                                vector_25 = (Vec128)0x437F0000u;
                                                                                vector_25.m128_i32[0] =
                                                                                    minf(255.0, vector_23.m128_f32[0] + 128.0);
                                                                                vector_26 = (Vec128)0x43000000u;
                                                                                vector_26.m128_f32[0] =
                                                                                    128.0 -
                                                                                    (float)((float)(amount_44 *
                                                                                                    *(float
                                                                                                          *)&current_hook_pad_read_main_tick_3) +
                                                                                            (float)(*(float *)&value_515 *
                                                                                                    *(float *)buffer_1));
                                                                                value_362 = (int)v_andnps(v_cmpltss(vector_24, (Vec128)0),
                                                                                                          vector_25)
                                                                                                .m128_f32[0];
                                                                                vector_27 = (Vec128)0x437F0000u;
                                                                                vector_27.m128_i32[0] = minf(255.0, vector_26.m128_f32[0]);
                                                                                AT(uint8, arg_2, 4) = value_362;
                                                                                AT(uint8, arg_2, 5) =
                                                                                    (int)v_andnps(v_cmpltss(vector_26, (Vec128)0),
                                                                                                  vector_27)
                                                                                        .m128_f32[0];
                                                                            }
                                                                        }
                                                                        if (is_menu_state_in_range() && !integrity_block_frame) {
                                                                            main_loop_int_300034 =
                                                                                (uint32)(menu_frame_counter - int_2e0cdc) < 0x14;
                                                                            if ((uint32)(menu_frame_counter - int_2e0cdc) < 0x14) {
                                                                                if (is_menu_open) {
                                                                                    is_menu_open = 0;
                                                                                    play_ui_sound(1);
                                                                                    ++game_native_call_count;
                                                                                }
                                                                                pressed_pad_buttons = 0;
                                                                                right_stick_y = 0x80;
                                                                                right_stick_x = 0x80;
                                                                                left_stick_y = 0x80;
                                                                                left_stick_x = 0x80;
                                                                                neutralize_pad_state(arg_2);
                                                                            }
                                                                        } else {
                                                                            main_loop_int_300034 = 0;
                                                                        }
                                                                        if (current_is_game_input_blocked == 0 &&
                                                                            (main_loop_int_2f64a0 | main_loop_int_2f649c |
                                                                             main_loop_int_2f63ec) != 0 &&
                                                                            !is_menu_open && !startup_delay_frames &&
                                                                            !forced_pad_stick_value && (main_loop_int_300014 & 2) == 0) {
                                                                            if (vehicle_drive_time_mode == 2)
                                                                                current_is_portal_view_blocking = 2;
                                                                            else
                                                                                current_is_portal_view_blocking = is_portal_view_blocking;
                                                                            *(uint32 *)&buffer_1[8] = AT(uint32, arg_2, 48);
                                                                            *(uint64 *)buffer_1 = AT(uint64, arg_2, 40);
                                                                            amount_32 = AT(float, arg_2, 28);
                                                                            amount_48 = AT(float, arg_2, 32);
                                                                            amount_45 = AT(float, arg_2, 36);
                                                                            if (!current_is_portal_view_blocking &&
                                                                                (pressed_pad_buttons & 0x100) != 0 &&
                                                                                main_loop_int_2f63ec) {
                                                                                current_is_game_input_blocked_5 =
                                                                                    current_is_game_input_blocked;
                                                                                if (main_loop_int_2cba08 <= 0)
                                                                                    amount_19 = 0.0;
                                                                                else
                                                                                    amount_19 =
                                                                                        (float)((float)main_loop_int_2cb880 * 10.0) /
                                                                                        (float)main_loop_int_2cba08;
                                                                                value_375 = *(uint64 *)&buffer_1[4];
                                                                                amount_38 = (float)main_loop_int_2cb884 * 0.0099999998;
                                                                                merge_analog_override_2 = merge_analog_override(
                                                                                    main_loop_int_2cba0c,
                                                                                    *(float *)&buffer_1[4] + *(float *)&buffer_1[8],
                                                                                    amount_38, amount_19);
                                                                                merge_analog_override_3 = -merge_analog_override_2;
                                                                                amount_34 = *(float *)buffer_1;
                                                                                merge_analog_override_4 = merge_analog_override(
                                                                                    main_loop_int_2cba0c, *(float *)buffer_1, amount_38,
                                                                                    amount_19);
                                                                                merge_analog_override_5 = -merge_analog_override_4;
                                                                                if ((main_loop_int_2f63f0 & 1) != 0)
                                                                                    merge_analog_override_3 = merge_analog_override_2;
                                                                                if ((main_loop_int_2f63f0 & 2) != 0)
                                                                                    merge_analog_override_5 = merge_analog_override_4;
                                                                                add_clamped_byte((char *)(arg_2 + 6),
                                                                                                 merge_analog_override_3);
                                                                                add_clamped_byte((char *)(arg_2 + 7),
                                                                                                 merge_analog_override_5);
                                                                                vector_28 = (Vec128)(uint32)main_loop_int_30ba30;
                                                                                LOW32(wide_7) = 0x80000000;
                                                                                DWORD1(wide_7) = 0x80000000;
                                                                                DWORD2(wide_7) = 0x80000000;
                                                                                HIGH32(wide_7) = 0x80000000;
                                                                                current_is_game_input_blocked =
                                                                                    current_is_game_input_blocked_5;
                                                                                value_376 = 0;
                                                                                while (value_376 != 3) {
                                                                                    vector_29 =
                                                                                        (Vec128) * (uint32 *)&buffer_1[4 * value_376++];
                                                                                    vector_30 = (Vec128)(*(uint128 *)&vector_29 ^ wide_7);
                                                                                    vector_30.m128_i32[0] =
                                                                                        maxf(AS_FLOAT(vector_29.m128_i32[0] ^ 0x80000000),
                                                                                             vector_28.m128_f32[0]);
                                                                                    vector_28 = v_blendvps(vector_30, vector_29,
                                                                                                           v_cmpltss(vector_28, vector_29));
                                                                                }
                                                                                main_loop_int_30ba30 = vector_28.m128_i32[0];
                                                                                if (++main_loop_int_30ba24 == 60)
                                                                                    write_log_line(
                                                                                        "gyro: aim 60 frames, peak %d mrad/s (0 = no "
                                                                                        "motion data), w %d %d %d mrad/s, rx %d ry %d",
                                                                                        (int)(float)(vector_28.m128_f32[0] * 1000.0),
                                                                                        (int)(float)(1000.0 * amount_34),
                                                                                        (int)(float)(1000.0 * *(float *)&value_375),
                                                                                        (int)(float)(1000.0 * *((float *)&value_375 + 1)),
                                                                                        AT(uint8, arg_2, 6), AT(uint8, arg_2, 7));
                                                                            }
                                                                            value_377 = main_loop_int_2f64a0 != 0 &&
                                                                                        current_is_portal_view_blocking == 2;
                                                                            if (value_377) {
                                                                                if (main_loop_int_30ba3c &&
                                                                                    (uint8)(*pointer_37 + 103) >= 0xCFu &&
                                                                                    (uint8)(AT(uint8, arg_2, 5) + 103) > 0xCEu) {
                                                                                    amount_22 = *(float *)&main_loop_int_30ba34;
                                                                                    amount_23 = *(float *)&main_loop_int_30ba38;
                                                                                    AT(uint8, arg_2, 5) =
                                                                                        merge_analog_override(
                                                                                            0,
                                                                                            (float)(*(float *)&main_loop_int_30ba38 *
                                                                                                    amount_48) -
                                                                                                (float)(*(float *)&main_loop_int_30ba34 *
                                                                                                        amount_45),
                                                                                            0.050000001, 1.6) +
                                                                                        0x80;
                                                                                } else {
                                                                                    amount_22 = amount_48;
                                                                                    amount_23 = amount_45;
                                                                                    main_loop_int_30ba34 = LOW32(amount_48);
                                                                                    main_loop_int_30ba38 = LOW32(amount_45);
                                                                                }
                                                                                if (++main_loop_int_30ba2c == 60)
                                                                                    write_log_line("gyro: fly 60 frames, accel %d %d %d "
                                                                                                   "mG, level %d %d, ly %d",
                                                                                                   (int)(float)(1000.0 * amount_32),
                                                                                                   (int)(float)(1000.0 * amount_48),
                                                                                                   (int)(float)(1000.0 * amount_45),
                                                                                                   (int)(float)(amount_22 * 1000.0),
                                                                                                   (int)(float)(amount_23 * 1000.0),
                                                                                                   AT(uint8, arg_2, 5));
                                                                            }
                                                                            main_loop_int_30ba3c = value_377;
                                                                            if (current_is_portal_view_blocking) {
                                                                                if ((main_loop_int_2f649c != 0 || value_377) &&
                                                                                    (uint8)(*pointer_37 - 104) <= 0x30u) {
                                                                                    merge_analog_override_6 =
                                                                                        merge_analog_override(
                                                                                            0, AS_FLOAT(LOW32(amount_32) ^ 0x80000000),
                                                                                            0.050000001, 1.6) +
                                                                                        0x80;
                                                                                    *pointer_37 = merge_analog_override_6;
                                                                                    if (++main_loop_int_30ba28 == 60)
                                                                                        write_log_line(
                                                                                            "gyro: steer 60 frames, accel %d %d %d mG (all "
                                                                                            "0 = no motion data), lx %d",
                                                                                            (int)(float)(1000.0 * amount_32),
                                                                                            (int)(float)(1000.0 * amount_48),
                                                                                            (int)(float)(1000.0 * amount_45),
                                                                                            merge_analog_override_6);
                                                                                }
                                                                            }
                                                                        }
                                                                        vector_31.m128_i32[0] = -1023410176;
                                                                        vector_31.m128_i32[1] = -1023410176;
                                                                        vector_31.m128_i32[2] = -1023410176;
                                                                        vector_31.m128_i32[3] = -1023410176;
                                                                        vector_32 = (Vec128)AT(uint16, arg_2, 6);
                                                                        vector_33 =
                                                                            v_addps(v_cvtdq2ps((Vec128)v_pmovzxbd(vector_32)), vector_31);
                                                                        vector_31.m128_i32[0] = 1123942400;
                                                                        vector_31.m128_i32[1] = 1123942400;
                                                                        vector_31.m128_i32[2] = 1123942400;
                                                                        vector_31.m128_i32[3] = 1123942400;
                                                                        vector_34 = v_divps(vector_33, vector_31);
                                                                        vector_35 = (Vec128)0x3F800000u;
                                                                        vector_35.m128_f32[0] = 1.0 / *(float *)&camera_frame_scale;
                                                                        vector_36.m128_i32[0] = 1065353216;
                                                                        vector_36.m128_i32[1] = 1065353216;
                                                                        vector_36.m128_i32[2] = 1065353216;
                                                                        vector_36.m128_i32[3] = 1065353216;
                                                                        *(uint64 *)buffer_1 = vector_34.m128_u64[0];
                                                                        vector_37 =
                                                                            v_blendvps(vector_36, vector_35,
                                                                                       v_cmpltss((Vec128)0x3F800000u,
                                                                                                 (Vec128)(uint32)camera_frame_scale));
                                                                        vector_38 = AS(Vec128, 0u);
                                                                        if (!byte_2f43c9 && ((pressed_pad_buttons & 0x100) == 0 ||
                                                                                             is_portal_view_blocking)) {
                                                                            vector_38 = vector_2;
                                                                            vector_38.m128_f32[0] = (float)int_2f46e4 / 100.0;
                                                                        }
                                                                        if ((uint8)(vector_32.m128i_i8[0] + 0x80) |
                                                                                (uint8)(vector_32.m128i_i8[1] + 0x80) ||
                                                                            (LOW32(wide_8) = 0, value_378 = 1,
                                                                             right_stick_x == (char)0x80) &&
                                                                                right_stick_y == (char)0x80) {
                                                                            wide_8 = 0u;
                                                                            value_378 = 1;
                                                                            if (!is_game_input_blocked && !byte_2f43c8 &&
                                                                                !main_loop_byte_2f46e8) {
                                                                                value_378 =
                                                                                    v_cmpnltss((Vec128)0LL, vector_38).m128_u8[0] &
                                                                                    v_cmpeqss(vector_37, (Vec128)0x3F800000u).m128_u8[0];
                                                                                if ((value_378 & 1) == 0)
                                                                                    LOW32(wide_8) = vector_38.m128_i32[0];
                                                                            }
                                                                        }
                                                                        current_is_game_input_blocked_3 = current_is_game_input_blocked;
                                                                        pointer_31 = (float *)&main_loop_data_30ba40;
                                                                        value_379 = 0;
                                                                        value_497 = vector_37.m128_i32[0];
                                                                        value_516 = wide_8;
                                                                        amount_35 = *(float *)&wide_8 * 0.5;
                                                                        dot_product_3d_2 =
                                                                            (float)(uint32)frame_time_microseconds * 0.000001;
                                                                        vector_39 = v_mulps(vector_34, vector_34);
                                                                        vector_41.m128_i32[0] = vector_39.m128_i32[1];
                                                                        *(uint64 *)((char *)vector_41.m128_u64 + 4) =
                                                                            JOIN64(vector_39.m128_u32[3], vector_39.m128_u32[1]);
                                                                        vector_41.m128_i32[3] = vector_39.m128_i32[3];
                                                                        vector_40 = vector_41;
                                                                        vector_40.m128_f32[0] =
                                                                            (float)(vector_34.m128_f32[0] * vector_34.m128_f32[0]) +
                                                                            vector_41.m128_f32[0];
                                                                        vector_42 = vector_40;
                                                                        vector_42.m128_i32[0] = sqrtf(vector_40.m128_f32[0]);
                                                                        vector_43 = vector_42;
                                                                        vector_43.m128_f32[0] =
                                                                            (float)(vector_42.m128_f32[0] + -0.27000001) / 0.73000002;
                                                                        value_483 = vector_42.m128_i32[0];
                                                                        wide_9 = *(uint128 *)&PUT_DOWN(
                                                                                     v_cmpltss((Vec128)0x3E8A3D71u, vector_42)) &
                                                                                 *(uint128 *)&vector_43;
                                                                        amount_51 = *(float *)&wide_9 *
                                                                                    (float)(*(float *)&wide_9 * sqrtf(*(float *)&wide_9));
                                                                        while (value_379 != 2) {
                                                                            smooth_value_double_2 = 0.0;
                                                                            if (vector_42.m128_f32[0] > 0.27000001)
                                                                                smooth_value_double_2 =
                                                                                    (float)(*(float *)&buffer_1[4 * value_379] /
                                                                                            vector_42.m128_f32[0]) *
                                                                                    amount_51;
                                                                            if (*(float *)&wide_8 <= 0.0) {
                                                                                pointer_31[1] = smooth_value_double_2;
                                                                                *pointer_31 = smooth_value_double_2;
                                                                            } else {
                                                                                smooth_value_double_2 = smooth_value_double(
                                                                                    pointer_31, smooth_value_double_2, amount_35,
                                                                                    0.000099999997, dot_product_3d_2);
                                                                                vector_42.m128_i32[0] = value_483;
                                                                                LOW32(wide_8) = value_516;
                                                                                vector_37.m128_i32[0] = value_497;
                                                                            }
                                                                            pointer_31 += 2;
                                                                            *(float *)&buffer_1[4 * value_379++] =
                                                                                vector_37.m128_f32[0] * smooth_value_double_2;
                                                                        }
                                                                        value_2 = arg_1;
                                                                        *(float *)&value_380 = 0.0;
                                                                        amount_24 = sqrtf((float)(*(float *)buffer_1 * *(float *)buffer_1) +
                                                                                          AS_FLOAT(v_mulps((Vec128) * (uint64 *)buffer_1,
                                                                                                           (Vec128) * (uint64 *)buffer_1)
                                                                                                       .m128_i32[1]));
                                                                        if (amount_24 > 0.000019999999) {
                                                                            amount_25 = sqrtf(amount_24);
                                                                            value_381 = 3;
                                                                            while (1) {
                                                                                value_285 = value_381-- == 0;
                                                                                if (value_285)
                                                                                    break;
                                                                                amount_25 = (float)(amount_25 * 0.60000002) +
                                                                                            (float)((float)(amount_24 * 0.40000001) /
                                                                                                    (float)(amount_25 * sqrtf(amount_25)));
                                                                            }
                                                                            *(float *)&value_380 =
                                                                                (float)((float)(amount_25 * 0.73000002) + 0.27000001) /
                                                                                amount_24;
                                                                        }
                                                                        vector_44.m128_i32[0] = value_380;
                                                                        vector_44.m128_i32[1] = value_380;
                                                                        vector_44.m128_i32[2] = value_380;
                                                                        vector_44.m128_i32[3] = value_380;
                                                                        *(uint64 *)buffer_1 =
                                                                            v_mulps((Vec128) * (uint64 *)buffer_1, vector_44).m128_u64[0];
                                                                        is_game_state_four_2 = (value_378 & 1) == 0;
                                                                        value_3 = value_552;
                                                                        if (is_game_state_four_2) {
                                                                            for (i23 = 0; i23 != 2; ++i23) {
                                                                                amount_26 =
                                                                                    (float)(*(float *)&buffer_1[4 * i23] * 127.0) + 128.5;
                                                                                value_383 = (int)minf(255.0, amount_26);
                                                                                if (amount_26 < 0.0)
                                                                                    LOW8(value_383) = 0;
                                                                                *(uint8 *)(arg_2 + i23 + 6) = value_383;
                                                                            }
                                                                        }
                                                                        vehicle_stick_raw_value = *(uint32 *)pointer_37;
                                                                        vehicle_trigger_raw_values = AT(uint16, arg_2, 8);
                                                                        if (main_loop_int_2ee0f8 != 0 && main_loop_int_2ee134 != 0 &&
                                                                            (uint32)(menu_frame_counter - main_loop_int_2ee134) <= 2 &&
                                                                            !(current_is_game_input_blocked_3 | is_menu_open))
                                                                            AT(uint16, arg_2, 6) = -32640;
                                                                        if (is_dive_move_active && !is_menu_open) {
                                                                            if (current_is_game_input_blocked_3)
                                                                                goto LABEL_1604;
                                                                        } else if (vehicle_drive_time_mode != 2 ||
                                                                                   current_is_game_input_blocked_3 != 0 ||
                                                                                   (uint32)(menu_frame_counter -
                                                                                            queued_vehicle_action_at) >= 0xA) {
                                                                        LABEL_1604:
                                                                            if ((uint32)(menu_frame_counter - dive_last_active_frame) <=
                                                                                    2 &&
                                                                                !(current_is_game_input_blocked_3 | is_menu_open))
                                                                                AT(uint16, arg_2, 4) = -32640;
                                                                            if (dive_blend_set_at &&
                                                                                menu_frame_counter - dive_blend_set_at <
                                                                                    3 * (uint32)(is_frame_rate_high != 0) + 3 &&
                                                                                !(current_is_game_input_blocked_3 | is_menu_open))
                                                                                *(uint8 *)arg_2 |= 2u;
                                                                            if (surface_effect_active_at &&
                                                                                menu_frame_counter - surface_effect_active_at <
                                                                                    3 * (uint32)(is_frame_rate_high != 0) + 3 &&
                                                                                !(current_is_game_input_blocked_3 | is_menu_open)) {
                                                                                AT(uint8, arg_2, 1) &= ~2u;
                                                                                AT(uint8, arg_2, 9) = 0;
                                                                            }
                                                                            if (held_weapon_action_handle && int_2f1a10 &&
                                                                                (value_548 & 0x200) != 0 &&
                                                                                !(current_is_game_input_blocked_3 | is_menu_open))
                                                                                AT(uint8, arg_2, 1) &= 0xF3u;
                                                                            if (queued_pad_action &&
                                                                                !(current_is_game_input_blocked_3 | is_menu_open)) {
                                                                                if ((uint32)(menu_frame_counter -
                                                                                             queued_vehicle_action_at) <= 9)
                                                                                    *(uint32 *)arg_2 &= ~queued_pad_action;
                                                                            } else {
                                                                                value_382 = 1;
                                                                                if (current_is_game_input_blocked_3)
                                                                                    goto LABEL_1632;
                                                                            }
                                                                            value_382 = is_menu_open != 0;
                                                                        LABEL_1632:
                                                                            mask_consumed_buttons((int *)arg_2, 1, value_382,
                                                                                                  menu_frame_counter);
                                                                            if (!AT(uint64, loader_arguments, 248))
                                                                                run_queued_game_thread_call(loader_arguments);
                                                                            flush_log_to_file();
                                                                            value_5 = value_528;
                                                                            goto LABEL_1635;
                                                                        }
                                                                        *(uint32 *)arg_2 &= 0xFFFFF3FD;
                                                                        AT(uint16, arg_2, 4) = -32640;
                                                                        goto LABEL_1604;
                                                                    }
                                                                }
                                                                main_loop_int_30ba10 = -1;
                                                                *(uint128 *)ymmword_2D80E8.m256_f32 = 0u;
                                                                *(uint128 *)&ymmword_2D80E8.m256_f32[4] = 0u;
                                                                main_loop_int_30ba14 &= pressed_pad_buttons;
                                                                value_359 = ~main_loop_int_30ba14;
                                                                *(uint32 *)arg_2 &= ~main_loop_int_30ba14;
                                                                pressed_pad_buttons &= value_359;
                                                                goto LABEL_1464;
                                                            }
                                                            current_menu_panel_width = (Vec128) * (uint64 *)&scale_to_screen_pixels_5;
                                                            if (current_menu_page_number_3 != 41)
                                                                goto LABEL_1155;
                                                            current_menu_panel_width = (Vec128) * (uint64 *)&scale_to_screen_pixels_5;
                                                            if (!is_special_wheel_category())
                                                                goto LABEL_1155;
                                                        }
                                                        vector_5.m128d_f64[0] = get_bottom_free_position();
                                                        goto LABEL_1154;
                                                    }
                                                    goto LABEL_1727;
                                                }
                                            } else if (!display_feature_state) {
                                                goto LABEL_642;
                                            }
                                            AT(uint32, game_global_pointer_5, 440) = value_160;
                                            goto LABEL_642;
                                        }
                                    } else {
                                        (*(uint64 *)GAME_EBBBB08) = value_146;
                                        if ((value_136 & 0x80u) == 0)
                                            value_147 = main_loop_int_302900;
                                        else
                                            value_147 = 0xF4240 / ((uint32)(main_loop_int_302904 == 0) + main_loop_int_302904);
                                        write_log_line("fps mode %u on (game %u fps, lock %u)", value_138, value_147,
                                                       (uint8)main_loop_byte_302914);
                                    }
                                    value_148 = (value_136 >> 7) & 1;
                                    value_149 = (uint32)(16 * value_138 + 4 * value_148);
                                    value_150 = (uint32)(4 * value_148);
                                    value_151 = (uint32)(8 * value_148);
                                    text_1 = (char *)&main_loop_data_2c1470 + value_149;
                                    for (i24 = 0; value_150 + i24 != 16; i24 += 4) {
                                        if (!value_138 || (value_152 = *(uint32 *)&text_1[i24]) == 0)
                                            value_152 = *(int *)((char *)&main_loop_int_302900 + value_150 + i24);
                                        value_153 = value_151 + 2 * i24;
                                        **(uint32 **)((char *)&main_loop_data_2227a0 + value_153) = value_152;
                                    }
                                    if (!value_138 && main_loop_int_302910) {
                                        (*(uint64 *)GAME_EBBBB08) = main_loop_byte_302914;
                                        write_log_line("fps mode off", i24, text_1, value_150, &main_loop_data_2227a0);
                                    }
                                    goto LABEL_602;
                                }
                                if (menu_frame_counter == 1) {
                                    AT(uint64, old_loader_block, 16) = &log_queue_lines;
                                    AT(uint64, old_loader_block, 24) = &log_queue_write_index;
                                    AT(uint32, old_loader_block, 32) = 64;
                                    AT(uint32, old_loader_block, 36) = 128;
                                    ++AT(uint32, old_loader_block, 12);
                                }
                                AT(uint32, old_loader_block, 8) = menu_frame_counter;
                                if (!main_loop_byte_3028c4) {
                                    if (!(*(uint64 *)0x920000083C))
                                        goto LABEL_493;
                                    value_92 = (*(uint64 *)0x920000084C);
                                    current_display_option_first_setting = display_option_first_setting;
                                    value_93 = 0;
                                    main_loop_byte_3028c4 = 1;
                                    while (value_93 != 6) {
                                        value_94 = 2 * ((uint16)(value_92 >> value_93) >> 15);
                                        if (((value_92 >> value_93) & 0x4000) != 0)
                                            value_94 = 1;
                                        value_93 += 2;
                                        *current_display_option_first_setting++ = value_94;
                                    }
                                    is_video_flag_bit20_enabled = (value_92 >> 20) & 1;
                                    is_video_flag_bit21_enabled = (value_92 >> 21) & 1;
                                    value_95 = 0;
                                    if ((value_92 & 0x800) == 0)
                                        value_95 = 1 - (((value_92 & 0x1000) != 0) - 1);
                                    main_loop_int_2ec090 = value_95;
                                    is_display_pad_bit_on = value_92 & 1;
                                    is_weather_pad_bit_one = (value_92 >> 1) & 1;
                                    is_weather_pad_bit_two = (value_92 >> 2) & 1;
                                    main_loop_int_2ecd78 = (value_92 >> 3) & 1;
                                    main_loop_int_2ecd7c = (value_92 >> 4) & 1;
                                    is_display_bit5_on = (value_92 >> 5) & 1;
                                    is_display_bit6_on = (value_92 >> 6) & 1;
                                    is_display_bit7_on = (value_92 >> 7) & 1;
                                    is_pad_bit_eight_on = (value_92 >> 8) & 1;
                                    value_96 = (value_92 >> 9) & 2;
                                    if ((value_92 & 0x200) != 0)
                                        value_96 = 1;
                                    is_outfit_protection_enabled = value_96;
                                    main_loop_int_3028cc = (value_92 >> 22) & 3;
                                    is_frame_rate_high = (value_92 >> 22) & 3;
                                    is_pad_modifier_bit_on = HIGH8(value_92) & 1;
                                    is_pad_bit_26_on = (value_92 >> 26) & 1;
                                }
                                if (integrity_block_frame && !has_integrity_block_override)
                                    LOW8(main_loop_int_3028c8) = 1;
                                if (is_display_bit6_on && !main_loop_int_2cb98c && is_menu_open) {
                                    text_5 = translate_text(
                                        "Close game fix: from the next game start (send the loader before you load story mode)");
                                    set_game_text_translated(text_5);
                                }
                                main_loop_int_2cb98c = is_display_bit6_on;
                                if (previous_controller_mode >= 0 && is_pad_bit_26_on != previous_controller_mode && is_menu_open &&
                                    (is_pad_bit_26_on || (*(uint64 *)0x9200000850) == 1)) {
                                    if (is_pad_bit_26_on) {
                                        if ((*(uint64 *)0x9200000850) == 1) {
                                            text_6 = "120 Hz is on";
                                        } else {
                                            text_6 = "120 Hz: close the game, send the loader, then start the game";
                                            if ((*(uint64 *)0x9200000850) == 2)
                                                text_6 = "120 Hz: this display does not offer it (still 60 Hz)";
                                        }
                                    } else {
                                        text_6 = "120 Hz: stays on until you close the game";
                                    }
                                    text_8 = translate_text(text_6);
                                    set_game_text_translated(text_8);
                                }
                                previous_controller_mode = is_pad_bit_26_on;
                                if (is_outfit_protection_enabled && character_swap_records && !is_look_keeping_requested) {
                                    is_outfit_protection_enabled = 0;
                                    ++game_script_call_count;
                                    text_9 = translate_text("Soft swap plays Lucia: switch it off first");
                                    show_refusal_message(text_9);
                                    text_10 = translate_text("Soft swap plays Lucia: switch it off first");
                                    set_game_text_translated(text_10);
                                }
                                text_11 = translate_text("Weather fix Classic needs an unlocked game");
                                run_once_per_value_change(&main_loop_int_2ec090, &main_loop_data_2cb994, 1, text_11);
                                text_12 = translate_text("720p needs an unlocked game");
                                run_once_per_value_change(display_option_first_setting, &main_loop_data_2cb998, 2, text_12);
                                text_13 = translate_text("TAA needs an unlocked game");
                                run_once_per_value_change(&display_option_second_setting, &main_loop_data_2cb99c, 1, text_13);
                                if (is_menu_open) {
                                    value_99 = main_loop_int_3028dc;
                                    current_pressed_pad_buttons = 0;
                                } else {
                                    current_pressed_pad_buttons = pressed_pad_buttons;
                                    value_99 = main_loop_int_3028dc;
                                    if ((~(uint8)pressed_pad_buttons & 0x84) == 0 && (~(uint8)main_loop_int_3028dc & 0x84) != 0) {
                                        value_100 = 1;
                                    LABEL_448:
                                        main_loop_int_3028dc = current_pressed_pad_buttons;
                                        if ((*(uint64 *)0x9200000834) >= 0)
                                            goto LABEL_464;
                                        if (is_pad_bit_eight_on) {
                                            if (value_100 != 1)
                                                goto LABEL_458;
                                        } else if (!main_loop_int_3028e0) {
                                            goto LABEL_458;
                                        }
                                        if (is_pad_bit_eight_on)
                                            value_101 = is_spooner_camera_active == 0;
                                        else
                                            value_101 = 0;
                                        main_loop_int_3028e0 = value_101;
                                        is_spooner_camera_active = value_101;
                                        ++game_script_call_count;
                                    LABEL_458:
                                        if (is_video_flag_bit21_enabled) {
                                            if (value_100 == 2) {
                                                value_102 = main_loop_int_3028e4 == 0;
                                            LABEL_463:
                                                main_loop_int_3028e4 = value_102 && is_video_flag_bit21_enabled != 0;
                                                menu_command_code = main_loop_int_3028e4 ^ 5;
                                            }
                                        } else if (main_loop_int_3028e4) {
                                            value_102 = 0;
                                            goto LABEL_463;
                                        }
                                    LABEL_464:
                                        if (main_loop_int_3028d0 && !is_pad_bit_eight_on && _bittest((const int32 *)0x9200000844LL, 8u))
                                            (*(uint64 *)GAME_EBC7E00) = 0;
                                        value_103 = 0;
                                        main_loop_int_3028d0 = is_pad_bit_eight_on;
                                        value_104 = 0;
                                        if (!is_pad_bit_eight_on || !_bittest((const int32 *)0x9200000844LL, 8u) ||
                                            ((*(uint64 *)GAME_EBC7E00) & 1) == 0)
                                            goto LABEL_477;
                                        if (is_spooner_camera_active) {
                                            if (main_loop_int_3028d4) {
                                                value_104 = 1;
                                                if (!main_loop_int_3028d8) {
                                                    value_104 = 0;
                                                    (*(uint64 *)GAME_EBC7E00) = 0;
                                                }
                                                goto LABEL_477;
                                            }
                                            is_spooner_camera_active = 0;
                                            ++game_script_call_count;
                                        }
                                        value_104 = 1;
                                    LABEL_477:
                                        main_loop_int_3028d4 = value_104;
                                        main_loop_int_3028d8 = is_spooner_camera_active;
                                        if (is_outfit_protection_enabled && ((*(uint64 *)0x9200000834) & 0x180) != 0)
                                            value_103 = 1 << (is_outfit_protection_enabled + 8);
                                        value_105 = value_103 |
                                                    ((is_display_pad_bit_on != 0) + 2 * (is_weather_pad_bit_one != 0) +
                                                     4 * (is_weather_pad_bit_two != 0) + 8 * (main_loop_int_2ecd78 != 0)) |
                                                    (16 * (main_loop_int_2ecd7c != 0)) | (32 * (is_display_bit5_on != 0)) |
                                                    ((is_display_bit6_on != 0) << 6) | ((is_display_bit7_on != 0) << 7) |
                                                    ((is_pad_bit_eight_on != 0) << 8);
                                        value_106 = 0;
                                        value_107 = 0;
                                        if (main_loop_int_2ec090 <= 1)
                                            value_107 = 1 << (main_loop_int_2ec090 + 11);
                                        value_108 = value_107 | value_105;
                                        if (is_frame_rate_high == 1)
                                            value_106 = ((*(uint64 *)0x9200000834) & 2) << 12;
                                        value_109 = value_106 | ((is_video_flag_bit20_enabled != 0) << 20) |
                                                    ((is_video_flag_bit21_enabled != 0) << 21) | (main_loop_int_3028c8 << 31) | value_108;
                                        if (((*(uint64 *)0x9200000834) & 0x82) != 0)
                                            value_110 = is_frame_rate_high & 3;
                                        else
                                            value_110 = main_loop_int_3028cc;
                                        value_111 = (value_110 << 22) | ((is_pad_modifier_bit_on != 0) << 24) |
                                                    ((is_pad_bit_26_on != 0) << 26) | value_109;
                                        value_112 = 13;
                                        for (i25 = 0; i25 != 3; ++i25) {
                                            if (((int *)&display_option_first_setting)[i25])
                                                value_111 |= 1 << (value_112 + LOW8(((int *)&display_option_first_setting)[i25]));
                                            value_112 += 2;
                                        }
                                        (*(uint64 *)0x9200000840) = value_111;
                                        goto LABEL_493;
                                    }
                                }
                                value_100 = 2 * ((~(uint8)current_pressed_pad_buttons & 0x44) == 0 && (~value_99 & 0x44) != 0);
                                goto LABEL_448;
                            }
                            current_tv_current_buffer_index = tv_current_buffer_index;
                            value_405 = 1;
                        LABEL_1755:
                            value_406 = current_tv_current_buffer_index + 1;
                            value_407 = value_406 % 3u;
                            value_543 = value_406 % 3u;
                            screen_texture_buffer =
                                get_screen_texture_buffer(value_406 % 3u, buffer_1, (uint32 *)&current_hook_pad_read_main_tick_3);
                            if (!screen_texture_buffer)
                                goto LABEL_1795;
                            screen_texture_buffer_2 = screen_texture_buffer;
                            if ((uint32)(menu_frame_counter - main_loop_data_302864[value_407]) < 2)
                                goto LABEL_1795;
                            value_544 = value_407;
                            value_542 = value_405;
                            if (value_405) {
                                fill_black_screen_buffer(screen_texture_buffer, (uint32)current_hook_pad_read_main_tick_3);
                                main_loop_data_302870[value_407] = 0;
                            } else {
                                value_408 = 640;
                                value_409 = 360;
                                if ((uint16)value_464 < 0x280u)
                                    value_408 = value_464;
                                value_498 = value_408;
                                if ((uint16)value_517 < 0x168u)
                                    value_409 = value_517;
                                value_410 = value_409 | (value_408 << 16);
                                value_532 = value_409;
                                value_470 = 360 - value_409;
                                if (main_loop_data_302870[value_544] != value_410) {
                                    fill_black_screen_buffer(screen_texture_buffer, (uint32)current_hook_pad_read_main_tick_3);
                                    main_loop_data_302870[value_544] = value_410;
                                }
                                value_471 = value_470 >> 1;
                                if (!main_loop_byte_302888) {
                                    vector_1.m128_u64[0] = 1132396544;
                                    value_411 = main_loop_long_302880;
                                    value_412 = main_loop_long_302890;
                                    value_413 = main_loop_long_302898;
                                    value_414 = main_loop_long_3028a0;
                                    value_415 = main_loop_long_3028a8;
                                    value_416 = main_loop_long_3028b0;
                                    value_417 = -17719552;
                                    value_418 = 4470912;
                                    value_419 = 1789440;
                                    value_420 = -15038080;
                                    value_421 = 65888432;
                                    for (i26 = 0; i26 != 256; ++i26) {
                                        AT(uint8, value_411, i26) =
                                            (int)(float)((float)(255.0 *
                                                                 (float)((float)((float)(int)i26 / 255.0) *
                                                                         (float)((float)((float)((float)(int)i26 / 255.0) *
                                                                                         (float)((float)((float)((float)(int)i26 / 255.0) *
                                                                                                         0.30530602) +
                                                                                                 0.68217111)) +
                                                                                 0.012522878))) +
                                                         0.5);
                                        value_422 = value_421;
                                        value_421 += 76309;
                                        *(uint16 *)(value_412 + 2 * i26) = value_422 >> 10;
                                        value_423 = value_420;
                                        value_420 += 117489;
                                        *(uint16 *)(value_413 + 2 * i26) = value_423 >> 10;
                                        value_424 = value_419;
                                        value_419 += 67094888;
                                        *(uint16 *)(value_414 + 2 * i26) = value_424 >> 10;
                                        value_425 = value_418;
                                        value_418 += 67073939;
                                        *(uint16 *)(value_415 + 2 * i26) = value_425 >> 10;
                                        value_426 = value_417;
                                        value_417 += 138438;
                                        *(uint16 *)(value_416 + 2 * i26) = value_426 >> 10;
                                    }
                                    value_427 = main_loop_long_3028b8;
                                    for (i27 = 0; i27 != 1024; ++i27) {
                                        value_428 = 575;
                                        value_429 = 0;
                                        if ((uint32)i27 < 0x23F)
                                            value_428 = i27;
                                        value_430 = (uint32)(value_428 - 320);
                                        if (i27 >= 0x140)
                                            value_429 = value_430;
                                        AT(uint8, value_427, i27) = AT(uint8, value_411, value_429);
                                    }
                                    main_loop_byte_302888 = 1;
                                }
                                value_431 = value_471;
                                value_432 = current_television_shared_data_2 + 278528;
                                value_525 = (uint32)(640 - value_498) >> 1;
                                value_547 = value_532;
                                if (value_456 == 1) {
                                    value_433 = main_loop_long_3028b8;
                                    value_434 = main_loop_long_302890;
                                    value_435 = 4 * value_525;
                                    value_472 = main_loop_long_302898;
                                    value_538 = 2LL * (uint32)current_hook_pad_read_main_tick_3;
                                    value_436 = (uint32)(value_517 * value_464) + value_432;
                                    value_501 = main_loop_long_3028a8;
                                    value_550 = (uint32)value_464 >> 1;
                                    value_485 =
                                        screen_texture_buffer_2 + value_435 + value_431 * (uint32)current_hook_pad_read_main_tick_3 + 4;
                                    value_526 = screen_texture_buffer_2 + value_435 +
                                                (uint32)current_hook_pad_read_main_tick_3 * (value_431 + 1) + 4;
                                    value_551 = (uint32)(2 * value_464);
                                    value_437 = 0;
                                    value_533 = main_loop_long_3028a0;
                                    value_518 = value_436 + ((uint32)value_464 >> 1) * ((uint32)value_517 >> 1);
                                    text_35 = (char *)0x44001LL + current_television_shared_data_2 + value_464;
                                    value_541 = main_loop_long_3028b0;
                                    text_34 = (char *)0x44001LL + current_television_shared_data_2;
                                    while (value_437 < value_547) {
                                        value_438 = 0;
                                        value_439 = 0;
                                        while (value_439 < (uint16)value_498) {
                                            value_439 += 2LL;
                                            value_440 = 2 * (uint32)AT(uint8, value_436, value_438);
                                            value_441 = 2 * (uint32)AT(uint8, value_518, value_438);
                                            value_442 = AT(int16, value_472, value_441);
                                            LOW32(value_441) = AT(int16, value_533, value_440) + AT(int16, value_501, value_441);
                                            LOW32(value_440) = AT(int16, value_541, value_440);
                                            value_443 = *(int16 *)(value_434 + 2LL * (uint8)text_34[2 * value_438 - 1]);
                                            *(uint32 *)(value_485 + 8 * value_438 - 4) =
                                                *(uint8 *)(value_433 + ((value_443 + value_442) >> 6) + 320) |
                                                (*(uint8 *)(value_433 + (((int)value_441 + value_443) >> 6) + 320) << 8) |
                                                (*(uint8 *)(value_433 + (((int)value_440 + value_443) >> 6) + 320) << 16) | 0xFF000000;
                                            value_444 = (uint8)text_34[2 * value_438];
                                            *(uint32 *)(value_485 + 8 * value_438) =
                                                *(uint8 *)(value_433 + ((*(int16 *)(value_434 + 2 * value_444) + value_442) >> 6) + 320) |
                                                (*(uint8 *)(value_433 + (((int)value_441 + *(int16 *)(value_434 + 2 * value_444)) >> 6) +
                                                            320)
                                                 << 8) |
                                                (*(uint8 *)(value_433 + (((int)value_440 + *(int16 *)(value_434 + 2 * value_444)) >> 6) +
                                                            320)
                                                 << 16) |
                                                0xFF000000;
                                            LOW32(value_444) = *(int16 *)(value_434 + 2LL * (uint8)text_35[2 * value_438 - 1]);
                                            *(uint32 *)(value_526 + 8 * value_438 - 4) =
                                                *(uint8 *)(value_433 + (((int)value_444 + value_442) >> 6) + 320) |
                                                (*(uint8 *)(value_433 + (((int)value_441 + (int)value_444) >> 6) + 320) << 8) |
                                                (*(uint8 *)(value_433 + (((int)value_440 + (int)value_444) >> 6) + 320) << 16) | 0xFF000000;
                                            LOW32(value_444) = *(int16 *)(value_434 + 2LL * (uint8)text_35[2 * value_438]);
                                            *(uint32 *)(value_526 + 8 * value_438++) =
                                                *(uint8 *)(value_433 + (((int)value_444 + value_442) >> 6) + 320) |
                                                (*(uint8 *)(value_433 + (((int)value_444 + (int)value_441) >> 6) + 320) << 8) |
                                                (*(uint8 *)(value_433 + (((int)value_440 + (int)value_444) >> 6) + 320) << 16) | 0xFF000000;
                                        }
                                        value_518 += value_550;
                                        text_34 += value_551;
                                        value_485 += value_538;
                                        value_526 += value_538;
                                        text_35 += value_551;
                                        value_437 += 2LL;
                                        value_436 += value_550;
                                    }
                                } else {
                                    current_hook_pad_read_main_tick_2 = (uint32)current_hook_pad_read_main_tick_3;
                                    value_445 = main_loop_long_302880;
                                    value_446 = 0;
                                    value_447 = (uint32)current_hook_pad_read_main_tick_3 * (uint64)value_471 + 4 * value_525 +
                                                screen_texture_buffer_2;
                                    while (value_446 != value_532) {
                                        for (i28 = 0; (uint16)value_498 != i28; ++i28)
                                            *(uint32 *)(value_447 + 4 * i28) =
                                                *(uint8 *)(value_445 + (uint8) * (uint32 *)(value_432 + 4 * i28)) |
                                                (*(uint8 *)(value_445 + (uint8)BYTE1(*(uint32 *)(value_432 + 4 * i28))) << 8) |
                                                (*(uint8 *)(value_445 + (uint8)BYTE2(*(uint32 *)(value_432 + 4 * i28))) << 16) | 0xFF000000;
                                        ++value_446;
                                        value_432 += value_484;
                                        value_447 += current_hook_pad_read_main_tick_2;
                                    }
                                }
                                if (AT(uint32, current_television_shared_data_2, 4144) != value_534) {
                                    main_loop_data_302870[value_544] = -1;
                                    goto LABEL_1794;
                                }
                                AT(uint32, current_television_shared_data_2, 48) = value_534;
                                current_tv_current_buffer_index = tv_current_buffer_index;
                                main_loop_int_302860 = menu_frame_counter;
                            }
                            main_loop_byte_30285d = 0;
                            main_loop_data_302864[current_tv_current_buffer_index] = menu_frame_counter;
                            tv_current_buffer_index = value_543;
                            main_loop_byte_302854 = value_542;
                        LABEL_1794:
                            value_87 = value_475;
                            goto LABEL_1795;
                        }
                    LABEL_1749:
                        current_tv_current_buffer_index = tv_current_buffer_index;
                        goto LABEL_1755;
                    }
                    current_pad_hook_shared_pointer = (uint32 *)pad_hook_shared_pointer;
                    if (current_menu_delay_setting == 100 || pad_hook_shared_pointer != 0) {
                        if (pad_hook_shared_pointer != 0 && current_menu_delay_setting == 100) {
                            game_8746B50(game_global_pointer_2, pad_hook_shared_pointer);
                            pad_hook_shared_pointer = 0;
                        LABEL_313:
                            LOW32(current_pad_hook_shared_pointer) = 0;
                            goto LABEL_314;
                        }
                        if (!pad_hook_shared_pointer)
                            goto LABEL_313;
                    } else {
                        current_pad_hook_shared_pointer = (uint32 *)game_331BB30(game_global_pointer_2, 130804751);
                        pad_hook_shared_pointer = (int64)current_pad_hook_shared_pointer;
                        if (!current_pad_hook_shared_pointer) {
                            main_loop_byte_3025a0 = 1;
                            goto LABEL_313;
                        }
                    }
                    vector_1.m128_i32[1] = vector_2.m128_i32[1];
                    vector_1.m128_f32[0] = (float)current_menu_delay_setting / 100.0;
                    current_pad_hook_shared_pointer[6] = 0;
                    current_pad_hook_shared_pointer[4] = vector_1.m128_i32[0];
                    current_pad_hook_shared_pointer[2] = vector_1.m128_i32[0];
                LABEL_314:
                    if (value_79)
                        write_log_line("radio: volume %d -> %d percent, controller %x", main_loop_int_2cb988, current_menu_delay_setting,
                                       (uint32)current_pad_hook_shared_pointer);
                    main_loop_int_2cb988 = current_menu_delay_setting;
                    goto LABEL_317;
                }
                game_global_pointer = read_game_global_pointer(GAME_E133F80);
                if (game_global_pointer == 0 || (*(uint64 *)GAME_E133F88) >= 0x801u ||
                    (uint32)((*(uint64 *)GAME_E133F8C) - 8193) < 0xFFFFE11F) {
                    value_47 = value_486;
                    value_46 = value_502;
                    goto LABEL_252;
                }
                value_47 = value_486;
                value_46 = value_502;
                value_57 = (*(uint64 *)GAME_E133F88);
                value_58 = (*(uint64 *)GAME_E133F8C);
                value_56 = 0;
                value_59 = 0;
                value_530 = value_53;
                value_499 = value_55;
                value_474 = (*(uint64 *)GAME_E133F88);
                value_465 = (*(uint64 *)GAME_E133F8C);
                while (1) {
                    if (value_57 == value_59) {
                        value_55 = value_499;
                        goto LABEL_284;
                    }
                    value_60 = *(uint32 *)(4LL * (((uint32)value_59 >> 5) & 0x3FFFFFF) + GAME_E12CBB0);
                    if (_bittest(&value_60, value_59)) {
                        if (!AT(uint8, value_59, GAME_E12D658))
                            break;
                    }
                LABEL_282:
                    ++value_59;
                    game_global_pointer += value_58;
                }
                value_61 = AT(uint16, game_global_pointer, 52);
                pointer_32 = *(int64 **)game_global_pointer;
                if (value_61 > 0xCC) {
                    value_63 = 0;
                } else {
                    value_62 = radio_channel_volumes[value_61 >> 5];
                    value_63 = _bittest(&value_62, value_61);
                }
                value_64 = 1;
                if (value_47 != value_61 && value_46 != value_61 && value_530 != value_61) {
                    value_65 = value_56;
                    is_audio_voice_marked_2 = is_audio_voice_marked(value_61);
                    value_58 = value_465;
                    value_57 = value_474;
                    value_46 = value_502;
                    value_47 = value_486;
                    value_56 = value_65;
                    value_64 = value_63 | is_audio_voice_marked_2;
                }
                value_66 = AT(uint16, game_global_pointer, 8);
                if (value_478 == value_61 && value_66 != -1)
                    int_2f2c2c = menu_frame_counter;
                if (value_66 != -1 && (uint16)value_61 < 0xCDu && is_radio_pad_blocked)
                    atomic_or(&data_2f2ae0[value_61 >> 5], 1 << value_61);
                value_67 = (int64)pointer_32;
                if (pointer_32 == (int64 *)GAME_A795598) {
                    if ((value_64 & 1) == 0) {
                    LABEL_281:
                        value_56 += *(uint64 *)game_global_pointer == (uint64)&menu_audio_mixer_callback;
                        goto LABEL_282;
                    }
                } else if (pointer_32 == &menu_audio_mixer_callback) {
                    if ((value_64 & 1) != 0)
                        goto LABEL_281;
                } else {
                    value_68 = value_56;
                    is_valid = is_valid_pointer(pointer_32);
                    value_58 = value_465;
                    value_57 = value_474;
                    value_56 = value_68;
                    value_46 = value_502;
                    value_47 = value_486;
                    is_game_state_four_2 = is_valid == 0;
                    value_67 = (int64)pointer_32;
                    if (is_game_state_four_2 || pointer_32[1] != GAME_87732C0)
                        goto LABEL_281;
                }
                current_menu_audio_mixer_callback = (int64)&menu_audio_mixer_callback;
                if ((value_64 & 1) == 0)
                    current_menu_audio_mixer_callback = GAME_A795598;
                atomic_compare_exchange((volatile int64 *)game_global_pointer, current_menu_audio_mixer_callback, value_67);
                goto LABEL_281;
            }
            main_loop_int_2df3c0 = menu_frame_counter;
        LABEL_176:
            ++game_native_call_count;
            goto LABEL_177;
        }
        value_18 = AT(uint32, data_shared_block, 8);
        current_data_shared_sequence = data_shared_sequence;
        if (value_18 == data_shared_sequence) {
            is_game_state_four_2 = AT(uint32, data_shared_block_2, 28) == 0;
            main_loop_byte_2df3ac = 0;
            if (is_game_state_four_2) {
                data_load_failure_count = 0;
                value_19 = main_loop_int_2cb970;
                if (main_loop_int_2cb970 >= 0LL) {
                    random_event_counter = 0;
                    value_20 = main_loop_int_301f94 + cached_record_sizes[main_loop_int_2cb970];
                    cached_record_sizes[main_loop_int_2cb970] = value_20;
                    if (value_20 == data_268180[5 * value_19 + 1])
                        write_log_line("data: resident table %d in (%d pages)", value_19, cached_record_sizes[value_19]);
                LABEL_83:
                    main_loop_int_2cb970 = -1;
                    if (data_request_count != main_loop_int_301f8c) {
                        main_loop_int_301f8c = data_request_count;
                        ++game_native_call_count;
                    }
                    goto LABEL_85;
                }
                value_37 = 1;
                goto LABEL_149;
            }
        } else {
            if ((uint32)(menu_frame_counter - main_loop_int_2df3bc) < 0x12C)
                goto LABEL_177;
            main_loop_byte_2df3ac = 0;
        }
        if (main_loop_int_2cb970 >= 0) {
            main_loop_int_301f98 = menu_frame_counter + 900;
            if (!random_event_counter++) {
                value_21 = 0;
                text = "no answer";
                if (value_18 == data_shared_sequence) {
                    text = "errno";
                    value_21 = -AT(uint32, data_shared_block_2, 28);
                }
                write_log_line("data: resident tables paused (%s %d)", text, value_21);
            }
            goto LABEL_83;
        }
        value_37 = 0;
    LABEL_149:
        current_cached_record_states = cached_record_states;
        for (i29 = 0; i29 != 24; ++i29) {
            if (*current_cached_record_states == 1) {
                value_39 = 2;
                if (!value_37) {
                    value_39 = 0;
                    cached_record_keys[i29] = 0;
                }
                *current_cached_record_states = value_39;
            }
            ++current_cached_record_states;
        }
        if (value_37) {
            if (!data_load_status) {
                current_data_request_buffer = data_request_buffer;
                current_data_request_buffer_2 = 0;
                for (i30 = 0; i30 != 24; ++i30) {
                    if (cached_record_keys[i30] == 16777217)
                        current_data_request_buffer_2 = (uint32 *)current_data_request_buffer;
                    current_data_request_buffer += 512;
                }
                text_4 = "differs, tables off";
                if (current_data_request_buffer_2) {
                    value_42 = current_data_request_buffer_2[2];
                    if (*current_data_request_buffer_2 ^ 0x3154444C | value_42 ^ 0x335DC4D ||
                        (value_42 = 53861453, current_data_request_buffer_2[1] != 2294784)) {
                        data_load_status = -1;
                        value_43 = value_42;
                    } else {
                        data_load_status = 1;
                        value_43 = 53861453;
                        text_4 = "ok";
                    }
                } else {
                    data_load_status = -1;
                    value_43 = 0;
                }
                write_log_line("data: data.bin sum %x, this image %x: %s", value_43, 53861453, text_4);
            }
        } else {
            value_40 = (uint32)++data_load_failure_count;
            if (value_18 == current_data_shared_sequence) {
                text_2 = "read failed, errno";
                current_has_data_argument_error = has_data_argument_error | (AT(uint32, data_shared_block_2, 28) == -22);
                has_data_argument_error = current_has_data_argument_error;
                value_41 = (uint32)-AT(uint32, data_shared_block_2, 28);
            } else {
                current_has_data_argument_error = has_data_argument_error;
                value_41 = 0;
                text_2 = "no answer from the helper";
            }
            text_3 = ": old loader, restart the game with the new one";
            if (!current_has_data_argument_error)
                text_3 = data_265828;
            write_log_line("data: %s %d (%d)%s", text_2, value_41, value_40, text_3);
        }
        goto LABEL_176;
    }
    if (value_4 && ((*(uint64 *)0x9200000810) == 1 || (*(uint64 *)0x9200000810) == 3)) {
        (*(uint64 *)0x9200000818) = 0;
        (*(uint64 *)0x9200000810) = 2;
        (*(uint64 *)0x9200000814) = 1;
    }
    return value_3;
}

// Entry point that hooks the controller read and waits until told to leave. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 start(int64 arg_1) {
    int64 value_1, value_2, value_3;
    int32 buffer_1[16];

    value_1 = AT(uint64, arg_1, 16);
    value_2 = AT(uint64, value_1, GAME_A3EA780);
    if (value_2) {
        original_pad_read = AT(uint64, value_1, GAME_A3EA780);
        loader_arguments = arg_1;
        atomic_or(buffer_1, 0);
        AT(uint64, value_1, GAME_A3EA780) = hook_pad_read_main_tick;
        AT(uint32, arg_1, 12) = 1;
        while (!AT(uint32, arg_1, 8))
            (*(void (**)(int64))(arg_1 + 24))(16000);
        AT(uint64, value_1, GAME_A3EA780) = value_2;
        release_blur_requests();
        AT(uint32, arg_1, 12) = 0;
    }
    return 0;
}

// Probably: tells whether a progress counter is at least six.
int64 is_load_stage_reached(void) {
    return sky_flight_stage >= 6;
}

// ============================================================================
//  Running Once
// ============================================================================

extern _UNKNOWN loc_4;

// Calls a queued function with its stored arguments and keeps the results.
char *run_queued_game_thread_call(int64 arg_1) {
    int64 value_1;
    char *result;
    uint64 buffer_1[16];
    uint64 buffer_2[7];

    result = *(char **)(arg_1 + 64);
    if (result && AT(uint32, arg_1, 72)) {
        value_1 = 0;
        memset(buffer_2, 0, 32);
        while (value_1 != 16) {
            buffer_1[value_1] = *(uint64 *)(arg_1 + 8 * value_1 + 80);
            ++value_1;
        }
        if (AT(int, arg_1, 76) < 0)
            buffer_2[0] = ((int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64, double))result)(
                buffer_1[0], buffer_1[1], buffer_1[2], buffer_1[3], buffer_1[4], buffer_1[5], 0.0);
        else
            ((void (*)(double))result)(0.0);
        for (result = 0; result != (char *)&loc_4; ++result)
            *(uint64 *)(arg_1 + 8LL * (uint64)result + 208) = buffer_2[(uint64)result];
        --AT(uint32, arg_1, 72);
        ++AT(uint64, arg_1, 240);
    }
    return result;
}

// Probably: when a value matches the stored one, flips it, counts a change and runs an action.
int64 run_once_per_value_change(uint32 *pointer_1, uint32 *pointer_2, int arg_1, int64 text) {
    int64 result;

    if (*pointer_1 == arg_1) {
        result = (uint32)*pointer_2;
        if ((int)result >= 0 && (*(uint64 *)0x9200000834) < 0) {
            if (is_menu_open) {
                *pointer_1 = (arg_1 ^ 3) - result;
                ++game_script_call_count;
                return show_refusal_message((void *)text);
            }
        }
    } else {
        result = (uint32)*pointer_1;
        *pointer_2 = result;
    }
    return result;
}

// Probably: true while a state stamped within the last 20 frames is active.
int64 is_recent_activity_flag_set(void) {
    int64 result;

    result = 0;
    if (is_spooner_mode_on && !is_game_input_blocked && !integrity_block_frame) {
        if (spooner_activity_flags)
            return (uint32)(menu_frame_counter - int_2ed904) < 0x14;
    }
    return result;
}

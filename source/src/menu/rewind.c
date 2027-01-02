// ============================================================================
//  Rewind
//  Time rewind: recording entities, peds and vehicle damage and playing the
//  history backwards.
//
//  In this file:
//    Rewind Control                               18
//    Choosing Entities                            12
//    Recording History                            11
//    Playback                                     16
//    Vehicle Damage                               23
//    Ped States                                   17
//    History Lookup                               13
//    Ghosts And Effects                           10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Rewind Control
// ============================================================================

extern _UNKNOWN loc_9A;

// Records and plays back the rewind with its sound and time scale.
void update_time_rewind(int arg_1, int arg_2, double amount_1) {
    Vec128 vector_1, vector_2, rotate_vector, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31, current_spawn_particle_data_2, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        rotate_vector_2, vector_39, rotate_vector_3, vector_40;
    Vec128 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, rotate_vector_4, vector_48, vector_49,
        rotate_vector_5, vector_50, vector_51, vector_52;
    Vec128 vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63,
        vector_64, vector_65, vector_66;
    Vec128 vector_67, vector_68, vector_69, vector_70, vector_72, vector_74, vector_75, vector_76, vector_77, rotate_vector_6, vector_80,
        vector_81, vector_82, vector_83;
    Vec128 vector_84, vector_85, vector_86, vector_87, rotate_vector_7;
    int value_1, value_7, i, value_15, current_is_menu_open, value_21, value_22, value_29, value_30, value_34, value_35, value_36,
        history_blend_frames, value_60;
    int history_blend_frames_2, value_76, recreate_removed_ped_state_2, value_79, entity_handle_limited, recreate_removed_ped_state_3,
        value_102, value_116, value_118, value_123, value_124, value_128, particle_anchor_slot_2, value_137;
    int value_140, value_143, value_149, value_150, particle_anchor_slot_3, value_159, value_161, value_165, value_172, value_173,
        value_179, value_182, value_184, free_draw_slots;
    int value_189, project_world_to_screen_2, value_195, value_198, value_200, value_214, value_217, value_218, value_220, i17, value_221,
        value_222, value_240, value_244;
    int value_245, value_251, value_252, value_266, value_272, resource_slot_index, value_276, value_280, entity_recording_id, value_283,
        value_288, value_292, value_294, value_295;
    int value_296, value_298, value_299, is_valid, value_303, value_304, value_305, value_307, value_308, value_309, value_313, value_314,
        value_321, value_323;
    int value_335, value_336, value_338, value_340, value_346, value_351, weapon_stats, value_354, value_358, value_361, value_368,
        value_369, resource_slot_index_2, value_377;
    int value_379, value_386, value_391, value_400, value_403, value_409, value_412, value_413, value_414, value_415, value_419, value_420,
        value_424, position_native_bool;
    int indexed_native_point, value_425, value_430, value_432, value_433, value_434, value_438, has_deformation_data_3, value_447,
        value_455, value_456, value_457, value_464, value_465;
    int value_466, value_475, value_479, value_480, value_481, value_483, value_486, value_489, value_490, pack_float_color_2,
        vehicle_ped_is_3, value_500, value_504, value_516;
    int value_519, has_ped_task_2, ped_component_value, value_527, value_528, value_532, value_545, value_547, is_valid_2, value_569,
        position_native_bool_2, value_579, value_581, value_582;
    int value_584, value_588;
    bool value_2, value_4, value_18, value_168, value_263, value_387, value_388, value_461, value_469, pointer_safely_5, value_484,
        value_485, value_501, is_ped_in_distant_fragment;
    bool value_568;
    uint32 value_3, rewind_history_length_2, rewind_frame, value_53, value_58, vehicle_ped_is, value_59, value_80, value_85,
        vehicle_ped_is_2, value_93, value_100, value_105, value_106;
    uint32 value_107, value_125, value_126, value_134, value_135, value_138, jj, value_158, value_180, value_181, value_247, value_248,
        value_250, value_271;
    uint32 i25, value_291, value_322, value_324, value_345, value_352, value_359, value_364, value_370, value_371, value_380, value_394,
        value_398, reserve_ring_bytes_2;
    uint32 value_471, value_478, value_482, vehicle_ped_is_4, weapon_index, ped_ammo_type, native_point_count_2, value_514, value_518,
        value_521, value_522, value_523, value_524, swap_triple_buffer_slot_2;
    uint32 value_544;
    int64 entity, value_5, ped_vehicle, entity_2, value_6, value_8, value_9, value_11, value_12, value_13,
        current_time_effect_duration_choice, value_23, rewind_history_length, value_28;
    int64 value_32, value_39, value_41, value_42, value_49, value_50, value_52, value_54, value_57, value_61, value_62, value_64, value_67,
        value_69;
    int64 value_70, value_72, value_73, m, value_75, entity_3, ped_motion_object, value_82, value_84, value_87, n, j, value_97,
        tracked_entity;
    int64 tracked_entity_2, k, value_98, ped_2, tracked_entity_3, model_fragment_data, value_101, entity_4, value_104, value_108,
        current_spawn_particle_data, value_111, ii, value_112;
    int64 value_114, value_120, value_122, value_127, value_130, value_131, effect_resource, value_132, value_133, value_136, effect_entity,
        mm, value_141, value_142;
    int64 value_145, kk, pool_object, pool_object_2, value_146, value_151, value_153, value_155, distance_based_end_time_2, value_156,
        value_160, value_162, value_169, value_170;
    int64 value_175, time_microseconds_7, value_178, rewind_ghost_entity, rewind_ghost_entity_2, entity_5, entity_6, value_183, value_185,
        current_box_world_position_xy, value_187, value_188, value_190, value_196;
    int64 value_197, i12, i13, current_rewind_history_data, recorded_vehicle_2, value_202, current_rewind_history_data_2,
        current_rewind_tracking_block, value_204, ped_component, pointer_safely, pointer_safely_2, value_205, i14;
    int64 typed_pool_entry_2, value_208, i15, value_209, tracked_entity_4, tracked_entity_5, value_210, i16, value_223, value_231,
        value_232, value_233, value_234, i19;
    int64 value_237, current_spawn_particle_data_4, value_242, value_243, i21, game_global_pointer, value_256, effect_resource_2,
        effect_entity_3, value_257, value_258, value_260, value_264, i24;
    int64 value_267, ped_handle, value_268, value_269, value_270, value_273, current_spawn_particle_data_5, value_274, value_275, value_278,
        i23, value_279, value_281, value_282;
    int64 value_284, current_camera_frame_data, value_285, current_rewind_vehicle_list, value_286, value_290, entity_7, entity_8,
        current_rewind_effect_job_data, game_global_pointer_2, value_301, value_302, value_306, value_310;
    int64 value_311, value_312, value_315, value_316, value_320, value_325, value_326, value_327, value_328, value_329, value_330,
        value_331, value_332, value_339;
    int64 value_348, i2, value_350, current_spawn_particle_data_10, current_spawn_particle_data_11, value_355,
        current_spawn_particle_data_12, value_357, i3, pool_object_3, current_spawn_particle_data_13, current_spawn_particle_data_14,
        value_360, value_362;
    int64 value_363, value_365, value_366, value_367, value_372, value_373, value_375, i6, pool_object_slot, current_spawn_particle_data_15,
        pool_object_slot_2, value_382, value_384, value_390;
    int64 i7, value_392, value_395, entity_model_hash, value_396, value_399, value_401, value_404, current_spawn_particle_data_16,
        value_406, value_407, value_408, value_410, value_411;
    int64 value_421, value_422, value_427, value_428, value_429, value_431, current_rewind_history_data_4, value_436, value_439, value_440,
        value_441, value_442, value_443, value_445;
    int64 recorded_vehicle_3, recorded_vehicle_4, current_rewind_history_data_5, value_450, value_451, value_453, i9, pose_entity,
        value_468, pointer_safely_3, pointer_safely_4, value_470, value_473, value_476;
    int64 value_477, value_487, value_488, value_491, value_492, value_495, value_497, value_505, value_506, pose_entity_2, history_state,
        history_state_2, pose_entity_3, value_508;
    int64 value_509, value_510, value_511, value_513, value_515, tracked_entity_6, typed_pool_entry_5, typed_pool_entry_7, value_525,
        pointer_safely_6, current_camera_frame_data_2, value_533, value_536, value_537;
    int64 value_538, value_539, tracked_entity_7, tracked_entity_8, ped_component_2, pointer_safely_7, i10, value_541, ped_component_3,
        ped_component_4, i11, entity_9, value_546, value_550;
    int64 value_552, entity_model_hash_3, value_555, value_556, value_557, ped_component_5, pointer_safely_8, pointer_safely_9, value_565,
        value_566, value_573, value_575, value_576, value_577;
    int64 value_578, text, value_583, value_585;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, slerp_quaternions_2, wide_16, wide_17, wide_18, wide_19, wide_20, time_microseconds_8, wide_21, wide_22, wide_23,
        wide_24, wide_25, wide_26;
    int128 wide_27, wide_28, wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40;
    int128 wide_41, wide_42, wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, tracked_entity_slot_2;
    char value_10, value_33, value_63, ped_task_list, value_77, value_86, entity_population_type, particle_anchor_slot, value_144,
        value_176, value_277, value_341, value_342, value_353;
    char i4, value_449, value_458, value_459, value_460, value_494, value_543;
    uint64 time_microseconds, time_microseconds_2, time_microseconds_3, value_19, value_20, time_microseconds_4, value_24, value_25,
        value_26, value_27, value_31, value_37, value_38, value_40;
    uint64 value_45, value_46, value_47, value_48, value_51, value_55, value_56, value_65, value_66, value_68, value_71, value_74, value_78,
        value_81;
    uint64 value_83, value_88, value_89, value_90, value_92, value_94, value_95, value_96, ped, value_99, value_103, ped_3, value_109,
        value_110;
    uint64 value_113, value_115, value_117, value_119, value_121, distance_based_end_time, value_129, value_139, value_147, value_152,
        value_157, value_163, value_164, value_166;
    uint64 value_167, value_171, value_174, value_177, value_199, value_201, value_203, typed_pool_entry, value_207, ped_4, value_211,
        value_212, value_213, value_216;
    uint64 value_219, value_226, value_227, i18, value_230, value_241, i20, value_249, value_255, i22, value_259, value_261, value_262,
        value_265;
    uint64 value_293, current_spawn_particle_data_6, value_297, value_300, nn, i1, current_spawn_particle_data_7, value_318, value_319,
        value_333, value_334, value_337, value_343, current_spawn_particle_data_9;
    uint64 i5, value_376, value_378, value_381, value_383, value_385, ped_5, time_microseconds_9, value_393, value_397, value_402,
        value_405, value_416, current_spawn_particle_data_17;
    uint64 value_418, value_423, value_426, current_rewind_history_data_3, value_435, value_437, i8, value_446, value_448, value_452,
        value_454, value_462, value_463, value_467;
    uint64 value_472, value_493, current_rewind_history_data_6, value_496, typed_pool_entry_3, value_498, value_499, value_502, value_503,
        value_507, value_512, typed_pool_entry_4, value_520, typed_pool_entry_6;
    uint64 value_526, value_529, value_530, value_531, value_534, value_535, value_548, value_549, value_551, value_553, value_554,
        value_558, value_559, value_561;
    uint64 value_564, value_567, ped_6, value_570, value_572, value_574, value_580, value_586, value_587, current_spawn_particle_data_20;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_9, amount_10, effect_elapsed_seconds, amount_11,
        distance_based_end_time_3, distance_based_end_time_4, amount_12, amount_13, time_microseconds_6;
    float amount_14, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, vector_length, amount_24, amount_25,
        amount_26, amount_27, distance_squared;
    float amount_28, amount_29, amount_30, amount_31, amount_32, fractal_noise, amount_33, amount_34, fractal_noise_2, amount_35,
        hash_noise_value_2, amount_36, amount_37, amount_38;
    float amount_39, amount_40, amount_41, value_noise, amount_42, fractal_noise_3, amount_43, amount_44, amount_45, amount_46, amount_47,
        amount_48, amount_49, amount_50;
    float amount_51, amount_52, amount_53, amount_54;
    int32 value_14, value_16, value_17, value_148, value_191, value_192, value_206, value_228, value_229, value_235, value_236, value_238,
        value_239, value_246;
    int32 native_point_count, value_254, value_287, value_317, value_344, value_374, value_444, value_517, value_560, value_563, value_571;
    double amount_7, amount_8, normalize_vector4_2, dot_product_4d_2, normalize_vector4_3, dot_product_4d_3, normalize_vector4_4,
        dot_product_4d_4, dot_product_4d_5, dot_product_4d_6, normalize_vector4_5, dot_product_4d_7, amount_15, atan2_approx_2;
    double amount_23, smoothstep_range_2, smoothstep_range_3, smoothstep_range_4, smoothstep_range_5, smoothstep_range_6,
        smoothstep_range_7, smoothstep_range_8, smoothstep_range_9;
    int8 value_43, value_44, value_389;
    Vec128 vector_12, vector_18, vector_73;
    int is_same_record_key_2, is_tracked_entity_persistent_2, is_entity_still_tracked_2, is_entity_still_tracked_3,
        is_camera_system_ready_2, is_game_busy_or_paused_2, is_game_busy_or_paused_3, has_deformation_data_2;
    uint8 value_91;
    uint32 value_154, value_193, value_194, value_215, value_224, value_225, value_289, value_356, value_474;
    int64 time_microseconds_5, value_347, time_microseconds_10, time_microseconds_11;
    int64 value_186, value_349, value_562;
    int value_253;
    int16 value_417, value_540, value_542;
    Vec256 vector_71, vector_78, vector_79;
    Vec128 *current_rewind_shared_state;
    Vec128 *current_rewind_shared_state_2;
    int64 *recorded_vehicle;
    uint64 *current_rewind_shared_state_3;
    Vec128 *pointer_1;
    Vec128 *pointer_2;
    uint64 *current_rewind_shared_state_4;
    uint64 *current_rewind_shared_state_5;
    uint64 *current_rewind_shared_state_6;
    Vec128 *pointer_3;
    uint64 *current_rewind_shared_state_7;
    uint64 *current_rewind_shared_state_8;
    Vec128 *pointer_4;
    Vec128 *current_rewind_shared_state_9;
    uint64 *current_rewind_shared_state_10;
    Vec128 *pointer_5;
    Vec128 *current_rewind_shared_state_11;
    double *pointer_6;
    Vec256 *pointer_7;
    uint64 *pointer_8;
    uint128 *pointer_9;
    char *text_1;
    int *pointer_10;
    uint16 *pointer_11;
    uint128 *pointer_12;
    uint64 *effect_entity_2;
    uint8 *current_effect_entity_slots;
    uint64 *current_rewind_shared_state_12;
    Vec128 *pointer_13;
    uint64 *current_rewind_shared_state_13;
    Vec128 *pointer_14;
    uint64 *current_rewind_shared_state_14;
    uint64 *entity_pool;
    Vec128 *current_spawn_particle_data_3;
    char *text_2;
    uint32 *m128_i32;
    Vec128 *pointer_15;
    uint64 *pointer_16;
    Vec256 *pointer_17;
    Vec128 *pointer_18;
    uint8 *pointer_19;
    Vec128 *pointer_20;
    uint32 *pointer_21;
    uint64 *pointer_22;
    Vec128 *pointer_23;
    uint32 *pointer_24;
    uint64 *current_rewind_shared_state_15;
    uint32 *current_spawn_particle_data_8;
    char *text_3;
    uint64 *pointer_25;
    uint32 *pointer_26;
    uint32 *pointer_27;
    int128 *pointer_28;
    uint32 *pointer_29;
    float *pointer_30;
    uint64 *pointer_31;
    float *pointer_32;
    uint32 *current_spawn_particle_data_18;
    char *text_4;
    uint128 *pointer_33;
    const void *pointer_34;
    uint64 *pointer_35;
    uint64 *entity_pool_2;
    uint64 *entity_pool_3;
    uint64 *entity_model_hash_2;
    int128 *current_rewind_shared_state_16;
    int128 *current_rewind_shared_state_17;
    float *history_state_3;
    int *current_rewind_longest_frame_us;
    uint128 *tracked_entity_slot;
    uint128 *pointer_36;
    uint32 *pointer_37;
    uint16 *pointer_38;
    uint16 *pointer_39;
    uint8 *pointer_40;
    uint128 *m128_f32;
    char *text_5;
    int64 *game_global_pointer_3;
    uint32 *game_global_pointer_4;
    Vec128 *current_spawn_particle_data_19;
    int *pointer_41;
    uint32 *pointer_42;
    Vec128 *pointer_43;
    Vec128 *pointer_44;
    uint64 buffer_1[4];
    uint8 current_rewind_shared_state_18[4811];
    uint32 buffer_2[2];
    uint128 buffer_3[9];
    char *text_6;
    uint8 entity_position[48];
    double *pointer_45;
    Vec128 *pointer_46;
    Vec128 *pointer_47;
    Vec128 *current_rewind_shared_state_19;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_6 = 0;
    value_428 = 0;
    current_rewind_shared_state = (Vec128 *)rewind_shared_state;
    if (rewind_shared_state && (is_rewind_active || AT(uint32, rewind_shared_state, 2460) || (uint32)is_rewind_busy())) {
        if (!current_rewind_shared_state[1667].m128_i32[2]) {
            if (!current_rewind_shared_state[1667].m128_i32[1] ||
                (restore_time_scale_after_rewind(current_rewind_shared_state), !current_rewind_shared_state[1667].m128_i32[2])) {
                if ((arg_2 & 0x15) == 0 && current_rewind_shared_state[1667].m128_i32[3])
                    restore_player_after_rewind(current_rewind_shared_state);
            }
        }
        value_2 = (arg_2 & 0x55) == 0 && (LOW8(value_1) = is_game_flag_set(), !value_1) && !player_state_flags && !is_sky_switch_active();
        if (!current_rewind_shared_state[1667].m128_i32[2]) {
            if (!is_camera_system_ready() ||
                (stop_rewind_visuals((arg_2 & 0x55) == 0, amount_1), !current_rewind_shared_state[1667].m128_i32[2])) {
                if ((uint32)has_pending_rewind_restores() != 0 && (arg_2 & 0x15) == 0)
                    reset_rewind_tracking(1);
            }
        }
        current_rewind_shared_state_19 = current_rewind_shared_state;
        value_3 = value_2;
        if (!arg_1)
            goto LABEL_21;
        value_4 = 0;
        if (arg_2 || !is_rewind_active || !value_2)
            goto LABEL_22;
        if (is_spooner_mode_on || is_custom_camera_view_active || is_map_switch_streaming || is_emote_wheel_enabled ||
            selected_time_effect_entry || is_time_rewind_blocked)
        LABEL_21:
            value_4 = 0;
        else
            value_4 = (*(uint64 *)GAME_D05CEC0) == 0;
    LABEL_22:
        rotate_vector.m128_u64[1] = 0;
        memset(&vector_79, 0, sizeof(vector_79));
        vector_77 = AS(Vec128, 0u);
        memset(&vector_78, 0, sizeof(vector_78));
        if (!value_2 || !value_4 && !current_rewind_shared_state_19[1667].m128_i32[2])
            goto LABEL_28;
        memset(current_rewind_shared_state_18, 0, 32);
        if (!get_player_ped(&vector_78))
            goto LABEL_28;
        entity = get_entity_from_handle(&vector_78);
        *(uint64 *)vector_79.m256_f32 = entity;
        if (!entity)
            goto LABEL_28;
        if (entity != read_game_global_pointer(GAME_E0DBCB0))
            goto LABEL_28;
        if (!(uint32)get_pool_handle_of_pointer(GAME_E0ECE80, *(uint64 *)vector_79.m256_f32, &vector_77.m128_i32[3]))
            goto LABEL_28;
        value_5 = *(uint64 *)vector_79.m256_f32;
        vector_77.m128_u64[0] = get_entity_model_hash(*(int64 *)vector_79.m256_f32);
        if (!vector_77.m128_u64[0])
            goto LABEL_28;
        vector_77.m128_i32[2] = AT(uint32, value_5, 156);
        ped_vehicle = get_ped_vehicle((int128 *)&vector_78, &vector_78.m256_f32[4]) ? get_entity_from_handle(&vector_78.m256_f32[4]) : 0LL;
        *(uint64 *)&vector_79.m256_f32[2] = ped_vehicle;
        if (ped_vehicle != get_model_fragment_data(*(int64 *)vector_79.m256_f32))
            goto LABEL_28;
        if (*(uint64 *)&vector_79.m256_f32[2]) {
            if (!is_live_vehicle_pointer(*(int64 *)&vector_79.m256_f32[2], 0))
                goto LABEL_28;
            recorded_vehicle = *(int64 **)&vector_79.m256_f32[2];
            if (!get_entity_model_hash(*(int64 *)&vector_79.m256_f32[2]) || !is_automobile_entity(recorded_vehicle) ||
                !(uint32)can_vehicle_take_damage_state(recorded_vehicle) || get_carried_or_linked_ped(*(int64 *)&vector_79.m256_f32[2])) {
                goto LABEL_28;
            }
        } else {
            rotate_vector.m128_u64[1] = *(uint64 *)&vector_78.m256_f32[2];
            *(uint128 *)vector_71.m256_f32 = *(uint128 *)vector_78.m256_f32;
            *(uint64 *)&vector_71.m256_f32[4] = 0;
            call_native_with_result(NATIVE_GET_VEHICLE_PED_IS_ENTERING, &vector_71, 3, current_rewind_shared_state_18);
            if (*(uint128 *)current_rewind_shared_state_18 == 0)
                call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, current_rewind_shared_state_18);
        }
        wide_1 = *(uint128 *)vector_79.m256_f32;
        entity_2 = get_entity_from_handle(current_rewind_shared_state_18);
        *(uint64 *)&vector_79.m256_f32[4] = 0;
        vector_79.m256_f32[6] = 0.0;
        rotate_vector_7.m128_u64[0] = entity_2;
        if (*((uint64 *)&wide_1 + 1) && is_live_vehicle_pointer(*((int64 *)&wide_1 + 1), (int64)&vector_79.m256_f32[5])) {
            value_7 = AT(uint32, wide_1, 156) & 0x1FFFF;
            for (i = 0;; ++i) {
                if (i == 16) {
                    value_10 = 2;
                    vector_79.m256_f32[4] = *(float *)(*((uint64 *)&wide_1 + 1) + 156LL);
                    BYTE1(vector_79.m256_f32[6]) = 16;
                    goto LABEL_75;
                }
                if ((uint32)get_vehicle_seat_occupant(*((int64 *)&wide_1 + 1), (uint32)wide_1, value_6) == value_7)
                    break;
            }
            vector_79.m256_f32[4] = *(float *)(*((uint64 *)&wide_1 + 1) + 156LL);
            BYTE1(vector_79.m256_f32[6]) = wide_1;
            value_10 = 2 - (call_native_int(NATIVE_IS_PED_SITTING_IN_ANY_VEHICLE, (int128 *)&vector_78, 2, 0, 0, 0) & 1);
        LABEL_75:
            LOW8(vector_79.m256_f32[6]) = value_10;
        } else if (rotate_vector_7.m128_u64[0]) {
            *(double *)rotate_vector.m128_u64 = get_entity_position(wide_1 + 64);
            vector_87 = rotate_vector;
            if ((uint32)read_bounds_with_height_check(*((int64 *)&wide_1 + 1), entity_position, &vector_75)) {
                value_8 = rotate_vector_7.m128_u64[0] + 64;
                get_entity_rotation_quaternion((double *)(rotate_vector_7.m128_u64[0] + 64));
                vector_3 = v_mulps(rotate_vector, (Vec128)block_240d20);
                value_9 = rotate_vector_7.m128_u64[0];
                vector_85 = vector_3;
                *(double *)vector_3.m128_u64 = get_entity_position(value_8);
                rotate_vector = AS(Vec128, rotate_vector_by_quaternion(AS(vec_f4, vector_85), AS(vec_f4, v_subps(vector_87, vector_3))));
                if (rotate_vector.m128_f32[0] > (float)(*(float *)entity_position + -0.1) &&
                    (float)(vector_75.m128_f32[0] + 0.1) > rotate_vector.m128_f32[0] &&
                    rotate_vector.m128_f32[1] > (float)(*(float *)&entity_position[4] + -0.1) &&
                    (float)(vector_75.m128_f32[1] + 0.1) > rotate_vector.m128_f32[1]) {
                    rotate_vector = (Vec128)v_shufpd((Vec128)rotate_vector, (Vec128)rotate_vector, 1);
                    if (rotate_vector.m128_f32[0] > (float)(*(float *)&entity_position[8] + -0.5) &&
                        (float)(vector_75.m128_f32[2] + 0.30000001) > rotate_vector.m128_f32[0] &&
                        is_live_vehicle_pointer(value_9, (int64)&vector_79.m256_f32[5])) {
                        vector_79.m256_f32[4] = AT(float, value_9, 156);
                        LOW8(vector_79.m256_f32[6]) = 2;
                    }
                }
            }
        }
        current_rewind_shared_state_3 = (uint64 *)current_rewind_shared_state_19;
        if (current_rewind_shared_state_19[153].m128_i32[3] &&
            (uint32)memcmp(&vector_77, (Vec128 *)current_rewind_shared_state_19[155].m128_u64, 0x10u)) {
            current_rewind_shared_state_2 = (Vec128 *)current_rewind_shared_state_3;
            goto LABEL_29;
        }
        *(double *)rotate_vector.m128_u64 = get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
        rotate_vector_7 = rotate_vector;
        *(double *)rotate_vector.m128_u64 =
            dot_product_4d(AS(vec_f4, *(double *)rotate_vector.m128_u64), AS(vec_f4, *(double *)rotate_vector.m128_u64));
        if (rotate_vector.m128_f32[0] >= 1.0e10) {
        LABEL_28:
            current_rewind_shared_state_2 = current_rewind_shared_state_19;
        LABEL_29:
            reset_rewind_session(current_rewind_shared_state_2, value_3);
            return;
        }
        time_microseconds = get_time_microseconds();
        current_rewind_shared_state_2 = current_rewind_shared_state_19;
        time_microseconds_2 = time_microseconds;
        if (current_rewind_shared_state_19[153].m128_i32[3]) {
            if (current_rewind_shared_state_19[1667].m128_i32[2]) {
                amount_2 = 400.0;
                pointer_1 = current_rewind_shared_state_19 + 1666;
            } else {
                value_11 = time_microseconds - current_rewind_shared_state_19->m128_u64[0];
                value_12 = current_rewind_shared_state_19[153].m128_i32[2];
                if ((int64)(time_microseconds_2 - current_rewind_shared_state_19->m128_u64[0]) < 0) {
                    amount_4 = (float)(((uint64)value_11 >> 1) | value_11 & 1);
                    amount_3 = amount_4 + amount_4;
                } else {
                    amount_3 = (float)value_11;
                }
                value_13 = current_rewind_shared_state_19->m128_u64[1] - current_rewind_shared_state_19[2].m128_u64[value_12 + 1];
                amount_5 = amount_3 * 0.000001;
                amount_6 = value_13 < 0 ? (float)(((uint64)value_13 >> 1) | value_13 & 1) + (float)(((uint64)value_13 >> 1) | value_13 & 1)
                                        : (float)value_13;
                pointer_1 = &current_rewind_shared_state_19[5 * value_12 + 156];
                amount_2 = (float)((float)((float)((float)(amount_6 * 0.000001) + amount_5) * 170.0) + 20.0) *
                           (float)((float)((float)((float)(amount_6 * 0.000001) + amount_5) * 170.0) + 20.0);
            }
            vector_87.m128_f32[0] = amount_2;
            rotate_vector = v_subps(rotate_vector_7, *pointer_1);
            *(double *)rotate_vector.m128_u64 =
                dot_product_4d(AS(vec_f4, *(double *)rotate_vector.m128_u64), AS(vec_f4, *(double *)rotate_vector.m128_u64));
            current_rewind_shared_state_2 = current_rewind_shared_state_19;
            if (vector_87.m128_f32[0] <= rotate_vector.m128_f32[0])
                goto LABEL_29;
        }
        rotate_vector_7.m128_i32[0] = int_2f5af4;
        value_14 = atomic_exchange(&is_rewind_requested, 0);
        value_15 = current_rewind_shared_state_2[153].m128_i32[3];
        if (!value_15) {
            rotate_vector = vector_77;
            current_rewind_shared_state_2[155] = vector_77;
        }
        value_16 = current_rewind_shared_state_2[153].m128_i32[2];
        current_is_menu_open = is_menu_open;
        value_17 = current_rewind_shared_state_2[154].m128_i32[0];
        time_microseconds_3 = current_rewind_shared_state_2->m128_u64[0];
        value_18 = value_17 == 0 || time_microseconds_2 - current_rewind_shared_state_2->m128_u64[0] < 0x493E1;
        pointer_2 = current_rewind_shared_state_2 + 2;
        if (!value_18)
            time_microseconds_3 = time_microseconds_2;
        if (!current_rewind_shared_state_2[1667].m128_i32[2])
            pointer_2 = (Vec128 *)&current_rewind_shared_state_2->m128_u16[4];
        value_19 = time_microseconds_2 - time_microseconds_3;
        value_20 = pointer_2->m128_u64[0];
        if (!time_microseconds_3)
            value_19 = 0;
        current_rewind_shared_state_2[1668].m128_u64[0] = value_20;
        current_time_effect_duration_choice = (uint32)time_effect_duration_choice;
        current_rewind_shared_state_2->m128_u64[0] = time_microseconds_2;
        if (value_19 > 0x493E0)
            goto LABEL_29;
        current_rewind_shared_state_4 = (uint64 *)value_16;
        value_21 = value_16;
        vector_84.m128_u64[0] = 100;
        rotate_vector_6.m128_u64[0] = value_16;
        if (value_18 && (value_14 | current_is_menu_open) == 0 && value_4 &&
            (rotate_vector_7.m128_i32[0] == 1) != (rotate_vector_7.m128_i32[0] == 3)) {
            value_22 = value_16;
            vector_87.m128_i32[0] = value_15;
            time_microseconds_4 = current_rewind_shared_state_19[1].m128_u64[1];
            if (!time_microseconds_4) {
                current_rewind_shared_state_19[1].m128_u64[1] = time_microseconds_2;
                time_microseconds_4 = time_microseconds_2;
            }
            if (value_17) {
                if (rotate_vector_7.m128_i32[0] == 3)
                    goto LABEL_133;
                value_23 = (uint32)(current_time_effect_duration_choice + 1);
                if ((uint32)current_time_effect_duration_choice >= 4)
                    value_23 = 2;
                current_rewind_shared_state_5 = (uint64 *)current_rewind_shared_state_19;
                value_24 = current_rewind_shared_state_19[2].m128_u64[rotate_vector_6.m128_u64[0] + 1];
                value_25 = (value_23 * value_19) >> 1;
                rewind_history_length = get_rewind_history_length(current_rewind_shared_state_19);
                value_26 = current_rewind_shared_state_5[4];
                value_27 = value_26 + rewind_history_length - value_24;
                if (value_25 < value_27)
                    value_27 = value_25;
                current_rewind_shared_state_5[4] = value_26 - value_27;
            LABEL_132:
                current_rewind_shared_state_4 = (uint64 *)current_rewind_shared_state_19;
                find_rewind_playback_frame(current_rewind_shared_state_19);
            LABEL_133:
                if (!current_rewind_shared_state_19[1667].m128_i32[2]) {
                    vector_87.m128_i32[0] = (*(uint64 *)GAME_AFAB484);
                    if ((*(uint64 *)GAME_AFAB484) > 0.1 && vector_87.m128_f32[0] <= 1.0 &&
                        (uint32)((int64 (*)())set_rain_level)(current_rewind_shared_state_4, 100, time_microseconds_4,
                                                              current_time_effect_duration_choice, 0.1)) {
                        current_rewind_shared_state_7 = (uint64 *)current_rewind_shared_state_19;
                        current_rewind_shared_state_19[1667].m128_i32[0] = vector_87.m128_i32[0];
                        *((uint32 *)current_rewind_shared_state_7 + 6669) = 1;
                    }
                    current_rewind_shared_state_8 = (uint64 *)current_rewind_shared_state_19;
                    current_rewind_shared_state_19[1667].m128_i32[2] = 1;
                    is_rewind_effect_on = 1;
                    rewind_world_duration = 0;
                    write_log_line("rewind start %u ms veh %u slow %u", rewind_history_seconds, rewind_entity_flag_byte,
                                   *((uint32 *)current_rewind_shared_state_8 + 6669));
                }
                LOW32(value_39) = 0;
                if (rotate_vector_7.m128_i32[0] != 3 &&
                    current_rewind_shared_state_19[2].m128_u64[0] != current_rewind_shared_state_19[1668].m128_u64[0]) {
                    LOW32(value_39) = 2;
                    if ((uint32)time_effect_duration_choice <= 3)
                        value_39 = (int64)(float)((float)((float)(time_effect_duration_choice + 1) * 0.5) +
                                                  (float)((float)(time_effect_duration_choice + 1) * 0.5));
                }
                if (rewind_int_2cb744 && ((uint32)value_39 || *(int *)((char *)((int *)0x2D000CLL) + rewind_effect_job_data))) {
                    *(int *)((char *)((int *)0x2D000CLL) + rewind_effect_job_data) = 1;
                    advance_aligned_offset(value_39 + 2);
                }
                vector_5 = (Vec128)current_rewind_shared_state_19[154].m128_u32[3];
                value_40 = current_rewind_shared_state_19[154].m128_i32[1];
                value_41 = current_rewind_shared_state_19[154].m128_i32[2];
                pointer_4 = &current_rewind_shared_state_19[5 * value_40 + 156];
                vector_87 = vector_5;
                value_42 = (int64)&current_rewind_shared_state_19[5 * value_41 + 156];
                if (vector_5.m128_f32[0] < 0.5)
                    value_42 = (int64)&current_rewind_shared_state_19[5 * value_40 + 156];
                buffer_2[0] = 0;
                value_578 = 0;
                pointer_46 = (Vec128 *)value_42;
                value_43 = current_rewind_shared_state_19[5 * value_40 + 159].m128_i8[4];
                value_44 = current_rewind_shared_state_19[5 * value_41 + 159].m128_i8[4];
                if (value_43 == value_44 ||
                    (vector_6 = pointer_46[1], vector_73 = *(Vec128 *)pointer_46, rotate_vector_7 = vector_6, value_43 != 1) &&
                        value_44 != 1) {
                    vector_1 = *pointer_4;
                    vector_7 = current_rewind_shared_state_19[5 * value_40 + 157];
                    vector_8 = current_rewind_shared_state_19[5 * value_41 + 157];
                    vector_9.m128_i32[0] = vector_87.m128_i32[0];
                    vector_9.m128_i32[1] = vector_87.m128_i32[0];
                    vector_9.m128_i32[2] = vector_87.m128_i32[0];
                    vector_9.m128_i32[3] = vector_87.m128_i32[0];
                    vector_73 =
                        (Vec128)v_fmadd213ps(v_subps(current_rewind_shared_state_19[5 * value_41 + 156], *pointer_4), vector_9, *pointer_4);
                    *(double *)vector_7.m128_u64 =
                        ((double (*)())slerp_quaternions)(*(double *)vector_7.m128_u64, *(double *)vector_8.m128_u64,
                                                          *(double *)vector_87.m128_u64, *(double *)vector_1.m128_u64);
                    rotate_vector_7 = vector_7;
                }
                if (rewind_history_data) {
                    current_rewind_shared_state_9 = current_rewind_shared_state_19;
                    value_45 = current_rewind_shared_state_19[1668].m128_u64[0];
                    value_40 = current_rewind_shared_state_19[2].m128_u64[0];
                    get_entity_coords_3d(*(int64 *)vector_79.m256_f32, current_rewind_shared_state_18);
                    unwind_history_to_time(value_40);
                    track_sound_slots_for_rewind(value_40, 1);
                    record_or_replay_world_objects(value_40, 1);
                    update_vehicle_damage_rewind(value_40, 1u, value_45 > value_40);
                    ((char (*)())replay_vehicle_records)(value_40, 0, current_rewind_shared_state_18);
                    rewind_int_2f5db4 = AT(uint32, rewind_history_data, 1456300);
                    *(uint64 *)&amount_8 = current_rewind_shared_state_9[154].m128_u32[3];
                    LOW32(value_40) = current_rewind_shared_state_9[154].m128_i32[1];
                    LOW32(value_41) = current_rewind_shared_state_9[154].m128_i32[2];
                } else {
                    amount_8 = *(double *)vector_87.m128_u64;
                }
                rewind_frame = update_rewind_frame((uint32)value_40, (uint32)value_41, 0, AS(vec_f4, amount_8));
                if (rewind_frame > rewind_world_duration)
                    rewind_world_duration = rewind_frame;
                pointer_5 = pointer_46;
                current_rewind_shared_state_11 = current_rewind_shared_state_19;
                apply_rewind_history_entry(current_rewind_shared_state_19, &vector_77, &pointer_46[2].m128_u32[3], &value_578,
                                           AS(vec_f4, *(double *)vector_73.m128i_i64), AS(vec_f4, *(double *)rotate_vector_7.m128_u64));
                if (!pointer_5[3].m128_i8[4]) {
                    value_58 = pointer_46[3].m128_u32[2];
                    vehicle_ped_is = get_vehicle_ped_is_in((int128 *)&vector_78);
                    if (value_58) {
                        if (vehicle_ped_is != value_58 && (uint32)(menu_frame_counter - rewind_int_2f5fec) >= 0xC &&
                            (value_58 != 1435859023 && value_58 != -1569615261 ||
                             vehicle_ped_is != -1569615261 && vehicle_ped_is && vehicle_ped_is != 1435859023) &&
                            !is_long_gun_weapon(vehicle_ped_is)) {
                            value_59 = 1435859023;
                            if (value_58 == -1569615261 ||
                                (current_rewind_shared_state_11 = current_rewind_shared_state_19, value_58 == 1435859023) ||
                                (value_60 = is_entity_query_true((int128 *)&vector_78, value_58), value_59 = value_58, value_60)) {
                                *(uint64 *)&current_rewind_shared_state_18[16] = value_59;
                                *(Vec256 *)&current_rewind_shared_state_18[24] = rewind_block_244d00;
                                *(uint64 *)&current_rewind_shared_state_18[56] = 0;
                                *(uint128 *)current_rewind_shared_state_18 = *(uint128 *)vector_78.m256_f32;
                                vector_71 = v256_blendps(vector_78, (*(Vec256 *)0x244A60LL), 240);
                                call_native_no_result_buffer(NATIVE_SET_CURRENT_PED_WEAPON, current_rewind_shared_state_18, 8);
                                if (value_58 == 1435859023 || value_58 == -1569615261)
                                    call_native_no_result_buffer(NATIVE_HIDE_PED_EQUIPPED_WEAPONS, &vector_71, 4);
                                current_rewind_shared_state_11 = current_rewind_shared_state_19;
                                rewind_int_2f5fec = menu_frame_counter;
                            }
                        }
                    }
                }
                vector_12 = vector_73;
                current_rewind_shared_state_11[1666] = (Vec128)vector_73;
                vector_87.m128_u64[0] = current_rewind_shared_state_11[2].m128_u64[0];
                rotate_vector_7.m128_u64[0] = rewind_tracking_block;
                if (rewind_tracking_block) {
                    if (camera_frame_data) {
                        value_47 = current_rewind_shared_state_19[1668].m128_u64[0];
                        vector_85.m128_i32[0] = find_history_frame_at_time(rotate_vector_7.m128_i64[0], vector_87.m128_u64[0]);
                        if (vector_85.m128_i32[0] >= 0) {
                            capture_protected_entities(&vector_71, *(int64 *)vector_79.m256_f32, *(int64 *)&vector_79.m256_f32[2]);
                            value_48 = rotate_vector_7.m128_u64[0];
                            *(uint64 *)(rotate_vector_7.m128_u64[0] + 2424) = vector_87.m128_u64[0];
                            clear_world_effects_for_rewind();
                            if (!AT(uint32, value_48, 2440)) {
                                get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
                                value_49 = rotate_vector_7.m128_u64[0];
                                ((void (*)())record_ped_states)(rotate_vector_7.m128_u64[0], value_47, &vector_71);
                                AT(uint32, value_49, 2440) = 1;
                                write_rewind_marker_values(value_49, 0);
                                *(uint128 *)((char *)0x201444LL + value_49) = 0u;
                                *(uint128 *)((char *)0x201444LL + value_49 + 16) = 0u;
                                *(uint128 *)((char *)0x201428LL + value_49) = 0u;
                                *(uint128 *)((char *)0x201428LL + value_49 + 16) = 0u;
                                AT(uint128, value_49, 2102280) = 0u;
                                AT(uint128, value_49, 2102296) = 0u;
                            }
                            value_50 = rotate_vector_7.m128_u64[0];
                            value_51 = vector_87.m128_u64[0];
                            value_52 = -1280;
                            value_53 = 0;
                            value_54 = 2448;
                            value_55 = rotate_vector_7.m128_u64[0] + 2004016;
                            value_56 = rotate_vector_7.m128_u64[0] + 2448;
                            *(uint32 *)((char *)0x2013FCLL + rotate_vector_7.m128_u64[0]) = 2;
                            value_587 = value_55;
                            time_microseconds_11 = value_56;
                            while (value_52) {
                                value_57 = value_50 + value_52 + 2005296;
                                if (*(uint8 *)(value_50 + value_52 + 2005364) >= 3u) {
                                    clear_tracked_ped_record((uint128 *)(value_50 + value_52 + 2005296), value_53);
                                    value_50 = rotate_vector_7.m128_u64[0];
                                }
                                *(uint8 *)(value_50 + value_52 + 2005364) = 0;
                                if (*(uint32 *)(value_50 + value_52 + 2005320)) {
                                    history_blend_frames = find_history_blend_frames(value_50, value_51, value_53, vector_85.m128_u32[0],
                                                                                     (uint32 *)&amount_54, &value_588);
                                    value_50 = rotate_vector_7.m128_u64[0];
                                    if (!history_blend_frames ||
                                        (is_same_record_key_2 =
                                             is_same_record_key(rotate_vector_7.m128_u64[0] + value_52 + 2005312,
                                                                value_54 + rotate_vector_7.m128_u64[0] + 928LL * LOW_INT32(amount_54)),
                                         value_50 = rotate_vector_7.m128_u64[0], !is_same_record_key_2)) {
                                        *(uint8 *)(value_50 + value_52 + 2005339) = 0;
                                        restore_tracked_ped(value_57, value_53, &vector_71, 0);
                                        value_50 = rotate_vector_7.m128_u64[0];
                                    }
                                }
                                value_52 += 80;
                                ++value_53;
                                value_54 += 32;
                            }
                            LOW32(wide_3) = 0x7FFFFFFF;
                            DWORD1(wide_3) = 0x7FFFFFFF;
                            DWORD2(wide_3) = 0x7FFFFFFF;
                            HIGH32(wide_3) = 0x7FFFFFFF;
                            value_65 = value_587;
                            value_66 = 0;
                            current_spawn_particle_data_20 = value_50 + 282704;
                            vector_80.m128_u64[0] = value_50 + 2005376;
                            pointer_47 = (Vec128 *)(value_50 + 2012160);
                            value_585 = value_50 + 2008768;
                            text_6 = (char *)0x1EA810LL + value_50;
                            wide_48 = wide_3;
                            while (1) {
                                if (value_66 == 16) {
                                    value_94 = rotate_vector_7.m128_u64[0] + 2960;
                                    for (j = -12;; ++j) {
                                        value_95 = vector_87.m128_u64[0];
                                        value_96 = rotate_vector_7.m128_u64[0];
                                        if (!j)
                                            break;
                                        if ((uint32)find_history_blend_frames(rotate_vector_7.m128_i64[0], vector_87.m128_u64[0],
                                                                              (int)j + 28, vector_85.m128_u32[0], (uint32 *)&amount_54,
                                                                              &value_588)) {
                                            value_97 = 928LL * LOW_INT32(amount_54);
                                            if (!is_tracked_entity_persistent(value_94 + value_97)) {
                                                tracked_entity =
                                                    resolve_tracked_entity(value_94 + value_97, &vector_71, current_rewind_shared_state_18);
                                                if (tracked_entity) {
                                                    tracked_entity_2 = tracked_entity;
                                                    if ((uint8)get_entity_population_type(tracked_entity) < 3u ||
                                                        (uint32)recreate_removed_ped_state(rotate_vector_7.m128_i64[0], (int)j + 28,
                                                                                           tracked_entity_2,
                                                                                           current_rewind_shared_state_18)) {
                                                        remove_wounds_after_time(tracked_entity_2, *(uint32 *)(value_94 + value_97 + 16));
                                                        if (*(uint16 *)(value_94 + value_97 + 24))
                                                            reset_ped_tasks(tracked_entity_2, current_rewind_shared_state_18,
                                                                            *(uint16 *)(value_94 + value_97 + 24));
                                                    }
                                                }
                                            }
                                        }
                                        value_94 += 32LL;
                                    }
                                    pointer_10 = (int *)(rotate_vector_7.m128_u64[0] + 2094792);
                                    vector_86.m128_u64[0] = rotate_vector_7.m128_u64[0] + 2021048;
                                    for (k = -64; k && *(uint32 *)((char *)0x2013FCLL + value_96); ++k) {
                                        value_98 = (uint32)*pointer_10;
                                        vector_75.m128_i32[0] = 1;
                                        if (value_98) {
                                            if (*((uint64 *)pointer_10 - 2) > value_95) {
                                                ped = get_ped_by_pool_index(value_98 & 0x1FFFF);
                                                value_96 = rotate_vector_7.m128_u64[0];
                                                if (ped) {
                                                    ped_2 = ped;
                                                    if (AT(uint32, ped, 156) == *pointer_10) {
                                                        entity_population_type = get_entity_population_type(ped);
                                                        value_96 = rotate_vector_7.m128_u64[0];
                                                        if ((uint8)entity_population_type >= 3u) {
                                                            is_entity_still_tracked_2 = is_entity_still_tracked(*pointer_10);
                                                            value_96 = rotate_vector_7.m128_u64[0];
                                                            if (!is_entity_still_tracked_2) {
                                                                entity_handle_limited = get_entity_handle_limited(
                                                                    ped_2, current_rewind_shared_state_18, (int *)&vector_75);
                                                                value_96 = rotate_vector_7.m128_u64[0];
                                                                if (entity_handle_limited) {
                                                                    tracked_entity_3 =
                                                                        resolve_tracked_entity((int64)(pointer_10 - 2), &vector_71,
                                                                                               current_rewind_shared_state_18);
                                                                    value_96 = rotate_vector_7.m128_u64[0];
                                                                    if (tracked_entity_3 == ped_2) {
                                                                        recreate_removed_ped_state_3 = recreate_removed_ped_state(
                                                                            rotate_vector_7.m128_i64[0], (int)k + 92, ped_2,
                                                                            current_rewind_shared_state_18);
                                                                        value_96 = rotate_vector_7.m128_u64[0];
                                                                        if (recreate_removed_ped_state_3) {
                                                                            value_99 = vector_86.m128_u64[0] + 72 * (value_98 & 0x3FF);
                                                                            ++rewind_int_2f6008;
                                                                            remove_wounds_after_time(ped_2, AT(uint32, value_99, 4));
                                                                            reset_ped_tasks(ped_2, current_rewind_shared_state_18, 200);
                                                                            value_100 = AT(uint32, value_99, 8);
                                                                            if (value_100 != -1569615261 && value_100 &&
                                                                                value_100 != 1435859023 &&
                                                                                !(uint32)is_entity_query_true(
                                                                                    (int128 *)current_rewind_shared_state_18, value_100))
                                                                                give_ped_weapon_by_hash(current_rewind_shared_state_18,
                                                                                                        AT(uint32, value_99, 8));
                                                                            model_fragment_data = get_model_fragment_data(ped_2);
                                                                            value_95 = vector_87.m128_u64[0];
                                                                            value_96 = rotate_vector_7.m128_u64[0];
                                                                            if (!model_fragment_data) {
                                                                                set_entity_pose(ped_2, value_99 + 20, value_99 + 32);
                                                                                set_entity_velocity_vector(current_rewind_shared_state_18,
                                                                                                           &rewind_data_27e748);
                                                                                reset_entity_motion(current_rewind_shared_state_18,
                                                                                                    &vector_78);
                                                                                restore_ped_pose((int128 *)current_rewind_shared_state_18,
                                                                                                 *pointer_10);
                                                                                value_96 = rotate_vector_7.m128_u64[0];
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
                                        pointer_10 += 10;
                                    }
                                    vector_12 = v_pbroadcastb((Vec128)1u);
                                    value_101 = -3072;
                                    vector_86 = (Vec128)vector_12;
                                    while (value_101) {
                                        value_102 = *(uint32 *)(value_96 + value_101 + 2102208);
                                        if (value_102) {
                                            if (!*(uint8 *)(value_96 + value_101 + 2102240) &&
                                                *(uint64 *)(value_96 + value_101 + 2102200) > value_95) {
                                                is_entity_still_tracked_3 = is_entity_still_tracked(value_102);
                                                value_96 = rotate_vector_7.m128_u64[0];
                                                if (is_entity_still_tracked_3) {
                                                    value_103 = rotate_vector_7.m128_u64[0];
                                                    ped_3 = get_ped_by_pool_index(value_102 & 0x1FFFF);
                                                    entity_4 =
                                                        get_entity_by_script_index(*(uint32 *)((char *)0x2013C4LL + value_103 + value_101));
                                                    vector_12.m128i_i64[1] = 0;
                                                    LOW32(text) = 2;
                                                    memset(current_rewind_shared_state_18, 0, 112);
                                                    if (entity_4 && (value_104 = entity_4, !get_ped_motion_object(entity_4)) &&
                                                        (uint32)get_entity_handle_limited(value_104, current_rewind_shared_state_18,
                                                                                          (int *)&text) &&
                                                        (uint32)get_entity_handle_limited(ped_3, &vector_75, (int *)&text)) {
                                                        pointer_11 =
                                                            (uint16 *)((char *)0x2013D4LL + rotate_vector_7.m128_u64[0] + value_101);
                                                        convert_quaternion_to_angles(pointer_11, &tracked_entity_slot_2);
                                                        *(Vec128 *)&current_rewind_shared_state_18[16] = vector_75;
                                                        *(uint64 *)&current_rewind_shared_state_18[32] = (int16)pointer_11[4];
                                                        value_105 = *((uint32 *)pointer_11 - 1);
                                                        *(uint64 *)&current_rewind_shared_state_18[40] = *(uint64 *)(pointer_11 - 6);
                                                        *(uint64 *)&current_rewind_shared_state_18[48] = value_105;
                                                        *(uint64 *)&current_rewind_shared_state_18[56] = tracked_entity_slot_2;
                                                        *(uint64 *)&current_rewind_shared_state_18[64] = DWORD2(tracked_entity_slot_2);
                                                        value_106 = *((uint8 *)pointer_11 + 10);
                                                        vector_18.m128i_i64[1] = (value_106 >> 6) & 1;
                                                        *(uint64 *)&current_rewind_shared_state_18[72] = (value_106 & 3) != 0;
                                                        value_107 = value_106;
                                                        vector_18.m128i_i64[0] = (uint8)value_106 >> 5;
                                                        LOW8(value_107) = (uint8)value_107 >> 2;
                                                        vector_12 = v_pmovzxbq(
                                                            (Vec128)(*(uint128 *)&PUT_DOWN(v_pinsrb((Vec128)value_107, vector_18, 1)) &
                                                                     *(uint128 *)&vector_86));
                                                        *(Vec128 *)&current_rewind_shared_state_18[80] = vector_12;
                                                        *(uint64 *)&current_rewind_shared_state_18[96] = vector_18.m128i_i64[1];
                                                        *(uint64 *)&current_rewind_shared_state_18[104] = 2;
                                                        call_native_no_result_buffer(NATIVE_ATTACH_ENTITY_TO_ENTITY,
                                                                                     current_rewind_shared_state_18, 14);
                                                        *((uint8 *)pointer_11 + 12) = 1;
                                                        ++rewind_int_2f600c;
                                                    } else {
                                                        *(uint32 *)(rotate_vector_7.m128_u64[0] + value_101 + 2102208) = 0;
                                                    }
                                                    value_95 = vector_87.m128_u64[0];
                                                    value_96 = rotate_vector_7.m128_u64[0];
                                                }
                                            }
                                        }
                                        value_101 += 48;
                                    }
                                    value_108 = 928LL * vector_85.m128_u32[0];
                                    if (*(uint32 *)(value_96 + value_108 + 3352) == *(uint32 *)(*(uint64 *)vector_79.m256_f32 + 156LL) &&
                                        (uint32)is_ped_safe_to_use(*(int64 *)vector_79.m256_f32)) {
                                        if (*(uint8 *)(rotate_vector_7.m128_u64[0] + 2005360))
                                            set_entity_physics_active(*(int64 *)vector_79.m256_f32, 0);
                                        value_109 = rotate_vector_7.m128_u64[0] + value_108;
                                        pointer_12 = (uint128 *)(rotate_vector_7.m128_u64[0] + value_108 + 3344);
                                        if (is_ped_in_ragdoll_state(*(int64 *)vector_79.m256_f32))
                                            call_native_int(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, (int128 *)&vector_78, 4, 0, 1, 0);
                                        value_110 = rotate_vector_7.m128_u64[0];
                                        *(uint128 *)(rotate_vector_7.m128_u64[0] + 2005296) = *(uint128 *)vector_78.m256_f32;
                                        wide_13 = pointer_12[1];
                                        AT(uint128, value_110, 2005312) = *pointer_12;
                                        AT(uint128, value_110, 2005328) = wide_13;
                                        vector_12.m128i_i64[1] = 0;
                                        AT(uint32, value_110, 2005344) = 0;
                                        *(uint128 *)((char *)0x1E9964LL + value_110) = 0u;
                                        AT(uint128, value_110, 2005360) = 0u;
                                        if (AT(uint16, value_109, 3368) && !is_player_control_blocked && !is_invisibility_enabled)
                                            reset_ped_tasks(*(int64 *)vector_79.m256_f32, (uint64 *)(rotate_vector_7.m128_u64[0] + 2005296),
                                                            AT(uint16, value_109, 3368));
                                        if (!is_wound_healing_enabled)
                                            remove_wounds_after_time(*(int64 *)vector_79.m256_f32, AT(uint32, value_109, 3360));
                                    }
                                    *(double *)vector_12.m128i_i64 = get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
                                    remove_effects_after_time(rotate_vector_7.m128_u64[0], vector_87.m128_u64[0], vector_85.m128_u32[0], 8,
                                                              AS(vec_f4, *(double *)vector_12.m128i_i64));
                                    vector_87.m128_u64[0] = current_rewind_shared_state_19[2].m128_u64[0];
                                    break;
                                }
                                vector_83.m128_u64[0] = value_65 + 80 * value_66;
                                history_blend_frames_2 =
                                    find_history_blend_frames(rotate_vector_7.m128_i64[0], vector_87.m128_u64[0], value_66,
                                                              vector_85.m128_u32[0], (uint32 *)&amount_54, &value_588);
                                value_67 = LOW_INT32(amount_54);
                                vector_86.m128_u64[0] = value_66;
                                value_68 = time_microseconds_11 + 32 * value_66;
                                if (!history_blend_frames_2)
                                    goto LABEL_213;
                                value_69 = value_68 + 928LL * LOW_INT32(amount_54);
                                vector_81.m128_u64[0] = value_69;
                                vector_82.m128_u64[0] = resolve_tracked_entity(value_69, &vector_71, &vector_75);
                                if (!vector_82.m128_u64[0] ||
                                    (DWORD2(wide_50) = 0, *(uint64 *)&wide_50 = 0, value_70 = value_588,
                                     rotate_vector_6.m128_u64[0] = 356 * vector_86.m128_u64[0], LOW32(wide_51) = value_584,
                                     !(uint32)decode_input_hid_report(vector_80.m128_i64[0],
                                                                      356 * vector_86.m128_u64[0] + current_spawn_particle_data_20 +
                                                                          5696 * value_67 + 6,
                                                                      *(uint16 *)(356 * vector_86.m128_u64[0] +
                                                                                  current_spawn_particle_data_20 + 5696 * value_67 + 4)))) {
                                LABEL_213:
                                    value_74 = vector_86.m128_u64[0];
                                    restore_tracked_ped(vector_83.m128_i64[0], vector_86.m128_u32[0], &vector_71, 0);
                                    goto LABEL_214;
                                }
                                copy_memory(pointer_47, (const void *)vector_80.m128_u64[0], 0xD40u);
                                if ((uint32)value_67 != (uint32)value_70 &&
                                    (uint32)decode_input_hid_report(
                                        value_585, rotate_vector_6.m128_u64[0] + current_spawn_particle_data_20 + 5696 * value_70 + 6,
                                        *(uint16 *)(rotate_vector_6.m128_u64[0] + current_spawn_particle_data_20 + 5696 * value_70 + 4))) {
                                    vector_13 = (Vec128)0x3F800000u;
                                    vector_14 = (Vec128)(uint32)wide_51;
                                    value_71 = rotate_vector_7.m128_u64[0];
                                    pointer_8 = (uint64 *)vector_80.m128_u64[0];
                                    *(uint64 *)(rotate_vector_7.m128_u64[0] + 2005376) = 1000000;
                                    AT(uint64, value_71, 2008768) = 1100000;
                                    vector_13.m128_f32[0] = minf(1.0, vector_14.m128_f32[0]) * 100000.0;
                                    vector_15 = v_cmpltss(vector_14, (Vec128)0);
                                    vector_13.m128_u64[0] = v_andnps(vector_15, vector_13).m128_u64[0];
                                    value_72 = (int64)vector_13.m128_f32[0];
                                    vector_13.m128_f32[0] = vector_13.m128_f32[0] - 9.223372e18;
                                    interpolate_pose_snapshots(pointer_8, 2u,
                                                               (value_72 | (value_72 >> 63) & (int64)vector_13.m128_f32[0]) + 1000000,
                                                               pointer_47, *(double *)vector_13.m128_u64, *(double *)vector_15.m128_u64,
                                                               *(double *)vector_14.m128_u64, *(double *)vector_1.m128_u64);
                                    value_73 = *(uint64 *)(value_71 + 8 * value_70) - *(uint64 *)(value_71 + 8 * value_67);
                                    if (value_73 < 0)
                                        amount_9 = (float)(((uint64)value_73 >> 1) | value_73 & 1) +
                                                   (float)(((uint64)value_73 >> 1) | value_73 & 1);
                                    else
                                        amount_9 = (float)value_73;
                                    value_65 = value_587;
                                    wide_4 = *(uint128 *)((char *)0x1E9990LL + rotate_vector_7.m128_u64[0]);
                                    wide_5 = *(uint128 *)(rotate_vector_7.m128_u64[0] + 2008784);
                                    for (m = 0; m != 3; ++m) {
                                        wide_47 = wide_5;
                                        amount_10 = *(float *)((char *)&wide_47 + ((4 * (uint8)m) & 0xC));
                                        wide_46 = wide_4;
                                        vector_1.m128_i32[1] = 0;
                                        vector_1.m128_f32[0] = (float)(1000000.0 / amount_9) *
                                                               (float)(amount_10 - *(float *)((char *)&wide_46 + ((4 * (uint8)m) & 0xC)));
                                        *(uint32 *)&entity_position[4 * m - 16] = vector_1.m128_i32[0];
                                    }
                                }
                                value_75 = vector_82.m128_u64[0];
                                vector_76.m128_i8[0] = get_entity_population_type(vector_82.m128_i64[0]);
                                value_76 = *(uint32 *)(vector_83.m128_u64[0] + 24);
                                value_586 = vector_83.m128_u64[0] + 16;
                                remove_wounds_after_time(value_75, *(uint32 *)(vector_81.m128_u64[0] + 16));
                                LOW32(wide_51) = value_76;
                                if (!value_76) {
                                    entity_3 = vector_82.m128_u64[0];
                                    vector_16 = *(Vec128 *)(rotate_vector_7.m128_u64[0] + 2012176);
                                    pointer_45 = (double *)(vector_82.m128_u64[0] + 64);
                                    vector_74 = vector_16;
                                    *(double *)vector_16.m128_u64 = get_entity_position(vector_82.m128_u64[0] + 64);
                                    vector_72 = vector_16;
                                    ped_motion_object = get_ped_motion_object(entity_3);
                                    value_74 = vector_86.m128_u64[0];
                                    if (((*(uint8 *)(vector_81.m128_u64[0] + 26) >> 3) & (ped_motion_object != 0)) == 1 &&
                                        AT(uint8, ped_motion_object, 48) == 4)
                                        goto LABEL_214;
                                    *(uint64 *)&normalize_vector4_2 = v_subps(vector_74, vector_72).m128_u64[0];
                                    dot_product_4d_2 = dot_product_4d(AS(vec_f4, normalize_vector4_2), AS(vec_f4, normalize_vector4_2));
                                    if (*(float *)&dot_product_4d_2 >= 64.0)
                                        goto LABEL_214;
                                    if (vector_76.m128_i8[0] < 3u) {
                                        value_77 = 0;
                                        goto LABEL_249;
                                    }
                                    is_tracked_entity_persistent_2 = is_tracked_entity_persistent(vector_81.m128_i64[0]);
                                    value_65 = value_587;
                                    if (!is_tracked_entity_persistent_2) {
                                    LABEL_221:
                                        value_74 = vector_86.m128_u64[0];
                                        recreate_removed_ped_state_2 = recreate_removed_ped_state(
                                            rotate_vector_7.m128_i64[0], vector_86.m128_i32[0], vector_82.m128_i64[0], &vector_75);
                                        value_77 = recreate_removed_ped_state_2;
                                        if (!((uint32)wide_51 | recreate_removed_ped_state_2))
                                            goto LABEL_214;
                                        if (((uint8)recreate_removed_ped_state_2 & ((uint32)wide_51 != 0)) == 1) {
                                            set_entity_physics_active(vector_82.m128_i64[0], 1u);
                                            value_77 = 1;
                                        LABEL_235:
                                            value_81 = vector_83.m128_u64[0];
                                            suspend_ped_for_playback(vector_83.m128_i64[0], vector_82.m128_i64[0]);
                                        LABEL_236:
                                            value_82 = vector_81.m128_u64[0];
                                            value_83 = value_586;
                                            wide_6 = *(uint128 *)(vector_81.m128_u64[0] + 16);
                                            *(uint128 *)value_586 = *(uint128 *)vector_81.m128_u64[0];
                                            AT(uint128, value_83, 16) = wide_6;
                                            AT(uint64, value_81, 52) = wide_50;
                                            AT(uint32, value_81, 60) = DWORD2(wide_50);
                                            AT(uint8, value_81, 67) |= value_77;
                                            if (!is_tracked_entity_persistent(value_82)) {
                                                if (*(uint16 *)(vector_81.m128_u64[0] + 24))
                                                    reset_ped_tasks(vector_82.m128_i64[0], &vector_75,
                                                                    *(uint16 *)(vector_81.m128_u64[0] + 24));
                                                value_85 = *(uint32 *)(vector_81.m128_u64[0] + 20);
                                                vehicle_ped_is_2 = get_vehicle_ped_is_in((int128 *)vector_83.m128_u64[0]);
                                                if (value_85 == -1569615261 || value_85 == 1435859023 || !value_85) {
                                                    if (vehicle_ped_is_2 == value_85)
                                                        goto LABEL_237;
                                                    if (vehicle_ped_is_2 == -1569615261)
                                                        goto LABEL_237;
                                                    if (!vehicle_ped_is_2)
                                                        goto LABEL_237;
                                                    value_86 = 1;
                                                    if (vehicle_ped_is_2 == 1435859023)
                                                        goto LABEL_237;
                                                } else {
                                                    if (vehicle_ped_is_2 == value_85)
                                                        goto LABEL_237;
                                                    value_86 = 0;
                                                }
                                                value_91 = *(uint8 *)(vector_83.m128_u64[0] + 69);
                                                if (value_91 > 7u ||
                                                    (uint32)((*(uint64 *)GAME_EB99614) - *(uint32 *)(vector_83.m128_u64[0] + 72)) < 0xC ||
                                                    is_long_gun_weapon(vehicle_ped_is_2))
                                                    goto LABEL_237;
                                                value_92 = vector_83.m128_u64[0];
                                                *(uint32 *)(vector_83.m128_u64[0] + 72) = (*(uint64 *)GAME_EB99614);
                                                value_93 = 1435859023;
                                                AT(uint8, value_92, 69) = value_91 + 1;
                                                if (!value_86) {
                                                    if (!(uint32)is_entity_query_true((int128 *)vector_83.m128_u64[0], value_85)) {
                                                        rewind_int_2f6004 += give_ped_weapon_by_hash(vector_83.m128_u64[0], value_85);
                                                        goto LABEL_237;
                                                    }
                                                    value_93 = value_85;
                                                }
                                                *(uint128 *)current_rewind_shared_state_18 = *(uint128 *)vector_83.m128_u64[0];
                                                *(uint64 *)&current_rewind_shared_state_18[16] = value_93;
                                                *(Vec256 *)&current_rewind_shared_state_18[24] = rewind_block_244d00;
                                                *(uint64 *)&current_rewind_shared_state_18[56] = 0;
                                                call_native_no_result_buffer(NATIVE_SET_CURRENT_PED_WEAPON, current_rewind_shared_state_18,
                                                                             8);
                                            }
                                        LABEL_237:
                                            value_84 = vector_82.m128_u64[0];
                                            wide_7 = *(uint128 *)(rotate_vector_7.m128_u64[0] + 2012176);
                                            wide_8 = *(uint128 *)(rotate_vector_7.m128_u64[0] + 2012192);
                                            *(uint64 *)&tracked_entity_slot_2 = *(uint64 *)(rotate_vector_7.m128_u64[0] + 2012176);
                                            DWORD2(tracked_entity_slot_2) = DWORD2(wide_7);
                                            *(uint128 *)current_rewind_shared_state_18 = wide_8;
                                            set_entity_pose_with_flag(vector_82.m128_i64[0], &tracked_entity_slot_2,
                                                                      current_rewind_shared_state_18, 0);
                                            value_74 = vector_86.m128_u64[0];
                                            submit_camera_frame(vector_86.m128_i32[0] + 1, value_84, pointer_47);
                                            value_65 = value_587;
                                            goto LABEL_214;
                                        }
                                        goto LABEL_234;
                                    }
                                    value_78 = rotate_vector_7.m128_u64[0];
                                    vector_74 = *(Vec128 *)(rotate_vector_7.m128_u64[0] + 2012176);
                                    vector_17.m128_u64[1] = vector_74.m128_u64[1];
                                    *(double *)vector_17.m128_u64 = get_entity_position(pointer_45);
                                    value_79 = AT(uint32, value_78, 2432);
                                    value_80 = 0;
                                    vector_72 = vector_17;
                                    while (!is_same_record_key(value_68 + 928LL * value_79, value_69) && value_80 <= 0x12C) {
                                        ++value_80;
                                        value_79 = (value_79 + 301) % 302;
                                    }
                                    *(uint64 *)&normalize_vector4_3 = v_subps(vector_74, vector_72).m128_u64[0];
                                    dot_product_4d_3 = dot_product_4d(AS(vec_f4, normalize_vector4_3), AS(vec_f4, normalize_vector4_3));
                                    value_65 = value_587;
                                    if (*(float *)&dot_product_4d_3 < 0.0016) {
                                        vector_74 = *(Vec128 *)(rotate_vector_7.m128_u64[0] + 2012192);
                                        normalize_vector4_4 = *(double *)vector_74.m128_u64;
                                        get_entity_rotation_quaternion(pointer_45);
                                        dot_product_4d_4 =
                                            dot_product_4d(AS(vec_f4, *(double *)vector_74.m128_u64), AS(vec_f4, normalize_vector4_4));
                                        if (AS_FLOAT(LOW32(dot_product_4d_4) & wide_48) >= 0.99940002) {
                                            if ((uint32)decode_input_hid_report(
                                                    value_585,
                                                    rotate_vector_6.m128_u64[0] + current_spawn_particle_data_20 + 5696LL * value_79 + 6,
                                                    *(uint16 *)(rotate_vector_6.m128_u64[0] + current_spawn_particle_data_20 +
                                                                5696LL * value_79 + 4))) {
                                                text_1 = text_6;
                                                for (n = 0;; ++n) {
                                                    value_65 = value_587;
                                                    value_74 = vector_86.m128_u64[0];
                                                    if (n == 30)
                                                        break;
                                                    if (*(uint8 *)(rotate_vector_7.m128_u64[0] + n + 2012416)) {
                                                        if (*((uint8 *)0x1EA7C0LL + rotate_vector_7.m128_u64[0] + n)) {
                                                            wide_12 = *(uint128 *)text_1;
                                                            rotate_vector_6 = v_subps(*((Vec128 *)text_1 + 287), *((Vec128 *)text_1 + 75));
                                                            dot_product_4d_5 = dot_product_4d(AS(vec_f4, *((double *)text_1 + 424)),
                                                                                              AS(vec_f4, *(double *)&wide_12));
                                                            if (AS_FLOAT(LOW32(dot_product_4d_5) & wide_48) < 0.99940002)
                                                                goto LABEL_220;
                                                            dot_product_4d_6 =
                                                                dot_product_4d(AS(vec_f4, *(double *)rotate_vector_6.m128_u64),
                                                                               AS(vec_f4, *(double *)rotate_vector_6.m128_u64));
                                                            if (*(float *)&dot_product_4d_6 > 0.0016)
                                                                goto LABEL_220;
                                                        }
                                                    }
                                                    text_1 += 16;
                                                }
                                                goto LABEL_214;
                                            }
                                        }
                                    }
                                }
                            LABEL_220:
                                if (vector_76.m128_i8[0] >= 3u)
                                    goto LABEL_221;
                                value_77 = 0;
                            LABEL_234:
                                if ((uint32)wide_51)
                                    goto LABEL_235;
                            LABEL_249:
                                pointer_9 = (uint128 *)value_586;
                                value_87 = vector_82.m128_u64[0];
                                wide_9 = *(uint128 *)(vector_81.m128_u64[0] + 16);
                                value_88 = vector_83.m128_u64[0];
                                *(uint128 *)entity_position = *(uint128 *)vector_81.m128_u64[0];
                                *(uint128 *)&entity_position[16] = wide_9;
                                *(Vec128 *)vector_83.m128_u64[0] = vector_75;
                                wide_10 = *(uint128 *)&entity_position[16];
                                *pointer_9 = *(uint128 *)entity_position;
                                pointer_9[1] = wide_10;
                                value_89 = rotate_vector_7.m128_u64[0];
                                AT(uint32, value_88, 48) = 0;
                                AT(uint128, value_88, 52) = 0u;
                                AT(uint128, value_88, 64) = 0u;
                                wide_11 = AT(uint128, value_89, 2012176);
                                *(uint64 *)current_rewind_shared_state_18 = AT(uint64, value_89, 2012176);
                                *(uint32 *)&current_rewind_shared_state_18[8] = DWORD2(wide_11);
                                if (get_model_fragment_data(value_87)) {
                                    set_entity_coords_direct((int128 *)vector_83.m128_u64[0], (int64 *)current_rewind_shared_state_18);
                                } else if (!get_ped_motion_object(vector_82.m128_i64[0]) &&
                                           !is_ped_in_ragdoll_state(vector_82.m128_i64[0]) &&
                                           !(uint32)is_ped_in_queried_state(vector_83.m128_i64[0], 0)) {
                                    goto LABEL_255;
                                }
                                value_90 = vector_83.m128_u64[0];
                                call_native_int(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, (int128 *)vector_83.m128_u64[0], 4, 0, 1, 0);
                                AT(uint8, value_90, 66) = 1;
                            LABEL_255:
                                if (!get_ped_motion_object(vector_82.m128_i64[0]) && !get_model_fragment_data(vector_82.m128_i64[0])) {
                                    if (!(uint32)has_snapshot_flag_17(vector_82.m128_i64[0])) {
                                        set_entity_physics_active(vector_82.m128_i64[0], 1u);
                                        *(uint8 *)(vector_83.m128_u64[0] + 64) = 1;
                                    }
                                    value_81 = vector_83.m128_u64[0];
                                    suspend_ped_for_playback(vector_83.m128_i64[0], vector_82.m128_i64[0]);
                                    ++rewind_int_2f5b58;
                                    ++rewind_int_2f5ff4;
                                    goto LABEL_236;
                                }
                                *(uint32 *)(vector_83.m128_u64[0] + 24) = 0;
                                ++rewind_int_2f5ff0;
                                value_65 = value_587;
                                value_74 = vector_86.m128_u64[0];
                            LABEL_214:
                                value_66 = value_74 + 1;
                            }
                        }
                    }
                }
                current_spawn_particle_data = spawn_particle_data;
                *(float *)vector_12.m128i_i32 = get_effect_duration_factor();
                vector_83 = (Vec128)vector_12;
                if (current_spawn_particle_data && AT(uint32, current_spawn_particle_data, 196624)) {
                    rotate_vector_7.m128_u64[0] = current_spawn_particle_data;
                    AT(uint64, current_spawn_particle_data, 255424) = vector_87.m128_u64[0];
                    ++*(uint32 *)((char *)0x3001CLL + current_spawn_particle_data);
                    AT(uint64, current_spawn_particle_data, 255400) = 0;
                    update_sky_probe(current_spawn_particle_data, &vector_77);
                    value_111 = (*(uint64 *)GAME_DB406E0) & (uint32) ~((int)(*(uint64 *)GAME_DB406E0) >> 31);
                    if ((int)value_111 >= 100)
                        value_111 = 100;
                    for (ii = 0; ii != value_111; ++ii) {
                        value_112 = *(uint64 *)(8 * ii + GAME_DB403C0);
                        if ((uint32)is_valid_pointer(value_112)) {
                            AT(uint32, value_112, 264) = 0;
                            value_113 = 0;
                            ++rewind_int_2f601c;
                            while (value_113 < AT(uint32, value_112, 496) && value_113 <= 0xF) {
                                value_114 = *(uint64 *)(value_112 + 8 * value_113 + 368);
                                if ((uint32)is_valid_pointer(value_114)) {
                                    AT(uint32, value_114, 144) = 0;
                                    AT(uint8, value_114, 181) |= 1u;
                                }
                                ++value_113;
                            }
                        }
                    }
                    value_115 = rotate_vector_7.m128_u64[0];
                    value_116 = 0;
                    value_117 = (uint32)(*(uint32 *)(rotate_vector_7.m128_u64[0] + 196616) + 2047);
                    value_118 = -*(uint32 *)(rotate_vector_7.m128_u64[0] + 196620);
                    value_119 = rotate_vector_7.m128_u64[0] + 0x20000;
                    while (value_118 + (uint32)value_117 != 2047) {
                        if (value_116 > 63)
                            break;
                        value_120 = 32 * (uint32)(value_117 & 0x7FF);
                        value_121 = AT(uint64, value_119, value_120);
                        if (value_121 + 1000000 < vector_87.m128_u64[0])
                            break;
                        value_122 = value_119 + value_120;
                        value_123 = AT(uint32, value_115, 196612);
                        value_124 = AT(uint32, value_122, 24);
                        value_125 = AT(uint32, value_115, 196608) - value_123;
                        value_126 = value_124 - value_123;
                        distance_based_end_time = value_121;
                        if (value_126 < value_125) {
                            vector_85.m128_u64[0] = value_117;
                            distance_based_end_time = get_distance_based_end_time(
                                (uint64 *)(value_115 + ((uint16)(value_124 & 0x7FF) << 6)), vector_83.m128_f32[0]);
                            LOW32(value_117) = vector_85.m128_i32[0];
                            value_115 = rotate_vector_7.m128_u64[0];
                        }
                        if (vector_87.m128_u64[0] < distance_based_end_time &&
                            (!AT(uint8, value_122, 29) || *(uint32 *)((char *)0x3001CLL + value_115) <= 0xFu &&
                                                              value_121 + 500000 >= *(uint64 *)((char *)0x30020LL + value_115))) {
                            value_127 = value_116;
                            AT(uint8, value_122, 29) = 1;
                            ++value_116;
                            value_127 *= 20;
                            wide_14 = AT(uint32, value_122, 16);
                            wide_15 = *((uint32 *)&rewind_data_2442e8 + (AT(uint8, value_122, 28) == 3));
                            value_128 = AT(uint32, value_122, 20);
                            *(uint64 *)&current_rewind_shared_state_18[value_127] = AT(uint64, value_122, 8);
                            *(uint32 *)&current_rewind_shared_state_18[value_127 + 8] = wide_14;
                            *(uint32 *)&current_rewind_shared_state_18[value_127 + 12] = wide_15;
                            *(uint32 *)&current_rewind_shared_state_18[value_127 + 16] = value_128;
                        }
                        value_117 = (uint32)(value_117 - 1);
                    }
                    flag_nearby_records_for_removal(current_rewind_shared_state_18, value_116);
                    if (AT(uint32, spawn_particle_data, 375696)) {
                        value_129 = vector_87.m128_u64[0];
                        value_130 = 0;
                        vector_19 = vector_83;
                        vector_85.m128_u64[0] = (int64)(float)(vector_83.m128_f32[0] * 80000.0) |
                                                (int64)(float)((float)(vector_83.m128_f32[0] * 80000.0) - 9.223372e18) &
                                                    ((int64)(float)(vector_83.m128_f32[0] * 80000.0) >> 63);
                        vector_86.m128_u64[0] = (int64)(float)(vector_83.m128_f32[0] * 400000.0) |
                                                (int64)(float)((float)(vector_83.m128_f32[0] * 400000.0) - 9.223372e18) &
                                                    ((int64)(float)(vector_83.m128_f32[0] * 400000.0) >> 63);
                        while (1) {
                            if (value_130 == 24) {
                                value_137 = 0;
                                release_finished_effect_entities(0);
                                value_138 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
                                value_139 = *(uint64 *)((char *)0x30020LL + rotate_vector_7.m128_u64[0]);
                                value_140 = 64;
                                if (value_138 < 0x40)
                                    value_140 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
                                for (jj = value_138 + 63;; --jj) {
                                    value_484 = value_140-- == 0;
                                    if (value_484)
                                        break;
                                    value_141 = spawn_particle_data + 40LL * (jj & 0x3F) + 373128;
                                    vector_19.m128_f32[0] = get_effect_age_scaled((uint64 *)value_141, vector_87.m128_i64[0]);
                                    if (vector_19.m128_f32[0] >= 1.5)
                                        break;
                                    vector_20 = vector_19;
                                    if (!AT(uint8, value_141, 37) && *(uint64 *)value_141 + 15000000LL > value_139) {
                                        amount_11 = AT(float, value_141, 20);
                                        vector_85.m128_i32[0] = vector_20.m128_i32[0];
                                        call_point_value_native(NATIVE_REMOVE_PARTICLE_FX_IN_RANGE, (int64 *)(value_141 + 8),
                                                                (float)(amount_11 * 2.0) + 2.0);
                                        vector_20 = (Vec128)vector_85.m128_u32[0];
                                    }
                                    AT(uint8, value_141, 37) = 1;
                                    if (((uint8)(v_cmpltss(vector_20, (Vec128)0x3E19999Au).m128_u8[0] &
                                                 v_cmpltss((Vec128)0xBF800000, vector_20).m128_u8[0]) &
                                         (value_137 < 8)) == 1) {
                                        value_142 = value_137;
                                        value_143 = AT(uint32, value_141, 28);
                                        ++value_137;
                                        value_142 *= 20;
                                        *(Vec128 *)&current_rewind_shared_state_18[value_142] =
                                            v_mulps((Vec128)rewind_block_2424d0, AT(Vec128, value_141, 8));
                                        *(uint32 *)&current_rewind_shared_state_18[value_142 + 16] = value_143;
                                    }
                                    value_144 = AT(uint8, value_141, 36);
                                    vector_19.m128_i32[1] = 0;
                                    vector_19.m128_u64[1] = 0;
                                    if (value_144 != 0 && vector_20.m128_f32[0] >= 0.0) {
                                        vector_19 = (Vec128) * ((uint32 *)&rewind_data_243d90 + (value_144 == 2));
                                        if (vector_19.m128_f32[0] > vector_20.m128_f32[0]) {
                                            *(uint64 *)vector_71.m256_f32 = AT(uint64, value_141, 8);
                                            vector_71.m256_f32[2] = AT(float, value_141, 16) + 0.5;
                                            vector_19 = (Vec128)0x40A00000u;
                                            draw_orange_light(&vector_71, AS(vec_f4, 5.0 * AT(float, value_141, 20)),
                                                              (float)((float)(vector_20.m128_f32[0] / -0.60000002) + 1.0) * 70.0);
                                        }
                                    }
                                }
                                flag_nearby_records_for_removal(current_rewind_shared_state_18, value_137);
                                value_145 = 376216;
                                for (kk = 0; kk != 128; ++kk) {
                                    pool_object = get_pool_object_by_index(kk, (int *)entity_position);
                                    if (pool_object) {
                                        pool_object_2 = pool_object;
                                        if (is_state_six_or_ten(pool_object) &&
                                            AT(uint64, spawn_particle_data, value_145) > vector_87.m128_u64[0]) {
                                            call_point_value_native(GAME_6B54750, (int64 *)(pool_object_2 + 32), 0.34999999);
                                            ++rewind_int_2f6024;
                                        }
                                    }
                                    value_145 += 16;
                                }
                                refresh_tracked_drawables(vector_87.m128_u64[0],
                                                          (*((uint8 *)0x3001CLL + rotate_vector_7.m128_u64[0]) & 7) == 0);
                                break;
                            }
                            if (*(uint32 *)((char *)0x3E61CLL + 4904 * value_130 + spawn_particle_data)) {
                                value_131 = spawn_particle_data + 4904 * value_130 + 255432;
                                effect_resource = resolve_effect_resource(value_131);
                                if (AT(uint8, value_131, 92)) {
                                    value_132 = *(uint64 *)value_131;
                                    if (value_129 < *(uint64 *)value_131) {
                                        if (effect_resource)
                                            game_5D09280(effect_resource);
                                        AT(uint64, value_131, 56) = 0;
                                        AT(uint8, value_131, 97) = 0;
                                        goto LABEL_394;
                                    }
                                    AT(uint8, value_131, 98) = -1;
                                    if (!AT(uint8, value_131, 93) && value_129 < vector_85.m128_u64[0] + value_132) {
                                        value_133 = rotate_vector_7.m128_u64[0];
                                        particle_anchor_slot =
                                            get_particle_anchor_slot(rotate_vector_7.m128_i64[0], AT(uint32, value_131, 68),
                                                                     AT(uint64, value_131, 24), AT(uint32, value_131, 72));
                                        AT(uint8, value_131, 98) = particle_anchor_slot;
                                        particle_anchor_slot_2 = particle_anchor_slot;
                                        value_134 = AT(uint32, value_131, 84);
                                        value_484 = value_134 < 0xC8;
                                        value_135 = value_134 - 200;
                                        if (value_484)
                                            value_135 = 0;
                                        follow_anchor_point(value_133, particle_anchor_slot_2, value_131 + 24LL * (value_135 % 0xC8) + 104,
                                                            entity_position);
                                        vector_19 = (Vec128)0x40C00000u;
                                        draw_orange_light(entity_position, AS(vec_f4, 6.0), 28.0);
                                    }
                                } else {
                                    AT(uint8, value_131, 98) = -1;
                                }
                                sample_motion_history(value_131, value_129, entity_position, current_rewind_shared_state_18, &vector_75);
                                if (effect_resource) {
                                    effect_elapsed_seconds = get_effect_elapsed_seconds(value_131, value_129);
                                    AT(uint64, effect_resource, 32) |= 8uLL;
                                    AT(uint8, value_131, 95) = 1;
                                    AT(float, effect_resource, 692) = maxf(effect_elapsed_seconds, 0.050000001);
                                    if (value_129 <
                                        *(uint64 *)value_131 +
                                            (uint64) * (uint32 *)(value_131 + 24LL * ((AT(uint32, value_131, 84) - 1) % 0xC8u) + 100)) {
                                        if (!AT(uint8, value_131, 96)) {
                                            freeze_projectile_in_place(effect_resource);
                                            AT(uint8, value_131, 96) = 1;
                                        }
                                        get_entity_script_handle(AT(uint64, effect_resource, 8) & 0xFFFFFFFFFFFFFFF0LL, &vector_71);
                                        refresh_entity_physics_pose((uint64 *)(AT(uint64, effect_resource, 8) & 0xFFFFFFFFFFFFFFF0LL),
                                                                    entity_position, current_rewind_shared_state_18);
                                        vector_19.m128_i32[1] = 0;
                                        vector_19.m128_u64[1] = 0;
                                        set_entity_velocity((int128 *)&vector_71, 0, 0.0, 0.0, 0.0);
                                        AT(uint32, effect_resource, 600) = *(uint32 *)&entity_position[8];
                                        AT(uint64, effect_resource, 592) = *(uint64 *)entity_position;
                                        ++rewind_int_2f6020;
                                    }
                                } else if (AT(uint8, value_131, 92)) {
                                    value_136 = AT(uint64, value_131, 8);
                                    if (value_136) {
                                        if (value_129 < vector_86.m128_u64[0] + value_136) {
                                            if (!AT(uint8, value_131, 97)) {
                                                current_effect_entity_slots = effect_entity_slots;
                                                for (mm = -8; mm; ++mm) {
                                                    if (!current_effect_entity_slots[20]) {
                                                        if ((uint32)has_free_script_handle_slots() &&
                                                            (int)probe_for_ground_or_obstacle(entity_position, AT(uint64, value_131, 16),
                                                                                              current_effect_entity_slots) >= 0) {
                                                            current_effect_entity_slots[20] = 1;
                                                            *((uint32 *)current_effect_entity_slots + 4) = menu_frame_counter;
                                                            AT(uint8, value_131, 97) = mm + 9;
                                                        }
                                                        break;
                                                    }
                                                    current_effect_entity_slots += 24;
                                                }
                                            }
                                            effect_entity = resolve_effect_entity(value_131);
                                            value_129 = vector_87.m128_u64[0];
                                            if (effect_entity) {
                                                effect_entity_2 = (uint64 *)effect_entity;
                                                get_entity_script_handle(effect_entity, &vector_71);
                                                if (!AT(uint8, value_131, 95)) {
                                                    AT(uint8, value_131, 95) = 1;
                                                    call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)&vector_71, 5, 0, 1, 0);
                                                    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)&vector_71, 3, 1, 0, 0);
                                                }
                                                if (!(uint32)is_valid_pointer(effect_entity_2[7])) {
                                                    vector_19.m128_i32[1] = 0;
                                                    vector_19.m128_u64[1] = 0;
                                                    set_entity_velocity((int128 *)&vector_71, 1, 0.0, 0.0, 0.0);
                                                }
                                                refresh_entity_physics_pose(effect_entity_2, entity_position,
                                                                            current_rewind_shared_state_18);
                                                ++rewind_int_2f6020;
                                                value_129 = vector_87.m128_u64[0];
                                            }
                                        }
                                    }
                                }
                            }
                        LABEL_394:
                            ++value_130;
                        }
                    }
                    value_146 = rotate_vector_7.m128_u64[0];
                    vector_21.m128_i32[0] = vector_83.m128_i32[0];
                    vector_21.m128_i32[1] = vector_83.m128_i32[0];
                    vector_21.m128_i32[2] = vector_83.m128_i32[0];
                    vector_21.m128_i32[3] = vector_83.m128_i32[0];
                    value_147 = 0;
                    value_148 = *(uint32 *)(rotate_vector_7.m128_u64[0] + 196608);
                    time_microseconds_11 = (int64)0x30028LL + rotate_vector_7.m128_u64[0];
                    vector_81 = vector_21;
                    while (1) {
                        value_149 = AT(uint32, value_146, 255400);
                        if (value_148 == AT(uint32, value_146, 196612) || value_149 > 63) {
                        LABEL_446:
                            int_2f5b78 = AT(uint32, value_146, 255400);
                            rewind_int_2f6018 += value_149;
                            set_particle_render_hook(1);
                            goto LABEL_447;
                        }
                        value_150 = --value_148 & 0x7FF;
                        value_151 = (uint32)(value_150 << 6);
                        value_152 = AT(uint64, value_146, value_151);
                        value_153 = vector_87.m128_u64[0] - value_152;
                        if (vector_87.m128_u64[0] < value_152) {
                            value_154 = value_147;
                            goto LABEL_445;
                        }
                        if (value_152 + 8000000 < vector_87.m128_u64[0])
                            goto LABEL_446;
                        value_155 = value_146 + value_151;
                        vector_85.m128_u64[0] = value_147;
                        vector_86.m128_i32[0] = value_148;
                        distance_based_end_time_2 = get_distance_based_end_time((uint64 *)value_155, vector_83.m128_f32[0]) - value_152;
                        if (distance_based_end_time_2 < 0)
                            distance_based_end_time_3 = (float)(((uint64)distance_based_end_time_2 >> 1) | distance_based_end_time_2 & 1) +
                                                        (float)(((uint64)distance_based_end_time_2 >> 1) | distance_based_end_time_2 & 1);
                        else
                            distance_based_end_time_3 = (float)distance_based_end_time_2;
                        value_146 = rotate_vector_7.m128_u64[0];
                        value_148 = vector_86.m128_i32[0];
                        if (value_153 < 0) {
                            vector_22 = vector_2;
                            vector_22.m128_f32[0] =
                                (float)(((uint64)value_153 >> 1) | value_153 & 1) + (float)(((uint64)value_153 >> 1) | value_153 & 1);
                        } else {
                            vector_22 = vector_2;
                            vector_22.m128_f32[0] = (float)value_153;
                        }
                        distance_based_end_time_4 = distance_based_end_time_3;
                        vector_23 = vector_22;
                        vector_23.m128_f32[1] = distance_based_end_time_4;
                        vector_24.m128_i32[0] = 897988541;
                        vector_24.m128_i32[1] = 897988541;
                        vector_24.m128_i32[2] = 897988541;
                        vector_24.m128_i32[3] = 897988541;
                        vector_25 = v_divps(v_mulps(vector_23, vector_24), vector_81);
                        if (vector_25.m128_f32[0] > (float)(vector_25.m128_f32[1] + 0.16)) {
                            value_154 = vector_85.m128_i32[0];
                            goto LABEL_445;
                        }
                        vector_82 = vector_25;
                        *(uint32 *)(rotate_vector_7.m128_u64[0] + 255400) = value_149 + 1;
                        value_156 = 16LL * value_149;
                        particle_anchor_slot_3 = get_particle_anchor_slot(value_146, AT(uint32, value_155, 52), AT(uint64, value_155, 16),
                                                                          AT(uint32, value_155, 56));
                        amount_12 = vector_82.m128_f32[0];
                        vector_26 = vector_82;
                        time_microseconds_5 = time_microseconds_11;
                        AT(uint32, time_microseconds_11, value_156) = value_150;
                        *(uint32 *)(time_microseconds_5 + value_156 + 4) = particle_anchor_slot_3;
                        *(uint64 *)(time_microseconds_5 + value_156 + 8) = vector_26.m128_u64[0];
                        if (!AT(uint8, value_155, 61) || amount_12 >= 0.079999998)
                            break;
                        value_154 = vector_85.m128_i32[0] + 1;
                        if (vector_85.m128_i32[0] > 5)
                            goto LABEL_443;
                        value_157 = rotate_vector_7.m128_u64[0];
                        follow_anchor_point(rotate_vector_7.m128_i64[0], particle_anchor_slot_3, value_155 + 24,
                                            current_rewind_shared_state_18);
                        draw_orange_light(current_rewind_shared_state_18, AS(vec_f4, 6.0),
                                          (float)((float)((float)(vector_82.m128_f32[0] / -0.079999998) * 0.69999999) + 1.0) * 28.0);
                        value_146 = value_157;
                    LABEL_444:
                        value_148 = vector_86.m128_i32[0];
                    LABEL_445:
                        value_147 = value_154;
                    }
                    value_154 = vector_85.m128_i32[0];
                LABEL_443:
                    value_146 = rotate_vector_7.m128_u64[0];
                    goto LABEL_444;
                }
            LABEL_447:
                value_158 = rewind_int_2cb7f0;
                value_159 = int_2cb7f4;
                current_rewind_shared_state_12 = (uint64 *)current_rewind_shared_state_19;
                value_160 = *(uint64 *)vector_79.m256_f32;
                vector_85.m128_i32[0] = int_2f6028;
                pointer_47 = current_rewind_shared_state_19 + 156;
                if (LOW8(vector_79.m256_f32[6]) != 0 || (uint32)int_2f6028 >= 2 || rewind_int_2cb7f0 <= 0 || int_2cb7f4 <= 0 ||
                    !(uint32)is_human_ped(*(int64 *)vector_79.m256_f32)) {
                    *(uint64 *)&amount_15 = *((uint32 *)current_rewind_shared_state_12 + 619);
                    update_rewind_camera(*((uint32 *)current_rewind_shared_state_12 + 617),
                                         *((uint32 *)current_rewind_shared_state_12 + 618), value_160, 0, *(float *)&amount_15);
                    stop_rewind_visuals(1, amount_15);
                LABEL_516:
                    if (pointer_46[3].m128_i8[4] == 1) {
                        value_180 = rewind_int_2cb7f0;
                        value_181 = int_2cb7f4;
                        value_182 = (*(uint64 *)GAME_EAB6FE8);
                        LOW32(value_586) = int_2f6028;
                        if (rewind_int_2cb7f0 > 0 && int_2cb7f4 > 0 && (uint32)int_2f6028 < 2 && (*(uint64 *)GAME_EAB6FE8) < 2u &&
                            current_rewind_shared_state_19[154].m128_i32[1] != current_rewind_shared_state_19[153].m128_i32[2] &&
                            (int)get_free_draw_slots() >= 4) {
                            value_183 = 12;
                            if (value_180 < 0xC)
                                value_183 = value_180;
                            value_184 = 100;
                            if (value_181 < 0x64)
                                value_184 = value_181;
                            get_camera_view_matrix(current_rewind_shared_state_18, value_182, 1.0);
                            current_rewind_shared_state_13 = (uint64 *)current_rewind_shared_state_19;
                            value_185 = 80LL * current_rewind_shared_state_19[154].m128_i32[1];
                            LOW32(pointer_45) = projected_point_depth;
                            value_186 = pointer_47[4].m128_i8[value_185 + 4] < 3u;
                            *(uint64 *)&wide_50 = 0;
                            vector_37 = (Vec128) * ((uint32 *)&rewind_data_243488 + value_186);
                            vector_72.m128_i32[0] = esp_box_style;
                            LOW32(value_185) = selection_box_color_index;
                            selection_box_color_index = -1;
                            LOW32(value_585) = value_185;
                            current_box_world_position_xy = box_world_position_xy;
                            box_world_position_xy = 0;
                            vector_85 = vector_37;
                            *(uint64 *)vector_71.m256_f32 = current_box_world_position_xy;
                            LOW32(current_box_world_position_xy) = box_world_position_z;
                            box_world_position_z = 0;
                            LOW32(vector_71.m256_f32[2]) = current_box_world_position_xy;
                            free_draw_slots = get_free_draw_slots();
                            esp_box_style = free_draw_slots;
                            value_587 = value_183;
                            vector_76.m128_u64[0] = 0;
                            LOW32(pointer_46) = *((uint32 *)current_rewind_shared_state_13 + 617);
                            *(float *)vector_73.m128i_i32 = (float)(value_183 + 1);
                            LOW32(wide_18) = 0x80000000;
                            DWORD1(wide_18) = 0x80000000;
                            DWORD2(wide_18) = 0x80000000;
                            HIGH32(wide_18) = 0x80000000;
                            wide_51 = wide_18;
                            vector_87 = (Vec128)(wide_18 ^ *(uint128 *)&vector_85);
                            vector_74.m128_f32[0] = (float)value_184 * 2.0999999;
                            while (vector_76.m128_i32[0] <= (uint32)value_587) {
                                if (free_draw_slots < 4)
                                    break;
                                value_187 = 5LL * (int)pointer_46;
                                value_188 = 5LL * current_rewind_shared_state_19[154].m128_i32[1];
                                if (pointer_47[value_187 + 3].m128_i8[4] != pointer_47[value_188 + 3].m128_i8[4])
                                    break;
                                pointer_14 = &pointer_47[value_187];
                                if (pointer_14[2].m128_i32[3] != pointer_47[value_188 + 2].m128_i32[3])
                                    break;
                                amount_17 = (float)vector_76.m128_i32[0] / *(float *)vector_73.m128i_i32;
                                amount_18 = (float)(amount_17 * -146.0) + 252.0;
                                LOW8(value_588) = (uint32)value_586 != 0 ? -1 : (int)(float)((float)(amount_17 * 104.0) + 58.0);
                                if ((uint32)value_586)
                                    amount_18 = (float)(amount_17 * -130.0) + 198.0;
                                BYTE1(value_588) = (int)amount_18;
                                value_189 = (int)(float)((float)(amount_17 * 81.0) + 84.0);
                                if (!(uint32)value_586)
                                    LOW8(value_189) = -5;
                                BYTE2(value_588) = value_189;
                                vector_80.m128_i32[0] = (int)(float)((float)(1.0 - amount_17) * vector_74.m128_f32[0]);
                                *(float *)&current_spawn_particle_data_20 = (float)((float)((float)(1.0 - amount_17) * 5.0) + 2.0) / 2160.0;
                                value_190 = 0;
                                rotate_vector_6.m128_i32[0] = vector_80.m128_i32[0] / 5;
                                while (value_190 != 2) {
                                    vector_38 = vector_87;
                                    if (value_190)
                                        vector_38 = vector_85;
                                    rotate_vector_7 = *pointer_14;
                                    rotate_vector_2 = AS(
                                        Vec128,
                                        rotate_vector_by_quaternion(AS(vec_f4, pointer_14[1]),
                                                                    AS(vec_f4, v_blendps(vector_38, (Vec128)(*(int128 *)0x241CD0LL), 14))));
                                    vector_39 = v_addps(rotate_vector_2, rotate_vector_7);
                                    *(uint64 *)entity_position = vector_39.m128_u64[0];
                                    *(uint32 *)&entity_position[8] = vector_39.m128_i32[2];
                                    project_world_to_screen_2 = project_world_to_screen(
                                        (float *)current_rewind_shared_state_18, (float *)entity_position, (float *)&text, &amount_54);
                                    value_191 = text;
                                    value_192 = LOW32(amount_54);
                                    value_193 = v_cmpltps((Vec128)0x3D4CCCCDu, (Vec128)(uint32)text).m128_u32[0] &
                                                v_cmpltps((Vec128)(uint32)text, (Vec128)0x3F733333u).m128_u32[0];
                                    value_194 = v_cmpltps((Vec128)0x3DB851ECu, (Vec128)LOW32(amount_54)).m128_u32[0] &
                                                v_cmpltps((Vec128)LOW32(amount_54), (Vec128)0x3F4CCCCDu).m128_u32[0];
                                    value_195 = project_world_to_screen_2 & value_193 & value_194;
                                    if (((uint8)(project_world_to_screen_2 & value_193) & (uint8)value_194) == 1) {
                                        if (*(uint32 *)&entity_position[4 * value_190 - 16]) {
                                            amount_19 = *((float *)&tracked_entity_slot_2 + value_190);
                                            amount_20 = vector_75.m128_f32[value_190];
                                            value_196 = LOW32(amount_54);
                                            *(float *)&value_196 = amount_54 - amount_19;
                                            amount_21 = *(float *)&text - amount_20;
                                            amount_22 = sqrtf((float)(amount_21 * amount_21) +
                                                              (float)(*(float *)&value_196 * *(float *)&value_196));
                                            if (amount_22 > 0.00044999999 && amount_22 < 0.23999999) {
                                                vector_82 = (Vec128)(uint32)text;
                                                vector_81 = (Vec128)LOW32(amount_54);
                                                vector_83.m128_f32[0] = amount_22;
                                                vector_84.m128_f32[0] = (float)(*(float *)&text + amount_20) * 0.5;
                                                vector_86.m128_f32[0] = (float)(amount_54 + amount_19) * 0.5;
                                                rotate_vector_7.m128_f32[0] =
                                                    (float)(sqrtf((float)(amount_21 * amount_21) +
                                                                  (float)((float)(*(float *)&value_196 * *(float *)&value_196) *
                                                                          0.31640625)) *
                                                            *(float *)&current_spawn_particle_data_20) /
                                                    amount_22;
                                                atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(value_196 ^ wide_51)),
                                                                                         AS(vec_f4, amount_21)));
                                                LOW32(time_microseconds_11) = LOW32(atan2_approx_2);
                                                draw_sprite(&value_588, rotate_vector_6.m128_u32[0], AS(vec_f4, vector_84.m128_f32[0]),
                                                            vector_86.m128_f32[0], AS_DOUBLE((uint64)vector_83.m128_u32[0]),
                                                            rotate_vector_7.m128_f32[0] * 4.0, *(float *)&atan2_approx_2);
                                                *(uint64 *)&amount_23 = vector_83.m128_u32[0];
                                                *(float *)&amount_23 = vector_83.m128_f32[0] + 0.00015000001;
                                                draw_sprite(&value_588, vector_80.m128_u32[0], AS(vec_f4, vector_84.m128_f32[0]),
                                                            vector_86.m128_f32[0], amount_23, rotate_vector_7.m128_f32[0],
                                                            *(float *)&time_microseconds_11);
                                                value_192 = vector_81.m128_i32[0];
                                                value_191 = vector_82.m128_i32[0];
                                            }
                                        }
                                        vector_75.m128_i32[value_190] = value_191;
                                        *((uint32 *)&tracked_entity_slot_2 + value_190) = value_192;
                                    }
                                    *(uint32 *)&entity_position[4 * value_190++ - 16] = value_195;
                                }
                                if ((uint32)pointer_46 == current_rewind_shared_state_19[153].m128_i32[2])
                                    break;
                                vector_76.m128_u64[0] = (uint32)(vector_76.m128_i32[0] + 1);
                                free_draw_slots = esp_box_style;
                                LOW32(pointer_46) = ((int)pointer_46 + 1) % 302;
                            }
                            esp_box_style = vector_72.m128_i32[0];
                            selection_box_color_index = value_585;
                            box_world_position_xy = *(uint64 *)vector_71.m256_f32;
                            box_world_position_z = LOW32(vector_71.m256_f32[2]);
                            projected_point_depth = (int)pointer_45;
                        }
                    }
                    rewind_elapsed_ms = (current_rewind_shared_state_19[2].m128_u64[current_rewind_shared_state_19[153].m128_i32[2] + 1] -
                                         current_rewind_shared_state_19[2].m128_u64[0]) /
                                        0x3E8;
                    rewind_status_packed = rewind_elapsed_ms | (rewind_history_seconds << 16);
                LABEL_809:
                    rewind_last_active_frame = menu_frame_counter;
                    return;
                }
                vector_82.m128_u64[0] = value_160;
                wide_49 = 0u;
                memset(buffer_3, 0, 24);
                memset(&vector_71, 0, sizeof(vector_71));
                if (*((int *)current_rewind_shared_state_12 + 615) >= 2) {
                    if (value_158 >= 0xC)
                        value_158 = 12;
                    vector_81.m128_u64[0] = 36000 * value_158 + 140000;
                    vector_80.m128_i32[0] = 1065353216;
                    if ((uint32)value_159 < 0x65)
                        vector_80.m128_f32[0] = (float)value_159 * 0.0099999998;
                    rotate_vector_7.m128_u64[0] = 0;
                    vector_87.m128_u64[0] = 0;
                    value_161 = current_rewind_shared_state_19[154].m128_i32[1];
                LABEL_455:
                    vector_86.m128_u64[0] = vector_87.m128_u64[0];
                    if (vector_87.m128_u64[0] != 3) {
                        value_162 = current_rewind_shared_state_19[153].m128_i32[2];
                        value_163 = current_rewind_shared_state_19[2].m128_u64[value_162 + 1];
                        vector_87.m128_u64[0] = vector_86.m128_u64[0] + 1;
                        value_164 = current_rewind_shared_state_19[2].m128_u64[0] + vector_81.m128_u64[0] * (vector_86.m128_u64[0] + 1);
                        time_microseconds_11 = value_163 - value_164;
                        if (value_163 >= value_164) {
                            value_165 = value_161;
                            while (value_165 != (uint32)value_162) {
                                value_161 = value_165;
                                value_165 = (value_165 + 1) % 302;
                                value_166 = current_rewind_shared_state_19[2].m128_u64[value_165 + 1];
                                if (value_166 >= value_164) {
                                    value_167 = current_rewind_shared_state_19[2].m128_u64[value_161 + 1];
                                    value_168 = value_166 <= value_167;
                                    value_169 = value_166 - value_167;
                                    if (!value_168) {
                                        value_484 = value_164 < value_167;
                                        value_170 = value_164 - value_167;
                                        if (!value_484 && (uint64)value_169 <= 0x249F0) {
                                            if (value_170 < 0) {
                                                vector_27 = vector_2;
                                                vector_27.m128_f32[0] = (float)(((uint64)value_170 >> 1) | value_170 & 1) +
                                                                        (float)(((uint64)value_170 >> 1) | value_170 & 1);
                                            } else {
                                                vector_27 = vector_2;
                                                vector_27.m128_f32[0] = (float)value_170;
                                            }
                                            vector_28 = pointer_47[5 * value_165];
                                            rotate_vector_6.m128_u64[0] = 80LL * value_161;
                                            *(uint64 *)&wide_51 = 80LL * value_165;
                                            amount_13 = vector_27.m128_f32[0] / (float)value_169;
                                            vector_29 = vector_27;
                                            vector_29.m128_f32[0] = amount_13;
                                            vector_30 = *(Vec128 *)((char *)pointer_47 + rotate_vector_6.m128_u64[0]);
                                            vector_76 = vector_29;
                                            vector_29.m128_f32[0] = amount_13;
                                            vector_29.m128_f32[1] = amount_13;
                                            vector_29.m128_f32[2] = amount_13;
                                            vector_29.m128_f32[3] = amount_13;
                                            vector_83 = v_fmadd213ps(v_subps(vector_28, vector_30), vector_29, vector_30);
                                            vector_29.m128_u64[0] = v_subps(vector_83, (Vec128)vector_73).m128_u64[0];
                                            *(double *)vector_30.m128_u64 = dot_product_4d(AS(vec_f4, *(double *)vector_29.m128_u64),
                                                                                           AS(vec_f4, *(double *)vector_29.m128_u64));
                                            LOW32(current_spawn_particle_data_20) = vector_30.m128_i32[0];
                                            if (vector_30.m128_f32[0] > 0.090000004 && *(float *)&current_spawn_particle_data_20 < 225.0) {
                                                value_171 = rotate_vector_7.m128_u64[0];
                                                value_172 = 0;
                                                pointer_13 = (Vec128 *)&current_rewind_shared_state_18[16];
                                                rotate_vector_6.m128_u64[0] += (uint64)pointer_47;
                                                *(uint64 *)&wide_51 = (char *)pointer_47 + wide_51;
                                                while (1) {
                                                    value_484 = value_171-- == 0;
                                                    if (value_484)
                                                        break;
                                                    *(uint64 *)&normalize_vector4_5 = v_subps(vector_83, *pointer_13).m128_u64[0];
                                                    dot_product_4d_7 =
                                                        dot_product_4d(AS(vec_f4, normalize_vector4_5), AS(vec_f4, normalize_vector4_5));
                                                    if (*(float *)&dot_product_4d_7 < 0.064999998)
                                                        value_172 = 1;
                                                    pointer_13 += 3;
                                                }
                                                if (!value_172) {
                                                    if (time_microseconds_11 < 0) {
                                                        amount_14 = (float)(((uint64)time_microseconds_11 >> 1) | time_microseconds_11 & 1);
                                                        time_microseconds_6 = amount_14 + amount_14;
                                                    } else {
                                                        time_microseconds_6 = (float)time_microseconds_11;
                                                    }
                                                    vector_31.m128_i32[0] = 1065353216;
                                                    vector_31.m128_i32[1] = 1065353216;
                                                    vector_31.m128_i32[2] = 1065353216;
                                                    vector_31.m128_i32[3] = 1065353216;
                                                    current_spawn_particle_data_2 = (Vec128)(uint32)current_spawn_particle_data_20;
                                                    current_spawn_particle_data_2.m128_f32[0] =
                                                        (float)(*(float *)&current_spawn_particle_data_20 + -0.090000004) / 0.13;
                                                    value_173 =
                                                        (int)(float)((float)((float)(-48 * vector_86.m128_i32[0] + 238) *
                                                                             vector_80.m128_f32[0]) *
                                                                     (float)(minf(1.0, time_microseconds_6 / 100000.0) *
                                                                             v_blendvps(
                                                                                 vector_31, current_spawn_particle_data_2,
                                                                                 v_cmpltss((Vec128)(uint32)current_spawn_particle_data_20,
                                                                                           (Vec128)0x3E6147AEu))
                                                                                 .m128_f32[0]));
                                                    if (value_173 >= 16) {
                                                        slerp_quaternions_2 = *(uint128 *)(rotate_vector_6.m128_u64[0] + 16);
                                                        value_174 = rotate_vector_7.m128_u64[0] + 1;
                                                        value_175 = 48LL * rotate_vector_7.m128_u32[0];
                                                        *(double *)&slerp_quaternions_2 = ((double (*)())slerp_quaternions)(
                                                            *(double *)&slerp_quaternions_2, AT(double, wide_51, 16),
                                                            *(double *)vector_76.m128_u64, *(double *)vector_31.m128_u64);
                                                        vector_32 = vector_76;
                                                        vector_33 = vector_83;
                                                        *(uint32 *)&current_rewind_shared_state_18[value_175] = value_161;
                                                        *(uint32 *)&current_rewind_shared_state_18[value_175 + 4] = value_165;
                                                        rotate_vector_7.m128_u64[0] = value_174;
                                                        *(uint32 *)&current_rewind_shared_state_18[value_175 + 8] = vector_32.m128_i32[0];
                                                        *(uint32 *)&current_rewind_shared_state_18[value_175 + 12] = value_173;
                                                        *(Vec128 *)&current_rewind_shared_state_18[value_175 + 16] = vector_33;
                                                        *(uint128 *)&current_rewind_shared_state_18[value_175 + 32] = slerp_quaternions_2;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    goto LABEL_455;
                                }
                            }
                        }
                    }
                    value_176 = 1;
                    if (rotate_vector_7.m128_i32[0])
                        goto LABEL_483;
                }
                is_camera_system_ready_2 = is_camera_system_ready();
                value_176 = 0;
                LOW32(time_microseconds_11) = 0;
                rotate_vector_7.m128_u64[0] = 0;
                if (is_camera_system_ready_2) {
                LABEL_483:
                    update_rewind_ghosts(vector_82.m128_i64[0], (int128 *)&vector_78, 1);
                    LOW32(time_microseconds_11) = rotate_vector_7.m128_i32[0];
                }
                vector_81.m128_i8[0] = vector_85.m128_i32[0] != 0 && (*(uint64 *)GAME_EAB6FE8) < 2u;
                if (vector_81.m128_i8[0] == 1) {
                    get_camera_view_matrix(&vector_75, (*(uint64 *)GAME_EAB6FE8), 0.0);
                    vector_86.m128_i32[0] = rewind_screen_tint;
                } else {
                    vector_86.m128_i32[0] = rewind_screen_tint;
                    if (((uint8)value_176 & (vector_85.m128_i32[0] == 0)) != 0)
                        goto LABEL_488;
                }
                set_rewind_screen_tint(0);
            LABEL_488:
                value_177 = 16;
                vector_34.m128_u64[0] = value_580;
                time_microseconds_7 = (int)time_microseconds_11;
                value_178 = 0;
                rotate_vector_7.m128_i32[0] = 0;
                vector_87.m128_i32[0] = 0;
                vector_80 = (Vec128)value_580;
                while (value_178 != 3) {
                    rewind_ghost_entity = get_rewind_ghost_entity(value_178, &tracked_entity_slot_2);
                    if (rewind_ghost_entity) {
                        rewind_ghost_entity_2 = rewind_ghost_entity;
                        rotate_vector_7.m128_i32[0] |= 1 << value_178;
                        if (value_178 >= time_microseconds_7) {
                            if (vector_86.m128_i32[0])
                                set_ghost_glow(rewind_ghost_entity, 0, *(double *)vector_34.m128_u64);
                            call_native_int(NATIVE_SET_ENTITY_ALPHA, &tracked_entity_slot_2, 4, 0, 0, 0);
                        } else {
                            vector_35 = *(Vec128 *)&buffer_1[value_177 / 4 + 2];
                            wide_16 = LOW32(buffer_1[value_177 / 4 + 3]);
                            wide_17 = *(uint128 *)&current_rewind_shared_state_18[2 * value_177];
                            text = buffer_1[value_177 / 4 + 2];
                            vector_83 = vector_35;
                            vector_82.m128_i32[0] = wide_16;
                            value_582 = wide_16;
                            wide_50 = wide_17;
                            set_entity_coords_direct(&tracked_entity_slot_2, &text);
                            get_matrix_heading(&wide_50);
                            set_entity_heading(&tracked_entity_slot_2, vector_35.m128_f32[0]);
                            entity_5 = get_entity_from_handle(&tracked_entity_slot_2);
                            if (entity_5) {
                                entity_6 = entity_5;
                                if (entity_5 != read_game_global_pointer(GAME_E0DBCB0)) {
                                    if ((uint32)is_ped_spawned_by_menu(entity_6)) {
                                        *(uint32 *)&entity_position[8] = 0;
                                        *(uint64 *)entity_position = 0;
                                        if ((AT(uint8, entity_6, 49) & 2) != 0)
                                            call_native_int(NATIVE_SET_ENTITY_COLLISION, &tracked_entity_slot_2, 5, 0, 1, 0);
                                        set_entity_velocity_vector(&tracked_entity_slot_2, entity_position);
                                    }
                                }
                            }
                            vector_34.m128_u64[0] = LOW32(buffer_1[value_177 / 4 + 1]);
                            value_179 = HIGH32(buffer_1[value_177 / 4 + 1]);
                            *(uint64 *)&buffer_2[value_177 / 4 - 2] = buffer_1[value_177 / 4];
                            buffer_2[value_177 / 4] = vector_34.m128_i32[0];
                            buffer_2[value_177 / 4 + 1] = 0;
                            *(uint64 *)&vector_71.m256_f32[value_177 / 4] = rewind_ghost_entity_2;
                            call_native_int(NATIVE_SET_ENTITY_ALPHA, &tracked_entity_slot_2, 4, value_179, 0, 0);
                            if (!(vector_87.m128_i32[0] | vector_85.m128_i32[0]))
                                set_rewind_screen_tint(1u);
                            if (rewind_screen_tint) {
                                set_ghost_glow(rewind_ghost_entity_2, value_179, *(double *)vector_34.m128_u64);
                            } else {
                                if (vector_86.m128_i32[0])
                                    set_ghost_glow(rewind_ghost_entity_2, 0, *(double *)vector_34.m128_u64);
                                if (vector_81.m128_i8[0]) {
                                    vector_34 = v_subps(vector_80, vector_83);
                                    amount_16 = sqrtf((float)(vector_34.m128_f32[0] * vector_34.m128_f32[0]) +
                                                      AS_FLOAT(v_mulps(vector_34, vector_34).m128_i32[1]));
                                    if (amount_16 > 0.050000001 && amount_16 < 40.0) {
                                        *(Vec256 *)&entity_position[16] = rewind_block_244c20;
                                        value_583 = AS_UINT32((float)value_179 * 0.052999999);
                                        vector_36.m128_f32[0] = 0.46000001 / amount_16;
                                        vector_36.m128_f32[1] = 0.46000001 / amount_16;
                                        vector_36.m128_f32[2] = 0.46000001 / amount_16;
                                        vector_36.m128_f32[3] = 0.46000001 / amount_16;
                                        *(uint64 *)entity_position = v_fmadd213ps(vector_36, vector_34, vector_83).m128_u64[0];
                                        *(float *)&entity_position[8] = vector_82.m128_f32[0] + 0.31999999;
                                        *(uint32 *)&entity_position[12] = 0;
                                        call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, entity_position, 7);
                                    }
                                }
                            }
                            ++vector_87.m128_i32[0];
                        }
                    }
                    ++value_178;
                    value_177 += 24LL;
                }
                if (!vector_87.m128_i32[0])
                    set_rewind_screen_tint(0);
                rewind_int_2f5b28 = time_microseconds_11;
                rewind_int_2f5b24 = vector_87.m128_i32[0];
                rewind_int_2f5b20 = rotate_vector_7.m128_i32[0];
                update_rewind_camera(current_rewind_shared_state_19[154].m128_u32[1], current_rewind_shared_state_19[154].m128_u32[2],
                                     *(int64 *)vector_79.m256_f32, &vector_71, current_rewind_shared_state_19[154].m128_f32[3]);
                goto LABEL_516;
            }
            current_rewind_shared_state_6 = (uint64 *)current_rewind_shared_state_19;
            value_15 = vector_87.m128_i32[0];
            if (time_microseconds_2 - time_microseconds_4 >= 0x35B60) {
                rewind_history_length_2 = get_rewind_history_length(current_rewind_shared_state_19);
                value_15 = vector_87.m128_i32[0];
                value_21 = value_22;
                if (rewind_history_length_2 >= 0x35B60) {
                    value_38 = rotate_vector_6.m128_u64[0];
                    *((uint32 *)current_rewind_shared_state_6 + 616) = 1;
                    current_rewind_shared_state_6[4] = current_rewind_shared_state_6[value_38 + 5];
                    *((uint32 *)current_rewind_shared_state_6 + 617) = value_22;
                    goto LABEL_132;
                }
            }
        LABEL_155:
            value_46 = current_rewind_shared_state_6[1] + value_19;
            current_rewind_shared_state_6[1] = value_46;
            if (value_15) {
                if (value_46 < current_rewind_shared_state_6[2])
                    goto LABEL_787;
                current_rewind_shared_state_10 = (uint64 *)current_rewind_shared_state_19;
                rotate_vector_7.m128_i32[0] = (value_21 + 1) % 302;
                current_rewind_shared_state_19[153].m128_i32[2] = rotate_vector_7.m128_i32[0];
                if (value_15 > 301)
                    goto LABEL_197;
            } else {
                *((uint32 *)current_rewind_shared_state_6 + 614) = 0;
                current_rewind_shared_state_10 = current_rewind_shared_state_6;
                rotate_vector_7.m128_i32[0] = 0;
            }
            *((uint32 *)current_rewind_shared_state_10 + 615) = value_15 + 1;
        LABEL_197:
            value_61 = rotate_vector_7.m128_i32[0];
            current_rewind_shared_state_10[rotate_vector_7.m128_i32[0] + 5] = value_46;
            value_62 = 80 * value_61;
            current_rewind_shared_state_10[2] = current_rewind_shared_state_10[1] -
                                                (current_rewind_shared_state_10[1] - current_rewind_shared_state_10[2]) % 0xC350 + 50000;
            value_63 = LOW8(vector_79.m256_f32[6]);
            pointer_6 = (double *)(*(uint64 *)&vector_79.m256_f32[2 * (LOW8(vector_79.m256_f32[6]) == 1)] + 64LL);
            *(double *)rotate_vector.m128_u64 = get_entity_position(pointer_6);
            *(Vec128 *)&current_rewind_shared_state_10[(uint64)value_62 / 8 + 312] = rotate_vector;
            get_entity_rotation_quaternion(pointer_6);
            *(Vec128 *)&current_rewind_shared_state_10[(uint64)value_62 / 8 + 314] = rotate_vector;
            *(double *)rotate_vector.m128_u64 =
                dot_product_4d(AS(vec_f4, *(double *)rotate_vector.m128_u64), AS(vec_f4, *(double *)rotate_vector.m128_u64));
            if (rotate_vector.m128_f32[0] > 0.98000002 && rotate_vector.m128_f32[0] < 1.02) {
                pointer_7 = &vector_78;
                value_64 = (int64)&current_rewind_shared_state_19[(uint64)value_62 / 0x10 + 156];
                if (value_63 == 1)
                    pointer_7 = (Vec256 *)&vector_78.m256_f32[4];
                if (read_entity_position_velocity(pointer_7, (int64)&current_rewind_shared_state_19[(uint64)value_62 / 0x10 + 158], 0)) {
                    AT(float, value_64, 52) = vector_79.m256_f32[6];
                    AT(uint64, value_64, 44) = *(uint64 *)&vector_79.m256_f32[4];
                    if (value_63 == 1) {
                        AT(uint32, value_64, 56) = 0;
                        AT(uint32, value_64, 60) = clear_ped_tasks((int128 *)&vector_78);
                        AT(uint32, value_64, 64) = get_entity_recording_id(&vector_78);
                        ped_task_list = copy_ped_task_list(*(int64 *)&vector_79.m256_f32[2], &vector_71);
                    } else {
                        AT(uint32, value_64, 56) = get_vehicle_ped_is_in((int128 *)&vector_78);
                        AT(uint32, value_64, 60) = clear_ped_tasks((int128 *)&vector_78);
                        AT(uint32, value_64, 64) = get_entity_recording_id(&vector_78);
                        ped_task_list = 0;
                    }
                    AT(uint8, value_64, 68) = ped_task_list;
                    value_284 = *(uint64 *)vector_79.m256_f32;
                    *(double *)rotate_vector.m128_u64 = get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
                    current_camera_frame_data = camera_frame_data;
                    *(uint64 *)entity_position = rotate_vector.m128_u64[0];
                    *(uint32 *)&entity_position[8] = rotate_vector.m128_i32[2];
                    value_285 = rotate_vector_7.m128_u32[0];
                    if (camera_frame_data == 0 || rotate_vector_7.m128_i32[0] >= 0x12Eu || !(uint32)is_valid_pointer(value_284) ||
                        AT(uint8, game_world_state, 10402)) {
                        release_rewind_camera();
                    } else {
                        rotate_vector.m128_i32[1] = 0;
                        rotate_vector.m128_u64[1] = 0;
                        value_291 = (*(uint32 *)(current_camera_frame_data + 4 * value_285) == -1) +
                                    *(uint32 *)(current_camera_frame_data + 4 * value_285) + 1;
                        *(uint32 *)(current_camera_frame_data + 4 * value_285) = value_291;
                        value_292 = AT(uint32, value_284, 156);
                        memset(&current_rewind_shared_state_18[36], 0, 116);
                        *(uint32 *)current_rewind_shared_state_18 = 1;
                        *(uint32 *)&current_rewind_shared_state_18[4] = value_292;
                        *(uint32 *)&current_rewind_shared_state_18[8] = (*(uint64 *)GAME_EB99614);
                        *(uint64 *)&current_rewind_shared_state_18[12] = value_291;
                        *(uint32 *)&current_rewind_shared_state_18[20] = rotate_vector_7.m128_i32[0];
                        *(uint64 *)&current_rewind_shared_state_18[24] = rotate_vector_7.m128_u32[0];
                        *(uint32 *)&current_rewind_shared_state_18[32] = value_292;
                        publish_camera_override(current_rewind_shared_state_18);
                    }
                    current_rewind_vehicle_list = rewind_vehicle_list;
                    if (rotate_vector_7.m128_i32[0] < 0x12Eu && rewind_vehicle_list != 0) {
                        value_286 = 4432 * value_285;
                        value_287 = rotate_vector_7.m128_i32[0];
                        *(uint32 *)(rewind_vehicle_list + value_286 + 12) = 0;
                        AT(uint32, current_rewind_vehicle_list, value_286) = 0;
                        value_288 = AT(uint32, current_rewind_vehicle_list, 1347328) + 1;
                        value_484 = value_287 == 0;
                        value_289 = value_287 - 1;
                        AT(uint32, current_rewind_vehicle_list, 1347328) = value_288;
                        *(uint32 *)(current_rewind_vehicle_list + value_286 + 4) = value_288;
                        value_290 = 301;
                        if (!value_484)
                            value_290 = value_289;
                        *(uint32 *)(current_rewind_vehicle_list + value_286 + 8) =
                            *(uint32 *)(current_rewind_vehicle_list + 4432 * value_290 + 4);
                        if (!player_state_flags && get_entity_from_handle(&vector_78)) {
                            pointer_24 = (uint32 *)(value_286 + current_rewind_vehicle_list);
                            entity_7 = get_entity_from_handle(&vector_78);
                            entity_8 = get_entity_from_handle(&vector_78.m256_f32[4]);
                            capture_protected_entities(current_rewind_shared_state_18, entity_7, entity_8);
                            remember_recent_vehicle(*(int64 *)&current_rewind_shared_state_18[24]);
                            remember_recent_vehicle(*(int64 *)&current_rewind_shared_state_18[8]);
                            collect_entities_to_record(2, 0x10u, entity_position, current_rewind_shared_state_18, pointer_24, 80.0);
                            collect_entities_to_record(3, 0x18u, entity_position, current_rewind_shared_state_18, pointer_24, 48.0);
                            rotate_vector = (Vec128)0x41B00000u;
                            collect_entities_to_record(4, 8u, entity_position, current_rewind_shared_state_18, pointer_24, 22.0);
                        }
                    }
                    rewind_position_value = current_rewind_shared_state_19[153].m128_i32[3];
                    rewind_history_seconds = (uint32)get_rewind_history_length(current_rewind_shared_state_19) / 0x3E8;
                    rewind_entity_flag_byte = LOW8(vector_79.m256_f32[6]);
                LABEL_787:
                    current_rewind_effect_job_data = rewind_effect_job_data;
                    game_global_pointer_2 = read_game_global_pointer(GAME_EBBB860);
                    if (rewind_int_2cb744 != 0 && game_global_pointer_2 != 0 && *(uint64 *)game_global_pointer_2 == GAME_A795D20) {
                        if (rewind_effect_job_state == 2 &&
                            (game_global_pointer_2 != *(int64 *)((char *)((int64 *)0x2D0000LL) + current_rewind_effect_job_data) ||
                             *(uint8 ***)(game_global_pointer_2 + 8) != &rewind_pointer_2cb748))
                            rewind_effect_job_state = 0;
                        if (rewind_effect_job_state || AT(uint64, game_global_pointer_2, 8)) {
                            if (rewind_effect_job_state == 1 &&
                                (uint32)(AT(uint32, game_global_pointer_2, 5448) -
                                         *(int *)((char *)((int *)0x2D0008LL) + current_rewind_effect_job_data)) >= 3) {
                                *(int *)((char *)((int *)0x2D001CLL) + current_rewind_effect_job_data) = 0;
                                *(int64 *)((char *)((int64 *)0x2D0014LL) + current_rewind_effect_job_data) = 0;
                                *(int64 *)((char *)((int64 *)0x2D0024LL) + current_rewind_effect_job_data) = 2;
                                rewind_effect_job_state = 2;
                                advance_aligned_offset(1);
                                atomic_exchange((volatile int64 *)(game_global_pointer_2 + 8), &rewind_pointer_2cb748);
                                if (!rewind_int_2f5d8c++)
                                    write_log_line("rewind sound: listening, bed goes out as %u, 3D audio submix %d, motors %d",
                                                   (*(uint64 *)GAME_AEE9814), (*(uint64 *)GAME_EBA7DC2), (*(uint64 *)GAME_EBA7DC8));
                            } else if (!rewind_effect_job_state && !rewind_int_2f5d8c++) {
                                write_log_line("rewind sound: off, the device has a listener already: %x",
                                               AT(uint64, game_global_pointer_2, 8));
                            }
                        } else {
                            *(int64 *)((char *)((int64 *)0x2D0000LL) + current_rewind_effect_job_data) = game_global_pointer_2;
                            *(int *)((char *)((int *)0x2D0008LL) + current_rewind_effect_job_data) =
                                AT(uint32, game_global_pointer_2, 5448);
                            AT(uint8, game_global_pointer_2, 249107) = 1;
                            rewind_effect_job_state = 1;
                        }
                        advance_aligned_offset(1);
                    } else if (rewind_effect_job_state) {
                        finish_pending_effect_job();
                    }
                    value_293 = current_rewind_shared_state_19->m128_u64[1];
                    current_spawn_particle_data_20 = spawn_particle_data;
                    vector_82.m128_u64[0] = value_293;
                    if (!spawn_particle_data)
                        goto LABEL_1036;
                    LOW32(pointer_45) = (*(uint64 *)GAME_DB00108);
                    value_581 = (*(uint64 *)GAME_D578298);
                    value_294 = (*(uint64 *)GAME_DB406E0);
                    value_485 = AT(uint32, current_spawn_particle_data_20, 196624) == 0;
                    vector_87.m128_i32[0] = (*(uint64 *)GAME_DB416F0);
                    if (value_485) {
                        current_spawn_particle_data_6 = current_spawn_particle_data_20;
                        value_295 = (int)pointer_45;
                        value_296 = value_581;
                        value_297 = vector_82.m128_u64[0];
                        AT(uint32, current_spawn_particle_data_20, 196624) = 1;
                        AT(uint32, current_spawn_particle_data_6, 196628) = value_295;
                        AT(uint32, current_spawn_particle_data_6, 196632) = value_296;
                        *(uint64 *)((char *)0x30020LL + current_spawn_particle_data_6) = value_297;
                    }
                    value_298 = (int)pointer_45;
                    value_299 = value_294 & ~(value_294 >> 31);
                    value_300 = vector_84.m128_u64[0];
                    if (value_299 < 100)
                        value_300 = (uint32)value_299;
                    vector_84.m128_u64[0] = value_300;
                    for (nn = 0; nn != vector_84.m128_u64[0]; nn = rotate_vector_7.m128_u64[0] + 1) {
                        rotate_vector_7.m128_u64[0] = nn;
                        value_301 = *(uint64 *)(8 * nn + GAME_DB403C0);
                        if ((uint32)is_valid_pointer(value_301)) {
                            for (i1 = 0; i1 < AT(uint32, value_301, 496) && i1 < 0x10; ++i1) {
                                value_302 = *(uint64 *)(value_301 + 8 * i1 + 368);
                                is_valid = is_valid_pointer(value_302);
                                value_303 = value_298;
                                if (is_valid)
                                    value_303 = AT(uint32, value_302, 184);
                                current_spawn_particle_data_7 = current_spawn_particle_data_20;
                                if (value_303 - value_298 < 0) {
                                    if (value_303 - AT(uint32, current_spawn_particle_data_20, 196628) < 0) {
                                        value_314 = AT(uint32, current_spawn_particle_data_20, 196608) + 2047;
                                        while (value_314 - AT(uint32, current_spawn_particle_data_20, 196612) != 2047) {
                                            value_315 = (uint16)(value_314 & 0x7FF) << 6;
                                            if (AT(uint64, current_spawn_particle_data_20, value_315) + 8000000LL <= vector_82.m128_u64[0])
                                                break;
                                            value_311 = current_spawn_particle_data_20 + value_315;
                                            --value_314;
                                            if (AT(uint32, value_311, 48) == value_303) {
                                                if (!AT(uint64, value_311, 8))
                                                    goto LABEL_832;
                                                break;
                                            }
                                        }
                                    } else {
                                        value_304 = AT(uint32, current_spawn_particle_data_20, 196608);
                                        value_305 = AT(uint32, current_spawn_particle_data_20, 196612);
                                        value_306 = AT(uint64, value_301, 72);
                                        value_307 = value_304 + 1;
                                        value_308 = value_304 - 2047;
                                        value_309 = AT(uint32, current_spawn_particle_data_20, 196608) & 0x7FF;
                                        AT(uint32, current_spawn_particle_data_20, 196608) = value_307;
                                        value_310 = (uint32)(value_309 << 6);
                                        if ((uint32)(value_307 - value_305) < 0x801)
                                            value_308 = value_305;
                                        value_311 = current_spawn_particle_data_7 + value_310;
                                        AT(uint32, current_spawn_particle_data_7, 196612) = value_308;
                                        value_312 = *(uint64 *)((char *)0x30020LL + current_spawn_particle_data_7);
                                        value_313 = AT(uint32, value_301, 644);
                                        *(uint64 *)(current_spawn_particle_data_7 + value_310 + 40) = 0;
                                        *(uint32 *)(current_spawn_particle_data_7 + value_310 + 52) = 0;
                                        AT(uint64, current_spawn_particle_data_7, value_310) = value_312;
                                        *(uint128 *)(current_spawn_particle_data_7 + value_310 + 8) = 0u;
                                        *(uint128 *)(current_spawn_particle_data_7 + value_310 + 24) = 0u;
                                        *(uint32 *)(current_spawn_particle_data_7 + value_310 + 48) = value_303;
                                        *(uint32 *)(current_spawn_particle_data_7 + value_310 + 56) = value_313;
                                        *(uint8 *)(current_spawn_particle_data_7 + value_310 + 60) = 0;
                                        *(uint8 *)(current_spawn_particle_data_7 + value_310 + 61) = i1 == 0;
                                        *(uint16 *)(current_spawn_particle_data_7 + value_310 + 62) = 0;
                                        *(uint32 *)(current_spawn_particle_data_7 + value_310 + 32) = AT(uint32, value_301, 8);
                                        *(uint64 *)(current_spawn_particle_data_7 + value_310 + 24) = *(uint64 *)value_301;
                                        if ((uint32)is_valid_pointer(value_306)) {
                                            AT(uint32, value_311, 52) = AT(uint32, value_306, 156);
                                            AT(uint64, value_311, 16) = get_entity_model_hash(value_306);
                                        }
                                        ++rewind_int_2f5d90;
                                        value_298 = (int)pointer_45;
                                    LABEL_832:
                                        AT(uint32, value_311, 44) = AT(uint32, value_302, 8);
                                        AT(uint64, value_311, 36) = *(uint64 *)value_302;
                                        rotate_vector = (Vec128)AT(uint32, value_302, 144);
                                        if (rotate_vector.m128_f32[0] <= 0.0 || (AT(uint8, value_302, 181) & 1) != 0)
                                            AT(uint64, value_311, 8) = vector_82.m128_u64[0];
                                    }
                                }
                            }
                        }
                    }
                    value_316 = GAME_DB406F0;
                    rotate_vector_6.m128_u64[0] = current_spawn_particle_data_20 + 0x20000;
                    value_317 = vector_87.m128_i32[0] & ~(vector_87.m128_i32[0] >> 31);
                    value_318 = 256;
                    if (value_317 < 256)
                        value_318 = (uint32)value_317;
                    value_319 = 0;
                    vector_80.m128_u64[0] = value_318;
                    vector_84.m128_u64[0] = current_spawn_particle_data_20 + 36;
                    vector_86.m128_u64[0] = current_spawn_particle_data_20 + 24;
                    while (value_319 != vector_80.m128_u64[0]) {
                        value_320 = *(uint64 *)(8 * value_319 + 0xDB42710);
                        vector_81.m128_u64[0] = *(uint64 *)(8 * value_319 + 0xDB43720);
                        if ((uint32)is_valid_pointer(value_320))
                            value_321 = AT(uint32, value_320, 156);
                        else
                            value_321 = 0;
                        current_spawn_particle_data_8 = (uint32 *)current_spawn_particle_data_20;
                        amount_24 = 0.25;
                        vector_83.m128_u64[0] = value_319;
                        vector_85.m128_u64[0] = 16 * value_319 + GAME_DB406F0;
                        value_322 = AT(uint32, current_spawn_particle_data_20, 196608);
                        value_323 = AT(uint32, current_spawn_particle_data_20, 196612);
                        value_324 = value_322 + 2047;
                        rotate_vector_7.m128_u64[0] = -1;
                        while (value_322 != value_323) {
                            value_325 = (uint16)(--value_322 & 0x7FF) << 6;
                            if (*(uint64 *)((char *)current_spawn_particle_data_8 + value_325) + 4000000LL <= vector_82.m128_u64[0])
                                break;
                            text_3 = (char *)current_spawn_particle_data_8 + value_325;
                            if (*((uint32 *)text_3 + 13) == value_321) {
                                value_326 = *((uint64 *)text_3 + 1);
                                if (!value_326 || value_326 == vector_82.m128_u64[0]) {
                                    vector_87.m128_f32[0] = amount_24;
                                    value_327 = 0;
                                    value_328 = 0;
                                    vector_45 = AS(Vec128, 0u);
                                    value_329 = (uint16)(value_324 & 0x7FF) << 6;
                                    value_330 = value_329 + vector_86.m128_u64[0];
                                    value_331 = vector_84.m128_u64[0] + value_329;
                                    while (value_328 != 3) {
                                        amount_25 = *(float *)(value_331 + 4 * value_328 - 12);
                                        amount_26 = *(float *)(value_331 + 4 * value_328) - amount_25;
                                        *(float *)&current_rewind_shared_state_18[4 * value_328] = amount_26;
                                        vector_45.m128_f32[0] = (float)(amount_26 * amount_26) + vector_45.m128_f32[0];
                                        wide_19 = *(uint32 *)(value_316 + 4 * value_328++);
                                        *(float *)&value_327 =
                                            (float)(amount_26 * (float)(*(float *)&wide_19 - amount_25)) + *(float *)&value_327;
                                    }
                                    *(float *)&value_327 = *(float *)&value_327 / vector_45.m128_f32[0];
                                    value_332 = 0;
                                    value_333 = v_cmpltss((Vec128)0, vector_45).m128_u64[0] & value_327;
                                    vector_46 = (Vec128)0x3F800000u;
                                    vector_46.m128_i32[0] = minf(1.0, *(float *)&value_333);
                                    LOW32(amount_27) = v_andnps(v_cmpltss((Vec128)value_333, (Vec128)0), vector_46).m128_u32[0];
                                    while (value_332 != 3) {
                                        vector_71.m256_f32[value_332] =
                                            (float)(amount_27 * *(float *)&current_rewind_shared_state_18[4 * value_332]) +
                                            *(float *)(value_330 + 4 * value_332);
                                        ++value_332;
                                    }
                                    distance_squared = get_distance_squared(vector_71.m256_f32, (float *)vector_85.m128_u64[0]);
                                    value_334 = rotate_vector_7.m128_u64[0];
                                    current_spawn_particle_data_8 = (uint32 *)current_spawn_particle_data_20;
                                    amount_24 = minf(distance_squared, vector_87.m128_f32[0]);
                                    if (vector_87.m128_f32[0] > distance_squared)
                                        value_334 = value_322;
                                    rotate_vector_7.m128_u64[0] = value_334;
                                }
                            }
                            value_324 += 2047;
                        }
                        value_335 = current_spawn_particle_data_8[49154];
                        value_336 = current_spawn_particle_data_8[49155];
                        value_337 = vector_81.m128_u64[0];
                        value_338 = value_335 - 2047;
                        value_339 = vector_81.m128_u64[0];
                        current_spawn_particle_data_8[49154] = value_335 + 1;
                        if ((uint32)(value_335 + 1 - value_336) < 0x801)
                            value_338 = value_336;
                        pointer_25 = (uint64 *)vector_85.m128_u64[0];
                        current_spawn_particle_data_8[49155] = value_338;
                        value_340 = current_spawn_particle_data_8[49158];
                        wide_20 = *((uint32 *)pointer_25 + 2);
                        vector_87 = (Vec128)*pointer_25;
                        LOW32(time_microseconds_11) = wide_20;
                        if ((uint32)is_valid_pointer(value_339)) {
                            value_341 = AT(uint8, value_337, 48);
                            value_342 = 3;
                            if (value_341 != 3)
                                value_342 = (value_341 == 2) + 1;
                        } else {
                            value_342 = 1;
                        }
                        rotate_vector = vector_87;
                        vector_47 = vector_87;
                        time_microseconds_8 = (uint32)time_microseconds_11;
                        value_343 = rotate_vector_6.m128_u64[0] + 32 * (value_335 & 0x7FFu);
                        *(uint64 *)value_343 = vector_82.m128_u64[0];
                        current_spawn_particle_data_9 = current_spawn_particle_data_20;
                        AT(uint64, value_343, 8) = vector_47.m128_u64[0];
                        AT(uint32, value_343, 16) = time_microseconds_8;
                        AT(uint32, value_343, 20) = value_340;
                        value_344 = rotate_vector_7.m128_i32[0];
                        AT(uint32, value_343, 24) = rotate_vector_7.m128_i32[0];
                        AT(uint8, value_343, 28) = value_342;
                        AT(uint8, value_343, 29) = 0;
                        AT(uint16, value_343, 30) = 0;
                        if (value_344 != -1) {
                            value_345 = (value_344 & 0x7FF) << 6;
                            if (get_distance_squared((float *)(current_spawn_particle_data_9 + value_345 + 36),
                                                     (float *)vector_85.m128_u64[0]) < 0.039999999)
                                *(uint8 *)(current_spawn_particle_data_20 + value_345 + 60) = value_342;
                        }
                        value_316 += 16;
                        value_319 = vector_83.m128_u64[0] + 1;
                    }
                    value_346 = 0;
                    value_347 = *(uint64 *)((char *)0x30020LL + current_spawn_particle_data_20);
                    vector_86.m128_i32[0] = AT(uint32, current_spawn_particle_data_20, 196632);
                    value_348 = 0;
                    time_microseconds_11 = value_347;
                    while (value_348 != 32) {
                        value_349 = *(uint64 *)(8 * value_348++ + GAME_DB44800) != 0;
                        value_346 |= value_349;
                    }
                    if (value_346)
                        vector_83.m128_u64[0] = read_game_frame_id();
                    else
                        vector_83.m128_u64[0] = 0;
                    for (i2 = 0; i2 != 256; i2 += 8) {
                        if (value_346)
                            value_350 = AT(uint64, i2, GAME_DB44800);
                        else
                            value_350 = 0;
                        if ((uint32)is_valid_pointer(value_350)) {
                            value_351 = AT(uint32, value_350, 6760);
                            current_spawn_particle_data_10 = spawn_particle_data;
                            if (*(uint64 *)(spawn_particle_data + 2 * i2 + 375704) != value_350 ||
                                *(uint32 *)(spawn_particle_data + 2 * i2 + 375712) != value_351) {
                                if (AT(uint8, value_350, 4401)) {
                                    *(uint64 *)(spawn_particle_data + 2 * i2 + 375704) = value_350;
                                    *(uint32 *)(current_spawn_particle_data_10 + 2 * i2 + 375712) = value_351;
                                    if (AT(uint32, current_spawn_particle_data_10, 375696)) {
                                        pack_vehicle_input_state(value_350, current_rewind_shared_state_18);
                                        value_352 = current_rewind_shared_state_18[43];
                                        weapon_stats = read_weapon_stats(current_rewind_shared_state_18[43], &vector_71);
                                        if (value_352 != 33) {
                                            if (weapon_stats) {
                                                rotate_vector.m128_f32[0] =
                                                    get_weapon_damage_value(&vector_71, current_rewind_shared_state_18);
                                                current_spawn_particle_data_11 = spawn_particle_data;
                                                rotate_vector_4 = rotate_vector;
                                                rotate_vector_4.m128_f32[0] = rotate_vector.m128_f32[0] * 0.44999999;
                                                value_353 = 2;
                                                value_354 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
                                                *(uint32 *)((char *)0x5BB88LL + spawn_particle_data) = value_354 + 1;
                                                vector_85.m128_f32[0] = rotate_vector.m128_f32[0] * 0.44999999;
                                                rotate_vector_7 = (Vec128) * (uint64 *)current_rewind_shared_state_18;
                                                vector_87.m128_i32[0] = *(uint32 *)&current_rewind_shared_state_18[8];
                                                vector_84 = v_cmpltss(rotate_vector_4, (Vec128)0x3F666666u);
                                                if (value_352 != 53)
                                                    value_353 =
                                                        (vector_71.m256_f32[0] >= 25.0) & (is_plain_bullet_weapon(value_352) &&
                                                                                           (current_rewind_shared_state_18[44] & 2) == 0);
                                                vector_48 = (Vec128)0x40C00000u;
                                                vector_49.m128_i32[0] = 1063675494;
                                                vector_49.m128_i32[1] = 1063675494;
                                                vector_49.m128_i32[2] = 1063675494;
                                                vector_49.m128_i32[3] = 1063675494;
                                                vector_48.m128_i32[0] = minf(6.0, vector_85.m128_f32[0]);
                                                value_355 = current_spawn_particle_data_11 + 40LL * (value_354 & 0x3F) + 373128;
                                                rotate_vector = v_blendvps(vector_48, vector_49, vector_84);
                                                rotate_vector_5 = rotate_vector_7;
                                                wide_21 = vector_87.m128_u32[0];
                                                *(uint64 *)value_355 = vector_82.m128_u64[0];
                                                value_356 = vector_86.m128_i32[0];
                                                AT(uint64, value_355, 8) = rotate_vector_5.m128_u64[0];
                                                AT(uint32, value_355, 16) = wide_21;
                                                AT(uint32, value_355, 20) = rotate_vector.m128_i32[0];
                                                AT(uint32, value_355, 24) = 0;
                                                AT(uint64, value_355, 28) = value_356;
                                                AT(uint8, value_355, 36) = value_353;
                                                AT(uint8, value_355, 37) = 0;
                                                AT(uint8, value_355, 38) =
                                                    (uint8)value_352 < 0x40u && ((1LL << value_352) & 0x23803E88000288FCLL) != 0;
                                                AT(uint8, value_355, 39) = 0;
                                                ++rewind_int_2f5d94;
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            current_spawn_particle_data_12 = spawn_particle_data;
                            *(uint64 *)(spawn_particle_data + 2 * i2 + 375704) = 0;
                            *(uint32 *)(current_spawn_particle_data_12 + 2 * i2 + 375712) = 0;
                        }
                    }
                    if (vector_83.m128_u64[0])
                        game_13E65A0(vector_83.m128_u64[0]);
                    value_357 = 376224;
                    for (i3 = 0; i3 != 128; ++i3) {
                        pool_object_3 = get_pool_object_by_index(i3, (int *)current_rewind_shared_state_18);
                        current_spawn_particle_data_13 = spawn_particle_data;
                        value_358 = *(uint32 *)current_rewind_shared_state_18;
                        if (pool_object_3 == 0 || AT(uint32, spawn_particle_data, value_357) != *(uint32 *)current_rewind_shared_state_18) {
                            if (!pool_object_3)
                                value_358 = 0;
                            AT(uint32, spawn_particle_data, value_357) = value_358;
                            *(uint64 *)(current_spawn_particle_data_13 + value_357 - 8) = vector_82.m128_u64[0];
                        }
                        value_357 += 16;
                    }
                    current_spawn_particle_data_14 = spawn_particle_data;
                    value_359 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
                    value_360 = spawn_particle_data + 373128;
                    value_361 = 64;
                    vector_50 = (Vec128)0xC0400000;
                    if (value_359 < 0x40)
                        value_361 = *(uint32 *)((char *)0x5BB88LL + spawn_particle_data);
                    for (i4 = value_359 + 63;; --i4) {
                        value_484 = value_361-- == 0;
                        if (value_484)
                            break;
                        value_362 = 40LL * (i4 & 0x3F);
                        *(uint64 *)vector_71.m256_f32 = *(uint64 *)(value_360 + value_362 + 8);
                        wide_22 = *(uint32 *)(value_360 + value_362 + 16);
                        *(uint64 *)entity_position = *(uint64 *)vector_71.m256_f32;
                        vector_75.m128_i32[0] = 0;
                        vector_71.m256_f32[2] = *(float *)&wide_22 + 0.60000002;
                        *(float *)&entity_position[8] = *(float *)&wide_22 + -3.0;
                        if (!*(uint32 *)(value_360 + value_362 + 32)) {
                            pointer_26 = (uint32 *)(value_362 + value_360);
                            pointer_44 = &vector_75;
                            if ((uint32)run_shape_test_ray((int64 *)&vector_71, entity_position, 0x20001u, 0,
                                                           current_rewind_shared_state_18, 0)) {
                                vector_84.m128_i32[0] = vector_75.m128_i32[0];
                                vector_87.m128_u64[0] = (*(uint64 *)GAME_E8F0558);
                                vector_86.m128_u64[0] = (*(uint64 *)GAME_D43D858);
                                if ((uint32)is_valid_pointer((*(uint64 *)GAME_E8F0558))) {
                                    value_363 = 4096;
                                    value_364 = *(uint32 *)(vector_87.m128_u64[0] + 24);
                                    if (value_364 < 0x1000)
                                        value_363 = value_364;
                                } else {
                                    value_363 = 0;
                                }
                                value_365 = 0;
                                vector_83.m128_u64[0] = (*(uint64 *)GAME_D43D860);
                                while (1) {
                                    vector_85.m128_i32[0] = -11906982;
                                    if (value_365 == value_363)
                                        break;
                                    value_366 = value_365 * *(uint32 *)(vector_87.m128_u64[0] + 28);
                                    rotate_vector_7.m128_u64[0] = *(uint64 *)(vector_87.m128_u64[0] + 32);
                                    value_367 = *(uint64 *)(rotate_vector_7.m128_u64[0] + value_366 + 24);
                                    if ((uint32)is_valid_pointer(value_367)) {
                                        value_368 = 0;
                                        for (i5 = 0;; ++i5) {
                                            value_369 = AT(uint8, value_367, i5);
                                            if (!AT(uint8, value_367, i5) || i5 >= 0x40)
                                                break;
                                            value_370 = 1025 * (32 * ((uint8)(value_369 - 65) < 0x1Au) + value_369 + value_368);
                                            value_368 = value_370 ^ (value_370 >> 6);
                                        }
                                        value_371 = 9 * value_368;
                                    } else {
                                        value_371 = 0;
                                    }
                                    ++value_365;
                                    if (32769 * (value_371 ^ (value_371 >> 11)) == vector_84.m128_i32[0]) {
                                        if ((uint32)is_valid_pointer(vector_86.m128_i64[0])) {
                                            value_372 = 0;
                                            vector_83.m128_u64[0] = (uint32)(16 * vector_83.m128_i32[0]);
                                            while (vector_83.m128_u64[0] != value_372) {
                                                if (*(uint32 *)(vector_86.m128_u64[0] + value_372) ==
                                                    *(uint32 *)(rotate_vector_7.m128_u64[0] + value_366 + 60)) {
                                                    value_373 = *(uint64 *)(vector_86.m128_u64[0] + value_372 + 8);
                                                    if ((uint32)is_valid_pointer(value_373)) {
                                                        vector_85.m128_i32[0] = AT(uint32, value_373, 24) | 0xFF000000;
                                                        goto LABEL_938;
                                                    }
                                                }
                                                value_372 += 16;
                                            }
                                        }
                                        break;
                                    }
                                }
                            LABEL_938:
                                value_374 = vector_85.m128_i32[0];
                                pointer_26[8] = vector_85.m128_i32[0];
                                vector_50 = (Vec128)pointer_26[4];
                                vector_50.m128_f32[0] = vector_50.m128_f32[0] - *(float *)&current_rewind_shared_state_18[8];
                                pointer_26[6] = vector_50.m128_i32[0];
                                rewind_int_2f5d98 = value_374;
                            } else {
                                pointer_26[8] = 1;
                            }
                            current_spawn_particle_data_14 = spawn_particle_data;
                            break;
                        }
                    }
                    value_375 = 0;
                    value_376 = vector_82.m128_u64[0];
                    pointer_27 = (uint32 *)(current_spawn_particle_data_14 + 378272);
                    if (!AT(uint32, current_spawn_particle_data_14, 375696))
                        value_376 = 0;
                    while (value_375 != 2048) {
                        resource_slot_index_2 = get_resource_slot_index(value_375);
                        if (!resource_slot_index_2 || *pointer_27 != resource_slot_index_2) {
                            *pointer_27 = resource_slot_index_2;
                            *((uint64 *)pointer_27 - 1) = value_376;
                        }
                        ++value_375;
                        pointer_27 += 4;
                    }
                    value_377 = *(uint32 *)((char *)0x64598LL + current_spawn_particle_data_14);
                    if (value_377) {
                        value_378 = vector_82.m128_u64[0];
                        value_379 = value_377 - 1;
                        *(uint32 *)((char *)0x64598LL + current_spawn_particle_data_14) = value_379;
                        refresh_tracked_drawables(value_378, (value_379 & 7) == 0);
                        current_spawn_particle_data_14 = spawn_particle_data;
                        for (i6 = 378264; i6 != 411032 && !*(uint32 *)((char *)0x64598LL + current_spawn_particle_data_14); i6 += 16) {
                            if (AT(uint64, current_spawn_particle_data_14, i6) > vector_82.m128_u64[0]) {
                                AT(uint64, current_spawn_particle_data_14, i6) = vector_82.m128_u64[0];
                                *(uint32 *)(current_spawn_particle_data_14 + i6 + 12) = 0;
                            }
                        }
                    }
                    ++AT(uint32, current_spawn_particle_data_14, 375692);
                    value_380 = 0;
                    vector_87.m128_i32[0] = get_pool_used_size();
                LABEL_955:
                    if (value_380 != vector_87.m128_i32[0]) {
                        rotate_vector_7.m128_i32[0] = value_380;
                        pool_object_slot = get_pool_object_slot(value_380);
                        if (!pool_object_slot)
                            goto LABEL_1007;
                        current_spawn_particle_data_15 = spawn_particle_data;
                        pool_object_slot_2 = pool_object_slot;
                        value_381 = 0;
                        value_382 = 0;
                        value_383 = AT(uint64, pool_object_slot, 8) & 0xFFFFFFFFFFFFFFF0LL;
                        value_384 = spawn_particle_data + 255432;
                        while (value_381 <= 0x17 && !value_382) {
                            if (AT(uint64, value_384, 56) == pool_object_slot_2) {
                                value_382 = 0;
                                if (AT(uint32, value_384, 64) == AT(uint32, value_383, 156))
                                    value_382 = value_384;
                            } else {
                                value_382 = 0;
                            }
                            ++value_381;
                            value_384 += 4904;
                        }
                        value_385 = AT(uint64, pool_object_slot_2, 32);
                        if (value_382) {
                            if ((value_385 & 0x10021) == 1) {
                                get_entity_rotation_quaternion((double *)(value_383 + 64));
                                vector_85 = vector_50;
                                get_entity_coords_3d(value_383, &tracked_entity_slot_2);
                                *(Vec128 *)entity_position = vector_85;
                                goto LABEL_1000;
                            }
                            goto LABEL_1007;
                        }
                        if (!is_object_flag_live(pool_object_slot_2))
                            goto LABEL_1007;
                        vector_83.m128_u64[0] = value_385;
                        get_entity_rotation_quaternion((double *)(value_383 + 64));
                        vector_84 = vector_50;
                        vector_85.m128_u64[0] = value_383;
                        get_entity_coords_3d(value_383, &tracked_entity_slot_2);
                        *(Vec128 *)entity_position = vector_84;
                        vector_51 = (Vec128)AT(uint32, pool_object_slot_2, 700);
                        value_485 = AT(uint32, current_spawn_particle_data_15, 375696) == 0;
                        value_386 = AT(uint32, pool_object_slot_2, 44);
                        vector_81.m128_u64[0] = AT(uint64, pool_object_slot_2, 24);
                        value_387 = !value_485;
                        vector_86 = vector_51;
                        if ((value_386 & 0x3E0000) == 0x60000) {
                            ped_5 = get_ped_by_pool_index(value_386 & 0x1FFFF);
                            current_spawn_particle_data_15 = spawn_particle_data;
                            vector_84.m128_u64[0] = ped_5;
                        } else {
                            vector_84.m128_u64[0] = 0;
                        }
                        value_388 = value_387;
                        time_microseconds_9 = vector_82.m128_u64[0];
                        value_382 = current_spawn_particle_data_15 + 255432;
                        vector_50 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpleps((Vec128)0, vector_86)) &
                                             *(uint128 *)&PUT_DOWN(v_cmpltps(vector_86, (Vec128)0x3F000000u)));
                        value_389 = vector_50.m128_i8[0] & value_388;
                        if (value_389)
                            time_microseconds_9 = time_microseconds_11;
                        value_390 = current_spawn_particle_data_15 + 260336;
                        for (i7 = 0;; i7 += 4904) {
                            value_391 = AT(uint32, value_382, 84);
                            if (i7 == 112792) {
                                if (value_391 && !((uint8)value_389 | (AT(uint64, value_382, 56) == 0)))
                                    goto LABEL_1007;
                            LABEL_988:
                                wide_49 = 0u;
                                memset(buffer_3, 0, 36);
                                memset(&vector_71, 0, sizeof(vector_71));
                                memset(current_rewind_shared_state_18, 0, sizeof(current_rewind_shared_state_18));
                                *(uint64 *)value_382 = time_microseconds_9;
                                vector_86.m128_i8[0] = value_389;
                                wide_24 = *(uint128 *)&vector_71.m256_f32[4];
                                wide_23 = *(uint128 *)vector_71.m256_f32;
                                wide_25 = buffer_3[0];
                                wide_27 = *(uint128 *)((char *)&buffer_3[1] + 4);
                                wide_26 = *(uint128 *)((char *)buffer_3 + 4);
                                AT(uint128, value_382, 40) = wide_49;
                                AT(uint128, value_382, 56) = wide_25;
                                AT(uint128, value_382, 8) = wide_23;
                                AT(uint128, value_382, 24) = wide_24;
                                AT(uint128, value_382, 60) = wide_26;
                                AT(uint128, value_382, 76) = wide_27;
                                AT(uint8, value_382, 92) = value_389;
                                copy_memory((void *)(value_382 + 93), current_rewind_shared_state_18, 0x12CBu);
                                AT(uint64, value_382, 56) = pool_object_slot_2;
                                value_393 = vector_84.m128_u64[0];
                                value_394 = *(uint32 *)(vector_85.m128_u64[0] + 156);
                                value_395 = vector_84.m128_u64[0];
                                AT(uint32, value_382, 64) = value_394;
                                AT(uint32, value_382, 68) = value_386;
                                if ((uint32)is_valid_pointer(value_395) && AT(uint32, value_393, 156) == value_386)
                                    entity_model_hash = get_entity_model_hash(vector_84.m128_i64[0]);
                                else
                                    entity_model_hash = 0;
                                value_396 = vector_85.m128_u64[0];
                                AT(uint64, value_382, 24) = entity_model_hash;
                                AT(uint64, value_382, 16) = get_entity_model_hash(value_396);
                                value_397 = vector_81.m128_u64[0];
                                value_398 = AT(uint32, pool_object_slot_2, 364);
                                value_399 = vector_81.m128_u64[0];
                                AT(uint32, value_382, 72) = value_398;
                                AT(uint32, value_382, 76) = AT(uint32, pool_object_slot_2, 360);
                                if ((uint32)is_valid_pointer(value_399))
                                    value_400 = AT(uint32, value_397, 28);
                                else
                                    value_400 = 0;
                                AT(uint32, value_382, 80) = value_400;
                                AT(uint32, value_382, 44) = AT(uint32, pool_object_slot_2, 528);
                                AT(uint32, value_382, 48) = AT(uint32, pool_object_slot_2, 532);
                                AT(uint8, value_382, 93) = is_thrown_weapon(value_398);
                                AT(uint8, value_382, 94) = game_5480960(value_394) != 0;
                                if (vector_86.m128_i8[0]) {
                                    value_401 = *(uint64 *)value_382;
                                    pointer_28 = (int128 *)(pool_object_slot_2 + 736);
                                    if (get_vector_length((float *)(pool_object_slot_2 + 736)) <= 1.0)
                                        pointer_28 = &tracked_entity_slot_2;
                                    record_motion_sample((uint32 *)value_382, value_401, pointer_28, entity_position);
                                    ++rewind_int_2f5da0;
                                }
                                LOW32(value_385) = vector_83.m128_i32[0];
                            LABEL_1000:
                                AT(uint32, value_382, 88) = AT(uint32, spawn_particle_data, 375692);
                                value_402 = vector_82.m128_u64[0];
                                vector_50 = (Vec128)AT(uint32, pool_object_slot_2, 692);
                                AT(uint32, value_382, 40) = vector_50.m128_i32[0];
                                AT(uint64, value_382, 32) = value_402;
                                value_403 = AT(uint32, value_382, 84);
                                if (!value_403)
                                    goto LABEL_1006;
                                value_404 = (value_403 - 1) % 0xC8u;
                                if ((value_385 & 0x20000) == 0) {
                                    pointer_29 = (uint32 *)(value_382 + 24 * value_404 + 100);
                                    pointer_30 = (float *)(value_382 + 24 * value_404 + 104);
                                    vector_50.m128_f32[0] = get_distance_squared(pointer_30, (float *)&tracked_entity_slot_2);
                                    if (vector_50.m128_f32[0] > 0.0000099999997) {
                                        value_405 = vector_82.m128_u64[0] - (*(uint64 *)value_382 + *pointer_29);
                                        if (value_405 >= 0x1D4C1) {
                                            vector_52.m128_i32[0] = 1191181824;
                                            vector_52.m128_i32[1] = 1191181824;
                                            vector_52.m128_i32[2] = 1191181824;
                                            vector_52.m128_i32[3] = 1191181824;
                                            vector_50 =
                                                v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128) * ((uint64 *)pointer_29 + 2))), vector_52);
                                            vector_75 = vector_50;
                                            record_motion_sample((uint32 *)value_382, time_microseconds_11, pointer_30, &vector_75);
                                            value_405 = vector_82.m128_u64[0] -
                                                        (*(uint64 *)value_382 +
                                                         *(uint32 *)(value_382 + 100 + 24LL * ((AT(uint32, value_382, 84) - 1) % 0xC8u)));
                                        }
                                        if (value_405 >= 0x7530)
                                        LABEL_1006:
                                            record_motion_sample((uint32 *)value_382, vector_82.m128_i32[0], &tracked_entity_slot_2,
                                                                 entity_position);
                                    }
                                }
                            LABEL_1007:
                                value_380 = rotate_vector_7.m128_i32[0] + 1;
                                goto LABEL_955;
                            }
                            if (!value_391)
                                goto LABEL_988;
                            if (!*(uint32 *)(value_390 + i7 + 84))
                                break;
                            value_392 = AT(uint64, value_382, 56);
                            if (*(uint64 *)(value_390 + i7 + 56)) {
                                if (value_392 && AT(uint64, value_390, i7) < *(uint64 *)value_382)
                                    break;
                            } else if (value_392 || *(uint64 *)(value_390 + i7 + 8) < AT(uint64, value_382, 8)) {
                                break;
                            }
                        LABEL_985:;
                        }
                        value_382 = value_390 + i7;
                        goto LABEL_985;
                    }
                    current_spawn_particle_data_16 = spawn_particle_data;
                    value_406 = spawn_particle_data + 255432;
                    value_407 = 24;
                    value_408 = 200;
                    while (1) {
                        value_484 = value_407-- == 0;
                        if (value_484)
                            break;
                        if (AT(uint64, value_406, 56)) {
                            if (AT(uint32, value_406, 88) != AT(uint32, current_spawn_particle_data_16, 375692)) {
                                value_409 = *(uint32 *)((char *)0x5BB88LL + current_spawn_particle_data_16);
                                value_410 = (AT(uint32, value_406, 84) - 1) % 0xC8u;
                                AT(uint64, value_406, 56) = 0;
                                AT(uint64, value_406, 8) = vector_82.m128_u64[0];
                                if (value_409) {
                                    pointer_31 =
                                        (uint64 *)(current_spawn_particle_data_16 + 373128 + 40LL * (((uint8)value_409 - 1) & 0x3F));
                                    if (*pointer_31 == vector_82.m128_u64[0]) {
                                        value_411 = 24 * value_410;
                                        pointer_32 = (float *)(pointer_31 + 1);
                                        value_408 = 200;
                                        if (get_distance_squared(pointer_32, (float *)(value_406 + 24 * value_410 + 104)) < 100.0) {
                                            vector_53.m128_i32[0] = 1191181824;
                                            vector_53.m128_i32[1] = 1191181824;
                                            vector_53.m128_i32[2] = 1191181824;
                                            vector_53.m128_i32[3] = 1191181824;
                                            *(Vec128 *)current_rewind_shared_state_18 =
                                                v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128) * (uint64 *)(value_406 + value_411 + 116))),
                                                        vector_53);
                                            record_motion_sample((uint32 *)value_406, vector_82.m128_i32[0], pointer_32,
                                                                 current_rewind_shared_state_18);
                                            value_408 = 200;
                                        }
                                    }
                                }
                            }
                        }
                        value_406 += 4904;
                    }
                    release_finished_effect_entities(0);
                    if ((uint32)rewind_texture_index <= 0x1FF) {
                        if (!rewind_paint_texture) {
                            value_408 = 512;
                            rewind_texture_index = 0;
                            if (!(uint32)create_paint_texture(&rewind_paint_texture, 0x200u, 0x200u)) {
                                rewind_texture_index = -1;
                                goto LABEL_1018;
                            }
                        }
                        vector_57 = (Vec128)0x3ECCCCCDu;
                        value_470 = 0;
                        value_577 = rewind_long_2f5bc8;
                        while (2) {
                            value_576 = value_470;
                            if ((uint32)value_470 != 2 && (uint32)rewind_texture_index <= 0x1FF) {
                                value_471 = rewind_texture_index++;
                                vector_58 = vector_2;
                                vector_58.m128_f32[0] = (float)(value_471 & 0x7F);
                                vector_59 = vector_58;
                                vector_59.m128_f32[0] = (float)((float)(vector_58.m128_f32[0] + 0.5) * -0.015625) + 1.0;
                                amount_30 = (float)(vector_59.m128_f32[0] * 2.0) + -1.0;
                                vector_60 = vector_59;
                                *(float *)&value_585 = vector_59.m128_f32[0];
                                if (vector_59.m128_f32[0] <= 0.0) {
                                    vector_60 = (Vec128)(uint32)value_585;
                                    amount_30 = (float)(*(float *)&value_585 * 2.0) + 1.0;
                                }
                                *(float *)&pointer_46 = amount_30;
                                value_579 = 2 * (vector_59.m128_f32[0] > 0.0);
                                value_472 = 0;
                                *(float *)&text_6 = vector_60.m128_f32[0] + 1.0;
                                wide_31 = 0xBE99999A;
                                amount_52 = amount_30 * amount_30;
                                vector_61.m128_i32[0] = 0x80000000;
                                vector_61.m128_i32[1] = 0x80000000;
                                vector_61.m128_i32[2] = 0x80000000;
                                vector_61.m128_i32[3] = 0x80000000;
                                vector_72.m128_f32[0] = vector_60.m128_f32[0] * vector_60.m128_f32[0];
                                value_473 = value_577 + value_471 * rewind_int_2f5bd0;
                                vector_74.m128_u64[0] = (value_471 >> 5) & 0xFFFFFFFC;
                                *(uint64 *)&wide_48 = value_473;
                                amount_53 = amount_30 * 4.0;
                                *(float *)&wide_31 = -0.30000001 - vector_60.m128_f32[0];
                                vector_70 = v_blendvps(vector_61, (Vec128)(wide_31 ^ *(uint128 *)&vector_61),
                                                       v_cmpltss(vector_60, (Vec128)0xBE99999A));
                            LABEL_1152:
                                if (value_472 == 512) {
                                    value_470 = (uint32)(value_576 + 1);
                                    continue;
                                }
                                vector_73.m128i_i64[0] = value_472;
                                value_474 = vector_74.m128_i32[0] | ((uint32)value_472 >> 7);
                                vector_62 = vector_2;
                                vector_62.m128_f32[0] = (float)((float)((float)(value_472 & 0x7F) + 0.5) * 0.015625) + -1.0;
                                value_475 = 31 * value_474;
                                vector_63 = vector_62;
                                vector_63.m128_f32[0] = (float)(vector_62.m128_f32[0] * vector_62.m128_f32[0]) + vector_72.m128_f32[0];
                                amount_31 = sqrtf(vector_63.m128_f32[0]);
                                vector_64 = vector_63;
                                vector_64.m128_f32[0] = amount_31;
                                vector_65 = vector_64;
                                if (value_474 > 0xB) {
                                    vector_86.m128_i32[0] = value_475 + 100;
                                    if (value_474 <= 0xD) {
                                        value_478 = 0;
                                        LOW32(time_microseconds_11) = value_475 + 101;
                                        vector_80.m128_i32[0] = value_475 + 103;
                                        LOW32(pointer_47) = value_475 + 104;
                                        vector_76.m128_i32[0] = value_475 + 102;
                                        value_586 = (uint32)(value_475 + 105);
                                        vector_81.m128_f32[0] = (float)(5 * (value_474 == 12) + 6);
                                        rotate_vector_6.m128_f32[0] = (float)(vector_62.m128_f32[0] + 1.0) * vector_81.m128_f32[0];
                                        LOW32(value_587) = 0;
                                        value_479 = (int)rotate_vector_6.m128_f32[0] - 1;
                                        *(float *)&wide_51 = vector_81.m128_f32[0] * *(float *)&text_6;
                                        amount_35 = 0.0;
                                        value_480 = (int)(float)(vector_81.m128_f32[0] * *(float *)&text_6) - 1;
                                        while (value_478 != 9) {
                                            vector_87.m128_f32[0] = amount_35;
                                            value_481 = value_478 + value_479 - 3 * (value_478 / 3);
                                            rotate_vector_7.m128_f32[0] = (float)value_481 + 0.15000001;
                                            value_482 = value_480 + (uint8)value_478 / 3u;
                                            rotate_vector_7.m128_f32[0] =
                                                (float)(0.69999999 * hash_noise_value(value_481, value_482, vector_86.m128_i32[0])) +
                                                rotate_vector_7.m128_f32[0];
                                            vector_85.m128_f32[0] = (float)(int)value_482 + 0.15000001;
                                            value_408 = value_482;
                                            vector_83.m128_f32[0] =
                                                (float)(hash_noise_value(value_481, value_482, time_microseconds_11) * 0.69999999) +
                                                vector_85.m128_f32[0];
                                            vector_85.m128_f32[0] = (float)(rotate_vector_7.m128_f32[0] / vector_81.m128_f32[0]) + -1.0;
                                            vector_84.m128_f32[0] = (float)(vector_83.m128_f32[0] / vector_81.m128_f32[0]) + -1.0;
                                            if (hash_noise_value(value_481, value_482, vector_80.m128_i32[0]) <=
                                                (float)((float)(-1.15 * sqrtf((float)(vector_85.m128_f32[0] * vector_85.m128_f32[0]) +
                                                                              (float)(vector_84.m128_f32[0] * vector_84.m128_f32[0]))) +
                                                        1.02)) {
                                                value_408 = value_482;
                                                vector_85.m128_i32[0] = hash_noise_value(value_481, value_482, (int)pointer_47);
                                                hash_noise_value_2 = hash_noise_value(value_481, value_482, vector_76.m128_i32[0]);
                                                amount_36 = (float)(vector_85.m128_f32[0] * 2.0) + -1.0;
                                                amount_37 = sqrtf(1.0 - (float)(amount_36 * amount_36));
                                                amount_38 =
                                                    (float)(amount_36 * (float)(*(float *)&wide_51 - vector_83.m128_f32[0])) -
                                                    (float)(amount_37 * (float)(rotate_vector_6.m128_f32[0] - rotate_vector_7.m128_f32[0]));
                                                smoothstep_range_5 = ((float (*)())smoothstep_range)(
                                                    (uint32)value_481, value_482,
                                                    (float)((float)(hash_noise_value_2 * (float)(hash_noise_value_2 * 0.40000001)) *
                                                            hash_noise_value_2) +
                                                        0.1,
                                                    (float)((float)((float)(hash_noise_value_2 * (float)(hash_noise_value_2 * 0.40000001)) *
                                                                    hash_noise_value_2) +
                                                            0.1) *
                                                        0.69999999,
                                                    maxf((float)((float)(AS_FLOAT(LOW32(amount_38) & 0x7FFFFFFF) * 1.7) * 0.60000002) +
                                                             fabs((float)((float)(rotate_vector_6.m128_f32[0] -
                                                                                  rotate_vector_7.m128_f32[0]) *
                                                                          amount_36) +
                                                                  (float)((float)(*(float *)&wide_51 - vector_83.m128_f32[0]) * amount_37)),
                                                         AS_FLOAT(LOW32(amount_38) & 0x7FFFFFFF) * 1.7));
                                                amount_35 = vector_87.m128_f32[0];
                                                if (*(float *)&smoothstep_range_5 > vector_87.m128_f32[0]) {
                                                    value_408 = value_482;
                                                    rotate_vector_7.m128_i32[0] = LOW32(smoothstep_range_5);
                                                    *(float *)&value_587 =
                                                        (float)(0.55000001 * hash_noise_value(value_481, value_482, value_586)) +
                                                        0.44999999;
                                                    amount_35 = rotate_vector_7.m128_f32[0];
                                                }
                                            } else {
                                                amount_35 = vector_87.m128_f32[0];
                                            }
                                            ++value_478;
                                        }
                                        value_473 = wide_48;
                                        *(float *)&current_rewind_shared_state_18[8] = amount_35 * *(float *)&value_587;
                                        *(float *)&current_rewind_shared_state_18[4] = amount_35 * *(float *)&value_587;
                                        *(float *)current_rewind_shared_state_18 = amount_35 * *(float *)&value_587;
                                        goto LABEL_1175;
                                    }
                                    value_586 = 31 * value_474;
                                    if (value_474 != 14) {
                                        vector_84.m128_f32[0] = amount_31;
                                        vector_85.m128_f32[0] = vector_62.m128_f32[0] / (float)(amount_31 + 0.000099999997);
                                        vector_87.m128_f32[0] = *(float *)&value_585 / (float)(amount_31 + 0.000099999997);
                                        rotate_vector_7.m128_i32[0] =
                                            get_value_noise(vector_86.m128_u32[0], (float)(vector_85.m128_f32[0] * 3.0) + 5.0,
                                                            (float)(vector_87.m128_f32[0] * 3.0) + 5.0);
                                        value_491 = (uint32)(value_586 + 101);
                                        value_noise = get_value_noise(value_491, (float)(7.0 * vector_85.m128_f32[0]) + 9.0,
                                                                      (float)(7.0 * vector_87.m128_f32[0]) + 9.0);
                                        amount_42 = (float)((float)(rotate_vector_7.m128_f32[0] *
                                                                    (float)(rotate_vector_7.m128_f32[0] * 0.72000003)) *
                                                            (float)((float)(0.60000002 * value_noise) + 0.40000001)) +
                                                    0.25999999;
                                        smoothstep_range_8 = ((float (*)())smoothstep_range)(value_491, value_408, amount_42,
                                                                                             amount_42 * 0.25, vector_84.m128_f32[0]);
                                        rotate_vector_7.m128_i32[0] = LOW32(smoothstep_range_8);
                                        ((float *(*)())sample_color_ramp)(current_rewind_shared_state_18,
                                                                          (float)(*(float *)&smoothstep_range_8 * 0.75) + 0.44999999);
                                        amount_35 = rotate_vector_7.m128_f32[0] * 0.60000002;
                                        goto LABEL_1175;
                                    }
                                    value_483 = 0;
                                    vector_87 = AS(Vec128, 0u);
                                    value_484 = vector_62.m128_f32[0] < 0.0;
                                    value_485 = vector_62.m128_f32[0] == 0.0;
                                    value_168 = vector_62.m128_f32[0] <= 0.0;
                                    amount_40 = (float)(vector_62.m128_f32[0] * 2.0) + -1.0;
                                    amount_41 = (float)(2.0 * vector_62.m128_f32[0]) + 1.0;
                                    vector_81.m128_f32[0] = amount_40;
                                    if (value_168)
                                        vector_81.m128_f32[0] = amount_41;
                                    vector_66 = (Vec128)0x4E6E6B28u;
                                    LOW8(value_483) = !value_484 && !value_485;
                                    value_486 = value_579 | value_483;
                                    value_487 = 0;
                                    value_488 = 0;
                                    value_489 = value_586 + 101;
                                    value_490 = value_586 + 102;
                                    while (1) {
                                        vector_85.m128_i32[0] = vector_66.m128_i32[0];
                                        if (value_488 == 7)
                                            break;
                                        rotate_vector_7.m128_f32[0] =
                                            (float)(hash_noise_value(value_488, value_486, vector_86.m128_i32[0]) + -0.5) +
                                            *(float *)((char *)&rewind_data_27e690 + value_487);
                                        vector_83.m128_f32[0] = (float)(hash_noise_value(value_488, value_486, value_489) + -0.5) +
                                                                *(float *)((char *)&rewind_data_27e6ac + value_487);
                                        vector_84.m128_i32[0] = sqrtf((float)(rotate_vector_7.m128_f32[0] * rotate_vector_7.m128_f32[0]) +
                                                                      (float)(vector_83.m128_f32[0] * vector_83.m128_f32[0]));
                                        vector_62.m128_f32[0] = hash_noise_value(value_488++, value_486, value_490);
                                        value_487 += 4;
                                        vector_62.m128_f32[0] =
                                            (float)((float)(vector_62.m128_f32[0] * 0.30000001) + 0.51999998) -
                                            (float)((float)((float)(rotate_vector_7.m128_f32[0] * vector_81.m128_f32[0]) +
                                                            (float)(vector_83.m128_f32[0] * *(float *)&pointer_46)) /
                                                    vector_84.m128_f32[0]);
                                        vector_67 = (Vec128)vector_83.m128_u32[0];
                                        vector_66 = vector_62;
                                        vector_66.m128_i32[0] = minf(vector_62.m128_f32[0], vector_85.m128_f32[0]);
                                        vector_67.m128_f32[0] =
                                            (float)((float)(vector_83.m128_f32[0] * 0.40000001) / vector_84.m128_f32[0]) + 0.41999999;
                                        vector_87 = v_blendvps(vector_87, vector_67, v_cmpltss(vector_62, (Vec128)vector_85.m128_u32[0]));
                                    }
                                    vector_68.m128_i32[0] = 1058306785;
                                    vector_68.m128_i32[1] = 1058306785;
                                    vector_68.m128_i32[2] = 1058306785;
                                    vector_68.m128_i32[3] = 1058306785;
                                    value_492 = (uint32)(value_586 + 103);
                                    rotate_vector_7.m128_f32[0] =
                                        sqrtf((float)(vector_81.m128_f32[0] * vector_81.m128_f32[0]) + amount_52) + 0.000099999997;
                                    vector_87 = v_blendvps(vector_87, vector_68, v_cmpltss((Vec128)0x3EAE147Bu, vector_66));
                                    value_408 = 3;
                                    fractal_noise_3 = get_fractal_noise(
                                        value_492, 3, 0, (float)(vector_81.m128_f32[0] * 4.0) + (float)(9 * value_486), amount_53);
                                    vector_87.m128_f32[0] = (float)((float)(fractal_noise_3 + -0.5) * 0.30000001) + vector_87.m128_f32[0];
                                    smoothstep_range_9 =
                                        ((float (*)())smoothstep_range)(value_492, 3, -0.0099999998, 0.050000001, vector_85.m128_f32[0]);
                                    value_473 = wide_48;
                                    amount_35 = *(float *)&smoothstep_range_9 *
                                                AS_FLOAT(v_cmpltss((Vec128)rotate_vector_7.m128_u32[0], (Vec128)0x3F7851ECu).m128_u32[0] &
                                                         0x3F800000);
                                    amount_39 = amount_35 * vector_87.m128_f32[0];
                                } else {
                                    vector_84.m128_f32[0] = amount_31;
                                    vector_65.m128_f32[0] = (float)(amount_31 + -0.40000001) *
                                                            (float)((float)(amount_31 + -0.40000001) + (float)(amount_31 + -0.40000001));
                                    vector_86 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_57, vector_64)) & *(uint128 *)&vector_65);
                                    amount_32 = rewind_data_243fd0[value_474 < 8];
                                    vector_87.m128_f32[0] = vector_62.m128_f32[0] * amount_32;
                                    rotate_vector_7.m128_f32[0] = amount_32 * *(float *)&value_585;
                                    vector_85.m128_i32[0] =
                                        get_fractal_noise(value_475 + 101, 3, 0, (float)(vector_62.m128_f32[0] * amount_32) + 5.0,
                                                          amount_32 * *(float *)&value_585);
                                    fractal_noise =
                                        get_fractal_noise(value_475 + 102, 3, 0, vector_87.m128_f32[0], rotate_vector_7.m128_f32[0] + 9.0);
                                    value_476 = (uint32)(value_475 + 103);
                                    amount_33 = vector_85.m128_f32[0] + -0.5;
                                    amount_34 = fractal_noise + -0.5;
                                    if (value_474 <= 7) {
                                        vector_83.m128_f32[0] = vector_85.m128_f32[0] + -0.5;
                                        vector_81.m128_f32[0] = fractal_noise + -0.5;
                                        fractal_noise_2 = get_fractal_noise(
                                            value_476, 5, 1, (float)(1.5 * vector_87.m128_f32[0]) + (float)(amount_33 * 1.6),
                                            (float)(1.5 * rotate_vector_7.m128_f32[0]) + (float)(amount_34 * 1.6));
                                        value_408 = 3;
                                        value_477 = (uint32)(value_475 + 104);
                                        vector_85.m128_f32[0] = fractal_noise_2 + -0.55000001;
                                        vector_87.m128_f32[0] =
                                            get_fractal_noise(value_477, 3, 0,
                                                              (float)(0.80000001 * vector_87.m128_f32[0]) + vector_83.m128_f32[0],
                                                              (float)(0.80000001 * rotate_vector_7.m128_f32[0]) - vector_81.m128_f32[0]) +
                                            -0.5;
                                        vector_84.m128_f32[0] =
                                            (float)((float)(vector_85.m128_f32[0] * 0.80000001) +
                                                    (float)((float)(vector_87.m128_f32[0] * 1.5) +
                                                            (float)((float)(vector_84.m128_f32[0] * -1.1799999) + 1.02))) -
                                            vector_86.m128_f32[0];
                                        smoothstep_range_2 =
                                            ((float (*)())smoothstep_range)(value_477, 3, 0.02, 0.16, vector_84.m128_f32[0]);
                                        rotate_vector_7.m128_i32[0] = LOW32(smoothstep_range_2);
                                        vector_85.m128_f32[0] =
                                            (float)(vector_87.m128_f32[0] * 0.55000001) +
                                            (float)((float)(1.9 * vector_85.m128_f32[0]) + rewind_data_242fb0[value_474 < 4]);
                                        smoothstep_range_3 =
                                            ((float (*)())smoothstep_range)(value_477, 3, 0.1, 0.80000001, vector_84.m128_f32[0]);
                                        vector_85.m128_f32[0] = (float)(*(float *)&smoothstep_range_3 * 0.40000001) + vector_85.m128_f32[0];
                                        ((float *(*)())sample_color_ramp)(current_rewind_shared_state_18, vector_85.m128_f32[0]);
                                        smoothstep_range_4 = ((float (*)())smoothstep_range)(current_rewind_shared_state_18, 3, 0.5, 1.0,
                                                                                             vector_85.m128_f32[0]);
                                        amount_35 = (float)((float)(*(float *)&smoothstep_range_4 * -0.34999999) + 0.95999998) *
                                                    rotate_vector_7.m128_f32[0];
                                    LABEL_1175:
                                        *(float *)&current_rewind_shared_state_18[12] = amount_35;
                                        pack_float_color_2 = pack_float_color((float *)current_rewind_shared_state_18);
                                        vector_57 = (Vec128)0x3ECCCCCDu;
                                        value_493 = vector_73.m128i_i64[0];
                                        *(uint32 *)(value_473 + 4 * vector_73.m128i_i64[0]) = pack_float_color_2;
                                        value_472 = value_493 + 1;
                                        goto LABEL_1152;
                                    }
                                    value_408 = 5;
                                    vector_87.m128_f32[0] =
                                        get_fractal_noise(value_476, 5, 0, (float)(1.2 * vector_87.m128_f32[0]) + (float)(amount_33 * 1.5),
                                                          (float)(1.2 * rotate_vector_7.m128_f32[0]) + (float)(amount_34 * 1.5)) +
                                        -0.5;
                                    smoothstep_range_6 = ((float (*)())smoothstep_range)(value_476, 5, -0.30000001, 0.30000001,
                                                                                         (float)(*(float *)&value_585 * 0.5) +
                                                                                             (float)(vector_87.m128_f32[0] * 1.3));
                                    rotate_vector_7.m128_f32[0] = (float)(*(float *)&smoothstep_range_6 * 0.38) + 0.62;
                                    smoothstep_range_7 = ((float (*)())smoothstep_range)(
                                        value_476, 5, 0.0, 0.75,
                                        (float)(vector_70.m128_f32[0] * 1.7) +
                                            (float)((float)((float)(vector_87.m128_f32[0] * 1.9) +
                                                            (float)((float)(vector_84.m128_f32[0] * -1.05) + 0.94999999)) -
                                                    vector_86.m128_f32[0]));
                                    amount_35 = *(float *)&smoothstep_range_7 * 0.89999998;
                                    amount_39 = (float)(*(float *)&smoothstep_range_7 * 0.89999998) * rotate_vector_7.m128_f32[0];
                                }
                                *(float *)&current_rewind_shared_state_18[8] = amount_39;
                                *(float *)&current_rewind_shared_state_18[4] = amount_39;
                                *(float *)current_rewind_shared_state_18 = amount_39;
                                goto LABEL_1175;
                            }
                            break;
                        }
                    }
                LABEL_1018:
                    AT(uint32, spawn_particle_data, 375696) = 1;
                    *(uint128 *)vector_71.m256_f32 = 0u;
                    if (is_game_busy_or_paused(&vector_78) || (vehicle_ped_is_3 = get_vehicle_ped_is_in((int128 *)&vector_78)) == 0) {
                        *(uint32 *)entity_position = 0;
                        rotate_vector.m128_i32[2] = 0;
                        value_412 = 0;
                        memset(current_rewind_shared_state_18, 0, 48);
                    } else {
                        vehicle_ped_is_4 = vehicle_ped_is_3;
                        weapon_index = find_weapon_index(vehicle_ped_is_3);
                        *(uint32 *)entity_position = 0;
                        rotate_vector.m128_i32[2] = 0;
                        value_412 = 0;
                        value_413 = 0;
                        memset(current_rewind_shared_state_18, 0, 48);
                        if (weapon_index > 0x3F)
                            goto LABEL_1021;
                        value_412 = 0;
                        ped_ammo_type =
                            call_native_int(NATIVE_GET_PED_AMMO_TYPE_FROM_WEAPON, (int128 *)&vector_78, 3, vehicle_ped_is_4, 0, 0);
                        if (ped_ammo_type) {
                            if ((uint32)is_current_weather_flagged(vehicle_ped_is_4)) {
                            LABEL_1182:
                                native_point_count_2 = get_native_point_count(&vector_78, ped_ammo_type);
                                value_412 = 0;
                                value_413 = 0;
                                if (native_point_count_2 <= 0x270F) {
                                    value_413 = *(uint32 *)entity_position;
                                    rotate_vector.m128_i32[2] = 0;
                                    value_412 = native_point_count_2;
                                    *(uint128 *)current_rewind_shared_state_18 = 0u;
                                    *(uint128 *)&current_rewind_shared_state_18[16] = *(uint128 *)vector_71.m256_f32;
                                    *(uint32 *)&current_rewind_shared_state_18[32] = vehicle_ped_is_4;
                                    *(uint32 *)&current_rewind_shared_state_18[36] = ped_ammo_type;
                                    *(uint32 *)&current_rewind_shared_state_18[40] = *(uint32 *)entity_position;
                                    *(uint32 *)&current_rewind_shared_state_18[44] = native_point_count_2;
                                }
                                goto LABEL_1021;
                            }
                            value_412 = 0;
                            if ((call_native_int(NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT, (int128 *)&vector_78, 5, &vector_71, 0, 0) &
                                 1) != 0 &&
                                *(uint64 *)vector_71.m256_f32 && *(uint64 *)&vector_71.m256_f32[2]) {
                                position_native_bool_2 = query_position_native_bool(&vector_78, (int128 *)&vector_71, entity_position);
                                value_413 = 0;
                                if (position_native_bool_2)
                                    goto LABEL_1182;
                            LABEL_1021:
                                rewind_int_2f5da4 = value_413;
                                rewind_int_2f5da8 = value_412;
                                value_414 = AT(uint32, current_spawn_particle_data_20, 435616);
                                value_415 = AT(uint32, current_spawn_particle_data_20, 435620);
                                value_416 = current_spawn_particle_data_20 + 411040;
                                if (value_414 == value_415 ||
                                    (uint32)memcmp((uint64 *)(value_416 + 48LL * (((uint16)value_414 - 1) & 0x1FF) + 16),
                                                   &current_rewind_shared_state_18[16], 0x20u)) {
                                    value_417 = value_414;
                                    current_spawn_particle_data_17 = current_spawn_particle_data_20;
                                    value_418 = vector_82.m128_u64[0];
                                    value_419 = value_414 + 1;
                                    value_420 = value_414 - 511;
                                    value_421 = 48LL * (value_417 & 0x1FF);
                                    AT(uint32, current_spawn_particle_data_20, 435616) = value_419;
                                    AT(uint64, value_416, value_421) = value_418;
                                    if ((uint32)(value_419 - value_415) < 0x201)
                                        value_420 = value_415;
                                    wide_28 = *(uint128 *)&current_rewind_shared_state_18[24];
                                    rotate_vector.m128_i32[2] = *(uint32 *)&current_rewind_shared_state_18[16];
                                    *(uint128 *)(value_416 + value_421 + 8) = *(uint128 *)&current_rewind_shared_state_18[8];
                                    *(uint128 *)(value_416 + value_421 + 24) = wide_28;
                                    *(uint64 *)(value_416 + value_421 + 40) = *(uint64 *)&current_rewind_shared_state_18[40];
                                    AT(uint32, current_spawn_particle_data_17, 435620) = value_420;
                                }
                                current_spawn_particle_data_18 = (uint32 *)current_spawn_particle_data_20;
                                value_422 = 0;
                                value_423 = current_spawn_particle_data_20 + 435624;
                                while (value_422 != 84) {
                                    value_424 = current_spawn_particle_data_18[value_422 + 108912];
                                    if (value_424) {
                                        current_spawn_particle_data_18[value_422 + 108912] = value_424 - 1;
                                        is_game_busy_or_paused_3 = is_game_busy_or_paused(&vector_78);
                                        current_spawn_particle_data_18 = (uint32 *)current_spawn_particle_data_20;
                                        if (is_game_busy_or_paused_3 ||
                                            (position_native_bool =
                                                 query_position_native_bool(&vector_78, (int128 *)(value_423 + value_422 * 4), &vector_71),
                                             current_spawn_particle_data_18 = (uint32 *)current_spawn_particle_data_20,
                                             position_native_bool) &&
                                                (indexed_native_point = get_indexed_native_point(
                                                     (int128 *)&vector_78, (uint128 *)(value_423 + value_422 * 4),
                                                     *(uint32 *)(current_spawn_particle_data_20 + value_422 * 4 + 435640),
                                                     (LOW32(vector_71.m256_f32[0]) +
                                                      *(uint32 *)(current_spawn_particle_data_20 + value_422 * 4 + 435644)) &
                                                         (uint32) ~(
                                                             (LOW32(vector_71.m256_f32[0]) +
                                                              *(uint32 *)(current_spawn_particle_data_20 + value_422 * 4 + 435644)) >>
                                                             31)),
                                                 current_spawn_particle_data_18 = (uint32 *)current_spawn_particle_data_20,
                                                 indexed_native_point)) {
                                            current_spawn_particle_data_18[value_422 + 108912] = 0;
                                        }
                                    }
                                    value_422 += 7;
                                }
                                update_sky_probe(current_spawn_particle_data_18, &vector_77);
                                value_425 = value_581;
                                current_spawn_particle_data_18[49157] = (uint32)pointer_45;
                                value_426 = vector_82.m128_u64[0];
                                current_spawn_particle_data_18[49158] = value_425;
                                *(uint64 *)((char *)0x30020LL + (uint64)current_spawn_particle_data_18) = value_426;
                                int_2f5b7c = current_spawn_particle_data_18[49152] - current_spawn_particle_data_18[49153];
                                vector_82.m128_u64[0] = current_rewind_shared_state_19->m128_u64[1];
                            LABEL_1036:
                                current_rewind_history_data_3 = rewind_history_data;
                                current_spawn_particle_data_20 = get_time_microseconds();
                                vector_81.m128_u64[0] = current_rewind_history_data_3;
                                if (current_rewind_history_data_3) {
                                    value_427 = (int64)&vector_75;
                                    get_entity_coords_3d(*(int64 *)vector_79.m256_f32, &vector_75);
                                    value_429 = vector_81.m128_u64[0];
                                    value_430 = *(uint32 *)(vector_81.m128_u64[0] + 1456312);
                                    *(uint32 *)(vector_81.m128_u64[0] + 1456312) = value_430 + 1;
                                    if ((value_430 & 7) == 0) {
                                        current_rewind_history_data_6 = rewind_history_data;
                                        value_495 = 0;
                                        memset(current_rewind_shared_state_18, 0, 32);
                                        call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, current_rewind_shared_state_18);
                                        entity_pool_3 = get_entity_pool_by_type(2, (uint32 *)&tracked_entity_slot_2);
                                        value_427 = (int64)&vector_71;
                                        vector_83.m128_u64[0] = get_entity_from_handle(current_rewind_shared_state_18);
                                        get_entity_coords_3d(*(int64 *)vector_79.m256_f32, &vector_71);
                                        while (value_495 != 347904) {
                                            if (*(uint32 *)(current_rewind_history_data_6 + value_495 + 16) &&
                                                !*(uint8 *)(current_rewind_history_data_6 + value_495 + 29) &&
                                                !resolve_recorded_vehicle(current_rewind_history_data_6 + value_495))
                                                *(uint32 *)(current_rewind_history_data_6 + value_495 + 16) = 0;
                                            value_495 += 10872;
                                        }
                                        vector_86.m128_u64[0] = current_rewind_history_data_6;
                                        if (entity_pool_3) {
                                            value_496 = 0;
                                            vector_85.m128_i32[0] = 0;
                                            vector_84.m128_u64[0] = (uint32)tracked_entity_slot_2;
                                            while (value_496 < vector_84.m128_u64[0] && vector_85.m128_i32[0] <= 3) {
                                                value_427 = (uint32)value_496;
                                                typed_pool_entry_3 = get_typed_pool_entry(entity_pool_3, value_496, 2);
                                                if (!typed_pool_entry_3)
                                                    goto LABEL_1220;
                                                value_497 = *(uint64 *)&vector_79.m256_f32[2];
                                                value_427 = (int64)&vector_71;
                                                rotate_vector_7.m128_u64[0] = typed_pool_entry_3;
                                                vector_87.m128_i32[0] = get_squared_distance_to_entity(
                                                    typed_pool_entry_3, vector_71.m256_f32, (float *)entity_position);
                                                value_498 = vector_86.m128_u64[0];
                                                value_499 = 0;
                                                value_429 = 0;
                                                entity_model_hash_2 = 0;
                                                while (value_499 <= 0x1F && !value_429) {
                                                    value_427 = AT(uint32, value_498, 16);
                                                    if (!(uint32)value_427) {
                                                        value_429 = 0;
                                                    LABEL_1206:
                                                        if (!entity_model_hash_2 ||
                                                            *((uint32 *)entity_model_hash_2 + 4) &&
                                                                (!(uint32)value_427 ||
                                                                 (value_427 = AT(uint32, value_498, 20),
                                                                  (uint32)value_427 > *((uint32 *)entity_model_hash_2 + 5)))) {
                                                            entity_model_hash_2 = (uint64 *)value_498;
                                                        }
                                                        goto LABEL_1217;
                                                    }
                                                    if (value_496 == AT(uint16, value_498, 24)) {
                                                        value_429 = 0;
                                                        if (AT(uint32, value_498, 12) == *(uint32 *)(entity_pool_3[4] + 4 * value_496))
                                                            value_429 = value_498;
                                                    } else {
                                                        value_429 = 0;
                                                    }
                                                    if (!AT(uint8, value_498, 26) && !AT(uint8, value_498, 29) &&
                                                        AT(uint32, value_498, 56) != 2) {
                                                        value_500 = AT(uint32, value_498, 20);
                                                        if ((uint32)value_500 > 0x3840 ||
                                                            (float)value_500 > (float)(vector_87.m128_f32[0] + 900.0))
                                                            goto LABEL_1206;
                                                    }
                                                LABEL_1217:
                                                    ++value_499;
                                                    value_498 += 10872LL;
                                                }
                                                value_501 = rotate_vector_7.m128_u64[0] == value_497 ||
                                                            rotate_vector_7.m128_u64[0] == vector_83.m128_u64[0];
                                                if (value_429) {
                                                    amount_43 = vector_87.m128_f32[0];
                                                    AT(uint8, value_429, 26) |= value_501;
                                                    AT(uint32, value_429, 20) = (int64)minf(amount_43, 1000000000.0);
                                                } else if (entity_model_hash_2 && (value_501 || vector_87.m128_f32[0] < 6400.0) &&
                                                           (uint32)can_vehicle_take_damage_state(rotate_vector_7.m128_i64[0]) &&
                                                           !(uint32)is_entity_owned_by_online(rotate_vector_7.m128_i64[0])) {
                                                    memset(entity_model_hash_2, 0, 0x2A78u);
                                                    value_502 = rotate_vector_7.m128_u64[0];
                                                    *entity_model_hash_2 = get_entity_model_hash(rotate_vector_7.m128_i64[0]);
                                                    value_503 = vector_86.m128_u64[0];
                                                    ++vector_85.m128_i32[0];
                                                    amount_44 = minf(vector_87.m128_f32[0], 1000000000.0);
                                                    *((uint32 *)entity_model_hash_2 + 2) = AT(uint32, value_502, 156);
                                                    *((uint32 *)entity_model_hash_2 + 3) = *(uint32 *)(entity_pool_3[4] + 4 * value_496);
                                                    *((uint16 *)entity_model_hash_2 + 12) = value_496;
                                                    *((uint32 *)entity_model_hash_2 + 5) = (int64)amount_44;
                                                    *((uint8 *)entity_model_hash_2 + 26) = value_501;
                                                    value_504 = AT(uint32, value_503, 1456308) + 1;
                                                    AT(uint32, value_503, 1456308) = value_504;
                                                    *((uint32 *)entity_model_hash_2 + 4) = value_504;
                                                    *((uint8 *)entity_model_hash_2 + 38) = 1;
                                                }
                                            LABEL_1220:
                                                ++value_496;
                                            }
                                        }
                                    }
                                    text_4 = (char *)&rewind_data_2f5c98;
                                    vector_80.m128_u64[0] = 32;
                                    value_431 = 9;
                                    do {
                                        if (!--value_431)
                                            goto LABEL_1042;
                                        value_429 = *((uint64 *)text_4 + 3) | *((uint64 *)text_4 + 4);
                                        value_485 = AT(uint128, text_4, 24) == 0;
                                        pointer_33 = text_4 + 24;
                                        text_4 += 24;
                                    } while (value_485);
                                    value_427 = (int64)(pointer_33 + 1);
                                    restore_vehicle_recipes(pointer_33, (int64)(pointer_33 + 1));
                                    *pointer_33 = 0u;
                                LABEL_1042:
                                    current_rewind_history_data_4 = rewind_history_data;
                                    value_432 = (*(uint64 *)GAME_D578298);
                                    value_433 = (*(uint64 *)GAME_EB99610);
                                    AT(uint32, rewind_history_data, 1495256) = 0;
                                    if (value_432 == AT(uint32, current_rewind_history_data_4, 1495248) ||
                                        !AT(uint32, current_rewind_history_data_4, 1495252)) {
                                        AT(uint32, current_rewind_history_data_4, 1495248) = value_432;
                                        AT(uint32, current_rewind_history_data_4, 1495252) = value_433;
                                    } else if (vector_82.m128_u64[0] - AT(uint64, current_rewind_history_data_4, 1495264) >= 0x186A0) {
                                        reserve_ring_bytes_2 = reserve_ring_bytes(1u, value_427, value_429, text_4, value_428);
                                        *(uint32 *)(current_rewind_history_data_4 + 4LL * reserve_ring_bytes_2 + 397056) =
                                            AT(uint32, current_rewind_history_data_4, 1495252);
                                        AT(uint32, current_rewind_history_data_4, 1456304) = reserve_ring_bytes_2 + 1;
                                        value_434 = AT(uint32, current_rewind_history_data_4, 1456300);
                                        AT(uint32, current_rewind_history_data_4, 1456300) = value_434 + 1;
                                        value_435 = vector_82.m128_u64[0];
                                        value_436 =
                                            24LL * ((*(uint32 *)((char *)0x1638A8LL + current_rewind_history_data_4) + value_434) & 0x7FF);
                                        *(uint64 *)(current_rewind_history_data_4 + value_436 + 347904) = vector_82.m128_u64[0];
                                        *(uint32 *)((char *)0x54F08LL + current_rewind_history_data_4 + value_436) = 0;
                                        *(uint32 *)(current_rewind_history_data_4 + value_436 + 347916) = reserve_ring_bytes_2;
                                        *(uint64 *)(current_rewind_history_data_4 + value_436 + 347920) = 2097153;
                                        AT(uint32, current_rewind_history_data_4, 1495248) = value_432;
                                        AT(uint32, current_rewind_history_data_4, 1495252) = value_433;
                                        AT(uint64, current_rewind_history_data_4, 1495264) = value_435;
                                    }
                                    value_437 = vector_82.m128_u64[0];
                                    value_438 = 0;
                                    track_sound_slots_for_rewind(vector_82.m128_u64[0], 0);
                                    record_or_replay_world_objects(value_437, 0);
                                    update_vehicle_damage_rewind(value_437, 0, 0);
                                    for (i8 = vector_81.m128_u64[0]; value_438 != 32;
                                         AT(uint32, i8, 1456316) = ((uint8)value_439 + 1) & 0x1F) {
                                        value_439 = AT(uint32, i8, 1456316);
                                        if (value_438) {
                                            if (*(uint8 *)(i8 + 10872 * value_439 + 27))
                                                break;
                                        }
                                        ++value_438;
                                    }
                                    rotate_vector.m128_i32[0] = 0x7FFFFFFF;
                                    rotate_vector.m128_i32[1] = 0x7FFFFFFF;
                                    rotate_vector.m128_i32[2] = 0x7FFFFFFF;
                                    rotate_vector.m128_i32[3] = 0x7FFFFFFF;
                                    value_440 = 0;
                                    value_441 = 216;
                                    value_442 = 1648;
                                    value_443 = 152;
                                    value_444 = 0;
                                    rotate_vector_6 = rotate_vector;
                                    while (value_440 != 32) {
                                        value_445 = 10872 * value_440;
                                        if (*(uint32 *)(i8 + 10872 * value_440 + 16)) {
                                            value_446 = i8 + value_445;
                                            LOW8(recorded_vehicle_3) = 1;
                                            if (!*(uint8 *)(i8 + value_445 + 29)) {
                                                vector_84.m128_u64[0] = value_443;
                                                vector_87.m128_u64[0] = value_442;
                                                rotate_vector_7.m128_u64[0] = value_441;
                                                vector_85.m128_i32[0] = value_444;
                                                recorded_vehicle_3 = resolve_recorded_vehicle(i8 + value_445);
                                                recorded_vehicle_4 = recorded_vehicle_3;
                                                LOW8(recorded_vehicle_3) = AT(uint32, value_446, 16) != 0;
                                                if (recorded_vehicle_4) {
                                                    value_485 = AT(uint8, value_446, 26) == 0;
                                                    vector_83.m128_i32[0] = recorded_vehicle_3;
                                                    if (!value_485 || AT(uint8, value_446, 28) || AT(uint8, value_446, 38) ||
                                                        value_440 == AT(uint32, i8, 1456316) ||
                                                        (((uint8)value_440 + AT(uint8, i8, 1456312)) & 1) == 0) {
                                                        if ((uint32)can_vehicle_take_damage_state(recorded_vehicle_4)) {
                                                            current_rewind_history_data_5 = rewind_history_data;
                                                            vector_86.m128_u64[0] = rewind_history_data + value_445;
                                                            has_deformation_data_2 = has_deformation_data(recorded_vehicle_4);
                                                            value_485 = *(uint8 *)(current_rewind_history_data_5 + value_445 + 38) == 0;
                                                            has_deformation_data_3 = has_deformation_data_2;
                                                            LOW8(has_deformation_data_2) = 1;
                                                            LOW32(time_microseconds_11) = has_deformation_data_2;
                                                            if (value_485 &&
                                                                value_440 != AT(uint32, current_rewind_history_data_5, 1456316) &&
                                                                (!*(uint8 *)(vector_86.m128_u64[0] + 28) ||
                                                                 ((int)value_440 + AT(uint32, current_rewind_history_data_5, 1456312)) %
                                                                     3u)) {
                                                                if (*(uint8 *)(vector_86.m128_u64[0] + 26)) {
                                                                    value_447 =
                                                                        value_440 + AT(uint32, current_rewind_history_data_5, 1456312);
                                                                    LOW8(value_447) = (((uint8)value_440 +
                                                                                        AT(uint8, current_rewind_history_data_5, 1456312)) &
                                                                                       3) == 0;
                                                                    LOW32(time_microseconds_11) = value_447;
                                                                } else {
                                                                    LOW32(time_microseconds_11) = 0;
                                                                }
                                                            }
                                                            value_448 = vector_86.m128_u64[0];
                                                            value_449 = 45;
                                                            if (has_deformation_data_3 == *(uint8 *)(vector_86.m128_u64[0] + 27))
                                                                value_449 = (*(uint8 *)(vector_86.m128_u64[0] + 28) == 0) +
                                                                            *(uint8 *)(vector_86.m128_u64[0] + 28) - 1;
                                                            pointer_34 = (const void *)(current_rewind_history_data_5 + 1457352);
                                                            value_450 = vector_86.m128_u64[0];
                                                            *(uint8 *)(vector_86.m128_u64[0] + 28) = value_449;
                                                            AT(uint8, value_448, 27) = has_deformation_data_3;
                                                            capture_vehicle_damage_state(
                                                                recorded_vehicle_4, value_450,
                                                                (uint32 *)(current_rewind_history_data_5 + 1457352));
                                                            value_485 = (uint8)time_microseconds_11 == 0;
                                                            AT(uint32, current_rewind_history_data_5, 1458700) =
                                                                AT(uint32, value_448, 1564);
                                                            if (!value_485)
                                                                capture_vehicle_deformation(recorded_vehicle_4,
                                                                                            current_rewind_history_data_5 + 1457352);
                                                            pointer_35 = (uint64 *)(value_448 + 216);
                                                            if (AT(uint8, value_448, 38)) {
                                                                copy_memory((void *)(value_448 + 216), pointer_34, 0x29A0u);
                                                                AT(uint8, value_448, 38) = 0;
                                                            } else {
                                                                vector_54 = (Vec128) *
                                                                            (uint32 *)((char *)0x164210LL + current_rewind_history_data_5);
                                                                vector_55 = (Vec128)AT(uint32, value_448, 1568);
                                                                value_451 = 0;
                                                                value_452 = current_rewind_history_data_5 + rotate_vector_7.m128_u64[0];
                                                                vector_56 = vector_54;
                                                                vector_56.m128_f32[0] = vector_54.m128_f32[0] - vector_55.m128_f32[0];
                                                                rotate_vector = v_blendvps(vector_54, vector_55,
                                                                                           v_cmpltss((Vec128)(*(uint128 *)&vector_56 &
                                                                                                              *(uint128 *)&rotate_vector_6),
                                                                                                     (Vec128)0x3F000000u));
                                                                *(uint32 *)((char *)0x164210LL + current_rewind_history_data_5) =
                                                                    rotate_vector.m128_i32[0];
                                                                while (value_451 != 200) {
                                                                    rotate_vector = (Vec128) * (uint32 *)(value_452 + 4 * value_451);
                                                                    if (rotate_vector.m128_f32[0] > 0.0) {
                                                                        amount_28 = *((float *)pointer_34 + value_451);
                                                                        amount_29 = amount_28 - rotate_vector.m128_f32[0];
                                                                        if ((float)(amount_28 - rotate_vector.m128_f32[0]) != 0.0 &&
                                                                            (float)((float)(rotate_vector.m128_f32[0] * 0.02) + 5.0) >
                                                                                amount_29 &&
                                                                            amount_29 > -5.0 &&
                                                                            (amount_28 < 45.0 || rotate_vector.m128_f32[0] >= 45.0) &&
                                                                            (amount_28 < 100.0 || rotate_vector.m128_f32[0] >= 100.0) &&
                                                                            (amount_28 < 1000.0 || rotate_vector.m128_f32[0] >= 1000.0)) {
                                                                            *((uint32 *)pointer_34 + value_451) = rotate_vector.m128_i32[0];
                                                                        }
                                                                    }
                                                                    ++value_451;
                                                                }
                                                                value_453 = 0;
                                                                value_454 = current_rewind_history_data_5 + vector_87.m128_u64[0];
                                                                while (value_453 != 6) {
                                                                    value_455 = AT(uint8, value_454, value_453);
                                                                    value_456 =
                                                                        *((uint8 *)0x164260LL + current_rewind_history_data_5 + value_453);
                                                                    value_457 = value_456 - value_455;
                                                                    if (value_455 - value_456 >= 3)
                                                                        LOW8(value_455) = *((uint8 *)0x164260LL +
                                                                                            current_rewind_history_data_5 + value_453);
                                                                    if (value_457 >= 3)
                                                                        LOW8(value_455) = *((uint8 *)0x164260LL +
                                                                                            current_rewind_history_data_5 + value_453);
                                                                    if (!*((uint8 *)0x164260LL + current_rewind_history_data_5 + value_453))
                                                                        LOW8(value_455) = 0;
                                                                    *((uint8 *)0x164260LL + current_rewind_history_data_5 + value_453++) =
                                                                        value_455;
                                                                }
                                                                value_458 = 1;
                                                                if (!(uint32)memcmp((uint64 *)(current_rewind_history_data_5 + 1457352),
                                                                                    pointer_35, 0x540u) &&
                                                                    ((AT(uint8, current_rewind_history_data_5, 1458696) ^
                                                                      *(uint8 *)(vector_86.m128_u64[0] + 1560)) &
                                                                     7) == 0) {
                                                                    value_459 = 1;
                                                                    if (AT(uint32, current_rewind_history_data_5, 1458712) ==
                                                                        *(uint32 *)(vector_86.m128_u64[0] + 1576)) {
                                                                        value_459 = 0;
                                                                        value_458 = 0;
                                                                        if (!*(uint8 *)(vector_86.m128_u64[0] + 28)) {
                                                                            value_459 = 0;
                                                                            if (!*(uint8 *)(vector_86.m128_u64[0] + 44)) {
                                                                                value_461 =
                                                                                    AT(uint32, current_rewind_history_data_5, 1458712) !=
                                                                                    *(uint32 *)(vector_86.m128_u64[0] + 1576);
                                                                                value_462 = 0;
                                                                                value_463 =
                                                                                    current_rewind_history_data_5 + vector_84.m128_u64[0];
                                                                                while (1) {
                                                                                    value_458 = 0;
                                                                                    if (AT(uint32, current_rewind_history_data_5,
                                                                                           1458716) !=
                                                                                            *(uint32 *)(vector_86.m128_u64[0] + 1580) ||
                                                                                        value_462 >= 0x10)
                                                                                        break;
                                                                                    value_464 =
                                                                                        *(uint32 *)((char *)0x164220LL + 4 * value_462 +
                                                                                                    current_rewind_history_data_5);
                                                                                    value_465 =
                                                                                        *(uint32 *)(value_463 + 4 * value_462) |
                                                                                        value_464 ^
                                                                                            *(uint32 *)(value_463 + 4 * value_462 + 1432);
                                                                                    *(uint32 *)(value_463 + 4 * value_462) = value_465;
                                                                                    *(uint32 *)((char *)0x164220LL + 4 * value_462++ +
                                                                                                current_rewind_history_data_5) =
                                                                                        value_464 & ~value_465;
                                                                                }
                                                                                value_459 = value_461;
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    value_459 = 1;
                                                                }
                                                                if ((uint32)store_history_snapshot(value_440, 0, 0x168u,
                                                                                                   vector_82.m128_i64[0], value_459)) {
                                                                    value_460 = 45;
                                                                    if (!value_458)
                                                                        value_460 = *(uint8 *)(vector_86.m128_u64[0] + 28);
                                                                    *(uint8 *)(vector_86.m128_u64[0] + 28) = value_460;
                                                                }
                                                                if ((uint8)time_microseconds_11 &&
                                                                    (uint32)get_max_sample_difference(current_rewind_history_data_5 +
                                                                                                          1458792,
                                                                                                      vector_86.m128_u64[0] + 1656) >= 9 &&
                                                                    (uint32)store_history_snapshot(value_440, 0x168u, 0xA68u,
                                                                                                   vector_82.m128_i64[0], 0)) {
                                                                    *(uint8 *)(vector_86.m128_u64[0] + 28) = 45;
                                                                }
                                                            }
                                                        }
                                                        i8 = vector_81.m128_u64[0];
                                                    }
                                                    value_444 = vector_85.m128_i32[0];
                                                    value_441 = rotate_vector_7.m128_u64[0];
                                                    value_442 = vector_87.m128_u64[0];
                                                    value_443 = vector_84.m128_u64[0];
                                                    LOW8(recorded_vehicle_3) = vector_83.m128_i8[0];
                                                } else {
                                                    value_444 = vector_85.m128_i32[0];
                                                    value_441 = rotate_vector_7.m128_u64[0];
                                                    value_442 = vector_87.m128_u64[0];
                                                    value_443 = vector_84.m128_u64[0];
                                                }
                                            }
                                        } else {
                                            LOW8(recorded_vehicle_3) = 0;
                                        }
                                        ++value_440;
                                        value_441 += 10872;
                                        value_442 += 10872;
                                        value_443 += 10872;
                                        value_444 += (uint8)recorded_vehicle_3;
                                    }
                                    vector_85.m128_i32[0] = value_444;
                                    time_microseconds_11 = get_time_microseconds();
                                    value_466 = AT(uint32, rewind_history_data, 1456312);
                                    vector_87.m128_u64[0] = rewind_history_data;
                                    vector_86.m128_u64[0] = value_466 & 7;
                                    if (rewind_int_2cb750) {
                                        entity_pool_2 = get_entity_pool_by_type(4, (uint32 *)&tracked_entity_slot_2);
                                        value_467 = vector_86.m128_u32[0];
                                        vector_80.m128_u64[0] = (uint64)(entity_pool_2 + 4);
                                        rotate_vector_7.m128_u64[0] = (uint64)entity_pool_2;
                                        vector_84.m128_u64[0] = vector_87.m128_u64[0] + 1639664;
                                        vector_83.m128_u64[0] = vector_87.m128_u64[0] + 8LL * vector_86.m128_u32[0] + 1639672;
                                        if (entity_pool_2) {
                                            for (i9 = (uint32)(vector_86.m128_i32[0] << 6) + vector_87.m128_u64[0] + 1508584;; i9 += 512) {
                                                if (value_467 >= 0x400) {
                                                    value_494 = 0;
                                                    goto LABEL_1228;
                                                }
                                                pose_entity = *(uint64 *)i9;
                                                if (!*(uint64 *)i9 || *(uint32 *)(*(uint64 *)(rotate_vector_7.m128_u64[0] + 32) +
                                                                                  4LL * AT(uint32, i9, 8)) != AT(uint32, i9, 12)) {
                                                    *(uint64 *)i9 = 0;
                                                    goto LABEL_1133;
                                                }
                                                value_468 = *(uint64 *)i9;
                                                ++*(uint32 *)vector_84.m128_u64[0];
                                                get_entity_coords_3d(value_468, &vector_71);
                                                pointer_safely_3 = read_pointer_safely(pose_entity + 56);
                                                pointer_safely_4 = pointer_safely_3;
                                                if (pointer_safely_3) {
                                                    value_469 = AT(uint8, pointer_safely_3, 334) != 1;
                                                    if ((AT(uint8, pose_entity, 176) & 0x10) != 0) {
                                                        pointer_safely_5 = read_pointer_safely(pointer_safely_3 + 352) != 0;
                                                        goto LABEL_1136;
                                                    }
                                                } else {
                                                    value_469 = 1;
                                                }
                                                pointer_safely_5 = 0;
                                            LABEL_1136:
                                                if (pointer_safely_4) {
                                                    if (pointer_safely_5 || !value_469 ||
                                                        (rotate_vector = (Vec128)0x3727C5ACu,
                                                         (float)((float)((float)(vector_71.m256_f32[2] - AT(float, i9, 32)) *
                                                                         (float)(vector_71.m256_f32[2] - AT(float, i9, 32))) +
                                                                 (float)((float)((float)(vector_71.m256_f32[0] - AT(float, i9, 24)) *
                                                                                 (float)(vector_71.m256_f32[0] - AT(float, i9, 24))) +
                                                                         (float)((float)(vector_71.m256_f32[1] - AT(float, i9, 28)) *
                                                                                 (float)(vector_71.m256_f32[1] - AT(float, i9, 28))))) >=
                                                             0.0000099999997)) {
                                                        ((int64 (*)())capture_entity_pose)(pose_entity, current_rewind_shared_state_18,
                                                                                           vector_82.m128_u64[0]);
                                                        if (!is_same_pose_source((uint32 *)(i9 + 16), current_rewind_shared_state_18))
                                                            goto LABEL_1143;
                                                        if (value_469) {
                                                            wide_29 = *(uint128 *)&current_rewind_shared_state_18[16];
                                                            rotate_vector = *(Vec128 *)current_rewind_shared_state_18;
                                                            wide_30 = *(uint128 *)&current_rewind_shared_state_18[32];
                                                            AT(uint128, i9, 32) = *(uint128 *)&current_rewind_shared_state_18[16];
                                                            AT(uint128, i9, 48) = wide_30;
                                                            AT(Vec128, i9, 16) = rotate_vector;
                                                            AT(uint128, i9, 32) = wide_29;
                                                            goto LABEL_1133;
                                                        }
                                                        if (!(uint32)is_pose_nearly_equal(i9 + 16, current_rewind_shared_state_18))
                                                        LABEL_1143:
                                                            get_entity_history_record(i9, *(uint64 *)vector_83.m128_u64[0], 0,
                                                                                      vector_82.m128_i64[0]);
                                                    }
                                                }
                                            LABEL_1133:
                                                value_467 += 8LL;
                                            }
                                        }
                                        rotate_vector_7.m128_u64[0] = 0;
                                    } else {
                                        rotate_vector_7.m128_u64[0] = 0;
                                        vector_84.m128_u64[0] = vector_87.m128_u64[0] + 1639664;
                                        vector_83.m128_u64[0] = vector_87.m128_u64[0] + 8 * vector_86.m128_u64[0] + 1639672;
                                    }
                                    value_494 = 1;
                                LABEL_1228:
                                    value_485 = vector_86.m128_i32[0] == 7;
                                    *(uint64 *)vector_83.m128_u64[0] = vector_82.m128_u64[0];
                                    if (value_485) {
                                        rewind_int_2f5fb4 = *(uint32 *)vector_84.m128_u64[0];
                                        *(uint32 *)vector_84.m128_u64[0] = 0;
                                    }
                                    if (!value_494) {
                                        value_520 = vector_87.m128_u64[0];
                                        value_521 = tracked_entity_slot_2;
                                        value_522 = 0;
                                        value_523 = tracked_entity_slot_2;
                                        if (*(uint32 *)(vector_87.m128_u64[0] + 1639656) < (uint32)tracked_entity_slot_2)
                                            value_522 = *(uint32 *)(vector_87.m128_u64[0] + 1639656);
                                        *(uint32 *)(vector_87.m128_u64[0] + 1639656) = value_522;
                                        LOW32(wide_50) = 64;
                                        value_524 = value_522 + (value_523 >> 4) + 1;
                                        vector_86.m128_u64[0] = value_520 + 1508584;
                                        if (value_521 < value_524)
                                            value_524 = value_521;
                                        while (value_522 < value_524) {
                                            typed_pool_entry_6 = get_typed_pool_entry(rotate_vector_7.m128_i64[0], value_522, 4);
                                            if (typed_pool_entry_6) {
                                                typed_pool_entry_7 = typed_pool_entry_6;
                                                if (get_squared_distance_to_entity(typed_pool_entry_6, vector_75.m128_f32,
                                                                                   vector_71.m256_f32) < 4900.0 &&
                                                    (AT(uint8, typed_pool_entry_7, 253) & 0x40) == 0) {
                                                    value_525 = *(uint16 *)((char *)0x1804E8LL + 2 * value_522 + value_520);
                                                    vector_84.m128_i32[0] = *(uint32 *)(*(uint64 *)vector_80.m128_u64[0] + 4LL * value_522);
                                                    pointer_safely_6 = read_pointer_safely(typed_pool_entry_7 + 56);
                                                    if (!pointer_safely_6 || AT(uint8, pointer_safely_6, 334) == 1 ||
                                                        value_525 &&
                                                            (value_526 = (uint64)(uint32)(value_525 - 1) << 6,
                                                             *(uint64 *)(vector_86.m128_u64[0] + value_526) == typed_pool_entry_7) &&
                                                            *(uint32 *)(vector_86.m128_u64[0] + value_526 + 12) == vector_84.m128_i32[0] ||
                                                        (int)wide_50 > 0 &&
                                                            find_or_evict_record_entry(typed_pool_entry_7, vector_84.m128_i32[0],
                                                                                       entity_position)) {
                                                        value_520 = vector_87.m128_u64[0];
                                                    } else {
                                                        get_pose_cache_slot(typed_pool_entry_7, value_522, vector_84.m128_i32[0],
                                                                            rotate_vector_7.m128_i64[0], &vector_75, &wide_50);
                                                        value_520 = vector_87.m128_u64[0];
                                                        value_522 = *(uint32 *)(vector_87.m128_u64[0] + 1639656);
                                                    }
                                                }
                                            }
                                            AT(uint32, value_520, 1639656) = ++value_522;
                                        }
                                    }
                                    current_rewind_shared_state_16 = (int128 *)current_rewind_shared_state_18;
                                    value_505 = 0;
                                    rewind_int_2f5dac = get_time_microseconds() - time_microseconds_11;
                                    rotate_vector_7.m128_u64[0] = 0;
                                    vector_84.m128_u64[0] = rewind_history_data;
                                    vector_87.m128_u64[0] = rewind_history_data + 1498344;
                                    while (1) {
                                        if (value_505 == 128) {
                                            *(uint64 *)((char *)0x1F3150LL + vector_84.m128_u64[0]) = vector_82.m128_u64[0];
                                            rewind_int_2f5fbc = rotate_vector_7.m128_i32[0];
                                            rewind_int_2f5db0 = vector_85.m128_i32[0];
                                            rewind_int_2f5db4 = *(uint32 *)(vector_81.m128_u64[0] + 1456300);
                                            rewind_frame_time_us = get_time_microseconds() - current_spawn_particle_data_20;
                                            if (rewind_frame_time_us <= (uint32)rewind_longest_frame_us ||
                                                (uint32)rewind_frame_time_us >= 0x186A0)
                                                current_rewind_longest_frame_us = &rewind_longest_frame_us;
                                            else
                                                current_rewind_longest_frame_us = &rewind_frame_time_us;
                                            rewind_longest_frame_us = *current_rewind_longest_frame_us;
                                            break;
                                        }
                                        current_rewind_shared_state_17 = current_rewind_shared_state_16;
                                        value_506 = vector_87.m128_u64[0] + 80 * value_505;
                                        if (*(uint64 *)value_506)
                                            pose_entity_2 = resolve_pose_entity((uint32 *)(vector_87.m128_u64[0] + 80 * value_505));
                                        else
                                            pose_entity_2 = 0;
                                        history_state = get_history_state_by_id(AT(uint32, value_506, 16));
                                        if (pose_entity_2) {
                                            history_state_2 = history_state;
                                            pose_entity_3 = pose_entity_2;
                                            current_rewind_shared_state_16 = current_rewind_shared_state_17;
                                            rotate_vector_7.m128_u64[0] = (uint32)(rotate_vector_7.m128_i32[0] + 1);
                                            ((int64 (*)())capture_entity_pose)(pose_entity_3, current_rewind_shared_state_17,
                                                                               vector_82.m128_u64[0]);
                                            if (!history_state_2)
                                                goto LABEL_1262;
                                            if (!(uint32)is_pose_nearly_equal(history_state_2, current_rewind_shared_state_17) ||
                                                !is_same_pose_source((uint32 *)history_state_2, current_rewind_shared_state_17)) {
                                                if (AT(uint16, value_506, 22)) {
                                                    history_state_3 = (float *)get_history_state_by_id(AT(uint32, history_state_2, 28));
                                                    AT(uint16, value_506, 22) = 0;
                                                    rotate_vector.m128_i32[0] = 0;
                                                    rotate_vector.m128_i32[2] = 0;
                                                    value_507 = 0;
                                                    amount_45 = 0.0;
                                                    while (history_state_3 && value_507 < 3) {
                                                        amount_46 = *(float *)(history_state_2 + 4 * value_507 + 8);
                                                        wide_32 = *(uint32 *)&current_rewind_shared_state_18[4 * value_507 + 8];
                                                        amount_47 = amount_46 - history_state_3[value_507++ + 2];
                                                        rotate_vector.m128_f32[0] =
                                                            (float)(amount_47 * amount_47) + rotate_vector.m128_f32[0];
                                                        amount_45 = (float)((float)(*(float *)&wide_32 - amount_46) *
                                                                            (float)(*(float *)&wide_32 - amount_46)) +
                                                                    amount_45;
                                                    }
                                                    wide_33 = 0x4E6E6B28u;
                                                    if (amount_45 > 0.000099999997) {
                                                        value_509 = *(uint64 *)current_rewind_shared_state_18 - *(uint64 *)history_state_2;
                                                        if (value_509 < 0)
                                                            amount_48 = (float)(((uint64)value_509 >> 1) | value_509 & 1) +
                                                                        (float)(((uint64)value_509 >> 1) | value_509 & 1);
                                                        else
                                                            amount_48 = (float)value_509;
                                                        DWORD2(wide_33) = 0;
                                                        *(float *)&wide_33 =
                                                            (float)(sqrtf(rotate_vector.m128_f32[0] / amount_45) + -1.0) * amount_48;
                                                    }
                                                    current_rewind_shared_state_16 = current_rewind_shared_state_17;
                                                    if (history_state_3) {
                                                        value_510 = *(uint64 *)history_state_2 - AT(uint64, value_506, 24);
                                                        if (value_510 < 0) {
                                                            amount_50 = (float)(((uint64)value_510 >> 1) | value_510 & 1);
                                                            amount_49 = amount_50 + amount_50;
                                                        } else {
                                                            amount_49 = (float)value_510;
                                                        }
                                                        current_rewind_shared_state_16 = current_rewind_shared_state_17;
                                                        amount_51 = maxf(*(float *)&wide_33, 0.0);
                                                        rotate_vector.m128_i32[2] = DWORD2(wide_33);
                                                        if (amount_49 > amount_51) {
                                                            value_511 = *(uint64 *)history_state_2 -
                                                                        ((int64)amount_51 | ((int64)amount_51 >> 63) &
                                                                                                (int64)(float)(amount_51 - 9.223372e18));
                                                            AT(uint64, value_506, 24) = value_511;
                                                            *(uint64 *)history_state_3 = value_511 + 1;
                                                        }
                                                    }
                                                }
                                                value_512 = *(uint64 *)((char *)0x1F3150LL + vector_84.m128_u64[0]);
                                                if (*(uint64 *)history_state_2 < value_512) {
                                                    rotate_vector = *(Vec128 *)history_state_2;
                                                    wide_35 = AT(uint128, history_state_2, 32);
                                                    wide_34 = AT(uint128, history_state_2, 16);
                                                    *(uint128 *)vector_71.m256_f32 = *(uint128 *)history_state_2;
                                                    *(uint128 *)&vector_71.m256_f32[4] = wide_34;
                                                    wide_49 = wide_35;
                                                    *(uint64 *)vector_71.m256_f32 = value_512;
                                                    push_history_state(value_506, (int128 *)&vector_71);
                                                }
                                            LABEL_1262:
                                                push_history_state(value_506, current_rewind_shared_state_16);
                                            }
                                        } else {
                                            if (*(uint64 *)value_506)
                                                value_508 = AT(uint16, value_506, 20) != 0;
                                            else
                                                LOW32(value_508) = 0;
                                            rewind_int_2f5fb8 += value_508;
                                            current_rewind_shared_state_16 = current_rewind_shared_state_17;
                                            *(uint64 *)value_506 = 0;
                                        }
                                        ++value_505;
                                    }
                                }
                                rotate_vector_7.m128_u64[0] = rewind_tracking_block;
                                if (!rewind_tracking_block || !camera_frame_data)
                                    goto LABEL_809;
                                vector_85.m128_u64[0] = current_rewind_shared_state_19->m128_u64[1];
                                capture_protected_entities(&vector_71, *(int64 *)vector_79.m256_f32, *(int64 *)&vector_79.m256_f32[2]);
                                value_513 = -1280;
                                value_514 = 0;
                                *(uint32 *)(rotate_vector_7.m128_u64[0] + 2440) = 0;
                                while (value_513) {
                                    if (*(uint32 *)(rotate_vector_7.m128_u64[0] + value_513 + 2005320)) {
                                        value_515 = rotate_vector_7.m128_u64[0] + value_513 + 2005312;
                                        tracked_entity_6 = resolve_tracked_entity(value_515, &vector_71, current_rewind_shared_state_18);
                                        if (AT(uint32, value_515, 8)) {
                                            tracked_entity_slot = (uint128 *)(rotate_vector_7.m128_u64[0] + value_513 + 2005296);
                                            if (*(uint8 *)(rotate_vector_7.m128_u64[0] + value_513 + 2005364)) {
                                                if (!tracked_entity_6 ||
                                                    finish_ped_restore(rotate_vector_7.m128_u64[0] + value_513 + 2005296, tracked_entity_6,
                                                                       value_514 + 1))
                                                    clear_tracked_ped_record(tracked_entity_slot, value_514);
                                            } else {
                                                restore_tracked_ped(rotate_vector_7.m128_u64[0] + value_513 + 2005296, value_514,
                                                                    &vector_71, 0);
                                            }
                                        }
                                    }
                                    value_513 += 80;
                                    ++value_514;
                                }
                                value_516 = *(uint32 *)(rotate_vector_7.m128_u64[0] + 2005320);
                                if (value_516) {
                                    pointer_36 = (uint128 *)(rotate_vector_7.m128_u64[0] + 2005296);
                                    if (*(uint32 *)(*(uint64 *)vector_71.m256_f32 + 156LL) != value_516 ||
                                        finish_ped_restore(rotate_vector_7.m128_u64[0] + 2005296, *(int64 *)vector_71.m256_f32, 0)) {
                                        rotate_vector.m128_i32[2] = 0;
                                        pointer_36[3] = 0u;
                                        pointer_36[4] = 0u;
                                        pointer_36[2] = 0u;
                                        pointer_36[3] = 0u;
                                        *pointer_36 = 0u;
                                        pointer_36[1] = 0u;
                                        release_camera_override_slot(0);
                                    }
                                }
                                if ((*(uint64 *)GAME_EB99614) - *(uint32 *)(rotate_vector_7.m128_u64[0] + 2102272) == 300) {
                                    current_rewind_shared_state_19 = (Vec128 *)get_entity_pool_by_type(3, (uint32 *)&vector_75);
                                    *(double *)rotate_vector.m128_u64 = get_entity_position(*(uint64 *)vector_71.m256_f32 + 64LL);
                                    value_517 = vector_75.m128_i32[0];
                                    value_518 = 0;
                                    value_519 = 0;
                                    *(uint64 *)current_rewind_shared_state_18 = rotate_vector.m128_u64[0];
                                    *(uint32 *)&current_rewind_shared_state_18[8] = rotate_vector.m128_i32[2];
                                    while (value_517 != value_518) {
                                        typed_pool_entry_4 = get_typed_pool_entry(current_rewind_shared_state_19, value_518, 3);
                                        has_ped_task_2 = 0;
                                        if (typed_pool_entry_4) {
                                            typed_pool_entry_5 = typed_pool_entry_4;
                                            if (get_squared_distance_to_entity(typed_pool_entry_4, (float *)current_rewind_shared_state_18,
                                                                               (float *)entity_position) < 2500.0 &&
                                                (uint8)get_entity_population_type(typed_pool_entry_5) <= 2u &&
                                                (uint32)is_ped_recordable(typed_pool_entry_5, &vector_71)) {
                                                has_ped_task_2 = has_ped_task_207(typed_pool_entry_5);
                                            }
                                        }
                                        value_519 += has_ped_task_2;
                                        ++value_518;
                                    }
                                    rewind_int_2f5fc4 = value_519;
                                }
                                ped_component_value = get_ped_component_value_1a491f(*(int64 *)vector_79.m256_f32);
                                if (ped_component_value == *(uint32 *)((char *)0x201404LL + rotate_vector_7.m128_u64[0])) {
                                    value_527 = *(uint32 *)(rotate_vector_7.m128_u64[0] + 2102272);
                                } else {
                                    value_527 = (*(uint64 *)GAME_EB99614) - 600;
                                    *(uint32 *)(rotate_vector_7.m128_u64[0] + 2102272) = (*(uint64 *)GAME_EB99614) - 600;
                                }
                                if ((uint32)((*(uint64 *)GAME_EB99614) - value_527) <= 0x257)
                                    clear_world_effects_for_rewind();
                                if (*(uint32 *)(rotate_vector_7.m128_u64[0] + 2436) &&
                                    vector_85.m128_u64[0] < *(uint64 *)(rotate_vector_7.m128_u64[0] + 2416))
                                    goto LABEL_809;
                                current_camera_frame_data_2 = camera_frame_data;
                                swap_triple_buffer_slot_2 = swap_triple_buffer_slot(&int_2c99d0);
                                *(uint64 *)&wide_51 = 0;
                                vector_76.m128_i32[0] = 0;
                                pointer_37 = (uint32 *)(current_camera_frame_data_2 + 5700LL * swap_triple_buffer_slot_2 + 1063392);
                                vector_86.m128_i32[0] = (*(uint64 *)GAME_EB99614) - *pointer_37;
                                value_528 = *(uint32 *)(rotate_vector_7.m128_u64[0] + 2436);
                                if (value_528)
                                    vector_76.m128_i32[0] = (*(uint32 *)(rotate_vector_7.m128_u64[0] + 2432) + 1) % 302;
                                value_529 = rotate_vector_7.m128_u64[0];
                                value_530 = vector_85.m128_u64[0];
                                value_531 = 0;
                                value_532 = value_528 + (value_528 < 302);
                                value_533 = vector_76.m128_i32[0];
                                *(uint32 *)(rotate_vector_7.m128_u64[0] + 2432) = vector_76.m128_i32[0];
                                AT(uint32, value_529, 2436) = value_532;
                                value_534 = value_529 + 2097336;
                                *(uint64 *)(value_529 + 8 * value_533) = value_530;
                                *(uint32 *)((char *)0x1EC5F8LL + 4 * value_533 + value_529) = (*(uint64 *)GAME_EB99610);
                                *(uint32 *)(value_529 + 4 * value_533 + 2015552) = (*(uint64 *)GAME_D578298);
                                value_535 = (value_530 - AT(uint64, value_529, 2416)) % 0xC350;
                                vector_81.m128_u64[0] = (uint64)(pointer_37 + 1);
                                pointer_47 = (Vec128 *)(value_529 + 2097336);
                                AT(uint64, value_529, 2416) = value_530 - value_535 + 50000;
                                value_536 = value_529 + 928 * value_533 + 2448;
                                current_spawn_particle_data_20 = 928 * value_533;
                                current_rewind_shared_state_19 = (Vec128 *)((char *)0x1E8FD0LL + value_529);
                                vector_83.m128_u64[0] = value_536;
                                vector_82.m128_u64[0] = value_529 + 5696 * value_533 + 282704;
                                time_microseconds_11 = value_529 + 2099128;
                                while (value_531 != 28) {
                                    value_537 = 32 * value_531;
                                    value_538 = value_536 + value_537;
                                    wide_37 = *(int128 *)((char *)&current_rewind_shared_state_19[1] + 40 * value_531);
                                    wide_36 = *(int128 *)((char *)current_rewind_shared_state_19 + 40 * value_531);
                                    vector_87.m128_u64[0] = 40 * value_531;
                                    AT(uint128, value_536, value_537) = wide_36;
                                    *(uint128 *)(value_536 + 32 * value_531 + 16) = wide_37;
                                    if (*(uint32 *)(value_536 + 32 * value_531 + 8)) {
                                        value_539 = value_536 + value_537;
                                        tracked_entity_7 = resolve_tracked_entity(value_536 + value_537, &vector_71, &vector_75);
                                        if (tracked_entity_7) {
                                            tracked_entity_8 = tracked_entity_7;
                                            is_ped_in_distant_fragment =
                                                (uint32)is_ped_in_distant_fragment_state(tracked_entity_7) == value_531 >= 0x10;
                                        } else {
                                            tracked_entity_8 = 0;
                                            is_ped_in_distant_fragment = 0;
                                        }
                                        value_538 = value_539;
                                    } else {
                                        tracked_entity_8 = 0;
                                        is_ped_in_distant_fragment = 0;
                                    }
                                    if (value_531 > 0xF) {
                                        if (!is_ped_in_distant_fragment)
                                            goto LABEL_1340;
                                    } else {
                                        pointer_38 = (uint16 *)(vector_82.m128_u64[0] + 356 * value_531);
                                        if (vector_86.m128_i32[0] >= 3u || !is_ped_in_distant_fragment ||
                                            *(uint32 *)(vector_81.m128_u64[0] + 356 * value_531) != AT(uint32, value_538, 8)) {
                                            pointer_38[2] = 0;
                                        LABEL_1340:
                                            AT(uint32, value_538, 8) = 0;
                                            goto LABEL_1365;
                                        }
                                        pointer_39 = (uint16 *)(vector_81.m128_u64[0] + 356 * value_531);
                                        value_540 = pointer_39[2];
                                        pointer_38[2] = 0;
                                        if (!value_540)
                                            goto LABEL_1340;
                                        copy_memory(pointer_38, pointer_39, 0x164u);
                                        *(uint64 *)&wide_51 = (uint32)(wide_51 + 1);
                                    }
                                    vector_84.m128_u64[0] = value_538;
                                    fill_ped_record_info(value_538, tracked_entity_8, &vector_75, &vector_78);
                                    if (value_531 <= 0xF) {
                                        memset(current_rewind_shared_state_18, 0, 112);
                                        ped_component_2 = get_ped_component(GAME_CODE_417710, tracked_entity_8);
                                        if (ped_component_2) {
                                            vector_80.m128_u64[0] = 0;
                                            pointer_safely_7 = ped_component_2 + 24;
                                            rotate_vector_6.m128_i32[0] = 16;
                                            goto LABEL_1342;
                                        }
                                        vector_80.m128_u64[0] = 0;
                                        rotate_vector_6.m128_i32[0] = 16;
                                        for (i10 = 0;; i10 = read_pointer_safely(pointer_safely_7)) {
                                            value_541 = i10;
                                            if (!(uint32)is_valid_pointer(i10))
                                                break;
                                            value_484 = rotate_vector_6.m128_i32[0]-- != 0;
                                            if (!value_484 || vector_80.m128_i32[0] >= 4)
                                                break;
                                            ped_component_3 = get_ped_component(GAME_CODE_417710, value_541);
                                            if (!ped_component_3)
                                                break;
                                            ped_component_4 = ped_component_3;
                                            if (AT(uint8, value_541, 48) == 4 && !get_ped_component(GAME_CODE_7975A0, value_541)) {
                                                value_542 = AT(uint16, ped_component_4, 328);
                                                value_543 = (AT(uint32, ped_component_4, 336) >> 4) & 0x67;
                                                pointer_40 = &current_rewind_shared_state_18[28 * vector_80.m128_i32[0] + 16];
                                                *((uint32 *)pointer_40 - 4) = AT(uint32, value_541, 156);
                                                *((uint16 *)pointer_40 + 4) = value_542;
                                                pointer_40[10] = value_543;
                                                pointer_40[11] = 0;
                                                *(uint64 *)pointer_40 = 0;
                                                *(uint64 *)(pointer_40 - 12) = AT(uint64, ped_component_4, 80);
                                                *((uint32 *)pointer_40 - 1) = AT(uint32, ped_component_4, 88);
                                                pack_quaternion_int16(ped_component_4 + 96, pointer_40);
                                                vector_80.m128_u64[0] = (uint32)(vector_80.m128_i32[0] + 1);
                                            }
                                            pointer_safely_7 = ped_component_4 + 32;
                                        LABEL_1342:;
                                        }
                                        m128_f32 = (uint128 *)pointer_47[7 * value_531].m128_f32;
                                        for (i11 = 0; i11 != 112 && *(uint32 *)(rotate_vector_7.m128_u64[0] + 4 * value_531 + 2102200) ==
                                                                        AT(uint32, tracked_entity_8, 156);
                                             i11 += 28) {
                                            value_544 = AT(uint32, value_534, i11);
                                            if (value_544) {
                                                entity_9 = get_entity_by_script_index(value_544);
                                                if (entity_9) {
                                                    if (!get_ped_motion_object(entity_9)) {
                                                        value_545 = *(uint32 *)((char *)0x2013F8LL + rotate_vector_7.m128_u64[0]);
                                                        *(uint32 *)((char *)0x2013F8LL + rotate_vector_7.m128_u64[0]) = value_545 + 1;
                                                        value_546 = 48LL * (value_545 & 0x3F);
                                                        time_microseconds_10 = time_microseconds_11;
                                                        wide_38 = AT(uint128, value_534, i11);
                                                        value_547 = AT(uint32, tracked_entity_8, 156);
                                                        *(uint128 *)&entity_position[12] = *(uint128 *)(value_534 + i11 + 12);
                                                        *(uint128 *)entity_position = wide_38;
                                                        AT(uint64, time_microseconds_11, value_546) = vector_85.m128_u64[0];
                                                        *(uint32 *)(time_microseconds_10 + value_546 + 8) = value_547;
                                                        *(uint128 *)(time_microseconds_10 + value_546 + 12) = *(uint128 *)entity_position;
                                                        *(uint128 *)(time_microseconds_10 + value_546 + 24) =
                                                            *(uint128 *)&entity_position[12];
                                                        *(uint8 *)(time_microseconds_10 + value_546 + 40) = 0;
                                                        *(uint32 *)(time_microseconds_10 + value_546 + 41) = 0;
                                                        *(uint32 *)(time_microseconds_10 + value_546 + 44) = 0;
                                                        ++rewind_int_2f5fc8;
                                                    }
                                                }
                                            }
                                        }
                                        wide_40 = *(uint128 *)&current_rewind_shared_state_18[16];
                                        wide_39 = *(uint128 *)current_rewind_shared_state_18;
                                        wide_42 = *(uint128 *)&current_rewind_shared_state_18[48];
                                        wide_41 = *(uint128 *)&current_rewind_shared_state_18[32];
                                        wide_44 = *(uint128 *)&current_rewind_shared_state_18[80];
                                        wide_43 = *(uint128 *)&current_rewind_shared_state_18[64];
                                        wide_45 = *(uint128 *)&current_rewind_shared_state_18[96];
                                        value_548 = rotate_vector_7.m128_u64[0];
                                        m128_f32[5] = *(uint128 *)&current_rewind_shared_state_18[80];
                                        m128_f32[6] = wide_45;
                                        m128_f32[4] = wide_43;
                                        m128_f32[5] = wide_44;
                                        m128_f32[2] = wide_41;
                                        m128_f32[3] = wide_42;
                                        *m128_f32 = wide_39;
                                        m128_f32[1] = wide_40;
                                        value_536 = vector_83.m128_u64[0];
                                        *(uint32 *)(value_548 + 4 * value_531 + 2102200) = AT(uint32, tracked_entity_8, 156);
                                    }
                                    text_5 = (char *)current_rewind_shared_state_19 + vector_87.m128_u64[0];
                                    if (is_tracked_entity_persistent(vector_84.m128_i64[0])) {
                                        value_549 = *((uint64 *)text_5 + 4);
                                        if (!value_549)
                                            value_549 = vector_85.m128_u64[0];
                                    } else {
                                        value_549 = 0;
                                    }
                                    *((uint64 *)text_5 + 4) = value_549;
                                LABEL_1365:
                                    ++value_531;
                                    value_534 += 112LL;
                                }
                                value_550 = *(uint64 *)vector_79.m256_f32;
                                value_551 = rotate_vector_7.m128_u64[0];
                                value_552 = rotate_vector_7.m128_u64[0] + current_spawn_particle_data_20 + 3344;
                                entity_model_hash_3 = get_entity_model_hash(*(int64 *)vector_79.m256_f32);
                                vector_69 = (Vec128)AT(uint32, value_550, 156);
                                *(uint64 *)value_552 = entity_model_hash_3;
                                value_553 = 0;
                                AT(Vec128, value_552, 8) = vector_69;
                                AT(uint64, value_552, 24) = 0;
                                fill_ped_record_info(value_552, *(int64 *)vector_79.m256_f32, &vector_78, 0);
                                rewind_int_2f5b38 = wide_51;
                                *(double *)vector_69.m128_u64 = get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
                                vector_80 = vector_69;
                                ((void (*)())record_ped_states)(value_551, vector_85.m128_u64[0], &vector_71);
                                value_554 = value_551;
                                *(uint64 *)&wide_51 = value_551 + 2021048;
                                pointer_47 = (Vec128 *)((char *)0x1ED2B8LL + value_551);
                                rotate_vector_6.m128_u64[0] = 928LL * (vector_76.m128_i32[0] + (vector_76.m128_i32[0] > 0 ? -1 : 0x12D));
                            LABEL_1367:
                                value_555 = value_554;
                                if (value_553 == 512) {
                                    value_574 = vector_85.m128_u64[0];
                                    ((uint128 * (*)()) select_peds_to_record)(value_554, &vector_71, vector_85.m128_u64[0], 0, 16, 0,
                                                                              *(double *)vector_80.m128_u64, pointer_44);
                                    ((uint128 * (*)()) select_peds_to_record)(value_555, &vector_71, value_574, 16, 12, 1,
                                                                              *(double *)vector_80.m128_u64, value_575);
                                    write_rewind_marker_values(value_555, 1);
                                    goto LABEL_809;
                                }
                                vector_86.m128_u64[0] = value_553;
                                game_global_pointer_3 = (int64 *)read_game_global_pointer(GAME_C7C2278);
                                game_global_pointer_4 = (uint32 *)game_global_pointer_3;
                                if (game_global_pointer_3) {
                                    value_556 = *game_global_pointer_3;
                                    value_557 = game_global_pointer_3[4];
                                } else {
                                    value_556 = 0;
                                    value_557 = 0;
                                }
                                if ((uint32)is_valid_pointer(value_556) && (uint32)is_valid_pointer(value_557) &&
                                    vector_86.m128_u64[0] < game_global_pointer_4[3]) {
                                    value_558 = vector_86.m128_u64[0];
                                    if ((game_global_pointer_4[10] & ~*(uint32 *)(value_557 + 4 * vector_86.m128_u64[0])) == 0) {
                                        value_559 = *(uint64 *)(value_556 + vector_86.m128_u64[0] * game_global_pointer_4[2] + 8) &
                                                    0xFFFFFFFFFFFFFFF0LL;
                                        if ((uint32)is_valid_pointer(value_559) && AT(uint8, value_559, 48) == 4) {
                                            value_560 = AT(uint32, value_559, 156);
                                        } else {
                                            value_559 = 0;
                                            value_560 = 0;
                                        }
                                        value_554 = rotate_vector_7.m128_u64[0];
                                        value_558 = vector_86.m128_u64[0];
                                        goto LABEL_1380;
                                    }
                                } else {
                                    value_558 = vector_86.m128_u64[0];
                                }
                                value_559 = 0;
                                value_560 = 0;
                                value_554 = value_555;
                            LABEL_1380:
                                if (value_560 == *(uint32 *)(value_554 + 4 * value_558 + 2017968))
                                    goto LABEL_1421;
                                *(uint32 *)(value_554 + 4 * value_558 + 2017968) = value_560;
                                if (!value_560)
                                    goto LABEL_1421;
                                value_561 = value_554;
                                vector_81.m128_i32[0] = value_560;
                                *(double *)vector_69.m128_u64 = get_entity_position(value_559 + 64);
                                vector_82 = vector_69;
                                vector_69 = v_subps(vector_69, vector_80);
                                *(double *)vector_69.m128_u64 =
                                    dot_product_4d(AS(vec_f4, *(double *)vector_69.m128_u64), AS(vec_f4, *(double *)vector_69.m128_u64));
                                LOW32(time_microseconds_11) = vector_69.m128_i32[0];
                                ped_component_5 = get_ped_component(GAME_CODE_7975A0, value_559);
                                if (ped_component_5)
                                    pointer_safely_8 = read_pointer_safely(ped_component_5 + 7944);
                                else
                                    pointer_safely_8 = 0;
                                if ((uint32)is_valid_pointer(pointer_safely_8))
                                    pointer_safely_9 = read_pointer_safely(pointer_safely_8 + 40);
                                else
                                    pointer_safely_9 = 0;
                                is_valid_2 = is_valid_pointer(pointer_safely_9);
                                LOW32(value_562) = 0;
                                value_563 = 0;
                                if (is_valid_2)
                                    value_563 = AT(uint32, pointer_safely_9, 28);
                                value_564 = rotate_vector_6.m128_u64[0];
                                current_spawn_particle_data_19 = (Vec128 *)current_spawn_particle_data_20;
                                value_565 = 2093672;
                                value_566 = 2093656;
                                value_567 = 0;
                                value_554 = value_561;
                                vector_84.m128_i32[0] = value_563;
                                while (1) {
                                    if (value_567 > 0x5B || value_562) {
                                        value_558 = vector_86.m128_u64[0];
                                        value_571 = vector_81.m128_i32[0];
                                        if (value_562) {
                                            value_572 = vector_85.m128_u64[0];
                                            pointer_43 = pointer_47;
                                            value_573 = (AT(uint32, value_554, 2020016))++ & 0x3F;
                                            pointer_43[value_573].m128_u64[0] = value_572;
                                            pointer_43[value_573].m128_i32[2] = value_571;
                                            pointer_43[value_573].m128_i32[3] = 0;
                                            ++rewind_int_2f5fd0;
                                        }
                                    LABEL_1421:
                                        value_553 = value_558 + 1;
                                        goto LABEL_1367;
                                    }
                                    value_568 = value_567 >= 0x1C && value_566 + value_554 != 0;
                                    if (value_568) {
                                        LOW32(value_562) = 0;
                                        if (vector_85.m128_u64[0] - AT(uint64, value_566, value_554) > 0x4C4B3F)
                                            goto LABEL_1418;
                                        pointer_41 = (int *)(value_554 + value_565);
                                    } else {
                                        LOW32(value_562) = 0;
                                        if (!value_563)
                                            goto LABEL_1418;
                                        current_rewind_shared_state_19 = current_spawn_particle_data_19;
                                        vector_87.m128_u64[0] = value_566;
                                        value_570 = value_554;
                                        if (!is_same_record_key((int64)&current_spawn_particle_data_19[153] + value_554,
                                                                value_554 + value_564 + 2448)) {
                                            value_563 = vector_84.m128_i32[0];
                                            value_554 = value_570;
                                        LABEL_1411:
                                            value_566 = vector_87.m128_u64[0];
                                        LABEL_1416:
                                            current_spawn_particle_data_19 = current_rewind_shared_state_19;
                                            goto LABEL_1417;
                                        }
                                        value_563 = vector_84.m128_i32[0];
                                        value_554 = value_570;
                                        if (*(uint32 *)(value_570 + value_564 + 2468) != vector_84.m128_i32[0])
                                            goto LABEL_1411;
                                        current_spawn_particle_data_19 = current_rewind_shared_state_19;
                                        value_566 = vector_87.m128_u64[0];
                                        LOW32(value_562) = 0;
                                        if (*(int32 *)((char *)&current_rewind_shared_state_19[154].m128_i32[1] + value_554) ==
                                            vector_84.m128_i32[0])
                                            goto LABEL_1418;
                                        pointer_41 = (int *)(vector_83.m128_u64[0] + 32 * value_567 + 8);
                                    }
                                    value_569 = *pointer_41;
                                    LOW32(value_562) = 0;
                                    if (!*pointer_41) {
                                        value_554 = rotate_vector_7.m128_u64[0];
                                        goto LABEL_1418;
                                    }
                                    current_rewind_shared_state_19 = current_spawn_particle_data_19;
                                    vector_87.m128_u64[0] = value_565;
                                    ped_6 = get_ped_by_pool_index(value_569 & 0x1FFFF);
                                    if (!ped_6) {
                                        value_554 = rotate_vector_7.m128_u64[0];
                                        value_563 = vector_84.m128_i32[0];
                                        goto LABEL_1415;
                                    }
                                    value_563 = vector_84.m128_i32[0];
                                    value_565 = vector_87.m128_u64[0];
                                    current_spawn_particle_data_19 = current_rewind_shared_state_19;
                                    if (AT(uint32, ped_6, 156) != value_569) {
                                        value_554 = rotate_vector_7.m128_u64[0];
                                    LABEL_1417:
                                        LOW32(value_562) = 0;
                                        goto LABEL_1418;
                                    }
                                    if (vector_84.m128_i32[0] != 0 && value_568) {
                                        pointer_42 = (uint32 *)(wide_51 + 72LL * (value_569 & 0x3FF));
                                        if (*pointer_42 != value_569 || pointer_42[2] != vector_84.m128_i32[0]) {
                                            value_554 = rotate_vector_7.m128_u64[0];
                                        LABEL_1415:
                                            value_565 = vector_87.m128_u64[0];
                                            goto LABEL_1416;
                                        }
                                    }
                                    *(double *)vector_69.m128_u64 = get_entity_position(ped_6 + 64);
                                    vector_69 = v_subps(vector_82, vector_69);
                                    *(double *)vector_69.m128_u64 = dot_product_4d(AS(vec_f4, *(double *)vector_69.m128_u64),
                                                                                   AS(vec_f4, *(double *)vector_69.m128_u64));
                                    value_563 = vector_84.m128_i32[0];
                                    value_554 = rotate_vector_7.m128_u64[0];
                                    value_565 = vector_87.m128_u64[0];
                                    current_spawn_particle_data_19 = current_rewind_shared_state_19;
                                    LOW32(value_562) = 0;
                                    if (vector_69.m128_f32[0] < 9.0)
                                        value_562 = *(float *)&time_microseconds_11 > vector_69.m128_f32[0];
                                LABEL_1418:
                                    ++value_567;
                                    value_565 += 40;
                                    value_566 += 40;
                                    current_spawn_particle_data_19 += 2;
                                    value_564 += 32LL;
                                }
                            }
                        }
                    }
                    value_413 = 0;
                    goto LABEL_1021;
                }
            }
            goto LABEL_28;
        }
        current_rewind_shared_state_6 = (uint64 *)current_rewind_shared_state_19;
        current_rewind_shared_state_19[1].m128_u64[1] = 0;
        if (!value_17)
            goto LABEL_155;
        value_28 = *((int *)current_rewind_shared_state_6 + 617);
        value_29 = (value_21 - (int)value_28 + 302) % 302;
        value_30 = value_15 - value_29;
        *(uint64 *)&wide_51 = current_rewind_shared_state_6 + 312;
        *((uint32 *)current_rewind_shared_state_6 + 615) = value_30;
        *((uint32 *)current_rewind_shared_state_6 + 614) = value_28;
        current_rewind_shared_state_6[1] = current_rewind_shared_state_6[4];
        current_rewind_shared_state_6[2] = current_rewind_shared_state_6[value_28 + 5] + 50000;
        *((uint32 *)current_rewind_shared_state_6 + 616) = 0;
        *(uint64 *)&amount_7 = *((uint32 *)current_rewind_shared_state_6 + 619);
        pointer_3 = (Vec128 *)&current_rewind_shared_state_6[10 * value_28 + 312];
        value_31 = *((int *)current_rewind_shared_state_6 + 618);
        value_32 = (int64)&current_rewind_shared_state_6[10 * value_31 + 312];
        if (*(float *)&amount_7 < 0.5)
            value_32 = (int64)&current_rewind_shared_state_6[10 * value_28 + 312];
        vector_4 = AT(Vec128, value_32, 16);
        value_33 = AT(uint8, value_32, 52);
        rotate_vector_7 = *(Vec128 *)value_32;
        vector_87 = vector_4;
        if (value_33 == 2) {
            value_34 = -1;
            value_35 = 1;
            if ((Vec128 *)value_32 == pointer_3)
                value_31 = (uint32)value_28;
            vector_85.m128_u64[0] = value_31;
            *(uint64 *)current_rewind_shared_state_18 = current_rewind_shared_state_19;
            *(uint64 *)&current_rewind_shared_state_18[8] = (uint32)value_31;
            value_36 = 101;
            value_37 = vector_84.m128_u64[0];
            if (value_30 < 101)
                value_36 = value_30;
            if (value_29 < 100)
                value_37 = (uint32)value_29;
            vector_84.m128_u64[0] = value_37;
            while (1) {
                if (value_35 >= value_36 && value_35 > vector_84.m128_i32[0]) {
                    value_33 = 2;
                    goto LABEL_549;
                }
                if (value_35 < value_36 && (uint32)get_history_frame_byte(current_rewind_shared_state_18, value_34) != 2)
                    break;
                if (value_35 <= vector_84.m128_i32[0] && (uint32)get_history_frame_byte(current_rewind_shared_state_18, value_35) != 2) {
                    value_34 = value_35;
                    break;
                }
                ++value_35;
                --value_34;
            }
            value_197 = 80LL * ((value_34 + vector_85.m128_i32[0] + 302) % 302);
            value_33 = *(uint8 *)(wide_51 + value_197 + 52);
            value_32 = wide_51 + value_197;
            rotate_vector_7 = AT(Vec128, wide_51, value_197);
            vector_11 = *(Vec128 *)(wide_51 + value_197 + 16);
        } else {
            if (BYTE4(current_rewind_shared_state_6[10 * value_28 + 318]) != BYTE4(current_rewind_shared_state_6[10 * value_31 + 318])) {
            LABEL_549:
                for (i12 = 0; i12 != 3; ++i12) {
                    value_198 = 0;
                    if (!value_33)
                        value_198 = *(uint32 *)(value_32 + 4 * i12 + 32);
                    *(uint32 *)&current_rewind_shared_state_18[4 * i12] = value_198;
                }
                vector_71.m256_f32[2] = AT(float, value_32, 52);
                *(uint64 *)vector_71.m256_f32 = AT(uint64, value_32, 44);
                if (LOW8(vector_71.m256_f32[2]) == 2) {
                    *(uint64 *)vector_71.m256_f32 = 0;
                    vector_71.m256_f32[2] = 0.0;
                }
                rotate_vector_3 = rotate_vector_7;
                current_rewind_shared_state_14 = (uint64 *)current_rewind_shared_state_19;
                apply_rewind_history_entry(current_rewind_shared_state_19, &vector_77, &vector_71, current_rewind_shared_state_18,
                                           AS(vec_f4, *(double *)rotate_vector_7.m128_u64), AS(vec_f4, *(double *)vector_87.m128_u64));
                *(int *)((char *)((int *)0x2D000CLL) + rewind_effect_job_data) = 0;
                advance_aligned_offset(1);
                rotate_vector_7.m128_u64[0] = current_rewind_shared_state_14[1];
                if (rewind_history_data) {
                    get_entity_coords_3d(*(int64 *)vector_79.m256_f32, current_rewind_shared_state_18);
                    value_199 = rotate_vector_7.m128_u64[0];
                    unwind_history_to_time(rotate_vector_7.m128_u64[0]);
                    track_sound_slots_for_rewind(value_199, 1);
                    for (i13 = 0; i13 != 347904; i13 += 10872) {
                        current_rewind_history_data = rewind_history_data;
                        if (*(uint8 *)(rewind_history_data + i13 + 42)) {
                            recorded_vehicle_2 = resolve_recorded_vehicle(rewind_history_data + i13);
                            if (recorded_vehicle_2)
                                retry_vehicle_damage_restore(current_rewind_history_data + i13, recorded_vehicle_2);
                        }
                        value_200 = *(uint32 *)(current_rewind_history_data + i13 + 32);
                        if ((uint8)value_200 >= 0x2Du)
                            LOW8(value_200) = 45;
                        *(uint8 *)(current_rewind_history_data + i13 + 32) = value_200;
                    }
                    value_201 = rotate_vector_7.m128_u64[0];
                    value_202 = 0;
                    update_vehicle_damage_rewind(rotate_vector_7.m128_i64[0], 0, 0);
                    ((char (*)())replay_vehicle_records)(value_201, 1, current_rewind_shared_state_18);
                    current_rewind_history_data_2 = rewind_history_data;
                    *(uint64 *)((char *)0x1F3150LL + rewind_history_data) = value_201;
                    while (value_202 != 8) {
                        value_203 = *(uint64 *)(current_rewind_history_data_2 + 8 * value_202 + 1639672);
                        if (value_203 >= value_201)
                            value_203 = value_201;
                        *(uint64 *)(current_rewind_history_data_2 + 8 * value_202++ + 1639672) = value_203;
                    }
                    rotate_vector_7.m128_u64[0] = current_rewind_shared_state_19->m128_u64[1];
                }
                current_rewind_tracking_block = rewind_tracking_block;
                if (rewind_tracking_block) {
                    if (camera_frame_data) {
                        vector_85.m128_i32[0] = find_history_frame_at_time(rewind_tracking_block, rotate_vector_7.m128_u64[0]);
                        if (vector_85.m128_i32[0] >= 0) {
                            capture_protected_entities(current_rewind_shared_state_18, *(int64 *)vector_79.m256_f32,
                                                       *(int64 *)&vector_79.m256_f32[2]);
                            AT(uint64, current_rewind_tracking_block, 2424) = rotate_vector_7.m128_u64[0];
                            vector_81.m128_u64[0] = vector_85.m128_u32[0];
                            vector_83.m128_i32[0] =
                                *(uint32 *)((char *)0x1EC5F8LL + 4 * vector_85.m128_u32[0] + current_rewind_tracking_block);
                            entity_pool = get_entity_pool_by_type(3, (uint32 *)&tracked_entity_slot_2);
                            value_204 = *(uint64 *)current_rewind_shared_state_18;
                            vector_84.m128_u64[0] = (uint64)entity_pool;
                            ped_component = get_ped_component(GAME_CODE_478880, *(uint64 *)current_rewind_shared_state_18);
                            *(uint64 *)entity_position = get_entity_position(value_204 + 64);
                            *(uint32 *)&entity_position[8] = rotate_vector_3.m128_i32[2];
                            if (ped_component) {
                                pointer_safely = read_pointer_safely(ped_component + 4184);
                                if (pointer_safely) {
                                    pointer_safely_2 = pointer_safely;
                                    if ((uint32)is_valid_pointer(pointer_safely))
                                        clear_entries_newer_than(pointer_safely_2 + 16, 71, 1, vector_83.m128_u32[0]);
                                }
                            }
                            trim_ped_damage_history(value_204, vector_83.m128_u32[0]);
                            value_205 = 1024;
                            vector_87.m128_u64[0] = current_rewind_tracking_block + 2021112;
                            if ((uint32)tracked_entity_slot_2 < 0x400)
                                value_205 = (uint32)tracked_entity_slot_2;
                            for (i14 = 0;; ++i14) {
                                if (value_205 == i14) {
                                    restore_rewind_special_states(current_rewind_tracking_block, 1u);
                                    value_207 = rotate_vector_7.m128_u64[0];
                                    value_208 = current_rewind_tracking_block + 2960;
                                    for (i15 = -12; i15; ++i15) {
                                        pointer_44 = (Vec128 *)&value_588;
                                        if ((uint32)find_history_blend_frames(current_rewind_tracking_block, value_207, (int)i15 + 28,
                                                                              vector_85.m128_u32[0], (uint32 *)&value_578, &amount_54)) {
                                            value_209 = 928LL * (int)value_578;
                                            if (*(uint8 *)(value_208 + value_209 + 27) >= 5u) {
                                                tracked_entity_4 = resolve_tracked_entity(value_208 + value_209,
                                                                                          current_rewind_shared_state_18, &vector_71);
                                                if (tracked_entity_4) {
                                                    tracked_entity_5 = tracked_entity_4;
                                                    if ((uint8)get_entity_population_type(tracked_entity_4) <= 2u) {
                                                        reset_ped_tasks(tracked_entity_5, &vector_71, 0);
                                                        ++rewind_int_2f5b3c;
                                                    }
                                                }
                                            }
                                        }
                                        value_207 = rotate_vector_7.m128_u64[0];
                                        value_208 += 32;
                                    }
                                    value_210 = 2094792;
                                LABEL_609:
                                    if (value_210 == 2097352) {
                                        value_213 = rotate_vector_7.m128_u64[0];
                                        for (i16 = 2099136; i16 != 2102208; i16 += 48) {
                                            value_214 = 0;
                                            if (*(uint64 *)(current_rewind_tracking_block + i16 - 8) <= value_213)
                                                value_214 = AT(uint32, current_rewind_tracking_block, i16);
                                            AT(uint32, current_rewind_tracking_block, i16) = value_214;
                                        }
                                        value_215 = vector_85.m128_i32[0];
                                        value_216 = vector_81.m128_u64[0];
                                        AT(uint32, current_rewind_tracking_block, 2436) -=
                                            (AT(uint32, current_rewind_tracking_block, 2432) - vector_85.m128_i32[0] + 302) % 302;
                                        AT(uint32, current_rewind_tracking_block, 2432) = value_215;
                                        AT(uint64, current_rewind_tracking_block, 2416) =
                                            *(uint64 *)(current_rewind_tracking_block + 8 * value_216) + 50000LL;
                                        AT(uint32, current_rewind_tracking_block, 2440) = 0;
                                        *(double *)rotate_vector_3.m128_u64 = get_entity_position(*(uint64 *)vector_79.m256_f32 + 64LL);
                                        remove_effects_after_time(current_rewind_tracking_block, value_213, value_215, 64,
                                                                  AS(vec_f4, *(double *)rotate_vector_3.m128_u64));
                                        clear_world_effects_for_rewind();
                                        AT(uint32, current_rewind_tracking_block, 2102272) = (*(uint64 *)GAME_EB99614);
                                        *(uint32 *)((char *)0x201404LL + current_rewind_tracking_block) =
                                            get_ped_component_value_1a491f(*(int64 *)vector_79.m256_f32);
                                        write_rewind_marker_values(current_rewind_tracking_block, 1);
                                        rotate_vector_7.m128_u64[0] = current_rewind_shared_state_19->m128_u64[1];
                                        break;
                                    }
                                    ped_4 = get_ped_by_pool_index(AT(uint32, current_rewind_tracking_block, value_210) & 0x1FFFF);
                                    value_211 = *(uint64 *)(current_rewind_tracking_block + value_210 - 16);
                                    value_212 = rotate_vector_7.m128_u64[0];
                                    if (value_211 > rotate_vector_7.m128_u64[0] && ped_4 != 0 &&
                                        AT(uint32, ped_4, 156) == AT(uint32, current_rewind_tracking_block, value_210)) {
                                        if ((uint8)get_entity_population_type(ped_4) > 2u) {
                                            *(uint64 *)(current_rewind_tracking_block + value_210 - 16) = rotate_vector_7.m128_u64[0];
                                        LABEL_617:
                                            value_210 += 40;
                                            goto LABEL_609;
                                        }
                                        value_211 = *(uint64 *)(current_rewind_tracking_block + value_210 - 16);
                                        value_212 = rotate_vector_7.m128_u64[0];
                                    }
                                    if (value_211 > value_212)
                                        AT(uint32, current_rewind_tracking_block, value_210) = 0;
                                    goto LABEL_617;
                                }
                                typed_pool_entry = get_typed_pool_entry(vector_84.m128_i64[0], i14, 3);
                                LOW32(text) = 0;
                                if (typed_pool_entry) {
                                    typed_pool_entry_2 = typed_pool_entry;
                                    if (get_squared_distance_to_entity(typed_pool_entry, (float *)entity_position, vector_75.m128_f32) <
                                            2500.0 &&
                                        (uint8)get_entity_population_type(typed_pool_entry_2) <= 2u &&
                                        (uint32)is_ped_recordable(typed_pool_entry_2, current_rewind_shared_state_18)) {
                                        trim_ped_damage_history(typed_pool_entry_2, vector_83.m128_u32[0]);
                                        value_206 = AT(uint32, typed_pool_entry_2, 156);
                                        vector_82.m128_i8[0] = 1;
                                        vector_86.m128_i32[0] = value_206;
                                        if (*(uint32 *)(vector_87.m128_u64[0] - 64) == value_206 && *(uint64 *)vector_87.m128_u64[0])
                                            vector_82.m128_i8[0] =
                                                *(uint64 *)vector_87.m128_u64[0] > AT(uint64, current_rewind_tracking_block, 2424);
                                        if (!is_entity_still_tracked(vector_86.m128_i32[0]) &&
                                            !get_model_fragment_data(typed_pool_entry_2) &&
                                            (uint32)get_entity_handle_limited(typed_pool_entry_2, &vector_71, (int *)&text)) {
                                            if (find_ped_snapshot_entry(vector_86.m128_i32[0])) {
                                                if (vector_82.m128_i8[0] &&
                                                    !(uint32)get_ped_vehicle_seat(typed_pool_entry_2, (int *)&wide_50, &value_584))
                                                    goto LABEL_599;
                                            } else if (vector_82.m128_i8[0] && (uint32)has_ped_task_207(typed_pool_entry_2)) {
                                            LABEL_599:
                                                call_native_int(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, (int128 *)&vector_71, 4, 0, 1, 0);
                                                reset_entity_motion(&vector_71, &vector_78);
                                                restore_ped_pose((int128 *)&vector_71, vector_86.m128_u32[0]);
                                                ++rewind_int_2f602c;
                                            }
                                        }
                                    }
                                }
                                vector_87.m128_u64[0] += 72LL;
                            }
                        }
                    }
                }
                current_spawn_particle_data_3 = (Vec128 *)spawn_particle_data;
                if (spawn_particle_data && AT(uint32, spawn_particle_data, 196624)) {
                    value_217 = AT(uint32, spawn_particle_data, 196608);
                    value_218 = AT(uint32, spawn_particle_data, 196612);
                    value_219 = rotate_vector_7.m128_u64[0];
                    while (value_218 != value_217) {
                        if (current_spawn_particle_data_3[4 * ((value_217 - 1) & 0x7FF)].m128_u64[0] <= value_219)
                            goto LABEL_631;
                        current_spawn_particle_data_3[12288].m128_i32[0] = --value_217;
                    }
                    value_217 = value_218;
                LABEL_631:
                    value_220 = -current_spawn_particle_data_3[12288].m128_i32[3];
                    for (i17 = current_spawn_particle_data_3[12288].m128_i32[2] - 1;
                         value_220 + i17 != -1 &&
                         current_spawn_particle_data_3[2 * (((uint16)i17 + 2048) & 0x7FFu) + 0x2000].m128_u64[0] > value_219;
                         --i17)
                        current_spawn_particle_data_3[12288].m128_i32[2] = i17;
                    value_221 = value_217 + 2047;
                    value_222 = -value_218;
                    while (value_222 + value_221 != 2047) {
                        value_223 = (uint16)(value_221 & 0x7FF) << 6;
                        if (*(uint64 *)((char *)current_spawn_particle_data_3->m128_u64 + value_223) + 8000000 <= value_219)
                            break;
                        text_2 = (char *)current_spawn_particle_data_3 + value_223;
                        if (*((uint64 *)text_2 + 1) - 1LL >= value_219) {
                            *((uint64 *)text_2 + 1) = value_219;
                            text_2[60] = 0;
                        }
                        --value_221;
                    }
                    value_224 = current_spawn_particle_data_3[27226].m128_u32[0];
                    value_225 = current_spawn_particle_data_3[27226].m128_u32[1];
                    m128_i32 = current_spawn_particle_data_3[25690].m128_i32;
                    pointer_47 = current_spawn_particle_data_3;
                    vector_83.m128_i32[0] = value_224;
                    while (1) {
                        value_226 = value_224;
                        if (value_225 == value_224)
                            break;
                        --value_224;
                        if (*(uint64 *)&m128_i32[12 * (((uint16)value_226 - 1) & 0x1FF)] <= value_219)
                            goto LABEL_646;
                    }
                    value_226 = value_225;
                LABEL_646:
                    time_microseconds_11 = (int64)&current_spawn_particle_data_3[25690];
                    vector_80.m128_i32[0] = value_225;
                    current_spawn_particle_data_20 = value_226;
                    value_227 = 0;
                    value_228 = 0;
                    for (i18 = (uint32)value_226 - ((uint32)value_226 != value_225); (uint32)i18 != vector_83.m128_i32[0];
                         i18 = (uint32)(i18 + 1)) {
                        pointer_15 = (Vec128 *)&m128_i32[12 * (i18 & 0x1FF)];
                        value_229 = pointer_15[2].m128_i32[0];
                        value_230 = (uint64)&m128_i32[12 * (((uint32)i18 - 1) & 0x1FF)];
                        if ((uint32)i18 < (uint32)value_226)
                            value_230 = (uint64)&m128_i32[12 * (i18 & 0x1FF)];
                        if ((uint32)i18 == value_225)
                            value_230 = (uint64)&m128_i32[12 * (i18 & 0x1FF)];
                        vector_85.m128_u64[0] = value_230;
                        if (value_229) {
                            vector_84.m128_u64[0] = value_227;
                            pointer_16 = &current_rewind_shared_state_18[16];
                            value_231 = 0;
                            vector_82.m128_i32[0] = value_229;
                            vector_86.m128_u64[0] = i18;
                            vector_87.m128_i32[0] = value_228;
                            vector_81.m128_u64[0] = (uint64)&pointer_15[1];
                            value_232 = value_228 & (uint32) ~(value_228 >> 31);
                            while (value_232 != value_231) {
                                if (!(uint32)memcmp(pointer_16, (Vec128 *)pointer_15[1].m128_u64, 0x10u)) {
                                    LOW32(value_232) = value_231;
                                    break;
                                }
                                ++value_231;
                                pointer_16 += 6;
                            }
                            value_228 = vector_87.m128_i32[0];
                            value_227 = vector_84.m128_u64[0];
                            if ((uint32)value_232 == vector_87.m128_i32[0] && vector_87.m128_i32[0] < 12) {
                                vector_40 = pointer_15[1];
                                rotate_vector_3 = *pointer_15;
                                vector_41 = pointer_15[2];
                                value_228 = vector_87.m128_i32[0] + 1;
                                value_233 = 48LL * vector_87.m128_i32[0];
                                *(Vec128 *)&current_rewind_shared_state_18[value_233 + 16] = vector_40;
                                *(Vec128 *)&current_rewind_shared_state_18[value_233 + 32] = vector_41;
                                *(Vec128 *)&current_rewind_shared_state_18[value_233] = rotate_vector_3;
                                *(Vec128 *)&current_rewind_shared_state_18[value_233 + 16] = vector_40;
                            }
                            pointer_17 = &vector_71;
                            value_234 = (uint32)value_227 & ~((int)value_227 >> 31);
                            for (i19 = 0; value_234 != i19; ++i19) {
                                if (LOW32(pointer_17->m256_f32[0]) == pointer_15[2].m128_i32[1]) {
                                    LOW32(value_234) = i19;
                                    break;
                                }
                                pointer_17 = (Vec256 *)((char *)pointer_17 + 16);
                            }
                            if ((uint32)value_234 == 12)
                                goto LABEL_673;
                            value_235 = pointer_15[2].m128_i32[1];
                            if ((uint32)value_234 == (uint32)value_227) {
                                value_236 = vector_82.m128_i32[0];
                                value_237 = (int)value_227;
                                value_227 = (uint32)(value_227 + 1);
                                value_237 *= 16;
                                *(uint32 *)((char *)vector_71.m256_f32 + value_237) = value_235;
                                *(uint32 *)((char *)&vector_71.m256_f32[1] + value_237) = value_236;
                                *(uint32 *)((char *)&vector_71.m256_f32[2] + value_237) = pointer_15[2].m128_i32[3];
                                *(float *)((char *)&vector_71.m256_f32[3] + value_237) = 0.0;
                            }
                            if (*(uint32 *)(vector_85.m128_u64[0] + 36) != value_235) {
                            LABEL_673:
                                m128_i32 = (uint32 *)time_microseconds_11;
                                value_225 = vector_80.m128_i32[0];
                                LOW32(value_226) = current_spawn_particle_data_20;
                            } else {
                                value_238 = *(uint32 *)(vector_85.m128_u64[0] + 40);
                                value_168 = value_238 <= pointer_15[2].m128_i32[2];
                                value_239 = value_238 - pointer_15[2].m128_i32[2];
                                vector_87.m128_i32[0] = value_228;
                                if (!value_168 && !(uint32)memcmp((uint64 *)(vector_85.m128_u64[0] + 16), vector_81.m128_u64[0], 0x10u))
                                    LOW32(vector_71.m256_f32[4 * (uint32)value_234 + 3]) += value_239;
                                m128_i32 = (uint32 *)time_microseconds_11;
                                value_225 = vector_80.m128_i32[0];
                                LOW32(value_226) = current_spawn_particle_data_20;
                                value_228 = vector_87.m128_i32[0];
                            }
                            LOW32(i18) = vector_86.m128_i32[0];
                        }
                    }
                    pointer_18 = pointer_47;
                    vector_84.m128_u64[0] = value_227;
                    value_240 = value_228;
                    pointer_47[27226].m128_i32[0] = value_226;
                    memset(&pointer_18[27226].m128_u16[4], 0, 0x150u);
                    is_game_busy_or_paused_2 = is_game_busy_or_paused(&vector_78);
                    current_spawn_particle_data_4 = (int64)pointer_18;
                    if (!is_game_busy_or_paused_2) {
                        value_241 = 0;
                        value_242 = value_240 & (uint32) ~(value_240 >> 31);
                        pointer_19 = &current_rewind_shared_state_18[16];
                        value_243 = 28 * value_242;
                        while (value_243 != value_241) {
                            if (!(uint32)is_current_weather_flagged(*((uint32 *)pointer_19 + 4))) {
                                if ((uint32)query_position_native_bool(&vector_78, (int128 *)pointer_19, entity_position)) {
                                    value_244 = *((uint32 *)pointer_19 + 6);
                                    if (*(uint32 *)entity_position != value_244) {
                                        vector_87.m128_i32[0] = *((uint32 *)pointer_19 + 5);
                                        if (!(uint32)get_indexed_native_point((int128 *)&vector_78, pointer_19, vector_87.m128_u32[0],
                                                                              value_244)) {
                                            rotate_vector_3 = *(Vec128 *)pointer_19;
                                            value_245 = value_244 - *(uint32 *)entity_position;
                                            pointer_20 = pointer_47;
                                            value_246 = vector_87.m128_i32[0];
                                            *(Vec128 *)((char *)pointer_47 + value_241 + 435624) = *(Vec128 *)pointer_19;
                                            pointer_20[27227].m128_i32[value_241 / 4 + 2] = value_246;
                                            pointer_20[27227].m128_i32[value_241 / 4 + 3] = value_245;
                                            pointer_20[27228].m128_i32[value_241 / 4] = 60;
                                        }
                                    }
                                }
                            }
                            pointer_19 += 48;
                            value_241 += 28LL;
                        }
                        vector_83.m128_u64[0] = vector_84.m128_i32[0] & (uint32) ~(vector_84.m128_i32[0] >> 31);
                        for (i20 = 0; i20 != vector_83.m128_u64[0]; i20 = vector_87.m128_u64[0] + 1) {
                            vector_87.m128_u64[0] = i20;
                            pointer_21 = (uint32 *)&vector_71 + 4 * i20;
                            value_247 = *pointer_21;
                            vector_84.m128_u64[0] = *pointer_21;
                            native_point_count = get_native_point_count(&vector_78, value_247);
                            value_248 = pointer_21[1];
                            vector_85.m128_i32[0] = native_point_count;
                            if ((uint32)is_current_weather_flagged(value_248)) {
                                value_249 = rotate_vector_7.m128_u64[0];
                                vector_86.m128_u64[0] = (uint64)pointer_21;
                                value_250 = 0;
                                for (i21 = 0; i21 != 117696; i21 += 4904) {
                                    value_251 = 0;
                                    if (*(uint32 *)((char *)0x3E61CLL + spawn_particle_data + i21) &&
                                        *(uint8 *)(spawn_particle_data + i21 + 255524) && *(uint8 *)(spawn_particle_data + i21 + 255525) &&
                                        *(uint32 *)(spawn_particle_data + i21 + 255504) == value_248 &&
                                        *(uint64 *)(spawn_particle_data + i21 + 255432) > value_249) {
                                        value_252 = *(uint32 *)(spawn_particle_data + i21 + 255500);
                                        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
                                        value_249 = rotate_vector_7.m128_u64[0];
                                        value_251 = value_252 == AT(uint32, game_global_pointer, 156);
                                    }
                                    value_250 += value_251;
                                }
                                pointer_21 = (uint32 *)vector_86.m128_u64[0];
                            } else {
                                value_250 = pointer_21[3];
                            }
                            value_253 = vector_85.m128_i32[0] + value_250;
                            if (value_253 >= (int)pointer_21[2])
                                value_253 = pointer_21[2];
                            if (vector_85.m128_i32[0] >= 0) {
                                value_254 = value_253 - vector_85.m128_i32[0];
                                if (value_253 > vector_85.m128_i32[0]) {
                                    call_native_int(NATIVE_SET_PED_AMMO_BY_TYPE, (int128 *)&vector_78, 5, vector_84.m128_i64[0],
                                                    (uint32)value_253, 0);
                                    rewind_int_2f6034 += value_254;
                                }
                            }
                        }
                        current_spawn_particle_data_4 = spawn_particle_data;
                    }
                    value_255 = rotate_vector_7.m128_u64[0];
                    if (AT(uint32, current_spawn_particle_data_4, 375696)) {
                        for (i22 = 0;; ++i22) {
                            if (i22 == 24) {
                                value_273 = 0;
                                release_finished_effect_entities(0);
                                refresh_tracked_drawables(rotate_vector_7.m128_u64[0], 1);
                                current_spawn_particle_data_5 = spawn_particle_data;
                                value_255 = rotate_vector_7.m128_u64[0];
                                value_274 = spawn_particle_data + 378264;
                                *(uint32 *)((char *)0x64598LL + spawn_particle_data) = 64;
                                while (value_273 != 2048) {
                                    if (*(uint64 *)value_274 > value_255) {
                                        resource_slot_index = get_resource_slot_index(value_273);
                                        value_255 = rotate_vector_7.m128_u64[0];
                                        if (resource_slot_index) {
                                            AT(uint32, value_274, 8) = resource_slot_index;
                                            *(uint64 *)value_274 = -1;
                                        }
                                    }
                                    ++value_273;
                                    value_274 += 16;
                                }
                                value_275 = current_spawn_particle_data_5 + 373128;
                                value_276 = *(uint32 *)((char *)0x5BB88LL + current_spawn_particle_data_5) - 1;
                                while (value_276 != -1 && *(uint64 *)(value_275 + 40LL * (((uint8)value_276 + 64) & 0x3F)) > value_255) {
                                    value_277 = value_276;
                                    *(uint32 *)((char *)0x5BB88LL + current_spawn_particle_data_5) = value_276--;
                                    value_278 = 40LL * (value_277 & 0x3F);
                                    *(uint64 *)(value_275 + value_278 + 32) = 0;
                                    AT(uint128, value_275, value_278) = 0u;
                                    *(uint128 *)(value_275 + value_278 + 16) = 0u;
                                }
                                for (i23 = 0; i23 != 2048; i23 += 16) {
                                    if (*(uint64 *)((char *)0x5BD98LL + current_spawn_particle_data_5 + i23) > value_255)
                                        *(uint64 *)((char *)0x5BD98LL + current_spawn_particle_data_5 + i23) = value_255;
                                }
                                goto LABEL_761;
                            }
                            if (*(uint32 *)((char *)0x3E61CLL + 4904 * i22 + spawn_particle_data))
                                break;
                        LABEL_715:;
                        }
                        value_256 = spawn_particle_data + 4904 * i22 + 255432;
                        effect_resource_2 = resolve_effect_resource(value_256);
                        effect_entity_3 = resolve_effect_entity(value_256);
                        value_257 = rotate_vector_7.m128_u64[0];
                        value_258 = *(uint64 *)value_256;
                        if (*(uint64 *)value_256 > rotate_vector_7.m128_u64[0]) {
                            if (effect_resource_2 && AT(uint8, value_256, 95))
                                AT(uint64, effect_resource_2, 32) &= ~8uLL;
                            AT(uint32, value_256, 84) = 0;
                            AT(uint64, value_256, 56) = 0;
                            AT(uint8, value_256, 97) = 0;
                            goto LABEL_715;
                        }
                        vector_85.m128_u64[0] = i22;
                        vector_87.m128_u64[0] = effect_resource_2;
                        vector_86.m128_u64[0] = effect_entity_3;
                        sample_motion_history(value_256, rotate_vector_7.m128_u64[0], entity_position, &vector_71, &vector_75);
                        value_259 = vector_87.m128_u64[0];
                        value_260 = *(uint32 *)(value_256 + 24LL * ((AT(uint32, value_256, 84) - 1) % 0xC8u) + 100);
                        rotate_vector_3.m128_f32[0] = get_effect_elapsed_seconds(value_256, value_257);
                        if (value_259) {
                            value_261 = rotate_vector_7.m128_u64[0];
                            if (!AT(uint8, value_256, 95))
                                goto LABEL_740;
                            value_262 = value_260 + value_258;
                            vector_84.m128_i32[0] = rotate_vector_3.m128_i32[0];
                            value_263 = rotate_vector_7.m128_u64[0] < value_262;
                            AT(uint64, value_259, 32) &= ~8uLL;
                            value_264 = game_5480960(AT(uint32, value_256, 64));
                            vector_length = get_vector_length(vector_75.m128_f32);
                            if (value_263 && value_264 != 0 && vector_length > 1.0) {
                                for (i24 = 0; i24 != 3; ++i24)
                                    *(float *)(value_264 + 4 * i24 + 32) = vector_75.m128_f32[i24] / vector_length;
                            }
                            rotate_vector_3 = (Vec128)vector_84.m128_u32[0];
                            value_261 = rotate_vector_7.m128_u64[0];
                            if (rotate_vector_7.m128_u64[0] >= value_262)
                                goto LABEL_740;
                            get_entity_script_handle(*(uint64 *)(vector_87.m128_u64[0] + 8) & 0xFFFFFFFFFFFFFFF0LL,
                                                     current_rewind_shared_state_18);
                            set_entity_velocity((int128 *)current_rewind_shared_state_18, 1, vector_75.m128_f32[0], vector_75.m128_f32[1],
                                                vector_75.m128_f32[2]);
                        } else {
                            value_261 = rotate_vector_7.m128_u64[0];
                            if (AT(uint64, value_256, 8) <= rotate_vector_7.m128_u64[0])
                                goto LABEL_740;
                            vector_84.m128_i32[0] = rotate_vector_3.m128_i32[0];
                            if (!vector_86.m128_u64[0])
                                goto LABEL_738;
                            value_265 = vector_86.m128_u64[0];
                            *(uint64 *)&tracked_entity_slot_2 = vector_86.m128_u64[0];
                            rotate_vector_3.m128_f32[0] = get_vector_length(vector_75.m128_f32);
                            value_266 = AT(uint32, value_256, 68);
                            value_267 = AT(uint64, value_256, 24);
                            vector_87 = rotate_vector_3;
                            ped_handle = resolve_ped_handle(value_266, value_267);
                            if (!(uint32)is_valid_pointer(AT(uint64, value_265, 56)) || !AT(uint32, value_256, 80))
                                goto LABEL_738;
                            vector_83 = (Vec128)block_241290;
                            if (vector_87.m128_f32[0] > 0.5) {
                                vector_42.m128_i32[0] = vector_87.m128_i32[0];
                                vector_42.m128_i32[1] = vector_87.m128_i32[0];
                                vector_42.m128_i32[2] = vector_87.m128_i32[0];
                                vector_42.m128_i32[3] = vector_87.m128_i32[0];
                                vector_43 = AS(Vec128, 0u);
                                vector_43.m128_f32[0] = vector_75.m128_f32[0] / vector_87.m128_f32[0];
                                vector_44 =
                                    v_shufps(vector_43, v_divps((Vec128) * (uint64 *)((char *)vector_75.m128_u64 + 4), vector_42), 76);
                                vector_83 = v_shufps(vector_44, vector_44, 120);
                            }
                            pointer_22 = (uint64 *)vector_86.m128_u64[0];
                            get_entity_script_handle(vector_86.m128_i64[0], current_rewind_shared_state_18);
                            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)current_rewind_shared_state_18, 3, 0, 0, 0);
                            refresh_entity_physics_pose(pointer_22, entity_position, &vector_71);
                            game_401050(GAME_EAB6F10);
                            LOW32(pointer_44) = 0;
                            game_23D50E0(&tracked_entity_slot_2, AT(uint32, value_256, 80), AT(uint32, value_256, 72),
                                         AT(uint32, value_256, 76), ped_handle, 0, AT(float, value_256, 44), AT(float, value_256, 48),
                                         pointer_44);
                            value_268 = 0;
                            if ((uint64)tracked_entity_slot_2) {
                                value_269 = game_C68B50(AT(uint32, tracked_entity_slot_2, 156));
                                if (value_269) {
                                    value_268 = value_269;
                                    value_270 = game_5480960(AT(uint32, tracked_entity_slot_2, 156));
                                    if (value_270) {
                                        game_4453040(value_270, 1, 1, 0, 0, 0, *(double *)vector_83.m128_u64, vector_84.m128_f32[0],
                                                     *(double *)vector_87.m128_u64, 0, 0);
                                    } else {
                                        LOW32(pointer_44) = 0;
                                        game_4453430(value_268, 0, 1, 1, 0, 0, *(double *)vector_83.m128_u64, vector_84.m128_f32[0],
                                                     *(double *)vector_87.m128_u64, pointer_44, 0, 0, 0, 0);
                                    }
                                } else {
                                    value_268 = 0;
                                }
                            }
                            game_401000(GAME_EAB6F10);
                            if (value_268) {
                                call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)current_rewind_shared_state_18, 5, 1, 1, 0);
                                ++rewind_int_2f6038;
                                effect_entity_slots[24 * AT(char, value_256, 97) - 4] = 0;
                                AT(uint64, value_256, 56) = value_268;
                                AT(uint32, value_256, 64) =
                                    *(uint32 *)((char *)&loc_9A + (AT(uint64, value_268, 8) & 0xFFFFFFFFFFFFFFF0LL) + 2);
                                AT(uint64, value_256, 8) = 0;
                            } else {
                            LABEL_738:
                                AT(uint32, value_256, 84) = 0;
                            }
                        }
                        rotate_vector_3 = (Vec128)vector_84.m128_u32[0];
                        value_261 = rotate_vector_7.m128_u64[0];
                    LABEL_740:
                        AT(uint16, value_256, 95) = 0;
                        AT(uint8, value_256, 97) = 0;
                        AT(uint32, value_256, 40) = rotate_vector_3.m128_i32[0];
                        AT(uint64, value_256, 32) = value_261;
                        i22 = vector_85.m128_u64[0];
                        value_271 = AT(uint32, value_256, 84);
                        for (i25 = value_271 - 1;; --i25) {
                            value_272 = 200;
                            if (value_271 < 0xC8)
                                value_272 = value_271;
                            if (i25 + 1 <= i25 - value_272 + 2 ||
                                *(uint64 *)value_256 + (uint64) * (uint32 *)(value_256 + 100 + 24LL * (i25 % 0xC8)) <= value_261)
                                break;
                            AT(uint32, value_256, 84) = i25;
                            --value_271;
                        }
                        goto LABEL_715;
                    }
                LABEL_761:
                    pointer_23 = pointer_47;
                    pointer_47[12289].m128_i32[1] = (*(uint64 *)GAME_DB00108);
                    pointer_23[12289].m128_i32[2] = (*(uint64 *)GAME_D578298);
                    *(uint64 *)((char *)0x30020LL + (uint64)pointer_23) = value_255;
                    begin_particle_frame(pointer_23);
                }
                value_279 =
                    80LL * current_rewind_shared_state_19[154].m128_i32[(current_rewind_shared_state_19[154].m128_f32[3] >= 0.5) + 1];
                value_280 = *(uint32 *)(wide_51 + value_279 + 60);
                value_281 = wide_51 + value_279;
                if ((uint32)(value_280 - 1) <= 0x270F && value_280 != *(uint32 *)(wide_51 + 80 * rotate_vector_6.m128_u64[0] + 60) &&
                    !is_player_control_blocked && !is_invisibility_enabled) {
                    value_282 = 80 * rotate_vector_6.m128_u64[0] + wide_51;
                    if ((uint32)clear_ped_tasks((int128 *)&vector_78) == AT(uint32, value_282, 60) && AT(uint32, value_282, 60) > 0 &&
                        (uint32)is_ped_safe_to_use(*(int64 *)vector_79.m256_f32) &&
                        get_entity_component_data(*(int64 *)vector_79.m256_f32, 0x4Du)) {
                        *(uint128 *)current_rewind_shared_state_18 = *(uint128 *)vector_78.m256_f32;
                        *(uint64 *)&current_rewind_shared_state_18[16] = AT(uint32, value_281, 60);
                        memset(&current_rewind_shared_state_18[24], 0, 32);
                        call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, current_rewind_shared_state_18, 7);
                    }
                }
                if (!is_wanted_level_held() && !int_2ea878) {
                    entity_recording_id = get_entity_recording_id(&vector_78);
                    value_283 = AT(uint32, value_281, 64);
                    if (entity_recording_id != value_283) {
                        if (value_283 <= 0)
                            clear_wanted_level_completely(&vector_78);
                        else
                            apply_chosen_wanted_level(&vector_78, value_283);
                    }
                }
                current_rewind_shared_state_15 = (uint64 *)current_rewind_shared_state_19;
                end_rewind(current_rewind_shared_state_19, value_3);
                rewind_position_value = *((uint32 *)current_rewind_shared_state_15 + 615);
                rewind_history_seconds = (uint32)get_rewind_history_length(current_rewind_shared_state_15) / 0x3E8;
                goto LABEL_809;
            }
            vector_11 = *(Vec128 *)&current_rewind_shared_state_6[10 * value_28 + 314];
            wide_2 = *(uint128 *)&current_rewind_shared_state_6[10 * value_31 + 314];
            vector_10.m128_i32[0] = LOW32(amount_7);
            vector_10.m128_i32[1] = LOW32(amount_7);
            vector_10.m128_i32[2] = LOW32(amount_7);
            vector_10.m128_i32[3] = LOW32(amount_7);
            rotate_vector_7 =
                v_fmadd213ps(v_subps(*(Vec128 *)&current_rewind_shared_state_6[10 * value_31 + 312], *pointer_3), vector_10, *pointer_3);
            *(double *)vector_11.m128_u64 = ((double (*)())slerp_quaternions)(*(double *)vector_11.m128_u64, *(double *)&wide_2, amount_7,
                                                                              *(double *)vector_10.m128_u64);
        }
        vector_87 = vector_11;
        goto LABEL_549;
    }
}

// Checks whether rewind recording, playback or a recent sound is still active.
int64 is_rewind_busy() {
    uint32 value_1;
    int64 i;

    value_1 = 1;
    if ((!rewind_shared_state || !AT(uint32, rewind_shared_state, 26676) && !AT(uint32, rewind_shared_state, 26684)) &&
        !is_camera_system_ready() && !(uint32)has_pending_rewind_restores()) {
        value_1 = 0;
        for (i = 20; i != 212; i += 24) {
            if (effect_entity_slots[i])
                value_1 |= (uint32)(menu_frame_counter - *(uint32 *)&effect_entity_slots[i - 4]) < 0x259;
        }
    }
    return value_1;
}

// Packs times and a flag into one status word.
uint64 pack_rewind_status_code(int64 arg_1, uint64 arg_2, int arg_3) {
    uint64 result;
    int value_1;

    if (arg_1) {
        result = (arg_1 + 999) / 0x3E8uLL;
        value_1 = ((uint32)(arg_2 / 0x3E8) << 16) | result | ((arg_3 != 0) << 15);
    } else {
        value_1 = 0;
    }
    int_2f5ae4 = value_1;
    return result;
}

// Sets the earlier time scale back once the rewind slow motion ends.
int64 restore_time_scale_after_rewind(int64 arg_1) {
    float amount_1;
    int64 result;

    if (AT(uint32, arg_1, 26676)) {
        amount_1 = (*(uint64 *)GAME_AFAB484);
        if ((*(uint64 *)GAME_AFAB484) == 0.1) {
            result = set_rain_level(AS(vec_f4, AT(float, arg_1, 26672)));
            amount_1 = (*(uint64 *)GAME_AFAB484);
        }
        if (amount_1 != 0.1 || AT(float, arg_1, 26672) == 0.1) {
            AT(uint32, arg_1, 26676) = 0;
            ++rewind_int_2f5b18;
        }
    }
    return result;
}

// Undoes the suspended state of the player entity after a rewind.
void restore_player_after_rewind(int64 arg_1) {
    int64 entity;
    uint64 job_entity[5];

    if (AT(uint32, arg_1, 26684) && get_player_ped(job_entity)) {
        entity = get_entity_from_handle(job_entity);
        if (entity)
            set_entity_suspended_for_rewind(entity, 1, (int *)(arg_1 + 26684));
    }
}

// Probably: returns whether a global pointer is set.
int64 is_camera_system_ready(void) {
    return rewind_long_2e0da8 != 0;
}

// Removes ghost tints, screen tint and camera override when the rewind ends.
int64 stop_rewind_visuals(int arg_1, double amount_1) {
    uint32 i, j;
    int64 rewind_ghost_entity, result;
    int128 tracked_entity_slot[3];

    if (arg_1 && rewind_screen_tint) {
        for (i = 0; i != 3; ++i) {
            rewind_ghost_entity = get_rewind_ghost_entity(i, tracked_entity_slot);
            if (rewind_ghost_entity)
                set_ghost_glow(rewind_ghost_entity, 0, amount_1);
        }
    }
    result = set_rewind_screen_tint(0);
    rewind_int_2f5b20 = 0;
    rewind_int_2f5b24 = 0;
    rewind_int_2f5b28 = 0;
    if (arg_1) {
        result = is_camera_system_ready();
        if ((uint32)result) {
            result = camera_frame_data;
            if (!camera_frame_data || AT(uint32, camera_frame_data, 1668) == AT(uint32, camera_frame_data, 1664) ||
                is_menu_shutting_down && (result = AT(uint32, camera_frame_data, 1672), !(uint32)result)) {
                update_rewind_ghosts(0, 0, 0);
            } else {
                for (j = 0; j != 3; ++j) {
                    result = get_rewind_ghost_entity(j, tracked_entity_slot);
                    if (result)
                        result = call_native_int(NATIVE_SET_ENTITY_ALPHA, tracked_entity_slot, 4, 0, 0, 0);
                }
            }
        }
    }
    return result;
}

// Checks whether any saved special state still needs restoring.
int64 has_pending_rewind_restores(void) {
    int64 result;
    uint64 i;
    uint8 *pointer_1;

    result = 0;
    if (rewind_tracking_block && AT(uint32, rewind_tracking_block, 2005320))
        result = AT(uint8, rewind_tracking_block, 2005364) == 0;
    pointer_1 = (char *)0x1E9474LL + rewind_tracking_block;
    for (i = 0; rewind_tracking_block && i < 0x10; ++i) {
        if (*((uint32 *)pointer_1 - 11))
            result = (*pointer_1 == 0) | (uint32)result;
        pointer_1 += 80;
    }
    return result;
}

// Clears the tracking tables and counters of the rewind system.
void reset_rewind_tracking(int arg_1) {
    int64 current_rewind_tracking_block, i, j, k, value_1;
    int m;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    current_rewind_tracking_block = rewind_tracking_block;
    if (rewind_tracking_block) {
        for (i = 2004084; i != 2005364; i += 80)
            AT(uint8, current_rewind_tracking_block, i) = 3 * (AT(uint8, current_rewind_tracking_block, i) >= 3u);
        AT(uint8, current_rewind_tracking_block, 2005364) = 0;
        if (arg_1)
            restore_rewind_special_states(current_rewind_tracking_block, 0);
        pointer_1 = (uint32 *)((char *)0x1E8FD0LL + current_rewind_tracking_block);
        for (j = 280; j; --j)
            *pointer_1++ = 0;
        pointer_2 = (uint32 *)(current_rewind_tracking_block + 2099128);
        for (k = 768; k; --k)
            *pointer_2++ = 0;
        value_1 = 19328;
        pointer_3 = (uint32 *)((char *)0x1ED2B8LL + current_rewind_tracking_block);
        while (value_1) {
            *pointer_3++ = 0;
            --value_1;
        }
        if (camera_frame_data)
            write_rewind_marker_values(current_rewind_tracking_block, 0);
        for (m = 1; m != 17; ++m)
            release_camera_override_slot(m);
        AT(uint64, current_rewind_tracking_block, 2436) = 0;
        AT(uint64, current_rewind_tracking_block, 2416) = 0;
        rewind_int_2f5b38 = 0;
    }
}

// Ends a rewind if active and clears all recorded rewind and effect data.
void reset_rewind_session(int64 arg_1, uint32 arg_2) {
    int64 text, current_spawn_particle_data, i, effect_resource, current_rewind_history_data, value_3, k, recorded_vehicle,
        recorded_vehicle_2, value_4, current_rewind_vehicle_list, m;
    int value_1, value_2;
    uint64 j;
    uint128 *pointer_1;
    uint32 *current_rewind_history_data_2;
    uint128 buffer_1[4];

    rewind_last_active_frame = 0;
    text = arg_1;
    if (AT(uint32, arg_1, 26680))
        end_rewind(arg_1, arg_2);
    if (AT(uint32, arg_1, 2460) || AT(uint64, arg_1, 26688)) {
        finish_pending_effect_job();
        current_spawn_particle_data = spawn_particle_data;
        if (spawn_particle_data) {
            AT(uint32, spawn_particle_data, 196624) = 0;
            *(uint32 *)((char *)0x3E5B4LL + current_spawn_particle_data) = 0;
            AT(uint128, current_spawn_particle_data, 196608) = 0u;
            begin_particle_frame(current_spawn_particle_data);
            for (i = 255432; i != 373128; i += 4904) {
                if (*(uint8 *)(spawn_particle_data + i + 95)) {
                    effect_resource = resolve_effect_resource(i + spawn_particle_data);
                    if (effect_resource)
                        AT(uint64, effect_resource, 32) &= ~8uLL;
                }
            }
            if (arg_2) {
                release_finished_effect_entities(1);
                if ((integrity_block_frame || is_menu_shutting_down || !is_rewind_active) && rewind_paint_texture &&
                    rewind_texture_index != -1 && queue_deferred_release(&rewind_paint_texture))
                    rewind_texture_index = 0;
            }
            memset((void *)(spawn_particle_data + 255432), 0, 0x25FD8u);
            memset((void *)(current_spawn_particle_data + 411040), 0, 0x6158u);
        }
        current_rewind_history_data = rewind_history_data;
        if (rewind_history_data) {
            value_1 = 0;
            swap_vehicle_damage_handler(0);
            pointer_1 = (uint128 *)(current_rewind_history_data + 72);
            for (j = 0; j <= 0x1F && value_1 < 8; ++j) {
                value_2 = *((uint32 *)pointer_1 - 4);
                if (arg_2 && value_2 == 2) {
                    restore_vehicle_recipes(pointer_1, (int64)pointer_1 - 8);
                } else if (value_2 == 2) {
                    value_3 = value_1++;
                    value_3 *= 24;
                    *(uint128 *)((char *)&rewind_data_2f5cb0 + value_3) = *pointer_1;
                    *(uint64 *)((char *)&rewind_data_2f5cb0 + value_3 + 16) = *((uint64 *)pointer_1 - 1);
                }
                pointer_1 = (uint128 *)((char *)pointer_1 + 10872);
            }
            if (arg_2) {
                for (k = 0; k != 347904; k += 10872) {
                    if (*(uint8 *)(current_rewind_history_data + k + 39)) {
                        recorded_vehicle = resolve_recorded_vehicle(current_rewind_history_data + k);
                        if (recorded_vehicle) {
                            recorded_vehicle_2 = recorded_vehicle;
                            if ((uint32)can_vehicle_take_damage_state(recorded_vehicle)) {
                                get_entity_script_handle(recorded_vehicle_2, buffer_1);
                                if (buffer_1[0] != 0)
                                    restore_vehicle_wheels(current_rewind_history_data + k, recorded_vehicle_2, buffer_1, 0);
                            }
                        }
                    }
                }
            }
            AT(uint32, current_rewind_history_data, 1495256) = 0;
            restore_world_record_states(0);
            value_4 = 511064;
            current_rewind_history_data_2 = (uint32 *)current_rewind_history_data;
            while (value_4) {
                *current_rewind_history_data_2++ = 0;
                --value_4;
            }
            text = arg_1;
        }
        reset_rewind_tracking(arg_2);
        AT(uint64, text, 26688) = 0;
        if (AT(uint32, text, 2460)) {
            release_rewind_camera();
            current_rewind_vehicle_list = rewind_vehicle_list;
            if (rewind_vehicle_list) {
                for (m = 0; m != 1338464; m += 4432) {
                    *(uint32 *)(current_rewind_vehicle_list + m + 12) = 0;
                    AT(uint32, current_rewind_vehicle_list, m) = 0;
                }
                *(uint32 *)((char *)0x147DB0LL + current_rewind_vehicle_list) = 0;
                AT(uint32, current_rewind_vehicle_list, 1338464) = 0;
                *(uint32 *)((char *)0x148F04LL + current_rewind_vehicle_list) = 0;
                AT(uint32, current_rewind_vehicle_list, 1347368) = 0;
                AT(uint128, current_rewind_vehicle_list, 1347376) = 0u;
                AT(uint128, current_rewind_vehicle_list, 1347392) = 0u;
            }
            rewind_int_2f5d80 = 0;
            rewind_int_2f5d84 = 0;
            rewind_int_2f5d88 = 0;
            memset((void *)text, 0, 0x9B0u);
            rewind_entity_flag_byte = 0;
            rewind_history_seconds = 0;
            rewind_position_value = 0;
        }
    }
}

// Returns the recorded time span, capped at 15 seconds.
int64 get_rewind_history_length(int64 arg_1) {
    int value_1;
    int64 value_2;
    uint64 value_3;

    value_1 = AT(uint32, arg_1, 2460);
    if (value_1 < 2)
        return 0;
    value_2 = *(uint64 *)(arg_1 + 8LL * AT(int, arg_1, 2456) + 40);
    value_3 = value_2 - *(uint64 *)(arg_1 + 8LL * (int)get_history_ring_index(arg_1, value_1 - 1) + 40);
    if (value_3 >= 0xE4E1C0)
        return 15000000;
    return value_3;
}

// Stops rewinding, finishes world playback and logs the duration. Careful: this C does not know where the
// original gets xmm0_8 from; the ELF uses the exact code.
int64 end_rewind(int64 arg_1, uint32 arg_2) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    rewind_status_packed = 0;
    is_rewind_effect_on = 0;
    AT(uint32, arg_1, 26680) = 0;
    rewind_int_2f5b28 = 0;
    release_rewind_camera();
    stop_rewind_visuals(arg_2, amount_1);
    if (arg_2) {
        update_rewind_frame(0, 0, 1, AS(vec_f4, 0.0));
        restore_player_after_rewind(arg_1);
    }
    restore_time_scale_after_rewind(arg_1);
    return write_log_line("rewind end %u ms world %u scale restored %u", rewind_elapsed_ms, rewind_world_duration,
                          AT(uint32, arg_1, 26676) == 0);
}

// Starts or stops the screen tint used during rewind.
int64 set_rewind_screen_tint(uint32 arg_1) {
    int64 result;

    result = arg_1 | rewind_screen_tint;
    if (arg_1 | rewind_screen_tint) {
        result = apply_entity_outline_effect(1, arg_1, -1029632, 0.69999999);
        rewind_screen_tint = result;
    }
    return result;
}

// Publishes an empty camera override and frees its slot.
int64 release_rewind_camera(void) {
    int64 result;
    int128 wide_1;
    uint32 buffer_1[34];

    if (camera_frame_data) {
        wide_1 = 0u;
        memset(buffer_1, 0, sizeof(buffer_1));
        publish_camera_override(buffer_1);
        return release_camera_override_slot(0);
    }
    return result;
}

// Probably: records newly set ids among 512 slots and clears newer ones while rewinding.
char track_sound_slots_for_rewind(uint64 arg_1, int arg_2) {
    int64 current_rewind_history_data, pointer_safely, pointer_safely_2, value_1, i;
    uint64 value_2;
    int16 value_3;

    current_rewind_history_data = rewind_history_data;
    pointer_safely = read_pointer_safely(GAME_EB7DFA0);
    pointer_safely_2 = read_pointer_safely(GAME_EB7DFB8);
    LOW8(value_1) = pointer_safely != 0;
    if (pointer_safely != 0 && pointer_safely_2 != 0) {
        value_2 = arg_1;
        for (i = 0; i != 512; ++i) {
            value_1 = *(uint64 *)(pointer_safely + 8LL * (((uint32)i >> 6) & 7) + 1088) & (1LL << i) &
                      ~*(uint64 *)(pointer_safely + 8LL * (((uint32)i >> 6) & 7) + 1152);
            if (value_1) {
                LOW16(value_1) = *(uint16 *)(pointer_safely + 2 * i);
                value_3 = *(uint16 *)(current_rewind_history_data + 2 * i + 2039096);
                if (arg_2) {
                    if (value_3 == (uint16)value_1 && *(uint64 *)(current_rewind_history_data + 8 * i + 2040120) > value_2 &&
                        (AT(uint8, pointer_safely_2, 957) & 0x10) == 0) {
                        *(uint16 *)(current_rewind_history_data + 2 * i + 2039096) = 0;
                        game_401050(GAME_EAB6F10);
                        game_2764130(pointer_safely_2);
                        LOW8(value_1) = game_401000(GAME_EAB6F10);
                        value_2 = arg_1;
                        ++rewind_int_2f5dc4;
                    }
                } else if (value_3 != (uint16)value_1) {
                    *(uint16 *)(current_rewind_history_data + 2 * i + 2039096) = value_1;
                    *(uint64 *)(current_rewind_history_data + 8 * i + 2040120) = value_2;
                }
            }
            pointer_safely_2 += 4256;
        }
    }
    return value_1;
}

// Probably: calls four parameterless world natives.
int64 clear_world_effects_for_rewind(void) {
    call_native_with_arguments(NATIVE_REMOVE_ALL_SHOCKING_EVENTS, 1u, 0, 0, 0, 0);
    call_native_with_arguments(NATIVE_SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME, 0, 0, 0, 0, 0);
    call_native_with_arguments(NATIVE_SUPPRESS_AGITATION_EVENTS_NEXT_FRAME, 0, 0, 0, 0, 0);
    return call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME, 1u, 1, 0, 0, 0);
}

// Records the current world frame or plays back to a time using two alternating buffers.
int64 update_rewind_frame(uint32 arg_1, uint32 arg_2, int arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1, value_4, value_6, matching_record_2, value_42;
    int64 value_2, entity, entity_2, value_3, ped_2, ped_4, record_entity, value_10, value_12, value_13, player_ped, entity_3, value_15,
        value_18;
    int64 record_entity_2, value_20, j, k, value_23, value_24, value_25, value_27, value_29, value_32, value_33, record_entity_5,
        record_entity_6, value_34;
    int64 text, value_35, value_36, value_37, value_38, current_rewind_vehicle_list, text_2, text_3;
    int value_5, value_9, value_11, value_16, matching_record, value_39, value_40, value_41;
    uint64 value_7, value_8, ped, i, ped_3, value_14, value_17, value_19, value_28, value_30, value_31;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, job_entity_2, wide_6, wide_7;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, normalize_vector4_2, vector_8, vector_9, vector_10;
    char value_21;
    double dot_product_4d_2, wrap_angle_delta_2, wrap_angle_delta_3;
    bool value_22;
    uint8 value_26;
    float amount_1, amount_2, amount_3;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint8 *pointer_4;
    uint32 *pointer_5;
    int *pointer_6;
    uint128 *record_entity_3;
    uint32 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    float *pointer_10;
    double *pointer_11;
    double *pointer_12;
    uint128 *record_entity_4;
    uint32 *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;
    uint32 *pointer_16;
    int128 job_entity[5];
    int128 buffer_1[5];
    uint64 buffer_2[2];
    uint32 *pointer_17;
    uint8 *pointer_18;
    float *pointer_19;
    uint32 *pointer_20;
    uint32 *pointer_21;
    uint32 *pointer_22;
    char *text_1;
    uint32 *pointer_23;
    uint32 *pointer_24;
    uint32 *pointer_25;
    uint32 *pointer_26;
    int64 *pointer_27;
    uint128 *record_entity_7;
    uint32 *pointer_28;
    uint32 *pointer_29;

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    value_1 = 0;
    rewind_int_2f5d80 = 0;
    rewind_int_2f5d84 = 0;
    rewind_int_2f5d88 = 0;
    if (rewind_vehicle_list) {
        if (!player_state_flags) {
            value_2 = *(uint32 *)((char *)0x148F2CLL + rewind_vehicle_list);
            current_rewind_vehicle_list = rewind_vehicle_list;
            if (!arg_3 || *(uint32 *)(rewind_vehicle_list + 4432 * value_2 + 1338464)) {
                amount_3 = vector_1.m128_f32[0];
                value_37 = rewind_vehicle_list + 4432 * value_2 + 1338464;
                value_1 = 0;
                if (get_player_ped(&job_entity_2)) {
                    if (get_entity_from_handle(&job_entity_2)) {
                        value_38 = 4432 * (value_2 ^ 1);
                        pointer_1 = (uint32 *)(current_rewind_vehicle_list + value_38 + 1338464);
                        get_ped_vehicle(&job_entity_2, buffer_2);
                        entity = get_entity_from_handle(&job_entity_2);
                        entity_2 = get_entity_from_handle(buffer_2);
                        capture_protected_entities(&text, entity, entity_2);
                        *pointer_1 = 0;
                        pointer_28 = pointer_1;
                        if (!arg_3) {
                            vector_1 = (Vec128)0x3F800000u;
                            if (amount_3 <= 1.0 && arg_1 <= 0x12D && arg_2 <= 0x12D) {
                                vector_1.m128_i32[0] = 0;
                                vector_1.m128_u64[1] = 0;
                                if (amount_3 >= 0.0) {
                                    if (amount_3 == 0.0 ||
                                        (value_3 = 4432LL * arg_2, *(uint32 *)(current_rewind_vehicle_list + value_3 + 8) !=
                                                                       *(uint32 *)(current_rewind_vehicle_list + 4432LL * arg_1 + 4))) {
                                        pointer_2 = (uint32 *)(current_rewind_vehicle_list + 4432LL * arg_1);
                                    } else {
                                        vector_1.m128_f32[0] = amount_3;
                                        pointer_2 = (uint32 *)(current_rewind_vehicle_list + value_3);
                                    }
                                    pointer_3 = pointer_2;
                                    if (vector_1.m128_f32[0] != 1.0)
                                        pointer_3 = (uint32 *)(current_rewind_vehicle_list + 4432LL * arg_1);
                                    pointer_29 = pointer_3;
                                    if (vector_1.m128_f32[0] == 1.0)
                                        vector_1.m128_i32[0] = 0;
                                    amount_3 = vector_1.m128_f32[0];
                                    vector_1.m128_i32[0] = 0x7FFFFFFF;
                                    vector_1.m128_i32[1] = 0x7FFFFFFF;
                                    vector_1.m128_i32[2] = 0x7FFFFFFF;
                                    vector_1.m128_i32[3] = 0x7FFFFFFF;
                                    value_38 += current_rewind_vehicle_list;
                                    value_4 = 0;
                                    value_5 = 0;
                                    pointer_26 = pointer_2;
                                    pointer_20 = pointer_2 + 4;
                                    pointer_17 = pointer_29 + 1012;
                                    pointer_24 = pointer_29 + 4;
                                    vector_7 = vector_1;
                                    pointer_21 = pointer_28 + 4;
                                    pointer_23 = pointer_28 + 772;
                                    pointer_18 = (char *)pointer_29 + 78;
                                    pointer_22 = pointer_29 + 14;
                                    while (1) {
                                        value_6 = *pointer_29;
                                        if (value_4 > *pointer_29)
                                            goto LABEL_111;
                                        value_7 = value_4;
                                        vector_9.m128_u64[0] = value_4;
                                        if (value_5) {
                                            value_5 = 1;
                                        } else if (value_4 == value_6 || (value_5 = 0, BYTE2(pointer_29[16 * (uint64)value_4 + 19]) != 2)) {
                                            pointer_4 = pointer_18;
                                            value_8 = 0;
                                            value_42 = value_4;
                                            LOW32(text_3) = 2;
                                            value_9 = 3;
                                            while (value_8 < value_6 && value_9) {
                                                if (*pointer_4 == 3) {
                                                    ped = get_ped_by_pool_index(*(uint32 *)(pointer_4 - 50) & 0x1FFFF);
                                                    if (ped) {
                                                        ped_2 = ped;
                                                        if (AT(uint32, ped, 156) == *(uint32 *)(pointer_4 - 50) &&
                                                            (uint32)get_pool_handle_of_pointer(GAME_E0ECE80, ped, buffer_1) &&
                                                            LOW32(buffer_1[0]) == *(uint32 *)(pointer_4 - 54) &&
                                                            get_model_fragment_data(ped_2) && (uint32)is_ped_recordable(ped_2, &text) &&
                                                            (uint32)get_entity_handle_limited(ped_2, &normalize_vector4_2,
                                                                                              (int *)&text_3)) {
                                                            set_entity_coords_direct((int128 *)&normalize_vector4_2,
                                                                                     (int64 *)(pointer_4 - 46));
                                                            ++rewind_int_2f5fd8;
                                                            --value_9;
                                                        }
                                                    }
                                                }
                                                ++value_8;
                                                pointer_4 += 64;
                                                value_6 = *pointer_29;
                                            }
                                            for (i = 0; i < pointer_29[3] && value_9; ++i) {
                                                pointer_5 = pointer_17;
                                                ped_3 = get_ped_by_pool_index(pointer_17[3 * i] & 0x1FFFF);
                                                if (ped_3) {
                                                    ped_4 = ped_3;
                                                    pointer_6 = &pointer_5[3 * i];
                                                    if (AT(uint32, ped_3, 156) == *pointer_6) {
                                                        if ((uint32)get_pool_handle_of_pointer(GAME_E0ECE80, ped_3, &text_2)) {
                                                            if ((uint32)text_2 == pointer_6[1] && ped_4 != text && ped_4 != value_36 &&
                                                                !get_model_fragment_data(ped_4)) {
                                                                if ((uint32)is_ped_recordable(ped_4, &text)) {
                                                                    if ((uint32)get_entity_handle_limited(ped_4, &normalize_vector4_2,
                                                                                                          (int *)&text_3)) {
                                                                        record_entity = resolve_record_entity(
                                                                            (int64)&pointer_24[16 * *((uint8 *)pointer_6 + 8)], &text,
                                                                            &wide_7);
                                                                        if (record_entity) {
                                                                            if ((uint32)get_vehicle_seat_occupant(record_entity,
                                                                                                                  *((uint8 *)pointer_6 + 9),
                                                                                                                  value_10) == 0x1FFFF) {
                                                                                value_11 = *pointer_6;
                                                                                if (rewind_tracking_block != 0 && *pointer_6 != 0) {
                                                                                    value_12 = rewind_tracking_block + 2004016;
                                                                                    value_13 = 0;
                                                                                    LOW32(pointer_25) = *pointer_6;
                                                                                    while (value_13 != 16) {
                                                                                        if (AT(uint32, value_12, 24) == value_11) {
                                                                                            vector_10.m128_u64[0] = value_12;
                                                                                            player_ped = get_player_ped(job_entity);
                                                                                            value_12 = vector_10.m128_u64[0];
                                                                                            if (player_ped) {
                                                                                                vector_8.m128_u64[0] =
                                                                                                    get_entity_from_handle(job_entity);
                                                                                                if (get_ped_vehicle(job_entity, &wide_6))
                                                                                                    entity_3 =
                                                                                                        get_entity_from_handle(&wide_6);
                                                                                                else
                                                                                                    entity_3 = 0;
                                                                                                capture_protected_entities(
                                                                                                    buffer_1, vector_8.m128_i64[0],
                                                                                                    entity_3);
                                                                                                value_14 = vector_10.m128_u64[0];
                                                                                                value_15 = vector_10.m128_u64[0];
                                                                                                *(uint8 *)(vector_10.m128_u64[0] + 43) = 0;
                                                                                                restore_tracked_ped(value_15, value_13,
                                                                                                                    buffer_1, 0);
                                                                                                value_12 = value_14;
                                                                                                value_11 = (int)pointer_25;
                                                                                            }
                                                                                        }
                                                                                        ++value_13;
                                                                                        value_12 += 80;
                                                                                    }
                                                                                }
                                                                                warp_body_into_seat(&normalize_vector4_2, &wide_7,
                                                                                                    *((uint8 *)pointer_6 + 9) - 1);
                                                                                ++rewind_int_2f5fdc;
                                                                                --value_9;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            value_6 = *pointer_29;
                                            value_5 = 1;
                                            pointer_2 = pointer_26;
                                            value_4 = value_42;
                                            value_7 = vector_9.m128_u64[0];
                                        }
                                        if (value_4 != value_6) {
                                            value_16 = value_4;
                                            if (pointer_29 != pointer_2) {
                                                matching_record =
                                                    find_matching_record(pointer_2, (int64)&pointer_24[16 * vector_9.m128_u64[0]]);
                                                value_7 = vector_9.m128_u64[0];
                                                value_16 = matching_record;
                                            }
                                            if (value_16 >= 0)
                                                break;
                                        }
                                    LABEL_104:
                                        ++value_4;
                                    }
                                    value_42 = value_4;
                                    value_17 = value_7;
                                    value_18 = (int64)&pointer_24[16 * value_7];
                                    record_entity_2 = resolve_record_entity(value_18, &text, &wide_6);
                                    if (!record_entity_2) {
                                    LABEL_103:
                                        value_4 = value_42;
                                        pointer_2 = pointer_26;
                                        goto LABEL_104;
                                    }
                                    record_entity_3 = (uint128 *)record_entity_2;
                                    pointer_7 = &pointer_29[15 * value_17];
                                    value_40 = 0;
                                    text_2 = 0;
                                    pointer_8 = &pointer_22[16 * value_17];
                                    wide_2 = AT(uint128, value_18, 16);
                                    wide_1 = *(uint128 *)value_18;
                                    wide_4 = AT(uint128, value_18, 48);
                                    wide_3 = AT(uint128, value_18, 32);
                                    value_34 = (uint32)value_16;
                                    pointer_9 = &pointer_20[16 * (uint64)(uint32)value_16];
                                    record_entity_7 = record_entity_3;
                                    pointer_25 = pointer_7;
                                    value_19 = (uint64)*pointer_28 << 6;
                                    pointer_10 = (float *)((char *)pointer_21 + value_19 + 40);
                                    text_1 = (char *)pointer_21 + value_19;
                                    value_20 = (int64)pointer_21 + value_19 + 16;
                                    pointer_19 = (float *)((char *)pointer_21 + value_19 + 28);
                                    AT(uint128, value_20, 16) = wide_3;
                                    AT(uint128, value_20, 32) = wide_4;
                                    *(uint128 *)(value_20 - 16) = wide_1;
                                    *(uint128 *)value_20 = wide_2;
                                    for (j = -3; j; ++j) {
                                        wide_5 = LOW32(amount_3);
                                        pointer_10[j - 3] =
                                            (float)(amount_3 * (float)(*(float *)&pointer_9[j + 7] - *(float *)&pointer_8[j - 3])) +
                                            pointer_10[j - 3];
                                        pointer_10[j] =
                                            (float)(*(float *)&wide_5 * (float)(*(float *)&pointer_9[j + 10] - *(float *)&pointer_8[j])) +
                                            pointer_10[j];
                                        pointer_10[j + 3] = (float)(*(float *)&wide_5 *
                                                                    (float)(*(float *)&pointer_9[j + 13] - *(float *)&pointer_8[j + 3])) +
                                                            pointer_10[j + 3];
                                    }
                                    vector_2.m128_u64[0] = *(uint64 *)value_20;
                                    value_39 = value_5;
                                    pointer_27 = (int64 *)value_20;
                                    vector_2.m128_i32[2] = AT(uint32, value_20, 8);
                                    vector_2.m128_i32[3] = 0;
                                    pointer_11 = (double *)(record_entity_3 + 4);
                                    vector_9 = vector_2;
                                    *(double *)vector_2.m128_u64 = get_entity_position((int64)(record_entity_3 + 4));
                                    vector_1 = v_subps(vector_9, vector_2);
                                    *(double *)vector_1.m128_u64 =
                                        dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
                                    value_21 = AT(uint8, value_18, 62);
                                    if (rewind_data_244870[value_21 == 2] > vector_1.m128_f32[0]) {
                                        amount_2 = vector_1.m128_f32[0];
                                        *(double *)vector_1.m128_u64 = unpack_packed_rotation(value_18);
                                        vector_10 = vector_1;
                                        *(double *)vector_1.m128_u64 = unpack_packed_rotation(pointer_9);
                                        vector_8 = vector_1;
                                        if (amount_2 >= 0.000001 || get_vector_length(pointer_19) >= 0.02 ||
                                            get_vector_length(pointer_10) >= 0.02)
                                            LOW8(matching_record_2) = 0;
                                        else
                                            matching_record_2 =
                                                (uint32)find_matching_record(
                                                    (uint32 *)(rewind_vehicle_list +
                                                               4432LL * *(uint32 *)((char *)0x148F2CLL + rewind_vehicle_list) + 1338464),
                                                    value_18) >>
                                                31;
                                        if (value_21 == 4) {
                                            for (k = 0; k != 3; ++k) {
                                                vector_6 = vector_10;
                                                vector_9.m128_i32[0] = *(int32 *)((char *)vector_6.m128_i32 + ((4 * (uint8)k) & 0xC));
                                                vector_5 = vector_8;
                                                vector_1 = (Vec128) * (uint32 *)((char *)vector_5.m128_u32 + ((4 * (uint8)k) & 0xC));
                                                *(double *)vector_1.m128_u64 =
                                                    AS(double, wrap_angle_delta(AS(vec_f4, vector_1.m128_f32[0] - vector_9.m128_f32[0])));
                                                *(double *)vector_1.m128_u64 =
                                                    AS(double, wrap_angle_delta(AS(vec_f4, (float)(vector_1.m128_f32[0] * amount_3) +
                                                                                               vector_9.m128_f32[0])));
                                                *((uint32 *)buffer_1 + k) = vector_1.m128_i32[0];
                                            }
                                            if ((uint8)matching_record_2)
                                                goto LABEL_102;
                                            set_entity_coords_direct(&wide_6, pointer_27);
                                            call_native_with_position(NATIVE_SET_ENTITY_ROTATION, &wide_6, 6, (int64 *)buffer_1, 2, 1);
                                            set_entity_velocity_vector(&wide_6, &text_2);
                                            call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &wide_6, 4, &text_2, 0, 0);
                                            ++rewind_int_2f5d80;
                                        } else {
                                            vector_1 = vector_10;
                                            slerp_quaternions(AS(vec_f4, *(double *)vector_10.m128_u64),
                                                              AS(vec_f4, *(double *)vector_8.m128_u64), AS(vec_f4, amount_3));
                                            if ((uint8)matching_record_2) {
                                                vector_10 = vector_1;
                                                get_entity_rotation_quaternion(pointer_11);
                                                dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_10.m128_u64),
                                                                                  AS(vec_f4, *(double *)vector_1.m128_u64));
                                                value_22 = AS_FLOAT(LOW32(dot_product_4d_2) & vector_7.m128_i32[0]) <= 0.99999899;
                                                vector_1 = vector_10;
                                                if (!value_22)
                                                    goto LABEL_102;
                                            }
                                            normalize_vector4_2 = vector_1;
                                            if (value_21 == 3) {
                                                set_entity_pose(record_entity_7, pointer_27, &normalize_vector4_2);
                                                set_entity_velocity_vector(&wide_6, &text_2);
                                                ++rewind_int_2f5d84;
                                            } else {
                                                vector_10 = vector_1;
                                                if (!(uint32)get_recent_vehicle_rank(record_entity_7)) {
                                                    value_23 = value_35;
                                                    value_24 = value_35;
                                                    if (!value_35)
                                                        value_24 = text;
                                                    pointer_12 = (double *)(value_24 + 64);
                                                    *(double *)vector_1.m128_u64 = get_entity_position(pointer_12);
                                                    vector_8 = vector_1;
                                                    vector_1 = v_subps(vector_1, vector_9);
                                                    *(double *)vector_1.m128_u64 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64),
                                                                                                  AS(vec_f4, *(double *)vector_1.m128_u64));
                                                    if (vector_1.m128_f32[0] <= 400.0) {
                                                        DWORD2(wide_7) = -1082969293;
                                                        value_41 = 1064514355;
                                                        *(uint64 *)&wide_7 = 0xBEA3D70ABEA3D70ALL;
                                                        text_3 = 0x3EA3D70A3EA3D70ALL;
                                                        if (value_23) {
                                                            if (!(uint32)read_bounds_with_height_check(value_23, &wide_7, &text_3))
                                                                goto LABEL_102;
                                                        }
                                                        get_entity_rotation_quaternion(pointer_12);
                                                        vector_1.m128_u64[1] = vector_8.m128_u64[1];
                                                        build_oriented_box(buffer_1, &wide_7, &text_3,
                                                                           AS(vec_f4, *(double *)vector_8.m128_u64),
                                                                           AS(vec_f4, *(double *)vector_1.m128_u64));
                                                        if (!(uint32)read_bounds_with_height_check(record_entity_7, &wide_7, &text_3))
                                                            goto LABEL_102;
                                                        value_30 = vector_9.m128_u64[1];
                                                        build_oriented_box(job_entity, &wide_7, &text_3,
                                                                           AS(vec_f4, *(double *)vector_9.m128_u64),
                                                                           AS(vec_f4, *(double *)vector_10.m128_u64));
                                                        *(double *)vector_1.m128_u64 = sweep_box_against_box(buffer_1, job_entity);
                                                        vector_3 = vector_1;
                                                        vector_1.m128_u64[1] = 0;
                                                        if (vector_3.m128_f32[0] > 0.0) {
                                                            vector_9.m128_i32[0] = vector_1.m128_i32[0];
                                                            *(double *)vector_1.m128_u64 = get_entity_position(pointer_11);
                                                            vector_10 = vector_1;
                                                            get_entity_rotation_quaternion(pointer_11);
                                                            vector_1.m128_u64[1] = vector_10.m128_u64[1];
                                                            build_oriented_box(job_entity, &wide_7, &text_3,
                                                                               AS(vec_f4, *(double *)vector_10.m128_u64),
                                                                               AS(vec_f4, *(double *)vector_1.m128_u64));
                                                            *(double *)vector_1.m128_u64 = sweep_box_against_box(buffer_1, job_entity);
                                                            if (vector_9.m128_f32[0] > (float)(vector_1.m128_f32[0] + 0.050000001))
                                                                goto LABEL_102;
                                                        }
                                                    }
                                                }
                                                record_entity_4 = record_entity_7;
                                                build_world_matrix(record_entity_7, (float *)pointer_27, (uint64 *)&normalize_vector4_2,
                                                                   buffer_1);
                                                apply_vehicle_transform_and_speed(record_entity_4, &wide_6, buffer_1, &text_2, &text_2);
                                                value_25 = 15LL * *pointer_28;
                                                vector_10.m128_u64[0] = (uint64)&pointer_23[value_25];
                                                value_26 = AT(uint8, value_18, 63);
                                                if (value_26 != *((uint8 *)pointer_9 + 63))
                                                    value_26 = 0;
                                                value_27 = value_38 + value_25 * 4;
                                                value_28 = 0;
                                                pointer_13 = &pointer_26[15 * value_34];
                                                text_1[63] = value_26;
                                                value_29 = 2 * (uint32)value_26;
                                                vector_8.m128_u64[0] = value_26;
                                                while (value_29 != value_28) {
                                                    pointer_14 = pointer_25;
                                                    amount_1 = (float)*(int16 *)((char *)pointer_13 + value_28 + 3128);
                                                    vector_9.m128_f32[0] =
                                                        (float)*(int16 *)((char *)pointer_25 + value_28 + 3128) * 0.00012207031;
                                                    wrap_angle_delta_2 =
                                                        AS(double, wrap_angle_delta(AS(vec_f4, (float)(0.00012207031 * amount_1) -
                                                                                                   vector_9.m128_f32[0])));
                                                    wrap_angle_delta_3 =
                                                        AS(double,
                                                           wrap_angle_delta(AS(vec_f4, (float)(*(float *)&wrap_angle_delta_2 * amount_3) +
                                                                                           vector_9.m128_f32[0])));
                                                    *(uint16 *)(value_27 + value_28 + 1341592) =
                                                        (int)(float)(*(float *)&wrap_angle_delta_3 * 8192.0);
                                                    vector_1 = (Vec128)pointer_14[value_28 / 2 + 772];
                                                    *(float *)(value_27 + 2 * value_28 + 1341552) =
                                                        (float)((float)(*(float *)&pointer_13[value_28 / 2 + 772] - vector_1.m128_f32[0]) *
                                                                amount_3) +
                                                        vector_1.m128_f32[0];
                                                    value_28 += 2LL;
                                                }
                                                apply_recorded_wheel_state(record_entity_7, vector_10.m128_i64[0], vector_8.m128_u32[0], 0);
                                                ++rewind_int_2f5d88;
                                            }
                                        }
                                        ++*pointer_28;
                                    }
                                LABEL_102:
                                    value_5 = value_39;
                                    goto LABEL_103;
                                }
                            }
                        }
                    LABEL_111:
                        pointer_15 = (uint32 *)value_37;
                        value_31 = 0;
                        value_32 = value_37 + 16;
                        value_33 = value_37 + 3088;
                        while (value_31 < *pointer_15) {
                            if ((int)find_matching_record(pointer_28, value_32) < 0) {
                                record_entity_5 = resolve_record_entity(value_32, &text, buffer_1);
                                if (record_entity_5) {
                                    record_entity_6 = record_entity_5;
                                    *(double *)vector_1.m128_u64 = get_entity_position(record_entity_5 + 64);
                                    vector_4.m128_u64[0] = AT(uint64, value_32, 16);
                                    vector_4.m128_i32[2] = AT(uint32, value_32, 24);
                                    vector_4.m128_i32[3] = 0;
                                    vector_1 = v_subps(vector_1, vector_4);
                                    *(double *)vector_1.m128_u64 =
                                        dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
                                    if (rewind_data_244870[AT(uint8, value_32, 62) == 2] > vector_1.m128_f32[0]) {
                                        set_entity_velocity_vector(buffer_1, value_32 + 28);
                                        if (AT(uint8, value_32, 62) != 3) {
                                            call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, buffer_1, 4,
                                                                      (int64 *)(value_32 + 40), 0, 0);
                                            if (AT(uint8, value_32, 62) == 2)
                                                apply_recorded_wheel_state(record_entity_6, value_33, AT(uint8, value_32, 63), 1);
                                        }
                                    }
                                }
                            }
                            pointer_15 = (uint32 *)value_37;
                            ++value_31;
                            value_32 += 64;
                            value_33 += 60;
                        }
                        pointer_16 = pointer_28;
                        *((uint8 *)0x148F2CLL + current_rewind_vehicle_list) ^= 1u;
                        return *pointer_16;
                    }
                }
            }
        }
    }
    return value_1;
}

// Walks the history ring backwards and drops entries newer than the given time.
void unwind_history_to_time(uint64 arg_1) {
    uint32 value_1, value_9, value_10, value_11, value_16;
    int value_2, value_13;
    int64 value_3, value_4, value_5, value_6, value_7, value_8, value_12, value_14, current_rewind_history_data_2;
    uint64 value_15;
    uint32 *current_rewind_history_data;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    current_rewind_history_data = (uint32 *)rewind_history_data;
    value_1 = 0;
    value_2 = AT(uint32, rewind_history_data, 1456300);
    value_3 = rewind_history_data + 347904;
    value_4 = rewind_history_data + 397056;
    current_rewind_history_data_2 = rewind_history_data;
    value_15 = arg_1;
    value_14 = rewind_history_data + 347904;
    while (value_2) {
        value_5 = 24LL * (((uint16)value_2 + (uint16) * (uint32 *)((char *)0x1638A8LL + (uint64)current_rewind_history_data) - 1) & 0x7FF);
        if (AT(uint64, value_3, value_5) <= arg_1)
            break;
        value_6 = value_3 + value_5;
        value_7 = AT(uint8, value_6, 18);
        if (value_7 == 32) {
            value_8 = AT(uint32, value_6, 12);
            value_1 = *(uint32 *)(value_4 + 4 * value_8);
        } else {
            pointer_1 = &current_rewind_history_data[2718 * (value_7 & 0x1F)];
            if (pointer_1[4] == AT(uint32, value_6, 8)) {
                pointer_2 = pointer_1 + 54;
                value_9 = 0;
                value_16 = value_1;
                pointer_3 = &current_rewind_history_data[2718 * (value_7 & 0x1F)];
                while (1) {
                    value_10 = AT(uint16, value_6, 16);
                    value_8 = AT(uint32, value_6, 12);
                    if (value_9 >= value_10)
                        break;
                    value_11 = *(uint32 *)(value_4 + 4LL * (value_9 + AT(uint32, value_6, 12)));
                    value_12 = (uint16)value_11;
                    value_11 >>= 16;
                    memcpy(&pointer_2[value_12], (char *)(value_4 + 4 * value_8 + 4LL * value_9 + 4), 4 * value_11);
                    value_9 += value_11 + 1;
                }
                value_13 = *(uint32 *)(value_4 + 4 * value_8) & 0xFFFE;
                value_3 = value_14;
                *((uint8 *)pointer_3 + 39) = 1;
                if ((uint16)value_10 > 3u || value_13 != 358) {
                    *((uint8 *)pointer_3 + 29) = 1;
                    *((uint8 *)pointer_3 + 43) = 0;
                    *(uint16 *)((char *)pointer_3 + 41) = 256;
                    *((uint16 *)pointer_3 + 18) = 0;
                    pointer_3[8] = 90;
                }
                current_rewind_history_data = (uint32 *)current_rewind_history_data_2;
                arg_1 = value_15;
                value_1 = value_16;
            } else {
                LOW32(value_8) = AT(uint32, value_6, 12);
            }
        }
        value_2 = current_rewind_history_data[364075] - 1;
        current_rewind_history_data[364075] = value_2;
        current_rewind_history_data[364076] = value_8;
    }
    if (value_1) {
        current_rewind_history_data[373814] = value_1;
        flag_records_newer_than(value_1);
    }
}

// ============================================================================
//  Choosing Entities
// ============================================================================

// Stores the player, its partner entity and two native handles to be left alone.
uint64 *capture_protected_entities(uint64 *pointer_1, int64 entity, int64 entity_2) {
    uint64 buffer_1[4];
    uint64 buffer_2[10];

    memset(buffer_1, 0, sizeof(buffer_1));
    memset(buffer_2, 0, 32);
    call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)buffer_1);
    call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)buffer_2);
    *pointer_1 = entity;
    pointer_1[1] = entity_2;
    pointer_1[2] = get_entity_from_handle(buffer_1);
    pointer_1[3] = get_entity_from_handle(buffer_2);
    return pointer_1;
}

// Probably: tests whether a record's population type is 3 or higher.
int64 is_tracked_entity_persistent(int64 arg_1) {
    return AT(uint8, arg_1, 27) >= 3u;
}

// Finds the live entity of a record and checks it is still the same one.
int64 resolve_tracked_entity(int64 arg_1, int64 text, int64 text_2) {
    uint64 ped;
    int64 ped_2, result;
    int is_in_spawned_list_2, value_1;
    uint32 buffer_1[9];

    value_1 = 0;
    ped = get_ped_by_pool_index(AT(uint32, arg_1, 8) & 0x1FFFF);
    if (!ped)
        return 0;
    ped_2 = ped;
    if (AT(uint32, ped, 156) != AT(uint32, arg_1, 8) || !(uint32)get_pool_handle_of_pointer(GAME_E0ECE80, ped, buffer_1) ||
        buffer_1[0] != AT(uint32, arg_1, 12) || get_entity_model_hash(ped_2) != *(uint64 *)arg_1 ||
        !(uint32)is_entity_trackable(ped_2, (uint64 *)text) ||
        (uint8)get_entity_population_type(ped_2) <= 4u && !(uint32)is_ped_safe_to_use(ped_2)) {
        return 0;
    }
    if (!(uint32)get_entity_handle_limited(ped_2, text_2, &value_1) || get_entity_from_handle((uint64 *)text_2) != ped_2 ||
        is_held_entity((uint64 *)text_2))
        return 0;
    is_in_spawned_list_2 = is_in_spawned_list(text_2);
    result = 0;
    if (!is_in_spawned_list_2)
        return ped_2;
    return result;
}

// Checks an entity is not the player or otherwise excluded from rewind.
int64 is_entity_trackable(int64 ped, uint64 *pointer_1) {
    uint32 value_1;

    value_1 = 0;
    if (ped != *pointer_1 && ped != pointer_1[2] && !has_entity_component_bit(ped) && !(uint32)get_story_character_kind(ped) &&
        !(uint32)is_entity_in_attach_list(ped))
        return (uint32)is_entity_owned_by_online(ped) ^ 1;
    return value_1;
}

// Probably: combines two entity values and returns the larger or -1.
int64 get_entity_recording_id(int64 text) {
    int is_entity_on_native_check_2, wanted_level, value_1, value_2;
    uint32 police_incident_id;
    int64 result;

    is_entity_on_native_check_2 = is_entity_on_native_check((int128 *)text);
    police_incident_id = get_police_incident_id(is_entity_on_native_check_2);
    wanted_level = get_wanted_level((int128 *)text);
    value_1 = ~is_entity_on_native_check_2;
    if ((int)police_incident_id <= wanted_level)
        police_incident_id = wanted_level;
    value_2 = wanted_level | value_1;
    result = -1;
    if (value_2)
        return police_incident_id;
    return result;
}

// Keeps the four most recently used vehicles at the front of a list.
char remember_recent_vehicle(int64 typed_pool_entry) {
    int64 current_rewind_vehicle_list, i, value_3;
    int recent_vehicle_rank, value_2;
    int is_live_vehicle_pointer_2;
    bool value_1;

    HIGH32(value_3) = 0;
    current_rewind_vehicle_list = rewind_vehicle_list;
    recent_vehicle_rank = get_recent_vehicle_rank(typed_pool_entry);
    LOW8(is_live_vehicle_pointer_2) = recent_vehicle_rank == 1;
    if (recent_vehicle_rank != 1 && typed_pool_entry != 0) {
        is_live_vehicle_pointer_2 = is_live_vehicle_pointer(typed_pool_entry, (int64)&value_3 + 4);
        if (is_live_vehicle_pointer_2) {
            value_1 = recent_vehicle_rank == 0;
            value_2 = recent_vehicle_rank - 1;
            LOW32(value_3) = AT(uint32, typed_pool_entry, 156);
            LOW32(i) = 3;
            if (!value_1)
                LOW32(i) = value_2;
            for (i = (int)i;; *(uint64 *)((char *)0x148F38LL + 8 * i + current_rewind_vehicle_list) =
                                  *(uint64 *)(current_rewind_vehicle_list + 8 * i + 1347376)) {
                value_1 = i-- == 0;
                if (value_1)
                    break;
            }
            LOW8(is_live_vehicle_pointer_2) = value_3;
            AT(uint64, current_rewind_vehicle_list, 1347376) = value_3;
        }
    }
    return is_live_vehicle_pointer_2;
}

// Scans a pool and picks the nearest suitable entities to record.
void collect_entities_to_record(int64 arg_1, uint32 arg_2, int64 entity_position, int64 arg_3, uint32 *pointer_1, float amount_1) {
    int value_1, value_4, recent_vehicle_rank, value_7, value_8, value_10, value_13, value_14, value_19, value_21, ped_task_list_2,
        value_29, value_33, value_34;
    int value_39;
    uint32 value_2, value_3, value_6, j, vehicle_seat_occupant, value_28, value_30, value_36;
    uint64 value_5, typed_pool_entry, value_15, typed_pool_entry_3, value_20, value_25, ped, ped_2, value_35, value_37;
    float amount_2, squared_distance_to_entity, amount_3, amount_4, dot_product_4d_2;
    int64 typed_pool_entry_2, value_9, k, value_11, value_12, current_rewind_vehicle_list, value_16, value_17,
        current_rewind_vehicle_list_2, value_18, typed_pool_entry_4, entity_model_hash, text, value_23;
    int64 value_24, ped_task_list, i, value_26, value_27, value_31, value_32, current_rewind_vehicle_list_3, value_38;
    int128 wide_1, sanitize_float_2, tracked_entity_slot, wide_2, sanitize_float_5;
    char value_22;
    Vec128 sanitize_float_3, sanitize_float_4;
    uint32 *pointer_2;
    uint64 *entity_pool;
    uint32 *pointer_3;
    char *text_1;
    float *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint64 buffer_1[36];
    Vec128 model_hash[5];
    uint64 *pointer_8;
    float *pointer_9;
    float *entity_position_2;
    uint32 *pointer_10;
    uint64 *entity_pool_2;
    uint32 *pointer_11;
    uint32 *pointer_12;

    pointer_12 = pointer_1;
    pointer_8 = (uint64 *)arg_3;
    entity_position_2 = (float *)entity_position;
    *(float *)&value_37 = amount_1;
    current_rewind_vehicle_list_3 = rewind_vehicle_list;
    entity_pool_2 = get_entity_pool_by_type(arg_1, &value_30);
    if (value_30) {
        value_38 = arg_2;
        value_1 = 0;
        value_2 = value_30;
        pointer_2 = 0;
        value_3 = 0;
        value_39 = arg_1;
        if ((uint32)arg_1 == 4) {
            value_3 = AT(uint32, current_rewind_vehicle_list_3, 1347368);
            pointer_2 = (uint32 *)(*(uint32 *)((char *)0x148F04LL + current_rewind_vehicle_list_3) % value_30);
            value_2 = (value_30 >> 3) + (uint32)pointer_2 + 1;
            if (value_2 >= value_30)
                value_2 = value_30;
        }
        value_36 = value_2;
        pointer_10 = pointer_2;
        value_4 = value_39;
        value_5 = 0;
        LOW32(pointer_9) = value_30;
        value_35 = (uint32)pointer_2 - value_3;
        *(uint64 *)&wide_2 = value_3 + value_2 - (uint32)pointer_2;
        value_34 = value_38 - 1;
        amount_2 = *(float *)&value_37 * *(float *)&value_37;
        value_31 = (uint32)value_38;
        value_32 = (uint32)value_38 - 1LL;
        value_37 = value_3;
        *(float *)&pointer_11 = amount_2;
        while (1) {
            if (value_5 == (uint64)wide_2) {
                value_14 = value_39;
                if (value_39 == 4) {
                    current_rewind_vehicle_list = current_rewind_vehicle_list_3;
                    *(uint32 *)((char *)0x148F04LL + current_rewind_vehicle_list_3) = value_36;
                    AT(uint32, current_rewind_vehicle_list, 1347368) = 0;
                    value_29 = 1;
                } else {
                    value_29 = 2;
                }
                LOW32(wide_1) = 0x7FFFFFFF;
                DWORD1(wide_1) = 0x7FFFFFFF;
                DWORD2(wide_1) = 0x7FFFFFFF;
                HIGH32(wide_1) = 0x7FFFFFFF;
                value_33 = value_29;
                pointer_11 = pointer_12 + 4;
                value_15 = value_1 & (uint32) ~(value_1 >> 31);
                value_16 = 0;
                pointer_10 = pointer_12 + 1012;
                value_35 = (uint64)(pointer_12 + 782);
                value_37 = value_15;
                wide_2 = wide_1;
                while (2) {
                    if (value_16 == value_37)
                        return;
                    value_17 = LOW32(buffer_1[value_16]);
                    if (value_14 == 4) {
                        current_rewind_vehicle_list_2 = current_rewind_vehicle_list_3;
                        value_18 = AT(uint32, current_rewind_vehicle_list_3, 1347368);
                        AT(uint32, current_rewind_vehicle_list_3, 1347368) = value_18 + 1;
                        *(uint32 *)(current_rewind_vehicle_list_2 + 4 * value_18 + 1347336) = value_17;
                    }
                    typed_pool_entry_3 = get_typed_pool_entry(entity_pool_2, value_17, value_14);
                    if (typed_pool_entry_3) {
                        typed_pool_entry_4 = typed_pool_entry_3;
                        value_19 = *(uint32 *)(entity_pool_2[4] + 4 * value_17);
                        if (value_19 == HIGH32(buffer_1[value_16])) {
                            if ((uint32)can_capture_entity(typed_pool_entry_3, &tracked_entity_slot, &value_33)) {
                                value_20 = (uint64)*pointer_12 << 6;
                                entity_model_hash = get_entity_model_hash(typed_pool_entry_4);
                                pointer_3 = pointer_11;
                                value_21 = AT(uint32, typed_pool_entry_4, 156);
                                value_22 = AT(uint8, typed_pool_entry_4, 48);
                                sanitize_float_2 = 0u;
                                text = (int64)pointer_11 + value_20 + 16;
                                *(uint64 *)(text - 16) = entity_model_hash;
                                *(uint32 *)(text - 8) = value_19;
                                *(uint32 *)(text - 4) = value_21;
                                value_23 = (int64)pointer_3 + value_20 + 40;
                                *(uint128 *)(value_23 - 24) = 0u;
                                *(uint128 *)(value_23 - 24 + 16) = 0u;
                                *(uint128 *)(value_23 - 12) = 0u;
                                *(uint128 *)(value_23 - 12 + 16) = 0u;
                                AT(uint16, value_23, 20) = value_17;
                                AT(uint8, value_23, 22) = value_22;
                                *(uint64 *)&sanitize_float_5 = (char *)pointer_3 + value_20 + 28;
                                AT(uint8, value_23, 23) = 0;
                                get_entity_coords_3d(typed_pool_entry_4, text);
                                value_24 = 0;
                                if (*((uint8 *)pointer_3 + value_20 + 62) != 3)
                                    value_24 = (int64)pointer_3 + value_20 + 40;
                                if (read_entity_position_velocity(&tracked_entity_slot, sanitize_float_5, value_24)) {
                                    text_1 = (char *)pointer_11 + value_20;
                                    if (text_1[62] == 4) {
                                        call_native_vector_result(NATIVE_GET_ENTITY_ROTATION, &tracked_entity_slot, 2, model_hash);
                                        *((uint64 *)&sanitize_float_2 + 1) = 0;
                                        sanitize_float_3 = v_blendps((Vec128)0, model_hash[0], 7);
                                    LABEL_55:
                                        for (i = 0; i != 4; ++i) {
                                            sanitize_float_4 = sanitize_float_3;
                                            sanitize_float_2 = sanitize_float_4.m128_u32[i & 3];
                                            if (AS_FLOAT(sanitize_float_2 & wide_2) > 3.142)
                                                goto LABEL_82;
                                            *(uint16 *)&text_1[2 * i + 52] = (int)(float)(*(float *)&sanitize_float_2 * 8192.0);
                                        }
                                        if (text_1[62] == 2) {
                                            ped_task_list_2 = copy_ped_task_list(typed_pool_entry_4, model_hash);
                                            ped_task_list = (uint32)ped_task_list_2;
                                            LOW32(value_38) = ped_task_list_2;
                                            pointer_4 = 0;
                                            entity_position_2 = (float *)(2LL * (uint32)ped_task_list_2 - 2);
                                            pointer_9 = (float *)(2 * (ped_task_list_2 & (uint32) ~(ped_task_list_2 >> 31)));
                                            while (pointer_9 != pointer_4) {
                                                value_25 = *(uint64 *)((char *)model_hash[0].m128_u64 + 4 * (uint64)pointer_4);
                                                value_26 = AT(uint64, value_25, 4488);
                                                *(double *)&sanitize_float_2 = ((int128 (*)())sanitize_float)(value_25 + 4736);
                                                sanitize_float_5 = sanitize_float_2;
                                                if ((uint32)is_valid_pointer(value_26)) {
                                                    *(double *)&sanitize_float_2 = ((int128 (*)())sanitize_float)(value_26 + 20);
                                                } else {
                                                    LOW32(sanitize_float_2) = 0;
                                                    *((uint64 *)&sanitize_float_2 + 1) = 0;
                                                }
                                                if (AS_FLOAT(sanitize_float_5 & 0x7FFFFFFF) > 3.142 ||
                                                    AS_FLOAT(sanitize_float_2 & 0x7FFFFFFF) >= 2000.0)
                                                    break;
                                                pointer_5 = (uint32 *)(value_35 + 60LL * *pointer_12);
                                                *(uint16 *)((char *)pointer_5 + (uint64)pointer_4) =
                                                    (int)(float)(*(float *)&sanitize_float_5 * 8192.0);
                                                *(uint32 *)((char *)pointer_5 + 2 * (uint64)pointer_4 - 40) = sanitize_float_2;
                                                if (entity_position_2 == pointer_4)
                                                    text_1[63] = value_38;
                                                pointer_4 = (float *)((char *)pointer_4 + 2);
                                            }
                                        }
                                        for (j = 0; text_1[62] == 2 && j <= 0xF && pointer_12[3] < 0x20; ++j) {
                                            vehicle_seat_occupant = get_vehicle_seat_occupant(typed_pool_entry_4, j, ped_task_list);
                                            if (vehicle_seat_occupant != 0x1FFFF) {
                                                ped = get_ped_by_pool_index(vehicle_seat_occupant);
                                                if (ped) {
                                                    ped_2 = ped;
                                                    if (ped != read_game_global_pointer(GAME_E0DBCB0) &&
                                                        (uint32)get_pool_handle_of_pointer(GAME_E0ECE80, ped_2, model_hash) &&
                                                        (uint32)is_ped_in_distant_fragment_state(ped_2)) {
                                                        pointer_6 = pointer_12;
                                                        pointer_7 = pointer_10;
                                                        value_27 = pointer_12[3];
                                                        value_28 = value_27 + 1;
                                                        value_27 *= 12;
                                                        pointer_12[3] = value_28;
                                                        ped_task_list = model_hash[0].m128_u32[0];
                                                        LOW8(pointer_6) = *(uint8 *)pointer_6;
                                                        *(uint32 *)((char *)pointer_7 + value_27) = AT(uint32, ped_2, 156);
                                                        *(uint32 *)((char *)pointer_7 + value_27 + 4) = ped_task_list;
                                                        *((uint8 *)pointer_7 + value_27 + 8) = (uint8)pointer_6;
                                                        *((uint8 *)pointer_7 + value_27 + 9) = j;
                                                        *(uint16 *)((char *)pointer_7 + value_27 + 10) = 0;
                                                    }
                                                }
                                            }
                                        }
                                        ++*pointer_12;
                                    } else {
                                        get_entity_rotation_quaternion((double *)(typed_pool_entry_4 + 64));
                                        sanitize_float_5 = 0u;
                                        dot_product_4d_2 = dot_product_4d(AS(vec_f4, 0.0), AS(vec_f4, 0.0));
                                        sanitize_float_3 = (Vec128)sanitize_float_5;
                                        if (dot_product_4d_2 > 0.98000002 && dot_product_4d_2 < 1.02)
                                            goto LABEL_55;
                                    }
                                }
                            }
                        LABEL_82:
                            value_14 = value_39;
                        }
                    }
                    ++value_16;
                    continue;
                }
            }
            if (value_5 >= value_37)
                break;
            value_6 = *(uint32 *)(current_rewind_vehicle_list_3 + 4 * value_5 + 1347336);
            if (value_6 < (uint32)pointer_9 && (value_6 < (uint32)pointer_10 || value_6 >= value_36))
                goto LABEL_13;
        LABEL_36:
            ++value_5;
        }
        value_6 = value_35 + value_5;
    LABEL_13:
        typed_pool_entry = get_typed_pool_entry(entity_pool_2, value_6, value_4);
        if (!typed_pool_entry)
            goto LABEL_36;
        typed_pool_entry_2 = typed_pool_entry;
        squared_distance_to_entity = get_squared_distance_to_entity(typed_pool_entry, entity_position_2, model_hash[0].m128_f32);
        if (value_4 == 2 && squared_distance_to_entity < 40000.0) {
            *(float *)&sanitize_float_5 = squared_distance_to_entity;
            recent_vehicle_rank = get_recent_vehicle_rank(typed_pool_entry_2);
            squared_distance_to_entity = *(float *)&sanitize_float_5;
            if (recent_vehicle_rank)
                squared_distance_to_entity = (float)(recent_vehicle_rank - 9);
        }
        if (*(float *)&pointer_11 > squared_distance_to_entity) {
            value_7 = value_38;
            if (value_1 == (uint32)value_38) {
                if (squared_distance_to_entity < 0.25 && value_39 == 4)
                    goto LABEL_35;
                value_7 = value_38;
                if (squared_distance_to_entity >= *((float *)&buffer_1[23] + value_31 + 1))
                    goto LABEL_35;
                goto LABEL_25;
            }
            if (value_39 != 4 || squared_distance_to_entity >= 0.25) {
            LABEL_25:
                *(float *)&sanitize_float_5 = squared_distance_to_entity;
                if ((uint32)is_entity_recordable(typed_pool_entry_2, pointer_8)) {
                    value_8 = value_34;
                    amount_3 = *(float *)&sanitize_float_5;
                    value_9 = value_1;
                    value_7 = value_1 + (value_1 < (int)value_38);
                    if (value_1 < value_34)
                        value_8 = value_1;
                    if (value_32 < value_1)
                        value_9 = value_32;
                    value_10 = value_9 - value_8;
                    for (k = value_9; k-- != 0; value_9 = k) {
                        amount_4 = *((float *)&buffer_1[24] + k);
                        if (amount_4 <= amount_3) {
                            value_10 = value_9;
                            break;
                        }
                        value_11 = buffer_1[k];
                        *((float *)&buffer_1[24] + value_9) = amount_4;
                        buffer_1[value_9] = value_11;
                    }
                    entity_pool = entity_pool_2;
                    value_12 = value_10;
                    LOW32(buffer_1[value_10]) = value_6;
                    value_13 = *(uint32 *)(entity_pool[4] + 4LL * value_6);
                    *((float *)&buffer_1[24] + value_12) = amount_3;
                    HIGH32(buffer_1[value_12]) = value_13;
                    goto LABEL_35;
                }
            }
        }
        value_7 = value_1;
    LABEL_35:
        value_1 = value_7;
        goto LABEL_36;
    }
}

// Returns the 1-4 position of an entity in the recent vehicle list or 0.
int64 get_recent_vehicle_rank(int64 typed_pool_entry) {
    uint32 value_1;
    int64 i;
    uint32 buffer_1[5];

    value_1 = 0;
    if (typed_pool_entry && is_live_vehicle_pointer(typed_pool_entry, buffer_1)) {
        value_1 = 0;
        for (i = 0; i != 4; ++i) {
            if (*(uint32 *)(rewind_vehicle_list + 8 * i + 1347376) == AT(uint32, typed_pool_entry, 156) &&
                *(uint32 *)((char *)0x148F34LL + 8 * i + rewind_vehicle_list) == buffer_1[0])
                return (uint32)(i + 1);
        }
    }
    return value_1;
}

// Decides whether a ped or vehicle may be recorded for rewind. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 is_entity_recordable(int64 typed_pool_entry, uint64 *pointer_1) {
    int64 value_1, value_2, value_3, game_global_pointer, j, pool_object_slot;
    uint32 i, vehicle_seat_occupant, value_4, pool_used_size;
    uint64 ped;
    int ped_task_info_value;
    int buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    buffer_1[0] = HIGH32(value_1);
    LOW32(value_2) = 0;
    if (get_entity_model_hash(typed_pool_entry) && typed_pool_entry != *pointer_1 && typed_pool_entry != pointer_1[2] &&
        (uint32)is_valid_pointer(AT(uint64, typed_pool_entry, 56))) {
        if (AT(uint8, typed_pool_entry, 48) == 2) {
            if ((uint32)get_recent_vehicle_rank(typed_pool_entry)) {
                if (is_automobile_entity((int64 *)typed_pool_entry) && (uint32)can_vehicle_take_damage_state(typed_pool_entry))
                    LOW32(value_2) = get_carried_or_linked_ped(typed_pool_entry) == 0;
            } else if ((uint32)can_control_entity(typed_pool_entry) && !(uint32)is_entity_owned_by_online(typed_pool_entry) &&
                       is_automobile_entity((int64 *)typed_pool_entry) && (uint32)can_vehicle_take_damage_state(typed_pool_entry) &&
                       !(uint32)get_ped_exclusion_reason(typed_pool_entry) && !get_carried_or_linked_ped(typed_pool_entry)) {
                for (i = 0; i != 16; ++i) {
                    vehicle_seat_occupant = get_vehicle_seat_occupant(typed_pool_entry, i, value_3);
                    if (vehicle_seat_occupant != 0x1FFFF) {
                        ped = get_ped_by_pool_index(vehicle_seat_occupant);
                        if (!(uint32)is_ped_recordable(ped, pointer_1)) {
                            game_global_pointer = read_game_global_pointer(GAME_B4F6398);
                            LOW32(value_2) = 0;
                            if (!ped || !game_global_pointer || *(uint8 *)(game_global_pointer + (AT(uint32, ped, 156) & 0x1FFFF)) < 5u ||
                                is_entity_type_state_three(ped) || has_entity_component_bit(ped) || (uint32)get_story_character_kind(ped) ||
                                (uint32)is_entity_in_attach_list(ped) || ped == *pointer_1 || ped == pointer_1[2]) {
                                return (uint32)value_2;
                            }
                        }
                    }
                }
                LOW32(value_2) = 1;
            }
        } else if (!is_entity_type_state_three(typed_pool_entry) && !has_entity_component_bit(typed_pool_entry)) {
            if (AT(uint8, typed_pool_entry, 48) == 3) {
                if ((uint32)is_ped_recordable(typed_pool_entry, pointer_1)) {
                    if ((uint32)is_human_ped(typed_pool_entry)) {
                        LOW32(value_2) = 0;
                        if (!(uint32)get_ped_protection_reason(typed_pool_entry, 0) &&
                            !(uint32)is_ped_in_distant_fragment_state(typed_pool_entry) && (uint32)can_control_entity(typed_pool_entry))
                            LOW32(value_2) = !is_entity_still_tracked(AT(uint32, typed_pool_entry, 156));
                    }
                }
            } else {
                buffer_1[0] = 0;
                LOW32(value_2) = 0;
                if ((uint32)can_control_entity(typed_pool_entry)) {
                    if (rewind_history_data) {
                        for (j = 0; j != 10240; j += 80) {
                            if (*(uint64 *)(rewind_history_data + j + 1498344) &&
                                *(uint32 *)(rewind_history_data + j + 1498352) == AT(uint32, typed_pool_entry, 156)) {
                                LOW32(value_2) = 0;
                                return (uint32)value_2;
                            }
                        }
                    }
                    if (!(uint32)is_entity_owned_by_online(typed_pool_entry) && !(uint8)get_ped_movement_bits(typed_pool_entry) &&
                        !game_7DBE80(AT(uint32, typed_pool_entry, 156))) {
                        ped_task_info_value = get_ped_task_info_value(typed_pool_entry, buffer_1);
                        if (!(buffer_1[0] | ped_task_info_value) && !find_archetype_by_name(typed_pool_entry)) {
                            value_4 = 0;
                            pool_used_size = get_pool_used_size();
                            while (pool_used_size != value_4) {
                                pool_object_slot = get_pool_object_slot(value_4);
                                if (pool_object_slot && typed_pool_entry == (AT(uint64, pool_object_slot, 8) & 0xFFFFFFFFFFFFFFF0LL))
                                    return value_4 >= pool_used_size;
                                ++value_4;
                            }
                            value_4 = pool_used_size;
                            return value_4 >= pool_used_size;
                        }
                    }
                }
            }
        }
    }
    return (uint32)value_2;
}

// Searches the 16 tracked slots for an entity id.
int64 is_entity_still_tracked(int arg_1) {
    int64 value_1, value_3;
    uint64 value_2;
    bool value_4;
    uint32 *pointer_1;

    value_1 = rewind_tracking_block + 2002904;
    value_2 = 0;
    value_3 = rewind_tracking_block + 2004040;
    do {
        value_4 = rewind_tracking_block != 0 && arg_1 != 0 && value_2 < 0x10;
        if (!value_4)
            break;
        pointer_1 = (uint32 *)value_3;
        if (!AT(uint32, rewind_tracking_block, 2440))
            pointer_1 = (uint32 *)value_1;
        ++value_2;
        value_3 += 80;
        value_1 += 40;
    } while (*pointer_1 != arg_1);
    return value_4;
}

// Checks an entity's handle still resolves and it may be captured.
int64 can_capture_entity(int64 typed_pool_entry, uint64 *pointer_1, int *pointer_2) {
    uint32 value_1;

    value_1 = 0;
    if ((uint32)get_entity_handle_limited(typed_pool_entry, pointer_1, pointer_2) &&
        get_entity_from_handle(pointer_1) == typed_pool_entry &&
        (!is_held_entity(pointer_1) && !(uint32)is_in_spawned_list(pointer_1) ||
         AT(uint8, typed_pool_entry, 48) == 2 && (uint32)get_recent_vehicle_rank(typed_pool_entry))) {
        if (AT(uint8, typed_pool_entry, 48) == 3)
            return (uint32)is_ped_in_distant_fragment_state(typed_pool_entry) ^ 1;
        else
            return 1;
    }
    return value_1;
}

// Checks for a marked history entry of the entity within the last second.
int64 has_recent_history_entry(int64 arg_1, uint64 arg_2) {
    int64 value_1, result, value_2, value_3;
    int i;

    value_1 = rewind_history_data + 347904;
    for (i = AT(uint32, rewind_history_data, 1456300) - 1;; --i) {
        result = 0;
        if (i == -1)
            break;
        value_2 = 24LL * (((uint16)i + (uint16) * (uint32 *)((char *)0x1638A8LL + rewind_history_data)) & 0x7FF);
        if (AT(uint64, value_1, value_2) + 1000000LL < arg_2)
            break;
        value_3 = value_1 + value_2;
        if (AT(uint32, value_3, 8) == AT(uint32, arg_1, 16) && AT(uint8, value_3, 19))
            return 1;
    }
    return result;
}

// ============================================================================
//  Recording History
// ============================================================================

// Restores player, vehicle and up to 16 special entries after playback.
char restore_rewind_special_states(int64 arg_1, uint32 arg_2) {
    int64 player_ped, entity, entity_2, value_1, i, entity_3;
    int128 job_entity;
    uint64 buffer_1[4];
    uint64 buffer_2[8];

    player_ped = get_player_ped(&job_entity);
    if (!player_ped)
        return player_ped;
    entity = get_entity_from_handle(&job_entity);
    if (get_ped_vehicle(&job_entity, buffer_2))
        entity_2 = get_entity_from_handle(buffer_2);
    else
        entity_2 = 0;
    LOW8(player_ped) = (uint8)capture_protected_entities(buffer_1, entity, entity_2);
    value_1 = arg_1 + 2004016;
    for (i = 0; i != 16; ++i) {
        if (arg_2 &&
            ((LOW32(player_ped) = is_tracked_entity_persistent(value_1 + 16), (uint32)player_ped) || (AT(uint8, value_1, 42) & 1) != 0))
            AT(uint8, value_1, 68) = 1;
        else
            LOW8(player_ped) = restore_tracked_ped(value_1, i, buffer_1, arg_2);
        value_1 += 80;
    }
    if (!AT(uint32, arg_1, 2005320))
        goto LABEL_24;
    entity_3 = get_entity_from_handle((uint64 *)(arg_1 + 2005296));
    LOW8(player_ped) = entity_3 == 0;
    if (entity_3 == 0 || arg_2 == 0) {
        if (entity_3)
            goto LABEL_22;
    LABEL_24:
        AT(uint128, arg_1, 2005344) = 0u;
        AT(uint128, arg_1, 2005360) = 0u;
        AT(uint128, arg_1, 2005328) = 0u;
        AT(uint128, arg_1, 2005344) = 0u;
        AT(uint128, arg_1, 2005296) = 0u;
        AT(uint128, arg_1, 2005312) = 0u;
        return player_ped;
    }
    if ((*((uint8 *)0x1E995ALL + arg_1) & 1) == 0 || (player_ped = get_model_fragment_data(entity_3)) != 0 || is_special_ped_state_active) {
    LABEL_22:
        if (AT(uint8, arg_1, 2005360))
            LOW8(player_ped) = set_entity_physics_active(entity_3, 0);
        goto LABEL_24;
    }
    if (!read_entity_position_velocity((uint128 *)(arg_1 + 2005296), (int64)0x1E9964LL + arg_1, 0)) {
        AT(uint32, arg_1, 2005356) = 0;
        *(uint64 *)((char *)0x1E9964LL + arg_1) = 0;
    }
    set_entity_physics_active(entity_3, 1u);
    LOW8(player_ped) = 1;
    AT(uint8, arg_1, 2005364) = 1;
    AT(uint8, arg_1, 2005360) = 1;
    return player_ped;
}

// Returns bit 17 of a snapshot's flag word.
int64 has_snapshot_flag_17(int64 arg_1) {
    return (AT(uint32, arg_1, 52) >> 17) & 1;
}

// Reads a stereo audio sample at half speed, averaging between frames.
float read_half_speed_sample(int64 arg_1, int arg_2, uint32 arg_3) {
    int value_1;

    value_1 = *(int16 *)(arg_1 + 4LL * ((arg_2 >> 1) % 737280) + 2LL * arg_3);
    if ((arg_2 & 1) != 0)
        return (float)(value_1 + *(int16 *)(arg_1 + 4LL * (((arg_2 >> 1) + 1) % 737280) + 2LL * arg_3)) * 0.5;
    else
        return (float)value_1;
}

// Reserves space in the 256 KB history buffer, dropping old entries.
int64 reserve_ring_bytes(uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 current_rewind_history_data, result, value_2;
    uint32 value_1, value_3, value_4;

    current_rewind_history_data = rewind_history_data;
    value_1 = AT(uint32, rewind_history_data, 1456300);
    while (1) {
        result = 0;
        if (!value_1)
            break;
        value_2 = *(uint32 *)((char *)0x1638A8LL + current_rewind_history_data);
        if (value_1 <= 0x7FF) {
            value_3 = AT(uint32, current_rewind_history_data, 1456304);
            value_4 = *(uint32 *)(current_rewind_history_data + 24 * value_2 + 347916);
            if (value_3 + arg_1 < 0x40001 && value_3 > value_4)
                return value_3;
            if (value_3 <= value_4) {
                result = value_3;
                if (value_3 + arg_1 < value_4)
                    return result;
            } else if (arg_1 < value_4) {
                return result;
            }
        }
        --value_1;
        *(uint32 *)((char *)0x1638A8LL + current_rewind_history_data) = ((uint16)value_2 + 1) & 0x7FF;
        AT(uint32, current_rewind_history_data, 1456300) = value_1;
        ++rewind_int_2f5dc0;
    }
    return result;
}

// Finds the cache entry for an entity or picks the oldest to reuse.
int64 find_or_evict_record_entry(int64 pointer_safely, int arg_1, uint64 *pointer_safely_2) {
    int64 value_1, value_2, value_3, result;
    uint64 *pointer_1;

    value_1 = rewind_history_data + 1498344;
    value_2 = 0;
    pointer_1 = (uint64 *)(rewind_history_data + 1498344);
    while (1) {
        if ((uint32)value_2 == 10240) {
            result = 0;
            *pointer_safely_2 = pointer_1;
            return result;
        }
        value_3 = AT(uint64, value_1, value_2);
        if (value_3 == pointer_safely && *(uint32 *)(value_1 + value_2 + 8) == AT(uint32, pointer_safely, 156) &&
            *(uint32 *)(value_1 + value_2 + 12) == arg_1)
            break;
        if (*pointer_1 && (!value_3 || *(uint64 *)(value_1 + value_2 + 24) < pointer_1[3]))
            pointer_1 = (uint64 *)(value_1 + value_2);
        value_2 += 80;
    }
    return value_2 + value_1;
}

// Stores an entity's position and packed rotation from its drawable.
int64 capture_entity_pose(int64 pose_entity, int64 arg_1, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 pointer_safely, current_rewind_history_data, pointer_safely_2, pointer_safely_3, value_2, value_3, pointer_safely_4, value_6,
        value_8, value_9, result, value_12, value_13, pointer_safely_5;
    int64 value_14;
    bool value_1;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    int value_4, value_10;
    int16 value_5;
    uint16 value_7;
    uint64 i;
    uint32 value_11;
    uint128 wide_1;
    uint16 *pointer_1;
    uint128 buffer_1[2];

    value_1 = (AT(uint8, pose_entity, 176) & 0x10) == 0;
    current_rewind_history_data = rewind_history_data;
    value_12 = arg_2;
    if (value_1 || (AT(uint8, pose_entity, 253) & 0x40) != 0 || (pointer_safely = read_pointer_safely(pose_entity + 56)) == 0) {
        LOW8(pointer_safely) = 1;
        value_14 = 0;
        value_13 = 0;
        pointer_safely_4 = 0;
        pointer_safely_5 = pointer_safely;
    } else {
        pointer_safely_2 = pointer_safely;
        pointer_safely_3 = read_pointer_safely(pointer_safely + 352);
        value_13 = pointer_safely_2;
        if (pointer_safely_3 && (value_2 = pointer_safely_3, (value_3 = read_pointer_safely(pointer_safely_2 + 408)) != 0)) {
            value_14 = value_3;
            pointer_safely_4 = read_pointer_safely(value_2 + 384);
            pointer_safely_5 = 0;
        } else {
            value_14 = 0;
            pointer_safely_5 = 0;
            pointer_safely_4 = 0;
        }
    }
    get_entity_rotation_quaternion((double *)(pose_entity + 64));
    buffer_1[1] = AS(uint128, vector_1);
    get_entity_coords_3d(pose_entity, arg_1 + 8);
    buffer_1[0] = AS(uint128, vector_1);
    *(uint64 *)arg_1 = value_12;
    AT(uint64, arg_1, 32) = 0;
    vector_2 = v_shufps(vector_1, vector_1, 255);
    value_4 = 0;
    if (!(uint8)pointer_safely_5)
        value_4 = AT(uint8, value_13, 424) & 1;
    AT(uint32, arg_1, 40) = value_4;
    if (pointer_safely_4) {
        value_5 = AT(uint16, value_14, 52);
        value_6 = 0;
        if (value_5 <= 0)
            value_5 = 0;
        value_7 = 64;
        if (value_5 < 64)
            value_7 = value_5;
        value_8 = value_7;
        while (value_8 != value_6) {
            value_9 = (uint32)value_6 >> 5;
            value_10 = (*(uint16 *)(pointer_safely_4 + 2 * value_6) == 0xFFFF) << value_6;
            ++value_6;
            *(uint32 *)(arg_1 + 4 * value_9 + 32) |= value_10;
        }
        pointer_1 = (uint16 *)((char *)0x1638CCLL + current_rewind_history_data);
        for (i = 0; i < AT(uint32, current_rewind_history_data, 1456320); ++i) {
            if (*((uint32 *)pointer_1 - 1) == AT(uint32, pose_entity, 156)) {
                value_11 = *pointer_1;
                if (value_11 <= 0x3F)
                    *(uint32 *)(arg_1 + 4LL * (value_11 >> 5) + 32) |= 1 << value_11;
            }
            pointer_1 += 8;
        }
    }
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_3.m128_i32[0] = -956301824;
    vector_3.m128_i32[1] = -956301824;
    vector_3.m128_i32[2] = -956301824;
    vector_3.m128_i32[3] = -956301824;
    result = 0;
    vector_4 = v_cmpltss(vector_2, (Vec128)0);
    while (result != 4) {
        vector_5 = v_blendvps((Vec128) * ((uint32 *)buffer_1 + result), (Vec128)(*((uint32 *)buffer_1 + result) ^ wide_1), vector_4);
        vector_6 = (Vec128)0x3F800000u;
        vector_6.m128_f32[0] = minf(1.0, vector_5.m128_f32[0]) * 32767.0;
        *(uint16 *)(arg_1 + 2 * result++ + 20) = (int)v_blendvps(vector_6, vector_3, v_cmpltss(vector_5, (Vec128)0xBF800000)).m128_f32[0];
    }
    return result;
}

// Appends a 48 byte state to an 8192 entry ring linked to the record.
int64 push_history_state(int64 arg_1, int128 *pointer_1) {
    int64 result, value_2;
    int value_1;
    int128 wide_1, wide_2, wide_3;

    result = rewind_history_data;
    value_1 = AT(uint32, rewind_history_data, 2044220) + 1;
    AT(uint32, rewind_history_data, 2044220) = value_1;
    wide_2 = pointer_1[1];
    wide_1 = *pointer_1;
    wide_3 = pointer_1[2];
    value_2 = 48LL * (value_1 & 0x1FFF);
    *(uint128 *)(result + value_2 + 1639752) = wide_2;
    *(uint128 *)(result + value_2 + 1639768) = wide_3;
    *(uint128 *)(result + value_2 + 1639736) = wide_1;
    *(uint128 *)(result + value_2 + 1639752) = wide_2;
    *(uint32 *)(result + value_2 + 1639764) = AT(uint32, arg_1, 16);
    AT(uint32, arg_1, 16) = value_1;
    return result;
}

// Returns the largest difference between two arrays of 4608 words.
int64 get_max_sample_difference(int64 arg_1, int64 arg_2) {
    int64 result, i;
    int value_1, value_2;
    uint16 value_3, value_5;
    bool value_4;

    result = 0;
    for (i = 0; i != 4608; ++i) {
        value_1 = *(int16 *)(arg_1 + 2 * i);
        value_2 = *(int16 *)(arg_2 + 2 * i);
        value_3 = *(uint16 *)(arg_1 + 2 * i) - value_2;
        value_4 = value_2 < value_1;
        value_5 = value_2 - value_1;
        if (value_4)
            value_5 = value_3;
        if (value_5 > (uint32)result)
            result = value_5;
    }
    return result;
}

// Appends a changed block of data to the history ring with its time.
int64 store_history_snapshot(int arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4, char arg_5) {
    int64 current_rewind_history_data, value_2, value_3, value_5, value_6, value_7, value_8, value_9, value_10, i, value_15, value_16,
        value_18, value_19;
    uint32 value_1, value_4, value_12, reserve_ring_bytes_2, value_17;
    int value_11, value_13, value_14;
    char value_20;
    uint128 *pointer_1;
    char *text_1;

    current_rewind_history_data = rewind_history_data;
    value_1 = 0;
    value_20 = arg_1;
    value_2 = -(int64)arg_3;
    value_16 = value_2;
    value_3 = rewind_history_data + 10872LL * arg_1 + 216;
    value_19 = rewind_history_data + 10872LL * arg_1;
LABEL_2:
    value_4 = arg_2;
    value_5 = 0;
    value_6 = value_2 + arg_2;
    value_7 = value_3 + 4LL * arg_2;
    value_8 = current_rewind_history_data + 4LL * arg_2;
    value_9 = arg_2;
    while ((uint32)value_9 < arg_3) {
        value_10 = (uint32)value_9;
        for (i = value_5;; ++i) {
            if (!(i + value_6)) {
                arg_2 = arg_3;
                goto LABEL_10;
            }
            if (*(uint32 *)(value_7 + 4 * i) == *(uint32 *)(value_8 + 4 * i + 1457352))
                break;
        }
        arg_2 = value_4 + i;
    LABEL_10:
        value_11 = arg_2 - value_9;
        if (arg_2 != (uint32)value_9) {
            value_17 = value_1;
            value_18 = value_3;
            pointer_1 = (uint128 *)((char *)0x160F00LL + 4 * value_1 + current_rewind_history_data + 4);
            text_1 = (char *)(value_3 + 4LL * (uint32)value_9);
            *((uint32 *)pointer_1 - 1) = value_9 | (value_11 << 16);
            memcpy(pointer_1, text_1, (uint32)(4 * value_11));
            memcpy(text_1, (char *)(current_rewind_history_data + 1457352 + 4 * value_10), (uint32)(4 * value_11));
            value_3 = value_18;
            value_2 = value_16;
            value_1 = value_17 + value_11 + 1;
            goto LABEL_2;
        }
        value_9 = (uint32)(value_9 + 1);
        ++value_5;
    }
    if (!value_1)
        return 0;
    value_12 = value_1;
    reserve_ring_bytes_2 = reserve_ring_bytes(value_1, value_8, value_9, value_7, value_5);
    memcpy((uint128 *)(current_rewind_history_data + 4LL * reserve_ring_bytes_2 + 397056), (char *)0x160F00LL + current_rewind_history_data,
           4 * value_12);
    AT(uint32, current_rewind_history_data, 1456304) = reserve_ring_bytes_2 + value_12;
    value_13 = AT(uint32, current_rewind_history_data, 1456300);
    AT(uint32, current_rewind_history_data, 1456300) = value_13 + 1;
    value_14 = AT(uint32, value_19, 16);
    value_15 = 24LL * ((*(uint32 *)((char *)0x1638A8LL + current_rewind_history_data) + value_13) & 0x7FF);
    *(uint64 *)(current_rewind_history_data + value_15 + 347904) = arg_4;
    *(uint32 *)((char *)0x54F08LL + current_rewind_history_data + value_15) = value_14;
    *(uint32 *)(current_rewind_history_data + value_15 + 347916) = reserve_ring_bytes_2;
    *(uint16 *)(current_rewind_history_data + value_15 + 347920) = value_12;
    *(uint8 *)(current_rewind_history_data + value_15 + 347922) = value_20;
    *(uint8 *)(current_rewind_history_data + value_15 + 347923) = arg_5;
    *(uint32 *)(current_rewind_history_data + value_15 + 347924) = 0;
    return 1;
}

// Compares two record keys including generation.
int64 is_same_record_key(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 result;

    value_1 = AT(uint32, arg_1, 8);
    result = 0;
    if (value_1 && value_1 == AT(uint32, arg_2, 8) && AT(uint32, arg_1, 12) == AT(uint32, arg_2, 12))
        return *(uint64 *)arg_1 == *(uint64 *)arg_2;
    return result;
}

// Finds the live entity for a record and checks it may still be replayed.
int64 resolve_record_entity(int64 arg_1, int64 text, int64 text_2) {
    uint32 value_1, value_2;
    uint64 typed_pool_entry;
    int64 typed_pool_entry_2;
    uint64 *entity_pool;
    int buffer_1[9];

    buffer_1[0] = 0;
    entity_pool = get_entity_pool_by_type(AT(uint8, arg_1, 62), &value_2);
    value_1 = AT(uint16, arg_1, 60);
    if (value_2 <= value_1)
        return 0;
    if (*(uint32 *)(entity_pool[4] + 4LL * AT(uint16, arg_1, 60)) != AT(uint32, arg_1, 8))
        return 0;
    typed_pool_entry = get_typed_pool_entry(entity_pool, value_1, AT(uint8, arg_1, 62));
    if (!typed_pool_entry)
        return 0;
    typed_pool_entry_2 = typed_pool_entry;
    if (AT(uint32, typed_pool_entry, 156) != AT(uint32, arg_1, 12) || get_entity_model_hash(typed_pool_entry) != *(uint64 *)arg_1 ||
        !(uint32)is_entity_recordable(typed_pool_entry_2, (uint64 *)text))
        return 0;
    if (!(uint32)can_capture_entity(typed_pool_entry_2, (uint64 *)text_2, buffer_1))
        return 0;
    return typed_pool_entry_2;
}

// ============================================================================
//  Playback
// ============================================================================

// Turns an entity's own simulation off for playback and back on afterwards.
char set_entity_suspended_for_rewind(int64 entity, int64 arg_1, int *pointer_1) {
    int value_1, value_3;
    int64 value_2, model_extension;
    char result;

    value_1 = AT(uint32, entity, 156);
    value_2 = game_411560(value_1);
    result = (uint32)is_valid_pointer(value_2) && (AT(uint8, value_2, 16) & 0x20) != 0 && AT(uint64, value_2, 2216) != 0;
    if ((uint32)arg_1) {
        value_3 = 0;
        if (*pointer_1 != value_1)
            goto LABEL_16;
        if (result) {
            model_extension = get_model_extension(entity);
            game_401050(GAME_EAB6F10);
            if (model_extension)
                AT(uint8, model_extension, 554) &= ~0x20u;
            goto LABEL_14;
        }
    } else if (result || (AT(uint8, entity, 49) & 2) == 0) {
        value_3 = *pointer_1;
        goto LABEL_16;
    }
    game_401050(GAME_EAB6F10);
    game_17EA9F0(entity, arg_1, 0, 0);
LABEL_14:
    result = game_401000(GAME_EAB6F10);
    value_3 = 0;
    if (!(uint32)arg_1)
        value_3 = value_1;
LABEL_16:
    *pointer_1 = value_3;
    return result;
}

// Reads position and velocity and rejects implausibly large values.
int64 read_entity_position_velocity(uint128 *tracked_entity_slot, int64 model_hash, int64 arg_1) {
    uint64 i;
    Vec256 vector_1;
    uint128 buffer_1[3];

    buffer_1[0] = *tracked_entity_slot;
    memset(&vector_1, 0, sizeof(vector_1));
    call_native_vector_result(NATIVE_GET_ENTITY_VELOCITY, tracked_entity_slot, -1, model_hash);
    if (arg_1) {
        call_native_with_result(NATIVE_GET_ENTITY_ROTATION_VELOCITY, buffer_1, 2, (char *)&vector_1);
        *(uint64 *)arg_1 = *(uint64 *)vector_1.m256_f32;
        AT(float, arg_1, 8) = vector_1.m256_f32[2];
    }
    for (i = 0; i != 3 && AS_FLOAT(*(uint32 *)(model_hash + 4 * i) & 0x7FFFFFFF) <= 300.0 &&
                (!arg_1 || AS_FLOAT(*(uint32 *)(arg_1 + 4 * i) & 0x7FFFFFFF) <= 200.0);
         ++i)
        ;
    return i >= 3;
}

// Probably: calls a virtual method on the entity's model object under a lock.
int64 set_entity_physics_active(int64 entity, uint32 arg_1) {
    int64 value_1, result;

    value_1 = game_897140(AT(uint32, entity, 156));
    result = is_valid_pointer(value_1);
    if ((uint32)result) {
        game_401050(GAME_EAB6F10);
        (*(void (**)(int64, uint64, uint64, uint64))(*(uint64 *)value_1 + 480LL))(value_1, arg_1, 0, 0);
        return game_401000(GAME_EAB6F10);
    }
    return result;
}

// Writes a transform matrix to an entity under a lock.
int64 set_entity_matrix_direct(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result, model_extension;

    result = has_vehicle_physics_type((uint64 *)arg_1);
    if ((uint32)result) {
        model_extension = get_model_extension(arg_1);
        game_401050(GAME_EAB6F10);
        game_57BA70(arg_1, arg_2, 1, arg_3, 0);
        if (model_extension)
            AT(uint8, model_extension, 552) |= 0x20u;
        return game_401000(GAME_EAB6F10);
    }
    return result;
}

// Calls natives that clear an entity's state and set a new vector.
int64 reset_entity_motion(int64 tracked_entity_slot, uint64 *pointer_1) {
    call_native_int(NATIVE_EVENT_FLUSH_PED_RESPONSE_EVENT_TRACKER, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
    call_native_int(NATIVE_EVENT_FLUSH_ALL_EVENT_TRACKERS, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
    return call_native_int(NATIVE_FORGET_PED_MEMORY_OF_ENTITY, (int128 *)tracked_entity_slot, 4, *pointer_1, pointer_1[1], 0);
}

// Compares three id words of two pose records.
int64 is_same_pose_source(uint32 *history_state, uint32 *pointer_1) {
    int64 result;

    result = 0;
    if (history_state[8] == pointer_1[8] && history_state[9] == pointer_1[9])
        return history_state[10] == pointer_1[10];
    return result;
}

// Compares position and packed rotation within small tolerances.
int64 is_pose_nearly_equal(int64 arg_1, int64 arg_2) {
    int64 i, result;
    int value_1;

    for (i = 0; i != 8; i += 2) {
        value_1 = *(int16 *)(arg_2 + i + 20);
        result = 0;
        if (*(int16 *)(arg_1 + i + 20) - value_1 > 140 || value_1 - *(int16 *)(arg_1 + i + 20) > 140 ||
            i != 6 && fabs(*(float *)(arg_1 + 2 * i + 8) - *(float *)(arg_2 + 2 * i + 8)) >= 0.0040000002) {
            return result;
        }
    }
    return 1;
}

// Finds or allocates the pose slot of an entity index and fills it.
int64 get_pose_cache_slot(int64 arg_1, uint32 arg_2, int arg_3, int64 arg_4, int64 arg_5, uint32 *pointer_1) {
    int64 current_rewind_history_data, value_2, result, value_4, typed_pool_entry, value_5, pose_entity, value_9, value_10;
    uint32 value_1, value_6, value_12;
    int value_3, value_7, value_11;
    float squared_distance_to_entity;
    uint64 value_8;
    uint128 *pointer_2;
    float entity_position[3];
    float *pointer_3;

    current_rewind_history_data = rewind_history_data;
    pointer_3 = (float *)arg_5;
    value_11 = arg_3;
    value_10 = arg_1;
    value_12 = arg_2;
    value_9 = arg_2;
    value_1 = *(uint16 *)((char *)0x1804E8LL + 2 * arg_2 + rewind_history_data);
    if (!*(uint16 *)((char *)0x1804E8LL + 2 * arg_2 + rewind_history_data) || *(uint64 *)(rewind_history_data + (value_1 << 6) + 1508520)) {
        value_2 = rewind_history_data + 1508584;
        value_1 = 0;
        while (!value_1) {
            result = (uint32)*pointer_1;
            *pointer_1 = result - 1;
            if ((int)result <= 0)
                return result;
            value_3 = ((uint16)AT(uint32, current_rewind_history_data, 1639660) + 1) & 0x3FF;
            AT(uint32, current_rewind_history_data, 1639660) = value_3;
            value_4 = (uint32)(value_3 << 6);
            typed_pool_entry = AT(uint64, value_2, value_4);
            if (typed_pool_entry) {
                if (*(uint32 *)(AT(uint64, arg_4, 32) + 4LL * *(uint32 *)(value_2 + value_4 + 8)) == *(uint32 *)(value_2 + value_4 + 12)) {
                    value_5 = arg_4;
                    squared_distance_to_entity = get_squared_distance_to_entity(typed_pool_entry, pointer_3, entity_position);
                    arg_4 = value_5;
                    value_1 = 0;
                    if (squared_distance_to_entity < 7350.0)
                        continue;
                }
            }
            value_1 = value_3 + 1;
        }
    }
    pose_entity = value_10;
    value_6 = value_12;
    value_7 = value_11;
    value_8 = (uint64)value_1 << 6;
    pointer_2 = (uint128 *)(current_rewind_history_data + value_8 + 1508536);
    *((uint64 *)pointer_2 - 2) = value_10;
    *((uint32 *)pointer_2 - 2) = value_6;
    *((uint32 *)pointer_2 - 1) = value_7;
    *pointer_2 = 0u;
    *(uint128 *)(current_rewind_history_data + value_8 + 1508552) = 0u;
    pointer_2[1] = 0u;
    *(uint128 *)(current_rewind_history_data + value_8 + 1508568) = 0u;
    capture_entity_pose(pose_entity, pointer_2, 0, AS(vec_f4, 0.0));
    result = value_9;
    *(uint16 *)((char *)0x1804E8LL + 2 * value_9 + current_rewind_history_data) = value_1;
    return result;
}

// Returns the slot's entity only if it is still the same one. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 resolve_pose_entity(uint32 *pointer_1) {
    int64 value_1, result;
    uint64 value_2;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = *(uint64 *)pointer_1;
    if (!*(uint64 *)pointer_1)
        return 0;
    value_3 = HIGH32(value_1);
    if (!(uint32)get_pool_handle_of_pointer(GAME_EB99520, value_2, &value_3) || value_3 != pointer_1[3])
        return 0;
    result = 0;
    if (*(uint32 *)(*(uint64 *)pointer_1 + 156LL) == pointer_1[2])
        return *(uint64 *)pointer_1;
    return result;
}

// Probably: applies one history entry to its entity and remembers it as the current one.
int64 apply_rewind_history_entry(int64 arg_1, int64 arg_2, int *pointer_1, int64 arg_3, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 text, value_1, typed_pool_entry_2, value_5, typed_pool_entry_3, value_6, entity, result, value_7, value_8, entity_2;
    char value_2;
    bool value_3, model_fragment_data;
    int value_4, can_vehicle_take_damage_state_2, vehicle_seat_occupant, value_11, value_12;
    uint64 typed_pool_entry, value_9;
    Vec128 vector_3;
    int128 wide_1;
    int32 value_10;
    int *pointer_2;
    uint64 *entity_pool;

    value_9 = vector_1.m128_u64[0];
    value_10 = vector_1.m128_i32[2];
    vector_3 = vector_2;
    text = arg_3;
    value_1 = AT(uint64, arg_2, 56);
    pointer_2 = (int *)(arg_1 + 26684);
    entity_2 = AT(uint64, arg_2, 48);
    value_2 = *((uint8 *)pointer_1 + 8);
    if (value_2 == 1) {
        value_3 = *pointer_1 == 0;
        value_8 = arg_3;
        if (value_3)
            goto LABEL_19;
        value_12 = AT(uint32, entity_2, 156) & 0x1FFFF;
        entity_pool = get_entity_pool_by_type(2, (uint32 *)&wide_1);
        if (!entity_pool)
            goto LABEL_19;
        value_4 = *pointer_1;
        typed_pool_entry = get_typed_pool_entry(entity_pool, *pointer_1 & 0x1FFFF, 2);
        if (!typed_pool_entry)
            goto LABEL_19;
        if (AT(uint32, typed_pool_entry, 156) != value_4)
            goto LABEL_19;
        typed_pool_entry_2 = typed_pool_entry;
        if (!is_live_vehicle_pointer(typed_pool_entry, &value_11) || value_11 != pointer_1[1])
            goto LABEL_19;
        can_vehicle_take_damage_state_2 = can_vehicle_take_damage_state(typed_pool_entry_2);
        typed_pool_entry_3 = 0;
        if (can_vehicle_take_damage_state_2)
            typed_pool_entry_3 = typed_pool_entry_2;
        LOW8(value_5) = typed_pool_entry_3 == 0 || typed_pool_entry_3 != value_1;
        if ((uint8)value_5) {
            if (!typed_pool_entry_3)
                goto LABEL_19;
        } else {
            vehicle_seat_occupant = get_vehicle_seat_occupant(typed_pool_entry_2, *((uint8 *)pointer_1 + 9), value_5);
            model_fragment_data = 1;
            if (vehicle_seat_occupant == value_12)
                goto LABEL_20;
        }
        if ((uint32)get_vehicle_seat_occupant(typed_pool_entry_2, *((uint8 *)pointer_1 + 9), value_5) == 0x1FFFF) {
            get_entity_script_handle(typed_pool_entry_2, &wide_1);
            if (get_entity_from_handle(&wide_1) == typed_pool_entry_2) {
                value_7 = entity_2;
                set_entity_suspended_for_rewind(entity_2, 1, pointer_2);
                warp_body_into_seat((uint64 *)(arg_2 + 16), &wide_1, *((uint8 *)pointer_1 + 9) - 1);
                ++rewind_int_2f5fe4;
                model_fragment_data = get_model_fragment_data(value_7) == typed_pool_entry_2;
                goto LABEL_20;
            }
        }
    LABEL_19:
        ++rewind_int_2f5fe0;
        model_fragment_data = 0;
    LABEL_20:
        text = value_8;
        goto LABEL_21;
    }
    if (value_1) {
        set_entity_coords_direct((int128 *)(arg_2 + 16), (int64 *)&value_9);
        ++rewind_int_2f5fe8;
        call_native_int(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, (int128 *)(arg_2 + 16), 4, 0, 0, 0);
        value_2 = *((uint8 *)pointer_1 + 8);
    }
    value_6 = entity_2;
    set_entity_suspended_for_rewind(entity_2, value_2 == 0, pointer_2);
    model_fragment_data = get_model_fragment_data(value_6) == 0;
LABEL_21:
    if (get_ped_vehicle((int128 *)(arg_2 + 16), (uint64 *)(arg_2 + 32)))
        entity = get_entity_from_handle((uint64 *)(arg_2 + 32));
    else
        entity = 0;
    AT(uint64, arg_2, 56) = entity;
    if (model_fragment_data && *((uint8 *)pointer_1 + 8) != 1) {
        set_entity_pose(AT(uint64, arg_2, 48), &value_9, &vector_3);
        set_entity_velocity_vector(arg_2 + 16, text);
    }
    AT(uint32, arg_2, 72) = pointer_1[2];
    result = *(uint64 *)pointer_1;
    AT(uint64, arg_2, 64) = *(uint64 *)pointer_1;
    return result;
}

// Interpolates the 128 tracked records at a time and applies them to their entities.
char replay_vehicle_records(uint64 arg_1, int arg_2, int64 arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    uint64 value_1, value_7, value_8, value_11, value_21;
    int64 pointer_safely, value_3, value_4, pose_entity, history_state, pointer_safely_2, pointer_safely_3, pointer_safely_4, m, value_9, i,
        value_14, j, k;
    int64 value_16, value_17, value_18, value_19, pointer_safely_5, value_22, pointer_safely_6;
    int value_2, value_6, value_12, value_13, value_20, value_23, value_24;
    bool value_5, value_15;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint32 value_10;
    Vec256 vector_10;
    char *text_1;
    Vec256 *pointer_1;
    uint64 *entity_pool;
    uint32 buffer_1[12];
    char *text_2;
    float buffer_2[5];
    uint32 buffer_3[11];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_18 = arg_3;
    value_1 = arg_1;
    value_24 = arg_2;
    LOW8(pointer_safely) = 32;
    value_2 = 6;
    if (arg_2)
        value_2 = 32;
    value_3 = 0;
    value_21 = arg_1;
    buffer_3[0] = value_2;
    value_20 = 64;
    value_17 = rewind_history_data + 1498344;
    text_2 = (char *)0x1F0538LL + rewind_history_data;
    value_19 = rewind_history_data + 1498396;
    while (value_3 != 128) {
        value_4 = value_17 + 80 * value_3;
        if (*(uint64 *)value_4)
            pose_entity = resolve_pose_entity((uint32 *)(value_17 + 80 * value_3));
        else
            pose_entity = 0;
        history_state = get_history_state_by_id(AT(uint32, value_4, 16));
        if (pose_entity) {
            pointer_safely_2 = read_pointer_safely(pose_entity + 56);
            value_5 = AT(uint16, value_4, 20) == 0;
            pointer_safely_6 = pointer_safely_2;
            if (!value_5 && has_model_flag_set(pose_entity))
                pose_entity = 0;
        } else {
            pointer_safely_6 = 0;
            pose_entity = 0;
        }
        value_16 = value_3;
        text_1 = &text_2[48 * value_3];
        while (1) {
            LOW8(pointer_safely) = history_state != 0;
            if (!pose_entity || !history_state) {
                if (pose_entity)
                    goto LABEL_22;
                goto LABEL_57;
            }
            if (*(uint64 *)history_state <= value_1)
                break;
            wide_1 = AT(uint128, history_state, 16);
            vector_1 = *(Vec128 *)history_state;
            wide_2 = AT(uint128, history_state, 32);
            *((uint128 *)text_1 + 1) = wide_1;
            *((uint128 *)text_1 + 2) = wide_2;
            *(Vec128 *)text_1 = vector_1;
            *((uint128 *)text_1 + 1) = wide_1;
            value_6 = AT(uint32, history_state, 28);
            AT(uint32, value_4, 16) = value_6;
            history_state = get_history_state_by_id(value_6);
        }
        LOW8(pointer_safely) = 1;
    LABEL_22:
        value_7 = AT(uint64, value_4, 24);
        if (value_1 <= value_7) {
            if (AT(uint16, value_4, 20))
                goto LABEL_29;
        LABEL_49:
            LOW8(pointer_safely) = 1;
            goto LABEL_52;
        }
        if (!value_24 || ((uint8)pointer_safely & (AT(uint16, value_4, 20) != 0)) != 1) {
            if ((uint8)pointer_safely)
                goto LABEL_35;
            if (!*(uint64 *)text_1)
                goto LABEL_82;
            vector_5 = *(Vec128 *)text_1;
            wide_4 = *((uint128 *)text_1 + 1);
            wide_5 = *((uint128 *)text_1 + 2);
            vector_6 = (Vec128)0x3F800000u;
            LOW32(pointer_safely_6) = 0;
            pointer_1 = &vector_10;
            wide_7 = wide_5;
            *(Vec128 *)vector_10.m256_f32 = vector_5;
            *(uint128 *)&vector_10.m256_f32[4] = wide_4;
            amount_1 = 0.0;
        LABEL_64:
            value_23 = 0;
            value_22 = 0;
            vector_7 = AS(Vec128, 0u);
            for (i = 10; i != 14; ++i) {
                value_12 = *((int16 *)vector_10.m256_f32 + i);
                value_13 = *((int16 *)pointer_1->m256_f32 + i);
                vector_7.m128_f32[0] = (float)((float)value_12 * (float)value_13) + vector_7.m128_f32[0];
            }
            vector_8.m128_i32[0] = 1065353216;
            vector_8.m128_i32[1] = 1065353216;
            vector_8.m128_i32[2] = 1065353216;
            vector_8.m128_i32[3] = 1065353216;
            value_14 = 0;
            vector_9.m128_i32[0] = -1082130432;
            vector_9.m128_i32[1] = -1082130432;
            vector_9.m128_i32[2] = -1082130432;
            vector_9.m128_i32[3] = -1082130432;
            LOW32(amount_3) = v_blendvps(vector_8, vector_9, v_cmpltss(vector_7, (Vec128)0)).m128_u32[0];
            amount_4 = 0.000001;
            while (value_14 != 4) {
                amount_5 = (float)*((int16 *)&vector_10.m256_f32[5] + value_14);
                amount_6 =
                    (float)(amount_1 * (float)((float)(amount_3 * (float)*((int16 *)&pointer_1->m256_f32[5] + value_14)) - amount_5)) +
                    amount_5;
                buffer_2[value_14] = amount_6;
                amount_4 = (float)(amount_6 * amount_6) + amount_4;
                ++value_14;
            }
            for (j = 2; j != 5; ++j) {
                wide_6 = LOW32(vector_10.m256_f32[j]);
                amount_7 = pointer_1->m256_f32[j] - *(float *)&wide_6;
                vector_10.m256_f32[j] = (float)(amount_1 * amount_7) + *(float *)&wide_6;
                *((uint32 *)&pointer_safely_5 + j) =
                    v_cmpltss(vector_6, (Vec128)0x3E4CCCCDu).m128_u32[0] & AS_UINT32(amount_7 / vector_6.m128_f32[0]);
            }
            amount_8 = sqrtf(amount_4);
            vector_1.m128_i32[1] = 0;
            vector_1.m128_f32[0] = amount_8;
            for (k = 0; k != 4; ++k) {
                amount_9 = buffer_2[k] / amount_8;
                buffer_2[k] = amount_9;
                *((uint16 *)&vector_10.m256_f32[5] + k) = (int)(float)(amount_9 * 32767.0);
            }
            LOW32(pointer_safely_5) = vector_6.m128_i32[0];
            value_15 = value_24 == 0;
            capture_entity_pose(pose_entity, buffer_1, value_1, AS(vec_f4, *(double *)vector_1.m128_u64));
            restore_vehicle_broken_parts(value_4, pose_entity, &vector_10, buffer_1, buffer_3);
            if (!(value_15 | (uint8)pointer_safely_6 ^ 1)) {
                vector_1.m128_u64[0] = 1045220557;
                if (*(float *)&pointer_safely_5 < 0.2) {
                    apply_recorded_transform((int64 *)pose_entity, 0, buffer_2, (float *)&value_22, buffer_3);
                    goto LABEL_80;
                }
            }
            if (value_24) {
            LABEL_80:
                pointer_safely = 0;
            } else {
                if (!(uint32)is_pose_nearly_equal(buffer_1, &vector_10)) {
                    value_23 = 0;
                    value_22 = 0;
                    apply_recorded_transform((int64 *)pose_entity, (int64)&vector_10.m256_f32[2], buffer_2, (float *)&value_22, buffer_3);
                }
                pointer_safely = *(uint64 *)text_1;
            }
            *(uint64 *)text_1 = pointer_safely;
            goto LABEL_82;
        }
        if (*(uint64 *)history_state != value_7 + 1 || !is_same_pose_source((uint32 *)history_state, (uint32 *)(value_4 + 32))) {
        LABEL_35:
            vector_3 = *(Vec128 *)history_state;
            wide_3 = AT(uint128, history_state, 32);
            pointer_1 = (Vec256 *)text_1;
            *(uint128 *)&vector_10.m256_f32[4] = AT(uint128, history_state, 16);
            wide_7 = wide_3;
            *(Vec128 *)vector_10.m256_f32 = vector_3;
            if (!*(uint64 *)text_1)
                pointer_1 = &vector_10;
            if (pointer_1 == &vector_10) {
                vector_6 = (Vec128)0x3F800000u;
                amount_1 = 0.0;
                LOW32(pointer_safely_6) = 0;
            } else {
                *(float *)&value_8 = vector_10.m256_f32[0];
                value_9 = *(uint64 *)pointer_1->m256_f32 - *(uint64 *)vector_10.m256_f32;
                if (value_9 < 0) {
                    vector_4 = vector_2;
                    vector_4.m128_f32[0] = (float)(((uint64)value_9 >> 1) | value_9 & 1) + (float)(((uint64)value_9 >> 1) | value_9 & 1);
                } else {
                    vector_4 = vector_2;
                    vector_4.m128_f32[0] = (float)value_9;
                }
                value_11 = value_1 - *(uint64 *)vector_10.m256_f32;
                if ((int64)(value_1 - *(uint64 *)vector_10.m256_f32) < 0) {
                    value_8 = value_11 >> 1;
                    amount_2 = (float)((value_11 >> 1) | value_11 & 1) + (float)((value_11 >> 1) | value_11 & 1);
                } else {
                    amount_2 = (float)(int64)value_11;
                }
                LOW8(value_8) = 1;
                LOW32(pointer_safely_6) = value_8;
                vector_6 = vector_4;
                vector_6.m128_f32[0] = vector_4.m128_f32[0] * 0.000001;
                amount_1 = (float)(amount_2 * 0.000001) / (float)(vector_4.m128_f32[0] * 0.000001);
            }
            goto LABEL_64;
        }
    LABEL_29:
        value_23 = 0;
        value_22 = 0;
        pointer_safely_3 = read_pointer_safely(pose_entity + 56);
        capture_entity_pose(pose_entity, buffer_1, 0, AS(vec_f4, *(double *)vector_1.m128_u64));
        pointer_safely_5 = pointer_safely_3;
        if (!pointer_safely_3) {
            value_1 = value_21;
            goto LABEL_51;
        }
        LOW32(pointer_safely) = restore_vehicle_broken_parts(value_4, pose_entity, value_4 + 32, buffer_1, buffer_3);
        if ((uint32)pointer_safely) {
            pointer_safely_4 = pointer_safely_5;
            value_1 = value_21;
            for (m = 0; m != 4; ++m) {
                vector_1.m128_i32[1] = vector_2.m128_i32[1];
                vector_1.m128_f32[0] = (float)*(int16 *)(value_19 + 2 * m) / 32767.0;
                buffer_2[m] = vector_1.m128_f32[0];
            }
            if ((uint32)is_pose_nearly_equal(buffer_1, value_4 + 32) && AT(uint8, pointer_safely_4, 334) != 1 ||
                (apply_recorded_transform((int64 *)pose_entity, value_4 + 40, buffer_2, (float *)&value_22, buffer_3),
                 AT(uint8, pointer_safely_4, 334) != 1) ||
                (LOW32(pointer_safely) = repair_vehicle_for_rewind(pose_entity, 0, buffer_3), (uint32)pointer_safely)) {
                if ((AT(uint8, pose_entity, 176) & 0x10) != 0)
                    AT(uint8, pointer_safely_4, 424) = AT(uint8, value_4, 72) | AT(uint8, pointer_safely_4, 424) & 0xFE;
                ++rewind_int_2f5fd4;
                if (!AT(uint16, value_4, 20))
                    goto LABEL_49;
            LABEL_51:
                value_10 = AT(uint32, value_4, 8) & 0x1FFFF;
                LOW32(pointer_safely_5) = AT(uint32, value_4, 12);
                entity_pool = get_entity_pool_by_type(4, buffer_1);
                get_pose_cache_slot(pose_entity, value_10, pointer_safely_5, entity_pool, value_18, &value_20);
                LOW8(pointer_safely) = AT(uint16, value_4, 20) == 0;
            LABEL_52:
                if ((uint8)pointer_safely) {
                    if (pointer_safely_6) {
                        if ((AT(uint8, pointer_safely_6, 425) & 0x10) != 0) {
                            pointer_safely = read_pointer_safely(pointer_safely_6 + 352);
                            if (pointer_safely) {
                                AT(uint8, pointer_safely, 1304) |= 1u;
                                (*(uint64 *)GAME_E945DB0) = 1;
                                ++rewind_int_2f5dc8;
                            }
                        }
                    }
                }
            LABEL_57:
                *(uint64 *)value_4 = 0;
                AT(uint32, value_4, 16) = 0;
                *(uint64 *)text_1 = 0;
            }
        } else {
            value_1 = value_21;
        }
    LABEL_82:
        value_19 += 80;
        value_3 = value_16 + 1;
    }
    return pointer_safely;
}

// Sets an entity's transform and velocity from a history record.
int64 apply_recorded_transform(int64 *pose_entity, int64 text, int64 normalize_vector4_2, float *pointer_1, int64 text_2) {
    int64 value_1, result, text_3;
    int value_2;
    int128 tracked_entity_slot;
    uint8 buffer_1[64];
    float *pointer_2;

    value_2 = 0;
    text_3 = 0;
    pointer_2 = pointer_1;
    if (text) {
        value_1 = *pose_entity;
        if ((uint32)is_valid_pointer(*pose_entity)) {
            if (AT(uint64, value_1, 376) == GAME_CODE_57A760) {
                build_world_matrix(pose_entity, (float *)text, (uint64 *)normalize_vector4_2, buffer_1);
                game_401050(GAME_EAB6F10);
                game_57A760(pose_entity, buffer_1, 1, 1, 1);
                game_401000(GAME_EAB6F10);
            }
        }
    }
    result = get_entity_handle_limited(pose_entity, &tracked_entity_slot, (int *)text_2);
    if ((uint32)result) {
        result = get_entity_from_handle(&tracked_entity_slot);
        if ((int64 *)result == pose_entity) {
            if (text) {
                set_entity_velocity_vector(&tracked_entity_slot, pointer_2);
                return call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &tracked_entity_slot, 4, &text_3, 0, 0);
            } else {
                return set_entity_velocity(&tracked_entity_slot, 1, *pointer_2, pointer_2[1], pointer_2[2]);
            }
        }
    }
    return result;
}

// Converts four packed words into a float rotation. Careful: this C does not know where the original gets xmm0
// from; the ELF uses the exact code.
// clang-format off
int128  unpack_packed_rotation(int64 _RDI)
{
  int128 result;

  // Never set in the original either: leftovers of the registers.
  memset_zero(result);
  __asm { vpmovsxwd xmm0, qword ptr [rdi+34h] }
  __asm
  {
    vcvtdq2ps xmm0, xmm0
    vmulps  xmm0, xmm0, xmm1
  }
  return result;
}
// clang-format on

// Writes a position and rotation to an entity.
int64 set_entity_pose(int64 arg_1, int64 text, int64 arg_2) {
    return set_entity_pose_with_flag(arg_1, text, arg_2, 1u);
}

// Builds a matrix from position and rotation and writes it to the entity.
int64 set_entity_pose_with_flag(int64 arg_1, int64 text, int64 normalize_vector4_2, uint32 arg_2) {
    uint8 buffer_1[96];

    build_world_matrix((uint128 *)arg_1, (float *)text, (uint64 *)normalize_vector4_2, buffer_1);
    return set_entity_matrix_direct(arg_1, buffer_1, arg_2);
}

// Finds the two recorded frames around a time and the blend factor.
int64 find_history_blend_frames(int64 arg_1, uint64 arg_2, int arg_3, uint32 arg_4, uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1, value_2, value_7, value_9;
    int64 value_3, value_4, value_6, value_8, value_10, value_13, value_14;
    int value_5;
    bool is_same_record_key_2;
    float amount_1, amount_2, amount_3;
    uint64 value_11, value_12;
    float *pointer_3;

    value_1 = arg_4;
    value_2 = 0;
    value_3 = arg_1 + 32LL * arg_3 + 2448;
    value_14 = 32LL * arg_3;
    while (1) {
        value_4 = 928LL * value_1;
        value_5 = *(uint32 *)(value_3 + value_4 + 8);
        if (value_5 || value_1 == (uint32)get_oldest_history_index(arg_1) || value_2 > 2)
            break;
        ++value_2;
        value_1 = (value_1 + 301) % 0x12E;
    }
    value_6 = value_3 + value_4;
    value_7 = 0;
    LOW32(value_8) = arg_4;
    do {
        if ((uint32)value_8 == AT(uint32, arg_1, 2432))
            break;
        if (value_7 > 3)
            break;
        ++value_7;
        value_8 = ((int)value_8 + 1) % 0x12Eu;
    } while (!*(uint32 *)(value_3 + 928 * value_8 + 8));
    value_9 = 0;
    value_10 = (uint32)value_8;
    is_same_record_key_2 = 0;
    if ((uint32)value_8 != arg_4) {
        is_same_record_key_2 = is_same_record_key(value_6, 928LL * (uint32)value_8 + value_14 + arg_1 + 2448);
        value_9 = 0;
    }
    if (value_5 && (is_same_record_key_2 || value_1 == arg_4)) {
        amount_1 = 0.0;
        if (!is_same_record_key_2)
            LOW32(value_8) = value_1;
        *pointer_1 = value_1;
        *pointer_2 = value_8;
        if (is_same_record_key_2) {
            value_11 = *(uint64 *)(arg_1 + 8LL * value_1);
            value_12 = arg_2 - value_11;
            if (arg_2 > value_11) {
                if ((int64)(arg_2 - value_11) < 0)
                    amount_2 = (float)((value_12 >> 1) | value_12 & 1) + (float)((value_12 >> 1) | value_12 & 1);
                else
                    amount_2 = (float)(int64)value_12;
                value_13 = *(uint64 *)(arg_1 + 8 * value_10) - value_11;
                if (value_13 < 0)
                    amount_3 = (float)(((uint64)value_13 >> 1) | value_13 & 1) + (float)(((uint64)value_13 >> 1) | value_13 & 1);
                else
                    amount_3 = (float)value_13;
                amount_1 = amount_2 / amount_3;
            }
        }
        *pointer_3 = amount_1;
        return 1;
    }
    return value_9;
}

// ============================================================================
//  Vehicle Damage
// ============================================================================

// Probably: replaces a function pointer in a game object during rewind and restores it.
int64 swap_vehicle_damage_handler(int arg_1) {
    int64 current_rewind_history_data, pointer_safely, value_1, value_2, result;

    current_rewind_history_data = rewind_history_data;
    pointer_safely = read_pointer_safely(GAME_E946048);
    if (pointer_safely == 0 || arg_1 == 0) {
        if (arg_1 == 0 && pointer_safely != 0) {
            value_2 = AT(uint64, current_rewind_history_data, 2044248);
            if (value_2) {
                if (AT(uint64, pointer_safely, 134648) == GAME_411550)
                    goto LABEL_7;
            }
        }
    } else {
        value_1 = AT(uint64, pointer_safely, 134648);
        if (value_1 != GAME_411550) {
            AT(uint64, current_rewind_history_data, 2044248) = value_1;
            value_2 = GAME_411550;
        LABEL_7:
            AT(uint64, pointer_safely, 134648) = value_2;
        }
    }
    result = 3 * (uint32)(arg_1 != 0);
    AT(uint32, current_rewind_history_data, 2044232) = result;
    return result;
}

// Removes changed vehicle recipes and adds back the recorded ones.
int64 restore_vehicle_recipes(int64 tracked_entity_slot, int64 arg_1) {
    uint64 i;
    int64 result, entity;
    uint32 vehicle_part_value;
    int *pointer_1;

    pointer_1 = (int *)&data_2447f0;
    for (i = 0;; ++i) {
        result = get_entity_from_handle((uint64 *)tracked_entity_slot);
        if (!result || i >= 2)
            break;
        if (!*(uint32 *)(arg_1 + 4 * i))
            goto LABEL_10;
        entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
        vehicle_part_value = get_vehicle_part_value(entity, *pointer_1);
        if (!vehicle_part_value)
            goto LABEL_8;
        if (vehicle_part_value != *(uint32 *)(arg_1 + 4 * i)) {
            call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)tracked_entity_slot, 3, vehicle_part_value, 0, 0);
        LABEL_8:
            vehicle_part_value = *(uint32 *)(arg_1 + 4 * i);
            if (!vehicle_part_value)
                goto LABEL_10;
        }
        call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)tracked_entity_slot, 3, vehicle_part_value, 0, 0);
    LABEL_10:
        ++pointer_1;
    }
    return result;
}

// Finds the recorded vehicle in the pool and checks it is unchanged.
int64 resolve_recorded_vehicle(int64 arg_1) {
    uint32 value_1, value_2;
    uint64 typed_pool_entry;
    int64 typed_pool_entry_2, entity_model_hash, result;
    uint64 *entity_pool;

    if (!AT(uint32, arg_1, 16))
        return 0;
    entity_pool = get_entity_pool_by_type(2, &value_2);
    if (!entity_pool)
        return 0;
    value_1 = AT(uint16, arg_1, 24);
    if (value_2 <= value_1)
        return 0;
    if (*(uint32 *)(entity_pool[4] + 4LL * AT(uint16, arg_1, 24)) != AT(uint32, arg_1, 12))
        return 0;
    typed_pool_entry = get_typed_pool_entry(entity_pool, value_1, 2);
    if (!typed_pool_entry)
        return 0;
    typed_pool_entry_2 = typed_pool_entry;
    if (AT(uint32, typed_pool_entry, 156) != AT(uint32, arg_1, 8))
        return 0;
    entity_model_hash = get_entity_model_hash(typed_pool_entry);
    result = 0;
    if (entity_model_hash == *(uint64 *)arg_1)
        return typed_pool_entry_2;
    return result;
}

// Checks a vehicle has the components needed for damage restore.
int64 can_vehicle_take_damage_state(int64 recorded_vehicle) {
    uint32 value_1;

    value_1 = 0;
    if ((uint32)is_entity_vehicle(recorded_vehicle) && get_entity_extension(recorded_vehicle, 0xCu))
        return get_entity_extension(recorded_vehicle, 0) || (uint8)(AT(uint8, recorded_vehicle, 250) - 7) < 5u;
    return value_1;
}

// Sets six wheels back to their recorded health and state.
uint8 restore_vehicle_wheels(int64 arg_1, int64 recorded_vehicle, int64 text, int arg_2) {
    uint8 result, value_2, value_10;
    int64 value_1, vehicle_wheel_data, value_3, value_4, value_5, value_6, value_7;
    int value_8, value_9;
    float amount_1;
    int128 *pointer_1;
    int128 *pointer_2;

    result = AT(uint8, arg_1, 40);
    value_1 = 0;
    value_9 = arg_2;
    pointer_2 = (int128 *)text;
    AT(uint8, arg_1, 40) = 0;
    value_10 = result;
    while (value_1 != 6) {
        vehicle_wheel_data = get_vehicle_wheel_data(recorded_vehicle, value_1);
        value_2 = *(uint8 *)(arg_1 + value_1 + 1648);
        if (!vehicle_wheel_data && value_2 != 0xFF && value_10) {
            call_native_int(NATIVE_SET_VEHICLE_DOOR_CONTROL, pointer_2, 5, value_1, 0, AS_UINT32((float)value_2 / 200.0));
            vehicle_wheel_data = get_vehicle_wheel_data(recorded_vehicle, value_1);
        }
        result = get_wheel_health_byte(vehicle_wheel_data);
        if (vehicle_wheel_data && value_2 != 0xFF) {
            if (value_2 - (uint32)result + 2 > 4 || !value_2 && result) {
                ++rewind_int_2f5d70;
                if (value_9) {
                    if (value_2) {
                        value_8 = 64;
                        amount_1 = (float)value_2 / 200.0;
                        game_401050(GAME_EAB6F10);
                        game_3A18FF0(vehicle_wheel_data, 0, &value_8, 0, 1, amount_1);
                        result = game_401000(GAME_EAB6F10);
                        goto LABEL_22;
                    }
                LABEL_20:
                    pointer_1 = pointer_2;
                    value_3 = NATIVE_SET_VEHICLE_DOOR_SHUT;
                    value_5 = 4;
                    value_6 = value_1;
                    value_7 = 1;
                    value_4 = 0;
                    goto LABEL_21;
                }
            LABEL_18:
                AT(uint8, vehicle_wheel_data, 88) &= ~0x40u;
                if (!value_2)
                    goto LABEL_20;
                pointer_1 = pointer_2;
                value_3 = NATIVE_SET_VEHICLE_DOOR_CONTROL;
                value_4 = AS_UINT32((float)value_2 / 200.0);
                value_5 = 5;
                value_6 = value_1;
                value_7 = 0;
            LABEL_21:
                result = call_native_int(value_3, pointer_1, value_5, value_6, value_7, value_4);
                goto LABEL_22;
            }
            if (!value_9 && (AT(uint8, vehicle_wheel_data, 88) & 0x40) != 0) {
                ++rewind_int_2f5d70;
                goto LABEL_18;
            }
        }
    LABEL_22:
        ++value_1;
    }
    return result;
}

// Records each tracked vehicle's damage and restores it during rewind. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
uint128 *update_vehicle_damage_rewind(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 current_rewind_history_data, current_rewind_history_data_2, pointer_safely, value_3, current_rewind_history_data_3, j, value_7,
        value_8, recorded_vehicle, current_rewind_history_data_4, value_12, value_13, entity_extension, value_19;
    int64 value_20, recorded_vehicle_2, recorded_vehicle_3, entity_component_data, entity_component_data_2, pointer_safely_2,
        pointer_safely_3, value_24, current_rewind_history_data_5, i4, value_27, component_item_list, value_30, value_33;
    int64 recorded_vehicle_4, current_rewind_history_data_6, entity_component_data_3, entity_component_data_4, pointer_safely_4,
        pointer_safely_5, vehicle_part_model, value_48, current_rewind_history_data_7, entity_extension_2, entity_extension_3, value_49,
        world_record_count, m;
    int64 value_51, n, value_53, jj, pointer_safely_6, pointer_safely_7, current_rewind_history_data_8, value_63, mm,
        current_rewind_history_data_9, value_67, value_69, current_rewind_history_data_10, recorded_vehicle_5;
    int64 value_75, value_77, value_80, recorded_vehicle_6, value_88, current_rewind_history_data_11, value_90, value_92, value_94,
        value_95, value_102, value_103, value_104, pointer_safely_10;
    int64 i3, entity_extension_4, current_rewind_history_data_12, component_item_list_2, value_106, current_rewind_history_data_14,
        value_114, value_115, value_118, current_rewind_history_data_15, value_121, current_rewind_history_data_16, value_124, value_125;
    int64 current_rewind_history_data_17, component_item_list_3, pointer_safely_11, current_rewind_history_data_18, value_126, value_127,
        recorded_vehicle_7;
    bool value_1, does_health_need_restore_2, value_22, value_83;
    uint32 value_2, i, vehicle_part_value, value_29, item_definition_hash, value_43, value_46, value_47, value_65, value_66, value_73,
        value_74, item_definition_hash_2;
    uint32 value_81, uint_safely, i2, pointer_safely_9, value_93, value_97, value_109, value_129;
    int16 value_4;
    int value_5, value_6, value_16, value_25, value_26, value_32, value_34, value_35, value_36, value_37, ii, value_38, value_41;
    int value_45, is_vehicle_component_bit_set_2, is_valid, value_50, value_52, ped_task_list, value_57, value_58, value_59, value_60,
        value_61, value_62, entity_bone_index, value_68;
    int value_71, value_79, value_82, value_84, value_85, value_86, value_89, value_91, value_96, deform_part_mask, value_98, value_99,
        value_100, value_101;
    int current_rewind_history_data_13, value_108, value_110, value_111, value_112, value_116, value_117, value_120, value_122, value_123,
        has_recent_history_entry_2;
    char value_9, value_10, value_11, value_14, value_18, value_21, value_23, value_44, value_54, is_entity_on_fire, value_55;
    uint64 value_15, value_31, k, value_40, value_56, kk, nn, value_70, value_72, value_76, value_78, i1, time_microseconds, value_119;
    int64 value_17;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int value_28, has_deformation_data_2, value_107, value_128;
    int32 value_39, value_105;
    uint8 value_42, value_87;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int value_64, value_113;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    char *text_1;
    uint128 *result;
    uint8 *pointer_1;
    char *text_2;
    uint32 *pointer_2;
    char *text_3;
    int *pointer_safely_8;
    uint128 *pointer_3;
    float *component_state_pointer;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint128 *pointer_7;
    uint32 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    value_73 = 0;
    value_94 = 0;
    value_95 = 0;
    current_rewind_history_data = rewind_history_data;
    value_123 = arg_3;
    value_119 = arg_1;
    time_microseconds = get_time_microseconds();
    value_129 = arg_2;
    if (arg_2)
        value_1 = AT(uint32, current_rewind_history_data, 2044232) != 3;
    else
        value_1 = 0;
    value_2 = 0;
    current_rewind_history_data_2 = rewind_history_data;
    current_rewind_history_data_15 = current_rewind_history_data;
    if ((*(uint64 *)GAME_DB474E0))
        pointer_safely = read_pointer_safely(GAME_DB474E8);
    else
        pointer_safely = 0;
    AT(uint32, current_rewind_history_data_2, 1456320) = 0;
    text_1 = (char *)0x1638C8LL + current_rewind_history_data_2;
    for (i = 0; pointer_safely && i <= 0x7F && value_2 <= 0x3F; ++i) {
        if ((AT(uint8, pointer_safely, 236) & 0x10) == 0) {
            AT(uint32, current_rewind_history_data_2, 1456320) = value_2 + 1;
            value_3 = 16LL * value_2++;
            value_4 = AT(uint16, pointer_safely, 200);
            *(uint32 *)&text_1[value_3] = AT(uint32, pointer_safely, 192);
            *(uint16 *)&text_1[value_3 + 4] = value_4;
            *(uint16 *)&text_1[value_3 + 6] = 0;
            *(uint64 *)&text_1[value_3 + 8] = pointer_safely;
        }
        pointer_safely = read_pointer_safely(pointer_safely);
    }
    if (value_129) {
        value_5 = 1;
        current_rewind_history_data_3 = current_rewind_history_data_15;
    } else {
        current_rewind_history_data_3 = current_rewind_history_data_15;
        value_111 = AT(uint32, current_rewind_history_data_15, 2044232);
        if (!value_111)
            goto LABEL_17;
        value_112 = value_111 - 1;
        AT(uint32, current_rewind_history_data_15, 2044232) = value_112;
        if (value_112)
            goto LABEL_17;
        value_5 = 0;
    }
    swap_vehicle_damage_handler(value_5);
LABEL_17:
    *(uint32 *)((char *)0x1638C4LL + current_rewind_history_data_3) =
        ((uint8) * (uint32 *)((char *)0x1638C4LL + current_rewind_history_data_3) + 1) & 0x1F;
    does_health_need_restore_2 = !value_1;
    value_6 = value_129;
    if (!does_health_need_restore_2) {
        for (j = 42; j != 347946; j += 10872)
            AT(uint8, current_rewind_history_data_3, j) = 1;
    }
    value_7 = 0;
    value_121 = current_rewind_history_data_3 + 216;
    result = (uint128 *)(current_rewind_history_data_3 + 1124);
    value_118 = current_rewind_history_data_3 + 64;
    while (value_7 != 32) {
        pointer_7 = result;
        value_8 = current_rewind_history_data_3 + 10872 * value_7;
        if (value_6 || AT(uint8, value_8, 29) || AT(uint8, value_8, 39) || AT(uint8, value_8, 46) || AT(uint32, value_8, 56))
            recorded_vehicle = resolve_recorded_vehicle(current_rewind_history_data_3 + 10872 * value_7);
        else
            recorded_vehicle = 0;
        value_9 = AT(uint8, value_8, 44);
        value_126 = current_rewind_history_data_3 + 10872 * value_7;
        recorded_vehicle_7 = recorded_vehicle;
        value_114 = value_7;
        AT(uint8, value_8, 44) = (value_9 == 0) + value_9 - 1;
        if (!recorded_vehicle) {
            pointer_1 = (uint8 *)(value_8 + 29);
            if (AT(uint8, value_8, 29) || AT(uint8, value_8, 39)) {
                AT(uint8, value_8, 39) = 0;
                AT(uint8, value_8, 29) = 0;
                AT(uint32, value_8, 16) = 0;
                restore_world_record_states(AT(uint32, value_8, 8));
            }
            goto LABEL_85;
        }
        if (value_6) {
            stamp_vehicle_damage_time(recorded_vehicle, AT(uint8, value_8, 45));
            AT(uint8, value_8, 45) = (AT(uint8, value_8, 45) == 0) + AT(uint8, value_8, 45) - 1;
            if (value_7 == *(uint32 *)((char *)0x1638C4LL + current_rewind_history_data_3))
                retry_vehicle_damage_restore(current_rewind_history_data_3 + 10872 * value_7, recorded_vehicle);
        } else if (AT(uint8, value_8, 29)) {
            stamp_vehicle_damage_time(recorded_vehicle, AT(uint8, value_8, 45));
            AT(uint8, value_8, 45) = (AT(uint8, value_8, 45) == 0) + AT(uint8, value_8, 45) - 1;
        }
        if (!AT(uint8, value_8, 29) || get_time_microseconds() - time_microseconds > 0x383)
            goto LABEL_80;
        current_rewind_history_data_4 = rewind_history_data;
        AT(uint32, value_8, 48) = AT(uint32, rewind_history_data, 2044228);
        if (AT(uint8, value_8, 31)) {
            value_10 = AT(uint8, value_8, 30);
            if (value_10) {
                AT(uint8, value_8, 30) = value_10 - 1;
                goto LABEL_79;
            }
        }
        current_rewind_history_data_18 = current_rewind_history_data_4;
        if (value_123 && AT(uint8, value_8, 41) &&
            (uint32)has_recent_history_entry(current_rewind_history_data_3 + 10872 * value_7, value_119))
            goto LABEL_79;
        value_11 = AT(uint8, value_8, 32);
        AT(uint8, value_8, 32) = value_11 - 1;
        if (!value_11 && !(uint32)can_vehicle_take_damage_state(recorded_vehicle)) {
            ++rewind_int_2f5f84;
            goto LABEL_78;
        }
        if (!(uint32)can_vehicle_take_damage_state(recorded_vehicle)) {
        LABEL_79:
            value_6 = value_129;
            goto LABEL_80;
        }
        get_entity_script_handle(recorded_vehicle, &wide_7);
        if (wide_7 == 0 || (AT(uint8, value_8, 1560) & 1) != 0)
            goto LABEL_78;
        value_12 = current_rewind_history_data_3 + 10872 * value_7;
        pointer_6 = (uint32 *)(value_8 + 216);
        value_13 = current_rewind_history_data_18 + 1457352;
        capture_vehicle_damage_state(recorded_vehicle, value_12, (uint32 *)(current_rewind_history_data_18 + 1457352));
        pointer_8 = (uint32 *)value_13;
        capture_vehicle_deformation(recorded_vehicle, value_13);
        if (!AT(uint32, value_8, 56) && has_broken_listed_parts(recorded_vehicle, pointer_8) &&
            !has_broken_listed_parts(recorded_vehicle, value_8 + 216)) {
            AT(uint32, value_8, 56) = 1;
            AT(uint32, value_8, 60) = (*(uint64 *)GAME_EB99614) + 10;
        }
        if (!value_11) {
            value_19 = (int64)pointer_8;
            value_20 = value_8;
            recorded_vehicle_2 = recorded_vehicle;
            goto LABEL_77;
        }
        value_14 = AT(uint8, value_8, 31);
        value_6 = value_129;
        if (!value_14)
            goto LABEL_70;
        value_15 = 0;
        value_16 = AT(uint32, current_rewind_history_data_18, 1458696) & 3;
        while (value_15 != 200) {
            if (value_15 > 7 || (LOW32(value_17) = 1, !pointer_8[value_15 + 200]))
                value_17 = *(float *)&pointer_8[value_15] > 0.0099999998;
            value_16 |= value_17;
            ++value_15;
        }
        if (value_16)
            goto LABEL_65;
        if (has_deformation_data(recorded_vehicle)) {
            value_14 = AT(uint8, value_8, 31);
        LABEL_65:
            value_18 = value_14 - 1;
            AT(uint8, value_8, 31) = value_18;
            if (value_18)
                goto LABEL_80;
        }
        entity_extension = get_entity_extension(recorded_vehicle, 0x16u);
        restore_world_record_states(AT(uint32, value_8, 8));
        AT(uint8, value_8, 31) = 0;
        if ((uint32)is_valid_pointer(entity_extension)) {
            amount_1 = AT(float, value_8, 52);
            if ((float)(amount_1 - AT(float, entity_extension, 164)) > 0.02)
                call_native_int(NATIVE_SET_VEHICLE_DIRT_LEVEL, &wide_7, 3, LOW32(amount_1), 0, 0);
        }
        AT(uint32, value_8, 52) = 0;
    LABEL_70:
        LOW32(value_125) = 0;
        if (!value_123 || (AT(uint8, current_rewind_history_data_18, 1458696) & 1) != 0)
            has_recent_history_entry_2 = 0;
        else
            has_recent_history_entry_2 = has_recent_history_entry(value_8, value_119);
        if (AT(uint8, value_8, 33) <= 2u) {
            component_item_list = get_component_item_list(recorded_vehicle);
            value_28 = 1;
            if ((AT(uint8, current_rewind_history_data_18, 1458696) & 1) == 0) {
                if (AT(uint8, value_8, 44) || has_any_recorded_damage(value_8 + 216) ||
                    (does_health_need_restore_2 = !has_any_recorded_damage(pointer_8), value_28 = 1, does_health_need_restore_2)) {
                    value_30 = (int64)pointer_8;
                    value_31 = value_29;
                    for (k = 0; k != value_31; ++k) {
                        amount_2 = *(float *)(value_8 + 216 + 4 * k);
                        if (*(float *)(value_30 + 4 * k) > (float)(amount_2 + 0.0099999998)) {
                            LOW32(value_127) = *(uint32 *)(value_30 + 4 * k);
                            *(float *)&component_item_list_3 = amount_2;
                            item_definition_hash = get_item_definition_hash(component_item_list + (uint32)(32 * k));
                            does_health_need_restore_2 =
                                (uint32)does_health_need_restore(item_definition_hash, AS(vec_f4, AS_DOUBLE((uint64)(uint32)value_127)),
                                                                 AS(vec_f4, AS_DOUBLE((uint64)(uint32)component_item_list_3))) == 0;
                            value_30 = (int64)pointer_8;
                            if (!does_health_need_restore_2)
                                goto LABEL_132;
                        }
                    }
                    k = value_31;
                LABEL_132:
                    value_28 = k < value_31;
                }
            }
            LOW32(value_125) = value_28;
            recorded_vehicle = recorded_vehicle_7;
            if (!(has_recent_history_entry_2 & 1 | !value_28)) {
                log_damage_restore_result(value_8, recorded_vehicle_7, pointer_8, 1);
                is_vehicle_component_bit_set_2 = is_vehicle_component_bit_set(recorded_vehicle);
                value_48 = value_8;
                current_rewind_history_data_7 = rewind_history_data;
                LOW32(component_item_list_3) = is_vehicle_component_bit_set_2;
                wide_2 = AT(uint128, rewind_history_data, 1458768);
                wide_1 = AT(uint128, rewind_history_data, 1458752);
                wide_3 = *(uint128 *)((char *)0x164220LL + rewind_history_data + 16);
                AT(uint128, value_48, 88) = *(uint128 *)((char *)0x164220LL + rewind_history_data);
                AT(uint128, value_48, 104) = wide_3;
                AT(uint128, value_48, 120) = wide_1;
                AT(uint128, value_48, 136) = wide_2;
                entity_extension_2 = get_entity_extension(recorded_vehicle, 0x16u);
                amount_3 = AT(float, value_48, 52);
                if (amount_3 <= 0.0) {
                    entity_extension_3 = entity_extension_2;
                    LOW32(pointer_8) = AT(uint32, value_48, 52);
                    is_valid = is_valid_pointer(entity_extension_2);
                    amount_3 = *(float *)&pointer_8;
                    if (is_valid)
                        amount_3 = AT(float, entity_extension_3, 164);
                }
                value_49 = value_126;
                AT(float, value_126, 52) = amount_3;
                value_50 = AT(uint32, value_49, 8);
                world_record_count = (uint32)get_world_record_count();
                for (m = 0;; ++m) {
                    if (m == world_record_count) {
                        sync_player_vehicle_scale_state(&wide_7);
                        if ((uint32)component_item_list_3)
                            call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 0, 0, 0);
                        is_entity_on_fire = call_native_int(NATIVE_IS_ENTITY_ON_FIRE, &wide_7, 2, 0, 0, 0);
                        value_6 = value_129;
                        value_8 = value_126;
                        recorded_vehicle = recorded_vehicle_7;
                        if ((is_entity_on_fire & 1) != 0)
                            call_native_int(NATIVE_STOP_ENTITY_FIRE, &wide_7, 4, 0, 1, 0);
                        call_native_int(NATIVE_SET_VEHICLE_FIXED, &wide_7, 2, 0, 0, 0);
                        if ((uint32)component_item_list_3)
                            call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 1, 0, 0);
                        value_55 = AT(uint8, value_8, 33);
                        AT(uint8, value_8, 44) = 60;
                        AT(uint16, value_8, 30) = 3074;
                        AT(uint32, value_8, 33) = (uint8)(value_55 + 1);
                        ++rewind_int_2f5f8c;
                        goto LABEL_80;
                    }
                    if ((uint32)get_world_record_owner((int64 *)(656 * m + GAME_D5836F0)) == value_50 &&
                        (*(uint8 *)(656 * m + GAME_D5837B7) & 0xFE) != 2) {
                        value_51 = AT(uint32, current_rewind_history_data_7, 1495260);
                        pointer_2 = (uint32 *)((char *)0x16D0E8LL + current_rewind_history_data_7);
                        for (n = 0; value_51 != n; ++n) {
                            if (*pointer_2 == *(uint32 *)(656 * m + GAME_D5837BC)) {
                                value_52 = n;
                                goto LABEL_188;
                            }
                            pointer_2 += 3;
                        }
                        n = AT(uint32, current_rewind_history_data_7, 1495260);
                        value_52 = AT(uint32, current_rewind_history_data_7, 1495260);
                    LABEL_188:
                        if (value_52 != 256) {
                            if (value_52 == (uint32)value_51) {
                                value_53 = 12 * value_51;
                                text_3 = (char *)0x16D0E8LL + current_rewind_history_data_7;
                                *(uint32 *)&text_3[value_53] = *(uint32 *)(656 * m + GAME_D5837BC);
                                *(uint32 *)&text_3[12 * n + 4] = value_50;
                                value_54 = *(uint8 *)(656 * m + GAME_D5837B7);
                                AT(uint32, current_rewind_history_data_7, 1495260) = value_51 + 1;
                                text_3[value_53 + 8] = value_54;
                                ++rewind_int_2f5f90;
                            }
                            *(uint8 *)(656 * m + GAME_D5837B7) = 2;
                        }
                    }
                }
            }
        }
        reattach_vehicle_parts(value_8, recorded_vehicle, value_8 + 216, pointer_8, 0);
        if (AT(uint8, value_8, 37) >= 0x28u) {
            value_42 = AT(uint8, value_8, 30);
            goto LABEL_229;
        }
        read_item_component_info(&wide_6, recorded_vehicle);
        component_item_list_3 = get_component_item_list(recorded_vehicle);
        vector_6.m128_i32[0] = is_vehicle_component_bit_set(recorded_vehicle);
        value_128 = 0;
        value_32 = 1;
        LOW32(current_rewind_history_data_17) = 0;
        while (value_32 < (int)value_115) {
            value_33 = (uint32)value_32 >> 5;
            value_34 = *(uint32 *)(current_rewind_history_data_18 + (uint32)(4 * value_33) + 1458152) &
                       ~*(uint32 *)(value_8 + (uint32)(4 * value_33) + 1016);
            if (_bittest(&value_34, value_32)) {
                value_35 = value_32;
                if (is_item_entry_empty(&wide_6, value_32)) {
                    break_vehicle_part_locked(wide_6, value_35);
                    LOW32(current_rewind_history_data_17) = current_rewind_history_data_17 + 1;
                    recorded_vehicle_4 = recorded_vehicle_7;
                    AT(uint8, value_8, 40) = 1;
                    read_item_component_info(&wide_6, recorded_vehicle_4);
                }
                value_36 = value_35;
            } else {
                value_37 = value_32;
                if (has_new_vehicle_damage(value_8 + 216, pointer_8, value_32)) {
                    vector_7.m128_i32[0] = 1 << value_37;
                    value_127 = wide_6;
                    for (ii = 83;; ++ii) {
                        value_38 = value_37;
                        if (ii == 95)
                            break;
                        if (value_37 == (int16)game_1E39BF0(recorded_vehicle_7, value_127, ii)) {
                            game_401050(GAME_EAB6F10);
                            game_84B8F70(recorded_vehicle_7, ii);
                        LABEL_162:
                            game_401000(GAME_EAB6F10);
                            value_36 = value_38;
                            goto LABEL_163;
                        }
                    }
                    current_rewind_history_data_6 = rewind_history_data;
                    entity_component_data_3 = get_entity_component_data(recorded_vehicle_7, 0x66u);
                    value_127 = entity_component_data_3;
                    if (entity_component_data_3) {
                        entity_component_data_4 = entity_component_data_3;
                        pointer_safely_11 = read_pointer_safely(entity_component_data_3 + 296);
                        pointer_safely_4 = read_pointer_safely(entity_component_data_4 + 312);
                        pointer_safely_5 = pointer_safely_11;
                    } else {
                        pointer_safely_5 = 0;
                        pointer_safely_4 = 0;
                    }
                    value_39 = vector_7.m128_i32[0];
                    text_2 = (char *)0x1638D0LL + current_rewind_history_data_6;
                    value_40 = 0;
                    value_36 = value_38;
                    while (value_40 < AT(uint32, current_rewind_history_data_6, 1456320)) {
                        if (*((uint32 *)text_2 - 2) == AT(uint32, recorded_vehicle_7, 156) && value_38 == *((int16 *)text_2 - 2))
                            *(uint8 *)(*(uint64 *)text_2 + 236LL) |= 0x10u;
                        ++value_40;
                        text_2 += 16;
                    }
                    if (pointer_safely_4)
                        *(uint32 *)(pointer_safely_4 + 4 * value_33) &= ~value_39;
                    if (pointer_safely_5) {
                        value_41 = *(uint32 *)(pointer_safely_5 + 4 * value_33);
                        if ((value_39 & value_41) != 0) {
                            *(uint32 *)(pointer_safely_5 + 4 * value_33) = value_41 & ~value_39;
                            game_401050(GAME_EAB6F10);
                            game_548D840(AT(uint64, value_127, 8));
                            goto LABEL_162;
                        }
                    }
                LABEL_163:
                    LOW32(current_rewind_history_data_17) = current_rewind_history_data_17 + 1;
                    AT(uint8, value_8, 36) = 0;
                    value_128 = 1;
                } else {
                    value_36 = value_37;
                }
            }
            recorded_vehicle = recorded_vehicle_7;
            value_32 = value_36 + 1;
        }
        value_43 = 0;
        value_44 = 0;
        while (value_43 != 4) {
            value_45 = AT(uint32, value_8, 1576);
            value_46 = AT(uint32, current_rewind_history_data_18, 1458712) & ~value_45;
            if (((255 << value_44) & value_46) != 0) {
                vehicle_part_model = get_vehicle_part_model(recorded_vehicle_7, value_43, (int64 *)&wide_4, &value_122);
                if (vehicle_part_model) {
                    break_vehicle_part_locked(vehicle_part_model,
                                              ((255 << value_44) & value_45) == 0 ? -1 : _tzcnt_u32(value_46 >> value_44));
                    LOW32(current_rewind_history_data_17) = current_rewind_history_data_17 + 1;
                }
            }
            value_8 = value_126;
            recorded_vehicle = recorded_vehicle_7;
            ++value_43;
            value_44 += 8;
        }
        value_47 = current_rewind_history_data_16;
        if ((uint32)current_rewind_history_data_16 && !AT(uint8, value_8, 30)) {
            ped_task_list = copy_ped_task_list(recorded_vehicle, &wide_4);
            value_124 = ped_task_list & (uint32) ~(ped_task_list >> 31);
        } else {
            value_124 = 0;
        }
        value_56 = value_47;
        for (jj = 0; jj != value_124; jj = pointer_safely_11 + 1) {
            pointer_safely_11 = jj;
            value_57 = 0;
            value_58 = 0;
            vector_7.m128_u64[0] = *((uint64 *)&wide_4 + jj);
            while (value_58 != 2) {
                LOW32(value_127) = value_58;
                pointer_safely_6 = vector_7.m128_u64[0] + 4880;
                if (!value_58)
                    pointer_safely_6 = vector_7.m128_u64[0] + 4840;
                pointer_safely_7 = read_pointer_safely(pointer_safely_6);
                value_59 = 0;
                if (pointer_safely_7) {
                    pointer_safely_8 = (int *)read_pointer_safely(pointer_safely_7);
                    if (pointer_safely_8)
                        value_59 = *pointer_safely_8;
                }
                value_60 = 0;
                for (kk = 0; value_59 && kk < value_56; ++kk) {
                    if ((uint32)read_uint_safely(component_item_list_3 + (value_60 & 0xFFFFFFE0)) == value_59)
                        value_57 |= *(float *)&pointer_8[kk] > (float)((float)(*(float *)(value_121 + 4 * kk) * 1.05) + 1.0);
                    value_60 += 32;
                }
                value_8 = value_126;
                recorded_vehicle = recorded_vehicle_7;
                value_58 = value_127 + 1;
            }
            if (value_57 && vector_6.m128_i32[0]) {
                call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 0, 0, 0);
            } else if (!value_57) {
                continue;
            }
            stamp_vehicle_damage_time(recorded_vehicle, 1);
            AT(uint8, value_8, 45) = 2;
            game_401050(GAME_EAB6F10);
            game_85172D0(vector_7.m128_u64[0]);
            game_401000(GAME_EAB6F10);
            LOW32(current_rewind_history_data_17) = current_rewind_history_data_17 + 1;
            if (vector_6.m128_i32[0])
                call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 1, 0, 0);
            value_128 = 1;
        }
        value_42 = 2;
        if (!value_128)
            value_42 = AT(uint8, value_8, 30);
        value_61 = current_rewind_history_data_17;
        AT(uint8, value_8, 30) = value_42;
        rewind_int_2f5f9c += value_61;
        value_6 = value_129;
        if (value_61) {
            ++AT(uint8, value_8, 37);
            goto LABEL_80;
        }
    LABEL_229:
        if (value_42) {
            AT(uint8, value_8, 30) = value_42 - 1;
            value_62 = value_42;
            goto LABEL_297;
        }
        value_62 = 0;
        current_rewind_history_data_8 = current_rewind_history_data_18;
        if (AT(uint8, value_8, 35) <= 7u) {
            read_item_component_info(&wide_4, recorded_vehicle);
            LOW32(component_item_list_3) = 0;
            value_63 = 120;
            for (mm = 1; mm < value_113 && (int)component_item_list_3 <= 7; ++mm) {
                if ((*(uint32 *)(value_8 + 4 * ((uint32)mm >> 5) + 1016) & (1 << mm) &
                     ~*(uint32 *)(current_rewind_history_data_18 + 4 * ((uint32)mm >> 5) + 1458152)) != 0 &&
                    !is_item_entry_empty(&wide_4, mm)) {
                    entity_bone_index = call_native_int(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, &wide_7, 3,
                                                        *(uint32 *)(*((uint64 *)&wide_4 + 1) + value_63), 0, 0);
                    if (entity_bone_index > 0) {
                        call_native_int(NATIVE_BREAK_ENTITY_FRAGMENT_AT_BONE, &wide_7, 4, entity_bone_index & 0x7FFFFFFF, 1, 0);
                        LOW32(component_item_list_3) = component_item_list_3 + 1;
                        ++rewind_int_2f5fa0;
                    }
                    recorded_vehicle = recorded_vehicle_7;
                    read_item_component_info(&wide_4, recorded_vehicle_7);
                }
                value_63 += 112;
            }
            if (AT(uint8, value_8, 36) > 1u)
                goto LABEL_262;
            current_rewind_history_data_9 = rewind_history_data;
            read_item_component_info(&wide_4, recorded_vehicle);
            value_64 = value_113;
            value_65 = 0;
            current_rewind_history_data_17 = current_rewind_history_data_9;
            vector_7.m128_u64[0] = current_rewind_history_data_9 + 1492816;
            value_127 = wide_4;
            value_66 = 1;
            LOW32(pointer_safely_11) = 0;
            while ((int)value_66 < value_64 && value_65 < 0x28) {
                value_67 = value_66 >> 5;
                value_68 = *(uint32 *)(value_8 + 4 * value_67 + 1048) | *(uint32 *)(value_8 + 4 * value_67 + 1080);
                if (_bittest(&value_68, value_66)) {
                    if (((1 << value_66) & (*(uint32 *)(current_rewind_history_data_18 + (uint32)(4 * value_67) + 1458216) |
                                            *(uint32 *)(current_rewind_history_data_18 + (uint32)(4 * value_67) + 1458184) |
                                            *(uint32 *)(value_8 + (uint32)(4 * value_67) + 1016) |
                                            *(uint32 *)(current_rewind_history_data_18 + (uint32)(4 * value_67) + 1458152))) == 0) {
                        value_69 = game_17E6500(value_127, value_66);
                        if (value_69 == -1) {
                            game_42651B0(AT(uint32, recorded_vehicle_7, 156), value_66);
                            LOW32(pointer_safely_11) = pointer_safely_11 + 1;
                        } else {
                            pointer_3 = pointer_7;
                            for (nn = 0; nn != 16 && (*((uint32 *)pointer_3 - 3) != value_66 ||
                                                      ((1 << value_66) & *(uint32 *)(value_126 + 4 * value_67 + 1080)) != 0);
                                 ++nn)
                                pointer_3 = (uint128 *)((char *)pointer_3 + 28);
                            value_70 = vector_7.m128_u64[0] + 48LL * value_65;
                            wide_6 = block_241060;
                            *(uint128 *)value_70 = 0u;
                            AT(uint128, value_70, 16) = 0u;
                            AT(uint128, value_70, 16) = 0u;
                            AT(uint128, value_70, 32) = 0u;
                            value_71 = 2;
                            if (nn <= 0xF) {
                                wide_6 = *pointer_3;
                                value_71 = *((uint32 *)pointer_3 - 1);
                                AT(uint32, value_70, 36) = *((uint32 *)pointer_3 - 2);
                            }
                            ++value_65;
                            *(uint128 *)value_70 = wide_6;
                            AT(uint16, value_70, 16) = value_66;
                            AT(uint64, value_70, 24) = value_69;
                            AT(uint32, value_70, 32) = value_71;
                        }
                    }
                    value_8 = value_126;
                }
                ++value_66;
            }
            recorded_vehicle = recorded_vehicle_7;
            if (value_65) {
                current_rewind_history_data_10 = current_rewind_history_data_17;
                value_72 = vector_7.m128_u64[0];
                recorded_vehicle_5 = recorded_vehicle_7;
                AT(uint128, current_rewind_history_data_17, 1492592) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492608) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492784) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492800) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492752) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492768) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492720) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492736) = 0u;
                *(uint128 *)((char *)0x16C6D0LL + current_rewind_history_data_10) = 0u;
                *(uint128 *)((char *)0x16C6D0LL + current_rewind_history_data_10 + 16) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492656) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492672) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492624) = 0u;
                AT(uint128, current_rewind_history_data_10, 1492640) = 0u;
                AT(uint64, current_rewind_history_data_10, 1492592) = 128;
                AT(uint32, current_rewind_history_data_10, 1492608) = 1;
                AT(uint16, current_rewind_history_data_10, 1492612) = AT(uint16, recorded_vehicle, 248);
                AT(uint32, current_rewind_history_data_10, 1492656) = value_65;
                AT(uint32, current_rewind_history_data_10, 1492660) = value_65;
                *(uint64 *)((char *)0x16C6B8LL + current_rewind_history_data_10) = value_72;
                fix_vehicle_part_locked(recorded_vehicle_5, current_rewind_history_data_10 + 1492592);
                rewind_int_2f5fa4 += value_65;
            }
            if ((uint32)pointer_safely_11 + value_65) {
                does_health_need_restore_2 = (AT(uint8, value_8, 36))++ == 0xFF;
                value_128 = !does_health_need_restore_2;
            } else {
            LABEL_262:
                value_128 = 0;
            }
            current_rewind_history_data_17 = get_component_item_list(recorded_vehicle);
            if (value_73) {
                value_74 = value_73;
                LOW32(current_rewind_history_data_16) = is_vehicle_component_bit_set(recorded_vehicle);
                value_75 = (int64)pointer_8;
                value_76 = value_74;
                value_77 = 0;
                value_78 = 0;
                value_79 = 0;
                LOW32(value_124) = 0;
                while (value_78 < value_76 && value_79 < 24) {
                    amount_4 = *(float *)(value_75 + 4 * value_78);
                    vector_1 = (Vec128) * (uint32 *)(value_121 + 4 * value_78);
                    amount_5 = (float)(vector_1.m128_f32[0] * 0.0020000001) + 0.059999999;
                    if ((float)(amount_4 - vector_1.m128_f32[0]) > amount_5 || (float)(vector_1.m128_f32[0] - amount_4) > amount_5) {
                        value_127 = value_77;
                        value_80 = current_rewind_history_data_17 + ((uint32)value_77 & 0xFFFFFFE0);
                        vector_7 = vector_1;
                        *(float *)&pointer_safely_11 = amount_4;
                        item_definition_hash_2 = get_item_definition_hash(value_80);
                        if (item_definition_hash_2 == -1082274749 ||
                            (value_81 = item_definition_hash_2,
                             (uint32)does_health_need_restore(item_definition_hash_2,
                                                              AS(vec_f4, AS_DOUBLE((uint64)(uint32)pointer_safely_11)),
                                                              AS(vec_f4, *(double *)vector_7.m128_u64)))) {
                            recorded_vehicle = recorded_vehicle_7;
                        } else {
                            vector_2 = (Vec128)0x44F8C000u;
                            vector_3 = vector_7;
                            if (value_81 != 442200780)
                                vector_2 = vector_7;
                            if (!value_79 && (uint32)current_rewind_history_data_16) {
                                vector_6 = vector_2;
                                call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 0, 0, 0);
                                vector_2 = vector_6;
                                vector_3 = vector_7;
                            }
                            vector_6.m128_i32[0] = value_79 + 1;
                            recorded_vehicle_6 = recorded_vehicle_7;
                            vector_7 = v_blendvps(vector_3, vector_2, v_cmpltss((Vec128)0x44F8C000u, vector_3));
                            stamp_vehicle_damage_time(recorded_vehicle_7, 1);
                            AT(uint8, value_126, 45) = 2;
                            uint_safely = read_uint_safely(value_80);
                            apply_vehicle_impact(&wide_7, uint_safely, vector_7.m128_f32[0]);
                            does_health_need_restore_2 = value_81 == -968380192;
                            recorded_vehicle = recorded_vehicle_6;
                            value_79 = vector_6.m128_i32[0];
                            LOW32(value_124) =
                                (does_health_need_restore_2 && *(float *)&pointer_safely_11 >= 1000.0 && vector_7.m128_f32[0] < 1000.0) |
                                (uint32)value_124;
                        }
                        value_75 = (int64)pointer_8;
                        value_77 = value_127;
                    } else {
                        value_75 = (int64)pointer_8;
                    }
                    ++value_78;
                    value_77 += 32;
                }
                if (value_79 && (uint32)current_rewind_history_data_16)
                    call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, &wide_7, 3, 1, 0, 0);
                value_82 = value_79;
                if ((uint32)value_124)
                    reset_vehicle_visual_damage(recorded_vehicle);
                value_8 = value_126;
            } else {
                value_83 = 1;
                for (i1 = 0; i1 <= 0xC7 && value_83; ++i1)
                    value_83 = *(float *)(value_121 + 4 * i1) <= 0.0;
                value_82 = 0;
                if (!value_83) {
                    value_82 = 1;
                    stamp_vehicle_damage_time(recorded_vehicle, 1);
                    AT(uint8, value_8, 45) = 2;
                    apply_vehicle_impact(&wide_7, 0xD95D39A4, 0.125);
                }
            }
            value_62 = value_82 + component_item_list_3 + value_128;
            AT(uint8, value_8, 35) += value_62 != 0;
            AT(uint8, value_8, 30) = 2 * (value_62 != 0);
        LABEL_297:
            current_rewind_history_data_8 = current_rewind_history_data_18;
        }
        value_84 = AT(uint32, current_rewind_history_data_8, 1458696);
        value_128 = value_62;
        if ((value_84 & 1) == 0 && ((AT(uint32, value_8, 1560) ^ value_84) & 2) != 0)
            AT(uint8, recorded_vehicle, 236) ^= 0x80u;
        for (i2 = 0; i2 != 4; ++i2) {
            value_85 = AT(uint32, value_8, 1572);
            value_86 = value_85 ^ AT(uint32, current_rewind_history_data_18, 1458708);
            if (_bittest(&value_86, i2)) {
                game_401050(GAME_EAB6F10);
                game_1E344B0(recorded_vehicle, !_bittest(&value_85, i2), i2, 1);
                game_401000(GAME_EAB6F10);
            }
        }
        value_87 = AT(uint8, value_8, 34);
        if (value_87 >= 5u) {
        LABEL_337:
            value_6 = value_129;
        } else {
            value_88 = value_8 + 1656;
            if ((uint32)get_max_sample_difference(current_rewind_history_data_18 + 1458792, value_8 + 1656) >= 5) {
                if ((value_87 != 0) | (uint8)has_recent_history_entry_2 ^ 1) {
                    value_89 = value_125;
                } else {
                    has_deformation_data_2 = has_deformation_data(recorded_vehicle_7);
                    value_89 = has_deformation_data_2 | value_125;
                }
                value_6 = value_129;
                if (value_89) {
                    recorded_vehicle = recorded_vehicle_7;
                    LOW32(value_125) = 1;
                    goto LABEL_340;
                }
                current_rewind_history_data_11 = rewind_history_data;
                lock_fragment_manager(1);
                LOW32(current_rewind_history_data_17) = get_vehicle_deformation_vertices(recorded_vehicle_7, &wide_6);
                value_90 = *((uint64 *)&wide_6 + 1);
                current_rewind_history_data_16 = current_rewind_history_data_11;
                value_91 = 0;
                vector_7.m128_i32[0] = 0;
                value_125 = value_115;
                has_recent_history_entry_2 = ~(value_116 | value_117);
                value_124 = current_rewind_history_data_11 + 1494736;
                value_92 = current_rewind_history_data_11 + 1468016;
                pointer_safely_9 = 0;
                component_item_list_3 = value_92;
                value_93 = 0;
                while (1) {
                    pointer_safely_11 = value_93;
                    if (!(uint32)current_rewind_history_data_17 || pointer_safely_9 >= vector_6.m128_i32[0])
                        break;
                    LOW32(value_127) = value_93;
                    if ((uint32)get_deform_part_info((int64 *)&wide_6, pointer_safely_9, &value_122, &value_120)) {
                        if (pointer_safely_9 && value_125) {
                            value_96 = has_recent_history_entry_2 & AT(uint32, value_8, 1564);
                            deform_part_mask = get_deform_part_mask(&wide_6, pointer_safely_9, value_94, value_95);
                            if ((deform_part_mask & value_96) != 0 && (uint32)value_127 < 0x10) {
                                LOW32(value_127) = value_127 + 1;
                                *((uint32 *)&wide_4 + pointer_safely_11) = pointer_safely_9;
                            }
                            value_8 = value_126;
                        }
                        value_97 = 4 * value_91;
                        value_98 = 0;
                        LOW32(pointer_safely_11) = pointer_safely_9;
                        *(uint16 *)(value_124 + 2LL * vector_7.m128_u32[0]) = pointer_safely_9;
                        value_99 = 3 * value_91;
                        value_100 = 3 * value_122;
                        value_101 = value_120;
                        while (value_98 != value_101) {
                            value_102 = 0;
                            value_103 = component_item_list_3 + 4LL * value_97;
                            value_104 = (uint32)(4 * value_91);
                            while (value_102 != 3) {
                                *(float *)(value_103 + 4 * value_102) =
                                    (float)((float)*(int16 *)(value_88 + 2LL * (uint32)(value_99 + value_102)) / 4000.0) +
                                    *(float *)(value_90 + 4LL * (uint32)(value_100 + value_102));
                                ++value_102;
                            }
                            ++value_98;
                            ++value_91;
                            value_99 += 3;
                            value_100 += 3;
                            value_97 += 4;
                            *(uint32 *)(component_item_list_3 + 4 * value_104 + 12) = *(uint32 *)(component_item_list_3 + 4 * value_104);
                        }
                        ++vector_7.m128_i32[0];
                        pointer_safely_9 = pointer_safely_11;
                    }
                    value_93 = value_127;
                    ++pointer_safely_9;
                }
                lock_fragment_manager(0);
                if ((uint32)current_rewind_history_data_17) {
                    recorded_vehicle = recorded_vehicle_7;
                    pointer_safely_10 = pointer_safely_11;
                    for (i3 = 0; pointer_safely_10 != i3; ++i3) {
                        entity_extension_4 = get_entity_extension(recorded_vehicle, 1u);
                        if ((uint32)is_valid_pointer(entity_extension_4)) {
                            LOW32(value_127) = *((uint32 *)&wide_4 + i3);
                            game_401050(GAME_EAB6F10);
                            game_8441F00(entity_extension_4, value_127, 0);
                            game_401000(GAME_EAB6F10);
                        }
                        recorded_vehicle = recorded_vehicle_7;
                    }
                    current_rewind_history_data_12 = current_rewind_history_data_16;
                    current_rewind_history_data_13 = current_rewind_history_data_17;
                    component_item_list_2 = component_item_list_3;
                    value_105 = vector_7.m128_i32[0];
                    AT(uint128, current_rewind_history_data_16, 1492592) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492608) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492784) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492800) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492752) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492768) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492720) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492736) = 0u;
                    *(uint128 *)((char *)0x16C6D0LL + current_rewind_history_data_12) = 0u;
                    *(uint128 *)((char *)0x16C6D0LL + current_rewind_history_data_12 + 16) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492656) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492672) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492624) = 0u;
                    AT(uint128, current_rewind_history_data_12, 1492640) = 0u;
                    AT(uint64, current_rewind_history_data_12, 1492592) = 4;
                    AT(uint32, current_rewind_history_data_12, 1492608) = 1;
                    AT(uint16, current_rewind_history_data_12, 1492612) = AT(uint16, recorded_vehicle, 248);
                    AT(uint16, current_rewind_history_data_12, 1492696) = 144;
                    AT(uint32, current_rewind_history_data_12, 1492704) = current_rewind_history_data_13;
                    *(uint32 *)((char *)0x16C6E4LL + current_rewind_history_data_12) = current_rewind_history_data_13;
                    value_106 = value_124;
                    AT(uint64, current_rewind_history_data_12, 1492712) = component_item_list_2;
                    AT(uint32, current_rewind_history_data_12, 1492720) = value_105;
                    AT(uint32, current_rewind_history_data_12, 1492724) = value_105;
                    *(uint64 *)((char *)0x16C6F8LL + current_rewind_history_data_12) = value_106;
                    fix_vehicle_part_locked(recorded_vehicle, current_rewind_history_data_12 + 1492592);
                    ++rewind_int_2f5fac;
                    swap_vehicle_damage_handler(1);
                    ++AT(uint8, value_8, 34);
                    LOW32(value_125) = 0;
                    value_128 = 1;
                    goto LABEL_337;
                }
                LOW32(value_125) = 0;
            }
            value_6 = value_129;
            recorded_vehicle = recorded_vehicle_7;
        }
    LABEL_340:
        value_107 = value_128;
        value_108 = value_125;
        AT(uint8, value_8, 41) = value_125 & !value_128;
        AT(uint8, value_8, 32) += value_108;
        if (!(value_107 | value_108)) {
            if ((AT(uint8, value_8, 1560) & 4) == 0 && (call_native_int(NATIVE_IS_ENTITY_ON_FIRE, &wide_7, 2, 0, 0, 0) & 1) != 0)
                call_native_int(NATIVE_STOP_ENTITY_FIRE, &wide_7, 4, 0, 1, 0);
            component_state_pointer = (float *)get_component_state_pointer(recorded_vehicle);
            if (component_state_pointer) {
                if (*component_state_pointer > 0.0) {
                    amount_6 = AT(float, value_8, 1568);
                    if (amount_6 > (float)(AT(float, current_rewind_history_data_18, 1458704) + 0.5)) {
                        vector_4 = (Vec128)AT(uint32, value_8, 1568);
                        vector_4.m128_f32[0] = amount_6 / *component_state_pointer;
                        vector_5 = (Vec128)0x3F800000u;
                        vector_5.m128_i32[0] = minf(1.0, vector_4.m128_f32[0]);
                        call_native_int(NATIVE_SET_PETROL_LEVEL_FRACTION, &wide_7, 3,
                                        v_andnps(v_cmpltss(vector_4, (Vec128)0), vector_5).m128_u32[0], 0, 0);
                    }
                }
            }
            current_rewind_history_data_14 = current_rewind_history_data_18;
            value_109 = AT(uint32, value_8, 1560);
            value_110 = value_109 ^ AT(uint32, current_rewind_history_data_18, 1458696);
            if ((((uint8)value_109 ^ AT(uint8, current_rewind_history_data_18, 1458696)) & 8) != 0) {
                call_native_int(NATIVE_SET_VEHICLE_ENGINE_ON, &wide_7, 5, (value_109 >> 3) & 1, 1, 0);
                value_109 = AT(uint32, value_8, 1560);
                value_110 = value_109 ^ AT(uint32, current_rewind_history_data_14, 1458696);
            }
            if ((value_110 & 0x10) != 0)
                call_native_int(NATIVE_SET_VEHICLE_SPECIAL_LIGHTS, &wide_7, 3, (value_109 >> 4) & 1, 0, 0);
            pointer_4 = pointer_8;
            pointer_5 = pointer_6;
            reattach_vehicle_parts(value_8, recorded_vehicle, pointer_6, pointer_8, 1);
            if ((uint32)compare_vehicle_damage_states(recorded_vehicle, pointer_5, pointer_4, 1, &wide_4)) {
                value_20 = value_8;
                recorded_vehicle_2 = recorded_vehicle;
                value_19 = (int64)pointer_4;
            LABEL_77:
                abandon_damage_restore(value_20, recorded_vehicle_2, value_19);
            } else {
                ++rewind_int_2f5f88;
            }
        LABEL_78:
            AT(uint8, value_8, 31) = 0;
            AT(uint8, value_8, 29) = 0;
            restore_world_record_states(AT(uint32, value_8, 8));
            goto LABEL_79;
        }
    LABEL_80:
        pointer_1 = (uint8 *)(value_8 + 29);
        if (AT(uint8, value_8, 39)) {
            if ((uint32)can_vehicle_take_damage_state(recorded_vehicle)) {
                get_entity_script_handle(recorded_vehicle, &wide_5);
                if (wide_5 != 0 && (AT(uint8, value_8, 1560) & 1) == 0)
                    restore_vehicle_wheels(value_8, recorded_vehicle, &wide_5, value_6);
            }
        }
    LABEL_85:
        value_21 = AT(uint8, value_8, 39);
        value_22 = value_21 != 0;
        if (!value_6 && value_21)
            value_22 = *pointer_1 != 0;
        AT(uint8, value_8, 39) = value_22;
        if (recorded_vehicle) {
            if (value_129 || *pointer_1 || AT(uint8, value_8, 46)) {
                recorded_vehicle_3 = recorded_vehicle_7;
                entity_component_data = get_entity_component_data(recorded_vehicle_7, 0x66u);
                entity_component_data_2 = get_entity_component_data(recorded_vehicle_3, 0x4Du);
                read_item_component_info(&wide_4, recorded_vehicle_3);
                if ((uint64)wide_4)
                    pointer_safely_2 = read_pointer_safely(wide_4 + 352);
                else
                    pointer_safely_2 = 0;
                if (entity_component_data_2)
                    AT(uint32, entity_component_data_2, 616) = (*(uint64 *)GAME_EB99614);
                lock_fragment_manager(1);
                if (pointer_safely_2) {
                    pointer_safely_3 = read_pointer_safely(pointer_safely_2 + 280);
                    if (entity_component_data) {
                        if (pointer_safely_3)
                            AT(uint32, entity_component_data, 1420) = AT(uint32, pointer_safely_3, 252);
                    }
                }
                lock_fragment_manager(0);
                value_8 = value_126;
            }
            if (AT(uint32, value_8, 56)) {
                if (!*pointer_1) {
                    value_25 = (*(uint64 *)GAME_EB99614);
                    if ((*(uint64 *)GAME_EB99614) - AT(uint32, value_8, 60) >= 0) {
                        current_rewind_history_data_5 = rewind_history_data;
                        if ((*(uint64 *)GAME_EB99614) - *(uint32 *)((char *)0x1F3138LL + rewind_history_data) >= 0) {
                            if ((uint32)can_vehicle_take_damage_state(recorded_vehicle_7)) {
                                value_26 = AT(uint32, value_8, 56);
                                if (value_26 == 2) {
                                    restore_vehicle_recipes(value_8 + 72, value_8 + 64);
                                    AT(uint32, value_8, 56) = 0;
                                    ++rewind_int_2f5fb0;
                                    goto LABEL_120;
                                }
                                if (value_26 != 1 || AT(uint32, value_8, 20) <= 0x1900u) {
                                    get_entity_script_handle(recorded_vehicle_7, value_8 + 72);
                                    AT(uint32, value_8, 56) = 0;
                                    for (i4 = 0; i4 != 8 && AT(uint128, value_126, 72) != 0; i4 += 4) {
                                        vehicle_part_value =
                                            get_vehicle_part_value(recorded_vehicle_7, *(uint32 *)((char *)&data_2447f0 + i4));
                                        AT(uint32, value_118, i4) = vehicle_part_value;
                                        if (vehicle_part_value) {
                                            call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)(value_8 + 72), 3,
                                                            vehicle_part_value, 0, 0);
                                            value_27 = value_126;
                                            AT(uint32, value_126, 56) = 2;
                                            AT(uint32, value_27, 60) = value_25 + 30;
                                        }
                                    }
                                LABEL_120:
                                    value_8 = value_126;
                                    *(uint32 *)((char *)0x1F3138LL + current_rewind_history_data_5) = value_25 + 10;
                                }
                            }
                        }
                    }
                }
            }
        }
        value_6 = value_129;
        value_23 = 15;
        if (!value_129)
            value_23 = (AT(uint8, value_8, 46) == 0) + AT(uint8, value_8, 46) - 1;
        value_24 = value_114;
        AT(uint8, value_8, 46) = value_23;
        current_rewind_history_data_3 = current_rewind_history_data_15;
        value_121 += 10872;
        value_118 += 10872;
        value_7 = value_24 + 1;
        result = (uint128 *)((char *)pointer_7 + 10872);
    }
    return result;
}

// Writes the frame counter into a vehicle component.
int64 stamp_vehicle_damage_time(int64 recorded_vehicle, int arg_1) {
    int64 result;
    int value_1;

    result = get_entity_component_data(recorded_vehicle, 0x4Du);
    if (result) {
        value_1 = (*(uint64 *)GAME_EB99614) - 2;
        if (!arg_1)
            value_1 = (*(uint64 *)GAME_EB99614);
        AT(uint32, result, 608) = value_1;
    }
    return result;
}

// Re-captures a vehicle and tries the damage restore again, up to five times.
void retry_vehicle_damage_restore(int64 arg_1, int64 recorded_vehicle) {
    int128 wide_1;
    uint32 *current_rewind_history_data;

    if (AT(uint8, arg_1, 42)) {
        if (!AT(uint8, arg_1, 29) && AT(uint8, arg_1, 43) <= 5u && (AT(uint8, arg_1, 1560) & 1) == 0) {
            current_rewind_history_data = (uint32 *)rewind_history_data;
            if ((uint32)can_vehicle_take_damage_state(recorded_vehicle)) {
                capture_vehicle_damage_state(recorded_vehicle, arg_1, current_rewind_history_data + 364338);
                current_rewind_history_data[364675] = AT(uint32, arg_1, 1564);
                copy_memory(current_rewind_history_data + 364698, (const void *)(arg_1 + 1656), 0x2400u);
                if ((uint32)compare_vehicle_damage_states(recorded_vehicle, (uint32 *)(arg_1 + 216), current_rewind_history_data + 364338,
                                                          0, &wide_1)) {
                    log_damage_restore_result(arg_1, recorded_vehicle, (int64)(current_rewind_history_data + 364338), 3);
                    ++rewind_int_2f5df8;
                    ++AT(uint8, arg_1, 43);
                    AT(uint8, arg_1, 29) = 1;
                    AT(uint8, arg_1, 32) = 60;
                    AT(uint8, arg_1, 44) = 60;
                    AT(uint8, arg_1, 41) = 0;
                    AT(uint16, arg_1, 35) = 0;
                    AT(uint8, arg_1, 37) = 0;
                }
            }
        }
    }
}

// Fills a record with a vehicle's parts, doors, deformation and wheel state. Careful: this C does not know where
// the original gets edx from; the ELF uses the exact code.
uint64 capture_vehicle_damage_state(int64 recorded_vehicle, int64 arg_1, uint32 *pointer_1) {
    int64 component_item_list, value_2, value_3, value_4, value_5, value_6, recorded_vehicle_2, i, value_7, value_10, value_11, value_12,
        entity_component_data, value_14;
    int64 value_16, value_18, value_21, value_22, value_25, value_26, value_27, recorded_vehicle_3, entity_extension, recorded_vehicle_4,
        value_35, recorded_vehicle_5, value_37, value_38;
    int64 value_39, m, vehicle_wheel_data, value_43, value_45, value_46, component_state_pointer, value_47, current_rewind_history_data,
        entity_component_data_2, value_48, recorded_vehicle_6;
    uint32 value_1, value_17, value_23, value_33, j, k, value_44;
    double sane_component_float;
    float amount_1, amount_2;
    int value_8, value_13, indexed_component_value, value_19, value_24, value_28, value_29, value_30, value_31, value_32, value_34,
        value_42, value_49;
    char value_9, value_36, value_40;
    uint64 value_15, value_20, result;
    int128 wide_1, wide_2;
    bool value_41;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char buffer_1[16];
    int64 buffer_2[2];
    uint8 buffer_3[28];

    value_47 = arg_1;
    current_rewind_history_data = rewind_history_data;
    component_item_list = get_component_item_list(recorded_vehicle);
    read_item_component_info(buffer_1, recorded_vehicle);
    entity_component_data_2 = get_entity_component_data(recorded_vehicle, 0x66u);
    recorded_vehicle_6 = recorded_vehicle;
    component_state_pointer = get_component_state_pointer(recorded_vehicle);
    value_2 = 0;
    value_3 = 360;
    pointer_2 = pointer_1;
    sane_component_float = 0.0;
    pointer_3 = pointer_1;
    value_4 = 32LL * value_1;
    while (value_3) {
        *pointer_2++ = 0;
        --value_3;
    }
    amount_2 = 0.0;
    while (value_4 != value_2) {
        sane_component_float =
            ((uint128 (*)())get_sane_component_float)(component_item_list + ((uint32)value_2 & 0xFFFFFFE0), sane_component_float);
        amount_1 = amount_2;
        *pointer_3 = LOW32(sane_component_float);
        value_2 += 32;
        ++pointer_3;
        amount_2 = maxf(*(float *)&sane_component_float, amount_1);
    }
    value_5 = value_43;
    recorded_vehicle_2 = recorded_vehicle_6;
    if (value_43) {
        for (i = 1; i < value_6; ++i) {
            value_7 = (uint32)i >> 5;
            value_8 = (*(uint16 *)(value_5 + 2 * i) == 0xFFFF) << i;
            pointer_1[value_7 + 200] |= value_8;
        }
    }
    value_9 = -1;
    if (entity_component_data_2) {
        value_10 = 0;
        value_11 = 0;
        value_12 = value_6;
        value_46 = value_6;
        while (value_11 < value_6) {
            entity_component_data = entity_component_data_2;
            value_48 = value_11;
            value_13 = ~(-1 << value_12);
            value_45 = value_12 - 32;
            if (value_12 >= 32)
                value_13 = -1;
            pointer_1[value_10 + 208] = value_13 & read_indexed_component_value(entity_component_data_2, 0x128u, value_10);
            indexed_component_value = read_indexed_component_value(entity_component_data, 0x138u, value_10);
            value_14 = value_48;
            value_6 = value_46;
            recorded_vehicle_2 = recorded_vehicle_6;
            pointer_1[value_10 + 216] = value_13 & indexed_component_value;
            value_12 = value_45;
            ++value_10;
            value_11 = value_14 + 32;
        }
    }
    pointer_4 = pointer_1 + 224;
    value_15 = 0;
    value_16 = current_rewind_history_data + 1456328;
    while (value_15 < AT(uint32, current_rewind_history_data, 1456320)) {
        value_17 = *(int16 *)(value_16 + 16 * value_15 + 4);
        if (*(uint32 *)(value_16 + 16 * value_15) == AT(uint32, recorded_vehicle_2, 156) && value_17 - 256 >= 0xFFFFFF01) {
            value_18 = value_17 >> 5;
            value_19 = pointer_1[value_18 + 208];
            if (_bittest(&value_19, value_17)) {
                if (((1 << value_17) & pointer_1[value_18 + 216]) == 0) {
                    value_20 = value_16 + 16 * value_15;
                    value_21 = 0;
                    value_22 = 0;
                    value_23 = 16;
                    while (value_22 != 16) {
                        value_24 = *(uint32 *)(value_47 + value_21 * 4 + 1112);
                        if (value_24 == value_17 || value_23 == 16 && !value_24 && !pointer_4[value_21])
                            value_23 = value_22;
                        ++value_22;
                        value_21 += 7;
                    }
                    recorded_vehicle_2 = recorded_vehicle_6;
                    if (value_23 <= 0xF) {
                        *(uint32 *)buffer_3 = *(int16 *)(value_16 + 16 * value_15 + 4);
                        value_25 = AT(uint64, value_20, 8);
                        *(uint32 *)&buffer_3[4] = AT(uint32, value_25, 776);
                        value_26 = 16;
                        *(uint64 *)&buffer_3[8] = (AT(uint32, value_25, 236) >> 1) & 3;
                        do {
                            *(uint32 *)&buffer_3[value_26] = 0;
                            value_26 += 4;
                        } while (value_26 != 28);
                        wide_1 = *(uint128 *)buffer_3;
                        value_27 = 7LL * value_23;
                        *(uint128 *)&pointer_4[value_27 + 3] = *(uint128 *)&buffer_3[12];
                        *(uint128 *)&pointer_4[value_27] = wide_1;
                        *(uint128 *)&pointer_4[value_27 + 3] = *(uint128 *)(AT(uint64, value_20, 8) + 304LL);
                    }
                }
            }
        }
        ++value_15;
    }
    recorded_vehicle_3 = recorded_vehicle_2;
    entity_extension = get_entity_extension(recorded_vehicle_2, 0x1Cu);
    LOW32(value_48) = is_ped_aiming_or_armed(recorded_vehicle_3);
    value_28 = 2 * (AT(uint8, recorded_vehicle_3, 236) >> 7);
    value_29 = 8 * get_ped_component_flag(recorded_vehicle_3);
    if ((uint32)is_valid_pointer(entity_extension))
        value_30 = 16 * ((AT(uint8, entity_extension, 96) & 0x38) != 0);
    else
        value_30 = 0;
    value_31 = value_48;
    recorded_vehicle_4 = recorded_vehicle_6;
    pointer_1[336] = value_29 | value_28 | value_48 | value_30;
    if (value_31)
        rewind_int_2f5dfc = ((AT(uint32, recorded_vehicle_4, 232) >> 18) & 0xF) + 1;
    if (amount_2 >= 1000.0) {
        get_entity_script_handle(recorded_vehicle_4, &wide_2);
        if ((call_native_int(NATIVE_IS_ENTITY_ON_FIRE, &wide_2, 2, 0, 0, 0) & 1) != 0)
            *((uint8 *)pointer_1 + 1344) |= 4u;
    }
    if (component_state_pointer)
        value_32 = AT(uint32, component_state_pointer, 4);
    else
        value_32 = 0;
    value_33 = 0;
    pointer_1[338] = value_32;
    while (value_33 != 4) {
        get_vehicle_part_model(recorded_vehicle_6, value_33, buffer_2, &value_49);
        value_34 = value_49;
        value_35 = buffer_2[0];
        for (j = value_49;; pointer_1[340] |= (*(uint16 *)(value_35 + 2LL * j) == 0xFFFF) << value_36) {
            --j;
            if (value_34 <= 0)
                break;
            value_36 = value_9 + value_34--;
        }
        ++value_33;
        value_9 += 8;
        value_49 = value_34 - 1;
    }
    recorded_vehicle_5 = recorded_vehicle_6;
    get_vehicle_deformation_layout(buffer_2, recorded_vehicle_6);
    result = value_44;
    value_37 = 0;
    pointer_1[341] = value_44;
    value_38 = buffer_2[0];
    value_39 = (uint32)(result + 31) >> 5;
    while (value_39 != value_37) {
        value_40 = result;
        value_41 = result < 0x20;
        result -= 32LL;
        value_42 = ~(-1 << value_40);
        if (!value_41)
            value_42 = -1;
        pointer_1[value_37 + 342] = *(uint32 *)(value_38 + 4 * value_37) & value_42 & ~*(uint32 *)(value_47 + 4 * value_37 + 152);
        ++value_37;
    }
    for (k = 0; k != 4; ++k) {
        result = (uint8)(((int128 (*)())get_vehicle_wheel_damage)(recorded_vehicle_5, k, value_39, value_38) > 0.050000001) << k;
        pointer_1[339] |= result;
    }
    for (m = 0; m != 6; ++m) {
        vehicle_wheel_data = get_vehicle_wheel_data(recorded_vehicle_5, m);
        LOW8(result) = get_wheel_health_byte(vehicle_wheel_data);
        *((uint8 *)pointer_1 + m + 1432) = result;
    }
    return result;
}

// Returns a code for how the current damage differs from a recorded one. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
uint64 compare_vehicle_damage_states(int64 recorded_vehicle, uint32 *pointer_1, uint32 *pointer_2, int arg_1, uint128 *pointer_3) {
    int value_1, value_7, value_8, value_12, does_health_need_restore_2, value_14, value_19;
    uint32 value_2, value_4, value_5, value_9, value_10, item_definition_hash, value_15, value_20;
    int value_3;
    int64 value_6, value_11, recorded_vehicle_3, recorded_vehicle_4, value_16, value_17, value_18, component_item_list, value_21,
        recorded_vehicle_5;
    double amount_1, recorded_vehicle_2;
    bool value_13;
    float max_sample_difference;
    uint32 *pointer_4;
    uint128 *pointer_5;
    uint128 *pointer_6;
    uint32 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    char buffer_1[16];
    char buffer_2[8];
    char buffer_3[8];
    uint32 *pointer_11;
    uint128 *pointer_12;

    value_19 = arg_1;
    component_item_list = get_component_item_list(recorded_vehicle);
    read_item_component_info(buffer_3, recorded_vehicle);
    value_1 = pointer_2[336] & ~pointer_1[336];
    *pointer_3 = 0u;
    if ((value_1 & 3) != 0) {
        return 2 - (value_1 & 1u);
    } else {
        pointer_4 = pointer_2;
        recorded_vehicle_5 = recorded_vehicle;
        pointer_12 = pointer_3;
        pointer_11 = pointer_2;
        if (value_18) {
            value_4 = 1;
            value_5 = 112;
            while ((int)value_4 < value_3) {
                value_6 = value_4 >> 5;
                value_7 = *(uint32 *)((char *)pointer_4 + (uint32)(4 * value_6) + 800) &
                          ~*(uint32 *)((char *)pointer_1 + (uint32)(4 * value_6) + 800);
                if (_bittest(&value_7, value_4)) {
                    pointer_5 = pointer_12;
                    *(uint32 *)pointer_12 = value_4;
                    *((uint32 *)pointer_5 + 1) = *(uint32 *)(value_17 + value_5 + 8);
                    return 3;
                }
                if (has_new_vehicle_damage(pointer_1, pointer_4, value_4)) {
                    pointer_6 = pointer_12;
                    *(uint32 *)pointer_12 = value_4;
                    pointer_7 = pointer_11;
                    *((uint32 *)pointer_6 + 1) = *(uint32 *)(value_17 + value_5 + 8);
                    return ((pointer_7[value_6 + 216] & (uint32)(1 << value_4) | 0x500000000uLL) - 1) >> 32;
                }
                pointer_4 = pointer_11;
                ++value_4;
                value_5 += 112;
            }
        }
        if ((pointer_4[340] & ~pointer_1[340]) != 0) {
            *(uint32 *)pointer_12 = _tzcnt_u32(pointer_4[340] & ~pointer_1[340]);
            return 8;
        } else {
            value_8 = pointer_4[341];
            value_9 = 0;
            value_10 = 5;
            while (value_8 != value_9 && value_8 == pointer_1[341]) {
                if ((pointer_4[(value_9 >> 5) + 342] & (1 << value_9) & ~pointer_1[(value_9 >> 5) + 342]) != 0) {
                    recorded_vehicle_3 = recorded_vehicle_5;
                    recorded_vehicle_4 = recorded_vehicle_5;
                    *(uint32 *)pointer_12 = value_9;
                    get_vehicle_deformation_layout(buffer_1, recorded_vehicle_4);
                    value_14 = 0;
                    if (value_9 < value_15) {
                        get_vehicle_deformation_layout(buffer_2, recorded_vehicle_3);
                        value_14 = AT(uint8, value_16, value_10);
                    }
                    *((uint32 *)pointer_12 + 1) = value_14;
                    return 9;
                }
                ++value_9;
                value_10 += 6;
            }
            value_11 = 0;
            value_12 = 0;
            pointer_8 = pointer_1;
            pointer_9 = pointer_4;
            value_21 = 32LL * (uint32)value_21;
            while (value_21 != value_11) {
                *(uint64 *)&amount_1 = (uint32)*pointer_8;
                *(uint64 *)&recorded_vehicle_2 = (uint32)*pointer_9;
                item_definition_hash = -1082274749;
                if (*(float *)&recorded_vehicle_2 > (float)(*(float *)&amount_1 + 0.0099999998)) {
                    LOW32(recorded_vehicle_5) = *pointer_9;
                    value_20 = LOW32(amount_1);
                    item_definition_hash = get_item_definition_hash(component_item_list + ((uint32)value_11 & 0xFFFFFFE0));
                    *(uint64 *)&amount_1 = value_20;
                    *(uint64 *)&recorded_vehicle_2 = (uint32)recorded_vehicle_5;
                    pointer_4 = pointer_11;
                }
                value_13 = ((uint8)pointer_1[336] & (uint8)pointer_4[336] & 4) != 0 &&
                           (item_definition_hash == -968380192 || item_definition_hash == 442200780);
                if (item_definition_hash != -1082274749 && !value_13) {
                    if ((float)(*(float *)&recorded_vehicle_2 - *(float *)&amount_1) >
                            (float)((float)(*(float *)&amount_1 * 0.050000001) + 6.0) ||
                        (does_health_need_restore_2 =
                             does_health_need_restore(item_definition_hash, AS(vec_f4, recorded_vehicle_2), AS(vec_f4, amount_1)),
                         pointer_4 = pointer_11, does_health_need_restore_2)) {
                        pointer_10 = pointer_12;
                        *(uint32 *)pointer_12 = value_12;
                        pointer_10[1] = read_uint_safely(((uint32)value_11 & 0xFFFFFFE0) + component_item_list);
                        pointer_10[2] = *pointer_9;
                        pointer_10[3] = *pointer_8;
                        return 6;
                    }
                }
                ++pointer_9;
                ++pointer_8;
                ++value_12;
                value_11 += 32;
            }
            value_2 = 0;
            if (value_19) {
                max_sample_difference = (float)(int)get_max_sample_difference((int64)(pointer_4 + 360), (int64)(pointer_1 + 360)) * 0.25;
                if (max_sample_difference > 10.0) {
                    *((float *)pointer_12 + 2) = max_sample_difference;
                    return 7;
                }
            }
        }
    }
    return value_2;
}

// Writes the comparison result into a 16 entry diagnostic ring.
int64 log_damage_restore_result(int64 arg_1, int64 recorded_vehicle, int64 arg_2, int arg_3) {
    int64 result, value_2;
    int value_1, value_4;
    int128 wide_1, wide_2;
    uint32 value_3;

    value_3 = arg_3 | ((uint32)compare_vehicle_damage_states(recorded_vehicle, (uint32 *)(arg_1 + 216), (uint32 *)arg_2, 1, &wide_1) << 8) |
              ((uint32)((arg_1 - rewind_history_data) / 10872) << 16);
    wide_2 = wide_1;
    value_4 = (*(uint64 *)GAME_EB99614);
    for (result = 0; result != 24; result += 4) {
        value_1 = *(uint32 *)((char *)&value_3 + result);
        value_2 = result + 24LL * (rewind_int_2f5f80 & 0xF);
        *(uint32 *)((char *)&rewind_data_2f5e00 + value_2) = value_1;
    }
    ++rewind_int_2f5f80;
    return result;
}

// Checks whether a part is broken now but was not in the record.
int64 has_new_vehicle_damage(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result;
    int64 value_1, value_8, value_9, value_10, value_11, value_13, value_14, value_15;
    int value_2, value_3, value_4, value_5, value_6;
    uint32 value_7;
    uint64 value_12;
    float amount_1;
    uint32 *pointer_1;

    result = 0;
    value_1 = arg_3 >> 5;
    value_2 = *(uint32 *)(arg_1 + 4 * value_1 + 800);
    if (!_bittest(&value_2, arg_3)) {
        value_3 = 1 << arg_3;
        if (((1 << arg_3) & *(uint32 *)(arg_2 + 4 * value_1 + 800)) == 0) {
            value_4 = *(uint32 *)(arg_2 + 4 * value_1 + 864);
            if ((value_3 & (value_4 | *(uint32 *)(arg_2 + 4 * value_1 + 832))) != 0) {
                value_5 = *(uint32 *)(arg_1 + 4 * value_1 + 864);
                if ((value_3 & (value_5 | *(uint32 *)(arg_1 + 4 * value_1 + 832))) != 0) {
                    value_6 = value_3 & ~value_5;
                    result = 1;
                    if ((value_4 & value_6) == 0) {
                        value_7 = 0;
                        value_8 = arg_1 + 896;
                        value_9 = arg_2 + 896;
                        value_10 = arg_1 + 908;
                        value_11 = arg_2 + 908;
                        value_12 = 0;
                        while (value_7 != 256) {
                            value_13 = 0;
                            value_14 = 28LL * (value_7 & 0xF);
                            value_15 = value_11 + value_14;
                            pointer_1 = (uint32 *)(value_9 + value_14);
                            while (value_13 != 3 && *(uint32 *)(value_8 + 28LL * (value_7 >> 4)) == arg_3 && *pointer_1 == arg_3) {
                                amount_1 = *(float *)(value_10 + 28 * (value_12 >> 4) + 4 * value_13) - *(float *)(value_15 + 4 * value_13);
                                ++value_13;
                                if (AS_FLOAT(LOW32(amount_1) & 0x7FFFFFFF) > 0.029999999)
                                    return value_7 < 0x100;
                            }
                            ++value_7;
                            ++value_12;
                        }
                        return value_7 < 0x100;
                    }
                } else {
                    return 1;
                }
            }
        }
    }
    return result;
}

// Compares a current and recorded value by field type to decide if restoring is needed.
int64 does_health_need_restore(int item_definition_hash, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    char value_1;

    value_1 = 0;
    if (item_definition_hash) {
        if (vector_1.m128_f32[0] > (float)(vector_2.m128_f32[0] + 0.0099999998)) {
            value_1 = 0;
            if (item_definition_hash != -2051130946) {
                if (item_definition_hash != -2017160917) {
                    switch (item_definition_hash) {
                    case -1463057615:
                        goto LABEL_16;
                    case -1082274749:
                    case -968380192:
                    case 1970334199:
                    case -421658225:
                    case 442200780:
                        return value_1 & 1;
                    case 1754789315:
                    LABEL_16:
                        value_1 = vector_2.m128_f32[0] <= 0.0;
                        return value_1 & 1;
                    }
                    if (item_definition_hash != -582422690) {
                        value_1 = vector_1.m128_f32[0] > (float)((float)(vector_2.m128_f32[0] * 1.05) + 1.0);
                        return value_1 & 1;
                    }
                }
                if (vector_1.m128_f32[0] < 45.0 || (value_1 = 1, vector_2.m128_f32[0] >= 45.0))
                    value_1 = v_cmpless((Vec128)0x42C80000u, vector_1).m128_u8[0] & v_cmpltss(vector_2, (Vec128)0x42C80000u).m128_u8[0];
            }
        }
    }
    return value_1 & 1;
}

// Copies the deformation offsets into the record as words.
int64 capture_vehicle_deformation(int64 recorded_vehicle, int64 arg_1) {
    int64 value_1, value_2, value_5, value_6, i, value_12, value_13;
    bool vehicle_deformation_vertices;
    int value_3, value_4, value_9, value_11, value_14, value_16;
    Vec128 vector_1, vector_2, vector_3;
    uint64 value_7, value_8;
    uint32 value_10, value_15;
    int128 wide_1;
    uint32 *pointer_1;
    int64 buffer_1[3];

    value_1 = arg_1 + 1440;
    value_2 = 2304;
    pointer_1 = (uint32 *)(arg_1 + 1440);
    while (value_2) {
        *pointer_1++ = 0;
        --value_2;
    }
    AT(uint32, arg_1, 1348) = 0;
    lock_fragment_manager(1);
    vehicle_deformation_vertices = (uint32)get_vehicle_deformation_vertices(recorded_vehicle, buffer_1) == 0;
    if (!vehicle_deformation_vertices && value_13 != 0 && AT(uint32, value_13, 244)) {
        value_3 = 0;
        value_4 = 0;
        value_5 = buffer_1[1];
        value_6 = buffer_1[2];
        while (value_4 != value_16) {
            vector_1.m128_i32[0] = 1056964608;
            vector_1.m128_i32[1] = 1056964608;
            vector_1.m128_i32[2] = 1056964608;
            vector_1.m128_i32[3] = 1056964608;
            vector_2.m128_i32[0] = -1090519040;
            vector_2.m128_i32[1] = -1090519040;
            vector_2.m128_i32[2] = -1090519040;
            vector_2.m128_i32[3] = -1090519040;
            vehicle_deformation_vertices = (uint32)get_deform_part_info(buffer_1, value_4, &value_14, &value_15) == 0;
            value_7 = value_15;
            value_8 = 0;
            value_9 = 3 * value_3;
            if (vehicle_deformation_vertices)
                value_8 = value_15;
            value_10 = 4 * (value_8 + value_14);
            value_11 = 3 * value_8 + 3 * value_14;
            while (value_8 < value_7) {
                for (i = 0; i != 3; ++i) {
                    vector_3 = (Vec128) * (uint32 *)(value_6 + 4LL * value_10 + 4 * i);
                    LOW32(wide_1) = 1190789120;
                    vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] - *(float *)(value_5 + 4LL * (uint32)(value_11 + i))) * 4000.0;
                    if (vector_3.m128_f32[0] <= 32000.0) {
                        if (vector_3.m128_f32[0] <= -32000.0)
                            wide_1 = 0xC6FA0000 & *(uint128 *)&PUT_DOWN(v_cmpordss(vector_3, vector_3));
                        else
                            *(float *)&wide_1 =
                                vector_3.m128_f32[0] + v_blendvps(vector_1, vector_2, v_cmpltss(vector_3, (Vec128)0LL)).m128_f32[0];
                    }
                    value_12 = (uint32)(value_9 + i);
                    *(uint16 *)(value_1 + 2 * value_12) = (int)*(float *)&wide_1;
                }
                ++value_8;
                ++value_3;
                value_10 += 4;
                value_9 += 3;
                value_11 += 3;
            }
            ++value_4;
        }
    }
    return lock_fragment_manager(0);
}

// Checks for broken parts with two particular ids.
int64 has_broken_listed_parts(int64 recorded_vehicle, int64 arg_1) {
    int64 i, value_2;
    int value_1, value_3;
    uint32 *pointer_1;
    uint8 buffer_1[8];

    read_item_component_info(buffer_1, recorded_vehicle);
    pointer_1 = (uint32 *)(value_2 + 120);
    for (i = 1; i < value_3; ++i) {
        value_1 = *(uint32 *)(arg_1 + 4LL * ((uint32)i >> 5) + 800);
        if (_bittest(&value_1, i)) {
            if (*pointer_1 == 65266962 || *pointer_1 == 1450904131)
                break;
        }
        pointer_1 += 28;
    }
    return i < value_3;
}

// Logs the final result, counts it and marks the record done.
int64 abandon_damage_restore(int64 arg_1, int64 recorded_vehicle, int64 arg_2) {
    int64 result;

    result = log_damage_restore_result(arg_1, recorded_vehicle, arg_2, 2);
    ++rewind_int_2f5f84;
    AT(uint8, arg_1, 42) = 0;
    return result;
}

// Clears broken bits of parts that were intact in the record.
int64 reattach_vehicle_parts(int64 arg_1, int64 recorded_vehicle, int64 arg_2, int64 arg_3, int arg_4) {
    int64 result, value_1, i, value_4, value_5, value_12, value_15, value_16, value_17;
    uint32 value_2, value_3, value_7, value_13;
    int value_6, value_8, value_10, value_11, value_14, value_18;
    uint16 value_9;
    uint64 buffer_1[2];

    value_16 = arg_1;
    value_18 = arg_4;
    get_vehicle_deformation_layout(buffer_1, recorded_vehicle);
    value_1 = buffer_1[1];
    value_17 = buffer_1[0];
    value_2 = 5;
    for (i = 0; result != i && (uint32)result == AT(uint32, arg_3, 1364) && (uint32)result == AT(uint32, arg_2, 1364); ++i) {
        value_3 = 1 << i;
        value_4 = (uint32)i >> 5;
        value_5 = 4 * ((uint32)i >> 5);
        value_6 = *(uint32 *)(arg_3 + value_5 + 1368);
        value_7 = *(int16 *)(value_1 + value_2 - 5 + 2);
        value_8 = (1 << i) & *(uint32 *)(arg_2 + value_5 + 1368);
        value_9 = value_7 - 1;
        if (!_bittest(&value_6, i) || value_8) {
            if ((value_3 & value_6) == 0) {
                if (value_8) {
                    if ((value_3 & *(uint32 *)(value_16 + 4 * value_4 + 88)) != 0) {
                        if (value_9 > 0xFEu ||
                            (value_14 = *(uint32 *)(arg_2 + 4LL * (value_7 >> 5) + 800), !_bittest(&value_14, value_7))) {
                            value_15 = (uint32)(4 * value_4);
                            atomic_or((volatile int32 *)(value_17 + value_15), value_3);
                            AT(uint8, value_1, value_2) |= 1u;
                            *(uint32 *)(arg_3 + value_15 + 1368) |= value_3;
                        }
                    }
                }
            }
        } else {
            value_10 = AT(uint8, value_1, value_2);
            if ((uint8)value_10 < 2u || value_18 && (value_9 > 0xFEu || (value_11 = *(uint32 *)(arg_3 + 4LL * (value_7 >> 5) + 800),
                                                                         !_bittest(&value_11, value_7)))) {
                value_12 = (uint32)(4 * value_4);
                value_13 = ~value_3;
                atomic_and((volatile int32 *)(value_17 + value_12), value_13);
                AT(uint8, value_1, value_2) = 0;
                *(uint32 *)(arg_3 + value_12 + 1368) &= value_13;
                ++rewind_int_2f5f94;
                rewind_int_2f5f98 -= ((uint8)value_10 < 2u) - 1;
            }
        }
        value_2 += 6;
    }
    return result;
}

// Checks whether a damage record contains anything at all.
int64 has_any_recorded_damage(int64 arg_1) {
    int64 value_1, i;
    int value_2;
    uint64 j, k;

    LOW32(value_1) = AT(uint32, arg_1, 1344) & 3;
    for (i = -8; i; ++i) {
        value_2 = *(uint32 *)(arg_1 + 4 * i + 896) | *(uint32 *)(arg_1 + 4 * i + 864) | *(uint32 *)(arg_1 + 4 * i + 832);
        LOW32(value_1) = value_2 | value_1;
    }
    for (j = 0; !(uint32)value_1 && j < 0xC8; ++j)
        value_1 = *(float *)(arg_1 + 4 * j) > 0.0099999998;
    for (k = 0; !(uint32)value_1 && k < 0x1200; ++k)
        LOW32(value_1) = (uint16)(*(uint16 *)(arg_1 + 2 * k + 1440) - 5) < 0xFFF7u;
    return (uint32)value_1 != 0;
}

// Probably: calls a native with a position, type and strength and counts it.
int64 apply_vehicle_impact(int128 *pointer_1, uint32 arg_1, float amount_1) {
    int64 result, value_1, value_2, value_3;
    int128 wide_1, wide_2, wide_3;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    value_2 = LOW32(amount_1);
    wide_2 = 0u;
    wide_3 = 0u;
    value_3 = 0;
    result = call_native_no_result_buffer(GAME_4EF2F30, &wide_1, 9);
    ++rewind_int_2f5fa8;
    return result;
}

// Re-breaks parts to match the record, or repairs the vehicle when that is not possible.
int64 restore_vehicle_broken_parts(int64 arg_1, int64 pose_entity, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 pointer_safely;
    uint16 value_1;
    uint32 i;
    int value_2;
    Vec128 vector_1;
    uint64 value_3;
    uint64 buffer_1[5];

    value_3 = AT(uint64, arg_2, 32);
    vector_1 = v_pandn((Vec128)value_3, (Vec128)AT(uint64, arg_3, 32));
    buffer_1[0] = vector_1.m128i_i64[0];
    pointer_safely = read_pointer_safely(pose_entity + 56);
    value_1 = AT(uint16, arg_1, 20);
    if (!value_1)
        return 1;
    if (!pointer_safely)
        return 1;
    if (!(v_pshufd(vector_1, 85).m128i_u32[0] | vector_1.m128i_i32[0]))
        return 1;
    AT(uint16, arg_1, 20) = value_1 + 1;
    if (value_1 > 0x14u)
        return 1;
    if (value_3) {
        for (i = 0; i != 64; ++i) {
            value_2 = *((uint32 *)buffer_1 + (i >> 5));
            if (_bittest(&value_2, i))
                break_vehicle_part_locked(pointer_safely, i);
        }
        return 1;
    }
    return repair_vehicle_for_rewind(pose_entity, 1, arg_4);
}

// Resets a vehicle's damage with natives, optionally fully.
int64 repair_vehicle_for_rewind(int64 pose_entity, int arg_1, int64 text) {
    uint32 value_1;
    int128 wide_1;
    int64 entity_max_health;
    Vec256 vector_1;
    int128 tracked_entity_slot[3];

    value_1 = 0;
    if ((uint32)get_entity_handle_limited(pose_entity, tracked_entity_slot, (int *)text) &&
        get_entity_from_handle(tracked_entity_slot) == pose_entity) {
        wide_1 = tracked_entity_slot[0];
        vector_1 = block_244a20;
        if (arg_1) {
            call_native_int(NATIVE_FIX_OBJECT_FRAGMENT, tracked_entity_slot, 2, 0, 0, 0);
            entity_max_health = call_native_int(NATIVE_GET_ENTITY_MAX_HEALTH, tracked_entity_slot, 3, 0, 0, 0);
            call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, &wide_1, 7);
        } else {
            call_native_int(NATIVE_SET_ENTITY_DYNAMIC, tracked_entity_slot, 3, 0, 0, 0);
        }
        return 1;
    }
    return value_1;
}

// Writes recorded per wheel values back into the vehicle's wheels.
void apply_recorded_wheel_state(int64 record_entity, int64 arg_1, uint32 arg_2, int arg_3) {
    int64 value_1, i, value_3, value_4;
    int value_2, value_5, value_6, value_7;
    float amount_1;
    uint64 buffer_1[11];

    value_6 = arg_3;
    if (arg_2 && (uint32)copy_ped_task_list(record_entity, buffer_1) == arg_2) {
        value_1 = arg_2;
        for (i = 0; value_1 != i; ++i) {
            amount_1 = (float)*(int16 *)(arg_1 + 2 * i + 40) * 0.00012207031;
            if (value_6)
                value_2 = *(uint32 *)(arg_1 + 4 * i);
            else
                value_2 = 0;
            value_3 = buffer_1[i];
            value_7 = value_2;
            value_4 = AT(uint64, value_3, 4488);
            if ((uint32)is_valid_pointer(value_4)) {
                value_5 = value_7;
                AT(uint32, value_4, 24) = AT(uint32, value_4, 20);
                AT(uint32, value_4, 20) = value_5;
            }
            AT(float, value_3, 4736) = amount_1;
        }
    }
}

// Removes ped blood and damage entries newer than the playback time.
int64 trim_ped_damage_history(int64 arg_1, uint32 arg_2) {
    int64 result, value_1, pointer_safely, i;
    uint32 value_2;
    int value_3;

    result = get_ped_component(GAME_AC6080, arg_1);
    if (result) {
        value_1 = result;
        pointer_safely = read_pointer_safely(result + 1192);
        result = read_game_global_pointer(GAME_E0ECE68);
        if (result) {
            if (AT(uint32, result, 696) >= 0xA4Cu) {
                clear_entries_newer_than(value_1 + 16, 292, 1, arg_2);
                clear_entries_newer_than(value_1 + 1232, 117, 3, arg_2);
                value_2 = 0;
                for (i = pointer_safely;; i += 604) {
                    result = is_valid_pointer(pointer_safely);
                    if (!(uint32)result)
                        break;
                    if (value_2 > 3)
                        break;
                    result = AT(uint16, value_1, 1200);
                    if (value_2 >= (uint32)result)
                        break;
                    value_3 = 0;
                    if (AT(uint32, i, 600) >= 0x96u)
                        value_3 = 150;
                    clear_entries_newer_than(i, value_3, 1, arg_2);
                    ++value_2;
                    pointer_safely += 604;
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Ped States
// ============================================================================

// Applies a recorded snapshot to a ped during rewind and releases it at the end.
int64 restore_tracked_ped(int64 tracked_entity_slot, uint32 arg_1, int64 text, int arg_2) {
    int64 result, tracked_entity_2, value_5, text_3;
    int value_1, value_2, ped_vehicle_seat, value_4, value_6, value_8, ped_vehicle_seat_3;
    char value_3, ped_vehicle_seat_2;
    int has_free_task_slots_2;
    int128 job_entity;
    int16 value_7;
    uint128 *tracked_entity;
    uint8 *text_2;
    void *pointer_1;

    if (AT(uint32, tracked_entity_slot, 24)) {
        if (!get_player_ped(&job_entity))
            return clear_tracked_ped_record((uint128 *)tracked_entity_slot, arg_1);
        tracked_entity = (uint128 *)resolve_tracked_entity(tracked_entity_slot + 16, text, &text_3);
        if (!tracked_entity || AT(uint8, tracked_entity_slot, 68) > 2u)
            return clear_tracked_ped_record((uint128 *)tracked_entity_slot, arg_1);
        tracked_entity_2 = (int64)tracked_entity;
        release_tracked_ped(tracked_entity_slot, tracked_entity);
        if (is_tracked_entity_persistent(tracked_entity_slot + 16)) {
            revive_tracked_ped(tracked_entity_slot, tracked_entity_2);
            return clear_tracked_ped_record((uint128 *)tracked_entity_slot, arg_1);
        }
        if (get_model_fragment_data(tracked_entity_2))
            return clear_tracked_ped_record((uint128 *)tracked_entity_slot, arg_1);
        value_8 = AT(uint8, tracked_entity_slot, 42);
        value_1 = 2 * is_ped_in_queried_state(tracked_entity_slot, 0);
        ped_vehicle_seat = value_1 + 4 * has_ped_task_207(tracked_entity_2);
        value_2 = ped_vehicle_seat & ~value_8;
        LOW8(ped_vehicle_seat) = 1;
        if (!AT(uint8, tracked_entity_slot, 66) && !AT(uint8, tracked_entity_slot, 67) && !value_2) {
            if (find_ped_snapshot_entry(AT(uint32, tracked_entity_slot, 24))) {
                ped_vehicle_seat = get_ped_vehicle_seat(tracked_entity_2, &value_6, &value_7);
                LOW8(ped_vehicle_seat) = ped_vehicle_seat == 0;
            } else {
                ped_vehicle_seat = 0;
            }
        }
        ped_vehicle_seat_3 = ped_vehicle_seat;
        if ((uint8)get_entity_population_type(tracked_entity_2) <= 2u) {
            if (value_2)
                call_native_int(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, (int128 *)tracked_entity_slot, 4, 0, 1, 0);
            value_3 = value_8;
            if ((value_8 & 6) == 0)
                reset_entity_motion(tracked_entity_slot, &job_entity);
            ped_vehicle_seat_2 = ped_vehicle_seat_3;
            if (((uint8)ped_vehicle_seat_3 & ((uint8)(value_3 & 2) >> 1)) == 1) {
                if (!has_free_task_slots())
                    goto LABEL_27;
                text_2 = (uint8 *)&data_27d6f0;
                value_4 = 8;
                value_5 = NATIVE_TASK_COMBAT_PED;
            } else {
                if (((uint8)ped_vehicle_seat_3 & ((uint8)(value_3 & 4) >> 2)) != 1 ||
                    (has_free_task_slots_2 = has_free_task_slots(), ped_vehicle_seat_2 = ped_vehicle_seat_3, !has_free_task_slots_2)) {
                    if (ped_vehicle_seat_2)
                        restore_ped_pose((int128 *)tracked_entity_slot, AT(uint32, tracked_entity_slot, 24));
                    goto LABEL_27;
                }
                text_2 = (uint8 *)&rewind_data_240550;
                value_4 = 6;
                value_5 = NATIVE_TASK_FLEE_PED;
            }
            call_native_with_format(value_5, (int128 *)tracked_entity_slot, text_2, value_4, &job_entity);
        }
    LABEL_27:
        if (!(uint32)has_snapshot_flag_17(tracked_entity_2)) {
            pointer_1 = &rewind_data_27e488;
            if (arg_2)
                pointer_1 = (void *)(tracked_entity_slot + 52);
            set_entity_velocity_vector(tracked_entity_slot, pointer_1);
        }
        return clear_tracked_ped_record((uint128 *)tracked_entity_slot, arg_1);
    }
    return result;
}

// Gives a tracked ped back to the game after playback.
int64 release_tracked_ped(int64 tracked_entity_slot, uint128 *entity) {
    int128 wide_1, wide_2, wide_3;
    int64 result;
    uint128 buffer_1[5];

    if (!get_model_fragment_data(entity)) {
        wide_2 = entity[5];
        wide_1 = entity[4];
        wide_3 = entity[7];
        buffer_1[2] = entity[6];
        buffer_1[3] = wide_3;
        buffer_1[0] = wide_1;
        buffer_1[1] = wide_2;
        set_entity_matrix_direct(entity, buffer_1, 1);
    }
    if (AT(uint8, tracked_entity_slot, 64))
        set_entity_physics_active(entity, 0);
    LOW8(result) = set_entity_suspended_for_rewind(entity, 1, (int *)(tracked_entity_slot + 48));
    if (AT(uint8, tracked_entity_slot, 65))
        result = call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, (int128 *)tracked_entity_slot, 3, 0, 0, 0);
    AT(uint16, tracked_entity_slot, 64) = 0;
    return result;
}

// Probably: brings a ped back to its normal state, syncing when online.
int64 revive_tracked_ped(int64 tracked_entity_slot, int64 tracked_entity) {
    int64 result;

    if (AT(uint8, tracked_entity_slot, 43) < 5u) {
        result = has_free_task_slots();
        if ((uint32)result)
            return play_clip_on_ped(tracked_entity, (int128 *)tracked_entity_slot, 0);
    } else {
        result = reset_ped_tasks(tracked_entity, (uint64 *)tracked_entity_slot, 0);
        ++rewind_int_2f5b3c;
    }
    return result;
}

// Releases a record's camera slot, updates counts and zeroes it.
int64 clear_tracked_ped_record(uint128 *tracked_entity_slot, int arg_1) {
    int64 result;

    result = release_camera_override_slot(arg_1 + 1);
    --rewind_int_2f5b58;
    ++rewind_int_2f5b5c;
    tracked_entity_slot[3] = 0u;
    tracked_entity_slot[4] = 0u;
    tracked_entity_slot[2] = 0u;
    tracked_entity_slot[3] = 0u;
    *tracked_entity_slot = 0u;
    tracked_entity_slot[1] = 0u;
    return result;
}

// Clears a ped's tasks when it is in a particular state.
int64 reset_ped_tasks(int64 tracked_entity, uint64 *pointer_1, int64 arg_1) {
    int value_1;
    int64 result, value_2;
    int128 wide_1;
    Vec256 vector_1;

    value_1 = arg_1;
    wide_1 = *(uint128 *)pointer_1;
    value_2 = (uint32)arg_1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = call_entity_query_native(NATIVE_GET_ENTITY_HEALTH, pointer_1);
    if (value_1 != (uint32)result) {
        result = is_ped_safe_to_use(tracked_entity);
        if ((uint32)result) {
            result = get_entity_component_data(tracked_entity, 0x4Du);
            if (result)
                return call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, &wide_1, 7);
        }
    }
    return result;
}

// Looks up the recorded entry for a ped handle if it covers the current time.
int64 find_ped_snapshot_entry(int arg_1) {
    int64 result, value_1, value_2, value_3;
    uint64 value_4;

    result = 0;
    value_1 = arg_1 & 0x1FFFF;
    if ((uint32)value_1 >= 0x400)
        value_1 = 0;
    value_2 = 72 * value_1;
    if (*(uint32 *)(rewind_tracking_block + value_2 + 2021048) == arg_1) {
        value_3 = rewind_tracking_block + value_2 + 2021048;
        if (AT(uint8, value_3, 18) && (value_4 = AT(uint64, rewind_tracking_block, 2424), AT(uint64, value_3, 48) <= value_4)) {
            result = 0;
            if (AT(uint64, value_3, 56) - 1LL >= value_4)
                return value_3;
        } else {
            return 0;
        }
    }
    return result;
}

// Probably: reads the vehicle id and seat from a ped's component.
int64 get_ped_vehicle_seat(int64 typed_pool_entry, int *pointer_1, uint16 *pointer_2) {
    int64 ped_component, ped_component_2;
    uint32 value_1;
    int has_ped_task_2, value_2;
    int16 value_3;

    ped_component = get_ped_component(GAME_48DB00, typed_pool_entry);
    value_1 = 0;
    if (ped_component) {
        ped_component_2 = ped_component;
        if ((AT(uint8, ped_component, 16) & 1) != 0) {
            value_2 = AT(uint32, ped_component, 40);
        } else {
            has_ped_task_2 = has_ped_task(typed_pool_entry, 0x72u);
            value_2 = 0x1FFFF;
            if (!has_ped_task_2)
                return value_1;
        }
        *pointer_1 = value_2;
        value_3 = AT(uint16, ped_component_2, 34);
        *pointer_2 = value_3;
        value_1 = 1;
        if (!value_3)
            *pointer_2 = AT(uint16, ped_component_2, 374);
    }
    return value_1;
}

// Applies the recorded bones and position of a ped.
char restore_ped_pose(int128 *pointer_1, uint32 arg_1) {
    int64 current_rewind_tracking_block, ped_snapshot_entry, entity, game_global_pointer, value_1, game_global_pointer_2,
        game_global_pointer_3, value_4, value_5, value_8, value_9, i, entity_2, value_11;
    int64 value_12, tracked_entity_slot, value_13, value_14, value_15, game_global_pointer_4, value_18, value_19, value_22;
    int value_2, value_16, value_21;
    uint32 value_3, value_6, value_7, value_17, value_20;
    int128 wide_1, wide_2, wide_3;
    bool value_10;
    Vec256 vector_1, vector_2, vector_3;
    int128 *job_entity;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int128 *pointer_4;

    current_rewind_tracking_block = rewind_tracking_block;
    job_entity = pointer_1;
    value_17 = arg_1;
    ped_snapshot_entry = find_ped_snapshot_entry(arg_1);
    LOW32(entity) = has_free_task_slots();
    if (!(uint32)entity)
        return entity;
    rewind_int_2f5b40 += ped_snapshot_entry == 0;
    if (!ped_snapshot_entry)
        goto LABEL_47;
    game_global_pointer = read_game_global_pointer(GAME_CD0FF20);
    pointer_4 = pointer_1;
    game_global_pointer_4 = game_global_pointer;
    if (game_global_pointer) {
        value_1 = AT(uint64, game_global_pointer, 32);
        value_2 = AT(uint32, game_global_pointer, 40);
        value_19 = *(uint64 *)game_global_pointer;
        value_18 = value_1;
        value_21 = value_2;
    } else {
        value_18 = 0;
        value_19 = 0;
        value_21 = 0;
    }
    value_3 = AT(uint16, ped_snapshot_entry, 16);
    value_15 = AT(uint32, ped_snapshot_entry, 12) & 0x1FFFF;
    game_global_pointer_2 = read_game_global_pointer(GAME_E090BF0);
    game_global_pointer_3 = game_global_pointer_2;
    value_22 = 0;
    if (game_global_pointer_2)
        value_4 = AT(uint64, game_global_pointer_2, 16);
    else
        value_4 = 0;
    if (value_3) {
        if ((uint32)is_valid_pointer(value_4)) {
            if (AT(uint32, game_global_pointer_3, 12) > value_3) {
                value_5 = *(uint64 *)(value_4 + 8LL * value_3);
                if ((uint32)is_valid_pointer(value_5))
                    value_22 = AT(uint32, value_5, 8);
            }
        }
    }
    job_entity = pointer_4;
    if ((uint32)value_15 == 0x1FFFF || !(uint32)is_valid_pointer(value_19) || !(uint32)is_valid_pointer(value_18) ||
        (uint32)value_15 >= AT(uint32, game_global_pointer_4, 12) ||
        (value_6 = *(uint32 *)(value_18 + 4 * value_15), (value_6 ^ AT(uint32, ped_snapshot_entry, 12)) > 0x1FFFF)) {
        value_7 = value_22;
        goto LABEL_22;
    }
    value_7 = value_22;
    if ((value_21 & ~value_6) != 0) {
    LABEL_22:
        value_8 = 0;
        goto LABEL_23;
    }
    value_8 = value_15 * AT(uint32, game_global_pointer_4, 8) + value_19;
LABEL_23:
    wide_1 = *pointer_4;
    value_19 = value_8;
    wide_3 = wide_1;
    if (value_8)
        value_9 = AT(uint64, value_8, 16);
    else
        value_9 = 0;
    pointer_2 = &rewind_data_2f5b44;
    tracked_entity_slot = value_9;
    memset(&vector_2, 0, sizeof(vector_2));
    value_13 = 1;
    value_14 = value_7;
    vector_3 = rewind_block_244fc0;
    if (!value_9 || (call_native_int(NATIVE_DOES_SCENARIO_POINT_EXIST, (int128 *)&tracked_entity_slot, 2, 0, 0, 0) & 1) == 0)
        goto LABEL_28;
    if ((AT(uint8, value_19, 30) & 4) != 0) {
        ++rewind_int_2f5b48;
    LABEL_47:
        LOW32(entity) = call_entity_query_native(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, job_entity);
        if ((uint32)entity != -1533126372)
            LOW8(entity) = call_native_with_format(NATIVE_TASK_WANDER_WITH_FLAGS, job_entity, (uint8 *)"W", 4, 0);
        return entity;
    }
    call_native_no_result_buffer(NATIVE_TASK_USE_SCENARIO_POINT, &wide_3, 13);
    LOW8(entity) = get_vehicle_model_class_values(job_entity, &value_16, &value_20);
    pointer_2 = &rewind_data_2f5b50;
    if (value_16 == 195 && value_20 <= 1) {
        ++rewind_int_2f5b4c;
    } else {
    LABEL_28:
        ++*pointer_2;
        if (!value_7)
            goto LABEL_47;
        wide_2 = *job_entity;
        value_11 = value_7;
        vector_1 = rewind_block_245220;
        value_12 = 0;
        call_native_no_result_buffer(NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH, &wide_2, 8);
        get_vehicle_model_class_values(job_entity, &value_16, &value_20);
        pointer_3 = &rewind_data_2f5b54;
        LOW8(entity) = value_16 != 182;
        value_10 = value_16 != 182 || value_20 >= 2;
        if (value_10)
            pointer_3 = &rewind_data_2f5b50;
        ++*pointer_3;
        if (value_10)
            goto LABEL_47;
    }
    for (i = 0; i != 3072; i += 48) {
        LOW32(wide_2) = 1;
        if (*(uint8 *)(current_rewind_tracking_block + i + 2099168)) {
            LOW8(entity) = value_17;
            if (*(uint32 *)(current_rewind_tracking_block + i + 2099136) == value_17) {
                entity = get_entity_by_script_index(*(uint32 *)(current_rewind_tracking_block + i + 2099140));
                if (entity) {
                    entity_2 = entity;
                    entity = get_ped_motion_object(entity);
                    if (entity) {
                        LOW32(entity) = get_entity_handle_limited(entity_2, &wide_3, (int *)&wide_2);
                        if ((uint32)entity)
                            LOW8(entity) = delete_tracked_entity(&wide_3, 4u);
                    }
                }
            }
        }
    }
    return entity;
}

// Checks a ped is valid, not the player and not excluded.
int64 is_ped_recordable(int64 ped, uint64 *pointer_1) {
    uint32 value_1;
    int64 entity_model_hash;

    value_1 = 0;
    if (ped) {
        if (AT(uint8, ped, 48) == 3) {
            entity_model_hash = get_entity_model_hash(ped);
            if (entity_model_hash != 0xFBF1DAE41545B75DLL && entity_model_hash && entity_model_hash != 0x6B13B6B43F959856LL &&
                ped != *pointer_1 && ped != pointer_1[2] && (uint32)is_entity_population_type(ped, 1u) && !has_entity_component_bit(ped) &&
                !(uint32)get_story_character_kind(ped)) {
                return (uint32)is_entity_in_attach_list(ped) ^ 1;
            }
        }
    }
    return value_1;
}

// Probably: checks a flagged ped is far from the player or a native says it is busy.
int64 is_ped_in_distant_fragment_state(int64 typed_pool_entry) {
    int64 game_global_pointer;
    uint32 value_1;
    int128 tracked_entity_slot;
    float entity_position[3];
    float buffer_1[3];
    int buffer_2[7];

    buffer_2[0] = 1;
    if (get_model_fragment_data(typed_pool_entry)) {
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        value_1 = 1;
        if (game_global_pointer) {
            get_entity_coords_3d(game_global_pointer, buffer_1);
            if (get_squared_distance_to_entity(typed_pool_entry, buffer_1, entity_position) < 625.0) {
                if ((uint32)get_entity_handle_limited(typed_pool_entry, &tracked_entity_slot, buffer_2))
                    return call_native_int(NATIVE_IS_PED_SITTING_IN_ANY_VEHICLE, &tracked_entity_slot, 2, 0, 0, 0) & 1;
            }
        }
    } else {
        return 0;
    }
    return value_1;
}

// Stores type, ids, wound id and state flags of a ped in its record.
char fill_ped_record_info(int64 arg_1, int64 entity, int64 text, int64 arg_2) {
    int call_entity_query_native_2, ped_latest_wound_id, is_tracked_entity_persistent_2;
    int16 call_entity_query_native_3;
    int64 ped_motion_object;
    char is_ped_in_ragdoll_state_2, value_1;

    call_entity_query_native_2 = call_entity_query_native(NATIVE_GET_ENTITY_HEALTH, text);
    AT(uint8, arg_1, 27) = get_entity_population_type(entity);
    ped_latest_wound_id = get_ped_latest_wound_id(entity);
    call_entity_query_native_3 = 0;
    AT(uint32, arg_1, 16) = ped_latest_wound_id;
    if ((uint32)(call_entity_query_native_2 - 1) < 0xFFFF)
        call_entity_query_native_3 = call_entity_query_native_2;
    AT(uint16, arg_1, 24) = call_entity_query_native_3;
    ped_motion_object = get_ped_motion_object(entity);
    is_ped_in_ragdoll_state_2 = is_ped_in_ragdoll_state(entity);
    if (ped_motion_object)
        is_ped_in_ragdoll_state_2 += 8 * (AT(uint8, ped_motion_object, 48) == 4);
    AT(uint8, arg_1, 26) = is_ped_in_ragdoll_state_2;
    AT(uint32, arg_1, 20) = 0;
    is_tracked_entity_persistent_2 = is_tracked_entity_persistent(arg_1);
    if (!is_tracked_entity_persistent_2) {
        AT(uint32, arg_1, 20) = get_vehicle_ped_is_in((int128 *)text);
        value_1 = 2 * is_ped_in_queried_state(text, (int64 *)arg_2);
        LOW8(is_tracked_entity_persistent_2) = 4 * has_ped_task_207(entity);
        AT(uint8, arg_1, 26) |= is_tracked_entity_persistent_2 | value_1;
    }
    return is_tracked_entity_persistent_2;
}

// Writes the current state of the tracked peds into the history.
void record_ped_states(int64 arg_1, int64 arg_2, uint64 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_5, vector_6;
    int64 value_1, value_2, value_3, typed_pool_entry_2, i, value_6, value_8, value_9, ped_component, pointer_safely, value_15, value_16,
        entity_model_hash, value_20;
    int64 value_22, value_23;
    uint64 typed_pool_entry, value_17;
    uint32 value_4, value_5, value_7, value_11, value_19, value_21;
    char entity_population_type, value_12;
    int value_10, ped_vehicle_seat, value_13, value_24;
    int16 value_14;
    Vec128 vector_3, vector_4;
    int32 value_18;
    uint64 *entity_pool;
    uint32 *pointer_2;
    float entity_position[3];
    uint64 *pointer_3;
    uint64 *entity_pool_2;
    int16 buffer_1[21];

    pointer_3 = pointer_1;
    vector_6 = vector_1;
    value_23 = arg_2;
    entity_pool = get_entity_pool_by_type(3, &value_19);
    vector_2 = vector_6;
    value_1 = 1024;
    entity_pool_2 = entity_pool;
    value_20 = arg_1 + 2021048;
    if (value_19 < 0x400)
        value_1 = value_19;
    value_2 = 0;
    vector_6.m128_u64[0] = value_1;
    value_3 = arg_1 + 2021080;
    value_22 = arg_1 + 2094776;
    value_17 = vector_2.m128_u64[0];
    value_18 = vector_2.m128_i32[2];
    while (value_2 != vector_6.m128_u64[0]) {
        typed_pool_entry = get_typed_pool_entry(entity_pool_2, value_2, 3);
        if (!typed_pool_entry)
            goto LABEL_53;
        typed_pool_entry_2 = typed_pool_entry;
        vector_2.m128_f32[0] = get_squared_distance_to_entity(typed_pool_entry, (float *)&value_17, entity_position);
        if (vector_2.m128_f32[0] >= 2500.0)
            goto LABEL_53;
        pointer_2 = (uint32 *)(value_20 + 72 * value_2);
        value_4 = AT(uint32, typed_pool_entry_2, 156);
        entity_population_type = get_entity_population_type(typed_pool_entry_2);
        value_5 = *pointer_2;
        if ((uint8)entity_population_type <= 2u) {
            if (value_5 != value_4) {
                if (!(uint32)is_ped_recordable(typed_pool_entry_2, pointer_3) || !(uint32)is_human_ped(typed_pool_entry_2))
                    goto LABEL_53;
                *pointer_2 = value_4;
                AT(uint64, pointer_2, 1) = 0;
                vector_2 = AS(Vec128, 0u);
                pointer_2[3] = 0x1FFFF;
                *((uint128 *)pointer_2 + 1) = 0u;
                *((uint128 *)pointer_2 + 2) = 0u;
                AT(uint128, pointer_2, 10) = 0u;
                AT(uint128, pointer_2, 14) = 0u;
            }
            get_entity_rotation_quaternion((double *)(typed_pool_entry_2 + 64));
            for (i = 0; i != 4; ++i) {
                vector_5 = vector_2;
                value_6 = 0;
                if (i != 3)
                    value_6 = i;
                *(uint32 *)(value_3 + 4 * i) = vector_5.m128_i32[i & 3];
                pointer_2[value_6 + 5] = LOW32(entity_position[value_6]);
            }
            *((uint8 *)pointer_2 + 19) = 0;
            pointer_2[1] = get_ped_latest_wound_id(typed_pool_entry_2);
            ped_component = get_ped_component(GAME_796CC0, typed_pool_entry_2);
            if (ped_component)
                pointer_safely = read_pointer_safely(ped_component + 152);
            else
                pointer_safely = 0;
            if ((uint32)is_valid_pointer(pointer_safely))
                value_11 = AT(uint32, pointer_safely, 40);
            else
                value_11 = 0;
            pointer_2[2] = value_11;
            ped_vehicle_seat = get_ped_vehicle_seat(typed_pool_entry_2, &value_24, buffer_1);
            value_12 = *((uint8 *)pointer_2 + 18);
            if (!ped_vehicle_seat) {
                if (value_12 && !*((uint64 *)pointer_2 + 7))
                    *((uint64 *)pointer_2 + 7) = value_23;
                goto LABEL_45;
            }
            if (value_12) {
                value_13 = value_24;
                if (!*((uint64 *)pointer_2 + 7) && pointer_2[3] == value_24) {
                    if (value_24 != 0x1FFFF) {
                        value_14 = buffer_1[0];
                        goto LABEL_55;
                    }
                    value_14 = *((uint16 *)pointer_2 + 8);
                    value_13 = 0x1FFFF;
                    if (value_14 == buffer_1[0]) {
                    LABEL_55:
                        if (!value_14)
                            value_14 = *((uint16 *)pointer_2 + 8);
                        *((uint16 *)pointer_2 + 8) = value_14;
                        goto LABEL_45;
                    }
                }
            } else {
                value_13 = value_24;
            }
            *((uint8 *)pointer_2 + 18) = 1;
            pointer_2[3] = value_13;
            value_15 = value_23;
            *((uint16 *)pointer_2 + 8) = buffer_1[0];
            *((uint64 *)pointer_2 + 6) = value_15;
            *((uint64 *)pointer_2 + 7) = 0;
        LABEL_45:
            if ((uint32)has_ped_task_207(typed_pool_entry_2)) {
                value_16 = *((uint64 *)pointer_2 + 8);
                if (!value_16)
                    value_16 = value_23;
            } else {
                value_16 = 0;
            }
            *((uint64 *)pointer_2 + 8) = value_16;
            goto LABEL_53;
        }
        if (value_5 == value_4 && !*((uint8 *)pointer_2 + 19)) {
            value_7 = value_4;
            value_8 = value_22;
            value_9 = 0;
            value_21 = value_7;
            while (value_9 != 2560) {
                value_10 = *(uint32 *)(value_22 + value_9 + 16);
                if (value_10 == value_7) {
                    value_8 = value_22 + value_9;
                    break;
                }
                if (AT(uint32, value_8, 16) && (!value_10 || AT(uint64, value_9, value_22) < *(uint64 *)value_8))
                    value_8 = value_9 + value_22;
                value_9 += 40;
            }
            entity_model_hash = get_entity_model_hash(typed_pool_entry_2);
            vector_3 = (Vec128)value_21;
            vector_4 = (Vec128) * (uint32 *)(entity_pool_2[4] + 4 * value_2);
            *(uint64 *)value_8 = value_23;
            AT(uint64, value_8, 8) = entity_model_hash;
            vector_2 = (Vec128)v_punpckldq(vector_3, vector_4).m128i_u64[0];
            AT(uint128, value_8, 16) = vector_2.m128_u64[0];
            AT(uint64, value_8, 32) = 0;
            *((uint8 *)pointer_2 + 19) = 1;
            ++rewind_int_2f5fcc;
        }
    LABEL_53:
        ++value_2;
        value_3 += 72;
    }
}

// Picks the nearest peds to the player within the slot limit.
uint128 *select_peds_to_record(int64 arg_1, uint64 *pointer_1, int64 arg_2, int64 arg_3, uint32 arg_4, int arg_5, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2, value_3, value_4, typed_pool_entry_2, value_6, value_7, value_8, value_9, value_11, value_13, value_14,
        value_15, value_16;
    int64 value_19, value_21, j, value_24, value_29, value_30, value_31, value_32, value_37, value_38;
    Vec128 vector_2, vector_5;
    uint64 typed_pool_entry, value_22, ped, value_26;
    float squared_distance_to_entity, squared_distance_to_entity_2, squared_distance_to_entity_3, amount_1, squared_distance_to_entity_4;
    int value_5, is_ped_recordable_2, is_ped_in_distant_fragment, value_12, value_17, value_18, value_23, value_33, value_34, value_35,
        value_36;
    char entity_population_type, entity_population_type_2;
    int is_same_record_key_2;
    int32 value_10, value_27;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_20;
    bool value_25;
    Vec256 vector_3, vector_4;
    uint32 value_28;
    uint64 *entity_pool;
    float *i;
    Vec256 *pointer_2;
    char *text_1;
    uint128 *pointer_3;
    float *pointer_4;
    uint32 buffer_1[152];
    uint64 buffer_2[76];
    char buffer_3[28];
    float entity_position[3];
    char *text_2;
    float *pointer_5;
    uint64 *entity_pool_2;
    uint64 *pointer_6;
    char *text_3;

    value_1 = arg_4;
    value_36 = arg_5;
    value_32 = arg_3;
    value_29 = arg_2;
    pointer_6 = pointer_1;
    vector_5 = vector_1;
    value_33 = 2;
    entity_pool = get_entity_pool_by_type(3, &value_28);
    vector_2 = vector_5;
    entity_pool_2 = entity_pool;
    value_38 = value_1;
    value_2 = 0;
    value_30 = arg_1;
    vector_5.m128_i32[0] = 0;
    value_34 = value_1 - 1;
    value_3 = (uint32)value_1;
    text_3 = (char *)0x1E8FD0LL + arg_1;
    value_4 = value_28;
    value_37 = value_28;
    value_26 = vector_2.m128_u64[0];
    value_27 = vector_5.m128_i32[2];
    value_31 = value_3 - 1;
    text_2 = (char *)0x1E9408LL + arg_1;
    pointer_5 = &vector_3.m256_f32[10 * value_3];
    while (value_2 != value_4) {
        typed_pool_entry = get_typed_pool_entry(entity_pool_2, value_2, 3);
        if (!typed_pool_entry)
            goto LABEL_30;
        typed_pool_entry_2 = typed_pool_entry;
        squared_distance_to_entity = get_squared_distance_to_entity(typed_pool_entry, (float *)&value_26, entity_position);
        if (squared_distance_to_entity >= 3000.0)
            goto LABEL_30;
        squared_distance_to_entity_4 = squared_distance_to_entity;
        *(uint64 *)vector_4.m256_f32 = get_entity_model_hash(typed_pool_entry_2);
        value_5 = value_34;
        *(uint128 *)&vector_4.m256_f32[2] =
            v_punpckldq((Vec128)AT(uint32, typed_pool_entry_2, 156), (Vec128) * (uint32 *)(entity_pool_2[4] + 4 * value_2)).m128i_u64[0];
        *(uint64 *)&vector_4.m256_f32[6] = 0;
        if (vector_5.m128_i32[0] < value_34)
            value_5 = vector_5.m128_i32[0];
        value_35 = value_5;
        entity_population_type = get_entity_population_type(typed_pool_entry_2);
        value_6 = (int64)text_2;
        entity_population_type_2 = entity_population_type;
        value_7 = -28;
        do {
            if (!value_7) {
                if ((uint8)entity_population_type_2 < 3u && squared_distance_to_entity_4 <= 2500.0) {
                    is_ped_recordable_2 = is_ped_recordable(typed_pool_entry_2, pointer_6);
                    squared_distance_to_entity_2 = squared_distance_to_entity_4;
                    value_4 = value_37;
                    LOW32(value_8) = -1;
                    if (is_ped_recordable_2)
                        goto LABEL_15;
                    goto LABEL_28;
                }
            LABEL_13:
                value_10 = vector_5.m128_i32[0];
                value_4 = value_37;
                goto LABEL_29;
            }
            is_same_record_key_2 = is_same_record_key(value_6, &vector_4);
            ++value_7;
            value_6 -= 40;
        } while (!is_same_record_key_2);
        value_8 = -value_7;
        squared_distance_to_entity_2 = squared_distance_to_entity_4 * 0.5625;
        value_9 = *(uint64 *)(value_30 + 40LL * (uint32)value_8 + 2002928);
        if ((uint64)(value_29 - value_9) >= 0xE4E1C1 && value_9 != 0)
            goto LABEL_13;
        value_4 = value_37;
    LABEL_15:
        if (vector_5.m128_i32[0] != (uint32)value_38 || (value_10 = value_38, squared_distance_to_entity_2 < *(pointer_5 - 2))) {
            squared_distance_to_entity_4 = squared_distance_to_entity_2;
            if ((uint32)is_entity_trackable(typed_pool_entry_2, pointer_6) && (uint32)is_human_ped(typed_pool_entry_2) &&
                ((uint8)entity_population_type_2 > 2u || (uint32)is_ped_safe_to_use(typed_pool_entry_2))) {
                is_ped_in_distant_fragment = is_ped_in_distant_fragment_state(typed_pool_entry_2);
                if (is_ped_in_distant_fragment == value_36) {
                    squared_distance_to_entity_3 = squared_distance_to_entity_4;
                    value_11 = vector_5.m128_i32[0];
                    value_10 = vector_5.m128_i32[0] + (vector_5.m128_i32[0] < (int)value_38);
                    if (value_31 < vector_5.m128_i32[0])
                        value_11 = value_31;
                    value_12 = value_11 - value_35;
                    value_13 = value_11;
                    for (i = &vector_3.m256_f32[10 * value_11]; value_13-- != 0; i -= 10) {
                        if (*(i - 2) <= squared_distance_to_entity_3) {
                            value_12 = value_11;
                            break;
                        }
                        *((uint64 *)i + 4) = *((uint64 *)i - 1);
                        LOW32(value_11) = value_13;
                        wide_1 = *(uint128 *)(i - 6);
                        *(uint128 *)i = *(uint128 *)(i - 10);
                        *((uint128 *)i + 1) = wide_1;
                    }
                    wide_2 = *(uint128 *)&vector_4.m256_f32[4];
                    value_14 = 10LL * value_12;
                    *(uint128 *)&vector_3.m256_f32[value_14] = *(uint128 *)vector_4.m256_f32;
                    *(uint128 *)&vector_3.m256_f32[value_14 + 4] = wide_2;
                    *(float *)&buffer_1[value_14] = squared_distance_to_entity_3;
                    buffer_1[value_14 + 1] = value_8;
                    goto LABEL_29;
                }
            }
        LABEL_28:
            value_10 = vector_5.m128_i32[0];
        }
    LABEL_29:
        vector_5.m128_i32[0] = value_10;
    LABEL_30:
        ++value_2;
    }
    pointer_2 = &vector_4;
    value_15 = 160;
    value_16 = 0;
    while (value_15) {
        pointer_2->m256_f32[0] = 0.0;
        pointer_2 = (Vec256 *)((char *)pointer_2 + 4);
        --value_15;
    }
    value_17 = value_32;
    text_1 = text_3;
    value_18 = value_32 + value_38;
    value_19 = vector_5.m128_i32[0] & (uint32) ~(vector_5.m128_i32[0] >> 31);
    while (10 * value_19 != value_16) {
        value_20 = buffer_1[value_16 + 1];
        if (value_20 >= value_17 && value_20 < value_18) {
            value_21 = 40LL * (uint32)value_20;
            value_22 = 10LL * (uint32)(value_20 - value_17);
            buffer_2[value_22 / 2] = *(uint64 *)&text_1[value_21 + 32];
            wide_4 = *(uint128 *)&text_1[value_21 + 16];
            wide_3 = *(uint128 *)&text_1[value_21];
            vector_3.m256_f32[value_16 + 2] = 0.0;
            *(uint128 *)&vector_4.m256_f32[value_22] = wide_3;
            *(uint128 *)&vector_4.m256_f32[value_22 + 4] = wide_4;
        }
        value_16 += 10;
    }
    value_23 = 0;
    for (j = 0; j != value_19; ++j) {
        amount_1 = vector_3.m256_f32[10 * j + 2];
        if (amount_1 != 0.0) {
            ped = get_ped_by_pool_index(LOW32(amount_1) & 0x1FFFF);
            if ((uint32)get_entity_handle_limited(ped, buffer_3, &value_33)) {
                value_24 = value_23;
                pointer_3 = (uint128 *)&vector_3.m256_f32[10 * j];
                --value_23;
                pointer_4 = &vector_4.m256_f32[10 * value_24 + 2];
                do {
                    ++value_23;
                    value_25 = *(uint32 *)pointer_4 == 0;
                    pointer_4 += 10;
                } while (!value_25);
                wide_5 = pointer_3[1];
                *((uint128 *)pointer_4 - 3) = *pointer_3;
                *((uint128 *)pointer_4 - 2) = wide_5;
            }
        }
    }
    return memcpy(&text_3[40 * (uint32)value_32], (char *)&vector_4, (uint32)(40 * value_38));
}

// Runs the multi frame steps that hand a rewound ped back to the game.
int64 finish_ped_restore(int64 tracked_entity_slot, int64 arg_1, int arg_2) {
    uint8 value_1;
    int64 result;
    char *text_1;

    ++AT(uint8, tracked_entity_slot, 68);
    if (camera_frame_data) {
        text_1 = (char *)0x68F50LL + 37264 * arg_2 + camera_frame_data;
        if (*((float *)text_1 + 6) > 0.0) {
            if ((uint32)try_lock_spinlock((volatile int32 *)text_1 + 2)) {
                *((uint32 *)text_1 + 3) = (*(uint64 *)GAME_EB99614);
                *((uint32 *)text_1 + 6) = 1065353216;
                *((uint64 *)text_1 + 4657) = 0;
                *((uint32 *)text_1 + 2) = 0;
            }
        }
    }
    value_1 = AT(uint8, tracked_entity_slot, 68);
    if (value_1 == 3) {
        release_tracked_ped(tracked_entity_slot, (uint128 *)arg_1);
        if (is_tracked_entity_persistent(tracked_entity_slot + 16))
            revive_tracked_ped(tracked_entity_slot, arg_1);
        else
            call_native_int(NATIVE_REQUEST_RAGDOLL_FOR_PED, (int128 *)tracked_entity_slot, 3, &rewind_data_2cb760, 0, 0);
        value_1 = AT(uint8, tracked_entity_slot, 68);
    }
    result = 0;
    if (value_1 >= 3u) {
        if (is_ped_in_ragdoll_state(arg_1)) {
            set_entity_velocity_vector(tracked_entity_slot, tracked_entity_slot + 52);
            ++rewind_int_2f5fc0;
            return 1;
        } else {
            return AT(uint8, tracked_entity_slot, 68) >= 0x12u;
        }
    }
    return result;
}

// Removes ped wound entries newer than the playback time.
int64 remove_wounds_after_time(int64 entity, uint32 arg_1) {
    int64 result, vehicle_type_data, vehicle_part_definition;
    int value_1;
    uint32 i;

    result = get_vehicle_type_data(entity);
    if (result) {
        value_1 = AT(uint32, result, 5140);
        vehicle_type_data = result;
        if (value_1) {
            result = get_vehicle_part_definition(result, value_1 - 1);
            if (result) {
                if (AT(uint32, result, 96) > arg_1) {
                    game_401050(GAME_EAB6F10);
                    for (i = 0;; ++i) {
                        vehicle_part_definition = get_vehicle_part_definition(vehicle_type_data, i);
                        if (!vehicle_part_definition)
                            break;
                        if (AT(uint32, vehicle_part_definition, 96) > arg_1) {
                            game_302FFA0(vehicle_type_data, vehicle_part_definition);
                            ++rewind_int_2f5ff8;
                            --i;
                        }
                    }
                    return game_401000(GAME_EAB6F10);
                }
            }
        }
    }
    return result;
}

// Probably: retries bringing back a ped's recorded state and notes its type flags.
int64 recreate_removed_ped_state(int64 arg_1, int arg_2, int64 recorded_vehicle, uint128 *pointer_1) {
    uint32 value_1, value_9, value_15;
    uint8 value_2, entity_population_type;
    int64 model_fragment_data, game_global_pointer, entity_component_data, value_3, pointer_safely, value_4, value_6, pointer_safely_2,
        game_global_pointer_2, value_7, pointer_safely_3, value_13, value_16, value_17;
    int64 value_18, value_19, pointer_safely_4, game_global_pointer_3, value_20, value_21;
    int128 wide_1, wide_2, wide_3;
    int i, value_14, is_ped_safe_to_use_2, is_valid;
    bool value_5, value_12;
    char value_8, value_10, value_11, value_22;
    int128 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_1 = 0;
    if (*(uint32 *)((char *)0x2013FCLL + arg_1)) {
        value_2 = *(uint8 *)(arg_1 + arg_2 + 2102280);
        if (value_2 <= 7u && (!value_2 || ((*(uint64 *)GAME_EB99614) & 7) == 0) && has_free_task_slots()) {
            --*(uint32 *)((char *)0x2013FCLL + arg_1);
            ++*(uint8 *)(arg_1 + arg_2 + 2102280);
            value_19 = game_9E7D50(AT(uint32, recorded_vehicle, 156));
            model_fragment_data = get_model_fragment_data(recorded_vehicle);
            game_global_pointer = read_game_global_pointer(GAME_B4F6398);
            wide_1 = *pointer_1;
            game_global_pointer_3 = game_global_pointer;
            value_21 = AT(uint32, recorded_vehicle, 156);
            wide_3 = wide_1;
            value_16 = 0;
            value_17 = 1;
            entity_component_data = get_entity_component_data(recorded_vehicle, 0x4Du);
            value_3 = 0;
            if (entity_component_data)
                pointer_safely = read_pointer_safely(entity_component_data + 32);
            else
                pointer_safely = 0;
            pointer_2 = pointer_1;
            value_18 = recorded_vehicle;
            value_21 &= 0x1FFFFu;
            is_valid = is_valid_pointer(pointer_safely);
            if (is_valid)
                value_3 = AT(uint32, pointer_safely, 288);
            value_20 = value_3;
            pointer_safely_4 = pointer_safely;
            for (i = -1;; ++i) {
                value_5 = model_fragment_data != 0 && (uint32)(i + 1) < 0x10;
                if (!value_5 || (uint32)get_vehicle_seat_occupant(model_fragment_data, (uint32)(i + 1), value_4) ==
                                    (AT(uint32, value_18, 156) & 0x1FFFF))
                    break;
            }
            if ((call_entity_query_native(NATIVE_WAS_PED_KNOCKED_OUT, pointer_2) & 1) != 0)
                call_native_no_result_buffer(NATIVE_REMOVE_KNOCKED_OUT_STATE, &wide_3, 2);
            game_401050(GAME_EAB6F10);
            value_6 = value_19;
            pointer_safely_2 = pointer_safely_4;
            if (value_19)
                value_22 = AT(uint8, value_19, 16);
            else
                value_22 = -1;
            game_global_pointer_2 = game_global_pointer_3;
            value_7 = value_21;
            value_8 = AT(uint8, game_global_pointer_3, value_21);
            if (is_valid) {
                value_9 = AT(uint32, pointer_safely_4, 168);
                AT(uint32, pointer_safely_4, 288) = value_20;
            } else {
                value_9 = 0;
            }
            if (value_6)
                AT(uint8, value_6, 16) = -1;
            value_10 = 5;
            if ((uint8)value_8 >= 6u)
                value_10 = value_8;
            LOW32(value_20) = value_9;
            value_11 = is_valid & (value_9 < 5);
            AT(uint8, game_global_pointer_2, value_7) = value_10;
            if (value_11 == 1)
                AT(uint32, pointer_safely_2, 168) = 5;
            call_native_no_result_buffer(NATIVE_RESURRECT_PED, &wide_3, 2);
            pointer_safely_3 = pointer_safely_4;
            if ((uint8)value_8 < 5u && AT(uint8, game_global_pointer_3, value_21) >= 5u) {
                value_12 = is_valid == 0;
                AT(uint8, game_global_pointer_3, value_21) = value_8;
                if (!value_12)
                    AT(uint32, pointer_safely_3, 168) = value_20;
            }
            if (value_19 && AT(uint8, value_19, 16) == 0xFF)
                AT(uint8, value_19, 16) = value_22;
            game_401000(GAME_EAB6F10);
            value_13 = value_18;
            if ((uint8)get_entity_population_type(value_18) < 3u) {
                is_ped_safe_to_use_2 = is_ped_safe_to_use(value_13);
                if (model_fragment_data && is_ped_safe_to_use_2) {
                    call_entity_task_native(pointer_2);
                } else if ((uint32)is_ped_safe_to_use(value_13)) {
                    call_native_no_result_buffer(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &wide_3, 4);
                }
                call_native_no_result_buffer(NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY, &wide_3, 2);
                if (value_5 && !get_model_fragment_data(value_13) && is_live_vehicle_pointer(model_fragment_data, 0)) {
                    get_entity_script_handle(model_fragment_data, &wide_2);
                    warp_body_into_seat(pointer_2, &wide_2, i);
                }
                ++rewind_int_2f6000;
                return 1;
            } else {
                ++rewind_int_2f5ff0;
                entity_population_type = get_entity_population_type(value_13);
                if (is_valid)
                    value_14 = (AT(uint32, pointer_safely_3, 168) & 0xF) << 8;
                else
                    value_14 = 3840;
                value_15 = entity_population_type | value_14 | ((uint32)is_ped_safe_to_use(value_13) << 12);
                value_1 = 0;
                rewind_int_2f5ffc = value_15 | ((get_ped_component((int64 (*)(uint64))game_48DB50, value_13) != 0) << 13);
            }
        }
    }
    return value_1;
}

// Turns off a ped's own behaviour before it is replayed.
int64 suspend_ped_for_playback(int64 tracked_entity_slot, int64 entity) {
    int64 entity_model_extra_data, result;

    entity_model_extra_data = get_entity_model_extra_data(entity);
    if (entity_model_extra_data && (AT(uint8, entity_model_extra_data, 16) & 0x10) == 0) {
        call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
        AT(uint8, tracked_entity_slot, 65) = 1;
    }
    LOW8(result) = set_entity_suspended_for_rewind(entity, 0, (int *)(tracked_entity_slot + 48));
    return result;
}

// ============================================================================
//  History Lookup
// ============================================================================

// Marks game records created after a time for removal unless owned by tracked vehicles.
char flag_records_newer_than(int64 arg_1) {
    uint32 world_record_count;
    int64 world_record_count_2, i, value_1;
    uint64 j;

    world_record_count = get_world_record_count();
    world_record_count_2 = world_record_count;
    for (i = 0; i != world_record_count_2; ++i) {
        if (*(uint32 *)(656 * i + GAME_D583840) - (int)arg_1 >= 0) {
            LOW8(world_record_count) = *(uint8 *)(656 * i + GAME_D5837B7) & 0xFE;
            if ((uint8)world_record_count != 2) {
                world_record_count = get_world_record_owner((int64 *)(656 * i + GAME_D5836F0));
                value_1 = 16;
                for (j = 0; world_record_count && j <= 0x1F; ++j) {
                    if (AT(uint32, rewind_history_data, value_1)) {
                        if (*(uint32 *)(rewind_history_data + value_1 - 8) == world_record_count) {
                            *(uint8 *)(656 * i + 0xD58394C) |= 1u;
                            world_record_count = 0;
                            ++rewind_int_2f5d74;
                        }
                    }
                    value_1 += 10872;
                }
            }
        }
    }
    return world_record_count;
}

// Finds the two history frames around the playback time and the blend factor.
int64 find_rewind_playback_frame(int64 arg_1) {
    int value_1, history_ring_index, history_ring_index_2, value_5;
    uint64 value_2, value_3;
    int64 result, value_4;
    float amount_1, amount_2, amount_3;

    value_1 = AT(uint32, arg_1, 2468);
    history_ring_index = get_history_ring_index(arg_1, AT(uint32, arg_1, 2460) - 1);
    value_2 = AT(uint64, arg_1, 32);
    history_ring_index_2 = history_ring_index;
    while (1) {
        result = value_1;
        value_3 = *(uint64 *)(arg_1 + 8LL * value_1 + 40);
        value_4 = value_2 - value_3;
        if (value_2 >= value_3 || value_1 == history_ring_index_2)
            break;
        value_1 = (value_1 + 301) % 302;
    }
    value_5 = value_1;
    if (value_1 != AT(uint32, arg_1, 2456)) {
        value_5 = (value_1 + 1) % 302;
        result = (uint32)((value_1 + 1) / 302);
    }
    amount_1 = 0.0;
    AT(uint32, arg_1, 2468) = value_1;
    AT(uint32, arg_1, 2472) = value_5;
    if (value_1 != value_5) {
        if (value_4 < 0)
            amount_2 = (float)(((uint64)value_4 >> 1) | value_4 & 1) + (float)(((uint64)value_4 >> 1) | value_4 & 1);
        else
            amount_2 = (float)value_4;
        result = *(uint64 *)(arg_1 + 8LL * value_5 + 40) - value_3;
        if (result < 0) {
            result = ((uint64)result >> 1) | result & 1;
            amount_3 = (float)result + (float)result;
        } else {
            amount_3 = (float)result;
        }
        amount_1 = amount_2 / amount_3;
    }
    AT(float, arg_1, 2476) = amount_1;
    return result;
}

// Returns the ring index a number of frames back in 302 slots.
int64 get_history_ring_index(int64 arg_1, int arg_2) {
    return (uint32)((AT(uint32, arg_1, 2456) - arg_2 + 302) % 302);
}

// Copies valid pointers from a fixed table into a caller's list.
int64 copy_history_entry_list(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, value_4;
    uint32 value_3;

    value_1 = AT(int, arg_1, 2000);
    value_2 = 0;
    while ((int)value_1 <= arg_3 && value_2 < value_1) {
        value_3 = 0;
        if (*(uint16 *)(arg_1 + 2 * value_2 + 1576) != 0xFFFF) {
            value_4 = *(uint64 *)(arg_1 + 8 * value_2 + 1648);
            *(uint64 *)(arg_2 + 8 * value_2++) = value_4;
            if ((uint32)is_valid_pointer(value_4))
                continue;
        }
        return value_3;
    }
    value_3 = 0;
    if (value_2 >= value_1)
        return (uint32)value_1;
    return value_3;
}

// Compares a packed handle with an index and generation.
int64 matches_handle_generation(uint32 arg_1, int arg_2, uint32 arg_3) {
    int64 result;

    result = 0;
    if (((arg_1 ^ arg_2) & 0x3FFFFF) == 0)
        return ((arg_3 >> 17) & 0x3FF) == arg_1 >> 22;
    return result;
}

// Returns the cached history record of an entity, building it if new. Careful: this C does not know where the
// original gets r8, r9 from; the ELF uses the exact code.
int64 get_entity_history_record(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 pointer_safely, or_evict_record_entry, value_1, value_2, value_3, pool_object_slot, value_8, value_9, value_12, value_13,
        value_14;
    int has_model_flag_set_2;
    uint32 value_4, pool_used_size;
    int value_5, value_6, value_7, ped_task_info_value, value_11, value_15;
    int16 value_10;
    Vec256 vector_1;
    int128 buffer_1[2];
    int64 *pointer_safely_2;
    int128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    wide_2 = AT(uint128, arg_1, 32);
    wide_1 = AT(uint128, arg_1, 16);
    wide_3 = AT(uint128, arg_1, 48);
    value_12 = arg_4;
    *(uint128 *)&vector_1.m256_f32[4] = wide_3;
    wide_7 = wide_1;
    *(uint128 *)vector_1.m256_f32 = wide_2;
    pointer_safely = *(uint64 *)arg_1;
    *(uint64 *)arg_1 = 0;
    or_evict_record_entry = find_or_evict_record_entry(pointer_safely, AT(uint32, arg_1, 12), &pointer_safely_2);
    if (or_evict_record_entry)
        return or_evict_record_entry;
    LOW32(buffer_1[0]) = 0;
    value_14 = arg_1;
    value_1 = value_12;
    value_13 = arg_2;
    has_model_flag_set_2 = has_model_flag_set(pointer_safely);
    value_4 = 0;
    value_15 = arg_3;
    if (has_model_flag_set_2) {
        value_11 = 1;
    LABEL_12:
        value_5 = value_11;
        goto LABEL_13;
    }
    if ((uint32)is_entity_owned_by_online(pointer_safely)) {
        value_11 = 2;
        goto LABEL_12;
    }
    if ((uint8)get_ped_movement_bits(pointer_safely) > 1u) {
        value_11 = 3;
        goto LABEL_12;
    }
    value_5 = 4;
    if (is_entity_type_state_three(pointer_safely)) {
    LABEL_13:
        pool_used_size = 0;
        goto LABEL_14;
    }
    pool_used_size = 0;
    if (!has_entity_component_bit(pointer_safely)) {
        if (game_7DBE80(AT(uint32, pointer_safely, 156))) {
            value_11 = 5;
        } else {
            ped_task_info_value = get_ped_task_info_value(pointer_safely, (int *)buffer_1);
            if (LOW32(buffer_1[0]) | ped_task_info_value) {
                value_11 = 6;
            } else {
                if (!find_archetype_by_name(pointer_safely)) {
                    value_5 = 0;
                    pool_used_size = get_pool_used_size();
                    goto LABEL_14;
                }
                value_11 = 7;
            }
        }
        goto LABEL_12;
    }
LABEL_14:
    pointer_1 = (int128 *)(value_14 + 16);
    while (value_4 < pool_used_size && !value_5) {
        pool_object_slot = get_pool_object_slot(value_4);
        if (pool_object_slot)
            value_5 = 8 * (pointer_safely == (AT(uint64, pool_object_slot, 8) & 0xFFFFFFFFFFFFFFF0LL));
        else
            value_5 = 0;
        ++value_4;
    }
    if (value_5) {
        or_evict_record_entry = 0;
        ++rewind_data_2f5dd0[value_5];
    } else {
        value_6 = value_15;
        or_evict_record_entry = (int64)pointer_safely_2;
        value_7 = AT(uint32, pointer_safely, 156);
        value_8 = value_13;
        value_9 = AT(uint32, value_14, 12);
        value_10 = value_15 ^ 1;
        wide_4 = *pointer_1;
        wide_5 = pointer_1[1];
        wide_6 = pointer_1[2];
        *pointer_safely_2 = pointer_safely;
        AT(uint32, or_evict_record_entry, 8) = value_7;
        AT(uint64, or_evict_record_entry, 12) = (uint32)value_9;
        AT(uint16, or_evict_record_entry, 20) = 1;
        AT(uint16, or_evict_record_entry, 22) = value_10;
        AT(uint64, or_evict_record_entry, 24) = value_8;
        AT(uint128, or_evict_record_entry, 32) = wide_4;
        AT(uint128, or_evict_record_entry, 48) = wide_5;
        AT(uint128, or_evict_record_entry, 48) = wide_5;
        AT(uint128, or_evict_record_entry, 64) = wide_6;
        ((int64 (*)())capture_entity_pose)(pointer_safely, buffer_1, value_1, value_9, value_2, value_3, *(double *)&wide_4,
                                           *(double *)&wide_5, wide_4, *((uint64 *)&wide_4 + 1), wide_5, *((uint64 *)&wide_5 + 1), wide_6,
                                           *((uint64 *)&wide_6 + 1));
        *(uint64 *)&wide_7 = value_8 + 1;
        if (value_6) {
        }
        push_history_state(or_evict_record_entry, &wide_7);
        push_history_state(or_evict_record_entry, buffer_1);
        ++rewind_int_2f5df4;
    }
    return or_evict_record_entry;
}

// Returns a ring state by id if not yet overwritten.
int64 get_history_state_by_id(int arg_1) {
    if (arg_1 && (uint32)(AT(uint32, rewind_history_data, 2044220) - arg_1) <= 0x1FFF)
        return rewind_history_data + 48LL * (arg_1 & 0x1FFF) + 1639736;
    else
        return 0;
}

// Returns the index of the list entry with the same entity identity.
int64 find_matching_record(uint32 *pointer_1, int64 arg_1) {
    int64 value_1, value_2, result;
    uint8 *pointer_2;

    value_1 = *pointer_1;
    pointer_2 = (char *)pointer_1 + 78;
    value_2 = 0;
    result = -1;
    while (value_1 != value_2) {
        if (AT(uint16, arg_1, 60) == *((uint16 *)pointer_2 - 1) && AT(uint8, arg_1, 62) == *pointer_2 &&
            AT(uint32, arg_1, 12) == *(uint32 *)(pointer_2 - 50) && AT(uint32, arg_1, 8) == *(uint32 *)(pointer_2 - 54) &&
            *(uint64 *)arg_1 == *(uint64 *)(pointer_2 - 62)) {
            return (uint32)value_2;
        }
        ++value_2;
        pointer_2 += 64;
    }
    return result;
}

// Returns the ring index of the latest frame not after the given time.
int64 find_history_frame_at_time(int64 arg_1, uint64 arg_2) {
    int i;

    if (AT(uint32, arg_1, 2436)) {
        for (i = AT(uint32, arg_1, 2432); *(uint64 *)(arg_1 + 8LL * i) > arg_2 && i != (uint32)get_oldest_history_index(arg_1);
             i = (i + 301) % 302)
            ;
    } else {
        return (uint32)-1;
    }
    return (uint32)i;
}

// Returns the ring index of the oldest stored frame.
int64 get_oldest_history_index(int64 arg_1) {
    return (uint32)((AT(uint32, arg_1, 2432) - AT(uint32, arg_1, 2436) + 303) % 302);
}

// Marks newer game records near saved positions for removal.
void flag_nearby_records_for_removal(int64 arg_1, int arg_2) {
    int value_1, i, value_4;
    int64 value_2, value_3, j;
    char value_5;

    value_1 = 2500;
    if ((*(uint64 *)GAME_D5836E4) < 0x9C4u)
        value_1 = (*(uint64 *)GAME_D5836E4);
    value_4 = value_1;
    if (arg_2) {
        value_2 = GAME_D5836F0;
        for (i = 0; i != value_4; ++i) {
            if ((AT(uint8, value_2, 199) & 0xFE) != 2) {
                value_5 = AT(uint8, value_2, 604);
                if ((value_5 & 1) == 0) {
                    value_3 = arg_2 & (uint32) ~(arg_2 >> 31);
                    for (j = arg_1; value_3-- != 0; j += 20) {
                        if (AT(uint32, value_2, 640) - AT(uint32, j, 16) >= 0 &&
                            (float)(AT(float, j, 12) * AT(float, j, 12)) > get_distance_squared((float *)(value_2 + 112), (float *)j)) {
                            AT(uint8, value_2, 604) = value_5 | 1;
                            ++rewind_int_2f6014;
                            break;
                        }
                    }
                }
            }
            value_2 += 656;
        }
    }
}

// Reads one byte of the history frame at an offset from the current one.
int64 get_history_frame_byte(int64 arg_1, int arg_2) {
    return *(uint8 *)(*(uint64 *)arg_1 + 80LL * ((AT(uint32, arg_1, 8) + arg_2 + 302) % 302) + 2548);
}

// Zeroes array entries whose time is later than a limit.
int64 clear_entries_newer_than(int64 arg_1, int arg_2, int arg_3, uint32 arg_4) {
    int64 result;

    for (result = (uint32)(4 * arg_3); arg_2-- != 0; arg_1 += result) {
        if (*(uint32 *)arg_1 > arg_4) {
            *(uint32 *)arg_1 = 0;
            ++rewind_int_2f6030;
            if (arg_3 == 3)
                AT(uint64, arg_1, 4) = 0x1FFFF00000000LL;
        }
    }
    return result;
}

// ============================================================================
//  Ghosts And Effects
// ============================================================================

extern Vec256 ymmword_2E0DB8;
extern Vec256 ymmword_2E0D20;

// Returns one of up to three ghost entries if it is still valid.
int64 get_rewind_ghost_entity(uint32 arg_1, int64 tracked_entity_slot) {
    int64 value_1, entity_model_extra_data;
    uint64 value_2;
    char *text_1;

    value_1 = 0;
    *(uint128 *)tracked_entity_slot = 0u;
    if (arg_1 < LOW32(ymmword_2E0DB8.m256_f32[5]) && !LOW32(ymmword_2E0DB8.m256_f32[6])) {
        value_2 = 40LL * (int)arg_1;
        value_1 = *(uint64 *)&ymmword_2E0D20.m256_f32[value_2 / 4];
        if (value_1 && value_1 != read_game_global_pointer(GAME_E0DBCB0) &&
            (text_1 = (char *)&block_2e0d20 + value_2, (uint32)does_ped_record_match((int64)&block_2e0d20 + value_2, value_1)) &&
            get_entity_from_handle((uint64 *)text_1 + 1) == value_1 && get_entity_model_hash(value_1) == rewind_long_2e0db0 &&
            menu_frame_counter != *((uint32 *)text_1 + 8) && (uint32)is_ped_safe_to_use(value_1)) {
            entity_model_extra_data = get_entity_model_extra_data(value_1);
            if (entity_model_extra_data && (AT(uint8, entity_model_extra_data, 16) & 0x10) == 0)
                call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, (int128 *)(text_1 + 8), 3, 1, 0, 0);
            *(uint64 *)tracked_entity_slot = *((uint64 *)text_1 + 1);
            AT(uint64, tracked_entity_slot, 8) = *((uint64 *)text_1 + 2);
        } else {
            return 0;
        }
    }
    return value_1;
}

// Gives a ghost entity a glow color with a given strength.
void set_ghost_glow(int64 rewind_ghost_entity, int arg_1, double amount_1) {
    double amount_2;
    float amount_3;
    int128 wide_1;
    uint64 buffer_1[4];

    if (find_component_of_type_nine(rewind_ghost_entity)) {
        buffer_1[0] = 0;
        wide_1 = 0u;
        if (arg_1) {
            if (arg_1 <= 0) {
                amount_3 = 0.0;
            } else if ((uint32)arg_1 >= 0x69) {
                amount_3 = 1.0;
            } else {
                amount_3 = (float)arg_1 / 105.0;
            }
            *(float *)&wide_1 = amount_3 * 0.80000001;
            if (arg_1 >= 182) {
                *(uint64 *)&amount_2 = 1058306785;
            } else {
                HIGH32(amount_2) = 0;
                *(float *)&amount_2 = (float)((float)((float)arg_1 / 182.0) * 0.38999999) + 0.19;
            }
            *((float *)&wide_1 + 1) = *(float *)&amount_2 * amount_3;
            *(float *)&amount_2 = (float)(*(float *)&amount_2 * amount_3) * 0.50700003;
            HIGH32(wide_1) = LOW32(amount_2);
            *(float *)buffer_1 = amount_3;
        }
        game_2243A40(rewind_ghost_entity, &wide_1, 1, 0.0, amount_2);
    }
}

extern Vec256 ymmword_2E0D60;
extern Vec256 ymmword_2E0D40;
extern Vec256 ymmword_2E0D20;
extern Vec256 ymmword_2E0DB8;
extern Vec256 ymmword_2E0D80;

// Probably: creates, moves and removes up to three ghost copies during a rewind.
void update_rewind_ghosts(int64 game_global_pointer, int128 *tracked_entity_slot, int arg_1) {
    int value_1, value_2, item_table_index, item_table_index_2, current_has_outfit_config_changed, current_active_outfit_base_slot;
    float amount_1, amount_2;
    int64 value_3, entity, value_4, i, explosion_2, value_5;
    uint64 explosion;
    uint32 value_6, value_7;
    Vec256 *pointer_1;
    int64 *pointer_2;
    uint64 *entity_pool;
    char *explosion_3;
    int128 *tracked_entity_slot_2;
    uint128 *appearance_request_record;
    uint64 buffer_1[4];
    uint32 buffer_2[11];

    if (!arg_1 || LOW32(ymmword_2E0DB8.m256_f32[6])) {
        delete_rewind_ghost_model();
        amount_1 = ymmword_2E0DB8.m256_f32[5];
        if (!LOW32(ymmword_2E0DB8.m256_f32[5])) {
            amount_1 = 0.0;
        LABEL_29:
            pointer_2 = (int64 *)&block_2e0d20;
            for (i = 0; i < LOW_INT32(amount_1); ++i) {
                if (*pointer_2) {
                    if ((uint32)does_ped_record_match(pointer_2, *pointer_2))
                        return;
                    amount_1 = ymmword_2E0DB8.m256_f32[5];
                }
                pointer_2 += 5;
            }
            *(uint128 *)ymmword_2E0DB8.m256_f32 = 0u;
            *(uint128 *)&ymmword_2E0DB8.m256_f32[4] = 0u;
            rewind_data_2e0da0 = 0u;
            *(uint128 *)&rewind_long_2e0db0 = 0u;
            *(uint128 *)ymmword_2E0D80.m256_f32 = 0u;
            *(uint128 *)&ymmword_2E0D80.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2E0D60.m256_f32 = 0u;
            *(uint128 *)&ymmword_2E0D60.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2E0D40.m256_f32 = 0u;
            *(uint128 *)&ymmword_2E0D40.m256_f32[4] = 0u;
            *(uint128 *)ymmword_2E0D20.m256_f32 = 0u;
            *(uint128 *)&ymmword_2E0D20.m256_f32[4] = 0u;
            return;
        }
        pointer_1 = &block_2e0d20;
        LOW32(ymmword_2E0DB8.m256_f32[6]) = 1;
        memset(buffer_1, 0, sizeof(buffer_1));
        value_2 = 0;
        value_3 = 0;
        entity = 0;
        while (1) {
            if (value_3 >= LOW_INT32(amount_1))
                goto LABEL_29;
            value_4 = *(uint64 *)pointer_1->m256_f32;
            if (*(uint64 *)pointer_1->m256_f32) {
                if (!LOW32(pointer_1[1].m256_f32[1]))
                    break;
            }
        LABEL_27:
            amount_1 = ymmword_2E0DB8.m256_f32[5];
            ++value_3;
            pointer_1 = (Vec256 *)((char *)pointer_1 + 40);
        }
        if (!value_2) {
            call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)buffer_1);
            entity = get_entity_from_handle(buffer_1);
        }
        if (value_4 != entity && value_4 != read_game_global_pointer(GAME_E0DBCB0) && (uint32)does_ped_record_match(pointer_1, value_4)) {
            if (!(uint32)is_ped_safe_to_use(value_4)) {
            LABEL_26:
                value_2 = 1;
                goto LABEL_27;
            }
            if (get_entity_model_hash(value_4) == rewind_long_2e0db0) {
                if (get_entity_from_handle(&pointer_1->m256_f32[2]) == value_4)
                    call_native_int(NATIVE_SET_ENTITY_ALPHA, (int128 *)&pointer_1->m256_f32[2], 4, 0, 0, 0);
                remove_entity_from_world(value_4);
                LOW32(pointer_1[1].m256_f32[1]) = 1;
                goto LABEL_26;
            }
        }
        *(uint64 *)pointer_1->m256_f32 = 0;
        goto LABEL_26;
    }
    if (!rewind_long_2e0da8 || LOW32(ymmword_2E0DB8.m256_f32[4])) {
        if (game_global_pointer == 0 || tracked_entity_slot == 0)
            goto LABEL_9;
        if (player_state_flags)
            goto LABEL_9;
        LOW8(value_1) = is_game_flag_set();
        if (value_1 || game_global_pointer != read_game_global_pointer(GAME_E0DBCB0) ||
            !(uint32)get_pool_handle_of_pointer(GAME_E0ECE80, game_global_pointer, buffer_2) ||
            get_entity_from_handle(tracked_entity_slot) != game_global_pointer || !(uint32)is_ped_safe_to_use(game_global_pointer) ||
            !(uint32)is_human_ped(game_global_pointer) || DWORD1(outfits_block_2d1528) || (uint32)outfit_change_busy_state ||
            (uint32)model_change_stage || pending_character_swap_steps || soft_swap_stage || soft_swap_reload_stage ||
            soft_swap_wait_stage || outfit_apply_stage || (uint32)get_ped_model_flag_five(game_global_pointer)) {
            goto LABEL_9;
        }
        if (rewind_long_2e0da8) {
            if (rewind_long_2e0da8 != game_global_pointer ||
                JOIN64(buffer_2[0], AT(uint32, game_global_pointer, 156)) != *(uint64 *)ymmword_2E0DB8.m256_f32 ||
                get_entity_model_hash(game_global_pointer) != rewind_long_2e0db0 ||
                (uint32)(menu_frame_counter - LOW32(ymmword_2E0DB8.m256_f32[3])) > 0x12C) {
                goto LABEL_9;
            }
            if ((uint32)is_appearance_asset_ready((int64)&ymmword_2E0D80.m256_f32[6]) &&
                (call_native_with_arguments(NATIVE_HAS_MODEL_LOADED, 1u, rewind_long_2e0db0, 0, 0, 0) & 1) != 0) {
                entity_pool = get_entity_pool_by_type(3, &value_7);
                if (entity_pool == 0 || value_7 < 0x11)
                    goto LABEL_9;
                if (*((uint32 *)entity_pool + 4) >= value_7 - 16)
                    goto LABEL_9;
                if (!(uint32)has_free_script_handle_slots())
                    goto LABEL_9;
                item_table_index = find_item_table_index(rewind_long_2e0db0);
                if (!item_table_index)
                    goto LABEL_9;
                item_table_index_2 = item_table_index;
                get_entity_coords_3d(game_global_pointer, buffer_1);
                explosion =
                    create_explosion(item_table_index_2, buffer_1, (uint128 *)game_global_pointer, (int64)&ymmword_2E0D80.m256_f32[6]);
                if (!explosion)
                    goto LABEL_9;
                explosion_2 = explosion;
                if (explosion == game_global_pointer)
                    goto LABEL_9;
                value_5 = 10LL * LOW_INT32(ymmword_2E0DB8.m256_f32[5]);
                if (!(uint32)get_pool_handle_of_pointer(GAME_E0ECE80, explosion, &ymmword_2E0D20.m256_f32[value_5 + 6]) ||
                    !(uint32)is_ped_safe_to_use(explosion_2) || get_entity_model_hash(explosion_2) != rewind_long_2e0db0 ||
                    (explosion_3 = (char *)&block_2e0d20 + value_5 * 4, tracked_entity_slot_2 = (int128 *)(explosion_3 + 8),
                     get_entity_script_handle(explosion_2, (int64)(explosion_3 + 8)),
                     get_entity_from_handle((uint64 *)explosion_3 + 1) != explosion_2)) {
                    remove_entity_from_world(explosion_2);
                LABEL_9:
                    delete_rewind_ghost_model();
                    return;
                }
                *(uint64 *)explosion_3 = explosion_2;
                *((uint32 *)explosion_3 + 7) = AT(uint32, explosion_2, 156);
                *((uint32 *)explosion_3 + 8) = menu_frame_counter;
                ++LOW32(ymmword_2E0DB8.m256_f32[5]);
                call_native_int(NATIVE_SET_ENTITY_ALPHA, tracked_entity_slot_2, 4, 0, 0, 0);
                call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot_2, 5, 0, 1, 0);
                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_2, 3, 1, 0, 0);
                call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, tracked_entity_slot_2, 3, 1, 0, 0);
                call_native_int(NATIVE_SET_PED_CAN_RAGDOLL, tracked_entity_slot_2, 3, 0, 0, 0);
                call_native_int(NATIVE_SET_PED_CONFIG_FLAG, tracked_entity_slot_2, 4, 57, 1, 0);
                if (get_entity_model_extra_data(explosion_2))
                    call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, tracked_entity_slot_2, 3, 1, 0, 0);
                if (LOW32(ymmword_2E0DB8.m256_f32[5]) == 3)
                    goto LABEL_9;
            }
        } else {
            rewind_long_2e0da8 = game_global_pointer;
            LOW32(ymmword_2E0DB8.m256_f32[1]) = buffer_2[0];
            ymmword_2E0DB8.m256_f32[0] = AT(float, game_global_pointer, 156);
            LOW32(ymmword_2E0DB8.m256_f32[3]) = menu_frame_counter;
            rewind_long_2e0db0 = get_entity_model_hash(game_global_pointer);
            if (!rewind_long_2e0db0)
                goto LABEL_9;
            LOW32(amount_2) = call_native_no_result_buffer(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0);
            value_6 = LOW32(amount_2);
            if (LOW16(amount_2) == 0xFFFF)
                goto LABEL_9;
            ymmword_2E0DB8.m256_f32[2] = amount_2;
            LOW32(ymmword_2E0DB8.m256_f32[4]) = 1;
            if ((call_native_int(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, tracked_entity_slot, 3, LOW32(amount_2), 0, 0) & 1) == 0)
                goto LABEL_9;
            current_has_outfit_config_changed = has_outfit_config_changed;
            current_active_outfit_base_slot = active_outfit_base_slot;
            has_outfit_config_changed = 1;
            capture_and_repair_outfit(tracked_entity_slot, value_6);
            has_outfit_config_changed = current_has_outfit_config_changed;
            active_outfit_base_slot = current_active_outfit_base_slot;
            if (!(uint32)start_outfit_streaming(value_6))
                goto LABEL_9;
            game_401050(GAME_B4F8B50);
            appearance_request_record = (uint128 *)get_appearance_request_record(value_6);
            if (appearance_request_record)
                *(uint128 *)&ymmword_2E0D80.m256_f32[6] = *appearance_request_record;
            game_401000(GAME_B4F8B50);
            if (!LOW32(ymmword_2E0D80.m256_f32[6]))
                goto LABEL_9;
        }
    }
}

extern Vec256 ymmword_2E0DB8;

// Releases the model or entity held for the ghosts.
int64 delete_rewind_ghost_model(void) {
    int64 appearance_request_record, result;

    if (LOW32(ymmword_2E0DB8.m256_f32[4])) {
        game_401050(GAME_B4F8B50);
        appearance_request_record = get_appearance_request_record(LOW32(ymmword_2E0DB8.m256_f32[2]));
        result = game_401000(GAME_B4F8B50);
        if (appearance_request_record)
            result = call_native_with_arguments(NATIVE_RELEASE_OUTFIT_COLLECTION, 1u, LOW32(ymmword_2E0DB8.m256_f32[2]), 0, 0, 0);
        ymmword_2E0DB8.m256_f32[4] = 0.0;
    }
    return result;
}

// Copies 16 saved values into a game array, or clears them.
int64 write_rewind_marker_values(int64 arg_1, int arg_2) {
    int64 result;
    int value_1;
    int *pointer_1;

    pointer_1 = (int *)(arg_1 + 2002904);
    for (result = 0; result != 16; ++result) {
        if (arg_2)
            value_1 = *pointer_1;
        else
            value_1 = 0;
        pointer_1 += 10;
        *(uint32 *)(camera_frame_data + 4 * result + 1080492) = value_1;
    }
    return result;
}

// Restores the status bytes of game records and keeps a pruned saved list.
void restore_world_record_states(int arg_1) {
    int64 current_rewind_history_data, i, value_3, value_4, value_5, value_7, value_8, value_9;
    int world_record_count;
    uint64 value_1;
    char value_2;
    uint32 value_6;
    char *text_1;
    uint8 *pointer_1;

    current_rewind_history_data = rewind_history_data;
    if (AT(uint32, rewind_history_data, 1495260)) {
        world_record_count = get_world_record_count();
        text_1 = (char *)0x16D0E8LL + current_rewind_history_data;
        for (i = 0; i != world_record_count; ++i) {
            pointer_1 = (uint8 *)(current_rewind_history_data + 1495280);
            value_1 = 0;
            value_2 = *(uint8 *)(656 * i + GAME_D5837B7);
            while ((value_2 & 0xFE) == 2 && value_1 < AT(uint32, current_rewind_history_data, 1495260)) {
                if (*((uint32 *)pointer_1 - 2) == *(uint32 *)(656 * i + GAME_D5837BC) && (!arg_1 || *((uint32 *)pointer_1 - 1) == arg_1)) {
                    value_2 = *pointer_1;
                    *(uint8 *)(656 * i + GAME_D5837B7) = *pointer_1;
                }
                ++value_1;
                pointer_1 += 12;
            }
        }
        value_3 = current_rewind_history_data + 1495276;
        value_4 = 0;
        value_5 = 12LL * AT(uint32, current_rewind_history_data, 1495260);
        value_6 = 0;
        while (value_5 != value_4) {
            if (arg_1 && AT(uint32, value_3, value_4) != arg_1) {
                value_7 = value_6;
                value_8 = value_3 + value_4 - 4;
                ++value_6;
                value_7 *= 12;
                *(uint32 *)&text_1[value_7 + 8] = AT(uint32, value_8, 8);
                *(uint64 *)&text_1[value_7] = *(uint64 *)value_8;
            }
            value_4 += 12;
        }
        AT(uint32, current_rewind_history_data, 1495260) = value_6;
        value_9 = AT(uint32, current_rewind_history_data, 1495256);
        if ((uint32)value_9)
            flag_records_newer_than(value_9);
    }
}

// Returns the game's record count capped at 2500.
int64 get_world_record_count(void) {
    int64 result;

    result = 2500;
    if ((*(uint64 *)GAME_D5836E4) < 0x9C4u)
        return (*(uint64 *)GAME_D5836E4);
    return result;
}

// Returns the owner id of a game record when its type qualifies.
int64 get_world_record_owner(int64 *pointer_1) {
    int64 value_1, result;
    uint32 value_2, value_3;
    int is_valid, value_4;

    value_1 = *pointer_1;
    value_2 = *((uint32 *)pointer_1 + 63);
    is_valid = is_valid_pointer(*pointer_1);
    result = 0;
    value_3 = 0;
    if (is_valid)
        value_3 = AT(uint32, value_1, 4);
    if (value_2 <= 0x1F) {
        value_4 = -15728641;
        if (_bittest(&value_4, value_2)) {
            if ((*((uint8 *)pointer_1 + 604) & 1) == 0) {
                result = 0;
                if ((value_3 & 0x3E0000) == 0x40000)
                    return value_3;
            }
        }
    }
    return result;
}

// Probably: walks a game list of up to 8192 items to record or undo changes since a time.
int64 record_or_replay_world_objects(uint64 arg_1, int arg_2) {
    int64 current_rewind_history_data, pointer_safely, pointer_safely_2, pointer_safely_3, value_2, value_5, value_6, pointer_safely_4,
        pointer_safely_5, pointer_safely_6, pointer_safely_7, value_8, value_9, value_15;
    int64 value_17, entity_history_record, result, value_21, current_rewind_history_data_4, pointer_safely_9, or_evict_record_entry,
        value_25, matches_handle_generation_3, value_28;
    uint32 value_1, value_3, value_4, value_13, value_24, value_26, value_30;
    bool value_7;
    uint64 value_10, current_rewind_history_data_3, i, value_11, value_12, value_14, value_16, value_22, pointer_safely_10;
    int64 matches_handle_generation_2;
    int value_18, value_19, value_20, value_23, value_27, value_29;
    uint32 *current_rewind_history_data_2;
    uint32 *pointer_1;
    uint64 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_safely_8;
    uint32 *current_rewind_history_data_5;

    current_rewind_history_data = rewind_history_data;
    value_22 = arg_1;
    pointer_safely = read_pointer_safely(GAME_E945BE8);
    value_29 = arg_2;
    if (pointer_safely && (pointer_safely_2 = read_pointer_safely(pointer_safely + 392)) != 0) {
        pointer_safely_3 = pointer_safely_2;
        pointer_safely_9 = read_pointer_safely(pointer_safely_2 + 72);
        if (pointer_safely_9) {
            value_1 = AT(uint32, pointer_safely_3, 68);
            value_2 = 0x2000;
            if (value_1 < 0x2000)
                value_2 = value_1;
            value_25 = value_2;
        } else {
            value_25 = 0;
        }
        value_3 = AT(uint32, pointer_safely_3, 24);
    } else {
        value_25 = 0;
        pointer_safely_9 = 0;
        value_3 = 0;
    }
    value_4 = AT(uint32, current_rewind_history_data, 2044224);
    value_26 = value_3;
    value_5 = current_rewind_history_data + 1508584;
    if (!value_4)
        value_4 = value_3;
    value_6 = 0;
    value_24 = value_4;
    pointer_3 = (uint32 *)((char *)0x16DCF4LL + current_rewind_history_data);
    while (value_6 != value_25) {
        pointer_safely_4 = read_pointer_safely(pointer_safely_9 + 8 * value_6);
        if (pointer_safely_4) {
            pointer_safely_5 = pointer_safely_4;
            if ((int)(AT(uint32, pointer_safely_4, 1284) - value_24 + 500) >= 0 && (AT(uint8, pointer_safely_4, 1304) & 1) == 0) {
                pointer_safely_6 = read_pointer_safely(pointer_safely_4 + 256);
                if (pointer_safely_6) {
                    if ((AT(uint8, pointer_safely_6, 425) & 0x10) != 0 && (AT(uint8, pointer_safely_6, 332) & 1) != 0) {
                        pointer_safely_7 = read_pointer_safely(pointer_safely_6 + 72);
                        if (pointer_safely_7) {
                            if (AT(uint8, pointer_safely_7, 48) == 4) {
                                value_7 = (AT(uint8, pointer_safely_7, 253) & 0x40) == 0;
                                pointer_safely_10 = pointer_safely_7;
                                value_8 = value_7 ? 0LL : game_572590(AT(uint32, pointer_safely_7, 156));
                                value_9 = value_8;
                                if ((uint32)is_valid_pointer(value_8)) {
                                    value_30 = AT(uint32, value_9, 620);
                                    if (value_30) {
                                        if ((uint32)get_pool_handle_of_pointer(GAME_EB99520, pointer_safely_10, &value_23)) {
                                            LOW32(matches_handle_generation_3) = AT(uint32, pointer_safely_5, 1284);
                                            value_27 = value_23;
                                            or_evict_record_entry =
                                                find_or_evict_record_entry(pointer_safely_10, value_23, &pointer_safely_8);
                                            current_rewind_history_data_4 = current_rewind_history_data;
                                            current_rewind_history_data_2 = (uint32 *)current_rewind_history_data;
                                            value_10 = 0;
                                            current_rewind_history_data_3 = 0;
                                            while (!current_rewind_history_data_3 && !or_evict_record_entry && value_10 < 0x20) {
                                                if (current_rewind_history_data_2[4]) {
                                                    value_7 = !matches_handle_generation(value_30, current_rewind_history_data_2[2],
                                                                                         current_rewind_history_data_2[3]);
                                                    current_rewind_history_data_3 = 0;
                                                    if (!value_7)
                                                        current_rewind_history_data_3 = (uint64)current_rewind_history_data_2;
                                                } else {
                                                    current_rewind_history_data_3 = 0;
                                                }
                                                ++value_10;
                                                current_rewind_history_data_2 += 2718;
                                            }
                                            pointer_1 = pointer_3;
                                            current_rewind_history_data_5 = (uint32 *)current_rewind_history_data_3;
                                            LOW8(value_28) = (current_rewind_history_data_3 | or_evict_record_entry) != 0;
                                            matches_handle_generation_2 = 0;
                                            for (i = 0; !((uint8)value_28 | (i > 0x7F)) && !matches_handle_generation_2; ++i) {
                                                if (*(uint64 *)(pointer_1 - 3))
                                                    matches_handle_generation_2 =
                                                        matches_handle_generation(value_30, *(pointer_1 - 1), *pointer_1);
                                                else
                                                    matches_handle_generation_2 = 0;
                                                pointer_1 += 20;
                                            }
                                            value_11 = 0;
                                            value_12 = 1000LL * (value_26 - (uint32)matches_handle_generation_3);
                                            if (value_22 >= value_12)
                                                value_11 = value_22 - value_12;
                                            value_13 = value_30 & 0x1FFFF;
                                            if (matches_handle_generation_2)
                                                value_13 = 0x8000;
                                            if ((uint8)value_28)
                                                value_13 = 0x8000;
                                            if ((value_30 & 0x3E0000) != 0x80000)
                                                value_13 = 0x8000;
                                            if (value_13 > 0x7FFF) {
                                                current_rewind_history_data = current_rewind_history_data_4;
                                            } else {
                                                current_rewind_history_data = current_rewind_history_data_4;
                                                if (*(uint16 *)((char *)0x1804E8LL + 2 * value_13 + current_rewind_history_data_4)) {
                                                    value_14 = (uint64)((uint32) * (uint16 *)((char *)0x1804E8LL + 2 * value_13 +
                                                                                              current_rewind_history_data_4) -
                                                                        1)
                                                               << 6;
                                                    value_15 = AT(uint64, value_5, value_14);
                                                    if (value_15) {
                                                        matches_handle_generation_3 = matches_handle_generation_2;
                                                        value_28 = value_11;
                                                        value_21 = value_5 + value_14;
                                                        if (matches_handle_generation(value_30, AT(uint32, value_15, 156),
                                                                                      *(uint32 *)(value_5 + value_14 + 12))) {
                                                            value_16 = value_28;
                                                            value_17 = 0x7FFFFFFFFFFFFFFFLL;
                                                            if (!value_29)
                                                                value_17 = value_28;
                                                            entity_history_record =
                                                                get_entity_history_record(value_21, value_17, 1, value_22);
                                                            LOW32(matches_handle_generation_2) = matches_handle_generation_3;
                                                            value_11 = value_16;
                                                            if (entity_history_record) {
                                                                find_or_evict_record_entry(pointer_safely_10, value_27, &pointer_safely_8);
                                                                value_11 = value_28;
                                                                LOW32(matches_handle_generation_2) = 1;
                                                            }
                                                        } else {
                                                            value_11 = value_28;
                                                            LOW32(matches_handle_generation_2) = matches_handle_generation_3;
                                                        }
                                                    }
                                                }
                                            }
                                            if (!or_evict_record_entry &&
                                                (matches_handle_generation_2 || current_rewind_history_data_5 != 0)) {
                                                if (value_29 || current_rewind_history_data_5 &&
                                                                    (value_18 = current_rewind_history_data_5[12]) != 0 &&
                                                                    AT(uint32, pointer_safely_5, 1284) - value_18 <= 99) {
                                                    AT(uint8, pointer_safely_5, 1304) |= 1u;
                                                    (*(uint64 *)GAME_E945DB0) = 1;
                                                    ++rewind_int_2f5dc8;
                                                } else {
                                                    pointer_2 = pointer_safely_8;
                                                    value_19 = AT(uint32, pointer_safely_10, 156);
                                                    *pointer_safely_8 = pointer_safely_10;
                                                    value_20 = value_27;
                                                    *((uint32 *)pointer_2 + 2) = value_19;
                                                    *((uint32 *)pointer_2 + 3) = value_20;
                                                    pointer_2[2] = 0;
                                                    pointer_2[3] = value_11;
                                                    *((uint128 *)pointer_2 + 2) = 0u;
                                                    *((uint128 *)pointer_2 + 3) = 0u;
                                                    *((uint128 *)pointer_2 + 3) = 0u;
                                                    *((uint128 *)pointer_2 + 4) = 0u;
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
        ++value_6;
    }
    value_7 = value_29 == 0;
    result = value_26;
    AT(uint32, current_rewind_history_data, 2044228) = value_26;
    if (!value_7)
        result = AT(uint32, current_rewind_history_data, 2044224);
    AT(uint32, current_rewind_history_data, 2044224) = result;
    return result;
}

// Removes entities and records created after the playback time.
void remove_effects_after_time(int64 arg_1, uint64 arg_2, uint32 arg_3, int arg_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, entity;
    uint32 value_2, value_8;
    uint64 value_3;
    int32 value_4;
    int value_5, value_6, value_7;
    Vec128 vector_2;
    uint8 buffer_1[16];

    value_1 = 0;
    vector_2 = vector_1;
    value_8 = arg_3;
    value_7 = arg_4;
    while (value_1 != 1024) {
        value_2 = *(uint32 *)(arg_1 + value_1 + 2020032);
        if (value_2 && *(uint64 *)((char *)0x1ED2B8LL + arg_1 + value_1) > arg_2 && value_7) {
            entity = get_entity_by_script_index(value_2);
            if (entity) {
                if ((uint32)get_entity_handle_limited(entity, buffer_1, &value_7)) {
                    call_native_no_result_buffer(NATIVE_REMOVE_PICKUP, buffer_1, 2);
                    ++rewind_int_2f6010;
                }
            }
            *(uint32 *)(arg_1 + value_1 + 2020032) = 0;
        }
        value_1 += 16;
    }
    if (((*(uint64 *)GAME_EB99614) & 7) == 0 || !AT(uint32, arg_1, 2440)) {
        value_3 = vector_2.m128_u64[0];
        value_4 = vector_2.m128_i32[2];
        value_5 = 1112014848;
        value_6 = *(uint32 *)(arg_1 + 4LL * value_8 + 2015552);
        flag_nearby_records_for_removal(&value_3, 1);
    }
}

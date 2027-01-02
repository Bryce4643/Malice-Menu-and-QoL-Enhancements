// ============================================================================
//  Online Look
//  Applying another player's outfit, overlays and fighting style in an online
//  session.
//
//  In this file:
//    Applying Looks                               7
//    Outfit Pieces                                10
//    Fighting And Animation                       4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Applying Looks
// ============================================================================

// Applies a player's clothes, blood, props, style and fight actions to their ped.
int64 apply_remote_player_look(int arg_1, int64 arg_2, int64 arg_3, int arg_4, int64 arg_5) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_20;
    int64 value_1, entity_physics_record, entity_weapon_object, value_5, i, value_7, entity_weapon_object_2, value_9, value_10, value_13,
        value_14, value_17, vehicle_type_data, vehicle_type_data_2;
    int64 vehicle_type_data_3, current_online_message_queue, value_22, value_23, value_24, value_25, value_29, vehicle_part_definition,
        vehicle_part_definition_2, current_online_message_queue_2, value_34, value_35, value_43, value_51;
    int64 value_52, player_state_slot_2, value_54, value_55, value_56, value_57, value_58, entity_model_hash, value_60, value_61, value_67,
        entity_model_hash_2, value_72, value_73;
    int64 value_74, entity_model_hash_3, j, current_online_message_queue_3, text, value_79, value_80, value_84, player_state_slot_3,
        value_85, entity_drawable_part_2, entity_component_checked, value_90, entity_model_hash_4;
    int64 value_93, value_94, k, m, entity_weapon_object_4, value_96, entity_component_checked_2, entity_component_checked_3, ped_task_data,
        ped_task_data_2, value_99, value_103, entity_pool_handle, game_global_pointer;
    int64 game_global_pointer_2, value_109, current_remote_attachment_table, value_110, record, record_2, value_113, value_114, ii,
        value_119, value_121, value_123, jj, value_125;
    int64 kk, record_3, value_129, value_131, value_132, current_online_message_queue_4, value_133, n, value_136,
        entity_component_checked_4, entity_component_checked_5, player_state_slot_6, player_state_slot_7, entity_model_hash_5;
    int64 value_137, value_139, value_141, value_142, value_143, value_144, value_146, value_147, value_148, value_151, mm, value_153, i1,
        value_154;
    int64 vehicle_motion_node, motion_node_data, player_pose_buffer, model_info_entry, model_info_entry_2, value_164, entity_pool_handle_2,
        motion_node_data_2, model_info_entry_3, value_192, nn, value_204, value_207, value_208;
    int64 value_209, value_210, ped_weapon_manager, value_211, i2, current_remote_model_table, current_remote_model_table_2, value_221,
        value_222, value_223, value_224, result, current_motion_device_state, value_225;
    int64 ped_skeleton, ped_skeleton_2, ped_skeleton_3, session_time_us, session_time_us_2, value_232, value_234, value_236, value_239,
        value_242, value_243, current_online_message_queue_6, value_244, value_245;
    int64 entity_pool_handle_3, value_250, value_251, entity_weapon_object_8;
    int value_2, value_3, value_4, valid_small_index, value_11, value_15, quantize_float_14_bits_2, quantize_float_14_bits_3, value_19,
        session_time_ticks, value_20, hash_clothing_list_2, hash_clothing_list_3, value_27;
    int value_30, value_37, value_38, value_39, value_40, value_42, value_44, value_46, value_48, value_50, is_valid, value_62,
        entity_weapon_object_3, hash_clothing_list_4;
    int value_70, value_71, value_75, value_76, value_78, value_83, value_86, value_87, clip_hash, unused_matching_prop, value_89,
        unused_matching_prop_2, player_state_slot_4, value_98;
    int hash_clothing_list_5, value_105, collect_clip_set_hashes_2, value_107, is_valid_2, value_115, is_valid_3, value_124, value_127,
        is_value_in_list_2, value_135, current_online_message_queue_5, is_entity_native_flag_set_2, value_140;
    int item_hash, value_145, prop_to_remove, prop_to_remove_2, value_149, is_known_weapon_hash_2, player_vehicle_record,
        entity_model_hash_6, entity_model_hash_7, entity_model_hash_8, value_160, can_players_interact_2, classify_ped, classify_ped_2;
    int entity_model_hash_9, entity_model_hash_10, value_169, player_state_slot_8, entity_weapon_object_6, value_172,
        entity_weapon_object_7, entity_model_hash_11, value_173, validate_model_hash_2, value_178, value_179, value_183, value_184;
    int value_189, value_190, is_weapon_hash_usable_2, player_state_slot_9, value_196, value_197, value_198, value_199, value_200,
        value_201, clear_ped_tasks_2, value_205, clear_ped_tasks_3, weapon_model_hash;
    int value_214, value_215, is_player_link_ready_2, value_226, prop_to_remove_3, value_229, value_230, value_231, value_238,
        hash_clothing_list_6, player_hit_time, value_247, value_248, value_249;
    float amount_1, amount_2, amount_3, amount_4, decode_time_offset_value_2, amount_5, amount_7, amount_8, amount_9,
        decode_time_offset_value_3, amount_11, amount_12, amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23;
    bool value_6, value_12, value_65, value_88, value_100, value_175, value_182, value_202;
    uint32 value_8, value_21, value_26, value_28, value_33, value_41, value_45, value_47, value_49, value_63, value_68,
        encode_animation_state_2, unused_matching_prop_3, value_95;
    uint32 value_108, value_111, value_112, value_116, value_128, value_134, prop_bone_index, clip, value_138, vehicle_ped_is, value_152,
        value_155, value_157, value_159;
    uint32 value_161, value_162, value_166, value_167, value_168, value_177, value_187, value_188, value_194, value_212, value_227,
        value_228, value_241, value_246;
    char value_16, value_53, value_64, value_82, value_91, value_156, value_158, value_163, value_174, value_176, value_180, value_185,
        value_186, value_193;
    char value_203, value_206, value_216, value_217, value_219;
    uint8 value_18, value_69, value_77, value_101, value_171, value_181, value_218, value_220;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 player_state_slot_10, entity_model_hash_12;
    double amount_6, amount_10;
    uint64 value_31, value_32, value_36, value_59, value_81, value_92, value_97, value_102, value_104, entity_weapon_object_5, value_106,
        value_117, value_118, value_120;
    uint64 value_126, value_150, value_195, value_213, value_235, value_237, value_240, decode_time_offset_value_4;
    uint32 value_66;
    uint16 value_122, value_130;
    int is_fight_action_allowed_2;
    int32 value_165, value_170;
    int16 value_191;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19;
    int64 value_233;
    uint8 *player_receive_slot;
    uint8 *entity;
    uint8 *player_outfit_slot;
    uint32 *typed_variable_slot;
    uint8 *player_state_slot;
    uint8 *entity_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint8 *pointer_3;
    float *pointer_4;
    float *pointer_5;
    uint32 *pointer_6;
    uint8 *pointer_7;
    uint32 *pointer_8;
    uint128 *pointer_9;
    uint8 *pointer_10;
    char *text_1;
    float *data_offset;
    int128 *remote_prop_record;
    uint8 *entity_drawable_part;
    int128 *pointer_11;
    int128 *remote_prop_record_2;
    char *text_2;
    uint64 *pointer_12;
    int128 *remote_prop_record_3;
    uint8 *pointer_13;
    uint8 *remote_prop_record_4;
    char *text_3;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint8 *player_state_slot_5;
    uint32 *pointer_16;
    int *pointer_17;
    uint8 *remote_prop_record_5;
    uint8 *remote_prop_record_6;
    int128 *pointer_18;
    uint8 *entity_3;
    const char *text_4;
    const char *text_5;
    uint128 *pointer_19;
    int128 *remote_player_record;
    const char *text_6;
    int128 *tracked_entity_slot;
    uint8 *pointer_20;
    uint8 *remote_prop_record_7;
    int128 *remote_prop_record_8;
    Vec256 buffer_1[10];
    float buffer_2[22];
    uint8 buffer_3[16];
    uint32 buffer_4[90];
    uint8 *pointer_21;
    uint8 *pointer_22;
    int128 *tracked_entity_slot_2;
    int128 *remote_prop_record_9;
    uint32 *pointer_23;
    uint8 *entity_4;
    int128 *remote_prop_record_10;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = arg_5;
    value_2 = (uint8)arg_1;
    tracked_entity_slot_2 = (int128 *)arg_3;
    entity_4 = (uint8 *)arg_2;
    value_249 = arg_1;
    online_current_step_name = "body: look";
    value_248 = arg_4;
    value_250 = (uint8)arg_1;
    value_251 = arg_5;
    if (arg_4 || is_player_turn_this_frame(arg_1)) {
        if (online_reassembly_buffer)
            player_receive_slot = find_player_receive_slot(arg_1, 0);
        else
            player_receive_slot = 0;
        if (value_248)
            call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, *(uint64 *)tracked_entity_slot_2,
                                       *((uint64 *)tracked_entity_slot_2 + 1), 310, 0);
        if (player_receive_slot) {
            amount_1 = *((float *)player_receive_slot + 6);
            if (amount_1 > 0.0) {
                call_with_entity_handle_field(entity_4);
                amount_2 = *((float *)player_receive_slot + 6);
                vector_2.m128_i32[0] = 0x7FFFFFFF;
                vector_2.m128_i32[1] = 0x7FFFFFFF;
                vector_2.m128_i32[2] = 0x7FFFFFFF;
                vector_2.m128_i32[3] = 0x7FFFFFFF;
                amount_3 = fabs(amount_2 - amount_1);
                if (amount_3 > 0.00019999999) {
                    vector_20 = vector_2;
                    if (value_248) {
                        entity = entity_4;
                    } else {
                        amount_4 = amount_1 * 0.1;
                        entity = entity_4;
                        if ((float)(amount_1 * 0.1) < amount_3) {
                            if ((float)(amount_2 - amount_1) >= 0.0)
                                amount_2 = amount_1 + amount_4;
                            else
                                amount_2 = amount_1 - amount_4;
                        }
                    }
                    value_3 = *((uint32 *)entity + 39);
                    *(float *)&entity_model_hash_12 = amount_2;
                    entity_physics_record = find_entity_physics_record(entity, value_3);
                    if (entity_physics_record) {
                        if (AS_FLOAT(AS_UINT32(*(float *)&entity_model_hash_12 - AT(float, entity_physics_record, 48)) &
                                     vector_20.m128_i32[0]) >= 0.00019999999) {
                            AT(uint32, entity_physics_record, 52) = entity_model_hash_12;
                            AT(uint8, entity_physics_record, 16) |= 1u;
                        } else {
                            AT(uint8, entity_physics_record, 16) &= ~1u;
                        }
                        game_5E8E190(entity_physics_record);
                    }
                }
            }
            entity_weapon_object = get_entity_weapon_object(entity_4);
            if (online_player_bodies) {
                value_4 = 0;
                player_outfit_slot = find_player_outfit_slot(value_2, 0);
                if (player_outfit_slot)
                    value_4 = *((uint32 *)player_outfit_slot + 2);
            } else {
                value_4 = 0;
            }
            if (value_248) {
                player_receive_slot[1] = 0;
            } else if (entity_weapon_object == *((uint64 *)player_receive_slot + 2) && value_4 == *((uint32 *)player_receive_slot + 2)) {
                goto LABEL_34;
            }
            value_5 = player_receive_slot[1];
            for (i = 0; value_5 != i; ++i)
                player_receive_slot[8 * i + 1002] = 0;
            value_6 = value_248 == 0;
            *((uint64 *)player_receive_slot + 2) = entity_weapon_object;
            *((uint32 *)player_receive_slot + 2) = value_4;
            *((uint32 *)player_receive_slot + 1) = menu_frame_counter + 3 * value_6;
        LABEL_34:
            if (!entity_weapon_object || menu_frame_counter - *((uint32 *)player_receive_slot + 1) < 0)
                goto LABEL_79;
            *((uint32 *)player_receive_slot + 1) = menu_frame_counter + 15;
            vector_3.m128_i32[0] = 0x7FFFFFFF;
            vector_3.m128_i32[1] = 0x7FFFFFFF;
            vector_3.m128_i32[2] = 0x7FFFFFFF;
            vector_3.m128_i32[3] = 0x7FFFFFFF;
            valid_small_index = get_valid_small_index(entity_weapon_object);
            value_7 = 0;
            LOW32(entity_pool_handle_3) = 0;
            entity_weapon_object_8 = entity_weapon_object;
            LOW32(pointer_23) = valid_small_index;
            vector_20 = vector_3;
            while (1) {
                if ((uint32)value_7 == valid_small_index) {
                    value_1 = value_251;
                    if ((uint32)entity_pool_handle_3)
                        write_log_line("rv look: #%d %d of %d controls set, size x10000 %d", value_2, entity_pool_handle_3,
                                       player_receive_slot[34], (int)(float)(*((float *)player_receive_slot + 6) * 10000.0));
                    goto LABEL_79;
                }
                entity_weapon_object_2 = entity_weapon_object;
                typed_variable_slot = (uint32 *)find_typed_variable_slot(entity_weapon_object, value_7, &wide_13);
                if (typed_variable_slot) {
                    if (AS_FLOAT(*typed_variable_slot & vector_20.m128_i32[0]) < 2.0)
                        break;
                }
            LABEL_76:
                value_7 = (uint32)(value_7 + 1);
            }
            value_8 = wide_13;
            value_9 = 0;
            while (player_receive_slot[34] != value_9) {
                value_10 = value_9 + 1;
                value_6 = *(uint16 *)&player_receive_slot[4 * value_9++ + 36] == (uint16)wide_13;
                if (value_6) {
                    value_11 = *(int16 *)&player_receive_slot[4 * value_10 + 34];
                    value_12 = value_11 != -32768;
                    goto LABEL_45;
                }
            }
            value_12 = player_receive_slot[32] == 0;
            value_11 = 0;
        LABEL_45:
            value_13 = player_receive_slot[1];
            value_14 = 0;
            *(uint64 *)&entity_model_hash_12 = value_7;
            LOW8(player_state_slot_10) = value_12;
            while (1) {
                if (value_13 == value_14) {
                    value_15 = value_11;
                    LOW32(value_14) = value_13;
                    goto LABEL_51;
                }
                if (*(uint16 *)&player_receive_slot[8 * value_14 + 996] == (uint16)wide_13)
                    break;
                ++value_14;
            }
            value_15 = value_11;
        LABEL_51:
            quantize_float_14_bits_2 = quantize_float_14_bits(AS(vec_f4, entity_weapon_object_2));
            value_16 = player_state_slot_10;
            quantize_float_14_bits_3 = value_15;
            if ((uint32)value_14 == (uint32)value_13 && (value_15 == quantize_float_14_bits_2) | (uint8)player_state_slot_10 ^ 1) {
                value_2 = value_250;
                entity_weapon_object = entity_weapon_object_8;
                valid_small_index = (int)pointer_23;
                LOW32(value_7) = entity_model_hash_12;
                goto LABEL_76;
            }
            if ((uint32)value_14 == (uint32)value_13) {
                LOW32(value_7) = entity_model_hash_12;
                if ((uint32)value_13 == 160) {
                    value_2 = value_250;
                    entity_weapon_object = entity_weapon_object_8;
                    valid_small_index = (int)pointer_23;
                    goto LABEL_76;
                }
                player_receive_slot[1] = value_13 + 1;
                *(uint16 *)&player_receive_slot[8 * value_13 + 996] = value_8;
                *(uint32 *)&player_receive_slot[8 * value_13 + 998] = 0;
                *(uint16 *)&player_receive_slot[8 * value_13 + 1002] = 0;
            }
            value_17 = (uint32)value_14;
            value_18 = player_receive_slot[8 * (uint32)value_14 + 1003];
            if (value_18 && quantize_float_14_bits_2 != *(int16 *)&player_receive_slot[8 * (uint32)value_14 + 1000]) {
                *(uint16 *)&player_receive_slot[8 * (uint32)value_14 + 998] = quantize_float_14_bits_2;
                ++player_receive_slot[8 * (uint32)value_14 + 1002];
            }
            entity_weapon_object = entity_weapon_object_8;
            valid_small_index = (int)pointer_23;
            LOW32(value_7) = entity_model_hash_12;
            if (value_16 && player_receive_slot[8 * value_17 + 1002] < 4u) {
                if (quantize_float_14_bits_3 == quantize_float_14_bits_2 || value_18) {
                    if (!value_18) {
                    LABEL_75:
                        value_2 = value_250;
                        goto LABEL_76;
                    }
                } else {
                    *(uint16 *)&player_receive_slot[8 * value_17 + 998] = quantize_float_14_bits_2;
                    player_receive_slot[8 * value_17 + 1003] = 1;
                }
                *(uint16 *)&player_receive_slot[8 * value_17 + 1000] = quantize_float_14_bits_3;
            } else {
                if (value_18) {
                    quantize_float_14_bits_3 = quantize_float_14_bits_2;
                    if (quantize_float_14_bits_2 == *(int16 *)&player_receive_slot[8 * value_17 + 1000])
                        quantize_float_14_bits_3 = *(int16 *)&player_receive_slot[8 * value_17 + 998];
                } else {
                    quantize_float_14_bits_3 = quantize_float_14_bits_2;
                }
                player_receive_slot[8 * value_17 + 1003] = 0;
            }
            if (quantize_float_14_bits_3 != quantize_float_14_bits_2) {
                game_DCDC90(entity_weapon_object, value_8, (float)quantize_float_14_bits_3 * 0.000061035156);
                LOW32(entity_pool_handle_3) = entity_pool_handle_3 + 1;
            }
            goto LABEL_75;
        }
    }
LABEL_79:
    online_current_step_name = "body: blood";
    value_236 = 64;
    if (!online_message_queue)
        goto LABEL_254;
    *(uint64 *)&player_state_slot_10 = find_player_state_slot(value_2, 0);
    if (!(uint64)player_state_slot_10 || !AT(uint32, player_state_slot_10, 4) || !online_clock_tick)
        goto LABEL_254;
    player_state_slot = (uint8 *)player_state_slot_10;
    if (value_248) {
        AT(uint32, player_state_slot_10, 8) = 0;
        AT(uint16, player_state_slot, 1) = 1;
    }
    get_monotonic_time_us();
    game_401050(GAME_EAB6F10);
    entity_2 = entity_4;
    vehicle_type_data = get_vehicle_type_data(entity_4);
    LOW8(value_19) = is_sequence_newer(vehicle_type_data, (uint32 *)player_state_slot + 4);
    if (value_19 || player_state_slot[1] ||
        (vehicle_type_data_2 = get_vehicle_type_data(entity_2),
         (uint32)hash_clothing_list(vehicle_type_data_2) != *((uint32 *)player_state_slot + 162)) ||
        (((uint8)menu_frame_counter + 3 * (uint8)value_2) & 7) == 0) {
        value_247 = AT(uint32, value_1, 8);
        current_online_message_queue_6 = online_message_queue;
        *(uint64 *)&entity_model_hash_12 = online_message_queue + 6244;
        session_time_ticks = get_session_time_ticks();
        value_20 = *player_state_slot;
        LOW32(value_242) = session_time_ticks;
        player_hit_time = get_player_hit_time(value_20);
        memset(&vector_18, 0, sizeof(vector_18));
        memset(&vector_17, 0, sizeof(vector_17));
        memset(&vector_16, 0, sizeof(vector_16));
        memset(&vector_15, 0, sizeof(vector_15));
        vehicle_type_data_3 = get_vehicle_type_data(entity_2);
        hash_clothing_list_2 = hash_clothing_list(vehicle_type_data_3);
        value_21 = *((uint32 *)player_state_slot + 162);
        hash_clothing_list_3 = hash_clothing_list_2;
        if (!(uint32)decode_vehicle_state_packet(entity_model_hash_12, (int64)(player_state_slot + 32), *((uint32 *)player_state_slot + 1)))
            goto LABEL_234;
        *((uint32 *)player_state_slot + 162) = hash_clothing_list_3;
        hash_clothing_list_6 = hash_clothing_list_3;
        if (hash_clothing_list_3 != value_21) {
            AT(uint128, player_state_slot, 616) = 0u;
            AT(uint128, player_state_slot, 632) = 0u;
            AT(uint128, player_state_slot, 584) = 0u;
            AT(uint128, player_state_slot, 600) = 0u;
            AT(uint128, player_state_slot, 552) = 0u;
            AT(uint128, player_state_slot, 568) = 0u;
            AT(uint128, player_state_slot, 520) = 0u;
            AT(uint128, player_state_slot, 536) = 0u;
        }
        current_online_message_queue = current_online_message_queue_6;
        wide_2 = AT(uint128, current_online_message_queue_6, 6260);
        wide_1 = AT(uint128, current_online_message_queue_6, 6244);
        wide_3 = AT(uint128, current_online_message_queue_6, 6274);
        AT(uint128, player_state_slot, 2202) = AT(uint128, current_online_message_queue_6, 6258);
        AT(uint128, player_state_slot, 2218) = wide_3;
        AT(uint128, player_state_slot, 2188) = wide_1;
        AT(uint128, player_state_slot, 2204) = wide_2;
        *((uint32 *)player_state_slot + 3) = AT(uint32, current_online_message_queue, 6292);
        if (wound_healing_mode == 1) {
            AT(uint32, current_online_message_queue, 6300) = 0;
            *(uint64 *)&entity_model_hash_12 = 0;
        } else {
            *(uint64 *)&entity_model_hash_12 =
                AT(uint32, current_online_message_queue, 6300) & (uint32) ~(AT(int, current_online_message_queue, 6300) >> 31);
        }
        value_22 = 0;
        value_246 = value_21;
        pointer_23 = (uint32 *)(current_online_message_queue + 6304);
        value_23 = current_online_message_queue + 6304;
        LOW32(value_240) = 1315859240;
        while (value_22 != (uint64)entity_model_hash_12) {
            value_24 = value_23 + 40 * value_22;
            decode_time_offset_value_2 = decode_time_offset_value(value_24, value_242);
            buffer_1[0].m256_f32[0] = *(float *)value_24;
            if (LOW32(buffer_1[0].m256_f32[0]))
                LOW32(amount_5) = AT(uint8, value_24, 24);
            else
                LOW32(amount_5) = AT(uint16, value_24, 18);
            buffer_1[0].m256_f32[1] = amount_5;
            *(uint64 *)&buffer_1[0].m256_f32[2] = AT(uint64, value_24, 4);
            value_25 = 0;
            LOW32(buffer_1[0].m256_f32[4]) =
                AT(uint16, value_24, 12) & 0x3FF | ((AT(uint16, value_24, 14) & 0x3FF) << 10) | ((AT(uint16, value_24, 16) & 0x3FF) << 20);
            value_26 = -2128831035;
            while (value_25 != 5) {
                value_27 = LOW32(buffer_1[0].m256_f32[value_25++]) ^ value_26;
                value_26 = (16777619 * value_27) ^ ((uint32)(16777619 * value_27) >> 15);
            }
            *((uint32 *)&wide_13 + value_22) = value_26 | 1;
            if (!AT(uint8, value_24, 30))
                LOW32(value_240) = minf(decode_time_offset_value_2, *(float *)&value_240);
            ++value_22;
        }
        LOW32(wide_4) = 0x7FFFFFFF;
        DWORD1(wide_4) = 0x7FFFFFFF;
        DWORD2(wide_4) = 0x7FFFFFFF;
        HIGH32(wide_4) = 0x7FFFFFFF;
        value_1 = value_251;
        value_28 = 0;
        LOW32(remote_prop_record_9) = 0;
        LOW32(value_239) = 0;
        value_29 = player_state_slot_10 + 652;
        value_243 = player_state_slot_10 + 652;
        LOW32(value_245) = player_hit_time - value_247 + 299;
        wide_14 = wide_4;
    LABEL_108:
        vehicle_part_definition = get_vehicle_part_definition(vehicle_type_data_3, value_28);
        if (!vehicle_part_definition) {
            AT(uint32, player_state_slot_10, 8) = value_239;
            if ((*(uint64 *)GAME_D18FAA6) == 512 && (game_blocking_state_flags & 8) == 0) {
                pointer_6 = pointer_23;
                for (j = 0; j < AT(int, current_online_message_queue_6, 6300); ++j) {
                    if (!*((uint8 *)vector_15.m256_f32 + j) &&
                        (*(uint8 *)(player_state_slot_10 + j + 520) < 4u || (menu_frame_counter & 0x1F8) == 0) &&
                        (uint32)expand_vehicle_state_record(pointer_6, &vector_19)) {
                        pointer_7 = entity_4;
                        ++*(uint8 *)(player_state_slot_10 + j + 520);
                        ++AT(uint32, online_message_queue, 5648);
                        game_8556CB0(pointer_7, &vector_19, (*pointer_6 == 0) + *pointer_6, 0.0);
                    }
                    pointer_6 += 10;
                }
            }
            value_76 = (int)remote_prop_record_9;
            player_state_slot = (uint8 *)player_state_slot_10;
            if ((uint32)remote_prop_record_9) {
                current_online_message_queue_3 = current_online_message_queue_6;
                pointer_8 = pointer_23;
                pointer_9 = (uint128 *)(current_online_message_queue_6 + 6244);
                AT(uint128, current_online_message_queue_6, 6268) = 0u;
                *(uint128 *)((char *)pointer_9 + 40) = 0u;
                *pointer_9 = 0u;
                pointer_9[1] = 0u;
                copy_memory(pointer_8, buffer_1, 0x140u);
                AT(uint32, current_online_message_queue_3, 6300) = value_76;
                LOW32(current_online_message_queue_3) = value_242;
                *((uint32 *)player_state_slot + 5) = value_247;
                text = online_message_queue + 5755;
                value_77 = *player_state_slot;
                encode_animation_state_2 =
                    encode_animation_state(pointer_9, (uint8 *)(online_message_queue + 5755), current_online_message_queue_3);
                if (!(uint32)send_data_if_connected(0x82u, value_77, text, encode_animation_state_2))
                    value_76 = 0;
                AT(uint32, online_message_queue, 5656) += value_76;
            }
        LABEL_234:
            player_state_slot[1] = 0;
            game_401000(GAME_EAB6F10);
            get_monotonic_time_us();
            goto LABEL_235;
        }
        vehicle_part_definition_2 = vehicle_part_definition;
        if (!get_wheel_definition(AT(uint32, vehicle_part_definition, 624)))
            goto LABEL_175;
        LOW32(pointer_22) = value_28;
        value_30 = AT(uint32, vehicle_part_definition_2, 96);
        *(uint64 *)&amount_6 = (*(uint64 *)GAME_EBC53A4);
        current_online_message_queue_2 = current_online_message_queue_6;
        *(uint64 *)&entity_model_hash_12 = vehicle_part_definition_2;
        *(float *)&amount_6 = (*(uint64 *)GAME_EBC53A4) - AT(float, vehicle_part_definition_2, 656);
        value_31 = AT(uint32, player_state_slot_10, 8);
        value_32 = (uint32)value_239;
        value_33 = AT(uint32, player_state_slot_10, 8);
        if ((uint32)value_239 > (uint32)value_31)
            value_33 = value_239;
        value_244 = 12LL * (uint32)value_239;
        pointer_1 = (uint32 *)(value_29 + value_244);
        while (value_32 < value_31) {
            if (*pointer_1 == value_30) {
                value_33 = value_32;
                break;
            }
            ++value_32;
            pointer_1 += 3;
        }
        if (value_33 == (uint32)value_31) {
            value_34 = 127;
            if ((uint32)value_31 <= 0x7F) {
                AT(uint32, player_state_slot_10, 8) = value_31 + 1;
                value_34 = value_31;
            }
            value_35 = 12 * value_34;
            AT(uint32, value_29, value_35) = value_30;
            *(uint32 *)(value_29 + value_35 + 4) = 0;
            *(uint8 *)(value_29 + value_35 + 8) = 0;
            vector_20.m128_u64[0] = value_29 + 12 * value_34;
        } else {
            value_36 = value_29 + 12LL * value_33;
            value_37 = AT(uint32, value_36, 4);
            if ((value_37 & 1) != 0) {
                value_51 = AT(uint32, current_online_message_queue_6, 6300);
                value_50 = (int)pointer_22;
                while (1) {
                    if ((int)value_51 <= 0) {
                        value_41 = value_51 - 1;
                        LOW32(entity_weapon_object_8) = 0;
                        goto LABEL_168;
                    }
                    if (!*((uint8 *)&buffer_1[9].m256_f32[7] + value_51 + 3) && LOW32(vector_18.m256_f32[value_51 + 7]) == value_37)
                        break;
                    --value_51;
                }
                value_41 = value_51 - 1;
                value_53 = 0;
                LOW32(entity_weapon_object_8) = 0;
                goto LABEL_173;
            }
            vector_20.m128_u64[0] = value_29 + 12LL * value_33;
        }
        LOW32(entity_pool_handle_3) = LOW32(amount_6);
        *(float *)&amount_6 = *(float *)&amount_6 * 1000.0;
        LOW32(entity_weapon_object_8) = LOW32(amount_6);
        if ((uint32)capture_vehicle_part_state(entity_4, entity_model_hash_12, &vector_19, amount_6)) {
            value_38 = (int)*(float *)&entity_weapon_object_8;
            value_39 = AT(uint32, current_online_message_queue_2, 6300);
            LOW32(amount_6) = entity_pool_handle_3;
            LOW32(entity_weapon_object_8) = LOW_INT16(vector_19.m256_f32[3]);
            value_40 = value_39 & (value_39 >> 31);
            value_41 = value_40 - 1;
            LOW32(decode_time_offset_value_4) = HIGH_INT16(vector_19.m256_f32[3]);
            LOW32(remote_prop_record_10) = value_38;
            amount_7 = vector_19.m256_f32[1];
            LOW32(pointer_21) = LOW_INT16(vector_19.m256_f32[4]);
            while (1) {
                value_42 = value_39;
                if (value_39 <= 0)
                    break;
                --value_39;
                value_43 = (uint32)(value_42 - 1);
                if (!*((uint8 *)vector_15.m256_f32 + value_43)) {
                    pointer_2 = &pointer_23[10 * value_43];
                    if (*pointer_2 == LOW32(vector_19.m256_f32[0])) {
                        if (LOW32(vector_19.m256_f32[0])) {
                            if (*((uint8 *)pointer_2 + 24) == LOW8(vector_19.m256_f32[6]))
                                goto LABEL_142;
                        } else if (*((uint16 *)pointer_2 + 9) == HIGH16(vector_19.m256_f32[4]) && pointer_2[1] == LOW32(amount_7)) {
                            amount_8 = amount_7;
                            value_44 = *((int16 *)pointer_2 + 6);
                            value_65 = (int)entity_weapon_object_8 < value_44;
                            value_45 = entity_weapon_object_8 - value_44;
                            amount_7 = amount_8;
                            if (value_65)
                                value_45 = *((int16 *)pointer_2 + 6) - (uint32)entity_weapon_object_8;
                            if (value_45 <= 2) {
                                value_46 = *((int16 *)pointer_2 + 7);
                                value_65 = (int)decode_time_offset_value_4 < value_46;
                                value_47 = decode_time_offset_value_4 - value_46;
                                amount_7 = amount_8;
                                if (value_65)
                                    value_47 = *((int16 *)pointer_2 + 7) - (uint32)decode_time_offset_value_4;
                                if (value_47 <= 2) {
                                    value_48 = *((int16 *)pointer_2 + 8);
                                    value_65 = (int)pointer_21 < value_48;
                                    value_49 = (uint32)pointer_21 - value_48;
                                    amount_7 = amount_8;
                                    if (value_65)
                                        value_49 = *((int16 *)pointer_2 + 8) - (uint32)pointer_21;
                                    if (value_49 < 3) {
                                    LABEL_142:
                                        value_37 = *((uint32 *)&wide_13 + value_43);
                                        value_36 = vector_20.m128_u64[0];
                                        value_41 = value_42 - 1;
                                        value_40 = value_42;
                                        *(uint32 *)(vector_20.m128_u64[0] + 4) = value_37;
                                        LOW32(entity_weapon_object_8) = 1;
                                    LABEL_155:
                                        value_29 = value_243;
                                        goto LABEL_156;
                                    }
                                }
                            }
                        }
                    }
                }
            }
            value_36 = vector_20.m128_u64[0];
            LOW32(entity_weapon_object_8) = 0;
            value_37 = *(uint32 *)(vector_20.m128_u64[0] + 4);
            if (value_37)
                goto LABEL_155;
            value_29 = value_243;
            if (!LOW32(vector_19.m256_f32[0]) && player_hit_time && (uint32)(value_245 + (uint32)remote_prop_record_10) <= 0x382) {
                *(uint32 *)(vector_20.m128_u64[0] + 4) = 4;
                LOW32(entity_weapon_object_8) = 0;
                goto LABEL_157;
            }
        LABEL_156:
            if (value_37 != 4)
                goto LABEL_165;
        LABEL_157:
            if ((uint32)(value_247 - AT(uint32, player_state_slot_10, 20)) < 0xFA || (int)remote_prop_record_9 > 7) {
                value_37 = 4;
            } else {
                if ((uint32)capture_move_layer_state(entity_model_hash_12, &vector_19, value_242)) {
                    wide_6 = *(uint128 *)&vector_19.m256_f32[4];
                    wide_5 = *(uint128 *)vector_19.m256_f32;
                    value_36 = vector_20.m128_u64[0];
                    value_52 = 10LL * (int)remote_prop_record_9;
                    LOW32(remote_prop_record_9) = (uint32)remote_prop_record_9 + 1;
                    *(uint64 *)&buffer_1[1].m256_f32[value_52] = value_234;
                    *(uint128 *)&buffer_1[0].m256_f32[value_52] = wide_5;
                    *(uint128 *)&buffer_1[0].m256_f32[value_52 + 4] = wide_6;
                    AT(uint32, value_36, 4) = 2;
                    value_37 = 2;
                } else {
                    value_37 = 4;
                    value_36 = vector_20.m128_u64[0];
                }
                LOW32(amount_6) = entity_pool_handle_3;
            }
        LABEL_165:
            if (value_40 > 0) {
                value_53 = 0;
            LABEL_173:
                value_55 = value_244;
                vector_19.m256_f32[2] = AT(float, value_36, 8);
                *(uint64 *)vector_19.m256_f32 = *(uint64 *)value_36;
                AT(uint32, value_36, 8) = *(uint32 *)(value_29 + value_244 + 8);
                *(uint64 *)value_36 = AT(uint64, value_29, value_55);
                *(float *)(value_29 + value_55 + 8) = vector_19.m256_f32[2];
                AT(uint64, value_29, value_55) = *(uint64 *)vector_19.m256_f32;
                if (value_53)
                    goto LABEL_174;
                value_56 = (int64)pointer_23;
                value_57 = value_243 + value_55;
                value_58 = (uint32)value_242;
                *((uint8 *)vector_15.m256_f32 + value_41) = 1;
                pointer_3 = (uint8 *)(value_56 + 40LL * value_41);
                value_244 = value_57;
                decode_time_offset_value_3 = decode_time_offset_value(pointer_3, value_58);
                entity_model_hash = entity_model_hash_12;
                value_59 = (uint64)(pointer_3 + 32);
                value_60 = 144;
                value_61 = 0;
                *(float *)&decode_time_offset_value_4 = decode_time_offset_value_3;
                pointer_21 = pointer_3;
                while (1) {
                    if (value_61 == 15) {
                        value_6 = (uint32)entity_weapon_object_8 == 0;
                        value_67 = value_244;
                        amount_13 = AT(float, entity_model_hash, 656);
                        hash_clothing_list_4 = hash_clothing_list_6;
                        amount_14 = (float)((*(uint64 *)GAME_EBC53A4) - *(float *)&decode_time_offset_value_4) - amount_13;
                        AT(float, entity_model_hash, 116) = (float)(uint8)pointer_3[31] / 127.0;
                        value_68 = value_246;
                        if (!value_6 || (amount_15 = 0.0, !pointer_3[30]) && AS_FLOAT(LOW32(amount_14) & wide_14) > 0.75)
                            amount_15 = amount_14;
                        entity_model_hash_2 = entity_model_hash_12;
                        AT(uint8, entity_model_hash_12, 128) |= 0x80u;
                        AT(float, entity_model_hash_2, 656) = amount_13 + amount_15;
                        if (hash_clothing_list_4 == value_68) {
                            value_69 = pointer_3[38];
                            if (AT(uint8, value_67, 8) != value_69)
                                goto LABEL_207;
                        } else {
                            value_69 = pointer_3[38];
                        LABEL_207:
                            value_70 = value_69;
                            value_71 = 0;
                            AT(uint8, value_67, 8) = value_69;
                            while (value_71 != 2) {
                                value_72 = AT(uint32, vehicle_type_data_3, 5120);
                                if ((uint32)value_72 >= 0x40)
                                    value_72 = 64;
                                value_73 = 0;
                                value_74 = 40 * value_72;
                                while (value_74 != value_73) {
                                    value_75 = 0;
                                    if (!value_71) {
                                        value_75 = 0;
                                        if ((value_70 & (uint32)map_state_to_code(vehicle_type_data_3 + value_73)) != 0)
                                            value_75 = 1315859240;
                                    }
                                    *(uint32 *)(vehicle_type_data_3 + value_73 + 28) = value_75;
                                    value_73 += 40;
                                }
                                if (!value_71) {
                                    entity_model_hash_3 = entity_model_hash_12;
                                    game_2BDC5B0(vehicle_type_data_3, entity_model_hash_12, entity_model_hash_2);
                                    game_2BD63C0(vehicle_type_data_3, entity_model_hash_3, 1);
                                }
                                ++value_71;
                            }
                        }
                    LABEL_174:
                        LOW32(value_239) = value_239 + 1;
                        value_1 = value_251;
                        value_29 = value_243;
                        value_28 = (uint32)pointer_22;
                    LABEL_175:
                        ++value_28;
                        goto LABEL_108;
                    }
                    if (*(uint8 *)(entity_model_hash + value_60 + 125)) {
                        pointer_4 = *(float **)(entity_model_hash + value_60 + 136);
                        vector_20.m128_u64[0] = value_59;
                        is_valid = is_valid_pointer(pointer_4);
                        entity_model_hash = entity_model_hash_12;
                        value_6 = is_valid == 0;
                        value_59 = vector_20.m128_u64[0];
                        if (!value_6)
                            break;
                    }
                LABEL_198:
                    value_60 += 144;
                    ++value_59;
                    value_61 += 5;
                }
                *(uint64 *)&amount_10 = 1065353216;
                if (*(float *)(entity_model_hash_12 + value_60 + 60) >= 0.0) {
                    HIGH32(amount_10) = 0;
                    *(float *)&amount_10 = 1.0 - (float)(1.0 / *(float *)(entity_model_hash_12 + value_60 + 80));
                }
                value_62 = *(uint8 *)vector_20.m128_u64[0];
                LOW32(remote_prop_record_10) = AT(uint32, entity_model_hash_12, value_60);
                LOW32(entity_pool_handle_3) = AS(
                    _DWORD, step_toward_value((uint32)entity_weapon_object_8, AS(vec_f4, amount_10), AS(vec_f4, (float)value_62 / 15.0)));
                vector_4 = AS(Vec128, 0u);
                if (*(float *)(entity_model_hash_12 + value_60 + 48) >= 0.0) {
                    vector_4 = (Vec128)0x3F800000u;
                    vector_4.m128_f32[0] = 1.0 / *(float *)(entity_model_hash_12 + value_60 + 68);
                }
                entity_weapon_object_3 = entity_weapon_object_8;
                vector_4.m128_f32[0] = AS(float, step_toward_value((uint32)entity_weapon_object_8, AS(vec_f4, *(double *)vector_4.m128_u64),
                                                                   AS(vec_f4, (float)*(uint8 *)(vector_20.m128_u64[0] + 3) / 7.0)));
                entity_model_hash = entity_model_hash_12;
                vector_5 = vector_4;
                *(uint8 *)(entity_model_hash_12 + value_60 + 128) = 0;
                *(uint8 *)(entity_model_hash + value_60 + 126) = 0;
                *(uint32 *)(entity_model_hash + value_60 + 96) = -1082130432;
                if (entity_weapon_object_3) {
                    pointer_3 = pointer_21;
                    value_63 = *((uint16 *)pointer_21 + 11);
                    if (*((uint16 *)pointer_21 + 11)) {
                        *(float *)(entity_model_hash_12 + value_60 + 92) =
                            pointer_4[28] +
                            (float)((float)((float)(pointer_4[29] - pointer_4[28]) * (float)((value_63 >> value_61) & 7)) / 7.0);
                        entity_model_hash = entity_model_hash_12;
                        *(float *)(entity_model_hash_12 + value_60 + 112) =
                            pointer_4[30] +
                            (float)((float)((float)(pointer_4[31] - pointer_4[30]) * (float)((value_63 >> (value_61 + 3)) & 3)) / 3.0);
                    }
                } else {
                    pointer_3 = pointer_21;
                    pointer_5 = online_look_data_243128;
                    value_64 = pointer_21[30];
                    entity_model_hash = entity_model_hash_12;
                    if (AS_FLOAT(AS_UINT32(*(float *)&remote_prop_record_10 - *(float *)&decode_time_offset_value_4) & wide_14) <=
                        online_look_data_243128[value_64 == 0]) {
                    LABEL_189:
                        *(uint8 *)(entity_model_hash + value_60 + 124) = value_64;
                        if (vector_5.m128_f32[0] > 0.001) {
                            vector_6 = (Vec128)0x3F800000u;
                            amount_11 = 1.0 / vector_5.m128_f32[0];
                        } else {
                            amount_11 = 1000000.0;
                            vector_6 = (Vec128)0x3F800000u;
                        }
                        vector_7 = (Vec128)(uint32)entity_pool_handle_3;
                        value_59 = vector_20.m128_u64[0];
                        value_65 = *(float *)&entity_pool_handle_3 >= 0.99900001;
                        value_66 = vector_6.m128_i32[0];
                        if (*(float *)&entity_pool_handle_3 >= 0.99900001)
                            value_66 = v_blendvps((Vec128)0xBF800000, vector_6, v_cmpltss((Vec128)0x3A83126Fu, vector_5)).m128_u32[0];
                        *(uint32 *)(entity_model_hash + value_60 + 48) = value_66;
                        *(uint32 *)(entity_model_hash + value_60 + 4) = 1065353216;
                        *(float *)(entity_model_hash + value_60 + 68) = amount_11;
                        *(uint32 *)(entity_model_hash + value_60 + 60) =
                            v_blendvps((Vec128)0xBF800000, vector_6, v_cmpltss(vector_7, (Vec128)0x3F7FBE77u)).m128_u32[0];
                        if (value_65)
                            amount_12 = -1.0;
                        else
                            amount_12 = vector_6.m128_f32[0] / (float)(vector_6.m128_f32[0] - vector_7.m128_f32[0]);
                        *(float *)(entity_model_hash + value_60 + 80) = amount_12;
                        goto LABEL_198;
                    }
                }
                LOW32(remote_prop_record_10) = vector_4.m128_i32[0];
                game_2BD4550(entity_model_hash + value_60, value_58, pointer_5);
                vector_5 = (Vec128)(uint32)remote_prop_record_10;
                entity_model_hash = entity_model_hash_12;
                value_64 = pointer_3[30];
                goto LABEL_189;
            }
            value_50 = (int)pointer_22;
        } else {
            value_36 = vector_20.m128_u64[0];
            LOW32(entity_weapon_object_8) = 0;
            value_37 = *(uint32 *)(vector_20.m128_u64[0] + 4);
            LOW32(amount_6) = entity_pool_handle_3;
            value_50 = (int)pointer_22;
            value_41 = -1;
        }
    LABEL_168:
        if ((value_37 & 1) != 0 || *(float *)&amount_6 > 2.0 ||
            (amount_9 = *(float *)&amount_6 + 0.1, value_53 = 1, !value_37) && amount_9 > *(float *)&value_240) {
            game_302FFA0(vehicle_type_data_3, entity_model_hash_12);
            player_state_slot_2 = player_state_slot_10;
            value_1 = value_251;
            value_28 = value_50 - 1;
            ++AT(uint32, online_message_queue, 5652);
            value_54 = (uint32)(AT(uint32, player_state_slot_2, 8) - 1);
            AT(uint32, player_state_slot_2, 8) = value_54;
            value_54 *= 12;
            AT(uint32, value_36, 8) = *(uint32 *)(value_29 + value_54 + 8);
            *(uint64 *)value_36 = AT(uint64, value_29, value_54);
            goto LABEL_175;
        }
        goto LABEL_173;
    }
    game_401000(GAME_EAB6F10);
LABEL_235:
    pointer_10 = entity_4;
    value_78 = AT(uint32, value_1, 16);
    value_79 = game_18563B0(*((uint32 *)entity_4 + 39));
    value_80 = game_9875E0(*((uint32 *)pointer_10 + 39));
    if ((uint32)value_78 < 0xFA)
        amount_16 = (float)value_78 / 250.0;
    else
        amount_16 = 1.0;
    LOW32(wide_7) = 0x7FFFFFFF;
    DWORD1(wide_7) = 0x7FFFFFFF;
    DWORD2(wide_7) = 0x7FFFFFFF;
    HIGH32(wide_7) = 0x7FFFFFFF;
    value_81 = 0;
    text_1 = (char *)&data_2727e4;
    vector_20.m128_f32[0] = amount_16;
    LOW32(entity_weapon_object_8) = 0;
    value_82 = AT(uint8, player_state_slot_10, 2);
    entity_model_hash_12 = wide_7;
    while (value_81 != 23) {
        data_offset = (float *)get_data_offset_by_kind(value_79, value_80, value_81);
        value_83 = *(uint16 *)(player_state_slot_10 + 2 * value_81 + 2188);
        vector_8 = vector_1;
        vector_8.m128_f32[0] = (float)value_83 / (float)(uint8) * (text_1 - 1);
        vector_9 = vector_8;
        vector_9.m128_f32[0] = vector_8.m128_f32[0] + (float)*text_1;
        amount_17 = *(float *)(player_state_slot_10 + 4 * value_81 + 2236);
        vector_10 = vector_9;
        vector_10.m128_f32[0] = vector_9.m128_f32[0] - amount_17;
        vector_11 = v_cmpltss((Vec128)(*(uint128 *)&vector_10 & entity_model_hash_12), (Vec128)0x3B03126Fu);
        if (value_82) {
            vector_10.m128_f32[0] = (float)(vector_10.m128_f32[0] * vector_20.m128_f32[0]) + amount_17;
            vector_9.m128_i32[0] = v_blendvps(vector_10, vector_9, vector_11).m128_u32[0];
        }
        *(uint32 *)(player_state_slot_10 + 4 * value_81 + 2236) = vector_9.m128_i32[0];
        if (value_81 >= 0xA) {
            value_84 = 6717438;
            if (_bittest64(&value_84, value_81))
                LOW32(entity_weapon_object_8) = ((uint16)value_83 != 0) | (uint32)entity_weapon_object_8;
        }
        if (data_offset && AS_FLOAT(AS_UINT32(*data_offset - vector_9.m128_f32[0]) & entity_model_hash_12) >= 0.0040000002) {
            if (value_81 == 9) {
                AT(uint32, value_80, 2420) = vector_9.m128_i32[0];
                AT(uint32, value_80, 2424) = 0;
            } else {
                *data_offset = vector_9.m128_f32[0];
            }
        }
        ++value_81;
        text_1 += 6;
    }
    value_1 = value_251;
    AT(uint8, player_state_slot_10, 2) = 1;
    if (value_79) {
        value_6 = (uint32)entity_weapon_object_8 == 0;
        AT(uint8, value_79, 200) = 1;
        AT(uint8, value_79, 656) = 1;
        AT(uint8, value_79, 472) = 1;
        if (!value_6) {
            player_state_slot_3 = player_state_slot_10;
            AT(uint8, value_79, 176) |= 3u;
            AT(uint32, value_79, 668) = AT(uint32, player_state_slot_3, 12);
        }
    }
LABEL_254:
    online_current_step_name = "body: props";
    if (!remote_attachment_table)
        goto LABEL_493;
    remote_prop_record_9 = (int128 *)find_remote_prop_record(value_250, 1);
    if (!remote_prop_record_9)
        goto LABEL_493;
    remote_prop_record = remote_prop_record_9;
    if (value_248 || (entity_drawable_part = (uint8 *)*((uint64 *)remote_prop_record_9 + 1), entity_drawable_part != entity_4)) {
        release_all_remote_props(remote_prop_record_9);
        entity_drawable_part = entity_4;
        pointer_11 = tracked_entity_slot_2;
        *((uint64 *)remote_prop_record + 1) = entity_4;
        *((uint64 *)remote_prop_record + 2) = *(uint64 *)pointer_11;
        *((uint64 *)remote_prop_record + 3) = *((uint64 *)pointer_11 + 1);
        *((uint8 *)remote_prop_record + 1576) = 0;
        *((uint32 *)remote_prop_record + 390) = 0;
        *((uint8 *)remote_prop_record + 1574) = 1;
        *((uint32 *)remote_prop_record + 392) = 0;
        *((uint16 *)remote_prop_record + 786) = 0;
    }
    if (!*((uint8 *)remote_prop_record + 1))
        goto LABEL_493;
    value_6 = *((uint8 *)remote_prop_record + 1574) == 0;
    remote_prop_record_10 = remote_prop_record;
    player_hit_time = value_6 && (menu_frame_counter & 7) != (value_249 & 7);
    remote_prop_record_2 = remote_prop_record_10;
    value_85 = AT(uint32, value_1, 8);
    if (*((uint8 *)remote_prop_record_10 + 1575))
        *((uint32 *)remote_prop_record_10 + 390) = value_85 + 500;
    *((uint16 *)remote_prop_record_2 + 787) = 0;
    *(uint64 *)&player_state_slot_10 = value_85;
    if ((uint8)player_hit_time) {
        value_86 = *((uint32 *)remote_prop_record_2 + 408);
    } else {
        entity_drawable_part_2 = get_entity_drawable_part(entity_drawable_part, 0);
        vector_20.m128_u64[0] = (uint64)(remote_prop_record_9 + 2);
        value_87 = -24;
        value_86 = 0;
        while (entity_drawable_part_2 && value_87) {
            entity_component_checked = get_entity_component_checked(game_417710, entity_drawable_part_2);
            if (AT(uint8, entity_drawable_part_2, 48) == 4 && entity_component_checked != 0 && !get_ped_task_data(entity_drawable_part_2) &&
                !(uint32)is_entity_in_remote_attachments(entity_drawable_part_2)) {
                *(uint64 *)&entity_model_hash_12 = get_entity_model_hash(entity_drawable_part_2);
                clip_hash = get_clip_hash_by_index(*((uint64 *)remote_prop_record_10 + 1), AT(int16, entity_component_checked, 328));
                unused_matching_prop = find_unused_matching_prop(vector_20.m128_i64[0], entity_model_hash_12, clip_hash, value_86);
                value_88 = unused_matching_prop < 0;
                value_89 = 1 << unused_matching_prop;
                if (value_88)
                    value_89 = 0;
                value_86 |= value_89;
            }
            entity_drawable_part_2 = get_entity_drawable_part(entity_drawable_part_2, 1);
            ++value_87;
        }
        *((uint32 *)remote_prop_record_10 + 408) = value_86;
    }
    value_90 = 0;
    text_2 = (char *)remote_prop_record_9 + 1256;
    pointer_22 = (uint8 *)(remote_prop_record_9 + 2);
    *(uint64 *)&entity_model_hash_12 = (char *)remote_prop_record_9 + 1096;
    entity_weapon_object_8 = (int64)remote_prop_record_9 + 1256;
    while (value_90 != 5) {
        value_91 = text_2[52];
        if (!value_91)
            goto LABEL_289;
        unused_matching_prop_2 = find_unused_matching_prop(pointer_22, *((uint64 *)text_2 + 2), *((uint32 *)text_2 + 6), value_86);
        if (unused_matching_prop_2 < 0) {
        LABEL_287:
            release_remote_prop_slot(remote_prop_record_10, value_90);
            goto LABEL_289;
        }
        unused_matching_prop_3 = unused_matching_prop_2;
        if (value_91 == 2) {
            if (!get_entity_from_handle(text_2))
                goto LABEL_287;
            value_86 |= 1 << unused_matching_prop_3;
            if (text_2[52] == 2) {
                pointer_12 = (uint64 *)(entity_model_hash_12 + 32LL * unused_matching_prop_3);
                if ((uint32)memcmp((uint64 *)text_2 + 2, pointer_12, 0x20u))
                    attach_remote_prop(remote_prop_record_10, (int128 *)text_2, pointer_12);
            }
        } else {
            value_86 |= 1 << unused_matching_prop_2;
        }
    LABEL_289:
        ++value_90;
        text_2 += 56;
    }
    remote_prop_record_3 = remote_prop_record_10;
    entity_model_hash_4 = entity_model_hash_12;
    value_92 = 0;
    vector_20.m128_u64[0] = (uint64)remote_prop_record_9 + 1308;
    while (value_92 < *((uint8 *)remote_prop_record_3 + 33)) {
        if (!_bittest(&value_86, value_92)) {
            value_93 = *(uint64 *)(entity_model_hash_4 + 32 * value_92);
            if (value_93) {
                value_94 = entity_model_hash_4 + 32 * value_92;
                if (!(uint32)is_model_large_enough(value_93) ||
                    (value_95 = AT(uint32, value_94, 8)) != 0 && (int)get_prop_bone_index(remote_prop_record_3, value_95) < 0) {
                    *(uint64 *)value_94 = 0;
                    ++*(uint32 *)((char *)0x11B04LL + remote_attachment_table);
                } else {
                    pointer_13 = (uint8 *)vector_20.m128_u64[0];
                    for (k = 0; k != 5; ++k) {
                        if (!*pointer_13)
                            goto LABEL_304;
                        pointer_13 += 56;
                    }
                    LOW32(k) = 5;
                LABEL_304:
                    for (m = 0; m != 144; m += 24) {
                        if (!remote_prop_slots[m + 20]) {
                            if ((uint32)k != 5) {
                                if ((uint32)has_free_script_handle_slots()) {
                                    get_entity_coords_3d(*((uint64 *)remote_prop_record_10 + 1), &wide_13);
                                    *((float *)&wide_13 + 2) = *((float *)&wide_13 + 2) + -3.0;
                                    if ((int)probe_for_ground_or_obstacle(&wide_13, *(uint64 *)value_94, (int64)&remote_prop_slots[m]) >=
                                        0) {
                                        entity_weapon_object_4 = entity_weapon_object_8;
                                        remote_prop_slots[m + 20] = 1;
                                        remote_prop_slots[m + 21] = *(uint8 *)remote_prop_record_10;
                                        player_state_slot_4 = player_state_slot_10;
                                        remote_prop_slots[m + 22] = k;
                                        *(uint32 *)&remote_prop_slots[m + 16] = player_state_slot_4;
                                        value_96 = 56LL * (uint32)k;
                                        *(uint8 *)(entity_weapon_object_4 + value_96 + 52) = 1;
                                        wide_8 = AT(uint128, value_94, 16);
                                        *(uint128 *)(entity_weapon_object_4 + value_96 + 16) = *(uint128 *)value_94;
                                        *(uint128 *)(entity_weapon_object_4 + value_96 + 32) = wide_8;
                                        *(uint32 *)(entity_weapon_object_4 + value_96 + 48) = player_state_slot_4;
                                    }
                                }
                            }
                            break;
                        }
                    }
                    remote_prop_record_3 = remote_prop_record_10;
                    entity_model_hash_4 = entity_model_hash_12;
                }
            }
        }
        ++value_92;
    }
    value_1 = value_251;
    value_245 = AT(uint32, value_251, 8);
    if (!(uint32)is_online_feature_enabled(2))
        goto LABEL_493;
    entity_component_checked_2 = get_entity_component_checked((int64 (*)(uint64))game_798130, *((uint64 *)remote_prop_record_3 + 1));
    remote_prop_record_4 = (uint8 *)remote_prop_record_3;
    if (entity_component_checked_2 &&
        (hash_clothing_list_6 = AT(uint32, entity_component_checked_2, 5484), (hash_clothing_list_6 & 0x10) == 0)) {
    LABEL_318:
        value_247 = 0;
    } else {
        call_native_int(NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY, remote_prop_record_9 + 1, 4, 4, 0, 0);
        entity_component_checked_3 = get_entity_component_checked((int64 (*)(uint64))game_798130, *((uint64 *)remote_prop_record_3 + 1));
        if (entity_component_checked_3) {
            hash_clothing_list_6 = AT(uint32, entity_component_checked_3, 5484);
            goto LABEL_318;
        }
        hash_clothing_list_6 = -1;
        value_247 = -255;
    }
    value_97 = 0;
    value_98 = 0;
    text_3 = (char *)remote_prop_record_9++ + 36;
    *(uint64 *)&wide_14 = text_3;
    LOW32(value_243) = value_245 - 1000;
    while (2) {
        if (value_97 != 6) {
            entity_pool_handle_3 = resolve_entity_pool_handle(*((uint64 *)remote_prop_record_4 + 1), value_97);
            ped_task_data = get_ped_task_data(entity_pool_handle_3);
            value_238 = 0;
            ped_task_data_2 = ped_task_data;
            vector_20.m128_u64[0] = value_97;
            if (ped_task_data) {
                collect_clip_set_hashes(ped_task_data, &value_238, 0, 0);
                pointer_14 = (uint8 *)wide_14;
                value_99 = 0;
                pointer_15 = 0;
                while (*pointer_22 != value_99) {
                    if (*((uint32 *)pointer_14 + 1) == value_238 && (!pointer_15 || value_97 == *pointer_14)) {
                        value_98 |= 1 << value_99;
                        pointer_15 = pointer_14;
                    }
                    ++value_99;
                    pointer_14 += 176;
                }
                if (value_97 <= 1) {
                    value_92 = 0;
                } else {
                    if (pointer_15) {
                        value_100 = *pointer_15 >= 2u;
                        value_101 = value_100;
                    } else {
                        pointer_15 = 0;
                        value_100 = 0;
                        value_101 = 0;
                    }
                LABEL_337:
                    if (!(uint8)value_247) {
                        hash_clothing_list_5 = hash_clothing_list_6;
                        value_103 = online_look_data_272fb4[vector_20.m128_u64[0]];
                        if (value_101 != _bittest(&hash_clothing_list_5, value_103)) {
                            value_92 = (uint64)pointer_15;
                            call_native_int(NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY, remote_prop_record_9, 4, value_103, value_101,
                                            0);
                            pointer_15 = (uint8 *)value_92;
                        }
                    }
                    LOW8(value_92) = 1;
                    if (value_100) {
                        entity_pool_handle = entity_pool_handle_3;
                        if ((AT(uint8, entity_pool_handle_3, 52) & 1) == 0) {
                            value_92 = (uint64)pointer_15;
                            game_401050(GAME_EAB6F10);
                            game_2EF91E0(entity_pool_handle, 4, 1);
                            game_401000(GAME_EAB6F10);
                            pointer_15 = (uint8 *)value_92;
                            LOW8(value_92) = 1;
                        }
                    }
                }
            } else {
                value_102 = value_97;
                value_101 = 1;
                pointer_15 = 0;
                value_100 = 0;
                value_92 = 0;
                if (value_102 > 1)
                    goto LABEL_337;
            }
            value_104 = vector_20.m128_u64[0];
            if (*(uint64 *)&remote_prop_record_4[8 * vector_20.m128_u64[0] + 1584] == entity_pool_handle_3) {
                if ((uint8)player_hit_time | (pointer_15 == 0))
                    goto LABEL_456;
            } else {
                value_105 = value_243;
                *(uint64 *)&remote_prop_record_4[8 * vector_20.m128_u64[0] + 1584] = entity_pool_handle_3;
                remote_prop_record_4[value_104 + 1568] = 0;
                *(uint32 *)&remote_prop_record_4[4 * value_104 + 1536] = value_105;
                if (!pointer_15)
                    goto LABEL_456;
            }
            *(uint64 *)&player_state_slot_10 = pointer_15;
            collect_clip_set_hashes_2 = collect_clip_set_hashes(ped_task_data_2, &value_241, &wide_13, 0x28u);
            player_state_slot_5 = (uint8 *)player_state_slot_10;
            LOW32(pointer_21) = collect_clip_set_hashes_2;
            if (value_241 != AT(uint32, player_state_slot_10, 4) ||
                (uint32)(value_245 - *(uint32 *)&remote_prop_record_4[4 * value_104 + 1536]) < 0x12C ||
                remote_prop_record_4[value_104 + 1568] > 5u)
                goto LABEL_441;
            value_237 = value_92;
            entity_weapon_object_5 = 0;
            pointer_16 = 0;
            LOW32(value_244) = value_98;
            current_online_message_queue_6 = 0;
            pointer_23 = (uint32 *)(player_state_slot_10 + 16);
        LABEL_351:
            value_106 = (uint8)player_state_slot_5[1];
            if (entity_weapon_object_5 >= value_106) {
                value_133 = (uint32)pointer_21;
                value_134 = 0;
                for (n = 0; value_133 != n; ++n) {
                    value_135 = *((uint32 *)&wide_13 + n);
                    if (value_135) {
                        if (!(uint32)is_value_in_list(pointer_23, value_106, value_135) &&
                            !(uint32)is_value_in_list(&vector_19, value_134, value_135)) {
                            value_136 = value_134++;
                            LOW32(vector_19.m256_f32[value_136]) = value_135;
                        }
                        player_state_slot_5 = (uint8 *)player_state_slot_10;
                    }
                    value_104 = vector_20.m128_u64[0];
                }
                current_online_message_queue_5 = current_online_message_queue_6;
                if ((uint32)current_online_message_queue_6 | value_134) {
                    get_entity_script_handle(entity_pool_handle_3, &vector_15);
                    remote_prop_record_4 = (uint8 *)remote_prop_record_10;
                    *((uint32 *)remote_prop_record_10 + vector_20.m128_u64[0] + 384) = value_245;
                    ++remote_prop_record_4[vector_20.m128_u64[0] + 1568];
                    ++AT(uint32, remote_attachment_table, 72464);
                    call_native_with_list(NATIVE_REMOVE_WEAPON_OBJECT_COMPONENTS, &vector_15, &vector_19, value_134);
                    value_104 = vector_20.m128_u64[0];
                    call_native_with_list(NATIVE_ADD_WEAPON_OBJECT_COMPONENTS, &vector_15, buffer_1, current_online_message_queue_5);
                    write_log_line("rv props: #%d's %x in slot %d: %d parts on, %d off", *remote_prop_record_4, value_241, value_104,
                                   current_online_message_queue_5, value_134);
                    player_state_slot_5 = (uint8 *)player_state_slot_10;
                } else {
                    remote_prop_record_4 = (uint8 *)remote_prop_record_10;
                    *((uint8 *)remote_prop_record_10 + value_104 + 1568) = 0;
                }
                value_98 = value_244;
            LABEL_440:
                value_92 = value_237;
            LABEL_441:
                if ((uint8)value_92) {
                    if (*player_state_slot_5 >= 2u) {
                        entity_component_checked_4 = get_entity_component_checked(game_417710, entity_pool_handle_3);
                        if (entity_component_checked_4) {
                            entity_component_checked_5 = entity_component_checked_4;
                            if (AT(uint64, entity_component_checked_4, 16) == *((uint64 *)remote_prop_record_4 + 1)) {
                                player_state_slot_6 = player_state_slot_10;
                                prop_bone_index = get_prop_bone_index(remote_prop_record_4, AT(uint32, player_state_slot_10, 8));
                                LOW32(wide_13) = 0;
                                amount_19 = AT(float, player_state_slot_6, 12);
                                buffer_1[0].m256_f32[0] = amount_19;
                                if (prop_bone_index <= 0x7FFE && prop_bone_index != AT(int16, entity_component_checked_5, 328))
                                    AT(uint16, entity_component_checked_5, 328) = prop_bone_index;
                                get_clip_by_flat_index(entity_pool_handle_3, AT(int16, entity_component_checked_5, 330), &wide_13, 0);
                                if (amount_19 != 0.0 && (uint32)wide_13 != LOW32(amount_19)) {
                                    clip = get_clip_by_flat_index(entity_pool_handle_3, 0, buffer_1, 1);
                                    if (clip <= 0x7FFE)
                                        AT(uint16, entity_component_checked_5, 330) = clip;
                                }
                                value_104 = vector_20.m128_u64[0];
                            }
                        }
                    }
                } else if (value_104 <= 1) {
                    is_entity_native_flag_set_2 = is_entity_native_flag_set(entity_pool_handle_3);
                    if (is_entity_native_flag_set_2 != AT(uint8, player_state_slot_10, 2)) {
                        player_state_slot_7 = player_state_slot_10;
                        get_entity_script_handle(entity_pool_handle_3, &wide_13);
                        value_104 = vector_20.m128_u64[0];
                        call_native_int(NATIVE_SET_FLASHLIGHT_ON_WEAPON_OBJECT, &wide_13, 3, AT(uint8, player_state_slot_7, 2), 0, 0);
                    }
                }
            LABEL_456:
                value_97 = value_104 + 1;
                continue;
            }
            value_107 = pointer_23[entity_weapon_object_5];
            if (value_107) {
                entity_weapon_object_8 = entity_weapon_object_5;
                if ((uint32)is_value_in_list(&wide_13, (int)pointer_21, value_107) ||
                    (uint32)is_value_in_list(buffer_1, current_online_message_queue_6, value_107)) {
                    value_104 = vector_20.m128_u64[0];
                    player_state_slot_5 = (uint8 *)player_state_slot_10;
                    entity_weapon_object_5 = entity_weapon_object_8;
                LABEL_427:
                    ++entity_weapon_object_5;
                    goto LABEL_351;
                }
                if (!pointer_16) {
                    value_108 = value_241;
                    game_global_pointer = read_game_global_pointer(GAME_E0EDB10);
                    game_global_pointer_2 = game_global_pointer;
                    value_109 = game_global_pointer ? AT(uint64, game_global_pointer, 88) : 0LL;
                    is_valid_2 = is_valid_pointer(value_109);
                    value_239 = value_109;
                    value_246 = is_valid_2 ? AT(uint16, game_global_pointer_2, 96) : 0;
                    value_104 = vector_20.m128_u64[0];
                    current_remote_attachment_table = remote_attachment_table;
                    value_110 = 52480;
                    pointer_16 = 0;
                    while (value_110 != 72448) {
                        if (AT(uint32, remote_attachment_table, value_110) == value_108)
                            pointer_16 = (uint32 *)(remote_attachment_table + value_110);
                        value_110 += 208;
                    }
                    if (pointer_16) {
                        value_111 = pointer_16[1];
                        value_98 = value_244;
                    } else {
                        record = find_record_by_hash(value_108);
                        record_2 = record;
                        pointer_17 = record ? *(int **)(record + 24) : 0LL;
                        current_remote_attachment_table = remote_attachment_table;
                        value_112 = AT(uint32, remote_attachment_table, 72448);
                        AT(uint32, remote_attachment_table, 72448) = value_112 + 1;
                        value_113 = 208LL * (value_112 % 0x60);
                        *(uint32 *)(current_remote_attachment_table + value_113 + 52480) = value_108;
                        *(uint32 *)(current_remote_attachment_table + value_113 + 52492) = 0;
                        *(uint32 *)(current_remote_attachment_table + value_113 + 52484) = 0;
                        if ((uint64)(pointer_17 - 0x4000) >= 0x7FFFFFFF0000LL) {
                            value_114 = 0;
                        } else {
                            LOW16(value_114) = AT(uint16, record_2, 32);
                            if ((uint16)value_114 >= 0x30u)
                                LOW16(value_114) = 48;
                            value_114 = (uint16)value_114;
                        }
                        value_98 = value_244;
                        pointer_16 = (uint32 *)(current_remote_attachment_table + value_113 + 52480);
                        for (ii = 0; value_114 != ii; ++ii) {
                            value_115 = *pointer_17;
                            pointer_17 += 3;
                            pointer_16[3] = ii + 1;
                            pointer_16[ii + 4] = value_115;
                        }
                        pointer_16[2] = value_114;
                        value_111 = 0;
                    }
                    value_116 = value_246 - value_111;
                    if (value_246 > value_111) {
                        if (AT(uint32, current_remote_attachment_table, 72496) == menu_frame_counter)
                            goto LABEL_457;
                        AT(uint32, current_remote_attachment_table, 72496) = menu_frame_counter;
                        value_117 = value_111 + 3000;
                        if (value_116 < 0xBB9)
                            value_117 = value_246;
                        value_118 = value_111;
                        value_235 = value_111;
                        value_240 = value_117;
                        while (value_118 < value_240) {
                            value_119 = *(uint64 *)(value_239 + (uint32)(104 * value_118) + 8);
                            is_valid_3 = is_valid_pointer(value_119);
                            value_120 = value_118;
                            if (is_valid_3) {
                                value_121 = AT(uint64, value_119, 40);
                                *(uint64 *)&entity_model_hash_12 = AT(uint64, value_119, 24);
                            } else {
                                value_121 = 0;
                                *(uint64 *)&entity_model_hash_12 = 0;
                            }
                            if ((uint64)(value_121 - 0x10000) >= 0x7FFFFFFF0000LL) {
                                value_123 = 0;
                            } else {
                                value_122 = AT(uint16, value_119, 48);
                                if (value_122 >= 0x10u)
                                    value_122 = 16;
                                value_123 = value_122;
                            }
                            decode_time_offset_value_4 = value_120;
                            if ((uint64)(entity_model_hash_12 - 0x10000) >= 0x7FFFFFFF0000LL)
                                value_242 = 0;
                            else
                                value_242 = AT(uint16, value_119, 32);
                            value_124 = 0;
                            for (jj = 0; value_123 != jj; ++jj)
                                value_124 |= is_value_in_list((int64)(pointer_16 + 4), pointer_16[2], *(uint32 *)(value_121 + 4 * jj));
                            if (value_124) {
                                value_125 = 12 * value_242;
                                for (kk = 0; value_125 != kk; kk += 12) {
                                    value_126 = (uint32)pointer_16[3];
                                    if (value_126 >= 0x30)
                                        break;
                                    value_127 = AT(uint32, entity_model_hash_12, kk);
                                    if (!(uint32)is_value_in_list((int64)(pointer_16 + 4), value_126, value_127)) {
                                        pointer_16[3] = value_126 + 1;
                                        pointer_16[value_126 + 4] = value_127;
                                    }
                                }
                            }
                            remote_prop_record_4 = (uint8 *)remote_prop_record_10;
                            value_98 = value_244;
                            value_104 = vector_20.m128_u64[0];
                            value_118 = decode_time_offset_value_4 + 1;
                            pointer_16[1] = decode_time_offset_value_4 + 1;
                        }
                        value_128 = value_240;
                        if (value_235 > value_240)
                            value_128 = value_235;
                        if (value_246 > value_128) {
                        LABEL_457:
                            player_state_slot_5 = (uint8 *)player_state_slot_10;
                            remote_prop_record_4[1574] = 1;
                            goto LABEL_440;
                        }
                    }
                }
                record_3 = find_record_by_hash(pointer_23[entity_weapon_object_8]);
                if (record_3)
                    value_129 = AT(uint64, record_3, 40);
                else
                    value_129 = 0;
                player_state_slot_5 = (uint8 *)player_state_slot_10;
                if ((uint64)(value_129 - 0x10000) >= 0x7FFFFFFF0000LL) {
                    value_131 = 0;
                } else {
                    value_130 = AT(uint16, record_3, 48);
                    if (value_130 >= 0x10u)
                        value_130 = 16;
                    value_131 = value_130;
                }
                entity_weapon_object_5 = entity_weapon_object_8;
                value_132 = 0;
                while (value_131 != value_132) {
                    is_value_in_list_2 = is_value_in_list((int64)(pointer_16 + 4), pointer_16[3], *(uint32 *)(value_129 + 4 * value_132));
                    entity_weapon_object_5 = entity_weapon_object_8;
                    player_state_slot_5 = (uint8 *)player_state_slot_10;
                    ++value_132;
                    if (is_value_in_list_2) {
                        amount_18 = *(float *)&pointer_23[entity_weapon_object_8];
                        current_online_message_queue_4 = (uint32)current_online_message_queue_6;
                        current_online_message_queue_6 = (uint32)(current_online_message_queue_6 + 1);
                        buffer_1[0].m256_f32[current_online_message_queue_4] = amount_18;
                        entity_weapon_object_5 = entity_weapon_object_8;
                        break;
                    }
                }
                remote_prop_record_4 = (uint8 *)remote_prop_record_10;
            }
            value_104 = vector_20.m128_u64[0];
            goto LABEL_427;
        }
        break;
    }
    LOW32(value_244) = value_98;
    if ((int)value_245 - *((uint32 *)remote_prop_record_4 + 390) >= 0) {
        *(uint64 *)&entity_model_hash_12 = get_ped_weapon_inventory(remote_prop_record_9);
        if ((uint64)entity_model_hash_12) {
            remote_prop_record_5 = (uint8 *)remote_prop_record_10;
            entity_model_hash_5 = entity_model_hash_12;
            *((uint32 *)remote_prop_record_10 + 390) = value_245 + 1000;
            value_137 = AT(uint64, entity_model_hash_5, 952);
            LOW32(wide_13) = 0;
            if ((uint32)is_valid_pointer(value_137)) {
                value_138 = AT(uint32, entity_model_hash_5, 948);
                value_139 = value_236;
                if (value_138 < 0x40)
                    value_139 = value_138;
                value_140 = 0;
                value_141 = 0;
                value_236 = value_139;
                while (value_236 != value_141 && value_140 <= 15) {
                    value_142 = *(uint64 *)(value_137 + 8 * value_141);
                    if ((uint32)is_valid_pointer(value_142)) {
                        if (AT(uint64, value_142, 72) == GAME_A7685F0 && !AT(uint32, value_142, 92)) {
                            item_hash = get_item_hash(value_142);
                            if ((uint32)is_known_weapon_hash(item_hash)) {
                                buffer_4[value_140] = item_hash;
                                value_143 = (int)wide_13;
                                buffer_3[value_143] = is_weapon_hash_usable((uint32)buffer_4[(int)wide_13]);
                                buffer_4[(int)wide_13 + 16] = AT(uint32, value_142, 80);
                                value_144 = (int)wide_13;
                                value_140 = wide_13 + 1;
                                LOW32(wide_13) = wide_13 + 1;
                                *((uint64 *)&wide_13 + value_144 + 1) = value_142;
                            }
                        }
                    }
                    ++value_141;
                }
                remote_prop_record_5 = (uint8 *)remote_prop_record_10;
            } else {
                value_140 = 0;
            }
            value_145 = 1;
            while (value_145 != 4) {
                prop_to_remove = pick_prop_to_remove(buffer_4, buffer_3, value_140, value_145++, 0, pointer_22);
                if (prop_to_remove >= 0) {
                LABEL_477:
                    remote_prop_record_6 = remote_prop_record_5;
                    prop_to_remove_2 = prop_to_remove;
                LABEL_478:
                    drop_remote_body_prop(remote_prop_record_6, &wide_13, prop_to_remove_2);
                    *((uint32 *)remote_prop_record_5 + 390) = value_245 + 100;
                    goto LABEL_492;
                }
            }
            value_146 = 0;
            value_147 = *pointer_22;
            LOW32(player_state_slot_10) = wide_13;
            value_148 = (uint32)wide_13 & ~((int)wide_13 >> 31);
            while (value_146 != value_147) {
                value_149 = value_244;
                if (!_bittest(&value_149, value_146)) {
                    value_150 = wide_14 + 176 * value_146;
                    value_151 = value_147;
                    vehicle_ped_is = AT(uint32, value_150, 4);
                    is_known_weapon_hash_2 = is_known_weapon_hash(vehicle_ped_is);
                    value_147 = value_151;
                    if (is_known_weapon_hash_2) {
                        vector_20.m128_u64[0] = value_150;
                        for (mm = 0;; ++mm) {
                            if (value_148 == mm) {
                                LOW32(mm) = value_148;
                                goto LABEL_491;
                            }
                            if (buffer_4[mm] == vehicle_ped_is)
                                break;
                        }
                        if (*(uint8 *)vector_20.m128_u64[0] < 2u)
                            goto LABEL_482;
                    LABEL_491:
                        value_152 = *((uint8 *)remote_prop_record_10 + 1576);
                        if (value_152 <= 0xB) {
                            value_194 = value_152 + 1;
                            *((uint8 *)remote_prop_record_10 + 1576) = value_194;
                            is_weapon_hash_usable_2 = is_weapon_hash_usable(vehicle_ped_is);
                            player_state_slot_9 = player_state_slot_10;
                            prop_to_remove =
                                pick_prop_to_remove(buffer_4, buffer_3, player_state_slot_10, is_weapon_hash_usable_2, 1, pointer_22);
                            if ((uint32)mm == player_state_slot_9) {
                                value_195 = vector_20.m128_u64[0];
                                if (prop_to_remove >= 0) {
                                    remote_prop_record_5 = (uint8 *)remote_prop_record_10;
                                    goto LABEL_477;
                                }
                                find_ped_weapon_slot(remote_prop_record_9, vehicle_ped_is);
                                value_231 = value_245;
                                ++AT(uint32, remote_attachment_table, 72468);
                                remote_prop_record_7 = (uint8 *)remote_prop_record_10;
                                *((uint32 *)remote_prop_record_10 + 390) = value_231 + 1500;
                                write_log_line("rv props: #%d is given %x", *remote_prop_record_7, AT(uint32, value_195, 4));
                            } else {
                                value_196 = online_look_data_272fb4[*(uint8 *)vector_20.m128_u64[0]];
                                value_197 = 0;
                                value_198 = -1;
                                while (1) {
                                    if (value_197 == 2) {
                                        value_227 = value_194;
                                        prop_to_remove_3 = prop_to_remove;
                                        goto LABEL_733;
                                    }
                                    value_199 = 0;
                                    for (nn = 0; value_148 != nn; ++nn) {
                                        if (buffer_4[nn] != vehicle_ped_is)
                                            value_199 |= buffer_4[nn + 16] == value_196;
                                    }
                                    if (!value_199)
                                        break;
                                    ++value_197;
                                    value_200 = 19;
                                    if (value_196 < 4)
                                        value_200 = 5;
                                    value_196 = value_200 - value_196;
                                }
                                value_227 = value_194;
                                prop_to_remove_3 = prop_to_remove;
                                value_198 = value_196;
                            LABEL_733:
                                value_228 = vehicle_ped_is;
                                value_229 = value_198;
                                value_230 = buffer_4[(uint32)mm + 16];
                                write_log_line("rv props: #%d's %x hangs nowhere: it is at %d, goes to %d (%d)",
                                               *(uint8 *)remote_prop_record_10, value_228, value_230, value_198, value_227);
                                if (value_229 < 0 && prop_to_remove_3 >= 0) {
                                    remote_prop_record_5 = (uint8 *)remote_prop_record_10;
                                    prop_to_remove_2 = prop_to_remove_3;
                                    remote_prop_record_6 = (uint8 *)remote_prop_record_10;
                                    goto LABEL_478;
                                }
                                if (value_229 < 0 || value_230 == value_229) {
                                    if (!(*((uint8 *)remote_prop_record_10 + 1576) % 3u)) {
                                        remote_prop_record_8 = remote_prop_record_10;
                                        drop_remote_body_prop((uint8 *)remote_prop_record_10, &wide_13, mm);
                                        *((uint32 *)remote_prop_record_8 + 390) = value_245 + 100;
                                    }
                                } else {
                                    move_item_to_slot(*((uint64 *)&wide_13 + (uint32)mm + 1), AT(uint32, entity_model_hash_12, 8),
                                                      AT(uint32, entity_model_hash_12, 8), value_229);
                                }
                            }
                        }
                        break;
                    }
                }
            LABEL_482:
                ++value_146;
            }
        }
    }
LABEL_492:
    value_1 = value_251;
LABEL_493:
    online_current_step_name = "body: fight";
    if (!online_control_state)
        goto LABEL_660;
    player_vehicle_record = find_player_vehicle_record(value_250, 1);
    if (player_vehicle_record < 0)
        goto LABEL_660;
    value_6 = value_248 == 0;
    LOW32(entity_model_hash_12) = AT(uint32, value_1, 8);
    value_153 = online_control_state + 176LL * (uint32)player_vehicle_record;
    AT(uint32, value_153, 4) = entity_model_hash_12;
    if (!value_6) {
        AT(uint32, value_153, 88) = 0;
        pointer_18 = tracked_entity_slot_2;
        AT(uint128, value_153, 72) = 0u;
        AT(uint8, value_153, 1) = 0;
        apply_fight_style(pointer_18);
        for (i1 = 0; i1 != 6; i1 += 2)
            call_native_int(NATIVE_SET_PED_CONFIG_FLAG, tracked_entity_slot_2, 4, *(uint16 *)((char *)&online_look_data_273012 + i1), 1, 0);
        value_154 = 0;
        value_1 = value_251;
        while (value_154 != 9)
            call_native_int(NATIVE_SET_PED_MELEE_ACTION_DISABLE_FLAG, tracked_entity_slot_2, 3, online_look_data_273008[value_154++], 0, 0);
    }
    entity_3 = entity_4;
    vehicle_motion_node = find_vehicle_motion_node(entity_4);
    motion_node_data = get_motion_node_data(entity_3);
    pointer_23 = (uint32 *)motion_node_data;
    if (motion_node_data)
        LOW32(entity_weapon_object_8) = AT(uint32, motion_node_data, 16);
    else
        LOW32(entity_weapon_object_8) = 0;
    get_entity_coords_3d(entity_4, &wide_13);
    amount_20 = AT(double, value_1, 72);
    amount_21 = AT(double, value_1, 80);
    amount_22 = AT(double, value_1, 88);
    amount_23 = *((float *)&wide_13 + 1) - amount_21;
    wide_9 = DWORD2(wide_13);
    *(float *)&wide_9 = *((float *)&wide_13 + 2) - amount_22;
    *(float *)&remote_prop_record_10 =
        (float)((float)(*(float *)&wide_13 - amount_20) * (float)(*(float *)&wide_13 - amount_20)) + (float)(amount_23 * amount_23);
    LOW32(wide_10) = 0x7FFFFFFF;
    DWORD1(wide_10) = 0x7FFFFFFF;
    DWORD2(wide_10) = 0x7FFFFFFF;
    HIGH32(wide_10) = 0x7FFFFFFF;
    if (*(float *)&remote_prop_record_10 < 16.0 && fabs(*((float *)&wide_13 + 2) - amount_22) < 2.0)
        AT(uint32, online_control_state, 5660) = ((uint32)entity_model_hash_12 == 0) + (uint32)entity_model_hash_12;
    vector_20 = (Vec128)(wide_9 & wide_10);
    if (!pointer_23) {
        AT(uint32, value_153, 152) = 0;
    LABEL_515:
        value_156 = 0;
        goto LABEL_519;
    }
    value_155 = entity_weapon_object_8 ^ (AT(uint16, vehicle_motion_node, 1176) << 16);
    is_fight_action_allowed_2 = is_fight_action_allowed(pointer_23 + 30, pointer_23[45]);
    if (!is_fight_action_allowed_2 || value_155 == AT(uint32, value_153, 152)) {
        AT(uint32, value_153, 152) = value_155;
        if (is_fight_action_allowed_2)
            goto LABEL_517;
        goto LABEL_515;
    }
    if (AT(uint8, online_control_state, 5640) == (uint8)value_249) {
        send_player_event_message(value_250, 3, entity_weapon_object_8, AT(uint32, vehicle_motion_node, 1280));
        entity_model_hash_6 = entity_model_hash_12;
        AT(uint16, value_153, 171) = 257;
        AT(uint32, value_153, 156) = entity_model_hash_6;
        if (AT(uint8, value_153, 88) >= 2u) {
            entity_model_hash_7 = entity_model_hash_12;
            AT(uint8, value_153, 88) = 0;
            AT(uint32, value_153, 136) = entity_model_hash_7;
            AT(uint32, value_153, 152) = value_155;
            goto LABEL_518;
        }
    }
    AT(uint32, value_153, 152) = value_155;
LABEL_517:
    entity_model_hash_7 = AT(uint32, value_153, 156);
LABEL_518:
    value_157 = entity_model_hash_12 - entity_model_hash_7;
    value_156 = 1;
    if (value_157 >= 0xFA1) {
    LABEL_519:
        AT(uint8, value_153, 171) = 0;
        if (!value_156 && AT(uint8, value_153, 172) &&
            ((uint32)(entity_model_hash_12 - AT(uint32, value_153, 156)) > 0xEA60 || !has_task_component(entity_4) ||
             (call_native_int(NATIVE_GET_PED_IS_BEING_GRAPPLED, tracked_entity_slot_2, 2, 0, 0, 0) & 1) == 0)) {
            AT(uint8, value_153, 172) = 0;
            if (AT(uint8, value_153, 88) <= 1u)
                call_native_int(NATIVE_CLEAR_PED_TASKS, tracked_entity_slot_2, 4, 0, 0, 0);
        }
    }
    value_6 = AT(uint8, value_153, 171) == 0;
    entity_model_hash_8 = entity_model_hash_12;
    entity_pool_handle_3 = vehicle_motion_node;
    vector_12 = vector_1;
    vector_12.m128_f32[0] = (float)((float)(uint32)(entity_model_hash_12 - AT(uint32, value_153, 160)) / online_look_data_2433f0[value_6]) +
                            AT(float, value_153, 164);
    vector_13 = vector_12;
    vector_13.m128_i32[0] = minf(vector_12.m128_f32[0], 1.0);
    vector_14 = v_cmpltss((Vec128)0, vector_12);
    AT(uint32, value_153, 164) = vector_14.m128_i32[0] & vector_13.m128_i32[0];
    AT(uint32, value_153, 160) = entity_model_hash_8;
    if (motion_device_state) {
        player_state_slot_10 = *(uint128 *)&vector_14 & *(uint128 *)&vector_13;
        player_pose_buffer = find_player_pose_buffer(value_250, 0);
        if (player_pose_buffer)
            AT(float, player_pose_buffer, 32) = minf(*(float *)&player_state_slot_10, 0.99000001);
    }
    LOW32(player_state_slot_10) = (int)(float)(sqrtf(*(float *)&remote_prop_record_10) * 100.0);
    LOW32(decode_time_offset_value_4) = v_cmpltss(vector_20, (Vec128)0x3FC00000u).m128_u32[0] &
                                        v_cmpltss((Vec128)(uint32)remote_prop_record_10, (Vec128)0x41800000u).m128_u32[0];
    while (AT(uint8, value_153, 1) && (int)entity_model_hash_12 - AT(uint32, value_153, 16) >= 0) {
        value_158 = AT(uint8, value_1, 53);
        value_159 = AT(uint32, value_153, 8);
        value_160 = AT(uint8, value_153, 20);
        vector_20.m128_i32[0] = AT(uint32, value_153, 12);
        can_players_interact_2 = can_players_interact(value_158, value_250);
        model_info_entry = find_model_info_entry(value_159);
        classify_ped = classify_ped_for_sync(model_info_entry);
        --AT(uint8, value_153, 1);
        classify_ped_2 = classify_ped;
        wide_12 = AT(uint128, value_153, 40);
        wide_11 = AT(uint128, value_153, 24);
        AT(uint128, value_153, 40) = AT(uint128, value_153, 56);
        AT(uint128, value_153, 8) = wide_11;
        AT(uint128, value_153, 24) = wide_12;
        if (value_160 == 3) {
            model_info_entry_2 = find_model_info_entry(value_159);
            if (model_info_entry_2 && (AT(uint8, value_153, 88) || (uint32)(entity_model_hash_12 - AT(uint32, value_153, 136)) <= 0x12B) &&
                !AT(uint8, value_153, 170)) {
                value_163 = AT(uint8, value_153, 89);
                value_164 = model_info_entry_2 + 120;
                if (is_fight_action_allowed((uint32 *)(model_info_entry_2 + 120), AT(uint32, model_info_entry_2, 180)) &&
                    (value_163 != 2 || (AT(uint8, value_164, 2) & 0x10) != 0)) {
                    value_165 = vector_20.m128_i32[0];
                    entity_model_hash_9 = entity_model_hash_12;
                    value_1 = value_251;
                    AT(uint32, value_153, 140) = value_159;
                    AT(uint32, value_153, 144) = value_165;
                    AT(uint32, value_153, 148) = entity_model_hash_9;
                    AT(uint8, value_153, 170) = 1;
                    continue;
                }
            }
            value_161 = value_250;
            goto LABEL_544;
        }
        if (value_160 != 2) {
            if (!AT(uint8, value_251, 49) && !AT(uint8, value_251, 59) && !get_ped_network_object(entity_4)) {
                value_166 = 2000;
                if (!can_players_interact_2)
                    value_166 = 20000;
                if (classify_ped_2) {
                    if (((uint8)decode_time_offset_value_4 & (uint8)(can_players_interact_2 | (classify_ped_2 == 2))) == 1) {
                        value_167 = AT(uint32, value_153, 92);
                        value_168 = 5 * can_players_interact_2 + 3;
                        if (value_167 < value_168 ||
                            (int)entity_model_hash_12 - *(uint32 *)(value_153 + 4LL * (((uint8)value_167 - (uint8)value_168) & 7) + 96) >=
                                value_166) {
                            entity_model_hash_10 = entity_model_hash_12;
                            value_169 = value_250;
                            AT(uint32, value_153, 92) = value_167 + 1;
                            player_state_slot_8 = player_state_slot_10;
                            *(uint32 *)(value_153 + 4LL * (value_167 & 7) + 96) = entity_model_hash_10;
                            write_log_line("fight: #%d %s us with %x, kind %d, pvp %d, %d cm", value_169, "strikes", value_159,
                                           classify_ped_2, can_players_interact_2, player_state_slot_8);
                            value_170 = vector_20.m128_i32[0];
                            AT(uint32, value_153, 72) = value_159;
                            AT(uint32, value_153, 76) = value_170;
                            AT(uint32, value_153, 80) = entity_model_hash_10;
                            AT(uint32, value_153, 84) = entity_model_hash_10;
                            AT(uint8, value_153, 88) = 1;
                            AT(uint8, value_153, 89) = classify_ped_2;
                            AT(uint16, value_153, 90) = 0;
                            AT(uint8, value_153, 170) = 0;
                            AT(uint16, value_153, 168) = 0;
                            AT(uint32, value_153, 140) = 0;
                            value_1 = value_251;
                            continue;
                        }
                    }
                }
            }
            value_162 = value_250;
            write_log_line("fight: #%d %s us with %x, kind %d, pvp %d, %d cm", value_250, "may not strike", value_159, classify_ped_2,
                           can_players_interact_2, (uint32)player_state_slot_10);
            value_161 = value_162;
        LABEL_544:
            send_player_event_message(value_161, 4, value_159, 0);
            value_1 = value_251;
            continue;
        }
        value_1 = value_251;
        AT(uint8, value_153, 90) = 1;
    }
    value_171 = AT(uint8, value_153, 88);
    entity_weapon_object_6 = entity_weapon_object_8;
    value_172 = value_171;
    if (pointer_23 && value_171 == 3) {
        entity_weapon_object_7 = entity_weapon_object_8;
        if ((pointer_23[30] & 0x1020) != 0)
            entity_weapon_object_7 = AT(uint32, value_153, 72);
    LABEL_567:
        value_174 = 3;
        if (AT(uint8, value_153, 90)) {
        LABEL_568:
            value_175 = 0;
        } else {
            value_176 = AT(uint8, value_153, 89);
            if (entity_weapon_object_7 == AT(uint32, value_153, 72)) {
                value_177 = 4000;
                if (value_176 == 3)
                    value_177 = 60000;
            } else {
                value_177 = 60000;
                if (value_176 != 3)
                    goto LABEL_568;
            }
            value_175 = (int)entity_model_hash_12 - AT(uint32, value_153, 84) < value_177;
        }
    LABEL_576:
        if ((uint8)value_174 < 2u || value_175) {
            if (value_171 != 3 && value_174 == 3) {
                if (entity_pool_handle_3)
                    value_178 = AT(uint32, entity_pool_handle_3, 1280);
                else
                    value_178 = 0;
                write_log_line("fight: #%d plays %x after %d ms, set %x", value_250, entity_weapon_object_6,
                               (uint32)entity_model_hash_12 - AT(uint32, value_153, 84), value_178);
            }
        } else {
        LABEL_578:
            AT(uint8, value_153, 88) = 0;
            call_native_int(NATIVE_CLEAR_PED_TASKS, tracked_entity_slot_2, 4, 0, 0, 0);
            AT(uint32, value_153, 136) = entity_model_hash_12;
            if (AT(uint8, value_153, 168)) {
                text_4 = "blocked or dodged";
            } else {
                text_4 = "were hit";
                if (!AT(uint8, value_153, 169))
                    text_4 = "were not touched";
            }
            write_log_line("fight: #%d over (%d), %x, we %s", value_250, value_172, entity_weapon_object_6, text_4);
        }
    } else {
        entity_weapon_object_7 = entity_weapon_object_8;
        switch (value_171) {
        case 3u:
            goto LABEL_567;
        case 2u:
            entity_weapon_object_7 = entity_weapon_object_8;
            if ((uint32)entity_weapon_object_8 == AT(uint32, value_153, 72)) {
                AT(uint8, value_153, 88) = 3;
                goto LABEL_567;
            }
            if ((uint32)(entity_model_hash_12 - AT(uint32, value_153, 84)) >= 0x2BC)
                goto LABEL_578;
            break;
        case 1u:
            if ((int)entity_model_hash_12 - AT(uint32, value_153, 80) >= 0) {
                entity_model_hash_11 = entity_model_hash_12;
                AT(uint8, value_153, 88) = 2;
                AT(uint32, value_153, 84) = entity_model_hash_11;
                value_173 = AT(uint32, value_153, 72);
                validate_model_hash_2 = validate_model_hash(AT(uint32, value_153, 76));
                play_move_on_ped(tracked_entity_slot_2, (int128 *)(value_1 + 32), value_173, validate_model_hash_2,
                                 AT(uint8, value_153, 89) == 3);
            }
            break;
        default:
            value_175 = 0;
            value_174 = AT(uint8, value_153, 88);
            goto LABEL_576;
        }
    }
    entity_pool_handle_2 = entity_pool_handle_3;
    if (AT(uint8, value_153, 88) >= 2u && entity_pool_handle_3 != 0 && (uint32)entity_weapon_object_8 == AT(uint32, value_153, 72) &&
        !AT(uint32, entity_pool_handle_3, 1280) && (uint32)validate_model_hash(AT(uint32, value_153, 76))) {
        AT(uint32, entity_pool_handle_2, 1280) = AT(uint32, value_153, 76);
    }
    motion_node_data_2 = get_motion_node_data(AT(uint64, value_1, 24));
    if (motion_node_data_2) {
        value_179 = AT(uint32, motion_node_data_2, 120);
        value_180 = AT(uint8, motion_node_data_2, 125) & 1;
    } else {
        value_179 = 0;
        value_180 = 0;
    }
    value_181 = AT(uint8, value_153, 88);
    if (value_181 > 1u || (uint32)(entity_model_hash_12 - AT(uint32, value_153, 136)) <= 0x12B) {
        value_182 = (value_179 & 0x1050) != 0;
        value_6 = (value_182 | AT(uint8, value_153, 168)) == 0;
        AT(uint8, value_153, 168) |= value_182;
        AT(uint8, value_153, 169) |= value_6 & (HIGH8(value_179) & 1 | value_180);
    }
    value_183 = AT(uint32, value_153, 140);
    if (!value_183)
        goto LABEL_647;
    if (motion_node_data_2)
        value_184 = AT(uint32, motion_node_data_2, 16);
    else
        value_184 = 0;
    value_185 = AT(uint8, value_153, 168);
    value_186 = AT(uint8, value_153, 169);
    if (value_181 < 2u) {
        value_188 = 120;
    } else {
        value_187 = AT(uint32, value_153, 72);
        vector_20.m128_i8[0] = AT(uint8, value_153, 89);
        model_info_entry_3 = find_model_info_entry(value_187);
        if (!model_info_entry_3)
            goto LABEL_608;
        value_188 = 30;
        if (vector_20.m128_i8[0] == 3)
            value_188 = 700;
        if (!AT(uint32, model_info_entry_3, 140))
        LABEL_608:
            value_188 = 120;
    }
    if (value_185) {
        value_189 = value_250;
        send_player_event_message(value_250, 4, AT(uint32, value_153, 140), 0);
        value_190 = AT(uint32, value_153, 140);
        value_1 = value_251;
        text_5 = "no, not hit";
        goto LABEL_646;
    }
    if (!value_186) {
        value_1 = value_251;
        if ((int)entity_model_hash_12 - AT(uint32, value_153, 148) > value_188)
            goto LABEL_616;
        goto LABEL_647;
    }
    value_1 = value_251;
    if (value_184 == value_183) {
        value_190 = AT(uint32, value_153, 140);
        text_5 = "the same";
        goto LABEL_645;
    }
LABEL_616:
    value_191 = AT(uint16, value_1, 168);
    value_192 = value_1;
    value_193 = 1;
    if ((value_191 & 0x220) == 0) {
        pointer_19 = (uint128 *)(value_192 + 32);
        if ((call_native_int(NATIVE_IS_PED_RAGDOLL, (int128 *)(value_192 + 32), 2, 0, 0, 0) & 1) == 0) {
            if (AT(uint8, value_153, 169) &&
                (vector_20.m128_u64[0] = AT(uint64, value_251, 24), *(uint64 *)buffer_1[0].m256_f32 = AT(uint32, value_153, 140),
                 LOW32(buffer_1[0].m256_f32[2]) = validate_model_hash(AT(uint32, value_153, 144)),
                 (uint32)insert_clip_into_network(pointer_19, vector_20.m128_i64[0], (uint32 *)buffer_1))) {
                value_193 = 0;
            } else {
                value_193 = 0;
                play_move_on_ped(pointer_19, tracked_entity_slot_2, AT(uint32, value_153, 140), 0, 0);
            }
        }
    }
    text_5 = "we fall or climb";
    if (!AT(uint8, value_153, 169)) {
        AT(uint8, value_153, 90) = 1;
        value_190 = AT(uint32, value_153, 140);
        if (!value_193) {
            text_5 = "taken now";
            goto LABEL_644;
        }
        goto LABEL_642;
    }
    value_190 = AT(uint32, value_153, 140);
    if (value_193) {
    LABEL_642:
        value_189 = value_250;
        value_1 = value_251;
        goto LABEL_646;
    }
    text_5 = "changed to his";
LABEL_644:
    value_1 = value_251;
LABEL_645:
    value_189 = value_250;
LABEL_646:
    write_log_line("fight: #%d saw us take %x, we are in %x: %s", value_189, value_190, value_184, text_5);
    AT(uint32, value_153, 140) = 0;
    AT(uint8, value_153, 169) |= value_185 == 0;
LABEL_647:
    value_201 = AT(uint32, value_153, 128);
    if (value_201) {
        value_202 = 1;
        if (!AT(uint8, value_153, 88))
            value_202 = AT(uint8, value_153, 1) != 0;
        if (AT(uint8, value_153, 168)) {
        LABEL_651:
            value_203 = 0;
            goto LABEL_653;
        }
        value_203 = 1;
        if (AT(uint8, value_153, 169)) {
        LABEL_653:
            remote_player_record = (int128 *)(value_1 + 32);
            clear_ped_tasks_2 = clear_ped_tasks((int128 *)(value_1 + 32));
            if (value_203) {
                value_204 = value_1;
                text_6 = "taken";
                if (!AT(uint8, value_204, 49) && !(uint32)is_menu_blocking_game_input())
                    task_ped_play_move(AT(uint64, value_251, 24), remote_player_record,
                                       (uint32)(clear_ped_tasks_2 - AT(uint32, value_153, 128)));
            } else {
                text_6 = "not taken";
            }
            value_205 = AT(uint32, value_153, 128);
            clear_ped_tasks_3 = clear_ped_tasks(remote_player_record);
            value_201 = 0;
            write_log_line("fight: #%d costs us %d: %s, health %d -> %d", value_250, value_205, text_6, clear_ped_tasks_2,
                           clear_ped_tasks_3);
            value_1 = value_251;
        } else if ((uint32)(entity_model_hash_12 - AT(uint32, value_153, 132)) >= 0x2BC || !value_202) {
            if (*(float *)&remote_prop_record_10 >= 6.25)
                goto LABEL_651;
            goto LABEL_653;
        }
        AT(uint32, value_153, 128) = value_201;
    }
LABEL_660:
    online_current_step_name = "body: guns";
    *(uint128 *)buffer_1[0].m256_f32 = 0u;
    value_206 = value_249;
    if (online_scale_table) {
        value_207 = 126;
        value_208 = 0;
        do {
            if (value_208 == 32)
                goto LABEL_677;
            value_209 = value_208++;
            value_207 += 16;
            value_210 = 16 * value_209;
        } while (*(uint8 *)(online_scale_table + 140 + value_210) != (uint8)value_249);
        ped_weapon_manager = get_ped_weapon_manager(entity_4);
        if (*(uint32 *)(online_scale_table + value_210 + 152) - AT(uint32, value_1, 8) <= 0) {
            *(uint8 *)(online_scale_table + value_210 + 140) = 0;
        LABEL_676:
            value_206 = value_249;
            goto LABEL_677;
        }
        value_206 = value_249;
        if (ped_weapon_manager) {
            if (AT(uint32, ped_weapon_manager, 16) == *(uint32 *)(online_scale_table + value_210 + 148)) {
                weapon_model_hash = get_weapon_model_hash(ped_weapon_manager);
                value_206 = value_249;
                if (weapon_model_hash == 4) {
                    get_entity_bone_matrix(ped_weapon_manager, &wide_13);
                    value_211 = online_scale_table + value_207;
                    for (i2 = 0; i2 != 3; ++i2)
                        buffer_1[0].m256_f32[i2] = (float)(10.0 * (float)((float)*(int16 *)(value_211 + 2 * i2) / 32767.0)) + buffer_2[i2];
                    init_damage_parameters(&online_look_data_2eb600, entity_4, &wide_13, buffer_2, buffer_1, 0.0);
                    game_401050(GAME_EAB6F10);
                    game_385CBB0(ped_weapon_manager, &online_look_data_2eb600, 0, 0);
                    game_401000(GAME_EAB6F10);
                    ++AT(uint32, online_scale_table, 676);
                    goto LABEL_676;
                }
            }
        }
    }
LABEL_677:
    online_current_step_name = "body: blasts";
    value_212 = -1;
    current_remote_model_table = remote_model_table;
    value_213 = 0;
    value_214 = 0;
    value_215 = 0;
    while (current_remote_model_table && value_213 < 0x20) {
        if (value_206) {
            if (*(uint8 *)(current_remote_model_table + 8 * value_213 + 10304) == value_206) {
                if (!*(uint8 *)(current_remote_model_table + 8 * value_213 + 10305) ||
                    (value_214 = 1, value_215 = 1,
                     (uint32)(AT(uint32, value_1, 8) - *(uint32 *)(current_remote_model_table + 8 * value_213 + 10308)) >= 0x1B58)) {
                    value_215 = 0;
                    value_214 = 1;
                    *(uint8 *)(current_remote_model_table + 8 * value_213 + 10304) = 0;
                }
            }
        }
        value_216 = *(uint8 *)(current_remote_model_table + 8 * value_213 + 7616);
        if (value_216 == value_206 ||
            (value_212 & 0x80000000) != 0 &&
                (!value_216 || (uint32)(AT(uint32, value_1, 8) - *(uint32 *)(current_remote_model_table + 8 * value_213 + 7620)) >= 0x2711))
            value_212 = value_213;
        ++value_213;
    }
    if ((value_212 & 0x80000000) == 0) {
        is_player_link_ready_2 = is_player_link_ready(value_250);
        value_217 = value_249;
        value_218 = (2 * (value_215 == 0)) | 4;
        current_remote_model_table_2 = remote_model_table;
        if (!is_player_link_ready_2)
            value_218 = 0;
        value_219 = *(uint8 *)(remote_model_table + 8LL * value_212 + 7616);
        if (value_248 || value_219 != (uint8)value_249 || *(uint8 *)(remote_model_table + 8LL * value_212 + 7617) != value_218 ||
            (uint32)(AT(uint32, value_1, 8) - *(uint32 *)(remote_model_table + 8LL * value_212 + 7620)) >= 0x7D0) {
            if (is_player_link_ready_2 || value_219 == (uint8)value_249 && *(uint8 *)(remote_model_table + 8LL * value_212 + 7617)) {
                call_native_int(NATIVE_SET_ENTITY_PROOFS, tracked_entity_slot_2, 4, value_218, 0, 0);
                value_217 = value_249;
                current_remote_model_table_2 = remote_model_table;
            }
            *(uint8 *)(current_remote_model_table_2 + 8LL * value_212 + 7616) = value_217;
            *(uint8 *)(current_remote_model_table_2 + 8LL * value_212 + 7617) = value_218;
            *(uint32 *)(current_remote_model_table_2 + 8LL * value_212 + 7620) = AT(uint32, value_1, 8);
        }
        value_220 = entity_4[177];
        if ((value_215 == 0) | ((uint8)(value_220 & 4) >> 2)) {
            if (((value_220 >> 2) & (value_215 == 0 && value_214 != 0)) == 1) {
                value_221 = 4;
                value_222 = 1;
                tracked_entity_slot = tracked_entity_slot_2;
                value_223 = NATIVE_STOP_ENTITY_FIRE;
                value_224 = 0;
                goto LABEL_708;
            }
        } else {
            value_221 = 5;
            tracked_entity_slot = tracked_entity_slot_2;
            value_223 = NATIVE_START_ENTITY_FIRE;
            value_224 = 1065353216;
            value_222 = 0;
        LABEL_708:
            call_native_int(value_223, tracked_entity_slot, value_221, value_224, value_222, 0);
        }
    }
    result = "body: pose";
    online_current_step_name = "body: pose";
    current_motion_device_state = motion_device_state;
    if (!motion_device_state)
        return result;
    if (!is_online_look_sync_enabled)
        return result;
    result = find_player_pose_buffer(value_250, 1);
    if (!result)
        return result;
    value_225 = result;
    ped_skeleton = get_ped_skeleton(entity_4);
    wide_13 = *tracked_entity_slot_2;
    value_232 = 739;
    value_233 = online_look_int_2eb714 == 0;
    if (AT(uint8, value_225, 21) || !*(uint64 *)value_225 || ((AT(uint8, value_225, 20) + (*(uint64 *)GAME_EB99614)) & 0x1F) == 0)
        call_native_no_result_buffer(NATIVE_SET_PED_CONFIG_FLAG, &wide_13, 4);
    result = is_valid_pointer(ped_skeleton);
    value_226 = result;
    if (!(uint32)result && !online_look_int_2eb710)
        return result;
    result = try_lock_spinlock((volatile int32 *)(value_225 + 8));
    if (!(uint32)result)
        return result;
    ped_skeleton_2 = ped_skeleton;
    pointer_20 = entity_4;
    AT(uint32, value_225, 16) = *((uint32 *)entity_4 + 39);
    AT(uint32, value_225, 12) = (*(uint64 *)GAME_EB99614);
    if (!value_226) {
        *(uint64 *)value_225 = 0;
        session_time_us = get_session_time_us();
        process_motion_input_reports(value_225, pointer_20, session_time_us - 100000);
        goto LABEL_729;
    }
    ped_skeleton_3 = ped_skeleton_2;
    if (*(uint64 *)value_225 != ped_skeleton_2) {
        memset((void *)(value_225 + 208), 0, 0xC30u);
        AT(uint8, value_225, 21) = 1;
    LABEL_727:
        session_time_us_2 = get_session_time_us();
        process_motion_input_reports(value_225, entity_4, session_time_us_2 - 100000);
        goto LABEL_728;
    }
    if (AT(uint8, value_225, 21))
        goto LABEL_727;
    result = (uint32)((*(uint64 *)GAME_EB99614) - AT(uint32, current_motion_device_state, 11504));
    if ((uint32)result >= 4)
        goto LABEL_727;
LABEL_728:
    *(uint64 *)value_225 = ped_skeleton_3;
LABEL_729:
    AT(uint32, value_225, 8) = 0;
    return result;
}

// Loads and puts on another player's clothes, waiting for missing pieces.
int64 apply_remote_outfit(uint8 *pointer_1, int64 text, uint32 outfit_piece_words, uint32 outfit_checksum, int arg_1,
                          int remote_player_record) {
    bool value_1;
    int outfit_tail_block, value_2, outfit_tail_block_2, value_6, apply_outfit, value_7, value_9, value_11, value_26, value_28, value_29,
        value_30, outfit_tail_block_4, value_34;
    int64 value_3, outfit_tail_block_3, value_4, value_5, value_12, value_13, value_15, value_16, i, j, value_19, value_20, value_21,
        value_22;
    int64 value_23, k, value_31, value_32, text_3, value_33;
    int is_piece_unavailable_2;
    uint8 value_8, value_27;
    uint32 outfit_checksum_2, outfit_checksum_3, value_14, value_18, value_24, value_25, outfit_checksum_4, outfit_checksum_5;
    char value_10, value_17;
    uint64 m;
    uint32 *current_online_player_bodies;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    char *text_2;
    uint8 buffer_1[80];
    uint32 buffer_2[5];
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint64 *pointer_9;

    value_30 = 0;
    current_online_player_bodies = (uint32 *)online_player_bodies;
    text_3 = text;
    value_1 = 1;
    outfit_checksum_5 = outfit_checksum;
    value_34 = arg_1;
    LOW32(pointer_9) = remote_player_record;
    if (*((uint32 *)pointer_1 + 139) == outfit_checksum && arg_1 == pointer_1[544])
        value_1 = pointer_1[543] == 0;
    pointer_2 = buffer_1;
    LOW8(value_33) = value_1;
    pointer_8 = (uint8 *)(online_player_bodies + 856);
    outfit_tail_block = parse_outfit_tail_block(text_3, outfit_piece_words, &value_30, &value_29, buffer_1);
    value_2 = value_34;
    value_3 = 0;
    outfit_tail_block_4 = outfit_tail_block;
    value_32 = 0;
    value_31 = value_30;
    while (!value_2 && value_3 < value_31) {
        is_piece_unavailable_2 = is_piece_unavailable(*(uint32 *)(text_3 + 8 * value_3++));
        value_32 = !is_piece_unavailable_2 + (int)value_32;
    }
    outfit_tail_block_2 = outfit_tail_block_4;
    if (!value_2)
        apply_remote_overlays(pointer_1, buffer_1, outfit_tail_block_4);
    outfit_tail_block_3 = outfit_tail_block_2;
    value_4 = 0;
    value_5 = 0;
    pointer_7 = pointer_1;
    while (!value_34 && value_5 < outfit_tail_block_3) {
        value_6 = value_4;
        apply_outfit = apply_outfit_if_valid(pointer_2);
        ++value_5;
        pointer_2 += 12;
        value_4 = (apply_outfit ^ 1u) + value_6;
    }
    value_7 = value_34;
    pointer_3 = pointer_7;
    value_8 = 1;
    if (!value_34 && !(uint32)value_32 && !(uint32)value_4)
        return value_8;
    if ((uint8)value_33) {
        outfit_checksum_2 = outfit_checksum_5;
        value_9 = (int)pointer_9;
        outfit_checksum_3 = 0;
        *((uint32 *)pointer_7 + 139) = outfit_checksum_5;
        pointer_3[544] = value_7;
        pointer_3[543] = 1;
        *((uint32 *)pointer_3 + 140) = value_9;
    } else {
        value_9 = (int)pointer_9;
        outfit_checksum_2 = outfit_checksum_5;
        outfit_checksum_3 = (uint32)pointer_9 - *((uint32 *)pointer_7 + 140);
        if (pointer_7[543] != 1)
            goto LABEL_75;
    }
    value_33 = value_4;
    value_10 = *((uint8 *)current_online_player_bodies + 856);
    if (value_10 != *pointer_3 || current_online_player_bodies[241] != outfit_checksum_2) {
        if (value_10 && (uint32)(value_9 - current_online_player_bodies[242]) <= 0xC7)
            return (value_7 == 0) & (uint8)(outfit_checksum_3 >= 0x1389);
        memset(current_online_player_bodies + 214, 0, 0x3B8u);
        *((uint8 *)current_online_player_bodies + 856) = *pointer_3;
        current_online_player_bodies[241] = outfit_checksum_2;
    }
    value_11 = value_31;
    outfit_checksum_5 = outfit_checksum_3;
    pointer_4 = current_online_player_bodies + 244;
    value_12 = 0;
    current_online_player_bodies[242] = value_9;
    outfit_tail_block_4 = 0;
    value_13 = value_11 & (uint32) ~(value_11 >> 31);
    while (value_12 != value_13) {
        if (!*((uint8 *)current_online_player_bodies + value_12 + 857) &&
            (value_34 || !is_piece_unavailable(*(uint32 *)(text_3 + 8 * value_12)))) {
            pointer_5 = &pointer_4[2 * value_12];
            value_14 = *(uint32 *)(text_3 + 8 * value_12);
            LOW32(value_15) = get_outfit_data_record(value_14, pointer_5, 0);
            value_16 = value_14;
            buffer_2[0] = value_14;
            for (i = 1; i != 4; ++i)
                buffer_2[i] = 0;
            pointer_4 = current_online_player_bodies + 244;
            if ((uint32)value_15) {
            LABEL_33:
                value_17 = ((uint32)value_15 == 0) + 1;
                if ((int)value_15 < 0)
                    value_17 = 0;
                outfit_tail_block_4 |= (uint32)value_15 >> 31;
            } else {
                if (!is_piece_unavailable(value_16)) {
                    pointer_6 = &pointer_4[2 * value_12];
                    *pointer_6 = 0;
                    pointer_9 = pointer_6;
                    resolve_item_variants(buffer_2, 1, pointer_6);
                    value_15 = *pointer_9 != 0;
                    goto LABEL_33;
                }
                value_17 = 2;
            }
            *((uint8 *)current_online_player_bodies + value_12 + 857) = value_17;
        }
        ++value_12;
    }
    value_18 = 2000;
    if (value_34)
        value_18 = 15000;
    if (outfit_tail_block_4 && outfit_checksum_5 < value_18)
        return 0;
    for (j = 0; j != value_13; ++j) {
        value_19 = pointer_3[542];
        value_20 = 0;
        while (value_19 != value_20) {
            value_21 = *(uint64 *)&pointer_3[8 * value_20++ + 1864];
            if (value_21 == *(uint64 *)&pointer_4[2 * j])
                goto LABEL_58;
        }
        if (*((uint8 *)current_online_player_bodies + j + 857) == 1) {
            if ((uint32)value_19 == 12)
                drop_player_outfit_blip(pointer_3, 0);
            request_model_asset(*(uint64 *)&pointer_4[2 * j], 1);
            value_22 = pointer_3[542];
            value_23 = *(uint64 *)&pointer_4[2 * j];
            pointer_3[542] = value_22 + 1;
            *(uint64 *)&pointer_3[8 * value_22 + 1864] = value_23;
            ++AT(uint32, online_player_bodies, 103260);
        }
    LABEL_58:;
    }
    if (value_34) {
        value_24 = 0;
    LABEL_61:
        while (1) {
            value_25 = pointer_3[542];
            if (value_24 >= value_25)
                break;
            for (k = 0;; ++k) {
                if (value_13 == k) {
                    drop_player_outfit_blip(pointer_3, value_24);
                    goto LABEL_61;
                }
                if (*((uint8 *)current_online_player_bodies + k + 857) == 1 &&
                    *(uint64 *)&current_online_player_bodies[2 * k + 244] == *(uint64 *)&pointer_3[8 * value_24 + 1864])
                    break;
            }
            ++value_24;
        }
    } else {
        LOW8(value_25) = pointer_3[542];
    }
    value_7 = value_34;
    outfit_checksum_3 = outfit_checksum_5;
    value_8 = 1;
    *pointer_8 = 0;
    pointer_3[543] = 2;
    if ((uint8)value_25) {
        text_2 = "loading";
        if (value_7)
            text_2 = "worn";
        write_log_line("rv outfit: #%d %d of %d pieces not here, %d packs held (%s)", *pointer_3, value_32, value_31, (uint8)value_25,
                       text_2);
    }
    LOW32(value_4) = value_33;
LABEL_75:
    if (!value_7 && outfit_checksum_3 <= 0x1388) {
        outfit_checksum_4 = outfit_checksum_3;
        value_26 = value_4;
        value_27 = pointer_3[542];
        if (value_27 || value_26) {
            value_28 = 1;
            for (m = 0; m < value_27; ++m) {
                value_28 &= is_asset_loaded(*(uint64 *)&pointer_3[8 * m + 1864]);
                value_27 = pointer_3[542];
            }
            return (outfit_checksum_4 >= 0x5DD) & (uint8)(value_26 == 0 && value_28 != 0);
        }
    }
    return value_8;
}

// Applies an outfit to a ped, caches it and schedules a retry on failure.
void apply_and_cache_outfit(int64 arg_1, int64 arg_2, int64 text, uint32 outfit_piece_words, uint32 remote_player_record) {
    bool value_1;
    int outfit_tail_block, value_2;
    uint32 *pointer_1;
    uint32 buffer_1[3];
    uint8 buffer_2[80];
    int buffer_3[11];

    if (!AT(uint32, arg_2, 1848) || (int)(remote_player_record - AT(uint32, arg_2, 1852)) >= 0) {
        dress_copy_with_items(arg_1, text, outfit_piece_words, remote_player_record);
        value_1 = AT(uint8, arg_1, 12) == 0;
        AT(uint32, arg_2, 1848) = value_1;
        AT(uint32, arg_2, 1852) = remote_player_record + 1000;
        if (!value_1) {
            AT(uint8, arg_1, 15) = 1;
            ++*(uint32 *)(online_player_bodies + 8LL * (AT(uint8, arg_2, 2) == 0) + 103240);
            memcpy((uint128 *)(arg_2 + 892), (char *)text, 8 * outfit_piece_words);
            AT(uint8, arg_2, 541) = outfit_piece_words;
            AT(uint32, arg_2, 8) = compute_outfit_checksum(text, outfit_piece_words);
            AT(uint16, arg_2, 2) = 1;
            outfit_tail_block = parse_outfit_tail_block(text, outfit_piece_words, buffer_3, &value_2, buffer_2);
            if (outfit_tail_block) {
                pointer_1 = &buffer_1[3 * outfit_tail_block];
                if ((uint32)apply_outfit_if_valid(pointer_1)) {
                    AT(uint32, arg_2, 20) = pointer_1[2];
                    AT(uint64, arg_2, 12) = *(uint64 *)pointer_1;
                    AT(uint16, arg_2, 3) = 257;
                }
            }
        }
    }
}

// Applies changed overlay entries to a ped's appearance.
int64 apply_remote_overlays(int64 arg_1, int64 text, int outfit_tail_block) {
    int64 result, i;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int request_outfit, value_1;
    Vec256 vector_1;
    int64 *pointer_1;
    int128 *pointer_2;
    uint8 buffer_1[28];

    pointer_1 = (int64 *)text;
    pointer_2 = (int128 *)(arg_1 + 1960);
    if (outfit_tail_block != AT(uint8, arg_1, 2032) ||
        (result = memcmp((uint64 *)(arg_1 + 1960), (uint64 *)text, 12LL * (uint32)outfit_tail_block), (uint32)result)) {
        wide_1 = AT(uint128, arg_1, 2036);
        wide_2 = AT(uint128, arg_1, 2052);
        wide_3 = AT(uint128, arg_1, 2068);
        wide_4 = AT(uint128, arg_1, 2084);
        *(uint128 *)&buffer_1[12] = AT(uint128, arg_1, 2096);
        wide_10 = wide_3;
        *(uint128 *)buffer_1 = wide_4;
        *(uint128 *)vector_1.m256_f32 = wide_1;
        *(uint128 *)&vector_1.m256_f32[4] = wide_2;
        wide_6 = AT(uint128, arg_1, 1976);
        wide_5 = *pointer_2;
        wide_7 = AT(uint128, arg_1, 2008);
        wide_9 = AT(uint128, arg_1, 2020);
        wide_8 = AT(uint128, arg_1, 2004);
        AT(uint128, arg_1, 2068) = AT(uint128, arg_1, 1992);
        AT(uint128, arg_1, 2084) = wide_7;
        AT(uint128, arg_1, 2036) = wide_5;
        AT(uint128, arg_1, 2052) = wide_6;
        AT(uint128, arg_1, 2080) = wide_8;
        AT(uint128, arg_1, 2096) = wide_9;
        AT(uint8, arg_1, 2032) = outfit_tail_block;
        AT(uint8, arg_1, 2033) = 0;
        memcpy(pointer_2, (char *)text, 12LL * outfit_tail_block);
        for (i = 0; (outfit_tail_block & ~(outfit_tail_block >> 31)) != i; ++i) {
            if (is_valid_outfit_handle(pointer_1))
                request_outfit = request_outfit_from_cache(pointer_1, 40);
            else
                request_outfit = 0;
            value_1 = request_outfit << i;
            pointer_1 = (int64 *)((char *)pointer_1 + 12);
            AT(uint8, arg_1, 2033) |= value_1;
        }
        return release_outfit_entry_list(&vector_1);
    }
    return result;
}

// Chooses which attached prop to drop when there are too many.
int64 pick_prop_to_remove(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, uint8 *pointer_1) {
    int64 value_1, value_2, value_6, i, result;
    int value_3, value_4, value_5, value_9;
    int value_7;
    bool value_8, value_10;

    value_1 = 0;
    value_2 = arg_3 & (uint32) ~(arg_3 >> 31);
    value_3 = -1;
    value_4 = 0;
    while (value_1 != value_2) {
        value_5 = AT(uint8, arg_2, value_1);
        value_6 = arg_4 != value_5;
        for (i = 0; 176LL * *pointer_1 != i; i += 176) {
            value_7 = *(uint32 *)&pointer_1[i + 8] == *(uint32 *)(arg_1 + 4 * value_1);
            LOW32(value_6) = value_7 | value_6;
        }
        value_8 = arg_4 == value_5;
        value_9 = value_1;
        value_4 += value_8;
        if (value_3 >= 0)
            value_9 = value_3;
        if (!(uint32)value_6)
            value_3 = value_9;
        ++value_1;
    }
    if (!arg_4)
        return 0xFFFFFFFFLL;
    value_10 = arg_5 + value_4 <= (uint32)(arg_4 != 1) + 1;
    result = 0xFFFFFFFFLL;
    if (!value_10)
        return (uint32)value_3;
    return result;
}

// Logs and removes a prop a player's body put down.
int64 drop_remote_body_prop(uint8 *remote_prop_record, int64 text, int arg_1) {
    int64 value_1;
    const char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    value_1 = arg_1;
    write_log_line("rv props: #%d's body puts %x down: %s", *remote_prop_record, *(uint32 *)(text + 4LL * arg_1 + 152), text_1);
    return query_item_by_guid((int128 *)remote_prop_record + 1, *(uint64 *)(text + 8 * value_1 + 8));
}

// Sets a player's fighting style on the ped to match their model.
int64 apply_fight_style(int64 tracked_entity_slot) {
    int64 entity, entity_2, value_1, result, value_3;
    int value_2, value_5, value_6, value_7;
    uint32 value_4, value_9, value_10;
    bool value_8;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    entity_2 = entity;
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    result = is_valid_pointer(value_1);
    if ((uint32)result) {
        result = get_protagonist_index(value_1);
        if ((int)result < 0) {
            result = is_ped_safe_to_use(entity_2);
            if ((uint32)result) {
                value_2 = AT(uint32, entity_2, 156);
                value_3 = game_5421A0(value_2);
                if (value_3)
                    result = AT(uint32, value_3, 68744);
                else
                    result = 0;
                value_4 = 521923605;
                if (!int_2e2554) {
                    value_4 = 134958747;
                    if (!int_2e2558) {
                        value_9 = result;
                        if ((call_native_int(NATIVE_IS_PED_MALE, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1) == 0)
                            value_4 = 521923605;
                        result = value_9;
                    }
                }
                if ((uint32)result != value_4) {
                    value_5 = AT(uint16, entity_2, 248);
                    value_10 = result;
                    value_6 = game_257D3E0(value_2);
                    value_7 = game_2574940(value_2, value_5, value_6);
                    result = value_10;
                    if (!value_10 || value_10 == value_7 || value_10 == AT(uint32, value_1, 604) || value_10 == 521923605 ||
                        value_10 == 134958747) {
                        value_8 = (call_native_int(NATIVE_IS_PED_HUMAN, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1) == 0;
                        result = value_10;
                        if (!value_8) {
                            call_native_int(NATIVE_SET_PED_BRAWLING_STYLE, (int128 *)tracked_entity_slot, 3, value_4, 0, 0);
                            return write_log_line("fight: model %x, style %x (own %x) -> %x", AT(uint64, value_1, 96), value_10, value_7,
                                                  value_4);
                        }
                    }
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Outfit Pieces
// ============================================================================

// Copies the received outfit entries of one group into a buffer.
int64 read_outfit_piece_words(int64 arg_1, int64 text, int remote_player_record) {
    int64 text_2, value_3, result, value_4, value_8;
    uint32 value_1;
    uint8 outfit_piece_words;
    int value_2, outfit_checksum, value_6, value_7;
    uint64 value_5;
    char *text_3;
    uint128 *pointer_1;
    uint128 *pointer_2;
    uint8 buffer_1[80];
    uint128 *pointer_3;

    text_2 = arg_1 + 28;
    LOW32(value_8) = remote_player_record;
    pointer_3 = (uint128 *)text;
    value_1 = AT(uint8, arg_1, 540);
    if (AT(uint8, arg_1, 540)) {
        outfit_piece_words = AT(uint8, arg_1, 1);
        value_2 = AT(uint32, arg_1, 552);
        text_3 = (char *)text_2;
        outfit_checksum = compute_outfit_checksum(text_2, outfit_piece_words);
        value_3 = 0;
        if (value_2 == outfit_checksum)
            value_3 = value_1;
    } else {
        outfit_piece_words = AT(uint8, arg_1, 1);
        text_3 = (char *)text_2;
        value_3 = 0;
    }
    result = 0;
    if (outfit_piece_words && (outfit_piece_words != 64 || (uint32)value_3 || (uint32)(value_8 - AT(uint32, arg_1, 548)) >= 0x3E8)) {
        value_8 = value_3;
        parse_outfit_tail_block(text_3, outfit_piece_words, &value_7, &value_6, buffer_1);
        value_4 = value_7;
        pointer_1 = pointer_3;
        memcpy(pointer_3, text_3, 8LL * value_7);
        pointer_2 = (uint128 *)((char *)pointer_1 + 8 * value_4);
        value_5 = (uint32)(8 * value_8);
        memcpy(pointer_2, (char *)(arg_1 + 572), value_5);
        memcpy((uint128 *)((char *)pointer_2 + value_5), &text_3[8 * value_4], 8 * (AT(uint8, arg_1, 1) - value_4));
        return (uint32)value_8 + AT(uint8, arg_1, 1);
    }
    return result;
}

// Checks whether an outfit piece fails either of two tests.
int64 is_piece_unavailable(int64 arg_1) {
    return does_clothing_item_exist(arg_1) || find_item_definition(arg_1) != 0;
}

// Checks whether the current model falls in category 2.
int64 is_local_model_category_two(int64 arg_1) {
    int item_category_hash;

    item_category_hash = get_item_category_hash(arg_1);
    return (uint32)find_category_slot_index(item_category_hash) == 2;
}

// Returns a code for the local model among three known hashes.
int64 classify_local_player_model(int64 arg_1) {
    int item_category_hash;
    uint32 value_1;
    bool value_2;
    int64 result;

    item_category_hash = get_item_category_hash(arg_1);
    value_1 = 2 * (item_category_hash == -1435098494 || item_category_hash == -728083423);
    value_2 = item_category_hash == -1725579161;
    result = 1;
    if (!value_2)
        return value_1;
    return result;
}

// Checks whether the current model's category is from 2 to 7.
int64 is_local_model_category_range(int64 arg_1) {
    int item_category_hash;

    item_category_hash = get_item_category_hash(arg_1);
    return (uint32)find_category_slot_index(item_category_hash) - 2 < 6;
}

// Computes a hash over the entries of an item list.
int64 hash_clothing_list(int64 vehicle_type_data) {
    int value_1, value_3;
    uint64 value_2;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)(vehicle_type_data + 24);
    value_1 = 1;
    value_2 = 0;
    value_3 = 1;
    while (vehicle_type_data) {
        if (value_2 >= AT(uint32, vehicle_type_data, 5120) || value_2 >= 0x40) {
            value_1 = value_3;
            return value_1 | 1u;
        }
        value_3 = *pointer_1 + 16777619 * value_3;
        ++value_2;
        pointer_1 += 10;
    }
    return value_1 | 1u;
}

// Finds an entry with two given values that is not yet taken.
int64 find_unused_matching_prop(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 value_1, value_2, result;
    uint32 *pointer_1;

    value_1 = AT(uint8, arg_1, 1);
    pointer_1 = (uint32 *)(arg_1 + 1072);
    value_2 = 0;
    result = -1;
    while (value_1 != value_2) {
        if (!_bittest(&arg_4, value_2) && *((uint64 *)pointer_1 - 1) == arg_2 && *pointer_1 == arg_3)
            return (uint32)value_2;
        ++value_2;
        pointer_1 += 8;
    }
    return result;
}

// Checks a model's bounding box is over 3 units on every axis.
int64 is_model_large_enough(int64 arg_1) {
    uint32 item_table_index;
    int64 game_global_pointer, value_1, value_2;
    uint64 value_3, value_4;
    float amount_1, amount_2;

    item_table_index = 0;
    if (arg_1 && !(uint32)is_model_allowed(arg_1))
        item_table_index = find_item_table_index(arg_1);
    game_global_pointer = read_game_global_pointer(GAME_EB58058);
    LOW32(value_1) = 0;
    if (item_table_index != 0 && game_global_pointer != 0)
        value_2 = *(uint64 *)(game_global_pointer + item_table_index * (uint64)(*(uint64 *)GAME_EB58060));
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2) && (uint8)((AT(uint8, value_2, 153) & 7) - 5) >= 2u) {
        value_3 = 0;
        do {
            value_4 = value_3;
            if (value_3 == 3)
                break;
            amount_1 = *(float *)(value_2 + 4 * value_3 + 48);
            amount_2 = *(float *)(value_2 + 4 * value_3 + 64);
            if (amount_2 < amount_1)
                break;
            ++value_3;
        } while ((float)(amount_2 - amount_1) <= 3.0);
        return value_4 >= 3;
    }
    return (uint32)value_1;
}

// Binary searches a game table of 104-byte records for a hash.
int64 find_record_by_hash(uint32 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_3, value_5, value_9;
    int value_2, i, value_4, value_7, value_8, is_valid;
    uint32 value_6;

    game_global_pointer = read_game_global_pointer(GAME_E0EDB10);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 88);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint16, game_global_pointer_2, 96) - 1;
    else
        value_2 = -1;
    value_3 = 0;
    for (i = 0; i <= value_2; i = value_8) {
        value_4 = (i + value_2) / 2;
        value_5 = 104LL * value_4;
        value_6 = AT(uint32, value_1, value_5);
        if (value_6 == arg_1) {
            value_9 = *(uint64 *)(value_1 + value_5 + 8);
            is_valid = is_valid_pointer(value_9);
            value_3 = 0;
            if (is_valid)
                return value_9;
            return value_3;
        }
        value_7 = value_4 - 1;
        value_8 = value_4 + 1;
        if (arg_1 < value_6) {
            value_8 = i;
            value_2 = value_7;
        }
    }
    return value_3;
}

// Returns the hash only when the game knows it.
int64 validate_model_hash(int64 arg_1) {
    if ((uint32)arg_1)
        return (uint32)arg_1 & -(game_1A66760(arg_1, 0, 0) & 1);
    else
        return 0;
}

// ============================================================================
//  Fighting And Animation
// ============================================================================

// Picks the strongest of three motion slots and stores its change and weight.
int64 capture_move_layer_state(int64 arg_1, int64 arg_2, int16 arg_3) {
    int64 value_1, value_2;
    float amount_1, amount_2, amount_3;
    Vec128 vector_1, vector_2, vector_3;
    uint8 quantize_value_to_range_2;
    int quantize_value_to_range_3, quantize_value_to_range_4, value_4;
    char value_3, quantize_value_to_range_5;
    uint32 *pointer_1;
    uint32 *pointer_2;

    pointer_1 = 0;
    pointer_2 = (uint32 *)(arg_1 + 144);
    amount_3 = AT(float, arg_1, 116);
    value_1 = 32;
    value_4 = 0;
    while (value_1 != 35) {
        if (*((uint8 *)pointer_2 + 125)) {
            value_2 = *((uint64 *)pointer_2 + 17);
            if ((uint32)is_valid_pointer(value_2)) {
                amount_1 = AT(float, value_2, 80);
                if (!pointer_1)
                    pointer_1 = pointer_2;
                vector_1 = (Vec128)0x3F800000u;
                if (amount_1 > 0.0) {
                    vector_1 = (Vec128)0x3F800000u;
                    if (*((float *)pointer_2 + 11) >= 0.0) {
                        vector_1 = (Vec128)*pointer_2;
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] / amount_1;
                    }
                }
                vector_2 = vector_1;
                vector_2.m128_i32[0] = maxf(vector_1.m128_f32[0], 0.001);
                vector_3.m128_i32[0] = 1065353216;
                vector_3.m128_i32[1] = 1065353216;
                vector_3.m128_i32[2] = 1065353216;
                vector_3.m128_i32[3] = 1065353216;
                amount_2 =
                    *((float *)pointer_2 + 6) / v_blendvps(vector_3, vector_2, v_cmpnless((Vec128)0x3F800000u, vector_1)).m128_f32[0];
                if (!*(uint32 *)arg_2)
                    amount_2 = amount_2 * amount_3;
                quantize_value_to_range_2 = quantize_value_to_range(15, amount_2, AS(vec_f4, 0.0), AS(vec_f4, 1.0));
                AT(uint8, arg_2, value_1) = quantize_value_to_range_2;
                *(uint8 *)(arg_2 + value_1 + 3) = quantize_value_to_range(7, *((float *)pointer_2 + 5), AS(vec_f4, 0.0), AS(vec_f4, 1.0));
                value_4 |= quantize_value_to_range_2;
            }
        }
        pointer_2 += 36;
        ++value_1;
    }
    if (!pointer_1)
        return 0;
    quantize_value_to_range_3 = quantize_value_to_range(16000, *(float *)pointer_1, AS(vec_f4, 0.0), AS(vec_f4, 1000.0));
    value_3 = *((uint8 *)pointer_1 + 124) != 0 || quantize_value_to_range_3 == 16000;
    quantize_value_to_range_4 = (arg_3 - (uint16)quantize_value_to_range_3) & 0x3FFF;
    if (value_3)
        quantize_value_to_range_4 = quantize_value_to_range_3;
    if (AT(uint8, arg_2, 30) != value_3 || ((quantize_value_to_range_4 - AT(uint32, arg_2, 20)) & 0x3FFFu) - 5 <= 0x3FF6) {
        AT(uint16, arg_2, 20) = quantize_value_to_range_4;
        AT(uint8, arg_2, 30) = value_3;
    }
    if (*(uint32 *)arg_2)
        quantize_value_to_range_5 = quantize_value_to_range(127, amount_3, AS(vec_f4, 0.0), AS(vec_f4, 1.0));
    else
        quantize_value_to_range_5 = 127;
    AT(uint8, arg_2, 31) = quantize_value_to_range_5;
    return (value_4 != 0) & (uint8)(quantize_value_to_range_5 != 0);
}

// Writes an entity's motion values into a compact bit-packed buffer.
int64 encode_animation_state(int64 arg_1, uint8 *text, uint32 arg_2) {
    int64 value_1, value_3, value_4, value_5, value_6, value_14, value_17, value_18, value_20, i, value_21, result, value_22, value_23;
    int64 value_24, value_26, value_27, value_28, value_29;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int value_2, value_10, value_12, value_15, value_16, value_19;
    char value_7;
    uint8 value_8, value_9, value_11, value_13;
    float amount_1;
    int128 wide_1, wide_2, wide_3;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16;
    uint32 value_25;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text_1;
    char *text_2;
    uint32 buffer_1[160];
    uint8 *pointer_3;

    value_1 = 0;
    value_25 = arg_2;
    pointer_3 = text;
    *(uint64 *)vector_16.m256_f32 = text;
    *(uint128 *)&vector_16.m256_f32[2] = online_look_block_241f00;
    *(uint64 *)&vector_16.m256_f32[6] = 0;
    memset(text, 0, 0x1E8u);
    transfer_packet_bits((int64 *)&vector_16, 3u, 3);
    serialize_vehicle_flags(&vector_16, arg_1);
    vector_1 = (Vec128)0x3F800000u;
    value_2 = AT(uint32, arg_1, 56);
    value_28 = arg_1;
    value_24 = arg_1 + 60;
    value_3 = value_2 & (uint32) ~(value_2 >> 31);
    value_23 = value_3;
    while (value_1 != value_3) {
        value_4 = value_24;
        value_5 = 0;
        value_6 = value_24 + 40 * value_1;
        while (value_1 != value_5) {
            if (*(uint32 *)value_4 == *(uint32 *)value_6 && AT(uint16, value_4, 20) == AT(uint16, value_6, 20)) {
                value_7 = AT(uint8, value_4, 30);
                if (value_7 == AT(uint8, value_6, 30) && AT(uint32, value_4, 4) == AT(uint32, value_6, 4) &&
                    AT(uint32, value_4, 8) == AT(uint32, value_6, 8) && AT(uint16, value_4, 12) == AT(uint16, value_6, 12) &&
                    AT(uint16, value_4, 14) == AT(uint16, value_6, 14) && AT(uint16, value_4, 16) == AT(uint16, value_6, 16)) {
                    goto LABEL_15;
                }
            }
            ++value_5;
            value_4 += 40;
        }
        value_7 = AT(uint8, value_6, 30);
        LOW32(value_5) = value_1;
    LABEL_15:
        buffer_1[value_1] = 0;
        *((uint8 *)&buffer_1[128] + value_1) = value_5;
        vector_2 = vector_1;
        value_8 = AT(uint8, value_6, 32);
        value_9 = AT(uint8, value_6, 33);
        value_10 = AT(uint8, value_6, 26);
        value_11 = AT(uint8, value_6, 34);
        value_12 = AT(uint8, value_6, 31);
        if (!value_7) {
            LOW32(value_29) = AT(uint8, value_6, 31);
            LOW8(value_26) = value_11;
            LOW8(value_27) = value_9;
            vector_2.m128_f32[0] = decode_time_offset_value(value_6, value_25);
            vector_3.m128_i32[0] = 1082130432;
            vector_3.m128_i32[1] = 1082130432;
            vector_3.m128_i32[2] = 1082130432;
            vector_3.m128_i32[3] = 1082130432;
            vector_4.m128_i32[0] = 1065353216;
            vector_4.m128_i32[1] = 1065353216;
            vector_4.m128_i32[2] = 1065353216;
            vector_4.m128_i32[3] = 1065353216;
            vector_1 = (Vec128)0x3F800000u;
            value_9 = value_27;
            value_11 = value_26;
            value_12 = value_29;
            value_3 = value_23;
            vector_2.m128_i32[0] = v_blendvps(vector_4, vector_3, v_cmpltss(vector_2, (Vec128)0x41F00000u)).m128_u32[0];
        }
        value_13 = value_9;
        if (value_8 > value_9)
            value_13 = value_8;
        if (value_13 <= value_11)
            value_13 = value_11;
        ++value_1;
        *(float *)&buffer_1[(uint32)value_5] =
            (float)(vector_2.m128_f32[0] * (float)((value_12 * value_13 + 1) * (value_10 + 1))) + *(float *)&buffer_1[(uint32)value_5];
    }
    value_26 = value_28 + 84;
    value_27 = value_28 + 60;
    while (1) {
        value_14 = 0;
        value_15 = -1;
        while (1) {
            value_16 = value_15;
            if ((value_2 & ~(value_2 >> 31)) == value_14)
                break;
            amount_1 = *(float *)&buffer_1[value_14];
            if (amount_1 > 0.0 && (value_15 < 0 || amount_1 > *(float *)&buffer_1[value_15]))
                value_15 = value_14;
            ++value_14;
        }
        if (value_15 < 0)
            break;
        vector_5 = vector_16;
        wide_1 = *(uint128 *)vector_16.m256_f32;
        value_17 = 40LL * (uint32)value_15;
        value_18 = value_24;
        buffer_1[value_15] = 0;
        value_29 = value_18 + value_17;
        *(uint128 *)vector_14.m256_f32 = wide_1;
        *(uint128 *)&vector_14.m256_f32[4] = *(uint128 *)&vector_5.m256_f32[4];
        if (AT(uint32, value_18, value_17)) {
            pointer_1 = (uint8 *)(value_26 + value_17);
            pointer_2 = (uint8 *)&buffer_1[128] + (uint32)value_15;
            value_19 = value_15;
            vector_13 = (Vec256)v256_pcmpeqd((Vec256)vector_5, (Vec256)vector_5);
            vector_12 = vector_13;
            vector_11 = vector_13;
            vector_10 = vector_13;
            vector_9 = vector_13;
            vector_8 = vector_13;
            vector_7 = vector_13;
            vector_6 = vector_13;
            while (value_2 > value_19) {
                if (value_15 == *pointer_2)
                    *((uint16 *)vector_6.m256_f32 + (*pointer_1 & 0x7F)) = value_19;
                ++value_19;
                ++pointer_2;
                pointer_1 += 40;
            }
            transfer_packet_bits((int64 *)&vector_16, 1u, 2);
            value_22 = AT(uint64, value_29, 32);
            wide_2 = AT(uint128, value_29, 16);
            *(uint128 *)vector_15.m256_f32 = *(uint128 *)value_29;
            *(uint128 *)&vector_15.m256_f32[4] = wide_2;
            serialize_vehicle_part_list(&vector_16, value_28, &vector_6, value_29);
        } else {
            value_20 = value_27 + value_17;
            text_1 = (char *)&buffer_1[128] + (uint32)value_15;
            for (i = 0; value_2 > value_16 + (int)i; ++i) {
                if (value_16 == (uint8)text_1[i]) {
                    wide_3 = AT(uint128, value_20, 16);
                    value_21 = value_29;
                    if (!i)
                        value_21 = 0;
                    *(uint128 *)vector_6.m256_f32 = *(uint128 *)value_20;
                    *(uint128 *)&vector_6.m256_f32[4] = wide_3;
                    *(uint64 *)vector_7.m256_f32 = AT(uint64, value_20, 32);
                    text_2 = text_1;
                    transfer_packet_bits((int64 *)&vector_16, (i == 0) ^ 3, 2);
                    serialize_vehicle_part_record(&vector_16, &vector_6, value_21);
                    text_1 = text_2;
                    value_2 = AT(uint32, value_28, 56);
                }
                value_20 += 40;
            }
        }
        if (LOW32(vector_16.m256_f32[5])) {
            vector_16 = vector_14;
            ++AT(uint32, online_message_queue, 5644);
        }
        value_2 = AT(uint32, value_28, 56);
    }
    LOW32(vector_16.m256_f32[3]) += 2;
    transfer_packet_bits((int64 *)&vector_16, 0, 2);
    result = (uint32)(LOW32(vector_16.m256_f32[2]) + 7) >> 3;
    pointer_3[LOW32(vector_16.m256_f32[2]) >> 3] &= ~(uint8)(-1 << (LOW8(vector_16.m256_f32[2]) & 7));
    return result;
}

// Maps a state byte at offset 12 to a code of 0, 1 or 2.
int64 map_state_to_code(int64 arg_1) {
    char value_1;
    uint32 value_2;
    bool value_3;
    int64 result;

    value_1 = AT(uint8, arg_1, 12);
    value_2 = 2 * (value_1 == 2);
    value_3 = value_1 == 0;
    result = 1;
    if (!value_3)
        return value_2;
    return result;
}

// Tests action flags to decide whether it applies.
int64 is_fight_action_allowed(uint32 *pointer_1, char arg_1) {
    int value_1;
    int64 result;

    value_1 = pointer_1[1];
    result = 0;
    if ((value_1 & 0x100) != 0) {
        if ((value_1 & 0x30000) != 0)
            return result;
        return (arg_1 & 0x20) == 0;
    }
    if ((value_1 & 0x30000) == 0 && (*pointer_1 & 0x1000000) != 0)
        return (arg_1 & 0x20) == 0;
    return result;
}

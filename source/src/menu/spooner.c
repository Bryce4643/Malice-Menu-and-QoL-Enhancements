// ============================================================================
//  Spooner
//  The object spooner: spawning, selecting, moving, attaching, undoing and
//  saving maps.
//
//  In this file:
//    Spooner Updates                              2
//    Spawning Objects                             36
//    Selecting And Moving                         32
//    Attaching And Dropping                       6
//    Object Properties                            20
//    Undo And Redo                                11
//    Entity Records                               24
//    Map Saving And Loading                       5
//    Helpers                                      10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Spooner Updates
// ============================================================================

extern Vec256 ymmword_2F2FD0;
extern Vec256 ymmword_2F2FB0;
extern _UNKNOWN loc_A;
extern Vec256 ymmword_2E0EA0;

// Loads, saves and unloads Spooner XML maps and spawns their entries.
char update_spooner_xml_maps(double amount_1) {
    int value_1, current_spawn_file_load_step, value_2, value_3, tracked_entity_slot, value_13, is_in_spawned_list_2,
        current_spawned_ped_first_mask, value_15, entity_5, entity_6, value_16, value_17, value_22;
    int value_23, tracked_entity_slot_2, value_24, value_26, is_ped_safe_to_use_2, value_29, current_current_vehicle_handle,
        tracked_entity_slot_3, value_31, value_32, current_current_vehicle_handle_2, current_scaled_bodyguard_mask, is_valid, scenario_type;
    int value_34, is_valid_2, value_38, is_valid_3, value_45, value_48, is_entity_vehicle_2, value_55, value_56, requested_ped, value_66,
        value_69, is_missing_part_code_2, value_72;
    int tracked_entity_slot_4, value_75, is_valid_4, value_82, value_95, player_position, current_spawn_file_load_step_2, value_100,
        value_101, value_102, value_104, current_spawn_queue_state_15, current_spawn_file_delete_step, current_spawn_file_operation;
    int current_spawn_file_delete_step_2, value_106, current_spawn_file_load_step_3, value_109, value_110, value_112, value_113, value_114,
        value_115, value_116, used_slot, value_121, value_122, used_slot_2;
    int model_info_type_hash, is_model_saveable_2, car_to_garage, value_133, tracked_entity_slot_6, value_135,
        current_protection_target_player, value_140, value_143, current_spawned_ped_first_mask_2, is_attached_to_listed_entity_2, value_160,
        value_165, value_170;
    int64 current_spawn_queue_state, current_spawn_file_list_data, value_4, current_spawn_queue_state_2, value_5, entity, model_hash,
        value_6, value_7, value_8, value_9, value_10, value_11, value_12;
    int64 entity_2, entity_3, current_spawn_queue_state_3, entity_4, i, game_global_pointer, value_18, value_19, value_20, entity_7,
        current_spawn_queue_state_4, value_27, value_28, spawned_entity_state;
    int64 spawned_entity_state_2, value_33, model_hash_2, current_spawn_queue_state_5, current_captured_outfit_buffer, value_36, value_37,
        game_global_pointer_3, value_40, value_42, ped_vehicle, current_spawn_queue_state_6, current_spawn_queue_state_7, value_46;
    int64 current_spawn_queue_state_8, entity_10, current_spawn_queue_state_10, m, value_57, current_spawn_queue_state_11,
        current_bodyguard_handles, value_59, value_62, current_garage_file_io_request, value_63, n, current_spawn_queue_state_12, value_71;
    int64 value_73, current_current_vehicle_handle_5, model_hash_3, current_spawn_queue_state_13, k, value_76, spawned_entity_slot,
        value_77, value_78, value_79, current_spawn_queue_state_14, value_85, value_86, value_87;
    int64 model_hash_4, entity_15, value_90, attach_entity_to_target_2, spawned_entity_state_3, spawned_entity_state_4,
        current_current_vehicle_handle_6, current_current_vehicle_handle_7, value_93, entity_16, model_hash_5,
        current_spawn_file_list_data_2, value_107, current_spawn_queue_state_16;
    int64 current_spawn_queue_state_17, current_spawn_queue_state_18, current_spawn_file_list_data_4, current_outfit_config_data, value_118,
        value_119, value_120, value_123, current_garage_file_buffer, current_garage_file_io_request_2, current_garage_file_io_request_3,
        current_garage_file_io_request_4, vehicle_model_info, entity_17;
    int64 value_126, value_127, current_captured_outfit_buffer_2, current_spawn_queue_state_19, value_131, current_spawn_file_list_data_7,
        value_132, value_134, current_outfit_config_data_2, mm, value_137, value_138, current_favorite_vehicle_list, value_141;
    int64 value_142, value_144, value_145, nn, entity_18, value_146, value_147, value_148, tracked_entity_slot_7, value_149,
        current_spawned_entity_handles, value_150, tracked_entity_slot_8, value_151;
    int64 value_153, value_155, current_spawn_file_list_data_8, value_156, value_158, value_161, value_162, value_163, value_164, text_33,
        loader_file_channel, value_166, value_167, entity_19;
    int64 current_current_vehicle_handle_8, entity_20, current_spawn_queue_state_21;
    uint64 ii, value_41, j, value_47, entity_11, value_53, value_65, value_67, value_70, current_saved_list_header, value_96, jj, kk,
        value_128;
    uint64 value_129, value_136, i1, value_152, value_154, value_157, value_169;
    int is_same_handle_2, is_same_handle_3, is_ped_mission_population_2, is_same_handle_4, is_same_handle_5, is_same_handle_6;
    uint32 value_14, value_25, value_35, value_39, value_50, value_51, value_60, queue_object_spawn_2, value_83, clamp_size_percent_2,
        value_91, value_92, value_99, value_103;
    uint32 value_125, current_spawn_queue_state_20, value_168, current_spawn_file_load_step_5;
    char value_21, value_58, value_61, value_74, value_80, value_81, value_84, value_89, value_94, value_124, value_159, value_171;
    bool value_30, value_43, value_44, value_68, value_88, two_list_entries, value_97, are_handles_equal_1bfc0d_2, value_98, value_105,
        value_108, value_111;
    Vec128 vector_1;
    uint8 value_49, value_52, entity_12, value_54, value_64, value_117;
    Vec128 vector_2, vector_4, vector_5;
    int128 current_current_vehicle_handle_3, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, model_hash_6,
        model_hash_7, model_hash_8;
    Vec256 vector_3;
    uint16 clamp_size_percent_3, current_spawn_file_load_step_4, value_130;
    int16 value_139;
    int to_option_index;
    Vec256 model_hash_9;
    float amount_2;
    uint32 *pointer_1;
    char *text_1;
    int64 *pointer_2;
    char *text;
    char *text_2;
    int128 *pointer_3;
    int64 *pointer_4;
    uint32 *entity_8;
    int128 *pointer_5;
    uint32 *pointer_6;
    uint32 *game_global_pointer_2;
    int128 *entity_9;
    uint8 *pointer_7;
    uint8 *text_3;
    uint32 *current_spawn_queue_state_9;
    uint8 *text_4;
    uint32 *pointer_8;
    uint64 *pointer_9;
    uint64 *pointer_10;
    uint64 *current_local_player_slot_table;
    uint64 *current_current_vehicle_handle_4;
    char *text_5;
    char *text_6;
    int64 *pointer_11;
    int64 *pointer_12;
    int64 *entity_13;
    uint64 *pointer_13;
    int128 *pointer_14;
    int128 *tracked_entity_slot_5;
    int64 *entity_14;
    uint128 *pointer_15;
    uint8 *text_7;
    uint8 *text_8;
    Vec256 *pointer_16;
    char *text_9;
    uint8 *text_10;
    char *text_11;
    uint8 *text_12;
    char *text_13;
    uint8 *text_14;
    char *text_15;
    uint8 *text_16;
    char *text_17;
    uint8 *text_18;
    uint32 *current_spawn_file_list_data_3;
    const char *text_19;
    char *text_20;
    uint8 *text_21;
    uint32 *pointer_17;
    char *text_22;
    char *text_23;
    uint8 *text_24;
    char *text_25;
    uint8 *text_26;
    uint8 *text_27;
    uint8 *text_28;
    uint8 *pointer_18;
    uint128 *current_spawn_file_list_data_5;
    char *text_29;
    uint8 *append_string_2;
    uint128 *current_spawn_file_list_data_6;
    uint128 *pointer_19;
    uint32 *pointer_20;
    char *text_30;
    uint32 *pointer_21;
    uint8 *text_31;
    uint8 *text_32;
    uint64 *current_spawned_ped_handles;
    int16 *current_spawned_ped_slot_ids;
    int64 *pointer_22;
    char *catalog_entry_name;
    int64 *pointer_23;
    uint64 *spawned_entity_slot_2;
    int64 *tracked_entity_slot_9;
    uint64 *pointer_24;
    uint64 *tracked_entity_slot_10;
    int128 *tracked_entity_slot_11;
    int64 *spawned_entity_slot_3;

    // Never set in the original either: leftovers of the registers.
    value_28 = 0;
    value_36 = 0;
    value_37 = 0;
    loader_file_channel = get_loader_file_channel();
    current_spawn_file_load_step = spawn_file_load_step;
    text_33 = 0x3F80000000000000LL;
    value_2 = AT(uint32, spawn_queue_state, 12076);
    if (!(value_2 | *(uint32 *)spawn_queue_state) || !spawn_file_list_data || !(uint32)get_player_position(&model_hash_7, &model_hash_6))
        goto LABEL_407;
    current_spawn_queue_state = spawn_queue_state;
    value_3 = *(uint32 *)spawn_queue_state;
    if (!*(uint32 *)spawn_queue_state) {
        value_6 = spawn_queue_state + 696;
        value_7 = 0;
        while (1) {
            value_7 -= 1264;
            if (value_7 == -11376)
                break;
            value_8 = value_6 + 1264;
            value_111 = AT(uint32, value_6, 1264) == value_2;
            value_6 += 1264;
            if (value_111) {
                value_9 = AT(uint32, value_8, 36);
                value_10 = -value_7;
                LOW32(tracked_entity_slot_11) = value_2;
                current_spawn_queue_state_21 = spawn_queue_state;
                current_spawn_file_load_step_5 = current_spawn_file_load_step;
                tracked_entity_slot_10 = (uint64 *)value_8;
                entity_20 = 0;
                LOW32(entity_19) = 0;
                while (1) {
                    value_11 = value_10 + value_9 + 1888;
                    value_12 = value_10 + 16 * value_9;
                    do {
                        if ((int)value_9 <= 0) {
                            value_15 = entity_19;
                            if ((uint32)entity_19) {
                                current_spawn_file_load_step = current_spawn_file_load_step_5;
                                entity_5 = entity_20;
                                text = "Still in use:";
                                text_2 = "Leave the vehicle or release protected entities, then unload again";
                                entity_6 = entity_19;
                            } else {
                                text = "Map unloaded:";
                                text_2 = "Spooner map unloaded";
                                *(uint32 *)tracked_entity_slot_10 = 0;
                                entity_5 = entity_20;
                                current_spawn_file_load_step = current_spawn_file_load_step_5;
                                entity_6 = entity_20;
                            }
                            text_7 = translate_text(text);
                            set_spawn_status_text(&spawn_file_status_text, text_7, entity_6);
                            text_8 = translate_text(text_2);
                            set_game_text_translated(text_8);
                            write_log_line("sx: unload %d removed %d kept %d", (uint32)tracked_entity_slot_11, entity_5, value_15);
                            ++game_native_call_count;
                            current_spawn_queue_state = spawn_queue_state;
                            goto LABEL_406;
                        }
                        --value_9;
                        entity_2 = get_entity_from_handle((uint64 *)(current_spawn_queue_state_21 + value_12 + 720));
                        --value_11;
                        value_12 -= 16;
                    } while (!entity_2);
                    entity_3 = entity_2;
                    LOW32(model_hash_8) = 0;
                    spawned_entity_slot_3 = (int64 *)(current_spawn_queue_state_21 + value_12 + 736);
                    tracked_entity_slot = find_tracked_entity_slot(spawned_entity_slot_3, (uint32 *)&model_hash_8);
                    current_spawn_queue_state_3 = current_spawn_queue_state_21;
                    value_13 = AT(uint8, current_spawn_queue_state_21, value_11);
                    if (value_13 == 1) {
                        if (AT(uint8, entity_3, 48) != 3)
                            goto LABEL_53;
                        if (tracked_entity_slot < 0)
                            goto LABEL_53;
                        if ((uint32)model_hash_8 != 2)
                            goto LABEL_53;
                        LOW32(current_current_vehicle_handle_8) = tracked_entity_slot;
                        is_same_handle_3 = is_same_handle(spawned_entity_slot_3, &model_hash_7);
                        current_spawn_queue_state_3 = current_spawn_queue_state_21;
                        if (is_same_handle_3)
                            goto LABEL_53;
                        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
                        current_spawn_queue_state_3 = current_spawn_queue_state_21;
                        if (entity_3 == game_global_pointer)
                            goto LABEL_53;
                        current_spawned_ped_first_mask = spawned_ped_first_mask;
                        if (_bittest(&current_spawned_ped_first_mask, current_current_vehicle_handle_8))
                            goto LABEL_53;
                        remove_spawned_peds_by_mask(1 << current_current_vehicle_handle_8);
                    LABEL_65:
                        amount_1 = 0.0;
                        *(uint128 *)(current_spawn_queue_state_21 + value_12 + 736) = 0u;
                        entity_20 = (uint32)(entity_20 + 1);
                    } else {
                        if (value_13 == 3) {
                            if (AT(uint8, entity_3, 48) == 4 && tracked_entity_slot >= 0 && (uint32)model_hash_8 == 1) {
                                LOW32(current_current_vehicle_handle_8) = tracked_entity_slot;
                                is_in_spawned_list_2 = is_in_spawned_list(spawned_entity_slot_3);
                                current_spawn_queue_state_3 = current_spawn_queue_state_21;
                                if (!is_in_spawned_list_2) {
                                    entity_4 = entity_3;
                                    value_14 = current_current_vehicle_handle_8;
                                    release_entity_scale_slots(entity_4);
                                    delete_tracked_entity((uint64 *)(spawned_entity_handles + 16LL * value_14), 4u);
                                    goto LABEL_65;
                                }
                            }
                        LABEL_53:
                            LOW8(value_13) = AT(uint8, current_spawn_queue_state_3, value_11);
                        }
                        if ((uint8)value_13 == 2 && AT(uint8, entity_3, 48) == 2) {
                            *(uint128 *)model_hash_9.m256_f32 = *(uint128 *)(current_spawn_queue_state_3 + value_12 + 736);
                            if ((uint32)delete_entity_by_handle_15446a(&model_hash_9, &model_hash_7)) {
                                for (i = 0; i != 8; ++i) {
                                    if (is_same_handle(spawned_entity_slot_3, &spawned_ped_handles[i]))
                                        spawned_ped_handles[i] = 0u;
                                }
                                if (is_same_handle(spawned_entity_slot_3, &current_vehicle_handle)) {
                                    int_2e34b0 = 0;
                                    int_2e34b4 = 0;
                                    current_vehicle_handle = 0u;
                                }
                                goto LABEL_65;
                            }
                        }
                        LOW32(entity_19) = entity_19 + 1;
                    }
                }
            }
        }
    LABEL_406:
        AT(uint32, current_spawn_queue_state, 12076) = 0;
        goto LABEL_407;
    }
    current_spawn_file_list_data = spawn_file_list_data;
    if (!value_2 || (pointer_1 = *(uint32 **)(spawn_queue_state + 1288)) == 0 || (LOW8(value_1) = 1, *pointer_1 != value_2)) {
        if (menu_frame_counter - AT(uint32, spawn_queue_state, 16) < 0)
            goto LABEL_407;
        value_1 = 0;
    }
    current_spawn_queue_state_21 = spawn_file_list_data;
    if (value_3 == 2) {
        pointer_3 = (int128 *)(spawn_file_list_data + 19784);
        current_spawn_file_load_step_5 = current_spawn_file_load_step;
        pointer_24 = (uint64 *)(spawn_file_list_data + 26696);
        value_16 = AT(uint32, spawn_queue_state, 1264);
        value_170 = 3;
        tracked_entity_slot_11 = (int128 *)(spawn_file_list_data + 19784);
        while (1) {
            if (value_16 >= AT(uint32, current_spawn_file_list_data, 19752)) {
            LABEL_202:
                if (AT(uint32, current_spawn_queue_state, 1272)) {
                    poll_pending_map_load();
                    current_spawn_queue_state = spawn_queue_state;
                }
                current_spawn_file_load_step = current_spawn_file_load_step_5;
                if (AT(uint32, current_spawn_queue_state, 1276) && !integrity_block_frame &&
                    !AT(uint32, current_spawn_queue_state, 12076)) {
                    text_3 = translate_text("Some scenarios could not be confirmed. IDs kept in XML.");
                    set_game_text_translated(text_3);
                    current_spawn_queue_state = spawn_queue_state;
                }
                goto LABEL_208;
            }
            if (!AT(uint32, current_spawn_queue_state, 1268) && AT(uint64, current_spawn_queue_state, 1288)) {
                value_17 = AT(uint32, current_spawn_queue_state, 12076);
                current_spawn_queue_state = spawn_queue_state;
                if (value_17 == **(uint32 **)(spawn_queue_state + 1288))
                    goto LABEL_202;
                value_16 = AT(uint32, spawn_queue_state, 1264);
            }
            value_18 = 6LL * value_16;
            value_19 = 16LL * value_16;
            pointer_4 = (int64 *)(current_spawn_queue_state + value_19 + 40);
            value_20 = WORD5(pointer_3[value_18 + 3]);
            if (*(uint8 *)(current_spawn_queue_state + value_16 + 1192) == 2) {
                entity_7 = get_entity_from_handle((uint64 *)(current_spawn_queue_state + value_19 + 40));
                current_spawn_queue_state = spawn_queue_state;
                entity_8 = (uint32 *)entity_7;
            } else {
                entity_8 = 0;
            }
            pointer_5 = &pointer_3[value_18];
            value_21 = *((uint8 *)pointer_5 + 67);
            value_22 = menu_frame_counter - AT(uint32, current_spawn_queue_state, 1280);
            LOW32(value_169) = 0;
            LOW32(spawned_entity_slot_3) = value_22;
            value_23 = -1;
            entity_19 = (int64)entity_8;
            if (entity_8) {
                current_spawn_queue_state_4 = current_spawn_queue_state;
                tracked_entity_slot_2 = find_tracked_entity_slot(pointer_4, (uint32 *)&value_169);
                current_spawn_queue_state = current_spawn_queue_state_4;
                value_23 = tracked_entity_slot_2;
            }
            value_24 = *((uint16 *)pointer_5 + 30);
            entity_20 = (int64)pointer_4;
            value_25 = 2 * (value_21 & 1);
            value_26 = value_24 + ~value_25;
            current_spawn_file_list_data = current_spawn_queue_state_21;
            if (*((uint8 *)pointer_5 + 62) == 1) {
                value_27 = *(uint32 *)(current_spawn_queue_state_21 + 4LL * AT(int, current_spawn_queue_state, 1264) + 34888);
                if (((uint16)value_24 || (uint32)value_27 != 0 || *((uint8 *)pointer_5 + 68) != 0) && value_23 >= 0 &&
                    (uint32)value_169 == 2) {
                    LOW32(tracked_entity_slot_10) = value_23;
                    LOW32(value_166) = (value_24 + ~(2 * (value_21 & 1))) / 2;
                    current_current_vehicle_handle_8 = value_27;
                    is_ped_safe_to_use_2 = is_ped_safe_to_use(entity_19);
                    current_spawn_queue_state = spawn_queue_state;
                    value_29 = AT(uint32, spawn_queue_state, 1268);
                    if (is_ped_safe_to_use_2) {
                        pointer_6 = (uint32 *)pointer_24 + value_20;
                        if (value_29) {
                            current_spawn_file_list_data = current_spawn_queue_state_21;
                            current_current_vehicle_handle = current_current_vehicle_handle_8;
                            tracked_entity_slot_3 = (int)tracked_entity_slot_10;
                        } else {
                            if (*((uint8 *)pointer_5 + 68)) {
                                if ((uint32)get_player_position((int128 *)&model_hash_9, &model_hash_8)) {
                                    spawned_entity_state = get_spawned_entity_state(2, (int)tracked_entity_slot_10, (int64 *)entity_20, 1);
                                    set_guard_combat_mode(spawned_entity_state, &model_hash_9, *((uint8 *)pointer_5 + 68));
                                }
                                current_spawn_queue_state = spawn_queue_state;
                                value_30 = AT(uint32, spawn_queue_state, 1268) == 0;
                            } else {
                                value_30 = 1;
                            }
                            current_spawn_file_list_data = current_spawn_queue_state_21;
                            current_current_vehicle_handle = current_current_vehicle_handle_8;
                            tracked_entity_slot_3 = (int)tracked_entity_slot_10;
                            if (value_30 && value_26 >= 2) {
                                if (DWORD1(outfits_block_2d1528) || (uint32)outfit_change_busy_state || (uint32)model_change_stage ||
                                    pending_character_swap_steps || soft_swap_stage || soft_swap_reload_stage || soft_swap_wait_stage ||
                                    outfit_apply_stage || menu_command_code | outfit_file_request) {
                                    if ((uint32)spawned_entity_slot_3 < 0x258)
                                        goto LABEL_714;
                                    write_log_line("sx: entry %d: outfits busy, its outfit left out",
                                                   (uint32)(AT(uint32, current_spawn_queue_state, 1264) + 1), value_28,
                                                   current_current_vehicle_handle_8, amount_1);
                                } else {
                                    current_captured_outfit_buffer = captured_outfit_buffer;
                                    *(uint64 *)captured_outfit_buffer = *(uint64 *)pointer_5;
                                    AT(uint32, current_captured_outfit_buffer, 12) = pointer_6[value_25];
                                    value_35 = value_166;
                                    AT(uint16, current_captured_outfit_buffer, 10) = value_166;
                                    AT(uint16, current_captured_outfit_buffer, 8) = 0;
                                    memcpy((uint128 *)(current_captured_outfit_buffer + 16), (char *)&pointer_6[value_25 + 1],
                                           8LL * value_35);
                                    if ((uint32)spawned_entity_slot_3 <= 0x12B && !(uint32)submit_appearance_request(31, entity_20))
                                        goto LABEL_714;
                                    if (is_model_of_protagonist(entity_20, *(uint64 *)pointer_5) &&
                                        (uint32)apply_outfit_to_ped(entity_20, 31)) {
                                        LOW32(kept_look_state) = 1;
                                        data_2d1654 = 31;
                                        value_170 = 1;
                                        current_spawn_queue_state_19 = spawn_queue_state;
                                        goto LABEL_713;
                                    }
                                    write_log_line("sx: entry %d: outfit not applied", (uint32)(AT(uint32, spawn_queue_state, 1264) + 1),
                                                   value_36, value_37, amount_1);
                                }
                                tracked_entity_slot_3 = (int)tracked_entity_slot_10;
                                current_current_vehicle_handle = current_current_vehicle_handle_8;
                                current_spawn_file_list_data = current_spawn_queue_state_21;
                                current_spawn_queue_state = spawn_queue_state;
                            }
                        }
                        value_31 = AT(uint32, current_spawn_queue_state, 1268);
                        if (value_31 == 1 && HIGH32(outfit_apply_stage) && (uint32)spawned_entity_slot_3 < 0x384)
                            goto LABEL_714;
                        if (value_31 <= 1) {
                            AT(uint32, current_spawn_queue_state, 1268) = 2;
                            LOW32(spawned_entity_slot_3) = 0;
                            AT(uint32, current_spawn_queue_state, 1280) = menu_frame_counter;
                            value_31 = 2;
                        }
                        if ((value_21 & 1) == 0 && current_current_vehicle_handle) {
                            if (integrity_block_frame)
                                goto LABEL_202;
                            if (AT(uint64, current_spawn_queue_state, 1288)) {
                                value_32 = AT(uint32, current_spawn_queue_state, 12076);
                                current_spawn_queue_state = spawn_queue_state;
                                if (value_32 == **(uint32 **)(spawn_queue_state + 1288))
                                    goto LABEL_202;
                            }
                            spawned_entity_state_2 = get_spawned_entity_state(2, tracked_entity_slot_3, (int64 *)entity_20, 0);
                            current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                            if (spawned_entity_state_2) {
                                if (AT(uint32, spawned_entity_state_2, 76) == (uint32)current_current_vehicle_handle_8 &&
                                    !AT(uint8, spawned_entity_state_2, 62) && !AT(uint8, spawned_entity_state_2, 58) &&
                                    *((uint8 *)pointer_5 + 66) == 0xFF && (*((uint8 *)pointer_5 + 63) & 1) == 0) {
                                    current_scaled_bodyguard_mask = scaled_bodyguard_mask;
                                    if (!_bittest(&current_scaled_bodyguard_mask, (uint32)tracked_entity_slot_10) &&
                                        AT(uint8, entity_19, 48) == 3) {
                                        game_global_pointer_2 = (uint32 *)read_game_global_pointer(GAME_E0DBCB0);
                                        current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                        if ((uint32 *)entity_19 != game_global_pointer_2) {
                                            value_33 = AT(uint64, entity_19, 32);
                                            is_valid = is_valid_pointer(value_33);
                                            current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                            if (is_valid) {
                                                if (AT(uint32, value_33, 612) == -156825994) {
                                                    model_hash_2 = get_model_hash_by_handle((uint64 *)entity_20);
                                                    current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                                    if (model_hash_2 == *(uint64 *)pointer_5) {
                                                        is_ped_mission_population_2 = is_ped_mission_population(entity_19);
                                                        current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                                        if (!is_ped_mission_population_2) {
                                                            if (AT(uint32, spawn_queue_state, 1268) == 4) {
                                                                if ((uint32)spawned_entity_slot_3 < 4 ||
                                                                    ((uint8)spawned_entity_slot_3 & 3) != 0 ||
                                                                    (call_native_int(NATIVE_IS_PED_USING_ANY_SCENARIO, (int128 *)entity_20,
                                                                                     3, 0, 0, 0) &
                                                                     1) == 0 ||
                                                                    (scenario_type =
                                                                         call_native_int(NATIVE_GET_SCENARIO_TYPE_OF_POINT_PED_IS_USING,
                                                                                         (int128 *)entity_20, 2, 0, 0, 0),
                                                                     (uint32)current_current_vehicle_handle_8 != scenario_type)) {
                                                                    value_43 = (uint32)spawned_entity_slot_3 < 0x3C;
                                                                LABEL_168:
                                                                    value_38 = value_43 - 1;
                                                                    goto LABEL_169;
                                                                }
                                                                current_spawn_queue_state_5 = spawn_queue_state;
                                                                value_34 = 1;
                                                                current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                                            LABEL_171:
                                                                write_log_line("sx: entry %d: scenario %x, confirmed %d",
                                                                               AT(uint32, current_spawn_queue_state_5, 1264) + 1,
                                                                               current_current_vehicle_handle_2, value_34);
                                                            LABEL_172:
                                                                current_spawn_file_list_data = current_spawn_queue_state_21;
                                                                goto LABEL_173;
                                                            }
                                                            if ((uint32)spawned_entity_slot_3 < 2 || !has_free_task_slots()) {
                                                                value_43 = (uint32)spawned_entity_slot_3 < 0x5A;
                                                                goto LABEL_168;
                                                            }
                                                            game_global_pointer_3 = read_game_global_pointer(GAME_E090BF0);
                                                            is_valid_2 = is_valid_pointer(game_global_pointer_3);
                                                            value_38 = -1;
                                                            if ((uint32)current_current_vehicle_handle_8 != 1820677559) {
                                                                if (is_valid_2) {
                                                                    value_39 = AT(uint32, game_global_pointer_3, 12);
                                                                    value_40 = AT(uint64, game_global_pointer_3, 16);
                                                                    is_valid_3 = is_valid_pointer(value_40);
                                                                    value_38 = -1;
                                                                    if (is_valid_3 != 0 && value_39 < 0x2001) {
                                                                        value_41 = value_39;
                                                                        for (j = 1;; ++j) {
                                                                            if (j >= value_41) {
                                                                                value_38 = -1;
                                                                                goto LABEL_169;
                                                                            }
                                                                            value_42 = *(uint64 *)(value_40 + 8 * j);
                                                                            if ((uint32)is_valid_pointer(value_42)) {
                                                                                if (AT(uint32, value_42, 8) ==
                                                                                    (uint32)current_current_vehicle_handle_8)
                                                                                    break;
                                                                            }
                                                                        }
                                                                        ped_vehicle = get_ped_vehicle((int128 *)entity_20, &model_hash_9);
                                                                        value_38 = -1;
                                                                        if (!ped_vehicle) {
                                                                            entity_9 = (int128 *)entity_20;
                                                                            call_native_vector_result(NATIVE_GET_ENTITY_COORDS,
                                                                                                      (int128 *)entity_20, 1,
                                                                                                      &model_hash_8);
                                                                            *(uint64 *)&amount_1 = (uint32)model_hash_8;
                                                                            create_explosion_at(entity_9, current_current_vehicle_handle_8,
                                                                                                *(float *)&model_hash_8,
                                                                                                *((float *)&model_hash_8 + 1),
                                                                                                *((float *)&model_hash_8 + 2),
                                                                                                0.017453292 * *((float *)pointer_5 + 7));
                                                                            current_spawn_queue_state_6 = spawn_queue_state;
                                                                            AT(uint32, spawn_queue_state, 1268) = 4;
                                                                            AT(uint32, current_spawn_queue_state_6, 1280) =
                                                                                menu_frame_counter;
                                                                            value_38 = 0;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        LABEL_169:
                                                            current_current_vehicle_handle_2 = current_current_vehicle_handle_8;
                                                            if (!value_38)
                                                                goto LABEL_714;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            current_spawn_queue_state_5 = spawn_queue_state;
                            value_34 = 0;
                            ++AT(uint32, spawn_queue_state, 1276);
                            goto LABEL_171;
                        }
                        if ((value_21 & 1) != 0) {
                            if (((animation_request_state & 0xFFFFFFFD) == 1 ||
                                 value_31 == 3 && (uint32)animation_request_state == 2 && int_2e2d7c <= 1 && int_2e2d78 <= 10) &&
                                (uint32)spawned_entity_slot_3 < 0x258) {
                                goto LABEL_714;
                            }
                            if (value_31 == 2) {
                                if ((uint32)call_native_one_argument(NATIVE_DOES_ANIM_DICT_EXIST, *pointer_6)) {
                                    poll_pending_map_load();
                                    request_animation_play(*pointer_6, pointer_6[1], 0, 5, (*((uint8 *)pointer_5 + 67) >> 1) & 1, 0);
                                    LOW32(animation_target_selection) = (uint32)tracked_entity_slot_10 + 1;
                                    animation_play_variant = ((*((uint8 *)pointer_5 + 67) >> 2) & 3) + 1;
                                    current_spawn_queue_state_19 = spawn_queue_state;
                                    AT(uint32, spawn_queue_state, 1272) = 1;
                                LABEL_713:
                                    AT(uint32, current_spawn_queue_state_19, 1268) = value_170;
                                    AT(uint32, current_spawn_queue_state_19, 1280) = menu_frame_counter;
                                LABEL_714:
                                    current_spawn_file_load_step = current_spawn_file_load_step_5;
                                    goto LABEL_407;
                                }
                                current_spawn_file_list_data = current_spawn_queue_state_21;
                                if (AT(uint32, spawn_queue_state, 1268) == 2) {
                                    write_log_line("sx: entry %d: animation dictionary %x is not in this game",
                                                   AT(uint32, spawn_queue_state, 1264) + 1, *pointer_6);
                                    goto LABEL_172;
                                }
                            }
                        }
                    } else {
                        current_spawn_file_list_data = current_spawn_queue_state_21;
                        if (!value_29 && (uint32)spawned_entity_slot_3 < 0x12C)
                            goto LABEL_714;
                    }
                }
            }
        LABEL_173:
            current_spawn_queue_state = spawn_queue_state;
            value_16 = AT(uint32, spawn_queue_state, 1264) + 1;
            AT(uint32, spawn_queue_state, 1264) = value_16;
            AT(uint32, current_spawn_queue_state, 1268) = 0;
            pointer_3 = tracked_entity_slot_11;
            AT(uint32, current_spawn_queue_state, 1280) = menu_frame_counter;
        }
    }
    if (value_3 != 3) {
        get_player_facing_direction(&text_33);
        vector_1.m128_i32[0] = 1082130432;
        vector_1.m128_i32[1] = 1082130432;
        vector_1.m128_i32[2] = 1082130432;
        vector_1.m128_i32[3] = 1082130432;
        current_spawn_queue_state_7 = current_spawn_queue_state_21;
        value_44 = 1;
        value_45 = 0;
        LOW32(value_166) = value_1;
        current_spawn_file_load_step_5 = current_spawn_file_load_step;
        value_169 = v_fmadd213ps(vector_1, (Vec128)(uint64)text_33, (Vec128)(uint64)model_hash_6).m128_u64[0];
        amount_2 = *((float *)&model_hash_6 + 2) + -0.89999998;
        if ((uint8)value_1)
            goto LABEL_213;
        value_46 = 40;
        pointer_7 = (uint8 *)(current_spawn_queue_state_21 + 19849);
        value_47 = 0;
        LOW32(entity_19) = 0;
        LOW32(spawned_entity_slot_3) = 0;
        tracked_entity_slot_10 = (uint64 *)(current_spawn_queue_state_21 + 26696);
        LOW32(entity_20) = menu_frame_counter;
        LOW32(tracked_entity_slot_11) = AT(uint32, spawn_queue_state, 16);
        while (1) {
            if (value_47 >= AT(uint32, current_spawn_queue_state_7, 19752)) {
                current_spawn_file_load_step = current_spawn_file_load_step_5;
                value_45 = (int)spawned_entity_slot_3;
                value_44 = (uint32)(entity_20 - (uint32)tracked_entity_slot_11) >= 0x708;
            LABEL_213:
                entity_12 = !value_44;
                value_53 = 0;
                entity_19 = current_spawn_queue_state_7 + 19784;
                tracked_entity_slot_10 = (uint64 *)(current_spawn_queue_state_7 + 26696);
                LOW8(entity_20) = entity_12;
                vector_2.m128i_i32[0] = AT(uint32, spawn_parent_table, 216);
                vector_2.m128i_i32[1] = *(uint32 *)spawn_parent_table;
                vector_2.m128i_i32[2] = AT(uint32, spawn_parent_table, 432);
                vector_2.m128i_i32[3] = AT(uint32, spawn_parent_table, 648);
                *(Vec128 *)&amount_1 = v_pcmpeqd(vector_2, (Vec128)0);
                LOW32(tracked_entity_slot_11) = __popcnt(mm_movemask_ps(*(Vec128 *)&amount_1));
                while (2) {
                    current_spawn_queue_state_10 = spawn_queue_state;
                    if (*(uint32 *)spawn_queue_state != 1 || value_53 >= AT(uint32, current_spawn_queue_state_7, 19752)) {
                        if (value_45)
                            goto LABEL_407;
                        value_71 = current_spawn_queue_state_7 + 19828;
                        pointer_11 = 0;
                        value_72 = 0;
                        value_170 = 0;
                        amount_1 = *(double *)&model_hash_7;
                        vector_5 = v_pbroadcastb((Vec128)1u);
                        wide_10 = model_hash_7;
                        while (2) {
                            if ((uint64)pointer_11 >= AT(uint32, current_spawn_queue_state_7, 19752)) {
                                current_spawn_queue_state_16 = spawn_queue_state;
                                if ((uint8)value_166) {
                                    *(uint32 *)spawn_queue_state = 0;
                                } else {
                                    pointer_17 = *(uint32 **)(spawn_queue_state + 1288);
                                    value_112 = value_72;
                                    if (pointer_17 && !pointer_17[9])
                                        *pointer_17 = 0;
                                    value_113 = AT(uint32, current_spawn_queue_state_16, 4);
                                    value_114 = value_170;
                                    if (value_113 == 5 && (AT(uint8, current_spawn_queue_state_7, 19756) & 1) != 0) {
                                        is_protection_detail_enabled = 1;
                                        value_115 = 100;
                                        if (AT(uint32, current_spawn_queue_state_7, 19764) < 0x64u)
                                            value_115 = AT(uint32, current_spawn_queue_state_7, 19764);
                                        protection_target_player = value_115;
                                    }
                                    current_spawn_queue_state_17 = current_spawn_queue_state_7;
                                    write_log_line("sx: kind %d loaded: %d there, %d not (+%d left out by the helper)", value_113,
                                                   value_170, value_112, AT(uint32, current_spawn_queue_state_7, 19760));
                                    if (value_112) {
                                        text_22 = "spawned, some left out (menu.log, loader.log):";
                                    } else {
                                        text_22 = "spawned, some left out (menu.log, loader.log):";
                                        if (!AT(uint32, current_spawn_queue_state_17, 19760))
                                            text_22 = "spawned:";
                                    }
                                    text_27 = translate_text(text_22);
                                    set_spawn_status_text(&spawn_file_status_text, text_27, value_114);
                                    if (value_114) {
                                        play_ui_sound(3);
                                    } else {
                                        text_28 = translate_text("Nothing from the file could be spawned");
                                        show_refusal_message(text_28);
                                    }
                                    current_spawn_queue_state_18 = spawn_queue_state;
                                    if (*(uint32 *)spawn_queue_state != 3)
                                        *(uint32 *)spawn_queue_state = 2;
                                    AT(uint32, current_spawn_queue_state_18, 1272) = 0;
                                    AT(uint64, current_spawn_queue_state_18, 1264) = 0;
                                    AT(uint32, current_spawn_queue_state_18, 1280) = menu_frame_counter;
                                    ++game_native_call_count;
                                }
                                goto LABEL_407;
                            }
                            value_73 = value_71;
                            if (*((uint8 *)pointer_11 + spawn_queue_state + 1192) == 2) {
                                spawned_entity_slot_3 = pointer_11;
                                pointer_12 = (int64 *)(spawn_queue_state + 16LL * (uint64)pointer_11 + 40);
                                entity_13 = (int64 *)get_entity_from_handle(pointer_12);
                                pointer_11 = spawned_entity_slot_3;
                                value_168 = 0;
                                if (entity_13) {
                                    current_current_vehicle_handle_5 = entity_19 + 96LL * (uint64)spawned_entity_slot_3;
                                    entity_20 = (int64)entity_13;
                                    tracked_entity_slot_4 = find_tracked_entity_slot(pointer_12, &value_168);
                                    value_74 = AT(uint8, current_current_vehicle_handle_5, 62);
                                    LOW32(tracked_entity_slot_10) = tracked_entity_slot_4;
                                    value_111 = value_74 == 1;
                                    value_75 = 2 * (value_74 != 2) + 2;
                                    if (value_111)
                                        value_75 = 3;
                                    value_111 = value_75 == AT(uint8, entity_20, 48);
                                    pointer_11 = spawned_entity_slot_3;
                                    if (value_111) {
                                        is_valid_4 = is_valid_pointer(AT(uint64, entity_20, 32));
                                        pointer_11 = spawned_entity_slot_3;
                                        if (is_valid_4) {
                                            model_hash_3 = get_model_hash_by_handle(pointer_12);
                                            pointer_11 = spawned_entity_slot_3;
                                            if (model_hash_3 == *(uint64 *)current_current_vehicle_handle_5) {
                                                tracked_entity_slot_11 = (int128 *)pointer_12;
                                                current_spawn_queue_state_13 = spawn_queue_state;
                                                current_current_vehicle_handle_8 = current_current_vehicle_handle_5;
                                                pointer_24 = *(uint64 **)(spawn_queue_state + 1288);
                                                if (pointer_24) {
                                                    value_162 = *((int *)pointer_24 + 9);
                                                    if (value_162 <= 71) {
                                                        value_163 = *(uint64 *)tracked_entity_slot_11;
                                                        if (*tracked_entity_slot_11 != 0) {
                                                            value_171 = AT(uint8, current_current_vehicle_handle_5, 62);
                                                            value_164 = spawn_queue_state + 2000;
                                                            for (k = 0; k != 8; k = value_161 + 1) {
                                                                value_161 = k;
                                                                value_76 = 1264 * k;
                                                                if (*(uint32 *)(current_spawn_queue_state_13 + 1960 + value_76)) {
                                                                    spawned_entity_slot = value_164;
                                                                    value_77 =
                                                                        (*(uint32 *)(current_spawn_queue_state_13 + 1960 + value_76 + 36) &
                                                                         (uint32) ~(*(int *)(current_spawn_queue_state_13 + 1960 +
                                                                                             value_76 + 36) >>
                                                                                    31)) +
                                                                        1LL;
                                                                    while (--value_77) {
                                                                        is_same_handle_5 =
                                                                            is_same_handle(spawned_entity_slot, tracked_entity_slot_11);
                                                                        spawned_entity_slot += 16;
                                                                        current_current_vehicle_handle_5 = current_current_vehicle_handle_8;
                                                                        if (is_same_handle_5)
                                                                            goto LABEL_340;
                                                                    }
                                                                }
                                                                value_164 += 1264;
                                                            }
                                                            pointer_13 = pointer_24;
                                                            pointer_14 = tracked_entity_slot_11;
                                                            value_79 = 2 * value_162;
                                                            pointer_24[value_79 + 5] = value_163;
                                                            pointer_13[value_79 + 6] = *((uint64 *)pointer_14 + 1);
                                                            value_80 = value_171;
                                                            *((uint32 *)pointer_13 + 9) = value_162 + 1;
                                                            *((uint8 *)pointer_13 + value_162 + 1192) = value_80;
                                                        }
                                                    }
                                                }
                                            LABEL_340:
                                                current_spawn_queue_state_14 = current_spawn_queue_state_13;
                                                value_78 = value_73;
                                                if ((uint8)value_166) {
                                                    current_spawn_file_load_step = current_spawn_file_load_step_5;
                                                    current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                                    goto LABEL_402;
                                                }
                                                tracked_entity_slot_5 = tracked_entity_slot_11;
                                                if (AT(uint8, current_current_vehicle_handle_5, 66) == 0xFF &&
                                                    (spawned_entity_slot_3 || AT(uint32, current_spawn_queue_state_14, 4) != 5)) {
                                                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, tracked_entity_slot_11, 8,
                                                                              (int64 *)(current_current_vehicle_handle_5 + 8), 1, 0);
                                                    set_entity_rotation_radians(tracked_entity_slot_5,
                                                                                (float *)(current_current_vehicle_handle_5 + 20));
                                                }
                                                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_5, 3,
                                                                AT(uint8, current_current_vehicle_handle_5, 63) & 1, 0, 0);
                                                value_81 = AT(uint8, current_current_vehicle_handle_5, 63);
                                                if ((value_81 & 2) != 0) {
                                                    call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot_5, 5, 0, 1, 0);
                                                    value_81 = AT(uint8, current_current_vehicle_handle_5, 63);
                                                }
                                                if ((value_81 & 4) != 0) {
                                                    set_entity_invincible(entity_20, tracked_entity_slot_5, 0);
                                                    value_81 = AT(uint8, current_current_vehicle_handle_5, 63);
                                                }
                                                if ((value_81 & 8) != 0)
                                                    call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, tracked_entity_slot_5, 3, 1, 0, 0);
                                                value_82 = AT(uint16, current_current_vehicle_handle_5, 56);
                                                if (AT(uint8, current_current_vehicle_handle_5, 62) == 3) {
                                                    if (value_82 != 100) {
                                                        entity_14 = (int64 *)entity_20;
                                                        hook_entity_scale((int64 *)entity_20, tracked_entity_slot_5,
                                                                          (float)value_82 / 100.0);
                                                        set_matrix_scale(entity_14,
                                                                         (float)AT(uint16, current_current_vehicle_handle_5, 56) / 100.0);
                                                    }
                                                } else if (value_82 != 100 && (int)tracked_entity_slot_10 >= 0) {
                                                    value_83 = value_168;
                                                    clamp_size_percent_2 = clamp_size_percent(value_168, value_82);
                                                    store_entity_extra_value(value_83, (uint32)tracked_entity_slot_10,
                                                                             clamp_size_percent_2);
                                                }
                                                value_84 = AT(uint8, current_current_vehicle_handle_5, 69);
                                                if (value_84)
                                                    call_native_int(NATIVE_SET_ENTITY_ALPHA, tracked_entity_slot_5, 4, (uint8)~value_84, 0,
                                                                    0);
                                                ++value_170;
                                                amount_1 = 0.0;
                                                value_85 = 0;
                                                memset(&model_hash_9, 0, sizeof(model_hash_9));
                                                while (value_85 != 3) {
                                                    *((uint32 *)&model_hash_8 + value_85) =
                                                        round_float_to_int(AS(vec_f4, 100.0 * *(float *)(value_78 + 4 * value_85 - 12)));
                                                    *(uint64 *)&amount_1 = *(uint32 *)(value_78 + 4 * value_85);
                                                    *((uint32 *)&model_hash_8 + value_85++ + 3) =
                                                        round_float_to_int(AS(vec_f4, *(float *)&amount_1));
                                                }
                                                value_86 = AT(uint8, current_current_vehicle_handle_5, 66);
                                                if ((uint32)value_86 == 253) {
                                                    get_ped_vehicle(&model_hash_7, &model_hash_9);
                                                    current_spawn_file_load_step = current_spawn_file_load_step_5;
                                                    goto LABEL_372;
                                                }
                                                current_spawn_file_load_step = current_spawn_file_load_step_5;
                                                if ((uint32)value_86 == 254) {
                                                    amount_1 = *(double *)&wide_10;
                                                    *(uint128 *)model_hash_9.m256_f32 = wide_10;
                                                    goto LABEL_372;
                                                }
                                                if ((value_86 & 0x80u) == 0LL) {
                                                    if (*(uint8 *)(spawn_queue_state + value_86 + 1192) == 2 &&
                                                        (pointer_24 = (uint64 *)(spawn_queue_state + (uint32)(16 * value_86) + 40),
                                                         (value_87 = get_entity_from_handle(pointer_24)) != 0) &&
                                                        (uint32)is_valid_pointer(AT(uint64, value_87, 32))) {
                                                        pointer_15 = pointer_24;
                                                        model_hash_4 = get_model_hash_by_handle(pointer_24);
                                                        value_86 = AT(char, current_current_vehicle_handle_5, 66);
                                                        if (model_hash_4 == *(uint64 *)(entity_19 + 96 * value_86)) {
                                                            *(uint128 *)model_hash_9.m256_f32 = *pointer_15;
                                                            goto LABEL_372;
                                                        }
                                                    } else {
                                                    LABEL_372:
                                                        LOW8(value_86) = AT(uint8, current_current_vehicle_handle_5, 66);
                                                    }
                                                }
                                                if ((uint8)value_86 == 0xFF) {
                                                    value_88 = 0;
                                                } else {
                                                    if (get_entity_from_handle(&model_hash_9)) {
                                                        entity_15 = get_entity_from_handle(&model_hash_9);
                                                        value_88 = entity_15 != entity_20;
                                                    } else {
                                                        value_88 = 0;
                                                    }
                                                    current_current_vehicle_handle_5 = current_current_vehicle_handle_8;
                                                }
                                                value_89 = AT(uint8, current_current_vehicle_handle_5, 63);
                                                value_165 = value_72;
                                                if ((value_89 & 0x20) != 0) {
                                                    *(uint32 *)spawn_queue_state = 3;
                                                } else {
                                                    value_90 = AT(uint8, current_current_vehicle_handle_5, 66);
                                                    if (value_88) {
                                                        value_91 = 1;
                                                        if ((uint32)value_90 != 254)
                                                            value_91 = (value_90 & 0x80u) == 0LL &&
                                                                       *(uint8 *)(entity_19 + 96 * value_90 + 62) == 1;
                                                        attach_entity_to_target_2 =
                                                            attach_entity_to_target(tracked_entity_slot_11, &model_hash_9, value_91,
                                                                                    AT(uint8, current_current_vehicle_handle_5, 64),
                                                                                    (uint64 *)&model_hash_8, value_89 & 0x10);
                                                        LOW8(attach_entity_to_target_2) = 1;
                                                        LOW32(entity_20) = attach_entity_to_target_2;
                                                        goto LABEL_390;
                                                    }
                                                    if ((uint32)value_90 != 255) {
                                                        LOW32(entity_20) = 0;
                                                        write_log_line("sx: entry %d: its parent is not there: left unattached",
                                                                       (uint32)spawned_entity_slot_3 + 1);
                                                    LABEL_390:
                                                        current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                                        if ((int)tracked_entity_slot_10 >= 0) {
                                                            value_92 = value_168;
                                                            spawned_entity_state_3 = get_spawned_entity_state(
                                                                value_168, (int)tracked_entity_slot_10, (int64 *)tracked_entity_slot_11, 1);
                                                            current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                                            if (spawned_entity_state_3) {
                                                                spawned_entity_state_4 = spawned_entity_state_3;
                                                                AT(uint32, spawned_entity_state_3, 76) =
                                                                    *(uint32 *)(current_spawn_queue_state_21 +
                                                                                4LL * (uint64)spawned_entity_slot_3 + 34888);
                                                                current_current_vehicle_handle_6 = current_current_vehicle_handle_5;
                                                                LOW8(current_current_vehicle_handle_5) =
                                                                    AT(uint8, current_current_vehicle_handle_5, 63);
                                                                vector_3 = v256_psrlw(
                                                                    v256_pmullw(v256_pmovzxbw(v_pbroadcastb(
                                                                                    (Vec128)(uint32)current_current_vehicle_handle_5)),
                                                                                (Vec256)spooner_block_244a80),
                                                                    8);
                                                                vector_4 = v_packuswb(*(Vec128 *)vector_3.m256i_i8,
                                                                                      *(Vec128 *)&vector_3.m256i_u64[2]);
                                                                AT(uint32, spawned_entity_state_4, 58) =
                                                                    v_pblendvb(v_pandn(vector_4, vector_5),
                                                                               (Vec128)(*(uint128 *)&vector_4 & *(uint128 *)&vector_5),
                                                                               (Vec128)0xFF0000FF)
                                                                        .m128i_u32[0];
                                                                value_111 = AT(uint8, current_current_vehicle_handle_6, 62) == 3;
                                                                clamp_size_percent_3 = AT(uint16, current_current_vehicle_handle_6, 56);
                                                                if (!value_111) {
                                                                    clamp_size_percent_3 =
                                                                        clamp_size_percent(value_92, clamp_size_percent_3);
                                                                    current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                                                }
                                                                current_current_vehicle_handle_7 = current_current_vehicle_handle_8;
                                                                AT(uint16, spawned_entity_state_4, 56) = clamp_size_percent_3;
                                                                value_111 = (uint8)entity_20 == 0;
                                                                AT(uint8, spawned_entity_state_4, 65) =
                                                                    AT(uint8, current_current_vehicle_handle_7, 69);
                                                                if (value_111) {
                                                                    value_94 = 0;
                                                                } else {
                                                                    value_93 = AT(uint8, current_current_vehicle_handle_7, 66);
                                                                    value_94 = 1;
                                                                    if (value_93 != 254) {
                                                                        value_94 = 3;
                                                                        if ((current_current_vehicle_handle_5 & 0x40) == 0) {
                                                                            if ((value_93 & 0x80u) != 0LL)
                                                                                value_94 = 2;
                                                                            else
                                                                                value_94 =
                                                                                    2 * (*(uint8 *)(entity_19 + 96 * value_93 + 62) == 1) +
                                                                                    2;
                                                                        }
                                                                    }
                                                                }
                                                                AT(uint8, spawned_entity_state_4, 62) = value_94;
                                                                AT(uint8, spawned_entity_state_4, 63) =
                                                                    AT(uint8, current_current_vehicle_handle_8, 64);
                                                                AT(uint8, spawned_entity_state_4, 64) =
                                                                    (current_current_vehicle_handle_5 & 0x10) != 0;
                                                                AT(uint128, spawned_entity_state_4, 16) = *(uint128 *)model_hash_9.m256_f32;
                                                                amount_1 = *(double *)&model_hash_8;
                                                                AT(uint128, spawned_entity_state_4, 32) = model_hash_8;
                                                                AT(uint64, spawned_entity_state_4, 48) = value_167;
                                                            }
                                                        }
                                                        value_72 = value_165;
                                                    LABEL_402:
                                                        pointer_11 = spawned_entity_slot_3;
                                                    LABEL_338:
                                                        pointer_11 = (int64 *)((char *)pointer_11 + 1);
                                                        value_71 = value_78 + 96;
                                                        continue;
                                                    }
                                                }
                                                LOW32(entity_20) = 0;
                                                goto LABEL_390;
                                            }
                                        }
                                    }
                                }
                            } else {
                                value_168 = 0;
                            }
                            break;
                        }
                        current_spawn_queue_state_7 = current_spawn_queue_state_21;
                        ++value_72;
                        value_78 = value_73;
                        *((uint8 *)pointer_11 + spawn_queue_state + 1192) = 3;
                        goto LABEL_338;
                    }
                    value_54 = *(uint8 *)(spawn_queue_state + value_53 + 1192);
                    if (!(entity_12 | (value_54 != 0))) {
                    LABEL_217:
                        *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = 3;
                    LABEL_260:
                        ++value_53;
                        continue;
                    }
                    break;
                }
                if (value_54 > 1u)
                    goto LABEL_260;
                pointer_8 = (uint32 *)(entity_19 + 96 * value_53);
                ++value_45;
                value_55 = *((uint8 *)pointer_8 + 62);
                if (value_54 == 1) {
                    if (value_55 == 3) {
                        value_56 = 0;
                        for (m = 0; m != 864; m += 216) {
                            if (AT(uint32, spawn_parent_table, m))
                                value_56 |= value_53 + 1 == *(uint32 *)(spawn_parent_table + m + 144);
                        }
                        LOW32(spawned_entity_slot_3) = value_45;
                        value_61 = 2 * (value_56 == 0) + 1;
                        if (*(uint128 *)(spawn_queue_state + 16 * value_53 + 40) != 0)
                            value_61 = 2;
                        goto LABEL_241;
                    }
                    if (value_55 == 1 && (uint32)(ped_preview_load_state - 3) < 0xFFFFFFFE) {
                        value_58 = 3;
                        if ((uint8)value_166 | ((uint32)ped_preview_load_state != 3) || ped_preview_model_hash != *(uint64 *)pointer_8) {
                            current_spawn_queue_state_11 = spawn_queue_state;
                        } else {
                            pointer_9 = (uint64 *)(pointer_8 + 2);
                            if (*((uint8 *)pointer_8 + 66) != 0xFF)
                                pointer_9 = &value_169;
                            requested_ped = create_requested_ped(pointer_9, 0);
                            current_spawn_queue_state_11 = spawn_queue_state;
                            if (requested_ped) {
                                current_bodyguard_handles = bodyguard_handles;
                                value_58 = 2;
                                value_59 = 16 * value_53;
                                value_60 = 16 * (((uint8)scale_target_ring_position - 1) & 0x1F);
                                *(uint64 *)(spawn_queue_state + value_59 + 40) = AT(uint64, bodyguard_handles, value_60);
                                *(uint64 *)(current_spawn_queue_state_11 + value_59 + 48) =
                                    *(uint64 *)(current_bodyguard_handles + value_60 + 8);
                            }
                            current_spawn_queue_state_7 = current_spawn_queue_state_21;
                        }
                        *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = value_58;
                        AT(uint32, current_spawn_queue_state_11, 12) = -1;
                    LABEL_255:
                        entity_12 = entity_20;
                        goto LABEL_256;
                    }
                    if (value_55 != 2 || is_garage_spawn_pending)
                        goto LABEL_256;
                    value_62 = AT(uint64, spawn_queue_state, 1288);
                    LOW32(spawned_entity_slot_3) = value_45;
                    if (value_53 | value_62) {
                        value_61 = (*(uint128 *)(spawn_queue_state + 16 * value_53 + 40) == 0) | 2;
                    } else {
                        current_current_vehicle_handle_3 = current_vehicle_handle;
                        value_61 = 3;
                        if (current_vehicle_handle != 0) {
                            current_current_vehicle_handle_8 = current_vehicle_handle;
                            is_same_handle_4 = is_same_handle(&current_vehicle_handle, (uint64 *)(spawn_queue_state + 24));
                            current_spawn_queue_state_7 = current_spawn_queue_state_21;
                            if (!is_same_handle_4) {
                                value_61 = 2;
                                AT(uint64, current_spawn_queue_state_10, 40) = current_current_vehicle_handle_8;
                                AT(uint64, current_spawn_queue_state_10, 48) = *((uint64 *)&current_current_vehicle_handle_3 + 1);
                            }
                        }
                    }
                    *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = value_61;
                    AT(uint32, current_spawn_queue_state_10, 8) = -1;
                    entity_12 = entity_20;
                LABEL_257:
                    value_111 = value_61 == 3;
                    value_45 = (int)spawned_entity_slot_3;
                    if (value_111) {
                    LABEL_258:
                        write_log_line("sx: entry %d model %x type %d not spawned", value_53 + 1, *(uint64 *)pointer_8,
                                       *((uint8 *)pointer_8 + 62));
                        current_spawn_queue_state_7 = current_spawn_queue_state_21;
                    }
                LABEL_259:
                    current_spawn_file_load_step = current_spawn_file_load_step_5;
                    goto LABEL_260;
                }
                if (value_55 == 3) {
                    if (!(uint32)tracked_entity_slot_11) {
                        LOW32(tracked_entity_slot_11) = 0;
                        goto LABEL_259;
                    }
                    if ((uint32)call_native_one_argument(NATIVE_IS_MODEL_A_PED, *(uint64 *)pointer_8) ||
                        (value_57 = *(uint64 *)pointer_8, (int)find_vehicle_table_index(*(uint64 *)pointer_8) >= 0)) {
                        entity_12 = entity_20;
                        *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = 3;
                        goto LABEL_258;
                    }
                    current_current_vehicle_handle_4 = (uint64 *)(pointer_8 + 2);
                    if (*((uint8 *)pointer_8 + 66) != 0xFF)
                        current_current_vehicle_handle_4 = &value_169;
                    if (*((uint8 *)pointer_8 + 72)) {
                        text_5 = (char *)(pointer_8 + 18);
                    } else {
                        current_current_vehicle_handle_8 = (int64)current_current_vehicle_handle_4;
                        text_6 = translate_text("Spooner XML");
                        current_current_vehicle_handle_4 = (uint64 *)current_current_vehicle_handle_8;
                        text_5 = text_6;
                    }
                    queue_object_spawn_2 = queue_object_spawn(value_57, current_current_vehicle_handle_4, 0, 0, text_5);
                    current_spawn_queue_state_7 = current_spawn_queue_state_21;
                    entity_12 = entity_20;
                    if (!queue_object_spawn_2)
                        goto LABEL_256;
                    LOW32(tracked_entity_slot_11) = (uint32)tracked_entity_slot_11 - 1;
                    *(uint32 *)(spawn_parent_table + 216LL * queue_object_spawn_2 - 72) = value_53 + 1;
                } else {
                    if (value_55 == 2) {
                        if (AT(int, spawn_queue_state, 8) >= 0 || is_garage_spawn_pending)
                            goto LABEL_256;
                        if (!*(uint32 *)spawn_mod_data && !forced_weapon_hash && ped_model_picker_choice < 0 &&
                            (is_spawn_request_busy & 1) == 0 && !is_spawn_request_pending) {
                            current_current_vehicle_handle_8 = *(uint64 *)pointer_8;
                            if ((int)find_vehicle_table_index(current_current_vehicle_handle_8) < 0) {
                                current_spawn_file_load_step = current_spawn_file_load_step_5;
                                current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                goto LABEL_217;
                            }
                            current_garage_file_io_request = garage_file_io_request;
                            pointer_10 = tracked_entity_slot_10;
                            *(uint64 *)garage_file_io_request = current_current_vehicle_handle_8;
                            value_63 = *((uint16 *)pointer_8 + 30);
                            AT(uint16, current_garage_file_io_request, 8) = value_63;
                            value_64 = *((uint8 *)pointer_8 + 65);
                            if (value_64 >= 0xBu)
                                value_64 = 0;
                            AT(uint8, current_garage_file_io_request, 10) = value_64;
                            for (n = 0; value_63 != n; ++n)
                                *(uint32 *)(current_garage_file_io_request + 4 * n + 16) =
                                    *((uint32 *)pointer_10 + *((uint16 *)pointer_8 + 29) + n);
                            amount_1 = *(double *)&current_vehicle_handle;
                            LOW32(spawned_entity_slot_3) = value_45;
                            AT(uint128, current_spawn_queue_state_10, 24) = current_vehicle_handle;
                            value_68 = AT(uint32, current_spawn_queue_state_10, 4) == 4 || value_53 != 0;
                            is_spawn_request_pending = value_68;
                            if (!(uint32)request_garage_car_spawn(10)) {
                                is_spawn_request_pending = 0;
                                current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                value_45 = (int)spawned_entity_slot_3;
                                goto LABEL_255;
                            }
                            AT(uint32, current_spawn_queue_state_10, 8) = value_53;
                            *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = 1;
                            if (!value_68) {
                                current_spawn_file_load_step = current_spawn_file_load_step_5;
                                current_spawn_queue_state_7 = current_spawn_queue_state_21;
                                value_45 = (int)spawned_entity_slot_3;
                                entity_12 = entity_20;
                                goto LABEL_260;
                            }
                            AT(uint32, current_spawn_queue_state_10, 1880) = value_53 + 1;
                            AT(uint64, current_spawn_queue_state_10, 1872) = *(uint64 *)pointer_8;
                            value_69 = 1;
                            if (!AT(uint16, current_garage_file_io_request, 8))
                                value_69 = AT(uint8, current_garage_file_io_request, 10) == 0;
                            current_spawn_queue_state_12 = current_spawn_queue_state_10;
                            value_70 = 0;
                            AT(uint32, current_spawn_queue_state_10, 1884) = value_69;
                            while (value_69 && value_70 < *((uint16 *)pointer_8 + 30)) {
                                if (is_missing_custom_part(*(uint32 *)(garage_file_io_request + 4 * value_70 + 16))) {
                                    is_missing_part_code_2 = is_missing_part_code(*(uint32 *)(garage_file_io_request + 4 * value_70 + 16));
                                    current_spawn_queue_state_12 = spawn_queue_state;
                                    if (!is_missing_part_code_2)
                                        AT(uint32, spawn_queue_state, 1884) = 0;
                                } else {
                                    current_spawn_queue_state_12 = spawn_queue_state;
                                }
                                value_69 = AT(uint32, current_spawn_queue_state_12, 1884);
                                ++value_70;
                            }
                            current_spawn_queue_state_7 = current_spawn_queue_state_21;
                            value_45 = (int)spawned_entity_slot_3;
                            entity_12 = entity_20;
                            if (AT(uint64, current_spawn_queue_state_12, 1288) &&
                                (*((uint8 *)pointer_8 + 66) == 0xFF || (*((uint8 *)pointer_8 + 63) & 0x20) != 0)) {
                                HIGH32(amount_1) = 0;
                                follow_anchor_position_z = pointer_8[4];
                                follow_anchor_position_xy = *((uint64 *)pointer_8 + 1);
                                *(float *)&amount_1 = 0.017453292 * *((float *)pointer_8 + 7);
                                is_spawn_request_busy = 1;
                                follow_anchor_heading = LOW32(amount_1);
                            }
                        LABEL_256:
                            LOW32(spawned_entity_slot_3) = value_45;
                            value_61 = *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192);
                            goto LABEL_257;
                        }
                        goto LABEL_259;
                    }
                    if (value_55 != 1 || AT(int, spawn_queue_state, 12) >= 0 || (uint32)(ped_preview_load_state - 3) >= 0xFFFFFFFE)
                        goto LABEL_256;
                    if (AT(uint64, spawn_queue_state, 1288) == 0 || (uint32)ped_preview_load_state != 3 ||
                        ped_preview_model_hash != *(uint64 *)pointer_8) {
                        current_local_player_slot_table = (uint64 *)local_player_slot_table;
                        value_65 = 0;
                        value_66 = -1;
                        while (value_65 <= 0x9BB && value_66 < 0) {
                            value_66 = -1;
                            if (*current_local_player_slot_table == *(uint64 *)pointer_8)
                                value_66 = value_65;
                            ++value_65;
                            current_local_player_slot_table = (uint64 *)((char *)current_local_player_slot_table + 12);
                        }
                        value_67 = *(uint64 *)pointer_8;
                        LOW32(spawned_entity_slot_3) = value_45;
                        current_current_vehicle_handle_8 = value_67;
                        value_61 = 3;
                        if ((uint32)find_item_table_index(value_67) &&
                            (uint32)call_native_one_argument(NATIVE_IS_MODEL_A_PED, current_current_vehicle_handle_8)) {
                            request_ped_spawn_model(*(uint64 *)pointer_8, value_66);
                            value_61 = 1;
                            AT(uint32, spawn_queue_state, 12) = value_53;
                        }
                        current_spawn_queue_state_7 = current_spawn_queue_state_21;
                        entity_12 = entity_20;
                    LABEL_241:
                        *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = value_61;
                        goto LABEL_257;
                    }
                    AT(uint32, spawn_queue_state, 12) = value_53;
                }
                *(uint8 *)(current_spawn_queue_state_10 + value_53 + 1192) = 1;
                goto LABEL_259;
            }
            current_spawn_queue_state_8 = spawn_queue_state;
            if (*(uint8 *)(spawn_queue_state + 8 * value_47 + 1300))
                break;
        LABEL_187:
            ++value_47;
            pointer_7 += 96;
            value_46 += 16;
        }
        entity_10 = get_entity_from_handle((uint64 *)(spawn_queue_state + value_46));
        if (!entity_10 || (entity_11 = entity_10, AT(uint8, entity_10, 48) != 2) || !(uint32)is_valid_pointer(AT(uint64, entity_10, 32)) ||
            get_model_hash_by_handle((uint64 *)(current_spawn_queue_state_8 + value_46)) != *(uint64 *)(pointer_7 - 65) ||
            (value_48 = *(uint32 *)(current_spawn_queue_state_8 + 8 * value_47 + 1296), (uint32)(menu_frame_counter - value_48) >= 0x259)) {
            current_spawn_queue_state_7 = current_spawn_queue_state_21;
            *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300) = 0;
            goto LABEL_187;
        }
        value_49 = *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300);
        if ((uint32)entity_19) {
            LOW32(entity_19) = 1;
        } else {
            current_spawn_queue_state_7 = current_spawn_queue_state_21;
            LOW32(entity_19) = 0;
            if (!value_49) {
                value_49 = 0;
                goto LABEL_191;
            }
            value_50 = menu_frame_counter - value_48;
            value_51 = 30;
            if (value_49 == 1)
                value_51 = 10;
            value_49 = 1;
            if (value_50 < value_51)
                goto LABEL_191;
            is_entity_vehicle_2 = is_entity_vehicle(entity_11);
            value_49 = *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300);
            if (is_entity_vehicle_2) {
                apply_saved_vehicle_parts((int128 *)(current_spawn_queue_state_8 + value_46), entity_11, 10,
                                          (int64)tracked_entity_slot_10 + 4 * *(uint16 *)(pointer_7 - 7), *(uint16 *)(pointer_7 - 5),
                                          value_49);
                *(uint32 *)(current_spawn_queue_state_8 + 8 * value_47 + 1296) = menu_frame_counter;
                value_49 = *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300) + 1;
                value_52 = value_49;
                if (value_49 >= 4u)
                    value_52 = 0;
                *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300) = value_52;
                current_spawn_queue_state_7 = current_spawn_queue_state_21;
                LOW32(entity_19) = 1;
                if (!value_52) {
                    apply_saved_vehicle_look((int128 *)(current_spawn_queue_state_8 + value_46),
                                             (int64)tracked_entity_slot_10 + 4 * *(uint16 *)(pointer_7 - 7), *(uint16 *)(pointer_7 - 5),
                                             *pointer_7);
                    current_spawn_queue_state_7 = current_spawn_queue_state_21;
                    value_49 = *(uint8 *)(current_spawn_queue_state_8 + 8 * value_47 + 1300);
                    LOW32(entity_19) = 1;
                }
                goto LABEL_191;
            }
        }
        current_spawn_queue_state_7 = current_spawn_queue_state_21;
    LABEL_191:
        LOW32(spawned_entity_slot_3) = (value_49 != 0) | (uint32)spawned_entity_slot_3;
        goto LABEL_187;
    }
    if ((uint8)value_1) {
    LABEL_208:
        *(uint32 *)current_spawn_queue_state = 0;
        goto LABEL_407;
    }
    text_1 = (char *)(spawn_file_list_data + 19850);
    pointer_2 = 0;
    current_spawn_file_load_step_5 = current_spawn_file_load_step;
    current_current_vehicle_handle_8 = spawn_file_list_data + 19784;
    value_4 = 40;
    for (ii = 0; ii < AT(uint32, current_spawn_file_list_data, 19752); ++ii) {
        if ((*(text_1 - 3) & 0x20) != 0) {
            current_spawn_queue_state_2 = spawn_queue_state;
            if (*(uint8 *)(spawn_queue_state + ii + 1888) != 2) {
                value_5 = *text_1;
                spawned_entity_slot_3 = pointer_2;
                entity_19 = value_5;
                tracked_entity_slot_11 = (int128 *)(spawn_queue_state + 16 * value_5 + 40);
                entity_20 = get_entity_from_handle(tracked_entity_slot_11);
                tracked_entity_slot_10 = (uint64 *)(current_spawn_queue_state_2 + value_4);
                entity = get_entity_from_handle((uint64 *)(current_spawn_queue_state_2 + value_4));
                if (*(uint8 *)(spawn_queue_state + ii + 1192) != 2 || *(uint8 *)(spawn_queue_state + entity_19 + 1192) != 2 ||
                    !(uint32)is_entity_vehicle(entity_20) || !(uint32)is_entity_vehicle(entity) ||
                    (model_hash = get_model_hash_by_handle(tracked_entity_slot_11),
                     model_hash != *(uint64 *)(current_current_vehicle_handle_8 + 96 * entity_19)) ||
                    get_model_hash_by_handle((uint64 *)(current_spawn_queue_state_2 + value_4)) != *(uint64 *)(text_1 - 66) ||
                    (uint32)get_vehicle_seat_count(entity)) {
                    LOW32(pointer_2) = (uint32)spawned_entity_slot_3;
                    goto LABEL_25;
                }
                if ((uint32)get_vehicle_trailer(tracked_entity_slot_11, &model_hash_9)) {
                    is_same_handle_2 = is_same_handle(&model_hash_9, tracked_entity_slot_10);
                    pointer_2 = spawned_entity_slot_3;
                    if (is_same_handle_2) {
                        *(uint8 *)(spawn_queue_state + ii + 1888) = 2;
                        goto LABEL_26;
                    }
                } else {
                    LOW32(pointer_2) = (uint32)spawned_entity_slot_3;
                    if (!*(uint8 *)(spawn_queue_state + ii + 1888) && (uint32)has_vehicle_attached_part(entity_20) &&
                        (call_native_int(NATIVE_IS_TRAILER_ATTACHED, (int128 *)(current_spawn_queue_state_2 + value_4), 2, 0, 0, 0) & 1) ==
                            0) {
                        call_native_int(NATIVE_ATTACH_VEHICLE_TO_TRAILER, tracked_entity_slot_11, 5,
                                        AT(uint64, current_spawn_queue_state_2, value_4),
                                        *(uint64 *)(current_spawn_queue_state_2 + value_4 + 8), 0);
                        *(uint8 *)(spawn_queue_state + ii + 1888) = 1;
                    }
                }
            LABEL_25:
                pointer_2 = (int64 *)(uint32)((uint32)pointer_2 + 1);
            LABEL_26:
                current_spawn_file_list_data = current_spawn_queue_state_21;
            }
        }
        text_1 += 96;
        value_4 += 16;
    }
    current_spawn_queue_state_9 = (uint32 *)spawn_queue_state;
    if ((uint32)pointer_2) {
        current_spawn_file_load_step = current_spawn_file_load_step_5;
        if ((uint32)(menu_frame_counter - AT(uint32, spawn_queue_state, 1280)) >= 0x96) {
            text_4 = translate_text("Trailer not coupled. Check the tow hitch.");
            set_game_text_translated(text_4);
            write_log_line("sx: %d trailer links not restored", (uint32)pointer_2);
            current_spawn_queue_state_9 = (uint32 *)spawn_queue_state;
            goto LABEL_587;
        }
    } else {
        current_spawn_file_load_step = current_spawn_file_load_step_5;
    LABEL_587:
        *current_spawn_queue_state_9 = 2;
        current_spawn_queue_state_9[320] = menu_frame_counter;
    }
LABEL_407:
    if (spawn_file_operation && (!is_menu_open || menu_page_number != 186 && menu_page_number != 187) &&
        (spawn_file_operation != 2 || !is_ped_control_taken && !spooner_action_cooldown))
        spawn_file_operation = 0;
    if (spawn_file_operation != 1 || spawn_file_load_step || int_2f3040 || spawn_file_delete_step || int_2f3048 | is_ped_control_taken ||
        spooner_action_cooldown) {
        LOW8(current_saved_list_header) = spawn_file_operation;
        if (spawn_file_operation == 2 && !is_ped_control_taken && !spooner_action_cooldown) {
            LOW32(current_saved_list_header) = 0;
            goto LABEL_425;
        }
    } else {
        LOW32(current_saved_list_header) = 2;
        int_2f3044 = spawn_file_chosen_slot;
        spooner_action_cooldown = 10;
    LABEL_425:
        spawn_file_operation = current_saved_list_header;
    }
    if (int_2f3048) {
        amount_1 = 0.0;
        memset(&model_hash_9, 0, sizeof(model_hash_9));
        value_95 = int_2f3048;
        if (int_2f3048 == 1) {
            two_list_entries = 1;
        } else if (int_2f3048 == 3) {
            two_list_entries = (int)count_two_list_entries() > 0;
        } else if ((int_2f3048 == 5 || int_2f3048 == 2) && (uint32)get_player_position(&model_hash_8, &model_hash_7)) {
            get_ped_vehicle(&model_hash_8, &model_hash_9);
            entity_16 = get_entity_from_handle(&model_hash_9);
            pointer_16 = (Vec256 *)&spawned_ped_handles[selected_spooner_index];
            if (value_95 == 2)
                pointer_16 = &model_hash_9;
            if (selected_spooner_list != 4)
                pointer_16 = &model_hash_9;
            if (entity_16)
                pointer_16 = &model_hash_9;
            model_hash_5 = get_model_hash_by_handle(pointer_16);
            two_list_entries = (int)find_vehicle_table_index(model_hash_5) >= 0;
        } else {
            two_list_entries = 0;
        }
        LOW8(current_saved_list_header) = !two_list_entries;
        value_96 = 0;
        for (jj = 0; value_95 == 4 && jj <= 0x1F && (current_saved_list_header & 1) != 0; ++jj) {
            if (get_entity_from_handle((uint64 *)(value_96 + spawned_entity_handles)) &&
                    !(uint32)is_in_spawned_list(value_96 + spawned_entity_handles) ||
                get_entity_from_handle((uint64 *)(value_96 + bodyguard_handles))) {
                LOW8(current_saved_list_header) = 0;
            } else {
                LOW8(current_saved_list_header) = 1;
                if (jj <= 7)
                    LOW8(current_saved_list_header) = get_entity_from_handle(&spawned_ped_handles[value_96 / 0x10]) == 0;
            }
            value_96 += 16LL;
        }
        int_2f3048 = 0;
        long_2f3028 = 0;
        if ((current_saved_list_header & 1) != 0) {
            text_9 = "get in a car first";
            if (value_95 != 2 && value_95 != 5) {
                text_9 = "no favorites yet: Square on a model";
                if (value_95 == 4)
                    text_9 = "nothing spawned yet";
            }
            text_10 = translate_text(text_9);
            set_spawn_status_text(&spawn_file_status_text, text_10, -1);
            LOW8(current_saved_list_header) = show_refusal_message(text_10);
        } else {
            int_2f3044 = value_95;
            spooner_action_cooldown = 10;
        }
    }
    if ((uint8)spawn_file_load_flags) {
        value_97 = 1;
        if (!DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
            !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage &&
            !menu_command_code) {
            value_97 = outfit_file_request != 0;
        }
        if (current_spawn_file_load_step == spooner_int_2fff00 && spawn_file_menu_generation == menu_page_open_count && is_menu_open &&
            menu_page_number == 245 && spawn_file_page_id == spawn_file_loaded_page) {
            are_handles_equal_1bfc0d_2 = spawn_file_state == 1;
            value_98 = spawn_file_state != 1;
            player_position = get_player_position((int128 *)&model_hash_9, &model_hash_8);
            if (value_97 || value_98)
                goto LABEL_481;
            if (player_position) {
                are_handles_equal_1bfc0d_2 = are_handles_equal_1bfc0d(&model_hash_9, &spawn_file_loaded_entity);
                goto LABEL_481;
            }
        } else {
            get_player_position((int128 *)&model_hash_9, &model_hash_8);
        }
        are_handles_equal_1bfc0d_2 = 0;
    LABEL_481:
        LOW8(current_saved_list_header) = are_handles_equal_1bfc0d_2 && (uint32)(menu_frame_counter - spawn_file_loaded_at) < 0x12C;
        if ((value_97 & (uint8)current_saved_list_header) == 0) {
            LOW8(spawn_file_load_flags) = 0;
            if (!value_97 && are_handles_equal_1bfc0d_2 && (uint32)(menu_frame_counter - spawn_file_loaded_at) < 0x12C) {
                LOW8(current_saved_list_header) = load_spawn_file_step(1u, spawn_file_loaded_page, amount_1);
                goto LABEL_615;
            }
            text_11 = "Page or player changed meanwhile";
            if (are_handles_equal_1bfc0d_2)
                text_11 = "Outfits busy for 10 s";
            goto LABEL_485;
        }
        return current_saved_list_header;
    }
    current_spawn_file_load_step_5 = current_spawn_file_load_step;
    if (current_spawn_file_load_step)
        goto LABEL_487;
    if (menu_page_number >= 245 && menu_page_number < 248 || menu_page_number == 186 || (value_101 = 0, menu_page_number == 187)) {
        if (menu_page_number == 186) {
            value_160 = 4;
            goto LABEL_510;
        }
        if (menu_page_number == 187) {
            value_160 = 5;
        LABEL_510:
            value_101 = value_160;
        } else {
            value_101 = menu_page_number - 244;
        }
    }
    current_spawn_file_load_step_5 = value_101;
    value_104 = AT(uint32, saved_list_header, 4);
    current_spawn_queue_state_15 = int_2f3040;
    current_spawn_file_delete_step = spawn_file_delete_step;
    current_spawn_file_operation = spawn_file_operation;
    LOW8(current_saved_list_header) = spawn_file_operation == 3;
    value_105 = spawn_file_operation == 3 || (value_104 | spawn_file_delete_step | int_2f3040) != 0;
    if (!value_105) {
        if (!current_spawn_file_load_step_5)
            return current_saved_list_header;
        LOW8(current_saved_list_header) = spawn_file_state;
        if (spawn_file_state == current_spawn_file_load_step_5)
            return current_saved_list_header;
    }
    if (!loader_file_channel) {
        text_15 = "needs the loader's helper";
    LABEL_536:
        text_16 = translate_text(text_15);
        set_spawn_status_text(&spawn_file_status_text, text_16, -1);
        if (value_105) {
            text_17 = "out of memory";
            if (!loader_file_channel)
                text_17 = "needs the loader's helper";
            text_18 = translate_text(text_17);
            show_refusal_message(text_18);
        }
        current_saved_list_header = saved_list_header;
        AT(uint32, saved_list_header, 4) = 0;
        spawn_file_delete_step = 0;
        int_2f3040 = 0;
        *(uint32 *)current_saved_list_header = 0;
        LOW8(current_saved_list_header) = current_spawn_file_load_step_5;
        spawn_file_state = current_spawn_file_load_step_5;
        spawn_file_operation = 0;
        return current_saved_list_header;
    }
    if (!spawn_file_list_data) {
        current_spawn_file_delete_step_2 = spawn_file_delete_step;
        value_106 = int_2f3040;
        value_107 = game_9D0100(37480, 16);
        current_spawn_queue_state_15 = value_106;
        current_spawn_file_delete_step = current_spawn_file_delete_step_2;
        spawn_file_list_data = value_107;
        if (!value_107) {
            text_15 = "out of memory";
            goto LABEL_536;
        }
    }
    if (!current_spawn_queue_state_15) {
        LOW8(current_saved_list_header) = 0;
        goto LABEL_542;
    }
    current_spawn_file_load_step_3 = current_spawn_file_load_step_5;
    if (current_spawn_queue_state_15 == 2) {
        LOW8(current_saved_list_header) = is_garage_spawn_pending != 0 && garage_spawn_kind == 10;
        goto LABEL_619;
    }
    if (current_spawn_queue_state_15 == 1) {
        LOW8(current_saved_list_header) = 1;
        if (!DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
            !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage) {
            if (JOIN64(outfit_apply_stage, 0) == HIGH32(outfit_apply_stage)) {
                current_spawn_file_load_step_3 = current_spawn_file_load_step_5;
                if (outfit_file_request)
                    goto LABEL_619;
            LABEL_580:
                value_111 = menu_command_code == 0;
            LABEL_618:
                LOW8(current_saved_list_header) = !value_111;
                goto LABEL_619;
            }
        LABEL_542:
            current_spawn_file_load_step_3 = current_spawn_file_load_step_5;
        }
    } else {
        if (current_spawn_queue_state_15 < 4) {
            value_111 = outfit_file_request == 0;
            goto LABEL_618;
        }
        LOW8(current_saved_list_header) = 1;
        if (!*(uint32 *)spawn_queue_state && !is_garage_spawn_pending && !DWORD1(outfits_block_2d1528) &&
            !(uint32)outfit_change_busy_state && !(uint32)model_change_stage && !pending_character_swap_steps && !soft_swap_stage &&
            !soft_swap_reload_stage && !soft_swap_wait_stage && !outfit_apply_stage) {
            goto LABEL_580;
        }
    }
LABEL_619:
    if (current_spawn_file_load_step_3 >= 4 && *(uint32 *)spawn_queue_state != 0)
        return current_saved_list_header;
    if (current_spawn_file_load_step_5 && spawn_file_state != current_spawn_file_load_step_5) {
        current_spawn_file_load_step_5 = (current_spawn_file_load_step_5 << 8) | 0xD;
        LOW32(current_saved_list_header) = atomic_compare_exchange(&spawn_file_load_step, current_spawn_file_load_step_5, 0);
        if (!(uint32)current_saved_list_header)
            goto LABEL_487;
        return current_saved_list_header;
    }
    if (value_104) {
        current_spawn_file_load_step_5 = (value_104 << 16) - 64754;
        LOW32(current_saved_list_header) = atomic_compare_exchange(&spawn_file_load_step, current_spawn_file_load_step_5, 0);
        if (!(uint32)current_saved_list_header) {
            LOW8(current_saved_list_header) = saved_list_header;
            AT(uint32, saved_list_header, 4) = 0;
            goto LABEL_487;
        }
        return current_saved_list_header;
    }
    LOW8(spawned_entity_slot_3) = current_saved_list_header | (current_spawn_queue_state_15 == 0);
    if (current_saved_list_header & 1 | (current_spawn_queue_state_15 == 0)) {
        if (current_spawn_queue_state_15) {
            LOW8(current_saved_list_header) = menu_frame_counter - int_2f3054;
            if ((uint32)(menu_frame_counter - int_2f3054) >= 0x12D) {
                text_25 = "Busy for 10 s: save dropped";
                int_2f3040 = 0;
            LABEL_631:
                text_26 = translate_text(text_25);
                LOW8(current_saved_list_header) = show_refusal_message(text_26);
                return current_saved_list_header;
            }
        } else if (!(current_spawn_file_delete_step | current_spawn_file_operation ^ 3)) {
            current_spawn_file_load_step_5 = (spawn_file_chosen_slot << 8) | 0x13;
            LOW32(current_saved_list_header) = atomic_compare_exchange(&spawn_file_load_step, current_spawn_file_load_step_5, 0);
            if (!(uint32)current_saved_list_header) {
                wide_7 = data_2f2ff8;
                current_spawn_file_list_data_6 = (uint128 *)spawn_file_list_data;
                value_127 = 512;
                value_128 = 0;
                pointer_19 = (uint128 *)(spawn_file_list_data + 104);
                pointer_20 = (uint32 *)(spawn_file_list_data + 104);
                AT(uint128, spawn_file_list_data, 72) = *(uint128 *)&ymmword_2F2FD0.m256_f32[6];
                *(uint128 *)((char *)current_spawn_file_list_data_6 + 88) = wide_7;
                wide_8 = *(uint128 *)&ymmword_2F2FD0.m256_f32[4];
                current_spawn_file_list_data_6[3] = *(uint128 *)ymmword_2F2FD0.m256_f32;
                current_spawn_file_list_data_6[4] = wide_8;
                wide_9 = *(uint128 *)&ymmword_2F2FB0.m256_f32[4];
                amount_1 = *(double *)ymmword_2F2FB0.m256_f32;
                current_spawn_file_list_data_6[1] = *(uint128 *)ymmword_2F2FB0.m256_f32;
                current_spawn_file_list_data_6[2] = wide_9;
                while (value_127) {
                    *pointer_20++ = 0;
                    --value_127;
                }
                do {
                    value_129 = value_128;
                    if (value_128 == 31)
                        break;
                    ++value_128;
                } while (*((uint8 *)&spawn_file_operation + value_129 + 96));
                LOW8(current_saved_list_header) = (uint8)memcpy(pointer_19, spooner_data_2f3008, value_129);
                spawn_file_operation = 0;
                goto LABEL_487;
            }
            return current_saved_list_header;
        }
        if (!current_spawn_file_delete_step)
            return current_saved_list_header;
        if (current_spawn_file_delete_step == 1) {
            if (outfit_file_request)
                return current_saved_list_header;
        } else {
            if (garage_io_operation)
                return current_saved_list_header;
            if (!is_garage_file_loaded)
                return current_saved_list_header;
            LOW32(current_saved_list_header) = get_selected_garage_slot();
            if ((uint32)current_saved_list_header != garage_last_io_kind)
                return current_saved_list_header;
        }
        LOW32(current_saved_list_header) = find_next_used_slot(current_spawn_file_delete_step, spawn_file_slot_cursor);
        if ((current_saved_list_header & 0x80000000) != 0LL) {
            spawn_file_delete_step = 0;
            if (spawn_file_slot_cursor)
                return current_saved_list_header;
            text_31 = translate_text("no slots saved");
            set_spawn_status_text(&spawn_file_status_text, text_31, -1);
            text_25 = "no slots saved";
            goto LABEL_631;
        }
        current_spawn_file_load_step_5 = (current_spawn_file_delete_step << 8) | 0x100F;
        LOW32(current_saved_list_header) = atomic_compare_exchange(&spawn_file_load_step, current_spawn_file_load_step_5, 0);
        if ((uint32)current_saved_list_header)
            return current_saved_list_header;
        current_spawn_file_list_data_4 = spawn_file_list_data;
        used_slot = find_next_used_slot(current_spawn_file_delete_step, spawn_file_slot_cursor);
        current_spawn_queue_state_15 = current_spawn_file_delete_step;
    } else {
        current_spawn_file_load_step_5 = (current_spawn_queue_state_15 << 8) | 0xF;
        LOW32(current_saved_list_header) = atomic_compare_exchange(&spawn_file_load_step, current_spawn_file_load_step_5, 0);
        if ((uint32)current_saved_list_header)
            return current_saved_list_header;
        int_2f3040 = 0;
        current_spawn_file_list_data_4 = spawn_file_list_data;
        used_slot = 10;
        if (current_spawn_queue_state_15 == 1)
            used_slot = 31;
    }
    value_117 = (uint8)spawned_entity_slot_3;
    pointer_18 = (uint8 *)(current_spawn_file_list_data_4 + 16);
    LOW32(current_spawn_queue_state_21) = current_spawn_queue_state_15;
    entity_20 = current_spawn_file_list_data_4;
    AT(uint128, current_spawn_file_list_data_4, 72) = 0u;
    AT(uint128, current_spawn_file_list_data_4, 88) = 0u;
    AT(uint128, current_spawn_file_list_data_4, 48) = 0u;
    AT(uint128, current_spawn_file_list_data_4, 64) = 0u;
    AT(uint128, current_spawn_file_list_data_4, 16) = 0u;
    AT(uint128, current_spawn_file_list_data_4, 32) = 0u;
    AT(uint8, current_spawn_file_list_data_4, 99) = current_spawn_queue_state_15;
    AT(uint128, current_spawn_file_list_data_4, 48) = *(uint128 *)ymmword_2E0EA0.m256_f32;
    amount_1 = *(double *)((char *)&ymmword_2E0EA0.m256_f32[3] + 3);
    AT(uint128, current_spawn_file_list_data_4, 63) = *(uint128 *)((char *)&ymmword_2E0EA0.m256_f32[3] + 3);
    if ((value_117 & (current_spawn_queue_state_15 == 1) & ((uint32)used_slot < 0x1E)) != 1) {
        if ((value_117 & 1) != 0)
            goto LABEL_673;
        AT(uint128, current_spawn_file_list_data_4, 31) = *(int128 *)((char *)&block_2f36d0 + 15);
        amount_1 = *(double *)&block_2f36d0;
        *(uint128 *)pointer_18 = block_2f36d0;
        if (current_spawn_queue_state_15 == 1) {
            if (!(uint32)save_player_outfit_slot(0x1Fu))
                goto LABEL_727;
        LABEL_710:
            if (used_slot <= 30) {
                current_outfit_config_data = outfit_config_data;
            LABEL_716:
                value_131 = 16LL * used_slot;
                AT(uint64, current_spawn_file_list_data_4, 80) = *(uint64 *)(current_outfit_config_data + value_131 + 16);
                AT(uint32, current_spawn_file_list_data_4, 88) = *(uint32 *)(current_outfit_config_data + value_131 + 28);
                value_130 = *(uint16 *)(current_outfit_config_data + value_131 + 26);
                AT(uint16, current_spawn_file_list_data_4, 96) = value_130;
                text_30 = (char *)(current_outfit_config_data + 8LL * *(uint16 *)(current_outfit_config_data + value_131 + 24) + 3072);
            } else {
                current_captured_outfit_buffer_2 = captured_outfit_buffer;
                AT(uint64, current_spawn_file_list_data_4, 80) = *(uint64 *)captured_outfit_buffer;
                AT(uint32, current_spawn_file_list_data_4, 88) = AT(uint32, current_captured_outfit_buffer_2, 12);
                value_130 = AT(uint16, current_captured_outfit_buffer_2, 10);
                text_30 = (char *)(current_captured_outfit_buffer_2 + 16);
                AT(uint16, current_spawn_file_list_data_4, 96) = value_130;
            }
            LOW8(current_saved_list_header) =
                (uint8)memcpy((uint128 *)(current_spawn_file_list_data_4 + 104), text_30, 8 * (uint32)value_130);
        LABEL_718:
            current_spawn_queue_state_15 = current_spawn_queue_state_21;
        LABEL_719:
            if (current_spawn_queue_state_15 != 2 && !AT(uint16, current_spawn_file_list_data_4, 96))
                goto LABEL_721;
            goto LABEL_487;
        }
        if (current_spawn_queue_state_15 != 2)
            goto LABEL_728;
        amount_1 = 0.0;
        *(uint128 *)&model_hash_9.m256_f32[4] = 0u;
        if (!(uint32)get_player_position(&model_hash_8, &model_hash_7))
            goto LABEL_727;
        get_ped_vehicle(&model_hash_8, &model_hash_9);
        car_to_garage = save_current_car_to_garage((int128 *)&model_hash_9, &loc_A, 0.0);
        current_spawn_queue_state_15 = current_spawn_queue_state_21;
        if (!car_to_garage)
            goto LABEL_727;
    LABEL_680:
        value_123 = 1016LL * used_slot;
        current_garage_file_buffer = garage_file_buffer;
        current_garage_file_io_request_2 = garage_file_io_request;
        value_111 = used_slot == 10;
        used_slot_2 = used_slot;
        value_124 = (char)spawned_entity_slot_3;
        current_garage_file_io_request_3 = garage_file_buffer + value_123 + 16;
        if (value_111)
            current_garage_file_io_request_3 = garage_file_io_request;
        AT(uint64, current_spawn_file_list_data_4, 80) = *(uint64 *)current_garage_file_io_request_3;
        AT(uint8, current_spawn_file_list_data_4, 98) = AT(uint8, current_garage_file_io_request_3, 10);
        for (kk = 0;; ++kk) {
            current_garage_file_io_request_4 = current_garage_file_buffer + value_123 + 16;
            if (used_slot_2 == 10)
                current_garage_file_io_request_4 = current_garage_file_io_request_2;
            current_saved_list_header = AT(uint16, current_garage_file_io_request_4, 8);
            if (kk >= current_saved_list_header || kk > 0xF9) {
                current_spawn_file_list_data_4 = entity_20;
                goto LABEL_719;
            }
            value_125 = *(uint32 *)(current_garage_file_io_request_4 + 4 * kk + 16);
            if ((value_124 & 1) == 0)
                goto LABEL_693;
            vehicle_model_info = find_vehicle_model_info(value_125);
            if (vehicle_model_info) {
                current_spawn_queue_state_15 = current_spawn_queue_state_21;
                if (AT(uint8, vehicle_model_info, 25) != 1)
                    goto LABEL_694;
                model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
                is_model_saveable_2 = is_model_saveable(model_info_type_hash);
            } else {
                is_model_saveable_2 = is_missing_part_code(value_125);
            }
            current_spawn_queue_state_15 = current_spawn_queue_state_21;
            if (is_model_saveable_2) {
            LABEL_693:
                entity_17 = entity_20;
                value_126 = AT(uint16, entity_20, 96);
                *(uint32 *)(entity_20 + 8 * value_126 + 104) = value_125;
                *(uint32 *)(entity_17 + 8 * value_126 + 108) = 0;
                AT(uint16, entity_17, 96) = value_126 + 1;
            }
        LABEL_694:
            current_garage_file_io_request_2 = garage_file_io_request;
            current_garage_file_buffer = garage_file_buffer;
        }
    }
    current_outfit_config_data = outfit_config_data;
    value_118 = 24LL * (uint32)used_slot;
    if (*(uint8 *)(outfit_config_data + value_118 + 2352)) {
        value_119 = outfit_config_data + value_118 + 2352;
        AT(uint64, current_spawn_file_list_data_4, 32) = AT(uint64, value_119, 16);
        *(uint128 *)&amount_1 = *(uint128 *)value_119;
        *(uint128 *)pointer_18 = *(uint128 *)value_119;
        spawn_file_slot_cursor = used_slot + 1;
        goto LABEL_716;
    }
LABEL_673:
    text_29 = "Garage slot ";
    if (current_spawn_queue_state_15 == 1)
        text_29 = "Outfit slot ";
    append_string_2 = append_string(pointer_18, text_29);
    value_122 = 0;
    if ((uint32)current_spawn_queue_state_21 == 2)
        value_122 = 10 * garage_last_io_kind;
    append_number(append_string_2, value_122 + used_slot + 1);
    current_spawn_queue_state_15 = current_spawn_queue_state_21;
    spawn_file_slot_cursor = used_slot + 1;
    if ((uint32)current_spawn_queue_state_21 == 1)
        goto LABEL_710;
    if ((uint32)current_spawn_queue_state_21 == 2) {
        amount_1 = 0.0;
        memset(&model_hash_9, 0, sizeof(model_hash_9));
        goto LABEL_680;
    }
LABEL_728:
    if (current_spawn_queue_state_15 <= 3) {
        current_outfit_config_data_2 = outfit_config_data;
        for (mm = 0; mm != 230; ++mm) {
            LOW16(current_saved_list_header) = AT(uint16, current_spawn_file_list_data_4, 96);
            value_136 = *(uint64 *)(current_outfit_config_data_2 + 8 * mm + 512);
            if (!value_136 || (uint16)current_saved_list_header >= 0xFFu)
                goto LABEL_753;
            if (!(uint32)is_model_allowed(value_136)) {
                value_137 = AT(uint16, current_spawn_file_list_data_4, 96);
                value_138 = *(uint64 *)(current_outfit_config_data_2 + 8 * mm + 512);
                value_139 = AT(uint16, current_spawn_file_list_data_4, 96);
                *(uint32 *)(current_spawn_file_list_data_4 + 8 * value_137 + 104) = value_138;
                AT(uint16, current_spawn_file_list_data_4, 96) = value_139 + 1;
                *(uint32 *)(current_spawn_file_list_data_4 + 8 * value_137 + 108) = HIGH32(value_138);
            }
            current_spawn_queue_state_15 = current_spawn_queue_state_21;
        }
        LOW16(current_saved_list_header) = AT(uint16, current_spawn_file_list_data_4, 96);
    LABEL_753:
        current_favorite_vehicle_list = favorite_vehicle_list;
        value_140 = 0;
        value_141 = favorite_vehicle_list + 16;
        while (1) {
            if ((uint16)current_saved_list_header > 0xFEu)
                goto LABEL_719;
            LOW32(current_saved_list_header) = find_nth_saved_item(0, value_140);
            if ((current_saved_list_header & 0x80000000) != 0LL)
                break;
            value_142 = AT(uint16, current_spawn_file_list_data_4, 96);
            current_spawn_queue_state_15 = current_spawn_queue_state_21;
            ++value_140;
            current_saved_list_header = 32LL * (uint32)current_saved_list_header;
            *(uint32 *)(current_spawn_file_list_data_4 + 8 * value_142 + 104) = AT(uint32, value_141, current_saved_list_header);
            value_143 = *(uint32 *)(current_favorite_vehicle_list + current_saved_list_header + 20);
            LOW16(current_saved_list_header) = value_142 + 1;
            AT(uint16, current_spawn_file_list_data_4, 96) = value_142 + 1;
            *(uint32 *)(current_spawn_file_list_data_4 + 8 * value_142 + 108) = value_143;
        }
        current_spawn_queue_state_15 = current_spawn_queue_state_21;
        if (AT(uint16, current_spawn_file_list_data_4, 96))
            goto LABEL_719;
        text_32 = translate_text("no favorites yet: Square on a model");
        LOW8(current_saved_list_header) = set_spawn_status_text(&spawn_file_status_text, text_32, -1);
        goto LABEL_718;
    }
    current_spawn_file_list_data_7 = spawn_file_list_data;
    LOW32(value_169) = 0;
    LOW32(text_33) = 0;
    amount_1 = 0.0;
    value_132 = 3856;
    value_133 = 0;
    *(uint128 *)&model_hash_9.m256_f32[4] = 0u;
    model_hash_7 = 0u;
    pointer_21 = (uint32 *)(spawn_file_list_data + 19752);
    value_134 = spawn_file_list_data + 19768;
    entity_19 = spawn_file_list_data + 19752;
    while (value_132) {
        *pointer_21++ = 0;
        --value_132;
    }
    LOW32(current_saved_list_header) = get_player_position(&model_hash_8, value_134);
    if (!(uint32)current_saved_list_header)
        goto LABEL_820;
    get_ped_vehicle(&model_hash_8, &model_hash_9);
    if ((uint32)current_spawn_queue_state_21 == 5) {
        if (!get_entity_from_handle(&model_hash_9) && selected_spooner_list == 4) {
            *(uint128 *)&amount_1 = spawned_ped_handles[selected_spooner_index];
            *(uint128 *)model_hash_9.m256_f32 = *(uint128 *)&amount_1;
        }
        tracked_entity_slot_6 = find_tracked_entity_slot((int64 *)&model_hash_9, (uint32 *)&text_33);
        value_133 = 0;
        value_135 = 0;
        if (tracked_entity_slot_6 >= 0)
            value_135 = text_33;
        LOW32(current_saved_list_header) =
            add_entity_to_map_save(value_135, tracked_entity_slot_6, (int64 *)&model_hash_9, 2, 0, (int *)&value_169, amount_1);
        current_spawn_file_list_data_4 = entity_20;
        if ((uint32)current_saved_list_header)
            goto LABEL_820;
        AT(uint8, current_spawn_file_list_data_7, 19850) = -1;
        AT(uint8, current_spawn_file_list_data_7, 19847) &= 0xAFu;
        AT(uint32, current_spawn_file_list_data_7, 19756) = is_protection_detail_enabled != 0;
        if (protection_target_player < 0) {
            current_protection_target_player = 0;
        } else if (protection_target_player <= 100) {
            current_protection_target_player = protection_target_player;
        } else {
            current_protection_target_player = 100;
        }
        AT(uint32, current_spawn_file_list_data_7, 19764) = current_protection_target_player;
        if ((uint32)get_vehicle_trailer(&model_hash_9, &model_hash_7)) {
            LOW32(current_saved_list_header) = save_selected_entity(&model_hash_7, &value_169);
            if ((current_saved_list_header & 0x80000000) != 0LL)
                goto LABEL_818;
            value_144 = current_spawn_file_list_data_7 + 19784;
            value_145 = 96LL * (uint32)current_saved_list_header;
            *(uint8 *)(value_144 + value_145 + 66) = 0;
            *(uint8 *)(value_144 + value_145 + 63) = *(uint8 *)(current_spawn_file_list_data_7 + 19784 + value_145 + 63) & 0x8F | 0x20;
        }
    }
    current_spawned_ped_handles = spawned_ped_handles;
    for (nn = 0; nn != 8; ++nn) {
        if ((uint32)current_spawn_queue_state_21 == 4 ||
            (uint32)is_attached_to_listed_entity(4, (uint32)nn, current_spawned_ped_handles, &model_hash_9, &model_hash_7)) {
            entity_18 = get_entity_from_handle(current_spawned_ped_handles);
            if ((uint32)is_entity_vehicle(entity_18)) {
                LOW32(current_saved_list_header) = save_selected_entity(current_spawned_ped_handles, &value_169);
                if ((current_saved_list_header & 0x80000000) != 0LL)
                    goto LABEL_818;
            }
        }
        current_spawned_ped_handles += 2;
    }
    value_146 = current_spawn_file_list_data_7 + 19784;
    if ((uint32)current_spawn_queue_state_21 == 4) {
        value_147 = 35176;
        for (i1 = 0; i1 < *(uint32 *)entity_19; ++i1) {
            if ((uint32)get_vehicle_trailer((uint128 *)(value_147 + spawn_file_list_data), &model_hash_6)) {
                LOW32(current_saved_list_header) = save_selected_entity(&model_hash_6, &value_169);
                if ((current_saved_list_header & 0x80000000) != 0LL)
                    goto LABEL_818;
                value_148 = 96LL * (uint32)current_saved_list_header;
                *(uint8 *)(value_146 + value_148 + 66) = i1;
                *(uint8 *)(value_146 + value_148 + 63) = *(uint8 *)(value_146 + value_148 + 63) & 0x8F | 0x20;
            }
            value_147 += 16;
        }
    }
    value_166 = value_146;
    tracked_entity_slot_7 = 0;
    value_149 = 0;
    tracked_entity_slot_11 = 0;
    while (2) {
        if (tracked_entity_slot_7 != 32) {
            current_spawned_entity_handles = spawned_entity_handles;
            value_150 = spawned_entity_handles + value_149;
            if (!(uint32)is_in_spawned_list(spawned_entity_handles + value_149)) {
                if ((uint32)current_spawn_queue_state_21 == 4)
                    goto LABEL_784;
                if ((uint32)is_attached_to_listed_entity(1, (uint32)tracked_entity_slot_7, value_150, &model_hash_9, &model_hash_7)) {
                    current_spawned_entity_handles = spawned_entity_handles;
                LABEL_784:
                    add_entity_to_map_save(1, tracked_entity_slot_7, (int64 *)(value_149 + current_spawned_entity_handles), 3,
                                           (int64)tracked_entity_slot_11 + spooner_catalog_items, (int *)&value_169, amount_1);
                }
            }
            tracked_entity_slot_11 = (int128 *)((char *)tracked_entity_slot_11 + 40);
            ++tracked_entity_slot_7;
            value_149 += 16;
            continue;
        }
        break;
    }
    current_spawned_ped_slot_ids = (int16 *)&spawned_ped_slot_ids;
    tracked_entity_slot_8 = 0;
    current_spawn_queue_state_20 = current_spawn_queue_state_21;
    value_151 = 0;
    while (tracked_entity_slot_8 != 32) {
        current_spawned_ped_first_mask_2 = spawned_ped_first_mask;
        if (!_bittest(&current_spawned_ped_first_mask_2, tracked_entity_slot_8)) {
            if (current_spawn_queue_state_20 == 4 ||
                (is_attached_to_listed_entity_2 = is_attached_to_listed_entity(2, (uint32)tracked_entity_slot_8,
                                                                               value_151 + bodyguard_handles, &model_hash_9, &model_hash_7),
                 current_spawn_queue_state_20 = current_spawn_queue_state_21, is_attached_to_listed_entity_2)) {
                to_option_index = *current_spawned_ped_slot_ids;
                pointer_22 = (int64 *)(value_151 + bodyguard_handles);
                if (to_option_index < 0)
                    catalog_entry_name = 0;
                else
                    catalog_entry_name = get_catalog_entry_name(to_option_index);
                add_entity_to_map_save(2, tracked_entity_slot_8, pointer_22, 1, catalog_entry_name, (int *)&value_169, amount_1);
                current_spawn_queue_state_20 = current_spawn_queue_state_21;
            }
        }
        ++tracked_entity_slot_8;
        value_151 += 16;
        ++current_spawned_ped_slot_ids;
    }
    value_152 = 0;
    while (2) {
        value_153 = value_166;
        value_154 = *(uint32 *)entity_19;
        if (value_152 >= value_154) {
            LOW32(current_saved_list_header) = validate_saved_attachment_tree((uint32 *)entity_19, current_spawn_queue_state_20);
            if (!(uint32)current_saved_list_header)
                goto LABEL_818;
            write_log_line("sx: save kind %d: %d entries, %d parts", current_spawn_queue_state_21, value_154, value_169);
            LOW8(current_saved_list_header) = entity_19;
            value_133 = *(uint16 *)entity_19;
        } else {
            value_155 = 96 * value_152;
            current_spawn_file_list_data_8 = spawn_file_list_data;
            if (current_spawn_queue_state_20 != 4 || (*(uint8 *)(value_166 + value_155 + 63) & 0x40) == 0)
                goto LABEL_802;
            LOW32(current_saved_list_header) = save_selected_entity(spawn_file_list_data + 16 * value_152 + 36328, &value_169);
            if ((current_saved_list_header & 0x80000000) == 0LL) {
                current_spawn_file_list_data_8 = spawn_file_list_data;
                current_spawn_queue_state_20 = current_spawn_queue_state_21;
            LABEL_802:
                value_156 = value_153 + value_155;
                value_157 = 0;
                value_158 = value_156;
                value_159 = AT(uint8, value_156, 66);
                current_current_vehicle_handle_8 = 16 * value_152;
                pointer_23 = (int64 *)(current_spawn_file_list_data_8 + 16 * value_152 + 36328);
                spawned_entity_slot_2 = (uint64 *)(current_spawn_file_list_data_8 + 35176);
                tracked_entity_slot_11 = (int128 *)pointer_23;
                tracked_entity_slot_10 = spawned_entity_slot_2;
                while (1) {
                    if (value_159 != -3)
                        goto LABEL_815;
                    if (value_157 >= *(uint32 *)entity_19)
                        break;
                    value_159 = -3;
                    if (value_152 != value_157) {
                        is_same_handle_6 = is_same_handle(spawned_entity_slot_2, tracked_entity_slot_11);
                        current_spawn_queue_state_20 = current_spawn_queue_state_21;
                        if (is_same_handle_6) {
                            value_159 = value_157;
                            AT(uint8, value_158, 66) = value_157;
                        }
                    }
                    ++value_157;
                    spawned_entity_slot_2 += 2;
                }
                tracked_entity_slot_9 = (uint64 *)((char *)tracked_entity_slot_10 + current_current_vehicle_handle_8);
                LOW32(model_hash_6) = 0;
                LOW32(current_saved_list_header) = find_tracked_entity_slot(
                    (uint64 *)((char *)tracked_entity_slot_10 + current_current_vehicle_handle_8), (uint32 *)&model_hash_6);
                if ((current_saved_list_header & 0x80000000) != 0LL) {
                    current_spawn_queue_state_20 = current_spawn_queue_state_21;
                    if ((uint32)current_spawn_queue_state_21 == 5)
                        goto LABEL_818;
                } else {
                    current_saved_list_header = get_spawned_entity_state(model_hash_6, current_saved_list_header, tracked_entity_slot_9, 0);
                    current_spawn_queue_state_20 = current_spawn_queue_state_21;
                    if ((uint32)current_spawn_queue_state_21 == 5 ||
                        current_saved_list_header && AT(uint8, current_saved_list_header, 62) == 4)
                        goto LABEL_818;
                }
            LABEL_815:
                ++value_152;
                continue;
            }
        LABEL_818:
            value_133 = 0;
        }
        break;
    }
    current_spawn_file_list_data_4 = entity_20;
LABEL_820:
    value_111 = (uint32)current_spawn_queue_state_21 == 5;
    AT(uint16, current_spawn_file_list_data_4, 96) = value_133;
    if (value_111 && value_133) {
        current_saved_list_header = AT(uint64, spawn_file_list_data, 19784);
        AT(uint64, current_spawn_file_list_data_4, 80) = current_saved_list_header;
        goto LABEL_487;
    }
    AT(uint64, current_spawn_file_list_data_4, 80) = 0;
    if (!value_133) {
    LABEL_721:
        if (((uint8)spawned_entity_slot_3 & 1) != 0) {
            text_13 = "An old slot cannot be written";
            spawn_file_delete_step = 0;
            goto LABEL_507;
        }
    LABEL_727:
        text_13 = "Nothing to save";
    LABEL_507:
        text_14 = translate_text(text_13);
    LABEL_614:
        LOW8(current_saved_list_header) = show_refusal_message(text_14);
        goto LABEL_615;
    }
LABEL_487:
    if (!loader_file_channel) {
        spooner_int_2ffef0 = 0;
        goto LABEL_615;
    }
    value_99 = (current_spawn_file_load_step_5 >> 8) & 0xF;
    current_spawn_file_load_step_2 = (uint8)current_spawn_file_load_step_5;
    if (!spooner_int_2ffef0) {
        value_102 = (uint8)current_spawn_file_load_step_5 ^ 0xE;
        value_103 = HIGH16(current_spawn_file_load_step_5);
        if (value_102 | value_99 ^ 1 | current_spawn_file_load_step_5 & 0xF000) {
            if ((uint8)current_spawn_file_load_step_5 == 19 || (uint8)current_spawn_file_load_step_5 == 15) {
            LABEL_659:
                current_spawn_file_list_data_2 = spawn_file_list_data;
                if (!(value_99 ^ 3 | value_102))
                    AT(uint32, spawn_file_list_data, 100) = value_103 & 0xFF00;
                goto LABEL_661;
            }
            if ((uint8)current_spawn_file_load_step_5 == 13) {
                current_spawn_file_list_data_2 = spawn_file_list_data;
                AT(uint128, spawn_file_list_data, 72) = 0u;
                AT(uint128, current_spawn_file_list_data_2, 88) = 0u;
                AT(uint128, current_spawn_file_list_data_2, 48) = 0u;
                AT(uint128, current_spawn_file_list_data_2, 64) = 0u;
                AT(uint128, current_spawn_file_list_data_2, 16) = 0u;
                AT(uint128, current_spawn_file_list_data_2, 32) = 0u;
                AT(uint8, current_spawn_file_list_data_2, 99) = value_99;
            LABEL_661:
                value_121 = 19752;
                if (value_99 >= 4)
                    value_121 = 35176;
                LOW8(current_saved_list_header) =
                    send_loader_file_request(&spooner_data_2ffee8, loader_file_channel, current_spawn_file_load_step_2,
                                             (uint32 *)current_spawn_file_list_data_2, value_121, 0);
                return current_saved_list_header;
            }
        } else {
            if (spawn_file_menu_generation != menu_page_open_count || !is_menu_open || menu_page_number != 245 || spawn_file_page_id ||
                !(uint32)get_player_position((int128 *)&model_hash_9, &model_hash_8)) {
                text_13 = "Page or player changed meanwhile";
                goto LABEL_507;
            }
            spawn_file_tracked_entity = *(uint128 *)model_hash_9.m256_f32;
        }
        if (spawn_file_state != value_99 || (uint8)value_103 >= (uint32)spawn_file_progress_count) {
            if (!(value_99 ^ 3 | value_102))
                *(uint32 *)saved_list_header = 0;
            text_13 = "The file list changed: try again";
            goto LABEL_507;
        }
        current_spawn_file_list_data_5 = (uint128 *)spawn_file_list_data;
        value_120 = 88LL * (uint8)value_103;
        wide_3 = *(uint128 *)(spawn_file_list_data + value_120 + 2168);
        wide_2 = *(uint128 *)(spawn_file_list_data + value_120 + 2152);
        wide_5 = *(uint128 *)(spawn_file_list_data + value_120 + 2200);
        wide_4 = *(uint128 *)(spawn_file_list_data + value_120 + 2184);
        wide_6 = *(uint128 *)(spawn_file_list_data + value_120 + 2224);
        AT(uint128, spawn_file_list_data, 72) = *(uint128 *)(spawn_file_list_data + value_120 + 2208);
        *(uint128 *)((char *)current_spawn_file_list_data_5 + 88) = wide_6;
        current_spawn_file_list_data_5[3] = wide_4;
        current_spawn_file_list_data_5[4] = wide_5;
        current_spawn_file_list_data_5[1] = wide_2;
        current_spawn_file_list_data_5[2] = wide_3;
        goto LABEL_659;
    }
    LOW32(current_saved_list_header) = poll_loader_file_reply(&spooner_data_2ffee8, loader_file_channel, &model_hash_7, &model_hash_6);
    if (!(uint32)current_saved_list_header)
        return current_saved_list_header;
    spooner_int_2ffef0 = 0;
    if ((uint32)current_saved_list_header == -1)
        return current_saved_list_header;
    if ((current_saved_list_header & 0x80000000) != 0LL) {
        LOW32(model_hash_7) = -60;
        value_100 = -60;
    } else {
        value_100 = model_hash_7;
    }
    current_spawn_file_list_data_3 = (uint32 *)spawn_file_list_data;
    current_spawn_file_load_step_4 = current_spawn_file_load_step_5;
    write_log_line("cxml: op %d kind %d res %d n %d bad %d", current_spawn_file_load_step_2, value_99, value_100,
                   AT(uint32, spawn_file_list_data, 4), AT(uint32, spawn_file_list_data, 8));
    if (!value_100 && current_spawn_file_load_step_2 == 14) {
        if (value_99 == 1) {
            if (spawn_file_menu_generation == menu_page_open_count && is_menu_open && menu_page_number == 245 &&
                spawn_file_page_id == current_spawn_file_load_step_4 >> 12) {
                value_108 = spawn_file_state != 1;
                goto LABEL_582;
            }
        LABEL_638:
            text_11 = "Page or player changed meanwhile";
        LABEL_485:
            text_12 = translate_text(text_11);
            LOW8(current_saved_list_header) = show_refusal_message(text_12);
            ++game_native_call_count;
            goto LABEL_615;
        }
        value_108 = 0;
    LABEL_582:
        if (value_99 != 1 || value_108 || (current_spawn_file_load_step_4 & 0xF000) != 0) {
            if (value_108)
                goto LABEL_638;
            if (value_99 != 1) {
            LABEL_635:
                LOW32(current_saved_list_header) = load_spawn_file_step(value_99, current_spawn_file_load_step_4 >> 12, amount_1);
                if (!(uint32)current_saved_list_header)
                    goto LABEL_615;
                if ((uint32)current_saved_list_header != 2) {
                    LOW8(current_saved_list_header) = current_spawn_file_load_step_5;
                    spawn_file_load_step = current_spawn_file_load_step_5 + 0x1000000;
                }
                return current_saved_list_header;
            }
        } else if (!(uint32)get_player_position((int128 *)&model_hash_9, &model_hash_8) ||
                   !are_handles_equal_1bfc0d(&model_hash_9, &spawn_file_tracked_entity)) {
            goto LABEL_638;
        }
        HIGH8(spawn_file_load_flags) = 0;
        goto LABEL_635;
    }
    if (value_100) {
        text_19 = "Rename failed. Reload folder";
        text_20 = "file error";
        if (value_100 == -17)
            text_19 = "Name already in use";
        value_109 = -value_100;
        if (value_100 == -22) {
            text_20 = "loader update needed";
            value_109 = -1;
        }
        if (current_spawn_file_load_step_2 == 19) {
            text_20 = (char *)text_19;
            value_109 = -1;
        }
        text_21 = translate_text(text_20);
        set_spawn_status_text(&spawn_file_status_text, text_21, value_109);
        if (current_spawn_file_load_step_2 == 13 || value_100 == -3) {
            value_110 = 0;
            spawn_file_progress_count = 0;
            if (current_spawn_file_load_step_2 == 13)
                value_110 = value_99;
            spawn_file_state = value_110;
        }
        LOW8(current_saved_list_header) = current_spawn_file_load_step_2 ^ 0xE;
        if (current_spawn_file_load_step_2 ^ 0xE | value_99 ^ 3 | current_spawn_file_load_step_5 & 0xF000) {
            spawn_file_delete_step = 0;
            if (current_spawn_file_load_step_2 == 13)
                goto LABEL_615;
        } else {
            *(uint32 *)saved_list_header = 0;
            spawn_file_delete_step = 0;
        }
        text_14 = text_21;
        goto LABEL_614;
    }
    if ((uint8)current_spawn_file_load_step_4 == 19 ||
        (uint8)current_spawn_file_load_step_4 == 15 && (current_spawn_file_load_step_4 & 0xF000) == 0)
        play_ui_sound(3);
    value_116 = 0;
    if (current_spawn_file_list_data_3[1] < 0xC9u)
        value_116 = current_spawn_file_list_data_3[1];
    spawn_file_progress_count = value_116;
    spawn_file_total_count = current_spawn_file_list_data_3[3];
    spawn_file_state = value_99;
    if (AT(uint8, spawn_file_list_data, 48) && !int_2f3040 && !int_2e0e14) {
        wide_1 = AT(uint128, spawn_file_list_data, 64);
        *(uint128 *)ymmword_2E0EA0.m256_f32 = AT(uint128, spawn_file_list_data, 48);
        *(uint128 *)&ymmword_2E0EA0.m256_f32[4] = wide_1;
    }
    text_23 = "files (bad ones: loader.log):";
    if (!current_spawn_file_list_data_3[2])
        text_23 = "files:";
    text_24 = translate_text(text_23);
    LOW8(current_saved_list_header) = set_spawn_status_text(&spawn_file_status_text, text_24, current_spawn_file_list_data_3[3]);
LABEL_615:
    spawn_file_load_step = 0;
    return current_saved_list_header;
}

extern _UNKNOWN loc_270C;
extern Vec256 ymmword_2ED3A0;
extern _UNKNOWN loc_A;

// Runs the object spooner with free camera, placing, attaching and favourites.
char update_spooner_mode(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, current_held_object_distance, vector_24,
        vector_25, vector_26, vector_27, current_placement_third_value;
    Vec128 current_placement_third_value_2, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35,
        vector_36, vector_37, vector_38, vector_39, vector_40;
    Vec128 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51,
        vector_52, vector_54, vector_55;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, current_raycast_hit_position_z_2, vector_63;
    uint32 value_1, tracked_entity_slot, value_7, value_9, value_11, value_23, value_25, entity_record_index, current_selected_spooner_list,
        current_selected_spooner_index, value_33, current_edited_entity_list, current_spooner_catalog_page_offset, value_52;
    uint32 value_69, value_74, value_75, value_77, value_88, value_89, value_104, i4, value_110, value_116, value_118,
        current_edited_entity_index_3, current_edited_entity_list_3, value_121;
    uint32 value_130, value_141, value_149, value_167, value_168, value_169;
    int value_2, value_3, value_4, value_6, current_spooner_camera_switch_state, current_scaled_bodyguard_mask, current_is_menu_open,
        value_17, value_18, value_20, value_21, value_24, raycast_between_points_2, value_28;
    int value_29, value_30, value_31, moving_entity, current_is_edited_entity_new, current_edited_entity_index, catalog_category_count,
        value_36, catalog_category_count_2, value_37, value_38, current_spooner_catalog_item_index, value_41, value_42;
    int tracked_entity_slot_8, value_43, current_is_spooner_edit_button_down, entity_action_flags, value_44, value_47, value_48, value_51,
        current_held_object_height_offset, value_54, current_is_edited_entity_new_2, current_placement_move_mode, raycast_between_points_3,
        value_65;
    int value_78, value_79, value_81, value_85, current_esp_box_style, current_selection_box_kind, current_selection_box_color_index,
        entity_action_flags_2, value_90, current_spooner_pad_button_bits, current_spooner_snap_mode, value_92, is_valid, is_valid_2;
    int value_96, is_valid_3, value_98, value_103, value_105, value_109, current_spooner_catalog_page_offset_2, value_112,
        current_spooner_catalog_page_offset_3, raycast_between_points_4, value_119, value_120, tracked_entity_slot_10,
        tracked_entity_slot_12;
    int current_spooner_selected_record_index, current_edited_entity_index_4, current_edited_entity_index_5,
        current_is_edit_of_spawned_copy, current_spooner_catalog_page_offset_4, value_124, value_126, value_127, entity_action_flags_4,
        aimed_entity_2, aimed_entity_3, value_129, current_edited_entity_index_6, current_edited_entity_index_7;
    int moving_entity_2, value_133, value_138, catalog_index, value_142, current_spooner_selected_record_index_2, value_147, value_148,
        value_153, value_154, current_raycast_hit_position_z, value_157, value_158, value_164;
    int value_165, tracked_entity_slot_17, current_edited_entity_list_4, current_spooner_pad_button_bits_2, current_edited_entity_index_8;
    int64 i, value_5, j, current_entity_extra_value_table, entity, entity_2, value_12, m, entity_3, spawned_entity_slot, listed_entity, ii,
        value_26, entity_4;
    int64 listed_entity_2, entity_5, entity_6, entity_7, category_item_count_2, category_item, listed_entity_4, entity_8, entity_9,
        capture_entity_transform_2, current_spooner_rotation_mode, value_39, value_40, listed_entity_5;
    int64 tracked_entity_slot_9, kk, mm, nn, value_55, value_58, value_61, value_63, entity_11, entity_12, value_71, value_72, value_76,
        entity_13;
    int64 value_80, value_82, value_83, value_84, value_87, i1, i2, value_91, i3, value_94, value_95, listed_entity_6, listed_entity_7,
        listed_entity_8;
    int64 current_edited_entity_index_2, listed_entity_9, entity_14, step_catalog_selection_2, step_catalog_selection_3,
        spawned_entity_state, i5, i6, aimed_entity, spawned_entity_state_2, i7, listed_entity_10, value_122, value_123;
    int64 listed_entity_11, listed_entity_12, value_128, listed_entity_13, listed_entity_14, value_131, value_132, jj, value_134, value_135,
        value_136, value_139, value_140, value_143;
    int64 model_hash, step_catalog_selection_4, current_spawn_parent_table, value_144, listed_entity_15, aimed_entity_4, entity_15,
        aimed_entity_5, entity_16, aimed_entity_6, listed_entity_16, spawned_entity_state_3, text_32, text_33;
    int64 listed_entity_17, value_155, text_34, current_raycast_hit_position_xy_3, text_35, value_159, value_161,
        current_placement_position_xy_4, value_166, listed_entity_18, listed_entity_19;
    char value_8, value_13, value_14, value_34, value_59, value_62, value_66, entity_action_flags_3, entity_alpha, value_102, value_111,
        value_114, value_125, value_137;
    char value_146, value_150, value_151;
    bool value_10, value_16, value_19, listed_entity_3, value_35, value_56, value_57, value_68, value_108, value_113, value_117, value_171;
    int64 value_15, value_22, value_27, value_32, value_170;
    uint128 wide_1, wide_10;
    uint64 n, value_45, value_50, current_edited_entity_list_2, value_60, value_70, value_73, value_93, k, value_152,
        current_placement_position_xy_2, current_placement_position_xy_3, value_156, value_162;
    uint64 value_163;
    int tracked_entity_slot_3, tracked_entity_slot_7, category_item_count, place_held_object_2;
    double atan2_approx_2, current_grab_offset_z, current_placement_zoom_value, amount_37;
    float amount_1, amount_2, amount_3, snap_value_to_step_2, amount_4, current_edit_start_flags, spooner_move_speed, amount_5, amount_6,
        amount_7, amount_8, snap_value_to_step_3, wrap_angle_degrees_2, amount_9;
    float wrap_angle_degrees_3, snap_value_to_step_4, amount_10, amount_11, amount_12, distance_between_points, amount_13, amount_14,
        snap_value_to_step_5, snap_value_to_step_6, amount_15, amount_16, amount_17, amount_18;
    float amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27, amount_28, amount_29,
        amount_30, amount_31, amount_32;
    float amount_33, amount_34, amount_35, distance_between_points_2, distance_between_points_3, amount_36, amount_38, amount_39, amount_40,
        amount_41, amount_42, amount_43, amount_44, amount_45;
    float amount_46, amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53;
    int128 wide_2, wide_3, wide_4, wide_5, wide_6, current_edited_entity_handle_2, wide_7, wide_8, job_entity, wide_9, job_entity_2,
        wide_11, wide_12;
    int32 value_46, value_64, value_99, value_145, value_160;
    int64 value_49;
    uint8 value_53, value_67, value_86;
    int16 value_97, value_100, value_101, value_106, value_107, value_115;
    Vec256 vector_53, vector_56;
    int is_object_kind_2;
    int32 entity_action_flags_5;
    uint64 *tracked_entity_slot_2;
    uint64 *pointer_1;
    uint8 *text;
    const char *text_2;
    uint8 *text_3;
    int128 *current_selected_spooner_entity;
    uint8 *text_4;
    uint64 *tracked_entity_slot_4;
    void *move_block_reason;
    uint64 *tracked_entity_slot_5;
    char *text_5;
    int64 *current_raycast_hit_position_xy;
    int128 *tracked_entity_slot_6;
    int128 *current_edited_entity_handle;
    float *pointer_2;
    void *pointer_3;
    int64 *entity_10;
    float *pointer_4;
    Vec256 *pointer_5;
    int64 *pointer_6;
    float *placement_surface_normal_value_2;
    int64 *pointer_7;
    Vec256 *pointer_8;
    uint64 *current_placement_position_xy;
    int64 *current_raycast_hit_position_xy_2;
    Vec256 *pointer_9;
    void *pointer_10;
    char *text_1;
    int *current_spooner_move_mode;
    char *spawned_entity_slot_2;
    char *text_6;
    uint8 *text_7;
    uint8 *text_8;
    char *text_9;
    char *text_10;
    uint8 *text_11;
    uint8 *text_12;
    void *entity_display_name;
    const char *text_13;
    uint8 *text_14;
    int64 *tracked_entity_slot_11;
    int64 *spawned_entity_slot_3;
    uint8 *text_15;
    uint8 *text_16;
    char *spawned_entity_slot_4;
    int128 *tracked_entity_slot_13;
    uint8 *text_17;
    uint128 *current_spawned_ped_handles;
    char *text_18;
    const char *text_19;
    uint8 *text_20;
    uint8 *text_21;
    int128 *tracked_entity_slot_14;
    char *text_22;
    uint8 *text_23;
    uint8 *text_24;
    char *text_25;
    uint8 *text_26;
    int128 *tracked_entity_slot_15;
    char *text_27;
    char *text_28;
    uint8 *text_29;
    int64 *tracked_entity_slot_16;
    uint8 *text_30;
    char *text_31;
    int64 buffer_1[5];
    char buffer_2[152];
    float buffer_3[3];
    uint32 buffer_4[3];
    uint128 buffer_5[11];
    float buffer_6[3];
    float buffer_7[3];
    uint32 buffer_8[3];
    uint32 buffer_9[6];
    uint8 current_placement_position_xy_5[28];
    int128 *tracked_entity_slot_18;
    int64 *entity_17;
    int buffer_10[11];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    value_63 = 0;
    value_122 = 0;
    value_1 = 0;
    value_2 = 40;
    while (1) {
        value_3 = 0;
        if (value_2-- == 0)
            break;
        tracked_entity_slot = value_1 - 32;
        if (value_1 < 0x20)
            tracked_entity_slot = value_1;
        LOW8(value_3) = value_1 >= 0x20;
        value_4 = 3 * value_3 + 1;
        if ((uint32)is_tracked_slot_used(value_4, tracked_entity_slot)) {
            if (integrity_block_frame) {
                give_back_tracked_entity(value_4, tracked_entity_slot, value_1 < 0x20);
            } else {
                tracked_entity_slot_2 = (uint64 *)get_tracked_entity_slot(value_4, tracked_entity_slot);
                if (!get_entity_from_handle(tracked_entity_slot_2))
                    clear_tracked_slot(value_4, tracked_entity_slot);
            }
        }
        ++value_1;
    }
    for (i = 0; i != 864; i += 216) {
        if (AT(uint32, spawn_parent_table, i))
            value_3 |= *(uint32 *)(spawn_parent_table + i + 168) == 4;
    }
    if (!value_3 || integrity_block_frame) {
        spooner_long_2ed538 = 0;
        last_aimed_entity = 0;
        spooner_property_index = 0;
    }
    if (integrity_block_frame) {
        check_picked_up_entity_records(0);
        undo_history_position = 0;
        undo_history_count = 0;
    }
    value_5 = 0;
    for (j = 0; j != 1024; j += 32) {
        current_entity_extra_value_table = entity_extra_value_table;
        if (!*(uint32 *)(entity_extra_value_table + j + 24))
            goto LABEL_29;
        entity = get_entity_from_handle((uint64 *)(j + entity_extra_value_table));
        current_entity_extra_value_table = entity_extra_value_table;
        if (!entity)
            goto LABEL_29;
        entity_2 = entity;
        if (integrity_block_frame || !is_same_handle(entity_extra_value_table + j, (uint64 *)(value_5 + bodyguard_handles)) ||
            (value_6 = *(uint32 *)(current_entity_extra_value_table + j + 24), value_6 == 100)) {
            if (*(float *)(current_entity_extra_value_table + j + 16) != 0.0) {
                vector_1.m128_u64[0] = 1065353216;
                if (!(uint32)set_entity_physics_scale(entity_2, current_entity_extra_value_table + j + 16, AS(vec_f4, 1.0)))
                    goto LABEL_30;
                current_entity_extra_value_table = entity_extra_value_table;
            }
        LABEL_29:
            vector_1.m128_u64[0] = 0;
            AT(uint128, current_entity_extra_value_table, j) = 0u;
            *(uint128 *)(current_entity_extra_value_table + j + 16) = 0u;
            goto LABEL_30;
        }
        vector_1.m128_i32[1] = vector_2.m128_i32[1];
        vector_1.m128_f32[0] = (float)value_6 / 100.0;
        set_entity_physics_scale(entity_2, current_entity_extra_value_table + j + 16, AS(vec_f4, vector_1.m128_f32[0]));
    LABEL_30:
        value_5 += 16;
    }
    current_spooner_camera_switch_state = spooner_camera_switch_state;
    if (spooner_camera_switch_state) {
        if (spooner_camera_switch_state != 4) {
            if (spooner_camera_switch_state == 2 && scale_target_ring_position != spooner_saved_view_value && !int_2ed400) {
                current_scaled_bodyguard_mask = scaled_bodyguard_mask;
                value_7 = ((uint8)scale_target_ring_position - 1) & 0x1F;
                if (!_bittest(&current_scaled_bodyguard_mask, value_7)) {
                    pointer_1 = (uint64 *)(bodyguard_handles + 16 * value_7);
                    value_8 = 0;
                    goto LABEL_41;
                }
            }
            goto LABEL_47;
        }
        if (current_vehicle_handle == 0 || is_same_handle(&current_vehicle_handle, &spooner_pending_entity) || is_vehicle_spawn_pending())
            goto LABEL_47;
        current_spawned_ped_handles = spawned_ped_handles;
        pointer_1 = 0;
        for (k = 0;; ++k) {
            value_8 = 1;
            if (k > 7 || pointer_1)
                break;
            pointer_1 = 0;
            if (is_same_handle(current_spawned_ped_handles, &current_vehicle_handle))
                pointer_1 = current_spawned_ped_handles;
            ++current_spawned_ped_handles;
        }
    LABEL_41:
        if (!pointer_1) {
        LABEL_47:
            if (current_spooner_camera_switch_state == 2 && !int_2ed400 && scale_target_ring_position == spooner_saved_view_value) {
                spooner_camera_switch_state = 0;
            } else {
                value_9 = menu_frame_counter - spooner_int_2ed90c;
                if (value_9 > (uint32)scale_by_frame_rate(300) || integrity_block_frame) {
                    spooner_camera_switch_state = 0;
                    text = translate_text("The game never created it");
                    show_refusal_message(text);
                }
            }
        } else {
            change_selected_entity(pointer_1);
            spooner_camera_switch_state = 0;
            if (value_8) {
                int_2e34b0 = 0;
                int_2e34b4 = 0;
                current_vehicle_handle = spooner_pending_entity;
                follow_target_handle = spooner_pending_entity;
            }
        }
    }
    finish_held_edit();
    current_spooner_pad_button_bits_2 = 0;
    if (is_spooner_mode_on)
        value_10 = integrity_block_frame == 0;
    else
        value_10 = 0;
    value_11 = (*(uint64 *)GAME_EAB6FE8);
    current_is_menu_open = is_menu_open;
    if (!is_menu_open)
        current_spooner_pad_button_bits_2 = spooner_pad_button_bits;
    value_12 = atomic_exchange(&spooner_pending_input_bits, 0);
    for (m = 0; m != 48; m += 4)
        *(uint32 *)((char *)&wide_9 + m) = atomic_exchange((volatile int32 *)((char *)&data_2ed8c0 + m), 0);
    value_13 = spooner_byte_2cad79;
    if (spooner_byte_2cad79 == 0 && value_10) {
        text_2 = "was on";
        vector_1 = AS(Vec128, 0u);
        is_spooner_first_setup = is_spooner_camera_active == 0;
        is_spooner_camera_active = 1;
        if (is_spooner_first_setup)
            text_2 = "turned on";
        ++game_native_call_count;
        spooner_byte_2cad7c = 0;
        spooner_byte_2cad7a = 0;
        is_spooner_fast_move = 0;
        spooner_selected_record_index = 79;
        highlighted_entity_handle = 0u;
        write_log_line("spm on, free cam %s", text_2);
        value_14 = 1;
    } else {
        if (value_10) {
            value_14 = 1;
            if (is_spooner_camera_active)
                goto LABEL_75;
            is_spooner_mode_on = 0;
            is_spooner_first_setup = 0;
            ++game_native_call_count;
            write_log_line("spm off: the free cam ended", *(double *)vector_1.m128_u64);
            value_13 = spooner_byte_2cad79;
        }
        if (value_13) {
            if (is_spooner_first_setup && is_spooner_camera_active) {
                is_spooner_camera_active = 0;
                ++game_native_call_count;
            }
            is_spooner_first_setup = 0;
            is_camera_jump_requested = 0;
            value_14 = 0;
            write_log_line("spm off", *(double *)vector_1.m128_u64);
        } else {
            value_14 = 0;
        }
    }
LABEL_75:
    spooner_byte_2cad79 = value_14;
    if (((uint8)value_14 & (value_11 < 2)) == 1) {
        value_15 = value_12;
        if (is_game_input_blocked || (game_blocking_state_flags & 0xC) != 0) {
            value_16 = 0;
        } else {
            vector_1.m128_u64[0] = 0;
            get_camera_view_matrix(buffer_9, value_11, 0.0);
            value_16 = 1;
        }
    } else {
        value_16 = 0;
        value_15 = value_12;
    }
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    for (n = 0; value_16 && n < 3; ++n) {
        vector_1.m128_u64[0] = *((uint32 *)&text_35 + n) & 0x7FFFFFFF;
        value_16 = vector_1.m128_f32[0] < 100000.0;
    }
    value_17 = int_2ed690;
    int_2ed690 = 0;
    value_18 = value_17;
    if (!current_is_menu_open)
        value_18 = 0;
    value_164 = value_18;
    if (current_is_menu_open) {
        vector_1.m128_u64[0] = 0;
        wide_9 = 0u;
        memset(&vector_53, 0, sizeof(vector_53));
        value_15 = (16 * (uint32)(value_17 == 20)) | (uint64)(value_15 & 0x120);
    } else if (spooner_byte_2cad7c) {
        spooner_byte_2cad7a = 1;
        spooner_byte_2cad7c = 0;
    }
    wide_10 = wide_1;
    if (edited_entity_handle == 0) {
        value_19 = 1;
        entity_3 = 0;
    } else {
        entity_3 = get_entity_from_handle(&edited_entity_handle);
        value_19 = edited_entity_handle == 0;
    }
    value_170 = value_15;
    if (!value_19 && !entity_3 && !spooner_byte_2cad7a) {
        memset(&edited_entity_handle, 0, 0x148u);
        text_3 = translate_text("The object is gone");
        set_editor_message(text_3);
        write_log_line("spm: what was in the hand is gone", *(double *)vector_1.m128_u64, *(double *)&wide_1, AS_DOUBLE(1203982336));
    }
    if (last_edit_kind) {
        if (get_entity_from_handle(&last_edited_entity) &&
            (value_20 = last_edit_slot_index, value_21 = last_edit_slot_generation,
             spawned_entity_slot = get_tracked_entity_slot(last_edit_slot_index, last_edit_slot_generation),
             is_same_handle(spawned_entity_slot, &last_edited_entity))) {
            if (selected_spooner_list != value_20 || selected_spooner_index != value_21)
                goto LABEL_106;
            if (!is_spooner_selection_dirty) {
                if (is_same_handle(&selected_spooner_entity, &last_edited_entity)) {
                    aim_offset_vertical_percent = last_edit_kind;
                    goto LABEL_105;
                }
            LABEL_106:
                int_2cae64 = -1;
                select_spooner_object(value_20, value_21);
            }
        } else {
        LABEL_105:
            last_edit_kind = 0;
        }
    }
    if (!current_is_menu_open && value_16) {
        value_22 = value_170;
        goto LABEL_124;
    }
    if (entity_3 && !spooner_byte_2cad7a)
        finish_placing_entity();
    LOW8(listed_entity) = selected_entity_handle | BYTE8(selected_entity_handle);
    value_22 = value_170;
    if (selected_entity_handle != 0) {
        LOW32(buffer_5[0]) = 0;
        tracked_entity_slot_3 = find_tracked_entity_slot((int64 *)&selected_entity_handle, (uint32 *)buffer_5);
        LOW8(listed_entity) = tracked_entity_slot_3 < 0;
        if (tracked_entity_slot_3 < 0 || !value_16) {
            if (tracked_entity_slot_3 >= 0)
                LOW8(listed_entity) = delete_tracked_slot_entity(buffer_5[0], tracked_entity_slot_3);
        } else {
            value_23 = buffer_5[0];
            build_undo_entry(buffer_1, 1, buffer_5[0], tracked_entity_slot_3);
            push_undo_entry(buffer_1);
            LOW8(listed_entity) = apply_entity_state(value_23, tracked_entity_slot_3, buffer_2);
            value_24 = value_23 | (tracked_entity_slot_3 << 8);
            value_22 = value_170;
            spooner_requested_button_bits = value_24 | 0x30000;
        }
        selected_entity_handle = 0u;
    }
    long_2ed450 = 0;
    is_collision_scale_kept = 0;
    is_catalog_selection_changed = 0;
    edited_entity_handle = 0u;
    if (current_is_menu_open && spooner_byte_2cad7a) {
        spooner_byte_2cad7a = 0;
        spooner_byte_2cad7c = 1;
    }
    if (!value_16) {
        LOW8(is_ground_probe_wanted) = 0;
        spooner_activity_flags = 0;
        spooner_double_buffer_index = 0;
        return listed_entity;
    }
    entity_3 = 0;
LABEL_124:
    HIGH32(atan2_approx_2) = HIGH32(value_156);
    value_25 = 0x80000000;
    vector_3.m128_i32[1] = 0x80000000;
    vector_3.m128_i32[2] = 0x80000000;
    vector_3.m128_i32[3] = 0x80000000;
    vector_55 = vector_3;
    vector_63 = (Vec128)value_156;
    value_166 = value_156 ^ vector_3.m128_u64[0];
    vector_62 = (Vec128)(value_156 ^ *(uint128 *)&vector_3);
    value_167 = value_157 ^ 0x80000000;
    *(float *)&atan2_approx_2 =
        AS(float, atan2_approx(AS(vec_f4, *(float *)&value_156), AS(vec_f4, v_shufps(vector_62, vector_62, 245).m128_f32[0])));
    wide_8 = 0u;
    job_entity = 0u;
    job_entity_2 = 0u;
    amount_1 = sqrtf((float)(vector_63.m128_f32[0] * vector_63.m128_f32[0]) + AS_FLOAT(v_mulps(vector_63, vector_63).m128_i32[1]));
    vector_3.m128_f32[0] = amount_1;
    vector_4 = v_blendvps((Vec128)0x3D088889u,
                          v_blendvps((Vec128)0x3D088889u, (Vec128)(*(uint64 *)GAME_EB9961C),
                                     v_cmpless((Vec128)(*(uint64 *)GAME_EB9961C), (Vec128)0x3DCCCCCDu)),
                          v_cmpltss((Vec128)0, (Vec128)(*(uint64 *)GAME_EB9961C)));
    if (amount_1 > 0.050000001) {
        vector_3.m128_f32[1] = amount_1;
        vector_3.m128_f32[2] = amount_1;
        vector_3.m128_f32[3] = amount_1;
        spooner_aim_position = v_divps(vector_62, vector_3).m128_u64[0];
    }
    *(float *)&atan2_approx_2 = *(float *)&atan2_approx_2 * 57.29578;
    spooner_int_2cae40 = value_158;
    spooner_long_2cae38 = text_35;
    vector_62.m128_i32[0] = LOW32(atan2_approx_2);
    spooner_long_2cae44 = value_166;
    highlighted_entity_info = value_167;
    for (ii = 0; ii != 3; ++ii) {
        *(uint64 *)&atan2_approx_2 = *((uint32 *)&value_166 + ii);
        *(float *)&atan2_approx_2 = (float)(150.0 * *(float *)&atan2_approx_2) + *((float *)&text_35 + ii);
        *((uint32 *)&text_33 + ii) = LOW32(atan2_approx_2);
    }
    value_165 = 0;
    tracked_entity_slot_17 = 0;
    vector_54 = vector_4;
    if (current_is_menu_open) {
        if ((uint32)is_selection_still_current()) {
            entity_record_index = get_entity_record_index(selected_spooner_list, selected_spooner_index);
            listed_entity_18 = get_listed_entity(entity_record_index, &value_165, (uint32 *)&tracked_entity_slot_17);
        } else {
            listed_entity_18 = 0;
        }
        current_selected_spooner_entity = &selected_spooner_entity;
        if (!is_spooner_edit_button_down)
            current_selected_spooner_entity = (int128 *)&spooner_held_entity;
        value_26 = 0;
        raycast_between_points_2 = raycast_between_points(&text_35, &text_33, 0x13u, current_selected_spooner_entity, &wide_8, 0);
        while (value_26 != 12) {
            if (raycast_between_points_2) {
                *(uint64 *)&atan2_approx_2 = *(uint32 *)((char *)&buffer_5[-1] + value_26);
            } else {
                HIGH32(atan2_approx_2) = vector_2.m128_i32[1];
                *(float *)&atan2_approx_2 =
                    (float)(*(float *)((char *)&value_166 + value_26) * (float)((float)aim_offset_side_percent / 100.0)) +
                    *(float *)((char *)&text_35 + value_26);
            }
            *(uint32 *)((char *)&spooner_saved_game_values + value_26) = LOW32(atan2_approx_2);
            value_26 += 4;
        }
        value_22 = value_170;
        LOW8(is_ground_probe_wanted) = 1;
        if (value_164 != 0 && listed_entity_18 == 0) {
            text_4 = translate_text("It is in use");
            show_refusal_message(text_4);
            value_22 = 0;
        }
        if (!is_spooner_edit_button_down || is_spooner_selection_dirty)
            goto LABEL_158;
        if (listed_entity_18) {
            entity_4 = entity_3;
            value_27 = value_22;
            value_28 = value_165;
            tracked_entity_slot_4 = (uint64 *)get_tracked_entity_slot(value_165, tracked_entity_slot_17);
            value_29 = value_28;
            value_22 = value_27;
            entity_3 = entity_4;
            move_block_reason = (void *)get_move_block_reason(value_29, tracked_entity_slot_4);
        } else {
            if (selected_spooner_list &&
                (tracked_entity_slot_5 = (uint64 *)get_tracked_entity_slot(selected_spooner_list, selected_spooner_index),
                 get_entity_from_handle(tracked_entity_slot_5)))
                text_5 = "It is in use";
            else
                text_5 = "The object is gone";
            move_block_reason = translate_text(text_5);
        }
        if (move_block_reason) {
            is_spooner_edit_button_down = 0;
            ++game_native_call_count;
            show_refusal_message(move_block_reason);
        } else {
        LABEL_158:
            if ((value_22 & 0x100) != 0 && is_spooner_edit_button_down) {
                is_spooner_edit_button_down = 0;
                ++game_native_call_count;
                play_ui_sound(3);
            }
        }
        if (listed_entity_18 != 0 && is_spooner_edit_button_down != 0) {
            current_selected_spooner_list = selected_spooner_list;
            current_selected_spooner_index = selected_spooner_index;
            entity_17 = (int64 *)entity_3;
            value_170 = value_22;
            current_raycast_hit_position_xy = &raycast_hit_position_xy;
            tracked_entity_slot_6 = (int128 *)get_tracked_entity_slot(selected_spooner_list, selected_spooner_index);
            vector_63.m128_i32[0] = dot_product_3d_106b1c((float *)&raycast_hit_position_xy, (float *)&raycast_hit_position_xy);
            if (!is_same_handle(&held_edit_entity, tracked_entity_slot_6)) {
                wide_2 = *tracked_entity_slot_6;
                held_edit_slot_index = current_selected_spooner_list;
                held_edit_slot_generation = current_selected_spooner_index;
                held_edit_entity = wide_2;
                build_undo_entry(&spooner_data_2ed780, 2, current_selected_spooner_list, current_selected_spooner_index);
                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_6, 3, 1, 0, 0);
                call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot_6, 5, 0, 1, 0);
            }
            listed_entity_2 = listed_entity_18;
            get_entity_bounds(listed_entity_18, buffer_5, &vector_56);
            copy_scaled_entity_matrix(listed_entity_2, buffer_1);
            if (vector_63.m128_f32[0] >= 1.1)
                current_raycast_hit_position_xy = 0;
            if (vector_63.m128_f32[0] <= 0.89999998)
                current_raycast_hit_position_xy = 0;
            if (!raycast_between_points_2)
                current_raycast_hit_position_xy = 0;
            push_box_out_of_surface(buffer_1, buffer_5, &vector_56, (float *)&spooner_saved_game_values, current_raycast_hit_position_xy,
                                    0);
            HIGH32(atan2_approx_2) = 0;
            *(float *)&atan2_approx_2 = 100.0 * *(float *)&current_placement_position_xy_2;
            int_2ed6a0 = (int)(float)(100.0 * *(float *)&current_placement_position_xy_2) - int_2ed694;
            int_2ed6a4 = (int)(float)(100.0 * *((float *)&current_placement_position_xy_2 + 1)) - int_2ed698;
            if (menu_page_number == 95) {
                aim_offset_readout_value = int_2ed870 + (int)(float)(100.0 * amount_44) - aim_offset_base_value;
                value_22 = value_170;
                entity_3 = (int64)entity_17;
                if (is_aim_offset_readout_on) {
                    *(uint64 *)&atan2_approx_2 = (uint32)spooner_aim_position ^ vector_55.m128_u64[0];
                    *(float *)&atan2_approx_2 =
                        AS(double, atan2_approx(AS(vec_f4, *(float *)&atan2_approx_2), AS(vec_f4, *((float *)&spooner_aim_position + 1)))) *
                        57.29578;
                    int_2ed6c8 = (int)*(float *)&atan2_approx_2;
                }
            } else {
                aim_offset_readout_value = (int)(float)(100.0 * amount_44) - aim_offset_base_value;
                value_22 = value_170;
                entity_3 = (int64)entity_17;
            }
        }
    } else {
        listed_entity_18 = 0;
    }
    int_2ed904 = menu_frame_counter;
    if ((value_22 & 0x80000) != 0) {
        is_spooner_fast_move ^= 1u;
        play_ui_sound(5);
    }
    if ((value_22 & 0x1000) != 0) {
        spooner_rotation_mode = (spooner_rotation_mode + 1) % 4;
        play_ui_sound(5);
    }
    if ((value_22 & 0x800) != 0 && (entity_3 || spooner_byte_2cad7a)) {
        value_30 = (placement_move_mode + 1) % 5;
        if (edited_entity_list == 2)
            value_30 = 2;
        if ((placement_move_mode + 1) % 5 != 1)
            value_30 = (placement_move_mode + 1) % 5;
        value_31 = value_30;
        if (edited_entity_list == 2)
            value_31 = 4;
        if (value_30 != 3)
            value_31 = value_30;
        placement_move_mode = value_31;
        spooner_move_mode = value_31;
        play_ui_sound(5);
    }
    if ((value_22 & 0x200000) != 0) {
        spooner_speed_step = (spooner_speed_step + 1) % 5;
        play_ui_sound(5);
    }
    if ((value_22 & 0x400000) != 0) {
        spooner_snap_mode = (spooner_snap_mode + 1) % 3;
        play_ui_sound(5);
    }
    if (selected_entity_handle == 0) {
        value_32 = value_22;
    } else {
        LOW32(buffer_1[0]) = 0;
        tracked_entity_slot_7 = find_tracked_entity_slot((int64 *)&selected_entity_handle, (uint32 *)buffer_1);
        if (tracked_entity_slot_7 < 0 || spooner_byte_2cad7a) {
            value_32 = value_22;
            if (tracked_entity_slot_7 < 0)
                goto LABEL_215;
        } else if (entity_3 && (is_edited_entity_new || !is_same_handle(&previous_selected_entity, &edited_entity_handle))) {
            value_32 = value_22;
        } else {
            value_32 = value_22;
            entity_5 = get_entity_from_handle(&selected_entity_handle);
            entity_6 = entity_5;
            if (entity_5 != 0 && entity_3 != 0) {
                if (is_edit_of_spawned_copy) {
                    LOW8(entity_5) = spooner_byte_2e39b8;
                } else {
                    spooner_byte_2e39b4 = 3;
                    entity_5 = push_undo_entry(&current_undo_entry);
                    LOW8(entity_5) = 1;
                }
                vector_63.m128_i32[0] = entity_5;
                replace_handle_in_records(&edited_entity_handle, &selected_entity_handle);
                delete_tracked_slot_entity(edited_entity_list, edited_entity_index);
                atan2_approx_2 = *(double *)&selected_entity_handle;
                entity_7 = 0;
                previous_selected_entity = selected_entity_handle;
            LABEL_210:
                value_33 = buffer_1[0];
                if (!is_object_kind(buffer_1[0])) {
                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &selected_entity_handle, 8,
                                              (int64 *)&spooner_marker_position, 1, 0);
                    set_entity_rotation_radians(&selected_entity_handle, (float *)&spooner_marker_position + 3);
                }
                moving_entity = start_moving_entity(value_33, tracked_entity_slot_7, entity_6, buffer_9, 0, 1, atan2_approx_2);
                entity_3 = entity_7;
                if (moving_entity) {
                    entity_3 = entity_6;
                    spooner_byte_2e39b8 = vector_63.m128_i8[0];
                    goto LABEL_215;
                }
            } else if (entity_5) {
                entity_7 = entity_3;
                vector_63.m128_i32[0] = 0;
                goto LABEL_210;
            }
        }
        delete_tracked_slot_entity(buffer_1[0], tracked_entity_slot_7);
    LABEL_215:
        selected_entity_handle = 0u;
    }
    entity_17 = (int64 *)entity_3;
    current_is_edited_entity_new = is_edited_entity_new;
    current_edited_entity_list = edited_entity_list;
    current_edited_entity_index = edited_entity_index;
    listed_entity_3 = entity_3 == 0;
    value_34 = spooner_byte_2cad7a;
    if (spooner_byte_2cad7a == 0 && current_spooner_pad_button_bits_2 == 3 && !listed_entity_3 && is_edited_entity_new == 0) {
        current_is_edited_entity_new = 1;
        is_edited_entity_new = 1;
        placement_move_mode = 4;
        spooner_long_2e38f8 = placement_position_xy;
        *(float *)&placement_base_height =
            (float)(*(float *)&placement_position_z + *(float *)&held_object_height_offset) - *(float *)&placement_surface_normal_value;
        spooner_selected_record_index = get_entity_record_index(edited_entity_list, edited_entity_index);
    }
    vector_5 = *(Vec128 *)((char *)&spooner_block_2798d4 + 12);
    buffer_10[0] = current_edited_entity_list;
    current_edited_entity_index_8 = current_edited_entity_index;
    value_168 = current_spooner_pad_button_bits_2 & 0xFFFFFFFB;
    *(uint128 *)&current_placement_position_xy_5[12] = *(int128 *)((char *)&spooner_block_2798d4 + 12);
    *(uint128 *)current_placement_position_xy_5 = spooner_block_2798d4;
    value_35 = entity_17 != 0 && value_34 == 0 && current_is_edited_entity_new == 0;
    get_player_ped(&job_entity);
    value_171 = value_35;
    if (!spooner_byte_2cad7a) {
        if (value_35) {
            entity_9 = (int64)entity_17;
            value_159 = 0;
            LOW16(capture_entity_transform_2) =
                get_entity_action_flags(current_edited_entity_list, current_edited_entity_index, entity_17, 0);
            current_edited_entity_handle = &edited_entity_handle;
            entity_action_flags_5 = capture_entity_transform_2 & 0xCFFB | 0x2004;
            LOW32(capture_entity_transform_2) = 7;
            listed_entity_4 = listed_entity_18;
            value_169 = 7;
            goto LABEL_239;
        }
        if (listed_entity_18 && (value_164 || is_spooner_edit_button_down)) {
            value_42 = value_165;
            tracked_entity_slot_8 = tracked_entity_slot_17;
            buffer_10[0] = value_165;
            current_edited_entity_index_8 = tracked_entity_slot_17;
            tracked_entity_slot_9 = get_tracked_entity_slot(value_165, tracked_entity_slot_17);
            spooner_selected_record_index = get_entity_record_index(value_42, tracked_entity_slot_8);
            value_43 = tracked_entity_slot_8;
            current_is_spooner_edit_button_down = is_spooner_edit_button_down;
            listed_entity_4 = listed_entity_18;
            value_159 = 0;
            entity_action_flags = get_entity_action_flags(value_42, value_43, listed_entity_18, 0);
            if (current_is_spooner_edit_button_down)
                value_44 = entity_action_flags & 0xCFFB | 0x2004;
            else
                value_44 = entity_action_flags | 2;
            entity_action_flags_5 = value_44;
            LOW32(capture_entity_transform_2) = 7;
            entity_9 = (int64)entity_17;
            value_169 = 7;
            listed_entity_19 = listed_entity_4;
            current_edited_entity_handle = (int128 *)tracked_entity_slot_9;
            goto LABEL_240;
        }
        if ((spooner_dpad_input_word & 0xFFFFFF00) == 0x700)
            value_81 = (uint8)(spooner_activity_flags & 2) >> 1;
        else
            LOW8(value_81) = 0;
        entity_9 = (int64)entity_17;
        if (get_distance_between_points((float *)&text_35, (float *)&spooner_long_2cae20) > 0.40000001 ||
            (vector_5.m128_f32[0] = dot_product_3d_106b1c((float *)&value_166, (float *)&spooner_long_2cae2c),
             vector_5.m128_f32[0] < 0.99900001)) {
            vector_5 = AS(Vec128, 0u);
            highlighted_entity_handle = 0u;
        }
        if (((uint8)value_81 & (has_spooner_carried_entity != 0)) == 1 &&
            (listed_entity_19 = get_entity_from_handle(&spooner_carried_entity)) != 0) {
            LOW32(value_163) = -1;
            current_spooner_selected_record_index = -1;
        } else {
            if (entity_9 || ((has_spooner_carried_entity == 0) & (uint8)value_81) != 0 ||
                highlighted_entity_handle != 0 &&
                    (spawned_entity_slot_4 = get_spawned_entity_slot(spooner_selected_record_index, &value_163),
                     is_same_handle(spawned_entity_slot_4, &highlighted_entity_handle))) {
                current_spooner_selected_record_index = spooner_selected_record_index;
                listed_entity_19 = 0;
                LOW32(value_163) = spooner_selected_record_index;
            } else {
                amount_39 = 0.0;
                value_133 = 0;
                current_raycast_hit_position_z_2.m128_u64[0] = 0;
                wide_12 = value_166 ^ *(uint128 *)&vector_55;
                vector_61 = (Vec128)(value_167 ^ *(uint128 *)&vector_55);
                while (1) {
                    vector_5 = (Vec128)0x43160000u;
                    if (value_133 == 6)
                        break;
                    for (jj = 0; jj != 3; ++jj) {
                        amount_40 = *((float *)&text_35 + jj);
                        wide_7 = *((uint32 *)&value_166 + jj);
                        *((float *)buffer_5 + jj) = (float)(*(float *)&wide_7 * amount_39) + amount_40;
                        vector_56.m256_f32[jj] = (float)(*(float *)&wide_7 * 150.0) + amount_40;
                    }
                    if (!(uint32)raycast_between_points((int64 *)buffer_5, (int64 *)&vector_56, 0x1Fu, &job_entity, buffer_1,
                                                        &current_placement_position_xy_3)) {
                        vector_5 = (Vec128)0x43160000u;
                        break;
                    }
                    value_134 = current_placement_position_xy_3;
                    if (!current_placement_position_xy_3 || (uint8)(AT(uint8, current_placement_position_xy_3, 48) - 2) > 2u ||
                        !(uint32)is_valid_pointer(AT(uint64, current_placement_position_xy_3, 32))) {
                        value_134 = 0;
                    LABEL_749:
                        vector_5.m128_f32[0] = get_distance_between_points((float *)buffer_1, (float *)&text_35);
                        goto LABEL_780;
                    }
                    if ((uint32)get_entry_low_flag(value_134))
                        goto LABEL_749;
                    LOW32(wide_11) = 0;
                    current_placement_position_xy_2 = wide_12;
                    amount_44 = vector_61.m128_f32[0];
                    vector_63.m128_i32[0] = get_distance_between_points((float *)buffer_1, (float *)&text_35);
                    vector_5 = (Vec128)0x43160000u;
                    amount_41 = 0.0;
                    if ((uint32)intersect_ray_with_object_box(value_134, (uint64 *)&vector_56, &current_placement_position_xy_2, &wide_11))
                        amount_41 = (float)(150.0 - *(float *)&wide_11) + 0.050000001;
                    value_135 = 0;
                    amount_42 = maxf(amount_41, vector_63.m128_f32[0] + 0.050000001);
                    while (value_135 != 3) {
                        vector_56.m256_f32[value_135] =
                            (float)(amount_42 * *((float *)&value_166 + value_135)) + *((float *)&text_35 + value_135);
                        ++value_135;
                    }
                    value_136 = current_raycast_hit_position_z_2.m128_u64[0];
                    if (!current_raycast_hit_position_z_2.m128_u64[0])
                        value_136 = value_134;
                    current_raycast_hit_position_z_2.m128_u64[0] = value_136;
                    if (amount_42 >= 149.0)
                        break;
                    vector_63.m128_f32[0] = amount_42;
                    if ((uint32)raycast_between_points(buffer_1, (int64 *)&vector_56, 1u, 0, buffer_1, 0)) {
                        vector_5.m128_f32[0] = get_distance_between_points((float *)buffer_1, (float *)&text_35);
                        break;
                    }
                    amount_39 = vector_63.m128_f32[0];
                    ++value_133;
                }
                value_134 = 0;
            LABEL_780:
                current_spooner_selected_record_index = 0;
                *(float *)&wide_12 = vector_5.m128_f32[0] + 0.30000001;
                current_spooner_selected_record_index_2 = -1;
                value_145 = 1315859240;
                vector_61.m128_i32[0] = vector_5.m128_i32[0];
                while (current_spooner_selected_record_index != 80) {
                    vector_63.m128_i32[0] = value_145;
                    listed_entity_15 =
                        get_listed_entity((uint32)current_spooner_selected_record_index, (int *)buffer_5, (uint32 *)&vector_56);
                    if (listed_entity_15 != 0 && listed_entity_15 == value_134) {
                        LOW32(value_163) = current_spooner_selected_record_index;
                        value_146 = 1;
                        aimed_entity_4 = 0;
                        goto LABEL_795;
                    }
                    if (listed_entity_15 &&
                        (uint32)intersect_ray_with_object_box(listed_entity_15, (uint64 *)&text_35, &value_166, buffer_1)) {
                        value_145 = buffer_1[0];
                        if ((v_cmpltss((Vec128)LOW32(buffer_1[0]), (Vec128)(uint32)wide_12).m128_u8[0] &
                             v_cmpltss((Vec128)LOW32(buffer_1[0]), (Vec128)vector_63.m128_u32[0]).m128_u8[0] & 1) != 0)
                            current_spooner_selected_record_index_2 = current_spooner_selected_record_index;
                        else
                            value_145 = vector_63.m128_i32[0];
                    } else {
                        value_145 = vector_63.m128_i32[0];
                    }
                    ++current_spooner_selected_record_index;
                }
                LOW32(value_163) = current_spooner_selected_record_index_2;
                if (current_spooner_selected_record_index_2 < 0) {
                    entity_15 = get_entity_from_handle(&job_entity);
                    vector_5 = (Vec128)vector_61.m128_u32[0];
                    aimed_entity_4 = find_aimed_entity((float *)&text_35, (float *)&value_166, value_134, entity_15, vector_61.m128_f32[0]);
                    value_146 = 0;
                } else {
                    value_146 = 1;
                    aimed_entity_4 = 0;
                }
                current_spooner_selected_record_index = current_spooner_selected_record_index_2;
            LABEL_795:
                aimed_entity_5 = current_raycast_hit_position_z_2.m128_u64[0];
                if (aimed_entity_4)
                    aimed_entity_5 = aimed_entity_4;
                if (value_146)
                    aimed_entity_5 = aimed_entity_4;
                entity_16 = get_entity_from_handle(&spooner_held_entity);
                entity_9 = (int64)entity_17;
                aimed_entity_6 = 0;
                if (aimed_entity_5 != entity_16)
                    aimed_entity_6 = aimed_entity_5;
                listed_entity_19 = aimed_entity_6;
            }
            if (current_spooner_selected_record_index >= 0) {
                listed_entity_10 =
                    get_listed_entity((uint32)current_spooner_selected_record_index, buffer_10, (uint32 *)&current_edited_entity_index_8);
            LABEL_623:
                if (!entity_9 || listed_entity_10) {
                    if (listed_entity_10) {
                        spooner_selected_record_index = current_spooner_selected_record_index;
                        value_121 = buffer_10[0];
                        current_edited_entity_index_4 = current_edited_entity_index_8;
                        tracked_entity_slot_13 = (int128 *)get_tracked_entity_slot(buffer_10[0], current_edited_entity_index_8);
                        current_edited_entity_index_5 = current_edited_entity_index_4;
                        entity_9 = (int64)entity_17;
                        tracked_entity_slot_18 = tracked_entity_slot_13;
                        entity_action_flags_5 = get_entity_action_flags(value_121, current_edited_entity_index_5, listed_entity_10, 0) | 2;
                        goto LABEL_671;
                    }
                    entity_action_flags_5 = 1;
                } else {
                    finish_placing_entity();
                    entity_action_flags_5 = 1;
                    entity_9 = 0;
                }
                tracked_entity_slot_18 = &edited_entity_handle;
            LABEL_671:
                listed_entity_4 = listed_entity_18;
                value_124 = 0;
                if (listed_entity_10)
                    value_124 = 2 - (uint8)value_81;
                value_169 = value_124;
                if (!listed_entity_10) {
                    listed_entity_12 = listed_entity_19;
                    if (listed_entity_19) {
                        current_edited_entity_index_8 = -1;
                        value_125 = AT(uint8, listed_entity_19, 48);
                        value_126 = (value_125 == 3) + 1;
                        if (value_125 == 2)
                            value_126 = 4;
                        buffer_10[0] = value_126;
                        if ((spooner_dpad_input_word & 0xFFFFFF00) != 0x700 || !claim_entity_for_script(listed_entity_19, &job_entity_2))
                            game_C962F0(listed_entity_12, &job_entity_2, 0);
                        tracked_entity_slot_18 = &job_entity_2;
                        removal_block_reason_code = get_removal_block_reason(listed_entity_12, &job_entity_2);
                        value_127 = -1;
                        entity_action_flags_4 = get_entity_action_flags(buffer_10[0], -1, listed_entity_12, removal_block_reason_code);
                        value_169 = 4;
                        if (!removal_block_reason_code)
                            value_169 = 2 * ((spooner_dpad_input_word & 0xFFFFFF00) != 1792) + 1;
                        value_128 = 0;
                        entity_action_flags_5 = entity_action_flags_4 | 2;
                        while (value_128 != 7) {
                            if (_bittest64(&value_32, spooner_data_2798cb[value_128]))
                                value_127 = spooner_data_2798cb[value_128];
                            ++value_128;
                        }
                        if (value_127 >= 0 || value_168 && !is_spooner_property_changed) {
                            tracked_entity_slot_18 = &job_entity_2;
                            aimed_entity_2 = take_aimed_entity(listed_entity_19, &job_entity_2, *(double *)vector_5.m128_u64);
                            if (aimed_entity_2 == -2) {
                                spooner_property_index = value_127 + 1;
                                text_21 = translate_text("Copying...");
                                set_editor_message(text_21);
                                value_32 = 0;
                            } else {
                                aimed_entity_3 = aimed_entity_2;
                                if (aimed_entity_2 >= 0) {
                                    listed_entity_13 =
                                        get_listed_entity((uint32)aimed_entity_2, buffer_10, (uint32 *)&current_edited_entity_index_8);
                                    if (listed_entity_13) {
                                        entity_17 = (int64 *)entity_9;
                                        value_129 = buffer_10[0];
                                        current_edited_entity_index_6 = current_edited_entity_index_8;
                                        listed_entity_10 = listed_entity_13;
                                        tracked_entity_slot_14 =
                                            (int128 *)get_tracked_entity_slot(buffer_10[0], current_edited_entity_index_8);
                                        value_130 = value_129;
                                        entity_9 = (int64)entity_17;
                                        tracked_entity_slot_18 = tracked_entity_slot_14;
                                        spooner_selected_record_index = aimed_entity_3;
                                        entity_action_flags_5 =
                                            get_entity_action_flags(value_130, current_edited_entity_index_6, listed_entity_10, 0) | 2;
                                        listed_entity_4 = listed_entity_18;
                                        value_169 = 2;
                                        goto LABEL_697;
                                    }
                                }
                            }
                            current_edited_entity_index_8 = -1;
                        }
                        listed_entity_4 = listed_entity_18;
                        listed_entity_10 = listed_entity_19;
                    }
                }
            LABEL_697:
                current_edited_entity_index_7 = current_edited_entity_index_8;
                listed_entity_19 = listed_entity_10;
                if (listed_entity_10 != 0 && current_edited_entity_index_8 >= 0) {
                    if (!value_168 || is_spooner_property_changed) {
                        current_edited_entity_handle = tracked_entity_slot_18;
                        if ((value_32 & 0x4000000) == 0 || !spooner_int_2cadb0)
                            goto LABEL_711;
                    } else {
                        current_edited_entity_handle = tracked_entity_slot_18;
                    }
                    if (entity_9) {
                    LABEL_711:
                        value_108 = current_edited_entity_index_7 < 0;
                        value_131 = *((uint64 *)&job_entity_2 + 1);
                        LOW32(capture_entity_transform_2) = listed_entity_19 != 0 && value_108;
                        value_132 = job_entity_2;
                        has_spooner_carried_entity = capture_entity_transform_2;
                        if (!(uint8)capture_entity_transform_2) {
                            value_131 = 0;
                            value_132 = 0;
                        }
                        spooner_carried_entity = value_132;
                        spooner_long_2cadd8 = value_131;
                        value_159 = 0;
                        goto LABEL_240;
                    }
                    if (!_bittest(&entity_action_flags_5, 0xDu)) {
                        entity_9 = 0;
                        goto LABEL_711;
                    }
                    listed_entity_14 = listed_entity_19;
                    moving_entity_2 = start_moving_entity(buffer_10[0], current_edited_entity_index_8, listed_entity_19, buffer_9, 1, 0,
                                                          *(double *)vector_5.m128_u64);
                    current_edited_entity_index_7 = current_edited_entity_index_8;
                    if (moving_entity_2)
                        entity_9 = listed_entity_14;
                }
                current_edited_entity_handle = tracked_entity_slot_18;
                goto LABEL_711;
            }
        }
        listed_entity_10 = 0;
        goto LABEL_623;
    }
    catalog_category_count = get_catalog_category_count();
    value_36 = DWORD2(wide_9);
    catalog_category_count_2 = catalog_category_count;
    if (DWORD2(wide_9)) {
        value_37 = catalog_category_count - 1;
        value_38 = 1;
        if (SDWORD2(wide_9) <= 0)
            value_38 = value_37;
        do
            spooner_catalog_item_index = (value_38 + spooner_catalog_item_index) % catalog_category_count_2;
        while (!(uint32)get_category_item_count(spooner_catalog_item_index));
        spooner_catalog_page_offset = 0;
    }
    current_spooner_catalog_item_index = 0;
    if (spooner_catalog_item_index < catalog_category_count_2)
        current_spooner_catalog_item_index = spooner_catalog_item_index;
    spooner_catalog_item_index = current_spooner_catalog_item_index;
    category_item_count = get_category_item_count(current_spooner_catalog_item_index);
    category_item_count_2 = (uint32)category_item_count;
    current_spooner_catalog_page_offset =
        ((DWORD1(wide_9) + spooner_catalog_page_offset) % category_item_count + category_item_count) % category_item_count;
    spooner_catalog_page_offset = current_spooner_catalog_page_offset;
    if (DWORD1(wide_9) | value_36) {
        reset_placement_defaults();
        play_ui_sound(2);
        current_spooner_catalog_page_offset = spooner_catalog_page_offset;
    }
    category_item = get_category_item(spooner_catalog_item_index, current_spooner_catalog_page_offset, buffer_1);
    listed_entity_4 = listed_entity_18;
    long_2ed450 = category_item;
    is_catalog_selection_changed = 1;
    value_159 = category_item_count_2;
    if (category_item && *(uint64 *)&ymmword_2ED3A0.m256_f32[4] == category_item && *(uint128 *)ymmword_2ED3A0.m256_f32 != 0 &&
        (entity_8 = get_entity_from_handle(&spooner_held_entity)) != 0) {
        entity_9 = entity_8;
        if (!is_same_handle(&edited_entity_handle, &spooner_held_entity)) {
            spooner_int_2e3918 = placement_position_z;
            placement_start_position_xy = placement_position_xy;
        }
        capture_entity_transform_2 = *(uint64 *)&ymmword_2ED3A0.m256_f32[2];
        *(uint64 *)&edited_entity_handle = *(uint64 *)ymmword_2ED3A0.m256_f32;
    } else {
        *(uint64 *)&edited_entity_handle = 0;
        entity_9 = 0;
        capture_entity_transform_2 = 0;
    }
    value_169 = 6;
    *((uint64 *)&edited_entity_handle + 1) = capture_entity_transform_2;
    entity_action_flags_5 = 9048;
    current_edited_entity_handle = &edited_entity_handle;
LABEL_239:
    listed_entity_19 = entity_9;
LABEL_240:
    entity_17 = (int64 *)entity_9;
    value_170 = value_32;
    tracked_entity_slot_18 = current_edited_entity_handle;
    is_spooner_property_changed = value_168 != 0;
    vector_63.m128_i8[0] = spooner_byte_2cad7a;
    if (entity_9 == 0 && spooner_byte_2cad7a == 0) {
        listed_entity_5 = listed_entity_19;
        if (current_edited_entity_index_8 < 0) {
            capture_entity_transform_2 = capture_entity_transform(listed_entity_19, current_placement_position_xy_5);
            goto LABEL_431;
        }
        if (listed_entity_19) {
            capture_entity_properties((uint32)buffer_10[0], (uint32)current_edited_entity_index_8, current_edited_entity_handle,
                                      current_placement_position_xy_5);
            goto LABEL_432;
        }
        goto LABEL_435;
    }
    listed_entity_17 = 0;
    current_edited_entity_list_4 = edited_entity_list;
    is_object_kind_2 = is_object_kind(edited_entity_list);
    current_spooner_rotation_mode = spooner_rotation_mode;
    *(double *)vector_5.m128_u64 = read_stick_axis_deadzoned((uint8)right_stick_x);
    vector_59 = vector_5;
    *(double *)vector_5.m128_u64 = read_stick_axis_deadzoned((uint8)right_stick_y);
    amount_2 = 0.0;
    vector_6 = AS(Vec128, 0u);
    if (_bittest(&spooner_pressed_button_bits, 0xBu))
        vector_6 = (Vec128)0x3F800000u;
    amount_3 = vector_54.m128_f32[0];
    if (_bittest(&spooner_pressed_button_bits, 0xAu))
        amount_2 = 1.0;
    value_39 = 0;
    value_40 = 0;
    value_41 = spooner_data_242760[current_spooner_rotation_mode];
    if (current_spooner_rotation_mode) {
        vector_7 = vector_2;
        vector_7.m128_f32[0] = (float)value_41;
    } else {
        vector_7 = (Vec128) * ((uint32 *)&spooner_data_244508 + (is_spooner_fast_move == 0));
    }
    pointer_2 = 0;
    vector_60 = vector_7;
    if (placement_move_mode == 3)
        vector_60 = (Vec128)0x42B40000u;
    vector_8 = vector_59;
    vector_9 = vector_5;
    vector_9.m128_f32[0] = vector_5.m128_f32[0] * vector_5.m128_f32[0];
    if (placement_move_mode == 3)
        value_41 = 0;
    pointer_3 = &data_244210;
    vector_8.m128_f32[0] = vector_59.m128_f32[0] * vector_59.m128_f32[0];
    vector_61 = v_andnps(v_cmpltss(vector_9, vector_8), vector_5);
    if ((float)(vector_59.m128_f32[0] * vector_59.m128_f32[0]) <= vector_9.m128_f32[0])
        vector_59 = AS(Vec128, 0u);
    LOW8(value_39) = is_spooner_fast_move == 0;
    wide_3 = *((uint32 *)&data_244210 + value_39);
    vector_10 = vector_6;
    vector_10.m128_f32[0] = vector_6.m128_f32[0] - amount_2;
    value_45 = (uint64)spooner_data_243ea8;
    vector_57 = vector_10;
    if (current_spooner_pad_button_bits_2 == 1 &&
        (vector_59.m128_f32[0] != 0.0 || vector_61.m128_f32[0] != 0.0 || vector_57.m128_f32[0] != 0.0)) {
        *(float *)&placement_rotation_yaw =
            *(float *)&placement_rotation_yaw -
            (float)(vector_54.m128_f32[0] * (float)((float)(vector_59.m128_f32[0] * 90.0) * *(float *)&wide_3));
        is_placement_surface_locked = 1;
        if (current_edited_entity_list_4 != 2) {
            vector_11 = vector_61;
            vector_12.m128_i32[0] = 1119092736;
            vector_12.m128_i32[1] = 1119092736;
            vector_12.m128_i32[2] = 1119092736;
            vector_12.m128_i32[3] = 1119092736;
            vector_13.m128_i32[0] = vector_54.m128_i32[0];
            vector_13.m128_i32[1] = vector_54.m128_i32[0];
            vector_13.m128_i32[2] = vector_54.m128_i32[0];
            vector_13.m128_i32[3] = vector_54.m128_i32[0];
            vector_11.m128_i32[1] = vector_57.m128_i32[0];
            vector_14 = v_mulps(vector_11, vector_12);
            vector_12.m128_i32[0] = wide_3;
            vector_12.m128_i32[1] = wide_3;
            vector_12.m128_i32[2] = wide_3;
            vector_12.m128_i32[3] = wide_3;
            placement_rotation_pair =
                v_fmadd213ps(vector_13, v_mulps(vector_14, vector_12), (Vec128)(uint64)placement_rotation_pair).m128_u64[0];
        }
    }
    LOW8(value_40) = is_spooner_fast_move == 0;
    value_46 = spooner_data_243ea8[value_40];
    value_47 = 0;
    wide_12 = wide_3;
    vector_58.m128_i32[0] = value_46;
    current_raycast_hit_position_z_2 = (Vec128)(*(uint128 *)&vector_60 ^ *(uint128 *)&vector_55);
    while (value_47 != 2) {
        value_48 = LOW32(vector_53.m256_f32[value_47 != 0]);
        if (value_48) {
            value_49 = value_47 == 0;
            snap_value_to_step_2 = *((float *)&edited_entity_handle + 2 * value_49 + 31);
            if (value_41) {
                snap_value_to_step_2 =
                    ((float (*)())snap_value_to_step)(0, &data_244210, value_45, snap_value_to_step_2, vector_60.m128_f32[0]);
                LOW32(wide_3) = wide_12;
                amount_3 = vector_54.m128_f32[0];
            }
            *((float *)&edited_entity_handle + 2 * value_49 + 31) =
                (float)((float)value_48 * current_raycast_hit_position_z_2.m128_f32[0]) + snap_value_to_step_2;
            is_placement_surface_locked = 1;
        }
        ++value_47;
    }
    if ((value_170 & 0x2000) != 0) {
        placement_rotation_pair = 0;
        is_placement_surface_locked = 1;
    }
    entity_10 = entity_17;
    if ((value_170 & 0x100000) != 0) {
        placement_rotation_yaw = 0;
        placement_rotation_pair = 0;
        is_placement_surface_locked = 1;
    }
    if ((value_170 & 0x4000000) != 0 && spooner_int_2cadb0) {
        amount_4 = 0.0;
        if (vector_63.m128_i8[0])
            amount_4 = vector_62.m128_f32[0];
        placement_rotation_pair = edit_start_position_xy;
        *(float *)&placement_rotation_yaw = *(float *)&edit_start_position_z - amount_4;
        is_placement_surface_locked = 2;
        if (current_edited_entity_list_4 == 2)
            placement_rotation_pair = 0;
        if (HIGH32(placement_alpha_and_step))
            current_edit_start_flags = (float)edit_start_flags;
        else
            current_edit_start_flags = *(float *)&placement_zoom_value;
        placement_zoom_value = LOW32(current_edit_start_flags);
    }
    if (current_spooner_pad_button_bits_2 == 3) {
        spooner_move_speed = get_spooner_move_speed();
        LOW32(wide_3) = wide_12;
        amount_3 = vector_54.m128_f32[0];
        vector_15 = vector_59;
        vector_15.m128_i32[1] = vector_61.m128_i32[0];
        memset(&vector_56, 0, sizeof(vector_56));
        vector_56.m256_f32[0] = 1.0;
        vector_56.m256_f32[4] = 1.0;
        value_154 = 1065353216;
        vector_16.m128_u64[1] = vector_54.m128_u64[1];
        vector_16.m128_f32[0] = vector_54.m128_f32[0] * (float)(*(float *)&wide_12 * 1.5);
        vector_16.m128_i32[1] = vector_16.m128_i32[0] ^ vector_55.m128_i32[0];
        vector_17.m128_f32[0] = spooner_move_speed;
        vector_17.m128_f32[1] = spooner_move_speed;
        vector_17.m128_f32[2] = spooner_move_speed;
        vector_17.m128_f32[3] = spooner_move_speed;
        current_placement_position_xy_2 =
            v_fmadd213ps(vector_17, v_cvtdq2ps((Vec128) * (uint64 *)&vector_53.m256_f32[3]), v_mulps(vector_15, vector_16)).m128_u64[0];
        amount_44 = spooner_move_speed * (float)LOW_INT32(vector_53.m256_f32[5]);
        if (spooner_snap_mode == 2) {
            vector_18.m128_i32[0] = 1083624420;
            vector_18.m128_i32[1] = 1083624420;
            vector_18.m128_i32[2] = 1083624420;
            vector_18.m128_i32[3] = 1083624420;
            vector_19.m128_i32[0] = -1077342245;
            vector_19.m128_i32[1] = -1077342245;
            vector_19.m128_i32[2] = -1077342245;
            vector_19.m128_i32[3] = -1077342245;
            vector_20 = (Vec128)vector_62.m128_u32[0];
            vector_20.m128_f32[0] = vector_62.m128_f32[0] * 0.017453292;
            amount_52 = vector_62.m128_f32[0] * 0.017453292;
            vector_21 = vector_20;
            vector_21.m128_f32[0] = cos_approx((float)(vector_62.m128_f32[0] * 0.017453292) +
                                               v_blendvps(vector_19, vector_18, v_cmpltss(vector_20, (Vec128)0xBFC90FDB)).m128_f32[0]);
            current_raycast_hit_position_z_2 = vector_21;
            vector_56.m256_f32[4] = cos_approx(amount_52);
            *(uint64 *)vector_56.m256_f32 = JOIN64(current_raycast_hit_position_z_2.m128_u32[0], LOW32(vector_56.m256_f32[4]));
            LOW32(wide_3) = wide_12;
            amount_3 = vector_54.m128_f32[0];
            LOW32(vector_56.m256_f32[3]) = current_raycast_hit_position_z_2.m128_i32[0] ^ vector_55.m128_i32[0];
        } else if (entity_10 != 0 && spooner_snap_mode == 1) {
            pointer_4 = (float *)buffer_5;
            pointer_5 = &vector_56;
            for (kk = 0; kk != 3; ++kk) {
                copy_scaled_entity_matrix(entity_17, buffer_5);
                pointer_2 = (float *)&buffer_5[kk];
                amount_5 = sqrtf(dot_product_3d_106b1c(pointer_2, pointer_2));
                if (amount_5 > 0.000099999997) {
                    for (mm = 0; mm != 3; ++mm)
                        pointer_5->m256_f32[mm] = pointer_4[mm] / amount_5;
                }
                amount_3 = vector_54.m128_f32[0];
                LOW32(wide_3) = wide_12;
                pointer_4 += 4;
                pointer_5 = (Vec256 *)((char *)pointer_5 + 12);
            }
        }
        LOW8(pointer_2) = 2;
        pointer_6 = &spooner_long_2e38f8;
        value_50 = 0;
        value_51 = value_170;
        entity_10 = entity_17;
        while (1) {
            value_52 = (uint8)value_50 / 3u;
            BYTE1(value_52) = (uint8)value_50 % 3u;
            pointer_3 = (void *)value_52;
            value_45 = value_50 % 3;
            if ((uint32)value_50 == 9)
                break;
            value_53 = (uint8)value_50 / 3u;
            amount_6 = vector_56.m256_f32[value_50];
            placement_surface_normal_value_2 = (float *)pointer_6 - 3 * (value_50 / 3);
            if (!((uint8)pointer_2 + 3 * (uint8)pointer_3))
                placement_surface_normal_value_2 = (float *)&placement_surface_normal_value;
            LOW8(pointer_2) = (uint8)pointer_2 - 1;
            ++value_50;
            pointer_6 = (int64 *)((char *)pointer_6 + 4);
            *placement_surface_normal_value_2 =
                (float)(amount_6 * *((float *)&current_placement_position_xy_2 + value_53)) + *placement_surface_normal_value_2;
        }
        if ((value_51 & 0x800000) != 0) {
            current_held_object_height_offset = held_object_height_offset;
            for (nn = 0; nn != 3; ++nn) {
                amount_7 = *(float *)&current_held_object_height_offset;
                if (nn != 2)
                    amount_7 = 0.0;
                *((float *)&edited_entity_handle + nn + 22) = amount_7 + *((float *)&edited_entity_handle + nn + 48);
            }
            placement_surface_normal_value = 0;
        }
    }
    if (current_spooner_pad_button_bits_2 == 2) {
        *(float *)&placement_surface_normal_value = (float)((float)(*(float *)&wide_3 * (float)(vector_57.m128_f32[0] * 1.5)) * amount_3) +
                                                    *(float *)&placement_surface_normal_value;
        if (HIGH32(placement_alpha_and_step))
            *(float *)&placement_zoom_value =
                (float)(1.0 - (float)(amount_3 * (float)(*(float *)&wide_3 * vector_61.m128_f32[0]))) * *(float *)&placement_zoom_value;
        if (!is_edited_entity_new && vector_59.m128_f32[0] != 0.0) {
            placement_move_mode = 4;
            *(float *)&held_object_distance =
                (float)(amount_3 * (float)(*(float *)&wide_3 * (float)((float)((float)(*(float *)&held_object_distance * 0.5) + 1.0) *
                                                                       vector_59.m128_f32[0]))) +
                *(float *)&held_object_distance;
        }
    }
    amount_8 = *(float *)&placement_zoom_value;
    value_54 = LOW32(vector_53.m256_f32[2]);
    if (LOW32(vector_53.m256_f32[2])) {
        snap_value_to_step_3 =
            ((float (*)())snap_value_to_step)(pointer_2, pointer_3, value_45, *(float *)&placement_zoom_value, vector_58.m128_f32[0]);
        amount_8 = (float)((float)value_54 * vector_58.m128_f32[0]) + snap_value_to_step_3;
    }
    if ((value_170 & 0x8000u) != 0LL)
        amount_8 = 100.0;
    current_edited_entity_list_2 = (uint32)edited_entity_list;
    pointer_7 = (uint64 *)(&loc_270C + 3);
    current_raycast_hit_position_z_2.m128_f32[0] = amount_8;
    vector_22 = vector_2;
    vector_22.m128_f32[0] = (float)(int)clamp_size_percent((uint32)edited_entity_list, 9999);
    vector_23.m128_i32[0] = 1092616192;
    vector_23.m128_i32[1] = 1092616192;
    vector_23.m128_i32[2] = 1092616192;
    vector_23.m128_i32[3] = 1092616192;
    value_153 = HIGH32(wide_9);
    vector_22.m128_i32[0] = minf(vector_22.m128_f32[0], current_raycast_hit_position_z_2.m128_f32[0]);
    placement_zoom_value =
        v_blendvps(vector_22, vector_23, v_cmpltss((Vec128)current_raycast_hit_position_z_2.m128_u32[0], (Vec128)0x41200000u)).m128_u32[0];
    current_held_object_distance = (Vec128)(uint32)held_object_distance;
    if (HIGH32(wide_9)) {
        LOW8(value_55) = 1;
        placement_move_mode = 4;
        current_held_object_distance.m128_f32[0] =
            (float)((float)((float)((float)(*(float *)&held_object_distance * 0.059999999) + 0.1) * (float)HIGH_INT32(wide_9)) *
                    *(float *)&wide_12) +
            *(float *)&held_object_distance;
    } else {
        LOW8(value_55) = placement_move_mode == 4;
    }
    vector_24 = (Vec128)0x42B40000u;
    vector_25.m128_i32[0] = 1069547520;
    vector_25.m128_i32[1] = 1069547520;
    vector_25.m128_i32[2] = 1069547520;
    vector_25.m128_i32[3] = 1069547520;
    LOW8(amount_52) = value_55;
    value_56 = value_41 != 0;
    current_raycast_hit_position_z_2.m128_i32[0] = 1119092736;
    vector_24.m128_i32[0] = minf(90.0, current_held_object_distance.m128_f32[0]);
    vector_26 = v_blendvps(vector_24, vector_25, v_cmpltss(current_held_object_distance, (Vec128)0x3FC00000u));
    held_object_distance = vector_26.m128_i32[0];
    vector_57 = vector_26;
    if ((uint8)value_55)
        current_raycast_hit_position_z_2.m128_f32[0] = vector_26.m128_f32[0] + 0.0099999998;
    *(uint64 *)&current_grab_offset_z = (uint32)grab_offset_z;
    current_is_edited_entity_new_2 = is_edited_entity_new;
    value_57 = (vector_63.m128_i8[0] != 0 || is_placement_surface_locked == 1) && value_56;
    value_58 = 0;
    LOW32(wide_12) = grab_offset_x;
    vector_61.m128_i32[0] = grab_offset_y;
    vector_58.m128_i32[0] = grab_offset_z;
    while (value_58 != 3) {
        wrap_angle_degrees_2 = wrap_angle_degrees(*(float *)((char *)&edited_entity_handle + value_58 * 4 + 124));
        amount_9 = vector_62.m128_f32[0];
        if (value_58 != 2)
            amount_9 = 0.0;
        listed_entity_3 = vector_63.m128_i8[0] == 0;
        *(float *)((char *)&edited_entity_handle + value_58 * 4 + 124) = wrap_angle_degrees_2;
        if (listed_entity_3)
            amount_9 = 0.0;
        wrap_angle_degrees_3 = wrap_angle_degrees(amount_9 + wrap_angle_degrees_2);
        if (value_57) {
            snap_value_to_step_4 = ((float (*)())snap_value_to_step)(current_edited_entity_list_2, 9999, value_55, wrap_angle_degrees_3,
                                                                     vector_60.m128_f32[0]);
            wrap_angle_degrees_3 = wrap_angle_degrees(snap_value_to_step_4);
        }
        *(float *)((char *)&edited_entity_handle + value_58 * 4 + 136) = wrap_angle_degrees_3;
        amount_10 = (float)((float)(*(float *)&wide_12 * *(float *)&buffer_9[value_58]) +
                            (float)(vector_61.m128_f32[0] * *(float *)&buffer_9[value_58 + 3])) -
                    (float)(vector_58.m128_f32[0] * *(float *)((char *)&value_156 + value_58 * 4));
        *(uint64 *)&current_grab_offset_z = *(uint32 *)((char *)&text_35 + value_58 * 4);
        amount_11 = (float)(amount_10 * current_raycast_hit_position_z_2.m128_f32[0]) + *(float *)&current_grab_offset_z;
        *(float *)&buffer_8[value_58] = amount_10;
        buffer_3[value_58 - 1] = amount_11;
        if (current_is_edited_entity_new_2)
            amount_12 = *(float *)((char *)&edited_entity_handle + value_58 * 4 + 88);
        else
            amount_12 = (float)(amount_10 * vector_57.m128_f32[0]) + *(float *)&current_grab_offset_z;
        *(float *)((char *)&current_placement_position_xy_4 + value_58 * 4) = amount_12;
        ++value_58;
    }
    value_59 = 1;
    if (current_is_edited_entity_new_2 || (pointer_7 = &text_32, current_edited_entity_list_2 = (uint64)&text_35,
                                           !(uint32)raycast_between_points(&text_35, &text_32, 0x13u, &edited_entity_handle,
                                                                           &current_placement_position_xy_2, &listed_entity_17))) {
        vector_27.m128_u64[0] = wide_10;
        value_60 = 0;
    } else {
        current_edited_entity_list_2 = (uint64)&current_placement_position_xy_2;
        pointer_7 = &text_35;
        current_raycast_hit_position_xy_3 = raycast_hit_position_xy;
        current_raycast_hit_position_z = raycast_hit_position_z;
        current_placement_position_xy_4 = current_placement_position_xy_2;
        amount_53 = amount_44;
        vector_57.m128_i32[0] = HIGH32(raycast_hit_position_xy);
        vector_60.m128_i32[0] = raycast_hit_position_xy;
        current_raycast_hit_position_z_2 = (Vec128)(uint32)raycast_hit_position_z;
        vector_62.m128_f32[0] =
            (float)(*(float *)&raycast_hit_position_z * *(float *)&raycast_hit_position_z) +
            (float)((float)(vector_60.m128_f32[0] * vector_60.m128_f32[0]) + (float)(vector_57.m128_f32[0] * vector_57.m128_f32[0]));
        distance_between_points = get_distance_between_points((float *)&current_placement_position_xy_2, (float *)&text_35);
        *(uint64 *)&current_grab_offset_z = v_cmpltss((Vec128)0x3F666666u, (Vec128)vector_62.m128_u32[0]).m128_u64[0] &
                                            v_cmpltss((Vec128)vector_62.m128_u32[0], (Vec128)0x3F8CCCCDu).m128_u64[0];
        vector_27.m128_u64[0] = wide_10;
        value_60 = LOW32(current_grab_offset_z);
        if (!LOW8(amount_52) ||
            (*(uint64 *)&current_grab_offset_z = (uint32)held_object_distance, *(float *)&held_object_distance > distance_between_points) &&
                ((current_grab_offset_z = 0.0, LOW8(value_55) = 0, value_153) ||
                 vector_59.m128_f32[0] != 0.0 && current_spooner_pad_button_bits_2 == 2)) {
            held_object_distance = LOW32(distance_between_points);
        }
        value_59 = 0;
    }
    current_placement_move_mode = placement_move_mode;
    if (placement_move_mode == 2) {
        vector_62.m128_i32[0] = data_2443c8[is_spooner_fast_move == 0];
        value_61 = 0;
        value_62 = value_60 & (AS_FLOAT(vector_27.m128_i32[0] & current_raycast_hit_position_z_2.m128_i32[0]) < 0.69999999);
        while (value_61 != 2) {
            amount_13 = 0.0;
            if (value_62)
                amount_13 = (float)(vector_62.m128_f32[0] * *((float *)&current_raycast_hit_position_xy_3 + value_61)) * 0.44999999;
            *((float *)&current_placement_position_xy_4 + value_61) = ((float (*)())snap_value_to_step)(
                current_edited_entity_list_2, pointer_7, value_55, amount_13 + *((float *)&current_placement_position_xy_4 + value_61),
                vector_62.m128_f32[0]);
            ++value_61;
        }
        if (value_59) {
            snap_value_to_step_5 =
                ((float (*)())snap_value_to_step)(current_edited_entity_list_2, pointer_7, value_55, amount_53, vector_62.m128_f32[0]);
            *(uint64 *)&current_grab_offset_z = vector_62.m128_u32[0];
            *(float *)&wide_12 = snap_value_to_step_5;
            current_placement_move_mode = 2;
            entity_10 = entity_17;
        } else {
            vector_27.m128_u64[0] = LOW32(amount_53);
            current_edited_entity_list_2 = (uint64)&vector_56;
            pointer_7 = (int64 *)&current_placement_position_xy_3;
            value_60 = 0;
            *(uint64 *)vector_56.m256_f32 = current_placement_position_xy_4;
            current_placement_position_xy_3 = current_placement_position_xy_4;
            *(float *)&wide_12 = amount_53;
            vector_56.m256_f32[2] = amount_53 + 1.2;
            amount_45 = amount_53 + -3.0;
            raycast_between_points_3 = raycast_between_points((int64 *)&vector_56, (int64 *)&current_placement_position_xy_3, 0x13u,
                                                              &edited_entity_handle, &current_placement_position_xy_2, 0);
            entity_10 = entity_17;
            if (raycast_between_points_3)
                *(float *)&wide_12 = amount_44;
            *(uint64 *)&current_grab_offset_z = vector_62.m128_u32[0];
            current_placement_move_mode = placement_move_mode;
        }
        snap_value_to_step_6 = ((float (*)())snap_value_to_step)(
            current_edited_entity_list_2, pointer_7, value_63, *(float *)&placement_surface_normal_value, *(float *)&current_grab_offset_z);
        amount_14 = snap_value_to_step_6 + *(float *)&wide_12;
    } else {
        amount_14 = *(float *)&placement_surface_normal_value + amount_53;
    }
    *(float *)&wide_12 = amount_14;
    amount_53 = amount_14;
    vector_61.m128_i8[0] = (current_placement_move_mode == 1) & value_60 & (current_edited_entity_list_4 != 2);
    if (vector_61.m128_i8[0] == 1) {
        current_placement_third_value = (Vec128)(uint32)placement_third_value;
        current_placement_third_value.m128_f32[0] = *(float *)&placement_third_value * 0.017453292;
        current_placement_third_value_2 = current_placement_third_value;
        current_placement_third_value_2.m128_f32[0] = (float)(*(float *)&placement_third_value * 0.017453292) + -1.5707964;
        vector_62 = current_placement_third_value_2;
        vector_58.m128_i32[0] = cos_approx(*(float *)&placement_third_value * 0.017453292);
        vector_28 = vector_62;
        vector_28.m128_f32[0] = vector_62.m128_f32[0] + 6.2831855;
        vector_28.m128_f32[0] = cos_approx(v_blendvps(vector_62, vector_28, v_cmpltss(vector_62, (Vec128)0xC0490FDB)).m128_f32[0]);
        vector_29 = (Vec128)vector_57.m128_u32[0];
        vector_29.m128_f32[0] =
            (float)(vector_57.m128_f32[0] * vector_58.m128_f32[0]) - (float)(vector_60.m128_f32[0] * vector_28.m128_f32[0]);
        amount_15 = (float)(vector_60.m128_f32[0] * vector_58.m128_f32[0]) + (float)(vector_57.m128_f32[0] * vector_28.m128_f32[0]);
        vector_30 = (Vec128)(*(uint128 *)&vector_29 ^ *(uint128 *)&vector_55);
        vector_62.m128_f32[0] = amount_15;
        vector_60 = vector_29;
        vector_30.m128_f32[0] = AS(float, atan2_approx(AS(vec_f4, AS_FLOAT(vector_29.m128_i32[0] ^ vector_55.m128_i32[0])),
                                                       AS(vec_f4, current_raycast_hit_position_z_2.m128_f32[0])));
        vector_58 = vector_30;
        vector_30.m128_f32[0] = AS(float, atan2_approx(AS(vec_f4, vector_62.m128_f32[0]),
                                                       AS(vec_f4, sqrtf((float)(vector_60.m128_f32[0] * vector_60.m128_f32[0]) +
                                                                        (float)(current_raycast_hit_position_z_2.m128_f32[0] *
                                                                                current_raycast_hit_position_z_2.m128_f32[0])))));
        current_grab_offset_z = *(double *)vector_58.m128_u64;
        vector_27.m128_i32[0] = 1113927393;
        vector_27.m128_i32[1] = 1113927393;
        vector_27.m128_i32[2] = 1113927393;
        vector_27.m128_i32[3] = 1113927393;
        value_64 = vector_30.m128_i32[0];
        vector_31 = vector_58;
        vector_31.m128_i32[1] = value_64;
        placement_scale_values = v_mulps(vector_31, vector_27).m128_u64[0];
    }
    if (!is_edited_entity_new)
        has_placement_surface_hit =
            ((current_raycast_hit_position_z_2.m128_f32[0] > 0.69999999) | (uint8)value_60 ^ 1) & ((uint8)value_59 ^ 1);
    *(uint64 *)&current_placement_zoom_value = (uint32)placement_zoom_value;
    is_collision_scale_kept = current_spooner_pad_button_bits_2 == 2;
    if (!HIGH32(placement_alpha_and_step) ||
        (*(float *)&current_placement_zoom_value = *(float *)&placement_zoom_value + 0.5,
         value_65 = (int)(float)(*(float *)&placement_zoom_value + 0.5), (uint32)placement_alpha_and_step == value_65)) {
        value_66 = 1;
        if (!vector_63.m128_i8[0])
            goto LABEL_375;
    } else {
        if (vector_63.m128_i8[0]) {
            set_held_object_size(value_65);
            value_66 = 1;
            placement_last_input_frame = menu_frame_counter;
            goto LABEL_377;
        }
        if (!last_edit_kind && menu_frame_counter - placement_last_input_frame > 3 * (uint32)!is_object_kind_2 + 1) {
            set_held_object_size(value_65);
            placement_last_input_frame = menu_frame_counter;
            store_entity_extra_value((uint32)edited_entity_list, edited_entity_index, value_65);
        }
    LABEL_375:
        value_66 = 0;
        if ((uint32)(menu_frame_counter - placement_last_input_frame) <= 7)
            call_native_int(NATIVE_SET_ENTITY_COLLISION, &edited_entity_handle, 5, 0, 1, 0);
    }
LABEL_377:
    value_67 = value_66 & (entity_10 != 0);
    if ((value_67 & ((uint32)placement_alpha_and_step != 100)) == 1) {
        hook_entity_scale(entity_10, &edited_entity_handle, (float)(int)placement_alpha_and_step / 100.0);
        HIGH32(current_placement_zoom_value) = vector_2.m128_i32[1];
        *(float *)&current_placement_zoom_value = (float)(int)placement_alpha_and_step / 100.0;
        set_matrix_scale(entity_10, *(float *)&current_placement_zoom_value);
        listed_entity_4 = listed_entity_18;
        current_edited_entity_handle = tracked_entity_slot_18;
    } else {
        listed_entity_4 = listed_entity_18;
        current_edited_entity_handle = tracked_entity_slot_18;
        if (value_67)
            release_entity_scale_slots(entity_10);
    }
    entity_11 = (int64)entity_10;
    listed_entity_3 = entity_10 == 0;
    entity_12 = listed_entity_17;
    value_68 = current_edited_entity_list_4 != 2 && (is_edited_entity_new | placement_move_mode ^ 3) == 0 && !listed_entity_3 &&
               listed_entity_17 != 0;
    if (!value_68) {
    LABEL_410:
        entity_13 = entity_11;
        if (entity_11) {
            listed_entity_18 = listed_entity_4;
            set_entity_rotation_radians(&edited_entity_handle, (float *)&placement_scale_values);
            if (value_68) {
                scale_offset_to_object_size(entity_11, buffer_5);
                current_edited_entity_handle = tracked_entity_slot_18;
                ((int128 (*)())get_box_support_distance)(buffer_5, &value_161, &value_162, &data_27e408, current_placement_zoom_value,
                                                         current_grab_offset_z, *(double *)vector_27.m128_u64);
                value_80 = long_2ed450;
                listed_entity_4 = listed_entity_18;
                goto LABEL_413;
            }
            listed_entity_4 = listed_entity_18;
            if (current_edited_entity_list_4 != 2)
                goto LABEL_393;
        }
        goto LABEL_415;
    }
    listed_entity_3 = AT(uint8, listed_entity_17, 48) == 3;
    vector_58.m128_i8[0] = 1;
    if (!listed_entity_3 && (uint32)get_entity_bounds(listed_entity_17, buffer_3, buffer_4) &&
        (uint32)get_entity_bounds(entity_17, &value_161, &value_162)) {
        pointer_8 = &vector_56;
        vector_60.m128_u64[0] = value_60;
        copy_scaled_entity_matrix(entity_12, &vector_56);
        decompose_matrix_to_transform(&vector_56, &spooner_data_279900, buffer_8, (float *)&value_152);
        vector_32.m128_i32[0] = 1065353216;
        vector_32.m128_i32[1] = 1065353216;
        vector_32.m128_i32[2] = 1065353216;
        vector_32.m128_i32[3] = 1065353216;
        value_69 = 0;
        value_70 = 0;
        vector_57 = (Vec128)value_152;
        vector_33 = v_cmpltps((Vec128)(value_152 & wide_10), vector_32);
        if (v_testpdc((Vec128)v_shufps(vector_33, vector_33, 80), (Vec128)v_pcmpeqd((Vec128)vector_32, (Vec128)vector_32)))
            value_70 = (int)(float)(((float (*)())snap_value_to_step)(&vector_56, &spooner_data_279900, 0,
                                                                      *(float *)&placement_rotation_yaw, 90.0) /
                                    90.0) &
                       3;
        vector_34 = vector_2;
        value_71 = (uint32)(4 * value_70);
        vector_59.m128_u64[0] = value_70;
        amount_16 = *(float *)((char *)&spooner_data_2423e0 + value_71);
        amount_17 = *(float *)((char *)&spooner_data_242180 + value_71);
        current_placement_position_xy = &current_placement_position_xy_3;
        vector_34.m128_f32[0] = (float)(int)placement_alpha_and_step / 100.0;
        current_placement_position_xy_3 = v_subps((Vec128)current_placement_position_xy_2, (Vec128)(uint64)value_155).m128_u64[0];
        amount_45 = amount_44 - amount_46;
        LOW8(current_placement_position_xy) = (value_70 & 1) == 0;
        value_72 = 0;
        *((float *)&wide_11 + 2) = vector_34.m128_f32[0] * (float)(0.5 * (float)(amount_49 + amount_50));
        value_73 = v_addps((Vec128)(uint64)value_161, (Vec128)value_162).m128_u64[0];
        vector_35.m128_i32[0] = 1056964608;
        vector_35.m128_i32[1] = 1056964608;
        vector_35.m128_i32[2] = 1056964608;
        vector_35.m128_i32[3] = 1056964608;
        amount_18 = (float)(0.5 * *(float *)&value_73) * vector_34.m128_f32[0];
        amount_19 = vector_34.m128_f32[0] * (float)(0.5 * *((float *)&value_73 + 1));
        vector_36 = v_mulps(v_subps((Vec128)value_162, (Vec128)(uint64)value_161), vector_35);
        vector_35.m128_f32[0] = vector_34.m128_f32[0];
        vector_35.m128_f32[1] = vector_34.m128_f32[0];
        vector_35.m128_f32[2] = vector_34.m128_f32[0];
        vector_35.m128_f32[3] = vector_34.m128_f32[0];
        vector_37 = v_mulps(vector_35, vector_36);
        *(float *)&value_74 = (float)(amount_18 * amount_16) - (float)(amount_19 * amount_17);
        *(float *)&value_75 = (float)(amount_18 * amount_17) + (float)(amount_16 * amount_19);
        vector_27 = v_shufps(vector_37, vector_37, 225);
        *(uint64 *)&wide_11 = JOIN64(value_75, value_74);
        placement_position_z = LOW32(amount_46);
        value_163 =
            v_blendvps(vector_27, vector_37, (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)current_placement_position_xy), 31)).m128_u64[0];
        placement_position_xy = value_155;
        amount_51 = vector_34.m128_f32[0] * (float)(0.5 * (float)(amount_50 - amount_49));
        while (1) {
            value_76 = value_69;
            if (value_72 == 3)
                break;
            vector_34.m128_i32[0] = sqrtf(dot_product_3d_106b1c(pointer_8->m256_f32, pointer_8->m256_f32));
            vector_38.m128_i32[0] = 1065353216;
            vector_38.m128_i32[1] = 1065353216;
            vector_38.m128_i32[2] = 1065353216;
            vector_38.m128_i32[3] = 1065353216;
            vector_39 = (Vec128)(uint32)buffer_4[value_72];
            vector_40 = v_blendvps(vector_38, vector_34, v_cmpltss((Vec128)0x38D1B717u, vector_34));
            amount_20 = buffer_3[value_72];
            current_raycast_hit_position_z_2 = vector_40;
            buffer_6[value_72] = vector_40.m128_f32[0];
            vector_38.m128_f32[0] = amount_20 + vector_39.m128_f32[0];
            amount_21 = vector_39.m128_f32[0] - amount_20;
            vector_41 = vector_39;
            vector_41.m128_f32[0] = (float)(vector_40.m128_f32[0] * (float)(amount_21 * 0.5)) + 0.000099999997;
            amount_22 = vector_40.m128_f32[0] * (float)(vector_38.m128_f32[0] * 0.5);
            vector_27 = vector_40;
            vector_27.m128_f32[0] = amount_22;
            vector_62.m128_f32[0] = amount_22;
            buffer_7[value_72] = amount_22;
            vector_63 = vector_41;
            *(&amount_47 + value_72) = vector_41.m128_f32[0];
            vector_41.m128_f32[0] = dot_product_3d_106b1c((float *)&current_placement_position_xy_3, pointer_8->m256_f32);
            vector_42 = vector_63;
            value_77 = value_72;
            vector_42.m128_f32[1] = *(&amount_47 + value_69);
            vector_41.m128_f32[0] = (float)(vector_41.m128_f32[0] / current_raycast_hit_position_z_2.m128_f32[0]) - vector_62.m128_f32[0];
            *((uint32 *)&text_34 + value_72) = vector_41.m128_i32[0];
            vector_41.m128_i32[1] = *((uint32 *)&text_34 + value_69);
            vector_34 = v_divps((Vec128)(*(uint128 *)&vector_41 & wide_10), vector_42);
            if (vector_34.m128_f32[0] <= vector_34.m128_f32[1])
                value_77 = value_69;
            ++value_72;
            pointer_8 = (Vec256 *)((char *)pointer_8 + 16);
            value_69 = value_77;
        }
        LOW32(wide_4) = 0x7FFFFFFF;
        DWORD1(wide_4) = 0x7FFFFFFF;
        DWORD2(wide_4) = 0x7FFFFFFF;
        HIGH32(wide_4) = 0x7FFFFFFF;
        vector_43 = vector_55;
        listed_entity_4 = listed_entity_18;
        current_edited_entity_handle = tracked_entity_slot_18;
        LOW8(value_60) = vector_60.m128_i8[0];
        pointer_9 = &vector_56;
        value_82 = 0;
        while (2) {
            if (value_82 == 3) {
                HIGH32(current_grab_offset_z) = vector_2.m128_i32[1];
                *(float *)&current_grab_offset_z = (float)vector_59.m128_i32[0];
                placement_scale_values = vector_57.m128_u64[0];
                HIGH32(current_placement_zoom_value) = 0;
                *(float *)&current_placement_zoom_value = wrap_angle_degrees((float)((float)vector_59.m128_i32[0] * 90.0) + amount_43);
                entity_11 = (int64)entity_17;
                value_68 = vector_58.m128_i8[0];
                placement_third_value = LOW32(current_placement_zoom_value);
                has_placement_surface_hit = 1;
                goto LABEL_410;
            }
            if (value_82 == value_76) {
                vector_45 = (Vec128) * ((uint32 *)&amount_47 + value_76);
                vector_44 = (Vec128) * ((uint32 *)&text_34 + value_76);
                vector_45.m128_f32[0] = vector_45.m128_f32[0] + *((float *)&value_163 + value_76);
                goto LABEL_404;
            }
            wide_5 = *((uint32 *)&amount_47 + value_82);
            vector_44 = (Vec128) * ((uint32 *)&text_34 + value_82);
            amount_23 = 0.0;
            *(float *)&wide_5 = *(float *)&wide_5 - *((float *)&value_163 + value_82);
            vector_45 = (Vec128)(wide_5 & wide_4);
            vector_43 = vector_55;
            if ((float)(vector_45.m128_f32[0] * 0.5) <= AS_FLOAT(vector_44.m128_i32[0] & 0x7FFFFFFF))
            LABEL_404:
                LOW32(amount_23) =
                    v_blendvps(vector_45, (Vec128)(*(uint128 *)&vector_45 ^ *(uint128 *)&vector_43), v_cmpltss(vector_44, (Vec128)0LL))
                        .m128_u32[0];
            vector_27.m128_u64[0] = LOW32(buffer_6[value_82]);
            value_83 = 0;
            amount_24 = (float)(amount_23 + buffer_7[value_82]) - *((float *)&wide_11 + value_82);
            while (value_83 != 3) {
                *((float *)&edited_entity_handle + value_83 + 25) =
                    (float)(amount_24 * (float)(pointer_9->m256_f32[value_83] / vector_27.m128_f32[0])) +
                    *((float *)&edited_entity_handle + value_83 + 25);
                ++value_83;
            }
            ++value_82;
            pointer_9 = (Vec256 *)((char *)pointer_9 + 16);
            continue;
        }
    }
    set_entity_rotation_radians(&edited_entity_handle, (float *)&placement_scale_values);
    entity_13 = (int64)entity_17;
LABEL_393:
    if (!(uint32)get_entity_bounds(entity_13, &value_161, &value_162)) {
    LABEL_415:
        placement_position_xy = current_placement_position_xy_4;
        *(float *)&placement_position_z = *(float *)&wide_12 - *(float *)&held_object_height_offset;
        goto LABEL_416;
    }
    value_78 = vector_61.m128_u8[0];
    scale_offset_to_object_size(entity_13, buffer_5);
    current_raycast_hit_position_xy_2 = &current_raycast_hit_position_xy_3;
    if ((value_60 & 1) == 0)
        current_raycast_hit_position_xy_2 = 0;
    value_79 = value_78;
    current_edited_entity_handle = tracked_entity_slot_18;
    push_box_out_of_surface(buffer_5, &value_161, &value_162, (float *)&current_placement_position_xy_4, current_raycast_hit_position_xy_2,
                            value_79);
    listed_entity_4 = listed_entity_18;
    entity_13 = (int64)entity_17;
    ((int128 (*)())get_box_support_distance)(buffer_5, &value_161, &value_162, &data_27e408, current_placement_zoom_value,
                                             current_grab_offset_z, *(double *)vector_27.m128_u64);
    value_80 = long_2ed450;
LABEL_413:
    held_object_height_offset = LOW32(current_placement_zoom_value);
    spooner_long_2e38b0 = value_80;
LABEL_416:
    vector_46 = AS(Vec128, 0u);
    value_84 = -3;
    value_85 = wide_10;
    while (value_84) {
        vector_47 = (Vec128) * ((uint32 *)&edited_entity_handle + value_84 + 28);
        vector_48 = (Vec128) * ((uint32 *)&edited_entity_handle + value_84 + 31);
        if (AS_FLOAT(vector_47.m128_i32[0] & value_85) >= 100000.0) {
            vector_47 = (Vec128) * ((uint32 *)&edited_entity_handle + value_84 + 31);
            *((uint32 *)&edited_entity_handle + value_84 + 28) = vector_48.m128_i32[0];
        }
        vector_49 = vector_47;
        vector_49.m128_f32[0] = vector_47.m128_f32[0] - vector_48.m128_f32[0];
        vector_48.m128_f32[0] = vector_48.m128_f32[0] - vector_47.m128_f32[0];
        ++value_84;
        vector_46 = v_blendvps(v_blendvps(vector_46, (Vec128)0x3F800000u, v_cmpltss((Vec128)0x41C80000u, vector_48)), (Vec128)0x3F800000u,
                               v_cmpltss((Vec128)0x41C80000u, vector_49));
    }
    vector_50 = vector_54;
    vector_50.m128_f32[0] = vector_54.m128_f32[0] * 18.0;
    value_86 = v_cmpneqss(vector_46, (Vec128)0).m128_u8[0];
    amount_25 = 1.0;
    value_87 = (uint8)(v_cmpltss((Vec128)0x3F800000u, vector_50).m128_u8[0] | value_86);
    amount_26 = 1.0;
    if (!is_edited_entity_new)
        amount_26 = vector_54.m128_f32[0] * 18.0;
    if ((value_87 & 1) == 0)
        amount_25 = amount_26;
    for (i1 = 0; i1 != 3; ++i1) {
        wide_6 = *((uint32 *)&edited_entity_handle + i1 + 28);
        *((float *)&edited_entity_handle + i1 + 28) =
            (float)(amount_25 * (float)(*((float *)&edited_entity_handle + i1 + 25) - *(float *)&wide_6)) + *(float *)&wide_6;
    }
    if (entity_13)
        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &edited_entity_handle, 8, &placement_start_position_xy, 1, 0);
    LOW32(capture_entity_transform_2) = placement_position_xy;
    listed_entity_5 = listed_entity_19;
    LOW8(is_ground_probe_wanted) = 1;
    *(uint32 *)&current_placement_position_xy_5[8] = placement_position_z;
    *(uint64 *)current_placement_position_xy_5 = placement_position_xy;
    *(uint32 *)&current_placement_position_xy_5[20] = placement_third_value;
    *(uint64 *)&current_placement_position_xy_5[12] = placement_scale_values;
    *(uint16 *)&current_placement_position_xy_5[24] = placement_alpha_and_step;
    current_placement_position_xy_5[26] = placement_option_bits;
    int_2ed438 = placement_position_z;
    spooner_saved_game_values = placement_position_xy;
LABEL_431:
    if (!listed_entity_5) {
    LABEL_435:
        LOW8(capture_entity_transform_2) = 1;
        vector_62.m128_i32[0] = capture_entity_transform_2;
        goto LABEL_436;
    }
LABEL_432:
    value_88 = 7;
    if (listed_entity_5 != listed_entity_4)
        value_88 = value_169;
    draw_entity_highlight(buffer_9, current_edited_entity_handle, buffer_10[0], listed_entity_5, value_88);
    vector_62.m128_i32[0] = 0;
LABEL_436:
    if (listed_entity_4 && listed_entity_4 != listed_entity_5)
        draw_entity_highlight(buffer_9, current_edited_entity_handle, buffer_10[0], listed_entity_4, 7u);
    current_esp_box_style = esp_box_style;
    current_selection_box_kind = selection_box_kind;
    current_selection_box_color_index = selection_box_color_index;
    if ((int)get_free_draw_slots() >= 2) {
        esp_box_style = 2;
        selection_box_kind = 3;
        value_89 = value_169;
        selection_box_color_index = -1;
        draw_screen_line(value_169, 230, 0.49000001, AS(vec_f4, 0.5), 0.50999999, 0.5);
        draw_screen_line(value_89, 230, 0.5, AS(vec_f4, 0.48249999), 0.5, 0.51749998);
        esp_box_style = current_esp_box_style;
        selection_box_kind = current_selection_box_kind;
        selection_box_color_index = current_selection_box_color_index;
    }
    entity_action_flags_2 = entity_action_flags_5;
    for (i2 = 0; i2 != 3; ++i2)
        *(&amount_47 + i2) = *(float *)&current_placement_position_xy_5[4 * i2] - *((float *)&text_35 + i2);
    spooner_activity_flags = entity_action_flags_2;
    amount_27 = (float)(amount_47 * amount_47) + (float)(amount_48 * amount_48);
    amount_28 = *(float *)&value_160;
    if (spooner_byte_2cad7a) {
        pointer_10 = buffer_1;
    } else {
        current_raycast_hit_position_z_2.m128_f32[0] = (float)(amount_47 * amount_47) + (float)(amount_48 * amount_48);
        vector_63.m128_i32[0] = value_160;
        if (vector_62.m128_i8[0])
            pointer_10 = translate_text("Spooner mode");
        else
            pointer_10 = get_entity_display_name(listed_entity_5, buffer_10[0], current_edited_entity_index_8);
        amount_28 = vector_63.m128_f32[0];
        amount_27 = current_raycast_hit_position_z_2.m128_f32[0];
    }
    *(uint64 *)&wide_12 = pointer_10;
    value_90 = 0;
    amount_29 = (float)(amount_28 * amount_28) + amount_27;
    vector_63.m128_i32[0] = 0;
    if (!spooner_byte_2cad7a)
        vector_63.m128_i32[0] = current_edited_entity_index_8;
    current_raycast_hit_position_z_2.m128_i32[0] = buffer_10[0];
    vector_61.m128_i32[0] = sqrtf(amount_29);
    value_91 = 224LL * ((spooner_double_buffer_index & 1) == 0);
    *(uint128 *)((char *)&spooner_state_records + value_91) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 16) = 0u;
    *(uint32 *)((char *)&spooner_state_records + value_91) = entity_action_flags_2;
    current_spooner_pad_button_bits = current_spooner_pad_button_bits_2;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 192) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 208) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 160) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 176) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 128) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 144) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 96) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 112) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 64) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 80) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 32) = 0u;
    *(uint128 *)((char *)&spooner_state_records + value_91 + 48) = 0u;
    text_1 = (char *)&spooner_state_records + value_91;
    *((uint32 *)text_1 + 1) = current_spooner_pad_button_bits;
    *((uint32 *)text_1 + 6) = is_spooner_fast_move;
    *((uint32 *)text_1 + 3) = spooner_data_242760[spooner_rotation_mode];
    *(uint32 *)((char *)&spooner_state_records + value_91 + 28) = count_occupied_spooner_slots();
    *(uint32 *)((char *)&spooner_state_records + value_91 + 64) = -1;
    if (current_spooner_pad_button_bits == 3)
        value_90 = (int)(float)((float)(get_spooner_move_speed() * 1000.0) + 0.5);
    amount_30 = vector_61.m128_f32[0];
    entity_action_flags_3 = entity_action_flags_5;
    current_spooner_snap_mode = spooner_snap_mode;
    *((uint32 *)text_1 + 4) = value_90;
    current_spooner_move_mode = &spooner_move_mode;
    vector_51.m128_i32[0] = -1090519040;
    vector_51.m128_i32[1] = -1090519040;
    vector_51.m128_i32[2] = -1090519040;
    vector_51.m128_i32[3] = -1090519040;
    vector_52.m128_i32[0] = 1056964608;
    vector_52.m128_i32[1] = 1056964608;
    vector_52.m128_i32[2] = 1056964608;
    vector_52.m128_i32[3] = 1056964608;
    amount_31 = amount_30 * 100.0;
    *((uint32 *)text_1 + 5) = current_spooner_snap_mode;
    if ((entity_action_flags_3 & 0xC) != 0)
        current_spooner_move_mode = &placement_move_mode;
    *((uint32 *)text_1 + 2) = *current_spooner_move_mode;
    value_92 = (int)amount_31;
    current_edited_entity_handle_2 = 0u;
    *((uint32 *)text_1 + 8) = value_92;
    *((uint32 *)text_1 + 15) = *(int16 *)&current_placement_position_xy_5[24];
    for (i3 = 0; i3 != 3; ++i3) {
        amount_32 = 100.0 * *(float *)&current_placement_position_xy_5[4 * i3];
        *(uint32 *)&text_1[4 * i3 + 48] =
            (int)(float)(*(float *)&current_placement_position_xy_5[4 * i3 + 12] +
                         v_blendvps(vector_52, vector_51,
                                    v_cmpltss((Vec128) * (uint32 *)&current_placement_position_xy_5[4 * i3 + 12], (Vec128)0LL))
                             .m128_f32[0]);
        *(uint32 *)&text_1[4 * i3 + 36] = (int)amount_32;
    }
    value_93 = (uint64)(text_1 + 140);
    copy_utf8_string((uint64)(text_1 + 92), (int64)(text_1 + 140), wide_12);
    if (vector_62.m128_i8[0])
        goto LABEL_494;
    value_94 = AT(uint64, listed_entity_19, 32);
    value_95 = game_417710(AT(uint32, listed_entity_19, 156));
    is_valid = is_valid_pointer(value_94);
    is_valid_2 = is_valid;
    value_96 = 0;
    value_97 = 0;
    if (*tracked_entity_slot_18 != 0) {
        is_valid_3 = is_valid;
        entity_alpha = call_native_int(NATIVE_GET_ENTITY_ALPHA, tracked_entity_slot_18, 2, 0, 0, 0);
        is_valid_2 = is_valid_3;
        value_97 = 8 * ((entity_alpha & 0xFEu) < 0xFA);
    }
    value_98 = AT(uint32, listed_entity_19, 52);
    vector_56.m256_f32[0] = 0.0;
    LOW32(wide_12) = value_98;
    if (is_valid_2)
        value_96 = AT(uint32, value_94, 104);
    value_99 = current_raycast_hit_position_z_2.m128_i32[0];
    value_100 = 2;
    *((uint32 *)text_1 + 21) = value_96;
    vector_62.m128_u64[0] = value_95;
    if (value_99 == 4)
        goto LABEL_473;
    if (value_99 == 3) {
        value_100 = 5;
    LABEL_473:
        value_102 = 0;
        *((uint16 *)text_1 + 44) = value_100;
    LABEL_474:
        listed_entity_6 = listed_entity_19;
        game_D08970(listed_entity_19, &vector_56, &current_placement_position_xy_2, 0.0);
        *(uint64 *)&current_edited_entity_handle_2 = LOW32(vector_56.m256_f32[0]);
        goto LABEL_475;
    }
    if (value_99 != 2) {
        if (vector_63.m128_i32[0] >= 0 || (uint32)can_control_entity(listed_entity_19)) {
            value_100 = 0;
        } else if (value_95) {
            value_100 = AT(uint8, value_95, 332) == 0;
        } else {
            value_100 = 1;
        }
        goto LABEL_473;
    }
    if (is_valid_2)
        value_101 = (AT(uint32, value_94, 612) != -156825994) + 3;
    else
        value_101 = 4;
    listed_entity_11 = listed_entity_19;
    *((uint16 *)text_1 + 44) = value_101;
    value_102 = 1;
    if ((uint32)is_ped_safe_to_use(listed_entity_11))
        goto LABEL_474;
    listed_entity_6 = listed_entity_19;
    *(uint64 *)&current_edited_entity_handle_2 = 0;
LABEL_475:
    value_103 = -1;
    if (*(float *)&current_edited_entity_handle_2 > 0.0)
        value_103 = (int)*(float *)&current_edited_entity_handle_2;
    value_104 = wide_12;
    if (value_102)
        value_103 = (int)*(float *)&current_edited_entity_handle_2;
    if (current_raycast_hit_position_z_2.m128_i32[0] == 4)
        value_103 = (int)*(float *)&current_edited_entity_handle_2;
    *((uint32 *)text_1 + 16) = value_103;
    value_105 = (value_104 >> 17) & 1;
    if ((value_104 & 1) == 0)
        value_97 = 4;
    value_106 = 0;
    if (vector_62.m128_u64[0]) {
        LOW8(value_106) = *(uint8 *)(vector_62.m128_u64[0] + 332) != 0;
        value_106 *= 16;
    }
    value_107 = value_106 | ~AT(uint8, listed_entity_6, 49) & 2 | value_105 | value_97;
    value_108 = vector_63.m128_i32[0] < 0;
    *((uint16 *)text_1 + 45) = value_107;
    if (value_108)
        *((uint16 *)text_1 + 45) = removal_block_reason_code | value_107;
    for (i4 = 0; i4 != 80; ++i4) {
        spawned_entity_slot_2 = get_spawned_entity_slot(i4, buffer_5);
        value_109 = *((uint32 *)text_1 + 18) - ((get_entity_from_handle(spawned_entity_slot_2) == 0) - 1);
        value_108 = vector_63.m128_i32[0] < 0;
        *((uint32 *)text_1 + 18) = value_109;
        if (!value_108 && is_same_handle(spawned_entity_slot_2, tracked_entity_slot_18))
            *((uint32 *)text_1 + 17) = value_109;
    }
    entity_action_flags_3 = entity_action_flags_5;
    value_93 = (uint64)(text_1 + 140);
LABEL_494:
    if (value_168 | entity_action_flags_3 & 4)
        *((uint16 *)text_1 + 45) = (*((uint16 *)text_1 + 45) & 0xFFFC | current_placement_position_xy_5[26] & 3) ^ 2;
    listed_entity_7 = listed_entity_19;
    if ((entity_action_flags_3 & 8) != 0) {
        current_spooner_catalog_page_offset_2 = spooner_catalog_page_offset;
        *((uint16 *)text_1 + 45) = 0;
        *((uint32 *)text_1 + 19) = current_spooner_catalog_page_offset_2 + 1;
        *((uint32 *)text_1 + 20) = value_159;
        if (spooner_catalog_item_index >= 2LL) {
            current_edited_entity_handle_2 = *(uint128 *)(spooner_catalog_categories + 32LL * spooner_catalog_item_index - 56);
            buffer_5[0] = current_edited_entity_handle_2;
            *(uint64 *)&buffer_5[1] = *(uint64 *)(spooner_catalog_categories + 32LL * spooner_catalog_item_index - 40);
            BYTE8(buffer_5[1]) = 0;
        }
        if (spooner_catalog_item_index) {
            if (spooner_catalog_item_index == 1) {
                text_6 = "Recent";
                goto LABEL_503;
            }
            text_7 = buffer_5;
        } else {
            text_6 = "Favourite objects";
        LABEL_503:
            text_7 = translate_text(text_6);
        }
        copy_utf8_string(value_93, (int64)(text_1 + 168), text_7);
    }
    if (editor_message_text) {
        value_110 = 120;
        if (!is_frame_rate_high)
            value_110 = 60;
        if (menu_frame_counter - spooner_int_2cadec < value_110)
            copy_utf8_string((uint64)(text_1 + 168), (int64)(text_1 + 224), editor_message_text);
    }
    LOW32(listed_entity) = 2;
    if (spooner_double_buffer_index != -1)
        LOW32(listed_entity) = spooner_double_buffer_index + 1;
    spooner_double_buffer_index = listed_entity;
    listed_entity_8 = 0;
    current_edited_entity_index_2 = current_edited_entity_index_8;
    LOW8(listed_entity) = spooner_byte_2cad7a;
    listed_entity_9 = listed_entity_7 & ((int64)current_edited_entity_index_8 >> 63);
    if (!listed_entity_9)
        listed_entity_8 = listed_entity_7;
    if (entity_17 == 0 || spooner_byte_2cad7a != 0) {
        value_111 = value_170;
        if ((value_170 & 0x8010000) != 0) {
            LOW8(listed_entity) = undo_or_redo_edit((value_170 & 0x10000) == 0);
            if (!spooner_byte_2cad7a)
                return listed_entity;
        LABEL_531:
            if ((value_111 & 2) != 0) {
                step_catalog_selection_3 = long_2ed450;
                compose_placement_state(&vector_56, 6 - ((is_placement_alternate_mode == 0) - 1));
                if (!step_catalog_selection_3 || edited_entity_handle == 0 && spooner_long_2e38b0 != step_catalog_selection_3) {
                    text_10 = "Still loading";
                    goto LABEL_536;
                }
                if (edited_entity_handle == 0) {
                    current_spooner_catalog_page_offset_4 = 0;
                    LOW32(listed_entity) = spawn_catalog_object(step_catalog_selection_3, &vector_56, buffer_1, 0, 1);
                    if ((uint32)listed_entity) {
                        LOW8(listed_entity) = add_recent_model(step_catalog_selection_3, buffer_1);
                        if (spooner_catalog_item_index != 1)
                            current_spooner_catalog_page_offset_4 = spooner_catalog_page_offset;
                        spooner_catalog_page_offset = current_spooner_catalog_page_offset_4;
                    }
                } else if ((int)count_occupied_spooner_slots() <= 31 && has_free_object_slot()) {
                    place_held_object_2 = place_held_object(buffer_1);
                    spawned_entity_state =
                        get_spawned_entity_state(1, place_held_object_2, (int64 *)(spawned_entity_handles + 16LL * place_held_object_2), 1);
                    value_115 = LOW16(vector_56.m256_f32[6]);
                    if (spawned_entity_state)
                        AT(uint16, spawned_entity_state, 56) = LOW16(vector_56.m256_f32[6]);
                    value_116 = value_115;
                    apply_entity_state(1u, place_held_object_2, &vector_56);
                    build_undo_entry(buffer_5, 1, 1u, place_held_object_2);
                    push_undo_entry(buffer_5);
                    *(uint64 *)&ymmword_2ED3A0.m256_f32[6] = step_catalog_selection_3;
                    edited_entity_handle = 0u;
                    int_2ed3c0 = menu_frame_counter - 9;
                    add_recent_model(step_catalog_selection_3, buffer_1);
                    current_spooner_catalog_page_offset_3 = 0;
                    if (spooner_catalog_item_index != 1)
                        current_spooner_catalog_page_offset_3 = spooner_catalog_page_offset;
                    spooner_catalog_page_offset = current_spooner_catalog_page_offset_3;
                    text_13 = " frozen";
                    if ((BYTE2(vector_56.m256_f32[6]) & 1) == 0)
                        text_13 = (const char *)&data_265828;
                    write_log_line("spm place '%s' at %d %d %d size %d up %d%s", buffer_1, (uint32)(int)vector_56.m256_f32[0],
                                   (uint32)(int)vector_56.m256_f32[1], (uint32)(int)vector_56.m256_f32[2], value_116,
                                   (uint32)(int)(float)(*(float *)&raycast_hit_position_z * 100.0), text_13);
                    LOW8(listed_entity) = value_151;
                } else {
                    text_10 = "No free place: delete an object first";
                LABEL_536:
                    text_11 = translate_text(text_10);
                    LOW8(listed_entity) = show_refusal_message(text_11);
                }
                value_111 = value_170;
            }
            if ((value_111 & 4) == 0)
                return listed_entity;
            long_2ed450 = 0;
            spooner_byte_2cad7a = 0;
            is_catalog_selection_changed = 0;
        LABEL_657:
            play_ui_sound(4);
            LOW8(listed_entity) = 0;
            memset(&edited_entity_handle, 0, 0x148u);
            return listed_entity;
        }
        if (spooner_byte_2cad7a)
            goto LABEL_531;
        if (listed_entity_8 | listed_entity_9 && (value_170 & 0x2000000) != 0) {
            edit_start_position_z = *(uint32 *)&current_placement_position_xy_5[20];
            edit_start_position_xy = *(uint64 *)&current_placement_position_xy_5[12];
            edit_start_flags = *(int16 *)&current_placement_position_xy_5[24];
            spooner_int_2cadb0 = 1;
            text_12 = translate_text("Rotation and size copied");
            set_editor_message(text_12);
            play_ui_sound(3);
        }
        LOW8(listed_entity) = ((listed_entity_8 | listed_entity_9) == 0) | !_bittest64(&value_170, 0x20u);
        if (!(uint8)listed_entity) {
            if (listed_entity_8)
                listed_entity_9 = listed_entity_8;
            get_entity_bounds(listed_entity_9, buffer_5, &vector_56);
            HIGH32(amount_37) = 0;
            value_123 = 0;
            *(float *)&amount_37 = (float)((float)((float)(sqrtf((float)((float)(vector_56.m256_f32[0] - *(float *)buffer_5) *
                                                                         (float)(vector_56.m256_f32[0] - *(float *)buffer_5)) +
                                                                 (float)((float)(vector_56.m256_f32[1] - *((float *)buffer_5 + 1)) *
                                                                         (float)(vector_56.m256_f32[1] - *((float *)buffer_5 + 1)))) *
                                                           0.5) *
                                                   (float)*(int16 *)&current_placement_position_xy_5[24]) /
                                           100.0) +
                                   1.2;
            while (value_123 != 12) {
                amount_38 = -1.0;
                if (value_123 != 8)
                    amount_38 = *(float *)&amount_37 * *(float *)((char *)&spooner_aim_position + value_123);
                *(float *)((char *)&current_placement_position_xy_2 + value_123) =
                    *(float *)&current_placement_position_xy_5[value_123] - amount_38;
                value_123 += 4;
            }
            write_log_line("spm land beside it", buffer_5, value_122, &spooner_aim_position, amount_37, AS_DOUBLE(3212836864LL));
            LOW8(listed_entity) = move_focus_to_point((float *)&current_placement_position_xy_2);
            return listed_entity;
        }
        if (!(listed_entity_8 | listed_entity_9))
            goto LABEL_813;
        if ((value_170 & 0x1000010) != 0) {
            if (!listed_entity_8)
                listed_entity_8 = listed_entity_9;
            if (listed_entity_9) {
                entity_display_name = get_entity_display_name(listed_entity_7, buffer_10[0], -1);
                value_114 = 7;
                if (!_bittest((const int32 *)&value_170, 0x18u))
                    value_114 = (is_placement_alternate_mode != 0) | 6;
            } else {
                if (buffer_10[0] == 1)
                    entity_display_name = (void *)(spooner_catalog_items + 40 * current_edited_entity_index_2);
                else
                    entity_display_name = translate_text("Stash bag");
                value_114 = 7;
                if (!_bittest((const int32 *)&value_170, 0x18u))
                    value_114 = current_placement_position_xy_5[26];
            }
            value_138 = buffer_10[0];
            current_placement_position_xy_5[26] = value_114;
            if (is_object_kind(buffer_10[0])) {
                value_139 = 0;
                if (value_138 == 3)
                    value_139 = *((uint32 *)&tracked_spawn_slots + 6 * current_edited_entity_index_8 + 4);
                LOW32(listed_entity) =
                    spawn_catalog_object(*(uint64 *)(AT(uint64, listed_entity_8, 32) + 96LL), current_placement_position_xy_5,
                                         entity_display_name, value_139, 3 * (BYTE3(value_170) & 1) + 2);
                if ((uint32)listed_entity) {
                LABEL_757:
                    text_24 = translate_text("Copying...");
                    LOW8(listed_entity) = set_editor_message(text_24);
                }
                goto LABEL_813;
            }
            if (listed_entity_9) {
                LOW32(listed_entity) = claim_entity_for_script(listed_entity_7, &job_entity_2);
                if (!(uint32)listed_entity)
                    goto LABEL_813;
                value_138 = buffer_10[0];
            }
            if (spooner_camera_switch_state) {
            LABEL_762:
                text_25 = "Still loading";
            LABEL_763:
                text_26 = translate_text(text_25);
                LOW8(listed_entity) = show_refusal_message(text_26);
                goto LABEL_813;
            }
            if (value_138 == 2) {
                value_140 = *(uint64 *)(AT(uint64, listed_entity_8, 32) + 96LL);
                catalog_index = find_catalog_index_of_ped(listed_entity_8);
                if (int_2ed400)
                    goto LABEL_762;
                value_141 = catalog_index - 1;
                if (value_141 > 0x9BB) {
                    value_142 = -1;
                    value_143 = value_140;
                } else {
                    value_142 = value_141;
                    value_143 = *(uint64 *)(local_player_slot_table + 12LL * value_141);
                }
                request_ped_spawn_model(value_143, value_142);
                if (!(uint32)ped_preview_load_state) {
                    text_25 = "This model is not allowed";
                    goto LABEL_763;
                }
                int_2ed400 = 2;
                long_2ed498 = v_addps((Vec128) * (uint64 *)current_placement_position_xy_5, (Vec128)spooner_block_2414d0).m128_u64[0];
                int_2ed4a0 = *(uint32 *)&current_placement_position_xy_5[8];
            } else {
                if (ped_model_picker_choice >= 0 || forced_weapon_hash || is_vehicle_spawn_pending() || *(uint32 *)spawn_queue_state) {
                    text_25 = "A spawn is on its way: try again in a moment";
                    goto LABEL_763;
                }
                if (!(uint32)is_entity_vehicle(listed_entity_8) || is_garage_spawn_pending ||
                    !(uint32)save_current_car_to_garage(tracked_entity_slot_18, &loc_A, *(double *)&current_edited_entity_handle_2) ||
                    !(uint32)request_garage_car_spawn(10)) {
                    text_25 = "This vehicle cannot be copied";
                    goto LABEL_763;
                }
                is_spawn_request_pending = 1;
                is_spawn_request_busy = 1;
                follow_anchor_position_xy = *(uint64 *)current_placement_position_xy_5;
                *(float *)&follow_anchor_position_z = *(float *)&current_placement_position_xy_5[8] + 3.0;
                *(float *)&follow_anchor_heading = *(float *)&current_placement_position_xy_5[20] * 0.017453292;
            }
            spooner_camera_switch_state = value_138;
            *(uint64 *)&current_edited_entity_handle_2 = *(uint64 *)current_placement_position_xy_5;
            spooner_int_2ed90c = menu_frame_counter;
            spooner_saved_view_value = scale_target_ring_position;
            spooner_marker_position = *(uint128 *)current_placement_position_xy_5;
            *(int128 *)((char *)&spooner_marker_position + 12) = *(uint128 *)&current_placement_position_xy_5[12];
            spooner_pending_entity = current_vehicle_handle;
            goto LABEL_757;
        }
        if (listed_entity_9) {
            LOW8(listed_entity) = value_170 & 0x80;
            if ((value_170 & 0x80) != 0) {
                LOW32(listed_entity) = remove_world_entity(listed_entity_7, &job_entity_2, (uint32)buffer_10[0], -1);
                goto LABEL_737;
            }
        }
        if (!listed_entity_8)
            goto LABEL_813;
        LOW8(listed_entity) = value_170;
        if ((value_170 & 0x30000000) != 0) {
            if ((value_170 & 0x10000000) != 0) {
                value_137 = current_placement_position_xy_5[26] ^ 2;
            } else if ((current_placement_position_xy_5[26] & 4) != 0) {
                value_137 = current_placement_position_xy_5[26] & 0xEB;
                if ((current_placement_position_xy_5[26] & 0x10) == 0)
                    value_137 = current_placement_position_xy_5[26] | 0x10;
            } else {
                value_137 = current_placement_position_xy_5[26] & 0xEB | 4;
            }
            current_placement_position_xy_5[26] = value_137;
            apply_edit_with_undo(buffer_10[0], current_edited_entity_index_2, (int128 *)current_placement_position_xy_5);
            LOW8(listed_entity) = play_ui_sound(5);
            goto LABEL_813;
        }
        if ((value_170 & 0x4000000) != 0) {
            if (spooner_int_2cadb0)
                goto LABEL_813;
            text_25 = "Copy a rotation and size first";
            goto LABEL_763;
        }
        if ((value_170 & 0x200000000LL) != 0) {
            text_28 = "It is in the Spooner now";
        } else {
            if ((value_170 & 0x400000000LL) != 0) {
                LOW32(listed_entity) = reset_placed_entity((uint32)buffer_10[0], (uint32)current_edited_entity_index_2);
                if (!(uint32)listed_entity)
                    goto LABEL_813;
                text_22 = "The game has it again";
                goto LABEL_739;
            }
            if ((int)value_170 >= 0) {
                if (LOW32(vector_53.m256_f32[6])) {
                    model_hash = get_model_hash_by_handle(tracked_entity_slot_18);
                    step_catalog_selection_4 = step_catalog_selection(model_hash, LOW_INT32(vector_53.m256_f32[6]), 0, buffer_5);
                    if (step_catalog_selection_4) {
                        LOW32(listed_entity) =
                            spawn_catalog_object(step_catalog_selection_4, current_placement_position_xy_5, buffer_5, 0, 6);
                        if (!(uint32)listed_entity)
                            goto LABEL_813;
                        tracked_entity_slot_15 = tracked_entity_slot_18;
                        current_spawn_parent_table = spawn_parent_table;
                        value_144 = 216LL * (uint32)listed_entity;
                        *(uint64 *)(spawn_parent_table + value_144 - 16) = *(uint64 *)tracked_entity_slot_18;
                        *(uint64 *)(current_spawn_parent_table + value_144 - 8) = *((uint64 *)tracked_entity_slot_15 + 1);
                        if (LOW8(buffer_5[0])) {
                            text_27 = "Copying...";
                            goto LABEL_852;
                        }
                        text_30 = 0;
                    } else {
                        text_27 = "Still loading";
                    LABEL_852:
                        text_30 = translate_text(text_27);
                    }
                    set_editor_message(text_30);
                    LOW8(listed_entity) = play_ui_sound(2);
                    goto LABEL_813;
                }
                if ((value_170 & 0x40) != 0) {
                    value_149 = buffer_10[0];
                    value_150 = current_placement_position_xy_5[26];
                    current_placement_position_xy_5[26] ^= 1u;
                    apply_edit_with_undo(buffer_10[0], current_edited_entity_index_2, (int128 *)current_placement_position_xy_5);
                    play_ui_sound(5);
                    text_31 = "unfreeze";
                    if ((value_150 & 1) == 0)
                        text_31 = "freeze";
                    LOW8(listed_entity) = write_log_line("spm %s %d/%d", text_31, value_149, (uint32)current_edited_entity_index_2,
                                                         *(double *)&current_edited_entity_handle_2);
                    goto LABEL_813;
                }
                if ((value_170 & 0x80u) == 0LL) {
                    if ((value_170 & 8) == 0) {
                        if ((value_170 & 0x20) != 0)
                            spooner_requested_button_bits = buffer_10[0] | ((uint32)current_edited_entity_index_2 << 8) | 0x10000;
                        goto LABEL_813;
                    }
                    LOW32(listed_entity) = start_moving_entity(buffer_10[0], current_edited_entity_index_2, listed_entity_19, buffer_9, 0,
                                                               0, *(double *)&current_edited_entity_handle_2);
                    if (!(uint32)listed_entity) {
                    LABEL_813:
                        value_147 = value_170;
                        listed_entity_16 = listed_entity_18;
                        if ((value_170 & 1) != 0) {
                            if ((int)current_menu_page < 0 && (uint32)current_menu_page != -2)
                                LOW32(current_menu_page) = 0;
                            spooner_byte_2cad7a = 1;
                            reset_placement_defaults();
                            play_ui_sound(3);
                            LOW8(listed_entity) = write_log_line("spm choose: list %d item %d, spawn.bin %d", spooner_catalog_item_index,
                                                                 spooner_catalog_page_offset, current_menu_page);
                        }
                        if ((uint32)wide_9)
                            LOW8(listed_entity) = move_camera_to_next_spawned(wide_9, &value_166);
                        if (value_164 == 19 && listed_entity_16) {
                            spooner_selected_record_index = (int)(get_entity_record_index(value_165, tracked_entity_slot_17) + 79) % 80;
                            LOW8(listed_entity) = move_camera_to_next_spawned(1, &value_166);
                        }
                        if ((value_147 & 0x40000) != 0) {
                            write_log_line("spm land", *(double *)&current_edited_entity_handle_2);
                            LOW8(listed_entity) = teleport_to_free_camera();
                        }
                        if ((value_147 & 0x20000) != 0) {
                            is_spooner_mode_on = 0;
                            ++game_native_call_count;
                            LOW8(listed_entity) = play_ui_sound(4);
                        }
                        return listed_entity;
                    }
                LABEL_829:
                    LOW8(listed_entity) = play_ui_sound(3);
                    goto LABEL_813;
                }
                LOW32(listed_entity) = delete_placed_entity((uint32)buffer_10[0], (uint32)current_edited_entity_index_2);
            LABEL_737:
                if (!(uint32)listed_entity)
                    goto LABEL_813;
                text_22 = "Deleted";
            LABEL_739:
                text_23 = translate_text(text_22);
                set_editor_message(text_23);
                LOW8(listed_entity) = play_ui_sound(4);
                goto LABEL_813;
            }
            value_148 = buffer_10[0];
            tracked_entity_slot_16 = (int64 *)get_tracked_entity_slot(buffer_10[0], current_edited_entity_index_2);
            spawned_entity_state_3 = get_spawned_entity_state(value_148, current_edited_entity_index_2, tracked_entity_slot_16, 0);
            build_undo_entry(buffer_5, 9, value_148, current_edited_entity_index_2);
            if (spawned_entity_state_3 && AT(uint8, spawned_entity_state_3, 62) >= 2u) {
                buffer_5[1] = AT(uint128, spawned_entity_state_3, 16);
                current_edited_entity_handle_2 = AT(uint128, spawned_entity_state_3, 32);
                *(uint128 *)((char *)&buffer_5[6] + 4) = current_edited_entity_handle_2;
                *(uint64 *)((char *)&buffer_5[7] + 4) = AT(uint64, spawned_entity_state_3, 48);
                push_undo_entry(buffer_5);
            }
            hide_spooner_slot_object(value_148, current_edited_entity_index_2, 0);
            text_28 = "Detached";
        }
        text_29 = translate_text(text_28);
        set_editor_message(text_29);
        goto LABEL_829;
    }
    value_112 = value_170;
    value_113 = value_171;
    if (value_171 && (value_170 & 0x200) != 0 && is_object_kind(buffer_10[0])) {
        compose_placement_state(current_placement_position_xy_5, placement_option_bits);
        value_112 = value_170;
        if ((uint32)spawn_catalog_object(spooner_long_2e3958, current_placement_position_xy_5, &spooner_data_2e39b9,
                                         (uint32)spooner_int_2e3998, 1))
            write_log_line("spm copy put at %d %d %d", (int)*(float *)current_placement_position_xy_5,
                           (int)*(float *)&current_placement_position_xy_5[4], (int)*(float *)&current_placement_position_xy_5[8]);
    }
    LOW8(listed_entity) = value_113 && (value_112 & 0x2000000) != 0;
    entity_14 = (int64)entity_17;
    if ((uint8)listed_entity == 1) {
        edit_start_position_z = placement_third_value;
        edit_start_position_xy = placement_scale_values;
        edit_start_flags = placement_alpha_and_step;
        spooner_int_2cadb0 = 1;
        text_8 = translate_text("Rotation and size copied");
        set_editor_message(text_8);
        LOW8(listed_entity) = play_ui_sound(3);
    }
    if (!value_171) {
    LABEL_565:
        value_117 = value_171;
        if ((value_112 & 0x4000) != 0) {
            *(uint64 *)vector_56.m256_f32 = placement_position_xy;
            current_placement_position_xy_2 = placement_position_xy;
            vector_56.m256_f32[2] = (float)(*(float *)&placement_position_z + *(float *)&held_object_height_offset) + 1.0;
            amount_44 = vector_56.m256_f32[2] + -200.0;
            if ((uint32)raycast_between_points((int64 *)&vector_56, (int64 *)&current_placement_position_xy_2, 0x13u, &edited_entity_handle,
                                               buffer_5, 0)) {
                LOW8(listed_entity) = value_168 == 0;
                *(float *)&placement_position_z = *((float *)buffer_5 + 2) - *(float *)&held_object_height_offset;
                placement_surface_normal_value = 0;
                has_placement_surface_hit = 1;
                spooner_long_2e38f8 = *(uint64 *)&buffer_5[0];
                placement_base_height = DWORD2(buffer_5[0]);
                if (value_168 != 0 && !value_117)
                    return listed_entity;
                goto LABEL_600;
            }
            text_15 = translate_text("No ground below");
            LOW8(listed_entity) = show_refusal_message(text_15);
        }
        if (value_117) {
            if ((value_112 & 0x100) == 0)
                return listed_entity;
        } else if (value_168) {
            return listed_entity;
        }
    LABEL_600:
        spooner_selected_record_index = get_entity_record_index(buffer_10[0], current_edited_entity_index_8);
        set_highlighted_entity(&edited_entity_handle, 0);
        is_spooner_property_changed = 0;
        LOW8(listed_entity) = finish_placing_entity();
        return listed_entity;
    }
    LOW8(listed_entity) = LOW8(vector_53.m256_f32[7]) | LOW8(vector_53.m256_f32[6]);
    if (*(uint64 *)&vector_53.m256_f32[6]) {
        step_catalog_selection_2 =
            step_catalog_selection(spooner_long_2e3958, LOW_INT32(vector_53.m256_f32[6]), LOW_INT32(vector_53.m256_f32[7]), buffer_5);
        compose_placement_state(current_placement_position_xy_5, placement_option_bits);
        *(uint64 *)&current_edited_entity_handle_2 = edited_entity_handle;
        previous_selected_entity = edited_entity_handle;
        if (step_catalog_selection_2) {
            LOW32(listed_entity) = spawn_catalog_object(step_catalog_selection_2, current_placement_position_xy_5, buffer_5, 0, 2);
            value_112 = value_170;
            if ((uint32)listed_entity) {
                text_9 = "Copying...";
                goto LABEL_562;
            }
        } else {
            value_112 = value_170;
            text_9 = "Still loading";
        LABEL_562:
            text_14 = translate_text(text_9);
            set_editor_message(text_14);
            LOW8(listed_entity) = play_ui_sound(2);
        }
    }
    if ((value_112 & 0x40000000) == 0) {
        if ((value_112 & 0x400) != 0) {
            if (is_edit_of_spawned_copy)
                delete_tracked_slot_entity(buffer_10[0], current_edited_entity_index_2);
            else
                apply_entity_state(buffer_10[0], current_edited_entity_index_2, &edited_entity_original_state);
            current_is_edit_of_spawned_copy = is_edit_of_spawned_copy;
            if (is_edit_of_spawned_copy && spooner_byte_2e39b8) {
                undo_or_redo_edit(0);
                current_is_edit_of_spawned_copy = is_edit_of_spawned_copy;
            }
            text_19 = ": the copy is deleted";
            if (!current_is_edit_of_spawned_copy)
                text_19 = (const char *)&data_265828;
            write_log_line("spm cancel%s", text_19, *(double *)&current_edited_entity_handle_2);
            goto LABEL_657;
        }
        goto LABEL_565;
    }
    amount_33 = *(float *)&grab_offset_x;
    amount_34 = *(float *)&grab_offset_y;
    amount_35 = *(float *)&grab_offset_z;
    for (i5 = 0; i5 != 3; ++i5)
        *((float *)&text_34 + i5) =
            (float)(90.0 *
                    (float)((float)((float)(amount_33 * *(float *)&buffer_9[i5]) + (float)(amount_34 * *(float *)&buffer_9[i5 + 3])) -
                            (float)(amount_35 * *((float *)&value_156 + i5)))) +
            *((float *)&text_35 + i5);
    distance_between_points_2 = get_distance_between_points((float *)&text_34, (float *)&text_35);
    LOW32(value_162) = 0;
    vector_63.m128_f32[0] = distance_between_points_2;
    value_161 = 0;
    raycast_between_points_4 =
        raycast_between_points(&text_35, &text_34, 0x1Fu, &edited_entity_handle, &current_placement_position_xy_3, &value_161);
    distance_between_points_3 = vector_63.m128_f32[0];
    for (i6 = 0; i6 != 3; ++i6)
        buffer_7[i6] = (float)(*((float *)&text_34 + i6) - *((float *)&text_35 + i6)) / distance_between_points_3;
    aimed_entity = value_161;
    if (!value_161) {
        if (raycast_between_points_4)
            distance_between_points_3 = get_distance_between_points((float *)&current_placement_position_xy_3, (float *)&text_35);
        aimed_entity = find_aimed_entity((float *)&text_35, buffer_7, 0, entity_14, distance_between_points_3);
        value_161 = aimed_entity;
        if (!aimed_entity) {
            text_18 = "Aim at the thing it should hang on";
            goto LABEL_668;
        }
    }
    value_118 = 0;
    value_119 = -1;
    while (value_118 <= 0x4F && value_119 < 0) {
        listed_entity_3 = get_listed_entity(value_118, (int *)&value_162, buffer_8) == aimed_entity;
        value_119 = -1;
        if (listed_entity_3)
            value_119 = value_118;
        ++value_118;
    }
    if (value_119 >= 0)
        goto LABEL_586;
    wide_11 = 0u;
    game_C962F0(aimed_entity, &wide_11, 0);
    LOW32(listed_entity) = take_aimed_entity(aimed_entity, &wide_11, 0.0);
    if ((uint32)listed_entity == -2) {
        text_17 = translate_text("Copying... press again");
        LOW8(listed_entity) = set_editor_message(text_17);
        return listed_entity;
    }
    if ((int)listed_entity >= 0) {
        listed_entity = get_listed_entity((uint32)listed_entity, (int *)&value_162, buffer_8);
        value_161 = listed_entity;
        if (listed_entity) {
            aimed_entity = listed_entity;
        LABEL_586:
            value_120 = value_162;
            tracked_entity_slot_10 = buffer_8[0];
            tracked_entity_slot_11 = (int64 *)get_tracked_entity_slot(value_162, buffer_8[0]);
            vector_62.m128_i32[0] = value_120;
            current_raycast_hit_position_z_2.m128_i32[0] = tracked_entity_slot_10;
            vector_63.m128_u64[0] = (uint64)tracked_entity_slot_11;
            spawned_entity_state_2 = get_spawned_entity_state(value_120, tracked_entity_slot_10, tracked_entity_slot_11, 0);
            while (spawned_entity_state_2 && AT(uint8, spawned_entity_state_2, 62)) {
                LOW32(wide_11) = 0;
                spawned_entity_slot_3 = (int64 *)(spawned_entity_state_2 + 16);
                tracked_entity_slot_12 = find_tracked_entity_slot(spawned_entity_slot_3, (uint32 *)&wide_11);
                if (is_same_handle(spawned_entity_slot_3, &edited_entity_handle)) {
                    text_18 = "That one hangs on this one";
                    goto LABEL_668;
                }
                if (tracked_entity_slot_12 < 0)
                    spawned_entity_state_2 = 0;
                else
                    spawned_entity_state_2 = get_spawned_entity_state(wide_11, tracked_entity_slot_12, spawned_entity_slot_3, 0);
            }
            copy_memory(buffer_5, &current_undo_entry, sizeof(buffer_5));
            BYTE12(buffer_5[7]) = 8;
            buffer_5[1] = *(uint128 *)vector_63.m128_u64[0];
            if (is_edit_of_spawned_copy) {
                BYTE12(buffer_5[7]) = 1;
                compose_placement_state((int64)&buffer_5[4] + 4, 7);
                *(uint128 *)((char *)&buffer_5[3] + 4) = buffer_5[5];
                *(uint128 *)((char *)&buffer_5[2] + 8) = *(uint128 *)((char *)&buffer_5[4] + 4);
                push_undo_entry(buffer_5);
                BYTE12(buffer_5[7]) = 8;
                LOW8(buffer_5[8]) = 1;
            }
            copy_scaled_entity_matrix(entity_17, &vector_56);
            copy_scaled_entity_matrix(aimed_entity, &current_placement_position_xy_2);
            decompose_matrix_to_transform(&vector_56, &current_placement_position_xy_2, &value_163, buffer_6);
            for (i7 = 0; i7 != 3; ++i7) {
                amount_36 =
                    buffer_6[i7] +
                    v_blendvps((Vec128)0x3F000000u, (Vec128)0xBF000000, v_cmpltss((Vec128)LOW32(buffer_6[i7]), (Vec128)0LL)).m128_f32[0];
                *((uint32 *)&buffer_5[6] + i7 + 1) = (int)(float)((float)(*((float *)&value_163 + i7) * 100.0) +
                                                                  v_blendvps((Vec128)0x3F000000u, (Vec128)0xBF000000,
                                                                             v_cmpltss((Vec128) * ((uint32 *)&value_163 + i7), (Vec128)0LL))
                                                                      .m128_f32[0]);
                *((uint32 *)&buffer_5[7] + i7) = (int)amount_36;
            }
            current_edited_entity_index_3 = edited_entity_index;
            current_edited_entity_list_3 = edited_entity_list;
            memset(&edited_entity_handle, 0, 0x148u);
            if ((uint32)restore_removed_spooner_object(current_edited_entity_list_3, current_edited_entity_index_3, &buffer_5[1],
                                                       (int64)&buffer_5[6] + 4)) {
                push_undo_entry(buffer_5);
                write_log_line("spm attach %d/%d to %d/%d off %d %d %d", current_edited_entity_list_3, current_edited_entity_index_3,
                               vector_62.m128_i32[0], current_raycast_hit_position_z_2.m128_i32[0], DWORD1(buffer_5[6]),
                               DWORD2(buffer_5[6]), HIGH32(buffer_5[6]));
                text_16 = translate_text("Attached");
                set_editor_message(text_16);
                LOW8(listed_entity) = play_ui_sound(3);
                return listed_entity;
            }
            text_18 = "Nothing to attach it to";
        LABEL_668:
            text_20 = translate_text(text_18);
            LOW8(listed_entity) = show_refusal_message(text_20);
        }
    }
    return listed_entity;
}

// ============================================================================
//  Spawning Objects
// ============================================================================

// Returns, or creates, the extra state record of a listed entity slot.
int64 get_spawned_entity_state(int arg_1, int tracked_entity_slot, int64 *tracked_entity_slot_2, int arg_2) {
    int tracked_entity_slot_3;
    int64 value_1, current_spawn_placement_data, value_2, value_3, value_4, value_5, value_6, result;
    bool value_7;
    uint32 *pointer_1;

    tracked_entity_slot_3 = tracked_entity_slot;
    if (arg_1 != 1) {
        if (arg_1 == 2)
            tracked_entity_slot_3 = tracked_entity_slot + 32;
        else
            tracked_entity_slot_3 = tracked_entity_slot + 8 * (arg_1 != 3) + 64;
    }
    if ((uint32)(arg_1 - 5) < 0xFFFFFFFC || tracked_entity_slot < 0 || tracked_entity_slot_3 >= 80)
        return 0;
    value_1 = *tracked_entity_slot_2;
    if (*(uint128 *)tracked_entity_slot_2 == 0)
        return 0;
    current_spawn_placement_data = spawn_placement_data;
    if (spawn_placement_data != 0 || arg_2 == 0) {
        if (!spawn_placement_data)
            return 0;
    } else {
        value_2 = game_9D0100(6400, 16);
        spawn_placement_data = value_2;
        if (!value_2)
            return 0;
        current_spawn_placement_data = value_2;
        value_3 = 1600;
        pointer_1 = (uint32 *)value_2;
        while (value_3) {
            *pointer_1++ = 0;
            --value_3;
        }
        value_1 = *tracked_entity_slot_2;
    }
    value_4 = current_spawn_placement_data + 80LL * tracked_entity_slot_3;
    if (*(uint64 *)value_4 != value_1) {
        if (arg_2) {
        LABEL_21:
            AT(uint128, value_4, 48) = 0u;
            AT(uint128, value_4, 64) = 0u;
            AT(uint128, value_4, 32) = 0u;
            AT(uint128, value_4, 48) = 0u;
            *(uint128 *)value_4 = 0u;
            AT(uint128, value_4, 16) = 0u;
            *(uint64 *)value_4 = *tracked_entity_slot_2;
            AT(uint64, value_4, 8) = tracked_entity_slot_2[1];
            value_7 = arg_1 == 1 && is_placement_alternate_mode != 0;
            AT(uint8, value_4, 58) = value_7;
            result = value_4;
            AT(uint16, value_4, 59) = 257;
            AT(uint16, value_4, 56) = 100;
            return result;
        }
        return 0;
    }
    value_5 = AT(uint64, value_4, 8);
    value_6 = tracked_entity_slot_2[1];
    result = 0;
    if (value_5 == value_6)
        result = value_4;
    if (arg_2 && value_5 != value_6)
        goto LABEL_21;
    return result;
}

// Queues an object spawn and records a second handle with it.
int64 queue_spawn_with_parent(int64 arg_1, uint64 *pointer_1, int64 text, int64 arg_2, int64 text_2) {
    int64 result, current_spawn_parent_table, value_1;

    result = queue_object_spawn(arg_1, text, 0, arg_2, (char *)text_2);
    if ((uint32)result) {
        current_spawn_parent_table = spawn_parent_table;
        value_1 = 216LL * (uint32)result;
        *(uint64 *)(spawn_parent_table + value_1 - 64) = *pointer_1;
        *(uint64 *)(current_spawn_parent_table + value_1 - 56) = pointer_1[1];
    }
    return result;
}

// Adds a model to the spawn queue, logging when it is full.
int64 queue_object_spawn(int64 arg_1, int64 text, int64 text_2, int arg_2, char *text_3) {
    uint32 value_1;
    int64 i;
    uint128 *pointer_1;
    char *text_4;

    value_1 = 0;
    if (!(uint32)is_model_allowed(arg_1)) {
        pointer_1 = (uint128 *)(spawn_parent_table + 104);
        for (i = -4;; ++i) {
            if (!i) {
                value_1 = 0;
                write_log_line("spo queue full: %d %d %d %d", *(uint32 *)spawn_parent_table, AT(uint32, spawn_parent_table, 216),
                               AT(uint32, spawn_parent_table, 432), AT(uint32, spawn_parent_table, 648));
                return value_1;
            }
            if (!*((uint32 *)pointer_1 - 26))
                break;
            pointer_1 = (uint128 *)((char *)pointer_1 + 216);
        }
        pointer_1[5] = 0u;
        pointer_1[6] = 0u;
        *(pointer_1 - 6) = 0u;
        *(pointer_1 - 5) = 0u;
        pointer_1[4] = 0u;
        pointer_1[5] = 0u;
        pointer_1[2] = 0u;
        pointer_1[3] = 0u;
        *pointer_1 = 0u;
        pointer_1[1] = 0u;
        *(pointer_1 - 2) = 0u;
        *(pointer_1 - 1) = 0u;
        *(pointer_1 - 4) = 0u;
        *(pointer_1 - 3) = 0u;
        *((uint32 *)pointer_1 - 26) = 1;
        *((uint32 *)pointer_1 - 25) = arg_2;
        *((uint64 *)pointer_1 - 10) = arg_1;
        *((uint64 *)pointer_1 - 9) = *(uint64 *)text;
        *((uint32 *)pointer_1 - 16) = AT(uint32, text, 8);
        if (text_2) {
            *((uint32 *)pointer_1 - 13) = AT(uint32, text_2, 8);
            *(uint64 *)((char *)pointer_1 - 60) = *(uint64 *)text_2;
        }
        text_4 = "?";
        if (text_3)
            text_4 = text_3;
        copy_object_short_name(pointer_1, text_4);
        return (uint32)(i + 5);
    }
    return value_1;
}

// Replaces or clears a handle in the 64 attached records.
int64 replace_handle_in_records(int64 tracked_entity_slot, uint64 *pointer_1) {
    int64 result, value_1, i;
    uint64 *pointer_2;

    value_1 = picked_up_entity_records + 5808;
    for (i = 0; i != 4608; i += 72) {
        pointer_2 = (uint64 *)(value_1 + i);
        result = is_same_handle(value_1 + i, (uint64 *)tracked_entity_slot);
        if ((uint32)result) {
            if (pointer_1) {
                *pointer_2 = *pointer_1;
                result = pointer_1[1];
            } else {
                *pointer_2 = 0;
                result = 0;
            }
            *(uint64 *)(value_1 + i + 8) = result;
        }
    }
    return result;
}

// Adds a handle to a free place in the list of spawned entities.
int64 add_to_spawned_list(uint64 *pointer_1) {
    int64 result, value_1, entity, current_spawned_entity_list;
    uint64 i;

    result = is_in_spawned_list(pointer_1);
    if (!(uint32)result) {
        value_1 = 0;
        for (i = 0;; ++i) {
            result = *pointer_1 | pointer_1[1];
            if (*(uint128 *)pointer_1 == 0 || i > 0xF)
                break;
            entity = get_entity_from_handle((uint64 *)(value_1 + spawned_entity_list));
            value_1 += 16;
            if (!entity) {
                current_spawned_entity_list = spawned_entity_list;
                *(uint64 *)(spawned_entity_list + value_1 - 16) = *pointer_1;
                result = pointer_1[1];
                *(uint64 *)(current_spawned_entity_list + value_1 - 8) = result;
                return result;
            }
        }
    }
    return result;
}

// Clears a handle from the list of spawned entities.
uint64 *remove_from_spawned_list(uint64 *pointer_1) {
    uint64 value_1;
    uint64 *result;

    value_1 = 0;
    result = (uint64 *)(spawned_entity_list + 8);
    while (*(uint128 *)pointer_1 != 0 && value_1 < 0x10) {
        if (*(result - 1) == *pointer_1 && *result == pointer_1[1])
            *(uint128 *)(result - 1) = 0u;
        ++value_1;
        result += 2;
    }
    return result;
}

// Checks whether a handle is in the list of spawned entities.
int64 is_in_spawned_list(int64 arg_1) {
    int64 result, i;

    if (*(uint128 *)arg_1 == 0)
        return 0;
    result = 0;
    for (i = 0; i != 256; i += 16) {
        if (AT(uint64, spawned_entity_list, i) == *(uint64 *)arg_1 && *(uint64 *)(spawned_entity_list + i + 8) == AT(uint64, arg_1, 8))
            return 1;
    }
    return result;
}

extern Vec256 ymmword_2ED3A0;

// Carries each queued object spawn through loading, creation and errors.
void process_object_spawns() {
    int64 value_1, value_2, value_3, current_spawn_parent_table, value_4, entity_2, entity_3, ground, i, entity_4, value_9, value_11,
        value_12, value_15;
    int64 value_16, value_17, value_18, ground_2, value_19, game_global_pointer, game_global_pointer_2, value_21, value_22, value_23,
        value_24, value_26, value_29, ground_3;
    int64 value_31, value_32, spawned_entity_state, value_42, value_43, value_44, value_46, current_spooner_catalog_items, value_47,
        value_48, value_49, value_50, value_51, value_53;
    int64 value_54, value_56;
    Vec128 vector_1;
    int value_5, value_8, probe, is_valid, is_valid_2, value_30, value_33, value_34, has_model_loaded_2, value_35, value_36, value_37,
        value_38, tracked_entity_slot_2;
    int value_40, value_45, store_placed_entity_2, value_52, value_55;
    char value_6;
    bool value_7, value_14;
    uint64 value_10, value_20, value_27, value_28, value_39;
    uint32 value_13, value_25, value_41;
    Vec128 vector_2, vector_3;
    int128 wide_1, model_hash;
    Vec256 vector_4;
    uint32 *pointer_1;
    float *pointer_2;
    const char *text;
    uint8 *text_2;
    uint8 *text_3;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char *text_4;
    uint8 *text_5;
    int64 *tracked_entity_slot;
    int128 *tracked_entity_slot_3;
    uint8 *text_6;
    uint64 *current_tracked_spawn_slots;
    uint32 *game_global_pointer_3;
    float buffer_1[2];
    const char *text_7;
    float buffer_2[3];

    value_2 = 56;
    vector_1 = AS(Vec128, 0u);
    value_3 = 0;
    value_55 = 0;
    while (value_3 != 4) {
        current_spawn_parent_table = spawn_parent_table;
        value_4 = spawn_parent_table + 216 * value_3;
        value_5 = *(uint32 *)value_4;
        value_56 = value_4;
        if (value_5 != 3) {
            if (value_5 == 2) {
                value_6 = AT(uint8, value_4, 96);
                value_53 = value_3;
                if (value_6) {
                    entity_2 = get_entity_by_script_index(AT(uint32, value_4, 88));
                    value_4 = value_56;
                    vector_1 = AS(Vec128, 0u);
                    entity_3 = entity_2;
                } else {
                    entity_3 = 0;
                }
                LOW8(value_1) = 1;
                if (AT(float, value_4, 44) == 0.0 && AT(float, value_4, 48) == 0.0)
                    LOW32(value_1) = v_cmpneqss(vector_1, (Vec128)AT(uint32, value_4, 52)).m128_u8[0] & 1;
                if (value_6 != 0 && entity_3 == 0) {
                    write_log_line("spo built %x but no entity", AT(uint32, value_4, 88));
                    value_4 = value_56;
                    vector_1 = AS(Vec128, 0u);
                    AT(uint8, value_56, 96) = 0;
                }
                if (!AT(uint32, value_4, 144) || (value_7 = 1, !AT(uint64, spawn_queue_state, 1288))) {
                    value_7 = 1;
                    if (AT(uint128, value_4, 152) == 0 && !AT(uint32, value_4, 168))
                        value_7 = AT(uint32, value_4, 4) == -1;
                }
                if (entity_3)
                    goto LABEL_27;
                if (!value_7 || !AT(uint64, value_4, 80)) {
                    ground =
                        find_ground_for_placement(AT(uint64, value_4, 24), (float *)(value_4 + 32), (uint64 *)(value_4 + 56), 0, 0, 3.0);
                    value_4 = value_56;
                    vector_1 = AS(Vec128, 0u);
                    entity_3 = ground;
                LABEL_27:
                    if (!value_7 || entity_3 == 0)
                        goto LABEL_41;
                    LOW32(value_54) = value_1;
                    value_1 = value_2;
                    value_8 = entity_3 == get_entity_from_handle(&spooner_held_entity);
                    for (i = 0; i != 512; i += 16) {
                        entity_4 = get_entity_from_handle((uint64 *)(i + spawned_entity_handles));
                        value_8 |= entity_4 == entity_3;
                    }
                    value_2 = value_1;
                    value_9 = value_1 + current_spawn_parent_table;
                    value_4 = value_56;
                    LOW32(value_1) = value_54;
                    value_10 = 0;
                    vector_1 = AS(Vec128, 0u);
                    while (value_8 && entity_3 && value_10 < 4) {
                        value_11 = *(uint64 *)(value_9 + 8 * value_10);
                        if (!value_11 || value_11 == entity_3) {
                            *(uint64 *)(value_9 + 8 * value_10) = entity_3;
                            entity_3 = 0;
                        }
                        ++value_10;
                    }
                    if (value_8) {
                        AT(uint8, value_4, 96) = 0;
                    } else {
                    LABEL_41:
                        if (entity_3) {
                            get_entity_coords_2d(entity_3, buffer_1);
                            write_log_line("spo got %x type %d f%u at %d %d (asked %d %d)", entity_3, AT(uint8, entity_3, 48),
                                           AT(uint32, value_56, 16), (int)buffer_1[0], (int)buffer_1[1], (int)AT(float, value_56, 32),
                                           (int)AT(float, value_56, 36));
                            *(uint128 *)vector_4.m256_f32 = 0u;
                            get_entity_script_handle(entity_3, &vector_4);
                            clear_spawn_request(value_56);
                            if (AT(uint32, value_56, 4) == -1) {
                                if (int_2ed3c8 && AT(uint64, value_56, 24) == *(uint64 *)&ymmword_2ED3A0.m256_f32[4] &&
                                    !get_entity_from_handle(&spooner_held_entity) && (uint32)get_player_position(&model_hash, buffer_2)) {
                                    *(uint128 *)ymmword_2ED3A0.m256_f32 = *(uint128 *)vector_4.m256_f32;
                                    int_2ed3c8 = 0;
                                    call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)&vector_4, 5, 0, 1, 0);
                                    call_native_int(NATIVE_SET_ENTITY_ALPHA, (int128 *)&vector_4, 4, 150, 0, 0);
                                    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)&vector_4, 3, 1, 0, 0);
                                } else {
                                    delete_tracked_entity(&vector_4, 4u);
                                }
                                goto LABEL_134;
                            }
                            value_51 = value_2;
                            if ((uint8)value_1) {
                                call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, (int128 *)&vector_4, 4, (int64 *)(value_56 + 44), 0,
                                                          0);
                                pointer_1 = (uint32 *)value_56;
                                value_12 = 0xFFFFFFFFLL;
                            LABEL_120:
                                if (pointer_1[1]) {
                                    current_tracked_spawn_slots = &tracked_spawn_slots;
                                    value_42 = 0;
                                    LOW32(value_1) = menu_frame_counter & 7;
                                    while (value_42 != 8) {
                                        if (!get_entity_from_handle(current_tracked_spawn_slots))
                                            LOW32(value_1) = value_42;
                                        ++value_42;
                                        current_tracked_spawn_slots += 3;
                                    }
                                    value_43 = 24LL * (uint32)value_1;
                                    delete_tracked_entity((char *)&tracked_spawn_slots + value_43, 4u);
                                    value_54 = value_12;
                                    value_44 = value_56;
                                    *(uint128 *)((char *)&tracked_spawn_slots + value_43) = *(uint128 *)vector_4.m256_f32;
                                    value_45 = AT(uint32, value_44, 4);
                                    *(uint32 *)((char *)&tracked_spawn_slots + value_43 + 16) = value_45;
                                    write_log_line("sp bag %u out: $%d", value_1, value_45);
                                    set_entity_record_flags(AT(uint32, value_44, 4), (uint32)value_1, &vector_4, value_54);
                                    value_2 = value_51;
                                    if (AT(uint32, value_44, 168))
                                        change_object_property(value_44, (uint32)value_1, &vector_4, entity_3);
                                } else {
                                    if (pointer_1[42])
                                        has_free_object_slot();
                                    store_placed_entity_2 = store_placed_entity(spawned_entity_handles, &spooner_slot_cursor, &vector_4, 0);
                                    value_46 = value_56;
                                    LOW32(value_1) = store_placed_entity_2;
                                    current_spooner_catalog_items = spooner_catalog_items;
                                    value_47 = 40LL * (uint32)value_1;
                                    wide_1 = AT(uint128, value_56, 120);
                                    AT(uint128, spooner_catalog_items, value_47) = AT(uint128, value_56, 104);
                                    *(uint128 *)(current_spooner_catalog_items + value_47 + 16) = wide_1;
                                    *(uint64 *)(current_spooner_catalog_items + value_47 + 32) = AT(uint64, value_46, 136);
                                    set_entity_record_flags(AT(uint32, value_46, 4), (uint32)value_1, &vector_4, value_12);
                                    value_14 = AT(uint32, value_46, 168) == 0;
                                    value_48 = value_46;
                                    value_2 = value_51;
                                    if (!value_14) {
                                        change_object_property(value_48, (uint32)value_1, &vector_4, entity_3);
                                        value_48 = value_56;
                                    }
                                    value_49 = AT(uint32, value_48, 144);
                                    if ((uint32)(value_49 - 1) <= 0x47)
                                        *(uint128 *)(spawn_queue_state + 16 * value_49 + 24) = *(uint128 *)vector_4.m256_f32;
                                }
                            LABEL_134:
                                value_3 = value_53;
                                goto LABEL_135;
                            }
                            if (AT(uint32, value_56, 168)) {
                                value_12 = AT(uint8, value_56, 198);
                                apply_spawned_object_options(&vector_4, entity_3, value_56 + 172, value_56 + 184, AT(uint8, value_56, 198));
                                goto LABEL_118;
                            }
                            value_52 = 0;
                            tracked_entity_slot = (int64 *)(value_56 + 152);
                            pointer_1 = (uint32 *)value_56;
                            if (get_entity_from_handle((uint64 *)(value_56 + 152))) {
                                tracked_entity_slot_2 = find_tracked_entity_slot(tracked_entity_slot, (uint32 *)&value_52);
                                tracked_entity_slot_3 = (int128 *)tracked_entity_slot;
                                if (tracked_entity_slot_2 >= 0) {
                                    value_40 = value_52;
                                    spawned_entity_state =
                                        get_spawned_entity_state(value_52, tracked_entity_slot_2, tracked_entity_slot, 0);
                                    if (spawned_entity_state) {
                                        vector_2 = v_pmullw(v_pmovzxbw((Vec128)AT(uint32, spawned_entity_state, 58)),
                                                            (Vec128)spooner_block_240c80);
                                        vector_3 = (Vec128)(*(uint128 *)&vector_2 | *(uint128 *)&PUT_DOWN(v_pshufd(vector_2, 85)));
                                        value_12 = (uint16)(vector_3.m128i_i16[0] | v_psrld(vector_3, 16).m128i_u16[0]);
                                    LABEL_115:
                                        if (game_897140(AT(uint32, entity_3, 156)))
                                            call_native_int(NATIVE_SET_ENTITY_NO_COLLISION_ENTITY, (int128 *)&vector_4, 5,
                                                            AT(uint64, value_56, 152), AT(uint64, value_56, 160), 0);
                                        call_native_vector_result(NATIVE_GET_ENTITY_COORDS, tracked_entity_slot_3, 1, &model_hash);
                                        get_entity_rotation_degrees(tracked_entity_slot_3, buffer_2);
                                        apply_spawned_object_options(&vector_4, entity_3, &model_hash, buffer_2, value_12);
                                        write_log_line("spo dup on the original: %d %d %d rot %d %d %d flags %d",
                                                       (int)*(float *)&model_hash, (int)*((float *)&model_hash + 1),
                                                       (int)*((float *)&model_hash + 2), (int)buffer_2[0], (int)buffer_2[1],
                                                       (int)buffer_2[2], value_12);
                                    LABEL_118:
                                        play_ui_sound(3);
                                    LABEL_119:
                                        pointer_1 = (uint32 *)value_56;
                                        goto LABEL_120;
                                    }
                                    value_12 = 6;
                                    if (value_40 != 1)
                                        goto LABEL_115;
                                }
                                value_12 = 6 - ((uint32)(is_placement_alternate_mode == 0) - 1);
                                goto LABEL_115;
                            }
                            value_12 = 0xFFFFFFFFLL;
                            if (pointer_1[36])
                                goto LABEL_120;
                            if (game_897140(AT(uint32, entity_3, 156)))
                                call_native_int(NATIVE_PLACE_OBJECT_ON_GROUND_PROPERLY, (int128 *)&vector_4, 4, 0, 0, 0);
                            if (is_placement_alternate_mode && !AT(uint32, value_56, 4))
                                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)&vector_4, 3, 1, 0, 0);
                            play_ui_sound(3);
                            value_12 = 0xFFFFFFFFLL;
                            goto LABEL_119;
                        }
                    }
                }
                value_13 = AT(uint32, value_4, 16) + 1;
                AT(uint32, value_4, 16) = value_13;
                if (value_13 == 30 || !(value_13 % 0x96)) {
                    text = "waiting";
                    if (value_13 >= 0x259)
                        text = "never appeared";
                    game_global_pointer = read_game_global_pointer(GAME_DB000C0);
                    game_global_pointer_2 = read_game_global_pointer(GAME_E0EBCB0);
                    value_51 = value_2;
                    game_global_pointer_3 = (uint32 *)game_global_pointer_2;
                    text_7 = text;
                    if (game_global_pointer) {
                        value_21 = AT(uint32, game_global_pointer, 28);
                        value_22 = AT(uint64, game_global_pointer, 32);
                    } else {
                        value_21 = 0;
                        value_22 = 0;
                    }
                    vector_4.m256_f32[0] = 0.0;
                    value_54 = value_22;
                    is_valid = is_valid_pointer(value_22);
                    value_26 = value_56;
                    is_valid_2 = is_valid;
                    value_27 = 4096;
                    value_50 = value_21;
                    if ((uint32)value_21 < 0x1000)
                        value_27 = (uint32)value_21;
                    value_28 = 0;
                    pointer_3 = 0;
                    while (is_valid_2 && value_28 < value_27) {
                        pointer_4 = *(uint32 **)(value_54 + 8 * value_28);
                        if ((uint32)is_valid_pointer(pointer_4)) {
                            value_26 = value_56;
                            if (*pointer_4 == AT(uint32, value_56, 8))
                                pointer_3 = pointer_4;
                        } else {
                            value_26 = value_56;
                        }
                        ++value_28;
                    }
                    LOW32(model_hash) = 0;
                    value_29 = value_26;
                    ground_3 = find_ground_for_placement(AT(uint64, value_26, 24), (float *)(value_26 + 32), (uint64 *)(value_26 + 56),
                                                         (float *)&model_hash, &vector_4, 1000.0);
                    value_30 = AT(uint32, value_29, 8);
                    value_54 = ground_3;
                    if (pointer_3) {
                        write_log_line("spo %s id %x q %u rec %x fl %x ent %x", text_7, value_30, value_50, (uint32)pointer_3,
                                       pointer_3[316], pointer_3[317]);
                        value_1 = *((uint64 *)pointer_3 + 151);
                        value_31 = *((uint64 *)pointer_3 + 152);
                    } else {
                        write_log_line("spo %s id %x q %u rec %x fl %x ent %x", text_7, value_30, value_50, 0, 0, 0);
                        LOW32(value_1) = 0;
                        LOW32(value_31) = 0;
                    }
                    value_32 = value_56;
                    value_33 = AT(uint8, value_56, 96);
                    value_34 = AT(uint32, value_56, 88);
                    has_model_loaded_2 = call_native_one_argument(NATIVE_HAS_MODEL_LOADED, AT(uint64, value_56, 24));
                    value_35 = AT(uint32, value_32, 16);
                    value_36 = 0;
                    write_log_line("spo  sub %x %x res %u %x loaded %d f%u", value_1, value_31, value_33, value_34, has_model_loaded_2,
                                   value_35);
                    if (game_global_pointer_3) {
                        value_37 = game_global_pointer_3[4];
                        value_38 = game_global_pointer_3[2];
                        value_36 = game_global_pointer_3[3];
                    } else {
                        value_37 = 0;
                        value_38 = 0;
                    }
                    value_3 = value_53;
                    write_log_line("spo  pool %x used %u/%u stride %x t4 %x same %u near %d", (uint32)game_global_pointer_3, value_37,
                                   value_36, value_38, (*(uint64 *)GAME_EB99520), LOW32(vector_4.m256_f32[0]),
                                   value_54 == 0 ? -1 : (int)sqrtf(*(float *)&model_hash));
                    value_4 = value_56;
                    value_2 = value_51;
                    vector_1 = AS(Vec128, 0u);
                    value_13 = AT(uint32, value_56, 16);
                } else {
                    value_3 = value_53;
                }
                if (value_13 >= 0x259) {
                    text_4 = "The game never created it";
                    value_1 = value_4;
                    goto LABEL_92;
                }
                goto LABEL_136;
            }
            if (value_5 != 1)
                goto LABEL_136;
        }
        if (AT(uint32, value_4, 4) == -1 && AT(uint64, value_4, 24) != *(uint64 *)&ymmword_2ED3A0.m256_f32[4]) {
            value_23 = spawn_parent_table + 216 * value_3;
            goto LABEL_93;
        }
        if (value_5 != 3) {
            value_1 = spawn_parent_table + 216 * value_3;
            if ((uint32)find_item_table_index(AT(uint64, value_4, 24)) ||
                (uint32)call_native_one_argument(NATIVE_IS_MODEL_VALID, AT(uint64, value_1, 24))) {
                value_20 = AT(uint64, value_1, 24);
                memset(&vector_4, 0, sizeof(vector_4));
                model_hash = value_20;
                call_native_guarded(NATIVE_REQUEST_MODEL, &model_hash, 2u, &vector_4);
                AT(uint64, value_1, 12) = 1;
                *(uint32 *)value_1 = 3;
            LABEL_135:
                vector_1 = AS(Vec128, 0u);
                goto LABEL_136;
            }
            write_log_line("spo no model %x", AT(uint64, value_1, 24));
            text_4 = "Not a model of this game build";
        LABEL_92:
            text_5 = translate_text(text_4);
            show_refusal_message(text_5);
            value_23 = value_1;
        LABEL_93:
            clear_spawn_request(value_23);
            goto LABEL_135;
        }
        value_1 = spawn_parent_table + 216 * value_3;
        if (!(uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, AT(uint64, value_4, 24))) {
            value_24 = value_1;
            value_25 = AT(uint32, value_1, 16) + 1;
            AT(uint32, value_1, 16) = value_25;
            if (value_25 < 0xB5) {
                if (!((uint8)value_25 % 0x1Eu)) {
                    value_39 = AT(uint64, value_1, 24);
                    memset(&vector_4, 0, sizeof(vector_4));
                    model_hash = value_39;
                    call_native_guarded(NATIVE_REQUEST_MODEL, &model_hash, 2u, &vector_4);
                }
                goto LABEL_135;
            }
            write_log_line("spo model %x never loaded", AT(uint64, value_1, 24));
            LOW32(value_1) = value_3;
            text_2 = translate_text("That object can't be spawned here");
            set_game_text_translated(text_2);
            text_3 = translate_text("That object can't be spawned here");
            show_refusal_message(text_3);
            value_23 = value_24;
            goto LABEL_93;
        }
        value_14 = value_55 == 0;
        vector_1 = AS(Vec128, 0u);
        value_55 = 1;
        if (!value_14)
            goto LABEL_136;
        value_15 = value_56;
        value_53 = value_3;
        value_16 = value_2;
        value_17 = value_2 + current_spawn_parent_table;
        value_18 = 0;
        value_1 = value_56 + 56;
        pointer_2 = (float *)(value_56 + 32);
        AT(uint128, value_56, 56) = 0u;
        AT(uint128, value_15, 72) = 0u;
        do {
            if (value_18 == 4)
                break;
            ground_2 = find_ground_for_placement(AT(uint64, value_15, 24), pointer_2, (uint64 *)value_1, 0, 0, 3.0);
            value_15 = value_56;
            *(uint64 *)(value_17 + 8 * value_18++) = ground_2;
        } while (ground_2);
        probe = probe_for_ground_or_obstacle(pointer_2, AT(uint64, value_15, 24), value_15 + 88);
        value_19 = value_56;
        AT(uint32, value_56, 8) = probe;
        if (probe >= 0) {
            *(uint32 *)value_19 = 2;
            AT(uint32, value_19, 16) = 0;
            write_log_line("spo sent %x id %x bag %d", AT(uint64, value_19, 24), probe, AT(uint32, value_19, 4));
            value_2 = value_16;
            value_55 = 1;
            goto LABEL_134;
        }
        value_3 = value_53;
        value_2 = value_16;
        vector_1 = AS(Vec128, 0u);
        if (probe == -1 ||
            (value_41 = AT(uint32, value_56, 16) + 1, AT(uint32, value_56, 16) = value_41, value_55 = 1, value_41 >= 0x12D)) {
            write_log_line("spo request failed %d", probe);
            text_6 = translate_text("The game refused the spawn");
            show_refusal_message(text_6);
            clear_spawn_request(value_56);
            vector_1 = AS(Vec128, 0u);
            value_55 = 1;
        }
    LABEL_136:
        ++value_3;
        value_2 += 216;
    }
}

// Returns the hash and display name of a catalog entry.
int64 get_catalog_model_name(uint32 arg_1, int64 *pointer_1) {
    int nth_saved_item;
    int64 value_1, value_2, model_name, model_name_2, value_4;
    uint32 value_3;

    nth_saved_item = find_nth_saved_item(6, arg_1);
    if (nth_saved_item < 0) {
        value_3 = arg_1 - count_search_matches(6u);
        if (value_3 > 0x30) {
            return 0;
        } else {
            value_4 = 16LL * value_3;
            *pointer_1 = (int64)&data_2792d0 + *(uint16 *)((char *)&data_279520 + value_4 + 8);
            return *(uint64 *)((char *)&data_279520 + value_4);
        }
    } else {
        value_1 = 32LL * (uint32)nth_saved_item;
        value_2 = *(uint64 *)(favorite_vehicle_list + value_1 + 16);
        model_name = find_model_name(value_2);
        model_name_2 = favorite_vehicle_list + value_1 + 28;
        if (model_name)
            model_name_2 = model_name;
        *pointer_1 = model_name_2;
    }
    return value_2;
}

// Moves a model to the front of the list of twelve recent ones.
int64 add_recent_model(int64 step_catalog_selection_2, int64 arg_1) {
    int64 current_spooner_history_block, value_1, value_2;
    int128 wide_1, wide_2, wide_3;
    uint64 *pointer_1;
    uint128 *pointer_2;

    current_spooner_history_block = spooner_history_block;
    value_1 = 0;
    pointer_1 = (uint64 *)(spooner_history_block + 2816);
    value_2 = recent_model_count & (uint32) ~(recent_model_count >> 31);
    while (value_2 != value_1) {
        if (*pointer_1 == step_catalog_selection_2) {
            LOW32(value_2) = value_1;
            break;
        }
        ++value_1;
        pointer_1 += 6;
    }
    if ((uint32)value_2 == recent_model_count) {
        LOW32(value_2) = recent_model_count + (recent_model_count < 12) - 1;
        recent_model_count += recent_model_count < 12;
    }
    pointer_2 = (uint128 *)(48LL * (uint32)value_2 + spooner_history_block + 2816);
    while ((int)value_2 > 0) {
        wide_2 = *(pointer_2 - 2);
        wide_1 = *(pointer_2 - 3);
        wide_3 = *(pointer_2 - 1);
        LOW32(value_2) = value_2 - 1;
        pointer_2[1] = *(pointer_2 - 2);
        pointer_2[2] = wide_3;
        *pointer_2 = wide_1;
        pointer_2[1] = wide_2;
        pointer_2 -= 3;
    }
    AT(uint64, current_spooner_history_block, 2816) = step_catalog_selection_2;
    return copy_object_short_name(current_spooner_history_block + 2824, (uint8 *)arg_1);
}

extern Vec256 ymmword_2ED3A0;

// Finalizes the held entity, adds it to a slot and names it.
int64 place_held_object(int64 arg_1) {
    uint32 store_placed_entity_2;
    int128 tracked_entity_slot[3];

    tracked_entity_slot[0] = *(uint128 *)ymmword_2ED3A0.m256_f32;
    *(uint128 *)ymmword_2ED3A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_2ED3A0.m256_f32[4] = 0u;
    int_2ed3c8 = 0;
    call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, 1, 1, 0);
    call_native_int(NATIVE_SET_ENTITY_ALPHA, tracked_entity_slot, 4, 255, 0, 0);
    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot, 3, is_placement_alternate_mode != 0, 0, 0);
    store_placed_entity_2 = store_placed_entity(spawned_entity_handles, &spooner_slot_cursor, tracked_entity_slot, 0);
    copy_object_short_name(spooner_catalog_items + 40LL * store_placed_entity_2, (uint8 *)arg_1);
    play_ui_sound(3);
    return store_placed_entity_2;
}

// Shows why a model could not be spawned.
int64 show_spawn_refused_reason(int64 arg_1) {
    int is_model_allowed_2;
    char *text;

    if (!arg_1)
        return (int64)translate_text("Model not found");
    is_model_allowed_2 = is_model_allowed(arg_1);
    text = "This model is not allowed";
    if (!is_model_allowed_2)
        text = "Spawn queue full (4 at a time)";
    return (int64)translate_text(text);
}

// Maps a flat list index to its handle slot and kind.
char *get_spawned_entity_slot(uint32 arg_1, uint32 *pointer_1) {
    if ((int)arg_1 > 31) {
        if (arg_1 > 0x3F) {
            if (arg_1 > 0x47) {
                *pointer_1 = 2;
                return (char *)&spawned_ped_handles + 16 * arg_1 - 1152;
            } else {
                *pointer_1 = 0;
                return (char *)&tracked_spawn_slots + 24 * arg_1 - 1536;
            }
        } else {
            *pointer_1 = 1;
            return (char *)(bodyguard_handles + 16LL * arg_1 - 512);
        }
    } else {
        *pointer_1 = 0;
        return (char *)(spawned_entity_handles + 16LL * (int)arg_1);
    }
}

// Releases a queued request's model and clears it.
int64 clear_spawn_request(int64 arg_1) {
    int64 value_1, result;

    if (AT(uint32, arg_1, 12)) {
        value_1 = AT(uint64, arg_1, 24);
        if (value_1)
            result = call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, value_1);
    }
    *(uint32 *)arg_1 = 0;
    AT(uint32, arg_1, 12) = 0;
    return result;
}

// Probably: searches a game pool for the best match near a position.
int64 find_ground_for_placement(int64 arg_1, float *pointer_1, uint64 *pointer_2, float *pointer_3, uint32 *pointer_4, float amount_1) {
    int value_1, value_5, value_11, value_17;
    int64 value_2, value_3, value_6, value_7, value_12, value_13, value_14, value_16, value_18, value_19;
    uint64 value_4, value_9, value_10;
    char is_valid;
    bool value_8, value_15;
    float amount_2, amount_3, amount_4, amount_5;
    int64 *game_global_pointer;
    int64 *game_global_pointer_2;
    float *pointer_5;
    uint32 *pointer_6;

    *(float *)&value_19 = amount_1;
    game_global_pointer = (int64 *)read_game_global_pointer(GAME_E0EBCB0);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer)
        value_2 = *game_global_pointer;
    else
        value_2 = 0;
    if (pointer_4)
        *pointer_4 = 0;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    pointer_6 = pointer_4;
    pointer_5 = pointer_3;
    value_3 = *((uint32 *)game_global_pointer_2 + 2);
    value_4 = *((uint32 *)game_global_pointer_2 + 3);
    value_5 = *((uint32 *)game_global_pointer_2 + 10);
    value_6 = game_global_pointer_2[4];
    value_16 = value_3;
    amount_5 = *(float *)&value_19 * *(float *)&value_19;
    is_valid = is_valid_pointer(value_6);
    value_17 = value_5;
    value_7 = value_2;
    value_18 = 0;
    value_8 = value_5 != 0;
    value_9 = 0;
    LOW8(value_1) = is_valid & value_8;
    while ((((uint32)value_4 < 0x40000 && value_9 < value_4) & (uint8)value_1) != 0) {
        if ((value_17 & ~*(uint32 *)(value_6 + 4 * value_9)) != 0)
            goto LABEL_24;
        value_10 = value_4;
        value_11 = value_1;
        value_12 = value_6;
        value_13 = AT(uint64, value_7, 32);
        value_19 = value_7;
        if (!(uint32)is_valid_pointer(value_13) || AT(uint64, value_13, 96) != arg_1) {
            value_7 = value_19;
            value_6 = value_12;
        LABEL_22:
            value_1 = value_11;
        LABEL_23:
            value_4 = value_10;
            goto LABEL_24;
        }
        value_7 = value_19;
        value_6 = value_12;
        if (value_19 == *pointer_2)
            goto LABEL_22;
        value_1 = value_11;
        if (value_19 == pointer_2[1])
            goto LABEL_23;
        value_4 = value_10;
        if (value_19 != pointer_2[2] && value_19 != pointer_2[3]) {
            if (pointer_6)
                ++*pointer_6;
            get_entity_coords_2d(value_19, &amount_3);
            value_7 = value_19;
            value_14 = value_18;
            amount_2 = (float)((float)(amount_3 - *pointer_1) * (float)(amount_3 - *pointer_1)) +
                       (float)((float)(amount_4 - pointer_1[1]) * (float)(amount_4 - pointer_1[1]));
            value_15 = amount_5 <= amount_2;
            amount_5 = minf(amount_2, amount_5);
            if (!value_15)
                value_14 = value_19;
            value_18 = value_14;
        }
    LABEL_24:
        value_7 += value_16;
        ++value_9;
    }
    if (pointer_5)
        *pointer_5 = amount_5;
    return value_18;
}

// Sets position, rotation and the chosen flags on a new object.
int64 apply_spawned_object_options(int64 text, int64 entity, int64 text_2, int64 arg_1, uint32 arg_2) {
    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)text, 8, (int64 *)text_2, 1, 0);
    set_entity_rotation_radians((int128 *)text, (float *)arg_1);
    if ((arg_2 & 1) != 0)
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)text, 3, 1, 0, 0);
    if ((arg_2 & 2) == 0)
        call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)text, 5, 0, 1, 0);
    if ((arg_2 & 4) == 0)
        set_entity_invincible(entity, text, 0);
    if ((arg_2 & 8) != 0)
        call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)text, 3, 1, 0, 0);
    return arg_2;
}

// Puts a handle in a slot, deleting the oldest when all are full.
int64 store_placed_entity(int64 arg_1, int *pointer_1, uint64 *pointer_2, int arg_2) {
    int value_1, free_bit_slot, value_4, value_7;
    uint32 free_bit_slot_2, value_2;
    int64 value_3, value_5, value_6, current_spooner_catalog_items, value_8;
    int128 wide_1;
    uint64 *pointer_3;
    uint64 *tracked_entity_slot;
    uint64 *tracked_entity_slot_2;

    value_1 = *pointer_1;
    pointer_3 = pointer_2;
    if (arg_2) {
        free_bit_slot = find_free_bit_slot(arg_1, scaled_bodyguard_mask, value_1 & 0x1F);
        if (free_bit_slot < 0)
            return (uint32)-1;
        free_bit_slot_2 = free_bit_slot;
        *pointer_1 = value_1 + (((uint8)free_bit_slot - (uint8)value_1) & 0x1F) + 1;
        value_2 = 3;
        tracked_entity_slot = (uint64 *)(16LL * (uint32)free_bit_slot + arg_1);
    } else {
        value_7 = *pointer_1;
        *pointer_1 = value_1 + 1;
        value_3 = value_1 & 0x1F;
        tracked_entity_slot = (uint64 *)(arg_1 + (uint32)(16 * value_3));
        value_4 = 1;
        value_8 = 40 * value_3;
        while (value_4 != 32 && (uint32)is_in_spawned_list(tracked_entity_slot)) {
            value_5 = ((uint8)value_7 + (uint8)value_4) & 0x1F;
            tracked_entity_slot_2 = (uint64 *)(arg_1 + 16 * (((uint8)value_7 + (uint8)value_4) & 0x1Fu));
            if (!(uint32)is_in_spawned_list(tracked_entity_slot_2)) {
                delete_tracked_entity(tracked_entity_slot_2, 4u);
                value_6 = 40 * value_5;
                *(uint128 *)tracked_entity_slot_2 = *(uint128 *)tracked_entity_slot;
                *(uint128 *)tracked_entity_slot = 0u;
                current_spooner_catalog_items = spooner_catalog_items;
                *(uint64 *)(spooner_catalog_items + value_6 + 32) = *(uint64 *)(spooner_catalog_items + value_8 + 32);
                wide_1 = *(uint128 *)(current_spooner_catalog_items + value_8 + 16);
                AT(uint128, current_spooner_catalog_items, value_6) = AT(uint128, current_spooner_catalog_items, value_8);
                *(uint128 *)(current_spooner_catalog_items + 40 * value_5 + 16) = wide_1;
            }
            ++value_4;
        }
        pointer_3 = pointer_2;
        free_bit_slot_2 = value_1 & 0x1F;
        value_2 = 4;
    }
    delete_tracked_entity(tracked_entity_slot, value_2);
    *tracked_entity_slot = *pointer_3;
    tracked_entity_slot[1] = pointer_3[1];
    return free_bit_slot_2;
}

// Returns the field at 96 of a found record.
int64 get_entity_stored_model(int64 entity) {
    int64 entity_component;

    entity_component = find_entity_component(entity);
    if (entity_component)
        return AT(uint64, entity_component, 96);
    else
        return 0;
}

// Looks up the readable name of a model hash.
int64 find_model_name(int64 arg_1) {
    int64 i, value_1, result;
    int value_2;

    for (i = 0;; i += 16) {
        value_1 = i + 16;
        if (i == 784)
            break;
        if (*(uint64 *)((char *)&data_279520 + i) == arg_1)
            return (int64)translate_text(&data_2792d0[*(uint16 *)((char *)&data_279520 + value_1 - 8)]);
    }
    result = get_data_table_record(0xEu, (uint32)arg_1 ^ HIGH32(arg_1), &value_2);
    if (result)
        result += 4;
    return result;
}

// Writes a model's name, or its hex hash, with extra detail.
int64 write_entity_model_name(int64 arg_1, uint8 *text) {
    int64 value_1, to_option_index, value_4, i, result, value_5;
    uint64 value_2;
    char value_3;
    int ped_gender_letter;
    char *catalog_entry_name;
    uint64 *pointer_1;
    char *catalog_group_text;

    value_1 = AT(uint64, arg_1, 32);
    value_5 = value_1;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 96);
    else
        value_2 = 0;
    *text = 0;
    value_3 = AT(uint8, arg_1, 48);
    if (value_3 == 3) {
        to_option_index = 0;
        value_4 = 0;
        while (to_option_index != 2492 && !*text) {
            if (AT(uint64, local_player_slot_table, value_4) == value_2) {
                catalog_entry_name = get_catalog_entry_name(to_option_index);
                append_string(text, catalog_entry_name);
            }
            ++to_option_index;
            value_4 += 12;
        }
        value_3 = AT(uint8, arg_1, 48);
    }
    if (value_3 == 2) {
        pointer_1 = &data_2668f0;
        for (i = 0; i != 327; ++i) {
            LOW8(result) = *text;
            if (*text)
                goto LABEL_20;
            if (*pointer_1 == value_2) {
                catalog_group_text = get_catalog_group_text(i);
                append_string(text, catalog_group_text);
            }
            pointer_1 += 2;
        }
    }
    LOW8(result) = *text;
LABEL_20:
    if ((uint8)result == 46 || (result = (uint8)result, !(uint8)result)) {
        write_hex_hash(text, value_2);
        ped_gender_letter = 0;
        if (value_2 && AT(uint8, arg_1, 48) == 3)
            ped_gender_letter = get_ped_gender_letter(value_5);
        return append_gender_tag(text, ped_gender_letter);
    }
    return result;
}

// Turns typed text into a model hash and its list index.
int64 resolve_typed_model(int64 arg_1, int64 *pointer_1) {
    int integer_text, joaat_hash;
    uint32 finish_joaat_hash_2, finish_joaat_hash_4, value_2;
    uint64 finish_joaat_hash_3, value_1, hash_path_text_2, value_4;
    int64 value_3, valid_model;
    uint32 *pointer_2;
    int64 *pointer_3;

    value_4 = 0;
    integer_text = parse_integer_text((char *)arg_1, &value_4);
    joaat_hash = update_joaat_hash(0, (uint8 *)arg_1);
    finish_joaat_hash_2 = finish_joaat_hash(joaat_hash);
    *pointer_1 = 0;
    pointer_3 = pointer_1;
    finish_joaat_hash_3 = finish_joaat_hash_2;
    finish_joaat_hash_4 = finish_joaat_hash_2;
    value_1 = value_4;
    if (integer_text)
        finish_joaat_hash_3 = value_4;
    value_2 = -1;
    if (!(uint32)is_model_allowed(finish_joaat_hash_3)) {
        if (integer_text || (hash_path_text_2 = hash_path_text(&data_265828, (char *)arg_1), !(uint32)is_model_allowed(hash_path_text_2))) {
            value_3 = 0;
            pointer_2 = (uint32 *)(local_player_slot_table + 8);
            while (value_3 != 2492) {
                if (integer_text) {
                    if (*((uint64 *)pointer_2 - 1) == value_1 || value_1 == *pointer_2)
                        return (uint32)value_3;
                } else if (*pointer_2 == finish_joaat_hash_4) {
                    return (uint32)value_3;
                }
                ++value_3;
                pointer_2 += 3;
            }
            valid_model = resolve_valid_model((char *)arg_1, NATIVE_IS_MODEL_A_PED);
            *pointer_3 = valid_model;
        }
    }
    return value_2;
}

// Returns the hash of typed text when it is a valid model of a kind.
int64 resolve_valid_model(char *text_1, int arg_1) {
    uint64 hash_path_text_2;
    int native_result;
    int64 result;
    uint64 buffer_1[3];

    if ((uint32)parse_integer_text(text_1, buffer_1))
        hash_path_text_2 = buffer_1[0];
    else
        hash_path_text_2 = hash_path_text(&data_265828, text_1);
    if (!hash_path_text_2 || !(uint32)call_native_one_argument(NATIVE_IS_MODEL_IN_CDIMAGE, hash_path_text_2))
        return 0;
    native_result = call_native_one_argument(arg_1, hash_path_text_2);
    result = 0;
    if (native_result)
        return hash_path_text_2;
    return result;
}

// Deletes the selected entity, saving an undo record.
int64 delete_placed_entity(int64 arg_1, int64 tracked_entity_slot) {
    int64 value_1, entity, entity_2;
    uint32 value_2;
    int128 wide_1, job_entity;
    uint8 *text;
    char buffer_1[129];
    char buffer_2[47];
    uint64 buffer_3[2];
    int128 tracked_entity_slot_2[3];

    *(uint64 *)&tracked_entity_slot_2[0] = *(uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    value_1 = *(uint64 *)(get_tracked_entity_slot(arg_1, tracked_entity_slot) + 8);
    wide_1 = 0u;
    *((uint64 *)&tracked_entity_slot_2[0] + 1) = value_1;
    entity = get_entity_from_handle(tracked_entity_slot_2);
    value_2 = 0;
    if (entity) {
        entity_2 = entity;
        if ((uint32)is_tracked_slot_used(arg_1, tracked_entity_slot)) {
            return (uint32)remove_world_entity(entity_2, tracked_entity_slot_2, (uint32)arg_1, (uint32)tracked_entity_slot);
        } else if ((uint32)arg_1 == 4 && get_player_ped(&job_entity) && get_ped_vehicle(&job_entity, buffer_3) &&
                   is_same_handle(buffer_3, tracked_entity_slot_2)) {
            text = translate_text("You are sitting in it");
            show_refusal_message(text);
        } else {
            build_undo_entry(buffer_1, 3, arg_1, tracked_entity_slot);
            if (is_object_kind(arg_1))
                push_undo_entry(buffer_1);
            delete_tracked_slot_entity(arg_1, tracked_entity_slot);
            write_log_line("spm delete %d/%d '%s'", arg_1, tracked_entity_slot, buffer_2);
            return 1;
        }
    }
    return value_2;
}

// Probably: records undo and restores an entity from its stored entry.
int64 reset_placed_entity(int64 arg_1, int64 tracked_entity_slot) {
    uint32 value_1;
    int64 current_picked_up_entity_records, value_2;
    int128 wide_1;
    uint64 *tracked_entity_slot_2;
    uint8 buffer_1[68];
    uint128 buffer_2[8];

    value_1 = 0;
    if ((uint32)is_tracked_slot_used(arg_1, tracked_entity_slot)) {
        tracked_entity_slot_2 = (uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
        if (get_entity_from_handle(tracked_entity_slot_2)) {
            build_undo_entry(buffer_1, 7, arg_1, tracked_entity_slot);
            current_picked_up_entity_records = picked_up_entity_records;
            value_2 = 72LL * (int)get_entity_record_index(arg_1, tracked_entity_slot);
            wide_1 = *(uint128 *)(current_picked_up_entity_records + value_2 + 28);
            buffer_2[0] = *(uint128 *)(current_picked_up_entity_records + value_2 + 16);
            *(uint128 *)((char *)buffer_2 + 12) = wide_1;
            push_undo_entry(buffer_1);
            value_1 = 1;
            give_back_tracked_entity(arg_1, tracked_entity_slot, 1u);
        }
    }
    return value_1;
}

// Returns the number of model categories.
int64 get_catalog_category_count(void) {
    int64 result;

    result = 2;
    if ((uint32)current_menu_page == 2)
        return (uint32)(extra_catalog_category_count + 2);
    return result;
}

// Returns how many items a category holds.
int64 get_category_item_count(int arg_1) {
    if (arg_1 == 1)
        return (uint32)recent_model_count;
    if (arg_1)
        return *(uint32 *)(spooner_catalog_categories + 32LL * arg_1 - 60);
    return pick_offset_after_49();
}

// Clears the move state and sets default distance and size.
int64 reset_placement_defaults(void) {
    Vec128 current_held_object_distance, vector_1;
    int64 result;

    current_held_object_distance = (Vec128)(uint32)held_object_distance;
    vector_1.m128_i32[0] = 1090519040;
    vector_1.m128_i32[1] = 1090519040;
    vector_1.m128_i32[2] = 1090519040;
    vector_1.m128_i32[3] = 1090519040;
    memset(&edited_entity_handle, 0, 0x148u);
    edited_entity_list = 1;
    grab_offset_z = 1065353216;
    held_object_distance =
        v_blendvps(vector_1, current_held_object_distance, v_cmpltss((Vec128)0x3FC00000u, current_held_object_distance)).m128_u32[0];
    placement_zoom_value = 1120403456;
    placement_alpha_and_step = 0x100000064LL;
    result = (uint32)spooner_move_mode;
    placement_move_mode = spooner_move_mode;
    return result;
}

// Returns the model and name of item N in a category.
int64 get_category_item(int arg_1, uint32 arg_2, int64 arg_3) {
    int64 catalog_model_name, table_record, value_2;
    int value_1;
    int128 wide_1;
    char value_3;
    uint8 *pointer_1;
    uint8 *text;
    uint128 buffer_1[2];

    if (arg_1 == 1) {
        pointer_1 = (uint8 *)(spooner_history_block + 48LL * (int)arg_2 + 2824);
        copy_object_short_name(arg_3, pointer_1);
        return *((uint64 *)pointer_1 - 1);
    } else if (arg_1) {
        value_1 = arg_1 - 2;
        if (selected_catalog_category != value_1) {
            selected_catalog_category = value_1;
            int_2c9a38 = arg_2;
        }
        table_record = get_table_record_by_key(arg_2);
        text = translate_text("Loading...");
        copy_object_short_name(arg_3, text);
        if (table_record) {
            value_2 = AT(uint64, table_record, 40);
            wide_1 = AT(uint128, table_record, 24);
            buffer_1[0] = AT(uint128, table_record, 8);
            buffer_1[1] = wide_1;
            value_3 = 0;
            copy_object_short_name(arg_3, buffer_1);
            return *(uint64 *)table_record;
        } else {
            return 0;
        }
    } else {
        *(uint64 *)&buffer_1[0] = "?";
        catalog_model_name = get_catalog_model_name(arg_2, (int64 *)buffer_1);
        copy_object_short_name(arg_3, *(uint8 **)&buffer_1[0]);
    }
    return catalog_model_name;
}

// Builds the position, rotation and flags of the held entity.
int64 compose_placement_state(int64 arg_1, char arg_2) {
    int current_edited_entity_list;
    int128 current_placement_scale_values, wide_1;
    Vec128 vector_1, vector_2;
    bool value_1;
    int64 result;

    current_edited_entity_list = edited_entity_list;
    current_placement_scale_values = (uint64)placement_scale_values;
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    vector_1.m128_i32[0] = 1065353216;
    vector_1.m128_i32[1] = 1065353216;
    vector_1.m128_i32[2] = 1065353216;
    vector_1.m128_i32[3] = 1065353216;
    AT(uint32, arg_1, 8) = placement_position_z;
    *(uint64 *)arg_1 = placement_position_xy;
    vector_2 = v_cmpnltps(vector_1, (Vec128)(current_placement_scale_values & wide_1));
    AT(uint64, arg_1, 12) = placement_scale_values;
    value_1 = v_testpdc((Vec128)v_shufps(vector_2, vector_2, 80), (Vec128)v_pcmpeqd((Vec128)vector_1, (Vec128)vector_1)) != 0;
    AT(uint32, arg_1, 20) = placement_third_value;
    AT(uint16, arg_1, 24) = placement_alpha_and_step;
    LOW8(result) = 1;
    if (has_placement_surface_hit && AS_FLOAT(placement_surface_normal_value & 0x7FFFFFFF) <= 0.0099999998) {
        if (is_object_kind(current_edited_entity_list)) {
            LOW8(result) = (placement_move_mode & 0xFFFFFFFE) == 2;
            if (!((uint8)result | value_1))
                LOW8(result) = is_placement_surface_locked != 0 || placement_move_mode == 1;
        } else {
            LOW8(result) = 0;
        }
    }
    result = (uint8)result;
    AT(uint8, arg_1, 26) = result | arg_2;
    return result;
}

// Queues an object spawn when there is a free place.
int64 spawn_catalog_object(int64 step_catalog_selection_2, uint128 *pointer_1, int64 text, int64 arg_1, int arg_2) {
    int value_1;
    int64 occupied_spooner_slots, entity, current_spawn_parent_table, value_3;
    uint64 i;
    uint32 value_2, queue_object_spawn_2;
    int128 wide_1;
    uint64 *current_tracked_spawn_slots;
    uint8 *text_2;
    void *show_spawn_refused_reason_2;

    value_1 = arg_1;
    LOW32(occupied_spooner_slots) = 0;
    if (!arg_1)
        occupied_spooner_slots = (int)count_occupied_spooner_slots() < 32;
    current_tracked_spawn_slots = &tracked_spawn_slots;
    for (i = 0; value_1 && i < 8; ++i) {
        entity = get_entity_from_handle(current_tracked_spawn_slots);
        current_tracked_spawn_slots += 3;
        LOW32(occupied_spooner_slots) = (entity == 0) | (uint32)occupied_spooner_slots;
    }
    if ((uint32)occupied_spooner_slots) {
        value_2 = 0;
        queue_object_spawn_2 = queue_object_spawn(step_catalog_selection_2, pointer_1, 0, value_1, (char *)text);
        if (queue_object_spawn_2) {
            current_spawn_parent_table = spawn_parent_table;
            value_2 = queue_object_spawn_2;
            value_3 = 216LL * queue_object_spawn_2;
            *(uint32 *)(spawn_parent_table + value_3 - 48) = arg_2;
            wide_1 = *(uint128 *)((char *)pointer_1 + 12);
            *(uint128 *)(current_spawn_parent_table + value_3 - 44) = *pointer_1;
            *(uint128 *)(current_spawn_parent_table + value_3 - 32) = wide_1;
        } else {
            show_spawn_refused_reason_2 = (void *)show_spawn_refused_reason(step_catalog_selection_2);
            show_refusal_message(show_spawn_refused_reason_2);
        }
    } else {
        text_2 = translate_text("No free place: delete an object first");
        show_refusal_message(text_2);
        return 0;
    }
    return value_2;
}

// Moves through categories and items and returns the model.
int64 step_catalog_selection(int64 arg_1, int arg_2, int arg_3, int64 arg_4) {
    int value_1, catalog_category_count, value_3, value_4, category_item_count, category_item_count_2, value_9;
    bool value_2;
    int64 value_5, i, value_6, result, value_7, value_8;

    value_1 = arg_2;
    catalog_category_count = get_catalog_category_count();
    if (arg_3) {
        value_2 = arg_3 <= 0;
        value_3 = 1;
        if (value_2)
            value_3 = catalog_category_count - 1;
        do
            spooner_catalog_item_index = (value_3 + spooner_catalog_item_index) % catalog_category_count;
        while (!(uint32)get_category_item_count(spooner_catalog_item_index));
        spooner_catalog_page_offset = 0;
        value_1 = 0;
    } else if (spooner_long_2cadb8 != arg_1) {
        value_9 = arg_2;
        value_4 = 0;
        value_8 = arg_4;
    LABEL_8:
        if (value_4 == 2) {
            arg_4 = value_8;
            value_1 = 0;
            category_item_count_2 = 0;
            if (spooner_catalog_item_index < catalog_category_count) {
                category_item_count_2 = get_category_item_count(spooner_catalog_item_index);
                if (category_item_count_2)
                    category_item_count_2 = spooner_catalog_item_index;
            }
            spooner_catalog_item_index = category_item_count_2;
        } else {
            value_5 = 2816;
            for (i = 0;; ++i) {
                if (i >= (int)get_category_item_count(value_4)) {
                    ++value_4;
                    goto LABEL_8;
                }
                value_6 = value_4 ? AT(uint64, spooner_history_block, value_5) : get_catalog_model_name(i, &value_7);
                if (value_6 == arg_1)
                    break;
                value_5 += 48;
            }
            spooner_catalog_item_index = value_4;
            arg_4 = value_8;
            value_1 = value_9;
            spooner_catalog_page_offset = i;
        }
    }
    category_item_count = get_category_item_count(spooner_catalog_item_index);
    is_catalog_selection_changed = 1;
    spooner_catalog_page_offset =
        ((spooner_catalog_page_offset + value_1) % category_item_count + category_item_count) % category_item_count;
    result = get_category_item(spooner_catalog_item_index, spooner_catalog_page_offset, arg_4);
    spooner_long_2cadb8 = result;
    return result;
}

// Steps through the last 80 spawned entries and moves the free camera to the next live one.
int64 move_camera_to_next_spawned(int arg_1, int64 arg_2) {
    int value_1, i, value_2, value_6, tracked_entity_slot, value_8;
    uint32 value_3;
    int64 listed_entity, listed_entity_2, value_4, j, value_5, k, text_2, value_7, text_3;
    float amount_1, amount_2, amount_3, amount_4;
    uint8 *text;
    int128 *tracked_entity_slot_2;
    int128 *tracked_entity_slot_3;
    float buffer_1[7];
    float buffer_2[3];
    float buffer_3[3];
    uint32 buffer_4[11];

    value_7 = arg_2;
    value_1 = 1;
    for (i = 79;; --i) {
        if (i == -1) {
            text = translate_text("Nothing spawned yet");
            return show_refusal_message(text);
        }
        value_2 = i;
        if (arg_1 > 0)
            value_2 = value_1;
        value_3 = (spooner_selected_record_index + value_2) % 80;
        listed_entity = get_listed_entity(value_3, &value_8, buffer_4);
        if (listed_entity)
            break;
        ++value_1;
    }
    listed_entity_2 = listed_entity;
    get_entity_bounds(listed_entity, buffer_2, buffer_3);
    transform_bound_vertex(listed_entity_2, (float *)&text_2, (float)(buffer_2[0] + buffer_3[0]) * 0.5,
                           (float)(buffer_2[1] + buffer_3[1]) * 0.5, (float)(buffer_2[2] + buffer_3[2]) * 0.5);
    value_4 = value_7;
    for (j = 0; j != 3; ++j)
        *(&amount_2 + j) = buffer_3[j] - buffer_2[j];
    value_5 = 0;
    amount_1 = minf(
        60.0,
        (float)(sqrtf((float)(amount_4 * amount_4) + (float)((float)(amount_2 * amount_2) + (float)(amount_3 * amount_3))) * 1.3) + 1.5);
    while (value_5 != 3) {
        *((float *)&text_3 + value_5) = *((float *)&text_2 + value_5) - (float)(amount_1 * *(float *)(value_4 + 4 * value_5));
        ++value_5;
    }
    value_6 = value_8;
    tracked_entity_slot = buffer_4[0];
    tracked_entity_slot_2 = (int128 *)get_tracked_entity_slot(value_8, buffer_4[0]);
    if ((uint32)raycast_between_points(&text_2, &text_3, 1u, tracked_entity_slot_2, buffer_1, 0)) {
        for (k = 0; k != 3; ++k)
            *((float *)&text_3 + k) = (float)(0.30000001 * *(float *)(value_4 + 4 * k)) + buffer_1[k];
    }
    long_2edb48 = text_3;
    is_camera_jump_requested = 1;
    spooner_selected_record_index = value_3;
    tracked_entity_slot_3 = (int128 *)get_tracked_entity_slot(value_6, tracked_entity_slot);
    set_highlighted_entity(tracked_entity_slot_3, &text_3);
    return play_ui_sound(2);
}

// Probably: releases and deletes one of the stored entities.
int64 delete_preview_object(int arg_1) {
    int128 *tracked_entity_slot;

    tracked_entity_slot = (int128 *)((char *)&preview_object_handles + 16 * arg_1);
    if (get_entity_from_handle(tracked_entity_slot))
        call_native_int(NATIVE_DETACH_ENTITY, tracked_entity_slot, 4, 1, 1, 0);
    remove_from_spawned_list(tracked_entity_slot);
    return delete_tracked_entity(tracked_entity_slot, 4u);
}

// Probably: places a spawn at a distance ahead of the player, snapped to the ground height.
int64 spawn_item_ahead_on_ground(int64 arg_1, uint32 arg_2, int64 model_hash, float *pointer_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 game_global_pointer;
    Vec128 vector_2, vector_3;
    float amount_2, amount_4, amount_5, amount_6, amount_7, amount_8;
    double amount_3;
    uint64 value_1;

    amount_7 = amount_1;
    vector_3 = vector_1;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (!game_global_pointer)
        return 0;
    vector_2.m128_i32[0] = vector_3.m128_i32[0];
    vector_2.m128_i32[1] = vector_3.m128_i32[0];
    vector_2.m128_i32[2] = vector_3.m128_i32[0];
    vector_2.m128_i32[3] = vector_3.m128_i32[0];
    vector_2.m128_u64[0] = v_fmadd213ps(vector_2, (Vec128)AT(uint64, game_global_pointer, 80), (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    vector_3 = (Vec128)AT(uint64, game_global_pointer, 80);
    value_1 = vector_2.m128_u64[0];
    amount_2 = pointer_1[2] + 30.0;
    amount_8 = pointer_1[2];
    LOW32(amount_3) = vector_2.m128_i32[1];
    HIGH32(amount_3) = vector_2.m128_i32[1];
    if ((uint32)get_ground_height_at(&amount_6, *(double *)vector_2.m128_u64, amount_3, amount_2) == 2)
        amount_4 = amount_6 + 0.30000001;
    else
        amount_4 = amount_8 + -0.89999998;
    amount_5 = amount_4 + amount_7;
    atan2_approx(AS(vec_f4, AS_DOUBLE(vector_3.m128_u64[0] ^ 0x8000000080000000LL)), AS(vec_f4, vector_3.m128_f32[1]));
    return request_job_model_spawn(arg_1, arg_2, &value_1, AS_FLOAT(vector_3.m128_i32[0] ^ 0x80000000), model_hash);
}

// Lists the filled entries of the recent spawn rings.
uint8 *collect_spawned_history(void) {
    char current_spooner_slot_cursor, current_scale_target_ring_position, value_8;
    int value_1, value_2, value_4, value_7;
    int64 current_spawned_entity_handles, value_3, current_bodyguard_handles, value_5, i, value_6, value_9;
    uint8 *result;
    char *text_1;

    current_spooner_slot_cursor = spooner_slot_cursor;
    value_1 = 0;
    value_2 = -1;
    current_spawned_entity_handles = spawned_entity_handles;
    result = spawned_history_entries;
    while (value_2 != -33) {
        if (*(uint128 *)(current_spawned_entity_handles + 16 * ((current_spooner_slot_cursor + (uint8)value_2) & 0x1Fu)) != 0) {
            value_3 = value_1++;
            spawned_history_entries[2 * value_3] = 1;
            spawned_history_entries[2 * value_3 + 1] = (current_spooner_slot_cursor + value_2) & 0x1F;
        }
        --value_2;
    }
    current_scale_target_ring_position = scale_target_ring_position;
    value_4 = -1;
    current_bodyguard_handles = bodyguard_handles;
    while (value_4 != -33) {
        if (*(uint128 *)(current_bodyguard_handles + 16 * ((current_scale_target_ring_position + (uint8)value_4) & 0x1Fu)) != 0) {
            value_5 = value_1++;
            spawned_history_entries[2 * value_5] = 2;
            spawned_history_entries[2 * value_5 + 1] = (current_scale_target_ring_position + value_4) & 0x1F;
        }
        --value_4;
    }
    text_1 = (char *)&spooner_data_2e2be8;
    for (i = 0; i != 8; ++i) {
        if (*(uint128 *)(text_1 - 8) != 0) {
            value_6 = value_1++;
            spawned_history_entries[2 * value_6] = 3;
            spawned_history_entries[2 * value_6 + 1] = i;
        }
        text_1 += 24;
    }
    value_7 = -1;
    value_8 = int_2ed2e8;
    while (value_7 != -9) {
        if (((uint128 *)&spawned_ped_handles)[(value_8 + (uint8)value_7) & 7] != 0) {
            value_9 = value_1++;
            spawned_history_entries[2 * value_9] = 4;
            spawned_history_entries[2 * value_9 + 1] = (value_8 + value_7) & 7;
        }
        --value_7;
    }
    spawned_history_count = value_1;
    return result;
}

// Writes the label of a recently spawned prop, ped, bag or vehicle.
int64 format_spawned_entry_label(int64 text, int arg_1, int arg_2) {
    int64 value_1, entity, value_2, value_3, i, value_4;
    int to_option_index;
    uint8 *text_2;
    uint8 *append_string_2;
    char *catalog_entry_name;
    uint8 *append_string_3;
    uint8 *text_3;
    uint8 *text_4;
    uint8 *append_string_4;
    uint8 *text_5;
    uint8 *append_string_5;
    uint8 *text_6;
    uint8 *append_string_6;

    switch (arg_1) {
    case 3:
        text_4 = translate_text("Stash bag $");
        append_string_4 = append_string((uint8 *)text, text_4);
        return (int64)append_number(append_string_4, *((uint32 *)&tracked_spawn_slots + 6 * arg_2 + 4));
    case 2:
        to_option_index = spawned_ped_slot_ids[arg_2];
        if (to_option_index < 0)
            return (int64)build_ped_display_name((uint8 *)text, 0, (uint64 *)(bodyguard_handles + 16LL * arg_2));
        text_3 = translate_text("Ped: ");
        append_string_3 = append_string((uint8 *)text, text_3);
        catalog_entry_name = get_catalog_entry_name(to_option_index);
        return (int64)append_string(append_string_3, catalog_entry_name);
    case 1:
        text_2 = translate_text("Prop: ");
        append_string_2 = append_string((uint8 *)text, text_2);
        catalog_entry_name = "?";
        value_1 = 40LL * arg_2;
        if (AT(uint8, spooner_catalog_items, value_1))
            catalog_entry_name = (char *)(spooner_catalog_items + value_1);
        append_string_3 = append_string_2;
        return (int64)append_string(append_string_3, catalog_entry_name);
    }
    entity = get_entity_from_handle(&((uint64 *)&spawned_ped_handles)[2 * arg_2]);
    if (entity)
        value_2 = AT(uint64, entity, 32);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2)) {
        value_3 = AT(uint64, value_2, 96);
        if (value_3) {
            for (i = 0; i != 5232; i += 16) {
                if (*(uint64 *)((char *)&data_2668f0 + i) == value_3) {
                    value_4 = *(uint16 *)((char *)&data_2668f0 + i + 14);
                    if (data_26eb50[value_4]) {
                        text_6 = translate_text("Vehicle: ");
                        append_string_6 = append_string((uint8 *)text, text_6);
                        return (int64)append_string(append_string_6, &data_26eb50[value_4]);
                    }
                }
            }
        }
    }
    text_5 = translate_text("Vehicle ");
    append_string_5 = append_string((uint8 *)text, text_5);
    return (int64)append_number(append_string_5, arg_2 + 1);
}

// ============================================================================
//  Selecting And Moving
// ============================================================================

// Finds a handle in a list of entities with saved state.
int64 find_held_entity_index(uint64 *job_entity) {
    int64 value_1, result;
    uint64 *pointer_1;

    value_1 = 0;
    pointer_1 = (uint64 *)(held_entity_states + 8);
    result = -1;
    while ((held_entity_count & ~(held_entity_count >> 31)) != value_1) {
        if (*(pointer_1 - 1) == *job_entity && *pointer_1 == job_entity[1])
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 3;
    }
    return result;
}

// Unfreezes an object, restores collision and clears its velocity.
int64 release_held_object(int64 tracked_entity_slot, int64 entity) {
    int64 result;

    result = can_control_entity(entity);
    if (!(uint32)result) {
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)tracked_entity_slot, 3, 0, 0, 0);
        call_native_int(NATIVE_SET_ENTITY_DYNAMIC, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
        return call_native_int(NATIVE_ACTIVATE_PHYSICS, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
    }
    return result;
}

// Puts an entity's original physics bound back.
int64 restore_entity_collision_bound(int64 entity, int64 arg_1) {
    int64 entity_component;

    game_401050(GAME_EAB6F10);
    entity_component = find_entity_component(entity);
    if (entity_component != 0 && arg_1 != 0 && AT(uint64, entity_component, 96) == arg_1) {
        AT(uint8, entity_component, 112) |= 1u;
        (*(void (**)(int64, int64))(*(uint64 *)arg_1 + 152LL))(arg_1, entity_component + 8);
    }
    return game_401000(GAME_EAB6F10);
}

// Returns or restores entities that were taken or moved, using their records.
int64 check_picked_up_entity_records(int64 arg_1) {
    int64 value_1, value_2, current_picked_up_entity_records, spawned_entity_slot, entity, entity_2, value_3;
    int tracked_entity_slot;
    float buffer_1[3];
    float buffer_2[4];
    uint64 *tracked_entity_slot_2;
    uint32 buffer_3[11];

    value_1 = 0;
    value_2 = 5760;
    tracked_entity_slot_2 = (uint64 *)arg_1;
    while (value_2 != 10368) {
        current_picked_up_entity_records = picked_up_entity_records;
        spawned_entity_slot = picked_up_entity_records + value_2;
        entity = get_entity_from_handle((uint64 *)(picked_up_entity_records + value_2));
        buffer_3[0] = 0;
        entity_2 = entity;
        if (!tracked_entity_slot_2) {
            if (entity) {
            LABEL_8:
                value_3 = value_1;
                capture_entity_transform(entity_2, buffer_1);
                if (get_distance_between_points(buffer_1, (float *)(current_picked_up_entity_records + value_2 + 16)) > 0.0099999998 ||
                    get_distance_between_points(buffer_2, (float *)(current_picked_up_entity_records + value_2 + 28)) > 0.1) {
                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(current_picked_up_entity_records + value_2), 8,
                                              (int64 *)(current_picked_up_entity_records + value_2 + 16), 1, 0);
                    set_entity_rotation_radians((int128 *)(current_picked_up_entity_records + value_2),
                                                (float *)(current_picked_up_entity_records + value_2 + 28));
                }
                value_1 = (uint32)(value_3 + 1);
                set_entity_state_flags(entity_2, current_picked_up_entity_records + value_2,
                                       *(uint8 *)(current_picked_up_entity_records + value_2 + 42));
                if (tracked_entity_slot_2)
                    goto LABEL_15;
                restore_entity_collision_bound(entity_2, *(uint64 *)(current_picked_up_entity_records + value_2 + 64));
            }
            tracked_entity_slot = find_tracked_entity_slot((int64 *)(current_picked_up_entity_records + value_2 + 48), buffer_3);
            if (tracked_entity_slot >= 0)
                delete_tracked_slot_entity(buffer_3[0], tracked_entity_slot);
            goto LABEL_15;
        }
        if (!is_same_handle(spawned_entity_slot, tracked_entity_slot_2))
            goto LABEL_16;
        if (entity_2)
            goto LABEL_8;
    LABEL_15:
        *(uint128 *)(current_picked_up_entity_records + value_2 + 48) = 0u;
        AT(uint128, current_picked_up_entity_records, value_2) = 0u;
    LABEL_16:
        value_2 += 72;
    }
    return (uint32)value_1;
}

// Remembers the entity and point to mark on screen.
int64 set_highlighted_entity(int128 *pointer_1, int64 *pointer_2) {
    int64 result;
    int64 *pointer_3;

    highlighted_entity_handle = *pointer_1;
    pointer_3 = &spooner_long_2cae38;
    if (pointer_2)
        pointer_3 = pointer_2;
    spooner_long_2cae20 = *pointer_3;
    spooner_int_2cae28 = *((uint32 *)pointer_3 + 2);
    spooner_long_2cae2c = spooner_long_2cae44;
    result = (uint32)highlighted_entity_info;
    spooner_int_2cae34 = highlighted_entity_info;
    return result;
}

// Computes an entity's bounds and draws a box around it.
int64 draw_entity_bounds_box(int64 entity) {
    int64 result;
    uint8 buffer_1[72];
    uint8 buffer_2[12];
    uint8 buffer_3[28];

    result = get_entity_bounds(entity, buffer_2, buffer_3);
    if ((uint32)result) {
        copy_scaled_entity_matrix(entity, buffer_1);
        return get_box_support_distance(buffer_1, buffer_2, buffer_3, &data_27e408);
    }
    return result;
}

// Switches the selection, releasing the previous one.
int64 change_selected_entity(uint64 *pointer_1) {
    int tracked_entity_slot;
    int64 result;
    uint32 buffer_1[3];

    buffer_1[0] = 0;
    tracked_entity_slot = find_tracked_entity_slot((int64 *)&selected_entity_handle, buffer_1);
    if (tracked_entity_slot >= 0)
        delete_tracked_slot_entity(buffer_1[0], tracked_entity_slot);
    *(uint64 *)&selected_entity_handle = *pointer_1;
    result = pointer_1[1];
    *((uint64 *)&selected_entity_handle + 1) = result;
    return result;
}

// Stores a message and the frame it appeared.
int64 set_editor_message(int64 text) {
    int64 result;

    editor_message_text = text;
    result = (uint32)menu_frame_counter;
    spooner_int_2cadec = menu_frame_counter;
    return result;
}

// Restores the released entity's flags and records the change for undo.
char finish_held_edit(void) {
    int64 entity, spawned_entity_state;
    uint32 current_held_edit_slot_index;
    uint64 *tracked_entity_slot;

    if (selected_spooner_list)
        tracked_entity_slot = (uint64 *)get_tracked_entity_slot(selected_spooner_list, selected_spooner_index);
    else
        tracked_entity_slot = 0;
    if (held_edit_entity != 0) {
        if (!is_spooner_edit_button_down || !is_spooner_mode_on || integrity_block_frame != 0 || tracked_entity_slot == 0 ||
            (LOW32(tracked_entity_slot) = is_same_handle(&held_edit_entity, tracked_entity_slot), !(uint32)tracked_entity_slot)) {
            entity = get_entity_from_handle(&held_edit_entity);
            spawned_entity_state = get_spawned_entity_state(held_edit_slot_index, held_edit_slot_generation, (int64 *)&held_edit_entity, 0);
            LOW8(tracked_entity_slot) = entity != 0;
            if (entity != 0 && spawned_entity_state != 0) {
                call_native_int(NATIVE_SET_ENTITY_COLLISION, &held_edit_entity, 5, AT(uint8, spawned_entity_state, 59), 1, 0);
                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &held_edit_entity, 3, AT(uint8, spawned_entity_state, 58), 0, 0);
                current_held_edit_slot_index = held_edit_slot_index;
                if (is_object_kind(held_edit_slot_index) && !AT(uint8, spawned_entity_state, 58)) {
                    release_held_object(&held_edit_entity, entity);
                    current_held_edit_slot_index = held_edit_slot_index;
                }
                capture_entity_properties(current_held_edit_slot_index, (uint32)held_edit_slot_generation, &held_edit_entity,
                                          spooner_data_2ed7c4);
                LOW32(tracked_entity_slot) = memcmp(spooner_data_2ed7a8, spooner_data_2ed7c4, 0x1Cu);
                if ((uint32)tracked_entity_slot)
                    LOW8(tracked_entity_slot) = push_undo_entry(&spooner_data_2ed780);
            }
            held_edit_entity = 0u;
        }
    }
    return (char)tracked_entity_slot;
}

// Checks by kind whether an entity can be edited now.
int64 can_entity_be_edited(int arg_1, int64 listed_entity) {
    int64 result;

    if ((arg_1 & 0xFFFFFFFD) == 1)
        return 1;
    if (arg_1 != 2) {
        if ((uint32)is_entity_vehicle(listed_entity)) {
            LOW8(result) = get_resize_refusal_text(listed_entity) == 0;
            return (uint8)result;
        }
    LABEL_8:
        LOW8(result) = 0;
        return (uint8)result;
    }
    if (!(uint32)is_ped_safe_to_use(listed_entity))
        goto LABEL_8;
    LOW8(result) = find_entity_physics_record(listed_entity, AT(uint32, listed_entity, 156)) != 0;
    return (uint8)result;
}

// Sets collision, invincibility and freeze on a grabbed entity.
int64 freeze_grabbed_entity(int64 tracked_entity_slot, uint32 arg_1) {
    bool value_1;
    int64 value_2;
    int64 result;
    uint8 *spawned_entity_state;

    spawned_entity_state = (uint8 *)get_spawned_entity_state(arg_1, selected_spooner_index, (int64 *)tracked_entity_slot, 0);
    if (spawned_entity_state) {
        spawned_entity_state[62] = 0;
        spawned_entity_state[59] = 1;
        value_1 = arg_1 == 1 && is_placement_alternate_mode != 0;
        spawned_entity_state[58] = value_1;
    }
    value_2 = 0;
    call_native_int(NATIVE_DETACH_ENTITY, (int128 *)tracked_entity_slot, 4, 1, 1, 0);
    call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)tracked_entity_slot, 5, 1, 1, 0);
    if (arg_1 == 1)
        value_2 = is_placement_alternate_mode != 0;
    result = call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)tracked_entity_slot, 3, value_2, 0, 0);
    is_spooner_selection_dirty = 1;
    return result;
}

extern Vec256 ymmword_2E3870;

// Computes where the player aims on a model and the offsets in centimetres.
void update_aim_offset_readout(int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_3, value_4, value_6;
    uint64 value_5;
    Vec128 vector_1, vector_2, vector_3;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    int128 wide_1, wide_2, wide_3;
    double atan2_approx_2;
    float *pointer_1;
    float *pointer_2;
    uint8 buffer_1[24];
    float buffer_2[5];
    float buffer_3[7];

    if ((*(uint64 *)GAME_EAB6FE8) > 1u || is_game_input_blocked || (game_blocking_state_flags & 0xC) != 0)
        return;
    get_camera_view_matrix(buffer_1, (*(uint64 *)GAME_EAB6FE8), 0.0);
    value_1 = AT(uint64, arg_1, 56);
    if ((uint32)is_valid_pointer(value_1)) {
        if (value_1 == *(uint64 *)&ymmword_2E3870.m256_f32[4])
            value_2 = *(uint64 *)&ymmword_2E3870.m256_f32[6];
        else
            value_2 = AT(uint64, value_1, 8);
    } else {
        value_2 = 0;
    }
    if ((uint32)is_valid_pointer(value_2))
        value_3 = AT(uint64, value_2, 32);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        pointer_1 = (float *)(value_3 + 48);
        pointer_2 = (float *)(value_3 + 32);
        value_4 = 0;
        value_5 = 0;
        while (value_4 != 3) {
            vector_1 = (Vec128)LOW32(pointer_1[value_4]);
            if (vector_1.m128_f32[0] < -500.0)
                return;
            vector_2 = (Vec128)LOW32(pointer_1[value_4 - 4]);
            if (vector_2.m128_f32[0] > 500.0 || vector_2.m128_f32[0] < vector_1.m128_f32[0])
                return;
            vector_3 = (Vec128) * (uint32 *)(arg_1 + 1 * value_4 + 72);
            amount_1 = (float)((float)(vector_2.m128_f32[0] - vector_1.m128_f32[0]) * (float)aim_offset_vertical_percent) + 0.5;
            if (arg_2) {
                if (*(uint32 *)((char *)&long_2ed860 + value_4 * 4) != (int)amount_1) {
                    *(uint32 *)((char *)&long_2ed860 + value_4 * 4) = (int)amount_1;
                    ++game_native_call_count;
                }
            }
            ++value_4;
            *(float *)&value_5 =
                (float)(vector_3.m128_f32[0] * v_blendvps(vector_1, vector_2, v_cmpltss(vector_3, (Vec128)0LL)).m128_f32[0]) +
                *(float *)&value_5;
        }
        if (arg_2) {
            if (!is_spooner_mode_on)
                draw_selection_box(buffer_1, arg_1, pointer_1, pointer_2, 2u, 2);
            return;
        }
    } else {
        if (arg_2)
            return;
        value_5 = 0;
    }
    if (!is_spooner_edit_button_down)
        return;
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    value_6 = 0;
    while (value_6 != 3) {
        amount_2 = (float)(*(&amount_6 + value_6) * (float)((float)aim_offset_side_percent / -100.0)) + buffer_2[value_6];
        *(&amount_8 + value_6++) = amount_2;
        if (AS_FLOAT(LOW32(amount_2) & 0x7FFFFFFF) >= 100000.0)
            return;
    }
    amount_3 = amount_8;
    if (int_2ed86c) {
        wide_3 = wide_1;
        *(uint128 *)buffer_3 = value_5;
        amount_13 = amount_8;
        wide_2 = 0u;
        amount_11 = amount_10;
        amount_14 = amount_9;
        amount_12 = amount_10 + 5.0;
        if ((uint32)get_ground_height_at(&wide_2, AS_DOUBLE((uint64)LOW32(amount_8)), AS_DOUBLE((uint64)LOW32(amount_9)),
                                         amount_10 + 5.0) != 2 ||
            *(float *)&wide_2 < (float)(amount_11 + -25.0) || amount_12 < *(float *)&wide_2 ||
            AS_FLOAT(wide_3 & LOW32(buffer_3[0])) >= 500.0) {
            return;
        }
        amount_4 = *(float *)&wide_2 - buffer_3[0];
        amount_3 = amount_13;
        amount_5 = amount_14;
    } else {
        amount_5 = amount_9;
        amount_4 = amount_10;
    }
    int_2ed6a0 = (int)(float)(amount_3 * 100.0) - int_2ed694;
    int_2ed6a4 = (int)(float)(amount_5 * 100.0) - int_2ed698;
    aim_offset_readout_value = int_2ed870 + (int)(float)(amount_4 * 100.0) - aim_offset_base_value;
    if (is_aim_offset_readout_on && (float)((float)(amount_6 * amount_6) + (float)(amount_7 * amount_7)) > 0.000099999997) {
        atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, amount_6), AS(vec_f4, AS_DOUBLE(LOW32(amount_7) ^ 0x8000000080000000LL))));
        int_2ed6c8 = (int)(float)(*(float *)&atan2_approx_2 * 57.29578);
    }
}

// Removes or hides any entity, refusing when it is needed.
int64 remove_world_entity(int64 listed_entity, int128 *pointer_1, int64 arg_1, int64 arg_2) {
    int tracked_entity_slot, value_1, removal_block_reason;
    int64 entity, entity_2, value_4, value_5, entity_3, entity_4;
    uint32 value_2, value_6, value_7;
    bool value_3;
    int128 wide_1, wide_2, wide_3, job_entity;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint8 *text;
    char *text_2;
    uint8 *text_3;
    float *pointer_2;
    uint8 *entity_display_name;
    const char *text_4;
    uint128 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    tracked_entity_slot = arg_2;
    value_1 = arg_1;
    job_entity = *pointer_1;
    memset(&vector_1, 0, sizeof(vector_1));
    if ((int)arg_2 < 0) {
        removal_block_reason = get_removal_block_reason(listed_entity, &job_entity);
        if (removal_block_reason) {
            show_removal_block_reason(removal_block_reason);
            return 0;
        }
    }
    entity = claim_entity_for_script(listed_entity, &job_entity);
    if (!(uint32)entity) {
        text_2 = "The game has no room for it now";
    LABEL_9:
        text_3 = translate_text(text_2);
        show_refusal_message(text_3);
        return 0;
    }
    if (value_1 == 2) {
        entity = get_ped_vehicle(&job_entity, &vector_1);
        value_2 = 0;
        if (entity) {
            text = translate_text("It sits in a vehicle: delete the vehicle");
            show_refusal_message(text);
            return value_2;
        }
        goto LABEL_15;
    }
    if (value_1 != 4) {
        LOW8(value_2) = 0;
        goto LABEL_15;
    }
    entity = are_vehicle_seats_clear(listed_entity);
    LOW8(value_2) = 1;
    if (!(uint32)entity) {
        text_2 = "Somebody you need sits in it";
        goto LABEL_9;
    }
LABEL_15:
    value_7 = value_1;
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    wide_3 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    memset(&vector_2, 0, sizeof(vector_2));
    if (tracked_entity_slot >= 0 && (entity = get_spawned_entity_state(value_1, tracked_entity_slot, (int64 *)&job_entity, 0)) != 0) {
        value_3 = AT(uint8, entity, 62) == 0;
        entity_3 = entity;
        entity_4 = 0;
        if (!value_3)
            call_native_int(NATIVE_DETACH_ENTITY, &job_entity, 4, 1, 1, 0);
    } else {
        LOW8(entity) = 1;
        entity_3 = 0;
        entity_4 = entity;
    }
    pointer_2 = &vector_2.m256_f32[6];
    capture_entity_transform(listed_entity, (int64)&vector_2.m256_f32[6]);
    wide_2 = job_entity;
    *(uint64 *)&vector_2.m256_f32[4] = get_model_hash_by_handle(&job_entity);
    entity_display_name = get_entity_display_name(listed_entity, value_7, tracked_entity_slot);
    copy_object_short_name((int64)&vector_3.m256_f32[4] + 1, entity_display_name);
    if (!(uint8)entity_4) {
        entity_2 = entity_3;
        LOW8(entity_2) = 16 * (AT(uint8, entity_3, 65) != 0);
        BYTE2(buffer_1[0]) |= entity_2 | (uint8)(8 * AT(uint8, entity_3, 61));
    }
    value_6 = value_7;
    if (value_7 == 1) {
        LOW8(vector_3.m256_f32[3]) = 6;
        BYTE2(vector_3.m256_f32[3]) = tracked_entity_slot >= 0;
        if (tracked_entity_slot >= 0)
            pointer_2 = (float *)(picked_up_entity_records + 72LL * (uint32)tracked_entity_slot + 16);
        wide_1 = AT(uint128, pointer_2, 3);
        *(uint128 *)((char *)buffer_1 + 4) = *(uint128 *)pointer_2;
        buffer_1[1] = wide_1;
        if (!(uint32)remove_and_record_entity(listed_entity, &job_entity, tracked_entity_slot, (int64)buffer_1 + 4))
            return 0;
        push_undo_entry(&wide_2);
        goto LABEL_31;
    }
    if (tracked_entity_slot >= 0)
        clear_tracked_slot(value_7, tracked_entity_slot);
    if (value_6 != 2) {
    LABEL_31:
        if ((uint8)value_2)
            remove_entity_from_world(listed_entity);
        goto LABEL_33;
    }
    get_ped_vehicle_entity(listed_entity);
LABEL_33:
    text_4 = "(for good)";
    if (value_6 == 1)
        text_4 = "(hidden)";
    write_log_line("spm remove %s '%s'", text_4, (char *)&vector_3.m256_f32[4] + 1, entity_2, value_4, value_5,
                   *(uint128 *)vector_1.m256_f32, *(uint128 *)&vector_1.m256_f32[4]);
    return 1;
}

// Asks the game for control of an entity and checks the handle.
int64 claim_entity_for_script(int64 listed_entity, uint128 *job_entity) {
    int64 game_global_pointer, game_global_pointer_2;

    game_global_pointer = read_game_global_pointer(GAME_EB58108);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA3A6C0);
    game_C962F0(listed_entity, job_entity, 0);
    if (*job_entity == 0 && game_global_pointer != 0 && game_global_pointer_2 != 0 &&
        (uint32)(AT(uint32, game_global_pointer, 16) + 64) < AT(uint32, game_global_pointer, 12) &&
        (uint32)(AT(uint32, game_global_pointer_2, 16) + 64) < AT(uint32, game_global_pointer_2, 12)) {
        game_C962F0(listed_entity, job_entity, 2);
    }
    return get_entity_from_handle(job_entity) == listed_entity;
}

// Records a removal and then removes the entity.
int64 remove_and_record_entity(int64 entity, int64 tracked_entity_slot, int tracked_entity_slot_2, int64 arg_1) {
    uint32 value_1;
    int64 spawned_entity_state;

    value_1 = 0;
    if (tracked_entity_slot_2 < 0)
        spawned_entity_state = 0;
    else
        spawned_entity_state = get_spawned_entity_state(1, tracked_entity_slot_2, (int64 *)tracked_entity_slot, 0);
    if (record_removed_entity(entity, (uint64 *)tracked_entity_slot, (uint128 *)arg_1)) {
        if (tracked_entity_slot_2 < 0) {
            return 1;
        } else {
            reset_entity_modifications(entity, tracked_entity_slot, spawned_entity_state);
            value_1 = 1;
            clear_tracked_slot(1u, tracked_entity_slot_2);
        }
    }
    return value_1;
}

// Takes space from a 192 KB temporary buffer.
int64 alloc_bound_scratch(int arg_1) {
    int64 value_1;
    uint32 value_2, value_3;

    value_1 = long_2ed840[int_2ed850];
    if (!value_1)
        return 0;
    value_2 = (arg_1 + 15) & 0x1FFFFF0;
    value_3 = value_2 + bound_scratch_used_bytes;
    if (value_2 + bound_scratch_used_bytes > 0x30000)
        return 0;
    bound_scratch_used_bytes += value_2;
    return value_3 + value_1 - value_2;
}

// Probably: copies a collision shape and scales its size.
Vec128 *clone_scaled_bound(int64 arg_1, uint32 arg_2, vec_f4 vector_1_in, double amount_1, double amount_2, double amount_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint8 value_1;
    uint64 value_2, value_4, value_6, value_8, value_27;
    int64 value_3, i, value_5, bound_scratch_3, bound_scratch_4, value_12, value_13, value_14, value_15, value_16, value_19, value_20,
        value_21, value_22;
    int64 bound_scratch_8, value_23, value_26, value_28, value_29;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    bool value_7;
    char value_9;
    int value_10, value_17, value_25;
    uint32 value_11, value_18, value_24;
    float amount_4;
    Vec128 *bound_scratch;
    Vec128 *bound_scratch_2;
    char *text_1;
    uint8 *pointer_1;
    char *text_2;
    uint128 *bound_scratch_5;
    Vec128 *clone_scaled_bound_2;
    int128 *pointer_2;
    uint128 *clone_scaled_bound_tree_2;
    uint128 *bound_scratch_6;
    uint128 *bound_scratch_7;
    int128 *pointer_3;
    char *text_3;
    char *text_4;
    Vec256 *bound_scratch_9;

    value_1 = AT(uint8, arg_1, 16);
    if (arg_2 >= 5 || value_1 >= 0xFu)
        return 0;
    value_2 = value_1;
    value_3 = 5248;
    if (_bittest64(&value_3, value_2) | ((uint8)value_2 == 11))
        return 0;
    vector_6 = vector_1;
    value_4 = spooner_data_279890[value_2];
    bound_scratch = (Vec128 *)alloc_bound_scratch(spooner_data_279890[value_2]);
    if (!bound_scratch)
        return 0;
    bound_scratch_2 = bound_scratch;
    memcpy(bound_scratch, (char *)arg_1, value_4);
    ((void (*)())scale_vector_in_place)(&bound_scratch_2[2], vector_1.m128_f32[0], amount_1, amount_2, amount_3);
    ((void (*)())scale_vector_in_place)(&bound_scratch_2[3], vector_1.m128_f32[0], amount_1, amount_2, amount_3);
    ((void (*)())scale_vector_in_place)(&bound_scratch_2[4], vector_1.m128_f32[0], amount_1, amount_2, amount_3);
    ((void (*)())scale_vector_in_place)(&bound_scratch_2[5], vector_1.m128_f32[0], amount_1, amount_2, amount_3);
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * vector_1.m128_f32[0];
    bound_scratch_2[1].m128_f32[1] = vector_1.m128_f32[0] * bound_scratch_2[1].m128_f32[1];
    bound_scratch_2[2].m128_f32[3] = vector_1.m128_f32[0] * bound_scratch_2[2].m128_f32[3];
    vector_3 = vector_2;
    vector_3.m128_f32[1] = vector_1.m128_f32[0] * (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]);
    vector_4 = v_mulps(v_shufps(vector_3, vector_3, 64), bound_scratch_2[6]);
    bound_scratch_2[6] = vector_4;
    bound_scratch_2[3].m128_i32[3] = 0x40000000;
    if (value_2 == 2 || (uint32)value_2 == 14) {
        vector_5.m128_i32[0] = vector_1.m128_i32[0];
        vector_5.m128_i32[1] = vector_1.m128_i32[0];
        vector_5.m128_i32[2] = vector_1.m128_i32[0];
        vector_5.m128_i32[3] = vector_1.m128_i32[0];
        bound_scratch_2[7].m128_u64[0] = v_mulps(vector_5, (Vec128)bound_scratch_2[7].m128_u64[0]).m128_u64[0];
        bound_scratch_2[7].m128_f32[2] = vector_1.m128_f32[0] * bound_scratch_2[7].m128_f32[2];
        return bound_scratch_2;
    }
    if ((uint32)value_2 == 13) {
        for (i = 7; i != 15; ++i) {
            ((void (*)())scale_vector_in_place)(&bound_scratch_2[i], vector_1.m128_f32[0], *(double *)vector_4.m128_u64,
                                                *(double *)vector_2.m128_u64, amount_3);
            vector_1.m128_i32[0] = vector_6.m128_i32[0];
        }
        return bound_scratch_2;
    }
    if ((value_2 & 0xE) == 4) {
        ((void (*)())scale_vector_in_place)(&bound_scratch_2[9], vector_1.m128_f32[0], *(double *)vector_4.m128_u64,
                                            *(double *)vector_2.m128_u64, amount_3);
        ((void (*)())scale_vector_in_place)(&bound_scratch_2[10], vector_1.m128_f32[0], *(double *)vector_4.m128_u64,
                                            *(double *)vector_2.m128_u64, amount_3);
        value_6 = AT(uint32, arg_1, 212);
        if (value_6 <= 0xF4240) {
            text_1 = *(char **)(arg_1 + 136);
            value_7 = 1;
            value_8 = 0;
            pointer_1 = text_1 + 3;
            while (value_7 && text_1 && value_8 < value_6) {
                value_9 = *pointer_1 & 7;
                ++value_8;
                pointer_1 += 16;
                value_7 = (uint8)(value_9 - 3) < 0xFEu && value_9 != 4;
            }
            if (value_7) {
            LABEL_33:
                if ((uint32)value_2 != 5)
                    return bound_scratch_2;
                pointer_2 = *(int128 **)(arg_1 + 304);
                if (!pointer_2)
                    return bound_scratch_2;
                clone_scaled_bound_tree_2 = clone_scaled_bound_tree(pointer_2, vector_1.m128_f32[0]);
                bound_scratch_2[19].m128_u64[0] = (uint64)clone_scaled_bound_tree_2;
            LABEL_47:
                if (!clone_scaled_bound_tree_2)
                    return 0;
                return bound_scratch_2;
            }
            value_29 = AT(uint32, arg_1, 212);
            value_24 = 16 * value_6;
            bound_scratch_6 = (uint128 *)alloc_bound_scratch(16 * (int)value_6);
            if (bound_scratch_6) {
                bound_scratch_7 = bound_scratch_6;
                memcpy(bound_scratch_6, text_1, value_24);
                value_16 = 0;
                bound_scratch_2[8].m128_u64[1] = (uint64)bound_scratch_7;
                value_17 = 22;
                while (value_29 != value_16) {
                    value_18 = BYTE3(bound_scratch_7[value_16]) & 7;
                    if (value_18 <= 4 && _bittest(&value_17, value_18))
                        *((float *)&bound_scratch_7[value_16] + 1) = vector_1.m128_f32[0] * *((float *)&bound_scratch_7[value_16] + 1);
                    ++value_16;
                }
                goto LABEL_33;
            }
        }
        return 0;
    }
    if ((uint32)value_2 != 6)
        return bound_scratch_2;
    value_10 = AT(uint16, arg_1, 152);
    text_2 = *(char **)(arg_1 + 120);
    value_20 = AT(uint16, arg_1, 154);
    value_21 = AT(uint64, arg_1, 112);
    if (AT(uint16, arg_1, 154) > (uint16)value_10 || value_21 == 0 || text_2 == 0)
        return 0;
    text_3 = text_2;
    text_4 = *(char **)(arg_1 + 128);
    value_27 = (uint32)(8 * value_10);
    bound_scratch_3 = alloc_bound_scratch(8 * value_10);
    value_25 = value_10;
    value_11 = value_10 << 6;
    bound_scratch_9 = (Vec256 *)bound_scratch_3;
    bound_scratch_4 = alloc_bound_scratch(value_11 << (text_2 != text_4));
    value_5 = 0;
    if (bound_scratch_9 && bound_scratch_4) {
        bound_scratch_5 = (uint128 *)bound_scratch_4;
        bound_scratch_8 = bound_scratch_4;
        memset(bound_scratch_9, 0, value_27);
        memcpy(bound_scratch_5, text_2, value_11);
        if (text_2 != text_4)
            memcpy((uint128 *)(bound_scratch_8 + value_11), text_4, value_11);
        value_22 = value_11;
        value_12 = bound_scratch_8 + 48;
        value_5 = 0;
        value_13 = 0;
        value_26 = (uint32)(value_25 << 6);
        while (1) {
            amount_4 = vector_6.m128_f32[0];
            if (value_20 == value_13)
                break;
            value_14 = *(uint64 *)(value_21 + 8 * value_13);
            if (value_14) {
                value_23 = value_12;
                value_15 = value_13;
                clone_scaled_bound_2 = clone_scaled_bound(value_14, arg_2 + 1, AS(vec_f4, vector_6), *(double *)vector_4.m128_u64,
                                                          *(double *)vector_2.m128_u64, amount_3);
                amount_4 = vector_6.m128_f32[0];
                value_13 = value_15;
                bound_scratch_9->m256i_i64[value_15] = (int64)clone_scaled_bound_2;
                value_12 = value_23;
                if (!clone_scaled_bound_2)
                    return (Vec128 *)value_5;
            }
            value_28 = value_13;
            ((void (*)())scale_vector_in_place)(value_12, amount_4, *(double *)vector_4.m128_u64, *(double *)vector_2.m128_u64, amount_3);
            if (text_3 != text_4)
                ((void (*)())scale_vector_in_place)(value_12 + value_26, vector_6.m128_f32[0], *(double *)vector_4.m128_u64,
                                                    *(double *)vector_2.m128_u64, amount_3);
            value_12 += 64;
            value_13 = value_28 + 1;
        }
        value_19 = 0;
        bound_scratch_2[7].m128_u64[0] = (uint64)bound_scratch_9;
        if (text_3 != text_4)
            value_19 = value_22;
        bound_scratch_2[7].m128_u64[1] = bound_scratch_8;
        bound_scratch_2[8].m128_u64[0] = value_19 + bound_scratch_8;
        bound_scratch_2[9].m128_i8[12] = bound_scratch_2[9].m128_i8[12] & 0xF4 | 8;
        pointer_3 = *(int128 **)(arg_1 + 160);
        if (!pointer_3)
            return bound_scratch_2;
        clone_scaled_bound_tree_2 = clone_scaled_bound_tree(pointer_3, vector_6.m128_f32[0]);
        bound_scratch_2[10].m128_u64[0] = (uint64)clone_scaled_bound_tree_2;
        goto LABEL_47;
    }
    return (Vec128 *)value_5;
}

// Probably: copies a shape's child data block and scales its vectors.
uint128 *clone_scaled_bound_tree(int128 *pointer_1, float amount_1) {
    int64 bound_scratch;
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    char *text_1;
    uint128 *bound_scratch_2;
    uint128 *bound_scratch_3;

    bound_scratch = alloc_bound_scratch(112);
    value_1 = *((uint32 *)pointer_1 + 23);
    text_1 = (char *)*((uint64 *)pointer_1 + 10);
    bound_scratch_2 = (uint128 *)bound_scratch;
    if ((uint32)(value_1 - 1) < 0xFFFF && text_1 != 0)
        bound_scratch_3 = (uint128 *)alloc_bound_scratch(16 * value_1);
    else
        bound_scratch_3 = 0;
    if (!bound_scratch_2 || bound_scratch_3 == 0 && text_1 != 0 && value_1 > 0)
        return 0;
    wide_2 = pointer_1[1];
    wide_1 = *pointer_1;
    wide_4 = pointer_1[3];
    wide_3 = pointer_1[2];
    wide_6 = pointer_1[5];
    wide_5 = pointer_1[4];
    wide_7 = pointer_1[6];
    bound_scratch_2[5] = wide_6;
    bound_scratch_2[6] = wide_7;
    bound_scratch_2[4] = wide_5;
    bound_scratch_2[5] = wide_6;
    bound_scratch_2[2] = wide_3;
    bound_scratch_2[3] = wide_4;
    *bound_scratch_2 = wide_1;
    bound_scratch_2[1] = wide_2;
    if (bound_scratch_3) {
        memcpy(bound_scratch_3, text_1, (uint32)(16 * value_1));
        *((uint64 *)bound_scratch_2 + 10) = bound_scratch_3;
    }
    ((void (*)())scale_vector_in_place)(bound_scratch_2, amount_1, *(double *)&wide_3, *(double *)&wide_5, *(double *)&wide_6);
    ((void (*)())scale_vector_in_place)(bound_scratch_2 + 1, amount_1, *(double *)&wide_3, *(double *)&wide_5, *(double *)&wide_6);
    ((void (*)())scale_vector_in_place)(bound_scratch_2 + 2, amount_1, *(double *)&wide_3, *(double *)&wide_5, *(double *)&wide_6);
    ((void (*)())scale_vector_in_place)(bound_scratch_2 + 3, 1.0 / amount_1, *(double *)&wide_3, *(double *)&wide_5, *(double *)&wide_6);
    ((void (*)())scale_vector_in_place)(bound_scratch_2 + 4, amount_1, *(double *)&wide_3, *(double *)&wide_5, *(double *)&wide_6);
    return bound_scratch_2;
}

// Ends the move mode, logging the final position and recording undo.
int64 finish_placing_entity(void) {
    int64 spawned_entity_state, value_1, value_2, result;
    char current_placement_option_bits;
    int value_3, value_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    int64 *current_edited_entity_original_state;
    const char *text;
    uint8 buffer_1[28];

    spawned_entity_state = get_spawned_entity_state(edited_entity_list, edited_entity_index, (int64 *)&edited_entity_handle, 0);
    if (HIGH32(placement_alpha_and_step)) {
        amount_5 = *(float *)&placement_position_z + *(float *)&held_object_height_offset;
        set_held_object_size((int)(float)(*(float *)&placement_zoom_value + 0.5));
        *(float *)&placement_position_z = amount_5 - *(float *)&held_object_height_offset;
    }
    if (spawned_entity_state)
        current_placement_option_bits = placement_option_bits & 0xFD | (2 * AT(uint8, spawned_entity_state, 59));
    else
        current_placement_option_bits = placement_option_bits;
    compose_placement_state(buffer_1, current_placement_option_bits);
    value_1 = (uint32) * (int16 *)&buffer_1[24];
    value_2 = 0;
    value_3 = is_edit_of_spawned_copy == 0 && *(uint16 *)&buffer_1[24] == (uint16)edited_entity_original_flags;
    while (value_2 != 3) {
        amount_1 = *(float *)&buffer_1[4 * value_2];
        amount_2 = *((float *)&edited_entity_handle + value_2 + 48);
        value_4 = 0;
        if ((float)(amount_1 - amount_2) < 0.0099999998 && (float)(amount_2 - amount_1) < 0.0099999998) {
            amount_3 = *(float *)&buffer_1[4 * value_2 + 12];
            amount_4 = *((float *)&edited_entity_handle + value_2 + 51);
            if ((float)(amount_3 - amount_4) < 0.5) {
                if ((float)(amount_4 - amount_3) >= 0.5)
                    value_3 = 0;
                value_4 = value_3;
            }
        }
        ++value_2;
        value_3 = value_4;
    }
    current_edited_entity_original_state = &edited_entity_original_state;
    if (!value_3)
        current_edited_entity_original_state = (int64 *)buffer_1;
    apply_entity_state(edited_entity_list, edited_entity_index, current_edited_entity_original_state);
    if (!value_3) {
        spooner_byte_2e39b4 = (is_edit_of_spawned_copy == 0) + 1;
        spooner_block_2e397c = *(uint128 *)buffer_1;
        *(int128 *)((char *)&spooner_block_2e397c + 12) = *(uint128 *)&buffer_1[12];
        push_undo_entry(&current_undo_entry);
        play_ui_sound(3);
        text = " frozen";
        if ((buffer_1[26] & 1) == 0)
            text = (const char *)&data_265828;
        write_log_line("spm put at %d %d %d rot %d %d %d size %d up %d%s", (uint32)(int)*(float *)buffer_1,
                       (uint32)(int)*(float *)&buffer_1[4], (uint32)(int)*(float *)&buffer_1[8], (uint32)(int)*(float *)&buffer_1[12],
                       (uint32)(int)*(float *)&buffer_1[16], (uint32)(int)*(float *)&buffer_1[20], value_1,
                       (uint32)(int)(float)(*(float *)&raycast_hit_position_z * 100.0), text);
    }
    result = 0;
    memset(&edited_entity_handle, 0, 0x148u);
    return result;
}

// Checks the shown menu page's selected entity is unchanged.
int64 is_selection_still_current(void) {
    int current_selected_spooner_list;
    uint64 *tracked_entity_slot;

    if (menu_page_number == 77 || menu_page_number == 95) {
        current_selected_spooner_list = selected_spooner_list;
        if (!selected_spooner_list)
            return 0;
    } else {
        current_selected_spooner_list = selected_spooner_list;
        if (selected_spooner_list == 0 || menu_page_number != 98)
            return 0;
    }
    if (is_spooner_selection_dirty)
        return 0;
    tracked_entity_slot = (uint64 *)get_tracked_entity_slot(current_selected_spooner_list, selected_spooner_index);
    return is_same_handle(&selected_spooner_entity, tracked_entity_slot);
}

// Says why a ped cannot be moved.
int64 get_move_block_reason(int arg_1, uint64 *tracked_entity_slot) {
    uint64 buffer_1[6];

    if (arg_1 != 2)
        return 0;
    if (get_ped_vehicle((int128 *)tracked_entity_slot, buffer_1))
        return (int64)translate_text("It sits in a vehicle: move the vehicle");
    if ((int)call_native_with_arguments(NATIVE_GET_PED_HEALTH_STATE, 2u, *tracked_entity_slot, tracked_entity_slot[1], 0, 0) >= 5)
        return (int64)translate_text("It is dead");
    else
        return 0;
}

// Searches three game pools for the entity along the aim line.
int64 find_aimed_entity(float *pointer_1, float *pointer_2, int64 arg_1, int64 entity, float amount_1) {
    int64 entity_2, value_1, game_global_pointer, value_2, entity_3, value_3, value_4, value_6, value_11, value_12, value_13, value_16,
        value_17, value_18;
    int64 value_19, entity_4, value_20, value_21, value_22;
    bool value_5, value_7, value_9, value_23;
    int is_valid, is_valid_2;
    uint64 value_8, value_10, value_14, value_15;
    float dot_product_3d_2, amount_2, amount_3, amount_4, amount_5, amount_6;
    Vec128 vector_1;
    char buffer_1[48];
    float *pointer_3;
    float *pointer_4;

    entity_2 = entity;
    value_1 = 0;
    amount_6 = amount_1;
    pointer_3 = pointer_2;
    pointer_4 = pointer_1;
    value_18 = arg_1;
    value_21 = arg_1;
    entity_4 = entity;
    while (value_1 != 3) {
        game_global_pointer = read_game_global_pointer(spooner_data_222620[value_1]);
        if (game_global_pointer) {
            value_2 = AT(uint32, game_global_pointer, 12);
            entity_3 = *(uint64 *)game_global_pointer;
            value_3 = AT(uint64, game_global_pointer, 32);
            value_4 = AT(uint32, game_global_pointer, 8);
            value_22 = value_2;
            value_19 = value_4;
        } else {
            value_22 = 0;
            entity_3 = 0;
            value_3 = 0;
            value_19 = 0;
        }
        value_5 = value_18 == 0;
        is_valid = is_valid_pointer(entity_3);
        value_6 = value_1 + 2;
        value_7 = value_1 == 2;
        value_17 = value_1;
        value_8 = (uint32)value_22;
        is_valid_2 = is_valid;
        value_16 = value_6;
        value_9 = value_5 && !value_7;
        value_10 = 0;
        value_23 = !value_9;
        value_20 = value_21;
        *(float *)&value_22 = amount_6;
        while (is_valid_2) {
            if (!(uint32)is_valid_pointer(value_3) || (uint32)value_8 > 0x7FFF || value_10 >= value_8) {
                value_21 = value_20;
                amount_6 = *(float *)&value_22;
                break;
            }
            if ((~*(uint32 *)(value_3 + 4 * value_10) & 0x1FFFF) == 0 && entity_3 != entity_2 && value_16 == AT(uint8, entity_3, 48) &&
                (uint32)get_entry_low_flag(entity_3) && (uint32)is_valid_pointer(AT(uint64, entity_3, 32))) {
                value_11 = AT(uint64, entity_3, 56);
                if ((uint32)is_valid_pointer(value_11) && AT(uint32, value_11, 16) && ((AT(uint8, entity_3, 49) >> 1) & value_23) != 0 ||
                    (copy_scaled_entity_matrix(entity_3, buffer_1), vector_1 = v_subps((Vec128)value_14, (Vec128) * (uint64 *)pointer_4),
                     value_15 = vector_1.m128_u64[0], amount_5 = amount_2 - pointer_4[2], amount_3 = amount_5,
                     dot_product_3d_2 = dot_product_3d_106b1c((float *)&value_15, pointer_3), dot_product_3d_2 < -20.0)) {
                    entity_2 = entity_4;
                } else {
                    entity_2 = entity_4;
                    if (dot_product_3d_2 <= (float)(*(float *)&value_22 + 20.0) &&
                        (float)((float)((float)(amount_5 * amount_5) + (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                                               AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1]))) -
                                (float)(dot_product_3d_2 * dot_product_3d_2)) <= 400.0) {
                        if ((uint32)intersect_ray_with_object_box(entity_3, (uint64 *)pointer_4, pointer_3, &amount_4)) {
                            if (amount_4 < *(float *)&value_22) {
                                value_12 = AT(uint32, entity_3, 156);
                                amount_5 = amount_4;
                                value_13 = game_417710(value_12);
                                if (!value_13 || !AT(uint8, value_13, 332)) {
                                    value_20 = entity_3;
                                    *(float *)&value_22 = amount_5;
                                }
                            }
                        }
                    }
                }
            }
            entity_3 += value_19;
            ++value_10;
        }
        value_1 = value_17 + 1;
    }
    return value_21;
}

// Adopts the aimed entity into the editor, copying map objects.
int64 take_aimed_entity(int64 listed_entity, uint64 *pointer_1, double amount_1) {
    int64 value_1, value_3, current_spawn_parent_table, value_5;
    uint32 value_2, spawn_catalog_object_2;
    int tracked_entity_slot, removal_block_reason, value_4, spooner_slot, spooner_slot_2;
    int128 wide_1, job_entity;
    Vec256 vector_1;
    char *text;
    uint8 *text_2;
    uint8 *entity_display_name;
    uint128 buffer_1[7];
    char buffer_2[48];
    uint8 buffer_3[28];
    uint32 buffer_4[11];

    *(uint64 *)&job_entity = *pointer_1;
    value_1 = pointer_1[1];
    buffer_4[0] = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    *((uint64 *)&job_entity + 1) = value_1;
    value_2 = -1;
    tracked_entity_slot = -1;
    if ((uint64)job_entity | value_1)
        tracked_entity_slot = find_tracked_entity_slot((int64 *)&job_entity, buffer_4);
    if (!listed_entity || (uint8)(AT(uint8, listed_entity, 48) - 5) < 0xFDu || !(uint32)is_valid_pointer(AT(uint64, listed_entity, 32)))
        return value_2;
    if (tracked_entity_slot >= 0)
        return get_entity_record_index(buffer_4[0], tracked_entity_slot);
    removal_block_reason = get_removal_block_reason(listed_entity, &job_entity);
    if (!removal_block_reason) {
        if (last_aimed_entity != 0) {
            text = "Still loading";
        LABEL_12:
            text_2 = translate_text(text);
            show_refusal_message(text_2);
            return value_2;
        }
        if (!claim_entity_for_script(listed_entity, &job_entity)) {
            text = "The game has no room for it now";
            goto LABEL_12;
        }
        LOW8(value_3) = AT(uint8, listed_entity, 48);
        if ((uint8)value_3 == 3) {
            if (get_ped_vehicle(&job_entity, &vector_1)) {
                text = "It sits in a vehicle: move the vehicle";
                goto LABEL_12;
            }
            value_3 = AT(uint8, listed_entity, 48);
        }
        value_4 = 4;
        if ((uint8)value_3 != 2)
            value_4 = ((uint8)value_3 == 3) + 1;
        memset(buffer_2, 0, sizeof(buffer_2));
        wide_1 = 0u;
        memset(&buffer_1[1], 0, 96);
        capture_entity_transform(listed_entity, (int64)&buffer_1[2] + 8);
        buffer_1[5] = *(uint128 *)((char *)&buffer_1[3] + 4);
        *(uint128 *)((char *)&buffer_1[4] + 4) = *(uint128 *)((char *)&buffer_1[2] + 8);
        buffer_1[0] = job_entity;
        *(uint64 *)&buffer_1[2] = get_model_hash_by_handle(&job_entity);
        entity_display_name = get_entity_display_name(listed_entity, value_4, -1);
        copy_object_short_name((int64)&buffer_2[1], entity_display_name);
        if (value_4 == 1 && !(uint32)can_control_entity(listed_entity)) {
            *(uint128 *)&buffer_3[12] = *(uint128 *)((char *)&buffer_1[3] + 4);
            *(uint128 *)buffer_3 = *(uint128 *)((char *)&buffer_1[2] + 8);
            buffer_3[26] = 7;
            if (find_free_removed_slot()) {
                spawn_catalog_object_2 = spawn_catalog_object(*(int64 *)&buffer_1[2], buffer_3, (int64)&buffer_2[1], 0, 4);
                if (spawn_catalog_object_2) {
                    current_spawn_parent_table = spawn_parent_table;
                    value_5 = 216LL * spawn_catalog_object_2;
                    *(uint64 *)&last_aimed_entity = job_entity;
                    *(uint64 *)(spawn_parent_table + value_5 - 16) = job_entity;
                    *((uint64 *)&last_aimed_entity + 1) = *((uint64 *)&job_entity + 1);
                    *(uint64 *)(current_spawn_parent_table + value_5 - 8) = *((uint64 *)&job_entity + 1);
                    write_log_line("spm take '%s': the map's, a copy of ours", &buffer_2[1]);
                    return (uint32)-2;
                }
            }
        } else {
            spooner_slot = claim_spooner_slot_for_object(value_4, &job_entity, (uint128 *)((char *)&buffer_1[2] + 8), (int64)&buffer_2[1]);
            if (spooner_slot >= 0) {
                spooner_slot_2 = spooner_slot;
                BYTE12(wide_1) = 4;
                push_undo_entry(buffer_1);
                write_log_line("spm take '%s' %d/%d", &buffer_2[1], value_4, spooner_slot_2);
                return (uint32)get_entity_record_index(value_4, spooner_slot_2);
            }
        }
        return value_2;
    }
    show_removal_block_reason(removal_block_reason);
    return value_2;
}

// Draws the box around a highlighted entity.
int64 draw_entity_highlight(int64 text, int128 *pointer_1, int arg_1, int64 listed_entity, uint32 arg_2) {
    int value_1;
    int64 result;
    float buffer_1[3];
    float buffer_2[9];

    if (arg_2 - 5 <= 0xFFFFFFFD && !is_menu_open) {
        block_2ed3e0 = *pointer_1;
        value_1 = 1;
        if (arg_1 != 3)
            value_1 = arg_1;
        int_2ed3f0 = value_1;
    }
    result = get_entity_bounds(listed_entity, buffer_1, buffer_2);
    if ((uint32)result)
        return draw_selection_box(text, listed_entity, buffer_1, buffer_2, arg_2, 4);
    return result;
}

// Stores the chosen object's group and index and resets the Spooner page state.
int64 select_spooner_object(int arg_1, int arg_2) {
    int64 result;

    int_2ed6ac = 0;
    result = 0;
    is_spooner_selection_dirty = 1;
    byte_2ed6bc = 0;
    selected_object_page_flag = 0;
    has_selection_extra_rows = 0;
    selected_spooner_list = arg_1;
    selected_spooner_index = arg_2;
    return result;
}

// Sets the held object's size percentage and scales its height offset to match.
int64 set_held_object_size(int arg_1) {
    int64 result;
    float amount_1;

    result = (uint32)edited_entity_list;
    if ((uint32)placement_alpha_and_step)
        amount_1 = (float)arg_1 / (float)(int)placement_alpha_and_step;
    else
        amount_1 = 1.0;
    if (edited_entity_list == 4)
        amount_1 = 1.0;
    *(float *)&held_object_height_offset = amount_1 * *(float *)&held_object_height_offset;
    LOW32(placement_alpha_and_step) = arg_1;
    return result;
}

// Moves a position along a surface normal so the object's box does not sink into the surface.
void push_box_out_of_surface(int64 arg_1, int64 arg_2, int64 arg_3, float *pointer_1, int64 arg_4, int arg_5) {
    Vec128 vector_1, vector_2;
    int128 wide_1, wide_2;
    float amount_1, amount_2, box_support_distance, amount_3, amount_4, amount_5;
    int64 i, value_2, value_3, value_4;
    uint64 value_1;

    vector_1 = (Vec128) * (uint32 *)pointer_1;
    value_2 = arg_3;
    value_3 = arg_2;
    *(uint32 *)value_4 = vector_1.m128_i32[0];
    wide_1 = *((uint32 *)pointer_1 + 1);
    AT(uint32, value_4, 4) = wide_1;
    amount_1 = pointer_1[2];
    AT(float, value_4, 8) = amount_1;
    if (arg_5) {
        amount_2 = amount_1;
        if (!arg_4)
            return;
    } else {
        vector_2 = vector_1;
        wide_2 = wide_1;
        amount_5 = amount_1;
        amount_2 = amount_1 - get_box_support_distance(arg_1, arg_2, arg_3, &spooner_data_2798f0);
        AT(float, value_4, 8) = amount_2;
        if (!arg_4 || AT(float, arg_4, 8) >= 0.69999999)
            return;
        amount_1 = pointer_1[2];
    }
    vector_1.m128_i32[1] = wide_1;
    value_1 = v_subps(vector_1, (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    amount_4 = amount_2 - amount_1;
    vector_2.m128_i32[0] = dot_product_3d_106b1c((float *)&value_1, (float *)arg_4);
    box_support_distance = get_box_support_distance(arg_1, value_3, value_2, arg_4);
    amount_3 = box_support_distance + vector_2.m128_f32[0];
    if (!arg_5)
        amount_3 = minf(amount_3, 0.0);
    for (i = 0; i != 3; ++i)
        *(float *)(value_4 + 4 * i) = *(float *)(value_4 + 4 * i) - (float)(amount_3 * *(float *)(arg_4 + 4 * i));
}

// Tests a ray against an object's oriented bounding box and returns the hit distance.
int64 intersect_ray_with_object_box(int64 entity, uint64 *pointer_1, int64 arg_1, uint32 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int128 wide_1, wide_2;
    int64 value_1;
    uint32 value_2;
    float dot_product_3d_2, amount_1, amount_2, amount_3, amount_4, distance_between_points;
    uint64 value_3, value_4, value_5;
    float *pointer_3;
    uint8 buffer_1[48];
    float buffer_2[3];
    float buffer_3[3];
    uint32 *pointer_4;

    pointer_3 = (float *)buffer_1;
    pointer_4 = pointer_2;
    copy_scaled_entity_matrix(entity, buffer_1);
    distance_between_points = get_distance_between_points((float *)&value_4, (float *)pointer_1);
    get_entity_bounds(entity, buffer_2, buffer_3);
    vector_1 = (Vec128)*pointer_1;
    vector_9 = (Vec128)0x4E6E6B2800000000uLL;
    amount_4 = (float)(minf(distance_between_points, 100.0) * 0.0080000004) + 0.079999998;
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    value_5 = v_subps(vector_1, (Vec128)value_4).m128_u64[0];
    vector_2 = (Vec128) * ((uint32 *)pointer_1 + 2);
    value_1 = 0;
    wide_2 = wide_1;
    amount_3 = vector_2.m128_f32[0] - amount_2;
    while (value_1 != 3) {
        vector_2.m128_f32[0] = dot_product_3d_106b1c(pointer_3, pointer_3);
        value_2 = 0;
        if (vector_2.m128_f32[0] < 0.000001)
            return value_2;
        distance_between_points = vector_2.m128_f32[0];
        vector_2.m128_f32[0] = dot_product_3d_106b1c((float *)&value_5, pointer_3);
        vector_2.m128_f32[0] = vector_2.m128_f32[0] / distance_between_points;
        vector_8 = vector_2;
        dot_product_3d_2 = dot_product_3d_106b1c((float *)arg_1, pointer_3);
        vector_2.m128_f32[0] = dot_product_3d_2 / distance_between_points;
        amount_1 = amount_4 / sqrtf(distance_between_points);
        *(float *)&value_3 = amount_1 + buffer_3[value_1];
        *((float *)&value_3 + 1) = buffer_2[value_1] - amount_1;
        vector_3.m128_i32[0] = vector_8.m128_i32[0];
        vector_3.m128_i32[1] = vector_8.m128_i32[0];
        vector_3.m128_i32[2] = vector_8.m128_i32[0];
        vector_3.m128_i32[3] = vector_8.m128_i32[0];
        vector_4 = v_subps((Vec128)value_3, vector_3);
        if (AS_FLOAT(vector_2.m128_i32[0] & wide_2) >= 0.000001) {
            vector_2.m128_i32[1] = vector_2.m128_i32[0];
            vector_2.m128_i32[2] = vector_2.m128_i32[0];
            vector_2.m128_i32[3] = vector_2.m128_i32[0];
            vector_5 = v_divps(vector_4, vector_2);
            vector_6.m128_i32[0] = vector_5.m128_i32[1];
            *(uint64 *)((char *)vector_6.m128_u64 + 4) = JOIN64(vector_5.m128_u32[3], vector_5.m128_u32[1]);
            vector_6.m128_i32[3] = vector_5.m128_i32[3];
            vector_7.m128_i32[0] = v_cmpltss(vector_5, vector_6).m128_u32[0];
            vector_7.m128_i32[1] = vector_7.m128_i32[0];
            vector_7.m128_i32[2] = vector_7.m128_i32[0];
            vector_7.m128_i32[3] = vector_7.m128_i32[0];
            vector_2 = v_blendvps(v_shufps(vector_5, vector_5, 225), vector_5, vector_7);
            vector_9 = v_blendvps(vector_9, vector_2, v_cmpltps(v_blendps(vector_9, vector_2, 2), v_blendps(vector_2, vector_9, 2)));
        } else {
            vector_2.m128_i32[1] = 0;
            vector_2.m128_u64[1] = 0;
            if (vector_4.m128_f32[1] > 0.0 || vector_4.m128_f32[0] < 0.0)
                return value_2;
        }
        ++value_1;
        pointer_3 += 4;
    }
    value_2 = 0;
    if (vector_9.m128_f32[0] > 0.0 && vector_9.m128_f32[1] >= vector_9.m128_f32[0]) {
        *pointer_4 = vector_9.m128_i32[0];
        return 1;
    }
    return value_2;
}

// Takes an existing game object into a free Spooner slot and records its state.
int64 claim_spooner_slot_for_object(uint32 arg_1, uint64 *tracked_entity_slot, int128 *pointer_1, int64 arg_2) {
    int tracked_entity_slot_2;
    uint64 i;
    int64 entity, value_1, value_2, current_picked_up_entity_records, value_3, entity_2, spawned_entity_state, entity_3,
        entity_stored_model, value_7;
    int128 wide_1;
    bool value_4, value_5;
    char value_6;
    uint8 *pointer_2;
    char *text;
    uint64 *current_spawned_ped_handles;
    const char *text_2;
    uint8 *text_3;
    int128 *pointer_3;
    char buffer_1[24];
    int128 *pointer_4;

    pointer_2 = (uint8 *)arg_2;
    if (arg_1 == 1) {
        text = "No free place: delete an object first";
        if ((int)count_occupied_spooner_slots() > 31 || !has_free_object_slot())
            goto LABEL_21;
        pointer_4 = pointer_1;
        tracked_entity_slot_2 = spooner_slot_cursor++ & 0x1F;
    LABEL_14:
        value_1 = *tracked_entity_slot;
        *(uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot_2) = value_1;
        value_2 = tracked_entity_slot[1];
        *(uint64 *)(get_tracked_entity_slot(arg_1, tracked_entity_slot_2) + 8) = value_2;
        if (arg_1 == 4) {
            object_slot_used_mask |= 1 << tracked_entity_slot_2;
        } else if (arg_1 == 1) {
            tracked_slot_used_mask |= 1 << tracked_entity_slot_2;
            copy_object_short_name(spooner_catalog_items + 40LL * (uint32)tracked_entity_slot_2, pointer_2);
        }
        goto LABEL_23;
    }
    if (arg_1 != 2) {
        value_7 = arg_2;
        pointer_4 = pointer_1;
        tracked_entity_slot_2 = -1;
        current_spawned_ped_handles = &spawned_ped_handles;
        for (i = 0; i <= 7 && tracked_entity_slot_2 < 0; ++i) {
            entity = get_entity_from_handle(current_spawned_ped_handles);
            current_spawned_ped_handles += 2;
            tracked_entity_slot_2 = entity != 0 ? -1 : i;
        }
        if (tracked_entity_slot_2 < 0) {
            text_2 = "The Spooner cannot take this one";
            if (arg_1 == 4)
                text_2 = "The Spooner holds 8 vehicles: give one back first";
            text = (char *)text_2;
            goto LABEL_21;
        }
        pointer_2 = (uint8 *)value_7;
        goto LABEL_14;
    }
    if (!(uint32)remember_ped_scale_target(tracked_entity_slot, 1)) {
        text = "The Spooner cannot take this one";
    LABEL_21:
        text_3 = translate_text(text);
        show_refusal_message(text_3);
        return (uint32)-1;
    }
    pointer_4 = pointer_1;
    tracked_entity_slot_2 = ((uint8)scale_target_ring_position - 1) & 0x1F;
LABEL_23:
    current_picked_up_entity_records = picked_up_entity_records;
    value_3 = 72LL * (int)get_entity_record_index(arg_1, tracked_entity_slot_2);
    value_7 = current_picked_up_entity_records + value_3;
    entity_2 = get_entity_from_handle(tracked_entity_slot);
    capture_entity_transform(entity_2, buffer_1);
    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot_2, tracked_entity_slot, 1);
    pointer_3 = pointer_4;
    AT(uint64, current_picked_up_entity_records, value_3) = *tracked_entity_slot;
    *(uint64 *)(current_picked_up_entity_records + value_3 + 8) = tracked_entity_slot[1];
    wide_1 = *pointer_3;
    *(uint128 *)(current_picked_up_entity_records + value_3 + 28) = *(int128 *)((char *)pointer_3 + 12);
    *(uint128 *)(current_picked_up_entity_records + value_3 + 16) = wide_1;
    if (spawned_entity_state) {
        value_4 = (value_6 & 4) != 0;
        value_5 = (value_6 & 2) != 0;
        AT(uint8, spawned_entity_state, 58) = value_6 & 1;
        AT(uint8, spawned_entity_state, 59) = value_5;
        AT(uint8, spawned_entity_state, 60) = value_4;
    }
    does_entity_need_control((int128 *)tracked_entity_slot);
    entity_3 = get_entity_from_handle(tracked_entity_slot);
    entity_stored_model = get_entity_stored_model(entity_3);
    AT(uint64, value_7, 64) = entity_stored_model;
    ++game_native_call_count;
    return (uint32)tracked_entity_slot_2;
}

// Returns the chosen speed step scaled by the slow or fast factor.
float get_spooner_move_speed(void) {
    return (float)((float)spooner_data_279940[spooner_speed_step] / 100.0) * data_244210[is_spooner_fast_move == 0];
}

// Removes a listed prop's entry from the tracked table.
int64 remove_prop_from_tracking(int arg_1, int64 arg_2) {
    int64 current_tracked_prop_list, value_1, result, current_parked_animation_list;
    uint64 value_2;

    current_tracked_prop_list = tracked_prop_list;
    value_1 = 72LL * arg_1;
    result = find_parked_animation_index(tracked_prop_list + value_1 + 8216);
    if ((int)result >= 0) {
        current_parked_animation_list = parked_animation_list;
        value_2 = (uint64)(uint32)result << 6;
        *(uint8 *)(current_tracked_prop_list + value_1 + 8284) |= *(uint8 *)(parked_animation_list + value_2 + 24) & 1;
        *(uint8 *)(current_parked_animation_list + value_2 + 24) = 0;
        return remove_parked_animation(result, (uint32)arg_2);
    }
    return result;
}

// Moves a 72 byte prop entry between the two ends of the list.
int64 move_prop_list_entry(int arg_1, int arg_2) {
    int64 current_tracked_prop_list, value_1, result, value_2, value_3, value_4, value_5, value_6, value_8;
    int current_marked_prop_count, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint8 buffer_1[28];

    current_tracked_prop_list = tracked_prop_list;
    value_1 = 72LL * arg_1;
    *(uint128 *)&buffer_1[12] = *(uint128 *)(tracked_prop_list + value_1 + 8244);
    wide_5 = *(uint128 *)(tracked_prop_list + value_1 + 8260);
    wide_4 = *(uint128 *)(tracked_prop_list + value_1 + 8216);
    *(uint128 *)buffer_1 = *(uint128 *)(tracked_prop_list + value_1 + 8232);
    result = *(uint32 *)(tracked_prop_list + value_1 + 8284);
    if (arg_2) {
        current_marked_prop_count = marked_prop_count;
        value_2 = -1;
        ++marked_prop_count;
    } else {
        value_2 = 1;
        current_marked_prop_count = tracked_prop_count - 1;
    }
    value_3 = tracked_prop_list + 8216;
    value_4 = arg_1 - (int64)current_marked_prop_count;
    value_5 = 72 * value_2 + value_1 + 8216;
    value_6 = value_1 + 8216;
    while (value_4) {
        value_4 += value_2;
        *(uint64 *)(current_tracked_prop_list + value_6 + 64) = *(uint64 *)(current_tracked_prop_list + value_5 + 64);
        wide_2 = *(uint128 *)(current_tracked_prop_list + value_5 + 16);
        wide_1 = AT(uint128, current_tracked_prop_list, value_5);
        wide_3 = *(uint128 *)(current_tracked_prop_list + value_5 + 48);
        *(uint128 *)(current_tracked_prop_list + value_6 + 32) = *(uint128 *)(current_tracked_prop_list + value_5 + 32);
        *(uint128 *)(current_tracked_prop_list + value_6 + 48) = wide_3;
        AT(uint128, current_tracked_prop_list, value_6) = wide_1;
        *(uint128 *)(current_tracked_prop_list + value_6 + 16) = wide_2;
        current_tracked_prop_list += 72 * value_2;
    }
    value_7 = 0;
    if (!arg_2)
        value_7 = -(arg_1 < marked_prop_count);
    marked_prop_count += value_7;
    value_8 = 72LL * current_marked_prop_count;
    *(uint128 *)(value_3 + value_8 + 28) = *(uint128 *)&buffer_1[12];
    *(uint128 *)(value_3 + value_8 + 44) = wide_5;
    AT(uint128, value_3, value_8) = wide_4;
    *(uint128 *)(value_3 + value_8 + 16) = *(uint128 *)buffer_1;
    *(uint64 *)(value_3 + value_8 + 60) = 0;
    *(uint32 *)(value_3 + value_8 + 68) = result;
    return result;
}

// ============================================================================
//  Attaching And Dropping
// ============================================================================

// Tells whether an entity is in a list of handles.
int64 is_entity_in_attach_list(int64 ped) {
    int64 value_1, value_2;
    uint32 value_3;
    uint64 *pointer_1;

    value_1 = 40;
    value_2 = -1;
    value_3 = 1;
    while (++value_2 < AT(int, zombie_mode_state, 12)) {
        pointer_1 = (uint64 *)(value_1 + zombie_mode_state);
        value_1 += 16;
        if (get_entity_from_handle(pointer_1) == ped)
            return value_3;
    }
    return 0;
}

// Applies a task to a target entity after checks, unless it is protected.
int64 drop_object_on_target(int128 *job_entity, int64 ped, uint32 arg_1, uint128 *pointer_1, uint32 arg_2) {
    uint32 value_1, value_7, value_8;
    int value_2;
    int128 wide_1;
    int64 value_3, value_4, value_5, value_6;
    int128 buffer_1[4];
    uint128 buffer_2[2];
    uint64 buffer_3[4];
    uint32 buffer_4[8];

    value_7 = arg_2;
    value_1 = 0;
    if (!(uint32)get_story_character_kind(ped)) {
        value_8 = arg_1;
        value_1 = -1;
        if ((uint32)is_ped_safe_to_use(ped)) {
            if (has_free_task_slots()) {
                buffer_1[0] = *job_entity;
                call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, buffer_1, 2u, buffer_4);
                value_2 = buffer_4[0];
                value_1 = 0;
                if (buffer_4[0] != 1862763509) {
                    if (!get_ped_vehicle(job_entity, buffer_3))
                        call_entity_task_native(job_entity);
                    make_ped_fearless(job_entity, ped, value_2, value_8);
                    call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *(uint64 *)job_entity,
                                               *((uint64 *)job_entity + 1), 1, 0);
                    wide_1 = *job_entity;
                    buffer_2[1] = *pointer_1;
                    buffer_2[0] = wide_1;
                    value_3 = value_7;
                    value_4 = 16;
                    value_5 = -1;
                    value_6 = 0;
                    call_native_guarded(NATIVE_TASK_COMBAT_PED, buffer_2, 8u, buffer_4);
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Probably: calls a script function on an entity when a ped has the needed object.
int64 detach_entity_from_ped(int64 tracked_entity_slot, int64 arg_1) {
    int64 result;

    result = game_897140(AT(uint32, arg_1, 156));
    if (result)
        return call_native_int(NATIVE_PLACE_OBJECT_ON_GROUND_PROPERLY, (int128 *)tracked_entity_slot, 4, 0, 0, 0);
    return result;
}

extern Vec256 ymmword_2E3810;
extern Vec256 ymmword_2E3830;
extern Vec256 ymmword_2E3850;

// Attaches an entity to a ped bone or vehicle with offsets and rotation.
int64 attach_entity_to_target(int128 *tracked_entity_slot, uint128 *pointer_1, uint32 arg_1, int arg_2, uint64 *pointer_2, int arg_3) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_1, value_6, value_8;
    int64 value_2, i, value_4, value_9, value_10, value_12, value_13;
    float amount_1, amount_2, amount_3, amount_4;
    Vec128 vector_1, vector_2;
    int64 value_3, value_11;
    Vec256 vector_3;
    uint64 value_5, value_7;
    Vec256 *pointer_3;
    Vec256 *pointer_4;
    uint128 *pointer_5;

    memset(&vector_3, 0, sizeof(vector_3));
    if (arg_1 == 0 || (uint32)(arg_2 - 1) >= 5) {
        value_2 = -1;
    } else {
        wide_1 = *pointer_1;
        pointer_5 = pointer_1;
        pointer_3 = (Vec256 *)spooner_data_272740[arg_2];
        wide_4 = 0u;
        wide_5 = 0u;
        wide_3 = wide_1;
        pointer_4 = pointer_3;
        value_1 = arg_3;
        call_native_guarded(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, &wide_3, 3u, &wide_4);
        pointer_1 = pointer_5;
        value_2 = (int)wide_4;
        arg_3 = value_1;
    }
    wide_2 = *tracked_entity_slot;
    wide_5 = *pointer_1;
    wide_4 = wide_2;
    value_4 = value_2;
    for (i = 40; i != 112; i += 8)
        *(uint64 *)((char *)&wide_4 + i) = 0;
    amount_1 = (float)*((int *)pointer_2 + 2) / 100.0;
    vector_1.m128_i32[0] = 1120403456;
    vector_1.m128_i32[1] = 1120403456;
    vector_1.m128_i32[2] = 1120403456;
    vector_1.m128_i32[3] = 1120403456;
    value_5 = v_divps(v_cvtdq2ps((Vec128)*pointer_2), vector_1).m128_u64[0];
    amount_3 = amount_1;
    value_6 = 0;
    amount_2 = (float)*((int *)pointer_2 + 5) * 0.017453292;
    vector_2.m128_i32[0] = 1016003125;
    vector_2.m128_i32[1] = 1016003125;
    vector_2.m128_i32[2] = 1016003125;
    vector_2.m128_i32[3] = 1016003125;
    value_7 = v_mulps(v_cvtdq2ps((Vec128) * (uint64 *)((char *)pointer_2 + 12)), vector_2).m128_u64[0];
    amount_4 = amount_2;
    value_8 = 0;
    value_9 = arg_1;
    value_10 = 0;
    value_3 = arg_3 != 0;
    value_11 = value_3;
    value_12 = arg_1;
    value_13 = 2;
    if (arg_3 == 0 || arg_1 != 0) {
        call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, &wide_4, 0xEu, &vector_3);
        return call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, value_3, 1, 0);
    } else {
        spooner_short_2e3800 = 96;
        *(uint128 *)ymmword_2E3810.m256_f32 = 0u;
        *(uint128 *)&ymmword_2E3810.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2E3830.m256_f32 = 0u;
        *(uint128 *)&ymmword_2E3830.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2E3850.m256_f32 = 0u;
        *(uint128 *)&ymmword_2E3850.m256_f32[4] = 0u;
        *(uint64 *)ymmword_2E3810.m256_f32 = &spooner_data_2e3790;
        *(uint128 *)&ymmword_2E3810.m256_f32[2] = *pointer_1;
        *(uint64 *)&ymmword_2E3810.m256_f32[6] = v_divps(v_cvtdq2ps((Vec128)*pointer_2), vector_1).m128_u64[0];
        ymmword_2E3830.m256_f32[0] = (float)*((int *)pointer_2 + 2) / 100.0;
        *(uint64 *)&ymmword_2E3830.m256_f32[2] = v_mulps(v_cvtdq2ps((Vec128) * (uint64 *)((char *)pointer_2 + 12)), vector_2).m128_u64[0];
        ymmword_2E3830.m256_f32[4] = (float)*((int *)pointer_2 + 5) * 0.017453292;
        *(uint128 *)&ymmword_2E3850.m256_f32[2] = spooner_block_242350;
        ymmword_2E3850.m256_f32[7] = 0.25;
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot, 3, 0, 0, 0);
        call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, 1, 1, 0);
        wide_3 = *tracked_entity_slot;
        pointer_4 = &spooner_block_2e3810;
        return call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY_PHYSICALLY, &wide_3, 3u, &vector_3);
    }
}

extern Vec256 ymmword_2F4BB0;

// Attaches one stored entity to another with a scaled offset and disables its collision.
int64 attach_carried_entity() {
    int current_carry_attach_mode, value_4;
    int64 entity, entity_2, i, value_2, value_3, value_5;
    uint32 value_1;
    Vec256 current_gun_held_entities;
    float amount_1;
    int128 wide_1;
    uint8 buffer_1[32];

    current_carry_attach_mode = carry_attach_mode;
    int_2f4bd4 = carry_attach_mode;
    entity = get_entity_from_handle(&gun_held_entities);
    entity_2 = get_entity_from_handle(&ymmword_2F4BB0.m256_f32[4]);
    value_1 = 0;
    if (entity != 0 && entity_2 != 0 && entity != entity_2 && entity != read_game_global_pointer(GAME_E0DBCB0)) {
        current_gun_held_entities = gun_held_entities;
        value_2 = -1;
        for (i = 10; i != 28; i += 2)
            *(uint64 *)&current_gun_held_entities.m256_f32[i] = 0;
        value_3 = 0;
        amount_1 = (float)current_carry_attach_mode / 100.0;
        memset(buffer_1, 0, sizeof(buffer_1));
        wide_1 = 0u;
        value_4 = 0;
        value_5 = 2;
        call_native_int(NATIVE_DETACH_ENTITY, (int128 *)&gun_held_entities, 4, 1, 1, 0);
        call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)&gun_held_entities, 5, 0, 1, 0);
        call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, &current_gun_held_entities, 0xEu, buffer_1);
        return 1;
    }
    return value_1;
}

// Follows an entity's attachments looking for two given ones.
int64 is_attached_to_listed_entity(int arg_1, int64 tracked_entity_slot, int64 tracked_entity_slot_2, int64 model_hash,
                                   int64 model_hash_2) {
    uint32 value_1, value_2;
    int64 spawned_entity_state;
    uint32 buffer_1[11];

    value_1 = 0;
    buffer_1[0] = arg_1;
    while (value_1 <= 0x47 && (int)tracked_entity_slot >= 0) {
        value_2 = 0;
        spawned_entity_state = get_spawned_entity_state(buffer_1[0], tracked_entity_slot, (int64 *)tracked_entity_slot_2, 0);
        if (!spawned_entity_state || AT(uint8, spawned_entity_state, 62) < 2u)
            return value_2;
        tracked_entity_slot_2 = spawned_entity_state + 16;
        if (is_same_handle(spawned_entity_state + 16, (uint64 *)model_hash) ||
            is_same_handle(tracked_entity_slot_2, (uint64 *)model_hash_2))
            return 1;
        LOW32(tracked_entity_slot) = find_tracked_entity_slot((int64 *)tracked_entity_slot_2, buffer_1);
        ++value_1;
    }
    return 0;
}

// ============================================================================
//  Object Properties
// ============================================================================

// Records an entity's original state in the held list and adds flags.
char hold_entity_state(uint64 *job_entity, int arg_1) {
    int held_entity_index, held_entity_index_2;
    int64 current_held_entity_states, value_1, current_held_entity_states_2, value_2;

    held_entity_index = find_held_entity_index(job_entity);
    if (held_entity_index >= 0) {
        current_held_entity_states = held_entity_states;
        held_entity_index_2 = held_entity_index;
    LABEL_3:
        value_1 = 24LL * (uint32)held_entity_index_2;
        *(uint8 *)(current_held_entity_states + value_1 + 21) |= arg_1;
        return value_1;
    }
    held_entity_index_2 = held_entity_count;
    LOW32(value_1) = 8 * (arg_1 != 2) + 40;
    if (held_entity_count < (int)value_1) {
        current_held_entity_states_2 = held_entity_states;
        ++held_entity_count;
        value_2 = 24LL * held_entity_index_2;
        AT(uint64, held_entity_states, value_2) = *job_entity;
        *(uint64 *)(current_held_entity_states_2 + value_2 + 8) = job_entity[1];
        *(uint8 *)(current_held_entity_states_2 + value_2 + 21) = 0;
        *(uint32 *)(held_entity_states + value_2 + 16) = call_native_int(NATIVE_GET_ENTITY_PROOFS, (int128 *)job_entity, 2, 0, 0, 0);
        LOW8(value_1) = call_native_int(NATIVE_GET_ENTITY_CAN_BE_DAMAGED, (int128 *)job_entity, 2, 0, 0, 0);
        current_held_entity_states = held_entity_states;
        LOW8(value_1) = value_1 & 1;
        *(uint8 *)(held_entity_states + value_2 + 20) = value_1;
        if (held_entity_index_2 >= 0)
            goto LABEL_3;
    }
    return value_1;
}

// Applies one of many entity effects, on or off, to a target.
int64 apply_toggle_to_entity(int arg_1, int128 *tracked_entity_slot, uint32 arg_2) {
    int64 result, entity, value_1, value_2, value_3, value_4, value_5, value_7, value_9, value_10, value_11;
    uint32 value_6;
    int value_8;
    int128 wide_1, wide_2, wide_3, wide_4, model_hash;
    uint8 buffer_1[12];
    uint8 buffer_2[32];
    int128 buffer_3[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = get_entity_from_handle(tracked_entity_slot);
    if (result) {
        entity = result;
        result = is_entity_vehicle(result);
        if ((uint32)result) {
            switch (arg_1) {
            case 0:
                if (arg_2)
                    call_native_int(NATIVE_SET_ENTITY_VELOCITY, tracked_entity_slot, 4, 0, 0, 0);
                value_3 = arg_2;
                value_4 = 3;
                value_5 = NATIVE_FREEZE_ENTITY_POSITION;
                goto LABEL_26;
            case 1:
                value_3 = arg_2;
                value_4 = 3;
                value_5 = NATIVE_SET_ENTITY_INVINCIBLE;
                goto LABEL_26;
            case 2:
                return set_entity_invincible(entity, tracked_entity_slot, arg_2 ^ 1);
            case 3:
                value_3 = 2LL - (arg_2 == 0);
                value_4 = 3;
                value_5 = NATIVE_SET_VEHICLE_DOORS_LOCKED;
                goto LABEL_26;
            case 4:
                return set_vehicle_doors_or_parts(tracked_entity_slot, arg_2);
            case 5:
                if (arg_2)
                    value_8 = (ped_toggle_choice == 1) + 1;
                else
                    value_8 = 0;
                return set_ped_movement_override(tracked_entity_slot, value_8);
            case 6:
                value_3 = arg_2;
                value_4 = 3;
                value_5 = NATIVE_SET_VEHICLE_SPECIAL_LIGHTS;
                goto LABEL_26;
            case 7:
                value_3 = arg_2;
                value_4 = 3;
                value_5 = NATIVE_SET_VEHICLE_ALL_LIGHTS_ON;
                goto LABEL_26;
            case 8:
                if (arg_2) {
                    value_4 = 3;
                    value_3 = -1;
                    value_5 = NATIVE_PLAY_VEHICLE_HORN_FOR_DURATION;
                    goto LABEL_26;
                }
                value_4 = 2;
                value_5 = NATIVE_STOP_VEHICLE_HORN;
                goto LABEL_38;
            case 9:
                if (arg_2) {
                    value_4 = 2;
                    value_5 = NATIVE_START_VEHICLE_ALARM;
                } else {
                    value_4 = 3;
                    value_5 = NATIVE_SET_VEHICLE_ALARM_TIME;
                }
                goto LABEL_38;
            case 10:
                result = get_vehicle_driver_ped(entity, buffer_3, value_1, value_2);
                if (!result)
                    return result;
                result = get_player_position(&model_hash, buffer_1);
                if (!(uint32)result)
                    return result;
                result = has_free_task_slots();
                if (!(uint32)result)
                    return result;
                wide_3 = *tracked_entity_slot;
                wide_2 = buffer_3[0];
                if (arg_2) {
                    wide_4 = model_hash;
                    value_9 = 1097859072;
                    value_10 = 9453847;
                    value_11 = 1086324736;
                    value_6 = 9;
                    value_7 = NATIVE_TASK_VEHICLE_GO_TO_ENTITY;
                } else {
                    *(uint64 *)&wide_4 = 1101004800;
                    *((uint64 *)&wide_4 + 1) = 1065091;
                    value_9 = 0;
                    value_6 = 7;
                    value_7 = NATIVE_TASK_VEHICLE_DRIVE_WANDER;
                }
                goto LABEL_32;
            case 13:
                result = call_native_int(NATIVE_SET_VEHICLE_GRAVITY, tracked_entity_slot, 3, arg_2 ^ 1, 0, 0);
                if (arg_2)
                    return set_entity_velocity(tracked_entity_slot, 1, 0.0, 0.0, 2.5);
                return result;
            default:
                result = arg_2 | arg_1 ^ 0xE;
                if (arg_2 | arg_1 ^ 0xE) {
                    switch (arg_1) {
                    case 16:
                        if (arg_2) {
                            value_4 = 4;
                            value_3 = 90;
                            value_5 = NATIVE_SET_ENTITY_ALPHA;
                            goto LABEL_26;
                        }
                        value_4 = 2;
                        value_5 = NATIVE_RESET_ENTITY_ALPHA;
                        break;
                    case 17:
                        value_3 = arg_2 == 0;
                        value_4 = 3;
                        value_5 = NATIVE_SET_VEHICLE_TYRES_CAN_BURST;
                        goto LABEL_26;
                    case 18:
                        result = get_player_position(buffer_3, &model_hash);
                        if ((uint32)result) {
                            wide_1 = *tracked_entity_slot;
                            wide_3 = buffer_3[0];
                            wide_2 = wide_1;
                            *(uint64 *)&wide_4 = arg_2;
                            call_native_guarded(NATIVE_SET_VEHICLE_DOORS_LOCKED_FOR_PED, &wide_2, 5u, buffer_2);
                            return call_native_int(NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER, tracked_entity_slot, 3, arg_2 == 0, 0, 0);
                        }
                        return result;
                    case 19:
                        value_3 = 1065353216;
                        if (!arg_2)
                            value_3 = 0;
                        value_4 = 3;
                        value_5 = NATIVE_SET_MUD_LEVEL_FOR_VEHICLE;
                        goto LABEL_26;
                    default:
                        return result;
                    }
                LABEL_38:
                    value_3 = 0;
                LABEL_26:
                    result = call_native_int(value_5, tracked_entity_slot, value_4, value_3, 0, 0);
                } else {
                    wide_2 = *tracked_entity_slot;
                    wide_3 = 0u;
                    value_6 = 4;
                    value_7 = NATIVE_SET_ENTITY_ANGULAR_VELOCITY;
                LABEL_32:
                    result = call_native_guarded(value_7, &wide_2, value_6, buffer_2);
                }
                break;
            }
        }
    }
    return result;
}

// Sets an entity's velocity, optionally turned from local to world space.
int64 set_entity_velocity(int128 *pointer_1, int arg_1, float amount_1, float amount_2, float amount_3) {
    int128 wide_1, wide_2;
    float amount_4, amount_5, amount_6;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    wide_2 = 0u;
    if (arg_1) {
        amount_4 = amount_3;
        amount_5 = amount_2;
        amount_6 = amount_1;
        call_native_guarded(NATIVE_ACTIVATE_PHYSICS, &wide_1, 2u, buffer_1);
        amount_1 = amount_6;
        amount_2 = amount_5;
        amount_3 = amount_4;
    }
    *(float *)&wide_2 = amount_1;
    *((float *)&wide_2 + 1) = amount_2;
    *((uint64 *)&wide_2 + 1) = LOW32(amount_3);
    return call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4u, buffer_1);
}

// Converts a rotation to degrees and sets it on an entity.
int64 set_entity_rotation_radians(int128 *tracked_entity_slot, float *pointer_1) {
    Vec128 vector_1;
    uint64 value_1;
    float amount_1;

    vector_1.m128_i32[0] = 1016003125;
    vector_1.m128_i32[1] = 1016003125;
    vector_1.m128_i32[2] = 1016003125;
    vector_1.m128_i32[3] = 1016003125;
    value_1 = v_mulps((Vec128) * (uint64 *)pointer_1, vector_1).m128_u64[0];
    amount_1 = pointer_1[2] * 0.017453292;
    return call_native_with_position(NATIVE_SET_ENTITY_ROTATION, tracked_entity_slot, 6, (int64 *)&value_1, 2, 1);
}

// Applies one of several effects, on or off, to an object.
int64 apply_toggle_to_object(int entity, uint128 *pointer_1, uint32 arg_1) {
    int64 entity_2, value_2, value_3, value_4, value_5, value_7;
    char saved_object_flags, value_6;
    uint32 value_1;
    int128 *tracked_entity_slot;
    uint128 buffer_1[2];
    uint8 buffer_2[32];
    int128 *tracked_entity_slot_2;

    entity_2 = get_entity_from_handle(pointer_1);
    saved_object_flags = get_saved_object_flags(pointer_1);
    value_1 = 0;
    if (entity_2) {
        tracked_entity_slot_2 = pointer_1;
        if (arg_1) {
            switch (entity) {
            case 0:
            LABEL_7:
                value_2 = arg_1;
                value_3 = 3;
                value_4 = NATIVE_FREEZE_ENTITY_POSITION;
                goto LABEL_21;
            case 1:
            case 5:
            case 6:
            case 7:
            case 9:
                if (!(uint32)get_collision_flag_from_state(saved_object_flags))
                    return value_1;
                release_held_object(tracked_entity_slot_2, entity_2);
                break;
            case 2:
            LABEL_8:
                set_entity_invincible(entity_2, tracked_entity_slot_2, arg_1 == 0);
                return 1;
            case 3:
            LABEL_20:
                value_3 = 4;
                value_2 = 90;
                value_4 = NATIVE_SET_ENTITY_ALPHA;
                goto LABEL_21;
            case 4:
            LABEL_14:
                value_2 = arg_1;
                value_3 = 3;
                value_4 = NATIVE_SET_ENTITY_INVINCIBLE;
                goto LABEL_21;
            case 10:
            LABEL_10:
                call_native_int(NATIVE_SET_DISABLE_BREAKING, tracked_entity_slot_2, 3, arg_1, 0, 0);
                value_4 = NATIVE_SET_DISABLE_FRAG_DAMAGE;
                tracked_entity_slot = tracked_entity_slot_2;
                value_3 = 3;
                value_2 = arg_1;
                goto LABEL_22;
            case 11:
            LABEL_9:
                value_2 = arg_1;
                value_3 = 3;
                value_4 = NATIVE_SET_OBJECT_FORCE_VEHICLES_TO_AVOID;
                goto LABEL_21;
            case 12:
            LABEL_11:
                value_2 = 1065353216;
                if (arg_1)
                    value_2 = 0;
                value_3 = 3;
                value_4 = NATIVE_SET_LIGHTS_INTENSITY_FOR_ENTITY;
            LABEL_21:
                tracked_entity_slot = tracked_entity_slot_2;
            LABEL_22:
                value_7 = 0;
            LABEL_23:
                call_native_int(value_4, tracked_entity_slot, value_3, value_2, value_7, 0);
                return 1;
            default:
                return 1;
            }
        }
        switch (entity) {
        case 0:
            goto LABEL_7;
        case 1:
            value_2 = arg_1 == 0;
            value_3 = 5;
            value_7 = 1;
            tracked_entity_slot = tracked_entity_slot_2;
            value_4 = NATIVE_SET_ENTITY_COLLISION;
            goto LABEL_23;
        case 2:
            goto LABEL_8;
        case 3:
            if (arg_1)
                goto LABEL_20;
            value_3 = 2;
            tracked_entity_slot = tracked_entity_slot_2;
            value_4 = NATIVE_RESET_ENTITY_ALPHA;
            value_2 = 0;
            goto LABEL_22;
        case 4:
            goto LABEL_14;
        case 5:
            value_5 = AT(uint64, entity_2, 56);
            if (!(uint32)is_valid_pointer(value_5))
                return value_1;
            value_6 = AT(uint8, value_5, 24);
            if (arg_1) {
                AT(uint8, value_5, 24) = value_6 | 0x40;
                value_1 = 1;
                set_entity_velocity(tracked_entity_slot_2, 1, 0.0, 0.0, 1.5);
                return value_1;
            }
            AT(uint8, value_5, 24) = value_6 & 0xBF;
            break;
        case 10:
            goto LABEL_10;
        case 11:
            goto LABEL_9;
        case 12:
            goto LABEL_11;
        default:
            if (!(arg_1 | entity ^ 6)) {
                buffer_1[0] = *tracked_entity_slot_2;
                buffer_1[1] = 0u;
                call_native_guarded(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, buffer_1, 4u, buffer_2);
            }
            return 1;
        }
        return 1;
    }
    return value_1;
}

// Returns the saved flags of a held entity.
int64 get_saved_object_flags(uint64 *pointer_1) {
    int64 current_listed_object_records, result, i;

    current_listed_object_records = listed_object_records;
    result = 0;
    for (i = 0; i < listed_saved_object_count; ++i) {
        if (*(uint64 *)current_listed_object_records == *pointer_1 && AT(uint64, current_listed_object_records, 8) == pointer_1[1])
            return AT(uint8, current_listed_object_records, 34) | 0x100u;
        current_listed_object_records += 40;
    }
    return result;
}

// Derives a small flag from saved state bits.
int64 get_collision_flag_from_state(char arg_1) {
    return (uint8)((uint8)(arg_1 & 0x20) >> 5) | ((arg_1 & 0x1E) == 0);
}

// Reads an entity's rotation and wraps it to degrees within 180.
int64 get_entity_rotation_degrees(int64 tracked_entity_slot, int64 model_hash) {
    int64 result;
    float amount_1;

    call_native_vector_result(NATIVE_GET_ENTITY_ROTATION, (int128 *)tracked_entity_slot, 2, model_hash);
    for (result = 0; result != 3; ++result) {
        amount_1 = 57.29578 * *(float *)(model_hash + 4 * result);
        if (amount_1 <= 180.0) {
            if (amount_1 < -180.0)
                amount_1 = amount_1 + 360.0;
        } else {
            amount_1 = amount_1 + -360.0;
        }
        *(float *)(model_hash + 4 * result) = amount_1;
    }
    return result;
}

// Freezes an entity while saving its flags so they can be restored.
char freeze_entity_once(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_5, value_7, value_8;
    bool value_3;
    char value_4;
    uint32 value_6;
    uint8 *pointer_1;
    uint32 *pointer_2;

    value_1 = 0;
    value_2 = (uint32)*pointer_2;
    while (1) {
        if (value_2 == value_1) {
            value_3 = 1;
            goto LABEL_7;
        }
        if (*(uint64 *)(value_7 + 8 * value_1) == arg_1)
            break;
        ++value_1;
    }
    value_3 = (uint32)value_2 <= (uint32)value_1;
LABEL_7:
    if (arg_1) {
        LOW8(value_2) = (uint32)value_2 < value_6;
        if (((uint8)value_2 & value_3) == 1) {
            LOW8(value_2) = call_native_with_arguments(NATIVE_IS_LOCKED_DOOR, 1u, arg_1, 0, 0, 0);
            if ((value_2 & 1) != 0) {
                game_401050(GAME_EAB6F10);
                pointer_1 = (uint8 *)game_23BD310(arg_1);
                if (!pointer_1 || ((pointer_1[160] | (uint8)(pointer_1[136] | pointer_1[144])) & 1) != 0) {
                    LOW8(value_2) = game_401000(GAME_EAB6F10);
                } else {
                    value_4 = pointer_1[128] & 1 | (2 * pointer_1[132]) & 2 | (2 * pointer_1[34]) & 4;
                    game_401000(GAME_EAB6F10);
                    *(uint8 *)(value_8 + (uint32)*pointer_2) = value_4;
                    value_5 = (uint32)*pointer_2;
                    *pointer_2 = value_5 + 1;
                    *(uint64 *)(value_7 + 8 * value_5) = arg_1;
                    LOW8(value_2) = call_native_with_arguments(NATIVE_REQUEST_SET_DOOR_FLAGS, 5u, arg_1, 1, 1, 0);
                }
            }
        }
    }
    return value_2;
}

// Changes only the invincible, frozen and collision flags that differ.
int64 set_entity_state_flags(int64 entity, int64 tracked_entity_slot, uint32 arg_1) {
    int64 result;
    char value_1;

    result = read_entity_state_flags(entity);
    value_1 = arg_1 ^ result;
    if ((((uint8)arg_1 ^ (uint8)result) & 2) != 0)
        result = call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)tracked_entity_slot, 5, (arg_1 >> 1) & 1, 1, 0);
    if ((value_1 & 1) != 0)
        result = call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)tracked_entity_slot, 3, arg_1 & 1, 0, 0);
    if ((value_1 & 4) != 0)
        return set_entity_invincible(entity, tracked_entity_slot, (arg_1 >> 2) & 1);
    return result;
}

extern Vec256 ymmword_2E3870;

// Undoes scale and other stored modifications of an entity.
int64 reset_entity_modifications(int64 entity, int64 tracked_entity_slot, int64 spawned_entity_state) {
    int64 result;

    if (*(uint64 *)&ymmword_2E3870.m256_f32[4]) {
        result = is_same_handle(&modified_entity_record, (uint64 *)tracked_entity_slot);
        if ((uint32)result)
            result = restore_scaled_collision();
    }
    if (AT(uint8, entity, 48) == 4) {
        release_entity_scale_slots(entity);
        result = set_matrix_scale(entity, 1.0);
    }
    if (spawned_entity_state) {
        if (AT(uint8, spawned_entity_state, 65))
            result = call_native_int(NATIVE_RESET_ENTITY_ALPHA, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
        if (AT(uint8, spawned_entity_state, 61))
            return call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)tracked_entity_slot, 3, 0, 0, 0);
    }
    return result;
}

// Packs an entity's frozen, collision and invincible bits.
int64 read_entity_state_flags(int64 entity) {
    return ((AT(uint32, entity, 52) >> 17) & 1 | AT(uint8, entity, 49) & 2) + 4 * (AT(uint32, entity, 52) & 1u);
}

// Copies an entity's matrix with its scale and position applied.
int64 copy_scaled_entity_matrix(int64 entity, int64 text) {
    int128 wide_1, wide_2, wide_3;
    int64 result, i;
    float amount_1, amount_2;
    Vec128 vector_1;

    wide_1 = AT(uint128, entity, 64);
    wide_2 = AT(uint128, entity, 80);
    wide_3 = AT(uint128, entity, 112);
    result = text;
    AT(uint128, text, 32) = AT(uint128, entity, 96);
    AT(uint128, text, 48) = wide_3;
    *(uint128 *)text = wide_1;
    AT(uint128, text, 16) = wide_2;
    amount_1 = AT(float, text, 28) + 1.0;
    amount_2 = AT(float, text, 44) + 1.0;
    for (i = 8; i != 11; ++i) {
        *(float *)(text + 4 * i - 32) = amount_1 * *(float *)(text + 4 * i - 32);
        *(float *)(text + 4 * i - 16) = amount_1 * *(float *)(text + 4 * i - 16);
        *(float *)(text + 4 * i) = amount_2 * *(float *)(text + 4 * i);
    }
    vector_1.m128_i32[0] = 1107296256;
    vector_1.m128_i32[1] = 1107296256;
    vector_1.m128_i32[2] = 1107296256;
    vector_1.m128_i32[3] = 1107296256;
    AT(uint64, text, 48) =
        v_fmadd213ps(vector_1, v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, entity, 124))), (Vec128)AT(uint64, text, 48)).m128_u64[0];
    return result;
}

// Limits a size to 10 up to 200 or 1000 percent.
int64 clamp_size_percent(int64 arg_1, int arg_2) {
    int64 result;
    bool value_1;

    if (arg_2 < 10)
        return 10;
    value_1 = !is_object_kind(arg_1);
    result = 1000;
    if (value_1)
        result = 200;
    if (arg_2 < (uint32)result)
        return (uint32)arg_2;
    return result;
}

// Applies a saved position, rotation, size and flags to an entity.
int64 apply_entity_state(uint32 arg_1, uint32 tracked_entity_slot, int64 text) {
    uint32 value_1, value_8;
    int64 spawned_entity_state, spawned_entity_state_2, entity, value_3, value_4, value_5, entity_2, result, entity_3;
    uint8 value_2;
    int is_object_kind_2;
    int value_6, vehicle_scale_percent;
    char value_7;
    int64 *tracked_entity_slot_2;
    int128 *tracked_entity_slot_3;

    value_1 = tracked_entity_slot;
    tracked_entity_slot_2 = (int64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_2, 1);
    spawned_entity_state_2 = spawned_entity_state;
    if (!spawned_entity_state || (value_7 = 1, !AT(uint8, spawned_entity_state, 62))) {
        value_7 = 0;
        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)tracked_entity_slot_2, 8, (int64 *)text, 1, 0);
        set_entity_rotation_radians((int128 *)tracked_entity_slot_2, (float *)(text + 12));
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)tracked_entity_slot_2, 3, AT(uint8, text, 26) & 1, 0, 0);
    }
    call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)tracked_entity_slot_2, 5, (AT(uint8, text, 26) >> 1) & 1, 1, 0);
    value_2 = AT(uint8, text, 26);
    if (spawned_entity_state_2) {
        if (AT(uint8, spawned_entity_state_2, 60) != ((value_2 & 4) != 0)) {
            entity = get_entity_from_handle(tracked_entity_slot_2);
            set_entity_invincible(entity, tracked_entity_slot_2, (AT(uint8, text, 26) >> 2) & 1);
            value_2 = AT(uint8, text, 26);
        }
        if ((uint8)(value_2 & 0x10) >> 4 == (AT(uint8, spawned_entity_state_2, 65) == 0)) {
            AT(uint8, spawned_entity_state_2, 65) = ((char)(8 * value_2) >> 7) & 0x91;
            if ((value_2 & 0x10) != 0) {
                value_3 = 4;
                value_5 = 110;
                value_4 = NATIVE_SET_ENTITY_ALPHA;
                tracked_entity_slot_3 = (int128 *)tracked_entity_slot_2;
            } else {
                value_3 = 2;
                value_4 = NATIVE_RESET_ENTITY_ALPHA;
                tracked_entity_slot_3 = (int128 *)tracked_entity_slot_2;
                value_5 = 0;
            }
            call_native_int(value_4, tracked_entity_slot_3, value_3, value_5, 0, 0);
        }
        value_8 = value_1;
        is_object_kind_2 = is_object_kind(arg_1);
        if (is_object_kind_2) {
            LOW16(value_6) = AT(uint16, text, 24);
            if (!(AT(uint16, spawned_entity_state_2, 56) ^ 0x64 | (uint16)value_6 ^ 0x64)) {
            LABEL_15:
                value_2 = AT(uint8, text, 26);
                AT(uint8, spawned_entity_state_2, 58) = value_2 & 1;
                AT(uint8, spawned_entity_state_2, 59) = (value_2 & 2) != 0;
                AT(uint8, spawned_entity_state_2, 60) = (value_2 & 4) != 0;
                if (!is_object_kind_2)
                    AT(uint16, spawned_entity_state_2, 56) = AT(uint16, text, 24);
                value_1 = value_8;
                goto LABEL_18;
            }
        } else {
            if (arg_1 == 4) {
                entity_3 = get_entity_from_handle(tracked_entity_slot_2);
                vehicle_scale_percent = get_vehicle_scale_percent(entity_3);
            } else {
                vehicle_scale_percent = AT(int16, spawned_entity_state_2, 56);
            }
            value_6 = AT(int16, text, 24);
            if (vehicle_scale_percent == value_6)
                goto LABEL_15;
        }
        store_entity_extra_value(arg_1, value_8, (int16)value_6);
        goto LABEL_15;
    }
LABEL_18:
    if (((value_2 | (uint8)value_7) & 1) == 0 && is_object_kind(arg_1)) {
        entity_2 = get_entity_from_handle(tracked_entity_slot_2);
        release_held_object(tracked_entity_slot_2, entity_2);
    }
    result = is_same_handle(&selected_spooner_entity, tracked_entity_slot_2);
    if ((uint32)result && selected_spooner_list == arg_1 && selected_spooner_index == value_1)
        is_spooner_selection_dirty = 1;
    return result;
}

// Builds the bit mask of actions allowed for an entity.
int64 get_entity_action_flags(uint32 arg_1, int tracked_entity_slot, int64 listed_entity, int arg_2) {
    int64 value_1, spawned_entity_state;
    int is_tracked_slot_used_2, can_entity_be_edited_2, value_2, value_3, value_4, value_5;
    int64 *tracked_entity_slot_2;

    value_1 = game_417710(AT(uint32, listed_entity, 156));
    if (tracked_entity_slot < 0) {
        spawned_entity_state = 0;
    } else {
        tracked_entity_slot_2 = (int64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
        spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_2, 0);
    }
    is_tracked_slot_used_2 = is_tracked_slot_used(arg_1, tracked_entity_slot);
    can_entity_be_edited_2 = can_entity_be_edited(arg_1, listed_entity);
    if (tracked_entity_slot < 0) {
        value_2 = 1024;
    } else {
        value_2 = 2048;
        if (!is_tracked_slot_used_2)
            value_2 = (arg_1 == 1) << 15;
    }
    if (!value_1 || (value_3 = 4096, !AT(uint8, value_1, 332))) {
        if (spawned_entity_state)
            value_3 = ((AT(uint8, spawned_entity_state, 62) == 0) << 12) + 4096;
        else
            value_3 = 0x2000;
    }
    value_4 = 512;
    value_5 = 16 * !is_object_kind(arg_1);
    if (!can_entity_be_edited_2)
        value_4 = 0x4000;
    return value_5 + (((arg_1 == 2) << 6) | ((arg_2 == 0) << 8) | (uint32)value_4) + value_3 + value_2 + 80;
}

// Rescales an offset vector to the length set by the size percentage in certain modes.
int64 scale_offset_to_object_size(int64 entity, int64 text) {
    float amount_1, amount_2;
    int64 value_1;

    copy_scaled_entity_matrix(entity, text);
    amount_1 = sqrtf(dot_product_3d_106b1c((float *)(text + 32), (float *)(text + 32)));
    if (is_object_kind(edited_entity_list) && amount_1 > 0.000099999997) {
        value_1 = 0;
        amount_2 = (float)((float)(int)placement_alpha_and_step / 100.0) / amount_1;
        while (value_1 != 12) {
            *(float *)(text + 4 * value_1) = amount_2 * *(float *)(text + 4 * value_1);
            ++value_1;
        }
    }
    return text;
}

// Turns off collision between a new prop and the previous ones.
int64 disable_collision_with_recent_props(uint32 arg_1, uint64 *pointer_1) {
    int value_1;
    int64 result, value_2;
    int128 *tracked_entity_slot;

    value_1 = arg_1;
    tracked_entity_slot = (int128 *)(tracked_prop_list + 72LL * (int)arg_1 + 8216);
    call_native_int(NATIVE_REMOVE_ALL_NO_COLLISION_ENTITIES, tracked_entity_slot, 2, 0, 0, 0);
    call_native_int(NATIVE_SET_ENTITY_NO_COLLISION_ENTITY, tracked_entity_slot, 5, *pointer_1, pointer_1[1], 0);
    result = arg_1;
    value_2 = 72LL * arg_1 + 8152;
    while ((int)((arg_1 - 18) & ~((int)(arg_1 - 18) >> 31)) < value_1) {
        result = call_native_int(NATIVE_SET_ENTITY_NO_COLLISION_ENTITY, tracked_entity_slot, 5,
                                 *(uint64 *)(tracked_prop_list + value_2 - 8), AT(uint64, tracked_prop_list, value_2), 0);
        --value_1;
        value_2 -= 72;
    }
    return result;
}

// Writes Door, Safe, Pickup or Prop and number as an object's name.
int64 write_spooner_prop_name(int arg_1, int64 arg_2, uint32 *pointer_1) {
    int64 value_1, model_name, text_2;
    char value_2;
    char *text;
    uint8 *text_3;
    uint16 *utf8_string;

    value_1 = 40LL * arg_1;
    value_2 = *(uint8 *)(listed_object_records + value_1 + 34);
    if ((value_2 & 8) != 0) {
        text = "Door";
    } else if ((value_2 & 0x10) != 0) {
        text = "Safe / keypad";
    } else {
        if ((value_2 & 4) == 0) {
            model_name = find_model_name(*(uint64 *)(value_1 + listed_object_records + 16));
            goto LABEL_9;
        }
        text = "Pickup";
    }
    model_name = (int64)translate_text(text);
LABEL_9:
    if (model_name) {
        text_2 = arg_2 + 80;
        if ((value_2 & 0x1C) == 0)
            text_2 = arg_2 + 40;
        return (int64)copy_utf8_string(arg_2, text_2, model_name);
    } else {
        if (pointer_1)
            *pointer_1 = 1;
        text_3 = translate_text("Prop ");
        utf8_string = copy_utf8_string(arg_2, arg_2 + 40, text_3);
        return (int64)write_hex_hash(utf8_string, *(uint64 *)(listed_object_records + value_1 + 16));
    }
}

// Applies one of 14 on/off entity properties such as collision, freeze or velocity.
char apply_entity_option_toggle(int arg_1, int64 tracked_entity_slot, int arg_2) {
    int value_1, value_5, value_7, value_15;
    int64 value_2, value_3, value_4, i, value_6, value_9, value_11, value_12, value_14;
    char result, value_8;
    int64 value_10, value_13;
    int128 *tracked_entity_slot_2;

    value_1 = arg_2;
    switch (arg_1) {
    case 1:
        if (arg_2)
            call_native_int(NATIVE_SET_ENTITY_VELOCITY, (int128 *)tracked_entity_slot, 4, 0, 0, 0);
        value_2 = value_1 != 0;
        value_3 = 3;
        value_4 = NATIVE_FREEZE_ENTITY_POSITION;
        break;
    case 3:
        if (!arg_2) {
            value_3 = 4;
            value_4 = NATIVE_STOP_ENTITY_FIRE;
            goto LABEL_34;
        }
        result = call_native_int(NATIVE_IS_ENTITY_ON_FIRE, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
        if ((result & 1) != 0)
            return result;
        value_3 = 5;
        value_4 = NATIVE_START_ENTITY_FIRE;
        value_2 = 1065353216;
        break;
    case 4:
        value_13 = arg_2 != 0;
        call_native_int(NATIVE_SET_VEHICLE_KEEP_ENGINE_ON_WHEN_ABANDONED, (int128 *)tracked_entity_slot, 3, value_13, 0, 0);
        result = set_ped_movement_override(tracked_entity_slot, 2 * (int)value_13);
        if (!value_1)
            return result;
        value_3 = 5;
        value_2 = 1;
        value_4 = NATIVE_SET_VEHICLE_ENGINE_ON;
        value_14 = 1;
        return call_native_int(value_4, (int128 *)tracked_entity_slot, value_3, value_2, value_14, 0);
    case 6:
        if (arg_2) {
            value_2 = 255 * (100 - spooner_data_27d70a[arg_2 % 5]) / 100;
            value_3 = 4;
            value_4 = NATIVE_SET_ENTITY_ALPHA;
        } else {
            value_3 = 2;
            value_4 = NATIVE_RESET_ENTITY_ALPHA;
        LABEL_34:
            value_2 = 0;
        }
        break;
    case 7:
        value_2 = arg_2 != 0;
        value_3 = 3;
        value_4 = NATIVE_SET_VEHICLE_SPECIAL_LIGHTS;
        break;
    case 8:
        value_2 = arg_2 != 0;
        value_3 = 3;
        value_4 = NATIVE_SET_VEHICLE_HAS_MUTED_SIRENS;
        break;
    case 11:
        for (i = 0; i != 12; i += 4)
            result = call_native_int(NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT, (int128 *)tracked_entity_slot, 5,
                                     *(uint32 *)((char *)&spooner_data_27d710 + i), 0, 0);
        value_5 = value_1 - 1;
        value_6 = 0;
        value_15 = value_1;
        while (value_6 != 2) {
            result = value_1 == 1;
            value_7 = 0;
            value_8 = result & (value_6 == 0);
            while (value_7 != 3) {
                result = value_8 | (value_6 != (value_5 == value_7));
                if (!result) {
                    if (value_7) {
                        value_9 = NATIVE_SET_VEHICLE_INDICATOR_LIGHTS;
                        tracked_entity_slot_2 = (int128 *)tracked_entity_slot;
                        value_10 = value_7 == 1;
                        value_11 = 4;
                        value_12 = value_6;
                    } else {
                        value_9 = NATIVE_SET_VEHICLE_HEADLIGHT_SHADOWS;
                        tracked_entity_slot_2 = (int128 *)tracked_entity_slot;
                        value_11 = 3;
                        value_10 = value_6;
                        value_12 = 0;
                    }
                    result = call_native_int(value_9, tracked_entity_slot_2, value_11, value_10, value_12, 0);
                }
                ++value_7;
            }
            value_1 = value_15;
            ++value_6;
        }
        return result;
    case 14:
        call_native_int(NATIVE_SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED, (int128 *)tracked_entity_slot, 3, arg_2 == 0, 0, 0);
        value_4 = NATIVE_SET_VEHICLE_STRONG;
        value_3 = 3;
        value_2 = value_1 != 0;
        break;
    default:
        return result;
    }
    value_14 = 0;
    return call_native_int(value_4, (int128 *)tracked_entity_slot, value_3, value_2, value_14, 0);
}

// ============================================================================
//  Undo And Redo
// ============================================================================

// Stores the selected entity and the last value applied.
int128 *remember_last_edit(int64 arg_1, int tracked_entity_slot, int arg_2) {
    int128 *result;

    result = (int128 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    last_edited_entity = *result;
    last_edit_slot_index = arg_1;
    last_edit_slot_generation = tracked_entity_slot;
    last_edit_kind = arg_2;
    return result;
}

// Replaces a handle in the list of removed map things.
int64 update_removed_entry_handle(int64 tracked_entity_slot, uint64 *pointer_1) {
    int64 spawned_entity_slot, value_1, result;

    spawned_entity_slot = picked_up_entity_records + 5760;
    value_1 = 64;
    while (value_1-- != 0) {
        result = is_same_handle(spawned_entity_slot, (uint64 *)tracked_entity_slot);
        if ((uint32)result) {
            AT(uint64, spawned_entity_slot, 48) = *pointer_1;
            result = pointer_1[1];
            AT(uint64, spawned_entity_slot, 56) = result;
        }
        spawned_entity_slot += 72;
    }
    return result;
}

// Saves a removed map entity's position and model for undo.
int64 record_removed_entity(int64 entity, uint64 *tracked_entity_slot, uint128 *pointer_1) {
    int64 free_removed_slot, free_removed_slot_2;
    int128 wide_1;

    free_removed_slot = find_free_removed_slot();
    free_removed_slot_2 = free_removed_slot;
    if (free_removed_slot) {
        *(uint64 *)free_removed_slot = *tracked_entity_slot;
        AT(uint64, free_removed_slot, 8) = tracked_entity_slot[1];
        AT(uint128, free_removed_slot, 48) = 0u;
        AT(uint64, free_removed_slot, 64) = get_entity_stored_model(entity);
        wide_1 = *(uint128 *)((char *)pointer_1 + 12);
        AT(uint128, free_removed_slot_2, 16) = *pointer_1;
        AT(uint128, free_removed_slot_2, 28) = wide_1;
        set_entity_state_flags(entity, tracked_entity_slot, 1u);
    }
    return free_removed_slot_2 != 0;
}

// Captures an object's current state into an undo record.
int64 build_undo_entry(int64 arg_1, char arg_2, uint32 arg_3, uint32 tracked_entity_slot) {
    int value_1;
    int128 wide_1;
    int64 entity;
    uint64 *tracked_entity_slot_2;
    char *entity_display_name;

    tracked_entity_slot_2 = (uint64 *)get_tracked_entity_slot(arg_3, tracked_entity_slot);
    AT(uint128, arg_1, 128) = 0u;
    AT(uint128, arg_1, 144) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    AT(uint128, arg_1, 64) = 0u;
    AT(uint128, arg_1, 80) = 0u;
    AT(uint128, arg_1, 96) = 0u;
    AT(uint128, arg_1, 112) = 0u;
    AT(uint128, arg_1, 144) = 0u;
    AT(uint128, arg_1, 160) = 0u;
    *(uint64 *)arg_1 = *tracked_entity_slot_2;
    AT(uint64, arg_1, 8) = tracked_entity_slot_2[1];
    AT(uint8, arg_1, 124) = arg_2;
    AT(uint8, arg_1, 125) = arg_3;
    AT(uint64, arg_1, 32) = get_model_hash_by_handle(tracked_entity_slot_2);
    value_1 = 0;
    if (arg_3 == 3)
        value_1 = *((uint32 *)&tracked_spawn_slots + 6 * (int)tracked_entity_slot + 4);
    AT(uint32, arg_1, 96) = value_1;
    capture_entity_properties(arg_3, tracked_entity_slot, tracked_entity_slot_2, arg_1 + 40);
    wide_1 = AT(uint128, arg_1, 40);
    AT(uint128, arg_1, 80) = AT(uint128, arg_1, 52);
    AT(uint128, arg_1, 68) = wide_1;
    entity = get_entity_from_handle(tracked_entity_slot_2);
    if (arg_3 == 1) {
        entity_display_name = (char *)(spooner_catalog_items + 40LL * (int)tracked_entity_slot);
    } else if (entity) {
        entity_display_name = (char *)get_entity_display_name(entity, arg_3, tracked_entity_slot);
    } else {
        entity_display_name = "?";
    }
    return copy_object_short_name(arg_1 + 129, entity_display_name);
}

// Appends a record to the 16-step undo ring, merging repeats.
int64 push_undo_entry(int64 tracked_entity_slot) {
    int value_1;
    int64 spawned_entity_slot, result;
    int128 wide_1;

    value_1 = HIGH32(undo_history_position);
    if (HIGH32(undo_history_position))
        spawned_entity_slot = spooner_history_block + 176LL * (((uint8)undo_history_position - 1) & 0xF);
    else
        spawned_entity_slot = 0;
    if (AT(uint8, tracked_entity_slot, 124) == 2 && spawned_entity_slot && (AT(uint8, spawned_entity_slot, 124) & 0xFE) == 4 &&
        !AT(uint8, spawned_entity_slot, 127) &&
        (result = is_same_handle(spawned_entity_slot, (uint64 *)tracked_entity_slot), (uint32)result)) {
        wide_1 = AT(uint128, tracked_entity_slot, 68);
        AT(uint128, spawned_entity_slot, 80) = AT(uint128, tracked_entity_slot, 80);
        AT(uint128, spawned_entity_slot, 68) = wide_1;
        AT(uint8, spawned_entity_slot, 127) = 1;
        undo_history_count = 0;
    } else {
        undo_history_count = 0;
        HIGH32(undo_history_position) = value_1 + (value_1 < 16);
        result = undo_history_position & 0xF;
        LOW32(undo_history_position) = undo_history_position + 1;
        copy_memory((void *)(spooner_history_block + 176 * result), (const void *)tracked_entity_slot, 0xB0u);
    }
    return result;
}

// Returns a free entry for a removed thing, or says the list is full.
int64 find_free_removed_slot(void) {
    int64 value_1, i;
    uint8 *text;

    value_1 = -5688;
    for (i = 5760;; i += 72) {
        value_1 -= 72;
        if (value_1 == -10368)
            break;
        if (!get_entity_from_handle((uint64 *)(picked_up_entity_records + i)))
            return picked_up_entity_records - value_1;
    }
    text = translate_text("Too many things removed: undo some");
    show_refusal_message(text);
    return 0;
}

// Undoes or redoes the last editor action with a message. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 undo_or_redo_edit(int arg_1) {
    double amount_1;
    int64 value_1, tracked_entity_slot, entity, current_spawn_parent_table, value_5, entity_2, entity_3, entity_4, spawned_entity_state;
    int redo_history_slot, tracked_entity_slot_2, spooner_slot_3, tracked_entity_slot_4, value_11;
    bool value_2;
    char value_3, value_6, value_8;
    uint32 value_4, spawn_catalog_object_2, spawn_catalog_object_3, value_7, value_9, spooner_slot_4, value_10;
    int spooner_slot, spooner_slot_2;
    const char *text;
    const char *text_2;
    const char *text_3;
    uint128 *pointer_1;
    char *text_4;
    uint8 *pointer_2;
    uint8 *text_5;
    uint64 *tracked_entity_slot_3;
    char *text_6;
    uint8 *text_7;
    char *text_8;
    const char *text_9;
    char *text_10;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = 0;
    value_11 = arg_1;
    while (value_1 != 864) {
        if (AT(uint32, spawn_parent_table, value_1) && *(int *)(spawn_parent_table + value_1 + 168) >= 3) {
            text_6 = "Still loading";
            goto LABEL_92;
        }
        value_1 += 216;
    }
    text = "Done again";
    text_2 = "Undone: the new object is gone";
    text_3 = "Done again";
    if (value_11)
        text_2 = "Done again";
    else
        text_3 = "Undone: put back";
    text_10 = (char *)text_3;
    if (!value_11)
        text = "Undone: it is back";
    text_8 = (char *)text;
    text_9 = "redo";
    while (2) {
        if (value_11) {
            redo_history_slot = pop_redo_history_slot(amount_1);
            if (redo_history_slot < 0) {
                text_6 = "Nothing to do again";
            LABEL_92:
                text_7 = translate_text(text_6);
                return show_refusal_message(text_7);
            }
        } else {
            redo_history_slot = pop_undo_history_slot();
            if (redo_history_slot < 0) {
                text_6 = "Nothing to undo";
                goto LABEL_92;
            }
        }
        value_10 = 0;
        tracked_entity_slot = spooner_history_block + 176LL * (uint32)redo_history_slot;
        tracked_entity_slot_4 = find_tracked_entity_slot((int64 *)tracked_entity_slot, &value_10);
        value_2 = tracked_entity_slot_4 >= 0 && get_entity_from_handle((uint64 *)tracked_entity_slot) != 0;
        pointer_1 = (uint128 *)(tracked_entity_slot + 68);
        if (!value_11)
            pointer_1 = (uint128 *)(tracked_entity_slot + 40);
        entity = get_entity_from_handle((uint64 *)(tracked_entity_slot + 16));
        value_3 = AT(uint8, tracked_entity_slot, 124);
        value_4 = 1;
        switch (value_3) {
        case 1:
        case 3:
            if (value_11 == (value_3 == 1)) {
                if (!is_object_kind(AT(uint8, tracked_entity_slot, 125)))
                    continue;
                spawn_catalog_object_2 = spawn_catalog_object(AT(uint64, tracked_entity_slot, 32), pointer_1, tracked_entity_slot + 129,
                                                              AT(uint32, tracked_entity_slot, 96), 3);
                if (spawn_catalog_object_2) {
                    value_4 = spawn_catalog_object_2;
                    goto LABEL_34;
                }
                goto LABEL_80;
            }
            if (!value_2)
                continue;
            delete_tracked_slot_entity(value_10, tracked_entity_slot_4);
            text_4 = (char *)text_2;
            goto LABEL_60;
        case 2:
            if (!value_2)
                continue;
            apply_entity_state(value_10, tracked_entity_slot_4, pointer_1);
            goto LABEL_59;
        case 4:
            if (value_11) {
                if (tracked_entity_slot_4 < 0) {
                    entity_2 = get_entity_from_handle((uint64 *)tracked_entity_slot);
                    if (entity_2) {
                        value_6 = AT(uint8, entity_2, 48);
                        value_7 = (value_6 == 3) + 1;
                        if (value_6 == 2)
                            value_7 = 4;
                        spooner_slot = claim_spooner_slot_for_object(value_7, (uint64 *)tracked_entity_slot,
                                                                     (int128 *)(tracked_entity_slot + 40), tracked_entity_slot + 129);
                        if (spooner_slot < 0)
                            goto LABEL_80;
                        apply_entity_state(value_7, spooner_slot, tracked_entity_slot + 68);
                        goto LABEL_55;
                    }
                }
            } else if (value_2) {
                give_back_tracked_entity(value_10, tracked_entity_slot_4, 1u);
                text_4 = "Undone: the game has it again";
                goto LABEL_60;
            }
            continue;
        case 5:
            if (!value_11) {
                if (value_2) {
                    tracked_entity_slot_3 = (uint64 *)get_tracked_entity_slot(value_10, tracked_entity_slot_4);
                    delete_tracked_entity(tracked_entity_slot_3, 4u);
                }
                text_4 = "Undone: the game has it again";
                if (value_2 | ((uint32)check_picked_up_entity_records(tracked_entity_slot + 16) != 0))
                    goto LABEL_60;
                continue;
            }
            if (!entity)
                continue;
            spawn_catalog_object_3 = spawn_catalog_object(AT(uint64, tracked_entity_slot, 32), (uint128 *)(tracked_entity_slot + 68),
                                                          tracked_entity_slot + 129, 0, 3);
            if (!spawn_catalog_object_3)
                goto LABEL_80;
            value_4 = spawn_catalog_object_3;
            if (!record_removed_entity(entity, (uint64 *)(tracked_entity_slot + 16), (uint128 *)(tracked_entity_slot + 40))) {
                clear_spawn_request(spawn_parent_table + 216LL * value_4 - 216);
            LABEL_80:
                text_5 = data_265828;
                goto LABEL_81;
            }
        LABEL_34:
            current_spawn_parent_table = spawn_parent_table;
            text_4 = text_8;
            value_5 = 216LL * value_4;
            *(uint64 *)(spawn_parent_table + value_5 - 16) = *(uint64 *)tracked_entity_slot;
            *(uint64 *)(current_spawn_parent_table + value_5 - 8) = AT(uint64, tracked_entity_slot, 8);
        LABEL_60:
            text_5 = translate_text(text_4);
            if (!text_5)
                continue;
        LABEL_81:
            if (!*text_5) {
                if (value_11)
                    return pop_undo_history_slot();
                else
                    return pop_redo_history_slot(amount_1);
            }
            if (value_11) {
                if (!undo_history_count || !spooner_history_block ||
                    !*(uint8 *)(176 * (undo_history_position & 0xF) + spooner_history_block + 128))
                    goto LABEL_89;
                continue;
            }
            if (AT(uint8, tracked_entity_slot, 128))
                continue;
            text_9 = "undo";
        LABEL_89:
            set_editor_message(text_5);
            play_ui_sound(4);
            return write_log_line("spm %s %d %s, %d back, %d on", text_9, AT(uint8, tracked_entity_slot, 124),
                                  (const char *)(tracked_entity_slot + 129), HIGH32(undo_history_position), undo_history_count);
        case 6:
            entity_3 = get_entity_from_handle((uint64 *)tracked_entity_slot);
            if (!entity_3)
                continue;
            if (value_11) {
                tracked_entity_slot_2 = tracked_entity_slot_4;
                if (!value_2)
                    tracked_entity_slot_2 = -1;
                text_4 = "Done again";
                if (!(uint32)remove_and_record_entity(entity_3, tracked_entity_slot, tracked_entity_slot_2, tracked_entity_slot + 68))
                    goto LABEL_80;
            } else {
                check_picked_up_entity_records(tracked_entity_slot);
                text_4 = "Undone: it is back";
                if (AT(uint8, tracked_entity_slot, 126)) {
                    spooner_slot_3 = claim_spooner_slot_for_object(1u, (uint64 *)tracked_entity_slot, (int128 *)(tracked_entity_slot + 68),
                                                                   tracked_entity_slot + 129);
                    text_4 = "Undone: it is back";
                    if (spooner_slot_3 >= 0) {
                        spooner_slot_4 = spooner_slot_3;
                        spawned_entity_state = get_spawned_entity_state(1, spooner_slot_3, (int64 *)tracked_entity_slot, 1);
                        if (spawned_entity_state && (AT(uint8, tracked_entity_slot, 66) & 8) != 0) {
                            AT(uint8, spawned_entity_state, 61) = 1;
                            call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
                        }
                        apply_entity_state(1u, spooner_slot_4, tracked_entity_slot + 40);
                        text_4 = "Undone: it is back";
                    }
                }
            }
            goto LABEL_60;
        case 7:
            if (value_11) {
                if (value_2) {
                    give_back_tracked_entity(value_10, tracked_entity_slot_4, 1u);
                LABEL_55:
                    text_4 = "Done again";
                    goto LABEL_60;
                }
            } else {
                entity_4 = get_entity_from_handle((uint64 *)tracked_entity_slot);
                if (entity_4) {
                    value_8 = AT(uint8, entity_4, 48);
                    value_9 = (value_8 == 3) + 1;
                    if (value_8 == 2)
                        value_9 = 4;
                    spooner_slot_2 = claim_spooner_slot_for_object(value_9, (uint64 *)tracked_entity_slot,
                                                                   (int128 *)(tracked_entity_slot + 68), tracked_entity_slot + 129);
                    if (spooner_slot_2 < 0)
                        goto LABEL_80;
                    apply_entity_state(value_9, spooner_slot_2, tracked_entity_slot + 40);
                    text_4 = "Undone: put back";
                    goto LABEL_60;
                }
            }
            continue;
        case 8:
        case 9:
            if (!value_2)
                continue;
            if (value_11 != (value_3 == 8)) {
                pointer_2 = (uint8 *)(tracked_entity_slot + 40);
                if (value_3 != 8)
                    pointer_2 = 0;
                hide_spooner_slot_object(value_10, tracked_entity_slot_4, pointer_2);
            LABEL_59:
                text_4 = text_10;
                goto LABEL_60;
            }
            text_4 = text_10;
            if ((uint32)restore_removed_spooner_object(value_10, (uint32)tracked_entity_slot_4, (uint64 *)(tracked_entity_slot + 16),
                                                       tracked_entity_slot + 100))
                goto LABEL_60;
            continue;
        default:
            goto LABEL_34;
        }
    }
}

// Records an undo entry and applies a new state.
int64 apply_edit_with_undo(uint32 arg_1, uint32 tracked_entity_slot, int128 *pointer_1) {
    int128 wide_1;
    uint8 buffer_1[68];
    uint128 buffer_2[8];

    build_undo_entry(buffer_1, 2, arg_1, tracked_entity_slot);
    wide_1 = *pointer_1;
    *(uint128 *)((char *)buffer_2 + 12) = *(int128 *)((char *)pointer_1 + 12);
    buffer_2[0] = wide_1;
    apply_entity_state(arg_1, tracked_entity_slot, pointer_1);
    return push_undo_entry(buffer_1);
}

// Brings a slot's object back at its saved position and rotation, used by undo and redo.
int64 restore_removed_spooner_object(int64 arg_1, int64 tracked_entity_slot, uint64 *pointer_1, int64 arg_2) {
    int64 entity, spawned_entity_state;
    uint32 value_1;
    int64 *tracked_entity_slot_2;

    tracked_entity_slot_2 = (int64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    entity = get_entity_from_handle(pointer_1);
    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_2, 1);
    value_1 = 0;
    if (entity != 0 && spawned_entity_state != 0 && get_entity_from_handle(tracked_entity_slot_2)) {
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)tracked_entity_slot_2, 3, 0, 0, 0);
        attach_entity_to_target((int128 *)tracked_entity_slot_2, pointer_1, AT(uint8, entity, 48) == 3, 0, (uint64 *)arg_2, 0);
        AT(uint8, spawned_entity_state, 62) = 2 * (AT(uint8, entity, 48) == 3) + 2;
        AT(uint16, spawned_entity_state, 63) = 0;
        AT(uint64, spawned_entity_state, 16) = *pointer_1;
        AT(uint64, spawned_entity_state, 24) = pointer_1[1];
        AT(uint8, spawned_entity_state, 58) = 0;
        AT(uint128, spawned_entity_state, 32) = *(uint128 *)arg_2;
        AT(uint64, spawned_entity_state, 48) = AT(uint64, arg_2, 16);
        if (is_same_handle(&selected_spooner_entity, tracked_entity_slot_2) && selected_spooner_list == (uint32)arg_1 &&
            selected_spooner_index == (uint32)tracked_entity_slot)
            is_spooner_selection_dirty = 1;
        return 1;
    }
    return value_1;
}

// Takes the next redo entry and returns its ring index, or -1. Careful: this C does not know where the original
// gets xmm1 from; the ELF uses the exact code.
int64 pop_redo_history_slot(double amount_1) {
    Vec128 vector_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    if (!undo_history_count)
        return -1;
    --undo_history_count;
    result = undo_history_position & 0xF;
    undo_history_position = v_psubd((Vec128)(uint64)undo_history_position, v_pcmpeqd(vector_1, vector_1)).m128i_u64[0];
    return result;
}

// Takes the last undo entry, moves it to redo and returns its ring index, or -1.
int64 pop_undo_history_slot(void) {
    if (!HIGH32(undo_history_position))
        return -1;
    --HIGH32(undo_history_position);
    ++undo_history_count;
    LOW32(undo_history_position) = undo_history_position - 1;
    return undo_history_position & 0xF;
}

// ============================================================================
//  Entity Records
// ============================================================================

// Finds which list and slot holds an entity handle.
int64 find_tracked_entity_slot(int64 *pointer_1, uint32 *pointer_2) {
    int64 value_1, value_2, value_5;
    int value_3, value_4;
    uint32 i;
    uint64 *tracked_entity_slot;

    value_1 = *pointer_1;
    value_5 = pointer_1[1];
    value_2 = *pointer_1 | value_5;
    value_3 = 1;
LABEL_2:
    if (value_3 == 5) {
        return (uint32)-1;
    } else {
        value_4 = 32;
        if ((uint32)(value_3 - 3) < 2)
            value_4 = 8;
        for (i = 0;; ++i) {
            if (value_4 == i) {
                ++value_3;
                goto LABEL_2;
            }
            tracked_entity_slot = (uint64 *)get_tracked_entity_slot(value_3, i);
            if (value_2) {
                if (*tracked_entity_slot == value_1 && tracked_entity_slot[1] == value_5)
                    break;
            }
        }
        *pointer_2 = value_3;
    }
    return i;
}

// Returns the address of a handle slot in one of four entity lists.
int64 get_tracked_entity_slot(int arg_1, int tracked_entity_slot) {
    int64 result, value_1;
    void *current_tracked_spawn_slots;

    switch (arg_1) {
    case 1:
        result = spawned_entity_handles + 16LL * tracked_entity_slot;
        break;
    case 2:
        result = bodyguard_handles + 16LL * tracked_entity_slot;
        break;
    case 3:
        value_1 = 24LL * tracked_entity_slot;
        current_tracked_spawn_slots = &tracked_spawn_slots;
        goto LABEL_5;
    case 4:
        current_tracked_spawn_slots = &spawned_ped_handles;
        value_1 = 16LL * tracked_entity_slot;
    LABEL_5:
        result = (int64)current_tracked_spawn_slots + value_1;
        break;
    default:
        result = 0;
        break;
    }
    return result;
}

// Probably: returns the first empty of six slots.
int64 find_free_slot_of_six(void) {
    int64 value_1, result;
    uint32 *current_saved_place_slots;

    current_saved_place_slots = &saved_place_slots;
    value_1 = 0;
    result = 6;
    while (value_1 != 6) {
        if (!*current_saved_place_slots)
            return (uint32)value_1;
        ++value_1;
        current_saved_place_slots += 8;
    }
    return result;
}

// Tells whether a handle is in the list of one effect.
int64 is_entity_in_effect_list(int arg_1, uint64 *pointer_1) {
    int64 value_1, value_2;

    value_1 = 0;
    value_2 = 16LL * (*(uint32 *)(effect_entity_lists + 2056LL * arg_1 + 2048) &
                      (uint32) ~(*(int *)(effect_entity_lists + 2056LL * arg_1 + 2048) >> 31));
    while (value_2 != value_1 && (*(uint64 *)(effect_entity_lists + 2056LL * arg_1 + value_1) != *pointer_1 ||
                                  *(uint64 *)(effect_entity_lists + 2056LL * arg_1 + 8 + value_1) != pointer_1[1]))
        value_1 += 16;
    return value_2 != value_1;
}

// Finds a handle in a list of up to 64 entities.
int64 find_listed_object_index(uint64 *pointer_1) {
    uint64 value_1;
    int64 result;
    uint64 *pointer_2;

    value_1 = 0;
    pointer_2 = (uint64 *)(listed_object_handles + 8);
    result = -1;
    while ((int64)value_1 < listed_object_count && value_1 <= 0x3F) {
        if (*(pointer_2 - 1) == *pointer_1 && *pointer_2 == pointer_1[1])
            return (uint32)value_1;
        ++value_1;
        pointer_2 += 2;
    }
    return result;
}

// Copies the valid handles from one of two entity lists.
int64 get_listed_object_handles(int64 job_entity) {
    int value_1, current_nearby_object_filter;
    int64 value_2, value_3, value_5;
    uint32 value_4;
    int *current_listed_saved_object_count;
    uint64 *pointer_1;

    current_listed_saved_object_count = &listed_saved_object_count;
    current_nearby_object_filter = nearby_object_filter;
    if (!nearby_object_filter)
        current_listed_saved_object_count = &listed_object_count;
    value_1 = *current_listed_saved_object_count & ~(*current_listed_saved_object_count >> 31);
    value_2 = 64;
    if (value_1 < 64)
        value_2 = (uint32)value_1;
    value_3 = 0;
    value_4 = 0;
    while (value_3 != value_2) {
        pointer_1 = (uint64 *)(listed_object_handles + 16 * value_3);
        if (current_nearby_object_filter)
            pointer_1 = (uint64 *)(listed_object_records + 40 * value_3);
        if (get_entity_from_handle(pointer_1)) {
            value_5 = (int)value_4++;
            value_5 *= 16;
            AT(uint64, job_entity, value_5) = *pointer_1;
            *(uint64 *)(job_entity + value_5 + 8) = pointer_1[1];
        }
        ++value_3;
    }
    return value_4;
}

// Restores the state of queued entities one by one.
int64 release_deleted_entity_states() {
    int64 result, value_2, value_3;
    uint32 value_1;
    uint32 *pointer_1;

    while (1) {
        result = *pointer_1;
        if (!(uint32)result)
            break;
        value_1 = result - 1;
        *pointer_1 = value_1;
        restore_entity_physics_state(*(uint64 *)(value_2 + 8LL * value_1), AT(uint8, value_3, value_1));
    }
    return result;
}

// Restores an entity's frozen, collision and visibility flags.
int64 restore_entity_physics_state(int64 arg_1, uint32 arg_2) {
    int64 result, value_1;

    result = call_native_with_arguments(NATIVE_REQUEST_SET_DOOR_FLAGS, 5u, arg_1, 1, arg_2 & 1, arg_2 & 1 & (arg_2 >> 1) & 1);
    if ((arg_2 & 4) == 0) {
        game_401050(GAME_EAB6F10);
        value_1 = game_23BD310(arg_1);
        if (value_1)
            AT(uint8, value_1, 34) &= ~2u;
        return game_401000(GAME_EAB6F10);
    }
    return result;
}

extern Vec256 ymmword_2E3870;

// Deletes a spawned or tracked entity and clears the handle.
int64 delete_tracked_entity(uint64 *tracked_entity_slot, uint32 arg_1) {
    int current_scaled_bodyguard_mask;
    int64 value_1, result, value_2;
    uint64 *pointer_1;

    if (arg_1 == 3) {
        current_scaled_bodyguard_mask = scaled_bodyguard_mask;
        value_1 = 0;
        pointer_1 = (uint64 *)(bodyguard_handles + 8);
        while (value_1 != 32) {
            if (_bittest(&current_scaled_bodyguard_mask, value_1) && *(pointer_1 - 1) == *tracked_entity_slot &&
                *pointer_1 == tracked_entity_slot[1]) {
                result = remove_bodyguard_slot(value_1);
                if ((uint32)result)
                    goto LABEL_9;
                return result;
            }
            ++value_1;
            pointer_1 += 2;
        }
    }
    result = forget_deleted_entity(tracked_entity_slot, arg_1);
    if (!(uint32)result) {
        if (*(uint64 *)&ymmword_2E3870.m256_f32[4] && *(uint128 *)tracked_entity_slot == *(uint128 *)ymmword_2E3870.m256_f32)
            restore_scaled_collision();
        result = get_entity_from_handle(tracked_entity_slot);
        if (result) {
            value_2 = result;
            result = AT(uint8, result, 48);
            if (arg_1 == (uint32)result) {
                result = read_game_global_pointer(GAME_E0DBCB0);
                if (value_2 != result)
                    result = remove_entity_from_world(value_2);
            }
        }
    }
LABEL_9:
    tracked_entity_slot[1] = 0;
    *tracked_entity_slot = 0;
    return result;
}

// Removes a handle from whichever tracked list holds it.
int64 forget_deleted_entity(int64 tracked_entity_slot, int arg_1) {
    int value_1, value_4, value_6, value_7;
    bool value_2, value_8;
    int64 value_3, current_picked_up_entity_records, tracked_entity_slot_3;
    uint32 value_5, tracked_entity_slot_2;
    int128 wide_1;

    value_1 = 0;
    value_7 = arg_1;
    value_2 = arg_1 != 4;
    if (arg_1 == 4) {
        value_3 = 5808;
        value_8 = 0;
        value_4 = 32;
        while (value_3 != 10416) {
            current_picked_up_entity_records = picked_up_entity_records;
            if (is_same_handle(picked_up_entity_records + value_3, (uint64 *)tracked_entity_slot)) {
                wide_1 = *(uint128 *)(current_picked_up_entity_records + value_3 - 48);
                check_picked_up_entity_records(&wide_1);
            }
            value_3 += 72;
        }
        arg_1 = value_7;
        value_2 = value_8;
        value_1 = 0;
    } else {
        value_4 = 8;
    }
    value_5 = 0;
    if (arg_1 != 3) {
        LOW8(value_1) = value_2;
        value_5 = 0;
        tracked_entity_slot_2 = 0;
        value_6 = 3 * value_1 + 1;
        while (value_4 != tracked_entity_slot_2) {
            if ((uint32)is_tracked_slot_used(value_6, tracked_entity_slot_2)) {
                tracked_entity_slot_3 = get_tracked_entity_slot(value_6, tracked_entity_slot_2);
                if (is_same_handle(tracked_entity_slot_3, (uint64 *)tracked_entity_slot)) {
                    give_back_tracked_entity(value_6, tracked_entity_slot_2, value_7 == 4);
                    return 1;
                }
            }
            ++tracked_entity_slot_2;
        }
    }
    return value_5;
}

extern Vec256 ymmword_2E3870;

// Puts back the model's collision after an object was rescaled.
int64 restore_scaled_collision() {
    int64 result;

    if (*(uint128 *)ymmword_2E3870.m256_f32 == 0)
        result = 0;
    else
        result = get_entity_from_handle(&modified_entity_record);
    if (*(uint64 *)&ymmword_2E3870.m256_f32[4] != 0 && result != 0 && AT(uint64, result, 56) == *(uint64 *)&ymmword_2E3870.m256_f32[4]) {
        result = *(uint64 *)(*(uint64 *)&ymmword_2E3870.m256_f32[4] + 8LL);
        if (result == long_2e39f0) {
            result = *(uint64 *)&ymmword_2E3870.m256_f32[6];
            *(uint64 *)(*(uint64 *)&ymmword_2E3870.m256_f32[4] + 8LL) = *(uint64 *)&ymmword_2E3870.m256_f32[6];
            if (!is_collision_scale_kept)
                result = write_log_line("scale: collision back to the model's");
        }
    }
    long_2e3890 = 0;
    *(uint128 *)ymmword_2E3870.m256_f32 = 0u;
    *(uint128 *)&ymmword_2E3870.m256_f32[4] = 0u;
    return result;
}

// Maps a list kind and slot to a record index.
int64 get_entity_record_index(int arg_1, int tracked_entity_slot) {
    uint32 value_1;
    int value_2;

    value_1 = arg_1 - 1;
    value_2 = 72;
    if (value_1 < 3)
        value_2 = 32 * value_1;
    return (uint32)(tracked_entity_slot + value_2);
}

// Reapplies a saved position, rotation, scale and flags to an entity.
int64 restore_entity_record(int64 entity, int64 tracked_entity_slot, uint32 arg_1, uint32 tracked_entity_slot_2, int64 spawned_entity_slot,
                            int arg_2) {
    int vehicle_scale_percent, value_1;
    int64 spawned_entity_state;

    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot_2, (int64 *)tracked_entity_slot, 0);
    if (spawned_entity_state && AT(uint8, spawned_entity_state, 62))
        call_native_int(NATIVE_DETACH_ENTITY, (int128 *)tracked_entity_slot, 4, 1, 1, 0);
    if (arg_2 && (arg_1 != 4 || are_vehicle_seats_clear(entity))) {
        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)tracked_entity_slot, 8, (int64 *)(spawned_entity_slot + 16),
                                  1, 0);
        set_entity_rotation_radians((int128 *)tracked_entity_slot, (float *)(spawned_entity_slot + 28));
    }
    if (is_same_handle(&edited_entity_handle, (uint64 *)tracked_entity_slot))
        memset(&edited_entity_handle, 0, 0x148u);
    if (arg_1 == 4) {
        vehicle_scale_percent = get_vehicle_scale_percent(entity);
        value_1 = AT(int16, spawned_entity_slot, 40);
        if (vehicle_scale_percent != value_1)
            set_vehicle_scale_request((int128 *)tracked_entity_slot, value_1);
    }
    set_entity_state_flags(entity, tracked_entity_slot, AT(uint8, spawned_entity_slot, 42));
    reset_entity_modifications(entity, tracked_entity_slot, spawned_entity_state);
    return restore_entity_collision_bound(entity, AT(uint64, spawned_entity_slot, 64));
}

// Tests the occupancy bit of a tracked entity slot.
int64 is_tracked_slot_used(int arg_1, int tracked_entity_slot) {
    uint32 value_1;

    if (tracked_entity_slot < 0)
        return 0;
    if (arg_1 == 1) {
        value_1 = (uint32)tracked_slot_used_mask >> tracked_entity_slot;
        return value_1 & 1;
    }
    if (arg_1 == 2) {
        value_1 = (uint32)scaled_bodyguard_mask >> tracked_entity_slot;
        return value_1 & 1;
    }
    return ((uint8)object_slot_used_mask >> tracked_entity_slot) & (uint32)(arg_1 == 4);
}

// Returns a picked entity to its owner state, optionally in place, and logs it. Careful: this C does not know
// where the original gets r8, r9 from; the ELF uses the exact code.
int64 give_back_tracked_entity(uint32 arg_1, uint32 tracked_entity_slot, uint32 arg_2) {
    int64 current_picked_up_entity_records, value_1, entity, entity_2, value_2, value_3, value_4;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec256 spawned_entity_slot, vector_1;
    const char *text;
    uint64 tracked_entity_slot_2[6];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    current_picked_up_entity_records = picked_up_entity_records;
    value_1 = 72LL * (int)get_entity_record_index(arg_1, tracked_entity_slot);
    wide_2 = *(uint128 *)(current_picked_up_entity_records + value_1 + 16);
    wide_1 = AT(uint128, current_picked_up_entity_records, value_1);
    wide_4 = *(uint128 *)(current_picked_up_entity_records + value_1 + 48);
    wide_3 = *(uint128 *)(current_picked_up_entity_records + value_1 + 32);
    *(uint128 *)spawned_entity_slot.m256_f32 = wide_1;
    *(uint128 *)&spawned_entity_slot.m256_f32[4] = wide_2;
    *(uint128 *)vector_1.m256_f32 = wide_3;
    *(uint128 *)&vector_1.m256_f32[4] = wide_4;
    value_4 = *(uint64 *)(current_picked_up_entity_records + value_1 + 64);
    tracked_entity_slot_2[0] = *(uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    tracked_entity_slot_2[1] = *(uint64 *)(get_tracked_entity_slot(arg_1, tracked_entity_slot) + 8);
    entity = get_entity_from_handle(tracked_entity_slot_2);
    if (entity) {
        entity_2 = entity;
        if (is_same_handle(&spawned_entity_slot, tracked_entity_slot_2)) {
            restore_entity_record(entity_2, tracked_entity_slot_2, arg_1, tracked_entity_slot, &spawned_entity_slot, arg_2);
            text = ", in its place";
            if (!arg_2)
                text = (const char *)&data_265828;
            write_log_line("spm given back: %d/%d%s", arg_1, tracked_entity_slot, text, value_2, value_3, *(double *)&wide_1,
                           *(double *)&wide_3, *(uint128 *)spawned_entity_slot.m256_f32, *(uint128 *)&spawned_entity_slot.m256_f32[4],
                           *(uint128 *)vector_1.m256_f32, *(uint128 *)&vector_1.m256_f32[4], value_4);
        }
    }
    return (int64)clear_tracked_slot(arg_1, tracked_entity_slot);
}

// Releases records for a slot's entity and deletes it.
int64 delete_tracked_slot_entity(uint32 arg_1, uint32 tracked_entity_slot) {
    int64 tracked_entity_slot_2;
    uint32 value_1;
    uint64 *tracked_entity_slot_3;

    tracked_entity_slot_2 = get_tracked_entity_slot(arg_1, tracked_entity_slot);
    replace_handle_in_records(tracked_entity_slot_2, 0);
    tracked_entity_slot_3 = (uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    value_1 = 3;
    if (arg_1 != 2)
        value_1 = 2 * (arg_1 != 4) + 2;
    return delete_tracked_entity(tracked_entity_slot_3, value_1);
}

// Empties a tracked entity slot and its state.
uint64 *clear_tracked_slot(uint32 arg_1, uint32 tracked_entity_slot) {
    int64 *tracked_entity_slot_2;
    uint128 *spawned_entity_state;
    uint64 *result;

    tracked_entity_slot_2 = (int64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    spawned_entity_state = (uint128 *)get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_2, 0);
    if (arg_1 == 1) {
        tracked_slot_used_mask &= __ROL4__(-2, tracked_entity_slot);
    } else {
        if (arg_1 == 2) {
            *(uint128 *)(picked_up_entity_records + 72LL * (int)tracked_entity_slot + 2304) = 0u;
            return (uint64 *)remove_bodyguard_slot(tracked_entity_slot);
        }
        object_slot_used_mask &= ~(uint8)(1 << tracked_entity_slot);
    }
    if (spawned_entity_state) {
        spawned_entity_state[3] = 0u;
        spawned_entity_state[4] = 0u;
        spawned_entity_state[2] = 0u;
        spawned_entity_state[3] = 0u;
        *spawned_entity_state = 0u;
        spawned_entity_state[1] = 0u;
    }
    *(uint64 *)(get_tracked_entity_slot(arg_1, tracked_entity_slot) + 8) = 0;
    result = (uint64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    *result = 0;
    ++game_native_call_count;
    return result;
}

// Unpacks a bit mask into the flag bytes of an entity's record.
int64 set_entity_record_flags(int arg_1, int64 tracked_entity_slot, int64 text, int arg_2) {
    int64 result;
    Vec128 vector_1; // rcx OVERLAPPED
    int64 value_1;   // r8 OVERLAPPED
    int64 value_2;
    int64 value_3;

    if (arg_2 >= 0) {
        vector_1.m128i_i64[1] = (uint32)arg_2;
        result = get_spawned_entity_state(2 * (uint32)(arg_1 != 0) + 1, tracked_entity_slot, (int64 *)text, 1);
        if (result) {
            value_2 = vector_1.m128i_u32[2];
            value_3 = vector_1.m128i_u32[2];
            vector_1.m128i_i64[0] = vector_1.m128i_u32[2];
            LOW8(value_2) = (uint8)vector_1.m128i_i8[8] >> 1;
            LOW8(value_3) = (uint8)vector_1.m128i_i8[8] >> 2;
            vector_1.m128i_i8[0] = (uint8)vector_1.m128i_i8[8] >> 3;
            AT(uint32, result, 58) = v_pinsrb(v_pinsrb(v_pinsrb((Vec128)vector_1.m128i_u32[2], *(Vec128 *)(&value_1 - 1), 1),
                                                       *(Vec128 *)((char *)&vector_1 - 8), 2),
                                              vector_1, 3)
                                         .m128i_u32[0] &
                                     v_pbroadcastb((Vec128)1u).m128i_u32[0];
        }
    }
    return result;
}

// Finds the next empty slot among 32 placed objects.
int64 has_free_object_slot(void) {
    int current_spooner_slot_cursor;
    uint32 i;

    current_spooner_slot_cursor = spooner_slot_cursor;
    for (i = 0; i != 32; ++i) {
        if (!get_entity_from_handle((uint64 *)(spawned_entity_handles + 16 * (((uint8)current_spooner_slot_cursor + (uint8)i) & 0x1Fu)))) {
            spooner_slot_cursor = current_spooner_slot_cursor + i;
            return i < 0x20;
        }
    }
    return i < 0x20;
}

// Saves an extra value for an entity according to its kind.
int64 store_entity_extra_value(int64 arg_1, uint32 tracked_entity_slot, uint32 arg_2) {
    int64 tracked_entity_slot_2, current_entity_extra_value_table, value_1, result;

    tracked_entity_slot_2 = get_tracked_entity_slot(arg_1, tracked_entity_slot);
    if ((uint32)arg_1 == 4) {
        set_vehicle_scale_request((int128 *)tracked_entity_slot_2, arg_2);
    } else if ((uint32)arg_1 == 2) {
        current_entity_extra_value_table = entity_extra_value_table;
        value_1 = 32LL * (int)tracked_entity_slot;
        AT(uint64, entity_extra_value_table, value_1) = *(uint64 *)tracked_entity_slot_2;
        result = AT(uint64, tracked_entity_slot_2, 8);
        *(uint64 *)(current_entity_extra_value_table + value_1 + 8) = result;
        *(uint32 *)(current_entity_extra_value_table + value_1 + 24) = arg_2;
    } else {
        return (int64)remember_last_edit((uint32)arg_1, tracked_entity_slot, arg_2);
    }
    return result;
}

// Returns the live entity of a list index and its kind. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 get_listed_entity(int64 arg_1, int *pointer_1, uint32 *pointer_2) {
    int64 value_1, entity, result;
    uint32 value_2;
    int value_3, value_4, value_5, is_entity_vehicle_2, is_in_spawned_list_2;
    char *spawned_entity_slot;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    value_2 = arg_1;
    spawned_entity_slot = get_spawned_entity_slot(arg_1, buffer_1);
    if (*(uint128 *)spawned_entity_slot == 0)
        entity = 0;
    else
        entity = get_entity_from_handle(spawned_entity_slot);
    if ((int)arg_1 >= 32) {
        value_3 = 2;
        if ((uint32)arg_1 >= 0x40)
            value_3 = (((uint32)arg_1 | 0x400000000uLL) - 72) >> 32;
        *pointer_1 = value_3;
        if ((uint32)arg_1 >= 0x40)
            value_2 = arg_1 + 8 * ((uint32)arg_1 < 0x48) - 72;
        else
            value_2 = arg_1 - 32;
    } else {
        *pointer_1 = 1;
    }
    *pointer_2 = value_2;
    if (!entity || (uint32)is_entity_owned_by_online(entity) || is_held_entity(spawned_entity_slot))
        return 0;
    value_4 = AT(uint8, entity, 48);
    if (*pointer_1 == 4) {
        if ((uint8)value_4 != 2)
            return 0;
        is_entity_vehicle_2 = is_entity_vehicle(entity);
        result = 0;
        if (is_entity_vehicle_2)
            return entity;
    } else {
        if (*pointer_1 == 2) {
            if ((uint8)value_4 == 3 && (uint32)is_ped_safe_to_use(entity)) {
                value_5 = spawned_ped_first_mask | spawned_ped_second_mask;
                result = 0;
                if (!_bittest(&value_5, *pointer_2))
                    return entity;
                return result;
            }
            return 0;
        }
        if ((uint8)value_4 != 4)
            return 0;
        is_in_spawned_list_2 = is_in_spawned_list(spawned_entity_slot);
        result = 0;
        if (!is_in_spawned_list_2)
            return entity;
    }
    return result;
}

// Counts used object entries and ready vehicle records.
int64 count_occupied_spooner_slots(void) {
    uint32 value_1;
    int64 i, j;
    int value_2;

    value_1 = 0;
    for (i = 0; i != 512; i += 16)
        value_1 -= (get_entity_from_handle((uint64 *)(i + spawned_entity_handles)) == 0) - 1;
    for (j = 0; j != 864; j += 216) {
        value_2 = 0;
        if (AT(uint32, spawn_parent_table, j)) {
            if (*(uint32 *)(spawn_parent_table + j + 168))
                value_2 = *(uint32 *)(spawn_parent_table + j + 4) == 0;
        }
        value_1 += value_2;
    }
    return value_1;
}

// Marks a slot as gone, applies a native to its object and records the change.
int64 hide_spooner_slot_object(uint32 arg_1, uint32 tracked_entity_slot, uint8 *pointer_1) {
    int64 spawned_entity_state;
    bool value_1;
    char value_2;
    int64 *tracked_entity_slot_2;
    uint8 buffer_1[26];

    tracked_entity_slot_2 = (int64 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_2, 0);
    if (spawned_entity_state)
        AT(uint8, spawned_entity_state, 62) = 0;
    call_native_int(NATIVE_DETACH_ENTITY, (int128 *)tracked_entity_slot_2, 4, 1, 1, 0);
    capture_entity_properties(arg_1, tracked_entity_slot, tracked_entity_slot_2, buffer_1);
    value_1 = pointer_1 == 0;
    if (!pointer_1)
        pointer_1 = buffer_1;
    value_2 |= value_1 | 2;
    return apply_entity_state(arg_1, tracked_entity_slot, pointer_1);
}

// Checks whether an entity is in the 32 entry tracked list.
int64 is_tracked_menu_entity(int64 ped) {
    uint32 value_1, value_3;
    int value_2;
    int64 i;

    value_1 = 0;
    value_2 = 67;
    for (i = 0; i != 768; i += 24) {
        value_3 = *(uint8 *)(menu_job_work_area + i + 16);
        if ((value_3 > 6 || !_bittest(&value_2, value_3)) && get_entity_from_handle((uint64 *)(i + menu_job_work_area)) == ped)
            return 1;
    }
    return value_1;
}

// ============================================================================
//  Map Saving And Loading
// ============================================================================

// Loads the next entries of a saved map or spawn file and reports results. Careful: this C does not know where
// the original gets xmm1 from; the ELF uses the exact code.
int64 load_spawn_file_step(uint32 arg_1, uint32 arg_2, double amount_1) {
    Vec128 vector_1, vector_2;
    int64 current_spawn_file_list_data, model_hash, current_garage_file_io_request, current_spawn_file_list_data_2, value_5, value_8,
        value_9, value_10, i, value_22, current_spawn_queue_state, value_24, value_26, value_27;
    int64 value_29, current_saved_list_header, value_42, value_43, value_44, value_45, value_46, value_48, current_captured_outfit_buffer,
        current_local_player_slot_table_2, value_57, value_58, value_59, current_spawn_file_list_data_3;
    uint16 value_1;
    uint32 value_2, value_3, value_4, value_12, value_14, value_15, value_19, value_56, value_60;
    char value_6, value_11, value_13;
    uint8 value_7;
    int validate_saved_attachment_tree_2, are_handles_equal_1bfc0d_2;
    bool value_16, value_18, value_32, value_40;
    int value_17, value_20, request_garage_car_spawn_2, value_21, value_23, j, value_25, value_28, value_30, value_31, value_33,
        player_position, value_34, player_position_2;
    int value_35, value_36, value_37, value_38, value_39, current_spawn_file_entry_state, value_47, value_49, value_50, favorite_slot,
        toggle_favorite_entry_2, value_52, value_53, value_54;
    int value_55;
    int128 wide_1, wide_2, wide_3, model_hash_2;
    float amount_2, amount_3, amount_4;
    uint64 value_41, value_51;
    char *text_1;
    uint8 *text;
    char *text_2;
    uint128 *pointer_1;
    uint8 *text_3;
    uint8 *text_4;
    uint32 *pointer_2;
    int64 *current_local_player_slot_table;
    uint8 *text_5;
    uint32 *current_saved_list_header_2;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    current_spawn_file_list_data = spawn_file_list_data;
    value_1 = AT(uint16, spawn_file_list_data, 96);
    value_2 = arg_2;
    value_3 = arg_1;
    text_1 = (char *)(spawn_file_list_data + 104);
    current_spawn_file_list_data_3 = spawn_file_list_data;
    if (arg_1 == 1) {
        if ((uint32)is_model_allowed(AT(uint64, spawn_file_list_data, 80))) {
            text = translate_text("Model unavailable");
            set_game_text_translated(text);
            return 0;
        }
        value_58 = value_1;
        value_4 = 0;
        if ((uint16)(value_1 - 1) <= 0xFEu) {
            current_spawn_file_list_data = current_spawn_file_list_data_3;
            if (!DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
                !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage &&
                !outfit_apply_stage && !(menu_command_code | outfit_file_request)) {
                current_captured_outfit_buffer = captured_outfit_buffer;
                *(uint64 *)captured_outfit_buffer = AT(uint64, current_spawn_file_list_data_3, 80);
                AT(uint32, current_captured_outfit_buffer, 12) = AT(uint32, current_spawn_file_list_data, 88);
                value_54 = value_58;
                AT(uint16, current_captured_outfit_buffer, 10) = value_1;
                AT(uint16, current_captured_outfit_buffer, 8) = 0;
                memcpy((uint128 *)(current_captured_outfit_buffer + 16), text_1, (uint32)(8 * value_54));
                current_spawn_file_list_data = current_spawn_file_list_data_3;
                menu_command_code = arg_2 + 16;
                value_17 = 1;
                goto LABEL_57;
            }
            if (arg_2 || !is_menu_open || menu_page_number != 245 || spawn_file_page_id || spawn_file_state != 1 ||
                spawn_file_menu_generation != menu_page_open_count ||
                (player_position = get_player_position(&model_hash_2, &wide_3),
                 current_spawn_file_list_data = current_spawn_file_list_data_3, !player_position) ||
                (are_handles_equal_1bfc0d_2 = are_handles_equal_1bfc0d(&model_hash_2, &spawn_file_tracked_entity),
                 current_spawn_file_list_data = current_spawn_file_list_data_3, !are_handles_equal_1bfc0d_2) ||
                HIGH8(spawn_file_load_flags)) {
                value_17 = 0;
                goto LABEL_57;
            }
            spooner_int_2fff00 = spawn_file_load_step;
            spawn_file_loaded_at = menu_frame_counter;
            spawn_file_loaded_entity = model_hash_2;
            spawn_file_loaded_page = 0;
            spawn_file_load_flags = 257;
            return 2;
        }
        value_17 = 0;
    LABEL_56:
        current_spawn_file_list_data = current_spawn_file_list_data_3;
        goto LABEL_57;
    }
    value_59 = arg_2;
    value_58 = value_1;
    if (arg_1 == 2 && value_1 < 0xFBu) {
        model_hash = AT(uint64, spawn_file_list_data, 80);
        value_4 = 0;
        if ((int)find_vehicle_table_index(model_hash) >= 0 && !is_garage_spawn_pending) {
            current_garage_file_io_request = garage_file_io_request;
            current_spawn_file_list_data_2 = current_spawn_file_list_data_3;
            value_5 = value_58;
            *(uint64 *)garage_file_io_request = model_hash;
            AT(uint16, current_garage_file_io_request, 8) = value_1;
            value_2 = value_59;
            value_6 = 1;
            value_7 = AT(uint8, current_spawn_file_list_data_2, 98);
            value_8 = 0;
            if (value_7 >= 0xBu)
                value_7 = 0;
            AT(uint8, current_garage_file_io_request, 10) = value_7;
            while (value_5 != value_8) {
                *(uint32 *)(current_garage_file_io_request + 4 * value_8 + 16) = *(uint32 *)&text_1[8 * value_8];
                ++value_8;
            }
            request_garage_car_spawn_2 = request_garage_car_spawn(10);
            current_spawn_file_list_data = current_spawn_file_list_data_3;
            value_17 = request_garage_car_spawn_2;
            value_4 = 0;
            goto LABEL_88;
        }
        value_17 = 0;
    LABEL_48:
        value_2 = value_59;
        goto LABEL_56;
    }
    if (arg_1 < 4) {
        value_18 = value_1 < 0x1001u;
        value_6 = 1;
        value_4 = 0;
        if (arg_1 == 3 && value_18) {
            value_19 = AT(uint32, spawn_file_list_data, 100);
            value_20 = value_58 - value_19;
            value_56 = value_19;
            if ((uint32)value_58 >= value_19) {
                if (arg_2) {
                    if (!outfit_file_request)
                        goto LABEL_107;
                } else if (!AT(uint32, saved_list_header, 4)) {
                LABEL_107:
                    value_35 = 256;
                    value_60 = arg_1;
                    if (value_20 < 256)
                        value_35 = value_20;
                    if (value_56) {
                        value_36 = spooner_int_2fff40;
                    } else {
                        spooner_int_2fff44 = 0;
                        spooner_int_2fff40 = 0;
                        spawn_file_entry_state = 0;
                        value_36 = 0;
                        wide_2 = AT(uint128, spawn_file_list_data, 31);
                        spawn_file_name = AT(uint128, spawn_file_list_data, 16);
                        *(int128 *)((char *)&spawn_file_name + 15) = wide_2;
                        spooner_byte_2e1db3 = 0;
                    }
                    pointer_2 = 0;
                    value_37 = value_36;
                    value_38 = value_36;
                    value_39 = value_36;
                    value_55 = value_35;
                    current_saved_list_header_2 = (uint32 *)(value_35 & (uint32) ~(value_35 >> 31));
                    while (pointer_2 != current_saved_list_header_2) {
                        if ((uint32)is_model_allowed(*(uint64 *)&text_1[8 * (uint64)pointer_2])) {
                            current_spawn_file_list_data = current_spawn_file_list_data_3;
                        } else {
                            current_local_player_slot_table = (int64 *)local_player_slot_table;
                            current_saved_list_header = saved_list_header;
                            current_spawn_file_list_data = current_spawn_file_list_data_3;
                            value_40 = 1;
                            value_41 = 0;
                            value_39 = value_37;
                            while (value_40 && value_41 < 0x9BC) {
                                value_42 = *current_local_player_slot_table;
                                value_43 = *(uint64 *)&text_1[8 * (uint64)pointer_2];
                                if (*current_local_player_slot_table == value_43 && value_39 <= 4095) {
                                    value_44 = value_39++;
                                    value_37 = value_39;
                                    spooner_int_2fff40 = value_39;
                                    *(uint16 *)(current_saved_list_header + 2 * value_44 + 8) = value_41;
                                }
                                value_40 = value_42 != value_43;
                                ++value_41;
                                current_local_player_slot_table = (int64 *)((char *)current_local_player_slot_table + 12);
                            }
                            if (value_40) {
                                if (value_37 <= 4095) {
                                    value_45 = *(uint64 *)&text_1[8 * (uint64)pointer_2];
                                    if (value_45) {
                                        if (spawn_file_entry_state <= 511) {
                                            if ((uint32)call_native_one_argument(NATIVE_IS_MODEL_VALID,
                                                                                 *(uint64 *)&text_1[8 * (uint64)pointer_2]) &&
                                                (uint32)call_native_one_argument(NATIVE_IS_MODEL_A_PED, value_45)) {
                                                current_spawn_file_entry_state = spawn_file_entry_state;
                                                value_46 = value_37++;
                                                *(uint64 *)(long_2e1db8 + 8LL * spawn_file_entry_state) = value_45;
                                                spawn_file_entry_state = current_spawn_file_entry_state + 1;
                                                *(uint16 *)(saved_list_header + 2 * value_46 + 8) = current_spawn_file_entry_state + 2492;
                                            }
                                            current_spawn_file_list_data = current_spawn_file_list_data_3;
                                        }
                                    }
                                }
                                value_39 = value_37;
                                spooner_int_2fff40 = value_37;
                            }
                        }
                        pointer_2 = (uint32 *)((char *)pointer_2 + 1);
                    }
                    value_47 = spooner_int_2fff44;
                    value_2 = value_59;
                    current_saved_list_header_2 = (uint32 *)saved_list_header;
                    if ((uint32)value_59) {
                        value_48 = value_38;
                        value_49 = spooner_int_2fff44;
                        value_57 = value_39;
                        current_local_player_slot_table_2 = local_player_slot_table;
                        while (value_48 < value_57) {
                            value_50 = 0;
                            value_51 = *((uint16 *)current_saved_list_header_2 + value_48 + 4);
                            if (value_51 <= 0x9BB) {
                                favorite_slot = find_favorite_slot(*(uint64 *)(current_local_player_slot_table_2 + 12 * value_51));
                                current_spawn_file_list_data = current_spawn_file_list_data_3;
                                if (favorite_slot < 0) {
                                    toggle_favorite_entry_2 = toggle_favorite_entry(value_51);
                                    current_spawn_file_list_data = current_spawn_file_list_data_3;
                                    value_50 = toggle_favorite_entry_2;
                                }
                            }
                            value_49 += value_50;
                            value_2 = value_59;
                            ++value_48;
                            spooner_int_2fff44 = value_49;
                        }
                        value_47 = value_49;
                    }
                    value_52 = value_56 + value_55;
                    if (!value_2 && value_52 >= (int)value_58) {
                        *current_saved_list_header_2 = value_39;
                        value_17 = 1;
                        value_3 = value_60;
                        goto LABEL_105;
                    }
                    value_17 = 1;
                    value_53 = 0;
                    if (value_52 < (int)value_58) {
                        value_6 = 0;
                        value_4 = 1;
                    LABEL_147:
                        value_3 = value_60;
                        value_2 = value_59;
                        goto LABEL_88;
                    }
                    if (value_47) {
                        save_outfits_config();
                        value_53 = spooner_int_2fff44;
                    }
                    text_5 = translate_text("added to my favorites:");
                    set_spawn_status_text(&spawn_file_status_text, text_5, value_53);
                    value_3 = value_60;
                    value_4 = 0;
                    goto LABEL_48;
                }
            }
        }
    LABEL_87:
        value_17 = 0;
        goto LABEL_88;
    }
    current_saved_list_header_2 = (uint32 *)(spawn_file_list_data + 19752);
    validate_saved_attachment_tree_2 = 0;
    if (!(*(uint32 *)spawn_queue_state | is_garage_spawn_pending)) {
        validate_saved_attachment_tree_2 = validate_saved_attachment_tree(current_saved_list_header_2, arg_1);
        current_spawn_file_list_data = current_spawn_file_list_data_3;
    }
    value_9 = AT(uint32, current_spawn_file_list_data, 19752);
    value_10 = current_spawn_file_list_data + 19784;
    text_2 = (char *)(current_spawn_file_list_data + 19851);
    for (i = 0;; ++i) {
        if (!validate_saved_attachment_tree_2) {
            value_4 = 0;
            write_log_line("sx: load kind %d: %d entries (%d left out by the helper): %d", value_3, value_9,
                           AT(uint32, current_spawn_file_list_data, 19760), 0);
            current_spawn_file_list_data = current_spawn_file_list_data_3;
        LABEL_86:
            value_6 = 1;
            goto LABEL_87;
        }
        if (value_9 == i)
            break;
        value_11 = *(text_2 - 5);
        validate_saved_attachment_tree_2 = 0;
        if ((uint8)(value_11 - 1) <= 2u && *(text_2 - 1) >= -3 && (int)value_9 > *(text_2 - 1) && i != *(text_2 - 1)) {
            value_12 = *(uint16 *)(text_2 - 7);
            if (value_12 + *(uint16 *)(text_2 - 9) <= 0x800 && (uint8) * (text_2 - 3) <= 5u &&
                (uint16)(*(uint16 *)(text_2 - 11) - 10) <= 0x3DEu) {
                value_13 = *text_2;
                if (value_11 == 1) {
                    value_14 = (2 * value_13) & 2;
                    value_15 = value_12 - value_14;
                    if (value_12 < value_14)
                        goto LABEL_25;
                    if (value_12 == value_14) {
                    LABEL_28:
                        value_16 = (~value_13 & 0xC) != 0;
                    } else if (value_15 < 3) {
                    LABEL_25:
                        value_16 = 0;
                    } else {
                        value_16 = 0;
                        if ((value_12 & 1) != 0 && value_15 <= 0x1FF)
                            goto LABEL_28;
                    }
                } else {
                    value_16 = (uint16)value_12 < 0xFBu && value_13 == 0;
                }
                validate_saved_attachment_tree_2 = value_16;
            }
        }
        text_2 += 96;
    }
    value_21 = AT(uint32, current_spawn_file_list_data, 19760);
    value_22 = 0;
    value_60 = value_3;
    write_log_line("sx: load kind %d: %d entries (%d left out by the helper): %d", value_3, value_9, value_21, 1);
    current_spawn_queue_state = spawn_queue_state;
    value_23 = 0;
    memset((void *)spawn_queue_state, 0, 0x7A8u);
    while (value_22 < (int)*current_saved_list_header_2) {
        for (j = value_22;; j = *(char *)(value_10 + value_24 + 66)) {
            if (j < 0) {
                value_25 = *(uint8 *)(current_spawn_queue_state + value_22 + 1192) == 0;
                goto LABEL_67;
            }
            value_24 = 96LL * (uint32)j;
            if ((uint32)is_model_allowed(AT(uint64, value_10, value_24)))
                break;
        }
        *(uint8 *)(current_spawn_queue_state + value_22 + 1192) = 3;
        value_25 = 0;
    LABEL_67:
        value_23 += value_25;
        ++value_22;
    }
    if (!value_23) {
        text_3 = translate_text("Model unavailable");
        set_game_text_translated(text_3);
        value_3 = value_60;
        value_2 = value_59;
        current_spawn_file_list_data = current_spawn_file_list_data_3;
        value_4 = 0;
        goto LABEL_86;
    }
    if (value_60 == 4) {
        current_spawn_file_list_data = current_spawn_file_list_data_3;
        value_26 = 0;
        pointer_1 = (uint128 *)(spawn_file_list_data + 16);
        value_17 = 1;
        do {
            value_27 = value_26 + 1264;
            if (value_26 == 10112) {
                AT(uint64, spawn_queue_state, 1288) = 0;
                text_4 = translate_text("Unload a Spooner map first");
                set_game_text_translated(text_4);
                current_spawn_file_list_data = current_spawn_file_list_data_3;
                value_4 = 0;
                value_6 = 1;
                value_17 = 0;
                goto LABEL_147;
            }
            value_28 = *(uint32 *)(current_spawn_queue_state + value_26 + 1960);
            value_26 += 1264;
        } while (value_28);
        value_29 = current_spawn_queue_state + value_27 + 696;
        AT(uint32, value_29, 36) = 0;
        wide_1 = pointer_1[1];
        AT(uint128, value_29, 4) = *pointer_1;
        *(uint128 *)(current_spawn_queue_state + value_27 + 716) = wide_1;
        AT(uint8, value_29, 35) = 0;
        value_30 = AT(uint32, current_spawn_queue_state, 12072);
        value_31 = value_30 + 1;
        value_32 = value_30 == 0x7FFFFFFF;
        value_33 = 1;
        if (!value_32)
            value_33 = value_31;
        AT(uint32, current_spawn_queue_state, 12072) = value_33;
        *(uint32 *)value_29 = value_33;
        current_spawn_queue_state = spawn_queue_state;
        AT(uint64, spawn_queue_state, 1288) = value_29;
    } else {
        current_spawn_file_list_data = current_spawn_file_list_data_3;
        value_17 = 1;
    }
    value_3 = value_60;
    *(uint32 *)current_spawn_queue_state = 1;
    vector_2 = v_pblendd(v_pcmpeqd(vector_1, vector_1), (Vec128)value_3, 1);
    vector_2.m128i_i32[3] = menu_frame_counter;
    AT(Vec128, current_spawn_queue_state, 4) = vector_2;
    if (value_3 == 4) {
        amount_2 = AT(float, current_spawn_file_list_data, 19772);
        if (AT(float, current_spawn_file_list_data, 19768) != 0.0 || amount_2 != 0.0) {
            LOW32(current_saved_list_header_2) = AT(uint32, current_spawn_file_list_data, 19768);
            *(float *)&value_57 = amount_2;
            player_position_2 = get_player_position(&model_hash_2, &amount_3);
            current_spawn_file_list_data = current_spawn_file_list_data_3;
            if (player_position_2) {
                if ((float)((float)((float)(amount_3 - *(float *)&current_saved_list_header_2) *
                                    (float)(amount_3 - *(float *)&current_saved_list_header_2)) +
                            (float)((float)(amount_4 - *(float *)&value_57) * (float)(amount_4 - *(float *)&value_57))) > 40000.0) {
                    get_vehicle_or_self_entity(&model_hash_2, &wide_3);
                    record_trailer_chain((int64 *)&wide_3);
                    set_entity_position(&wide_3, *(float *)&current_saved_list_header_2, *(float *)&value_57,
                                        AT(float, current_spawn_file_list_data_3, 19776), 1000000000.0);
                    value_3 = value_60;
                    move_entity_with_trailers(&wide_3, 1, *(float *)&current_saved_list_header_2, *(float *)&value_57,
                                              AT(float, current_spawn_file_list_data_3, 19776));
                    current_spawn_file_list_data = current_spawn_file_list_data_3;
                    AT(uint32, spawn_queue_state, 16) = menu_frame_counter + 60;
                }
            }
        }
    }
    value_2 = value_59;
LABEL_105:
    value_4 = 0;
LABEL_57:
    value_6 = 1;
LABEL_88:
    write_log_line("cxml: load kind %d mode %d model %x n %d pad %d: %d", value_3, value_2, AT(uint64, current_spawn_file_list_data, 80),
                   value_58, AT(uint32, current_spawn_file_list_data, 100), value_17);
    value_34 = value_2 | value_3 ^ 3;
    if (!(value_17 | value_34) && !AT(uint32, saved_list_header, 4))
        *(uint32 *)saved_list_header = 0;
    if (((uint8)value_6 & (value_34 != 0)) == 1) {
        if (value_17)
            play_ui_sound(3);
        else
            show_refusal_message(0);
    }
    ++game_native_call_count;
    return value_4;
}

// Probably: calls a continuation when a load is flagged.
int64 poll_pending_map_load(void) {
    int64 result;

    if ((uint64)animation_request_state == 2 && !paired_animation_index) {
        if (animation_run_stage)
            return park_running_animations();
    }
    return result;
}

// Checks a saved set of entries has valid parents and no cycles.
int64 validate_saved_attachment_tree(uint32 *pointer_1, uint32 arg_1) {
    uint64 value_1, value_2;
    int64 result;
    int value_3;
    uint8 value_4;
    char value_5, value_6;
    uint32 value_7;
    Vec256 vector_1, vector_2;
    int64 value_8;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = *pointer_1;
    result = 0;
    if ((uint32)(value_1 - 73) >= 0xFFFFFFB8 && arg_1 < 6 &&
        (arg_1 != 5 || *((uint8 *)pointer_1 + 94) == 2 && *((uint8 *)pointer_1 + 98) == 0xFF)) {
        value_8 = 0;
        pointer_2 = pointer_1 + 8;
        value_2 = 0;
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        while (value_2 != value_1) {
            value_3 = SBYTE2(pointer_2[24 * value_2 + 16]);
            if (value_3 < -3 || (int)value_1 <= value_3 || (value_3 & 0x80u) != 0 && arg_1 == 5 && value_2 && (uint8)value_3 != 0xFE)
                break;
            pointer_3 = &pointer_2[24 * value_2];
            value_4 = *((uint8 *)pointer_3 + 68);
            if (value_4 > 2u || (value_4 || pointer_1[value_2 + 3784]) && *((uint8 *)pointer_3 + 62) != 1)
                break;
            value_5 = *((uint8 *)pointer_3 + 63);
            if ((value_5 & 0x60) != 0 && ((value_3 & 0x80u) != 0 || BYTE2(pointer_2[24 * value_3 + 15]) != 2))
                break;
            if ((value_5 & 0x20) != 0) {
                if ((value_5 & 0x50) != 0)
                    break;
                if (*((uint8 *)pointer_3 + 62) != 2)
                    break;
                value_6 = *((uint8 *)vector_1.m256_f32 + SBYTE2(pointer_2[24 * value_2 + 16]));
                *((uint8 *)vector_1.m256_f32 + SBYTE2(pointer_2[24 * value_2 + 16])) = value_6 + 1;
                if (value_6)
                    break;
            }
            value_7 = 0;
            while (value_3 >= 0) {
                if (value_2 == value_3 || value_3 >= (int)value_1 || value_7 >= (uint32)value_1)
                    return value_2 >= value_1;
                ++value_7;
                value_3 = SBYTE2(pointer_2[24 * value_3 + 16]);
            }
            ++value_2;
        }
        return value_2 >= value_1;
    }
    return result;
}

extern _UNKNOWN loc_A;

// Appends an entity with its outfit and attachment data to the save list.
int64 add_entity_to_map_save(int arg_1, int tracked_entity_slot, int64 *pointer_1, int arg_2, int64 arg_3, int *pointer_2,
                             double amount_1) {
    int64 result, value_2, spawned_entity_state, model_hash, i, entity, entity_2, current_spawn_file_list_data, value_9,
        current_spawn_file_list_data_2, value_10, value_12, value_15, value_16;
    int64 current_animation_run_stage, j, value_19, current_parked_animation_list, value_24, value_25, entity_3, entity_4, value_27,
        value_29, current_garage_file_io_request, value_34, current_spawn_file_list_data_3, value_38;
    int64 value_39, value_43, current_spawn_file_list_data_4;
    bool value_1, value_5;
    int value_3, vehicle_scale_percent, value_7, scenario_type, value_11, current_animation_request_state, value_17,
        current_paired_animation_index, value_18, current_animation_primary_id, value_22, value_23, value_26, capture_ped_appearance_2;
    int capture_ped_appearance_3, value_28, value_30, save_outfit_tag_maps_2, value_31, value_33, value_35, value_36, value_37, value_40,
        value_41, value_42;
    char value_4, value_6, value_8, value_13, value_14;
    int16 vehicle_scale_percent_2;
    uint64 value_20;
    uint32 value_21, value_32, parked_animation_index;
    float amount_2;
    Vec256 vector_1;
    int64 *pointer_3;
    int64 *tracked_entity_slot_2;
    uint8 *pointer_4;
    uint64 *pointer_5;
    uint64 *current_animated_ped_handles;
    int *pointer_6;
    int *pointer_7;
    float *pointer_8;
    int *pointer_9;
    int *pointer_10;
    int *pointer_11;
    uint64 buffer_1[4];
    int *pointer_12;
    int *pointer_13;
    int64 *tracked_entity_slot_3;

    result = -1;
    value_1 = AT(uint32, spawn_file_list_data, 19752) <= 0x47u;
    current_spawn_file_list_data_4 = spawn_file_list_data;
    if (!value_1)
        return result;
    tracked_entity_slot_3 = pointer_1;
    if (!get_entity_from_handle(pointer_1))
        return -1;
    pointer_12 = pointer_2;
    LOW32(pointer_13) = arg_2;
    value_2 = current_spawn_file_list_data_4 + 96LL * AT(uint32, current_spawn_file_list_data_4, 19752) + 19784;
    pointer_3 = tracked_entity_slot_3;
    if (arg_1)
        spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, tracked_entity_slot_3, 0);
    else
        spawned_entity_state = 0;
    AT(uint128, value_2, 64) = 0u;
    AT(uint128, value_2, 80) = 0u;
    AT(uint128, value_2, 32) = 0u;
    AT(uint128, value_2, 48) = 0u;
    *(uint128 *)value_2 = 0u;
    AT(uint128, value_2, 16) = 0u;
    model_hash = get_model_hash_by_handle(pointer_3);
    value_3 = (int)pointer_13;
    *(uint64 *)value_2 = model_hash;
    AT(uint8, value_2, 62) = value_3;
    AT(uint16, value_2, 56) = 100;
    AT(uint8, value_2, 66) = -1;
    if (arg_3) {
        for (i = 0; i != 23; ++i) {
            value_4 = AT(uint8, arg_3, i);
            if (!value_4)
                break;
            *(uint8 *)(value_2 + i + 72) = value_4;
        }
    }
    tracked_entity_slot_2 = tracked_entity_slot_3;
    call_native_vector_result(NATIVE_GET_ENTITY_COORDS, (int128 *)tracked_entity_slot_3, 1, value_2 + 8);
    get_entity_rotation_degrees(tracked_entity_slot_3, value_2 + 20);
    if (!spawned_entity_state) {
        value_5 = arg_1 == 1 && is_placement_alternate_mode != 0;
        pointer_4 = (uint8 *)(value_2 + 63);
        AT(uint8, value_2, 63) = value_5;
        if (value_3 == 1) {
        LABEL_22:
            entity_2 = get_entity_from_handle(tracked_entity_slot_2);
            if ((uint32)is_ped_safe_to_use(entity_2) &&
                (call_native_int(NATIVE_IS_PED_USING_ANY_SCENARIO, (int128 *)tracked_entity_slot_2, 3, 0, 0, 0) & 1) != 0 &&
                (scenario_type =
                     call_native_int(NATIVE_GET_SCENARIO_TYPE_OF_POINT_PED_IS_USING, (int128 *)tracked_entity_slot_2, 2, 0, 0, 0),
                 scenario_type != 1820677559) &&
                scenario_type) {
                *(uint32 *)(current_spawn_file_list_data_4 + 4LL * AT(uint32, current_spawn_file_list_data_4, 19752) + 34888) =
                    scenario_type;
                value_6 = 1;
                if (spawned_entity_state)
                    goto LABEL_28;
            } else {
                if (spawned_entity_state) {
                    *(uint32 *)(current_spawn_file_list_data_4 + 4LL * AT(uint32, current_spawn_file_list_data_4, 19752) + 34888) =
                        AT(uint32, spawned_entity_state, 76);
                    value_6 = 1;
                    goto LABEL_28;
                }
                *(uint32 *)(current_spawn_file_list_data_4 + 4LL * AT(uint32, current_spawn_file_list_data_4, 19752) + 34888) = 0;
                value_6 = 1;
            }
        LABEL_35:
            value_7 = 0;
            AT(uint16, value_2, 56) = 100;
        LABEL_36:
            value_8 = 0;
            goto LABEL_37;
        }
        if (value_3 != 2) {
            value_6 = 0;
            goto LABEL_35;
        }
    LABEL_21:
        entity = get_entity_from_handle(tracked_entity_slot_2);
        vehicle_scale_percent = get_vehicle_scale_percent(entity);
        LOW8(value_7) = 1;
        value_6 = 0;
        goto LABEL_29;
    }
    pointer_4 = (uint8 *)(value_2 + 63);
    AT(uint8, value_2, 63) = (AT(uint8, spawned_entity_state, 58) != 0) | (2 * (AT(uint8, spawned_entity_state, 59) == 0)) |
                             (4 * (AT(uint8, spawned_entity_state, 60) == 0)) | (8 * (AT(uint8, spawned_entity_state, 61) != 0));
    if (value_3 == 2)
        goto LABEL_21;
    if (value_3 == 1) {
        AT(uint8, value_2, 68) = get_guard_mode_value(spawned_entity_state + 68);
        goto LABEL_22;
    }
    value_6 = 0;
LABEL_28:
    vehicle_scale_percent = AT(int16, spawned_entity_state, 56);
    value_7 = 0;
LABEL_29:
    vehicle_scale_percent_2 = 100;
    if ((uint32)(vehicle_scale_percent - 10) < 0x3DF)
        vehicle_scale_percent_2 = vehicle_scale_percent;
    AT(uint16, value_2, 56) = vehicle_scale_percent_2;
    if (!spawned_entity_state)
        goto LABEL_36;
    value_8 = AT(uint8, spawned_entity_state, 65);
LABEL_37:
    current_spawn_file_list_data = current_spawn_file_list_data_4;
    AT(uint8, value_2, 69) = value_8;
    value_9 = 0;
    current_spawn_file_list_data_2 = spawn_file_list_data;
    value_10 = 16LL * AT(uint32, current_spawn_file_list_data, 19752);
    *(uint128 *)(spawn_file_list_data + value_10 + 36328) = 0u;
    *(uint64 *)(current_spawn_file_list_data_2 + value_10 + 35176) = *tracked_entity_slot_2;
    *(uint64 *)(current_spawn_file_list_data_2 + value_10 + 35184) = tracked_entity_slot_2[1];
    if (spawned_entity_state) {
        value_11 = AT(uint8, spawned_entity_state, 62);
        if (AT(uint8, spawned_entity_state, 62)) {
            value_12 = current_spawn_file_list_data_2 + value_10;
            pointer_5 = (uint64 *)(current_spawn_file_list_data_2 + value_10 + 36328);
            AT(uint8, value_2, 66) = (value_11 == 1) - 3;
            value_13 = 0;
            if ((value_11 == 4 || value_11 == 1) && AT(uint8, spawned_entity_state, 63) < 6u)
                value_13 = AT(uint8, spawned_entity_state, 63);
            AT(uint8, value_2, 64) = value_13;
            value_14 = AT(uint8, value_2, 63) | (16 * (AT(uint8, spawned_entity_state, 64) != 0));
            AT(uint8, value_2, 63) = value_14;
            *pointer_5 = AT(uint64, spawned_entity_state, 16);
            AT(uint64, value_12, 36336) = AT(uint64, spawned_entity_state, 24);
            if (value_11 == 3)
                *pointer_4 = value_14 | 0x40;
            value_15 = -3;
            value_9 = 1120403456;
            while (value_15) {
                *(float *)(value_2 + 4 * value_15 + 44) = (float)*(int *)(spawned_entity_state + 4 * value_15 + 44) / 100.0;
                *(float *)(value_2 + 4 * value_15 + 56) = (float)*(int *)(spawned_entity_state + 4 * value_15 + 56);
                ++value_15;
            }
        }
    }
    if (value_6) {
        value_16 = (uint32)*pointer_12;
        if ((uint32)(value_16 + 2) <= 0x800) {
            value_40 = value_7;
            pointer_13 = (int *)(current_spawn_file_list_data_4 + 4 * value_16 + 26696);
            parked_animation_index = find_parked_animation_index(tracked_entity_slot_2);
            current_animation_run_stage = animation_run_stage;
            current_animated_ped_handles = (uint64 *)animated_ped_handles;
            current_animation_request_state = animation_request_state;
            value_17 = DWORD1(animation_request_state);
            current_paired_animation_index = paired_animation_index;
            value_18 = 0;
            for (j = 0; current_animation_request_state == 2 && !value_17 && !current_paired_animation_index &&
                        j < current_animation_run_stage && !value_18;
                 ++j) {
                if (are_handles_equal(tracked_entity_slot_3, current_animated_ped_handles)) {
                    current_animation_primary_id = animation_primary_id;
                    if (!animation_primary_id)
                        current_animation_primary_id = playing_animation_key;
                    if (!j)
                        current_animation_primary_id = playing_animation_key;
                    pointer_6 = pointer_13;
                    *pointer_13 = current_animation_primary_id;
                    value_19 = 28;
                    if (animation_primary_id)
                        value_19 = 80;
                    if (!j)
                        value_19 = 28;
                    pointer_6[1] = *(uint32 *)((char *)&animation_request_state + value_19);
                    current_animation_request_state = animation_request_state;
                    value_18 = 4 * ((animation_play_variant == 0) + animation_play_variant - 1) + 2 * (animation_loop_option != 0) + 1;
                    value_17 = DWORD1(animation_request_state);
                    current_paired_animation_index = paired_animation_index;
                } else {
                    current_paired_animation_index = 0;
                    value_17 = 0;
                    current_animation_request_state = 2;
                    value_18 = 0;
                }
                current_animated_ped_handles += 2;
            }
            if ((parked_animation_index & 0x80000000) == 0 && value_18 == 0) {
                current_parked_animation_list = parked_animation_list;
                pointer_7 = pointer_13;
                tracked_entity_slot_2 = tracked_entity_slot_3;
                value_20 = (uint64)parked_animation_index << 6;
                value_21 = *(uint32 *)(parked_animation_list + value_20 + 16);
                *pointer_13 = value_21;
                pointer_7[1] = *(uint32 *)(current_parked_animation_list + value_20 + 20);
                value_18 = 2 * (*(uint8 *)(current_parked_animation_list + value_20 + 59) & 7) + 1;
            } else {
                tracked_entity_slot_2 = tracked_entity_slot_3;
                if (!value_18) {
                    value_22 = 0;
                    goto LABEL_78;
                }
                value_21 = *pointer_13;
            }
            value_22 = 0;
            if (value_21) {
                value_23 = 0;
                if ((value_18 & 0xC) != 0xC) {
                    *(uint128 *)vector_1.m256_f32 = *(uint128 *)tracked_entity_slot_2;
                    *(uint64 *)&vector_1.m256_f32[4] = value_21;
                    value_24 = (uint32)pointer_13[1];
                    memset(buffer_1, 0, sizeof(buffer_1));
                    *(uint64 *)&vector_1.m256_f32[6] = value_24;
                    value_39 = 1;
                    call_native_guarded(NATIVE_IS_ENTITY_PLAYING_ANIM, &vector_1, 5u, buffer_1);
                    value_23 = 2 * (buffer_1[0] & 1);
                    if ((buffer_1[0] & 1) == 0)
                        value_18 = 0;
                    value_22 = value_18;
                }
            LABEL_79:
                value_25 = *(uint64 *)value_2;
                value_41 = value_22;
                parked_animation_index = value_23;
                value_43 = value_25;
                value_42 = value_23 + *pointer_12;
                entity_3 = get_entity_from_handle(tracked_entity_slot_2);
                entity_4 = entity_3;
                value_26 = 0;
                if (entity_3)
                    value_27 = AT(uint64, entity_3, 32);
                else
                    value_27 = 0;
                value_9 = 0;
                memset(&vector_1, 0, sizeof(vector_1));
                if (!(uint32)is_valid_pointer(value_27))
                    goto LABEL_103;
                if (!(uint32)is_ped_safe_to_use(entity_4))
                    goto LABEL_103;
                has_outfit_config_changed = 1;
                capture_ped_appearance_2 = capture_ped_appearance((int128 *)tracked_entity_slot_2);
                has_outfit_config_changed = 0;
                if (capture_ped_appearance_2 < 0)
                    goto LABEL_103;
                capture_ped_appearance_3 = capture_ped_appearance_2;
                value_28 = AT(uint32, ped_appearance_data, 108);
                if (value_28)
                    pointer_8 = *(float **)(ped_appearance_data + 112);
                else
                    pointer_8 = 0;
                value_29 = AT(uint32, value_27, 104);
                value_30 = game_2EC0430(value_43, 0);
                if (pointer_8) {
                    amount_2 = *pointer_8;
                } else {
                    LOW32(value_43) = 0;
                    value_38 = 3LL * (uint32)active_outfit_base_slot;
                    if (!LOW32(outfit_base_slots[value_38].m256_f32[2]) || *(uint64 *)outfit_base_slots[value_38].m256_f32 != value_29) {
                    LABEL_93:
                        if (value_28 != 1 || !value_30 || (save_outfit_tag_maps_2 = 0, *(uint32 *)pointer_8 != value_30))
                            save_outfit_tag_maps_2 = save_outfit_tag_maps(ped_appearance_data, capture_ped_appearance_3);
                        buffer_1[0] = (uint32)captured_outfit_header;
                        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, buffer_1, 1u, &vector_1);
                        if ((uint32)(save_outfit_tag_maps_2 - 256) >= 0xFFFFFF01) {
                            tracked_entity_slot_2 = tracked_entity_slot_3;
                            if (2 * save_outfit_tag_maps_2 < 2048 - value_42) {
                                value_31 = value_43;
                                value_26 = (2 * save_outfit_tag_maps_2) | 1;
                                pointer_9 = &pointer_13[parked_animation_index];
                                *pointer_9 = value_43;
                                memcpy(pointer_9 + 1, (char *)outfit_work_buffer, (uint32)(8 * save_outfit_tag_maps_2));
                                write_log_line("sx: ped %x wears its own look: base %x, %d pairs", *tracked_entity_slot_2, value_31,
                                               save_outfit_tag_maps_2);
                                goto LABEL_103;
                            }
                        } else {
                            tracked_entity_slot_2 = tracked_entity_slot_3;
                            if (save_outfit_tag_maps_2 <= 0) {
                                value_26 = 0;
                            LABEL_103:
                                pointer_10 = pointer_12;
                                value_32 = parked_animation_index + value_26;
                                LOW8(value_7) = value_40;
                                AT(uint8, value_2, 67) = value_41;
                                value_33 = *pointer_10;
                                AT(uint16, value_2, 58) = *pointer_10;
                                AT(uint16, value_2, 60) = value_32;
                                *pointer_10 = value_33 + value_32;
                                goto LABEL_104;
                            }
                        }
                        value_26 = 0;
                        write_log_line("sx: ped %x: no room for its outfit (%d pairs)", *tracked_entity_slot_2, save_outfit_tag_maps_2);
                        goto LABEL_103;
                    }
                    amount_2 = outfit_base_slots[value_38].m256_f32[4];
                }
                *(float *)&value_43 = amount_2;
                goto LABEL_93;
            }
        LABEL_78:
            value_23 = 0;
            goto LABEL_79;
        }
    }
LABEL_104:
    if (!(uint8)value_7) {
    LABEL_108:
        result = AT(uint32, current_spawn_file_list_data_4, 19752);
        AT(uint32, current_spawn_file_list_data_4, 19752) = result + 1;
        return result;
    }
    if (!(uint32)save_current_car_to_garage((int128 *)tracked_entity_slot_2, &loc_A, *(double *)&value_9))
        return -1;
    pointer_11 = pointer_12;
    current_garage_file_io_request = garage_file_io_request;
    value_34 = (uint32)*pointer_12;
    value_35 = AT(uint16, garage_file_io_request, 8);
    result = -1;
    if ((uint32)(value_34 + value_35) <= 0x800) {
        current_spawn_file_list_data_3 = current_spawn_file_list_data_4;
        AT(uint8, value_2, 63) &= ~8u;
        memcpy((uint128 *)(current_spawn_file_list_data_3 + 4 * value_34 + 26696), (char *)(current_garage_file_io_request + 16),
               (uint32)(4 * value_35));
        value_36 = *pointer_11;
        AT(uint16, value_2, 58) = *pointer_11;
        value_37 = AT(uint16, current_garage_file_io_request, 8);
        AT(uint16, value_2, 60) = value_37;
        AT(uint8, value_2, 65) = AT(uint8, current_garage_file_io_request, 10);
        *pointer_11 = value_37 + value_36;
        goto LABEL_108;
    }
    return result;
}

// Adds one entity to the save list unless already present. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 save_selected_entity(int64 model_hash, int64 arg_1) {
    double amount_1;
    int64 value_1, spawned_entity_slot, model_hash_2, entity, value_5;
    uint32 value_2;
    int value_3, tracked_entity_slot, value_4;
    uint8 *pointer_1;
    int64 *model_hash_3;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    buffer_1[0] = 0;
    value_1 = 0;
    value_2 = 0;
    spawned_entity_slot = spawn_file_list_data + 35176;
    pointer_1 = (uint8 *)(spawn_file_list_data + 19846);
    value_5 = AT(uint32, spawn_file_list_data, 19752);
    while (value_5 != value_1) {
        model_hash_2 = model_hash;
        if (is_same_handle(spawned_entity_slot, (uint64 *)model_hash))
            return (uint32)value_1;
        value_3 = *pointer_1 == 2;
        ++value_1;
        spawned_entity_slot += 16;
        pointer_1 += 96;
        value_2 += value_3;
        model_hash = model_hash_2;
    }
    LOW32(value_1) = -1;
    if (value_2 > 7)
        return (uint32)value_1;
    model_hash_3 = (int64 *)model_hash;
    entity = get_entity_from_handle((uint64 *)model_hash);
    if (!(uint32)is_entity_vehicle(entity))
        return (uint32)value_1;
    tracked_entity_slot = find_tracked_entity_slot(model_hash_3, buffer_1);
    value_4 = 0;
    if (tracked_entity_slot >= 0)
        value_4 = buffer_1[0];
    return add_entity_to_map_save(value_4, tracked_entity_slot, model_hash_3, 2, 0, (int *)arg_1, amount_1);
}

// ============================================================================
//  Helpers
// ============================================================================

// Copies a model name without its prop prefix into 39 characters.
int64 copy_object_short_name(int64 arg_1, uint8 *pointer_1) {
    int64 result;
    char value_1;

    if (*pointer_1 == 112 && pointer_1[1] == 114 && pointer_1[2] == 111 && pointer_1[3] == 112 && pointer_1[4] == 95 &&
        pointer_1[5] == 97 && pointer_1[6] == 109)
        pointer_1 += 8 * (pointer_1[7] == 95);
    for (result = 0; result != 39; ++result) {
        value_1 = pointer_1[result];
        if (!value_1)
            break;
        AT(uint8, arg_1, result) = value_1;
    }
    AT(uint8, arg_1, result) = 0;
    return result;
}

// Records an entity's position, rotation, scale and state flags.
int64 capture_entity_transform(int64 entity, int64 arg_1) {
    int64 result;
    float amount_1, amount_2, amount_3;
    uint8 buffer_1[32];

    copy_scaled_entity_matrix(entity, buffer_1);
    decompose_matrix_to_transform(buffer_1, &spooner_data_272760, arg_1, (float *)(arg_1 + 12));
    AT(uint16, arg_1, 24) =
        (int)(float)((float)(sqrtf((float)(amount_3 * amount_3) + (float)((float)(amount_1 * amount_1) + (float)(amount_2 * amount_2))) *
                             100.0) +
                     0.5);
    result = read_entity_state_flags(entity);
    AT(uint8, arg_1, 26) = result;
    return result;
}

// Applies one edited property to the selected object and records undo.
char change_object_property(int64 arg_1, int64 tracked_entity_slot, uint64 *pointer_1, int64 entity) {
    bool value_1, value_8;
    uint32 value_2, value_7, value_9;
    int64 spawned_entity_state, spawned_entity_state_2, value_5, entity_2, entity_3, current_spooner_history_block, value_6, entity_4,
        value_10;
    int16 value_3;
    int value_4;
    int tracked_entity_slot_4;
    float amount_1, amount_2, amount_3;
    int128 wide_1;
    uint64 *tracked_entity_slot_2;
    uint64 *tracked_entity_slot_3;
    uint8 *text;
    uint8 buffer_1[16];
    uint128 buffer_2[2];
    int64 *entity_5;

    value_1 = AT(uint32, arg_1, 4) == 0;
    entity_5 = (int64 *)entity;
    value_2 = 2 * !value_1 + 1;
    spawned_entity_state = get_spawned_entity_state(value_2, tracked_entity_slot, pointer_1, 1);
    if (spawned_entity_state) {
        spawned_entity_state_2 = spawned_entity_state;
        value_3 = AT(uint16, arg_1, 196);
        if (value_3 != 100) {
            LOW32(value_10) = value_2;
            hook_entity_scale(entity_5, pointer_1, (float)value_3 / 100.0);
            set_matrix_scale(entity_5, (float)AT(int16, arg_1, 196) / 100.0);
            value_4 = AT(int16, arg_1, 196);
            AT(uint16, spawned_entity_state_2, 56) = AT(uint16, arg_1, 196);
            remember_last_edit(value_2, tracked_entity_slot, value_4);
        }
    }
    LOW32(value_5) = AT(uint32, arg_1, 168) - 2;
    switch (AT(uint32, arg_1, 168)) {
    case 2:
        change_selected_entity(pointer_1);
        call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)pointer_1, 5, 0, 1, 0);
        LOW8(value_5) = call_native_int(NATIVE_FREEZE_ENTITY_POSITION, (int128 *)pointer_1, 3, 1, 0, 0);
        break;
    case 3:
        current_spooner_history_block = spooner_history_block;
        tracked_entity_slot_3 = (uint64 *)(arg_1 + 200);
        value_6 = 16;
        while (value_6-- != 0) {
            if (is_same_handle(current_spooner_history_block, tracked_entity_slot_3)) {
                *(uint64 *)current_spooner_history_block = *pointer_1;
                AT(uint64, current_spooner_history_block, 8) = pointer_1[1];
            }
            LOW8(value_5) = AT(uint8, current_spooner_history_block, 124);
            if ((value_5 & 0xFE) == 8) {
                LOW32(value_5) = is_same_handle(current_spooner_history_block + 16, tracked_entity_slot_3);
                if ((uint32)value_5) {
                    AT(uint64, current_spooner_history_block, 16) = *pointer_1;
                    value_5 = pointer_1[1];
                    AT(uint64, current_spooner_history_block, 24) = value_5;
                }
            } else if ((uint8)value_5 == 5) {
                LOW32(value_5) = is_same_handle(current_spooner_history_block, pointer_1);
                if ((uint32)value_5)
                    LOW8(value_5) = update_removed_entry_handle(current_spooner_history_block + 16, pointer_1);
            }
            current_spooner_history_block += 176;
        }
        break;
    case 4:
        tracked_entity_slot_2 = (uint64 *)(arg_1 + 200);
        entity_2 = get_entity_from_handle((uint64 *)(arg_1 + 200));
        if (entity_2) {
            entity_3 = entity_2;
            capture_entity_transform(entity_2, buffer_2);
            record_removed_entity(entity_3, tracked_entity_slot_2, buffer_2);
            update_removed_entry_handle(tracked_entity_slot_2, pointer_1);
        }
        build_undo_entry(buffer_1, 5, value_2, tracked_entity_slot);
        wide_1 = *(uint128 *)tracked_entity_slot_2;
        push_undo_entry(buffer_1);
        spooner_long_2ed538 = 0;
        last_aimed_entity = 0;
        spooner_selected_record_index = get_entity_record_index(value_2, tracked_entity_slot);
        set_highlighted_entity((int128 *)pointer_1, 0);
        is_spooner_property_changed = 0;
        if (is_same_handle(&spooner_carried_entity, tracked_entity_slot_2))
            has_spooner_carried_entity = 0;
        LOW8(value_5) = spooner_property_index;
        if (spooner_property_index) {
            value_5 = 1LL << ((uint8)spooner_property_index - 1);
            _InterlockedOr64(&spooner_pending_input_bits, value_5);
            spooner_property_index = 0;
        }
        break;
    case 6:
        value_9 = 0;
        tracked_entity_slot_4 = find_tracked_entity_slot((int64 *)(arg_1 + 200), &value_9);
        value_10 = arg_1 + 200;
        entity_4 = get_entity_from_handle((uint64 *)(arg_1 + 200));
        if (tracked_entity_slot_4 >= 0 && entity_4 != 0) {
            *(uint64 *)&buffer_2[0] = AT(uint64, arg_1, 172);
            amount_3 = AT(float, arg_1, 180);
            amount_1 = amount_3;
            draw_entity_bounds_box(entity_4);
            amount_2 = amount_1 + amount_3;
            amount_3 = amount_2;
            draw_entity_bounds_box(entity_5);
            *((float *)buffer_2 + 2) = amount_3 - amount_2;
            call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)pointer_1, 8, (int64 *)buffer_2, 1, 0);
            value_7 = value_9;
            build_undo_entry(buffer_1, 3, value_9, tracked_entity_slot_4);
            push_undo_entry(buffer_1);
            replace_handle_in_records(value_10, pointer_1);
            delete_tracked_slot_entity(value_7, tracked_entity_slot_4);
        }
        build_undo_entry(buffer_1, 1, value_2, tracked_entity_slot);
        value_8 = tracked_entity_slot_4 >= 0;
        push_undo_entry(buffer_1);
        spooner_selected_record_index = get_entity_record_index(value_2, tracked_entity_slot);
        LOW8(value_5) = set_highlighted_entity((int128 *)pointer_1, 0);
        break;
    default:
        build_undo_entry(buffer_1, 1, value_2, tracked_entity_slot);
        LOW8(value_5) = push_undo_entry(buffer_1);
        if (AT(uint32, arg_1, 168) == 5) {
            spooner_selected_record_index = get_entity_record_index(value_2, tracked_entity_slot);
            set_highlighted_entity((int128 *)pointer_1, 0);
            text = translate_text("A copy stands in it: move it in steps");
            LOW8(value_5) = set_editor_message(text);
        }
        break;
    }
    return value_5;
}

// Reads an entity's position, rotation, size and flags.
char capture_entity_properties(int64 arg_1, int64 tracked_entity_slot, int64 tracked_entity_slot_2, int64 model_hash) {
    int64 spawned_entity_state, entity;
    char result;

    spawned_entity_state = get_spawned_entity_state(arg_1, tracked_entity_slot, (int64 *)tracked_entity_slot_2, 0);
    call_native_vector_result(NATIVE_GET_ENTITY_COORDS, (int128 *)tracked_entity_slot_2, 1, model_hash);
    get_entity_rotation_degrees(tracked_entity_slot_2, model_hash + 12);
    if ((uint32)arg_1 == 4) {
        entity = get_entity_from_handle((uint64 *)tracked_entity_slot_2);
        AT(uint16, model_hash, 24) = get_vehicle_scale_percent(entity);
        if (!spawned_entity_state) {
            result = 6;
            goto LABEL_7;
        }
    LABEL_6:
        result = AT(uint8, spawned_entity_state, 58) | (2 * AT(uint8, spawned_entity_state, 59)) |
                 (4 * AT(uint8, spawned_entity_state, 60)) | (8 * AT(uint8, spawned_entity_state, 61)) |
                 (16 * (AT(uint8, spawned_entity_state, 65) != 0));
        goto LABEL_7;
    }
    if (spawned_entity_state) {
        AT(uint16, model_hash, 24) = AT(uint16, spawned_entity_state, 56);
        goto LABEL_6;
    }
    result = 6;
    AT(uint16, model_hash, 24) = 100;
    if ((uint32)arg_1 == 1)
        result = (is_placement_alternate_mode != 0) | 6;
LABEL_7:
    AT(uint8, model_hash, 26) = result;
    return result;
}

// Returns a readable name for an entity, or an unknown label.
void *get_entity_display_name(int64 listed_entity, int arg_1, int tracked_entity_slot) {
    int value_1;
    int64 value_2, value_3, value_4;
    uint8 *model_name;
    uint8 *text;
    char *text_2;
    uint8 buffer_1[240];

    value_1 = AT(uint32, listed_entity, 156);
    if (arg_1 == 1 && tracked_entity_slot >= 0) {
        value_2 = 40LL * (uint32)tracked_entity_slot;
        if (AT(uint8, spooner_catalog_items, value_2))
            return (void *)(value_2 + spooner_catalog_items);
    }
    if (spooner_long_2ed570 != listed_entity || spooner_int_2ed578 != value_1 ||
        (uint32)(menu_frame_counter - spooner_int_2ed57c) >= 0x1F) {
        value_3 = AT(uint64, listed_entity, 32);
        if ((uint32)is_valid_pointer(value_3))
            value_4 = AT(uint64, value_3, 96);
        else
            value_4 = 0;
        if (arg_1 == 1) {
            model_name = (uint8 *)find_model_name(value_4);
            if (model_name) {
                copy_object_short_name(&entity_display_name_buffer, model_name);
            LABEL_24:
                spooner_long_2ed570 = listed_entity;
                spooner_int_2ed578 = value_1;
                spooner_int_2ed57c = menu_frame_counter;
                return &entity_display_name_buffer;
            }
        } else if (arg_1 == 3) {
            text = translate_text("Stash bag");
            if (text)
                goto LABEL_23;
        } else {
            text = buffer_1;
            write_entity_model_name(listed_entity, buffer_1);
            if (buffer_1[0] != 48 || buffer_1[1] != 120)
                goto LABEL_23;
            if (arg_1 == 2) {
                text_2 = "Unknown animal";
                if (AT(uint32, value_3, 612) == -156825994)
                    text_2 = "Unknown person";
                goto LABEL_22;
            }
            if (arg_1 == 4) {
                text_2 = "Unknown vehicle";
            LABEL_22:
                text = translate_text(text_2);
            LABEL_23:
                copy_utf8_string(&entity_display_name_buffer, &int_2ed5b0, text);
                goto LABEL_24;
            }
        }
        text_2 = "Unknown object";
        goto LABEL_22;
    }
    return &entity_display_name_buffer;
}

// Checks whether a kind number is 1 or 3.
int64 is_object_kind(int arg_1) {
    return (arg_1 & 0xFFFFFFFD) == 1;
}

// Returns a code saying why an entity may not be removed.
int64 get_removal_block_reason(int64 listed_entity, uint128 *job_entity) {
    int64 value_1, game_global_pointer, value_2, value_4, value_5, value_8, value_9, value_10, game_global_pointer_2;
    uint32 value_3;
    int is_same_handle_2;
    int value_6, value_7;
    int64 ped_task_info_value;

    value_1 = AT(uint32, listed_entity, 156);
    value_8 = game_417710(value_1);
    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    value_2 = *(uint64 *)(AT(uint64, listed_entity, 32) + 96LL);
    if ((uint32)is_entity_owned_by_online(listed_entity))
        return 64;
    game_global_pointer_2 = game_global_pointer;
    value_4 = picked_up_entity_records + 5760;
    value_10 = value_1;
    value_5 = 0;
    value_9 = value_2;
    while (value_5 != 4608) {
        is_same_handle_2 = is_same_handle(value_4 + value_5, job_entity);
        value_5 += 72;
        if (is_same_handle_2)
            return 128;
    }
    value_3 = 32;
    if (is_entity_type_state_three(listed_entity) && (*job_entity == 0 || !(uint32)is_handle_in_remembered_list(job_entity)))
        return value_3;
    if (has_entity_component_bit(listed_entity))
        return value_3;
    value_3 = 128;
    if (listed_entity == read_game_global_pointer(GAME_E0DBCB0) || is_held_entity(job_entity) || (uint32)is_in_spawned_list(job_entity) ||
        value_8 && AT(uint8, value_8, 332))
        return value_3;
    value_6 = AT(uint8, listed_entity, 48);
    if (value_6 == 2) {
        if (!(uint32)is_entity_vehicle(listed_entity))
            return 256;
        LOW32(ped_task_info_value) = !are_vehicle_seats_clear(listed_entity);
        return (uint32)ped_task_info_value << 7;
    }
    if (value_6 != 3) {
        if (game_7DBE80(value_10))
            return value_3;
        ped_task_info_value = (uint32)get_ped_task_info_value(listed_entity, &value_7) != 0;
        return (uint32)ped_task_info_value << 7;
    }
    if (!(uint32)is_ped_safe_to_use(listed_entity))
        return 256;
    if (value_9 != 0xFBF1DAE41545B75DLL && value_9 != 0x6B13B6B43F959856LL && !(uint32)get_story_character_kind(listed_entity) &&
        !(uint32)is_entity_in_attach_list(listed_entity)) {
        if (!game_global_pointer_2)
            return 0;
        ped_task_info_value = *(uint8 *)(game_global_pointer_2 + (value_10 & 0x1FFFF)) >= 5u;
        return (uint32)ped_task_info_value << 7;
    }
    return value_3;
}

// Shows the message for a removal code.
int64 show_removal_block_reason(int removal_block_reason) {
    char *text;
    uint8 *text_2;

    switch (removal_block_reason) {
    case 256:
        text = "Too far away: fly nearer";
        break;
    case 64:
        text = "It belongs to VI2GETHER";
        break;
    case 32:
        text = "A mission needs it";
        break;
    default:
        text = "It is in use";
        break;
    }
    text_2 = translate_text(text);
    return show_refusal_message(text_2);
}

// Begins grab or edit mode for an entity and logs it.
int64 start_moving_entity(uint32 arg_1, uint32 tracked_entity_slot, int64 listed_entity, int64 text, int arg_2, int arg_3,
                          double amount_1) {
    double current_edited_entity_original_height;
    int128 current_edited_entity_original_flags, current_edited_entity_original_flags_2, listed_entity_2;
    int ground_height, value_1, value_3, current_spooner_move_mode, current_placement_alpha_and_step, value_4, value_5;
    int64 value_2, text_4;
    float amount_2, amount_3, dot_product_3d_2, dot_product_3d_3, dot_product_3d_4, amount_4, amount_5;
    uint32 tracked_entity_slot_4;
    int128 *tracked_entity_slot_2;
    void *move_block_reason;
    int128 *tracked_entity_slot_3;
    char *text_2;
    const char *text_3;
    float buffer_1[3];
    int64 buffer_2[2];
    int128 *tracked_entity_slot_5;

    value_4 = arg_3;
    *(uint64 *)&listed_entity_2 = listed_entity;
    tracked_entity_slot_2 = (int128 *)get_tracked_entity_slot(arg_1, tracked_entity_slot);
    move_block_reason = (void *)get_move_block_reason(arg_1, tracked_entity_slot_2);
    if (move_block_reason) {
        show_refusal_message(move_block_reason);
        return 0;
    } else {
        memset(&edited_entity_handle, 0, 0x148u);
        tracked_entity_slot_5 = tracked_entity_slot_2;
        value_5 = arg_2;
        edited_entity_handle = *tracked_entity_slot_2;
        edited_entity_list = arg_1;
        edited_entity_index = tracked_entity_slot;
        is_edited_entity_new = arg_2;
        is_edit_of_spawned_copy = value_4;
        value_4 = tracked_entity_slot;
        build_undo_entry(&current_undo_entry, 2, arg_1, tracked_entity_slot);
        placement_rotation_yaw = spooner_int_2e3974;
        placement_rotation_pair = spooner_long_2e396c;
        placement_scale_values = spooner_long_2e396c;
        placement_third_value = spooner_int_2e3974;
        placement_start_position_xy = edited_entity_original_state;
        spooner_int_2e3918 = edited_entity_original_height;
        placement_position_xy = edited_entity_original_state;
        placement_position_z = edited_entity_original_height;
        *(float *)&current_edited_entity_original_flags = (float)edited_entity_original_flags;
        LOW32(placement_alpha_and_step) = edited_entity_original_flags;
        placement_zoom_value = current_edited_entity_original_flags;
        HIGH32(placement_alpha_and_step) = can_entity_be_edited(arg_1, listed_entity_2);
        if ((uint32)placement_alpha_and_step) {
            *(float *)&current_edited_entity_original_flags = (float)(int)placement_alpha_and_step;
            current_edited_entity_original_flags_2 = current_edited_entity_original_flags;
            *(float *)&current_edited_entity_original_flags_2 = (float)(int)placement_alpha_and_step / 100.0;
        } else {
            current_edited_entity_original_flags_2 = 0x3F800000u;
        }
        if (arg_1 == 2) {
            *(uint64 *)&current_edited_entity_original_height = (uint32)edited_entity_original_height;
            listed_entity_2 = current_edited_entity_original_flags_2;
            ground_height =
                get_ground_height_at((int64)&text_4, AS_DOUBLE((uint64)(uint32)edited_entity_original_state),
                                     AS_DOUBLE((uint64)HIGH32(edited_entity_original_state)), *(float *)&edited_entity_original_height);
            *(uint64 *)&current_edited_entity_original_flags_2 = listed_entity_2;
            if (ground_height == 2 &&
                (HIGH32(current_edited_entity_original_height) = 0,
                 *(float *)&current_edited_entity_original_height =
                     (float)(*(float *)&listed_entity_2 * -1.6) + *(float *)&edited_entity_original_height,
                 *(float *)&text_4 > *(float *)&current_edited_entity_original_height) &&
                (HIGH32(current_edited_entity_original_height) = 0,
                 *(float *)&current_edited_entity_original_height =
                     (float)(*(float *)&listed_entity_2 * -0.2) + *(float *)&edited_entity_original_height,
                 *(float *)&current_edited_entity_original_height > *(float *)&text_4)) {
                *(float *)&current_edited_entity_original_flags = *(float *)&text_4 - *(float *)&edited_entity_original_height;
            } else {
                LOW32(current_edited_entity_original_flags) = listed_entity_2 ^ 0x80000000;
            }
        } else {
            draw_entity_bounds_box(listed_entity_2);
        }
        value_1 = value_5;
        value_2 = 0;
        held_object_height_offset = current_edited_entity_original_flags;
        while (value_2 != 3) {
            amount_2 = *(float *)&current_edited_entity_original_flags;
            if (value_2 != 2)
                amount_2 = 0.0;
            amount_3 = amount_2 + *(float *)((char *)&edited_entity_handle + value_2 * 4 + 192);
            *(float *)((char *)&edited_entity_handle + value_2 * 4 + 88) = amount_3;
            buffer_1[value_2] = amount_3 - *(float *)(text + value_2 * 4 + 36);
            *(uint64 *)&current_edited_entity_original_flags_2 = 1050253722;
            if (value_2 != 2)
                *(uint64 *)&current_edited_entity_original_flags_2 = 0;
            HIGH32(current_edited_entity_original_height) = DWORD1(current_edited_entity_original_flags_2);
            *(float *)&current_edited_entity_original_height = *(float *)&current_edited_entity_original_flags_2 + amount_3;
            *(uint32 *)((char *)buffer_2 + value_2 * 4) = LOW32(current_edited_entity_original_height);
            ++value_2;
        }
        text_4 = buffer_2[0];
        amount_4 = *(float *)&placement_base_height + -0.40000001;
        tracked_entity_slot_3 = tracked_entity_slot_5;
        has_placement_surface_hit = raycast_between_points(buffer_2, &text_4, 0x13u, tracked_entity_slot_5, 0, 0);
        value_3 = 4;
        current_spooner_move_mode = 4;
        if (has_placement_surface_hit)
            current_spooner_move_mode = spooner_move_mode;
        if (!value_1)
            value_3 = current_spooner_move_mode;
        placement_move_mode = value_3;
        amount_5 =
            sqrtf((float)(buffer_1[2] * buffer_1[2]) + (float)((float)(buffer_1[0] * buffer_1[0]) + (float)(buffer_1[1] * buffer_1[1])));
        LOW32(listed_entity_2) = maxf(amount_5, 0.5);
        held_object_distance = listed_entity_2;
        dot_product_3d_2 = dot_product_3d_106b1c(buffer_1, (float *)text);
        *(float *)&grab_offset_x = dot_product_3d_2 / *(float *)&listed_entity_2;
        dot_product_3d_3 = dot_product_3d_106b1c(buffer_1, (float *)(text + 12));
        *(float *)&grab_offset_y = dot_product_3d_3 / *(float *)&listed_entity_2;
        dot_product_3d_4 = dot_product_3d_106b1c(buffer_1, (float *)(text + 24));
        *(float *)&grab_offset_z = AS_FLOAT(LOW32(dot_product_3d_4) ^ 0x80000000) / *(float *)&listed_entity_2;
        call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot_3, 3, 1, 0, 0);
        call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot_3, 5, 0, 1, 0);
        current_placement_alpha_and_step = placement_alpha_and_step;
        tracked_entity_slot_4 = value_4;
        if ((uint32)placement_alpha_and_step != 100 && is_object_kind(arg_1))
            remember_last_edit(arg_1, tracked_entity_slot_4, current_placement_alpha_and_step);
        text_2 = "edit";
        text_3 = (const char *)&data_265828;
        if (!value_5)
            text_2 = "grab";
        if (!has_placement_surface_hit)
            text_3 = ", in the air";
        write_log_line("spm %s %d/%d '%s' dist %d cm%s", text_2, arg_1, tracked_entity_slot_4, &spooner_data_2e39b9, (uint32)(int)amount_5,
                       AS_DOUBLE((uint64)LOW32(amount_5)), AS_DOUBLE(0x8000000080000000LL), current_edited_entity_original_height,
                       *(double *)&current_edited_entity_original_flags_2, text_3);
        return 1;
    }
}

// Returns bit 0 of the byte at offset 52 of an entry.
int64 get_entry_low_flag(int64 arg_1) {
    return AT(uint8, arg_1, 52) & 1;
}

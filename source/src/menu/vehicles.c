// ============================================================================
//  Vehicles
//  Options for the current and nearby vehicles: seats, handling, resizing,
//  mods and damage.
//
//  In this file:
//    Menu Updates                                 5
//    Seats And Occupants                          13
//    Handling And Physics                         37
//    Mods And Damage                              45
//    Scaling Hooks                                12
//    Vehicle Resizing                             65
//    Finding Vehicles                             39
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Updates
// ============================================================================

// Runs nitrous, air and water driving, handling copy and similar car options.
int64 update_vehicle_driving_options(double amount_1) {
    int64 entity, entity_2, entity_3, value_4, current_bodyguard_handle_list, entity_4, entity_5, entity_6, entity_7, game_global_pointer,
        game_global_pointer_2, value_5, value_6, value_7;
    int64 entity_8, value_10, entity_9, m, entity_10, value_12, entity_11, value_13, value_14, entity_12, value_16, value_17, entity_13,
        entity_14;
    int64 value_20, entity_15, entity_16, entity_17, value_22, value_23, current_ufo_pilot_entity, value_25, value_26, value_27, value_29,
        value_30, value_31, jj;
    int64 entity_18, entity_19, value_35, entity_20, value_36, entity_21, value_37, entity_22, set_game_text_translated_2, value_42,
        value_44, value_45, value_46, entity_23;
    int64 value_48, kk, value_49, value_51, value_52, value_53, entity_24, entity_25, entity_26, entity_27, value_59, value_63, value_64,
        entity_29;
    int64 entity_30, value_65, value_66, mm, data_object, value_72, value_73, value_75, nn, i1, entity_31, entity_32, value_85,
        entity_component_5;
    int64 value_87, value_89, value_90, entity_33, entity_34, loader_file_channel, entity_35, entity_36, model_hash, loader_file_channel_2,
        value_93, entity_37, value_97, entity_38;
    int64 value_99, entity_39, result, value_106, game_global_pointer_3, game_global_pointer_4, value_109, entity_40, i3, value_122,
        value_125, entity_41, value_126, value_127;
    int64 value_129, j, value_134, value_135, value_137, current_vehicle_upgrade_buffer, value_141, i10, i11, value_143, value_144,
        value_147, value_148, value_153;
    int64 value_154, value_157, value_170, value_178, value_181, entity_43, n, value_182, ii, value_183, value_184, value_185, text_46,
        loader_file_channel_3;
    int value_1, value_2, value_18, value_24, value_28, value_32, value_38, value_39, value_40, value_41, vehicle_recipe_value, value_54,
        current_vehicle_drive_option_choice, current_handling_slider_state;
    int current_handling_slider_state_2, value_69, value_70, wheel_backup_offset, value_78, value_80, value_81, value_84,
        has_entity_component_2, current_vehicle_menu_entry_argument, vehicle_table_index, value_91, value_92, poll_loader_file_reply_2;
    int value_94, value_95, current_vehicle_menu_option_value, value_102, value_103, value_104, value_105, part_definition, value_107,
        value_108, current_vehicle_menu_offset_choice, value_112, current_vehicle_driving_saved_value, value_115;
    int value_116, value_118, value_119, value_120, value_121, is_entity_vehicle_2, value_128, value_130, value_131, value_132, value_136,
        send_loader_file_request_2, value_138, value_140;
    int value_142, value_145, value_149, value_150, value_156, value_158, value_160, value_164, value_165, value_166, value_168, value_171,
        value_172, value_175;
    int value_177, value_180, value_186;
    bool are_handles_equal_2, value_3, value_33, value_34, value_55, value_58, value_67, value_74, value_79;
    uint64 i, k, names_to_icons, value_68, value_71, entity_component_3, value_77, value_83, i9, value_100, value_110, value_111,
        append_number_3, value_124;
    uint64 value_159, value_161, i6, value_169, value_173, value_187;
    char value_8, value_15, value_19, value_21, value_50, value_57, value_61, value_98, value_101, value_151, value_152;
    int32 value_9, value_47, value_82, value_86, value_88;
    uint8 value_11, value_43, value_60, value_163, value_167;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26,
        amount_27, amount_28, amount_29;
    float amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_27, vector_28, vector_29,
        vector_30;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, model_hash_2, wide_7, wide_8;
    uint32 value_56, value_62, current_handling_vehicle_record_id, value_76, vehicle_table_index_2, value_96, vehicle_part_value,
        vehicle_part_value_2, vehicle_part_value_3, value_123, value_133, value_139, value_174, value_176;
    uint32 value_179, value_188;
    int is_locked_target_entity_2, value_117;
    int64 value_113, value_114, value_146;
    Vec128 vector_16;
    uint32 value_155, value_162;
    Vec256 vector_24, vector_25, vector_26;
    int128 *tracked_entity_slot;
    char *text_1;
    uint32 *current_vehicle_contact_hook_table;
    uint8 *text_2;
    char *text_3;
    char *text_4;
    uint8 *text_5;
    int128 *current_driving_zone_objects;
    int128 *current_driving_zone_objects_2;
    uint8 *text_6;
    uint8 *pointer_1;
    uint8 *pointer_2;
    int128 *current_driving_zone_objects_3;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *entity_28;
    const char *text_7;
    char *vehicle_display_name;
    char *text_8;
    uint8 *text_9;
    char *text_10;
    uint8 *text_11;
    uint64 *current_saved_wheel_field_values;
    uint64 *pointer_5;
    uint64 *entity_component;
    uint64 *entity_component_2;
    uint64 *pointer_6;
    char *wheel_field_pointer;
    char *wheel_field_pointer_2;
    char *wheel_field_pointer_3;
    float *current_handling_base_multipliers;
    uint64 *entity_component_4;
    float *handling_field_pointer;
    const char *text_12;
    uint8 *text_13;
    uint8 *i2;
    char *text_14;
    char *text_15;
    uint8 *text_16;
    char *text_17;
    uint8 *text_18;
    char *text_19;
    uint8 *text_20;
    const char *text_21;
    const char *text_22;
    uint8 *text_23;
    uint8 *utf8_string;
    uint8 *append_number_2;
    uint8 *text_24;
    uint8 *text_25;
    uint8 *text_26;
    uint8 *text_27;
    uint8 *text_28;
    uint8 *utf8_string_2;
    uint8 *append_string_2;
    uint8 *append_string_3;
    uint8 *text_29;
    uint8 *utf8_string_3;
    uint8 *append_string_4;
    uint8 *append_string_5;
    uint8 *append_string_6;
    uint32 *pointer_7;
    uint8 *append_string_7;
    char *handling_slider_name;
    uint8 *append_string_8;
    char *handling_slider_name_2;
    uint8 *append_string_9;
    uint8 *append_string_10;
    uint8 *format_float;
    uint8 *append_string_11;
    uint8 *append_string_12;
    uint8 *append_string_13;
    uint8 *format_float_2;
    uint8 *append_string_14;
    uint8 *format_float_3;
    uint8 *append_string_15;
    uint16 *format_float_4;
    uint32 *pointer_8;
    uint8 *current_handling_export_text;
    uint8 *text_30;
    uint8 *text_31;
    uint8 *text_32;
    uint8 *text_33;
    uint8 *current_handling_export_text_2;
    uint8 *pointer_9;
    uint8 *i4;
    uint8 *pointer_10;
    uint8 *i5;
    uint8 *pointer_11;
    const char *handling_slider_name_3;
    uint8 *i7;
    uint8 *i8;
    const char *text_34;
    const char *entity_42;
    float *vehicle_handling_slider_values_2;
    float *vehicle_handling_slider_values_3;
    const char *text_35;
    char *text_36;
    uint8 *text_37;
    uint8 *utf8_string_4;
    uint8 *append_number_4;
    uint8 *text_38;
    uint8 *utf8_string_5;
    uint8 *append_number_5;
    uint8 *text_39;
    uint8 *utf8_string_6;
    uint8 *text_40;
    uint8 *utf8_string_7;
    uint8 *append_number_6;
    uint8 *utf8_string_8;
    char *text_41;
    uint8 *text_42;
    uint8 *utf8_string_9;
    uint8 *utf8_string_10;
    uint8 *text_43;
    uint8 *utf8_string_11;
    uint8 *utf8_string_12;
    uint8 *append_number_7;
    char *text_44;
    uint8 *text_45;
    uint8 *pointer_12;
    float buffer_1[3];
    uint32 buffer_2[3];
    int128 buffer_3[2];
    uint8 current_ufo_pilot_entity_2[40];
    char buffer_4[12];
    uint32 buffer_5[4];
    char *entity_44;

    // Never set in the original either: leftovers of the registers.
    value_126 = 0;
    memset(&vector_25, 0, sizeof(vector_25));
    memset(&vector_24, 0, sizeof(vector_24));
    if (!(uint32)get_player_position(&model_hash_2, buffer_2))
        goto LABEL_388;
    tracked_entity_slot = &wide_7;
    wide_7 = 0u;
    wide_8 = 0u;
    get_ped_vehicle(&model_hash_2, &wide_7);
    if (int_2eff6c) {
        int_2eff6c = 0;
        if (get_entity_from_handle(&wide_7))
            launch_entity_upward(&wide_7);
    }
    memset(buffer_3, 0, sizeof(buffer_3));
    call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, buffer_3);
    if (vehicle_door_open_bits | vehicles_int_2eff5c) {
        if (menu_frame_counter % 0xAu == 3) {
            entity = get_entity_from_handle(buffer_3);
            if ((uint32)is_entity_vehicle(entity)) {
                set_vehicle_doors_or_parts(buffer_3, vehicle_door_open_bits);
                value_1 = vehicles_int_2eff5c - 1;
                if (vehicle_door_open_bits)
                    value_1 = 6;
                vehicles_int_2eff5c = value_1;
            }
        }
    }
    if (vehicles_int_2eff60 | vehicles_int_2eff74 && (vehicles_int_2eff74 != vehicles_int_2eff60 || menu_frame_counter % 0x1Eu == 17) &&
        get_entity_from_handle(&wide_7)) {
        memset(current_ufo_pilot_entity_2, 0, 32);
        call_native_guarded(NATIVE_IS_VEHICLE_ALARM_ACTIVATED, &wide_7, 2u, current_ufo_pilot_entity_2);
        if (vehicles_int_2eff74) {
            if ((current_ufo_pilot_entity_2[0] & 1) == 0)
                call_native_guarded(NATIVE_START_VEHICLE_ALARM, &wide_7, 2u, current_ufo_pilot_entity_2);
        } else {
            call_native_int(NATIVE_SET_VEHICLE_ALARM_TIME, &wide_7, 3, 0, 0, 0);
        }
        vehicles_int_2eff60 = vehicles_int_2eff74;
    }
    if (menu_frame_counter % 0xFu == 7) {
        turn_on_vehicle_lights(buffer_3, 0);
        turn_on_vehicle_lights(&current_vehicle_handle, 1);
    }
    if (!vehicles_int_2eff78)
        tracked_entity_slot = buffer_3;
    if ((vehicles_int_2eff78 != vehicles_int_2eff64 || vehicles_int_2eff78 && menu_frame_counter % 0x1Eu == 19) &&
        get_entity_from_handle(tracked_entity_slot)) {
        set_ped_movement_override(tracked_entity_slot, vehicles_int_2eff78);
        vehicles_int_2eff64 = vehicles_int_2eff78;
    }
    if (!is_car_unlock_disabled) {
        value_2 = 0;
        if (vehicles_int_2eff68)
            goto LABEL_55;
        goto LABEL_57;
    }
    entity_2 = get_entity_from_handle(buffer_3);
    entity_3 = get_entity_from_handle(&model_hash_2);
    if (entity_2)
        are_handles_equal_2 = are_handles_equal(&wide_7, buffer_3);
    else
        are_handles_equal_2 = 0;
    if (are_handles_equal_2 && !vehicles_int_2f000c)
        vehicles_int_2f0008 = menu_frame_counter;
    vehicles_int_2f000c = are_handles_equal_2;
    if (entity_2 == 0 || entity_3 == 0) {
        value_2 = 2;
        if (vehicles_int_2eff68 == 2)
            goto LABEL_54;
    LABEL_55:
        entity_4 = get_entity_from_handle(buffer_3);
        if ((uint32)is_entity_vehicle(entity_4)) {
            call_native_int(NATIVE_SET_VEHICLE_DOORS_LOCKED, buffer_3, 3, (value_2 == 2) + 1LL, 0, 0);
            vehicles_int_2eff68 = value_2;
        }
        goto LABEL_57;
    }
    if (are_handles_equal_2) {
        value_3 = (uint32)(menu_frame_counter - vehicles_int_2f0008) < 0xF0;
        value_4 = 0;
        for (i = 0; i <= 0x31 && !value_3; ++i) {
            current_bodyguard_handle_list = bodyguard_handle_list;
            value_3 = *(int *)(bodyguard_handle_list + value_4 + 28) >= 0 &&
                      (uint32)(menu_frame_counter - *(uint32 *)(bodyguard_handle_list + value_4 + 56)) <= 0xEF &&
                      are_handles_equal(&driven_guard_entity, buffer_3) &&
                      get_entity_from_handle((uint64 *)(value_4 + current_bodyguard_handle_list)) != 0;
            value_4 += 104;
        }
        value_2 = 2 - value_3;
    } else {
        get_entity_coords_2d(entity_2, (float *)current_ufo_pilot_entity_2);
        get_entity_coords_2d(entity_3, vector_26.m256_f32);
        value_2 = ((float)((float)((float)(*(float *)current_ufo_pilot_entity_2 - vector_26.m256_f32[0]) *
                                   (float)(*(float *)current_ufo_pilot_entity_2 - vector_26.m256_f32[0])) +
                           (float)((float)(*(float *)&current_ufo_pilot_entity_2[4] - vector_26.m256_f32[1]) *
                                   (float)(*(float *)&current_ufo_pilot_entity_2[4] - vector_26.m256_f32[1]))) >= 64.0) +
                  1;
    }
    if (value_2 != vehicles_int_2eff68)
        goto LABEL_55;
LABEL_54:
    if (menu_frame_counter % 0x1Eu == 23)
        goto LABEL_55;
LABEL_57:
    entity_5 = get_entity_from_handle(&wide_7);
    entity_6 = get_entity_from_handle(buffer_3);
    if (vehicles_int_2f0198) {
        entity_7 = entity_6;
        vehicles_byte_2f0194 = 1;
        game_global_pointer = read_game_global_pointer(GAME_DC27180);
        game_global_pointer_2 = game_global_pointer;
        if (game_global_pointer)
            value_5 = AT(uint64, game_global_pointer, 32);
        else
            value_5 = 0;
        if (!entity_5 && (menu_frame_counter & 7) == 5 && !is_driving_ped_vehicle && !is_passenger_ride_active) {
            if ((uint32)is_valid_pointer(value_5)) {
                if (*(uint64 *)game_global_pointer_2) {
                    value_123 = AT(uint32, game_global_pointer_2, 12);
                    if (value_123 <= 0xFFFF) {
                        value_124 = value_123;
                        value_125 = 0;
                        vector_30.m128_u64[0] = value_123;
                        vector_29.m128_i32[0] = buffer_2[0];
                        vector_27.m128_i32[0] = buffer_2[1];
                        vector_28.m128_i32[0] = buffer_2[2];
                        while (value_125 != value_124) {
                            if ((~*(uint32 *)(value_5 + 4 * value_125) & 0x1FFFF) == 0) {
                                entity_41 = *(uint64 *)game_global_pointer_2 + value_125 * AT(uint32, game_global_pointer_2, 8);
                                if (AT(uint8, entity_41, 48) == 2 && (!is_car_unlock_disabled || entity_41 != entity_7)) {
                                    get_entity_coords_2d(*(uint64 *)game_global_pointer_2 +
                                                             value_125 * AT(uint32, game_global_pointer_2, 8),
                                                         vector_26.m256_f32);
                                    value_124 = vector_30.m128_u64[0];
                                    if ((float)((float)((float)(vector_26.m256_f32[0] - vector_29.m128_f32[0]) *
                                                        (float)(vector_26.m256_f32[0] - vector_29.m128_f32[0])) +
                                                (float)((float)(vector_26.m256_f32[1] - vector_27.m128_f32[0]) *
                                                        (float)(vector_26.m256_f32[1] - vector_27.m128_f32[0]))) <= 144.0 &&
                                        (float)((float)(AT(float, entity_41, 120) - vector_28.m128_f32[0]) *
                                                (float)(AT(float, entity_41, 120) - vector_28.m128_f32[0])) <= 25.0) {
                                        is_entity_vehicle_2 = is_entity_vehicle(entity_41);
                                        value_124 = vector_30.m128_u64[0];
                                        if (is_entity_vehicle_2) {
                                            LOW32(loader_file_channel_3) = AT(uint32, entity_41, 156);
                                            value_187 = game_4029D0(loader_file_channel_3, &vector_26, value_126, vector_30.m128_u64[0]);
                                            if ((game_4FCE40(loader_file_channel_3) & 1) != 0)
                                                value_127 = game_4012E0(loader_file_channel_3);
                                            else
                                                value_127 = 0;
                                            value_185 = value_127;
                                            *(float *)&value_128 = 0.0;
                                            LOW32(wide_6) = 0;
                                            if (value_187)
                                                value_128 = AT(int, value_187, 3916);
                                            amount_37 = *(float *)&value_128;
                                            LOW32(entity_44) = is_value_in_set(value_128);
                                            value_129 = game_68BDB0(loader_file_channel_3);
                                            if (value_187)
                                                LOW32(wide_6) = (AT(uint32, value_187, 16) >> 27) & 1;
                                            value_130 = 0;
                                            value_131 = 0;
                                            if (value_185)
                                                value_131 = 2 * (AT(uint8, value_185, 473) == 0);
                                            if (LOW32(amount_37) == 20 && value_129 != 0)
                                                value_130 = (AT(uint32, value_129, 16) >> 11) & 4;
                                            LOW32(value_185) = value_131;
                                            LOW32(value_187) = value_130 | wide_6 | value_131;
                                            value_124 = vector_30.m128_u64[0];
                                            if ((uint32)value_187 | (uint32)entity_44) {
                                                value_186 = value_130;
                                                get_entity_script_handle(entity_41, current_ufo_pilot_entity_2);
                                                value_124 = vector_30.m128_u64[0];
                                                if (*(uint128 *)current_ufo_pilot_entity_2 != 0) {
                                                    value_132 = loader_file_channel_3;
                                                    pointer_8 = &vehicles_data_2f0018;
                                                    for (j = 0; j != 24; ++j) {
                                                        if (*((uint64 *)pointer_8 - 1) == entity_41 &&
                                                            *pointer_8 == (uint32)loader_file_channel_3)
                                                            goto LABEL_747;
                                                        pointer_8 += 4;
                                                    }
                                                    value_133 = vehicles_int_2f0190++;
                                                    value_133 %= 0x18u;
                                                    value_184 = value_133;
                                                    amount_21 = amount_37;
                                                    value_134 = 16 * value_133;
                                                    *(uint64 *)((char *)&vehicle_contact_records + value_134) = entity_41;
                                                    *(uint32 *)((char *)&vehicle_contact_records + value_134 + 8) = value_132;
                                                    *(uint16 *)((char *)&vehicle_contact_records + value_134 + 12) = 1;
                                                    write_log_line("steal: car %x lock %d fl %d", value_132, LOW32(amount_21), value_187);
                                                    LOW32(j) = value_184;
                                                    value_124 = vector_30.m128_u64[0];
                                                LABEL_747:
                                                    value_135 = (uint32)j;
                                                    if ((uint32)entity_44) {
                                                        *((uint8 *)&vehicle_contact_records + 16 * (uint32)j + 12) = LOW8(amount_37);
                                                        call_native_int(NATIVE_SET_VEHICLE_DOORS_LOCKED,
                                                                        (int128 *)current_ufo_pilot_entity_2, 3, 1, 0, 0);
                                                        value_124 = vector_30.m128_u64[0];
                                                    }
                                                    if ((uint32)wide_6) {
                                                        call_native_int(NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER,
                                                                        (int128 *)current_ufo_pilot_entity_2, 3, 1, 0, 0);
                                                        value_124 = vector_30.m128_u64[0];
                                                    }
                                                    if ((uint32)value_185) {
                                                        call_native_int(NATIVE_SET_CAN_BE_ENTERED_BY_PLAYER,
                                                                        (int128 *)current_ufo_pilot_entity_2, 3, 1, 0, 0);
                                                        value_124 = vector_30.m128_u64[0];
                                                    }
                                                    if (value_186) {
                                                        call_native_int(NATIVE_SET_VEHICLE_NEEDS_KEYS, (int128 *)current_ufo_pilot_entity_2,
                                                                        3, 0, 0, 0);
                                                        value_124 = vector_30.m128_u64[0];
                                                    }
                                                    *((uint8 *)&vehicle_contact_records + 16 * value_135 + 13) |= value_187;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            ++value_125;
                        }
                    }
                }
            }
        }
    } else {
        text_1 = (char *)&vehicles_data_2f001d;
        for (k = 0; vehicles_byte_2f0194 == 1 && k < 0x18; ++k) {
            value_6 = *(uint64 *)(text_1 - 13);
            if (value_6) {
                if (value_6 != entity_5) {
                    if ((uint32)is_entity_vehicle(*(uint64 *)(text_1 - 13))) {
                        if (AT(uint32, value_6, 156) == *(uint32 *)(text_1 - 5)) {
                            get_entity_script_handle(value_6, current_ufo_pilot_entity_2);
                            if (*(uint128 *)current_ufo_pilot_entity_2 != 0) {
                                value_7 = (uint8) * (text_1 - 1);
                                if ((uint32)is_value_in_set((uint8) * (text_1 - 1)))
                                    call_native_int(NATIVE_SET_VEHICLE_DOORS_LOCKED, (int128 *)current_ufo_pilot_entity_2, 3, value_7, 0,
                                                    0);
                                value_8 = *text_1;
                                if ((*text_1 & 1) != 0) {
                                    call_native_int(NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER, (int128 *)current_ufo_pilot_entity_2, 3, 0,
                                                    0, 0);
                                    value_8 = *text_1;
                                }
                                if ((value_8 & 2) != 0) {
                                    call_native_int(NATIVE_SET_CAN_BE_ENTERED_BY_PLAYER, (int128 *)current_ufo_pilot_entity_2, 3, 0, 0, 0);
                                    value_8 = *text_1;
                                }
                                if ((value_8 & 4) != 0)
                                    call_native_int(NATIVE_SET_VEHICLE_NEEDS_KEYS, (int128 *)current_ufo_pilot_entity_2, 3, 1, 0, 0);
                            }
                        }
                    }
                }
            }
            *(uint64 *)(text_1 - 13) = 0;
            text_1 += 16;
        }
        vehicles_byte_2f0194 = 0;
    }
    entity_8 = get_entity_from_handle(&wide_7);
    value_9 = 60;
    if (!is_frame_rate_high)
        value_9 = 30;
    vector_30.m128_i32[0] = value_9;
    *(uint128 *)vector_26.m256_f32 = model_hash_2;
    value_10 = 0;
    *(uint64 *)&vector_26.m256_f32[4] = 0;
    memset(current_ufo_pilot_entity_2, 0, 32);
    if ((menu_frame_counter & 7) == 2) {
        call_native_with_result(NATIVE_GET_VEHICLE_PED_IS_ENTERING, &vector_26, 3, current_ufo_pilot_entity_2);
        entity_9 = get_entity_from_handle(current_ufo_pilot_entity_2);
    } else {
        entity_9 = 0;
    }
    for (m = 0; m != 192; m += 24) {
        entity_10 = get_entity_from_handle(&spawned_car_key_handles[m]);
        if (!entity_10)
            continue;
        value_11 = spawned_car_key_handles[m + 20];
        if (value_11 <= 1u && (uint32)(menu_frame_counter - *(uint32 *)&spawned_car_key_handles[m + 16]) >= vector_30.m128_i32[0]
                                                                                                                << (2 * (value_11 != 0))) {
            spawned_car_key_handles[m + 20] = value_11 + 1;
            value_12 = 1;
        LABEL_98:
            unlock_car_without_key((int64 *)&spawned_car_key_handles[m], value_12);
            continue;
        }
        value_12 = 2;
        if (entity_10 == entity_9)
            goto LABEL_98;
        if (entity_10 == entity_8) {
            value_12 = 3;
            if (entity_8 != vehicles_long_2f01a0)
                goto LABEL_98;
        }
    }
    vehicles_long_2f01a0 = entity_8;
    if (vehicles_int_2eff7c) {
        if (menu_frame_counter % 0x1Eu == 11) {
            if (get_entity_from_handle(&wide_7)) {
                *(uint128 *)current_ufo_pilot_entity_2 = wide_7;
                *(uint64 *)&current_ufo_pilot_entity_2[16] = 1;
                *(uint128 *)&current_ufo_pilot_entity_2[24] = 0u;
                value_10 = 0;
                memset(&vector_26, 0, sizeof(vector_26));
                call_native_guarded(NATIVE_IS_ENTITY_UPSIDEDOWN, current_ufo_pilot_entity_2, 2u, &vector_26);
                if ((LOW8(vector_26.m256_f32[0]) & 1) != 0) {
                    get_entity_speed(&wide_7);
                    if (0.0 < 3.0)
                        call_native_guarded(NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY, current_ufo_pilot_entity_2, 5u, &vector_26);
                }
            }
        }
    }
    if (!vehicles_int_2eff98) {
        if (menu_frame_counter % 0xFu != 4)
            goto LABEL_131;
        goto LABEL_113;
    }
    entity_11 = get_entity_from_handle(&wide_7);
    if (menu_frame_counter % 0xFu != 4) {
        if (entity_11)
            goto LABEL_126;
        goto LABEL_131;
    }
    if (!entity_11) {
    LABEL_113:
        value_14 = *((uint64 *)&vehicles_long_2eff80 + 1);
        value_13 = vehicles_long_2eff80;
        if (vehicles_long_2eff80 == 0)
            goto LABEL_131;
        value_15 = 0;
        goto LABEL_118;
    }
    value_13 = wide_7;
    value_14 = *((uint64 *)&vehicles_long_2eff80 + 1);
    value_15 = 1;
    if ((uint64)wide_7 == (uint64)vehicles_long_2eff80) {
        if (*((uint64 *)&wide_7 + 1) == *((uint64 *)&vehicles_long_2eff80 + 1)) {
        LABEL_126:
            if (wide_7 == vehicles_long_2eff80) {
                entity_13 = get_entity_from_handle(&wide_7);
                toggle_vehicle_wheel_values(entity_13, 1);
            }
            if (menu_frame_counter % 0x1Eu == 9) {
                value_10 = 0;
                memset(current_ufo_pilot_entity_2, 0, 32);
                call_native_guarded(NATIVE_REMOVE_DECALS_FROM_VEHICLE, &wide_7, 2u, current_ufo_pilot_entity_2);
                if (!vehicle_driving_saved_value)
                    call_native_guarded(NATIVE_RESET_ALL_VEHICLE_DIRT, &wide_7, 2u, current_ufo_pilot_entity_2);
            }
            goto LABEL_131;
        }
    } else {
        value_13 = vehicles_long_2eff80;
    }
LABEL_118:
    if (value_13 | value_14 && get_entity_from_handle(&vehicles_long_2eff80)) {
        set_vehicle_lock_natives(&vehicles_long_2eff80, 0);
        entity_12 = get_entity_from_handle(&vehicles_long_2eff80);
        toggle_vehicle_wheel_values(entity_12, 0);
    }
    value_16 = wide_7;
    vehicle_wheel_value_backup = 0;
    value_17 = 0;
    if (value_15)
        value_17 = *((uint64 *)&wide_7 + 1);
    else
        value_16 = 0;
    *(uint64 *)&vehicles_long_2eff80 = value_16;
    *((uint64 *)&vehicles_long_2eff80 + 1) = value_17;
    if (value_15) {
        set_vehicle_lock_natives(&wide_7, 1u);
        goto LABEL_126;
    }
LABEL_131:
    if (!ped_contact_mode || integrity_block_frame || (LOW8(value_18) = is_game_flag_set(), value_18) || !get_entity_from_handle(&wide_7)) {
        value_19 = 0;
        goto LABEL_135;
    }
    value_19 = 1;
    if (!(uint64)wide_7 || ped_contact_mode <= 0 || ped_contact_mode > 3) {
    LABEL_135:
        vehicles_long_2f01b0 = 0u;
        if (value_19 || vehicles_int_2de798)
            goto LABEL_137;
        goto LABEL_150;
    }
    get_entity_local_speed(&wide_7, &text_46);
    value_63 = vehicles_long_2f01b0;
    wide_3 = wide_7;
    if ((uint64)vehicles_long_2f01b0 == (uint64)wide_7) {
        if (*((uint64 *)&vehicles_long_2f01b0 + 1) == *((uint64 *)&wide_7 + 1)) {
            amount_8 = (float)vehicles_data_2402ac[ped_contact_mode];
            value_64 = 0;
            amount_9 = (float)(amount_8 + -1.0) / (float)(amount_8 + 1.0);
            value_10 = 0;
            while (value_64 != 12) {
                amount_10 = *(float *)((char *)&vehicles_long_2f01c0 + value_64) - *(float *)((char *)&text_46 + value_64);
                *(float *)&value_10 = (float)(amount_10 * amount_10) + *(float *)&value_10;
                *(float *)((char *)&amount_33 + value_64) = amount_9 * amount_10;
                value_64 += 4;
            }
            amount_30 = sqrtf(*(float *)&value_10);
            if (amount_30 > 1.0) {
                value_10 = 1123024896;
                if (amount_30 < 120.0) {
                    value_180 = 0;
                    value_181 = 0;
                    vector_30.m128_u64[0] = *((uint64 *)&wide_3 + 1);
                    vector_28.m128_f32[0] = amount_30;
                    while (value_181 != 4) {
                        if (contacted_ped_indices[value_181] && (uint32)(menu_frame_counter - vehicles_data_2de7e0[value_181]) <= 2)
                            entity_43 = get_entity_by_script_index(contacted_ped_indices[value_181]);
                        else
                            entity_43 = 0;
                        for (n = 0; (value_180 & ~(value_180 >> 31)) != n; ++n) {
                            if (*(uint64 *)&current_ufo_pilot_entity_2[8 * n] == entity_43)
                                entity_43 = 0;
                        }
                        if (entity_43 && AT(uint8, entity_43, 48) == 2) {
                            value_182 = value_180++;
                            *(uint64 *)&current_ufo_pilot_entity_2[8 * value_182] = entity_43;
                        }
                        ++value_181;
                    }
                    LOW32(wide_3) = 0;
                    if ((uint32)(menu_frame_counter - vehicles_int_2f01cc) < 0xB)
                        LOW32(wide_3) = vehicle_cycle_index;
                    *((uint64 *)&wide_3 + 1) = vector_30.m128_u64[0];
                    vehicle_cycle_index = wide_3;
                    if (value_180) {
                        vehicle_cycle_index = wide_3 + 1;
                        vehicles_int_2f01cc = menu_frame_counter;
                        if ((uint32)wide_3 <= 7) {
                            for (ii = 0; ii != 3; ++ii)
                                *((float *)&text_46 + ii) = *(&amount_33 + ii) + *((float *)&text_46 + ii);
                            value_183 = 0;
                            set_entity_velocity(&wide_7, 0, *(float *)&text_46, *((float *)&text_46 + 1), amount_36);
                            vector_30.m128_f32[0] = amount_33 / (float)value_180;
                            vector_29.m128_f32[0] = amount_34 / (float)value_180;
                            vector_27.m128_f32[0] = amount_35 / (float)value_180;
                            while ((value_180 & ~(value_180 >> 31)) != value_183) {
                                get_entity_script_handle(*(uint64 *)&current_ufo_pilot_entity_2[8 * value_183], &vector_26);
                                get_entity_local_speed((int128 *)&vector_26, buffer_1);
                                set_entity_velocity((int128 *)&vector_26, 1, vector_30.m128_f32[0] + buffer_1[0],
                                                    vector_29.m128_f32[0] + buffer_1[1], vector_27.m128_f32[0] + buffer_1[2]);
                                ++value_183;
                            }
                            value_10 = vector_28.m128_u32[0];
                            *(float *)&value_10 = vector_28.m128_f32[0] * 100.0;
                            write_log_line("heavy car: lost %d cm/s, back %d cm/s, %d cars", (int)(float)(vector_28.m128_f32[0] * 100.0),
                                           (int)(float)(vector_28.m128_f32[0] * 100.0) * (vehicles_data_2402ac[ped_contact_mode] - 1) /
                                               (vehicles_data_2402ac[ped_contact_mode] + 1),
                                           value_180);
                            *((uint64 *)&wide_3 + 1) = *((uint64 *)&wide_7 + 1);
                            value_63 = wide_7;
                        }
                    }
                }
            }
        }
        *(uint64 *)&wide_3 = value_63;
    }
    vehicles_long_2f01b0 = wide_3;
    vehicles_long_2f01c0 = text_46;
    vehicles_int_2f01c8 = LOW32(amount_36);
LABEL_137:
    if (get_entity_from_handle(&wide_7)) {
        entity_14 = get_entity_from_handle(&wide_7);
        if (entity_14) {
            current_vehicle_contact_hook_table = *(uint32 **)(entity_14 + 56);
            if (current_vehicle_contact_hook_table) {
                if (current_vehicle_contact_hook_table[4]) {
                    if (current_vehicle_contact_hook_table != (uint32 *)contact_hooked_vehicle || wide_7 != contact_hooked_vehicle_handle) {
                        if (contact_hooked_vehicle)
                            restore_vehicle_contact_table();
                        contact_hooked_vehicle = (int64)current_vehicle_contact_hook_table;
                        value_10 = wide_7;
                        contact_hooked_vehicle_handle = wide_7;
                    }
                    value_20 = *(uint64 *)current_vehicle_contact_hook_table;
                    if (*(uint64 *)(*(uint64 *)current_vehicle_contact_hook_table + 528LL) != (uint64)hook_ignore_carried_ped_contact &&
                        (uint64)(*(uint64 *)current_vehicle_contact_hook_table - 247234561LL) >= 0xFFFFFFFFF1837FFFLL) {
                        if (value_20 != vehicle_contact_table_address) {
                            copy_memory(&vehicles_data_2d9960, (const void *)(value_20 - 32), 0x1020u);
                            original_contact_function = AT(uint64, value_20, 528);
                            vehicles_long_2d9b90 = (int64)hook_ignore_carried_ped_contact;
                            install_contact_hook(&vehicle_contact_hook_table);
                            vehicle_contact_table_address = value_20;
                        }
                        *(uint64 *)current_vehicle_contact_hook_table = &vehicle_contact_hook_table;
                        write_log_line("nocontact on: inst %x vtable %x slot 0x210 %x", (uint32)current_vehicle_contact_hook_table,
                                       value_20, original_contact_function);
                    }
                }
            }
        }
        goto LABEL_152;
    }
LABEL_150:
    if (contact_hooked_vehicle)
        restore_vehicle_contact_table();
LABEL_152:
    if (int_2effa0) {
        value_10 = 1097859072;
        int_2effa0 = 0;
        boost_vehicle_forward(&wide_7, AS(vec_f4, 15.0));
    }
    entity_15 = get_entity_from_handle(&wide_7);
    if (!vehicles_int_2effb0 ||
        (entity_16 = get_entity_from_handle(&wide_7), !(uint32)is_protagonist_model_vehicle(entity_16, -819759293))) {
        if (!vehicles_int_2effb0)
            vehicle_last_handled_entity = 0;
        if (vehicles_int_2effb0 == vehicles_int_2eff58) {
            if (entity_15 == 0 || vehicles_int_2effb0 == 0 || menu_frame_counter % 0x1Eu != 17 || has_vehicle_nitrous_recipe(&wide_7))
                goto LABEL_170;
        } else if (!entity_15) {
        LABEL_169:
            vehicles_int_2eff58 = vehicles_int_2effb0;
            goto LABEL_170;
        }
        set_vehicle_nitrous_recipe(&wide_7, vehicles_int_2effb0);
        text_3 = "on";
        if (!vehicles_int_2effb0)
            text_3 = "off";
        write_log_line("nitro %s car %x", text_3, (uint32)wide_7, *(double *)&value_10);
        goto LABEL_169;
    }
    if (vehicle_last_handled_entity != (uint64)wide_7) {
        vehicle_last_handled_entity = wide_7;
        set_vehicle_nitrous_recipe(&wide_7, 0);
        text_2 = translate_text("No nitrous or KERS on this vehicle: it crashes the game");
        set_game_text_translated(text_2);
    }
LABEL_170:
    if (vehicles_int_2effb4)
        refill_vehicle_boost_gauge(&wide_7);
    memset(current_ufo_pilot_entity_2, 0, sizeof(current_ufo_pilot_entity_2));
    memset(&vector_26, 0, sizeof(vector_26));
    if (!vehicles_int_2f0210 || integrity_block_frame || (entity_23 = get_entity_from_handle(&wide_7)) == 0) {
        entity_17 = 0;
    LABEL_175:
        value_21 = 0;
        goto LABEL_176;
    }
    entity_17 = entity_23;
    if (AT(uint8, entity_23, 48) != 2)
        goto LABEL_175;
    value_21 = (uint8)(AT(uint8, entity_23, 250) - 11) < 0xFEu;
LABEL_176:
    value_22 = vehicles_long_2f0200;
    value_23 = 2424539667LL;
    current_ufo_pilot_entity = *((uint64 *)&vehicles_long_2f0200 + 1) | vehicles_long_2f0200;
    LOW8(current_ufo_pilot_entity) = vehicles_long_2f0200 == 0;
    if (value_21 == (uint8)current_ufo_pilot_entity) {
        if (!value_21) {
            *(uint128 *)current_ufo_pilot_entity_2 = vehicles_long_2f0200;
            *(uint64 *)&current_ufo_pilot_entity_2[16] = 3212836864LL;
            call_native_guarded(NATIVE_SET_PED_MAX_TIME_UNDERWATER, current_ufo_pilot_entity_2, 3u, &vector_26);
            vehicles_long_2f0200 = 0u;
            goto LABEL_203;
        }
        current_ufo_pilot_entity = (int64)current_ufo_pilot_entity_2;
        *(uint128 *)current_ufo_pilot_entity_2 = model_hash_2;
        vehicles_long_2f0200 = model_hash_2;
        *(uint64 *)&current_ufo_pilot_entity_2[16] = 1203982336;
        call_native_guarded(NATIVE_SET_PED_MAX_TIME_UNDERWATER, current_ufo_pilot_entity_2, 3u, &vector_26);
    } else if (!value_21) {
        goto LABEL_203;
    }
    value_24 = AT(uint32, entity_17, 156);
    value_25 = game_4029D0(value_24, current_ufo_pilot_entity, value_22, value_23);
    value_26 = game_5725E0(value_24);
    value_27 = game_68BDB0(value_24);
    value_28 = 0;
    if (value_27 && (value_29 = AT(uint64, value_27, 240)) != 0) {
        value_30 = AT(uint32, value_27, 236);
        if ((uint32)value_30 >= 8)
            value_30 = 8;
    } else {
        value_29 = 0;
        value_30 = 0;
    }
    value_31 = 288 * value_30;
    for (jj = 0; value_31 != jj; jj += 288) {
        value_32 = *(uint8 *)(value_29 + jj + 237);
        value_28 |= value_32;
    }
    if (value_28)
        reset_vehicle_visual_damage(entity_17);
    if (value_25 && (AT(uint32, value_25, 3956) & 0x5FF) != 0) {
        game_3766730(value_25, 5, 0);
        reset_vehicle_visual_damage(entity_17);
    }
    if (value_26) {
        if (AT(float, value_26, 68) > 0.5)
            AT(uint8, value_26, 16) &= ~1u;
        if (value_25 && AT(float, value_26, 68) > 0.5) {
            *(uint128 *)current_ufo_pilot_entity_2 = wide_7;
            *(uint64 *)&current_ufo_pilot_entity_2[16] = 1065353216;
            call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_HEALTH, current_ufo_pilot_entity_2, 3u, &vector_26);
            *(uint64 *)&current_ufo_pilot_entity_2[16] = 1;
            *(uint64 *)&current_ufo_pilot_entity_2[24] = 1;
            *(uint64 *)&current_ufo_pilot_entity_2[32] = 0;
            call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_ON, current_ufo_pilot_entity_2, 5u, &vector_26);
        }
        value_33 = AT(float, value_26, 68) > 0.5;
    } else {
    LABEL_203:
        value_33 = 0;
    }
    value_34 = vehicle_drive_mode_choice > 0 && vehicle_drive_mode_choice <= 4 && integrity_block_frame == 0;
    memset(&vector_26, 0, 24);
    memset(current_ufo_pilot_entity_2, 0, 32);
    entity_18 = get_entity_from_handle(&wide_7);
    if (!vehicles_int_2f021c || integrity_block_frame || !entity_18 || vehicle_drive_time_mode || slow_motion_level ||
        (uint32)take_button_press(8)) {
        if (vehicles_int_2f0218) {
            *(uint64 *)vector_26.m256_f32 = 1065353216;
            call_native_guarded(NATIVE_SET_TIME_SCALE, &vector_26, 1u, current_ufo_pilot_entity_2);
            vehicles_int_2f0218 = 0;
            vehicles_int_2f0214 = 0;
        }
    } else {
        *(uint128 *)vector_26.m256_f32 = wide_7;
        call_native_guarded(NATIVE_IS_VEHICLE_ON_ALL_WHEELS, &vector_26, 2u, current_ufo_pilot_entity_2);
        value_145 = 0;
        if ((current_ufo_pilot_entity_2[0] & 1) == 0)
            value_145 = vehicles_int_2f0214 + 1;
        vehicles_int_2f0214 = value_145;
        value_146 = value_145 >= 8;
        if (vehicles_int_2f0218 != value_146) {
            value_147 = 1065353216;
            if (value_145 >= 8)
                value_147 = 1051931443;
            *(uint64 *)vector_26.m256_f32 = value_147;
            call_native_guarded(NATIVE_SET_TIME_SCALE, &vector_26, 1u, current_ufo_pilot_entity_2);
            vehicles_int_2f0218 = value_146;
        }
    }
    if ((vehicles_int_2effbc != 0 || value_34 || value_33) && get_entity_from_handle(&wide_7)) {
        entity_19 = get_entity_from_handle(&wide_7);
        if (entity_19 && AT(uint8, entity_19, 48) == 2 && !AT(uint8, entity_19, 250))
            value_35 = game_574910(AT(uint32, entity_19, 156));
        else
            value_35 = 0;
        if (stored_vehicle_handle != wide_7)
            release_stored_vehicle_handle();
        if (value_35) {
            stored_vehicle_handle = wide_7;
            AT(uint32, value_35, 1080) = 1105933108;
        }
        if (!value_33 && value_34) {
            entity_20 = get_entity_from_handle(&stored_vehicle_handle);
            if (entity_20) {
                value_36 = game_574910(AT(uint32, entity_20, 156));
                if (value_36)
                    AT(float, value_36, 1080) = vehicles_data_27b040[vehicle_drive_mode_choice] * 9.8000002;
            }
        }
        entity_21 = get_entity_from_handle(&stored_vehicle_handle);
        if (entity_21 != 0 && value_33) {
            value_37 = game_574910(AT(uint32, entity_21, 156));
            if (value_37)
                AT(uint32, value_37, 1080) = 1105933108;
        }
    } else if (stored_vehicle_handle != 0) {
        release_stored_vehicle_handle();
    }
    entity_22 = get_entity_from_handle(&wide_7);
    text_46 = 0;
    buffer_1[0] = 0.0;
    vector_29.m128_u64[0] = entity_22;
    if (entity_22)
        value_38 = AT(uint32, entity_22, 120);
    else
        value_38 = 0;
    LOW32(entity_44) = value_38;
    value_39 = vehicles_int_2f0234;
    if (vehicles_int_2f0310 > 0 && vehicles_int_2f030c <= 0 && !vehicles_int_2f023c) {
        vehicles_int_2f023c = 1;
        ++game_native_call_count;
    }
    LOW32(set_game_text_translated_2) = vehicles_int_2f023c;
    if (vehicles_int_2f023c != 0 || vehicles_byte_2f02fe == 0) {
        vehicles_int_2f030c = vehicles_int_2f0310;
        if (vehicles_byte_2f02fe == 0 && vehicles_int_2f023c != 0) {
            text_4 = translate_text("Drive in air: R1 raises the road, L1 lowers it.~n~Lift car (m) takes the car up from the ground.");
            names_to_icons = expand_button_names_to_icons(vehicles_data_2f0320, &vehicle_hint_text_buffer, text_4);
            text_5 = translate_text("~n~The road is ready a few seconds after you switch it on.");
            copy_utf8_string(names_to_icons, &vehicle_hint_text_buffer, text_5);
            set_game_text_translated_2 = set_game_text_translated(vehicles_data_2f0320);
            vehicles_byte_2f02fe = 1;
            goto LABEL_250;
        }
        vehicles_byte_2f02fe = vehicles_int_2f023c != 0;
        if (vehicles_int_2f023c) {
        LABEL_250:
            if (!value_39)
                goto LABEL_251;
            goto LABEL_255;
        }
    } else {
        if (vehicles_int_2f0310) {
            vehicles_int_2f0310 = 0;
            ++game_native_call_count;
        }
        LOW32(set_game_text_translated_2) = vehicles_int_2f0310;
        vehicles_byte_2f02fe = 0;
        vehicles_int_2f030c = vehicles_int_2f0310;
    }
    vehicles_int_2f02f8 = 0;
LABEL_251:
    if (vehicles_byte_2f02fd && vehicles_int_2f0310) {
        LOW32(set_game_text_translated_2) = 0;
        vehicles_int_2f0310 = 0;
        vehicles_int_2f02f8 = 0;
        ++game_native_call_count;
    }
    value_39 = 0;
    vehicles_byte_2f02fc = 0;
LABEL_255:
    value_40 = 0;
    current_driving_zone_objects = (int128 *)&driving_zone_objects;
    vehicles_byte_2f02fd = value_39;
    vehicles_int_2f0234 = value_39;
    value_41 = 1;
    value_42 = 0;
    vector_30.m128_i32[0] = 0;
    while (2) {
        if (value_42 != 144) {
            if (!vehicles_int_2f023c && !vehicles_int_2f0240) {
                set_game_text_translated_2 = get_entity_from_handle(current_driving_zone_objects);
                if (set_game_text_translated_2)
                    set_game_text_translated_2 = delete_entity_by_handle_15446a(current_driving_zone_objects, &model_hash_2);
                *(uint16 *)&oriented_zone_table[value_42 + 20] = 0;
                vehicles_int_2f0234 = 0;
                vehicles_byte_2f0238 = 0;
                *current_driving_zone_objects = 0u;
                goto LABEL_277;
            }
            set_game_text_translated_2 = get_entity_from_handle(current_driving_zone_objects);
            if (!set_game_text_translated_2) {
                *(uint16 *)&oriented_zone_table[value_42 + 20] = 0;
                *current_driving_zone_objects = 0u;
                if (!value_40)
                    int_2deac4 = value_41;
                LOW32(set_game_text_translated_2) = 1;
                value_40 = 1;
                goto LABEL_277;
            }
            value_43 = oriented_zone_table[value_42 + 20];
            if (value_43 > 0x4Au) {
                ++vector_30.m128_i32[0];
                goto LABEL_277;
            }
            LOW8(set_game_text_translated_2) = value_43 + 1;
            oriented_zone_table[value_42 + 20] = set_game_text_translated_2;
            if ((uint8)set_game_text_translated_2 == 8) {
                vehicle_recipe_value = get_vehicle_recipe_value(current_driving_zone_objects, 0xF225A922);
                if (vehicle_recipe_value) {
                    if (vehicle_recipe_value == -1870427629) {
                        value_44 = NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE;
                        value_45 = 2424539667LL;
                        current_driving_zone_objects_2 = current_driving_zone_objects;
                        goto LABEL_275;
                    }
                    set_game_text_translated_2 = delete_entity_by_handle_15446a(current_driving_zone_objects, &model_hash_2);
                    goto LABEL_277;
                }
                LOW32(set_game_text_translated_2) = oriented_zone_table[value_42 + 20];
            }
            if ((uint8)set_game_text_translated_2 == 75) {
                value_44 = NATIVE_FREEZE_ENTITY_POSITION;
                current_driving_zone_objects_2 = current_driving_zone_objects;
                value_45 = 1;
            LABEL_275:
                set_game_text_translated_2 = call_native_int(value_44, current_driving_zone_objects_2, 3, value_45, 0, 0);
            }
        LABEL_277:
            ++current_driving_zone_objects;
            value_42 += 24;
            ++value_41;
            continue;
        }
        break;
    }
    if (vehicles_int_2f023c || vehicles_int_2f0240) {
        LOW32(set_game_text_translated_2) = vehicle_hint_text_buffer;
        value_46 = vector_29.m128_u64[0];
        value_47 = vector_30.m128_i32[0];
        if (!vehicle_hint_text_buffer) {
            if (menu_frame_counter)
                LOW32(set_game_text_translated_2) = menu_frame_counter;
            else
                LOW32(set_game_text_translated_2) = 1;
            vehicle_hint_text_buffer = set_game_text_translated_2;
        }
        if (vector_30.m128_i32[0] == 6 && (vehicles_byte_2f0454 & 1) == 0) {
            vehicles_byte_2f0454 = 1;
            write_log_line("air / water road ready after %d frames", menu_frame_counter - set_game_text_translated_2);
            text_6 = translate_text("Drive in air / on water: the road is ready");
            set_game_text_translated_2 = set_game_text_translated(text_6);
        }
    } else {
        vehicle_hint_text_buffer = 0;
        value_46 = vector_29.m128_u64[0];
        value_47 = vector_30.m128_i32[0];
        vehicles_byte_2f0454 = 0;
    }
    if (vehicles_int_2f023c || vehicles_int_2f0240) {
        if (value_47 == 6 && value_46 != 0) {
            if (AT(uint8, value_46, 48) != 2 || AT(uint8, value_46, 250)) {
                amount_2 = -1000000000.0;
                goto LABEL_298;
            }
            *(uint128 *)vector_26.m256_f32 = wide_7;
            *(uint64 *)&vector_26.m256_f32[4] = 0;
            memset(current_ufo_pilot_entity_2, 0, 32);
            get_entity_coords_2d(value_46, (float *)&text_46);
            call_native_guarded(NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND, &vector_26, 3u, current_ufo_pilot_entity_2);
            amount_11 = *(float *)current_ufo_pilot_entity_2;
            if (vehicles_int_2f0234 || *(float *)current_ufo_pilot_entity_2 >= 0.69999999) {
                amount_12 = *(float *)&vehicles_int_2cb230;
            } else {
                amount_12 = *(float *)current_ufo_pilot_entity_2;
                vehicles_int_2cb230 = *(uint32 *)current_ufo_pilot_entity_2;
            }
            value_136 = vehicles_int_2f0310;
            amount_33 = 0.0;
            LOW32(set_game_text_translated_2) = wide_7;
            amount_22 = *(float *)&entity_44 - amount_12;
            if (wide_7 == vehicles_long_2f02e0) {
                if (vehicles_byte_2f02fc != 1 ||
                    (LOW8(set_game_text_translated_2) = 2, amount_22 <= (float)(*(float *)&vehicles_int_2f02f4 + 1.0))) {
                LABEL_768:
                    vector_30.m128_i32[0] = *(uint32 *)current_ufo_pilot_entity_2;
                    if (vehicles_int_2f023c && vehicles_int_2f0310 != vehicles_int_2f02f8) {
                        vector_27.m128_f32[0] = *(float *)&entity_44 - amount_12;
                        vehicles_int_2f02f8 = vehicles_int_2f0310;
                        vector_28.m128_f32[0] = *(float *)&entity_44 - *(float *)current_ufo_pilot_entity_2;
                        LOW32(set_game_text_translated_2) = get_ground_height_at((int64)&amount_33, AS_DOUBLE((uint64)(uint32)text_46),
                                                                                 AS_DOUBLE((uint64)HIGH32(text_46)), amount_22 + 2.0);
                        if ((uint32)set_game_text_translated_2 == 1)
                            amount_23 = maxf(amount_33, vector_28.m128_f32[0]);
                        else
                            amount_23 = vector_28.m128_f32[0];
                        vehicles_int_2f02f4 = LOW32(amount_23);
                        if (amount_23 <= -500.0 || amount_23 >= 5000.0) {
                            set_game_text_translated_2 = write_log_line("lift %d m: no ground (%d)", value_136, (int)amount_23);
                        } else if (value_136 <= 0) {
                            vehicle_lift_target_height = -831624408;
                            vehicles_byte_2f02fc = 2 * (vehicles_int_2f0234 != 0);
                        } else {
                            if (vehicles_int_2f0234) {
                                if (vehicles_byte_2f02fc == 1) {
                                    value_140 = 1;
                                    goto LABEL_860;
                                }
                                value_140 = 2;
                                value_151 = 2;
                            } else {
                                vehicles_int_2f0234 = 1;
                                *(float *)&vehicle_lift_road_height = vector_27.m128_f32[0] + -0.30000001;
                                value_140 = 1;
                                value_151 = 1;
                            }
                            vehicles_byte_2f02fc = value_151;
                        LABEL_860:
                            *(float *)&vehicle_lift_target_height = amount_23 + (float)value_136;
                            set_game_text_translated_2 =
                                write_log_line("lift %d m: st %d base %d wheels %d road %d", value_136, value_140, (int)amount_23,
                                               (int)vector_27.m128_f32[0], (int)*(float *)&vehicle_lift_road_height);
                        }
                        amount_11 = vector_30.m128_f32[0];
                    }
                    if (!vehicles_int_2f0240)
                        goto LABEL_872;
                    if (vehicles_byte_2f02fc == 1)
                        goto LABEL_872;
                    LOW32(set_game_text_translated_2) =
                        get_ground_height_at((int64)buffer_1, AS_DOUBLE((uint64)(uint32)text_46), AS_DOUBLE((uint64)HIGH32(text_46)),
                                             *(float *)&entity_44 + 2.0);
                    amount_11 = vector_30.m128_f32[0];
                    if ((uint32)set_game_text_translated_2 != 1)
                        goto LABEL_872;
                    amount_24 = *(float *)&entity_44 - *(float *)&vehicles_int_2cb230;
                    LOW32(set_game_text_translated_2) = menu_frame_counter - vehicle_lift_started_at;
                    if ((uint32)(menu_frame_counter - vehicle_lift_started_at) > 3 ||
                        (amount_2 = *(float *)&vehicles_int_2f0300, (float)(*(float *)&vehicles_int_2f0300 + -0.30000001) > amount_24)) {
                        if (amount_24 < (float)(buffer_1[0] + 0.5)) {
                            vehicle_lift_wait_frames = 0;
                            amount_2 = minf(amount_24 + -0.02, buffer_1[0]);
                            vehicles_int_2f0300 = LOW32(amount_2);
                            goto LABEL_870;
                        }
                    LABEL_872:
                        amount_2 = -1000000000.0;
                        if (vehicles_int_2f023c) {
                            if (!vehicles_int_2f0234 && amount_11 > 0.80000001 && *(float *)&vehicles_int_2f0228 >= *(float *)&entity_44) {
                                value_152 = vehicles_byte_2f02fc;
                                vehicles_int_2f0234 = 1;
                                amount_26 = (float)(*(float *)&entity_44 - *(float *)&vehicles_int_2cb230) + -0.02;
                                goto LABEL_882;
                            }
                            value_152 = vehicles_byte_2f02fc;
                            if (vehicles_int_2f0234 != 0 && vehicles_byte_2f02fc != 1) {
                                if ((float)(*(float *)&vehicles_int_2cb230 + 0.15000001) > amount_11) {
                                LABEL_298:
                                    vehicles_int_2f0234 = 0;
                                    goto LABEL_300;
                                }
                            LABEL_881:
                                amount_26 = *(float *)&vehicle_lift_road_height;
                            LABEL_882:
                                LOW32(value_153) = pressed_pad_buttons;
                                vector_16.m128i_i64[0] = 0x40000000800LL;
                                vector_16.m128i_i64[1] = 0x40000000800LL;
                                LOW32(wide_5) = 1036831949;
                                DWORD1(wide_5) = 1036831949;
                                DWORD2(wide_5) = 1036831949;
                                HIGH32(wide_5) = 1036831949;
                                WORD2(value_153) = pressed_pad_buttons;
                                vector_17 =
                                    (Vec128)(*(uint128 *)&PUT_DOWN(v_pcmpeqd((Vec128)(value_153 & 0x40000000800LL), vector_16)) & wide_5);
                                LOW32(amount_27) = v_hsubps(vector_17, vector_17).m128_u32[0];
                                if (!value_152 || value_152 == 2 && amount_27 != 0.0 ||
                                    (amount_27 = *(float *)&vehicle_lift_target_height - amount_26, amount_28 = 0.1,
                                     (float)(*(float *)&vehicle_lift_target_height - amount_26) <= 0.1) &&
                                        (amount_28 = -0.1, amount_27 >= -0.1)) {
                                    amount_28 = amount_27;
                                    vehicles_byte_2f02fc = 0;
                                }
                                amount_2 = amount_26 + amount_28;
                                *(float *)&vehicle_lift_road_height = amount_26 + amount_28;
                            } else if (vehicles_int_2f0234) {
                                goto LABEL_881;
                            }
                        }
                    LABEL_300:
                        vector_1 = (Vec128)AT(uint64, value_46, 80);
                        goto LABEL_301;
                    }
                    if (amount_24 >= (float)(maxf(*(float *)&vehicles_int_2f0300, buffer_1[0]) + 0.5))
                        goto LABEL_872;
                LABEL_870:
                    amount_25 = buffer_1[0] - amount_2;
                    if ((float)(buffer_1[0] - amount_2) > 0.050000001) {
                        amount_2 = amount_2 + minf(amount_25, 0.1);
                        vehicles_int_2f0300 = LOW32(amount_2);
                        goto LABEL_891;
                    }
                    if (amount_25 <= -0.40000001) {
                        if ((uint32)++vehicle_lift_wait_frames >= 0x97) {
                            amount_2 = amount_2 + -0.02;
                            vehicles_int_2f0300 = LOW32(amount_2);
                        }
                    } else {
                    LABEL_891:
                        vehicle_lift_wait_frames = 0;
                    }
                    LOW32(set_game_text_translated_2) = menu_frame_counter;
                    buffer_1[0] = amount_2;
                    vehicle_lift_started_at = menu_frame_counter;
                    goto LABEL_298;
                }
            } else {
                vehicles_long_2f02e0 = wide_7;
                LOW32(set_game_text_translated_2) = 0;
            }
            vehicles_byte_2f02fc = set_game_text_translated_2;
            goto LABEL_768;
        }
        amount_2 = -1000000000.0;
        vehicles_int_2f0234 = 0;
        if (value_46)
            goto LABEL_300;
        vector_1 = AS(Vec128, 0u);
    LABEL_301:
        vector_30 = vector_1;
        if (amount_2 > -100000000.0) {
            vector_2 = vector_30;
            vector_3 = v_mulps(vector_2, vector_2);
            vector_5.m128_i32[0] = vector_3.m128_i32[1];
            *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_3.m128_u32[3], vector_3.m128_u32[1]);
            vector_5.m128_i32[3] = vector_3.m128_i32[3];
            vector_4 = vector_5;
            vector_4.m128_i32[0] = sqrtf((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + vector_5.m128_f32[0]);
            vector_29 = vector_4;
            if (vector_4.m128_f32[0] > 0.0099999998) {
                LOW16(vector_26.m256_f32[1]) = 0;
                vector_26.m256_f32[0] = 0.0;
                LOW16(amount_34) = 0;
                amount_33 = 0.0;
                pointer_1 = &vehicles_data_2f0265;
                value_48 = 0;
                amount_37 = amount_2;
                vector_28.m128_i32[0] = vehicle_road_probe_point;
                vector_27 = (Vec128)(uint64)text_46;
                LOW32(loader_file_channel_3) = HIGH32(vehicle_road_probe_point);
                while (value_48 != 6) {
                    if (vehicles_byte_2f0238) {
                        if (vehicles_int_2f0234 ||
                            (LOW32(set_game_text_translated_2) = vehicle_lift_started_at, vehicle_lift_started_at == menu_frame_counter)) {
                            if (*pointer_1 && *(float *)(pointer_1 - 5) != amount_2) {
                                set_game_text_translated_2 = place_oriented_zone_object(
                                    value_48, *(float *)(pointer_1 - 21), *(float *)(pointer_1 - 17),
                                    AS_DOUBLE((uint64) * (uint32 *)(pointer_1 - 13)), *(float *)(pointer_1 - 9), amount_37);
                                amount_2 = amount_37;
                            }
                        }
                    } else {
                        *pointer_1 = 0;
                    }
                    ++value_48;
                    pointer_1 += 24;
                }
                vector_6.m128_i32[0] = vector_29.m128_i32[0];
                vector_6.m128_i32[1] = vector_29.m128_i32[0];
                vector_6.m128_i32[2] = vector_29.m128_i32[0];
                vector_6.m128_i32[3] = vector_29.m128_i32[0];
                vector_7 = v_divps(vector_30, vector_6);
                LOW32(wide_1) = vector_27.m128_i32[1];
                *(uint64 *)((char *)&wide_1 + 4) = JOIN64(vector_27.m128_u32[3], vector_27.m128_u32[1]);
                HIGH32(wide_1) = vector_27.m128_i32[3];
                wide_6 = wide_1;
                LOW32(wide_2) = 0x80000000;
                DWORD1(wide_2) = 0x80000000;
                DWORD2(wide_2) = 0x80000000;
                HIGH32(wide_2) = 0x80000000;
                LOW8(set_game_text_translated_2) =
                    (float)((float)(vector_7.m128_f32[0] * (float)(vector_27.m128_f32[0] - vector_28.m128_f32[0])) +
                            (float)(vector_7.m128_f32[1] * (float)(vector_27.m128_f32[1] - *(float *)&loader_file_channel_3))) < -0.02;
                value_49 = 0;
                vector_29 = v_blendvps(vector_7, (Vec128)(*(uint128 *)&vector_7 ^ wide_2),
                                       (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)set_game_text_translated_2), 31));
                while (value_49 != 6) {
                    vector_8.m128_i32[0] = 0x40000000;
                    vector_8.m128_i32[1] = 0x40000000;
                    vector_8.m128_i32[2] = 0x40000000;
                    vector_8.m128_i32[3] = 0x40000000;
                    value_50 = 1;
                    pointer_3 = &vehicles_data_2f0265;
                    value_51 = 0;
                    *((uint8 *)&amount_33 + value_49) = 1;
                    vector_9.m128_f32[0] = (float)(value_49 - 1);
                    vector_9.m128_f32[1] = vector_9.m128_f32[0];
                    vector_9.m128_f32[2] = vector_9.m128_f32[0];
                    vector_9.m128_f32[3] = vector_9.m128_f32[0];
                    *(uint64 *)current_ufo_pilot_entity_2 = v_fmadd213ps(v_mulps(vector_9, vector_29), vector_8, vector_27).m128_u64[0];
                    while (value_50 && value_51 != 6) {
                        value_50 = 1;
                        if (*pointer_3) {
                            get_offset_in_zone_axes(value_51, (float *)current_ufo_pilot_entity_2, &amount_31, &amount_32);
                            if (amount_31 <= 1.25 && amount_32 <= 5.0) {
                                value_50 = 0;
                                *((uint8 *)vector_26.m256_f32 + value_51) = 1;
                                *((uint8 *)&amount_33 + value_49) = 0;
                            }
                        }
                        ++value_51;
                        pointer_3 += 24;
                    }
                    ++value_49;
                }
                value_52 = 0;
                vector_28 = v_movshdup(vector_29);
                while (1) {
                    if (value_52 == 6) {
                        vehicles_byte_2f0238 = 1;
                        goto LABEL_351;
                    }
                    pointer_4 = &vehicles_data_2f0265;
                    value_53 = 0;
                    amount_5 = (float)(value_52 - 1);
                    *(float *)&loader_file_channel_3 = (float)(2.0 * (float)(amount_5 * vector_29.m128_f32[0])) + vector_27.m128_f32[0];
                    *(float *)&value_187 = (float)(2.0 * (float)(amount_5 * vector_28.m128_f32[0])) + *(float *)&wide_6;
                    value_54 = -1;
                    amount_6 = -1.0;
                    while (value_53 != 6 && *((uint8 *)&amount_33 + value_52)) {
                        if (*((uint8 *)vector_26.m256_f32 + value_53))
                            goto LABEL_345;
                        amount_7 = 1.0e12;
                        if (*pointer_4) {
                            vector_30.m128_f32[0] = amount_6;
                            get_offset_in_zone_axes(value_53, (float *)&text_46, &amount_31, &amount_32);
                            if (amount_31 < 3.8999999 && amount_32 < 7.8000002) {
                                amount_6 = vector_30.m128_f32[0];
                                goto LABEL_345;
                            }
                            amount_7 = (float)(amount_31 * amount_31) + (float)(amount_32 * amount_32);
                            amount_6 = vector_30.m128_f32[0];
                        }
                        value_55 = amount_7 <= amount_6;
                        amount_6 = maxf(amount_7, amount_6);
                        if (!value_55)
                            value_54 = value_53;
                    LABEL_345:
                        ++value_53;
                        pointer_4 += 24;
                    }
                    if (value_54 >= 0) {
                        place_oriented_zone_object(value_54, *(float *)&loader_file_channel_3, *(float *)&value_187,
                                                   *(double *)vector_29.m128_u64, vector_28.m128_f32[0], amount_37);
                        *((uint8 *)vector_26.m256_f32 + (uint32)value_54) = 1;
                    }
                    ++value_52;
                }
            }
        }
        if (vehicles_byte_2f0238 || menu_frame_counter % 0x3Cu == 13) {
            pointer_2 = &vehicles_data_2f0265;
            current_driving_zone_objects_3 = (int128 *)&driving_zone_objects;
            for (kk = 0; kk != 6 && (uint32)get_player_position((int128 *)current_ufo_pilot_entity_2, &vector_26); ++kk) {
                if (*(pointer_2 - 1) == 75) {
                    amount_3 = vector_26.m256_f32[0];
                    amount_4 = vector_26.m256_f32[1];
                    *pointer_2 = 0;
                    set_entity_position(current_driving_zone_objects_3, amount_3, amount_4,
                                        (float)((float)(int)kk * 3.0) + (float)(vector_26.m256_f32[2] + 150.0), 0.0);
                }
                pointer_2 += 24;
                ++current_driving_zone_objects_3;
            }
            vehicles_byte_2f0238 = 0;
        }
    LABEL_351:
        vehicles_int_2f0228 = (int)entity_44;
        vehicle_road_probe_point = text_46;
    }
    if (byte_2ed254) {
        entity_24 = get_entity_from_handle(&ufo_pilot_entity);
        value_56 = menu_frame_counter - int_2ed250;
        if (!entity_24)
            goto LABEL_384;
        entity_25 = entity_24;
        entity_26 = get_entity_from_handle(&wide_7);
        value_57 = AT(uint8, entity_25, 250);
        entity_27 = entity_26;
        value_58 = entity_25 == entity_26;
        value_59 = 0;
        if (integrity_block_frame) {
        LABEL_355:
            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &ufo_pilot_entity, 3, 0, 0, 0);
            value_60 = byte_2ed254;
            if (entity_25 == entity_27 || byte_2ed254 != 1) {
            LABEL_386:
                write_log_line("sky spawn ended: st %d in %d after %u frames", value_60, value_58, value_56);
            LABEL_387:
                byte_2ed254 = 0;
                goto LABEL_388;
            }
            if (integrity_block_frame) {
                value_60 = 1;
            LABEL_385:
                value_58 = 0;
                goto LABEL_386;
            }
            delete_entity_by_handle_15446a(&ufo_pilot_entity, &model_hash_2);
        LABEL_384:
            value_60 = byte_2ed254;
            goto LABEL_385;
        }
        value_61 = byte_2ed254;
        if (byte_2ed254 == 1) {
            value_62 = 180;
            if (!is_frame_rate_high)
                value_62 = 90;
            if (value_56 > value_62)
                goto LABEL_355;
        } else if (entity_25 != entity_27) {
            goto LABEL_355;
        }
        *(uint128 *)current_ufo_pilot_entity_2 = ufo_pilot_entity;
        *(uint64 *)&current_ufo_pilot_entity_2[16] = 1;
        *(uint64 *)&current_ufo_pilot_entity_2[24] = 1;
        *(uint64 *)&current_ufo_pilot_entity_2[32] = 0;
        memset(&vector_26, 0, sizeof(vector_26));
        if ((uint8)byte_2ed254 <= 2u) {
            call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &ufo_pilot_entity, 3, 1, 0, 0);
            value_61 = byte_2ed254;
            value_59 = 0;
        }
        if (value_61 == 2) {
            call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_ON, current_ufo_pilot_entity_2, 5u, &vector_26);
            value_138 = 150;
            if (value_57 == 1)
                value_138 = 20;
            if (value_56 >= value_138 << (is_frame_rate_high != 0)) {
                call_native_int(NATIVE_FREEZE_ENTITY_POSITION, &ufo_pilot_entity, 3, 0, 0, 0);
                byte_2ed254 = 3;
                goto LABEL_801;
            }
        } else {
            if (value_61 != 1) {
                if (value_57 == 1) {
                    value_139 = 60;
                    if (!is_frame_rate_high)
                        value_139 = 30;
                    if (value_56 < value_139) {
                        vector_15.m128_i32[3] = 1065353216;
                        vector_15.m128_i32[2] = AT(uint32, entity_25, 88);
                        vector_15.m128_u64[0] = AT(uint64, entity_25, 80);
                        *(Vec128 *)&current_ufo_pilot_entity_2[16] = v_mulps(vector_15, (Vec128)block_2423f0);
                        call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, current_ufo_pilot_entity_2, 4u, &vector_26);
                        goto LABEL_388;
                    }
                }
                LOW8(value_59) = value_57 == 1;
                write_log_line("sky spawn flying: plane %d", value_59, 0.0);
                goto LABEL_387;
            }
            if (entity_25 == entity_27) {
                byte_2ed254 = 2;
            LABEL_801:
                int_2ed250 = menu_frame_counter;
            }
        }
    }
LABEL_388:
    if (vehicle_hint_vehicle == 0 && !is_handling_reset_requested && handling_loaded_model == handling_applied_model &&
        !handling_loaded_model && !vehicle_drive_option_choice && !vehicle_menu_entry_argument && !handling_slider_state &&
        vehicles_block_2f0480 == 0) {
        value_148 = 0;
        while (value_148 != 32) {
            value_149 = *(uint32 *)((char *)&vehicle_handling_slider_values + value_148);
            value_150 = 100;
            if (value_148 == 24)
                value_150 = 0;
            value_148 += 4;
            if (value_149 != value_150)
                goto LABEL_394;
        }
        goto LABEL_566;
    }
LABEL_394:
    if (!(uint32)get_player_position(&model_hash_2, buffer_2))
        goto LABEL_566;
    wide_7 = 0u;
    wide_8 = 0u;
    get_ped_vehicle(&model_hash_2, &wide_7);
    if (integrity_block_frame)
        reset_handling_sliders();
    entity_28 = (uint8 *)get_entity_from_handle(&wide_7);
    entity_29 = get_entity_from_handle(&vehicles_block_2f0480);
    current_vehicle_drive_option_choice = vehicle_drive_option_choice;
    entity_30 = entity_29;
    if (vehicle_drive_option_choice) {
        current_handling_slider_state = 0;
        vehicle_drive_option_choice = 0;
        if (entity_28 && entity_28[48] == 2 && (value_65 = game_A5A6C0(*((uint32 *)entity_28 + 39))) != 0)
            value_66 = AT(uint64, value_65, 88);
        else
            value_66 = 0;
        if (current_vehicle_drive_option_choice != 1) {
            if (current_vehicle_drive_option_choice == 2 || current_vehicle_drive_option_choice == 51) {
                current_handling_slider_state = handling_slider_state;
                value_67 = value_66 != 0;
                if (current_vehicle_drive_option_choice == 2 && value_66) {
                    text_7 = "Remembered the handling of";
                    handling_vehicle_record_id = AT(uint32, value_66, 8);
                    current_handling_vehicle_record_id = handling_vehicle_record_id;
                    goto LABEL_411;
                }
            LABEL_414:
                if (current_vehicle_drive_option_choice == 51 && value_67) {
                    value_68 = AT(uint32, value_66, 8);
                    vehicle_display_name = get_vehicle_display_name(AT(uint32, value_66, 8));
                    queue_favorite_change(2, 4, value_68, 0, vehicle_display_name);
                    goto LABEL_424;
                }
                text_8 = "Get in a car first";
                if (current_vehicle_drive_option_choice == 2 || current_vehicle_drive_option_choice == 51)
                    goto LABEL_422;
                if (current_vehicle_drive_option_choice == 3) {
                    if (!handling_vehicle_record_id) {
                        text_8 = "Remember a car's handling first";
                    LABEL_422:
                        text_9 = translate_text(text_8);
                        set_game_text_translated(text_9);
                        text_10 = text_8;
                    LABEL_423:
                        text_11 = translate_text(text_10);
                        show_refusal_message(text_11);
                        goto LABEL_424;
                    }
                } else if (current_vehicle_drive_option_choice > 3 && current_handling_slider_state == 0) {
                    text_10 = "This favourite was removed";
                    goto LABEL_423;
                }
                if (!current_handling_slider_state) {
                    handling_slider_state = 0;
                    play_ui_sound(3);
                    text_31 = translate_text("Car's own handling");
                    set_game_text_translated(text_31);
                    goto LABEL_424;
                }
                if (!find_data_object_by_hash(current_handling_slider_state)) {
                    text_32 = translate_text("The game has no handling record for this car");
                    set_game_text_translated(text_32);
                    text_10 = "The game has no handling record for this car";
                    goto LABEL_423;
                }
                handling_slider_state = current_handling_slider_state;
                play_ui_sound(3);
                text_7 = "Handling of";
                current_handling_vehicle_record_id = current_handling_slider_state;
                if (!entity_28)
                    text_7 = "Next car gets the handling of";
            LABEL_411:
                notify_with_vehicle_name(text_7, current_handling_vehicle_record_id);
            LABEL_424:
                ++game_native_call_count;
                goto LABEL_425;
            }
            if (current_vehicle_drive_option_choice == 3)
                current_handling_slider_state = handling_vehicle_record_id;
            else
                current_handling_slider_state = get_part_hash_by_id((uint32)(current_vehicle_drive_option_choice - 1));
        }
        value_67 = value_66 != 0;
        goto LABEL_414;
    }
LABEL_425:
    if (vehicles_block_2f0480 != 0 && entity_30 != (uint64)entity_28) {
        if (entity_30)
            restore_handling_sliders(entity_30);
        restore_vehicle_wheel_data(entity_30);
        vehicles_block_2f0480 = 0u;
    }
    if (entity_28 && entity_28[48] == 2) {
        current_handling_slider_state_2 = handling_slider_state;
        if (handling_slider_state == vehicles_int_2f0494) {
            if (!handling_slider_state)
                goto LABEL_480;
        } else {
            restore_handling_sliders(entity_28);
            restore_vehicle_wheel_data(entity_28);
            if (*(float *)&current_handling_slider_state_2 == 0.0) {
                wide_4 = 0u;
                goto LABEL_479;
            }
        }
        amount_37 = *(float *)&current_handling_slider_state_2;
        value_69 = 0;
        current_saved_wheel_field_values = saved_wheel_field_values;
        for (mm = 0; mm != 15; mm += 3) {
            pointer_5 = (uint64 *)*current_saved_wheel_field_values;
            entity_component = find_entity_component_by_type(entity_28, vehicles_data_222660[mm]);
            ++current_saved_wheel_field_values;
            value_69 |= pointer_5 != entity_component;
        }
        value_70 = LOW32(amount_37);
        if (value_69 == 0 || vehicles_int_2f0494 != LOW32(amount_37)) {
            if (!(LOW32(amount_37) ^ vehicles_int_2f0494 | value_69)) {
            LABEL_471:
                wide_4 = wide_7;
            LABEL_479:
                vehicles_block_2f0480 = wide_4;
                goto LABEL_480;
            }
        } else {
            restore_handling_sliders(entity_28);
        }
        data_object = find_data_object_by_hash(value_70);
        value_71 = 0;
        entity_44 = entity_28;
        value_185 = data_object;
        while (value_71 != 5) {
            value_72 = vehicles_data_222660[3 * value_71];
            vector_29.m128_u64[0] = 12 * value_71;
            entity_component_2 = find_entity_component_by_type(entity_28, value_72);
            entity_component_3 = (uint64)entity_component_2;
            value_73 = saved_wheel_field_values[value_71];
            if (vehicles_int_2f0494 != value_70 || entity_component_2 != (uint64 *)value_73) {
                LOW8(entity_component_2) = 1;
                vector_27.m128_u64[0] = entity_component_3;
                vector_28.m128_i32[0] = (int)entity_component_2;
                if (value_73 && (uint32)has_entity_component(entity_28, value_73)) {
                    restore_wheel_field_block((uint32)value_71);
                    vector_28.m128_i32[0] = 0;
                }
                vector_30.m128_u64[0] = value_71;
                value_74 = vehicles_int_2f0494 != value_70;
                if (data_object) {
                    value_75 = AT(uint64, data_object, 24);
                    value_76 = AT(uint32, data_object, 20);
                    if (value_75 != 0 && value_76 < 0x41) {
                        for (nn = 0; value_76 != nn; ++nn) {
                            pointer_6 = *(uint64 **)(value_75 + 8 * nn);
                            if (pointer_6 && *pointer_6 == value_72)
                                goto LABEL_457;
                        }
                    }
                }
                pointer_6 = 0;
            LABEL_457:
                value_77 = vector_30.m128_u64[0];
                wheel_backup_offset = get_wheel_backup_offset(vector_30.m128_i32[0]);
                saved_wheel_field_values[value_77] = vector_27.m128_u64[0];
                if (pointer_6) {
                    get_wheel_field_pointer(pointer_6, value_77, 0, &vector_26);
                    amount_13 = vector_26.m256_f32[0];
                } else {
                    amount_13 = 0.0;
                }
                value_78 = 0;
                value_79 = LOW32(amount_13) == 0;
                value_80 = LOW32(amount_13) - 1;
                if (!value_79) {
                    LOW32(value_187) = value_80;
                    loader_file_channel_3 = (int64)pointer_6;
                    value_81 = vector_30.m128_i32[0];
                    vector_29.m128_u64[0] += (uint64)vehicles_data_222660;
                    value_82 = vector_28.m128_i32[0];
                    LOW8(value_82) = value_74 | vector_28.m128_i8[0];
                    *(uint64 *)&wide_6 = long_2f0598 + wheel_backup_offset;
                    vector_28.m128_i32[0] = value_82;
                    while (1) {
                        wheel_field_pointer =
                            (char *)get_wheel_field_pointer(vector_27.m128_i64[0], value_81, value_78, current_ufo_pilot_entity_2);
                        if (!wheel_field_pointer)
                            break;
                        wheel_field_pointer_2 = wheel_field_pointer;
                        value_83 = *(uint16 *)(vector_29.m128_u64[0] + 10);
                        if (vector_28.m128_i8[0])
                            memcpy((uint128 *)(wide_6 + (uint32)(value_83 * value_78)), wheel_field_pointer,
                                   *(uint16 *)(vector_29.m128_u64[0] + 10));
                        value_84 = value_187;
                        value_81 = vector_30.m128_i32[0];
                        if (value_78 < (int)value_187)
                            value_84 = value_78;
                        wheel_field_pointer_3 = (char *)get_wheel_field_pointer(loader_file_channel_3, vector_30.m128_i32[0], value_84,
                                                                                current_ufo_pilot_entity_2);
                        memcpy(wheel_field_pointer_2, wheel_field_pointer_3, value_83);
                        ++value_78;
                    }
                }
                value_71 = vector_30.m128_u64[0];
                entity_28 = entity_44;
                value_70 = LOW32(amount_37);
                data_object = value_185;
                wheel_field_changed_marks[vector_30.m128_u64[0]] = value_78;
            }
            ++value_71;
        }
        vehicles_int_2f0494 = value_70;
        goto LABEL_471;
    }
LABEL_480:
    for (i1 = 0; i1 != 8; ++i1)
        handling_slider_display_values[i1] = (float)*(int *)((char *)&vehicle_handling_slider_values + i1 * 4) * 0.0099999998;
    entity_31 = get_entity_from_handle(&wide_7);
    entity_32 = get_entity_from_handle(&vehicle_hint_vehicle);
    if (entity_32 && entity_32 != entity_31)
        restore_handling_sliders(entity_32);
    if (entity_31) {
        vehicle_hint_vehicle = wide_7;
        if (AT(uint8, entity_31, 48) == 2) {
            current_handling_base_multipliers = (float *)&handling_base_multipliers;
            value_85 = 0;
            vector_27.m128_u64[0] = entity_31;
            while (value_85 != 8) {
                value_86 = 0;
                if (value_85 != 6)
                    value_86 = 1065353216;
                vector_30.m128_i32[0] = value_86;
                entity_component_4 = find_entity_component_by_type(entity_31, (int)(&pointer_224970)[4 * value_85 + 1]);
                amount_14 = vector_30.m128_f32[0];
                if (entity_component_4) {
                    amount_15 = handling_slider_display_values[value_85];
                    entity_component_5 = (int64)entity_component_4;
                    value_87 = saved_handling_values[value_85];
                    if (value_87 != 0 || vector_30.m128_f32[0] != amount_15) {
                        if ((uint64 *)value_87 == entity_component_4) {
                            amount_18 = handling_original_values[value_85];
                        } else {
                            value_88 = vector_30.m128_i32[0];
                            if (value_87) {
                                has_entity_component_2 = has_entity_component(vector_27.m128_i64[0], value_87);
                                amount_14 = vector_30.m128_f32[0];
                                value_88 = vector_30.m128_i32[0];
                                if (has_entity_component_2) {
                                    value_89 = saved_handling_values[value_85];
                                    vector_29.m128_f32[0] = handling_original_values[value_85];
                                    apply_handling_multiplier(value_89, value_85, vector_30.m128_f32[0]);
                                    value_88 = vector_29.m128_i32[0];
                                    amount_14 = vector_30.m128_f32[0];
                                }
                            }
                            value_90 = 0;
                            vector_29.m128_i32[0] = value_88;
                            while (value_90 != 4) {
                                handling_field_pointer =
                                    (float *)get_handling_field_pointer(entity_component_5, value_85, value_90, current_ufo_pilot_entity_2);
                                if (handling_field_pointer) {
                                    amount_16 = *handling_field_pointer;
                                    if (value_85 == 6)
                                        amount_17 = amount_16 - vector_29.m128_f32[0];
                                    else
                                        amount_17 = amount_16 / vector_29.m128_f32[0];
                                } else {
                                    amount_17 = 0.0;
                                }
                                amount_14 = vector_30.m128_f32[0];
                                current_handling_base_multipliers[value_90++] = amount_17;
                            }
                            amount_18 = amount_14;
                            amount_15 = handling_slider_display_values[value_85];
                            saved_handling_values[value_85] = entity_component_5;
                            handling_original_values[value_85] = amount_14;
                        }
                        if (amount_18 != amount_15) {
                            vector_29.m128_f32[0] = amount_15;
                            apply_handling_multiplier(entity_component_5, value_85, amount_15);
                            amount_15 = vector_29.m128_f32[0];
                            amount_14 = vector_30.m128_f32[0];
                        }
                        if (amount_15 == amount_14)
                            saved_handling_values[value_85] = 0;
                    }
                }
                entity_31 = vector_27.m128_u64[0];
                ++value_85;
                current_handling_base_multipliers += 4;
            }
        }
    } else {
        vehicle_hint_vehicle = 0u;
    }
    if (!is_handling_reset_requested && handling_loaded_model == handling_applied_model) {
        entity_33 = get_entity_from_handle(&wide_7);
        if (!handling_loaded_model)
            goto LABEL_693;
        entity_34 = entity_33;
        if (entity_33 && wide_7 == handling_applied_vehicle || menu_frame_counter % 0x1Eu != 27)
            goto LABEL_527;
        if (handling_applied_vehicle != 0 && get_entity_from_handle(&handling_applied_vehicle))
            set_vehicle_float_setting(&handling_applied_vehicle, 0.0);
        if (!entity_34) {
        LABEL_693:
            handling_applied_vehicle = 0u;
            goto LABEL_527;
        }
        handling_applied_vehicle = wide_7;
    }
    is_handling_reset_requested = 0;
    handling_applied_model = handling_loaded_model;
    if (get_entity_from_handle(&wide_7))
        set_vehicle_float_setting(&wide_7, (float)handling_loaded_model);
LABEL_527:
    loader_file_channel = get_loader_file_channel();
    entity_35 = get_entity_from_handle(&wide_7);
    LOW32(buffer_3[0]) = 0;
    LOW32(text_46) = 0;
    current_vehicle_menu_entry_argument = vehicle_menu_entry_argument;
    if (!vehicle_menu_entry_argument)
        goto LABEL_566;
    entity_36 = entity_35;
    if ((vehicle_menu_entry_argument & 0xFFFFFFFE) == 0x3C) {
        if (!entity_35) {
            text_12 = "Get in a car first";
            vehicle_menu_entry_argument = 0;
            if (!loader_file_channel)
                text_12 = "needs the loader's helper";
            goto LABEL_563;
        }
        text_12 = "needs the loader's helper";
        if (AT(uint8, entity_35, 48) == 2) {
            model_hash = get_model_hash_by_handle(&wide_7);
            vehicle_table_index = find_vehicle_table_index(model_hash);
            loader_file_channel_2 = loader_file_channel;
            vehicle_table_index_2 = vehicle_table_index;
            if (loader_file_channel_2 != 0 && vehicle_table_index >= 0) {
                loader_file_channel_3 = loader_file_channel_2;
                read_handling_values(entity_36, current_ufo_pilot_entity_2);
                value_91 = 0;
                text_13 = &data_26eb50[*((uint16 *)&data_2668f0 + 8 * vehicle_table_index_2 + 7)];
                for (i2 = text_13;; ++i2) {
                    value_92 = (uint8)*i2;
                    value_93 = value_91;
                    if (!*i2 || value_91 > 26)
                        break;
                    if ((uint8)(value_92 - 48) < 0xAu || (uint8)((value_92 | 0x20) - 97) < 0x1Au || value_92 == 45 || value_92 == 32) {
                        if (value_92 == 32)
                            LOW8(value_92) = 95;
                        ++value_91;
                        *((uint8 *)&handling_file_suffix_text + value_93 + 4) = value_92;
                    }
                }
                *((uint8 *)&handling_file_suffix_text + value_91 + 4) = 0;
                if (current_vehicle_menu_entry_argument != 60) {
                    send_loader_file_request_2 =
                        send_loader_file_request(&vehicles_data_2f05b0, loader_file_channel_3, 29, &handling_file_suffix_text, 4128, 0);
                LABEL_794:
                    if (send_loader_file_request_2) {
                        vehicle_menu_entry_argument = current_vehicle_menu_entry_argument | 2;
                        vehicles_long_2f05d0 = wide_7;
                    }
                    goto LABEL_566;
                }
                append_string_4 = append_string(&handling_export_text, "# Leonida handling file: ");
                append_string_5 = append_string(append_string_4, text_13);
                append_string_6 = append_string(
                    append_string_5,
                    "\n"
                    "# Change the numbers behind the = signs, save this file and put it back in its place. Then, in this car:\n"
                    "# Vehicle Menu > Handling > Load handling from file. Reset handling gives the car's own values back.\n"
                    "\n");
                for (i3 = 0;; ++i3) {
                    if (i3 == 8) {
                        vector_28.m128_f32[0] = (float)buffer_5[1];
                        vector_27 = AS(Vec128, 0u);
                        value_121 = 8;
                        pointer_7 = (uint32 *)&vehicles_data_27b480;
                        vector_30.m128_i32[0] = 1148846080;
                        vector_29 = (Vec128)0x42C80000C2C60000uLL;
                    } else {
                        if (i3 == 9) {
                            send_loader_file_request_2 =
                                send_loader_file_request(&vehicles_data_2f05b0, loader_file_channel_3, 30, &handling_file_suffix_text, 4128,
                                                         (uint32)append_string_6 - (uint32)&handling_file_suffix_text - 32);
                            goto LABEL_794;
                        }
                        value_120 = buffer_5[0];
                        if (!_bittest(&value_120, i3)) {
                            append_string_7 = append_string(append_string_6, "# ");
                            handling_slider_name = (char *)get_handling_slider_name(i3);
                            append_string_8 = append_string(append_string_7, handling_slider_name);
                            append_string_6 = append_string(append_string_8, ": this car has no such value\n");
                            continue;
                        }
                        vector_10 = (Vec128)vehicles_data_27b280[16 * i3];
                        pointer_7 = &vehicles_data_27b280[16 * i3];
                        vector_11 = vector_10;
                        vector_11.m128_f32[0] = vector_10.m128_f32[0] * *(float *)&current_ufo_pilot_entity_2[4 * i3];
                        amount_20 = vector_10.m128_f32[0] * *(float *)&current_ufo_pilot_entity_2[4 * i3 + 32];
                        vector_27 = vector_11;
                        vector_28.m128_f32[0] = amount_20;
                        if (i3 == 6) {
                            vector_12.m128_i32[0] = vector_11.m128_i32[0];
                            vector_12.m128_i32[1] = vector_11.m128_i32[0];
                            vector_12.m128_i32[2] = vector_11.m128_i32[0];
                            vector_12.m128_i32[3] = vector_11.m128_i32[0];
                            vector_29 = v_addps(vector_12, (Vec128)vehicles_block_240d30);
                            value_121 = 6;
                            vector_30.m128_i32[0] = 1120403456;
                        } else {
                            vector_13.m128_i32[0] = 1008981770;
                            vector_13.m128_i32[1] = 1008981770;
                            vector_13.m128_i32[2] = 1008981770;
                            vector_13.m128_i32[3] = 1008981770;
                            vector_14.m128_i32[0] = vector_11.m128_i32[0];
                            vector_14.m128_i32[1] = vector_11.m128_i32[0];
                            vector_14.m128_i32[2] = vector_11.m128_i32[0];
                            vector_14.m128_i32[3] = vector_11.m128_i32[0];
                            value_121 = i3;
                            vector_30.m128_i32[0] = vector_11.m128_i32[0];
                            vector_29 = v_mulps(v_mulps(vector_14, v_cvtdq2ps((Vec128) * ((uint64 *)&data_27b4c0 + 2 * i3))), vector_13);
                        }
                    }
                    handling_slider_name_2 = (char *)get_handling_slider_name(value_121);
                    append_string_9 = append_string(append_string_6, handling_slider_name_2);
                    append_string_10 = append_string(append_string_9, " = ");
                    format_float =
                        (uint8 *)format_float_by_size(append_string_10, AS(vec_f4, vector_28.m128_f32[0]), vector_30.m128_f32[0]);
                    value_122 = format_float - append_string_6;
                    do {
                        *format_float++ = 32;
                        ++value_122;
                    } while (value_122 < 26);
                    append_string_11 = append_string(format_float, "# ");
                    append_string_12 = append_string(append_string_11, (uint8 *)pointer_7 + 4);
                    append_string_13 = append_string(append_string_12, "; this car's own: ");
                    format_float_2 =
                        (uint8 *)format_float_by_size(append_string_13, AS(vec_f4, vector_27.m128_f32[0]), vector_30.m128_f32[0]);
                    append_string_14 = append_string(format_float_2, ", allowed: ");
                    format_float_3 =
                        (uint8 *)format_float_by_size(append_string_14, AS(vec_f4, vector_29.m128_f32[0]), vector_30.m128_f32[0]);
                    append_string_15 = append_string(format_float_3, " to ");
                    format_float_4 = (uint16 *)format_float_by_size(append_string_15, AS(vec_f4, v_movshdup(vector_29).m128_f32[0]),
                                                                    vector_30.m128_f32[0]);
                    *format_float_4 = 10;
                    append_string_6 = (char *)format_float_4 + 1;
                }
            }
            vehicle_menu_entry_argument = 0;
            if (!loader_file_channel_2)
                goto LABEL_563;
        } else {
            vehicle_menu_entry_argument = 0;
            if (!loader_file_channel) {
            LABEL_563:
                text_15 = (char *)text_12;
            LABEL_564:
                text_16 = translate_text(text_15);
            LABEL_565:
                show_refusal_message(text_16);
                goto LABEL_566;
            }
        }
        text_12 = "This model can't be saved";
        goto LABEL_563;
    }
    if (loader_file_channel) {
        poll_loader_file_reply_2 = poll_loader_file_reply(&vehicles_data_2f05b0, loader_file_channel, buffer_3, &text_46);
        if (!poll_loader_file_reply_2)
            goto LABEL_566;
    } else {
        poll_loader_file_reply_2 = -2;
    }
    value_94 = 0;
    if (poll_loader_file_reply_2 == -1)
        value_94 = current_vehicle_menu_entry_argument - 2;
    vehicle_menu_entry_argument = value_94;
    if (poll_loader_file_reply_2 != -1) {
        value_95 = buffer_3[0];
        value_96 = text_46;
        text_14 = "write";
        if (current_vehicle_menu_entry_argument == 63)
            text_14 = "read";
        write_log_line("handling file %s: %s r %d res %d len %d", vehicles_data_2f06ac, text_14, (uint32)poll_loader_file_reply_2,
                       LOW32(buffer_3[0]), (uint32)text_46);
        if (value_95 != 0 || poll_loader_file_reply_2 < 0) {
            if (poll_loader_file_reply_2 < 0) {
                text_15 = "helper not answering";
            } else {
                switch (value_95) {
                case -27:
                    text_15 = "This file is too long";
                    break;
                case -2:
                    text_15 = "No file for this car yet: save one first";
                    break;
                case -22:
                    text_15 = "loader update needed";
                    break;
                default:
                    text_15 = "file error";
                    break;
                }
            }
            goto LABEL_564;
        }
        if (current_vehicle_menu_entry_argument == 62) {
            text_28 = translate_text("Handling saved: ");
            utf8_string_2 = copy_utf8_string(&handling_file_path_text, &vehicles_data_2f061c, text_28);
            append_string_2 = append_string(utf8_string_2, vehicles_data_2f06ac);
            append_string_3 = append_string(append_string_2, ".txt~n~");
            text_29 = translate_text("Folder: ");
            utf8_string_3 = copy_utf8_string(append_string_3, (int64)(append_string_3 + 40), text_29);
            append_string(utf8_string_3, "/data/leonida/handling");
        } else {
            if (!entity_36 || wide_7 != vehicles_long_2f05d0) {
                text_15 = "Get in a car first";
                goto LABEL_564;
            }
            read_handling_values(entity_36, current_ufo_pilot_entity_2);
            value_137 = 4096;
            amount_37 = *(float *)&value_96;
            if (value_96 < 0x1000)
                value_137 = value_96;
            if (value_96 < 3) {
                current_handling_export_text = (uint8 *)&handling_export_text;
            } else {
                current_handling_export_text = (uint8 *)&vehicles_data_2f06cb;
                if ((uint32)memcmp(&handling_export_text, &vehicles_data_2469e4, 3u))
                    current_handling_export_text = (uint8 *)&handling_export_text;
            }
            value_154 = 0x800800800000000LL;
            value_155 = 0;
            value_156 = 0;
            value_186 = 0;
            loader_file_channel_3 = 0;
            entity_44 = 0;
            LOW32(wide_6) = 0;
            value_187 = (uint64)&handling_file_suffix_text + value_137 + 32;
            LOW32(value_184) = buffer_5[0];
        LABEL_895:
            current_handling_export_text_2 = current_handling_export_text;
            LOW32(value_185) = value_155;
            while ((uint64)current_handling_export_text_2 < value_187) {
                pointer_9 = current_handling_export_text_2 + 1;
                value_157 = 0;
                for (i4 = current_handling_export_text_2 + 1;; ++i4) {
                    pointer_10 = i4 - 1;
                    if ((uint64)(i4 - 1) >= value_187)
                        break;
                    value_158 = *pointer_10;
                    if (value_158 == 10 || value_158 == 13)
                        break;
                    ++value_157;
                }
                value_159 = (uint64)i4 < value_187 && *pointer_10 == 13 && *i4 == 10;
                ++value_156;
                for (i5 = current_handling_export_text_2; i5 < pointer_10; ++i5) {
                    value_160 = *i5;
                    if (value_160 != 32 && value_160 != 9)
                        break;
                    --value_157;
                    ++pointer_9;
                }
                current_handling_export_text_2 = &i4[value_159];
                if (value_157) {
                    value_161 = *i5;
                    if (value_161 > 0x3B || (current_handling_export_text_2 = &i4[value_159], !_bittest64(&value_154, value_161))) {
                        current_handling_export_text_2 = &i4[value_159];
                        for (i6 = 0;; ++i6) {
                            pointer_11 = &i5[i6];
                            if (&i5[i6] >= pointer_10 || *pointer_11 == 61)
                                break;
                            ++pointer_9;
                        }
                        value_162 = 0;
                        vector_29.m128_u64[0] = i6;
                        value_188 = value_156;
                        vector_27.m128_u64[0] = value_159;
                        vector_28.m128_u64[0] = (uint64)&i4[value_159];
                        pointer_12 = &i5[i6];
                    LABEL_919:
                        if (value_162 == 9) {
                            text_34 = "unknown name";
                            if (value_157 == vector_29.m128_u64[0])
                                text_34 = "no = sign";
                        LABEL_979:
                            value_156 = value_188;
                        LABEL_980:
                            value_173 = value_159;
                            if (value_162 == 9)
                                value_162 = -1;
                            value_79 = pointer_11 < pointer_10;
                            value_155 = value_185;
                            if (!value_79)
                                value_162 = -1;
                            value_174 = loader_file_channel_3 + 1;
                            value_175 = value_186;
                            if (!(uint32)loader_file_channel_3) {
                                value_155 = value_162;
                                value_175 = value_156;
                            }
                            value_186 = value_175;
                            entity_42 = entity_44;
                            if (!(uint32)loader_file_channel_3)
                                entity_42 = text_34;
                            entity_44 = (char *)entity_42;
                            write_log_line("handling file: line %d: %s", value_188, text_34, -1, value_159, current_handling_export_text_2);
                            value_156 = value_188;
                            value_154 = 0x800800800000000LL;
                            current_handling_export_text = &i4[value_173];
                            loader_file_channel_3 = value_174;
                            goto LABEL_895;
                        }
                        vector_30.m128_i32[0] = value_162;
                        handling_slider_name_3 = get_handling_slider_name(value_162);
                        value_162 = vector_30.m128_i32[0];
                        current_handling_export_text_2 = (uint8 *)vector_28.m128_u64[0];
                        value_159 = vector_27.m128_u64[0];
                        pointer_11 = &i5[vector_29.m128_u64[0]];
                        for (i7 = i5; i7 < pointer_11 && (uint8)((*i7 | 0x20) - 123) <= 0xE5u; ++i7)
                        LABEL_923:;
                            while (1) {
                                value_163 = *handling_slider_name_3++;
                                if (!value_163)
                                    break;
                                if ((uint8)((value_163 | 0x20) - 123) > 0xE5u) {
                                    if (i7 != pointer_11 && ((*i7 ^ value_163) & 0xDF) == 0)
                                        goto LABEL_923;
                                LABEL_930:
                                    value_162 = vector_30.m128_i32[0] + 1;
                                    goto LABEL_919;
                                }
                            }
                        if (i7 != pointer_11)
                            goto LABEL_930;
                        value_164 = 100;
                        if (value_157 == vector_29.m128_u64[0]) {
                            text_34 = "no = sign";
                            goto LABEL_979;
                        }
                        while (pointer_9 < pointer_10) {
                            value_165 = *pointer_9;
                            if (value_165 != 9 && value_165 != 32) {
                                if (value_165 == 43 || value_165 == 45) {
                                    ++pointer_9;
                                    vector_18 = (Vec128) * ((uint32 *)&data_243ea0 + ((uint8)value_165 == 45));
                                    goto LABEL_940;
                                }
                                break;
                            }
                            ++pointer_9;
                        }
                        vector_18 = (Vec128)0x3F800000u;
                    LABEL_940:
                        value_166 = 0;
                        vector_19 = AS(Vec128, 0u);
                        vector_20 = AS(Vec128, 0u);
                        while (pointer_9 < pointer_10) {
                            value_167 = *pointer_9;
                            if ((uint8)(*pointer_9 - 48) > 9u) {
                                if (value_167 != 46 && value_167 != 44 || vector_19.m128_f32[0] != 0.0)
                                    break;
                                vector_19 = (Vec128)0x3F800000u;
                            } else {
                                ++value_166;
                                if (vector_19.m128_f32[0] < 1000000.0) {
                                    vector_20.m128_f32[0] = (float)(10.0 * vector_20.m128_f32[0]) + (float)(char)(*pointer_9 - 48);
                                    vector_19.m128_f32[0] = vector_19.m128_f32[0] * 10.0;
                                }
                            }
                            ++pointer_9;
                        }
                        for (i8 = pointer_9; i8 < pointer_10; ++i8) {
                            value_168 = *i8;
                            if (value_168 != 32 && value_168 != 9)
                                break;
                        }
                        if (!value_166) {
                        LABEL_976:
                            text_34 = "not a number";
                            goto LABEL_979;
                        }
                        if (i8 != pointer_10) {
                            value_169 = *i8;
                            if (value_169 > 0x3B || (value_170 = 0x800802800000000LL, !_bittest64(&value_170, value_169))) {
                                if (i8 <= pointer_9) {
                                    text_34 = "not a number";
                                    value_156 = value_188;
                                    value_159 = vector_27.m128_u64[0];
                                    pointer_11 = pointer_12;
                                    value_162 = vector_30.m128_i32[0];
                                    goto LABEL_980;
                                }
                                value_164 = 100;
                                value_159 = vector_27.m128_u64[0];
                                current_handling_export_text_2 = (uint8 *)vector_28.m128_u64[0];
                                pointer_11 = pointer_12;
                                value_162 = vector_30.m128_i32[0];
                                if ((uint8)(value_169 - 48) < 0xAu)
                                    goto LABEL_976;
                            }
                        }
                        vector_21 = vector_20;
                        vector_21.m128_f32[0] = vector_20.m128_f32[0] / vector_19.m128_f32[0];
                        vector_18.m128_f32[0] =
                            vector_18.m128_f32[0] * v_blendvps(vector_20, vector_21, v_cmpneqss(vector_19, (Vec128)0)).m128_f32[0];
                        if (value_162 > 7) {
                            value_172 = -99;
                        } else {
                            value_171 = value_184;
                            if (!_bittest(&value_171, value_162)) {
                                text_34 = "this car has no such value";
                                goto LABEL_979;
                            }
                            value_172 = *((uint32 *)&data_27b4c0 + 4 * value_162);
                            value_164 = *((uint32 *)&data_27b4c0 + 4 * value_162 + 1);
                            if (value_162 == 6) {
                                amount_29 = vector_18.m128_f32[0] / *(float *)&vehicles_data_27b280[96];
                                vector_18 = (Vec128)0xC2C80000;
                                vector_18.m128_f32[0] =
                                    (float)(amount_29 * 100.0) + (float)(-100.0 * *(float *)&current_ufo_pilot_entity_2[24]);
                            } else {
                                vector_18.m128_f32[0] =
                                    (float)(vector_18.m128_f32[0] / (float)(*(float *)&current_ufo_pilot_entity_2[4 * value_162] *
                                                                            *(float *)&vehicles_data_27b280[16 * (uint64)value_162])) *
                                    100.0;
                            }
                        }
                        text_34 = 0;
                        if (vector_18.m128_f32[0] > (float)((float)value_164 + 0.5))
                            text_34 = "too high, the highest is used";
                        if ((float)((float)value_172 + -0.5) > vector_18.m128_f32[0])
                            text_34 = "too low, the lowest is used";
                        if ((float)value_172 < vector_18.m128_f32[0]) {
                            value_172 = value_164;
                            if (vector_18.m128_f32[0] < (float)value_164) {
                                vector_22.m128_i32[0] = -1090519040;
                                vector_22.m128_i32[1] = -1090519040;
                                vector_22.m128_i32[2] = -1090519040;
                                vector_22.m128_i32[3] = -1090519040;
                                vector_23.m128_i32[0] = 1056964608;
                                vector_23.m128_i32[1] = 1056964608;
                                vector_23.m128_i32[2] = 1056964608;
                                vector_23.m128_i32[3] = 1056964608;
                                value_172 = (int)(float)(vector_18.m128_f32[0] +
                                                         v_blendvps(vector_23, vector_22, v_cmpltss(vector_18, (Vec128)0)).m128_f32[0]);
                            }
                        }
                        LOW32(vector_26.m256_f32[value_162]) = value_172;
                        LOW32(wide_6) = wide_6 | (1 << value_162);
                        value_156 = value_188;
                        value_154 = 0x800800800000000LL;
                        if (text_34)
                            goto LABEL_980;
                    }
                }
            }
            value_176 = wide_6;
            value_177 = loader_file_channel_3;
            value_178 = 0;
            vehicle_handling_slider_values_2 = (float *)&vehicle_handling_slider_values;
            while (value_178 != 9) {
                if (_bittest((const int *)&value_176, value_178)) {
                    vehicle_handling_slider_values_3 = vehicle_handling_slider_values_2;
                    if (value_178 == 8)
                        vehicle_handling_slider_values_3 = (float *)&handling_loaded_model;
                    *vehicle_handling_slider_values_3 = vector_26.m256_f32[value_178];
                }
                ++value_178;
                ++vehicle_handling_slider_values_2;
            }
            ++game_native_call_count;
            text_35 = "No handling values in this file";
            text_36 = "Handling loaded: ";
            if (amount_37 == 0.0)
                text_35 = "This file is empty";
            if (!value_176)
                text_36 = (char *)text_35;
            text_37 = translate_text(text_36);
            utf8_string_4 = copy_utf8_string(&handling_file_path_text, &handling_file_suffix_text, text_37);
            if (value_176) {
                append_number_4 = append_number(utf8_string_4, __popcnt(value_176));
                text_38 = translate_text(" of ");
                utf8_string_5 = copy_utf8_string(append_number_4, &handling_file_suffix_text, text_38);
                append_number_5 = append_number(utf8_string_5, 9);
                text_39 = translate_text(" values");
                utf8_string_4 = copy_utf8_string(append_number_5, &handling_file_suffix_text, text_39);
            }
            if (value_177) {
                utf8_string_6 = copy_utf8_string(utf8_string_4, &handling_file_suffix_text, ". ");
                text_40 = translate_text("Line ");
                utf8_string_7 = copy_utf8_string(utf8_string_6, &handling_file_suffix_text, text_40);
                append_number_6 = append_number(utf8_string_7, value_186);
                value_179 = value_185;
                if ((int)value_185 >= 0) {
                    utf8_string_8 = copy_utf8_string(append_number_6, &handling_file_suffix_text, " (");
                    if (value_179 > 7)
                        text_41 = "Top speed (%)";
                    else
                        text_41 = (&pointer_224970)[4 * value_179];
                    text_42 = translate_text(text_41);
                    utf8_string_9 = copy_utf8_string(utf8_string_8, &handling_file_suffix_text, text_42);
                    append_number_6 = copy_utf8_string(utf8_string_9, &handling_file_suffix_text, ")");
                }
                utf8_string_10 = copy_utf8_string(append_number_6, &handling_file_suffix_text, ": ");
                text_43 = translate_text(entity_44);
                utf8_string_11 = copy_utf8_string(utf8_string_10, &handling_file_suffix_text, text_43);
                if (value_177 != 1) {
                    utf8_string_12 = copy_utf8_string(utf8_string_11, &handling_file_suffix_text, ", + ");
                    append_number_7 = append_number(utf8_string_12, value_177 - 1);
                    text_44 = " more lines";
                    if (value_177 == 2)
                        text_44 = " more line";
                    text_45 = translate_text(text_44);
                    copy_utf8_string(append_number_7, &handling_file_suffix_text, text_45);
                }
            }
            text_16 = &handling_file_path_text;
            if (!value_176)
                goto LABEL_565;
        }
        set_game_text_translated(&handling_file_path_text);
        play_ui_sound(3);
    }
LABEL_566:
    if (menu_frame_counter % 0xFu == 7 && (uint32)get_player_position(&model_hash_2, buffer_2)) {
        get_ped_vehicle(&model_hash_2, &vector_25);
        remove_vehicle_recipe_token((int128 *)&vector_25);
        remove_vehicle_recipe_token(&current_vehicle_handle);
    }
    current_vehicle_menu_option_value = vehicle_menu_option_value;
    if (vehicle_menu_option_value) {
        if (vehicle_menu_option_value == 4)
            goto LABEL_589;
        vehicle_menu_option_value = 0;
        if (!get_player_ped(current_ufo_pilot_entity_2) || !get_ped_vehicle((int128 *)current_ufo_pilot_entity_2, &vector_26) ||
            !get_entity_from_handle(&vector_26)) {
            text_17 = "Get in a vehicle first";
            goto LABEL_588;
        }
        entity_37 = get_entity_from_handle(&vector_26);
        if (!(uint32)get_vehicle_part_value(entity_37, -1573278670)) {
            text_17 = "No plate";
            goto LABEL_588;
        }
        if (current_vehicle_menu_option_value != 3) {
            if (current_vehicle_menu_option_value == 2) {
                forget_tracked_vehicle(&vector_26);
                call_native_int(NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT, (int128 *)&vector_26, 2, 0, 0, 0);
                play_ui_sound(3);
                goto LABEL_589;
            }
            if (!is_vehicle_task_running && !is_ped_control_taken) {
                if ((*(uint64 *)GAME_C7757FC)) {
                    text_30 = translate_text("Plate text (8 letters / digits)");
                    if (show_two_line_text(text_30, custom_plate_text)) {
                        is_vehicle_task_running = 1;
                        goto LABEL_589;
                    }
                }
            }
            text_17 = "The game's keyboard is busy";
        LABEL_588:
            text_18 = translate_text(text_17);
            show_refusal_message(text_18);
            goto LABEL_589;
        }
    LABEL_695:
        is_plate_skip_current_car = 1;
        goto LABEL_589;
    }
    if (is_vehicle_task_running == 1) {
        if ((*(uint64 *)GAME_C7757FC)) {
            is_vehicle_task_running = 0;
            if ((*(uint64 *)GAME_C7757FC) == 1) {
                value_97 = GAME_C775810;
                do
                    value_98 = *(uint8 *)value_97++;
                while (value_98 == 32);
                for (i9 = 0; value_98 && i9 <= 7; ++i9) {
                    custom_plate_text[i9] = value_98;
                    value_98 = AT(uint8, value_97, i9);
                }
                custom_plate_text[i9] = 0;
                goto LABEL_695;
            }
        }
    }
LABEL_589:
    if (menu_frame_counter % 0xAu != 3)
        goto LABEL_613;
    *(uint128 *)vector_26.m256_f32 = 0u;
    if (get_player_ped(current_ufo_pilot_entity_2) && get_ped_vehicle((int128 *)current_ufo_pilot_entity_2, &vector_26))
        entity_38 = get_entity_from_handle(&vector_26);
    else
        entity_38 = 0;
    if ((uint32)is_entity_vehicle(entity_38) && (value_99 = game_A9CB50(AT(uint32, entity_38, 156))) != 0) {
        value_100 = value_99;
        vehicle_part_value = get_vehicle_part_value(entity_38, -1573278670);
        LOW32(wide_7) = vehicle_part_value;
        vehicle_part_value_2 = get_vehicle_part_value(entity_38, -434568136);
        value_101 = 1;
    } else {
        LOW32(wide_7) = 0;
        vehicle_part_value = 0;
        value_100 = 0;
        value_101 = 0;
        vehicle_part_value_2 = 0;
    }
    amount_19 = vector_26.m256_f32[0];
    *(uint64 *)&buffer_3[0] = JOIN64(vehicle_part_value_2, vehicle_part_value);
    DWORD1(wide_7) = vehicle_part_value_2;
    value_102 = (uint8)value_101 & (vehicle_part_value == 0);
    if (value_101 && *(uint128 *)vector_26.m256_f32 == vehicles_long_2f16c8) {
        if (menu_frame_counter - vehicle_action_started_at < 30)
            goto LABEL_613;
        if (handling_file_row_value == vehicles_int_2f16f4) {
            if (handling_file_row_value != value_102 && (uint32)(menu_frame_counter - handling_apply_started_at) >= 0x3C) {
                if (((uint8)value_101 & (vehicle_part_value == 0)) == 0 && vehicle_part_value_2 == 551014314) {
                    value_103 = 0;
                    if (*(uint128 *)vector_26.m256_f32 == vehicles_long_2f16d8)
                        value_103 = HIGH32(vehicles_int_2f16e8);
                    DWORD1(buffer_3[0]) = value_103;
                }
                vehicles_int_2f16f4 = (uint8)value_101 & (vehicle_part_value == 0);
                handling_file_row_value = (uint8)value_101 & (vehicle_part_value == 0);
                ++game_native_call_count;
            }
        } else {
            if (handling_file_row_value) {
                value_118 = 551014314;
                vehicles_long_2f16d8 = *(uint128 *)vector_26.m256_f32;
                LOW32(vehicles_int_2f16e8) = vehicle_part_value;
                HIGH32(vehicles_int_2f16e8) = vehicle_part_value_2;
                *(uint64 *)&buffer_3[0] = 0x20D7CFAA00000000LL;
                value_119 = 0;
            } else if (*(uint128 *)vector_26.m256_f32 == vehicles_long_2f16d8) {
                value_119 = vehicles_int_2f16e8;
                value_118 = HIGH32(vehicles_int_2f16e8);
                *(uint64 *)&buffer_3[0] = vehicles_int_2f16e8;
            } else {
                current_vehicle_upgrade_buffer = vehicle_upgrade_buffer;
                vector_30.m128_u64[0] = value_100;
                value_141 = 0;
                memset((Vec256 *)vehicle_upgrade_buffer, 0, 0x3E0u);
                list_vehicle_mod_options(entity_38, vector_30.m128_i64[0], 0, 0, current_vehicle_upgrade_buffer);
                while (value_141 != 123) {
                    value_142 = data_271590[2 * value_141];
                    for (i10 = 0; i10 != 8; i10 += 4) {
                        if (value_142 == *(uint32 *)((char *)&data_2447f0 + i10))
                            *(uint32 *)((char *)buffer_3 + i10) = *(uint32 *)(current_vehicle_upgrade_buffer + 4 * value_141);
                    }
                    ++value_141;
                }
                value_119 = buffer_3[0];
                if (!LOW32(buffer_3[0])) {
                    handling_file_row_value = 1;
                    ++game_native_call_count;
                    text_33 = translate_text("Vehicle part unavailable");
                    show_refusal_message(text_33);
                    goto LABEL_613;
                }
                amount_19 = vector_26.m256_f32[0];
                value_118 = DWORD1(buffer_3[0]);
            }
            vehicles_int_2f16f4 = handling_file_row_value;
            write_log_line("no plate %d: %x design %x -> %x frame %x -> %x", handling_file_row_value, LOW32(amount_19), vehicle_part_value,
                           value_119, vehicle_part_value_2, value_118);
            play_ui_sound(3);
        }
        for (i11 = 0; i11 != 2; ++i11) {
            value_143 = *((uint32 *)&wide_7 + i11);
            value_144 = *((uint32 *)buffer_3 + i11);
            if ((uint32)value_143 != (uint32)value_144) {
                if (*((uint32 *)&wide_7 + i11))
                    call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)&vector_26, 3, value_143, 0, 0);
                if (value_144)
                    call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)&vector_26, 3, value_144, 0, 0);
                vehicle_action_started_at = menu_frame_counter;
                handling_apply_started_at = menu_frame_counter;
            }
        }
    } else {
        vehicles_long_2f16c8 = *(uint128 *)vector_26.m256_f32;
        handling_apply_started_at = menu_frame_counter - 60;
        if (handling_file_row_value != value_102) {
            handling_file_row_value = (uint8)value_101 & (vehicle_part_value == 0);
            ++game_native_call_count;
        }
        vehicles_int_2f16f4 = (uint8)value_101 & (vehicle_part_value == 0);
    }
LABEL_613:
    if (!is_plate_skip_current_car)
        goto LABEL_623;
    if (!get_player_ped(current_ufo_pilot_entity_2) || !get_ped_vehicle((int128 *)current_ufo_pilot_entity_2, &vector_26) ||
        (entity_39 = get_entity_from_handle(&vector_26)) == 0 || AT(uint8, entity_39, 48) != 2) {
        is_plate_skip_current_car = 0;
        text_19 = "Not in a vehicle";
        goto LABEL_622;
    }
    if (is_plate_skip_current_car == 2) {
        if (menu_frame_counter - vehicles_int_2effdc < 0 || menu_frame_counter - vehicle_action_started_at < 30)
            goto LABEL_623;
        is_plate_skip_current_car = 0;
        if ((uint32)set_number_plate_text(entity_39, custom_plate_text)) {
            play_ui_sound(3);
            goto LABEL_623;
        }
        text_19 = "This plate cannot take text";
    LABEL_622:
        text_20 = translate_text(text_19);
        show_refusal_message(text_20);
        goto LABEL_623;
    }
    if (is_plate_skip_current_car == 1) {
        call_native_int(NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT, (int128 *)&vector_26, 2, 0, 0, 0);
        is_plate_skip_current_car = 2;
        vehicles_int_2effdc = menu_frame_counter + 6;
    }
LABEL_623:
    result = (uint32)vehicle_menu_option_value;
    if (vehicle_menu_option_value == 4) {
        if (vehicles_byte_2effe8) {
        LABEL_627:
            value_104 = 4;
            while (1) {
                value_79 = value_104-- == 0;
                if (value_79)
                    goto LABEL_640;
                value_105 = -1573278670;
                if ((uint32)open_menu_page_id <= 0x7A)
                    value_105 = data_271590[2 * open_menu_page_id];
                result = find_recipe_token_entry(value_105, (uint32 *)&vehicles_int_2effe4);
                if (!result) {
                    vehicle_menu_option_value = 0;
                    vehicles_byte_2effe8 = 0;
                    goto LABEL_640;
                }
                value_106 = result;
                *(uint64 *)current_ufo_pilot_entity_2 = 0xFFFFFFFF00000000LL;
                part_definition = find_part_definition(result);
                if (!part_definition)
                    break;
                text_21 = (const char *)game_3D1DC90(current_ufo_pilot_entity_2, part_definition);
                value_107 = AT(uint32, value_106, 28);
                if (!text_21)
                    goto LABEL_637;
                text_22 = "-";
                if (*text_21)
                    text_22 = text_21;
            LABEL_638:
                result = write_log_line("pd %x %s", value_107, text_22);
            }
            value_107 = AT(uint32, value_106, 28);
        LABEL_637:
            text_22 = "-";
            goto LABEL_638;
        }
        memset(current_ufo_pilot_entity_2, 0, 32);
        *(uint64 *)vector_26.m256_f32 = 2567745468LL;
        call_native_guarded(NATIVE_TEXT_BLOCK_REQUEST, &vector_26, 1u, current_ufo_pilot_entity_2);
        result = call_native_guarded(NATIVE_TEXT_BLOCK_IS_LOADED, &vector_26, 1u, current_ufo_pilot_entity_2);
        if (*(uint64 *)current_ufo_pilot_entity_2) {
            vehicles_int_2effe4 = 0;
            vehicles_byte_2effe8 = 1;
            goto LABEL_627;
        }
    } else {
    LABEL_640:
        if (int_2effec) {
            int_2effec = 0;
            game_global_pointer_3 = read_game_global_pointer(GAME_DC27180);
            game_global_pointer_4 = game_global_pointer_3;
            value_108 = 0;
            if (game_global_pointer_3)
                value_109 = AT(uint64, game_global_pointer_3, 32);
            else
                value_109 = 0;
            if ((uint32)is_valid_pointer(value_109) && *(uint64 *)game_global_pointer_4 && (uint32)get_player_position(&wide_7, &text_46)) {
                value_110 = AT(uint32, game_global_pointer_4, 12);
                value_111 = 0;
                vector_28.m128_u64[0] = 0;
                vector_30.m128_u64[0] = value_109;
                vector_27.m128_i32[0] = HIGH32(text_46);
                vector_29.m128_i32[0] = text_46;
                while ((uint32)value_110 <= 0xFFFF && value_111 < value_110) {
                    if ((~*(uint32 *)(value_109 + 4 * value_111) & 0x1FFFF) == 0) {
                        entity_40 = *(uint64 *)game_global_pointer_4 + value_111 * AT(uint32, game_global_pointer_4, 8);
                        if (AT(uint8, entity_40, 48) == 2) {
                            get_entity_coords_2d(*(uint64 *)game_global_pointer_4 + value_111 * AT(uint32, game_global_pointer_4, 8),
                                                 &amount_33);
                            vehicle_part_value_3 = 0;
                            if ((float)((float)((float)(amount_33 - vector_29.m128_f32[0]) * (float)(amount_33 - vector_29.m128_f32[0])) +
                                        (float)((float)(amount_34 - vector_27.m128_f32[0]) * (float)(amount_34 - vector_27.m128_f32[0]))) <=
                                22500.0)
                                vehicle_part_value_3 = get_vehicle_part_value(entity_40, -1940454878);
                            buffer_3[0] = 0u;
                            memset(current_ufo_pilot_entity_2, 0, 32);
                            if (vehicle_part_value_3) {
                                get_entity_script_handle(entity_40, buffer_3);
                                if (buffer_3[0] != 0) {
                                    *(uint128 *)vector_26.m256_f32 = buffer_3[0];
                                    *(uint64 *)&vector_26.m256_f32[4] = vehicle_part_value_3;
                                    call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &vector_26, 3u, current_ufo_pilot_entity_2);
                                    vector_28.m128_u64[0] = (uint32)(vector_28.m128_i32[0] + 1);
                                }
                            }
                            value_109 = vector_30.m128_u64[0];
                        }
                    }
                    ++value_111;
                }
                value_108 = vector_28.m128_i32[0];
            }
            write_log_line("trackers removed: %d", value_108);
            text_23 = translate_text("Trackers removed: ");
            utf8_string = copy_utf8_string(current_ufo_pilot_entity_2, buffer_4, text_23);
            append_number_2 = append_number(utf8_string, value_108);
            append_number_3 = (uint64)append_number_2;
            if (value_108) {
                copy_utf8_string(append_number_2, buffer_5, data_265828);
                set_game_text_translated(current_ufo_pilot_entity_2);
                result = play_ui_sound(3);
            } else {
                text_24 = translate_text(" (none within 150 m)");
                copy_utf8_string(append_number_3, buffer_5, text_24);
                set_game_text_translated(current_ufo_pilot_entity_2);
                text_25 = translate_text("No trackers within 150 m");
                result = show_refusal_message(text_25);
            }
        }
        current_vehicle_menu_offset_choice = vehicle_menu_offset_choice;
        if (vehicle_menu_offset_choice) {
            result = get_player_position(&model_hash_2, buffer_2);
            if ((uint32)result) {
                vehicle_menu_offset_choice = 0;
                if ((current_vehicle_menu_offset_choice & 0xFFFFFFFE) == 8)
                    call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &vector_25);
                else
                    get_ped_vehicle(&model_hash_2, &vector_25);
                if (get_entity_from_handle(&vector_25)) {
                    is_locked_target_entity_2 = is_locked_target_entity(&vector_25);
                    result = apply_vehicle_action((int64 *)&vector_25, current_vehicle_menu_offset_choice, is_locked_target_entity_2);
                } else {
                    text_26 = translate_text("No vehicle");
                    result = show_refusal_message(text_26);
                }
            }
        }
        value_112 = int_2efff4;
        current_vehicle_driving_saved_value = vehicle_driving_saved_value;
        if (vehicles_int_2efffc)
            LOW32(value_113) = 1;
        else
            value_113 = is_vehicle_input_locked != 0;
        value_114 = vehicles_int_2f0000 != 0;
        value_115 = value_113 + 2 * value_114;
        if (value_115 != vehicles_int_2efff8 || value_115 && (result = menu_frame_counter / 0xFu, !(menu_frame_counter % 0xFu))) {
            vector_30.m128_i32[0] = vehicle_driving_saved_value;
            value_116 = int_2efff4;
            value_117 = 2 * value_114;
            *(uint128 *)vector_25.m256_f32 = 0u;
            if ((uint32)get_player_position(&model_hash_2, buffer_2))
                get_ped_vehicle(&model_hash_2, &vector_25);
            apply_vehicle_protection(0, (int64 *)&vector_25, value_113);
            LOW8(result) = apply_vehicle_protection(1u, (int64 *)&vector_25, (uint32)value_117 >> 1);
            vehicles_int_2efff8 = value_115;
            *(uint128 *)vector_25.m256_f32 = 0u;
            value_112 = value_116;
            current_vehicle_driving_saved_value = vector_30.m128_i32[0];
        }
        if (value_112 || current_vehicle_driving_saved_value != vehicle_driving_entity_value) {
            int_2efff4 = 0;
            vehicle_driving_entity_value = current_vehicle_driving_saved_value;
            result = get_player_position(&model_hash_2, buffer_2);
            if ((uint32)result) {
                get_ped_vehicle(&model_hash_2, &vector_25);
                if (get_entity_from_handle(&vector_25)) {
                    if (value_112) {
                        call_native_guarded(NATIVE_RESET_ALL_VEHICLE_DIRT, &vector_25, 2u, &vector_24);
                        vehicle_driving_entity_value = 0;
                        vehicle_driving_saved_value = 0;
                        ++game_native_call_count;
                    } else if (current_vehicle_driving_saved_value >= 0) {
                        *(uint128 *)current_ufo_pilot_entity_2 = *(uint128 *)vector_25.m256_f32;
                        *(uint64 *)&current_ufo_pilot_entity_2[16] = AS_UINT32((float)current_vehicle_driving_saved_value * 0.0099999998);
                        call_native_guarded(NATIVE_SET_VEHICLE_DIRT_LEVEL, current_ufo_pilot_entity_2, 3u, &vector_24);
                    }
                    return play_ui_sound(3);
                } else {
                    text_27 = translate_text("Not in a vehicle");
                    return show_refusal_message(text_27);
                }
            }
        }
    }
    return result;
}

extern Vec256 ymmword_2FF8B0;
extern Vec256 ymmword_2F3550;
extern Vec256 ymmword_2DF6C0;
extern Vec256 ymmword_2DF6A0;
extern Vec256 ymmword_2DF680;
extern Vec256 ymmword_2DF660;
extern Vec256 ymmword_2DF640;
extern Vec256 ymmword_2DF620;
extern Vec256 ymmword_2DF600;

// Runs paint, odometer, hover, plane and personal vehicle options.
int64 update_vehicle_paint_and_flight() {
    int64 value_1, value_3, value_5, entity_2, entity_3, value_7, game_global_pointer, game_global_pointer_2, game_global_pointer_3,
        value_9, value_10, value_12, value_13, value_16;
    int64 value_17, current_custom_vehicle_records, value_21, value_24, value_25, pool_vehicle, value_27, value_28, paint_definition,
        value_30, value_31, pool_vehicle_2, value_37, value_38;
    int64 value_40, value_42, k, value_47, value_51, value_52, value_54, result, entity_4, entity_5, entity_extension, entity_6, entity_7,
        entity_extension_2;
    int64 entity_extension_3, entity_key, loader_file_channel, current_vehicle_file_data_2, current_vehicle_paint_data_pointer,
        entity_key_2, entity_key_3, value_65, value_66, value_67, value_69, value_80, vehicle_audio_component, entity_8;
    int64 names_to_icons, entity_9, value_84, value_85, value_91, value_92, value_95, text_7, value_96, value_97, value_99, mm, value_101,
        data_file_entry;
    int64 current_vehicle_file_data_3, value_104, n, entity_10, value_107, value_112, current_vehicle_file_data_4, kk, nn, value_114, ii,
        value_119, value_121, jj;
    int64 value_125, text_10, value_126, value_129, value_132, entity_11, vehicle_model_instance, value_133, entity_12,
        vehicle_model_instance_2, entity_13, value_134, current_vehicle_record_pointer, i1;
    int64 entity_15, i3, entity_16, game_global_pointer_4, entity_17, value_144, value_146, value_147, entity_18, value_148, value_151,
        entity_19, value_152, value_153;
    int64 value_155, current_custom_vehicle_list, value_156, game_global_pointer_5, value_160, current_custom_vehicle_cycle_retries_2,
        value_162, entity_20, current_custom_vehicle_list_2, value_163, entity_21, current_custom_vehicle_cycle_retries_3, value_165,
        value_166;
    int64 value_168, value_169, value_170, current_vehicle_record_pointer_2, vehicle_model_info, value_177,
        current_vehicle_record_pointer_3, i6, entity_22, entity_23, fit_vehicle_part_3, entity_24, value_183, entity_25;
    int64 entity_26, entity_27, i7, value_189, value_191, loader_file_channel_2, loader_file_channel_3, old_loader_block,
        current_spawn_queue_state, value_199, entity_28, model_hash, current_garage_spawn_kind_2, current_garage_file_buffer;
    int64 current_garage_file_io_request, i9, i8, current_garage_file_buffer_3, text_26, entity_30, current_vehicle_record_pointer_4,
        current_garage_file_buffer_4, value_202, model_hash_2, value_203, current_vehicle_shared_state, i17, value_206;
    int64 entity_31, i19, model_record, value_209, value_210, game_global_pointer_6, vehicle_pool_entry, i20, value_217, value_218,
        value_219, value_223, value_224, spawned_entity_slot_2;
    int64 entity_32, entity_33, value_229, value_230, current_garage_file_io_request_3, i10, current_garage_file_io_request_4, value_233,
        value_235, value_237, entity_34, value_250, entity_35, value_254;
    int64 current_custom_vehicle_records_2, value_261, value_262, text_38, value_268;
    int value_2, value_8, value_19, value_20, value_29, token_paint_data, value_36, value_45, value_46, value_48, value_50, value_55,
        value_56, value_57;
    int value_59, poll_loader_file_reply_2, value_61, current_vehicle_file_operation, value_62, value_64, is_valid, value_68, value_70,
        value_71, value_72, value_73, vehicle_light_bit, vehicle_light_bit_2;
    int value_76, value_77, value_78, value_79, value_81, current_vehicle_hotkey_feature_mode, value_83, value_86, value_87, value_90,
        ground_height, value_100, is_valid_2, value_102;
    int is_tracked_personal_vehicle_2, value_103, value_108, value_109, is_tracked_personal_vehicle_4, value_113,
        current_pressed_pad_buttons_3, value_118, value_120, ground_height_2, value_123, value_124, value_127, value_128;
    int value_130, value_131, value_135, value_136, value_137, value_139, entity_14, current_vehicle_parts_keep_setting, value_143,
        player_position, value_149, current_custom_vehicle_cycle_retries, i4, value_161;
    int value_164, value_171, joaat_hash, value_172, value_176, vehicle_recipe_value_5, value_178, vehicle_recipe_value_6, value_180,
        value_181, current_menu_frame_counter, value_184, squared_rainbow_color, value_187;
    int value_190, vehicle_part_color, value_194, square_color_channels_2, square_color_channels_3, vehicle_part_color_2, value_196,
        value_197, current_is_garage_spawn_pending, current_garage_spawn_kind, current_vehicle_update_sequence, current_garage_spawn_kind_3,
        current_vehicle_update_sequence_2, selected_garage_slot;
    int file_2, current_player_handling_apply_state, vehicle_recipe_value_8, i13, joaat_hash_2, current_is_player_handling_changed,
        vehicle_table_index, value_205, selected_garage_slot_2, value_207, value_208, value_212, value_215, value_220;
    int value_221, value_222, is_entity_vehicle_2, set_number_plate_text_2, value_231, value_232, value_234, value_236, value_238,
        value_239, value_240, value_241, value_243, value_244;
    int ground_height_3, value_248, value_251, value_252, current_vehicle_paint_menu_choice_2, value_253, current_convoy_vehicle_choice,
        value_258, value_260, value_263, value_266, value_267;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_27, amount_28, amount_29;
    float amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39, amount_40,
        amount_41, amount_42, amount_43;
    float amount_44, amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53, amount_54,
        amount_55, amount_56, amount_57;
    float amount_58, amount_59, amount_60, amount_61, amount_62, amount_63, amount_64, amount_65, amount_66, amount_67, amount_68,
        amount_69, amount_70, amount_71;
    float amount_72, amount_73, amount_74, amount_75, amount_76, amount_77, amount_78, amount_79, amount_80, amount_81, amount_82,
        amount_83, amount_84, amount_85;
    float amount_86, amount_87, amount_88, amount_89, amount_90, amount_91, amount_92, amount_93;
    uint64 value_4, value_23, i, value_33, value_34, value_39, value_41, value_53, j, current_pressed_pad_buttons, value_89, value_98, m,
        ped;
    uint64 value_138, i2, value_145, value_150, value_157, value_158, i5, value_167, entity_29, i12, i15, i16, value_225, i11;
    uint64 value_242, value_256, value_264;
    uint32 value_6, value_26, value_32, value_63, fnv1a_checksum, value_106, vehicle_seat_occupant, mix_hash_bits_2, value_111, value_159,
        vehicle_recipe_value, vehicle_recipe_value_2, vehicle_recipe_value_3, vehicle_recipe_value_4;
    uint32 vehicle_kind_2, value_173, value_175, value_179, value_182, vehicle_recipe_value_7, value_185, value_188, value_192, value_193,
        value_195, current_menu_frame_counter_2, value_198, value_200;
    uint32 i14, current_vehicle_paint_menu_choice, value_211, value_213, value_214, value_216, value_227, value_228, value_245, value_246,
        value_247, value_249, value_259, value_265;
    uint32 current_vehicle_flight_timer;
    uint16 value_11;
    int16 value_14;
    char value_15, is_vehicle_tyre_burst, value_88, current_vehicle_hotkey_feature_mode_2, value_93, is_entity_in_water,
        is_tracked_personal_vehicle_3, value_110, current_pressed_pad_buttons_2, current_garage_io_operation, value_204, value_226,
        value_255;
    uint8 value_18, value_43, value_44, is_vehicle_on_all_wheels, value_115, value_116, value_117;
    bool value_22, value_35, value_49, value_58, value_60, value_74, motion_parameter, value_94, value_140, value_141, value_154,
        picture_shared_block, value_201, value_257;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_6, vector_7, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27,
        vector_28, vector_29, vector_30;
    Vec128 vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41,
        vector_42, vector_43, vector_44;
    Vec128 vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55,
        vector_56, vector_57, vector_60;
    Vec128 vector_61, vector_63, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70;
    double frame_time_seconds, frame_time_seconds_2, frame_time_seconds_3, frame_time_seconds_4, clamp_symmetric_2, amount_26,
        clamp_symmetric_3, clamp_symmetric_4, clamp_symmetric_5;
    int value_75, vehicle_kind, is_missing_custom_part_2, is_same_handle_2;
    int64 value_82, value_142, value_174;
    Vec128 vector_5, vector_8;
    int128 wide_1, wide_2, wide_3, atan2_approx_2, atan2_approx_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10,
        frame_time_seconds_5, wide_11;
    int128 wide_12, wide_13, wide_14, wide_15, wide_16, wide_17, model_hash_4, wide_18, wide_19, wide_20, wide_21;
    int value_105;
    int32 value_122, value_186;
    Vec256 vector_58, vector_59, vector_62, model_hash_3, vector_64, tracked_entity_slot, vector_71, vector_72, vector_73, vector_74,
        vector_75, vector_76, vector_77, vector_78;
    int64 *pointer_1;
    uint8 *pointer_2;
    Vec256 *pointer_3;
    float *pointer_4;
    char *text;
    uint32 *current_vehicle_file_data;
    float *pointer_5;
    uint64 *plate_material_data;
    char *text_2;
    char *text_3;
    uint8 *names_to_icons_2;
    char *text_4;
    const char *text_5;
    uint8 *pointer_6;
    const char *text_6;
    char *text_8;
    char *text_9;
    float *is_valid_3;
    float *entity_component;
    Vec256 *current_vehicle_parts_entity;
    uint8 *text_11;
    uint64 *pointer_7;
    uint8 *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 *append_string_2;
    uint8 *append_number_2;
    uint8 *text_15;
    uint32 *pointer_8;
    char *text_16;
    uint8 *text_17;
    uint32 *current_personal_vehicle_blips;
    void *fit_vehicle_part_2;
    uint8 *text_18;
    char *text_19;
    uint8 *text_20;
    uint32 *current_personal_vehicle_blips_2;
    uint32 *current_pending_vehicle_requests;
    int64 *current_pending_vehicle_requests_2;
    const char *text_21;
    char *text_22;
    char *text_23;
    uint8 *text_24;
    uint8 *text_25;
    uint64 *current_garage_file_io_request_2;
    uint32 *current_garage_file_buffer_2;
    const char *garage_file_path;
    uint8 *text_27;
    uint8 *pointer_9;
    uint8 *append_string_3;
    uint8 *append_number_3;
    uint8 *text_28;
    uint8 *utf8_string;
    uint8 *text_29;
    uint8 *utf8_string_2;
    uint8 *text_30;
    char *text_31;
    uint8 *text_32;
    uint32 *pointer_10;
    uint8 *pointer_11;
    char *text_33;
    uint128 *spawned_entity_slot;
    uint64 *i18;
    char *text_34;
    const char *text_35;
    uint8 *text_36;
    uint8 *text_37;
    const char *garage_file_path_2;
    uint64 *plate_material_data_2;
    float *pointer_12;
    float *entity_component_2;
    uint8 *pointer_13;
    uint32 buffer_1[2];
    uint8 model_hash_5[40];
    char buffer_2[76];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_95 = 0;
    value_121 = 0;
    value_126 = 0;
    value_132 = 0;
    memset(&vector_62, 0, sizeof(vector_62));
    value_2 = 0;
    vector_63.m128_i32[0] = 1;
    amount_1 = *(float *)&vehicles_int_2ff8a0;
    value_253 = vehicles_int_2ff8a0;
    while (1) {
        value_3 = LOW32(amount_1);
        if (value_2 == 149)
            break;
        value_4 = LOW32(amount_1) / 0x95uLL;
        value_5 = ((value_2 + value_253) % 0x95u) << 8;
        if (AT(uint128, custom_vehicle_records, value_5) == 0)
            goto LABEL_36;
        pointer_1 = (int64 *)(custom_vehicle_records + value_5);
        value_248 = value_2;
        value_6 = (value_2 + value_253) % 0x95u;
        vector_64.m256_f32[0] = amount_1;
        current_custom_vehicle_records_2 = custom_vehicle_records;
        *((uint8 *)pointer_1 + 222) = (*((uint8 *)pointer_1 + 222) == 0) + *((uint8 *)pointer_1 + 222) - 1;
        entity_2 = get_entity_from_handle(pointer_1);
        if (!entity_2) {
        LABEL_33:
            *((uint128 *)pointer_1 + 14) = 0u;
            *((uint128 *)pointer_1 + 15) = 0u;
            *((uint128 *)pointer_1 + 12) = 0u;
            *((uint128 *)pointer_1 + 13) = 0u;
            *((uint128 *)pointer_1 + 10) = 0u;
            *((uint128 *)pointer_1 + 11) = 0u;
            *((uint128 *)pointer_1 + 8) = 0u;
            *((uint128 *)pointer_1 + 9) = 0u;
            *((uint128 *)pointer_1 + 6) = 0u;
            *((uint128 *)pointer_1 + 7) = 0u;
            *((uint128 *)pointer_1 + 4) = 0u;
            *((uint128 *)pointer_1 + 5) = 0u;
            *((uint128 *)pointer_1 + 2) = 0u;
            *((uint128 *)pointer_1 + 3) = 0u;
            *(uint128 *)pointer_1 = 0u;
            *((uint128 *)pointer_1 + 1) = 0u;
            goto LABEL_34;
        }
        entity_3 = entity_2;
        if (*((uint8 *)pointer_1 + 222)) {
            if (!(uint32)is_entity_vehicle(entity_2))
                goto LABEL_10;
        } else {
            if (!*((uint8 *)pointer_1 + 226))
                goto LABEL_33;
            if (AT(uint8, entity_2, 48) != 2) {
            LABEL_10:
                value_7 = 0;
                goto LABEL_11;
            }
        }
        value_7 = game_A9CB50(AT(uint32, entity_3, 156));
    LABEL_11:
        *(uint64 *)&wide_15 = value_7;
        if (!(uint32)is_valid_pointer(value_7))
            goto LABEL_34;
        *(uint64 *)&wide_16 = value_3;
        game_global_pointer = read_game_global_pointer(GAME_C99FE10);
        game_global_pointer_2 = read_game_global_pointer(GAME_CA2B998);
        game_global_pointer_3 = read_game_global_pointer(GAME_CA2B9C8);
        if (!game_global_pointer)
            goto LABEL_34;
        value_2 = value_248;
        if (!game_global_pointer_2)
            goto LABEL_35;
        if (!game_global_pointer_3)
            goto LABEL_35;
        value_8 = AT(uint32, wide_15, 100);
        if (value_8 == -1)
            goto LABEL_35;
        if (AT(uint16, game_global_pointer, 12) != 76)
            goto LABEL_35;
        value_9 = *(uint16 *)(game_global_pointer_2 + (uint32)(48 * value_8));
        if (value_9 == 0xFFFF)
            goto LABEL_35;
        value_10 = 20 * value_9;
        amount_1 = vector_64.m256_f32[0];
        if (*(uint8 *)(game_global_pointer_3 + value_10 + 16))
            goto LABEL_36;
        value_11 = *(uint16 *)(game_global_pointer_3 + value_10 + 12);
        if (*(uint8 *)(game_global_pointer_3 + value_10 + 17) != 0 || (uint16)(value_11 - 257) < 0xFF00u)
            goto LABEL_35;
        value_12 = *(uint32 *)(game_global_pointer_3 + value_10 + 8);
        if (3 * ((uint64)value_11 + value_12) > AT(uint32, game_global_pointer, 8))
            goto LABEL_35;
        value_13 = AT(uint64, game_global_pointer, 24);
        vector_66.m128_u64[0] = value_11;
        if (!(uint32)is_valid_pointer(value_13))
            goto LABEL_34;
        value_2 = value_248;
        if (!value_13)
            goto LABEL_35;
        value_14 = *((uint16 *)pointer_1 + 110);
        if ((uint32)value_12 != *((uint32 *)pointer_1 + 6)) {
            if (value_11 != value_14)
            LABEL_38:
                *((uint8 *)pointer_1 + 226) = 0;
            *((uint32 *)pointer_1 + 6) = value_12;
            *((uint16 *)pointer_1 + 110) = value_11;
            *((uint8 *)pointer_1 + 223) = 3;
            value_15 = 3;
            pointer_2 = (char *)pointer_1 + 223;
        LABEL_40:
            amount_1 = vector_64.m256_f32[0];
            *pointer_2 = value_15 - 1;
            goto LABEL_36;
        }
        if (value_11 != value_14)
            goto LABEL_38;
        value_15 = *((uint8 *)pointer_1 + 223);
        pointer_2 = (char *)pointer_1 + 223;
        if (value_15)
            goto LABEL_40;
        amount_1 = vector_64.m256_f32[0];
        value_16 = 228 * value_12 + value_13;
        value_17 = ((uint64)wide_16 << 8) - 38144 * value_4;
        value_18 = *((uint8 *)pointer_1 + 226);
        vector_65.m128_u64[0] = value_16;
        if (value_18) {
            value_19 = *(uint32 *)(value_16 + 228LL * *((uint8 *)pointer_1 + 227) + 4);
            value_20 = *((uint32 *)pointer_1 + 5);
            current_custom_vehicle_records = current_custom_vehicle_records_2;
            value_21 = wide_15;
            value_22 = value_19 == value_20;
            if (!*((uint8 *)pointer_1 + 222))
                goto LABEL_95;
            if (value_19 == value_20) {
                value_23 = vector_65.m128_u64[0];
            LABEL_30:
                value_24 = value_17 + current_custom_vehicle_records;
                for (i = 0; i < value_18; ++i) {
                    set_three_record_fields(value_23 + 228LL * *(uint8 *)(value_24 + i + 227), *((uint32 *)pointer_1 + 4) | 0xFF000000,
                                            *((uint32 *)pointer_1 + 4), *(uint32 *)(value_24 + 8 * i + 32) != 0);
                    value_18 = *((uint8 *)pointer_1 + 226);
                }
                *((uint32 *)pointer_1 + 5) = *((uint32 *)pointer_1 + 4) | 0xFF000000;
            LABEL_34:
                value_2 = value_248;
            LABEL_35:
                amount_1 = vector_64.m256_f32[0];
                goto LABEL_36;
            }
        } else {
            current_custom_vehicle_records = current_custom_vehicle_records_2;
            value_21 = wide_15;
            if (!*((uint8 *)pointer_1 + 222)) {
                value_22 = 0;
            LABEL_95:
                value_52 = value_17 + current_custom_vehicle_records;
                value_53 = vector_65.m128_u64[0];
                for (j = 0; value_22 && j < *((uint8 *)pointer_1 + 226); ++j) {
                    set_three_record_fields(value_53 + 228LL * *(uint8 *)(value_52 + j + 227), *(uint32 *)(value_52 + 8 * j + 28),
                                            *(uint32 *)(value_52 + 8 * j + 32), *(uint32 *)(value_52 + 8 * j + 32) != 0);
                    value_2 = value_248;
                    value_22 = 1;
                }
                *((uint128 *)pointer_1 + 14) = 0u;
                *((uint128 *)pointer_1 + 15) = 0u;
                *((uint128 *)pointer_1 + 12) = 0u;
                *((uint128 *)pointer_1 + 13) = 0u;
                *((uint128 *)pointer_1 + 10) = 0u;
                *((uint128 *)pointer_1 + 11) = 0u;
                *((uint128 *)pointer_1 + 8) = 0u;
                *((uint128 *)pointer_1 + 9) = 0u;
                *((uint128 *)pointer_1 + 6) = 0u;
                *((uint128 *)pointer_1 + 7) = 0u;
                *((uint128 *)pointer_1 + 4) = 0u;
                *((uint128 *)pointer_1 + 5) = 0u;
                *((uint128 *)pointer_1 + 2) = 0u;
                *((uint128 *)pointer_1 + 3) = 0u;
                *(uint128 *)pointer_1 = 0u;
                *((uint128 *)pointer_1 + 1) = 0u;
                goto LABEL_35;
            }
        }
        if (vector_63.m128_i32[0]) {
            tracked_entity_slot.m256_f32[0] = 0.0;
            value_25 = 0;
            value_261 = 0;
            vehicles_int_2ff8a0 = value_6 + 1;
            value_26 = 0;
            memset(&vector_78, 0, sizeof(vector_78));
            memset(&vector_77, 0, sizeof(vector_77));
            memset(&vector_76, 0, sizeof(vector_76));
            memset(&vector_75, 0, sizeof(vector_75));
            memset(&vector_74, 0, sizeof(vector_74));
            memset(&vector_73, 0, sizeof(vector_73));
            memset(&vector_72, 0, sizeof(vector_72));
            memset(&vector_71, 0, sizeof(vector_71));
        LABEL_44:
            vector_63.m128_u64[0] = value_26;
            while (1) {
                pool_vehicle = get_next_pool_vehicle(value_21, (uint32 *)&tracked_entity_slot);
                value_27 = value_26;
                if (!pool_vehicle)
                    break;
                value_28 = *(uint64 *)pool_vehicle;
                value_29 = AT(uint32, pool_vehicle, 12);
                token_paint_data = AT(uint32, pool_vehicle, 16);
                value_21 = wide_15;
                if (value_29 == -1587466058 || value_29 == 2128047007 || value_29 == 1279526521) {
                    if (value_28 == GAME_A514138 && (AT(uint8, pool_vehicle, 30) & (value_26 < 0x40)) == 1) {
                        ++vector_63.m128_u64[0];
                        ++value_26;
                        *(uint32 *)&model_hash_5[4 * value_27] = token_paint_data;
                    } else if ((uint32)value_25 < 6 && ((value_28 - GAME_A5141B8) & 0xFFFFFFFFFFFFFF7FLL) == 0) {
                        paint_definition = find_paint_definition(token_paint_data);
                        value_21 = wide_15;
                        if (paint_definition) {
                            ++value_261;
                            value_30 = (uint32)value_25;
                            value_25 = (uint32)(value_25 + 1);
                            model_hash_3.m256_f32[value_30] = AT(float, paint_definition, 40);
                            goto LABEL_44;
                        }
                    }
                }
            }
            tracked_entity_slot.m256_f32[0] = 0.0;
            value_31 = wide_15;
            value_242 = value_26;
            value_246 = value_26;
            value_262 = value_25;
            pointer_13 = (char *)pointer_1 + 223;
            while (1) {
                pool_vehicle_2 = get_next_pool_vehicle(value_31, (uint32 *)&tracked_entity_slot);
                if (!pool_vehicle_2)
                    break;
                value_31 = wide_15;
                if (*(uint64 *)pool_vehicle_2 == GAME_A5140B8) {
                    value_32 = AT(uint32, pool_vehicle_2, 28);
                    value_33 = vector_63.m128_u64[0];
                    *(uint64 *)&wide_16 = AT(uint64, pool_vehicle_2, 32);
                    value_34 = -1;
                    while (1) {
                        value_35 = value_33-- == 0;
                        if (value_35)
                            break;
                        value_36 = *(uint32 *)&model_hash_5[4 * value_34++ + 4];
                        if (value_36 == AT(uint32, pool_vehicle_2, 12))
                            goto LABEL_63;
                    }
                    value_34 = value_242;
                LABEL_63:
                    if (value_34 < value_242 && value_32 < 0x101) {
                        value_37 = value_32;
                        value_38 = 0;
                        value_39 = wide_16 & 0xFFFFFFFFFFFFFFF8LL;
                        while (value_37 != value_38) {
                            value_31 = wide_15;
                            if (!(uint32)is_valid_pointer(value_39))
                                break;
                            value_40 = *(uint8 *)(wide_16 + value_38++);
                            *((uint8 *)vector_71.m256_f32 + *(uint8 *)(wide_15 + value_40 + 104)) = 1;
                        }
                    }
                }
            }
            value_23 = vector_65.m128_u64[0];
            value_41 = vector_66.m128_u64[0];
            value_42 = value_261;
            value_43 = 0;
            value_44 = 0;
            value_45 = 0;
            value_46 = 0;
            *((uint8 *)pointer_1 + 226) = 0;
        LABEL_69:
            value_2 = value_248;
            if (value_46 == 2)
                goto LABEL_100;
            if (!value_44) {
                if (!value_46 || !*((uint32 *)pointer_1 + 5) || *((uint8 *)pointer_1 + 225)) {
                    value_44 = 0;
                    for (k = 0;; ++k) {
                        if (k == value_41) {
                            ++value_46;
                            goto LABEL_69;
                        }
                        if (*((uint8 *)vector_71.m256_f32 + k))
                            break;
                    LABEL_88:;
                    }
                    value_47 = value_42;
                    pointer_3 = &model_hash_3;
                    value_48 = *(uint32 *)(value_23 + 228 * k + 4);
                    while (1) {
                        value_35 = value_47-- == 0;
                        if (value_35)
                            break;
                        value_49 = LOW32(pointer_3->m256_f32[0]) == value_48;
                        pointer_3 = (Vec256 *)((char *)pointer_3 + 4);
                        if (value_49)
                            goto LABEL_84;
                    }
                    value_50 = *((uint32 *)pointer_1 + 5);
                    if (!value_50 || value_48 != value_50) {
                        if (value_46) {
                        LABEL_84:
                            ++value_45;
                            *((uint8 *)pointer_1 + 225) = value_46;
                            if (value_43 <= 0x17u) {
                                value_51 = value_43++;
                                HIGH32(pointer_1[value_51 + 3]) = value_48;
                                LOW32(pointer_1[value_51 + 4]) = *(uint32 *)(value_23 + 228 * k + 32);
                                *((uint8 *)pointer_1 + 226) = value_43;
                                *((uint8 *)pointer_1 + value_51 + 227) = k;
                            }
                            value_44 = value_43;
                        }
                        value_41 = vector_66.m128_u64[0];
                        goto LABEL_88;
                    }
                    value_2 = value_248;
                    *((uint8 *)pointer_1 + 226) = 0;
                    goto LABEL_92;
                }
            LABEL_100:
                if (!value_43 && *((uint8 *)pointer_1 + 224)) {
                LABEL_92:
                    vector_63.m128_i32[0] = 0;
                    *pointer_13 = 15;
                    goto LABEL_35;
                }
            }
            *((uint8 *)pointer_1 + 224) = 1;
            value_54 = *pointer_1;
            value_55 = *((uint32 *)pointer_1 + 6);
            vector_63.m128_i32[0] = 0;
            write_log_line("paint: car %x base %u: %u of %u records, %u parts, %u colours", value_54, value_55, value_45, value_41,
                           value_246, value_262);
            value_2 = value_248;
            value_18 = *((uint8 *)pointer_1 + 226);
            current_custom_vehicle_records = current_custom_vehicle_records_2;
            if (value_18)
                goto LABEL_30;
            goto LABEL_92;
        }
        vector_63.m128_i32[0] = 0;
    LABEL_36:
        ++value_2;
        ++LOW32(amount_1);
    }
    result = get_player_position(&model_hash_4, buffer_2);
    if (!(uint32)result)
        return result;
    get_ped_vehicle(&model_hash_4, &vector_62);
    vector_1.m128_u64[0] = 3212836864LL;
    entity_4 = get_entity_from_handle(&vector_62);
    vector_2.m128_u64[0] = 3212836864LL;
    if (entity_4) {
        vector_2.m128_u64[0] = 3212836864LL;
        if (speedometer_style) {
            get_entity_speed((int128 *)&vector_62);
            vector_1.m128_u64[0] = 3212836864LL;
            vector_2.m128_i32[1] = 0;
            vector_2.m128_f32[0] = 0.0 * vehicles_data_2430e8[speedometer_style == 2];
        }
    }
    vector_3.m128_u64[0] = 1056964608;
    value_56 = (int)(float)(vector_2.m128_f32[0] + 0.5);
    if (vector_2.m128_f32[0] < 0.0)
        value_56 = -1;
    speedometer_speed_value = value_56;
    value_57 = (int)(float)((float)(vector_2.m128_f32[0] * 10.0) + 0.5);
    if (vector_2.m128_f32[0] < 0.0)
        value_57 = -1;
    speedometer_gear_value = value_57;
    if (vector_2.m128_f32[0] >= 0.0) {
        entity_5 = get_entity_from_handle(&vector_62);
        if (entity_5 && AT(uint8, entity_5, 48) == 2 && (entity_extension = get_entity_extension(entity_5, 0x12u)) != 0) {
            amount_2 = AT(float, entity_extension, 168);
            vector_2.m128_u64[0] = vector_2.m128_u32[0];
            vector_1.m128_u64[0] = 3212836864LL;
            vector_3.m128_u64[0] = 0;
            if (amount_2 > 0.0) {
                vector_3.m128_u64[0] = AT(uint32, entity_extension, 164);
                vector_1.m128_i32[1] = vector_3.m128_i32[1];
                vector_1.m128_f32[0] = vector_3.m128_f32[0] / amount_2;
            }
        } else {
            vector_2.m128_u64[0] = vector_2.m128_u32[0];
            vector_1.m128_u64[0] = 3212836864LL;
        }
    }
    value_58 = vector_1.m128_f32[0] >= 0.0;
    *(uint64 *)vector_64.m256_f32 = -1;
    vector_1.m128_f32[0] = (float)(100.0 * vector_1.m128_f32[0]) + 0.5;
    value_59 = (int)vector_1.m128_f32[0];
    if (!value_58)
        value_59 = -1;
    speedometer_rpm_fraction = value_59;
    if (entity_4) {
        vector_2.m128_u64[0] = vector_2.m128_u32[0];
        entity_6 = get_entity_from_handle(&vector_62);
    } else {
        entity_6 = 0;
    }
    amount_3 = 0.0;
    if (vector_2.m128_f32[0] >= 0.0)
        amount_3 = vector_2.m128_f32[0] / vehicles_data_2430e8[speedometer_style == 2];
    LOW32(value_264) = 0;
    LOW32(text_38) = 0;
    amount_92 = 0.0;
    value_263 = 0;
    amount_88 = 0.0;
    amount_90 = NAN;
    amount_89 = NAN;
    LOW32(amount_91) = 99;
    value_266 = 100;
    value_265 = 100;
    value_60 = 0;
    if (speedometer_style)
        value_60 = speedometer_unit_choice != 0;
    if (!value_60 && !vehicles_int_2ff8a4)
        goto LABEL_233;
    entity_7 = 0;
    entity_34 = entity_4;
    vector_63.m128_f32[0] = amount_3;
    if (value_60)
        entity_7 = entity_6;
    vehicles_int_2ff8a4 = value_60;
    if (!entity_7) {
        pointer_12 = 0;
        vector_66.m128_u64[0] = 0;
        *(uint64 *)&wide_16 = 0;
        *(uint64 *)&wide_15 = 0;
        value_255 = 1;
        goto LABEL_146;
    }
    entity_extension_2 = get_entity_extension(entity_6, 0x12u);
    entity_extension_3 = get_entity_extension(entity_6, 0x10u);
    if (!entity_extension_2) {
        *(uint64 *)&wide_16 = 0;
    LABEL_142:
        pointer_4 = 0;
        goto LABEL_143;
    }
    if (AT(uint32, entity_extension_2, 236))
        *(uint64 *)&wide_16 = AT(uint64, entity_extension_2, 240);
    else
        *(uint64 *)&wide_16 = 0;
    if (!AT(uint32, entity_extension_2, 196))
        goto LABEL_142;
    pointer_4 = *(float **)(entity_extension_2 + 200);
LABEL_143:
    pointer_12 = pointer_4;
    if (entity_extension_3) {
        vector_66.m128_u64[0] = entity_extension_3;
        value_255 = 0;
        *(uint64 *)&wide_15 = AT(uint64, entity_extension_3, 24);
    } else {
        vector_66.m128_u64[0] = 0;
        *(uint64 *)&wide_15 = 0;
        value_255 = 1;
    }
LABEL_146:
    entity_key = make_entity_key(&vector_62, entity_7);
    loader_file_channel = get_loader_file_channel();
    amount_3 = 0.0;
    if (entity_key && vehicles_long_2ff910 == entity_key) {
        amount_64 = *(float *)&vehicle_saved_float_value;
        frame_time_seconds = AS(double, ((vec_f4 (*)())get_frame_time_seconds)(*(float *)&vehicle_saved_float_value, vector_3.m128_f32[0],
                                                                               *(double *)vector_2.m128_u64, *(double *)vector_1.m128_u64));
        vector_3.m128_u64[0] = LOW32(amount_64);
        amount_3 = (float)(*(float *)&frame_time_seconds * vector_63.m128_f32[0]) + amount_64;
    }
    vehicle_saved_float_value = LOW32(amount_3);
    if (vehicles_int_2ff8f0) {
        if (!loader_file_channel) {
            vehicles_int_2ff8f0 = 0;
            value_240 = -2;
            goto LABEL_164;
        }
        poll_loader_file_reply_2 = poll_loader_file_reply(&vehicle_file_request, loader_file_channel, &model_hash_3, &tracked_entity_slot);
        if (poll_loader_file_reply_2) {
            vehicles_int_2ff8f0 = 0;
            if (poll_loader_file_reply_2 == 1) {
                text = "write";
                if (vehicle_file_operation == 1)
                    text = "read";
                write_log_line("odometer.cfg %s: res %d len %d", text, LOW32(model_hash_3.m256_f32[0]),
                               LOW32(tracked_entity_slot.m256_f32[0]));
                value_240 = 1;
            LABEL_164:
                poll_loader_file_reply_2 = value_240;
            }
            current_vehicle_file_operation = vehicle_file_operation;
            value_62 = ~poll_loader_file_reply_2;
            if (vehicle_file_operation != 1 || poll_loader_file_reply_2 == -1) {
                vehicles_int_2ff908 |= (value_62 | vehicle_file_operation ^ 3) == 0;
            } else {
                current_vehicle_file_data_2 = vehicle_file_data;
                is_vehicle_file_failed = poll_loader_file_reply_2 < 0 || ((LOW32(model_hash_3.m256_f32[0]) + 2) & 0xFFFFFFFD) != 0;
                if (poll_loader_file_reply_2 < 0 || LOW32(model_hash_3.m256_f32[0]) || LOW32(tracked_entity_slot.m256_f32[0]) < 0x10 ||
                    AT(uint32, vehicle_file_data, 4) != 827278415 || (value_63 = AT(uint32, vehicle_file_data, 8), value_63 > 0x1F4) ||
                    (value_243 = AT(uint32, vehicle_file_data, 12),
                     value_243 != (uint32)compute_fnv1a_checksum(vehicle_file_data + 16, 8 * value_63))) {
                    AT(uint32, current_vehicle_file_data_2, 8) = 0;
                }
            }
            vehicle_file_operation = 2 * ((current_vehicle_file_operation ^ 1 | value_62) != 0);
        }
        goto LABEL_175;
    }
    if (vehicle_file_operation) {
        if (!vehicles_int_2ff908 || is_vehicle_file_failed) {
            if (!entity_7) {
                vehicle_file_buffer_owner = 0;
                vehicles_long_2ff910 = 0;
                goto LABEL_175;
            }
        } else if (!entity_7 || (uint32)(menu_frame_counter - vehicle_file_attempted_at) >= 0x385) {
            current_vehicle_file_data = (uint32 *)vehicle_file_data;
            AT(uint32, vehicle_file_data, 4) = 827278415;
            value_61 = current_vehicle_file_data[2];
            current_vehicle_file_data[3] = compute_fnv1a_checksum((int64)(current_vehicle_file_data + 4), 8 * value_61);
            if ((uint32)send_loader_file_request(&vehicle_file_request, loader_file_channel, 28, current_vehicle_file_data, 4016,
                                                 8 * value_61 + 16)) {
                vehicles_int_2ff908 = 0;
                vehicle_file_operation = 3;
                vehicle_file_attempted_at = menu_frame_counter;
            }
            goto LABEL_175;
        }
        if (vehicles_long_2ff910 != entity_key) {
            plate_material_data = find_plate_material_data(entity_6, (int64 *)&vector_71);
            *(uint64 *)model_hash_5 = get_model_hash_by_handle(&vector_62);
            plate_material_data_2 = plate_material_data;
            if (plate_material_data)
                value_69 = plate_material_data[20];
            else
                value_69 = 0;
            *(uint64 *)&model_hash_5[8] = value_69;
            value_101 = AT(uint64, entity_6, 32);
            data_file_entry = get_data_file_entry("veh_years", 8u, (int *)&wide_18);
            if (vehicle_file_buffer_owner != entity_key) {
                vehicle_file_buffer_owner = entity_key;
                vehicle_file_attempted_at = menu_frame_counter - 780;
            }
            if ((data_file_entry == 0 || plate_material_data_2 == 0) && (uint32)(menu_frame_counter - vehicle_file_attempted_at) < 0x366)
                goto LABEL_175;
            is_valid_2 = is_valid_pointer(value_101);
            value_102 = 0;
            for (m = 0; is_valid_2 && m < (uint32)wide_18; ++m) {
                if (*(uint32 *)(data_file_entry + 8 * m) == AT(uint32, value_101, 104))
                    value_102 = *(uint32 *)(data_file_entry + 8 * m + 4);
            }
            current_vehicle_file_data_3 = vehicle_file_data;
            vehicles_long_2ff910 = entity_key;
            value_244 = value_102;
            fnv1a_checksum = compute_fnv1a_checksum(model_hash_5, 16);
            is_tracked_personal_vehicle_2 = is_tracked_personal_vehicle(&vector_62);
            value_103 = value_244;
            value_104 = AT(uint32, current_vehicle_file_data_3, 8);
            is_tracked_personal_vehicle_3 = is_tracked_personal_vehicle_2;
            for (n = 0; value_104 != n; ++n) {
                if (*(uint32 *)(current_vehicle_file_data_3 + 8 * n + 16) == fnv1a_checksum) {
                    fnv1a_checksum = *(uint32 *)(current_vehicle_file_data_3 + 8 * n + 16);
                    value_105 = *(uint32 *)(current_vehicle_file_data_3 + 8 * n + 20);
                    value_106 = n;
                    goto LABEL_362;
                }
            }
            if (is_tracked_personal_vehicle_2) {
                value_105 = 0x80000000;
            } else {
                vector_65.m128_u64[0] = AT(uint32, current_vehicle_file_data_3, 8);
                LOW32(value_261) = 0;
                LOW32(pointer_13) = 2026 - value_244;
                mix_hash_bits_2 = mix_hash_bits(fnv1a_checksum);
                value_104 = vector_65.m128_u64[0];
                value_103 = value_244;
                value_108 = 18;
                if ((int)((uint32)pointer_13 & ~((int)pointer_13 >> 31)) < 18)
                    value_108 = (uint32)pointer_13 & ~((int)pointer_13 >> 31);
                value_109 = 8;
                if (value_244 >= 1901)
                    value_109 = value_108;
                is_tracked_personal_vehicle_3 = value_261;
                value_105 = 1000 * (value_109 * (mix_hash_bits_2 % 0x2EE0 + 4000) + HIGH16(mix_hash_bits_2) % 0xFA0u) +
                            mix_hash_bits_2 % 0x3E8 + 150000;
            }
            value_106 = value_104;
        LABEL_362:
            value_110 = is_tracked_personal_vehicle_3 & (value_105 >= 0);
            value_111 = 0x80000000;
            if (!value_110)
                value_111 = value_105;
            if (value_106 != 500 && value_104 == n) {
                value_112 = value_104;
                AT(uint32, current_vehicle_file_data_3, 8) = value_104 + 1;
            } else {
                value_112 = 499;
                if (value_106 != 500)
                    value_112 = value_106;
            }
            while (1) {
                *(uint32 *)(current_vehicle_file_data_3 + 8 * value_112 + 16) = fnv1a_checksum;
                *(uint32 *)(current_vehicle_file_data_3 + 8 * value_112 + 20) = value_111;
                value_35 = value_112-- == 0;
                if (value_35)
                    break;
                *(uint64 *)(current_vehicle_file_data_3 + 8 * value_112 + 24) =
                    *(uint64 *)(current_vehicle_file_data_3 + 8 * value_112 + 16);
            }
            vehicles_int_2ff908 |= (uint8)(value_110 | (value_104 == n));
            write_log_line("odometer: car %x year %d own %d: %d km", AT(uint32, vehicle_file_data, 16), value_103,
                           AT(uint32, vehicle_file_data, 20) >> 31, (AT(uint32, vehicle_file_data, 20) & 0x7FFFFFF8u) / 0x3E8);
        }
        current_vehicle_file_data_4 = vehicle_file_data;
        pointer_5 = pointer_12;
        if (menu_frame_counter % 0x1Eu == 11 && AT(int, vehicle_file_data, 20) >= 0) {
            is_tracked_personal_vehicle_4 = is_tracked_personal_vehicle(&vector_62);
            current_vehicle_file_data_4 = vehicle_file_data;
            if (is_tracked_personal_vehicle_4) {
                AT(uint32, vehicle_file_data, 20) = 0x80000000;
                vehicles_int_2ff908 = 1;
            }
        }
        amount_3 = *(float *)&vehicle_saved_float_value;
        if (*(float *)&vehicle_saved_float_value >= 1.0) {
            value_113 = AT(uint32, current_vehicle_file_data_4, 20) + (int)*(float *)&vehicle_saved_float_value;
            vector_3.m128_u64[0] = v_cvtdq2ps(v_cvttps2dq((Vec128)(uint32)vehicle_saved_float_value)).m128_u64[0];
            AT(uint32, current_vehicle_file_data_4, 20) = value_113;
            vehicles_int_2ff908 = 1;
            amount_3 = amount_3 - vector_3.m128_f32[0];
            vehicle_saved_float_value = LOW32(amount_3);
        } else {
            value_113 = AT(uint32, current_vehicle_file_data_4, 20);
        }
        current_vehicle_paint_data_pointer = vehicle_paint_data_pointer;
        value_64 = value_113 & 0x7FFFFFFF;
    } else {
        if (loader_file_channel) {
            if (!(uint32)send_loader_file_request(&vehicle_file_request, loader_file_channel, 27, (uint32 *)vehicle_file_data, 4016, 0))
                goto LABEL_175;
            value_241 = 1;
        } else {
            value_241 = 2;
        }
        vehicle_file_operation = value_241;
        is_vehicle_file_failed = loader_file_channel == 0;
    LABEL_175:
        current_vehicle_paint_data_pointer = vehicle_paint_data_pointer;
        entity_key_2 = make_entity_key(&vector_62, entity_7);
        *(float *)&value_64 = 0.0;
        if (current_vehicle_paint_data_pointer == entity_key_2)
            value_64 = LOW_INT32(ymmword_2FF8B0.m256_f32[7]);
        pointer_5 = pointer_12;
    }
    amount_88 = *(float *)&value_64;
    entity_key_3 = make_entity_key(&vector_62, entity_7);
    if (current_vehicle_paint_data_pointer != entity_key_3) {
        vehicles_int_2ff8d8 = 0;
        vehicles_int_2ff8dc = 0;
    }
    entity_4 = entity_34;
    vehicle_paint_data_pointer = entity_key_3;
    if (entity_7) {
        value_65 = wide_16;
        is_valid = is_valid_pointer(wide_16);
        value_66 = wide_15;
        if (is_valid) {
            amount_4 = AT(float, value_65, 112);
            value_67 = value_65;
            if (amount_4 > 1.0) {
                value_68 = (int)(float)((float)(9.5492973 * amount_4) + 0.5);
                LOW32(text_38) = value_68;
                LOW32(value_264) = (int)(float)(9.5492973 * AT(float, value_67, 52));
                if ((uint32)is_valid_pointer(wide_15))
                    vector_4 = (Vec128)AT(uint32, value_66, 92);
                else
                    vector_4 = AS(Vec128, 0u);
                vector_1.m128_u64[0] = 1063675494;
                vector_3.m128_i32[1] = HIGH32(value_1);
                vector_3.m128_f32[0] = (float)value_68;
                vector_2 = v_blendvps((Vec128)0x3F666666u, vector_4, v_cmpltss(vector_4, (Vec128)0x3F800000u));
                value_70 = (int)(float)(v_blendvps((Vec128)0x3F666666u, vector_2, v_cmpltss((Vec128)0x3F000000u, vector_4)).m128_f32[0] *
                                        (float)value_68) +
                           250;
                LOW32(amount_92) = value_70 - value_70 % 500;
            }
        }
        if (!value_255) {
            amount_5 = *(float *)(vector_66.m128_u64[0] + 208);
            value_71 = *(uint32 *)(vector_66.m128_u64[0] + 212) - *(uint32 *)(vector_66.m128_u64[0] + 248);
            value_72 = value_71 + 1;
            amount_73 = amount_5;
            if ((uint32)is_valid_pointer(value_66) && AT(uint8, value_66, 181))
                value_72 = 98;
            frame_time_seconds_2 =
                AS(double, ((vec_f4 (*)())get_frame_time_seconds)(amount_5, vector_3.m128_f32[0], *(double *)vector_2.m128_u64,
                                                                  *(double *)vector_1.m128_u64));
            vector_1.m128_u64[0] = LOW32(amount_73);
            vector_3.m128_u64[0] = 0;
            vector_2.m128_u64[0] = v_cmpeqss((Vec128)LOW32(amount_73), (Vec128)0).m128_u64[0];
            LOW32(amount_6) = vector_2.m128_i32[0] & AS_UINT32(*(float *)&frame_time_seconds_2 + *(float *)&vehicles_int_2ff8dc);
            vehicles_int_2ff8dc = LOW32(amount_6);
            if (amount_73 >= 0.0) {
                if (vector_1.m128_f32[0] <= 0.0 || value_71 < 0) {
                    vector_3.m128_u64[0] = 1069547520;
                    if (vector_63.m128_f32[0] >= 1.5 || amount_6 <= 0.5) {
                        value_72 = vehicles_int_2ff8d8;
                    } else {
                        vehicles_int_2ff8d8 = 0;
                        *(float *)&value_72 = 0.0;
                    }
                } else {
                    vehicles_int_2ff8d8 = value_72;
                }
            } else {
                vehicles_int_2ff8d8 = -1;
                *(float *)&value_72 = NAN;
            }
            amount_91 = *(float *)&value_72;
        }
        if ((uint32)is_valid_pointer(pointer_5)) {
            vector_3.m128_u64[0] = *(uint32 *)pointer_5;
            if (vector_3.m128_f32[0] > 0.0) {
                amount_7 = pointer_5[1] / vector_3.m128_f32[0];
                vector_3.m128_u64[0] = *((uint32 *)pointer_5 + 1);
                vector_3.m128_f32[0] = amount_7;
                vector_2.m128_i32[1] = 0;
                vector_2.m128_f32[0] = (float)(amount_7 * 100.0) + 0.5;
                value_73 = (int)vector_2.m128_f32[0];
                if (amount_7 > 1.0)
                    value_73 = 100;
                amount_8 = 0.0;
                if (amount_7 >= 0.0)
                    amount_8 = *(float *)&value_73;
                amount_90 = amount_8;
            }
        }
        amount_89 = *(float *)&speedometer_rpm_fraction;
        amount_74 = AS_FLOAT(call_native_int(NATIVE_GET_VEHICLE_ENGINE_HEALTH, (int128 *)&vector_62, 2, 0, 0, 0));
        vehicle_light_bit = read_vehicle_light_bit(entity_6, 3);
        value_74 = vehicle_light_bit != 1;
        value_75 = vehicle_light_bit == 1;
        vehicle_light_bit_2 = read_vehicle_light_bit(entity_6, 4);
        value_76 = value_74 & ((uint32)read_vehicle_light_bit(entity_6, 2) == 1) | (4 * value_75 + 2 * (amount_74 < 0.60000002));
        if (vehicle_light_bit_2 == 1) {
            value_77 = 16;
            value_78 = value_76 | 8;
        } else {
            value_78 = value_76 + 8 * ((uint32)read_vehicle_light_bit(entity_6, 0) == 1);
            value_77 = 16 * ((uint32)read_vehicle_light_bit(entity_6, 1) == 1);
        }
        value_79 = value_77 | value_78;
        value_263 = value_79;
        if (speedometer_unit_choice == 2) {
            vector_3.m128_u64[0] = LOW32(amount_74);
            *(uint32 *)model_hash_5 = 0;
            vector_3.m128_f32[0] = (float)(100.0 * amount_74) + 0.5;
            value_266 = (int)vector_3.m128_f32[0];
            value_265 = (uint16)(2 * (uint8)read_health_as_byte(NATIVE_GET_VEHICLE_BODY_HEALTH, &vector_62)) / 5u;
            if ((menu_frame_counter & 7) != 0) {
                value_80 = 6;
            } else {
                vehicles_int_2ff8e0 = 0;
                value_80 = 0;
            }
            while (value_80 != 6) {
                is_vehicle_tyre_burst = call_native_int(NATIVE_IS_VEHICLE_TYRE_BURST, (int128 *)&vector_62, 4, value_80++, 0, 0);
                vehicles_int_2ff8e0 |= (is_vehicle_tyre_burst << 6) & 0x40;
            }
            value_81 = vehicles_int_2ff8e0;
            vehicle_audio_component = get_vehicle_audio_component(entity_6);
            motion_parameter = read_motion_parameter(vehicle_audio_component, 673079717, model_hash_5);
            value_263 = (32 * (motion_parameter && *(float *)model_hash_5 > 0.5)) | value_79 | value_81;
        }
        LOW32(value_82) = 1;
        amount_3 = 1.0;
        if ((*(uint64 *)GAME_AFAB488) >= 1.0) {
            entity_4 = entity_34;
            if ((uint32)get_cellphone_ui_state() != 1)
                value_82 = is_emote_wheel_enabled != 0;
        } else {
            entity_4 = entity_34;
        }
        is_speedometer_suppressed = value_82;
    }
    LOW32(ymmword_2FF8B0.m256_f32[0]) = value_264;
    LOW32(ymmword_2FF8B0.m256_f32[1]) = text_38;
    ymmword_2FF8B0.m256_f32[2] = amount_92;
    ymmword_2FF8B0.m256_f32[3] = amount_91;
    ymmword_2FF8B0.m256_f32[4] = amount_90;
    ymmword_2FF8B0.m256_f32[5] = amount_89;
    LOW32(ymmword_2FF8B0.m256_f32[6]) = value_263;
    ymmword_2FF8B0.m256_f32[7] = amount_88;
    LOW32(speedometer_extra_values) = value_266;
    HIGH32(speedometer_extra_values) = value_265;
LABEL_233:
    if (entity_4 && vehicles_int_2f64a4 && menu_frame_counter % 0x1Eu == 5)
        call_native_int(NATIVE_SET_PETROL_LEVEL_FRACTION, (int128 *)&vector_62, 3, 1065353216, 0, 0);
    entity_8 = get_entity_from_handle(&vector_62);
    if (vehicle_hotkey_feature_mode <= 1)
        current_vehicle_hotkey_feature_mode = vehicle_hotkey_feature_mode;
    else
        current_vehicle_hotkey_feature_mode = 2;
    value_83 = 0;
    if (current_vehicle_hotkey_feature_mode != vehicles_int_2ff930)
        value_83 = vehicles_int_2ff934 + 1;
    vehicles_int_2ff934 = value_83;
    if (value_83 >= 21) {
        vehicles_int_2ff930 = current_vehicle_hotkey_feature_mode;
        if (current_vehicle_hotkey_feature_mode) {
            if (current_vehicle_hotkey_feature_mode == 1)
                text_2 = "Hover: R1 up, L1 down, R1 twice glides down.";
            else
                text_2 = "Plane: drive fast and pull the left stick back. Low and level it lands.";
            text_3 = translate_text(text_2);
            names_to_icons = expand_button_names_to_icons(vehicles_data_2ff940, &vehicle_keys_hint_entity, text_3);
            if (current_vehicle_hotkey_feature_mode == 2) {
                names_to_icons_2 = (uint8 *)names_to_icons;
                text_4 = translate_text("~n~R2 throttle, L2 air brake, L1 / R1 rudder, L3 boost");
                expand_button_names_to_icons(names_to_icons_2, &vehicle_keys_hint_entity, text_4);
            }
            set_game_text_translated(vehicles_data_2ff940);
        }
    }
    if (vehicles_int_2ffacc && (vehicles_int_2ffacc != current_vehicle_hotkey_feature_mode || entity_8 == 0 ||
                                *(uint128 *)vector_62.m256_f32 != vehicle_keys_hint_entity)) {
        entity_9 = get_entity_from_handle(&vehicle_keys_hint_entity);
        if (entity_9 && vehicle_drive_time_mode)
            apply_native_to_entity(&vehicle_keys_hint_entity);
        is_vehicle_input_locked = 0;
        write_log_line("vfly off: air %d, car %d", vehicle_drive_time_mode, entity_9 != 0);
        vehicles_int_2ffad8 = 0;
        vehicle_drive_time_mode = 0;
        amount_3 = 0.0;
        vehicles_int_2ffacc = 0;
        vehicle_keys_hint_entity = 0u;
    }
    if (entity_8 == 0 || current_vehicle_hotkey_feature_mode == 0)
        goto LABEL_486;
    value_84 = game_574910(AT(uint32, entity_8, 156));
    if (!value_84)
        goto LABEL_486;
    value_85 = value_84;
    if (!vehicles_int_2ffacc) {
        amount_3 = vector_62.m256_f32[0];
        vehicle_keys_hint_entity = *(uint128 *)vector_62.m256_f32;
        vehicles_int_2ffacc = current_vehicle_hotkey_feature_mode;
        vehicle_drive_time_mode = 0;
        vehicle_flight_started_at = menu_frame_counter;
        LOW32(vehicle_flight_timer) = 1091567616;
        vehicle_kind = (uint32)get_vehicle_kind(entity_8) == 3 || (uint8)(AT(uint8, entity_8, 250) - 12) < 3u;
        vehicles_int_2ffad0 = vehicle_kind;
        text_5 = "hover";
        if (current_vehicle_hotkey_feature_mode == 2)
            text_5 = "plane";
        write_log_line("vfly on: %s", text_5);
    }
    if (is_game_input_blocked)
        goto LABEL_486;
    if (current_vehicle_hotkey_feature_mode != 1) {
        current_vehicle_hotkey_feature_mode_2 = vehicle_hotkey_feature_mode;
        value_92 = AT(uint64, entity_8, 32);
        frame_time_seconds_4 = AS(double, ((vec_f4 (*)())get_frame_time_seconds)(
                                              amount_3, vector_3.m128_f32[0], *(double *)vector_2.m128_u64, *(double *)vector_1.m128_u64));
        LOW32(value_264) = 0;
        amount_72 = *(float *)&frame_time_seconds_4;
        LOW32(wide_15) = AT(uint32, entity_8, 120);
        wide_1 = (uint32)wide_15;
        read_stick_axis((uint8)vehicle_stick_raw_value);
        amount_77 = *(float *)&wide_1;
        read_stick_axis(BYTE1(vehicle_stick_raw_value));
        vector_1.m128_i32[0] = 0x80000000;
        vector_1.m128_i32[1] = 0x80000000;
        vector_1.m128_i32[2] = 0x80000000;
        vector_1.m128_i32[3] = 0x80000000;
        value_93 = AT(uint8, entity_8, 250);
        vector_2.m128_u64[0] = wide_1;
        vector_11.m128_u64[0] = wide_1 ^ vector_1.m128_u64[0];
        if (vehicles_int_2f6474)
            vector_2.m128_u64[0] = wide_1 ^ vector_1.m128_u64[0];
        vector_11.m128_u64[1] = *((uint64 *)&wide_1 + 1) ^ vector_1.m128_u64[1];
        amount_14 = maxf(vector_11.m128_f32[0], *(float *)&wide_1);
        vector_12 = vector_11;
        vector_12.m128_f32[0] = amount_14;
        value_94 = 0;
        vector_3 = vector_12;
        vector_3.m128_f32[0] = amount_14 * vector_2.m128_f32[0];
        *(float *)&vehicle_flight_timer = amount_72 + *(float *)&vehicle_flight_timer;
        if ((float)(amount_14 * vector_2.m128_f32[0]) > 0.25 && vector_3.m128_f32[0] > amount_77)
            value_94 = vector_3.m128_f32[0] > AS_FLOAT(LOW32(amount_77) ^ 0x80000000);
        value_257 = value_94;
        vector_63 = vector_3;
        vector_66 = vector_1;
        *(uint64 *)&wide_16 = value_92;
        if (!(uint32)is_valid_pointer(value_92) ||
            !vehicle_drive_time_mode && (vehicles_int_2ffad0 || !value_257 && menu_frame_counter % 5u))
            goto LABEL_485;
        pointer_6 = (uint8 *)&vehicles_data_2c0e28 + 3 * (current_vehicle_hotkey_feature_mode_2 & 3 ^ 2LL);
        call_native_vector_result(NATIVE_GET_ENTITY_SPEED_VECTOR, (int128 *)&vector_62, 0, &model_hash_3);
        get_entity_coords_2d(entity_8, (float *)&wide_18);
        vector_3 = (Vec128)LOW32(model_hash_3.m256_f32[1]);
        *(float *)&pointer_13 = model_hash_3.m256_f32[1];
        vector_3.m128_f32[0] = model_hash_3.m256_f32[1] * AT(float, entity_8, 84);
        *(float *)&value_261 = model_hash_3.m256_f32[0];
        vector_3.m128_f32[0] = (float)(model_hash_3.m256_f32[2] * AT(float, entity_8, 88)) +
                               (float)((float)(model_hash_3.m256_f32[0] * AT(float, entity_8, 80)) + vector_3.m128_f32[0]);
        amount_65 = model_hash_3.m256_f32[2];
        if (!vehicle_drive_time_mode) {
            if ((float)*pointer_6 > vector_3.m128_f32[0])
                goto LABEL_485;
            if (AT(float, entity_8, 104) < 0.5)
                goto LABEL_485;
            vector_65 = vector_3;
            vehicle_seat_occupant = get_vehicle_seat_occupant(entity_8, 0, value_95);
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
            entity_10 = get_entity_from_handle(&model_hash_4);
            vector_3 = vector_65;
            if (ped != entity_10)
                goto LABEL_485;
        }
        vector_65 = vector_3;
        LOW8(value_262) = value_93 - 9;
        if ((uint8)(value_93 - 9) < 3u || AT(float, entity_8, 104) <= 0.5)
            is_vehicle_on_all_wheels = 0;
        else
            is_vehicle_on_all_wheels = call_native_int(NATIVE_IS_VEHICLE_ON_ALL_WHEELS, (int128 *)&vector_62, 2, 0, 0, 0) & 1;
        if (!value_257 && vehicle_drive_time_mode == 0 && is_vehicle_on_all_wheels | (*(float *)&vehicle_flight_timer < 1.0))
            goto LABEL_485;
        vector_2.m128_u64[0] = (uint32)wide_15;
        vector_3.m128_u64[0] = DWORD1(wide_18);
        vector_2.m128_f32[0] = *(float *)&wide_15 + 0.5;
        ground_height = get_ground_height_at(&value_264, AS_DOUBLE((uint64)(uint32)wide_18), AS_DOUBLE((uint64)DWORD1(wide_18)),
                                             *(float *)&wide_15 + 0.5);
        text_6 = (const char *)&vector_62;
        text_7 = NATIVE_IS_ENTITY_IN_WATER;
        is_entity_in_water = call_native_int(NATIVE_IS_ENTITY_IN_WATER, (int128 *)&vector_62, 2, 0, 0, 0);
        if (ground_height) {
            value_98 = vector_65.m128_u64[0];
            HIGH32(value_99) = 0;
            *(float *)&value_99 = (float)(*(float *)&wide_15 + AT(float, wide_16, 56)) - *(float *)&value_264;
            if ((is_entity_in_water & 1) != 0) {
                LOW8(value_100) = 1;
                value_96 = 0;
            } else {
                LOW8(value_96) = 1;
                LOW8(value_100) = *(float *)&value_99 < 0.30000001 && AT(float, entity_8, 104) > 0.89999998 &&
                                  (amount_15 = AT(float, entity_8, 88), vector_3.m128_u64[0] = 1048576000, amount_15 < 0.25) &&
                                  amount_15 > -0.25;
            }
        } else {
            value_99 = 1148846080;
            value_98 = vector_65.m128_u64[0];
            value_100 = is_entity_in_water & 1;
            LOW8(value_96) = value_100 == 0;
        }
        value_115 = value_100 | is_vehicle_on_all_wheels;
        if (!vehicle_drive_time_mode) {
            if (value_257) {
                value_247 = value_96;
                vehicle_drive_time_mode = 2;
                text_6 = "pulled";
                vehicle_flight_timer = 0;
                amount_65 = maxf(amount_65, 0.0) + 3.5;
                model_hash_3.m256_f32[2] = amount_65;
            } else {
                if (value_115 | (*(float *)&value_99 < 1.5)) {
                LABEL_485:
                    is_vehicle_input_locked = vehicle_drive_time_mode != 0 || *(float *)&vehicle_flight_timer < 2.0;
                    goto LABEL_486;
                }
                value_247 = value_96;
                vehicle_drive_time_mode = 2;
                text_6 = "ramp";
                vehicle_flight_timer = 0;
            }
            text_7 = "plane up: %s, %d cm/s, h %d cm";
            LOW32(wide_15) = value_99;
            write_log_line("plane up: %s, %d cm/s, h %d cm", text_6, (int)(float)(*(float *)&value_98 * 100.0),
                           (int)(float)(*(float *)&value_99 * 100.0));
            value_99 = (uint32)wide_15;
            value_98 = vector_65.m128_u64[0];
            value_96 = value_247;
        }
        amount_22 = 0.0;
        amount_23 = (float)*pointer_6;
        if ((float)(amount_23 * 0.75) > *(float *)&value_98) {
            if (*(float *)&value_99 < 1.5 || (value_97 = 0x40000000, AS_FLOAT(value_98 & 0x7FFFFFFF) < 2.0) && amount_65 > -2.0)
                amount_22 = amount_72 + *((float *)&vehicle_flight_timer + 1);
        }
        *((float *)&vehicle_flight_timer + 1) = amount_22;
        vector_1.m128_u64[0] = (uint32)vehicle_flight_timer;
        if ((value_115 & (*(float *)&vehicle_flight_timer > 0.5)) == 1 &&
                (((uint8)(value_96 | ((uint8)value_262 < 3u)) & value_257) != 1 || amount_23 > *(float *)&value_98) ||
            amount_22 > 1.5) {
            text_8 = "crash";
            text_9 = "water";
            vector_2.m128_i32[1] = 0;
            vector_2.m128_f32[0] = 100.0 * amount_65;
            if (value_115)
                text_8 = "wheels";
            if ((uint8)value_96)
                text_9 = text_8;
            HIGH32(amount_26) = HIGH32(value_98);
            *(float *)&amount_26 = *(float *)&value_98 * 100.0;
            vector_3.m128_i32[1] = HIGH32(value_99);
            vector_3.m128_f32[0] = *(float *)&value_99 * 100.0;
            write_log_line("plane down: %s, %d cm/s, vz %d, h %d cm", text_9, (uint32)(int)(float)(*(float *)&value_98 * 100.0),
                           (uint32)(int)vector_2.m128_f32[0], (uint32)(int)(float)(*(float *)&value_99 * 100.0), amount_26,
                           *(double *)vector_3.m128_u64, *(double *)vector_2.m128_u64, AS_DOUBLE((uint64)(uint32)vehicle_flight_timer),
                           *(double *)&value_97, AS_DOUBLE((uint64)LOW32(amount_72)));
            vehicle_drive_time_mode = 0;
            LOW32(vehicle_flight_timer) = 0;
            apply_native_to_entity(&vector_62);
            goto LABEL_485;
        }
        current_vehicle_flight_timer = vehicle_flight_timer;
        LOW32(wide_15) = value_99;
        ground_height_3 = ground_height;
        vector_67.m128_i8[0] = HIGH8(vehicle_trigger_raw_values);
        LOW8(wide_17) = vehicle_trigger_raw_values;
        current_pressed_pad_buttons_2 = pressed_pad_buttons;
        amount_85 = *(float *)&pressed_pad_buttons;
        current_pressed_pad_buttons_3 = pressed_pad_buttons;
        vector_30 = (Vec128)(uint32)pointer_13;
        wide_2 = (uint32)value_261;
        AT(uint32, value_85, 1080) = 0;
        wide_3 = AT(uint32, entity_8, 80);
        vector_68.m128_i32[0] = current_pressed_pad_buttons_3;
        wide_19 = wide_3;
        amount_86 = sqrtf((float)(amount_65 * amount_65) +
                          (float)((float)(*(float *)&wide_2 * *(float *)&wide_2) + (float)(vector_30.m128_f32[0] * vector_30.m128_f32[0])));
        wide_20 = AT(uint32, entity_8, 72);
        vector_69 = (Vec128)AT(uint32, entity_8, 84);
        vector_31 = vector_30;
        vector_31.m128_f32[0] =
            (float)(amount_65 * AT(float, entity_8, 88)) +
            (float)((float)(*(float *)&wide_3 * *(float *)&wide_2) + (float)(vector_30.m128_f32[0] * vector_69.m128_f32[0]));
        LOW32(value_261) = AT(uint32, entity_8, 88);
        amount_24 = vector_31.m128_f32[0] / (float)(amount_23 * 0.75);
        vector_32 = vector_31;
        vector_32.m128_f32[0] = amount_24;
        LOW32(pointer_13) = vector_31.m128_i32[0];
        vector_33 = v_cmpltss((Vec128)0, vector_31);
        vector_35 = (Vec128)(*(uint128 *)&vector_33 & *(uint128 *)&vector_32);
        vector_34 = vector_35;
        vector_35.m128_f32[0] = AS_FLOAT(vector_33.m128_i32[0] & LOW32(amount_24)) * AS_FLOAT(vector_33.m128_i32[0] & LOW32(amount_24));
        vector_70 = vector_34;
        vector_36.m128_i32[0] = 1065353216;
        vector_36.m128_i32[1] = 1065353216;
        vector_36.m128_i32[2] = 1065353216;
        vector_36.m128_i32[3] = 1065353216;
        amount_83 = v_blendvps(vector_35, vector_36, v_cmpless((Vec128)0x3F800000u, vector_34)).m128_f32[0];
        amount_87 = AT(float, entity_8, 104);
        clamp_symmetric_2 = AS(double, ((vec_f4 (*)())clamp_symmetric)(text_7, text_6, value_96, amount_72 * (float)(amount_83 * 5.0)));
        vector_37 = (Vec128)LOW32(amount_86);
        value_116 = pointer_6[1];
        value_117 = pointer_6[2];
        vector_38 = AS(Vec128, 0u);
        for (ii = 0; ii != 3; ++ii) {
            amount_25 = (float)(*(float *)&clamp_symmetric_2 *
                                (float)((float)(*(float *)(entity_8 + 4 * ii + 80) * vector_37.m128_f32[0]) - model_hash_3.m256_f32[ii])) +
                        model_hash_3.m256_f32[ii];
            model_hash_3.m256_f32[ii] = amount_25;
            vector_38.m128_f32[0] = (float)(amount_25 * amount_25) + vector_38.m128_f32[0];
        }
        value_118 = current_pressed_pad_buttons_2 & 2;
        amount_27 = (float)((float)(uint8)wide_17 / 255.0) * 18.0;
        *(float *)&wide_17 = (float)vector_67.m128_u8[0] / 255.0;
        amount_28 = (float)value_117;
        value_119 = 0;
        amount_29 = (float)(amount_28 * (float)((float)((float)((float)(*(float *)&wide_17 * 1.2) + -0.2) + (float)value_118) -
                                                (float)((float)(*(float *)&pointer_13 / (float)value_116) *
                                                        (float)((float)(*(float *)&pointer_13 / (float)value_116) *
                                                                (float)(*(float *)&pointer_13 / (float)value_116))))) -
                    (float)((float)(*(float *)&value_261 * 9.8000002) * amount_83);
        vector_39.m128_i32[0] = 1065353216;
        vector_39.m128_i32[1] = 1065353216;
        vector_39.m128_i32[2] = 1065353216;
        vector_39.m128_i32[3] = 1065353216;
        vector_40 = vector_37;
        vector_40.m128_f32[0] = vector_37.m128_f32[0] / sqrtf(vector_38.m128_f32[0]);
        amount_30 = v_blendvps(vector_39, vector_40, v_cmpltss((Vec128)0x3C23D70Au, vector_38)).m128_f32[0];
        vector_41 = vector_37;
        vector_41.m128_f32[0] = vector_37.m128_f32[0] / 900.0;
        vector_42 = (Vec128)0x3F800000u;
        vector_42.m128_f32[0] = 1.0 / vector_37.m128_f32[0];
        amount_31 = v_blendvps(vector_42, vector_41, v_cmpltss(vector_37, (Vec128)0x41F00000u)).m128_f32[0];
        vector_43 = (Vec128)(uint32)wide_15;
        while (value_119 != 3) {
            model_hash_3.m256_f32[value_119] =
                (float)((float)((float)(1.0 - (float)(amount_72 * (float)(amount_27 * amount_31))) * amount_30) *
                        model_hash_3.m256_f32[value_119]) +
                (float)(amount_72 * (float)(amount_29 * *(float *)(entity_8 + 4 * value_119 + 80)));
            ++value_119;
        }
        value_120 = _bittest((const int32 *)&amount_85, 0xAu) + (vector_68.m128_i32[0] << 20 >> 31);
        if (ground_height_3 != 2 - ((uint8)value_262 < 3u))
            vector_43 = (Vec128)0x447A0000u;
        vector_44 = vector_69;
        vector_67 = vector_43;
        vector_44.m128_i32[0] =
            sqrtf((float)(*(float *)&wide_19 * *(float *)&wide_19) + (float)(vector_44.m128_f32[0] * vector_44.m128_f32[0]));
        vector_68 = vector_44;
        vector_44.m128_i32[0] = 0x80000000;
        vector_44.m128_i32[1] = 0x80000000;
        vector_44.m128_i32[2] = 0x80000000;
        vector_44.m128_i32[3] = 0x80000000;
        atan2_approx_2 = *(uint128 *)&vector_44 ^ wide_20;
        *(float *)&atan2_approx_2 = AS(float, ((vec_f4 (*)())atan2_approx)(*(float *)&atan2_approx_2));
        atan2_approx_3 = atan2_approx_2;
        amount_32 = 1.0 - amount_83;
        amount_33 = maxf(AS_FLOAT(vector_63.m128_i32[0] ^ 0x80000000), vector_63.m128_f32[0]);
        amount_34 = 1.0 - amount_33;
        amount_35 = 0.89999998;
        amount_85 = (float)(amount_72 * (float)((float)(1.0 - amount_83) * -9.8000002)) + model_hash_3.m256_f32[2];
        model_hash_3.m256_f32[2] = amount_85;
        if (value_118 == 0 && vector_63.m128_f32[0] < 0.1) {
            amount_36 = *(float *)&value_261;
            ground_height_2 = ground_height_3;
            if (vector_63.m128_f32[0] > -0.1 && AS_FLOAT(atan2_approx_3 & 0x7FFFFFFF) < 0.5 && *(float *)&value_261 < 0.30000001 &&
                *(float *)&value_261 > -0.5) {
                vector_45.m128_i32[0] = 1148846080;
                vector_45.m128_i32[1] = 1148846080;
                vector_45.m128_i32[2] = 1148846080;
                vector_45.m128_i32[3] = 1148846080;
                vector_46 = (Vec128)0xBF19999A;
                amount_37 =
                    v_blendvps(vector_45, vector_67, v_cmpltss((Vec128)0x3FC00000u, (Vec128)current_vehicle_flight_timer)).m128_f32[0];
                vector_47 = (Vec128)0xBF19999A;
                vector_47.m128_f32[0] = -0.60000002 - amount_37;
                if ((float)((float)(*(float *)&wide_17 * -5.0) + 8.0) > amount_37 || vector_47.m128_f32[0] > amount_65) {
                    vector_46.m128_f32[0] = (float)(amount_37 * -0.5) + -0.60000002;
                    wide_17 = atan2_approx_3;
                    vector_67.m128_f32[0] = 1.0 - amount_33;
                    amount_86 = 1.0 - amount_83;
                    vector_48 = vector_46;
                    vector_48.m128_i32[0] = minf(vector_46.m128_f32[0], amount_65);
                    amount_85 = v_blendvps(vector_48, vector_47, v_cmpltss((Vec128)LOW32(amount_65), vector_47)).m128_f32[0] - amount_65;
                    *(double *)vector_48.m128_u64 = AS(double, ((vec_f4 (*)())clamp_symmetric)(text_7, text_6, value_121, amount_72 * 8.0));
                    amount_32 = amount_86;
                    amount_34 = vector_67.m128_f32[0];
                    LOW32(atan2_approx_3) = wide_17;
                    amount_36 = *(float *)&value_261;
                    amount_85 = (float)(amount_85 * vector_48.m128_f32[0]) + amount_65;
                    model_hash_3.m256_f32[2] = amount_85;
                    amount_35 = 2.5;
                }
            }
        } else {
            amount_36 = *(float *)&value_261;
            ground_height_2 = ground_height_3;
        }
        amount_38 = amount_32 * 2.5;
        amount_39 = amount_36 + 0.69999999;
        amount_40 = amount_34 * amount_35;
        if (vector_68.m128_f32[0] >= 0.30000001 && (amount_34 >= 0.69999999 || amount_87 >= 0.0)) {
            *(float *)&wide_17 = amount_36 + 0.69999999;
            clamp_symmetric_3 =
                AS(double, ((vec_f4 (*)())clamp_symmetric)(text_7, text_6, value_121,
                                                           (float)((float)(amount_77 * 1.1) - *(float *)&atan2_approx_3) * 5.0));
            amount_39 = *(float *)&wide_17;
            amount_38 = amount_32 * 2.5;
            amount_36 = *(float *)&value_261;
        } else {
            *(float *)&clamp_symmetric_3 = amount_77 * 2.5;
        }
        amount_67 = *(float *)&clamp_symmetric_3;
        amount_78 = amount_36 * amount_40;
        amount_70 = amount_38 * amount_39;
        clamp_symmetric_4 = AS(double, ((vec_f4 (*)())clamp_symmetric)(text_7, text_6, value_121, vector_70.m128_f32[0] * 0.5));
        amount_41 = (float)(*(float *)&clamp_symmetric_4 * 0.69999999) + 0.30000001;
        amount_42 = (float)(AS_FLOAT(v_cmpltss((Vec128)0x3F800000u, vector_70).m128_u32[0] & AS_UINT32(vector_70.m128_f32[0] + -1.0)) *
                            -0.60000002) +
                    (float)(*(float *)&value_261 + -0.40000001);
        amount_43 = (float)(vector_63.m128_f32[0] * 1.3) * amount_41;
        if (amount_42 <= 0.0) {
            vector_49 = vector_65;
            amount_44 = *(float *)&wide_15;
        } else {
            vector_49 = vector_65;
            amount_44 = *(float *)&wide_15;
            if (amount_87 > 0.0) {
                amount_45 = amount_78;
                amount_46 = amount_67;
                if (amount_43 > 0.0)
                    amount_43 = (float)(amount_42 * -5.0) + amount_43;
            LABEL_447:
                *(float *)&value_122 = (float)-(float)(amount_45 * amount_83) - amount_70;
                for (jj = 24; jj != 27; ++jj)
                    *(float *)&buffer_1[jj] =
                        (float)(amount_41 * (float)((float)(0.60000002 * *(float *)(entity_8 + 4 * jj)) * (float)value_120)) +
                        (float)((float)(amount_43 * *(float *)(entity_8 + 4 * jj - 32)) +
                                (float)(amount_41 * (float)(amount_46 * *(float *)(entity_8 + 4 * jj - 16))));
                if (vector_68.m128_f32[0] > 0.050000001) {
                    vector_50 = vector_69;
                    vector_50.m128_i32[1] = wide_19 ^ vector_66.m128_i32[0];
                    vector_51.m128_i32[0] = vector_68.m128_i32[0];
                    vector_51.m128_i32[1] = vector_68.m128_i32[0];
                    vector_51.m128_i32[2] = vector_68.m128_i32[0];
                    vector_51.m128_i32[3] = vector_68.m128_i32[0];
                    vector_52 = v_divps(vector_50, vector_51);
                    vector_51.m128_i32[0] = value_122;
                    vector_51.m128_i32[1] = value_122;
                    vector_51.m128_i32[2] = value_122;
                    vector_51.m128_i32[3] = value_122;
                    *(uint64 *)tracked_entity_slot.m256_f32 =
                        v_fmadd213ps(vector_51, vector_52, (Vec128) * (uint64 *)tracked_entity_slot.m256_f32).m128_u64[0];
                }
                amount_79 = (float)(amount_83 *
                                    (float)((float)((float)(11.0 / maxf(*(float *)&pointer_13, 10.0)) + 0.60000002) * *(float *)&wide_20)) +
                            tracked_entity_slot.m256_f32[2];
                tracked_entity_slot.m256_f32[2] = amount_79;
                vector_53 = vector_49;
                vector_53.m128_f32[0] = vector_49.m128_f32[0] * 10.0;
                vector_2.m128_u64[0] = 0;
                vector_1 = v_cmpltss(vector_49, (Vec128)0);
                value_123 = (int)(float)(amount_44 * 10.0);
                int_2ffaf0 = amount_83 < 1.0;
                int_2ffae8 = (int)v_andnps(vector_1, vector_53).m128_f32[0];
                if (amount_44 < 0.0)
                    value_123 = 0;
                int_2ffaec = ground_height_2 == 0 ? -1 : value_123;
                value_124 = AT(uint8, entity_8, 250);
                if (value_124 != 2 && value_124 != 7 && ((uint8)value_262 > 2u || AT(char, wide_16, 1032) >= 0))
                    goto LABEL_479;
                value_125 = AT(uint64, entity_8, 56);
                is_valid_3 = (uint32)is_valid_pointer(value_125) ? *(float **)(value_125 + 8) : 0LL;
                entity_component_2 = (float *)find_entity_component_by_type(entity_8, GAME_A6B27F0);
                if (((uint8)is_valid_pointer(is_valid_3) & (entity_component_2 != 0)) != 1)
                    goto LABEL_479;
                wide_4 = LOW32(tracked_entity_slot.m256_f32[1]);
                wide_5 = LOW32(tracked_entity_slot.m256_f32[1]);
                *(float *)&wide_5 = (float)(amount_79 * AT(float, entity_8, 72)) +
                                    (float)((float)(tracked_entity_slot.m256_f32[0] * AT(float, entity_8, 64)) +
                                            (float)(tracked_entity_slot.m256_f32[1] * AT(float, entity_8, 68)));
                wide_15 = wide_5;
                vector_2 = (Vec128)LOW32(tracked_entity_slot.m256_f32[1]);
                wide_6 = AT(uint32, entity_8, 104);
                vector_2.m128_f32[0] = (float)(amount_79 * AT(float, entity_8, 88)) +
                                       (float)((float)(tracked_entity_slot.m256_f32[0] * AT(float, entity_8, 80)) +
                                               (float)(tracked_entity_slot.m256_f32[1] * AT(float, entity_8, 84)));
                amount_68 = AT(float, entity_8, 104);
                *(float *)&wide_4 =
                    (float)(*(float *)&wide_6 * amount_79) + (float)((float)(tracked_entity_slot.m256_f32[0] * AT(float, entity_8, 96)) +
                                                                     (float)(tracked_entity_slot.m256_f32[1] * AT(float, entity_8, 100)));
                vector_63 = vector_2;
                wide_16 = wide_4;
                get_pitch_angle(entity_8 + 64, entity_8 + 96);
                wide_14 = wide_6;
                get_pitch_angle(entity_8 + 80, entity_8 + 96);
                if (AT(uint8, entity_8, 250) == 7) {
                    amount_69 = *(float *)&wide_6;
                    text_10 = game_A6A320(AT(uint32, entity_8, 156));
                    vector_1.m128_u64[0] = LOW32(amount_72);
                    if (!(uint32)is_valid_pointer(text_10))
                        goto LABEL_479;
                    wide_7 = AT(uint32, entity_8, 104);
                    amount_47 = (float)(amount_72 + AT(float, text_10, 2432)) * 0.0040000002;
                    *(float *)&pointer_13 = model_hash_3.m256_f32[1];
                    *(float *)&value_261 = model_hash_3.m256_f32[0];
                    amount_48 =
                        amount_47 * sqrtf((float)(amount_85 * amount_85) + (float)((float)(*(float *)&value_261 * *(float *)&value_261) +
                                                                                   (float)(*(float *)&pointer_13 * *(float *)&pointer_13)));
                    if (*(float *)&wide_7 <= 0.0 || AS_FLOAT(vector_63.m128_i32[0] & 0x7FFFFFFF) >= 1.55) {
                        entity_component = entity_component_2;
                        vector_65.m128_i32[0] = 0;
                        *(float *)&value_262 = entity_component_2[2];
                    } else {
                        entity_component = entity_component_2;
                        amount_49 = (float)((float)(amount_72 * 25.0) * entity_component_2[2]) * entity_component_2[10];
                        *(float *)&value_262 = entity_component_2[2];
                        vector_65.m128_f32[0] = amount_49 * *(float *)&wide_14;
                    }
                    amount_84 = *(float *)&wide_15 * 0.5;
                    clamp_symmetric_5 = AS(double, ((vec_f4 (*)())clamp_symmetric)(text_10, entity_8 + 96, value_126, amount_48));
                    vector_54 = (Vec128)LOW32(amount_69);
                    amount_53 = (float)(*(float *)&clamp_symmetric_5 * *(float *)&value_262) * entity_component[9];
                    vector_55 = (Vec128)(uint32)pointer_13;
                    vector_55.m128_f32[0] =
                        (float)(amount_85 * AT(float, entity_8, 88)) + (float)((float)(*(float *)&value_261 * AT(float, entity_8, 80)) +
                                                                               (float)(*(float *)&pointer_13 * AT(float, entity_8, 84)));
                    value_35 = vector_55.m128_f32[0] > 1.0;
                    wide_10 = *(uint128 *)&PUT_DOWN(v_cmpnless(vector_55, (Vec128)0x3F800000u)) & wide_16;
                    amount_52 = vector_63.m128_f32[0];
                    if (!value_35)
                        amount_52 = 0.0;
                    vector_54.m128_f32[0] = amount_84 - (float)(amount_53 * (float)(amount_69 + -0.25));
                    amount_50 = amount_72;
                    wide_8 = wide_14;
                    amount_51 = vector_65.m128_f32[0];
                } else {
                    amount_50 = amount_72;
                    amount_51 = 0.0;
                    if (amount_68 > 0.30000001) {
                        wide_8 = wide_6;
                        amount_52 = (float)(0.89999998 * vector_63.m128_f32[0]) - (float)((float)(amount_72 * 10.0) * *(float *)&wide_6);
                        vector_54 = (Vec128)wide_15;
                    } else {
                        vector_54 = (Vec128)wide_15;
                        wide_8 = wide_6;
                        amount_52 = 0.0;
                    }
                    vector_54.m128_f32[0] =
                        (float)(0.89999998 * vector_54.m128_f32[0]) + (float)((float)(amount_72 * 10.0) * *(float *)&wide_6);
                    wide_9 = wide_16;
                    *(float *)&wide_9 = *(float *)&wide_16 * 0.89999998;
                    wide_10 = *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0x3E99999Au, (Vec128)LOW32(amount_68))) & wide_9;
                }
                amount_54 = amount_51 + amount_52;
                value_127 = 0x7FFFFFFF;
                value_128 = 0x7FFFFFFF;
                vector_2.m128_i32[2] = 0x7FFFFFFF;
                vector_2.m128_i32[3] = 0x7FFFFFFF;
                vector_1.m128_u64[0] = 1071605491;
                value_129 = 0;
                vector_2.m128_u64[0] =
                    v_andnps(v_cmpltss((Vec128)0x3FDF66F3u, (Vec128)(wide_8 & *(uint128 *)&vector_2)), vector_54).m128_u64[0];
                while (value_129 != 3) {
                    vector_1.m128_i32[1] = DWORD1(wide_10);
                    vector_1.m128_f32[0] =
                        (float)((float)((float)((float)(*(float *)&wide_10 * *(float *)(entity_8 + 96 + 4 * value_129)) * is_valid_3[18]) +
                                        (float)((float)((float)(vector_2.m128_f32[0] * *(float *)(entity_8 + 96 + 4 * value_129 - 32)) *
                                                        is_valid_3[16]) +
                                                (float)((float)(amount_54 * *(float *)(entity_8 + 96 + 4 * value_129 - 16)) *
                                                        is_valid_3[17]))) /
                                amount_50) +
                        *(float *)(value_85 + 4 * value_129 + 1024);
                    *(uint32 *)(value_85 + 4 * value_129++ + 1024) = vector_1.m128_i32[0];
                }
            LABEL_479:
                call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, (int128 *)&vector_62, 4, (int64 *)&model_hash_3, 0, 0);
                call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, (int128 *)&vector_62, 4, (int64 *)&tracked_entity_slot, 0, 0);
                amount_80 = AT(float, entity_8, 104);
                read_stick_axis(BYTE2(vehicle_stick_raw_value));
                vector_3.m128_u64[0] = 0;
                if (amount_80 != 0.0 ||
                    (read_stick_axis(HIGH8(vehicle_stick_raw_value)), vector_2 = AS(Vec128, 0u), (pressed_pad_buttons & 4) != 0)) {
                    vehicle_effect_timer = 0;
                } else {
                    vector_3.m128_u64[0] = 1065353216;
                    *(float *)&vehicle_effect_timer = amount_72 + *(float *)&vehicle_effect_timer;
                    if (*(float *)&vehicle_effect_timer >= 1.0) {
                        vector_3.m128_i32[0] = 0x7FFFFFFF;
                        vector_3.m128_i32[1] = 0x7FFFFFFF;
                        if (AS_FLOAT(AT(uint32, entity_8, 88) & 0x7FFFFFFF) <= 0.94999999) {
                            value_130 = -1082130432;
                            value_131 = -1082130432;
                            vector_3.m128_i32[2] = -1082130432;
                            vector_3.m128_i32[3] = -1082130432;
                            vector_56.m128_i32[0] = 1065353216;
                            vector_56.m128_i32[1] = 1065353216;
                            vector_56.m128_i32[2] = 1065353216;
                            vector_56.m128_i32[3] = 1065353216;
                            *(uint64 *)&vector_71.m256_f32[4] = 0;
                            vector_61 = v_blendvps(vector_56, vector_3, v_cmpltss((Vec128)LOW32(amount_80), (Vec128)0LL));
                            *(uint128 *)vector_71.m256_f32 = vehicles_block_2c0e40;
                            memset(model_hash_5, 0, 32);
                            call_native_guarded(NATIVE_GET_GAMEPLAY_CAM_ROT, &vector_71, 1u, model_hash_5);
                            amount_81 = *(float *)&model_hash_5[8];
                            vector_57 = vector_61;
                            vector_57.m128_f32[0] =
                                AS(float, ((vec_f4 (*)())atan2_approx)(vector_61.m128_f32[0] *
                                                                       AS_FLOAT(AT(uint32, entity_8, 80) ^ vector_66.m128_i32[0])) -
                                              amount_81);
                            vector_1.m128_i32[0] = -1060565029;
                            vector_1.m128_i32[1] = -1060565029;
                            vector_1.m128_i32[2] = -1060565029;
                            vector_1.m128_i32[3] = -1060565029;
                            vector_2 = v_cmpltss((Vec128)0x40490FDBu, vector_57);
                            vector_61.m128_f32[0] =
                                vector_57.m128_f32[0] +
                                v_blendvps((Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_57, (Vec128)0xC0490FDB)) & 0x40C90FDB), vector_1,
                                           vector_2)
                                    .m128_f32[0];
                            *(double *)vector_57.m128_u64 =
                                AS(double,
                                   ((vec_f4 (*)())clamp_symmetric)(NATIVE_GET_GAMEPLAY_CAM_ROT, &vector_71, value_132, amount_72 * 3.0));
                            vector_3.m128_u64[0] = vector_61.m128_u32[0];
                            *(uint128 *)vector_71.m256_f32 = AS_UINT32((float)(vector_61.m128_f32[0] * vector_57.m128_f32[0]) + amount_81);
                            *(uint64 *)&vector_71.m256_f32[4] = 1;
                            call_native_guarded(NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING, &vector_71, 3u, model_hash_5);
                        }
                    }
                }
                goto LABEL_485;
            }
        }
        amount_45 = amount_78;
        amount_46 = amount_67;
        goto LABEL_447;
    }
    current_pressed_pad_buttons = 0;
    *(uint128 *)model_hash_5 = *(uint128 *)vector_62.m256_f32;
    *(uint128 *)&model_hash_5[16] = 1u;
    memset(&vector_71, 0, sizeof(vector_71));
    if (!is_menu_open)
        current_pressed_pad_buttons = (uint32)pressed_pad_buttons;
    vector_5.m128i_i32[0] = 0;
    *(float *)&value_86 = 0.0;
    if ((current_pressed_pad_buttons & 0x800) != 0)
        *(float *)&value_86 = 1.0;
    amount_75 = *(float *)&value_86;
    *(float *)&value_87 = 0.0;
    if ((current_pressed_pad_buttons & 0x400) != 0)
        *(float *)&value_87 = 1.0;
    amount_82 = *(float *)&value_87;
    vector_6.m128_u64[0] = 0;
    if ((current_pressed_pad_buttons & 0x200) != 0)
        vector_6.m128_u64[0] = 1065353216;
    if ((current_pressed_pad_buttons & 0x100) != 0)
        vector_5.m128i_i32[0] = 1065353216;
    vector_7 = AS(Vec128, 0u);
    LOW32(wide_16) = vector_6.m128_i32[0];
    LOW32(wide_15) = vector_5.m128i_i32[0];
    if (!is_menu_open) {
        vector_8.m128i_i32[1] = 128;
        vector_8.m128i_i32[2] = 128;
        vector_8.m128i_i32[3] = 128;
        vector_5.m128i_i32[0] = 128;
        vector_5.m128i_i32[2] = 128;
        vector_5.m128i_i32[3] = 128;
        vector_6.m128_i32[0] = 1123942400;
        vector_6.m128_i32[1] = 1123942400;
        vector_6.m128_i32[2] = 1123942400;
        vector_6.m128_i32[3] = 1123942400;
        vector_8.m128i_i32[0] = (uint8)left_stick_x;
        vector_5.m128i_i32[1] = (uint8)left_stick_y;
        vector_7 = v_divps(v_cvtdq2ps((Vec128)v_psubd(vector_8, vector_5)), vector_6);
    }
    vector_60 = vector_7;
    frame_time_seconds_3 = AS(double, ((vec_f4 (*)())get_frame_time_seconds)(vector_7.m128_f32[0], *(float *)vector_5.m128i_i32,
                                                                             *(double *)vector_6.m128_u64, *(double *)vector_1.m128_u64));
    vector_9.m128_i32[0] = 0x7FFFFFFF;
    vector_9.m128_i32[1] = 0x7FFFFFFF;
    vector_9.m128_i32[2] = 0x7FFFFFFF;
    vector_9.m128_i32[3] = 0x7FFFFFFF;
    vector_1.m128_u64[0] = 0;
    vector_2 = (Vec128)(*(uint128 *)&vector_60 & *(uint128 *)&vector_9);
    vector_9.m128_i32[0] = 1039516303;
    vector_9.m128_i32[1] = 1039516303;
    vector_9.m128_i32[2] = 1039516303;
    vector_9.m128_i32[3] = 1039516303;
    vector_10 = v_cmpltps(vector_2, vector_9);
    vector_2.m128_u64[0] = 0;
    value_88 = mm_movemask_pd((Vec128)v_shufps(vector_10, vector_10, 80));
    if ((value_88 & 1) == 0)
        vector_1.m128_u64[0] = vector_60.m128_u64[0];
    if ((value_88 & 2) == 0) {
        LOW32(value_89) = vector_60.m128_i32[1];
        HIGH32(value_89) = vector_60.m128_i32[1];
        vector_2.m128_u64[0] = value_89;
    }
    amount_9 = *(float *)&vehicle_flight_throttle_value;
    value_90 = vehicles_int_2ffad8;
    if ((current_pressed_pad_buttons & 0x800) != 0 && !vehicles_int_2ffad4) {
        amount_9 = 0.0;
        value_90 = *(float *)&vehicle_flight_throttle_value < 0.34999999 && vehicle_drive_time_mode != 0 && vehicles_int_2ffad8 == 0;
        vehicles_int_2ffad8 = (uint8)value_90;
    }
    vector_3.m128_i32[1] = HIGH32(frame_time_seconds_3);
    vector_3.m128_f32[0] = *(float *)&frame_time_seconds_3 + amount_9;
    amount_10 = 0.0;
    vehicles_int_2ffad4 = (uint16)(current_pressed_pad_buttons & 0x800) >> 11;
    vehicle_flight_throttle_value = vector_3.m128_i32[0];
    if ((current_pressed_pad_buttons & 0x400) != 0)
        amount_10 = -1.0;
    vector_63.m128_u64[0] = current_pressed_pad_buttons;
    if (!value_90) {
        vector_3.m128_u64[0] = LOW32(amount_75);
        amount_10 = amount_75 - amount_82;
    }
    if (vehicle_drive_time_mode || (vector_3.m128_u64[0] = 0, amount_10 > 0.0)) {
        amount_76 = amount_10;
        vector_66.m128_i32[0] = vector_1.m128_i32[0];
        value_256 = vector_2.m128_u64[0];
        call_native_guarded(NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND, model_hash_5, 3u, &vector_71);
        *(uint64 *)&model_hash_5[16] = 0;
        amount_71 = vector_71.m256_f32[0];
        call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, model_hash_5, 3u, &vector_71);
        value_91 = *(uint64 *)vector_71.m256_f32;
        *(uint128 *)model_hash_3.m256_f32 = *(uint128 *)vector_71.m256_f32;
        amount_11 = vector_71.m256_f32[2];
        if (vehicle_drive_time_mode) {
            amount_12 = amount_76;
            amount_13 = *(float *)&frame_time_seconds_3;
            if (amount_76 <= 0.0 && amount_71 < 0.80000001 && vector_71.m256_f32[2] < 0.5) {
                vehicles_int_2ffad8 = 0;
                vehicle_drive_time_mode = 0;
                apply_native_to_entity(&vector_62);
                write_log_line("vfly landed: height %d cm", (int)(float)(amount_71 * 100.0));
                goto LABEL_486;
            }
        LABEL_324:
            vector_13 = (Vec128)(uint32)wide_16;
            AT(uint32, value_85, 1080) = 0;
            vector_14 = vector_13;
            vector_14.m128_f32[0] = vector_13.m128_f32[0] - *(float *)&wide_15;
            vector_15 = (Vec128)AT(uint64, entity_8, 80);
            vector_16.m128_i32[0] = HIGH32(AT(uint64, entity_8, 80));
            if (vector_14.m128_f32[0] <= 0.0) {
                if (vector_14.m128_f32[0] >= 0.0) {
                    for (kk = 0; kk != 2; ++kk)
                        model_hash_3.m256_f32[kk] =
                            (float)(amount_13 * (float)(model_hash_3.m256_f32[kk] * -0.25)) + model_hash_3.m256_f32[kk];
                } else {
                    vector_17.m128_i32[0] = 0x80000000;
                    vector_17.m128_i32[1] = 0x80000000;
                    vector_17.m128_i32[2] = 0x80000000;
                    vector_17.m128_i32[3] = 0x80000000;
                    value_107 = 0;
                    vector_16.m128_i32[3] = (uint128)AT(uint64, entity_8, 80) >> 96;
                    vector_16.m128_i32[2] = vector_16.m128_i32[3];
                    vector_16.m128_i32[1] = HIGH32(AT(uint64, entity_8, 80));
                    vector_18 = vector_16;
                    vector_18.m128_f32[0] =
                        (float)(amount_11 * AT(float, entity_8, 88)) + (float)((float)(vector_15.m128_f32[0] * *(float *)&value_91) +
                                                                               (float)(vector_16.m128_f32[0] * *((float *)&value_91 + 1)));
                    vector_19.m128_i32[0] = -1061158912;
                    vector_19.m128_i32[1] = -1061158912;
                    vector_19.m128_i32[2] = -1061158912;
                    vector_19.m128_i32[3] = -1061158912;
                    vector_20 = v_blendvps(vector_17, vector_19, v_cmpltss((Vec128)0xC1400000, vector_18));
                    vector_17.m128_i32[0] = -1046478848;
                    vector_17.m128_i32[1] = -1046478848;
                    vector_17.m128_i32[2] = -1046478848;
                    vector_17.m128_i32[3] = -1046478848;
                    LOW32(amount_16) = v_blendvps(vector_20, vector_17, v_cmpltss((Vec128)0x3F800000u, vector_18)).m128_u32[0];
                    while (value_107 != 3) {
                        model_hash_3.m256_f32[value_107] =
                            (float)(amount_13 * (float)(amount_16 * *(float *)(entity_8 + 4 * value_107 + 80))) +
                            model_hash_3.m256_f32[value_107];
                        ++value_107;
                    }
                }
            } else {
                for (mm = 0; mm != 3; ++mm)
                    model_hash_3.m256_f32[mm] =
                        (float)(amount_13 * (float)(14.0 * *(float *)(entity_8 + 4 * mm + 80))) + model_hash_3.m256_f32[mm];
            }
            amount_17 = (float)(amount_13 * (float)(amount_12 * 12.0)) + model_hash_3.m256_f32[2];
            model_hash_3.m256_f32[2] = amount_17;
            if (vehicles_int_2ffad8 && amount_12 == 0.0) {
                amount_17 = (float)((float)(-4.0 - amount_17) * minf(1.0, amount_13 + amount_13)) + amount_17;
                goto LABEL_388;
            }
            if (amount_12 == 0.0) {
                vector_21.m128_i32[0] = -1090519040;
                vector_21.m128_i32[1] = -1090519040;
                vector_21.m128_i32[2] = -1090519040;
                vector_21.m128_i32[3] = -1090519040;
                vector_22.m128_i32[0] = -1077936128;
                vector_22.m128_i32[1] = -1077936128;
                vector_22.m128_i32[2] = -1077936128;
                vector_22.m128_i32[3] = -1077936128;
                amount_17 = (float)(amount_13 *
                                    (float)(v_blendvps(vector_22, vector_21, v_cmpneqss(vector_14, (Vec128)0LL)).m128_f32[0] * amount_17)) +
                            amount_17;
            LABEL_388:
                model_hash_3.m256_f32[2] = amount_17;
            }
            amount_18 =
                sqrtf((float)(vector_15.m128_f32[0] * vector_15.m128_f32[0]) + (float)(vector_16.m128_f32[0] * vector_16.m128_f32[0]));
            vector_23.m128_f32[0] = amount_18;
            vector_24 = (Vec128) * (uint64 *)model_hash_3.m256_f32;
            if (amount_18 > 0.1) {
                vector_23.m128_f32[1] = amount_18;
                vector_23.m128_f32[2] = amount_18;
                vector_23.m128_f32[3] = amount_18;
                vector_25 = v_divps(vector_15, vector_23);
                vector_26.m128_f32[1] = (float)(model_hash_3.m256_f32[0] * vector_25.m128_f32[0]) +
                                        AS_FLOAT(v_mulps(vector_25, (Vec128) * (uint64 *)&model_hash_3).m128_i32[1]);
                vector_26.m128_f32[0] = vector_26.m128_f32[1];
                vector_26.m128_i32[2] = vector_26.m128_i32[1];
                vector_26.m128_i32[3] = vector_26.m128_i32[1];
                vector_27 = v_fnmadd213ps(vector_26, vector_25, (Vec128) * (uint64 *)model_hash_3.m256_f32);
                vector_25.m128_i32[0] = minf(1.0, amount_13 * 2.5);
                vector_25.m128_i32[1] = vector_25.m128_i32[0];
                vector_25.m128_i32[2] = vector_25.m128_i32[0];
                vector_25.m128_i32[3] = vector_25.m128_i32[0];
                vector_24 = v_fnmadd231ps((Vec128) * (uint64 *)model_hash_3.m256_f32, vector_27, vector_25);
                *(uint64 *)model_hash_3.m256_f32 = vector_24.m128_u64[0];
            }
            amount_19 = sqrtf((float)(amount_17 * amount_17) + (float)((float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) +
                                                                       AS_FLOAT(v_mulps(vector_24, vector_24).m128_i32[1])));
            amount_20 = (float)int_2cb888 / 3.5999999;
            if (amount_19 > amount_20 && amount_19 > 0.0099999998) {
                for (nn = 0; nn != 3; ++nn)
                    model_hash_3.m256_f32[nn] = (float)(amount_20 / amount_19) * model_hash_3.m256_f32[nn];
            }
            model_hash_3.m256_f32[3] = 0.0;
            *(float *)&wide_15 = amount_20;
            amount_21 = model_hash_3.m256_f32[2];
            *(uint128 *)&model_hash_5[16] = *(uint128 *)model_hash_3.m256_f32;
            call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, model_hash_5, 4u, &vector_71);
            value_114 = AT(uint32, entity_8, 88);
            amount_66 = AT(float, entity_8, 88);
            LOW32(wide_16) = AT(uint32, entity_8, 72);
            vector_28.m128_f32[0] = (float)((float)(-0.34999999 * *(float *)&value_256) - *(float *)&value_114) * 3.0;
            vector_29.m128_f32[0] = (float)((float)(vector_66.m128_f32[0] * 0.44999999) + *(float *)&wide_16) * 3.0;
            vector_29.m128_f32[1] = vector_29.m128_f32[0];
            vector_29.m128_f32[2] = vector_29.m128_f32[0];
            vector_29.m128_f32[3] = vector_29.m128_f32[0];
            vector_28.m128_i32[1] = vector_28.m128_i32[0];
            vector_28.m128_f32[2] = vector_28.m128_f32[0];
            vector_28.m128_f32[3] = vector_28.m128_f32[0];
            vector_2.m128_i32[1] = HIGH32(value_114);
            vector_2.m128_f32[0] =
                (float)((float)(*(float *)&wide_16 * vector_28.m128_f32[0]) + (float)(*(float *)&value_114 * vector_29.m128_f32[0])) +
                (float)(vector_66.m128_f32[0] * -1.3);
            vector_3 = v_mulps((Vec128)AT(uint64, entity_8, 80), vector_29);
            *(uint64 *)&model_hash_5[16] = v_fmadd213ps(vector_28, (Vec128)AT(uint64, entity_8, 64), vector_3).m128_u64[0];
            *(float *)&model_hash_5[24] =
                (float)((float)(*(float *)&wide_16 * vector_28.m128_f32[0]) +
                        (float)(*(float *)&value_114 *
                                (float)((float)((float)(vector_66.m128_f32[0] * 0.44999999) + *(float *)&wide_16) * 3.0))) +
                (float)(vector_66.m128_f32[0] * -1.3);
            *(uint32 *)&model_hash_5[28] = 0;
            call_native_guarded(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, model_hash_5, 4u, &vector_71);
            vector_1.m128_u64[0] = value_256;
            if ((uint32)(menu_frame_counter - vehicle_flight_started_at) >= 0x1E) {
                vector_2.m128_u64[0] = 1120403456;
                vehicle_flight_started_at = menu_frame_counter;
                vector_3.m128_i32[1] = HIGH32(value_256);
                vector_3.m128_f32[0] = *(float *)&value_256 * 100.0;
                write_log_line("vfly air speed %d cm/s max %d h %d vz %d pitch %d roll %d stick %d,%d btn %x",
                               (int)(float)(100.0 * amount_19), (int)(float)(100.0 * *(float *)&wide_15), (int)(float)(100.0 * amount_71),
                               (int)(float)(amount_21 * 100.0), (int)(float)(100.0 * amount_66), (int)(float)(*(float *)&wide_16 * -100.0),
                               (int)(float)(vector_66.m128_f32[0] * 100.0), (int)(float)(*(float *)&value_256 * 100.0),
                               vector_63.m128_i16[0] & 0xF00);
            }
        } else if (amount_76 > 0.0) {
            vehicle_drive_time_mode = 1;
            vector_65.m128_i32[0] = LOW32(vector_71.m256_f32[2]);
            write_log_line("vfly lift off: height %d cm", (int)(float)(amount_71 * 100.0));
            amount_11 = vector_65.m128_f32[0];
            amount_12 = amount_76;
            amount_13 = *(float *)&frame_time_seconds_3;
            goto LABEL_324;
        }
    }
LABEL_486:
    entity_11 = get_entity_from_handle(&vector_62);
    if ((vehicles_int_2f6478 || vehicles_int_2f647c) && !integrity_block_frame)
        vehicle_model_instance = get_vehicle_model_instance(entity_11);
    else
        vehicle_model_instance = 0;
    if (vehicle_tuning_target_entity) {
        if (vehicle_model_instance != vehicle_tuning_target_entity || *(uint64 *)vector_62.m256_f32 != (uint64)vehicle_last_update_entity ||
            (value_133 = vehicle_model_instance, *(uint64 *)&vector_62.m256_f32[2] != *((uint64 *)&vehicle_last_update_entity + 1))) {
            entity_12 = get_entity_from_handle(&vehicle_last_update_entity);
            vehicle_model_instance_2 = get_vehicle_model_instance(entity_12);
            if (vehicle_model_instance_2 == vehicle_tuning_target_entity) {
                amount_55 = *(float *)&vehicle_tuning_original_value;
                if (AT(float, vehicle_model_instance_2, 100) == 1000.0)
                    AT(uint32, vehicle_model_instance_2, 100) = vehicle_tuning_original_value;
            } else {
                amount_55 = *(float *)&vehicle_tuning_original_value;
            }
            value_133 = 0;
            write_log_line("speed cap back: %d m/s", (int)amount_55);
            vehicle_tuning_target_entity = 0;
        }
    } else {
        value_133 = 0;
    }
    if (vehicle_model_instance) {
        amount_56 = AT(float, vehicle_model_instance, 100);
        vector_3.m128_u64[0] = 1120403456;
        if (amount_56 >= 100.0 && amount_56 <= 300.0) {
            if (!value_133 || (uint32)(menu_frame_counter - vehicles_int_2ffb20) >= 0x12C) {
                vehicles_int_2ffb20 = menu_frame_counter;
                write_log_line("speed cap lifted: was %d m/s", (int)amount_56);
                if (!vehicle_tuning_target_entity) {
                    vehicle_tuning_target_entity = vehicle_model_instance;
                    vector_3.m128_u64[0] = *(uint64 *)vector_62.m256_f32;
                    vehicle_tuning_original_value = AT(uint32, vehicle_model_instance, 100);
                    vehicle_last_update_entity = *(uint128 *)vector_62.m256_f32;
                }
            }
            AT(uint32, vehicle_model_instance, 100) = 1148846080;
        }
    }
    *(uint128 *)vector_71.m256_f32 = *(uint128 *)vector_62.m256_f32;
    *(uint64 *)&frame_time_seconds_5 = 0;
    *(uint64 *)&vector_71.m256_f32[4] = 1;
    memset(model_hash_5, 0, 32);
    entity_13 = get_entity_from_handle(&vector_62);
    if (entity_13)
        value_134 = AT(uint64, entity_13, 32);
    else
        value_134 = 0;
    if (!vehicles_int_2f647c && vehicles_int_2f6480 && (uint32)is_valid_pointer(value_134) &&
        AT(uint64, value_134, 96) == 0x8EA8FC103C513F9ALL)
        value_135 = vehicles_data_2402b0[vehicles_int_2f6480];
    else
        value_135 = vehicles_int_2f647c;
    if (value_135) {
        if (!is_menu_open && !is_game_input_blocked) {
            if (_bittest(&pressed_pad_buttons, 9u)) {
                if (!vehicle_drive_time_mode) {
                    if (get_entity_from_handle(&vector_62)) {
                        call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &vector_71, 3u, model_hash_5);
                        *(uint64 *)&frame_time_seconds_5 = *(uint32 *)&model_hash_5[4];
                        *(float *)&frame_time_seconds_5 = *(float *)&model_hash_5[4] * 3.5999999;
                        vector_3.m128_i32[1] = HIGH32(value_1);
                        vector_3.m128_f32[0] = (float)value_135;
                        if ((float)value_135 > (float)(*(float *)&model_hash_5[4] * 3.5999999)) {
                            value_174 = vehicles_int_2f647c == 0;
                            *(double *)&frame_time_seconds_5 = AS(
                                double, ((vec_f4 (*)())get_frame_time_seconds)(*(float *)&frame_time_seconds_5, vector_3.m128_f32[0],
                                                                               *(double *)vector_2.m128_u64, *(double *)vector_1.m128_u64));
                            *(float *)&frame_time_seconds_5 = *(float *)&frame_time_seconds_5 * vehicles_data_244218[value_174];
                            boost_vehicle_forward(&vector_62, AS(vec_f4, *(float *)&frame_time_seconds_5));
                        }
                    }
                }
            }
        }
    }
    entity_35 = get_entity_from_handle(&vector_62);
    if (entity_35) {
        current_vehicle_record_pointer = vehicle_record_pointer;
        if (*(uint128 *)vector_62.m256_f32 != *(uint128 *)vehicle_record_pointer) {
            *(uint64 *)vehicle_record_pointer = *(uint64 *)vector_62.m256_f32;
            AT(uint64, current_vehicle_record_pointer, 8) = *(uint64 *)&vector_62.m256_f32[2];
            AT(uint32, current_vehicle_record_pointer, 236) = 0;
            for (i1 = 0; i1 != 27; ++i1) {
                vehicle_slider_values[i1] = 0.0;
                *(uint32 *)(current_vehicle_record_pointer + i1 * 4 + 240) = 0;
            }
            ++game_native_call_count;
            entity_14 = get_entity_from_handle(&vector_62);
            write_log_line("stance: new car %x, sliders 0", entity_14);
            goto LABEL_543;
        }
        value_136 = HIGH32(spawned_vehicle_setup_state);
        if (HIGH32(spawned_vehicle_setup_state) && is_same_handle(&spawned_vehicle_handle, &vector_62)) {
            if (integrity_block_frame || (AT(uint8, current_vehicle_record_pointer, 237) & 2) != 0 || vehicles_int_2f6424 != 0 ||
                (uint32)(menu_frame_counter - value_136) >= 0xB5) {
                HIGH32(spawned_vehicle_setup_state) = 0;
            } else if ((uint32)(menu_frame_counter - value_136) >= 8 && (((uint8)menu_frame_counter - (uint8)value_136) & 3) == 0) {
                vehicle_recipe_value_6 = get_vehicle_recipe_value(&vector_62, 0x39D5E253u);
                current_vehicle_record_pointer = vehicle_record_pointer;
                if (vehicle_recipe_value_6 == -173458639) {
                    AT(uint32, vehicle_record_pointer, 52) = spawned_vehicle_setup_state;
                    AT(uint8, current_vehicle_record_pointer, 237) |= 2u;
                    vehicles_int_2f6424 = 13;
                    AT(uint32, current_vehicle_record_pointer, 276) = 13;
                    AT(uint32, current_vehicle_record_pointer, 232) = menu_frame_counter + 60;
                    HIGH32(spawned_vehicle_setup_state) = 0;
                    ++game_native_call_count;
                }
            }
        }
        value_137 = AT(uint32, current_vehicle_record_pointer, 232);
        if (value_137 && value_137 - menu_frame_counter > 0 && !(menu_frame_counter % 0xAu)) {
            *(uint128 *)vector_71.m256_f32 = *(uint128 *)vector_62.m256_f32;
            *(uint64 *)&frame_time_seconds_5 = 0;
            memset(model_hash_5, 0, 32);
            call_native_guarded(NATIVE_ACTIVATE_PHYSICS, &vector_71, 2u, model_hash_5);
            current_vehicle_record_pointer = vehicle_record_pointer;
        }
        value_138 = 0;
        for (i2 = 0;; i2 += 4LL) {
            if (i2 == 108)
                goto LABEL_543;
            value_139 = LOW32(vehicle_slider_values[i2 / 4]);
            if (value_139 != *(uint32 *)(current_vehicle_record_pointer + i2 + 240) &&
                (uint32)(menu_frame_counter - *(uint32 *)(current_vehicle_record_pointer + i2 + 124)) >= 8) {
                value_249 = LOW32(vehicle_slider_values[i2 / 4]);
                value_140 = value_138 < 0x14;
                value_141 = value_139 != 0;
                if (!value_139 || value_138 > 0x13)
                    goto LABEL_651;
                if (build_mod_part_key(model_hash_5, value_138, value_139))
                    break;
            }
            ++value_138;
        }
        value_141 = 1;
        value_140 = 1;
    LABEL_651:
        value_259 = vehicles_data_2c0e60[i2 / 4];
        vehicle_recipe_value = get_vehicle_recipe_value(&vector_62, value_259);
        current_vehicle_record_pointer_2 = vehicle_record_pointer;
        vehicle_recipe_value_2 = vehicle_recipe_value;
        value_171 = AT(uint32, vehicle_record_pointer, 236);
        if (!_bittest(&value_171, value_138)) {
            *(uint32 *)(vehicle_record_pointer + i2 + 16) = vehicle_recipe_value_2;
            AT(uint32, current_vehicle_record_pointer_2, 236) |= 1 << value_138;
        }
        if (value_140) {
            if (value_141) {
                vehicle_recipe_value_3 = vehicle_recipe_value_2;
                joaat_hash = update_joaat_hash(0, model_hash_5);
                LOW32(amount_57) = finish_joaat_hash(joaat_hash);
                vehicle_recipe_value_2 = vehicle_recipe_value_3;
                amount_58 = amount_57;
            } else {
                amount_58 = *(float *)(current_vehicle_record_pointer_2 + i2 + 16);
            }
            value_173 = value_249;
            vector_71.m256_f32[0] = amount_58;
        LABEL_663:
            if (value_138 < 0x12 || amount_58 == 0.0 || LOW32(amount_58) == vehicle_recipe_value_2 ||
                (value_175 = vehicle_recipe_value_2, (vehicle_model_info = find_vehicle_model_info(LOW32(amount_58))) != 0) &&
                    AT(uint8, vehicle_model_info, 25) == 1 &&
                    (value_176 = get_model_info_type_hash(vehicle_model_info), vehicle_recipe_value_2 = value_175,
                     value_176 == value_259)) {
                vehicle_recipe_value_5 = vehicle_recipe_value_2;
                value_177 = LOW32(amount_58);
                if (LOW32(amount_58) != vehicle_recipe_value_2) {
                    if (vehicle_recipe_value_2) {
                        call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, (int128 *)&vector_62, 3, vehicle_recipe_value_2, 0, 0);
                        value_177 = LOW32(amount_58);
                    }
                    if (amount_58 != 0.0) {
                        value_178 = value_177;
                        call_native_int(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, (int128 *)&vector_62, 3, value_177, 0, 0);
                        LOW32(value_177) = value_178;
                    }
                }
                write_log_line("stance %d %d: %x -> %x", value_138, value_173, vehicle_recipe_value_5, value_177);
                current_vehicle_record_pointer_3 = vehicle_record_pointer;
                *(uint32 *)(vehicle_record_pointer + i2 + 240) = value_173;
                *(uint32 *)(current_vehicle_record_pointer_3 + i2 + 124) = menu_frame_counter;
                AT(uint32, current_vehicle_record_pointer_3, 232) = menu_frame_counter + 60;
                goto LABEL_543;
            }
            text_16 = "Vehicle part unavailable";
            amount_59 = *(float *)(vehicle_record_pointer + i2 + 240);
        } else {
            value_172 = *(uint32 *)(current_vehicle_record_pointer_2 + i2 + 16);
            vehicle_recipe_value_4 = vehicle_recipe_value_2;
            vehicle_kind_2 = get_vehicle_kind(entity_35);
            if ((uint32)get_mod_choice_value(value_138, value_249, value_172, vehicle_kind_2, &vector_71)) {
                amount_58 = vector_71.m256_f32[0];
                value_173 = value_249;
                vehicle_recipe_value_2 = vehicle_recipe_value_4;
                goto LABEL_663;
            }
            amount_59 = *(float *)(current_vehicle_record_pointer_2 + i2 + 240);
            text_16 = "Select a car or motorcycle";
        }
        vehicle_slider_values[i2 / 4] = amount_59;
        ++game_native_call_count;
        text_17 = translate_text(text_16);
        set_game_text_translated(text_17);
    }
LABEL_543:
    current_vehicle_parts_keep_setting = vehicle_parts_keep_setting;
    value_142 = vehicle_parts_keep_setting != 0;
    if (vehicle_parts_keep_setting && vehicles_int_2ffb30 && menu_frame_counter % 0x1Eu == 21 && get_entity_from_handle(&vector_62)) {
        if (*(uint128 *)vector_62.m256_f32 == vehicle_parts_entity) {
            if (vehicles_int_2ffb34 <= 4) {
                value_143 = vehicles_int_2ffb34 + apply_vehicle_part_set(&vector_62, 0);
                goto LABEL_557;
            }
        } else {
            entity_15 = get_entity_from_handle(&vehicle_parts_entity);
            if ((uint32)is_entity_vehicle(entity_15))
                apply_vehicle_part_set(&vehicle_parts_entity, (char *)&vehicle_part_set_values);
            vehicles_int_2ffb30 = 0;
            value_143 = 0;
        LABEL_557:
            vehicles_int_2ffb34 = value_143;
        }
    }
    if (vehicles_int_2ffb30 != value_142 && (menu_frame_counter & 7) == 0) {
        current_vehicle_parts_entity = &vector_62;
        if (!current_vehicle_parts_keep_setting)
            current_vehicle_parts_entity = (Vec256 *)&vehicle_parts_entity;
        if (get_entity_from_handle(current_vehicle_parts_entity)) {
            if (current_vehicle_parts_keep_setting) {
                for (i3 = 0; i3 != 20; i3 += 4)
                    *(uint32 *)((char *)&vehicle_parts_entity + i3 + 16) =
                        get_vehicle_recipe_value(&vector_62, *(uint32 *)((char *)&data_2c1250 + i3));
                apply_vehicle_part_set(current_vehicle_parts_entity, 0);
                *(uint64 *)&frame_time_seconds_5 = *(uint64 *)vector_62.m256_f32;
                vehicle_parts_entity = *(uint128 *)vector_62.m256_f32;
            } else {
                apply_vehicle_part_set(&vehicle_parts_entity, (char *)&vehicle_part_set_values);
            }
            vehicles_int_2ffb64 = value_142;
            vehicles_int_2ffb30 = value_142;
            write_log_line("max performance %d: brakes %x induction %x gearbox %x boost %x engine %x (were)", value_142,
                           vehicle_part_set_values, vehicles_int_2ffb54, vehicles_int_2ffb58, vehicles_int_2ffb5c, vehicles_int_2ffb60);
            if (current_vehicle_parts_keep_setting) {
                entity_16 = get_entity_from_handle(&vector_62);
                if ((uint32)is_protagonist_model_vehicle(entity_16, -819759293)) {
                    text_11 = translate_text("No nitrous or KERS on this vehicle: it crashes the game");
                    set_game_text_translated(text_11);
                }
            }
            play_ui_sound(3);
        } else if (!current_vehicle_parts_keep_setting) {
            vehicles_int_2ffb64 = 0;
            vehicles_int_2ffb30 = 0;
        }
    }
    if (vehicle_part_save_state == 1) {
        game_global_pointer_4 = read_game_global_pointer(GAME_DC27180);
        if (game_global_pointer_4) {
            entity_17 = *(uint64 *)game_global_pointer_4;
            value_144 = AT(uint32, game_global_pointer_4, 8);
            value_145 = AT(uint32, game_global_pointer_4, 12);
            value_146 = AT(uint64, game_global_pointer_4, 32);
        } else {
            value_145 = 0;
            entity_17 = 0;
            value_144 = 0;
            value_146 = 0;
        }
        vehicle_part_save_state = 2;
        vehicles_int_2ffd74 = 0;
        vehicles_int_2ffd70 = 0;
        if (entity_17 == 0 || value_146 == 0)
            goto LABEL_602;
        value_250 = value_144;
        player_position = get_player_position((int128 *)model_hash_5, &vector_71);
        value_148 = value_250;
        if (!player_position)
            goto LABEL_602;
        *(uint64 *)&frame_time_seconds_5 = LOW32(vector_71.m256_f32[0]);
        vector_3.m128_u64[0] = LOW32(vector_71.m256_f32[1]);
        value_149 = vehicles_int_2ffd70;
        value_150 = 0;
        value_151 = *(uint64 *)vector_71.m256_f32;
        while (2) {
            if (value_150 >= value_145 || value_149 >= 32) {
                if (!value_149) {
                    vehicle_part_save_state = 0;
                    text_12 = translate_text("No cars nearby");
                    show_refusal_message(text_12);
                    text_13 = translate_text("No cars nearby");
                    set_game_text_translated(text_13);
                }
                goto LABEL_602;
            }
            if ((~*(uint32 *)(value_146 + 4 * value_150) & 0x1FFFF) == 0 && AT(uint8, entity_17, 48) == 2) {
                if ((uint32)get_vehicle_kind(entity_17) - 1 > 1)
                    goto LABEL_597;
                get_entity_coords_2d(entity_17, model_hash_3.m256_f32);
                vector_3.m128_u64[0] = LOW32(model_hash_3.m256_f32[1]);
                *(uint64 *)&frame_time_seconds_5 = LOW32(model_hash_3.m256_f32[0]);
                *(float *)&frame_time_seconds_5 = model_hash_3.m256_f32[0] - *(float *)&value_151;
                vector_3.m128_f32[0] = (float)(*(float *)&frame_time_seconds_5 * *(float *)&frame_time_seconds_5) +
                                       (float)((float)(model_hash_3.m256_f32[1] - *((float *)&value_151 + 1)) *
                                               (float)(model_hash_3.m256_f32[1] - *((float *)&value_151 + 1)));
                if (vector_3.m128_f32[0] > 3600.0)
                    goto LABEL_597;
                if (!is_entity_type_state_three(entity_17) || (entity_19 = get_entity_from_handle(&vector_62), value_148 = value_250,
                                                               value_149 = vehicles_int_2ffd70, entity_17 == entity_19)) {
                    get_entity_script_handle(entity_17, (int64)&vehicle_part_option_records + 16 * value_149);
                    value_152 = 16LL * vehicles_int_2ffd70;
                    LOW32(value_153) = 1;
                    if (!*(uint64 *)((char *)&vehicle_part_option_records + value_152))
                        value_153 = *(uint64 *)((char *)&vehicle_part_option_records + value_152 + 8) != 0;
                    value_149 = value_153 + vehicles_int_2ffd70;
                    vehicles_int_2ffd70 += value_153;
                LABEL_597:
                    value_148 = value_250;
                }
            }
            ++value_150;
            entity_17 += value_148;
            continue;
        }
    }
    if (vehicle_part_save_state == 2) {
        if (vehicles_int_2ffd70) {
            value_147 = --vehicles_int_2ffd70;
            pointer_7 = (uint64 *)((char *)&vehicle_part_option_records + 16 * value_147);
            entity_18 = get_entity_from_handle(pointer_7);
            if ((uint32)is_entity_vehicle(entity_18)) {
                upgrade_vehicle_mods(pointer_7, 2);
                apply_vehicle_part_set(pointer_7, 0);
                ++vehicles_int_2ffd74;
            }
        } else {
            text_14 = translate_text("Maxed out: ");
            append_string_2 = append_string(vehicles_data_2ffd80, text_14);
            append_number_2 = append_number(append_string_2, vehicles_int_2ffd74);
            text_15 = translate_text(" cars");
            append_string(append_number_2, text_15);
            vehicle_part_save_state = 0;
            play_ui_sound(3);
            set_game_text_translated(vehicles_data_2ffd80);
            write_log_line("max out nearby: %d cars", vehicles_int_2ffd74);
        }
    }
LABEL_602:
    if (vehicle_color_effect_mode)
        value_154 = integrity_block_frame == 0;
    else
        value_154 = 0;
    current_custom_vehicle_cycle_retries = custom_vehicle_cycle_retries;
    if (value_154 || custom_vehicle_cycle_retries != 0) {
        for (i4 = 0; i4 < current_custom_vehicle_cycle_retries; ++i4) {
            value_155 = 32LL * i4;
            if (get_entity_from_handle((uint64 *)(value_155 + custom_vehicle_list))) {
                if (value_154 && vehicle_color_effect_mode == 1)
                    mark_vehicle_custom_record((int64 *)(custom_vehicle_list + value_155), 14210260);
            } else {
                current_custom_vehicle_list = custom_vehicle_list;
                --i4;
                value_156 = --custom_vehicle_cycle_retries;
                value_156 *= 32;
                wide_11 = *(uint128 *)(custom_vehicle_list + value_156 + 16);
                frame_time_seconds_5 = AT(uint128, custom_vehicle_list, value_156);
                AT(uint128, custom_vehicle_list, value_155) = frame_time_seconds_5;
                *(uint128 *)(current_custom_vehicle_list + value_155 + 16) = wide_11;
            }
            current_custom_vehicle_cycle_retries = custom_vehicle_cycle_retries;
        }
        if (value_154) {
            game_global_pointer_5 = read_game_global_pointer(GAME_DC27180);
            if (game_global_pointer_5) {
                value_157 = *(uint64 *)game_global_pointer_5;
                value_158 = AT(uint32, game_global_pointer_5, 8);
                value_159 = AT(uint32, game_global_pointer_5, 12);
                value_160 = AT(uint64, game_global_pointer_5, 32);
            } else {
                value_159 = 0;
                value_157 = 0;
                value_158 = 0;
                value_160 = 0;
            }
            if (custom_vehicle_cycle_retries < 96 && menu_frame_counter - custom_vehicle_cycle_next_at >= 0 && value_157 != 0 &&
                value_160 != 0 && (uint32)get_player_position((int128 *)model_hash_5, &vector_71)) {
                *(uint64 *)&frame_time_seconds_5 = LOW32(vector_71.m256_f32[0]);
                value_245 = value_159;
                vector_65.m128_u64[0] = value_157;
                vector_63.m128_u64[0] = value_158;
                value_254 = value_160;
                custom_vehicle_cycle_next_at = menu_frame_counter + 15;
                value_164 = 0;
                *(float *)&wide_16 = vector_71.m256_f32[1];
                *(float *)&wide_15 = vector_71.m256_f32[0];
                while (value_164 != value_159) {
                    value_251 = value_164;
                    custom_vehicle_cycle_index = (custom_vehicle_cycle_index + 1) % value_159;
                    if ((~*(uint32 *)(value_160 + 4LL * (uint32)custom_vehicle_cycle_index) & 0x1FFFF) == 0) {
                        entity_21 = value_157 + value_158 * (uint32)custom_vehicle_cycle_index;
                        if ((uint32)is_entity_vehicle(entity_21)) {
                            get_entity_coords_2d(entity_21, model_hash_3.m256_f32);
                            *(uint64 *)&frame_time_seconds_5 = LOW32(model_hash_3.m256_f32[0]);
                            *(float *)&frame_time_seconds_5 = model_hash_3.m256_f32[0] - *(float *)&wide_15;
                            if ((float)((float)(*(float *)&frame_time_seconds_5 * *(float *)&frame_time_seconds_5) +
                                        (float)((float)(model_hash_3.m256_f32[1] - *(float *)&wide_16) *
                                                (float)(model_hash_3.m256_f32[1] - *(float *)&wide_16))) <= 6400.0) {
                                value_258 = AT(uint32, entity_21, 156);
                                picture_shared_block = 1;
                                if (is_entity_type_state_three(entity_21) && entity_21 != get_entity_from_handle(&vector_62) &&
                                    entity_21 != get_entity_from_handle(&current_vehicle_handle))
                                    picture_shared_block = entity_21 == get_entity_from_handle(&previous_vehicle_handle);
                                current_custom_vehicle_cycle_retries_3 = custom_vehicle_cycle_retries;
                                value_165 = 0;
                                vector_66.m128_u64[0] = custom_vehicle_list;
                                pointer_8 = (uint32 *)(custom_vehicle_list + 16);
                                while (value_165 < custom_vehicle_cycle_retries && picture_shared_block) {
                                    picture_shared_block = *pointer_8 != value_258;
                                    ++value_165;
                                    pointer_8 += 8;
                                }
                                value_166 = 6;
                                for (i5 = 0; (int64)i5 < *((int *)get_picture_shared_block() + 2) && i5 <= 0xF && picture_shared_block;
                                     ++i5) {
                                    picture_shared_block = get_picture_shared_block()[value_166] != entity_21;
                                    value_166 += 5;
                                }
                                value_159 = value_245;
                                value_158 = vector_63.m128_u64[0];
                                value_49 = !picture_shared_block;
                                value_157 = vector_65.m128_u64[0];
                                if (!value_49) {
                                    if ((uint32)get_vehicle_kind(entity_21)) {
                                        value_167 = vector_66.m128_u64[0];
                                        value_168 = 32 * current_custom_vehicle_cycle_retries_3;
                                        value_169 = entity_21;
                                        value_170 = vector_66.m128_u64[0] + value_168;
                                        get_entity_script_handle(value_169, vector_66.m128_u64[0] + value_168);
                                        *(uint32 *)(value_167 + value_168 + 16) = value_258;
                                        value_49 = AT(uint128, value_167, value_168) == 0;
                                        value_158 = vector_63.m128_u64[0];
                                        if (!value_49) {
                                            sync_vehicle_wheel_recipes(value_170, 1);
                                            custom_vehicle_cycle_next_at = menu_frame_counter + 3;
                                            if (!custom_vehicle_cycle_retries++)
                                                write_log_line("mirror paint: first car %x", value_258);
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    value_160 = value_254;
                    value_164 = value_251 + 1;
                }
            }
        } else {
            current_custom_vehicle_cycle_retries_2 = (uint32)current_custom_vehicle_cycle_retries;
            value_161 = 3 * (integrity_block_frame != 0) + 1;
        LABEL_618:
            value_162 = 32 * current_custom_vehicle_cycle_retries_2;
            while ((int)current_custom_vehicle_cycle_retries_2 > 0 && value_161) {
                value_162 -= 32;
                --current_custom_vehicle_cycle_retries_2;
                entity_20 = get_entity_from_handle((uint64 *)(value_162 + custom_vehicle_list));
                if ((uint32)is_entity_vehicle(entity_20)) {
                    sync_vehicle_wheel_recipes(value_162 + custom_vehicle_list, 0);
                    current_custom_vehicle_list_2 = custom_vehicle_list;
                    --value_161;
                    value_163 = --custom_vehicle_cycle_retries;
                    value_163 *= 32;
                    wide_12 = *(uint128 *)(custom_vehicle_list + value_163 + 16);
                    frame_time_seconds_5 = AT(uint128, custom_vehicle_list, value_163);
                    AT(uint128, custom_vehicle_list, value_162) = frame_time_seconds_5;
                    *(uint128 *)(current_custom_vehicle_list_2 + value_162 + 16) = wide_12;
                    goto LABEL_618;
                }
            }
            if (!custom_vehicle_cycle_retries)
                write_log_line("mirror paint: every car has its own paint back", *(double *)&frame_time_seconds_5,
                               *(double *)vector_3.m128_u64, *(double *)vector_2.m128_u64, *(double *)vector_1.m128_u64);
        }
    }
    if (menu_frame_counter % 0xFu == 9) {
        current_personal_vehicle_blips = &personal_vehicle_blips;
        for (i6 = 0; i6 != 8; ++i6) {
            if (current_personal_vehicle_blips[4]) {
                entity_22 = get_entity_from_handle(current_personal_vehicle_blips);
                value_179 = current_personal_vehicle_blips[4];
            } else {
                value_179 = 0;
                entity_22 = 0;
            }
            *(uint64 *)vector_71.m256_f32 = value_179;
            *(uint128 *)&vector_71.m256_f32[2] = 0u;
            *(uint64 *)&frame_time_seconds_5 = 0;
            memset(model_hash_5, 0, 32);
            if (value_179) {
                if (entity_22) {
                    get_entity_coords_2d(entity_22, model_hash_3.m256_f32);
                    *(uint64 *)&frame_time_seconds_5 = AT(uint32, entity_22, 120);
                    *(uint64 *)&vector_71.m256_f32[2] = *(uint64 *)model_hash_3.m256_f32;
                    *(uint64 *)&vector_71.m256_f32[4] = (uint32)frame_time_seconds_5;
                    call_native_guarded(NATIVE_SET_BLIP_COORDS, &vector_71, 3u, model_hash_5);
                } else {
                    value_180 = (uint32)translate_text("car gone");
                    remove_vehicle_blip_record(i6, value_180);
                }
            }
            current_personal_vehicle_blips += 6;
        }
    }
    value_181 = vehicles_int_2ce8dc;
    if (!(vehicles_int_2ce8dc | vehicle_paint_menu_choice ^ 5)) {
        fit_vehicle_part_2 = (void *)fit_vehicle_part_1bece0((int128 *)&vector_62, &model_hash_4);
        if (!fit_vehicle_part_2) {
            if ((uint64)taxi_or_vehicle_last_position == *(uint64 *)vector_62.m256_f32 &&
                (uint32)(menu_frame_counter - vehicles_int_2ce8fc) < 0x96) {
                vehicles_int_2ce8fc -= 150;
                *((uint64 *)&taxi_or_vehicle_last_position + 1) = *(uint64 *)&vector_62.m256_f32[2];
                int_2ce8e0 = get_entity_attached_id(&vector_62);
                paint_effect_last_frame = menu_frame_counter;
                int_2ce8d8 = 1;
                vehicles_int_2ce8dc = 1;
            } else {
                *(uint64 *)&taxi_or_vehicle_last_position = *(uint64 *)vector_62.m256_f32;
                vehicles_int_2ce8fc = menu_frame_counter;
                text_18 = translate_text("Press again to register this vehicle for good. A unique vehicle loses its special name");
                set_game_text_translated(text_18);
            }
            goto LABEL_744;
        }
        goto LABEL_702;
    }
    if (!vehicles_int_2ce8dc)
        goto LABEL_744;
    value_182 = menu_frame_counter - paint_effect_last_frame;
    if (int_2ce8d8) {
        if ((*(uint64 *)GAME_C759740) == 6 || (*(uint64 *)GAME_C45D768) > 0)
            goto LABEL_699;
        if (value_182 >= 0x97) {
            fit_vehicle_part_2 = translate_text("The game did not answer");
            write_log_line("register: no answer to %d, last seen %x", int_2ce8d8, int_2ce8f0);
            goto LABEL_743;
        }
        goto LABEL_744;
    }
    if (vehicles_int_2ce8dc == 2) {
        if (!(uint32)get_vehicle_recipe_value(&taxi_or_vehicle_last_position, 0x8C570222)) {
            value_181 = vehicles_int_2ce8dc;
            goto LABEL_719;
        }
        if (value_182 < 0x3D)
            goto LABEL_744;
        text_19 = "Its tracker does not come off";
    } else {
        if (vehicles_int_2ce8dc == 1) {
            if (int_2ce8ec < 0) {
                text_19 = "The game did not answer";
                goto LABEL_742;
            }
            if (int_2ce8ec) {
                text_19 = "This vehicle is yours already";
                goto LABEL_742;
            }
            if (int_2ce8e8 >= int_2ce8e4) {
                text_19 = "No free garage space";
                goto LABEL_742;
            }
            vehicle_recipe_value_7 = get_vehicle_recipe_value(&taxi_or_vehicle_last_position, 0x8C570222);
            if (vehicle_recipe_value_7)
                call_native_int(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &taxi_or_vehicle_last_position, 3, vehicle_recipe_value_7, 0, 0);
            vehicles_int_2ce8dc = 2;
        LABEL_699:
            current_menu_frame_counter = menu_frame_counter;
        LABEL_700:
            paint_effect_last_frame = current_menu_frame_counter;
            goto LABEL_744;
        }
    LABEL_719:
        if (value_181 != 3) {
            if (value_181 != 2)
                goto LABEL_744;
            entity_23 = get_entity_from_handle(&vector_62);
            if (entity_23 == get_entity_from_handle(&taxi_or_vehicle_last_position))
                fit_vehicle_part_3 = fit_vehicle_part_1bece0((int128 *)&vector_62, &model_hash_4);
            else
                fit_vehicle_part_3 = (int64)translate_text("Get in a vehicle first");
            fit_vehicle_part_2 = (void *)fit_vehicle_part_3;
            if (!fit_vehicle_part_3) {
                vehicles_int_2ce8dc = 3;
                int_2ce8d8 = 2;
                current_menu_frame_counter = menu_frame_counter;
                vehicles_int_2ce8f8 = menu_frame_counter;
                goto LABEL_700;
            }
        LABEL_702:
            int_2ce8d8 = 0;
            vehicles_int_2ce8dc = 0;
            show_refusal_message(fit_vehicle_part_2);
            goto LABEL_744;
        }
        if (int_2ce8ec > 0) {
            vehicles_int_2ce8dc = 0;
            entity_24 = get_entity_from_handle(&current_vehicle_handle);
            if (entity_24 == get_entity_from_handle(&taxi_or_vehicle_last_position)) {
                *(uint64 *)&frame_time_seconds_5 = 0;
                current_vehicle_handle = 0u;
            }
            play_ui_sound(3);
            text_20 = translate_text(
                "Registered: your personal vehicle, for good. It goes into your save. To get rid of it, sell it at a Pay 'n' Spray");
            set_game_text_translated(text_20);
            value_183 = 0;
            current_personal_vehicle_blips_2 = &personal_vehicle_blips;
            while (value_183 != 8) {
                if (current_personal_vehicle_blips_2[4]) {
                    entity_25 = get_entity_from_handle(current_personal_vehicle_blips_2);
                    if (entity_25 == get_entity_from_handle(&vector_62)) {
                        value_184 = (uint32)translate_text("registered");
                        remove_vehicle_blip_record(value_183, value_184);
                    }
                }
                ++value_183;
                current_personal_vehicle_blips_2 += 6;
            }
            goto LABEL_744;
        }
        if ((uint32)(menu_frame_counter - vehicles_int_2ce8f8) < 0x12D) {
            if (value_182 >= 0xA) {
                int_2ce8e0 = get_entity_attached_id(&taxi_or_vehicle_last_position);
                int_2ce8d8 = 1;
                goto LABEL_699;
            }
            goto LABEL_744;
        }
        text_19 = "The game did not register it";
    }
LABEL_742:
    fit_vehicle_part_2 = translate_text(text_19);
LABEL_743:
    if (fit_vehicle_part_2)
        goto LABEL_702;
LABEL_744:
    if (vehicle_paint_menu_choice == 5)
        vehicle_paint_menu_choice = 0;
    if (is_vehicle_color_synced && *(uint128 *)vector_62.m256_f32 != 0) {
        value_185 = (vehicles_int_2ffdd8 + (int_2ca8d8 << ((is_frame_rate_high == 0) + 5))) % 0x9600u;
        vehicles_int_2ffdd8 = value_185;
        squared_rainbow_color = get_squared_rainbow_color((uint16)value_185 / 0x19u);
        mark_vehicle_custom_record((int64 *)&vector_62, squared_rainbow_color);
        int_2eb2e4 = value_185;
    }
    value_186 = atomic_exchange(&int_2ffdfc, 0);
    value_187 = 0;
    if (int_2f34f0 && LOW32(ymmword_2F3550.m256_f32[0]) == 60)
        value_187 = int_2f34f4;
    entity_26 = get_entity_from_handle(&vector_62);
    entity_27 = entity_26;
    if (value_187 && value_187 != vehicles_int_2ffdf0) {
        *(uint64 *)&frame_time_seconds_5 = *(uint64 *)vector_62.m256_f32;
        vehicles_int_2ffdf0 = value_187;
        custom_vehicle_last_entity = *(uint128 *)vector_62.m256_f32;
        goto LABEL_756;
    }
    vehicles_int_2ffdf0 = value_187;
    if (value_187) {
    LABEL_756:
        if (!entity_26 || !is_same_entity_handle(&custom_vehicle_last_entity, &vector_62))
            colour_picker_owner = 1;
    }
    value_252 = value_187;
    if (value_186 && get_entity_from_handle(&custom_vehicle_last_entity) && !integrity_block_frame) {
        current_pending_vehicle_requests = &pending_vehicle_requests;
        for (i7 = 0; i7 != 4; ++i7) {
            if (is_same_entity_handle(current_pending_vehicle_requests, &custom_vehicle_last_entity) ||
                vector_64.m256_f32[0] < 0.0 && !current_pending_vehicle_requests[4])
                *(uint64 *)vector_64.m256_f32 = (uint32)i7;
            current_pending_vehicle_requests += 8;
        }
        value_188 = LOW32(vector_64.m256_f32[0]);
        if (vector_64.m256_f32[0] < 0.0)
            value_188 = vehicles_int_2ffdf4++ & 3;
        *(uint64 *)&frame_time_seconds_5 = custom_vehicle_last_entity;
        value_189 = 32LL * value_188;
        *(uint128 *)((char *)&pending_vehicle_requests + value_189) = custom_vehicle_last_entity;
        *(uint32 *)((char *)&pending_vehicle_requests + value_189 + 16) = value_186;
        *(uint32 *)((char *)&pending_vehicle_requests + value_189 + 20) = menu_frame_counter;
        *(uint32 *)((char *)&pending_vehicle_requests + value_189 + 24) = 0;
        is_vehicle_color_synced = 0;
        int_2cb1f4 = BYTE2(value_186);
        int_2efd88 = BYTE1(value_186);
        int_2efd8c = (uint8)value_186;
        int_2efd94 = 0;
        byte_2efda0 = 1;
        int_2efd90 = 1;
    }
    if (entity_27 != 0 && is_vehicle_color_synced != 0)
        clear_pending_vehicle_request(&vector_62, 0);
    value_190 = 0;
    current_pending_vehicle_requests_2 = (int64 *)&pending_vehicle_requests;
    value_191 = 0;
    while (2) {
        if (value_191 != 4) {
            if (integrity_block_frame || vehicle_color_effect_mode && !vehicles_int_2ffdf8 ||
                !get_entity_from_handle(current_pending_vehicle_requests_2)) {
            LABEL_786:
                *((uint32 *)current_pending_vehicle_requests_2 + 4) = 0;
            } else if (*((uint32 *)current_pending_vehicle_requests_2 + 4)) {
                value_192 = menu_frame_counter - *((uint32 *)current_pending_vehicle_requests_2 + 5);
                if (value_192 > (uint32)scale_by_frame_rate(300)) {
                    value_193 = value_191 + menu_frame_counter;
                    if (!(value_193 % (uint32)scale_by_frame_rate(30))) {
                        vehicle_part_color = get_vehicle_part_color(current_pending_vehicle_requests_2);
                        value_194 = *((uint32 *)current_pending_vehicle_requests_2 + 6);
                        if (vehicle_part_color) {
                            if (value_194 && vehicle_part_color != value_194)
                                goto LABEL_786;
                        } else {
                            vehicle_part_color = *((uint32 *)current_pending_vehicle_requests_2 + 6);
                        }
                        *((uint32 *)current_pending_vehicle_requests_2 + 6) = vehicle_part_color;
                    }
                }
                square_color_channels_2 = square_color_channels(current_pending_vehicle_requests_2[2] & 0xFFFFFF);
                mark_vehicle_custom_record(current_pending_vehicle_requests_2, square_color_channels_2);
                if (entity_27 && is_same_entity_handle(current_pending_vehicle_requests_2, &vector_62))
                    value_190 = *((uint32 *)current_pending_vehicle_requests_2 + 4);
            }
            ++value_191;
            current_pending_vehicle_requests_2 += 4;
            continue;
        }
        break;
    }
    vehicles_int_2ffdf8 = vehicle_color_effect_mode;
    if (entity_27 && !integrity_block_frame && (uint32)get_preview_color(60, (int *)model_hash_5)) {
        square_color_channels_3 = square_color_channels(*(uint32 *)model_hash_5);
        mark_vehicle_custom_record((int64 *)&vector_62, square_color_channels_3);
    }
    if (value_190 != picker_vehicle_color_value) {
        picker_vehicle_color_value = value_190;
        ++option_change_revision;
    }
    if (vehicle_paint_color_setting != paint_target_model) {
        paint_target_model = vehicle_paint_color_setting;
        vehicles_int_2ffe00 = menu_frame_counter;
    }
    if (entity_27) {
        if (!value_252 && menu_page_number == 42) {
            value_195 = menu_frame_counter - vehicles_int_2ffe00;
            if (value_195 > (uint32)scale_by_frame_rate(20)) {
                current_menu_frame_counter_2 = menu_frame_counter;
                if (!(current_menu_frame_counter_2 % (uint32)scale_by_frame_rate(8))) {
                    vehicle_part_color_2 = get_vehicle_part_color(&vector_62);
                    if (vehicle_part_color_2 != picker_vehicle_color_extra || picker_color_owner != paint_target_model) {
                        picker_vehicle_color_extra = vehicle_part_color_2;
                        picker_color_owner = paint_target_model;
                        ++option_change_revision;
                    }
                }
            }
        }
    } else {
        picker_vehicle_color_extra = 0;
    }
    current_convoy_vehicle_choice = convoy_vehicle_choice;
    current_vehicle_paint_menu_choice_2 = vehicle_paint_menu_choice;
    loader_file_channel_2 = get_loader_file_channel();
    loader_file_channel_3 = loader_file_channel_2;
    if (!is_garage_file_loaded) {
        if (loader_file_channel_2) {
            if (!(uint32)request_garage_file_io(0))
                goto LABEL_839;
            is_garage_file_loaded = 1;
            text_23 = "reading...";
            goto LABEL_833;
        }
        old_loader_block = get_old_loader_block();
        is_garage_file_loaded = 1;
        if (!old_loader_block) {
            garage_file_path = get_garage_file_path(model_hash_5, garage_last_io_kind);
            file_2 = read_file_into_buffer(garage_file_path, garage_file_buffer, 0x27C0u);
            check_loaded_garage_file(file_2);
            goto LABEL_839;
        }
        goto LABEL_832;
    }
    current_garage_io_operation = garage_io_operation;
    if (!garage_io_operation) {
        if (!has_unsaved_garage_changes) {
            if ((uint32)get_selected_garage_slot() == garage_last_io_kind)
                goto LABEL_839;
            current_is_garage_spawn_pending = is_garage_spawn_pending;
            current_garage_spawn_kind = garage_spawn_kind;
            if (is_garage_spawn_pending == 0 || garage_spawn_kind >= 10) {
                if (!loader_file_channel_3 || AT(uint32, loader_file_channel_3, 8) == AT(uint32, loader_file_channel_3, 12)) {
                    selected_garage_slot = get_selected_garage_slot();
                    current_garage_file_buffer_2 = (uint32 *)garage_file_buffer;
                    garage_io_result_bits = 0;
                    is_garage_file_loaded = 0;
                    garage_last_io_kind = selected_garage_slot;
                    for (i8 = 2544; i8; --i8)
                        *current_garage_file_buffer_2++ = 0;
                    write_log_line("garage: bank %d", selected_garage_slot + 1);
                }
                goto LABEL_839;
            }
            goto LABEL_850;
        }
        if (garage_io_result_bits) {
            has_unsaved_garage_changes = 0;
            text_23 = "file not read: kept until restart";
            goto LABEL_833;
        }
        current_garage_file_buffer_3 = garage_file_buffer;
        text_26 = garage_file_buffer + 16;
        *(uint64 *)garage_file_buffer = 0xA00013152474CLL;
        AT(uint32, current_garage_file_buffer_3, 12) = 250;
        AT(uint32, current_garage_file_buffer_3, 8) = compute_fnv1a_checksum(text_26, 10160);
        if (loader_file_channel_3) {
            if (!(uint32)request_garage_file_io(1))
                goto LABEL_839;
            has_unsaved_garage_changes = 0;
            text_23 = "saving...";
        LABEL_833:
            text_24 = translate_text(text_23);
            set_garage_status_text(text_24);
            goto LABEL_839;
        }
        has_unsaved_garage_changes = 0;
        if (!get_old_loader_block()) {
            garage_file_path_2 = get_garage_file_path(model_hash_5, garage_last_io_kind);
            text_23 = "saved";
            if ((int)write_file_atomically(garage_file_path_2, current_garage_file_buffer_3, 10176) < 0)
                text_23 = "write error";
            goto LABEL_833;
        }
    LABEL_832:
        text_23 = "loader update needed: kept until restart";
        goto LABEL_833;
    }
    if (!loader_file_channel_3) {
    LABEL_836:
        text_22 = "helper not answering";
        garage_io_result_bits |= current_garage_io_operation & 1;
        goto LABEL_837;
    }
    value_196 = AT(uint32, loader_file_channel_3, 12);
    if (value_196 == garage_io_sequence && AT(uint32, loader_file_channel_3, 8) == value_196) {
        value_197 = AT(uint32, loader_file_channel_3, 4);
        if (value_197 == garage_io_operation && AT(uint64, loader_file_channel_3, 16) == garage_file_buffer) {
            value_198 = AT(uint32, loader_file_channel_3, 32);
            if ((value_197 & 1) != 0) {
                if (value_198 < 0xFFFFFFEA && value_198 != 0 || (value_231 = 5242881, !_bittest(&value_231, value_198 + 22))) {
                    garage_io_result_bits = 1;
                    text_22 = "read error: kept until restart";
                    goto LABEL_837;
                }
                garage_io_result_bits = 0;
                if (value_198) {
                    if (value_198 == -22) {
                        text_22 = "loader update needed: kept until restart";
                        goto LABEL_837;
                    }
                    value_239 = -1;
                } else {
                    value_239 = AT(uint32, loader_file_channel_3, 28);
                }
                check_loaded_garage_file(value_239);
            } else {
                text_21 = "write error";
                text_22 = "saved";
                if (value_198 == -22)
                    text_21 = "loader update needed: kept until restart";
                if (value_198)
                    text_22 = (char *)text_21;
            LABEL_837:
                text_25 = translate_text(text_22);
                set_garage_status_text(text_25);
            }
        LABEL_838:
            garage_io_operation = 0;
            goto LABEL_839;
        }
    }
    if (value_196 == AT(uint32, loader_file_channel_3, 8)) {
        has_unsaved_garage_changes |= (garage_io_operation & 1) == 0;
        is_garage_file_loaded = (garage_io_operation & 1) == 0;
        goto LABEL_838;
    }
    if ((uint32)(menu_frame_counter - int_2edb30) >= 0x12D) {
        current_garage_io_operation = garage_io_operation;
        goto LABEL_836;
    }
LABEL_839:
    current_is_garage_spawn_pending = is_garage_spawn_pending;
    current_garage_spawn_kind = garage_spawn_kind;
    if (is_garage_spawn_pending != 0 && garage_spawn_kind == 10) {
        current_spawn_queue_state = spawn_queue_state;
        if (*(uint32 *)spawn_queue_state == 1 && AT(uint64, spawn_queue_state, 1288) &&
            (value_199 = AT(int, spawn_queue_state, 8), value_199 >= 0)) {
            if (is_garage_spawn_pending == 2 && (uint32)(menu_frame_counter - garage_spawn_request_frame) >= 0x259)
                goto LABEL_888;
            if (!is_same_handle(spawn_queue_state + 16 * value_199 + 40, &current_vehicle_handle)) {
                if (!AT(uint32, current_spawn_queue_state, 1880) &&
                    (!*(uint32 *)spawn_mod_data || AT(uint32, spawn_mod_data, 24) != (uint32)value_199 + 1))
                    goto LABEL_888;
                goto LABEL_889;
            }
            current_garage_spawn_kind = 10;
            if (AT(uint32, current_spawn_queue_state, 1884)) {
                int_2e34b0 = 0;
                int_2e34b4 = 0;
                if (AT(uint16, garage_file_io_request, 8)) {
                    *(uint32 *)(current_spawn_queue_state + 8 * value_199 + 1296) = menu_frame_counter;
                    *(uint8 *)(current_spawn_queue_state + 8 * value_199 + 1300) = 1;
                    *(uint16 *)(current_spawn_queue_state + 8 * value_199 + 1301) = 0;
                    *(uint8 *)(current_spawn_queue_state + 8 * value_199 + 1303) = 0;
                }
            LABEL_888:
                is_garage_spawn_pending = 0;
                goto LABEL_889;
            }
        } else {
            current_garage_spawn_kind = 10;
        }
    }
LABEL_850:
    if (current_is_garage_spawn_pending == 2) {
        entity_28 = get_entity_from_handle(&current_vehicle_handle);
        entity_29 = entity_28;
        if (is_garage_spawn_pending == 2) {
            if (!entity_28 || !is_same_handle(&current_vehicle_handle, &player_handling_vehicle) || AT(uint8, entity_29, 48) != 2)
                goto LABEL_888;
        } else if (!entity_28) {
            goto LABEL_889;
        }
        value_200 = 10;
        if (vehicle_update_sequence)
            value_200 = 30;
        if (menu_frame_counter - garage_spawn_request_frame >= value_200 && (uint32)is_entity_vehicle(entity_29)) {
            if (!(uint32)is_valid_pointer(AT(uint64, entity_29, 32)))
                goto LABEL_887;
            model_hash = get_model_hash_by_handle(&current_vehicle_handle);
            current_garage_spawn_kind_2 = garage_spawn_kind;
            current_garage_file_buffer = garage_file_buffer;
            current_garage_file_io_request = garage_file_io_request;
            current_garage_file_io_request_2 = (uint64 *)(garage_file_buffer + 1016LL * garage_spawn_kind + 16);
            if (garage_spawn_kind == 10)
                current_garage_file_io_request_2 = (uint64 *)garage_file_io_request;
            if (model_hash != *current_garage_file_io_request_2) {
            LABEL_887:
                player_handling_apply_state = 0;
                goto LABEL_888;
            }
            current_vehicle_update_sequence = vehicle_update_sequence;
            current_garage_spawn_kind_3 = garage_spawn_kind;
            current_vehicle_update_sequence_2 = ++vehicle_update_sequence;
            if (!current_vehicle_update_sequence) {
                for (i9 = 0; i9 != 27; ++i9)
                    *(uint32 *)((char *)&player_handling_vehicle + i9 * 4 + 24) =
                        get_vehicle_recipe_value(&current_vehicle_handle, vehicles_data_2c0e60[i9]);
                current_garage_spawn_kind_3 = garage_spawn_kind;
                current_garage_file_io_request = garage_file_io_request;
                current_garage_file_buffer = garage_file_buffer;
                current_vehicle_update_sequence_2 = vehicle_update_sequence;
                current_garage_spawn_kind_2 = garage_spawn_kind;
            }
            garage_spawn_request_frame = menu_frame_counter;
            current_garage_file_io_request_3 = current_garage_file_buffer + 1016 * current_garage_spawn_kind_2 + 16;
            if (current_garage_spawn_kind_3 == 10)
                current_garage_file_io_request_3 = current_garage_file_io_request;
            apply_saved_vehicle_parts(&current_vehicle_handle, entity_29, current_garage_spawn_kind_3,
                                      current_garage_file_io_request_3 + 16, AT(uint16, current_garage_file_io_request_3, 8),
                                      current_vehicle_update_sequence_2);
            if (vehicle_update_sequence >= 3) {
                is_player_handling_changed = 0;
                is_garage_spawn_pending = 0;
                player_handling_apply_state = 2 * (player_handling_apply_state == 1);
                for (i10 = -9; i10; ++i10) {
                    value_232 = 100;
                    if (i10 == -3)
                        value_232 = 0;
                    if (i10 == -1)
                        value_232 = 0;
                    *((uint32 *)&player_handling_vehicle + i10 + 42) = value_232;
                }
                if (garage_spawn_kind == 10)
                    current_garage_file_io_request_4 = garage_file_io_request;
                else
                    current_garage_file_io_request_4 = garage_file_buffer + 1016LL * garage_spawn_kind + 16;
                apply_saved_vehicle_look(&current_vehicle_handle, current_garage_file_io_request_4 + 16,
                                         AT(uint16, current_garage_file_io_request_4, 8), AT(uint8, current_garage_file_io_request_4, 10));
                for (i11 = 0;; ++i11) {
                    value_233 = garage_spawn_kind == 10 ? garage_file_io_request : garage_file_buffer + 1016LL * garage_spawn_kind + 16;
                    if (i11 >= AT(uint16, value_233, 8) || i11 > 0xF9)
                        break;
                    value_234 = *(uint32 *)(value_233 + 4 * i11 + 16);
                    if (is_missing_custom_part(value_234)) {
                        value_235 = (uint16)value_234 >> 12;
                        if ((uint32)value_235 == 15) {
                            is_player_handling_changed = 1;
                        } else {
                            value_236 = value_234 << 20 >> 20;
                            if ((uint32)value_235 > 7) {
                                if ((uint32)value_235 == 8) {
                                    if (value_236 < -98)
                                        value_236 = -99;
                                    if (value_236 >= 100)
                                        value_236 = 100;
                                    vehicles_int_2ffeb4 = value_236;
                                }
                            } else {
                                value_237 = (uint32)(16 * value_235);
                                value_238 = *(uint32 *)((char *)&data_27b4c0 + value_237);
                                if (value_236 >= value_238) {
                                    value_238 = *(uint32 *)((char *)&data_27b4c0 + value_237 + 4);
                                    if (value_236 < value_238)
                                        value_238 = value_236;
                                }
                                *((uint32 *)&player_handling_vehicle + value_235 + 33) = value_238;
                            }
                        }
                    }
                }
            }
        }
    } else if (current_is_garage_spawn_pending == 1) {
        if (current_vehicle_handle == 0 || current_vehicle_handle == long_2deae0) {
            if ((uint32)(menu_frame_counter - garage_spawn_request_frame) >= 0x385) {
                is_garage_spawn_pending = 0;
                write_log_line("garage: spawn of slot %d timed out", current_garage_spawn_kind + 1);
            }
        } else {
            int_2e34b0 = 0;
            int_2e34b4 = 0;
            is_garage_spawn_pending = 2;
            vehicle_update_sequence = 0;
            garage_spawn_request_frame = menu_frame_counter;
            restore_player_handling_after_car();
            *(uint64 *)&frame_time_seconds_5 = current_vehicle_handle;
            player_handling_vehicle = current_vehicle_handle;
            player_handling_apply_state = 1;
        }
    }
LABEL_889:
    if (integrity_block_frame)
        player_handling_apply_state = 0;
    entity_30 = get_entity_from_handle(&vector_62);
    value_201 = entity_30 && *(uint64 *)vector_62.m256_f32 == (uint64)player_handling_vehicle &&
                *(uint64 *)&vector_62.m256_f32[2] == *((uint64 *)&player_handling_vehicle + 1);
    if (player_handling_apply_state >= 2) {
        if (!get_entity_from_handle(&player_handling_vehicle) || (current_player_handling_apply_state = player_handling_apply_state,
                                                                  player_handling_apply_state == 3 && !value_201 && entity_30 != 0)) {
            restore_player_handling_after_car();
            current_player_handling_apply_state = player_handling_apply_state;
        }
        if (value_201 && current_player_handling_apply_state == 2) {
            current_vehicle_record_pointer_4 = vehicle_record_pointer;
            if (*(uint128 *)vector_62.m256_f32 == *(uint128 *)vehicle_record_pointer) {
                for (i12 = 0; i12 != 27; ++i12) {
                    vehicle_recipe_value_8 = get_vehicle_recipe_value(&vector_62, vehicles_data_2c0e60[i12]);
                    vector_64.m256_f32[0] = 0.0;
                    if (vehicle_recipe_value_8 != 0 || i12 >= 0x14) {
                        if (vehicle_recipe_value_8 != *((uint32 *)&player_handling_vehicle + i12 + 6)) {
                            if (i12 < 0x14) {
                                for (i13 = -30;; ++i13) {
                                    if (i13) {
                                        if (i13 == 31)
                                            goto LABEL_914;
                                        if (build_mod_part_key(model_hash_5, i12, i13)) {
                                            joaat_hash_2 = update_joaat_hash(0, model_hash_5);
                                            if ((uint32)finish_joaat_hash(joaat_hash_2) == vehicle_recipe_value_8)
                                                break;
                                        }
                                    }
                                }
                                vehicle_recipe_value_8 = *((uint32 *)&player_handling_vehicle + i12 + 6);
                                LOW32(vector_64.m256_f32[0]) = i13;
                            } else {
                                value_260 = *((uint32 *)&player_handling_vehicle + i12 + 6);
                                for (i14 = 1; i14 != 3; ++i14) {
                                    amount_60 = 0.0;
                                    while (1) {
                                        ++LOW32(amount_60);
                                        if (!(uint32)get_mod_choice_value(i12, LOW32(amount_60), vehicle_recipe_value_8, i14, model_hash_5))
                                            break;
                                        if (vehicle_recipe_value_8 == *(uint32 *)model_hash_5) {
                                            vehicle_recipe_value_8 = value_260;
                                            vector_64.m256_f32[0] = amount_60;
                                            goto LABEL_914;
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        vehicle_recipe_value_8 = 0;
                    }
                LABEL_914:
                    current_vehicle_record_pointer_4 = vehicle_record_pointer;
                    amount_61 = vector_64.m256_f32[0];
                    *(uint32 *)(vehicle_record_pointer + 4 * i12 + 16) = vehicle_recipe_value_8;
                    *(float *)(current_vehicle_record_pointer_4 + 4 * i12 + 240) = amount_61;
                    vehicle_slider_values[i12] = amount_61;
                }
                AT(uint32, current_vehicle_record_pointer_4, 236) = 0x7FFFFFF;
                AT(uint32, current_vehicle_record_pointer_4, 232) = menu_frame_counter + 60;
                if (is_player_handling_changed) {
                    read_handling_settings(&vehicles_data_2ffeb8);
                    write_handling_settings(&vehicles_data_2ffe94);
                    current_is_player_handling_changed = is_player_handling_changed;
                } else {
                    current_is_player_handling_changed = 0;
                }
                player_handling_apply_state = 3;
                write_log_line("garage: loaded car's stance on the sliders, handling %d", current_is_player_handling_changed);
            }
        }
    }
    current_vehicle_paint_menu_choice = current_vehicle_paint_menu_choice_2;
    if ((menu_frame_counter & 7) == 1 && (uint32)(convoy_vehicle_choice - 11) >= 0xFFFFFFF6 &&
        (convoy_vehicle_choice - 1 != vehicles_int_2cb95c || vehicles_int_2ffee0 != garage_list_revision)) {
        vehicles_int_2cb95c = convoy_vehicle_choice - 1;
        current_garage_file_buffer_4 = garage_file_buffer;
        vehicles_int_2ffee0 = garage_list_revision;
        value_202 = 1016LL * (uint32)(convoy_vehicle_choice - 1);
        model_hash_2 = *(uint64 *)(garage_file_buffer + value_202 + 16);
        if (model_hash_2 && (vehicle_table_index = find_vehicle_table_index(model_hash_2), vehicle_table_index >= 0)) {
            value_203 = *((uint16 *)&data_2668f0 + 8 * (uint32)vehicle_table_index + 7);
            for (i15 = 0;; ++i15) {
                value_204 = data_26eb50[value_203 + i15];
                if (!value_204 || i15 >= 0x18)
                    break;
                vehicles_data_2f64c0[i15] = value_204;
            }
            pointer_9 = &vehicles_data_2f64c0[i15];
            value_205 = 0;
            for (i16 = 0; i16 < *(uint16 *)(current_garage_file_buffer_4 + value_202 + 24); ++i16) {
                is_missing_custom_part_2 = is_missing_custom_part(*(uint32 *)(value_202 + 32 + current_garage_file_buffer_4 + 4 * i16));
                current_garage_file_buffer_4 = garage_file_buffer;
                value_205 += !is_missing_custom_part_2;
            }
            append_string_3 = append_string(pointer_9, " (");
            append_number_3 = append_number(append_string_3, value_205);
            text_28 = translate_text(" parts");
            utf8_string = copy_utf8_string(append_number_3, &start_panel_state, text_28);
            if (*(uint8 *)(current_garage_file_buffer_4 + value_202 + 26)) {
                text_29 = translate_text(", neon ");
                utf8_string_2 = copy_utf8_string(utf8_string, &start_panel_state, text_29);
                text_30 = translate_text(vehicles_pointer_23ace0[*(uint8 *)(value_202 + current_garage_file_buffer_4 + 26)]);
                utf8_string = copy_utf8_string(utf8_string_2, &start_panel_state, text_30);
            }
            current_vehicle_paint_menu_choice = current_vehicle_paint_menu_choice_2;
            append_string(utf8_string, ")");
        } else {
            text_27 = translate_text("empty");
            copy_utf8_string(vehicles_data_2f64c0, &start_panel_state, text_27);
        }
        ++game_native_call_count;
    }
    if (current_vehicle_paint_menu_choice > 4)
        goto LABEL_956;
    selected_garage_slot_2 = get_selected_garage_slot();
    if (current_vehicle_paint_menu_choice >= 2 && selected_garage_slot_2 != garage_last_io_kind && !garage_io_operation &&
        !has_unsaved_garage_changes) {
        vehicle_paint_menu_choice = 0;
        text_31 = "Garage file not loaded";
        goto LABEL_955;
    }
    if (current_vehicle_paint_menu_choice < 2 || selected_garage_slot_2 != garage_last_io_kind || !is_garage_file_loaded ||
        garage_io_operation && current_vehicle_paint_menu_choice ^ 3 | garage_io_operation & 1)
        goto LABEL_956;
    vehicle_paint_menu_choice = 0;
    if ((uint32)(current_convoy_vehicle_choice - 11) < 0xFFFFFFF6)
        goto LABEL_956;
    value_209 = (uint32)(current_convoy_vehicle_choice - 1);
    if (current_vehicle_paint_menu_choice == 4) {
        if (!*(uint64 *)(garage_file_buffer + 1016 * value_209 + 16)) {
            text_31 = "Slot empty";
            goto LABEL_955;
        }
        memset((void *)(garage_file_buffer + 1016 * value_209 + 16), 0, 0x3F8u);
        has_unsaved_garage_changes = 1;
        ++garage_list_revision;
        goto LABEL_1084;
    }
    if (current_vehicle_paint_menu_choice != 3) {
        save_current_car_to_garage((int128 *)&vector_62, (void *)(uint32)(current_convoy_vehicle_choice - 1),
                                   *(double *)&frame_time_seconds_5);
        goto LABEL_956;
    }
    if ((uint32)request_garage_car_spawn(current_convoy_vehicle_choice - 1)) {
    LABEL_1084:
        play_ui_sound(3);
        goto LABEL_956;
    }
    text_31 = "Another car is being spawned";
    if (!*(uint64 *)(garage_file_buffer + 1016 * value_209 + 16))
        text_31 = "Slot empty";
LABEL_955:
    text_32 = translate_text(text_31);
    show_refusal_message(text_32);
LABEL_956:
    current_vehicle_shared_state = vehicle_shared_state;
    if (integrity_block_frame) {
        *(uint128 *)ymmword_2DF6C0.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF6C0.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF6A0.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF6A0.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF680.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF680.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF660.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF660.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF640.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF640.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF620.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF620.m256_f32[4] = 0u;
        *(uint128 *)ymmword_2DF600.m256_f32 = 0u;
        *(uint128 *)&ymmword_2DF600.m256_f32[4] = 0u;
        *(uint128 *)tracked_plate_vehicles[0].m256_f32 = 0u;
        *(uint128 *)&tracked_plate_vehicles[0].m256_f32[4] = 0u;
        if (AT(uint32, vehicle_shared_state, 3180) || AT(uint32, vehicle_shared_state, 3176) ||
            AT(uint128, vehicle_shared_state, 2968) != 0) {
            for (i17 = 800; i17; --i17) {
                *(uint32 *)current_vehicle_shared_state = 0;
                current_vehicle_shared_state += 4;
            }
        }
        goto LABEL_963;
    }
    value_49 = AT(uint64, vehicle_shared_state, 2960) == 0;
    *(uint64 *)vector_64.m256_f32 = vehicle_shared_state;
    if (value_49 && AT(uint128, vehicle_shared_state, 2968) != 0) {
        spawned_entity_slot = (uint128 *)(vehicle_shared_state + 2968);
        is_same_handle_2 = is_same_handle(vehicle_shared_state + 2968, &vector_62);
        current_vehicle_shared_state = *(uint64 *)vector_64.m256_f32;
        if (!is_same_handle_2) {
            value_217 = *(uint64 *)vector_64.m256_f32 + 2984LL;
            value_218 = 0;
            for (i18 = (uint64 *)(*(uint64 *)vector_64.m256_f32 + 2984LL);; i18 += 3) {
                if (value_218 == 8) {
                    LOW32(value_218) = (AT(uint32, current_vehicle_shared_state, 3176))++ & 7;
                    goto LABEL_1081;
                }
                if (is_same_handle(spawned_entity_slot, i18))
                    break;
                current_vehicle_shared_state = *(uint64 *)vector_64.m256_f32;
                ++value_218;
            }
            current_vehicle_shared_state = *(uint64 *)vector_64.m256_f32;
        LABEL_1081:
            value_230 = 24LL * (uint32)value_218;
            AT(uint128, value_217, value_230) = *spawned_entity_slot;
            *(uint32 *)(value_217 + value_230 + 16) = vehicle_secondary_color_value;
            *(uint32 *)(value_217 + value_230 + 20) = vehicle_primary_color_value;
        }
    }
    value_206 = 0;
    AT(uint128, current_vehicle_shared_state, 2968) = *(uint128 *)vector_62.m256_f32;
    while (value_206 != 8) {
        if (*(uint128 *)tracked_plate_vehicles[value_206].m256_f32 != 0) {
            apply_queued_plate((int64)&tracked_plate_vehicles[value_206]);
            current_vehicle_shared_state = *(uint64 *)vector_64.m256_f32;
        }
        ++value_206;
    }
    if (AT(uint32, current_vehicle_shared_state, 3180)) {
        pointer_11 = *(uint8 **)(current_vehicle_shared_state + 2960);
        if (get_entity_from_handle(&vector_62))
            model_record = find_model_record(&vector_62);
        else
            model_record = 0;
        value_219 = *(uint64 *)vector_64.m256_f32;
        if (pointer_11 != (uint8 *)model_record) {
            if (pointer_11) {
                pointer_11[21] = vehicle_primary_color_value;
                vehicle_primary_color_value = AT(uint32, value_219, 3192);
                if ((char)pointer_11[20] >= 0) {
                    pointer_11[20] = vehicle_secondary_color_value;
                    vehicle_secondary_color_value = AT(uint32, value_219, 3188);
                }
                if (pointer_11[22] <= 0x64u) {
                    vehicle_driving_entity_value = AT(uint32, value_219, 3196);
                    vehicle_driving_saved_value = vehicle_driving_entity_value;
                }
            }
            if (model_record) {
                AT(uint32, value_219, 3192) = vehicle_primary_color_value;
                vehicle_primary_color_value = AT(char, model_record, 21);
                value_220 = AT(char, model_record, 20);
                if (value_220 >= 0) {
                    AT(uint32, value_219, 3188) = vehicle_secondary_color_value;
                    vehicle_secondary_color_value = value_220;
                }
                if (AT(uint8, model_record, 22) <= 0x64u) {
                    amount_63 = AS_FLOAT(call_native_int(NATIVE_GET_VEHICLE_DIRT_LEVEL, (int128 *)&vector_62, 2, 0, 0, 0));
                    value_219 = *(uint64 *)vector_64.m256_f32;
                    *(uint32 *)(*(uint64 *)vector_64.m256_f32 + 3196LL) = vehicle_driving_saved_value;
                    if (amount_63 < 0.0 || amount_63 > 1.0)
                        value_221 = AT(uint8, model_record, 22);
                    else
                        value_221 = (int)(float)((float)(amount_63 * 100.0) + 0.5);
                    vehicle_driving_entity_value = value_221;
                    vehicle_driving_saved_value = value_221;
                }
            }
            AT(uint64, value_219, 2960) = model_record;
            ++game_native_call_count;
        }
        value_224 = value_219 + 23;
        value_225 = 0;
        while (value_225 < AT(uint32, value_219, 3180)) {
            value_226 = *(uint8 *)(value_219 + 40 * value_225 + 23);
            if (value_226) {
                spawned_entity_slot_2 = value_219 + 40 * value_225;
                value_227 = menu_frame_counter - AT(uint32, spawned_entity_slot_2, 16);
                value_49 = value_226 == 1;
                value_228 = 8;
                if (value_49)
                    value_228 = 30;
                if (value_227 >= value_228) {
                    entity_32 = get_entity_from_handle((uint64 *)spawned_entity_slot_2);
                    if (!entity_32 || value_227 > 0xB4 || (entity_33 = entity_32, AT(uint8, entity_32, 48) != 2) ||
                        is_same_handle(spawned_entity_slot_2, (uint64 *)(vehicle_shared_state + 2968)) && is_plate_skip_current_car) {
                        AT(uint8, spawned_entity_slot_2, 23) = 0;
                        goto LABEL_1065;
                    }
                    is_entity_vehicle_2 = is_entity_vehicle(entity_33);
                    value_219 = *(uint64 *)vector_64.m256_f32;
                    if (is_entity_vehicle_2) {
                        if (AT(uint8, spawned_entity_slot_2, 23) == 1) {
                            if (find_plate_material_data(entity_33, (int64 *)model_hash_5)) {
                                call_native_int(NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT, (int128 *)spawned_entity_slot_2, 2, 0, 0, 0);
                                AT(uint8, spawned_entity_slot_2, 23) = 2;
                                AT(uint32, spawned_entity_slot_2, 16) = menu_frame_counter;
                            }
                        LABEL_1065:
                            value_219 = *(uint64 *)vector_64.m256_f32;
                        } else {
                            value_229 = value_224;
                            do
                                value_49 = *(uint8 *)++value_229 == 32;
                            while (value_49);
                            set_number_plate_text_2 = set_number_plate_text(entity_33, value_229);
                            value_219 = *(uint64 *)vector_64.m256_f32;
                            if (set_number_plate_text_2)
                                AT(uint8, spawned_entity_slot_2, 23) = 0;
                        }
                    }
                }
            }
            ++value_225;
            value_224 += 40;
            continue;
        }
    }
LABEL_963:
    if ((uint32)get_theme_color(0, vehicle_primary_color_value == 11, (int *)model_hash_5)) {
        LOW8(vector_71.m256_f32[0]) = model_hash_5[2];
        BYTE1(vector_71.m256_f32[0]) = model_hash_5[1];
        BYTE2(vector_71.m256_f32[0]) = model_hash_5[0];
        draw_vehicle_glow_lights(&vector_62, (uint16 *)&vector_71);
    } else {
        draw_colored_vehicle_glow(&vector_62, vehicle_primary_color_value);
    }
    result = (uint32)vehicle_paint_menu_choice;
    if (vehicle_paint_menu_choice == 1) {
        memset(&tracked_entity_slot, 0, sizeof(tracked_entity_slot));
        vehicle_paint_menu_choice = 0;
        call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &tracked_entity_slot);
        if (get_entity_from_handle(&tracked_entity_slot)) {
            memset(&vector_71, 0, sizeof(vector_71));
            entity_31 = get_entity_from_handle(&tracked_entity_slot);
            value_207 = -1;
            pointer_10 = &vehicles_data_2ff7f0;
            for (i19 = 0; i19 != 8; ++i19) {
                if (*pointer_10) {
                    value_208 = value_207;
                    if (*((uint64 *)pointer_10 - 2) == *(uint64 *)tracked_entity_slot.m256_f32) {
                        value_208 = value_207;
                        if (*((uint64 *)pointer_10 - 1) == *(uint64 *)&tracked_entity_slot.m256_f32[2]) {
                            value_222 = (uint32)translate_text("again");
                            remove_vehicle_blip_record(i19, value_222);
                            play_ui_sound(3);
                            text_34 = "Personal vehicle mark removed";
                        LABEL_1046:
                            text_36 = translate_text(text_34);
                            return set_game_text_translated(text_36);
                        }
                    }
                } else {
                    value_208 = i19;
                }
                if (value_207 < 0)
                    value_207 = value_208;
                pointer_10 += 6;
            }
            if (entity_31 != 0 && value_207 >= 0) {
                vector_64 = tracked_entity_slot;
                get_entity_coords_2d(entity_31, (float *)&value_264);
                *(uint64 *)vector_58.m256_f32 = 1;
                *(uint64 *)&vector_58.m256_f32[2] = 1;
                *(uint64 *)&vector_58.m256_f32[4] = 1;
                *(uint64 *)&vector_58.m256_f32[6] = 1;
                vector_59 = v256_blendps(vector_58, vector_64, 15);
                wide_18 = vehicles_block_2c1290;
                *(uint128 *)vector_64.m256_f32 = value_264;
                model_hash_3 = vector_59;
                *(uint128 *)vector_59.m256_f32 = AT(uint32, entity_31, 120);
                *((uint64 *)&wide_18 + 1) = value_264;
                amount_93 = vector_59.m256_f32[0];
                value_267 = 0;
                call_native_guarded(NATIVE_BLIP_ADD_FOR_COORDS, &wide_18, 3u, &vector_71);
                amount_62 = vector_71.m256_f32[0];
                *(uint64 *)vector_71.m256_f32 = 0;
                text_38 = LOW32(amount_62);
                call_native_guarded(NATIVE_DOES_BLIP_EXIST, &text_38, 1u, &vector_71);
                write_log_line("pv coords blip %x exists %d at %d,%d", LOW32(amount_62), LOW8(vector_71.m256_f32[0]) & 1,
                               (int)vector_64.m256_f32[0], (int)vector_64.m256_f32[1]);
                if (amount_62 == 0.0) {
                    *(uint64 *)model_hash_5 = 3576200908LL;
                    *(uint64 *)vector_71.m256_f32 = 0;
                    *(uint128 *)&model_hash_5[8] = *(uint128 *)tracked_entity_slot.m256_f32;
                    *(uint128 *)&model_hash_5[24] = 0xD5287ECC;
                    wide_21 = 0u;
                    value_268 = 0;
                    call_native_guarded(NATIVE_BLIP_ADD_FOR_ENTITY, model_hash_5, 8u, &vector_71);
                    amount_62 = vector_71.m256_f32[0];
                    write_log_line("pv entity blip (key = style) %x", LOW32(vector_71.m256_f32[0]));
                }
                wide_13 = *(uint128 *)tracked_entity_slot.m256_f32;
                value_210 = 24LL * (uint32)value_207;
                *(float *)((char *)&personal_vehicle_blips + value_210 + 16) = amount_62;
                *(uint128 *)((char *)&personal_vehicle_blips + value_210) = wide_13;
                if (amount_62 != 0.0) {
                    game_global_pointer_6 = read_game_global_pointer(GAME_EB69488);
                    value_211 = 0;
                    value_212 = 0;
                    if (game_global_pointer_6) {
                        value_213 = AT(uint32, game_global_pointer_6, 12);
                        value_212 = 4096;
                        if (value_213 < 0x1000)
                            value_212 = value_213;
                    }
                    while (value_211 != value_212) {
                        vehicle_pool_entry = get_vehicle_pool_entry(value_211);
                        if (vehicle_pool_entry) {
                            if (AT(uint32, vehicle_pool_entry, 136) == -718766388 && !AT(uint64, vehicle_pool_entry, 192)) {
                                value_214 = AT(uint32, vehicle_pool_entry, 200);
                                if (value_214) {
                                    value_215 = 0;
                                    for (i20 = 16; i20 != 208; i20 += 24) {
                                        value_216 = *(uint32 *)((char *)&personal_vehicle_blips + i20);
                                        value_215 |= value_216 != 0 && value_216 >> 8 == value_211;
                                    }
                                    if (!value_215)
                                        goto LABEL_1041;
                                }
                            }
                        }
                        ++value_211;
                    }
                    value_214 = 0;
                LABEL_1041:
                    text_35 = "from the character's own PV blip";
                    *(uint64 *)model_hash_5 = LOW32(amount_62);
                    value_223 = 3576200908LL;
                    if (value_214)
                        value_223 = value_214;
                    *(uint64 *)&model_hash_5[8] = value_223;
                    if (!value_214)
                        text_35 = "default Personal Vehicle";
                    call_native_guarded(NATIVE_BLIP_SET_TEXT_BY_HASH, model_hash_5, 2u, &vector_71);
                    write_log_line("pv name %x (%s)", *(uint32 *)&model_hash_5[8], text_35);
                    call_native_guarded(NATIVE_SET_ENTITY_AS_MISSION_ENTITY, &model_hash_3, 4u, &vector_71);
                    call_native_int(NATIVE_SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER, (int128 *)&tracked_entity_slot, 3, 1, 0, 0);
                    call_native_int(NATIVE_SET_VEHICLE_IS_STOLEN, (int128 *)&tracked_entity_slot, 3, 0, 0, 0);
                    play_ui_sound(3);
                    text_34 = "Marked for this session: map blip, Personal vehicles list, kept in the world. Not added to your garage or "
                              "the Scooter Bros app";
                    goto LABEL_1046;
                }
                call_native_guarded(NATIVE_SET_ENTITY_AS_MISSION_ENTITY, &model_hash_3, 4u, &vector_71);
                call_native_int(NATIVE_SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER, (int128 *)&tracked_entity_slot, 3, 1, 0, 0);
                call_native_int(NATIVE_SET_VEHICLE_IS_STOLEN, (int128 *)&tracked_entity_slot, 3, 0, 0, 0);
                text_33 = "The game gave no blip";
            } else {
                text_33 = "Vehicle not found";
                if (entity_31)
                    text_33 = "All 8 personal vehicle marks used";
            }
        } else {
            text_33 = "No vehicle";
        }
        text_37 = translate_text(text_33);
        return show_refusal_message(text_37);
    }
    return result;
}

// Runs features of the car being driven, such as cruise control and its effects.
int64 update_current_vehicle_features(void) {
    int64 result, entity, entity_2, value_1, value_2, entity_3, current_current_vehicle_state, value_6, value_7,
        current_vehicle_feature_data, value_11, value_13, value_16, value_17;
    int64 current_vehicle_feature_data_2, value_18, current_vehicle_feature_data_3, i, j, value_21, value_22, value_23, value_24, value_25,
        k, value_35, value_36, value_37;
    int64 value_38, value_39, value_40, value_41, value_42, value_43, value_44;
    uint32 vehicle_seat_occupant, value_4, value_45, cos_approx_3, value_48, cos_approx_4;
    uint64 ped, cpu_timestamp, cpu_timestamp_2, value_46, model_hash;
    char value_3, value_8, value_14, value_26, value_27, value_28, value_30, value_32;
    float amount_1, amount_2, absolute_float_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11,
        amount_12, cos_approx_2;
    float amount_13, amount_14, probe_ground_height_2, amount_15, smoothstep_unit_2, amount_16, amount_17, amount_18, amount_19, amount_20,
        amount_21, smoothstep_unit_3, amount_22, amount_23;
    float amount_24, amount_25, amount_26, amount_27, amount_28;
    int value_5, value_10, value_12, sample_route_ahead_2, sample_route_ahead_3, route_marker_list, value_20, value_34;
    bool value_9, value_15, value_31, value_33;
    int128 wide_1, wide_2, wide_3, wide_4, job_entity, wide_5;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26;
    int64 value_19;
    uint8 value_29;
    int32 value_47;
    uint8 buffer_1[2504];
    uint128 buffer_2[2];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (vehicles_int_2f546c | vehicle_feature_hotkey_mode | cruise_control_switch ||
        (result = current_vehicle_state, *(uint64 *)current_vehicle_state) || AT(uint64, current_vehicle_state, 8)) {
        wide_5 = 0u;
        if (get_player_ped(&job_entity) && get_ped_vehicle(&job_entity, &wide_5) &&
            (entity = get_entity_from_handle(&wide_5), (uint32)is_entity_vehicle(entity)) &&
            (entity_2 = get_entity_from_handle(&wide_5)) != 0) {
            value_2 = entity_2;
            vehicle_seat_occupant = get_vehicle_seat_occupant(entity_2, 0, value_1);
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
            entity_3 = get_entity_from_handle(&job_entity);
            update_cruise_control(value_2, (int64 *)&wide_5, ped == entity_3, 0.0);
            value_3 = 1;
            if (ped == entity_3)
                clear_traffic_ahead(value_2, &wide_5, &job_entity);
        } else {
            value_3 = 0;
            update_cruise_control(0, (int64 *)&wide_5, 0, 0.0);
            value_2 = 0;
        }
        result = (uint32)vehicle_feature_hotkey_mode;
        if (value_3) {
            if (vehicle_feature_hotkey_mode && route_arrow_buffer && !is_game_input_blocked && (game_blocking_state_flags & 0xC) == 0) {
                cpu_timestamp = read_cpu_timestamp();
                value_4 = 20;
                if (!is_frame_rate_high)
                    value_4 = 10;
                if (menu_frame_counter - AT(uint32, current_vehicle_state, 32) >= value_4) {
                    AT(uint32, current_vehicle_state, 32) = menu_frame_counter;
                    collect_gps_route_points();
                }
                get_entity_coords_2d(value_2, &amount_25);
                if (vehicle_feature_hotkey_mode != 2) {
                    draw_route_markers(&amount_25);
                LABEL_34:
                    value_10 = vehicles_int_2ceca0;
                    wide_1 = (int64)(read_cpu_timestamp() - ((uint32)vehicles_int_2ceca0 + cpu_timestamp));
                    result = value_10 + (uint32)(wide_1 / 16);
                    vehicles_int_2ceca0 = value_10 + wide_1 / 16;
                    return result;
                }
                cpu_timestamp_2 = cpu_timestamp;
                value_43 = value_2;
                amount_1 = (*(uint64 *)GAME_EB9961C);
                current_current_vehicle_state = current_vehicle_state;
                value_5 = AT(uint32, current_vehicle_state, 28);
                value_6 = current_vehicle_state + 52;
                value_7 = current_vehicle_state + 52;
                *(float *)&value_48 = (*(uint64 *)GAME_EB9961C);
                get_distance_along_route(current_vehicle_state + 52, value_5, &amount_25, &amount_23);
                current_vehicle_feature_data = vehicle_feature_data;
                value_8 = 1;
                value_9 = 1;
                amount_27 = maxf(AT(float, current_current_vehicle_state, 40), amount_23) - amount_1;
                if (amount_1 >= 0.0) {
                    if (amount_27 >= 4.0) {
                        if (amount_27 <= 60.0) {
                            amount_2 = AT(float, vehicle_feature_data, 960);
                        } else {
                            amount_2 = 1000000000.0;
                            AT(uint32, vehicle_feature_data, 960) = 1315859240;
                        }
                    } else {
                        amount_2 = AT(float, current_current_vehicle_state, 44);
                        AT(float, vehicle_feature_data, 960) = amount_2;
                        AT(uint32, current_vehicle_feature_data, 964) = AT(uint32, current_current_vehicle_state, 48);
                    }
                    if (absolute_float_198274(amount_2 - AT(float, current_current_vehicle_state, 44)) >= 6.0 ||
                        (absolute_float_2 = absolute_float_198274(AT(float, current_vehicle_feature_data, 964) -
                                                                  AT(float, current_current_vehicle_state, 48)),
                         value_8 = 1, absolute_float_2 >= 6.0)) {
                        if ((uint32)(menu_frame_counter - AT(uint32, current_vehicle_feature_data, 980)) <= 0x3C) {
                            AT(uint32, current_vehicle_feature_data, 980) = menu_frame_counter;
                            value_9 = AT(uint8, current_vehicle_feature_data, 112) == 0;
                            goto LABEL_37;
                        }
                        value_8 = 0;
                    }
                }
                AT(uint32, current_vehicle_feature_data, 968) = 0;
                AT(uint8, current_vehicle_feature_data, 117) = 0;
                AT(uint16, current_vehicle_feature_data, 112) = 0;
                AT(uint32, current_vehicle_feature_data, 980) = menu_frame_counter;
                if (value_8) {
                LABEL_33:
                    cpu_timestamp = cpu_timestamp_2;
                    goto LABEL_34;
                }
            LABEL_37:
                vector_1 = (Vec128)value_48;
                value_11 = 0;
                vector_1.m128_f32[0] = *(float *)&value_48 + AT(float, current_vehicle_feature_data, 956);
                vector_2 = vector_1;
                vector_2.m128_f32[0] = vector_1.m128_f32[0] + -12.0;
                vector_1.m128_i32[0] = v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)0x41400000u, vector_1)).m128_u32[0];
                vector_3 = (Vec128)0x41000000u;
                vector_4.m128_i32[0] = 1082130432;
                vector_4.m128_i32[1] = 1082130432;
                vector_4.m128_i32[2] = 1082130432;
                vector_4.m128_i32[3] = 1082130432;
                AT(uint32, current_vehicle_feature_data, 956) = vector_1.m128_i32[0];
                amount_3 = amount_27 + -1.0;
                vector_5 = (Vec128)LOW32(amount_27);
                vector_5.m128_f32[0] = amount_27 + -1.0;
                vector_6 = vector_5;
                vector_6.m128_f32[0] = (float)(amount_27 + -1.0) * 0.5;
                vector_3.m128_i32[0] = minf(8.0, vector_6.m128_f32[0]);
                vector_23 = v_blendvps(vector_3, vector_4, v_cmpltss(vector_6, (Vec128)0x40800000u));
                if (value_9)
                    goto LABEL_38;
                amount_6 = AT(float, current_vehicle_feature_data, 20);
                value_15 = 1;
                amount_7 = AT(float, current_vehicle_feature_data, 24);
                amount_8 = (float)(amount_6 * (float)(*(float *)current_vehicle_feature_data - amount_25)) +
                           (float)((float)(AT(float, current_vehicle_feature_data, 4) - amount_26) * amount_7);
                AT(float, current_vehicle_feature_data, 28) = amount_8;
                if (amount_8 > 15.0)
                    value_15 = amount_8 < 40.0 && (float)((float)(amount_6 * AT(float, value_43, 80)) +
                                                          (float)(amount_7 * AT(float, value_43, 84))) < 0.90600002;
                value_26 = AT(uint8, current_vehicle_feature_data, 115) | value_15;
                AT(uint8, current_vehicle_feature_data, 115) = value_26;
                if (value_26 || AT(uint8, current_vehicle_feature_data, 116)) {
                    value_27 = 1;
                    amount_21 = *(float *)&value_48 * 9.0;
                    smoothstep_unit_3 = 0.0;
                LABEL_92:
                    amount_22 = (float)((float)(smoothstep_unit_3 - AT(float, current_vehicle_feature_data, 108)) * minf(amount_21, 1.0)) +
                                AT(float, current_vehicle_feature_data, 108);
                    AT(float, current_vehicle_feature_data, 108) = amount_22;
                    if (value_27 && amount_22 <= 0.0099999998) {
                        if (value_26) {
                            AT(uint32, current_vehicle_feature_data, 104) = AT(uint32, current_vehicle_feature_data, 32);
                            wide_3 = AT(uint128, current_vehicle_feature_data, 16);
                            AT(uint128, current_vehicle_feature_data, 72) = *(uint128 *)current_vehicle_feature_data;
                            AT(uint128, current_vehicle_feature_data, 88) = wide_3;
                            AT(uint8, current_vehicle_feature_data, 117) = 1;
                        }
                        AT(uint8, current_vehicle_feature_data, 112) = 0;
                        if (AT(uint8, current_vehicle_feature_data, 116) && AT(uint8, current_vehicle_feature_data, 113)) {
                            value_7 = current_vehicle_feature_data;
                            vector_26.m128_i32[0] = vector_5.m128_i32[0];
                            reset_route_marker_blend(current_vehicle_feature_data);
                            vector_5.m128_i32[0] = vector_26.m128_i32[0];
                            value_11 = 1;
                        }
                    }
                LABEL_38:
                    value_12 = AT(uint32, current_current_vehicle_state, 32);
                    if (AT(uint32, current_vehicle_feature_data, 976) == value_12) {
                    LABEL_48:
                        if ((uint32)value_11) {
                            value_16 = 888;
                            value_17 = 0;
                            amount_9 = (float)AT(char, current_vehicle_feature_data, 32);
                            vector_25.m128_f32[0] = AS_FLOAT(AT(uint32, current_vehicle_feature_data, 24) ^ 0x80000000) * amount_9;
                            amount_28 = amount_9 * AT(float, current_vehicle_feature_data, 20);
                            amount_10 = -1000000000.0;
                            while (value_17 != 4) {
                                vector_26.m128_f32[0] = amount_10;
                                current_vehicle_feature_data_2 = vehicle_feature_data;
                                amount_11 = (float)((uint32)value_17 >> 1);
                                amount_12 = (float)(value_17 & 1) + -0.5;
                                cos_approx_2 = (float)((float)(amount_11 + -0.5) * 1.9) + (float)(amount_12 * 0.55000001);
                                if (AT(uint8, current_vehicle_feature_data, 33)) {
                                    vector_24.m128_f32[0] = (float)((float)(amount_11 + 0.5) * 1.5707963) + (float)(amount_12 * 0.44999999);
                                    *(float *)&cos_approx_4 = cos_approx(vector_24.m128_f32[0] + -1.5707963) * 3.0;
                                    cos_approx_2 = cos_approx(vector_24.m128_f32[0]) * -1.2;
                                    amount_13 = vector_24.m128_f32[0];
                                } else {
                                    amount_13 = 1.5707963;
                                    *(float *)&cos_approx_4 = 0.0;
                                }
                                value_7 = current_vehicle_feature_data_2 + value_16;
                                value_11 = (int64)&value_44;
                                amount_14 = (float)(cos_approx_2 * 2.5) + -1.0;
                                AT(float, current_vehicle_feature_data_2, value_16) =
                                    (float)(amount_14 * vector_25.m128_f32[0]) +
                                    (float)((float)(4.0 * AT(float, current_vehicle_feature_data, 20)) +
                                            AT(float, current_vehicle_feature_data, 12));
                                *(float *)(current_vehicle_feature_data_2 + value_16 + 4) =
                                    (float)(amount_14 * amount_28) + (float)((float)(4.0 * AT(float, current_vehicle_feature_data, 24)) +
                                                                             AT(float, current_vehicle_feature_data, 16));
                                *(uint32 *)(current_vehicle_feature_data_2 + value_16 + 8) = AT(uint32, current_vehicle_feature_data, 8);
                                *(float *)(current_vehicle_feature_data_2 + value_16 + 12) =
                                    amount_13 * (float)AT(char, current_vehicle_feature_data, 32);
                                probe_ground_height_2 =
                                    probe_ground_height((float *)(current_vehicle_feature_data_2 + value_16), &value_44);
                                wide_2 = vector_26.m128_u32[0];
                                ++value_17;
                                *(float *)(current_vehicle_feature_data_2 + value_16 + 8) = *(float *)&cos_approx_4;
                                amount_10 = maxf(probe_ground_height_2, *(float *)&wide_2);
                                value_16 += 16;
                            }
                            value_18 = 0;
                            vector_25.m128_f32[0] = amount_10 + 3.8499999;
                            *(float *)&cos_approx_4 = (float)(amount_10 + 3.8499999) + -2.0;
                            vector_24.m128_f32[0] = (float)(amount_10 + 3.8499999) + 12.0;
                            vector_26.m128_i32[0] = 0;
                            while (value_18 != 64) {
                                current_vehicle_feature_data_3 = vehicle_feature_data;
                                value_7 = (int64)&value_46;
                                value_11 = (int64)&model_hash;
                                value_46 = *(uint64 *)(vehicle_feature_data + value_18 + 888);
                                cos_approx_3 = cos_approx_4;
                                model_hash = value_46;
                                value_47 = vector_24.m128_i32[0];
                                if ((uint32)cast_ray((int)&value_46, (int)&model_hash, 1, 0, (int)&vector_22, 0))
                                    vector_26.m128_i32[0] =
                                        minf((float)(vector_22.m128_f32[2] + -0.40000001) -
                                                 (float)((float)(vector_25.m128_f32[0] +
                                                                 *(float *)(current_vehicle_feature_data_3 + value_18 + 896)) +
                                                         1.25),
                                             vector_26.m128_f32[0]);
                                value_18 += 16;
                            }
                            current_vehicle_feature_data = vehicle_feature_data;
                            amount_15 = vector_26.m128_f32[0] + vector_25.m128_f32[0];
                            AT(uint32, vehicle_feature_data, 972) = vector_26.m128_f32[0] > -0.5;
                            AT(uint32, current_vehicle_feature_data, 952) = 0;
                            for (i = 896; i != 960; i += 16)
                                AT(float, current_vehicle_feature_data, i) = amount_15 + AT(float, current_vehicle_feature_data, i);
                        }
                        value_19 = AT(uint32, current_vehicle_state, 824) == 2;
                        smoothstep_unit_2 = ((float (*)())smoothstep_unit_198241)(value_7, value_11, (float)(80.0 - amount_27) * 0.015625);
                        for (j = 0; j != 3; ++j) {
                            value_20 = vehicles_data_27e414[3 * value_19 + j];
                            value_7 = (uint32)vehicles_data_27e414[j + 6] - value_20;
                            *((float *)&value_44 + j) = (float)(smoothstep_unit_2 * (float)(int)value_7) + (float)value_20;
                        }
                        vector_7 = (Vec128)value_48;
                        vector_7.m128_f32[0] = *(float *)&value_48 + AT(float, current_vehicle_feature_data, 952);
                        vector_8 = vector_7;
                        vector_8.m128_f32[0] = vector_7.m128_f32[0] / 1.2;
                        AT(uint32, current_vehicle_feature_data, 952) = vector_7.m128_i32[0];
                        if (vector_7.m128_f32[0] >= 0.69999999)
                            amount_16 = 1.0;
                        else
                            amount_16 = (float)vehicles_data_242f90[(int)(float)(vector_7.m128_f32[0] * 11.4) & 7] * 0.1;
                        amount_28 = amount_16;
                        amount_17 = vector_8.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_8)).m128_f32[0];
                        if (AT(uint8, current_vehicle_feature_data, 112))
                            value_21 = 4LL * (AT(uint32, current_vehicle_feature_data, 972) == 0) - 4;
                        else
                            value_21 = 0;
                        *(float *)&value_45 = amount_17 * 4.0;
                        value_22 = (int64)(float)(*((float *)&value_44 + 1) - 9.223372e18);
                        value_35 = (int64) * (float *)&value_44 |
                                   (int64)(float)(*(float *)&value_44 - 9.223372e18) & ((int64) * (float *)&value_44 >> 63);
                        vector_9.m128_i32[0] = 1065353216;
                        vector_9.m128_i32[1] = 1065353216;
                        vector_9.m128_i32[2] = 1065353216;
                        vector_9.m128_i32[3] = 1065353216;
                        value_36 = (int64) * ((float *)&value_44 + 1) | value_22 & ((int64) * ((float *)&value_44 + 1) >> 63);
                        value_37 = (int64)amount_24 | (int64)(float)(amount_24 - 9.223372e18) & ((int64)amount_24 >> 63);
                        vector_23.m128_f32[0] = (float)(vector_23.m128_f32[0] * vector_23.m128_f32[0]) + -0.40000001;
                        vector_10 = (Vec128)value_48;
                        vector_10.m128_f32[0] = *(float *)&value_48 * 6.0;
                        vector_24 = v_blendvps(vector_9, vector_10, v_cmpltss((Vec128)value_48, (Vec128)0x3E19999Au));
                        while (value_21 < AT(int, current_vehicle_feature_data, 968)) {
                            value_23 = 32LL * ((uint32)value_21 & ~((int)value_21 >> 31));
                            value_24 = current_vehicle_feature_data + value_23 + 120;
                            if (value_21 < 0) {
                                vector_14 = (Vec128)value_45;
                                vector_14.m128_f32[0] = *(float *)&value_45 - (float)(value_21 + 4);
                                vector_15 = vector_14;
                                vector_15.m128_f32[0] = (float)(vector_14.m128_f32[0] * 4.0) * (float)(1.0 - vector_14.m128_f32[0]);
                                vector_12 =
                                    (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, vector_14)) &
                                             *(uint128 *)&PUT_DOWN(v_cmpltss(vector_14, (Vec128)0x3F800000u)) & *(uint128 *)&vector_15);
                            } else {
                                vector_11 = (Vec128)0x3F400000u;
                                vector_12 = AS(Vec128, 0u);
                                vector_11.m128_f32[0] =
                                    (float)((float)(amount_27 - *(float *)(current_vehicle_feature_data + value_23 + 144)) * 0.050000001) +
                                    (float)(0.75 * AT(float, current_vehicle_feature_data, 956));
                                amount_18 = vector_11.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_11)).m128_f32[0];
                                vector_13 = vector_11;
                                if (amount_18 > 0.69999999) {
                                    vector_13.m128_f32[0] = absolute_float_198274(amount_18 + -0.85000002);
                                    vector_13.m128_f32[0] = ((float (*)())smoothstep_unit_198241)(
                                        value_7, value_22, (float)(vector_13.m128_f32[0] / -0.15000001) + 1.0);
                                    vector_12 = vector_13;
                                }
                            }
                            value_25 = current_vehicle_feature_data + 16 * value_21;
                            value_7 = value_25 + 952;
                            for (k = 0; k != 3; ++k)
                                *((float *)&value_46 + k) =
                                    (float)((float)(vector_12.m128_f32[0] * (float)(255.0 - *((float *)&value_44 + k))) * 0.55000001) +
                                    *((float *)&value_44 + k);
                            if (value_21 < 0) {
                                vector_18 = (Vec128)AT(uint64, current_vehicle_feature_data, 20);
                                vector_26 = vector_12;
                                value_22 = (int64)&model_hash;
                                model_hash = vector_18.m128_u64[0];
                                vector_25 = vector_18;
                                value_47 = 0;
                                vector_19 = (Vec128)0x3F000000u;
                                amount_20 = AT(float, value_25, 964);
                                vector_19.m128_f32[0] = (float)(vector_12.m128_f32[0] * 0.5) + 0.5;
                                *(float *)&cos_approx_4 = amount_28 * AT(float, current_vehicle_feature_data, 108);
                                vector_20 = vector_19;
                                vector_20.m128_f32[0] = vector_19.m128_f32[0] * *(float *)&cos_approx_4;
                                queue_route_arrow(value_7, &model_hash, (float *)&value_46, 0.0, amount_20, 2.5, AS(vec_f4, vector_20));
                                if ((float)(vector_26.m128_f32[0] * *(float *)&cos_approx_4) > 0.050000001) {
                                    value_7 = NATIVE_DRAW_LIGHT_WITH_RANGE;
                                    value_22 = (int64)&vector_22;
                                    vector_22 = AS(Vec128, 0u);
                                    vector_21.m128_i32[0] = -1085485875;
                                    vector_21.m128_i32[1] = -1085485875;
                                    vector_21.m128_i32[2] = -1085485875;
                                    vector_21.m128_i32[3] = -1085485875;
                                    value_38 = value_35;
                                    value_39 = value_36;
                                    value_40 = value_37;
                                    value_41 = 1088421888;
                                    value_42 = AS_UINT32((float)(vector_26.m128_f32[0] * 9.0) * *(float *)&cos_approx_4);
                                    vector_22 = v_movlhps(v_fmadd231ps((Vec128)AT(uint64, value_25, 952), vector_21, vector_25),
                                                          (Vec128)AT(uint32, value_25, 960));
                                    call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &vector_22, 7);
                                }
                            } else {
                                vector_16 = AS(Vec128, 0u);
                                if ((float)((float)((float)(*(float *)value_24 - amount_25) * AT(float, value_43, 80)) +
                                            (float)((float)(AT(float, value_24, 4) - amount_26) * AT(float, value_43, 84))) > 0.0) {
                                    vector_26 = vector_12;
                                    vector_16.m128_f32[0] = get_flat_distance_squared((float *)value_24, &amount_25);
                                    vector_12 = vector_26;
                                    vector_16 =
                                        (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)vector_23.m128_u32[0], vector_16)) & 0x3F800000);
                                }
                                value_7 = value_24;
                                value_22 = (int64)&vector_22;
                                vector_22.m128_i32[0] = AT(uint32, value_24, 12) ^ 0x80000000;
                                vector_22.m128_i32[1] = AT(uint32, value_24, 16) ^ 0x80000000;
                                vector_22.m128_i32[2] = AT(uint32, value_24, 20) ^ 0x80000000;
                                amount_19 = (float)((float)(vector_16.m128_f32[0] - AT(float, value_24, 28)) * vector_24.m128_f32[0]) +
                                            AT(float, value_24, 28);
                                vector_12.m128_f32[0] = (float)(vector_12.m128_f32[0] * 0.40000001) + 0.60000002;
                                AT(float, value_24, 28) = amount_19;
                                vector_17 = vector_12;
                                vector_17.m128_f32[0] = vector_12.m128_f32[0] * amount_19;
                                queue_route_arrow(value_24, &vector_22, (float *)&value_46, -1.5707963, 0.0, 1.8, AS(vec_f4, vector_17));
                            }
                            current_vehicle_feature_data = vehicle_feature_data;
                            ++value_21;
                        }
                        goto LABEL_33;
                    }
                    amount_4 = AT(float, current_current_vehicle_state, 40);
                    cos_approx_4 = value_11;
                    value_13 = AT(uint32, current_current_vehicle_state, 28);
                    vector_26.m128_i32[0] = vector_5.m128_i32[0];
                    sample_route_ahead_2 =
                        sample_route_ahead(value_6, value_13, &amount_25, buffer_1, 0x68u, amount_4, 2.0, -20.0, 190.0, 0.0);
                    amount_5 = vector_26.m128_f32[0];
                    sample_route_ahead_3 = sample_route_ahead_2;
                    AT(uint32, current_vehicle_feature_data, 976) = value_12;
                    vector_26.m128_i32[0] = minf(amount_5, 96.0);
                    if ((uint32)smooth_route_turns(buffer_1, sample_route_ahead_2, buffer_2)) {
                        if (!BYTE2(value_34)) {
                            AT(uint8, current_vehicle_feature_data, 114) = 0;
                            value_28 = AT(uint8, current_vehicle_feature_data, 112);
                            if (value_28) {
                                if (are_route_markers_close(current_vehicle_feature_data, buffer_2)) {
                                    AT(uint8, current_vehicle_feature_data, 116) = 0;
                                    AT(uint8, current_vehicle_feature_data, 113) = 0;
                                    goto LABEL_47;
                                }
                            } else if (AT(uint8, current_vehicle_feature_data, 117) &&
                                       are_route_markers_close(current_vehicle_feature_data + 72, buffer_2)) {
                                goto LABEL_47;
                            }
                            value_30 = AT(uint8, current_vehicle_feature_data, 113);
                            if (value_30) {
                                value_31 = !are_route_markers_close(current_vehicle_feature_data + 36, buffer_2);
                                value_32 = 1;
                                if (!value_31)
                                    value_32 = value_30 + 1;
                            } else {
                                value_32 = 1;
                            }
                            AT(uint8, current_vehicle_feature_data, 113) = value_32;
                            wide_4 = buffer_2[1];
                            AT(uint128, current_vehicle_feature_data, 36) = buffer_2[0];
                            AT(uint128, current_vehicle_feature_data, 52) = wide_4;
                            AT(uint32, current_vehicle_feature_data, 68) = value_34;
                            if (value_28) {
                                value_33 = 1;
                                if ((uint8)value_32 <= 2u)
                                    value_33 = AT(float, current_vehicle_feature_data, 28) < -5.0;
                                AT(uint8, current_vehicle_feature_data, 116) |= value_33;
                            } else if ((uint8)value_32 >= 2u) {
                                reset_route_marker_blend(current_vehicle_feature_data);
                                cos_approx_4 = 1;
                            }
                            goto LABEL_47;
                        }
                        AT(uint8, current_vehicle_feature_data, 115) |= AT(uint8, current_vehicle_feature_data, 112) != 0;
                        value_14 = 0;
                    } else {
                        value_14 = (AT(uint8, current_vehicle_feature_data, 114) < 0x63u) + AT(uint8, current_vehicle_feature_data, 114);
                    }
                    AT(uint8, current_vehicle_feature_data, 114) = value_14;
                    AT(uint8, current_vehicle_feature_data, 113) = 0;
                LABEL_47:
                    value_7 = current_vehicle_feature_data + 120;
                    route_marker_list = build_route_marker_list((uint128 *)(current_vehicle_feature_data + 120),
                                                                AT(uint32, current_vehicle_feature_data, 968), buffer_1,
                                                                sample_route_ahead_3, vector_23.m128_f32[0], vector_26.m128_f32[0]);
                    current_vehicle_feature_data = vehicle_feature_data;
                    value_11 = cos_approx_4;
                    AT(uint32, vehicle_feature_data, 968) = route_marker_list;
                    goto LABEL_48;
                }
                value_29 = AT(uint8, current_vehicle_feature_data, 114);
                if (value_29 >= 8u || amount_8 > 180.0) {
                    value_27 = 1;
                    amount_21 = *(float *)&value_48 * 5.0;
                    smoothstep_unit_3 = 0.0;
                    if (value_29 > 7u)
                        goto LABEL_92;
                } else {
                    vector_26.m128_f32[0] = amount_3;
                    smoothstep_unit_3 = ((float (*)())smoothstep_unit_198241)(value_7, 0, (float)(amount_8 + -15.0) / 7.5);
                    if (smoothstep_unit_3 > 0.99900001) {
                        vector_5.m128_i32[0] = vector_26.m128_i32[0];
                        value_11 = 0;
                        goto LABEL_122;
                    }
                    vector_5.m128_i32[0] = vector_26.m128_i32[0];
                    value_11 = 0;
                    amount_21 = *(float *)&value_48 * 5.0;
                }
                if (AT(float, current_vehicle_feature_data, 108) <= smoothstep_unit_3) {
                    value_27 = 0;
                    goto LABEL_92;
                }
            LABEL_122:
                AT(float, current_vehicle_feature_data, 108) = smoothstep_unit_3;
                goto LABEL_38;
            }
        }
    }
    return result;
}

extern Vec256 ymmword_2F9168;
extern Vec256 ymmword_2F9188;

// Probably: applies a chosen 1 to 7 mode to the current vehicle and sets flags on it.
char update_vehicle_surface_effect(int arg_1, char arg_2) {
    int64 ped_weapon_value, current_vehicle_surface_effect_choice, entity, entity_2, ped_weapon_value_2, entity_3, value_1,
        weapon_info_pointer, i, weapon_info_pointer_2, value_3, value_4, ped_weapon_value_3, entity_extension;
    int64 ped_weapon_value_4, entity_extension_2, current_vehicle_surface_effect_choice_2, ped_weapon_value_5, entity_5,
        weapon_info_pointer_3;
    int value_2, entity_4, value_5, value_7, value_8, value_10, value_12;
    float amount_1, amount_2, amount_3, amount_4;
    uint32 random_number, value_11;
    int16 value_6, value_9;
    int128 job_entity, wide_1;
    float *parameter_entry;
    float *pointer_1;
    float *parameter_entry_2;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;

    LOW8(ped_weapon_value) = arg_1 == 0;
    current_vehicle_surface_effect_choice = 0;
    if (arg_1 != 0 && (arg_2 & 0x55) == 0 && vehicle_surface_effect_choice > 0) {
        LOW8(ped_weapon_value) = vehicle_surface_effect_choice;
        if (vehicle_surface_effect_choice <= 7)
            current_vehicle_surface_effect_choice = (uint32)vehicle_surface_effect_choice;
    }
    if ((uint32)current_vehicle_surface_effect_choice || *(uint64 *)&ymmword_2F9168.m256_f32[4]) {
        wide_1 = 0u;
        if ((uint32)current_vehicle_surface_effect_choice && get_player_ped(&job_entity) && get_ped_vehicle(&job_entity, &wide_1) &&
            (entity = get_entity_from_handle(&wide_1)) != 0) {
            entity_2 = entity;
            if ((uint32)is_entity_vehicle(entity)) {
                ped_weapon_value_2 = get_ped_weapon_value_1b9d0d(entity_2);
                goto LABEL_15;
            }
        } else {
            entity_2 = 0;
        }
        ped_weapon_value_2 = 0;
    LABEL_15:
        LOW8(ped_weapon_value) = LOW8(ymmword_2F9168.m256_f32[4]);
        if (*(uint64 *)&ymmword_2F9168.m256_f32[4]) {
            if ((uint32)current_vehicle_surface_effect_choice == 0 || ped_weapon_value_2 != *(uint64 *)&ymmword_2F9168.m256_f32[4] ||
                (uint64)wide_1 != *(uint64 *)ymmword_2F9168.m256_f32 ||
                (LOW8(ped_weapon_value) = BYTE8(wide_1), *((uint64 *)&wide_1 + 1) != *(uint64 *)&ymmword_2F9168.m256_f32[2])) {
                entity_5 = entity_2;
                entity_3 = get_entity_from_handle(&vehicles_block_2f9168);
                ped_weapon_value = get_ped_weapon_value_1b9d0d(entity_3);
                value_1 = *(uint64 *)&ymmword_2F9168.m256_f32[4];
                if (ped_weapon_value == *(uint64 *)&ymmword_2F9168.m256_f32[4]) {
                    current_vehicle_surface_effect_choice_2 = current_vehicle_surface_effect_choice;
                    if (is_surface_effect_engaged) {
                        weapon_info_pointer = get_weapon_info_pointer(entity_3);
                        value_1 = *(uint64 *)&ymmword_2F9168.m256_f32[4];
                        weapon_info_pointer_3 = weapon_info_pointer;
                    } else {
                        weapon_info_pointer_3 = 0;
                    }
                    for (i = 0; i != 8; i += 4) {
                        parameter_entry = (float *)find_parameter_entry(value_1, *(uint32 *)((char *)&vehicles_data_2438a8 + i));
                        if (parameter_entry) {
                            if (*parameter_entry == *(float *)((char *)&vehicles_block_2f9168 + i + 44))
                                *parameter_entry = *(float *)((char *)&vehicles_block_2f9168 + i + 36);
                        }
                    }
                    LOW8(ped_weapon_value) = weapon_info_pointer_3;
                    current_vehicle_surface_effect_choice = current_vehicle_surface_effect_choice_2;
                    if (weapon_info_pointer_3) {
                        ped_weapon_value = AT(uint64, weapon_info_pointer_3, 104);
                        AT(float, ped_weapon_value, 536) = ymmword_2F9188.m256_f32[5];
                    }
                }
                entity_2 = entity_5;
                *(uint128 *)&ymmword_2F9188.m256_f32[6] = 0u;
                *(uint128 *)&vehicles_long_2f91b0 = 0u;
                *(uint128 *)ymmword_2F9188.m256_f32 = 0u;
                *(uint128 *)&ymmword_2F9188.m256_f32[4] = 0u;
                *(uint128 *)ymmword_2F9168.m256_f32 = 0u;
                *(uint128 *)&ymmword_2F9168.m256_f32[4] = 0u;
            }
        }
        if (ped_weapon_value_2) {
            value_2 = (*(uint64 *)GAME_EB99610);
            if (*(uint64 *)&ymmword_2F9168.m256_f32[6] == ped_weapon_value_2 && *(uint128 *)ymmword_2F9168.m256_f32 == wide_1) {
                *(float *)&ped_weapon_value = ymmword_2F9188.m256_f32[0];
            } else {
                *(uint64 *)&ymmword_2F9168.m256_f32[6] = ped_weapon_value_2;
                *(uint128 *)ymmword_2F9168.m256_f32 = wide_1;
                LOW32(ped_weapon_value) = (*(uint64 *)GAME_EB99610);
                LOW32(ymmword_2F9188.m256_f32[0]) = (*(uint64 *)GAME_EB99610);
            }
            if ((uint32)((*(uint64 *)GAME_EB99610) - ped_weapon_value) >= 0x3E8) {
                weapon_info_pointer_2 = get_weapon_info_pointer(entity_2);
                entity_extension_2 = get_entity_extension(entity_2, 0x10u);
                ped_weapon_value = get_entity_extension(entity_2, 0x2Eu);
                weapon_info_pointer_3 = weapon_info_pointer_2;
                if (weapon_info_pointer_2) {
                    ped_weapon_value_5 = ped_weapon_value;
                    pointer_1 = (float *)((char *)&vehicles_data_2841e0 + 12 * (int)current_vehicle_surface_effect_choice);
                    pointer_5 = pointer_1;
                    if ((uint32)current_vehicle_surface_effect_choice) {
                        amount_1 = *pointer_1;
                        value_12 = value_2;
                        value_3 = *(uint64 *)&ymmword_2F9168.m256_f32[4];
                        current_vehicle_surface_effect_choice_2 = current_vehicle_surface_effect_choice;
                        value_4 = 0;
                        *(float *)&entity_5 = amount_1 * 1.0000001;
                        while (value_4 != 8) {
                            parameter_entry_2 =
                                (float *)find_parameter_entry(ped_weapon_value_2, *(uint32 *)((char *)&vehicles_data_2438a8 + value_4));
                            entity_4 = 1065353217;
                            if (value_4)
                                entity_4 = entity_5;
                            if (parameter_entry_2) {
                                amount_2 = *parameter_entry_2;
                                if (value_3 != ped_weapon_value_2 || amount_2 != *(float *)((char *)&vehicles_block_2f9168 + value_4 + 44))
                                    *(float *)((char *)&vehicles_block_2f9168 + value_4 + 36) = amount_2;
                                *(uint32 *)((char *)&vehicles_block_2f9168 + value_4 + 44) = entity_4;
                                *(uint32 *)parameter_entry_2 = entity_4;
                            }
                            value_4 += 4;
                        }
                        LOW32(current_vehicle_surface_effect_choice) = current_vehicle_surface_effect_choice_2;
                        pointer_1 = pointer_5;
                        value_2 = value_12;
                        *(uint64 *)&ymmword_2F9168.m256_f32[4] = ped_weapon_value_2;
                    }
                    pointer_2 = *(float **)(weapon_info_pointer_3 + 104);
                    pointer_3 = pointer_2;
                    *(float *)&entity_5 = pointer_2[133];
                    *(float *)&weapon_info_pointer_3 = pointer_2[236];
                    amount_3 = pointer_2[130];
                    random_number = get_random_number();
                    if (*(float *)&entity_5 <= 0.1) {
                        if (*(float *)&entity_5 <= 0.0 && HIGH32(vehicles_long_2f91a8)) {
                            value_7 = *((uint8 *)pointer_1 + 9);
                            HIGH32(vehicles_long_2f91a8) = 0;
                            LOW32(ymmword_2F9188.m256_f32[7]) = value_2 + value_7;
                            value_5 = *((uint8 *)pointer_1 + 8);
                            value_8 = (int)(float)((float)((float)value_5 * minf(1.0, *(float *)&weapon_info_pointer_3)) + 0.5);
                            LOW32(vehicles_long_2f91a8) = value_8;
                        } else {
                            value_8 = vehicles_long_2f91a8;
                            LOW8(value_5) = *((uint8 *)pointer_1 + 8);
                        }
                        ped_weapon_value_3 = ped_weapon_value_5;
                        if (value_8 > (uint8)value_5) {
                            value_8 = (uint8)value_5;
                            LOW32(vehicles_long_2f91a8) = (uint8)value_5;
                        }
                        value_6 = 0;
                        if (value_8 > 0 && value_2 - LOW32(ymmword_2F9188.m256_f32[7]) >= 0) {
                            if ((current_vehicle_surface_effect_choice & 0xFFFFFFFE) == 6 || *(float *)&weapon_info_pointer_3 > 0.1) {
                                LOW32(vehicles_long_2f91a8) = value_8 - 1;
                                LOW32(ymmword_2F9188.m256_f32[7]) =
                                    *((uint8 *)pointer_5 + 9) + value_2 + random_number % *((uint8 *)pointer_5 + 9);
                                value_6 = 1;
                            } else {
                                LOW32(vehicles_long_2f91a8) = 0;
                            }
                        }
                    } else {
                        LOW8(value_5) = *((uint8 *)pointer_1 + 8);
                        ped_weapon_value_3 = ped_weapon_value_5;
                        value_6 = 0;
                        vehicles_long_2f91a8 = 0x100000000LL;
                    }
                    if ((uint32)vehicles_long_2f91b0 && LOW32(amount_3) != LOW32(ymmword_2F9188.m256_f32[6])) {
                        value_9 = 4;
                        if (*(float *)&weapon_info_pointer_3 > 0.02 && *(float *)&entity_5 <= 0.0) {
                            if ((uint8)value_5) {
                                value_9 = 516;
                                if ((uint32)(current_vehicle_surface_effect_choice - 8) >= 0xFFFFFFFE) {
                                    value_10 = *((uint8 *)pointer_5 + 10);
                                    value_9 = ((++HIGH32(vehicles_long_2f91b0) % value_10 == 0) << 9) + 516;
                                }
                            }
                        }
                        value_6 |= value_9;
                    }
                    ymmword_2F9188.m256_f32[6] = amount_3;
                    LOW32(vehicles_long_2f91b0) = 1;
                    if ((uint32)current_vehicle_surface_effect_choice && pointer_3[134] < 0.60000002) {
                        if (!is_surface_effect_engaged) {
                            is_surface_effect_engaged = 1;
                            ymmword_2F9188.m256_f32[5] = pointer_3[134];
                        }
                        pointer_3[134] = 0.60000002;
                    }
                    entity_extension = entity_extension_2;
                    pointer_4 = pointer_3;
                    ped_weapon_value_4 = ped_weapon_value_3;
                    if ((uint32)is_valid_pointer(entity_extension_2))
                        LOW32(ped_weapon_value) = AT(uint32, entity_extension, 212);
                    else
                        LOW32(ped_weapon_value) = 0;
                    if ((int)current_vehicle_surface_effect_choice >= 4 && *(float *)&entity_5 > 0.5 &&
                        (int)ped_weapon_value > surface_effect_last_value && surface_effect_last_value > 0 &&
                        *(float *)&weapon_info_pointer_3 > 0.5)
                        surface_effect_active_at = menu_frame_counter;
                    surface_effect_last_value = ped_weapon_value;
                    if ((value_6 & 1) != 0) {
                        LOW8(ped_weapon_value) = (uint8)pointer_5;
                        amount_4 = pointer_5[1];
                        if (amount_4 > *(float *)&weapon_info_pointer_3)
                            pointer_4[236] = amount_4;
                        pointer_4[280] = 0.0;
                    }
                    value_11 = value_6 & 0x600;
                    if (value_11) {
                        LOW32(ped_weapon_value) = is_valid_pointer(ped_weapon_value_4);
                        if ((uint32)ped_weapon_value)
                            atomic_or((volatile int32 *)(ped_weapon_value_4 + 596), value_11);
                    }
                } else {
                    vehicles_long_2f91b0 = 0;
                    *(uint128 *)&ymmword_2F9188.m256_f32[6] = 0u;
                }
            }
        }
    }
    return ped_weapon_value;
}

// Changes the game's burnout values and puts them back when switched off.
char update_burnout_tuning() {
    bool value_1;
    int64 model_info, model_info_2, value_2, model_info_3, value_4, game_global_pointer, value_5, value_6, value_8, value_9, value_11,
        game_global_pointer_2, current_burnout_float_backup, value_12;
    int64 i, value_14, j, text, value_17, model_info_4, value_19, value_20, value_21, game_global_pointer_3;
    uint64 value_3, value_7, value_10, k, value_18;
    char result;
    int128 wide_1, wide_2;
    int value_13, value_15, value_16;
    Vec256 vector_1;
    int64 *pointer_1;
    uint64 *pointer_2;

    if (int_2f4b5c)
        value_1 = integrity_block_frame == 0;
    else
        value_1 = 0;
    if (value_1 || is_burnout_tuning_applied)
        model_info = get_model_info_by_hash(37821276);
    else
        model_info = 0;
    model_info_2 = model_info;
    if (model_info != vehicles_long_2f63d8) {
        is_burnout_tuning_applied = 0;
        vehicles_long_2f63d8 = 0;
        model_info_2 = 0;
    }
    if (model_info_2 || !value_1 || model_info == 0) {
        result = value_1 || model_info_2 == 0;
        if (!result) {
            game_global_pointer_3 = read_game_global_pointer(GAME_EB7DFA0);
            game_global_pointer_2 = read_game_global_pointer(GAME_EB7DFB8);
            current_burnout_float_backup = burnout_float_backup;
            value_12 = (uint32)(is_burnout_tuning_applied - 1);
            for (i = 16LL * (uint32)is_burnout_tuning_applied; i; i -= 16) {
                is_burnout_tuning_applied = value_12;
                value_12 = (uint32)(value_12 - 1);
                wide_1 = *(uint32 *)(current_burnout_float_backup + i - 8);
                pointer_1 = *(int64 **)(current_burnout_float_backup + i - 16);
                *(uint32 *)pointer_1 = wide_1;
            }
            if (game_global_pointer_3) {
                for (i = 0; game_global_pointer_2 && (uint32)i <= 0x1FF; i = (uint32)(value_21 + 1)) {
                    value_21 = i;
                    value_13 = *(uint8 *)(game_global_pointer_3 + ((uint32)i >> 3) + 1088);
                    if (_bittest(&value_13, i & 7))
                        value_14 = *(uint64 *)game_global_pointer_2;
                    else
                        value_14 = 0;
                    if ((uint32)is_valid_pointer(value_14)) {
                        for (j = 0; j != 3; ++j) {
                            if (AT(uint32, value_14, 560) == vehicles_data_27e8a0[j]) {
                                pointer_1 = &text;
                                memset(&vector_1, 0, sizeof(vector_1));
                                wide_2 = AT(uint32, game_global_pointer_2, 584);
                                text = AT(uint64, game_global_pointer_2, 576);
                                value_15 = wide_2;
                                value_16 = 0;
                                value_17 = 1056964608;
                                call_native_guarded(NATIVE_REMOVE_PARTICLE_FX_IN_RANGE, &text, 3u, &vector_1);
                            }
                        }
                    }
                    game_global_pointer_2 += 4256;
                }
            }
            result = write_log_line("burnouts: game values back", pointer_1, i, value_12);
            vehicles_long_2f63d8 = 0;
        }
    } else {
        vehicles_long_2f63d8 = model_info;
        value_2 = 0;
        *(uint128 *)vector_1.m256_f32 = 0u;
        while (value_2 != 3) {
            value_19 = value_2;
            model_info_3 = get_model_info_by_hash(vehicles_data_27e8a0[value_2]);
            if (model_info_3) {
                value_3 = 0;
                model_info_4 = model_info_3;
                while (value_3 < AT(uint16, model_info_3, 64)) {
                    pointer_2 = *(uint64 **)(AT(uint64, model_info_3, 56) + 8 * value_3);
                    value_4 = pointer_2[11];
                    game_global_pointer = pointer_2[6];
                    if (!value_3 || (AT(uint8, value_4, 387) & 1) != 0) {
                        value_5 = pointer_2[10];
                        if (AT(float, value_5, 736) == AT(float, value_5, 748)) {
                            value_6 = 0;
                            value_20 = AT(uint8, value_4, 387) & 1;
                            value_18 = value_3;
                            while (value_6 != 12) {
                                override_float_with_backup((float *)(value_5 + 736 + value_6),
                                                           *(float *)(value_5 + 736 + value_6) + *(float *)(value_5 + 736 + value_6));
                                value_6 += 4;
                            }
                            scale_all_entry_distances(value_5 + 72);
                            if ((uint32)is_valid_pointer(game_global_pointer)) {
                                value_7 = 0;
                                value_21 = value_4;
                                game_global_pointer_3 = game_global_pointer;
                                while (value_7 < AT(uint16, game_global_pointer, 24)) {
                                    value_8 = AT(uint64, game_global_pointer, 16);
                                    value_9 = 24 * value_7;
                                    value_10 = 0;
                                    value_11 = *(uint64 *)(value_8 + 24 * value_7);
                                    while (value_10 < *(uint16 *)(value_8 + value_9 + 8)) {
                                        scale_entry_distances(value_11, *(uint32 *)(value_8 + value_9 + 16));
                                        ++value_10;
                                        value_11 += 48;
                                    }
                                    value_4 = value_21;
                                    game_global_pointer = game_global_pointer_3;
                                    ++value_7;
                                }
                            }
                            if (value_4 != *(uint64 *)&vector_1.m256_f32[2 * value_20]) {
                                for (k = 0; k < AT(uint16, value_4, 400); ++k)
                                    scale_all_entry_distances(*(uint64 *)(AT(uint64, value_4, 392) + 8 * k) + 8LL);
                            }
                            value_3 = value_18;
                            *(uint64 *)&vector_1.m256_f32[2 * value_20] = value_4;
                            model_info_3 = model_info_4;
                        }
                    }
                    ++value_3;
                }
            }
            value_2 = value_19 + 1;
        }
        return write_log_line("burnouts: %u values ours", is_burnout_tuning_applied);
    }
    return result;
}

// ============================================================================
//  Seats And Occupants
// ============================================================================

// Gets the handle of the vehicle a ped is in.
int64 get_ped_vehicle(int128 *job_entity, uint64 *pointer_1) {
    int64 value_1, value_2, value_3;
    int128 wide_1;
    uint64 buffer_1[4];

    wide_1 = *job_entity;
    value_3 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_with_result(NATIVE_GET_VEHICLE_PED_IS_USING, &wide_1, 3, (char *)buffer_1);
    value_1 = buffer_1[0];
    *pointer_1 = buffer_1[0];
    value_2 = buffer_1[1];
    pointer_1[1] = buffer_1[1];
    return value_1 | value_2;
}

// Returns the pool index of the ped in a seat.
int64 get_vehicle_seat_occupant(int64 entity, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    uint32 value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = game_4029D0(AT(uint32, entity, 156), arg_1, arg_2, value_1);
    value_3 = 0x1FFFF;
    if (value_2 != 0 && (int)arg_1 < 16)
        return *(uint32 *)(value_2 + 4LL * (int)arg_1 + 132) & 0x1FFFF;
    return value_3;
}

// Remembers a cab with no driving seat and tells the player.
int64 mark_cab_without_seat(int64 arg_1) {
    int64 value_1, value_2;
    uint8 *text;

    value_1 = 0;
    while (value_1 != 16) {
        value_2 = data_2d8f10[value_1++];
        if (!value_2 || value_2 == arg_1) {
            data_2d8f10[value_1 - 1] = arg_1;
            break;
        }
    }
    text = translate_text("No driving seat here. Try another cab.");
    return show_refusal_message(text);
}

// Reads how many seats a vehicle's model has.
int64 get_vehicle_seat_count(int64 entity) {
    int64 value_1, result, value_2;

    value_1 = game_422430(AT(uint32, entity, 156));
    result = 0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 1648);
        if (value_2)
            return AT(uint8, value_2, 2109);
        value_2 = AT(uint64, value_1, 1640);
        if (value_2)
            return AT(uint8, value_2, 2109);
    }
    return result;
}

// Puts the player into a chosen vehicle seat.
int64 warp_player_into_seat(int128 *job_entity, int64 entity, int arg_1, double amount_1, double amount_2) {
    int64 value_1, game_global_pointer;
    int vehicle_seat_occupant;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    write_log_line("warp veh %x seat %d", entity, arg_1);
    get_entity_script_handle(entity, &vehicles_block_2d9770);
    set_ped_seat_config_flag(job_entity, arg_1 >= 0);
    seat_warp_vehicle = entity;
    int_2d9798 = arg_1;
    vehicle_seat_occupant = get_vehicle_seat_occupant(entity, (uint32)(arg_1 + 1), value_1);
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (!game_global_pointer || vehicle_seat_occupant != (AT(uint32, game_global_pointer, 156) & 0x1FFFF)) {
        retry_seat_warp(job_entity);
        has_pending_seat_warp = 1;
        int_2d9780 = LOW32(amount_1);
        int_2d9784 = LOW32(amount_2);
        int_2d9788 = AT(uint32, entity, 120);
    }
    return play_ui_sound(3);
}

// Switches ped config flag 51 on or off.
int64 set_ped_seat_config_flag(int128 *job_entity, uint32 arg_1) {
    int64 result, value_1, value_2;
    int128 wide_1;
    uint8 buffer_1[48];

    wide_1 = *job_entity;
    value_1 = 51;
    value_2 = arg_1;
    memset(buffer_1, 0, 32);
    result = call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, &wide_1, 4u, buffer_1);
    int_2d97a0 = arg_1;
    return result;
}

// Sends the ped into the stored vehicle seat by native.
int64 retry_seat_warp(uint128 *pointer_1) {
    int64 result, value_1;
    uint128 buffer_1[2];
    uint8 buffer_2[32];

    buffer_1[0] = *pointer_1;
    buffer_1[1] = vehicles_block_2d9770;
    value_1 = int_2d9798;
    memset(buffer_2, 0, sizeof(buffer_2));
    result = call_native_guarded(NATIVE_SET_PED_INTO_VEHICLE, buffer_1, 5u, buffer_2);
    int_2d979c = 0;
    return result;
}

// Returns a free passenger or driver seat.
int64 find_free_vehicle_seat(int64 entity, int arg_1, int arg_2) {
    int64 value_1;
    uint32 vehicle_seat_count, i, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    vehicle_seat_count = get_vehicle_seat_count(entity);
    if (arg_1) {
        if (!arg_2 || (uint32)get_vehicle_seat_occupant(entity, 0, value_1) != 0x1FFFF) {
            for (i = 0;; ++i) {
                value_2 = i + 1;
                if (i + 1 >= vehicle_seat_count || value_2 > 0xF)
                    break;
                if ((uint32)get_vehicle_seat_occupant(entity, value_2, value_1) == 0x1FFFF)
                    return i;
            }
        }
        return (uint32)-99;
    } else {
        return vehicle_seat_count != 0 ? -1 : 0xFFFFFF9D;
    }
}

// Checks that no player or mission ped sits in any vehicle seat.
int64 are_vehicle_seats_clear(int64 entity) {
    int64 value_1, game_global_pointer, game_global_pointer_2;
    uint32 i, vehicle_seat_occupant;
    uint64 ped;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    for (i = 0; i != 16; ++i) {
        vehicle_seat_occupant = get_vehicle_seat_occupant(entity, i, value_1);
        if (vehicle_seat_occupant == 0x1FFFF)
            ped = 0;
        else
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
        game_global_pointer_2 = read_game_global_pointer(GAME_B4F6398);
        LOW8(value_1) = ped != 0 && game_global_pointer_2 != 0;
        if ((uint8)value_1 == 1) {
            if (*(uint8 *)(game_global_pointer_2 + (AT(uint32, ped, 156) & 0x1FFFF)) > 4u)
                continue;
        } else if (!ped) {
            continue;
        }
        if (ped == game_global_pointer || !(uint32)is_entity_population_type(ped, 1u))
            return i >= 0x10;
    }
    return i >= 0x10;
}

// Returns the living ambient driver of a vehicle.
uint64 get_vehicle_driver_ped(int64 entity, uint128 *pointer_1, int64 arg_1, int64 arg_2) {
    uint32 vehicle_seat_occupant;
    uint64 ped, ped_2, result;
    int64 entity_2;

    vehicle_seat_occupant = get_vehicle_seat_occupant(entity, 0, arg_1);
    if (vehicle_seat_occupant == 0x1FFFF) {
        *pointer_1 = 0u;
        return 0;
    }
    ped = get_ped_by_pool_index(vehicle_seat_occupant);
    *pointer_1 = 0u;
    if (!ped)
        return 0;
    ped_2 = ped;
    if (!(uint32)is_entity_population_type(ped, 1u) || is_entity_type_state_three(ped_2))
        return 0;
    get_entity_script_handle(ped_2, pointer_1);
    entity_2 = get_entity_from_handle(pointer_1);
    result = 0;
    if (entity_2 == ped_2)
        return ped_2;
    return result;
}

// Checks the first seat of a vehicle holds the given ped.
int64 is_ped_vehicle_driver(int64 entity, int64 entity_2) {
    int64 value_1;
    int64 result;

    result = 0;
    LOW8(value_1) = entity == 0 || entity_2 == 0;
    if (!(uint8)value_1)
        return (uint32)get_vehicle_seat_occupant(entity, 0, value_1) == (AT(uint32, entity_2, 156) & 0x1FFFF);
    return result;
}

// Thunk that returns the vehicle of a ped.
int64 get_ped_vehicle_thunk(int64 job_entity, int64 text) {
    return get_ped_vehicle((int128 *)job_entity, (uint64 *)text);
}

// Returns the one based seat of a ped in a vehicle, or 0.
int64 get_occupant_seat_number(uint64 *pointer_1, uint64 *pointer_2, int arg_1) {
    int64 entity, value_1, entity_2;
    uint32 value_2, value_4;
    int value_3, vehicle_seat_count;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    entity = get_entity_from_handle(pointer_1);
    entity_2 = get_entity_from_handle(pointer_2);
    value_2 = 0;
    if (entity != 0 && entity_2 != 0 && AT(uint8, entity_2, 48) == 2) {
        value_3 = AT(uint32, entity, 156) & 0x1FFFF;
        if (value_3 != 0x1FFFF) {
            if (arg_1) {
                vehicle_seat_count = get_vehicle_seat_count(entity_2);
                if ((uint32)(vehicle_seat_count - 17) < 0xFFFFFFF0)
                    return value_2;
            } else {
                vehicle_seat_count = 1;
            }
            value_2 = 0;
            value_4 = 0;
            while (vehicle_seat_count != value_4) {
                if ((uint32)get_vehicle_seat_occupant(entity_2, value_4, value_1) == value_3) {
                    if (value_2)
                        return 0;
                    value_2 = ++value_4;
                } else {
                    ++value_4;
                }
            }
        }
    }
    return value_2;
}

// ============================================================================
//  Handling And Physics
// ============================================================================

// Clears the state of the cab takeover.
void reset_taxi_ride_state(int arg_1) {
    int_2cea44 = 0;
    long_2cea30 = 0;
    int_2cea3c = 0;
    long_2cea54 = 0;
    int_2cea4c = 0;
    taxi_ride_reason = arg_1;
    taxi_driver_handle = 0u;
}

// Probably: returns a vehicle's model hash if a native confirms its kind.
int64 get_taxi_model_if_cab(int64 entity) {
    int64 entity_model_hash;

    if ((uint32)is_entity_vehicle(entity) && !(uint32)is_entity_owned_by_online(entity) &&
        (entity_model_hash = get_entity_model_hash(entity)) != 0)
        return entity_model_hash & -(call_native_with_arguments(NATIVE_IS_THIS_MODEL_A_TRAIN, 1u, entity_model_hash, 0, 0, 0) & 1);
    else
        return 0;
}

// Makes the cab driver get out and gives up after a time.
int64 update_taxi_driver_exit(int128 *pointer_1, int arg_1) {
    int64 entity, result, value_1, value_2;
    int128 wide_1;
    uint8 *text;
    uint128 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    entity = get_entity_from_handle(&taxi_driver_handle);
    if ((uint32)is_entity_vehicle(entity) && get_entity_model_hash(entity) == long_2cea20 &&
        (result = is_entity_owned_by_online(entity), !(uint32)result)) {
        if (!HIGH32(long_2cea54)) {
            result = get_vehicle_seat_occupant(entity, 0, value_1);
            if ((uint32)result == 0x1FFFF) {
                wide_1 = *pointer_1;
                buffer_1[1] = taxi_driver_handle;
                buffer_1[0] = wide_1;
                value_2 = -1;
                result = call_native_no_result_buffer(NATIVE_SET_PED_INTO_VEHICLE, buffer_1, 5);
                HIGH32(long_2cea54) = 1;
            }
        }
        int_2cea38 += arg_1;
        if ((uint32)int_2cea38 >= 0x5DC) {
            if (HIGH32(long_2cea54)) {
                mark_cab_without_seat(long_2cea20);
            } else {
                text = translate_text("The driver could not leave the cab.");
                show_refusal_message(text);
            }
            reset_taxi_ride_state(taxi_ride_reason);
        }
    } else {
        reset_taxi_ride_state(taxi_ride_reason);
    }
    return result;
}

// Limits a speed to between zero and about 69 metres per second.
vec_f4 clamp_speed_value(vec_f4 _XMM0_in, double amount_1, vec_f4 _XMM2_in) {
    Vec128 _XMM0 = {.f4 = _XMM0_in};
    Vec128 _XMM2 = {.f4 = _XMM2_in};
    Vec128 vector_1;

    vector_1 = (Vec128)0x428AE38Eu;
    vector_1.m128_i32[0] = minf(69.444443, _XMM0.m128_f32[0]);
    return AS(vec_f4, v_andnps(v_cmpltss(_XMM0, (Vec128)0), vector_1));
}

// Tells whether a handle equals the stored one.
int64 is_locked_target_entity(uint64 *pointer_1) {
    int64 result;

    result = 0;
    if (vehicles_byte_2e3510) {
        if (protected_vehicle_handles == *pointer_1)
            return vehicles_long_2e3508 == pointer_1[1];
    }
    return result;
}

// Adds speed to a vehicle along its forward direction.
int64 boost_vehicle_forward(uint64 *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_1;
    uint32 value_2;
    Vec128 vector_2, vector_3;
    int128 wide_1, wide_2;
    uint64 buffer_1[4];

    vector_3 = vector_1;
    result = get_entity_from_handle(pointer_1);
    if (result) {
        value_1 = result;
        if (AT(uint8, result, 48) == 2) {
            wide_1 = *(uint128 *)pointer_1;
            wide_2 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_1, 3u, buffer_1);
            *(float *)&value_2 = (float)(vector_3.m128_f32[0] * AT(float, value_1, 88)) + *(float *)&buffer_1[1];
            vector_2.m128_i32[0] = vector_3.m128_i32[0];
            vector_2.m128_i32[1] = vector_3.m128_i32[0];
            vector_2.m128_i32[2] = vector_3.m128_i32[0];
            vector_2.m128_i32[3] = vector_3.m128_i32[0];
            *(uint64 *)&wide_2 = v_fmadd213ps(vector_2, (Vec128)AT(uint64, value_1, 80), (Vec128)buffer_1[0]).m128_u64[0];
            *((uint64 *)&wide_2 + 1) = value_2;
            return call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4u, buffer_1);
        }
    }
    return result;
}

// Adds upward velocity to an entity.
int64 launch_entity_upward(int128 *pointer_1) {
    int128 wide_1, wide_2;
    uint64 buffer_1[6];

    wide_1 = *pointer_1;
    wide_2 = 0u;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_1, 3u, buffer_1);
    *(uint64 *)&wide_2 = buffer_1[0];
    *((float *)&wide_2 + 2) = *(float *)&buffer_1[1] + 8.0;
    HIGH32(wide_2) = 0;
    return call_native_guarded(NATIVE_SET_ENTITY_VELOCITY, &wide_1, 4u, buffer_1);
}

// Probably: looks a hash up in a game table and returns its array and count.
int64 find_handling_array(uint32 arg_1, int *pointer_1) {
    int64 game_global_pointer, value_1, value_2, value_3;
    int value_4;

    game_global_pointer = read_game_global_pointer(GAME_D17DC10);
    value_1 = 0;
    if (arg_1 >= 2 && game_global_pointer && (*(uint64 *)GAME_D17DC18))
        value_1 = *(uint64 *)(game_global_pointer + 8LL * (arg_1 % (*(uint64 *)GAME_D17DC18)));
    value_2 = 0;
    while ((uint32)is_valid_pointer(value_1)) {
        if (*(uint32 *)value_1 == arg_1) {
            value_2 = AT(uint64, value_1, 8);
            break;
        }
        value_1 = AT(uint64, value_1, 16);
    }
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    value_3 = AT(uint64, value_2, 64);
    if (!(uint32)is_valid_pointer(value_3))
        return 0;
    value_4 = 128;
    if (AT(uint32, value_2, 60) < 0x80u)
        value_4 = AT(uint32, value_2, 60);
    *pointer_1 = value_4;
    return value_3;
}

extern Vec256 ymmword_2ED2B0;
extern Vec256 ymmword_2ED290;

// Removes the UFO object and returns the player to the previous vehicle.
int64 turn_off_ufo(int64 model_hash) {
    int64 entity, entity_2, result;

    entity = get_entity_from_handle(&ufo_craft_entity);
    entity_2 = get_entity_from_handle(&ymmword_2ED290.m256_f32[4]);
    int_2ed2d0 = 0;
    if (entity)
        call_native_int(NATIVE_DETACH_ENTITY, (int128 *)&ufo_craft_entity, 4, 1, 1, 0);
    remove_from_spawned_list(&ufo_craft_entity);
    delete_tracked_entity(&ufo_craft_entity, 4u);
    if (entity_2 && AT(uint8, entity_2, 48) == 2)
        set_entity_invincible(entity_2, (int64)&ymmword_2ED290.m256_f32[4], 1);
    if (!(uint32)delete_entity_by_handle_15446a(&ymmword_2ED290.m256_f32[4], model_hash)) {
        delete_entity_by_handle_15446a(&previous_vehicle_handle, model_hash);
        previous_vehicle_handle = *(uint128 *)&ymmword_2ED290.m256_f32[4];
    }
    result = write_log_line("ufo off (st %d)", LOW32(ymmword_2ED290.m256_f32[0]));
    *(uint128 *)ymmword_2ED2B0.m256_f32 = 0u;
    *(uint128 *)&ymmword_2ED2B0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_2ED290.m256_f32 = 0u;
    *(uint128 *)&ymmword_2ED290.m256_f32[4] = 0u;
    is_ufo_active = 0;
    return result;
}

// Puts back the original vtable after no contact mode.
int64 restore_vehicle_contact_table(void) {
    int64 result;
    int current_vehicle_contact_table_address;

    result = get_entity_from_handle(&contact_hooked_vehicle_handle);
    if (contact_hooked_vehicle != 0 && result != 0) {
        result = AT(uint64, result, 56);
        if (result == contact_hooked_vehicle) {
            result = *(uint64 *)contact_hooked_vehicle;
            if (*(uint8 **)contact_hooked_vehicle == &vehicle_contact_hook_table) {
                current_vehicle_contact_table_address = vehicle_contact_table_address;
                *(uint64 *)contact_hooked_vehicle = vehicle_contact_table_address;
                result = write_log_line("nocontact off: vtable %x back", current_vehicle_contact_table_address);
            }
        }
    }
    contact_hooked_vehicle = 0;
    contact_hooked_vehicle_handle = 0u;
    return result;
}

// Probably: adds or removes a special recipe on a car and refills it.
char set_vehicle_nitrous_recipe(int128 *pointer_1, int arg_1) {
    int64 entity, entity_2, value_1, vehicle_recipe_value_2;
    uint32 vehicle_recipe_value, current_nitrous_recipe_choice;
    Vec256 vector_1;
    int128 wide_1;

    if (arg_1 && has_vehicle_nitrous_recipe(pointer_1)) {
        LOW8(entity) = refill_vehicle_boost_gauge(pointer_1);
    } else {
        vehicle_recipe_value = get_vehicle_recipe_value(pointer_1, 0xCF237743);
        wide_1 = *pointer_1;
        memset(&vector_1, 0, sizeof(vector_1));
        entity = get_entity_from_handle(pointer_1);
        if (entity) {
            LOW8(entity) = arg_1 != 0;
            if ((arg_1 != 0) == (vehicle_recipe_value != 1484464372)) {
                if (arg_1) {
                    entity_2 = get_entity_from_handle(pointer_1);
                    LOW32(entity) = is_protagonist_model_vehicle(entity_2, -819759293);
                    if (!(uint32)entity) {
                        vehicles_long_2f01e0 = *(uint64 *)pointer_1;
                        value_1 = *((uint64 *)pointer_1 + 1);
                        nitrous_recipe_choice = vehicle_recipe_value;
                        vehicles_long_2f01e8 = value_1;
                        if (vehicle_recipe_value) {
                            vehicle_recipe_value_2 = vehicle_recipe_value;
                            call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &wide_1, 3u, &vector_1);
                        }
                        vehicle_recipe_value_2 = 1484464372;
                        LOW8(entity) = call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, &vector_1);
                    }
                } else {
                    current_nitrous_recipe_choice = 0;
                    if (vehicles_long_2f01e0 == *(uint64 *)pointer_1) {
                        current_nitrous_recipe_choice = 0;
                        if (vehicles_long_2f01e8 == *((uint64 *)pointer_1 + 1))
                            current_nitrous_recipe_choice = nitrous_recipe_choice;
                    }
                    vehicle_recipe_value_2 = 1484464372;
                    LOW8(entity) = call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &wide_1, 3u, &vector_1);
                    if (current_nitrous_recipe_choice) {
                        vehicle_recipe_value_2 = current_nitrous_recipe_choice;
                        LOW8(entity) = call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, &vector_1);
                    }
                    nitrous_recipe_choice = 0;
                }
            }
        }
    }
    return entity;
}

// Probably: checks the car's recipe value equals the expected one.
int64 has_vehicle_nitrous_recipe(int64 text) {
    return (uint32)get_vehicle_recipe_value(text, 0xCF237743) == 1484464372;
}

// Raises the current boost value of the vehicle to its maximum.
int64 refill_vehicle_boost_gauge(uint64 *pointer_1) {
    int64 result;
    float amount_1;

    result = get_entity_from_handle(pointer_1);
    if (result) {
        if (AT(uint8, result, 48) == 2) {
            result = get_entity_extension(result, 0x12u);
            if (result) {
                amount_1 = AT(float, result, 168);
                if (amount_1 > 0.0 && amount_1 > AT(float, result, 164))
                    AT(float, result, 164) = amount_1;
            }
        }
    }
    return result;
}

// Sets the eight handling percentages back to defaults.
int64 reset_handling_sliders(void) {
    int64 i, result;
    int value_1;

    for (i = 0; i != 32; i += 4) {
        value_1 = 100;
        if (i == 24)
            value_1 = 0;
        *(uint32 *)((char *)&vehicle_handling_slider_values + i) = value_1;
    }
    result = 0;
    handling_loaded_model = 0;
    is_handling_reset_requested = 1;
    handling_slider_state = 0;
    return result;
}

// Moves an invincibility or similar protection to the current vehicle and restores the old one.
char apply_vehicle_protection(uint32 arg_1, int64 *pointer_1, int arg_2) {
    int64 entity, value_1;
    char is_entity_vehicle_2, result;
    int is_entity_in_effect_list_2;
    int64 *pointer_2;

    entity = get_entity_from_handle(pointer_1);
    if (entity)
        is_entity_vehicle_2 = is_entity_vehicle(entity);
    else
        is_entity_vehicle_2 = 0;
    value_1 = 3LL * arg_1;
    pointer_2 = &protected_vehicle_handles[value_1];
    if (LOW8(protected_vehicle_handles[value_1 + 2])) {
        if (!get_entity_from_handle(&protected_vehicle_handles[value_1])) {
        LABEL_18:
            *((uint8 *)pointer_2 + 16) = 0;
            goto LABEL_19;
        }
        if (*((uint8 *)pointer_2 + 16)) {
            if (!is_vehicle_protection_off(arg_1, pointer_2))
                *((uint8 *)pointer_2 + 17) = 0;
            if (*((uint8 *)pointer_2 + 16)) {
                if (arg_2 && (!is_entity_vehicle_2 || *pointer_1 == *pointer_2 && pointer_1[1] == pointer_2[1]))
                    return set_vehicle_protection_flag(arg_1, 1u);
                if (*((uint8 *)pointer_2 + 17))
                    is_entity_in_effect_list_2 = 1;
                else
                    is_entity_in_effect_list_2 = is_entity_in_effect_list(16 * (uint32)(arg_1 != 0) + 1, pointer_2);
                set_vehicle_protection_flag(arg_1, is_entity_in_effect_list_2);
                goto LABEL_18;
            }
        }
    }
LABEL_19:
    result = is_entity_vehicle_2 & (arg_2 != 0);
    if (result == 1) {
        *pointer_2 = *pointer_1;
        pointer_2[1] = pointer_1[1];
        *((uint8 *)pointer_2 + 16) = 1;
        result = is_vehicle_protection_off(arg_1, pointer_1);
        *((uint8 *)pointer_2 + 17) = result;
        if (*((uint8 *)pointer_2 + 16))
            return set_vehicle_protection_flag(arg_1, 1u);
    }
    return result;
}

// Records a position and heading and places an object there.
int64 place_oriented_zone_object(int arg_1, float amount_1, float amount_2, double amount_3, float amount_4, float amount_5) {
    int64 value_1;
    double atan2_approx_2;
    float amount_6;

    value_1 = 24LL * arg_1;
    *(float *)((char *)&oriented_zone_table + value_1) = amount_1;
    *(float *)((char *)&oriented_zone_table + value_1 + 4) = amount_2;
    *(uint32 *)((char *)&oriented_zone_table + value_1 + 8) = LOW32(amount_3);
    *(float *)((char *)&oriented_zone_table + value_1 + 12) = amount_4;
    *(float *)((char *)&oriented_zone_table + value_1 + 16) = amount_5;
    *((uint8 *)&oriented_zone_table + value_1 + 21) = 1;
    amount_6 = amount_5 + -0.20999999;
    atan2_approx_2 =
        AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(*(uint64 *)&amount_3 ^ 0x8000000080000000LL)), AS(vec_f4, *(double *)&amount_4)));
    return set_entity_position(&driving_zone_objects[arg_1], amount_1, amount_2, amount_6, *(float *)&atan2_approx_2 + 1.5707963);
}

// Returns a point's absolute offsets in a zone's local axes.
int64 get_offset_in_zone_axes(int arg_1, float *pointer_1, float *pointer_2, float *pointer_3) {
    int64 result;
    float amount_1, amount_2, amount_3, amount_4;

    result = 24LL * arg_1;
    amount_1 = pointer_1[1] - *(float *)((char *)&oriented_zone_table + result + 4);
    amount_2 = *(float *)((char *)&oriented_zone_table + result + 12);
    amount_3 = *(float *)((char *)&oriented_zone_table + result + 8);
    amount_4 = *pointer_1 - *(float *)((char *)&oriented_zone_table + result);
    *pointer_2 = (float)(amount_4 * amount_3) + (float)(amount_1 * amount_2);
    *pointer_3 = (float)(amount_4 * amount_2) - (float)(amount_1 * amount_3);
    *pointer_2 = maxf(AS_FLOAT(*(uint32 *)pointer_2 ^ 0x80000000), *pointer_2);
    *pointer_3 = maxf(AS_FLOAT(*(uint32 *)pointer_3 ^ 0x80000000), *pointer_3);
    return result;
}

// Resets the changed handling fields to their original values.
void restore_handling_sliders(int64 entity) {
    uint32 value_1;
    int64 i;
    float amount_1;
    int value_2;
    int *current_handling_original_values;
    uint64 *pointer_1;

    current_handling_original_values = (int *)&handling_original_values;
    value_1 = 0;
    for (i = 0; i != 32; i += 4) {
        pointer_1 = *(uint64 **)((char *)&saved_handling_values + i * 2);
        if (pointer_1 && pointer_1 == find_entity_component_by_type(entity, (int)(&pointer_224970)[i + 1])) {
            amount_1 = 0.0;
            if (i != 24)
                amount_1 = 1.0;
            apply_handling_multiplier(*(uint64 *)((char *)&saved_handling_values + i * 2), value_1, amount_1);
        }
        *(uint64 *)((char *)&saved_handling_values + i * 2) = 0;
        value_2 = 0;
        if (i != 24)
            value_2 = 1065353216;
        *current_handling_original_values++ = value_2;
        ++value_1;
    }
}

// Applies a slider value to the matching handling fields.
float *apply_handling_multiplier(int64 entity_component, uint32 arg_1, float amount_1) {
    int64 value_1, value_3;
    float amount_2, amount_3, amount_4;
    int value_2;
    float *handling_field_pointer;
    float *result;

    value_1 = 0;
    amount_4 = amount_1;
    value_3 = (int)arg_1;
    while (get_handling_field_pointer(entity_component, arg_1, value_1, &value_2)) {
        handling_field_pointer = (float *)get_handling_field_pointer(entity_component, arg_1, value_1, &value_2);
        amount_2 = handling_base_multipliers[4 * (int)arg_1 + value_1];
        if (arg_1 == 6) {
            *handling_field_pointer = amount_2 + amount_4;
        } else {
            amount_3 = amount_2 * amount_4;
            *handling_field_pointer = amount_3;
            if (arg_1 == 7 && amount_3 > 0.001)
                handling_field_pointer[1] = 1.0 / amount_3;
        }
        ++value_1;
    }
    result = handling_original_values;
    handling_original_values[value_3] = amount_4;
    return result;
}

// Returns the address and count of a handling field.
int64 get_handling_field_pointer(int64 entity_component, int arg_1, int arg_2, uint32 *pointer_1) {
    int64 value_1, value_2, value_3;
    uint16 value_4, value_5;
    int value_6;
    uint16 *pointer_2;

    *pointer_1 = 0;
    if (!entity_component)
        return 0;
    pointer_2 = (uint16 *)&(&pointer_224970)[4 * arg_1];
    value_1 = 167;
    if (!_bittest64(&value_1, arg_1)) {
        value_2 = pointer_2[6];
        value_3 = AT(uint64, entity_component, value_2);
        if (value_3) {
            value_4 = *(uint16 *)(entity_component + value_2 + 8);
            value_5 = 4;
            if (value_4 < 4u)
                value_5 = value_4;
            value_6 = value_5;
        } else {
            value_6 = 0;
        }
        *pointer_1 = value_6;
        if (arg_2 >= value_6)
            return 0;
        entity_component = (uint32)pointer_2[7] * arg_2 + value_3;
        return entity_component + pointer_2[8];
    }
    *pointer_1 = 1;
    if (!arg_2)
        return entity_component + pointer_2[8];
    return 0;
}

// Reads current and original handling values into a display buffer.
float *read_handling_values(int64 entity, int64 arg_1) {
    int value_1, value_3;
    int64 value_2, entity_2, value_4;
    float amount_1, amount_2;
    uint64 *current_saved_handling_values;
    float *current_handling_base_multipliers;
    float *result;
    uint64 *entity_component;
    float *handling_field_pointer;
    float *pointer_1;
    float *pointer_2;

    AT(uint32, arg_1, 64) = 0;
    entity_2 = entity;
    value_1 = 0;
    current_saved_handling_values = &saved_handling_values;
    current_handling_base_multipliers = (float *)&handling_base_multipliers;
    value_2 = 0;
    result = (float *)(uint32)handling_loaded_model;
    value_4 = arg_1;
    pointer_2 = (float *)(arg_1 + 32);
    AT(uint32, arg_1, 68) = handling_loaded_model;
    while (value_2 != 8) {
        entity_component = find_entity_component_by_type(entity_2, (int)(&pointer_224970)[value_2 * 4 + 1]);
        handling_field_pointer = (float *)get_handling_field_pointer(entity_component, value_1, 0, &value_3);
        if (handling_field_pointer) {
            amount_1 = *handling_field_pointer;
            pointer_1 = pointer_2;
            result = &pointer_2[value_2];
            pointer_2[value_2] = amount_1;
            if ((uint64 *)*current_saved_handling_values == entity_component)
                result = current_handling_base_multipliers;
            amount_2 = *result;
            pointer_1[value_2 - 8] = *result;
            if (value_2 == 6 || amount_2 > 0.000099999997) {
                result = (float *)(uint32)(1 << value_1);
                AT(uint32, value_4, 64) |= (uint32)result;
            }
        } else {
            result = pointer_2;
            pointer_2[value_2] = 0.0;
            result[value_2 - 8] = 0.0;
        }
        ++value_2;
        ++value_1;
        ++current_saved_handling_values;
        current_handling_base_multipliers += 4;
    }
    return result;
}

// Returns the name of a handling slider.
const char *get_handling_slider_name(int arg_1) {
    if (arg_1 > 7)
        return "Top speed";
    else
        return (&pointer_224970)[4 * arg_1];
}

// Reads the matching state native and returns true if unset.
int64 is_vehicle_protection_off(int arg_1, int64 tracked_entity_slot) {
    bool value_1;
    int64 value_2;

    value_1 = arg_1 == 0;
    value_2 = NATIVE_GET_VEHICLE_TYRES_CAN_BURST;
    if (value_1)
        value_2 = NATIVE_GET_ENTITY_CAN_BE_DAMAGED;
    return (call_native_int(value_2, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1) == 0;
}

// Sets invincibility or the other protection on a stored vehicle.
int64 set_vehicle_protection_flag(uint32 arg_1, uint32 arg_2) {
    int64 value_1;

    value_1 = NATIVE_SET_VEHICLE_TYRES_CAN_BURST;
    if (!arg_1)
        value_1 = NATIVE_SET_ENTITY_INVINCIBLE;
    return call_native_int(value_1, (int128 *)&protected_vehicle_handles[3 * arg_1], 3, arg_1 ^ arg_2, 0, 0);
}

// Drives to the waypoint and stops on arrival, with notices.
char update_auto_drive_task(int128 *job_entity, int64 arg_1) {
    int current_auto_drive_mode, waypoint_position, value_2, value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 value_1, value_6;
    char *text;
    uint8 *text_2;
    uint8 *text_3;
    char buffer_1[32];
    uint32 buffer_2[10];

    current_auto_drive_mode = auto_drive_mode;
    LOW8(waypoint_position) = auto_drive_applied_mode;
    if (auto_drive_mode == auto_drive_applied_mode) {
        LOW8(waypoint_position) = auto_drive_mode == 0;
        if (auto_drive_mode != 0 && auto_drive_mode < 3) {
            waypoint_position = menu_frame_counter / 0x1Eu;
            if (!(menu_frame_counter % 0x1Eu)) {
                waypoint_position = get_waypoint_position(&value_6);
                if (waypoint_position) {
                    if ((float)((float)((float)(*(float *)&value_6 - *(float *)arg_1) * (float)(*(float *)&value_6 - *(float *)arg_1)) +
                                (float)((float)(*((float *)&value_6 + 1) - AT(float, arg_1, 4)) *
                                        (float)(*((float *)&value_6 + 1) - AT(float, arg_1, 4)))) < 16.0)
                        auto_drive_mode = 0;
                }
            }
        }
        return waypoint_position;
    }
    if (auto_drive_applied_mode) {
        get_vehicle_model_class_values(job_entity, &value_4, &value_5);
        LOW8(waypoint_position) = value_4;
        if (value_4 == 251 || value_4 == 172)
            LOW8(waypoint_position) = call_native_with_format(NATIVE_CLEAR_PED_TASKS_ADVANCED, job_entity, data_27918c, 7, 0);
    }
    auto_drive_applied_mode = current_auto_drive_mode;
    if (current_auto_drive_mode) {
        get_ped_vehicle(job_entity, &wide_5);
        if (wide_5 == 0) {
            if (has_free_task_slots()) {
                if (current_auto_drive_mode > 2) {
                LABEL_23:
                    if (current_auto_drive_mode == 3) {
                        LOW8(waypoint_position) = call_native_with_format(NATIVE_TASK_WANDER_WITH_FLAGS, job_entity, (uint8 *)"W", 4, 0);
                        return waypoint_position;
                    }
                LABEL_25:
                    wide_4 = 0u;
                    wide_2 = 0u;
                    wide_3 = 0u;
                    wide_1 = *job_entity;
                    value_1 = value_6;
                    value_2 = buffer_2[0];
                    value_3 = 0;
                    *(uint64 *)&wide_2 = ((uint8)(current_auto_drive_mode == 2) << 23) + 1065353216LL;
                    LOW8(waypoint_position) = call_native_with_result(NATIVE_TASK_SHARK_CIRCLE_COORD, &wide_1, 6, buffer_1);
                    return waypoint_position;
                }
                if ((uint32)get_waypoint_position(&value_6)) {
                    if ((uint32)get_ground_height_at(buffer_2, AS_DOUBLE((uint64)(uint32)value_6), AS_DOUBLE((uint64)HIGH32(value_6)),
                                                     1500.0) != 2)
                        buffer_2[0] = AT(uint32, arg_1, 8);
                    goto LABEL_25;
                }
                text = "Set a waypoint first";
                text_2 = translate_text("Set a waypoint first");
                set_game_text_translated(text_2);
            } else {
                text = "Game task pool is full";
            }
        } else {
            text = "In a vehicle";
        }
        text_3 = translate_text(text);
        if (text_3) {
            auto_drive_applied_mode = 0;
            auto_drive_mode = 0;
            LOW8(waypoint_position) = show_refusal_message(text_3);
            return waypoint_position;
        }
        goto LABEL_23;
    }
    return waypoint_position;
}

// Sets a vehicle's angular velocity relative to its orientation.
int64 spin_vehicle(uint64 *pointer_1, float amount_1, vec_f4 vector_1_in, float amount_2, float amount_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_1, value_2;
    Vec128 vector_2, vector_3;
    uint32 value_3;
    float amount_4, amount_5, amount_6, amount_7, amount_8;
    int128 wide_1, wide_2, wide_3, wide_4;

    amount_6 = amount_3;
    amount_7 = amount_2;
    vector_3 = vector_1;
    amount_8 = amount_1;
    result = get_entity_from_handle(pointer_1);
    if (result) {
        value_1 = result;
        wide_2 = *(uint128 *)pointer_1;
        wide_3 = 0u;
        call_native_with_result(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_2, 3, (char *)&wide_1);
        value_2 = 0;
        wide_4 = wide_1;
        vector_2.m128_i32[0] = vector_3.m128_i32[0];
        vector_2.m128_i32[1] = vector_3.m128_i32[0];
        vector_2.m128_i32[2] = vector_3.m128_i32[0];
        vector_2.m128_i32[3] = vector_3.m128_i32[0];
        *(float *)&value_3 = (float)((float)(vector_3.m128_f32[0] * AT(float, value_1, 88)) + *((float *)&wide_1 + 2)) + amount_8;
        *(uint64 *)&wide_3 = v_fmadd213ps(vector_2, (Vec128)AT(uint64, value_1, 80), (Vec128)(uint64)wide_1).m128_u64[0];
        *((uint64 *)&wide_3 + 1) = value_3;
        call_native_with_result(NATIVE_SET_ENTITY_VELOCITY, &wide_2, 4, 0);
        amount_4 = amount_6;
        amount_5 = amount_7;
        while (value_2 != 3) {
            *((float *)&wide_4 + value_2) =
                (float)(0.0 * *(float *)(value_1 + 4 * value_2 + 96)) + (float)((float)(amount_5 * *(float *)(value_1 + 4 * value_2 + 80)) +
                                                                                (float)(amount_4 * *(float *)(value_1 + 4 * value_2 + 64)));
            ++value_2;
        }
        *(uint64 *)&wide_3 = wide_4;
        *((uint64 *)&wide_3 + 1) = DWORD2(wide_4);
        return call_native_with_result(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &wide_2, 4, 0);
    }
    return result;
}

// Gives nearby entities an outward and upward velocity from a point.
int64 push_nearby_vehicles_away(float *pointer_1, int64 text) {
    int64 result, value_3;
    int value_1, value_2;
    float amount_1, amount_2, amount_3;
    int128 wide_1;
    float buffer_1[12];

    apply_area_entity_options(pointer_1, text);
    result = world_options_shared;
    value_1 = AT(uint32, world_options_shared, 1172);
    if (value_1) {
        AT(uint32, world_options_shared, 1172) = value_1 - 1;
        value_2 = 2;
        while (value_2-- != 0) {
            result = find_next_entity_in_ring(pointer_1, 0.0, 30.0);
            if (!result)
                break;
            value_3 = result;
            result = get_entity_handle_limited(result, &wide_1, (int *)text);
            if (!(uint32)result)
                break;
            get_entity_coords_2d(value_3, buffer_1);
            amount_1 = buffer_1[1] - pointer_1[1];
            amount_2 = buffer_1[0] - *pointer_1;
            amount_3 = sqrtf((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1)) + 0.1;
            result = set_entity_velocity(&wide_1, 1, (float)(amount_2 / amount_3) * 20.0, (float)(amount_1 / amount_3) * 20.0, 4.0);
        }
    }
    return result;
}

// Holds the vehicle at a set speed and shows messages when it turns off or cannot start.
void update_cruise_control(int64 entity, int64 *pointer_1, int arg_1, float amount_1) {
    int64 current_current_vehicle_state, value_1;
    float amount_2, amount_3, step_speed_toward_target_2;
    uint32 current_pressed_pad_buttons;
    uint8 *text;
    uint8 *text_2;

    current_current_vehicle_state = current_vehicle_state;
    if (cruise_control_switch) {
        value_1 = *(uint64 *)current_vehicle_state;
        if (*(uint64 *)current_vehicle_state || AT(uint64, current_vehicle_state, 8)) {
            if (!arg_1) {
            LABEL_15:
                *(uint128 *)current_current_vehicle_state = 0u;
                cruise_control_switch = 0;
                ++game_native_call_count;
                text = translate_text("Cruise control off");
                set_game_text_translated(text);
                return;
            }
        } else {
            if (!arg_1 || (uint32)get_vehicle_kind(entity) - 3 <= 0xFFFFFFFD) {
                cruise_control_switch = 0;
                ++game_native_call_count;
                text_2 = translate_text("Cruise control: drive a car or bike first");
                show_refusal_message(text_2);
                return;
            }
            value_1 = *pointer_1;
            *(uint64 *)current_current_vehicle_state = *pointer_1;
            AT(uint64, current_current_vehicle_state, 8) = pointer_1[1];
            AT(uint64, current_current_vehicle_state, 20) = -1082130432;
        }
        if (*pointer_1 != value_1 || pointer_1[1] != AT(uint64, current_current_vehicle_state, 8))
            goto LABEL_15;
        get_entity_speed((int128 *)pointer_1);
        current_current_vehicle_state = current_vehicle_state;
        if (AT(uint32, current_vehicle_state, 24) != cruise_control_speed_setting) {
            amount_2 = amount_1;
            AT(uint32, current_vehicle_state, 24) = cruise_control_speed_setting;
            if (cruise_control_speed_setting)
                amount_2 = (float)cruise_control_speed_setting / 3.5999999;
            AT(float, current_current_vehicle_state, 16) = maxf(5.5999999, amount_2);
        }
        current_pressed_pad_buttons = 0;
        if (!is_menu_open && !is_spooner_camera_active) {
            current_pressed_pad_buttons = pressed_pad_buttons;
            if ((pressed_pad_buttons & 0x4100) != 0)
                goto LABEL_15;
        }
        amount_3 = AT(float, current_current_vehicle_state, 20);
        if (amount_3 >= 0.0 && (float)(amount_3 + -7.0) > amount_1)
            goto LABEL_15;
        AT(float, current_current_vehicle_state, 20) = amount_1;
        step_speed_toward_target_2 =
            step_speed_toward_target((current_pressed_pad_buttons >> 9) & 1, amount_1, AT(float, current_current_vehicle_state, 16),
                                     data_2438b8[is_frame_rate_high == 0]);
        if ((step_speed_toward_target_2 > (float)(amount_1 + 0.001) || (float)(amount_1 + -0.001) > step_speed_toward_target_2) &&
            (call_native_int(NATIVE_IS_VEHICLE_ON_ALL_WHEELS, (int128 *)pointer_1, 2, 0, 0, 0) & 1) != 0)
            call_native_int(NATIVE_SET_VEHICLE_FORWARD_SPEED, (int128 *)pointer_1, 4, LOW32(step_speed_toward_target_2), 0, 0);
    } else {
        *(uint128 *)current_vehicle_state = 0u;
    }
}

// While driving fast, tasks nearby vehicles to move aside. Careful: this C does not know where the original gets
// xmm0_4 from; the ELF uses the exact code.
void clear_traffic_ahead(int64 arg_1, int64 tracked_entity_slot, int64 arg_2) {
    float amount_1;
    uint32 value_1, value_2, traffic_evade_action, traffic_evade_action_2, vehicle_seat_occupant;
    int128 wide_1, wide_2, wide_3;
    int64 entity, current_world_options_shared, entity_2, entity_3, value_3, ped_2, traffic_evade_action_3, value_4, value_6;
    uint64 ped;
    int value_5;
    float *pointer_1;
    float *pointer_2;
    uint64 buffer_1[4];
    uint64 buffer_2[4];
    uint128 buffer_3[2];
    float buffer_4[3];
    float buffer_5[15];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_3 = 0;
    if (vehicles_int_2f546c) {
        value_1 = 20;
        if (!is_frame_rate_high)
            value_1 = 10;
        if (menu_frame_counter - AT(uint32, current_vehicle_state, 36) >= value_1 &&
            (call_native_int(NATIVE_IS_VEHICLE_SIREN_ON, (int128 *)tracked_entity_slot, 2, 0, 0, 0) & 1) != 0) {
            get_entity_speed((int128 *)tracked_entity_slot);
            if (amount_1 >= 2.5) {
                pointer_1 = (float *)(arg_1 + 80);
                memset(buffer_2, 0, sizeof(buffer_2));
                memset(buffer_1, 0, sizeof(buffer_1));
                AT(uint32, current_vehicle_state, 36) = menu_frame_counter;
                get_entity_coords_2d(arg_1, buffer_5);
                wide_1 = AT(uint32, arg_1, 120);
                value_6 = 0;
                LOW32(buffer_5[2]) = wide_1;
                call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)buffer_1);
                call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)buffer_2);
                AT(uint64, world_options_shared, 368) = get_entity_from_handle((uint64 *)arg_2);
                entity = get_entity_from_handle(buffer_2);
                current_world_options_shared = world_options_shared;
                AT(uint64, world_options_shared, 376) = entity;
                AT(uint64, current_world_options_shared, 384) = arg_1;
                value_2 = 0;
                AT(uint64, world_options_shared, 392) = get_entity_from_handle(buffer_1);
                value_5 = 8;
                while (value_2 <= 0x17) {
                    if ((int)value_6 > 3)
                        break;
                    entity_2 = find_next_entity_in_ring(buffer_5, 4.0, 42.0);
                    if (!entity_2)
                        break;
                    entity_3 = entity_2;
                    get_entity_coords_2d(entity_2, buffer_4);
                    buffer_4[2] = AT(float, entity_3, 120);
                    traffic_evade_action = get_traffic_evade_action(buffer_5, pointer_1, buffer_4);
                    if (traffic_evade_action) {
                        traffic_evade_action_2 = traffic_evade_action;
                        vehicle_seat_occupant = get_vehicle_seat_occupant(entity_3, 0, value_3);
                        if (vehicle_seat_occupant != 0x1FFFF) {
                            pointer_2 = pointer_1;
                            ped = get_ped_by_pool_index(vehicle_seat_occupant);
                            if (ped) {
                                ped_2 = ped;
                                if ((uint32)is_ped_safe_to_use(ped)) {
                                    if (has_free_task_slots() && (uint32)get_entity_handle_limited(entity_3, &wide_2, &value_5)) {
                                        if ((uint32)get_entity_handle_limited(ped_2, &wide_3, &value_5)) {
                                            buffer_3[1] = wide_2;
                                            buffer_3[0] = wide_3;
                                            traffic_evade_action_3 = traffic_evade_action_2;
                                            value_4 = 950;
                                            call_native_no_result_buffer(NATIVE_TASK_VEHICLE_TEMP_ACTION, buffer_3, 6);
                                            value_6 = (uint32)(value_6 + 1);
                                        }
                                    }
                                }
                            }
                            pointer_1 = pointer_2;
                        }
                    }
                    ++value_2;
                }
            }
        }
    }
}

// Moves a speed value toward a target at an acceleration or braking rate.
float step_speed_toward_target(int arg_1, float result, float amount_1, float amount_2) {
    if (amount_1 > result)
        return minf((float)(amount_2 * 4.0) + result, amount_1);
    if (!arg_1)
        return maxf((float)(amount_2 * -3.0) + result, amount_1);
    return result;
}

// Picks a move-aside action from where a vehicle is relative to the player.
int64 get_traffic_evade_action(float *pointer_1, float *pointer_2, int64 arg_1) {
    Vec128 vector_1, vector_2;
    float amount_1, amount_2, amount_3;
    char value_1;
    int64 result;

    vector_1 = (Vec128)AT(uint32, arg_1, 4);
    amount_1 = pointer_2[1];
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - pointer_1[1];
    amount_2 = *(float *)arg_1 - *pointer_1;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * amount_1;
    vector_1.m128_f32[0] = (float)(amount_2 * amount_1) - (float)(vector_1.m128_f32[0] * *pointer_2);
    vector_2.m128_f32[0] = (float)(amount_2 * *pointer_2) + vector_2.m128_f32[0];
    amount_3 = fabs(AT(float, arg_1, 8) - pointer_1[2]);
    value_1 = v_cmpltps(vector_2, (Vec128)0x40A00000u).m128_u8[0] | v_cmpltps((Vec128)0x42280000u, vector_2).m128_u8[0];
    result = 3 * (uint32)(vector_1.m128_f32[0] < -1.2) + 21;
    if (AS_FLOAT(vector_1.m128_i32[0] & 0x7FFFFFFF) > 11.0)
        result = 0;
    if ((value_1 & 1) != 0)
        result = 0;
    if (amount_3 > 6.0)
        return 0;
    return result;
}

// Probably: returns the address of a chosen field in a 192 byte record.
int64 get_handling_field_address(uint32 arg_1, int arg_2) {
    int64 value_1;

    value_1 = GAME_DB45650;
    if (arg_1 < AT(uint32, long_2f5a70, 8))
        value_1 = *(uint64 *)long_2f5a70 + 192 * arg_1;
    return value_1 + vehicles_data_27e444[arg_2];
}

// Probably: calls a game function on a vehicle part and releases the lock.
int64 break_vehicle_part_locked(int64 arg_1, int arg_2) {
    game_401050(GAME_EAB6F10);
    game_3E0BC10(arg_1, arg_2);
    return game_401000(GAME_EAB6F10);
}

// Probably: calls a game function for one part id and releases the lock.
int64 fix_vehicle_part_locked(int64 recorded_vehicle, int64 arg_1) {
    int64 buffer_1[3];

    buffer_1[0] = arg_1;
    game_401050(GAME_EAB6F10);
    game_85150E0(1, buffer_1, recorded_vehicle, 1, 0, 0);
    return game_401000(GAME_EAB6F10);
}

// Restores the player's handling settings after leaving a loaded car.
int64 restore_player_handling_after_car(void) {
    int64 result, i;
    uint32 buffer_1[12];

    read_handling_settings(buffer_1);
    result = 1;
    for (i = 0; i != 9; ++i) {
        if (buffer_1[i] != *((uint32 *)&player_handling_vehicle + i + 33))
            result = 0;
    }
    if (player_handling_apply_state == 3 && is_player_handling_changed && (uint32)result) {
        write_handling_settings(&vehicles_data_2ffeb8);
        result = write_log_line("garage: left the loaded car, handling back to the player's");
    }
    player_handling_apply_state = 0;
    return result;
}

// Copies the nine current handling values out.
int64 read_handling_settings(int64 arg_1) {
    int64 i, result;

    for (i = 0; i != 32; i += 4)
        AT(uint32, arg_1, i) = *(uint32 *)((char *)&vehicle_handling_slider_values + i);
    result = (uint32)handling_loaded_model;
    AT(uint32, arg_1, 32) = handling_loaded_model;
    return result;
}

// Copies nine handling values back and redraws.
int64 write_handling_settings(int64 arg_1) {
    int64 i, result;

    for (i = 0; i != 32; i += 4)
        *(uint32 *)((char *)&vehicle_handling_slider_values + i) = AT(uint32, arg_1, i);
    result = AT(uint32, arg_1, 32);
    handling_loaded_model = AT(uint32, arg_1, 32);
    ++game_native_call_count;
    return result;
}

// ============================================================================
//  Mods And Damage
// ============================================================================

// Looks up a vehicle's model record by hash with a binary search.
int64 find_vehicle_model_info(uint32 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_3, value_5, value_6, value_7;
    int value_2, value_4;
    uint32 value_8;

    game_global_pointer = read_game_global_pointer(GAME_D065280);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA7DAC0);
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 24);
    else
        value_1 = 0;
    if (game_global_pointer != 0 && game_global_pointer_2 != 0 && value_1 != 0)
        value_2 = AT(uint32, game_global_pointer, 20) - 1;
    else
        value_2 = -1;
    value_3 = 0;
    value_4 = 0;
    while (value_4 <= value_2) {
        value_5 = (uint32)(value_4 + value_2) >> 1;
        value_6 = *(uint32 *)(value_1 + 4 * value_5);
        value_7 = game_global_pointer_2 + value_6;
        if (*(uint32 *)(value_1 + 4 * value_5))
            value_6 += game_global_pointer_2;
        if (value_6)
            value_8 = AT(uint32, value_7, 28);
        else
            value_8 = 0;
        if (value_8 == arg_1) {
            value_3 = 0;
            if (*(uint64 *)value_7 == GAME_A515B30)
                return value_6;
            return value_3;
        }
        if (value_8 > arg_1)
            value_2 = value_5 - 1;
        else
            value_4 = value_5 + 1;
    }
    return value_3;
}

// Reads one hash from a model record.
int64 get_model_info_type_hash(int64 vehicle_model_info) {
    int64 result, value_1;

    result = 0;
    if (vehicle_model_info) {
        value_1 = AT(uint64, vehicle_model_info, 16);
        if (value_1)
            return AT(uint32, value_1, 12);
    }
    return result;
}

// Checks the wheel and part lists of a vehicle against each other.
int64 are_vehicle_wheels_consistent(int64 entity_extension, int64 entity) {
    int64 value_1, value_2, value_3, value_5, value_6, value_9, value_10, value_11;
    uint32 value_4;
    uint64 value_7, value_8, value_12;
    int is_valid;

    LOW32(value_1) = 0;
    if ((uint32)is_valid_pointer(entity_extension)) {
        if (AT(uint64, entity_extension, 8) == entity) {
            value_2 = AT(uint64, entity_extension, 152);
            if ((uint32)is_valid_pointer(value_2)) {
                value_11 = value_2;
                value_3 = AT(uint32, entity_extension, 100);
                value_4 = AT(uint32, entity_extension, 148);
                if ((uint32)(value_3 - 23) >= 0xFFFFFFEA && value_4 - 23 >= 0xFFFFFFEB) {
                    value_10 = AT(uint64, entity_extension, 104);
                    if ((uint32)is_valid_pointer(value_10)) {
                        value_5 = 0;
                        value_12 = value_4;
                        while (value_3 != value_5) {
                            value_6 = *(uint64 *)(value_10 + 8 * value_5);
                            LOW32(value_1) = 0;
                            if ((uint32)is_valid_pointer(value_6)) {
                                ++value_5;
                                if ((uint32)is_valid_pointer(AT(uint64, value_6, 8)))
                                    continue;
                            }
                            return (uint32)value_1;
                        }
                        value_7 = 0;
                        do {
                            value_8 = value_7;
                            if (value_12 == value_7)
                                break;
                            value_9 = *(uint64 *)(value_11 + 8 * value_7);
                            if (!(uint32)is_valid_pointer(value_9))
                                break;
                            if (AT(uint64, value_9, 4448) != entity)
                                break;
                            is_valid = is_valid_pointer(AT(uint64, value_9, 4480));
                            value_7 = value_8 + 1;
                        } while (is_valid);
                        return value_8 >= value_12;
                    }
                }
            }
        }
    }
    return (uint32)value_1;
}

// Checks that a pointer is a pool vehicle, optionally of one model.
int64 is_vehicle_of_model(uint64 arg_1, int arg_2) {
    int64 game_global_pointer, value_1;
    int64 result;
    uint64 value_2;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    result = 0;
    if (arg_1 != 0 && game_global_pointer != 0) {
        value_1 = AT(uint64, game_global_pointer, 32);
        if (value_1 != 0 && arg_1 >= *(uint64 *)game_global_pointer) {
            value_2 = (arg_1 - *(uint64 *)game_global_pointer) / AT(uint32, game_global_pointer, 8);
            result = 0;
            if (!((arg_1 - *(uint64 *)game_global_pointer) % AT(uint32, game_global_pointer, 8)) &&
                value_2 < AT(uint32, game_global_pointer, 12) && (~*(uint32 *)(value_1 + 4 * value_2) & 0x1FFFF) == 0 &&
                AT(uint8, arg_1, 48) == 2) {
                return !arg_2 || *(uint32 *)(AT(uint64, arg_1, 32) + 104LL) == arg_2;
            }
        }
    }
    return result;
}

// Tells whether a vehicle stands upright, on its wheels and nearly still.
int64 is_vehicle_parked_on_wheels(uint32 *pointer_1, int64 arg_1, int64 arg_2) {
    int value_1;
    int64 i, value_2;
    float amount_1;

    value_1 = 0;
    for (i = 0; 12LL * pointer_1[12] != i; i += 12)
        value_1 -= (*(uint32 *)(*(uint64 *)&pointer_1[i + 11924] + 160LL) == 0) - 1;
    LOW32(value_2) = 0;
    if (value_1 != 0 && 2 * value_1 >= pointer_1[12]) {
        amount_1 = *(float *)(*(uint64 *)pointer_1 + 104LL);
        if (amount_1 > 0.85000002 && get_entity_from_handle((uint64 *)pointer_1 + 7) == *(uint64 *)pointer_1 &&
            (uint32)is_entity_vehicle(*(uint64 *)pointer_1)) {
            get_entity_speed((int128 *)(pointer_1 + 14));
            return amount_1 <= 0.5;
        }
    }
    return (uint32)value_2;
}

// Finds how far the lowest wheel reaches below its mount.
float get_lowest_wheel_offset(int64 arg_1) {
    float result, amount_1;
    int64 i, value_1;

    result = 0.0;
    for (i = 0; 48LL * AT(uint32, arg_1, 48) != i; i += 48) {
        value_1 = *(uint64 *)(arg_1 + i + 47696);
        amount_1 = *(float *)(arg_1 + i + 47716);
        result = maxf(amount_1 - AT(float, value_1, 4616), result);
    }
    return result;
}

// Probably: detaches or restores one pointer in a vehicle's effect objects.
int64 switch_vehicle_extra_effects(int64 scale_record, int arg_1) {
    int64 value_1, value_2, result, value_3, i;
    int64 *pointer_1;
    uint64 *pointer_2;

    value_1 = game_D4CF20(*(uint32 *)(*(uint64 *)scale_record + 156LL));
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 32);
    else
        value_2 = 0;
    result = is_valid_pointer(value_2);
    if ((uint32)result) {
        result = AT(uint32, value_1, 28);
        value_3 = 64;
        if ((uint32)result < 0x40)
            value_3 = (uint32)result;
        for (i = 0; value_3 != i; ++i) {
            pointer_1 = *(int64 **)(value_2 + 8 * i);
            result = is_valid_pointer(pointer_1);
            if ((uint32)result) {
                pointer_2 = (uint64 *)*pointer_1;
                result = is_valid_pointer(*pointer_1);
                if ((uint32)result) {
                    if (*pointer_2 == GAME_A7B6D40) {
                        if (arg_1)
                            result = pointer_1[5];
                        else
                            result = 0;
                        pointer_2[31] = result;
                    }
                }
            }
        }
    }
    return result;
}

// Flags wheels and parts as changed and refreshes the vehicle.
int64 mark_vehicle_parts_dirty(int64 arg_1) {
    uint64 i, j;
    int64 value_1, value_2;

    for (i = 0; i < AT(uint32, arg_1, 148); ++i) {
        value_1 = *(uint64 *)(AT(uint64, arg_1, 152) + 8 * i);
        AT(uint8, value_1, 4505) |= 8u;
    }
    for (j = 0; j < AT(uint32, arg_1, 100); ++j) {
        value_2 = *(uint64 *)(AT(uint64, arg_1, 104) + 8 * j);
        AT(uint8, value_2, 148) |= 1u;
    }
    return game_8A4FF0(arg_1, 0);
}

// Probably: applies a script call to every part of a vehicle fragment list.
int64 set_vehicle_doors_or_parts(int128 *tracked_entity_slot, int arg_1) {
    int64 entity, value_1, result, value_3, i, value_4, value_5;
    int value_2;
    Vec256 vector_1;
    int128 wide_1, wide_2;

    entity = get_entity_from_handle(tracked_entity_slot);
    if (entity && AT(uint8, entity, 48) == 2 && (value_1 = game_411310(AT(uint32, entity, 156))) != 0) {
        value_5 = AT(uint64, value_1, 48);
    } else {
        value_1 = 0;
        value_5 = 0;
    }
    wide_1 = *tracked_entity_slot;
    wide_2 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (!arg_1) {
        value_4 = 1;
        call_native_guarded(NATIVE_SET_VEHICLE_DOORS_SHUT, &wide_1, 3u, &vector_1);
        goto LABEL_12;
    }
    if (!value_5) {
    LABEL_12:
        result = 0;
        goto LABEL_13;
    }
    value_2 = AT(uint32, value_1, 36) & ~(AT(int, value_1, 36) >> 31);
    result = 16;
    if (value_2 < 16)
        result = (uint32)value_2;
LABEL_13:
    value_3 = 192 * result;
    for (i = 0; value_3 != i; i += 192) {
        value_4 = *(uint32 *)(value_5 + i + 96);
        result = call_native_guarded(NATIVE_SET_VEHICLE_DOOR_OPEN, &wide_1, 5u, &vector_1);
    }
    return result;
}

// Chooses and applies mods, paint or random parts to a vehicle.
uint8 *upgrade_vehicle_mods(uint128 *pointer_1, int64 arg_1) {
    int64 current_vehicle_upgrade_buffer, vehicle_part, vehicle_part_2, recipe_token_entry, recipe_token_entry_2, value_3, text,
        vehicle_part_3, vehicle_part_4, recipe_token_entry_3, recipe_token_entry_4, text_2, text_3, vehicle_part_5;
    int64 value_12, value_14, value_17;
    uint32 value_1, value_4, closest_paint_token, value_11, value_13, value_15, value_16;
    int slots, value_2, value_5, value_6, value_7, value_9, value_10, value_18;
    uint64 value_8;
    Vec256 vector_1;
    int128 wide_1;
    uint8 *result;
    uint8 *pointer_2;
    uint8 *pointer_3;
    int *pointer_4;
    int128 *pointer_5;
    int128 *tracked_entity_slot;
    int *pointer_6;
    int128 *pointer_7;
    Vec256 *pointer_8;
    uint8 *entity;
    uint8 *pointer_9;
    int128 *pointer_10;
    int *pointer_11;

    value_18 = arg_1;
    result = (uint8 *)get_entity_from_handle(pointer_1);
    pointer_2 = result;
    if (result && result[48] == 2) {
        result = (uint8 *)game_A9CB50(*((uint32 *)result + 39));
        pointer_3 = result;
    } else {
        pointer_3 = 0;
    }
    wide_1 = *pointer_1;
    value_14 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    if (!pointer_3)
        return result;
    current_vehicle_upgrade_buffer = vehicle_upgrade_buffer;
    memset((Vec256 *)vehicle_upgrade_buffer, 0, 0x3E0u);
    entity = pointer_2;
    vehicle_mod_random_state ^= -1640531535 * menu_frame_counter;
    vehicle_mod_list_mode = value_18 == 2;
    list_vehicle_mod_options(pointer_2, pointer_3, 0, value_18 == 0, current_vehicle_upgrade_buffer);
    vehicle_mod_list_mode = 0;
    if (!value_18) {
        value_7 = 0;
        value_14 = AT(uint32, vehicle_upgrade_buffer, 984);
        if (value_14) {
            call_native_guarded(NATIVE_APPLY_VEHICLE_PRESET_BY_HASH, &wide_1, 3u, &vector_1);
            value_7 = AT(uint32, vehicle_upgrade_buffer, 984);
        }
        result = &vehicle_upgrade_context;
        vehicle_upgrade_context = value_7;
        return result;
    }
    value_15 = 0;
    pointer_10 = pointer_1;
    pointer_9 = pointer_3;
    vehicle_part = find_vehicle_part_of_slot(pointer_3, 1606258253);
    value_16 = 0;
    if (vehicle_part) {
        vehicle_part_2 = vehicle_part;
        value_1 = 0;
        while (1) {
            recipe_token_entry = find_recipe_token_entry(1606258253, &value_16);
            if (!recipe_token_entry)
                break;
            recipe_token_entry_2 = recipe_token_entry;
            slots = count_slots_of_type_sixteen(recipe_token_entry);
            if (slots == (uint32)count_slots_of_type_sixteen(vehicle_part_2)) {
                if (value_18 == 2 || (++value_1, !(uint32)get_random_below_1049e0(value_1)))
                    *(uint32 *)vehicle_upgrade_buffer = AT(uint32, recipe_token_entry_2, 28);
            }
        }
    }
    if (value_18 == 2 && vehicle_upgrade_level >= 2) {
        value_2 = -132250126;
        if (vehicle_upgrade_level == 2)
            value_2 = -924160394;
        AT(uint32, vehicle_upgrade_buffer, 336) = value_2;
    }
    pointer_4 = (int *)&data_271590;
    pointer_5 = &wide_1;
    value_3 = 0;
    value_17 = 0;
    while (value_3 != 123) {
        value_4 = *(uint32 *)(vehicle_upgrade_buffer + 4 * value_3);
        if (value_4) {
            text = (int64)pointer_5;
            value_5 = *pointer_4;
            pointer_11 = pointer_4;
            vehicle_part_3 = find_vehicle_part_of_slot(pointer_9, value_5);
            vehicle_part_4 = vehicle_part_3;
            if (vehicle_part_3 && AT(uint32, vehicle_part_3, 28) == value_4 || (uint32)is_protagonist_model_vehicle(entity, value_5)) {
                pointer_5 = (int128 *)text;
            } else {
                pointer_5 = (int128 *)text;
                if (vehicle_part_4) {
                    value_14 = AT(uint32, vehicle_part_4, 28);
                    call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, text, 3u, &vector_1);
                    value_4 = *(uint32 *)(vehicle_upgrade_buffer + 4 * value_3);
                }
                value_14 = value_4;
                call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, text, 3u, &vector_1);
                value_17 = (uint32)(value_17 + 1);
            }
            pointer_4 = pointer_11;
        }
        ++value_3;
        pointer_4 += 2;
    }
    closest_paint_token = 0;
    value_6 = 0;
    while (1) {
        if (value_18 == 2) {
            tracked_entity_slot = pointer_10;
            if (vehicle_upgrade_level <= 1) {
                closest_paint_token = find_closest_paint_token(0, 200, 200, 206);
                goto LABEL_43;
            }
        LABEL_46:
            if (vehicle_upgrade_level == 1 && find_vehicle_model_info(0xD6911BC0)) {
                value_14 = 3599834048LL;
                call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, &wide_1, 3u, &vector_1);
            }
            pointer_6 = (int *)&data_272264;
            value_8 = 0;
            pointer_7 = &wide_1;
            value_9 = 3;
            pointer_8 = &vector_1;
            while (1) {
                if (vehicle_upgrade_level || value_8 >= 3)
                    goto LABEL_58;
                text_2 = (int64)pointer_7;
                value_10 = *pointer_6;
                text_3 = (int64)pointer_8;
                value_11 = value_9;
                pointer_11 = pointer_6;
                vehicle_part_5 = find_vehicle_part_of_slot(pointer_9, value_10);
                if (vehicle_part_5) {
                    value_12 = AT(uint32, vehicle_part_5, 28);
                    pointer_7 = (int128 *)text_2;
                    value_9 = value_11;
                    value_13 = data_2682e0[value_8 + 18];
                    pointer_8 = (Vec256 *)text_3;
                    if ((uint32)value_12 == value_13)
                        goto LABEL_57;
                    value_14 = value_12;
                    call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, text_2, value_11, text_3);
                } else {
                    value_13 = data_2682e0[value_8 + 18];
                }
                value_14 = value_13;
                call_native_guarded(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, text_2, value_11, text_3);
                pointer_8 = (Vec256 *)text_3;
                value_9 = value_11;
                pointer_7 = (int128 *)text_2;
            LABEL_57:
                ++value_8;
                pointer_6 = pointer_11 + 1;
            }
        }
        recipe_token_entry_3 = find_recipe_token_entry(-38467381, &value_15);
        if (!recipe_token_entry_3)
            break;
        recipe_token_entry_4 = recipe_token_entry_3;
        if ((uint32)get_token_paint_data(recipe_token_entry_3)) {
            if (!(uint32)get_random_below_1049e0(++value_6))
                closest_paint_token = AT(uint32, recipe_token_entry_4, 28);
        }
    }
    tracked_entity_slot = pointer_10;
LABEL_43:
    if (closest_paint_token)
        apply_vehicle_recipe_token(tracked_entity_slot, closest_paint_token, 0, 2);
    if (value_18 == 2)
        goto LABEL_46;
LABEL_58:
    result = &vehicle_upgrade_context;
    vehicle_upgrade_target = value_17;
    return result;
}

// Probably: calls a nine argument script function on a vehicle.
int64 call_vehicle_damage_native(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1;
    Vec256 vector_1;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    value_1 = arg_1;
    vector_1 = block_244e40;
    wide_2 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(GAME_4EF2620, &wide_1, 9u, buffer_1);
}

// Clears damage and deformation records of a vehicle.
int64 reset_vehicle_visual_damage(int64 entity) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_8, value_10, result, i;
    int value_4;
    uint32 value_9;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = AT(uint32, entity, 156);
    value_5 = game_4029D0(value_4, value_3, value_1, value_2);
    value_6 = game_68BDB0(value_4);
    value_7 = value_6;
    if (value_6)
        value_8 = AT(uint64, value_6, 240);
    else
        value_8 = 0;
    if (value_5)
        game_3766730(value_5, 2, 0);
    if (value_8) {
        value_9 = AT(uint32, value_7, 236);
        value_10 = 8;
        if (value_9 < 8)
            value_10 = value_9;
    } else {
        value_10 = 0;
    }
    result = 288 * value_10;
    for (i = 0; result != i; i += 288)
        *(uint8 *)(value_8 + i + 237) = 0;
    return result;
}

// Collects the mod options of a vehicle from the game's kit data.
int64 list_vehicle_mod_options(int64 entity, int64 arg_1, uint32 arg_2, int arg_3, int64 arg_4) {
    int64 game_global_pointer, game_global_pointer_2, value_1, value_3, value_5, value_6, value_7, value_8, value_10, value_11,
        game_global_pointer_3, value_12, i, value_15;
    int64 value_16, value_17, value_18;
    int value_2, collect_mod_group_tokens_2, collect_mod_group_tokens_3;
    uint32 value_4, value_9, value_14;
    uint64 j;
    int value_13;

    game_global_pointer = read_game_global_pointer(GAME_D065208);
    game_global_pointer_2 = read_game_global_pointer(GAME_EA7DAC0);
    value_1 = AT(uint64, entity, 32);
    value_2 = 0;
    if (game_global_pointer) {
        value_3 = AT(uint64, game_global_pointer, 24);
        value_4 = AT(uint32, game_global_pointer, 20);
    } else {
        value_3 = 0;
        value_4 = 0;
    }
    if (value_1 == 0 || game_global_pointer_2 == 0 || value_3 == 0 || value_4 >= 0x186A1)
        return (uint32)value_2;
    value_17 = value_3;
    value_18 = AT(uint64, value_1, 96);
    vehicles_long_2e35d0 = (int64)find_entity_component_by_type(entity, GAME_A6B3FB0);
    vehicle_mod_list_mode = vehicle_mod_list_mode != 0;
    value_2 = 0;
    value_5 = value_3;
    value_6 = value_18;
    if (!arg_3) {
        game_global_pointer_3 = read_game_global_pointer(GAME_E0ECDD8);
        if (game_global_pointer_3) {
            value_12 = AT(uint64, game_global_pointer_3, 24);
            value_13 = AT(uint32, arg_1, 736);
            if (value_12) {
                value_14 = AT(uint32, game_global_pointer_3, 20);
            LABEL_31:
                value_5 = value_3;
                value_6 = value_18;
                if (value_13 && value_14 <= 0x270F) {
                    value_2 = 0;
                    for (i = 0; value_14 != i; ++i) {
                        value_15 = *(uint32 *)(value_12 + 4 * i);
                        if (*(uint32 *)(value_12 + 4 * i)) {
                            if (AT(uint64, game_global_pointer_2, value_15) == GAME_A5167A0 &&
                                *(uint32 *)(game_global_pointer_2 + value_15 + 28) == value_13) {
                                value_16 = *(uint64 *)(game_global_pointer_2 + value_15 + 16);
                                if (value_16) {
                                    collect_mod_group_tokens_3 =
                                        collect_mod_group_tokens(AT(uint64, value_16, 48), AT(uint32, value_16, 40), arg_2, 0, arg_4);
                                    value_6 = value_18;
                                    value_5 = value_17;
                                    value_2 = collect_mod_group_tokens_3;
                                    goto LABEL_7;
                                }
                            }
                        }
                    }
                }
                goto LABEL_7;
            }
        } else {
            value_13 = AT(uint32, arg_1, 736);
        }
        value_12 = 0;
        value_14 = 0;
        goto LABEL_31;
    }
LABEL_7:
    if (vehicle_mod_list_mode)
        vehicle_mod_list_mode = 2;
    value_7 = arg_4;
    for (j = 0; j < value_4 && value_2 <= 2559; ++j) {
        value_8 = *(uint32 *)(value_5 + 4 * j);
        if (*(uint32 *)(value_5 + 4 * j) && AT(uint64, game_global_pointer_2, value_8) == GAME_A516330 &&
            *(uint8 *)(game_global_pointer_2 + value_8 + 25) == 1 && *(uint64 *)(game_global_pointer_2 + value_8 + 40) == value_6) {
            if (arg_3) {
                if (value_7) {
                    value_9 = AT(uint32, value_7, 988) + 1;
                    AT(uint32, value_7, 988) = value_9;
                    value_7 = arg_4;
                    if (!(uint32)get_random_below_1049e0(value_9))
                        AT(uint32, arg_4, 984) = *(uint32 *)(game_global_pointer_2 + value_8 + 28);
                    value_5 = value_17;
                    value_6 = value_18;
                } else {
                    value_11 = value_2++;
                    *(uint64 *)(model_entry_table + 8 * value_11) = *(uint32 *)(game_global_pointer_2 + value_8 + 28);
                }
            } else {
                value_10 = *(uint64 *)(game_global_pointer_2 + value_8 + 16);
                if (value_10) {
                    collect_mod_group_tokens_2 =
                        collect_mod_group_tokens(AT(uint64, value_10, 40), AT(uint32, value_10, 32), arg_2, value_2, arg_4);
                    value_6 = value_18;
                    value_5 = value_17;
                    value_7 = arg_4;
                    value_2 = collect_mod_group_tokens_2;
                }
            }
        }
    }
    return (uint32)value_2;
}

// Tells whether an entity's model is one of two special hashes.
int64 is_protagonist_model_vehicle(int64 entity, int arg_1) {
    int64 value_1, value_2;

    if (entity == 0 || arg_1 != -819759293 || (value_1 = AT(uint64, entity, 32)) == 0)
        value_2 = 0;
    else
        value_2 = AT(uint64, value_1, 96);
    return (value_2 == 0x9F174535F0776A5BLL) | (uint8)(value_2 == 0x7F6580222551992ELL);
}

// Counts and collects a vehicle's mod tokens by group.
int64 collect_mod_group_tokens(int64 arg_1, uint32 arg_2, int arg_3, uint32 arg_4, int64 arg_5) {
    int64 i, j, vehicle_model_info, value_3, m, vehicle_model_info_2, vehicle_model_info_3;
    int model_info_type_hash, model_info_type_hash_2;
    uint32 value_1, value_5, current_group_choice;
    int value_2;
    uint64 k;
    bool value_4;
    uint8 *mod_group_info;
    uint8 *mod_group_info_2;

    if (arg_2 < 0x1000 && arg_5 != 0 && arg_1 != 0) {
        for (i = 0;; ++i) {
            if (i == arg_2)
                goto LABEL_22;
            vehicle_model_info_3 = find_vehicle_model_info(*(uint32 *)(arg_1 + 4 * i));
            if (vehicle_model_info_3) {
                if (AT(uint8, vehicle_model_info_3, 25) == 1) {
                    model_info_type_hash = get_model_info_type_hash(vehicle_model_info_3);
                    if (model_info_type_hash)
                        break;
                }
            }
        LABEL_21:;
        }
        model_info_type_hash_2 = model_info_type_hash;
        for (j = 0;; ++j) {
            if (j == 123)
                goto LABEL_21;
            if (*(uint32 *)&data_271590[4 * j] == model_info_type_hash_2 && LOW8(data_271590[4 * j + 3])) {
                if (vehicle_mod_list_mode == 1)
                    goto LABEL_19;
                if (vehicle_mod_list_mode != 2) {
                    value_1 = *(uint32 *)(arg_5 + 4 * j + 492) + 1;
                    *(uint32 *)(arg_5 + 4 * j + 492) = value_1;
                    if ((uint32)get_random_below_1049e0(value_1))
                        continue;
                LABEL_19:
                    *(uint32 *)(arg_5 + 4 * j) = *(uint32 *)(arg_1 + 4 * i);
                    continue;
                }
                value_5 = *(uint32 *)(arg_5 + 4 * j);
                if (!value_5)
                    goto LABEL_19;
                mod_group_info = (uint8 *)find_mod_group_info(model_info_type_hash_2);
                if (mod_group_info) {
                    if (mod_group_info[6] != 1) {
                        mod_group_info_2 = mod_group_info;
                        current_group_choice = find_current_group_choice(mod_group_info, vehicle_model_info_3);
                        vehicle_model_info = find_vehicle_model_info(value_5);
                        if (current_group_choice > (uint32)find_current_group_choice(mod_group_info_2, vehicle_model_info))
                            goto LABEL_19;
                    }
                }
            }
        }
    }
LABEL_22:
    value_2 = arg_4;
    for (k = 0;; ++k) {
        if (arg_1 == 0 || arg_5 != 0)
            return arg_4;
        if (arg_2 > 0xFFF || k >= arg_2 || value_2 > 2559)
            break;
        value_3 = value_2;
        value_4 = 1;
        for (m = 0; m < value_2 && value_4; ++m)
            value_4 = *(uint32 *)(arg_1 + 4 * k) != *(uint32 *)(model_entry_table + 8 * m);
        if (value_4) {
            vehicle_model_info_2 = find_vehicle_model_info(*(uint32 *)(arg_1 + 4 * k));
            if (vehicle_model_info_2) {
                if (AT(uint8, vehicle_model_info_2, 25) == 1 &&
                    (!arg_3 || (uint32)get_model_info_type_hash(vehicle_model_info_2) == arg_3)) {
                    ++value_2;
                    *(uint64 *)(model_entry_table + 8 * value_3) = *(uint32 *)(arg_1 + 4 * k);
                }
            }
        }
    }
    return (uint32)value_2;
}

// Finds a mod group record in a small table by id.
char *find_mod_group_info(int arg_1) {
    int64 i, value_1;
    char *result;

    result = 0;
    for (i = 0; i != 56; i += 8) {
        value_1 = i + 8;
        if (*(uint32 *)((char *)&vehicles_data_272270 + i) == arg_1)
            return (char *)&vehicles_data_272270 + value_1 - 8;
    }
    return result;
}

// Returns the definition of one vehicle part by index.
int64 get_vehicle_part_definition(int64 vehicle_type_data, uint32 arg_1) {
    int64 game_global_pointer, value_1;

    game_global_pointer = read_game_global_pointer(GAME_D0680F0);
    value_1 = 0;
    if (vehicle_type_data != 0 && game_global_pointer != 0 && arg_1 <= 0x7F && arg_1 < AT(uint32, vehicle_type_data, 5140))
        return 752LL * *(uint16 *)(vehicle_type_data + 2LL * arg_1 + 5144) + game_global_pointer;
    return value_1;
}

// Probably: returns an unused definition entry by index from a game table.
int64 get_wheel_definition(uint32 arg_1) {
    int64 game_global_pointer, value_1, result;

    game_global_pointer = read_game_global_pointer(GAME_D17DB58);
    if (game_global_pointer && arg_1 < (*(uint64 *)GAME_D17DB54))
        value_1 = *(uint64 *)(game_global_pointer + 8LL * arg_1);
    else
        value_1 = 0;
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    result = 0;
    if (!AT(uint32, value_1, 4))
        return value_1;
    return result;
}

// Records the current car's model, parts and neon into a garage slot.
int64 save_current_car_to_garage(int128 *tracked_entity_slot, void *pointer_1, double amount_1) {
    int64 entity, entity_2, value_1, value_3, value_4, value_5, model_hash, value_7, value_8, value_10, i, vehicle_model_info, model_record,
        current_vehicle_shared_state;
    int64 model_record_2, entity_3, value_13, value_14, value_16, value_18, result, value_26, j, value_28, value_31,
        current_garage_file_io_request, tracked_entity_slot_4, value_35;
    int64 value_37, value_38, value_39, entity_5, value_40;
    char value_2;
    uint32 value_6, value_9, current_vehicle_secondary_color_value, current_vehicle_primary_color_value, theme_color_index_nine,
        theme_color_index_eleven, value_22, value_23, value_30, value_32, value_34, value_36, theme_color_index_nine_3, value_41;
    int is_valid, model_info_type_hash, is_valid_2, entity_4, value_15, value_17, encode_plate_character_2, value_20,
        encode_plate_character_3, tracked_entity_slot_3, value_21, value_24, value_25, value_27;
    int value_29, value_33;
    bool value_11;
    float amount_2;
    int16 value_12;
    uint8 value_19, theme_color_index_nine_2;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    char *text;
    int128 *tracked_entity_slot_2;
    uint8 *text_2;
    uint32 buffer_1[252];
    uint32 buffer_2[16];
    int128 *tracked_entity_slot_5;

    value_41 = (uint32)pointer_1;
    tracked_entity_slot_5 = tracked_entity_slot;
    entity = get_entity_from_handle(tracked_entity_slot);
    entity_2 = entity;
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    value_2 = 1;
    if ((uint32)is_entity_vehicle(entity) && (value_3 = game_A9CB50(AT(uint32, entity_2, 156))) != 0) {
        value_4 = AT(uint64, value_3, 776);
        value_5 = value_3;
        value_2 = 0;
    } else {
        value_5 = 0;
        value_4 = 0;
    }
    entity_5 = entity_2;
    if ((uint32)is_valid_pointer(value_1))
        model_hash = AT(uint64, value_1, 96);
    else
        model_hash = 0;
    value_6 = value_41;
    if (value_2) {
        if (value_41 < 0xA) {
            text = "Not in a car";
        LABEL_75:
            text_2 = translate_text(text);
            show_refusal_message(text_2);
            return 0;
        }
        return 0;
    }
    if ((int)find_vehicle_table_index(model_hash) < 0) {
        if (value_41 <= 9) {
            text = "This model can't be saved";
            goto LABEL_75;
        }
        return 0;
    }
    vector_4 = AS(Vec128, 0u);
    if (value_41 != 10) {
        value_7 = game_574910(AT(uint32, entity_5, 156));
        if (value_7)
            vector_4 = (Vec128)AT(uint32, value_7, 1104);
    }
    is_valid = is_valid_pointer(value_4);
    value_8 = 0;
    value_9 = 0;
    if (is_valid) {
        value_9 = AT(uint32, value_5, 772);
        if (value_9 > 0x3FF)
            return 0;
    }
    value_38 = model_hash;
    value_10 = value_9;
    for (i = 0;; ++i) {
        value_40 = value_8;
        value_39 = (uint32)value_8;
        if (value_10 == i)
            break;
        vehicle_model_info = *(uint64 *)(value_4 + 8 * i);
        if (!(uint32)is_valid_pointer(vehicle_model_info))
            goto LABEL_30;
        model_info_type_hash = get_model_info_type_hash(vehicle_model_info);
        if (value_6 == 10) {
            value_11 = !is_model_saveable(model_info_type_hash);
        } else {
            if (model_info_type_hash == -1940454878) {
            LABEL_30:
                value_8 = value_40;
                continue;
            }
            value_11 = model_info_type_hash == -1507677888;
        }
        value_8 = value_40;
        if (!value_11) {
            if ((uint32)value_40 == 250)
                return 0;
            value_8 = (uint32)(value_40 + 1);
            buffer_1[value_39] = AT(uint32, vehicle_model_info, 28);
        }
    }
    tracked_entity_slot_2 = tracked_entity_slot_5;
    model_record = find_model_record(tracked_entity_slot_5);
    current_vehicle_shared_state = vehicle_shared_state;
    model_record_2 = model_record;
    if (is_same_handle(tracked_entity_slot_2, (uint64 *)(vehicle_shared_state + 2968))) {
        current_vehicle_secondary_color_value = vehicle_secondary_color_value;
        current_vehicle_primary_color_value = vehicle_primary_color_value;
        goto LABEL_36;
    }
    entity_3 = entity_5;
    if (model_record_2) {
        current_vehicle_secondary_color_value = AT(char, model_record_2, 20);
        current_vehicle_primary_color_value = AT(char, model_record_2, 21);
    } else {
        tracked_entity_slot_4 = current_vehicle_shared_state + 2984;
        current_vehicle_primary_color_value = 0;
        value_35 = 8;
        value_36 = 0;
        while (value_35-- != 0) {
            if (is_same_handle(tracked_entity_slot_2, (uint64 *)tracked_entity_slot_4)) {
                value_36 = AT(uint32, tracked_entity_slot_4, 16);
                current_vehicle_primary_color_value = AT(uint32, tracked_entity_slot_4, 20);
            }
            tracked_entity_slot_4 += 24;
        }
        current_vehicle_secondary_color_value = value_36;
    LABEL_36:
        entity_3 = entity_5;
    }
    theme_color_index_nine = resolve_theme_color_index_nine(current_vehicle_primary_color_value);
    theme_color_index_eleven = resolve_theme_color_index_eleven(current_vehicle_secondary_color_value);
    if (theme_color_index_nine >= 0xB)
        theme_color_index_nine = 0;
    amount_2 = AS_FLOAT(call_native_int(NATIVE_GET_VEHICLE_DIRT_LEVEL, tracked_entity_slot_2, 2, 0, 0, 0));
    value_12 = 16 * (int64)(float)((float)(amount_2 * 100.0) + 0.5);
    if (amount_2 > 1.0)
        value_12 = 2032;
    if (amount_2 < 0.0)
        value_12 = 2032;
    if (theme_color_index_eleven >= 0xC)
        LOW16(theme_color_index_eleven) = 0;
    buffer_2[0] = ((uint16)value_12 | (uint16)theme_color_index_eleven) & 0xFFF | 0xFEECD000;
    value_13 = game_A9B3A0(AT(uint32, entity_3, 156));
    is_valid_2 = is_valid_pointer(value_13);
    value_14 = value_13 + 1288;
    theme_color_index_nine_3 = theme_color_index_nine;
    if (!is_valid_2)
        value_14 = 0;
    value_37 = value_14;
    if (is_valid_2) {
        entity_4 = 1;
        value_15 = -18051072;
        value_16 = 0;
        value_17 = 0;
        while (value_16 != 4) {
            value_18 = value_37;
            LOW32(entity_5) = entity_4;
            LOW32(tracked_entity_slot_5) = value_15;
            value_19 = *(uint8 *)(value_37 + 2 * value_16);
            encode_plate_character_2 = encode_plate_character((char)value_19);
            LOW32(value_18) = *(char *)(value_18 + 2 * value_16 + 1);
            value_20 = encode_plate_character_2 << 6;
            encode_plate_character_3 = encode_plate_character(value_18);
            tracked_entity_slot_3 = (int)tracked_entity_slot_5;
            value_21 = value_20 | encode_plate_character_3;
            entity_4 = entity_5;
            value_17 |= value_21;
            buffer_2[++value_16] = (uint32)tracked_entity_slot_5 + (value_21 & 0xFFF);
            if (value_19 ^ 0x20 | (uint8)value_18 ^ 0x20)
                entity_4 = 0;
            value_15 = tracked_entity_slot_3 + 4096;
        }
        value_22 = 4 * ((entity_4 | value_17) != 0) + 1;
    } else {
        value_22 = 1;
    }
    vector_1 = vector_4;
    value_23 = value_41;
    if (value_41 != 10) {
        value_26 = value_22++;
        value_27 = -18087936;
        buffer_2[value_26] = -18026495;
        for (j = 0;; j += 4) {
            value_28 = value_22;
            if (j == 32)
                break;
            value_29 = 100;
            if (j == 24)
                value_29 = 0;
            if (*(uint32 *)((char *)&vehicle_handling_slider_values + j) != value_29) {
                ++value_22;
                buffer_2[value_28] = value_27 + (*(uint32 *)((uint8 *)&vehicle_handling_slider_values + j) & 0xFFF);
            }
            value_27 += 4096;
        }
        if (AS_FLOAT(vector_1.m128_i32[0] & 0x7FFFFFFF) >= 0.5) {
            value_24 = value_40;
            value_30 = -18051171;
            if (vector_1.m128_f32[0] >= -99.0) {
                value_30 = -18055068;
                if (vector_1.m128_f32[0] <= 100.0) {
                    vector_2.m128_i32[0] = -1090519040;
                    vector_2.m128_i32[1] = -1090519040;
                    vector_2.m128_i32[2] = -1090519040;
                    vector_2.m128_i32[3] = -1090519040;
                    vector_3.m128_i32[0] = 1056964608;
                    vector_3.m128_i32[1] = 1056964608;
                    vector_3.m128_i32[2] = 1056964608;
                    vector_3.m128_i32[3] = 1056964608;
                    value_30 =
                        (int)(float)(vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]) &
                            0xFFF |
                        0xFEEC8000;
                }
            }
            ++value_22;
            buffer_2[value_28] = value_30;
        } else {
            value_24 = value_40;
        }
        value_25 = value_22 + value_24;
        if (value_22 + value_24 <= 0xFA) {
        LABEL_78:
            value_31 = garage_file_buffer + 1016LL * value_23 + 16;
            value_32 = value_23;
            current_garage_file_io_request = value_31;
            if (value_32 == 10)
                current_garage_file_io_request = garage_file_io_request;
            memcpy((uint128 *)(current_garage_file_io_request + 16), (char *)buffer_1, (uint32)(4 * value_24));
            memcpy((uint128 *)(current_garage_file_io_request + 4 * value_39 + 16), (char *)buffer_2, 4 * value_22);
            value_33 = value_38;
            theme_color_index_nine_2 = theme_color_index_nine_3;
            value_34 = value_41;
            *(uint64 *)current_garage_file_io_request = value_38;
            AT(uint16, current_garage_file_io_request, 8) = value_25;
            AT(uint8, current_garage_file_io_request, 10) = theme_color_index_nine_2;
            if (value_34 > 9) {
                write_log_line("garage: slot %d saved: model %x, %d items, neon %d", 11, value_33, value_25, theme_color_index_nine_2);
            } else {
                has_unsaved_garage_changes = 1;
                ++garage_list_revision;
                write_log_line("garage: slot %d saved: model %x, %d items, neon %d", value_34 + 1, value_33, value_25,
                               AT(uint8, value_31, 10));
                play_ui_sound(3);
            }
            return 1;
        }
        text = "Too many parts to save";
        goto LABEL_75;
    }
    value_24 = value_40;
    result = 0;
    value_25 = value_22 + value_40;
    if (value_22 + (uint32)value_40 <= 0xFA)
        goto LABEL_78;
    return result;
}

// Returns false for zero or a model on the excluded list.
int64 is_model_saveable(int arg_1) {
    int64 i;

    for (i = 0; i != 92; i += 4) {
        if (arg_1 == *(uint32 *)((char *)&vehicles_data_279950 + i))
            return 0;
    }
    return arg_1 != 0;
}

// Searches the 40 byte records for a matching key and returns the record.
int64 find_model_record(int64 tracked_entity_slot) {
    int64 value_1, value_2;
    int is_same_handle_2;
    uint64 *current_vehicle_shared_state;
    uint64 *pointer_1;

    current_vehicle_shared_state = (uint64 *)vehicle_shared_state;
    value_1 = 0;
    value_2 = AT(uint32, vehicle_shared_state, 3180) + 1LL;
    while (--value_2) {
        pointer_1 = current_vehicle_shared_state + 5;
        is_same_handle_2 = is_same_handle(tracked_entity_slot, current_vehicle_shared_state);
        current_vehicle_shared_state += 5;
        if (is_same_handle_2)
            return (int64)(pointer_1 - 5);
    }
    return value_1;
}

// Probably: for two model data entries, stores a value and writes -1 to them.
int64 save_and_override_model_values(int64 arg_1, int64 arg_2) {
    int64 result, i, value_1;
    int value_2;

    if (arg_1) {
        for (i = 0; i != 8; i += 4) {
            value_1 = *(uint64 *)(arg_1 + 2 * i + 112);
            value_2 = -1082130432;
            if (value_1) {
                result = AT(uint64, value_1, 112);
                if (!result || (AT(uint8, result, 217) & 0x10) == 0) {
                    if (arg_2)
                        result = game_23FB760(value_1 + 8, arg_2, AS_DOUBLE(3212836864LL));
                    else
                        result = game_42108F0(*(uint64 *)(arg_1 + 2 * i + 112), AS_DOUBLE(3212836864LL));
                }
                value_2 = AT(uint32, value_1, 80);
            }
            *(uint32 *)((char *)&long_2ee0e8 + i) = value_2;
        }
    }
    return result;
}

// Returns two values from the vehicle model's data, or defaults.
int64 get_vehicle_model_class_values(int64 job_entity, uint32 *pointer_1, uint32 *pointer_2) {
    int64 entity, value_1, result;

    entity = get_entity_from_handle((uint64 *)job_entity);
    if (entity && (value_1 = game_4788D0(AT(uint32, entity, 156))) != 0) {
        *pointer_1 = AT(uint32, value_1, 296);
        result = AT(uint8, value_1, 300);
    } else {
        *pointer_1 = 0;
        result = 99;
    }
    *pointer_2 = result;
    return result;
}

// Removes a queued recipe from a vehicle if it has one.
int64 remove_vehicle_recipe_token(int128 *tracked_entity_slot) {
    int64 result, value_1;
    Vec256 vector_1;
    int128 wide_1;

    result = get_vehicle_recipe_value(tracked_entity_slot, 0x8C570222);
    wide_1 = *tracked_entity_slot;
    value_1 = (uint32)result;
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)result) {
        if (vehicles_int_2cb154)
            return call_native_guarded(NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE, &wide_1, 3u, &vector_1);
    }
    return result;
}

// Resolves an entity and reads its recipe value for a hash.
int64 get_vehicle_recipe_value(int64 tracked_entity_slot, uint32 arg_1) {
    int64 entity;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    return get_vehicle_part_value(entity, arg_1);
}

// Probably: checks component 45 of an entity has a valid pointer.
int64 has_vehicle_attached_part(int64 entity) {
    int64 entity_extension;

    if (entity)
        entity_extension = get_entity_extension(entity, 0x2Du);
    else
        entity_extension = 0;
    if ((uint32)is_valid_pointer(entity_extension))
        return is_valid_pointer(AT(uint64, entity_extension, 136));
    else
        return 0;
}

// Probably: zeroes two vehicle component values and restores them later.
int64 toggle_vehicle_wheel_values(int64 entity, int arg_1) {
    int64 result, i;
    int value_1, value_2;

    if (entity) {
        if (AT(uint8, entity, 48) == 2) {
            result = get_entity_extension(entity, 1u);
            if (result) {
                for (i = 0; i != 8; i += 4) {
                    value_1 = *(uint32 *)(result + i + 620);
                    if (arg_1) {
                        if (value_1) {
                            *(uint32 *)((char *)&vehicle_wheel_value_backup + i) = value_1;
                            *(uint32 *)(result + i + 620) = 0;
                        }
                    } else if (!value_1) {
                        value_2 = *(uint32 *)((char *)&vehicle_wheel_value_backup + i);
                        if (value_2) {
                            *(uint32 *)(result + i + 620) = value_2;
                            *(uint32 *)((char *)&vehicle_wheel_value_backup + i) = 0;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Restores saved wheel arrays for vehicle data still in place.
uint8 *restore_vehicle_wheel_data(int64 entity) {
    int64 i;
    int64 *current_saved_wheel_field_values;
    int *pointer_1;
    uint64 *pointer_2;
    uint8 *result;

    current_saved_wheel_field_values = (int64 *)&saved_wheel_field_values;
    pointer_1 = (int *)&vehicles_data_222660;
    for (i = 0; i != 5; ++i) {
        if (*current_saved_wheel_field_values &&
            ((pointer_2 = (uint64 *)*current_saved_wheel_field_values, pointer_2 == find_entity_component_by_type(entity, *pointer_1)) ||
             (uint32)has_entity_component(entity, *current_saved_wheel_field_values))) {
            result = restore_wheel_field_block((uint32)i);
        } else {
            *current_saved_wheel_field_values = 0;
            result = wheel_field_changed_marks;
            wheel_field_changed_marks[i] = 0;
        }
        ++current_saved_wheel_field_values;
        pointer_1 += 3;
    }
    vehicles_int_2f0494 = 0;
    return result;
}

// Copies saved wheel field bytes back into each entry. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
uint8 *restore_wheel_field_block(int64 arg_1) {
    int64 value_1, value_2;
    int value_3, value_4;
    uint128 *wheel_field_pointer;
    uint8 *result;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    value_2 = long_2f0598 + (int)get_wheel_backup_offset(arg_1);
    value_3 = 0;
    value_4 = wheel_field_changed_marks[(int)arg_1];
    while (value_4 != value_3) {
        wheel_field_pointer = (uint128 *)get_wheel_field_pointer(saved_wheel_field_values[(int)arg_1], arg_1, value_3, buffer_1);
        if (wheel_field_pointer)
            memcpy(wheel_field_pointer, (char *)(value_2 + (uint32)vehicles_data_222660[6 * (int)arg_1 + 5] * value_3),
                   vehicles_data_222660[6 * (int)arg_1 + 5]);
        ++value_3;
    }
    saved_wheel_field_values[(int)arg_1] = 0;
    result = wheel_field_changed_marks;
    wheel_field_changed_marks[(int)arg_1] = 0;
    return result;
}

// Sums the sizes of earlier fields to find a backup offset.
int64 get_wheel_backup_offset(int arg_1) {
    int64 value_1, value_2, result;
    int value_3;
    bool value_4;

    value_1 = 0;
    value_2 = 12LL * (arg_1 & (uint32) ~(arg_1 >> 31));
    result = 0;
    while (value_2 != value_1) {
        value_3 = *(uint16 *)((char *)&vehicles_data_222660 + value_1 + 10);
        value_4 = value_1 == 12;
        value_1 += 12;
        result = (uint32)((value_3 << (2 * value_4)) + result);
    }
    return result;
}

// Returns the address of a wheel field for one entry.
int64 get_wheel_field_pointer(int64 arg_1, int arg_2, int arg_3, uint32 *pointer_1) {
    int64 value_1, value_2;
    uint16 value_3, value_4;
    int value_5;
    uint16 *pointer_2;

    *pointer_1 = 0;
    if (arg_1) {
        pointer_2 = (uint16 *)((char *)&vehicles_data_222660 + 12 * arg_2);
        if (arg_2 == 1) {
            value_1 = pointer_2[2];
            value_2 = AT(uint64, arg_1, value_1);
            if (value_2) {
                value_3 = *(uint16 *)(arg_1 + value_1 + 8);
                value_4 = 4;
                if (value_3 < 4u)
                    value_4 = value_3;
                value_5 = value_4;
            } else {
                value_5 = 0;
            }
            *pointer_1 = value_5;
            if (arg_3 < value_5) {
                arg_1 = (uint32)pointer_2[3] * arg_3 + value_2;
                return arg_1 + pointer_2[4];
            }
        } else {
            *pointer_1 = 1;
            if (!arg_3)
                return arg_1 + pointer_2[4];
        }
    }
    return 0;
}

// Probably: reads vehicle components and writes a changed state flag into one of them.
int64 set_vehicle_part_flag(int64 arg_1, int64 arg_2) {
    int value_1, value_3, value_9, value_10, value_13, value_18, current_vehicle_part_original_value;
    int64 entity, result, entity_extension, entity_extension_2, value_2, value_5, value_12, value_15, current_vehicle_part_data, savedregs;
    uint64 value_4, value_11;
    uint32 value_6, value_7, value_14, value_17;
    int64 value_8;
    float amount_1, amount_2, amount_3;
    char value_16;

    value_1 = arg_2;
    entity = get_entity_from_handle((uint64 *)arg_1);
    result = is_entity_vehicle(entity);
    if ((uint32)result) {
        entity_extension = get_entity_extension(entity, 0x2Cu);
        entity_extension_2 = get_entity_extension(entity, 0x11u);
        savedregs = (int64)&savedregs;
        value_18 = value_1;
        if ((uint32)is_valid_pointer(entity_extension))
            value_2 = AT(uint64, entity_extension, 120);
        else
            value_2 = 0;
        value_3 = 0;
        if ((uint32)is_valid_pointer(value_2) && (value_4 = AT(uint32, value_2, 16), value_4 <= 7))
            value_5 = *(uint64 *)(value_2 + 8 * value_4 + 32);
        else
            value_5 = 0;
        value_6 = vehicles_int_2f54b4;
        LOW16(value_7) = vehicles_int_2f54b0;
        LOW32(value_8) = 0;
        current_vehicle_part_data = vehicle_part_data;
        current_vehicle_part_original_value = vehicle_part_original_value;
        amount_1 = *(float *)&vehicle_part_changed_value;
        while (value_3 != -5) {
            amount_3 = amount_1;
            if (!(uint32)is_valid_pointer(value_5)) {
                if (!value_3) {
                LABEL_47:
                    value_16 = 1;
                    goto LABEL_48;
                }
                break;
            }
            value_9 = AT(uint32, value_5, 208) & 0x7FF;
            if (value_3-- == 0) {
                if ((uint32)(value_9 - 462) > 0x14)
                    goto LABEL_47;
                value_10 = 1572865;
                if (!_bittest(&value_10, value_9 - 462))
                    goto LABEL_47;
                amount_2 = AT(float, value_5, 468);
                if (value_5 == current_vehicle_part_data) {
                    if (amount_2 != amount_3) {
                        vehicle_part_original_value = AT(uint32, value_5, 468);
                        current_vehicle_part_original_value = LOW32(amount_2);
                    }
                    value_13 = AT(uint32, value_5, 320);
                    if ((((uint16)value_13 ^ (uint16)value_6) & 0x40B4) != 0)
                        value_7 = AT(uint32, value_5, 320);
                    else
                        value_7 = value_13 & 0xFFFFBF4B | value_7 & 0x40B4;
                } else {
                    vehicle_part_original_value = AT(uint32, value_5, 468);
                    current_vehicle_part_original_value = LOW32(amount_2);
                    value_7 = AT(uint32, value_5, 320);
                }
                vehicles_int_2f54b0 = value_7;
                vehicle_part_data = value_5;
                if (value_18) {
                    amount_1 = *(float *)&current_vehicle_part_original_value;
                    if (vehicle_part_flag_value > 0)
                        amount_1 = (float)vehicle_part_flag_value / 3.5999999;
                    vehicle_part_changed_value = LOW32(amount_1);
                    value_14 = value_7 & 0xFFFFFF4B | 0x34;
                    if (!int_2f548c)
                        value_14 = value_7;
                    value_6 = value_14 & 0xFFFFBFFF;
                    if (vehicle_part_flag_value <= 0)
                        value_6 = value_14;
                } else {
                    amount_1 = *(float *)&current_vehicle_part_original_value;
                    value_6 = value_7;
                    vehicle_part_changed_value = current_vehicle_part_original_value;
                }
                vehicles_int_2f54b4 = value_6;
                AT(float, value_5, 468) = amount_1;
                AT(uint32, value_5, 320) = value_6;
                current_vehicle_part_data = value_5;
                value_8 = value_9 != 462;
            } else {
                if ((uint32)(value_9 - 526) < 0xFFFFFFC0)
                    break;
                if (value_8) {
                    value_11 = (uint32)(value_9 - 462);
                    if ((uint32)value_11 <= 0x36) {
                        value_12 = 0x40000000000011LL;
                        if (_bittest64(&value_12, value_11))
                            AT(float, value_5, 468) = amount_1;
                    }
                }
                LOW32(value_8) = 0;
                AT(uint32, value_5, 320) = AT(uint32, value_5, 320) & 0xFFFFBF4B | value_6 & 0x40B4;
            }
            if (AT(int, value_5, 104) <= 0)
                value_5 = 0;
            else
                value_5 = AT(uint64, value_5, 32);
        }
        if ((uint32)is_valid_pointer(entity_extension_2)) {
            value_15 = AT(uint64, entity_extension_2, 1792);
            value_16 = 0;
            goto LABEL_49;
        }
        value_16 = 0;
    LABEL_48:
        value_15 = 0;
    LABEL_49:
        result = is_valid_pointer(value_15);
        if ((uint32)result) {
            result = AT(uint8, value_15, 5652);
            value_17 = value_6 >> 14;
            if ((value_17 & 1) != (uint32)result) {
                AT(uint8, value_15, 5652) = value_17 & 1;
                AT(uint8, value_15, 5657) = 1;
                AT(uint32, value_15, 7312) = -1082130432;
            }
        }
        if (value_16)
            vehicle_part_data = 0;
    } else {
        vehicle_part_data = 0;
    }
    return result;
}

// Returns a checked sub-object of the vehicle's component 45.
int64 get_vehicle_damage_component(int64 entity) {
    int64 entity_extension, value_1, value_2;
    int is_valid;

    entity_extension = get_entity_extension(entity, 0x2Du);
    if ((uint32)is_valid_pointer(entity_extension) && (AT(uint8, entity_extension, 289) & 4) != 0)
        value_1 = AT(uint64, entity_extension, 216);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Sets or clears a flag bit on selected entries of the vehicle model data.
int64 set_vehicle_model_flags(int64 arg_1, int arg_2) {
    int64 value_1, result, value_2, value_3;
    int is_valid, value_4;
    uint8 *pointer_1;

    value_1 = game_48DB50(AT(uint32, arg_1, 156));
    is_valid = is_valid_pointer(value_1);
    result = 0;
    if (is_valid) {
        value_2 = AT(uint64, value_1, 272);
        if (value_2) {
            pointer_1 = (uint8 *)(value_2 + 232);
            value_3 = 0;
            result = 1;
            value_4 = 4600;
            while (value_3 != 19) {
                if (_bittest(&value_4, value_3))
                    *pointer_1 = (8 * (arg_2 != 0)) | *pointer_1 & 0xF7;
                ++value_3;
                pointer_1 += 12;
            }
        }
    }
    return result;
}

// Returns the data of the wheel with a given index if intact.
int64 get_vehicle_wheel_data(int64 recorded_vehicle, int arg_1) {
    int64 entity_extension, value_1, pointer_safely, pointer_safely_2, pointer_safely_3;
    int value_2;
    uint32 i;

    entity_extension = get_entity_extension(recorded_vehicle, 0xFu);
    value_1 = 0;
    if ((uint32)is_valid_pointer(entity_extension) && (pointer_safely = read_pointer_safely(entity_extension + 48)) != 0) {
        pointer_safely_2 = pointer_safely;
        value_2 = AT(uint32, entity_extension, 36);
    } else {
        pointer_safely_2 = 0;
        value_2 = 0;
    }
    for (i = 0; (int)i < value_2 && i <= 0xB; ++i) {
        if (AT(uint32, pointer_safely_2, 96) == arg_1) {
            pointer_safely_3 = read_pointer_safely(pointer_safely_2 + 8);
            if (!pointer_safely_3 || (AT(uint8, pointer_safely_2, 90) & 4) != 0)
                return 0;
            value_1 = 0;
            if ((AT(uint8, pointer_safely_3, 24) & 1) == 0)
                return pointer_safely_2;
            return value_1;
        }
        pointer_safely_2 += 192;
    }
    return value_1;
}

// Converts a wheel's health into a 0-200 byte or 255 if absent.
char get_wheel_health_byte(int64 vehicle_wheel_data) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int value_1;

    if (vehicle_wheel_data) {
        vector_1 = (Vec128) * (uint32 *)(read_pointer_safely(vehicle_wheel_data + 8) + 8);
        vector_2 = (Vec128)0x43480000u;
        vector_3 = vector_1;
        vector_3.m128_f32[0] = vector_1.m128_f32[0] - vector_1.m128_f32[0];
        vector_4 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpeqss(vector_3, (Vec128)0)) & *(uint128 *)&vector_1);
        vector_2.m128_f32[0] = (float)(minf(1.0, vector_4.m128_f32[0]) * 200.0) + 0.5;
        vector_3.m128_i32[0] = 1056964608;
        vector_3.m128_i32[1] = 1056964608;
        vector_3.m128_i32[2] = 1056964608;
        vector_3.m128_i32[3] = 1056964608;
        return (int)v_blendvps(vector_2, vector_3, v_cmpltss(vector_4, (Vec128)0)).m128_f32[0];
    } else {
        LOW8(value_1) = -1;
    }
    return value_1;
}

// Follows checked pointers to the model of an indexed vehicle part.
int64 get_vehicle_part_model(int64 recorded_vehicle, uint32 arg_1, int64 *pointer_1, uint32 *pointer_2) {
    int64 entity_component_data, pointer_safely, pointer_safely_2, pointer_safely_3, pointer_safely_4, pointer_safely_5, pointer_safely_6,
        pointer_safely_7, pointer_safely_8;
    int16 value_1;

    entity_component_data = get_entity_component_data(recorded_vehicle, 0x45u);
    if (!entity_component_data || !AT(uint8, entity_component_data, 146) || arg_1 >= AT(uint32, entity_component_data, 28) ||
        (pointer_safely = read_pointer_safely(entity_component_data + 32)) == 0 ||
        (pointer_safely_2 = read_pointer_safely((int)(8 * arg_1) + pointer_safely)) == 0 ||
        (pointer_safely_3 = read_pointer_safely(pointer_safely_2)) == 0) {
        pointer_safely_7 = 0;
        pointer_safely_4 = 0;
    LABEL_11:
        pointer_safely_8 = 0;
        goto LABEL_12;
    }
    pointer_safely_4 = pointer_safely_3;
    if (AT(uint8, pointer_safely_3, 333) != 3 || (pointer_safely_5 = read_pointer_safely(pointer_safely_3 + 352)) == 0) {
        pointer_safely_7 = 0;
        goto LABEL_11;
    }
    pointer_safely_6 = pointer_safely_5;
    pointer_safely_7 = read_pointer_safely(pointer_safely_4 + 408);
    pointer_safely_8 = read_pointer_safely(pointer_safely_6 + 384);
LABEL_12:
    *pointer_1 = pointer_safely_8;
    if (!pointer_safely_7 || !pointer_safely_8) {
        *pointer_2 = 0;
        return 0;
    }
    value_1 = AT(uint16, pointer_safely_7, 52);
    if (value_1 < 9) {
        *pointer_2 = value_1;
        if (value_1 > 0)
            return pointer_safely_4;
        return 0;
    }
    *pointer_2 = 8;
    return pointer_safely_4;
}

// Reads the address and size of the vehicle's deformation data.
int64 get_vehicle_deformation_layout(int64 arg_1, int64 recorded_vehicle) {
    int64 pointer_safely, pointer_safely_2, pointer_safely_3, pointer_safely_4, pointer_safely_5, pointer_safely_6, value_3,
        pointer_safely_7, pointer_safely_8, value_5;
    uint32 value_1, value_2;
    int value_4;
    uint64 buffer_1[4];

    read_item_component_info(buffer_1, recorded_vehicle);
    if (!buffer_1[0] || (pointer_safely = read_pointer_safely(buffer_1[0] + 352LL)) == 0) {
        value_1 = 0;
        pointer_safely_2 = 0;
    LABEL_8:
        pointer_safely_5 = 0;
        value_2 = 0;
        goto LABEL_9;
    }
    pointer_safely_2 = pointer_safely;
    pointer_safely_3 = read_pointer_safely(pointer_safely + 256);
    if (!pointer_safely_3 || (pointer_safely_4 = read_pointer_safely(pointer_safely_3 + 400)) == 0) {
        value_1 = 0;
        goto LABEL_8;
    }
    value_1 = AT(uint32, pointer_safely_4, 468);
    value_2 = AT(uint32, pointer_safely_4, 472);
    pointer_safely_5 = pointer_safely_4;
LABEL_9:
    if (value_1 - 4097 >= 0xFFFFF000 && value_2 < 0x1001 && (pointer_safely_6 = read_pointer_safely(pointer_safely_5)) != 0 &&
        (value_3 = pointer_safely_6, value_5 = pointer_safely_2 + 456, read_pointer_safely(pointer_safely_2 + 456)) &&
        AT(uint32, pointer_safely_2, 452) >= value_1) {
        pointer_safely_7 = value_5;
        *(uint64 *)arg_1 = 96 * value_2 + value_3 + 4LL * value_1 + 48;
        pointer_safely_8 = read_pointer_safely(pointer_safely_7);
        value_4 = 512;
        AT(uint64, arg_1, 8) = pointer_safely_8;
        if (value_1 < 0x200)
            value_4 = value_1;
        AT(uint32, arg_1, 16) = value_4;
        AT(uint32, arg_1, 20) = 0;
    } else {
        AT(uint64, arg_1, 16) = 0;
        *(uint128 *)arg_1 = 0u;
    }
    return arg_1;
}

// Checks the vehicle has deformation data.
int64 has_deformation_data(int64 recorded_vehicle) {
    int64 entity_component_data, pointer_safely, pointer_safely_2, pointer_safely_3;
    int64 value_1;

    entity_component_data = get_entity_component_data(recorded_vehicle, 0x61u);
    LOW32(value_1) = 0;
    if (entity_component_data && (pointer_safely = read_pointer_safely(entity_component_data + 24)) != 0)
        pointer_safely_2 = read_pointer_safely(pointer_safely + 352);
    else
        pointer_safely_2 = 0;
    lock_fragment_manager(1);
    if (pointer_safely_2) {
        pointer_safely_3 = read_pointer_safely(pointer_safely_2 + 280);
        if (pointer_safely_3)
            value_1 = AT(uint32, pointer_safely_3, 244) != 0;
    }
    lock_fragment_manager(0);
    return value_1;
}

// Collects pointers and count of the vehicle's deformable vertex data.
int64 get_vehicle_deformation_vertices(int64 recorded_vehicle, int64 arg_1) {
    int64 entity_component_data, pointer_safely, pointer_safely_2, pointer_safely_3, pointer_safely_4, pointer_safely_5, value_2,
        pointer_safely_6, pointer_safely_7, pointer_safely_8, pointer_safely_9, value_6, value_8, value_10;
    int64 pointer_safely_11, value_12, value_16, pointer_safely_12;
    uint32 value_1, value_3, value_5, value_9, value_15, pointer_safely_13;
    bool value_4, value_11;
    int value_7, deform_part_mask, deform_part_mask_2, pointer_safely_10, value_13, value_14;

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    entity_component_data = get_entity_component_data(recorded_vehicle, 0x61u);
    value_1 = 0;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    AT(uint128, arg_1, 24) = 0u;
    AT(uint128, arg_1, 40) = 0u;
    if (!entity_component_data)
        return value_1;
    pointer_safely = read_pointer_safely(entity_component_data + 24);
    if (!pointer_safely)
        return value_1;
    pointer_safely_2 = pointer_safely;
    pointer_safely_3 = read_pointer_safely(pointer_safely + 352);
    pointer_safely_4 = read_pointer_safely(pointer_safely_2 + 408);
    if (pointer_safely_4) {
        pointer_safely_4 = read_pointer_safely(pointer_safely_4 + 160);
        pointer_safely_5 = pointer_safely_4;
    } else {
        pointer_safely_5 = 0;
    }
    value_1 = 0;
    if (!pointer_safely_3 || (pointer_safely_4 = read_pointer_safely(pointer_safely_3 + 280)) == 0 ||
        (value_2 = pointer_safely_4, *(uint64 *)pointer_safely_4 != GAME_A79D8A8) || AT(uint16, pointer_safely_4, 144) == 0xFFFF) {
        LOW8(pointer_safely_4) = 1;
        value_2 = 0;
        pointer_safely_13 = pointer_safely_4;
    LABEL_13:
        pointer_safely_6 = pointer_safely_5;
        if (!pointer_safely_5)
            return value_1;
        goto LABEL_14;
    }
    pointer_safely_6 = read_pointer_safely(pointer_safely_4 + 112);
    pointer_safely_13 = 0;
    if (!pointer_safely_6)
        goto LABEL_13;
LABEL_14:
    pointer_safely_7 = read_pointer_safely(pointer_safely_6 + 48);
    value_1 = 0;
    *(uint64 *)arg_1 = pointer_safely_7;
    if (!pointer_safely_7)
        return value_1;
    pointer_safely_8 = read_pointer_safely(pointer_safely_6 + 64);
    AT(uint64, arg_1, 8) = pointer_safely_8;
    if (!pointer_safely_8)
        return value_1;
    value_3 = AT(uint16, pointer_safely_6, 56);
    value_4 = (uint8)pointer_safely_13 == 0;
    value_16 = 0;
    AT(uint32, arg_1, 40) = value_3;
    value_5 = AT(uint16, pointer_safely_6, 72);
    AT(uint32, arg_1, 44) = value_5;
    value_15 = value_5;
    if (value_4 && AT(uint32, value_2, 316) == value_5 && read_pointer_safely(value_2 + 320)) {
        AT(uint64, arg_1, 24) = value_2;
        AT(uint64, arg_1, 16) = read_pointer_safely(value_2 + 320);
        if (AT(uint32, value_2, 300) == value_3)
            pointer_safely_9 = read_pointer_safely(value_2 + 304);
        else
            pointer_safely_9 = 0;
        pointer_safely_12 = pointer_safely_9;
        AT(uint64, arg_1, 32) = pointer_safely_9;
    } else {
        pointer_safely_12 = 0;
    }
    value_6 = value_3;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    pointer_safely_13 = 0;
    value_12 = value_6;
    while (value_12 != value_8) {
        if (!(uint32)get_deform_part_info((int64 *)arg_1, value_8, &value_13, &value_14))
            goto LABEL_32;
        deform_part_mask = 0;
        deform_part_mask_2 = 0;
        if (value_8 && pointer_safely_12) {
            pointer_safely_10 = pointer_safely_12;
            LOW8(pointer_safely_10) = AT(uint8, pointer_safely_12, value_8) & 7;
            if ((uint8)(pointer_safely_10 - 2) > 2u) {
                pointer_safely_11 = pointer_safely_13;
                AT(uint32, arg_1, 48) = pointer_safely_13;
                if ((uint8)pointer_safely_10 == 5)
                    deform_part_mask = get_deform_part_mask((uint64 *)arg_1, value_8, value_10, pointer_safely_11);
                goto LABEL_30;
            }
            deform_part_mask_2 = get_deform_part_mask((uint64 *)arg_1, value_8, value_10, (uint32)(pointer_safely_10 - 2));
        }
        pointer_safely_13 |= deform_part_mask_2;
        AT(uint32, arg_1, 48) = pointer_safely_13;
    LABEL_30:
        value_7 |= deform_part_mask;
        AT(uint32, arg_1, 52) = value_7;
        if (value_14 + value_13 > value_15)
            return 0;
        ++value_9;
        value_16 = (uint32)(value_14 + value_16);
    LABEL_32:
        ++value_8;
    }
    value_11 = value_9 < 0x101;
    value_1 = 0;
    if (value_11)
        value_1 = value_16;
    if ((uint32)value_16 >= 0x601)
        return 0;
    return value_1;
}

// Reads two counts and a flag from a 22 byte part entry.
int64 get_deform_part_info(int64 *pointer_1, int arg_1, uint32 *pointer_2, uint32 *pointer_3) {
    int64 value_1, value_2;

    value_1 = *pointer_1;
    value_2 = (uint32)(22 * arg_1);
    *pointer_3 = *(uint16 *)(*pointer_1 + value_2 + 4);
    *pointer_2 = *(uint16 *)(value_1 + value_2 + 6);
    return AT(uint16, value_1, value_2) & 4;
}

// Returns the bit mask for a part's type.
int64 get_deform_part_mask(uint64 *pointer_1, int arg_1, int64 arg_2, int64 arg_3) {
    return (uint32)(1 << (*(uint8 *)(*pointer_1 + (uint32)(22 * arg_1) + 16LL) & 0xF));
}

// Returns bit 4 of a vehicle component.
int64 is_vehicle_component_bit_set(int64 recorded_vehicle) {
    int64 entity_component_data;

    entity_component_data = get_entity_component_data(recorded_vehicle, 0x4Fu);
    if (entity_component_data)
        return (AT(uint8, entity_component_data, 16) >> 4) & 1;
    else
        return 0;
}

// Returns the vehicle's embedded sub object if it matches.
int64 get_vehicle_model_instance(int64 entity) {
    int64 value_1, value_2, result;

    if (entity && AT(uint8, entity, 48) == 2)
        value_1 = AT(uint64, entity, 56);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 8);
    else
        value_2 = 0;
    result = 0;
    if (value_2 == value_1 + 464)
        return value_2;
    return result;
}

// Returns 0 if an extra is absent, else 1 or 2 for off or on.
int64 get_vehicle_extra_state(int64 tracked_entity_slot, uint32 arg_1) {
    uint32 value_1;

    value_1 = 0;
    if ((call_native_int(NATIVE_DECOR_EXIST_ON, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0) & 1) != 0)
        return (uint32)(call_native_int(NATIVE_DECOR_GET_BOOL, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0) & 1) + 1;
    return value_1;
}

// ============================================================================
//  Scaling Hooks
// ============================================================================

// Installs or removes the replaced function tables of a resized vehicle. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 hook_scaled_vehicle_vtables(int64 *scale_record, int arg_1) {
    int64 value_2, value_3, value_4;
    int value_1;
    uint32 i;
    int64 *entity_extension;
    int64 **pointer_1;
    int64 **pointer_2;
    int32 buffer_1[16];

    if (arg_1) {
        scale_record[7388] = 0;
        value_1 = 256;
        if ((*(uint64 *)GAME_E0DBC74) < 0x100u)
            value_1 = (*(uint64 *)GAME_E0DBC74);
        entity_extension = 0;
        for (i = 0; value_1 != i; ++i) {
            if (entity_extension)
                goto LABEL_23;
            value_2 = *scale_record;
            entity_extension = (int64 *)get_entity_extension(*scale_record, i);
            if ((uint32)is_valid_pointer(entity_extension) && (*entity_extension == GAME_A78A868 || *entity_extension == GAME_A78A648) &&
                (entity_extension[1] & 0xFFFFFFFFFFFFFFF0LL) == value_2)
                scale_record[7388] = (int64)entity_extension;
            else
                entity_extension = 0;
        }
        if (entity_extension) {
        LABEL_23:
            value_3 = *entity_extension;
            scale_record[7389] = *entity_extension;
            copy_memory(scale_record + 7390, (const void *)(value_3 - 64), 0x280u);
            scale_record[7407] = (int64)hook_scaled_wheel_force;
            scale_record[7412] = (int64)hook_scaled_physics_step;
            scale_record[7410] = (int64)hook_wheel_update_first;
            scale_record[7415] = (int64)hook_wheel_update_second;
            scale_record[7421] = (int64)hook_wheel_update_third;
            atomic_or(buffer_1, 0);
            *(uint64 *)scale_record[7388] = scale_record + 7398;
            copy_memory(scale_record + 7470, (const void *)GAME_A7B4EE0, 0x680u);
            scale_record[7495] = (int64)hook_scaled_mass_properties;
            scale_record[7500] = (int64)hook_scaled_force_check;
            scale_record[7669] = (int64)scale_impulse_array;
            original_contact_function = scale_record[7544];
            scale_record[7544] = (int64)hook_ignore_carried_ped_contact;
            install_contact_hook((int64)(scale_record + 7478));
            atomic_or(buffer_1, 0);
            *(uint64 *)scale_record[1] = scale_record + 7478;
            return 1;
        }
        return 0;
    } else {
        pointer_1 = (int64 **)scale_record[7388];
        if (pointer_1 && *pointer_1 == scale_record + 7398)
            *pointer_1 = (int64 *)scale_record[7389];
        pointer_2 = (int64 **)scale_record[1];
        if (*pointer_2 == scale_record + 7478) {
            *pointer_2 = (int64 *)GAME_A7B4F20;
            if ((uint32)is_scaled_vehicle_alive(scale_record)) {
                if ((uint32)is_vehicle_physics_intact(scale_record))
                    refresh_vehicle_physics(scale_record);
            }
        }
        scale_record[7388] = 0;
        return 1;
    }
}

// Draw hook that fixes up the matrices of a resized vehicle.
int64 draw_scaled_vehicle_hook(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    float amount_1, amount_2;
    uint32 value_1;
    Vec256 vector_6, vector_7, vector_8, vector_9;

    wide_1 = AT(uint128, arg_4, 48);
    vector_1 = (Vec128)AT(uint32, arg_4, 28);
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + 1.0;
    *(uint128 *)vector_7.m256_f32 = AT(uint128, arg_4, 32);
    *(uint128 *)&vector_7.m256_f32[4] = wide_1;
    wide_2 = AT(uint128, arg_4, 16);
    *(uint128 *)vector_6.m256_f32 = *(uint128 *)arg_4;
    *(uint128 *)&vector_6.m256_f32[4] = wide_2;
    wide_3 = pointer_1[3];
    wide_5 = pointer_1[1];
    wide_4 = *pointer_1;
    *(uint128 *)vector_9.m256_f32 = pointer_1[2];
    *(uint128 *)&vector_9.m256_f32[4] = wide_3;
    *(uint128 *)vector_8.m256_f32 = wide_4;
    *(uint128 *)&vector_8.m256_f32[4] = wide_5;
    if (vector_1.m128_f32[0] != 0.0)
        scale_matrix_axes(&vector_6, vector_2.m128_f32[0]);
    amount_1 = *((float *)pointer_1 + 7);
    if (amount_1 != 0.0)
        scale_matrix_axes(&vector_8, amount_1 + 1.0);
    if (vector_1.m128_f32[0] != 0.0 && (AT(uint8, arg_1, 668) & 3) == 1) {
        vector_3 = v_blendps(vector_2, (Vec128)(*(int128 *)0x242250LL), 14);
        value_1 = 320;
        vector_4 = v_shufps(vector_3, vector_3, 64);
        while (value_1 <= 0x1AF) {
            vector_5.m128_u64[0] = AT(uint64, arg_1, value_1);
            amount_2 = (float)(*(float *)(arg_1 + value_1 + 8) * *(float *)(arg_1 + value_1 + 8)) +
                       (float)((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) +
                               (float)(*(float *)(arg_1 + value_1 + 4) * *(float *)(arg_1 + value_1 + 4)));
            if (fabs((float)((float)-(float)(vector_1.m128_f32[0] + 1.0) * (float)(vector_1.m128_f32[0] + 1.0)) + amount_2) >
                fabs(amount_2 + -1.0)) {
                vector_5.m128_i32[2] = *(uint32 *)(arg_1 + value_1 + 8);
                vector_5.m128_i32[3] = 0;
                AT(Vec128, arg_1, value_1) = v_mulps(vector_5, vector_4);
            }
            value_1 += 16 * (value_1 == 352) + 16;
        }
    }
    return ((int64 (*)())GAME_A660408)(arg_1, arg_2, arg_3, &vector_6, &vector_8);
}

// Hook that scales the velocity change for a resized vehicle.
int64 hook_scaled_wheel_force(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, float amount_1, float amount_2) {
    int64 scale_record, scale_record_2, value_1, i, result, value_2;
    float amount_3, amount_4;
    float buffer_1[3];

    amount_3 = amount_2;
    amount_4 = amount_1;
    value_2 = arg_4;
    scale_record = get_scale_record_for_object(arg_1);
    scale_record_2 = scale_record;
    if (arg_1 == AT(uint64, scale_record, 59104) && *(uint64 *)scale_record &&
        (AT(float, scale_record, 55372) == 1.0 || !(uint32)is_vehicle_physics_intact((uint64 *)scale_record) ||
         (apply_scale_to_all_joints(scale_record_2), arg_1 == AT(uint64, scale_record_2, 59104))) &&
        *(uint64 *)scale_record_2 && (uint8)(*(uint8 *)(*(uint64 *)scale_record_2 + 250LL) - 7) <= 1u) {
        value_1 = *(uint64 *)(AT(uint64, scale_record_2, 8) + 32LL);
    } else {
        value_1 = 0;
    }
    if (!(uint32)is_valid_pointer(value_1))
        return (*(int64(**)(int64, int64, int64, int64, float, float))(AT(uint64, scale_record_2, 59112) + 72LL))(
            arg_1, arg_2, arg_3, value_2, amount_4, amount_3);
    for (i = 0; i != 3; ++i)
        buffer_1[i] = *(float *)(value_1 + 4 * i + 672);
    (*(void (**)(int64, int64, int64, int64, float, float))(AT(uint64, scale_record_2, 59112) + 72LL))(arg_1, arg_2, arg_3, value_2,
                                                                                                       amount_4, amount_3);
    for (result = 0; result != 3; ++result)
        *(float *)(value_1 + 4 * result + 672) =
            (float)((float)(*(float *)(value_1 + 4 * result + 672) - buffer_1[result]) * AT(float, scale_record_2, 55372)) +
            buffer_1[result];
    return result;
}

// Hook that prepares resized joints before the game's own method.
int64 hook_scaled_physics_step(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 scale_record, scale_record_2;

    scale_record = get_scale_record_for_object(arg_1);
    scale_record_2 = scale_record;
    if (arg_1 == AT(uint64, scale_record, 59104) && *(uint64 *)scale_record && AT(float, scale_record, 55372) != 1.0 &&
        (uint32)is_vehicle_physics_intact((uint64 *)scale_record))
        apply_scale_to_all_joints(scale_record_2);
    return (*(int64(**)(int64, int64, int64))(AT(uint64, scale_record_2, 59112) + 112LL))(arg_1, arg_2, arg_3);
}

// Runs the original method and then repositions scaled wheels.
int64 hook_wheel_update_first(int64 arg_1) {
    int64 result;
    uint64 *scale_record;

    scale_record = (uint64 *)get_scale_record_for_object(arg_1);
    result = (*(int64(**)(int64))(scale_record[7389] + 96LL))(arg_1);
    if (arg_1 == scale_record[7388]) {
        if (*scale_record)
            scale_wheel_positions(scale_record);
    }
    return result;
}

// Second method hook that repositions scaled wheels.
int64 hook_wheel_update_second(int64 arg_1) {
    int64 result;
    uint64 *scale_record;

    scale_record = (uint64 *)get_scale_record_for_object(arg_1);
    result = (*(int64(**)(int64))(scale_record[7389] + 136LL))(arg_1);
    if (arg_1 == scale_record[7388]) {
        if (*scale_record)
            scale_wheel_positions(scale_record);
    }
    return result;
}

// Third method hook that repositions scaled wheels.
int64 hook_wheel_update_third(int64 arg_1) {
    int64 result;
    uint64 *scale_record;

    scale_record = (uint64 *)get_scale_record_for_object(arg_1);
    result = (*(int64(**)(int64))(scale_record[7389] + 184LL))(arg_1);
    if (arg_1 == scale_record[7388]) {
        if (*scale_record)
            scale_wheel_positions(scale_record);
    }
    return result;
}

// Scales mass, inertia and centre around the game's physics update.
int64 hook_scaled_mass_properties(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, i, j, value_6, value_7, value_8, value_9, k, result;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    char value_5;
    uint32 buffer_1[9];

    value_1 = AT(uint64, arg_1, 352);
    value_2 = AT(uint64, arg_1, 408);
    amount_1 = AT(float, arg_1, 108) + 1.0;
    amount_14 = amount_1;
    if (value_1) {
        value_3 = 0;
        value_4 = value_1 + 208;
        if ((AT(uint8, value_1, 1306) & 8) == 0)
            value_4 = 0;
        if (value_4) {
            for (i = 0; i != 3; ++i) {
                amount_2 = *(float *)(value_4 + 4 * i);
                *(float *)&buffer_1[i] = amount_2;
                *(float *)&buffer_1[i + 3] = amount_1 * amount_2;
                *(float *)(value_4 + 4 * i) = amount_1 * amount_2;
            }
            value_5 = 1;
            value_3 = value_4;
        } else {
            value_5 = 0;
        }
    } else {
        value_5 = 0;
        value_3 = 0;
    }
    ((int64 (*)())GAME_A7B4FA8)(arg_1);
    amount_3 = amount_14;
    if (value_5) {
        for (j = 0; j != 3; ++j) {
            if (*(float *)(value_3 + 4 * j) == *(float *)&buffer_1[j + 3])
                *(uint32 *)(value_3 + 4 * j) = buffer_1[j];
        }
    }
    if (!((uint8)value_5 | (value_1 == 0)) && amount_3 != 1.0 && AT(char, value_2, 185) < 0 && (AT(uint8, arg_1, 425) & 1) == 0 &&
        **(uint16 **)(value_1 + 384) != 0xFFFF) {
        value_6 = AT(uint64, value_2, 16);
        value_7 = AT(uint64, value_1, 264);
        value_8 = 0;
        amount_4 = AT(float, value_1, 76) / AT(float, value_6, 76);
        value_9 = AT(uint64, value_6, 32);
        amount_5 = minf(amount_4, 1.0);
        amount_6 = minf(amount_4 / (float)(amount_3 * (float)(amount_3 * amount_3)), 1.0);
        amount_7 = amount_6 * amount_6;
        amount_8 = amount_5 - amount_6;
        amount_9 = 0.0;
        amount_10 = (float)(amount_5 * amount_5) - amount_7;
        while (value_8 != 3) {
            amount_11 = amount_3 * (float)(*(float *)(value_9 + 4 * value_8 + 80) - *(float *)(value_2 + 4 * value_8 + 96));
            *(float *)(value_7 + 4 * value_8 + 80) = (float)(amount_11 * amount_8) + *(float *)(value_7 + 4 * value_8 + 80);
            amount_12 = amount_11 * (float)(amount_10 * (float)(amount_11 * AT(float, value_1, 76)));
            *(float *)&buffer_1[value_8 + 6] = amount_12;
            amount_9 = amount_9 + amount_12;
            ++value_8;
        }
        for (k = 0; k != 3; ++k) {
            amount_13 = (float)(amount_9 - *(float *)&buffer_1[k + 6]) + *(float *)(value_1 + 4 * k + 64);
            *(float *)(value_1 + 4 * k + 64) = amount_13;
            *(float *)(value_1 + 4 * k + 80) = 1.0 / amount_13;
        }
    }
    result = vehicle_scale_records;
    if (arg_1 != AT(uint64, vehicle_scale_records, 8))
        result = resized_vehicle;
    if (value_1 && arg_1 == AT(uint64, result, 8))
        AT(uint32, result, 55376) = AT(uint32, value_1, 76);
    return result;
}

// Scales a force before and after the game's function.
int64 hook_scaled_force_check(int64 arg_1, int64 arg_2, double amount_1, float amount_2) {
    int64 value_1, result;
    uint64 i;
    float amount_3;

    value_1 = AT(uint64, arg_1, 352);
    amount_3 = AT(float, arg_1, 108) + 1.0;
    result = (uint8)((int64 (*)())GAME_A7B4FD0)(amount_1, amount_3 * (float)(amount_3 * (float)(amount_2 * amount_3)));
    if ((uint32)result != 0 && value_1 != 0) {
        for (i = 0; (AT(uint8, value_1, 1306) & 8) != 0 && i < 3; ++i)
            *(float *)(arg_2 + 4 * i) = amount_3 * *(float *)(arg_2 + 4 * i);
    }
    return result;
}

// Probably: refuses one contact case for the protected vehicle and a ped.
int64 hook_ignore_carried_ped_contact(int64 arg_1, int64 arg_2) {
    int64 value_1;

    if (arg_2 && vehicles_int_2de798 && arg_1 == contact_hooked_vehicle && (AT(uint8, arg_2, 332) & 1) != 0 &&
        (value_1 = AT(uint64, arg_2, 72)) != 0 && AT(uint8, value_1, 48) == 2)
        return 0;
    else
        return ((long (*)())original_contact_function)(arg_1);
}

// Replaces an object's contact function with the menu's one.
int64 install_contact_hook(int64 arg_1) {
    int64 result;

    result = AT(uint64, arg_1, 584);
    vehicles_long_2de7b8 = result;
    AT(uint64, arg_1, 584) = hook_record_ped_contacts;
    return result;
}

// Notes which peds touch the resized vehicle.
int64 hook_record_ped_contacts(int64 arg_1, uint32 *pointer_1) {
    int64 result, value_1, value_2, value_5;
    uint32 value_3;
    int value_4;
    uint32 value_6;
    int64 *pointer_2;

    result = ((long (*)())vehicles_long_2de7b8)();
    value_1 = *(uint64 *)&pointer_1[2 * ((*pointer_1 & 1) == 0) + 8];
    if (value_1 && (AT(uint8, value_1, 332) & 1) != 0)
        value_2 = AT(uint64, value_1, 72);
    else
        value_2 = 0;
    if (ped_contact_mode && arg_1 == contact_hooked_vehicle && value_2 && AT(uint8, value_2, 48) == 2) {
        pointer_2 = (int64 *)(pointer_1 + 6);
        value_3 = 0;
        value_4 = 0;
        while (1) {
            value_5 = *pointer_2;
            if (!value_5 || value_3 > 0x3F || value_4)
                break;
            value_4 = AT(uint8, value_5, 139);
            ++value_3;
            pointer_2 = (int64 *)(value_5 + 32);
        }
        if (value_4) {
            value_6 = 4 * (atomic_fetch_add(&vehicles_int_2de7c4, 1u) & 3);
            *(uint32 *)((char *)&contacted_ped_indices + value_6) = AT(uint32, value_2, 156);
            *(uint32 *)((char *)&vehicles_data_2de7e0 + value_6) = menu_frame_counter;
        }
    }
    return result;
}

// ============================================================================
//  Vehicle Resizing
// ============================================================================

// Returns the number of slots of the vehicle pool, at most 1024.
int64 get_vehicle_pool_size(void) {
    int64 game_global_pointer, result;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if (!game_global_pointer)
        return 0;
    value_1 = AT(uint32, game_global_pointer, 12);
    result = 1024;
    if (value_1 < 0x400)
        return value_1;
    return result;
}

// Reattaches or forgets the trailer remembered for a resized vehicle.
int64 release_scaled_vehicle_trailer(int64 arg_1) {
    int64 result;
    int128 model_hash;
    int128 *tracked_entity_slot;

    tracked_entity_slot = (int128 *)(arg_1 + 56);
    result = get_vehicle_trailer((uint128 *)(arg_1 + 56), &model_hash);
    if (!(uint32)result) {
        result = get_entity_from_handle((uint64 *)(arg_1 + 58440));
        if (result) {
            result = get_entity_from_handle(tracked_entity_slot);
            if (result)
                result = call_native_int(NATIVE_ATTACH_VEHICLE_TO_TRAILER, tracked_entity_slot, 5, AT(uint64, arg_1, 58440),
                                         AT(uint64, arg_1, 58448), 0);
        }
        AT(uint128, arg_1, 58440) = 0u;
    }
    return result;
}

// Keeps up to 17 attached things in place and on the ground while resized.
void update_scaled_vehicle_attachments(int64 arg_1, int arg_2) {
    uint128 wide_1, wide_3;
    int64 value_1, value_2, value_3, entity, entity_2, value_4, entity_3, entity_physics_record, value_5, text, value_10, model_hash;
    float amount_1, amount_2, amount_3, amount_4, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14;
    int128 wide_2, wide_4;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int value_6, cast_ray_2, value_13;
    double amount_5, amount_6;
    bool value_7;
    char value_8;
    uint64 value_9;
    uint32 value_11, value_12;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    value_1 = arg_1 + 57056;
    value_2 = 0;
    value_10 = arg_1;
    wide_3 = wide_1;
    while (value_2 != 17) {
        if (*(uint64 *)(value_1 + 80 * value_2)) {
            value_3 = value_1 + 80 * value_2;
            entity = get_entity_from_handle((uint64 *)(value_3 + 8));
            entity_2 = *(uint64 *)value_3;
            if (*(uint64 *)value_3) {
                if (!_bittest(&arg_2, value_2)) {
                    if (entity != entity_2)
                        goto LABEL_7;
                    if (AT(float, value_3, 40) == 0.0 || (uint32)set_entity_physics_scale(entity_2, value_3 + 40, AS(vec_f4, 1.0))) {
                        if (AT(int, value_3, 76) > 30 || get_ped_vehicle((int128 *)(value_3 + 8), &text)) {
                        LABEL_7:
                            *(uint64 *)value_3 = 0;
                            goto LABEL_8;
                        }
                        *(uint64 *)&wide_4 = game_417710(*(uint32 *)(*(uint64 *)value_3 + 156LL));
                        if (!(uint32)is_valid_pointer(wide_4) || !AT(uint64, wide_4, 16)) {
                            value_4 = value_10;
                            ++AT(uint32, value_3, 76);
                            if (AT(uint32, value_4, 58416) != 4) {
                                entity_3 = *(uint64 *)value_3;
                                LOW32(wide_4) = *(uint32 *)(*(uint64 *)value_3 + 156LL);
                                entity_physics_record = find_entity_physics_record(entity_3, wide_4);
                                value_13 = arg_2;
                                if (entity_physics_record)
                                    amount_1 = *(float *)(*(uint64 *)(game_4113B0(wide_4) + 2328) + 40LL);
                                else
                                    amount_1 = 0.0;
                                value_5 = *(uint64 *)value_3;
                                amount_14 = amount_1;
                                get_entity_coords_2d(value_5, (float *)&value_9);
                                wide_2 = value_9;
                                amount_2 = AT(float, value_3, 64);
                                amount_3 = AT(float, value_3, 60);
                                vector_2.m128_i32[0] = HIGH32(value_9);
                                vector_2.m128_i32[1] = HIGH32(value_9);
                                vector_2.m128_i32[2] = (uint128)value_9 >> 96;
                                vector_2.m128_i32[3] = vector_2.m128_i32[2];
                                vector_1 = vector_2;
                                amount_12 = AT(float, value_5, 120);
                                amount_4 = *(float *)&value_9 - AT(float, value_3, 48);
                                vector_6 = vector_2;
                                vector_1.m128_f32[0] = *((float *)&value_9 + 1) - AT(float, value_3, 52);
                                vector_3 = vector_1;
                                vector_3.m128_f32[0] = (float)(amount_4 * amount_3) + (float)(vector_1.m128_f32[0] * amount_2);
                                amount_11 = (float)(vector_1.m128_f32[0] * amount_3) - (float)(amount_4 * amount_2);
                                vector_4 = v_blendvps(
                                    vector_3,
                                    v_blendvps(vector_3,
                                               v_blendvps((Vec128)(AT(uint32, value_3, 68) ^ wide_3), (Vec128)AT(uint32, value_3, 68),
                                                          v_cmpltss((Vec128)0x3DCCCCCDu, vector_3)),
                                               v_cmpltss(vector_3, (Vec128)AT(uint32, value_3, 68))),
                                    v_cmpltss((Vec128)(AT(uint32, value_3, 68) ^ wide_3), vector_3));
                                value_6 = 2;
                                while (1) {
                                    amount_5 = *(double *)vector_6.m128_u64;
                                    value_7 = value_6-- == 0;
                                    amount_6 = *(double *)&wide_2;
                                    if (value_7)
                                        break;
                                    amount_7 = AT(float, value_3, 60);
                                    amount_8 = AT(float, value_3, 64);
                                    *(float *)&model_hash = (float)((float)(amount_7 * vector_4.m128_f32[0]) + AT(float, value_3, 48)) -
                                                            (float)(amount_8 * amount_11);
                                    value_11 = model_hash;
                                    *((float *)&model_hash + 1) =
                                        (float)(amount_11 * amount_7) +
                                        (float)((float)(vector_4.m128_f32[0] * amount_8) + AT(float, value_3, 52));
                                    value_12 = HIGH32(model_hash);
                                    amount_13 = AT(float, value_3, 56);
                                    wide_4 = wide_2;
                                    vector_5 = vector_4;
                                    cast_ray_2 = cast_ray((int)value_3 + 48, (int)&model_hash, 19, (int)value_3 + 24, (int)&value_8, 0);
                                    *(uint64 *)&amount_6 = value_11;
                                    *(uint64 *)&amount_5 = value_12;
                                    wide_2 = wide_4;
                                    if (!cast_ray_2)
                                        break;
                                    vector_4 = (Vec128)(*(uint128 *)&vector_5 ^ wide_3);
                                    model_hash = wide_4;
                                }
                                if (amount_14 > 0.0 &&
                                    (uint32)get_ground_height_at(&amount_10, amount_6, amount_5, AT(float, value_3, 56)) == 2) {
                                    amount_9 = (float)(amount_12 - amount_10) - amount_14;
                                    if (amount_9 < -0.1 ||
                                        AT(uint32, value_3, 72) && amount_9 < 4.0 && amount_9 > 0.25 && AT(int, value_3, 76) <= 5) {
                                        amount_13 = amount_10 + amount_14;
                                        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(value_3 + 8), 8,
                                                                  &model_hash, 1, 0);
                                    }
                                }
                                arg_2 = value_13;
                            }
                        }
                    }
                }
            }
        }
    LABEL_8:
        ++value_2;
    }
}

// Checks that a resized vehicle still has the same wheel objects.
int64 are_scaled_wheels_unchanged(uint32 *scale_record) {
    uint32 value_1;
    int64 entity, entity_extension, value_2, value_4, value_5;
    int value_3;
    bool value_6;
    uint64 *pointer_1;

    value_1 = 0;
    if ((uint32)is_scaled_vehicle_alive(scale_record)) {
        if ((uint32)is_vehicle_physics_intact(scale_record)) {
            entity = *(uint64 *)scale_record;
            entity_extension = get_entity_extension(*(uint64 *)scale_record, 0x32u);
            value_2 = *((uint64 *)scale_record + 4);
            if (entity_extension == value_2) {
                if (entity_extension) {
                    if (!(uint32)are_vehicle_wheels_consistent(*((uint64 *)scale_record + 4), entity))
                        return value_1;
                    value_3 = AT(uint32, value_2, 148);
                    if (value_3 != scale_record[12])
                        return value_1;
                } else {
                    value_3 = scale_record[12];
                }
                pointer_1 = scale_record + 11924;
                value_4 = 0;
                value_1 = 1;
                while (value_3 != value_4) {
                    value_5 = *(uint64 *)(AT(uint64, value_2, 152) + 8 * value_4++);
                    value_6 = value_5 == *pointer_1;
                    pointer_1 += 6;
                    if (!value_6)
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Checks that the resize record still points at the same vehicle.
int64 is_scaled_vehicle_alive(uint32 *scale_record) {
    uint32 value_1;

    value_1 = 0;
    if (is_vehicle_of_model(*(uint64 *)scale_record, 0))
        return *(uint32 *)(*(uint64 *)scale_record + 156LL) == scale_record[10];
    return value_1;
}

// Restores resized vehicles to normal size and resets the records.
int64 end_vehicle_resizing(int64 scale_record) {
    int64 value_1, value_2, result, i;
    int is_vehicle_parked_on_wheels_2, is_scaled_vehicle_alive_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    do {
        AT(uint32, scale_record, 58420) = 100;
        reapply_trailer_after_resize(scale_record);
        if ((uint32)is_scaled_vehicle_alive((uint32 *)scale_record)) {
            if ((uint32)are_scaled_wheels_unchanged((uint32 *)scale_record)) {
                is_vehicle_parked_on_wheels_2 = 0;
                if (AT(uint32, scale_record, 72) != 100)
                    is_vehicle_parked_on_wheels_2 = is_vehicle_parked_on_wheels((uint32 *)scale_record, value_1, value_2);
                AT(uint32, scale_record, 58460) = is_vehicle_parked_on_wheels_2;
                set_vehicle_size((uint64 *)scale_record, 100);
                update_scaled_vehicle_riders((float *)scale_record);
                hook_scaled_vehicle_vtables((int64 *)scale_record, 0);
            } else {
                AT(uint32, scale_record, 58460) = 0;
                set_vehicle_size((uint64 *)scale_record, 100);
                update_scaled_vehicle_riders((float *)scale_record);
                hook_scaled_vehicle_vtables((int64 *)scale_record, 0);
                if ((uint32)is_entity_vehicle(*(uint64 *)scale_record))
                    begin_vehicle_resizing(scale_record, *(uint64 *)scale_record, 1);
            }
        }
        if (AT(uint32, scale_record, 58416) == 3) {
            if ((uint32)is_scaled_vehicle_alive((uint32 *)scale_record))
                scale_vehicle_suspension_data((int64 *)scale_record, 1.0);
            scaled_suspension_owner = 0;
        }
        if (scale_record == resized_vehicle) {
            is_scaled_vehicle_alive_2 = is_scaled_vehicle_alive((uint32 *)scale_record);
            restore_all_scaled_values(scale_record, is_scaled_vehicle_alive_2);
        }
        value_1 = 0;
        result = hook_scaled_vehicle_vtables((int64 *)scale_record, 0);
        for (i = 55648; i != 57056; i += 88) {
            if (AT(uint64, scale_record, i))
                result = release_carried_entity(scale_record + i);
        }
        *(uint64 *)scale_record = 0;
        AT(uint32, scale_record, 58424) = 0;
        if (scale_record != resized_vehicle)
            break;
        resize_ride_state = 0;
        scaled_camera_vehicle = 0;
        vehicle_size_scale = 1065353216;
        vehicle_size_percent = 100;
        ++game_native_call_count;
        scale_record = vehicle_scale_records;
    } while (*(uint64 *)vehicle_scale_records);
    return result;
}

extern Vec256 ymmword_2D9938;
extern Vec256 ymmword_2D9918;
extern Vec256 ymmword_2D98F8;
extern Vec256 ymmword_2D98D8;

// Records a vehicle's original data and installs what resizing needs.
int64 begin_vehicle_resizing(int64 arg_1, int64 entity, int arg_2) {
    int64 value_1, entity_extension, value_3, match_fragment_joints_2, value_4, match_fragment_joints_3, value_5, value_6, value_7, value_8,
        i, value_9, value_10, j;
    int64 value_11, value_12, value_13, k, value_14, m, value_15, value_17, value_18, value_19, value_20, value_21, value_23, scale_record;
    int64 value_25, value_26, value_27, entity_extension_2, entity_extension_3, value_31, n, vehicle_suspension_entry, value_32, value_33,
        vehicle_wheel_entry, value_34, value_35, value_37;
    int64 value_39, value_40, value_41, value_42;
    uint32 vehicle_kind, value_2, value_30, value_38;
    int128 wide_1, wide_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, lowest_wheel_offset, lowest_wheel_offset_2, amount_6;
    bool value_16;
    int value_22, value_24, is_valid, value_29, value_36;
    Vec128 vector_1;
    char value_28;
    uint32 *pointer_1;
    uint32 *pointer_2;

    value_1 = AT(uint64, entity, 56);
    value_40 = arg_1;
    entity_extension = get_entity_extension(entity, 0x32u);
    vehicle_kind = get_vehicle_kind(entity);
    if (entity_extension) {
        if (!(uint32)are_vehicle_wheels_consistent(entity_extension, entity))
            return 0;
    } else if (vehicle_kind < 3) {
        return 0;
    }
    wide_1 = AT(uint32, entity, 92);
    value_39 = value_1;
    value_2 = 0;
    if (*(float *)&wide_1 == 0.0 && AT(float, entity, 108) == 0.0) {
        lowest_wheel_offset_2 = *(float *)&arg_2;
        if ((uint32)is_valid_pointer(value_39)) {
            value_3 = AT(uint64, value_39, 352);
            value_2 = 0;
            amount_6 = 0.0;
            if (entity_extension)
                amount_6 = AT(float, entity_extension, 148);
            value_41 = value_3;
            value_42 = value_40 + 80;
            match_fragment_joints_2 = match_fragment_joints(entity, value_39, value_3, (uint64 *)(value_40 + 80), 0xC0u, &value_38);
            if (match_fragment_joints_2) {
                value_4 = LOW32(amount_6);
                match_fragment_joints_3 = match_fragment_joints_2;
                value_5 = 0;
                value_6 = value_40 + 47696;
                value_7 = value_40 + 47704;
                while (value_5 != value_4) {
                    value_2 = 0;
                    value_8 = *(uint64 *)(AT(uint64, entity_extension, 152) + 8 * value_5);
                    amount_1 = AT(float, value_8, 4752);
                    if (amount_1 <= 0.02 || amount_1 >= 2.5)
                        return value_2;
                    *(uint64 *)(value_6 + 48 * value_5) = value_8;
                    for (i = 0; i != 18; i += 2)
                        *(uint32 *)(value_7 + 2 * i) = *(uint32 *)(value_8 + *(uint16 *)((char *)&vehicles_data_266810 + i));
                    ++value_5;
                    value_7 += 48;
                }
                value_9 = value_38;
                value_10 = value_42;
                value_2 = 0;
                for (j = 0; j != value_9; ++j) {
                    value_11 = *(uint64 *)(AT(uint64, match_fragment_joints_3, 112) + 8 * j);
                    value_12 = *(uint64 *)(value_10 + 248 * j);
                    if (value_11 != value_12 && AT(uint8, value_11, 16) == 8 && AT(uint32, value_11, 60) == 1) {
                        amount_2 = AT(float, value_12, 20);
                        if (amount_2 > 0.1) {
                            amount_3 = AT(float, value_12, 44);
                            if (amount_3 > 0.0099999998) {
                                amount_4 = AT(float, value_11, 20) / amount_2;
                                if (amount_4 >= 0.090000004 && amount_4 <= 4.0500002 && fabs(amount_4 + -1.0) > 0.0099999998 &&
                                    fabs(AT(float, value_11, 44) - (float)(amount_3 * amount_4)) < 0.000099999997) {
                                    value_13 = AT(uint32, entity_extension, 148);
                                    for (k = 0; value_13 != k; ++k) {
                                        value_14 = *(uint64 *)(AT(uint64, entity_extension, 152) + 8 * k);
                                        if (*(uint16 *)(AT(uint64, value_41, 360) + 2LL * (uint32)(3 * j)) == AT(uint16, value_14, 4520) &&
                                            (AT(uint8, value_14, 4500) & 0x40) == 0 &&
                                            fabs(AT(float, value_14, 4752) - amount_2) < 0.000099999997 &&
                                            fabs((float)(amount_3 * -2.0) + AT(float, value_14, 4760)) < 0.000099999997) {
                                            for (m = 0; m != 18; ++m) {
                                                value_15 = vehicles_data_266830[m];
                                                AT(uint32, value_11, value_15) = AT(uint32, value_12, value_15);
                                            }
                                            break;
                                        }
                                    }
                                    value_16 = value_13 == k;
                                    value_10 = value_42;
                                    value_2 |= !value_16;
                                }
                            }
                        }
                    }
                }
                if (value_2) {
                    value_37 = value_9;
                    refresh_fragment_group(match_fragment_joints_3);
                    value_9 = value_37;
                }
                if (lowest_wheel_offset_2 == 0.0) {
                    value_17 = value_42;
                    value_18 = value_9;
                    LOW32(value_42) = 1065353216;
                    if ((uint32)refresh_joint_base_values(value_41, match_fragment_joints_3, value_17, value_9, 1.0)) {
                        value_19 = value_40;
                        value_20 = value_41;
                        value_21 = value_39;
                        amount_5 = amount_6;
                        value_41 = match_fragment_joints_3;
                        *(uint64 *)value_40 = entity;
                        pointer_1 = (uint32 *)(value_19 + 49728);
                        value_22 = AT(uint32, entity, 156);
                        AT(uint32, value_19, 49712) = 0;
                        AT(uint32, value_19, 58456) = 0;
                        AT(uint32, value_19, 40) = value_22;
                        AT(uint64, value_19, 8) = value_21;
                        AT(uint64, value_19, 16) = value_20;
                        AT(uint64, value_19, 24) = match_fragment_joints_3;
                        AT(uint64, value_19, 32) = entity_extension;
                        AT(uint32, value_19, 49716) = value_18;
                        AT(uint32, value_19, 44) = value_18;
                        AT(float, value_19, 48) = amount_5;
                        AT(uint32, value_19, 72) = 100;
                        value_23 = 1408;
                        vector_1 = (Vec128)AT(uint32, value_21, 172);
                        while (value_23) {
                            *pointer_1++ = 0;
                            --value_23;
                        }
                        AT(uint32, value_19, 58416) = vehicle_kind;
                        AT(uint64, value_19, 55360) = v_blendps(vector_1, (Vec128)(*(int128 *)0x242250LL), 2).m128_u64[0];
                        value_24 = 0;
                        AT(uint32, value_19, 55372) = 1065353216;
                        if (entity_extension)
                            value_24 = AT(uint32, entity_extension, 256);
                        scale_record = value_40;
                        value_25 = value_40;
                        AT(uint32, value_40, 55368) = value_24;
                        value_26 = 248 * value_18;
                        value_27 = 0;
                        lowest_wheel_offset_2 = get_lowest_wheel_offset(value_25);
                        while (value_26 != value_27) {
                            value_28 = *(uint8 *)(scale_record + value_27 + 96);
                            amount_6 = (float)(lowest_wheel_offset_2 + *(float *)(scale_record + value_27 + 300)) +
                                       *(float *)(scale_record + value_27 + 128);
                            if (is_joint_type_four_or_five(value_28) && amount_6 > 0.0 && *(float *)&value_42 > amount_6 &&
                                !is_resized_boat_low(scale_record)) {
                                wide_2 = LOW32(amount_6);
                                AT(float, scale_record, 55364) = amount_6;
                                LOW32(value_42) = wide_2;
                            }
                            value_27 += 248;
                        }
                        if (vehicle_kind == 3) {
                            entity_extension_2 = get_entity_extension(entity, 0x14u);
                            if (is_resized_boat_low(scale_record))
                                LOW32(lowest_wheel_offset) = AT(uint32, value_41, 56) ^ 0x80000000;
                            else
                                lowest_wheel_offset = get_lowest_wheel_offset(scale_record);
                            vehicles_int_2d9820 = LOW32(lowest_wheel_offset);
                            is_valid = is_valid_pointer(entity_extension_2);
                            value_29 = 0;
                            entity_extension_3 = entity_extension_2;
                            if (!is_valid)
                                entity_extension_3 = 0;
                            ((int64 *)&scaled_suspension_data)[0] = entity_extension_3;
                            if (is_valid) {
                                value_30 = AT(uint32, entity_extension_2, 516);
                                LOW32(scaled_suspension_owner) = value_30;
                                if (AT(float, entity_extension_2, 720) == 0.0 && AT(float, entity_extension_2, 724) == 0.0)
                                    value_29 = v_cmpeqss((Vec128)0LL, (Vec128)AT(uint32, entity_extension_2, 728)).m128_u8[0] & 1;
                                HIGH32(scaled_suspension_owner) = value_29;
                                if (value_30 > 4) {
                                    LOW32(scaled_suspension_owner) = 0;
                                LABEL_90:
                                    *(uint64 *)value_40 = 0;
                                    return 0;
                                }
                            } else {
                                scaled_suspension_owner = 0;
                                value_30 = 0;
                            }
                            value_31 = value_30;
                            pointer_2 = &vehicles_data_2d97c0;
                            for (n = 0; value_31 != n; ++n) {
                                vehicle_suspension_entry = get_vehicle_suspension_entry((uint64 *)scale_record, n);
                                if (vehicle_suspension_entry) {
                                    pointer_2[2] = AT(uint32, vehicle_suspension_entry, 8);
                                    *(uint64 *)pointer_2 = *(uint64 *)vehicle_suspension_entry;
                                    *((uint64 *)pointer_2 + 6) = *(uint64 *)vehicle_suspension_entry;
                                    pointer_2[14] = AT(uint32, vehicle_suspension_entry, 8);
                                }
                                pointer_2 += 3;
                            }
                            value_32 = 0;
                            *(uint128 *)ymmword_2D9938.m256_f32 = 0u;
                            *(uint128 *)&ymmword_2D9938.m256_f32[4] = 0u;
                            *(uint128 *)ymmword_2D9918.m256_f32 = 0u;
                            *(uint128 *)&ymmword_2D9918.m256_f32[4] = 0u;
                            *(uint128 *)ymmword_2D98F8.m256_f32 = 0u;
                            *(uint128 *)&ymmword_2D98F8.m256_f32[4] = 0u;
                            *(uint128 *)ymmword_2D98D8.m256_f32 = 0u;
                            *(uint128 *)&ymmword_2D98D8.m256_f32[4] = 0u;
                            value_33 = AT(uint64, value_39, 408);
                            while (value_32 != 4) {
                                vehicle_wheel_entry = get_vehicle_wheel_entry((uint64 *)scale_record, value_32);
                                if (vehicle_wheel_entry &&
                                    (value_34 = AT(uint16, vehicle_wheel_entry, 180), (uint16)value_34 < AT(uint16, value_33, 54)) &&
                                    (value_35 = *(uint64 *)(AT(uint64, value_33, 40) + 80 * value_34 + 48)) != 0 &&
                                    AT(uint8, value_35, 16) == 8) {
                                    ((int64 *)&scaled_suspension_data)[value_32 + 15] = value_35;
                                    value_36 = AT(uint32, vehicle_wheel_entry, 1164);
                                } else {
                                    ((int64 *)&scaled_suspension_data)[value_32 + 15] = 0;
                                    value_36 = 0;
                                }
                                *((uint32 *)&((int64 *)&scaled_suspension_data)[19] + value_32++) = value_36;
                            }
                        }
                        value_2 = 1;
                        if ((uint32)hook_scaled_vehicle_vtables((int64 *)scale_record, 1))
                            return value_2;
                        goto LABEL_90;
                    }
                    return 0;
                }
            }
        }
    }
    return value_2;
}

// Returns the message that trains cannot be resized.
int64 get_resize_refusal_text(int64 entity) {
    if ((uint32)get_vehicle_kind(entity))
        return 0;
    else
        return (int64)translate_text("Trains cannot be resized");
}

// Moves a vehicle's size a step toward the chosen value.
int64 step_vehicle_size_toward_target(uint32 *scale_record, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_3, value_4, value_5, value_6, value_7;
    bool value_2;

    value_1 = scale_record[18];
    value_2 = scale_record[14614] == 0;
    value_3 = scale_record[14605];
    value_4 = value_1;
    if (value_2) {
        scale_record[14614] = 1;
        scale_record[14615] = is_vehicle_parked_on_wheels(scale_record, arg_1, arg_2);
        reapply_trailer_after_resize(scale_record);
        value_4 = scale_record[18];
    }
    value_5 = value_3 - value_1;
    value_6 = 1;
    if ((uint32)(12 * value_1 + 99) >= 0xC7)
        value_6 = 12 * value_1 / 100;
    value_7 = -value_6;
    if (value_5 > -value_6)
        value_7 = value_5;
    if (value_5 > value_6)
        value_7 = value_6;
    return set_vehicle_size(scale_record, value_4 + value_7);
}

// Writes the chosen size to every part of a resized vehicle each frame.
uint64 apply_vehicle_scale_each_frame(int64 scale_record, double amount_1) {
    int value_1, value_37;
    int64 value_2, value_3, value_4, i, value_5, value_6, value_7, value_8, value_10, value_11, value_13, value_14, value_15, value_16;
    int64 value_17, value_19, value_20, value_21, value_25, value_26, value_27, j, value_28, value_29, scale_record_2, value_30, value_31,
        value_32;
    int64 value_33, value_34, value_35, value_38, value_39, value_41;
    float amount_2, amount_3, joint_scale_factor, amount_4;
    uint64 value_9, value_12, value_23, value_24, result, value_36;
    bool value_18;
    uint32 value_22, value_40;

    amount_4 = (float)AT(int, scale_record, 72) / 100.0;
    scale_vehicle_fragment_list(scale_record, amount_4, amount_4);
    write_vehicle_scale_fields((int64 *)scale_record, amount_4);
    scale_vehicle_model_parts(scale_record, 1);
    switch_vehicle_extra_effects(scale_record, 0);
    reposition_scaled_vehicle_occupants((uint64 *)scale_record, amount_4);
    if (AT(uint64, scale_record, 32))
        scale_vehicle_collision_shapes(scale_record, amount_4, amount_4);
    if (*(float *)(AT(uint64, scale_record, 16) + 76LL) != AT(float, scale_record, 55376))
        refresh_vehicle_physics(scale_record);
    value_1 = 0;
    set_scaled_part_flags(scale_record, 0);
    value_2 = AT(uint32, scale_record, 48);
    value_3 = scale_record + 47696;
    value_4 = scale_record + 47704;
    for (i = 0; i != value_2; ++i) {
        value_5 = 0;
        value_6 = *(uint64 *)(value_3 + 48 * i);
        while (value_5 != 18) {
            value_7 = *(uint16 *)((char *)&vehicles_data_266810 + value_5);
            amount_2 = *(float *)(value_4 + 2 * value_5);
            amount_3 = AT(float, value_6, value_7);
            if (amount_3 != (float)(amount_4 * amount_2)) {
                if (fabs(amount_3 - (float)(amount_4 * amount_2)) <= fabs(amount_3 - amount_2)) {
                    *(float *)(value_4 + 2 * value_5) = amount_3 / amount_4;
                } else {
                    *(float *)(value_4 + 2 * value_5) = amount_3;
                    value_1 = 1;
                    AT(float, value_6, value_7) = amount_4 * AT(float, value_6, value_7);
                }
            }
            value_5 += 2;
        }
        value_4 += 48;
    }
    if (value_1) {
        mark_vehicle_parts_dirty(AT(uint64, scale_record, 32));
        scale_wheel_positions(scale_record);
    }
    value_8 = AT(uint64, scale_record, 16);
    value_9 = AT(uint32, scale_record, 44);
    scale_record_2 = scale_record;
    value_10 = AT(uint64, scale_record, 24);
    value_11 = scale_record + 80;
    value_12 = 0;
    value_30 = value_8;
    value_34 = AT(uint64, value_8, 360);
    value_13 = 248 * value_9 + 248;
    value_33 = *(uint64 *)(AT(uint64, value_8, 256) + 408LL);
    value_35 = value_10;
    value_32 = AT(uint16, value_10, 154);
    value_36 = value_9;
    value_14 = 48;
    value_37 = 0;
    value_40 = 0;
    value_38 = value_11;
    while (value_12 != value_32 && (uint32)is_valid_pointer(value_33) && (uint32)is_valid_pointer(value_34)) {
        value_41 = value_14;
        value_15 = AT(uint64, value_35, 112);
        value_16 = *(uint64 *)(value_15 + 8 * value_12);
        if (!(uint32)is_valid_pointer(value_16) || value_12 < value_36 && *(uint64 *)(value_11 + 248 * value_12) == value_16)
            goto LABEL_27;
        value_17 = 0;
        while (value_13 != value_17 + 248) {
            value_18 = AT(uint64, value_11, value_17) == value_16;
            value_17 += 248;
            if (value_18)
                goto LABEL_27;
        }
        value_20 = *(uint16 *)(value_34 + 6 * value_12);
        if ((uint16)value_20 >= AT(uint16, value_33, 54))
            value_21 = 0;
        else
            value_21 = *(uint64 *)(AT(uint64, value_33, 40) + 80 * value_20 + 48);
        if ((uint32)is_valid_pointer(value_21) && AT(uint8, value_21, 16) == AT(uint8, value_16, 16) &&
            (value_39 = value_21, (uint32)get_joint_scalable_value_count(value_16))) {
            value_11 = value_38;
            if (value_16 == value_39) {
                game_2DD5710(value_30, value_12);
                value_15 = AT(uint64, value_35, 112);
                value_16 = *(uint64 *)(value_15 + 8 * value_12);
            }
            value_22 = value_40;
            value_23 = value_36;
            value_24 = value_40;
            if (value_40 <= (uint32)value_36)
                value_22 = value_36;
            value_40 = value_22;
        LABEL_39:
            if (value_24 < value_23) {
                value_25 = 0;
                while (value_32 != value_25) {
                    value_26 = *(uint64 *)(value_15 + 8 * value_25++);
                    if (value_26 == *(uint64 *)(value_38 + 248 * value_24)) {
                        value_23 = value_36;
                        ++value_24;
                        goto LABEL_39;
                    }
                }
                value_40 = value_24;
            }
            if (!(uint32)is_valid_pointer(value_16) || value_16 == value_39 || value_40 == (uint32)value_36 ||
                AT(uint32, value_16, 60) != 1) {
            LABEL_27:
                value_19 = value_41;
                goto LABEL_46;
            }
            value_31 = value_38 + 248LL * value_40;
            joint_scale_factor = AS(float, ((Vec128 (*)())choose_joint_scale_factor)(value_16, amount_4));
            value_27 = value_31 + 212;
            AT(uint64, value_31, 8) = value_39;
            save_joint_base_values(value_31, value_16, joint_scale_factor);
            value_19 = value_41;
            for (j = 0; j != 2; ++j) {
                value_28 = 0;
                value_29 = value_41 + *(uint64 *)(value_35 + 8 * j + 120);
                while (value_28 != 3) {
                    *(float *)(value_27 + 4 * value_28) = *(float *)(value_29 + 4 * value_28) / amount_4;
                    ++value_28;
                }
                value_27 += 12;
            }
            value_37 |= apply_scale_to_joint((int64 *)(value_38 + 248LL * value_40),
                                             v_cmpneqss((Vec128)LOW32(joint_scale_factor), (Vec128)LOW32(amount_4)).m128_u8[0] & 1,
                                             joint_scale_factor, amount_4);
        } else {
            value_19 = value_41;
        }
        value_11 = value_38;
    LABEL_46:
        ++value_12;
        value_14 = value_19 + 64;
    }
    if (value_37)
        refresh_fragment_group(AT(uint64, scale_record_2, 24));
    result = apply_scale_to_all_joints(scale_record_2);
    if (AT(uint32, scale_record_2, 58416) == 3)
        result = scale_vehicle_suspension_data((int64 *)scale_record_2, AT(float, scale_record_2, 55372));
    if (scale_record_2 == resized_vehicle) {
        scale_vehicle_attached_systems(scale_record_2, AT(float, scale_record_2, 55372));
        return scale_matching_vehicle_values(scale_record_2, AT(float, scale_record_2, 55372), AT(float, scale_record_2, 55372));
    }
    return result;
}

// Handles the player and other entities around a resized vehicle.
int64 update_scaled_vehicle_riders(float *scale_record) {
    int64 value_1, value_2, value_3, entity, value_6, entity_2, entity_3, value_7, entity_4, i, value_8, value_10, entity_5, value_14;
    int64 result, value_16, value_18, entity_6, value_19;
    int is_valid, value_4, is_valid_2, vehicle_seat_count, vehicle_seat_occupant, value_12, value_15;
    bool value_5, value_11;
    uint32 value_9, value_17;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int64 value_13;
    int128 wide_1;
    int64 *scale_record_2;
    float *scale_record_3;
    float *bone_world_position;
    float *pointer_1;
    float *pointer_2;
    float *scale_record_4;
    float *scale_record_5;
    uint64 job_entity[3];
    float buffer_1[3];
    float *pointer_3;
    float *scale_record_6;

    if (get_player_ped(job_entity))
        entity_6 = get_entity_from_handle(job_entity);
    else
        entity_6 = 0;
    value_1 = *(uint64 *)scale_record;
    scale_record_6 = scale_record;
    value_2 = game_417710(AT(uint32, value_1, 156));
    is_valid = is_valid_pointer(value_2);
    value_18 = 0;
    if (is_valid)
        value_3 = AT(uint64, value_2, 24);
    else
        value_3 = 0;
    scale_record_2 = (int64 *)scale_record_6;
    value_17 = 0;
    value_16 = 0;
    pointer_3 = scale_record_6 + 14264;
    value_4 = 64;
    while (1) {
        entity = value_3;
        is_valid_2 = is_valid_pointer(value_3);
        value_5 = value_4-- != 0;
        if (!is_valid_2)
            break;
        if (!value_5)
            break;
        value_6 = game_417710(AT(uint32, entity, 156));
        if (!(uint32)is_valid_pointer(value_6))
            break;
        entity_2 = *scale_record_2;
        if (AT(uint64, value_6, 16) != *scale_record_2)
            break;
        value_3 = AT(uint64, value_6, 32);
        if (AT(uint8, entity, 48) == 3 && AT(uint8, value_6, 332) == 2) {
            entity_3 = *scale_record_2;
            value_19 = AT(uint64, value_6, 32);
            vehicle_seat_count = get_vehicle_seat_count(entity_3);
            do {
                if (vehicle_seat_count <= 0)
                    goto LABEL_46;
                vehicle_seat_occupant = get_vehicle_seat_occupant(entity_2, (uint32)--vehicle_seat_count, value_7);
                value_7 = 0x1FFFF;
            } while (vehicle_seat_occupant != (AT(uint32, entity, 156) & 0x1FFFF));
            scale_record_3 = scale_record_6;
            bone_world_position = get_bone_world_position(scale_record_6, AT(int16, value_6, 328), buffer_1);
            entity_4 = entity_6;
            if (bone_world_position) {
                for (i = 0; i != 3; ++i) {
                    *(float *)(value_6 + 4 * i + 80) = (float)((float)(1.0 / scale_record_3[13843]) + -1.0) * buffer_1[i];
                    if (entity == entity_4)
                        *((float *)&value_16 + i) = (float)((float)(1.0 / scale_record_3[13843]) + -1.0) * bone_world_position[i];
                }
            }
            pointer_1 = pointer_3;
            value_8 = 0;
            value_9 = 17;
            while (value_8 != 17) {
                if (*(uint64 *)pointer_1 == entity) {
                    value_9 = value_8;
                    break;
                }
                if (!*(uint64 *)pointer_1)
                    value_9 = value_8;
                ++value_8;
                pointer_1 += 20;
            }
            value_3 = value_19;
            amount_1 = scale_record_6[13843];
            if (amount_1 == 1.0 || value_9 == 17) {
                scale_record_2 = (int64 *)scale_record_6;
                continue;
            }
            pointer_2 = &pointer_3[20 * value_9];
            if (!*(uint64 *)pointer_2) {
                *(uint64 *)pointer_2 = entity;
                get_entity_script_handle(entity, (int64)(pointer_2 + 2));
                scale_record_4 = scale_record_6;
                pointer_2[10] = 0.0;
                amount_1 = scale_record_4[13843];
            }
            value_10 = *(uint64 *)scale_record_6;
            amount_2 = *(float *)(*(uint64 *)scale_record_6 + 68LL);
            amount_5 = amount_1 * *(float *)(*(uint64 *)(*(uint64 *)scale_record_6 + 32LL) + 64LL);
            amount_6 = sqrtf((float)(AT(float, value_10, 64) * AT(float, value_10, 64)) + (float)(amount_2 * amount_2));
            get_entity_coords_2d(value_10, pointer_2 + 12);
            amount_3 = amount_6;
            value_11 = amount_6 <= 0.1;
            pointer_2[14] = *(float *)(*(uint64 *)scale_record_6 + 120LL) + 1.0;
            if (value_11) {
                amount_4 = 0.0;
                pointer_2[15] = 1.0;
            } else {
                pointer_2[15] = AT(float, value_10, 64) / amount_3;
                amount_4 = AT(float, value_10, 68) / amount_3;
            }
            vector_1 = (Vec128)LOW32(amount_5);
            pointer_2[16] = amount_4;
            entity_5 = entity_6;
            vector_2 = vector_1;
            vector_2.m128_f32[0] = vector_1.m128_f32[0] + 0.34999999;
            vector_3 = v_cmpltss(vector_1, (Vec128)0x3F4CCCCDu);
            value_12 = *((uint32 *)scale_record_6 + 14604);
            if (value_12 == 3) {
                vector_4.m128_i32[0] = 1066611507;
                vector_4.m128_i32[1] = 1066611507;
                vector_4.m128_i32[2] = 1066611507;
                vector_4.m128_i32[3] = 1066611507;
                vector_2.m128_i32[0] = v_blendvps(vector_4, vector_2, vector_3).m128_u32[0];
            }
            LOW32(value_13) = 0;
            pointer_2[17] = vector_2.m128_f32[0];
            if (value_12 <= 2)
                value_13 = scale_record_6[13843] > 1.2;
            scale_record_5 = scale_record_6;
            *((uint32 *)pointer_2 + 18) = value_13;
            wide_1 = AT(uint128, scale_record_5, 14);
            value_14 = value_18;
            pointer_2[19] = 0.0;
            LOW32(value_14) = value_14 | (1 << value_9);
            value_18 = value_14;
            AT(uint128, pointer_2, 6) = wide_1;
            if (entity == entity_5 || (LOW8(value_15) = is_game_flag_set(), value_15)) {
                if (pointer_2[10] != 0.0)
                    set_entity_physics_scale(entity, pointer_2 + 10, AS(vec_f4, (Vec128)0x3F800000u));
            LABEL_46:
                scale_record_2 = (int64 *)scale_record_6;
                goto LABEL_47;
            }
            scale_record_2 = (int64 *)scale_record_6;
            set_entity_physics_scale(entity, pointer_2 + 10, AS(vec_f4, (Vec128) * ((uint32 *)scale_record_6 + 13843)));
        LABEL_47:
            value_3 = value_19;
        }
    }
    update_scaled_vehicle_attachments(scale_record_2, value_18);
    if (scale_record_2 == (int64 *)resized_vehicle) {
        result = value_17;
        int_2de7f8 = value_17;
        long_2de7f0 = value_16;
    }
    return result;
}

// Gets the trailer hitched to a vehicle.
int64 get_vehicle_trailer(uint128 *tracked_entity_slot, uint128 *model_hash) {
    int64 entity, entity_2;
    uint32 value_1;
    uint128 buffer_1[3];

    buffer_1[0] = 0u;
    entity = get_entity_from_handle(tracked_entity_slot);
    value_1 = 0;
    if ((uint32)is_entity_vehicle(entity)) {
        if ((call_native_int(NATIVE_GET_VEHICLE_TRAILER_VEHICLE, tracked_entity_slot, 3, buffer_1, 0, 0) & 1) != 0 &&
            *tracked_entity_slot != buffer_1[0]) {
            entity_2 = get_entity_from_handle(buffer_1);
            if ((uint32)is_entity_vehicle(entity_2)) {
                *model_hash = buffer_1[0];
                return 1;
            }
        }
    }
    return value_1;
}

// Applies a size factor to an entity's physics record and drawing.
int64 set_entity_physics_scale(int64 entity, float *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1;
    int64 entity_physics_record, entity_physics_record_2, value_4;
    float amount_1, amount_2, amount_3, amount_4;
    char value_2;
    uint32 value_3;
    uint32 value_5;

    value_1 = AT(uint32, entity, 156);
    value_5 = vector_1.m128_i32[0];
    entity_physics_record = find_entity_physics_record(entity, value_1);
    if (entity_physics_record) {
        amount_1 = AT(float, entity_physics_record, 48);
        value_2 = AT(uint8, entity_physics_record, 16);
        entity_physics_record_2 = entity_physics_record;
        vector_1 = (Vec128)vector_1.m128_u32[0];
        vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_1;
        vector_1.m128_i32[0] = v_andnps(v_cmpeqss((Vec128)value_5, (Vec128)0x3F800000u), vector_1).m128_u32[0];
        amount_2 = vector_1.m128_f32[0];
        if ((value_2 & 1) == 0 || (amount_3 = *pointer_1, AT(float, entity_physics_record, 52) != *pointer_1)) {
            *pointer_1 = 0.0;
            amount_3 = 0.0;
        }
        if (vector_1.m128_f32[0] != 0.0) {
            amount_4 = amount_1;
            remember_scaled_entity(entity, value_1, vector_1.m128_f32[0]);
            amount_1 = amount_4;
            amount_2 = vector_1.m128_f32[0];
            amount_3 = *pointer_1;
        }
        value_3 = 1;
        if (amount_2 != amount_3 && ((value_2 & 1) == 0 || amount_3 != 0.0) && amount_1 >= 0.5 && amount_1 <= 1.5) {
            if (amount_3 == 0.0)
                pointer_1[1] = AT(float, entity_physics_record_2, 52);
            *pointer_1 = vector_1.m128_f32[0];
            if (amount_2 == 0.0)
                vector_1.m128_f32[0] = pointer_1[1];
            AT(uint32, entity_physics_record_2, 52) = vector_1.m128_i32[0];
            AT(uint8, entity_physics_record_2, 16) = (amount_2 != 0.0) | AT(uint8, entity_physics_record_2, 16) & 0xFE;
            game_5E8E190(entity_physics_record_2);
            value_4 = game_4113B0(value_1);
            AT(uint8, value_4, 556) |= 0x20u;
        }
    } else {
        return 0;
    }
    return value_3;
}

// Keeps an entity and its factor in a 48-entry cache for 300 frames.
void *remember_scaled_entity(int64 entity, int arg_1, float amount_1) {
    int64 value_1;
    uint32 value_2;
    int64 *current_scaled_entity_list;
    int64 *current_scaled_entity_list_2;
    void *result;

    value_1 = 0;
    current_scaled_entity_list = (int64 *)&scaled_entity_list;
    while (value_1 != 1920) {
        value_2 = *(uint32 *)((char *)&scaled_entity_list + value_1 + 28);
        current_scaled_entity_list_2 = (int64 *)((char *)&scaled_entity_list + value_1);
        if (value_2 && *current_scaled_entity_list_2 == entity && *(uint32 *)((char *)&scaled_entity_list + value_1 + 24) == arg_1 &&
            *(float *)((char *)&scaled_entity_list + value_1 + 32) == amount_1) {
            result = &scaled_entity_list;
            *(uint32 *)((char *)&scaled_entity_list + value_1 + 28) = 300;
            return result;
        }
        if (value_2 >= *((uint32 *)current_scaled_entity_list + 7))
            current_scaled_entity_list_2 = current_scaled_entity_list;
        value_1 += 40;
        current_scaled_entity_list = current_scaled_entity_list_2;
    }
    *current_scaled_entity_list = entity;
    *((uint32 *)current_scaled_entity_list + 6) = arg_1;
    *((float *)current_scaled_entity_list + 8) = amount_1;
    *((uint32 *)current_scaled_entity_list + 7) = 300;
    return (void *)get_entity_script_handle(entity, (int64)(current_scaled_entity_list + 1));
}

// Refreshes the trailer link when the size of the towing vehicle changes.
void reapply_trailer_after_resize(int64 arg_1) {
    int128 model_hash;

    if (arg_1 == resized_vehicle && AT(uint32, arg_1, 72) != AT(uint32, arg_1, 58420)) {
        if ((uint32)get_vehicle_trailer((uint128 *)(arg_1 + 56), &model_hash)) {
            AT(uint128, arg_1, 58440) = model_hash;
            call_native_with_arguments(NATIVE_DETACH_VEHICLE_FROM_TRAILER, 2u, AT(uint64, arg_1, 56), AT(uint64, arg_1, 64), 0, 0);
        }
    }
}

// Changes a vehicle's size and lifts it so it does not sink into the ground.
int64 set_vehicle_size(uint64 *scale_record, int arg_1) {
    bool value_1;
    float amount_1, amount_2, lowest_wheel_offset, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12;
    int64 value_2, value_3, value_4, value_5, value_6, entity, entity_extension, result, value_7, entity_extension_2, i, value_9,
        entity_extension_3, value_10;
    int64 value_11, j, value_12, text;
    int is_vehicle_physics_intact_2, value_8;
    Vec128 vector_1;
    uint64 *pointer_1;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[3];

    value_1 = *((uint32 *)scale_record + 14604) == 3;
    amount_1 = (float)arg_1 / 100.0;
    amount_2 = (float)*((int *)scale_record + 18);
    amount_12 = amount_1;
    amount_11 = amount_2 / 100.0;
    if (value_1) {
        value_2 = *scale_record;
        buffer_3[0] = *(float *)(*scale_record + 120LL);
        get_entity_coords_2d(value_2, buffer_1);
        get_entity_coords_2d(value_2, buffer_2);
        buffer_1[2] = buffer_3[0] + 1.0;
        amount_10 = 0.0;
        buffer_2[2] = (float)((float)((float)(amount_11 * *(float *)&vehicles_int_2d9820) * -1.5) + buffer_3[0]) + -0.1;
        if (AT(float, value_2, 104) <= 0.69999999 ||
            !(uint32)cast_ray((int)buffer_1, (int)buffer_2, 19, (int)scale_record + 56, (int)&text, 0)) {
            amount_1 = amount_12;
            goto LABEL_12;
        }
        amount_1 = amount_12;
        if (buffer_3[0] <= amount_9)
            goto LABEL_12;
        lowest_wheel_offset = buffer_3[0] - amount_9;
        amount_3 = (float)(amount_12 / amount_11) + -1.0;
    } else {
        if (!*((uint32 *)scale_record + 14615)) {
            amount_4 = 0.0;
            goto LABEL_11;
        }
        lowest_wheel_offset = get_lowest_wheel_offset(scale_record);
        amount_1 = amount_12;
        amount_3 = amount_12 - amount_11;
    }
    amount_4 = amount_3 * lowest_wheel_offset;
LABEL_11:
    amount_10 = amount_4;
LABEL_12:
    if (scale_record == (uint64 *)resized_vehicle) {
        value_3 = *scale_record;
        vehicle_size_scale = LOW32(amount_1);
        scaled_camera_vehicle = value_3;
    }
    is_vehicle_physics_intact_2 = is_vehicle_physics_intact(scale_record);
    amount_5 = amount_12;
    *((float *)scale_record + 13843) = amount_12;
    if (is_vehicle_physics_intact_2) {
        scale_vehicle_fragment_list(scale_record, amount_11, amount_5);
        write_vehicle_scale_fields(scale_record, amount_12);
        scale_fragment_joints(scale_record + 10, *((uint32 *)scale_record + 11), scale_record[3], amount_11, amount_12);
        value_4 = scale_record[1];
        value_5 = AT(uint64, value_4, 48);
        value_6 = AT(uint64, value_4, 32);
        if ((uint32)is_valid_pointer(value_5)) {
            if (AT(uint32, value_5, 20)) {
                if (AT(uint32, value_4, 16)) {
                    game_926C70(value_4, 0, 0);
                    if ((uint32)is_valid_pointer(value_6)) {
                        if ((AT(uint8, value_6, 622) & 2) != 0)
                            game_4DC2A0(scale_record[1], 0, 0);
                    }
                }
            }
        }
        refresh_vehicle_physics(scale_record);
        set_scaled_part_flags(scale_record, v_cmpeqss((Vec128)LOW32(amount_12), (Vec128)0x3F800000u).m128_u8[0] & 1);
        vector_1 = (Vec128)LOW32(amount_12);
        *(float *)(scale_record[1] + 172LL) = amount_12 * *((float *)scale_record + 13840);
    } else {
        write_vehicle_scale_fields(scale_record, amount_5);
        vector_1 = (Vec128)LOW32(amount_12);
    }
    scale_vehicle_model_parts(scale_record, v_cmpneqss(vector_1, (Vec128)0x3F800000u).m128_u8[0] & 1);
    switch_vehicle_extra_effects(scale_record, v_cmpeqss((Vec128)0x3F800000u, (Vec128)LOW32(amount_12)).m128_u8[0] & 1);
    reposition_scaled_vehicle_occupants(scale_record, amount_12);
    entity = *scale_record;
    entity_extension = get_entity_extension(*scale_record, 0x32u);
    if (entity_extension == scale_record[4]) {
        entity_extension_2 = entity_extension;
        if ((uint32)are_vehicle_wheels_consistent(entity_extension, entity)) {
            scale_vehicle_collision_shapes(scale_record, amount_11, amount_12);
            amount_6 = amount_11;
            amount_7 = amount_12;
            value_8 = 0;
            *(uint64 *)buffer_3 = AT(uint32, entity_extension_2, 148);
            for (i = 0; i != *(uint64 *)buffer_3; ++i) {
                value_9 = *((uint32 *)scale_record + 12);
                entity_extension_3 = entity_extension_2;
                pointer_1 = scale_record + 5963;
                value_10 = 0;
                value_11 = *(uint64 *)(AT(uint64, entity_extension_2, 152) + 8 * i);
                while (value_10 != value_9) {
                    if (value_11 == scale_record[6 * value_10 + 5962]) {
                        for (j = 0; j != 18; j += 2) {
                            value_12 = *(uint16 *)((char *)&vehicles_data_266810 + j);
                            if (arg_1 == 100) {
                                amount_8 = *(float *)((char *)pointer_1 + 2 * j);
                                if (AT(float, value_11, value_12) != (float)(amount_6 * amount_8))
                                    continue;
                            } else {
                                amount_8 = *(float *)((char *)pointer_1 + 2 * j);
                            }
                            value_8 = 1;
                            AT(float, value_11, value_12) = amount_7 * amount_8;
                        }
                    }
                    ++value_10;
                    pointer_1 += 6;
                }
                entity_extension_2 = entity_extension_3;
            }
            if (value_8 && (uint32)is_entity_vehicle(*scale_record)) {
                mark_vehicle_parts_dirty(entity_extension_2);
                memset((char *)scale_record + 55380, 0, 0x108u);
                scale_wheel_positions(scale_record);
            }
        }
    }
    if (*((uint32 *)scale_record + 14604) == 3)
        scale_vehicle_suspension_data(scale_record, amount_12);
    if (scale_record == (uint64 *)resized_vehicle) {
        scale_matching_vehicle_values(scale_record, (float)*((int *)scale_record + 18) / 100.0, amount_12);
        scale_vehicle_attached_systems(scale_record, amount_12);
    }
    result = get_entity_from_handle(scale_record + 7);
    if (result == *scale_record) {
        result = is_entity_vehicle(*scale_record);
        if ((uint32)result) {
            if (amount_10 != 0.0) {
                value_7 = *scale_record;
                get_entity_coords_2d(*scale_record, (float *)&text);
                amount_9 = amount_10 + AT(float, value_7, 120);
                call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, (int128 *)(scale_record + 7), 8, &text, 1, 0);
                write_vehicle_scale_fields(scale_record, amount_12);
            }
            result = call_native_int(NATIVE_ACTIVATE_PHYSICS, (int128 *)(scale_record + 7), 2, 0, 0, 0);
        }
    }
    *((uint32 *)scale_record + 18) = arg_1;
    return result;
}

// Walks a vehicle's part groups and applies the size to each.
int64 scale_vehicle_fragment_list(int64 scale_record, float amount_1, float amount_2) {
    int64 scale_record_2, value_1, value_3, value_5, value_6, value_7, i, match_fragment_joints_2, match_fragment_joints_3, value_8,
        value_9, value_12, value_13, value_16;
    int64 value_17, value_18, result, j, value_20, value_21, value_23, value_24, value_25, scale_record_3;
    int value_2, is_valid, value_14, value_19, value_22;
    bool value_4;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint32 value_10, value_11;
    Vec128 vector_1;
    uint64 value_15;
    int64 *pointer_1;
    uint32 *pointer_2;
    uint64 *pointer_3;

    amount_9 = amount_2;
    pointer_1 = (int64 *)(AT(uint64, scale_record, 16) + 1160LL);
    scale_record_2 = scale_record;
    value_1 = scale_record + 80;
    amount_7 = amount_1;
    value_25 = 0;
    value_21 = scale_record + 48752;
    value_20 = scale_record + 48780;
    amount_8 = amount_2 + -1.0;
    value_2 = 64;
    scale_record_3 = scale_record;
    while (1) {
        value_3 = *pointer_1;
        is_valid = is_valid_pointer(value_3);
        value_4 = value_2-- != 0;
        if (!is_valid || !value_4)
            break;
        value_5 = AT(uint32, scale_record_2, 49712);
        value_6 = AT(uint64, value_3, 256);
        pointer_2 = (uint32 *)value_20;
        value_7 = value_1;
        for (i = 0; value_5 != i; ++i) {
            if (*(uint64 *)(pointer_2 - 5) == value_3) {
                if (*(uint64 *)(pointer_2 - 7) == value_6 && *(uint64 *)(pointer_2 - 3) == AT(uint64, value_3, 264)) {
                    value_17 = AT(uint64, value_3, 256);
                    value_24 = *(uint64 *)(pointer_2 - 3);
                    value_23 = value_6;
                    if ((uint32)is_valid_pointer(value_17)) {
                        value_18 = value_23;
                        if (AT(uint64, value_23, 72) == *(uint64 *)scale_record_3) {
                            value_25 |= (uint32)(1 << i);
                            if (amount_7 != amount_9) {
                                amount_5 = amount_7;
                                amount_6 = amount_8;
                                value_1 = value_7;
                                AT(float, value_23, 124) = amount_8;
                                AT(float, value_18, 108) = amount_6;
                                scale_fragment_joints((uint64 *)(value_7 + 248LL * *(pointer_2 - 1)), *pointer_2, value_24, amount_5,
                                                      amount_9);
                                scale_record_2 = scale_record_3;
                                goto LABEL_15;
                            }
                        }
                    }
                }
            LABEL_14:
                scale_record_2 = scale_record_3;
                value_1 = value_7;
                goto LABEL_15;
            }
            pointer_2 += 10;
        }
        if (amount_9 == 1.0 || (uint32)value_5 >= 0x18)
            goto LABEL_14;
        scale_record_2 = scale_record_3;
        value_1 = value_7;
        value_23 = AT(uint64, value_3, 256);
        match_fragment_joints_2 = match_fragment_joints(*(uint64 *)scale_record_3, value_6, value_3,
                                                        (uint64 *)(value_7 + 248LL * AT(uint32, scale_record_3, 49716)),
                                                        192 - AT(uint32, scale_record_3, 49716), &value_22);
        if (match_fragment_joints_2) {
            match_fragment_joints_3 = match_fragment_joints_2;
            value_8 = AT(uint32, scale_record_2, 49716);
            LOW32(value_24) = value_22;
            if ((uint32)refresh_joint_base_values(value_3, match_fragment_joints_3, value_1 + 248 * value_8, value_22, amount_9)) {
                amount_3 = amount_8;
                value_9 = value_23;
                amount_4 = amount_9;
                value_10 = value_24;
                AT(float, value_23, 124) = amount_8;
                AT(float, value_9, 108) = amount_3;
                scale_fragment_joints((uint64 *)(value_1 + 248LL * AT(uint32, scale_record_2, 49716)), value_10, match_fragment_joints_3,
                                      1.0, amount_4);
                value_11 = AT(uint32, scale_record_2, 49716);
                value_12 = AT(uint32, scale_record_2, 49712);
                vector_1 = (Vec128)value_11;
                value_13 = 40 * value_12;
                value_14 = value_24 + value_11;
                value_15 = v_punpckldq(vector_1, (Vec128)(uint32)value_24).m128i_u64[0];
                AT(uint64, value_21, value_13) = value_23;
                *(uint64 *)(value_21 + value_13 + 8) = value_3;
                *(uint64 *)(value_21 + value_13 + 16) = match_fragment_joints_3;
                *(uint128 *)(value_21 + value_13 + 24) = value_15;
                value_16 = value_25 | (uint32)(1 << value_12);
                AT(uint32, scale_record_2, 49712) = value_12 + 1;
                AT(uint32, scale_record_2, 49716) = value_14;
                value_25 = value_16;
            }
        }
    LABEL_15:
        pointer_1 = (int64 *)(value_3 + 1144);
    }
    result = AT(uint32, scale_record_2, 49712);
    value_19 = value_25;
    pointer_3 = (uint64 *)(scale_record_2 + 48760);
    for (j = 0; result != j; ++j) {
        if (!_bittest(&value_19, j))
            *pointer_3 = 0;
        pointer_3 += 5;
    }
    return result;
}

// Writes the size factor into the vehicle's and its parts' scale fields.
int64 write_vehicle_scale_fields(int64 *scale_record, float amount_1) {
    float amount_2;
    int64 value_1, value_2, result, value_4;
    uint64 value_3;

    amount_2 = amount_1 + -1.0;
    value_1 = *scale_record;
    AT(float, value_1, 108) = amount_2;
    AT(float, value_1, 92) = amount_2;
    value_2 = scale_record[1];
    if (JOIN128(AT(uint64, value_1, 56), AT(uint64, value_2, 72)) == JOIN128(value_2, value_1)) {
        AT(float, value_2, 124) = amount_2;
        AT(float, value_2, 108) = amount_2;
    }
    value_3 = 0;
    result = 40LL * *((uint32 *)scale_record + 12428);
    while (result != value_3) {
        if (scale_record[value_3 / 8 + 6095]) {
            value_4 = scale_record[value_3 / 8 + 6094];
            AT(float, value_4, 124) = amount_2;
            AT(float, value_4, 108) = amount_2;
        }
        value_3 += 40LL;
    }
    return result;
}

// Applies the size to each joint of a part group.
int64 scale_fragment_joints(uint64 *pointer_1, uint32 arg_1, int64 arg_2, float amount_1, float amount_2) {
    uint64 i;
    int64 value_1, j, value_3;
    char value_2;
    uint64 *pointer_2;
    int64 *pointer_3;

    for (i = 0; i < AT(uint16, arg_2, 154); ++i) {
        value_1 = *(uint64 *)(AT(uint64, arg_2, 112) + 8 * i);
        if ((uint32)is_valid_pointer(value_1) && AT(uint32, value_1, 60) == 1) {
            if (i < arg_1 && (LOW32(j) = i, pointer_1[31 * i] == value_1)) {
            LABEL_12:
                value_2 = AT(uint8, value_1, 16);
                value_3 = 31LL * (uint32)j;
                if (value_2 == LOW8(pointer_1[value_3 + 2])) {
                    pointer_3 = &pointer_1[value_3];
                    apply_scale_to_joint(pointer_3, 1, amount_1, amount_2);
                    detect_game_joint_changes(pointer_3, arg_2, i, amount_1, amount_2);
                }
            } else {
                pointer_2 = pointer_1;
                for (j = 0; arg_1 != j; ++j) {
                    if (*pointer_2 == value_1) {
                        if (arg_1 == (uint32)j)
                            break;
                        goto LABEL_12;
                    }
                    pointer_2 += 31;
                }
            }
        }
    }
    return refresh_fragment_group(arg_2);
}

// Sets or clears a flag on the scaled parts and refreshes the vehicle.
int64 set_scaled_part_flags(int64 scale_record, int arg_1) {
    int64 value_1, value_4, value_6, value_7, value_9, value_10, result, value_11, value_12;
    uint64 value_2, value_5, value_8;
    uint32 value_3, value_13;
    uint32 *pointer_1;
    uint32 *pointer_2;

    pointer_1 = (uint32 *)(scale_record + 48784);
    value_1 = *(uint64 *)(AT(uint64, scale_record, 8) + 32LL);
    value_2 = 0;
    value_3 = 0;
    value_11 = AT(uint64, scale_record, 8);
    while (1) {
        if (!arg_1) {
            value_4 = 0;
            goto LABEL_10;
        }
        if (value_2 >= AT(uint32, scale_record, 49712))
            break;
        if (*((uint64 *)pointer_1 - 3)) {
            if (*pointer_1) {
                *(uint32 *)(*((uint64 *)pointer_1 - 4) + 424LL) &= ~0x80000000;
                *pointer_1 = 0;
                value_3 = 1;
            }
        }
        ++value_2;
        pointer_1 += 10;
    }
    value_4 = value_3;
LABEL_10:
    value_5 = 0;
    value_12 = value_4;
    value_13 = value_4;
    while (!arg_1) {
        if (!(uint32)is_valid_pointer(value_1) || (AT(uint8, value_1, 622) & 2) == 0 || value_5 >= AT(uint8, value_1, 1044) ||
            value_5 >= 0x1F) {
            result = value_13;
            goto LABEL_31;
        }
        value_6 = *(uint64 *)(value_1 + 8 * value_5 + 1048);
        if ((uint32)is_valid_pointer(value_6) && *(uint64 *)value_6 == GAME_A7A0228)
            value_7 = *(uint64 *)(value_1 + 8LL * AT(uint8, value_6, 909) + 784);
        else
            value_7 = 0;
        if ((uint32)is_valid_pointer(value_7)) {
            value_8 = 0;
            value_9 = *(uint64 *)(AT(uint64, value_1, 1320) +
                                  32 * (uint32) * (uint16 *)(AT(uint64, value_1, 1336) + (AT(uint16, value_7, 474) << 6) + 44LL));
            pointer_2 = (uint32 *)(scale_record + 48784);
            while (value_8 < AT(uint32, scale_record, 49712)) {
                if (*((uint64 *)pointer_2 - 3)) {
                    value_10 = *((uint64 *)pointer_2 - 4);
                    if (value_10 == value_9 && !*pointer_2) {
                        AT(uint8, value_10, 427) |= 0x80u;
                        *pointer_2 = 1;
                        value_13 = 1;
                    }
                }
                ++value_8;
                pointer_2 += 10;
            }
        }
        ++value_5;
    }
    result = value_12;
LABEL_31:
    if ((uint32)result && AT(uint32, value_11, 16))
        return game_4DC2A0(value_11, 0, 0);
    return result;
}

// Scales the drawn model parts and installs the scaled draw function.
int64 scale_vehicle_model_parts(int64 scale_record, int arg_1) {
    int64 value_1, value_3, value_4, value_5, result, i, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_14;
    int64 j, k, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_23, value_24, value_25;
    uint32 value_2;
    uint64 value_13, value_22;
    float amount_1, amount_2;
    int is_valid, is_valid_2;

    value_1 = *(uint64 *)(*(uint64 *)scale_record + 40LL);
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 2120);
    else
        value_3 = 0;
    value_24 = value_3;
    if ((uint32)is_valid_pointer(value_3))
        value_2 = AT(uint32, value_1, 2116);
    if (!AT(uint64, scale_record, 58592)) {
        copy_memory((void *)(scale_record + 58464), (const void *)GAME_A660388, 0x280u);
        AT(uint64, scale_record, 58592) = draw_scaled_vehicle_hook;
    }
    value_4 = GAME_A6603C8;
    value_5 = GAME_A6603C8;
    if (arg_1)
        value_4 = scale_record + 58528;
    else
        value_5 = scale_record + 58528;
    result = value_3;
    value_16 = value_5;
    value_18 = value_4;
    if (value_2 <= 0x100) {
        value_20 = value_2;
        for (i = 0; i != value_20; i = value_19 + 1) {
            value_19 = i;
            value_21 = *(uint64 *)(result + 8 * i);
            if ((uint32)is_valid_pointer(value_21)) {
                value_6 = AT(uint32, value_21, 20);
                if ((uint32)value_6 >= 0x10)
                    value_6 = 16;
                value_7 = 0;
                value_15 = value_6;
                while (value_7 != value_15) {
                    value_8 = *(uint64 *)(value_21 + 8 * value_7 + 24);
                    if ((uint32)is_valid_pointer(value_8)) {
                        if (*(uint64 *)value_8 == value_16) {
                            *(uint64 *)value_8 = value_18;
                        } else if (*(uint64 *)value_8 == GAME_A78AD80 && !AT(uint32, value_8, 368)) {
                            value_9 = AT(uint64, value_8, 416);
                            value_10 = AT(uint64, value_8, 112);
                            value_23 = AT(uint64, value_8, 296);
                            if ((uint32)is_valid_pointer(value_9)) {
                                value_25 = value_10;
                                value_11 = value_10;
                                if ((uint32)is_valid_pointer(value_10)) {
                                    value_12 = value_9 + 48;
                                    value_13 = 0;
                                    value_17 = AT(uint32, value_8, 404);
                                    while (value_13 != value_17 && value_13 < AT(uint32, value_11, 4) && value_13 <= 0x15) {
                                        amount_1 = 1.0;
                                        value_14 = *(uint64 *)(value_11 + 8 * value_13 + 8);
                                        for (j = 0; 48LL * AT(uint32, scale_record, 48) != j; j += 48) {
                                            amount_2 = *(float *)(value_9 + 80 * value_13 + 52);
                                            if (amount_2 <= 0.0)
                                                break;
                                            if (*(uint32 *)(*(uint64 *)(scale_record + j + 47696) + 4516LL) ==
                                                *(uint32 *)(value_9 + 80 * value_13))
                                                amount_1 = *(float *)(scale_record + j + 47716) / amount_2;
                                        }
                                        if (amount_1 <= 0.99000001 || amount_1 >= 1.01) {
                                            value_22 = value_13;
                                            is_valid = is_valid_pointer(*(uint64 *)(value_11 + 8 * value_13 + 8));
                                            value_13 = value_22;
                                            value_11 = value_25;
                                            if (is_valid) {
                                                for (k = 0; k != 4; ++k) {
                                                    *(float *)(value_12 + 4 * k) = amount_1 * *(float *)(value_12 + 4 * k);
                                                    *(float *)(value_14 + 4 * k + 32) = amount_1 * *(float *)(value_14 + 4 * k + 32);
                                                }
                                                is_valid_2 = is_valid_pointer(value_23);
                                                value_13 = value_22;
                                                value_11 = value_25;
                                                if (is_valid_2)
                                                    *(float *)(value_23 + 16 * value_22 + 12) =
                                                        amount_1 * *(float *)(value_23 + 16 * value_22 + 12);
                                            }
                                        }
                                        ++value_13;
                                        value_12 += 80;
                                    }
                                }
                            }
                        }
                    }
                    ++value_7;
                }
            }
            result = value_24;
        }
    }
    return result;
}

// Moves riders and attached entities to fit the new size.
int64 reposition_scaled_vehicle_occupants(uint64 *scale_record, float amount_1) {
    int64 value_1, value_2, entity, result, value_6, value_7, value_9, value_11, value_12, value_13, value_16, i, value_19, k;
    int64 m, value_22, value_23, value_25, value_27;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23;
    int value_3, value_5, memcmp_2, value_14, value_15, j, value_17, value_18, value_20, value_21, value_24, value_26, value_28;
    bool value_4;
    uint64 value_8;
    uint32 value_10;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    uint64 *scale_record_2;
    uint64 *pointer_1;
    uint64 *pointer_2;
    int64 *pointer_3;
    int128 *tracked_entity_slot;
    int64 *pointer_4;
    float *pointer_5;
    int64 *pointer_6;
    int64 *pointer_7;
    int64 *pointer_8;
    int64 *pointer_9;
    int *pointer_10;
    int *pointer_11;
    int128 *pointer_12;
    int *pointer_13;
    uint32 *scale_record_3;
    int64 *pointer_14;

    value_1 = *scale_record;
    scale_record_2 = scale_record;
    amount_23 = amount_1;
    value_2 = game_417710(AT(uint32, value_1, 156));
    if ((uint32)is_valid_pointer(value_2))
        entity = AT(uint64, value_2, 24);
    else
        entity = 0;
    amount_2 = amount_23;
    pointer_1 = scale_record + 6956;
    value_25 = 0;
    pointer_12 = (int128 *)(scale_record + 7);
    amount_18 = amount_2 * amount_2;
    amount_20 = amount_2 * (float)(amount_2 * (float)(amount_2 * amount_2));
    amount_19 = 1.0 / amount_23;
    value_3 = 64;
    scale_record_3 = scale_record;
    while (1) {
        result = is_valid_pointer(entity);
        value_4 = value_3 != 0;
        value_5 = value_3 - 1;
        if (!(uint32)result)
            break;
        if (!value_4)
            break;
        value_6 = game_417710(AT(uint32, entity, 156));
        result = is_valid_pointer(value_6);
        if (!(uint32)result)
            break;
        result = AT(uint64, value_6, 16);
        if (result != *scale_record_2)
            break;
        value_7 = AT(uint64, value_6, 32);
        pointer_2 = pointer_1;
        value_8 = 0;
        value_28 = value_5;
        value_9 = 16;
        while (1) {
            if (value_8 == 16) {
                value_10 = 16;
                goto LABEL_17;
            }
            if (*pointer_2 == entity)
                break;
            if (!*pointer_2)
                value_9 = (uint32)value_8;
            ++value_8;
            pointer_2 += 11;
        }
        value_10 = value_8;
    LABEL_17:
        if (AT(uint8, entity, 48) != 4 || value_10 == 16 && ((uint32)value_9 == 16 || amount_23 == 1.0)) {
            value_3 = value_28;
            goto LABEL_64;
        }
        value_24 = 0;
        value_23 = 0;
        value_27 = value_6;
        value_22 = value_7;
        LOW32(pointer_13) = value_10;
        if (value_8 < 0x10)
            value_9 = value_10;
        pointer_3 = &pointer_1[11 * value_9];
        pointer_14 = pointer_3;
        if (value_10 == 16) {
            tracked_entity_slot = (int128 *)(pointer_3 + 1);
            *pointer_3 = entity;
            get_entity_script_handle(entity, (int64)(pointer_3 + 1));
            value_11 = value_27;
            pointer_4 = pointer_14;
            *((float *)pointer_14 + 15) = AT(float, value_27, 80) + 1.0;
            *((float *)pointer_4 + 18) = AT(float, value_11, 48) + 1.0;
            LOW32(value_11) = AT(uint32, value_11, 336) & 1;
            *((uint32 *)pointer_4 + 6) = value_11;
            if ((uint32)value_11)
                call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, 0, 1, 0);
        }
        pointer_5 = (float *)(value_6 + 80);
        memcmp_2 = memcmp((uint64 *)(value_6 + 80), (int64 *)((char *)pointer_14 + 60), 0xCu);
        pointer_6 = pointer_14;
        if (memcmp_2) {
            *((uint32 *)pointer_14 + 11) = AT(uint32, value_6, 88);
            *(int64 *)((char *)pointer_6 + 36) = *(uint64 *)pointer_5;
        }
        value_12 = value_6 + 48;
        pointer_7 = pointer_6 + 9;
        if ((uint32)memcmp((uint64 *)value_12, pointer_6 + 9, 0xCu)) {
            pointer_8 = pointer_14;
            *((uint32 *)pointer_14 + 14) = AT(uint32, value_12, 8);
            pointer_8[6] = *(uint64 *)value_12;
        }
        value_13 = value_27;
        get_bone_world_position(scale_record_3, AT(int16, value_27, 328), (float *)&value_23);
        if ((uint32)pointer_13 == 16) {
            pointer_9 = pointer_14;
            amount_3 = amount_23;
            *((uint32 *)pointer_14 + 8) = 0;
            pointer_10 = (int *)(pointer_9 + 4);
            pointer_11 = (int *)pointer_9 + 7;
            value_14 = 2 * (AT(uint8, value_13, 332) == 2);
            *((uint32 *)pointer_9 + 7) = value_14;
        LABEL_49:
            value_15 = scale_record_3[14614];
            goto LABEL_50;
        }
        pointer_9 = pointer_14;
        amount_3 = amount_23;
        value_14 = *((uint32 *)pointer_14 + 7);
        pointer_11 = (int *)pointer_14 + 7;
        pointer_10 = (int *)(pointer_14 + 4);
        if (*((int *)pointer_14 + 8) < 10)
            goto LABEL_49;
        value_15 = scale_record_3[14614];
        if (amount_23 != 1.0 && value_15 == 0) {
            value_27 = (int64)(pointer_14 + 4);
            value_26 = value_14;
            pointer_13 = (int *)pointer_14 + 7;
            get_entity_speed(pointer_12);
            if (amount_3 >= 1.0) {
                amount_3 = amount_23;
                pointer_9 = pointer_14;
                pointer_10 = (int *)value_27;
                pointer_11 = pointer_13;
                value_14 = value_26;
            } else {
                value_16 = *(uint64 *)scale_record_3;
                amount_4 = *(float *)(*(uint64 *)scale_record_3 + 120LL);
                amount_21 = AT(float, entity, 120);
                amount_22 = amount_4;
                get_entity_coords_2d(entity, &amount_14);
                get_entity_coords_2d(value_16, &amount_16);
                vector_1 = AS(Vec128, 0u);
                for (i = 0; i != 3; ++i) {
                    amount_5 = *((float *)&value_23 + i) + pointer_5[i];
                    vector_1.m128_f32[0] = (float)(amount_5 * amount_5) + vector_1.m128_f32[0];
                }
                pointer_9 = pointer_14;
                pointer_10 = (int *)value_27;
                pointer_11 = pointer_13;
                value_14 = value_26;
                vector_2 = (Vec128)LOW32(amount_15);
                vector_2.m128_f32[0] = (float)((float)(amount_21 - amount_22) * (float)(amount_21 - amount_22)) +
                                       (float)((float)((float)(amount_14 - amount_16) * (float)(amount_14 - amount_16)) +
                                               (float)((float)(amount_15 - amount_17) * (float)(amount_15 - amount_17)));
                if (vector_1.m128_f32[0] > 0.0024999999) {
                    amount_6 = 1000000000.0;
                    for (j = 0;; ++j) {
                        amount_7 = 1.0;
                        if (j) {
                            amount_7 = amount_18;
                            if (j != 1) {
                                if (j == 3)
                                    break;
                                amount_7 = amount_20;
                            }
                        }
                        amount_8 = vector_1.m128_f32[0] * amount_7;
                        vector_3 = vector_1;
                        vector_3.m128_f32[0] = amount_8;
                        vector_4 = vector_2;
                        vector_4.m128_f32[0] = vector_2.m128_f32[0] / amount_8;
                        vector_5 = vector_3;
                        vector_5.m128_f32[0] = amount_8 / (float)(vector_2.m128_f32[0] + 0.000001);
                        amount_9 = v_blendvps(vector_5, vector_4, v_cmpltss(vector_3, vector_2)).m128_f32[0];
                        if (amount_6 > amount_9) {
                            amount_6 = amount_9;
                            *pointer_11 = j;
                        }
                    }
                }
                amount_3 = amount_23;
            }
            goto LABEL_49;
        }
    LABEL_50:
        value_17 = *pointer_11;
        value_18 = 0;
        if (value_15) {
            value_19 = value_25;
        } else {
            value_19 = value_25;
            if (value_17 == value_14)
                value_18 = *pointer_10 + 1;
        }
        *(float *)&value_20 = amount_3;
        *pointer_10 = value_18;
        if (value_17)
            *(float *)&value_20 = 1.0;
        amount_10 = amount_19;
        if (value_17 != 2)
            amount_10 = *(float *)&value_20;
        LOW32(value_19) = value_19 | (1 << value_9);
        value_3 = value_28;
        for (k = 0; k != 3; ++k) {
            amount_11 = (float)(amount_10 * (float)(*((float *)&value_23 + k) + *((float *)pointer_7 + k - 9))) - *((float *)&value_23 + k);
            pointer_5[k] = amount_11;
            *((float *)pointer_7 + k - 3) = amount_11;
            amount_12 = amount_3 * *((float *)pointer_7 + k - 6);
            pointer_5[k - 8] = amount_12;
            *((float *)pointer_7 + k) = amount_12;
        }
        value_25 = value_19;
        if (amount_3 != 1.0) {
            hook_entity_scale((int64 *)entity, pointer_9 + 1, amount_3);
            set_matrix_scale(entity, amount_23);
        }
        scale_record_2 = scale_record_3;
        value_7 = value_22;
        pointer_1 = scale_record_3 + 13912;
    LABEL_64:
        entity = value_7;
    }
    amount_13 = amount_23;
    value_21 = value_25;
    for (m = 0; m != 16; ++m) {
        if (*pointer_1 && (amount_13 == 1.0 || !_bittest(&value_21, m))) {
            result = release_carried_entity(pointer_1);
            amount_13 = amount_23;
        }
        pointer_1 += 11;
    }
    return result;
}

// Makes scaled copies of the collision shapes of a vehicle.
int64 scale_vehicle_collision_shapes(int64 scale_record, float amount_1, float amount_2) {
    int64 value_1, result, i, value_4, value_7;
    uint64 value_2, value_5, value_8, j;
    uint32 value_3, value_6;
    float amount_3, amount_4, amount_5, amount_6;
    uint64 *pointer_1;
    const void *pointer_2;
    void *pointer_3;
    uint32 buffer_1[70];

    value_1 = 22;
    result = scale_record;
    value_2 = scale_record + 49728;
    value_3 = *(uint32 *)(AT(uint64, scale_record, 32) + 100LL);
    amount_3 = maxf(amount_2, 0.2);
    amount_4 = amount_3 / maxf(amount_1, 0.2);
    if (value_3 < 0x16)
        value_1 = value_3;
    for (i = 0; i != value_1; ++i) {
        value_4 = *(uint64 *)(*(uint64 *)(AT(uint64, scale_record, 32) + 104LL) + 8 * i);
        pointer_1 = (uint64 *)(value_2 + (i << 8));
        value_5 = AT(uint64, value_4, 8);
        if (value_5 < scale_record + 55360 && value_5 >= value_2) {
            if (*pointer_1 != value_4)
                continue;
        } else {
            *pointer_1 = value_4;
            pointer_1[1] = value_5;
        }
        pointer_2 = (const void *)pointer_1[1];
        value_6 = 0;
        do
            value_7 = value_6++;
        while (*(const void **)(value_2 + (value_7 << 8) + 8) != pointer_2);
        pointer_3 = (void *)(value_2 + (value_7 << 8) + 16);
        if (i == value_7) {
            copy_memory(buffer_1, pointer_2, 0xF0u);
            value_8 = 140;
            amount_5 = *(float *)&buffer_1[39];
            LOW32(amount_6) = buffer_1[39] ^ 0x80000000;
            while (value_8 < 0x91) {
                *(float *)&buffer_1[value_8 / 4] = (float)(amount_3 * (float)(amount_5 + *(float *)&buffer_1[value_8 / 4])) + amount_6;
                value_8 += 4LL;
            }
            *(float *)&buffer_1[40] = amount_2 * *(float *)&buffer_1[40];
            *(float *)&buffer_1[44] = amount_2 * *(float *)&buffer_1[44];
            *(float *)&buffer_1[48] = amount_2 * *(float *)&buffer_1[48];
            copy_memory(pointer_3, buffer_1, 0xF0u);
        }
        if (amount_2 != 1.0)
            pointer_2 = pointer_3;
        AT(uint64, value_4, 8) = pointer_2;
        if (amount_2 != amount_1) {
            for (j = 48; j <= 0x6C; j += 4LL) {
                if (j > 0x5F || (uint32)j == 60 || (uint32)j == 48)
                    AT(float, value_4, j) = amount_4 * AT(float, value_4, j);
            }
        }
    }
    return result;
}

// Moves wheel positions out to match the vehicle size.
void scale_wheel_positions(int64 scale_record) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    int64 value_1, value_2, value_3, value_4, i, value_5, j, k, value_7;
    Vec128 vector_1;
    uint64 value_6, value_8;
    float *pointer_1;

    amount_1 = AT(float, scale_record, 55372) + -1.0;
    if (amount_1 != 0.0) {
        value_1 = AT(uint64, scale_record, 8);
        value_2 = AT(uint32, scale_record, 48);
        value_3 = scale_record + 47696;
        value_4 = scale_record + 55380;
        vector_1.m128_f32[0] = amount_1;
        vector_1.m128_f32[1] = amount_1;
        vector_1.m128_f32[2] = amount_1;
        vector_1.m128_f32[3] = amount_1;
        for (i = 0; i != value_2; ++i) {
            value_5 = *(uint64 *)(value_3 + 48 * i);
            pointer_1 = (float *)(value_4 + 12 * i);
            value_6 = v_mulps(vector_1, (Vec128)AT(uint64, value_5, 4608)).m128_u64[0];
            value_8 = value_6;
            amount_2 = amount_1 * AT(float, value_5, 4616);
            amount_8 = amount_2;
            if (AT(float, value_5, 2448) != *pointer_1 || AT(float, value_5, 2452) != pointer_1[1] ||
                AT(float, value_5, 2456) != pointer_1[2]) {
                for (j = 0; j != 3; ++j) {
                    amount_3 = *(float *)(value_1 + 4 * j + 80);
                    amount_4 = *(float *)(value_1 + 4 * j + 96);
                    amount_5 = *(float *)(value_1 + 4 * j + 112);
                    amount_6 = *((float *)&value_8 + j);
                    for (k = 0; k != 8; k += 2) {
                        value_7 = *(uint16 *)((char *)&vehicles_data_2430c0 + k);
                        *(float *)(value_5 + 4 * j + value_7) = amount_6 + *(float *)(value_5 + 4 * j + value_7);
                    }
                    amount_7 = (float)(amount_2 * amount_5) +
                               (float)((float)(*(float *)&value_6 * amount_3) + (float)(*((float *)&value_6 + 1) * amount_4));
                    *(float *)(value_5 + 4 * j + 4672) = amount_7 + *(float *)(value_5 + 4 * j + 4672);
                    *(float *)(value_5 + 4 * j + 4720) = amount_7 + *(float *)(value_5 + 4 * j + 4720);
                    pointer_1[j] = *(float *)(value_5 + 4 * j + 2448);
                }
            }
        }
    }
}

// Scales the values of four entries in a vehicle data block.
int64 scale_vehicle_suspension_data(int64 *scale_record, float amount_1) {
    int64 value_1, i, value_2, value_3, result, value_4, value_5, vehicle_wheel_entry, value_6, value_7, j, value_8, value_9;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int value_10;
    uint32 value_11, value_12;
    int64 *scale_record_2;
    float *pointer_1;
    int64 *scale_record_3;
    Vec256 *current_scaled_suspension_originals;
    float *pointer_2;

    scale_record_2 = scale_record;
    amount_13 = amount_1;
    if (HIGH32(scaled_suspension_owner)) {
        value_1 = 0;
        if (get_entity_extension(*scale_record, 0x14u) == scaled_suspension_data)
            value_1 = scaled_suspension_data + 720;
    } else {
        value_1 = 0;
    }
    if (value_1) {
        amount_2 = maxf(amount_1, 0.2);
        for (i = 0; i != 4; ++i) {
            amount_3 = 0.0;
            if (amount_1 != 1.0) {
                amount_1 = amount_13;
                if (!(uint32)is_vehicle_physics_intact(scale_record))
                    break;
                value_2 = 0;
                if (i != 3)
                    value_2 = i;
                amount_3 = *(float *)(scale_record[2] + 4 * value_2 + 64) / (float)(amount_2 * amount_2);
            }
            *(float *)(value_1 + 4 * i) = amount_3;
        }
    }
    pointer_1 = (float *)&vehicles_data_2d97f0;
    value_3 = 0;
    result = (uint32)scaled_suspension_owner & ~((int)scaled_suspension_owner >> 31);
    value_9 = result;
    amount_12 = 1.0 - amount_1;
LABEL_16:
    if (value_3 != value_9) {
        result = get_vehicle_suspension_entry(scale_record_2, value_3);
        amount_4 = amount_13;
        if (!result)
            goto LABEL_44;
        value_4 = result;
        value_8 = value_3;
        scale_record_3 = scale_record_2;
        vector_1 = AS(Vec128, 0u);
        current_scaled_suspension_originals = &scaled_suspension_originals;
        value_5 = 0;
        vector_2 = AS(Vec128, 0u);
        value_10 = *(uint32 *)(result - 76);
        while (1) {
            if (value_5 == 4) {
                vector_3 = vector_2;
                vector_4.m128_i32[0] = 1065353216;
                vector_4.m128_i32[1] = 1065353216;
                vector_4.m128_i32[2] = 1065353216;
                vector_4.m128_i32[3] = 1065353216;
                value_3 = value_8;
                result = 0;
                scale_record_2 = scale_record_3;
                vector_3.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] * 0.15000001) / vector_1.m128_f32[0]) + 0.85000002;
                LOW32(amount_9) = v_blendvps(vector_4, vector_3, v_cmpltss((Vec128)0, vector_1)).m128_u32[0];
                while (result != 3) {
                    amount_10 = *(float *)(value_4 + 4 * result);
                    if (amount_10 == pointer_1[result])
                        amount_10 = pointer_1[result - 12];
                    else
                        pointer_1[result - 12] = amount_10;
                    amount_11 = amount_10 / amount_9;
                    pointer_1[result] = amount_11;
                    *(float *)(value_4 + 4 * result++) = amount_11;
                }
            LABEL_44:
                ++value_3;
                pointer_1 += 3;
                goto LABEL_16;
            }
            amount_5 = *((float *)&scaled_suspension_data + value_5 + 38);
            if (amount_5 <= 0.0) {
                vehicle_wheel_entry = 0;
                value_6 = 0;
                goto LABEL_28;
            }
            value_11 = vector_2.m128_i32[0];
            value_12 = vector_1.m128_i32[0];
            vehicle_wheel_entry = get_vehicle_wheel_entry(scale_record_3, value_5);
            if (!vehicle_wheel_entry)
                break;
            amount_4 = amount_13;
            if (AT(uint32, vehicle_wheel_entry, 52) != value_10)
                goto LABEL_26;
            value_6 = AT(uint64, vehicle_wheel_entry, 192);
        LABEL_27:
            vector_1 = (Vec128)value_12;
            vector_2 = (Vec128)value_11;
        LABEL_28:
            if (value_6) {
                amount_6 = amount_5 * amount_12;
                value_7 = AT(uint32, vehicle_wheel_entry, 188) & (uint32) ~(AT(int, vehicle_wheel_entry, 188) >> 31);
                if ((int)value_7 >= 8)
                    value_7 = 8;
                pointer_2 = (float *)(value_6 + 100);
                for (j = 0; value_7 != j; ++j) {
                    amount_7 = *pointer_2;
                    if (*pointer_2 == current_scaled_suspension_originals->m256_f32[j])
                        amount_7 = current_scaled_suspension_originals[-4].m256_f32[j];
                    else
                        current_scaled_suspension_originals[-4].m256_f32[j] = amount_7;
                    vector_2.m128_f32[0] = (float)(amount_4 * amount_7) + vector_2.m128_f32[0];
                    amount_8 = (float)(amount_7 * amount_4) + amount_6;
                    current_scaled_suspension_originals->m256_f32[j] = amount_8;
                    *pointer_2 = amount_8;
                    vector_1.m128_f32[0] = vector_1.m128_f32[0] + amount_8;
                    pointer_2 += 30;
                }
            }
            ++value_5;
            ++current_scaled_suspension_originals;
        }
        amount_4 = amount_13;
        vehicle_wheel_entry = 0;
    LABEL_26:
        value_6 = 0;
        goto LABEL_27;
    }
    return result;
}

// Pairs the joints of a part group with the records kept for them.
int64 match_fragment_joints(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1, uint32 arg_4, uint32 *pointer_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    uint16 *pointer_3;

    if (!(uint32)is_valid_pointer(arg_2) || *(uint64 *)arg_2 != GAME_A7B4F20 && *(uint8 **)arg_2 != &vehicle_contact_hook_table)
        return 0;
    if (!AT(uint32, arg_2, 16))
        return 0;
    if (AT(uint64, arg_2, 72) != arg_1)
        return 0;
    if (AT(float, arg_2, 108) != 0.0)
        return 0;
    if (AT(float, arg_2, 124) != 0.0)
        return 0;
    value_2 = AT(uint64, arg_2, 408);
    if (!(uint32)is_valid_pointer(arg_3))
        return 0;
    if (AT(uint64, arg_2, 352) != arg_3)
        return 0;
    if (AT(uint64, arg_2, 8) != arg_3)
        return 0;
    if (AT(uint64, arg_3, 256) != arg_2)
        return 0;
    if (!(uint32)is_valid_pointer(value_2))
        return 0;
    value_3 = AT(uint64, value_2, 40);
    value_10 = value_2;
    value_4 = AT(uint16, arg_3, 356);
    value_1 = AT(uint64, arg_3, 264);
    value_5 = AT(uint64, arg_3, 360);
    value_12 = value_3;
    *pointer_2 = value_4;
    if ((uint32)value_4 == 0 || arg_4 < (uint32)value_4)
        return 0;
    pointer_3 = (uint16 *)value_5;
    if (!(uint32)is_valid_pointer(value_5))
        return 0;
    if (!(uint32)is_valid_pointer(value_12))
        return 0;
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    if (value_1 != AT(uint64, arg_3, 32))
        return 0;
    if (AT(uint8, value_1, 16) != 6)
        return 0;
    if ((uint16)value_4 != AT(uint16, value_1, 154))
        return 0;
    if ((uint16)value_4 > AT(uint16, value_1, 152))
        return 0;
    value_11 = AT(uint64, value_1, 112);
    if (!(uint32)is_valid_pointer(value_11))
        return 0;
    if (!(uint32)is_valid_pointer(AT(uint64, value_1, 120)))
        return 0;
    if (!(uint32)is_valid_pointer(AT(uint64, value_1, 128)))
        return 0;
    value_6 = AT(uint64, value_1, 160);
    if (value_6) {
        if (!(uint32)is_valid_pointer(value_6))
            return 0;
    }
    value_13 = 0;
    while (value_4 != value_13) {
        value_7 = *pointer_3;
        if ((uint16)value_7 >= AT(uint16, value_10, 54))
            return 0;
        value_8 = *(uint64 *)(value_11 + 8 * value_13);
        if (!(uint32)get_joint_scalable_value_count(value_8))
            return 0;
        value_9 = *(uint64 *)(value_12 + 80 * value_7 + 48);
        if (!(uint32)is_valid_pointer(value_9) || AT(uint8, value_9, 16) != AT(uint8, value_8, 16) ||
            value_8 != value_9 && AT(uint32, value_8, 60) != 1)
            return 0;
        ++value_13;
        pointer_3 += 3;
        *pointer_1 = value_9;
        pointer_1 += 31;
    }
    return value_1;
}

// Rereads original values for joints the game has replaced.
int64 refresh_joint_base_values(int64 arg_1, int64 match_fragment_joints_2, int64 arg_2, int arg_3, float amount_1) {
    uint32 value_1;
    int64 value_2, value_3, result, value_4, value_5, value_6, value_7, value_8;
    int is_valid;
    float joint_scale_factor;
    uint64 *pointer_1;

    value_1 = 0;
    value_8 = arg_2 + 212;
    while (value_1 != arg_3) {
        value_2 = 248LL * value_1;
        value_3 = *(uint64 *)(AT(uint64, match_fragment_joints_2, 112) + 8LL * value_1);
        if (value_3 == AT(uint64, arg_2, value_2)) {
            game_2DD5710(arg_1, value_1);
            value_3 = *(uint64 *)(AT(uint64, match_fragment_joints_2, 112) + 8LL * value_1);
        }
        is_valid = is_valid_pointer(value_3);
        result = 0;
        if (!is_valid)
            return result;
        pointer_1 = (uint64 *)(arg_2 + value_2);
        if (value_3 == *pointer_1 || AT(uint32, value_3, 60) != 1)
            return result;
        value_4 = value_8 + 248LL * value_1;
        pointer_1[1] = *pointer_1;
        joint_scale_factor = AS(float, ((Vec128 (*)())choose_joint_scale_factor)(value_3, amount_1));
        save_joint_base_values(pointer_1, value_3, joint_scale_factor);
        value_5 = 0;
        value_6 = value_1 << 6;
        while (value_5 != 2) {
            value_7 = *(uint64 *)(match_fragment_joints_2 + 8 * value_5++ + 120);
            AT(uint32, value_4, 8) = *(uint32 *)(value_7 + value_6 + 56);
            *(uint64 *)value_4 = *(uint64 *)(value_7 + value_6 + 48);
            value_4 += 12;
        }
        ++value_1;
    }
    return 1;
}

// Returns how many values a joint of a type has.
int64 get_joint_scalable_value_count(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    int value_3;

    value_1 = 0;
    if ((uint32)is_valid_pointer(arg_1)) {
        value_2 = AT(uint8, arg_1, 16);
        if (is_joint_type_four_or_five(AT(uint8, arg_1, 16))) {
            value_3 = AT(uint32, arg_1, 212);
            return (uint8)is_valid_pointer(AT(uint64, arg_1, 136)) & ((uint32)(value_3 - 1) < 0x2000);
        } else if ((uint8)value_2 < 0xFu) {
            return (uint32)vehicles_data_2c73f0[value_2];
        }
    }
    return value_1;
}

// Tells whether a joint type is 4 or 5.
int64 is_joint_type_four_or_five(char arg_1) {
    return (arg_1 & 0xFE) == 4;
}

// Stores a joint's values divided back to normal size.
void save_joint_base_values(int64 arg_1, int64 arg_2, float joint_scale_factor) {
    uint32 list_joint_scalable_fields_2, list_joint_scalable_fields_3, value_1, list_joint_scalable_fields_5;
    int64 i, list_joint_scalable_fields_4, j;
    float amount_1, joint_scale_factor_2, amount_2;
    uint64 buffer_1[25];

    joint_scale_factor_2 = joint_scale_factor;
    list_joint_scalable_fields_2 = list_joint_scalable_fields(arg_2, buffer_1);
    *(uint64 *)arg_1 = arg_2;
    list_joint_scalable_fields_5 = list_joint_scalable_fields_2;
    LOW8(list_joint_scalable_fields_2) = AT(uint8, arg_2, 16);
    list_joint_scalable_fields_3 = (uint8)list_joint_scalable_fields_2;
    AT(uint8, arg_1, 16) = list_joint_scalable_fields_2;
    value_1 = 24;
    if (!is_joint_type_four_or_five(list_joint_scalable_fields_2))
        value_1 = 18;
    for (i = 0; value_1 > (uint32)i; ++i) {
        amount_2 = *(float *)(arg_2 + vehicles_data_266830[i]);
        *(float *)(arg_1 + 4 * i + 20) = amount_2 / ((float (*)())get_field_scale_factor)(joint_scale_factor_2);
    }
    list_joint_scalable_fields_4 = list_joint_scalable_fields_5;
    for (j = 0; list_joint_scalable_fields_4 != j; ++j) {
        amount_2 = *(float *)buffer_1[j];
        *(float *)(arg_1 + 4 * j + 116) =
            AS(float, amount_2 / get_limit_scale_factor(list_joint_scalable_fields_3, (uint32)j, AS(vec_f4, joint_scale_factor_2)));
    }
    amount_1 = AT(float, arg_2, 236);
    AT(float, arg_1, 240) = amount_1;
    AT(float, arg_1, 236) = amount_1 / joint_scale_factor_2;
}

// Probably: picks a scale of one or the given value by comparing two measures.
vec_f4 choose_joint_scale_factor(float *pointer_1, float *pointer_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;

    vector_7 = vector_1;
    vector_1.m128_f32[0] = sum_joint_range_extent(pointer_2);
    vector_8 = vector_1;
    vector_1.m128_f32[0] = sum_joint_range_extent(pointer_1);
    vector_2 = vector_8;
    vector_3.m128_i32[0] = 0x7FFFFFFF;
    vector_3.m128_i32[1] = 0x7FFFFFFF;
    vector_3.m128_i32[2] = 0x7FFFFFFF;
    vector_3.m128_i32[3] = 0x7FFFFFFF;
    vector_4 = vector_1;
    vector_4.m128_f32[0] = vector_1.m128_f32[0] - vector_8.m128_f32[0];
    vector_2.m128_f32[0] = vector_1.m128_f32[0] - (float)(vector_7.m128_f32[0] * vector_8.m128_f32[0]);
    vector_5 = (Vec128)(*(uint128 *)&vector_4 & *(uint128 *)&vector_3);
    vector_6 = (Vec128)(*(uint128 *)&vector_2 & *(uint128 *)&vector_3);
    vector_3.m128_i32[0] = 1065353216;
    vector_3.m128_i32[1] = 1065353216;
    vector_3.m128_i32[2] = 1065353216;
    vector_3.m128_i32[3] = 1065353216;
    return AS(vec_f4, v_blendvps(vector_7, vector_3, v_cmpless(vector_5, vector_6)));
}

// Collects the addresses of a joint's size-dependent values.
int64 list_joint_scalable_fields(int64 arg_1, int64 arg_2) {
    int value_1, is_valid, value_9;
    int64 value_2, value_3, value_4, value_6, value_7;
    uint32 value_5;
    uint64 i, value_8, j, value_10;

    value_1 = AT(uint8, arg_1, 16);
    if (value_1 == 5)
        value_2 = AT(uint64, arg_1, 304);
    else
        value_2 = 0;
    value_3 = arg_1 + 112;
    value_4 = 0;
    value_5 = 3;
    value_6 = value_3;
    while (value_4 != 3) {
        if (value_1 != 2 && value_1 != 14) {
            value_5 = value_4;
            break;
        }
        *(uint64 *)(arg_2 + 8 * value_4++) = value_6;
        value_6 += 4;
    }
    value_7 = value_5;
    for (i = 0; value_1 == 13 && (uint32)i < 0x18; ++i) {
        value_8 = value_3 + 4 * (i / 3);
        value_3 += 4;
        *(uint64 *)(arg_2 + 8 * value_7++) = value_8;
    }
    is_valid = is_valid_pointer(value_2);
    value_9 = value_7 + 15;
    for (j = 0; (uint32)j != 15; ++j) {
        if (!is_valid)
            return (uint32)value_7;
        value_10 = value_2 + 4 * (j / 3);
        value_2 += 4;
        *(uint64 *)(arg_2 + 8 * value_7++) = value_10;
    }
    LOW32(value_7) = value_9;
    return (uint32)value_7;
}

// Raises the size factor to the power a field needs.
float get_field_scale_factor(int arg_1, float result) {
    if (arg_1 == 108)
        return result * (float)(result * result);
    if ((uint32)(arg_1 - 96) < 0xC)
        return result * result;
    return result;
}

// Returns the factor or its inverse for a joint limit.
vec_f4 get_limit_scale_factor(int arg_1, int arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 value_1;

    if ((uint32)(arg_2 - 9) < 3) {
        value_1 = (Vec128)0x3F800000u;
        value_1.m128_f32[0] = 1.0 / vector_1.m128_f32[0];
    } else {
        value_1 = vector_1;
    }
    if (arg_1 != 5)
        return AS(vec_f4, vector_1);
    return AS(vec_f4, value_1);
}

// Adds up the ranges between upper and lower joint limits.
float sum_joint_range_extent(float *pointer_1) {
    return (float)((float)((float)((float)(pointer_1[8] - pointer_1[12]) + pointer_1[9]) - pointer_1[13]) + pointer_1[10]) - pointer_1[14];
}

// Writes one joint's values for the chosen size.
int64 apply_scale_to_joint(int64 *pointer_1, int arg_1, float amount_1, float amount_2) {
    int64 value_1, value_3, i, value_4, value_5, scale_record, value_6, value_7, value_8, j, value_11, value_12, value_14, value_15;
    int64 value_16, value_17, value_18, value_19, list_joint_scalable_fields_3;
    char value_2;
    int is_joint_type_four_or, is_joint_type_four_or_2;
    uint32 list_joint_scalable_fields_2, value_9, value_10, value_21;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_11, extra_suspension_margin, amount_12,
        extra_suspension_margin_2, amount_13, amount_14, amount_15;
    float amount_16, amount_17, amount_18;
    double field_scale_factor, amount_10, field_scale_factor_2, limit_scale_factor;
    uint64 k;
    uint8 value_13;
    int value_20;
    float *pointer_2;
    uint64 buffer_1[25];

    value_1 = *pointer_1;
    value_2 = *((uint8 *)pointer_1 + 16);
    amount_17 = amount_2;
    amount_18 = amount_1;
    is_joint_type_four_or = is_joint_type_four_or_five(value_2);
    list_joint_scalable_fields_2 = list_joint_scalable_fields(value_1, buffer_1);
    is_joint_type_four_or_2 = is_joint_type_four_or;
    list_joint_scalable_fields_3 = list_joint_scalable_fields_2;
    if (is_joint_type_four_or && amount_18 != 1.0) {
        amount_3 = 0.0;
        value_3 = 12;
        amount_4 = 0.0;
        while (value_3 != 15) {
            amount_3 = amount_3 + (float)(*(float *)(value_1 + 4 * value_3 - 16) - *(float *)(value_1 + 4 * value_3));
            amount_5 = *((float *)pointer_1 + value_3 - 6) - *((float *)pointer_1 + value_3 - 2);
            ++value_3;
            amount_4 = amount_4 + amount_5;
        }
        amount_6 = fabs(amount_3 - amount_4);
        if (fabs(amount_3 - (float)(amount_4 * amount_18)) > amount_6 && (float)(amount_4 * 0.34999999) > amount_6) {
            for (i = 0; i != 24; ++i) {
                value_4 = vehicles_data_266830[i];
                amount_16 = AT(float, value_1, value_4);
                amount_14 = *((float *)pointer_1 + i + 5);
                field_scale_factor = get_field_scale_factor(value_4, amount_18);
                amount_15 = *(float *)&field_scale_factor;
                *(float *)&field_scale_factor = get_extra_suspension_margin(pointer_1, value_4, amount_18);
                if (amount_16 != (float)((float)(amount_15 * amount_14) + *(float *)&field_scale_factor))
                    *((float *)pointer_1 + i + 5) = amount_16;
            }
            value_5 = 0;
            arg_1 = 1;
            while (list_joint_scalable_fields_3 != value_5) {
                *((uint32 *)pointer_1 + value_5 + 29) = *(uint32 *)buffer_1[value_5];
                ++value_5;
            }
        }
    }
    if (is_joint_type_four_or_2) {
        scale_record = find_scale_record_for_address(pointer_1);
        value_6 = *pointer_1;
        value_7 = AT(uint64, scale_record, 32);
        if (*(float *)(*pointer_1 + 232) != 0.0 && value_7 != 0) {
            value_8 = AT(uint64, scale_record, 59104);
            if (value_8) {
                amount_7 = AT(float, value_6, 236);
                if (amount_7 == *((float *)pointer_1 + 60)) {
                    amount_8 = *((float *)pointer_1 + 59);
                } else {
                    amount_8 = (float)((float)((float)(amount_18 * (float)(AT(float, scale_record, 55368) - AT(float, value_8, 1356))) +
                                               amount_7) -
                                       (float)(AT(float, value_7, 256) - AT(float, value_8, 1356))) /
                               amount_18;
                    *((float *)pointer_1 + 59) = amount_8;
                }
                amount_9 = amount_8 * amount_17;
                *((float *)pointer_1 + 60) = amount_9;
                AT(float, value_6, 236) = amount_9;
            }
        }
    }
    if (!arg_1)
        return 0;
    value_9 = 18;
    if (is_joint_type_four_or_2)
        value_9 = 24;
    for (j = 0;; ++j) {
        *(uint64 *)&amount_10 = LOW32(amount_17);
        if (value_9 <= (uint32)j)
            break;
        value_10 = vehicles_data_266830[j];
        value_11 = vehicles_data_266830[j];
        amount_18 = *((float *)pointer_1 + j + 5);
        field_scale_factor_2 = get_field_scale_factor(value_11, amount_17);
        amount_11 = *(float *)&field_scale_factor_2;
        if (is_joint_type_four_or_2) {
            amount_16 = *(float *)&field_scale_factor_2;
            extra_suspension_margin = get_extra_suspension_margin(pointer_1, value_10, amount_17);
            amount_11 = amount_16;
        } else {
            extra_suspension_margin = 0.0;
        }
        AT(float, value_1, value_10) = (float)(amount_11 * amount_18) + extra_suspension_margin;
    }
    for (k = 0;; ++k) {
        HIGH32(value_12) = 0;
        if (list_joint_scalable_fields_3 == k)
            break;
        value_13 = *((uint8 *)pointer_1 + 16);
        amount_18 = *((float *)pointer_1 + k + 29);
        LOW32(value_12) = (uint32)k % 3;
        limit_scale_factor = AS(double, ((Vec128 (*)())get_limit_scale_factor)(value_13, (uint32)k, value_12, amount_10));
        amount_12 = *(float *)&limit_scale_factor;
        extra_suspension_margin_2 = 0.0;
        if (3 * ((uint32)k / 3) + 2 == (uint32)k && k <= 8 && value_13 == 5) {
            amount_16 = amount_12;
            extra_suspension_margin_2 = get_extra_suspension_margin(pointer_1, 40, amount_17);
            amount_12 = amount_16;
        }
        amount_13 = (float)(amount_12 * amount_18) + extra_suspension_margin_2;
        *(uint64 *)&amount_10 = LOW32(amount_17);
        pointer_2 = (float *)buffer_1[k];
        *pointer_2 = amount_13;
    }
    if (is_joint_type_four_or_2) {
        value_14 = pointer_1[1];
        value_15 = *(uint64 *)(*pointer_1 + 136);
        value_16 = AT(uint64, value_14, 136);
        if (value_15 != value_16) {
            value_17 = *(uint32 *)(*pointer_1 + 212);
            if ((uint32)value_17 == AT(uint32, value_14, 212)) {
                value_18 = 16 * value_17;
                value_19 = 0;
                value_20 = 22;
                while (value_18 != value_19) {
                    value_21 = *(uint8 *)(value_15 + (uint32)(value_19 + 3)) & 7;
                    if (value_21 <= 4 && _bittest(&value_20, value_21))
                        *(float *)(value_15 + (uint32)value_19 + 4) = amount_17 * *(float *)(value_16 + (uint32)value_19 + 4);
                    value_19 += 16;
                }
            }
        }
    }
    return 1;
}

// Notices values the game reset and updates the stored originals.
int64 detect_game_joint_changes(int64 arg_1, int64 arg_2, int arg_3, float amount_1, float amount_2) {
    int64 value_1, value_2, result, value_3, value_4, value_5, i;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;

    value_1 = (uint32)(arg_3 << 6);
    value_2 = arg_1 + 212;
    for (result = 0; result != 2; ++result) {
        value_3 = *(uint64 *)(arg_2 + 8 * result + 120);
        if (result) {
            if (value_3 == AT(uint64, arg_2, 120))
                break;
        }
        value_4 = value_3 + value_1 + 48;
        amount_3 = 0.0;
        value_5 = 0;
        amount_4 = 0.0;
        while (value_5 != 3) {
            amount_5 = *(float *)(value_4 + 4 * value_5);
            amount_6 = *(float *)(value_2 + 4 * value_5++);
            amount_3 =
                (float)((float)(amount_5 - (float)(amount_6 * amount_1)) * (float)(amount_5 - (float)(amount_6 * amount_1))) + amount_3;
            amount_4 =
                (float)((float)(amount_5 - (float)(amount_2 * amount_6)) * (float)(amount_5 - (float)(amount_2 * amount_6))) + amount_4;
        }
        if (amount_2 == amount_1 || amount_3 <= amount_4) {
            for (i = 0; i != 3; ++i) {
                amount_7 = *(float *)(value_2 + 4 * i);
                amount_8 = *(float *)(value_4 + 4 * i);
                if (amount_8 != (float)(amount_1 * amount_7)) {
                    amount_7 = amount_8 / amount_1;
                    *(float *)(value_2 + 4 * i) = amount_8 / amount_1;
                }
                if (amount_2 != amount_1)
                    *(float *)(value_4 + 4 * i) = amount_2 * amount_7;
            }
        }
        value_2 += 12;
    }
    return result;
}

// Tells the game a part group changed.
int64 refresh_fragment_group(int64 arg_1) {
    int64 result;

    game_D7ECA0(arg_1);
    result = is_valid_pointer(AT(uint64, arg_1, 160));
    if ((uint32)result)
        return game_D7B7E0(arg_1, 0);
    return result;
}

// Returns a small extra value for shrunk vehicles on certain fields.
float get_extra_suspension_margin(int64 arg_1, int arg_2, float amount_1) {
    int64 scale_record;
    float result, amount_2;

    scale_record = find_scale_record_for_address(arg_1);
    result = 0.0;
    if (amount_1 < 1.0) {
        amount_2 = 0.025 - (float)(AT(float, scale_record, 55364) * amount_1);
        if (amount_2 > 0.0 && ((arg_2 & 0xEF) == 0x28 || arg_2 == 168 || arg_2 == 72))
            return minf(amount_2, 0.02);
    }
    return result;
}

// Returns which of the two resize records an address belongs to.
int64 find_scale_record_for_address(uint64 arg_1) {
    int64 result;

    result = vehicle_scale_records;
    if (arg_1 >= vehicle_scale_records + 47696)
        result = resized_vehicle;
    if (arg_1 < vehicle_scale_records + 80)
        return resized_vehicle;
    return result;
}

// Multiplies the rotation part of a matrix and clears the fourth column.
int64 scale_matrix_axes(int64 arg_1, float amount_1) {
    int64 result;
    float amount_2;

    for (result = 0; result != 12; ++result) {
        amount_2 = 0.0;
        if ((~(uint8)result & 3) != 0)
            amount_2 = amount_1 * *(float *)(arg_1 + 4 * result);
        *(float *)(arg_1 + 4 * result) = amount_2;
    }
    return result;
}

// Returns one 144-byte entry of the saved vehicle data.
int64 get_vehicle_suspension_entry(uint64 *pointer_1, int arg_1) {
    int64 current_scaled_suspension_data, value_1, value_2;
    int is_valid;

    current_scaled_suspension_data = scaled_suspension_data;
    if (scaled_suspension_data && get_entity_extension(*pointer_1, 0x14u) == current_scaled_suspension_data &&
        AT(uint32, current_scaled_suspension_data, 516) == (uint32)scaled_suspension_owner)
        value_1 = AT(uint64, current_scaled_suspension_data, 520);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1 + 144 * arg_1 + 112;
    return value_2;
}

// Probably: returns one entry of a vehicle's 1328-byte record list.
int64 get_vehicle_wheel_entry(uint64 *scale_record, int arg_1) {
    int64 entity_extension;

    entity_extension = get_entity_extension(*scale_record, 0x27u);
    if ((uint32)is_valid_pointer(entity_extension) && arg_1 < AT(uint32, entity_extension, 708))
        return AT(uint64, entity_extension, 712) + 1328 * arg_1;
    else
        return 0;
}

// Scales one value in all game records that match this vehicle model.
int64 scale_matching_vehicle_values(int64 scale_record, float amount_1, float amount_2) {
    int64 game_global_pointer, game_global_pointer_2, result, i, game_global_pointer_3;
    uint64 value_1;
    int value_2;
    float amount_3;
    float *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_EB7DFA0);
    game_global_pointer_2 = read_game_global_pointer(GAME_EB7DFB8);
    game_global_pointer_3 = game_global_pointer;
    result = is_valid_pointer(game_global_pointer);
    if ((uint32)result) {
        pointer_1 = (float *)&vehicles_data_2daea0;
        value_1 = 0;
        for (i = game_global_pointer_2 + 860;; i += 4256) {
            result = is_valid_pointer(game_global_pointer_2);
            if (!(uint32)result || value_1 >= 0x200)
                return result;
            value_2 = *(uint8 *)(game_global_pointer_3 + (value_1 >> 3) + 1088);
            if (_bittest(&value_2, value_1 & 7) && AT(uint32, i, 160) == *(uint32 *)(*(uint64 *)scale_record + 160LL)) {
                amount_3 = amount_2 * *(float *)i;
                if (*(float *)i == *pointer_1) {
                    if (amount_2 == amount_1)
                        goto LABEL_12;
                    amount_3 = amount_3 / amount_1;
                }
                *pointer_1 = amount_3;
                *(float *)i = amount_3;
            } else {
                *pointer_1 = 0.0;
            }
        LABEL_12:
            ++value_1;
            ++pointer_1;
            game_global_pointer_2 += 4256;
        }
    }
    return result;
}

// Scales lights, effects and similar data of a resized vehicle.
void scale_vehicle_attached_systems(int64 scale_record, float amount_1) {
    int64 scale_record_2, value_1, value_2, scaled_system_object_2, value_5, value_6, value_7, j, value_10, entity_component_2, value_12,
        value_13, value_14, value_17;
    int64 scaled_system_object_3, scaled_system_object_4, scaled_system_object_5, value_21, k, value_22, value_25, value_26,
        scaled_system_object_6, n, value_28, value_29, value_32, value_33;
    int64 current_saved_float_value_count_4, i, value_36, value_37, value_38, value_39, scaled_system_object_7, entity_extension,
        scaled_system_object_8;
    bool value_3;
    uint64 value_4, current_saved_float_value_count, kk, current_saved_float_value_count_2, i1, m, current_saved_float_value_count_3,
        current_saved_float_value_count_5;
    uint32 value_8, value_11, value_19, value_20, nn, value_23, value_30, current_applied_system_scale;
    int value_9, value_15, value_16, value_24, is_valid, value_27, ii, value_31;
    float amount_2, value, amount_3, amount_4, amount_5, amount_6, amount_7;
    char value_34;
    uint8 *pointer_1;
    uint16 *pointer_2;
    uint16 *entity;
    uint64 *entity_component;
    int *jj;
    int *pointer_3;
    float **pointer_4;
    float *value_18;
    int *pointer_5;
    uint32 *pointer_6;
    uint16 *mm;
    uint32 *pointer_7;
    float *pointer_8;
    float *value_35;
    int32 buffer_1[16];
    int *pointer_9;
    int *pointer_10;
    int *pointer_11;
    int *pointer_12;
    uint16 *pointer_13;
    uint32 buffer_2[7];
    uint16 **scale_record_3;
    uint16 *entity_2;

    scale_record_2 = scale_record;
    value_1 = AT(uint32, scale_record, 40);
    amount_7 = amount_1;
    value_2 = game_1215F20(value_1);
    if ((uint32)is_valid_pointer(value_2))
        pointer_1 = *(uint8 **)(value_2 + 160);
    else
        pointer_1 = 0;
    entity_extension = get_entity_extension(*(uint64 *)scale_record_2, 0x30u);
    if (*(float *)&applied_system_scale != 0.0 && (amount_7 == 1.0 || !(uint32)is_valid_pointer(pointer_1) || (*pointer_1 & 1) == 0))
        restore_all_scaled_values(scale_record_2, 1);
    if (amount_7 != 1.0 && (uint32)is_valid_pointer(pointer_1) && (*pointer_1 & 1) != 0) {
        value_3 = AT(uint32, scale_record_2, 58416) == 3;
        scaled_system_object_7 = (int64)pointer_1;
        scale_record_3 = (uint16 **)scale_record_2;
        value_39 = value_2;
        value_4 = 0;
        vehicles_int_2db74c = value_3;
        current_applied_system_scale = applied_system_scale;
        value_38 = entity_extension + 368;
        pointer_9 = (int *)(entity_extension + 672);
        pointer_10 = (int *)(entity_extension + 416);
        pointer_12 = (int *)(entity_extension + 1328);
        pointer_11 = (int *)(entity_extension + 1312);
        pointer_13 = &vehicles_data_266824;
        amount_6 = 1.0 / amount_7;
        while (1) {
            if (value_4 == 10) {
                value_34 = v_cmpneqss((Vec128)current_applied_system_scale, (Vec128)0).m128_u8[0] &
                           v_cmpneqss((Vec128)current_applied_system_scale, (Vec128)LOW32(amount_7)).m128_u8[0];
                if ((value_34 & 1) != 0 && scaled_system_object) {
                    scale_copied_arrays(amount_7);
                    scale_curve_values(scaled_system_object_7, amount_7 / *(float *)&applied_system_scale);
                }
                current_saved_float_value_count_4 = (uint32)saved_float_value_count;
                pointer_8 = (float *)&vehicles_data_2db758;
                for (i = 0; current_saved_float_value_count_4 != i; ++i) {
                    value_35 = (float *)*((uint64 *)pointer_8 - 1);
                    if ((value_34 & 1) != 0 || *value_35 == *pointer_8)
                        *value_35 = compute_value_for_scale((uint32)i, AS(vec_f4, amount_7));
                    pointer_8 += 6;
                }
                applied_system_scale = LOW32(amount_7);
                return;
            }
            scaled_system_object_2 = find_scaled_system_object((uint64 *)scale_record_2, value_4, value_2, entity_extension);
            value_5 = scaled_system_originals[value_4];
            if (value_5 && scaled_system_object_2 != value_5) {
                release_scaled_system_values(value_4, (value_4 ^ 1 | scaled_system_object_7 ^ value_5) == 0);
                scaled_system_object_2 = find_scaled_system_object((uint64 *)scale_record_2, value_4, value_2, entity_extension);
                value_5 = scaled_system_originals[value_4];
            }
            scaled_system_object_8 = scaled_system_object_2;
            if (value_5 || !(uint32)is_valid_pointer(scaled_system_object_8))
                goto LABEL_17;
            current_saved_float_value_count = (uint32)saved_float_value_count;
            if (value_4 == 1) {
                if (scaled_system_originals[0]) {
                    value_6 = game_655E7C0(scaled_system_object_8);
                    pointer_2 = (uint16 *)(value_6 - 48);
                    value_7 = value_6;
                    if ((uint32)is_valid_pointer(value_6 - 48)) {
                        if ((uint32)is_valid_pointer(AT(uint64, scaled_system_object_8, 192)) &&
                            (uint32)is_valid_pointer(AT(uint64, scaled_system_object_8, 208))) {
                            for (j = 0; j != 4; ++j) {
                                value_8 = *(uint16 *)(value_7 + 1 * j - 40);
                                buffer_2[j] = value_8;
                                if (value_8 > 0x2000 || (uint16)value_8 && !(uint32)is_valid_pointer(*(uint64 *)(value_7 + 1 * j - 48)))
                                    goto LABEL_17;
                            }
                            if (buffer_2[0] && buffer_2[1]) {
                                entity_2 = pointer_2;
                                for (k = 0; k != 64; k += 8) {
                                    value_22 = *(uint64 *)((char *)&deferred_release_blocks + k);
                                    if (value_22) {
                                        game_7A4CA0(value_22);
                                        *(uint64 *)((char *)&deferred_release_blocks + k) = 0;
                                    }
                                }
                                value_23 = 0;
                                pointer_7 = vehicles_data_2451a0;
                                for (m = 0; m != 16; m += 4LL) {
                                    value_24 = buffer_2[m / 4];
                                    scaled_system_originals[m / 4 + 10] = *(uint64 *)&entity_2[2 * m];
                                    *(uint32 *)((char *)&scaled_system_originals[18] + m) = value_24;
                                    scaled_system_originals[m / 4 + 14] = 0;
                                    if (value_24) {
                                        value_25 = (uint32)(*pointer_7 * value_24);
                                        current_saved_float_value_count_5 = (uint64)pointer_7;
                                        value_26 = game_9D0100(value_25, 16);
                                        scaled_system_originals[m / 4 + 14] = value_26;
                                        is_valid = is_valid_pointer(value_26);
                                        pointer_7 = (uint32 *)current_saved_float_value_count_5;
                                        if (!is_valid) {
                                            scaled_system_originals[m / 4 + 14] = 0;
                                            while ((value_23 & 0x80000000) == 0) {
                                                queue_block_for_release(scaled_system_originals[value_23 + 14]);
                                                scaled_system_originals[value_23 + 10] = 0;
                                                scaled_system_originals[value_23 + 14] = 0;
                                                *((uint32 *)&scaled_system_originals[18] + value_23--) = 0;
                                            }
                                            goto LABEL_17;
                                        }
                                    }
                                    ++value_23;
                                    pointer_7 += 2;
                                }
                                scaled_system_object_6 = scaled_system_object_8;
                                current_saved_float_value_count_3 = scaled_system_object_8 + 224;
                                scaled_system_object = scaled_system_object_8;
                                is_system_array_redirected = entity_2 != (uint16 *)(scaled_system_object_8 + 224);
                                if (entity_2 == (uint16 *)(scaled_system_object_8 + 224)) {
                                    amount_3 = AT(float, scaled_system_object_8, 180) - AT(float, scaled_system_object_8, 164);
                                    amount_4 = *(float *)(*((uint64 *)*scale_record_3 + 4) + 68LL) -
                                               *(float *)(*((uint64 *)*scale_record_3 + 4) + 52LL);
                                    if ((float)((float)(amount_3 - (float)(amount_4 * amount_7)) *
                                                (float)(amount_3 - (float)(amount_4 * amount_7))) <
                                        (float)((float)(amount_3 - amount_4) * (float)(amount_3 - amount_4))) {
                                        current_saved_float_value_count_5 = scaled_system_object_8 + 224;
                                        for (n = 0; n != 4; ++n) {
                                            value_27 = buffer_2[n];
                                            for (ii = 0; value_27 != ii; ++ii) {
                                                value_28 = scaled_system_originals[n + 10] + (uint32)(ii * vehicles_data_2451a0[2 * n]);
                                                copy_and_scale_values(value_28, value_28, vehicles_data_2451a0[2 * n],
                                                                      vehicles_data_2451a0[2 * n + 1], amount_6);
                                            }
                                            scaled_system_object_6 = scaled_system_object_8;
                                        }
                                        value_29 = 44;
                                        current_saved_float_value_count_3 = current_saved_float_value_count_5;
                                        while (value_29 != 47) {
                                            amount_5 = *(float *)(scaled_system_object_6 + 4 * value_29) / amount_7;
                                            *(float *)(scaled_system_object_6 + 4 * value_29 - 16) =
                                                *(float *)(scaled_system_object_6 + 4 * value_29 - 16) / amount_7;
                                            *(float *)(scaled_system_object_6 + 4 * value_29++) = amount_5;
                                        }
                                        AT(float, scaled_system_object_6, 360) = AT(float, scaled_system_object_6, 360) / amount_7;
                                        scale_curve_values(scaled_system_object_6, amount_6);
                                    }
                                }
                                scale_copied_arrays(amount_7);
                                scale_curve_values(scaled_system_object_6, amount_7);
                                redirect_array_pointers(scaled_system_object_6, &vehicles_data_2db6f0, &scaled_system_array_copy);
                                value_30 = 48;
                                value_31 = 3;
                                while (value_31 >= 0) {
                                    value_32 = (uint32)value_31;
                                    value_33 = value_30;
                                    --value_31;
                                    value_30 -= 16;
                                    AT(uint64, current_saved_float_value_count_3, value_33) = scaled_system_originals[value_32 + 14];
                                    atomic_or(buffer_1, 0);
                                    *(uint32 *)(current_saved_float_value_count_3 + value_33 + 8) =
                                        buffer_2[value_32] | (buffer_2[value_32] << 16);
                                }
                                save_original_float_values(1, (int *)(scaled_system_object_6 + 160), 3, 0, 0.0);
                                save_original_float_values(1, (int *)(scaled_system_object_8 + 176), 3, 0, 0.0);
                                scaled_system_object_3 = scaled_system_object_8;
                                save_original_float_values(1, (int *)(scaled_system_object_8 + 360), 1, 0, 0.0);
                                goto LABEL_56;
                            }
                        }
                    }
                }
                goto LABEL_17;
            }
            if ((uint32)(value_4 - 2) >= 2) {
                if ((uint32)value_4 == 7) {
                    current_saved_float_value_count_5 = (uint32)saved_float_value_count;
                    game_804D030(value_38, *scale_record_3);
                    value_17 = 6;
                    for (jj = pointer_9; value_17-- != 0; jj += 28) {
                        save_original_float_values(7, jj - 4, 3, 0, 0.0);
                        save_original_float_values(7, jj, 3, 0, 0.0);
                    }
                    pointer_3 = pointer_10;
                    for (kk = 0; kk < AT(uint32, entity_extension, 576) && kk < 0xA; ++kk) {
                        save_original_float_values(7, pointer_3, 3, 0, 0.0);
                        pointer_3 += 4;
                    }
                    save_original_float_values(7, pointer_11, 3, 0, 0.0);
                    save_original_float_values(7, pointer_12, 3, 0, 0.0);
                    current_saved_float_value_count = current_saved_float_value_count_5;
                LABEL_55:
                    scaled_system_object_3 = scaled_system_object_8;
                LABEL_56:
                    scaled_system_originals[value_4] = scaled_system_object_3;
                    current_saved_float_value_count_2 = (uint32)saved_float_value_count;
                    pointer_4 = (float **)&scaled_system_originals[3 * current_saved_float_value_count + 22];
                    while (current_saved_float_value_count < current_saved_float_value_count_2) {
                        value = compute_value_for_scale((uint32)current_saved_float_value_count, AS(vec_f4, amount_7));
                        value_18 = *pointer_4;
                        ++current_saved_float_value_count;
                        pointer_4 += 3;
                        *value_18 = value;
                    }
                    goto LABEL_17;
                }
                if ((uint32)value_4) {
                    if (value_4 <= 7) {
                        scaled_system_object_4 = scaled_system_object_8;
                        value_20 = 0;
                        pointer_6 = (uint32 *)vehicles_data_266850[6 * value_4 - 24];
                        entity_2 = &vehicles_data_266850[6 * value_4];
                        current_saved_float_value_count_5 = (uint64)pointer_6;
                        while (value_20 < AT(uint32, entity_extension, current_saved_float_value_count_5) && value_20 <= 0xF) {
                            for (mm = pointer_13; *mm; ++mm)
                                save_original_float_values(value_4, (int *)(scaled_system_object_4 + (uint16)*mm), 3, 0, 0.0);
                            if (value_4 == 6)
                                save_original_float_values(6, (int *)(scaled_system_object_4 + 72), 1, 0, 0.0);
                            ++value_20;
                            scaled_system_object_4 += *(entity_2 - 23);
                        }
                    } else {
                        value_19 = 0;
                        pointer_5 = (int *)(scaled_system_object_8 + 32);
                        while (value_19 < *(uint32 *)(value_39 + 16 * value_4 - 36) && value_19 <= 0x1F) {
                            save_original_float_values(value_4, pointer_5 - 4, 3, 0, 0.0);
                            save_original_float_values(value_4, pointer_5, 1, 0, 0.0);
                            ++value_19;
                            pointer_5 += 12;
                        }
                    }
                    goto LABEL_55;
                }
            }
            value_9 = *((uint32 *)&vehicles_pointer_222800 + 6 * value_4 + 3);
            entity = *scale_record_3;
            value_10 = (int64) * (&vehicles_pointer_222800 + 3 * value_4);
            value_36 = 24 * value_4;
            LOW32(scaled_system_object_8) = value_9;
            value_11 = *((uint32 *)&vehicles_pointer_222800 + 6 * value_4 + 4);
            current_saved_float_value_count_5 = value_11;
            entity_component = find_entity_component_by_type(entity, value_11);
            entity_2 = entity;
            if (!entity_component)
                break;
            entity_component_2 = (int64)entity_component;
            value_37 = game_A5A6C0(*((uint32 *)entity + 39));
            if ((uint32)has_entity_component(entity, entity_component_2)) {
                value_12 = value_37;
                if (!(uint32)is_valid_pointer(value_37))
                    break;
                value_13 = AT(uint64, value_12, 88);
                if (!(uint32)is_valid_pointer(value_13))
                    break;
                entity_component_2 = game_281CEA0(scaled_system_object_8, value_13, value_12 + 16);
            }
        LABEL_39:
            scaled_system_object_8 = entity_component_2;
            if ((uint32)is_valid_pointer(entity_component_2) && *(uint64 *)scaled_system_object_8 == current_saved_float_value_count_5 &&
                !(uint32)has_entity_component(entity_2, scaled_system_object_8)) {
                value_14 = 0;
                value_15 = *(uint32 *)((uint8 *)&vehicles_pointer_222800 + value_36 + 8) &
                           ~(*(int *)((char *)&vehicles_pointer_222800 + value_36 + 8) >> 31);
                while (value_15 != (uint32)value_14) {
                    value_16 = *(uint8 *)(value_10 + 4 * value_14 + 3);
                    amount_2 = 0.0;
                    if (value_16 == 8)
                        amount_2 = AT(float, scaled_system_object_8, 284);
                    save_original_float_values(value_4, (int *)(scaled_system_object_8 + *(uint16 *)(value_10 + 4 * value_14)),
                                               *(uint8 *)(value_10 + 4 * value_14 + 2), value_16, amount_2);
                    ++value_14;
                }
                if (!value_4) {
                    scaled_system_object_5 = scaled_system_object_8;
                    if (AT(uint8, scaled_system_object_8, 212) == 1)
                        save_original_float_values(0, (int *)(scaled_system_object_8 + 204), 2, 7, 0.0);
                    value_21 = AT(uint64, scaled_system_object_5, 440);
                    for (nn = 0; (uint32)is_valid_pointer(value_21) && nn < AT(uint16, scaled_system_object_8, 448) && nn <= 0xF; ++nn) {
                        for (i1 = 0; i1 < 0x11; i1 += 4LL) {
                            if (i1 != 4 && AT(float, value_21, i1) >= 0.0)
                                save_original_float_values(0, (int *)(value_21 + i1), 1, 6, 0.0);
                        }
                        value_21 += 256;
                    }
                }
                goto LABEL_55;
            }
        LABEL_17:
            pointer_13 += 6;
            scale_record_2 = (int64)scale_record_3;
            value_2 = value_39;
            ++value_4;
        }
        entity_component_2 = 0;
        goto LABEL_39;
    }
}

// Restores every value the size change saved and clears the table.
int64 restore_all_scaled_values(int64 scale_record, int arg_1) {
    int64 value_1, entity_extension, i, result;
    int value_2;
    int64 *current_scaled_system_originals;

    if (arg_1) {
        value_1 = game_1215F20(AT(uint32, scale_record, 40));
        entity_extension = get_entity_extension(*(uint64 *)scale_record, 0x30u);
    } else {
        value_1 = 0;
        entity_extension = 0;
    }
    current_scaled_system_originals = scaled_system_originals;
    for (i = 0; i != 10; ++i) {
        if (*current_scaled_system_originals) {
            if (arg_1)
                value_2 = 2 * (find_scaled_system_object((uint64 *)scale_record, i, value_1, entity_extension) ==
                               *current_scaled_system_originals);
            else
                value_2 = 0;
            release_scaled_system_values(i, value_2);
        }
        ++current_scaled_system_originals;
    }
    result = 0;
    memset(scaled_system_originals, 0, 0x30B0u);
    return result;
}

// Returns the object behind one of the ten scaled systems.
int64 find_scaled_system_object(uint64 *scale_record, uint32 arg_1, int64 arg_2, int64 entity_extension) {
    int is_valid;
    int64 value_1;

    is_valid = is_valid_pointer(arg_2);
    if (is_valid)
        value_1 = AT(uint64, arg_2, 160);
    else
        value_1 = 0;
    switch (arg_1) {
    case 0u:
        return (int64)find_entity_component_by_type(*scale_record, GAME_A6B2B30);
    case 1u:
        if ((uint32)is_valid_pointer(value_1) && scaled_system_object && AT(uint64, value_1, 224) != scaled_system_array_copy)
            goto LABEL_18;
        return value_1;
    case 2u:
        return (int64)find_entity_component_by_type(*scale_record, GAME_A6B2B70);
    case 3u:
        return (int64)find_entity_component_by_type(*scale_record, GAME_A6B2BF0);
    case 4u:
    case 5u:
    case 6u:
        if (!(uint32)is_valid_pointer(entity_extension))
            goto LABEL_18;
        value_1 = *(uint64 *)(entity_extension + 16LL * arg_1 + 2440);
        break;
    case 7u:
        return entity_extension;
    default:
        if (is_valid)
            value_1 = *(uint64 *)(arg_2 + (int)(16 * arg_1 - 128) + 96);
        else
        LABEL_18:
            value_1 = 0;
        break;
    }
    return value_1;
}

// Restores or forgets the saved values of one system.
int64 release_scaled_system_values(int arg_1, int arg_2) {
    int64 current_saved_float_value_count, value_2, value_4, current_saved_float_value_count_2, current_scaled_system_object, value_5,
        value_7, j, result;
    int value_1, value_6, value_8, value_9;
    uint32 value_3;
    float value, amount_1;
    uint64 i;
    uint64 *pointer_1;
    uint32 *pointer_2;
    int32 buffer_1[19];

    current_saved_float_value_count = (uint32)saved_float_value_count;
    value_1 = arg_1;
    value_2 = 0;
    pointer_1 = &vehicles_data_2db750;
    value_3 = 0;
    value_9 = arg_1;
    value_8 = arg_2;
    while (current_saved_float_value_count != value_2) {
        if (value_1 != *((uint8 *)pointer_1 + 16)) {
            value_4 = value_3++;
            value_4 *= 24;
            *(int64 *)((char *)&scaled_system_originals[24] + value_4) = pointer_1[2];
            *(uint128 *)((char *)&scaled_system_originals[22] + value_4) = *(uint128 *)pointer_1;
            goto LABEL_11;
        }
        if (!arg_2)
            goto LABEL_11;
        if (arg_2 == 2) {
            pointer_2 = (uint32 *)*pointer_1;
        LABEL_9:
            *pointer_2 = *((uint32 *)pointer_1 + 2);
            goto LABEL_10;
        }
        pointer_2 = (uint32 *)*pointer_1;
        current_saved_float_value_count_2 = current_saved_float_value_count;
        amount_1 = *(float *)*pointer_1;
        value = compute_value_for_scale((uint32)value_2, AS(vec_f4, *(float *)&applied_system_scale));
        arg_2 = value_8;
        current_saved_float_value_count = current_saved_float_value_count_2;
        if (amount_1 == value)
            goto LABEL_9;
    LABEL_10:
        value_1 = value_9;
    LABEL_11:
        ++value_2;
        pointer_1 += 3;
    }
    saved_float_value_count = value_3;
    current_scaled_system_object = scaled_system_object;
    if (scaled_system_object != 0 && value_1 == 1) {
        if (arg_2 == 2) {
            scale_curve_values(scaled_system_object, 1.0 / *(float *)&applied_system_scale);
            redirect_array_pointers(current_scaled_system_object, &scaled_system_array_copy, &vehicles_data_2db6f0);
            value_5 = 0;
            atomic_or(buffer_1, 0);
            while (value_5 != 4) {
                value_6 = 0;
                if (!is_system_array_redirected)
                    value_6 = *(uint32 *)((char *)&scaled_system_originals[18] + 1 * value_5) |
                              (*(uint32 *)((char *)&scaled_system_originals[18] + 1 * value_5) << 16);
                *(uint32 *)(current_scaled_system_object + 4 * value_5 + 232) = value_6;
                atomic_or(buffer_1, 0);
                if (is_system_array_redirected)
                    value_7 = 0;
                else
                    value_7 = scaled_system_originals[value_5 + 10];
                *(uint64 *)(current_scaled_system_object + 4 * value_5 + 224) = value_7;
                queue_block_for_release(scaled_system_originals[value_5 + 14]);
                ++value_5;
            }
        } else {
            for (i = 0; !is_system_array_redirected && i <= 3; ++i)
                queue_block_for_release(scaled_system_originals[i + 10]);
        }
        for (j = 0x7FFFFFFFFFFFFFFCLL; j * 2; ++j) {
            scaled_system_originals[j + 18] = 0;
            scaled_system_originals[j + 14] = 0;
            *(uint32 *)((char *)&scaled_system_originals[20] + 1 * j) = 0;
        }
    }
    result = value_1;
    scaled_system_originals[value_1] = 0;
    return result;
}

// Applies the size factor to the copied data arrays.
int64 scale_copied_arrays(float amount_1) {
    int64 i, value_1, result;
    uint32 j;

    for (i = 0; i != 4; ++i) {
        for (j = 0; j < *((uint32 *)&scaled_system_originals[18] + i); ++j) {
            value_1 = j * vehicles_data_2451a0[2 * i];
            result = copy_and_scale_values(value_1 + scaled_system_originals[i + 10], scaled_system_originals[i + 14] + value_1,
                                           vehicles_data_2451a0[2 * i], vehicles_data_2451a0[2 * i + 1], amount_1);
        }
    }
    return result;
}

// Multiplies the values of a list of keyed points.
int64 scale_curve_values(int64 scaled_system_object_2, float amount_1) {
    int64 result, value_1, value_2;

    result = AT(uint64, scaled_system_object_2, 208);
    value_1 = 0;
    value_2 = 24LL * AT(uint16, scaled_system_object_2, 216);
    while (value_2 != value_1) {
        *(float *)(result + value_1 + 8) = amount_1 * *(float *)(result + value_1 + 8);
        value_1 += 24;
    }
    return result;
}

// Computes a new value by the rule of its field type.
float compute_value_for_scale(uint32 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    float result;
    int32 value_3;
    uint32 buffer_1[3];

    value_1 = 3LL * arg_1;
    value_2 = BYTE1(scaled_system_originals[value_1 + 24]);
    if (vehicles_int_2db74c) {
        vector_2 = (Vec128)0x3F800000u;
    } else {
        vector_2 = vector_1;
        vector_2.m128_i32[0] = sqrtf(vector_1.m128_f32[0]);
    }
    vector_3.m128_i32[0] = 1065353216;
    vector_3.m128_i32[1] = 1065353216;
    vector_3.m128_i32[2] = 1065353216;
    vector_3.m128_i32[3] = 1065353216;
    buffer_1[0] = vector_1.m128_i32[0];
    vector_4 = (Vec128)LOW32(scaled_system_originals[value_1 + 23]);
    vector_5 = (Vec128)HIGH32(scaled_system_originals[value_1 + 23]);
    *(float *)&buffer_1[1] = vector_1.m128_f32[0] * vector_2.m128_f32[0];
    buffer_1[2] = vector_2.m128_i32[0];
    vector_6 = vector_3;
    vector_6.m128_i32[3] = vector_1.m128_i32[0];
    vector_7 = vector_3;
    vector_7.m128_i32[3] = vector_2.m128_i32[0];
    vector_8 = v_divps(vector_3, v_mulps(v_mulps(vector_6, vector_6), vector_7));
    vector_9 = vector_1;
    vector_9.m128_i32[2] = vector_2.m128_i32[0];
    vector_10 = v_shufps(vector_9, vector_2, 34);
    vector_10.m128_f32[2] = vector_1.m128_f32[0] * (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]);
    vector_11 = v_divps(vector_8, vector_10);
    value_3 = vector_8.m128_i32[3];
    if (value_2 != 8)
        return vector_4.m128_f32[0] * *(float *)&buffer_1[value_2];
    vector_5.m128_f32[0] =
        (float)(vector_4.m128_f32[0] * vector_1.m128_f32[0]) - (float)(vector_5.m128_f32[0] * (float)(1.0 - vector_1.m128_f32[0]));
    LOW32(result) = v_blendvps(vector_5, vector_4, v_cmpltss(vector_4, (Vec128)0xC2C80000)).m128_u32[0];
    return result;
}

// Repoints pointers into an old array to the scaled copy.
int64 redirect_array_pointers(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_1;
    int value_2;
    uint64 value_3;
    uint64 *pointer_1;

    for (result = 0; result != 2; ++result) {
        value_1 = vehicles_data_240338[result];
        pointer_1 = *(uint64 **)(arg_1 + value_1);
        value_2 = *(uint16 *)(arg_1 + value_1 + 8);
        while (value_2-- != 0) {
            value_3 = *pointer_1 - *(uint64 *)(arg_2 + 8 * result);
            if (value_3 < *((uint32 *)&scaled_system_originals + result + 36) * (uint64)vehicles_data_2451a0[2 * result])
                *pointer_1 = *(uint64 *)(arg_3 + 8 * result) + value_3;
            pointer_1 = (uint64 *)((char *)pointer_1 + vehicles_data_240ae0[result]);
        }
    }
    return result;
}

// Puts a memory block into a list of eight to be freed.
uint64 *queue_block_for_release(int64 arg_1) {
    int64 value_1, value_3;
    bool value_2;
    uint64 *result;

    if (arg_1) {
        value_1 = 0;
        result = deferred_release_blocks;
        while (value_1 != 8) {
            value_2 = deferred_release_blocks[value_1] == 0;
            value_3 = ++value_1;
            if (value_2) {
                deferred_release_blocks[value_3 - 1] = arg_1;
                return result;
            }
        }
    }
    return result;
}

// Remembers floats and their field type before they are scaled.
int64 save_original_float_values(char arg_1, int *pointer_1, int arg_2, char arg_3, float amount_1) {
    int64 result, value_2;
    int value_1;

    result = (uint32)saved_float_value_count;
    while (arg_2-- != 0) {
        if ((uint32)result <= 0x1FF) {
            value_1 = *pointer_1;
            if (AS_FLOAT(*pointer_1 & 0x7FFFFFFF) < 100000.0) {
                value_2 = (uint32)result;
                result = (uint32)(result + 1);
                value_2 *= 24;
                *(int64 *)((char *)&scaled_system_originals + value_2 + 176) = (int64)pointer_1;
                *(uint32 *)((char *)&scaled_system_originals + value_2 + 184) = value_1;
                *(float *)((char *)&scaled_system_originals + value_2 + 188) = amount_1;
                *((uint8 *)&scaled_system_originals + value_2 + 193) = arg_3;
                saved_float_value_count = result;
                *((uint8 *)&scaled_system_originals + value_2 + 192) = arg_1;
            }
        }
        ++pointer_1;
    }
    return result;
}

// Copies a record and scales the fields marked in a mask.
int64 copy_and_scale_values(int64 arg_1, int64 arg_2, int arg_3, int arg_4, float amount_1) {
    int64 result, i;

    memmove(arg_2, arg_1, arg_3);
    result = (arg_3 / 4) & (uint32) ~((arg_3 / 4) >> 31);
    for (i = 0; result != i; ++i) {
        if (_bittest(&arg_4, i))
            *(float *)(arg_2 + 4 * i) = amount_1 * *(float *)(arg_2 + 4 * i);
    }
    return result;
}

// Divides and recombines a list of impulses by the size factors.
int64 scale_impulse_array(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, int arg_5) {
    int64 value_1, value_3, value_6, value_7, value_8, value_9, value_10, value_13, value_15, value_16, value_17, i, value_18, value_19;
    int64 value_20, value_21, value_22, value_23, value_25, value_26, value_27;
    uint64 value_2, value_4, value_14, value_24;
    int value_5, value_12;
    uint32 value_11, value_28;
    float buffer_1[192];

    value_1 = arg_2;
    value_2 = 0;
    LOW32(value_25) = arg_5;
    value_26 = arg_4;
    value_28 = arg_3;
    value_27 = arg_2;
    value_24 = arg_3 & (uint32) ~(arg_3 >> 31);
    while (value_2 != value_24) {
        value_3 = 0;
        value_4 = value_27 + 16 * value_2;
        while (value_3 != 4) {
            *(float *)(value_1 + 4 * value_3) = *(float *)(value_1 + 4 * value_3) / get_impulse_scale_factor(arg_1, value_3);
            ++value_3;
        }
        if (value_2 < 0xC0)
            buffer_1[value_2] = AT(float, value_4, 12);
        ++value_2;
        value_1 += 16;
    }
    value_5 = value_28;
    value_6 = ((int64 (*)())GAME_A7B5518)(arg_1, value_27, value_28, value_26, (uint32)value_25);
    value_7 = AT(uint64, arg_1, 352);
    value_23 = value_6;
    if (value_5 > 0 && value_7 != 0) {
        value_8 = AT(uint64, arg_1, 408);
        value_9 = 0;
        value_25 = value_7;
        value_21 = AT(uint64, value_8, 32);
        value_22 = AT(uint16, value_7, 340);
        while (value_9 != value_22) {
            value_10 = AT(uint64, value_7, 344);
            value_11 = 0;
            value_20 = value_9;
            value_18 = value_10;
            value_12 = *(int16 *)(value_10 + 24 * value_9 + 8);
            value_19 = 24 * value_9;
            while (AT(float, value_18, value_19) < 0.0 && value_11 < 2) {
                LOW32(value_26) = value_11;
                if (value_12 >= 0) {
                    value_13 = 112LL * (uint32)value_12;
                    value_14 = *(uint16 *)(value_21 + value_13 + 26);
                    value_24 = *(uint16 *)(value_21 + value_13 + 30);
                    while (value_14 < value_24 && value_14 < AT(uint16, value_7, 376)) {
                        value_15 = *(uint16 *)(AT(uint64, value_7, 368) + 2 * value_14);
                        if ((uint32)value_15 < 0xC0 && value_5 > (int)value_15) {
                            value_16 = (uint32)(16 * value_15);
                            if (*(float *)(value_27 + value_16 + 12) != buffer_1[value_15]) {
                                value_17 = value_27 + value_16;
                                for (i = 0; i != 4; ++i)
                                    *(float *)(value_17 + 4 * i) = *(float *)(value_17 + 4 * i) / get_impulse_scale_factor(arg_1, i);
                                value_5 = value_28;
                                buffer_1[value_15] = AT(float, value_17, 12);
                            }
                        }
                        value_7 = value_25;
                        ++value_14;
                    }
                }
                value_9 = value_20;
                value_11 = value_26 + 1;
                value_12 = value_20;
            }
            ++value_9;
        }
    }
    return value_23;
}

// Returns the resize record that owns a hooked object.
int64 get_scale_record_for_object(int64 arg_1) {
    int64 result;

    result = vehicle_scale_records;
    if (arg_1 != AT(uint64, vehicle_scale_records, 59104))
        return resized_vehicle;
    return result;
}

// Brings every recorded joint in line with the current size.
uint64 apply_scale_to_all_joints(int64 scale_record) {
    int64 value_1, scale_record_2, value_4, value_9, value_10, value_11, value_13, i, vehicle_wheel_entry, value_14, value_15, value_17,
        value_20, value_21;
    uint64 value_2, j, result, value_16, k;
    int value_3, value_19, value_22;
    uint32 value_5, value_6, value_7, value_18;
    bool value_8;
    int64 value_12;
    float amount_1;

    value_1 = scale_record + 80;
    scale_record_2 = scale_record;
    value_2 = 0;
    value_3 = 0;
    value_21 = scale_record + 80;
    while (1) {
        value_4 = AT(uint64, scale_record_2, 24);
        if (value_2 >= AT(uint16, value_4, 154))
            break;
        value_5 = AT(uint32, scale_record_2, 44);
        value_6 = value_2;
        value_7 = value_5;
        while (1) {
            value_8 = value_7-- != 0;
            if (!value_8 || value_6 >= value_5)
                break;
            value_9 = 248LL * value_6;
            value_10 = AT(uint64, value_1, value_9);
            if (value_10 == *(uint64 *)(AT(uint64, value_4, 112) + 8 * value_2)) {
                value_11 = value_1 + value_9;
                LOW32(value_12) = 0;
                amount_1 = AT(float, scale_record_2, 55372);
                if (AT(uint32, scale_record_2, 58416) == 3 && AT(uint8, value_11, 16) == 8) {
                    value_13 = AT(uint64, value_11, 8);
                    value_22 = value_3;
                    for (i = 0; i != 4; ++i) {
                        if (value_13 == ((int64 *)&scaled_suspension_data)[i + 15]) {
                            vehicle_wheel_entry = get_vehicle_wheel_entry((uint64 *)scale_record, i);
                            if (vehicle_wheel_entry) {
                                if (AT(float, vehicle_wheel_entry, 1164) == *((float *)&((int64 *)&scaled_suspension_data)[19] + i)) {
                                    scale_record_2 = scale_record;
                                    value_3 = value_22;
                                    value_12 = fabs(AT(float, value_10, 20) - (float)(amount_1 * AT(float, value_11, 20))) > 0.001;
                                    goto LABEL_18;
                                }
                            }
                        }
                    }
                    scale_record_2 = scale_record;
                    value_3 = value_22;
                    LOW32(value_12) = 0;
                }
            LABEL_18:
                value_3 |= apply_scale_to_joint((int64 *)value_11, value_12, amount_1, amount_1);
                detect_game_joint_changes(value_11, AT(uint64, scale_record_2, 24), value_2, AT(float, scale_record_2, 55372),
                                          AT(float, scale_record_2, 55372));
                value_1 = value_21;
                break;
            }
            value_6 = (value_6 + 1) % value_5;
        }
        ++value_2;
    }
    if (value_3) {
        refresh_fragment_group(value_4);
        value_1 = value_21;
    }
    value_14 = scale_record_2 + 48752;
    for (j = 0;; ++j) {
        result = AT(uint32, scale_record_2, 49712);
        if (j >= result)
            break;
        value_15 = *(uint64 *)(value_14 + 40 * j + 8);
        if (value_15) {
            value_16 = value_14 + 40 * j;
            if (AT(uint64, value_15, 256) == *(uint64 *)value_16) {
                value_17 = AT(uint64, value_16, 16);
                if (AT(uint64, value_15, 264) == value_17) {
                    value_18 = AT(uint16, value_17, 154);
                    if (AT(uint32, value_16, 28) == value_18) {
                        value_19 = 0;
                        for (k = 0; k < value_18; ++k) {
                            value_20 = (uint32)(k + AT(uint32, value_16, 24));
                            if (*(uint64 *)(*(uint64 *)(AT(uint64, value_16, 16) + 112LL) + 8 * k) ==
                                *(uint64 *)(value_1 + 248 * value_20)) {
                                value_19 |= apply_scale_to_joint((int64 *)(value_1 + 248 * value_20), 0, AT(float, scale_record_2, 55372),
                                                                 AT(float, scale_record_2, 55372));
                                value_1 = value_21;
                                value_18 = AT(uint32, value_16, 28);
                            }
                        }
                        value_14 = scale_record_2 + 48752;
                        if (value_19) {
                            refresh_fragment_group(AT(uint64, value_16, 16));
                            value_1 = value_21;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Returns the power of the size that applies to one component.
float get_impulse_scale_factor(int64 arg_1, int arg_2) {
    float amount_1, result, amount_2;

    amount_1 = AT(float, arg_1, 108) + 1.0;
    result = amount_1 * (float)(amount_1 * amount_1);
    if (arg_2 != 3) {
        amount_2 = maxf(amount_1, 0.2);
        return (float)(amount_1 * (float)(amount_1 * result)) / (float)(amount_2 * amount_2);
    }
    return result;
}

// Probably: tells whether a vehicle of kind 3 has no parts or very low ones.
int64 is_resized_boat_low(int64 arg_1) {
    int64 result;

    result = 0;
    if (AT(uint32, arg_1, 58416) == 3)
        return !AT(uint32, arg_1, 48) || AT(float, arg_1, 47716) < 0.1;
    return result;
}

// Probably: records the player vehicle for a pending refresh.
int64 sync_player_vehicle_scale_state(uint64 *pointer_1) {
    int64 current_resized_vehicle, value_1, result;
    int value_2;

    current_resized_vehicle = resized_vehicle;
    value_1 = *(uint64 *)resized_vehicle;
    if (*(uint64 *)resized_vehicle) {
        result = get_entity_from_handle(pointer_1);
        if (value_1 == result) {
            value_2 = AT(uint32, current_resized_vehicle, 58420);
            result = end_vehicle_resizing(current_resized_vehicle);
            if (value_2 != 100) {
                AT(uint32, current_resized_vehicle, 58428) = value_2;
                AT(uint32, current_resized_vehicle, 58432) = 90;
                AT(uint64, current_resized_vehicle, 56) = *pointer_1;
                result = pointer_1[1];
                AT(uint64, current_resized_vehicle, 64) = result;
            }
        }
    }
    return result;
}

// Returns the stored size percent of the player's vehicle, else 100.
int64 get_vehicle_scale_percent(int64 entity) {
    int64 result;

    result = 100;
    if (entity) {
        if (*(uint64 *)resized_vehicle == entity)
            return AT(uint32, resized_vehicle, 58420);
    }
    return result;
}

// Stores a vehicle handle and requested size.
void set_vehicle_scale_request(int128 *tracked_entity_slot, int arg_1) {
    block_2d8fa0 = *tracked_entity_slot;
    int_2d8fb0 = arg_1;
}

// Remembers the original of a value the menu overrides and reports when to restore it.
float track_scaled_value_original(int64 arg_1, float amount_1, float amount_2) {
    float amount_3, result;

    amount_3 = AT(float, arg_1, 16);
    if (amount_3 != 0.0) {
        if (amount_1 != amount_3) {
            *(uint64 *)arg_1 = 0;
            AT(uint32, arg_1, 16) = 0;
            return -1.0;
        }
        if (amount_2 >= 1.0) {
            *(uint64 *)arg_1 = 0;
            AT(uint32, arg_1, 16) = 0;
            return AT(float, arg_1, 12);
        }
        if (amount_2 == amount_3)
            return -1.0;
        goto LABEL_9;
    }
    result = -1.0;
    if (amount_1 != amount_2 && amount_1 <= 1.0 && amount_2 < 1.0) {
        AT(float, arg_1, 12) = amount_1;
    LABEL_9:
        result = amount_2;
        AT(float, arg_1, 16) = amount_2;
    }
    return result;
}

// Sets a vehicle's crumple scale and logs old and new values.
int64 set_vehicle_crumple_scale(int64 arg_1, float amount_1, float amount_2) {
    int128 wide_1;
    float amount_3, amount_4;

    amount_4 = amount_1;
    amount_3 = amount_2;
    wide_1 = 0u;
    get_entity_script_handle(arg_1, &wide_1);
    if (wide_1 != 0)
        call_native_int(NATIVE_SET_VEHICLE_DEFORMATION_SCALE, &wide_1, 3, LOW32(amount_4), 0, 0);
    return write_log_line("crumple: car %x scale %d -> %d (x100)", AT(uint32, arg_1, 156), (int)(float)(100.0 * amount_3),
                          (int)(float)(100.0 * amount_4));
}

// ============================================================================
//  Finding Vehicles
// ============================================================================

// Probably: hands a held vehicle back to the game if one is stored.
int64 release_held_vehicle(void) {
    int64 result;

    if (int_2df70c)
        result = release_vehicle_to_game(&block_2df6f0);
    int_2df70c = 0;
    return result;
}

// Refuses a vehicle preset change that would remove a tow bar in use.
int64 block_tow_bar_change(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 vehicle_model_info;
    uint8 *text;
    uint8 buffer_1[32];
    uint128 buffer_2[3];

    value_1 = 0;
    if ((*(uint64 *)0x9200000834) < 0) {
        if (arg_1 != NATIVE_APPLY_VEHICLE_PRESET_BY_HASH) {
            vehicle_model_info = find_vehicle_model_info(AT(uint32, arg_2, 16));
            if (arg_1 == NATIVE_ADD_MOD_ITEM_TO_VEHICLE) {
                if ((uint32)get_model_info_type_hash(vehicle_model_info) != -1923051535)
                    return value_1;
            } else if (arg_1 == NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE &&
                       (!vehicle_model_info || (AT(uint8, vehicle_model_info, 102) & 8) == 0)) {
                return value_1;
            }
        }
        buffer_2[0] = *(uint128 *)arg_2;
        memset(buffer_1, 0, sizeof(buffer_1));
        call_native_guarded(NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER, buffer_2, 2u, buffer_1);
        value_1 = 0;
        if ((buffer_1[0] & 1) != 0) {
            value_1 = 1;
            if (menu_frame_counter - vehicles_int_2d3b8c >= 0) {
                vehicles_int_2d3b8c = menu_frame_counter + 150;
                text = translate_text("The tow bar stays while a trailer hangs on it: unhook it first");
                set_game_text_translated(text);
            }
        }
    }
    return value_1;
}

// Returns the pool handle that stays unique for a vehicle.
int64 get_vehicle_pool_handle(int64 arg_1) {
    uint32 buffer_1[3];

    buffer_1[0] = 0;
    if (is_live_vehicle_pointer(arg_1, buffer_1))
        return buffer_1[0] & 0xFFFE0000 | AT(uint32, arg_1, 156) & 0x1FFFF;
    else
        return 0;
}

// Checks that a pointer is a vehicle in the vehicle pool.
int64 is_live_vehicle_pointer(int64 arg_1, int64 text) {
    return (uint32)get_pool_handle_of_pointer(GAME_DC27180, arg_1, (uint32 *)text) && AT(uint8, arg_1, 48) == 2;
}

// Checks that an entity is a live vehicle with a valid model.
int64 is_entity_vehicle(int64 entity) {
    int64 value_1;

    LOW32(value_1) = 0;
    if (entity && AT(uint8, entity, 48) == 2 && (uint32)is_valid_pointer(AT(uint64, entity, 56)))
        return game_422430(AT(uint32, entity, 156)) != 0;
    return (uint32)value_1;
}

// Returns the live vehicle in a pool slot.
int64 get_vehicle_by_pool_index(uint32 arg_1) {
    int64 game_global_pointer, value_1, result;
    uint64 value_2;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if ((~(uint32)get_vehicle_slot_handle(arg_1) & 0x1FFFF) != 0)
        return 0;
    value_1 = *(uint64 *)game_global_pointer;
    if (!*(uint64 *)game_global_pointer)
        return 0;
    value_2 = arg_1 * (uint64)AT(uint32, game_global_pointer, 8);
    result = 0;
    if (*(uint8 *)(value_1 + value_2 + 48) == 2)
        return value_1 + value_2;
    return result;
}

// Returns the handle word of a vehicle pool slot.
int64 get_vehicle_slot_handle(uint32 arg_1) {
    int64 game_global_pointer, value_2;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    value_1 = 0;
    if (game_global_pointer) {
        value_2 = AT(uint64, game_global_pointer, 32);
        if (value_2) {
            if (arg_1 < (uint32)get_vehicle_pool_size())
                return *(uint32 *)(value_2 + 4LL * arg_1);
        }
    }
    return value_1;
}

// Probably: tells whether an entity carries 17 or more attached objects of type 4.
int64 has_many_type_four_children(int64 arg_1) {
    int64 value_1, value_3, value_4;
    uint32 value_2;
    int i;
    bool value_5;

    value_1 = game_417710(AT(uint32, arg_1, 156));
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 24);
    else
        value_3 = 0;
    for (i = -64; (uint32)is_valid_pointer(value_3); ++i) {
        if (!i)
            break;
        value_4 = game_417710(AT(uint32, value_3, 156));
        if (!(uint32)is_valid_pointer(value_4) || AT(uint64, value_4, 16) != arg_1)
            break;
        value_5 = AT(uint8, value_3, 48) == 4;
        value_3 = AT(uint64, value_4, 32);
        value_2 += value_5;
    }
    return value_2 >= 0x11;
}

// Probably: returns a distance for a mode, unlimited for mode 3.
float get_distance_limit_for_mode(int arg_1) {
    int64 value_1;

    value_1 = 0;
    if (arg_1 == 3)
        return 1000000000.0;
    LOW8(value_1) = arg_1 == 4;
    return vehicles_data_243288[value_1];
}

// Looks up a vehicle's model in a table and returns its kind from 1 to 4.
int64 get_vehicle_kind(int64 entity) {
    int64 value_1, result, value_2, i;
    char value_3;
    char *text_1;

    value_1 = AT(uint64, entity, 32);
    result = 0;
    if (value_1) {
        value_2 = AT(uint64, value_1, 96);
        if (value_2) {
            text_1 = (char *)&data_2668f0;
            result = 0;
            for (i = 0;; --i) {
                if (i == -327)
                    return result;
                if (*(uint64 *)text_1 == value_2)
                    break;
                text_1 += 16;
            }
            value_3 = text_1[13];
            if ((value_3 & 4) != 0)
                return 3;
            if ((value_3 & 8) == 0) {
                if ((value_3 & 3) == 0)
                    return (uint32)((uint32)(-159 - i) < 0x1B) + 1;
                return result;
            }
            return 4;
        }
    }
    return result;
}

// Checks that a resized vehicle's physics objects still belong together.
int64 is_vehicle_physics_intact(uint64 *scale_record) {
    uint32 value_1;
    int128 wide_1;
    int64 value_2;
    uint16 value_3;

    value_1 = 0;
    *(uint64 *)&wide_1 = *(uint64 *)(*scale_record + 56LL);
    if (JOIN128(wide_1, *(uint64 *)(scale_record[1] + 72LL)) == *(uint128 *)scale_record) {
        *((uint64 *)&wide_1 + 1) = scale_record[2];
        if (JOIN128(*(uint64 *)(scale_record[1] + 352LL), *(uint64 *)(*((uint64 *)&wide_1 + 1) + 256LL)) == wide_1) {
            value_2 = scale_record[3];
            if (*(uint64 *)(*((uint64 *)&wide_1 + 1) + 264LL) == value_2) {
                if ((uint32)is_valid_pointer(AT(uint64, value_2, 112))) {
                    if ((uint32)is_valid_pointer(AT(uint64, value_2, 120))) {
                        if ((uint32)is_valid_pointer(AT(uint64, value_2, 128))) {
                            value_3 = AT(uint16, value_2, 154);
                            if (value_3 <= AT(uint16, value_2, 152))
                                return value_3 < 0xC1u;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Calls a method on the vehicle's physics object.
int64 refresh_vehicle_physics(int64 scale_record) {
    return (*(int64(**)(uint64))(**(uint64 **)(scale_record + 8) + 136LL))(AT(uint64, scale_record, 8));
}

// Lets go of one carried entity and undoes its protection.
int64 release_carried_entity(int64 arg_1) {
    int64 result;

    result = release_entity_scale_slots(*(uint64 *)arg_1);
    if (AT(uint32, arg_1, 24)) {
        result = get_entity_from_handle((uint64 *)(arg_1 + 8));
        if (result == *(uint64 *)arg_1)
            result = call_native_int(NATIVE_SET_ENTITY_COLLISION, (int128 *)(arg_1 + 8), 5, 1, 1, 0);
    }
    *(uint64 *)arg_1 = 0;
    return result;
}

// Probably: flags a vehicle for removal if two natives say it is free.
int64 release_vehicle_to_game(int64 tracked_entity_slot) {
    int64 entity, result;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    result = is_entity_vehicle(entity);
    if ((uint32)result) {
        result = call_native_int(NATIVE_GET_ENTITY_ALPHA, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
        if (!(uint32)result) {
            result = call_native_int(NATIVE_RESET_ENTITY_ALPHA, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
            _InterlockedOr8((volatile signed char *)(entity + 148), 0x80u);
            AT(uint8, entity, 144) = -1;
        }
    }
    return result;
}

// Searches the vehicle pool for the closest fitting vehicle.
int64 find_nearest_vehicle(float *pointer_1, uint64 *pointer_2, uint32 arg_1, uint32 *pointer_3, int64 arg_2, int arg_3, float amount_1) {
    int64 game_global_pointer, entity, value_1, value_2, value_3, value_4, value_5, value_7, text, value_8, value_9, value_12;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int value_6, free_vehicle_seat, value_11;
    uint32 value_10;
    float *pointer_4;
    uint32 *pointer_5;
    uint64 *pointer_6;

    pointer_4 = pointer_1;
    amount_7 = amount_1;
    value_12 = arg_2;
    value_10 = arg_1;
    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if (!game_global_pointer)
        return 0;
    entity = *(uint64 *)game_global_pointer;
    value_1 = AT(uint64, game_global_pointer, 32);
    if (*(uint64 *)game_global_pointer == 0 || value_1 == 0)
        return 0;
    pointer_5 = pointer_3;
    value_11 = arg_3;
    value_2 = AT(uint32, game_global_pointer, 8);
    value_3 = AT(uint32, game_global_pointer, 12);
    value_4 = value_12;
    pointer_6 = pointer_2;
    value_5 = 0;
    value_9 = 0;
    value_8 = value_2;
    amount_2 = amount_7 * amount_7;
    amount_7 = 9.9999998e17;
    amount_5 = amount_2;
    while (value_3 != value_5) {
        if ((~*(uint32 *)(value_1 + 4 * value_5) & 0x1FFFF) == 0 && entity != value_4 && AT(uint8, entity, 48) == 2) {
            get_entity_coords_2d(entity, (float *)&text);
            amount_3 = (float)((float)(*(float *)&text - *pointer_4) * (float)(*(float *)&text - *pointer_4)) +
                       (float)((float)(*((float *)&text + 1) - pointer_4[1]) * (float)(*((float *)&text + 1) - pointer_4[1]));
            if (amount_3 < amount_7 && amount_5 <= amount_3) {
                value_6 = value_11;
                amount_6 = (float)((float)(*(float *)&text - *pointer_4) * (float)(*(float *)&text - *pointer_4)) +
                           (float)((float)(*((float *)&text + 1) - pointer_4[1]) * (float)(*((float *)&text + 1) - pointer_4[1]));
                value_7 = text;
                if (value_11 && (uint32)get_vehicle_kind(entity) != value_6) {
                    value_4 = value_12;
                } else {
                    free_vehicle_seat = find_free_vehicle_seat(entity, value_10, 1);
                    value_4 = value_12;
                    if (free_vehicle_seat != -99) {
                        amount_4 = amount_6;
                        value_9 = entity;
                        *pointer_6 = value_7;
                        amount_7 = amount_4;
                        *pointer_5 = free_vehicle_seat;
                    }
                }
            }
            value_2 = value_8;
        }
        ++value_5;
        entity += value_2;
    }
    return value_9;
}

// Checks that a recorded vehicle is still the same model.
int64 is_recorded_vehicle_valid(int64 arg_1) {
    return is_vehicle_of_model(AT(uint64, arg_1, 32), AT(uint32, arg_1, 24));
}

// Finds a pool vehicle close to a position.
int64 find_vehicle_at_position(float *pointer_1) {
    int64 game_global_pointer, value_1, value_2, value_3, value_4, value_5, game_global_pointer_2;
    float amount_1, amount_2, amount_3;

    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    if (game_global_pointer) {
        value_1 = AT(uint64, game_global_pointer, 32);
        if (value_1) {
            value_2 = AT(uint32, game_global_pointer, 12);
            value_3 = 0;
            game_global_pointer_2 = game_global_pointer;
            while (value_2 != value_3) {
                if ((~*(uint32 *)(value_1 + 4 * value_3) & 0x1FFFF) == 0) {
                    value_4 = *(uint64 *)game_global_pointer + value_3 * AT(uint32, game_global_pointer, 8);
                    if (AT(uint8, value_4, 48) == 2) {
                        value_5 = *(uint64 *)game_global_pointer + value_3 * AT(uint32, game_global_pointer, 8);
                        amount_3 = AT(float, value_4, 120) - pointer_1[2];
                        get_entity_coords_2d(value_5, &amount_1);
                        game_global_pointer = game_global_pointer_2;
                        if ((float)((float)(amount_3 * amount_3) +
                                    (float)((float)((float)(amount_1 - *pointer_1) * (float)(amount_1 - *pointer_1)) +
                                            (float)((float)(amount_2 - pointer_1[1]) * (float)(amount_2 - pointer_1[1])))) < 1.0)
                            return value_4;
                    }
                }
                ++value_3;
            }
        }
    }
    return 0;
}

// Finds a handle in the list of up to 64 picked entities.
int64 find_picked_vehicle_index(uint64 *pointer_1) {
    uint64 value_1;
    int64 result;
    uint64 *pointer_2;

    value_1 = 0;
    pointer_2 = (uint64 *)(picked_entity_list + 8);
    result = -1;
    while ((int64)value_1 < picked_entity_count && value_1 <= 0x3F) {
        if (*(pointer_2 - 1) == *pointer_1 && *pointer_2 == pointer_1[1])
            return (uint32)value_1;
        ++value_1;
        pointer_2 += 2;
    }
    return result;
}

// Adds a handle to the picked list or removes it.
int64 toggle_picked_entity(uint64 *pointer_1) {
    int64 result, value_1, current_picked_entity_list, value_2;

    result = find_picked_vehicle_index(pointer_1);
    if ((int)result >= 0) {
        value_1 = picked_entity_count - 1LL;
        result = 16LL * (uint32)result;
        AT(uint128, picked_entity_list, result) = *(uint128 *)(picked_entity_list + 16 * value_1);
    LABEL_5:
        picked_entity_count = value_1;
        goto LABEL_6;
    }
    if (picked_entity_count <= 63) {
        current_picked_entity_list = picked_entity_list;
        LOW32(value_1) = picked_entity_count + 1;
        value_2 = 16LL * picked_entity_count;
        AT(uint64, picked_entity_list, value_2) = *pointer_1;
        result = pointer_1[1];
        *(uint64 *)(current_picked_entity_list + value_2 + 8) = result;
        goto LABEL_5;
    }
LABEL_6:
    ++game_native_call_count;
    return result;
}

// Probably: returns a game value for the entity behind a handle.
int64 get_vehicle_game_value(int64 job_entity) {
    int64 entity;

    entity = get_entity_from_handle((uint64 *)job_entity);
    if (entity)
        return game_2B626B0(AT(uint32, entity, 156));
    else
        return 0;
}

// Copies the valid handles of nearby vehicles from one of two scan lists.
int64 get_nearby_vehicle_handles(int64 job_entity) {
    int value_1, current_nearby_vehicle_filter;
    int64 value_2, value_3, value_5;
    uint32 value_4;
    int *current_picked_vehicle_count;
    uint64 *pointer_1;

    current_picked_vehicle_count = &picked_vehicle_count;
    current_nearby_vehicle_filter = nearby_vehicle_filter;
    if (!nearby_vehicle_filter)
        current_picked_vehicle_count = &nearby_vehicle_count;
    value_1 = *current_picked_vehicle_count & ~(*current_picked_vehicle_count >> 31);
    value_2 = 64;
    if (value_1 < 64)
        value_2 = (uint32)value_1;
    value_3 = 0;
    value_4 = 0;
    while (value_3 != value_2) {
        pointer_1 = (uint64 *)(picked_vehicle_handles + 16 * value_3);
        if (current_nearby_vehicle_filter)
            pointer_1 = (uint64 *)(nearby_vehicle_list + 24 * value_3);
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

// Finds a handle in the nearby vehicle list.
int64 find_nearby_vehicle_index(uint64 *pointer_1) {
    uint64 value_1;
    int64 result;
    uint64 *pointer_2;

    value_1 = 0;
    pointer_2 = (uint64 *)(picked_vehicle_handles + 8);
    result = -1;
    while ((int64)value_1 < nearby_vehicle_count && value_1 <= 0x3F) {
        if (*(pointer_2 - 1) == *pointer_1 && *pointer_2 == pointer_1[1])
            return (uint32)value_1;
        ++value_1;
        pointer_2 += 2;
    }
    return result;
}

// Runs one of several repair, damage or state actions on a vehicle.
uint64 apply_vehicle_action(int64 *pointer_1, int arg_1, int arg_2) {
    int64 value_1, value_2, value_3, entity, entity_2, value_4, i, value_6, entity_3, value_7, value_8, value_10, value_11, text;
    int64 value_12, value_13;
    uint64 result, value_9;
    double atan2_approx_2;
    uint32 value_5;
    int128 wide_1;
    float amount_1;
    Vec256 vector_1;
    int value_14;
    int64 *pointer_2;
    int128 buffer_1[3];
    float buffer_2[2];
    uint64 buffer_3[2];
    uint64 buffer_4[2];

    if (arg_1 != 1) {
        value_1 = *pointer_1;
        text = *pointer_1;
        value_2 = pointer_1[1];
        memset(&vector_1, 0, sizeof(vector_1));
        value_12 = value_2;
        value_13 = 1065353216;
        if (arg_1 == 5) {
            pointer_2 = &text;
            value_13 = 0;
        } else {
            if (arg_1 != 3)
                goto LABEL_6;
            pointer_2 = &text;
        }
        value_3 = NATIVE_SET_PETROL_LEVEL_FRACTION;
        return call_native_guarded(value_3, pointer_2, 3u, &vector_1);
    }
    sync_player_vehicle_scale_state(pointer_1);
    value_1 = *pointer_1;
    text = *pointer_1;
    value_2 = pointer_1[1];
    memset(&vector_1, 0, sizeof(vector_1));
    value_12 = value_2;
    value_13 = 1065353216;
LABEL_6:
    buffer_4[0] = value_1;
    buffer_4[1] = value_2;
    value_9 = 0;
    value_10 = 1;
    buffer_3[0] = value_1;
    buffer_3[1] = value_2;
    value_11 = 0;
    value_8 = 0;
    if (arg_2)
        call_native_guarded(NATIVE_SET_ENTITY_INVINCIBLE, buffer_3, 3u, &vector_1);
    result = (uint32)(arg_1 - 4);
    switch (arg_1) {
    case 4:
        goto LABEL_23;
    case 6:
        result = call_vehicle_damage_native((int128 *)pointer_1, 0x85BE39BE);
        goto LABEL_35;
    case 7:
        goto LABEL_18;
    case 8:
        goto LABEL_14;
    case 9:
        entity = get_entity_from_handle(pointer_1);
        if (entity) {
            entity_2 = entity;
            atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_FLOAT(AT(uint32, entity, 80) ^ 0x80000000)),
                                                     AS(vec_f4, AS_DOUBLE((uint64)AT(uint32, entity, 84)))));
            value_14 = LOW32(atan2_approx_2);
            value_7 = 0;
            amount_1 = *(float *)&atan2_approx_2 * 57.29578;
            buffer_1[0] = *(uint128 *)pointer_1;
            get_entity_coords_2d(entity_2, buffer_2);
            set_entity_position(buffer_1, buffer_2[0], buffer_2[1], AT(float, entity_2, 120) + 1.0, *(float *)&value_14);
            set_entity_rotation_radians((int128 *)pointer_1, (float *)&value_7);
        }
    LABEL_14:
        value_4 = NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY;
        buffer_1[0] = *(uint128 *)pointer_1;
        buffer_1[1] = 1u;
        buffer_1[2] = 0u;
        if (arg_1 == 8)
            value_4 = NATIVE_EXPLODE_VEHICLE;
        result = call_native_guarded(value_4, buffer_1, (uint32)(arg_1 == 8) + 5, &vector_1);
        if (arg_1 == 4) {
        LABEL_23:
            value_13 = 0;
        } else {
            if (arg_1 == 7) {
            LABEL_18:
                for (i = 0; i != 4; ++i) {
                    wide_1 = vehicles_block_242340;
                    result = call_vehicle_damage_native((int128 *)pointer_1, *((uint32 *)&wide_1 + i));
                }
            }
        LABEL_21:
            if (arg_1 > 4)
                goto LABEL_35;
        }
        result = call_native_guarded(NATIVE_SET_VEHICLE_ENGINE_HEALTH, &text, 3u, &vector_1);
        if (arg_1 == 1) {
            value_14 = arg_2;
            call_native_guarded(NATIVE_SET_VEHICLE_BODY_HEALTH, &text, 3u, &vector_1);
            call_native_guarded(NATIVE_SET_VEHICLE_PETROL_TANK_HEALTH, &text, 3u, &vector_1);
            for (result = 0;; result = value_9 + 1) {
                value_9 = result;
                if (result > 7)
                    break;
                call_native_guarded(NATIVE_SET_VEHICLE_TYRE_FIXED, buffer_4, 3u, &vector_1);
            }
            value_9 = 0;
            arg_2 = value_14;
        }
        if (arg_1 <= 2) {
            result = call_native_guarded(NATIVE_SET_VEHICLE_UNDRIVEABLE, buffer_4, 3u, &vector_1);
            if (arg_1 == 1) {
                value_5 = 2;
                value_6 = NATIVE_SET_VEHICLE_FIXED;
            } else {
                if (arg_1 != 2)
                    goto LABEL_35;
                entity_3 = get_entity_from_handle(pointer_1);
                reset_vehicle_visual_damage(entity_3);
                value_9 = 1;
                value_5 = 5;
                value_6 = NATIVE_SET_VEHICLE_ENGINE_ON;
            }
            result = call_native_guarded(value_6, buffer_4, value_5, &vector_1);
        }
    LABEL_35:
        if (!arg_2)
            return result;
        pointer_2 = buffer_3;
        value_8 = 1;
        value_3 = NATIVE_SET_ENTITY_INVINCIBLE;
        break;
    default:
        goto LABEL_21;
    }
    return call_native_guarded(value_3, pointer_2, 3u, &vector_1);
}

// Clears pending requests that match a vehicle or an id.
int64 clear_pending_vehicle_request(int64 text, int arg_1) {
    int64 i, result;

    if (arg_1 && arg_1 == int_2e3530) {
        int_2e3530 = 0;
    } else {
        for (i = 0; i != 128; i += 32) {
            result = is_same_entity_handle((char *)&pending_vehicle_requests + i, (uint64 *)text);
            if ((uint32)result)
                *(uint32 *)((char *)&pending_vehicle_requests + i + 16) = 0;
        }
    }
    return result;
}

// Counts entries of type 16 in a vehicle part list.
int64 count_slots_of_type_sixteen(int64 arg_1) {
    int64 value_1, result;
    uint64 value_2, value_3;
    int value_4;

    value_1 = AT(uint64, arg_1, 80);
    value_2 = AT(uint32, arg_1, 72);
    value_3 = AT(uint8, arg_1, 113);
    result = 0;
    while (value_1 && (uint32)value_2 <= 0xFF && value_3 < value_2) {
        value_4 = *(uint32 *)(value_1 + 4 * value_3++) == 16;
        result = (uint32)(value_4 + result);
    }
    return result;
}

// Finds which option of a mod group is fitted on a vehicle.
int64 find_current_group_choice(uint8 *mod_group_info, int64 vehicle_model_info) {
    int64 vehicle_model_info_2, value_1, value_3, value_4, value_6, value_9, value_10, value_11, value_12, value_13;
    uint64 value_2;
    int value_5, is_valid;
    uint32 value_7, value_8;

    vehicle_model_info_2 = vehicle_model_info;
    if (mod_group_info && (uint32)is_valid_pointer(vehicle_model_info))
        value_1 = AT(uint64, vehicle_model_info, 48);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint8, vehicle_model_info, 112);
    else
        value_2 = 64;
    value_12 = value_1;
    value_13 = vehicles_long_2e35d0;
    while (value_2 <= 0x3F && value_2 < AT(uint32, vehicle_model_info_2, 44)) {
        value_3 = *(uint64 *)(value_1 + 8 * value_2);
        if ((uint32)is_valid_pointer(value_3))
            value_4 = AT(uint64, value_3, 16);
        else
            value_4 = 0;
        if ((uint32)is_valid_pointer(value_4) && *(uint64 *)value_4 == GAME_A51AE08) {
            value_5 = AT(uint32, value_4, 12);
            if (mod_group_info[6] == 2) {
                value_6 = value_13 ? AT(uint64, value_13, 16) : 0LL;
                is_valid = is_valid_pointer(value_6);
                value_7 = 0;
                value_8 = 0;
                if (!is_valid || (value_8 = 16 * AT(uint32, value_13, 8), value_8 <= 0x400)) {
                    while (value_8 != value_7) {
                        value_9 = value_6 + 144 * (value_7 >> 4);
                        if (*(char *)((value_7 & 0xF) + value_9) >= 0 && *(uint32 *)(value_9 + 8LL * (value_7 & 0xF) + 16) == value_5) {
                            value_5 = *(uint32 *)(value_9 + 16 + 8LL * (value_7 & 0xF) + 4);
                            break;
                        }
                        ++value_7;
                    }
                }
            }
            value_10 = 0;
            while (mod_group_info[5] != (uint32)value_10) {
                value_11 = value_10 + mod_group_info[4];
                ++value_10;
                if (vehicles_data_2722b0[value_11] == value_5)
                    return (uint32)value_10;
            }
        }
        vehicle_model_info_2 = vehicle_model_info;
        value_1 = value_12;
        ++value_2;
    }
    return 0;
}

// Returns a per-type data entry for a vehicle.
int64 get_vehicle_type_data(int64 entity) {
    int64 value_1, value_2;

    value_1 = game_9E7D50(AT(uint32, entity, 156));
    if (value_1 && (value_2 = AT(char, value_1, 16), value_2 >= 0))
        return read_game_global_pointer(8 * value_2 + GAME_D17DC98);
    else
        return 0;
}

// Tells whether an entity is a vehicle of the ordinary car classes.
int64 is_automobile_entity(int64 *pointer_1) {
    int64 value_1;
    int is_valid;
    int64 result;

    value_1 = *pointer_1;
    is_valid = is_valid_pointer(*pointer_1);
    result = 0;
    if (is_valid) {
        if (AT(uint64, value_1, 376) == GAME_CODE_57CB90)
            return *((uint8 *)pointer_1 + 250) < 0xCu;
    }
    return result;
}

// Probably: calls five vehicle toggle natives from one on or off value.
int64 set_vehicle_lock_natives(int64 tracked_entity_slot, uint32 arg_1) {
    int64 value_1;

    value_1 = arg_1 ^ 1;
    call_native_int(NATIVE_SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
    call_native_int(NATIVE_SET_VEHICLE_STRONG, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0);
    call_native_int(NATIVE_SET_VEHICLE_CAN_BREAK, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
    call_native_int(NATIVE_SET_VEHICLE_HAS_UNBREAKABLE_LIGHTS, (int128 *)tracked_entity_slot, 3, arg_1, 0, 0);
    return call_native_int(NATIVE_SET_VEHICLE_WHEELS_CAN_BREAK, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
}

// Calls a native on a stored entity if present and clears it.
int64 release_stored_vehicle_handle(void) {
    int64 result, value_1;
    Vec256 vector_1;
    int128 current_stored_vehicle_handle;

    current_stored_vehicle_handle = stored_vehicle_handle;
    value_1 = 1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle(&stored_vehicle_handle);
    if (result)
        result = call_native_guarded(NATIVE_SET_VEHICLE_GRAVITY, &current_stored_vehicle_handle, 3u, &vector_1);
    stored_vehicle_handle = 0u;
    return result;
}

// Calls a native to set one float on a vehicle.
int64 set_vehicle_float_setting(int128 *pointer_1, float amount_1) {
    int64 result;
    Vec256 vector_1;
    int128 wide_1;
    float amount_2, amount_3;
    int value_1;

    amount_3 = amount_1;
    wide_1 = *pointer_1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle(pointer_1);
    if (result) {
        amount_2 = amount_3;
        value_1 = 0;
        return call_native_guarded(NATIVE_MODIFY_VEHICLE_TOP_SPEED, &wide_1, 3u, &vector_1);
    }
    return result;
}

// Checks a type number against a fixed set of values.
int64 is_value_in_set(int arg_1) {
    return ((uint32)(arg_1 - 2) < 9) & (0x143u >> (arg_1 - 2)) | (arg_1 == 20);
}

// Shows a message followed by the car's name or "this car".
int64 notify_with_vehicle_name(int64 text, uint32 arg_1) {
    uint8 *text_2;
    uint8 *append_string_2;
    char *vehicle_display_name;
    uint8 *append_string_3;
    uint8 buffer_1[112];

    text_2 = translate_text((uint8 *)text);
    append_string_2 = append_string(buffer_1, text_2);
    vehicle_display_name = get_vehicle_display_name(arg_1);
    append_string_3 = append_string(append_string_2, " ");
    if (!vehicle_display_name || !*vehicle_display_name)
        vehicle_display_name = translate_text("this car");
    append_string(append_string_3, vehicle_display_name);
    return set_game_text_translated(buffer_1);
}

// Returns the player's last or current vehicle and checks it is valid.
int64 get_current_or_last_vehicle(int arg_1, uint128 *pointer_1) {
    int64 entity;
    int128 job_entity[3];

    job_entity[1] = 0u;
    *pointer_1 = 0u;
    if (arg_1) {
        call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)pointer_1);
    } else {
        get_player_ped(job_entity);
        get_ped_vehicle(job_entity, pointer_1);
    }
    entity = get_entity_from_handle(pointer_1);
    return is_entity_vehicle(entity);
}

// Saves two floats and forces them to 1, or restores the saved ones.
int64 override_value_pair(int64 arg_1, int arg_2) {
    int64 result;
    float amount_1;
    int value_1;

    for (result = 0; result != 2; ++result) {
        amount_1 = *(float *)(arg_1 + 4 * result);
        if (arg_2) {
            *((float *)&long_2f5490 + result + 14) = amount_1;
            value_1 = 1065353216;
        } else {
            if (amount_1 != 1.0)
                continue;
            value_1 = *((uint32 *)&long_2f5490 + result + 14);
        }
        *(uint32 *)(arg_1 + 4 * result) = value_1;
    }
    return result;
}

// Returns one 240 byte entry of an array owned by the object.
int64 get_vehicle_array_entry(int64 arg_1, int arg_2) {
    int value_1;
    int64 value_2, result;

    value_1 = 0;
    if ((uint32)is_valid_pointer(arg_1))
        value_2 = AT(uint64, arg_1, 8);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_1 = AT(uint16, arg_1, 16);
    result = 0;
    if (arg_2 < value_1)
        return value_2 + 240 * arg_2 + 160;
    return result;
}

// Probably: reads a float from vehicle component 1 or returns -1.
float get_vehicle_engine_value(int64 entity) {
    int64 entity_extension;

    entity_extension = get_entity_extension(entity, 1u);
    if ((uint32)is_valid_pointer(entity_extension))
        return AT(float, entity_extension, 628);
    else
        return -1.0;
}

// Probably: looks up an entry and returns its value at offset 16.
int64 get_looked_up_entry_value(int arg_1) {
    int64 item_data_object;

    if (!arg_1)
        return 0;
    item_data_object = get_item_data_object(arg_1);
    if (item_data_object)
        return AT(uint64, item_data_object, 16);
    else
        return 0;
}

// Walks a checked list and returns the entry following the given one, wrapping around.
int64 find_next_list_entry(int64 arg_1, int64 arg_2, uint32 *pointer_1) {
    int64 value_1, value_6, value_7, value_9;
    int value_2, item_hash, weapon_index, value_8;
    uint32 value_3;
    uint64 value_4, value_5;

    if (arg_1) {
        value_1 = AT(uint64, arg_1, 952);
        value_2 = AT(uint32, arg_1, 8);
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    *pointer_1 = 0;
    value_8 = 0;
    if ((uint32)is_valid_pointer(value_1)) {
        value_3 = AT(uint32, arg_1, 948);
        value_4 = 1024;
        if (value_3 < 0x400)
            value_4 = value_3;
    } else {
        value_4 = 0;
    }
    value_5 = 0;
    value_9 = 0;
    while (value_2 && value_5 < value_4) {
        value_6 = *(uint64 *)(value_1 + 8 * value_5);
        if ((uint32)is_valid_pointer(value_6)) {
            if (AT(uint64, value_6, 72) == GAME_A7685F0 && AT(uint32, value_6, 92) == value_2) {
                item_hash = get_item_hash(value_6);
                weapon_index = find_weapon_index(item_hash);
                if (weapon_index >= 0 && (uint32)(weapon_index - 104) >= 7) {
                    *pointer_1 = ++value_8;
                    value_7 = value_9;
                    if (value_6 == arg_2)
                        value_6 = value_9;
                    if (!value_9)
                        value_7 = value_6;
                    value_9 = value_7;
                }
            }
        }
        ++value_5;
    }
    return value_9;
}
